.section .data

.align 8

.org 0x1000
__PML4E:
    .quad       0x102007
    .fill       255, 8, 0
    .quad       0x102007
    .fill       255, 8, 0

.org 0x2000
__PDPTE:
    .quad       0x103003
    .fill       511, 8, 0

.org 0x3000
__PDE:
    .quad       0x000083
    .quad       0x200083
    .quad       0x400083
    .quad       0x600083
    .quad       0x800083
    .quad       0xa00083
    .quad       0xc00083
    .quad       0xe00083
    .quad       0x1000083
    .quad       0x1200083
    .quad       0x1400083
    .quad       0x1600083
    .quad       0x1800083
    .fill       499, 8, 0

/**
GDT Entry
    Limit       Byte 0-1    段大小上限的低 16 位元（64-bit 模式下硬體直接忽略）。
    Base        Byte 2-3    段起始位址的低 16 位元（64-bit 模式下硬體強制當作 0）。
                Byte 4      段起始位址的第 16~23 位元（同樣強制當作 0）。
    Access      Byte 5      權限與屬性核心位元組（詳見下方拆解）。
    Flag+Limit  Byte 6      高 4 位是模式旗標（64-bit 關鍵），低 4 位是 Limit 高位。
    Base        Byte 7      段起始位址的最高 8 位元（同樣強制當作 0）。
*/

// 所以真正要睇的位置是3-6位數字
/** Access: 
Active(1b)
Ring(2b)
SYSTEM_FLAG(1b) [1 => code/data, 0 => system segment]
DESC_TYPE(4b) [Executable|Conforming|Readable|Accessed]
*/
/** Flag:   
GRANULARITY_FLAG(32 bit mode 下，1代表limit以4KB頁為單位，0代表以B為單位) [useless in 64bit] 
DEFAUT_SIZE32(0)[32bit = 1 , 64bit = 0] 
CODE64_FLAG (If executable, Long Mode!If data, ignored) 
Ignored
*/
.global GDT_Table
GDT_Table:
    .quad   0x0000000000000000  /* 0 NULL descriptor 00*/
    .quad   0x0020980000000000  /* 1 KERNEL CODE 64-bit Segment 08, FLAG=0010, ACCESS=10011000*/
    .quad   0x0000920000000000  /* 2 KERNEL DATA 64-bit Segment 10, FLAG=0000, ACCESS=10010010*/
    .quad   0x0020f80000000000  /* 3 USER   CODE 64-bit Segment 18, FLAG=0010, ACCESS=11111000*/
    .quad   0x0000f20000000000  /* 4 USER   DATA 64-bit Segment 20, FLAG=0000, ACCESS=11110010*/
    .quad   0x00cf9a000000ffff  /* 5 KERNEL CODE 32-bit Segment 28, FLAG=1100, ACCESS=10011010, BASE=00000000, LIMIT=fffff pages [00000000 to ffffffff]*/
    .quad   0x00cf92000000ffff  /* 6 KERNEL DATA 32-bit Segment 30, FLAG=1100, ACCESS=10010010, BASE=00000000, LIMIT=fffff pages [00000000 to ffffffff]*/
    .fill   10, 8, 0            /* 8-9 TSS (jmp one segment 7) in long-mode 128-bit 40*/
GDT_END:

GDT_POINTER:
GDT_LIMIT:      .word GDT_END - GDT_Table - 1
GDT_BASE:       .quad GDT_Table 

.globl IDT_Table
IDT_Table:
    .fill 512, 8, 0
IDT_END:

IDT_POINTER:
IDT_LIMIT:      .word IDT_END - IDT_Table - 1
IDT_BASE:       .quad IDT_Table

.globl TSS64_Table

TSS64_Table:
    .fill 13, 8, 0
TSS64_END:

TSS64_POINTER:
TSS64_LIMIT:    .word TSS64_END - TSS64_Table - 1
TSS64_BASE:     .quad TSS64_Table


.section .text

.globl _start 

_start:
    mov %ss,    %ax 
    mov %ax,    %ds
    mov %ax,    %es
    mov %ax,    %fs
    mov %ax,    %ss 
    mov $0x7E00, %esp

    movq $0x101000, %rax 
    movq %rax,  %cr3 

    lgdt    GDT_POINTER(%rip)

    lidt    IDT_POINTER(%rip)

    mov $0x10,  %ax 
    mov %ax,    %ds
    mov %ax,    %ss
    mov %ax,    %fs
    mov %ax,    %gs
    mov %ax,    %ds

    movq $0x7E00, %rsp 

    movq $0x101000, %rax 
    movq %rax,  %cr3 
    movq swiitch_seg(%rip), %rax 
    pushq $0x08
    pushq %rax
    lretq 

swiitch_seg:
    .quad entry64 

entry64:
    movq $0x10, %rax 
    movq %rax, %ds
    movq %rax, %es
    movq %rax, %gs
    movq %rax, %ss 
    movq $0xffff800000007E00, %rsp 

    movq go_to_kernel(%rip), %rax
    pushq $0x08
    pushq %rax 
    lretq 

go_to_kernel:
    .quad Start_Kernel


