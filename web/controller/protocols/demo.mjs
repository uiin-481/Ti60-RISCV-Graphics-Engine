export const defaults = Object.freeze({count:1024,size:1,concentrated:0,mode:1,speed:1,paused:0});
export function encode(c, reset=false) {
  if(!Number.isInteger(c.count)||c.count<0||c.count>4096||!Number.isInteger(c.size)||c.size<0||c.size>3||
     !Number.isInteger(c.speed)||c.speed<0||c.speed>2||![c.mode,c.concentrated,c.paused].every(v=>v===0||v===1))
    throw new RangeError('参数超出范围');
  const flags=c.mode|(c.size<<1)|(c.concentrated<<3)|(c.speed<<4)|(c.paused<<6);
  const bytes=new Uint8Array(reset?[0xaa,0x71,0,0,0,0]:[0xaa,0x70,c.count&255,c.count>>8,flags,0]);
  let crc=0;
  for(const b of bytes.subarray(0,5)) {crc^=b;for(let j=0;j<8;j++) crc=((crc<<1)^((crc&128)?7:0))&255;}
  bytes[5]=crc;return bytes;
}
export function parseTelemetry(line) {
  if(!/^BLT(?: \d+){10}$/.test(line.trim())) return null;
  const [count,flags,fps10,drawUs,maxUs,cpuUs,prepUs,repeats,errors,accepted]=line.trim().split(' ').slice(1).map(Number);
  return {count,size:8<<((flags>>1)&3),mode:flags&1,concentrated:(flags>>3)&1,paused:(flags>>6)&1,
    fps10,drawUs,maxUs,cpuUs,prepUs,repeats,errors,accepted};
}
