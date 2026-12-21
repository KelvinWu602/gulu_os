#ifndef FONT_H
#define FONT_H

extern unsigned char FONT_WIDTH;
extern unsigned char FONT_HEIGHT;
extern unsigned char font_ascii[256][16];

unsigned char get_color(char c, int i, int j);
#endif