# ⚡ Eletrônica digital: VHDL e diagramas de blocos no Quartus

> 🇬🇧 [English summary below](#english-summary)

Projetos de lógica digital que fiz no **Técnico Integrado em Eletrônica da UTFPR** (2020 e 2021), nas disciplinas de Lógica Programável e Eletrônica Digital 3. Os circuitos foram descritos em **VHDL** ou desenhados como **diagramas de blocos** no **Intel Quartus Prime** e verificados por **simulação de formas de onda**, tendo como alvo a FPGA **Cyclone IV E (EP4CE6E22A7)**.

Foi meu primeiro contato com FPGA, antes do [jogo de reflexo em VHDL](https://github.com/BrunoCorrea39/jogo-reflexo-fpga-vhdl) que fiz na Engenharia de Computação.

![VHDL](https://img.shields.io/badge/VHDL-hardware-6A5ACD)
![Quartus](https://img.shields.io/badge/Intel-Quartus_Prime-0071C5?logo=intel&logoColor=white)
![FPGA](https://img.shields.io/badge/FPGA-Cyclone_IV_E-0071C5)

## Conteúdo

### Circuitos em VHDL ([`vhdl/`](vhdl))

| Circuito | O que faz |
| --- | --- |
| [`porta-and`](vhdl/porta-and/EXAND.vhd) | porta AND de duas entradas, o primeiro exemplo de entidade e arquitetura |
| [`expressao-logica`](vhdl/expressao-logica/EX1.vhd) | a expressão `y = (A·B) + C` |
| [`multiplexador-4x1`](vhdl/multiplexador-4x1/EX3.vhd) | multiplexador de quatro barramentos de 4 bits, com `when ... else` e simulação |
| [`ula-4-bits`](vhdl/ula-4-bits/EX4.vhd) | ULA genérica de N bits (padrão 4): soma, subtração, AND, OR e XOR escolhidas por um seletor, com `numeric_std` e simulação |

### Circuitos em diagrama de blocos ([`diagramas/`](diagramas))

| Circuito | O que faz |
| --- | --- |
| [`contador-sincrono-4-bits`](diagramas/contador-sincrono-4-bits) | contador binário síncrono com 4 flip-flops D e lógica de próximo estado com XOR e AND |
| [`contador-sincrono-7-bits`](diagramas/contador-sincrono-7-bits) | a mesma ideia estendida para 7 flip-flops |
| [`contador-0-a-99`](diagramas/contador-0-a-99) | contador de 0 a 99 com 7 flip-flops D e lógica de reinício, com o projeto completo do Quartus (`.qpf` e `.qsf`) |

Cada pasta traz o arquivo do circuito (`.vhd` ou `.bdf`) e, quando existe, a forma de onda de simulação (`.vwf`).

## Como abrir

1. Instale o Intel Quartus Prime Lite (os projetos foram feitos na versão 15.1 com o ModelSim-Altera).
2. Para o contador de 0 a 99, abra `diagramas/contador-0-a-99/Tarefa1_contador_0_99.qpf`.
3. Para os outros, crie um projeto para a Cyclone IV E, adicione o `.vhd` ou `.bdf` como entidade principal e abra o `.vwf` no simulador.

As pastas geradas pelo Quartus (`db/`, `incremental_db/`, `output_files/`, `simulation/`) foram deixadas de fora.

---

## English summary

Digital logic coursework from the UTFPR electronics technical high school (2020–2021): small VHDL designs (AND gate, logic expression, 4×1 multiplexer, generic N-bit ALU with `numeric_std`) and schematic block diagrams in Intel Quartus Prime (4- and 7-bit synchronous counters built from D flip-flops, and a 0–99 counter), each verified with waveform simulation and targeting a Cyclone IV E FPGA.
