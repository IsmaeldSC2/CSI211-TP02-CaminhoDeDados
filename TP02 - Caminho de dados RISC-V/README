
# TP01/02 – Caminho de Dados RISC-V (Grupo 17)

Subset implementado: **lh, sh, add, or, andi, sll, bne**.

## Estrutura
```
src/        # Verilog (CPU single-cycle e periféricos)
sim/        # Testbench (tb.v)
asm/        # Programa de teste (.s) e máquina (.hex)
data/       # Estados iniciais de registradores e memória
doc/        # LaTeX SBC (paper.tex)
```

## Como simular (Icarus Verilog)
```
cd sim
iverilog -g2012 -I ../src -o run ../src/*.v tb.v
vvp run
```

A simulação imprime os **32 registradores** e os **primeiros 32 bytes da memória de dados**.

## Programa de teste (resumo)
- Pré-carrega DMEM[0..1] com meio-palavra `0x0007`.
- `lh x1, 0(x0)` → x1=7
- `sll x2, x1, x0` → x2=7
- `add x3, x1, x2` → x3=14
- `bne x3, x2, LABEL` (salta)
- `andi x5, x3, 0xF` → x5=14
- `sh x5, 2(x0)` → escreve 14 em DMEM[2..3]
- `or x7, x6, x0` e `sh x7, 4(x0)` → escreve 14 em DMEM[4..5]

Resultado esperado: DMEM[2..5] devem conter `0x0E 0x00 0x0E 0x00` (little-endian).
