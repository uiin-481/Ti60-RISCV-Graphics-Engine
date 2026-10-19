import { encodePacket } from '../protocols/game.mjs';
const packets=[];
for(let value=0;value<512;value++) packets.push(encodePacket(value&63,value&448));
process.stdout.write(Buffer.concat(packets));
