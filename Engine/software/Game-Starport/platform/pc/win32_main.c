#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <stdio.h>
#include <string.h>
#include "sp/runtime.h"
#include "sp/aligned_storage.h"

static SP_ALIGNAS_16 uint8_t game_storage[512*1024];
static uint8_t texture_storage[SP_ASSET_TEXTURE_CAPACITY];
static uint8_t pack_storage[SP_ASSET_PACK_CAPACITY];
static uint8_t pixels[SP_SCREEN_W*SP_SCREEN_H*2];
static sp_texture textures[SP_ASSET_COUNT];
static sp_render_command commands[SP_COMMAND_CAPACITY];
static sp_runtime runtime;
static sp_input input;
static int running=1;
static RECT window_rect;
static int fullscreen;

typedef struct sp_bitmap_info { BITMAPINFOHEADER header; DWORD masks[3]; } sp_bitmap_info;

static uint32_t key_action(WPARAM key)
{
    switch (key) {
    case 'W': case VK_UP: return SP_INPUT_MOVE_UP;
    case 'S': case VK_DOWN: return SP_INPUT_MOVE_DOWN;
    case 'A': case VK_LEFT: return SP_INPUT_MOVE_LEFT;
    case 'D': case VK_RIGHT: return SP_INPUT_MOVE_RIGHT;
    case VK_RETURN: return SP_INPUT_CONFIRM;
    case 'P': return SP_INPUT_PAUSE;
    case VK_ESCAPE: return SP_INPUT_CANCEL;
    case 'R': return SP_INPUT_RESTART;
    case VK_SPACE: return SP_INPUT_BURST;
    case VK_SHIFT: return SP_INPUT_FOCUS;
    case 'F': return SP_INPUT_DRONE_TOGGLE;
    case VK_HOME: return SP_INPUT_HOME;
    default: return 0;
    }
}
static uint32_t held_keys(HWND window)
{
    static const unsigned keys[]={'W','S','A','D',VK_UP,VK_DOWN,VK_LEFT,VK_RIGHT,
        VK_RETURN,'P',VK_ESCAPE,'R',VK_SPACE,VK_SHIFT,'F',VK_HOME};
    uint32_t result=0;
    if (GetForegroundWindow()!=window) return 0;
    for (unsigned i=0;i<sizeof(keys)/sizeof(keys[0]);++i)
        if (GetAsyncKeyState((int)keys[i])&0x8000) result|=key_action(keys[i]);
    return result;
}

static void toggle_fullscreen(HWND window)
{
    if (!fullscreen) {
        MONITORINFO info={sizeof(info),{0},{0},0};
        GetWindowRect(window,&window_rect);
        GetMonitorInfo(MonitorFromWindow(window,MONITOR_DEFAULTTONEAREST),&info);
        SetWindowLongPtr(window,GWL_STYLE,WS_POPUP|WS_VISIBLE);
        SetWindowPos(window,HWND_TOP,info.rcMonitor.left,info.rcMonitor.top,
                     info.rcMonitor.right-info.rcMonitor.left,
                     info.rcMonitor.bottom-info.rcMonitor.top,SWP_FRAMECHANGED);
    } else {
        SetWindowLongPtr(window,GWL_STYLE,WS_OVERLAPPEDWINDOW|WS_VISIBLE);
        SetWindowPos(window,NULL,window_rect.left,window_rect.top,
                     window_rect.right-window_rect.left,window_rect.bottom-window_rect.top,
                     SWP_FRAMECHANGED|SWP_NOZORDER);
    }
    fullscreen=!fullscreen;
}

static LRESULT CALLBACK window_proc(HWND window, UINT message, WPARAM wparam, LPARAM lparam)
{
    if (message==WM_CLOSE || message==WM_DESTROY) { running=0; return 0; }
    if (message==WM_KILLFOCUS) { input.released|=input.held; input.held=0; return 0; }
    if (message==WM_KEYDOWN || message==WM_SYSKEYDOWN) {
        if (!(lparam & (1L<<30))) {
            uint32_t bit=key_action(wparam);
            input.held|=bit; input.pressed|=bit;
            if (wparam==VK_F11) toggle_fullscreen(window);
        }
        return 0;
    }
    if (message==WM_KEYUP || message==WM_SYSKEYUP) {
        uint32_t bit=key_action(wparam);
        input.held&=~bit; input.released|=bit;
        return 0;
    }
    if (message==WM_ERASEBKGND) return 1;
    if (message==WM_PAINT) {
        PAINTSTRUCT paint; RECT client;
        HDC dc=BeginPaint(window,&paint);
        sp_bitmap_info info;
        memset(&info,0,sizeof(info));
        info.header.biSize=sizeof(BITMAPINFOHEADER);
        info.header.biWidth=SP_SCREEN_W; info.header.biHeight=-SP_SCREEN_H;
        info.header.biPlanes=1; info.header.biBitCount=16; info.header.biCompression=BI_BITFIELDS;
        info.masks[0]=0xf800; info.masks[1]=0x07e0; info.masks[2]=0x001f;
        GetClientRect(window,&client);
        SetStretchBltMode(dc,COLORONCOLOR);
        StretchDIBits(dc,0,0,client.right,client.bottom,0,0,SP_SCREEN_W,SP_SCREEN_H,
                      pixels,(const BITMAPINFO *)&info,DIB_RGB_COLORS,SRCCOPY);
        EndPaint(window,&paint); return 0;
    }
    return DefWindowProc(window,message,wparam,lparam);
}

static int load_assets(void)
{
    char path[MAX_PATH], *separator; FILE *file; size_t size;
    DWORD length=GetModuleFileNameA(NULL,path,sizeof(path));
    if (!length || length>=sizeof(path)) return -1;
    separator=strrchr(path,'\\');
    if (!separator || (size_t)(separator-path)+15>=sizeof(path)) return -1;
    strcpy(separator+1,"starport.spak");
    file=fopen(path,"rb"); if (!file) return -1;
    size=fread(pack_storage,1,sizeof(pack_storage),file); fclose(file);
    return sp_assets_load(pack_storage,size,texture_storage,sizeof(texture_storage),textures);
}

int WINAPI WinMain(HINSTANCE instance,HINSTANCE previous,LPSTR command_line,int show)
{
    WNDCLASSA cls={0}; RECT rect={0,0,SP_SCREEN_W,SP_SCREEN_H}; HWND window;
    LARGE_INTEGER frequency,last; double accumulator=0;
    sp_render_list list; sp_asset_registry assets={textures,SP_ASSET_COUNT};
    sp_surface target={pixels,SP_SCREEN_W,SP_SCREEN_H,SP_SCREEN_W*2,sizeof(pixels)};
    (void)previous; (void)command_line;
    if (load_assets() || sp_runtime_init(&runtime,game_storage,sizeof(game_storage)) ||
        sp_render_list_init(&list,commands,SP_COMMAND_CAPACITY)!=SP_RENDER_OK) {
        MessageBoxA(NULL,"Initialization failed. Keep starport.spak beside the executable.","Starport",MB_ICONERROR);
        return 1;
    }
    cls.style=CS_OWNDC; cls.lpfnWndProc=window_proc; cls.hInstance=instance;
    cls.hCursor=LoadCursor(NULL,IDC_ARROW); cls.lpszClassName="StarportGame";
    if (!RegisterClassA(&cls)) return 2;
    AdjustWindowRect(&rect,WS_OVERLAPPEDWINDOW,FALSE);
    window=CreateWindowExA(0,cls.lpszClassName,"STARPORT | F11 Full screen | P Pause | R Restart",
        WS_OVERLAPPEDWINDOW,CW_USEDEFAULT,CW_USEDEFAULT,rect.right-rect.left,rect.bottom-rect.top,
        NULL,NULL,instance,NULL);
    if (!window) return 3;
    ShowWindow(window,show);
    QueryPerformanceFrequency(&frequency); QueryPerformanceCounter(&last);
    while (running) {
        MSG message; LARGE_INTEGER now; double elapsed;
        while (PeekMessageA(&message,NULL,0,0,PM_REMOVE)) {
            if (message.message==WM_QUIT) running=0;
            TranslateMessage(&message); DispatchMessageA(&message);
        }
        QueryPerformanceCounter(&now); elapsed=(double)(now.QuadPart-last.QuadPart)/(double)frequency.QuadPart; last=now;
        if (elapsed>0.25) elapsed=0.25;
        accumulator+=elapsed;
        input.held=held_keys(window);
        sp_runtime_input(&runtime,input); input.pressed=input.released=0;
        /* 与板端一致：每帧最多 1 个逻辑步，落后的时间直接丢弃，不连续追赶。 */
        if (accumulator>=1.0/SP_GAME_TICK_HZ) {
            if (sp_runtime_step(&runtime)) { running=0; break; }
            accumulator-=1.0/SP_GAME_TICK_HZ;
            if (accumulator>=1.0/SP_GAME_TICK_HZ) accumulator=0.0;
        }
        if (sp_runtime_render(&runtime,&list) || sp_sw_execute(&target,&assets,&list)!=SP_RENDER_OK) {
            MessageBoxA(window,"Frame rendering failed","Starport",MB_ICONERROR); break;
        }
        runtime.view.debug.sprites=(uint32_t)list.sprites;
        InvalidateRect(window,NULL,FALSE); UpdateWindow(window);
        if (accumulator<1.0/SP_GAME_TICK_HZ) Sleep(1);
    }
    DestroyWindow(window);
    return 0;
}
