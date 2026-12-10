#include "alu_axi.h"
#include "xil_printf.h"

XStatus ALU_AXI_Reg_SelfTest(void *baseaddr_p)
{
	u32 baseaddr = (u32)baseaddr_p;
	int i;

	xil_printf("ALU_AXI self-test (regs 0..2 writable)...\r\n");

	for (i = 0; i < 3; i++) {
		u32 w = (u32)(i + 1U) * 0x11U;
		ALU_AXI_mWriteReg(baseaddr, (unsigned)i * 4U, w);
		if (ALU_AXI_mReadReg(baseaddr, (unsigned)i * 4U) != w) {
			xil_printf("FAIL reg %d\r\n", i);
			return XST_FAILURE;
		}
	}

	(void)ALU_AXI_mReadReg(baseaddr, ALU_AXI_S_AXI_REG3_OFFSET);
	xil_printf("ALU_AXI self-test passed\r\n");
	return XST_SUCCESS;
}