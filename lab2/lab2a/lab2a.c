/*
 * main.c
 */


short fonction_somme(short x[],short h[]);

short x[40];
short h[40];
 short y=0;
void main(void)
{
	int i ;

	for(i=0;i<40;i++)
	{
		x[i]=(2*i)-68;
		h[i]=25-(3*i);

	}

	y=fonction_somme(x,h);

}
