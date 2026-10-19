import {GamepadInput, PacketWriter} from './protocols/game.mjs';
import {defaults, encode, parseTelemetry} from './protocols/demo.mjs';
import {MODE, encodeMode} from './protocols/mode.mjs';

const $=id=>document.getElementById(id);
const mapper=new GamepadInput();
const demoFields=['count','size','concentrated','mode','speed'];
let port=null, reader=null, readTask=null, sender=null;
let connecting=false, closing=false, changing=false, active='game', armed=false;
let selected='', selectedIdentity='', knownPads='', lastPad=null, lastHeld=null;
let shoulders=0, demoMask=0, paused=0, sent=0, sentBytes=0;
let confirmedMode=null;

function notice(text,error=false) {
  $('notice').textContent=text;
  $('notice').classList.toggle('error',error);
}
function status() {
  const connected=!!port && !!sender && !sender.failed && !closing;
  const busy=connecting || changing || closing;
  $('connect').disabled=!!port || busy || !navigator.serial || !window.isSecureContext;
  $('connect').textContent=connecting?'正在连接…':'连接串口';
  $('disconnect').disabled=!port || busy;
  $('arm').disabled=!connected || confirmedMode!==active || !lastPad || armed || busy;
  $('release').disabled=!connected || busy;
  $('gamepads').disabled=busy;
  $('port-dot').classList.toggle('on',connected);
  $('pad-dot').classList.toggle('on',!!lastPad);
  $('send-dot').classList.toggle('on',armed && active==='game');
  $('control-state').textContent=armed?'手柄控制中':connected && lastPad?'手柄可以启用':'手柄未启用';
  $('control-state').classList.toggle('on',armed);
  $('send-label').textContent=armed?'手柄控制中':'仅预览';
  for(const id of ['apply','pause','reset']) $(id).disabled=!connected || busy || active!=='demo';
  $('set-population').disabled=!connected || busy || active!=='game';
  for(const name of ['game','demo']) {
    const tab=$('tab-'+name);
    tab.disabled=busy;
    tab.setAttribute('aria-selected',String(name===active));
    tab.tabIndex=name===active?0:-1;
    $(name+'-panel').hidden=name!==active;
  }
}
function padMask(pad) {
  let bits=0;
  for(const i of [4,5,8,9,12,13,14,15]) if(pad?.buttons[i]?.pressed) bits|=1<<i;
  return bits;
}
function resetInput() {
  mapper.reset(lastPad);lastHeld=null;demoMask=padMask(lastPad);
  shoulders=(lastPad?.buttons[4]?.pressed?1:0)|(lastPad?.buttons[5]?.pressed?2:0);
}
function sendGame(held,events=0) {
  return sender && !sender.failed?sender.send(held,events):Promise.resolve();
}
function writeError(error) {
  armed=false;resetInput();status();
  notice(`串口发送失败：${error.message}。请重新连接串口。`,true);
}
async function stopControl(message,releaseAll=false) {
  const release=active==='game' && (armed || releaseAll);
  armed=false;resetInput();status();
  if(message) notice(message);
  if(release) await sendGame(0).catch(()=>{});
}
async function switchPanel(next) {
  if(next===active || changing || closing || connecting) return;
  changing=true;status();
  try {
    await stopControl(undefined,active==='game');
    if(sender) await sender.tail;
    active=next;resetInput();
    if(sender && !sender.failed) await selectApplication();
    else notice('已选择'+(next==='demo'?'渲染Demo':'像素游戏')+'，连接串口后会切换板端画面。');
  } catch(error) {
    notice('切换指令发送失败：'+error.message,true);
  } finally { changing=false;status(); }
}
async function selectApplication() {
  confirmedMode=null;status();
  notice('正在切换'+(active==='demo'?'渲染Demo':'像素游戏')+'…');
  await sender.enqueue(encodeMode(active));
  if(active==='demo') await sendDemo();
  else await sendGame(0);
}
for(const name of ['demo','game']) $('tab-'+name).addEventListener('click',()=>switchPanel(name));
$('tab-demo').parentElement.addEventListener('keydown',async event=>{
  if(!['ArrowLeft','ArrowRight','Home','End'].includes(event.key)) return;
  event.preventDefault();
  const next=event.key==='Home'?'demo':event.key==='End'?'game':active==='demo'?'game':'demo';
  await switchPanel(next);$('tab-'+active).focus();
});

function telemetry(line) {
  if(/^APP [01]$/.test(line)) {
    confirmedMode=Number(line.slice(4))===MODE.demo?'demo':'game';
    if(confirmedMode===active) notice('开发板已切换到'+(active==='demo'?'渲染Demo。':'像素游戏，可启用手柄操作。'));
    status();return;
  }
  if(line.startsWith('BITBLT_ERROR') || line.startsWith('SURVIVOR_ERROR') || line.startsWith('CONTROLLER_ERROR')) {
    notice('板端报告错误：'+line,true);return;
  }
  const s=parseTelemetry(line);
  if(!s) return;
  $('actual').textContent=s.mode?
    `已应用：${s.count} 个粒子 · ${s.size} × ${s.size} · ${s.concentrated?'集中重叠':'分散'}${s.paused?' · 已暂停':''}`:
    `已应用：基础展示${s.paused?' · 已暂停':''}`;
  $('fps').textContent=(s.fps10/10).toFixed(1);
  $('draw').textContent=(s.drawUs/1000).toFixed(2);
  $('max').textContent=(s.maxUs/1000).toFixed(2);
  $('cpu').textContent=(s.cpuUs/1000).toFixed(3);
  $('prep').textContent=(s.prepUs/1000).toFixed(0);
  $('errors').textContent=`${s.repeats} / ${s.errors}`;
  $('request').textContent=`板端累计接收 ${s.accepted} 条设置。当前应用值见实时回传。`;
}
async function readLoop(currentReader,currentPort) {
  const decoder=new TextDecoder();let buffer='';
  try {
    while(true) {
      const {value,done}=await currentReader.read();if(done) break;
      buffer+=decoder.decode(value,{stream:true});
      let end;
      while((end=buffer.indexOf('\n'))>=0) {
        telemetry(buffer.slice(0,end).trim());buffer=buffer.slice(end+1);
      }
      if(buffer.length>4096) buffer='';
    }
  } catch(error) {
    if(!closing) notice('串口读取中断：'+error.message,true);
  } finally {
    currentReader.releaseLock();
    if(reader===currentReader) reader=null;
    if(!closing && port===currentPort) queueMicrotask(()=>closeConnection('串口读取已停止，请重新连接。',true));
  }
}
async function closeConnection(message='串口已断开。',failed=false) {
  if(closing) return;
  closing=true;changing=true;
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
    notice(message,failed);status();
  }
}
$('connect').addEventListener('click',async()=>{
  if(port || connecting || closing) return;
  connecting=true;status();let candidate;
  try {
    candidate=await navigator.serial.requestPort();
    await candidate.open({baudRate:115200,dataBits:8,stopBits:1,parity:'none',flowControl:'none'});
    port=candidate;
    sender=new PacketWriter(port.writable.getWriter(),bytes=>{
      sent++;sentBytes+=bytes.length;
      $('sent-count').textContent=sent.toLocaleString();$('sent-bytes').textContent=sentBytes.toLocaleString();
      $('last-packet').textContent=Array.from(bytes,b=>b.toString(16).padStart(2,'0').toUpperCase()).join(' ');
    },writeError);
    reader=port.readable.getReader();readTask=readLoop(reader,port);
    const info=port.getInfo();
    $('port-label').textContent=info.usbVendorId===undefined?'串口已连接':
      `USB ${info.usbVendorId.toString(16).padStart(4,'0')}:${(info.usbProductId??0).toString(16).padStart(4,'0')}`;
    await selectApplication();
  } catch(error) {
    if(port) await closeConnection('连接失败：'+error.message,true);
    else {
      if(candidate) await candidate.close().catch(()=>{});
      notice(error.name==='NotFoundError'?'已取消选择串口。':'连接失败：'+error.message,error.name!=='NotFoundError');
    }
  } finally { connecting=false;status(); }
});
$('disconnect').addEventListener('click',()=>closeConnection());
$('arm').addEventListener('click',()=>{
  if(!port || confirmedMode!==active || !lastPad || sender?.failed || changing || document.hidden || !document.hasFocus()) return;
  resetInput();armed=true;status();
  notice(active==='game'?'手柄已启用，请保持网页在前台操作游戏。':'手柄已启用，可用方向键和肩键调整Demo负载。');
});
$('release').addEventListener('click',()=>stopControl('手柄控制已停止。',true));
$('gamepads').addEventListener('change',()=>{
  stopControl('手柄选择已改变，请重新启用。');selected=$('gamepads').value;selectedIdentity='';
});
$('deadzone').addEventListener('input',()=>{$('deadzone-value').value=$('deadzone').value+'%';});
window.addEventListener('blur',()=>stopControl(armed?'网页已失去焦点，手柄控制已停止。':undefined));
document.addEventListener('visibilitychange',()=>{
  if(document.hidden) stopControl(armed?'网页已进入后台，手柄控制已停止。':undefined);
});
window.addEventListener('pagehide',()=>stopControl());
if(navigator.serial) navigator.serial.addEventListener('disconnect',event=>{
  if(event.target===port) closeConnection('USB 串口已断开，请重新连接。',true);
});

function demoConfig() {
  return Object.fromEntries([...demoFields.map(k=>[k,Number($(k).value)]),['paused',paused]]);
}
function showDemo(c) {
  for(const key of demoFields) $(key).value=c[key];
  $('countSlider').value=c.count;paused=c.paused;$('pause').textContent=paused?'继续':'暂停';
}
async function sendDemo(reset=false) {
  if(active!=='demo' || !sender || sender.failed || !$('settings').reportValidity()) return;
  try {
    const bytes=encode(demoConfig(),reset);
    $('request').textContent='正在发送设置…';
    await sender.enqueue(bytes);
    $('request').textContent='设置已发送。当前应用值见右侧实时回传。';
  } catch(error) { $('request').textContent='设置发送失败：'+error.message; }
}
$('count').addEventListener('input',()=>{$('countSlider').value=$('count').value;});
$('countSlider').addEventListener('input',()=>{$('count').value=$('countSlider').value;});
$('settings').addEventListener('submit',event=>{event.preventDefault();sendDemo();});
$('pause').addEventListener('click',()=>{paused^=1;$('pause').textContent=paused?'继续':'暂停';sendDemo();});
$('reset').addEventListener('click',()=>{showDemo(defaults);sendDemo(true);});
async function setPopulation(value) {
  if(active!=='game' || !sender || sender.failed) return;
  if(!Number.isInteger(value) || value<0 || value>4096) { notice('请输入0–4096的整数敌人数。',true);return; }
  $('population').value=String(value);
  try { await sender.population(value);notice(`目标敌人数 ${value} 已发送，实际数量请看 HDMI 画面。`); }
  catch { /* PacketWriter reports the transport error once. */ }
}
$('population-form').addEventListener('submit',event=>{event.preventDefault();if($('population-form').reportValidity())setPopulation(Number($('population').value));});

function renderPad(pad,sample) {
  const pressed=index=>!!pad?.buttons[index]?.pressed;
  for(const [id,index] of [['b-a',0],['b-b',1],['b-x',2],['b-y',3],['b-view',8],['b-menu',9],['d-up',12],['d-down',13],['d-left',14],['d-right',15]])
    $(id).classList.toggle('active',pressed(index));
  $('left-stick').setAttribute('transform',`translate(${(pad?.axes[0]??0)*14} ${(pad?.axes[1]??0)*14})`);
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
  if(edge&(1<<4)) c.count=Math.max(0,c.count-64);
  if(edge&(1<<5)) c.count=Math.min(4096,c.count+64);
  if(edge&(1<<14)) c.size=Math.max(0,c.size-1);
  if(edge&(1<<15)) c.size=Math.min(3,c.size+1);
  if(edge&(1<<12)) c.mode^=1;
  if(edge&(1<<13)) c.concentrated^=1;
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
  }
  const candidate=pads.find(p=>String(p.index)===selected);
  const pad=candidate?.mapping==='standard' && candidate.axes.length>=2 && candidate.buttons.length>=16?candidate:null;
  const padIdentity=pad?`${pad.index}:${pad.id}`:'';
  if(padIdentity!==selectedIdentity) {
    if(armed) stopControl('手柄已断开或发生变化，请重新启用。');
    lastPad=pad;selectedIdentity=padIdentity;resetInput();status();
  }
  lastPad=pad;
  $('pad-hint').textContent=pad?'标准布局已识别，可预览摇杆和按钮。':candidate?'当前手柄未识别为标准布局。':'连接手柄后，按一下 A 键让浏览器识别。';
  const sample=pad?mapper.sample(pad,Number($('deadzone').value)/100):{held:0,events:0};
  renderPad(pad,sample);
  if(armed && pad && !changing && !closing && !document.hidden && document.hasFocus()) {
    if(active==='demo') demoPad(pad);
    else {
      const current=(pad.buttons[4]?.pressed?1:0)|(pad.buttons[5]?.pressed?2:0),edge=current&~shoulders;shoulders=current;
      if(edge===1 || edge===2) setPopulation(Math.max(0,Math.min(4096,Number($('population').value)+(edge===1?-64:64))));
      if(sample.held!==lastHeld || sample.events) { lastHeld=sample.held;sendGame(sample.held,sample.events).catch(()=>{}); }
    }
  }
  requestAnimationFrame(frame);
}
if(!window.isSecureContext) notice('请通过启动脚本提供的本机地址打开控制台。',true);
else if(!navigator.serial) notice('当前浏览器未提供 Web Serial，请使用电脑上的 Chrome 或 Edge。',true);
status();requestAnimationFrame(frame);
