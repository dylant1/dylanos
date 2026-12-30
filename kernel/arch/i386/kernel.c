#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

/*
    VGA: 2 bytes per screen character
    7       6-4	                3-0                 7-0
    Blink	Background color	Foreground color	Code point
*/

typedef enum VGA_COLOR {
    BLACK,
    BLUE,
    GREEN,
    // finish filling this out
} Color ;

uint16_t volatile *VGA_BUFFER = (uint16_t *) 0xB8000;
uint16_t volatile VGA_offset = 0;
// TODO: Figure out why my qemu display is smaller than this
const uint16_t SCREEN_WIDTH = 80;
const uint16_t SCREEN_HEIGHT = 50;

uint16_t get_vga_char(Color aBgColor, Color aFgColor, char aCharacter) {
    return (aBgColor << 13) | (aFgColor << 8) | aCharacter;
}

void init_terminal(void) {
    //current will be incremented
    VGA_offset = 0;
    for (int i = 0; i < SCREEN_WIDTH; ++i) {
        for (int j = 0; j < SCREEN_HEIGHT; ++j) {
            uint16_t pos = SCREEN_HEIGHT * j + i;
            // black background for now
            VGA_BUFFER[pos] = (BLACK << 13);
        }
    }
}

void put_char(char aCharacter) {
    const char c = get_vga_char(GREEN, BLUE, aCharacter);
    VGA_BUFFER[VGA_offset++] = c;
}

void printk(char *aString) {
    while (*aString != '\0') {
        put_char(*aString);
        aString++;
    }
}


void kernel_main(void)
{

    init_terminal();
    // printk("hello world");
    printk("hello world!");
    // suspent cpu until interrupt
    __asm__ volatile ("hlt");
}