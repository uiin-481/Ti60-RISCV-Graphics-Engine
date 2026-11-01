import {encodePopulation} from './protocols/game.mjs';
import {defaults, sceneDefaults, countLimits, sizeOptions, encode, parseTelemetry} from './protocols/demo.mjs';
import {encodeMode} from './protocols/mode.mjs';
import {syncGlassSelections, updateControllerGlass, trackGlassSurface} from './glass.mjs';
import {syncGlassSelects} from './select.mjs';
import {mountGameConsole} from './game-console.mjs';
import {mountInput} from './input.mjs';

const $=id=>document.getElementById(id);
const sceneValue=()=>Number(document.querySelector('input[name="scene"]:checked').value);
const demoFields=['count','size','concentrated','speed','width','height','alpha','picture','key_enable'];
const appName=name=>name==='demo'?'基础 Demo':'像素游戏';
// ESP32 每 100 ms 推送一次状态；长时间没有任何消息说明连接已静默失效。
const SILENT_MS=3000;
const CONNECT_TIMEOUT_MS=5000;
const RETRY_MS=2000;
let socket=null,state=null,retry=null,reconnect=true,active='demo',paused=0,demoSignature='';
let lastMessageAt=0,connectStartedAt=0,previousTimedOut=false;
let backgroundsReady=false;
const loadedBackgrounds=new Set();
function loadActiveBackground() {
  if(!backgroundsReady || loadedBackgrounds.has(active)) return;
  const file=active==='demo'?'landscape-background.webp':'starport-background.webp';
  document.querySelector('.background-'+active).style.setProperty('--scene-image',`url("assets/${file}")`);
  loadedBackgrounds.add(active);
}
const emptyPad=()=>({connected:false,buttons:0,x:0,y:0,rx:0,ry:0,lt:0,rt:0,held:0});
let padState=emptyPad(),renderedPad=null,padDirty=true,glassPad=null,statusSignature='',previousConfirmed=-1;
const gameConsole=mountGameConsole($('starport-console'),bytes=>send(bytes));
const input=mountInput({decorate:trackGlassSurface,send:(held,events,takeover)=>{if(connected())return send(JSON.stringify({command:'input',held,events,takeover}));}});

function text(id,value) {
  const node=$(id),next=String(value);
  if(node.textContent!==next) node.textContent=next;
}
function queuePad(next) {
  padState=next;
  padDirty=true;
  status();
}

function notice(text,error=false) {
  $('notice').textContent=text;$('notice').classList.toggle('error',error);
}
function connected() { return socket?.readyState===WebSocket.OPEN && !!state; }
function status() {
  const online=connected(),pad=online&&padState.connected,enabled=online&&state.confirmed===1;
  gameConsole.setAvailable(online && active==='game' && state.confirmed===1);
  input.setReady(online&&active==='game'&&state.confirmed===1);
  const signature=JSON.stringify([socket?.readyState,online,pad,state?.inputOwner,active,state?.confirmed,state?.mode]);
  if(signature===statusSignature) return;
  statusSignature=signature;
  $('connect').disabled=socket?.readyState===WebSocket.OPEN||socket?.readyState===WebSocket.CONNECTING;
  $('disconnect').disabled=!socket;
  $('port-dot').classList.toggle('on',online);
  $('port-label').textContent=online?(state.confirmed===state.mode?'ESP32 已连接 · FPGA 已确认模式':'ESP32 已连接 · 等待 FPGA 确认'):'ESP32 尚未连接';
  $('pad-dot').classList.toggle('on',!!pad);
  $('pad-hint').textContent=pad?'Xbox Series 已通过蓝牙连接 ESP32。':'长按 Xbox 手柄配对键，等待 ESP32 连接。';
  $('release').disabled=!online;
  $('control-state').textContent=online?'连接即用':'等待连接';
  $('control-state').classList.toggle('on',!!enabled);
  $('send-dot').classList.toggle('on',!!enabled&&active==='game'&&state.confirmed===1);
  $('send-label').textContent=state?.inputOwner===-1?'蓝牙手柄':state?.inputOwner>=0?'网页控制':'连接即用';
  for(const id of ['pause','reset']) $(id).disabled=!online||active!=='demo';
  $('set-population').disabled=!online||active!=='game';
  $('deadzone').disabled=!online;
  for(const name of ['game','demo']) {
    const selected=name===active,tab=$('tab-'+name);
    tab.disabled=!online;tab.setAttribute('aria-selected',String(selected));tab.tabIndex=selected?0:-1;
    $(name+'-panel').hidden=!selected;
  }
  syncGlassSelections();
  syncGlassSelects();
  loadActiveBackground();
}
function send(bytes) {
  if(!connected()) { notice('请先连接 ESP32 热点，等待网页连接。',true);return false; }
  socket.send(bytes);return true;
}
function command(command,value) { return send(JSON.stringify({command,value})); }
function connect() {
  if(socket?.readyState===WebSocket.OPEN||socket?.readyState===WebSocket.CONNECTING) return;
  clearTimeout(retry);retry=null;reconnect=true;state=null;previousConfirmed=-1;previousTimedOut=false;queuePad(emptyPad());
  const current=socket=new WebSocket(`ws://${location.hostname}:81/`);
  connectStartedAt=lastMessageAt=performance.now();
  current.addEventListener('open',()=>{lastMessageAt=performance.now();notice('已连接 ESP32，等待 FPGA 返回数据。');});
  current.addEventListener('message',event=>{
    if(socket!==current) return;
    lastMessageAt=performance.now();
    let message;
    try { message=JSON.parse(event.data); } catch { notice('ESP32 返回的数据格式无效。',true);return; }
    if(message.type==='telemetry') telemetry(message.line);
    else if(message.type==='error') notice(message.message,true);
    else if(message.type==='pad') queuePad(message);
    else if(message.type==='state') {
      const oldMode=active;state=message;active=message.mode===0?'demo':'game';
      const signature=JSON.stringify(message.demo);
      // 本地刚改过参数时不用回传值覆盖，避免拖动中被较早的状态拉回；ESP32 每 100 ms 广播，停手后自然收敛。
      if(signature!==demoSignature && performance.now()-localEditAt>800) { demoSignature=signature;showDemo(message.demo); }
      if(document.activeElement!==$('population')&&$('population').value!==String(message.population)) $('population').value=message.population;
      if(document.activeElement!==$('deadzone')&&$('deadzone').value!==String(message.deadzone)) {
        $('deadzone').value=message.deadzone;updateRangeAppearance();
      }
      const deadzoneLabel=$('deadzone').value+'%';
      if($('deadzone-value').value!==deadzoneLabel) $('deadzone-value').value=deadzoneLabel;
      text('sent-count',message.packets.toLocaleString());
      text('sent-bytes',message.bytes.toLocaleString());text('last-packet',message.lastPacket||'—');
      if(previousConfirmed!==message.confirmed && message.confirmed===message.mode)
        notice('FPGA 已确认'+appName(active)+'模式。');
      else if(message.modeTimedOut && !previousTimedOut)
        notice('未收到开发板应答。请确认开发板已上电、ESP32 与开发板 UART 接线正确；收到应答后会自动恢复。',true);
      previousConfirmed=message.confirmed;previousTimedOut=!!message.modeTimedOut;status();
      if(oldMode!==active&&active==='game')$('game-panel').focus({preventScroll:true});
    }
  });
  current.addEventListener('close',()=>{
    if(socket!==current) return;
    dropSocket(reconnect?'网页连接已断开，正在重新连接 ESP32。蓝牙手柄独立运行。':'网页已断开，蓝牙手柄独立运行。');
  });
  current.addEventListener('error',()=>notice('网页无法连接 ESP32，请检查热点连接。',true));
  status();
}
// 放弃当前连接；旧连接之后的关闭事件不再影响新连接。
function dropSocket(message,delay=RETRY_MS) {
  const current=socket;socket=null;state=null;
  input.release();queuePad(emptyPad());
  try { current?.close(); } catch {}
  notice(message,true);
  clearTimeout(retry);retry=null;
  if(reconnect) retry=setTimeout(connect,delay);
}
// 手机锁屏、切到后台或 Wi-Fi 漫游后，连接可能既不报错也不关闭。
setInterval(()=>{
  if(!socket || document.hidden) return;
  const now=performance.now();
  if(socket.readyState===WebSocket.CONNECTING && now-connectStartedAt>CONNECT_TIMEOUT_MS)
    dropSocket('连接 ESP32 超时，正在重试。请确认已连接 Ti60-Controller 热点。');
  else if(socket.readyState===WebSocket.OPEN && now-lastMessageAt>SILENT_MS)
    dropSocket('ESP32 无响应，正在重新连接。蓝牙手柄独立运行。',0);
},1000);
// 回到前台或网络恢复时立即重连，不必等待重试计时。
function resume() {
  if(!reconnect || document.hidden) return;
  if(!socket) connect();
  else if(socket.readyState===WebSocket.OPEN && performance.now()-lastMessageAt>SILENT_MS) dropSocket('ESP32 无响应，正在重新连接。蓝牙手柄独立运行。',0);
}
document.addEventListener('visibilitychange',resume);
window.addEventListener('pageshow',resume);
window.addEventListener('online',resume);
$('connect').addEventListener('click',connect);
$('disconnect').addEventListener('click',()=>{reconnect=false;clearTimeout(retry);retry=null;socket?.close();});
for(const name of ['demo','game']) $('tab-'+name).addEventListener('click',()=>{
  // 再次点击当前页签：FPGA 尚未确认此模式时重新同步。
  if(name!==active || (state && state.confirmed!==state.mode)){input.release();send(encodeMode(name));}
  if(name==='game')$('game-panel').focus({preventScroll:true});
});
$('tab-demo').parentElement.addEventListener('keydown',event=>{
  if(!['ArrowLeft','ArrowRight','Home','End'].includes(event.key)) return;
  event.preventDefault();
  const next=event.key==='Home'?'demo':event.key==='End'?'game':active==='demo'?'game':'demo';
  if(send(encodeMode(next))) $('tab-'+next).focus();
});
function stopInput(){input.release();command('stop',true);}
$('release').addEventListener('click',stopInput);
document.addEventListener('stop-game-input',stopInput);
$('deadzone').addEventListener('input',()=>{$('deadzone-value').value=$('deadzone').value+'%';});
$('deadzone').addEventListener('change',()=>command('deadzone',Number($('deadzone').value)));

function telemetry(line) {
  if(gameConsole.onLine(line)) return;
  if(line.includes('CONTROLLER_READY')) { notice('检测到开发板重新启动，ESP32 正在恢复'+appName(active)+'…');return; }
  if(/^(?:BITBLT|STARPORT|CONTROLLER)_ERROR/.test(line)) { notice('板端报告错误：'+line,true);return; }
  const s=parseTelemetry(line);if(!s) return;
  let applied;
  if(s.test===0) applied=`${s.count} 个窗口 · 窗内图片 ${s.width} × ${s.height} · ${s.layers} 层叠加 · Alpha ${s.alpha}`;
  else if(s.test===1) applied=`昼夜山湖 · 取景 ${s.width} × ${s.height} · 昼夜变化 ${s.alpha} · 松林${s.key_enable?'显示':'隐藏'}`;
  else if(s.test===2) applied=`色彩律动 · ${s.count} 个色块 · 基准 ${s.width} × ${s.height} · 色带透明度 ${s.alpha}`;
  else if(s.test===4) applied=`粒子压力 · ${s.count} 个粒子 · ${s.size} × ${s.size} · ${s.concentrated?'集中叠加':'铺满画面'}`;
  else applied=`星河精灵 · ${s.count} 个主精灵 · 最大 ${s.size} × ${s.size} · ${s.concentrated?'集中星核':'展开星河'}`;
  $('actual').textContent='已应用：'+applied+(s.paused?' · 已暂停':'');
  $('fps').textContent=(s.fps10/10).toFixed(1);$('draw').textContent=(s.drawUs/1000).toFixed(2);
  $('max').textContent=(s.maxUs/1000).toFixed(2);$('cpu').textContent=(s.cpuUs/1000).toFixed(3);
  $('prep').textContent=(s.prepUs/1000).toFixed(2);$('errors').textContent=`${s.repeats} / ${s.errors}`;
  $('request').textContent=`开发板已接收 ${s.accepted} 条设置。`;
}
function demoConfig() {
  const scene=sceneValue(),rgb=parseInt($('color').value.slice(1),16);
  return {...defaults,...Object.fromEntries(demoFields.filter(k=>!$(k).disabled).map(k=>[k,Number($(k).value)])),paused,
    mode:scene>=3?1:0,test:scene,...(scene===0?{size:Number($('layers').value)}:{}),
    color:((rgb>>19)<<11)|(((rgb>>10)&63)<<5)|((rgb>>3)&31)};
}
function sceneControls() {
  const scene=sceneValue();
  for(const [id,visible] of [['count-controls',scene!==1],['window-settings',scene===0],['particle-settings',scene>=3],
    ['rectangle-settings',scene<3],['picture-settings',scene===1],['color-settings',scene===2],
    ['alpha-settings',true],['key-settings',scene===1]]) {
    $(id).hidden=!visible;
    for(const input of $(id).querySelectorAll('input,select')) input.disabled=!visible;
  }
  $('count-label').textContent=scene===0?'窗口数量':scene===2?'色块数量':scene===4?'压力粒子数量':'主精灵数量';
  $('countSlider').setAttribute('aria-label',$('count-label').textContent+'滑杆');
  $('color-label').textContent='色彩起点';
  const object=scene===0?'窗口图片':scene===1?'风景取景':'基准色块';
  $('width-label').textContent=object+'宽度（像素）';
  $('height-label').textContent=object+'高度（像素）';
  $('alpha-label').textContent=['窗口内叠层透明度','昼夜变化幅度','色带透明度','精灵透明度','粒子透明度'][scene];
  $('alpha-caption').textContent=scene===1?'0 保持日景 / 255 完整昼夜交替':scene>=3?'0 隐藏 / 255 最高亮度':'0 透明 / 255 不透明';
  $('count').max=$('countSlider').max=String(countLimits[scene]);
  document.querySelector('#count-controls .count-label span').textContent='0–'+$('count').max;
  $('size-label').textContent=scene===4?'粒子尺寸':'最大精灵尺寸';
  sizeOptions[scene===4?'stress':'galaxy'].forEach((n,i)=>{$('size').options[i].textContent=n+' × '+n;});
  $('concentrated').options[0].textContent=scene===4?'铺满画面':'展开星河';
  $('concentrated').options[1].textContent=scene===4?'集中叠加':'集中星核';
  document.querySelector('#prep').closest('div').querySelector('dt').textContent='场景准备';
  $('alpha-value').value=$('alpha').value;
  $('scene-hint').textContent=[
    '窗口会独立移动，并叠加图片和透明图层。数量、尺寸和层数越大，绘制负载越高。',
    '昼夜色彩连续过渡，日月沿天空缓慢移动并被山体遮挡，前景松林带来视差。可调整变化幅度、取景和松林显示。',
    '柔和配色的几何阵列形成连续波浪，透明色带从中掠过。可调整数量、基准尺寸、色彩和色带透明度。',
    '不同大小的不规则精灵沿星河曲线流动和聚散。数量控制主精灵，背景星点和中心点缀固定。',
    '大量粒子沿统一流向连续穿过整幅画面，边缘逐渐出入。逐帧更新整数坐标，复用绘制列表降低 CPU 开销；数量、尺寸和集中程度越大，绘制负载越高。'][scene];
  updateRangeAppearance();
}
function updateRangeAppearance() {
  for(const input of document.querySelectorAll('input[type="range"]')) {
    const progress=(Number(input.value)-Number(input.min))/(Number(input.max)-Number(input.min))*100;
    input.style.setProperty('--range-progress',progress+'%');
  }
}
function createNumberSteppers() {
  for(const input of document.querySelectorAll('input[type="number"]')) {
    const field=document.createElement('div');field.className='number-field';
    input.before(field);field.append(input);
    const stepper=document.createElement('div');stepper.className='number-stepper';
    const label=document.querySelector(`label[for="${input.id}"]`);
    label.id ||= input.id+'-label';
    for(const [direction,action,path] of [[1,'增加','m6 15 6-6 6 6'],[-1,'减少','m6 9 6 6 6-6']]) {
      const button=document.createElement('button');button.type='button';
      const text=document.createElement('span');text.className='sr-only';text.textContent=action;text.id=input.id+'-step-'+direction;
      button.setAttribute('aria-labelledby',`${label.id} ${text.id}`);button.setAttribute('aria-controls',input.id);
      const svg=document.createElementNS('http://www.w3.org/2000/svg','svg');
      svg.setAttribute('viewBox','0 0 24 24');svg.setAttribute('aria-hidden','true');svg.classList.add('icon');
      const line=document.createElementNS(svg.namespaceURI,'path');line.setAttribute('d',path);svg.append(line);
      button.append(svg,text);
      button.addEventListener('click',()=>{
        if(input.disabled || input.readOnly) return;
        const previous=input.value;input.stepUp(direction);
        if(input.value===previous) return;
        input.dispatchEvent(new Event('input',{bubbles:true}));
        input.dispatchEvent(new Event('change',{bubbles:true}));
      });
      stepper.append(button);
    }
    field.append(stepper);
  }
}
function showDemo(c) {
  for(const key of demoFields) $(key).value=c[key];
  $('layers').value=c.size;
  document.querySelector('input[name="scene"][value="'+c.test+'"]').checked=true;
  const r=(c.color>>11)&31,g=(c.color>>5)&63,b=c.color&31;
  $('color').value='#'+(((r<<3)|(r>>2))<<16|((g<<2)|(g>>4))<<8|((b<<3)|(b>>2))).toString(16).padStart(6,'0');
  $('countSlider').value=c.count;paused=c.paused;$('pause').textContent=paused?'继续':'暂停';
  sceneControls();
  $('countSlider').value=c.count;updateRangeAppearance();
  syncGlassSelections();
  syncGlassSelects();
}
function sendDemo(reset=false) {
  if(active!=='demo'||!$('settings').reportValidity()) return;
  try { if(send(encode(demoConfig(),reset))) $('request').textContent='已提交给 ESP32，等待 FPGA 返回数据。'; }
  catch(error) { $('request').textContent='设置发送失败：'+error.message; }
}
$('count').addEventListener('input',()=>{$('countSlider').value=$('count').value;});
$('countSlider').addEventListener('input',()=>{$('count').value=$('countSlider').value;});
for(const button of document.querySelectorAll('[data-windows]')) button.addEventListener('click',()=>{
  $('count').value=$('countSlider').value=button.dataset.windows;updateRangeAppearance();sendDemo();
});
for(const input of document.querySelectorAll('input[name="scene"]')) input.addEventListener('change',()=>{localEditAt=performance.now();showDemo(sceneDefaults(sceneValue()));autoSend();});
$('scene-preset').addEventListener('click',()=>{localEditAt=performance.now();showDemo(sceneDefaults(sceneValue()));autoSend();});
$('alpha').addEventListener('input',()=>{$('alpha-value').value=$('alpha').value;});
$('settings').addEventListener('submit',event=>{event.preventDefault();clearTimeout(typingTimer);sendDemo();});
// 参数修改后自动下发：拖动滑杆时最多每 150 ms 发送一次并补发最终值，手动输入数字停顿 400 ms 后发送。
let autoTimer=0,autoPending=false,typingTimer=0,localEditAt=-Infinity;
function autoSend() {
  if(!$('settings').checkValidity()) return;
  if(autoTimer) { autoPending=true;return; }
  sendDemo();
  autoTimer=setTimeout(function flush() {
    autoTimer=0;
    if(autoPending) { autoPending=false;autoSend(); }
  },150);
}
$('settings').addEventListener('input',event=>{
  clearTimeout(typingTimer);localEditAt=performance.now();
  if(event.target.type==='number' && event.isTrusted) typingTimer=setTimeout(autoSend,400);
  else autoSend();
});
$('pause').addEventListener('click',()=>{paused^=1;$('pause').textContent=paused?'继续':'暂停';sendDemo();});
$('reset').addEventListener('click',()=>{showDemo(defaults);sendDemo(true);});
$('population-form').addEventListener('submit',event=>{
  event.preventDefault();if(!$('population-form').reportValidity()) return;
  try { if(send(encodePopulation(Number($('population').value)))) notice('目标敌人数已提交，实际数量请看 HDMI。'); }
  catch(error) { notice(error.message,true); }
});
function renderPad(pad) {
  const previous=renderedPad,changed=previous?pad.buttons^previous.buttons:0x3ffff;
  const pressed=index=>!!(pad.buttons&(1<<index));
  for(const [id,index] of [['b-a',0],['b-b',1],['b-x',2],['b-y',3],['b-lb',4],['b-rb',5],['b-lt',6],['b-rt',7],['b-view',8],['b-menu',9],['left-stick',10],['right-stick',11],['d-up',12],['d-down',13],['d-left',14],['d-right',15],['b-guide',16],['b-share',17]])
    if(changed&(1<<index)) $(id).classList.toggle('active',pressed(index));
  if(!previous||pad.lt!==previous.lt) $('lt-value').style.width=`${pad.lt/1023*100}%`;
  if(!previous||pad.rt!==previous.rt) $('rt-value').style.width=`${pad.rt/1023*100}%`;
  const bits=pad.held|(pressed(0)?16:0)|(pressed(1)?64:0)|(pressed(2)?256:0)|
    (pressed(3)?512:0)|(pressed(9)?32:0)|(pressed(8)?128:0);
  if(!previous||bits!==previous.bits)
    for(const item of $('actions').children) item.classList.toggle('active',!!(bits&Number(item.dataset.bit)));
  glassPad=pad.connected?{
    buttons:Array.from({length:18},(_,index)=>({pressed:pressed(index),value:index===6?pad.lt/1023:index===7?pad.rt/1023:Number(pressed(index))})),
    axes:[pad.x,pad.y,pad.rx,pad.ry],
  }:null;
  renderedPad={...pad,bits};
}
function frame() {
  if(padDirty) { padDirty=false;renderPad(padState); }
  // Continue the shared glass animation until its controls settle between BLE updates.
  updateControllerGlass(glassPad);
  requestAnimationFrame(frame);
}

document.addEventListener('input',updateRangeAppearance);
const padSettings=document.querySelector('.pad-settings');
function fitPadSettings() {
  if(!padSettings.open) return;
  const viewport=window.visualViewport;
  const bottom=(viewport?.offsetTop??0)+(viewport?.height??window.innerHeight);
  const top=padSettings.getBoundingClientRect().bottom+12;
  padSettings.style.setProperty('--popover-height',Math.max(0,bottom-top-12)+'px');
}
padSettings.addEventListener('toggle',fitPadSettings);
window.addEventListener('resize',fitPadSettings);
window.addEventListener('scroll',fitPadSettings,{passive:true});
window.visualViewport?.addEventListener('resize',fitPadSettings);
window.visualViewport?.addEventListener('scroll',fitPadSettings);
document.addEventListener('pointerdown',event=>{
  if(padSettings.open && !padSettings.contains(event.target)) padSettings.open=false;
});
padSettings.addEventListener('keydown',event=>{
  if(event.key==='Escape') { padSettings.open=false;padSettings.querySelector('summary').focus(); }
});

createNumberSteppers();showDemo(defaults);status();connect();requestAnimationFrame(frame);
// Finish controls, module loading and the first paint before requesting artwork.
requestAnimationFrame(()=>requestAnimationFrame(()=>{backgroundsReady=true;loadActiveBackground();}));
