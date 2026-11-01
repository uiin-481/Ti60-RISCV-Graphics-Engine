import {GamepadInput, PacketWriter} from './protocols/game.mjs';
import {defaults, sceneDefaults, countLimits, sizeOptions, encode, parseTelemetry} from './protocols/demo.mjs';
import {MODE, encodeMode} from './protocols/mode.mjs';
import {syncGlassSelections, updateControllerGlass, trackGlassSurface} from './glass.mjs';
import {syncGlassSelects} from './select.mjs';
import {mountGameConsole} from './game-console.mjs';
import {mountInput} from './input.mjs';
import {GamepadFeedback, parseFeedback} from './haptics.mjs';

const $=id=>document.getElementById(id);
const appName=name=>name==='demo'?'基础 Demo':'像素游戏';
const sceneValue=()=>Number(document.querySelector('input[name="scene"]:checked').value);
const mapper=new GamepadInput();
const haptics=new GamepadFeedback(error=>notice('手柄震动发送失败：'+error.message,true));
const demoFields=['count','size','concentrated','speed','width','height','alpha','picture','key_enable'];
let port=null, reader=null, readTask=null, sender=null;
let connecting=false, closing=false, changing=false, active='demo';
let selected='', selectedIdentity='', knownPads='', lastPad=null;
let shoulders=0, demoMask=0, paused=0, sent=0, sentBytes=0;
let confirmedMode=null;
// 模式包在板端可重复接收：同一模式不会重开游戏，只会再回复一次 APP。
const MODE_RETRY_MS=1000;
const MODE_ATTEMPTS=5;
const RECONNECT_DELAYS=Object.freeze([500,1000,2000,4000,8000]);
const PORT_STORAGE='ti60-controller-port';
// 线路噪声（如开发板重新配置时的断开电平）只让本次读取失效，串口仍可继续读取。
const recoverableReadErrors=new Set(['BreakError','FramingError','ParityError','BufferOverrunError']);
let modeWait=null, knownPort=null, autoReconnect=false, deviceLost=false, reconnectTimer=null, reconnectAttempt=0;
const gameConsole=mountGameConsole($('starport-console'),bytes=>sender.enqueue(bytes));
const input=mountInput({decorate:trackGlassSurface,send:sendGame,onChange:source=>{$('send-label').textContent=source?source+'控制中':'连接即用';}});

function notice(text,error=false) {
  $('notice').textContent=text;
  $('notice').classList.toggle('error',error);
}
function status() {
  const connected=!!port && !!sender && !sender.failed && !closing;
  const busy=connecting || changing || closing;
  gameConsole.setAvailable(connected && !busy && active==='game' && confirmedMode==='game');
  $('connect').disabled=!!port || busy || !navigator.serial || !window.isSecureContext;
  $('connect').textContent=connecting?'正在连接…':'连接串口';
  $('disconnect').disabled=!port || busy;
  $('release').disabled=!connected || busy;
  $('gamepads').disabled=busy;
  $('port-dot').classList.toggle('on',connected);
  $('pad-dot').classList.toggle('on',!!lastPad);
  const ready=connected&&!busy&&active==='game'&&confirmedMode==='game';
  $('send-dot').classList.toggle('on',ready);
  $('control-state').textContent=connected?'连接即用':'等待连接';
  $('control-state').classList.toggle('on',ready);
  for(const id of ['pause','reset']) $(id).disabled=!connected || busy || active!=='demo';
  $('set-population').disabled=!connected || busy || active!=='game';
  for(const name of ['game','demo']) {
    const tab=$('tab-'+name);
    tab.disabled=busy;
    tab.setAttribute('aria-selected',String(name===active));
    tab.tabIndex=name===active?0:-1;
    $(name+'-panel').hidden=name!==active;
  }
  input.setReady(ready);
  haptics.setReady(ready);
  syncGlassSelections();
  syncGlassSelects();
}
function padMask(pad) {
  let bits=0;
  for(const i of [4,5,8,9,12,13,14,15]) if(pad?.buttons[i]?.pressed) bits|=1<<i;
  return bits;
}
function resetInput() {
  mapper.reset(lastPad);demoMask=padMask(lastPad);
  shoulders=(lastPad?.buttons[4]?.pressed?1:0)|(lastPad?.buttons[5]?.pressed?2:0);
}
function sendGame(held,events=0) {
  return sender && !sender.failed?sender.send(held,events):Promise.resolve();
}
function writeError(error) {
  input.release();resetInput();
  queueMicrotask(()=>closeConnection(`串口发送失败（${error.message}），`,true));
}
async function stopControl(message,releaseAll=false) {
  haptics.stop();
  input.release();resetInput();
  if(message)notice(message);
  if(releaseAll&&active==='game')await sendGame(0).catch(()=>{});
}
async function switchPanel(next) {
  if(changing || closing || connecting) return;
  // 再次点击当前页签：开发板尚未确认此模式时重新同步。
  if(next===active && (confirmedMode===active || !sender || sender.failed)) return;
  changing=true;clearModeWait();status();
  try {
    await stopControl(undefined,active==='game');
    if(sender) await sender.tail;
    active=next;resetInput();
    if(sender && !sender.failed) await selectApplication();
    else notice('已选择'+(next==='demo'?'基础 Demo':'像素游戏')+'。连接串口后切换开发板画面。');
  } catch(error) {
    notice('切换指令发送失败：'+error.message,true);
  } finally { changing=false;status();if(active==='game')$('game-panel').focus({preventScroll:true}); }
}
async function selectApplication(message='正在切换'+appName(active)+'…') {
  clearModeWait();confirmedMode=null;status();
  notice(message);
  await sender.enqueue(encodeMode(active));
  waitForMode();
  if(active==='demo') await sendDemo();
  else await sendGame(0);
}
function clearModeWait() {
  if(modeWait) clearTimeout(modeWait.timer);
  modeWait=null;
}
// 收到对应 APP 前定时重发模式包；放弃后仍接受迟到的确认。
function waitForMode() {
  const wait={target:active,attempts:1,timer:0};modeWait=wait;
  const retry=()=>{
    if(modeWait!==wait) return;
    if(!sender || sender.failed || closing || confirmedMode===wait.target) { modeWait=null;return; }
    if(wait.attempts>=MODE_ATTEMPTS) {
      modeWait=null;
      notice('未收到开发板应答。请确认开发板已上电、所选串口连接的是开发板；收到应答后会自动恢复。',true);
      return;
    }
    wait.attempts++;
    sender.enqueue(encodeMode(wait.target)).catch(()=>{});
    wait.timer=setTimeout(retry,MODE_RETRY_MS);
  };
  wait.timer=setTimeout(retry,MODE_RETRY_MS);
}
// 开发板重新启动后回到默认的游戏模式，按网页当前页签重新下发模式与 Demo 设置。
async function resynchronize() {
  if(!sender || sender.failed || closing) return;
  await stopControl();
  try { await selectApplication('检测到开发板重新启动，正在恢复'+appName(active)+'…'); }
  catch { /* writeError 已统一提示并处理重连。 */ }
}
for(const name of ['demo','game']) $('tab-'+name).addEventListener('click',()=>switchPanel(name));
$('tab-demo').parentElement.addEventListener('keydown',async event=>{
  if(!['ArrowLeft','ArrowRight','Home','End'].includes(event.key)) return;
  event.preventDefault();
  const next=event.key==='Home'?'demo':event.key==='End'?'game':active==='demo'?'game':'demo';
  await switchPanel(next);$('tab-'+active).focus();
});

function telemetry(line) {
  const feedback=parseFeedback(line);
  if(feedback!==null) {
    if(feedback===0 || (!document.hidden && document.hasFocus()))haptics.play(feedback);
    return;
  }
  if(gameConsole.onLine(line)) return;
  // 重新配置时线路上的杂散字节可能落在同一行，不按行首匹配。
  if(line.includes('CONTROLLER_READY')) { resynchronize();return; }
  if(/^APP [01]$/.test(line)) {
    confirmedMode=Number(line.slice(4))===MODE.demo?'demo':'game';
    if(confirmedMode!==active) stopControl(modeWait?undefined:'开发板模式已改变，输入已释放。点击当前页签可重新同步。');
    if(confirmedMode===active) {
      clearModeWait();reconnectAttempt=0;
      notice('开发板已切换到'+(active==='demo'?'基础 Demo。':'Starport，键盘、手柄可直接操作。'));
    }
    status();return;
  }
  if(line.startsWith('BITBLT_ERROR') || line.startsWith('STARPORT_ERROR') || line.startsWith('CONTROLLER_ERROR')) {
    notice('板端报告错误：'+line,true);return;
  }
  const s=parseTelemetry(line);
  if(!s) return;
  let applied;
  if(s.test===0) applied=`${s.count} 个窗口 · 窗内图片 ${s.width} × ${s.height} · ${s.layers} 层叠加 · Alpha ${s.alpha}`;
  else if(s.test===1) applied=`昼夜山湖 · 取景 ${s.width} × ${s.height} · 昼夜变化 ${s.alpha} · 松林${s.key_enable?'显示':'隐藏'}`;
  else if(s.test===2) applied=`色彩律动 · ${s.count} 个色块 · 基准 ${s.width} × ${s.height} · 色带透明度 ${s.alpha}`;
  else if(s.test===4) applied=`粒子压力 · ${s.count} 个粒子 · ${s.size} × ${s.size} · ${s.concentrated?'集中叠加':'铺满画面'}`;
  else applied=`星河精灵 · ${s.count} 个主精灵 · 最大 ${s.size} × ${s.size} · ${s.concentrated?'集中星核':'展开星河'}`;
  $('actual').textContent='已应用：'+applied+(s.paused?' · 已暂停':'');
  $('fps').textContent=(s.fps10/10).toFixed(1);
  $('draw').textContent=(s.drawUs/1000).toFixed(2);
  $('max').textContent=(s.maxUs/1000).toFixed(2);
  $('cpu').textContent=(s.cpuUs/1000).toFixed(3);
  $('prep').textContent=(s.prepUs/1000).toFixed(2);
  $('errors').textContent=`${s.repeats} / ${s.errors}`;
  $('request').textContent=`开发板已接收 ${s.accepted} 条设置。`;
}
async function readLoop(currentPort) {
  const decoder=new TextDecoder();let buffer='',reason='串口读取已停止，';
  try {
    while(port===currentPort && !closing && currentPort.readable) {
      const currentReader=currentPort.readable.getReader();reader=currentReader;
      try {
        while(true) {
          const {value,done}=await currentReader.read();if(done) return;
          buffer+=decoder.decode(value,{stream:true});
          let end;
          while((end=buffer.indexOf('\n'))>=0) {
            telemetry(buffer.slice(0,end).trim());buffer=buffer.slice(end+1);
          }
          if(buffer.length>4096) buffer='';
        }
      } catch(error) {
        if(closing || !recoverableReadErrors.has(error?.name)) throw error;
        buffer='';
      } finally {
        currentReader.releaseLock();
        if(reader===currentReader) reader=null;
      }
    }
  } catch(error) {
    reason=`串口读取中断（${error.message}），`;
  } finally {
    if(!closing && port===currentPort) queueMicrotask(()=>closeConnection(reason,true));
  }
}
async function closeConnection(message='串口已断开。',failed=false) {
  if(closing) return;
  closing=true;changing=true;clearModeWait();
  if(failed && sender) sender.failed=true;
  status();
  try {
    await stopControl(undefined,!failed && active==='game');
    if(reader) await reader.cancel().catch(()=>{});
    if(readTask) await readTask.catch(()=>{});
    if(sender) await sender.close().catch(()=>{});
    if(port) await port.close().catch(()=>{});
  } finally {
    sender=null;reader=null;readTask=null;port=null;confirmedMode=null;closing=false;changing=false;
    $('port-label').textContent=failed?'设备已断开':'开发板串口尚未连接';
    if(failed) recoverConnection(message);else notice(message);
    status();
  }
}
// 意外断开后按退避间隔重开上次的串口；USB 拔出时改为等待重新插入。
function recoverConnection(reason) {
  clearTimeout(reconnectTimer);reconnectTimer=null;
  if(!autoReconnect || !knownPort) { notice(reason+'请重新连接串口。',true);return; }
  if(deviceLost) { notice(reason+'重新插入后会自动连接。',true);return; }
  if(reconnectAttempt>=RECONNECT_DELAYS.length) { notice(reason+'自动重连未成功，请检查连线后点击“连接串口”。',true);return; }
  const delay=RECONNECT_DELAYS[reconnectAttempt++];
  notice(`${reason}${delay/1000} 秒后自动重连…`,true);
  reconnectTimer=setTimeout(async()=>{
    reconnectTimer=null;
    const candidate=await grantedPort(knownPort);
    if(candidate) openPort(candidate,true);
    else recoverConnection('未找到上次使用的串口，');
  },delay);
}
function portKey(candidate) {
  const info=candidate.getInfo();
  return info.usbVendorId===undefined?'':info.usbVendorId+':'+(info.usbProductId??0);
}
function savedPortKey() {
  try { return localStorage.getItem(PORT_STORAGE) || ''; } catch { return ''; }
}
function rememberPort(candidate) {
  try { const key=portKey(candidate);if(key) localStorage.setItem(PORT_STORAGE,key);else localStorage.removeItem(PORT_STORAGE); } catch {}
}
// 只自动打开能唯一确定的已授权串口；同型号多个通道（如 FT4232H）交给手动选择。
async function grantedPort(preferred=null) {
  const ports=await navigator.serial.getPorts().catch(()=>[]);
  if(preferred && ports.includes(preferred)) return preferred;
  const key=savedPortKey(),matches=key?ports.filter(candidate=>portKey(candidate)===key):ports;
  return matches.length===1?matches[0]:null;
}
async function portConnected(target) {
  if(!autoReconnect || port || connecting || closing) return;
  if(target!==knownPort && portKey(target)!==savedPortKey()) return;
  deviceLost=false;reconnectAttempt=0;
  const candidate=await grantedPort(knownPort);
  if(candidate) await openPort(candidate,true);
  else notice('检测到串口重新接入，请点击“连接串口”选择开发板串口。');
}
function portDisconnected(target) {
  if(target!==port && target!==knownPort) return;
  deviceLost=true;clearTimeout(reconnectTimer);reconnectTimer=null;
  if(target===port) closeConnection('USB 串口已断开，',true);
  else if(autoReconnect && !connecting) notice('USB 串口已断开，重新插入后会自动连接。',true);
}
async function restorePort() {
  if(!navigator.serial || !window.isSecureContext) return;
  autoReconnect=!!savedPortKey();
  const candidate=await grantedPort();
  if(!candidate) return;
  knownPort=candidate;autoReconnect=true;
  await openPort(candidate,true);
}
async function openPort(candidate,automatic=false) {
  if(port || connecting || closing) return;
  connecting=true;clearTimeout(reconnectTimer);reconnectTimer=null;status();
  if(automatic) notice('正在自动连接开发板串口…');
  try {
    await candidate.open({baudRate:115200,dataBits:8,stopBits:1,parity:'none',flowControl:'none'});
    port=candidate;knownPort=candidate;autoReconnect=true;deviceLost=false;rememberPort(candidate);
    sender=new PacketWriter(port.writable.getWriter(),bytes=>{
      sent++;sentBytes+=bytes.length;
      $('sent-count').textContent=sent.toLocaleString();$('sent-bytes').textContent=sentBytes.toLocaleString();
      $('last-packet').textContent=Array.from(bytes,b=>b.toString(16).padStart(2,'0').toUpperCase()).join(' ');
    },writeError);
    readTask=readLoop(port);
    const info=port.getInfo();
    $('port-label').textContent=info.usbVendorId===undefined?'串口已连接':
      `USB ${info.usbVendorId.toString(16).padStart(4,'0')}:${(info.usbProductId??0).toString(16).padStart(4,'0')}`;
    await selectApplication();
  } catch(error) {
    if(port) await closeConnection(`连接失败（${error.message}），`,true);
    else {
      await candidate.close().catch(()=>{});
      if(automatic) recoverConnection(`自动连接失败（${error.message}），`);
      else notice('连接失败：'+error.message,true);
    }
  } finally { connecting=false;status(); }
}
$('connect').addEventListener('click',async()=>{
  if(port || connecting || closing) return;
  clearTimeout(reconnectTimer);reconnectTimer=null;
  connecting=true;status();let candidate;
  try { candidate=await navigator.serial.requestPort(); }
  catch(error) { notice(error.name==='NotFoundError'?'已取消选择串口。':'连接失败：'+error.message,error.name!=='NotFoundError'); }
  finally { connecting=false;status(); }
  if(candidate) { reconnectAttempt=0;await openPort(candidate); }
});
$('disconnect').addEventListener('click',()=>{
  autoReconnect=false;clearTimeout(reconnectTimer);reconnectTimer=null;
  closeConnection();
});
$('release').addEventListener('click',()=>stopControl('输入已松开，再次操作即可继续。',true));
document.addEventListener('stop-game-input',()=>stopControl(undefined,true));
$('gamepads').addEventListener('change',()=>{ input.resetPad();resetInput();selected=$('gamepads').value;selectedIdentity=''; });
$('deadzone').addEventListener('input',()=>{$('deadzone-value').value=$('deadzone').value+'%';});
window.addEventListener('blur',()=>stopControl());
document.addEventListener('visibilitychange',()=>{
  if(document.hidden) stopControl();
});
window.addEventListener('pagehide',()=>stopControl());
if(navigator.serial) {
  navigator.serial.addEventListener('disconnect',event=>portDisconnected(event.target));
  navigator.serial.addEventListener('connect',event=>portConnected(event.target));
}

function demoConfig() {
  const scene=sceneValue(),rgb=parseInt($('color').value.slice(1),16);
  return {...defaults,...Object.fromEntries(demoFields.filter(k=>!$(k).disabled).map(k=>[k,Number($(k).value)])),paused,
    mode:scene>=3?1:0,test:scene,
    ...(scene===0?{size:Number($('layers').value)}:{}),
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
async function sendDemo(reset=false) {
  if(active!=='demo' || closing || !sender || sender.failed || !$('settings').reportValidity()) return;
  try {
    const bytes=encode(demoConfig(),reset);
    $('request').textContent='正在发送设置…';
    await sender.enqueue(bytes);
    $('request').textContent='已发送，等待开发板返回数据。';
  } catch(error) { $('request').textContent='设置发送失败：'+error.message; }
}
$('count').addEventListener('input',()=>{$('countSlider').value=$('count').value;});
$('countSlider').addEventListener('input',()=>{$('count').value=$('countSlider').value;});
for(const button of document.querySelectorAll('[data-windows]')) button.addEventListener('click',()=>{
  $('count').value=$('countSlider').value=button.dataset.windows;updateRangeAppearance();sendDemo();
});
for(const input of document.querySelectorAll('input[name="scene"]')) input.addEventListener('change',()=>{showDemo(sceneDefaults(sceneValue()));autoSend();});
$('scene-preset').addEventListener('click',()=>{showDemo(sceneDefaults(sceneValue()));autoSend();});
$('alpha').addEventListener('input',()=>{$('alpha-value').value=$('alpha').value;});
$('settings').addEventListener('submit',event=>{event.preventDefault();clearTimeout(typingTimer);sendDemo();});
// 参数修改后自动下发：拖动滑杆时最多每 150 ms 发送一次并补发最终值，手动输入数字停顿 400 ms 后发送。
let autoTimer=0,autoPending=false,typingTimer=0;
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
  clearTimeout(typingTimer);
  if(event.target.type==='number' && event.isTrusted) typingTimer=setTimeout(autoSend,400);
  else autoSend();
});
$('pause').addEventListener('click',()=>{paused^=1;$('pause').textContent=paused?'继续':'暂停';sendDemo();});
$('reset').addEventListener('click',()=>{showDemo(defaults);sendDemo(true);});
async function setPopulation(value) {
  if(active!=='game' || !sender || sender.failed) return;
  if(!Number.isInteger(value) || value<0 || value>768) { notice('请输入0–768的整数敌人数。',true);return; }
  $('population').value=String(value);
  try { await sender.population(value);notice(`目标敌人数 ${value} 已发送，实际数量请看 HDMI 画面。`); }
  catch { /* PacketWriter reports the transport error once. */ }
}
$('population-form').addEventListener('submit',event=>{event.preventDefault();if($('population-form').reportValidity())setPopulation(Number($('population').value));});

function renderPad(pad,sample) {
  const pressed=index=>!!pad?.buttons[index]?.pressed;
  for(const [id,index] of [['b-a',0],['b-b',1],['b-x',2],['b-y',3],['b-lb',4],['b-rb',5],['b-lt',6],['b-rt',7],['b-view',8],['b-menu',9],['left-stick',10],['right-stick',11],['d-up',12],['d-down',13],['d-left',14],['d-right',15],['b-guide',16],['b-share',17]])
    $(id).classList.toggle('active',pressed(index));
  updateControllerGlass(pad);
  $('lt-value').style.width=`${(pad?.buttons[6]?.value??0)*100}%`;
  $('rt-value').style.width=`${(pad?.buttons[7]?.value??0)*100}%`;
  const bits=sample.held|(pad?mapper.eventButtons(pad):0);
  for(const item of $('actions').children) item.classList.toggle('active',!!(bits&Number(item.dataset.bit)));
}
function demoPad(pad) {
  const mask=padMask(pad),edge=mask&~demoMask;demoMask=mask;
  if(!edge) return;
  if(edge&(1<<8)) { showDemo(defaults);sendDemo(true);return; }
  if(!$('settings').reportValidity()) return;
  const c=demoConfig();
  if(c.test!==1) {
    const step=c.test===0?8:c.test===4?1024:64;
    if(edge&(1<<4)) c.count=Math.max(0,c.count-step);
    if(edge&(1<<5)) c.count=Math.min(countLimits[c.test],c.count+step);
  }
  if((c.mode || c.test===0) && edge&(1<<14)) c.size=Math.max(0,c.size-1);
  if((c.mode || c.test===0) && edge&(1<<15)) c.size=Math.min(3,c.size+1);
  if(edge&(1<<12)) {const next=(sceneValue()+1)%5;Object.assign(c,sceneDefaults(next),{speed:c.speed,paused:c.paused});}
  if(c.mode && edge&(1<<13)) c.concentrated^=1;
  if(edge&(1<<9)) c.paused^=1;
  showDemo(c);sendDemo();
}
function frame() {
  const pads=Array.from(navigator.getGamepads?.()??[]).filter(p=>p?.connected);
  const identity=pads.map(p=>`${p.index}:${p.id}:${p.mapping}`).join('|');
  if(identity!==knownPads) {
    knownPads=identity;const existing=selected;$('gamepads').replaceChildren();
    if(!pads.length) $('gamepads').add(new Option('等待手柄接入',''));
    for(const pad of pads) $('gamepads').add(new Option(pad.id+(pad.mapping==='standard'?'':'（非标准布局）'),String(pad.index)));
    selected=pads.some(p=>String(p.index)===existing)?existing:String(pads.find(p=>p.mapping==='standard')?.index??pads[0]?.index??'');
    $('gamepads').value=selected;
    syncGlassSelects();
  }
  const candidate=pads.find(p=>String(p.index)===selected);
  const pad=candidate?.mapping==='standard' && candidate.axes.length>=2 && candidate.buttons.length>=16?candidate:null;
  haptics.setPad(pad);
  const padIdentity=pad?`${pad.index}:${pad.id}`:'';
  if(padIdentity!==selectedIdentity) {
    input.resetPad();
    lastPad=pad;selectedIdentity=padIdentity;resetInput();status();
  }
  lastPad=pad;
  $('pad-hint').textContent=pad?(haptics.supported?'标准布局已识别，支持游戏震动反馈。':'标准布局已识别，但浏览器未提供此手柄的震动接口。'):candidate?'当前手柄未识别为标准布局。':'连接手柄后，按一下 A 键让浏览器识别。';
  const sample=pad?mapper.sample(pad,Number($('deadzone').value)/100):{held:0,events:0};
  renderPad(pad,sample);
  if(!pad)input.samplePad(sample,false);
  if(pad && sender && !sender.failed && confirmedMode===active && !changing && !closing && !document.hidden && document.hasFocus()) {
    if(active==='demo') demoPad(pad);
    else {
      input.samplePad(sample,true);
    }
  }
  requestAnimationFrame(frame);
}
if(!window.isSecureContext) notice('请通过启动脚本提供的本机地址打开控制台。',true);
else if(!navigator.serial) notice('当前浏览器未提供 Web Serial，请使用电脑上的 Chrome 或 Edge。',true);
createNumberSteppers();showDemo(defaults);status();requestAnimationFrame(frame);
restorePort();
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
