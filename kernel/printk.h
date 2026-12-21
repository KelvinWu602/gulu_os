#ifndef PRINTK_H
#define PRINTK_H

struct console {
    int cursor_x;
    int cursor_y;
    
    int* frame_buffer_base;
    int SCREEN_WIDTH;
    int SCREEN_HEIGHT;
};

extern struct console CONSOLE;

void _print_char(char c, int font_color, int bg_color);

#endif