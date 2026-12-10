#include "alu_ip_regs.h"
#include "uart_parser.h"

#include "platform.h"
#include "xil_printf.h"

// AXI base and supported command syntax
static void print_welcome(void) {
    xil_printf("\r\n=== ALU (UART + AXI) ===\r\n");
    xil_printf("Base 0x%08lX\r\n", (unsigned long) ALU_IP_S_AXI_BASEADDR);
    xil_printf("Operands A,B: 0..15. Operations: add, sub, mul, shl\r\n");
    xil_printf("Type: <op> <A> <B>  e.g. add 3 5 | sub 7 2 | mul 3 4 | shl 1 2\r\n");
    xil_printf("Type q to quit\r\n");
}

static void print_prompt(void) {
    xil_printf("\r\n> ");
}

// Run ALU over AXI and print result / flags on UART
static void alu_axi_run(unsigned op, unsigned a, unsigned b) {
    u32 result, carry, ovf;

    alu_ip_run(op, a, b, &result, &carry, &ovf);
    xil_printf("op=%u A=%u B=%u -> result=%lu carry=%lu overflow=%lu\r\n",
               op, a, b, (unsigned long) result, (unsigned long) carry,
               (unsigned long) ovf);
}

int main(void) {
    char line[80];

    init_platform();
    print_welcome();

    for (;;) {
        print_prompt();
        if (uart_read_line(line, sizeof(line)) != 0) {
            continue;
        }
        if (line[0] == '\0') {
            continue;
        }

        unsigned cmd_op, cmd_a, cmd_b;

        if (uart_parse_alu_command(line, &cmd_op, &cmd_a, &cmd_b) == 0) {
            alu_axi_run(cmd_op, cmd_a, cmd_b);
            continue;
        }

        if (line[0] == 'q' || line[0] == 'Q') {
            xil_printf("Exiting...\r\n");
            break;
        }

        xil_printf("Unknown (try: add 3 5)\r\n");
    }

    cleanup_platform();
    return 0;
}
