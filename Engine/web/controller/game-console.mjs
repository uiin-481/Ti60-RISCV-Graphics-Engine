import {encodeCommand, parseCommandReply} from './protocols/game.mjs';
import {mountGlassSelects} from './select.mjs';
import {trackGlassSurface} from './glass.mjs';

export function mountGameConsole(root, send) {
  let fieldId=0;
  const field=(name,label,choices,selected='')=>{
    const id='starport-choice-'+(++fieldId);
    return `<div class="command-field"><label for="${id}">${label}</label><select id="${id}" name="${name}">${choices.map(([value,text])=>`<option value="${value}" ${String(value)===String(selected)?'selected':''}>${text}</option>`).join('')}</select></div>`;
  };
  const numbers=n=>Array.from({length:n},(_,i)=>[i+1,String(i+1)]);
  const evolution=[['plasma','等离子场'],['lance','轨道光枪'],['nova','新星链'],['pierce','穿透'],['blast','爆裂'],['hunt','追击'],['rail','轨道刺'],['armor','破甲'],['cluster','集束']];
  root.innerHTML=`
    <header class="command-heading"><div><span class="eyebrow">STARPORT</span><h2>游戏指令</h2></div><p class="hint">选择操作后点击执行，无需输入指令。修改战局需先开始游戏，暂停时也可使用。</p></header>
    <div class="command-grid">
      <section><h3>敌人与无敌</h3>
        <form data-action="spawn" class="command-row">${field('kind','敌人类型',[['chaser','追击者'],['sprinter','冲刺者'],['armored','重甲敌人'],['stealth','隐身敌人']])}<div class="command-field command-number"><label for="starport-spawn-count">数量</label><input id="starport-spawn-count" name="count" type="number" inputmode="numeric" min="1" max="256" step="1" value="12" required></div><button type="submit" class="button glass">生成</button></form>
        <form data-action="god" class="command-row">${field('value','无敌模式',[['on','开启'],['off','关闭']])}<button type="submit" class="button glass">应用</button></form>
        <p class="hint">普通敌人总数最多 256。无敌免伤，并暂停生存倒计时。</p>
      </section>
      <section><h3>武器与成长</h3>
        <form data-action="weapon" class="command-row">${field('value','武器模式',[['bolt normal','普通弹'],['bolt pierce','穿透弹'],['bolt blast','爆裂弹'],['drone orbit','环绕无人机'],['drone hunt','追击无人机'],['boost on','开启武器强化'],['boost off','关闭武器强化']])}<button type="submit" class="button glass">切换</button></form>
        <form data-action="upgrade" class="command-row">${field('kind','升级属性',[['damage','伤害'],['rate','射速'],['count','弹数'],['hp','生命'],['speed','移速'],['pickup','拾取范围'],['drone','无人机'],['wave','冲击波'],['all','全部属性']])}${field('count','级数',numbers(20),1)}<button type="submit" class="button glass">升级</button></form>
        <form data-action="evolve" class="command-row">${field('value','进化路线',[...evolution.map(([value,label])=>['preset '+value,label+' · 补齐前置']),...evolution.map(([value,label])=>[value,label+' · 仅本项']),['reset','重置进化路线']])}<button type="submit" class="button glass">应用</button></form>
        <p class="hint">路线冲突时，先选择“重置进化路线”。</p>
      </section>
      <section><h3>Boss 控制</h3>
        <form data-action="boss" class="command-row">${field('value','Boss 操作',[['spawn','立即召唤'],['phase 1','第一阶段'],['phase 2','第二阶段'],['phase 3','第三阶段'],['phase 4','最终段'],['kill','击败 Boss'],['mode on','开启提前登场'],['mode off','关闭提前登场'],['status','查询 Boss 状态']])}<button type="submit" class="button glass">执行</button></form>
        <p class="hint">阶段切换需要已有 Boss，最终段带 15 秒过载倒计时。提前登场为生存 3 分 30 秒；正常终局为五分钟。</p>
        <form data-action="query" class="command-row">${field('value','查询与帮助',[['status','游戏状态'],['weapons','武器状态'],['upgrades','属性数值'],['evolutions','当前进化'],['help 1','指令概览'],['help 2','敌人与演示帮助'],['help 3','武器帮助'],['help 4','升级帮助'],['help 5','进化帮助'],['help boss','Boss 帮助']])}<button type="submit" class="button glass">查询</button></form>
      </section>
    </div>
    <output class="command-status" role="status" aria-live="polite">连接开发板并选择游戏模式后可执行。</output>
    <ol class="command-log" aria-label="板端操作结果"></ol>`;
  mountGlassSelects(root);
  for(const button of root.querySelectorAll('button[type="submit"]')) trackGlassSurface(button);
  const output=root.querySelector('output'),log=root.querySelector('.command-log');
  let available=false,pending=null,timer=null,sequence=1+Math.floor(Math.random()*65535);
  function refresh() {
    for(const button of root.querySelectorAll('button[type="submit"]')) button.disabled=!available || !!pending;
    root.setAttribute('aria-busy',String(!!pending));
  }
  function feedback(message,error=false) {output.textContent=message;output.classList.toggle('error',error);}
  function finish(message,ok) {
    clearTimeout(timer);
    const item=document.createElement('li'),command=document.createElement('code'),result=document.createElement('span');
    command.textContent=pending.label;result.textContent=message;item.classList.toggle('error',!ok);
    item.append(command,result);log.prepend(item);
    while(log.children.length>8) log.lastElementChild.remove();
    pending=null;refresh();feedback(message,!ok);
  }
  async function execute(line,label) {
    if(!available || pending) return;
    let bytes;
    try {bytes=encodeCommand(line.trim(),sequence);}
    catch(error) {feedback(error.message,true);return;}
    const request={id:sequence,line:line.trim(),label};sequence=sequence%65535+1;pending=request;refresh();
    feedback('正在发送，等待板端执行结果…');
    timer=setTimeout(()=>{if(pending===request) finish('未收到板端确认，执行结果未知。请先查询状态。',false);},5000);
    try {if(await send(bytes)===false) throw new Error('连接已断开');}
    catch(error) {if(pending===request) finish('发送失败：'+error.message,false);}
  }
  root.addEventListener('submit',event=>{
    event.preventDefault();const form=event.target;
    if(!form.reportValidity()) return;
    const value=name=>form.elements.namedItem(name).value;
    const selected=name=>form.elements.namedItem(name).selectedOptions[0].textContent;
    switch(form.dataset.action) {
      case 'spawn': execute(`spawn ${value('kind')} ${value('count')}`,`生成 ${value('count')} 个${selected('kind')}`);break;
      case 'god': execute(`god ${value('value')}`,`${selected('value')}无敌`);break;
      case 'upgrade': execute(`upgrade ${value('kind')} ${value('count')}`,`${selected('kind')}升级 ${value('count')} 级`);break;
      case 'weapon': execute(`weapon ${value('value')}`,selected('value'));break;
      case 'evolve': execute(`evolve ${value('value')}`,selected('value'));break;
      case 'boss': execute(`boss ${value('value')}`,selected('value'));break;
      case 'query': execute(value('value'),selected('value'));break;
    }
  });
  refresh();
  return {
    setAvailable(value) {
      if(available===!!value) return;
      available=!!value;
      if(!available && pending) finish('连接或模式已改变，执行结果未确认。',false);
      refresh();
    },
    onLine(line) {
      const reply=parseCommandReply(line);
      if(!reply) return false;
      if(pending && reply.id===pending.id) finish((reply.ok?'已执行：':'未执行：')+reply.message,reply.ok);
      return true;
    }
  };
}
