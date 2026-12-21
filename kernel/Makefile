UNAME := $(shell uname)
ifeq ($(UNAME), Darwin)
    CC = x86_64-elf-gcc
    LD = x86_64-elf-ld
    AS = x86_64-elf-as
    OBJCOPY = x86_64-elf-objcopy
    OBJDUMP = x86_64-elf-objdump
else
    CC = gcc
    LD = ld
    AS = as
    OBJCOPY = objcopy
    OBJDUMP = objdump
endif


all: system systemS
	$(OBJCOPY) -I elf64-x86-64 -S -R ".eh_frame" -R ".comment" -O binary system kernel.bin

systemS: system
	$(OBJDUMP) -D system > system.S

system: head.o main.o font.o printk.o
	$(LD) -b elf64-x86-64 -o system head.o main.o font.o printk.o -T Kernel.lds

haed.o: head.S 
	$(CC) -E head.S > head.s
	$(AS) --64 -o head.o head.s 

main.o: main.c 
	$(CC) -mcmodel=large -fno-builtin -fno-stack-protector -fno-pie -fno-pic -fno-common -std=gnu89 -nostartfiles -Wno-address-of-packed-member -m64 -c main.c

font.o: font.c
	$(CC) -mcmodel=large -fno-builtin -fno-stack-protector -fno-pie -fno-pic -fno-common -std=gnu89 -nostartfiles -Wno-address-of-packed-member -m64 -c font.c

printk.o: printk.c
	$(CC) -mcmodel=large -fno-builtin -fno-stack-protector -fno-pie -fno-pic -fno-common -std=gnu89 -nostartfiles -Wno-address-of-packed-member -m64 -c printk.c

clean:
	rm -rf head.o main.o kernel.bin system sys