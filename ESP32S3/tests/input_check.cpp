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
 // 网络抖动超时后，同一网页仍按住方向的刷新恢复控制；其他网页、松开状态和明确停止后不恢复。
 c.webInput(1,8,0,true,1000);c.tick(1450);assert(c.inputOwner==-2&&c.held==0);
 c.webInput(2,4,0,false,1460);assert(c.inputOwner==-2);c.webInput(1,0,0,false,1460);assert(c.inputOwner==-2);
 c.webInput(1,8,0,false,1500);assert(c.inputOwner==1&&c.held==8&&sent.back()==8);
 c.tick(1950);c.stop();c.webInput(1,8,0,false,2000);assert(c.inputOwner==-2);
 c.webInput(1,8,0,true,2100);c.tick(2550);pad.x=1;c.sample(pad);assert(c.inputOwner==-1);c.webInput(1,8,0,false,2560);assert(c.inputOwner==-1);
 c.stop();c.webInput(1,8,0,true,2600);c.tick(3050);c.disconnect(1);c.webInput(1,8,0,false,3060);assert(c.inputOwner==-2);
 std::cout<<"PASS BLE/web takeover, stale refresh, multi-client release, timeout/wrap, automatic resume, lapse recovery\n";
}
