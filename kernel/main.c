void Start_Kernel(void){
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

    while(1);
}