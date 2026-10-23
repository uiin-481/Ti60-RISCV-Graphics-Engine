#include "control.h"
#include <cassert>
#include <vector>
#include <iostream>
std::vector<unsigned> sent;
void receive(const ti60::Packet &p){assert(ti60::crc8(p.data,p.size-1)==p.data[p.size-1]);if(p.data[1]==0x55)sent.push_back(p.data[2]|unsigned(p.data[3])<<8);}
int main(){
 ti60::Control c(receive);c.selectMode(1);c.confirmed=1;
 ti60::Pad pad;pad.connected=true;c.sample(pad);pad.x=1;c.sample(pad);assert(c.inputOwner==-1&&c.held==8);
 c.webInput(2,5,512,true,100);assert(c.inputOwner==2&&sent.back()==517);
 c.sample(pad);assert(c.inputOwner==2);c.tick(200);assert(sent.back()==5);
 c.webInput(3,4,0,false,220);assert(c.inputOwner==2);c.disconnect(3);assert(c.held==5);
 c.webInput(2,5,0,false,300);pad.buttons=1<<2;c.sample(pad);assert(c.inputOwner==-1&&sent.back()==264);
 c.webInput(2,5,0,false,350);assert(c.inputOwner==-1);c.disconnect(2);assert(c.held==8);
 c.stop();c.sample(pad);assert(c.held==0);pad.buttons=0;pad.x=0;c.sample(pad);pad.x=-1;c.sample(pad);assert(c.held==4);
 c.webInput(3,2,0,true,400);c.tick(849);assert(c.held==2);c.tick(850);assert(c.held==0);
 c.webInput(3,2,0,true,0xfffffff0u);c.tick(450);assert(c.held==0);
 assert(!c.webInput(3,16,0,true,500));assert(!c.webInput(3,1,1,true,500));
 c.webInput(3,1,256,true,600);c.disconnect(3);assert(c.held==0);
 std::cout<<"PASS BLE/web takeover, stale refresh, multi-client release, timeout/wrap, automatic resume\n";
}
