import test from 'node:test';
import assert from 'node:assert/strict';
import {readFileSync} from 'node:fs';
import vm from 'node:vm';
import {GamepadInput, KEY, PacketWriter} from '../protocols/game.mjs';
import {defaults, encode} from '../protocols/demo.mjs';
import {GamepadFeedback, parseFeedback} from '../haptics.mjs';

const source=readFileSync(new URL('../app.mjs',import.meta.url),'utf8');
const inputSource=readFileSync(new URL('../input.mjs',import.meta.url),'utf8');
// Execute the application functions verbatim. Only DOM rendering and the
// transport are replaced; readiness and ownership use the real input module.
function applicationFunction(name) {
  const declaration=new RegExp('(?:^|\\n)((?:async )?function '+name+'\\([^]*?^\\})','m').exec(source);
  assert.ok(declaration,`Application function ${name} is present`);
  return declaration[1];
}

function harness(active='game') {
  const writes=[],notices=[];
  const pad={index:0,id:'Test pad',mapping:'standard',connected:true,axes:[0,0],
    buttons:Array.from({length:17},()=>({pressed:false,value:0}))};
  function element() {
    const classes=new Set(),listeners=new Map(),children=new Map();
    return {value:'25',hidden:false,style:{},dataset:{},listeners,
      classList:{add:name=>classes.add(name),remove:name=>classes.delete(name),
        toggle(name,value){value??=!classes.has(name);value?classes.add(name):classes.delete(name);return value;}},
      reportValidity:()=>true,setAttribute(){},prepend(){},setPointerCapture(){},contains:()=>false,closest:()=>null,
      getBoundingClientRect:()=>({left:0,top:0,width:100,height:100}),
      addEventListener(type,callback){if(!listeners.has(type))listeners.set(type,[]);listeners.get(type).push(callback);},
      dispatch(type,event={}){for(const callback of listeners.get(type)??[])callback({preventDefault(){},target:this,...event});},
      querySelector(selector){if(!children.has(selector))children.set(selector,element());return children.get(selector);},
      querySelectorAll(selector){return selector==='[data-event]'?actions:[];}};
  }
  const actions=[16,32,64,128,256,512].map(bit=>{const button=element();button.dataset.event=String(bit);return button;});
  const elements=new Map(),get=id=>{if(!elements.has(id))elements.set(id,element());return elements.get(id);};
  const document={...element(),hidden:false,hasFocus:()=>true,body:element(),createElement:element,getElementById:get};
  const context=vm.createContext({
    active,confirmedMode:active,connecting:false,changing:false,closing:false,port:{},
    selected:'0',selectedIdentity:'0:Test pad',knownPads:'0:Test pad:standard',
    lastPad:pad,shoulders:0,demoMask:0,mapper:new GamepadInput(),
    haptics:new GamepadFeedback(error=>notices.push({error})),parseFeedback,
    MODE:{demo:0,game:1},gameConsole:{onLine:()=>false,setAvailable(){}},
    notice:(message,error)=>notices.push({message,error}),parseTelemetry:()=>null,
    navigator:{serial:{},getGamepads:()=>[pad]},document,window:{...element(),isSecureContext:true},
    matchMedia:()=>({matches:false,addEventListener(){}}),setInterval(){},
    $:get,renderPad:()=>{},requestAnimationFrame:()=>{},syncGlassSelections(){},syncGlassSelects(){},
    sender:{failed:false,send:async(held,events=0)=>{writes.push({held,events});}},
    demoPad:()=>writes.push({demo:true}),
  });
  vm.runInContext(inputSource.replace(/^export /gm,'')+'\n'+
    ['status','padMask','resetInput','sendGame','stopControl','telemetry','frame'].map(applicationFunction).join('\n')+
    '\ninput=mountInput({send:sendGame});status();',context);
  return {context,writes,notices,pad,actions,key:(type,code)=>document.dispatch(type,{code,target:get('game-panel')})};
}

test('a different APP confirmation releases held input and blocks keyboard, touch and gamepad',()=>{
  const {context,writes,pad,actions,key}=harness();
  key('keydown','KeyD');assert.deepEqual(writes,[{held:KEY.RIGHT,events:0}]);
  writes.length=0;
  vm.runInContext("telemetry('APP 0'); frame()",context);
  assert.equal(context.confirmedMode,'demo');
  assert.equal(context.input.state.owner,'');
  assert.deepEqual(writes,[{held:0,events:0}]);
  key('keydown','KeyW');actions[0].dispatch('pointerdown',{pointerId:1});
  pad.axes[0]=1;pad.buttons[2].pressed=true;
  vm.runInContext('frame();input.state.heartbeat()',context);
  assert.deepEqual(writes,[{held:0,events:0}]);
});

test('FPGA booting into game mode cannot leave Demo handpad control active',()=>{
  const {context,writes}=harness('demo');
  vm.runInContext("telemetry('APP 1'); frame()",context);
  assert.equal(context.confirmedMode,'game');
  assert.equal(context.input.state.owner,'');
  assert.deepEqual(writes,[],'a Demo command would switch the FPGA back automatically');
});

test('the frame itself requires the current application to be confirmed',()=>{
  for(const active of ['game','demo']) {
    const {context,writes,pad,actions,key}=harness(active);
    context.confirmedMode=null;
    vm.runInContext('status()',context);
    key('keydown','KeyD');actions[0].dispatch('pointerdown',{pointerId:1});
    pad.axes[0]=1;pad.buttons[2].pressed=true;
    vm.runInContext('frame();input.state.heartbeat()',context);
    assert.deepEqual(writes,[]);
  }
});

test('matching APP confirmation accepts gamepad input directly and preserves its event edge',()=>{
  const {context,writes,pad}=harness();
  pad.axes[0]=1;pad.buttons[2].pressed=true;
  vm.runInContext("telemetry('APP 1'); frame(); frame()",context);
  assert.equal(context.input.state.owner,'手柄');
  assert.deepEqual(writes,[{held:KEY.RIGHT,events:KEY.BURST}]);
});

test('real serial telemetry reaches the selected PC gamepad and stops on application change',()=>{
  const {context,pad}=harness(),effects=[];
  let resets=0;
  pad.vibrationActuator={playEffect:(type,effect)=>{effects.push({type,...effect});return new Promise(()=>{});},
    reset:()=>{resets++;return Promise.resolve('complete');}};
  vm.runInContext("frame();telemetry('HAP 1');telemetry('HAP 2');telemetry('HAP 4');telemetry('HAP 999')",context);
  assert.deepEqual(effects.map(x=>x.duration),[25,25,30]);
  assert.ok(effects.every(x=>x.type==='dual-rumble'));
  vm.runInContext("telemetry('APP 0');telemetry('HAP 8')",context);
  assert.equal(resets,1);assert.equal(effects.length,3);
});

test('hidden pages ignore feedback and explicit stop cancels the current pulse',()=>{
  const {context,pad}=harness();let plays=0,resets=0;
  pad.vibrationActuator={playEffect:()=>{plays++;return new Promise(()=>{});},reset:()=>{resets++;}};
  vm.runInContext("frame();telemetry('HAP 8');stopControl();",context);
  assert.equal(plays,1);assert.equal(resets,1);
  context.document.hidden=true;
  vm.runInContext("telemetry('HAP 4')",context);assert.equal(plays,1);
});

test('a new action resumes control after matching confirmation without an enable step',()=>{
  const {context,writes,key}=harness();
  key('keydown','KeyD');
  vm.runInContext("telemetry('APP 0');telemetry('APP 1')",context);
  assert.deepEqual(writes,[{held:KEY.RIGHT,events:0},{held:0,events:0}]);
  key('keydown','KeyW');
  assert.deepEqual(writes.at(-1),{held:KEY.UP,events:0});
  assert.equal(context.input.state.owner,'键盘');
});

test('disconnect stops new Demo submissions while completing serial cleanup',async()=>{
  const {context}=harness('demo');
  const writes=[];
  let releaseReader,readerCancelStarted,writerReleased=false,portClosed=false;
  const readerCancelled=new Promise(resolve=>{releaseReader=resolve;});
  const cancelStarted=new Promise(resolve=>{readerCancelStarted=resolve;});
  Object.assign(context,{
    sender:new PacketWriter({
      write:async bytes=>writes.push([...bytes]),
      releaseLock:()=>{writerReleased=true;},
    }),
    reader:{cancel:()=>{readerCancelStarted();return readerCancelled;}},readTask:null,
    port:{close:async()=>{portClosed=true;}},demoConfig:()=>({...defaults}),encode,
  });
  vm.runInContext(['sendDemo','closeConnection'].map(applicationFunction).join('\n'),context);
  await vm.runInContext('sendDemo()',context);
  assert.equal(writes.length,1,'a connected Demo still accepts its normal settings');
  const closing=vm.runInContext('closeConnection()',context);
  await cancelStarted;
  try {
    await vm.runInContext('sendDemo()',context);
    assert.equal(writes.length,1,'the window-count shortcut must not send during disconnect');
  } finally {
    releaseReader();await closing;
  }
  assert.equal(writerReleased,true);
  assert.equal(portClosed,true);
  assert.equal(context.sender,null);
});
