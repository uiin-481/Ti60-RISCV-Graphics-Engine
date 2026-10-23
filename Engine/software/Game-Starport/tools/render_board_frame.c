/* Replay an actual RV32 command list through the scalar RGB565 reference. */
#include "sp/assets.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static uint8_t pack[SP_ASSET_PACK_CAPACITY], textures_memory[SP_ASSET_TEXTURE_CAPACITY];
static uint8_t expected[SP_SCREEN_W*SP_SCREEN_H*2], actual[sizeof(expected)];
static sp_texture textures[SP_ASSET_COUNT];
static sp_render_command commands[SP_COMMAND_CAPACITY];
_Static_assert(sizeof(sp_render_command)==44,"RV32 command ABI");

static size_t read_file(const char *path, void *data, size_t capacity)
{
    FILE *f=fopen(path,"rb"); size_t size;
    if (!f) { fprintf(stderr,"Cannot open %s\n",path); exit(2); }
    size=fread(data,1,capacity,f);
    if (fgetc(f)!=EOF) { fprintf(stderr,"File too large: %s\n",path); exit(2); }
    fclose(f); return size;
}
int main(int argc,char **argv)
{
    sp_surface surface={expected,SP_SCREEN_W,SP_SCREEN_H,SP_SCREEN_W*2,sizeof(expected)};
    sp_asset_registry assets={textures,SP_ASSET_COUNT};
    sp_render_list list;
    size_t size, mismatch=0;
    if (argc!=5) { fprintf(stderr,"Usage: pack commands actual.rgb565 expected.rgb565\n"); return 2; }
    size=read_file(argv[1],pack,sizeof(pack));
    if (sp_assets_load(pack,size,textures_memory,sizeof(textures_memory),textures)) return 3;
    size=read_file(argv[2],commands,sizeof(commands));
    if (!size || size%sizeof(commands[0])) return 4;
    list=(sp_render_list){commands,SP_COMMAND_CAPACITY,size/sizeof(commands[0]),SP_RENDER_OK};
    if (sp_sw_execute(&surface,&assets,&list)!=SP_RENDER_OK) return 5;
    if (read_file(argv[3],actual,sizeof(actual))!=sizeof(actual)) return 6;
    for (size_t i=0;i<sizeof(actual);i+=2) if (memcmp(actual+i,expected+i,2)) {
        if (mismatch<12) fprintf(stderr,"PIXEL x=%u y=%u actual=%02x%02x expected=%02x%02x\n",
            (unsigned)(i/2%SP_SCREEN_W),(unsigned)(i/2/SP_SCREEN_W),actual[i+1],actual[i],expected[i+1],expected[i]);
        ++mismatch;
    }
    FILE *output=fopen(argv[4],"wb"); if (!output) return 7;
    fwrite(expected,1,sizeof(expected),output); fclose(output);
    printf("STARPORT_BOARD_PIXELS commands=%u pixels=%u mismatches=%u\n",
        (unsigned)list.count,SP_SCREEN_W*SP_SCREEN_H,(unsigned)mismatch);
    return mismatch ? 1 : 0;
}
