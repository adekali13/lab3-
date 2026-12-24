/*
 * fonction_somme.c
 *
 *  Created on: Nov 7, 2025
 *      Author: aymen
 */
short fonction_somme(short x[],short h[]){
	short somme=0;
	int i;
	for( i=0;i<40;i++){
		somme=somme + (h[i]* x[i]);
	}
	return somme ;
}

