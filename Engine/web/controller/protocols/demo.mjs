export const defaults = Object.freeze({count:32,size:1,concentrated:0,mode:0,speed:1,paused:0,
  width:128,height:80,color:0x07ff,alpha:112,test:0,picture:0,key_enable:1});
// 网页与手柄的数量上限：按正式版实测取“还能流畅演示的最重档”，低于固件容量 4096 / 32768。
// 尺寸档位：星河 6/10/16/24，粒子压力 8/16/24/32，均用 2 位编码。
export const sizeOptions=Object.freeze({galaxy:[6,10,16,24],stress:[8,16,24,32]});
export const countLimits=Object.freeze([128,4096,2048,4096,16384]);
export function sceneDefaults(scene) {
  const settings=[{}, {test:1,width:768,height:640,alpha:255},
    {test:2,count:768,width:40,height:40,color:0xdc72,alpha:31},
    {test:3,mode:1,count:4096,size:3,alpha:255},
    {test:4,mode:1,count:4096,size:1,alpha:96}];
  if(!Number.isInteger(scene)||scene<0||scene>=settings.length) throw new RangeError('未知展示场景');
  return {...defaults,...settings[scene]};
}
export function encode(c, reset=false) {
  const integer=(value,lo,hi)=>Number.isInteger(value)&&value>=lo&&value<=hi;
  if(!integer(c.count,0,c.test===4?32768:4096)||!integer(c.size,0,3)||!integer(c.speed,0,2)||
     !integer(c.width,1,768)||!integer(c.height,1,640)||!integer(c.color,0,65535)||
     !integer(c.alpha,0,255)||!integer(c.test,0,4)||c.mode!==(c.test>=3?1:0)||
     ![c.mode,c.concentrated,c.paused,c.picture,c.key_enable].every(v=>v===0||v===1))
    throw new RangeError('参数超出范围');
  const flags=c.mode|(c.size<<1)|(c.concentrated<<3)|(c.speed<<4)|(c.paused<<6);
  const details=c.width|(c.height<<10)|((c.test&3)<<20)|(c.picture<<22)|(c.key_enable<<23);
  const style=c.color|(c.alpha<<16),words=reset?[0,0,0]:[c.count|(flags<<16),details,style];
  const bytes=new Uint8Array(12);bytes[0]=0xaa;bytes[1]=reset?0x73:0x72;
  words.forEach((word,i)=>{for(let j=0;j<3;j++)bytes[2+i*3+j]=(word>>(j*8))&255;});
  let crc=0;
  for(const b of bytes.subarray(0,11)) {crc^=b;for(let j=0;j<8;j++) crc=((crc<<1)^((crc&128)?7:0))&255;}
  bytes[11]=crc;return bytes;
}
export function parseTelemetry(line) {
  if(!/^BLT(?: \d+){12}$/.test(line.trim())) return null;
  const [count,flags,fps10,drawUs,maxUs,cpuUs,prepUs,repeats,errors,accepted,details,style]=line.trim().split(' ').slice(1).map(Number);
  const test=((details>>20)&3)===0&&(flags&1)?4:(details>>20)&3;
  return {count,size:sizeOptions[test===4?'stress':'galaxy'][(flags>>1)&3],layers:(flags>>1)&3,mode:flags&1,concentrated:(flags>>3)&1,paused:(flags>>6)&1,
    width:details&1023,height:(details>>10)&1023,test,picture:(details>>22)&1,
    key_enable:(details>>23)&1,color:style&65535,alpha:(style>>16)&255,
    fps10,drawUs,maxUs,cpuUs,prepUs,repeats,errors,accepted};
}
