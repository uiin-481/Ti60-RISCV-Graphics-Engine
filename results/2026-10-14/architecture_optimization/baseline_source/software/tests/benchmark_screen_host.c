#include <windows.h>
#include <stdio.h>
#include <stdlib.h>
#include "benchmark_screen.h"
int main(int argc,char **argv) {
    if(argc!=6) return 1;
    void *memory=VirtualAlloc((void *)0x200000,1280*720*2,MEM_COMMIT|MEM_RESERVE,PAGE_READWRITE);
    if(memory!=(void *)0x200000) return 2;
    engine_surface_t s={.address=0x200000,.width=1280,.height=720,.stride=2560};
    for(unsigned i=0;i<1280*720;i++) ((uint16_t *)memory)[i]=0x0841;
    uint32_t render[2]={(uint32_t)strtoul(argv[2],0,10),(uint32_t)strtoul(argv[3],0,10)};
    uint32_t shown[2]={(uint32_t)strtoul(argv[4],0,10),(uint32_t)strtoul(argv[5],0,10)};
    benchmark_screen(&s,render,shown);
    FILE *f=fopen(argv[1],"wb");if(!f) return 3;
    if(fwrite(memory,2,1280*720,f)!=1280*720) return 4;
    fclose(f);VirtualFree(memory,0,MEM_RELEASE);return 0;
}
