
system:     file format elf64-x86-64


Disassembly of section .text:

ffff800000100000 <_start>:
ffff800000100000:	66 8c d0             	mov    %ss,%ax
ffff800000100003:	8e d8                	mov    %eax,%ds
ffff800000100005:	8e c0                	mov    %eax,%es
ffff800000100007:	8e e0                	mov    %eax,%fs
ffff800000100009:	8e d0                	mov    %eax,%ss
ffff80000010000b:	bc 00 7e 00 00       	mov    $0x7e00,%esp
ffff800000100010:	48 c7 c0 00 10 10 00 	mov    $0x101000,%rax
ffff800000100017:	0f 22 d8             	mov    %rax,%cr3
ffff80000010001a:	0f 01 15 ff 40 00 00 	lgdt   0x40ff(%rip)        # ffff800000104120 <GDT_END>
ffff800000100021:	0f 01 1d 02 51 00 00 	lidt   0x5102(%rip)        # ffff80000010512a <IDT_END>
ffff800000100028:	66 b8 10 00          	mov    $0x10,%ax
ffff80000010002c:	8e d8                	mov    %eax,%ds
ffff80000010002e:	8e d0                	mov    %eax,%ss
ffff800000100030:	8e e0                	mov    %eax,%fs
ffff800000100032:	8e e8                	mov    %eax,%gs
ffff800000100034:	8e d8                	mov    %eax,%ds
ffff800000100036:	48 c7 c4 00 7e 00 00 	mov    $0x7e00,%rsp
ffff80000010003d:	48 c7 c0 00 10 10 00 	mov    $0x101000,%rax
ffff800000100044:	0f 22 d8             	mov    %rax,%cr3
ffff800000100047:	48 8b 05 05 00 00 00 	mov    0x5(%rip),%rax        # ffff800000100053 <swiitch_seg>
ffff80000010004e:	6a 08                	push   $0x8
ffff800000100050:	50                   	push   %rax
ffff800000100051:	48 cb                	lretq

ffff800000100053 <swiitch_seg>:
ffff800000100053:	5b                   	pop    %rbx
ffff800000100054:	00 10                	add    %dl,(%rax)
ffff800000100056:	00 00                	add    %al,(%rax)
ffff800000100058:	80 ff ff             	cmp    $0xff,%bh

ffff80000010005b <entry64>:
ffff80000010005b:	48 c7 c0 10 00 00 00 	mov    $0x10,%rax
ffff800000100062:	8e d8                	mov    %eax,%ds
ffff800000100064:	8e c0                	mov    %eax,%es
ffff800000100066:	8e e8                	mov    %eax,%gs
ffff800000100068:	8e d0                	mov    %eax,%ss
ffff80000010006a:	48 bc 00 7e 00 00 00 	movabs $0xffff800000007e00,%rsp
ffff800000100071:	80 ff ff 
ffff800000100074:	48 8b 05 05 00 00 00 	mov    0x5(%rip),%rax        # ffff800000100080 <go_to_kernel>
ffff80000010007b:	6a 08                	push   $0x8
ffff80000010007d:	50                   	push   %rax
ffff80000010007e:	48 cb                	lretq

ffff800000100080 <go_to_kernel>:
ffff800000100080:	88 00                	mov    %al,(%rax)
ffff800000100082:	10 00                	adc    %al,(%rax)
ffff800000100084:	00 80 ff ff      	add    %al,0xff3ffff(%rax)

ffff800000100088 <Start_Kernel>:
ffff800000100088:	f3 0f 1e fa          	endbr64
ffff80000010008c:	55                   	push   %rbp
ffff80000010008d:	48 89 e5             	mov    %rsp,%rbp
ffff800000100090:	90                   	nop
ffff800000100091:	eb fd                	jmp    ffff800000100090 <Start_Kernel+0x8>

Disassembly of section .data:

ffff800000100098 <_data>:
	...

ffff800000101098 <__PML4E>:
ffff800000101098:	07                   	(bad)
ffff800000101099:	20 10                	and    %dl,(%rax)
	...
ffff800000101897:	00 07                	add    %al,(%rdi)
ffff800000101899:	20 10                	and    %dl,(%rax)
	...

ffff800000102098 <__PDPTE>:
ffff800000102098:	03 30                	add    (%rax),%esi
ffff80000010209a:	10 00                	adc    %al,(%rax)
	...

ffff800000103098 <__PDE>:
ffff800000103098:	83 00 00             	addl   $0x0,(%rax)
ffff80000010309b:	00 00                	add    %al,(%rax)
ffff80000010309d:	00 00                	add    %al,(%rax)
ffff80000010309f:	00 83 00 20 00 00    	add    %al,0x2000(%rbx)
ffff8000001030a5:	00 00                	add    %al,(%rax)
ffff8000001030a7:	00 83 00 40 00 00    	add    %al,0x4000(%rbx)
ffff8000001030ad:	00 00                	add    %al,(%rax)
ffff8000001030af:	00 83 00 60 00 00    	add    %al,0x6000(%rbx)
ffff8000001030b5:	00 00                	add    %al,(%rax)
ffff8000001030b7:	00 83 00 80 00 00    	add    %al,0x8000(%rbx)
ffff8000001030bd:	00 00                	add    %al,(%rax)
ffff8000001030bf:	00 83 00 a0 00 00    	add    %al,0xa000(%rbx)
ffff8000001030c5:	00 00                	add    %al,(%rax)
ffff8000001030c7:	00 83 00 c0 00 00    	add    %al,0xc000(%rbx)
ffff8000001030cd:	00 00                	add    %al,(%rax)
ffff8000001030cf:	00 83 00 e0 00 00    	add    %al,0xe000(%rbx)
ffff8000001030d5:	00 00                	add    %al,(%rax)
ffff8000001030d7:	00 83 00 00 01 00    	add    %al,0x10000(%rbx)
ffff8000001030dd:	00 00                	add    %al,(%rax)
ffff8000001030df:	00 83 00 20 01 00    	add    %al,0x12000(%rbx)
ffff8000001030e5:	00 00                	add    %al,(%rax)
ffff8000001030e7:	00 83 00 40 01 00    	add    %al,0x14000(%rbx)
ffff8000001030ed:	00 00                	add    %al,(%rax)
ffff8000001030ef:	00 83 00 60 01 00    	add    %al,0x16000(%rbx)
ffff8000001030f5:	00 00                	add    %al,(%rax)
ffff8000001030f7:	00 83 00 80 01 00    	add    %al,0x18000(%rbx)
	...

ffff800000104098 <GDT_Table>:
	...
ffff8000001040a4:	00 98 20 00 00 00    	add    %bl,0x20(%rax)
ffff8000001040aa:	00 00                	add    %al,(%rax)
ffff8000001040ac:	00 92 00 00 00 00    	add    %dl,0x0(%rdx)
ffff8000001040b2:	00 00                	add    %al,(%rax)
ffff8000001040b4:	00 f8                	add    %bh,%al
ffff8000001040b6:	20 00                	and    %al,(%rax)
ffff8000001040b8:	00 00                	add    %al,(%rax)
ffff8000001040ba:	00 00                	add    %al,(%rax)
ffff8000001040bc:	00 f2                	add    %dh,%dl
ffff8000001040be:	00 00                	add    %al,(%rax)
ffff8000001040c0:	ff                   	(bad)
ffff8000001040c1:	ff 00                	incl   (%rax)
ffff8000001040c3:	00 00                	add    %al,(%rax)
ffff8000001040c5:	9a                   	(bad)
ffff8000001040c6:	cf                   	iret
ffff8000001040c7:	00 ff                	add    %bh,%bh
ffff8000001040c9:	ff 00                	incl   (%rax)
ffff8000001040cb:	00 00                	add    %al,(%rax)
ffff8000001040cd:	92                   	xchg   %eax,%edx
ffff8000001040ce:	cf                   	iret
	...

ffff800000104120 <GDT_END>:
ffff800000104120:	87 00                	xchg   %eax,(%rax)

ffff800000104122 <GDT_BASE>:
ffff800000104122:	98                   	cwtl
ffff800000104123:	40 10 00             	rex adc %al,(%rax)
ffff800000104126:	00 80 ff ff      	add    %al,0xffff(%rax)

ffff80000010412a <IDT_Table>:
	...

ffff80000010512a <IDT_END>:
ffff80000010512a:	ff 0f                	decl   (%rdi)

ffff80000010512c <IDT_BASE>:
ffff80000010512c:	2a 41 10             	sub    0x10(%rcx),%al
ffff80000010512f:	00 00                	add    %al,(%rax)
ffff800000105131:	80 ff ff             	cmp    $0xff,%bh

ffff800000105134 <TSS64_Table>:
	...

ffff80000010519c <TSS64_END>:
ffff80000010519c:	67 00            	add    %dh,(%ecx,%edx,2)

ffff80000010519e <TSS64_BASE>:
ffff80000010519e:	34 51                	xor    $0x51,%al
ffff8000001051a0:	10 00                	adc    %al,(%rax)
ffff8000001051a2:	00                   	.byte 0
ffff8000001051a3:	80 ff ff             	cmp    $0xff,%bh

Disassembly of section .eh_frame:

ffff8000001051a8 <_bss-0x2e58>:
ffff8000001051a8:	14 00                	adc    $0x0,%al
ffff8000001051aa:	00 00                	add    %al,(%rax)
ffff8000001051ac:	00 00                	add    %al,(%rax)
ffff8000001051ae:	00 00                	add    %al,(%rax)
ffff8000001051b0:	01 7a 52             	add    %edi,0x52(%rdx)
ffff8000001051b3:	00 01                	add    %al,(%rcx)
ffff8000001051b5:	78 10                	js     ffff8000001051c7 <_edata+0x21>
ffff8000001051b7:	01 1b                	add    %ebx,(%rbx)
ffff8000001051b9:	0c 07                	or     $0x7,%al
ffff8000001051bb:	08 90 01 00 00 18    	or     %dl,0x18000001(%rax)
ffff8000001051c1:	00 00                	add    %al,(%rax)
ffff8000001051c3:	00 1c 00             	add    %bl,(%rax,%rax,1)
ffff8000001051c6:	00 00                	add    %al,(%rax)
ffff8000001051c8:	c0 ae ff ff 0b 00 00 	shrb   $0x0,0xbffff(%rsi)
ffff8000001051cf:	00 00                	add    %al,(%rax)
ffff8000001051d1:	45 0e                	rex.RB (bad)
ffff8000001051d3:	10 86 02 43 0d 06    	adc    %al,0x60d4302(%rsi)
ffff8000001051d9:	00 00                	add    %al,(%rax)
	...

Disassembly of section .comment:

0000000000000000 <.comment>:
   0:	47                   	rex.RXB
   1:	43                   	rex.XB
   2:	43 3a 20             	rex.XB cmp (%r8),%spl
   5:	28 55 62             	sub    %dl,0x62(%rbp)
   8:	75 6e                	jne    78 <_start-0xffff8000000fff88>
   a:	74 75                	je     81 <_start-0xffff8000000fff7f>
   c:	20 31                	and    %dh,(%rcx)
   e:	35 2e 32 2e 30       	xor    $0x302e322e,%eax
  13:	2d 31 36 75 62       	sub    $0x62753631,%eax
  18:	75 6e                	jne    88 <_start-0xffff8000000fff78>
  1a:	74 75                	je     91 <_start-0xffff8000000fff6f>
  1c:	31 29                	xor    %ebp,(%rcx)
  1e:	20 31                	and    %dh,(%rcx)
  20:	35 2e 32 2e 30       	xor    $0x302e322e,%eax
	...
