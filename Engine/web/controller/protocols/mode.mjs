import {crc8} from './game.mjs';
export const MODE = Object.freeze({demo:0,game:1});
export function encodeMode(name) {
  if(!Object.hasOwn(MODE,name)) throw new RangeError('未知应用');
  const bytes=new Uint8Array([0xaa,0x57,MODE[name],0,0]);
  bytes[4]=crc8(bytes.subarray(0,4));return bytes;
}
