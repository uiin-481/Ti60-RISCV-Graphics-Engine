import test from 'node:test';
import assert from 'node:assert/strict';
import {readFileSync} from 'node:fs';
import vm from 'node:vm';
import {encodeCommand,parseCommandReply} from '../protocols/game.mjs';

function consoleHarness(send=async()=>{}) {
  const counters={disabled:0,attributes:0};
  const element=()=>({textContent:'',classList:{toggle(){}},children:[],
    append(...nodes){this.children.push(...nodes);}});
  const output=element(),log=element();
  log.prepend=function(item){this.children.unshift(item);};
  const callbacks={},timers=new Map();let nextTimer=0;
  const root={buttons:[],attributes:{},
    set innerHTML(html) {
      this.buttons=[...html.matchAll(/<button type="submit"/g)].map(()=>({
        get disabled(){return this.value;},set disabled(value){this.value=value;counters.disabled++;}}));
    },
    querySelector(selector){return selector==='output'?output:log;},
    querySelectorAll(){return this.buttons;},
    setAttribute(name,value){this.attributes[name]=value;counters.attributes++;},
    addEventListener(name,callback){callbacks[name]=callback;}};
  // Execute the real module with its visual dependencies stubbed.
  const source=readFileSync(new URL('../game-console.mjs',import.meta.url),'utf8')
    .replace(/^import .*;\r?$/gm,'').replace('export function mountGameConsole','function mountGameConsole');
  const mount=vm.runInNewContext(source+'\nmountGameConsole;',{
    encodeCommand,parseCommandReply,mountGlassSelects(){},trackGlassSurface(){},
    document:{createElement:element},
    setTimeout(fn){const id=++nextTimer;timers.set(id,fn);return id;},
    clearTimeout(id){timers.delete(id);}});
  const control=mount(root,send);
  return {control,root,output,log,counters,timers,
    submit(){callbacks.submit({preventDefault(){},target:{reportValidity:()=>true,dataset:{action:'query'},
      elements:{namedItem:()=>({value:'status',selectedOptions:[{textContent:'游戏状态'}]})}}});}};
}

test('console preserves a single pending command and only accepts its matching reply',async()=>{
  const sent=[],h=consoleHarness(async bytes=>sent.push(bytes));
  h.submit();assert.equal(sent.length,0);
  h.control.setAvailable(true);h.submit();h.submit();
  assert.equal(sent.length,1);assert.equal(h.root.attributes['aria-busy'],'true');
  const id=sent[0][2]|sent[0][3]<<8;
  h.control.onLine(`SP ${id%65535+1} OK unrelated`);
  assert.equal(h.log.children.length,0);
  h.control.setAvailable(true);assert.ok(h.root.buttons.every(button=>button.disabled));
  h.control.onLine(`SP ${id} OK Game running`);
  h.control.onLine(`SP ${id} OK duplicate`);
  assert.equal(h.log.children.length,1);assert.equal(h.timers.size,0);
  assert.ok(h.root.buttons.every(button=>!button.disabled));
  h.submit();assert.equal(sent.length,2);
  h.control.setAvailable(false);
  assert.equal(h.log.children.length,2);assert.equal(h.timers.size,0);
  assert.ok(h.root.buttons.every(button=>button.disabled));
  assert.match(h.output.textContent,/未确认/);
});

test('unchanged availability avoids redundant DOM writes while transitions still update controls',()=>{
  const h=consoleHarness();h.control.setAvailable(true);
  const before={...h.counters};
  for(let i=0;i<5000;i++) h.control.setAvailable(true);
  const changes={disabled:h.counters.disabled-before.disabled,attributes:h.counters.attributes-before.attributes};
  console.log('CONSOLE_AVAILABILITY_COST '+JSON.stringify({updates:5000,buttons:h.root.buttons.length,...changes}));
  assert.deepEqual(changes,{disabled:0,attributes:0});
  h.control.setAvailable(false);assert.ok(h.root.buttons.every(button=>button.disabled));
  h.control.setAvailable(true);assert.ok(h.root.buttons.every(button=>!button.disabled));
});
