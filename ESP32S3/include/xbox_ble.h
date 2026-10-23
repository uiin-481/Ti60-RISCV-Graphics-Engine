#pragma once
#include "control.h"

void xboxBegin();
bool xboxRead(ti60::Pad &pad);
bool xboxTakeOverflow();
// events=0 立即停止；只向当前连接投递，蓝牙写入由专用任务执行。
bool xboxFeedback(uint8_t events);
