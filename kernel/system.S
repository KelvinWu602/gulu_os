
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
ffff80000010001a:	0f 01 15 07 46 00 00 	lgdt   0x4607(%rip)        # ffff800000104628 <GDT_END>
ffff800000100021:	0f 01 1d 0a 56 00 00 	lidt   0x560a(%rip)        # ffff800000105632 <IDT_END>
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
ffff800000104000:	55                   	push   %rbp
ffff800000104001:	48 89 e5             	mov    %rsp,%rbp
ffff800000104004:	48 83 ec 10          	sub    $0x10,%rsp
ffff800000104008:	48 b8 00 80 10 00 00 	movabs $0xffff800000108000,%rax
ffff80000010400f:	80 ff ff 
ffff800000104012:	48 b9 00 00 00 03 00 	movabs $0xffff800003000000,%rcx
ffff800000104019:	80 ff ff 
ffff80000010401c:	48 89 48 08          	mov    %rcx,0x8(%rax)
ffff800000104020:	48 b8 00 80 10 00 00 	movabs $0xffff800000108000,%rax
ffff800000104027:	80 ff ff 
ffff80000010402a:	c7 00 00 00 00 00    	movl   $0x0,(%rax)
ffff800000104030:	48 b8 00 80 10 00 00 	movabs $0xffff800000108000,%rax
ffff800000104037:	80 ff ff 
ffff80000010403a:	c7 40 04 05 00 00 00 	movl   $0x5,0x4(%rax)
ffff800000104041:	48 b8 00 80 10 00 00 	movabs $0xffff800000108000,%rax
ffff800000104048:	80 ff ff 
ffff80000010404b:	c7 40 10 00 05 00 00 	movl   $0x500,0x10(%rax)
ffff800000104052:	48 b8 00 80 10 00 00 	movabs $0xffff800000108000,%rax
ffff800000104059:	80 ff ff 
ffff80000010405c:	c7 40 14 20 03 00 00 	movl   $0x320,0x14(%rax)
ffff800000104063:	48 89 4d f0          	mov    %rcx,-0x10(%rbp)
ffff800000104067:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
ffff80000010406e:	eb 4d                	jmp    ffff8000001040bd <Start_Kernel+0xbd>
ffff800000104070:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffff800000104073:	48 63 d0             	movslq %eax,%rdx
ffff800000104076:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffff80000010407a:	48 01 d0             	add    %rdx,%rax
ffff80000010407d:	c6 00 00             	movb   $0x0,(%rax)
ffff800000104080:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffff800000104083:	48 98                	cltq
ffff800000104085:	48 8d 50 01          	lea    0x1(%rax),%rdx
ffff800000104089:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffff80000010408d:	48 01 d0             	add    %rdx,%rax
ffff800000104090:	c6 00 00             	movb   $0x0,(%rax)
ffff800000104093:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffff800000104096:	48 98                	cltq
ffff800000104098:	48 8d 50 02          	lea    0x2(%rax),%rdx
ffff80000010409c:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffff8000001040a0:	48 01 d0             	add    %rdx,%rax
ffff8000001040a3:	c6 00 ff             	movb   $0xff,(%rax)
ffff8000001040a6:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffff8000001040a9:	48 98                	cltq
ffff8000001040ab:	48 8d 50 03          	lea    0x3(%rax),%rdx
ffff8000001040af:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffff8000001040b3:	48 01 d0             	add    %rdx,%rax
ffff8000001040b6:	c6 00 00             	movb   $0x0,(%rax)
ffff8000001040b9:	83 45 fc 04          	addl   $0x4,-0x4(%rbp)
ffff8000001040bd:	81 7d fc ff 63 00 00 	cmpl   $0x63ff,-0x4(%rbp)
ffff8000001040c4:	7e aa                	jle    ffff800000104070 <Start_Kernel+0x70>
ffff8000001040c6:	c7 45 fc 00 64 00 00 	movl   $0x6400,-0x4(%rbp)
ffff8000001040cd:	eb 4d                	jmp    ffff80000010411c <Start_Kernel+0x11c>
ffff8000001040cf:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffff8000001040d2:	48 63 d0             	movslq %eax,%rdx
ffff8000001040d5:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffff8000001040d9:	48 01 d0             	add    %rdx,%rax
ffff8000001040dc:	c6 00 00             	movb   $0x0,(%rax)
ffff8000001040df:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffff8000001040e2:	48 98                	cltq
ffff8000001040e4:	48 8d 50 01          	lea    0x1(%rax),%rdx
ffff8000001040e8:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffff8000001040ec:	48 01 d0             	add    %rdx,%rax
ffff8000001040ef:	c6 00 ff             	movb   $0xff,(%rax)
ffff8000001040f2:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffff8000001040f5:	48 98                	cltq
ffff8000001040f7:	48 8d 50 02          	lea    0x2(%rax),%rdx
ffff8000001040fb:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffff8000001040ff:	48 01 d0             	add    %rdx,%rax
ffff800000104102:	c6 00 00             	movb   $0x0,(%rax)
ffff800000104105:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffff800000104108:	48 98                	cltq
ffff80000010410a:	48 8d 50 03          	lea    0x3(%rax),%rdx
ffff80000010410e:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffff800000104112:	48 01 d0             	add    %rdx,%rax
ffff800000104115:	c6 00 00             	movb   $0x0,(%rax)
ffff800000104118:	83 45 fc 04          	addl   $0x4,-0x4(%rbp)
ffff80000010411c:	81 7d fc ff c7 00 00 	cmpl   $0xc7ff,-0x4(%rbp)
ffff800000104123:	7e aa                	jle    ffff8000001040cf <Start_Kernel+0xcf>
ffff800000104125:	c7 45 fc 00 c8 00 00 	movl   $0xc800,-0x4(%rbp)
ffff80000010412c:	eb 4d                	jmp    ffff80000010417b <Start_Kernel+0x17b>
ffff80000010412e:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffff800000104131:	48 63 d0             	movslq %eax,%rdx
ffff800000104134:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffff800000104138:	48 01 d0             	add    %rdx,%rax
ffff80000010413b:	c6 00 ff             	movb   $0xff,(%rax)
ffff80000010413e:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffff800000104141:	48 98                	cltq
ffff800000104143:	48 8d 50 01          	lea    0x1(%rax),%rdx
ffff800000104147:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffff80000010414b:	48 01 d0             	add    %rdx,%rax
ffff80000010414e:	c6 00 00             	movb   $0x0,(%rax)
ffff800000104151:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffff800000104154:	48 98                	cltq
ffff800000104156:	48 8d 50 02          	lea    0x2(%rax),%rdx
ffff80000010415a:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffff80000010415e:	48 01 d0             	add    %rdx,%rax
ffff800000104161:	c6 00 00             	movb   $0x0,(%rax)
ffff800000104164:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffff800000104167:	48 98                	cltq
ffff800000104169:	48 8d 50 03          	lea    0x3(%rax),%rdx
ffff80000010416d:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffff800000104171:	48 01 d0             	add    %rdx,%rax
ffff800000104174:	c6 00 00             	movb   $0x0,(%rax)
ffff800000104177:	83 45 fc 04          	addl   $0x4,-0x4(%rbp)
ffff80000010417b:	81 7d fc ff 2b 01 00 	cmpl   $0x12bff,-0x4(%rbp)
ffff800000104182:	7e aa                	jle    ffff80000010412e <Start_Kernel+0x12e>
ffff800000104184:	ba 00 ff ff ff       	mov    $0xffffff00,%edx
ffff800000104189:	be 00 00 00 ff       	mov    $0xff000000,%esi
ffff80000010418e:	bf 48 00 00 00       	mov    $0x48,%edi
ffff800000104193:	48 b8 0a 44 10 00 00 	movabs $0xffff80000010440a,%rax
ffff80000010419a:	80 ff ff 
ffff80000010419d:	ff d0                	call   *%rax
ffff80000010419f:	48 b8 00 80 10 00 00 	movabs $0xffff800000108000,%rax
ffff8000001041a6:	80 ff ff 
ffff8000001041a9:	8b 00                	mov    (%rax),%eax
ffff8000001041ab:	8d 50 01             	lea    0x1(%rax),%edx
ffff8000001041ae:	48 b8 00 80 10 00 00 	movabs $0xffff800000108000,%rax
ffff8000001041b5:	80 ff ff 
ffff8000001041b8:	89 10                	mov    %edx,(%rax)
ffff8000001041ba:	ba 00 ff ff ff       	mov    $0xffffff00,%edx
ffff8000001041bf:	be 00 00 00 ff       	mov    $0xff000000,%esi
ffff8000001041c4:	bf 45 00 00 00       	mov    $0x45,%edi
ffff8000001041c9:	48 b8 0a 44 10 00 00 	movabs $0xffff80000010440a,%rax
ffff8000001041d0:	80 ff ff 
ffff8000001041d3:	ff d0                	call   *%rax
ffff8000001041d5:	48 b8 00 80 10 00 00 	movabs $0xffff800000108000,%rax
ffff8000001041dc:	80 ff ff 
ffff8000001041df:	8b 00                	mov    (%rax),%eax
ffff8000001041e1:	8d 50 01             	lea    0x1(%rax),%edx
ffff8000001041e4:	48 b8 00 80 10 00 00 	movabs $0xffff800000108000,%rax
ffff8000001041eb:	80 ff ff 
ffff8000001041ee:	89 10                	mov    %edx,(%rax)
ffff8000001041f0:	ba 00 ff ff ff       	mov    $0xffffff00,%edx
ffff8000001041f5:	be 00 00 00 ff       	mov    $0xff000000,%esi
ffff8000001041fa:	bf 4c 00 00 00       	mov    $0x4c,%edi
ffff8000001041ff:	48 b8 0a 44 10 00 00 	movabs $0xffff80000010440a,%rax
ffff800000104206:	80 ff ff 
ffff800000104209:	ff d0                	call   *%rax
ffff80000010420b:	48 b8 00 80 10 00 00 	movabs $0xffff800000108000,%rax
ffff800000104212:	80 ff ff 
ffff800000104215:	8b 00                	mov    (%rax),%eax
ffff800000104217:	8d 50 01             	lea    0x1(%rax),%edx
ffff80000010421a:	48 b8 00 80 10 00 00 	movabs $0xffff800000108000,%rax
ffff800000104221:	80 ff ff 
ffff800000104224:	89 10                	mov    %edx,(%rax)
ffff800000104226:	ba 00 ff ff ff       	mov    $0xffffff00,%edx
ffff80000010422b:	be 00 00 00 ff       	mov    $0xff000000,%esi
ffff800000104230:	bf 4c 00 00 00       	mov    $0x4c,%edi
ffff800000104235:	48 b8 0a 44 10 00 00 	movabs $0xffff80000010440a,%rax
ffff80000010423c:	80 ff ff 
ffff80000010423f:	ff d0                	call   *%rax
ffff800000104241:	48 b8 00 80 10 00 00 	movabs $0xffff800000108000,%rax
ffff800000104248:	80 ff ff 
ffff80000010424b:	8b 00                	mov    (%rax),%eax
ffff80000010424d:	8d 50 01             	lea    0x1(%rax),%edx
ffff800000104250:	48 b8 00 80 10 00 00 	movabs $0xffff800000108000,%rax
ffff800000104257:	80 ff ff 
ffff80000010425a:	89 10                	mov    %edx,(%rax)
ffff80000010425c:	ba 00 ff ff ff       	mov    $0xffffff00,%edx
ffff800000104261:	be 00 00 00 ff       	mov    $0xff000000,%esi
ffff800000104266:	bf 4f 00 00 00       	mov    $0x4f,%edi
ffff80000010426b:	48 b8 0a 44 10 00 00 	movabs $0xffff80000010440a,%rax
ffff800000104272:	80 ff ff 
ffff800000104275:	ff d0                	call   *%rax
ffff800000104277:	48 b8 00 80 10 00 00 	movabs $0xffff800000108000,%rax
ffff80000010427e:	80 ff ff 
ffff800000104281:	c7 00 00 00 00 00    	movl   $0x0,(%rax)
ffff800000104287:	48 b8 00 80 10 00 00 	movabs $0xffff800000108000,%rax
ffff80000010428e:	80 ff ff 
ffff800000104291:	8b 40 04             	mov    0x4(%rax),%eax
ffff800000104294:	8d 50 01             	lea    0x1(%rax),%edx
ffff800000104297:	48 b8 00 80 10 00 00 	movabs $0xffff800000108000,%rax
ffff80000010429e:	80 ff ff 
ffff8000001042a1:	89 50 04             	mov    %edx,0x4(%rax)
ffff8000001042a4:	ba 00 ff ff ff       	mov    $0xffffff00,%edx
ffff8000001042a9:	be 00 00 00 ff       	mov    $0xff000000,%esi
ffff8000001042ae:	bf 57 00 00 00       	mov    $0x57,%edi
ffff8000001042b3:	48 b8 0a 44 10 00 00 	movabs $0xffff80000010440a,%rax
ffff8000001042ba:	80 ff ff 
ffff8000001042bd:	ff d0                	call   *%rax
ffff8000001042bf:	48 b8 00 80 10 00 00 	movabs $0xffff800000108000,%rax
ffff8000001042c6:	80 ff ff 
ffff8000001042c9:	8b 00                	mov    (%rax),%eax
ffff8000001042cb:	8d 50 01             	lea    0x1(%rax),%edx
ffff8000001042ce:	48 b8 00 80 10 00 00 	movabs $0xffff800000108000,%rax
ffff8000001042d5:	80 ff ff 
ffff8000001042d8:	89 10                	mov    %edx,(%rax)
ffff8000001042da:	ba 00 ff ff ff       	mov    $0xffffff00,%edx
ffff8000001042df:	be 00 00 00 ff       	mov    $0xff000000,%esi
ffff8000001042e4:	bf 4f 00 00 00       	mov    $0x4f,%edi
ffff8000001042e9:	48 b8 0a 44 10 00 00 	movabs $0xffff80000010440a,%rax
ffff8000001042f0:	80 ff ff 
ffff8000001042f3:	ff d0                	call   *%rax
ffff8000001042f5:	48 b8 00 80 10 00 00 	movabs $0xffff800000108000,%rax
ffff8000001042fc:	80 ff ff 
ffff8000001042ff:	8b 00                	mov    (%rax),%eax
ffff800000104301:	8d 50 01             	lea    0x1(%rax),%edx
ffff800000104304:	48 b8 00 80 10 00 00 	movabs $0xffff800000108000,%rax
ffff80000010430b:	80 ff ff 
ffff80000010430e:	89 10                	mov    %edx,(%rax)
ffff800000104310:	ba 00 ff ff ff       	mov    $0xffffff00,%edx
ffff800000104315:	be 00 00 00 ff       	mov    $0xff000000,%esi
ffff80000010431a:	bf 52 00 00 00       	mov    $0x52,%edi
ffff80000010431f:	48 b8 0a 44 10 00 00 	movabs $0xffff80000010440a,%rax
ffff800000104326:	80 ff ff 
ffff800000104329:	ff d0                	call   *%rax
ffff80000010432b:	48 b8 00 80 10 00 00 	movabs $0xffff800000108000,%rax
ffff800000104332:	80 ff ff 
ffff800000104335:	8b 00                	mov    (%rax),%eax
ffff800000104337:	8d 50 01             	lea    0x1(%rax),%edx
ffff80000010433a:	48 b8 00 80 10 00 00 	movabs $0xffff800000108000,%rax
ffff800000104341:	80 ff ff 
ffff800000104344:	89 10                	mov    %edx,(%rax)
ffff800000104346:	ba 00 ff ff ff       	mov    $0xffffff00,%edx
ffff80000010434b:	be 00 00 00 ff       	mov    $0xff000000,%esi
ffff800000104350:	bf 4c 00 00 00       	mov    $0x4c,%edi
ffff800000104355:	48 b8 0a 44 10 00 00 	movabs $0xffff80000010440a,%rax
ffff80000010435c:	80 ff ff 
ffff80000010435f:	ff d0                	call   *%rax
ffff800000104361:	48 b8 00 80 10 00 00 	movabs $0xffff800000108000,%rax
ffff800000104368:	80 ff ff 
ffff80000010436b:	8b 00                	mov    (%rax),%eax
ffff80000010436d:	8d 50 01             	lea    0x1(%rax),%edx
ffff800000104370:	48 b8 00 80 10 00 00 	movabs $0xffff800000108000,%rax
ffff800000104377:	80 ff ff 
ffff80000010437a:	89 10                	mov    %edx,(%rax)
ffff80000010437c:	ba 00 ff ff ff       	mov    $0xffffff00,%edx
ffff800000104381:	be 00 00 00 ff       	mov    $0xff000000,%esi
ffff800000104386:	bf 44 00 00 00       	mov    $0x44,%edi
ffff80000010438b:	48 b8 0a 44 10 00 00 	movabs $0xffff80000010440a,%rax
ffff800000104392:	80 ff ff 
ffff800000104395:	ff d0                	call   *%rax
ffff800000104397:	48 b8 00 80 10 00 00 	movabs $0xffff800000108000,%rax
ffff80000010439e:	80 ff ff 
ffff8000001043a1:	8b 00                	mov    (%rax),%eax
ffff8000001043a3:	8d 50 01             	lea    0x1(%rax),%edx
ffff8000001043a6:	48 b8 00 80 10 00 00 	movabs $0xffff800000108000,%rax
ffff8000001043ad:	80 ff ff 
ffff8000001043b0:	89 10                	mov    %edx,(%rax)
ffff8000001043b2:	eb fe                	jmp    ffff8000001043b2 <Start_Kernel+0x3b2>

ffff8000001043b4 <get_color>:
ffff8000001043b4:	55                   	push   %rbp
ffff8000001043b5:	48 89 e5             	mov    %rsp,%rbp
ffff8000001043b8:	40 88 7d ef          	mov    %dil,-0x11(%rbp)
ffff8000001043bc:	89 75 e8             	mov    %esi,-0x18(%rbp)
ffff8000001043bf:	89 55 e4             	mov    %edx,-0x1c(%rbp)
ffff8000001043c2:	0f be 45 ef          	movsbl -0x11(%rbp),%eax
ffff8000001043c6:	48 b9 e0 56 10 00 00 	movabs $0xffff8000001056e0,%rcx
ffff8000001043cd:	80 ff ff 
ffff8000001043d0:	8b 55 e8             	mov    -0x18(%rbp),%edx
ffff8000001043d3:	48 63 d2             	movslq %edx,%rdx
ffff8000001043d6:	48 98                	cltq
ffff8000001043d8:	48 c1 e0 04          	shl    $0x4,%rax
ffff8000001043dc:	48 01 c8             	add    %rcx,%rax
ffff8000001043df:	48 01 d0             	add    %rdx,%rax
ffff8000001043e2:	0f b6 00             	movzbl (%rax),%eax
ffff8000001043e5:	88 45 ff             	mov    %al,-0x1(%rbp)
ffff8000001043e8:	b8 07 00 00 00       	mov    $0x7,%eax
ffff8000001043ed:	2b 45 e4             	sub    -0x1c(%rbp),%eax
ffff8000001043f0:	ba 01 00 00 00       	mov    $0x1,%edx
ffff8000001043f5:	89 c1                	mov    %eax,%ecx
ffff8000001043f7:	d3 e2                	shl    %cl,%edx
ffff8000001043f9:	89 d0                	mov    %edx,%eax
ffff8000001043fb:	22 45 ff             	and    -0x1(%rbp),%al
ffff8000001043fe:	88 45 fe             	mov    %al,-0x2(%rbp)
ffff800000104401:	80 7d fe 00          	cmpb   $0x0,-0x2(%rbp)
ffff800000104405:	0f 95 c0             	setne  %al
ffff800000104408:	5d                   	pop    %rbp
ffff800000104409:	c3                   	ret

ffff80000010440a <_print_char>:
ffff80000010440a:	55                   	push   %rbp
ffff80000010440b:	48 89 e5             	mov    %rsp,%rbp
ffff80000010440e:	48 83 ec 40          	sub    $0x40,%rsp
ffff800000104412:	40 88 7d cf          	mov    %dil,-0x31(%rbp)
ffff800000104416:	89 75 c8             	mov    %esi,-0x38(%rbp)
ffff800000104419:	89 55 c4             	mov    %edx,-0x3c(%rbp)
ffff80000010441c:	48 b8 00 80 10 00 00 	movabs $0xffff800000108000,%rax
ffff800000104423:	80 ff ff 
ffff800000104426:	8b 50 10             	mov    0x10(%rax),%edx
ffff800000104429:	48 b8 c1 56 10 00 00 	movabs $0xffff8000001056c1,%rax
ffff800000104430:	80 ff ff 
ffff800000104433:	0f b6 00             	movzbl (%rax),%eax
ffff800000104436:	0f b6 c0             	movzbl %al,%eax
ffff800000104439:	0f af c2             	imul   %edx,%eax
ffff80000010443c:	89 45 f0             	mov    %eax,-0x10(%rbp)
ffff80000010443f:	48 b8 00 80 10 00 00 	movabs $0xffff800000108000,%rax
ffff800000104446:	80 ff ff 
ffff800000104449:	48 8b 48 08          	mov    0x8(%rax),%rcx
ffff80000010444d:	48 b8 00 80 10 00 00 	movabs $0xffff800000108000,%rax
ffff800000104454:	80 ff ff 
ffff800000104457:	8b 10                	mov    (%rax),%edx
ffff800000104459:	48 b8 c0 56 10 00 00 	movabs $0xffff8000001056c0,%rax
ffff800000104460:	80 ff ff 
ffff800000104463:	0f b6 00             	movzbl (%rax),%eax
ffff800000104466:	0f b6 c0             	movzbl %al,%eax
ffff800000104469:	0f af c2             	imul   %edx,%eax
ffff80000010446c:	48 63 d0             	movslq %eax,%rdx
ffff80000010446f:	48 b8 00 80 10 00 00 	movabs $0xffff800000108000,%rax
ffff800000104476:	80 ff ff 
ffff800000104479:	8b 40 04             	mov    0x4(%rax),%eax
ffff80000010447c:	0f af 45 f0          	imul   -0x10(%rbp),%eax
ffff800000104480:	48 98                	cltq
ffff800000104482:	48 01 d0             	add    %rdx,%rax
ffff800000104485:	48 c1 e0 02          	shl    $0x2,%rax
ffff800000104489:	48 01 c8             	add    %rcx,%rax
ffff80000010448c:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffff800000104490:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
ffff800000104497:	e9 ca 00 00 00       	jmp    ffff800000104566 <_print_char+0x15c>
ffff80000010449c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%rbp)
ffff8000001044a3:	e9 a1 00 00 00       	jmp    ffff800000104549 <_print_char+0x13f>
ffff8000001044a8:	8b 45 f8             	mov    -0x8(%rbp),%eax
ffff8000001044ab:	c1 e0 02             	shl    $0x2,%eax
ffff8000001044ae:	48 63 d0             	movslq %eax,%rdx
ffff8000001044b1:	48 b8 00 80 10 00 00 	movabs $0xffff800000108000,%rax
ffff8000001044b8:	80 ff ff 
ffff8000001044bb:	8b 40 10             	mov    0x10(%rax),%eax
ffff8000001044be:	0f af 45 fc          	imul   -0x4(%rbp),%eax
ffff8000001044c2:	c1 e0 02             	shl    $0x2,%eax
ffff8000001044c5:	48 98                	cltq
ffff8000001044c7:	48 01 c2             	add    %rax,%rdx
ffff8000001044ca:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffff8000001044ce:	48 01 d0             	add    %rdx,%rax
ffff8000001044d1:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffff8000001044d5:	8b 55 f8             	mov    -0x8(%rbp),%edx
ffff8000001044d8:	8b 4d fc             	mov    -0x4(%rbp),%ecx
ffff8000001044db:	0f be 45 cf          	movsbl -0x31(%rbp),%eax
ffff8000001044df:	89 ce                	mov    %ecx,%esi
ffff8000001044e1:	89 c7                	mov    %eax,%edi
ffff8000001044e3:	48 b8 b4 43 10 00 00 	movabs $0xffff8000001043b4,%rax
ffff8000001044ea:	80 ff ff 
ffff8000001044ed:	ff d0                	call   *%rax
ffff8000001044ef:	88 45 df             	mov    %al,-0x21(%rbp)
ffff8000001044f2:	80 7d df 00          	cmpb   $0x0,-0x21(%rbp)
ffff8000001044f6:	74 08                	je     ffff800000104500 <_print_char+0xf6>
ffff8000001044f8:	8b 45 c8             	mov    -0x38(%rbp),%eax
ffff8000001044fb:	89 45 f4             	mov    %eax,-0xc(%rbp)
ffff8000001044fe:	eb 06                	jmp    ffff800000104506 <_print_char+0xfc>
ffff800000104500:	8b 45 c4             	mov    -0x3c(%rbp),%eax
ffff800000104503:	89 45 f4             	mov    %eax,-0xc(%rbp)
ffff800000104506:	8b 45 f4             	mov    -0xc(%rbp),%eax
ffff800000104509:	c1 f8 08             	sar    $0x8,%eax
ffff80000010450c:	89 c2                	mov    %eax,%edx
ffff80000010450e:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffff800000104512:	88 10                	mov    %dl,(%rax)
ffff800000104514:	8b 45 f4             	mov    -0xc(%rbp),%eax
ffff800000104517:	c1 f8 10             	sar    $0x10,%eax
ffff80000010451a:	89 c2                	mov    %eax,%edx
ffff80000010451c:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffff800000104520:	48 83 c0 01          	add    $0x1,%rax
ffff800000104524:	88 10                	mov    %dl,(%rax)
ffff800000104526:	8b 45 f4             	mov    -0xc(%rbp),%eax
ffff800000104529:	c1 e8 18             	shr    $0x18,%eax
ffff80000010452c:	89 c2                	mov    %eax,%edx
ffff80000010452e:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffff800000104532:	48 83 c0 02          	add    $0x2,%rax
ffff800000104536:	88 10                	mov    %dl,(%rax)
ffff800000104538:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffff80000010453c:	48 83 c0 03          	add    $0x3,%rax
ffff800000104540:	8b 55 f4             	mov    -0xc(%rbp),%edx
ffff800000104543:	88 10                	mov    %dl,(%rax)
ffff800000104545:	83 45 f8 01          	addl   $0x1,-0x8(%rbp)
ffff800000104549:	48 b8 c0 56 10 00 00 	movabs $0xffff8000001056c0,%rax
ffff800000104550:	80 ff ff 
ffff800000104553:	0f b6 00             	movzbl (%rax),%eax
ffff800000104556:	0f b6 c0             	movzbl %al,%eax
ffff800000104559:	39 45 f8             	cmp    %eax,-0x8(%rbp)
ffff80000010455c:	0f 8c 46 ff ff ff    	jl     ffff8000001044a8 <_print_char+0x9e>
ffff800000104562:	83 45 fc 01          	addl   $0x1,-0x4(%rbp)
ffff800000104566:	48 b8 c1 56 10 00 00 	movabs $0xffff8000001056c1,%rax
ffff80000010456d:	80 ff ff 
ffff800000104570:	0f b6 00             	movzbl (%rax),%eax
ffff800000104573:	0f b6 c0             	movzbl %al,%eax
ffff800000104576:	39 45 fc             	cmp    %eax,-0x4(%rbp)
ffff800000104579:	0f 8c 1d ff ff ff    	jl     ffff80000010449c <_print_char+0x92>
ffff80000010457f:	90                   	nop
ffff800000104580:	90                   	nop
ffff800000104581:	c9                   	leave
ffff800000104582:	c3                   	ret

Disassembly of section .data:

ffff8000001045a0 <GDT_Table>:
	...
ffff8000001045ac:	00 98 20 00 00 00    	add    %bl,0x20(%rax)
ffff8000001045b2:	00 00                	add    %al,(%rax)
ffff8000001045b4:	00 92 00 00 00 00    	add    %dl,0x0(%rdx)
ffff8000001045ba:	00 00                	add    %al,(%rax)
ffff8000001045bc:	00 f8                	add    %bh,%al
ffff8000001045be:	20 00                	and    %al,(%rax)
ffff8000001045c0:	00 00                	add    %al,(%rax)
ffff8000001045c2:	00 00                	add    %al,(%rax)
ffff8000001045c4:	00 f2                	add    %dh,%dl
ffff8000001045c6:	00 00                	add    %al,(%rax)
ffff8000001045c8:	ff                   	(bad)
ffff8000001045c9:	ff 00                	incl   (%rax)
ffff8000001045cb:	00 00                	add    %al,(%rax)
ffff8000001045cd:	9a                   	(bad)
ffff8000001045ce:	cf                   	iret
ffff8000001045cf:	00 ff                	add    %bh,%bh
ffff8000001045d1:	ff 00                	incl   (%rax)
ffff8000001045d3:	00 00                	add    %al,(%rax)
ffff8000001045d5:	92                   	xchg   %eax,%edx
ffff8000001045d6:	cf                   	iret
	...

ffff800000104628 <GDT_END>:
ffff800000104628:	87 00                	xchg   %eax,(%rax)

ffff80000010462a <GDT_BASE>:
ffff80000010462a:	a0 45 10 00 00 80 ff 	movabs 0xffff8000001045,%al
ffff800000104631:	ff  

ffff800000104632 <IDT_Table>:
	...

ffff800000105632 <IDT_END>:
ffff800000105632:	ff 0f                	decl   (%rdi)

ffff800000105634 <IDT_BASE>:
ffff800000105634:	32 46 10             	xor    0x10(%rsi),%al
ffff800000105637:	00 00                	add    %al,(%rax)
ffff800000105639:	80 ff ff             	cmp    $0xff,%bh

ffff80000010563c <TSS64_Table>:
	...

ffff8000001056a4 <TSS64_END>:
ffff8000001056a4:	67 00            	add    %bh,(%esi,%edx,2)

ffff8000001056a6 <TSS64_BASE>:
ffff8000001056a6:	3c 56                	cmp    $0x56,%al
ffff8000001056a8:	10 00                	adc    %al,(%rax)
ffff8000001056aa:	00 80 ff ff 00 00    	add    %al,0xffff(%rax)
	...

ffff8000001056c0 <FONT_WIDTH>:
ffff8000001056c0:	08                 	or     %dl,(%rax)

ffff8000001056c1 <FONT_HEIGHT>:
ffff8000001056c1:	10 00                	adc    %al,(%rax)
	...

ffff8000001056e0 <font_ascii>:
	...
ffff8000001058f0:	00 10                	add    %dl,(%rax)
ffff8000001058f2:	10 10                	adc    %dl,(%rax)
ffff8000001058f4:	10 10                	adc    %dl,(%rax)
ffff8000001058f6:	10 10                	adc    %dl,(%rax)
ffff8000001058f8:	10 10                	adc    %dl,(%rax)
ffff8000001058fa:	00 00                	add    %al,(%rax)
ffff8000001058fc:	10 10                	adc    %dl,(%rax)
ffff8000001058fe:	00 00                	add    %al,(%rax)
ffff800000105900:	28 28                	sub    %ch,(%rax)
ffff800000105902:	28 00                	sub    %al,(%rax)
	...
ffff800000105910:	00 44 44 44          	add    %al,0x44(%rsp,%rax,2)
ffff800000105914:	fe 44 44 44          	incb   0x44(%rsp,%rax,2)
ffff800000105918:	44                   	rex.R
ffff800000105919:	44 fe 44 44 44       	rex.R incb 0x44(%rsp,%rax,2)
ffff80000010591e:	00 00                	add    %al,(%rax)
ffff800000105920:	10 3a                	adc    %bh,(%rdx)
ffff800000105922:	56                   	push   %rsi
ffff800000105923:	92                   	xchg   %eax,%edx
ffff800000105924:	92                   	xchg   %eax,%edx
ffff800000105925:	90                   	nop
ffff800000105926:	50                   	push   %rax
ffff800000105927:	38 14 12             	cmp    %dl,(%rdx,%rdx,1)
ffff80000010592a:	92                   	xchg   %eax,%edx
ffff80000010592b:	92                   	xchg   %eax,%edx
ffff80000010592c:	d4                   	(bad)
ffff80000010592d:	b8 10 10 62 92       	mov    $0x92621010,%eax
ffff800000105932:	94                   	xchg   %eax,%esp
ffff800000105933:	94                   	xchg   %eax,%esp
ffff800000105934:	68 08 10 10 20       	push   $0x20101008
ffff800000105939:	2c 52                	sub    $0x52,%al
ffff80000010593b:	52                   	push   %rdx
ffff80000010593c:	92                   	xchg   %eax,%edx
ffff80000010593d:	8c 00                	mov    %es,(%rax)
ffff80000010593f:	00 00                	add    %al,(%rax)
ffff800000105941:	70 88                	jo     ffff8000001058cb <font_ascii+0x1eb>
ffff800000105943:	88 88 90 60 47 a2    	mov    %cl,-0x5db89f70(%rax)
ffff800000105949:	92                   	xchg   %eax,%edx
ffff80000010594a:	8a 84 46 39 00 00 04 	mov    0x4000039(%rsi,%rax,2),%al
ffff800000105951:	08 10                	or     %dl,(%rax)
	...
ffff80000010595f:	00 02                	add    %al,(%rdx)
ffff800000105961:	04 08                	add    $0x8,%al
ffff800000105963:	08 10                	or     %dl,(%rax)
ffff800000105965:	10 10                	adc    %dl,(%rax)
ffff800000105967:	10 10                	adc    %dl,(%rax)
ffff800000105969:	10 10                	adc    %dl,(%rax)
ffff80000010596b:	08 08                	or     %cl,(%rax)
ffff80000010596d:	04 02                	add    $0x2,%al
ffff80000010596f:	00 80 40 20 20 10    	add    %al,0x10202040(%rax)
ffff800000105975:	10 10                	adc    %dl,(%rax)
ffff800000105977:	10 10                	adc    %dl,(%rax)
ffff800000105979:	10 10                	adc    %dl,(%rax)
ffff80000010597b:	20 20                	and    %ah,(%rax)
ffff80000010597d:	40 80 00 00          	rex addb $0x0,(%rax)
ffff800000105981:	00 00                	add    %al,(%rax)
ffff800000105983:	00 00                	add    %al,(%rax)
ffff800000105985:	10 92 54 38 54 92    	adc    %dl,-0x6dabc7ac(%rdx)
ffff80000010598b:	10 00                	adc    %al,(%rax)
	...
ffff800000105995:	10 10                	adc    %dl,(%rax)
ffff800000105997:	10 fe                	adc    %bh,%dh
ffff800000105999:	10 10                	adc    %dl,(%rax)
ffff80000010599b:	10 00                	adc    %al,(%rax)
	...
ffff8000001059a9:	00 00                	add    %al,(%rax)
ffff8000001059ab:	18 18                	sbb    %bl,(%rax)
ffff8000001059ad:	08 08                	or     %cl,(%rax)
ffff8000001059af:	10 00                	adc    %al,(%rax)
ffff8000001059b1:	00 00                	add    %al,(%rax)
ffff8000001059b3:	00 00                	add    %al,(%rax)
ffff8000001059b5:	00 00                	add    %al,(%rax)
ffff8000001059b7:	00 fe                	add    %bh,%dh
	...
ffff8000001059c9:	00 00                	add    %al,(%rax)
ffff8000001059cb:	00 18                	add    %bl,(%rax)
ffff8000001059cd:	18 00                	sbb    %al,(%rax)
ffff8000001059cf:	00 02                	add    %al,(%rdx)
ffff8000001059d1:	02 04 04             	add    (%rsp,%rax,1),%al
ffff8000001059d4:	08 08                	or     %cl,(%rax)
ffff8000001059d6:	08 10                	or     %dl,(%rax)
ffff8000001059d8:	10 20                	adc    %ah,(%rax)
ffff8000001059da:	20 40 40             	and    %al,0x40(%rax)
ffff8000001059dd:	40 80 80 00 18 24 24 	rex addb $0x42,0x24241800(%rax)
ffff8000001059e4:	42 
ffff8000001059e5:	42                   	rex.X
ffff8000001059e6:	42                   	rex.X
ffff8000001059e7:	42                   	rex.X
ffff8000001059e8:	42                   	rex.X
ffff8000001059e9:	42                   	rex.X
ffff8000001059ea:	42 24 24             	rex.X and $0x24,%al
ffff8000001059ed:	18 00                	sbb    %al,(%rax)
ffff8000001059ef:	00 00                	add    %al,(%rax)
ffff8000001059f1:	08 18                	or     %bl,(%rax)
ffff8000001059f3:	28 08                	sub    %cl,(%rax)
ffff8000001059f5:	08 08                	or     %cl,(%rax)
ffff8000001059f7:	08 08                	or     %cl,(%rax)
ffff8000001059f9:	08 08                	or     %cl,(%rax)
ffff8000001059fb:	08 08                	or     %cl,(%rax)
ffff8000001059fd:	3e 00 00             	ds add %al,(%rax)
ffff800000105a00:	00 18                	add    %bl,(%rax)
ffff800000105a02:	24 42                	and    $0x42,%al
ffff800000105a04:	42 02 04 08          	add    (%rax,%r9,1),%al
ffff800000105a08:	10 20                	adc    %ah,(%rax)
ffff800000105a0a:	20 40 40             	and    %al,0x40(%rax)
ffff800000105a0d:	7e 00                	jle    ffff800000105a0f <font_ascii+0x32f>
ffff800000105a0f:	00 00                	add    %al,(%rax)
ffff800000105a11:	18 24 42             	sbb    %ah,(%rdx,%rax,2)
ffff800000105a14:	02 02                	add    (%rdx),%al
ffff800000105a16:	04 18                	add    $0x18,%al
ffff800000105a18:	04 02                	add    $0x2,%al
ffff800000105a1a:	02 42 24             	add    0x24(%rdx),%al
ffff800000105a1d:	18 00                	sbb    %al,(%rax)
ffff800000105a1f:	00 00                	add    %al,(%rax)
ffff800000105a21:	0c 0c                	or     $0xc,%al
ffff800000105a23:	0c 14                	or     $0x14,%al
ffff800000105a25:	14 14                	adc    $0x14,%al
ffff800000105a27:	24 24                	and    $0x24,%al
ffff800000105a29:	44 7e 04             	rex.R jle ffff800000105a30 <font_ascii+0x350>
ffff800000105a2c:	04 1e                	add    $0x1e,%al
ffff800000105a2e:	00 00                	add    %al,(%rax)
ffff800000105a30:	00 7c 40 40          	add    %bh,0x40(%rax,%rax,2)
ffff800000105a34:	40 58                	rex pop %rax
ffff800000105a36:	64 02 02             	add    %fs:(%rdx),%al
ffff800000105a39:	02 02                	add    (%rdx),%al
ffff800000105a3b:	42 24 18             	rex.X and $0x18,%al
ffff800000105a3e:	00 00                	add    %al,(%rax)
ffff800000105a40:	00 18                	add    %bl,(%rax)
ffff800000105a42:	24 42                	and    $0x42,%al
ffff800000105a44:	40 58                	rex pop %rax
ffff800000105a46:	64 42                	fs rex.X
ffff800000105a48:	42                   	rex.X
ffff800000105a49:	42                   	rex.X
ffff800000105a4a:	42                   	rex.X
ffff800000105a4b:	42 24 18             	rex.X and $0x18,%al
ffff800000105a4e:	00 00                	add    %al,(%rax)
ffff800000105a50:	00 7e 42             	add    %bh,0x42(%rsi)
ffff800000105a53:	42 04 04             	rex.X add $0x4,%al
ffff800000105a56:	08 08                	or     %cl,(%rax)
ffff800000105a58:	08 10                	or     %dl,(%rax)
ffff800000105a5a:	10 10                	adc    %dl,(%rax)
ffff800000105a5c:	10 38                	adc    %bh,(%rax)
ffff800000105a5e:	00 00                	add    %al,(%rax)
ffff800000105a60:	00 18                	add    %bl,(%rax)
ffff800000105a62:	24 42                	and    $0x42,%al
ffff800000105a64:	42                   	rex.X
ffff800000105a65:	42 24 18             	rex.X and $0x18,%al
ffff800000105a68:	24 42                	and    $0x42,%al
ffff800000105a6a:	42                   	rex.X
ffff800000105a6b:	42 24 18             	rex.X and $0x18,%al
ffff800000105a6e:	00 00                	add    %al,(%rax)
ffff800000105a70:	00 18                	add    %bl,(%rax)
ffff800000105a72:	24 42                	and    $0x42,%al
ffff800000105a74:	42                   	rex.X
ffff800000105a75:	42                   	rex.X
ffff800000105a76:	42                   	rex.X
ffff800000105a77:	42                   	rex.X
ffff800000105a78:	26 1a 02             	es sbb (%rdx),%al
ffff800000105a7b:	42 24 18             	rex.X and $0x18,%al
ffff800000105a7e:	00 00                	add    %al,(%rax)
ffff800000105a80:	00 00                	add    %al,(%rax)
ffff800000105a82:	00 00                	add    %al,(%rax)
ffff800000105a84:	00 18                	add    %bl,(%rax)
ffff800000105a86:	18 00                	sbb    %al,(%rax)
ffff800000105a88:	00 00                	add    %al,(%rax)
ffff800000105a8a:	00 00                	add    %al,(%rax)
ffff800000105a8c:	18 18                	sbb    %bl,(%rax)
ffff800000105a8e:	00 00                	add    %al,(%rax)
ffff800000105a90:	00 00                	add    %al,(%rax)
ffff800000105a92:	00 00                	add    %al,(%rax)
ffff800000105a94:	00 18                	add    %bl,(%rax)
ffff800000105a96:	18 00                	sbb    %al,(%rax)
ffff800000105a98:	00 00                	add    %al,(%rax)
ffff800000105a9a:	00 18                	add    %bl,(%rax)
ffff800000105a9c:	18 08                	sbb    %cl,(%rax)
ffff800000105a9e:	08 10                	or     %dl,(%rax)
ffff800000105aa0:	00 02                	add    %al,(%rdx)
ffff800000105aa2:	04 08                	add    $0x8,%al
ffff800000105aa4:	10 20                	adc    %ah,(%rax)
ffff800000105aa6:	40 80 80 40 20 10 08 	rex addb $0x4,0x8102040(%rax)
ffff800000105aad:	04 
ffff800000105aae:	02 00                	add    (%rax),%al
ffff800000105ab0:	00 00                	add    %al,(%rax)
ffff800000105ab2:	00 00                	add    %al,(%rax)
ffff800000105ab4:	00 00                	add    %al,(%rax)
ffff800000105ab6:	fe 00                	incb   (%rax)
ffff800000105ab8:	00 fe                	add    %bh,%dh
ffff800000105aba:	00 00                	add    %al,(%rax)
ffff800000105abc:	00 00                	add    %al,(%rax)
ffff800000105abe:	00 00                	add    %al,(%rax)
ffff800000105ac0:	00 80 40 20 10 08    	add    %al,0x8102040(%rax)
ffff800000105ac6:	04 02                	add    $0x2,%al
ffff800000105ac8:	02 04 08             	add    (%rax,%rcx,1),%al
ffff800000105acb:	10 20                	adc    %ah,(%rax)
ffff800000105acd:	40 80 00 00          	rex addb $0x0,(%rax)
ffff800000105ad1:	38 44 82 82          	cmp    %al,-0x7e(%rdx,%rax,4)
ffff800000105ad5:	82                   	(bad)
ffff800000105ad6:	04 08                	add    $0x8,%al
ffff800000105ad8:	10 10                	adc    %dl,(%rax)
ffff800000105ada:	00 00                	add    %al,(%rax)
ffff800000105adc:	18 18                	sbb    %bl,(%rax)
ffff800000105ade:	00 00                	add    %al,(%rax)
ffff800000105ae0:	00 38                	add    %bh,(%rax)
ffff800000105ae2:	44 82                	rex.R (bad)
ffff800000105ae4:	9a                   	(bad)
ffff800000105ae5:	aa                   	stos   %al,(%rdi)
ffff800000105ae6:	aa                   	stos   %al,(%rdi)
ffff800000105ae7:	aa                   	stos   %al,(%rdi)
ffff800000105ae8:	aa                   	stos   %al,(%rdi)
ffff800000105ae9:	aa                   	stos   %al,(%rdi)
ffff800000105aea:	9c                   	pushf
ffff800000105aeb:	80 46 38 00          	addb   $0x0,0x38(%rsi)
ffff800000105aef:	00 00                	add    %al,(%rax)
ffff800000105af1:	18 18                	sbb    %bl,(%rax)
ffff800000105af3:	18 18                	sbb    %bl,(%rax)
ffff800000105af5:	24 24                	and    $0x24,%al
ffff800000105af7:	24 24                	and    $0x24,%al
ffff800000105af9:	7e 42                	jle    ffff800000105b3d <font_ascii+0x45d>
ffff800000105afb:	42                   	rex.X
ffff800000105afc:	42 e7 00             	rex.X out %eax,$0x0
ffff800000105aff:	00 00                	add    %al,(%rax)
ffff800000105b01:	f0 48                	lock rex.W
ffff800000105b03:	44                   	rex.R
ffff800000105b04:	44                   	rex.R
ffff800000105b05:	44                   	rex.R
ffff800000105b06:	48 78 44             	rex.W js ffff800000105b4d <font_ascii+0x46d>
ffff800000105b09:	42                   	rex.X
ffff800000105b0a:	42                   	rex.X
ffff800000105b0b:	42                   	rex.X
ffff800000105b0c:	44 f8                	rex.R clc
ffff800000105b0e:	00 00                	add    %al,(%rax)
ffff800000105b10:	00 3a                	add    %bh,(%rdx)
ffff800000105b12:	46                   	rex.RX
ffff800000105b13:	42 82                	rex.X (bad)
ffff800000105b15:	80 80 80 80 80 82 42 	addb   $0x42,-0x7d7f7f80(%rax)
ffff800000105b1c:	44 38 00             	cmp    %r8b,(%rax)
ffff800000105b1f:	00 00                	add    %al,(%rax)
ffff800000105b21:	f8                   	clc
ffff800000105b22:	44                   	rex.R
ffff800000105b23:	44                   	rex.R
ffff800000105b24:	42                   	rex.X
ffff800000105b25:	42                   	rex.X
ffff800000105b26:	42                   	rex.X
ffff800000105b27:	42                   	rex.X
ffff800000105b28:	42                   	rex.X
ffff800000105b29:	42                   	rex.X
ffff800000105b2a:	42                   	rex.X
ffff800000105b2b:	44                   	rex.R
ffff800000105b2c:	44 f8                	rex.R clc
ffff800000105b2e:	00 00                	add    %al,(%rax)
ffff800000105b30:	00 fe                	add    %bh,%dh
ffff800000105b32:	42                   	rex.X
ffff800000105b33:	42                   	rex.X
ffff800000105b34:	40                   	rex
ffff800000105b35:	40                   	rex
ffff800000105b36:	44 7c 44             	rex.R jl ffff800000105b7d <font_ascii+0x49d>
ffff800000105b39:	40                   	rex
ffff800000105b3a:	40                   	rex
ffff800000105b3b:	42                   	rex.X
ffff800000105b3c:	42 fe 00             	rex.X incb (%rax)
ffff800000105b3f:	00 00                	add    %al,(%rax)
ffff800000105b41:	fe 42 42             	incb   0x42(%rdx)
ffff800000105b44:	40                   	rex
ffff800000105b45:	40                   	rex
ffff800000105b46:	44 7c 44             	rex.R jl ffff800000105b8d <font_ascii+0x4ad>
ffff800000105b49:	44                   	rex.R
ffff800000105b4a:	40                   	rex
ffff800000105b4b:	40                   	rex
ffff800000105b4c:	40                   	rex
ffff800000105b4d:	f0 00 00             	lock add %al,(%rax)
ffff800000105b50:	00 3a                	add    %bh,(%rdx)
ffff800000105b52:	46                   	rex.RX
ffff800000105b53:	42 82                	rex.X (bad)
ffff800000105b55:	80 80 9e 82 82 82 42 	addb   $0x42,-0x7d7d7d62(%rax)
ffff800000105b5c:	46 38 00             	rex.RX cmp %r8b,(%rax)
ffff800000105b5f:	00 00                	add    %al,(%rax)
ffff800000105b61:	e7 42                	out    %eax,$0x42
ffff800000105b63:	42                   	rex.X
ffff800000105b64:	42                   	rex.X
ffff800000105b65:	42                   	rex.X
ffff800000105b66:	42 7e 42             	rex.X jle ffff800000105bab <font_ascii+0x4cb>
ffff800000105b69:	42                   	rex.X
ffff800000105b6a:	42                   	rex.X
ffff800000105b6b:	42                   	rex.X
ffff800000105b6c:	42 e7 00             	rex.X out %eax,$0x0
ffff800000105b6f:	00 00                	add    %al,(%rax)
ffff800000105b71:	7c 10                	jl     ffff800000105b83 <font_ascii+0x4a3>
ffff800000105b73:	10 10                	adc    %dl,(%rax)
ffff800000105b75:	10 10                	adc    %dl,(%rax)
ffff800000105b77:	10 10                	adc    %dl,(%rax)
ffff800000105b79:	10 10                	adc    %dl,(%rax)
ffff800000105b7b:	10 10                	adc    %dl,(%rax)
ffff800000105b7d:	7c 00                	jl     ffff800000105b7f <font_ascii+0x49f>
ffff800000105b7f:	00 00                	add    %al,(%rax)
ffff800000105b81:	1f                   	(bad)
ffff800000105b82:	04 04                	add    $0x4,%al
ffff800000105b84:	04 04                	add    $0x4,%al
ffff800000105b86:	04 04                	add    $0x4,%al
ffff800000105b88:	04 04                	add    $0x4,%al
ffff800000105b8a:	04 04                	add    $0x4,%al
ffff800000105b8c:	84 48 30             	test   %cl,0x30(%rax)
ffff800000105b8f:	00 00                	add    %al,(%rax)
ffff800000105b91:	e7 42                	out    %eax,$0x42
ffff800000105b93:	44                   	rex.R
ffff800000105b94:	48 50                	rex.W push %rax
ffff800000105b96:	50                   	push   %rax
ffff800000105b97:	60                   	(bad)
ffff800000105b98:	50                   	push   %rax
ffff800000105b99:	50                   	push   %rax
ffff800000105b9a:	48                   	rex.W
ffff800000105b9b:	44                   	rex.R
ffff800000105b9c:	42 e7 00             	rex.X out %eax,$0x0
ffff800000105b9f:	00 00                	add    %al,(%rax)
ffff800000105ba1:	f0 40                	lock rex
ffff800000105ba3:	40                   	rex
ffff800000105ba4:	40                   	rex
ffff800000105ba5:	40                   	rex
ffff800000105ba6:	40                   	rex
ffff800000105ba7:	40                   	rex
ffff800000105ba8:	40                   	rex
ffff800000105ba9:	40                   	rex
ffff800000105baa:	40                   	rex
ffff800000105bab:	42                   	rex.X
ffff800000105bac:	42 fe 00             	rex.X incb (%rax)
ffff800000105baf:	00 00                	add    %al,(%rax)
ffff800000105bb1:	c3                   	ret
ffff800000105bb2:	42                   	rex.X
ffff800000105bb3:	66 66 66 5a          	data16 data16 pop %dx
ffff800000105bb7:	5a                   	pop    %rdx
ffff800000105bb8:	5a                   	pop    %rdx
ffff800000105bb9:	42                   	rex.X
ffff800000105bba:	42                   	rex.X
ffff800000105bbb:	42                   	rex.X
ffff800000105bbc:	42 e7 00             	rex.X out %eax,$0x0
ffff800000105bbf:	00 00                	add    %al,(%rax)
ffff800000105bc1:	c7 42 62 62 52 52 52 	movl   $0x52525262,0x62(%rdx)
ffff800000105bc8:	4a                   	rex.WX
ffff800000105bc9:	4a                   	rex.WX
ffff800000105bca:	4a                   	rex.WX
ffff800000105bcb:	46                   	rex.RX
ffff800000105bcc:	46 e2 00             	rex.RX loop ffff800000105bcf <font_ascii+0x4ef>
ffff800000105bcf:	00 00                	add    %al,(%rax)
ffff800000105bd1:	38 44 82 82          	cmp    %al,-0x7e(%rdx,%rax,4)
ffff800000105bd5:	82                   	(bad)
ffff800000105bd6:	82                   	(bad)
ffff800000105bd7:	82                   	(bad)
ffff800000105bd8:	82                   	(bad)
ffff800000105bd9:	82                   	(bad)
ffff800000105bda:	82                   	(bad)
ffff800000105bdb:	82                   	(bad)
ffff800000105bdc:	44 38 00             	cmp    %r8b,(%rax)
ffff800000105bdf:	00 00                	add    %al,(%rax)
ffff800000105be1:	f8                   	clc
ffff800000105be2:	44                   	rex.R
ffff800000105be3:	42                   	rex.X
ffff800000105be4:	42                   	rex.X
ffff800000105be5:	42                   	rex.X
ffff800000105be6:	44 78 40             	rex.R js ffff800000105c29 <font_ascii+0x549>
ffff800000105be9:	40                   	rex
ffff800000105bea:	40                   	rex
ffff800000105beb:	40                   	rex
ffff800000105bec:	40                   	rex
ffff800000105bed:	f0 00 00             	lock add %al,(%rax)
ffff800000105bf0:	00 38                	add    %bh,(%rax)
ffff800000105bf2:	44 82                	rex.R (bad)
ffff800000105bf4:	82                   	(bad)
ffff800000105bf5:	82                   	(bad)
ffff800000105bf6:	82                   	(bad)
ffff800000105bf7:	82                   	(bad)
ffff800000105bf8:	82                   	(bad)
ffff800000105bf9:	82                   	(bad)
ffff800000105bfa:	92                   	xchg   %eax,%edx
ffff800000105bfb:	8a 44 3a 00          	mov    0x0(%rdx,%rdi,1),%al
ffff800000105bff:	00 00                	add    %al,(%rax)
ffff800000105c01:	fc                   	cld
ffff800000105c02:	42                   	rex.X
ffff800000105c03:	42                   	rex.X
ffff800000105c04:	42                   	rex.X
ffff800000105c05:	42 7c 44             	rex.X jl ffff800000105c4c <font_ascii+0x56c>
ffff800000105c08:	42                   	rex.X
ffff800000105c09:	42                   	rex.X
ffff800000105c0a:	42                   	rex.X
ffff800000105c0b:	42                   	rex.X
ffff800000105c0c:	42 e7 00             	rex.X out %eax,$0x0
ffff800000105c0f:	00 00                	add    %al,(%rax)
ffff800000105c11:	3a 46 82             	cmp    -0x7e(%rsi),%al
ffff800000105c14:	82                   	(bad)
ffff800000105c15:	80 40 38 04          	addb   $0x4,0x38(%rax)
ffff800000105c19:	02 82 82 c4 b8 00    	add    0xb8c482(%rdx),%al
ffff800000105c1f:	00 00                	add    %al,(%rax)
ffff800000105c21:	fe                   	(bad)
ffff800000105c22:	92                   	xchg   %eax,%edx
ffff800000105c23:	92                   	xchg   %eax,%edx
ffff800000105c24:	10 10                	adc    %dl,(%rax)
ffff800000105c26:	10 10                	adc    %dl,(%rax)
ffff800000105c28:	10 10                	adc    %dl,(%rax)
ffff800000105c2a:	10 10                	adc    %dl,(%rax)
ffff800000105c2c:	10 7c 00 00          	adc    %bh,0x0(%rax,%rax,1)
ffff800000105c30:	00 e7                	add    %ah,%bh
ffff800000105c32:	42                   	rex.X
ffff800000105c33:	42                   	rex.X
ffff800000105c34:	42                   	rex.X
ffff800000105c35:	42                   	rex.X
ffff800000105c36:	42                   	rex.X
ffff800000105c37:	42                   	rex.X
ffff800000105c38:	42                   	rex.X
ffff800000105c39:	42                   	rex.X
ffff800000105c3a:	42                   	rex.X
ffff800000105c3b:	42 24 3c             	rex.X and $0x3c,%al
ffff800000105c3e:	00 00                	add    %al,(%rax)
ffff800000105c40:	00 e7                	add    %ah,%bh
ffff800000105c42:	42                   	rex.X
ffff800000105c43:	42                   	rex.X
ffff800000105c44:	42                   	rex.X
ffff800000105c45:	42 24 24             	rex.X and $0x24,%al
ffff800000105c48:	24 24                	and    $0x24,%al
ffff800000105c4a:	18 18                	sbb    %bl,(%rax)
ffff800000105c4c:	18 18                	sbb    %bl,(%rax)
ffff800000105c4e:	00 00                	add    %al,(%rax)
ffff800000105c50:	00 e7                	add    %ah,%bh
ffff800000105c52:	42                   	rex.X
ffff800000105c53:	42                   	rex.X
ffff800000105c54:	42 5a                	rex.X pop %rdx
ffff800000105c56:	5a                   	pop    %rdx
ffff800000105c57:	5a                   	pop    %rdx
ffff800000105c58:	5a                   	pop    %rdx
ffff800000105c59:	24 24                	and    $0x24,%al
ffff800000105c5b:	24 24                	and    $0x24,%al
ffff800000105c5d:	24 00                	and    $0x0,%al
ffff800000105c5f:	00 00                	add    %al,(%rax)
ffff800000105c61:	e7 42                	out    %eax,$0x42
ffff800000105c63:	42 24 24             	rex.X and $0x24,%al
ffff800000105c66:	24 18                	and    $0x18,%al
ffff800000105c68:	24 24                	and    $0x24,%al
ffff800000105c6a:	24 42                	and    $0x42,%al
ffff800000105c6c:	42 e7 00             	rex.X out %eax,$0x0
ffff800000105c6f:	00 00                	add    %al,(%rax)
ffff800000105c71:	ee                   	out    %al,(%dx)
ffff800000105c72:	44                   	rex.R
ffff800000105c73:	44                   	rex.R
ffff800000105c74:	44 28 28             	sub    %r13b,(%rax)
ffff800000105c77:	28 10                	sub    %dl,(%rax)
ffff800000105c79:	10 10                	adc    %dl,(%rax)
ffff800000105c7b:	10 10                	adc    %dl,(%rax)
ffff800000105c7d:	7c 00                	jl     ffff800000105c7f <font_ascii+0x59f>
ffff800000105c7f:	00 00                	add    %al,(%rax)
ffff800000105c81:	fe 84 84 08 08 10 10 	incb   0x10100808(%rsp,%rax,4)
ffff800000105c88:	20 20                	and    %ah,(%rax)
ffff800000105c8a:	40                   	rex
ffff800000105c8b:	42 82                	rex.X (bad)
ffff800000105c8d:	fe 00                	incb   (%rax)
ffff800000105c8f:	00 00                	add    %al,(%rax)
ffff800000105c91:	3e 20 20             	ds and %ah,(%rax)
ffff800000105c94:	20 20                	and    %ah,(%rax)
ffff800000105c96:	20 20                	and    %ah,(%rax)
ffff800000105c98:	20 20                	and    %ah,(%rax)
ffff800000105c9a:	20 20                	and    %ah,(%rax)
ffff800000105c9c:	20 20                	and    %ah,(%rax)
ffff800000105c9e:	3e 00 80 80 40 40 20 	ds add %al,0x20404080(%rax)
ffff800000105ca5:	20 20                	and    %ah,(%rax)
ffff800000105ca7:	10 10                	adc    %dl,(%rax)
ffff800000105ca9:	08 08                	or     %cl,(%rax)
ffff800000105cab:	04 04                	add    $0x4,%al
ffff800000105cad:	04 02                	add    $0x2,%al
ffff800000105caf:	02 00                	add    (%rax),%al
ffff800000105cb1:	7c 04                	jl     ffff800000105cb7 <font_ascii+0x5d7>
ffff800000105cb3:	04 04                	add    $0x4,%al
ffff800000105cb5:	04 04                	add    $0x4,%al
ffff800000105cb7:	04 04                	add    $0x4,%al
ffff800000105cb9:	04 04                	add    $0x4,%al
ffff800000105cbb:	04 04                	add    $0x4,%al
ffff800000105cbd:	04 7c                	add    $0x7c,%al
ffff800000105cbf:	00 00                	add    %al,(%rax)
ffff800000105cc1:	10 28                	adc    %ch,(%rax)
ffff800000105cc3:	44 82                	rex.R (bad)
	...
ffff800000105cdd:	00 fe                	add    %bh,%dh
ffff800000105cdf:	00 10                	add    %dl,(%rax)
ffff800000105ce1:	08 04 00             	or     %al,(%rax,%rax,1)
	...
ffff800000105cf4:	00 70 08             	add    %dh,0x8(%rax)
ffff800000105cf7:	04 3c                	add    $0x3c,%al
ffff800000105cf9:	44 84 84 8c 76 00 00 	test   %r8b,-0x3fffff8a(%rsp,%rcx,4)
ffff800000105d00:	c0 
ffff800000105d01:	40                   	rex
ffff800000105d02:	40                   	rex
ffff800000105d03:	40                   	rex
ffff800000105d04:	40 58                	rex pop %rax
ffff800000105d06:	64 42                	fs rex.X
ffff800000105d08:	42                   	rex.X
ffff800000105d09:	42                   	rex.X
ffff800000105d0a:	42                   	rex.X
ffff800000105d0b:	42                   	rex.X
ffff800000105d0c:	64 58                	fs pop %rax
ffff800000105d0e:	00 00                	add    %al,(%rax)
ffff800000105d10:	00 00                	add    %al,(%rax)
ffff800000105d12:	00 00                	add    %al,(%rax)
ffff800000105d14:	00 30                	add    %dh,(%rax)
ffff800000105d16:	4c 84 84 80 80 82 44 	rex.WR test %r8b,0x38448280(%rax,%rax,4)
ffff800000105d1d:	38 
ffff800000105d1e:	00 00                	add    %al,(%rax)
ffff800000105d20:	0c 04                	or     $0x4,%al
ffff800000105d22:	04 04                	add    $0x4,%al
ffff800000105d24:	04 34                	add    $0x34,%al
ffff800000105d26:	4c 84 84 84 84 84 4c 	rex.WR test %r8b,0x364c8484(%rsp,%rax,4)
ffff800000105d2d:	36 
ffff800000105d2e:	00 00                	add    %al,(%rax)
ffff800000105d30:	00 00                	add    %al,(%rax)
ffff800000105d32:	00 00                	add    %al,(%rax)
ffff800000105d34:	00 38                	add    %bh,(%rax)
ffff800000105d36:	44 82                	rex.R (bad)
ffff800000105d38:	82                   	(bad)
ffff800000105d39:	fc                   	cld
ffff800000105d3a:	80 82 42 3c 00 00 0e 	addb   $0xe,0x3c42(%rdx)
ffff800000105d41:	10 10                	adc    %dl,(%rax)
ffff800000105d43:	10 10                	adc    %dl,(%rax)
ffff800000105d45:	7c 10                	jl     ffff800000105d57 <font_ascii+0x677>
ffff800000105d47:	10 10                	adc    %dl,(%rax)
ffff800000105d49:	10 10                	adc    %dl,(%rax)
ffff800000105d4b:	10 10                	adc    %dl,(%rax)
ffff800000105d4d:	7c 00                	jl     ffff800000105d4f <font_ascii+0x66f>
ffff800000105d4f:	00 00                	add    %al,(%rax)
ffff800000105d51:	00 00                	add    %al,(%rax)
ffff800000105d53:	00 00                	add    %al,(%rax)
ffff800000105d55:	36 4c 84 84 84 84 4c 	ss rex.WR test %r8b,0x4344c84(%rsp,%rax,4)
ffff800000105d5c:	34 04 
ffff800000105d5e:	04 38                	add    $0x38,%al
ffff800000105d60:	c0 40 40 40          	rolb   $0x40,0x40(%rax)
ffff800000105d64:	40 58                	rex pop %rax
ffff800000105d66:	64 42                	fs rex.X
ffff800000105d68:	42                   	rex.X
ffff800000105d69:	42                   	rex.X
ffff800000105d6a:	42                   	rex.X
ffff800000105d6b:	42                   	rex.X
ffff800000105d6c:	42 e3 00             	rex.X jrcxz ffff800000105d6f <font_ascii+0x68f>
ffff800000105d6f:	00 00                	add    %al,(%rax)
ffff800000105d71:	10 10                	adc    %dl,(%rax)
ffff800000105d73:	00 00                	add    %al,(%rax)
ffff800000105d75:	30 10                	xor    %dl,(%rax)
ffff800000105d77:	10 10                	adc    %dl,(%rax)
ffff800000105d79:	10 10                	adc    %dl,(%rax)
ffff800000105d7b:	10 10                	adc    %dl,(%rax)
ffff800000105d7d:	38 00                	cmp    %al,(%rax)
ffff800000105d7f:	00 00                	add    %al,(%rax)
ffff800000105d81:	04 04                	add    $0x4,%al
ffff800000105d83:	00 00                	add    %al,(%rax)
ffff800000105d85:	0c 04                	or     $0x4,%al
ffff800000105d87:	04 04                	add    $0x4,%al
ffff800000105d89:	04 04                	add    $0x4,%al
ffff800000105d8b:	04 04                	add    $0x4,%al
ffff800000105d8d:	08 08                	or     %cl,(%rax)
ffff800000105d8f:	30 c0                	xor    %al,%al
ffff800000105d91:	40                   	rex
ffff800000105d92:	40                   	rex
ffff800000105d93:	40                   	rex
ffff800000105d94:	40                   	rex
ffff800000105d95:	4e                   	rex.WRX
ffff800000105d96:	44                   	rex.R
ffff800000105d97:	48 50                	rex.W push %rax
ffff800000105d99:	60                   	(bad)
ffff800000105d9a:	50                   	push   %rax
ffff800000105d9b:	48                   	rex.W
ffff800000105d9c:	44 e6 00             	rex.R out %al,$0x0
ffff800000105d9f:	00 30                	add    %dh,(%rax)
ffff800000105da1:	10 10                	adc    %dl,(%rax)
ffff800000105da3:	10 10                	adc    %dl,(%rax)
ffff800000105da5:	10 10                	adc    %dl,(%rax)
ffff800000105da7:	10 10                	adc    %dl,(%rax)
ffff800000105da9:	10 10                	adc    %dl,(%rax)
ffff800000105dab:	10 10                	adc    %dl,(%rax)
ffff800000105dad:	38 00                	cmp    %al,(%rax)
ffff800000105daf:	00 00                	add    %al,(%rax)
ffff800000105db1:	00 00                	add    %al,(%rax)
ffff800000105db3:	00 00                	add    %al,(%rax)
ffff800000105db5:	f6 49 49 49          	testb  $0x49,0x49(%rcx)
ffff800000105db9:	49                   	rex.WB
ffff800000105dba:	49                   	rex.WB
ffff800000105dbb:	49                   	rex.WB
ffff800000105dbc:	49 db 00             	rex.WB fildl (%r8)
ffff800000105dbf:	00 00                	add    %al,(%rax)
ffff800000105dc1:	00 00                	add    %al,(%rax)
ffff800000105dc3:	00 00                	add    %al,(%rax)
ffff800000105dc5:	d8 64 42 42          	fsubs  0x42(%rdx,%rax,2)
ffff800000105dc9:	42                   	rex.X
ffff800000105dca:	42                   	rex.X
ffff800000105dcb:	42                   	rex.X
ffff800000105dcc:	42 e3 00             	rex.X jrcxz ffff800000105dcf <font_ascii+0x6ef>
ffff800000105dcf:	00 00                	add    %al,(%rax)
ffff800000105dd1:	00 00                	add    %al,(%rax)
ffff800000105dd3:	00 00                	add    %al,(%rax)
ffff800000105dd5:	38 44 82 82          	cmp    %al,-0x7e(%rdx,%rax,4)
ffff800000105dd9:	82                   	(bad)
ffff800000105dda:	82                   	(bad)
ffff800000105ddb:	82                   	(bad)
ffff800000105ddc:	44 38 00             	cmp    %r8b,(%rax)
ffff800000105ddf:	00 00                	add    %al,(%rax)
ffff800000105de1:	00 00                	add    %al,(%rax)
ffff800000105de3:	00 d8                	add    %bl,%al
ffff800000105de5:	64 42                	fs rex.X
ffff800000105de7:	42                   	rex.X
ffff800000105de8:	42                   	rex.X
ffff800000105de9:	42                   	rex.X
ffff800000105dea:	42                   	rex.X
ffff800000105deb:	64 58                	fs pop %rax
ffff800000105ded:	40                   	rex
ffff800000105dee:	40 e0 00             	rex loopne ffff800000105df1 <font_ascii+0x711>
ffff800000105df1:	00 00                	add    %al,(%rax)
ffff800000105df3:	00 34 4c             	add    %dh,(%rsp,%rcx,2)
ffff800000105df6:	84 84 84 84 84 4c 34 	test   %al,0x344c8484(%rsp,%rax,4)
ffff800000105dfd:	04 04                	add    $0x4,%al
ffff800000105dff:	0e                   	(bad)
ffff800000105e00:	00 00                	add    %al,(%rax)
ffff800000105e02:	00 00                	add    %al,(%rax)
ffff800000105e04:	00 dc                	add    %bl,%ah
ffff800000105e06:	62 42 40 40 40       	(bad)
ffff800000105e0b:	40                   	rex
ffff800000105e0c:	40 e0 00             	rex loopne ffff800000105e0f <font_ascii+0x72f>
ffff800000105e0f:	00 00                	add    %al,(%rax)
ffff800000105e11:	00 00                	add    %al,(%rax)
ffff800000105e13:	00 00                	add    %al,(%rax)
ffff800000105e15:	7a 86                	jp     ffff800000105d9d <font_ascii+0x6bd>
ffff800000105e17:	82                   	(bad)
ffff800000105e18:	c0 38 06             	sarb   $0x6,(%rax)
ffff800000105e1b:	82                   	(bad)
ffff800000105e1c:	c2 bc 00             	ret    $0xbc
ffff800000105e1f:	00 00                	add    %al,(%rax)
ffff800000105e21:	00 10                	add    %dl,(%rax)
ffff800000105e23:	10 10                	adc    %dl,(%rax)
ffff800000105e25:	7c 10                	jl     ffff800000105e37 <font_ascii+0x757>
ffff800000105e27:	10 10                	adc    %dl,(%rax)
ffff800000105e29:	10 10                	adc    %dl,(%rax)
ffff800000105e2b:	10 10                	adc    %dl,(%rax)
ffff800000105e2d:	0e                   	(bad)
ffff800000105e2e:	00 00                	add    %al,(%rax)
ffff800000105e30:	00 00                	add    %al,(%rax)
ffff800000105e32:	00 00                	add    %al,(%rax)
ffff800000105e34:	00 c6                	add    %al,%dh
ffff800000105e36:	42                   	rex.X
ffff800000105e37:	42                   	rex.X
ffff800000105e38:	42                   	rex.X
ffff800000105e39:	42                   	rex.X
ffff800000105e3a:	42                   	rex.X
ffff800000105e3b:	42                   	rex.X
ffff800000105e3c:	46 3b 00             	rex.RX cmp (%rax),%r8d
ffff800000105e3f:	00 00                	add    %al,(%rax)
ffff800000105e41:	00 00                	add    %al,(%rax)
ffff800000105e43:	00 00                	add    %al,(%rax)
ffff800000105e45:	e7 42                	out    %eax,$0x42
ffff800000105e47:	42                   	rex.X
ffff800000105e48:	42 24 24             	rex.X and $0x24,%al
ffff800000105e4b:	24 18                	and    $0x18,%al
ffff800000105e4d:	18 00                	sbb    %al,(%rax)
ffff800000105e4f:	00 00                	add    %al,(%rax)
ffff800000105e51:	00 00                	add    %al,(%rax)
ffff800000105e53:	00 00                	add    %al,(%rax)
ffff800000105e55:	e7 42                	out    %eax,$0x42
ffff800000105e57:	42 5a                	rex.X pop %rdx
ffff800000105e59:	5a                   	pop    %rdx
ffff800000105e5a:	5a                   	pop    %rdx
ffff800000105e5b:	24 24                	and    $0x24,%al
ffff800000105e5d:	24 00                	and    $0x0,%al
ffff800000105e5f:	00 00                	add    %al,(%rax)
ffff800000105e61:	00 00                	add    %al,(%rax)
ffff800000105e63:	00 00                	add    %al,(%rax)
ffff800000105e65:	c6 44 28 28 10       	movb   $0x10,0x28(%rax,%rbp,1)
ffff800000105e6a:	28 28                	sub    %ch,(%rax)
ffff800000105e6c:	44 c6 00 00          	rex.R movb $0x0,(%rax)
ffff800000105e70:	00 00                	add    %al,(%rax)
ffff800000105e72:	00 00                	add    %al,(%rax)
ffff800000105e74:	00 e7                	add    %ah,%bh
ffff800000105e76:	42                   	rex.X
ffff800000105e77:	42 24 24             	rex.X and $0x24,%al
ffff800000105e7a:	24 18                	and    $0x18,%al
ffff800000105e7c:	18 10                	sbb    %dl,(%rax)
ffff800000105e7e:	10 60 00             	adc    %ah,0x0(%rax)
ffff800000105e81:	00 00                	add    %al,(%rax)
ffff800000105e83:	00 00                	add    %al,(%rax)
ffff800000105e85:	fe 82 84 08 10 20    	incb   0x20100884(%rdx)
ffff800000105e8b:	42 82                	rex.X (bad)
ffff800000105e8d:	fe 00                	incb   (%rax)
ffff800000105e8f:	00 00                	add    %al,(%rax)
ffff800000105e91:	06                   	(bad)
ffff800000105e92:	08 10                	or     %dl,(%rax)
ffff800000105e94:	10 10                	adc    %dl,(%rax)
ffff800000105e96:	10 60 10             	adc    %ah,0x10(%rax)
ffff800000105e99:	10 10                	adc    %dl,(%rax)
ffff800000105e9b:	10 08                	adc    %cl,(%rax)
ffff800000105e9d:	06                   	(bad)
ffff800000105e9e:	00 00                	add    %al,(%rax)
ffff800000105ea0:	10 10                	adc    %dl,(%rax)
ffff800000105ea2:	10 10                	adc    %dl,(%rax)
ffff800000105ea4:	10 10                	adc    %dl,(%rax)
ffff800000105ea6:	10 10                	adc    %dl,(%rax)
ffff800000105ea8:	10 10                	adc    %dl,(%rax)
ffff800000105eaa:	10 10                	adc    %dl,(%rax)
ffff800000105eac:	10 10                	adc    %dl,(%rax)
ffff800000105eae:	10 10                	adc    %dl,(%rax)
ffff800000105eb0:	00 60 10             	add    %ah,0x10(%rax)
ffff800000105eb3:	08 08                	or     %cl,(%rax)
ffff800000105eb5:	08 08                	or     %cl,(%rax)
ffff800000105eb7:	06                   	(bad)
ffff800000105eb8:	08 08                	or     %cl,(%rax)
ffff800000105eba:	08 08                	or     %cl,(%rax)
ffff800000105ebc:	10 60 00             	adc    %ah,0x0(%rax)
ffff800000105ebf:	00 00                	add    %al,(%rax)
ffff800000105ec1:	72 8c                	jb     ffff800000105e4f <font_ascii+0x76f>
	...

Disassembly of section .eh_frame:

ffff8000001066e0 <.eh_frame>:
ffff8000001066e0:	14 00                	adc    $0x0,%al
ffff8000001066e2:	00 00                	add    %al,(%rax)
ffff8000001066e4:	00 00                	add    %al,(%rax)
ffff8000001066e6:	00 00                	add    %al,(%rax)
ffff8000001066e8:	01 7a 52             	add    %edi,0x52(%rdx)
ffff8000001066eb:	00 01                	add    %al,(%rcx)
ffff8000001066ed:	78 10                	js     ffff8000001066ff <_edata+0x1f>
ffff8000001066ef:	01 1b                	add    %ebx,(%rbx)
ffff8000001066f1:	0c 07                	or     $0x7,%al
ffff8000001066f3:	08 90 01 00 00 1c    	or     %dl,0x1c000001(%rax)
ffff8000001066f9:	00 00                	add    %al,(%rax)
ffff8000001066fb:	00 1c 00             	add    %bl,(%rax,%rax,1)
ffff8000001066fe:	00 00                	add    %al,(%rax)
ffff800000106700:	00 d9                	add    %bl,%cl
ffff800000106702:	ff                   	(bad)
ffff800000106703:	ff b4 03 00 00 00 41 	push   0x41000000(%rbx,%rax,1)
ffff80000010670a:	0e                   	(bad)
ffff80000010670b:	10 86 02 43 0d 06    	adc    %al,0x60d4302(%rsi)
ffff800000106711:	00 00                	add    %al,(%rax)
ffff800000106713:	00 00                	add    %al,(%rax)
ffff800000106715:	00 00                	add    %al,(%rax)
ffff800000106717:	00 1c 00             	add    %bl,(%rax,%rax,1)
ffff80000010671a:	00 00                	add    %al,(%rax)
ffff80000010671c:	3c 00                	cmp    $0x0,%al
ffff80000010671e:	00 00                	add    %al,(%rax)
ffff800000106720:	94                   	xchg   %eax,%esp
ffff800000106721:	dc ff                	fdivr  %st,%st(7)
ffff800000106723:	ff 56 00             	call   *0x0(%rsi)
ffff800000106726:	00 00                	add    %al,(%rax)
ffff800000106728:	00 41 0e             	add    %al,0xe(%rcx)
ffff80000010672b:	10 86 02 43 0d 06    	adc    %al,0x60d4302(%rsi)
ffff800000106731:	02 51 0c             	add    0xc(%rcx),%dl
ffff800000106734:	07                   	(bad)
ffff800000106735:	08 00                	or     %al,(%rax)
ffff800000106737:	00 1c 00             	add    %bl,(%rax,%rax,1)
ffff80000010673a:	00 00                	add    %al,(%rax)
ffff80000010673c:	5c                   	pop    %rsp
ffff80000010673d:	00 00                	add    %al,(%rax)
ffff80000010673f:	00 ca                	add    %cl,%dl
ffff800000106741:	dc ff                	fdivr  %st,%st(7)
ffff800000106743:	ff                   	(bad)
ffff800000106744:	79 01                	jns    ffff800000106747 <_edata+0x67>
ffff800000106746:	00 00                	add    %al,(%rax)
ffff800000106748:	00 41 0e             	add    %al,0xe(%rcx)
ffff80000010674b:	10 86 02 43 0d 06    	adc    %al,0x60d4302(%rsi)
ffff800000106751:	03 74 01 0c          	add    0xc(%rcx,%rax,1),%esi
ffff800000106755:	07                   	(bad)
ffff800000106756:	08 00                	or     %al,(%rax)

Disassembly of section .comment:

0000000000000000 <.comment>:
   0:	47                   	rex.RXB
   1:	43                   	rex.XB
   2:	43 3a 20             	rex.XB cmp (%r8),%spl
   5:	28 47 4e             	sub    %al,0x4e(%rdi)
   8:	55                   	push   %rbp
   9:	29 20                	sub    %esp,(%rax)
   b:	31 36                	xor    %esi,(%rsi)
   d:	2e 32 2e             	cs xor (%rsi),%ch
  10:	30 00                	xor    %al,(%rax)
