#ifndef UART_PARSER_H
#define UART_PARSER_H

#include <stddef.h>

int uart_read_line(char *buffer, size_t capacity);

int uart_parse_alu_command(const char *line, unsigned *opcode, unsigned *a, unsigned *b);

#endif
