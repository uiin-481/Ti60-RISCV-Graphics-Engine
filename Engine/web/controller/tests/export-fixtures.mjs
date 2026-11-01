import { encodePacket } from '../protocols/game.mjs';
const packets=[];
for(let value=0;value<1024;value++) packets.push(encodePacket(value&15,value&1008));
for(const value of [0x1000,0x1008,0x3008,0x2000]) packets.push(encodePacket(value&0x100f,value&0x2ff0));
process.stdout.write(Buffer.concat(packets));
