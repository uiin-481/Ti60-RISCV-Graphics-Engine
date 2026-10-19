import test from 'node:test';
import assert from 'node:assert/strict';
import { KEY, crc8, encodePacket, encodePopulation, GamepadInput, PacketWriter } from '../protocols/game.mjs';

function pad() { return {connected:true,mapping:'standard',axes:[0,0,0,0],buttons:Array.from({length:17},()=>({pressed:false,value:0}))}; }
test('population configuration uses the same ordered UART queue',async()=>{
  const writes=[];
  const writer=new PacketWriter({async write(bytes){writes.push([...bytes]);},releaseLock(){}});
  await Promise.all([writer.send(KEY.SHOOT),writer.population(4096),writer.send(0)]);
  assert.deepEqual(writes.map(p=>p[1]),[0x55,0x56,0x55]);
  assert.deepEqual(writes[1].slice(0,4),[0xaa,0x56,0,16]);
  assert.equal(writes[1][4],crc8(writes[1].slice(0,4)));
  assert.throws(()=>encodePopulation(4097),RangeError);
});
test('CRC reference and independently calculated right + shoot packet',()=>{
  assert.equal(crc8(new TextEncoder().encode('123456789')),0xf4);
  assert.deepEqual([...encodePacket(KEY.RIGHT|KEY.SHOOT)],[0xaa,0x55,0x22,0,3]);
  for(let value=0;value<512;value++) {
    const bytes=encodePacket(value&63,value&448);
    assert.equal(bytes[2]|bytes[3]<<8,value);
    assert.equal(bytes[4],crc8(bytes.subarray(0,4)));
  }
  assert.throws(()=>encodePacket(64),RangeError);
  assert.throws(()=>encodePacket(0,1),RangeError);
  assert.throws(()=>encodePacket(2**32),RangeError);
});
test('stick drift, hysteresis, diagonals, opposite directions; attack buttons do not send game actions',()=>{
  const input=new GamepadInput(), g=pad();
  g.axes=[0.1,-0.1];assert.equal(input.sample(g).held,0);
  g.axes=[0.7,-0.7];assert.equal(input.sample(g).held,KEY.RIGHT|KEY.UP);
  g.axes=[0.22,-0.22];assert.equal(input.sample(g).held,KEY.RIGHT|KEY.UP);
  g.axes=[0.17,-0.17];assert.equal(input.sample(g).held,0);
  g.buttons[6].pressed=true;g.buttons[7].pressed=true;
  g.buttons[2].pressed=true;
  g.buttons[14].pressed=true;g.buttons[15].pressed=true;
  assert.deepEqual(input.sample(g),{held:0,events:0});
});
test('pause/restart are one-shot, release/repress works, arming ignores already-held actions',()=>{
  const input=new GamepadInput(), g=pad();
  for(const index of [2,8,9]) g.buttons[index].pressed=true;
  assert.equal(input.sample(g).events,KEY.PAUSE|KEY.RESTART);
  for(let i=0;i<100;i++) assert.equal(input.sample(g).events,0);
  g.buttons[9].pressed=false;input.sample(g);
  g.buttons[9].pressed=true;assert.equal(input.sample(g).events,KEY.PAUSE);
  input.reset(g);assert.equal(input.sample(g).events,0);
  g.mapping='';assert.throws(()=>input.sample(g));
});
test('slow serial writer preserves short tap, one-shot event and release in exact order',async()=>{
  const writes=[], ticks=[];
  let unblock;
  const stalled=new Promise(resolve=>{unblock=resolve;});
  const writer=new PacketWriter({async write(bytes){if(!writes.length) await stalled;writes.push([...bytes]);},releaseLock(){ticks.push('closed');}});
  const jobs=[writer.send(KEY.RIGHT),writer.send(KEY.RIGHT,KEY.PAUSE),writer.send(0)];
  await Promise.resolve();assert.equal(writes.length,0);unblock();
  await Promise.all(jobs);await writer.close();
  assert.deepEqual(writes.map(b=>b[2]|b[3]<<8),[2,130,0]);
  assert.deepEqual(ticks,['closed']);
});
test('write failure stops later packets and reports once',async()=>{
  let calls=0,errors=0;
  const writer=new PacketWriter({async write(){calls++;throw new Error('disconnected');},releaseLock(){}},()=>{},()=>{errors++;});
  await assert.rejects(writer.send(2));await assert.rejects(writer.send(0));
  assert.equal(calls,1);assert.equal(errors,1);assert.equal(writer.failed,true);
});
