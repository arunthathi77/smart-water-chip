#include <stdint.h>
#include "uart.h"

// Memory-mapped UART registers
#define UART_TX_REG   (*(volatile uint8_t*)0x90000000)
#define UART_STATUS   (*(volatile uint8_t*)0x90000001)

void uart_init(void) {
    // No init for this simple simulation
}

void uart_send_char(char c) {
    while (UART_STATUS & 0x01) {
        // Wait until UART not busy
    }
    UART_TX_REG = (uint8_t)c;
}

void uart_send_string(const char *s) {
    while (*s) {
        uart_send_char(*s++);
    }
}

void uart_send_hex(uint8_t val) {
    const char hex[] = "0123456789ABCDEF";
    uart_send_char(hex[(val >> 4) & 0x0F]);
    uart_send_char(hex[val & 0x0F]);
}
