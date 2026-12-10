# TP Final - Microarquitecturas y Softcores

ALU de 4 bits en la PL de la Arty Z7-10. IP AXI4-Lite `alu_axi`, aplicación standalone por UART y System ILA.

## Firmware

Fuentes en `src/`:

| Archivo                           | Rol                        |
|-----------------------------------|----------------------------|
| `tp_alu_uart_main.c`              | `main`, banner, bucle UART |
| `uart_parser.c` / `uart_parser.h` | Línea `op A B`             |
| `alu_ip_regs.h`                   | Offsets y `alu_ip_run()`   |


En el SDK, **Build** de `tp_alu_uart`. Comandos: `add`, `sub`, `mul`, `shl`, operandos 0-15. `q` sale.

`add 2 3` → `result=5 carry=0 overflow=0`.

El programa escribe A (`0x04`), B (`0x08`) y el opcode (`0x00`), y después lee `OUT` (`0x0C`).

## Simulación del IP

`ip_repo/alu_axi_1.0/sim/alu_axi_tb.vhd` instancia el esclavo AXI completo. Escribe A, B y el opcode como el firmware, lee `OUT` y compara el LED y el resultado.

Doce casos de suma, resta, producto y desplazamiento, más una escritura a `OUT` (solo lectura): 25 verificaciones. En Vivado Simulator para probar, poner como top a `alu_axi_tb`. 

## Bitstream y SDK

1. **Generate Bitstream**. Si el ILA se armó con Set Up Debug, reimplementar antes.
2. **File → Export → Export Hardware**, con bitstream, a `tp_final.sdk/` (`system_wrapper.hdf`).
3. En el SDK, actualizar la plataforma con ese `.hdf`, regenerar `tp_alu_uart_bsp` y compilar `tp_alu_uart`.

## System ILA

No está en el block design. Se inserta con **Set Up Debug** sobre el diseño sintetizado (`u_ila_0`, 1024 muestras).
Sondas: `slv_reg_wren`, `slv_reg0`-`slv_reg3`, `result_o`, `carry_o`, `overflow_o` y `dbg_led`.

## Mapa de registros

Base `XPAR_ALU_AXI_0_S_AXI_BASEADDR` (`0x43C00000`).

| Offset | Registro | Contenido                                                            |
|--------|----------|----------------------------------------------------------------------|
| `0x00` | CTRL     | opcode: add 0, sub 1, mul 2, shl 3                                   |
| `0x04` | A        | operando A (0-15)                                                    |
| `0x08` | B        | operando B (0-15)                                                    |
| `0x0C` | OUT      | resultado en los bits 3 a 0, carry en el bit 4, overflow en el bit 5 |

## Estructura

| Ruta                     | Qué es            |
|--------------------------|-------------------|
| `tp_final.xpr`           | Proyecto Vivado   |
| `ip_repo/alu_axi_1.0/`   | RTL del IP y `sim/alu_axi_tb.vhd` |
| `src/`                   | Firmware          |
| `tp_final_ArtyZ7_10.xdc` | Pines y el ILA    |
| `tp_final.sdk/`          | Workspace del SDK |
