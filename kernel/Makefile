all: system systemS
	objcopy -I elf64-x86-64 -S -R ".eh_frame" -R ".comment" -O binary system kernel.bin

systemS: system
	objdump -D system > system.S

system: head.o main.o 
	ld -b elf64-x86-64 -o system head.o main.o -T Kernel.lds

haed.o: head.S 
	gcc -E head.S > head.s
	as --64 -o head.o head.s 

main.o: main.c 
	gcc -mcmodel=large -fno-builtin -fno-stack-protector -fno-pie -fno-pic -fno-common -std=gnu89 -nostartfiles -Wno-address-of-packed-member -m64 -c main.c

clean:
	rm -rf head.o main.o kernel.bin system sys