#include <assert.h>
#include <stdio.h>
short fonction_somme(short x[], short h[]);
short child(short *a, short *b, short n);
short w[3] = {1,3,1};
int main(void) {
    short x[40], h[40];
    for(int i = 0; i < 40; ++i) {x[i] = 2*i-68; h[i] = 25-3*i;}
    short xa[] = {-10,20,30}, ya[] = {20,-10,-30};
    short dot = fonction_somme(x,h), weighted = child(xa,ya,3);
    printf("dot=%d weighted=%d\n", dot, weighted);
    assert(dot == 6880); assert(weighted == 60);
    return 0;
}
