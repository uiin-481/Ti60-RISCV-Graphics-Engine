import test from 'node:test';
import assert from 'node:assert/strict';
import {GamepadFeedback,parseFeedback,feedbackPattern} from '../haptics.mjs';

test('all FPGA event masks have bounded effects; malformed serial data is rejected',()=>{
  for(let events=0;events<64;events++) {
    assert.equal(parseFeedback(`HAP ${events}`),events);
    const pattern=feedbackPattern(events);
    if(events===0){assert.equal(pattern,null);continue;}
    assert.ok(pattern.phases.length>=2 && pattern.phases.length<=4);
    let duration=0;
    for(const effect of pattern.phases) {
      duration+=effect.duration+effect.startDelay;
      assert.ok(effect.duration>0);
      assert.ok(effect.strongMagnitude>=0 && effect.strongMagnitude<=.55);
      assert.ok(effect.weakMagnitude>=0 && effect.weakMagnitude<=.40);
      assert.ok(effect.startDelay>=0);
    }
    assert.ok(duration<=250);
  }
  for(const line of ['HAP','HAP -1','HAP 64','HAP 255','HAP +1','HAP 1.0','APP 1','HAP 1 extra','HAP 1\nHAP 2'])
    assert.equal(parseFeedback(line),null);
  assert.deepEqual(feedbackPattern(63),feedbackPattern(16));
  for(const value of [-1,64,NaN,1.5,'8'])assert.equal(feedbackPattern(value),null);
});

test('the four actions have distinct motor balance and attack shapes',()=>{
  const confirm=feedbackPattern(1).phases,dash=feedbackPattern(2).phases;
  const burst=feedbackPattern(4).phases,hurt=feedbackPattern(8).phases;
  assert.ok(confirm.every(p=>p.strongMagnitude===0));
  assert.ok(dash.every(p=>p.weakMagnitude>p.strongMagnitude));
  assert.ok(dash.every((p,i)=>i===0 || p.weakMagnitude<dash[i-1].weakMagnitude));
  assert.ok(burst[1].strongMagnitude>burst[0].strongMagnitude && burst[1].strongMagnitude>burst[2].strongMagnitude);
  assert.ok(hurt.every((p,i)=>i===0 || p.strongMagnitude<hurt[i-1].strongMagnitude));
  assert.ok(hurt[0].strongMagnitude>burst[0].strongMagnitude);
});

function player() {
  let time=0,resets=0;
  const calls=[],errors=[];
  const actuator={
    playEffect(type,effect){return new Promise((resolve,reject)=>calls.push({type,effect,resolve,reject}));},
    reset(){resets++;return Promise.resolve('complete');},
  };
  const pad={index:0,id:'Xbox Series',connected:true,vibrationActuator:actuator};
  const h=new GamepadFeedback(error=>errors.push(error.message),()=>time);
  h.setPad(pad);h.setReady(true);
  return {h,pad,calls,errors,get resets(){return resets;},
    async finish(index,elapsed,result='complete') {
      time+=elapsed;calls[index].resolve(result);await Promise.resolve();
    }};
}

test('phases run in order and finish with no trailing effects or active priority',async()=>{
  for(const mask of [1,2,4,8,16,32]) {
    const p=player(),pattern=feedbackPattern(mask),playing=p.h.play(mask);
    for(let i=0;i<pattern.phases.length;i++) {
      assert.equal(p.calls.length,i+1);
      assert.equal(p.calls[i].type,'dual-rumble');
      assert.deepEqual(p.calls[i].effect,pattern.phases[i]);
      await p.finish(i,pattern.phases[i].startDelay+pattern.phases[i].duration);
    }
    await playing;
    assert.equal(p.h.activePriority,0);assert.equal(p.h.activeActuator,null);
    assert.equal(p.calls.length,pattern.phases.length);
  }
});

test('hurt preempts dash; confirmation and repeat hurt never restart it or play later',async()=>{
  const p=player(),dash=p.h.play(2),hurt=p.h.play(8);
  await p.h.play(1);await p.h.play(8);
  assert.equal(p.calls.length,2);
  await p.finish(0,5,'preempted');await dash;
  assert.equal(p.h.activePriority,feedbackPattern(8).priority);
  await p.finish(1,25);
  assert.equal(p.calls.length,3);
  assert.equal(p.calls[2].effect.strongMagnitude,feedbackPattern(8).phases[1].strongMagnitude);
  await p.finish(2,40);await p.finish(3,50);await hurt;
  assert.equal(p.calls.length,4);assert.equal(p.h.activePriority,0);
});

test('stop, transport loss and pad changes invalidate all remaining phases even after a late completion',async()=>{
  for(const action of ['stop','transport','disconnect','switch']) {
    const p=player(),playing=p.h.play(4);
    if(action==='stop')await p.h.play(0);
    if(action==='transport')p.h.setReady(false);
    if(action==='disconnect')p.h.setPad(null);
    if(action==='switch')p.h.setPad({...p.pad,index:1,id:'Second pad'});
    assert.equal(p.resets,1);
    await p.finish(0,30);await playing;
    assert.equal(p.calls.length,1);assert.equal(p.h.activePriority,0);
  }
});

test('browser preemption and driver failure end the whole pattern',async()=>{
  const p=player(),playing=p.h.play(4);
  await p.finish(0,10,'preempted');await playing;
  assert.equal(p.calls.length,1);assert.equal(p.h.activePriority,0);
  const hurt=p.h.play(8);p.calls[1].reject(new Error('device lost'));await hurt;
  assert.equal(p.calls.length,2);assert.deepEqual(p.errors,['device lost']);
  assert.equal(p.h.activePriority,0);
});

test('late browser work skips expired phases and never extends an old event',async()=>{
  const p=player(),playing=p.h.play(8);
  await p.finish(0,90);
  assert.equal(p.calls.length,2);
  assert.equal(p.calls[1].effect.strongMagnitude,feedbackPattern(8).phases[2].strongMagnitude);
  assert.equal(p.calls[1].effect.duration,30);
  await p.finish(1,30);await playing;
  const burst=p.h.play(4);await p.finish(2,500);await burst;
  assert.equal(p.calls.length,3);assert.equal(p.h.activePriority,0);
});

test('pad selection and disconnect stop the previous actuator, without replaying old feedback',async()=>{
  const calls=[];
  const first={index:0,id:'first',connected:true,vibrationActuator:{
    playEffect:(type,effect)=>{calls.push(['first',type,effect.duration]);return new Promise(()=>{});},
    reset:()=>{calls.push(['stop first']);}}};
  const second={index:1,id:'second',connected:true,vibrationActuator:{
    playEffect:(type,effect)=>{calls.push(['second',type,effect.duration]);return new Promise(()=>{});},
    reset:()=>{calls.push(['stop second']);}}};
  const h=new GamepadFeedback();h.setReady(true);h.setPad(first);h.play(2);
  h.setPad({...first});assert.equal(calls.length,1);
  h.setPad(second);assert.deepEqual(calls.at(-1),['stop first']);
  h.play(8);h.setPad(null);assert.deepEqual(calls.at(-1),['stop second']);
  h.setPad(second);assert.equal(calls.length,4);
});

test('disabled transport blocks effects and browser rejections are reported without unhandled promises',async()=>{
  const errors=[];let plays=0;
  const h=new GamepadFeedback(error=>errors.push(error.message));
  h.setPad({index:0,id:'test',connected:true,vibrationActuator:{playEffect:async()=>{plays++;throw new Error('driver unavailable');}}});
  await h.play(1);assert.equal(plays,0);
  h.setReady(true);await h.play(1);assert.equal(plays,1);
  assert.deepEqual(errors,['driver unavailable']);
  h.setPad({index:1,id:'no actuator',connected:true});
  assert.equal(h.supported,false);await h.play(1);assert.equal(plays,1);
});
