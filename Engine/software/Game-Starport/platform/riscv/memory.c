#include <stddef.h>
#include <stdint.h>

/* The freestanding routines access arbitrary object representations. */
#ifdef __GNUC__
typedef uint32_t sp_memory_word __attribute__((__may_alias__));
#else
typedef uint32_t sp_memory_word;
#endif

void *memset(void *destination, int value, size_t size)
{
    volatile unsigned char *p=destination;
    uint32_t word=(uint32_t)(unsigned char)value * UINT32_C(0x01010101);
    while (size && ((uintptr_t)p & 3u)) { *p++=(unsigned char)value; --size; }
    if (!size) return destination;
    volatile sp_memory_word *w=(volatile sp_memory_word *)p;
    while (size>=16u) {
        w[0]=word; w[1]=word; w[2]=word; w[3]=word;
        w+=4; size-=16u;
    }
    while (size>=4u) { *w++=word; size-=4u; }
    p=(volatile unsigned char *)w;
    while (size--) *p++=(unsigned char)value;
    return destination;
}
void *memcpy(void *destination, const void *source, size_t size)
{
    volatile unsigned char *d=destination;
    const unsigned char *s=source;
    /* Word accesses are issued only when both pointers are aligned. */
    if ((((uintptr_t)d ^ (uintptr_t)s) & 3u)==0u) {
        while (size && ((uintptr_t)d & 3u)) { *d++=*s++; --size; }
        if (!size) return destination;
        volatile sp_memory_word *dw=(volatile sp_memory_word *)d;
        const sp_memory_word *sw=(const sp_memory_word *)s;
        while (size>=16u) {
            dw[0]=sw[0]; dw[1]=sw[1]; dw[2]=sw[2]; dw[3]=sw[3];
            dw+=4; sw+=4; size-=16u;
        }
        while (size>=4u) { *dw++=*sw++; size-=4u; }
        d=(volatile unsigned char *)dw; s=(const unsigned char *)sw;
    }
    while (size--) *d++=*s++;
    return destination;
}
size_t strlen(const char *text)
{
    const char *end=text;
    while (*end) ++end;
    return (size_t)(end-text);
}

int strcmp(const char *left, const char *right)
{
    while (*left && *left==*right) { ++left; ++right; }
    return (unsigned char)*left-(unsigned char)*right;
}
