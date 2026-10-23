import {createGlassSelection,trackGlassSurface} from './glass.mjs';

let opened=null;
const clamp=(value,min,max)=>Math.max(min,Math.min(max,value));
const icon=path=>{
  const svg=document.createElementNS('http://www.w3.org/2000/svg','svg');
  svg.setAttribute('viewBox','0 0 24 24');svg.setAttribute('aria-hidden','true');svg.classList.add('icon');
  const line=document.createElementNS(svg.namespaceURI,'path');line.setAttribute('d',path);svg.append(line);return svg;
};

function createSelect(select) {
  // The existing form field owns the value; the button and menu render that same field.
  const wrapper=document.createElement('div');wrapper.className='glass-select';
  select.before(wrapper);wrapper.append(select);select.hidden=true;
  const button=document.createElement('button');button.type='button';button.id=select.id+'-button';button.className='select-trigger';
  button.setAttribute('role','combobox');button.setAttribute('aria-haspopup','listbox');button.setAttribute('aria-expanded','false');
  const label=document.querySelector(`label[for="${select.id}"]`);
  if(label) { label.id ||= select.id+'-label';label.htmlFor=button.id;button.setAttribute('aria-labelledby',label.id); }
  const value=document.createElement('span');value.className='select-value';
  button.append(value,icon('m6 9 6 6 6-6'));
  const menu=document.createElement('div');menu.className='select-menu glass';menu.id=select.id+'-menu';menu.hidden=true;
  menu.setAttribute('role','listbox');
  if(label) menu.setAttribute('aria-labelledby',label.id);
  button.setAttribute('aria-controls',menu.id);
  // The glass surface stays fixed while only its inner viewport scrolls.
  const scroll=document.createElement('div');scroll.className='select-scroll';menu.append(scroll);
  const options=document.createElement('div');options.className='select-options';scroll.append(options);
  wrapper.append(button,menu);
  const resizeGlass=trackGlassSurface(menu);
  const syncHighlight=createGlassSelection(options,':scope > [role="option"]',':scope > [data-active]');
  let active=0,rows=[],signature='',search='',searchTimer;

  function mark(index,immediate=false) {
    if(menu.hidden || !rows.length) return;
    active=clamp(index,0,rows.length-1);
    rows.forEach((row,i)=>{ row.toggleAttribute('data-active',i===active);row.setAttribute('aria-selected',String(i===active)); });
    button.setAttribute('aria-activedescendant',rows[active].id);
    const top=rows[active].offsetTop+options.offsetTop,bottom=top+rows[active].offsetHeight;
    if(top<scroll.scrollTop) scroll.scrollTop=top;
    else if(bottom>scroll.scrollTop+scroll.clientHeight) scroll.scrollTop=bottom-scroll.clientHeight;
    syncHighlight(immediate);
  }

  function render() {
    const lens=options.querySelector('.liquid-selection');
    rows=[...select.options].map((option,index)=>{
      const row=document.createElement('div');row.className='select-option';row.id=select.id+'-option-'+index;
      row.setAttribute('role','option');row.setAttribute('aria-selected',String(index===select.selectedIndex));
      row.toggleAttribute('data-checked',index===select.selectedIndex);
      row.setAttribute('aria-disabled',String(option.disabled));
      const text=document.createElement('span');text.textContent=option.label;text.title=option.label;
      row.append(text,icon('m5 12 4 4L19 6'));
      row.addEventListener('pointermove',event=>{ if(event.pointerType==='mouse' && !option.disabled) mark(index); });
      row.addEventListener('click',()=>{ if(!option.disabled) { mark(index);commit(); } });
      return row;
    });
    options.replaceChildren(...rows,lens);
  }

  function position() {
    if(menu.hidden) return;
    const rect=button.getBoundingClientRect(),viewport=window.visualViewport;
    const left=viewport?.offsetLeft??0,top=viewport?.offsetTop??0;
    const width=viewport?.width??window.innerWidth,height=viewport?.height??window.innerHeight;
    if(!rect.width || rect.bottom<top || rect.top>top+height) { close();return; }
    const shell=getComputedStyle(document.querySelector('.shell'));
    const insetLeft=Math.max(12,parseFloat(shell.paddingLeft)),insetRight=Math.max(12,parseFloat(shell.paddingRight));
    const menuWidth=Math.min(Math.max(rect.width,220),width-insetLeft-insetRight);
    menu.style.width=menuWidth+'px';menu.style.maxHeight='none';
    const below=top+height-12-rect.bottom-8,above=rect.top-top-12-8;
    const natural=menu.scrollHeight+2,up=below<Math.min(natural,240) && above>below;
    const available=Math.max(0,up?above:below),menuHeight=Math.min(natural,available,360);
    menu.style.maxHeight=menuHeight+'px';
    menu.style.left=clamp(rect.left,left+insetLeft,left+width-insetRight-menuWidth)+'px';
    menu.style.top=(up?rect.top-8-menuHeight:rect.bottom+8)+'px';
    menu.style.setProperty('--menu-offset',up?'6px':'-6px');
    menu.style.transformOrigin=up?'bottom center':'top center';
    resizeGlass();
  }

  function close(focus=false) {
    menu.hidden=true;button.setAttribute('aria-expanded','false');button.removeAttribute('aria-activedescendant');
    syncHighlight();
    if(opened===control) opened=null;
    search='';clearTimeout(searchTimer);
    if(focus) button.focus({preventScroll:true});
  }

  function open() {
    if(button.disabled) return;
    if(opened && opened!==control) opened.close();
    button.focus({preventScroll:true});
    render();menu.hidden=false;button.setAttribute('aria-expanded','true');opened=control;
    position();mark(Math.max(0,select.selectedIndex),true);
  }

  function commit(focus=true) {
    if(menu.hidden || !rows[active] || select.options[active].disabled) return;
    const changed=select.selectedIndex!==active;
    select.selectedIndex=active;close(focus);sync();
    if(changed) {
      select.dispatchEvent(new Event('input',{bubbles:true}));
      select.dispatchEvent(new Event('change',{bubbles:true}));
    }
  }

  function step(direction) {
    let next=active+direction;
    while(next>=0 && next<rows.length && select.options[next].disabled) next+=direction;
    if(next>=0 && next<rows.length) mark(next);
  }

  function sync() {
    value.textContent=select.selectedOptions[0]?.label??'请选择';
    button.title=value.textContent;button.disabled=select.disabled || !select.options.length;
    const next=[...select.options].map(option=>[option.value,option.label,option.disabled,option.selected].join(':')).join('|');
    if(!menu.hidden) {
      if(button.disabled || !button.getClientRects().length) close();
      else if(next!==signature) { render();position();mark(Math.max(0,select.selectedIndex),true); }
    }
    signature=next;
  }

  // 选项点击期间保持焦点在组合框，避免游戏面板先获焦而提前关闭菜单。
  // 只阻止鼠标按下的默认获焦，保留触屏拖动和列表滚动。
  menu.addEventListener('mousedown',event=>{ if(event.button===0) event.preventDefault(); });
  button.addEventListener('click',()=>menu.hidden?open():close());
  button.addEventListener('keydown',event=>{
    const key=event.key,wasOpen=!menu.hidden;
    if(key==='Escape' && wasOpen) { event.preventDefault();event.stopPropagation();close(true);return; }
    if(key==='Tab') { if(wasOpen) commit(false);return; }
    if(key==='Enter' || key===' ') { event.preventDefault();wasOpen?commit():open();return; }
    if(['ArrowDown','ArrowUp','Home','End','PageDown','PageUp'].includes(key)) {
      event.preventDefault();
      if(event.altKey && key==='ArrowUp' && wasOpen) { commit();return; }
      if(!wasOpen) open();
      if(key==='Home') mark(0);
      else if(key==='End') mark(rows.length-1);
      else if(wasOpen) for(let i=0;i<(key.startsWith('Page')?10:1);i++) step(key==='ArrowDown'||key==='PageDown'?1:-1);
      return;
    }
    if(key.length===1 && !event.ctrlKey && !event.metaKey && !event.altKey) {
      event.preventDefault();if(!wasOpen) open();
      search+=key.toLocaleLowerCase();clearTimeout(searchTimer);searchTimer=setTimeout(()=>search='',650);
      const query=[...search].every(char=>char===search[0])?search[0]:search;
      for(let offset=1;offset<=rows.length;offset++) {
        const index=(active+offset)%rows.length;
        if(!select.options[index].disabled && select.options[index].label.toLocaleLowerCase().startsWith(query)) { mark(index);break; }
      }
    }
  });
  select.addEventListener('change',sync);
  const control={wrapper,menu,close,position,sync};sync();return control;
}

const controls=new Map();
export function mountGlassSelects(root=document) {
  for(const select of root.querySelectorAll('select')) {
    if(!controls.has(select)) controls.set(select,createSelect(select));
  }
}
mountGlassSelects();
export function syncGlassSelects() { for(const control of controls.values()) control.sync(); }
document.addEventListener('pointerdown',event=>{ if(opened && !opened.wrapper.contains(event.target)) opened.close(); });
document.addEventListener('focusin',event=>{ if(opened && !opened.wrapper.contains(event.target)) opened.close(); });
window.addEventListener('scroll',event=>{ if(opened && !opened.menu.contains(event.target)) opened.position(); },true);
window.addEventListener('resize',()=>opened?.position());
window.visualViewport?.addEventListener('resize',()=>opened?.position());
window.visualViewport?.addEventListener('scroll',()=>opened?.position());
window.addEventListener('blur',()=>opened?.close());
