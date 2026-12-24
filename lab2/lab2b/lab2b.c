
short child (short *a, short *b, short n );
short child1 (short *a, short *b, short n);
short child2 (short *a, short *b, short n);
short z;
short w[3] = {1, 3, 1};
short x[3] = {-10, 20, 30};
short y[3] = {20, -10, -30};

void main(void ) {
short n=3;
   z = 0;
   z = child(x, y, n);

   z = 0;
   z = child1(x, y, n);


   z = 0;
   z = child2(x, y, n);
}


