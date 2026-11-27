
Etc::Fur::RibbonProcessStage::ApplyClumpingConstraints
00000230  il             r11, 4
00000234  lqd            r31, 0(r3)
00000238  il             r32, 8
0000023c  stqd           r80, var_10(sp)
00000240  ai             r26, r3, 4
00000244  stqd           r83, var_40(sp)
00000248  il             r27, 0xC
0000024c  stqd           r86, var_70(sp)
00000250  ai             r14, r3, 8
00000254  stqd           lr, arg_10(sp)
00000258  ai             r15, r3, 0xC
0000025c  stqd           r81, var_20(sp)
00000260  il             r20, 0x1C
00000264  stqd           r82, var_30(sp)
00000268  il             r19, 0x14
0000026c  stqd           r84, var_50(sp)
00000270  ai             r12, r3, 0x1C
00000274  hbrp
00000278  stqd           r85, var_60(sp)
0000027c  stqd           r87, var_80(sp)
00000280  stqd           r88, var_90(sp)
00000284  stqd           r89, var_A0(sp)
00000288  stqd           r90, var_B0(sp)
0000028c  stqd           r91, var_C0(sp)
00000290  stqd           r92, var_D0(sp)
00000294  stqd           r93, var_E0(sp)
00000298  stqd           r94, var_F0(sp)
0000029c  stqd           r95, var_100(sp)
000002a0  stqd           r96, var_110(sp)
000002a4  stqd           r97, var_120(sp)
000002a8  stqd           r126, var_130(sp)
000002ac  stqd           sp, var_160(sp)
000002b0  ai             sp, sp, -0x160
000002b4  lqx            r25, r3, r11
000002b8  rotqby         r29, r31, r3
000002bc  hbrp
000002c0  lqd            r28, 0x160+var_140(sp)
000002c4  cwd            r30, 0x160+var_160(sp)
000002c8  lqx            r18, r3, r32
000002cc  cwd            r23, 0x160+var_160+4(sp)
000002d0  rotqby         r21, r25, r26
000002d4  lqx            r8, r3, r27
000002d8  shufb          r22, r29, r28, r30
000002dc  cwd            r13, 0x160+var_160+8(sp)
000002e0  rotqby         r16, r18, r14
000002e4  lqd            r24, 0x20(r3)
000002e8  shufb          r17, r21, r22, r23
000002ec  rotqby         r5, r8, r15
000002f0  lqx            r7, r3, r20
000002f4  lqx            r9, r3, r19
000002f8  shufb          r6, r16, r17, r13
000002fc  ai             r4, r5, 4
00000300  rotqby         r80, r24, r3
00000304  ai             r3, r3, 0x14
00000308  stqd           r6, 0x160+var_140(sp)
0000030c  lqx            r2, r5, r11
00000310  rotqby         r83, r7, r12
00000314  rotqby         r86, r9, r3
00000318  rotqby         r10, r2, r4
0000031c  brz            r10, loc_3A0
00000320  il             r41, 0x18
00000324  hbrr           loc_368, loc_38C
00000328  ai             r40, r5, 0x18
0000032c  fsmbi          r7, 0
00000330  ilhu           r35, 0xB9D3
00000334  lqx            r39, r5, r41
00000338  il             r8, 0
0000033c  fsmbi          r9, 0
00000340  iohl           r35, 0x1B0A
00000344  lr             r11, r35
00000348  nop            r127
0000034c  rotqby         r4, r39, r40
00000350  lr             r6, r4
00000354  lqd            r38, 0(r4)
00000358  rotqby         r37, r38, r4
0000035c  lqd            r36, 0(r37)
00000360  rotqby         r34, r36, r37
00000364  ceq            r33, r34, r35
00000368  brz            r33, loc_38C
0000036c  br             loc_1064
00000370  lqd            r46, 0(r6)
00000374  hbrr           loc_39C, loc_370
00000378  rotqby         r45, r46, r6
0000037c  lqd            r44, 0(r45)
00000380  rotqby         r43, r44, r45
00000384  ceq            r42, r43, r11
00000388  brnz           r42, loc_1054
0000038c  ai             r8, r8, 1
00000390  ai             r6, r6, 4
00000394  ceq            r47, r8, r10
00000398  ai             r9, r9, 4
0000039c  brz            r47, loc_370
000003a0  il             r84, 0
000003a4  ai             r3, sp, 0x160+var_140
000003a8  il             r4, 0x150
000003ac  lnop
000003b0  il             r5, 0x10
000003b4  brsl           lr, Et__Mem__FrameAllocator__Allocate
000003b8  nop            r127
000003bc  hbrr           loc_3E0, JobDmaLargeCmd
000003c0  il             r5, 0x150
000003c4  lqd            r24, 0(r86)
000003c8  nop            r127
000003cc  lqr            r6, 0x1A580
000003d0  lr             r85, r3
000003d4  il             r7, 0x40
000003d8  il             r95, 1
000003dc  rotqbyi        r4, r24, 8
000003e0  brsl           lr, JobDmaLargeCmd
000003e4  hbrr           unk_444, Et__Mem__FrameAllocator__GetFreeSizeBytes
000003e8  lqr            r96, 0x1A580
000003ec  shl            r92, r95, r96
000003f0  brsl           r3, sub_3F4
000003f4  ai             r3, r3, 8
000003f8  bid            r3
000003fc  il             r89, 2
00000400  wrch           ch22, r92
00000404  wrch           ch23, r89
00000408  rdch           r2, ch24
0000040c  brsl           r2, unk_410
00000410  ai             r2, r2, 8
00000414  bie            r2
00000418  lqr            r23, 0x1A5A0
0000041c  il             r95, 0x2000
00000420  il             r96, 1
00000424  lnop
00000428  ai             r3, sp, 0x20
0000042c  lr             r92, r83
00000430  a              r82, r83, r80
00000434  ai             r97, r23, 1
00000438  nop            r127
0000043c  stqr           r97, 0x1A5A0
00000440  il             r97, 0x100
00000444  brsl           lr, Et__Mem__FrameAllocator__GetFreeSizeBytes
00000448  ilhu           r22, 0xEC4F
0000044c  lqd            r21, 0x40(r86)
00000450  ilhu           r20, 0x4EC4
00000454  iohl           r22, 0x4EC4
00000458  iohl           r20, 0xEC4F
0000045c  mpyu           r19, r3, r22
00000460  mpyhhu         r14, r3, r22
00000464  lnop
00000468  mpyu           r18, r3, r20
0000046c  rotqbyi        r9, r21, 0xC
00000470  mpyhhu         r17, r3, r20
00000474  ilhu           r12, 0xCCCD
00000478  ilhu           r7, 0xCCCC
0000047c  iohl           r12, 0xCCCC
00000480  shli           r8, r19, 0x10
00000484  shli           r16, r14, 0x10
00000488  rotmi          r13, r19, -0x10
0000048c  rotmi          r4, r14, -0x10
00000490  a              r15, r18, r8
00000494  cg             r5, r18, r8
00000498  cg             r6, r15, r16
0000049c  addx           r5, r17, r13
000004a0  mpyu           r10, r82, r12
000004a4  addx           r6, r5, r4
000004a8  mpyhhu         r2, r82, r12
000004ac  rotmi          r93, r6, -6
000004b0  mpyhhu         r3, r83, r12
000004b4  mpyu           r11, r83, r12
000004b8  iohl           r7, 0xCCCD
000004bc  lnop
000004c0  heqi           lr, r9, 0
000004c4  hbrr           unk_50C, unk_4E8
000004c8  clz            r16, r9
000004cc  clz            r12, r93
000004d0  il             r14, 1
000004d4  fsmbi          r4, 0
000004d8  sf             r16, r12, r16
000004dc  lr             r94, r93
000004e0  shl            r14, r14, r16
000004e4  shl            r12, r9, r16
000004e8  or             r17, r4, r14
000004ec  rotqmbii       r14, r14, -1
000004f0  clgt           r15, r12, r94
000004f4  lnop
000004f8  sf             r16, r12, r94
000004fc  rotqmbii       r12, r12, -1
00000500  selb           r4, r17, r4, r15
00000504  lnop
00000508  selb           r94, r16, r94, r15
0000050c  brnz           r14, loc_4E8
00000510  mpyu           r77, r82, r7
00000514  hbrr           unk_594, Et__Mem__FrameAllocator__Allocate
00000518  mpyu           r79, r83, r7
0000051c  mpyhhu         r73, r82, r7
00000520  mpyhhu         r75, r83, r7
00000524  shli           r88, r11, 0x10
00000528  shli           r78, r10, 0x10
0000052c  shli           r72, r3, 0x10
00000530  rotmi          r76, r11, -0x10
00000534  rotmi          r74, r10, -0x10
00000538  shli           r70, r2, 0x10
0000053c  sf             r68, r94, r93
00000540  rotmi          r67, r3, -0x10
00000544  cg             r66, r79, r88
00000548  a              r71, r79, r88
0000054c  rotmi          r65, r2, -0x10
00000550  cg             r64, r77, r78
00000554  a              r69, r77, r78
00000558  shli           r81, r68, 7
0000055c  addx           r66, r75, r76
00000560  addx           r64, r73, r74
00000564  cg             r63, r71, r72
00000568  cg             r60, r69, r70
0000056c  lr             r4, r81
00000570  shli           r62, r68, 6
00000574  shli           r61, r68, 4
00000578  addx           r63, r66, r67
0000057c  addx           r60, r64, r65
00000580  andi           r94, r63, -4
00000584  a              r87, r61, r62
00000588  andi           r93, r60, -4
0000058c  il             r5, 0x10
00000590  ai             r3, sp, 0x20
00000594  brsl           lr, Et__Mem__FrameAllocator__Allocate
00000598  lr             r5, r81
0000059c  lnop
000005a0  lr             r4, r3
000005a4  lr             r3, r85
000005a8  clgt           r81, r93, r94
000005ac  brsl           lr, Et__StreamBuffer__SetCacheBuffer
000005b0  lr             r3, r85
000005b4  lr             r4, r94
000005b8  lr             r5, r93
000005bc  brsl           lr, Et__StreamBuffer__SetCacheElementRange
000005c0  lr             r4, r87
000005c4  il             r5, 0x10
000005c8  ai             r3, sp, 0x20
000005cc  brsl           lr, Et__Mem__FrameAllocator__Allocate
000005d0  lr             r5, r87
000005d4  lnop
000005d8  lr             r4, r3
000005dc  lr             r3, r84
000005e0  nop            r127
000005e4  brsl           lr, Et__StreamBuffer__SetCacheBuffer
000005e8  lr             r5, r82
000005ec  lr             r3, r84
000005f0  lr             r4, r83
000005f4  lnop
000005f8  ilhu           r82, 0x3F00
000005fc  brsl           lr, Et__StreamBuffer__SetCacheElementRange
00000600  il             r59, 0x2C
00000604  lqd            r58, 0x40(r86)
00000608  ai             r55, r85, 0x2C
0000060c  lnop
00000610  ai             r57, r84, 0x2C
00000614  lqx            r56, r84, r59
00000618  lqx            r54, r85, r59
0000061c  rotqbyi        r53, r58, 0xC
00000620  rotqby         r90, r56, r57
00000624  rotqby         r91, r54, r55
00000628  shli           r51, r53, 6
0000062c  shli           r52, r53, 4
00000630  shli           r88, r53, 7
00000634  lnop
00000638  a              r87, r52, r51
0000063c  brz            r81, unk_F04
00000640  lqd            r25, 0x20(r85)
00000644  rotqby         r80, r25, r85
00000648  clgt           r83, r80, r94
0000064c  brnz           r83, unk_1040
00000650  il             r30, 0x2C
00000654  ai             r29, r85, 0x2C
00000658  lqx            r28, r85, r30
0000065c  rotqby         r13, r28, r29
00000660  a              r27, r80, r13
00000664  clgt           r26, r27, r94
00000668  nop            r127
0000066c  brnz           r26, unk_8D8
00000670  il             r50, 0x3C
00000674  hbrr           unk_6E4, Et__StreamBuffer__CompressCacheBuffer
00000678  il             r49, 0xC
0000067c  lqd            r48, 0x30(r85)
00000680  ai             r45, r85, 0x3C
00000684  lqx            r44, r85, r50
00000688  ai             r43, r85, 0xC
0000068c  lqx            r42, r85, r49
00000690  lqd            r47, 0x10(r85)
00000694  rotqby         r46, r48, r85
00000698  rotqby         r39, r44, r45
0000069c  rotqby         r41, r42, r43
000006a0  rotqby         r35, r47, r85
000006a4  andi           r34, r46, 0x40
000006a8  lqd            r38, 0x10(r39)
000006ac  and            r40, r41, r95
000006b0  ceqi           r36, r40, 0
000006b4  rotqby         r37, r38, r39
000006b8  selb           r81, r37, r35, r36
000006bc  brz            r34, unk_7A0
000006c0  il             r3, 0x28
000006c4  ai             r10, r85, 0x28
000006c8  a              r78, r80, r13
000006cc  lqx            r2, r85, r3
000006d0  lr             r3, r85
000006d4  rotqby         r79, r2, r10
000006d8  sf             r76, r80, r79
000006dc  clgt           r77, r78, r79
000006e0  selb           r83, r13, r76, r77
000006e4  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
000006e8  il             r74, 4
000006ec  lqd            r73, 0x20(r85)
000006f0  il             r75, 0x1C
000006f4  hbrr           unk_74C, JobDmaLargeCmd
000006f8  mpyh           r66, r81, r83
000006fc  lqx            r69, r85, r74
00000700  mpyh           r67, r83, r81
00000704  lqx            r71, r85, r75
00000708  mpyu           r65, r81, r83
0000070c  lqr            r6, 0x1A590
00000710  ai             r70, r85, 4
00000714  lnop
00000718  ai             r72, r85, 0x1C
0000071c  rotqby         r68, r73, r85
00000720  il             r7, 0x20
00000724  rotqby         r59, r69, r70
00000728  rotqby         r3, r71, r72
0000072c  mpyh           r62, r81, r68
00000730  mpyh           r63, r68, r81
00000734  mpyu           r61, r81, r68
00000738  a              r64, r66, r67
0000073c  a              r5, r64, r65
00000740  a              r60, r62, r63
00000744  a              r58, r60, r61
00000748  a              r4, r58, r59
0000074c  brsl           lr, JobDmaLargeCmd
00000750  lqr            r57, 0x1A590
00000754  shl            r56, r96, r57
00000758  brsl           r3, unk_75C
0000075c  ai             r3, r3, 8
00000760  bid            r3
00000764  wrch           ch22, r56
00000768  wrch           ch23, r89
0000076c  rdch           r2, ch24
00000770  brsl           r2, unk_774
00000774  ai             r2, r2, 8
00000778  bie            r2
0000077c  lqr            r54, 0x1A5B0
00000780  il             r55, 0x2C
00000784  lnop
00000788  ai             r52, r85, 0x2C
0000078c  lqx            r51, r85, r55
00000790  ai             r53, r54, 1
00000794  stqr           r53, 0x1A5B0
00000798  nop            r127
0000079c  rotqby         r13, r51, r52
000007a0  il             r39, 0x24
000007a4  lqd            r22, 0x20(r85)
000007a8  ai             r36, r85, 0x24
000007ac  lqd            r38, 0x30(r85)
000007b0  il             r37, 4
000007b4  lqx            r34, r85, r39
000007b8  il             r19, 0x1C
000007bc  cwd            r23, 0(r85)
000007c0  mpyh           r29, r81, r13
000007c4  lqx            r31, r85, r37
000007c8  mpyh           r30, r13, r81
000007cc  mpyu           r26, r81, r13
000007d0  ai             r32, r85, 4
000007d4  shufb          r33, r97, r38, r23
000007d8  ai             r12, r85, 0x1C
000007dc  rotqby         r27, r34, r36
000007e0  il             r7, 0x40
000007e4  rotqby         r8, r31, r32
000007e8  stqd           r33, 0x30(r85)
000007ec  sf             r28, r27, r94
000007f0  a              r5, r29, r30
000007f4  lnop
000007f8  heqi           lr, r13, 0
000007fc  hbrr           unk_844, unk_820
00000800  clz            r16, r13
00000804  clz            r9, r28
00000808  il             r14, 1
0000080c  fsmbi          r18, 0
00000810  sf             r16, r9, r16
00000814  lr             r24, r28
00000818  shl            r14, r14, r16
0000081c  shl            r9, r13, r16
00000820  or             r17, r18, r14
00000824  rotqmbii       r14, r14, -1
00000828  clgt           r15, r9, r24
0000082c  lnop
00000830  sf             r16, r9, r24
00000834  rotqmbii       r9, r9, -1
00000838  selb           r18, r17, r18, r15
0000083c  lnop
00000840  selb           r24, r16, r24, r15
00000844  brnz           r14, loc_820
00000848  a              r25, r27, r28
0000084c  hbrr           unk_884, JobDmaLargeCmd
00000850  a              r5, r5, r26
00000854  sf             r21, r24, r25
00000858  mpyh           r18, r81, r21
0000085c  shufb          r20, r21, r22, r23
00000860  mpyh           r14, r21, r81
00000864  mpyu           r17, r81, r21
00000868  stqd           r20, 0x20(r85)
0000086c  lqx            r15, r85, r19
00000870  lqr            r6, 0x1A580
00000874  a              r16, r18, r14
00000878  a              r4, r16, r17
0000087c  rotqby         r3, r15, r12
00000880  a              r4, r4, r8
00000884  brsl           lr, JobDmaLargeCmd
00000888  hbrr           unk_8C8, Et__StreamBuffer__DecompressCacheBuffer
0000088c  lqr            r6, 0x1A580
00000890  shl            r7, r96, r6
00000894  brsl           r3, unk_898
00000898  ai             r3, r3, 8
0000089c  bid            r3
000008a0  wrch           ch22, r7
000008a4  wrch           ch23, r89
000008a8  rdch           r2, ch24
000008ac  brsl           r2, unk_8B0
000008b0  ai             r2, r2, 8
000008b4  bie            r2
000008b8  lqr            r9, 0x1A5A0
000008bc  lr             r3, r85
000008c0  ai             r11, r9, 1
000008c4  stqr           r11, 0x1A5A0
000008c8  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
000008cc  lqd            r81, 0x20(r85)
000008d0  nop            r127
000008d4  rotqby         r80, r81, r85
000008d8  sf             r53, r80, r94
000008dc  lqd            r60, 0x30(r85)
000008e0  il             r62, 0x1C
000008e4  lqd            r58, 0x10(r85)
000008e8  il             r61, 0x54
000008ec  cwd            r57, 0(r85)
000008f0  ai             r52, r85, 0x1C
000008f4  lqx            r51, r85, r62
000008f8  ai             r50, r85, 0x54
000008fc  lqx            r49, r85, r61
00000900  rotqby         r59, r60, r85
00000904  rotqby         r54, r58, r85
00000908  rotqby         r45, r51, r52
0000090c  ori            r56, r59, 0x80
00000910  mpyh           r47, r53, r54
00000914  rotqby         r41, r49, r50
00000918  mpyh           r48, r54, r53
0000091c  shufb          r13, r56, r60, r57
00000920  mpyu           r35, r53, r54
00000924  stqd           r13, 0x30(r85)
00000928  lqd            r43, 0x20(r84)
0000092c  a              r46, r47, r48
00000930  a              r44, r46, r35
00000934  lnop
00000938  a              r42, r44, r45
0000093c  rotqby         r80, r43, r84
00000940  a              r81, r42, r41
00000944  clgt           r40, r80, r92
00000948  brnz           r40, unk_102C
0000094c  il             r67, 0x2C
00000950  ai             r66, r84, 0x2C
00000954  lqx            r65, r84, r67
00000958  rotqby         r13, r65, r66
0000095c  a              r64, r80, r13
00000960  clgt           r63, r64, r92
00000964  brnz           r63, unk_BD8
00000968  il             r6, 0x3C
0000096c  hbrr           unk_9E4, Et__StreamBuffer__CompressCacheBuffer
00000970  il             r7, 0xC
00000974  lqd            r9, 0x30(r84)
00000978  ai             r2, r84, 0x3C
0000097c  lqx            r10, r84, r6
00000980  ai             r79, r84, 0xC
00000984  lqx            r78, r84, r7
00000988  lqd            r11, 0x10(r84)
0000098c  rotqby         r3, r9, r84
00000990  rotqby         r75, r10, r2
00000994  rotqby         r77, r78, r79
00000998  rotqby         r72, r11, r84
0000099c  andi           r71, r3, 0x40
000009a0  lqd            r74, 0x10(r75)
000009a4  and            r76, r77, r95
000009a8  ceqi           r83, r76, 0
000009ac  rotqby         r73, r74, r75
000009b0  selb           r83, r73, r72, r83
000009b4  brz            r71, unk_AA0
000009b8  il             r42, 0x28
000009bc  lr             r3, r84
000009c0  ai             r41, r84, 0x28
000009c4  lnop
000009c8  a              r38, r80, r13
000009cc  lqx            r40, r84, r42
000009d0  rotqby         r39, r40, r41
000009d4  sf             r36, r80, r39
000009d8  clgt           r37, r38, r39
000009dc  lnop
000009e0  selb           r80, r13, r36, r37
000009e4  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
000009e8  il             r33, 4
000009ec  lqd            r32, 0x20(r84)
000009f0  il             r34, 0x1C
000009f4  hbrr           unk_A4C, JobDmaLargeCmd
000009f8  mpyh           r5, r83, r80
000009fc  lqx            r28, r84, r33
00000a00  mpyh           r26, r80, r83
00000a04  lqx            r30, r84, r34
00000a08  mpyu           r25, r83, r80
00000a0c  lqr            r6, 0x1A590
00000a10  ai             r29, r84, 4
00000a14  lnop
00000a18  ai             r31, r84, 0x1C
00000a1c  rotqby         r27, r32, r84
00000a20  il             r7, 0x20
00000a24  rotqby         r19, r28, r29
00000a28  rotqby         r3, r30, r31
00000a2c  mpyh           r22, r83, r27
00000a30  mpyh           r23, r27, r83
00000a34  mpyu           r21, r83, r27
00000a38  a              r24, r5, r26
00000a3c  a              r5, r24, r25
00000a40  a              r20, r22, r23
00000a44  a              r14, r20, r21
00000a48  a              r4, r14, r19
00000a4c  brsl           lr, JobDmaLargeCmd
00000a50  lqr            r18, 0x1A590
00000a54  shl            r17, r96, r18
00000a58  brsl           r3, unk_A5C
00000a5c  ai             r3, r3, 8
00000a60  bid            r3
00000a64  wrch           ch22, r17
00000a68  wrch           ch23, r89
00000a6c  rdch           r2, ch24
00000a70  brsl           r2, unk_A74
00000a74  ai             r2, r2, 8
00000a78  bie            r2
00000a7c  lqr            r12, 0x1A5B0
00000a80  il             r16, 0x2C
00000a84  lnop
00000a88  ai             r4, r84, 0x2C
00000a8c  lqx            r8, r84, r16
00000a90  ai             r15, r12, 1
00000a94  stqr           r15, 0x1A5B0
00000a98  nop            r127
00000a9c  rotqby         r13, r8, r4
00000aa0  il             r76, 0x24
00000aa4  lqd            r58, 0x20(r84)
00000aa8  ai             r73, r84, 0x24
00000aac  lqd            r75, 0x30(r84)
00000ab0  il             r74, 4
00000ab4  lqx            r71, r84, r76
00000ab8  il             r56, 0x1C
00000abc  cwd            r59, 0(r84)
00000ac0  mpyh           r66, r83, r13
00000ac4  lqx            r68, r84, r74
00000ac8  mpyh           r67, r13, r83
00000acc  mpyu           r63, r83, r13
00000ad0  ai             r69, r84, 4
00000ad4  shufb          r70, r97, r75, r59
00000ad8  ai             r50, r84, 0x1C
00000adc  rotqby         r64, r71, r73
00000ae0  il             r7, 0x40
00000ae4  rotqby         r48, r68, r69
00000ae8  stqd           r70, 0x30(r84)
00000aec  sf             r65, r64, r92
00000af0  a              r62, r66, r67
00000af4  lnop
00000af8  heqi           lr, r13, 0
00000afc  hbrr           unk_B44, unk_B20
00000b00  clz            r16, r13
00000b04  clz            r9, r65
00000b08  il             r14, 1
00000b0c  fsmbi          r18, 0
00000b10  sf             r16, r9, r16
00000b14  lr             r60, r65
00000b18  shl            r14, r14, r16
00000b1c  shl            r9, r13, r16
00000b20  or             r17, r18, r14
00000b24  rotqmbii       r14, r14, -1
00000b28  clgt           r15, r9, r60
00000b2c  lnop
00000b30  sf             r16, r9, r60
00000b34  rotqmbii       r9, r9, -1
00000b38  selb           r18, r17, r18, r15
00000b3c  lnop
00000b40  selb           r60, r16, r60, r15
00000b44  brnz           r14, loc_B20
00000b48  a              r61, r64, r65
00000b4c  hbrr           unk_B84, JobDmaLargeCmd
00000b50  a              r5, r62, r63
00000b54  sf             r54, r60, r61
00000b58  mpyh           r53, r83, r54
00000b5c  shufb          r57, r54, r58, r59
00000b60  mpyh           r55, r54, r83
00000b64  mpyu           r52, r83, r54
00000b68  stqd           r57, 0x20(r84)
00000b6c  lqx            r49, r84, r56
00000b70  lqr            r6, 0x1A580
00000b74  a              r51, r53, r55
00000b78  a              r47, r51, r52
00000b7c  rotqby         r3, r49, r50
00000b80  a              r4, r47, r48
00000b84  brsl           lr, JobDmaLargeCmd
00000b88  hbrr           unk_BC8, Et__StreamBuffer__DecompressCacheBuffer
00000b8c  lqr            r35, 0x1A580
00000b90  shl            r46, r96, r35
00000b94  brsl           r3, unk_B98
00000b98  ai             r3, r3, 8
00000b9c  bid            r3
00000ba0  wrch           ch22, r46
00000ba4  wrch           ch23, r89
00000ba8  rdch           r2, ch24
00000bac  brsl           r2, unk_BB0
00000bb0  ai             r2, r2, 8
00000bb4  bie            r2
00000bb8  lqr            r45, 0x1A5A0
00000bbc  lr             r3, r84
00000bc0  ai             r44, r45, 1
00000bc4  stqr           r44, 0x1A5A0
00000bc8  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
00000bcc  lqd            r43, 0x20(r84)
00000bd0  nop            r127
00000bd4  rotqby         r80, r43, r84
00000bd8  a              r78, r94, r91
00000bdc  lqd            r24, 0x10(r84)
00000be0  sf             r21, r80, r92
00000be4  lqd            r23, 0x30(r84)
00000be8  il             r5, 0x1C
00000bec  cwd            r11, 0(r84)
00000bf0  clgt           r14, r78, r93
00000bf4  sf             r12, r94, r93
00000bf8  ceqi           r13, r14, 0
00000bfc  lqx            r6, r84, r5
00000c00  il             r25, 0x54
00000c04  rotqby         r20, r24, r84
00000c08  selb           r91, r12, r91, r13
00000c0c  rotqby         r19, r23, r84
00000c10  ai             r22, r84, 0x1C
00000c14  lqx            r8, r84, r25
00000c18  shli           r83, r91, 5
00000c1c  mpyh           r15, r20, r21
00000c20  mpyh           r16, r21, r20
00000c24  rotqby         r72, r6, r22
00000c28  mpyu           r4, r20, r21
00000c2c  ori            r7, r19, 0xC0
00000c30  ai             r18, r84, 0x54
00000c34  lnop
00000c38  a              r19, r81, r83
00000c3c  shufb          r9, r7, r23, r11
00000c40  a              r3, r94, r12
00000c44  rotqby         r77, r8, r18
00000c48  a              r2, r15, r16
00000c4c  lnop
00000c50  selb           r20, r3, r78, r13
00000c54  stqd           r9, 0x30(r84)
00000c58  a              r10, r2, r4
00000c5c  clgt           r9, r19, r81
00000c60  a              r94, r72, r10
00000c64  lnop
00000c68  a              r80, r94, r77
00000c6c  brz            r9, unk_EF0
00000c70  lr             r9, r80
00000c74  lqd            r36, 0x40(r86)
00000c78  lr             r8, r81
00000c7c  fsmbi          r17, 0
00000c80  rotqbyi        r18, r36, 0xC
00000c84  brnz           r18, unk_D90
00000c88  br             unk_EE0
00000c8c  lqd            r78, 0x20(r80)
00000c90  lqd            r11, 0x20(r9)
00000c94  fs             r7, r78, r11
00000c98  fm             r77, r7, r7
00000c9c  rotqbyi        r94, r77, 4
00000ca0  rotqbyi        r83, r77, 8
00000ca4  fa             r76, r77, r94
00000ca8  fa             r75, r76, r83
00000cac  shufb          r68, r75, r75, r10
00000cb0  fcgt           r66, r68, r13
00000cb4  frsqest        r74, r68
00000cb8  fi             r70, r68, r74
00000cbc  fm             r73, r70, r70
00000cc0  fm             r71, r70, r14
00000cc4  fnms           r69, r68, r73, r16
00000cc8  fma            r67, r69, r71, r70
00000ccc  fm             r65, r67, r68
00000cd0  selb           r64, r15, r65, r66
00000cd4  fcgt           r63, r64, r12
00000cd8  brnz           r63, unk_FCC
00000cdc  lqd            r7, 0x30(r80)
00000ce0  lqd            r11, 0x30(r9)
00000ce4  fs             r7, r7, r11
00000ce8  fm             r48, r7, r7
00000cec  rotqbyi        r49, r48, 4
00000cf0  rotqbyi        r47, r48, 8
00000cf4  fa             r35, r48, r49
00000cf8  fa             r46, r35, r47
00000cfc  shufb          r40, r46, r46, r10
00000d00  fcgt           r38, r40, r13
00000d04  frsqest        r45, r40
00000d08  fi             r42, r40, r45
00000d0c  fm             r44, r42, r42
00000d10  fm             r43, r42, r14
00000d14  fnms           r41, r40, r44, r16
00000d18  fma            r39, r41, r43, r42
00000d1c  fm             r37, r39, r40
00000d20  selb           r36, r15, r37, r38
00000d24  fcgt           r34, r36, r12
00000d28  brnz           r34, unk_F6C
00000d2c  lqd            r72, 0x40(r80)
00000d30  lqd            r11, 0x40(r9)
00000d34  fs             r7, r72, r11
00000d38  fm             r79, r7, r7
00000d3c  rotqbyi        r3, r79, 4
00000d40  rotqbyi        r78, r79, 8
00000d44  fa             r94, r79, r3
00000d48  fa             r77, r94, r78
00000d4c  shufb          r71, r77, r77, r10
00000d50  fcgt           r69, r71, r13
00000d54  frsqest        r83, r71
00000d58  fi             r74, r71, r83
00000d5c  fm             r76, r74, r74
00000d60  fm             r75, r74, r14
00000d64  fnms           r73, r71, r76, r16
00000d68  fma            r70, r73, r75, r74
00000d6c  fm             r14, r70, r71
00000d70  selb           r16, r15, r14, r69
00000d74  fcgt           r13, r16, r12
00000d78  brnz           r13, unk_E68
00000d7c  ai             r17, r17, 1
00000d80  ai             r9, r9, 0x50
00000d84  clgt           r34, r18, r17
00000d88  ai             r8, r8, 0x80
00000d8c  brz            r34, unk_EE0
00000d90  ila            r10, unk_10203
00000d94  lqd            r43, 0x10(r80)
00000d98  ilhu           r16, 0x3F80
00000d9c  lqd            r11, 0x10(r9)
00000da0  ilhu           r14, 0x3F00
00000da4  hbrr           unk_E04, loc_C8C
00000da8  ilhu           r13, 0x80
00000dac  fsmbi          r15, 0
00000db0  ilhu           r12, 0x3586
00000db4  iohl           r12, 0x37BD
00000db8  fs             r7, r43, r11
00000dbc  fm             r41, r7, r7
00000dc0  rotqbyi        r42, r41, 4
00000dc4  rotqbyi        r40, r41, 8
00000dc8  fa             r39, r41, r42
00000dcc  fa             r38, r39, r40
00000dd0  nop            r127
00000dd4  shufb          r31, r38, r38, r10
00000dd8  fcgt           r29, r31, r13
00000ddc  frsqest        r37, r31
00000de0  fi             r33, r31, r37
00000de4  fm             r36, r33, r33
00000de8  fm             r34, r33, r14
00000dec  fnms           r32, r31, r36, r16
00000df0  fma            r30, r32, r34, r33
00000df4  fm             r28, r30, r31
00000df8  selb           r27, r15, r28, r29
00000dfc  fcgt           r26, r27, r12
00000e00  nop            r127
00000e04  brz            r26, loc_C8C
00000e08  il             r62, 0xC
00000e0c  frest          r57, r27
00000e10  ai             r59, r8, 0xC
00000e14  lqd            r61, 0x10(r8)
00000e18  lqx            r58, r8, r62
00000e1c  hbrr           unk_E64, loc_C8C
00000e20  fi             r55, r27, r57
00000e24  rotqby         r60, r61, r8
00000e28  rotqby         r54, r58, r59
00000e2c  shufb          r48, r60, r60, r10
00000e30  fs             r56, r27, r54
00000e34  fm             r53, r56, r55
00000e38  fnms           r52, r53, r27, r56
00000e3c  fma            r51, r52, r55, r53
00000e40  fm             r50, r51, r82
00000e44  shufb          r49, r50, r50, r10
00000e48  fm             r47, r7, r49
00000e4c  fm             r46, r47, r48
00000e50  fa             r35, r11, r46
00000e54  stqd           r35, 0x10(r9)
00000e58  lqd            r45, 0x10(r80)
00000e5c  fs             r44, r45, r46
00000e60  stqd           r44, 0x10(r80)
00000e64  br             loc_C8C
00000e68  il             r33, 0x6C
00000e6c  frest          r28, r16
00000e70  ai             r31, r8, 0x6C
00000e74  lqd            r32, 0x70(r8)
00000e78  ai             r17, r17, 1
00000e7c  lqx            r30, r8, r33
00000e80  hbrr           unk_ED8, loc_D90
00000e84  fi             r26, r16, r28
00000e88  clgt           r34, r18, r17
00000e8c  rotqby         r5, r32, r8
00000e90  ai             r8, r8, 0x80
00000e94  rotqby         r29, r30, r31
00000e98  shufb          r21, r5, r5, r10
00000e9c  fs             r27, r16, r29
00000ea0  fm             r25, r27, r26
00000ea4  fnms           r24, r25, r16, r27
00000ea8  fma            r23, r24, r26, r25
00000eac  fm             r22, r23, r82
00000eb0  shufb          r6, r22, r22, r10
00000eb4  fm             r2, r7, r6
00000eb8  fm             r12, r2, r21
00000ebc  fa             r4, r11, r12
00000ec0  nop            r127
00000ec4  stqd           r4, 0x40(r9)
00000ec8  ai             r9, r9, 0x50
00000ecc  lqd            r15, 0x40(r80)
00000ed0  fs             r10, r15, r12
00000ed4  stqd           r10, 0x40(r80)
00000ed8  brnz           r34, loc_D90
00000edc  lnop
00000ee0  a              r81, r81, r88
00000ee4  a              r80, r80, r87
00000ee8  clgt           r9, r19, r81
00000eec  brnz           r9, loc_C70
00000ef0  lr             r94, r20
00000ef4  a              r92, r92, r90
00000ef8  clgt           r81, r93, r94
00000efc  nop            r127
00000f00  brnz           r81, loc_640
00000f04  lr             r3, r84
00000f08  brsl           lr, Et__StreamBuffer__WriteBackCache_0
00000f0c  lqd            lr, 0x170(sp)
00000f10  ai             sp, sp, 0x160
00000f14  lqd            r80, -0x10(sp)
00000f18  lqd            r81, -0x20(sp)
00000f1c  lqd            r82, -0x30(sp)
00000f20  hbr            unk_F68, lr
00000f24  lqd            r83, -0x40(sp)
00000f28  lqd            r84, -0x50(sp)
00000f2c  lqd            r85, -0x60(sp)
00000f30  lqd            r86, -0x70(sp)
00000f34  lqd            r87, -0x80(sp)
00000f38  lqd            r88, -0x90(sp)
00000f3c  lqd            r89, -0xA0(sp)
00000f40  lqd            r90, -0xB0(sp)
00000f44  lqd            r91, -0xC0(sp)
00000f48  lqd            r92, -0xD0(sp)
00000f4c  lqd            r93, -0xE0(sp)
00000f50  lqd            r94, -0xF0(sp)
00000f54  lqd            r95, -0x100(sp)
00000f58  lqd            r96, -0x110(sp)
00000f5c  lqd            r97, -0x120(sp)
00000f60  lqd            r126, -0x130(sp)
00000f64  nop            r127
00000f68  bi             lr
00000f6c  il             r68, 0x4C
00000f70  frest          r62, r36
00000f74  ai             r65, r8, 0x4C
00000f78  lqd            r67, 0x50(r8)
00000f7c  lqx            r64, r8, r68
00000f80  hbrr           unk_FC8, loc_D2C
00000f84  fi             r60, r36, r62
00000f88  rotqby         r66, r67, r8
00000f8c  rotqby         r63, r64, r65
00000f90  shufb          r55, r66, r66, r10
00000f94  fs             r61, r36, r63
00000f98  fm             r59, r61, r60
00000f9c  fnms           r58, r59, r36, r61
00000fa0  fma            r54, r58, r60, r59
00000fa4  fm             r57, r54, r82
00000fa8  shufb          r56, r57, r57, r10
00000fac  fm             r53, r7, r56
00000fb0  fm             r51, r53, r55
00000fb4  fa             r52, r11, r51
00000fb8  stqd           r52, 0x30(r9)
00000fbc  lqd            r50, 0x30(r80)
00000fc0  fs             r11, r50, r51
00000fc4  stqd           r11, 0x30(r80)
00000fc8  br             loc_D2C
00000fcc  il             r33, 0x2C
00000fd0  frest          r28, r64
00000fd4  ai             r31, r8, 0x2C
00000fd8  lqd            r32, 0x30(r8)
00000fdc  lqx            r30, r8, r33
00000fe0  hbrr           unk_1028, loc_CDC
00000fe4  fi             r26, r64, r28
00000fe8  rotqby         r5, r32, r8
00000fec  rotqby         r29, r30, r31
00000ff0  shufb          r21, r5, r5, r10
00000ff4  fs             r27, r64, r29
00000ff8  fm             r25, r27, r26
00000ffc  fnms           r24, r25, r64, r27
00001000  fma            r23, r24, r26, r25
00001004  fm             r22, r23, r82
00001008  shufb          r6, r22, r22, r10
0000100c  fm             r2, r7, r6
00001010  fm             r72, r2, r21
00001014  fa             r4, r11, r72
00001018  stqd           r4, 0x20(r9)
0000101c  lqd            r3, 0x20(r80)
00001020  fs             r79, r3, r72
00001024  stqd           r79, 0x20(r80)
00001028  br             loc_CDC
0000102c  il             r70, 0x2C
00001030  ai             r69, r84, 0x2C
00001034  lqx            r68, r84, r70
00001038  rotqby         r13, r68, r69
0000103c  br             loc_968
00001040  il             r33, 0x2C
00001044  ai             r32, r85, 0x2C
00001048  lqx            r31, r85, r33
0000104c  rotqby         r13, r31, r32
00001050  br             loc_670
00001054  ceqi           r48, r8, -1
00001058  brnz           r48, loc_3A0
0000105c  lr             r7, r9
00001060  lnop
00001064  a              r50, r7, r4
00001068  lqx            r49, r7, r4
0000106c  rotqby         r84, r49, r50
00001070  br             loc_3A4
00001074  lnop

Etc::Fur::RibbonProcessStage::ApplyPositionConstraintsWithMass
00001078  il             r33, -0x320
0000107c  lqd            r31, 0(r3)
00001080  il             r11, 4
00001084  stqd           r85, var_60(sp)
00001088  il             r32, 8
0000108c  stqd           r86, var_70(sp)
00001090  ai             r26, r3, 4
00001094  stqd           r122, var_2B0(sp)
00001098  il             r27, 0xC
0000109c  stqd           lr, arg_10(sp)
000010a0  ai             r14, r3, 8
000010a4  stqd           r80, var_10(sp)
000010a8  ai             r15, r3, 0xC
000010ac  stqd           r81, var_20(sp)
000010b0  il             r20, 0x1C
000010b4  stqd           r82, var_30(sp)
000010b8  il             r19, 0x14
000010bc  hbrp
000010c0  ai             r12, r3, 0x1C
000010c4  stqd           r83, var_40(sp)
000010c8  stqd           r84, var_50(sp)
000010cc  stqd           r87, var_80(sp)
000010d0  stqd           r88, var_90(sp)
000010d4  stqd           r89, var_A0(sp)
000010d8  stqd           r90, var_B0(sp)
000010dc  stqd           r91, var_C0(sp)
000010e0  stqd           r92, var_D0(sp)
000010e4  stqd           r93, var_E0(sp)
000010e8  stqd           r94, var_F0(sp)
000010ec  stqd           r95, var_100(sp)
000010f0  stqd           r96, var_110(sp)
000010f4  stqd           r97, var_120(sp)
000010f8  stqd           r98, var_130(sp)
000010fc  stqd           r99, var_140(sp)
00001100  stqd           r100, var_150(sp)
00001104  hbrp
00001108  stqd           r101, var_160(sp)
0000110c  stqd           r102, var_170(sp)
00001110  stqd           r103, var_180(sp)
00001114  stqd           r104, var_190(sp)
00001118  stqd           r105, var_1A0(sp)
0000111c  stqd           r106, var_1B0(sp)
00001120  stqd           r107, var_1C0(sp)
00001124  stqd           r108, var_1D0(sp)
00001128  stqd           r109, var_1E0(sp)
0000112c  stqd           r110, var_1F0(sp)
00001130  stqd           r111, var_200(sp)
00001134  stqd           r112, var_210(sp)
00001138  stqd           r113, var_220(sp)
0000113c  stqd           r114, var_230(sp)
00001140  stqd           r115, var_240(sp)
00001144  stqd           r116, var_250(sp)
00001148  hbrp
0000114c  stqd           r117, var_260(sp)
00001150  stqd           r118, var_270(sp)
00001154  stqd           r119, var_280(sp)
00001158  stqd           r120, var_290(sp)
0000115c  stqd           r121, var_2A0(sp)
00001160  stqd           r123, var_2C0(sp)
00001164  stqd           r124, var_2D0(sp)
00001168  stqd           r125, var_2E0(sp)
0000116c  stqd           r126, var_2F0(sp)
00001170  nop            r127
00001174  stqd           sp, var_320(sp)
00001178  a              sp, sp, r33
0000117c  lqx            r25, r3, r11
00001180  rotqby         r29, r31, r3
00001184  lqd            r28, arg_20(sp)
00001188  cwd            r30, arg_0(sp)
0000118c  lqx            r18, r3, r32
00001190  cwd            r23, arg_0+4(sp)
00001194  rotqby         r21, r25, r26
00001198  lqx            r8, r3, r27
0000119c  shufb          r22, r29, r28, r30
000011a0  cwd            r13, arg_0+8(sp)
000011a4  rotqby         r16, r18, r14
000011a8  lqd            r24, 0x20(r3)
000011ac  shufb          r17, r21, r22, r23
000011b0  rotqby         r5, r8, r15
000011b4  lqx            r7, r3, r20
000011b8  lqx            r10, r3, r19
000011bc  shufb          r6, r16, r17, r13
000011c0  ai             r4, r5, 4
000011c4  rotqby         r122, r24, r3
000011c8  ai             r3, r3, 0x14
000011cc  stqd           r6, arg_20(sp)
000011d0  lqx            r2, r5, r11
000011d4  rotqby         r86, r7, r12
000011d8  rotqby         r85, r10, r3
000011dc  rotqby         r9, r2, r4
000011e0  nop            r127
000011e4  brz            r9, loc_26F0
000011e8  il             r42, 0x18
000011ec  hbrr           loc_1230, loc_1254
000011f0  ai             r41, r5, 0x18
000011f4  fsmbi          r7, 0
000011f8  ilhu           r36, 0xB9D3
000011fc  lqx            r40, r5, r42
00001200  il             r8, 0
00001204  fsmbi          r10, 0
00001208  iohl           r36, 0x1B0A
0000120c  lr             r11, r36
00001210  nop            r127
00001214  rotqby         r6, r40, r41
00001218  lr             r4, r6
0000121c  lqd            r39, 0(r6)
00001220  rotqby         r38, r39, r6
00001224  lqd            r37, 0(r38)
00001228  rotqby         r35, r37, r38
0000122c  ceq            r34, r35, r36
00001230  brz            r34, loc_1254
00001234  br             loc_2748
00001238  lqd            r47, 0(r4)
0000123c  hbrr           loc_1264, loc_1238
00001240  rotqby         r46, r47, r4
00001244  lqd            r45, 0(r46)
00001248  rotqby         r44, r45, r46
0000124c  ceq            r43, r44, r11
00001250  brnz           r43, loc_2738
00001254  ai             r8, r8, 1
00001258  ai             r4, r4, 4
0000125c  ceq            r48, r9, r8
00001260  ai             r10, r10, 4
00001264  brz            r48, loc_1238
00001268  il             r111, 0
0000126c  brnz           r9, loc_2758
00001270  il             r110, 0
00001274  ai             r3, sp, arg_20
00001278  il             r4, 0x150
0000127c  lnop
00001280  il             r5, 0x10
00001284  brsl           lr, Et__Mem__FrameAllocator__Allocate
00001288  nop            r127
0000128c  hbrr           loc_12B4, JobDmaLargeCmd
00001290  il             r5, 0x150
00001294  lqd            r24, 0(r85)
00001298  nop            r127
0000129c  lqr            r6, 0x1A580
000012a0  nop            r127
000012a4  lr             r109, r3
000012a8  il             r7, 0x40
000012ac  rotqbyi        r4, r24, 4
000012b0  nop            r127
000012b4  brsl           lr, JobDmaLargeCmd
000012b8  il             r22, 1
000012bc  hbrr           unk_131C, Et__Mem__FrameAllocator__GetFreeSizeBytes
000012c0  lqr            r23, 0x1A580
000012c4  shl            r21, r22, r23
000012c8  brsl           r3, sub_12CC
000012cc  ai             r3, r3, 8
000012d0  bid            r3
000012d4  il             r118, 2
000012d8  wrch           ch22, r21
000012dc  wrch           ch23, r118
000012e0  rdch           r2, ch24
000012e4  brsl           r2, unk_12E8
000012e8  ai             r2, r2, 8
000012ec  bie            r2
000012f0  lqr            r20, 0x1A5A0
000012f4  ilhu           r119, 0xCCCD
000012f8  ilhu           r83, 0xCCCC
000012fc  iohl           r119, 0xCCCC
00001300  ai             r3, sp, 0x20
00001304  iohl           r83, 0xCCCD
00001308  ai             r115, r20, 1
0000130c  a              r84, r86, r122
00001310  mpyhhu         r82, r86, r119
00001314  stqr           r115, 0x1A5A0
00001318  mpyu           r117, r84, r83
0000131c  brsl           lr, Et__Mem__FrameAllocator__GetFreeSizeBytes
00001320  il             r5, 0x10
00001324  hbrr           unk_139C, Et__Mem__FrameAllocator__Allocate
00001328  mpyu           r19, r3, r119
0000132c  lr             r115, r86
00001330  mpyhhu         r14, r3, r119
00001334  mpyu           r13, r3, r83
00001338  mpyhhu         r125, r3, r83
0000133c  ai             r3, sp, 0x20
00001340  shli           r113, r82, 0x10
00001344  rotmi          r82, r82, -0x10
00001348  shli           r18, r19, 0x10
0000134c  shli           r124, r14, 0x10
00001350  rotmi          r17, r19, -0x10
00001354  rotmi          r101, r14, -0x10
00001358  a              r102, r13, r18
0000135c  cg             r100, r13, r18
00001360  cg             r98, r102, r124
00001364  addx           r100, r125, r17
00001368  il             r123, 0x2000
0000136c  addx           r98, r100, r101
00001370  il             r124, 1
00001374  rotmi          r97, r98, -8
00001378  il             r125, 0x100
0000137c  andi           r96, r97, -4
00001380  shli           r93, r96, 5
00001384  shli           r94, r96, 7
00001388  shli           r92, r96, 6
0000138c  shli           r91, r96, 4
00001390  a              r90, r93, r94
00001394  lnop
00001398  lr             r4, r90
0000139c  brsl           lr, Et__Mem__FrameAllocator__Allocate
000013a0  a              r89, r91, r92
000013a4  lr             r5, r90
000013a8  lr             r4, r3
000013ac  lr             r3, r109
000013b0  nop            r127
000013b4  brsl           lr, Et__StreamBuffer__SetCacheBuffer
000013b8  lr             r5, r84
000013bc  lr             r4, r86
000013c0  lr             r3, r109
000013c4  brsl           lr, Et__StreamBuffer__SetCacheElementRange
000013c8  lr             r4, r89
000013cc  il             r5, 0x10
000013d0  ai             r3, sp, 0x20
000013d4  brsl           lr, Et__Mem__FrameAllocator__Allocate
000013d8  lr             r5, r89
000013dc  lnop
000013e0  lr             r4, r3
000013e4  lr             r3, r111
000013e8  nop            r127
000013ec  brsl           lr, Et__StreamBuffer__SetCacheBuffer
000013f0  lr             r4, r86
000013f4  lr             r5, r84
000013f8  lr             r3, r111
000013fc  brsl           lr, Et__StreamBuffer__SetCacheElementRange
00001400  lr             r4, r89
00001404  il             r5, 0x10
00001408  ai             r3, sp, 0x20
0000140c  brsl           lr, Et__Mem__FrameAllocator__Allocate
00001410  lr             r5, r89
00001414  lnop
00001418  lr             r4, r3
0000141c  lr             r3, r110
00001420  nop            r127
00001424  brsl           lr, Et__StreamBuffer__SetCacheBuffer
00001428  lr             r4, r86
0000142c  lr             r5, r84
00001430  lr             r3, r110
00001434  brsl           lr, Et__StreamBuffer__SetCacheElementRange
00001438  mpyu           r9, r86, r119
0000143c  lqd            r3, 0x20(r85)
00001440  mpyu           r10, r84, r119
00001444  lqr            r93, xmmword_19D80
00001448  mpyhhu         r11, r84, r119
0000144c  lqr            r94, xmmword_19DB0
00001450  mpyu           r4, r86, r83
00001454  lqr            r92, xmmword_19DE0
00001458  mpyhhu         r84, r84, r83
0000145c  lqr            r102, xmmword_19E10
00001460  mpyhhu         r83, r86, r83
00001464  lqr            r89, xmmword_19D90
00001468  il             r79, 0x2C
0000146c  lqr            r90, xmmword_19DC0
00001470  shli           r12, r9, 0x10
00001474  lqr            r91, xmmword_19DF0
00001478  shli           r121, r10, 0x10
0000147c  hbrp
00001480  rotmi          r116, r9, -0x10
00001484  lqr            r101, xmmword_19E20
00001488  rotmi          r114, r10, -0x10
0000148c  shufb          r16, r3, r3, r93
00001490  shli           r103, r11, 0x10
00001494  shufb          r15, r3, r3, r94
00001498  a              r81, r117, r121
0000149c  shufb          r8, r3, r3, r92
000014a0  cg             r77, r117, r121
000014a4  shufb          r5, r3, r3, r102
000014a8  rotmi          r78, r11, -0x10
000014ac  lqr            r96, xmmword_19DA0
000014b0  cg             r80, r4, r12
000014b4  lqr            r97, xmmword_19DD0
000014b8  a              r112, r4, r12
000014bc  lqr            r98, xmmword_19E00
000014c0  cg             r75, r81, r103
000014c4  lqr            r2, xmmword_19E30
000014c8  cg             r76, r112, r113
000014cc  lqx            r71, r111, r79
000014d0  addx           r80, r83, r116
000014d4  lqx            r73, r109, r79
000014d8  addx           r77, r84, r114
000014dc  lqr            r85, xmmword_19A90
000014e0  addx           r76, r80, r82
000014e4  shufb          r87, r16, r3, r89
000014e8  addx           r75, r77, r78
000014ec  shufb          r88, r15, r3, r90
000014f0  rotmi          r69, r76, -2
000014f4  shufb          r7, r8, r3, r91
000014f8  rotmi          r67, r75, -2
000014fc  shufb          r95, r5, r3, r101
00001500  ai             r74, r109, 0x2C
00001504  shufb          r87, r87, r3, r96
00001508  ai             r72, r111, 0x2C
0000150c  shufb          r88, r88, r3, r97
00001510  shli           r70, r69, 2
00001514  shufb          r86, r7, r3, r98
00001518  shli           r68, r67, 2
0000151c  shufb          r95, r95, r3, r2
00001520  lr             r100, r85
00001524  rotqby         r120, r73, r74
00001528  rotqby         r119, r71, r72
0000152c  a              r113, r70, r69
00001530  a              r121, r68, r67
00001534  clgt           r81, r121, r113
00001538  brz            r81, unk_25B0
0000153c  lqd            r26, 0x20(r111)
00001540  rotqby         r112, r26, r111
00001544  clgt           r25, r112, r115
00001548  brnz           r25, unk_2720
0000154c  il             r31, 0x2C
00001550  ai             r30, r111, 0x2C
00001554  lqx            r29, r111, r31
00001558  rotqby         r13, r29, r30
0000155c  a              r28, r112, r13
00001560  clgt           r27, r28, r115
00001564  brnz           r27, unk_17D8
00001568  il             r50, 0x3C
0000156c  hbrr           unk_15E4, Et__StreamBuffer__CompressCacheBuffer
00001570  il             r49, 0xC
00001574  lqd            r48, 0x30(r111)
00001578  ai             r45, r111, 0x3C
0000157c  lqx            r44, r111, r50
00001580  ai             r43, r111, 0xC
00001584  lqx            r42, r111, r49
00001588  lqd            r47, 0x10(r111)
0000158c  rotqby         r46, r48, r111
00001590  rotqby         r6, r44, r45
00001594  rotqby         r41, r42, r43
00001598  rotqby         r36, r47, r111
0000159c  andi           r35, r46, 0x40
000015a0  lqd            r39, 0x10(r6)
000015a4  and            r40, r41, r123
000015a8  ceqi           r37, r40, 0
000015ac  rotqby         r38, r39, r6
000015b0  selb           r81, r38, r36, r37
000015b4  brz            r35, unk_16A0
000015b8  il             r116, 0x28
000015bc  lr             r3, r111
000015c0  ai             r114, r111, 0x28
000015c4  lnop
000015c8  a              r78, r112, r13
000015cc  lqx            r103, r111, r116
000015d0  rotqby         r79, r103, r114
000015d4  sf             r76, r112, r79
000015d8  clgt           r77, r78, r79
000015dc  lnop
000015e0  selb           r80, r13, r76, r77
000015e4  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
000015e8  il             r74, 4
000015ec  lqd            r73, 0x20(r111)
000015f0  il             r75, 0x1C
000015f4  hbrr           unk_164C, JobDmaLargeCmd
000015f8  mpyh           r66, r81, r80
000015fc  lqx            r69, r111, r74
00001600  mpyh           r67, r80, r81
00001604  lqx            r71, r111, r75
00001608  mpyu           r65, r81, r80
0000160c  lqr            r6, 0x1A590
00001610  ai             r70, r111, 4
00001614  lnop
00001618  ai             r72, r111, 0x1C
0000161c  rotqby         r68, r73, r111
00001620  il             r7, 0x20
00001624  rotqby         r59, r69, r70
00001628  rotqby         r3, r71, r72
0000162c  mpyh           r62, r81, r68
00001630  mpyh           r63, r68, r81
00001634  mpyu           r61, r81, r68
00001638  a              r64, r66, r67
0000163c  a              r5, r64, r65
00001640  a              r60, r62, r63
00001644  a              r58, r60, r61
00001648  a              r4, r58, r59
0000164c  brsl           lr, JobDmaLargeCmd
00001650  lqr            r57, 0x1A590
00001654  shl            r56, r124, r57
00001658  brsl           r3, unk_165C
0000165c  ai             r3, r3, 8
00001660  bid            r3
00001664  wrch           ch22, r56
00001668  wrch           ch23, r118
0000166c  rdch           r2, ch24
00001670  brsl           r2, unk_1674
00001674  ai             r2, r2, 8
00001678  bie            r2
0000167c  lqr            r54, 0x1A5B0
00001680  il             r55, 0x2C
00001684  lnop
00001688  ai             r52, r111, 0x2C
0000168c  lqx            r51, r111, r55
00001690  ai             r53, r54, 1
00001694  stqr           r53, 0x1A5B0
00001698  nop            r127
0000169c  rotqby         r13, r51, r52
000016a0  il             r35, 0x24
000016a4  lqd            r20, 0x20(r111)
000016a8  ai             r7, r111, 0x24
000016ac  lqd            r34, 0x30(r111)
000016b0  il             r33, 4
000016b4  lqx            r32, r111, r35
000016b8  mpyh           r27, r81, r13
000016bc  cwd            r21, 0(r111)
000016c0  mpyh           r28, r13, r81
000016c4  lqx            r29, r111, r33
000016c8  mpyu           r24, r81, r13
000016cc  ai             r30, r111, 4
000016d0  ai             r19, r111, 0x1C
000016d4  shufb          r31, r125, r34, r21
000016d8  rotqby         r25, r32, r7
000016dc  il             r7, 0x40
000016e0  nop            r127
000016e4  rotqby         r8, r29, r30
000016e8  a              r5, r27, r28
000016ec  stqd           r31, 0x30(r111)
000016f0  sf             r26, r25, r115
000016f4  a              r5, r5, r24
000016f8  heqi           lr, r13, 0
000016fc  hbrr           unk_1744, unk_1720
00001700  clz            r17, r13
00001704  clz            r14, r26
00001708  il             r15, 1
0000170c  fsmbi          r9, 0
00001710  sf             r17, r14, r17
00001714  lr             r22, r26
00001718  shl            r15, r15, r17
0000171c  shl            r14, r13, r17
00001720  or             r18, r9, r15
00001724  rotqmbii       r15, r15, -1
00001728  clgt           r16, r14, r22
0000172c  lnop
00001730  sf             r17, r14, r22
00001734  rotqmbii       r14, r14, -1
00001738  selb           r9, r18, r9, r16
0000173c  lnop
00001740  selb           r22, r17, r22, r16
00001744  brnz           r15, loc_1720
00001748  a              r23, r25, r26
0000174c  hbrr           unk_1784, JobDmaLargeCmd
00001750  il             r17, 0x1C
00001754  sf             r14, r22, r23
00001758  mpyh           r16, r81, r14
0000175c  shufb          r18, r14, r20, r21
00001760  mpyh           r9, r14, r81
00001764  mpyu           r10, r81, r14
00001768  stqd           r18, 0x20(r111)
0000176c  lqx            r3, r111, r17
00001770  lqr            r6, 0x1A580
00001774  a              r15, r16, r9
00001778  a              r2, r15, r10
0000177c  rotqby         r3, r3, r19
00001780  a              r4, r2, r8
00001784  brsl           lr, JobDmaLargeCmd
00001788  hbrr           unk_17C8, Et__StreamBuffer__DecompressCacheBuffer
0000178c  lqr            r11, 0x1A580
00001790  shl            r12, r124, r11
00001794  brsl           r3, unk_1798
00001798  ai             r3, r3, 8
0000179c  bid            r3
000017a0  wrch           ch22, r12
000017a4  wrch           ch23, r118
000017a8  rdch           r2, ch24
000017ac  brsl           r2, unk_17B0
000017b0  ai             r2, r2, 8
000017b4  bie            r2
000017b8  lqr            r4, 0x1A5A0
000017bc  lr             r3, r111
000017c0  ai             r117, r4, 1
000017c4  stqr           r117, 0x1A5A0
000017c8  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
000017cc  lqd            r81, 0x20(r111)
000017d0  nop            r127
000017d4  rotqby         r112, r81, r111
000017d8  il             r49, 0x1C
000017dc  lqd            r47, 0x30(r111)
000017e0  il             r48, 0x54
000017e4  cwd            r45, 0(r111)
000017e8  ai             r42, r111, 0x1C
000017ec  lqx            r6, r111, r49
000017f0  ai             r41, r111, 0x54
000017f4  lqx            r40, r111, r48
000017f8  lqd            r46, 0x10(r111)
000017fc  rotqby         r36, r47, r111
00001800  rotqby         r116, r6, r42
00001804  rotqby         r117, r40, r41
00001808  ori            r44, r36, 0xC0
0000180c  rotqby         r114, r46, r111
00001810  shufb          r39, r44, r47, r45
00001814  stqd           r39, 0x30(r111)
00001818  lqd            r38, 0x20(r110)
0000181c  rotqby         r80, r38, r110
00001820  clgt           r37, r80, r115
00001824  brnz           r37, unk_270C
00001828  il             r54, 0x2C
0000182c  ai             r53, r110, 0x2C
00001830  lqx            r52, r110, r54
00001834  rotqby         r13, r52, r53
00001838  a              r51, r80, r13
0000183c  clgt           r50, r51, r115
00001840  nop            r127
00001844  brnz           r50, unk_1AB8
00001848  il             r74, 0x3C
0000184c  hbrr           unk_18C4, Et__StreamBuffer__CompressCacheBuffer
00001850  il             r73, 0xC
00001854  lqd            r72, 0x30(r110)
00001858  ai             r69, r110, 0x3C
0000185c  lqx            r68, r110, r74
00001860  ai             r67, r110, 0xC
00001864  lqx            r66, r110, r73
00001868  lqd            r71, 0x10(r110)
0000186c  rotqby         r70, r72, r110
00001870  rotqby         r63, r68, r69
00001874  rotqby         r65, r66, r67
00001878  rotqby         r59, r71, r110
0000187c  andi           r58, r70, 0x40
00001880  lqd            r62, 0x10(r63)
00001884  and            r64, r65, r123
00001888  ceqi           r60, r64, 0
0000188c  rotqby         r61, r62, r63
00001890  selb           r81, r61, r59, r60
00001894  brz            r58, unk_1980
00001898  il             r30, 0x28
0000189c  lr             r3, r110
000018a0  ai             r29, r110, 0x28
000018a4  lnop
000018a8  a              r26, r80, r13
000018ac  lqx            r28, r110, r30
000018b0  rotqby         r27, r28, r29
000018b4  sf             r24, r80, r27
000018b8  clgt           r25, r26, r27
000018bc  lnop
000018c0  selb           r80, r13, r24, r25
000018c4  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
000018c8  il             r23, 4
000018cc  lqd            r22, 0x20(r110)
000018d0  il             r5, 0x1C
000018d4  hbrr           unk_192C, JobDmaLargeCmd
000018d8  mpyh           r18, r81, r80
000018dc  lqx            r20, r110, r23
000018e0  mpyh           r10, r80, r81
000018e4  lqx            r3, r110, r5
000018e8  mpyu           r17, r81, r80
000018ec  lqr            r6, 0x1A590
000018f0  ai             r9, r110, 4
000018f4  lnop
000018f8  ai             r21, r110, 0x1C
000018fc  rotqby         r14, r22, r110
00001900  il             r7, 0x20
00001904  rotqby         r2, r20, r9
00001908  rotqby         r3, r3, r21
0000190c  mpyh           r15, r81, r14
00001910  mpyh           r11, r14, r81
00001914  mpyu           r8, r81, r14
00001918  a              r16, r18, r10
0000191c  a              r5, r16, r17
00001920  a              r19, r15, r11
00001924  a              r12, r19, r8
00001928  a              r4, r12, r2
0000192c  brsl           lr, JobDmaLargeCmd
00001930  lqr            r4, 0x1A590
00001934  shl            r103, r124, r4
00001938  brsl           r3, unk_193C
0000193c  ai             r3, r3, 8
00001940  bid            r3
00001944  wrch           ch22, r103
00001948  wrch           ch23, r118
0000194c  rdch           r2, ch24
00001950  brsl           r2, unk_1954
00001954  ai             r2, r2, 8
00001958  bie            r2
0000195c  lqr            r78, 0x1A5B0
00001960  il             r79, 0x2C
00001964  lnop
00001968  ai             r76, r110, 0x2C
0000196c  lqx            r75, r110, r79
00001970  ai             r77, r78, 1
00001974  stqr           r77, 0x1A5B0
00001978  nop            r127
0000197c  rotqby         r13, r75, r76
00001980  il             r62, 0x24
00001984  lqd            r45, 0x20(r110)
00001988  ai             r58, r110, 0x24
0000198c  lqd            r61, 0x30(r110)
00001990  il             r60, 4
00001994  lqx            r57, r110, r62
00001998  il             r6, 0x1C
0000199c  cwd            r46, 0(r110)
000019a0  mpyh           r52, r81, r13
000019a4  lqx            r54, r110, r60
000019a8  mpyh           r53, r13, r81
000019ac  mpyu           r49, r81, r13
000019b0  ai             r55, r110, 4
000019b4  shufb          r56, r125, r61, r46
000019b8  ai             r38, r110, 0x1C
000019bc  rotqby         r50, r57, r58
000019c0  il             r7, 0x40
000019c4  rotqby         r35, r54, r55
000019c8  stqd           r56, 0x30(r110)
000019cc  sf             r51, r50, r115
000019d0  a              r48, r52, r53
000019d4  lnop
000019d8  heqi           lr, r13, 0
000019dc  hbrr           unk_1A24, unk_1A00
000019e0  clz            r17, r13
000019e4  clz            r14, r51
000019e8  il             r15, 1
000019ec  fsmbi          r9, 0
000019f0  sf             r17, r14, r17
000019f4  lr             r36, r51
000019f8  shl            r15, r15, r17
000019fc  shl            r14, r13, r17
00001a00  or             r18, r9, r15
00001a04  rotqmbii       r15, r15, -1
00001a08  clgt           r16, r14, r36
00001a0c  lnop
00001a10  sf             r17, r14, r36
00001a14  rotqmbii       r14, r14, -1
00001a18  selb           r9, r18, r9, r16
00001a1c  lnop
00001a20  selb           r36, r17, r36, r16
00001a24  brnz           r15, loc_1A00
00001a28  a              r47, r50, r51
00001a2c  hbrr           unk_1A64, JobDmaLargeCmd
00001a30  a              r5, r48, r49
00001a34  sf             r44, r36, r47
00001a38  mpyh           r41, r81, r44
00001a3c  shufb          r43, r44, r45, r46
00001a40  mpyh           r42, r44, r81
00001a44  mpyu           r40, r81, r44
00001a48  stqd           r43, 0x20(r110)
00001a4c  lqx            r37, r110, r6
00001a50  lqr            r6, 0x1A580
00001a54  a              r39, r41, r42
00001a58  a              r34, r39, r40
00001a5c  rotqby         r3, r37, r38
00001a60  a              r4, r34, r35
00001a64  brsl           lr, JobDmaLargeCmd
00001a68  hbrr           unk_1AA8, Et__StreamBuffer__DecompressCacheBuffer
00001a6c  lqr            r33, 0x1A580
00001a70  shl            r7, r124, r33
00001a74  brsl           r3, unk_1A78
00001a78  ai             r3, r3, 8
00001a7c  bid            r3
00001a80  wrch           ch22, r7
00001a84  wrch           ch23, r118
00001a88  rdch           r2, ch24
00001a8c  brsl           r2, unk_1A90
00001a90  ai             r2, r2, 8
00001a94  bie            r2
00001a98  lqr            r32, 0x1A5A0
00001a9c  lr             r3, r110
00001aa0  ai             r31, r32, 1
00001aa4  stqr           r31, 0x1A5A0
00001aa8  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
00001aac  lqd            r81, 0x20(r110)
00001ab0  nop            r127
00001ab4  rotqby         r80, r81, r110
00001ab8  sf             r76, r80, r115
00001abc  lqd            r19, 0x30(r110)
00001ac0  il             r8, 0x1C
00001ac4  lqd            r12, 0x10(r110)
00001ac8  il             r2, 0x54
00001acc  cwd            r103, 0(r110)
00001ad0  ai             r75, r110, 0x1C
00001ad4  lqx            r13, r110, r8
00001ad8  ai             r73, r110, 0x54
00001adc  lqx            r72, r110, r2
00001ae0  rotqby         r4, r19, r110
00001ae4  rotqby         r77, r12, r110
00001ae8  rotqby         r68, r13, r75
00001aec  ori            r79, r4, 0x80
00001af0  mpyh           r59, r76, r77
00001af4  rotqby         r64, r72, r73
00001af8  mpyh           r71, r77, r76
00001afc  shufb          r74, r79, r19, r103
00001b00  mpyu           r70, r76, r77
00001b04  stqd           r74, 0x30(r110)
00001b08  lqd            r66, 0x20(r109)
00001b0c  a              r69, r59, r71
00001b10  a              r67, r69, r70
00001b14  lnop
00001b18  a              r65, r67, r68
00001b1c  rotqby         r80, r66, r109
00001b20  a              r81, r65, r64
00001b24  clgt           r63, r80, r113
00001b28  brnz           r63, unk_26F8
00001b2c  il             r18, 0x2C
00001b30  ai             r17, r109, 0x2C
00001b34  lqx            r16, r109, r18
00001b38  rotqby         r13, r16, r17
00001b3c  a              r11, r80, r13
00001b40  clgt           r15, r11, r113
00001b44  brnz           r15, unk_1DC0
00001b48  il             r33, 0x3C
00001b4c  hbrr           unk_1BC4, Et__StreamBuffer__CompressCacheBuffer
00001b50  il             r7, 0xC
00001b54  lqd            r32, 0x30(r109)
00001b58  ai             r29, r109, 0x3C
00001b5c  lqx            r28, r109, r33
00001b60  ai             r27, r109, 0xC
00001b64  lqx            r26, r109, r7
00001b68  lqd            r31, 0x10(r109)
00001b6c  rotqby         r30, r32, r109
00001b70  rotqby         r24, r28, r29
00001b74  rotqby         r25, r26, r27
00001b78  rotqby         r21, r31, r109
00001b7c  andi           r9, r30, 0x40
00001b80  lqd            r23, 0x10(r24)
00001b84  and            r5, r25, r123
00001b88  ceqi           r3, r5, 0
00001b8c  rotqby         r22, r23, r24
00001b90  selb           r103, r22, r21, r3
00001b94  brz            r9, unk_1C80
00001b98  il             r65, 0x28
00001b9c  lr             r3, r109
00001ba0  ai             r64, r109, 0x28
00001ba4  lnop
00001ba8  a              r61, r80, r13
00001bac  lqx            r63, r109, r65
00001bb0  rotqby         r62, r63, r64
00001bb4  sf             r6, r80, r62
00001bb8  clgt           r60, r61, r62
00001bbc  lnop
00001bc0  selb           r80, r13, r6, r60
00001bc4  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
00001bc8  il             r57, 4
00001bcc  lqd            r56, 0x20(r109)
00001bd0  il             r58, 0x1C
00001bd4  hbrr           unk_1C2C, JobDmaLargeCmd
00001bd8  mpyh           r49, r103, r80
00001bdc  lqx            r52, r109, r57
00001be0  mpyh           r50, r80, r103
00001be4  lqx            r54, r109, r58
00001be8  mpyu           r48, r103, r80
00001bec  lqr            r6, 0x1A590
00001bf0  ai             r53, r109, 4
00001bf4  lnop
00001bf8  ai             r55, r109, 0x1C
00001bfc  rotqby         r51, r56, r109
00001c00  il             r7, 0x20
00001c04  rotqby         r43, r52, r53
00001c08  rotqby         r3, r54, r55
00001c0c  mpyh           r46, r103, r51
00001c10  mpyh           r36, r51, r103
00001c14  mpyu           r45, r103, r51
00001c18  a              r47, r49, r50
00001c1c  a              r5, r47, r48
00001c20  a              r44, r46, r36
00001c24  a              r42, r44, r45
00001c28  a              r4, r42, r43
00001c2c  brsl           lr, JobDmaLargeCmd
00001c30  lqr            r41, 0x1A590
00001c34  shl            r40, r124, r41
00001c38  brsl           r3, unk_1C3C
00001c3c  ai             r3, r3, 8
00001c40  bid            r3
00001c44  wrch           ch22, r40
00001c48  wrch           ch23, r118
00001c4c  rdch           r2, ch24
00001c50  brsl           r2, unk_1C54
00001c54  ai             r2, r2, 8
00001c58  bie            r2
00001c5c  lqr            r38, 0x1A5B0
00001c60  il             r39, 0x2C
00001c64  lnop
00001c68  ai             r35, r109, 0x2C
00001c6c  lqx            r34, r109, r39
00001c70  ai             r37, r38, 1
00001c74  stqr           r37, 0x1A5B0
00001c78  nop            r127
00001c7c  rotqby         r13, r34, r35
00001c80  il             r5, 0x24
00001c84  lqd            r24, 0x30(r109)
00001c88  ai             r22, r109, 0x24
00001c8c  cwd            r11, 0(r109)
00001c90  il             r23, 4
00001c94  lqx            r9, r109, r5
00001c98  mpyh           r16, r103, r13
00001c9c  lqd            r19, 0x20(r109)
00001ca0  mpyh           r17, r13, r103
00001ca4  lqx            r8, r109, r23
00001ca8  ai             r18, r109, 4
00001cac  lnop
00001cb0  il             r79, 0x1C
00001cb4  shufb          r14, r125, r24, r11
00001cb8  mpyu           r10, r103, r13
00001cbc  lnop
00001cc0  ai             r73, r109, 0x1C
00001cc4  rotqby         r3, r9, r22
00001cc8  il             r7, 0x40
00001ccc  stqd           r14, 0x30(r109)
00001cd0  a              r20, r16, r17
00001cd4  rotqby         r71, r8, r18
00001cd8  sf             r2, r3, r113
00001cdc  lnop
00001ce0  heqi           lr, r13, 0
00001ce4  hbrr           unk_1D2C, unk_1D08
00001ce8  clz            r17, r13
00001cec  clz            r14, r2
00001cf0  il             r15, 1
00001cf4  fsmbi          r9, 0
00001cf8  sf             r17, r14, r17
00001cfc  lr             r4, r2
00001d00  shl            r15, r15, r17
00001d04  shl            r14, r13, r17
00001d08  or             r18, r9, r15
00001d0c  rotqmbii       r15, r15, -1
00001d10  clgt           r16, r14, r4
00001d14  lnop
00001d18  sf             r17, r14, r4
00001d1c  rotqmbii       r14, r14, -1
00001d20  selb           r9, r18, r9, r16
00001d24  lnop
00001d28  selb           r4, r17, r4, r16
00001d2c  brnz           r15, loc_1D08
00001d30  a              r5, r20, r10
00001d34  hbrr           unk_1D6C, JobDmaLargeCmd
00001d38  a              r15, r3, r2
00001d3c  sf             r12, r4, r15
00001d40  mpyh           r76, r103, r12
00001d44  shufb          r77, r12, r19, r11
00001d48  mpyh           r78, r12, r103
00001d4c  mpyu           r75, r103, r12
00001d50  stqd           r77, 0x20(r109)
00001d54  lqx            r72, r109, r79
00001d58  lqr            r6, 0x1A580
00001d5c  a              r74, r76, r78
00001d60  a              r59, r74, r75
00001d64  rotqby         r3, r72, r73
00001d68  a              r4, r59, r71
00001d6c  brsl           lr, JobDmaLargeCmd
00001d70  hbrr           unk_1DB0, Et__StreamBuffer__DecompressCacheBuffer
00001d74  lqr            r70, 0x1A580
00001d78  shl            r69, r124, r70
00001d7c  brsl           r3, unk_1D80
00001d80  ai             r3, r3, 8
00001d84  bid            r3
00001d88  wrch           ch22, r69
00001d8c  wrch           ch23, r118
00001d90  rdch           r2, ch24
00001d94  brsl           r2, unk_1D98
00001d98  ai             r2, r2, 8
00001d9c  bie            r2
00001da0  lqr            r68, 0x1A5A0
00001da4  lr             r3, r109
00001da8  ai             r67, r68, 1
00001dac  stqr           r67, 0x1A5A0
00001db0  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
00001db4  lqd            r66, 0x20(r109)
00001db8  nop            r127
00001dbc  rotqby         r80, r66, r109
00001dc0  sf             r48, r80, r113
00001dc4  lqd            r52, 0x10(r109)
00001dc8  il             r53, 0x1C
00001dcc  hbrr           unk_1E84, unk_2594
00001dd0  sf             r47, r112, r115
00001dd4  lqd            r51, 0x30(r109)
00001dd8  il             r50, 0x54
00001ddc  lqx            r46, r109, r53
00001de0  mpyh           r39, r114, r47
00001de4  cwd            r21, 0(r109)
00001de8  mpyh           r13, r47, r114
00001dec  lqx            r7, r109, r50
00001df0  a              r103, r113, r120
00001df4  rotqby         r49, r52, r109
00001df8  mpyu           r35, r114, r47
00001dfc  cwd            r75, 0(sp)
00001e00  ai             r36, r109, 0x1C
00001e04  rotqby         r33, r51, r109
00001e08  clgt           r42, r103, r121
00001e0c  cwd            r74, 4(sp)
00001e10  mpyh           r44, r48, r49
00001e14  rotqby         r38, r46, r36
00001e18  mpyh           r45, r49, r48
00001e1c  cwd            r73, 8(sp)
00001e20  mpyu           r41, r48, r49
00001e24  cwd            r72, 0xC(sp)
00001e28  sf             r27, r113, r121
00001e2c  ceqi           r26, r42, 0
00001e30  ai             r43, r109, 0x54
00001e34  selb           r120, r27, r120, r26
00001e38  a              r34, r39, r13
00001e3c  rotqby         r31, r7, r43
00001e40  a              r40, r44, r45
00001e44  a              r28, r34, r35
00001e48  a              r37, r40, r41
00001e4c  ori            r30, r33, 0x80
00001e50  a              r32, r37, r38
00001e54  shli           r112, r120, 5
00001e58  a              r114, r116, r28
00001e5c  shufb          r25, r30, r51, r21
00001e60  a              r71, r32, r31
00001e64  a              r116, r113, r27
00001e68  ilhu           r76, 0x3586
00001e6c  lnop
00001e70  selb           r78, r116, r103, r26
00001e74  stqd           r25, 0x30(r109)
00001e78  a              r80, r114, r117
00001e7c  a              r77, r71, r112
00001e80  iohl           r76, 0x37BD
00001e84  br             unk_2594
00001e88  il             r58, 0x94
00001e8c  lqd            r7, 0x30(r80)
00001e90  il             r48, 0x34
00001e94  lqd            r116, 0x80(r80)
00001e98  ai             r23, r81, 0x34
00001e9c  lqd            r5, 0x40(r80)
00001ea0  il             r6, 0x44
00001ea4  lqd            r64, 0x90(r80)
00001ea8  il             r12, 0x24
00001eac  lqd            r70, 0xD0(r80)
00001eb0  il             r28, 0x74
00001eb4  lqd            r15, 0xE0(r80)
00001eb8  ai             r33, r81, 0x44
00001ebc  lqd            r26, 0x130(r80)
00001ec0  il             r24, 0x84
00001ec4  shufb          r29, r7, r116, r93
00001ec8  il             r2, 0xD4
00001ecc  lqd            r79, 0x120(r80)
00001ed0  il             r3, 0xE4
00001ed4  shufb          r9, r5, r64, r93
00001ed8  il             r13, 0x124
00001edc  shufb          r18, r7, r116, r94
00001ee0  ai             r34, r81, 0x84
00001ee4  shufb          r41, r29, r70, r89
00001ee8  ai             r25, r81, 0x94
00001eec  shufb          r4, r5, r64, r94
00001ef0  il             r66, 0x134
00001ef4  shufb          r20, r9, r15, r89
00001ef8  ai             r29, r81, 0xD4
00001efc  lqx            r8, r81, r58
00001f00  shufb          r41, r41, r79, r96
00001f04  shufb          r39, r18, r70, r90
00001f08  shufb          r58, r20, r26, r96
00001f0c  shufb          r16, r4, r15, r90
00001f10  nop            r127
00001f14  shufb          r49, r7, r116, r92
00001f18  ai             r116, r81, 0xE4
00001f1c  shufb          r117, r5, r64, r92
00001f20  fs             r18, r58, r41
00001f24  lqx            r67, r81, r48
00001f28  shufb          r16, r16, r26, r97
00001f2c  shufb          r39, r39, r79, r97
00001f30  shufb          r27, r49, r70, r91
00001f34  shufb          r17, r117, r15, r91
00001f38  ai             r70, r81, 0x124
00001f3c  lqx            r21, r81, r6
00001f40  fm             r14, r18, r18
00001f44  rotqby         r30, r67, r23
00001f48  fs             r23, r16, r39
00001f4c  shufb          r79, r27, r79, r98
00001f50  ai             r49, r81, 0x134
00001f54  shufb          r17, r17, r26, r98
00001f58  ai             r26, r81, 0x24
00001f5c  lqx            r50, r81, r24
00001f60  il             r6, 0xC4
00001f64  shufb          r68, r30, r82, r75
00001f68  il             r117, 0x14
00001f6c  lqx            r30, r81, r12
00001f70  il             r15, 0x64
00001f74  lqx            r12, r81, r28
00001f78  fma            r4, r23, r23, r14
00001f7c  rotqby         r11, r21, r33
00001f80  fs             r28, r17, r79
00001f84  lqx            r9, r81, r2
00001f88  il             r2, 0x114
00001f8c  lqx            r24, r81, r3
00001f90  il             r14, 0xB4
00001f94  lqx            r13, r81, r13
00001f98  shufb          r10, r11, r99, r75
00001f9c  rotqby         r48, r8, r25
00001fa0  il             r25, 0x104
00001fa4  rotqby         r65, r50, r34
00001fa8  fma            r11, r28, r28, r4
00001fac  lqx            r66, r81, r66
00001fb0  rotqby         r64, r9, r29
00001fb4  shufb          r5, r48, r10, r74
00001fb8  ai             r48, r81, 0xC4
00001fbc  shufb          r7, r65, r68, r74
00001fc0  ai             r65, r81, 0x74
00001fc4  rotqby         r3, r24, r116
00001fc8  il             r10, 4
00001fcc  rotqby         r82, r13, r70
00001fd0  il             r116, 0x54
00001fd4  frsqest        r34, r11
00001fd8  ai             r13, r81, 0xB4
00001fdc  lqd            r19, 0(r71)
00001fe0  shufb          r67, r64, r7, r73
00001fe4  shufb          r33, r3, r5, r73
00001fe8  fi             r70, r11, r34
00001fec  rotqby         r99, r66, r49
00001ff0  ai             r64, r81, 0x114
00001ff4  lqd            r22, 0xA0(r71)
00001ff8  ai             r66, r81, 0x14
00001ffc  shufb          r82, r82, r67, r72
00002000  ai             r67, r81, 0x64
00002004  rotqbyi        r50, r19, 0xC
00002008  il             r49, 0xA4
0000200c  shufb          r99, r99, r33, r72
00002010  lqd            r69, 0x140(r71)
00002014  lqd            r43, 0x1E0(r71)
00002018  frest          r8, r70
0000201c  fa             r7, r82, r99
00002020  shufb          r21, r50, r104, r75
00002024  rotqbyi        r68, r22, 0xC
00002028  fi             r4, r70, r8
0000202c  rotqbyi        r24, r69, 0xC
00002030  ai             r50, r81, 0x104
00002034  lqd            r38, 0x20(r80)
00002038  ai             r70, r81, 0x54
0000203c  lqd            r40, 0x70(r80)
00002040  shufb          r9, r68, r21, r74
00002044  rotqbyi        r104, r43, 0xC
00002048  il             r21, 0xF4
0000204c  lqd            r51, 0xC0(r80)
00002050  ai             r68, r81, 4
00002054  lqd            r53, 0x110(r80)
00002058  fm             r8, r7, r4
0000205c  shufb          r69, r24, r9, r73
00002060  fcgt           r19, r4, r76
00002064  shufb          r3, r38, r40, r94
00002068  shufb          r5, r38, r40, r93
0000206c  shufb          r22, r38, r40, r92
00002070  shufb          r104, r104, r69, r72
00002074  shufb          r34, r3, r51, r90
00002078  ai             r69, r81, 0xA4
0000207c  frest          r9, r8
00002080  shufb          r33, r5, r51, r89
00002084  fs             r3, r4, r104
00002088  shufb          r40, r22, r51, r91
0000208c  fi             r7, r8, r9
00002090  selb           r22, r85, r99, r19
00002094  rotqby         r11, r30, r26
00002098  selb           r26, r85, r82, r19
0000209c  shufb          r34, r34, r53, r97
000020a0  shufb          r33, r33, r53, r96
000020a4  shufb          r19, r40, r53, r98
000020a8  shufb          r30, r11, r84, r75
000020ac  rotqby         r53, r12, r65
000020b0  fm             r8, r3, r7
000020b4  lqd            r103, 0x10(r80)
000020b8  ai             r84, r21, 0x18C
000020bc  lqd            r55, 0x60(r80)
000020c0  lqd            r46, 0x20(r71)
000020c4  shufb          r5, r53, r30, r74
000020c8  lqx            r29, r81, r2
000020cc  lqx            r6, r81, r6
000020d0  fm             r53, r8, r26
000020d4  lqx            r117, r81, r117
000020d8  lqd            r61, 0x130(r71)
000020dc  lqd            r62, 0x90(r71)
000020e0  lqd            r113, 0x1D0(r71)
000020e4  lqd            r114, 0x270(r71)
000020e8  lqd            r31, 0xC0(r71)
000020ec  fma            r41, r18, r53, r41
000020f0  lqd            r32, 0x160(r71)
000020f4  lqd            r47, 0x200(r71)
000020f8  lqd            r35, 0x40(r71)
000020fc  lqd            r36, 0xE0(r71)
00002100  lqd            r37, 0x180(r71)
00002104  lqd            r52, 0x220(r71)
00002108  lqd            r45, 0x1A0(r71)
0000210c  lqd            r54, 0x240(r71)
00002110  rotqby         r24, r6, r48
00002114  lqd            r63, 0x60(r71)
00002118  shufb          r6, r103, r55, r93
0000211c  shufb          r48, r103, r55, r92
00002120  lqd            r44, 0x100(r71)
00002124  rotqbyi        r51, r46, 0xC
00002128  a              r71, r71, r84
0000212c  rotqby         r84, r29, r64
00002130  shufb          r64, r103, r55, r94
00002134  rotqby         r55, r117, r66
00002138  fma            r117, r23, r53, r39
0000213c  shufb          r9, r24, r5, r73
00002140  shufb          r2, r51, r105, r75
00002144  fm             r51, r8, r22
00002148  shufb          r5, r55, r83, r75
0000214c  fs             r55, r41, r33
00002150  lqx            r15, r81, r15
00002154  lqd            r56, 0xB0(r80)
00002158  rotqbyi        r105, r47, 0xC
0000215c  fnms           r18, r18, r51, r58
00002160  fnms           r23, r23, r51, r16
00002164  lqx            r43, r81, r21
00002168  fma            r47, r28, r53, r79
0000216c  rotqbyi        r21, r31, 0xC
00002170  fnms           r28, r28, r51, r17
00002174  rotqby         r24, r15, r67
00002178  fm             r79, r55, r55
0000217c  shufb          r30, r6, r56, r89
00002180  fs             r51, r117, r34
00002184  shufb          r46, r48, r56, r91
00002188  fm             r3, r87, r18
0000218c  lqx            r25, r81, r25
00002190  fs             r20, r18, r58
00002194  shufb          r31, r24, r5, r74
00002198  fs             r24, r47, r19
0000219c  shufb          r12, r21, r2, r74
000021a0  rotqbyi        r11, r32, 0xC
000021a4  rotqbyi        r32, r35, 0xC
000021a8  fma            r6, r51, r51, r79
000021ac  rotqbyi        r4, r36, 0xC
000021b0  fma            r67, r88, r23, r3
000021b4  rotqby         r83, r25, r50
000021b8  fm             r15, r20, r20
000021bc  shufb          r65, r11, r12, r73
000021c0  fs             r12, r23, r16
000021c4  shufb          r21, r32, r106, r75
000021c8  shufb          r29, r64, r56, r90
000021cc  fs             r64, r28, r17
000021d0  fma            r48, r24, r24, r6
000021d4  shufb          r105, r105, r65, r72
000021d8  shufb          r27, r4, r21, r74
000021dc  shufb          r84, r84, r9, r72
000021e0  fma            r65, r12, r12, r15
000021e4  lqd            r112, 0(r80)
000021e8  lqd            r42, 0x50(r80)
000021ec  lqx            r10, r81, r10
000021f0  fa             r103, r84, r82
000021f4  frsqest        r50, r48
000021f8  lqd            r57, 0x100(r80)
000021fc  lqd            r59, 0xA0(r80)
00002200  fma            r17, r64, r64, r65
00002204  lqx            r14, r81, r14
00002208  fi             r3, r48, r50
0000220c  shufb          r7, r112, r42, r93
00002210  shufb          r8, r112, r42, r94
00002214  shufb          r66, r112, r42, r92
00002218  lqd            r60, 0xF0(r80)
0000221c  lqx            r116, r81, r116
00002220  lqx            r38, r81, r49
00002224  rotqby         r58, r10, r68
00002228  ai             r49, r81, 0xF4
0000222c  frest          r4, r3
00002230  rotqby         r2, r14, r13
00002234  shufb          r25, r66, r59, r91
00002238  shufb          r13, r7, r59, r89
0000223c  fi             r20, r3, r4
00002240  shufb          r14, r8, r59, r90
00002244  shufb          r53, r46, r57, r98
00002248  shufb          r30, r30, r57, r96
0000224c  shufb          r29, r29, r57, r97
00002250  fma            r57, r86, r28, r67
00002254  frsqest        r15, r17
00002258  rotqbyi        r106, r52, 0xC
0000225c  fm             r68, r103, r20
00002260  fcgt           r12, r20, r76
00002264  rotqby         r52, r116, r70
00002268  shufb          r13, r13, r60, r96
0000226c  shufb          r116, r62, r61, r93
00002270  fs             r35, r57, r95
00002274  shufb          r14, r14, r60, r97
00002278  selb           r50, r85, r84, r12
0000227c  shufb          r25, r25, r60, r98
00002280  fi             r60, r17, r15
00002284  rotqby         r16, r38, r69
00002288  frest          r69, r68
0000228c  shufb          r56, r58, r108, r75
00002290  rotqbyi        r22, r37, 0xC
00002294  shufb          r9, r2, r31, r73
00002298  fi             r57, r68, r69
0000229c  shufb          r7, r116, r113, r89
000022a0  fcgt           r37, r35, r85
000022a4  shufb          r36, r52, r56, r74
000022a8  fs             r56, r20, r105
000022ac  shufb          r11, r22, r27, r73
000022b0  selb           r2, r35, r85, r37
000022b4  shufb          r22, r62, r61, r94
000022b8  shufb          r83, r83, r9, r72
000022bc  shufb          r9, r62, r61, r92
000022c0  fnms           r8, r87, r2, r18
000022c4  frest          r61, r60
000022c8  fnms           r64, r86, r2, r28
000022cc  rotqby         r108, r43, r49
000022d0  fm             r48, r56, r57
000022d4  shufb          r43, r7, r114, r96
000022d8  selb           r49, r85, r82, r12
000022dc  rotqbyi        r42, r63, 0xC
000022e0  fi             r52, r60, r61
000022e4  shufb          r10, r22, r113, r90
000022e8  shufb          r31, r16, r36, r73
000022ec  shufb          r106, r106, r11, r72
000022f0  fm             r65, r87, r43
000022f4  shufb          r5, r42, r107, r75
000022f8  fnms           r11, r88, r2, r23
000022fc  shufb          r38, r9, r113, r91
00002300  fa             r79, r83, r84
00002304  shufb          r42, r10, r114, r97
00002308  fm             r16, r48, r50
0000230c  rotqbyi        r112, r45, 0xC
00002310  fa             r100, r100, r52
00002314  rotqbyi        r107, r54, 0xC
00002318  fm             r45, r48, r49
0000231c  shufb          r35, r38, r114, r98
00002320  fma            r54, r88, r42, r65
00002324  rotqbyi        r32, r44, 0xC
00002328  shufb          r108, r108, r31, r72
0000232c  shufb          r59, r8, r11, r102
00002330  shufb          r70, r8, r11, r93
00002334  shufb          r67, r8, r11, r94
00002338  fma            r52, r55, r16, r33
0000233c  shufb          r63, r8, r11, r92
00002340  fma            r50, r51, r16, r34
00002344  shufb          r6, r70, r64, r89
00002348  fnms           r11, r51, r45, r117
0000234c  shufb          r21, r32, r5, r74
00002350  fma            r48, r24, r16, r19
00002354  shufb          r62, r67, r64, r90
00002358  fma            r36, r86, r35, r54
0000235c  shufb          r58, r63, r64, r91
00002360  fnms           r12, r55, r45, r41
00002364  stqd           r6, 0x40(r80)
00002368  fs             r51, r52, r30
0000236c  shufb          r66, r59, r64, r101
00002370  fs             r49, r50, r29
00002374  shufb          r27, r112, r21, r73
00002378  fnms           r18, r24, r45, r47
0000237c  stqd           r58, 0xE0(r80)
00002380  fa             r112, r108, r83
00002384  stqd           r62, 0x90(r80)
00002388  fs             r44, r36, r95
0000238c  stqd           r66, 0x130(r80)
00002390  fs             r36, r48, r53
00002394  shufb          r107, r107, r27, r72
00002398  fm             r37, r51, r51
0000239c  hbrr           unk_2598, loc_1E88
000023a0  fm             r39, r87, r12
000023a4  fcgt           r40, r44, r85
000023a8  fma            r31, r49, r49, r37
000023ac  fma            r32, r88, r11, r39
000023b0  selb           r5, r44, r85, r40
000023b4  fnms           r28, r87, r5, r43
000023b8  fnms           r21, r88, r5, r42
000023bc  fma            r4, r36, r36, r31
000023c0  fma            r3, r86, r18, r32
000023c4  fnms           r22, r86, r5, r35
000023c8  shufb          r27, r28, r21, r102
000023cc  frsqest        r23, r4
000023d0  fs             r20, r3, r95
000023d4  shufb          r26, r28, r21, r93
000023d8  shufb          r116, r28, r21, r94
000023dc  shufb          r9, r28, r21, r92
000023e0  fi             r17, r4, r23
000023e4  shufb          r113, r27, r22, r101
000023e8  shufb          r103, r26, r22, r89
000023ec  shufb          r114, r116, r22, r90
000023f0  fcgt           r2, r20, r85
000023f4  shufb          r15, r9, r22, r91
000023f8  stqd           r113, 0xF0(r80)
000023fc  selb           r8, r20, r85, r2
00002400  nop            r127
00002404  stqd           r103, 0(r80)
00002408  fnms           r67, r86, r8, r18
0000240c  frest          r10, r17
00002410  fnms           r59, r87, r8, r12
00002414  stqd           r15, 0xA0(r80)
00002418  fnms           r19, r88, r8, r11
0000241c  stqd           r114, 0x50(r80)
00002420  fi             r61, r17, r10
00002424  shufb          r70, r59, r19, r102
00002428  shufb          r69, r59, r19, r93
0000242c  shufb          r68, r59, r19, r94
00002430  fm             r58, r79, r61
00002434  shufb          r66, r59, r19, r92
00002438  fs             r56, r61, r106
0000243c  shufb          r65, r70, r67, r101
00002440  fcgt           r60, r61, r76
00002444  shufb          r64, r69, r67, r89
00002448  shufb          r63, r68, r67, r90
0000244c  selb           r55, r85, r83, r60
00002450  selb           r54, r85, r84, r60
00002454  shufb          r62, r66, r67, r91
00002458  frest          r6, r58
0000245c  stqd           r65, 0x120(r80)
00002460  stqd           r64, 0x30(r80)
00002464  stqd           r63, 0x80(r80)
00002468  fi             r57, r58, r6
0000246c  stqd           r62, 0xD0(r80)
00002470  fm             r117, r56, r57
00002474  fm             r7, r117, r55
00002478  fm             r47, r117, r54
0000247c  fma            r18, r51, r7, r30
00002480  fma            r17, r49, r7, r29
00002484  fma            r10, r36, r7, r53
00002488  fnms           r37, r51, r47, r52
0000248c  fnms           r35, r49, r47, r50
00002490  fnms           r34, r36, r47, r48
00002494  fs             r8, r18, r13
00002498  fs             r16, r17, r14
0000249c  fs             r12, r10, r25
000024a0  fm             r46, r87, r37
000024a4  fm             r45, r8, r8
000024a8  fma            r44, r88, r35, r46
000024ac  fma            r43, r16, r16, r45
000024b0  fma            r42, r86, r34, r44
000024b4  fma            r40, r12, r12, r43
000024b8  fs             r38, r42, r95
000024bc  frsqest        r41, r40
000024c0  fcgt           r39, r38, r85
000024c4  fi             r31, r40, r41
000024c8  selb           r33, r38, r85, r39
000024cc  fnms           r28, r87, r33, r37
000024d0  fnms           r21, r88, r33, r35
000024d4  fnms           r113, r86, r33, r34
000024d8  frest          r32, r31
000024dc  shufb          r27, r28, r21, r102
000024e0  fi             r22, r31, r32
000024e4  shufb          r26, r28, r21, r93
000024e8  shufb          r116, r28, r21, r94
000024ec  shufb          r103, r28, r21, r92
000024f0  shufb          r114, r27, r113, r101
000024f4  shufb          r5, r26, r113, r89
000024f8  shufb          r24, r116, r113, r90
000024fc  shufb          r23, r103, r113, r91
00002500  fm             r3, r112, r22
00002504  stqd           r114, 0x110(r80)
00002508  fs             r15, r22, r107
0000250c  stqd           r5, 0x20(r80)
00002510  fcgt           r9, r22, r76
00002514  stqd           r24, 0x70(r80)
00002518  stqd           r23, 0xC0(r80)
0000251c  selb           r4, r85, r83, r9
00002520  frest          r2, r3
00002524  fi             r20, r3, r2
00002528  fm             r11, r15, r20
0000252c  fm             r19, r11, r4
00002530  fnms           r67, r8, r19, r18
00002534  fnms           r66, r16, r19, r17
00002538  fnms           r65, r12, r19, r10
0000253c  fm             r79, r87, r67
00002540  fma            r59, r88, r66, r79
00002544  fma            r70, r86, r65, r59
00002548  fs             r68, r70, r95
0000254c  fcgt           r69, r68, r85
00002550  selb           r64, r68, r85, r69
00002554  fnms           r62, r87, r64, r67
00002558  fnms           r63, r88, r64, r66
0000255c  fnms           r58, r86, r64, r65
00002560  shufb          r61, r62, r63, r102
00002564  shufb          r60, r62, r63, r93
00002568  shufb          r6, r62, r63, r94
0000256c  shufb          r57, r62, r63, r92
00002570  shufb          r56, r61, r58, r101
00002574  shufb          r55, r60, r58, r89
00002578  shufb          r54, r6, r58, r90
0000257c  shufb          r117, r57, r58, r91
00002580  stqd           r56, 0x100(r80)
00002584  stqd           r55, 0x10(r80)
00002588  stqd           r54, 0x60(r80)
0000258c  stqd           r117, 0xB0(r80)
00002590  ai             r80, r80, 0x140
00002594  clgt           r114, r77, r71
00002598  brnz           r114, loc_1E88
0000259c  lr             r113, r78
000025a0  a              r115, r115, r119
000025a4  clgt           r81, r121, r113
000025a8  nop            r127
000025ac  brnz           r81, loc_153C
000025b0  cuflt          r91, r122, 0
000025b4  hbrr           unk_25FC, Et__StreamBuffer__WriteBackCache_0
000025b8  ilhu           r90, 0x3F80
000025bc  lqr            r101, xmmword_19E40
000025c0  lr             r3, r111
000025c4  lqr            r98, xmmword_19E50
000025c8  ila            r121, unk_10203
000025cc  lqr            r97, xmmword_19E60
000025d0  il             r109, 0x320
000025d4  lqr            r96, xmmword_19E70
000025d8  frest          r92, r91
000025dc  shufb          r93, r100, r100, r101
000025e0  shufb          r94, r100, r100, r98
000025e4  shufb          r95, r100, r100, r97
000025e8  fi             r89, r91, r92
000025ec  shufb          r88, r100, r100, r96
000025f0  fa             r111, r93, r94
000025f4  fa             r110, r95, r88
000025f8  fm             r119, r90, r89
000025fc  brsl           lr, Et__StreamBuffer__WriteBackCache_0
00002600  lqd            lr, 0x330(sp)
00002604  a              sp, sp, r109
00002608  fa             r86, r111, r110
0000260c  lqd            r80, -0x10(sp)
00002610  lqd            r81, -0x20(sp)
00002614  fnms           r87, r119, r91, r90
00002618  hbr            unk_26EC, lr
0000261c  lqd            r82, -0x30(sp)
00002620  lqd            r83, -0x40(sp)
00002624  lqd            r84, -0x50(sp)
00002628  lqd            r88, -0x90(sp)
0000262c  fma            r120, r87, r89, r119
00002630  lqd            r92, -0xD0(sp)
00002634  lqd            r93, -0xE0(sp)
00002638  lqd            r94, -0xF0(sp)
0000263c  lqd            r95, -0x100(sp)
00002640  lqd            r96, -0x110(sp)
00002644  shufb          r122, r120, r120, r121
00002648  lqd            r97, -0x120(sp)
0000264c  lqd            r98, -0x130(sp)
00002650  lqd            r99, -0x140(sp)
00002654  fm             r85, r86, r122
00002658  lqd            r90, -0xB0(sp)
0000265c  lqd            r91, -0xC0(sp)
00002660  lqd            r100, -0x150(sp)
00002664  lqd            r101, -0x160(sp)
00002668  nop            r127
0000266c  lqd            r102, -0x170(sp)
00002670  lr             r3, r85
00002674  lqd            r103, -0x180(sp)
00002678  lqd            r87, -0x80(sp)
0000267c  lqd            r89, -0xA0(sp)
00002680  lqd            r104, -0x190(sp)
00002684  lqd            r105, -0x1A0(sp)
00002688  lqd            r106, -0x1B0(sp)
0000268c  lqd            r107, -0x1C0(sp)
00002690  lqd            r108, -0x1D0(sp)
00002694  lqd            r109, -0x1E0(sp)
00002698  hbrp
0000269c  lqd            r110, -0x1F0(sp)
000026a0  lqd            r86, -0x70(sp)
000026a4  lqd            r111, -0x200(sp)
000026a8  lqd            r112, -0x210(sp)
000026ac  lqd            r113, -0x220(sp)
000026b0  lqd            r114, -0x230(sp)
000026b4  lqd            r85, -0x60(sp)
000026b8  lqd            r115, -0x240(sp)
000026bc  lqd            r116, -0x250(sp)
000026c0  lqd            r117, -0x260(sp)
000026c4  lqd            r118, -0x270(sp)
000026c8  lqd            r119, -0x280(sp)
000026cc  lqd            r120, -0x290(sp)
000026d0  lqd            r121, -0x2A0(sp)
000026d4  lqd            r122, -0x2B0(sp)
000026d8  lqd            r123, -0x2C0(sp)
000026dc  hbrp
000026e0  lqd            r124, -0x2D0(sp)
000026e4  lqd            r125, -0x2E0(sp)
000026e8  lqd            r126, -0x2F0(sp)
000026ec  bi             lr
000026f0  il             r111, 0
000026f4  br             loc_1270
000026f8  il             r20, 0x2C
000026fc  ai             r14, r109, 0x2C
00002700  lqx            r10, r109, r20
00002704  rotqby         r13, r10, r14
00002708  br             loc_1B48
0000270c  il             r57, 0x2C
00002710  ai             r56, r110, 0x2C
00002714  lqx            r55, r110, r57
00002718  rotqby         r13, r55, r56
0000271c  br             loc_1848
00002720  il             r34, 0x2C
00002724  ai             r33, r111, 0x2C
00002728  lqx            r32, r111, r34
0000272c  rotqby         r13, r32, r33
00002730  nop            r127
00002734  br             loc_1568
00002738  ceqi           r49, r8, -1
0000273c  fsmbi          r111, 0
00002740  brnz           r49, loc_2758
00002744  lr             r7, r10
00002748  a              r51, r6, r7
0000274c  lqx            r50, r6, r7
00002750  nop            r127
00002754  rotqby         r111, r50, r51
00002758  ilhu           r54, 0x2B5B
0000275c  lqd            r57, 0(r6)
00002760  il             r7, 0
00002764  hbrr           loc_278C, loc_27AC
00002768  iohl           r54, 0x4D66
0000276c  fsmbi          r8, 0
00002770  lr             r5, r6
00002774  fsmbi          r10, 0
00002778  lr             r11, r54
0000277c  rotqby         r56, r57, r6
00002780  lqd            r55, 0(r56)
00002784  rotqby         r53, r55, r56
00002788  ceq            r52, r53, r54
0000278c  brz            r52, loc_27AC
00002790  br             loc_27D0
00002794  lqd            r62, 0(r5)
00002798  rotqby         r61, r62, r5
0000279c  lqd            r60, 0(r61)
000027a0  rotqby         r59, r60, r61
000027a4  ceq            r58, r59, r11
000027a8  brnz           r58, loc_27C4
000027ac  ai             r8, r8, 1
000027b0  ai             r5, r5, 4
000027b4  ceq            r63, r9, r8
000027b8  ai             r10, r10, 4
000027bc  brz            r63, loc_2794
000027c0  br             loc_1270
000027c4  ceqi           r64, r8, -1
000027c8  brnz           r64, loc_1270
000027cc  lr             r7, r10
000027d0  a              r66, r6, r7
000027d4  lqx            r65, r6, r7
000027d8  rotqby         r110, r65, r66
000027dc  br             loc_1274

Etc::Fur::RibbonProcessStage::ApplyPositionConstraints
000027e0  il             r33, -0x270
000027e4  lqd            r31, 0(r3)
000027e8  il             r11, 4
000027ec  stqd           r83, var_40(sp)
000027f0  il             r32, 8
000027f4  stqd           r101, var_160(sp)
000027f8  ai             r26, r3, 4
000027fc  stqd           r113, var_220(sp)
00002800  il             r27, 0xC
00002804  stqd           lr, arg_10(sp)
00002808  ai             r14, r3, 8
0000280c  stqd           r80, var_10(sp)
00002810  ai             r15, r3, 0xC
00002814  stqd           r81, var_20(sp)
00002818  il             r20, 0x1C
0000281c  stqd           r82, var_30(sp)
00002820  il             r19, 0x14
00002824  hbrp
00002828  ai             r12, r3, 0x1C
0000282c  stqd           r84, var_50(sp)
00002830  stqd           r85, var_60(sp)
00002834  stqd           r86, var_70(sp)
00002838  stqd           r87, var_80(sp)
0000283c  stqd           r88, var_90(sp)
00002840  stqd           r89, var_A0(sp)
00002844  stqd           r90, var_B0(sp)
00002848  stqd           r91, var_C0(sp)
0000284c  stqd           r92, var_D0(sp)
00002850  stqd           r93, var_E0(sp)
00002854  stqd           r94, var_F0(sp)
00002858  stqd           r95, var_100(sp)
0000285c  stqd           r96, var_110(sp)
00002860  stqd           r97, var_120(sp)
00002864  stqd           r98, var_130(sp)
00002868  stqd           r99, var_140(sp)
0000286c  hbrp
00002870  stqd           r100, var_150(sp)
00002874  stqd           r102, var_170(sp)
00002878  stqd           r103, var_180(sp)
0000287c  stqd           r104, var_190(sp)
00002880  stqd           r105, var_1A0(sp)
00002884  stqd           r106, var_1B0(sp)
00002888  stqd           r107, var_1C0(sp)
0000288c  stqd           r108, var_1D0(sp)
00002890  stqd           r109, var_1E0(sp)
00002894  stqd           r110, var_1F0(sp)
00002898  stqd           r111, var_200(sp)
0000289c  stqd           r112, var_210(sp)
000028a0  stqd           r114, var_230(sp)
000028a4  stqd           r126, var_240(sp)
000028a8  nop            r127
000028ac  stqd           sp, var_270(sp)
000028b0  a              sp, sp, r33
000028b4  hbrp
000028b8  lqx            r25, r3, r11
000028bc  lqd            r28, arg_20(sp)
000028c0  rotqby         r29, r31, r3
000028c4  cwd            r30, arg_0(sp)
000028c8  lqx            r18, r3, r32
000028cc  cwd            r23, arg_0+4(sp)
000028d0  rotqby         r21, r25, r26
000028d4  shufb          r22, r29, r28, r30
000028d8  lqx            r8, r3, r27
000028dc  cwd            r13, arg_0+8(sp)
000028e0  rotqby         r16, r18, r14
000028e4  shufb          r17, r21, r22, r23
000028e8  lqd            r24, 0x20(r3)
000028ec  lqx            r7, r3, r20
000028f0  rotqby         r5, r8, r15
000028f4  shufb          r6, r16, r17, r13
000028f8  lqx            r9, r3, r19
000028fc  ai             r4, r5, 4
00002900  stqd           r6, arg_20(sp)
00002904  lqx            r2, r5, r11
00002908  rotqby         r113, r24, r3
0000290c  ai             r3, r3, 0x14
00002910  rotqby         r101, r7, r12
00002914  rotqby         r83, r9, r3
00002918  rotqby         r10, r2, r4
0000291c  brz            r10, loc_29A0
00002920  il             r42, 0x18
00002924  hbrr           loc_2968, loc_298C
00002928  ai             r41, r5, 0x18
0000292c  fsmbi          r7, 0
00002930  ilhu           r36, 0xB9D3
00002934  lqx            r40, r5, r42
00002938  il             r8, 0
0000293c  fsmbi          r9, 0
00002940  iohl           r36, 0x1B0A
00002944  lr             r11, r36
00002948  nop            r127
0000294c  rotqby         r4, r40, r41
00002950  lr             r6, r4
00002954  lqd            r39, 0(r4)
00002958  rotqby         r38, r39, r4
0000295c  lqd            r37, 0(r38)
00002960  rotqby         r35, r37, r38
00002964  ceq            r34, r35, r36
00002968  brz            r34, loc_298C
0000296c  br             loc_3958
00002970  lqd            r47, 0(r6)
00002974  hbrr           loc_299C, loc_2970
00002978  rotqby         r46, r47, r6
0000297c  lqd            r45, 0(r46)
00002980  rotqby         r44, r45, r46
00002984  ceq            r43, r44, r11
00002988  brnz           r43, loc_3948
0000298c  ai             r8, r8, 1
00002990  ai             r6, r6, 4
00002994  ceq            r48, r10, r8
00002998  ai             r9, r9, 4
0000299c  brz            r48, loc_2970
000029a0  il             r106, 0
000029a4  ai             r3, sp, arg_20
000029a8  il             r4, 0x150
000029ac  lnop
000029b0  il             r5, 0x10
000029b4  brsl           lr, Et__Mem__FrameAllocator__Allocate
000029b8  nop            r127
000029bc  hbrr           loc_29E0, JobDmaLargeCmd
000029c0  il             r5, 0x150
000029c4  lqd            r14, 0(r83)
000029c8  nop            r127
000029cc  lqr            r6, 0x1A580
000029d0  lr             r105, r3
000029d4  il             r7, 0x40
000029d8  il             r114, 1
000029dc  rotqbyi        r4, r14, 4
000029e0  brsl           lr, JobDmaLargeCmd
000029e4  hbrr           unk_2A44, Et__Mem__FrameAllocator__GetFreeSizeBytes
000029e8  lqr            r18, 0x1A580
000029ec  shl            r108, r114, r18
000029f0  brsl           r3, sub_29F4
000029f4  ai             r3, r3, 8
000029f8  bid            r3
000029fc  il             r109, 2
00002a00  wrch           ch22, r108
00002a04  wrch           ch23, r109
00002a08  rdch           r2, ch24
00002a0c  brsl           r2, unk_2A10
00002a10  ai             r2, r2, 8
00002a14  bie            r2
00002a18  lqr            r13, 0x1A5A0
00002a1c  ilhu           r104, 0xCCCC
00002a20  il             r114, 1
00002a24  lnop
00002a28  ai             r3, sp, 0x20
00002a2c  lr             r108, r101
00002a30  a              r82, r101, r113
00002a34  iohl           r104, 0xCCCD
00002a38  ai             r17, r13, 1
00002a3c  stqr           r17, 0x1A5A0
00002a40  nop            r127
00002a44  brsl           lr, Et__Mem__FrameAllocator__GetFreeSizeBytes
00002a48  ilhu           r16, 0x8889
00002a4c  hbrr           unk_2ABC, Et__Mem__FrameAllocator__Allocate
00002a50  ilhu           r5, 0x8888
00002a54  iohl           r16, 0x8888
00002a58  iohl           r5, 0x8889
00002a5c  mpyu           r7, r3, r16
00002a60  mpyhhu         r15, r3, r16
00002a64  mpyu           r12, r3, r5
00002a68  mpyhhu         r100, r3, r5
00002a6c  il             r5, 0x10
00002a70  ai             r3, sp, 0x20
00002a74  shli           r8, r7, 0x10
00002a78  shli           r99, r15, 0x10
00002a7c  rotmi          r11, r7, -0x10
00002a80  rotmi          r97, r15, -0x10
00002a84  a              r98, r12, r8
00002a88  cg             r96, r12, r8
00002a8c  cg             r95, r98, r99
00002a90  addx           r96, r100, r11
00002a94  addx           r95, r96, r97
00002a98  rotmi          r94, r95, -7
00002a9c  andi           r92, r94, -4
00002aa0  shli           r90, r92, 5
00002aa4  shli           r91, r92, 7
00002aa8  shli           r89, r92, 6
00002aac  shli           r88, r92, 4
00002ab0  a              r87, r90, r91
00002ab4  lnop
00002ab8  lr             r4, r87
00002abc  brsl           lr, Et__Mem__FrameAllocator__Allocate
00002ac0  a              r86, r88, r89
00002ac4  lr             r5, r87
00002ac8  lr             r4, r3
00002acc  lr             r3, r105
00002ad0  nop            r127
00002ad4  brsl           lr, Et__StreamBuffer__SetCacheBuffer
00002ad8  lr             r5, r82
00002adc  lr             r3, r105
00002ae0  lr             r4, r101
00002ae4  brsl           lr, Et__StreamBuffer__SetCacheElementRange
00002ae8  lr             r4, r86
00002aec  il             r5, 0x10
00002af0  ai             r3, sp, 0x20
00002af4  brsl           lr, Et__Mem__FrameAllocator__Allocate
00002af8  lr             r5, r86
00002afc  lnop
00002b00  lr             r4, r3
00002b04  lr             r3, r106
00002b08  nop            r127
00002b0c  brsl           lr, Et__StreamBuffer__SetCacheBuffer
00002b10  lr             r4, r101
00002b14  lr             r3, r106
00002b18  lr             r5, r82
00002b1c  brsl           lr, Et__StreamBuffer__SetCacheElementRange
00002b20  ilhu           r4, 0xCCCD
00002b24  lqd            r107, 0x20(r83)
00002b28  mpyu           r74, r82, r104
00002b2c  lqr            r90, xmmword_19D80
00002b30  iohl           r4, 0xCCCC
00002b34  lqr            r91, xmmword_19DB0
00002b38  mpyu           r76, r101, r104
00002b3c  lqr            r92, xmmword_19DE0
00002b40  mpyu           r81, r101, r4
00002b44  lqr            r99, xmmword_19E10
00002b48  mpyu           r80, r82, r4
00002b4c  lqr            r87, xmmword_19D90
00002b50  mpyhhu         r78, r82, r4
00002b54  lqr            r88, xmmword_19DC0
00002b58  mpyhhu         r79, r101, r4
00002b5c  lqr            r89, xmmword_19DF0
00002b60  mpyhhu         r82, r82, r104
00002b64  hbrp
00002b68  mpyhhu         r72, r101, r104
00002b6c  lqr            r98, xmmword_19E20
00002b70  il             r64, 0x2C
00002b74  shufb          r2, r107, r107, r90
00002b78  shli           r77, r81, 0x10
00002b7c  shufb          r3, r107, r107, r91
00002b80  shli           r75, r80, 0x10
00002b84  shufb          r9, r107, r107, r92
00002b88  rotmi          r73, r81, -0x10
00002b8c  shufb          r10, r107, r107, r99
00002b90  rotmi          r71, r80, -0x10
00002b94  lqr            r112, xmmword_19E30
00002b98  shli           r70, r79, 0x10
00002b9c  lqr            r94, xmmword_19DA0
00002ba0  shli           r68, r78, 0x10
00002ba4  lqr            r95, xmmword_19DD0
00002ba8  rotmi          r66, r79, -0x10
00002bac  lqr            r96, xmmword_19E00
00002bb0  rotmi          r63, r78, -0x10
00002bb4  shufb          r85, r2, r107, r87
00002bb8  cg             r65, r76, r77
00002bbc  shufb          r84, r3, r107, r88
00002bc0  cg             r62, r74, r75
00002bc4  shufb          r83, r9, r107, r89
00002bc8  a              r69, r76, r77
00002bcc  shufb          r93, r10, r107, r98
00002bd0  a              r67, r74, r75
00002bd4  lqx            r56, r106, r64
00002bd8  addx           r65, r72, r73
00002bdc  lqx            r58, r105, r64
00002be0  addx           r62, r82, r71
00002be4  lqr            r86, xmmword_19A90
00002be8  cg             r61, r69, r70
00002bec  shufb          r93, r93, r107, r112
00002bf0  cg             r60, r67, r68
00002bf4  shufb          r85, r85, r107, r94
00002bf8  addx           r61, r65, r66
00002bfc  shufb          r84, r84, r107, r95
00002c00  addx           r60, r62, r63
00002c04  shufb          r83, r83, r107, r96
00002c08  rotmi          r54, r61, -2
00002c0c  lqr            r100, xmmword_19AA0
00002c10  rotmi          r52, r60, -2
00002c14  lr             r97, r86
00002c18  ai             r59, r105, 0x2C
00002c1c  ai             r57, r106, 0x2C
00002c20  shli           r55, r54, 2
00002c24  rotqby         r111, r58, r59
00002c28  shli           r53, r52, 2
00002c2c  rotqby         r110, r56, r57
00002c30  a              r107, r55, r54
00002c34  a              r112, r53, r52
00002c38  clgt           r81, r112, r107
00002c3c  brz            r81, unk_3810
00002c40  lqd            r20, 0x20(r105)
00002c44  rotqby         r80, r20, r105
00002c48  clgt           r19, r80, r107
00002c4c  brnz           r19, unk_3934
00002c50  il             r25, 0x2C
00002c54  ai             r24, r105, 0x2C
00002c58  lqx            r23, r105, r25
00002c5c  rotqby         r14, r23, r24
00002c60  a              r22, r80, r14
00002c64  clgt           r21, r22, r107
00002c68  nop            r127
00002c6c  brnz           r21, unk_2EF0
00002c70  il             r46, 0x3C
00002c74  hbrr           unk_2CF4, Et__StreamBuffer__CompressCacheBuffer
00002c78  il             r45, 0xC
00002c7c  lqd            r44, 0x30(r105)
00002c80  ai             r41, r105, 0x3C
00002c84  lqx            r40, r105, r46
00002c88  ai             r39, r105, 0xC
00002c8c  lqx            r38, r105, r45
00002c90  il             r37, 0x2000
00002c94  lqd            r43, 0x10(r105)
00002c98  rotqby         r42, r44, r105
00002c9c  rotqby         r34, r40, r41
00002ca0  rotqby         r36, r38, r39
00002ca4  rotqby         r30, r43, r105
00002ca8  andi           r29, r42, 0x40
00002cac  lqd            r33, 0x10(r34)
00002cb0  and            r35, r36, r37
00002cb4  ceqi           r31, r35, 0
00002cb8  nop            r127
00002cbc  rotqby         r32, r33, r34
00002cc0  selb           r81, r32, r30, r31
00002cc4  brz            r29, unk_2DB0
00002cc8  il             r78, 0x28
00002ccc  lr             r3, r105
00002cd0  ai             r77, r105, 0x28
00002cd4  lnop
00002cd8  a              r74, r80, r14
00002cdc  lqx            r76, r105, r78
00002ce0  rotqby         r75, r76, r77
00002ce4  sf             r72, r80, r75
00002ce8  clgt           r73, r74, r75
00002cec  lnop
00002cf0  selb           r104, r14, r72, r73
00002cf4  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
00002cf8  il             r70, 4
00002cfc  lqd            r69, 0x20(r105)
00002d00  il             r71, 0x1C
00002d04  hbrr           unk_2D5C, JobDmaLargeCmd
00002d08  mpyh           r62, r81, r104
00002d0c  lqx            r65, r105, r70
00002d10  mpyh           r63, r104, r81
00002d14  lqx            r67, r105, r71
00002d18  mpyu           r61, r81, r104
00002d1c  lqr            r6, 0x1A590
00002d20  ai             r66, r105, 4
00002d24  lnop
00002d28  ai             r68, r105, 0x1C
00002d2c  rotqby         r64, r69, r105
00002d30  il             r7, 0x20
00002d34  rotqby         r55, r65, r66
00002d38  rotqby         r3, r67, r68
00002d3c  mpyh           r58, r81, r64
00002d40  mpyh           r59, r64, r81
00002d44  mpyu           r57, r81, r64
00002d48  a              r60, r62, r63
00002d4c  a              r5, r60, r61
00002d50  a              r56, r58, r59
00002d54  a              r54, r56, r57
00002d58  a              r4, r54, r55
00002d5c  brsl           lr, JobDmaLargeCmd
00002d60  lqr            r53, 0x1A590
00002d64  shl            r52, r114, r53
00002d68  brsl           r3, unk_2D6C
00002d6c  ai             r3, r3, 8
00002d70  bid            r3
00002d74  wrch           ch22, r52
00002d78  wrch           ch23, r109
00002d7c  rdch           r2, ch24
00002d80  brsl           r2, unk_2D84
00002d84  ai             r2, r2, 8
00002d88  bie            r2
00002d8c  lqr            r50, 0x1A5B0
00002d90  il             r51, 0x2C
00002d94  lnop
00002d98  ai             r48, r105, 0x2C
00002d9c  lqx            r47, r105, r51
00002da0  ai             r49, r50, 1
00002da4  stqr           r49, 0x1A5B0
00002da8  nop            r127
00002dac  rotqby         r14, r47, r48
00002db0  il             r37, 0x24
00002db4  lqd            r20, 0x20(r105)
00002db8  ai             r7, r105, 0x24
00002dbc  lqd            r33, 0x30(r105)
00002dc0  il             r34, 0x100
00002dc4  lqx            r32, r105, r37
00002dc8  il             r35, 4
00002dcc  cwd            r21, 0(r105)
00002dd0  il             r6, 0x1C
00002dd4  lqx            r28, r105, r35
00002dd8  mpyh           r24, r81, r14
00002ddc  lnop
00002de0  mpyh           r25, r14, r81
00002de4  shufb          r31, r34, r33, r21
00002de8  mpyu           r22, r81, r14
00002dec  rotqby         r26, r32, r7
00002df0  ai             r29, r105, 4
00002df4  ai             r13, r105, 0x1C
00002df8  il             r7, 0x40
00002dfc  stqd           r31, 0x30(r105)
00002e00  sf             r27, r26, r107
00002e04  rotqby         r8, r28, r29
00002e08  heqi           lr, r14, 0
00002e0c  hbrr           unk_2E54, unk_2E30
00002e10  clz            r18, r14
00002e14  clz            r15, r27
00002e18  il             r16, 1
00002e1c  fsmbi          r3, 0
00002e20  sf             r18, r15, r18
00002e24  lr             r23, r27
00002e28  shl            r16, r16, r18
00002e2c  shl            r15, r14, r18
00002e30  or             r19, r3, r16
00002e34  rotqmbii       r16, r16, -1
00002e38  clgt           r17, r15, r23
00002e3c  lnop
00002e40  sf             r18, r15, r23
00002e44  rotqmbii       r15, r15, -1
00002e48  selb           r3, r19, r3, r17
00002e4c  lnop
00002e50  selb           r23, r18, r23, r17
00002e54  brnz           r16, loc_2E30
00002e58  a              r5, r24, r25
00002e5c  hbrr           unk_2E9C, JobDmaLargeCmd
00002e60  a              r19, r26, r27
00002e64  a              r5, r5, r22
00002e68  sf             r18, r23, r19
00002e6c  lnop
00002e70  mpyh           r15, r81, r18
00002e74  shufb          r17, r18, r20, r21
00002e78  mpyh           r16, r18, r81
00002e7c  mpyu           r12, r81, r18
00002e80  stqd           r17, 0x20(r105)
00002e84  lqx            r3, r105, r6
00002e88  lqr            r6, 0x1A580
00002e8c  a              r11, r15, r16
00002e90  a              r2, r11, r12
00002e94  rotqby         r3, r3, r13
00002e98  a              r4, r2, r8
00002e9c  brsl           lr, JobDmaLargeCmd
00002ea0  hbrr           unk_2EE0, Et__StreamBuffer__DecompressCacheBuffer
00002ea4  lqr            r9, 0x1A580
00002ea8  shl            r10, r114, r9
00002eac  brsl           r3, unk_2EB0
00002eb0  ai             r3, r3, 8
00002eb4  bid            r3
00002eb8  wrch           ch22, r10
00002ebc  wrch           ch23, r109
00002ec0  rdch           r2, ch24
00002ec4  brsl           r2, unk_2EC8
00002ec8  ai             r2, r2, 8
00002ecc  bie            r2
00002ed0  lqr            r4, 0x1A5A0
00002ed4  lr             r3, r105
00002ed8  ai             r81, r4, 1
00002edc  stqr           r81, 0x1A5A0
00002ee0  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
00002ee4  lqd            r79, 0x20(r105)
00002ee8  nop            r127
00002eec  rotqby         r80, r79, r105
00002ef0  sf             r50, r80, r107
00002ef4  lqd            r57, 0x30(r105)
00002ef8  il             r59, 0x1C
00002efc  lqd            r55, 0x10(r105)
00002f00  il             r58, 0x54
00002f04  cwd            r54, 0(r105)
00002f08  ai             r49, r105, 0x1C
00002f0c  lqx            r48, r105, r59
00002f10  ai             r14, r105, 0x54
00002f14  lqx            r46, r105, r58
00002f18  rotqby         r56, r57, r105
00002f1c  rotqby         r51, r55, r105
00002f20  rotqby         r42, r48, r49
00002f24  ori            r53, r56, 0x80
00002f28  mpyh           r44, r50, r51
00002f2c  rotqby         r38, r46, r14
00002f30  mpyh           r45, r51, r50
00002f34  shufb          r47, r53, r57, r54
00002f38  mpyu           r43, r50, r51
00002f3c  stqd           r47, 0x30(r105)
00002f40  lqd            r40, 0x20(r106)
00002f44  a              r30, r44, r45
00002f48  a              r41, r30, r43
00002f4c  lnop
00002f50  a              r39, r41, r42
00002f54  rotqby         r80, r40, r106
00002f58  a              r81, r39, r38
00002f5c  clgt           r36, r80, r108
00002f60  brnz           r36, unk_3920
00002f64  il             r64, 0x2C
00002f68  ai             r63, r106, 0x2C
00002f6c  lqx            r62, r106, r64
00002f70  rotqby         r14, r62, r63
00002f74  a              r61, r80, r14
00002f78  clgt           r60, r61, r108
00002f7c  brnz           r60, unk_3200
00002f80  il             r8, 0x3C
00002f84  hbrr           unk_3004, Et__StreamBuffer__CompressCacheBuffer
00002f88  il             r2, 0xC
00002f8c  lqd            r9, 0x30(r106)
00002f90  ai             r79, r106, 0x3C
00002f94  lqx            r78, r106, r8
00002f98  ai             r77, r106, 0xC
00002f9c  lqx            r76, r106, r2
00002fa0  il             r75, 0x2000
00002fa4  lqd            r10, 0x10(r106)
00002fa8  rotqby         r4, r9, r106
00002fac  rotqby         r72, r78, r79
00002fb0  rotqby         r74, r76, r77
00002fb4  rotqby         r104, r10, r106
00002fb8  andi           r68, r4, 0x40
00002fbc  lqd            r71, 0x10(r72)
00002fc0  and            r73, r74, r75
00002fc4  ceqi           r69, r73, 0
00002fc8  nop            r127
00002fcc  rotqby         r70, r71, r72
00002fd0  selb           r104, r70, r104, r69
00002fd4  brz            r68, unk_30C0
00002fd8  il             r40, 0x28
00002fdc  lr             r3, r106
00002fe0  ai             r39, r106, 0x28
00002fe4  lnop
00002fe8  a              r37, r80, r14
00002fec  lqx            r38, r106, r40
00002ff0  rotqby         r36, r38, r39
00002ff4  sf             r34, r80, r36
00002ff8  clgt           r35, r37, r36
00002ffc  lnop
00003000  selb           r80, r14, r34, r35
00003004  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
00003008  il             r7, 4
0000300c  lqd            r32, 0x20(r106)
00003010  il             r33, 0x1C
00003014  hbrr           unk_306C, JobDmaLargeCmd
00003018  mpyh           r24, r104, r80
0000301c  lqx            r27, r106, r7
00003020  mpyh           r25, r80, r104
00003024  lqx            r29, r106, r33
00003028  mpyu           r19, r104, r80
0000302c  lqr            r6, 0x1A590
00003030  ai             r28, r106, 4
00003034  lnop
00003038  ai             r31, r106, 0x1C
0000303c  rotqby         r26, r32, r106
00003040  il             r7, 0x20
00003044  rotqby         r18, r27, r28
00003048  rotqby         r3, r29, r31
0000304c  mpyh           r22, r104, r26
00003050  mpyh           r23, r26, r104
00003054  mpyu           r21, r104, r26
00003058  a              r5, r24, r25
0000305c  a              r5, r5, r19
00003060  a              r20, r22, r23
00003064  a              r17, r20, r21
00003068  a              r4, r17, r18
0000306c  brsl           lr, JobDmaLargeCmd
00003070  lqr            r6, 0x1A590
00003074  shl            r16, r114, r6
00003078  brsl           r3, unk_307C
0000307c  ai             r3, r3, 8
00003080  bid            r3
00003084  wrch           ch22, r16
00003088  wrch           ch23, r109
0000308c  rdch           r2, ch24
00003090  brsl           r2, unk_3094
00003094  ai             r2, r2, 8
00003098  bie            r2
0000309c  lqr            r12, 0x1A5B0
000030a0  il             r15, 0x2C
000030a4  lnop
000030a8  ai             r13, r106, 0x2C
000030ac  lqx            r3, r106, r15
000030b0  ai             r11, r12, 1
000030b4  stqr           r11, 0x1A5B0
000030b8  nop            r127
000030bc  rotqby         r14, r3, r13
000030c0  il             r75, 0x24
000030c4  lqd            r56, 0x20(r106)
000030c8  ai             r70, r106, 0x24
000030cc  lqd            r71, 0x30(r106)
000030d0  il             r72, 0x100
000030d4  lqx            r69, r106, r75
000030d8  il             r73, 4
000030dc  cwd            r57, 0(r106)
000030e0  il             r54, 0x1C
000030e4  lqx            r66, r106, r73
000030e8  mpyh           r62, r104, r14
000030ec  lnop
000030f0  mpyh           r63, r14, r104
000030f4  shufb          r68, r72, r71, r57
000030f8  mpyu           r59, r104, r14
000030fc  rotqby         r64, r69, r70
00003100  ai             r67, r106, 4
00003104  ai             r48, r106, 0x1C
00003108  il             r7, 0x40
0000310c  stqd           r68, 0x30(r106)
00003110  sf             r65, r64, r108
00003114  rotqby         r46, r66, r67
00003118  heqi           lr, r14, 0
0000311c  hbrr           unk_3164, unk_3140
00003120  clz            r18, r14
00003124  clz            r15, r65
00003128  il             r16, 1
0000312c  fsmbi          r3, 0
00003130  sf             r18, r15, r18
00003134  lr             r60, r65
00003138  shl            r16, r16, r18
0000313c  shl            r15, r14, r18
00003140  or             r19, r3, r16
00003144  rotqmbii       r16, r16, -1
00003148  clgt           r17, r15, r60
0000314c  lnop
00003150  sf             r18, r15, r60
00003154  rotqmbii       r15, r15, -1
00003158  selb           r3, r19, r3, r17
0000315c  lnop
00003160  selb           r60, r18, r60, r17
00003164  brnz           r16, loc_3140
00003168  a              r61, r64, r65
0000316c  hbrr           unk_31AC, JobDmaLargeCmd
00003170  a              r58, r62, r63
00003174  sf             r55, r60, r61
00003178  a              r5, r58, r59
0000317c  lnop
00003180  mpyh           r52, r104, r55
00003184  shufb          r51, r55, r56, r57
00003188  mpyh           r53, r55, r104
0000318c  mpyu           r50, r104, r55
00003190  stqd           r51, 0x20(r106)
00003194  lqx            r47, r106, r54
00003198  lqr            r6, 0x1A580
0000319c  a              r49, r52, r53
000031a0  a              r45, r49, r50
000031a4  rotqby         r3, r47, r48
000031a8  a              r4, r45, r46
000031ac  brsl           lr, JobDmaLargeCmd
000031b0  hbrr           unk_31F0, Et__StreamBuffer__DecompressCacheBuffer
000031b4  lqr            r44, 0x1A580
000031b8  shl            r43, r114, r44
000031bc  brsl           r3, unk_31C0
000031c0  ai             r3, r3, 8
000031c4  bid            r3
000031c8  wrch           ch22, r43
000031cc  wrch           ch23, r109
000031d0  rdch           r2, ch24
000031d4  brsl           r2, unk_31D8
000031d8  ai             r2, r2, 8
000031dc  bie            r2
000031e0  lqr            r30, 0x1A5A0
000031e4  lr             r3, r106
000031e8  ai             r42, r30, 1
000031ec  stqr           r42, 0x1A5A0
000031f0  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
000031f4  lqd            r41, 0x20(r106)
000031f8  nop            r127
000031fc  rotqby         r80, r41, r106
00003200  sf             r22, r80, r108
00003204  lqd            r19, 0x10(r106)
00003208  il             r25, 0x1C
0000320c  hbrr           unk_32AC, unk_37F4
00003210  a              r77, r111, r107
00003214  lqd            r5, 0x30(r106)
00003218  il             r24, 0x54
0000321c  lqx            r6, r106, r25
00003220  clgt           r14, r77, r112
00003224  cwd            r11, 0(r106)
00003228  sf             r13, r107, r112
0000322c  lqx            r8, r106, r24
00003230  ai             r23, r106, 0x1C
00003234  rotqby         r21, r19, r106
00003238  ceqi           r20, r14, 0
0000323c  cwd            r51, 0(sp)
00003240  ai             r3, r106, 0x54
00003244  rotqby         r18, r5, r106
00003248  selb           r111, r13, r111, r20
0000324c  rotqby         r104, r6, r23
00003250  mpyh           r15, r21, r22
00003254  cwd            r50, 4(sp)
00003258  mpyh           r16, r22, r21
0000325c  rotqby         r76, r8, r3
00003260  mpyu           r4, r21, r22
00003264  cwd            r49, 8(sp)
00003268  ori            r12, r18, 0xC0
0000326c  cwd            r48, 0xC(sp)
00003270  shli           r74, r111, 5
00003274  lnop
00003278  a              r79, r13, r107
0000327c  shufb          r9, r12, r5, r11
00003280  ceqi           r78, r14, 0
00003284  ilhu           r47, 0x3586
00003288  a              r2, r15, r16
0000328c  lnop
00003290  selb           r53, r79, r77, r78
00003294  stqd           r9, 0x30(r106)
00003298  a              r10, r2, r4
0000329c  a              r52, r81, r74
000032a0  a              r107, r104, r10
000032a4  iohl           r47, 0x37BD
000032a8  a              r80, r107, r76
000032ac  br             unk_37F4
000032b0  il             r9, 0x280
000032b4  lqd            r78, 0x30(r80)
000032b8  lqd            r34, 0x80(r80)
000032bc  lqd            r77, 0x40(r80)
000032c0  lqd            r15, 0x90(r80)
000032c4  lqd            r76, 0xD0(r80)
000032c8  lqd            r21, 0xE0(r80)
000032cc  lqd            r4, 0x120(r80)
000032d0  shufb          r14, r78, r34, r90
000032d4  lqd            r62, 0x130(r80)
000032d8  shufb          r104, r77, r15, r90
000032dc  shufb          r79, r78, r34, r91
000032e0  shufb          r28, r14, r76, r87
000032e4  shufb          r33, r77, r15, r91
000032e8  shufb          r8, r104, r21, r87
000032ec  lqd            r65, 0(r81)
000032f0  shufb          r28, r28, r4, r94
000032f4  shufb          r27, r79, r76, r88
000032f8  shufb          r8, r8, r62, r94
000032fc  shufb          r11, r33, r21, r88
00003300  shufb          r31, r78, r34, r92
00003304  shufb          r32, r77, r15, r92
00003308  fs             r15, r8, r28
0000330c  lqd            r61, 0xA0(r81)
00003310  shufb          r11, r11, r62, r95
00003314  shufb          r27, r27, r4, r95
00003318  shufb          r25, r31, r76, r89
0000331c  shufb          r12, r32, r21, r89
00003320  nop            r127
00003324  rotqbyi        r64, r65, 0xC
00003328  fs             r21, r11, r27
0000332c  rotqbyi        r18, r61, 0xC
00003330  fm             r57, r15, r15
00003334  shufb          r25, r25, r4, r96
00003338  shufb          r12, r12, r62, r96
0000333c  shufb          r60, r64, r82, r51
00003340  lqd            r59, 0x140(r81)
00003344  lqd            r16, 0x1E0(r81)
00003348  lqd            r39, 0x20(r80)
0000334c  fma            r23, r21, r21, r57
00003350  shufb          r56, r18, r60, r50
00003354  fs             r18, r12, r25
00003358  rotqbyi        r55, r59, 0xC
0000335c  lqd            r40, 0x70(r80)
00003360  rotqbyi        r82, r16, 0xC
00003364  lqd            r37, 0xC0(r80)
00003368  shufb          r5, r55, r56, r49
0000336c  fma            r2, r18, r18, r23
00003370  lqd            r19, 0x60(r81)
00003374  shufb          r36, r39, r40, r90
00003378  shufb          r82, r82, r5, r48
0000337c  shufb          r17, r39, r40, r91
00003380  shufb          r3, r39, r40, r92
00003384  frsqest        r24, r2
00003388  shufb          r30, r36, r37, r87
0000338c  lqd            r7, 0x20(r81)
00003390  lqd            r35, 0x110(r80)
00003394  fi             r77, r2, r24
00003398  lqd            r54, 0x100(r81)
0000339c  lqd            r74, 0xC0(r81)
000033a0  shufb          r29, r17, r37, r88
000033a4  shufb          r26, r3, r37, r89
000033a8  rotqbyi        r5, r19, 0xC
000033ac  lqd            r22, 0x1A0(r81)
000033b0  frest          r78, r77
000033b4  rotqbyi        r10, r7, 0xC
000033b8  lqd            r46, 0x90(r81)
000033bc  lqd            r44, 0x130(r81)
000033c0  fi             r59, r77, r78
000033c4  lqd            r73, 0x160(r81)
000033c8  shufb          r30, r30, r35, r94
000033cc  shufb          r29, r29, r35, r95
000033d0  shufb          r26, r26, r35, r96
000033d4  shufb          r7, r5, r103, r51
000033d8  rotqbyi        r35, r54, 0xC
000033dc  shufb          r6, r10, r101, r51
000033e0  fs             r36, r59, r82
000033e4  frest          r60, r59
000033e8  fcgt           r4, r59, r47
000033ec  lqd            r13, 0x200(r81)
000033f0  rotqbyi        r71, r74, 0xC
000033f4  selb           r37, r86, r100, r4
000033f8  fi             r39, r59, r60
000033fc  lqd            r45, 0x1D0(r81)
00003400  rotqbyi        r74, r22, 0xC
00003404  shufb          r10, r35, r7, r50
00003408  lqd            r72, 0x270(r81)
0000340c  shufb          r75, r71, r6, r50
00003410  lqd            r70, 0x40(r81)
00003414  shufb          r71, r46, r44, r91
00003418  fm             r3, r36, r39
0000341c  lqd            r68, 0xE0(r81)
00003420  lqd            r66, 0x180(r81)
00003424  lqd            r63, 0x220(r81)
00003428  lqd            r38, 0x240(r81)
0000342c  a              r81, r81, r9
00003430  rotqbyi        r9, r73, 0xC
00003434  fm             r2, r3, r37
00003438  rotqbyi        r101, r13, 0xC
0000343c  shufb          r13, r74, r10, r49
00003440  lqd            r20, 0x10(r80)
00003444  lqd            r69, 0x60(r80)
00003448  lqd            r58, 0(r80)
0000344c  fma            r74, r15, r2, r28
00003450  lqd            r41, 0x50(r80)
00003454  shufb          r79, r9, r75, r49
00003458  shufb          r73, r46, r44, r90
0000345c  shufb          r75, r71, r45, r88
00003460  fma            r71, r18, r2, r25
00003464  shufb          r24, r46, r44, r92
00003468  fnms           r44, r18, r2, r12
0000346c  lqd            r42, 0xA0(r80)
00003470  shufb          r6, r73, r45, r87
00003474  shufb          r54, r75, r72, r95
00003478  fma            r73, r21, r2, r27
0000347c  shufb          r14, r20, r69, r90
00003480  fs             r75, r74, r30
00003484  shufb          r104, r20, r69, r91
00003488  shufb          r76, r20, r69, r92
0000348c  shufb          r55, r58, r41, r91
00003490  shufb          r69, r24, r45, r89
00003494  lqd            r107, 0xB0(r80)
00003498  shufb          r57, r58, r41, r90
0000349c  fm             r9, r75, r75
000034a0  shufb          r40, r58, r41, r92
000034a4  shufb          r17, r55, r42, r88
000034a8  shufb          r41, r69, r72, r96
000034ac  shufb          r55, r6, r72, r94
000034b0  fs             r72, r73, r29
000034b4  rotqbyi        r31, r70, 0xC
000034b8  fs             r69, r71, r26
000034bc  shufb          r32, r76, r107, r89
000034c0  shufb          r33, r14, r107, r87
000034c4  shufb          r34, r104, r107, r88
000034c8  fm             r104, r85, r55
000034cc  shufb          r65, r31, r102, r51
000034d0  rotqbyi        r64, r68, 0xC
000034d4  fma            r107, r72, r72, r9
000034d8  fs             r68, r44, r12
000034dc  rotqbyi        r61, r66, 0xC
000034e0  shufb          r16, r57, r42, r87
000034e4  shufb          r62, r64, r65, r50
000034e8  fnms           r57, r15, r2, r8
000034ec  rotqbyi        r102, r63, 0xC
000034f0  fma            r76, r84, r54, r104
000034f4  shufb          r101, r101, r79, r48
000034f8  fma            r64, r69, r69, r107
000034fc  lqd            r67, 0x100(r80)
00003500  shufb          r56, r61, r62, r49
00003504  lqd            r43, 0xF0(r80)
00003508  shufb          r23, r40, r42, r89
0000350c  fs             r20, r57, r8
00003510  fm             r14, r85, r57
00003514  shufb          r102, r102, r56, r48
00003518  fnms           r56, r21, r2, r11
0000351c  frsqest        r65, r64
00003520  fma            r66, r83, r41, r76
00003524  shufb          r31, r32, r67, r96
00003528  shufb          r33, r33, r67, r94
0000352c  shufb          r34, r34, r67, r95
00003530  fi             r45, r64, r65
00003534  rotqbyi        r103, r38, 0xC
00003538  shufb          r16, r16, r43, r94
0000353c  fm             r79, r20, r20
00003540  fs             r78, r56, r11
00003544  shufb          r17, r17, r43, r95
00003548  fma            r77, r84, r56, r14
0000354c  shufb          r103, r103, r13, r48
00003550  fs             r58, r66, r93
00003554  shufb          r23, r23, r43, r96
00003558  frest          r46, r45
0000355c  fma            r70, r78, r78, r79
00003560  fma            r67, r83, r44, r77
00003564  fi             r37, r45, r46
00003568  fcgt           r59, r58, r86
0000356c  selb           r40, r58, r86, r59
00003570  fma            r62, r68, r68, r70
00003574  fnms           r38, r85, r40, r55
00003578  fnms           r39, r84, r40, r54
0000357c  fcgt           r19, r37, r47
00003580  fs             r60, r67, r93
00003584  frest          r36, r37
00003588  fs             r24, r37, r101
0000358c  lnop
00003590  fnms           r2, r83, r40, r41
00003594  frsqest        r63, r62
00003598  selb           r107, r86, r100, r19
0000359c  shufb          r6, r38, r39, r92
000035a0  fi             r3, r37, r36
000035a4  shufb          r8, r38, r39, r99
000035a8  fcgt           r61, r60, r86
000035ac  shufb          r35, r38, r39, r90
000035b0  fi             r42, r62, r63
000035b4  shufb          r22, r38, r39, r91
000035b8  selb           r4, r60, r86, r61
000035bc  shufb          r104, r6, r2, r89
000035c0  shufb          r18, r8, r2, r98
000035c4  fnms           r15, r85, r4, r57
000035c8  fnms           r21, r84, r4, r56
000035cc  shufb          r11, r35, r2, r87
000035d0  fm             r76, r24, r3
000035d4  shufb          r12, r22, r2, r88
000035d8  fnms           r14, r83, r4, r44
000035dc  stqd           r104, 0xA0(r80)
000035e0  frest          r43, r42
000035e4  stqd           r11, 0(r80)
000035e8  stqd           r18, 0xF0(r80)
000035ec  shufb          r5, r15, r21, r99
000035f0  fm             r70, r76, r107
000035f4  shufb          r20, r15, r21, r90
000035f8  fi             r7, r42, r43
000035fc  shufb          r10, r15, r21, r91
00003600  shufb          r9, r15, r21, r92
00003604  shufb          r13, r5, r14, r98
00003608  shufb          r79, r20, r14, r87
0000360c  shufb          r78, r10, r14, r88
00003610  fma            r24, r75, r70, r30
00003614  shufb          r77, r9, r14, r89
00003618  fma            r19, r72, r70, r29
0000361c  stqd           r13, 0x130(r80)
00003620  fma            r21, r69, r70, r26
00003624  stqd           r79, 0x40(r80)
00003628  fnms           r59, r75, r70, r74
0000362c  stqd           r12, 0x50(r80)
00003630  fnms           r58, r72, r70, r73
00003634  stqd           r77, 0xE0(r80)
00003638  fnms           r57, r69, r70, r71
0000363c  hbrr           unk_37F8, loc_32B0
00003640  fs             r6, r24, r33
00003644  stqd           r78, 0x90(r80)
00003648  fs             r8, r19, r34
0000364c  fs             r10, r21, r31
00003650  fm             r68, r85, r59
00003654  fa             r97, r97, r7
00003658  fm             r67, r6, r6
0000365c  fma            r66, r84, r58, r68
00003660  fma            r65, r8, r8, r67
00003664  fma            r64, r83, r57, r66
00003668  fma            r62, r10, r10, r65
0000366c  fs             r60, r64, r93
00003670  frsqest        r63, r62
00003674  fcgt           r61, r60, r86
00003678  fi             r54, r62, r63
0000367c  selb           r56, r60, r86, r61
00003680  fnms           r46, r84, r56, r58
00003684  fnms           r45, r85, r56, r59
00003688  fnms           r41, r83, r56, r57
0000368c  frest          r55, r54
00003690  shufb          r44, r45, r46, r99
00003694  fi             r35, r54, r55
00003698  shufb          r43, r45, r46, r90
0000369c  shufb          r42, r45, r46, r91
000036a0  shufb          r40, r45, r46, r92
000036a4  shufb          r39, r44, r41, r98
000036a8  shufb          r38, r43, r41, r87
000036ac  shufb          r36, r42, r41, r88
000036b0  fs             r27, r35, r102
000036b4  frest          r5, r35
000036b8  fcgt           r7, r35, r47
000036bc  shufb          r37, r40, r41, r89
000036c0  stqd           r39, 0x120(r80)
000036c4  selb           r25, r86, r100, r7
000036c8  fi             r28, r35, r5
000036cc  stqd           r38, 0x30(r80)
000036d0  stqd           r36, 0x80(r80)
000036d4  stqd           r37, 0xD0(r80)
000036d8  fm             r22, r27, r28
000036dc  fm             r20, r22, r25
000036e0  fma            r58, r6, r20, r33
000036e4  fma            r56, r8, r20, r34
000036e8  fma            r54, r10, r20, r31
000036ec  fnms           r9, r6, r20, r24
000036f0  fnms           r104, r8, r20, r19
000036f4  fnms           r79, r10, r20, r21
000036f8  fs             r57, r58, r16
000036fc  fs             r55, r56, r17
00003700  fs             r45, r54, r23
00003704  fm             r18, r85, r9
00003708  fm             r3, r57, r57
0000370c  fma            r13, r84, r104, r18
00003710  fma            r11, r55, r55, r3
00003714  fma            r12, r83, r79, r13
00003718  fma            r4, r45, r45, r11
0000371c  fs             r2, r12, r93
00003720  frsqest        r15, r4
00003724  fcgt           r14, r2, r86
00003728  fi             r107, r4, r15
0000372c  selb           r78, r2, r86, r14
00003730  fnms           r74, r85, r78, r9
00003734  fnms           r76, r84, r78, r104
00003738  fnms           r71, r83, r78, r79
0000373c  frest          r77, r107
00003740  shufb          r75, r74, r76, r99
00003744  fi             r63, r107, r77
00003748  shufb          r73, r74, r76, r90
0000374c  shufb          r72, r74, r76, r91
00003750  shufb          r70, r74, r76, r92
00003754  shufb          r69, r75, r71, r98
00003758  shufb          r68, r73, r71, r87
0000375c  shufb          r67, r72, r71, r88
00003760  fs             r61, r63, r103
00003764  frest          r64, r63
00003768  fcgt           r65, r63, r47
0000376c  shufb          r66, r70, r71, r89
00003770  stqd           r69, 0x110(r80)
00003774  selb           r60, r86, r100, r65
00003778  fi             r62, r63, r64
0000377c  stqd           r68, 0x20(r80)
00003780  stqd           r67, 0x70(r80)
00003784  stqd           r66, 0xC0(r80)
00003788  fm             r59, r61, r62
0000378c  fm             r46, r59, r60
00003790  fnms           r40, r57, r46, r58
00003794  fnms           r39, r55, r46, r56
00003798  fnms           r38, r45, r46, r54
0000379c  fm             r44, r85, r40
000037a0  fma            r43, r84, r39, r44
000037a4  fma            r30, r83, r38, r43
000037a8  fs             r41, r30, r93
000037ac  fcgt           r42, r41, r86
000037b0  selb           r36, r41, r86, r42
000037b4  fnms           r35, r85, r36, r40
000037b8  fnms           r37, r84, r36, r39
000037bc  fnms           r32, r83, r36, r38
000037c0  shufb          r34, r35, r37, r99
000037c4  shufb          r33, r35, r37, r90
000037c8  shufb          r7, r35, r37, r91
000037cc  shufb          r31, r35, r37, r92
000037d0  shufb          r29, r34, r32, r98
000037d4  shufb          r28, r33, r32, r87
000037d8  shufb          r27, r7, r32, r88
000037dc  shufb          r26, r31, r32, r89
000037e0  stqd           r29, 0x100(r80)
000037e4  stqd           r28, 0x10(r80)
000037e8  stqd           r27, 0x60(r80)
000037ec  stqd           r26, 0xB0(r80)
000037f0  ai             r80, r80, 0x140
000037f4  clgt           r72, r52, r81
000037f8  brnz           r72, loc_32B0
000037fc  lr             r107, r53
00003800  a              r108, r108, r110
00003804  clgt           r81, r112, r107
00003808  nop            r127
0000380c  brnz           r81, loc_2C40
00003810  cuflt          r90, r113, 0
00003814  hbrr           unk_385C, Et__StreamBuffer__WriteBackCache_0
00003818  ilhu           r89, 0x3F80
0000381c  lqr            r99, xmmword_19E40
00003820  lr             r3, r106
00003824  lqr            r98, xmmword_19E50
00003828  ila            r83, unk_10203
0000382c  lqr            r96, xmmword_19E60
00003830  il             r105, 0x270
00003834  lqr            r95, xmmword_19E70
00003838  frest          r91, r90
0000383c  shufb          r92, r97, r97, r99
00003840  shufb          r94, r97, r97, r98
00003844  shufb          r84, r97, r97, r96
00003848  fi             r88, r90, r91
0000384c  shufb          r85, r97, r97, r95
00003850  fa             r111, r92, r94
00003854  fa             r93, r84, r85
00003858  fm             r87, r89, r88
0000385c  brsl           lr, Et__StreamBuffer__WriteBackCache_0
00003860  lqd            lr, 0x280(sp)
00003864  a              sp, sp, r105
00003868  fa             r106, r111, r93
0000386c  lqd            r80, -0x10(sp)
00003870  lqd            r81, -0x20(sp)
00003874  fnms           r86, r87, r90, r89
00003878  hbr            unk_391C, lr
0000387c  lqd            r82, -0x30(sp)
00003880  lqd            r91, -0xC0(sp)
00003884  lqd            r84, -0x50(sp)
00003888  lqd            r85, -0x60(sp)
0000388c  fma            r112, r86, r88, r87
00003890  lqd            r92, -0xD0(sp)
00003894  lqd            r94, -0xF0(sp)
00003898  lqd            r95, -0x100(sp)
0000389c  lqd            r96, -0x110(sp)
000038a0  lqd            r93, -0xE0(sp)
000038a4  shufb          r110, r112, r112, r83
000038a8  lqd            r97, -0x120(sp)
000038ac  lqd            r98, -0x130(sp)
000038b0  lqd            r99, -0x140(sp)
000038b4  fm             r113, r106, r110
000038b8  lqd            r89, -0xA0(sp)
000038bc  lqd            r90, -0xB0(sp)
000038c0  lqd            r100, -0x150(sp)
000038c4  lqd            r101, -0x160(sp)
000038c8  nop            r127
000038cc  lqd            r102, -0x170(sp)
000038d0  lr             r3, r113
000038d4  lqd            r103, -0x180(sp)
000038d8  lqd            r86, -0x70(sp)
000038dc  lqd            r87, -0x80(sp)
000038e0  lqd            r88, -0x90(sp)
000038e4  lqd            r104, -0x190(sp)
000038e8  lqd            r105, -0x1A0(sp)
000038ec  lqd            r107, -0x1C0(sp)
000038f0  lqd            r83, -0x40(sp)
000038f4  lqd            r108, -0x1D0(sp)
000038f8  hbrp
000038fc  lqd            r109, -0x1E0(sp)
00003900  lqd            r106, -0x1B0(sp)
00003904  lqd            r110, -0x1F0(sp)
00003908  lqd            r111, -0x200(sp)
0000390c  lqd            r112, -0x210(sp)
00003910  lqd            r114, -0x230(sp)
00003914  lqd            r113, -0x220(sp)
00003918  lqd            r126, -0x240(sp)
0000391c  bi             lr
00003920  il             r67, 0x2C
00003924  ai             r66, r106, 0x2C
00003928  lqx            r65, r106, r67
0000392c  rotqby         r14, r65, r66
00003930  br             loc_2F80
00003934  il             r28, 0x2C
00003938  ai             r27, r105, 0x2C
0000393c  lqx            r26, r105, r28
00003940  rotqby         r14, r26, r27
00003944  br             loc_2C70
00003948  ceqi           r49, r8, -1
0000394c  brnz           r49, loc_29A0
00003950  lr             r7, r9
00003954  lnop
00003958  a              r51, r4, r7
0000395c  lqx            r50, r4, r7
00003960  rotqby         r106, r50, r51
00003964  br             loc_29A4

Etc::Fur::RibbonProcessStage::ApplyHairData
00003968  il             r11, 4
0000396c  lqd            r31, 0(r3)
00003970  il             r32, 8
00003974  stqd           r80, var_10(sp)
00003978  ai             r26, r3, 4
0000397c  stqd           r81, var_20(sp)
00003980  il             r27, 0xC
00003984  stqd           r85, var_60(sp)
00003988  ai             r14, r3, 8
0000398c  stqd           lr, arg_10(sp)
00003990  ai             r15, r3, 0xC
00003994  stqd           r82, var_30(sp)
00003998  il             r20, 0x14
0000399c  stqd           r83, var_40(sp)
000039a0  il             r19, 0x1C
000039a4  stqd           r84, var_50(sp)
000039a8  ai             r12, r3, 0x14
000039ac  hbrp
000039b0  stqd           r86, var_70(sp)
000039b4  stqd           r87, var_80(sp)
000039b8  stqd           r88, var_90(sp)
000039bc  stqd           r89, var_A0(sp)
000039c0  stqd           r90, var_B0(sp)
000039c4  stqd           r91, var_C0(sp)
000039c8  stqd           r92, var_D0(sp)
000039cc  stqd           r93, var_E0(sp)
000039d0  stqd           r94, var_F0(sp)
000039d4  stqd           r95, var_100(sp)
000039d8  stqd           r96, var_110(sp)
000039dc  stqd           r97, var_120(sp)
000039e0  stqd           r98, var_130(sp)
000039e4  stqd           r99, var_140(sp)
000039e8  stqd           r100, var_150(sp)
000039ec  stqd           r126, var_160(sp)
000039f0  hbrp
000039f4  stqd           sp, var_190(sp)
000039f8  ai             sp, sp, -0x190
000039fc  lqx            r25, r3, r11
00003a00  rotqby         r29, r31, r3
00003a04  lqd            r28, 0x190+var_170(sp)
00003a08  cwd            r30, 0x190+var_190(sp)
00003a0c  lqx            r18, r3, r32
00003a10  cwd            r23, 0x190+var_190+4(sp)
00003a14  rotqby         r21, r25, r26
00003a18  lqx            r8, r3, r27
00003a1c  shufb          r22, r29, r28, r30
00003a20  cwd            r13, 0x190+var_190+8(sp)
00003a24  rotqby         r16, r18, r14
00003a28  lqd            r24, 0x20(r3)
00003a2c  shufb          r17, r21, r22, r23
00003a30  rotqby         r5, r8, r15
00003a34  lqx            r7, r3, r20
00003a38  lqx            r10, r3, r19
00003a3c  shufb          r6, r16, r17, r13
00003a40  ai             r4, r5, 4
00003a44  rotqby         r81, r24, r3
00003a48  ai             r3, r3, 0x1C
00003a4c  stqd           r6, 0x190+var_170(sp)
00003a50  lqx            r2, r5, r11
00003a54  rotqby         r80, r7, r12
00003a58  rotqby         r85, r10, r3
00003a5c  rotqby         r9, r2, r4
00003a60  nop            r127
00003a64  brz            r9, loc_4A5C
00003a68  il             r41, 0x18
00003a6c  hbrr           loc_3AB0, loc_3AD4
00003a70  ai             r40, r5, 0x18
00003a74  fsmbi          r7, 0
00003a78  ilhu           r35, 0xB9D3
00003a7c  lqx            r39, r5, r41
00003a80  il             r8, 0
00003a84  fsmbi          r10, 0
00003a88  iohl           r35, 0x1B0A
00003a8c  lr             r11, r35
00003a90  nop            r127
00003a94  rotqby         r6, r39, r40
00003a98  lr             r4, r6
00003a9c  lqd            r38, 0(r6)
00003aa0  rotqby         r37, r38, r6
00003aa4  lqd            r36, 0(r37)
00003aa8  rotqby         r34, r36, r37
00003aac  ceq            r33, r34, r35
00003ab0  brz            r33, loc_3AD4
00003ab4  br             loc_4AB0
00003ab8  lqd            r46, 0(r4)
00003abc  hbrr           loc_3AE4, loc_3AB8
00003ac0  rotqby         r45, r46, r4
00003ac4  lqd            r44, 0(r45)
00003ac8  rotqby         r43, r44, r45
00003acc  ceq            r42, r43, r11
00003ad0  brnz           r42, loc_4AA0
00003ad4  ai             r8, r8, 1
00003ad8  ai             r4, r4, 4
00003adc  ceq            r47, r9, r8
00003ae0  ai             r10, r10, 4
00003ae4  brz            r47, loc_3AB8
00003ae8  il             r86, 0
00003aec  brnz           r9, loc_4AC0
00003af0  il             r84, 0
00003af4  ai             r3, sp, 0x190+var_170
00003af8  il             r4, 0x150
00003afc  lnop
00003b00  il             r5, 0x10
00003b04  brsl           lr, Et__Mem__FrameAllocator__Allocate
00003b08  il             r29, 0xC
00003b0c  hbrr           loc_3B30, JobDmaLargeCmd
00003b10  ai             r28, r80, 0xC
00003b14  lqr            r6, 0x1A580
00003b18  lr             r83, r3
00003b1c  lqx            r27, r80, r29
00003b20  il             r5, 0x150
00003b24  il             r7, 0x40
00003b28  il             r99, 1
00003b2c  rotqby         r4, r27, r28
00003b30  brsl           lr, JobDmaLargeCmd
00003b34  hbrr           unk_3BAC, Et__Mem__FrameAllocator__GetFreeSizeBytes
00003b38  lqr            r26, 0x1A580
00003b3c  shl            r98, r99, r26
00003b40  brsl           r3, sub_3B44
00003b44  ai             r3, r3, 8
00003b48  bid            r3
00003b4c  il             r93, 2
00003b50  wrch           ch22, r98
00003b54  wrch           ch23, r93
00003b58  rdch           r2, ch24
00003b5c  brsl           r2, unk_3B60
00003b60  ai             r2, r2, 8
00003b64  bie            r2
00003b68  lqr            r89, 0x1A5A0
00003b6c  il             r98, 0x2000
00003b70  il             r99, 1
00003b74  lnop
00003b78  a              r82, r85, r81
00003b7c  lqd            r100, 0x10(r83)
00003b80  ilhu           r81, 0xCCCD
00003b84  ai             r3, sp, 0x20
00003b88  ai             r90, r89, 1
00003b8c  lr             r89, r85
00003b90  iohl           r81, 0xCCCC
00003b94  stqr           r90, 0x1A5A0
00003b98  lr             r90, r85
00003b9c  rotqby         r25, r100, r83
00003ba0  il             r100, 0x100
00003ba4  lnop
00003ba8  ai             r95, r25, 0xA0
00003bac  brsl           lr, Et__Mem__FrameAllocator__GetFreeSizeBytes
00003bb0  mpyu           r21, r85, r81
00003bb4  lqd            r24, 0x10(r83)
00003bb8  heqi           lr, r95, 0
00003bbc  hbrr           unk_3C04, unk_3BE0
00003bc0  clz            r10, r95
00003bc4  clz            r6, r3
00003bc8  il             r7, 1
00003bcc  fsmbi          r22, 0
00003bd0  sf             r10, r6, r10
00003bd4  lr             r4, r3
00003bd8  shl            r7, r7, r10
00003bdc  shl            r6, r95, r10
00003be0  or             r11, r22, r7
00003be4  rotqmbii       r7, r7, -1
00003be8  clgt           r9, r6, r4
00003bec  lnop
00003bf0  sf             r10, r6, r4
00003bf4  rotqmbii       r6, r6, -1
00003bf8  selb           r22, r11, r22, r9
00003bfc  lnop
00003c00  selb           r4, r10, r4, r9
00003c04  brnz           r7, loc_3BE0
00003c08  mpyu           r20, r82, r81
00003c0c  hbrr           unk_3CBC, Et__Mem__FrameAllocator__Allocate
00003c10  ilhu           r23, 0xCCCC
00003c14  mpyhhu         r11, r82, r81
00003c18  iohl           r23, 0xCCCD
00003c1c  lnop
00003c20  mpyhhu         r19, r85, r81
00003c24  rotqby         r8, r24, r83
00003c28  mpyu           r14, r85, r23
00003c2c  mpyu           r7, r82, r23
00003c30  andi           r79, r22, -4
00003c34  mpyhhu         r5, r85, r23
00003c38  mpyhhu         r18, r82, r23
00003c3c  shli           r12, r21, 0x10
00003c40  shli           r13, r20, 0x10
00003c44  mpyh           r88, r22, r8
00003c48  mpyh           r92, r8, r79
00003c4c  rotmi          r9, r21, -0x10
00003c50  rotmi          r10, r20, -0x10
00003c54  shli           r16, r19, 0x10
00003c58  shli           r15, r11, 0x10
00003c5c  mpyu           r76, r79, r8
00003c60  rotmi          r4, r11, -0x10
00003c64  rotmi          r2, r19, -0x10
00003c68  cg             r3, r14, r12
00003c6c  cg             r97, r7, r13
00003c70  a              r17, r14, r12
00003c74  a              r80, r7, r13
00003c78  addx           r3, r5, r9
00003c7c  addx           r97, r18, r10
00003c80  cg             r78, r17, r16
00003c84  cg             r77, r80, r15
00003c88  a              r75, r88, r92
00003c8c  shli           r74, r79, 6
00003c90  shli           r73, r79, 4
00003c94  addx           r78, r3, r2
00003c98  addx           r77, r97, r4
00003c9c  a              r91, r75, r76
00003ca0  rotmi          r88, r78, -2
00003ca4  lnop
00003ca8  rotmi          r97, r77, -2
00003cac  lr             r4, r91
00003cb0  a              r87, r73, r74
00003cb4  il             r5, 0x10
00003cb8  ai             r3, sp, 0x20
00003cbc  brsl           lr, Et__Mem__FrameAllocator__Allocate
00003cc0  lr             r5, r91
00003cc4  lnop
00003cc8  lr             r4, r3
00003ccc  lr             r3, r83
00003cd0  clgt           r81, r97, r88
00003cd4  brsl           lr, Et__StreamBuffer__SetCacheBuffer
00003cd8  lr             r3, r83
00003cdc  lr             r4, r88
00003ce0  lr             r5, r97
00003ce4  brsl           lr, Et__StreamBuffer__SetCacheElementRange
00003ce8  lr             r4, r87
00003cec  il             r5, 0x10
00003cf0  ai             r3, sp, 0x20
00003cf4  brsl           lr, Et__Mem__FrameAllocator__Allocate
00003cf8  lr             r5, r87
00003cfc  lnop
00003d00  lr             r4, r3
00003d04  lr             r3, r86
00003d08  nop            r127
00003d0c  brsl           lr, Et__StreamBuffer__SetCacheBuffer
00003d10  lr             r3, r86
00003d14  lr             r4, r85
00003d18  lr             r5, r82
00003d1c  brsl           lr, Et__StreamBuffer__SetCacheElementRange
00003d20  lr             r4, r87
00003d24  il             r5, 0x10
00003d28  ai             r3, sp, 0x20
00003d2c  brsl           lr, Et__Mem__FrameAllocator__Allocate
00003d30  lr             r5, r87
00003d34  lnop
00003d38  lr             r4, r3
00003d3c  lr             r3, r84
00003d40  nop            r127
00003d44  brsl           lr, Et__StreamBuffer__SetCacheBuffer
00003d48  lr             r3, r84
00003d4c  lr             r4, r85
00003d50  lr             r5, r82
00003d54  brsl           lr, Et__StreamBuffer__SetCacheElementRange
00003d58  il             r72, 0x2C
00003d5c  ai             r69, r83, 0x2C
00003d60  ai             r67, r86, 0x2C
00003d64  lqx            r70, r84, r72
00003d68  ai             r71, r84, 0x2C
00003d6c  lqx            r68, r83, r72
00003d70  lqx            r66, r86, r72
00003d74  rotqby         r94, r70, r71
00003d78  rotqby         r96, r68, r69
00003d7c  rotqby         r95, r66, r67
00003d80  brz            r81, unk_49E0
00003d84  lqd            r30, 0x20(r83)
00003d88  rotqby         r80, r30, r83
00003d8c  clgt           r85, r80, r88
00003d90  brnz           r85, unk_4A8C
00003d94  il             r35, 0x2C
00003d98  ai             r34, r83, 0x2C
00003d9c  lqx            r33, r83, r35
00003da0  rotqby         r13, r33, r34
00003da4  a              r32, r80, r13
00003da8  clgt           r31, r32, r88
00003dac  brnz           r31, unk_4020
00003db0  il             r54, 0x3C
00003db4  hbrr           unk_3E2C, Et__StreamBuffer__CompressCacheBuffer
00003db8  il             r53, 0xC
00003dbc  lqd            r52, 0x30(r83)
00003dc0  ai             r49, r83, 0x3C
00003dc4  lqx            r48, r83, r54
00003dc8  ai             r47, r83, 0xC
00003dcc  lqx            r46, r83, r53
00003dd0  lqd            r51, 0x10(r83)
00003dd4  rotqby         r50, r52, r83
00003dd8  rotqby         r43, r48, r49
00003ddc  rotqby         r45, r46, r47
00003de0  rotqby         r39, r51, r83
00003de4  andi           r6, r50, 0x40
00003de8  lqd            r42, 0x10(r43)
00003dec  and            r44, r45, r98
00003df0  ceqi           r40, r44, 0
00003df4  rotqby         r41, r42, r43
00003df8  selb           r81, r41, r39, r40
00003dfc  brz            r6, unk_3EE8
00003e00  il             r3, 0x28
00003e04  ai             r15, r83, 0x28
00003e08  a              r79, r80, r13
00003e0c  lqx            r2, r83, r3
00003e10  lr             r3, r83
00003e14  ai             r87, r83, 4
00003e18  rotqby         r4, r2, r15
00003e1c  sf             r77, r80, r4
00003e20  clgt           r78, r79, r4
00003e24  lnop
00003e28  selb           r92, r13, r77, r78
00003e2c  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
00003e30  il             r75, 4
00003e34  lqd            r74, 0x20(r83)
00003e38  il             r76, 0x1C
00003e3c  hbrr           unk_3E94, JobDmaLargeCmd
00003e40  mpyh           r70, r81, r92
00003e44  lqx            r82, r83, r75
00003e48  mpyh           r71, r92, r81
00003e4c  lqx            r91, r83, r76
00003e50  mpyu           r69, r81, r92
00003e54  lqr            r6, 0x1A590
00003e58  ai             r73, r83, 0x1C
00003e5c  lnop
00003e60  il             r7, 0x20
00003e64  rotqby         r72, r74, r83
00003e68  rotqby         r63, r82, r87
00003e6c  rotqby         r3, r91, r73
00003e70  mpyh           r66, r81, r72
00003e74  mpyh           r67, r72, r81
00003e78  mpyu           r65, r81, r72
00003e7c  a              r68, r70, r71
00003e80  a              r5, r68, r69
00003e84  a              r64, r66, r67
00003e88  a              r62, r64, r65
00003e8c  lnop
00003e90  a              r4, r62, r63
00003e94  brsl           lr, JobDmaLargeCmd
00003e98  lqr            r61, 0x1A590
00003e9c  shl            r60, r99, r61
00003ea0  brsl           r3, unk_3EA4
00003ea4  ai             r3, r3, 8
00003ea8  bid            r3
00003eac  wrch           ch22, r60
00003eb0  wrch           ch23, r93
00003eb4  rdch           r2, ch24
00003eb8  brsl           r2, unk_3EBC
00003ebc  ai             r2, r2, 8
00003ec0  bie            r2
00003ec4  lqr            r58, 0x1A5B0
00003ec8  il             r59, 0x2C
00003ecc  lnop
00003ed0  ai             r56, r83, 0x2C
00003ed4  lqx            r55, r83, r59
00003ed8  ai             r57, r58, 1
00003edc  stqr           r57, 0x1A5B0
00003ee0  nop            r127
00003ee4  rotqby         r13, r55, r56
00003ee8  il             r40, 0x24
00003eec  lqd            r6, 0x30(r83)
00003ef0  ai             r7, r83, 0x24
00003ef4  lqd            r26, 0x20(r83)
00003ef8  il             r38, 4
00003efc  lqx            r37, r83, r40
00003f00  il             r23, 0x1C
00003f04  cwd            r27, 0(r83)
00003f08  mpyh           r33, r81, r13
00003f0c  lqx            r8, r83, r38
00003f10  mpyh           r34, r13, r81
00003f14  mpyu           r30, r81, r13
00003f18  ai             r35, r83, 4
00003f1c  shufb          r36, r100, r6, r27
00003f20  ai             r12, r83, 0x1C
00003f24  rotqby         r31, r37, r7
00003f28  il             r7, 0x40
00003f2c  rotqby         r19, r8, r35
00003f30  stqd           r36, 0x30(r83)
00003f34  sf             r32, r31, r88
00003f38  a              r85, r33, r34
00003f3c  lnop
00003f40  heqi           lr, r13, 0
00003f44  hbrr           unk_3F8C, unk_3F68
00003f48  clz            r18, r13
00003f4c  clz            r15, r32
00003f50  il             r16, 1
00003f54  fsmbi          r14, 0
00003f58  sf             r18, r15, r18
00003f5c  lr             r28, r32
00003f60  shl            r16, r16, r18
00003f64  shl            r15, r13, r18
00003f68  or             r9, r14, r16
00003f6c  rotqmbii       r16, r16, -1
00003f70  clgt           r17, r15, r28
00003f74  lnop
00003f78  sf             r18, r15, r28
00003f7c  rotqmbii       r15, r15, -1
00003f80  selb           r14, r9, r14, r17
00003f84  lnop
00003f88  selb           r28, r18, r28, r17
00003f8c  brnz           r16, loc_3F68
00003f90  a              r29, r31, r32
00003f94  hbrr           unk_3FCC, JobDmaLargeCmd
00003f98  a              r5, r85, r30
00003f9c  sf             r25, r28, r29
00003fa0  mpyh           r21, r81, r25
00003fa4  shufb          r24, r25, r26, r27
00003fa8  mpyh           r22, r25, r81
00003fac  mpyu           r20, r81, r25
00003fb0  stqd           r24, 0x20(r83)
00003fb4  lqx            r14, r83, r23
00003fb8  lqr            r6, 0x1A580
00003fbc  a              r11, r21, r22
00003fc0  a              r9, r11, r20
00003fc4  rotqby         r3, r14, r12
00003fc8  a              r4, r9, r19
00003fcc  brsl           lr, JobDmaLargeCmd
00003fd0  hbrr           unk_4010, Et__StreamBuffer__DecompressCacheBuffer
00003fd4  lqr            r5, 0x1A580
00003fd8  shl            r10, r99, r5
00003fdc  brsl           r3, unk_3FE0
00003fe0  ai             r3, r3, 8
00003fe4  bid            r3
00003fe8  wrch           ch22, r10
00003fec  wrch           ch23, r93
00003ff0  rdch           r2, ch24
00003ff4  brsl           r2, unk_3FF8
00003ff8  ai             r2, r2, 8
00003ffc  bie            r2
00004000  lqr            r18, 0x1A5A0
00004004  lr             r3, r83
00004008  ai             r16, r18, 1
0000400c  stqr           r16, 0x1A5A0
00004010  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
00004014  lqd            r17, 0x20(r83)
00004018  nop            r127
0000401c  rotqby         r80, r17, r83
00004020  sf             r54, r80, r88
00004024  lqd            r60, 0x30(r83)
00004028  il             r62, 0x1C
0000402c  lqd            r58, 0x10(r83)
00004030  il             r61, 0x54
00004034  cwd            r57, 0(r83)
00004038  ai             r53, r83, 0x1C
0000403c  lqx            r52, r83, r62
00004040  ai             r39, r83, 0x54
00004044  lqx            r50, r83, r61
00004048  rotqby         r59, r60, r83
0000404c  rotqby         r13, r58, r83
00004050  rotqby         r45, r52, r53
00004054  ori            r56, r59, 0x80
00004058  mpyh           r48, r54, r13
0000405c  rotqby         r81, r50, r39
00004060  mpyh           r49, r13, r54
00004064  shufb          r51, r56, r60, r57
00004068  mpyu           r47, r54, r13
0000406c  stqd           r51, 0x30(r83)
00004070  lqd            r43, 0x20(r86)
00004074  a              r46, r48, r49
00004078  a              r44, r46, r47
0000407c  lnop
00004080  a              r42, r44, r45
00004084  rotqby         r85, r43, r86
00004088  a              r81, r42, r81
0000408c  clgt           r41, r85, r90
00004090  brnz           r41, unk_4A78
00004094  il             r67, 0x2C
00004098  ai             r66, r86, 0x2C
0000409c  lqx            r65, r86, r67
000040a0  rotqby         r13, r65, r66
000040a4  a              r64, r85, r13
000040a8  clgt           r63, r64, r90
000040ac  brnz           r63, unk_4320
000040b0  il             r3, 0x3C
000040b4  hbrr           unk_412C, Et__StreamBuffer__CompressCacheBuffer
000040b8  il             r2, 0xC
000040bc  lqd            r4, 0x30(r86)
000040c0  ai             r78, r86, 0x3C
000040c4  lqx            r77, r86, r3
000040c8  ai             r76, r86, 0xC
000040cc  lqx            r75, r86, r2
000040d0  lqd            r15, 0x10(r86)
000040d4  rotqby         r79, r4, r86
000040d8  rotqby         r73, r77, r78
000040dc  rotqby         r74, r75, r76
000040e0  rotqby         r72, r15, r86
000040e4  andi           r71, r79, 0x40
000040e8  lqd            r91, 0x10(r73)
000040ec  and            r92, r74, r98
000040f0  ceqi           r82, r92, 0
000040f4  rotqby         r87, r91, r73
000040f8  selb           r82, r87, r72, r82
000040fc  brz            r71, unk_41E8
00004100  il             r38, 0x28
00004104  lr             r3, r86
00004108  ai             r7, r86, 0x28
0000410c  lnop
00004110  a              r35, r85, r13
00004114  lqx            r37, r86, r38
00004118  rotqby         r36, r37, r7
0000411c  sf             r34, r85, r36
00004120  clgt           r8, r35, r36
00004124  lnop
00004128  selb           r85, r13, r34, r8
0000412c  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
00004130  il             r32, 4
00004134  lqd            r31, 0x20(r86)
00004138  il             r33, 0x1C
0000413c  hbrr           unk_4194, JobDmaLargeCmd
00004140  mpyh           r24, r82, r85
00004144  lqx            r27, r86, r32
00004148  mpyh           r25, r85, r82
0000414c  lqx            r29, r86, r33
00004150  mpyu           r23, r82, r85
00004154  lqr            r6, 0x1A590
00004158  ai             r28, r86, 4
0000415c  lnop
00004160  ai             r30, r86, 0x1C
00004164  rotqby         r26, r31, r86
00004168  il             r7, 0x20
0000416c  rotqby         r14, r27, r28
00004170  rotqby         r3, r29, r30
00004174  mpyh           r21, r82, r26
00004178  mpyh           r11, r26, r82
0000417c  mpyu           r20, r82, r26
00004180  a              r22, r24, r25
00004184  a              r5, r22, r23
00004188  a              r12, r21, r11
0000418c  a              r19, r12, r20
00004190  a              r4, r19, r14
00004194  brsl           lr, JobDmaLargeCmd
00004198  lqr            r9, 0x1A590
0000419c  shl            r5, r99, r9
000041a0  brsl           r3, unk_41A4
000041a4  ai             r3, r3, 8
000041a8  bid            r3
000041ac  wrch           ch22, r5
000041b0  wrch           ch23, r93
000041b4  rdch           r2, ch24
000041b8  brsl           r2, unk_41BC
000041bc  ai             r2, r2, 8
000041c0  bie            r2
000041c4  lqr            r18, 0x1A5B0
000041c8  il             r10, 0x2C
000041cc  lnop
000041d0  ai             r17, r86, 0x2C
000041d4  lqx            r80, r86, r10
000041d8  ai             r16, r18, 1
000041dc  stqr           r16, 0x1A5B0
000041e0  nop            r127
000041e4  rotqby         r13, r80, r17
000041e8  il             r71, 0x24
000041ec  lqd            r54, 0x20(r86)
000041f0  ai             r68, r86, 0x24
000041f4  lqd            r70, 0x30(r86)
000041f8  il             r69, 4
000041fc  lqx            r67, r86, r71
00004200  il             r51, 0x1C
00004204  cwd            r55, 0(r86)
00004208  mpyh           r62, r82, r13
0000420c  lqx            r64, r86, r69
00004210  mpyh           r63, r13, r82
00004214  mpyu           r59, r82, r13
00004218  ai             r65, r86, 4
0000421c  shufb          r66, r100, r70, r55
00004220  ai             r47, r86, 0x1C
00004224  rotqby         r60, r67, r68
00004228  il             r7, 0x40
0000422c  rotqby         r45, r64, r65
00004230  stqd           r66, 0x30(r86)
00004234  sf             r61, r60, r90
00004238  a              r58, r62, r63
0000423c  lnop
00004240  heqi           lr, r13, 0
00004244  hbrr           unk_428C, unk_4268
00004248  clz            r18, r13
0000424c  clz            r15, r61
00004250  il             r16, 1
00004254  fsmbi          r14, 0
00004258  sf             r18, r15, r18
0000425c  lr             r56, r61
00004260  shl            r16, r16, r18
00004264  shl            r15, r13, r18
00004268  or             r9, r14, r16
0000426c  rotqmbii       r16, r16, -1
00004270  clgt           r17, r15, r56
00004274  lnop
00004278  sf             r18, r15, r56
0000427c  rotqmbii       r15, r15, -1
00004280  selb           r14, r9, r14, r17
00004284  lnop
00004288  selb           r56, r18, r56, r17
0000428c  brnz           r16, loc_4268
00004290  a              r57, r60, r61
00004294  hbrr           unk_42CC, JobDmaLargeCmd
00004298  a              r5, r58, r59
0000429c  sf             r53, r56, r57
000042a0  mpyh           r50, r82, r53
000042a4  shufb          r52, r53, r54, r55
000042a8  mpyh           r39, r53, r82
000042ac  mpyu           r49, r82, r53
000042b0  stqd           r52, 0x20(r86)
000042b4  lqx            r46, r86, r51
000042b8  lqr            r6, 0x1A580
000042bc  a              r48, r50, r39
000042c0  a              r44, r48, r49
000042c4  rotqby         r3, r46, r47
000042c8  a              r4, r44, r45
000042cc  brsl           lr, JobDmaLargeCmd
000042d0  hbrr           unk_4310, Et__StreamBuffer__DecompressCacheBuffer
000042d4  lqr            r43, 0x1A580
000042d8  shl            r42, r99, r43
000042dc  brsl           r3, unk_42E0
000042e0  ai             r3, r3, 8
000042e4  bid            r3
000042e8  wrch           ch22, r42
000042ec  wrch           ch23, r93
000042f0  rdch           r2, ch24
000042f4  brsl           r2, unk_42F8
000042f8  ai             r2, r2, 8
000042fc  bie            r2
00004300  lqr            r41, 0x1A5A0
00004304  lr             r3, r86
00004308  ai             r40, r41, 1
0000430c  stqr           r40, 0x1A5A0
00004310  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
00004314  lqd            r6, 0x20(r86)
00004318  nop            r127
0000431c  rotqby         r85, r6, r86
00004320  il             r3, 0x1C
00004324  lqd            r17, 0x30(r86)
00004328  il             r2, 0x54
0000432c  cwd            r15, 0(r86)
00004330  ai             r78, r86, 0x1C
00004334  lqx            r77, r86, r3
00004338  ai             r76, r86, 0x54
0000433c  lqx            r75, r86, r2
00004340  lqd            r13, 0x10(r86)
00004344  rotqby         r4, r17, r86
00004348  rotqby         r91, r77, r78
0000434c  rotqby         r92, r75, r76
00004350  ori            r72, r4, 0xC0
00004354  rotqby         r87, r13, r86
00004358  shufb          r74, r72, r17, r15
0000435c  stqd           r74, 0x30(r86)
00004360  lqd            r73, 0x20(r84)
00004364  rotqby         r80, r73, r84
00004368  clgt           r82, r80, r89
0000436c  brnz           r82, unk_4A64
00004370  il             r9, 0x2C
00004374  ai             r5, r84, 0x2C
00004378  lqx            r10, r84, r9
0000437c  rotqby         r13, r10, r5
00004380  a              r18, r80, r13
00004384  clgt           r16, r18, r89
00004388  nop            r127
0000438c  brnz           r16, unk_4608
00004390  il             r8, 0x3C
00004394  hbrr           unk_440C, Et__StreamBuffer__CompressCacheBuffer
00004398  il             r34, 0xC
0000439c  lqd            r33, 0x30(r84)
000043a0  ai             r30, r84, 0x3C
000043a4  lqx            r29, r84, r8
000043a8  ai             r28, r84, 0xC
000043ac  lqx            r27, r84, r34
000043b0  lqd            r32, 0x10(r84)
000043b4  rotqby         r31, r33, r84
000043b8  rotqby         r24, r29, r30
000043bc  rotqby         r26, r27, r28
000043c0  rotqby         r21, r32, r84
000043c4  andi           r20, r31, 0x40
000043c8  lqd            r23, 0x10(r24)
000043cc  and            r25, r26, r98
000043d0  ceqi           r11, r25, 0
000043d4  rotqby         r22, r23, r24
000043d8  selb           r82, r22, r21, r11
000043dc  brz            r20, unk_44C8
000043e0  il             r64, 0x28
000043e4  lr             r3, r84
000043e8  ai             r63, r84, 0x28
000043ec  lnop
000043f0  a              r60, r80, r13
000043f4  lqx            r62, r84, r64
000043f8  rotqby         r61, r62, r63
000043fc  sf             r58, r80, r61
00004400  clgt           r59, r60, r61
00004404  lnop
00004408  selb           r80, r13, r58, r59
0000440c  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
00004410  il             r56, 4
00004414  lqd            r55, 0x20(r84)
00004418  il             r57, 0x1C
0000441c  hbrr           unk_4474, JobDmaLargeCmd
00004420  mpyh           r49, r82, r80
00004424  lqx            r51, r84, r56
00004428  mpyh           r50, r80, r82
0000442c  lqx            r53, r84, r57
00004430  mpyu           r48, r82, r80
00004434  lqr            r6, 0x1A590
00004438  ai             r52, r84, 4
0000443c  lnop
00004440  ai             r54, r84, 0x1C
00004444  rotqby         r39, r55, r84
00004448  il             r7, 0x20
0000444c  rotqby         r42, r51, r52
00004450  rotqby         r3, r53, r54
00004454  mpyh           r45, r82, r39
00004458  mpyh           r46, r39, r82
0000445c  mpyu           r44, r82, r39
00004460  a              r47, r49, r50
00004464  a              r5, r47, r48
00004468  a              r43, r45, r46
0000446c  a              r41, r43, r44
00004470  a              r4, r41, r42
00004474  brsl           lr, JobDmaLargeCmd
00004478  lqr            r40, 0x1A590
0000447c  shl            r6, r99, r40
00004480  brsl           r3, unk_4484
00004484  ai             r3, r3, 8
00004488  bid            r3
0000448c  wrch           ch22, r6
00004490  wrch           ch23, r93
00004494  rdch           r2, ch24
00004498  brsl           r2, unk_449C
0000449c  ai             r2, r2, 8
000044a0  bie            r2
000044a4  lqr            r7, 0x1A5B0
000044a8  il             r38, 0x2C
000044ac  lnop
000044b0  ai             r36, r84, 0x2C
000044b4  lqx            r35, r84, r38
000044b8  ai             r37, r7, 1
000044bc  stqr           r37, 0x1A5B0
000044c0  nop            r127
000044c4  rotqby         r13, r35, r36
000044c8  il             r24, 0x24
000044cc  lqd            r23, 0x30(r84)
000044d0  ai             r11, r84, 0x24
000044d4  cwd            r12, 0(r84)
000044d8  il             r22, 4
000044dc  lqx            r20, r84, r24
000044e0  mpyh           r17, r82, r13
000044e4  lqd            r19, 0x20(r84)
000044e8  mpyh           r16, r13, r82
000044ec  lqx            r18, r84, r22
000044f0  ai             r9, r84, 4
000044f4  lnop
000044f8  il             r78, 0x1C
000044fc  shufb          r14, r100, r23, r12
00004500  mpyu           r10, r82, r13
00004504  lnop
00004508  ai             r73, r84, 0x1C
0000450c  rotqby         r3, r20, r11
00004510  il             r7, 0x40
00004514  stqd           r14, 0x30(r84)
00004518  a              r5, r17, r16
0000451c  rotqby         r71, r18, r9
00004520  sf             r2, r3, r89
00004524  lnop
00004528  heqi           lr, r13, 0
0000452c  hbrr           unk_4574, unk_4550
00004530  clz            r18, r13
00004534  clz            r15, r2
00004538  il             r16, 1
0000453c  fsmbi          r14, 0
00004540  sf             r18, r15, r18
00004544  lr             r4, r2
00004548  shl            r16, r16, r18
0000454c  shl            r15, r13, r18
00004550  or             r9, r14, r16
00004554  rotqmbii       r16, r16, -1
00004558  clgt           r17, r15, r4
0000455c  lnop
00004560  sf             r18, r15, r4
00004564  rotqmbii       r15, r15, -1
00004568  selb           r14, r9, r14, r17
0000456c  lnop
00004570  selb           r4, r18, r4, r17
00004574  brnz           r16, loc_4550
00004578  a              r5, r5, r10
0000457c  hbrr           unk_45B4, JobDmaLargeCmd
00004580  a              r15, r3, r2
00004584  sf             r72, r4, r15
00004588  mpyh           r76, r82, r72
0000458c  shufb          r79, r72, r19, r12
00004590  mpyh           r77, r72, r82
00004594  mpyu           r75, r82, r72
00004598  stqd           r79, 0x20(r84)
0000459c  lqx            r82, r84, r78
000045a0  lqr            r6, 0x1A580
000045a4  a              r74, r76, r77
000045a8  a              r70, r74, r75
000045ac  rotqby         r3, r82, r73
000045b0  a              r4, r70, r71
000045b4  brsl           lr, JobDmaLargeCmd
000045b8  hbrr           unk_45F8, Et__StreamBuffer__DecompressCacheBuffer
000045bc  lqr            r69, 0x1A580
000045c0  shl            r68, r99, r69
000045c4  brsl           r3, unk_45C8
000045c8  ai             r3, r3, 8
000045cc  bid            r3
000045d0  wrch           ch22, r68
000045d4  wrch           ch23, r93
000045d8  rdch           r2, ch24
000045dc  brsl           r2, unk_45E0
000045e0  ai             r2, r2, 8
000045e4  bie            r2
000045e8  lqr            r67, 0x1A5A0
000045ec  lr             r3, r84
000045f0  ai             r66, r67, 1
000045f4  stqr           r66, 0x1A5A0
000045f8  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
000045fc  lqd            r65, 0x20(r84)
00004600  nop            r127
00004604  rotqby         r80, r65, r84
00004608  sf             r51, r85, r90
0000460c  lqd            r54, 0x10(r84)
00004610  sf             r39, r80, r89
00004614  hbrr           unk_46CC, unk_49C4
00004618  il             r53, 0x1C
0000461c  lqd            r26, 0x30(r84)
00004620  mpyh           r46, r87, r51
00004624  cwd            r36, 0(r84)
00004628  mpyh           r47, r51, r87
0000462c  lqx            r6, r84, r53
00004630  a              r29, r88, r96
00004634  cwd            r28, 0(sp)
00004638  il             r52, 0x54
0000463c  rotqby         r50, r54, r84
00004640  mpyu           r41, r87, r51
00004644  cwd            r27, 4(sp)
00004648  clgt           r49, r29, r97
0000464c  lqx            r44, r84, r52
00004650  sf             r32, r88, r97
00004654  rotqby         r7, r26, r84
00004658  mpyh           r42, r50, r39
0000465c  lr             r35, r26
00004660  mpyh           r43, r39, r50
00004664  cwd            r26, 8(sp)
00004668  mpyu           r38, r50, r39
0000466c  ceqi           r21, r49, 0
00004670  ai             r48, r84, 0x1C
00004674  ai             r45, r84, 0x54
00004678  selb           r96, r32, r96, r21
0000467c  rotqby         r33, r6, r48
00004680  a              r40, r46, r47
00004684  rotqby         r87, r44, r45
00004688  a              r8, r42, r43
0000468c  a              r37, r40, r41
00004690  a              r34, r8, r38
00004694  ori            r13, r7, 0xC0
00004698  shli           r85, r96, 6
0000469c  lnop
000046a0  a              r25, r91, r37
000046a4  shufb          r31, r13, r35, r36
000046a8  a              r91, r33, r34
000046ac  a              r30, r88, r32
000046b0  a              r80, r25, r92
000046b4  lnop
000046b8  selb           r30, r30, r29, r21
000046bc  stqd           r31, 0x30(r84)
000046c0  a              r24, r91, r87
000046c4  a              r29, r81, r85
000046c8  ila            r25, unk_10203
000046cc  br             unk_49C4
000046d0  lqd            r60, 0x20(r81)
000046d4  lqd            r50, 0x40(r80)
000046d8  lqd            r41, 0(r80)
000046dc  lqd            r6, 0x10(r80)
000046e0  lqd            r49, 0x20(r80)
000046e4  lqd            r47, 0x30(r80)
000046e8  rotqbyi        r56, r60, 5
000046ec  lqd            r88, 0x70(r80)
000046f0  lqd            r87, 0x80(r80)
000046f4  lqd            r21, 0x90(r80)
000046f8  andi           r92, r56, 1
000046fc  lqd            r31, 0x60(r80)
00004700  lqd            r20, 0x50(r80)
00004704  andi           r54, r92, 0xFF
00004708  nop            r127
0000470c  lqd            r72, 0xB0(r80)
00004710  sfi            r53, r54, 1
00004714  shufb          r52, r54, r54, r25
00004718  lqd            r77, 0xD0(r80)
0000471c  shufb          r51, r53, r53, r25
00004720  lqd            r19, 0xE0(r80)
00004724  cuflt          r43, r52, 0
00004728  lqd            r79, 0xC0(r80)
0000472c  cuflt          r48, r51, 0
00004730  lqd            r71, 0xA0(r80)
00004734  lqd            r58, 0x100(r80)
00004738  lqd            r57, 0x110(r80)
0000473c  lqd            r55, 0x120(r80)
00004740  lqd            r59, 0x130(r80)
00004744  lqd            r39, 0xF0(r80)
00004748  fm             r46, r50, r48
0000474c  fm             r44, r49, r48
00004750  fm             r42, r47, r48
00004754  fm             r45, r6, r48
00004758  fma            r40, r41, r43, r46
0000475c  fma            r7, r41, r43, r44
00004760  fma            r8, r41, r43, r42
00004764  fma            r38, r41, r43, r45
00004768  stqd           r40, 0x40(r80)
0000476c  stqd           r7, 0x20(r80)
00004770  stqd           r8, 0x30(r80)
00004774  stqd           r38, 0x10(r80)
00004778  lqd            r37, 0x60(r81)
0000477c  hbrr           unk_49C8, loc_46D0
00004780  rotqbyi        r36, r37, 5
00004784  andi           r13, r36, 1
00004788  andi           r35, r13, 0xFF
0000478c  sfi            r34, r35, 1
00004790  shufb          r33, r35, r35, r25
00004794  shufb          r32, r34, r34, r25
00004798  cuflt          r22, r33, 0
0000479c  cuflt          r91, r32, 0
000047a0  fm             r85, r21, r91
000047a4  fm             r23, r88, r91
000047a8  fm             r18, r87, r91
000047ac  fm             r11, r31, r91
000047b0  fma            r14, r20, r22, r85
000047b4  fma            r16, r20, r22, r23
000047b8  fma            r17, r20, r22, r18
000047bc  fma            r9, r20, r22, r11
000047c0  stqd           r14, 0x90(r80)
000047c4  stqd           r16, 0x70(r80)
000047c8  stqd           r17, 0x80(r80)
000047cc  stqd           r9, 0x60(r80)
000047d0  lqd            r2, 0xA0(r81)
000047d4  rotqbyi        r3, r2, 5
000047d8  andi           r10, r3, 1
000047dc  andi           r5, r10, 0xFF
000047e0  sfi            r15, r5, 1
000047e4  shufb          r4, r5, r5, r25
000047e8  shufb          r12, r15, r15, r25
000047ec  cuflt          r73, r4, 0
000047f0  cuflt          r78, r12, 0
000047f4  fm             r76, r19, r78
000047f8  fm             r75, r72, r78
000047fc  fm             r82, r77, r78
00004800  fm             r74, r79, r78
00004804  fma            r70, r71, r73, r76
00004808  fma            r69, r71, r73, r75
0000480c  fma            r67, r71, r73, r82
00004810  fma            r68, r71, r73, r74
00004814  stqd           r70, 0xE0(r80)
00004818  stqd           r69, 0xB0(r80)
0000481c  stqd           r67, 0xD0(r80)
00004820  stqd           r68, 0xC0(r80)
00004824  lqd            r66, 0xE0(r81)
00004828  rotqbyi        r65, r66, 5
0000482c  andi           r64, r65, 1
00004830  andi           r63, r64, 0xFF
00004834  sfi            r62, r63, 1
00004838  shufb          r61, r63, r63, r25
0000483c  shufb          r60, r62, r62, r25
00004840  cuflt          r52, r61, 0
00004844  cuflt          r56, r60, 0
00004848  fm             r92, r59, r56
0000484c  fm             r54, r58, r56
00004850  fm             r53, r57, r56
00004854  fm             r51, r55, r56
00004858  fma            r50, r39, r52, r92
0000485c  fma            r49, r39, r52, r54
00004860  fma            r48, r39, r52, r53
00004864  fma            r6, r39, r52, r51
00004868  stqd           r50, 0x130(r80)
0000486c  stqd           r49, 0x100(r80)
00004870  stqd           r48, 0x110(r80)
00004874  stqd           r6, 0x120(r80)
00004878  ai             r80, r80, 0x140
0000487c  lqd            r47, 0x30(r81)
00004880  lqd            r43, 0x10(r81)
00004884  lqd            r41, 0(r24)
00004888  lqd            r85, 0x50(r24)
0000488c  lqd            r19, 0xA0(r24)
00004890  lqd            r64, 0xF0(r24)
00004894  rotqbyi        r46, r47, 6
00004898  rotqbyi        r44, r47, 5
0000489c  rotqbyi        r40, r43, 8
000048a0  rotqbyi        r36, r43, 0xC
000048a4  andi           r42, r46, 0xFF
000048a8  andi           r7, r44, 0xFF
000048ac  shli           r8, r42, 8
000048b0  shufb          r37, r40, r41, r28
000048b4  a              r13, r7, r8
000048b8  shufb          r35, r36, r37, r27
000048bc  csflt          r34, r13, 0
000048c0  shufb          r33, r34, r35, r26
000048c4  stqd           r33, 0x40(r24)
000048c8  stqd           r33, 0(r24)
000048cc  stqd           r33, 0x10(r24)
000048d0  stqd           r33, 0x20(r24)
000048d4  stqd           r33, 0x30(r24)
000048d8  lqd            r32, 0x70(r81)
000048dc  lqd            r91, 0x50(r81)
000048e0  rotqbyi        r21, r32, 6
000048e4  rotqbyi        r88, r32, 5
000048e8  rotqbyi        r23, r91, 8
000048ec  rotqbyi        r9, r91, 0xC
000048f0  andi           r87, r21, 0xFF
000048f4  andi           r20, r88, 0xFF
000048f8  shli           r11, r87, 8
000048fc  shufb          r14, r23, r85, r28
00004900  a              r18, r20, r11
00004904  shufb          r16, r9, r14, r27
00004908  csflt          r17, r18, 0
0000490c  shufb          r2, r17, r16, r26
00004910  stqd           r2, 0x90(r24)
00004914  stqd           r2, 0x50(r24)
00004918  stqd           r2, 0x60(r24)
0000491c  stqd           r2, 0x70(r24)
00004920  stqd           r2, 0x80(r24)
00004924  lqd            r3, 0xB0(r81)
00004928  lqd            r4, 0x90(r81)
0000492c  rotqbyi        r10, r3, 6
00004930  rotqbyi        r15, r3, 5
00004934  rotqbyi        r72, r4, 8
00004938  rotqbyi        r75, r4, 0xC
0000493c  andi           r12, r10, 0xFF
00004940  andi           r77, r15, 0xFF
00004944  shli           r78, r12, 8
00004948  shufb          r76, r72, r19, r28
0000494c  a              r74, r77, r78
00004950  shufb          r73, r75, r76, r27
00004954  csflt          r82, r74, 0
00004958  shufb          r71, r82, r73, r26
0000495c  stqd           r71, 0xE0(r24)
00004960  stqd           r71, 0xA0(r24)
00004964  stqd           r71, 0xB0(r24)
00004968  stqd           r71, 0xC0(r24)
0000496c  stqd           r71, 0xD0(r24)
00004970  lqd            r70, 0xF0(r81)
00004974  lqd            r66, 0xD0(r81)
00004978  ai             r81, r81, 0x100
0000497c  rotqbyi        r69, r70, 6
00004980  rotqbyi        r67, r70, 5
00004984  rotqbyi        r63, r66, 8
00004988  rotqbyi        r58, r66, 0xC
0000498c  andi           r65, r69, 0xFF
00004990  andi           r60, r67, 0xFF
00004994  shli           r61, r65, 8
00004998  shufb          r59, r63, r64, r28
0000499c  a              r57, r60, r61
000049a0  shufb          r56, r58, r59, r27
000049a4  csflt          r55, r57, 0
000049a8  shufb          r92, r55, r56, r26
000049ac  stqd           r92, 0x130(r24)
000049b0  stqd           r92, 0xF0(r24)
000049b4  stqd           r92, 0x100(r24)
000049b8  stqd           r92, 0x110(r24)
000049bc  stqd           r92, 0x120(r24)
000049c0  ai             r24, r24, 0x140
000049c4  clgt           r39, r29, r81
000049c8  brnz           r39, loc_46D0
000049cc  lr             r88, r30
000049d0  a              r90, r90, r95
000049d4  clgt           r81, r97, r88
000049d8  a              r89, r89, r94
000049dc  brnz           r81, loc_3D84
000049e0  lr             r3, r86
000049e4  brsl           lr, Et__StreamBuffer__WriteBackCache_0
000049e8  lr             r3, r84
000049ec  brsl           lr, Et__StreamBuffer__WriteBackCache_0
000049f0  lqd            lr, 0x1A0(sp)
000049f4  ai             sp, sp, 0x190
000049f8  lqd            r80, -0x10(sp)
000049fc  lqd            r81, -0x20(sp)
00004a00  lqd            r82, -0x30(sp)
00004a04  hbr            unk_4A58, lr
00004a08  lqd            r83, -0x40(sp)
00004a0c  lqd            r84, -0x50(sp)
00004a10  lqd            r85, -0x60(sp)
00004a14  lqd            r86, -0x70(sp)
00004a18  lqd            r87, -0x80(sp)
00004a1c  lqd            r88, -0x90(sp)
00004a20  lqd            r89, -0xA0(sp)
00004a24  lqd            r90, -0xB0(sp)
00004a28  lqd            r91, -0xC0(sp)
00004a2c  lqd            r92, -0xD0(sp)
00004a30  lqd            r93, -0xE0(sp)
00004a34  lqd            r94, -0xF0(sp)
00004a38  lqd            r95, -0x100(sp)
00004a3c  lqd            r96, -0x110(sp)
00004a40  lqd            r97, -0x120(sp)
00004a44  lqd            r98, -0x130(sp)
00004a48  hbrp
00004a4c  lqd            r99, -0x140(sp)
00004a50  lqd            r100, -0x150(sp)
00004a54  lqd            r126, -0x160(sp)
00004a58  bi             lr
00004a5c  il             r86, 0
00004a60  br             loc_3AF0
00004a64  il             r12, 0x2C
00004a68  ai             r14, r84, 0x2C
00004a6c  lqx            r19, r84, r12
00004a70  rotqby         r13, r19, r14
00004a74  br             loc_4390
00004a78  il             r70, 0x2C
00004a7c  ai             r69, r86, 0x2C
00004a80  lqx            r68, r86, r70
00004a84  rotqby         r13, r68, r69
00004a88  br             loc_40B0
00004a8c  il             r38, 0x2C
00004a90  ai             r37, r83, 0x2C
00004a94  lqx            r36, r83, r38
00004a98  rotqby         r13, r36, r37
00004a9c  br             loc_3DB0
00004aa0  ceqi           r48, r8, -1
00004aa4  fsmbi          r86, 0
00004aa8  brnz           r48, loc_4AC0
00004aac  lr             r7, r10
00004ab0  a              r50, r6, r7
00004ab4  lqx            r49, r6, r7
00004ab8  nop            r127
00004abc  rotqby         r86, r49, r50
00004ac0  ilhu           r53, 0x5508
00004ac4  lqd            r56, 0(r6)
00004ac8  il             r7, 0
00004acc  hbrr           loc_4AF4, loc_4B14
00004ad0  iohl           r53, 0xB4BA
00004ad4  fsmbi          r8, 0
00004ad8  lr             r5, r6
00004adc  fsmbi          r10, 0
00004ae0  lr             r11, r53
00004ae4  rotqby         r55, r56, r6
00004ae8  lqd            r54, 0(r55)
00004aec  rotqby         r52, r54, r55
00004af0  ceq            r51, r52, r53
00004af4  brz            r51, loc_4B14
00004af8  br             loc_4B38
00004afc  lqd            r61, 0(r5)
00004b00  rotqby         r60, r61, r5
00004b04  lqd            r59, 0(r60)
00004b08  rotqby         r58, r59, r60
00004b0c  ceq            r57, r58, r11
00004b10  brnz           r57, loc_4B2C
00004b14  ai             r8, r8, 1
00004b18  ai             r5, r5, 4
00004b1c  ceq            r62, r9, r8
00004b20  ai             r10, r10, 4
00004b24  brz            r62, loc_4AFC
00004b28  br             loc_3AF0
00004b2c  ceqi           r63, r8, -1
00004b30  brnz           r63, loc_3AF0
00004b34  lr             r7, r10
00004b38  a              r65, r6, r7
00004b3c  lqx            r64, r6, r7
00004b40  rotqby         r84, r64, r65
00004b44  br             loc_3AF4

Etc::Fur::RibbonProcessStage::ApplyStiffnessConstraints
00004b48  il             r11, 4
00004b4c  lqd            r31, 0(r3)
00004b50  il             r32, 8
00004b54  stqd           r80, var_10(sp)
00004b58  ai             r26, r3, 4
00004b5c  stqd           r81, var_20(sp)
00004b60  il             r27, 0xC
00004b64  stqd           r83, var_40(sp)
00004b68  ai             r14, r3, 8
00004b6c  stqd           lr, arg_10(sp)
00004b70  ai             r15, r3, 0xC
00004b74  stqd           r82, var_30(sp)
00004b78  il             r20, 0x14
00004b7c  stqd           r84, var_50(sp)
00004b80  il             r19, 0x1C
00004b84  stqd           r85, var_60(sp)
00004b88  ai             r12, r3, 0x14
00004b8c  hbrp
00004b90  stqd           r86, var_70(sp)
00004b94  stqd           r87, var_80(sp)
00004b98  stqd           r88, var_90(sp)
00004b9c  stqd           r89, var_A0(sp)
00004ba0  stqd           r90, var_B0(sp)
00004ba4  stqd           r91, var_C0(sp)
00004ba8  stqd           r92, var_D0(sp)
00004bac  stqd           r93, var_E0(sp)
00004bb0  stqd           r94, var_F0(sp)
00004bb4  stqd           r95, var_100(sp)
00004bb8  stqd           r96, var_110(sp)
00004bbc  stqd           r97, var_120(sp)
00004bc0  stqd           r98, var_130(sp)
00004bc4  stqd           r99, var_140(sp)
00004bc8  stqd           r100, var_150(sp)
00004bcc  stqd           r101, var_160(sp)
00004bd0  hbrp
00004bd4  stqd           r102, var_170(sp)
00004bd8  stqd           r103, var_180(sp)
00004bdc  stqd           r104, var_190(sp)
00004be0  stqd           r105, var_1A0(sp)
00004be4  stqd           r106, var_1B0(sp)
00004be8  stqd           r126, var_1C0(sp)
00004bec  stqd           sp, var_1F0(sp)
00004bf0  ai             sp, sp, -0x1F0
00004bf4  lqx            r25, r3, r11
00004bf8  rotqby         r29, r31, r3
00004bfc  lqd            r28, 0x1F0+var_1D0(sp)
00004c00  cwd            r30, 0x1F0+var_1F0(sp)
00004c04  lqx            r18, r3, r32
00004c08  cwd            r23, 0x1F0+var_1F0+4(sp)
00004c0c  rotqby         r21, r25, r26
00004c10  lqx            r8, r3, r27
00004c14  shufb          r22, r29, r28, r30
00004c18  cwd            r13, 0x1F0+var_1F0+8(sp)
00004c1c  rotqby         r16, r18, r14
00004c20  lqd            r24, 0x20(r3)
00004c24  shufb          r17, r21, r22, r23
00004c28  rotqby         r5, r8, r15
00004c2c  lqx            r7, r3, r20
00004c30  lqx            r9, r3, r19
00004c34  shufb          r6, r16, r17, r13
00004c38  ai             r4, r5, 4
00004c3c  rotqby         r80, r24, r3
00004c40  ai             r3, r3, 0x1C
00004c44  stqd           r6, 0x1F0+var_1D0(sp)
00004c48  lqx            r2, r5, r11
00004c4c  rotqby         r81, r7, r12
00004c50  rotqby         r83, r9, r3
00004c54  rotqby         r10, r2, r4
00004c58  nop            r127
00004c5c  brz            r10, loc_4CE0
00004c60  il             r41, 0x18
00004c64  hbrr           loc_4CA8, loc_4CCC
00004c68  ai             r40, r5, 0x18
00004c6c  fsmbi          r7, 0
00004c70  ilhu           r35, 0xB9D3
00004c74  lqx            r39, r5, r41
00004c78  il             r8, 0
00004c7c  fsmbi          r9, 0
00004c80  iohl           r35, 0x1B0A
00004c84  lr             r11, r35
00004c88  nop            r127
00004c8c  rotqby         r4, r39, r40
00004c90  lr             r6, r4
00004c94  lqd            r38, 0(r4)
00004c98  rotqby         r37, r38, r4
00004c9c  lqd            r36, 0(r37)
00004ca0  rotqby         r34, r36, r37
00004ca4  ceq            r33, r34, r35
00004ca8  brz            r33, loc_4CCC
00004cac  br             loc_5BA8
00004cb0  lqd            r46, 0(r6)
00004cb4  hbrr           loc_4CDC, loc_4CB0
00004cb8  rotqby         r45, r46, r6
00004cbc  lqd            r44, 0(r45)
00004cc0  rotqby         r43, r44, r45
00004cc4  ceq            r42, r43, r11
00004cc8  brnz           r42, loc_5B9C
00004ccc  ai             r8, r8, 1
00004cd0  ai             r6, r6, 4
00004cd4  ceq            r47, r10, r8
00004cd8  ai             r9, r9, 4
00004cdc  brz            r47, loc_4CB0
00004ce0  il             r99, 0
00004ce4  ai             r3, sp, 0x1F0+var_1D0
00004ce8  il             r4, 0x150
00004cec  lnop
00004cf0  il             r5, 0x10
00004cf4  brsl           lr, Et__Mem__FrameAllocator__Allocate
00004cf8  nop            r127
00004cfc  hbrr           loc_4D20, JobDmaLargeCmd
00004d00  il             r5, 0x150
00004d04  lqd            r8, 0(r81)
00004d08  nop            r127
00004d0c  lqr            r6, 0x1A580
00004d10  lr             r98, r3
00004d14  il             r7, 0x40
00004d18  il             r106, 1
00004d1c  rotqby         r4, r8, r81
00004d20  brsl           lr, JobDmaLargeCmd
00004d24  hbrr           unk_4D8C, Et__Mem__FrameAllocator__GetFreeSizeBytes
00004d28  lqr            r3, 0x1A580
00004d2c  shl            r101, r106, r3
00004d30  brsl           r3, sub_4D34
00004d34  ai             r3, r3, 8
00004d38  bid            r3
00004d3c  il             r102, 2
00004d40  wrch           ch22, r101
00004d44  wrch           ch23, r102
00004d48  rdch           r2, ch24
00004d4c  brsl           r2, unk_4D50
00004d50  ai             r2, r2, 8
00004d54  bie            r2
00004d58  lqr            r12, 0x1A5A0
00004d5c  ilhu           r81, 0xEC4F
00004d60  ilhu           r89, 0xCCCC
00004d64  lnop
00004d68  iohl           r81, 0x4EC4
00004d6c  lr             r101, r83
00004d70  ai             r3, sp, 0x20
00004d74  a              r82, r83, r80
00004d78  ai             r7, r12, 1
00004d7c  iohl           r89, 0xCCCD
00004d80  il             r106, 1
00004d84  stqr           r7, 0x1A5A0
00004d88  nop            r127
00004d8c  brsl           lr, Et__Mem__FrameAllocator__GetFreeSizeBytes
00004d90  ilhu           r6, 0x4EC4
00004d94  hbrr           unk_4E6C, Et__Mem__FrameAllocator__Allocate
00004d98  mpyu           r11, r3, r81
00004d9c  iohl           r6, 0xEC4F
00004da0  mpyhhu         r4, r3, r81
00004da4  mpyu           r9, r3, r6
00004da8  mpyhhu         r100, r3, r6
00004dac  ilhu           r10, 0xCCCD
00004db0  mpyu           r75, r83, r89
00004db4  shli           r2, r11, 0x10
00004db8  iohl           r10, 0xCCCC
00004dbc  rotmi          r105, r11, -0x10
00004dc0  shli           r97, r4, 0x10
00004dc4  mpyu           r87, r83, r10
00004dc8  mpyu           r86, r82, r10
00004dcc  a              r96, r9, r2
00004dd0  cg             r90, r9, r2
00004dd4  rotmi          r95, r4, -0x10
00004dd8  mpyhhu         r78, r82, r10
00004ddc  mpyhhu         r79, r83, r10
00004de0  addx           r90, r100, r105
00004de4  cg             r88, r96, r97
00004de8  mpyu           r73, r82, r89
00004dec  addx           r88, r90, r95
00004df0  mpyhhu         r69, r82, r89
00004df4  mpyhhu         r71, r83, r89
00004df8  shli           r76, r87, 0x10
00004dfc  shli           r74, r86, 0x10
00004e00  rotmi          r77, r88, -6
00004e04  rotmi          r72, r87, -0x10
00004e08  rotmi          r70, r86, -0x10
00004e0c  shli           r68, r79, 0x10
00004e10  shli           r66, r78, 0x10
00004e14  andi           r64, r77, -4
00004e18  rotmi          r63, r79, -0x10
00004e1c  rotmi          r61, r78, -0x10
00004e20  cg             r62, r75, r76
00004e24  cg             r60, r73, r74
00004e28  a              r67, r75, r76
00004e2c  a              r65, r73, r74
00004e30  shli           r85, r64, 7
00004e34  addx           r62, r71, r72
00004e38  addx           r60, r69, r70
00004e3c  cg             r59, r67, r68
00004e40  cg             r56, r65, r66
00004e44  lr             r4, r85
00004e48  shli           r58, r64, 6
00004e4c  shli           r57, r64, 4
00004e50  addx           r59, r62, r63
00004e54  addx           r56, r60, r61
00004e58  andi           r100, r59, -4
00004e5c  a              r84, r57, r58
00004e60  andi           r105, r56, -4
00004e64  il             r5, 0x10
00004e68  ai             r3, sp, 0x20
00004e6c  brsl           lr, Et__Mem__FrameAllocator__Allocate
00004e70  lr             r5, r85
00004e74  lnop
00004e78  lr             r4, r3
00004e7c  lr             r3, r98
00004e80  clgt           r81, r105, r100
00004e84  brsl           lr, Et__StreamBuffer__SetCacheBuffer
00004e88  lr             r3, r98
00004e8c  lr             r4, r100
00004e90  lr             r5, r105
00004e94  brsl           lr, Et__StreamBuffer__SetCacheElementRange
00004e98  lr             r4, r84
00004e9c  il             r5, 0x10
00004ea0  ai             r3, sp, 0x20
00004ea4  brsl           lr, Et__Mem__FrameAllocator__Allocate
00004ea8  lr             r5, r84
00004eac  lnop
00004eb0  lr             r4, r3
00004eb4  lr             r3, r99
00004eb8  nop            r127
00004ebc  brsl           lr, Et__StreamBuffer__SetCacheBuffer
00004ec0  lr             r4, r83
00004ec4  lr             r5, r82
00004ec8  lr             r3, r99
00004ecc  brsl           lr, Et__StreamBuffer__SetCacheElementRange
00004ed0  il             r55, 0x2C
00004ed4  lqr            r87, xmmword_19D80
00004ed8  ai             r52, r98, 0x2C
00004edc  lqr            r86, xmmword_19D90
00004ee0  ai             r54, r99, 0x2C
00004ee4  lqx            r53, r99, r55
00004ee8  lqx            r51, r98, r55
00004eec  lqr            r89, xmmword_19DA0
00004ef0  lqr            r85, xmmword_19DB0
00004ef4  lqr            r84, xmmword_19DC0
00004ef8  lqr            r90, xmmword_19DD0
00004efc  lqr            r83, xmmword_19DE0
00004f00  lqr            r82, xmmword_19DF0
00004f04  lqr            r88, xmmword_19E00
00004f08  lqr            r95, xmmword_19E10
00004f0c  lqr            r96, xmmword_19E20
00004f10  rotqby         r103, r53, r54
00004f14  rotqby         r104, r51, r52
00004f18  brz            r81, unk_5AE8
00004f1c  lqd            r15, 0x20(r98)
00004f20  rotqby         r80, r15, r98
00004f24  clgt           r5, r80, r100
00004f28  brnz           r5, unk_5B88
00004f2c  il             r19, 0x2C
00004f30  ai             r18, r98, 0x2C
00004f34  lqx            r13, r98, r19
00004f38  rotqby         r14, r13, r18
00004f3c  a              r17, r80, r14
00004f40  clgt           r16, r17, r100
00004f44  brnz           r16, unk_51D0
00004f48  il             r40, 0x3C
00004f4c  hbrr           unk_4FCC, Et__StreamBuffer__CompressCacheBuffer
00004f50  il             r39, 0xC
00004f54  lqd            r38, 0x30(r98)
00004f58  ai             r35, r98, 0x3C
00004f5c  lqx            r34, r98, r40
00004f60  ai             r33, r98, 0xC
00004f64  lqx            r32, r98, r39
00004f68  il             r31, 0x2000
00004f6c  lqd            r37, 0x10(r98)
00004f70  rotqby         r36, r38, r98
00004f74  rotqby         r28, r34, r35
00004f78  rotqby         r30, r32, r33
00004f7c  rotqby         r24, r37, r98
00004f80  andi           r23, r36, 0x40
00004f84  lqd            r27, 0x10(r28)
00004f88  and            r29, r30, r31
00004f8c  ceqi           r25, r29, 0
00004f90  nop            r127
00004f94  rotqby         r26, r27, r28
00004f98  selb           r81, r26, r24, r25
00004f9c  brz            r23, unk_5088
00004fa0  il             r72, 0x28
00004fa4  lr             r3, r98
00004fa8  ai             r71, r98, 0x28
00004fac  lnop
00004fb0  a              r68, r80, r14
00004fb4  lqx            r70, r98, r72
00004fb8  rotqby         r69, r70, r71
00004fbc  sf             r66, r80, r69
00004fc0  clgt           r67, r68, r69
00004fc4  lnop
00004fc8  selb           r97, r14, r66, r67
00004fcc  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
00004fd0  il             r64, 4
00004fd4  lqd            r63, 0x20(r98)
00004fd8  il             r65, 0x1C
00004fdc  hbrr           unk_5034, JobDmaLargeCmd
00004fe0  mpyh           r56, r81, r97
00004fe4  lqx            r59, r98, r64
00004fe8  mpyh           r57, r97, r81
00004fec  lqx            r61, r98, r65
00004ff0  mpyu           r55, r81, r97
00004ff4  lqr            r6, 0x1A590
00004ff8  ai             r60, r98, 4
00004ffc  lnop
00005000  ai             r62, r98, 0x1C
00005004  rotqby         r58, r63, r98
00005008  il             r7, 0x20
0000500c  rotqby         r49, r59, r60
00005010  rotqby         r3, r61, r62
00005014  mpyh           r52, r81, r58
00005018  mpyh           r53, r58, r81
0000501c  mpyu           r51, r81, r58
00005020  a              r54, r56, r57
00005024  a              r5, r54, r55
00005028  a              r50, r52, r53
0000502c  a              r48, r50, r51
00005030  a              r4, r48, r49
00005034  brsl           lr, JobDmaLargeCmd
00005038  lqr            r47, 0x1A590
0000503c  shl            r46, r106, r47
00005040  brsl           r3, unk_5044
00005044  ai             r3, r3, 8
00005048  bid            r3
0000504c  wrch           ch22, r46
00005050  wrch           ch23, r102
00005054  rdch           r2, ch24
00005058  brsl           r2, unk_505C
0000505c  ai             r2, r2, 8
00005060  bie            r2
00005064  lqr            r44, 0x1A5B0
00005068  il             r45, 0x2C
0000506c  lnop
00005070  ai             r42, r98, 0x2C
00005074  lqx            r41, r98, r45
00005078  ai             r43, r44, 1
0000507c  stqr           r43, 0x1A5B0
00005080  nop            r127
00005084  rotqby         r14, r41, r42
00005088  il             r30, 0x24
0000508c  lqd            r28, 0x30(r98)
00005090  ai             r7, r98, 0x24
00005094  cwd            r12, 0(r98)
00005098  il             r31, 4
0000509c  lqx            r19, r98, r30
000050a0  il             r29, 0x100
000050a4  lqd            r20, 0x20(r98)
000050a8  ai             r17, r98, 4
000050ac  lqx            r8, r98, r31
000050b0  il             r6, 0x1C
000050b4  lnop
000050b8  mpyh           r23, r81, r14
000050bc  shufb          r18, r29, r28, r12
000050c0  mpyh           r25, r14, r81
000050c4  lnop
000050c8  mpyu           r21, r81, r14
000050cc  rotqby         r26, r19, r7
000050d0  ai             r13, r98, 0x1C
000050d4  lnop
000050d8  il             r7, 0x40
000050dc  stqd           r18, 0x30(r98)
000050e0  rotqby         r79, r8, r17
000050e4  sf             r27, r26, r100
000050e8  heqi           lr, r14, 0
000050ec  hbrr           unk_5134, unk_5110
000050f0  clz            r18, r14
000050f4  clz            r15, r27
000050f8  il             r16, 1
000050fc  fsmbi          r3, 0
00005100  sf             r18, r15, r18
00005104  lr             r22, r27
00005108  shl            r16, r16, r18
0000510c  shl            r15, r14, r18
00005110  or             r19, r3, r16
00005114  rotqmbii       r16, r16, -1
00005118  clgt           r17, r15, r22
0000511c  lnop
00005120  sf             r18, r15, r22
00005124  rotqmbii       r15, r15, -1
00005128  selb           r3, r19, r3, r17
0000512c  lnop
00005130  selb           r22, r18, r22, r17
00005134  brnz           r16, loc_5110
00005138  a              r5, r23, r25
0000513c  hbrr           unk_517C, JobDmaLargeCmd
00005140  a              r16, r26, r27
00005144  a              r5, r5, r21
00005148  sf             r15, r22, r16
0000514c  lnop
00005150  mpyh           r4, r81, r15
00005154  shufb          r3, r15, r20, r12
00005158  mpyh           r9, r15, r81
0000515c  mpyu           r10, r81, r15
00005160  stqd           r3, 0x20(r98)
00005164  lqx            r11, r98, r6
00005168  lqr            r6, 0x1A580
0000516c  a              r2, r4, r9
00005170  a              r78, r2, r10
00005174  rotqby         r3, r11, r13
00005178  a              r4, r78, r79
0000517c  brsl           lr, JobDmaLargeCmd
00005180  hbrr           unk_51C0, Et__StreamBuffer__DecompressCacheBuffer
00005184  lqr            r77, 0x1A580
00005188  shl            r76, r106, r77
0000518c  brsl           r3, unk_5190
00005190  ai             r3, r3, 8
00005194  bid            r3
00005198  wrch           ch22, r76
0000519c  wrch           ch23, r102
000051a0  rdch           r2, ch24
000051a4  brsl           r2, unk_51A8
000051a8  ai             r2, r2, 8
000051ac  bie            r2
000051b0  lqr            r75, 0x1A5A0
000051b4  lr             r3, r98
000051b8  ai             r74, r75, 1
000051bc  stqr           r74, 0x1A5A0
000051c0  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
000051c4  lqd            r73, 0x20(r98)
000051c8  nop            r127
000051cc  rotqby         r80, r73, r98
000051d0  sf             r44, r80, r100
000051d4  lqd            r51, 0x30(r98)
000051d8  il             r53, 0x1C
000051dc  lqd            r49, 0x10(r98)
000051e0  il             r52, 0x54
000051e4  cwd            r48, 0(r98)
000051e8  ai             r43, r98, 0x1C
000051ec  lqx            r42, r98, r53
000051f0  ai             r14, r98, 0x54
000051f4  lqx            r40, r98, r52
000051f8  rotqby         r50, r51, r98
000051fc  rotqby         r45, r49, r98
00005200  rotqby         r36, r42, r43
00005204  ori            r47, r50, 0x80
00005208  mpyh           r38, r44, r45
0000520c  rotqby         r81, r40, r14
00005210  mpyh           r39, r45, r44
00005214  shufb          r41, r47, r51, r48
00005218  mpyu           r37, r44, r45
0000521c  stqd           r41, 0x30(r98)
00005220  lqd            r34, 0x20(r99)
00005224  a              r24, r38, r39
00005228  a              r35, r24, r37
0000522c  lnop
00005230  a              r33, r35, r36
00005234  rotqby         r80, r34, r99
00005238  a              r81, r33, r81
0000523c  clgt           r32, r80, r101
00005240  brnz           r32, unk_5B74
00005244  il             r58, 0x2C
00005248  ai             r57, r99, 0x2C
0000524c  lqx            r56, r99, r58
00005250  rotqby         r14, r56, r57
00005254  a              r55, r80, r14
00005258  clgt           r54, r55, r101
0000525c  brnz           r54, unk_54E0
00005260  il             r78, 0x3C
00005264  hbrr           unk_52E4, Et__StreamBuffer__CompressCacheBuffer
00005268  il             r77, 0xC
0000526c  lqd            r76, 0x30(r99)
00005270  ai             r73, r99, 0x3C
00005274  lqx            r72, r99, r78
00005278  ai             r71, r99, 0xC
0000527c  lqx            r70, r99, r77
00005280  il             r69, 0x2000
00005284  lqd            r75, 0x10(r99)
00005288  rotqby         r74, r76, r99
0000528c  rotqby         r66, r72, r73
00005290  rotqby         r68, r70, r71
00005294  rotqby         r97, r75, r99
00005298  andi           r62, r74, 0x40
0000529c  lqd            r65, 0x10(r66)
000052a0  and            r67, r68, r69
000052a4  ceqi           r63, r67, 0
000052a8  nop            r127
000052ac  rotqby         r64, r65, r66
000052b0  selb           r97, r64, r97, r63
000052b4  brz            r62, unk_53A0
000052b8  il             r34, 0x28
000052bc  lr             r3, r99
000052c0  ai             r33, r99, 0x28
000052c4  lnop
000052c8  a              r31, r80, r14
000052cc  lqx            r32, r99, r34
000052d0  rotqby         r30, r32, r33
000052d4  sf             r6, r80, r30
000052d8  clgt           r29, r31, r30
000052dc  lnop
000052e0  selb           r80, r14, r6, r29
000052e4  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
000052e8  il             r7, 4
000052ec  lqd            r8, 0x20(r99)
000052f0  il             r28, 0x1C
000052f4  hbrr           unk_534C, JobDmaLargeCmd
000052f8  mpyh           r25, r97, r80
000052fc  lqx            r17, r99, r7
00005300  mpyh           r26, r80, r97
00005304  lqx            r3, r99, r28
00005308  mpyu           r23, r97, r80
0000530c  lqr            r6, 0x1A590
00005310  ai             r18, r99, 4
00005314  lnop
00005318  ai             r19, r99, 0x1C
0000531c  rotqby         r27, r8, r99
00005320  il             r7, 0x20
00005324  rotqby         r20, r17, r18
00005328  rotqby         r3, r3, r19
0000532c  mpyh           r22, r97, r27
00005330  mpyh           r16, r27, r97
00005334  mpyu           r21, r97, r27
00005338  a              r5, r25, r26
0000533c  a              r5, r5, r23
00005340  a              r12, r22, r16
00005344  a              r15, r12, r21
00005348  a              r4, r15, r20
0000534c  brsl           lr, JobDmaLargeCmd
00005350  lqr            r9, 0x1A590
00005354  shl            r4, r106, r9
00005358  brsl           r3, unk_535C
0000535c  ai             r3, r3, 8
00005360  bid            r3
00005364  wrch           ch22, r4
00005368  wrch           ch23, r102
0000536c  rdch           r2, ch24
00005370  brsl           r2, unk_5374
00005374  ai             r2, r2, 8
00005378  bie            r2
0000537c  lqr            r2, 0x1A5B0
00005380  il             r10, 0x2C
00005384  lnop
00005388  ai             r11, r99, 0x2C
0000538c  lqx            r79, r99, r10
00005390  ai             r13, r2, 1
00005394  stqr           r13, 0x1A5B0
00005398  nop            r127
0000539c  rotqby         r14, r79, r11
000053a0  il             r69, 0x24
000053a4  lqd            r50, 0x20(r99)
000053a8  ai             r64, r99, 0x24
000053ac  lqd            r65, 0x30(r99)
000053b0  il             r66, 0x100
000053b4  lqx            r63, r99, r69
000053b8  il             r67, 4
000053bc  cwd            r51, 0(r99)
000053c0  il             r48, 0x1C
000053c4  lqx            r60, r99, r67
000053c8  mpyh           r56, r97, r14
000053cc  lnop
000053d0  mpyh           r57, r14, r97
000053d4  shufb          r62, r66, r65, r51
000053d8  mpyu           r53, r97, r14
000053dc  rotqby         r58, r63, r64
000053e0  ai             r61, r99, 4
000053e4  ai             r42, r99, 0x1C
000053e8  il             r7, 0x40
000053ec  stqd           r62, 0x30(r99)
000053f0  sf             r59, r58, r101
000053f4  rotqby         r40, r60, r61
000053f8  heqi           lr, r14, 0
000053fc  hbrr           unk_5444, unk_5420
00005400  clz            r18, r14
00005404  clz            r15, r59
00005408  il             r16, 1
0000540c  fsmbi          r3, 0
00005410  sf             r18, r15, r18
00005414  lr             r54, r59
00005418  shl            r16, r16, r18
0000541c  shl            r15, r14, r18
00005420  or             r19, r3, r16
00005424  rotqmbii       r16, r16, -1
00005428  clgt           r17, r15, r54
0000542c  lnop
00005430  sf             r18, r15, r54
00005434  rotqmbii       r15, r15, -1
00005438  selb           r3, r19, r3, r17
0000543c  lnop
00005440  selb           r54, r18, r54, r17
00005444  brnz           r16, loc_5420
00005448  a              r55, r58, r59
0000544c  hbrr           unk_548C, JobDmaLargeCmd
00005450  a              r52, r56, r57
00005454  sf             r49, r54, r55
00005458  a              r5, r52, r53
0000545c  lnop
00005460  mpyh           r46, r97, r49
00005464  shufb          r45, r49, r50, r51
00005468  mpyh           r47, r49, r97
0000546c  mpyu           r44, r97, r49
00005470  stqd           r45, 0x20(r99)
00005474  lqx            r41, r99, r48
00005478  lqr            r6, 0x1A580
0000547c  a              r43, r46, r47
00005480  a              r39, r43, r44
00005484  rotqby         r3, r41, r42
00005488  a              r4, r39, r40
0000548c  brsl           lr, JobDmaLargeCmd
00005490  hbrr           unk_54D0, Et__StreamBuffer__DecompressCacheBuffer
00005494  lqr            r38, 0x1A580
00005498  shl            r37, r106, r38
0000549c  brsl           r3, unk_54A0
000054a0  ai             r3, r3, 8
000054a4  bid            r3
000054a8  wrch           ch22, r37
000054ac  wrch           ch23, r102
000054b0  rdch           r2, ch24
000054b4  brsl           r2, unk_54B8
000054b8  ai             r2, r2, 8
000054bc  bie            r2
000054c0  lqr            r24, 0x1A5A0
000054c4  lr             r3, r99
000054c8  ai             r36, r24, 1
000054cc  stqr           r36, 0x1A5A0
000054d0  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
000054d4  lqd            r35, 0x20(r99)
000054d8  nop            r127
000054dc  rotqby         r80, r35, r99
000054e0  sf             r12, r80, r101
000054e4  lqd            r23, 0x10(r99)
000054e8  il             r26, 0x1C
000054ec  hbrr           unk_557C, unk_5ACC
000054f0  a              r71, r100, r104
000054f4  lqd            r5, 0x30(r99)
000054f8  il             r25, 0x54
000054fc  lqx            r21, r99, r26
00005500  clgt           r16, r71, r105
00005504  cwd            r11, 0(r99)
00005508  sf             r13, r100, r105
0000550c  lqx            r9, r99, r25
00005510  ceqi           r78, r16, 0
00005514  rotqby         r4, r23, r99
00005518  ai             r22, r99, 0x1C
0000551c  cwd            r54, 0(sp)
00005520  ai             r15, r99, 0x54
00005524  rotqby         r20, r5, r99
00005528  selb           r104, r13, r104, r78
0000552c  rotqby         r74, r21, r22
00005530  mpyh           r14, r4, r12
00005534  cwd            r53, 4(sp)
00005538  mpyh           r79, r12, r4
0000553c  rotqby         r70, r9, r15
00005540  mpyu           r77, r4, r12
00005544  cwd            r51, 8(sp)
00005548  ori            r2, r20, 0xC0
0000554c  cwd            r52, 0xC(sp)
00005550  shli           r68, r104, 5
00005554  lnop
00005558  a              r73, r100, r13
0000555c  shufb          r75, r2, r5, r11
00005560  selb           r56, r73, r71, r78
00005564  a              r76, r14, r79
00005568  a              r55, r81, r68
0000556c  stqd           r75, 0x30(r99)
00005570  a              r97, r76, r77
00005574  a              r100, r74, r97
00005578  a              r80, r100, r70
0000557c  br             unk_5ACC
00005580  il             r2, 0x200
00005584  lqd            r16, 0(r80)
00005588  lqd            r61, 0x10(r80)
0000558c  lqd            r14, 0x60(r80)
00005590  lqd            r15, 0x50(r80)
00005594  lqd            r26, 0xA0(r80)
00005598  lqd            r60, 0xB0(r80)
0000559c  lqd            r32, 0x100(r80)
000055a0  lqd            r59, 0xF0(r80)
000055a4  shufb          r9, r61, r14, r87
000055a8  shufb          r34, r16, r15, r87
000055ac  shufb          r62, r61, r14, r85
000055b0  shufb          r28, r16, r15, r85
000055b4  shufb          r58, r9, r60, r86
000055b8  shufb          r21, r34, r26, r86
000055bc  shufb          r78, r62, r60, r84
000055c0  shufb          r20, r28, r26, r84
000055c4  shufb          r5, r58, r32, r89
000055c8  shufb          r62, r21, r59, r89
000055cc  shufb          r22, r16, r15, r83
000055d0  shufb          r70, r61, r14, r83
000055d4  shufb          r4, r78, r32, r90
000055d8  fs             r5, r5, r62
000055dc  shufb          r61, r20, r59, r90
000055e0  shufb          r23, r22, r26, r82
000055e4  shufb          r13, r70, r60, r82
000055e8  lqd            r68, 0xE0(r81)
000055ec  fs             r70, r4, r61
000055f0  shufb          r59, r23, r59, r88
000055f4  fm             r30, r5, r5
000055f8  shufb          r3, r13, r32, r88
000055fc  lqd            r25, 0x40(r81)
00005600  rotqbyi        r7, r68, 0xC
00005604  lqd            r6, 0x60(r81)
00005608  fs             r68, r3, r59
0000560c  lqd            r24, 0xC0(r81)
00005610  fma            r39, r70, r70, r30
00005614  lqd            r40, 0x70(r81)
00005618  lqd            r42, 0xF0(r81)
0000561c  rotqbyi        r78, r25, 0xC
00005620  lqd            r19, 0x170(r81)
00005624  rotqbyi        r74, r6, 0xC
00005628  rotqbyi        r60, r24, 0xC
0000562c  fma            r28, r68, r68, r39
00005630  shufb          r22, r78, r92, r54
00005634  shufb          r72, r74, r93, r54
00005638  shufb          r27, r40, r42, r85
0000563c  lqd            r29, 0x20(r80)
00005640  shufb          r74, r60, r22, r53
00005644  frsqest        r9, r28
00005648  shufb          r8, r27, r19, r84
0000564c  lqd            r38, 0x70(r80)
00005650  lqd            r64, 0x160(r81)
00005654  fi             r13, r28, r9
00005658  lqd            r79, 0xC0(r80)
0000565c  shufb          r73, r40, r42, r87
00005660  lqd            r37, 0x1F0(r81)
00005664  shufb          r34, r29, r38, r87
00005668  lqd            r17, 0x1E0(r81)
0000566c  shufb          r10, r73, r19, r86
00005670  frest          r32, r13
00005674  shufb          r12, r7, r72, r53
00005678  shufb          r15, r34, r79, r86
0000567c  rotqbyi        r49, r64, 0xC
00005680  fi             r60, r13, r32
00005684  lqd            r67, 0x50(r81)
00005688  lqd            r71, 0xD0(r81)
0000568c  lqd            r65, 0x150(r81)
00005690  lqd            r44, 0x1D0(r81)
00005694  lqd            r75, 0x140(r81)
00005698  lqd            r66, 0x1C0(r81)
0000569c  lqd            r46, 0x30(r81)
000056a0  frest          r27, r60
000056a4  lqd            r45, 0xB0(r81)
000056a8  lqd            r33, 0x1B0(r81)
000056ac  lqd            r31, 0x130(r81)
000056b0  fi             r39, r60, r27
000056b4  lqd            r76, 0x10(r81)
000056b8  lqd            r97, 0x90(r81)
000056bc  lqd            r100, 0x110(r81)
000056c0  lqd            r50, 0x190(r81)
000056c4  shufb          r10, r10, r37, r89
000056c8  a              r81, r81, r2
000056cc  shufb          r2, r29, r38, r85
000056d0  shufb          r18, r49, r12, r51
000056d4  fm             r34, r5, r39
000056d8  fm             r9, r70, r39
000056dc  rotqbyi        r93, r17, 0xC
000056e0  fm             r78, r68, r39
000056e4  shufb          r11, r40, r42, r83
000056e8  shufb          r16, r2, r79, r84
000056ec  shufb          r58, r29, r38, r83
000056f0  shufb          r93, r93, r18, r52
000056f4  fs             r2, r10, r34
000056f8  shufb          r8, r8, r37, r90
000056fc  shufb          r26, r67, r71, r87
00005700  shufb          r72, r67, r71, r85
00005704  shufb          r64, r67, r71, r83
00005708  shufb          r36, r11, r19, r82
0000570c  rotqbyi        r73, r75, 0xC
00005710  shufb          r14, r58, r79, r82
00005714  shufb          r38, r46, r91, r54
00005718  fs             r79, r8, r9
0000571c  lqd            r63, 0x30(r80)
00005720  fma            r46, r2, r93, r34
00005724  lqd            r41, 0x80(r80)
00005728  shufb          r11, r36, r37, r88
0000572c  shufb          r30, r73, r74, r51
00005730  shufb          r6, r26, r65, r86
00005734  shufb          r7, r72, r65, r84
00005738  fs             r26, r11, r78
0000573c  shufb          r12, r64, r65, r82
00005740  fm             r72, r46, r46
00005744  rotqbyi        r92, r66, 0xC
00005748  lqd            r43, 0xD0(r80)
0000574c  shufb          r32, r6, r44, r89
00005750  shufb          r27, r12, r44, r88
00005754  shufb          r92, r92, r30, r52
00005758  shufb          r30, r7, r44, r90
0000575c  fma            r44, r79, r93, r9
00005760  shufb          r42, r63, r41, r85
00005764  lqd            r47, 0x40(r80)
00005768  lqd            r48, 0x90(r80)
0000576c  shufb          r49, r63, r41, r87
00005770  shufb          r40, r63, r41, r83
00005774  fma            r63, r44, r44, r72
00005778  shufb          r18, r42, r43, r84
0000577c  fma            r42, r26, r93, r78
00005780  shufb          r37, r47, r48, r87
00005784  shufb          r36, r47, r48, r85
00005788  shufb          r28, r47, r48, r83
0000578c  shufb          r17, r49, r43, r86
00005790  shufb          r19, r40, r43, r82
00005794  fma            r47, r42, r42, r63
00005798  lqd            r57, 0x110(r80)
0000579c  shufb          r67, r62, r61, r85
000057a0  shufb          r74, r62, r61, r95
000057a4  shufb          r73, r62, r61, r87
000057a8  shufb          r75, r76, r94, r54
000057ac  frsqest        r48, r47
000057b0  shufb          r66, r74, r59, r96
000057b4  shufb          r64, r67, r59, r84
000057b8  shufb          r58, r15, r57, r89
000057bc  fi             r43, r47, r48
000057c0  shufb          r65, r73, r59, r86
000057c4  stqd           r66, 0xF0(r80)
000057c8  lqd            r35, 0xE0(r80)
000057cc  shufb          r16, r16, r57, r90
000057d0  stqd           r65, 0(r80)
000057d4  shufb          r29, r45, r38, r53
000057d8  fm             r10, r46, r43
000057dc  shufb          r71, r97, r75, r53
000057e0  fm             r8, r44, r43
000057e4  lqd            r77, 0x130(r80)
000057e8  fm             r11, r42, r43
000057ec  lqd            r69, 0x120(r80)
000057f0  shufb          r24, r36, r35, r84
000057f4  shufb          r25, r37, r35, r86
000057f8  shufb          r22, r28, r35, r82
000057fc  fma            r67, r10, r60, r62
00005800  fma            r66, r8, r60, r61
00005804  shufb          r57, r14, r57, r88
00005808  fma            r65, r11, r60, r59
0000580c  shufb          r91, r31, r29, r51
00005810  shufb          r49, r62, r61, r83
00005814  shufb          r94, r100, r71, r51
00005818  shufb          r70, r17, r69, r89
0000581c  fs             r23, r58, r67
00005820  fs             r21, r16, r66
00005824  shufb          r40, r67, r66, r85
00005828  fs             r20, r57, r65
0000582c  shufb          r41, r67, r66, r87
00005830  shufb          r39, r67, r66, r83
00005834  shufb          r91, r33, r91, r52
00005838  shufb          r36, r40, r65, r84
0000583c  fm             r34, r23, r23
00005840  shufb          r37, r41, r65, r86
00005844  shufb          r68, r18, r69, r90
00005848  shufb          r22, r22, r77, r88
0000584c  shufb          r26, r24, r77, r90
00005850  shufb          r25, r25, r77, r89
00005854  fma            r33, r21, r21, r34
00005858  shufb          r94, r50, r94, r52
0000585c  shufb          r69, r19, r69, r88
00005860  shufb          r35, r39, r65, r82
00005864  shufb          r45, r49, r59, r82
00005868  shufb          r5, r67, r66, r95
0000586c  stqd           r36, 0x60(r80)
00005870  stqd           r37, 0x10(r80)
00005874  fma            r3, r20, r20, r33
00005878  shufb          r38, r5, r65, r96
0000587c  stqd           r45, 0xA0(r80)
00005880  stqd           r35, 0xB0(r80)
00005884  stqd           r64, 0x50(r80)
00005888  stqd           r38, 0x100(r80)
0000588c  frsqest        r31, r3
00005890  hbrr           unk_5AD0, loc_5580
00005894  fi             r4, r3, r31
00005898  frest          r29, r4
0000589c  fi             r100, r4, r29
000058a0  frest          r28, r100
000058a4  fi             r9, r100, r28
000058a8  fm             r15, r23, r9
000058ac  fm             r13, r21, r9
000058b0  fm             r14, r20, r9
000058b4  fs             r2, r32, r15
000058b8  fs             r79, r30, r13
000058bc  fs             r78, r27, r14
000058c0  fma            r74, r2, r92, r15
000058c4  fma            r73, r79, r92, r13
000058c8  fma            r71, r78, r92, r14
000058cc  fm             r77, r74, r74
000058d0  fma            r76, r73, r73, r77
000058d4  fma            r97, r71, r71, r76
000058d8  frsqest        r75, r97
000058dc  fi             r72, r97, r75
000058e0  fm             r6, r74, r72
000058e4  fm             r7, r73, r72
000058e8  fm             r12, r71, r72
000058ec  fma            r20, r6, r100, r67
000058f0  fma            r15, r7, r100, r66
000058f4  fma            r13, r12, r100, r65
000058f8  fs             r40, r70, r20
000058fc  fs             r39, r68, r15
00005900  fs             r37, r69, r13
00005904  shufb          r64, r20, r15, r95
00005908  fs             r36, r20, r67
0000590c  shufb          r63, r20, r15, r87
00005910  fs             r35, r15, r66
00005914  shufb          r61, r20, r15, r83
00005918  fs             r33, r13, r65
0000591c  shufb          r62, r20, r15, r85
00005920  fm             r50, r40, r40
00005924  shufb          r60, r64, r13, r96
00005928  shufb          r59, r63, r13, r86
0000592c  shufb          r57, r61, r13, r82
00005930  fm             r45, r36, r36
00005934  shufb          r58, r62, r13, r84
00005938  stqd           r60, 0x110(r80)
0000593c  stqd           r59, 0x20(r80)
00005940  fma            r49, r39, r39, r50
00005944  stqd           r57, 0xC0(r80)
00005948  stqd           r58, 0x70(r80)
0000594c  fma            r48, r35, r35, r45
00005950  fma            r46, r37, r37, r49
00005954  fma            r43, r33, r33, r48
00005958  frsqest        r47, r46
0000595c  frsqest        r44, r43
00005960  fi             r5, r46, r47
00005964  fi             r34, r43, r44
00005968  frest          r42, r5
0000596c  fi             r9, r5, r42
00005970  frest          r41, r9
00005974  fi             r38, r9, r41
00005978  fm             r32, r40, r38
0000597c  fm             r31, r39, r38
00005980  fm             r3, r37, r38
00005984  fms            r30, r36, r34, r32
00005988  fms            r8, r35, r34, r31
0000598c  fms            r29, r33, r34, r3
00005990  fma            r27, r30, r91, r32
00005994  fma            r23, r8, r91, r31
00005998  fma            r21, r29, r91, r3
0000599c  fm             r28, r27, r27
000059a0  fma            r19, r23, r23, r28
000059a4  fma            r17, r21, r21, r19
000059a8  frsqest        r18, r17
000059ac  fi             r16, r17, r18
000059b0  fm             r10, r27, r16
000059b4  fm             r4, r23, r16
000059b8  fm             r11, r21, r16
000059bc  fma            r37, r10, r9, r20
000059c0  fma            r35, r4, r9, r15
000059c4  fma            r32, r11, r9, r13
000059c8  fs             r64, r25, r37
000059cc  fs             r63, r26, r35
000059d0  fs             r61, r22, r32
000059d4  shufb          r2, r37, r35, r95
000059d8  fs             r60, r37, r20
000059dc  shufb          r79, r37, r35, r87
000059e0  fs             r59, r35, r15
000059e4  shufb          r14, r37, r35, r85
000059e8  fs             r57, r32, r13
000059ec  shufb          r78, r37, r35, r83
000059f0  fm             r74, r64, r64
000059f4  shufb          r77, r2, r32, r96
000059f8  shufb          r76, r79, r32, r86
000059fc  shufb          r75, r14, r32, r84
00005a00  fm             r72, r60, r60
00005a04  shufb          r97, r78, r32, r82
00005a08  stqd           r77, 0x120(r80)
00005a0c  stqd           r76, 0x30(r80)
00005a10  fma            r73, r63, r63, r74
00005a14  stqd           r75, 0x80(r80)
00005a18  stqd           r97, 0xD0(r80)
00005a1c  fma            r71, r59, r59, r72
00005a20  fma            r70, r61, r61, r73
00005a24  fma            r69, r57, r57, r71
00005a28  frsqest        r100, r70
00005a2c  frsqest        r68, r69
00005a30  fi             r66, r70, r100
00005a34  fi             r58, r69, r68
00005a38  frest          r67, r66
00005a3c  fi             r33, r66, r67
00005a40  frest          r65, r33
00005a44  fi             r62, r33, r65
00005a48  fm             r50, r64, r62
00005a4c  fm             r45, r63, r62
00005a50  fm             r47, r61, r62
00005a54  fms            r49, r60, r58, r50
00005a58  fms            r48, r59, r58, r45
00005a5c  fms            r46, r57, r58, r47
00005a60  fma            r40, r49, r94, r50
00005a64  fma            r39, r48, r94, r45
00005a68  fma            r24, r46, r94, r47
00005a6c  fm             r44, r40, r40
00005a70  fma            r43, r39, r39, r44
00005a74  fma            r41, r24, r24, r43
00005a78  frsqest        r42, r41
00005a7c  fi             r38, r41, r42
00005a80  fm             r36, r40, r38
00005a84  fm             r34, r39, r38
00005a88  fm             r30, r24, r38
00005a8c  fma            r6, r36, r33, r37
00005a90  fma            r7, r34, r33, r35
00005a94  fma            r28, r30, r33, r32
00005a98  shufb          r31, r6, r7, r95
00005a9c  shufb          r3, r6, r7, r87
00005aa0  shufb          r29, r6, r7, r85
00005aa4  shufb          r8, r6, r7, r83
00005aa8  shufb          r19, r31, r28, r96
00005aac  shufb          r18, r3, r28, r86
00005ab0  shufb          r17, r29, r28, r84
00005ab4  shufb          r27, r8, r28, r82
00005ab8  stqd           r19, 0x130(r80)
00005abc  stqd           r18, 0x40(r80)
00005ac0  stqd           r17, 0x90(r80)
00005ac4  stqd           r27, 0xE0(r80)
00005ac8  ai             r80, r80, 0x140
00005acc  clgt           r50, r55, r81
00005ad0  brnz           r50, loc_5580
00005ad4  lr             r100, r56
00005ad8  a              r101, r101, r103
00005adc  clgt           r81, r105, r100
00005ae0  nop            r127
00005ae4  brnz           r81, loc_4F1C
00005ae8  lr             r3, r99
00005aec  brsl           lr, Et__StreamBuffer__WriteBackCache_0
00005af0  lqd            lr, 0x200(sp)
00005af4  ai             sp, sp, 0x1F0
00005af8  lqd            r80, -0x10(sp)
00005afc  lqd            r81, -0x20(sp)
00005b00  lqd            r82, -0x30(sp)
00005b04  hbr            unk_5B70, lr
00005b08  lqd            r83, -0x40(sp)
00005b0c  lqd            r84, -0x50(sp)
00005b10  lqd            r85, -0x60(sp)
00005b14  lqd            r86, -0x70(sp)
00005b18  lqd            r87, -0x80(sp)
00005b1c  lqd            r88, -0x90(sp)
00005b20  lqd            r89, -0xA0(sp)
00005b24  lqd            r90, -0xB0(sp)
00005b28  lqd            r91, -0xC0(sp)
00005b2c  lqd            r92, -0xD0(sp)
00005b30  lqd            r93, -0xE0(sp)
00005b34  lqd            r94, -0xF0(sp)
00005b38  lqd            r95, -0x100(sp)
00005b3c  lqd            r96, -0x110(sp)
00005b40  lqd            r97, -0x120(sp)
00005b44  lqd            r98, -0x130(sp)
00005b48  hbrp
00005b4c  lqd            r99, -0x140(sp)
00005b50  lqd            r100, -0x150(sp)
00005b54  lqd            r101, -0x160(sp)
00005b58  lqd            r102, -0x170(sp)
00005b5c  lqd            r103, -0x180(sp)
00005b60  lqd            r104, -0x190(sp)
00005b64  lqd            r105, -0x1A0(sp)
00005b68  lqd            r106, -0x1B0(sp)
00005b6c  lqd            r126, -0x1C0(sp)
00005b70  bi             lr
00005b74  il             r61, 0x2C
00005b78  ai             r60, r99, 0x2C
00005b7c  lqx            r59, r99, r61
00005b80  rotqby         r14, r59, r60
00005b84  br             loc_5260
00005b88  il             r22, 0x2C
00005b8c  ai             r21, r98, 0x2C
00005b90  lqx            r20, r98, r22
00005b94  rotqby         r14, r20, r21
00005b98  br             loc_4F48
00005b9c  ceqi           r48, r8, -1
00005ba0  brnz           r48, loc_4CE0
00005ba4  lr             r7, r9
00005ba8  a              r50, r4, r7
00005bac  lqx            r49, r4, r7
00005bb0  rotqby         r99, r49, r50
00005bb4  br             loc_4CE4

Etc::Fur::RibbonProcessStage::UpdateClumpingConstraints
00005bb8  ai             r79, r3, 4
00005bbc  stqd           r83, var_40(sp)
00005bc0  ai             r70, r3, 8
00005bc4  lqd            r83, 0(r3)
00005bc8  il             r76, 0x14
00005bcc  stqd           lr, arg_10(sp)
00005bd0  il             r77, 0x1C
00005bd4  stqd           r80, var_10(sp)
00005bd8  ai             r63, r3, 0x14
00005bdc  stqd           r81, var_20(sp)
00005be0  ai             r68, r3, 0x1C
00005be4  stqd           r82, var_30(sp)
00005be8  il             r4, 0x150
00005bec  stqd           r84, var_50(sp)
00005bf0  il             r84, 8
00005bf4  stqd           r85, var_60(sp)
00005bf8  il             r5, 0x10
00005bfc  hbrp
00005c00  nop            r127
00005c04  stqd           r86, var_70(sp)
00005c08  il             r86, 4
00005c0c  stqd           r87, var_80(sp)
00005c10  nop            r127
00005c14  stqd           r88, var_90(sp)
00005c18  il             r88, 1
00005c1c  stqd           r89, var_A0(sp)
00005c20  stqd           r90, var_B0(sp)
00005c24  stqd           r91, var_C0(sp)
00005c28  stqd           r92, var_D0(sp)
00005c2c  stqd           r93, var_E0(sp)
00005c30  stqd           r94, var_F0(sp)
00005c34  stqd           r95, var_100(sp)
00005c38  stqd           r96, var_110(sp)
00005c3c  stqd           r126, var_120(sp)
00005c40  hbrp
00005c44  stqd           sp, var_150(sp)
00005c48  ai             sp, sp, -0x150
00005c4c  lqx            r78, r3, r86
00005c50  hbrr           loc_5CA4, Et__Mem__FrameAllocator__Allocate
00005c54  lqd            r72, 0x150+var_130(sp)
00005c58  rotqby         r73, r83, r3
00005c5c  cwd            r74, 0x150+var_150(sp)
00005c60  lqx            r69, r3, r84
00005c64  cwd            r66, 0x150+var_150+4(sp)
00005c68  rotqby         r64, r78, r79
00005c6c  shufb          r65, r73, r72, r74
00005c70  cwd            r61, 0x150+var_150+8(sp)
00005c74  lqx            r62, r3, r76
00005c78  rotqby         r59, r69, r70
00005c7c  shufb          r60, r64, r65, r66
00005c80  lqd            r75, 0x20(r3)
00005c84  lqx            r67, r3, r77
00005c88  shufb          r58, r59, r60, r61
00005c8c  rotqby         r93, r62, r63
00005c90  nop            r127
00005c94  rotqby         r87, r75, r3
00005c98  ai             r3, sp, 0x150+var_130
00005c9c  rotqby         r85, r67, r68
00005ca0  stqd           r58, 0x150+var_130(sp)
00005ca4  brsl           lr, Et__Mem__FrameAllocator__Allocate
00005ca8  il             r4, 0x150
00005cac  lr             r84, r3
00005cb0  il             r5, 0x10
00005cb4  lnop
00005cb8  ai             r3, sp, 0x150+var_130
00005cbc  brsl           lr, Et__Mem__FrameAllocator__Allocate
00005cc0  nop            r127
00005cc4  hbrr           loc_5CE8, JobDmaLargeCmd
00005cc8  il             r5, 0x150
00005ccc  lqd            r57, 0(r93)
00005cd0  lr             r83, r3
00005cd4  lqr            r6, 0x1A580
00005cd8  nop            r127
00005cdc  lr             r3, r84
00005ce0  il             r7, 0x40
00005ce4  rotqbyi        r4, r57, 8
00005ce8  brsl           lr, JobDmaLargeCmd
00005cec  hbrr           unk_5D4C, JobDmaLargeCmd
00005cf0  lqr            r56, 0x1A580
00005cf4  shl            r55, r88, r56
00005cf8  brsl           r3, sub_5CFC
00005cfc  ai             r3, r3, 8
00005d00  bid            r3
00005d04  il             r86, 2
00005d08  wrch           ch22, r55
00005d0c  wrch           ch23, r86
00005d10  rdch           r2, ch24
00005d14  brsl           r2, unk_5D18
00005d18  ai             r2, r2, 8
00005d1c  bie            r2
00005d20  nop            r127
00005d24  lqr            r54, 0x1A5A0
00005d28  il             r5, 0x150
00005d2c  lqr            r6, 0x1A580
00005d30  il             r7, 0x40
00005d34  lnop
00005d38  lr             r3, r83
00005d3c  lqd            r52, 0(r93)
00005d40  ai             r53, r54, 1
00005d44  stqr           r53, 0x1A5A0
00005d48  rotqbyi        r4, r52, 0xC
00005d4c  brsl           lr, JobDmaLargeCmd
00005d50  hbrr           unk_5D94, Et__Mem__FrameAllocator__GetFreeSizeBytes
00005d54  lqr            r51, 0x1A580
00005d58  shl            r50, r88, r51
00005d5c  brsl           r2, unk_5D60
00005d60  ai             r2, r2, 8
00005d64  bid            r2
00005d68  wrch           ch22, r50
00005d6c  wrch           ch23, r86
00005d70  rdch           r2, ch24
00005d74  brsl           r2, unk_5D78
00005d78  ai             r2, r2, 8
00005d7c  bie            r2
00005d80  lqr            r49, 0x1A5A0
00005d84  ai             r3, sp, 0x20
00005d88  ai             r48, r49, 1
00005d8c  stqr           r48, 0x1A5A0
00005d90  nop            r127
00005d94  brsl           lr, Et__Mem__FrameAllocator__GetFreeSizeBytes
00005d98  ilhu           r46, 0xAAAB
00005d9c  lqd            r47, 0x10(r84)
00005da0  ilhu           r44, 0xAAAA
00005da4  lqd            r45, 0x10(r83)
00005da8  iohl           r46, 0xAAAA
00005dac  iohl           r44, 0xAAAB
00005db0  mpyu           r43, r3, r46
00005db4  mpyhhu         r41, r3, r46
00005db8  ilhu           r42, 0xCCCD
00005dbc  rotqby         r23, r47, r84
00005dc0  mpyu           r39, r3, r44
00005dc4  rotqby         r15, r45, r83
00005dc8  iohl           r42, 0xCCCC
00005dcc  mpyhhu         r37, r3, r44
00005dd0  a              r33, r85, r87
00005dd4  shli           r40, r43, 0x10
00005dd8  mpyu           r30, r85, r42
00005ddc  ilhu           r34, 0xCCCC
00005de0  mpyhhu         r28, r85, r42
00005de4  iohl           r34, 0xCCCD
00005de8  mpyu           r27, r33, r42
00005dec  rotmi          r38, r43, -0x10
00005df0  shli           r36, r41, 0x10
00005df4  mpyhhu         r24, r33, r42
00005df8  mpyu           r26, r85, r34
00005dfc  rotmi          r32, r41, -0x10
00005e00  cg             r31, r39, r40
00005e04  a              r35, r39, r40
00005e08  mpyu           r17, r33, r34
00005e0c  addx           r31, r37, r38
00005e10  cg             r29, r35, r36
00005e14  mpyhhu         r25, r85, r34
00005e18  shli           r10, r30, 0x10
00005e1c  addx           r29, r31, r32
00005e20  shli           r5, r27, 0x10
00005e24  rotmi          r11, r30, -0x10
00005e28  shli           r7, r28, 0x10
00005e2c  rotmi          r19, r29, -1
00005e30  cg             r22, r26, r10
00005e34  a              r16, r26, r10
00005e38  rotmi          r12, r28, -0x10
00005e3c  shli           r14, r24, 0x10
00005e40  shli           r9, r23, 2
00005e44  addx           r22, r25, r11
00005e48  a              r18, r17, r5
00005e4c  cg             r6, r16, r7
00005e50  cg             r21, r17, r5
00005e54  lnop
00005e58  heqi           lr, r15, 0
00005e5c  hbrr           unk_5EA4, unk_5E80
00005e60  clz            r16, r15
00005e64  clz            r5, r19
00005e68  il             r10, 1
00005e6c  fsmbi          r7, 0
00005e70  sf             r16, r5, r16
00005e74  lr             r20, r19
00005e78  shl            r10, r10, r16
00005e7c  shl            r5, r15, r16
00005e80  or             r17, r7, r10
00005e84  rotqmbii       r10, r10, -1
00005e88  clgt           r11, r5, r20
00005e8c  lnop
00005e90  sf             r16, r5, r20
00005e94  rotqmbii       r5, r5, -1
00005e98  selb           r7, r17, r7, r11
00005e9c  lnop
00005ea0  selb           r20, r16, r20, r11
00005ea4  brnz           r10, loc_5E80
00005ea8  addx           r6, r22, r12
00005eac  cg             r4, r18, r14
00005eb0  heqi           lr, r9, 0
00005eb4  hbrr           unk_5EFC, unk_5ED8
00005eb8  clz            r11, r9
00005ebc  clz            r18, r19
00005ec0  il             r7, 1
00005ec4  fsmbi          r5, 0
00005ec8  sf             r11, r18, r11
00005ecc  lr             r3, r19
00005ed0  shl            r7, r7, r11
00005ed4  shl            r18, r9, r11
00005ed8  or             r12, r5, r7
00005edc  rotqmbii       r7, r7, -1
00005ee0  clgt           r10, r18, r3
00005ee4  lnop
00005ee8  sf             r11, r18, r3
00005eec  rotqmbii       r18, r18, -1
00005ef0  selb           r5, r12, r5, r10
00005ef4  lnop
00005ef8  selb           r3, r11, r3, r10
00005efc  brnz           r7, loc_5ED8
00005f00  mpyhhu         r82, r33, r34
00005f04  hbrr           unk_5F38, Et__Mem__FrameAllocator__Allocate
00005f08  rotmi          r13, r27, -0x10
00005f0c  rotmi          r8, r24, -0x10
00005f10  addx           r21, r82, r13
00005f14  addx           r4, r21, r8
00005f18  sf             r81, r20, r19
00005f1c  rotmi          r90, r6, -2
00005f20  sf             r80, r3, r19
00005f24  rotmi          r82, r4, -2
00005f28  il             r5, 0x10
00005f2c  lr             r4, r81
00005f30  ai             r3, sp, 0x20
00005f34  shli           r87, r90, 2
00005f38  brsl           lr, Et__Mem__FrameAllocator__Allocate
00005f3c  lr             r5, r81
00005f40  lr             r4, r3
00005f44  lr             r3, r83
00005f48  brsl           lr, Et__StreamBuffer__SetCacheBuffer
00005f4c  lr             r4, r80
00005f50  il             r5, 0x10
00005f54  lnop
00005f58  ai             r3, sp, 0x20
00005f5c  brsl           lr, Et__Mem__FrameAllocator__Allocate
00005f60  lr             r5, r80
00005f64  lnop
00005f68  lr             r4, r3
00005f6c  lr             r3, r84
00005f70  nop            r127
00005f74  brsl           lr, Et__StreamBuffer__SetCacheBuffer
00005f78  shli           r5, r82, 2
00005f7c  lr             r4, r87
00005f80  lr             r3, r84
00005f84  brsl           lr, Et__StreamBuffer__SetCacheElementRange
00005f88  hbrr           unk_5FB0, unk_6638
00005f8c  ceq            r2, r90, r82
00005f90  nop            r127
00005f94  brnz           r2, unk_6678
00005f98  lr             r85, r90
00005f9c  lr             r91, r86
00005fa0  sf             r94, r90, r82
00005fa4  il             r96, 0x2000
00005fa8  il             r92, 1
00005fac  il             r95, 0x100
00005fb0  br             unk_6638
00005fb4  il             r3, 0x2C
00005fb8  ai             r4, r83, 0x2C
00005fbc  lqx            r19, r83, r3
00005fc0  rotqby         r13, r19, r4
00005fc4  a              r81, r82, r13
00005fc8  clgt           r80, r81, r85
00005fcc  brnz           r80, unk_6248
00005fd0  il             r10, 0x3C
00005fd4  hbrr           unk_604C, Et__StreamBuffer__CompressCacheBuffer
00005fd8  il             r26, 0xC
00005fdc  lqd            r11, 0x30(r83)
00005fe0  ai             r24, r83, 0x3C
00005fe4  lqx            r16, r83, r10
00005fe8  ai             r23, r83, 0xC
00005fec  lqx            r5, r83, r26
00005ff0  lqd            r7, 0x10(r83)
00005ff4  rotqby         r25, r11, r83
00005ff8  rotqby         r6, r16, r24
00005ffc  rotqby         r17, r5, r23
00006000  rotqby         r18, r7, r83
00006004  andi           r9, r25, 0x40
00006008  lqd            r12, 0x10(r6)
0000600c  and            r15, r17, r96
00006010  ceqi           r14, r15, 0
00006014  rotqby         r22, r12, r6
00006018  selb           r81, r22, r18, r14
0000601c  brz            r9, unk_6108
00006020  il             r58, 0x28
00006024  lr             r3, r83
00006028  ai             r57, r83, 0x28
0000602c  lnop
00006030  a              r54, r82, r13
00006034  lqx            r56, r83, r58
00006038  rotqby         r55, r56, r57
0000603c  sf             r52, r82, r55
00006040  clgt           r53, r54, r55
00006044  lnop
00006048  selb           r88, r13, r52, r53
0000604c  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
00006050  il             r50, 4
00006054  lqd            r49, 0x20(r83)
00006058  il             r51, 0x1C
0000605c  hbrr           unk_60B4, JobDmaLargeCmd
00006060  mpyh           r42, r81, r88
00006064  lqx            r45, r83, r50
00006068  mpyh           r43, r88, r81
0000606c  lqx            r47, r83, r51
00006070  mpyu           r41, r81, r88
00006074  lqr            r6, 0x1A590
00006078  ai             r46, r83, 4
0000607c  lnop
00006080  ai             r48, r83, 0x1C
00006084  rotqby         r44, r49, r83
00006088  il             r7, 0x20
0000608c  rotqby         r35, r45, r46
00006090  rotqby         r3, r47, r48
00006094  mpyh           r38, r81, r44
00006098  mpyh           r39, r44, r81
0000609c  mpyu           r37, r81, r44
000060a0  a              r40, r42, r43
000060a4  a              r5, r40, r41
000060a8  a              r36, r38, r39
000060ac  a              r34, r36, r37
000060b0  a              r4, r34, r35
000060b4  brsl           lr, JobDmaLargeCmd
000060b8  lqr            r33, 0x1A590
000060bc  shl            r32, r92, r33
000060c0  brsl           r3, unk_60C4
000060c4  ai             r3, r3, 8
000060c8  bid            r3
000060cc  wrch           ch22, r32
000060d0  wrch           ch23, r91
000060d4  rdch           r2, ch24
000060d8  brsl           r2, unk_60DC
000060dc  ai             r2, r2, 8
000060e0  bie            r2
000060e4  lqr            r30, 0x1A5B0
000060e8  il             r31, 0x2C
000060ec  lnop
000060f0  ai             r28, r83, 0x2C
000060f4  lqx            r27, r83, r31
000060f8  ai             r29, r30, 1
000060fc  stqr           r29, 0x1A5B0
00006100  nop            r127
00006104  rotqby         r13, r27, r28
00006108  il             r22, 0x24
0000610c  lqd            r14, 0x30(r83)
00006110  ai             r8, r83, 0x24
00006114  cwd            r76, 0(r83)
00006118  il             r9, 4
0000611c  lqx            r3, r83, r22
00006120  il             r72, 0x1C
00006124  lqd            r75, 0x20(r83)
00006128  mpyh           r80, r81, r13
0000612c  lqx            r20, r83, r9
00006130  mpyh           r19, r13, r81
00006134  lnop
00006138  mpyu           r86, r81, r13
0000613c  shufb          r21, r95, r14, r76
00006140  ai             r4, r83, 4
00006144  lnop
00006148  ai             r67, r83, 0x1C
0000614c  rotqby         r89, r3, r8
00006150  il             r7, 0x40
00006154  stqd           r21, 0x30(r83)
00006158  rotqby         r65, r20, r4
0000615c  sf             r2, r89, r85
00006160  a              r79, r80, r19
00006164  lnop
00006168  heqi           lr, r13, 0
0000616c  hbrr           unk_61B4, unk_6190
00006170  clz            r18, r13
00006174  clz            r15, r2
00006178  il             r16, 1
0000617c  fsmbi          r14, 0
00006180  sf             r18, r15, r18
00006184  lr             r77, r2
00006188  shl            r16, r16, r18
0000618c  shl            r15, r13, r18
00006190  or             r9, r14, r16
00006194  rotqmbii       r16, r16, -1
00006198  clgt           r17, r15, r77
0000619c  lnop
000061a0  sf             r18, r15, r77
000061a4  rotqmbii       r15, r15, -1
000061a8  selb           r14, r9, r14, r17
000061ac  lnop
000061b0  selb           r77, r18, r77, r17
000061b4  brnz           r16, loc_6190
000061b8  a              r78, r89, r2
000061bc  hbrr           unk_61F4, JobDmaLargeCmd
000061c0  a              r5, r79, r86
000061c4  sf             r74, r77, r78
000061c8  mpyh           r70, r81, r74
000061cc  shufb          r73, r74, r75, r76
000061d0  mpyh           r71, r74, r81
000061d4  mpyu           r69, r81, r74
000061d8  stqd           r73, 0x20(r83)
000061dc  lqx            r66, r83, r72
000061e0  lqr            r6, 0x1A580
000061e4  a              r68, r70, r71
000061e8  a              r64, r68, r69
000061ec  rotqby         r3, r66, r67
000061f0  a              r4, r64, r65
000061f4  brsl           lr, JobDmaLargeCmd
000061f8  hbrr           unk_6238, Et__StreamBuffer__DecompressCacheBuffer
000061fc  lqr            r63, 0x1A580
00006200  shl            r62, r92, r63
00006204  brsl           r3, unk_6208
00006208  ai             r3, r3, 8
0000620c  bid            r3
00006210  wrch           ch22, r62
00006214  wrch           ch23, r91
00006218  rdch           r2, ch24
0000621c  brsl           r2, unk_6220
00006220  ai             r2, r2, 8
00006224  bie            r2
00006228  lqr            r61, 0x1A5A0
0000622c  lr             r3, r83
00006230  ai             r60, r61, 1
00006234  stqr           r60, 0x1A5A0
00006238  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
0000623c  lqd            r59, 0x20(r83)
00006240  nop            r127
00006244  rotqby         r82, r59, r83
00006248  il             r10, 0x1C
0000624c  lqd            r11, 0x30(r83)
00006250  il             r26, 0x54
00006254  cwd            r25, 0(r83)
00006258  ai             r23, r83, 0x1C
0000625c  lqx            r6, r83, r10
00006260  ai             r5, r83, 0x54
00006264  lqx            r17, r83, r26
00006268  lqd            r18, 0x10(r83)
0000626c  rotqby         r7, r11, r83
00006270  rotqby         r89, r6, r23
00006274  rotqby         r88, r17, r5
00006278  ori            r24, r7, 0x80
0000627c  rotqby         r86, r18, r83
00006280  shufb          r15, r24, r11, r25
00006284  stqd           r15, 0x30(r83)
00006288  lqd            r12, 0x20(r84)
0000628c  rotqby         r13, r12, r84
00006290  clgt           r81, r13, r87
00006294  brnz           r81, unk_6660
00006298  il             r31, 0x2C
0000629c  ai             r30, r84, 0x2C
000062a0  lqx            r29, r84, r31
000062a4  rotqby         r14, r29, r30
000062a8  a              r28, r13, r14
000062ac  clgt           r27, r28, r87
000062b0  nop            r127
000062b4  brnz           r27, unk_6528
000062b8  il             r51, 0x3C
000062bc  hbrr           unk_6334, Et__StreamBuffer__CompressCacheBuffer
000062c0  il             r50, 0xC
000062c4  lqd            r49, 0x30(r84)
000062c8  ai             r46, r84, 0x3C
000062cc  lqx            r45, r84, r51
000062d0  ai             r44, r84, 0xC
000062d4  lqx            r43, r84, r50
000062d8  lqd            r48, 0x10(r84)
000062dc  rotqby         r47, r49, r84
000062e0  rotqby         r40, r45, r46
000062e4  rotqby         r42, r43, r44
000062e8  rotqby         r36, r48, r84
000062ec  andi           r35, r47, 0x40
000062f0  lqd            r39, 0x10(r40)
000062f4  and            r41, r42, r96
000062f8  ceqi           r37, r41, 0
000062fc  rotqby         r38, r39, r40
00006300  selb           r81, r38, r36, r37
00006304  brz            r35, unk_63F0
00006308  il             r4, 0x28
0000630c  lr             r3, r84
00006310  ai             r20, r84, 0x28
00006314  lnop
00006318  a              r79, r13, r14
0000631c  lqx            r19, r84, r4
00006320  rotqby         r2, r19, r20
00006324  sf             r77, r13, r2
00006328  clgt           r78, r79, r2
0000632c  lnop
00006330  selb           r80, r14, r77, r78
00006334  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
00006338  il             r75, 4
0000633c  lqd            r74, 0x20(r84)
00006340  il             r76, 0x1C
00006344  hbrr           unk_639C, JobDmaLargeCmd
00006348  mpyh           r67, r81, r80
0000634c  lqx            r70, r84, r75
00006350  mpyh           r68, r80, r81
00006354  lqx            r72, r84, r76
00006358  mpyu           r66, r81, r80
0000635c  lqr            r6, 0x1A590
00006360  ai             r71, r84, 4
00006364  lnop
00006368  ai             r73, r84, 0x1C
0000636c  rotqby         r69, r74, r84
00006370  il             r7, 0x20
00006374  rotqby         r60, r70, r71
00006378  rotqby         r3, r72, r73
0000637c  mpyh           r63, r81, r69
00006380  mpyh           r64, r69, r81
00006384  mpyu           r62, r81, r69
00006388  a              r65, r67, r68
0000638c  a              r5, r65, r66
00006390  a              r61, r63, r64
00006394  a              r59, r61, r62
00006398  a              r4, r59, r60
0000639c  brsl           lr, JobDmaLargeCmd
000063a0  lqr            r58, 0x1A590
000063a4  shl            r57, r92, r58
000063a8  brsl           r3, unk_63AC
000063ac  ai             r3, r3, 8
000063b0  bid            r3
000063b4  wrch           ch22, r57
000063b8  wrch           ch23, r91
000063bc  rdch           r2, ch24
000063c0  brsl           r2, unk_63C4
000063c4  ai             r2, r2, 8
000063c8  bie            r2
000063cc  lqr            r55, 0x1A5B0
000063d0  il             r56, 0x2C
000063d4  lnop
000063d8  ai             r53, r84, 0x2C
000063dc  lqx            r52, r84, r56
000063e0  ai             r54, r55, 1
000063e4  stqr           r54, 0x1A5B0
000063e8  nop            r127
000063ec  rotqby         r14, r52, r53
000063f0  il             r41, 0x24
000063f4  lqd            r27, 0x20(r84)
000063f8  ai             r7, r84, 0x24
000063fc  lqd            r40, 0x30(r84)
00006400  il             r39, 4
00006404  lqx            r38, r84, r41
00006408  il             r6, 0x1C
0000640c  cwd            r11, 0(r84)
00006410  mpyh           r32, r81, r14
00006414  lqx            r34, r84, r39
00006418  mpyh           r33, r14, r81
0000641c  mpyu           r10, r81, r14
00006420  ai             r35, r84, 4
00006424  shufb          r37, r95, r40, r11
00006428  ai             r12, r84, 0x1C
0000642c  rotqby         r30, r38, r7
00006430  il             r7, 0x40
00006434  rotqby         r23, r34, r35
00006438  stqd           r37, 0x30(r84)
0000643c  sf             r31, r30, r87
00006440  a              r5, r32, r33
00006444  lnop
00006448  heqi           lr, r14, 0
0000644c  hbrr           unk_6494, unk_6470
00006450  clz            r18, r14
00006454  clz            r15, r31
00006458  il             r16, 1
0000645c  fsmbi          r13, 0
00006460  sf             r18, r15, r18
00006464  lr             r28, r31
00006468  shl            r16, r16, r18
0000646c  shl            r15, r14, r18
00006470  or             r9, r13, r16
00006474  rotqmbii       r16, r16, -1
00006478  clgt           r17, r15, r28
0000647c  lnop
00006480  sf             r18, r15, r28
00006484  rotqmbii       r15, r15, -1
00006488  selb           r13, r9, r13, r17
0000648c  lnop
00006490  selb           r28, r18, r28, r17
00006494  brnz           r16, loc_6470
00006498  a              r29, r30, r31
0000649c  hbrr           unk_64D4, JobDmaLargeCmd
000064a0  a              r5, r5, r10
000064a4  sf             r26, r28, r29
000064a8  mpyh           r24, r81, r26
000064ac  shufb          r18, r26, r27, r11
000064b0  mpyh           r25, r26, r81
000064b4  mpyu           r16, r81, r26
000064b8  stqd           r18, 0x20(r84)
000064bc  lqx            r15, r84, r6
000064c0  lqr            r6, 0x1A580
000064c4  a              r17, r24, r25
000064c8  a              r81, r17, r16
000064cc  rotqby         r3, r15, r12
000064d0  a              r4, r81, r23
000064d4  brsl           lr, JobDmaLargeCmd
000064d8  hbrr           unk_6518, Et__StreamBuffer__DecompressCacheBuffer
000064dc  lqr            r3, 0x1A580
000064e0  shl            r22, r92, r3
000064e4  brsl           r3, unk_64E8
000064e8  ai             r3, r3, 8
000064ec  bid            r3
000064f0  wrch           ch22, r22
000064f4  wrch           ch23, r91
000064f8  rdch           r2, ch24
000064fc  brsl           r2, unk_6500
00006500  ai             r2, r2, 8
00006504  bie            r2
00006508  lqr            r9, 0x1A5A0
0000650c  lr             r3, r84
00006510  ai             r8, r9, 1
00006514  stqr           r8, 0x1A5A0
00006518  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
0000651c  lqd            r21, 0x20(r84)
00006520  nop            r127
00006524  rotqby         r13, r21, r84
00006528  sf             r3, r82, r85
0000652c  lqd            r81, 0x30(r84)
00006530  a              r75, r89, r88
00006534  lqd            r9, 0x10(r84)
00006538  mpyh           r19, r86, r3
0000653c  cwd            r8, 0(r84)
00006540  mpyh           r20, r3, r86
00006544  mpyu           r78, r86, r3
00006548  il             r2, 0x1C
0000654c  lnop
00006550  sf             r74, r13, r87
00006554  rotqby         r22, r81, r84
00006558  il             r73, 0x54
0000655c  rotqby         r80, r9, r84
00006560  ai             r70, r84, 0x1C
00006564  lqx            r69, r84, r2
00006568  ai             r60, r84, 0x54
0000656c  ori            r21, r22, 0xC0
00006570  a              r77, r19, r20
00006574  lnop
00006578  mpyh           r71, r74, r80
0000657c  shufb          r79, r21, r81, r8
00006580  a              r76, r77, r78
00006584  mpyh           r72, r80, r74
00006588  a              r66, r75, r76
0000658c  rotqby         r62, r69, r70
00006590  mpyu           r68, r74, r80
00006594  stqd           r79, 0x30(r84)
00006598  ilhu           r56, 0x3D75
0000659c  lqd            r65, 0x30(r66)
000065a0  ilhu           r53, 0x3F0F
000065a4  lqd            r63, 0x50(r93)
000065a8  iohl           r56, 0xC28F
000065ac  lqx            r59, r84, r73
000065b0  iohl           r53, 0x5C28
000065b4  a              r67, r71, r72
000065b8  ilhu           r55, 0x3F80
000065bc  lnop
000065c0  a              r61, r67, r68
000065c4  rotqby         r64, r65, r66
000065c8  ilhu           r54, 0x3E80
000065cc  a              r57, r61, r62
000065d0  ai             r85, r85, 1
000065d4  rotqby         r58, r59, r60
000065d8  fm             r52, r63, r64
000065dc  a              r50, r90, r94
000065e0  a              r88, r57, r58
000065e4  ceq            r82, r50, r85
000065e8  nop            r127
000065ec  lqd            r51, 0x10(r88)
000065f0  fm             r14, r52, r56
000065f4  lqd            r47, 0x30(r88)
000065f8  fm             r49, r52, r55
000065fc  lqd            r44, 0x50(r88)
00006600  fm             r36, r52, r54
00006604  lqd            r48, 0x70(r88)
00006608  fm             r45, r52, r53
0000660c  cwd            r46, 0(r88)
00006610  shufb          r43, r14, r51, r46
00006614  shufb          r42, r49, r48, r46
00006618  shufb          r86, r36, r47, r46
0000661c  shufb          r89, r45, r44, r46
00006620  stqd           r43, 0x10(r88)
00006624  stqd           r42, 0x70(r88)
00006628  stqd           r86, 0x30(r88)
0000662c  stqd           r89, 0x50(r88)
00006630  brnz           r82, unk_6678
00006634  ai             r87, r87, 4
00006638  hbrr           unk_665C, loc_5FD0
0000663c  lqd            r2, 0x20(r83)
00006640  rotqby         r82, r2, r83
00006644  clgt           r89, r82, r85
00006648  brz            r89, loc_5FB4
0000664c  il             r8, 0x2C
00006650  ai             r21, r83, 0x2C
00006654  lqx            r20, r83, r8
00006658  rotqby         r13, r20, r21
0000665c  br             loc_5FD0
00006660  il             r34, 0x2C
00006664  ai             r33, r84, 0x2C
00006668  lqx            r32, r84, r34
0000666c  rotqby         r14, r32, r33
00006670  nop            r127
00006674  br             loc_62B8
00006678  lr             r3, r84
0000667c  brsl           lr, Et__StreamBuffer__WriteBackCache_0
00006680  lqd            lr, 0x160(sp)
00006684  ai             sp, sp, 0x150
00006688  lqd            r80, -0x10(sp)
0000668c  lqd            r81, -0x20(sp)
00006690  lqd            r82, -0x30(sp)
00006694  hbr            unk_66D4, lr
00006698  lqd            r83, -0x40(sp)
0000669c  lqd            r84, -0x50(sp)
000066a0  lqd            r85, -0x60(sp)
000066a4  lqd            r86, -0x70(sp)
000066a8  lqd            r87, -0x80(sp)
000066ac  lqd            r88, -0x90(sp)
000066b0  lqd            r89, -0xA0(sp)
000066b4  lqd            r90, -0xB0(sp)
000066b8  lqd            r91, -0xC0(sp)
000066bc  lqd            r92, -0xD0(sp)
000066c0  lqd            r93, -0xE0(sp)
000066c4  lqd            r94, -0xF0(sp)
000066c8  lqd            r95, -0x100(sp)
000066cc  lqd            r96, -0x110(sp)
000066d0  lqd            r126, -0x120(sp)
000066d4  bi             lr

Etc::Fur::RibbonProcessStage::UpdatePositionConstraints
000066d8  il             r24, 8
000066dc  lqd            r23, 0(r3)
000066e0  ai             r19, r3, 4
000066e4  stqd           r82, var_30(sp)
000066e8  ai             r11, r3, 8
000066ec  stqd           r83, var_40(sp)
000066f0  il             r83, 4
000066f4  stqd           r87, var_80(sp)
000066f8  ai             r10, r3, 0x14
000066fc  stqd           r88, var_90(sp)
00006700  il             r88, 0x14
00006704  stqd           r101, var_160(sp)
00006708  il             r16, 0x1C
0000670c  stqd           lr, arg_10(sp)
00006710  stqd           r80, var_10(sp)
00006714  stqd           r81, var_20(sp)
00006718  stqd           r84, var_50(sp)
0000671c  hbrp
00006720  stqd           r85, var_60(sp)
00006724  stqd           r86, var_70(sp)
00006728  stqd           r89, var_A0(sp)
0000672c  stqd           r90, var_B0(sp)
00006730  stqd           r91, var_C0(sp)
00006734  stqd           r92, var_D0(sp)
00006738  stqd           r93, var_E0(sp)
0000673c  stqd           r94, var_F0(sp)
00006740  stqd           r95, var_100(sp)
00006744  stqd           r96, var_110(sp)
00006748  stqd           r97, var_120(sp)
0000674c  stqd           r98, var_130(sp)
00006750  stqd           r99, var_140(sp)
00006754  stqd           r100, var_150(sp)
00006758  stqd           r102, var_170(sp)
0000675c  stqd           r103, var_180(sp)
00006760  hbrp
00006764  stqd           r104, var_190(sp)
00006768  stqd           r105, var_1A0(sp)
0000676c  stqd           r106, var_1B0(sp)
00006770  stqd           r107, var_1C0(sp)
00006774  stqd           r126, var_1D0(sp)
00006778  nop            r127
0000677c  stqd           sp, var_200(sp)
00006780  ai             sp, sp, -0x200
00006784  lqx            r18, r3, r83
00006788  rotqby         r21, r23, r3
0000678c  lqd            r20, 0x200+var_1E0(sp)
00006790  cwd            r22, 0x200+var_200(sp)
00006794  lqx            r15, r3, r24
00006798  cwd            r13, 0x200+var_200+4(sp)
0000679c  rotqby         r12, r18, r19
000067a0  lqx            r7, r3, r88
000067a4  shufb          r9, r21, r20, r22
000067a8  cwd            r14, 0x200+var_200+8(sp)
000067ac  rotqby         r8, r15, r11
000067b0  lqd            r17, 0x20(r3)
000067b4  shufb          r6, r12, r9, r13
000067b8  rotqby         r101, r7, r10
000067bc  lqx            r4, r3, r16
000067c0  hbrr           loc_67EC, Et__Mem__FrameAllocator__Allocate
000067c4  shufb          r5, r8, r6, r14
000067c8  rotqby         r82, r17, r3
000067cc  ai             r3, r3, 0x1C
000067d0  stqd           r5, 0x200+var_1E0(sp)
000067d4  lqd            r2, 0x10(r101)
000067d8  rotqby         r87, r4, r3
000067dc  brz            r2, loc_7C38
000067e0  il             r4, 0x150
000067e4  il             r5, 0x10
000067e8  ai             r3, sp, 0x200+var_1E0
000067ec  brsl           lr, Et__Mem__FrameAllocator__Allocate
000067f0  il             r4, 0x150
000067f4  lr             r85, r3
000067f8  il             r5, 0x10
000067fc  lnop
00006800  ai             r3, sp, 0x200+var_1E0
00006804  brsl           lr, Et__Mem__FrameAllocator__Allocate
00006808  il             r4, 0x150
0000680c  lr             r86, r3
00006810  il             r5, 0x10
00006814  lnop
00006818  ai             r3, sp, 0x200+var_1E0
0000681c  brsl           lr, Et__Mem__FrameAllocator__Allocate
00006820  nop            r127
00006824  hbrr           loc_6848, JobDmaLargeCmd
00006828  il             r5, 0x150
0000682c  lqd            r40, 0(r101)
00006830  lr             r84, r3
00006834  lqr            r6, 0x1A580
00006838  lr             r3, r85
0000683c  il             r7, 0x40
00006840  il             r89, 1
00006844  rotqbyi        r4, r40, 4
00006848  brsl           lr, JobDmaLargeCmd
0000684c  hbrr           unk_68AC, JobDmaLargeCmd
00006850  lqr            r39, 0x1A580
00006854  shl            r38, r89, r39
00006858  brsl           r3, sub_685C
0000685c  ai             r3, r3, 8
00006860  bid            r3
00006864  il             r81, 2
00006868  wrch           ch22, r38
0000686c  wrch           ch23, r81
00006870  rdch           r2, ch24
00006874  brsl           r2, unk_6878
00006878  ai             r2, r2, 8
0000687c  bie            r2
00006880  nop            r127
00006884  lqr            r37, 0x1A5A0
00006888  il             r5, 0x150
0000688c  lqr            r6, 0x1A580
00006890  il             r7, 0x40
00006894  lnop
00006898  lr             r3, r86
0000689c  lqd            r35, 0(r101)
000068a0  ai             r36, r37, 1
000068a4  stqr           r36, 0x1A5A0
000068a8  rotqbyi        r4, r35, 0xC
000068ac  brsl           lr, JobDmaLargeCmd
000068b0  hbrr           unk_6908, JobDmaLargeCmd
000068b4  lqr            r34, 0x1A580
000068b8  shl            r33, r89, r34
000068bc  brsl           r3, unk_68C0
000068c0  ai             r3, r3, 8
000068c4  bid            r3
000068c8  wrch           ch22, r33
000068cc  wrch           ch23, r81
000068d0  rdch           r2, ch24
000068d4  brsl           r2, unk_68D8
000068d8  ai             r2, r2, 8
000068dc  bie            r2
000068e0  nop            r127
000068e4  lqr            r32, 0x1A5A0
000068e8  il             r5, 0x150
000068ec  lqr            r6, 0x1A580
000068f0  il             r7, 0x40
000068f4  lnop
000068f8  lr             r3, r84
000068fc  lqd            r4, 0x10(r101)
00006900  ai             r31, r32, 1
00006904  stqr           r31, 0x1A5A0
00006908  brsl           lr, JobDmaLargeCmd
0000690c  hbrr           unk_6964, Et__Mem__FrameAllocator__GetFreeSizeBytes
00006910  lqr            r30, 0x1A580
00006914  shl            r80, r89, r30
00006918  brsl           r2, unk_691C
0000691c  ai             r2, r2, 8
00006920  bid            r2
00006924  wrch           ch22, r80
00006928  wrch           ch23, r81
0000692c  rdch           r2, ch24
00006930  brsl           r2, unk_6934
00006934  ai             r2, r2, 8
00006938  bie            r2
0000693c  lqr            r29, 0x1A5A0
00006940  ai             r27, r84, 4
00006944  lqx            r26, r84, r83
00006948  ai             r28, r29, 1
0000694c  stqr           r28, 0x1A5A0
00006950  rotqby         r25, r26, r27
00006954  brz            r25, loc_7C38
00006958  ilhu           r104, 0xAAAB
0000695c  lnop
00006960  ai             r3, sp, 0x20
00006964  brsl           lr, Et__Mem__FrameAllocator__GetFreeSizeBytes
00006968  iohl           r104, 0xAAAA
0000696c  lqd            r106, 0x10(r85)
00006970  ilhu           r102, 0xAAAA
00006974  lqd            r105, 0x10(r84)
00006978  mpyu           r99, r3, r104
0000697c  lqd            r103, 0x10(r86)
00006980  iohl           r102, 0xAAAB
00006984  mpyhhu         r98, r3, r104
00006988  mpyu           r96, r3, r102
0000698c  lnop
00006990  mpyhhu         r94, r3, r102
00006994  rotqby         r77, r106, r85
00006998  il             r5, 0x10
0000699c  rotqby         r72, r105, r84
000069a0  ai             r3, sp, 0x20
000069a4  rotqby         r71, r103, r86
000069a8  shli           r97, r99, 0x10
000069ac  rotmi          r95, r99, -0x10
000069b0  shli           r79, r98, 0x10
000069b4  rotmi          r75, r98, -0x10
000069b8  a              r78, r96, r97
000069bc  cg             r74, r96, r97
000069c0  cg             r73, r78, r79
000069c4  addx           r74, r94, r95
000069c8  shli           r76, r77, 2
000069cc  addx           r73, r74, r75
000069d0  a              r90, r87, r82
000069d4  rotmi          r66, r73, -1
000069d8  a              r70, r76, r77
000069dc  lnop
000069e0  heqi           lr, r72, 0
000069e4  hbrr           unk_6A2C, unk_6A08
000069e8  clz            r9, r72
000069ec  clz            r4, r66
000069f0  il             r6, 1
000069f4  fsmbi          r2, 0
000069f8  sf             r9, r4, r9
000069fc  lr             r69, r66
00006a00  shl            r6, r6, r9
00006a04  shl            r4, r72, r9
00006a08  or             r10, r2, r6
00006a0c  rotqmbii       r6, r6, -1
00006a10  clgt           r7, r4, r69
00006a14  lnop
00006a18  sf             r9, r4, r69
00006a1c  rotqmbii       r4, r4, -1
00006a20  selb           r2, r10, r2, r7
00006a24  lnop
00006a28  selb           r69, r9, r69, r7
00006a2c  brnz           r6, loc_6A08
00006a30  heqi           lr, r71, 0
00006a34  hbrr           unk_6A7C, unk_6A58
00006a38  clz            r15, r71
00006a3c  clz            r11, r66
00006a40  il             r13, 1
00006a44  fsmbi          r4, 0
00006a48  sf             r15, r11, r15
00006a4c  lr             r68, r66
00006a50  shl            r13, r13, r15
00006a54  shl            r11, r71, r15
00006a58  or             r16, r4, r13
00006a5c  rotqmbii       r13, r13, -1
00006a60  clgt           r14, r11, r68
00006a64  lnop
00006a68  sf             r15, r11, r68
00006a6c  rotqmbii       r11, r11, -1
00006a70  selb           r4, r16, r4, r14
00006a74  lnop
00006a78  selb           r68, r15, r68, r14
00006a7c  brnz           r13, loc_6A58
00006a80  heqi           lr, r70, 0
00006a84  hbrr           unk_6ACC, unk_6AA8
00006a88  clz            r4, r70
00006a8c  clz            r17, r66
00006a90  il             r18, 1
00006a94  fsmbi          r6, 0
00006a98  sf             r4, r17, r4
00006a9c  lr             r67, r66
00006aa0  shl            r18, r18, r4
00006aa4  shl            r17, r70, r4
00006aa8  or             r7, r6, r18
00006aac  rotqmbii       r18, r18, -1
00006ab0  clgt           r19, r17, r67
00006ab4  lnop
00006ab8  sf             r4, r17, r67
00006abc  rotqmbii       r17, r17, -1
00006ac0  selb           r6, r7, r6, r19
00006ac4  lnop
00006ac8  selb           r67, r4, r67, r19
00006acc  brnz           r18, loc_6AA8
00006ad0  sf             r93, r69, r66
00006ad4  sf             r92, r68, r66
00006ad8  sf             r91, r67, r66
00006adc  lr             r4, r93
00006ae0  brsl           lr, Et__Mem__FrameAllocator__Allocate
00006ae4  lr             r5, r93
00006ae8  lr             r4, r3
00006aec  lr             r3, r84
00006af0  brsl           lr, Et__StreamBuffer__SetCacheBuffer
00006af4  lr             r4, r92
00006af8  il             r5, 0x10
00006afc  lnop
00006b00  ai             r3, sp, 0x20
00006b04  brsl           lr, Et__Mem__FrameAllocator__Allocate
00006b08  lr             r5, r92
00006b0c  lnop
00006b10  lr             r4, r3
00006b14  lr             r3, r86
00006b18  brsl           lr, Et__StreamBuffer__SetCacheBuffer
00006b1c  lr             r4, r91
00006b20  il             r5, 0x10
00006b24  lnop
00006b28  ai             r3, sp, 0x20
00006b2c  brsl           lr, Et__Mem__FrameAllocator__Allocate
00006b30  lr             r5, r91
00006b34  lnop
00006b38  lr             r4, r3
00006b3c  lr             r3, r85
00006b40  nop            r127
00006b44  brsl           lr, Et__StreamBuffer__SetCacheBuffer
00006b48  lr             r4, r87
00006b4c  lr             r5, r90
00006b50  lr             r3, r85
00006b54  brsl           lr, Et__StreamBuffer__SetCacheElementRange
00006b58  ilhu           r65, 0xCCCD
00006b5c  lqx            r41, r84, r88
00006b60  ilhu           r64, 0xCCCC
00006b64  hbrr           unk_6C18, unk_6C38
00006b68  iohl           r65, 0xCCCC
00006b6c  iohl           r64, 0xCCCD
00006b70  mpyu           r63, r87, r65
00006b74  mpyu           r62, r90, r65
00006b78  mpyhhu         r60, r90, r65
00006b7c  mpyhhu         r61, r87, r65
00006b80  mpyu           r58, r87, r64
00006b84  mpyu           r56, r90, r64
00006b88  mpyhhu         r83, r90, r64
00006b8c  mpyhhu         r54, r87, r64
00006b90  shli           r59, r63, 0x10
00006b94  shli           r57, r62, 0x10
00006b98  rotmi          r55, r63, -0x10
00006b9c  rotmi          r53, r62, -0x10
00006ba0  shli           r52, r61, 0x10
00006ba4  shli           r50, r60, 0x10
00006ba8  rotmi          r48, r61, -0x10
00006bac  rotmi          r46, r60, -0x10
00006bb0  cg             r47, r58, r59
00006bb4  cg             r45, r56, r57
00006bb8  a              r51, r58, r59
00006bbc  a              r49, r56, r57
00006bc0  ai             r42, r84, 0x14
00006bc4  addx           r47, r54, r55
00006bc8  addx           r45, r83, r53
00006bcc  rotqby         r4, r41, r42
00006bd0  cg             r44, r51, r52
00006bd4  cg             r43, r49, r50
00006bd8  addx           r44, r47, r48
00006bdc  addx           r43, r45, r46
00006be0  rotmi          r102, r44, -2
00006be4  lnop
00006be8  rotmi          r5, r43, -2
00006bec  brz            r4, unk_6C44
00006bf0  ilhu           r3, 0xB9D3
00006bf4  lqd            r2, 0x50(r84)
00006bf8  il             r6, 0
00006bfc  iohl           r3, 0x1B0A
00006c00  rotqby         r107, r2, r84
00006c04  ceq            r88, r107, r3
00006c08  nop            r127
00006c0c  brnz           r88, unk_6C48
00006c10  lr             r7, r3
00006c14  lr             r3, r84
00006c18  br             unk_6C38
00006c1c  hbrr           unk_6C40, loc_6C1C
00006c20  nop            r127
00006c24  lqd            r14, 0x60(r3)
00006c28  rotqby         r8, r14, r3
00006c2c  ai             r3, r3, 0x10
00006c30  ceq            r87, r8, r7
00006c34  brnz           r87, unk_6C48
00006c38  ai             r6, r6, 1
00006c3c  ceq            r10, r4, r6
00006c40  brz            r10, loc_6C1C
00006c44  il             r6, -1
00006c48  ilhu           r9, 0x4040
00006c4c  lqd            r82, 0x40(r101)
00006c50  ilhu           r16, 0x3F80
00006c54  hbrr           unk_6CB0, unk_7C08
00006c58  clgt           r7, r5, r102
00006c5c  frest          r13, r9
00006c60  fi             r12, r9, r13
00006c64  rotqbyi        r103, r82, 4
00006c68  fs             r3, r16, r103
00006c6c  fm             r11, r3, r12
00006c70  fnms           r15, r11, r9, r3
00006c74  fma            r104, r15, r12, r11
00006c78  nop            r127
00006c7c  brz            r7, unk_7C30
00006c80  shli           r17, r6, 4
00006c84  lr             r91, r102
00006c88  shli           r6, r102, 2
00006c8c  il             r99, 0x2000
00006c90  sf             r105, r102, r5
00006c94  a              r93, r17, r84
00006c98  a              r95, r6, r102
00006c9c  il             r97, 1
00006ca0  il             r96, 2
00006ca4  ila            r100, unk_FFFF
00006ca8  ila            r106, unk_10203
00006cac  il             r107, 0x100
00006cb0  br             unk_7C08
00006cb4  il             r23, 0x2C
00006cb8  ai             r22, r86, 0x2C
00006cbc  lqx            r21, r86, r23
00006cc0  rotqby         r13, r21, r22
00006cc4  a              r20, r80, r13
00006cc8  clgt           r19, r20, r91
00006ccc  brnz           r19, unk_6F40
00006cd0  il             r4, 0x3C
00006cd4  hbrr           unk_6D4C, Et__StreamBuffer__CompressCacheBuffer
00006cd8  il             r40, 0xC
00006cdc  lqd            r39, 0x30(r86)
00006ce0  ai             r36, r86, 0x3C
00006ce4  lqx            r35, r86, r4
00006ce8  ai             r34, r86, 0xC
00006cec  lqx            r33, r86, r40
00006cf0  lqd            r38, 0x10(r86)
00006cf4  rotqby         r37, r39, r86
00006cf8  rotqby         r30, r35, r36
00006cfc  rotqby         r32, r33, r34
00006d00  rotqby         r28, r38, r86
00006d04  andi           r27, r37, 0x40
00006d08  lqd            r89, 0x10(r30)
00006d0c  and            r31, r32, r99
00006d10  ceqi           r29, r31, 0
00006d14  rotqby         r81, r89, r30
00006d18  selb           r81, r81, r28, r29
00006d1c  brz            r27, unk_6E08
00006d20  il             r70, 0x28
00006d24  lr             r3, r86
00006d28  ai             r69, r86, 0x28
00006d2c  lnop
00006d30  a              r66, r80, r13
00006d34  lqx            r68, r86, r70
00006d38  rotqby         r67, r68, r69
00006d3c  sf             r65, r80, r67
00006d40  clgt           r92, r66, r67
00006d44  lnop
00006d48  selb           r90, r13, r65, r92
00006d4c  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
00006d50  il             r63, 4
00006d54  lqd            r62, 0x20(r86)
00006d58  il             r64, 0x1C
00006d5c  hbrr           unk_6DB4, JobDmaLargeCmd
00006d60  mpyh           r55, r81, r90
00006d64  lqx            r58, r86, r63
00006d68  mpyh           r56, r90, r81
00006d6c  lqx            r60, r86, r64
00006d70  mpyu           r54, r81, r90
00006d74  lqr            r6, 0x1A590
00006d78  ai             r59, r86, 4
00006d7c  lnop
00006d80  ai             r61, r86, 0x1C
00006d84  rotqby         r57, r62, r86
00006d88  il             r7, 0x20
00006d8c  rotqby         r49, r58, r59
00006d90  rotqby         r3, r60, r61
00006d94  mpyh           r52, r81, r57
00006d98  mpyh           r83, r57, r81
00006d9c  mpyu           r51, r81, r57
00006da0  a              r53, r55, r56
00006da4  a              r5, r53, r54
00006da8  a              r50, r52, r83
00006dac  a              r48, r50, r51
00006db0  a              r4, r48, r49
00006db4  brsl           lr, JobDmaLargeCmd
00006db8  lqr            r47, 0x1A590
00006dbc  shl            r46, r97, r47
00006dc0  brsl           r3, unk_6DC4
00006dc4  ai             r3, r3, 8
00006dc8  bid            r3
00006dcc  wrch           ch22, r46
00006dd0  wrch           ch23, r96
00006dd4  rdch           r2, ch24
00006dd8  brsl           r2, unk_6DDC
00006ddc  ai             r2, r2, 8
00006de0  bie            r2
00006de4  lqr            r44, 0x1A5B0
00006de8  il             r45, 0x2C
00006dec  lnop
00006df0  ai             r42, r86, 0x2C
00006df4  lqx            r41, r86, r45
00006df8  ai             r43, r44, 1
00006dfc  stqr           r43, 0x1A5B0
00006e00  nop            r127
00006e04  rotqby         r13, r41, r42
00006e08  il             r23, 0x24
00006e0c  lqd            r22, 0x30(r86)
00006e10  ai             r7, r86, 0x24
00006e14  cwd            r11, 0(r86)
00006e18  mpyh           r16, r81, r13
00006e1c  lqx            r19, r86, r23
00006e20  mpyh           r17, r13, r81
00006e24  lqd            r12, 0x20(r86)
00006e28  il             r21, 4
00006e2c  mpyu           r6, r81, r13
00006e30  il             r2, 0x1C
00006e34  shufb          r18, r107, r22, r11
00006e38  ai             r5, r86, 4
00006e3c  lqx            r8, r86, r21
00006e40  ai             r79, r86, 0x1C
00006e44  rotqby         r3, r19, r7
00006e48  il             r7, 0x40
00006e4c  lnop
00006e50  a              r82, r16, r17
00006e54  stqd           r18, 0x30(r86)
00006e58  sf             r20, r3, r91
00006e5c  rotqby         r77, r8, r5
00006e60  heqi           lr, r13, 0
00006e64  hbrr           unk_6EAC, unk_6E88
00006e68  clz            r18, r13
00006e6c  clz            r15, r20
00006e70  il             r16, 1
00006e74  fsmbi          r14, 0
00006e78  sf             r18, r15, r18
00006e7c  lr             r9, r20
00006e80  shl            r16, r16, r18
00006e84  shl            r15, r13, r18
00006e88  or             r19, r14, r16
00006e8c  rotqmbii       r16, r16, -1
00006e90  clgt           r17, r15, r9
00006e94  lnop
00006e98  sf             r18, r15, r9
00006e9c  rotqmbii       r15, r15, -1
00006ea0  selb           r14, r19, r14, r17
00006ea4  lnop
00006ea8  selb           r9, r18, r9, r17
00006eac  brnz           r16, loc_6E88
00006eb0  a              r5, r82, r6
00006eb4  hbrr           unk_6EEC, JobDmaLargeCmd
00006eb8  a              r15, r3, r20
00006ebc  sf             r10, r9, r15
00006ec0  mpyh           r88, r81, r10
00006ec4  shufb          r14, r10, r12, r11
00006ec8  mpyh           r87, r10, r81
00006ecc  mpyu           r98, r81, r10
00006ed0  stqd           r14, 0x20(r86)
00006ed4  lqx            r78, r86, r2
00006ed8  lqr            r6, 0x1A580
00006edc  a              r94, r88, r87
00006ee0  a              r76, r94, r98
00006ee4  rotqby         r3, r78, r79
00006ee8  a              r4, r76, r77
00006eec  brsl           lr, JobDmaLargeCmd
00006ef0  hbrr           unk_6F30, Et__StreamBuffer__DecompressCacheBuffer
00006ef4  lqr            r75, 0x1A580
00006ef8  shl            r74, r97, r75
00006efc  brsl           r3, unk_6F00
00006f00  ai             r3, r3, 8
00006f04  bid            r3
00006f08  wrch           ch22, r74
00006f0c  wrch           ch23, r96
00006f10  rdch           r2, ch24
00006f14  brsl           r2, unk_6F18
00006f18  ai             r2, r2, 8
00006f1c  bie            r2
00006f20  lqr            r73, 0x1A5A0
00006f24  lr             r3, r86
00006f28  ai             r72, r73, 1
00006f2c  stqr           r72, 0x1A5A0
00006f30  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
00006f34  lqd            r71, 0x20(r86)
00006f38  nop            r127
00006f3c  rotqby         r80, r71, r86
00006f40  sf             r28, r80, r91
00006f44  lqd            r42, 0x30(r86)
00006f48  il             r44, 0x1C
00006f4c  lqd            r41, 0x10(r86)
00006f50  il             r43, 0x54
00006f54  cwd            r13, 0(r86)
00006f58  ai             r37, r86, 0x1C
00006f5c  lqx            r36, r86, r44
00006f60  ai             r34, r86, 0x54
00006f64  lqx            r33, r86, r43
00006f68  rotqby         r4, r42, r86
00006f6c  rotqby         r38, r41, r86
00006f70  rotqby         r81, r36, r37
00006f74  ori            r40, r4, 0x80
00006f78  mpyh           r31, r28, r38
00006f7c  rotqby         r25, r33, r34
00006f80  mpyh           r32, r38, r28
00006f84  shufb          r35, r40, r42, r13
00006f88  mpyu           r30, r28, r38
00006f8c  stqd           r35, 0x30(r86)
00006f90  lqd            r27, 0x20(r85)
00006f94  a              r89, r31, r32
00006f98  a              r29, r89, r30
00006f9c  lnop
00006fa0  a              r26, r29, r81
00006fa4  rotqby         r80, r27, r85
00006fa8  a              r92, r26, r25
00006fac  clgt           r24, r80, r95
00006fb0  brnz           r24, unk_7CD8
00006fb4  il             r49, 0x2C
00006fb8  ai             r48, r85, 0x2C
00006fbc  lqx            r47, r85, r49
00006fc0  rotqby         r13, r47, r48
00006fc4  a              r46, r80, r13
00006fc8  clgt           r45, r46, r95
00006fcc  brnz           r45, unk_7240
00006fd0  il             r67, 0x3C
00006fd4  hbrr           unk_704C, Et__StreamBuffer__CompressCacheBuffer
00006fd8  il             r66, 0xC
00006fdc  lqd            r65, 0x30(r85)
00006fe0  ai             r62, r85, 0x3C
00006fe4  lqx            r90, r85, r67
00006fe8  ai             r61, r85, 0xC
00006fec  lqx            r60, r85, r66
00006ff0  lqd            r64, 0x10(r85)
00006ff4  rotqby         r63, r65, r85
00006ff8  rotqby         r57, r90, r62
00006ffc  rotqby         r59, r60, r61
00007000  rotqby         r53, r64, r85
00007004  andi           r83, r63, 0x40
00007008  lqd            r56, 0x10(r57)
0000700c  and            r58, r59, r99
00007010  ceqi           r54, r58, 0
00007014  rotqby         r55, r56, r57
00007018  selb           r81, r55, r53, r54
0000701c  brz            r83, unk_7108
00007020  il             r19, 0x28
00007024  lr             r3, r85
00007028  ai             r5, r85, 0x28
0000702c  lnop
00007030  a              r17, r80, r13
00007034  lqx            r18, r85, r19
00007038  rotqby         r8, r18, r5
0000703c  sf             r6, r80, r8
00007040  clgt           r16, r17, r8
00007044  lnop
00007048  selb           r82, r13, r6, r16
0000704c  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
00007050  il             r3, 4
00007054  lqd            r15, 0x20(r85)
00007058  il             r20, 0x1C
0000705c  hbrr           unk_70B4, JobDmaLargeCmd
00007060  mpyh           r14, r81, r82
00007064  lqx            r2, r85, r3
00007068  mpyh           r87, r82, r81
0000706c  lqx            r11, r85, r20
00007070  mpyu           r88, r82, r81
00007074  lqr            r6, 0x1A590
00007078  ai             r12, r85, 4
0000707c  lnop
00007080  ai             r9, r85, 0x1C
00007084  rotqby         r10, r15, r85
00007088  il             r7, 0x20
0000708c  rotqby         r76, r2, r12
00007090  rotqby         r3, r11, r9
00007094  mpyh           r79, r81, r10
00007098  mpyh           r94, r10, r81
0000709c  mpyu           r78, r81, r10
000070a0  a              r98, r87, r14
000070a4  a              r5, r98, r88
000070a8  a              r77, r79, r94
000070ac  a              r75, r77, r78
000070b0  a              r4, r75, r76
000070b4  brsl           lr, JobDmaLargeCmd
000070b8  lqr            r74, 0x1A590
000070bc  shl            r73, r97, r74
000070c0  brsl           r3, unk_70C4
000070c4  ai             r3, r3, 8
000070c8  bid            r3
000070cc  wrch           ch22, r73
000070d0  wrch           ch23, r96
000070d4  rdch           r2, ch24
000070d8  brsl           r2, unk_70DC
000070dc  ai             r2, r2, 8
000070e0  bie            r2
000070e4  lqr            r71, 0x1A5B0
000070e8  il             r72, 0x2C
000070ec  lnop
000070f0  ai             r69, r85, 0x2C
000070f4  lqx            r68, r85, r72
000070f8  ai             r70, r71, 1
000070fc  stqr           r70, 0x1A5B0
00007100  nop            r127
00007104  rotqby         r13, r68, r69
00007108  il             r50, 0x24
0000710c  lqd            r35, 0x20(r85)
00007110  ai             r47, r85, 0x24
00007114  lqd            r49, 0x30(r85)
00007118  il             r48, 4
0000711c  lqx            r46, r85, r50
00007120  il             r32, 0x1C
00007124  cwd            r36, 0(r85)
00007128  mpyh           r42, r81, r13
0000712c  lqx            r44, r85, r48
00007130  mpyh           r43, r13, r81
00007134  mpyu           r40, r81, r13
00007138  ai             r4, r85, 4
0000713c  shufb          r45, r107, r49, r36
00007140  ai             r29, r85, 0x1C
00007144  rotqby         r38, r46, r47
00007148  il             r7, 0x40
0000714c  rotqby         r26, r44, r4
00007150  stqd           r45, 0x30(r85)
00007154  sf             r41, r38, r95
00007158  a              r39, r42, r43
0000715c  lnop
00007160  heqi           lr, r13, 0
00007164  hbrr           unk_71AC, unk_7188
00007168  clz            r17, r13
0000716c  clz            r14, r41
00007170  il             r15, 1
00007174  fsmbi          r9, 0
00007178  sf             r17, r14, r17
0000717c  lr             r37, r41
00007180  shl            r15, r15, r17
00007184  shl            r14, r13, r17
00007188  or             r18, r9, r15
0000718c  rotqmbii       r15, r15, -1
00007190  clgt           r16, r14, r37
00007194  lnop
00007198  sf             r17, r14, r37
0000719c  rotqmbii       r14, r14, -1
000071a0  selb           r9, r18, r9, r16
000071a4  lnop
000071a8  selb           r37, r17, r37, r16
000071ac  brnz           r15, loc_7188
000071b0  a              r28, r38, r41
000071b4  hbrr           unk_71EC, JobDmaLargeCmd
000071b8  a              r5, r39, r40
000071bc  sf             r34, r37, r28
000071c0  mpyh           r30, r81, r34
000071c4  shufb          r33, r34, r35, r36
000071c8  mpyh           r31, r34, r81
000071cc  mpyu           r89, r81, r34
000071d0  stqd           r33, 0x20(r85)
000071d4  lqx            r27, r85, r32
000071d8  lqr            r6, 0x1A580
000071dc  a              r81, r30, r31
000071e0  a              r25, r81, r89
000071e4  rotqby         r3, r27, r29
000071e8  a              r4, r25, r26
000071ec  brsl           lr, JobDmaLargeCmd
000071f0  hbrr           unk_7230, Et__StreamBuffer__DecompressCacheBuffer
000071f4  lqr            r24, 0x1A580
000071f8  shl            r23, r97, r24
000071fc  brsl           r3, unk_7200
00007200  ai             r3, r3, 8
00007204  bid            r3
00007208  wrch           ch22, r23
0000720c  wrch           ch23, r96
00007210  rdch           r2, ch24
00007214  brsl           r2, unk_7218
00007218  ai             r2, r2, 8
0000721c  bie            r2
00007220  lqr            r22, 0x1A5A0
00007224  lr             r3, r85
00007228  ai             r21, r22, 1
0000722c  stqr           r21, 0x1A5A0
00007230  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
00007234  lqd            r7, 0x20(r85)
00007238  nop            r127
0000723c  rotqby         r80, r7, r85
00007240  il             r76, 0x1C
00007244  lqd            r74, 0x30(r85)
00007248  il             r75, 0x54
0000724c  lqd            r72, 0x10(r85)
00007250  sf             r13, r80, r95
00007254  cwd            r71, 0(r85)
00007258  ai             r67, r85, 0x1C
0000725c  lqx            r66, r85, r76
00007260  ai             r63, r85, 0x54
00007264  lqx            r62, r85, r75
00007268  rotqby         r73, r74, r85
0000726c  rotqby         r68, r72, r85
00007270  rotqby         r55, r66, r67
00007274  ori            r70, r73, 0xC0
00007278  mpyh           r53, r13, r68
0000727c  rotqby         r52, r62, r63
00007280  mpyh           r64, r68, r13
00007284  shufb          r65, r70, r74, r71
00007288  mpyu           r90, r13, r68
0000728c  stqd           r65, 0x30(r85)
00007290  lqd            r58, 0x20(r92)
00007294  lqd            r56, 0x20(r84)
00007298  a              r61, r53, r64
0000729c  lqd            r60, 0x30(r101)
000072a0  a              r54, r61, r90
000072a4  lnop
000072a8  a              r83, r54, r55
000072ac  rotqbyi        r57, r58, 8
000072b0  rotqby         r80, r56, r84
000072b4  fm             r98, r60, r58
000072b8  a              r88, r83, r52
000072bc  and            r82, r100, r57
000072c0  clgt           r51, r80, r82
000072c4  brnz           r51, unk_7CC4
000072c8  il             r87, 0x2C
000072cc  ai             r94, r84, 0x2C
000072d0  lqx            r79, r84, r87
000072d4  rotqby         r14, r79, r94
000072d8  a              r78, r80, r14
000072dc  clgt           r77, r78, r82
000072e0  nop            r127
000072e4  brnz           r77, unk_7570
000072e8  il             r24, 0x3C
000072ec  hbrr           unk_7364, Et__StreamBuffer__CompressCacheBuffer
000072f0  il             r23, 0xC
000072f4  lqd            r22, 0x30(r84)
000072f8  ai             r19, r84, 0x3C
000072fc  lqx            r5, r84, r24
00007300  ai             r18, r84, 0xC
00007304  lqx            r8, r84, r23
00007308  lqd            r7, 0x10(r84)
0000730c  rotqby         r21, r22, r84
00007310  rotqby         r6, r5, r19
00007314  rotqby         r17, r8, r18
00007318  rotqby         r9, r7, r84
0000731c  andi           r11, r21, 0x40
00007320  lqd            r20, 0x10(r6)
00007324  and            r16, r17, r99
00007328  ceqi           r15, r16, 0
0000732c  rotqby         r3, r20, r6
00007330  selb           r81, r3, r9, r15
00007334  brz            r11, unk_7420
00007338  il             r55, 0x28
0000733c  lr             r3, r84
00007340  ai             r54, r84, 0x28
00007344  lnop
00007348  a              r50, r80, r14
0000734c  lqx            r52, r84, r55
00007350  rotqby         r51, r52, r54
00007354  sf             r48, r80, r51
00007358  clgt           r49, r50, r51
0000735c  lnop
00007360  selb           r83, r14, r48, r49
00007364  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
00007368  il             r46, 4
0000736c  lqd            r45, 0x20(r84)
00007370  il             r47, 0x1C
00007374  hbrr           unk_73CC, JobDmaLargeCmd
00007378  mpyh           r40, r81, r83
0000737c  lqx            r42, r84, r46
00007380  mpyh           r38, r83, r81
00007384  lqx            r44, r84, r47
00007388  mpyu           r39, r81, r83
0000738c  lqr            r6, 0x1A590
00007390  ai             r43, r84, 4
00007394  lnop
00007398  ai             r4, r84, 0x1C
0000739c  rotqby         r41, r45, r84
000073a0  il             r7, 0x20
000073a4  rotqby         r33, r42, r43
000073a8  rotqby         r3, r44, r4
000073ac  mpyh           r36, r81, r41
000073b0  mpyh           r37, r41, r81
000073b4  mpyu           r35, r81, r41
000073b8  a              r28, r40, r38
000073bc  a              r5, r28, r39
000073c0  a              r34, r36, r37
000073c4  a              r32, r34, r35
000073c8  a              r4, r32, r33
000073cc  brsl           lr, JobDmaLargeCmd
000073d0  lqr            r31, 0x1A590
000073d4  shl            r30, r97, r31
000073d8  brsl           r3, unk_73DC
000073dc  ai             r3, r3, 8
000073e0  bid            r3
000073e4  wrch           ch22, r30
000073e8  wrch           ch23, r96
000073ec  rdch           r2, ch24
000073f0  brsl           r2, unk_73F4
000073f4  ai             r2, r2, 8
000073f8  bie            r2
000073fc  lqr            r29, 0x1A5B0
00007400  il             r89, 0x2C
00007404  lnop
00007408  ai             r26, r84, 0x2C
0000740c  lqx            r25, r84, r89
00007410  ai             r27, r29, 1
00007414  stqr           r27, 0x1A5B0
00007418  nop            r127
0000741c  rotqby         r14, r25, r26
00007420  il             r6, 0x24
00007424  lqd            r3, 0x30(r84)
00007428  ai             r11, r84, 0x24
0000742c  cwd            r72, 0(r84)
00007430  il             r15, 0x100
00007434  lqx            r12, r84, r6
00007438  il             r20, 4
0000743c  lqd            r68, 0x20(r84)
00007440  il             r69, 0x1C
00007444  lqx            r87, r84, r20
00007448  mpyh           r77, r81, r14
0000744c  shufb          r2, r15, r3, r72
00007450  mpyh           r78, r14, r81
00007454  lnop
00007458  mpyu           r74, r81, r14
0000745c  rotqby         r79, r12, r11
00007460  ai             r10, r84, 4
00007464  stqd           r2, 0x30(r84)
00007468  ai             r64, r84, 0x1C
0000746c  rotqby         r63, r87, r10
00007470  sf             r94, r79, r82
00007474  il             r7, 0x40
00007478  heqi           lr, r14, 0
0000747c  hbrr           unk_74C4, unk_74A0
00007480  clz            r17, r14
00007484  clz            r6, r94
00007488  il             r15, 1
0000748c  fsmbi          r19, 0
00007490  sf             r17, r6, r17
00007494  lr             r75, r94
00007498  shl            r15, r15, r17
0000749c  shl            r6, r14, r17
000074a0  or             r18, r19, r15
000074a4  rotqmbii       r15, r15, -1
000074a8  clgt           r16, r6, r75
000074ac  lnop
000074b0  sf             r17, r6, r75
000074b4  rotqmbii       r6, r6, -1
000074b8  selb           r19, r18, r19, r16
000074bc  lnop
000074c0  selb           r75, r17, r75, r16
000074c4  brnz           r15, loc_74A0
000074c8  a              r76, r79, r94
000074cc  hbrr           unk_750C, JobDmaLargeCmd
000074d0  a              r73, r77, r78
000074d4  sf             r71, r75, r76
000074d8  a              r5, r73, r74
000074dc  lnop
000074e0  mpyh           r67, r81, r71
000074e4  shufb          r70, r71, r68, r72
000074e8  mpyh           r13, r71, r81
000074ec  mpyu           r66, r81, r71
000074f0  stqd           r70, 0x20(r84)
000074f4  lqx            r53, r84, r69
000074f8  lqr            r6, 0x1A580
000074fc  a              r65, r67, r13
00007500  a              r62, r65, r66
00007504  rotqby         r3, r53, r64
00007508  a              r4, r62, r63
0000750c  brsl           lr, JobDmaLargeCmd
00007510  hbrr           unk_7554, Et__StreamBuffer__DecompressCacheBuffer
00007514  lqr            r90, 0x1A580
00007518  shl            r61, r97, r90
0000751c  brsl           r3, unk_7520
00007520  ai             r3, r3, 8
00007524  bid            r3
00007528  wrch           ch22, r61
0000752c  wrch           ch23, r96
00007530  rdch           r2, ch24
00007534  brsl           r2, unk_7538
00007538  ai             r2, r2, 8
0000753c  bie            r2
00007540  lqr            r60, 0x1A5A0
00007544  lr             r3, r84
00007548  ai             r59, r60, 1
0000754c  stqr           r59, 0x1A5A0
00007550  nop            r127
00007554  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
00007558  il             r58, 0x2C
0000755c  lqd            r57, 0x20(r84)
00007560  ai             r56, r84, 0x2C
00007564  lqx            r81, r84, r58
00007568  rotqby         r80, r57, r84
0000756c  rotqby         r14, r81, r56
00007570  il             r89, 0x1C
00007574  lqd            r35, 0x30(r84)
00007578  il             r27, 0x54
0000757c  cwd            r83, 0(r84)
00007580  sf             r31, r80, r82
00007584  lqd            r33, 0x10(r84)
00007588  ai             r87, r84, 0x1C
0000758c  lqx            r30, r84, r89
00007590  ai             r9, r93, 0x54
00007594  a              r10, r80, r14
00007598  rotqby         r34, r35, r84
0000759c  rotqby         r13, r33, r84
000075a0  rotqby         r16, r30, r87
000075a4  ori            r15, r34, 0x80
000075a8  mpyh           r25, r13, r31
000075ac  shufb          r29, r15, r35, r83
000075b0  mpyh           r26, r31, r13
000075b4  mpyu           r24, r13, r31
000075b8  stqd           r29, 0x30(r84)
000075bc  lqd            r22, 0x20(r92)
000075c0  lqx            r7, r93, r27
000075c4  a              r23, r25, r26
000075c8  a              r5, r23, r24
000075cc  rotqbyi        r82, r22, 0xA
000075d0  rotqby         r21, r7, r9
000075d4  and            r82, r100, r82
000075d8  a              r19, r16, r21
000075dc  clgt           r18, r10, r82
000075e0  clgt           r8, r80, r82
000075e4  lqx            r90, r19, r5
000075e8  andc           r17, r18, r8
000075ec  brnz           r17, unk_7868
000075f0  il             r46, 0x3C
000075f4  hbrr           unk_765C, Et__StreamBuffer__CompressCacheBuffer
000075f8  il             r45, 0xC
000075fc  lnop
00007600  ai             r4, r84, 0x3C
00007604  lqx            r44, r84, r46
00007608  ai             r43, r84, 0xC
0000760c  lqx            r42, r84, r45
00007610  andi           r36, r15, 0x40
00007614  rotqby         r40, r44, r4
00007618  rotqby         r41, r42, r43
0000761c  lqd            r39, 0x10(r40)
00007620  and            r38, r41, r99
00007624  ceqi           r37, r38, 0
00007628  nop            r127
0000762c  rotqby         r28, r39, r40
00007630  selb           r81, r28, r13, r37
00007634  brz            r36, unk_7718
00007638  il             r76, 0x28
0000763c  lr             r3, r84
00007640  ai             r75, r84, 0x28
00007644  lqx            r74, r84, r76
00007648  rotqby         r73, r74, r75
0000764c  sf             r71, r80, r73
00007650  clgt           r68, r10, r73
00007654  lnop
00007658  selb           r94, r14, r71, r68
0000765c  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
00007660  il             r70, 4
00007664  lqd            r69, 0x20(r84)
00007668  mpyh           r63, r81, r94
0000766c  hbrr           unk_76BC, JobDmaLargeCmd
00007670  mpyh           r53, r94, r81
00007674  lqx            r65, r84, r70
00007678  mpyu           r62, r81, r94
0000767c  lqx            r67, r84, r89
00007680  ai             r66, r84, 4
00007684  lqr            r6, 0x1A590
00007688  il             r7, 0x20
0000768c  rotqby         r64, r69, r84
00007690  nop            r127
00007694  rotqby         r57, r65, r66
00007698  a              r61, r63, r53
0000769c  rotqby         r3, r67, r87
000076a0  mpyh           r59, r81, r64
000076a4  mpyh           r60, r64, r81
000076a8  mpyu           r58, r81, r64
000076ac  a              r5, r61, r62
000076b0  a              r80, r59, r60
000076b4  a              r56, r80, r58
000076b8  a              r4, r56, r57
000076bc  brsl           lr, JobDmaLargeCmd
000076c0  lqr            r55, 0x1A590
000076c4  shl            r54, r97, r55
000076c8  brsl           r3, unk_76CC
000076cc  ai             r3, r3, 8
000076d0  bid            r3
000076d4  wrch           ch22, r54
000076d8  wrch           ch23, r96
000076dc  rdch           r2, ch24
000076e0  brsl           r2, unk_76E4
000076e4  ai             r2, r2, 8
000076e8  bie            r2
000076ec  lqr            r51, 0x1A5B0
000076f0  il             r52, 0x2C
000076f4  lnop
000076f8  ai             r49, r84, 0x2C
000076fc  lqx            r48, r84, r52
00007700  lqx            r47, r84, r89
00007704  ai             r50, r51, 1
00007708  stqr           r50, 0x1A5B0
0000770c  rotqby         r14, r48, r49
00007710  nop            r127
00007714  rotqby         r16, r47, r87
00007718  il             r28, 0x24
0000771c  lr             r3, r16
00007720  ai             r34, r84, 0x24
00007724  lqd            r23, 0x20(r84)
00007728  il             r37, 4
0000772c  lqx            r33, r84, r28
00007730  il             r36, 0x100
00007734  lqd            r35, 0x30(r84)
00007738  mpyh           r30, r81, r14
0000773c  lqx            r7, r84, r37
00007740  mpyh           r31, r14, r81
00007744  mpyu           r26, r81, r14
00007748  ai             r9, r84, 4
0000774c  rotqby         r27, r33, r34
00007750  shufb          r32, r36, r35, r83
00007754  rotqby         r17, r7, r9
00007758  il             r7, 0x40
0000775c  sf             r29, r27, r82
00007760  a              r5, r30, r31
00007764  stqd           r32, 0x30(r84)
00007768  heqi           lr, r14, 0
0000776c  hbrr           unk_77B4, unk_7790
00007770  clz            r15, r14
00007774  clz            r19, r29
00007778  il             r8, 1
0000777c  fsmbi          r12, 0
00007780  sf             r15, r19, r15
00007784  lr             r24, r29
00007788  shl            r8, r8, r15
0000778c  shl            r19, r14, r15
00007790  or             r16, r12, r8
00007794  rotqmbii       r8, r8, -1
00007798  clgt           r13, r19, r24
0000779c  lnop
000077a0  sf             r15, r19, r24
000077a4  rotqmbii       r19, r19, -1
000077a8  selb           r12, r16, r12, r13
000077ac  lnop
000077b0  selb           r24, r15, r24, r13
000077b4  brnz           r8, loc_7790
000077b8  a              r25, r27, r29
000077bc  hbrr           unk_77EC, JobDmaLargeCmd
000077c0  a              r5, r5, r26
000077c4  sf             r22, r24, r25
000077c8  mpyh           r19, r81, r22
000077cc  shufb          r6, r22, r23, r83
000077d0  mpyh           r21, r22, r81
000077d4  mpyu           r8, r81, r22
000077d8  stqd           r6, 0x20(r84)
000077dc  lqr            r6, 0x1A580
000077e0  a              r18, r19, r21
000077e4  a              r20, r18, r8
000077e8  a              r4, r20, r17
000077ec  brsl           lr, JobDmaLargeCmd
000077f0  hbrr           unk_7834, Et__StreamBuffer__DecompressCacheBuffer
000077f4  lqr            r3, 0x1A580
000077f8  shl            r11, r97, r3
000077fc  brsl           r3, unk_7800
00007800  ai             r3, r3, 8
00007804  bid            r3
00007808  wrch           ch22, r11
0000780c  wrch           ch23, r96
00007810  rdch           r2, ch24
00007814  brsl           r2, unk_7818
00007818  ai             r2, r2, 8
0000781c  bie            r2
00007820  lqr            r12, 0x1A5A0
00007824  lr             r3, r84
00007828  ai             r83, r84, 0x2C
0000782c  ai             r2, r12, 1
00007830  stqr           r2, 0x1A5A0
00007834  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
00007838  il             r10, 0x2C
0000783c  lqx            r79, r84, r89
00007840  lqd            r78, 0x10(r84)
00007844  lqd            r77, 0x20(r84)
00007848  lqd            r81, 0x30(r84)
0000784c  lqx            r89, r84, r10
00007850  rotqby         r16, r79, r87
00007854  rotqby         r13, r78, r84
00007858  rotqby         r80, r77, r84
0000785c  rotqby         r15, r81, r84
00007860  nop            r127
00007864  rotqby         r14, r89, r83
00007868  ori            r15, r15, 0x80
0000786c  lqd            r51, 0x30(r84)
00007870  il             r49, 0x54
00007874  cwd            r89, 0(r84)
00007878  sf             r52, r80, r82
0000787c  ai             r44, r93, 0x54
00007880  mpyh           r47, r13, r52
00007884  mpyh           r48, r52, r13
00007888  mpyu           r4, r13, r52
0000788c  shufb          r50, r15, r51, r89
00007890  a              r9, r80, r14
00007894  stqd           r50, 0x30(r84)
00007898  nop            r127
0000789c  lqd            r45, 0x20(r92)
000078a0  a              r46, r47, r48
000078a4  lqx            r43, r93, r49
000078a8  a              r38, r46, r4
000078ac  rotqbyi        r87, r45, 0xC
000078b0  rotqby         r42, r43, r44
000078b4  and            r87, r100, r87
000078b8  a              r41, r16, r42
000078bc  clgt           r40, r9, r87
000078c0  clgt           r39, r80, r87
000078c4  lqx            r94, r41, r38
000078c8  andc           r82, r40, r39
000078cc  brnz           r82, unk_7B48
000078d0  il             r65, 0x3C
000078d4  hbrr           unk_7944, Et__StreamBuffer__CompressCacheBuffer
000078d8  il             r64, 0xC
000078dc  lnop
000078e0  ai             r53, r84, 0x3C
000078e4  lqx            r63, r84, r65
000078e8  ai             r62, r84, 0xC
000078ec  lqx            r61, r84, r64
000078f0  andi           r54, r15, 0x40
000078f4  rotqby         r58, r63, r53
000078f8  rotqby         r60, r61, r62
000078fc  lqd            r57, 0x10(r58)
00007900  and            r59, r60, r99
00007904  ceqi           r55, r59, 0
00007908  nop            r127
0000790c  rotqby         r56, r57, r58
00007910  selb           r83, r56, r13, r55
00007914  brz            r54, unk_7A00
00007918  il             r23, 0x28
0000791c  lr             r3, r84
00007920  ai             r6, r84, 0x28
00007924  lnop
00007928  il             r81, 0x1C
0000792c  lqx            r22, r84, r23
00007930  ai             r82, r84, 0x1C
00007934  rotqby         r21, r22, r6
00007938  sf             r18, r80, r21
0000793c  clgt           r8, r9, r21
00007940  selb           r80, r14, r18, r8
00007944  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
00007948  il             r17, 4
0000794c  lqd            r20, 0x20(r84)
00007950  mpyh           r79, r83, r80
00007954  hbrr           unk_79A4, JobDmaLargeCmd
00007958  mpyh           r10, r80, r83
0000795c  lqx            r11, r84, r17
00007960  mpyu           r80, r83, r80
00007964  lqx            r3, r84, r81
00007968  ai             r2, r84, 4
0000796c  lqr            r6, 0x1A590
00007970  il             r7, 0x20
00007974  rotqby         r12, r20, r84
00007978  nop            r127
0000797c  rotqby         r75, r11, r2
00007980  a              r78, r79, r10
00007984  rotqby         r3, r3, r82
00007988  mpyh           r77, r83, r12
0000798c  mpyh           r13, r12, r83
00007990  mpyu           r15, r83, r12
00007994  a              r5, r78, r80
00007998  a              r76, r77, r13
0000799c  a              r74, r76, r15
000079a0  a              r4, r74, r75
000079a4  brsl           lr, JobDmaLargeCmd
000079a8  lqr            r73, 0x1A590
000079ac  shl            r72, r97, r73
000079b0  brsl           r3, unk_79B4
000079b4  ai             r3, r3, 8
000079b8  bid            r3
000079bc  wrch           ch22, r72
000079c0  wrch           ch23, r96
000079c4  rdch           r2, ch24
000079c8  brsl           r2, unk_79CC
000079cc  ai             r2, r2, 8
000079d0  bie            r2
000079d4  lqr            r71, 0x1A5B0
000079d8  il             r68, 0x2C
000079dc  lnop
000079e0  ai             r67, r84, 0x2C
000079e4  lqx            r66, r84, r68
000079e8  lqx            r69, r84, r81
000079ec  ai             r70, r71, 1
000079f0  stqr           r70, 0x1A5B0
000079f4  rotqby         r14, r66, r67
000079f8  nop            r127
000079fc  rotqby         r16, r69, r82
00007a00  il             r54, 0x24
00007a04  lqd            r39, 0x20(r84)
00007a08  ai             r49, r84, 0x24
00007a0c  lqd            r50, 0x30(r84)
00007a10  il             r52, 4
00007a14  lqx            r4, r84, r54
00007a18  il             r51, 0x100
00007a1c  lr             r3, r16
00007a20  mpyh           r45, r83, r14
00007a24  lqx            r7, r84, r52
00007a28  mpyh           r46, r14, r83
00007a2c  mpyu           r42, r83, r14
00007a30  ai             r47, r84, 4
00007a34  shufb          r48, r51, r50, r89
00007a38  rotqby         r43, r4, r49
00007a3c  rotqby         r9, r7, r47
00007a40  il             r7, 0x40
00007a44  stqd           r48, 0x30(r84)
00007a48  sf             r44, r43, r87
00007a4c  a              r41, r45, r46
00007a50  heqi           lr, r14, 0
00007a54  hbrr           unk_7A9C, unk_7A78
00007a58  clz            r8, r14
00007a5c  clz            r17, r44
00007a60  il             r18, 1
00007a64  fsmbi          r12, 0
00007a68  sf             r8, r17, r8
00007a6c  lr             r40, r44
00007a70  shl            r18, r18, r8
00007a74  shl            r17, r14, r8
00007a78  or             r13, r12, r18
00007a7c  rotqmbii       r18, r18, -1
00007a80  clgt           r19, r17, r40
00007a84  lnop
00007a88  sf             r8, r17, r40
00007a8c  rotqmbii       r17, r17, -1
00007a90  selb           r12, r13, r12, r19
00007a94  lnop
00007a98  selb           r40, r8, r40, r19
00007a9c  brnz           r18, loc_7A78
00007aa0  a              r38, r43, r44
00007aa4  hbrr           unk_7AD4, JobDmaLargeCmd
00007aa8  a              r5, r41, r42
00007aac  sf             r28, r40, r38
00007ab0  mpyh           r35, r83, r28
00007ab4  shufb          r37, r28, r39, r89
00007ab8  mpyh           r36, r28, r83
00007abc  mpyu           r34, r83, r28
00007ac0  stqd           r37, 0x20(r84)
00007ac4  lqr            r6, 0x1A580
00007ac8  a              r33, r35, r36
00007acc  a              r32, r33, r34
00007ad0  a              r4, r32, r9
00007ad4  brsl           lr, JobDmaLargeCmd
00007ad8  hbrr           unk_7B1C, Et__StreamBuffer__DecompressCacheBuffer
00007adc  lqr            r31, 0x1A580
00007ae0  shl            r30, r97, r31
00007ae4  brsl           r3, unk_7AE8
00007ae8  ai             r3, r3, 8
00007aec  bid            r3
00007af0  wrch           ch22, r30
00007af4  wrch           ch23, r96
00007af8  rdch           r2, ch24
00007afc  brsl           r2, unk_7B00
00007b00  ai             r2, r2, 8
00007b04  bie            r2
00007b08  lqr            r29, 0x1A5A0
00007b0c  lr             r3, r84
00007b10  ai             r83, r84, 0x1C
00007b14  ai             r27, r29, 1
00007b18  stqr           r27, 0x1A5A0
00007b1c  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
00007b20  il             r26, 0x1C
00007b24  lqd            r5, 0x10(r84)
00007b28  lqd            r25, 0x20(r84)
00007b2c  lqd            r24, 0x30(r84)
00007b30  lqx            r89, r84, r26
00007b34  rotqby         r13, r5, r84
00007b38  rotqby         r80, r25, r84
00007b3c  rotqby         r15, r24, r84
00007b40  nop            r127
00007b44  rotqby         r16, r89, r83
00007b48  ori            r11, r15, 0x80
00007b4c  lqd            r12, 0x30(r84)
00007b50  il             r79, 0x54
00007b54  cwd            r2, 0(r84)
00007b58  sf             r3, r80, r87
00007b5c  cwd            r65, 0xC(sp)
00007b60  fm             r71, r104, r98
00007b64  mpyh           r77, r3, r13
00007b68  mpyh           r78, r13, r3
00007b6c  shufb          r10, r11, r12, r2
00007b70  fm             r64, r103, r98
00007b74  mpyu           r74, r3, r13
00007b78  ai             r76, r93, 0x54
00007b7c  lnop
00007b80  fs             r87, r94, r90
00007b84  stqd           r10, 0x30(r84)
00007b88  ai             r91, r91, 1
00007b8c  lqx            r75, r93, r79
00007b90  a              r73, r77, r78
00007b94  lqd            r72, 0(r88)
00007b98  a              r62, r102, r105
00007b9c  lqd            r68, 0x20(r88)
00007ba0  lqd            r70, 0x40(r88)
00007ba4  lqd            r53, 0x60(r88)
00007ba8  a              r69, r73, r74
00007bac  lnop
00007bb0  ceq            r98, r62, r91
00007bb4  rotqby         r81, r75, r76
00007bb8  shufb          r67, r71, r72, r65
00007bbc  shufb          r66, r71, r68, r65
00007bc0  shufb          r14, r71, r70, r65
00007bc4  a              r82, r16, r81
00007bc8  shufb          r61, r64, r53, r65
00007bcc  lqx            r63, r82, r69
00007bd0  stqd           r67, 0(r88)
00007bd4  stqd           r66, 0x20(r88)
00007bd8  stqd           r14, 0x40(r88)
00007bdc  stqd           r61, 0x60(r88)
00007be0  lqd            r59, 0x10(r92)
00007be4  fs             r56, r63, r90
00007be8  shufb          r57, r59, r59, r106
00007bec  rotqbyi        r58, r59, 4
00007bf0  fma            r94, r56, r57, r90
00007bf4  shufb          r55, r58, r58, r106
00007bf8  fma            r92, r87, r55, r94
00007bfc  stqd           r92, 0x90(r88)
00007c00  brnz           r98, unk_7C30
00007c04  ai             r95, r95, 5
00007c08  hbrr           unk_7C2C, loc_6CD0
00007c0c  lqd            r18, 0x20(r86)
00007c10  rotqby         r80, r18, r86
00007c14  clgt           r5, r80, r91
00007c18  brz            r5, loc_6CB4
00007c1c  il             r26, 0x2C
00007c20  ai             r25, r86, 0x2C
00007c24  lqx            r24, r86, r26
00007c28  rotqby         r13, r24, r25
00007c2c  br             loc_6CD0
00007c30  lr             r3, r85
00007c34  brsl           lr, Et__StreamBuffer__WriteBackCache_0
00007c38  il             r84, 0x200
00007c3c  lqd            lr, 0x200+arg_10(sp)
00007c40  a              sp, sp, r84
00007c44  lqd            r80, 0x200+var_210(sp)
00007c48  lqd            r81, 0x200+var_220(sp)
00007c4c  hbr            loc_7CC0, lr
00007c50  lqd            r82, 0x200+var_230(sp)
00007c54  lqd            r83, 0x200+var_240(sp)
00007c58  lqd            r84, 0x200+var_250(sp)
00007c5c  lqd            r85, 0x200+var_260(sp)
00007c60  lqd            r86, 0x200+var_270(sp)
00007c64  lqd            r87, 0x200+var_280(sp)
00007c68  lqd            r88, 0x200+var_290(sp)
00007c6c  lqd            r89, 0x200+var_2A0(sp)
00007c70  lqd            r90, 0x200+var_2B0(sp)
00007c74  lqd            r91, 0x200+var_2C0(sp)
00007c78  lqd            r92, 0x200+var_2D0(sp)
00007c7c  lqd            r93, 0x200+var_2E0(sp)
00007c80  lqd            r94, 0x200+var_2F0(sp)
00007c84  lqd            r95, 0x200+var_300(sp)
00007c88  lqd            r96, 0x200+var_310(sp)
00007c8c  lqd            r97, 0x200+var_320(sp)
00007c90  hbrp
00007c94  lqd            r98, 0x200+var_330(sp)
00007c98  lqd            r99, 0x200+var_340(sp)
00007c9c  lqd            r100, 0x200+var_350(sp)
00007ca0  lqd            r101, 0x200+var_360(sp)
00007ca4  lqd            r102, 0x200+var_370(sp)
00007ca8  lqd            r103, 0x200+var_380(sp)
00007cac  lqd            r104, 0x200+var_390(sp)
00007cb0  lqd            r105, 0x200+var_3A0(sp)
00007cb4  lqd            r106, 0x200+var_3B0(sp)
00007cb8  lqd            r107, 0x200+var_3C0(sp)
00007cbc  lqd            r126, 0x200+var_3D0(sp)
00007cc0  bi             lr
00007cc4  il             r12, 0x2C
00007cc8  ai             r2, r84, 0x2C
00007ccc  lqx            r10, r84, r12
00007cd0  rotqby         r14, r10, r2
00007cd4  br             loc_72E8
00007cd8  il             r52, 0x2C
00007cdc  ai             r51, r85, 0x2C
00007ce0  lqx            r50, r85, r52
00007ce4  rotqby         r13, r50, r51
00007ce8  br             loc_6FD0
00007cec  lnop

Etc::Fur::RibbonProcessStage::UpdateStiffnessConstraints
00007cf0  il             r25, -0x2B0
00007cf4  lqd            r23, 0(r3)
00007cf8  il             r24, 8
00007cfc  stqd           r82, var_30(sp)
00007d00  ai             r19, r3, 4
00007d04  stqd           r84, var_50(sp)
00007d08  ai             r11, r3, 8
00007d0c  stqd           r87, var_80(sp)
00007d10  il             r87, 4
00007d14  stqd           r88, var_90(sp)
00007d18  il             r88, 0x14
00007d1c  stqd           r98, var_130(sp)
00007d20  ai             r10, r3, 0x14
00007d24  stqd           lr, arg_10(sp)
00007d28  il             r16, 0x1C
00007d2c  stqd           r80, var_10(sp)
00007d30  stqd           r81, var_20(sp)
00007d34  hbrp
00007d38  stqd           r83, var_40(sp)
00007d3c  stqd           r85, var_60(sp)
00007d40  stqd           r86, var_70(sp)
00007d44  stqd           r89, var_A0(sp)
00007d48  stqd           r90, var_B0(sp)
00007d4c  stqd           r91, var_C0(sp)
00007d50  stqd           r92, var_D0(sp)
00007d54  stqd           r93, var_E0(sp)
00007d58  stqd           r94, var_F0(sp)
00007d5c  stqd           r95, var_100(sp)
00007d60  stqd           r96, var_110(sp)
00007d64  stqd           r97, var_120(sp)
00007d68  stqd           r99, var_140(sp)
00007d6c  stqd           r100, var_150(sp)
00007d70  stqd           r101, var_160(sp)
00007d74  stqd           r102, var_170(sp)
00007d78  hbrp
00007d7c  stqd           r103, var_180(sp)
00007d80  stqd           r104, var_190(sp)
00007d84  stqd           r105, var_1A0(sp)
00007d88  stqd           r106, var_1B0(sp)
00007d8c  stqd           r107, var_1C0(sp)
00007d90  stqd           r108, var_1D0(sp)
00007d94  stqd           r109, var_1E0(sp)
00007d98  stqd           r110, var_1F0(sp)
00007d9c  stqd           r111, var_200(sp)
00007da0  stqd           r112, var_210(sp)
00007da4  stqd           r113, var_220(sp)
00007da8  stqd           r114, var_230(sp)
00007dac  stqd           r115, var_240(sp)
00007db0  stqd           r116, var_250(sp)
00007db4  stqd           r117, var_260(sp)
00007db8  stqd           r118, var_270(sp)
00007dbc  hbrp
00007dc0  stqd           r126, var_280(sp)
00007dc4  stqd           sp, var_2B0(sp)
00007dc8  a              sp, sp, r25
00007dcc  lqx            r18, r3, r87
00007dd0  rotqby         r21, r23, r3
00007dd4  lqd            r20, arg_20(sp)
00007dd8  cwd            r22, arg_0(sp)
00007ddc  lqx            r15, r3, r24
00007de0  cwd            r13, arg_0+4(sp)
00007de4  rotqby         r12, r18, r19
00007de8  lqx            r7, r3, r88
00007dec  shufb          r9, r21, r20, r22
00007df0  cwd            r14, arg_0+8(sp)
00007df4  rotqby         r8, r15, r11
00007df8  lqd            r17, 0x20(r3)
00007dfc  shufb          r6, r12, r9, r13
00007e00  rotqby         r98, r7, r10
00007e04  lqx            r4, r3, r16
00007e08  hbrr           loc_7E34, Et__Mem__FrameAllocator__Allocate
00007e0c  shufb          r5, r8, r6, r14
00007e10  rotqby         r84, r17, r3
00007e14  ai             r3, r3, 0x1C
00007e18  stqd           r5, arg_20(sp)
00007e1c  lqd            r2, 0x10(r98)
00007e20  rotqby         r82, r4, r3
00007e24  brz            r2, loc_9398
00007e28  il             r4, 0x150
00007e2c  il             r5, 0x10
00007e30  ai             r3, sp, arg_20
00007e34  brsl           lr, Et__Mem__FrameAllocator__Allocate
00007e38  il             r4, 0x150
00007e3c  lr             r85, r3
00007e40  il             r5, 0x10
00007e44  lnop
00007e48  ai             r3, sp, arg_20
00007e4c  brsl           lr, Et__Mem__FrameAllocator__Allocate
00007e50  il             r4, 0x150
00007e54  lr             r86, r3
00007e58  il             r5, 0x10
00007e5c  lnop
00007e60  ai             r3, sp, arg_20
00007e64  brsl           lr, Et__Mem__FrameAllocator__Allocate
00007e68  nop            r127
00007e6c  hbrr           loc_7E94, JobDmaLargeCmd
00007e70  il             r5, 0x150
00007e74  lqd            r4, 0(r98)
00007e78  lr             r83, r3
00007e7c  lqr            r6, 0x1A580
00007e80  nop            r127
00007e84  lr             r3, r85
00007e88  il             r7, 0x40
00007e8c  lnop
00007e90  il             r89, 1
00007e94  brsl           lr, JobDmaLargeCmd
00007e98  hbrr           unk_7EF4, JobDmaLargeCmd
00007e9c  lqr            r40, 0x1A580
00007ea0  shl            r39, r89, r40
00007ea4  brsl           r3, sub_7EA8
00007ea8  ai             r3, r3, 8
00007eac  bid            r3
00007eb0  il             r81, 2
00007eb4  wrch           ch22, r39
00007eb8  wrch           ch23, r81
00007ebc  rdch           r2, ch24
00007ec0  brsl           r2, unk_7EC4
00007ec4  ai             r2, r2, 8
00007ec8  bie            r2
00007ecc  lqr            r38, 0x1A5A0
00007ed0  il             r5, 0x150
00007ed4  lqr            r6, 0x1A580
00007ed8  il             r7, 0x40
00007edc  lnop
00007ee0  lr             r3, r86
00007ee4  lqd            r36, 0(r98)
00007ee8  ai             r37, r38, 1
00007eec  stqr           r37, 0x1A5A0
00007ef0  rotqbyi        r4, r36, 0xC
00007ef4  brsl           lr, JobDmaLargeCmd
00007ef8  hbrr           unk_7F50, JobDmaLargeCmd
00007efc  lqr            r35, 0x1A580
00007f00  shl            r34, r89, r35
00007f04  brsl           r3, unk_7F08
00007f08  ai             r3, r3, 8
00007f0c  bid            r3
00007f10  wrch           ch22, r34
00007f14  wrch           ch23, r81
00007f18  rdch           r2, ch24
00007f1c  brsl           r2, unk_7F20
00007f20  ai             r2, r2, 8
00007f24  bie            r2
00007f28  nop            r127
00007f2c  lqr            r33, 0x1A5A0
00007f30  il             r5, 0x150
00007f34  lqr            r6, 0x1A580
00007f38  il             r7, 0x40
00007f3c  lnop
00007f40  lr             r3, r83
00007f44  lqd            r4, 0x10(r98)
00007f48  ai             r32, r33, 1
00007f4c  stqr           r32, 0x1A5A0
00007f50  brsl           lr, JobDmaLargeCmd
00007f54  hbrr           unk_7FAC, Et__Mem__FrameAllocator__GetFreeSizeBytes
00007f58  lqr            r31, 0x1A580
00007f5c  shl            r80, r89, r31
00007f60  brsl           r2, unk_7F64
00007f64  ai             r2, r2, 8
00007f68  bid            r2
00007f6c  wrch           ch22, r80
00007f70  wrch           ch23, r81
00007f74  rdch           r2, ch24
00007f78  brsl           r2, unk_7F7C
00007f7c  ai             r2, r2, 8
00007f80  bie            r2
00007f84  lqr            r30, 0x1A5A0
00007f88  ai             r28, r83, 4
00007f8c  lqx            r27, r83, r87
00007f90  ai             r29, r30, 1
00007f94  stqr           r29, 0x1A5A0
00007f98  rotqby         r26, r27, r28
00007f9c  brz            r26, loc_9398
00007fa0  ilhu           r102, 0xAAAB
00007fa4  lnop
00007fa8  ai             r3, sp, 0x20
00007fac  brsl           lr, Et__Mem__FrameAllocator__GetFreeSizeBytes
00007fb0  iohl           r102, 0xAAAA
00007fb4  lqd            r104, 0x10(r85)
00007fb8  ilhu           r100, 0xAAAA
00007fbc  lqd            r103, 0x10(r83)
00007fc0  mpyu           r99, r3, r102
00007fc4  lqd            r101, 0x10(r86)
00007fc8  mpyhhu         r97, r3, r102
00007fcc  iohl           r100, 0xAAAB
00007fd0  ilhu           r96, 0xCCCD
00007fd4  lnop
00007fd8  mpyu           r94, r3, r100
00007fdc  rotqby         r67, r104, r85
00007fe0  mpyhhu         r92, r3, r100
00007fe4  rotqby         r59, r103, r83
00007fe8  a              r74, r82, r84
00007fec  rotqby         r52, r101, r86
00007ff0  shli           r95, r99, 0x10
00007ff4  shli           r79, r97, 0x10
00007ff8  rotmi          r93, r99, -0x10
00007ffc  rotmi          r77, r97, -0x10
00008000  a              r78, r94, r95
00008004  cg             r76, r94, r95
00008008  cg             r72, r78, r79
0000800c  addx           r76, r92, r93
00008010  shli           r51, r67, 2
00008014  addx           r72, r76, r77
00008018  iohl           r96, 0xCCCC
0000801c  rotmi          r43, r72, -1
00008020  mpyu           r73, r82, r96
00008024  mpyu           r70, r74, r96
00008028  ilhu           r75, 0xCCCC
0000802c  lnop
00008030  heqi           lr, r59, 0
00008034  hbrr           unk_807C, unk_8058
00008038  clz            r18, r59
0000803c  clz            r6, r43
00008040  il             r12, 1
00008044  fsmbi          r7, 0
00008048  sf             r18, r6, r18
0000804c  lr             r47, r43
00008050  shl            r12, r12, r18
00008054  shl            r6, r59, r18
00008058  or             r19, r7, r12
0000805c  rotqmbii       r12, r12, -1
00008060  clgt           r15, r6, r47
00008064  lnop
00008068  sf             r18, r6, r47
0000806c  rotqmbii       r6, r6, -1
00008070  selb           r7, r19, r7, r15
00008074  lnop
00008078  selb           r47, r18, r47, r15
0000807c  brnz           r12, loc_8058
00008080  heqi           lr, r52, 0
00008084  hbrr           unk_80CC, unk_80A8
00008088  clz            r12, r52
0000808c  clz            r7, r43
00008090  il             r10, 1
00008094  fsmbi          r6, 0
00008098  sf             r12, r7, r12
0000809c  lr             r44, r43
000080a0  shl            r10, r10, r12
000080a4  shl            r7, r52, r12
000080a8  or             r13, r6, r10
000080ac  rotqmbii       r10, r10, -1
000080b0  clgt           r11, r7, r44
000080b4  lnop
000080b8  sf             r12, r7, r44
000080bc  rotqmbii       r7, r7, -1
000080c0  selb           r6, r13, r6, r11
000080c4  lnop
000080c8  selb           r44, r12, r44, r11
000080cc  brnz           r10, loc_80A8
000080d0  heqi           lr, r51, 0
000080d4  hbrr           unk_811C, unk_80F8
000080d8  clz            r17, r51
000080dc  clz            r14, r43
000080e0  il             r15, 1
000080e4  fsmbi          r7, 0
000080e8  sf             r17, r14, r17
000080ec  lr             r45, r43
000080f0  shl            r15, r15, r17
000080f4  shl            r14, r51, r17
000080f8  or             r18, r7, r15
000080fc  rotqmbii       r15, r15, -1
00008100  clgt           r16, r14, r45
00008104  lnop
00008108  sf             r17, r14, r45
0000810c  rotqmbii       r14, r14, -1
00008110  selb           r7, r18, r7, r16
00008114  lnop
00008118  selb           r45, r17, r45, r16
0000811c  brnz           r15, loc_80F8
00008120  iohl           r75, 0xCCCD
00008124  hbrr           unk_81AC, Et__Mem__FrameAllocator__Allocate
00008128  mpyhhu         r71, r82, r96
0000812c  mpyhhu         r64, r74, r96
00008130  mpyu           r68, r82, r75
00008134  mpyu           r60, r74, r75
00008138  mpyhhu         r65, r82, r75
0000813c  mpyhhu         r55, r74, r75
00008140  shli           r69, r73, 0x10
00008144  shli           r61, r70, 0x10
00008148  rotmi          r66, r73, -0x10
0000814c  shli           r63, r71, 0x10
00008150  rotmi          r56, r70, -0x10
00008154  shli           r54, r64, 0x10
00008158  rotmi          r58, r71, -0x10
0000815c  cg             r57, r68, r69
00008160  a              r62, r68, r69
00008164  rotmi          r49, r64, -0x10
00008168  cg             r48, r60, r61
0000816c  a              r53, r60, r61
00008170  addx           r57, r65, r66
00008174  cg             r50, r62, r63
00008178  addx           r48, r55, r56
0000817c  cg             r46, r53, r54
00008180  sf             r91, r47, r43
00008184  addx           r50, r57, r58
00008188  addx           r46, r48, r49
0000818c  lr             r4, r91
00008190  sf             r87, r45, r43
00008194  sf             r90, r44, r43
00008198  rotmi          r103, r50, -2
0000819c  rotmi          r84, r46, -2
000081a0  il             r5, 0x10
000081a4  lnop
000081a8  ai             r3, sp, 0x20
000081ac  brsl           lr, Et__Mem__FrameAllocator__Allocate
000081b0  lr             r5, r91
000081b4  lnop
000081b8  lr             r4, r3
000081bc  lr             r3, r83
000081c0  shli           r97, r103, 2
000081c4  brsl           lr, Et__StreamBuffer__SetCacheBuffer
000081c8  lr             r4, r90
000081cc  il             r5, 0x10
000081d0  ai             r3, sp, 0x20
000081d4  brsl           lr, Et__Mem__FrameAllocator__Allocate
000081d8  lr             r5, r90
000081dc  lnop
000081e0  lr             r4, r3
000081e4  lr             r3, r86
000081e8  brsl           lr, Et__StreamBuffer__SetCacheBuffer
000081ec  lr             r4, r87
000081f0  il             r5, 0x10
000081f4  lnop
000081f8  ai             r3, sp, 0x20
000081fc  brsl           lr, Et__Mem__FrameAllocator__Allocate
00008200  lr             r5, r87
00008204  lnop
00008208  lr             r4, r3
0000820c  lr             r3, r85
00008210  nop            r127
00008214  brsl           lr, Et__StreamBuffer__SetCacheBuffer
00008218  shli           r5, r84, 2
0000821c  lr             r4, r97
00008220  lr             r3, r85
00008224  brsl           lr, Et__StreamBuffer__SetCacheElementRange
00008228  ai             r42, r83, 0x14
0000822c  lqx            r41, r83, r88
00008230  hbrr           unk_8260, unk_8288
00008234  rotqby         r5, r41, r42
00008238  nop            r127
0000823c  brz            r5, unk_B87C
00008240  ilhu           r105, 0xDE7A
00008244  lqd            r106, 0x50(r83)
00008248  lr             r4, r83
0000824c  fsmbi          r9, 0
00008250  iohl           r105, 0x971B
00008254  lr             r6, r105
00008258  rotqby         r10, r106, r83
0000825c  ceq            r88, r10, r105
00008260  brz            r88, unk_8288
00008264  br             unk_B88C
00008268  nop            r127
0000826c  hbrr           unk_8294, loc_8268
00008270  nop            r127
00008274  lqd            r109, 0x60(r4)
00008278  rotqby         r108, r109, r4
0000827c  ai             r4, r4, 0x10
00008280  ceq            r107, r108, r6
00008284  brnz           r107, unk_82A0
00008288  ai             r9, r9, 1
0000828c  ceq            r110, r5, r9
00008290  nop            r127
00008294  brz            r110, loc_8268
00008298  il             r9, -1
0000829c  brz            r5, unk_8370
000082a0  nop            r127
000082a4  hbrr           unk_82C8, unk_82F0
000082a8  ilhu           r112, 0xDBE5
000082ac  lr             r4, r83
000082b0  nop            r127
000082b4  fsmbi          r6, 0
000082b8  iohl           r112, 0xF417
000082bc  nop            r127
000082c0  ceq            r111, r10, r112
000082c4  lr             r8, r112
000082c8  brz            r111, unk_82F0
000082cc  br             unk_B884
000082d0  nop            r127
000082d4  hbrr           unk_82FC, loc_82D0
000082d8  nop            r127
000082dc  lqd            r115, 0x60(r4)
000082e0  rotqby         r114, r115, r4
000082e4  ai             r4, r4, 0x10
000082e8  ceq            r113, r114, r8
000082ec  brnz           r113, unk_8310
000082f0  ai             r6, r6, 1
000082f4  ceq            r116, r5, r6
000082f8  nop            r127
000082fc  brz            r116, loc_82D0
00008300  il             r6, -1
00008304  brz            r5, unk_8370
00008308  lqd            r117, 0x50(r83)
0000830c  rotqby         r10, r117, r83
00008310  nop            r127
00008314  hbrr           unk_8338, unk_8360
00008318  ilhu           r2, 0x867A
0000831c  lr             r4, r83
00008320  nop            r127
00008324  fsmbi          r7, 0
00008328  iohl           r2, 0x4721
0000832c  nop            r127
00008330  ceq            r118, r10, r2
00008334  lr             r8, r2
00008338  brz            r118, unk_8360
0000833c  br             unk_B898
00008340  nop            r127
00008344  hbrr           unk_836C, loc_8340
00008348  nop            r127
0000834c  lqd            r14, 0x60(r4)
00008350  rotqby         r3, r14, r4
00008354  ai             r4, r4, 0x10
00008358  ceq            r82, r3, r8
0000835c  brnz           r82, unk_947C
00008360  ai             r7, r7, 1
00008364  ceq            r15, r5, r7
00008368  nop            r127
0000836c  brz            r15, loc_8340
00008370  shli           r8, r9, 4
00008374  hbrr           unk_839C, unk_9364
00008378  ceq            r4, r103, r84
0000837c  lr             r91, r103
00008380  sf             r110, r103, r84
00008384  il             r100, 0x2000
00008388  a              r93, r8, r83
0000838c  il             r96, 1
00008390  il             r95, 2
00008394  ila            r101, unk_FFFF
00008398  ila            r99, unk_10203
0000839c  brz            r4, unk_9364
000083a0  br             unk_9390
000083a4  il             r21, 0x2C
000083a8  ai             r20, r86, 0x2C
000083ac  lqx            r19, r86, r21
000083b0  rotqby         r14, r19, r20
000083b4  a              r84, r80, r14
000083b8  clgt           r9, r84, r91
000083bc  brnz           r9, unk_8630
000083c0  il             r39, 0x3C
000083c4  hbrr           unk_843C, Et__StreamBuffer__CompressCacheBuffer
000083c8  il             r38, 0xC
000083cc  lqd            r37, 0x30(r86)
000083d0  ai             r34, r86, 0x3C
000083d4  lqx            r33, r86, r39
000083d8  ai             r32, r86, 0xC
000083dc  lqx            r31, r86, r38
000083e0  lqd            r36, 0x10(r86)
000083e4  rotqby         r35, r37, r86
000083e8  rotqby         r30, r33, r34
000083ec  rotqby         r89, r31, r32
000083f0  rotqby         r26, r36, r86
000083f4  andi           r25, r35, 0x40
000083f8  lqd            r29, 0x10(r30)
000083fc  and            r81, r89, r100
00008400  ceqi           r27, r81, 0
00008404  rotqby         r28, r29, r30
00008408  selb           r81, r28, r26, r27
0000840c  brz            r25, unk_84F8
00008410  il             r68, 0x28
00008414  lr             r3, r86
00008418  ai             r67, r86, 0x28
0000841c  lnop
00008420  a              r64, r80, r14
00008424  lqx            r66, r86, r68
00008428  rotqby         r65, r66, r67
0000842c  sf             r62, r80, r65
00008430  clgt           r63, r64, r65
00008434  lnop
00008438  selb           r92, r14, r62, r63
0000843c  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
00008440  il             r60, 4
00008444  lqd            r59, 0x20(r86)
00008448  il             r61, 0x1C
0000844c  hbrr           unk_84A4, JobDmaLargeCmd
00008450  mpyh           r52, r81, r92
00008454  lqx            r55, r86, r60
00008458  mpyh           r53, r92, r81
0000845c  lqx            r57, r86, r61
00008460  mpyu           r51, r81, r92
00008464  lqr            r6, 0x1A590
00008468  ai             r56, r86, 4
0000846c  lnop
00008470  ai             r58, r86, 0x1C
00008474  rotqby         r54, r59, r86
00008478  il             r7, 0x20
0000847c  rotqby         r45, r55, r56
00008480  rotqby         r3, r57, r58
00008484  mpyh           r48, r81, r54
00008488  mpyh           r49, r54, r81
0000848c  mpyu           r47, r81, r54
00008490  a              r50, r52, r53
00008494  a              r5, r50, r51
00008498  a              r46, r48, r49
0000849c  a              r44, r46, r47
000084a0  a              r4, r44, r45
000084a4  brsl           lr, JobDmaLargeCmd
000084a8  lqr            r43, 0x1A590
000084ac  shl            r90, r96, r43
000084b0  brsl           r3, unk_84B4
000084b4  ai             r3, r3, 8
000084b8  bid            r3
000084bc  wrch           ch22, r90
000084c0  wrch           ch23, r95
000084c4  rdch           r2, ch24
000084c8  brsl           r2, unk_84CC
000084cc  ai             r2, r2, 8
000084d0  bie            r2
000084d4  lqr            r42, 0x1A5B0
000084d8  il             r87, 0x2C
000084dc  lnop
000084e0  ai             r5, r86, 0x2C
000084e4  lqx            r40, r86, r87
000084e8  ai             r41, r42, 1
000084ec  stqr           r41, 0x1A5B0
000084f0  nop            r127
000084f4  rotqby         r14, r40, r5
000084f8  il             r8, 0x24
000084fc  lqd            r4, 0x30(r86)
00008500  ai             r15, r86, 0x24
00008504  lqd            r106, 0x20(r86)
00008508  il             r3, 4
0000850c  lqx            r82, r86, r8
00008510  il             r2, 0x100
00008514  cwd            r107, 0(r86)
00008518  il             r104, 0x1C
0000851c  lqx            r10, r86, r3
00008520  mpyh           r113, r81, r14
00008524  mpyh           r114, r14, r81
00008528  mpyu           r109, r81, r14
0000852c  shufb          r118, r2, r4, r107
00008530  ai             r117, r86, 4
00008534  rotqby         r115, r82, r15
00008538  ai             r77, r86, 0x1C
0000853c  rotqby         r75, r10, r117
00008540  il             r7, 0x40
00008544  stqd           r118, 0x30(r86)
00008548  sf             r116, r115, r91
0000854c  a              r108, r113, r114
00008550  heqi           lr, r14, 0
00008554  hbrr           unk_859C, unk_8578
00008558  clz            r17, r14
0000855c  clz            r3, r116
00008560  il             r15, 1
00008564  fsmbi          r19, 0
00008568  sf             r17, r3, r17
0000856c  lr             r111, r116
00008570  shl            r15, r15, r17
00008574  shl            r3, r14, r17
00008578  or             r18, r19, r15
0000857c  rotqmbii       r15, r15, -1
00008580  clgt           r16, r3, r111
00008584  lnop
00008588  sf             r17, r3, r111
0000858c  rotqmbii       r3, r3, -1
00008590  selb           r19, r18, r19, r16
00008594  lnop
00008598  selb           r111, r17, r111, r16
0000859c  brnz           r15, loc_8578
000085a0  a              r112, r115, r116
000085a4  hbrr           unk_85DC, JobDmaLargeCmd
000085a8  a              r5, r108, r109
000085ac  sf             r105, r111, r112
000085b0  mpyh           r94, r81, r105
000085b4  shufb          r88, r105, r106, r107
000085b8  mpyh           r102, r105, r81
000085bc  mpyu           r79, r81, r105
000085c0  stqd           r88, 0x20(r86)
000085c4  lqx            r76, r86, r104
000085c8  lqr            r6, 0x1A580
000085cc  a              r78, r94, r102
000085d0  a              r74, r78, r79
000085d4  rotqby         r3, r76, r77
000085d8  a              r4, r74, r75
000085dc  brsl           lr, JobDmaLargeCmd
000085e0  hbrr           unk_8620, Et__StreamBuffer__DecompressCacheBuffer
000085e4  lqr            r73, 0x1A580
000085e8  shl            r72, r96, r73
000085ec  brsl           r3, unk_85F0
000085f0  ai             r3, r3, 8
000085f4  bid            r3
000085f8  wrch           ch22, r72
000085fc  wrch           ch23, r95
00008600  rdch           r2, ch24
00008604  brsl           r2, unk_8608
00008608  ai             r2, r2, 8
0000860c  bie            r2
00008610  lqr            r71, 0x1A5A0
00008614  lr             r3, r86
00008618  ai             r70, r71, 1
0000861c  stqr           r70, 0x1A5A0
00008620  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
00008624  lqd            r69, 0x20(r86)
00008628  nop            r127
0000862c  rotqby         r80, r69, r86
00008630  sf             r24, r80, r91
00008634  lqd            r89, 0x30(r86)
00008638  il             r32, 0x1C
0000863c  lqd            r30, 0x10(r86)
00008640  il             r31, 0x54
00008644  cwd            r29, 0(r86)
00008648  ai             r23, r86, 0x1C
0000864c  lqx            r22, r86, r32
00008650  ai             r20, r86, 0x54
00008654  lqx            r7, r86, r31
00008658  rotqby         r81, r89, r86
0000865c  rotqby         r25, r30, r86
00008660  rotqby         r18, r22, r23
00008664  ori            r28, r81, 0x80
00008668  mpyh           r84, r24, r25
0000866c  rotqby         r12, r7, r20
00008670  mpyh           r19, r25, r24
00008674  shufb          r21, r28, r89, r29
00008678  mpyu           r6, r24, r25
0000867c  stqd           r21, 0x30(r86)
00008680  lqd            r16, 0x20(r85)
00008684  a              r9, r84, r19
00008688  a              r17, r9, r6
0000868c  lnop
00008690  a              r13, r17, r18
00008694  rotqby         r80, r16, r85
00008698  a              r92, r13, r12
0000869c  clgt           r11, r80, r97
000086a0  brnz           r11, unk_9454
000086a4  il             r36, 0x2C
000086a8  ai             r26, r85, 0x2C
000086ac  lqx            r35, r85, r36
000086b0  rotqby         r14, r35, r26
000086b4  a              r34, r80, r14
000086b8  clgt           r33, r34, r97
000086bc  brnz           r33, unk_8940
000086c0  il             r53, 0x3C
000086c4  hbrr           unk_873C, Et__StreamBuffer__CompressCacheBuffer
000086c8  il             r52, 0xC
000086cc  lqd            r51, 0x30(r85)
000086d0  ai             r48, r85, 0x3C
000086d4  lqx            r47, r85, r53
000086d8  ai             r46, r85, 0xC
000086dc  lqx            r45, r85, r52
000086e0  lqd            r50, 0x10(r85)
000086e4  rotqby         r49, r51, r85
000086e8  rotqby         r90, r47, r48
000086ec  rotqby         r44, r45, r46
000086f0  rotqby         r41, r50, r85
000086f4  andi           r40, r49, 0x40
000086f8  lqd            r87, 0x10(r90)
000086fc  and            r43, r44, r100
00008700  ceqi           r5, r43, 0
00008704  rotqby         r42, r87, r90
00008708  selb           r81, r42, r41, r5
0000870c  brz            r40, unk_87F8
00008710  il             r107, 0x28
00008714  lr             r3, r85
00008718  ai             r106, r85, 0x28
0000871c  lnop
00008720  a              r104, r80, r14
00008724  lqx            r105, r85, r107
00008728  rotqby         r88, r105, r106
0000872c  sf             r79, r80, r88
00008730  clgt           r102, r104, r88
00008734  lnop
00008738  selb           r94, r14, r79, r102
0000873c  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
00008740  il             r77, 4
00008744  lqd            r76, 0x20(r85)
00008748  il             r78, 0x1C
0000874c  hbrr           unk_87A4, JobDmaLargeCmd
00008750  mpyh           r69, r81, r94
00008754  lqx            r72, r85, r77
00008758  mpyh           r70, r94, r81
0000875c  lqx            r74, r85, r78
00008760  mpyu           r68, r81, r94
00008764  lqr            r6, 0x1A590
00008768  ai             r73, r85, 4
0000876c  lnop
00008770  ai             r75, r85, 0x1C
00008774  rotqby         r71, r76, r85
00008778  il             r7, 0x20
0000877c  rotqby         r62, r72, r73
00008780  rotqby         r3, r74, r75
00008784  mpyh           r65, r81, r71
00008788  mpyh           r66, r71, r81
0000878c  mpyu           r64, r81, r71
00008790  a              r67, r69, r70
00008794  a              r5, r67, r68
00008798  a              r63, r65, r66
0000879c  a              r61, r63, r64
000087a0  a              r4, r61, r62
000087a4  brsl           lr, JobDmaLargeCmd
000087a8  lqr            r60, 0x1A590
000087ac  shl            r59, r96, r60
000087b0  brsl           r3, unk_87B4
000087b4  ai             r3, r3, 8
000087b8  bid            r3
000087bc  wrch           ch22, r59
000087c0  wrch           ch23, r95
000087c4  rdch           r2, ch24
000087c8  brsl           r2, unk_87CC
000087cc  ai             r2, r2, 8
000087d0  bie            r2
000087d4  lqr            r57, 0x1A5B0
000087d8  il             r58, 0x2C
000087dc  lnop
000087e0  ai             r55, r85, 0x2C
000087e4  lqx            r54, r85, r58
000087e8  ai             r56, r57, 1
000087ec  stqr           r56, 0x1A5B0
000087f0  nop            r127
000087f4  rotqby         r14, r54, r55
000087f8  il             r28, 0x24
000087fc  lqd            r23, 0x30(r85)
00008800  ai             r7, r85, 0x24
00008804  cwd            r12, 0(r85)
00008808  il             r27, 4
0000880c  lqx            r19, r85, r28
00008810  il             r24, 0x100
00008814  lqd            r11, 0x20(r85)
00008818  ai             r17, r85, 4
0000881c  lqx            r8, r85, r27
00008820  il             r4, 0x1C
00008824  lnop
00008828  mpyh           r20, r81, r14
0000882c  shufb          r18, r24, r23, r12
00008830  mpyh           r9, r14, r81
00008834  lnop
00008838  mpyu           r84, r81, r14
0000883c  rotqby         r21, r19, r7
00008840  ai             r117, r85, 0x1C
00008844  lnop
00008848  il             r7, 0x40
0000884c  stqd           r18, 0x30(r85)
00008850  rotqby         r115, r8, r17
00008854  sf             r22, r21, r97
00008858  heqi           lr, r14, 0
0000885c  hbrr           unk_88A4, unk_8880
00008860  clz            r17, r14
00008864  clz            r3, r22
00008868  il             r15, 1
0000886c  fsmbi          r19, 0
00008870  sf             r17, r3, r17
00008874  lr             r6, r22
00008878  shl            r15, r15, r17
0000887c  shl            r3, r14, r17
00008880  or             r18, r19, r15
00008884  rotqmbii       r15, r15, -1
00008888  clgt           r16, r3, r6
0000888c  lnop
00008890  sf             r17, r3, r6
00008894  rotqmbii       r3, r3, -1
00008898  selb           r19, r18, r19, r16
0000889c  lnop
000088a0  selb           r6, r17, r6, r16
000088a4  brnz           r15, loc_8880
000088a8  a              r13, r20, r9
000088ac  hbrr           unk_88EC, JobDmaLargeCmd
000088b0  a              r16, r21, r22
000088b4  a              r5, r13, r84
000088b8  sf             r3, r6, r16
000088bc  lnop
000088c0  mpyh           r15, r3, r81
000088c4  shufb          r2, r3, r11, r12
000088c8  mpyh           r82, r81, r3
000088cc  mpyu           r10, r81, r3
000088d0  stqd           r2, 0x20(r85)
000088d4  lqx            r116, r85, r4
000088d8  lqr            r6, 0x1A580
000088dc  a              r118, r82, r15
000088e0  a              r114, r118, r10
000088e4  rotqby         r3, r116, r117
000088e8  a              r4, r114, r115
000088ec  brsl           lr, JobDmaLargeCmd
000088f0  hbrr           unk_8930, Et__StreamBuffer__DecompressCacheBuffer
000088f4  lqr            r113, 0x1A580
000088f8  shl            r112, r96, r113
000088fc  brsl           r3, unk_8900
00008900  ai             r3, r3, 8
00008904  bid            r3
00008908  wrch           ch22, r112
0000890c  wrch           ch23, r95
00008910  rdch           r2, ch24
00008914  brsl           r2, unk_8918
00008918  ai             r2, r2, 8
0000891c  bie            r2
00008920  lqr            r111, 0x1A5A0
00008924  lr             r3, r85
00008928  ai             r109, r111, 1
0000892c  stqr           r109, 0x1A5A0
00008930  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
00008934  lqd            r108, 0x20(r85)
00008938  nop            r127
0000893c  rotqby         r80, r108, r85
00008940  il             r49, 0x1C
00008944  lqd            r47, 0x30(r85)
00008948  il             r48, 0x54
0000894c  lqd            r45, 0x10(r85)
00008950  sf             r42, r80, r97
00008954  cwd            r44, 0(r85)
00008958  ai             r5, r85, 0x1C
0000895c  lqx            r40, r85, r49
00008960  ai             r36, r85, 0x54
00008964  lqx            r26, r85, r48
00008968  rotqby         r46, r47, r85
0000896c  rotqby         r87, r45, r85
00008970  rotqby         r33, r40, r5
00008974  ori            r43, r46, 0xC0
00008978  mpyh           r37, r42, r87
0000897c  rotqby         r25, r26, r36
00008980  mpyh           r38, r87, r42
00008984  shufb          r39, r43, r47, r44
00008988  mpyu           r35, r42, r87
0000898c  stqd           r39, 0x30(r85)
00008990  lqd            r31, 0x20(r92)
00008994  lqd            r81, 0x20(r83)
00008998  a              r34, r37, r38
0000899c  a              r32, r34, r35
000089a0  a              r30, r32, r33
000089a4  rotqbyi        r89, r31, 8
000089a8  rotqby         r80, r81, r83
000089ac  and            r82, r101, r89
000089b0  a              r89, r30, r25
000089b4  clgt           r29, r80, r82
000089b8  brnz           r29, unk_9468
000089bc  il             r53, 0x2C
000089c0  ai             r52, r83, 0x2C
000089c4  lqx            r51, r83, r53
000089c8  rotqby         r16, r51, r52
000089cc  a              r50, r80, r16
000089d0  clgt           r41, r50, r82
000089d4  brnz           r41, unk_8C58
000089d8  il             r72, 0x3C
000089dc  hbrr           unk_8A54, Et__StreamBuffer__CompressCacheBuffer
000089e0  il             r71, 0xC
000089e4  lqd            r70, 0x30(r83)
000089e8  ai             r67, r83, 0x3C
000089ec  lqx            r66, r83, r72
000089f0  ai             r65, r83, 0xC
000089f4  lqx            r64, r83, r71
000089f8  lqd            r69, 0x10(r83)
000089fc  rotqby         r68, r70, r83
00008a00  rotqby         r61, r66, r67
00008a04  rotqby         r63, r64, r65
00008a08  rotqby         r57, r69, r83
00008a0c  andi           r56, r68, 0x40
00008a10  lqd            r60, 0x10(r61)
00008a14  and            r62, r63, r100
00008a18  ceqi           r58, r62, 0
00008a1c  rotqby         r59, r60, r61
00008a20  selb           r81, r59, r57, r58
00008a24  brz            r56, unk_8B08
00008a28  il             r3, 0x28
00008a2c  ai             r84, r83, 0x28
00008a30  a              r12, r80, r16
00008a34  lqx            r13, r83, r3
00008a38  lr             r3, r83
00008a3c  ai             r114, r83, 4
00008a40  ai             r116, r83, 0x1C
00008a44  rotqby         r2, r13, r84
00008a48  clgt           r4, r12, r2
00008a4c  sf             r11, r80, r2
00008a50  selb           r117, r16, r11, r4
00008a54  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
00008a58  il             r10, 4
00008a5c  lqd            r118, 0x20(r83)
00008a60  il             r15, 0x1C
00008a64  hbrr           unk_8AB4, JobDmaLargeCmd
00008a68  mpyh           r109, r81, r117
00008a6c  lqx            r113, r83, r10
00008a70  mpyh           r111, r117, r81
00008a74  lqx            r115, r83, r15
00008a78  mpyu           r108, r81, r117
00008a7c  lqr            r6, 0x1A590
00008a80  il             r7, 0x20
00008a84  rotqby         r112, r118, r83
00008a88  rotqby         r102, r113, r114
00008a8c  rotqby         r3, r115, r116
00008a90  mpyh           r105, r81, r112
00008a94  mpyh           r106, r112, r81
00008a98  mpyu           r88, r81, r112
00008a9c  a              r107, r109, r111
00008aa0  a              r5, r107, r108
00008aa4  a              r104, r105, r106
00008aa8  a              r79, r104, r88
00008aac  lnop
00008ab0  a              r4, r79, r102
00008ab4  brsl           lr, JobDmaLargeCmd
00008ab8  lqr            r78, 0x1A590
00008abc  shl            r77, r96, r78
00008ac0  brsl           r3, unk_8AC4
00008ac4  ai             r3, r3, 8
00008ac8  bid            r3
00008acc  wrch           ch22, r77
00008ad0  wrch           ch23, r95
00008ad4  rdch           r2, ch24
00008ad8  brsl           r2, unk_8ADC
00008adc  ai             r2, r2, 8
00008ae0  bie            r2
00008ae4  lqr            r94, 0x1A5B0
00008ae8  il             r76, 0x2C
00008aec  lnop
00008af0  ai             r74, r83, 0x2C
00008af4  lqx            r73, r83, r76
00008af8  ai             r75, r94, 1
00008afc  stqr           r75, 0x1A5B0
00008b00  nop            r127
00008b04  rotqby         r16, r73, r74
00008b08  il             r47, 0x24
00008b0c  lqd            r33, 0x20(r83)
00008b10  ai             r44, r83, 0x24
00008b14  lqd            r87, 0x30(r83)
00008b18  il             r45, 0x100
00008b1c  lqx            r43, r83, r47
00008b20  il             r46, 4
00008b24  cwd            r34, 0(r83)
00008b28  mpyh           r38, r81, r16
00008b2c  lqx            r42, r83, r46
00008b30  mpyh           r39, r16, r81
00008b34  lnop
00008b38  mpyu           r26, r81, r16
00008b3c  shufb          r7, r45, r87, r34
00008b40  ai             r90, r83, 4
00008b44  rotqby         r40, r43, r44
00008b48  ai             r27, r83, 0x1C
00008b4c  stqd           r7, 0x30(r83)
00008b50  sf             r5, r40, r82
00008b54  rotqby         r23, r42, r90
00008b58  a              r35, r38, r39
00008b5c  lnop
00008b60  heqi           lr, r16, 0
00008b64  hbrr           unk_8BAC, unk_8B88
00008b68  clz            r17, r16
00008b6c  clz            r19, r5
00008b70  il             r6, 1
00008b74  fsmbi          r14, 0
00008b78  sf             r17, r19, r17
00008b7c  lr             r36, r5
00008b80  shl            r6, r6, r17
00008b84  shl            r19, r16, r17
00008b88  or             r18, r14, r6
00008b8c  rotqmbii       r6, r6, -1
00008b90  clgt           r15, r19, r36
00008b94  lnop
00008b98  sf             r17, r19, r36
00008b9c  rotqmbii       r19, r19, -1
00008ba0  selb           r14, r18, r14, r15
00008ba4  lnop
00008ba8  selb           r36, r17, r36, r15
00008bac  brnz           r6, loc_8B88
00008bb0  a              r37, r40, r5
00008bb4  hbrr           unk_8BF8, JobDmaLargeCmd
00008bb8  il             r7, 0x40
00008bbc  a              r5, r35, r26
00008bc0  sf             r32, r36, r37
00008bc4  lnop
00008bc8  mpyh           r25, r81, r32
00008bcc  shufb          r31, r32, r33, r34
00008bd0  mpyh           r30, r32, r81
00008bd4  mpyu           r29, r81, r32
00008bd8  il             r81, 0x1C
00008bdc  stqd           r31, 0x20(r83)
00008be0  lqx            r24, r83, r81
00008be4  lqr            r6, 0x1A580
00008be8  a              r28, r25, r30
00008bec  a              r19, r28, r29
00008bf0  rotqby         r3, r24, r27
00008bf4  a              r4, r19, r23
00008bf8  brsl           lr, JobDmaLargeCmd
00008bfc  hbrr           unk_8C3C, Et__StreamBuffer__DecompressCacheBuffer
00008c00  lqr            r18, 0x1A580
00008c04  shl            r17, r96, r18
00008c08  brsl           r3, unk_8C0C
00008c0c  ai             r3, r3, 8
00008c10  bid            r3
00008c14  wrch           ch22, r17
00008c18  wrch           ch23, r95
00008c1c  rdch           r2, ch24
00008c20  brsl           r2, unk_8C24
00008c24  ai             r2, r2, 8
00008c28  bie            r2
00008c2c  lqr            r8, 0x1A5A0
00008c30  lr             r3, r83
00008c34  ai             r22, r8, 1
00008c38  stqr           r22, 0x1A5A0
00008c3c  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
00008c40  il             r21, 0x2C
00008c44  lqd            r9, 0x20(r83)
00008c48  ai             r20, r83, 0x2C
00008c4c  lqx            r6, r83, r21
00008c50  rotqby         r80, r9, r83
00008c54  rotqby         r16, r6, r20
00008c58  il             r88, 0x1C
00008c5c  lqd            r67, 0x30(r83)
00008c60  il             r61, 0x54
00008c64  cwd            r84, 0(r83)
00008c68  sf             r64, r80, r82
00008c6c  lqd            r66, 0x10(r83)
00008c70  ai             r87, r83, 0x1C
00008c74  lqx            r63, r83, r88
00008c78  ai             r54, r93, 0x54
00008c7c  a              r11, r80, r16
00008c80  rotqby         r14, r67, r83
00008c84  rotqby         r10, r66, r83
00008c88  rotqby         r33, r63, r87
00008c8c  ori            r14, r14, 0x80
00008c90  mpyh           r59, r10, r64
00008c94  shufb          r62, r14, r67, r84
00008c98  mpyh           r60, r64, r10
00008c9c  mpyu           r58, r10, r64
00008ca0  stqd           r62, 0x30(r83)
00008ca4  lqd            r55, 0x20(r92)
00008ca8  lqx            r53, r93, r61
00008cac  a              r56, r59, r60
00008cb0  a              r50, r56, r58
00008cb4  rotqbyi        r82, r55, 0xA
00008cb8  rotqby         r52, r53, r54
00008cbc  and            r82, r101, r82
00008cc0  a              r51, r33, r52
00008cc4  clgt           r41, r11, r82
00008cc8  clgt           r49, r80, r82
00008ccc  lqx            r90, r51, r50
00008cd0  andc           r48, r41, r49
00008cd4  brnz           r48, unk_8F50
00008cd8  il             r78, 0x3C
00008cdc  hbrr           unk_8D44, Et__StreamBuffer__CompressCacheBuffer
00008ce0  il             r77, 0xC
00008ce4  lnop
00008ce8  ai             r76, r83, 0x3C
00008cec  lqx            r94, r83, r78
00008cf0  ai             r75, r83, 0xC
00008cf4  lqx            r74, r83, r77
00008cf8  andi           r68, r14, 0x40
00008cfc  rotqby         r71, r94, r76
00008d00  rotqby         r73, r74, r75
00008d04  lqd            r70, 0x10(r71)
00008d08  and            r72, r73, r100
00008d0c  ceqi           r57, r72, 0
00008d10  nop            r127
00008d14  rotqby         r69, r70, r71
00008d18  selb           r81, r69, r10, r57
00008d1c  brz            r68, unk_8E00
00008d20  il             r18, 0x28
00008d24  lr             r3, r83
00008d28  ai             r17, r83, 0x28
00008d2c  lqx            r8, r83, r18
00008d30  rotqby         r22, r8, r17
00008d34  sf             r6, r80, r22
00008d38  clgt           r9, r11, r22
00008d3c  lnop
00008d40  selb           r80, r16, r6, r9
00008d44  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
00008d48  il             r20, 4
00008d4c  lqd            r3, 0x20(r83)
00008d50  mpyh           r15, r81, r80
00008d54  hbrr           unk_8DA4, JobDmaLargeCmd
00008d58  mpyh           r11, r80, r81
00008d5c  lqx            r12, r83, r20
00008d60  mpyu           r118, r81, r80
00008d64  lqx            r13, r83, r88
00008d68  ai             r2, r83, 4
00008d6c  lqr            r6, 0x1A590
00008d70  il             r7, 0x20
00008d74  rotqby         r4, r3, r83
00008d78  nop            r127
00008d7c  rotqby         r112, r12, r2
00008d80  a              r117, r15, r11
00008d84  rotqby         r3, r13, r87
00008d88  mpyh           r115, r81, r4
00008d8c  mpyh           r116, r4, r81
00008d90  mpyu           r114, r81, r4
00008d94  a              r5, r117, r118
00008d98  a              r113, r115, r116
00008d9c  a              r111, r113, r114
00008da0  a              r4, r111, r112
00008da4  brsl           lr, JobDmaLargeCmd
00008da8  lqr            r109, 0x1A590
00008dac  shl            r108, r96, r109
00008db0  brsl           r3, unk_8DB4
00008db4  ai             r3, r3, 8
00008db8  bid            r3
00008dbc  wrch           ch22, r108
00008dc0  wrch           ch23, r95
00008dc4  rdch           r2, ch24
00008dc8  brsl           r2, unk_8DCC
00008dcc  ai             r2, r2, 8
00008dd0  bie            r2
00008dd4  lqr            r106, 0x1A5B0
00008dd8  il             r107, 0x2C
00008ddc  lnop
00008de0  ai             r104, r83, 0x2C
00008de4  lqx            r102, r83, r107
00008de8  lqx            r79, r83, r88
00008dec  ai             r105, r106, 1
00008df0  stqr           r105, 0x1A5B0
00008df4  rotqby         r16, r102, r104
00008df8  nop            r127
00008dfc  rotqby         r33, r79, r87
00008e00  il             r54, 0x24
00008e04  lqd            r39, 0x20(r83)
00008e08  ai             r50, r83, 0x24
00008e0c  lqd            r51, 0x30(r83)
00008e10  il             r53, 4
00008e14  lqx            r41, r83, r54
00008e18  il             r52, 0x100
00008e1c  lr             r3, r33
00008e20  mpyh           r46, r81, r16
00008e24  lqx            r7, r83, r53
00008e28  mpyh           r47, r16, r81
00008e2c  mpyu           r43, r81, r16
00008e30  ai             r48, r83, 4
00008e34  shufb          r49, r52, r51, r84
00008e38  rotqby         r44, r41, r50
00008e3c  rotqby         r32, r7, r48
00008e40  il             r7, 0x40
00008e44  stqd           r49, 0x30(r83)
00008e48  sf             r45, r44, r82
00008e4c  a              r5, r46, r47
00008e50  heqi           lr, r16, 0
00008e54  hbrr           unk_8E9C, unk_8E78
00008e58  clz            r14, r16
00008e5c  clz            r19, r45
00008e60  il             r8, 1
00008e64  fsmbi          r12, 0
00008e68  sf             r14, r19, r14
00008e6c  lr             r40, r45
00008e70  shl            r8, r8, r14
00008e74  shl            r19, r16, r14
00008e78  or             r15, r12, r8
00008e7c  rotqmbii       r8, r8, -1
00008e80  clgt           r13, r19, r40
00008e84  lnop
00008e88  sf             r14, r19, r40
00008e8c  rotqmbii       r19, r19, -1
00008e90  selb           r12, r15, r12, r13
00008e94  lnop
00008e98  selb           r40, r14, r40, r13
00008e9c  brnz           r8, loc_8E78
00008ea0  a              r42, r44, r45
00008ea4  hbrr           unk_8ED4, JobDmaLargeCmd
00008ea8  a              r5, r5, r43
00008eac  sf             r38, r40, r42
00008eb0  mpyh           r26, r81, r38
00008eb4  shufb          r37, r38, r39, r84
00008eb8  mpyh           r36, r38, r81
00008ebc  mpyu           r35, r81, r38
00008ec0  stqd           r37, 0x20(r83)
00008ec4  lqr            r6, 0x1A580
00008ec8  a              r34, r26, r36
00008ecc  a              r31, r34, r35
00008ed0  a              r4, r31, r32
00008ed4  brsl           lr, JobDmaLargeCmd
00008ed8  hbrr           unk_8F1C, Et__StreamBuffer__DecompressCacheBuffer
00008edc  lqr            r81, 0x1A580
00008ee0  shl            r30, r96, r81
00008ee4  brsl           r3, unk_8EE8
00008ee8  ai             r3, r3, 8
00008eec  bid            r3
00008ef0  wrch           ch22, r30
00008ef4  wrch           ch23, r95
00008ef8  rdch           r2, ch24
00008efc  brsl           r2, unk_8F00
00008f00  ai             r2, r2, 8
00008f04  bie            r2
00008f08  lqr            r25, 0x1A5A0
00008f0c  lr             r3, r83
00008f10  ai             r84, r83, 0x2C
00008f14  ai             r29, r25, 1
00008f18  stqr           r29, 0x1A5A0
00008f1c  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
00008f20  il             r28, 0x2C
00008f24  lqx            r27, r83, r88
00008f28  lqd            r24, 0x10(r83)
00008f2c  lqd            r23, 0x20(r83)
00008f30  lqd            r19, 0x30(r83)
00008f34  lqx            r88, r83, r28
00008f38  rotqby         r33, r27, r87
00008f3c  rotqby         r10, r24, r83
00008f40  rotqby         r80, r23, r83
00008f44  rotqby         r14, r19, r83
00008f48  nop            r127
00008f4c  rotqby         r16, r88, r84
00008f50  ori            r14, r14, 0x80
00008f54  lqd            r69, 0x30(r83)
00008f58  il             r68, 0x54
00008f5c  cwd            r88, 0(r83)
00008f60  sf             r70, r80, r82
00008f64  ai             r62, r93, 0x54
00008f68  mpyh           r66, r10, r70
00008f6c  mpyh           r67, r70, r10
00008f70  mpyu           r65, r10, r70
00008f74  shufb          r57, r14, r69, r88
00008f78  a              r9, r80, r16
00008f7c  stqd           r57, 0x30(r83)
00008f80  nop            r127
00008f84  lqd            r63, 0x20(r92)
00008f88  a              r64, r66, r67
00008f8c  lqx            r61, r93, r68
00008f90  a              r58, r64, r65
00008f94  rotqbyi        r87, r63, 0xC
00008f98  rotqby         r60, r61, r62
00008f9c  and            r87, r101, r87
00008fa0  a              r59, r33, r60
00008fa4  clgt           r56, r9, r87
00008fa8  clgt           r55, r80, r87
00008fac  lqx            r94, r59, r58
00008fb0  andc           r82, r56, r55
00008fb4  brnz           r82, unk_9230
00008fb8  il             r106, 0x3C
00008fbc  hbrr           unk_902C, Et__StreamBuffer__CompressCacheBuffer
00008fc0  il             r105, 0xC
00008fc4  lnop
00008fc8  ai             r104, r83, 0x3C
00008fcc  lqx            r102, r83, r106
00008fd0  ai             r79, r83, 0xC
00008fd4  lqx            r78, r83, r105
00008fd8  andi           r71, r14, 0x40
00008fdc  rotqby         r75, r102, r104
00008fe0  rotqby         r77, r78, r79
00008fe4  lqd            r74, 0x10(r75)
00008fe8  and            r76, r77, r100
00008fec  ceqi           r72, r76, 0
00008ff0  nop            r127
00008ff4  rotqby         r73, r74, r75
00008ff8  selb           r84, r73, r10, r72
00008ffc  brz            r71, unk_90E8
00009000  il             r28, 0x28
00009004  lr             r3, r83
00009008  ai             r27, r83, 0x28
0000900c  lnop
00009010  il             r115, 0x1C
00009014  lqx            r24, r83, r28
00009018  ai             r111, r83, 0x1C
0000901c  rotqby         r10, r24, r27
00009020  sf             r6, r80, r10
00009024  clgt           r19, r9, r10
00009028  selb           r80, r16, r6, r19
0000902c  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
00009030  il             r14, 4
00009034  lqd            r18, 0x20(r83)
00009038  mpyh           r21, r84, r80
0000903c  hbrr           unk_908C, JobDmaLargeCmd
00009040  mpyh           r22, r80, r84
00009044  lqx            r9, r83, r14
00009048  mpyu           r20, r84, r80
0000904c  lqx            r3, r83, r115
00009050  ai             r17, r83, 4
00009054  lqr            r6, 0x1A590
00009058  il             r7, 0x20
0000905c  rotqby         r8, r18, r83
00009060  nop            r127
00009064  rotqby         r15, r9, r17
00009068  a              r13, r21, r22
0000906c  rotqby         r3, r3, r111
00009070  mpyh           r4, r84, r8
00009074  mpyh           r2, r8, r84
00009078  mpyu           r12, r84, r8
0000907c  a              r5, r13, r20
00009080  a              r11, r4, r2
00009084  a              r118, r11, r12
00009088  a              r4, r118, r15
0000908c  brsl           lr, JobDmaLargeCmd
00009090  lqr            r117, 0x1A590
00009094  shl            r116, r96, r117
00009098  brsl           r3, unk_909C
0000909c  ai             r3, r3, 8
000090a0  bid            r3
000090a4  wrch           ch22, r116
000090a8  wrch           ch23, r95
000090ac  rdch           r2, ch24
000090b0  brsl           r2, unk_90B4
000090b4  ai             r2, r2, 8
000090b8  bie            r2
000090bc  lqr            r113, 0x1A5B0
000090c0  il             r114, 0x2C
000090c4  lnop
000090c8  ai             r108, r83, 0x2C
000090cc  lqx            r107, r83, r114
000090d0  lqx            r109, r83, r115
000090d4  ai             r112, r113, 1
000090d8  stqr           r112, 0x1A5B0
000090dc  rotqby         r16, r107, r108
000090e0  nop            r127
000090e4  rotqby         r33, r109, r111
000090e8  il             r58, 0x24
000090ec  lqd            r44, 0x20(r83)
000090f0  ai             r54, r83, 0x24
000090f4  lqd            r82, 0x30(r83)
000090f8  il             r56, 4
000090fc  lqx            r53, r83, r58
00009100  il             r55, 0x100
00009104  lr             r3, r33
00009108  mpyh           r41, r84, r16
0000910c  lqx            r7, r83, r56
00009110  mpyh           r50, r16, r84
00009114  mpyu           r47, r84, r16
00009118  ai             r51, r83, 4
0000911c  shufb          r52, r55, r82, r88
00009120  rotqby         r48, r53, r54
00009124  rotqby         r36, r7, r51
00009128  il             r7, 0x40
0000912c  stqd           r52, 0x30(r83)
00009130  sf             r49, r48, r87
00009134  a              r5, r41, r50
00009138  heqi           lr, r16, 0
0000913c  hbrr           unk_9184, unk_9160
00009140  clz            r8, r16
00009144  clz            r17, r49
00009148  il             r18, 1
0000914c  fsmbi          r12, 0
00009150  sf             r8, r17, r8
00009154  lr             r45, r49
00009158  shl            r18, r18, r8
0000915c  shl            r17, r16, r8
00009160  or             r13, r12, r18
00009164  rotqmbii       r18, r18, -1
00009168  clgt           r19, r17, r45
0000916c  lnop
00009170  sf             r8, r17, r45
00009174  rotqmbii       r17, r17, -1
00009178  selb           r12, r13, r12, r19
0000917c  lnop
00009180  selb           r45, r8, r45, r19
00009184  brnz           r18, loc_9160
00009188  a              r46, r48, r49
0000918c  hbrr           unk_91BC, JobDmaLargeCmd
00009190  a              r5, r5, r47
00009194  sf             r43, r45, r46
00009198  mpyh           r39, r84, r43
0000919c  shufb          r42, r43, r44, r88
000091a0  mpyh           r40, r43, r84
000091a4  mpyu           r38, r84, r43
000091a8  stqd           r42, 0x20(r83)
000091ac  lqr            r6, 0x1A580
000091b0  a              r37, r39, r40
000091b4  a              r26, r37, r38
000091b8  a              r4, r26, r36
000091bc  brsl           lr, JobDmaLargeCmd
000091c0  hbrr           unk_9208, Et__StreamBuffer__DecompressCacheBuffer
000091c4  lqr            r35, 0x1A580
000091c8  shl            r34, r96, r35
000091cc  brsl           r3, unk_91D0
000091d0  ai             r3, r3, 8
000091d4  bid            r3
000091d8  wrch           ch22, r34
000091dc  wrch           ch23, r95
000091e0  rdch           r2, ch24
000091e4  brsl           r2, unk_91E8
000091e8  ai             r2, r2, 8
000091ec  bie            r2
000091f0  lqr            r32, 0x1A5A0
000091f4  il             r81, 0x1C
000091f8  lr             r3, r83
000091fc  ai             r84, r83, 0x1C
00009200  ai             r31, r32, 1
00009204  stqr           r31, 0x1A5A0
00009208  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
0000920c  lqd            r30, 0x10(r83)
00009210  lqd            r25, 0x20(r83)
00009214  lqd            r29, 0x30(r83)
00009218  lqx            r88, r83, r81
0000921c  rotqby         r10, r30, r83
00009220  rotqby         r80, r25, r83
00009224  rotqby         r14, r29, r83
00009228  nop            r127
0000922c  rotqby         r33, r88, r84
00009230  ori            r84, r14, 0x80
00009234  lqd            r88, 0x30(r83)
00009238  il             r27, 0x54
0000923c  cwd            r29, 0(r83)
00009240  sf             r25, r80, r87
00009244  cwd            r66, 0(sp)
00009248  ai             r21, r93, 0x54
0000924c  cwd            r57, 0xC(sp)
00009250  mpyh           r23, r25, r10
00009254  mpyh           r24, r10, r25
00009258  mpyu           r17, r25, r10
0000925c  shufb          r28, r84, r88, r29
00009260  ilhu           r70, 0x3F28
00009264  ilhu           r71, 0x3EA8
00009268  fs             r72, r94, r90
0000926c  lnop
00009270  iohl           r70, 0xF5C2
00009274  stqd           r28, 0x30(r83)
00009278  iohl           r71, 0xF5C2
0000927c  lqd            r6, 0x60(r98)
00009280  a              r13, r23, r24
00009284  lqd            r18, 0x20(r92)
00009288  ai             r59, r89, 0x60
0000928c  lqd            r9, 0x30(r98)
00009290  a              r115, r13, r17
00009294  lqx            r20, r93, r27
00009298  il             r94, 0xC
0000929c  lqd            r111, 0x10(r92)
000092a0  ai             r91, r91, 1
000092a4  lqd            r77, 0x10(r89)
000092a8  a              r76, r103, r110
000092ac  rotqbyi        r15, r6, 8
000092b0  nop            r127
000092b4  rotqbyi        r19, r6, 0xC
000092b8  ceq            r92, r76, r91
000092bc  rotqbyi        r3, r6, 4
000092c0  rotqbyi        r2, r18, 4
000092c4  rotqbyi        r8, r9, 8
000092c8  fs             r118, r19, r15
000092cc  rotqbyi        r12, r9, 0xC
000092d0  fs             r112, r3, r6
000092d4  rotqby         r11, r20, r21
000092d8  shufb          r117, r111, r111, r99
000092dc  fm             r105, r2, r8
000092e0  fm             r109, r2, r12
000092e4  rotqbyi        r107, r111, 4
000092e8  a              r116, r33, r11
000092ec  lqd            r64, 0x30(r89)
000092f0  fma            r108, r18, r118, r15
000092f4  shufb          r102, r117, r117, r99
000092f8  fma            r104, r112, r18, r6
000092fc  lqx            r16, r116, r115
00009300  shufb          r106, r107, r107, r99
00009304  lqd            r67, 0x40(r89)
00009308  cwd            r61, 0xC(r59)
0000930c  fm             r60, r108, r109
00009310  fm             r78, r104, r105
00009314  shufb          r74, r106, r106, r99
00009318  fs             r79, r16, r90
0000931c  fs             r69, r78, r60
00009320  fma            r73, r79, r102, r90
00009324  shufb          r75, r78, r77, r66
00009328  stqd           r75, 0x10(r89)
0000932c  fma            r68, r69, r71, r60
00009330  fma            r65, r69, r70, r60
00009334  fma            r62, r72, r74, r73
00009338  shufb          r63, r68, r67, r57
0000933c  shufb          r87, r65, r64, r66
00009340  stqd           r62, 0x50(r89)
00009344  stqd           r63, 0x40(r89)
00009348  stqd           r87, 0x30(r89)
0000934c  stqd           r62, 0x10(r59)
00009350  lqx            r90, r59, r94
00009354  shufb          r89, r60, r90, r61
00009358  stqx           r89, r59, r94
0000935c  brnz           r92, unk_9390
00009360  ai             r97, r97, 4
00009364  hbrr           unk_938C, loc_83C0
00009368  lqd            r7, 0x20(r86)
0000936c  rotqby         r80, r7, r86
00009370  clgt           r6, r80, r91
00009374  brz            r6, loc_83A4
00009378  il             r24, 0x2C
0000937c  ai             r23, r86, 0x2C
00009380  lqx            r22, r86, r24
00009384  rotqby         r14, r22, r23
00009388  nop            r127
0000938c  br             loc_83C0
00009390  lr             r3, r85
00009394  brsl           lr, Et__StreamBuffer__WriteBackCache_0
00009398  il             r83, 0x2B0
0000939c  lqd            lr, arg_2C0(sp)
000093a0  a              sp, sp, r83
000093a4  lqd            r80, var_10(sp)
000093a8  lqd            r81, var_20(sp)
000093ac  hbr            loc_9450, lr
000093b0  lqd            r82, var_30(sp)
000093b4  lqd            r83, var_40(sp)
000093b8  lqd            r84, var_50(sp)
000093bc  lqd            r85, var_60(sp)
000093c0  lqd            r86, var_70(sp)
000093c4  lqd            r87, var_80(sp)
000093c8  lqd            r88, var_90(sp)
000093cc  lqd            r89, var_A0(sp)
000093d0  lqd            r90, var_B0(sp)
000093d4  lqd            r91, var_C0(sp)
000093d8  lqd            r92, var_D0(sp)
000093dc  lqd            r93, var_E0(sp)
000093e0  lqd            r94, var_F0(sp)
000093e4  lqd            r95, var_100(sp)
000093e8  lqd            r96, var_110(sp)
000093ec  lqd            r97, var_120(sp)
000093f0  hbrp
000093f4  lqd            r98, var_130(sp)
000093f8  lqd            r99, var_140(sp)
000093fc  lqd            r100, var_150(sp)
00009400  lqd            r101, var_160(sp)
00009404  lqd            r102, var_170(sp)
00009408  lqd            r103, var_180(sp)
0000940c  lqd            r104, var_190(sp)
00009410  lqd            r105, var_1A0(sp)
00009414  lqd            r106, var_1B0(sp)
00009418  lqd            r107, var_1C0(sp)
0000941c  lqd            r108, var_1D0(sp)
00009420  lqd            r109, var_1E0(sp)
00009424  lqd            r110, var_1F0(sp)
00009428  lqd            r111, var_200(sp)
0000942c  lqd            r112, var_210(sp)
00009430  lqd            r113, var_220(sp)
00009434  hbrp
00009438  lqd            r114, var_230(sp)
0000943c  lqd            r115, var_240(sp)
00009440  lqd            r116, var_250(sp)
00009444  lqd            r117, var_260(sp)
00009448  lqd            r118, var_270(sp)
0000944c  lqd            r126, var_280(sp)
00009450  bi             lr
00009454  il             r39, 0x2C
00009458  ai             r38, r85, 0x2C
0000945c  lqx            r37, r85, r39
00009460  rotqby         r14, r37, r38
00009464  br             loc_86C0
00009468  il             r55, 0x2C
0000946c  ai             r54, r83, 0x2C
00009470  lqx            r14, r83, r55
00009474  rotqby         r16, r14, r54
00009478  br             loc_89D8
0000947c  ceqi           r11, r7, -1
00009480  sfi            r3, r11, 0
00009484  ceqi           r18, r6, -1
00009488  sfi            r17, r18, 0
0000948c  or             r16, r17, r3
00009490  ceqbi          r13, r16, 0
00009494  xsbh           r12, r13
00009498  brhz           r12, loc_8370
0000949c  ceq            r91, r103, r84
000094a0  nop            r127
000094a4  brnz           r91, loc_9390
000094a8  shli           r93, r9, 4
000094ac  hbrr           unk_94FC, unk_B82C
000094b0  ilhu           r106, 0xB33F
000094b4  cwd            r116, 0(sp)
000094b8  ilhu           r114, 0x7F
000094bc  cwd            r117, 4(sp)
000094c0  shli           r111, r6, 4
000094c4  cwd            r118, 8(sp)
000094c8  shli           r112, r7, 4
000094cc  lr             r94, r103
000094d0  iohl           r106, 0xC4F3
000094d4  sf             r110, r103, r84
000094d8  a              r104, r93, r83
000094dc  iohl           r114, 0xFFFF
000094e0  il             r101, 0x2000
000094e4  il             r92, 1
000094e8  il             r91, 2
000094ec  ila            r99, unk_FFFF
000094f0  ila            r96, unk_10203
000094f4  ilhu           r115, 0x3F80
000094f8  ilhu           r109, 0x3F80
000094fc  br             unk_B82C
00009500  il             r31, 0x2C
00009504  ai             r81, r86, 0x2C
00009508  lqx            r30, r86, r31
0000950c  rotqby         r14, r30, r81
00009510  a              r10, r80, r14
00009514  clgt           r33, r10, r94
00009518  nop            r127
0000951c  brnz           r33, unk_97A0
00009520  il             r50, 0x3C
00009524  hbrr           unk_959C, Et__StreamBuffer__CompressCacheBuffer
00009528  il             r41, 0xC
0000952c  lqd            r49, 0x30(r86)
00009530  ai             r5, r86, 0x3C
00009534  lqx            r46, r86, r50
00009538  ai             r45, r86, 0xC
0000953c  lqx            r44, r86, r41
00009540  lqd            r48, 0x10(r86)
00009544  rotqby         r47, r49, r86
00009548  rotqby         r40, r46, r5
0000954c  rotqby         r43, r44, r45
00009550  rotqby         r36, r48, r86
00009554  andi           r26, r47, 0x40
00009558  lqd            r39, 0x10(r40)
0000955c  and            r42, r43, r101
00009560  ceqi           r37, r42, 0
00009564  rotqby         r38, r39, r40
00009568  selb           r81, r38, r36, r37
0000956c  brz            r26, unk_9658
00009570  il             r77, 0x28
00009574  lr             r3, r86
00009578  ai             r76, r86, 0x28
0000957c  lnop
00009580  a              r73, r80, r14
00009584  lqx            r75, r86, r77
00009588  rotqby         r74, r75, r76
0000958c  sf             r71, r80, r74
00009590  clgt           r72, r73, r74
00009594  lnop
00009598  selb           r102, r14, r71, r72
0000959c  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
000095a0  il             r69, 4
000095a4  lqd            r57, 0x20(r86)
000095a8  il             r70, 0x1C
000095ac  hbrr           unk_9604, JobDmaLargeCmd
000095b0  mpyh           r63, r102, r81
000095b4  lqx            r65, r86, r69
000095b8  mpyh           r87, r81, r102
000095bc  lqx            r67, r86, r70
000095c0  mpyu           r62, r81, r102
000095c4  lqr            r6, 0x1A590
000095c8  ai             r66, r86, 4
000095cc  lnop
000095d0  ai             r68, r86, 0x1C
000095d4  rotqby         r64, r57, r86
000095d8  il             r7, 0x20
000095dc  rotqby         r58, r65, r66
000095e0  rotqby         r3, r67, r68
000095e4  mpyh           r90, r81, r64
000095e8  mpyh           r60, r64, r81
000095ec  mpyu           r89, r81, r64
000095f0  a              r61, r87, r63
000095f4  a              r5, r61, r62
000095f8  a              r59, r90, r60
000095fc  a              r56, r59, r89
00009600  a              r4, r56, r58
00009604  brsl           lr, JobDmaLargeCmd
00009608  lqr            r55, 0x1A590
0000960c  shl            r82, r92, r55
00009610  brsl           r3, unk_9614
00009614  ai             r3, r3, 8
00009618  bid            r3
0000961c  wrch           ch22, r82
00009620  wrch           ch23, r91
00009624  rdch           r2, ch24
00009628  brsl           r2, unk_962C
0000962c  ai             r2, r2, 8
00009630  bie            r2
00009634  lqr            r53, 0x1A5B0
00009638  il             r54, 0x2C
0000963c  lnop
00009640  ai             r51, r86, 0x2C
00009644  lqx            r7, r86, r54
00009648  ai             r52, r53, 1
0000964c  stqr           r52, 0x1A5B0
00009650  nop            r127
00009654  rotqby         r14, r7, r51
00009658  il             r33, 0x24
0000965c  lqd            r93, 0x30(r86)
00009660  ai             r25, r86, 0x24
00009664  cwd            r23, 0(r86)
00009668  il             r100, 4
0000966c  lqx            r29, r86, r33
00009670  il             r95, 0x100
00009674  lqd            r13, 0x20(r86)
00009678  ai             r3, r86, 4
0000967c  lqx            r8, r86, r100
00009680  il             r11, 0x1C
00009684  lnop
00009688  mpyh           r27, r81, r14
0000968c  shufb          r19, r95, r93, r23
00009690  mpyh           r28, r14, r81
00009694  lnop
00009698  mpyu           r24, r81, r14
0000969c  rotqby         r88, r29, r25
000096a0  ai             r20, r86, 0x1C
000096a4  lnop
000096a8  il             r7, 0x40
000096ac  stqd           r19, 0x30(r86)
000096b0  rotqby         r113, r8, r3
000096b4  sf             r84, r88, r94
000096b8  heqi           lr, r14, 0
000096bc  hbrr           unk_9704, unk_96E0
000096c0  clz            r19, r14
000096c4  clz            r16, r84
000096c8  il             r17, 1
000096cc  fsmbi          r15, 0
000096d0  sf             r19, r16, r19
000096d4  lr             r6, r84
000096d8  shl            r17, r17, r19
000096dc  shl            r16, r14, r19
000096e0  or             r3, r15, r17
000096e4  rotqmbii       r17, r17, -1
000096e8  clgt           r18, r16, r6
000096ec  lnop
000096f0  sf             r19, r16, r6
000096f4  rotqmbii       r16, r16, -1
000096f8  selb           r15, r3, r15, r18
000096fc  lnop
00009700  selb           r6, r19, r6, r18
00009704  brnz           r17, loc_96E0
00009708  hbrr           unk_974C, JobDmaLargeCmd
0000970c  a              r18, r88, r84
00009710  a              r17, r27, r28
00009714  sf             r9, r6, r18
00009718  a              r5, r17, r24
0000971c  lnop
00009720  mpyh           r22, r81, r9
00009724  shufb          r2, r9, r13, r23
00009728  mpyh           r12, r9, r81
0000972c  mpyu           r21, r81, r9
00009730  stqd           r2, 0x20(r86)
00009734  lqx            r15, r86, r11
00009738  lqr            r6, 0x1A580
0000973c  a              r4, r22, r12
00009740  a              r108, r4, r21
00009744  rotqby         r3, r15, r20
00009748  a              r4, r108, r113
0000974c  brsl           lr, JobDmaLargeCmd
00009750  hbrr           unk_9790, Et__StreamBuffer__DecompressCacheBuffer
00009754  lqr            r107, 0x1A580
00009758  shl            r16, r92, r107
0000975c  brsl           r3, unk_9760
00009760  ai             r3, r3, 8
00009764  bid            r3
00009768  wrch           ch22, r16
0000976c  wrch           ch23, r91
00009770  rdch           r2, ch24
00009774  brsl           r2, unk_9778
00009778  ai             r2, r2, 8
0000977c  bie            r2
00009780  lqr            r105, 0x1A5A0
00009784  lr             r3, r86
00009788  ai             r79, r105, 1
0000978c  stqr           r79, 0x1A5A0
00009790  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
00009794  lqd            r78, 0x20(r86)
00009798  nop            r127
0000979c  rotqby         r80, r78, r86
000097a0  sf             r45, r80, r94
000097a4  lqd            r41, 0x30(r86)
000097a8  il             r14, 0x1C
000097ac  lqd            r48, 0x10(r86)
000097b0  il             r50, 0x54
000097b4  cwd            r36, 0(r86)
000097b8  ai             r44, r86, 0x1C
000097bc  lqx            r43, r86, r14
000097c0  ai             r40, r86, 0x54
000097c4  lqx            r39, r86, r50
000097c8  rotqby         r49, r41, r86
000097cc  rotqby         r46, r48, r86
000097d0  rotqby         r34, r43, r44
000097d4  ori            r47, r49, 0x80
000097d8  mpyh           r37, r45, r46
000097dc  rotqby         r30, r39, r40
000097e0  mpyh           r38, r46, r45
000097e4  shufb          r42, r47, r41, r36
000097e8  mpyu           r26, r45, r46
000097ec  stqd           r42, 0x30(r86)
000097f0  lqd            r31, 0x20(r85)
000097f4  a              r35, r37, r38
000097f8  a              r32, r35, r26
000097fc  lnop
00009800  a              r81, r32, r34
00009804  rotqby         r80, r31, r85
00009808  a              r89, r81, r30
0000980c  clgt           r10, r80, r97
00009810  brnz           r10, unk_B854
00009814  il             r54, 0x2C
00009818  ai             r53, r85, 0x2C
0000981c  lqx            r52, r85, r54
00009820  rotqby         r14, r52, r53
00009824  a              r51, r80, r14
00009828  clgt           r7, r51, r97
0000982c  brnz           r7, unk_9AA0
00009830  il             r70, 0x3C
00009834  hbrr           unk_98AC, Et__StreamBuffer__CompressCacheBuffer
00009838  il             r69, 0xC
0000983c  lqd            r57, 0x30(r85)
00009840  ai             r67, r85, 0x3C
00009844  lqx            r66, r85, r70
00009848  ai             r65, r85, 0xC
0000984c  lqx            r64, r85, r69
00009850  lqd            r102, 0x10(r85)
00009854  rotqby         r68, r57, r85
00009858  rotqby         r62, r66, r67
0000985c  rotqby         r63, r64, r65
00009860  rotqby         r59, r102, r85
00009864  andi           r58, r68, 0x40
00009868  lqd            r61, 0x10(r62)
0000986c  and            r87, r63, r101
00009870  ceqi           r90, r87, 0
00009874  rotqby         r60, r61, r62
00009878  selb           r81, r60, r59, r90
0000987c  brz            r58, unk_9968
00009880  il             r84, 0x28
00009884  lr             r3, r85
00009888  ai             r28, r85, 0x28
0000988c  lnop
00009890  a              r6, r80, r14
00009894  lqx            r27, r85, r84
00009898  rotqby         r18, r27, r28
0000989c  clgt           r24, r6, r18
000098a0  sf             r17, r80, r18
000098a4  lnop
000098a8  selb           r88, r14, r17, r24
000098ac  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
000098b0  il             r13, 4
000098b4  lqd            r9, 0x20(r85)
000098b8  il             r23, 0x1C
000098bc  hbrr           unk_9914, JobDmaLargeCmd
000098c0  mpyh           r20, r81, r88
000098c4  lqx            r22, r85, r13
000098c8  mpyh           r4, r88, r81
000098cc  lqx            r11, r85, r23
000098d0  mpyu           r15, r81, r88
000098d4  lqr            r6, 0x1A590
000098d8  ai             r12, r85, 4
000098dc  lnop
000098e0  ai             r2, r85, 0x1C
000098e4  rotqby         r21, r9, r85
000098e8  il             r7, 0x20
000098ec  rotqby         r79, r22, r12
000098f0  rotqby         r3, r11, r2
000098f4  mpyh           r107, r81, r21
000098f8  mpyh           r108, r21, r81
000098fc  mpyu           r16, r81, r21
00009900  a              r113, r20, r4
00009904  a              r5, r113, r15
00009908  a              r105, r107, r108
0000990c  a              r78, r105, r16
00009910  a              r4, r78, r79
00009914  brsl           lr, JobDmaLargeCmd
00009918  lqr            r77, 0x1A590
0000991c  shl            r76, r92, r77
00009920  brsl           r3, unk_9924
00009924  ai             r3, r3, 8
00009928  bid            r3
0000992c  wrch           ch22, r76
00009930  wrch           ch23, r91
00009934  rdch           r2, ch24
00009938  brsl           r2, unk_993C
0000993c  ai             r2, r2, 8
00009940  bie            r2
00009944  lqr            r74, 0x1A5B0
00009948  il             r75, 0x2C
0000994c  lnop
00009950  ai             r72, r85, 0x2C
00009954  lqx            r71, r85, r75
00009958  ai             r73, r74, 1
0000995c  stqr           r73, 0x1A5B0
00009960  nop            r127
00009964  rotqby         r14, r71, r72
00009968  il             r51, 0x24
0000996c  lqd            r26, 0x20(r85)
00009970  ai             r49, r85, 0x24
00009974  lqd            r41, 0x30(r85)
00009978  il             r50, 0x100
0000997c  lqx            r48, r85, r51
00009980  il             r7, 4
00009984  cwd            r37, 0(r85)
00009988  mpyh           r43, r81, r14
0000998c  lqx            r47, r85, r7
00009990  mpyh           r44, r14, r81
00009994  lnop
00009998  mpyu           r39, r81, r14
0000999c  shufb          r46, r50, r41, r37
000099a0  ai             r36, r85, 4
000099a4  rotqby         r45, r48, r49
000099a8  ai             r33, r85, 0x1C
000099ac  il             r7, 0x40
000099b0  stqd           r46, 0x30(r85)
000099b4  sf             r5, r45, r97
000099b8  a              r38, r43, r44
000099bc  rotqby         r95, r47, r36
000099c0  heqi           lr, r14, 0
000099c4  hbrr           unk_9A0C, unk_99E8
000099c8  clz            r19, r14
000099cc  clz            r16, r5
000099d0  il             r17, 1
000099d4  fsmbi          r15, 0
000099d8  sf             r19, r16, r19
000099dc  lr             r40, r5
000099e0  shl            r17, r17, r19
000099e4  shl            r16, r14, r19
000099e8  or             r3, r15, r17
000099ec  rotqmbii       r17, r17, -1
000099f0  clgt           r18, r16, r40
000099f4  lnop
000099f8  sf             r19, r16, r40
000099fc  rotqmbii       r16, r16, -1
00009a00  selb           r15, r3, r15, r18
00009a04  lnop
00009a08  selb           r40, r19, r40, r18
00009a0c  brnz           r17, loc_99E8
00009a10  a              r42, r45, r5
00009a14  hbrr           unk_9A50, JobDmaLargeCmd
00009a18  a              r5, r38, r39
00009a1c  sf             r35, r40, r42
00009a20  mpyh           r31, r81, r35
00009a24  shufb          r34, r35, r26, r37
00009a28  mpyh           r32, r35, r81
00009a2c  mpyu           r10, r81, r35
00009a30  il             r81, 0x1C
00009a34  stqd           r34, 0x20(r85)
00009a38  lqx            r100, r85, r81
00009a3c  lqr            r6, 0x1A580
00009a40  a              r30, r31, r32
00009a44  a              r93, r30, r10
00009a48  rotqby         r3, r100, r33
00009a4c  a              r4, r93, r95
00009a50  brsl           lr, JobDmaLargeCmd
00009a54  hbrr           unk_9A94, Et__StreamBuffer__DecompressCacheBuffer
00009a58  lqr            r3, 0x1A580
00009a5c  shl            r25, r92, r3
00009a60  brsl           r3, unk_9A64
00009a64  ai             r3, r3, 8
00009a68  bid            r3
00009a6c  wrch           ch22, r25
00009a70  wrch           ch23, r91
00009a74  rdch           r2, ch24
00009a78  brsl           r2, unk_9A7C
00009a7c  ai             r2, r2, 8
00009a80  bie            r2
00009a84  lqr            r29, 0x1A5A0
00009a88  lr             r3, r85
00009a8c  ai             r19, r29, 1
00009a90  stqr           r19, 0x1A5A0
00009a94  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
00009a98  lqd            r8, 0x20(r85)
00009a9c  rotqby         r80, r8, r85
00009aa0  il             r72, 0x1C
00009aa4  lqd            r14, 0x30(r85)
00009aa8  il             r71, 0x54
00009aac  lqd            r69, 0x10(r85)
00009ab0  sf             r67, r80, r97
00009ab4  cwd            r57, 0(r85)
00009ab8  ai             r66, r85, 0x1C
00009abc  lqx            r65, r85, r72
00009ac0  ai             r62, r85, 0x54
00009ac4  lqx            r61, r85, r71
00009ac8  rotqby         r70, r14, r85
00009acc  rotqby         r68, r69, r85
00009ad0  rotqby         r58, r65, r66
00009ad4  ori            r102, r70, 0xC0
00009ad8  mpyh           r87, r67, r68
00009adc  rotqby         r53, r61, r62
00009ae0  mpyh           r63, r68, r67
00009ae4  shufb          r64, r102, r14, r57
00009ae8  mpyu           r60, r67, r68
00009aec  stqd           r64, 0x30(r85)
00009af0  lqd            r82, 0x20(r89)
00009af4  lqd            r55, 0x20(r83)
00009af8  a              r90, r87, r63
00009afc  a              r56, r90, r60
00009b00  a              r54, r56, r58
00009b04  rotqbyi        r11, r82, 8
00009b08  rotqby         r80, r55, r83
00009b0c  a              r90, r54, r53
00009b10  and            r82, r99, r11
00009b14  clgt           r52, r80, r82
00009b18  brnz           r52, unk_B868
00009b1c  il             r77, 0x2C
00009b20  ai             r76, r83, 0x2C
00009b24  lqx            r75, r83, r77
00009b28  rotqby         r16, r75, r76
00009b2c  a              r74, r80, r16
00009b30  clgt           r73, r74, r82
00009b34  brnz           r73, unk_9DC8
00009b38  il             r6, 0x3C
00009b3c  hbrr           unk_9BB4, Et__StreamBuffer__CompressCacheBuffer
00009b40  il             r24, 0xC
00009b44  lqd            r17, 0x30(r83)
00009b48  ai             r2, r83, 0x3C
00009b4c  lqx            r13, r83, r6
00009b50  ai             r9, r83, 0xC
00009b54  lqx            r88, r83, r24
00009b58  lqd            r23, 0x10(r83)
00009b5c  rotqby         r4, r17, r83
00009b60  rotqby         r21, r13, r2
00009b64  rotqby         r12, r88, r9
00009b68  rotqby         r108, r23, r83
00009b6c  andi           r107, r4, 0x40
00009b70  lqd            r20, 0x10(r21)
00009b74  and            r22, r12, r101
00009b78  ceqi           r113, r22, 0
00009b7c  rotqby         r15, r20, r21
00009b80  selb           r81, r15, r108, r113
00009b84  brz            r107, unk_9C70
00009b88  il             r46, 0x28
00009b8c  lr             r3, r83
00009b90  ai             r5, r83, 0x28
00009b94  lnop
00009b98  a              r45, r80, r16
00009b9c  lqx            r36, r83, r46
00009ba0  rotqby         r47, r36, r5
00009ba4  sf             r43, r80, r47
00009ba8  clgt           r44, r45, r47
00009bac  lnop
00009bb0  selb           r80, r16, r43, r44
00009bb4  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
00009bb8  il             r40, 4
00009bbc  lqd            r39, 0x20(r83)
00009bc0  il             r42, 0x1C
00009bc4  hbrr           unk_9C1C, JobDmaLargeCmd
00009bc8  mpyh           r32, r81, r80
00009bcc  lqx            r26, r83, r40
00009bd0  mpyh           r34, r80, r81
00009bd4  lqx            r3, r83, r42
00009bd8  mpyu           r31, r81, r80
00009bdc  lqr            r6, 0x1A590
00009be0  ai             r37, r83, 4
00009be4  lnop
00009be8  ai             r38, r83, 0x1C
00009bec  rotqby         r35, r39, r83
00009bf0  il             r7, 0x20
00009bf4  rotqby         r93, r26, r37
00009bf8  rotqby         r3, r3, r38
00009bfc  mpyh           r33, r81, r35
00009c00  mpyh           r30, r35, r81
00009c04  mpyu           r100, r81, r35
00009c08  a              r10, r32, r34
00009c0c  a              r5, r10, r31
00009c10  a              r95, r33, r30
00009c14  a              r25, r95, r100
00009c18  a              r4, r25, r93
00009c1c  brsl           lr, JobDmaLargeCmd
00009c20  lqr            r29, 0x1A590
00009c24  shl            r19, r92, r29
00009c28  brsl           r3, unk_9C2C
00009c2c  ai             r3, r3, 8
00009c30  bid            r3
00009c34  wrch           ch22, r19
00009c38  wrch           ch23, r91
00009c3c  rdch           r2, ch24
00009c40  brsl           r2, unk_9C44
00009c44  ai             r2, r2, 8
00009c48  bie            r2
00009c4c  lqr            r84, 0x1A5B0
00009c50  il             r8, 0x2C
00009c54  lnop
00009c58  ai             r27, r83, 0x2C
00009c5c  lqx            r18, r83, r8
00009c60  ai             r28, r84, 1
00009c64  stqr           r28, 0x1A5B0
00009c68  nop            r127
00009c6c  rotqby         r16, r18, r27
00009c70  il             r105, 0x24
00009c74  lqd            r66, 0x20(r83)
00009c78  ai             r76, r83, 0x24
00009c7c  lqd            r77, 0x30(r83)
00009c80  il             r79, 4
00009c84  lqx            r75, r83, r105
00009c88  ai             r14, r83, 4
00009c8c  cwd            r67, 0(r83)
00009c90  il             r78, 0x100
00009c94  lqx            r73, r83, r79
00009c98  il             r63, 0x1C
00009c9c  mpyh           r69, r81, r16
00009ca0  mpyh           r70, r16, r81
00009ca4  shufb          r74, r78, r77, r67
00009ca8  mpyu           r102, r81, r16
00009cac  rotqby         r71, r75, r76
00009cb0  ai             r58, r83, 0x1C
00009cb4  lnop
00009cb8  il             r7, 0x40
00009cbc  rotqby         r55, r73, r14
00009cc0  stqd           r74, 0x30(r83)
00009cc4  sf             r72, r71, r82
00009cc8  heqi           lr, r16, 0
00009ccc  hbrr           unk_9D14, unk_9CF0
00009cd0  clz            r18, r16
00009cd4  clz            r6, r72
00009cd8  il             r15, 1
00009cdc  fsmbi          r14, 0
00009ce0  sf             r18, r6, r18
00009ce4  lr             r57, r72
00009ce8  shl            r15, r15, r18
00009cec  shl            r6, r16, r18
00009cf0  or             r19, r14, r15
00009cf4  rotqmbii       r15, r15, -1
00009cf8  clgt           r17, r6, r57
00009cfc  lnop
00009d00  sf             r18, r6, r57
00009d04  rotqmbii       r6, r6, -1
00009d08  selb           r14, r19, r14, r17
00009d0c  lnop
00009d10  selb           r57, r18, r57, r17
00009d14  brnz           r15, loc_9CF0
00009d18  a              r68, r71, r72
00009d1c  hbrr           unk_9D5C, JobDmaLargeCmd
00009d20  a              r59, r69, r70
00009d24  sf             r65, r57, r68
00009d28  a              r5, r59, r102
00009d2c  lnop
00009d30  mpyh           r62, r81, r65
00009d34  shufb          r64, r65, r66, r67
00009d38  mpyh           r87, r65, r81
00009d3c  mpyu           r61, r81, r65
00009d40  stqd           r64, 0x20(r83)
00009d44  lqx            r56, r83, r63
00009d48  lqr            r6, 0x1A580
00009d4c  a              r60, r62, r87
00009d50  a              r54, r60, r61
00009d54  rotqby         r3, r56, r58
00009d58  a              r4, r54, r55
00009d5c  brsl           lr, JobDmaLargeCmd
00009d60  hbrr           unk_9DA4, Et__StreamBuffer__DecompressCacheBuffer
00009d64  lqr            r53, 0x1A580
00009d68  shl            r52, r92, r53
00009d6c  brsl           r3, unk_9D70
00009d70  ai             r3, r3, 8
00009d74  bid            r3
00009d78  wrch           ch22, r52
00009d7c  wrch           ch23, r91
00009d80  rdch           r2, ch24
00009d84  brsl           r2, unk_9D88
00009d88  ai             r2, r2, 8
00009d8c  bie            r2
00009d90  lqr            r51, 0x1A5A0
00009d94  lr             r3, r83
00009d98  ai             r7, r51, 1
00009d9c  stqr           r7, 0x1A5A0
00009da0  nop            r127
00009da4  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
00009da8  il             r50, 0x2C
00009dac  lqd            r41, 0x20(r83)
00009db0  ai             r48, r83, 0x2C
00009db4  lqd            r49, 0x20(r89)
00009db8  lqx            r81, r83, r50
00009dbc  rotqby         r80, r41, r83
00009dc0  rotqbyi        r11, r49, 8
00009dc4  rotqby         r16, r81, r48
00009dc8  il             r88, 0x1C
00009dcc  lqd            r8, 0x30(r83)
00009dd0  il             r4, 0x54
00009dd4  lqd            r27, 0x10(r83)
00009dd8  sf             r6, r80, r82
00009ddc  cwd            r84, 0(r83)
00009de0  ai             r87, r83, 0x1C
00009de4  lqx            r82, r83, r88
00009de8  ai             r9, r104, 0x54
00009dec  a              r2, r80, r16
00009df0  rotqby         r28, r8, r83
00009df4  rotqby         r10, r27, r83
00009df8  rotqby         r33, r82, r87
00009dfc  ori            r14, r28, 0x80
00009e00  mpyh           r23, r10, r6
00009e04  lnop
00009e08  mpyh           r17, r6, r10
00009e0c  shufb          r24, r14, r8, r84
00009e10  mpyu           r108, r10, r6
00009e14  and            r82, r99, r11
00009e18  clgt           r21, r2, r82
00009e1c  stqd           r24, 0x30(r83)
00009e20  clgt           r20, r80, r82
00009e24  lqx            r12, r104, r4
00009e28  a              r13, r23, r17
00009e2c  andc           r107, r21, r20
00009e30  a              r113, r13, r108
00009e34  rotqby         r22, r12, r9
00009e38  a              r15, r33, r22
00009e3c  lqx            r102, r15, r113
00009e40  nop            r127
00009e44  brnz           r107, unk_A0D8
00009e48  il             r37, 0x3C
00009e4c  hbrr           unk_9EBC, Et__StreamBuffer__CompressCacheBuffer
00009e50  il             r26, 0xC
00009e54  lnop
00009e58  ai             r35, r83, 0x3C
00009e5c  lqx            r34, r83, r37
00009e60  ai             r32, r83, 0xC
00009e64  lqx            r31, r83, r26
00009e68  andi           r19, r14, 0x40
00009e6c  rotqby         r95, r34, r35
00009e70  rotqby         r30, r31, r32
00009e74  lqd            r93, 0x10(r95)
00009e78  and            r100, r30, r101
00009e7c  ceqi           r29, r100, 0
00009e80  nop            r127
00009e84  rotqby         r25, r93, r95
00009e88  selb           r81, r25, r10, r29
00009e8c  brz            r19, unk_9F78
00009e90  il             r64, 0x28
00009e94  lr             r3, r83
00009e98  ai             r63, r83, 0x28
00009e9c  lnop
00009ea0  a              r60, r80, r16
00009ea4  lqx            r62, r83, r64
00009ea8  rotqby         r61, r62, r63
00009eac  sf             r56, r80, r61
00009eb0  clgt           r58, r60, r61
00009eb4  lnop
00009eb8  selb           r105, r16, r56, r58
00009ebc  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
00009ec0  il             r55, 4
00009ec4  lqd            r54, 0x20(r83)
00009ec8  mpyh           r41, r81, r105
00009ecc  hbrr           unk_9F1C, JobDmaLargeCmd
00009ed0  mpyh           r50, r105, r81
00009ed4  lqx            r52, r83, r55
00009ed8  mpyu           r80, r81, r105
00009edc  lqx            r7, r83, r88
00009ee0  ai             r53, r83, 4
00009ee4  lqr            r6, 0x1A590
00009ee8  rotqby         r51, r54, r83
00009eec  rotqby         r36, r52, r53
00009ef0  a              r5, r41, r50
00009ef4  rotqby         r3, r7, r87
00009ef8  mpyh           r11, r81, r51
00009efc  mpyh           r49, r51, r81
00009f00  mpyu           r48, r81, r51
00009f04  il             r7, 0x20
00009f08  a              r5, r5, r80
00009f0c  a              r46, r11, r49
00009f10  a              r47, r46, r48
00009f14  lnop
00009f18  a              r4, r47, r36
00009f1c  brsl           lr, JobDmaLargeCmd
00009f20  lqr            r45, 0x1A590
00009f24  shl            r44, r92, r45
00009f28  brsl           r3, unk_9F2C
00009f2c  ai             r3, r3, 8
00009f30  bid            r3
00009f34  wrch           ch22, r44
00009f38  wrch           ch23, r91
00009f3c  rdch           r2, ch24
00009f40  brsl           r2, unk_9F44
00009f44  ai             r2, r2, 8
00009f48  bie            r2
00009f4c  lqr            r42, 0x1A5B0
00009f50  il             r43, 0x2C
00009f54  lnop
00009f58  ai             r39, r83, 0x2C
00009f5c  lqx            r3, r83, r43
00009f60  lqx            r38, r83, r88
00009f64  ai             r40, r42, 1
00009f68  stqr           r40, 0x1A5B0
00009f6c  rotqby         r16, r3, r39
00009f70  nop            r127
00009f74  rotqby         r33, r38, r87
00009f78  il             r18, 0x24
00009f7c  lqd            r4, 0x30(r83)
00009f80  ai             r17, r83, 0x24
00009f84  lqd            r79, 0x20(r83)
00009f88  il             r6, 4
00009f8c  lqx            r23, r83, r18
00009f90  mpyh           r15, r81, r16
00009f94  lr             r3, r33
00009f98  mpyh           r12, r16, r81
00009f9c  lqx            r9, r83, r6
00009fa0  ai             r13, r83, 4
00009fa4  il             r24, 0x100
00009fa8  mpyu           r21, r81, r16
00009fac  lnop
00009fb0  il             r7, 0x40
00009fb4  rotqby         r22, r23, r17
00009fb8  shufb          r2, r24, r4, r84
00009fbc  rotqby         r72, r9, r13
00009fc0  a              r20, r15, r12
00009fc4  sf             r108, r22, r82
00009fc8  nop            r127
00009fcc  stqd           r2, 0x30(r83)
00009fd0  heqi           lr, r16, 0
00009fd4  hbrr           unk_A01C, unk_9FF8
00009fd8  clz            r15, r16
00009fdc  clz            r8, r108
00009fe0  il             r13, 1
00009fe4  fsmbi          r12, 0
00009fe8  sf             r15, r8, r15
00009fec  lr             r107, r108
00009ff0  shl            r13, r13, r15
00009ff4  shl            r8, r16, r15
00009ff8  or             r17, r12, r13
00009ffc  rotqmbii       r13, r13, -1
0000a000  clgt           r14, r8, r107
0000a004  lnop
0000a008  sf             r15, r8, r107
0000a00c  rotqmbii       r8, r8, -1
0000a010  selb           r12, r17, r12, r14
0000a014  lnop
0000a018  selb           r107, r15, r107, r14
0000a01c  brnz           r13, loc_9FF8
0000a020  a              r113, r22, r108
0000a024  hbrr           unk_A054, JobDmaLargeCmd
0000a028  a              r5, r20, r21
0000a02c  sf             r78, r107, r113
0000a030  mpyh           r75, r81, r78
0000a034  shufb          r77, r78, r79, r84
0000a038  mpyh           r76, r78, r81
0000a03c  mpyu           r74, r81, r78
0000a040  stqd           r77, 0x20(r83)
0000a044  lqr            r6, 0x1A580
0000a048  a              r73, r75, r76
0000a04c  a              r71, r73, r74
0000a050  a              r4, r71, r72
0000a054  brsl           lr, JobDmaLargeCmd
0000a058  hbrr           unk_A09C, Et__StreamBuffer__DecompressCacheBuffer
0000a05c  lqr            r70, 0x1A580
0000a060  shl            r69, r92, r70
0000a064  brsl           r3, unk_A068
0000a068  ai             r3, r3, 8
0000a06c  bid            r3
0000a070  wrch           ch22, r69
0000a074  wrch           ch23, r91
0000a078  rdch           r2, ch24
0000a07c  brsl           r2, unk_A080
0000a080  ai             r2, r2, 8
0000a084  bie            r2
0000a088  lqr            r68, 0x1A5A0
0000a08c  lr             r3, r83
0000a090  ai             r84, r83, 0x2C
0000a094  ai             r57, r68, 1
0000a098  stqr           r57, 0x1A5A0
0000a09c  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
0000a0a0  lqx            r59, r83, r88
0000a0a4  lqd            r67, 0x10(r83)
0000a0a8  lqd            r66, 0x20(r83)
0000a0ac  lqd            r65, 0x30(r83)
0000a0b0  lqd            r81, 0x20(r89)
0000a0b4  rotqby         r33, r59, r87
0000a0b8  il             r87, 0x2C
0000a0bc  rotqby         r10, r67, r83
0000a0c0  rotqby         r80, r66, r83
0000a0c4  lqx            r88, r83, r87
0000a0c8  rotqby         r14, r65, r83
0000a0cc  rotqbyi        r11, r81, 8
0000a0d0  nop            r127
0000a0d4  rotqby         r16, r88, r84
0000a0d8  ori            r14, r14, 0x80
0000a0dc  lqd            r38, 0x30(r83)
0000a0e0  a              r35, r111, r83
0000a0e4  cwd            r88, 0(r83)
0000a0e8  il             r34, 0x54
0000a0ec  sf             r37, r80, r82
0000a0f0  ai             r8, r35, 0x54
0000a0f4  mpyh           r31, r10, r37
0000a0f8  mpyh           r32, r37, r10
0000a0fc  shufb          r26, r14, r38, r88
0000a100  mpyu           r30, r10, r37
0000a104  and            r87, r99, r11
0000a108  a              r95, r80, r16
0000a10c  lnop
0000a110  clgt           r19, r80, r87
0000a114  stqd           r26, 0x30(r83)
0000a118  clgt           r29, r95, r87
0000a11c  lqx            r93, r35, r34
0000a120  a              r100, r31, r32
0000a124  andc           r82, r29, r19
0000a128  a              r27, r100, r30
0000a12c  rotqby         r25, r93, r8
0000a130  a              r28, r33, r25
0000a134  lqx            r100, r28, r27
0000a138  nop            r127
0000a13c  brnz           r82, unk_A3D8
0000a140  il             r5, 0x3C
0000a144  hbrr           unk_A1BC, Et__StreamBuffer__CompressCacheBuffer
0000a148  il             r49, 0xC
0000a14c  lnop
0000a150  ai             r48, r83, 0x3C
0000a154  lqx            r46, r83, r5
0000a158  ai             r36, r83, 0xC
0000a15c  lqx            r47, r83, r49
0000a160  andi           r39, r14, 0x40
0000a164  rotqby         r43, r46, r48
0000a168  rotqby         r45, r47, r36
0000a16c  lqd            r42, 0x10(r43)
0000a170  and            r44, r45, r101
0000a174  ceqi           r40, r44, 0
0000a178  nop            r127
0000a17c  rotqby         r3, r42, r43
0000a180  selb           r84, r3, r10, r40
0000a184  brz            r39, unk_A278
0000a188  il             r75, 0x28
0000a18c  lr             r3, r83
0000a190  ai             r74, r83, 0x28
0000a194  lnop
0000a198  a              r71, r80, r16
0000a19c  lqx            r73, r83, r75
0000a1a0  il             r81, 0x1C
0000a1a4  ai             r105, r83, 0x1C
0000a1a8  rotqby         r72, r73, r74
0000a1ac  sf             r69, r80, r72
0000a1b0  clgt           r70, r71, r72
0000a1b4  lnop
0000a1b8  selb           r80, r16, r69, r70
0000a1bc  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
0000a1c0  il             r68, 4
0000a1c4  lqd            r57, 0x20(r83)
0000a1c8  mpyh           r14, r84, r80
0000a1cc  hbrr           unk_A21C, JobDmaLargeCmd
0000a1d0  mpyh           r65, r80, r84
0000a1d4  lqx            r10, r83, r68
0000a1d8  mpyu           r11, r84, r80
0000a1dc  lqx            r59, r83, r81
0000a1e0  ai             r67, r83, 4
0000a1e4  lqr            r6, 0x1A590
0000a1e8  il             r7, 0x20
0000a1ec  rotqby         r66, r57, r83
0000a1f0  rotqby         r58, r10, r67
0000a1f4  a              r64, r14, r65
0000a1f8  mpyh           r62, r84, r66
0000a1fc  rotqby         r3, r59, r105
0000a200  mpyh           r63, r66, r84
0000a204  mpyu           r61, r84, r66
0000a208  a              r5, r64, r11
0000a20c  a              r60, r62, r63
0000a210  a              r56, r60, r61
0000a214  lnop
0000a218  a              r4, r56, r58
0000a21c  brsl           lr, JobDmaLargeCmd
0000a220  lqr            r55, 0x1A590
0000a224  shl            r54, r92, r55
0000a228  brsl           r3, unk_A22C
0000a22c  ai             r3, r3, 8
0000a230  bid            r3
0000a234  wrch           ch22, r54
0000a238  wrch           ch23, r91
0000a23c  rdch           r2, ch24
0000a240  brsl           r2, unk_A244
0000a244  ai             r2, r2, 8
0000a248  bie            r2
0000a24c  lqr            r53, 0x1A5B0
0000a250  il             r7, 0x2C
0000a254  lnop
0000a258  ai             r50, r83, 0x2C
0000a25c  lqx            r41, r83, r7
0000a260  lqx            r51, r83, r81
0000a264  ai             r52, r53, 1
0000a268  stqr           r52, 0x1A5B0
0000a26c  rotqby         r16, r41, r50
0000a270  nop            r127
0000a274  rotqby         r33, r51, r105
0000a278  il             r37, 0x24
0000a27c  lqd            r82, 0x20(r83)
0000a280  ai             r32, r83, 0x24
0000a284  lqd            r34, 0x30(r83)
0000a288  mpyh           r19, r84, r16
0000a28c  lqx            r31, r83, r37
0000a290  mpyh           r8, r16, r84
0000a294  lr             r3, r33
0000a298  il             r26, 4
0000a29c  il             r35, 0x100
0000a2a0  mpyu           r28, r84, r16
0000a2a4  lqx            r29, r83, r26
0000a2a8  ai             r95, r83, 4
0000a2ac  shufb          r30, r35, r34, r88
0000a2b0  il             r7, 0x40
0000a2b4  rotqby         r25, r31, r32
0000a2b8  a              r27, r19, r8
0000a2bc  stqd           r30, 0x30(r83)
0000a2c0  sf             r93, r25, r87
0000a2c4  rotqby         r9, r29, r95
0000a2c8  a              r5, r27, r28
0000a2cc  lnop
0000a2d0  heqi           lr, r16, 0
0000a2d4  hbrr           unk_A31C, unk_A2F8
0000a2d8  clz            r13, r16
0000a2dc  clz            r18, r93
0000a2e0  il             r19, 1
0000a2e4  fsmbi          r12, 0
0000a2e8  sf             r13, r18, r13
0000a2ec  lr             r6, r93
0000a2f0  shl            r19, r19, r13
0000a2f4  shl            r18, r16, r13
0000a2f8  or             r14, r12, r19
0000a2fc  rotqmbii       r19, r19, -1
0000a300  clgt           r8, r18, r6
0000a304  lnop
0000a308  sf             r13, r18, r6
0000a30c  rotqmbii       r18, r18, -1
0000a310  selb           r12, r14, r12, r8
0000a314  lnop
0000a318  selb           r6, r13, r6, r8
0000a31c  brnz           r19, loc_A2F8
0000a320  hbrr           unk_A354, JobDmaLargeCmd
0000a324  a              r18, r25, r93
0000a328  sf             r24, r6, r18
0000a32c  lnop
0000a330  mpyh           r17, r84, r24
0000a334  shufb          r4, r24, r82, r88
0000a338  mpyh           r2, r24, r84
0000a33c  mpyu           r23, r84, r24
0000a340  stqd           r4, 0x20(r83)
0000a344  lqr            r6, 0x1A580
0000a348  a              r13, r17, r2
0000a34c  a              r12, r13, r23
0000a350  a              r4, r12, r9
0000a354  brsl           lr, JobDmaLargeCmd
0000a358  hbrr           unk_A3A4, Et__StreamBuffer__DecompressCacheBuffer
0000a35c  lqr            r15, 0x1A580
0000a360  shl            r108, r92, r15
0000a364  brsl           r3, unk_A368
0000a368  ai             r3, r3, 8
0000a36c  bid            r3
0000a370  wrch           ch22, r108
0000a374  wrch           ch23, r91
0000a378  rdch           r2, ch24
0000a37c  brsl           r2, unk_A380
0000a380  ai             r2, r2, 8
0000a384  bie            r2
0000a388  lqr            r22, 0x1A5A0
0000a38c  il             r113, 0x1C
0000a390  lr             r3, r83
0000a394  ai             r84, r83, 0x1C
0000a398  ai             r21, r22, 1
0000a39c  stqr           r21, 0x1A5A0
0000a3a0  nop            r127
0000a3a4  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
0000a3a8  il             r20, 0x2C
0000a3ac  lqd            r107, 0x10(r83)
0000a3b0  ai             r77, r83, 0x2C
0000a3b4  lqd            r79, 0x20(r83)
0000a3b8  lqd            r78, 0x30(r83)
0000a3bc  lqx            r76, r83, r20
0000a3c0  lqx            r88, r83, r113
0000a3c4  rotqby         r10, r107, r83
0000a3c8  rotqby         r80, r79, r83
0000a3cc  rotqby         r14, r78, r83
0000a3d0  rotqby         r16, r76, r77
0000a3d4  rotqby         r33, r88, r84
0000a3d8  ori            r14, r14, 0x80
0000a3dc  lqd            r51, 0x30(r83)
0000a3e0  a              r41, r112, r83
0000a3e4  cwd            r88, 0(r83)
0000a3e8  il             r49, 0x54
0000a3ec  sf             r5, r80, r87
0000a3f0  ai             r45, r41, 0x54
0000a3f4  mpyh           r46, r10, r5
0000a3f8  mpyh           r48, r5, r10
0000a3fc  shufb          r50, r14, r51, r88
0000a400  mpyu           r36, r10, r5
0000a404  a              r12, r80, r16
0000a408  stqd           r50, 0x30(r83)
0000a40c  lqd            r87, 0x20(r89)
0000a410  lqx            r44, r41, r49
0000a414  a              r47, r46, r48
0000a418  a              r3, r47, r36
0000a41c  rotqbyi        r11, r87, 0xA
0000a420  rotqby         r43, r44, r45
0000a424  and            r87, r99, r11
0000a428  a              r42, r33, r43
0000a42c  clgt           r40, r12, r87
0000a430  clgt           r39, r80, r87
0000a434  lqx            r95, r42, r3
0000a438  andc           r38, r40, r39
0000a43c  brnz           r38, unk_A6E0
0000a440  il             r63, 0x3C
0000a444  hbrr           unk_A4BC, Et__StreamBuffer__CompressCacheBuffer
0000a448  il             r62, 0xC
0000a44c  lnop
0000a450  ai             r61, r83, 0x3C
0000a454  lqx            r60, r83, r63
0000a458  ai             r58, r83, 0xC
0000a45c  lqx            r56, r83, r62
0000a460  andi           r105, r14, 0x40
0000a464  rotqby         r81, r60, r61
0000a468  rotqby         r55, r56, r58
0000a46c  lqd            r7, 0x10(r81)
0000a470  and            r54, r55, r101
0000a474  ceqi           r52, r54, 0
0000a478  nop            r127
0000a47c  rotqby         r53, r7, r81
0000a480  selb           r84, r53, r10, r52
0000a484  brz            r105, unk_A570
0000a488  il             r2, 0x28
0000a48c  lr             r3, r83
0000a490  ai             r17, r83, 0x28
0000a494  lnop
0000a498  il             r108, 4
0000a49c  lqx            r23, r83, r2
0000a4a0  il             r113, 0x1C
0000a4a4  ai             r107, r83, 0x1C
0000a4a8  rotqby         r13, r23, r17
0000a4ac  sf             r15, r80, r13
0000a4b0  clgt           r12, r12, r13
0000a4b4  lnop
0000a4b8  selb           r80, r16, r15, r12
0000a4bc  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
0000a4c0  ai             r20, r83, 4
0000a4c4  lqd            r22, 0x20(r83)
0000a4c8  mpyh           r14, r84, r80
0000a4cc  hbrr           unk_A514, JobDmaLargeCmd
0000a4d0  mpyh           r78, r80, r84
0000a4d4  lqx            r10, r83, r108
0000a4d8  mpyu           r77, r84, r80
0000a4dc  lqx            r21, r83, r113
0000a4e0  il             r7, 0x20
0000a4e4  lqr            r6, 0x1A590
0000a4e8  rotqby         r79, r22, r83
0000a4ec  rotqby         r71, r10, r20
0000a4f0  a              r76, r14, r78
0000a4f4  rotqby         r3, r21, r107
0000a4f8  mpyh           r74, r84, r79
0000a4fc  mpyh           r75, r79, r84
0000a500  mpyu           r73, r84, r79
0000a504  a              r5, r76, r77
0000a508  a              r72, r74, r75
0000a50c  a              r70, r72, r73
0000a510  a              r4, r70, r71
0000a514  brsl           lr, JobDmaLargeCmd
0000a518  lqr            r69, 0x1A590
0000a51c  shl            r68, r92, r69
0000a520  brsl           r3, unk_A524
0000a524  ai             r3, r3, 8
0000a528  bid            r3
0000a52c  wrch           ch22, r68
0000a530  wrch           ch23, r91
0000a534  rdch           r2, ch24
0000a538  brsl           r2, unk_A53C
0000a53c  ai             r2, r2, 8
0000a540  bie            r2
0000a544  lqr            r59, 0x1A5B0
0000a548  il             r57, 0x2C
0000a54c  lnop
0000a550  ai             r65, r83, 0x2C
0000a554  lqx            r64, r83, r57
0000a558  lqx            r66, r83, r113
0000a55c  ai             r67, r59, 1
0000a560  stqr           r67, 0x1A5B0
0000a564  rotqby         r16, r64, r65
0000a568  nop            r127
0000a56c  rotqby         r33, r66, r107
0000a570  il             r52, 0x24
0000a574  lqd            r5, 0x30(r83)
0000a578  ai             r50, r83, 0x24
0000a57c  lqd            r39, 0x20(r83)
0000a580  il             r105, 4
0000a584  lqx            r41, r83, r52
0000a588  il             r51, 0x100
0000a58c  lnop
0000a590  mpyh           r36, r84, r16
0000a594  lqx            r48, r83, r105
0000a598  mpyh           r46, r16, r84
0000a59c  lnop
0000a5a0  mpyu           r44, r84, r16
0000a5a4  shufb          r3, r51, r5, r88
0000a5a8  ai             r49, r83, 4
0000a5ac  lnop
0000a5b0  il             r7, 0x40
0000a5b4  rotqby         r45, r41, r50
0000a5b8  nop            r127
0000a5bc  stqd           r3, 0x30(r83)
0000a5c0  lr             r3, r33
0000a5c4  rotqby         r31, r48, r49
0000a5c8  sf             r47, r45, r87
0000a5cc  a              r43, r36, r46
0000a5d0  heqi           lr, r16, 0
0000a5d4  hbrr           unk_A61C, unk_A5F8
0000a5d8  clz            r19, r16
0000a5dc  clz            r15, r47
0000a5e0  il             r17, 1
0000a5e4  fsmbi          r12, 0
0000a5e8  sf             r19, r15, r19
0000a5ec  lr             r40, r47
0000a5f0  shl            r17, r17, r19
0000a5f4  shl            r15, r16, r19
0000a5f8  or             r8, r12, r17
0000a5fc  rotqmbii       r17, r17, -1
0000a600  clgt           r18, r15, r40
0000a604  lnop
0000a608  sf             r19, r15, r40
0000a60c  rotqmbii       r15, r15, -1
0000a610  selb           r12, r8, r12, r18
0000a614  lnop
0000a618  selb           r40, r19, r40, r18
0000a61c  brnz           r17, loc_A5F8
0000a620  a              r42, r45, r47
0000a624  hbrr           unk_A654, JobDmaLargeCmd
0000a628  a              r5, r43, r44
0000a62c  sf             r38, r40, r42
0000a630  mpyh           r35, r84, r38
0000a634  shufb          r37, r38, r39, r88
0000a638  mpyh           r26, r38, r84
0000a63c  mpyu           r34, r84, r38
0000a640  stqd           r37, 0x20(r83)
0000a644  lqr            r6, 0x1A580
0000a648  a              r32, r35, r26
0000a64c  a              r30, r32, r34
0000a650  a              r4, r30, r31
0000a654  brsl           lr, JobDmaLargeCmd
0000a658  hbrr           unk_A6A4, Et__StreamBuffer__DecompressCacheBuffer
0000a65c  lqr            r29, 0x1A580
0000a660  shl            r8, r92, r29
0000a664  brsl           r3, unk_A668
0000a668  ai             r3, r3, 8
0000a66c  bid            r3
0000a670  wrch           ch22, r8
0000a674  wrch           ch23, r91
0000a678  rdch           r2, ch24
0000a67c  brsl           r2, unk_A680
0000a680  ai             r2, r2, 8
0000a684  bie            r2
0000a688  lqr            r19, 0x1A5A0
0000a68c  lr             r3, r83
0000a690  ai             r82, r83, 0x2C
0000a694  ai             r84, r83, 0x1C
0000a698  ai             r93, r19, 1
0000a69c  stqr           r93, 0x1A5A0
0000a6a0  nop            r127
0000a6a4  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
0000a6a8  il             r25, 0x2C
0000a6ac  lqd            r4, 0x10(r83)
0000a6b0  il             r28, 0x1C
0000a6b4  lqd            r27, 0x20(r83)
0000a6b8  lqd            r6, 0x30(r83)
0000a6bc  lqd            r18, 0x20(r89)
0000a6c0  lqx            r24, r83, r25
0000a6c4  lqx            r88, r83, r28
0000a6c8  rotqby         r10, r4, r83
0000a6cc  rotqby         r80, r27, r83
0000a6d0  rotqby         r14, r6, r83
0000a6d4  rotqbyi        r11, r18, 0xA
0000a6d8  rotqby         r16, r24, r82
0000a6dc  rotqby         r33, r88, r84
0000a6e0  ori            r14, r14, 0x80
0000a6e4  lqd            r107, 0x30(r83)
0000a6e8  il             r65, 0x54
0000a6ec  cwd            r88, 0(r83)
0000a6f0  sf             r67, r80, r87
0000a6f4  ai             r60, r104, 0x54
0000a6f8  mpyh           r63, r10, r67
0000a6fc  mpyh           r64, r67, r10
0000a700  mpyu           r62, r10, r67
0000a704  shufb          r66, r14, r107, r88
0000a708  and            r87, r99, r11
0000a70c  a              r8, r80, r16
0000a710  clgt           r54, r80, r87
0000a714  lnop
0000a718  clgt           r55, r8, r87
0000a71c  stqd           r66, 0x30(r83)
0000a720  lqx            r58, r104, r65
0000a724  a              r61, r63, r64
0000a728  andc           r53, r55, r54
0000a72c  a              r81, r61, r62
0000a730  rotqby         r56, r58, r60
0000a734  a              r7, r33, r56
0000a738  lqx            r113, r7, r81
0000a73c  brnz           r53, unk_A9D8
0000a740  il             r78, 0x3C
0000a744  hbrr           unk_A7B4, Et__StreamBuffer__CompressCacheBuffer
0000a748  il             r77, 0xC
0000a74c  lnop
0000a750  ai             r76, r83, 0x3C
0000a754  lqx            r75, r83, r78
0000a758  ai             r74, r83, 0xC
0000a75c  lqx            r73, r83, r77
0000a760  andi           r59, r14, 0x40
0000a764  rotqby         r70, r75, r76
0000a768  rotqby         r72, r73, r74
0000a76c  lqd            r69, 0x10(r70)
0000a770  and            r71, r72, r101
0000a774  ceqi           r57, r71, 0
0000a778  nop            r127
0000a77c  rotqby         r68, r69, r70
0000a780  selb           r84, r68, r10, r57
0000a784  brz            r59, unk_A870
0000a788  il             r35, 0x28
0000a78c  lr             r3, r83
0000a790  ai             r34, r83, 0x28
0000a794  lnop
0000a798  il             r82, 0x1C
0000a79c  lqx            r32, r83, r35
0000a7a0  ai             r108, r83, 0x1C
0000a7a4  rotqby         r31, r32, r34
0000a7a8  sf             r6, r80, r31
0000a7ac  clgt           r29, r8, r31
0000a7b0  selb           r105, r16, r6, r29
0000a7b4  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
0000a7b8  il             r8, 4
0000a7bc  lqd            r19, 0x20(r83)
0000a7c0  mpyh           r27, r84, r105
0000a7c4  hbrr           unk_A814, JobDmaLargeCmd
0000a7c8  mpyh           r10, r105, r84
0000a7cc  lqx            r28, r83, r8
0000a7d0  mpyu           r80, r84, r105
0000a7d4  lqx            r93, r83, r82
0000a7d8  ai             r25, r83, 4
0000a7dc  lqr            r6, 0x1A590
0000a7e0  il             r7, 0x20
0000a7e4  rotqby         r4, r19, r83
0000a7e8  nop            r127
0000a7ec  rotqby         r17, r28, r25
0000a7f0  a              r14, r27, r10
0000a7f4  rotqby         r3, r93, r108
0000a7f8  mpyh           r18, r84, r4
0000a7fc  mpyh           r2, r4, r84
0000a800  mpyu           r11, r84, r4
0000a804  a              r5, r14, r80
0000a808  a              r24, r18, r2
0000a80c  a              r23, r24, r11
0000a810  a              r4, r23, r17
0000a814  brsl           lr, JobDmaLargeCmd
0000a818  lqr            r13, 0x1A590
0000a81c  shl            r9, r92, r13
0000a820  brsl           r3, unk_A824
0000a824  ai             r3, r3, 8
0000a828  bid            r3
0000a82c  wrch           ch22, r9
0000a830  wrch           ch23, r91
0000a834  rdch           r2, ch24
0000a838  brsl           r2, unk_A83C
0000a83c  ai             r2, r2, 8
0000a840  bie            r2
0000a844  lqr            r15, 0x1A5B0
0000a848  il             r12, 0x2C
0000a84c  lnop
0000a850  ai             r20, r83, 0x2C
0000a854  lqx            r79, r83, r12
0000a858  lqx            r21, r83, r82
0000a85c  ai             r22, r15, 1
0000a860  stqr           r22, 0x1A5B0
0000a864  rotqby         r16, r79, r20
0000a868  nop            r127
0000a86c  rotqby         r33, r21, r108
0000a870  il             r57, 0x24
0000a874  lqd            r54, 0x20(r83)
0000a878  ai             r66, r83, 0x24
0000a87c  lqd            r107, 0x30(r83)
0000a880  il             r59, 4
0000a884  lqx            r65, r83, r57
0000a888  il             r67, 0x100
0000a88c  lnop
0000a890  mpyh           r55, r84, r16
0000a894  lqx            r7, r83, r59
0000a898  mpyh           r63, r16, r84
0000a89c  mpyu           r60, r84, r16
0000a8a0  ai             r64, r83, 4
0000a8a4  shufb          r3, r67, r107, r88
0000a8a8  rotqby         r61, r65, r66
0000a8ac  rotqby         r49, r7, r64
0000a8b0  il             r7, 0x40
0000a8b4  stqd           r3, 0x30(r83)
0000a8b8  sf             r62, r61, r87
0000a8bc  lr             r3, r33
0000a8c0  a              r5, r55, r63
0000a8c4  lnop
0000a8c8  heqi           lr, r16, 0
0000a8cc  hbrr           unk_A914, unk_A8F0
0000a8d0  clz            r17, r16
0000a8d4  clz            r13, r62
0000a8d8  il             r14, 1
0000a8dc  fsmbi          r12, 0
0000a8e0  sf             r17, r13, r17
0000a8e4  lr             r56, r62
0000a8e8  shl            r14, r14, r17
0000a8ec  shl            r13, r16, r17
0000a8f0  or             r18, r12, r14
0000a8f4  rotqmbii       r14, r14, -1
0000a8f8  clgt           r15, r13, r56
0000a8fc  lnop
0000a900  sf             r17, r13, r56
0000a904  rotqmbii       r13, r13, -1
0000a908  selb           r12, r18, r12, r15
0000a90c  lnop
0000a910  selb           r56, r17, r56, r15
0000a914  brnz           r14, loc_A8F0
0000a918  a              r58, r61, r62
0000a91c  hbrr           unk_A94C, JobDmaLargeCmd
0000a920  a              r5, r5, r60
0000a924  sf             r81, r56, r58
0000a928  mpyh           r51, r84, r81
0000a92c  shufb          r53, r81, r54, r88
0000a930  mpyh           r52, r81, r84
0000a934  mpyu           r50, r84, r81
0000a938  stqd           r53, 0x20(r83)
0000a93c  lqr            r6, 0x1A580
0000a940  a              r41, r51, r52
0000a944  a              r48, r41, r50
0000a948  a              r4, r48, r49
0000a94c  brsl           lr, JobDmaLargeCmd
0000a950  hbrr           unk_A994, Et__StreamBuffer__DecompressCacheBuffer
0000a954  lqr            r46, 0x1A580
0000a958  shl            r36, r92, r46
0000a95c  brsl           r3, unk_A960
0000a960  ai             r3, r3, 8
0000a964  bid            r3
0000a968  wrch           ch22, r36
0000a96c  wrch           ch23, r91
0000a970  rdch           r2, ch24
0000a974  brsl           r2, unk_A978
0000a978  ai             r2, r2, 8
0000a97c  bie            r2
0000a980  lqr            r47, 0x1A5A0
0000a984  lr             r3, r83
0000a988  ai             r84, r83, 0x1C
0000a98c  ai             r45, r47, 1
0000a990  stqr           r45, 0x1A5A0
0000a994  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
0000a998  il             r44, 0x2C
0000a99c  lqd            r42, 0x10(r83)
0000a9a0  il             r43, 0x1C
0000a9a4  lqd            r40, 0x20(r83)
0000a9a8  ai             r37, r83, 0x2C
0000a9ac  lqd            r39, 0x30(r83)
0000a9b0  lqd            r38, 0x20(r89)
0000a9b4  lqx            r26, r83, r44
0000a9b8  lqx            r88, r83, r43
0000a9bc  rotqby         r10, r42, r83
0000a9c0  rotqby         r80, r40, r83
0000a9c4  rotqby         r14, r39, r83
0000a9c8  rotqbyi        r11, r38, 0xA
0000a9cc  rotqby         r16, r26, r37
0000a9d0  nop            r127
0000a9d4  rotqby         r33, r88, r84
0000a9d8  ori            r14, r14, 0x80
0000a9dc  lqd            r12, 0x30(r83)
0000a9e0  a              r108, r111, r83
0000a9e4  cwd            r88, 0(r83)
0000a9e8  il             r21, 0x54
0000a9ec  sf             r15, r80, r87
0000a9f0  ai             r75, r108, 0x54
0000a9f4  mpyh           r79, r10, r15
0000a9f8  mpyh           r20, r15, r10
0000a9fc  shufb          r22, r14, r12, r88
0000aa00  mpyu           r78, r10, r15
0000aa04  and            r87, r99, r11
0000aa08  a              r76, r80, r16
0000aa0c  lnop
0000aa10  clgt           r71, r80, r87
0000aa14  stqd           r22, 0x30(r83)
0000aa18  clgt           r72, r76, r87
0000aa1c  lqx            r74, r108, r21
0000aa20  a              r77, r79, r20
0000aa24  andc           r68, r72, r71
0000aa28  a              r69, r77, r78
0000aa2c  rotqby         r73, r74, r75
0000aa30  a              r70, r33, r73
0000aa34  lqx            r108, r70, r69
0000aa38  nop            r127
0000aa3c  brnz           r68, unk_ACD8
0000aa40  il             r93, 0x3C
0000aa44  hbrr           unk_AABC, Et__StreamBuffer__CompressCacheBuffer
0000aa48  il             r25, 0xC
0000aa4c  lnop
0000aa50  ai             r28, r83, 0x3C
0000aa54  lqx            r4, r83, r93
0000aa58  ai             r27, r83, 0xC
0000aa5c  lqx            r2, r83, r25
0000aa60  andi           r82, r14, 0x40
0000aa64  rotqby         r17, r4, r28
0000aa68  rotqby         r18, r2, r27
0000aa6c  lqd            r23, 0x10(r17)
0000aa70  and            r24, r18, r101
0000aa74  ceqi           r9, r24, 0
0000aa78  nop            r127
0000aa7c  rotqby         r13, r23, r17
0000aa80  selb           r84, r13, r10, r9
0000aa84  brz            r82, unk_AB78
0000aa88  il             r52, 0x28
0000aa8c  lr             r3, r83
0000aa90  ai             r51, r83, 0x28
0000aa94  lnop
0000aa98  a              r49, r80, r16
0000aa9c  lqx            r50, r83, r52
0000aaa0  il             r81, 0x1C
0000aaa4  ai             r107, r83, 0x1C
0000aaa8  rotqby         r41, r50, r51
0000aaac  sf             r46, r80, r41
0000aab0  clgt           r48, r49, r41
0000aab4  lnop
0000aab8  selb           r80, r16, r46, r48
0000aabc  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
0000aac0  il             r36, 4
0000aac4  lqd            r47, 0x20(r83)
0000aac8  mpyh           r40, r84, r80
0000aacc  hbrr           unk_AB1C, JobDmaLargeCmd
0000aad0  mpyh           r10, r80, r84
0000aad4  lqx            r43, r83, r36
0000aad8  mpyu           r39, r84, r80
0000aadc  lqx            r45, r83, r81
0000aae0  ai             r44, r83, 4
0000aae4  lqr            r6, 0x1A590
0000aae8  il             r7, 0x20
0000aaec  rotqby         r42, r47, r83
0000aaf0  rotqby         r35, r43, r44
0000aaf4  a              r14, r40, r10
0000aaf8  mpyh           r11, r84, r42
0000aafc  rotqby         r3, r45, r107
0000ab00  mpyh           r38, r42, r84
0000ab04  mpyu           r37, r84, r42
0000ab08  a              r5, r14, r39
0000ab0c  a              r26, r11, r38
0000ab10  a              r34, r26, r37
0000ab14  lnop
0000ab18  a              r4, r34, r35
0000ab1c  brsl           lr, JobDmaLargeCmd
0000ab20  lqr            r32, 0x1A590
0000ab24  shl            r31, r92, r32
0000ab28  brsl           r3, unk_AB2C
0000ab2c  ai             r3, r3, 8
0000ab30  bid            r3
0000ab34  wrch           ch22, r31
0000ab38  wrch           ch23, r91
0000ab3c  rdch           r2, ch24
0000ab40  brsl           r2, unk_AB44
0000ab44  ai             r2, r2, 8
0000ab48  bie            r2
0000ab4c  lqr            r29, 0x1A5B0
0000ab50  il             r30, 0x2C
0000ab54  lnop
0000ab58  ai             r19, r83, 0x2C
0000ab5c  lqx            r105, r83, r30
0000ab60  lqx            r8, r83, r81
0000ab64  ai             r6, r29, 1
0000ab68  stqr           r6, 0x1A5B0
0000ab6c  rotqby         r16, r105, r19
0000ab70  nop            r127
0000ab74  rotqby         r33, r8, r107
0000ab78  il             r9, 0x24
0000ab7c  lqd            r15, 0x30(r83)
0000ab80  ai             r22, r83, 0x24
0000ab84  lqd            r70, 0x20(r83)
0000ab88  il             r12, 0x100
0000ab8c  lqx            r21, r83, r9
0000ab90  il             r82, 4
0000ab94  mpyh           r77, r84, r16
0000ab98  mpyh           r78, r16, r84
0000ab9c  lqx            r79, r83, r82
0000aba0  mpyu           r75, r84, r16
0000aba4  shufb          r3, r12, r15, r88
0000aba8  ai             r20, r83, 4
0000abac  lnop
0000abb0  il             r7, 0x40
0000abb4  rotqby         r72, r21, r22
0000abb8  stqd           r3, 0x30(r83)
0000abbc  rotqby         r65, r79, r20
0000abc0  sf             r76, r72, r87
0000abc4  lr             r3, r33
0000abc8  a              r74, r77, r78
0000abcc  lnop
0000abd0  heqi           lr, r16, 0
0000abd4  hbrr           unk_AC1C, unk_ABF8
0000abd8  clz            r14, r16
0000abdc  clz            r19, r76
0000abe0  il             r8, 1
0000abe4  fsmbi          r12, 0
0000abe8  sf             r14, r19, r14
0000abec  lr             r71, r76
0000abf0  shl            r8, r8, r14
0000abf4  shl            r19, r16, r14
0000abf8  or             r15, r12, r8
0000abfc  rotqmbii       r8, r8, -1
0000ac00  clgt           r13, r19, r71
0000ac04  lnop
0000ac08  sf             r14, r19, r71
0000ac0c  rotqmbii       r19, r19, -1
0000ac10  selb           r12, r15, r12, r13
0000ac14  lnop
0000ac18  selb           r71, r14, r71, r13
0000ac1c  brnz           r8, loc_ABF8
0000ac20  a              r73, r72, r76
0000ac24  hbrr           unk_AC54, JobDmaLargeCmd
0000ac28  a              r5, r74, r75
0000ac2c  sf             r69, r71, r73
0000ac30  mpyh           r59, r84, r69
0000ac34  shufb          r68, r69, r70, r88
0000ac38  mpyh           r57, r69, r84
0000ac3c  mpyu           r67, r84, r69
0000ac40  stqd           r68, 0x20(r83)
0000ac44  lqr            r6, 0x1A580
0000ac48  a              r66, r59, r57
0000ac4c  a              r64, r66, r67
0000ac50  a              r4, r64, r65
0000ac54  brsl           lr, JobDmaLargeCmd
0000ac58  hbrr           unk_AC9C, Et__StreamBuffer__DecompressCacheBuffer
0000ac5c  lqr            r7, 0x1A580
0000ac60  shl            r63, r92, r7
0000ac64  brsl           r3, unk_AC68
0000ac68  ai             r3, r3, 8
0000ac6c  bid            r3
0000ac70  wrch           ch22, r63
0000ac74  wrch           ch23, r91
0000ac78  rdch           r2, ch24
0000ac7c  brsl           r2, unk_AC80
0000ac80  ai             r2, r2, 8
0000ac84  bie            r2
0000ac88  lqr            r55, 0x1A5A0
0000ac8c  lr             r3, r83
0000ac90  ai             r84, r83, 0x1C
0000ac94  ai             r62, r55, 1
0000ac98  stqr           r62, 0x1A5A0
0000ac9c  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
0000aca0  il             r61, 0x2C
0000aca4  lqd            r5, 0x10(r83)
0000aca8  il             r60, 0x1C
0000acac  lqd            r58, 0x20(r83)
0000acb0  ai             r54, r83, 0x2C
0000acb4  lqd            r56, 0x30(r83)
0000acb8  lqx            r53, r83, r61
0000acbc  lqx            r88, r83, r60
0000acc0  rotqby         r10, r5, r83
0000acc4  rotqby         r80, r58, r83
0000acc8  rotqby         r14, r56, r83
0000accc  rotqby         r16, r53, r54
0000acd0  nop            r127
0000acd4  rotqby         r33, r88, r84
0000acd8  ori            r14, r14, 0x80
0000acdc  lqd            r29, 0x30(r83)
0000ace0  a              r8, r112, r83
0000ace4  cwd            r88, 0(r83)
0000ace8  il             r19, 0x54
0000acec  sf             r6, r80, r87
0000acf0  ai             r28, r8, 0x54
0000acf4  mpyh           r93, r10, r6
0000acf8  mpyh           r105, r6, r10
0000acfc  shufb          r107, r14, r29, r88
0000ad00  mpyu           r25, r10, r6
0000ad04  a              r12, r80, r16
0000ad08  stqd           r107, 0x30(r83)
0000ad0c  lqd            r87, 0x20(r89)
0000ad10  lqx            r27, r8, r19
0000ad14  a              r4, r93, r105
0000ad18  a              r24, r4, r25
0000ad1c  rotqbyi        r11, r87, 0xC
0000ad20  rotqby         r2, r27, r28
0000ad24  and            r87, r99, r11
0000ad28  a              r18, r33, r2
0000ad2c  clgt           r17, r12, r87
0000ad30  clgt           r23, r80, r87
0000ad34  lqx            r107, r18, r24
0000ad38  andc           r13, r17, r23
0000ad3c  brnz           r13, unk_AFD0
0000ad40  il             r43, 0x3C
0000ad44  hbrr           unk_ADB4, Et__StreamBuffer__CompressCacheBuffer
0000ad48  il             r42, 0xC
0000ad4c  lnop
0000ad50  ai             r40, r83, 0x3C
0000ad54  lqx            r39, r83, r43
0000ad58  ai             r38, r83, 0xC
0000ad5c  lqx            r37, r83, r42
0000ad60  andi           r30, r14, 0x40
0000ad64  rotqby         r34, r39, r40
0000ad68  rotqby         r26, r37, r38
0000ad6c  lqd            r32, 0x10(r34)
0000ad70  and            r35, r26, r101
0000ad74  ceqi           r81, r35, 0
0000ad78  nop            r127
0000ad7c  rotqby         r31, r32, r34
0000ad80  selb           r84, r31, r10, r81
0000ad84  brz            r30, unk_AE70
0000ad88  il             r57, 0x28
0000ad8c  lr             r3, r83
0000ad90  ai             r59, r83, 0x28
0000ad94  lnop
0000ad98  il             r93, 0x1C
0000ad9c  lqx            r67, r83, r57
0000ada0  ai             r82, r83, 0x1C
0000ada4  rotqby         r66, r67, r59
0000ada8  sf             r7, r80, r66
0000adac  clgt           r64, r12, r66
0000adb0  selb           r105, r16, r7, r64
0000adb4  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
0000adb8  il             r63, 4
0000adbc  lqd            r55, 0x20(r83)
0000adc0  mpyh           r58, r84, r105
0000adc4  hbrr           unk_AE14, JobDmaLargeCmd
0000adc8  mpyh           r10, r105, r84
0000adcc  lqx            r60, r83, r63
0000add0  mpyu           r80, r84, r105
0000add4  lqx            r62, r83, r93
0000add8  ai             r61, r83, 4
0000addc  lqr            r6, 0x1A590
0000ade0  il             r7, 0x20
0000ade4  rotqby         r5, r55, r83
0000ade8  nop            r127
0000adec  rotqby         r51, r60, r61
0000adf0  a              r56, r58, r10
0000adf4  rotqby         r3, r62, r82
0000adf8  mpyh           r54, r84, r5
0000adfc  mpyh           r14, r5, r84
0000ae00  mpyu           r53, r84, r5
0000ae04  a              r5, r56, r80
0000ae08  a              r52, r54, r14
0000ae0c  a              r50, r52, r53
0000ae10  a              r4, r50, r51
0000ae14  brsl           lr, JobDmaLargeCmd
0000ae18  lqr            r41, 0x1A590
0000ae1c  shl            r49, r92, r41
0000ae20  brsl           r3, unk_AE24
0000ae24  ai             r3, r3, 8
0000ae28  bid            r3
0000ae2c  wrch           ch22, r49
0000ae30  wrch           ch23, r91
0000ae34  rdch           r2, ch24
0000ae38  brsl           r2, unk_AE3C
0000ae3c  ai             r2, r2, 8
0000ae40  bie            r2
0000ae44  lqr            r46, 0x1A5B0
0000ae48  il             r48, 0x2C
0000ae4c  lnop
0000ae50  ai             r45, r83, 0x2C
0000ae54  lqx            r44, r83, r48
0000ae58  lqx            r47, r83, r93
0000ae5c  ai             r36, r46, 1
0000ae60  stqr           r36, 0x1A5B0
0000ae64  rotqby         r16, r44, r45
0000ae68  nop            r127
0000ae6c  rotqby         r33, r47, r82
0000ae70  il             r34, 0x24
0000ae74  lqd            r24, 0x20(r83)
0000ae78  ai             r30, r83, 0x24
0000ae7c  lqd            r81, 0x30(r83)
0000ae80  mpyh           r19, r84, r16
0000ae84  lqx            r29, r83, r34
0000ae88  mpyh           r8, r16, r84
0000ae8c  il             r32, 4
0000ae90  il             r31, 0x100
0000ae94  lqx            r9, r83, r32
0000ae98  mpyu           r25, r84, r16
0000ae9c  shufb          r3, r31, r81, r88
0000aea0  ai             r6, r83, 4
0000aea4  rotqby         r4, r29, r30
0000aea8  il             r7, 0x40
0000aeac  a              r28, r19, r8
0000aeb0  stqd           r3, 0x30(r83)
0000aeb4  sf             r2, r4, r87
0000aeb8  lr             r3, r33
0000aebc  rotqby         r21, r9, r6
0000aec0  heqi           lr, r16, 0
0000aec4  hbrr           unk_AF0C, unk_AEE8
0000aec8  clz            r8, r16
0000aecc  clz            r17, r2
0000aed0  il             r18, 1
0000aed4  fsmbi          r12, 0
0000aed8  sf             r8, r17, r8
0000aedc  lr             r27, r2
0000aee0  shl            r18, r18, r8
0000aee4  shl            r17, r16, r8
0000aee8  or             r13, r12, r18
0000aeec  rotqmbii       r18, r18, -1
0000aef0  clgt           r19, r17, r27
0000aef4  lnop
0000aef8  sf             r8, r17, r27
0000aefc  rotqmbii       r17, r17, -1
0000af00  selb           r12, r13, r12, r19
0000af04  lnop
0000af08  selb           r27, r8, r27, r19
0000af0c  brnz           r18, loc_AEE8
0000af10  a              r5, r28, r25
0000af14  hbrr           unk_AF44, JobDmaLargeCmd
0000af18  a              r18, r4, r2
0000af1c  sf             r17, r27, r18
0000af20  mpyh           r12, r84, r17
0000af24  shufb          r23, r17, r24, r88
0000af28  mpyh           r13, r17, r84
0000af2c  mpyu           r15, r84, r17
0000af30  stqd           r23, 0x20(r83)
0000af34  lqr            r6, 0x1A580
0000af38  a              r22, r12, r13
0000af3c  a              r20, r22, r15
0000af40  a              r4, r20, r21
0000af44  brsl           lr, JobDmaLargeCmd
0000af48  hbrr           unk_AF8C, Et__StreamBuffer__DecompressCacheBuffer
0000af4c  lqr            r79, 0x1A580
0000af50  shl            r78, r92, r79
0000af54  brsl           r3, unk_AF58
0000af58  ai             r3, r3, 8
0000af5c  bid            r3
0000af60  wrch           ch22, r78
0000af64  wrch           ch23, r91
0000af68  rdch           r2, ch24
0000af6c  brsl           r2, unk_AF70
0000af70  ai             r2, r2, 8
0000af74  bie            r2
0000af78  lqr            r77, 0x1A5A0
0000af7c  lr             r3, r83
0000af80  ai             r84, r83, 0x1C
0000af84  ai             r76, r77, 1
0000af88  stqr           r76, 0x1A5A0
0000af8c  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
0000af90  il             r72, 0x2C
0000af94  lqd            r74, 0x10(r83)
0000af98  il             r75, 0x1C
0000af9c  lqd            r73, 0x20(r83)
0000afa0  ai             r69, r83, 0x2C
0000afa4  lqd            r71, 0x30(r83)
0000afa8  lqd            r70, 0x20(r89)
0000afac  lqx            r68, r83, r72
0000afb0  lqx            r88, r83, r75
0000afb4  rotqby         r10, r74, r83
0000afb8  rotqby         r80, r73, r83
0000afbc  rotqby         r14, r71, r83
0000afc0  rotqbyi        r11, r70, 0xC
0000afc4  rotqby         r16, r68, r69
0000afc8  nop            r127
0000afcc  rotqby         r33, r88, r84
0000afd0  ori            r14, r14, 0x80
0000afd4  lqd            r48, 0x30(r83)
0000afd8  il             r36, 0x54
0000afdc  cwd            r88, 0(r83)
0000afe0  sf             r93, r80, r87
0000afe4  ai             r43, r104, 0x54
0000afe8  mpyh           r47, r10, r93
0000afec  mpyh           r82, r93, r10
0000aff0  mpyu           r45, r10, r93
0000aff4  shufb          r46, r14, r48, r88
0000aff8  and            r87, r99, r11
0000affc  a              r8, r80, r16
0000b000  clgt           r38, r80, r87
0000b004  lnop
0000b008  clgt           r39, r8, r87
0000b00c  stqd           r46, 0x30(r83)
0000b010  lqx            r42, r104, r36
0000b014  a              r44, r47, r82
0000b018  andc           r35, r39, r38
0000b01c  a              r26, r44, r45
0000b020  rotqby         r40, r42, r43
0000b024  a              r37, r33, r40
0000b028  lqx            r105, r37, r26
0000b02c  brnz           r35, unk_B2C8
0000b030  il             r62, 0x3C
0000b034  hbrr           unk_B0A4, Et__StreamBuffer__CompressCacheBuffer
0000b038  il             r61, 0xC
0000b03c  lnop
0000b040  ai             r5, r83, 0x3C
0000b044  lqx            r60, r83, r62
0000b048  ai             r58, r83, 0xC
0000b04c  lqx            r56, r83, r61
0000b050  andi           r49, r14, 0x40
0000b054  rotqby         r52, r60, r5
0000b058  rotqby         r54, r56, r58
0000b05c  lqd            r51, 0x10(r52)
0000b060  and            r53, r54, r101
0000b064  ceqi           r41, r53, 0
0000b068  nop            r127
0000b06c  rotqby         r50, r51, r52
0000b070  selb           r84, r50, r10, r41
0000b074  brz            r49, unk_B160
0000b078  il             r13, 0x28
0000b07c  lr             r3, r83
0000b080  ai             r12, r83, 0x28
0000b084  lnop
0000b088  il             r81, 0x1C
0000b08c  lqx            r15, r83, r13
0000b090  ai             r82, r83, 0x1C
0000b094  rotqby         r22, r15, r12
0000b098  sf             r79, r80, r22
0000b09c  clgt           r20, r8, r22
0000b0a0  selb           r93, r16, r79, r20
0000b0a4  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
0000b0a8  il             r78, 4
0000b0ac  lqd            r77, 0x20(r83)
0000b0b0  mpyh           r73, r84, r93
0000b0b4  hbrr           unk_B104, JobDmaLargeCmd
0000b0b8  mpyh           r10, r93, r84
0000b0bc  lqx            r75, r83, r78
0000b0c0  mpyu           r80, r84, r93
0000b0c4  lqx            r76, r83, r81
0000b0c8  ai             r72, r83, 4
0000b0cc  lqr            r6, 0x1A590
0000b0d0  il             r7, 0x20
0000b0d4  rotqby         r74, r77, r83
0000b0d8  nop            r127
0000b0dc  rotqby         r68, r75, r72
0000b0e0  a              r71, r73, r10
0000b0e4  rotqby         r3, r76, r82
0000b0e8  mpyh           r70, r84, r74
0000b0ec  mpyh           r14, r74, r84
0000b0f0  mpyu           r11, r84, r74
0000b0f4  a              r5, r71, r80
0000b0f8  a              r69, r70, r14
0000b0fc  a              r57, r69, r11
0000b100  a              r4, r57, r68
0000b104  brsl           lr, JobDmaLargeCmd
0000b108  lqr            r59, 0x1A590
0000b10c  shl            r67, r92, r59
0000b110  brsl           r3, unk_B114
0000b114  ai             r3, r3, 8
0000b118  bid            r3
0000b11c  wrch           ch22, r67
0000b120  wrch           ch23, r91
0000b124  rdch           r2, ch24
0000b128  brsl           r2, unk_B12C
0000b12c  ai             r2, r2, 8
0000b130  bie            r2
0000b134  lqr            r65, 0x1A5B0
0000b138  il             r66, 0x2C
0000b13c  lnop
0000b140  ai             r63, r83, 0x2C
0000b144  lqx            r55, r83, r66
0000b148  lqx            r7, r83, r81
0000b14c  ai             r64, r65, 1
0000b150  stqr           r64, 0x1A5B0
0000b154  rotqby         r16, r55, r63
0000b158  nop            r127
0000b15c  rotqby         r33, r7, r82
0000b160  il             r52, 0x24
0000b164  lqd            r37, 0x20(r83)
0000b168  ai             r49, r83, 0x24
0000b16c  lqd            r41, 0x30(r83)
0000b170  il             r51, 4
0000b174  lqx            r48, r83, r52
0000b178  il             r50, 0x100
0000b17c  lnop
0000b180  mpyh           r39, r84, r16
0000b184  lqx            r36, r83, r51
0000b188  mpyh           r47, r16, r84
0000b18c  mpyu           r43, r84, r16
0000b190  ai             r46, r83, 4
0000b194  shufb          r3, r50, r41, r88
0000b198  il             r7, 0x40
0000b19c  rotqby         r44, r48, r49
0000b1a0  rotqby         r30, r36, r46
0000b1a4  stqd           r3, 0x30(r83)
0000b1a8  sf             r45, r44, r87
0000b1ac  lr             r3, r33
0000b1b0  a              r42, r39, r47
0000b1b4  lnop
0000b1b8  heqi           lr, r16, 0
0000b1bc  hbrr           unk_B204, unk_B1E0
0000b1c0  clz            r18, r16
0000b1c4  clz            r14, r45
0000b1c8  il             r15, 1
0000b1cc  fsmbi          r12, 0
0000b1d0  sf             r18, r14, r18
0000b1d4  lr             r38, r45
0000b1d8  shl            r15, r15, r18
0000b1dc  shl            r14, r16, r18
0000b1e0  or             r19, r12, r15
0000b1e4  rotqmbii       r15, r15, -1
0000b1e8  clgt           r17, r14, r38
0000b1ec  lnop
0000b1f0  sf             r18, r14, r38
0000b1f4  rotqmbii       r14, r14, -1
0000b1f8  selb           r12, r19, r12, r17
0000b1fc  lnop
0000b200  selb           r38, r18, r38, r17
0000b204  brnz           r15, loc_B1E0
0000b208  a              r40, r44, r45
0000b20c  hbrr           unk_B23C, JobDmaLargeCmd
0000b210  a              r5, r42, r43
0000b214  sf             r26, r38, r40
0000b218  mpyh           r34, r84, r26
0000b21c  shufb          r6, r26, r37, r88
0000b220  mpyh           r35, r26, r84
0000b224  mpyu           r32, r84, r26
0000b228  stqd           r6, 0x20(r83)
0000b22c  lqr            r6, 0x1A580
0000b230  a              r31, r34, r35
0000b234  a              r29, r31, r32
0000b238  a              r4, r29, r30
0000b23c  brsl           lr, JobDmaLargeCmd
0000b240  hbrr           unk_B284, Et__StreamBuffer__DecompressCacheBuffer
0000b244  lqr            r9, 0x1A580
0000b248  shl            r8, r92, r9
0000b24c  brsl           r3, unk_B250
0000b250  ai             r3, r3, 8
0000b254  bid            r3
0000b258  wrch           ch22, r8
0000b25c  wrch           ch23, r91
0000b260  rdch           r2, ch24
0000b264  brsl           r2, unk_B268
0000b268  ai             r2, r2, 8
0000b26c  bie            r2
0000b270  lqr            r19, 0x1A5A0
0000b274  lr             r3, r83
0000b278  ai             r84, r83, 0x1C
0000b27c  ai             r2, r19, 1
0000b280  stqr           r2, 0x1A5A0
0000b284  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
0000b288  il             r4, 0x2C
0000b28c  lqd            r28, 0x10(r83)
0000b290  il             r25, 0x1C
0000b294  lqd            r18, 0x20(r83)
0000b298  ai             r17, r83, 0x2C
0000b29c  lqd            r27, 0x30(r83)
0000b2a0  lqd            r24, 0x20(r89)
0000b2a4  lqx            r23, r83, r4
0000b2a8  lqx            r88, r83, r25
0000b2ac  rotqby         r10, r28, r83
0000b2b0  rotqby         r80, r18, r83
0000b2b4  rotqby         r14, r27, r83
0000b2b8  rotqbyi        r11, r24, 0xC
0000b2bc  rotqby         r16, r23, r17
0000b2c0  nop            r127
0000b2c4  rotqby         r33, r88, r84
0000b2c8  ori            r14, r14, 0x80
0000b2cc  lqd            r59, 0x30(r83)
0000b2d0  a              r66, r111, r83
0000b2d4  cwd            r88, 0(r83)
0000b2d8  il             r65, 0x54
0000b2dc  sf             r67, r80, r87
0000b2e0  ai             r55, r66, 0x54
0000b2e4  mpyh           r64, r10, r67
0000b2e8  mpyh           r7, r67, r10
0000b2ec  shufb          r81, r14, r59, r88
0000b2f0  mpyu           r82, r10, r67
0000b2f4  and            r87, r99, r11
0000b2f8  a              r63, r80, r16
0000b2fc  lnop
0000b300  clgt           r58, r80, r87
0000b304  stqd           r81, 0x30(r83)
0000b308  clgt           r60, r63, r87
0000b30c  lqx            r62, r66, r65
0000b310  a              r5, r64, r7
0000b314  andc           r53, r60, r58
0000b318  a              r54, r5, r82
0000b31c  rotqby         r61, r62, r55
0000b320  a              r56, r33, r61
0000b324  lqx            r93, r56, r54
0000b328  nop            r127
0000b32c  brnz           r53, unk_B5B8
0000b330  il             r79, 0x3C
0000b334  hbrr           unk_B3AC, Et__StreamBuffer__CompressCacheBuffer
0000b338  il             r78, 0xC
0000b33c  lnop
0000b340  ai             r77, r83, 0x3C
0000b344  lqx            r76, r83, r79
0000b348  ai             r72, r83, 0xC
0000b34c  lqx            r75, r83, r78
0000b350  andi           r57, r14, 0x40
0000b354  rotqby         r71, r76, r77
0000b358  rotqby         r74, r75, r72
0000b35c  lqd            r70, 0x10(r71)
0000b360  and            r73, r74, r101
0000b364  ceqi           r68, r73, 0
0000b368  nop            r127
0000b36c  rotqby         r69, r70, r71
0000b370  selb           r84, r69, r10, r68
0000b374  brz            r57, unk_B468
0000b378  il             r37, 0x28
0000b37c  lr             r3, r83
0000b380  ai             r6, r83, 0x28
0000b384  lnop
0000b388  a              r34, r80, r16
0000b38c  lqx            r26, r83, r37
0000b390  il             r81, 0x1C
0000b394  ai             r82, r83, 0x1C
0000b398  rotqby         r35, r26, r6
0000b39c  sf             r31, r80, r35
0000b3a0  clgt           r32, r34, r35
0000b3a4  lnop
0000b3a8  selb           r80, r16, r31, r32
0000b3ac  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
0000b3b0  il             r30, 4
0000b3b4  lqd            r8, 0x20(r83)
0000b3b8  mpyh           r4, r84, r80
0000b3bc  hbrr           unk_B40C, JobDmaLargeCmd
0000b3c0  mpyh           r10, r80, r84
0000b3c4  lqx            r9, r83, r30
0000b3c8  mpyu           r80, r84, r80
0000b3cc  lqx            r29, r83, r81
0000b3d0  ai             r2, r83, 4
0000b3d4  lqr            r6, 0x1A590
0000b3d8  il             r7, 0x20
0000b3dc  rotqby         r19, r8, r83
0000b3e0  rotqby         r24, r9, r2
0000b3e4  a              r25, r4, r10
0000b3e8  mpyh           r18, r84, r19
0000b3ec  rotqby         r3, r29, r82
0000b3f0  mpyh           r28, r19, r84
0000b3f4  mpyu           r27, r84, r19
0000b3f8  a              r5, r25, r80
0000b3fc  a              r14, r18, r28
0000b400  a              r11, r14, r27
0000b404  lnop
0000b408  a              r4, r11, r24
0000b40c  brsl           lr, JobDmaLargeCmd
0000b410  lqr            r17, 0x1A590
0000b414  shl            r23, r92, r17
0000b418  brsl           r3, unk_B41C
0000b41c  ai             r3, r3, 8
0000b420  bid            r3
0000b424  wrch           ch22, r23
0000b428  wrch           ch23, r91
0000b42c  rdch           r2, ch24
0000b430  brsl           r2, unk_B434
0000b434  ai             r2, r2, 8
0000b438  bie            r2
0000b43c  lqr            r12, 0x1A5B0
0000b440  il             r13, 0x2C
0000b444  lnop
0000b448  ai             r21, r83, 0x2C
0000b44c  lqx            r20, r83, r13
0000b450  lqx            r22, r83, r81
0000b454  ai             r15, r12, 1
0000b458  stqr           r15, 0x1A5B0
0000b45c  rotqby         r16, r20, r21
0000b460  nop            r127
0000b464  rotqby         r33, r22, r82
0000b468  il             r57, 0x24
0000b46c  lqd            r53, 0x20(r83)
0000b470  ai             r65, r83, 0x24
0000b474  lqd            r66, 0x30(r83)
0000b478  il             r59, 4
0000b47c  lqx            r7, r83, r57
0000b480  il             r67, 0x100
0000b484  lnop
0000b488  mpyh           r60, r84, r16
0000b48c  lqx            r5, r83, r59
0000b490  mpyh           r63, r16, r84
0000b494  mpyu           r61, r84, r16
0000b498  ai             r64, r83, 4
0000b49c  shufb          r3, r67, r66, r88
0000b4a0  rotqby         r62, r7, r65
0000b4a4  il             r7, 0x40
0000b4a8  rotqby         r46, r5, r64
0000b4ac  stqd           r3, 0x30(r83)
0000b4b0  sf             r55, r62, r87
0000b4b4  lr             r3, r33
0000b4b8  a              r58, r60, r63
0000b4bc  lnop
0000b4c0  heqi           lr, r16, 0
0000b4c4  hbrr           unk_B50C, unk_B4E8
0000b4c8  clz            r15, r16
0000b4cc  clz            r8, r55
0000b4d0  il             r13, 1
0000b4d4  fsmbi          r12, 0
0000b4d8  sf             r15, r8, r15
0000b4dc  lr             r54, r55
0000b4e0  shl            r13, r13, r15
0000b4e4  shl            r8, r16, r15
0000b4e8  or             r17, r12, r13
0000b4ec  rotqmbii       r13, r13, -1
0000b4f0  clgt           r14, r8, r54
0000b4f4  lnop
0000b4f8  sf             r15, r8, r54
0000b4fc  rotqmbii       r8, r8, -1
0000b500  selb           r12, r17, r12, r14
0000b504  lnop
0000b508  selb           r54, r15, r54, r14
0000b50c  brnz           r13, loc_B4E8
0000b510  a              r56, r62, r55
0000b514  hbrr           unk_B544, JobDmaLargeCmd
0000b518  a              r5, r58, r61
0000b51c  sf             r52, r54, r56
0000b520  mpyh           r41, r84, r52
0000b524  shufb          r51, r52, r53, r88
0000b528  mpyh           r50, r52, r84
0000b52c  mpyu           r49, r84, r52
0000b530  stqd           r51, 0x20(r83)
0000b534  lqr            r6, 0x1A580
0000b538  a              r48, r41, r50
0000b53c  a              r36, r48, r49
0000b540  a              r4, r36, r46
0000b544  brsl           lr, JobDmaLargeCmd
0000b548  hbrr           unk_B58C, Et__StreamBuffer__DecompressCacheBuffer
0000b54c  lqr            r47, 0x1A580
0000b550  shl            r39, r92, r47
0000b554  brsl           r3, unk_B558
0000b558  ai             r3, r3, 8
0000b55c  bid            r3
0000b560  wrch           ch22, r39
0000b564  wrch           ch23, r91
0000b568  rdch           r2, ch24
0000b56c  brsl           r2, unk_B570
0000b570  ai             r2, r2, 8
0000b574  bie            r2
0000b578  lqr            r45, 0x1A5A0
0000b57c  lr             r3, r83
0000b580  ai             r84, r83, 0x1C
0000b584  ai             r44, r45, 1
0000b588  stqr           r44, 0x1A5A0
0000b58c  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
0000b590  il             r43, 0x1C
0000b594  lqd            r42, 0x10(r83)
0000b598  lqd            r40, 0x20(r83)
0000b59c  lqd            r38, 0x30(r83)
0000b5a0  lqx            r88, r83, r43
0000b5a4  rotqby         r10, r42, r83
0000b5a8  rotqby         r80, r40, r83
0000b5ac  rotqby         r14, r38, r83
0000b5b0  nop            r127
0000b5b4  rotqby         r33, r88, r84
0000b5b8  ori            r88, r14, 0x80
0000b5bc  lqd            r37, 0x30(r83)
0000b5c0  a              r32, r112, r83
0000b5c4  cwd            r84, 0(r83)
0000b5c8  il             r82, 0x54
0000b5cc  fsmbi          r46, 0
0000b5d0  sf             r31, r80, r87
0000b5d4  lqr            r42, xmmword_19A80
0000b5d8  ilhu           r34, 0x19
0000b5dc  cwd            r81, 0(sp)
0000b5e0  mpyh           r35, r31, r10
0000b5e4  cwd            r28, 0xC(sp)
0000b5e8  mpyh           r9, r10, r31
0000b5ec  shufb          r27, r88, r37, r84
0000b5f0  iohl           r34, 0x660D
0000b5f4  mpyu           r17, r31, r10
0000b5f8  mpyh           r23, r106, r34
0000b5fc  lnop
0000b600  mpyh           r11, r34, r106
0000b604  stqd           r27, 0x30(r83)
0000b608  ai             r2, r32, 0x54
0000b60c  lqx            r29, r32, r82
0000b610  mpyu           r22, r106, r34
0000b614  lqd            r26, 0x10(r89)
0000b618  a              r19, r35, r9
0000b61c  lqd            r79, 0(r89)
0000b620  ilhu           r35, 0x3C6E
0000b624  lqd            r74, 0x20(r89)
0000b628  a              r12, r19, r17
0000b62c  lqd            r78, 0x40(r98)
0000b630  fs             r71, r93, r100
0000b634  lqd            r73, 0x30(r98)
0000b638  a              r16, r23, r11
0000b63c  rotqby         r25, r29, r2
0000b640  iohl           r35, 0xF35F
0000b644  shufb          r8, r26, r26, r96
0000b648  a              r77, r16, r22
0000b64c  rotqbyi        r4, r26, 4
0000b650  fs             r87, r108, r100
0000b654  shufb          r66, r79, r79, r96
0000b658  a              r13, r33, r25
0000b65c  rotqbyi        r20, r79, 4
0000b660  a              r57, r77, r35
0000b664  shufb          r64, r8, r8, r96
0000b668  selb           r108, r115, r106, r114
0000b66c  lqx            r72, r13, r12
0000b670  mpyh           r93, r57, r34
0000b674  shufb          r18, r4, r4, r96
0000b678  mpyh           r68, r34, r57
0000b67c  shufb          r62, r20, r20, r96
0000b680  mpyu           r89, r57, r34
0000b684  rotqbyi        r76, r79, 8
0000b688  selb           r59, r115, r57, r114
0000b68c  rotqbyi        r10, r79, 0xC
0000b690  fma            r106, r71, r64, r100
0000b694  shufb          r56, r18, r18, r96
0000b698  fs             r69, r72, r95
0000b69c  shufb          r32, r78, r78, r96
0000b6a0  fs             r7, r107, r95
0000b6a4  shufb          r41, r76, r76, r96
0000b6a8  fs             r5, r105, r102
0000b6ac  shufb          r80, r10, r10, r96
0000b6b0  a              r3, r93, r68
0000b6b4  lqd            r75, 0x60(r98)
0000b6b8  fs             r63, r108, r109
0000b6bc  rotqbyi        r39, r73, 8
0000b6c0  fma            r65, r87, r56, r106
0000b6c4  rotqbyi        r14, r73, 0xC
0000b6c8  fma            r67, r69, r64, r95
0000b6cc  rotqbyi        r45, r74, 4
0000b6d0  a              r24, r3, r89
0000b6d4  lqd            r31, 0x10(r90)
0000b6d8  fs             r60, r59, r109
0000b6dc  lqd            r82, 0x30(r90)
0000b6e0  a              r24, r24, r35
0000b6e4  rotqbyi        r33, r75, 8
0000b6e8  fs             r15, r113, r102
0000b6ec  rotqbyi        r36, r75, 0xC
0000b6f0  fma            r54, r5, r64, r102
0000b6f4  rotqbyi        r49, r75, 4
0000b6f8  fma            r58, r7, r56, r67
0000b6fc  lqd            r27, 0x40(r90)
0000b700  fm             r61, r65, r66
0000b704  fsmbi          r105, 0xFFF0
0000b708  fa             r53, r63, r63
0000b70c  selb           r55, r115, r24, r114
0000b710  fa             r52, r60, r60
0000b714  fs             r51, r55, r109
0000b718  fma            r108, r15, r56, r54
0000b71c  fma            r50, r58, r62, r61
0000b720  fs             r48, r53, r109
0000b724  fs             r38, r49, r75
0000b728  fs             r44, r52, r109
0000b72c  fa             r47, r51, r51
0000b730  fs             r84, r36, r33
0000b734  fma            r40, r108, r41, r50
0000b738  fm             r9, r45, r14
0000b73c  shufb          r43, r48, r46, r116
0000b740  fma            r8, r38, r74, r75
0000b744  fm             r26, r45, r39
0000b748  fs             r37, r47, r109
0000b74c  shufb          r6, r44, r43, r117
0000b750  fma            r29, r80, r42, r40
0000b754  fma            r17, r74, r84, r33
0000b758  ilhu           r72, 0x3F00
0000b75c  fm             r19, r8, r26
0000b760  ilhu           r75, 0x3F80
0000b764  shufb          r2, r37, r6, r118
0000b768  ilhu           r11, 0x3F28
0000b76c  ilhu           r18, 0x3EA8
0000b770  fm             r95, r17, r9
0000b774  fma            r93, r2, r32, r29
0000b778  iohl           r11, 0xF5C2
0000b77c  shufb          r4, r19, r31, r81
0000b780  iohl           r18, 0xF5C2
0000b784  ai             r102, r90, 0x60
0000b788  il             r89, 0xC
0000b78c  fs             r23, r19, r95
0000b790  fm             r12, r93, r93
0000b794  stqd           r4, 0x10(r90)
0000b798  ai             r94, r94, 1
0000b79c  cwd            r113, 0xC(r102)
0000b7a0  a              r25, r110, r103
0000b7a4  ceq            r106, r25, r94
0000b7a8  fma            r22, r23, r18, r95
0000b7ac  lnop
0000b7b0  fma            r21, r23, r11, r95
0000b7b4  rotqbyi        r13, r12, 4
0000b7b8  rotqbyi        r20, r12, 8
0000b7bc  fa             r16, r12, r13
0000b7c0  shufb          r79, r22, r27, r28
0000b7c4  shufb          r78, r21, r82, r81
0000b7c8  stqd           r79, 0x40(r90)
0000b7cc  fa             r77, r16, r20
0000b7d0  stqd           r78, 0x30(r90)
0000b7d4  shufb          r73, r77, r77, r96
0000b7d8  frsqest        r76, r73
0000b7dc  fi             r70, r73, r76
0000b7e0  fm             r74, r70, r70
0000b7e4  fm             r71, r70, r72
0000b7e8  fnms           r69, r73, r74, r75
0000b7ec  fma            r68, r69, r71, r70
0000b7f0  fm             r107, r93, r68
0000b7f4  and            r87, r107, r105
0000b7f8  stqd           r87, 0x50(r90)
0000b7fc  stqd           r108, 0x10(r102)
0000b800  lqx            r100, r102, r89
0000b804  shufb          r90, r95, r100, r113
0000b808  stqx           r90, r102, r89
0000b80c  brnz           r106, loc_9390
0000b810  mpyh           r100, r24, r34
0000b814  mpyh           r95, r34, r24
0000b818  mpyu           r90, r24, r34
0000b81c  ai             r97, r97, 4
0000b820  a              r102, r100, r95
0000b824  a              r34, r102, r90
0000b828  a              r106, r34, r35
0000b82c  hbrr           unk_B850, loc_9520
0000b830  lqd            r100, 0x20(r86)
0000b834  rotqby         r80, r100, r86
0000b838  clgt           r95, r80, r94
0000b83c  brz            r95, loc_9500
0000b840  il             r35, 0x2C
0000b844  ai             r34, r86, 0x2C
0000b848  lqx            r32, r86, r35
0000b84c  rotqby         r14, r32, r34
0000b850  br             loc_9520
0000b854  il             r56, 0x2C
0000b858  ai             r55, r85, 0x2C
0000b85c  lqx            r82, r85, r56
0000b860  rotqby         r14, r82, r55
0000b864  br             loc_9830
0000b868  il             r105, 0x2C
0000b86c  ai             r79, r83, 0x2C
0000b870  lqx            r78, r83, r105
0000b874  rotqby         r16, r78, r79
0000b878  br             loc_9B38
0000b87c  il             r9, -1
0000b880  br             loc_8300
0000b884  il             r6, 0
0000b888  br             loc_8310
0000b88c  il             r9, 0
0000b890  nop            r127
0000b894  br             loc_82A0
0000b898  il             r7, 0
0000b89c  fsmbi          r3, 0
0000b8a0  br             loc_9484
0000b8a4  lnop

Etc::Fur::RibbonProcessStage::ProcessElements
0000b8a8  il             r12, 0xC
0000b8ac  stqd           r82, var_30(sp)
0000b8b0  ai             r6, r3, 0xC
0000b8b4  lr             r82, r3
0000b8b8  il             r11, 0x14
0000b8bc  lqx            r10, r3, r12
0000b8c0  il             r2, 4
0000b8c4  stqd           r81, var_20(sp)
0000b8c8  ai             r7, r3, 0x14
0000b8cc  lqx            r5, r3, r11
0000b8d0  stqd           lr, arg_10(sp)
0000b8d4  stqd           r80, var_10(sp)
0000b8d8  stqd           r83, var_40(sp)
0000b8dc  rotqby         r9, r10, r6
0000b8e0  stqd           r84, var_50(sp)
0000b8e4  stqd           r85, var_60(sp)
0000b8e8  nop            r127
0000b8ec  stqd           r126, var_70(sp)
0000b8f0  ai             r4, r9, 4
0000b8f4  lqx            r3, r9, r2
0000b8f8  stqd           sp, var_A0(sp)
0000b8fc  rotqby         r81, r5, r7
0000b900  ai             sp, sp, -0xA0
0000b904  rotqby         r8, r3, r4
0000b908  nop            r127
0000b90c  brz            r8, loc_BA04
0000b910  il             r21, 0x18
0000b914  hbrr           loc_B958, loc_B97C
0000b918  ai             r20, r9, 0x18
0000b91c  fsmbi          r11, 0
0000b920  ilhu           r15, 0xB9D3
0000b924  lqx            r19, r9, r21
0000b928  il             r6, 0
0000b92c  fsmbi          r7, 0
0000b930  iohl           r15, 0x1B0A
0000b934  lr             r9, r15
0000b938  nop            r127
0000b93c  rotqby         r10, r19, r20
0000b940  lr             r4, r10
0000b944  lqd            r18, 0(r10)
0000b948  rotqby         r17, r18, r10
0000b94c  lqd            r16, 0(r17)
0000b950  rotqby         r14, r16, r17
0000b954  ceq            r13, r14, r15
0000b958  brz            r13, loc_B97C
0000b95c  br             loc_BA40
0000b960  lqd            r26, 0(r4)
0000b964  hbrr           loc_B98C, loc_B960
0000b968  rotqby         r25, r26, r4
0000b96c  lqd            r24, 0(r25)
0000b970  rotqby         r23, r24, r25
0000b974  ceq            r22, r23, r9
0000b978  brnz           r22, loc_BA30
0000b97c  ai             r6, r6, 1
0000b980  ai             r4, r4, 4
0000b984  ceq            r27, r6, r8
0000b988  ai             r7, r7, 4
0000b98c  brz            r27, loc_B960
0000b990  il             r12, 0
0000b994  lnop
0000b998  ilhu           r33, 0x2B5B
0000b99c  lqd            r36, 0(r10)
0000b9a0  il             r11, 0
0000b9a4  hbrr           loc_B9CC, loc_B9F0
0000b9a8  iohl           r33, 0x4D66
0000b9ac  fsmbi          r6, 0
0000b9b0  lr             r5, r10
0000b9b4  fsmbi          r7, 0
0000b9b8  lr             r9, r33
0000b9bc  rotqby         r35, r36, r10
0000b9c0  lqd            r34, 0(r35)
0000b9c4  rotqby         r32, r34, r35
0000b9c8  ceq            r31, r32, r33
0000b9cc  brz            r31, loc_B9F0
0000b9d0  br             loc_BA60
0000b9d4  lqd            r41, 0(r5)
0000b9d8  hbrr           loc_BA00, loc_B9D4
0000b9dc  rotqby         r40, r41, r5
0000b9e0  lqd            r39, 0(r40)
0000b9e4  rotqby         r38, r39, r40
0000b9e8  ceq            r37, r38, r9
0000b9ec  brnz           r37, loc_BA50
0000b9f0  ai             r6, r6, 1
0000b9f4  ai             r5, r5, 4
0000b9f8  ceq            r42, r6, r8
0000b9fc  ai             r7, r7, 4
0000ba00  brz            r42, loc_B9D4
0000ba04  lqd            lr, 0xA0+arg_10(sp)
0000ba08  hbr            loc_BA2C, lr
0000ba0c  ai             sp, sp, 0xA0
0000ba10  lqd            r80, var_10(sp)
0000ba14  lqd            r81, var_20(sp)
0000ba18  lqd            r82, var_30(sp)
0000ba1c  lqd            r83, var_40(sp)
0000ba20  lqd            r84, var_50(sp)
0000ba24  lqd            r85, var_60(sp)
0000ba28  lqd            r126, var_70(sp)
0000ba2c  bi             lr
0000ba30  ceqi           r28, r6, -1
0000ba34  brnz           r28, loc_B990
0000ba38  lr             r11, r7
0000ba3c  lnop
0000ba40  a              r30, r11, r10
0000ba44  lqx            r29, r11, r10
0000ba48  rotqby         r12, r29, r30
0000ba4c  br             loc_B998
0000ba50  ceqi           r43, r6, -1
0000ba54  brnz           r43, loc_BA04
0000ba58  lr             r11, r7
0000ba5c  lnop
0000ba60  a              r52, r11, r10
0000ba64  lqx            r51, r11, r10
0000ba68  ceqi           r53, r12, 0
0000ba6c  sfi            r47, r53, 0
0000ba70  rotqby         r50, r51, r52
0000ba74  ceqi           r49, r50, 0
0000ba78  sfi            r48, r49, 0
0000ba7c  or             r46, r47, r48
0000ba80  ceqbi          r45, r46, 0
0000ba84  xsbh           r44, r45
0000ba88  brhz           r44, loc_BA04
0000ba8c  brsl           r2, sub_BA90
0000ba90  ai             r2, r2, 8
0000ba94  bid            r2
0000ba98  nop            r127
0000ba9c  lqr            r61, xmmword_1A280
0000baa0  ilhu           r3, 0x1000
0000baa4  fsmbi          r4, 0
0000baa8  il             r5, 0
0000baac  lqd            r60, 0x50(r61)
0000bab0  rotqby         r59, r60, r61
0000bab4  bisl           lr, r59
0000bab8  hbrr           unk_BAE0, SpuWaitDependency
0000babc  brsl           r2, unk_BAC0
0000bac0  ai             r2, r2, 8
0000bac4  bie            r2
0000bac8  il             r58, 0x14
0000bacc  fsmbi          r4, 0
0000bad0  ai             r57, r81, 0x14
0000bad4  lqx            r56, r81, r58
0000bad8  rdch           r2, ch8
0000badc  rotqby         r3, r56, r57
0000bae0  brsl           lr, SpuWaitDependency
0000bae4  lqd            r55, 0(r81)
0000bae8  rotqby         r54, r55, r81
0000baec  brz            r54, unk_BB50
0000baf0  lqd            r68, 0x20(sp)
0000baf4  cdd            r69, 0(sp)
0000baf8  fsmbi          r67, 0xD0D
0000bafc  shufb          r66, r67, r68, r69
0000bb00  stqd           r66, 0x20(sp)
0000bb04  brsl           r2, unk_BB08
0000bb08  ai             r2, r2, 8
0000bb0c  bid            r2
0000bb10  lqr            r64, xmmword_1A280
0000bb14  ilhu           r65, 0x8000
0000bb18  ilhu           r3, 0x1003
0000bb1c  ori            r4, r65, 1
0000bb20  ai             r5, sp, 0x20
0000bb24  lqd            r63, 0x50(r64)
0000bb28  rotqby         r62, r63, r64
0000bb2c  bisl           lr, r62
0000bb30  nop            r127
0000bb34  brsl           r2, unk_BB38
0000bb38  ai             r2, r2, 8
0000bb3c  bie            r2
0000bb40  lr             r3, r82
0000bb44  brsl           lr, Etc__Fur__RibbonProcessStage__UpdateStiffnessConstraints
0000bb48  lr             r3, r82
0000bb4c  brsl           lr, Etc__Fur__RibbonProcessStage__ApplyStiffnessConstraints
0000bb50  il             r73, 8
0000bb54  ai             r72, r81, 8
0000bb58  lqx            r71, r81, r73
0000bb5c  rotqby         r70, r71, r72
0000bb60  brz            r70, unk_BBC0
0000bb64  lqd            r80, 0x20(sp)
0000bb68  cdd            r83, 0(sp)
0000bb6c  fsmbi          r79, 0xF0F
0000bb70  shufb          r78, r79, r80, r83
0000bb74  stqd           r78, 0x20(sp)
0000bb78  brsl           r2, unk_BB7C
0000bb7c  ai             r2, r2, 8
0000bb80  bid            r2
0000bb84  lqr            r76, xmmword_1A280
0000bb88  ilhu           r77, 0x8000
0000bb8c  ilhu           r3, 0x1003
0000bb90  ori            r4, r77, 1
0000bb94  ai             r5, sp, 0x20
0000bb98  lqd            r75, 0x50(r76)
0000bb9c  rotqby         r74, r75, r76
0000bba0  bisl           lr, r74
0000bba4  brsl           r2, unk_BBA8
0000bba8  ai             r2, r2, 8
0000bbac  bie            r2
0000bbb0  lr             r3, r82
0000bbb4  brsl           lr, Etc__Fur__RibbonProcessStage__UpdateClumpingConstraints
0000bbb8  lr             r3, r82
0000bbbc  brsl           lr, Etc__Fur__RibbonProcessStage__ApplyClumpingConstraints
0000bbc0  il             r3, 4
0000bbc4  ai             r8, r81, 4
0000bbc8  lqx            r85, r81, r3
0000bbcc  rotqby         r84, r85, r8
0000bbd0  brz            r84, unk_BCE0
0000bbd4  lqd            r11, 0x20(sp)
0000bbd8  cdd            r13, 0(sp)
0000bbdc  fsmbi          r6, 0x505
0000bbe0  shufb          r5, r6, r11, r13
0000bbe4  stqd           r5, 0x20(sp)
0000bbe8  brsl           r2, unk_BBEC
0000bbec  ai             r2, r2, 8
0000bbf0  bid            r2
0000bbf4  lqr            r9, xmmword_1A280
0000bbf8  ilhu           r4, 0x8000
0000bbfc  ilhu           r3, 0x1003
0000bc00  ori            r4, r4, 1
0000bc04  ai             r5, sp, 0x20
0000bc08  lqd            r2, 0x50(r9)
0000bc0c  rotqby         r7, r2, r9
0000bc10  bisl           lr, r7
0000bc14  hbrr           unk_BC44, Etc__Fur__RibbonProcessStage__UpdatePositionConstraints
0000bc18  nop            r127
0000bc1c  lnop
0000bc20  nop            r127
0000bc24  brsl           r2, unk_BC28
0000bc28  ai             r2, r2, 8
0000bc2c  bie            r2
0000bc30  fsmbi          r84, 0x9999
0000bc34  il             r80, 0
0000bc38  lr             r3, r82
0000bc3c  ai             r83, sp, 0x20
0000bc40  nop            r127
0000bc44  brsl           lr, Etc__Fur__RibbonProcessStage__UpdatePositionConstraints
0000bc48  andi           r29, r80, 1
0000bc4c  lqd            r24, 0x20(sp)
0000bc50  cdd            r25, 0(sp)
0000bc54  shli           r12, r29, 8
0000bc58  sf             r28, r29, r12
0000bc5c  shli           r27, r28, 8
0000bc60  a              r26, r27, r84
0000bc64  rotqmbyi       r23, r26, -4
0000bc68  shufb          r22, r23, r24, r25
0000bc6c  stqd           r22, 0x20(sp)
0000bc70  brsl           r2, unk_BC74
0000bc74  ai             r2, r2, 8
0000bc78  bid            r2
0000bc7c  lqr            r20, xmmword_1A280
0000bc80  ilhu           r21, 0x8000
0000bc84  ilhu           r3, 0x1003
0000bc88  ori            r4, r21, 1
0000bc8c  lr             r5, r83
0000bc90  lqd            r19, 0x50(r20)
0000bc94  rotqby         r10, r19, r20
0000bc98  bisl           lr, r10
0000bc9c  brsl           r2, unk_BCA0
0000bca0  ai             r2, r2, 8
0000bca4  bie            r2
0000bca8  lr             r3, r82
0000bcac  brsl           lr, Etc__Fur__RibbonProcessStage__ApplyPositionConstraintsWithMass
0000bcb0  hbrr           unk_BCDC, loc_BC48
0000bcb4  il             r18, 0x18
0000bcb8  ai             r17, r81, 0x18
0000bcbc  lnop
0000bcc0  ai             r80, r80, 1
0000bcc4  lqx            r16, r81, r18
0000bcc8  nop            r127
0000bccc  nop            r127
0000bcd0  rotqby         r15, r16, r17
0000bcd4  clgt           r14, r15, r80
0000bcd8  nop            r127
0000bcdc  brnz           r14, loc_BC48
0000bce0  lr             r3, r82
0000bce4  brsl           lr, Etc__Fur__RibbonProcessStage__ApplyHairData
0000bce8  rdch           r2, ch8
0000bcec  brsl           r2, unk_BCF0
0000bcf0  ai             r2, r2, 8
0000bcf4  bid            r2
0000bcf8  nop            r127
0000bcfc  lqr            r30, xmmword_1A280
0000bd00  ilhu           r3, 0x1001
0000bd04  fsmbi          r4, 0
0000bd08  il             r5, 0
0000bd0c  lqd            r81, 0x50(r30)
0000bd10  rotqby         r82, r81, r30
0000bd14  bisl           lr, r82
0000bd18  brsl           r2, unk_BD1C
0000bd1c  ai             r2, r2, 8
0000bd20  bie            r2
0000bd24  br             loc_BA04

Etc::Fur::RibbonRenderStage::GenerateIndexBuffer
0000bd28  nop            r127
0000bd2c  stqd           r81, var_20(sp)
0000bd30  lr             r81, r3
0000bd34  stqd           lr, arg_10(sp)
0000bd38  stqd           r80, var_10(sp)
0000bd3c  stqd           r82, var_30(sp)
0000bd40  stqd           r83, var_40(sp)
0000bd44  stqd           r84, var_50(sp)
0000bd48  stqd           r85, var_60(sp)
0000bd4c  stqd           r86, var_70(sp)
0000bd50  stqd           r87, var_80(sp)
0000bd54  stqd           r88, var_90(sp)
0000bd58  stqd           r89, var_A0(sp)
0000bd5c  stqd           r90, var_B0(sp)
0000bd60  stqd           r91, var_C0(sp)
0000bd64  stqd           r92, var_D0(sp)
0000bd68  hbrp
0000bd6c  stqd           r93, var_E0(sp)
0000bd70  stqd           r94, var_F0(sp)
0000bd74  stqd           r95, var_100(sp)
0000bd78  stqd           r96, var_110(sp)
0000bd7c  stqd           r97, var_120(sp)
0000bd80  stqd           r98, var_130(sp)
0000bd84  stqd           r126, var_140(sp)
0000bd88  nop            r127
0000bd8c  stqd           sp, var_180(sp)
0000bd90  ai             sp, sp, -0x180
0000bd94  lqr            r35, xmmword_19AB0
0000bd98  lqd            r36, 0x180+var_160(sp)
0000bd9c  cdd            r37, 0x180+var_180(sp)
0000bda0  shufb          r34, r35, r36, r37
0000bda4  stqd           r34, 0x180+var_160(sp)
0000bda8  brsl           r2, sub_BDAC
0000bdac  ai             r2, r2, 8
0000bdb0  bid            r2
0000bdb4  lqr            r32, xmmword_1A280
0000bdb8  ilhu           r33, 0x8000
0000bdbc  ilhu           r3, 0x1003
0000bdc0  ori            r4, r33, 1
0000bdc4  ai             r5, sp, 0x20
0000bdc8  lqd            r31, 0x50(r32)
0000bdcc  rotqby         r30, r31, r32
0000bdd0  bisl           lr, r30
0000bdd4  brsl           r2, unk_BDD8
0000bdd8  ai             r2, r2, 8
0000bddc  bie            r2
0000bde0  il             r10, 4
0000bde4  fsmbi          r85, 0
0000bde8  il             r29, 8
0000bdec  fsmbi          r86, 0
0000bdf0  ai             r23, r81, 4
0000bdf4  lqd            r28, 0(r81)
0000bdf8  il             r27, 0x14
0000bdfc  lqd            r24, 0x30(sp)
0000be00  ai             r12, r81, 8
0000be04  lqx            r22, r81, r10
0000be08  il             r21, 0xC
0000be0c  cwd            r26, 0(sp)
0000be10  ai             r13, r81, 0x14
0000be14  lqx            r17, r81, r29
0000be18  ai             r80, r81, 0xC
0000be1c  cwd            r20, 4(sp)
0000be20  rotqby         r25, r28, r81
0000be24  lqx            r16, r81, r27
0000be28  rotqby         r18, r22, r23
0000be2c  cwd            r15, 8(sp)
0000be30  shufb          r19, r25, r24, r26
0000be34  rotqby         r11, r17, r12
0000be38  lqx            r8, r81, r21
0000be3c  rotqby         r6, r16, r13
0000be40  shufb          r14, r18, r19, r20
0000be44  shufb          r5, r11, r14, r15
0000be48  rotqby         r7, r8, r80
0000be4c  stqd           r5, 0x30(sp)
0000be50  ai             r4, r7, 4
0000be54  lqd            r2, 0(r6)
0000be58  lqx            r3, r7, r10
0000be5c  rotqby         r83, r2, r6
0000be60  rotqby         r9, r3, r4
0000be64  ai             r88, r83, -1
0000be68  a              r84, r83, r83
0000be6c  shli           r95, r88, 2
0000be70  nop            r127
0000be74  brz            r9, unk_BF20
0000be78  il             r46, 0x18
0000be7c  hbrr           unk_BEC0, unk_BEE4
0000be80  ai             r45, r7, 0x18
0000be84  fsmbi          r8, 0
0000be88  ilhu           r40, 0x7F8C
0000be8c  lqx            r44, r7, r46
0000be90  il             r10, 0
0000be94  fsmbi          r7, 0
0000be98  iohl           r40, 0x98FE
0000be9c  lr             r11, r40
0000bea0  nop            r127
0000bea4  rotqby         r6, r44, r45
0000bea8  lr             r4, r6
0000beac  lqd            r43, 0(r6)
0000beb0  rotqby         r42, r43, r6
0000beb4  lqd            r41, 0(r42)
0000beb8  rotqby         r39, r41, r42
0000bebc  ceq            r38, r39, r40
0000bec0  brz            r38, unk_BEE4
0000bec4  br             unk_C818
0000bec8  lqd            r51, 0(r4)
0000becc  hbrr           unk_BEF4, loc_BEC8
0000bed0  rotqby         r50, r51, r4
0000bed4  lqd            r49, 0(r50)
0000bed8  rotqby         r48, r49, r50
0000bedc  ceq            r47, r48, r11
0000bee0  brnz           r47, unk_C80C
0000bee4  ai             r8, r8, 1
0000bee8  ai             r4, r4, 4
0000beec  ceq            r52, r8, r9
0000bef0  ai             r10, r10, 4
0000bef4  brz            r52, loc_BEC8
0000bef8  il             r86, 0
0000befc  br             unk_C828
0000bf00  ceqi           r68, r8, -1
0000bf04  brnz           r68, unk_C894
0000bf08  lr             r7, r10
0000bf0c  lnop
0000bf10  a              r70, r6, r7
0000bf14  lqx            r69, r6, r7
0000bf18  nop            r127
0000bf1c  rotqby         r85, r69, r70
0000bf20  ai             r82, sp, 0x30
0000bf24  lqd            r97, 0x10(r86)
0000bf28  shli           r87, r83, 4
0000bf2c  hbrr           unk_BF6C, Et__Mem__FrameAllocator__GetFreeSizeBytes
0000bf30  lr             r3, r82
0000bf34  lqd            r91, 0x10(r85)
0000bf38  il             r94, 0
0000bf3c  il             r96, 0x2000
0000bf40  il             r98, 0x100
0000bf44  rotqby         r81, r97, r86
0000bf48  il             r97, 1
0000bf4c  rotqby         r5, r91, r85
0000bf50  il             r91, 2
0000bf54  mpyh           r19, r95, r81
0000bf58  mpyh           r20, r81, r95
0000bf5c  mpyu           r18, r95, r81
0000bf60  a              r12, r19, r20
0000bf64  a              r17, r12, r18
0000bf68  a              r89, r17, r5
0000bf6c  brsl           lr, Et__Mem__FrameAllocator__GetFreeSizeBytes
0000bf70  nop            r127
0000bf74  lqd            r13, 0x10(r86)
0000bf78  heqi           lr, r89, 0
0000bf7c  hbrr           unk_BFC4, unk_BFA0
0000bf80  clz            r9, r89
0000bf84  clz            r5, r3
0000bf88  il             r7, 1
0000bf8c  fsmbi          r11, 0
0000bf90  sf             r9, r5, r9
0000bf94  lr             r2, r3
0000bf98  shl            r7, r7, r9
0000bf9c  shl            r5, r89, r9
0000bfa0  or             r10, r11, r7
0000bfa4  rotqmbii       r7, r7, -1
0000bfa8  clgt           r8, r5, r2
0000bfac  lnop
0000bfb0  sf             r9, r5, r2
0000bfb4  rotqmbii       r5, r5, -1
0000bfb8  selb           r11, r10, r11, r8
0000bfbc  lnop
0000bfc0  selb           r2, r9, r2, r8
0000bfc4  brnz           r7, loc_BFA0
0000bfc8  lr             r3, r82
0000bfcc  lqd            r16, 0x10(r85)
0000bfd0  il             r5, 0x10
0000bfd4  hbrr           unk_C024, Et__Mem__FrameAllocator__Allocate
0000bfd8  andi           r89, r11, -0x10
0000bfdc  rotqby         r15, r13, r86
0000bfe0  rotqby         r14, r16, r85
0000bfe4  mpyh           r80, r95, r15
0000bfe8  mpyh           r7, r15, r95
0000bfec  mpyu           r4, r95, r15
0000bff0  mpyh           r10, r11, r14
0000bff4  mpyh           r8, r14, r89
0000bff8  mpyu           r79, r89, r14
0000bffc  a              r2, r80, r7
0000c000  a              r9, r2, r4
0000c004  a              r78, r10, r8
0000c008  mpyh           r76, r11, r9
0000c00c  mpyh           r77, r9, r89
0000c010  mpyu           r75, r89, r9
0000c014  a              r90, r78, r79
0000c018  a              r74, r76, r77
0000c01c  a              r92, r74, r75
0000c020  lr             r4, r92
0000c024  brsl           lr, Et__Mem__FrameAllocator__Allocate
0000c028  lr             r5, r92
0000c02c  lnop
0000c030  lr             r4, r3
0000c034  lr             r3, r86
0000c038  nop            r127
0000c03c  brsl           lr, Et__StreamBuffer__SetCacheBuffer
0000c040  lr             r4, r90
0000c044  lr             r3, r82
0000c048  il             r5, 0x10
0000c04c  brsl           lr, Et__Mem__FrameAllocator__Allocate
0000c050  lr             r5, r90
0000c054  lnop
0000c058  lr             r4, r3
0000c05c  lr             r3, r85
0000c060  brsl           lr, Et__StreamBuffer__SetCacheBuffer
0000c064  il             r73, 8
0000c068  ai             r72, r85, 8
0000c06c  lqx            r71, r85, r73
0000c070  rotqby         r93, r71, r72
0000c074  brz            r93, unk_C778
0000c078  clgt           r22, r93, r89
0000c07c  lqd            r21, 0x20(r85)
0000c080  selb           r92, r93, r89, r22
0000c084  rotqby         r80, r21, r85
0000c088  clgt           r3, r80, r94
0000c08c  brnz           r3, unk_C7F8
0000c090  il             r27, 0x2C
0000c094  ai             r26, r85, 0x2C
0000c098  lqx            r25, r85, r27
0000c09c  rotqby         r13, r25, r26
0000c0a0  a              r24, r80, r13
0000c0a4  clgt           r23, r24, r94
0000c0a8  nop            r127
0000c0ac  brnz           r23, unk_C320
0000c0b0  il             r46, 0x3C
0000c0b4  hbrr           unk_C12C, Et__StreamBuffer__CompressCacheBuffer
0000c0b8  il             r45, 0xC
0000c0bc  lqd            r44, 0x30(r85)
0000c0c0  ai             r42, r85, 0x3C
0000c0c4  lqx            r41, r85, r46
0000c0c8  ai             r40, r85, 0xC
0000c0cc  lqx            r39, r85, r45
0000c0d0  lqd            r6, 0x10(r85)
0000c0d4  rotqby         r43, r44, r85
0000c0d8  rotqby         r36, r41, r42
0000c0dc  rotqby         r38, r39, r40
0000c0e0  rotqby         r32, r6, r85
0000c0e4  andi           r31, r43, 0x40
0000c0e8  lqd            r35, 0x10(r36)
0000c0ec  and            r37, r38, r96
0000c0f0  ceqi           r33, r37, 0
0000c0f4  rotqby         r34, r35, r36
0000c0f8  selb           r81, r34, r32, r33
0000c0fc  brz            r31, unk_C1E8
0000c100  il             r77, 0x28
0000c104  lr             r3, r85
0000c108  ai             r76, r85, 0x28
0000c10c  lnop
0000c110  a              r82, r80, r13
0000c114  lqx            r75, r85, r77
0000c118  rotqby         r74, r75, r76
0000c11c  sf             r72, r80, r74
0000c120  clgt           r73, r82, r74
0000c124  lnop
0000c128  selb           r90, r13, r72, r73
0000c12c  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
0000c130  il             r70, 4
0000c134  lqd            r69, 0x20(r85)
0000c138  il             r71, 0x1C
0000c13c  hbrr           unk_C194, JobDmaLargeCmd
0000c140  mpyh           r62, r81, r90
0000c144  lqx            r65, r85, r70
0000c148  mpyh           r63, r90, r81
0000c14c  lqx            r67, r85, r71
0000c150  mpyu           r61, r81, r90
0000c154  lqr            r6, 0x1A590
0000c158  ai             r66, r85, 4
0000c15c  lnop
0000c160  ai             r68, r85, 0x1C
0000c164  rotqby         r64, r69, r85
0000c168  il             r7, 0x20
0000c16c  rotqby         r55, r65, r66
0000c170  rotqby         r3, r67, r68
0000c174  mpyh           r58, r81, r64
0000c178  mpyh           r59, r64, r81
0000c17c  mpyu           r57, r81, r64
0000c180  a              r60, r62, r63
0000c184  a              r5, r60, r61
0000c188  a              r56, r58, r59
0000c18c  a              r54, r56, r57
0000c190  a              r4, r54, r55
0000c194  brsl           lr, JobDmaLargeCmd
0000c198  lqr            r53, 0x1A590
0000c19c  shl            r52, r97, r53
0000c1a0  brsl           r3, unk_C1A4
0000c1a4  ai             r3, r3, 8
0000c1a8  bid            r3
0000c1ac  wrch           ch22, r52
0000c1b0  wrch           ch23, r91
0000c1b4  rdch           r2, ch24
0000c1b8  brsl           r2, unk_C1BC
0000c1bc  ai             r2, r2, 8
0000c1c0  bie            r2
0000c1c4  lqr            r50, 0x1A5B0
0000c1c8  il             r51, 0x2C
0000c1cc  lnop
0000c1d0  ai             r48, r85, 0x2C
0000c1d4  lqx            r47, r85, r51
0000c1d8  ai             r49, r50, 1
0000c1dc  stqr           r49, 0x1A5B0
0000c1e0  nop            r127
0000c1e4  rotqby         r13, r47, r48
0000c1e8  il             r36, 0x24
0000c1ec  lqd            r21, 0x20(r85)
0000c1f0  ai             r7, r85, 0x24
0000c1f4  lqd            r35, 0x30(r85)
0000c1f8  il             r34, 4
0000c1fc  lqx            r33, r85, r36
0000c200  mpyh           r27, r81, r13
0000c204  cwd            r22, 0(r85)
0000c208  mpyh           r28, r13, r81
0000c20c  lqx            r29, r85, r34
0000c210  mpyu           r24, r81, r13
0000c214  ai             r30, r85, 4
0000c218  ai             r12, r85, 0x1C
0000c21c  shufb          r31, r98, r35, r22
0000c220  rotqby         r25, r33, r7
0000c224  il             r7, 0x40
0000c228  nop            r127
0000c22c  rotqby         r8, r29, r30
0000c230  a              r5, r27, r28
0000c234  stqd           r31, 0x30(r85)
0000c238  sf             r26, r25, r94
0000c23c  a              r5, r5, r24
0000c240  heqi           lr, r13, 0
0000c244  hbrr           unk_C28C, unk_C268
0000c248  clz            r18, r13
0000c24c  clz            r15, r26
0000c250  il             r16, 1
0000c254  fsmbi          r14, 0
0000c258  sf             r18, r15, r18
0000c25c  lr             r23, r26
0000c260  shl            r16, r16, r18
0000c264  shl            r15, r13, r18
0000c268  or             r9, r14, r16
0000c26c  rotqmbii       r16, r16, -1
0000c270  clgt           r17, r15, r23
0000c274  lnop
0000c278  sf             r18, r15, r23
0000c27c  rotqmbii       r15, r15, -1
0000c280  selb           r14, r9, r14, r17
0000c284  lnop
0000c288  selb           r23, r18, r23, r17
0000c28c  brnz           r16, loc_C268
0000c290  a              r3, r25, r26
0000c294  hbrr           unk_C2CC, JobDmaLargeCmd
0000c298  il             r18, 0x1C
0000c29c  sf             r20, r23, r3
0000c2a0  mpyh           r16, r81, r20
0000c2a4  shufb          r19, r20, r21, r22
0000c2a8  mpyh           r17, r20, r81
0000c2ac  mpyu           r15, r81, r20
0000c2b0  stqd           r19, 0x20(r85)
0000c2b4  lqx            r14, r85, r18
0000c2b8  lqr            r6, 0x1A580
0000c2bc  a              r4, r16, r17
0000c2c0  a              r2, r4, r15
0000c2c4  rotqby         r3, r14, r12
0000c2c8  a              r4, r2, r8
0000c2cc  brsl           lr, JobDmaLargeCmd
0000c2d0  hbrr           unk_C310, Et__StreamBuffer__DecompressCacheBuffer
0000c2d4  lqr            r10, 0x1A580
0000c2d8  shl            r11, r97, r10
0000c2dc  brsl           r3, unk_C2E0
0000c2e0  ai             r3, r3, 8
0000c2e4  bid            r3
0000c2e8  wrch           ch22, r11
0000c2ec  wrch           ch23, r91
0000c2f0  rdch           r2, ch24
0000c2f4  brsl           r2, unk_C2F8
0000c2f8  ai             r2, r2, 8
0000c2fc  bie            r2
0000c300  lqr            r9, 0x1A5A0
0000c304  lr             r3, r85
0000c308  ai             r79, r9, 1
0000c30c  stqr           r79, 0x1A5A0
0000c310  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
0000c314  lqd            r78, 0x20(r85)
0000c318  nop            r127
0000c31c  rotqby         r80, r78, r85
0000c320  sf             r51, r80, r94
0000c324  lqd            r61, 0x30(r85)
0000c328  il             r59, 0x1C
0000c32c  lqd            r55, 0x10(r85)
0000c330  il             r54, 0x54
0000c334  cwd            r58, 0(r85)
0000c338  mpyh           r49, r94, r95
0000c33c  lqx            r13, r85, r59
0000c340  mpyh           r50, r95, r94
0000c344  lqx            r43, r85, r54
0000c348  mpyu           r48, r94, r95
0000c34c  lnop
0000c350  ai             r47, r85, 0x1C
0000c354  rotqby         r60, r61, r85
0000c358  ai             r32, r85, 0x54
0000c35c  rotqby         r52, r55, r85
0000c360  rotqby         r40, r13, r47
0000c364  ori            r57, r60, 0x80
0000c368  mpyh           r44, r51, r52
0000c36c  rotqby         r81, r43, r32
0000c370  mpyh           r45, r52, r51
0000c374  shufb          r53, r57, r61, r58
0000c378  mpyu           r42, r51, r52
0000c37c  a              r6, r49, r50
0000c380  a              r90, r6, r48
0000c384  stqd           r53, 0x30(r85)
0000c388  lqd            r46, 0x20(r86)
0000c38c  a              r41, r44, r45
0000c390  a              r39, r41, r42
0000c394  lnop
0000c398  a              r38, r39, r40
0000c39c  rotqby         r80, r46, r86
0000c3a0  a              r81, r38, r81
0000c3a4  clgt           r37, r80, r90
0000c3a8  brnz           r37, unk_C7E4
0000c3ac  il             r66, 0x2C
0000c3b0  ai             r65, r86, 0x2C
0000c3b4  lqx            r64, r86, r66
0000c3b8  rotqby         r13, r64, r65
0000c3bc  a              r63, r80, r13
0000c3c0  clgt           r62, r63, r90
0000c3c4  brnz           r62, unk_C638
0000c3c8  il             r14, 0x3C
0000c3cc  hbrr           unk_C444, Et__StreamBuffer__CompressCacheBuffer
0000c3d0  il             r2, 0xC
0000c3d4  lqd            r8, 0x30(r86)
0000c3d8  ai             r9, r86, 0x3C
0000c3dc  lqx            r79, r86, r14
0000c3e0  ai             r78, r86, 0xC
0000c3e4  lqx            r77, r86, r2
0000c3e8  lqd            r10, 0x10(r86)
0000c3ec  rotqby         r11, r8, r86
0000c3f0  rotqby         r74, r79, r9
0000c3f4  rotqby         r76, r77, r78
0000c3f8  rotqby         r71, r10, r86
0000c3fc  andi           r70, r11, 0x40
0000c400  lqd            r82, 0x10(r74)
0000c404  and            r75, r76, r96
0000c408  ceqi           r72, r75, 0
0000c40c  rotqby         r73, r82, r74
0000c410  selb           r82, r73, r71, r72
0000c414  brz            r70, unk_C500
0000c418  il             r42, 0x28
0000c41c  lr             r3, r86
0000c420  ai             r41, r86, 0x28
0000c424  lnop
0000c428  a              r38, r80, r13
0000c42c  lqx            r40, r86, r42
0000c430  rotqby         r39, r40, r41
0000c434  sf             r36, r80, r39
0000c438  clgt           r37, r38, r39
0000c43c  lnop
0000c440  selb           r80, r13, r36, r37
0000c444  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
0000c448  il             r34, 4
0000c44c  lqd            r7, 0x20(r86)
0000c450  il             r35, 0x1C
0000c454  hbrr           unk_C4AC, JobDmaLargeCmd
0000c458  mpyh           r27, r82, r80
0000c45c  lqx            r30, r86, r34
0000c460  mpyh           r28, r80, r82
0000c464  lqx            r3, r86, r35
0000c468  mpyu           r26, r82, r80
0000c46c  lqr            r6, 0x1A590
0000c470  ai             r31, r86, 4
0000c474  lnop
0000c478  ai             r33, r86, 0x1C
0000c47c  rotqby         r29, r7, r86
0000c480  il             r7, 0x20
0000c484  rotqby         r21, r30, r31
0000c488  rotqby         r3, r3, r33
0000c48c  mpyh           r24, r82, r29
0000c490  mpyh           r25, r29, r82
0000c494  mpyu           r23, r82, r29
0000c498  a              r5, r27, r28
0000c49c  a              r5, r5, r26
0000c4a0  a              r22, r24, r25
0000c4a4  a              r20, r22, r23
0000c4a8  a              r4, r20, r21
0000c4ac  brsl           lr, JobDmaLargeCmd
0000c4b0  lqr            r19, 0x1A590
0000c4b4  shl            r18, r97, r19
0000c4b8  brsl           r3, unk_C4BC
0000c4bc  ai             r3, r3, 8
0000c4c0  bid            r3
0000c4c4  wrch           ch22, r18
0000c4c8  wrch           ch23, r91
0000c4cc  rdch           r2, ch24
0000c4d0  brsl           r2, unk_C4D4
0000c4d4  ai             r2, r2, 8
0000c4d8  bie            r2
0000c4dc  lqr            r16, 0x1A5B0
0000c4e0  il             r17, 0x2C
0000c4e4  lnop
0000c4e8  ai             r4, r86, 0x2C
0000c4ec  lqx            r12, r86, r17
0000c4f0  ai             r15, r16, 1
0000c4f4  stqr           r15, 0x1A5B0
0000c4f8  nop            r127
0000c4fc  rotqby         r13, r12, r4
0000c500  il             r75, 0x24
0000c504  lqd            r57, 0x20(r86)
0000c508  ai             r72, r86, 0x24
0000c50c  lqd            r74, 0x30(r86)
0000c510  il             r73, 4
0000c514  lqx            r70, r86, r75
0000c518  il             r6, 0x1C
0000c51c  cwd            r58, 0(r86)
0000c520  mpyh           r65, r82, r13
0000c524  lqx            r67, r86, r73
0000c528  mpyh           r66, r13, r82
0000c52c  mpyu           r62, r82, r13
0000c530  ai             r68, r86, 4
0000c534  shufb          r69, r98, r74, r58
0000c538  ai             r50, r86, 0x1C
0000c53c  rotqby         r63, r70, r72
0000c540  il             r7, 0x40
0000c544  rotqby         r48, r67, r68
0000c548  stqd           r69, 0x30(r86)
0000c54c  sf             r64, r63, r90
0000c550  a              r61, r65, r66
0000c554  lnop
0000c558  heqi           lr, r13, 0
0000c55c  hbrr           unk_C5A4, unk_C580
0000c560  clz            r18, r13
0000c564  clz            r15, r64
0000c568  il             r16, 1
0000c56c  fsmbi          r14, 0
0000c570  sf             r18, r15, r18
0000c574  lr             r59, r64
0000c578  shl            r16, r16, r18
0000c57c  shl            r15, r13, r18
0000c580  or             r9, r14, r16
0000c584  rotqmbii       r16, r16, -1
0000c588  clgt           r17, r15, r59
0000c58c  lnop
0000c590  sf             r18, r15, r59
0000c594  rotqmbii       r15, r15, -1
0000c598  selb           r14, r9, r14, r17
0000c59c  lnop
0000c5a0  selb           r59, r18, r59, r17
0000c5a4  brnz           r16, loc_C580
0000c5a8  a              r60, r63, r64
0000c5ac  hbrr           unk_C5E4, JobDmaLargeCmd
0000c5b0  a              r5, r61, r62
0000c5b4  sf             r56, r59, r60
0000c5b8  mpyh           r54, r82, r56
0000c5bc  shufb          r55, r56, r57, r58
0000c5c0  mpyh           r52, r56, r82
0000c5c4  mpyu           r53, r82, r56
0000c5c8  stqd           r55, 0x20(r86)
0000c5cc  lqx            r49, r86, r6
0000c5d0  lqr            r6, 0x1A580
0000c5d4  a              r51, r54, r52
0000c5d8  a              r47, r51, r53
0000c5dc  rotqby         r3, r49, r50
0000c5e0  a              r4, r47, r48
0000c5e4  brsl           lr, JobDmaLargeCmd
0000c5e8  hbrr           unk_C628, Et__StreamBuffer__DecompressCacheBuffer
0000c5ec  lqr            r46, 0x1A580
0000c5f0  shl            r45, r97, r46
0000c5f4  brsl           r3, unk_C5F8
0000c5f8  ai             r3, r3, 8
0000c5fc  bid            r3
0000c600  wrch           ch22, r45
0000c604  wrch           ch23, r91
0000c608  rdch           r2, ch24
0000c60c  brsl           r2, unk_C610
0000c610  ai             r2, r2, 8
0000c614  bie            r2
0000c618  lqr            r44, 0x1A5A0
0000c61c  lr             r3, r86
0000c620  ai             r32, r44, 1
0000c624  stqr           r32, 0x1A5A0
0000c628  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
0000c62c  lqd            r43, 0x20(r86)
0000c630  nop            r127
0000c634  rotqby         r80, r43, r86
0000c638  sf             r12, r80, r90
0000c63c  lqd            r20, 0x10(r86)
0000c640  il             r22, 0x1C
0000c644  lqd            r4, 0x30(r86)
0000c648  il             r21, 0x54
0000c64c  cwd            r9, 0(r86)
0000c650  ai             r19, r86, 0x1C
0000c654  lqx            r18, r86, r22
0000c658  shli           r10, r92, 3
0000c65c  lqx            r16, r86, r21
0000c660  ai             r17, r86, 0x54
0000c664  lnop
0000c668  sf             r93, r92, r93
0000c66c  rotqby         r15, r20, r86
0000c670  rotqby         r13, r4, r86
0000c674  rotqby         r77, r18, r19
0000c678  mpyh           r71, r12, r15
0000c67c  rotqby         r90, r16, r17
0000c680  mpyh           r2, r15, r12
0000c684  mpyu           r79, r12, r15
0000c688  ori            r14, r13, 0x40
0000c68c  a              r16, r81, r10
0000c690  shufb          r11, r14, r4, r9
0000c694  clgt           r47, r16, r81
0000c698  a              r78, r71, r2
0000c69c  stqd           r11, 0x30(r86)
0000c6a0  a              r76, r78, r79
0000c6a4  a              r82, r76, r77
0000c6a8  a              r80, r82, r90
0000c6ac  brz            r47, unk_C770
0000c6b0  il             r5, 4
0000c6b4  ai             r25, r81, 4
0000c6b8  lqx            r24, r81, r5
0000c6bc  rotqby         r23, r24, r25
0000c6c0  nop            r127
0000c6c4  brz            r88, unk_C760
0000c6c8  mpyh           r28, r84, r23
0000c6cc  hbrr           unk_C754, unk_C6F0
0000c6d0  mpyh           r29, r23, r84
0000c6d4  lr             r13, r80
0000c6d8  mpyu           r26, r84, r23
0000c6dc  il             r15, 1
0000c6e0  a              r27, r28, r29
0000c6e4  a              r14, r27, r26
0000c6e8  lnop
0000c6ec  lnop
0000c6f0  il             r39, 4
0000c6f4  lqd            r44, 0(r13)
0000c6f8  ai             r42, r14, 1
0000c6fc  cwd            r45, 0(r13)
0000c700  il             r35, 8
0000c704  cwd            r43, 4(r13)
0000c708  ai             r37, r14, 3
0000c70c  cwd            r38, 8(r13)
0000c710  il             r31, 0xC
0000c714  cwd            r34, 0xC(r13)
0000c718  ai             r15, r15, 1
0000c71c  shufb          r32, r14, r44, r45
0000c720  ai             r14, r14, 2
0000c724  ceq            r30, r15, r83
0000c728  stqd           r32, 0(r13)
0000c72c  lqx            r41, r13, r39
0000c730  shufb          r40, r42, r41, r43
0000c734  stqx           r40, r13, r39
0000c738  lqx            r36, r13, r35
0000c73c  shufb          r7, r37, r36, r38
0000c740  stqx           r7, r13, r35
0000c744  lqx            r33, r13, r31
0000c748  shufb          r3, r14, r33, r34
0000c74c  stqx           r3, r13, r31
0000c750  ai             r13, r13, 0x10
0000c754  brz            r30, loc_C6F0
0000c758  a              r46, r80, r87
0000c75c  ai             r80, r46, -0x10
0000c760  ai             r81, r81, 8
0000c764  clgt           r47, r16, r81
0000c768  nop            r127
0000c76c  brnz           r47, loc_C6B0
0000c770  a              r94, r94, r92
0000c774  brnz           r93, loc_C078
0000c778  lr             r3, r86
0000c77c  brsl           lr, Et__StreamBuffer__WriteBackCache_0
0000c780  lqd            lr, 0x190(sp)
0000c784  ai             sp, sp, 0x180
0000c788  lqd            r80, -0x10(sp)
0000c78c  lqd            r81, -0x20(sp)
0000c790  lqd            r82, -0x30(sp)
0000c794  hbr            unk_C7E0, lr
0000c798  lqd            r83, -0x40(sp)
0000c79c  lqd            r84, -0x50(sp)
0000c7a0  lqd            r85, -0x60(sp)
0000c7a4  lqd            r86, -0x70(sp)
0000c7a8  lqd            r87, -0x80(sp)
0000c7ac  lqd            r88, -0x90(sp)
0000c7b0  lqd            r89, -0xA0(sp)
0000c7b4  lqd            r90, -0xB0(sp)
0000c7b8  lqd            r91, -0xC0(sp)
0000c7bc  lqd            r92, -0xD0(sp)
0000c7c0  lqd            r93, -0xE0(sp)
0000c7c4  lqd            r94, -0xF0(sp)
0000c7c8  lqd            r95, -0x100(sp)
0000c7cc  lqd            r96, -0x110(sp)
0000c7d0  lqd            r97, -0x120(sp)
0000c7d4  lqd            r98, -0x130(sp)
0000c7d8  hbrp
0000c7dc  lqd            r126, -0x140(sp)
0000c7e0  bi             lr
0000c7e4  il             r69, 0x2C
0000c7e8  ai             r68, r86, 0x2C
0000c7ec  lqx            r67, r86, r69
0000c7f0  rotqby         r13, r67, r68
0000c7f4  br             loc_C3C8
0000c7f8  il             r30, 0x2C
0000c7fc  ai             r29, r85, 0x2C
0000c800  lqx            r28, r85, r30
0000c804  rotqby         r13, r28, r29
0000c808  br             loc_C0B0
0000c80c  ceqi           r53, r8, -1
0000c810  brnz           r53, loc_BEF8
0000c814  lr             r7, r10
0000c818  a              r55, r6, r7
0000c81c  lqx            r54, r6, r7
0000c820  nop            r127
0000c824  rotqby         r86, r54, r55
0000c828  ilhu           r58, 0xA3C1
0000c82c  lqd            r61, 0(r6)
0000c830  il             r7, 0
0000c834  hbrr           unk_C85C, unk_C880
0000c838  iohl           r58, 0xE36D
0000c83c  fsmbi          r8, 0
0000c840  lr             r5, r6
0000c844  fsmbi          r10, 0
0000c848  lr             r11, r58
0000c84c  rotqby         r60, r61, r6
0000c850  lqd            r59, 0(r60)
0000c854  rotqby         r57, r59, r60
0000c858  ceq            r56, r57, r58
0000c85c  brz            r56, unk_C880
0000c860  br             loc_BF10
0000c864  lqd            r66, 0(r5)
0000c868  hbrr           unk_C890, loc_C864
0000c86c  rotqby         r65, r66, r5
0000c870  lqd            r64, 0(r65)
0000c874  rotqby         r63, r64, r65
0000c878  ceq            r62, r63, r11
0000c87c  brnz           r62, loc_BF00
0000c880  ai             r8, r8, 1
0000c884  ai             r5, r5, 4
0000c888  ceq            r67, r8, r9
0000c88c  ai             r10, r10, 4
0000c890  brz            r67, loc_C864
0000c894  il             r85, 0
0000c898  br             loc_BF20
0000c89c  lnop

Etc::Fur::RibbonRenderStage::GenerateSortBuffer
0000c8a0  nop            r127
0000c8a4  stqd           r95, var_100(sp)
0000c8a8  lr             r95, r3
0000c8ac  stqd           lr, arg_10(sp)
0000c8b0  stqd           r80, var_10(sp)
0000c8b4  stqd           r81, var_20(sp)
0000c8b8  stqd           r82, var_30(sp)
0000c8bc  stqd           r83, var_40(sp)
0000c8c0  stqd           r84, var_50(sp)
0000c8c4  stqd           r85, var_60(sp)
0000c8c8  stqd           r86, var_70(sp)
0000c8cc  stqd           r87, var_80(sp)
0000c8d0  stqd           r88, var_90(sp)
0000c8d4  stqd           r89, var_A0(sp)
0000c8d8  stqd           r90, var_B0(sp)
0000c8dc  stqd           r91, var_C0(sp)
0000c8e0  hbrp
0000c8e4  stqd           r92, var_D0(sp)
0000c8e8  stqd           r93, var_E0(sp)
0000c8ec  stqd           r94, var_F0(sp)
0000c8f0  stqd           r96, var_110(sp)
0000c8f4  stqd           r97, var_120(sp)
0000c8f8  stqd           r98, var_130(sp)
0000c8fc  stqd           r126, var_140(sp)
0000c900  nop            r127
0000c904  stqd           sp, var_180(sp)
0000c908  ai             sp, sp, -0x180
0000c90c  lqr            r34, xmmword_19AC0
0000c910  lqd            r35, 0x180+var_160(sp)
0000c914  cdd            r36, 0x180+var_180(sp)
0000c918  shufb          r33, r34, r35, r36
0000c91c  stqd           r33, 0x180+var_160(sp)
0000c920  brsl           r2, sub_C924
0000c924  ai             r2, r2, 8
0000c928  bid            r2
0000c92c  lqr            r31, xmmword_1A280
0000c930  ilhu           r32, 0x8000
0000c934  ilhu           r3, 0x1003
0000c938  ori            r4, r32, 1
0000c93c  ai             r5, sp, 0x20
0000c940  lqd            r30, 0x50(r31)
0000c944  rotqby         r29, r30, r31
0000c948  bisl           lr, r29
0000c94c  brsl           r2, unk_C950
0000c950  ai             r2, r2, 8
0000c954  bie            r2
0000c958  il             r11, 4
0000c95c  il             r28, 8
0000c960  ai             r22, r95, 4
0000c964  lqd            r27, 0(r95)
0000c968  il             r26, 0xC
0000c96c  lqd            r23, 0x30(sp)
0000c970  ai             r13, r95, 8
0000c974  lqx            r21, r95, r11
0000c978  ai             r10, r95, 0xC
0000c97c  cwd            r25, 0(sp)
0000c980  il             r20, 0x14
0000c984  lqx            r16, r95, r28
0000c988  ai             r8, r95, 0x14
0000c98c  cwd            r19, 4(sp)
0000c990  rotqby         r24, r27, r95
0000c994  lqx            r6, r95, r26
0000c998  rotqby         r17, r21, r22
0000c99c  cwd            r15, 8(sp)
0000c9a0  shufb          r18, r24, r23, r25
0000c9a4  rotqby         r12, r16, r13
0000c9a8  lqx            r14, r95, r20
0000c9ac  rotqby         r6, r6, r10
0000c9b0  shufb          r4, r17, r18, r19
0000c9b4  ai             r7, r6, 4
0000c9b8  shufb          r5, r12, r4, r15
0000c9bc  rotqby         r3, r14, r8
0000c9c0  stqd           r5, 0x30(sp)
0000c9c4  lqx            r2, r6, r11
0000c9c8  lqd            r86, 0x30(r3)
0000c9cc  lqd            r85, 0(r3)
0000c9d0  lqd            r84, 0x10(r3)
0000c9d4  lqd            r83, 0x20(r3)
0000c9d8  rotqby         r9, r2, r7
0000c9dc  brz            r9, unk_D5DC
0000c9e0  il             r45, 0x18
0000c9e4  hbrr           unk_CA28, unk_CA4C
0000c9e8  ai             r44, r6, 0x18
0000c9ec  fsmbi          r8, 0
0000c9f0  ilhu           r39, 0xB9D3
0000c9f4  lqx            r43, r6, r45
0000c9f8  il             r10, 0
0000c9fc  fsmbi          r6, 0
0000ca00  iohl           r39, 0x1B0A
0000ca04  lr             r11, r39
0000ca08  nop            r127
0000ca0c  rotqby         r7, r43, r44
0000ca10  lr             r4, r7
0000ca14  lqd            r42, 0(r7)
0000ca18  rotqby         r41, r42, r7
0000ca1c  lqd            r40, 0(r41)
0000ca20  rotqby         r38, r40, r41
0000ca24  ceq            r37, r38, r39
0000ca28  brz            r37, unk_CA4C
0000ca2c  br             unk_D620
0000ca30  lqd            r50, 0(r4)
0000ca34  hbrr           unk_CA5C, loc_CA30
0000ca38  rotqby         r49, r50, r4
0000ca3c  lqd            r48, 0(r49)
0000ca40  rotqby         r47, r48, r49
0000ca44  ceq            r46, r47, r11
0000ca48  brnz           r46, unk_D610
0000ca4c  ai             r8, r8, 1
0000ca50  ai             r4, r4, 4
0000ca54  ceq            r51, r9, r8
0000ca58  ai             r10, r10, 4
0000ca5c  brz            r51, loc_CA30
0000ca60  il             r90, 0
0000ca64  brnz           r9, unk_D630
0000ca68  il             r89, 0
0000ca6c  hbrr           unk_CAB4, Et__Mem__FrameAllocator__GetFreeSizeBytes
0000ca70  ai             r82, sp, 0x30
0000ca74  lqd            r93, 0x10(r90)
0000ca78  il             r87, 0
0000ca7c  lqd            r88, 0x10(r89)
0000ca80  lr             r3, r82
0000ca84  il             r96, 0x2000
0000ca88  il             r97, 1
0000ca8c  il             r98, 0x100
0000ca90  nop            r127
0000ca94  rotqby         r10, r93, r90
0000ca98  il             r93, 2
0000ca9c  rotqby         r15, r88, r89
0000caa0  il             r88, 0
0000caa4  shli           r6, r10, 2
0000caa8  a              r5, r6, r10
0000caac  lnop
0000cab0  a              r92, r5, r15
0000cab4  brsl           lr, Et__Mem__FrameAllocator__GetFreeSizeBytes
0000cab8  nop            r127
0000cabc  lqd            r4, 0x10(r90)
0000cac0  heqi           lr, r92, 0
0000cac4  hbrr           unk_CB0C, unk_CAE8
0000cac8  clz            r9, r92
0000cacc  clz            r5, r3
0000cad0  il             r7, 1
0000cad4  fsmbi          r11, 0
0000cad8  sf             r9, r5, r9
0000cadc  lr             r2, r3
0000cae0  shl            r7, r7, r9
0000cae4  shl            r5, r92, r9
0000cae8  or             r10, r11, r7
0000caec  rotqmbii       r7, r7, -1
0000caf0  clgt           r8, r5, r2
0000caf4  lnop
0000caf8  sf             r9, r5, r2
0000cafc  rotqmbii       r5, r5, -1
0000cb00  selb           r11, r10, r11, r8
0000cb04  lnop
0000cb08  selb           r2, r9, r2, r8
0000cb0c  brnz           r7, loc_CAE8
0000cb10  lr             r3, r82
0000cb14  lqd            r12, 0x10(r89)
0000cb18  il             r5, 0x10
0000cb1c  hbrr           unk_CB64, Et__Mem__FrameAllocator__Allocate
0000cb20  andi           r92, r11, -0x10
0000cb24  rotqby         r14, r4, r90
0000cb28  rotqby         r8, r12, r89
0000cb2c  shli           r2, r14, 2
0000cb30  mpyh           r79, r11, r8
0000cb34  mpyh           r94, r8, r92
0000cb38  a              r9, r2, r14
0000cb3c  mpyu           r78, r92, r8
0000cb40  mpyh           r75, r11, r9
0000cb44  mpyh           r76, r9, r92
0000cb48  mpyu           r74, r92, r9
0000cb4c  a              r77, r79, r94
0000cb50  a              r80, r77, r78
0000cb54  a              r73, r75, r76
0000cb58  a              r81, r73, r74
0000cb5c  lnop
0000cb60  lr             r4, r81
0000cb64  brsl           lr, Et__Mem__FrameAllocator__Allocate
0000cb68  lr             r5, r81
0000cb6c  lnop
0000cb70  lr             r4, r3
0000cb74  lr             r3, r90
0000cb78  nop            r127
0000cb7c  brsl           lr, Et__StreamBuffer__SetCacheBuffer
0000cb80  lr             r4, r80
0000cb84  lr             r3, r82
0000cb88  il             r5, 0x10
0000cb8c  brsl           lr, Et__Mem__FrameAllocator__Allocate
0000cb90  lr             r5, r80
0000cb94  lnop
0000cb98  lr             r4, r3
0000cb9c  lr             r3, r89
0000cba0  brsl           lr, Et__StreamBuffer__SetCacheBuffer
0000cba4  il             r72, 8
0000cba8  ai             r71, r89, 8
0000cbac  lqx            r70, r89, r72
0000cbb0  rotqby         r91, r70, r71
0000cbb4  brz            r91, unk_D568
0000cbb8  clgt           r13, r91, r92
0000cbbc  lqd            r16, 0x20(r89)
0000cbc0  selb           r94, r91, r92, r13
0000cbc4  rotqby         r80, r16, r89
0000cbc8  clgt           r3, r80, r87
0000cbcc  brnz           r3, unk_D5F8
0000cbd0  il             r21, 0x2C
0000cbd4  ai             r20, r89, 0x2C
0000cbd8  lqx            r19, r89, r21
0000cbdc  rotqby         r13, r19, r20
0000cbe0  a              r18, r80, r13
0000cbe4  clgt           r17, r18, r87
0000cbe8  nop            r127
0000cbec  brnz           r17, unk_CE60
0000cbf0  il             r41, 0x3C
0000cbf4  hbrr           unk_CC6C, Et__StreamBuffer__CompressCacheBuffer
0000cbf8  il             r40, 0xC
0000cbfc  lqd            r39, 0x30(r89)
0000cc00  ai             r36, r89, 0x3C
0000cc04  lqx            r35, r89, r41
0000cc08  ai             r34, r89, 0xC
0000cc0c  lqx            r33, r89, r40
0000cc10  lqd            r38, 0x10(r89)
0000cc14  rotqby         r37, r39, r89
0000cc18  rotqby         r30, r35, r36
0000cc1c  rotqby         r32, r33, r34
0000cc20  rotqby         r26, r38, r89
0000cc24  andi           r25, r37, 0x40
0000cc28  lqd            r29, 0x10(r30)
0000cc2c  and            r31, r32, r96
0000cc30  ceqi           r27, r31, 0
0000cc34  rotqby         r28, r29, r30
0000cc38  selb           r81, r28, r26, r27
0000cc3c  brz            r25, unk_CD28
0000cc40  il             r72, 0x28
0000cc44  lr             r3, r89
0000cc48  ai             r71, r89, 0x28
0000cc4c  lnop
0000cc50  a              r68, r80, r13
0000cc54  lqx            r70, r89, r72
0000cc58  rotqby         r69, r70, r71
0000cc5c  sf             r66, r80, r69
0000cc60  clgt           r67, r68, r69
0000cc64  lnop
0000cc68  selb           r82, r13, r66, r67
0000cc6c  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
0000cc70  il             r64, 4
0000cc74  lqd            r63, 0x20(r89)
0000cc78  il             r65, 0x1C
0000cc7c  hbrr           unk_CCD4, JobDmaLargeCmd
0000cc80  mpyh           r56, r81, r82
0000cc84  lqx            r59, r89, r64
0000cc88  mpyh           r57, r82, r81
0000cc8c  lqx            r61, r89, r65
0000cc90  mpyu           r55, r81, r82
0000cc94  lqr            r6, 0x1A590
0000cc98  ai             r60, r89, 4
0000cc9c  lnop
0000cca0  ai             r62, r89, 0x1C
0000cca4  rotqby         r58, r63, r89
0000cca8  il             r7, 0x20
0000ccac  rotqby         r49, r59, r60
0000ccb0  rotqby         r3, r61, r62
0000ccb4  mpyh           r52, r81, r58
0000ccb8  mpyh           r53, r58, r81
0000ccbc  mpyu           r51, r81, r58
0000ccc0  a              r54, r56, r57
0000ccc4  a              r5, r54, r55
0000ccc8  a              r50, r52, r53
0000cccc  a              r48, r50, r51
0000ccd0  a              r4, r48, r49
0000ccd4  brsl           lr, JobDmaLargeCmd
0000ccd8  lqr            r47, 0x1A590
0000ccdc  shl            r46, r97, r47
0000cce0  brsl           r3, unk_CCE4
0000cce4  ai             r3, r3, 8
0000cce8  bid            r3
0000ccec  wrch           ch22, r46
0000ccf0  wrch           ch23, r93
0000ccf4  rdch           r2, ch24
0000ccf8  brsl           r2, unk_CCFC
0000ccfc  ai             r2, r2, 8
0000cd00  bie            r2
0000cd04  lqr            r44, 0x1A5B0
0000cd08  il             r45, 0x2C
0000cd0c  lnop
0000cd10  ai             r7, r89, 0x2C
0000cd14  lqx            r42, r89, r45
0000cd18  ai             r43, r44, 1
0000cd1c  stqr           r43, 0x1A5B0
0000cd20  nop            r127
0000cd24  rotqby         r13, r42, r7
0000cd28  il             r30, 0x24
0000cd2c  lqd            r6, 0x20(r89)
0000cd30  ai             r27, r89, 0x24
0000cd34  lqd            r29, 0x30(r89)
0000cd38  il             r28, 4
0000cd3c  lqx            r25, r89, r30
0000cd40  mpyh           r16, r81, r13
0000cd44  cwd            r19, 0(r89)
0000cd48  mpyh           r17, r13, r81
0000cd4c  lqx            r8, r89, r28
0000cd50  ai             r18, r89, 4
0000cd54  il             r2, 0x1C
0000cd58  mpyu           r21, r81, r13
0000cd5c  shufb          r24, r98, r29, r19
0000cd60  ai             r12, r89, 0x1C
0000cd64  rotqby         r22, r25, r27
0000cd68  il             r7, 0x40
0000cd6c  rotqby         r78, r8, r18
0000cd70  a              r5, r16, r17
0000cd74  stqd           r24, 0x30(r89)
0000cd78  sf             r23, r22, r87
0000cd7c  lnop
0000cd80  heqi           lr, r13, 0
0000cd84  hbrr           unk_CDCC, unk_CDA8
0000cd88  clz            r18, r13
0000cd8c  clz            r15, r23
0000cd90  il             r16, 1
0000cd94  fsmbi          r14, 0
0000cd98  sf             r18, r15, r18
0000cd9c  lr             r20, r23
0000cda0  shl            r16, r16, r18
0000cda4  shl            r15, r13, r18
0000cda8  or             r9, r14, r16
0000cdac  rotqmbii       r16, r16, -1
0000cdb0  clgt           r17, r15, r20
0000cdb4  lnop
0000cdb8  sf             r18, r15, r20
0000cdbc  rotqmbii       r15, r15, -1
0000cdc0  selb           r14, r9, r14, r17
0000cdc4  lnop
0000cdc8  selb           r20, r18, r20, r17
0000cdcc  brnz           r16, loc_CDA8
0000cdd0  a              r3, r22, r23
0000cdd4  hbrr           unk_CE0C, JobDmaLargeCmd
0000cdd8  a              r5, r5, r21
0000cddc  sf             r10, r20, r3
0000cde0  mpyh           r4, r81, r10
0000cde4  shufb          r15, r10, r6, r19
0000cde8  mpyh           r9, r10, r81
0000cdec  mpyu           r14, r81, r10
0000cdf0  stqd           r15, 0x20(r89)
0000cdf4  lqx            r79, r89, r2
0000cdf8  lqr            r6, 0x1A580
0000cdfc  a              r11, r4, r9
0000ce00  a              r77, r11, r14
0000ce04  rotqby         r3, r79, r12
0000ce08  a              r4, r77, r78
0000ce0c  brsl           lr, JobDmaLargeCmd
0000ce10  hbrr           unk_CE50, Et__StreamBuffer__DecompressCacheBuffer
0000ce14  lqr            r76, 0x1A580
0000ce18  shl            r75, r97, r76
0000ce1c  brsl           r3, unk_CE20
0000ce20  ai             r3, r3, 8
0000ce24  bid            r3
0000ce28  wrch           ch22, r75
0000ce2c  wrch           ch23, r93
0000ce30  rdch           r2, ch24
0000ce34  brsl           r2, unk_CE38
0000ce38  ai             r2, r2, 8
0000ce3c  bie            r2
0000ce40  lqr            r74, 0x1A5A0
0000ce44  lr             r3, r89
0000ce48  ai             r73, r74, 1
0000ce4c  stqr           r73, 0x1A5A0
0000ce50  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
0000ce54  lqd            r81, 0x20(r89)
0000ce58  nop            r127
0000ce5c  rotqby         r80, r81, r89
0000ce60  sf             r43, r80, r87
0000ce64  lqd            r50, 0x30(r89)
0000ce68  il             r52, 0x1C
0000ce6c  lqd            r48, 0x10(r89)
0000ce70  il             r51, 0x54
0000ce74  cwd            r47, 0(r89)
0000ce78  ai             r7, r89, 0x1C
0000ce7c  lqx            r42, r89, r52
0000ce80  ai             r41, r89, 0x54
0000ce84  lqx            r40, r89, r51
0000ce88  rotqby         r49, r50, r89
0000ce8c  rotqby         r44, r48, r89
0000ce90  rotqby         r36, r42, r7
0000ce94  ori            r46, r49, 0x40
0000ce98  mpyh           r38, r43, r44
0000ce9c  rotqby         r32, r40, r41
0000cea0  mpyh           r39, r44, r43
0000cea4  shufb          r13, r46, r50, r47
0000cea8  mpyu           r26, r43, r44
0000ceac  stqd           r13, 0x30(r89)
0000ceb0  lqd            r34, 0x20(r90)
0000ceb4  a              r37, r38, r39
0000ceb8  a              r35, r37, r26
0000cebc  lnop
0000cec0  a              r33, r35, r36
0000cec4  rotqby         r80, r34, r90
0000cec8  a              r81, r33, r32
0000cecc  clgt           r31, r80, r88
0000ced0  brnz           r31, unk_D5E4
0000ced4  il             r57, 0x2C
0000ced8  ai             r56, r90, 0x2C
0000cedc  lqx            r55, r90, r57
0000cee0  rotqby         r13, r55, r56
0000cee4  a              r54, r80, r13
0000cee8  clgt           r53, r54, r88
0000ceec  brnz           r53, unk_D160
0000cef0  il             r76, 0x3C
0000cef4  hbrr           unk_CF6C, Et__StreamBuffer__CompressCacheBuffer
0000cef8  il             r75, 0xC
0000cefc  lqd            r74, 0x30(r90)
0000cf00  ai             r71, r90, 0x3C
0000cf04  lqx            r70, r90, r76
0000cf08  ai             r69, r90, 0xC
0000cf0c  lqx            r68, r90, r75
0000cf10  lqd            r73, 0x10(r90)
0000cf14  rotqby         r72, r74, r90
0000cf18  rotqby         r65, r70, r71
0000cf1c  rotqby         r67, r68, r69
0000cf20  rotqby         r62, r73, r90
0000cf24  andi           r61, r72, 0x40
0000cf28  lqd            r64, 0x10(r65)
0000cf2c  and            r66, r67, r96
0000cf30  ceqi           r82, r66, 0
0000cf34  rotqby         r63, r64, r65
0000cf38  selb           r82, r63, r62, r82
0000cf3c  brz            r61, unk_D028
0000cf40  il             r33, 0x28
0000cf44  lr             r3, r90
0000cf48  ai             r32, r90, 0x28
0000cf4c  lnop
0000cf50  a              r29, r80, r13
0000cf54  lqx            r31, r90, r33
0000cf58  rotqby         r30, r31, r32
0000cf5c  sf             r6, r80, r30
0000cf60  clgt           r28, r29, r30
0000cf64  lnop
0000cf68  selb           r80, r13, r6, r28
0000cf6c  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
0000cf70  il             r25, 4
0000cf74  lqd            r8, 0x20(r90)
0000cf78  il             r27, 0x1C
0000cf7c  hbrr           unk_CFD4, JobDmaLargeCmd
0000cf80  mpyh           r23, r82, r80
0000cf84  lqx            r17, r90, r25
0000cf88  mpyh           r10, r80, r82
0000cf8c  lqx            r3, r90, r27
0000cf90  mpyu           r22, r82, r80
0000cf94  lqr            r6, 0x1A590
0000cf98  ai             r18, r90, 4
0000cf9c  lnop
0000cfa0  ai             r24, r90, 0x1C
0000cfa4  rotqby         r16, r8, r90
0000cfa8  il             r7, 0x20
0000cfac  rotqby         r2, r17, r18
0000cfb0  rotqby         r3, r3, r24
0000cfb4  mpyh           r20, r82, r16
0000cfb8  mpyh           r21, r16, r82
0000cfbc  mpyu           r19, r82, r16
0000cfc0  a              r5, r23, r10
0000cfc4  a              r5, r5, r22
0000cfc8  a              r15, r20, r21
0000cfcc  a              r9, r15, r19
0000cfd0  a              r4, r9, r2
0000cfd4  brsl           lr, JobDmaLargeCmd
0000cfd8  lqr            r4, 0x1A590
0000cfdc  shl            r14, r97, r4
0000cfe0  brsl           r3, unk_CFE4
0000cfe4  ai             r3, r3, 8
0000cfe8  bid            r3
0000cfec  wrch           ch22, r14
0000cff0  wrch           ch23, r93
0000cff4  rdch           r2, ch24
0000cff8  brsl           r2, unk_CFFC
0000cffc  ai             r2, r2, 8
0000d000  bie            r2
0000d004  lqr            r12, 0x1A5B0
0000d008  il             r11, 0x2C
0000d00c  lnop
0000d010  ai             r78, r90, 0x2C
0000d014  lqx            r77, r90, r11
0000d018  ai             r79, r12, 1
0000d01c  stqr           r79, 0x1A5B0
0000d020  nop            r127
0000d024  rotqby         r13, r77, r78
0000d028  il             r66, 0x24
0000d02c  lqd            r49, 0x20(r90)
0000d030  ai             r7, r90, 0x24
0000d034  lqd            r65, 0x30(r90)
0000d038  il             r64, 4
0000d03c  lqx            r63, r90, r66
0000d040  il             r47, 0x1C
0000d044  cwd            r50, 0(r90)
0000d048  mpyh           r57, r82, r13
0000d04c  lqx            r59, r90, r64
0000d050  mpyh           r58, r13, r82
0000d054  mpyu           r54, r82, r13
0000d058  ai             r60, r90, 4
0000d05c  shufb          r61, r98, r65, r50
0000d060  ai             r41, r90, 0x1C
0000d064  rotqby         r55, r63, r7
0000d068  il             r7, 0x40
0000d06c  rotqby         r39, r59, r60
0000d070  stqd           r61, 0x30(r90)
0000d074  sf             r56, r55, r88
0000d078  a              r53, r57, r58
0000d07c  lnop
0000d080  heqi           lr, r13, 0
0000d084  hbrr           unk_D0CC, unk_D0A8
0000d088  clz            r18, r13
0000d08c  clz            r15, r56
0000d090  il             r16, 1
0000d094  fsmbi          r14, 0
0000d098  sf             r18, r15, r18
0000d09c  lr             r51, r56
0000d0a0  shl            r16, r16, r18
0000d0a4  shl            r15, r13, r18
0000d0a8  or             r9, r14, r16
0000d0ac  rotqmbii       r16, r16, -1
0000d0b0  clgt           r17, r15, r51
0000d0b4  lnop
0000d0b8  sf             r18, r15, r51
0000d0bc  rotqmbii       r15, r15, -1
0000d0c0  selb           r14, r9, r14, r17
0000d0c4  lnop
0000d0c8  selb           r51, r18, r51, r17
0000d0cc  brnz           r16, loc_D0A8
0000d0d0  a              r52, r55, r56
0000d0d4  hbrr           unk_D10C, JobDmaLargeCmd
0000d0d8  a              r5, r53, r54
0000d0dc  sf             r48, r51, r52
0000d0e0  mpyh           r45, r82, r48
0000d0e4  shufb          r44, r48, r49, r50
0000d0e8  mpyh           r46, r48, r82
0000d0ec  mpyu           r43, r82, r48
0000d0f0  stqd           r44, 0x20(r90)
0000d0f4  lqx            r40, r90, r47
0000d0f8  lqr            r6, 0x1A580
0000d0fc  a              r42, r45, r46
0000d100  a              r38, r42, r43
0000d104  rotqby         r3, r40, r41
0000d108  a              r4, r38, r39
0000d10c  brsl           lr, JobDmaLargeCmd
0000d110  hbrr           unk_D150, Et__StreamBuffer__DecompressCacheBuffer
0000d114  lqr            r26, 0x1A580
0000d118  shl            r37, r97, r26
0000d11c  brsl           r3, unk_D120
0000d120  ai             r3, r3, 8
0000d124  bid            r3
0000d128  wrch           ch22, r37
0000d12c  wrch           ch23, r93
0000d130  rdch           r2, ch24
0000d134  brsl           r2, unk_D138
0000d138  ai             r2, r2, 8
0000d13c  bie            r2
0000d140  lqr            r36, 0x1A5A0
0000d144  lr             r3, r90
0000d148  ai             r35, r36, 1
0000d14c  stqr           r35, 0x1A5A0
0000d150  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
0000d154  lqd            r34, 0x20(r90)
0000d158  nop            r127
0000d15c  rotqby         r80, r34, r90
0000d160  sf             r78, r80, r88
0000d164  lqd            r11, 0x10(r90)
0000d168  il             r19, 0x1C
0000d16c  hbrr           unk_D1DC, unk_D554
0000d170  il             r15, 0x54
0000d174  lqd            r4, 0x30(r90)
0000d178  ai             r2, r90, 0x1C
0000d17c  lqx            r9, r90, r19
0000d180  ai             r14, r90, 0x54
0000d184  lqx            r12, r90, r15
0000d188  shli           r13, r94, 3
0000d18c  cwd            r76, 0(r90)
0000d190  ila            r30, unk_10203
0000d194  rotqby         r79, r11, r90
0000d198  ilhu           r31, 0x8000
0000d19c  lnop
0000d1a0  il             r33, 0x280
0000d1a4  rotqby         r77, r4, r90
0000d1a8  a              r32, r81, r13
0000d1ac  rotqby         r69, r9, r2
0000d1b0  mpyh           r62, r78, r79
0000d1b4  rotqby         r82, r12, r14
0000d1b8  mpyh           r73, r79, r78
0000d1bc  mpyu           r71, r78, r79
0000d1c0  ori            r75, r77, 0x80
0000d1c4  shufb          r72, r75, r4, r76
0000d1c8  a              r70, r62, r73
0000d1cc  stqd           r72, 0x30(r90)
0000d1d0  a              r68, r70, r71
0000d1d4  a              r67, r68, r69
0000d1d8  a              r80, r67, r82
0000d1dc  br             unk_D554
0000d1e0  il             r76, 4
0000d1e4  lqd            r73, 0(r80)
0000d1e8  il             r49, 8
0000d1ec  lqd            r12, 0(r81)
0000d1f0  ai             r47, r87, 1
0000d1f4  cwd            r52, 0(r81)
0000d1f8  ai             r19, r87, 2
0000d1fc  cwd            r48, 4(r81)
0000d200  ai             r59, r87, 3
0000d204  cwd            r35, 8(r81)
0000d208  ai             r24, r87, 4
0000d20c  lnop
0000d210  il             r42, 0xC
0000d214  shufb          r10, r73, r73, r30
0000d218  il             r9, 0x14
0000d21c  rotqbyi        r62, r73, 4
0000d220  il             r60, 0x18
0000d224  rotqbyi        r70, r73, 8
0000d228  il             r56, 0x1C
0000d22c  rotqbyi        r44, r73, 0xC
0000d230  fm             r45, r85, r10
0000d234  cwd            r10, 0xC(r81)
0000d238  il             r18, 0x24
0000d23c  shufb          r25, r62, r62, r30
0000d240  il             r73, 0x28
0000d244  shufb          r34, r70, r70, r30
0000d248  ai             r62, r87, 5
0000d24c  shufb          r21, r44, r44, r30
0000d250  il             r70, 0x2C
0000d254  ai             r44, r87, 6
0000d258  fma            r29, r84, r25, r45
0000d25c  ai             r88, r88, 0x28
0000d260  il             r45, 0x34
0000d264  il             r25, 0x38
0000d268  fma            r22, r83, r34, r29
0000d26c  ai             r29, r87, 7
0000d270  il             r34, 0x3C
0000d274  fma            r2, r86, r21, r22
0000d278  rotqbyi        r20, r2, 8
0000d27c  shufb          r4, r20, r20, r30
0000d280  rotmai         r15, r4, -0x1F
0000d284  or             r11, r15, r31
0000d288  xor            r79, r4, r11
0000d28c  rotmi          r14, r79, -4
0000d290  shufb          r78, r14, r12, r52
0000d294  stqd           r78, 0(r81)
0000d298  lqx            r77, r81, r76
0000d29c  shufb          r13, r87, r77, r48
0000d2a0  ai             r87, r87, 8
0000d2a4  stqx           r13, r81, r76
0000d2a8  lqd            r74, 0x50(r80)
0000d2ac  lqx            r51, r81, r49
0000d2b0  shufb          r72, r74, r74, r30
0000d2b4  rotqbyi        r71, r74, 4
0000d2b8  rotqbyi        r69, r74, 8
0000d2bc  rotqbyi        r68, r74, 0xC
0000d2c0  fm             r67, r85, r72
0000d2c4  shufb          r82, r71, r71, r30
0000d2c8  shufb          r65, r69, r69, r30
0000d2cc  shufb          r7, r68, r68, r30
0000d2d0  fma            r66, r84, r82, r67
0000d2d4  fma            r64, r83, r65, r66
0000d2d8  fma            r63, r86, r7, r64
0000d2dc  rotqbyi        r61, r63, 8
0000d2e0  shufb          r55, r61, r61, r30
0000d2e4  rotmai         r58, r55, -0x1F
0000d2e8  or             r57, r58, r31
0000d2ec  xor            r54, r55, r57
0000d2f0  rotmi          r53, r54, -4
0000d2f4  shufb          r50, r53, r51, r35
0000d2f8  stqx           r50, r81, r49
0000d2fc  lqx            r46, r81, r42
0000d300  hbrr           unk_D558, loc_D1E0
0000d304  shufb          r43, r47, r46, r10
0000d308  stqx           r43, r81, r42
0000d30c  lqd            r40, 0xA0(r80)
0000d310  lqd            r20, 0x10(r81)
0000d314  shufb          r39, r40, r40, r30
0000d318  rotqbyi        r38, r40, 4
0000d31c  rotqbyi        r26, r40, 8
0000d320  rotqbyi        r37, r40, 0xC
0000d324  fm             r36, r85, r39
0000d328  shufb          r28, r38, r38, r30
0000d32c  shufb          r6, r26, r26, r30
0000d330  shufb          r8, r37, r37, r30
0000d334  fma            r3, r84, r28, r36
0000d338  fma            r27, r83, r6, r3
0000d33c  fma            r17, r86, r8, r27
0000d340  rotqbyi        r16, r17, 8
0000d344  shufb          r22, r16, r16, r30
0000d348  rotmai         r23, r22, -0x1F
0000d34c  or             r5, r23, r31
0000d350  xor            r21, r22, r5
0000d354  rotmi          r2, r21, -4
0000d358  shufb          r15, r2, r20, r52
0000d35c  stqd           r15, 0x10(r81)
0000d360  lqx            r11, r81, r9
0000d364  shufb          r4, r19, r11, r48
0000d368  stqx           r4, r81, r9
0000d36c  lqd            r14, 0xF0(r80)
0000d370  lqx            r63, r81, r60
0000d374  shufb          r12, r14, r14, r30
0000d378  rotqbyi        r78, r14, 4
0000d37c  rotqbyi        r77, r14, 8
0000d380  rotqbyi        r13, r14, 0xC
0000d384  fm             r76, r85, r12
0000d388  shufb          r75, r78, r78, r30
0000d38c  shufb          r72, r77, r77, r30
0000d390  shufb          r69, r13, r13, r30
0000d394  fma            r74, r84, r75, r76
0000d398  fma            r71, r83, r72, r74
0000d39c  fma            r68, r86, r69, r71
0000d3a0  rotqbyi        r67, r68, 8
0000d3a4  shufb          r65, r67, r67, r30
0000d3a8  rotmai         r82, r65, -0x1F
0000d3ac  or             r66, r82, r31
0000d3b0  xor            r64, r65, r66
0000d3b4  rotmi          r7, r64, -4
0000d3b8  shufb          r61, r7, r63, r35
0000d3bc  stqx           r61, r81, r60
0000d3c0  lqx            r58, r81, r56
0000d3c4  shufb          r57, r59, r58, r10
0000d3c8  stqx           r57, r81, r56
0000d3cc  lqd            r54, 0x140(r80)
0000d3d0  lqd            r27, 0x20(r81)
0000d3d4  shufb          r53, r54, r54, r30
0000d3d8  rotqbyi        r51, r54, 4
0000d3dc  rotqbyi        r50, r54, 8
0000d3e0  rotqbyi        r49, r54, 0xC
0000d3e4  fm             r47, r85, r53
0000d3e8  shufb          r46, r51, r51, r30
0000d3ec  shufb          r42, r50, r50, r30
0000d3f0  shufb          r40, r49, r49, r30
0000d3f4  fma            r43, r84, r46, r47
0000d3f8  fma            r41, r83, r42, r43
0000d3fc  fma            r39, r86, r40, r41
0000d400  rotqbyi        r38, r39, 8
0000d404  shufb          r36, r38, r38, r30
0000d408  rotmai         r26, r36, -0x1F
0000d40c  or             r37, r26, r31
0000d410  xor            r28, r36, r37
0000d414  rotmi          r6, r28, -4
0000d418  shufb          r8, r6, r27, r52
0000d41c  stqd           r8, 0x20(r81)
0000d420  lqx            r3, r81, r18
0000d424  shufb          r17, r24, r3, r48
0000d428  stqx           r17, r81, r18
0000d42c  lqd            r23, 0x190(r80)
0000d430  lqx            r75, r81, r73
0000d434  shufb          r5, r23, r23, r30
0000d438  rotqbyi        r22, r23, 4
0000d43c  rotqbyi        r21, r23, 8
0000d440  rotqbyi        r2, r23, 0xC
0000d444  fm             r20, r85, r5
0000d448  shufb          r19, r22, r22, r30
0000d44c  shufb          r11, r21, r21, r30
0000d450  shufb          r9, r2, r2, r30
0000d454  fma            r15, r84, r19, r20
0000d458  fma            r4, r83, r11, r15
0000d45c  fma            r79, r86, r9, r4
0000d460  rotqbyi        r14, r79, 8
0000d464  shufb          r77, r14, r14, r30
0000d468  rotmai         r12, r77, -0x1F
0000d46c  or             r78, r12, r31
0000d470  xor            r13, r77, r78
0000d474  rotmi          r76, r13, -4
0000d478  shufb          r74, r76, r75, r35
0000d47c  stqx           r74, r81, r73
0000d480  lqx            r72, r81, r70
0000d484  shufb          r71, r62, r72, r10
0000d488  stqx           r71, r81, r70
0000d48c  lqd            r68, 0x1E0(r80)
0000d490  lqd            r50, 0x30(r81)
0000d494  shufb          r67, r68, r68, r30
0000d498  rotqbyi        r82, r68, 4
0000d49c  rotqbyi        r66, r68, 8
0000d4a0  rotqbyi        r65, r68, 0xC
0000d4a4  fm             r64, r85, r67
0000d4a8  shufb          r7, r82, r82, r30
0000d4ac  shufb          r61, r66, r66, r30
0000d4b0  shufb          r59, r65, r65, r30
0000d4b4  fma            r63, r84, r7, r64
0000d4b8  fma            r60, r83, r61, r63
0000d4bc  fma            r58, r86, r59, r60
0000d4c0  rotqbyi        r57, r58, 8
0000d4c4  shufb          r54, r57, r57, r30
0000d4c8  rotmai         r56, r54, -0x1F
0000d4cc  or             r55, r56, r31
0000d4d0  xor            r53, r54, r55
0000d4d4  rotmi          r51, r53, -4
0000d4d8  shufb          r49, r51, r50, r52
0000d4dc  stqd           r49, 0x30(r81)
0000d4e0  lqx            r47, r81, r45
0000d4e4  shufb          r46, r44, r47, r48
0000d4e8  stqx           r46, r81, r45
0000d4ec  lqd            r42, 0x230(r80)
0000d4f0  a              r80, r80, r33
0000d4f4  lqx            r22, r81, r25
0000d4f8  shufb          r41, r42, r42, r30
0000d4fc  rotqbyi        r40, r42, 4
0000d500  rotqbyi        r39, r42, 8
0000d504  rotqbyi        r38, r42, 0xC
0000d508  fm             r26, r85, r41
0000d50c  shufb          r37, r40, r40, r30
0000d510  shufb          r28, r39, r39, r30
0000d514  shufb          r27, r38, r38, r30
0000d518  fma            r36, r84, r37, r26
0000d51c  fma            r6, r83, r28, r36
0000d520  fma            r8, r86, r27, r6
0000d524  rotqbyi        r24, r8, 8
0000d528  shufb          r17, r24, r24, r30
0000d52c  rotmai         r3, r17, -0x1F
0000d530  or             r18, r3, r31
0000d534  xor            r16, r17, r18
0000d538  rotmi          r23, r16, -4
0000d53c  shufb          r5, r23, r22, r35
0000d540  stqx           r5, r81, r25
0000d544  lqx            r21, r81, r34
0000d548  shufb          r20, r29, r21, r10
0000d54c  stqx           r20, r81, r34
0000d550  ai             r81, r81, 0x40
0000d554  clgt           r35, r32, r81
0000d558  brnz           r35, loc_D1E0
0000d55c  sf             r91, r94, r91
0000d560  nop            r127
0000d564  brnz           r91, loc_CBB8
0000d568  lr             r3, r89
0000d56c  brsl           lr, Et__StreamBuffer__WriteBackCache_0
0000d570  lr             r3, r95
0000d574  brsl           lr, Et__RadixSorter__Sort
0000d578  lqd            lr, 0x190(sp)
0000d57c  ai             sp, sp, 0x180
0000d580  lqd            r80, -0x10(sp)
0000d584  lqd            r81, -0x20(sp)
0000d588  lqd            r82, -0x30(sp)
0000d58c  hbr            unk_D5D8, lr
0000d590  lqd            r83, -0x40(sp)
0000d594  lqd            r84, -0x50(sp)
0000d598  lqd            r85, -0x60(sp)
0000d59c  lqd            r86, -0x70(sp)
0000d5a0  lqd            r87, -0x80(sp)
0000d5a4  lqd            r88, -0x90(sp)
0000d5a8  lqd            r89, -0xA0(sp)
0000d5ac  lqd            r90, -0xB0(sp)
0000d5b0  lqd            r91, -0xC0(sp)
0000d5b4  lqd            r92, -0xD0(sp)
0000d5b8  lqd            r93, -0xE0(sp)
0000d5bc  lqd            r94, -0xF0(sp)
0000d5c0  lqd            r95, -0x100(sp)
0000d5c4  lqd            r96, -0x110(sp)
0000d5c8  lqd            r97, -0x120(sp)
0000d5cc  lqd            r98, -0x130(sp)
0000d5d0  hbrp
0000d5d4  lqd            r126, -0x140(sp)
0000d5d8  bi             lr
0000d5dc  il             r90, 0
0000d5e0  br             loc_CA68
0000d5e4  il             r60, 0x2C
0000d5e8  ai             r59, r90, 0x2C
0000d5ec  lqx            r58, r90, r60
0000d5f0  rotqby         r13, r58, r59
0000d5f4  br             loc_CEF0
0000d5f8  il             r24, 0x2C
0000d5fc  ai             r23, r89, 0x2C
0000d600  lqx            r22, r89, r24
0000d604  rotqby         r13, r22, r23
0000d608  nop            r127
0000d60c  br             loc_CBF0
0000d610  ceqi           r52, r8, -1
0000d614  fsmbi          r90, 0
0000d618  brnz           r52, unk_D630
0000d61c  lr             r6, r10
0000d620  a              r54, r6, r7
0000d624  lqx            r53, r6, r7
0000d628  nop            r127
0000d62c  rotqby         r90, r53, r54
0000d630  ilhu           r57, 0xA3C1
0000d634  lqd            r60, 0(r7)
0000d638  il             r6, 0
0000d63c  hbrr           unk_D664, unk_D684
0000d640  iohl           r57, 0xE36D
0000d644  fsmbi          r8, 0
0000d648  lr             r5, r7
0000d64c  fsmbi          r10, 0
0000d650  lr             r11, r57
0000d654  rotqby         r59, r60, r7
0000d658  lqd            r58, 0(r59)
0000d65c  rotqby         r56, r58, r59
0000d660  ceq            r55, r56, r57
0000d664  brz            r55, unk_D684
0000d668  br             unk_D6A8
0000d66c  lqd            r65, 0(r5)
0000d670  rotqby         r64, r65, r5
0000d674  lqd            r63, 0(r64)
0000d678  rotqby         r62, r63, r64
0000d67c  ceq            r61, r62, r11
0000d680  brnz           r61, unk_D69C
0000d684  ai             r8, r8, 1
0000d688  ai             r5, r5, 4
0000d68c  ceq            r66, r8, r9
0000d690  ai             r10, r10, 4
0000d694  brz            r66, loc_D66C
0000d698  br             loc_CA68
0000d69c  ceqi           r67, r8, -1
0000d6a0  brnz           r67, loc_CA68
0000d6a4  lr             r6, r10
0000d6a8  a              r69, r7, r6
0000d6ac  lqx            r68, r7, r6
0000d6b0  rotqby         r89, r68, r69
0000d6b4  br             loc_CA70

Etc::Fur::RibbonRenderStage::BuildGeometry
0000d6b8  il             r33, -0x6E0
0000d6bc  lqd            r31, 0(r3)
0000d6c0  il             r11, 4
0000d6c4  stqd           r88, var_90(sp)
0000d6c8  il             r32, 8
0000d6cc  stqd           r93, var_E0(sp)
0000d6d0  ai             r26, r3, 4
0000d6d4  stqd           r122, var_2B0(sp)
0000d6d8  il             r27, 0xC
0000d6dc  stqd           lr, arg_10(sp)
0000d6e0  ai             r14, r3, 8
0000d6e4  stqd           r80, var_10(sp)
0000d6e8  ai             r15, r3, 0xC
0000d6ec  stqd           r81, var_20(sp)
0000d6f0  il             r20, 0x1C
0000d6f4  stqd           r82, var_30(sp)
0000d6f8  il             r19, 0x14
0000d6fc  hbrp
0000d700  ai             r12, r3, 0x1C
0000d704  stqd           r83, var_40(sp)
0000d708  stqd           r84, var_50(sp)
0000d70c  stqd           r85, var_60(sp)
0000d710  stqd           r86, var_70(sp)
0000d714  stqd           r87, var_80(sp)
0000d718  stqd           r89, var_A0(sp)
0000d71c  stqd           r90, var_B0(sp)
0000d720  stqd           r91, var_C0(sp)
0000d724  stqd           r92, var_D0(sp)
0000d728  stqd           r94, var_F0(sp)
0000d72c  stqd           r95, var_100(sp)
0000d730  stqd           r96, var_110(sp)
0000d734  stqd           r97, var_120(sp)
0000d738  stqd           r98, var_130(sp)
0000d73c  stqd           r99, var_140(sp)
0000d740  stqd           r100, var_150(sp)
0000d744  hbrp
0000d748  stqd           r101, var_160(sp)
0000d74c  stqd           r102, var_170(sp)
0000d750  stqd           r103, var_180(sp)
0000d754  stqd           r104, var_190(sp)
0000d758  stqd           r105, var_1A0(sp)
0000d75c  stqd           r106, var_1B0(sp)
0000d760  stqd           r107, var_1C0(sp)
0000d764  stqd           r108, var_1D0(sp)
0000d768  stqd           r109, var_1E0(sp)
0000d76c  stqd           r110, var_1F0(sp)
0000d770  stqd           r111, var_200(sp)
0000d774  stqd           r112, var_210(sp)
0000d778  stqd           r113, var_220(sp)
0000d77c  stqd           r114, var_230(sp)
0000d780  stqd           r115, var_240(sp)
0000d784  stqd           r116, var_250(sp)
0000d788  hbrp
0000d78c  stqd           r117, var_260(sp)
0000d790  stqd           r118, var_270(sp)
0000d794  stqd           r119, var_280(sp)
0000d798  stqd           r120, var_290(sp)
0000d79c  stqd           r121, var_2A0(sp)
0000d7a0  stqd           r123, var_2C0(sp)
0000d7a4  stqd           r124, var_2D0(sp)
0000d7a8  stqd           r125, var_2E0(sp)
0000d7ac  stqd           r126, var_2F0(sp)
0000d7b0  stqd           r127, var_300(sp)
0000d7b4  stqd           sp, var_6E0(sp)
0000d7b8  a              sp, sp, r33
0000d7bc  lqx            r25, r3, r11
0000d7c0  rotqby         r29, r31, r3
0000d7c4  lqd            r28, arg_40(sp)
0000d7c8  cwd            r30, arg_0(sp)
0000d7cc  lqx            r18, r3, r32
0000d7d0  cwd            r23, arg_0+4(sp)
0000d7d4  rotqby         r21, r25, r26
0000d7d8  lqx            r8, r3, r27
0000d7dc  shufb          r22, r29, r28, r30
0000d7e0  cwd            r13, arg_0+8(sp)
0000d7e4  rotqby         r16, r18, r14
0000d7e8  lqd            r24, 0x20(r3)
0000d7ec  shufb          r17, r21, r22, r23
0000d7f0  rotqby         r5, r8, r15
0000d7f4  lqx            r7, r3, r20
0000d7f8  lqx            r10, r3, r19
0000d7fc  shufb          r6, r16, r17, r13
0000d800  ai             r4, r5, 4
0000d804  rotqby         r93, r24, r3
0000d808  ai             r3, r3, 0x14
0000d80c  stqd           r6, arg_40(sp)
0000d810  lqx            r2, r5, r11
0000d814  rotqby         r88, r7, r12
0000d818  rotqby         r122, r10, r3
0000d81c  rotqby         r9, r2, r4
0000d820  nop            r127
0000d824  brz            r9, loc_D940
0000d828  il             r42, 0x18
0000d82c  hbrr           loc_D89C, loc_D874
0000d830  ai             r41, r5, 0x18
0000d834  fsmbi          r7, 0
0000d838  ilhu           r36, 0xB9D3
0000d83c  lqx            r40, r5, r42
0000d840  il             r8, 0
0000d844  fsmbi          r10, 0
0000d848  iohl           r36, 0x1B0A
0000d84c  lr             r11, r36
0000d850  nop            r127
0000d854  rotqby         r6, r40, r41
0000d858  lr             r4, r6
0000d85c  lqd            r39, 0(r6)
0000d860  rotqby         r38, r39, r6
0000d864  lqd            r37, 0(r38)
0000d868  rotqby         r35, r37, r38
0000d86c  ceq            r34, r35, r36
0000d870  brnz           r34, loc_D8B0
0000d874  ai             r8, r8, 1
0000d878  ai             r4, r4, 4
0000d87c  ceq            r48, r9, r8
0000d880  ai             r10, r10, 4
0000d884  brnz           r48, loc_FC90
0000d888  lqd            r47, 0(r4)
0000d88c  rotqby         r46, r47, r4
0000d890  lqd            r45, 0(r46)
0000d894  rotqby         r44, r45, r46
0000d898  ceq            r43, r44, r11
0000d89c  brz            r43, loc_D874
0000d8a0  ceqi           r49, r8, -1
0000d8a4  fsmbi          r121, 0
0000d8a8  brnz           r49, loc_D8C0
0000d8ac  lr             r7, r10
0000d8b0  a              r51, r6, r7
0000d8b4  lqx            r50, r6, r7
0000d8b8  nop            r127
0000d8bc  rotqby         r121, r50, r51
0000d8c0  ilhu           r54, 0x5508
0000d8c4  lqd            r57, 0(r6)
0000d8c8  il             r7, 0
0000d8cc  hbrr           loc_D920, loc_D8F8
0000d8d0  iohl           r54, 0xB4BA
0000d8d4  fsmbi          r8, 0
0000d8d8  lr             r5, r6
0000d8dc  fsmbi          r10, 0
0000d8e0  lr             r11, r54
0000d8e4  rotqby         r56, r57, r6
0000d8e8  lqd            r55, 0(r56)
0000d8ec  rotqby         r53, r55, r56
0000d8f0  ceq            r52, r53, r54
0000d8f4  brnz           r52, loc_D930
0000d8f8  ai             r8, r8, 1
0000d8fc  ai             r5, r5, 4
0000d900  ceq            r63, r9, r8
0000d904  ai             r10, r10, 4
0000d908  brnz           r63, loc_D944
0000d90c  lqd            r62, 0(r5)
0000d910  rotqby         r61, r62, r5
0000d914  lqd            r60, 0(r61)
0000d918  rotqby         r59, r60, r61
0000d91c  ceq            r58, r59, r11
0000d920  brz            r58, loc_D8F8
0000d924  ceqi           r64, r8, -1
0000d928  brnz           r64, loc_D944
0000d92c  lr             r7, r10
0000d930  a              r66, r7, r6
0000d934  lqx            r65, r7, r6
0000d938  rotqby         r92, r65, r66
0000d93c  br             loc_D948
0000d940  il             r121, 0
0000d944  il             r92, 0
0000d948  ai             r95, sp, arg_40
0000d94c  il             r4, 0x150
0000d950  lr             r3, r95
0000d954  lnop
0000d958  il             r5, 0x10
0000d95c  brsl           lr, Et__Mem__FrameAllocator__Allocate
0000d960  nop            r127
0000d964  hbrr           loc_D988, JobDmaLargeCmd
0000d968  il             r5, 0x150
0000d96c  lqd            r109, 0(r122)
0000d970  nop            r127
0000d974  lqr            r6, 0x1A580
0000d978  lr             r91, r3
0000d97c  il             r7, 0x40
0000d980  il             r96, 1
0000d984  rotqby         r4, r109, r122
0000d988  brsl           lr, JobDmaLargeCmd
0000d98c  hbrr           unk_D9E0, Et__Mem__FrameAllocator__Allocate
0000d990  lqr            r108, 0x1A580
0000d994  shl            r107, r96, r108
0000d998  brsl           r3, sub_D99C
0000d99c  ai             r3, r3, 8
0000d9a0  bid            r3
0000d9a4  il             r115, 2
0000d9a8  wrch           ch22, r107
0000d9ac  wrch           ch23, r115
0000d9b0  rdch           r2, ch24
0000d9b4  brsl           r2, unk_D9B8
0000d9b8  ai             r2, r2, 8
0000d9bc  bie            r2
0000d9c0  lqr            r106, 0x1A5A0
0000d9c4  il             r4, 0x150
0000d9c8  il             r5, 0x10
0000d9cc  lr             r3, r95
0000d9d0  il             r105, 8
0000d9d4  ai             r104, r122, 8
0000d9d8  ai             r90, r106, 1
0000d9dc  stqr           r90, 0x1A5A0
0000d9e0  brsl           lr, Et__Mem__FrameAllocator__Allocate
0000d9e4  hbrr           unk_DA08, JobDmaLargeCmd
0000d9e8  il             r5, 0x150
0000d9ec  lqx            r103, r122, r105
0000d9f0  nop            r127
0000d9f4  lqr            r6, 0x1A580
0000d9f8  nop            r127
0000d9fc  lr             r90, r3
0000da00  il             r7, 0x40
0000da04  rotqby         r4, r103, r104
0000da08  brsl           lr, JobDmaLargeCmd
0000da0c  hbrr           unk_DA5C, Et__Mem__FrameAllocator__Allocate
0000da10  lqr            r102, 0x1A580
0000da14  shl            r101, r96, r102
0000da18  brsl           r3, unk_DA1C
0000da1c  ai             r3, r3, 8
0000da20  bid            r3
0000da24  wrch           ch22, r101
0000da28  wrch           ch23, r115
0000da2c  rdch           r2, ch24
0000da30  brsl           r2, unk_DA34
0000da34  ai             r2, r2, 8
0000da38  bie            r2
0000da3c  lqr            r100, 0x1A5A0
0000da40  il             r4, 0x150
0000da44  il             r5, 0x10
0000da48  lr             r3, r95
0000da4c  il             r94, 4
0000da50  ai             r99, r122, 4
0000da54  ai             r89, r100, 1
0000da58  stqr           r89, 0x1A5A0
0000da5c  brsl           lr, Et__Mem__FrameAllocator__Allocate
0000da60  nop            r127
0000da64  hbrr           unk_DA88, JobDmaLargeCmd
0000da68  il             r5, 0x150
0000da6c  lqx            r98, r122, r94
0000da70  nop            r127
0000da74  lqr            r6, 0x1A580
0000da78  nop            r127
0000da7c  lr             r89, r3
0000da80  il             r7, 0x40
0000da84  rotqby         r4, r98, r99
0000da88  brsl           lr, JobDmaLargeCmd
0000da8c  hbrr           unk_DBBC, Et__Mem__FrameAllocator__GetFreeSizeBytes
0000da90  lqr            r97, 0x1A580
0000da94  shl            r79, r96, r97
0000da98  brsl           r2, unk_DA9C
0000da9c  ai             r2, r2, 8
0000daa0  bid            r2
0000daa4  wrch           ch22, r79
0000daa8  wrch           ch23, r115
0000daac  rdch           r2, ch24
0000dab0  brsl           r2, unk_DAB4
0000dab4  ai             r2, r2, 8
0000dab8  bie            r2
0000dabc  lqr            r36, 0x1A5A0
0000dac0  il             r86, 0xC
0000dac4  ilhu           r70, 0xCCCD
0000dac8  a              r67, r88, r93
0000dacc  lqd            r78, 0x10(r91)
0000dad0  iohl           r70, 0xCCCC
0000dad4  lqd            r77, 0x10(r90)
0000dad8  ai             r84, r122, 0xC
0000dadc  lqd            r76, 0x10(r89)
0000dae0  mpyu           r63, r88, r70
0000dae4  lqx            r75, r122, r86
0000dae8  mpyu           r62, r67, r70
0000daec  lqd            r74, 0x10(r121)
0000daf0  ilhu           r66, 0xCCCC
0000daf4  lqd            r71, 0x10(r92)
0000daf8  mpyhhu         r58, r67, r70
0000dafc  rotqby         r72, r78, r91
0000db00  iohl           r66, 0xCCCD
0000db04  rotqby         r73, r77, r90
0000db08  mpyhhu         r59, r88, r70
0000db0c  rotqby         r69, r76, r89
0000db10  mpyu           r56, r88, r66
0000db14  rotqby         r65, r75, r84
0000db18  mpyu           r54, r67, r66
0000db1c  rotqby         r60, r74, r121
0000db20  a              r68, r72, r73
0000db24  rotqby         r61, r71, r92
0000db28  mpyhhu         r6, r88, r66
0000db2c  a              r64, r68, r69
0000db30  mpyhhu         r51, r67, r66
0000db34  mpyh           r45, r64, r65
0000db38  mpyh           r46, r65, r64
0000db3c  shli           r57, r63, 0x10
0000db40  shli           r55, r62, 0x10
0000db44  mpyu           r38, r64, r65
0000db48  a              r40, r60, r61
0000db4c  rotmi          r53, r63, -0x10
0000db50  rotmi          r52, r62, -0x10
0000db54  shli           r50, r59, 0x10
0000db58  shli           r48, r58, 0x10
0000db5c  rotmi          r44, r59, -0x10
0000db60  rotmi          r42, r58, -0x10
0000db64  cg             r43, r56, r57
0000db68  cg             r41, r54, r55
0000db6c  a              r49, r56, r57
0000db70  a              r47, r54, r55
0000db74  shli           r39, r40, 2
0000db78  addx           r43, r6, r53
0000db7c  addx           r41, r51, r52
0000db80  cg             r35, r49, r50
0000db84  cg             r33, r47, r48
0000db88  a              r37, r45, r46
0000db8c  a              r3, r39, r40
0000db90  addx           r35, r43, r44
0000db94  addx           r33, r41, r42
0000db98  a              r32, r37, r38
0000db9c  ai             r34, r36, 1
0000dba0  rotmi          r81, r35, -2
0000dba4  lnop
0000dba8  rotmi          r82, r33, -2
0000dbac  stqr           r34, 0x1A5A0
0000dbb0  a              r80, r3, r32
0000dbb4  lr             r3, r95
0000dbb8  shli           r120, r81, 2
0000dbbc  brsl           lr, Et__Mem__FrameAllocator__GetFreeSizeBytes
0000dbc0  ai             r26, sp, 0x30
0000dbc4  lqd            r29, 0x30(sp)
0000dbc8  heqi           lr, r80, 0
0000dbcc  hbrr           unk_DC14, unk_DBF0
0000dbd0  clz            r11, r80
0000dbd4  clz            r8, r3
0000dbd8  il             r9, 1
0000dbdc  fsmbi          r31, 0
0000dbe0  sf             r11, r8, r11
0000dbe4  lr             r6, r3
0000dbe8  shl            r9, r9, r11
0000dbec  shl            r8, r80, r11
0000dbf0  or             r12, r31, r9
0000dbf4  rotqmbii       r9, r9, -1
0000dbf8  clgt           r10, r8, r6
0000dbfc  lnop
0000dc00  sf             r11, r8, r6
0000dc04  rotqmbii       r8, r8, -1
0000dc08  selb           r31, r12, r31, r10
0000dc0c  lnop
0000dc10  selb           r6, r11, r6, r10
0000dc14  brnz           r9, loc_DBF0
0000dc18  ai             r27, sp, 0x20
0000dc1c  lqd            r5, 0x20(sp)
0000dc20  shli           r116, r82, 2
0000dc24  cwd            r25, 0(sp)
0000dc28  lr             r3, r95
0000dc2c  lqd            r28, 0x10(r121)
0000dc30  andi           r30, r31, -4
0000dc34  hbrr           unk_DCAC, Et__Mem__FrameAllocator__Allocate
0000dc38  a              r120, r120, r81
0000dc3c  lnop
0000dc40  clgti          r85, r30, 4
0000dc44  shufb          r24, r30, r29, r25
0000dc48  a              r87, r116, r82
0000dc4c  shufb          r124, r94, r5, r25
0000dc50  selb           r127, r27, r26, r85
0000dc54  lqr            r85, xmmword_19AD0
0000dc58  il             r5, 0x10
0000dc5c  rotqby         r21, r28, r121
0000dc60  lr             r116, r93
0000dc64  stqd           r24, 0x30(sp)
0000dc68  nop            r127
0000dc6c  stqd           r124, 0x20(sp)
0000dc70  il             r124, 0x2000
0000dc74  lqd            r125, 0(r127)
0000dc78  rotqby         r119, r125, r127
0000dc7c  il             r125, 1
0000dc80  il             r127, 0x100
0000dc84  shli           r22, r119, 2
0000dc88  shufb          r23, r119, r24, r25
0000dc8c  a              r119, r22, r119
0000dc90  stqd           r23, 0x30(sp)
0000dc94  mpyh           r19, r119, r21
0000dc98  mpyh           r20, r21, r119
0000dc9c  mpyu           r14, r119, r21
0000dca0  a              r18, r19, r20
0000dca4  a              r83, r18, r14
0000dca8  lr             r4, r83
0000dcac  brsl           lr, Et__Mem__FrameAllocator__Allocate
0000dcb0  lr             r5, r83
0000dcb4  lnop
0000dcb8  lr             r4, r3
0000dcbc  lr             r3, r121
0000dcc0  nop            r127
0000dcc4  brsl           lr, Et__StreamBuffer__SetCacheBuffer
0000dcc8  lr             r5, r87
0000dccc  lr             r3, r121
0000dcd0  lr             r4, r120
0000dcd4  brsl           lr, Et__StreamBuffer__SetCacheElementRange
0000dcd8  lr             r3, r95
0000dcdc  lqd            r13, 0x10(r92)
0000dce0  il             r5, 0x10
0000dce4  hbrr           unk_DD04, Et__Mem__FrameAllocator__Allocate
0000dce8  rotqby         r17, r13, r92
0000dcec  mpyh           r15, r119, r17
0000dcf0  mpyh           r16, r17, r119
0000dcf4  mpyu           r8, r119, r17
0000dcf8  a              r12, r15, r16
0000dcfc  a              r93, r12, r8
0000dd00  lr             r4, r93
0000dd04  brsl           lr, Et__Mem__FrameAllocator__Allocate
0000dd08  lr             r5, r93
0000dd0c  lnop
0000dd10  lr             r4, r3
0000dd14  lr             r3, r92
0000dd18  nop            r127
0000dd1c  brsl           lr, Et__StreamBuffer__SetCacheBuffer
0000dd20  lr             r5, r87
0000dd24  lr             r3, r92
0000dd28  lr             r4, r120
0000dd2c  brsl           lr, Et__StreamBuffer__SetCacheElementRange
0000dd30  lr             r3, r95
0000dd34  lqx            r7, r122, r86
0000dd38  il             r5, 0x10
0000dd3c  lqd            r2, 0x30(sp)
0000dd40  lqd            r4, 0x10(r91)
0000dd44  hbrr           unk_DDA4, Et__Mem__FrameAllocator__Allocate
0000dd48  rotqby         r10, r7, r84
0000dd4c  rotqby         r114, r4, r91
0000dd50  mpyh           r88, r2, r10
0000dd54  mpyh           r11, r10, r2
0000dd58  mpyu           r117, r10, r2
0000dd5c  mpyh           r118, r81, r10
0000dd60  mpyh           r123, r10, r81
0000dd64  mpyh           r112, r82, r10
0000dd68  mpyh           r113, r10, r82
0000dd6c  mpyu           r110, r81, r10
0000dd70  a              r9, r11, r88
0000dd74  mpyu           r109, r82, r10
0000dd78  a              r117, r9, r117
0000dd7c  a              r111, r118, r123
0000dd80  mpyh           r106, r117, r114
0000dd84  mpyh           r107, r114, r117
0000dd88  mpyu           r105, r117, r114
0000dd8c  a              r108, r112, r113
0000dd90  a              r118, r111, r110
0000dd94  a              r83, r108, r109
0000dd98  a              r104, r106, r107
0000dd9c  a              r103, r104, r105
0000dda0  lr             r4, r103
0000dda4  brsl           lr, Et__Mem__FrameAllocator__Allocate
0000dda8  lr             r5, r103
0000ddac  lnop
0000ddb0  lr             r4, r3
0000ddb4  lr             r3, r91
0000ddb8  nop            r127
0000ddbc  brsl           lr, Et__StreamBuffer__SetCacheBuffer
0000ddc0  lr             r3, r91
0000ddc4  lr             r4, r118
0000ddc8  lr             r5, r83
0000ddcc  brsl           lr, Et__StreamBuffer__SetCacheElementRange
0000ddd0  lr             r3, r95
0000ddd4  lqd            r102, 0x10(r90)
0000ddd8  il             r5, 0x10
0000dddc  hbrr           unk_DDFC, Et__Mem__FrameAllocator__Allocate
0000dde0  rotqby         r101, r102, r90
0000dde4  mpyh           r99, r117, r101
0000dde8  mpyh           r100, r101, r117
0000ddec  mpyu           r98, r117, r101
0000ddf0  a              r97, r99, r100
0000ddf4  a              r96, r97, r98
0000ddf8  lr             r4, r96
0000ddfc  brsl           lr, Et__Mem__FrameAllocator__Allocate
0000de00  lr             r5, r96
0000de04  lnop
0000de08  lr             r4, r3
0000de0c  lr             r3, r90
0000de10  nop            r127
0000de14  brsl           lr, Et__StreamBuffer__SetCacheBuffer
0000de18  lr             r3, r90
0000de1c  lr             r4, r118
0000de20  lr             r5, r83
0000de24  brsl           lr, Et__StreamBuffer__SetCacheElementRange
0000de28  lr             r3, r95
0000de2c  lqd            r94, 0x10(r89)
0000de30  il             r5, 0x10
0000de34  hbrr           unk_DE54, Et__Mem__FrameAllocator__Allocate
0000de38  rotqby         r87, r94, r89
0000de3c  mpyh           r84, r117, r87
0000de40  mpyh           r86, r87, r117
0000de44  mpyu           r82, r117, r87
0000de48  a              r81, r84, r86
0000de4c  a              r80, r81, r82
0000de50  lr             r4, r80
0000de54  brsl           lr, Et__Mem__FrameAllocator__Allocate
0000de58  lr             r5, r80
0000de5c  lnop
0000de60  lr             r4, r3
0000de64  lr             r3, r89
0000de68  nop            r127
0000de6c  brsl           lr, Et__StreamBuffer__SetCacheBuffer
0000de70  lr             r3, r89
0000de74  lr             r4, r118
0000de78  lr             r5, r83
0000de7c  brsl           lr, Et__StreamBuffer__SetCacheElementRange
0000de80  ilhu           r69, 0x3E80
0000de84  fsmbi          r79, 0
0000de88  ilhu           r67, 0x3F00
0000de8c  lqr            r99, xmmword_19E80
0000de90  ilhu           r70, 0x3F40
0000de94  stqd           r69, 0x240(sp)
0000de98  ilhu           r78, 0x3F80
0000de9c  stqd           r67, 0x250(sp)
0000dea0  il             r77, 0x14
0000dea4  stqd           r70, 0x260(sp)
0000dea8  ai             r76, r122, 0x14
0000deac  stqd           r79, 0x230(sp)
0000deb0  ila            r72, unk_10203
0000deb4  stqd           r78, 0x270(sp)
0000deb8  lqx            r75, r122, r77
0000debc  lqd            r74, 0x10(r122)
0000dec0  lqr            r98, xmmword_19E90
0000dec4  lqr            r97, xmmword_19EA0
0000dec8  lqr            r102, xmmword_19EB0
0000decc  hbrp
0000ded0  rotqby         r73, r75, r76
0000ded4  rotqby         r71, r74, r122
0000ded8  lqr            r101, xmmword_19EC0
0000dedc  lqr            r100, xmmword_19ED0
0000dee0  shufb          r88, r73, r73, r72
0000dee4  shufb          r93, r71, r71, r72
0000dee8  lqr            r105, xmmword_19EE0
0000deec  lqr            r104, xmmword_19EF0
0000def0  nop            r127
0000def4  lqr            r103, xmmword_19F00
0000def8  fs             r68, r88, r93
0000defc  lqr            r94, xmmword_19F10
0000df00  lqr            r95, xmmword_19F20
0000df04  lqr            r96, xmmword_19F30
0000df08  fma            r84, r68, r70, r93
0000df0c  fma            r87, r68, r69, r93
0000df10  fma            r86, r68, r67, r93
0000df14  brz            r116, unk_EF10
0000df18  clgt           r112, r116, r119
0000df1c  lqd            r111, 0x20(r121)
0000df20  selb           r123, r116, r119, r112
0000df24  rotqby         r80, r111, r121
0000df28  clgt           r110, r80, r120
0000df2c  brnz           r110, unk_FA0C
0000df30  il             r11, 0x2C
0000df34  ai             r82, r121, 0x2C
0000df38  lqx            r9, r121, r11
0000df3c  rotqby         r13, r9, r82
0000df40  a              r114, r80, r13
0000df44  clgt           r113, r114, r120
0000df48  nop            r127
0000df4c  brz            r113, unk_FA20
0000df50  sf             r21, r80, r120
0000df54  lqd            r26, 0x30(r121)
0000df58  il             r28, 0x1C
0000df5c  lqd            r25, 0x10(r121)
0000df60  il             r27, 0x54
0000df64  cwd            r24, 0(r121)
0000df68  ai             r20, r121, 0x1C
0000df6c  lqx            r19, r121, r28
0000df70  ai             r18, r121, 0x54
0000df74  lqx            r7, r121, r27
0000df78  rotqby         r13, r26, r121
0000df7c  rotqby         r12, r25, r121
0000df80  rotqby         r15, r19, r20
0000df84  ori            r23, r13, 0x80
0000df88  mpyh           r17, r21, r12
0000df8c  rotqby         r11, r7, r18
0000df90  mpyh           r83, r12, r21
0000df94  shufb          r14, r23, r26, r24
0000df98  mpyu           r16, r21, r12
0000df9c  stqd           r14, 0x30(r121)
0000dfa0  lqd            r8, 0x20(r92)
0000dfa4  a              r4, r17, r83
0000dfa8  a              r2, r4, r16
0000dfac  lnop
0000dfb0  a              r81, r2, r15
0000dfb4  rotqby         r10, r8, r92
0000dfb8  a              r81, r81, r11
0000dfbc  clgt           r82, r10, r120
0000dfc0  stqd           r10, 0x3D0(sp)
0000dfc4  brnz           r82, unk_F784
0000dfc8  il             r33, 0x2C
0000dfcc  lqd            r5, 0x3D0(sp)
0000dfd0  ai             r32, r92, 0x2C
0000dfd4  lqx            r31, r92, r33
0000dfd8  rotqby         r13, r31, r32
0000dfdc  a              r30, r5, r13
0000dfe0  clgt           r29, r30, r120
0000dfe4  brz            r29, unk_F798
0000dfe8  il             r38, 0x1C
0000dfec  lqd            r46, 0x30(r92)
0000dff0  il             r47, 0x54
0000dff4  cwd            r45, 0(r92)
0000dff8  ai             r42, r92, 0x1C
0000dffc  lqx            r41, r92, r38
0000e000  ai             r40, r92, 0x54
0000e004  lqx            r39, r92, r47
0000e008  lqd            r106, 0x10(r92)
0000e00c  rotqby         r3, r46, r92
0000e010  rotqby         r112, r41, r42
0000e014  rotqby         r114, r39, r40
0000e018  ori            r44, r3, 0x80
0000e01c  rotqby         r113, r106, r92
0000e020  shufb          r37, r44, r46, r45
0000e024  stqd           r37, 0x30(r92)
0000e028  lqd            r36, 0x20(r91)
0000e02c  rotqby         r35, r36, r91
0000e030  clgt           r34, r35, r118
0000e034  stqd           r35, 0x3C0(sp)
0000e038  nop            r127
0000e03c  brnz           r34, unk_F500
0000e040  il             r6, 0x2C
0000e044  lqd            r50, 0x3C0(sp)
0000e048  ai             r52, r91, 0x2C
0000e04c  lqx            r51, r91, r6
0000e050  rotqby         r13, r51, r52
0000e054  a              r49, r50, r13
0000e058  clgt           r48, r49, r118
0000e05c  brz            r48, unk_F510
0000e060  il             r70, 0x1C
0000e064  lqd            r56, 0x30(r91)
0000e068  il             r69, 0x54
0000e06c  cwd            r66, 0(r91)
0000e070  ai             r62, r91, 0x1C
0000e074  lqx            r61, r91, r70
0000e078  ai             r60, r91, 0x54
0000e07c  lqx            r59, r91, r69
0000e080  lqd            r67, 0x10(r91)
0000e084  rotqby         r68, r56, r91
0000e088  rotqby         r109, r61, r62
0000e08c  rotqby         r111, r59, r60
0000e090  ori            r64, r68, 0x40
0000e094  rotqby         r110, r67, r91
0000e098  shufb          r58, r64, r56, r66
0000e09c  stqd           r58, 0x30(r91)
0000e0a0  lqd            r57, 0x20(r90)
0000e0a4  rotqby         r83, r57, r90
0000e0a8  clgt           r55, r83, r118
0000e0ac  brnz           r55, unk_F288
0000e0b0  il             r73, 0x2C
0000e0b4  ai             r72, r90, 0x2C
0000e0b8  lqx            r107, r90, r73
0000e0bc  rotqby         r13, r107, r72
0000e0c0  a              r71, r83, r13
0000e0c4  clgt           r65, r71, r118
0000e0c8  nop            r127
0000e0cc  brz            r65, unk_F298
0000e0d0  il             r20, 0x1C
0000e0d4  lqd            r19, 0x30(r90)
0000e0d8  il             r13, 0x54
0000e0dc  cwd            r18, 0(r90)
0000e0e0  ai             r8, r90, 0x1C
0000e0e4  lqx            r78, r90, r20
0000e0e8  ai             r16, r90, 0x54
0000e0ec  lqx            r10, r90, r13
0000e0f0  lqd            r14, 0x10(r90)
0000e0f4  rotqby         r4, r19, r90
0000e0f8  rotqby         r106, r78, r8
0000e0fc  rotqby         r108, r10, r16
0000e100  ori            r2, r4, 0x40
0000e104  rotqby         r107, r14, r90
0000e108  shufb          r15, r2, r19, r18
0000e10c  stqd           r15, 0x30(r90)
0000e110  lqd            r11, 0x20(r89)
0000e114  rotqby         r80, r11, r89
0000e118  clgt           r9, r80, r118
0000e11c  brnz           r9, unk_F004
0000e120  il             r12, 0x2C
0000e124  ai             r24, r89, 0x2C
0000e128  lqx            r23, r89, r12
0000e12c  rotqby         r13, r23, r24
0000e130  a              r22, r80, r13
0000e134  clgt           r21, r22, r118
0000e138  nop            r127
0000e13c  brz            r21, unk_F018
0000e140  sf             r64, r83, r118
0000e144  lqd            r69, 0x10(r89)
0000e148  sf             r62, r80, r118
0000e14c  lqd            r45, 0x3C0(sp)
0000e150  il             r56, 0x1C
0000e154  lqd            r70, 0x3D0(sp)
0000e158  mpyh           r5, r107, r64
0000e15c  lqd            r6, 0x30(r89)
0000e160  mpyh           r53, r64, r107
0000e164  lqx            r59, r89, r56
0000e168  il             r67, 0x54
0000e16c  cwd            r29, 0(r89)
0000e170  mpyu           r47, r107, r64
0000e174  rotqby         r63, r69, r89
0000e178  sf             r66, r45, r118
0000e17c  lqx            r54, r89, r67
0000e180  sf             r68, r70, r120
0000e184  fsmbi          r45, 0xF
0000e188  mpyh           r57, r110, r66
0000e18c  rotqby         r43, r6, r89
0000e190  mpyh           r3, r113, r68
0000e194  mpyh           r61, r68, r113
0000e198  mpyh           r58, r66, r110
0000e19c  mpyh           r51, r62, r63
0000e1a0  mpyh           r52, r63, r62
0000e1a4  mpyu           r48, r110, r66
0000e1a8  mpyu           r50, r113, r68
0000e1ac  mpyu           r13, r62, r63
0000e1b0  ai             r60, r89, 0x1C
0000e1b4  shli           r113, r123, 4
0000e1b8  a              r49, r3, r61
0000e1bc  rotqby         r36, r59, r60
0000e1c0  a              r46, r5, r53
0000e1c4  a              r44, r51, r52
0000e1c8  ori            r41, r43, 0x40
0000e1cc  ai             r55, r89, 0x54
0000e1d0  a              r38, r57, r58
0000e1d4  shufb          r34, r41, r6, r29
0000e1d8  a              r42, r49, r50
0000e1dc  rotqby         r110, r54, r55
0000e1e0  a              r37, r46, r47
0000e1e4  a              r39, r38, r48
0000e1e8  a              r35, r44, r13
0000e1ec  stqd           r34, 0x30(r89)
0000e1f0  a              r48, r81, r113
0000e1f4  a              r107, r112, r42
0000e1f8  a              r83, r109, r39
0000e1fc  a              r112, r35, r36
0000e200  a              r109, r106, r37
0000e204  clgt           r44, r48, r81
0000e208  a              r80, r107, r114
0000e20c  a              r41, r83, r111
0000e210  a              r42, r109, r108
0000e214  a              r40, r112, r110
0000e218  sf             r116, r123, r116
0000e21c  a              r120, r120, r119
0000e220  ilhu           r46, 0x3F80
0000e224  ilhu           r47, 0x3F00
0000e228  ila            r49, unk_10203
0000e22c  brz            r44, unk_EF08
0000e230  il             r38, 0
0000e234  lqd            r37, 0(r81)
0000e238  ai             r78, r122, 0xC
0000e23c  lqd            r39, 0x50(r81)
0000e240  ilhu           r43, 0x4040
0000e244  lqd            r56, 0x240(sp)
0000e248  il             r44, 1
0000e24c  lqd            r64, 0x230(sp)
0000e250  shufb          r77, r87, r87, r49
0000e254  shufb          r31, r93, r93, r49
0000e258  shufb          r75, r86, r86, r49
0000e25c  shufb          r28, r37, r39, r99
0000e260  lr             r37, r38
0000e264  shufb          r72, r84, r84, r49
0000e268  lr             r39, r38
0000e26c  shufb          r65, r88, r88, r49
0000e270  stqd           r28, 0x1E0(sp)
0000e274  lqd            r2, 0xA0(r81)
0000e278  shufb          r29, r28, r2, r98
0000e27c  stqd           r29, 0x1E0(sp)
0000e280  lqd            r83, 0xF0(r81)
0000e284  shufb          r10, r29, r83, r97
0000e288  stqd           r10, 0x1E0(sp)
0000e28c  lqd            r109, 0(r81)
0000e290  lqd            r30, 0x50(r81)
0000e294  shufb          r4, r109, r30, r102
0000e298  stqd           r4, 0x190(sp)
0000e29c  lqd            r110, 0xA0(r81)
0000e2a0  shufb          r113, r4, r110, r101
0000e2a4  stqd           r113, 0x190(sp)
0000e2a8  lqd            r8, 0xF0(r81)
0000e2ac  shufb          r23, r113, r8, r100
0000e2b0  stqd           r23, 0x190(sp)
0000e2b4  lqd            r76, 0(r81)
0000e2b8  lqd            r79, 0x50(r81)
0000e2bc  shufb          r74, r76, r79, r105
0000e2c0  stqd           r74, 0x140(sp)
0000e2c4  lqd            r6, 0xA0(r81)
0000e2c8  shufb          r73, r74, r6, r104
0000e2cc  stqd           r73, 0x140(sp)
0000e2d0  lqd            r82, 0xF0(r81)
0000e2d4  shufb          r70, r73, r82, r103
0000e2d8  stqd           r70, 0x140(sp)
0000e2dc  lqd            r71, 0x10(r81)
0000e2e0  lqd            r114, 0x60(r81)
0000e2e4  shufb          r106, r71, r114, r99
0000e2e8  stqd           r106, 0x1F0(sp)
0000e2ec  lqd            r123, 0xB0(r81)
0000e2f0  shufb          r15, r106, r123, r98
0000e2f4  stqd           r15, 0x1F0(sp)
0000e2f8  lqd            r108, 0x100(r81)
0000e2fc  shufb          r7, r15, r108, r97
0000e300  fs             r18, r7, r10
0000e304  stqd           r7, 0x1F0(sp)
0000e308  lqd            r36, 0x10(r81)
0000e30c  lqd            r111, 0x60(r81)
0000e310  shufb          r69, r36, r111, r102
0000e314  stqd           r69, 0x1A0(sp)
0000e318  lqd            r9, 0xB0(r81)
0000e31c  shufb          r12, r69, r9, r101
0000e320  stqd           r12, 0x1A0(sp)
0000e324  lqd            r19, 0x100(r81)
0000e328  nop            r127
0000e32c  shufb          r109, r12, r19, r100
0000e330  fs             r17, r109, r23
0000e334  stqd           r109, 0x1A0(sp)
0000e338  lqd            r11, 0x10(r81)
0000e33c  lqd            r54, 0x60(r81)
0000e340  fm             r53, r17, r17
0000e344  shufb          r24, r11, r54, r105
0000e348  fma            r20, r18, r18, r53
0000e34c  stqd           r24, 0x150(sp)
0000e350  lqd            r52, 0xB0(r81)
0000e354  shufb          r25, r24, r52, r104
0000e358  stqd           r25, 0x150(sp)
0000e35c  lqd            r13, 0x100(r81)
0000e360  nop            r127
0000e364  shufb          r74, r25, r13, r103
0000e368  fs             r16, r74, r70
0000e36c  stqd           r74, 0x150(sp)
0000e370  lqd            r60, 0x20(r81)
0000e374  lqd            r61, 0x70(r81)
0000e378  fma            r3, r16, r16, r20
0000e37c  shufb          r59, r60, r61, r99
0000e380  stqd           r59, 0x200(sp)
0000e384  lqd            r63, 0xC0(r81)
0000e388  frsqest        r21, r3
0000e38c  fi             r67, r3, r21
0000e390  shufb          r26, r59, r63, r98
0000e394  stqd           r26, 0x200(sp)
0000e398  lqd            r22, 0x110(r81)
0000e39c  fm             r5, r67, r67
0000e3a0  fm             r68, r67, r47
0000e3a4  shufb          r9, r26, r22, r97
0000e3a8  fnms           r66, r3, r5, r46
0000e3ac  lnop
0000e3b0  fs             r15, r9, r7
0000e3b4  stqd           r9, 0x200(sp)
0000e3b8  lqd            r57, 0x20(r81)
0000e3bc  lqd            r58, 0x70(r81)
0000e3c0  fma            r55, r66, r68, r67
0000e3c4  shufb          r14, r57, r58, r102
0000e3c8  fm             r58, r18, r55
0000e3cc  fm             r57, r17, r55
0000e3d0  fm             r55, r16, r55
0000e3d4  stqd           r14, 0x1B0(sp)
0000e3d8  lqd            r112, 0xC0(r81)
0000e3dc  shufb          r51, r58, r57, r94
0000e3e0  shufb          r50, r58, r57, r99
0000e3e4  shufb          r107, r58, r57, r102
0000e3e8  shufb          r83, r14, r112, r101
0000e3ec  shufb          r27, r51, r55, r95
0000e3f0  shufb          r28, r50, r55, r98
0000e3f4  shufb          r29, r107, r55, r101
0000e3f8  stqd           r83, 0x1B0(sp)
0000e3fc  lqd            r2, 0x110(r81)
0000e400  shufb          r62, r58, r57, r105
0000e404  shufb          r28, r28, r64, r97
0000e408  shufb          r29, r29, r64, r100
0000e40c  shufb          r30, r62, r55, r104
0000e410  shufb          r7, r83, r2, r100
0000e414  shufb          r62, r27, r64, r96
0000e418  nop            r127
0000e41c  shufb          r64, r30, r64, r103
0000e420  fs             r12, r7, r109
0000e424  stqd           r7, 0x1B0(sp)
0000e428  lqd            r4, 0x20(r81)
0000e42c  lqd            r110, 0x70(r81)
0000e430  fm             r8, r12, r12
0000e434  shufb          r79, r4, r110, r105
0000e438  fma            r114, r15, r15, r8
0000e43c  stqd           r79, 0x160(sp)
0000e440  lqd            r113, 0xC0(r81)
0000e444  shufb          r6, r79, r113, r104
0000e448  stqd           r6, 0x160(sp)
0000e44c  lqd            r76, 0x110(r81)
0000e450  nop            r127
0000e454  shufb          r51, r6, r76, r103
0000e458  fs             r11, r51, r74
0000e45c  stqd           r51, 0x160(sp)
0000e460  lqd            r73, 0x30(r81)
0000e464  lqd            r82, 0x80(r81)
0000e468  fma            r36, r11, r11, r114
0000e46c  shufb          r106, r73, r82, r99
0000e470  stqd           r106, 0x210(sp)
0000e474  lqd            r123, 0xD0(r81)
0000e478  frsqest        r71, r36
0000e47c  fi             r19, r36, r71
0000e480  shufb          r10, r106, r123, r98
0000e484  stqd           r10, 0x210(sp)
0000e488  lqd            r108, 0x120(r81)
0000e48c  fm             r111, r19, r19
0000e490  fm             r69, r19, r47
0000e494  shufb          r76, r10, r108, r97
0000e498  fnms           r23, r36, r111, r46
0000e49c  il             r10, 0xC
0000e4a0  fs             r106, r76, r9
0000e4a4  stqd           r76, 0x210(sp)
0000e4a8  lqd            r53, 0x30(r81)
0000e4ac  lqd            r54, 0x80(r81)
0000e4b0  fma            r52, r23, r69, r19
0000e4b4  shufb          r13, r53, r54, r102
0000e4b8  fm             r54, r15, r52
0000e4bc  fm             r53, r12, r52
0000e4c0  fm             r52, r11, r52
0000e4c4  stqd           r13, 0x1C0(sp)
0000e4c8  lqd            r24, 0xD0(r81)
0000e4cc  shufb          r25, r54, r53, r99
0000e4d0  shufb          r70, r54, r53, r102
0000e4d4  shufb          r61, r54, r53, r105
0000e4d8  shufb          r59, r13, r24, r101
0000e4dc  shufb          r60, r54, r53, r94
0000e4e0  shufb          r20, r25, r52, r98
0000e4e4  shufb          r21, r70, r52, r101
0000e4e8  stqd           r59, 0x1C0(sp)
0000e4ec  lqd            r63, 0x120(r81)
0000e4f0  shufb          r22, r61, r52, r104
0000e4f4  shufb          r26, r60, r52, r95
0000e4f8  shufb          r61, r20, r56, r97
0000e4fc  shufb          r60, r21, r56, r100
0000e500  shufb          r63, r59, r63, r100
0000e504  shufb          r26, r26, r56, r96
0000e508  nop            r127
0000e50c  shufb          r59, r22, r56, r103
0000e510  fs             r111, r63, r7
0000e514  stqd           r63, 0x1C0(sp)
0000e518  lqd            r67, 0x30(r81)
0000e51c  lqd            r68, 0x80(r81)
0000e520  fm             r3, r111, r111
0000e524  shufb          r66, r67, r68, r105
0000e528  fma            r83, r106, r106, r3
0000e52c  stqd           r66, 0x170(sp)
0000e530  lqd            r5, 0xD0(r81)
0000e534  shufb          r14, r66, r5, r104
0000e538  stqd           r14, 0x170(sp)
0000e53c  lqd            r112, 0x120(r81)
0000e540  nop            r127
0000e544  shufb          r112, r14, r112, r103
0000e548  fs             r6, r112, r51
0000e54c  stqd           r112, 0x170(sp)
0000e550  lqd            r107, 0x40(r81)
0000e554  lqd            r50, 0x90(r81)
0000e558  fma            r79, r6, r6, r83
0000e55c  shufb          r110, r107, r50, r99
0000e560  stqd           r110, 0x220(sp)
0000e564  lqd            r109, 0xE0(r81)
0000e568  frsqest        r2, r79
0000e56c  fi             r73, r79, r2
0000e570  shufb          r8, r110, r109, r98
0000e574  stqd           r8, 0x220(sp)
0000e578  lqd            r4, 0x130(r81)
0000e57c  fm             r113, r73, r73
0000e580  fm             r82, r73, r47
0000e584  shufb          r74, r8, r4, r97
0000e588  fnms           r114, r79, r113, r46
0000e58c  lnop
0000e590  fs             r8, r74, r76
0000e594  stqd           r74, 0x220(sp)
0000e598  lqd            r123, 0x40(r81)
0000e59c  lqd            r71, 0x90(r81)
0000e5a0  fma            r108, r114, r82, r73
0000e5a4  shufb          r69, r123, r71, r102
0000e5a8  fm             r51, r106, r108
0000e5ac  fm             r50, r111, r108
0000e5b0  fm             r107, r6, r108
0000e5b4  stqd           r69, 0x1D0(sp)
0000e5b8  lqd            r36, 0xE0(r81)
0000e5bc  shufb          r19, r51, r50, r94
0000e5c0  shufb          r23, r51, r50, r99
0000e5c4  shufb          r24, r51, r50, r102
0000e5c8  shufb          r56, r69, r36, r101
0000e5cc  shufb          r25, r51, r50, r105
0000e5d0  shufb          r114, r19, r107, r95
0000e5d4  shufb          r123, r23, r107, r98
0000e5d8  stqd           r56, 0x1D0(sp)
0000e5dc  lqd            r70, 0x130(r81)
0000e5e0  shufb          r106, r24, r107, r101
0000e5e4  shufb          r69, r25, r107, r104
0000e5e8  nop            r127
0000e5ec  shufb          r68, r56, r70, r100
0000e5f0  fs             r4, r68, r63
0000e5f4  stqd           r68, 0x1D0(sp)
0000e5f8  ilhu           r68, 0x3F80
0000e5fc  lqd            r5, 0x40(r81)
0000e600  lqd            r67, 0x90(r81)
0000e604  fm             r3, r4, r4
0000e608  nop            r127
0000e60c  shufb          r13, r5, r67, r105
0000e610  fma            r113, r8, r8, r3
0000e614  stqd           r13, 0x180(sp)
0000e618  lqd            r66, 0xE0(r81)
0000e61c  shufb          r109, r13, r66, r104
0000e620  stqd           r109, 0x180(sp)
0000e624  lqd            r83, 0x130(r81)
0000e628  stqd           r28, 0x280(sp)
0000e62c  stqd           r29, 0x2D0(sp)
0000e630  stqd           r64, 0x320(sp)
0000e634  shufb          r110, r109, r83, r103
0000e638  lqx            r11, r122, r10
0000e63c  stqd           r61, 0x290(sp)
0000e640  lqd            r28, 0x270(sp)
0000e644  fs             r16, r110, r112
0000e648  lqd            r70, 0x250(sp)
0000e64c  lqd            r61, 0x260(sp)
0000e650  rotqby         r7, r11, r78
0000e654  hbrr           unk_E8B0, unk_ED9C
0000e658  stqd           r62, 0x370(sp)
0000e65c  fma            r14, r16, r16, r113
0000e660  ai             r71, r7, -1
0000e664  stqd           r60, 0x2E0(sp)
0000e668  stqd           r59, 0x330(sp)
0000e66c  cuflt          r63, r71, 0
0000e670  stqd           r58, 0xF0(sp)
0000e674  stqd           r57, 0xA0(sp)
0000e678  frsqest        r22, r14
0000e67c  stqd           r55, 0x50(sp)
0000e680  shufb          r108, r114, r70, r96
0000e684  shufb          r111, r123, r70, r97
0000e688  fi             r2, r14, r22
0000e68c  frest          r56, r63
0000e690  shli           r123, r7, 4
0000e694  shufb          r36, r106, r70, r100
0000e698  shli           r114, r7, 5
0000e69c  shufb          r25, r69, r70, r103
0000e6a0  stqd           r52, 0x60(sp)
0000e6a4  fi             r67, r63, r56
0000e6a8  stqd           r107, 0x70(sp)
0000e6ac  stqd           r110, 0x180(sp)
0000e6b0  fm             r21, r2, r2
0000e6b4  stqd           r108, 0x390(sp)
0000e6b8  fm             r20, r2, r47
0000e6bc  stqd           r111, 0x2A0(sp)
0000e6c0  stqd           r36, 0x2F0(sp)
0000e6c4  stqd           r25, 0x340(sp)
0000e6c8  fm             r66, r68, r67
0000e6cc  stqd           r54, 0x100(sp)
0000e6d0  a              r36, r41, r123
0000e6d4  stqd           r53, 0xB0(sp)
0000e6d8  fnms           r9, r14, r21, r46
0000e6dc  stqd           r51, 0x110(sp)
0000e6e0  stqd           r50, 0xC0(sp)
0000e6e4  stqd           r26, 0x380(sp)
0000e6e8  fnms           r30, r66, r63, r68
0000e6ec  fma            r17, r9, r20, r2
0000e6f0  fma            r12, r30, r67, r66
0000e6f4  a              r30, r42, r123
0000e6f8  fm             r18, r8, r17
0000e6fc  fm             r15, r4, r17
0000e700  fm             r73, r16, r17
0000e704  shufb          r12, r12, r12, r49
0000e708  stqd           r18, 0x120(sp)
0000e70c  shufb          r79, r18, r15, r94
0000e710  shufb          r76, r18, r15, r99
0000e714  shufb          r74, r18, r15, r102
0000e718  shufb          r82, r18, r15, r105
0000e71c  shufb          r27, r79, r73, r95
0000e720  shufb          r64, r76, r73, r98
0000e724  shufb          r62, r74, r73, r101
0000e728  shufb          r60, r82, r73, r104
0000e72c  shufb          r6, r27, r28, r96
0000e730  shufb          r29, r64, r28, r97
0000e734  shufb          r24, r62, r28, r100
0000e738  nop            r127
0000e73c  shufb          r3, r27, r61, r96
0000e740  a              r27, r40, r114
0000e744  shufb          r59, r60, r28, r103
0000e748  a              r28, r123, r30
0000e74c  shufb          r58, r64, r61, r97
0000e750  nop            r127
0000e754  shufb          r57, r62, r61, r100
0000e758  a              r25, r123, r28
0000e75c  shufb          r55, r60, r61, r103
0000e760  stqd           r73, 0x80(sp)
0000e764  stqd           r15, 0xD0(sp)
0000e768  stqd           r15, 0xE0(sp)
0000e76c  stqd           r73, 0x90(sp)
0000e770  nop            r127
0000e774  stqd           r29, 0x2C0(sp)
0000e778  a              r29, r123, r36
0000e77c  stqd           r24, 0x310(sp)
0000e780  a              r24, r114, r27
0000e784  stqd           r18, 0x130(sp)
0000e788  stqd           r6, 0x3B0(sp)
0000e78c  stqd           r3, 0x3A0(sp)
0000e790  stqd           r59, 0x360(sp)
0000e794  stqd           r58, 0x2B0(sp)
0000e798  stqd           r57, 0x300(sp)
0000e79c  stqd           r55, 0x350(sp)
0000e7a0  hbrp
0000e7a4  lqd            r113, 0x10(r80)
0000e7a8  lqd            r19, 0x60(r80)
0000e7ac  lqd            r26, 0x20(r80)
0000e7b0  lqd            r54, 0(r80)
0000e7b4  lqd            r22, 0x30(r80)
0000e7b8  lqd            r21, 0x40(r80)
0000e7bc  selb           r8, r113, r77, r45
0000e7c0  selb           r9, r19, r77, r45
0000e7c4  lqd            r20, 0x50(r80)
0000e7c8  selb           r23, r26, r75, r45
0000e7cc  lqd            r16, 0x70(r80)
0000e7d0  selb           r5, r54, r31, r45
0000e7d4  lqd            r17, 0x80(r80)
0000e7d8  selb           r14, r22, r72, r45
0000e7dc  lqd            r18, 0x90(r80)
0000e7e0  selb           r4, r21, r65, r45
0000e7e4  lqd            r78, 0xA0(r80)
0000e7e8  a              r26, r114, r24
0000e7ec  lqd            r76, 0xB0(r80)
0000e7f0  selb           r2, r20, r31, r45
0000e7f4  lqd            r74, 0xC0(r80)
0000e7f8  selb           r10, r16, r75, r45
0000e7fc  lqd            r71, 0xD0(r80)
0000e800  selb           r15, r17, r72, r45
0000e804  hbrp
0000e808  selb           r11, r18, r65, r45
0000e80c  lqd            r106, 0xE0(r80)
0000e810  selb           r79, r78, r31, r45
0000e814  lqd            r53, 0xF0(r80)
0000e818  selb           r82, r76, r77, r45
0000e81c  lqd            r51, 0x100(r80)
0000e820  selb           r73, r74, r75, r45
0000e824  lqd            r50, 0x110(r80)
0000e828  selb           r108, r71, r72, r45
0000e82c  lqd            r83, 0x120(r80)
0000e830  nop            r127
0000e834  lqd            r109, 0x130(r80)
0000e838  selb           r111, r106, r65, r45
0000e83c  stqd           r8, 0x10(r80)
0000e840  selb           r52, r53, r31, r45
0000e844  stqd           r9, 0x60(r80)
0000e848  selb           r13, r51, r77, r45
0000e84c  hbrp
0000e850  selb           r107, r50, r75, r45
0000e854  lr             r8, r36
0000e858  selb           r112, r83, r72, r45
0000e85c  stqd           r5, 0(r80)
0000e860  selb           r110, r109, r65, r45
0000e864  stqd           r52, 0xF0(r80)
0000e868  a              r9, r123, r29
0000e86c  stqd           r13, 0x100(r80)
0000e870  stqd           r107, 0x110(r80)
0000e874  stqd           r112, 0x120(r80)
0000e878  stqd           r110, 0x130(r80)
0000e87c  stqd           r23, 0x20(r80)
0000e880  stqd           r14, 0x30(r80)
0000e884  stqd           r4, 0x40(r80)
0000e888  stqd           r2, 0x50(r80)
0000e88c  stqd           r10, 0x70(r80)
0000e890  stqd           r15, 0x80(r80)
0000e894  stqd           r11, 0x90(r80)
0000e898  stqd           r79, 0xA0(r80)
0000e89c  hbrp
0000e8a0  stqd           r82, 0xB0(r80)
0000e8a4  stqd           r73, 0xC0(r80)
0000e8a8  stqd           r108, 0xD0(r80)
0000e8ac  stqd           r111, 0xE0(r80)
0000e8b0  br             unk_ED9C
0000e8b4  lqd            r59, 0x10(r81)
0000e8b8  lqd            r22, 0(r81)
0000e8bc  lqd            r5, 0x30(r81)
0000e8c0  lqr            r68, 0x1A310
0000e8c4  lqd            r3, 0x40(r81)
0000e8c8  fs             r7, r59, r22
0000e8cc  fs             r67, r5, r59
0000e8d0  fs             r58, r3, r22
0000e8d4  fm             r16, r7, r68
0000e8d8  fm             r66, r67, r68
0000e8dc  fs             r57, r66, r16
0000e8e0  fs             r17, r58, r66
0000e8e4  fm             r18, r57, r38
0000e8e8  fma            r55, r17, r39, r18
0000e8ec  fma            r14, r16, r37, r55
0000e8f0  stqd           r14, 0(r41)
0000e8f4  lqd            r112, 0(r81)
0000e8f8  fa             r51, r14, r112
0000e8fc  stqd           r51, 0(r41)
0000e900  lqr            r50, 0x1A300
0000e904  rotqbyi        r107, r50, 0xD
0000e908  ceqbi          r62, r107, 0
0000e90c  xsbh           r64, r62
0000e910  brhnz          r64, unk_EEC0
0000e914  lqd            r82, 0x290(sp)
0000e918  lqd            r114, 0x280(sp)
0000e91c  lqd            r73, 0x2B0(sp)
0000e920  lqr            r106, 0x1A310
0000e924  lqd            r71, 0x2C0(sp)
0000e928  fs             r123, r82, r114
0000e92c  fs             r108, r73, r82
0000e930  fs             r10, r71, r114
0000e934  fm             r54, r123, r106
0000e938  fm             r15, r108, r106
0000e93c  fs             r111, r15, r54
0000e940  fs             r19, r10, r15
0000e944  fm             r69, r111, r38
0000e948  fma            r23, r19, r39, r69
0000e94c  fma            r53, r54, r37, r23
0000e950  stqd           r53, 0(r42)
0000e954  lqd            r11, 0x280(sp)
0000e958  fa             r52, r53, r11
0000e95c  stqd           r52, 0(r42)
0000e960  lqr            r13, 0x1A300
0000e964  rotqbyi        r70, r13, 0xD
0000e968  ceqbi          r61, r70, 0
0000e96c  xsbh           r60, r61
0000e970  brhnz          r60, unk_EEA8
0000e974  lqd            r107, 0x10(r80)
0000e978  lqd            r64, 0(r80)
0000e97c  lqd            r62, 0x30(r80)
0000e980  lqr            r31, 0x1A310
0000e984  lqd            r56, 0x40(r80)
0000e988  fs             r78, r107, r64
0000e98c  fs             r77, r62, r107
0000e990  fs             r72, r56, r64
0000e994  fm             r35, r78, r31
0000e998  fm             r75, r77, r31
0000e99c  fs             r65, r75, r35
0000e9a0  fs             r33, r72, r75
0000e9a4  fm             r32, r65, r38
0000e9a8  fma            r34, r33, r39, r32
0000e9ac  fma            r83, r35, r37, r34
0000e9b0  stqd           r83, 0x10(r40)
0000e9b4  lqd            r2, 0(r80)
0000e9b8  fa             r109, r83, r2
0000e9bc  stqd           r109, 0x10(r40)
0000e9c0  lqr            r110, 0x1A300
0000e9c4  rotqbyi        r4, r110, 0xD
0000e9c8  ceqbi          r113, r4, 0
0000e9cc  xsbh           r79, r113
0000e9d0  brhnz          r79, unk_EE90
0000e9d4  lqd            r70, 0x60(r81)
0000e9d8  lqd            r60, 0x50(r81)
0000e9dc  lqd            r61, 0x80(r81)
0000e9e0  lqr            r63, 0x1A310
0000e9e4  lqd            r20, 0x90(r81)
0000e9e8  fs             r21, r70, r60
0000e9ec  fs             r59, r61, r70
0000e9f0  fs             r3, r20, r60
0000e9f4  fm             r66, r21, r63
0000e9f8  fm             r5, r59, r63
0000e9fc  fs             r22, r5, r66
0000ea00  fs             r68, r3, r5
0000ea04  fm             r7, r22, r38
0000ea08  fma            r67, r68, r39, r7
0000ea0c  fma            r57, r66, r37, r67
0000ea10  stqd           r57, 0(r8)
0000ea14  lqd            r58, 0x50(r81)
0000ea18  fa             r18, r57, r58
0000ea1c  stqd           r18, 0(r8)
0000ea20  lqr            r17, 0x1A300
0000ea24  rotqbyi        r55, r17, 0xD
0000ea28  ceqbi          r16, r55, 0
0000ea2c  xsbh           r112, r16
0000ea30  brhnz          r112, unk_EE78
0000ea34  lqd            r4, 0x2E0(sp)
0000ea38  lqd            r6, 0x2D0(sp)
0000ea3c  lqd            r113, 0x300(sp)
0000ea40  lqr            r74, 0x1A310
0000ea44  lqd            r79, 0x310(sp)
0000ea48  fs             r76, r4, r6
0000ea4c  fs             r82, r113, r4
0000ea50  fs             r114, r79, r6
0000ea54  fm             r15, r76, r74
0000ea58  fm             r73, r82, r74
0000ea5c  fs             r71, r73, r15
0000ea60  fs             r106, r114, r73
0000ea64  fm             r123, r71, r38
0000ea68  fma            r108, r106, r39, r123
0000ea6c  fma            r111, r15, r37, r108
0000ea70  stqd           r111, 0(r30)
0000ea74  lqd            r10, 0x2D0(sp)
0000ea78  fa             r69, r111, r10
0000ea7c  stqd           r69, 0(r30)
0000ea80  lqr            r19, 0x1A300
0000ea84  rotqbyi        r23, r19, 0xD
0000ea88  ceqbi          r54, r23, 0
0000ea8c  xsbh           r11, r54
0000ea90  brhnz          r11, unk_EE60
0000ea94  lqd            r55, 0x60(r80)
0000ea98  lqd            r112, 0x50(r80)
0000ea9c  lqd            r16, 0x80(r80)
0000eaa0  lqr            r50, 0x1A310
0000eaa4  lqd            r14, 0x90(r80)
0000eaa8  fs             r51, r55, r112
0000eaac  fs             r107, r16, r55
0000eab0  fs             r64, r14, r112
0000eab4  fm             r75, r51, r50
0000eab8  fm             r62, r107, r50
0000eabc  fs             r56, r62, r75
0000eac0  fs             r31, r64, r62
0000eac4  fm             r78, r56, r38
0000eac8  fma            r77, r31, r39, r78
0000eacc  fma            r65, r75, r37, r77
0000ead0  stqd           r65, 0x10(r27)
0000ead4  lqd            r72, 0x50(r80)
0000ead8  fa             r32, r65, r72
0000eadc  stqd           r32, 0x10(r27)
0000eae0  lqr            r33, 0x1A300
0000eae4  rotqbyi        r34, r33, 0xD
0000eae8  ceqbi          r35, r34, 0
0000eaec  xsbh           r2, r35
0000eaf0  brhnz          r2, unk_EE48
0000eaf4  lqd            r23, 0xB0(r81)
0000eaf8  lqd            r11, 0xA0(r81)
0000eafc  lqd            r54, 0xD0(r81)
0000eb00  lqr            r13, 0x1A310
0000eb04  lqd            r53, 0xE0(r81)
0000eb08  fs             r52, r23, r11
0000eb0c  fs             r70, r54, r23
0000eb10  fs             r60, r53, r11
0000eb14  fm             r59, r52, r13
0000eb18  fm             r61, r70, r13
0000eb1c  fs             r20, r61, r59
0000eb20  fs             r63, r60, r61
0000eb24  fm             r21, r20, r38
0000eb28  fma            r5, r63, r39, r21
0000eb2c  fma            r22, r59, r37, r5
0000eb30  stqd           r22, 0(r29)
0000eb34  lqd            r3, 0xA0(r81)
0000eb38  fa             r7, r22, r3
0000eb3c  stqd           r7, 0(r29)
0000eb40  lqr            r68, 0x1A300
0000eb44  rotqbyi        r67, r68, 0xD
0000eb48  ceqbi          r66, r67, 0
0000eb4c  xsbh           r58, r66
0000eb50  brhnz          r58, unk_EE30
0000eb54  lqd            r34, 0x330(sp)
0000eb58  lqd            r2, 0x320(sp)
0000eb5c  lqd            r35, 0x350(sp)
0000eb60  lqr            r109, 0x1A310
0000eb64  lqd            r83, 0x360(sp)
0000eb68  fs             r4, r34, r2
0000eb6c  fs             r110, r35, r34
0000eb70  fs             r113, r83, r2
0000eb74  fm             r73, r4, r109
0000eb78  fm             r6, r110, r109
0000eb7c  fs             r79, r6, r73
0000eb80  fs             r74, r113, r6
0000eb84  fm             r76, r79, r38
0000eb88  fma            r82, r74, r39, r76
0000eb8c  fma            r71, r73, r37, r82
0000eb90  stqd           r71, 0(r28)
0000eb94  lqd            r114, 0x320(sp)
0000eb98  fa             r123, r71, r114
0000eb9c  stqd           r123, 0(r28)
0000eba0  lqr            r106, 0x1A300
0000eba4  rotqbyi        r108, r106, 0xD
0000eba8  ceqbi          r15, r108, 0
0000ebac  xsbh           r10, r15
0000ebb0  brhnz          r10, unk_EE18
0000ebb4  lqd            r67, 0xB0(r80)
0000ebb8  lqd            r58, 0xA0(r80)
0000ebbc  lqd            r66, 0xD0(r80)
0000ebc0  lqr            r17, 0x1A310
0000ebc4  lqd            r57, 0xE0(r80)
0000ebc8  fs             r18, r67, r58
0000ebcc  fs             r55, r66, r67
0000ebd0  fs             r112, r57, r58
0000ebd4  fm             r62, r18, r17
0000ebd8  fm             r16, r55, r17
0000ebdc  fs             r14, r16, r62
0000ebe0  fs             r50, r112, r16
0000ebe4  fm             r51, r14, r38
0000ebe8  fma            r107, r50, r39, r51
0000ebec  fma            r56, r62, r37, r107
0000ebf0  stqd           r56, 0x10(r24)
0000ebf4  lqd            r64, 0xA0(r80)
0000ebf8  fa             r78, r56, r64
0000ebfc  stqd           r78, 0x10(r24)
0000ec00  lqr            r31, 0x1A300
0000ec04  rotqbyi        r77, r31, 0xD
0000ec08  ceqbi          r75, r77, 0
0000ec0c  xsbh           r72, r75
0000ec10  brhnz          r72, unk_EE00
0000ec14  lqd            r108, 0x100(r81)
0000ec18  lqd            r10, 0xF0(r81)
0000ec1c  lqd            r15, 0x120(r81)
0000ec20  lqr            r19, 0x1A310
0000ec24  lqd            r111, 0x130(r81)
0000ec28  fs             r69, r108, r10
0000ec2c  fs             r23, r15, r108
0000ec30  fs             r11, r111, r10
0000ec34  fm             r61, r69, r19
0000ec38  fm             r54, r23, r19
0000ec3c  fs             r53, r54, r61
0000ec40  fs             r13, r11, r54
0000ec44  fm             r52, r53, r38
0000ec48  fma            r70, r13, r39, r52
0000ec4c  fma            r20, r61, r37, r70
0000ec50  stqd           r20, 0(r9)
0000ec54  lqd            r60, 0xF0(r81)
0000ec58  fa             r21, r20, r60
0000ec5c  stqd           r21, 0(r9)
0000ec60  lqr            r63, 0x1A300
0000ec64  rotqbyi        r5, r63, 0xD
0000ec68  ceqbi          r59, r5, 0
0000ec6c  xsbh           r3, r59
0000ec70  brhnz          r3, unk_EDE8
0000ec74  lqd            r77, 0x380(sp)
0000ec78  lqd            r72, 0x370(sp)
0000ec7c  lqd            r75, 0x3A0(sp)
0000ec80  lqr            r32, 0x1A310
0000ec84  lqd            r65, 0x3B0(sp)
0000ec88  fs             r4, r77, r72
0000ec8c  fs             r33, r75, r77
0000ec90  fs             r2, r65, r72
0000ec94  fm             r6, r4, r32
0000ec98  fm             r34, r33, r32
0000ec9c  fs             r35, r34, r6
0000eca0  fs             r109, r2, r34
0000eca4  fm             r83, r35, r38
0000eca8  fma            r110, r109, r39, r83
0000ecac  fma            r79, r6, r37, r110
0000ecb0  stqd           r79, 0(r25)
0000ecb4  lqd            r113, 0x370(sp)
0000ecb8  fa             r76, r79, r113
0000ecbc  stqd           r76, 0(r25)
0000ecc0  lqr            r74, 0x1A300
0000ecc4  rotqbyi        r82, r74, 0xD
0000ecc8  ceqbi          r73, r82, 0
0000eccc  xsbh           r114, r73
0000ecd0  nop            r127
0000ecd4  brhnz          r114, unk_EDD0
0000ecd8  ai             r41, r41, 0x10
0000ecdc  lqd            r20, 0x100(r80)
0000ece0  ai             r42, r42, 0x10
0000ece4  lqd            r21, 0xF0(r80)
0000ece8  ai             r8, r8, 0x10
0000ecec  lqd            r5, 0x120(r80)
0000ecf0  ai             r30, r30, 0x10
0000ecf4  lqr            r7, 0x1A310
0000ecf8  ai             r29, r29, 0x10
0000ecfc  lqd            r3, 0x130(r80)
0000ed00  ai             r28, r28, 0x10
0000ed04  hbrr           unk_EDB4, loc_E8B4
0000ed08  ai             r9, r9, 0x10
0000ed0c  fs             r63, r20, r21
0000ed10  fs             r59, r5, r20
0000ed14  ai             r25, r25, 0x10
0000ed18  fs             r68, r3, r21
0000ed1c  fm             r57, r63, r7
0000ed20  fm             r22, r59, r7
0000ed24  fs             r67, r22, r57
0000ed28  fs             r58, r68, r22
0000ed2c  fm             r66, r67, r38
0000ed30  fma            r38, r58, r39, r66
0000ed34  fma            r17, r57, r37, r38
0000ed38  fa             r37, r37, r12
0000ed3c  stqd           r17, 0x10(r26)
0000ed40  fm             r39, r37, r37
0000ed44  lqd            r18, 0xF0(r80)
0000ed48  fa             r55, r17, r18
0000ed4c  lr             r38, r39
0000ed50  fm             r39, r39, r37
0000ed54  stqd           r55, 0x10(r26)
0000ed58  lqd            r16, 0x10(r40)
0000ed5c  fm             r112, r16, r85
0000ed60  nop            r127
0000ed64  stqd           r112, 0(r40)
0000ed68  ai             r40, r40, 0x20
0000ed6c  lqd            r14, 0x10(r27)
0000ed70  fm             r51, r14, r85
0000ed74  stqd           r51, 0(r27)
0000ed78  ai             r27, r27, 0x20
0000ed7c  lqd            r50, 0x10(r24)
0000ed80  fm             r107, r50, r85
0000ed84  stqd           r107, 0(r24)
0000ed88  ai             r24, r24, 0x20
0000ed8c  lqd            r62, 0x10(r26)
0000ed90  fm             r64, r62, r85
0000ed94  stqd           r64, 0(r26)
0000ed98  ai             r26, r26, 0x20
0000ed9c  clgt           r60, r36, r41
0000eda0  brz            r60, unk_EED8
0000eda4  lqr            r77, 0x1A300
0000eda8  rotqbyi        r75, r77, 0xD
0000edac  ceqbi          r72, r75, 0
0000edb0  xsbh           r65, r72
0000edb4  brhz           r65, loc_E8B4
0000edb8  lqr            r78, 0x1A300
0000edbc  cbd            r56, 0(sp)
0000edc0  stqr           r43, 0x1A310
0000edc4  shufb          r31, r44, r78, r56
0000edc8  stqr           r31, 0x1A300
0000edcc  br             loc_E8B4
0000edd0  lqr            r78, 0x1A300
0000edd4  cbd            r56, 0(sp)
0000edd8  stqr           r43, 0x1A310
0000eddc  shufb          r31, r44, r78, r56
0000ede0  stqr           r31, 0x1A300
0000ede4  br             loc_ECD8
0000ede8  lqr            r123, 0x1A300
0000edec  cbd            r71, 0(sp)
0000edf0  stqr           r43, 0x1A310
0000edf4  shufb          r106, r44, r123, r71
0000edf8  stqr           r106, 0x1A300
0000edfc  br             loc_EC74
0000ee00  lqr            r7, 0x1A300
0000ee04  cbd            r22, 0(sp)
0000ee08  stqr           r43, 0x1A310
0000ee0c  shufb          r68, r44, r7, r22
0000ee10  stqr           r68, 0x1A300
0000ee14  br             loc_EC14
0000ee18  lqr            r32, 0x1A300
0000ee1c  cbd            r65, 0(sp)
0000ee20  stqr           r43, 0x1A310
0000ee24  shufb          r33, r44, r32, r65
0000ee28  stqr           r33, 0x1A300
0000ee2c  br             loc_EBB4
0000ee30  lqr            r69, 0x1A300
0000ee34  cbd            r111, 0(sp)
0000ee38  stqr           r43, 0x1A310
0000ee3c  shufb          r19, r44, r69, r111
0000ee40  stqr           r19, 0x1A300
0000ee44  br             loc_EB54
0000ee48  lqr            r18, 0x1A300
0000ee4c  cbd            r57, 0(sp)
0000ee50  stqr           r43, 0x1A310
0000ee54  shufb          r17, r44, r18, r57
0000ee58  stqr           r17, 0x1A300
0000ee5c  br             loc_EAF4
0000ee60  lqr            r109, 0x1A300
0000ee64  cbd            r83, 0(sp)
0000ee68  stqr           r43, 0x1A310
0000ee6c  shufb          r110, r44, r109, r83
0000ee70  stqr           r110, 0x1A300
0000ee74  br             loc_EA94
0000ee78  lqr            r52, 0x1A300
0000ee7c  cbd            r53, 0(sp)
0000ee80  stqr           r43, 0x1A310
0000ee84  shufb          r13, r44, r52, r53
0000ee88  stqr           r13, 0x1A300
0000ee8c  br             loc_EA34
0000ee90  lqr            r51, 0x1A300
0000ee94  cbd            r14, 0(sp)
0000ee98  stqr           r43, 0x1A310
0000ee9c  shufb          r50, r44, r51, r14
0000eea0  stqr           r50, 0x1A300
0000eea4  br             loc_E9D4
0000eea8  lqr            r6, 0x1A300
0000eeac  cbd            r76, 0(sp)
0000eeb0  stqr           r43, 0x1A310
0000eeb4  shufb          r74, r44, r6, r76
0000eeb8  stqr           r74, 0x1A300
0000eebc  br             loc_E974
0000eec0  lqr            r21, 0x1A300
0000eec4  cbd            r20, 0(sp)
0000eec8  stqr           r43, 0x1A310
0000eecc  shufb          r63, r44, r21, r20
0000eed0  stqr           r63, 0x1A300
0000eed4  br             loc_E914
0000eed8  nop            r127
0000eedc  hbrr           unk_EF04, loc_E230
0000eee0  ai             r81, r81, 0x140
0000eee4  lr             r40, r26
0000eee8  nop            r127
0000eeec  lr             r42, r25
0000eef0  clgt           r44, r48, r81
0000eef4  lr             r41, r9
0000eef8  nop            r127
0000eefc  ai             r80, r80, 0x140
0000ef00  nop            r127
0000ef04  brnz           r44, loc_E230
0000ef08  a              r118, r118, r117
0000ef0c  brnz           r116, loc_DF18
0000ef10  lr             r3, r91
0000ef14  brsl           lr, Et__StreamBuffer__WriteBackCache_0
0000ef18  lr             r3, r90
0000ef1c  brsl           lr, Et__StreamBuffer__WriteBackCache_0
0000ef20  lr             r3, r89
0000ef24  brsl           lr, Et__StreamBuffer__WriteBackCache_0
0000ef28  il             r91, 0x6E0
0000ef2c  lqd            lr, 0x6F0(sp)
0000ef30  a              sp, sp, r91
0000ef34  lqd            r80, -0x10(sp)
0000ef38  lqd            r81, -0x20(sp)
0000ef3c  hbr            unk_F000, lr
0000ef40  lqd            r82, -0x30(sp)
0000ef44  lqd            r83, -0x40(sp)
0000ef48  lqd            r84, -0x50(sp)
0000ef4c  lqd            r85, -0x60(sp)
0000ef50  lqd            r86, -0x70(sp)
0000ef54  lqd            r87, -0x80(sp)
0000ef58  lqd            r88, -0x90(sp)
0000ef5c  lqd            r89, -0xA0(sp)
0000ef60  lqd            r90, -0xB0(sp)
0000ef64  lqd            r91, -0xC0(sp)
0000ef68  lqd            r92, -0xD0(sp)
0000ef6c  lqd            r93, -0xE0(sp)
0000ef70  lqd            r94, -0xF0(sp)
0000ef74  lqd            r95, -0x100(sp)
0000ef78  lqd            r96, -0x110(sp)
0000ef7c  lqd            r97, -0x120(sp)
0000ef80  hbrp
0000ef84  lqd            r98, -0x130(sp)
0000ef88  lqd            r99, -0x140(sp)
0000ef8c  lqd            r100, -0x150(sp)
0000ef90  lqd            r101, -0x160(sp)
0000ef94  lqd            r102, -0x170(sp)
0000ef98  lqd            r103, -0x180(sp)
0000ef9c  lqd            r104, -0x190(sp)
0000efa0  lqd            r105, -0x1A0(sp)
0000efa4  lqd            r106, -0x1B0(sp)
0000efa8  lqd            r107, -0x1C0(sp)
0000efac  lqd            r108, -0x1D0(sp)
0000efb0  lqd            r109, -0x1E0(sp)
0000efb4  lqd            r110, -0x1F0(sp)
0000efb8  lqd            r111, -0x200(sp)
0000efbc  lqd            r112, -0x210(sp)
0000efc0  lqd            r113, -0x220(sp)
0000efc4  hbrp
0000efc8  lqd            r114, -0x230(sp)
0000efcc  lqd            r115, -0x240(sp)
0000efd0  lqd            r116, -0x250(sp)
0000efd4  lqd            r117, -0x260(sp)
0000efd8  lqd            r118, -0x270(sp)
0000efdc  lqd            r119, -0x280(sp)
0000efe0  lqd            r120, -0x290(sp)
0000efe4  lqd            r121, -0x2A0(sp)
0000efe8  lqd            r122, -0x2B0(sp)
0000efec  lqd            r123, -0x2C0(sp)
0000eff0  lqd            r124, -0x2D0(sp)
0000eff4  lqd            r125, -0x2E0(sp)
0000eff8  lqd            r126, -0x2F0(sp)
0000effc  lqd            r127, -0x300(sp)
0000f000  bi             lr
0000f004  il             r27, 0x2C
0000f008  ai             r26, r89, 0x2C
0000f00c  lqx            r25, r89, r27
0000f010  nop            r127
0000f014  rotqby         r13, r25, r26
0000f018  il             r45, 0x3C
0000f01c  hbrr           unk_F094, Et__StreamBuffer__CompressCacheBuffer
0000f020  il             r44, 0xC
0000f024  lqd            r43, 0x30(r89)
0000f028  ai             r40, r89, 0x3C
0000f02c  lqx            r39, r89, r45
0000f030  ai             r37, r89, 0xC
0000f034  lqx            r36, r89, r44
0000f038  lqd            r42, 0x10(r89)
0000f03c  rotqby         r41, r43, r89
0000f040  rotqby         r33, r39, r40
0000f044  rotqby         r35, r36, r37
0000f048  rotqby         r29, r42, r89
0000f04c  andi           r28, r41, 0x40
0000f050  lqd            r32, 0x10(r33)
0000f054  and            r34, r35, r124
0000f058  ceqi           r30, r34, 0
0000f05c  rotqby         r31, r32, r33
0000f060  selb           r82, r31, r29, r30
0000f064  brz            r28, unk_F150
0000f068  il             r73, 0x28
0000f06c  lr             r3, r89
0000f070  ai             r72, r89, 0x28
0000f074  lnop
0000f078  a              r70, r80, r13
0000f07c  lqx            r71, r89, r73
0000f080  rotqby         r65, r71, r72
0000f084  sf             r6, r80, r65
0000f088  clgt           r69, r70, r65
0000f08c  lnop
0000f090  selb           r80, r13, r6, r69
0000f094  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
0000f098  il             r68, 4
0000f09c  lqd            r67, 0x20(r89)
0000f0a0  il             r56, 0x1C
0000f0a4  hbrr           unk_F0FC, JobDmaLargeCmd
0000f0a8  mpyh           r59, r82, r80
0000f0ac  lqx            r62, r89, r68
0000f0b0  mpyh           r60, r80, r82
0000f0b4  lqx            r64, r89, r56
0000f0b8  mpyu           r58, r82, r80
0000f0bc  lqr            r6, 0x1A590
0000f0c0  ai             r63, r89, 4
0000f0c4  lnop
0000f0c8  ai             r66, r89, 0x1C
0000f0cc  rotqby         r61, r67, r89
0000f0d0  il             r7, 0x20
0000f0d4  rotqby         r51, r62, r63
0000f0d8  rotqby         r3, r64, r66
0000f0dc  mpyh           r54, r82, r61
0000f0e0  mpyh           r55, r61, r82
0000f0e4  mpyu           r53, r82, r61
0000f0e8  a              r57, r59, r60
0000f0ec  a              r5, r57, r58
0000f0f0  a              r52, r54, r55
0000f0f4  a              r50, r52, r53
0000f0f8  a              r4, r50, r51
0000f0fc  brsl           lr, JobDmaLargeCmd
0000f100  lqr            r3, 0x1A590
0000f104  shl            r49, r125, r3
0000f108  brsl           r3, unk_F10C
0000f10c  ai             r3, r3, 8
0000f110  bid            r3
0000f114  wrch           ch22, r49
0000f118  wrch           ch23, r115
0000f11c  rdch           r2, ch24
0000f120  brsl           r2, unk_F124
0000f124  ai             r2, r2, 8
0000f128  bie            r2
0000f12c  lqr            r48, 0x1A5B0
0000f130  il             r5, 0x2C
0000f134  lnop
0000f138  ai             r47, r89, 0x2C
0000f13c  lqx            r46, r89, r5
0000f140  ai             r38, r48, 1
0000f144  stqr           r38, 0x1A5B0
0000f148  nop            r127
0000f14c  rotqby         r13, r46, r47
0000f150  il             r33, 0x24
0000f154  lqd            r19, 0x20(r89)
0000f158  ai             r30, r89, 0x24
0000f15c  lqd            r32, 0x30(r89)
0000f160  il             r31, 4
0000f164  lqx            r28, r89, r33
0000f168  mpyh           r12, r82, r13
0000f16c  cwd            r20, 0(r89)
0000f170  mpyh           r25, r13, r82
0000f174  lqx            r8, r89, r31
0000f178  mpyu           r22, r82, r13
0000f17c  ai             r26, r89, 4
0000f180  ai             r78, r89, 0x1C
0000f184  shufb          r27, r127, r32, r20
0000f188  il             r7, 0x40
0000f18c  rotqby         r23, r28, r30
0000f190  nop            r127
0000f194  rotqby         r79, r8, r26
0000f198  a              r21, r12, r25
0000f19c  stqd           r27, 0x30(r89)
0000f1a0  sf             r24, r23, r118
0000f1a4  a              r5, r21, r22
0000f1a8  heqi           lr, r13, 0
0000f1ac  hbrr           unk_F1F4, unk_F1D0
0000f1b0  clz            r17, r13
0000f1b4  clz            r14, r24
0000f1b8  il             r15, 1
0000f1bc  fsmbi          r9, 0
0000f1c0  sf             r17, r14, r17
0000f1c4  lr             r4, r24
0000f1c8  shl            r15, r15, r17
0000f1cc  shl            r14, r13, r17
0000f1d0  or             r18, r9, r15
0000f1d4  rotqmbii       r15, r15, -1
0000f1d8  clgt           r16, r14, r4
0000f1dc  lnop
0000f1e0  sf             r17, r14, r4
0000f1e4  rotqmbii       r14, r14, -1
0000f1e8  selb           r9, r18, r9, r16
0000f1ec  lnop
0000f1f0  selb           r4, r17, r4, r16
0000f1f4  brnz           r15, loc_F1D0
0000f1f8  hbrr           unk_F234, JobDmaLargeCmd
0000f1fc  a              r14, r23, r24
0000f200  il             r17, 0x1C
0000f204  sf             r18, r4, r14
0000f208  mpyh           r16, r82, r18
0000f20c  shufb          r2, r18, r19, r20
0000f210  mpyh           r9, r18, r82
0000f214  mpyu           r10, r82, r18
0000f218  stqd           r2, 0x20(r89)
0000f21c  lqx            r11, r89, r17
0000f220  lqr            r6, 0x1A580
0000f224  a              r15, r16, r9
0000f228  a              r77, r15, r10
0000f22c  rotqby         r3, r11, r78
0000f230  a              r4, r77, r79
0000f234  brsl           lr, JobDmaLargeCmd
0000f238  hbrr           unk_F278, Et__StreamBuffer__DecompressCacheBuffer
0000f23c  lqr            r76, 0x1A580
0000f240  shl            r7, r125, r76
0000f244  brsl           r3, unk_F248
0000f248  ai             r3, r3, 8
0000f24c  bid            r3
0000f250  wrch           ch22, r7
0000f254  wrch           ch23, r115
0000f258  rdch           r2, ch24
0000f25c  brsl           r2, unk_F260
0000f260  ai             r2, r2, 8
0000f264  bie            r2
0000f268  lqr            r75, 0x1A5A0
0000f26c  lr             r3, r89
0000f270  ai             r74, r75, 1
0000f274  stqr           r74, 0x1A5A0
0000f278  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
0000f27c  lqd            r82, 0x20(r89)
0000f280  rotqby         r80, r82, r89
0000f284  br             loc_E140
0000f288  il             r76, 0x2C
0000f28c  ai             r75, r90, 0x2C
0000f290  lqx            r74, r90, r76
0000f294  rotqby         r13, r74, r75
0000f298  il             r19, 0x3C
0000f29c  hbrr           unk_F30C, Et__StreamBuffer__CompressCacheBuffer
0000f2a0  il             r14, 0xC
0000f2a4  lqd            r18, 0x30(r90)
0000f2a8  ai             r2, r90, 0x3C
0000f2ac  lqx            r106, r90, r19
0000f2b0  ai             r16, r90, 0xC
0000f2b4  lqx            r10, r90, r14
0000f2b8  lqd            r17, 0x10(r90)
0000f2bc  rotqby         r4, r18, r90
0000f2c0  rotqby         r11, r106, r2
0000f2c4  rotqby         r8, r10, r16
0000f2c8  rotqby         r78, r17, r90
0000f2cc  andi           r77, r4, 0x40
0000f2d0  lqd            r9, 0x10(r11)
0000f2d4  and            r15, r8, r124
0000f2d8  ceqi           r79, r15, 0
0000f2dc  rotqby         r108, r9, r11
0000f2e0  selb           r82, r108, r78, r79
0000f2e4  brz            r77, unk_F3C8
0000f2e8  il             r3, 0x28
0000f2ec  ai             r5, r90, 0x28
0000f2f0  a              r47, r83, r13
0000f2f4  lqx            r48, r90, r3
0000f2f8  lr             r3, r90
0000f2fc  rotqby         r38, r48, r5
0000f300  sf             r45, r83, r38
0000f304  clgt           r46, r47, r38
0000f308  selb           r80, r13, r45, r46
0000f30c  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
0000f310  il             r43, 4
0000f314  lqd            r42, 0x20(r90)
0000f318  il             r44, 0x1C
0000f31c  hbrr           unk_F374, JobDmaLargeCmd
0000f320  mpyh           r34, r82, r80
0000f324  lqx            r37, r90, r43
0000f328  mpyh           r35, r80, r82
0000f32c  lqx            r40, r90, r44
0000f330  mpyu           r33, r82, r80
0000f334  lqr            r6, 0x1A590
0000f338  ai             r39, r90, 4
0000f33c  lnop
0000f340  ai             r41, r90, 0x1C
0000f344  rotqby         r36, r42, r90
0000f348  il             r7, 0x20
0000f34c  rotqby         r27, r37, r39
0000f350  rotqby         r3, r40, r41
0000f354  mpyh           r30, r82, r36
0000f358  mpyh           r31, r36, r82
0000f35c  mpyu           r29, r82, r36
0000f360  a              r32, r34, r35
0000f364  a              r5, r32, r33
0000f368  a              r28, r30, r31
0000f36c  a              r26, r28, r29
0000f370  a              r4, r26, r27
0000f374  brsl           lr, JobDmaLargeCmd
0000f378  lqr            r25, 0x1A590
0000f37c  shl            r12, r125, r25
0000f380  brsl           r3, unk_F384
0000f384  ai             r3, r3, 8
0000f388  bid            r3
0000f38c  wrch           ch22, r12
0000f390  wrch           ch23, r115
0000f394  rdch           r2, ch24
0000f398  brsl           r2, unk_F39C
0000f39c  ai             r2, r2, 8
0000f3a0  bie            r2
0000f3a4  lqr            r23, 0x1A5B0
0000f3a8  il             r24, 0x2C
0000f3ac  lnop
0000f3b0  ai             r21, r90, 0x2C
0000f3b4  lqx            r20, r90, r24
0000f3b8  ai             r22, r23, 1
0000f3bc  stqr           r22, 0x1A5B0
0000f3c0  nop            r127
0000f3c4  rotqby         r13, r20, r21
0000f3c8  il             r79, 0x24
0000f3cc  lqd            r64, 0x20(r90)
0000f3d0  ai             r7, r90, 0x24
0000f3d4  lqd            r77, 0x30(r90)
0000f3d8  il             r76, 4
0000f3dc  lqx            r75, r90, r79
0000f3e0  il             r6, 0x1C
0000f3e4  cwd            r66, 0(r90)
0000f3e8  mpyh           r71, r82, r13
0000f3ec  lqx            r72, r90, r76
0000f3f0  mpyh           r107, r13, r82
0000f3f4  mpyu           r69, r82, r13
0000f3f8  ai             r73, r90, 4
0000f3fc  shufb          r74, r127, r77, r66
0000f400  ai             r57, r90, 0x1C
0000f404  rotqby         r70, r75, r7
0000f408  il             r7, 0x40
0000f40c  rotqby         r54, r72, r73
0000f410  stqd           r74, 0x30(r90)
0000f414  sf             r65, r70, r118
0000f418  a              r56, r71, r107
0000f41c  lnop
0000f420  heqi           lr, r13, 0
0000f424  hbrr           unk_F46C, unk_F448
0000f428  clz            r17, r13
0000f42c  clz            r14, r65
0000f430  il             r15, 1
0000f434  fsmbi          r9, 0
0000f438  sf             r17, r14, r17
0000f43c  lr             r67, r65
0000f440  shl            r15, r15, r17
0000f444  shl            r14, r13, r17
0000f448  or             r18, r9, r15
0000f44c  rotqmbii       r15, r15, -1
0000f450  clgt           r16, r14, r67
0000f454  lnop
0000f458  sf             r17, r14, r67
0000f45c  rotqmbii       r14, r14, -1
0000f460  selb           r9, r18, r9, r16
0000f464  lnop
0000f468  selb           r67, r17, r67, r16
0000f46c  brnz           r15, loc_F448
0000f470  a              r68, r70, r65
0000f474  hbrr           unk_F4AC, JobDmaLargeCmd
0000f478  a              r5, r56, r69
0000f47c  sf             r63, r67, r68
0000f480  mpyh           r60, r82, r63
0000f484  shufb          r62, r63, r64, r66
0000f488  mpyh           r61, r63, r82
0000f48c  mpyu           r59, r82, r63
0000f490  stqd           r62, 0x20(r90)
0000f494  lqx            r55, r90, r6
0000f498  lqr            r6, 0x1A580
0000f49c  a              r58, r60, r61
0000f4a0  a              r53, r58, r59
0000f4a4  rotqby         r3, r55, r57
0000f4a8  a              r4, r53, r54
0000f4ac  brsl           lr, JobDmaLargeCmd
0000f4b0  hbrr           unk_F4F0, Et__StreamBuffer__DecompressCacheBuffer
0000f4b4  lqr            r52, 0x1A580
0000f4b8  shl            r51, r125, r52
0000f4bc  brsl           r3, unk_F4C0
0000f4c0  ai             r3, r3, 8
0000f4c4  bid            r3
0000f4c8  wrch           ch22, r51
0000f4cc  wrch           ch23, r115
0000f4d0  rdch           r2, ch24
0000f4d4  brsl           r2, unk_F4D8
0000f4d8  ai             r2, r2, 8
0000f4dc  bie            r2
0000f4e0  lqr            r50, 0x1A5A0
0000f4e4  lr             r3, r90
0000f4e8  ai             r49, r50, 1
0000f4ec  stqr           r49, 0x1A5A0
0000f4f0  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
0000f4f4  lqd            r82, 0x20(r90)
0000f4f8  rotqby         r83, r82, r90
0000f4fc  br             loc_E0D0
0000f500  il             r80, 0x2C
0000f504  ai             r54, r91, 0x2C
0000f508  lqx            r53, r91, r80
0000f50c  rotqby         r13, r53, r54
0000f510  il             r71, 0x3C
0000f514  hbrr           unk_F58C, Et__StreamBuffer__CompressCacheBuffer
0000f518  il             r65, 0xC
0000f51c  lqd            r70, 0x30(r91)
0000f520  ai             r67, r91, 0x3C
0000f524  lqx            r66, r91, r71
0000f528  ai             r64, r91, 0xC
0000f52c  lqx            r63, r91, r65
0000f530  lqd            r69, 0x10(r91)
0000f534  rotqby         r68, r70, r91
0000f538  rotqby         r60, r66, r67
0000f53c  rotqby         r62, r63, r64
0000f540  rotqby         r56, r69, r91
0000f544  andi           r55, r68, 0x40
0000f548  lqd            r59, 0x10(r60)
0000f54c  and            r61, r62, r124
0000f550  ceqi           r57, r61, 0
0000f554  rotqby         r58, r59, r60
0000f558  selb           r82, r58, r56, r57
0000f55c  brz            r55, unk_F648
0000f560  il             r25, 0x28
0000f564  lqd            r23, 0x3C0(sp)
0000f568  ai             r12, r91, 0x28
0000f56c  lr             r3, r91
0000f570  lqx            r24, r91, r25
0000f574  a              r21, r23, r13
0000f578  rotqby         r22, r24, r12
0000f57c  sf             r19, r23, r22
0000f580  clgt           r20, r21, r22
0000f584  lnop
0000f588  selb           r106, r13, r19, r20
0000f58c  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
0000f590  il             r18, 4
0000f594  lqd            r17, 0x20(r91)
0000f598  il             r14, 0x1C
0000f59c  hbrr           unk_F5F4, JobDmaLargeCmd
0000f5a0  mpyh           r15, r82, r106
0000f5a4  lqx            r2, r91, r18
0000f5a8  mpyh           r83, r106, r82
0000f5ac  lqx            r16, r91, r14
0000f5b0  mpyu           r11, r82, r106
0000f5b4  lqr            r6, 0x1A590
0000f5b8  ai             r10, r91, 4
0000f5bc  lnop
0000f5c0  ai             r4, r91, 0x1C
0000f5c4  rotqby         r8, r17, r91
0000f5c8  il             r7, 0x20
0000f5cc  rotqby         r79, r2, r10
0000f5d0  rotqby         r3, r16, r4
0000f5d4  mpyh           r110, r82, r8
0000f5d8  mpyh           r111, r8, r82
0000f5dc  mpyu           r109, r82, r8
0000f5e0  a              r9, r15, r83
0000f5e4  a              r5, r9, r11
0000f5e8  a              r108, r110, r111
0000f5ec  a              r78, r108, r109
0000f5f0  a              r4, r78, r79
0000f5f4  brsl           lr, JobDmaLargeCmd
0000f5f8  lqr            r77, 0x1A590
0000f5fc  shl            r76, r125, r77
0000f600  brsl           r3, unk_F604
0000f604  ai             r3, r3, 8
0000f608  bid            r3
0000f60c  wrch           ch22, r76
0000f610  wrch           ch23, r115
0000f614  rdch           r2, ch24
0000f618  brsl           r2, unk_F61C
0000f61c  ai             r2, r2, 8
0000f620  bie            r2
0000f624  lqr            r74, 0x1A5B0
0000f628  il             r75, 0x2C
0000f62c  lnop
0000f630  ai             r72, r91, 0x2C
0000f634  lqx            r107, r91, r75
0000f638  ai             r73, r74, 1
0000f63c  stqr           r73, 0x1A5B0
0000f640  nop            r127
0000f644  rotqby         r13, r107, r72
0000f648  il             r80, 0x24
0000f64c  lqd            r43, 0x20(r91)
0000f650  ai             r7, r91, 0x24
0000f654  lqd            r54, 0x30(r91)
0000f658  il             r53, 4
0000f65c  lqx            r6, r91, r80
0000f660  il             r40, 0x1C
0000f664  cwd            r44, 0(r91)
0000f668  mpyh           r48, r82, r13
0000f66c  lqx            r50, r91, r53
0000f670  mpyh           r49, r13, r82
0000f674  mpyu           r47, r82, r13
0000f678  ai             r51, r91, 4
0000f67c  shufb          r52, r127, r54, r44
0000f680  ai             r34, r91, 0x1C
0000f684  rotqby         r3, r6, r7
0000f688  il             r7, 0x40
0000f68c  rotqby         r32, r50, r51
0000f690  stqd           r52, 0x30(r91)
0000f694  sf             r38, r3, r118
0000f698  a              r5, r48, r49
0000f69c  lnop
0000f6a0  heqi           lr, r13, 0
0000f6a4  hbrr           unk_F6EC, unk_F6C8
0000f6a8  clz            r17, r13
0000f6ac  clz            r14, r38
0000f6b0  il             r15, 1
0000f6b4  fsmbi          r9, 0
0000f6b8  sf             r17, r14, r17
0000f6bc  lr             r46, r38
0000f6c0  shl            r15, r15, r17
0000f6c4  shl            r14, r13, r17
0000f6c8  or             r18, r9, r15
0000f6cc  rotqmbii       r15, r15, -1
0000f6d0  clgt           r16, r14, r46
0000f6d4  lnop
0000f6d8  sf             r17, r14, r46
0000f6dc  rotqmbii       r14, r14, -1
0000f6e0  selb           r9, r18, r9, r16
0000f6e4  lnop
0000f6e8  selb           r46, r17, r46, r16
0000f6ec  brnz           r15, loc_F6C8
0000f6f0  a              r45, r3, r38
0000f6f4  hbrr           unk_F72C, JobDmaLargeCmd
0000f6f8  a              r5, r5, r47
0000f6fc  sf             r42, r46, r45
0000f700  mpyh           r37, r82, r42
0000f704  shufb          r41, r42, r43, r44
0000f708  mpyh           r39, r42, r82
0000f70c  mpyu           r36, r82, r42
0000f710  stqd           r41, 0x20(r91)
0000f714  lqx            r33, r91, r40
0000f718  lqr            r6, 0x1A580
0000f71c  a              r35, r37, r39
0000f720  a              r31, r35, r36
0000f724  rotqby         r3, r33, r34
0000f728  a              r4, r31, r32
0000f72c  brsl           lr, JobDmaLargeCmd
0000f730  hbrr           unk_F770, Et__StreamBuffer__DecompressCacheBuffer
0000f734  lqr            r30, 0x1A580
0000f738  shl            r29, r125, r30
0000f73c  brsl           r3, unk_F740
0000f740  ai             r3, r3, 8
0000f744  bid            r3
0000f748  wrch           ch22, r29
0000f74c  wrch           ch23, r115
0000f750  rdch           r2, ch24
0000f754  brsl           r2, unk_F758
0000f758  ai             r2, r2, 8
0000f75c  bie            r2
0000f760  lqr            r28, 0x1A5A0
0000f764  lr             r3, r91
0000f768  ai             r27, r28, 1
0000f76c  stqr           r27, 0x1A5A0
0000f770  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
0000f774  lqd            r26, 0x20(r91)
0000f778  rotqby         r82, r26, r91
0000f77c  stqd           r82, 0x3C0(sp)
0000f780  br             loc_E060
0000f784  il             r36, 0x2C
0000f788  ai             r35, r92, 0x2C
0000f78c  lqx            r34, r92, r36
0000f790  nop            r127
0000f794  rotqby         r13, r34, r35
0000f798  il             r51, 0x3C
0000f79c  hbrr           unk_F814, Et__StreamBuffer__CompressCacheBuffer
0000f7a0  il             r50, 0xC
0000f7a4  lqd            r49, 0x30(r92)
0000f7a8  ai             r46, r92, 0x3C
0000f7ac  lqx            r106, r92, r51
0000f7b0  ai             r3, r92, 0xC
0000f7b4  lqx            r45, r92, r50
0000f7b8  lqd            r48, 0x10(r92)
0000f7bc  rotqby         r47, r49, r92
0000f7c0  rotqby         r42, r106, r46
0000f7c4  rotqby         r44, r45, r3
0000f7c8  rotqby         r38, r48, r92
0000f7cc  andi           r37, r47, 0x40
0000f7d0  lqd            r41, 0x10(r42)
0000f7d4  and            r43, r44, r124
0000f7d8  ceqi           r39, r43, 0
0000f7dc  rotqby         r40, r41, r42
0000f7e0  selb           r82, r40, r38, r39
0000f7e4  brz            r37, unk_F8D0
0000f7e8  il             r110, 0x28
0000f7ec  lqd            r79, 0x3D0(sp)
0000f7f0  ai             r109, r92, 0x28
0000f7f4  lr             r3, r92
0000f7f8  lqx            r108, r92, r110
0000f7fc  a              r77, r79, r13
0000f800  rotqby         r78, r108, r109
0000f804  sf             r75, r79, r78
0000f808  clgt           r76, r77, r78
0000f80c  lnop
0000f810  selb           r107, r13, r75, r76
0000f814  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
0000f818  il             r73, 4
0000f81c  lqd            r72, 0x20(r92)
0000f820  il             r74, 0x1C
0000f824  hbrr           unk_F87C, JobDmaLargeCmd
0000f828  mpyh           r66, r82, r107
0000f82c  lqx            r69, r92, r73
0000f830  mpyh           r67, r107, r82
0000f834  lqx            r65, r92, r74
0000f838  mpyu           r64, r82, r107
0000f83c  lqr            r6, 0x1A590
0000f840  ai             r70, r92, 4
0000f844  lnop
0000f848  ai             r71, r92, 0x1C
0000f84c  rotqby         r68, r72, r92
0000f850  il             r7, 0x20
0000f854  rotqby         r58, r69, r70
0000f858  rotqby         r3, r65, r71
0000f85c  mpyh           r61, r82, r68
0000f860  mpyh           r62, r68, r82
0000f864  mpyu           r60, r82, r68
0000f868  a              r63, r66, r67
0000f86c  a              r5, r63, r64
0000f870  a              r59, r61, r62
0000f874  a              r57, r59, r60
0000f878  a              r4, r57, r58
0000f87c  brsl           lr, JobDmaLargeCmd
0000f880  lqr            r56, 0x1A590
0000f884  shl            r55, r125, r56
0000f888  brsl           r3, unk_F88C
0000f88c  ai             r3, r3, 8
0000f890  bid            r3
0000f894  wrch           ch22, r55
0000f898  wrch           ch23, r115
0000f89c  rdch           r2, ch24
0000f8a0  brsl           r2, unk_F8A4
0000f8a4  ai             r2, r2, 8
0000f8a8  bie            r2
0000f8ac  lqr            r54, 0x1A5B0
0000f8b0  il             r80, 0x2C
0000f8b4  lnop
0000f8b8  ai             r6, r92, 0x2C
0000f8bc  lqx            r52, r92, r80
0000f8c0  ai             r53, r54, 1
0000f8c4  stqr           r53, 0x1A5B0
0000f8c8  nop            r127
0000f8cc  rotqby         r13, r52, r6
0000f8d0  il             r33, 0x24
0000f8d4  lqd            r19, 0x20(r92)
0000f8d8  ai             r7, r92, 0x24
0000f8dc  lqd            r32, 0x30(r92)
0000f8e0  il             r31, 4
0000f8e4  lqx            r5, r92, r33
0000f8e8  mpyh           r26, r82, r13
0000f8ec  cwd            r20, 0(r92)
0000f8f0  mpyh           r27, r13, r82
0000f8f4  lqx            r28, r92, r31
0000f8f8  mpyu           r24, r82, r13
0000f8fc  ai             r29, r92, 4
0000f900  ai             r83, r92, 0x1C
0000f904  shufb          r30, r127, r32, r20
0000f908  rotqby         r12, r5, r7
0000f90c  il             r7, 0x40
0000f910  nop            r127
0000f914  rotqby         r8, r28, r29
0000f918  a              r23, r26, r27
0000f91c  stqd           r30, 0x30(r92)
0000f920  sf             r25, r12, r120
0000f924  a              r5, r23, r24
0000f928  heqi           lr, r13, 0
0000f92c  hbrr           unk_F974, unk_F950
0000f930  clz            r15, r13
0000f934  clz            r18, r25
0000f938  il             r9, 1
0000f93c  fsmbi          r17, 0
0000f940  sf             r15, r18, r15
0000f944  lr             r22, r25
0000f948  shl            r9, r9, r15
0000f94c  shl            r18, r13, r15
0000f950  or             r16, r17, r9
0000f954  rotqmbii       r9, r9, -1
0000f958  clgt           r14, r18, r22
0000f95c  lnop
0000f960  sf             r15, r18, r22
0000f964  rotqmbii       r18, r18, -1
0000f968  selb           r17, r16, r17, r14
0000f96c  lnop
0000f970  selb           r22, r15, r22, r14
0000f974  brnz           r9, loc_F950
0000f978  a              r21, r12, r25
0000f97c  hbrr           unk_F9B4, JobDmaLargeCmd
0000f980  il             r17, 0x1C
0000f984  sf             r14, r22, r21
0000f988  mpyh           r4, r82, r14
0000f98c  shufb          r18, r14, r19, r20
0000f990  mpyh           r16, r14, r82
0000f994  mpyu           r10, r82, r14
0000f998  stqd           r18, 0x20(r92)
0000f99c  lqx            r15, r92, r17
0000f9a0  lqr            r6, 0x1A580
0000f9a4  a              r2, r4, r16
0000f9a8  a              r11, r2, r10
0000f9ac  rotqby         r3, r15, r83
0000f9b0  a              r4, r11, r8
0000f9b4  brsl           lr, JobDmaLargeCmd
0000f9b8  hbrr           unk_F9F8, Et__StreamBuffer__DecompressCacheBuffer
0000f9bc  lqr            r82, 0x1A580
0000f9c0  shl            r9, r125, r82
0000f9c4  brsl           r3, unk_F9C8
0000f9c8  ai             r3, r3, 8
0000f9cc  bid            r3
0000f9d0  wrch           ch22, r9
0000f9d4  wrch           ch23, r115
0000f9d8  rdch           r2, ch24
0000f9dc  brsl           r2, unk_F9E0
0000f9e0  ai             r2, r2, 8
0000f9e4  bie            r2
0000f9e8  lqr            r114, 0x1A5A0
0000f9ec  lr             r3, r92
0000f9f0  ai             r113, r114, 1
0000f9f4  stqr           r113, 0x1A5A0
0000f9f8  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
0000f9fc  lqd            r112, 0x20(r92)
0000fa00  rotqby         r111, r112, r92
0000fa04  stqd           r111, 0x3D0(sp)
0000fa08  br             loc_DFE8
0000fa0c  il             r10, 0x2C
0000fa10  ai             r2, r121, 0x2C
0000fa14  lqx            r81, r121, r10
0000fa18  nop            r127
0000fa1c  rotqby         r13, r81, r2
0000fa20  il             r25, 0x3C
0000fa24  hbrr           unk_FA9C, Et__StreamBuffer__CompressCacheBuffer
0000fa28  il             r24, 0xC
0000fa2c  lqd            r23, 0x30(r121)
0000fa30  ai             r20, r121, 0x3C
0000fa34  lqx            r19, r121, r25
0000fa38  ai             r14, r121, 0xC
0000fa3c  lqx            r18, r121, r24
0000fa40  lqd            r22, 0x10(r121)
0000fa44  rotqby         r21, r23, r121
0000fa48  rotqby         r16, r19, r20
0000fa4c  rotqby         r83, r18, r14
0000fa50  rotqby         r12, r22, r121
0000fa54  andi           r4, r21, 0x40
0000fa58  lqd            r15, 0x10(r16)
0000fa5c  and            r17, r83, r124
0000fa60  ceqi           r7, r17, 0
0000fa64  rotqby         r8, r15, r16
0000fa68  selb           r81, r8, r12, r7
0000fa6c  brz            r4, unk_FB58
0000fa70  il             r54, 0x28
0000fa74  lr             r3, r121
0000fa78  ai             r53, r121, 0x28
0000fa7c  lnop
0000fa80  a              r51, r80, r13
0000fa84  lqx            r6, r121, r54
0000fa88  rotqby         r52, r6, r53
0000fa8c  sf             r49, r80, r52
0000fa90  clgt           r50, r51, r52
0000fa94  lnop
0000fa98  selb           r106, r13, r49, r50
0000fa9c  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
0000faa0  il             r47, 4
0000faa4  lqd            r46, 0x20(r121)
0000faa8  il             r48, 0x1C
0000faac  hbrr           unk_FB04, JobDmaLargeCmd
0000fab0  mpyh           r40, r81, r106
0000fab4  lqx            r43, r121, r47
0000fab8  mpyh           r41, r106, r81
0000fabc  lqx            r3, r121, r48
0000fac0  mpyu           r39, r81, r106
0000fac4  lqr            r6, 0x1A590
0000fac8  ai             r44, r121, 4
0000facc  lnop
0000fad0  ai             r45, r121, 0x1C
0000fad4  rotqby         r42, r46, r121
0000fad8  il             r7, 0x20
0000fadc  rotqby         r33, r43, r44
0000fae0  rotqby         r3, r3, r45
0000fae4  mpyh           r36, r81, r42
0000fae8  mpyh           r37, r42, r81
0000faec  mpyu           r35, r81, r42
0000faf0  a              r38, r40, r41
0000faf4  a              r5, r38, r39
0000faf8  a              r34, r36, r37
0000fafc  a              r32, r34, r35
0000fb00  a              r4, r32, r33
0000fb04  brsl           lr, JobDmaLargeCmd
0000fb08  lqr            r31, 0x1A590
0000fb0c  shl            r5, r125, r31
0000fb10  brsl           r3, unk_FB14
0000fb14  ai             r3, r3, 8
0000fb18  bid            r3
0000fb1c  wrch           ch22, r5
0000fb20  wrch           ch23, r115
0000fb24  rdch           r2, ch24
0000fb28  brsl           r2, unk_FB2C
0000fb2c  ai             r2, r2, 8
0000fb30  bie            r2
0000fb34  lqr            r29, 0x1A5B0
0000fb38  il             r30, 0x2C
0000fb3c  lnop
0000fb40  ai             r27, r121, 0x2C
0000fb44  lqx            r26, r121, r30
0000fb48  ai             r28, r29, 1
0000fb4c  stqr           r28, 0x1A5B0
0000fb50  nop            r127
0000fb54  rotqby         r13, r26, r27
0000fb58  il             r9, 0x24
0000fb5c  lqd            r71, 0x20(r121)
0000fb60  ai             r112, r121, 0x24
0000fb64  lqd            r114, 0x30(r121)
0000fb68  il             r113, 4
0000fb6c  lqx            r111, r121, r9
0000fb70  il             r69, 0x1C
0000fb74  cwd            r72, 0(r121)
0000fb78  mpyh           r79, r81, r13
0000fb7c  lqx            r108, r121, r113
0000fb80  mpyh           r107, r13, r81
0000fb84  mpyu           r76, r81, r13
0000fb88  ai             r109, r121, 4
0000fb8c  shufb          r110, r127, r114, r72
0000fb90  ai             r63, r121, 0x1C
0000fb94  rotqby         r77, r111, r112
0000fb98  il             r7, 0x40
0000fb9c  rotqby         r61, r108, r109
0000fba0  stqd           r110, 0x30(r121)
0000fba4  sf             r78, r77, r120
0000fba8  a              r75, r79, r107
0000fbac  lnop
0000fbb0  heqi           lr, r13, 0
0000fbb4  hbrr           unk_FBFC, unk_FBD8
0000fbb8  clz            r9, r13
0000fbbc  clz            r16, r78
0000fbc0  il             r17, 1
0000fbc4  fsmbi          r15, 0
0000fbc8  sf             r9, r16, r9
0000fbcc  lr             r73, r78
0000fbd0  shl            r17, r17, r9
0000fbd4  shl            r16, r13, r9
0000fbd8  or             r14, r15, r17
0000fbdc  rotqmbii       r17, r17, -1
0000fbe0  clgt           r18, r16, r73
0000fbe4  lnop
0000fbe8  sf             r9, r16, r73
0000fbec  rotqmbii       r16, r16, -1
0000fbf0  selb           r15, r14, r15, r18
0000fbf4  lnop
0000fbf8  selb           r73, r9, r73, r18
0000fbfc  brnz           r17, loc_FBD8
0000fc00  a              r74, r77, r78
0000fc04  hbrr           unk_FC3C, JobDmaLargeCmd
0000fc08  a              r5, r75, r76
0000fc0c  sf             r65, r73, r74
0000fc10  mpyh           r67, r81, r65
0000fc14  shufb          r70, r65, r71, r72
0000fc18  mpyh           r68, r65, r81
0000fc1c  mpyu           r66, r81, r65
0000fc20  stqd           r70, 0x20(r121)
0000fc24  lqx            r62, r121, r69
0000fc28  lqr            r6, 0x1A580
0000fc2c  a              r64, r67, r68
0000fc30  a              r60, r64, r66
0000fc34  rotqby         r3, r62, r63
0000fc38  a              r4, r60, r61
0000fc3c  brsl           lr, JobDmaLargeCmd
0000fc40  hbrr           unk_FC80, Et__StreamBuffer__DecompressCacheBuffer
0000fc44  lqr            r59, 0x1A580
0000fc48  shl            r58, r125, r59
0000fc4c  brsl           r3, unk_FC50
0000fc50  ai             r3, r3, 8
0000fc54  bid            r3
0000fc58  wrch           ch22, r58
0000fc5c  wrch           ch23, r115
0000fc60  rdch           r2, ch24
0000fc64  brsl           r2, unk_FC68
0000fc68  ai             r2, r2, 8
0000fc6c  bie            r2
0000fc70  lqr            r57, 0x1A5A0
0000fc74  lr             r3, r121
0000fc78  ai             r56, r57, 1
0000fc7c  stqr           r56, 0x1A5A0
0000fc80  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
0000fc84  lqd            r55, 0x20(r121)
0000fc88  rotqby         r80, r55, r121
0000fc8c  br             loc_DF50
0000fc90  il             r121, 0
0000fc94  brnz           r9, loc_D8C0
0000fc98  br             loc_D944
0000fc9c  lnop

Etc::Fur::RibbonRenderStage::ProcessElements
0000fca0  nop            r127
0000fca4  stqd           r80, var_10(sp)
0000fca8  lr             r80, r3
0000fcac  stqd           lr, arg_10(sp)
0000fcb0  stqd           r126, var_20(sp)
0000fcb4  stqd           sp, var_50(sp)
0000fcb8  ai             sp, sp, -0x50
0000fcbc  brsl           r2, sub_FCC0
0000fcc0  ai             r2, r2, 8
0000fcc4  bid            r2
0000fcc8  nop            r127
0000fccc  lqr            r15, xmmword_1A280
0000fcd0  ilhu           r3, 0x1000
0000fcd4  fsmbi          r4, 0
0000fcd8  il             r5, 0
0000fcdc  lqd            r14, 0x50(r15)
0000fce0  rotqby         r13, r14, r15
0000fce4  bisl           lr, r13
0000fce8  brsl           r2, unk_FCEC
0000fcec  ai             r2, r2, 8
0000fcf0  bie            r2
0000fcf4  lqr            r11, xmmword_19AE0
0000fcf8  lqd            r3, 0x20(sp)
0000fcfc  cdd            r12, 0(sp)
0000fd00  rdch           r2, ch8
0000fd04  shufb          r5, r11, r3, r12
0000fd08  stqd           r5, 0x20(sp)
0000fd0c  brsl           r2, unk_FD10
0000fd10  ai             r2, r2, 8
0000fd14  bid            r2
0000fd18  lqr            r10, xmmword_1A280
0000fd1c  ilhu           r4, 0x8000
0000fd20  ilhu           r3, 0x1003
0000fd24  ori            r4, r4, 1
0000fd28  ai             r5, sp, 0x20
0000fd2c  lqd            r9, 0x50(r10)
0000fd30  rotqby         r8, r9, r10
0000fd34  bisl           lr, r8
0000fd38  nop            r127
0000fd3c  brsl           r2, unk_FD40
0000fd40  ai             r2, r2, 8
0000fd44  bie            r2
0000fd48  lr             r3, r80
0000fd4c  brsl           lr, Etc__Fur__RibbonRenderStage__BuildGeometry
0000fd50  rdch           r2, ch8
0000fd54  brsl           r2, unk_FD58
0000fd58  ai             r2, r2, 8
0000fd5c  bid            r2
0000fd60  nop            r127
0000fd64  lqr            r6, xmmword_1A280
0000fd68  ilhu           r3, 0x1001
0000fd6c  fsmbi          r4, 0
0000fd70  il             r5, 0
0000fd74  lqd            r7, 0x50(r6)
0000fd78  rotqby         r2, r7, r6
0000fd7c  bisl           lr, r2
0000fd80  brsl           r2, unk_FD84
0000fd84  ai             r2, r2, 8
0000fd88  bie            r2
0000fd8c  lqd            lr, 0x60(sp)
0000fd90  ai             sp, sp, 0x50
0000fd94  lqd            r80, -0x10(sp)
0000fd98  lqd            r126, -0x20(sp)
0000fd9c  bi             lr

Etc::Fur::ShellRenderStage::BuildFinGeometry
0000fda0  il             r33, -0x220
0000fda4  lqd            r31, 0(r3)
0000fda8  il             r11, 4
0000fdac  stqd           r85, var_60(sp)
0000fdb0  il             r32, 8
0000fdb4  stqd           r86, var_70(sp)
0000fdb8  ai             r26, r3, 4
0000fdbc  stqd           r87, var_80(sp)
0000fdc0  il             r27, 0xC
0000fdc4  stqd           lr, arg_10(sp)
0000fdc8  ai             r14, r3, 8
0000fdcc  stqd           r80, var_10(sp)
0000fdd0  ai             r15, r3, 0xC
0000fdd4  stqd           r81, var_20(sp)
0000fdd8  il             r20, 0x1C
0000fddc  stqd           r82, var_30(sp)
0000fde0  il             r19, 0x14
0000fde4  hbrp
0000fde8  ai             r12, r3, 0x1C
0000fdec  stqd           r83, var_40(sp)
0000fdf0  stqd           r84, var_50(sp)
0000fdf4  stqd           r88, var_90(sp)
0000fdf8  stqd           r89, var_A0(sp)
0000fdfc  stqd           r90, var_B0(sp)
0000fe00  stqd           r91, var_C0(sp)
0000fe04  stqd           r92, var_D0(sp)
0000fe08  stqd           r93, var_E0(sp)
0000fe0c  stqd           r94, var_F0(sp)
0000fe10  stqd           r95, var_100(sp)
0000fe14  stqd           r96, var_110(sp)
0000fe18  stqd           r97, var_120(sp)
0000fe1c  stqd           r98, var_130(sp)
0000fe20  stqd           r99, var_140(sp)
0000fe24  stqd           r100, var_150(sp)
0000fe28  stqd           r101, var_160(sp)
0000fe2c  hbrp
0000fe30  stqd           r102, var_170(sp)
0000fe34  stqd           r103, var_180(sp)
0000fe38  stqd           r104, var_190(sp)
0000fe3c  stqd           r105, var_1A0(sp)
0000fe40  stqd           r106, var_1B0(sp)
0000fe44  stqd           r107, var_1C0(sp)
0000fe48  stqd           r108, var_1D0(sp)
0000fe4c  stqd           r109, var_1E0(sp)
0000fe50  stqd           r126, var_1F0(sp)
0000fe54  stqd           sp, var_220(sp)
0000fe58  a              sp, sp, r33
0000fe5c  lqx            r25, r3, r11
0000fe60  rotqby         r29, r31, r3
0000fe64  lqd            r28, arg_20(sp)
0000fe68  cwd            r30, arg_0(sp)
0000fe6c  lqx            r18, r3, r32
0000fe70  cwd            r23, arg_0+4(sp)
0000fe74  rotqby         r21, r25, r26
0000fe78  lqx            r8, r3, r27
0000fe7c  shufb          r22, r29, r28, r30
0000fe80  cwd            r13, arg_0+8(sp)
0000fe84  rotqby         r16, r18, r14
0000fe88  lqd            r24, 0x20(r3)
0000fe8c  shufb          r17, r21, r22, r23
0000fe90  rotqby         r5, r8, r15
0000fe94  lqx            r7, r3, r20
0000fe98  lqx            r9, r3, r19
0000fe9c  shufb          r6, r16, r17, r13
0000fea0  ai             r4, r5, 4
0000fea4  rotqby         r86, r24, r3
0000fea8  ai             r3, r3, 0x14
0000feac  stqd           r6, arg_20(sp)
0000feb0  lqx            r2, r5, r11
0000feb4  rotqby         r87, r7, r12
0000feb8  rotqby         r85, r9, r3
0000febc  rotqby         r10, r2, r4
0000fec0  nop            r127
0000fec4  brz            r10, loc_FF48
0000fec8  il             r42, 0x18
0000fecc  hbrr           loc_FF10, loc_FF34
0000fed0  ai             r41, r5, 0x18
0000fed4  fsmbi          r7, 0
0000fed8  ilhu           r36, 0x7F8C
0000fedc  lqx            r40, r5, r42
0000fee0  il             r8, 0
0000fee4  fsmbi          r9, 0
0000fee8  iohl           r36, 0x98FE
0000feec  lr             r11, r36
0000fef0  nop            r127
0000fef4  rotqby         r4, r40, r41
0000fef8  lr             r6, r4
0000fefc  lqd            r39, 0(r4)
0000ff00  rotqby         r38, r39, r4
0000ff04  lqd            r37, 0(r38)
0000ff08  rotqby         r35, r37, r38
0000ff0c  ceq            r34, r35, r36
0000ff10  brz            r34, loc_FF34
0000ff14  br             loc_117B0
0000ff18  lqd            r47, 0(r6)
0000ff1c  hbrr           loc_FF44, loc_FF18
0000ff20  rotqby         r46, r47, r6
0000ff24  lqd            r45, 0(r46)
0000ff28  rotqby         r44, r45, r46
0000ff2c  ceq            r43, r44, r11
0000ff30  brnz           r43, loc_117A0
0000ff34  ai             r8, r8, 1
0000ff38  ai             r6, r6, 4
0000ff3c  ceq            r48, r10, r8
0000ff40  ai             r9, r9, 4
0000ff44  brz            r48, loc_FF18
0000ff48  il             r102, 0
0000ff4c  il             r4, 0x150
0000ff50  il             r5, 0x10
0000ff54  lnop
0000ff58  ai             r3, sp, arg_20
0000ff5c  brsl           lr, Et__Mem__FrameAllocator__Allocate
0000ff60  il             r4, 0x150
0000ff64  lr             r104, r3
0000ff68  il             r5, 0x10
0000ff6c  lnop
0000ff70  ai             r3, sp, arg_20
0000ff74  brsl           lr, Et__Mem__FrameAllocator__Allocate
0000ff78  il             r5, 0x150
0000ff7c  hbrr           loc_FFAC, JobDmaLargeCmd
0000ff80  lr             r84, r3
0000ff84  lqd            r107, 0x40(r85)
0000ff88  lr             r3, r104
0000ff8c  lqr            r6, 0x1A580
0000ff90  il             r7, 0x40
0000ff94  lqd            r101, 0(r85)
0000ff98  il             r95, 1
0000ff9c  lqd            r100, 0x10(r85)
0000ffa0  lqd            r99, 0x20(r85)
0000ffa4  lqd            r98, 0x30(r85)
0000ffa8  rotqbyi        r4, r107, 8
0000ffac  brsl           lr, JobDmaLargeCmd
0000ffb0  hbrr           unk_10008, JobDmaLargeCmd
0000ffb4  lqr            r106, 0x1A580
0000ffb8  shl            r105, r95, r106
0000ffbc  brsl           r3, sub_FFC0
0000ffc0  ai             r3, r3, 8
0000ffc4  bid            r3
0000ffc8  il             r93, 2
0000ffcc  wrch           ch22, r105
0000ffd0  wrch           ch23, r93
0000ffd4  rdch           r2, ch24
0000ffd8  brsl           r2, unk_FFDC
0000ffdc  ai             r2, r2, 8
0000ffe0  bie            r2
0000ffe4  lqr            r103, 0x1A5A0
0000ffe8  il             r5, 0x150
0000ffec  lqr            r6, 0x1A580
0000fff0  il             r7, 0x40
0000fff4  lnop
0000fff8  lr             r3, r84
0000fffc  lqd            r4, 0x40(r85)
00010000  ai             r97, r103, 1
00010004  stqr           r97, 0x1A5A0
00010008  brsl           lr, JobDmaLargeCmd
0001000c  hbrr           unk_10054, Et__Mem__FrameAllocator__GetFreeSizeBytes
00010010  lqr            r96, 0x1A580
00010014  shl            r94, r95, r96
00010018  brsl           r2, unk_1001C
0001001c  ai             r2, r2, 8
00010020  bid            r2
00010024  wrch           ch22, r94
00010028  wrch           ch23, r93
0001002c  rdch           r2, ch24
00010030  brsl           r2, unk_10034
00010034  ai             r2, r2, 8
00010038  bie            r2
0001003c  lqr            r92, 0x1A5A0
00010040  ai             r3, sp, 0x20
00010044  a              r83, r87, r86
00010048  ai             r91, r92, 1
0001004c  stqr           r91, 0x1A5A0
00010050  nop            r127
00010054  brsl           lr, Et__Mem__FrameAllocator__GetFreeSizeBytes
00010058  il             r75, 0x10
0001005c  lqd            r90, 0x10(r102)
00010060  il             r5, 0x10
00010064  lqd            r88, 0x10(r84)
00010068  lqd            r79, 0x10(r104)
0001006c  rotqby         r89, r90, r102
00010070  rotqby         r71, r88, r84
00010074  rotqby         r70, r79, r104
00010078  shli           r72, r89, 2
0001007c  a              r78, r71, r72
00010080  a              r77, r71, r78
00010084  lnop
00010088  heqi           lr, r77, 0
0001008c  hbrr           unk_100D4, unk_100B0
00010090  clz            r13, r77
00010094  clz            r9, r3
00010098  il             r11, 1
0001009c  fsmbi          r76, 0
000100a0  sf             r13, r9, r13
000100a4  lr             r8, r3
000100a8  shl            r11, r11, r13
000100ac  shl            r9, r77, r13
000100b0  or             r14, r76, r11
000100b4  rotqmbii       r11, r11, -1
000100b8  clgt           r12, r9, r8
000100bc  lnop
000100c0  sf             r13, r9, r8
000100c4  rotqmbii       r9, r9, -1
000100c8  selb           r76, r14, r76, r12
000100cc  lnop
000100d0  selb           r8, r13, r8, r12
000100d4  brnz           r11, loc_100B0
000100d8  ai             r3, sp, 0x20
000100dc  hbrr           unk_1012C, Et__Mem__FrameAllocator__Allocate
000100e0  andi           r73, r76, -0x10
000100e4  ceqi           r74, r73, 0
000100e8  selb           r69, r73, r75, r74
000100ec  mpyh           r67, r69, r72
000100f0  mpyh           r68, r72, r69
000100f4  mpyu           r64, r69, r72
000100f8  mpyh           r65, r69, r70
000100fc  mpyh           r66, r70, r69
00010100  mpyh           r61, r69, r71
00010104  mpyh           r62, r71, r69
00010108  mpyu           r58, r69, r71
0001010c  mpyu           r60, r69, r70
00010110  a              r63, r67, r68
00010114  a              r59, r65, r66
00010118  a              r80, r63, r64
0001011c  a              r57, r61, r62
00010120  lr             r4, r80
00010124  a              r81, r59, r60
00010128  a              r82, r57, r58
0001012c  brsl           lr, Et__Mem__FrameAllocator__Allocate
00010130  lr             r5, r80
00010134  lnop
00010138  lr             r4, r3
0001013c  lr             r3, r102
00010140  nop            r127
00010144  brsl           lr, Et__StreamBuffer__SetCacheBuffer
00010148  lr             r5, r83
0001014c  lr             r3, r102
00010150  lr             r4, r87
00010154  brsl           lr, Et__StreamBuffer__SetCacheElementRange
00010158  lr             r4, r81
0001015c  il             r5, 0x10
00010160  ai             r3, sp, 0x20
00010164  brsl           lr, Et__Mem__FrameAllocator__Allocate
00010168  lr             r5, r81
0001016c  lnop
00010170  lr             r4, r3
00010174  lr             r3, r104
00010178  nop            r127
0001017c  brsl           lr, Et__StreamBuffer__SetCacheBuffer
00010180  lr             r3, r104
00010184  lr             r4, r87
00010188  lr             r5, r83
0001018c  brsl           lr, Et__StreamBuffer__SetCacheElementRange
00010190  lr             r4, r82
00010194  il             r5, 0x10
00010198  ai             r3, sp, 0x20
0001019c  brsl           lr, Et__Mem__FrameAllocator__Allocate
000101a0  lr             r5, r82
000101a4  lnop
000101a8  lr             r4, r3
000101ac  lr             r3, r84
000101b0  nop            r127
000101b4  brsl           lr, Et__StreamBuffer__SetCacheBuffer
000101b8  il             r4, 0
000101bc  lqd            r56, 0x40(r85)
000101c0  rotqbyi        r3, r56, 4
000101c4  brsl           lr, SpuWaitDependency
000101c8  il             r55, 0x14
000101cc  hbrr           unk_10210, unk_10230
000101d0  ai             r54, r84, 0x14
000101d4  lqx            r53, r84, r55
000101d8  nop            r127
000101dc  rotqby         r52, r53, r54
000101e0  lr             r4, r52
000101e4  brz            r52, unk_1023C
000101e8  ilhu           r3, 0xB9D3
000101ec  lqd            r10, 0x50(r84)
000101f0  il             r6, 0
000101f4  iohl           r3, 0x1B0A
000101f8  rotqby         r109, r10, r84
000101fc  ceq            r108, r109, r3
00010200  nop            r127
00010204  brnz           r108, unk_10240
00010208  lr             r5, r3
0001020c  lr             r3, r84
00010210  br             unk_10230
00010214  hbrr           unk_10238, loc_10214
00010218  nop            r127
0001021c  lqd            r9, 0x60(r3)
00010220  rotqby         r85, r9, r3
00010224  ai             r3, r3, 0x10
00010228  ceq            r2, r85, r5
0001022c  brnz           r2, unk_10240
00010230  ai             r6, r6, 1
00010234  ceq            r11, r4, r6
00010238  brz            r11, loc_10214
0001023c  il             r6, -1
00010240  il             r3, 0x2C
00010244  lqr            r96, xmmword_19F40
00010248  lr             r109, r86
0001024c  lr             r106, r87
00010250  ai             r7, r102, 0x2C
00010254  lqx            r4, r102, r3
00010258  shli           r91, r6, 4
0001025c  fsmbi          r105, 0xFFF0
00010260  il             r97, 0x2000
00010264  clgt           r86, r109, r106
00010268  il             r95, 1
0001026c  il             r94, 2
00010270  ila            r93, (loc_FFFC+3)
00010274  rotqby         r108, r4, r7
00010278  brz            r86, unk_11608
0001027c  lqd            r87, 0x20(r102)
00010280  rotqby         r80, r87, r102
00010284  clgt           r6, r80, r106
00010288  brnz           r6, unk_1178C
0001028c  il             r16, 0x2C
00010290  ai             r15, r102, 0x2C
00010294  lqx            r8, r102, r16
00010298  rotqby         r14, r8, r15
0001029c  a              r5, r80, r14
000102a0  clgt           r12, r5, r106
000102a4  brnz           r12, unk_10520
000102a8  il             r34, 0x3C
000102ac  hbrr           unk_10324, Et__StreamBuffer__CompressCacheBuffer
000102b0  il             r33, 0xC
000102b4  lqd            r32, 0x30(r102)
000102b8  ai             r29, r102, 0x3C
000102bc  lqx            r28, r102, r34
000102c0  ai             r27, r102, 0xC
000102c4  lqx            r26, r102, r33
000102c8  lqd            r31, 0x10(r102)
000102cc  rotqby         r30, r32, r102
000102d0  rotqby         r86, r28, r29
000102d4  rotqby         r25, r26, r27
000102d8  rotqby         r20, r31, r102
000102dc  andi           r19, r30, 0x40
000102e0  lqd            r23, 0x10(r86)
000102e4  and            r24, r25, r97
000102e8  ceqi           r21, r24, 0
000102ec  rotqby         r22, r23, r86
000102f0  selb           r81, r22, r20, r21
000102f4  brz            r19, unk_103E0
000102f8  il             r65, 0x28
000102fc  lr             r3, r102
00010300  ai             r64, r102, 0x28
00010304  lnop
00010308  a              r61, r80, r14
0001030c  lqx            r63, r102, r65
00010310  rotqby         r62, r63, r64
00010314  sf             r59, r80, r62
00010318  clgt           r60, r61, r62
0001031c  lnop
00010320  selb           r82, r14, r59, r60
00010324  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
00010328  il             r57, 4
0001032c  lqd            r83, 0x20(r102)
00010330  il             r58, 0x1C
00010334  hbrr           unk_1038C, JobDmaLargeCmd
00010338  mpyh           r50, r81, r82
0001033c  lqx            r53, r102, r57
00010340  mpyh           r51, r82, r81
00010344  lqx            r55, r102, r58
00010348  mpyu           r49, r81, r82
0001034c  lqr            r6, 0x1A590
00010350  ai             r54, r102, 4
00010354  lnop
00010358  ai             r56, r102, 0x1C
0001035c  rotqby         r52, r83, r102
00010360  il             r7, 0x20
00010364  rotqby         r43, r53, r54
00010368  rotqby         r3, r55, r56
0001036c  mpyh           r46, r81, r52
00010370  mpyh           r47, r52, r81
00010374  mpyu           r45, r81, r52
00010378  a              r48, r50, r51
0001037c  a              r5, r48, r49
00010380  a              r44, r46, r47
00010384  a              r42, r44, r45
00010388  a              r4, r42, r43
0001038c  brsl           lr, JobDmaLargeCmd
00010390  lqr            r41, 0x1A590
00010394  shl            r40, r95, r41
00010398  brsl           r3, unk_1039C
0001039c  ai             r3, r3, 8
000103a0  bid            r3
000103a4  wrch           ch22, r40
000103a8  wrch           ch23, r94
000103ac  rdch           r2, ch24
000103b0  brsl           r2, unk_103B4
000103b4  ai             r2, r2, 8
000103b8  bie            r2
000103bc  lqr            r38, 0x1A5B0
000103c0  il             r39, 0x2C
000103c4  lnop
000103c8  ai             r36, r102, 0x2C
000103cc  lqx            r35, r102, r39
000103d0  ai             r37, r38, 1
000103d4  stqr           r37, 0x1A5B0
000103d8  nop            r127
000103dc  rotqby         r14, r35, r36
000103e0  il             r15, 0x24
000103e4  lqd            r89, 0x20(r102)
000103e8  ai             r7, r102, 0x24
000103ec  lqd            r12, 0x30(r102)
000103f0  il             r8, 4
000103f4  lqx            r4, r102, r15
000103f8  ai             r3, r102, 4
000103fc  cwd            r90, 0(r102)
00010400  il             r5, 0x100
00010404  lqx            r87, r102, r8
00010408  il             r70, 0x1C
0001040c  mpyh           r85, r81, r14
00010410  mpyh           r9, r14, r81
00010414  shufb          r6, r5, r12, r90
00010418  mpyu           r103, r81, r14
0001041c  rotqby         r11, r4, r7
00010420  ai             r74, r102, 0x1C
00010424  lnop
00010428  il             r7, 0x40
0001042c  rotqby         r72, r87, r3
00010430  stqd           r6, 0x30(r102)
00010434  sf             r2, r11, r106
00010438  heqi           lr, r14, 0
0001043c  hbrr           unk_10484, unk_10460
00010440  clz            r19, r14
00010444  clz            r16, r2
00010448  il             r17, 1
0001044c  fsmbi          r15, 0
00010450  sf             r19, r16, r19
00010454  lr             r107, r2
00010458  shl            r17, r17, r19
0001045c  shl            r16, r14, r19
00010460  or             r3, r15, r17
00010464  rotqmbii       r17, r17, -1
00010468  clgt           r18, r16, r107
0001046c  lnop
00010470  sf             r19, r16, r107
00010474  rotqmbii       r16, r16, -1
00010478  selb           r15, r3, r15, r18
0001047c  lnop
00010480  selb           r107, r19, r107, r18
00010484  brnz           r17, loc_10460
00010488  a              r10, r11, r2
0001048c  hbrr           unk_104CC, JobDmaLargeCmd
00010490  a              r92, r85, r9
00010494  sf             r88, r107, r10
00010498  a              r5, r92, r103
0001049c  lnop
000104a0  mpyh           r77, r81, r88
000104a4  shufb          r79, r88, r89, r90
000104a8  mpyh           r78, r88, r81
000104ac  mpyu           r76, r81, r88
000104b0  stqd           r79, 0x20(r102)
000104b4  lqx            r73, r102, r70
000104b8  lqr            r6, 0x1A580
000104bc  a              r75, r77, r78
000104c0  a              r71, r75, r76
000104c4  rotqby         r3, r73, r74
000104c8  a              r4, r71, r72
000104cc  brsl           lr, JobDmaLargeCmd
000104d0  hbrr           unk_10510, Et__StreamBuffer__DecompressCacheBuffer
000104d4  lqr            r69, 0x1A580
000104d8  shl            r68, r95, r69
000104dc  brsl           r3, unk_104E0
000104e0  ai             r3, r3, 8
000104e4  bid            r3
000104e8  wrch           ch22, r68
000104ec  wrch           ch23, r94
000104f0  rdch           r2, ch24
000104f4  brsl           r2, unk_104F8
000104f8  ai             r2, r2, 8
000104fc  bie            r2
00010500  lqr            r67, 0x1A5A0
00010504  lr             r3, r102
00010508  ai             r66, r67, 1
0001050c  stqr           r66, 0x1A5A0
00010510  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
00010514  lqd            r81, 0x20(r102)
00010518  nop            r127
0001051c  rotqby         r80, r81, r102
00010520  sf             r30, r80, r106
00010524  lqd            r35, 0x30(r102)
00010528  il             r37, 0x1C
0001052c  lqd            r34, 0x10(r102)
00010530  il             r36, 0x54
00010534  cwd            r33, 0(r102)
00010538  ai             r28, r102, 0x1C
0001053c  lqx            r27, r102, r37
00010540  rotmi          r82, r106, -2
00010544  lqx            r86, r102, r36
00010548  ai             r24, r102, 0x54
0001054c  rotqby         r14, r35, r102
00010550  rotqby         r20, r34, r102
00010554  rotqby         r21, r27, r28
00010558  ori            r32, r14, 0x40
0001055c  rotqby         r17, r86, r24
00010560  mpyh           r25, r30, r20
00010564  lnop
00010568  mpyh           r26, r20, r30
0001056c  shufb          r29, r32, r35, r33
00010570  mpyu           r23, r30, r20
00010574  stqd           r29, 0x30(r102)
00010578  lqd            r18, 0x20(r104)
0001057c  a              r22, r25, r26
00010580  a              r19, r22, r23
00010584  lnop
00010588  a              r13, r19, r21
0001058c  rotqby         r80, r18, r104
00010590  a              r86, r13, r17
00010594  clgt           r16, r80, r82
00010598  brnz           r16, unk_11778
0001059c  il             r42, 0x2C
000105a0  ai             r41, r104, 0x2C
000105a4  lqx            r40, r104, r42
000105a8  rotqby         r14, r40, r41
000105ac  a              r39, r80, r14
000105b0  clgt           r38, r39, r82
000105b4  brnz           r38, unk_10828
000105b8  il             r61, 0x3C
000105bc  hbrr           unk_1063C, Et__StreamBuffer__CompressCacheBuffer
000105c0  il             r60, 0xC
000105c4  lqd            r59, 0x30(r104)
000105c8  ai             r83, r104, 0x3C
000105cc  lqx            r56, r104, r61
000105d0  ai             r55, r104, 0xC
000105d4  lqx            r54, r104, r60
000105d8  lqd            r58, 0x10(r104)
000105dc  rotqby         r57, r59, r104
000105e0  rotqby         r51, r56, r83
000105e4  rotqby         r53, r54, r55
000105e8  rotqby         r47, r58, r104
000105ec  andi           r46, r57, 0x40
000105f0  lqd            r50, 0x10(r51)
000105f4  and            r52, r53, r97
000105f8  ceqi           r48, r52, 0
000105fc  rotqby         r49, r50, r51
00010600  selb           r81, r49, r47, r48
00010604  brz            r46, unk_106E8
00010608  il             r3, 0x28
0001060c  ai             r4, r104, 0x28
00010610  a              r87, r80, r14
00010614  lqx            r6, r104, r3
00010618  lr             r3, r104
0001061c  il             r85, 0x1C
00010620  ai             r89, r104, 4
00010624  ai             r92, r104, 0x1C
00010628  rotqby         r2, r6, r4
0001062c  sf             r9, r80, r2
00010630  clgt           r11, r87, r2
00010634  lnop
00010638  selb           r103, r14, r9, r11
0001063c  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
00010640  il             r10, 4
00010644  lqd            r107, 0x20(r104)
00010648  mpyh           r78, r81, r103
0001064c  hbrr           unk_10694, JobDmaLargeCmd
00010650  mpyh           r70, r103, r81
00010654  lqx            r88, r104, r10
00010658  mpyu           r77, r81, r103
0001065c  lqx            r90, r104, r85
00010660  il             r7, 0x20
00010664  lqr            r6, 0x1A590
00010668  rotqby         r79, r107, r104
0001066c  rotqby         r71, r88, r89
00010670  a              r76, r78, r70
00010674  rotqby         r3, r90, r92
00010678  mpyh           r74, r81, r79
0001067c  mpyh           r75, r79, r81
00010680  mpyu           r73, r81, r79
00010684  a              r5, r76, r77
00010688  a              r72, r74, r75
0001068c  a              r69, r72, r73
00010690  a              r4, r69, r71
00010694  brsl           lr, JobDmaLargeCmd
00010698  lqr            r68, 0x1A590
0001069c  shl            r67, r95, r68
000106a0  brsl           r3, unk_106A4
000106a4  ai             r3, r3, 8
000106a8  bid            r3
000106ac  wrch           ch22, r67
000106b0  wrch           ch23, r94
000106b4  rdch           r2, ch24
000106b8  brsl           r2, unk_106BC
000106bc  ai             r2, r2, 8
000106c0  bie            r2
000106c4  lqr            r65, 0x1A5B0
000106c8  il             r66, 0x2C
000106cc  lnop
000106d0  ai             r63, r104, 0x2C
000106d4  lqx            r62, r104, r66
000106d8  ai             r64, r65, 1
000106dc  stqr           r64, 0x1A5B0
000106e0  nop            r127
000106e4  rotqby         r14, r62, r63
000106e8  il             r43, 0x24
000106ec  lqd            r26, 0x20(r104)
000106f0  ai             r39, r104, 0x24
000106f4  lqd            r40, 0x30(r104)
000106f8  il             r41, 0x100
000106fc  lqx            r38, r104, r43
00010700  il             r42, 4
00010704  cwd            r27, 0(r104)
00010708  il             r23, 0x1C
0001070c  lqx            r35, r104, r42
00010710  mpyh           r32, r81, r14
00010714  lnop
00010718  mpyh           r33, r14, r81
0001071c  shufb          r37, r41, r40, r27
00010720  mpyu           r29, r81, r14
00010724  rotqby         r20, r38, r39
00010728  ai             r36, r104, 4
0001072c  ai             r13, r104, 0x1C
00010730  il             r7, 0x40
00010734  stqd           r37, 0x30(r104)
00010738  sf             r34, r20, r82
0001073c  rotqby         r21, r35, r36
00010740  heqi           lr, r14, 0
00010744  hbrr           unk_1078C, unk_10768
00010748  clz            r19, r14
0001074c  clz            r16, r34
00010750  il             r17, 1
00010754  fsmbi          r15, 0
00010758  sf             r19, r16, r19
0001075c  lr             r30, r34
00010760  shl            r17, r17, r19
00010764  shl            r16, r14, r19
00010768  or             r3, r15, r17
0001076c  rotqmbii       r17, r17, -1
00010770  clgt           r18, r16, r30
00010774  lnop
00010778  sf             r19, r16, r30
0001077c  rotqmbii       r16, r16, -1
00010780  selb           r15, r3, r15, r18
00010784  lnop
00010788  selb           r30, r19, r30, r18
0001078c  brnz           r17, loc_10768
00010790  a              r31, r20, r34
00010794  hbrr           unk_107D4, JobDmaLargeCmd
00010798  a              r28, r32, r33
0001079c  sf             r25, r30, r31
000107a0  a              r5, r28, r29
000107a4  lnop
000107a8  mpyh           r19, r81, r25
000107ac  shufb          r24, r25, r26, r27
000107b0  mpyh           r22, r25, r81
000107b4  mpyu           r18, r81, r25
000107b8  stqd           r24, 0x20(r104)
000107bc  lqx            r16, r104, r23
000107c0  lqr            r6, 0x1A580
000107c4  a              r17, r19, r22
000107c8  a              r15, r17, r18
000107cc  rotqby         r3, r16, r13
000107d0  a              r4, r15, r21
000107d4  brsl           lr, JobDmaLargeCmd
000107d8  hbrr           unk_10818, Et__StreamBuffer__DecompressCacheBuffer
000107dc  lqr            r8, 0x1A580
000107e0  shl            r5, r95, r8
000107e4  brsl           r3, unk_107E8
000107e8  ai             r3, r3, 8
000107ec  bid            r3
000107f0  wrch           ch22, r5
000107f4  wrch           ch23, r94
000107f8  rdch           r2, ch24
000107fc  brsl           r2, unk_10800
00010800  ai             r2, r2, 8
00010804  bie            r2
00010808  lqr            r12, 0x1A5A0
0001080c  lr             r3, r104
00010810  ai             r7, r12, 1
00010814  stqr           r7, 0x1A5A0
00010818  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
0001081c  lqd            r81, 0x20(r104)
00010820  nop            r127
00010824  rotqby         r80, r81, r104
00010828  sf             r57, r80, r82
0001082c  lqd            r63, 0x10(r104)
00010830  il             r65, 0x1C
00010834  lqd            r62, 0x30(r104)
00010838  il             r64, 0x54
0001083c  cwd            r56, 0(r104)
00010840  clgt           r14, r109, r108
00010844  lqx            r60, r104, r65
00010848  ai             r61, r104, 0x1C
0001084c  lqx            r58, r104, r64
00010850  selb           r107, r109, r108, r14
00010854  lnop
00010858  ai             r59, r104, 0x54
0001085c  rotqby         r47, r63, r104
00010860  a              r53, r107, r107
00010864  rotqby         r83, r62, r104
00010868  a              r106, r106, r107
0001086c  lnop
00010870  a              r103, r86, r53
00010874  rotqby         r46, r60, r61
00010878  mpyh           r51, r57, r47
0001087c  rotqby         r82, r58, r59
00010880  mpyh           r52, r47, r57
00010884  mpyu           r49, r57, r47
00010888  ori            r55, r83, 0x80
0001088c  clgt           r70, r103, r86
00010890  shufb          r50, r55, r62, r56
00010894  a              r48, r51, r52
00010898  stqd           r50, 0x30(r104)
0001089c  a              r45, r48, r49
000108a0  a              r44, r45, r46
000108a4  lnop
000108a8  a              r88, r44, r82
000108ac  brz            r70, unk_115FC
000108b0  ai             r71, r88, 0xE
000108b4  lqd            r69, 0(r88)
000108b8  lqd            r67, 0x20(r84)
000108bc  rotqby         r68, r69, r71
000108c0  rotqby         r80, r67, r84
000108c4  and            r82, r93, r68
000108c8  clgt           r66, r80, r82
000108cc  brnz           r66, unk_116A4
000108d0  il             r76, 0x2C
000108d4  ai             r75, r84, 0x2C
000108d8  lqx            r74, r84, r76
000108dc  rotqby         r14, r74, r75
000108e0  a              r73, r80, r14
000108e4  clgt           r72, r73, r82
000108e8  nop            r127
000108ec  brnz           r72, unk_10B78
000108f0  il             r5, 0x3C
000108f4  hbrr           unk_1096C, Et__StreamBuffer__CompressCacheBuffer
000108f8  il             r12, 0xC
000108fc  lqd            r7, 0x30(r84)
00010900  ai             r2, r84, 0x3C
00010904  lqx            r6, r84, r5
00010908  ai             r3, r84, 0xC
0001090c  lqx            r87, r84, r12
00010910  lqd            r81, 0x10(r84)
00010914  rotqby         r4, r7, r84
00010918  rotqby         r85, r6, r2
0001091c  rotqby         r11, r87, r3
00010920  rotqby         r89, r81, r84
00010924  andi           r79, r4, 0x40
00010928  lqd            r10, 0x10(r85)
0001092c  and            r9, r11, r97
00010930  ceqi           r90, r9, 0
00010934  rotqby         r92, r10, r85
00010938  selb           r81, r92, r89, r90
0001093c  brz            r79, unk_10A28
00010940  il             r44, 0x28
00010944  lr             r3, r84
00010948  ai             r43, r84, 0x28
0001094c  lnop
00010950  a              r40, r80, r14
00010954  lqx            r42, r84, r44
00010958  rotqby         r41, r42, r43
0001095c  sf             r38, r80, r41
00010960  clgt           r39, r40, r41
00010964  lnop
00010968  selb           r83, r14, r38, r39
0001096c  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
00010970  il             r36, 4
00010974  lqd            r35, 0x20(r84)
00010978  il             r37, 0x1C
0001097c  hbrr           unk_109D4, JobDmaLargeCmd
00010980  mpyh           r29, r81, r83
00010984  lqx            r32, r84, r36
00010988  mpyh           r30, r83, r81
0001098c  lqx            r20, r84, r37
00010990  mpyu           r28, r81, r83
00010994  lqr            r6, 0x1A590
00010998  ai             r33, r84, 4
0001099c  lnop
000109a0  ai             r34, r84, 0x1C
000109a4  rotqby         r31, r35, r84
000109a8  il             r7, 0x20
000109ac  rotqby         r22, r32, r33
000109b0  rotqby         r3, r20, r34
000109b4  mpyh           r25, r81, r31
000109b8  mpyh           r26, r31, r81
000109bc  mpyu           r24, r81, r31
000109c0  a              r27, r29, r30
000109c4  a              r5, r27, r28
000109c8  a              r23, r25, r26
000109cc  a              r19, r23, r24
000109d0  a              r4, r19, r22
000109d4  brsl           lr, JobDmaLargeCmd
000109d8  lqr            r18, 0x1A590
000109dc  shl            r17, r95, r18
000109e0  brsl           r3, unk_109E4
000109e4  ai             r3, r3, 8
000109e8  bid            r3
000109ec  wrch           ch22, r17
000109f0  wrch           ch23, r94
000109f4  rdch           r2, ch24
000109f8  brsl           r2, unk_109FC
000109fc  ai             r2, r2, 8
00010a00  bie            r2
00010a04  lqr            r16, 0x1A5B0
00010a08  il             r13, 0x2C
00010a0c  lnop
00010a10  ai             r15, r84, 0x2C
00010a14  lqx            r8, r84, r13
00010a18  ai             r21, r16, 1
00010a1c  stqr           r21, 0x1A5B0
00010a20  nop            r127
00010a24  rotqby         r14, r8, r15
00010a28  il             r10, 0x24
00010a2c  lqd            r64, 0x20(r84)
00010a30  ai             r70, r84, 0x24
00010a34  lqd            r79, 0x30(r84)
00010a38  il             r90, 0x100
00010a3c  lqx            r78, r84, r10
00010a40  il             r92, 4
00010a44  cwd            r65, 0(r84)
00010a48  il             r61, 0x1C
00010a4c  lqx            r75, r84, r92
00010a50  mpyh           r71, r81, r14
00010a54  lnop
00010a58  mpyh           r72, r14, r81
00010a5c  shufb          r77, r90, r79, r65
00010a60  mpyu           r67, r81, r14
00010a64  rotqby         r73, r78, r70
00010a68  ai             r76, r84, 4
00010a6c  ai             r57, r84, 0x1C
00010a70  il             r7, 0x40
00010a74  stqd           r77, 0x30(r84)
00010a78  sf             r74, r73, r82
00010a7c  rotqby         r55, r75, r76
00010a80  heqi           lr, r14, 0
00010a84  hbrr           unk_10ACC, unk_10AA8
00010a88  clz            r18, r14
00010a8c  clz            r15, r74
00010a90  il             r16, 1
00010a94  fsmbi          r6, 0
00010a98  sf             r18, r15, r18
00010a9c  lr             r68, r74
00010aa0  shl            r16, r16, r18
00010aa4  shl            r15, r14, r18
00010aa8  or             r19, r6, r16
00010aac  rotqmbii       r16, r16, -1
00010ab0  clgt           r17, r15, r68
00010ab4  lnop
00010ab8  sf             r18, r15, r68
00010abc  rotqmbii       r15, r15, -1
00010ac0  selb           r6, r19, r6, r17
00010ac4  lnop
00010ac8  selb           r68, r18, r68, r17
00010acc  brnz           r16, loc_10AA8
00010ad0  a              r69, r73, r74
00010ad4  hbrr           unk_10B14, JobDmaLargeCmd
00010ad8  a              r66, r71, r72
00010adc  sf             r63, r68, r69
00010ae0  a              r5, r66, r67
00010ae4  lnop
00010ae8  mpyh           r47, r81, r63
00010aec  shufb          r62, r63, r64, r65
00010af0  mpyh           r60, r63, r81
00010af4  mpyu           r59, r81, r63
00010af8  stqd           r62, 0x20(r84)
00010afc  lqx            r56, r84, r61
00010b00  lqr            r6, 0x1A580
00010b04  a              r58, r47, r60
00010b08  a              r54, r58, r59
00010b0c  rotqby         r3, r56, r57
00010b10  a              r4, r54, r55
00010b14  brsl           lr, JobDmaLargeCmd
00010b18  hbrr           unk_10B5C, Et__StreamBuffer__DecompressCacheBuffer
00010b1c  lqr            r53, 0x1A580
00010b20  shl            r52, r95, r53
00010b24  brsl           r3, unk_10B28
00010b28  ai             r3, r3, 8
00010b2c  bid            r3
00010b30  wrch           ch22, r52
00010b34  wrch           ch23, r94
00010b38  rdch           r2, ch24
00010b3c  brsl           r2, unk_10B40
00010b40  ai             r2, r2, 8
00010b44  bie            r2
00010b48  lqr            r51, 0x1A5A0
00010b4c  lr             r3, r84
00010b50  ai             r50, r51, 1
00010b54  stqr           r50, 0x1A5A0
00010b58  nop            r127
00010b5c  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
00010b60  il             r49, 0x2C
00010b64  lqd            r48, 0x20(r84)
00010b68  ai             r46, r84, 0x2C
00010b6c  lqx            r45, r84, r49
00010b70  rotqby         r80, r48, r84
00010b74  rotqby         r14, r45, r46
00010b78  il             r89, 0x1C
00010b7c  lqd            r29, 0x30(r84)
00010b80  il             r25, 2
00010b84  cwd            r85, 0(r84)
00010b88  a              r23, r91, r84
00010b8c  lqd            r27, 0x10(r84)
00010b90  il             r24, 0x54
00010b94  lqx            r18, r84, r89
00010b98  sf             r87, r80, r82
00010b9c  ai             r17, r88, 0x10
00010ba0  ai             r8, r23, 0x54
00010ba4  rotqby         r13, r29, r84
00010ba8  a              r6, r80, r14
00010bac  rotqby         r12, r27, r84
00010bb0  ori            r13, r13, 0x80
00010bb4  lnop
00010bb8  mpyh           r19, r12, r87
00010bbc  shufb          r26, r13, r29, r85
00010bc0  mpyh           r22, r87, r12
00010bc4  mpyu           r7, r12, r87
00010bc8  ai             r87, r84, 0x1C
00010bcc  stqd           r26, 0x30(r84)
00010bd0  lqx            r16, r88, r25
00010bd4  lqx            r21, r23, r24
00010bd8  rotqby         r15, r18, r87
00010bdc  a              r81, r19, r22
00010be0  a              r4, r81, r7
00010be4  rotqby         r82, r16, r17
00010be8  rotqby         r5, r21, r8
00010bec  and            r82, r93, r82
00010bf0  a              r2, r15, r5
00010bf4  clgt           r3, r6, r82
00010bf8  clgt           r11, r80, r82
00010bfc  lqx            r90, r2, r4
00010c00  andc           r9, r3, r11
00010c04  brnz           r9, unk_10E90
00010c08  il             r40, 0x3C
00010c0c  hbrr           unk_10C7C, Et__StreamBuffer__CompressCacheBuffer
00010c10  il             r39, 0xC
00010c14  lnop
00010c18  ai             r38, r84, 0x3C
00010c1c  lqx            r37, r84, r40
00010c20  ai             r36, r84, 0xC
00010c24  lqx            r35, r84, r39
00010c28  andi           r30, r13, 0x40
00010c2c  rotqby         r20, r37, r38
00010c30  rotqby         r83, r35, r36
00010c34  lqd            r33, 0x10(r20)
00010c38  and            r34, r83, r97
00010c3c  ceqi           r31, r34, 0
00010c40  nop            r127
00010c44  rotqby         r32, r33, r20
00010c48  selb           r81, r32, r12, r31
00010c4c  brz            r30, unk_10D38
00010c50  il             r71, 0x28
00010c54  lr             r3, r84
00010c58  ai             r69, r84, 0x28
00010c5c  lnop
00010c60  a              r66, r80, r14
00010c64  lqx            r68, r84, r71
00010c68  rotqby         r67, r68, r69
00010c6c  sf             r64, r80, r67
00010c70  clgt           r65, r66, r67
00010c74  lnop
00010c78  selb           r92, r14, r64, r65
00010c7c  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
00010c80  il             r63, 4
00010c84  lqd            r62, 0x20(r84)
00010c88  mpyh           r57, r81, r92
00010c8c  hbrr           unk_10CDC, JobDmaLargeCmd
00010c90  mpyh           r58, r92, r81
00010c94  lqx            r47, r84, r63
00010c98  mpyu           r56, r81, r92
00010c9c  lqx            r61, r84, r89
00010ca0  ai             r60, r84, 4
00010ca4  lqr            r6, 0x1A590
00010ca8  il             r7, 0x20
00010cac  rotqby         r59, r62, r84
00010cb0  nop            r127
00010cb4  rotqby         r50, r47, r60
00010cb8  a              r55, r57, r58
00010cbc  rotqby         r3, r61, r87
00010cc0  mpyh           r53, r81, r59
00010cc4  mpyh           r54, r59, r81
00010cc8  mpyu           r52, r81, r59
00010ccc  a              r5, r55, r56
00010cd0  a              r51, r53, r54
00010cd4  a              r49, r51, r52
00010cd8  a              r4, r49, r50
00010cdc  brsl           lr, JobDmaLargeCmd
00010ce0  lqr            r48, 0x1A590
00010ce4  shl            r80, r95, r48
00010ce8  brsl           r3, unk_10CEC
00010cec  ai             r3, r3, 8
00010cf0  bid            r3
00010cf4  wrch           ch22, r80
00010cf8  wrch           ch23, r94
00010cfc  rdch           r2, ch24
00010d00  brsl           r2, unk_10D04
00010d04  ai             r2, r2, 8
00010d08  bie            r2
00010d0c  lqr            r45, 0x1A5B0
00010d10  il             r46, 0x2C
00010d14  lnop
00010d18  ai             r43, r84, 0x2C
00010d1c  lqx            r42, r84, r46
00010d20  lqx            r41, r84, r89
00010d24  ai             r44, r45, 1
00010d28  stqr           r44, 0x1A5B0
00010d2c  rotqby         r14, r42, r43
00010d30  nop            r127
00010d34  rotqby         r15, r41, r87
00010d38  il             r32, 0x24
00010d3c  lqd            r29, 0x30(r84)
00010d40  ai             r28, r84, 0x24
00010d44  lqd            r18, 0x20(r84)
00010d48  mpyh           r17, r81, r14
00010d4c  lqx            r27, r84, r32
00010d50  mpyh           r25, r14, r81
00010d54  il             r30, 0x100
00010d58  il             r31, 4
00010d5c  lnop
00010d60  mpyu           r22, r81, r14
00010d64  shufb          r3, r30, r29, r85
00010d68  ai             r26, r84, 4
00010d6c  lqx            r7, r84, r31
00010d70  nop            r127
00010d74  rotqby         r23, r27, r28
00010d78  a              r5, r17, r25
00010d7c  stqd           r3, 0x30(r84)
00010d80  lr             r3, r15
00010d84  sf             r24, r23, r82
00010d88  a              r5, r5, r22
00010d8c  rotqby         r9, r7, r26
00010d90  heqi           lr, r14, 0
00010d94  hbrr           unk_10DDC, unk_10DB8
00010d98  clz            r16, r14
00010d9c  clz            r8, r24
00010da0  il             r13, 1
00010da4  fsmbi          r12, 0
00010da8  sf             r16, r8, r16
00010dac  lr             r19, r24
00010db0  shl            r13, r13, r16
00010db4  shl            r8, r14, r16
00010db8  or             r17, r12, r13
00010dbc  rotqmbii       r13, r13, -1
00010dc0  clgt           r15, r8, r19
00010dc4  lnop
00010dc8  sf             r16, r8, r19
00010dcc  rotqmbii       r8, r8, -1
00010dd0  selb           r12, r17, r12, r15
00010dd4  lnop
00010dd8  selb           r19, r16, r19, r15
00010ddc  brnz           r13, loc_10DB8
00010de0  il             r7, 0x40
00010de4  hbrr           unk_10E14, JobDmaLargeCmd
00010de8  a              r16, r23, r24
00010dec  sf             r8, r19, r16
00010df0  mpyh           r4, r81, r8
00010df4  shufb          r6, r8, r18, r85
00010df8  mpyh           r2, r8, r81
00010dfc  mpyu           r21, r81, r8
00010e00  stqd           r6, 0x20(r84)
00010e04  lqr            r6, 0x1A580
00010e08  a              r11, r4, r2
00010e0c  a              r10, r11, r21
00010e10  a              r4, r10, r9
00010e14  brsl           lr, JobDmaLargeCmd
00010e18  hbrr           unk_10E5C, Et__StreamBuffer__DecompressCacheBuffer
00010e1c  lqr            r79, 0x1A580
00010e20  shl            r70, r95, r79
00010e24  brsl           r3, unk_10E28
00010e28  ai             r3, r3, 8
00010e2c  bid            r3
00010e30  wrch           ch22, r70
00010e34  wrch           ch23, r94
00010e38  rdch           r2, ch24
00010e3c  brsl           r2, unk_10E40
00010e40  ai             r2, r2, 8
00010e44  bie            r2
00010e48  lqr            r78, 0x1A5A0
00010e4c  lr             r3, r84
00010e50  ai             r77, r78, 1
00010e54  stqr           r77, 0x1A5A0
00010e58  nop            r127
00010e5c  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
00010e60  il             r76, 0x2C
00010e64  lqx            r75, r84, r89
00010e68  ai             r89, r84, 0x2C
00010e6c  lqd            r74, 0x10(r84)
00010e70  lqd            r73, 0x20(r84)
00010e74  lqd            r72, 0x30(r84)
00010e78  lqx            r85, r84, r76
00010e7c  rotqby         r15, r75, r87
00010e80  rotqby         r12, r74, r84
00010e84  rotqby         r80, r73, r84
00010e88  rotqby         r13, r72, r84
00010e8c  rotqby         r14, r85, r89
00010e90  ori            r13, r13, 0x80
00010e94  lqd            r50, 0x30(r84)
00010e98  il             r89, 4
00010e9c  cwd            r87, 0(r84)
00010ea0  a              r45, r91, r84
00010ea4  il             r46, 0x54
00010ea8  sf             r49, r80, r82
00010eac  ai             r41, r88, 0x12
00010eb0  mpyh           r43, r12, r49
00010eb4  shufb          r48, r13, r50, r87
00010eb8  mpyh           r44, r49, r12
00010ebc  mpyu           r42, r12, r49
00010ec0  ai             r38, r45, 0x54
00010ec4  lnop
00010ec8  a              r35, r80, r14
00010ecc  stqd           r48, 0x30(r84)
00010ed0  lqx            r40, r88, r89
00010ed4  lqx            r37, r45, r46
00010ed8  a              r83, r43, r44
00010edc  a              r20, r83, r42
00010ee0  rotqby         r39, r40, r41
00010ee4  rotqby         r36, r37, r38
00010ee8  and            r85, r93, r39
00010eec  a              r34, r15, r36
00010ef0  clgt           r33, r35, r85
00010ef4  clgt           r82, r80, r85
00010ef8  lqx            r92, r34, r20
00010efc  andc           r81, r33, r82
00010f00  nop            r127
00010f04  brnz           r81, unk_11190
00010f08  il             r62, 0x3C
00010f0c  hbrr           unk_10F84, Et__StreamBuffer__CompressCacheBuffer
00010f10  il             r61, 0xC
00010f14  lnop
00010f18  ai             r60, r84, 0x3C
00010f1c  lqx            r47, r84, r62
00010f20  ai             r59, r84, 0xC
00010f24  lqx            r58, r84, r61
00010f28  andi           r51, r13, 0x40
00010f2c  rotqby         r55, r47, r60
00010f30  rotqby         r57, r58, r59
00010f34  lqd            r54, 0x10(r55)
00010f38  and            r56, r57, r97
00010f3c  ceqi           r52, r56, 0
00010f40  nop            r127
00010f44  rotqby         r53, r54, r55
00010f48  selb           r83, r53, r12, r52
00010f4c  brz            r51, unk_11038
00010f50  il             r19, 0x28
00010f54  lr             r3, r84
00010f58  ai             r6, r84, 0x28
00010f5c  lnop
00010f60  a              r8, r80, r14
00010f64  lqx            r18, r84, r19
00010f68  il             r81, 0x1C
00010f6c  ai             r82, r84, 0x1C
00010f70  rotqby         r4, r18, r6
00010f74  sf             r21, r80, r4
00010f78  clgt           r2, r8, r4
00010f7c  lnop
00010f80  selb           r80, r14, r21, r2
00010f84  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
00010f88  ai             r10, r84, 4
00010f8c  lqd            r11, 0x20(r84)
00010f90  mpyh           r77, r83, r80
00010f94  hbrr           unk_10FDC, JobDmaLargeCmd
00010f98  mpyh           r78, r80, r83
00010f9c  lqx            r79, r84, r89
00010fa0  mpyu           r76, r83, r80
00010fa4  lqx            r9, r84, r81
00010fa8  il             r7, 0x20
00010fac  lqr            r6, 0x1A590
00010fb0  rotqby         r70, r11, r84
00010fb4  rotqby         r72, r79, r10
00010fb8  a              r75, r77, r78
00010fbc  rotqby         r3, r9, r82
00010fc0  mpyh           r12, r83, r70
00010fc4  mpyh           r74, r70, r83
00010fc8  mpyu           r73, r83, r70
00010fcc  a              r5, r75, r76
00010fd0  a              r80, r12, r74
00010fd4  a              r13, r80, r73
00010fd8  a              r4, r13, r72
00010fdc  brsl           lr, JobDmaLargeCmd
00010fe0  lqr            r71, 0x1A590
00010fe4  shl            r69, r95, r71
00010fe8  brsl           r3, unk_10FEC
00010fec  ai             r3, r3, 8
00010ff0  bid            r3
00010ff4  wrch           ch22, r69
00010ff8  wrch           ch23, r94
00010ffc  rdch           r2, ch24
00011000  brsl           r2, unk_11004
00011004  ai             r2, r2, 8
00011008  bie            r2
0001100c  lqr            r67, 0x1A5B0
00011010  il             r68, 0x2C
00011014  lnop
00011018  ai             r64, r84, 0x2C
0001101c  lqx            r63, r84, r68
00011020  lqx            r65, r84, r81
00011024  ai             r66, r67, 1
00011028  stqr           r66, 0x1A5B0
0001102c  rotqby         r14, r63, r64
00011030  nop            r127
00011034  rotqby         r15, r65, r82
00011038  il             r52, 0x24
0001103c  lqd            r35, 0x20(r84)
00011040  ai             r49, r84, 0x24
00011044  lqd            r50, 0x30(r84)
00011048  il             r51, 0x100
0001104c  lqx            r48, r84, r52
00011050  mpyh           r42, r83, r14
00011054  lqx            r44, r84, r89
00011058  mpyh           r43, r14, r83
0001105c  lr             r3, r15
00011060  mpyu           r41, r83, r14
00011064  ai             r45, r84, 4
00011068  il             r7, 0x40
0001106c  shufb          r46, r51, r50, r87
00011070  rotqby         r38, r48, r49
00011074  rotqby         r29, r44, r45
00011078  a              r40, r42, r43
0001107c  stqd           r46, 0x30(r84)
00011080  sf             r39, r38, r85
00011084  a              r5, r40, r41
00011088  heqi           lr, r14, 0
0001108c  hbrr           unk_110D4, unk_110B0
00011090  clz            r12, r14
00011094  clz            r18, r39
00011098  il             r19, 1
0001109c  fsmbi          r8, 0
000110a0  sf             r12, r18, r12
000110a4  lr             r36, r39
000110a8  shl            r19, r19, r12
000110ac  shl            r18, r14, r12
000110b0  or             r13, r8, r19
000110b4  rotqmbii       r19, r19, -1
000110b8  clgt           r11, r18, r36
000110bc  lnop
000110c0  sf             r12, r18, r36
000110c4  rotqmbii       r18, r18, -1
000110c8  selb           r8, r13, r8, r11
000110cc  lnop
000110d0  selb           r36, r12, r36, r11
000110d4  brnz           r19, loc_110B0
000110d8  a              r37, r38, r39
000110dc  hbrr           unk_1110C, JobDmaLargeCmd
000110e0  sf             r34, r36, r37
000110e4  lnop
000110e8  mpyh           r32, r83, r34
000110ec  shufb          r20, r34, r35, r87
000110f0  mpyh           r33, r34, r83
000110f4  mpyu           r31, r83, r34
000110f8  stqd           r20, 0x20(r84)
000110fc  lqr            r6, 0x1A580
00011100  a              r30, r32, r33
00011104  a              r28, r30, r31
00011108  a              r4, r28, r29
0001110c  brsl           lr, JobDmaLargeCmd
00011110  hbrr           unk_11154, Et__StreamBuffer__DecompressCacheBuffer
00011114  lqr            r3, 0x1A580
00011118  shl            r27, r95, r3
0001111c  brsl           r3, unk_11120
00011120  ai             r3, r3, 8
00011124  bid            r3
00011128  wrch           ch22, r27
0001112c  wrch           ch23, r94
00011130  rdch           r2, ch24
00011134  brsl           r2, unk_11138
00011138  ai             r2, r2, 8
0001113c  bie            r2
00011140  lqr            r26, 0x1A5A0
00011144  lr             r3, r84
00011148  ai             r89, r84, 0x1C
0001114c  ai             r7, r26, 1
00011150  stqr           r7, 0x1A5A0
00011154  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
00011158  il             r25, 0x2C
0001115c  lqd            r24, 0x10(r84)
00011160  il             r17, 0x1C
00011164  lqd            r5, 0x20(r84)
00011168  ai             r22, r84, 0x2C
0001116c  lqd            r23, 0x30(r84)
00011170  lqx            r16, r84, r25
00011174  lqx            r87, r84, r17
00011178  rotqby         r12, r24, r84
0001117c  rotqby         r80, r5, r84
00011180  rotqby         r13, r23, r84
00011184  rotqby         r14, r16, r22
00011188  nop            r127
0001118c  rotqby         r15, r87, r89
00011190  ori            r13, r13, 0x80
00011194  lqd            r69, 0x30(r84)
00011198  il             r67, 6
0001119c  cwd            r87, 0(r84)
000111a0  a              r82, r91, r84
000111a4  il             r66, 0x54
000111a8  sf             r81, r80, r85
000111ac  ai             r62, r88, 0x14
000111b0  mpyh           r64, r12, r81
000111b4  shufb          r68, r13, r69, r87
000111b8  mpyh           r65, r81, r12
000111bc  mpyu           r63, r12, r81
000111c0  ai             r60, r82, 0x54
000111c4  lnop
000111c8  a              r58, r80, r14
000111cc  stqd           r68, 0x30(r84)
000111d0  lqx            r61, r88, r67
000111d4  lqx            r47, r82, r66
000111d8  a              r83, r64, r65
000111dc  a              r56, r83, r63
000111e0  rotqby         r85, r61, r62
000111e4  rotqby         r59, r47, r60
000111e8  and            r85, r93, r85
000111ec  a              r57, r15, r59
000111f0  clgt           r55, r58, r85
000111f4  clgt           r54, r80, r85
000111f8  lqx            r89, r57, r56
000111fc  andc           r53, r55, r54
00011200  nop            r127
00011204  brnz           r53, unk_11490
00011208  il             r11, 0x3C
0001120c  hbrr           unk_11284, Et__StreamBuffer__CompressCacheBuffer
00011210  il             r9, 0xC
00011214  lnop
00011218  ai             r10, r84, 0x3C
0001121c  lqx            r79, r84, r11
00011220  ai             r70, r84, 0xC
00011224  lqx            r78, r84, r9
00011228  andi           r71, r13, 0x40
0001122c  rotqby         r75, r79, r10
00011230  rotqby         r77, r78, r70
00011234  lqd            r74, 0x10(r75)
00011238  and            r76, r77, r97
0001123c  ceqi           r72, r76, 0
00011240  nop            r127
00011244  rotqby         r73, r74, r75
00011248  selb           r83, r73, r12, r72
0001124c  brz            r71, unk_11340
00011250  il             r36, 0x28
00011254  lr             r3, r84
00011258  ai             r35, r84, 0x28
0001125c  lnop
00011260  a              r33, r80, r14
00011264  lqx            r34, r84, r36
00011268  il             r81, 0x1C
0001126c  ai             r82, r84, 0x1C
00011270  rotqby         r20, r34, r35
00011274  sf             r31, r80, r20
00011278  clgt           r32, r33, r20
0001127c  lnop
00011280  selb           r80, r14, r31, r32
00011284  brsl           lr, Et__StreamBuffer__CompressCacheBuffer
00011288  il             r30, 4
0001128c  lqd            r3, 0x20(r84)
00011290  mpyh           r25, r83, r80
00011294  hbrr           unk_112E4, JobDmaLargeCmd
00011298  mpyh           r26, r80, r83
0001129c  lqx            r28, r84, r30
000112a0  mpyu           r80, r83, r80
000112a4  lqx            r7, r84, r81
000112a8  ai             r29, r84, 4
000112ac  lqr            r6, 0x1A590
000112b0  rotqby         r27, r3, r84
000112b4  rotqby         r13, r28, r29
000112b8  a              r5, r25, r26
000112bc  rotqby         r3, r7, r82
000112c0  mpyh           r24, r83, r27
000112c4  mpyh           r17, r27, r83
000112c8  mpyu           r12, r83, r27
000112cc  il             r7, 0x20
000112d0  a              r5, r5, r80
000112d4  a              r23, r24, r17
000112d8  a              r22, r23, r12
000112dc  lnop
000112e0  a              r4, r22, r13
000112e4  brsl           lr, JobDmaLargeCmd
000112e8  lqr            r16, 0x1A590
000112ec  shl            r19, r95, r16
000112f0  brsl           r3, unk_112F4
000112f4  ai             r3, r3, 8
000112f8  bid            r3
000112fc  wrch           ch22, r19
00011300  wrch           ch23, r94
00011304  rdch           r2, ch24
00011308  brsl           r2, unk_1130C
0001130c  ai             r2, r2, 8
00011310  bie            r2
00011314  lqr            r18, 0x1A5B0
00011318  il             r6, 0x2C
0001131c  lnop
00011320  ai             r8, r84, 0x2C
00011324  lqx            r21, r84, r6
00011328  lqx            r4, r84, r81
0001132c  ai             r2, r18, 1
00011330  stqr           r2, 0x1A5B0
00011334  rotqby         r14, r21, r8
00011338  nop            r127
0001133c  rotqby         r15, r4, r82
00011340  il             r72, 0x24
00011344  lr             r3, r15
00011348  ai             r67, r84, 0x24
0001134c  lqd            r55, 0x20(r84)
00011350  il             r71, 4
00011354  lqx            r66, r84, r72
00011358  il             r69, 0x100
0001135c  lqd            r68, 0x30(r84)
00011360  mpyh           r61, r83, r14
00011364  lqx            r63, r84, r71
00011368  mpyh           r62, r14, r83
0001136c  mpyu           r59, r83, r14
00011370  ai             r64, r84, 4
00011374  lnop
00011378  il             r7, 0x40
0001137c  rotqby         r47, r66, r67
00011380  shufb          r65, r69, r68, r87
00011384  rotqby         r48, r63, r64
00011388  sf             r60, r47, r85
0001138c  lnop
00011390  a              r58, r61, r62
00011394  stqd           r65, 0x30(r84)
00011398  heqi           lr, r14, 0
0001139c  hbrr           unk_113E4, unk_113C0
000113a0  clz            r18, r14
000113a4  clz            r15, r60
000113a8  il             r16, 1
000113ac  fsmbi          r12, 0
000113b0  sf             r18, r15, r18
000113b4  lr             r56, r60
000113b8  shl            r16, r16, r18
000113bc  shl            r15, r14, r18
000113c0  or             r19, r12, r16
000113c4  rotqmbii       r16, r16, -1
000113c8  clgt           r17, r15, r56
000113cc  lnop
000113d0  sf             r18, r15, r56
000113d4  rotqmbii       r15, r15, -1
000113d8  selb           r12, r19, r12, r17
000113dc  lnop
000113e0  selb           r56, r18, r56, r17
000113e4  brnz           r16, loc_113C0
000113e8  a              r57, r47, r60
000113ec  hbrr           unk_1141C, JobDmaLargeCmd
000113f0  a              r5, r58, r59
000113f4  sf             r54, r56, r57
000113f8  mpyh           r51, r83, r54
000113fc  shufb          r53, r54, r55, r87
00011400  mpyh           r52, r54, r83
00011404  mpyu           r50, r83, r54
00011408  stqd           r53, 0x20(r84)
0001140c  lqr            r6, 0x1A580
00011410  a              r49, r51, r52
00011414  a              r46, r49, r50
00011418  a              r4, r46, r48
0001141c  brsl           lr, JobDmaLargeCmd
00011420  hbrr           unk_11464, Et__StreamBuffer__DecompressCacheBuffer
00011424  lqr            r45, 0x1A580
00011428  shl            r44, r95, r45
0001142c  brsl           r3, unk_11430
00011430  ai             r3, r3, 8
00011434  bid            r3
00011438  wrch           ch22, r44
0001143c  wrch           ch23, r94
00011440  rdch           r2, ch24
00011444  brsl           r2, unk_11448
00011448  ai             r2, r2, 8
0001144c  bie            r2
00011450  lqr            r43, 0x1A5A0
00011454  lr             r3, r84
00011458  ai             r42, r43, 1
0001145c  stqr           r42, 0x1A5A0
00011460  nop            r127
00011464  brsl           lr, Et__StreamBuffer__DecompressCacheBuffer
00011468  il             r41, 0x1C
0001146c  lqd            r40, 0x10(r84)
00011470  ai             r37, r84, 0x1C
00011474  lqd            r39, 0x20(r84)
00011478  lqd            r38, 0x30(r84)
0001147c  lqx            r87, r84, r41
00011480  rotqby         r12, r40, r84
00011484  rotqby         r80, r39, r84
00011488  rotqby         r13, r38, r84
0001148c  rotqby         r15, r87, r37
00011490  ori            r44, r13, 0x80
00011494  lqd            r43, 0x30(r84)
00011498  a              r40, r91, r84
0001149c  cwd            r45, 0(r84)
000114a0  il             r39, 0x54
000114a4  fsmbi          r19, 0xF
000114a8  sf             r42, r80, r85
000114ac  fsmbi          r16, 0
000114b0  fs             r3, r89, r90
000114b4  mpyh           r80, r12, r42
000114b8  mpyh           r38, r42, r12
000114bc  shufb          r41, r44, r43, r45
000114c0  mpyu           r13, r42, r12
000114c4  ai             r87, r40, 0x54
000114c8  fs             r26, r92, r90
000114cc  lnop
000114d0  ila            r12, (loc_10200+3)
000114d4  stqd           r41, 0x30(r84)
000114d8  lqx            r36, r40, r39
000114dc  shufb          r34, r3, r3, r96
000114e0  a              r37, r38, r80
000114e4  fsmbi          r80, 0
000114e8  a              r33, r37, r13
000114ec  shufb          r30, r26, r26, r96
000114f0  fm             r32, r26, r34
000114f4  rotqby         r35, r36, r87
000114f8  a              r20, r15, r35
000114fc  fnms           r7, r30, r3, r32
00011500  lqx            r31, r20, r33
00011504  shufb          r28, r7, r7, r96
00011508  fs             r29, r31, r90
0001150c  and            r27, r105, r28
00011510  selb           r17, r27, r16, r19
00011514  fm             r5, r29, r30
00011518  shufb          r25, r29, r29, r96
0001151c  shufb          r23, r17, r17, r12
00011520  rotqbyi        r6, r17, 4
00011524  rotqbyi        r8, r17, 8
00011528  rotqbyi        r4, r17, 0xC
0001152c  fnms           r24, r25, r26, r5
00011530  fm             r81, r101, r23
00011534  shufb          r18, r6, r6, r12
00011538  shufb          r14, r8, r8, r12
0001153c  shufb          r78, r4, r4, r12
00011540  shufb          r22, r24, r24, r96
00011544  fma            r9, r100, r18, r81
00011548  and            r2, r105, r22
0001154c  selb           r82, r2, r16, r19
00011550  fma            r70, r99, r14, r9
00011554  shufb          r79, r82, r82, r12
00011558  rotqbyi        r21, r82, 4
0001155c  rotqbyi        r11, r82, 8
00011560  rotqbyi        r10, r82, 0xC
00011564  fm             r77, r101, r79
00011568  fma            r75, r98, r78, r70
0001156c  shufb          r76, r21, r21, r12
00011570  shufb          r73, r11, r11, r12
00011574  shufb          r89, r10, r10, r12
00011578  fma            r74, r100, r76, r77
0001157c  rotqbyi        r83, r75, 8
00011580  shufb          r85, r83, r83, r12
00011584  fma            r92, r99, r73, r74
00011588  fcgt           r90, r80, r85
0001158c  fma            r2, r98, r89, r92
00011590  nop            r127
00011594  brnz           r90, unk_116B8
00011598  il             r11, 0
0001159c  lqd            r23, 0(r86)
000115a0  il             r19, 2
000115a4  chd            r8, 0(r86)
000115a8  il             r21, 4
000115ac  chd            r22, 2(r86)
000115b0  il             r79, 6
000115b4  chd            r81, 4(r86)
000115b8  chd            r10, 6(r86)
000115bc  hbrr           unk_115F8, loc_108B0
000115c0  shufb          r4, r11, r23, r8
000115c4  stqd           r4, 0(r86)
000115c8  lqx            r16, r86, r19
000115cc  shufb          r2, r11, r16, r22
000115d0  stqx           r2, r86, r19
000115d4  lqx            r18, r86, r21
000115d8  shufb          r82, r11, r18, r81
000115dc  stqx           r82, r86, r21
000115e0  lqx            r9, r86, r79
000115e4  shufb          r14, r11, r9, r10
000115e8  stqx           r14, r86, r79
000115ec  ai             r86, r86, 8
000115f0  ai             r88, r88, 8
000115f4  clgt           r70, r103, r86
000115f8  brnz           r70, loc_108B0
000115fc  sf             r109, r107, r109
00011600  clgt           r86, r109, r106
00011604  brnz           r86, loc_1027C
00011608  lr             r3, r102
0001160c  brsl           lr, Et__StreamBuffer__WriteBackCache_0
00011610  il             r84, 0x220
00011614  lqd            lr, 0x230(sp)
00011618  a              sp, sp, r84
0001161c  lqd            r80, -0x10(sp)
00011620  lqd            r81, -0x20(sp)
00011624  hbr            unk_116A0, lr
00011628  lqd            r82, -0x30(sp)
0001162c  lqd            r83, -0x40(sp)
00011630  lqd            r84, -0x50(sp)
00011634  lqd            r85, -0x60(sp)
00011638  lqd            r86, -0x70(sp)
0001163c  lqd            r87, -0x80(sp)
00011640  lqd            r88, -0x90(sp)
00011644  lqd            r89, -0xA0(sp)
00011648  lqd            r90, -0xB0(sp)
0001164c  lqd            r91, -0xC0(sp)
00011650  lqd            r92, -0xD0(sp)
00011654  lqd            r93, -0xE0(sp)
00011658  lqd            r94, -0xF0(sp)
0001165c  lqd            r95, -0x100(sp)
00011660  lqd            r96, -0x110(sp)
00011664  lqd            r97, -0x120(sp)
00011668  hbrp
0001166c  lqd            r98, -0x130(sp)
00011670  lqd            r99, -0x140(sp)
00011674  lqd            r100, -0x150(sp)
00011678  lqd            r101, -0x160(sp)
0001167c  lqd            r102, -0x170(sp)
00011680  lqd            r103, -0x180(sp)
00011684  lqd            r104, -0x190(sp)
00011688  lqd            r105, -0x1A0(sp)
0001168c  lqd            r106, -0x1B0(sp)
00011690  lqd            r107, -0x1C0(sp)
00011694  lqd            r108, -0x1D0(sp)
00011698  lqd            r109, -0x1E0(sp)
0001169c  lqd            r126, -0x1F0(sp)
000116a0  bi             lr
000116a4  il             r70, 0x2C
000116a8  ai             r78, r84, 0x2C
000116ac  lqx            r77, r84, r70
000116b0  rotqby         r14, r77, r78
000116b4  br             loc_108F0
000116b8  rotqbyi        r48, r2, 8
000116bc  shufb          r46, r48, r48, r12
000116c0  fcgt           r15, r46, r80
000116c4  brz            r15, loc_11598
000116c8  ai             r85, r88, 0xE
000116cc  lqd            r78, 0(r88)
000116d0  il             r58, 2
000116d4  lqd            r73, 0(r86)
000116d8  ai             r57, r88, 0x10
000116dc  chd            r75, 0(r86)
000116e0  il             r59, 4
000116e4  chd            r71, 2(r86)
000116e8  il             r49, 6
000116ec  chd            r62, 4(r86)
000116f0  hbrr           unk_11774, loc_115F4
000116f4  rotqby         r77, r78, r85
000116f8  chd            r52, 6(r86)
000116fc  and            r76, r93, r77
00011700  shli           r74, r76, 2
00011704  shufb          r83, r74, r73, r75
00011708  stqd           r83, 0(r86)
0001170c  lqd            r89, 0(r88)
00011710  lqx            r68, r86, r58
00011714  rotqby         r92, r89, r85
00011718  and            r90, r93, r92
0001171c  shli           r72, r90, 2
00011720  ahi            r69, r72, 1
00011724  shufb          r67, r69, r68, r71
00011728  stqx           r67, r86, r58
0001172c  lqx            r66, r88, r58
00011730  lqx            r60, r86, r59
00011734  rotqby         r65, r66, r57
00011738  and            r64, r93, r65
0001173c  shli           r63, r64, 2
00011740  ahi            r61, r63, 2
00011744  shufb          r47, r61, r60, r62
00011748  stqx           r47, r86, r59
0001174c  lqx            r56, r88, r58
00011750  ai             r88, r88, 8
00011754  lqx            r50, r86, r49
00011758  rotqby         r55, r56, r57
0001175c  and            r54, r93, r55
00011760  shli           r53, r54, 2
00011764  ahi            r51, r53, 3
00011768  shufb          r12, r51, r50, r52
0001176c  stqx           r12, r86, r49
00011770  ai             r86, r86, 8
00011774  br             loc_115F4
00011778  il             r45, 0x2C
0001177c  ai             r44, r104, 0x2C
00011780  lqx            r43, r104, r45
00011784  rotqby         r14, r43, r44
00011788  br             loc_105B8
0001178c  il             r18, 0x2C
00011790  ai             r13, r102, 0x2C
00011794  lqx            r17, r102, r18
00011798  rotqby         r14, r17, r13
0001179c  br             loc_102A8
000117a0  ceqi           r49, r8, -1
000117a4  brnz           r49, loc_FF48
000117a8  lr             r7, r9
000117ac  lnop
000117b0  a              r51, r4, r7
000117b4  lqx            r50, r4, r7
000117b8  rotqby         r102, r50, r51
000117bc  br             loc_FF4C

Etc::Fur::ShellRenderStage::ProcessElements
000117c0  nop            r127
000117c4  stqd           r80, var_10(sp)
000117c8  lr             r80, r3
000117cc  stqd           lr, arg_10(sp)
000117d0  nop            r127
000117d4  stqd           sp, var_40(sp)
000117d8  ai             sp, sp, -0x40
000117dc  fsmbi          r8, 0x707
000117e0  lqd            r3, 0x40+var_20(sp)
000117e4  cdd            r9, 0x40+var_40(sp)
000117e8  shufb          r5, r8, r3, r9
000117ec  stqd           r5, 0x40+var_20(sp)
000117f0  brsl           r2, sub_117F4
000117f4  ai             r2, r2, 8
000117f8  bid            r2
000117fc  lqr            r6, xmmword_1A280
00011800  ilhu           r4, 0x8000
00011804  ilhu           r3, 0x1003
00011808  ori            r4, r4, 1
0001180c  ai             r5, sp, 0x20
00011810  lqd            r7, 0x50(r6)
00011814  rotqby         r2, r7, r6
00011818  bisl           lr, r2
0001181c  brsl           r2, unk_11820
00011820  ai             r2, r2, 8
00011824  bie            r2
00011828  lr             r3, r80
0001182c  brsl           lr, Etc__Fur__ShellRenderStage__BuildFinGeometry
00011830  lqd            lr, 0x50(sp)
00011834  ai             sp, sp, 0x40
00011838  lqd            r80, -0x10(sp)
0001183c  bi             lr
