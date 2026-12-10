#ifndef ALU_IP_REGS_H
#define ALU_IP_REGS_H

#include "xil_io.h"
#include "xparameters.h"

// AXI slave base address
#ifndef ALU_IP_S_AXI_BASEADDR
#define ALU_IP_S_AXI_BASEADDR XPAR_ALU_AXI_0_S_AXI_BASEADDR
#endif

#define ALU_REG_CTRL_OFFSET 0U   // Byte offset: opcode select
#define ALU_REG_A_OFFSET    4U   // Byte offset: operand A
#define ALU_REG_B_OFFSET    8U   // Byte offset: operand B
#define ALU_REG_OUT_OFFSET  12U  // Byte offset: result and flags (read)

#define ALU_OP_ADD 0U  // Opcode: add
#define ALU_OP_SUB 1U  // Opcode: sub
#define ALU_OP_MUL 2U  // Opcode: mul
#define ALU_OP_SHL 3U  // Opcode: shl

#define ALU_OUT_RESULT_MASK 0x0000000FU  // OUT[3:0]: 4-bit result
#define ALU_OUT_CARRY_BIT   4U            // OUT[4]: carry
#define ALU_OUT_OVF_BIT     5U            // OUT[5]: overflow

static void alu_ip_write_ctrl(u32 opcode) {
    Xil_Out32(ALU_IP_S_AXI_BASEADDR + ALU_REG_CTRL_OFFSET, opcode & 3U);
}

static void alu_ip_write_a(u32 a) {
    Xil_Out32(ALU_IP_S_AXI_BASEADDR + ALU_REG_A_OFFSET, a & 0xFU);
}

static void alu_ip_write_b(u32 b) {
    Xil_Out32(ALU_IP_S_AXI_BASEADDR + ALU_REG_B_OFFSET, b & 0xFU);
}

static u32 alu_ip_read_out(void) {
    return Xil_In32(ALU_IP_S_AXI_BASEADDR + ALU_REG_OUT_OFFSET);
}

static void alu_ip_run(u32 opcode, u32 a, u32 b, u32 *result, u32 *carry, u32 *overflow) {
    alu_ip_write_a(a);
    alu_ip_write_b(b);
    alu_ip_write_ctrl(opcode);

    u32 out = alu_ip_read_out();
    if (result) {
        *result = out & ALU_OUT_RESULT_MASK;
    }
    if (carry) {
        *carry = (out >> ALU_OUT_CARRY_BIT) & 1U;
    }
    if (overflow) {
        *overflow = (out >> ALU_OUT_OVF_BIT) & 1U;
    }
}

#endif
