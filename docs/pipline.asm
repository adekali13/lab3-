; Historical listing transcribed from Lab 3 report, Listing 6.
; Not included in the default CCS build; target validation required.
        .global _pipline
_pipline:
C0:
        ZERO A6
||      MVK 40, B0
||      LDH *A4++, A2
||      LDH *B4++, B2
C1:
        LDH *A4++, A2
||      LDH *B4++, B2
|| [B0] SUB B0, 1, B0
C2:
        LDH *A4++, A2
||      LDH *B4++, B2
|| [B0] SUB B0, 1, B0
|| [B0] B LOOP3
C3:
        LDH *A4++, A2
||      LDH *B4++, B2
|| [B0] SUB B0, 1, B0
|| [B0] B LOOP3
C4:
        LDH *A4++, A2
||      LDH *B4++, B2
|| [B0] SUB B0, 1, B0
|| [B0] B LOOP3
C5:
        LDH *A4++, A2
||      LDH *B4++, B2
|| [B0] SUB B0, 1, B0
|| [B0] B LOOP3
||      MPY A2, B2, A3
C6:
        LDH *A4++, A2
||      LDH *B4++, B2
|| [B0] SUB B0, 1, B0
|| [B0] B LOOP3
||      MPY A2, B2, A3
LOOP3:
        LDH *A4++, A2
||      LDH *B4++, B2
|| [B0] SUB B0, 1, B0
|| [B0] B LOOP3
||      MPY A2, B2, A3
||      ADD A6, A3, A6
        B B3
        MV A6, A4
        NOP 4
