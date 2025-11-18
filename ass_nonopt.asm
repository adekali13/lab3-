
    ; ass_nonopt.asm : y = Σ x(i)h(i) (version non optimisée)


    .global _ass_nonopt

    ; x dans A4 , h dans B4 automatiquement

_ass_nonopt:
    ; B0 = 40 (nombre d’itérations)
    MVK     40, B0
    ; A6 = accumulateur (somme)
    ZERO    A6

loop0:
    ; charge x[i] et h[i] de façon séquentielle (aucun parallélisme)
    LDH      *A4++, A2        ; x[i]
    LDH      *B4++, B2       ; h[i]
    NOP     4                    ; latence du load

    MPY      A2, B2, A3      ; produit x[i]*h[i]
    NOP
    ADD      A3, A6, A6       ; somme += produit

    SUB      B0, 1, B0        ; décrémente le compteur
    [B0]    B    loop0        ;
    NOP     5                    ;


    MV A6,A4 ; A4 return=y
    B B3
    NOP 5






