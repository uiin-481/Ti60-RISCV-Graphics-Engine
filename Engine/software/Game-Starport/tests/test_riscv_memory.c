#include "sp/aligned_storage.h"
#include <stdint.h>
#include <stdio.h>
#include <string.h>

/* Compare the board routines against the host library without replacing it. */
#define memset sp_board_memset
#define memcpy sp_board_memcpy
#define strlen sp_board_strlen
#define strcmp sp_board_strcmp
#include "../platform/riscv/memory.c"
#undef memset
#undef memcpy
#undef strlen
#undef strcmp

#define CHECK(c) do { if (!(c)) { fprintf(stderr,"MEMORY_FAIL line=%d\n",__LINE__); return 1; } } while (0)
static SP_ALIGNAS_16 unsigned char source[576], source_copy[576];
static SP_ALIGNAS_16 unsigned char expected[576], actual[576];

int main(void)
{
    const int values[]={0,1,255,-1,0x1234};
    unsigned cases=0;
    for (unsigned i=0;i<sizeof(source);++i) source[i]=(unsigned char)(i*73u+19u);
    memcpy(source_copy,source,sizeof(source));
    for (size_t size=0;size<=512;++size) for (unsigned dst=0;dst<8;++dst) {
        for (unsigned src=0;src<8;++src) {
            memset(expected,0xa5,sizeof(expected)); memset(actual,0xa5,sizeof(actual));
            memcpy(expected+16+dst,source+16+src,size);
            CHECK(sp_board_memcpy(actual+16+dst,source+16+src,size)==actual+16+dst);
            CHECK(memcmp(expected,actual,sizeof(actual))==0);
            ++cases;
        }
        for (unsigned v=0;v<sizeof(values)/sizeof(values[0]);++v) {
            memset(expected,0xa5,sizeof(expected)); memset(actual,0xa5,sizeof(actual));
            memset(expected+16+dst,values[v],size);
            CHECK(sp_board_memset(actual+16+dst,values[v],size)==actual+16+dst);
            CHECK(memcmp(expected,actual,sizeof(actual))==0);
            ++cases;
        }
    }
    CHECK(memcmp(source,source_copy,sizeof(source))==0);
    printf("RISCV_MEMORY_PASS cases=%u alignments=8 lengths=0..512 guards=unchanged\n",cases);
    return 0;
}
