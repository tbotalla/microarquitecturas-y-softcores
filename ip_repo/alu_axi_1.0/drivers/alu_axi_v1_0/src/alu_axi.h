#ifndef ALU_AXI_H
#define ALU_AXI_H

#include "xil_types.h"
#include "xil_io.h"
#include "xstatus.h"

#define ALU_AXI_S_AXI_REG0_OFFSET 0
#define ALU_AXI_S_AXI_REG1_OFFSET 4
#define ALU_AXI_S_AXI_REG2_OFFSET 8
#define ALU_AXI_S_AXI_REG3_OFFSET 12

#define ALU_AXI_mWriteReg(BaseAddress, RegOffset, Data) \
	Xil_Out32((BaseAddress) + (RegOffset), (u32)(Data))

#define ALU_AXI_mReadReg(BaseAddress, RegOffset) \
	Xil_In32((BaseAddress) + (RegOffset))

XStatus ALU_AXI_Reg_SelfTest(void *baseaddr_p);

#endif