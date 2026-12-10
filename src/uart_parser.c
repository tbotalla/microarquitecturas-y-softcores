#include "uart_parser.h"
#include "alu_ip_regs.h"

#include "xil_printf.h"

#include <stdio.h>
#include <string.h>

#define UART_ASCII_BS  0x08U  // Backspace
#define UART_ASCII_DEL 0x7fU  // Delete
#define UART_ASCII_CR  0x0dU  // Carriage return (Enter)
#define UART_ASCII_LF  0x0aU  // Line feed (Enter)

typedef struct {
    const char *name;
    unsigned opcode;
} uart_op_alias_t;

static const uart_op_alias_t opcode_aliases[] = {
    {"add", ALU_OP_ADD},
    {"sub", ALU_OP_SUB},
    {"mul", ALU_OP_MUL},
    {"shl", ALU_OP_SHL},
};

static int lookup_opcode(const char *name, unsigned *opcode) {
    size_t i;

    for (i = 0; i < sizeof(opcode_aliases) / sizeof(opcode_aliases[0]); i++) {
        if (strcmp(name, opcode_aliases[i].name) == 0) {
            *opcode = opcode_aliases[i].opcode;
            return 0;
        }
    }
    return -1;
}

int uart_read_line(char *buffer, size_t capacity) {
    size_t len = 0;

    if (capacity < 2) {
        return -1;
    }

    for (;;) {
        unsigned char c = (unsigned char) inbyte();

        // Enter: empty line ignored, if there's some text, end the line
        if (c == UART_ASCII_CR || c == UART_ASCII_LF) {
            if (len == 0) {
                continue;
            }
            buffer[len] = '\0';
            xil_printf("%c%c", UART_ASCII_CR, UART_ASCII_LF);
            return 0;
        }

        // Backspace or DEL: delete last char and local echo
        if (c == UART_ASCII_BS || c == UART_ASCII_DEL) {
            if (len > 0) {
                len--;
                xil_printf("%c %c", UART_ASCII_BS, UART_ASCII_BS);
            }
            continue;
        }

        // Capacity exceeded
        if (len + 1 >= capacity) {
            return -1;
        }

        buffer[len++] = (char) c;
        xil_printf("%c", c);
    }
}

int uart_parse_alu_command(const char *line, unsigned *opcode, unsigned *a, unsigned *b) {
    char opname[4]; // longest opcode name 3 chars + string terminator = 4 bytes
    unsigned ua;
    unsigned ub;

    /*
     * Format: "<opcode> <A> <B>" (e.g. add 3 5)
     * We only use the first 3 fields, the rest of the line is ignored
     */
    if (sscanf(line, " %3s %u %u", opname, &ua, &ub) != 3) {
        return -1;
    }
    if (lookup_opcode(opname, opcode) != 0 || ua > 15U || ub > 15U) {
        return -1;
    }

    *a = ua;
    *b = ub;
    return 0;
}
