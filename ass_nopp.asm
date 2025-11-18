
    .global _ass_nopp

_ass_nopp:

    MVK     40, B0           ; compteur
  ||ZERO    A6               ; accumulateur

loop2:
    LDH      *A4++, A2    ; x[i]
  ||LDH      *B4++, B2   ; h[i]

    SUB      B0, 1, B0        ; décrémente le compteur
    [B0]    B    loop2       ;
    NOP 2

    MPY      A2, B2, A3
    NOP
    ADD      A3, A6, A6

    MV A6,A4
    B B3
    NOP     5

