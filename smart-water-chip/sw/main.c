#include <stdio.h>
#include <stdint.h>
#include "uart.h"

// Simulated memory-mapped registers for the water sensor
#define WATER_SENSOR_REG   (*(volatile uint8_t*)0x80000000)
#define WATER_SENSOR_VALID (*(volatile uint8_t*)0x80000001)

int main(void) {
    uart_init();

    while (1) {
        uint8_t valid = WATER_SENSOR_VALID;
        if (valid) {
            uint8_t level = WATER_SENSOR_REG;
            uart_send_string("Water Level: ");
            uart_send_hex(level);
            uart_send_string("\r\n");
        }
    }
    return 0;
}
