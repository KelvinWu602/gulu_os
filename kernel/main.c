#include "printk.h"

void Start_Kernel(void){
    CONSOLE.frame_buffer_base = (int*) 0xffff800003000000;
    CONSOLE.cursor_x = 0;
    CONSOLE.cursor_y = 5;
    CONSOLE.SCREEN_WIDTH = 1280;
    CONSOLE.SCREEN_HEIGHT = 800;
    int* frame_buf = (int*) 0xffff800003000000; // CPU only use 48 bits
    int i;

    // red
    for(i = 0; i < 1280*20; i+=4){
        *((char*)frame_buf + i + 0) = 0x00;
        *((char*)frame_buf + i + 1) = 0x00;
        *((char*)frame_buf + i + 2) = 0xff;
        *((char*)frame_buf + i + 3) = 0x00;
    }

    // green
    for(i = 1280*20; i < 1280*20 * 2; i+=4){
        *((char*)frame_buf + i + 0) = 0x00;
        *((char*)frame_buf + i + 1) = 0xff;
        *((char*)frame_buf + i + 2) = 0x00;
        *((char*)frame_buf + i + 3) = 0x00;
    }

    // blue
    for(i = 1280*20*2; i < 1280*20 * 3; i+=4){
        *((char*)frame_buf + i + 0) = 0xff;
        *((char*)frame_buf + i + 1) = 0x00;
        *((char*)frame_buf + i + 2) = 0x00;
        *((char*)frame_buf + i + 3) = 0x00;
    }

    _print_char('H', 0xff000000, 0xffffff00);
    CONSOLE.cursor_x ++;
    _print_char('E', 0xff000000, 0xffffff00);
    CONSOLE.cursor_x ++;
    _print_char('L', 0xff000000, 0xffffff00);
    CONSOLE.cursor_x ++;
    _print_char('L', 0xff000000, 0xffffff00);
    CONSOLE.cursor_x ++;
    _print_char('O', 0xff000000, 0xffffff00);
    CONSOLE.cursor_x  = 0;
    CONSOLE.cursor_y ++;

    _print_char('W', 0xff000000, 0xffffff00);
    CONSOLE.cursor_x ++;
    _print_char('O', 0xff000000, 0xffffff00);
    CONSOLE.cursor_x ++;
    _print_char('R', 0xff000000, 0xffffff00);
    CONSOLE.cursor_x ++;
    _print_char('L', 0xff000000, 0xffffff00);
    CONSOLE.cursor_x ++;
    _print_char('D', 0xff000000, 0xffffff00);
    CONSOLE.cursor_x ++;

    while(1);
}