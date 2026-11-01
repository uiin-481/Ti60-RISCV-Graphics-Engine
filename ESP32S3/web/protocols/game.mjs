export const KEY = Object.freeze({ UP:1, DOWN:2, LEFT:4, RIGHT:8, CONFIRM:16, PAUSE:32, CANCEL:64, RESTART:128, BURST:256, DASH:512, DRONE:1024, HOME:2048, INVULNERABLE:4096, BOSS:8192 });
export const HELD_MASK = 0x100f;
export const EVENT_MASK = 0x2ff0;
export const COMMAND_MAX = 95;

export function encodeCommand(line, id) {
  if(typeof line!=='string' || !line.trim() || line.length>COMMAND_MAX || /[^\x20-\x7e]/.test(line))
    throw new RangeError('指令须为 1–95 个英文字符，不能包含换行');
  if(!Number.isInteger(id) || id<1 || id>65535) throw new RangeError('指令编号无效');
  const bytes=new Uint8Array(line.length+6);
  bytes.set([0xaa,0x58,id&255,id>>8,line.length]);
  for(let i=0;i<line.length;i++) bytes[5+i]=line.charCodeAt(i);
  bytes[bytes.length-1]=crc8(bytes.subarray(0,-1));
  return bytes;
}

export function parseCommandReply(line) {
  const match=/^SP ([1-9][0-9]{0,4}) (OK|ERR) (.+)$/.exec(line);
  if(!match || Number(match[1])>65535) return null;
  return {id:Number(match[1]),ok:match[2]==='OK',message:match[3]};
}

export function crc8(bytes) {
  let crc = 0;
  for (const byte of bytes) {
    crc ^= byte;
    for (let i=0; i<8; i++) crc = ((crc<<1) ^ ((crc&0x80) ? 7 : 0)) & 255;
  }
  return crc;
}

export function encodePacket(held, events=0) {
  if (!Number.isInteger(held) || held>HELD_MASK || (held & ~HELD_MASK) || held<0 ||
      !Number.isInteger(events) || events>EVENT_MASK || (events & ~EVENT_MASK) || events<0)
    throw new RangeError('输入位超出协议范围');
  const value = held | events;
  const packet = new Uint8Array([0xaa, 0x55, value&255, value>>8, 0]);
  packet[4] = crc8(packet.subarray(0,4));
  return packet;
}

export function encodePopulation(value) {
  if(!Number.isInteger(value) || value<0 || value>768) throw new RangeError('敌人数范围为 0～768');
  const bytes=new Uint8Array([0xaa,0x56,value&255,value>>8,0]);
  bytes[4]=crc8(bytes.subarray(0,4));return bytes;
}

function axisDirection(value, previous, threshold) {
  // Enter at the displayed threshold; release earlier to avoid chatter.
  const release = threshold * 0.72;
  if (value <= -threshold) return -1;
  if (value >= threshold) return 1;
  if (previous < 0 && value < -release) return -1;
  if (previous > 0 && value > release) return 1;
  return 0;
}

export class GamepadInput {
  constructor() { this.reset(); }
  reset(pad) {
    this.x=0; this.y=0;
    this.previousEvents = pad ? this.eventButtons(pad) : 0;
  }
  eventButtons(pad) {
    const pressed = index => !!pad.buttons[index]?.pressed;
    return (pressed(0) ? KEY.CONFIRM : 0) | (pressed(1) ? KEY.CANCEL : 0) |
      (pressed(2) ? KEY.BURST : 0) | (pressed(3) ? KEY.DASH : 0) |
      (pressed(9) ? KEY.PAUSE : 0) | (pressed(8) ? KEY.RESTART : 0) |
      (pressed(16) ? KEY.HOME : 0) | (pressed(5) ? KEY.BOSS : 0);
  }
  sample(pad, threshold=0.25) {
    if (!pad?.connected || pad.mapping!=='standard' || pad.axes.length<2 || pad.buttons.length<16)
      throw new Error('需要浏览器识别为 standard 布局的 Xbox 手柄');
    if (!Number.isFinite(threshold) || threshold<0.1 || threshold>0.5) throw new RangeError('摇杆阈值无效');
    this.x=axisDirection(pad.axes[0], this.x, threshold);
    this.y=axisDirection(pad.axes[1], this.y, threshold);
    const p = index => !!pad.buttons[index]?.pressed;
    let held=(this.x<0 || p(14) ? KEY.LEFT : 0) | (this.x>0 || p(15) ? KEY.RIGHT : 0) |
      (this.y<0 || p(12) ? KEY.UP : 0) | (this.y>0 || p(13) ? KEY.DOWN : 0) |
      (p(4) ? KEY.INVULNERABLE : 0);
    // Match the game's opposite-direction cancellation before transmission.
    if ((held&3)===3) held&=~3;
    if ((held&12)===12) held&=~12;
    const current=this.eventButtons(pad);
    const events=current & ~this.previousEvents;
    this.previousEvents=current;
    return { held, events };
  }
}

/* One ordered writer: a release or one-shot action must never be coalesced away. */
export class PacketWriter {
  constructor(writer, onSent=()=>{}, onError=()=>{}) {
    this.writer=writer; this.onSent=onSent; this.onError=onError;
    this.tail=Promise.resolve(); this.failed=false;
  }
  send(held, events=0) {
    return this.enqueue(encodePacket(held,events));
  }
  population(value) { return this.enqueue(encodePopulation(value)); }
  enqueue(bytes) {
    const job=this.tail.then(async()=>{
      if(this.failed) throw new Error('串口写入已经停止');
      try { await this.writer.write(bytes); }
      catch(error) { this.failed=true; this.onError(error); throw error; }
      this.onSent(bytes);
    });
    this.tail=job.catch(()=>{});
    return job;
  }
  async close() { await this.tail; this.writer.releaseLock(); }
}
