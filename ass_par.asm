
    ; ass_parallel.asm : version avec chargements en parallèle

    .global _ass_par

_ass_par:

    MVK     40, B0            ; nombre d’itérations
  ||ZERO    A6                ; accumulateur
loop1:
    ; deux LDH en parallèle sur .D1 et .D2
    LDH      *A4++, A2     ; x[i]
||  LDH      *B4++, B2     ; h[i]
    NOP     4

    MPY      A2, B2, A3
    NOP
    ADD      A3, A6, A6

    SUB      B0, 1, B0
    [B0]    B    loop1
    NOP     5

    MV A6,A4
    B B3
    NOP     5


