#pragma once

// GPIO numbers, not header position numbers. TX -> FPGA RX, RX <- FPGA TX.
#if __has_include("local_config.h")
#include "local_config.h"
#endif
#ifndef TI60_AP_SSID
#define TI60_AP_SSID "Ti60-Controller"
#endif
// 0: scan once at boot; otherwise hold the selected channel for this session.
#ifndef TI60_AP_CHANNEL
#define TI60_AP_CHANNEL 0
#endif
static_assert(TI60_AP_CHANNEL == 0 || TI60_AP_CHANNEL == 1 ||
              TI60_AP_CHANNEL == 6 || TI60_AP_CHANNEL == 11,
              "TI60_AP_CHANNEL must be 0, 1, 6 or 11");
#ifndef TI60_UART_TX
#define TI60_UART_TX 4
#endif
#ifndef TI60_UART_RX
#define TI60_UART_RX 5
#endif

constexpr unsigned kUartBaud = 115200;
constexpr unsigned kWebSocketPort = 81;
constexpr unsigned kMaxWifiClients = 4;
