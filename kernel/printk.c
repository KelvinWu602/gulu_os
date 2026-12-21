#include "font.h"
#include "printk.h"

struct console CONSOLE;

// color: 0xrrggbbaa
void _print_char(char c, int font_color, int bg_color) {
    const int PIXELS_PER_LINE = CONSOLE.SCREEN_WIDTH * FONT_HEIGHT;
    char* base = (char*) (CONSOLE.frame_buffer_base + CONSOLE.cursor_x * FONT_WIDTH + CONSOLE.cursor_y * PIXELS_PER_LINE);
    int i, j;
    for(i = 0; i < FONT_HEIGHT ; ++i){
        for(j = 0; j < FONT_WIDTH; ++j){
            // base + j * 4 + i * ;
            char* pixel = base + j * 4 + i * CONSOLE.SCREEN_WIDTH * 4;
            unsigned char color_choice = get_color(c, i, j);
            int color;
            if(color_choice > 0){
                // colored pixel
                color = font_color;
            }else{
                // background pixel
                color = bg_color;
            }
            *(pixel+0) =  (char)((color & 0x0000ff00) >> 8);    // b
            *(pixel+1) =  (char)((color & 0x00ff0000) >> 16);   // g
            *(pixel+2) =  (char)((color & 0xff000000) >> 24);   // r
            *(pixel+3) =  (char)(color & 0x000000ff);           // a
        }
    }
}