export const keyMap=Object.freeze({KeyW:1,ArrowUp:1,KeyS:2,ArrowDown:2,KeyA:4,ArrowLeft:4,KeyD:8,ArrowRight:8,Enter:16,KeyP:32,Escape:64,KeyR:128,Space:256,ShiftLeft:512,ShiftRight:512,KeyF:1024,Home:2048});
export function directions(value) { if((value&3)===3)value&=~3;if((value&12)===12)value&=~12;return value&15; }
// Ownership changes only on a new deliberate action, never on a held-state refresh.
export class InputState {
  constructor(send) { this.send=send;this.owner='';this.held=0; }
  update(source,held,events=0,takeover=false) {
    held=directions(held)|(held&4096);
    if(takeover && (held||events)) this.owner=source;
    if(this.owner!==source) return;
    if(takeover || held!==this.held || events) { this.held=held;this.send(held,events,takeover,source); }
  }
  release(source=this.owner) { if(source!==this.owner)return; if(this.owner)this.send(0,0,false,this.owner);this.owner='';this.held=0; }
  heartbeat() { if(this.owner && this.held)this.send(this.held,0,false,this.owner); }
}

export function mountInput({send,onChange=()=>{},decorate=()=>{}}) {
  let ready=null,keys=new Set(),padHeld=0,stickPointer=null,touchHeld=0;
  const pointers=new Map(),landscape=matchMedia('(max-width: 1000px) and (max-height: 600px) and (orientation: landscape)');
  const panel=document.createElement('section');panel.className='touch-controls';panel.setAttribute('aria-label','手机游戏控制');
  const icon=path=>`<svg viewBox="0 0 24 24" aria-hidden="true" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">${path}</svg>`;
  const dash=icon('<path d="m13 3-8 11h6l-1 7 9-12h-6z"/>');
  const burst=icon('<path d="m12 2 2.2 6.2L21 6l-3.2 6 4.2 4-7 .3L12 22l-3-5.7-7-.3 4.2-4L3 6l6.8 2.2z"/>');
  const pause=icon('<path d="M8 5v14M16 5v14"/>'),restart=icon('<path d="M4 10a8 8 0 1 1 1 8M4 4v6h6"/>');
  const gear=icon('<path d="m9 3-1 3-3 1-2 4 2 2v4l4 3 3-1 3 1 4-3v-4l2-2-2-4-3-1-1-3z"/><circle cx="12" cy="12" r="3"/>');
  panel.innerHTML=`
    <header class="touch-head">
      <div class="touch-brand"><span class="touch-brand-mark">${icon('<path d="m12 3 9 5-9 5-9-5Zm-9 9 9 5 9-5M3 16l9 5 9-5"/>')}</span><strong>STARPORT</strong><span class="touch-status" role="status">等待连接</span></div>
      <div class="touch-tools"><button type="button" class="touch-tool glass touch-stop" aria-label="停止控制">${icon('<rect x="6" y="6" width="12" height="12" rx="3"/>')}<span>停止</span></button><button type="button" class="touch-tool glass touch-settings-button">${gear}<span class="touch-settings-label">设置</span></button></div>
    </header>
    <div class="touch-deck">
      <div class="touch-movement"><div class="touch-stick glass" role="group" aria-label="八方向虚拟摇杆"><svg class="touch-directions" viewBox="0 0 200 200" aria-hidden="true"><path d="m96 20 4-4 4 4m0 160-4 4-4-4m-76-84-4 4 4 4m160 0 4-4-4-4"/><circle cx="100" cy="100" r="74"/><path d="m47 47 3 3m100 100 3 3m-106 0 3-3m100-100 3-3"/></svg><span class="touch-stick-knob glass"><span></span></span></div><span class="touch-zone-label">移动</span></div>
      <div class="touch-middle"><div class="touch-system"><button type="button" data-event="32" class="touch-system-key glass" aria-label="暂停 / 继续">${pause}<span>暂停</span></button><button type="button" data-event="128" class="touch-system-key glass" aria-label="重开">${restart}<span>重开</span></button><button type="button" data-event="2048" class="touch-system-key glass" aria-label="返回封面">${icon('<path d="m3 10 9-7 9 7v10H3zM9 20v-7h6v7"/>')}<span>封面</span></button></div></div>
      <div class="touch-actions"><span class="touch-action-orbit" aria-hidden="true"></span><button type="button" data-event="512" class="touch-key touch-dash glass" aria-label="冲刺">${dash}<span>冲刺</span></button><button type="button" data-event="256" class="touch-key touch-burst glass" aria-label="爆发">${burst}<span>爆发</span></button><button type="button" data-event="16" class="touch-key touch-confirm glass" aria-label="开始 / 确认">${icon('<path d="m6 12 4 4 8-8"/>')}<span>确认</span></button><button type="button" data-event="64" class="touch-key touch-back glass" aria-label="神鸟切换 / 暂停时继续">${icon('<path d="M8 7 3 12l5 5M3 12h12a5 5 0 0 1 5 5"/>')}<span>神鸟</span></button></div>
    </div>`;
  document.getElementById('game-panel').prepend(panel);
  for(const element of panel.querySelectorAll('.glass'))decorate(element);
  const stick=panel.querySelector('.touch-stick'),knob=panel.querySelector('.touch-stick-knob'),state=new InputState((...args)=>{Promise.resolve(send(...args)).catch(()=>{});onChange(args[3]);});
  const formTarget=target=>target?.closest?.('input,textarea,select,button,[role="combobox"],[contenteditable="true"]');
  const usable=()=>ready&&!document.hidden&&document.hasFocus();
  function release() { state.release();keys.clear();touchHeld=0;stickPointer=null;pointers.clear();knob.style.transform='';panel.querySelectorAll('.pressed').forEach(el=>el.classList.remove('pressed'));onChange(''); }
  function layout() { const game=!document.getElementById('game-panel').hidden;document.body.classList.toggle('touch-play',landscape.matches&&game); }
  function heldKeys() { let bits=0;for(const code of keys)bits|=keyMap[code]&15;return directions(bits); }
  document.addEventListener('keydown',event=>{
    const bit=keyMap[event.code];if(!bit||!usable()||formTarget(event.target)||event.ctrlKey||event.metaKey||event.altKey||event.isComposing)return;
    event.preventDefault();if(event.repeat||keys.has(event.code))return;
    keys.add(event.code);state.update('键盘',heldKeys(),bit&~15,true);
  });
  document.addEventListener('keyup',event=>{if(!keys.delete(event.code))return;event.preventDefault();state.update('键盘',heldKeys());});
  document.addEventListener('focusin',event=>{if(formTarget(event.target)&&!panel.contains(event.target))release();});
  const point=event=>{const rect=stick.getBoundingClientRect(),radius=rect.width*.36;let x=(event.clientX-rect.left-rect.width/2)/radius,y=(event.clientY-rect.top-rect.height/2)/radius;const length=Math.hypot(x,y);if(length>1){x/=length;y/=length;}knob.style.transform=`translate(${x*radius}px,${y*radius}px)`;return (x<-.3?4:x>.3?8:0)|(y<-.3?1:y>.3?2:0);};
  stick.addEventListener('pointerdown',event=>{if(!usable()||stickPointer!==null)return;event.preventDefault();stickPointer=event.pointerId;stick.setPointerCapture(event.pointerId);touchHeld=point(event);state.update('触控',touchHeld,0,true);});
  stick.addEventListener('pointermove',event=>{if(event.pointerId!==stickPointer)return;const next=point(event),fresh=next!==touchHeld&&next!==0;touchHeld=next;state.update('触控',touchHeld,0,fresh);});
  function releaseStick(event){if(event.pointerId!==stickPointer)return;stickPointer=null;touchHeld=0;knob.style.transform='';state.update('触控',0);}
  for(const type of ['pointerup','pointercancel','lostpointercapture'])stick.addEventListener(type,releaseStick);
  for(const button of panel.querySelectorAll('[data-event]')) {
    button.addEventListener('pointerdown',event=>{if(!usable()||pointers.has(event.pointerId))return;event.preventDefault();button.setPointerCapture(event.pointerId);pointers.set(event.pointerId,button);button.classList.add('pressed');state.update('触控',touchHeld,Number(button.dataset.event),true);});
    const up=event=>{if(pointers.get(event.pointerId)!==button)return;pointers.delete(event.pointerId);if(![...pointers.values()].includes(button))button.classList.remove('pressed');};
    for(const type of ['pointerup','pointercancel','lostpointercapture'])button.addEventListener(type,up);
    button.addEventListener('click',event=>{if(event.detail===0&&usable())state.update('触控',touchHeld,Number(button.dataset.event),true);});
  }
  panel.querySelector('.touch-stop').addEventListener('click',()=>{release();document.dispatchEvent(new Event('stop-game-input'));});
  panel.querySelector('.touch-settings-button').addEventListener('click',event=>{release();const settings=document.body.classList.toggle('touch-settings');event.currentTarget.querySelector('.touch-settings-label').textContent=settings?'返回操控':'设置';});
  window.addEventListener('blur',release);window.addEventListener('pagehide',release);
  document.addEventListener('visibilitychange',()=>{if(document.hidden)release();});
  landscape.addEventListener('change',()=>{release();document.body.classList.remove('touch-settings');panel.querySelector('.touch-settings-label').textContent='设置';layout();});
  setInterval(()=>{if(usable())state.heartbeat();else if(state.owner)release();},100);
  return {
    state,release,
    setReady(value) { if(ready&&!value)release();const changed=ready!==!!value;ready=!!value;if(changed){panel.dataset.ready=String(ready);panel.querySelector('.touch-status').textContent=ready?'已连接':'等待连接';panel.querySelectorAll('[data-event]').forEach(button=>button.disabled=!ready);}layout(); },
    samplePad(sample,present=true) {const fresh=!!sample.events||!!(sample.held&&sample.held!==padHeld);padHeld=sample.held;if(!present){state.release('手柄');return;}if(usable())state.update('手柄',sample.held,sample.events,fresh);},
    resetPad() {padHeld=0;state.release('手柄');}
  };
}
