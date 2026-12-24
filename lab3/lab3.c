/* lab3.c */

short x[40];
short h[40];
short y=0;              /* résultat global, modifié par les fonctions ASM */

short ass_nonopt(short x[],short h[]);
short ass_par(short x[],short h[]);
short ass_nopp(short x[],short h[]);
short ass_ldw(short x[],short h[]);

int main(void)
{
    int i;

    /* Initialisation des tableaux */
    for (i = 0; i < 40; i++) {
        x[i] = (short)(2*i - 68);      /* x(i) = 2i - 68  */
        h[i] = (short)(25 - 3*i);      /* h(i) = 25 - 3i  */
    }


    y=0;
    y=ass_nonopt(x,h);          /* version non optimisée */

    y=0;
    y=ass_par(x,h);       /* version avec ||      */

    y=0;
    y=ass_nopp(x,h);           /* version delay slots  */
    y=0;
    y=ass_ldw(x,h);     /* version déroulée + LDW */


}
