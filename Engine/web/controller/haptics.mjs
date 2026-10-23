// 事件位沿用 FPGA 的 SP_FEEDBACK_*；这里调校电脑连接的 Xbox Series 握把电机。
export function parseFeedback(line) {
  const match=/^HAP (\d{1,2})$/.exec(line);
  return match && Number(match[1])<=63?Number(match[1]):null;
}
// 每段依次为：时长、低频力度、高频力度、段前静默。大事件优先于小事件。
const patterns=[
  [16,[[55,.55,.14],[75,.26,.06],[90,.08,0]]], // 失败：厚重落点逐渐消退。
  [32,[[55,.08,.32],[70,.04,.22,65],[30,0,.09]]], // 胜利：两次轻脉冲，保留间隔。
  [8, [[30,.50,.22],[40,.24,.10],[50,.09,0]]], // 受伤：低频撞击、回落、余震。
  [4, [[30,.12,.38],[45,.42,.18],[75,.16,.06]]], // 爆发：清脆起点、推力、淡出。
  [2, [[25,.08,.36],[30,.06,.23],[25,.02,.10]]], // 冲刺：高频为主，快速收尾。
  [1, [[25,0,.24],[20,0,.12]]], // 确认：轻点与柔和收尾。
].map(([mask,steps],index)=>Object.freeze({mask,priority:6-index,
  phases:Object.freeze(steps.map(([duration,strongMagnitude,weakMagnitude,startDelay=0])=>
    Object.freeze({duration,strongMagnitude,weakMagnitude,startDelay})))}));
export function feedbackPattern(events) {
  if(!Number.isInteger(events) || events<0 || events>63)return null;
  return patterns.find(pattern=>events&pattern.mask)??null;
}
export class GamepadFeedback {
  constructor(onError=()=>{},now=()=>performance.now()) {
    this.onError=onError;this.pad=null;this.identity='';this.ready=false;
    this.now=now;this.activeActuator=null;this.activePriority=0;this.sequence=0;
  }
  get supported() {return typeof this.pad?.vibrationActuator?.playEffect==='function';}
  setPad(pad) {
    const identity=pad?.connected?`${pad.index}:${pad.id}`:'';
    if(identity!==this.identity)this.stop();
    this.identity=identity;this.pad=pad;
  }
  setReady(value) {
    if(this.ready&&!value)this.stop();
    this.ready=!!value;
  }
  async play(events) {
    if(events===0){this.stop();return;}
    if(!this.ready || !this.pad?.connected || !this.supported)return;
    const pattern=feedbackPattern(events);
    // 不排队补播轻反馈，也不让重复事件不断延长正在播放的效果。
    if(!pattern || pattern.priority<=this.activePriority)return;
    const actuator=this.pad.vibrationActuator,sequence=++this.sequence;
    this.activeActuator=actuator;this.activePriority=pattern.priority;
    const started=this.now();let end=0;
    try {
      for(const phase of pattern.phases) {
        if(sequence!==this.sequence)return;
        const begin=end+phase.startDelay;end=begin+phase.duration;
        // 用同一起点推进，页面忙碌时跳过过期段，避免把短触感拖成长震动。
        const elapsed=Math.max(0,this.now()-started);
        if(elapsed>=end)continue;
        const startDelay=Math.max(0,Math.ceil(begin-elapsed));
        const duration=Math.ceil(end-elapsed)-startDelay;
        const result=await actuator.playEffect('dual-rumble',{...phase,startDelay,duration});
        if(result!=='complete')return;
      }
    }
    catch(error){if(sequence===this.sequence)this.onError(error);}
    finally {
      if(sequence===this.sequence){this.activeActuator=null;this.activePriority=0;}
    }
  }
  stop() {
    ++this.sequence;
    const actuator=this.activeActuator;this.activeActuator=null;this.activePriority=0;
    if(!actuator)return;
    try {Promise.resolve(actuator.reset()).catch(()=>{});}catch{}
  }
}
