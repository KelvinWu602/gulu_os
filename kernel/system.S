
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
ffff80000010001a:	0f 01 15 9f 41 00 00 	lgdt   0x419f(%rip)        # ffff8000001041c0 <GDT_END>
ffff800000100021:	0f 01 1d a2 51 00 00 	lidt   0x51a2(%rip)        # ffff8000001051ca <IDT_END>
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
ffff800000104008:	48 b8 00 00 00 03 00 	movabs $0xffff800003000000,%rax
ffff80000010400f:	80 ff ff 
ffff800000104012:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffff800000104016:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
ffff80000010401d:	eb 4d                	jmp    ffff80000010406c <Start_Kernel+0x6c>
ffff80000010401f:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffff800000104022:	48 63 d0             	movslq %eax,%rdx
ffff800000104025:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffff800000104029:	48 01 d0             	add    %rdx,%rax
ffff80000010402c:	c6 00 00             	movb   $0x0,(%rax)
ffff80000010402f:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffff800000104032:	48 98                	cltq
ffff800000104034:	48 8d 50 01          	lea    0x1(%rax),%rdx
ffff800000104038:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffff80000010403c:	48 01 d0             	add    %rdx,%rax
ffff80000010403f:	c6 00 00             	movb   $0x0,(%rax)
ffff800000104042:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffff800000104045:	48 98                	cltq
ffff800000104047:	48 8d 50 02          	lea    0x2(%rax),%rdx
ffff80000010404b:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffff80000010404f:	48 01 d0             	add    %rdx,%rax
ffff800000104052:	c6 00 ff             	movb   $0xff,(%rax)
ffff800000104055:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffff800000104058:	48 98                	cltq
ffff80000010405a:	48 8d 50 03          	lea    0x3(%rax),%rdx
ffff80000010405e:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffff800000104062:	48 01 d0             	add    %rdx,%rax
ffff800000104065:	c6 00 00             	movb   $0x0,(%rax)
ffff800000104068:	83 45 fc 04          	addl   $0x4,-0x4(%rbp)
ffff80000010406c:	81 7d fc ff 63 00 00 	cmpl   $0x63ff,-0x4(%rbp)
ffff800000104073:	7e aa                	jle    ffff80000010401f <Start_Kernel+0x1f>
ffff800000104075:	c7 45 fc 00 64 00 00 	movl   $0x6400,-0x4(%rbp)
ffff80000010407c:	eb 4d                	jmp    ffff8000001040cb <Start_Kernel+0xcb>
ffff80000010407e:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffff800000104081:	48 63 d0             	movslq %eax,%rdx
ffff800000104084:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffff800000104088:	48 01 d0             	add    %rdx,%rax
ffff80000010408b:	c6 00 00             	movb   $0x0,(%rax)
ffff80000010408e:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffff800000104091:	48 98                	cltq
ffff800000104093:	48 8d 50 01          	lea    0x1(%rax),%rdx
ffff800000104097:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffff80000010409b:	48 01 d0             	add    %rdx,%rax
ffff80000010409e:	c6 00 ff             	movb   $0xff,(%rax)
ffff8000001040a1:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffff8000001040a4:	48 98                	cltq
ffff8000001040a6:	48 8d 50 02          	lea    0x2(%rax),%rdx
ffff8000001040aa:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffff8000001040ae:	48 01 d0             	add    %rdx,%rax
ffff8000001040b1:	c6 00 00             	movb   $0x0,(%rax)
ffff8000001040b4:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffff8000001040b7:	48 98                	cltq
ffff8000001040b9:	48 8d 50 03          	lea    0x3(%rax),%rdx
ffff8000001040bd:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffff8000001040c1:	48 01 d0             	add    %rdx,%rax
ffff8000001040c4:	c6 00 00             	movb   $0x0,(%rax)
ffff8000001040c7:	83 45 fc 04          	addl   $0x4,-0x4(%rbp)
ffff8000001040cb:	81 7d fc ff c7 00 00 	cmpl   $0xc7ff,-0x4(%rbp)
ffff8000001040d2:	7e aa                	jle    ffff80000010407e <Start_Kernel+0x7e>
ffff8000001040d4:	c7 45 fc 00 c8 00 00 	movl   $0xc800,-0x4(%rbp)
ffff8000001040db:	eb 4d                	jmp    ffff80000010412a <Start_Kernel+0x12a>
ffff8000001040dd:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffff8000001040e0:	48 63 d0             	movslq %eax,%rdx
ffff8000001040e3:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffff8000001040e7:	48 01 d0             	add    %rdx,%rax
ffff8000001040ea:	c6 00 ff             	movb   $0xff,(%rax)
ffff8000001040ed:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffff8000001040f0:	48 98                	cltq
ffff8000001040f2:	48 8d 50 01          	lea    0x1(%rax),%rdx
ffff8000001040f6:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffff8000001040fa:	48 01 d0             	add    %rdx,%rax
ffff8000001040fd:	c6 00 00             	movb   $0x0,(%rax)
ffff800000104100:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffff800000104103:	48 98                	cltq
ffff800000104105:	48 8d 50 02          	lea    0x2(%rax),%rdx
ffff800000104109:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffff80000010410d:	48 01 d0             	add    %rdx,%rax
ffff800000104110:	c6 00 00             	movb   $0x0,(%rax)
ffff800000104113:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffff800000104116:	48 98                	cltq
ffff800000104118:	48 8d 50 03          	lea    0x3(%rax),%rdx
ffff80000010411c:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffff800000104120:	48 01 d0             	add    %rdx,%rax
ffff800000104123:	c6 00 00             	movb   $0x0,(%rax)
ffff800000104126:	83 45 fc 04          	addl   $0x4,-0x4(%rbp)
ffff80000010412a:	81 7d fc ff 2b 01 00 	cmpl   $0x12bff,-0x4(%rbp)
ffff800000104131:	7e aa                	jle    ffff8000001040dd <Start_Kernel+0xdd>
ffff800000104133:	90                   	nop
ffff800000104134:	eb fd                	jmp    ffff800000104133 <Start_Kernel+0x133>

Disassembly of section .data:

ffff800000104138 <GDT_Table>:
	...
ffff800000104144:	00 98 20 00 00 00    	add    %bl,0x20(%rax)
ffff80000010414a:	00 00                	add    %al,(%rax)
ffff80000010414c:	00 92 00 00 00 00    	add    %dl,0x0(%rdx)
ffff800000104152:	00 00                	add    %al,(%rax)
ffff800000104154:	00 f8                	add    %bh,%al
ffff800000104156:	20 00                	and    %al,(%rax)
ffff800000104158:	00 00                	add    %al,(%rax)
ffff80000010415a:	00 00                	add    %al,(%rax)
ffff80000010415c:	00 f2                	add    %dh,%dl
ffff80000010415e:	00 00                	add    %al,(%rax)
ffff800000104160:	ff                   	(bad)
ffff800000104161:	ff 00                	incl   (%rax)
ffff800000104163:	00 00                	add    %al,(%rax)
ffff800000104165:	9a                   	(bad)
ffff800000104166:	cf                   	iret
ffff800000104167:	00 ff                	add    %bh,%bh
ffff800000104169:	ff 00                	incl   (%rax)
ffff80000010416b:	00 00                	add    %al,(%rax)
ffff80000010416d:	92                   	xchg   %eax,%edx
ffff80000010416e:	cf                   	iret
	...

ffff8000001041c0 <GDT_END>:
ffff8000001041c0:	87 00                	xchg   %eax,(%rax)

ffff8000001041c2 <GDT_BASE>:
ffff8000001041c2:	38 41 10             	cmp    %al,0x10(%rcx)
ffff8000001041c5:	00 00                	add    %al,(%rax)
ffff8000001041c7:	80 ff ff             	cmp    $0xff,%bh

ffff8000001041ca <IDT_Table>:
	...

ffff8000001051ca <IDT_END>:
ffff8000001051ca:	ff 0f                	decl   (%rdi)

ffff8000001051cc <IDT_BASE>:
ffff8000001051cc:	ca 41 10             	lret   $0x1041
ffff8000001051cf:	00 00                	add    %al,(%rax)
ffff8000001051d1:	80 ff ff             	cmp    $0xff,%bh

ffff8000001051d4 <TSS64_Table>:
	...

ffff80000010523c <TSS64_END>:
ffff80000010523c:	67 00              	addr32 add %dl,%ah

ffff80000010523e <TSS64_BASE>:
ffff80000010523e:	d4                   	(bad)
ffff80000010523f:	51                   	push   %rcx
ffff800000105240:	10 00                	adc    %al,(%rax)
ffff800000105242:	00                   	.byte 0
ffff800000105243:	80 ff ff             	cmp    $0xff,%bh

Disassembly of section .eh_frame:

ffff800000105248 <_bss-0x2db8>:
ffff800000105248:	14 00                	adc    $0x0,%al
ffff80000010524a:	00 00                	add    %al,(%rax)
ffff80000010524c:	00 00                	add    %al,(%rax)
ffff80000010524e:	00 00                	add    %al,(%rax)
ffff800000105250:	01 7a 52             	add    %edi,0x52(%rdx)
ffff800000105253:	00 01                	add    %al,(%rcx)
ffff800000105255:	78 10                	js     ffff800000105267 <_edata+0x21>
ffff800000105257:	01 1b                	add    %ebx,(%rbx)
ffff800000105259:	0c 07                	or     $0x7,%al
ffff80000010525b:	08 90 01 00 00 18    	or     %dl,0x18000001(%rax)
ffff800000105261:	00 00                	add    %al,(%rax)
ffff800000105263:	00 1c 00             	add    %bl,(%rax,%rax,1)
ffff800000105266:	00 00                	add    %al,(%rax)
ffff800000105268:	98                   	cwtl
ffff800000105269:	ed                   	in     (%dx),%eax
ffff80000010526a:	ff                   	(bad)
ffff80000010526b:	ff 36                	push   (%rsi)
ffff80000010526d:	01 00                	add    %eax,(%rax)
ffff80000010526f:	00 00                	add    %al,(%rax)
ffff800000105271:	45 0e                	rex.RB (bad)
ffff800000105273:	10 86 02 43 0d 06    	adc    %al,0x60d4302(%rsi)
ffff800000105279:	00 00                	add    %al,(%rax)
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
