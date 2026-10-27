import test from 'node:test';
import assert from 'node:assert/strict';
import {readFileSync} from 'node:fs';
import vm from 'node:vm';
import {GamepadInput, KEY, PacketWriter} from '../protocols/game.mjs';
import {defaults, encode} from '../protocols/demo.mjs';
import {encodeMode} from '../protocols/mode.mjs';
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
function applicationConstant(name) {
  const declaration=new RegExp('^const '+name+'=.*$','m').exec(source);
  assert.ok(declaration,`Application constant ${name} is present`);
  return declaration[0];
}
// 计时器只在测试主动推进时触发，重发次数可以精确断言。
function fakeTimers() {
  const pending=new Map();let next=0;
  return {pending,
    setTimeout:(callback,delay)=>{pending.set(++next,{callback,delay});return next;},
    clearTimeout:id=>{pending.delete(id);},
    runNext() {const [id,timer]=pending.entries().next().value;pending.delete(id);return timer.callback();}};
}
const settle=()=>new Promise(resolve=>setImmediate(resolve));

function harness(active='game') {
  const writes=[],notices=[],timers=fakeTimers();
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
    setTimeout:timers.setTimeout,clearTimeout:timers.clearTimeout,queueMicrotask,TextDecoder,
    $:get,renderPad:()=>{},requestAnimationFrame:()=>{},syncGlassSelections(){},syncGlassSelects(){},
    sender:{failed:false,send:async(held,events=0)=>{writes.push({held,events});},
      enqueue:async bytes=>{writes.push({bytes:[...bytes]});}},
    demoPad:()=>writes.push({demo:true}),encodeMode,
    modeWait:null,knownPort:null,autoReconnect:false,deviceLost:false,reconnectTimer:null,reconnectAttempt:0,
  });
  vm.runInContext(inputSource.replace(/^export /gm,'')+'\n'+
    ['appName','MODE_RETRY_MS','MODE_ATTEMPTS','RECONNECT_DELAYS','PORT_STORAGE','recoverableReadErrors']
      .map(applicationConstant).join('\n')+'\n'+
    ['status','padMask','resetInput','sendGame','stopControl','telemetry','frame','selectApplication',
      'clearModeWait','waitForMode','resynchronize','recoverConnection'].map(applicationFunction).join('\n')+
    '\ninput=mountInput({send:sendGame});status();',context);
  return {context,writes,notices,timers,pad,actions,key:(type,code)=>document.dispatch(type,{code,target:get('game-panel')})};
}
const modePacket=name=>({bytes:[...encodeMode(name)]});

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

test('a missing APP confirmation resends only the mode packet, then still accepts a late reply',async()=>{
  const {context,writes,notices,timers}=harness();
  context.confirmedMode=null;
  await vm.runInContext('selectApplication()',context);
  assert.deepEqual(writes,[modePacket('game'),{held:0,events:0}]);
  writes.length=0;
  while(timers.pending.size) timers.runNext();
  const resends=vm.runInContext('MODE_ATTEMPTS',context)-1;
  assert.ok(resends>=2);
  assert.deepEqual(writes,Array.from({length:resends},()=>modePacket('game')));
  assert.equal(context.modeWait,null);
  assert.match(notices.at(-1).message,/未收到开发板应答/);
  assert.equal(notices.at(-1).error,true);
  vm.runInContext("telemetry('APP 1')",context);
  assert.equal(context.confirmedMode,'game');
  assert.match(notices.at(-1).message,/已切换到Starport/);
});

test('a matching APP confirmation stops the mode resend',async()=>{
  const {context,writes,timers}=harness('demo');
  Object.assign(context,{confirmedMode:null,demoConfig:()=>({...defaults}),encode});
  vm.runInContext(applicationFunction('sendDemo'),context);
  await vm.runInContext('selectApplication()',context);
  assert.deepEqual(writes,[modePacket('demo'),{bytes:[...encode(defaults)]}]);
  assert.equal(timers.pending.size,1);
  vm.runInContext("telemetry('APP 0')",context);
  assert.equal(timers.pending.size,0);
  assert.equal(context.modeWait,null);
  assert.equal(writes.length,2);
});

test('CONTROLLER_READY after a board reset restores the selected application',async()=>{
  for(const active of ['game','demo']) {
    const {context,writes,notices,key}=harness(active);
    Object.assign(context,{demoConfig:()=>({...defaults}),encode});
    vm.runInContext(applicationFunction('sendDemo'),context);
    if(active==='game') { key('keydown','KeyD');writes.length=0; }
    // 重新配置时线路上的杂散字节可能与开机行连在一起。
    vm.runInContext("telemetry('\\u0000\\ufffdCONTROLLER_READY DEMO=0 GAME=1')",context);
    await settle();
    assert.equal(context.confirmedMode,null,'input waits for the new confirmation');
    assert.equal(context.input.state.owner,'');
    assert.match(notices.at(-1).message,/检测到开发板重新启动/);
    assert.deepEqual(writes,active==='game'?
      [{held:0,events:0},modePacket('game'),{held:0,events:0}]:
      [modePacket('demo'),{bytes:[...encode(defaults)]}]);
    vm.runInContext(`telemetry('APP ${active==='demo'?0:1}')`,context);
    assert.equal(context.confirmedMode,active);
  }
});

test('line noise keeps the serial connection while a lost device closes it',async()=>{
  const encoder=new TextEncoder();
  function serialPort(reads) {
    const port={readers:0,get readable() {
      return {getReader:()=>{const read=reads[port.readers++];return {read,releaseLock(){}};}};
    }};
    return port;
  }
  const fail=name=>async()=>{throw Object.assign(new Error(name),{name});};
  let delivered=false;
  const lines=async()=>delivered?{done:true}:(delivered=true,{value:encoder.encode('APP 1\n'),done:false});
  for(const [reads,readers,message] of [
    [[fail('BreakError'),lines],2,'串口读取已停止，'],
    [[fail('NetworkError'),lines],1,'串口读取中断（NetworkError），']]) {
    const {context}=harness(),closes=[];
    const port=serialPort(reads);
    Object.assign(context,{port,confirmedMode:null,reader:null,closeConnection:(text,failed)=>closes.push({text,failed})});
    vm.runInContext(applicationFunction('readLoop'),context);
    delivered=false;
    await vm.runInContext('readLoop(port)',context);
    await settle();
    assert.equal(port.readers,readers);
    assert.equal(context.confirmedMode,readers===2?'game':null);
    assert.deepEqual(closes,[{text:message,failed:true}]);
  }
});

test('an unexpected close retries the remembered port with backoff; USB loss waits for re-plug',async()=>{
  const {context,notices,timers}=harness();
  const remembered={},opened=[];
  Object.assign(context,{port:null,autoReconnect:true,knownPort:remembered,
    grantedPort:async()=>remembered,openPort:(candidate,automatic)=>{opened.push({candidate,automatic});}});
  const delays=[];
  for(let i=0;i<5;i++) {
    vm.runInContext("recoverConnection('串口读取已停止，')",context);
    delays.push([...timers.pending.values()][0].delay);
    assert.equal(timers.pending.size,1,'only one reconnect is ever scheduled');
  }
  assert.deepEqual(delays,[500,1000,2000,4000,8000]);
  assert.equal(notices.at(-1).message,'串口读取已停止，8 秒后自动重连…');
  await timers.runNext();
  assert.deepEqual(opened,[{candidate:remembered,automatic:true}]);
  vm.runInContext("recoverConnection('串口读取已停止，')",context);
  assert.match(notices.at(-1).message,/自动重连未成功/);
  assert.equal(timers.pending.size,0);
  Object.assign(context,{reconnectAttempt:0,deviceLost:true});
  vm.runInContext("recoverConnection('USB 串口已断开，')",context);
  assert.equal(notices.at(-1).message,'USB 串口已断开，重新插入后会自动连接。');
  assert.equal(timers.pending.size,0);
  context.autoReconnect=false;
  vm.runInContext("recoverConnection('USB 串口已断开，')",context);
  assert.equal(notices.at(-1).message,'USB 串口已断开，请重新连接串口。');
});

test('only an unambiguous granted port is reopened, including after it is plugged back in',async()=>{
  const {context,notices}=harness();
  vm.runInContext(['portKey','savedPortKey','grantedPort','portConnected','portDisconnected'].map(applicationFunction).join('\n'),context);
  const serial=(vendor,product)=>({getInfo:()=>({usbVendorId:vendor,usbProductId:product})});
  const adapter=serial(0x1a86,0x7523),channelA=serial(0x0403,0x6011),channelB=serial(0x0403,0x6011);
  let stored='',ports=[adapter,channelA,channelB];const opened=[];
  Object.assign(context,{port:null,localStorage:{getItem:()=>stored},
    openPort:async candidate=>{opened.push(candidate);}});
  context.navigator.serial.getPorts=async()=>ports;
  const granted=expression=>vm.runInContext(expression,context);
  assert.equal(await granted('grantedPort()'),null,'several ports and no remembered device');
  stored=portKey(adapter);
  assert.equal(await granted('grantedPort()'),adapter);
  stored=portKey(channelA);
  assert.equal(await granted('grantedPort()'),null,'two channels of one adapter cannot be told apart');
  context.knownPort=channelB;
  assert.equal(await granted('grantedPort(knownPort)'),channelB);

  // 拔出后插回：系统给出新的对象，按记住的型号唯一匹配后自动打开。
  Object.assign(context,{knownPort:adapter,autoReconnect:true,reconnectAttempt:3});
  stored=portKey(adapter);
  vm.runInContext('portDisconnected(knownPort)',context);
  assert.equal(context.deviceLost,true);
  assert.match(notices.at(-1).message,/重新插入后会自动连接/);
  const replugged=serial(0x1a86,0x7523);ports=[replugged,channelA,channelB];
  context.plugged=channelA;await granted('portConnected(plugged)');
  assert.deepEqual(opened,[],'an unrelated device does not take over');
  context.plugged=replugged;await granted('portConnected(plugged)');
  assert.deepEqual(opened,[replugged]);
  assert.equal(context.deviceLost,false);
  assert.equal(context.reconnectAttempt,0);
});

function portKey(port) {
  const info=port.getInfo();
  return info.usbVendorId+':'+info.usbProductId;
}
