#include <stdio.h>
#include <math.h>

#define getsig(i)        ((i)>>31 & 1)
#define getexp(i)        ((i)>>23 & 0xff)
#define getfrac(i)       ((i) & 0x7fffff)
#define makefloat(s,e,f) ( (((s) & 1) << 31) | (((e) & 0xff) << 23) | ((f) & 0x7fffff) )

typedef union {

  float f;

  unsigned int i;

} U;

float float2(float value) {

    U u;
    u.f = value;

    unsigned int s = getsig(u.i);
    unsigned int e = getexp(u.i);
    unsigned int m = getfrac(u.i);

    printf("%d\n", s);
    printf("%d\n", e);
    printf("%d\n", m);

    e = e +1;

    u.i = makefloat(s, e, m);

    return u.f;
}

void main(){
    float f = -4.125;
    
    float result = float2(f);
    
    printf("%f\n", result);

    //15213.0 = 11101101101101.0
    //15213.0 = 1.1101101101101 * 2^13
    //11011011011010000000000
    //127 + 13 = 140

}
