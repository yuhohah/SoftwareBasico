#include <stdio.h>
/*
struct X { // 8x

  char a;   // 1 byte  offset = 0

  long b;   // 8 bytes offset = 8

  int  c;   // 4 bytes offset = 16

};  //24



union Y { // 4x

  unsigned int a;   // 4 bytes offset = 0

  char b[26];       // 26 bytes offset = 4

  short c[4];       // 8 bytes offset = 28

}; //28



struct S { // 8x

  int a[4];     // 16 bytes offset = 0

  union Y y;    // 38 bytes offset = 16

  struct X x;   // 24 bytes offset = 54

}; // 72



union R { // 8x

  short a;      // 2 bytes offset = 0

  struct S b[2];  // 144 bytes offset = 

  char c;       // 1 byte offset =       

  union Y d;    //28 bytes offset = 

  int e[3];     //12 bytes offset = 

  struct X *f[5]; // 40 bytes offset = 

}; // 144



*/


















struct X { //4x

  int   a; // 4 bytes offset = 0

  short b; // 2 bytes offset = 4

  int   c; // 4 bytes offset = 8

}; // 12



struct Y { // 8x

   long  p; // 8 bytes offset = 0

   char  q; // 1 byte offset = 8

   short r; // 2 bytes offset = 10

}; // 16



// Cria a variável x e inicializa os campos da estrutura

struct X x = {

   .a = 2048,

   .b = 17,

   .c = 0xBebaCafe

};



int main() {

  char  *pChar;

  short *pShort;

  struct Y *pY;



  printf("x.a = %d\n", x.a);

  printf("x.b = %d\n", x.b);

  printf("x.c = %x\n", x.c);



  printf("---\n");



  pChar  = (char*)&x;

  pChar  = pChar + 4;

  *pChar = *pChar | 0x20;


  printf("%s\n", pChar);

  printf("x.a = %d\n", x.a);

  printf("x.b = %d\n", x.b);

  printf("x.c = %x\n", x.c);



  printf("---\n");



  pShort = (short*)&x;

  pShort[3] = -1;



  printf("x.a = %d\n", x.a);

  printf("x.b = %d\n", x.b);

  printf("x.c = %x\n", x.c);



  printf("---\n");



  pY = (struct Y*)&x;

  pY->q = 'D';

  pY->r = -125;



  printf("x.a = %d\n", x.a);

  printf("x.b = %d\n", x.b);

  printf("x.c = %x\n", x.c);



  return 0;

}