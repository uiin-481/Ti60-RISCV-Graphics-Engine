/*
 * Rounded-rectangle distance adapted from shuding/liquid-glass:
 * https://github.com/shuding/liquid-glass/blob/main/liquid-glass.js
 * Refraction profile and backdrop specular compositing adapted from:
 * https://github.com/archisvaze/liquid-glass/blob/main/index.html
 *
 * MIT License
 * Copyright (c) 2025 Shu Ding
 * Copyright (c) 2026 Archis Vaze
 *
 * Permission is hereby granted, free of charge, to any person obtaining a copy
 * of this software and associated documentation files (the "Software"), to deal
 * in the Software without restriction, including without limitation the rights
 * to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
 * copies of the Software, and to permit persons to whom the Software is
 * furnished to do so, subject to the following conditions:
 *
 * The above copyright notice and this permission notice shall be included in all
 * copies or substantial portions of the Software.
 *
 * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
 * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
 * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
 * AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
 * LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
 * OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
 * SOFTWARE.
 */
// Refraction is applied to the backdrop; the controls are never filtered.
const ns='http://www.w3.org/2000/svg';
const reducedMotion=window.matchMedia('(prefers-reduced-motion: reduce)');
const hoverPointer=window.matchMedia('(hover: hover) and (pointer: fine)');
const svg=document.createElementNS(ns,'svg');
svg.classList.add('glass-definitions');
svg.setAttribute('aria-hidden','true');
svg.setAttribute('focusable','false');
const definitions=document.createElementNS(ns,'defs');
svg.append(definitions);document.body.append(svg);

function roundedRectDistance(x,y,halfWidth,halfHeight,radius) {
  const qx=Math.abs(x)-halfWidth+radius,qy=Math.abs(y)-halfHeight+radius;
  return Math.min(Math.max(qx,qy),0)+Math.hypot(Math.max(qx,0),Math.max(qy,0))-radius;
}
function lensRadii(radius,width,height,flowX=0,flowY=0) {
  return [[-1,-1],[1,-1],[1,1],[-1,1]].map(([x,y])=>
    Math.min(radius*(1+(x*flowX+y*flowY)*.12),width/2,height/2));
}
function refractionProfile(bezel,thickness) {
  const profile=new Float32Array(129),eta=1/1.52;
  for(let i=0;i<profile.length;i++) {
    const t=Math.max(.001,i/(profile.length-1)),edge=1-t;
    const height=(1-edge**4)**.25;
    const slope=edge**3/(1-edge**4)**.75;
    const normalLength=Math.hypot(slope,1),sin=slope/normalLength,cos=1/normalLength;
    const transmitted=Math.sqrt(1-eta*eta*sin*sin);
    const rayX=(transmitted-eta*cos)*sin,rayY=eta*sin*sin+transmitted*cos;
    profile[i]=rayX/rayY*(thickness+height*bezel);
  }
  return profile;
}
function lensMap(width,height,radius,motion=null) {
  const selection=motion!==null;
  const resolution=selection?1:.5;
  const canvas=document.createElement('canvas');
  canvas.width=Math.ceil(width*resolution);canvas.height=Math.ceil(height*resolution);
  const context=canvas.getContext('2d');
  const pixels=context.createImageData(canvas.width,canvas.height);
  const reflection=document.createElement('canvas');
  reflection.width=canvas.width;reflection.height=canvas.height;
  const reflectionContext=reflection.getContext('2d');
  const highlights=reflectionContext.createImageData(canvas.width,canvas.height);
  const bezel=Math.min(selection?14:26,radius,Math.min(width,height)*.4);
  const halfWidth=width/2,halfHeight=height/2;
  const flowX=motion?.x || 0,flowY=motion?.y || 0,pressure=motion?.pressure || 0;
  const energy=Math.min(1,Math.hypot(flowX,flowY));
  const thickness=(selection?16:26)*(1+energy*.24+pressure*.16)/Math.sqrt(motion?.area || 1);
  const profile=refractionProfile(bezel,thickness),radii=lensRadii(radius,width,height,flowX,flowY);
  const lightX=-.55-flowX*.18,lightY=-.83-flowY*.18,lightLength=Math.hypot(lightX,lightY);
  const vectors=new Float32Array(canvas.width*canvas.height*2);
  let maxOffset=0;
  for(let y=0;y<canvas.height;y++) for(let x=0;x<canvas.width;x++) {
    const px=(x+.5)/resolution-halfWidth,py=(y+.5)/resolution-halfHeight;
    const corner=radii[py<0?(px<0?0:1):(px<0?3:2)];
    const distance=roundedRectDistance(px,py,halfWidth,halfHeight,corner);
    let dx=0,dy=0;
    if(distance<=0 && distance>-bezel) {
      const qx=Math.abs(px)-halfWidth+corner,qy=Math.abs(py)-halfHeight+corner;
      const nx=Math.max(qx,0),ny=Math.max(qy,0),length=Math.hypot(nx,ny);
      const normalX=Math.sign(px)*(length?nx/length:Number(qx>qy));
      const normalY=Math.sign(py)*(length?ny/length:Number(qy>=qx));
      const sample=-distance/bezel*(profile.length-1),low=Math.floor(sample),mix=sample-low;
      const ahead=normalX*flowX+normalY*flowY;
      const bend=(profile[low]*(1-mix)+profile[Math.min(low+1,profile.length-1)]*mix)*(1+ahead*.12);
      dx=-(normalX-flowX*.06)*bend;dy=-(normalY-flowY*.06)*bend;

      // The narrow reflection picks up the refracted background's own colors.
      const facing=(normalX*lightX+normalY*lightY)/lightLength;
      const bandWidth=1.25+energy*.45+pressure*.25;
      const band=Math.sqrt(Math.max(0,1-(-distance/bandWidth-1)**2));
      const strength=(Math.max(0,facing)**2.5+Math.max(0,-facing)**4*.32)*band;
      const index=(y*canvas.width+x)*4,col=255*strength;
      highlights.data[index]=col;highlights.data[index+1]=col;highlights.data[index+2]=col;
      highlights.data[index+3]=255*strength*strength;
    }
    const index=(y*canvas.width+x)*2;
    vectors[index]=dx;vectors[index+1]=dy;
    maxOffset=Math.max(maxOffset,Math.abs(dx),Math.abs(dy));
  }
  const scale=Math.max(1,maxOffset*2);
  for(let i=0;i<vectors.length/2;i++) {
    const index=i*4;
    pixels.data[index]=Math.round((.5+vectors[i*2]/scale)*255);
    pixels.data[index+1]=Math.round((.5+vectors[i*2+1]/scale)*255);
    pixels.data[index+2]=128;pixels.data[index+3]=255;
  }
  context.putImageData(pixels,0,0);
  reflectionContext.putImageData(highlights,0,0);
  return {image:canvas.toDataURL(),reflection:reflection.toDataURL(),scale};
}

function createDisplacementFilter(id,blurAmount) {
  const filter=document.createElementNS(ns,'filter');
  filter.id=id;
  filter.setAttribute('filterUnits','userSpaceOnUse');
  filter.setAttribute('primitiveUnits','userSpaceOnUse');
  filter.setAttribute('color-interpolation-filters','sRGB');
  filter.setAttribute('x','0');filter.setAttribute('y','0');
  const blur=document.createElementNS(ns,'feGaussianBlur');
  blur.setAttribute('in','SourceGraphic');
  blur.setAttribute('stdDeviation',blurAmount);
  blur.setAttribute('result','soft-backdrop');
  const map=document.createElementNS(ns,'feImage');
  map.setAttribute('x','0');map.setAttribute('y','0');
  map.setAttribute('preserveAspectRatio','none');map.setAttribute('result','lens-map');
  const displacement=document.createElementNS(ns,'feDisplacementMap');
  displacement.setAttribute('in','soft-backdrop');displacement.setAttribute('in2','lens-map');
  displacement.setAttribute('scale','0');
  displacement.setAttribute('xChannelSelector','R');displacement.setAttribute('yChannelSelector','G');
  displacement.setAttribute('result','refracted');
  const saturated=document.createElementNS(ns,'feColorMatrix');
  saturated.setAttribute('in','refracted');saturated.setAttribute('type','saturate');
  saturated.setAttribute('values','2');saturated.setAttribute('result','rim-color');
  const specular=document.createElementNS(ns,'feImage');
  specular.setAttribute('x','0');specular.setAttribute('y','0');
  specular.setAttribute('preserveAspectRatio','none');specular.setAttribute('result','rim-map');
  const composite=document.createElementNS(ns,'feComposite');
  composite.setAttribute('in','rim-color');composite.setAttribute('in2','rim-map');
  composite.setAttribute('operator','in');composite.setAttribute('result','colored-reflection');
  const transfer=document.createElementNS(ns,'feComponentTransfer');
  transfer.setAttribute('in','rim-map');transfer.setAttribute('result','reflection');
  const alpha=document.createElementNS(ns,'feFuncA');
  alpha.setAttribute('type','linear');alpha.setAttribute('slope','.42');transfer.append(alpha);
  const tintBlend=document.createElementNS(ns,'feBlend');
  tintBlend.setAttribute('in','colored-reflection');tintBlend.setAttribute('in2','refracted');
  tintBlend.setAttribute('mode','normal');tintBlend.setAttribute('result','lit-backdrop');
  const lightBlend=document.createElementNS(ns,'feBlend');
  lightBlend.setAttribute('in','reflection');lightBlend.setAttribute('in2','lit-backdrop');lightBlend.setAttribute('mode','normal');
  filter.append(blur,map,displacement,saturated,specular,composite,transfer,tintBlend,lightBlend);definitions.append(filter);
  return {filter,map,displacement,specular};
}

function createLens(element,index) {
  const id='glass-lens-'+index;
  const {filter,map,displacement,specular}=createDisplacementFilter(id,element.matches('.pad-popover,.select-menu')?'3':'.1');
  let geometry='';
  let hoverFrame=0,hoverPoint;
  function clearHover() {
    cancelAnimationFrame(hoverFrame);hoverFrame=0;
    element.classList.remove('glass-hover');
  }
  function hover(event) {
    if(event.pointerType!=='mouse' || !hoverPointer.matches) return;
    if(event.target.closest('.glass')!==element) { clearHover();return; }
    hoverPoint={x:event.clientX,y:event.clientY};
    element.classList.add('glass-hover');
    if(hoverFrame) return;
    hoverFrame=requestAnimationFrame(()=>{
      const rect=element.getBoundingClientRect();
      element.style.setProperty('--hover-x',(hoverPoint.x-rect.left)+'px');
      element.style.setProperty('--hover-y',(hoverPoint.y-rect.top)+'px');
      hoverFrame=0;
    });
  }
  element.addEventListener('pointerover',hover);
  element.addEventListener('pointermove',hover);
  element.addEventListener('pointerleave',clearHover);
  window.addEventListener('blur',clearHover);
  function resize() {
    const width=element.clientWidth,height=element.clientHeight;
    if(!width || !height) return;
    const radius=Math.min(parseFloat(getComputedStyle(element).borderTopLeftRadius)-1,width/2,height/2);
    const next=[width,height,radius].join(':');
    if(next===geometry) return;
    geometry=next;
    for(const node of [filter,map,specular]) { node.setAttribute('width',width);node.setAttribute('height',height); }
    const lens=lensMap(width,height,radius);
    map.setAttribute('href',lens.image);
    specular.setAttribute('href',lens.reflection);
    displacement.setAttribute('scale',lens.scale);
    element.style.setProperty('--glass-filter',`url("#${id}")`);
  }
  return resize;
}

const surfaces=new Map([...document.querySelectorAll('.glass')].map((element,index)=>[element,createLens(element,index)]));
const pending=new Set();let resizeTimer;
const observer=new ResizeObserver(entries=>{
  for(const entry of entries) pending.add(entry.target);
  clearTimeout(resizeTimer);
  resizeTimer=setTimeout(()=>{ for(const element of pending) surfaces.get(element)();pending.clear(); },80);
});
for(const [element,resize] of surfaces) { resize();observer.observe(element); }

export function trackGlassSurface(element) {
  const resize=createLens(element,surfaces.size);
  surfaces.set(element,resize);observer.observe(element);
  return resize;
}

// One persistent lens per selector. Native buttons and radios remain the source of truth.
let selectionId=0;
export function createGlassSelection(group,itemSelector,selectedSelector) {
  const glass=document.createElement('span');
  glass.className='liquid-selection';glass.setAttribute('aria-hidden','true');
  group.append(glass);
  const id='selection-lens-'+selectionId++;
  const {filter,map,displacement,specular}=createDisplacementFilter(id,'.12');
  glass.style.setProperty('--selection-filter',`url("#${id}")`);
  const position=[0,0,0,0,0],velocity=[0,0,0,0,0],target=[0,0,0,0,0];
  let selected,hovered=null,layout='',geometry='',frame=0,lastTime=0,visible=false,pressed=false;
  let pointerId=null;
  const clamp=(value,min,max)=>Math.max(min,Math.min(max,value));

  function paint() {
    const speed=Math.hypot(velocity[0],velocity[1]);
    const pressure=clamp(position[4],0,1);
    const stretch=Math.min(30,speed*.035);
    const horizontal=speed?Math.abs(velocity[0])/speed:1;
    const vertical=speed?Math.abs(velocity[1])/speed:0;
    const width=position[2]+stretch*(horizontal-vertical*.22)+pressure*5;
    const height=position[3]+stretch*(vertical-horizontal*.25)-pressure*3;
    const x=position[0]-width/2,y=position[1]-height/2;
    const radius=Math.min(Number.parseFloat(getComputedStyle(selected).borderTopLeftRadius),width/2,height/2);
    glass.style.width=width+'px';glass.style.height=height+'px';
    glass.style.transform=`translate3d(${x}px,${y}px,0)`;
    const flowX=clamp(velocity[0]/900,-1,1),flowY=clamp(velocity[1]/900,-1,1);
    glass.style.borderRadius=lensRadii(radius,width,height,flowX,flowY).map(value=>value+'px').join(' ');
    // Only these small moving lenses regenerate their map; the large panels stay untouched.
    const w=Math.max(2,Math.round(width)),h=Math.max(2,Math.round(height));
    const area=clamp(width*height/(position[2]*position[3]),.8,1.25);
    const key=[w,h,Math.round(radius),Math.round(flowX*32),Math.round(flowY*32),Math.round(pressure*24),Math.round(area*32)].join(':');
    if(key!==geometry) {
      geometry=key;
      for(const node of [filter,map,specular]) { node.setAttribute('width',w);node.setAttribute('height',h); }
      const lens=lensMap(w,h,radius,{x:flowX,y:flowY,pressure,area});
      map.setAttribute('href',lens.image);displacement.setAttribute('scale',lens.scale);
      specular.setAttribute('href',lens.reflection);
    }
  }

  function animate(now) {
    frame=0;
    if(!visible) return;
    let remaining=Math.min(.064,(now-lastTime)/1000 || 1/60);lastTime=now;
    while(remaining>0) {
      const dt=Math.min(1/120,remaining);
      for(let i=0;i<position.length;i++) {
        const stiffness=i===4?600:330,damping=i===4?34:24;
        velocity[i]+=(stiffness*(target[i]-position[i])-damping*velocity[i])*dt;
        position[i]+=velocity[i]*dt;
      }
      remaining-=dt;
    }
    const moving=position.some((value,i)=>Math.abs(value-target[i])>.015 || Math.abs(velocity[i])>.08);
    if(!moving) { position.splice(0,position.length,...target);velocity.fill(0); }
    paint();
    if(moving) frame=requestAnimationFrame(animate);
  }

  function start(immediate=false) {
    if(immediate || reducedMotion.matches) {
      cancelAnimationFrame(frame);frame=0;
      position.splice(0,position.length,...target);velocity.fill(0);paint();
    } else if(!frame) { lastTime=performance.now();frame=requestAnimationFrame(animate); }
  }

  function sync(immediate=false) {
    if(hovered && !group.contains(hovered)) hovered=null;
    const next=hovered || group.querySelector(selectedSelector),bounds=group.getBoundingClientRect();
    if(!next || !bounds.width || !bounds.height) {
      visible=false;cancelAnimationFrame(frame);frame=0;return;
    }
    const rect=next.getBoundingClientRect();
    const x=rect.left-bounds.left-group.clientLeft+group.scrollLeft;
    const y=rect.top-bounds.top-group.clientTop+group.scrollTop;
    const nextLayout=[bounds.width,bounds.height,rect.width,rect.height,getComputedStyle(group).display].join(':');
    const reflow=!visible || nextLayout!==layout;
    if(next===selected && !reflow && !immediate) return;
    if(!hovered && group.scrollWidth>group.clientWidth && (x<group.scrollLeft || x+rect.width>group.scrollLeft+group.clientWidth)) {
      group.scrollTo({left:clamp(x+(rect.width-group.clientWidth)/2,0,group.scrollWidth-group.clientWidth),behavior:reflow || reducedMotion.matches?'instant':'smooth'});
    }
    selected=next;visible=true;layout=nextLayout;
    target.splice(0,4,x+rect.width/2,y+rect.height/2,rect.width,rect.height);
    start(immediate || reflow);
  }

  function release(event) {
    if(event && event.pointerId!==pointerId) return;
    if(!pressed) return;
    pressed=false;pointerId=null;target[4]=hovered ? .25 : 0;start();
  }
  function clearPreview() {
    if(!hovered) return;
    hovered=null;target[4]=pressed?1:0;sync();start();
  }
  if(group.matches('.tabs,.scene-picker')) {
    group.addEventListener('pointerover',event=>{
      if(event.pointerType!=='mouse' || !hoverPointer.matches) return;
      const item=[...group.querySelectorAll(itemSelector)].find(item=>item.contains(event.target));
      if(!item || item.disabled || item.getAttribute('aria-disabled')==='true' || item===hovered) return;
      hovered=item;target[4]=pressed?1:.25;sync();start();
    });
    group.addEventListener('pointerleave',clearPreview);
    group.addEventListener('keydown',clearPreview);
  }
  group.addEventListener('pointerdown',event=>{
    const item=[...group.querySelectorAll(itemSelector)].find(item=>item.contains(event.target));
    if(!item || item.disabled || event.button!==0) return;
    pressed=true;pointerId=event.pointerId;target[4]=1;start();
  });
  window.addEventListener('pointerup',release);
  window.addEventListener('pointercancel',release);
  window.addEventListener('blur',()=>{ clearPreview();release(); });
  document.addEventListener('visibilitychange',()=>{ if(document.hidden) { clearPreview();release(); } });
  reducedMotion.addEventListener('change',()=>sync(true));
  // Layout changes snap to the correct row/column, rather than flying across on rotation.
  const resize=new ResizeObserver(()=>sync());
  resize.observe(group);
  window.addEventListener('resize',()=>sync(true));
  sync(true);
  return sync;
}

const selections=[
  createGlassSelection(document.querySelector('.tabs'),':scope > [role="tab"]',':scope > [aria-selected="true"]'),
  createGlassSelection(document.querySelector('.scene-picker'),':scope > .scene-option',':scope > .scene-option:has(input:checked)'),
];
export function syncGlassSelections() { for(const sync of selections) sync(); }

// The controller keeps its original SVG geometry; a clipped HTML layer refracts the page beneath it.
function controllerLensMap(width,height,paths,circles,viewBox) {
  const resolution=.5,canvas=document.createElement('canvas');
  canvas.width=Math.ceil(width*resolution);canvas.height=Math.ceil(height*resolution);
  const context=canvas.getContext('2d'),w=canvas.width,h=canvas.height;
  context.setTransform(w/viewBox.width,0,0,h/viewBox.height,0,0);
  context.fillStyle='#fff';
  for(const path of paths) context.fill(path);
  const mask=context.getImageData(0,0,w,h).data;
  context.resetTransform();
  const distance=new Float32Array(w*h),diagonal=Math.SQRT2;
  for(let i=0;i<distance.length;i++) distance[i]=mask[i*4+3]>127?1e6:0;
  // Two distance sweeps follow every curve, including the concave grip cutout.
  for(let y=0;y<h;y++) for(let x=0;x<w;x++) {
    const i=y*w+x;if(!distance[i]) continue;
    if(x) distance[i]=Math.min(distance[i],distance[i-1]+1);
    if(y) {
      distance[i]=Math.min(distance[i],distance[i-w]+1);
      if(x) distance[i]=Math.min(distance[i],distance[i-w-1]+diagonal);
      if(x+1<w) distance[i]=Math.min(distance[i],distance[i-w+1]+diagonal);
    }
  }
  for(let y=h-1;y>=0;y--) for(let x=w-1;x>=0;x--) {
    const i=y*w+x;if(!distance[i]) continue;
    if(x+1<w) distance[i]=Math.min(distance[i],distance[i+1]+1);
    if(y+1<h) {
      distance[i]=Math.min(distance[i],distance[i+w]+1);
      if(x) distance[i]=Math.min(distance[i],distance[i+w-1]+diagonal);
      if(x+1<w) distance[i]=Math.min(distance[i],distance[i+w+1]+diagonal);
    }
  }
  const bodyBezel=18,bodyProfile=refractionProfile(bodyBezel,24);
  const lenses=circles.map(circle=>{
    const scale=width/viewBox.width,radius=circle.r*scale,bezel=Math.min(7,radius*.22);
    return {x:circle.x*scale,y:circle.y*scale,radius,bezel,profile:refractionProfile(bezel,5)};
  });
  const pixels=context.createImageData(w,h),reflection=document.createElement('canvas');
  reflection.width=w;reflection.height=h;
  const reflectionContext=reflection.getContext('2d'),highlights=reflectionContext.createImageData(w,h);
  const vectors=new Float32Array(w*h*2);let maxOffset=1;
  for(let y=0;y<h;y++) for(let x=0;x<w;x++) {
    const i=y*w+x;if(!distance[i]) continue;
    let depth=distance[i]/resolution,bezel=bodyBezel,profile=bodyProfile;
    let nx=distance[y*w+Math.max(0,x-1)]-distance[y*w+Math.min(w-1,x+1)];
    let ny=distance[Math.max(0,y-1)*w+x]-distance[Math.min(h-1,y+1)*w+x];
    const px=(x+.5)/resolution,py=(y+.5)/resolution;
    for(const lens of lenses) {
      const dx=px-lens.x,dy=py-lens.y,length=Math.hypot(dx,dy),inset=lens.radius-length;
      if(inset>=0 && inset<lens.bezel) {
        depth=inset;bezel=lens.bezel;profile=lens.profile;nx=dx;ny=dy;break;
      }
    }
    if(depth>=bezel) continue;
    const length=Math.hypot(nx,ny);if(!length) continue;
    nx/=length;ny/=length;
    const sample=depth/bezel*(profile.length-1),low=Math.floor(sample),mix=sample-low;
    const bend=profile[low]*(1-mix)+profile[Math.min(low+1,profile.length-1)]*mix;
    vectors[i*2]=-nx*bend;vectors[i*2+1]=-ny*bend;
    maxOffset=Math.max(maxOffset,Math.abs(nx*bend),Math.abs(ny*bend));
    const facing=-nx*.55-ny*.83,band=Math.sqrt(Math.max(0,1-(depth/2-1)**2));
    const strength=(Math.max(0,facing)**2.5+Math.max(0,-facing)**4*.32)*band,index=i*4;
    highlights.data[index]=highlights.data[index+1]=highlights.data[index+2]=255*strength;
    highlights.data[index+3]=255*strength*strength;
  }
  const baseVectors=vectors.slice(),baseHighlights=highlights.data.slice(),baseOffset=maxOffset;
  // Cache the shell once. Only the small control surfaces change with input.
  return controls=>{
    vectors.set(baseVectors);highlights.data.set(baseHighlights);maxOffset=baseOffset;
    for(const control of controls) {
      const {x:cx,y:cy,width:width,height:height,radius,pressure,flowX,flowY}=control;
      const halfWidth=width/2,halfHeight=height/2;
      const bezel=Math.min(6,radius || 3,halfWidth*.5,halfHeight*.5);
      const energy=Math.min(1,Math.hypot(flowX,flowY));
      const profile=refractionProfile(bezel,4+pressure*7+energy*3);
      const lightX=-.55+flowX*.65+pressure*.65,lightY=-.83+flowY*.65+pressure*.2;
      const lightLength=Math.hypot(lightX,lightY);
      const left=Math.max(0,Math.floor((cx-halfWidth)*resolution));
      const right=Math.min(w,Math.ceil((cx+halfWidth)*resolution));
      const top=Math.max(0,Math.floor((cy-halfHeight)*resolution));
      const bottom=Math.min(h,Math.ceil((cy+halfHeight)*resolution));
      for(let y=top;y<bottom;y++) for(let x=left;x<right;x++) {
        const px=(x+.5)/resolution-cx,py=(y+.5)/resolution-cy;
        const depth=-roundedRectDistance(px,py,halfWidth,halfHeight,radius);
        if(depth<0 || depth>=bezel) continue;
        const qx=Math.abs(px)-halfWidth+radius,qy=Math.abs(py)-halfHeight+radius;
        const ex=Math.max(qx,0),ey=Math.max(qy,0),length=Math.hypot(ex,ey);
        const nx=Math.sign(px)*(length?ex/length:Number(qx>qy));
        const ny=Math.sign(py)*(length?ey/length:Number(qy>=qx));
        const sample=depth/bezel*(profile.length-1),low=Math.floor(sample),mix=sample-low;
        const bend=(profile[low]*(1-mix)+profile[Math.min(low+1,profile.length-1)]*mix)*(1+(nx*flowX+ny*flowY)*.18);
        const i=y*w+x;
        vectors[i*2]=-nx*bend;vectors[i*2+1]=-ny*bend;
        maxOffset=Math.max(maxOffset,Math.abs(nx*bend),Math.abs(ny*bend));
        const facing=(nx*lightX+ny*lightY)/lightLength;
        const band=Math.sqrt(Math.max(0,1-(depth/(1.1+pressure*.4+energy*.3)-1)**2));
        const strength=(Math.max(0,facing)**2.5+Math.max(0,-facing)**4*.28)*band;
        const index=i*4;
        if(strength*strength*255>highlights.data[index+3]) {
          highlights.data[index]=highlights.data[index+1]=highlights.data[index+2]=255*strength;
          highlights.data[index+3]=255*strength*strength;
        }
      }
    }
    const scale=maxOffset*2;
    for(let i=0;i<distance.length;i++) {
      pixels.data[i*4]=Math.round((.5+vectors[i*2]/scale)*255);
      pixels.data[i*4+1]=Math.round((.5+vectors[i*2+1]/scale)*255);
      pixels.data[i*4+2]=128;pixels.data[i*4+3]=255;
    }
    context.putImageData(pixels,0,0);reflectionContext.putImageData(highlights,0,0);
    return {image:canvas.toDataURL(),reflection:reflection.toDataURL(),scale};
  };
}

function createControllerGlass() {
  const assembly=document.querySelector('.gamepad-assembly'),drawing=assembly.querySelector('.gamepad');
  const material=assembly.querySelector('.gamepad-material'),viewBox=drawing.viewBox.baseVal;
  const shapes=[...drawing.querySelectorAll('.pad-body,.pad-trigger,.pad-shoulder')];
  const clip=document.createElementNS(ns,'clipPath');
  clip.id='controller-glass-silhouette';clip.setAttribute('clipPathUnits','objectBoundingBox');
  const paths=shapes.map(shape=>{
    const outline=shape.cloneNode(false);outline.removeAttribute('class');outline.removeAttribute('id');
    outline.setAttribute('transform',`scale(${1/viewBox.width} ${1/viewBox.height})`);clip.append(outline);
    if(shape.localName==='path') return new Path2D(shape.getAttribute('d'));
    const number=name=>Number(shape.getAttribute(name));
    const x=number('x'),y=number('y'),w=number('width'),h=number('height'),r=number('rx');
    return new Path2D(`M${x+r} ${y}H${x+w-r}Q${x+w} ${y} ${x+w} ${y+r}V${y+h-r}Q${x+w} ${y+h} ${x+w-r} ${y+h}H${x+r}Q${x} ${y+h} ${x} ${y+h-r}V${y+r}Q${x} ${y} ${x+r} ${y}Z`);
  });
  definitions.append(clip);
  const circles=[...drawing.querySelectorAll('.pad-recess')].map(circle=>({
    x:Number(circle.getAttribute('cx')),y:Number(circle.getAttribute('cy')),r:Number(circle.getAttribute('r')),
  }));
  const bindings=[['b-a',0],['b-b',1],['b-x',2],['b-y',3],['b-lb',4],['b-rb',5],['b-lt',6],['b-rt',7],['b-view',8],['b-menu',9],['left-stick',10,0],['right-stick',11,2],['d-up',12],['d-down',13],['d-left',14],['d-right',15],['b-guide',16],['b-share',17]];
  const controls=bindings.map(([id,index,axis])=>{
    const element=drawing.querySelector('#'+id),stick=axis!==undefined;
    const shape=stick?element.querySelector('.pad-stick-cap'):element;
    let group=element;
    if(!stick) {
      const label=element.nextElementSibling;
      group=document.createElementNS(ns,'g');element.before(group);group.append(element);
      if(label?.matches('.pad-face-label,.pad-shoulder-label,.pad-icon')) group.append(label);
    }
    group.classList.add('pad-input');
    const fill=drawing.querySelector(stick?'#pad-glass-knob':'#pad-glass-key').cloneNode(true);
    const edge=drawing.querySelector('#pad-glass-edge').cloneNode(true);
    fill.id='pad-fill-'+id;edge.id='pad-edge-'+id;
    drawing.querySelector('defs').append(fill,edge);
    shape.style.fill=`url("#${fill.id}")`;shape.style.stroke=`url("#${edge.id}")`;
    const stops=[...fill.children].map(stop=>({stop,opacity:Number(stop.getAttribute('stop-opacity'))}));
    return {shape,group,index,axis,stick,fill,edge,stops,position:[0,0,0],velocity:[0,0,0],bounds:null,optics:null};
  });
  const {filter,map,displacement,specular}=createDisplacementFilter('controller-glass-optics','.1');
  material.style.setProperty('--gamepad-filter','url("#controller-glass-optics")');
  let geometry='',timer,renderLens=null,lastTime=0,lastMapTime=0,opticalKey='';
  function resize() {
    const width=assembly.clientWidth,height=assembly.clientHeight,key=width+':'+height;
    if(!width || !height) { geometry='';return; }
    if(key===geometry) return;
    geometry=key;
    for(const node of [filter,map,specular]) { node.setAttribute('width',width);node.setAttribute('height',height); }
    const scale=width/viewBox.width;
    for(const control of controls) {
      const box=control.shape.getBBox(),matrix=control.shape.transform.baseVal.consolidate()?.matrix;
      const points=[[box.x,box.y],[box.x+box.width,box.y],[box.x,box.y+box.height],[box.x+box.width,box.y+box.height]]
        .map(([x,y])=>matrix?new DOMPoint(x,y).matrixTransform(matrix):{x,y});
      const left=Math.min(...points.map(p=>p.x)),right=Math.max(...points.map(p=>p.x));
      const top=Math.min(...points.map(p=>p.y)),bottom=Math.max(...points.map(p=>p.y));
      const radius=control.shape.localName==='rect'?Number(control.shape.getAttribute('rx')):Math.min(right-left,bottom-top)/2;
      control.bounds={x:(left+right)/2*scale,y:(top+bottom)/2*scale,width:(right-left)*scale,height:(bottom-top)*scale,radius:radius*scale,scale};
      control.optics=null;
    }
    renderLens=controllerLensMap(width,height,paths,circles,viewBox);opticalKey='';lastMapTime=0;
  }
  const resizeObserver=new ResizeObserver(()=>{ clearTimeout(timer);timer=setTimeout(resize,60); });
  resizeObserver.observe(assembly);resize();
  return pad=>{
    const now=performance.now(),elapsed=Math.min(.05,(now-lastTime)/1000 || 1/60);lastTime=now;
    if(!geometry || !assembly.clientWidth || document.hidden) return;
    for(const control of controls) {
      const button=pad?.buttons[control.index];
      const target=[button?.value ?? (button?.pressed?1:0),control.stick?(pad?.axes[control.axis]??0):0,control.stick?(pad?.axes[control.axis+1]??0):0];
      const {position,velocity}=control;
      const moving=target.some((value,i)=>Math.abs(value-position[i])>.0005 || Math.abs(velocity[i])>.002);
      if(!moving && control.optics) continue;
      if(reducedMotion.matches) { position.splice(0,3,...target);velocity.fill(0); }
      else {
        let remaining=elapsed;
        while(remaining>0) {
          const dt=Math.min(1/120,remaining);
          for(let i=0;i<3;i++) {
            velocity[i]+=((i?420:560)*(target[i]-position[i])-(i?32:30)*velocity[i])*dt;
            position[i]+=velocity[i]*dt;
          }
          remaining-=dt;
        }
        if(!moving) { position.splice(0,3,...target);velocity.fill(0); }
      }
      const pressure=Math.max(0,Math.min(1,position[0]));
      const x=position[1]*14,y=position[2]*14+position[0]*1.2;
      const sx=1-position[0]*.08-Math.abs(position[1])*.035,sy=1-position[0]*.08-Math.abs(position[2])*.035;
      control.group.style.transform=`translate(${x}px,${y}px) scale(${sx},${sy})`;
      const flowX=Math.max(-1,Math.min(1,position[1]+velocity[1]*.035));
      const flowY=Math.max(-1,Math.min(1,position[2]+velocity[2]*.035));
      const light=flowX*32-flowY*22+pressure*65+velocity[0]*2;
      for(const gradient of [control.fill,control.edge]) gradient.setAttribute('gradientTransform',`rotate(${light} .5 .5)`);
      const resting=[[255,255,255],[216,237,255],[112,158,196],[255,255,255]];
      const pressed=[[230,247,255],[37,141,245],[7,94,186],[179,225,255]];
      control.stops.forEach(({stop,opacity},i)=>{
        stop.setAttribute('stop-color',`rgb(${resting[i].map((value,c)=>Math.round(value+(pressed[i][c]-value)*pressure)).join(' ')})`);
        stop.setAttribute('stop-opacity',opacity+(.8-opacity)*pressure);
      });
      const bounds=control.bounds;
      control.optics={x:bounds.x+x*bounds.scale,y:bounds.y+y*bounds.scale,width:bounds.width*sx,height:bounds.height*sy,radius:bounds.radius*Math.min(sx,sy),pressure,flowX,flowY};
    }
    // Follow the existing input loop. Rebuild textures only when the optical state changes, at most 30 Hz.
    const nextKey=controls.map(({optics:o})=>[o.x,o.y,o.width,o.height,o.radius,o.pressure*32,o.flowX*32,o.flowY*32].map(v=>Math.round(v*2)).join(',')).join(';');
    if(nextKey===opticalKey || now-lastMapTime<1000/30) return;
    const lens=renderLens(controls.map(control=>control.optics));
    map.setAttribute('href',lens.image);specular.setAttribute('href',lens.reflection);displacement.setAttribute('scale',lens.scale);
    opticalKey=nextKey;lastMapTime=now;
  };
}
const controllerGlass=createControllerGlass();
export function updateControllerGlass(pad) { controllerGlass(pad); }
