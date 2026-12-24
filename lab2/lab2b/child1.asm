;/*
;* child1.asm
;*
;*  Created on: Nov 12, 2025
;*      Author: aymen dekali
;*/
;pour a , b , n le compilateur place auto dans :
;:A4 B4 A6 respectivement


			.global _child1
			.global _w

_child1:
		mvkl _w,A0
		mvkh _w,A0 ; A0=&w
		mv A6,A1  ; pour condition seulement (A0,A1,B0,B1,B2))
		zero A2; A2 pour somme
loop:
       [!A1] B label1
		nop 5
		ldh *A4++,B1; B1=a(i)
		ldh *B4++,B6; B6=b(i)
		ldh *A0++,A3; A3=w(i)
		nop 4
		;c+=w(i)*a(i)+b(i)
		mpy A3,B1,A8; A8=wi*ai
		nop
		add A8,B6,B8; B8=(wi*ai)+bi
		add B8,A2,A2; A2=somme+(wi*ai+bi)
		;decr(compteur)
		sub A1,1,A1
		[A1] B loop
		nop 5
label1:
		mv A2,A4; A4 return
		B B3
		nop 5




