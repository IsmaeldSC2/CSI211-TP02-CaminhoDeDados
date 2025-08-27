; Program for Group 17 (lh, sh, add, or, andi, sll, bne)
; Memory preloaded: at DMEM[0..1] halfword 7 (little-endian)
; Goal: copy 7, do some ops, and store results at addresses 2 and 4

    lh x1, 0(x0)        ; x1 = 7
    sll x2, x1, x0      ; x2 = x1 << 0 = 7
    add x3, x1, x2      ; x3 = 14
    bne x3, x2, LABEL   ; branch taken (14 != 7)
    or  x4, x0, x0      ; (skipped)
LABEL:
    andi x5, x3, 0xF    ; x5 = 14 & 15 = 14
    sh x5, 2(x0)        ; store 14 at DMEM[2..3]
    bne x5, x3, END     ; not taken (14 == 14)
    sll x6, x5, x0      ; x6 = 14
END:
    or  x7, x6, x0      ; x7 = 14
    sh x7, 4(x0)        ; store 14 at DMEM[4..5]
