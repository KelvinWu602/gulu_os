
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
ffff80000010001a:	0f 01 15 77 40 00 00 	lgdt   0x4077(%rip)        # ffff800000104098 <GDT_END>
ffff800000100021:	0f 01 1d 7a 50 00 00 	lidt   0x507a(%rip)        # ffff8000001050a2 <IDT_END>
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
ffff800000100080:	00 40 10             	add    %al,0x10(%rax)
ffff800000100083:	00 00                	add    %al,(%rax)
ffff800000100085:	80 ff ff             	cmp    $0xff,%bh
	...

ffff800000101000 <__PML4E>:
ffff800000101000:	07                   	(bad)
ffff800000101001:	20 10                	and    %dl,(%rax)
	...
ffff8000001017ff:	00 07                	add    %al,(%rdi)
ffff800000101801:	20 10                	and    %dl,(%rax)
	...

ffff800000102000 <__PDPTE>:
ffff800000102000:	03 30                	add    (%rax),%esi
ffff800000102002:	10 00                	adc    %al,(%rax)
	...

ffff800000103000 <__PDE>:
ffff800000103000:	83 00 00             	addl   $0x0,(%rax)
ffff800000103003:	00 00                	add    %al,(%rax)
ffff800000103005:	00 00                	add    %al,(%rax)
ffff800000103007:	00 83 00 20 00 00    	add    %al,0x2000(%rbx)
ffff80000010300d:	00 00                	add    %al,(%rax)
ffff80000010300f:	00 83 00 40 00 00    	add    %al,0x4000(%rbx)
ffff800000103015:	00 00                	add    %al,(%rax)
ffff800000103017:	00 83 00 60 00 00    	add    %al,0x6000(%rbx)
ffff80000010301d:	00 00                	add    %al,(%rax)
ffff80000010301f:	00 83 00 80 00 00    	add    %al,0x8000(%rbx)
ffff800000103025:	00 00                	add    %al,(%rax)
ffff800000103027:	00 83 00 a0 00 00    	add    %al,0xa000(%rbx)
ffff80000010302d:	00 00                	add    %al,(%rax)
ffff80000010302f:	00 83 00 c0 00 00    	add    %al,0xc000(%rbx)
ffff800000103035:	00 00                	add    %al,(%rax)
ffff800000103037:	00 83 00 e0 00 00    	add    %al,0xe000(%rbx)
ffff80000010303d:	00 00                	add    %al,(%rax)
ffff80000010303f:	00 83 00 00 01 00    	add    %al,0x10000(%rbx)
ffff800000103045:	00 00                	add    %al,(%rax)
ffff800000103047:	00 83 00 20 01 00    	add    %al,0x12000(%rbx)
ffff80000010304d:	00 00                	add    %al,(%rax)
ffff80000010304f:	00 83 00 40 01 00    	add    %al,0x14000(%rbx)
ffff800000103055:	00 00                	add    %al,(%rax)
ffff800000103057:	00 83 00 60 01 00    	add    %al,0x16000(%rbx)
ffff80000010305d:	00 00                	add    %al,(%rax)
ffff80000010305f:	00 83 00 80 01 00    	add    %al,0x18000(%rbx)
	...

ffff800000104000 <Start_Kernel>:
ffff800000104000:	f3 0f 1e fa          	endbr64
ffff800000104004:	55                   	push   %rbp
ffff800000104005:	48 89 e5             	mov    %rsp,%rbp
ffff800000104008:	90                   	nop
ffff800000104009:	eb fd                	jmp    ffff800000104008 <Start_Kernel+0x8>

Disassembly of section .data:

ffff800000104010 <GDT_Table>:
	...
ffff80000010401c:	00 98 20 00 00 00    	add    %bl,0x20(%rax)
ffff800000104022:	00 00                	add    %al,(%rax)
ffff800000104024:	00 92 00 00 00 00    	add    %dl,0x0(%rdx)
ffff80000010402a:	00 00                	add    %al,(%rax)
ffff80000010402c:	00 f8                	add    %bh,%al
ffff80000010402e:	20 00                	and    %al,(%rax)
ffff800000104030:	00 00                	add    %al,(%rax)
ffff800000104032:	00 00                	add    %al,(%rax)
ffff800000104034:	00 f2                	add    %dh,%dl
ffff800000104036:	00 00                	add    %al,(%rax)
ffff800000104038:	ff                   	(bad)
ffff800000104039:	ff 00                	incl   (%rax)
ffff80000010403b:	00 00                	add    %al,(%rax)
ffff80000010403d:	9a                   	(bad)
ffff80000010403e:	cf                   	iret
ffff80000010403f:	00 ff                	add    %bh,%bh
ffff800000104041:	ff 00                	incl   (%rax)
ffff800000104043:	00 00                	add    %al,(%rax)
ffff800000104045:	92                   	xchg   %eax,%edx
ffff800000104046:	cf                   	iret
	...

ffff800000104098 <GDT_END>:
ffff800000104098:	87 00                	xchg   %eax,(%rax)

ffff80000010409a <GDT_BASE>:
ffff80000010409a:	10 40 10             	adc    %al,0x10(%rax)
ffff80000010409d:	00 00                	add    %al,(%rax)
ffff80000010409f:	80 ff ff             	cmp    $0xff,%bh

ffff8000001040a2 <IDT_Table>:
	...

ffff8000001050a2 <IDT_END>:
ffff8000001050a2:	ff 0f                	decl   (%rdi)

ffff8000001050a4 <IDT_BASE>:
ffff8000001050a4:	a2 40 10 00 00 80 ff 	movabs %al,0xffff8000001040
ffff8000001050ab:	ff  

ffff8000001050ac <TSS64_Table>:
	...

ffff800000105114 <TSS64_END>:
ffff800000105114:	67 00      	add    %ch,-0x7ffffff0(%eax,%edx,2)
ffff80000010511b:	 

ffff800000105116 <TSS64_BASE>:
ffff800000105116:	ac                   	lods   (%rsi),%al
ffff800000105117:	50                   	push   %rax
ffff800000105118:	10 00                	adc    %al,(%rax)
ffff80000010511a:	00                   	.byte 0
ffff80000010511b:	80 ff ff             	cmp    $0xff,%bh

Disassembly of section .eh_frame:

ffff800000105120 <_bss-0x2ee0>:
ffff800000105120:	14 00                	adc    $0x0,%al
ffff800000105122:	00 00                	add    %al,(%rax)
ffff800000105124:	00 00                	add    %al,(%rax)
ffff800000105126:	00 00                	add    %al,(%rax)
ffff800000105128:	01 7a 52             	add    %edi,0x52(%rdx)
ffff80000010512b:	00 01                	add    %al,(%rcx)
ffff80000010512d:	78 10                	js     ffff80000010513f <_edata+0x21>
ffff80000010512f:	01 1b                	add    %ebx,(%rbx)
ffff800000105131:	0c 07                	or     $0x7,%al
ffff800000105133:	08 90 01 00 00 18    	or     %dl,0x18000001(%rax)
ffff800000105139:	00 00                	add    %al,(%rax)
ffff80000010513b:	00 1c 00             	add    %bl,(%rax,%rax,1)
ffff80000010513e:	00 00                	add    %al,(%rax)
ffff800000105140:	c0 ee ff             	shr    $0xff,%dh
ffff800000105143:	ff 0b                	decl   (%rbx)
ffff800000105145:	00 00                	add    %al,(%rax)
ffff800000105147:	00 00                	add    %al,(%rax)
ffff800000105149:	45 0e                	rex.RB (bad)
ffff80000010514b:	10 86 02 43 0d 06    	adc    %al,0x60d4302(%rsi)
ffff800000105151:	00 00                	add    %al,(%rax)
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
