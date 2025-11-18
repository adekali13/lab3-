
    ; ass_ldw.asm : version avec chargements en parallèle + remplacement nop + LDW (word-wide)

    .global _ass_ldw

_ass_ldw:
    ZERO    A6                ; accumulateur
  ||ZERO   B6
  ||MVK     20, B0            ; nombre d’itérations

loop3:
    ; deux LDH en parallèle sur .D1 et .D2
    LDW      *A4++, A2     ; x[i]
||  LDW      *B4++, B2     ; h[i]

    SUB      B0, 1, B0
    [B0]    B    loop3
	NOP     2

    MPY      A2, B2, A3
  ||MPYH     A2, B2, B1
    NOP
    ADD      A3, A6, A6
  ||ADD      B1, B6,B6


    B B3
    ADD A6,B6,A4
    NOP     4


