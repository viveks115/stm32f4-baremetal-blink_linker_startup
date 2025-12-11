#include <stdint.h>

#define RCC_AHB1ENR   (*(volatile uint32_t *)0x40023830)
#define GPIOD_MODER   (*(volatile uint32_t *)0x40020C00)
#define GPIOD_ODR     (*(volatile uint32_t *)0x40020C14)

#define LED_PIN 12  // PD12 (Green LED)
#define DELAY_COUNT 1000000

void delay(uint32_t count) {
    while (count--);
}

int main(void) {
    // Enable GPIOD clock
    RCC_AHB1ENR |= (1 << 3);
    
    // Configure PD12 as output (mode = 01)
    GPIOD_MODER |= (1 << (LED_PIN * 2));
    
    while (1) {
        // Toggle LED
        GPIOD_ODR ^= (1 << LED_PIN);
        delay(DELAY_COUNT);
    }
    
    return 0;
}