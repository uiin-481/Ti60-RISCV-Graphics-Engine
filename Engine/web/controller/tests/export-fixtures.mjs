import { encodePacket } from '../protocols/game.mjs';
const packets=[];
for(let value=0;value<1024;value++) packets.push(encodePacket(value&15,value&1008));
process.stdout.write(Buffer.concat(packets));
