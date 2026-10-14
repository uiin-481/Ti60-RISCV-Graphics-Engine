
C:\Users\jinch\OneDrive\Competition\FPGA\Engine\build\platform_software\soc_game_live\soc_game_live.elf:     file format elf32-littleriscv


Disassembly of section .init:

00001000 <_start>:
    1000:	00006197          	auipc	gp,0x6
    1004:	50818193          	addi	gp,gp,1288 # 7508 <__global_pointer$>

00001008 <init>:
    1008:	00019117          	auipc	sp,0x19
    100c:	15810113          	addi	sp,sp,344 # 1a160 <__freertos_irq_stack_top>
    1010:	00005517          	auipc	a0,0x5
    1014:	76c50513          	addi	a0,a0,1900 # 677c <_data>
    1018:	00005597          	auipc	a1,0x5
    101c:	76458593          	addi	a1,a1,1892 # 677c <_data>
    1020:	82418613          	addi	a2,gp,-2012 # 6d2c <__bss_start>
    1024:	00c5fc63          	bgeu	a1,a2,103c <init+0x34>
    1028:	00052283          	lw	t0,0(a0)
    102c:	0055a023          	sw	t0,0(a1)
    1030:	00450513          	addi	a0,a0,4
    1034:	00458593          	addi	a1,a1,4
    1038:	fec5e8e3          	bltu	a1,a2,1028 <init+0x20>
    103c:	82418513          	addi	a0,gp,-2012 # 6d2c <__bss_start>
    1040:	00018597          	auipc	a1,0x18
    1044:	12058593          	addi	a1,a1,288 # 19160 <_end>
    1048:	00b57863          	bgeu	a0,a1,1058 <init+0x50>
    104c:	00052023          	sw	zero,0(a0)
    1050:	00450513          	addi	a0,a0,4
    1054:	feb56ce3          	bltu	a0,a1,104c <init+0x44>
    1058:	00c000ef          	jal	ra,1064 <main>

0000105c <mainDone>:
    105c:	0000006f          	j	105c <mainDone>

00001060 <_init>:
    1060:	00008067          	ret

Disassembly of section .text:

00001064 <main>:
    1064:	eb010113          	addi	sp,sp,-336
    1068:	f80107b7          	lui	a5,0xf8010
    106c:	14112623          	sw	ra,332(sp)
    1070:	14812423          	sw	s0,328(sp)
    1074:	14912223          	sw	s1,324(sp)
    1078:	15212023          	sw	s2,320(sp)
    107c:	13312e23          	sw	s3,316(sp)
    1080:	13412c23          	sw	s4,312(sp)
    1084:	13512a23          	sw	s5,308(sp)
    1088:	13612823          	sw	s6,304(sp)
    108c:	13712623          	sw	s7,300(sp)
    1090:	13812423          	sw	s8,296(sp)
    1094:	13912223          	sw	s9,292(sp)
    1098:	13a12023          	sw	s10,288(sp)
    109c:	11b12e23          	sw	s11,284(sp)
    10a0:	0ab00713          	li	a4,171
    10a4:	00e7a423          	sw	a4,8(a5) # f8010008 <__freertos_irq_stack_top+0xf7ff5ea8>
    10a8:	00700713          	li	a4,7
    10ac:	00e7a623          	sw	a4,12(a5)
    10b0:	f81027b7          	lui	a5,0xf8102
    10b4:	0007a683          	lw	a3,0(a5) # f8102000 <__freertos_irq_stack_top+0xf80e7ea0>
    10b8:	504c4737          	lui	a4,0x504c4
    10bc:	15470713          	addi	a4,a4,340 # 504c4154 <__freertos_irq_stack_top+0x504a9ff4>
    10c0:	30e69863          	bne	a3,a4,13d0 <main+0x36c>
    10c4:	0047a683          	lw	a3,4(a5)
    10c8:	00010737          	lui	a4,0x10
    10cc:	00170713          	addi	a4,a4,1 # 10001 <game_runtime.c.5770da7d+0x63f8>
    10d0:	30e69063          	bne	a3,a4,13d0 <main+0x36c>
    10d4:	0487a683          	lw	a3,72(a5)
    10d8:	00005737          	lui	a4,0x5
    10dc:	2ee69a63          	bne	a3,a4,13d0 <main+0x36c>
    10e0:	0087ae83          	lw	t4,8(a5)
    10e4:	2e0e8a63          	beqz	t4,13d8 <main+0x374>
    10e8:	00007537          	lui	a0,0x7
    10ec:	04000793          	li	a5,64
    10f0:	00100713          	li	a4,1
    10f4:	20000693          	li	a3,512
    10f8:	00012223          	sw	zero,4(sp)
    10fc:	00012023          	sw	zero,0(sp)
    1100:	00300893          	li	a7,3
    1104:	00100813          	li	a6,1
    1108:	00000613          	li	a2,0
    110c:	00000593          	li	a1,0
    1110:	80850513          	addi	a0,a0,-2040 # 6808 <_data+0x8c>
    1114:	01d12823          	sw	t4,16(sp)
    1118:	044040ef          	jal	ra,515c <bsp_printf>
    111c:	000077b7          	lui	a5,0x7
    1120:	00012737          	lui	a4,0x12
    1124:	01012e83          	lw	t4,16(sp)
    1128:	11478693          	addi	a3,a5,276 # 7114 <game>
    112c:	04870713          	addi	a4,a4,72 # 12048 <game_runtime.c.5770da7d+0x843f>
    1130:	00e68733          	add	a4,a3,a4
    1134:	11478793          	addi	a5,a5,276
    1138:	0007a023          	sw	zero,0(a5)
    113c:	00478793          	addi	a5,a5,4
    1140:	fef71ce3          	bne	a4,a5,1138 <main+0xd4>
    1144:	000077b7          	lui	a5,0x7
    1148:	00012637          	lui	a2,0x12
    114c:	11478793          	addi	a5,a5,276 # 7114 <game>
    1150:	01353737          	lui	a4,0x1353
    1154:	00c785b3          	add	a1,a5,a2
    1158:	83970713          	addi	a4,a4,-1991 # 1352839 <__freertos_irq_stack_top+0x13386d9>
    115c:	00e5a023          	sw	a4,0(a1)
    1160:	00e5a223          	sw	a4,4(a1)
    1164:	00001737          	lui	a4,0x1
    1168:	80070713          	addi	a4,a4,-2048 # 800 <CUSTOM2+0x7a5>
    116c:	000187b7          	lui	a5,0x18
    1170:	02e59b23          	sh	a4,54(a1)
    1174:	02b12223          	sw	a1,36(sp)
    1178:	00c686b3          	add	a3,a3,a2
    117c:	11478793          	addi	a5,a5,276 # 18114 <game_runtime.c.5770da7d+0xe50b>
    1180:	7ff00713          	li	a4,2047
    1184:	00e79023          	sh	a4,0(a5)
    1188:	00278793          	addi	a5,a5,2
    118c:	fff70713          	addi	a4,a4,-1
    1190:	fef69ae3          	bne	a3,a5,1184 <main+0x120>
    1194:	02412703          	lw	a4,36(sp)
    1198:	0001e7b7          	lui	a5,0x1e
    119c:	00007537          	lui	a0,0x7
    11a0:	02f72623          	sw	a5,44(a4)
    11a4:	000247b7          	lui	a5,0x24
    11a8:	02f72823          	sw	a5,48(a4)
    11ac:	30300793          	li	a5,771
    11b0:	04f71023          	sh	a5,64(a4)
    11b4:	02800793          	li	a5,40
    11b8:	02f71e23          	sh	a5,60(a4)
    11bc:	3e800793          	li	a5,1000
    11c0:	04f71223          	sh	a5,68(a4)
    11c4:	3e800593          	li	a1,1000
    11c8:	00100793          	li	a5,1
    11cc:	00100613          	li	a2,1
    11d0:	87050513          	addi	a0,a0,-1936 # 6870 <_data+0xf4>
    11d4:	04f70323          	sb	a5,70(a4)
    11d8:	01d12823          	sw	t4,16(sp)
    11dc:	781030ef          	jal	ra,515c <bsp_printf>
    11e0:	82818713          	addi	a4,gp,-2008 # 6d30 <slots>
    11e4:	009007b7          	lui	a5,0x900
    11e8:	3cf72c23          	sw	a5,984(a4)
    11ec:	009107b7          	lui	a5,0x910
    11f0:	3cf72e23          	sw	a5,988(a4)
    11f4:	ba018313          	addi	t1,gp,-1120 # 70a8 <scenes>
    11f8:	81018793          	addi	a5,gp,-2032 # 6d18 <colors.0>
    11fc:	04f12823          	sw	a5,80(sp)
    1200:	000037b7          	lui	a5,0x3
    1204:	d0078793          	addi	a5,a5,-768 # 2d00 <main+0x1c9c>
    1208:	04f12a23          	sw	a5,84(sp)
    120c:	000077b7          	lui	a5,0x7
    1210:	96478793          	addi	a5,a5,-1692 # 6964 <_data+0x1e8>
    1214:	04f12423          	sw	a5,72(sp)
    1218:	01012e83          	lw	t4,16(sp)
    121c:	000077b7          	lui	a5,0x7
    1220:	9b878793          	addi	a5,a5,-1608 # 69b8 <sine>
    1224:	04e12623          	sw	a4,76(sp)
    1228:	3e072023          	sw	zero,992(a4)
    122c:	00000593          	li	a1,0
    1230:	00810e37          	lui	t3,0x810
    1234:	01400d13          	li	s10,20
    1238:	00900b93          	li	s7,9
    123c:	02f12023          	sw	a5,32(sp)
    1240:	05012783          	lw	a5,80(sp)
    1244:	ffe00693          	li	a3,-2
    1248:	00d12e23          	sw	a3,28(sp)
    124c:	02f12423          	sw	a5,40(sp)
    1250:	00000c13          	li	s8,0
    1254:	000e0793          	mv	a5,t3
    1258:	000e0413          	mv	s0,t3
    125c:	ff700893          	li	a7,-9
    1260:	fea00713          	li	a4,-22
    1264:	00000f93          	li	t6,0
    1268:	02f00d93          	li	s11,47
    126c:	000e8493          	mv	s1,t4
    1270:	00030513          	mv	a0,t1
    1274:	00058e13          	mv	t3,a1
    1278:	220c0e63          	beqz	s8,14b4 <main+0x450>
    127c:	01300693          	li	a3,19
    1280:	46dc0063          	beq	s8,a3,16e0 <main+0x67c>
    1284:	6dac0463          	beq	s8,s10,194c <main+0x8e8>
    1288:	00100693          	li	a3,1
    128c:	72dc0063          	beq	s8,a3,19ac <main+0x948>
    1290:	00600693          	li	a3,6
    1294:	44dc1e63          	bne	s8,a3,16f0 <main+0x68c>
    1298:	ffd00813          	li	a6,-3
    129c:	01800b13          	li	s6,24
    12a0:	00800313          	li	t1,8
    12a4:	00131693          	slli	a3,t1,0x1
    12a8:	00f68693          	addi	a3,a3,15
    12ac:	ff06fa13          	andi	s4,a3,-16
    12b0:	036a05b3          	mul	a1,s4,s6
    12b4:	07f58593          	addi	a1,a1,127
    12b8:	f805f593          	andi	a1,a1,-128
    12bc:	01f586b3          	add	a3,a1,t6
    12c0:	0000c637          	lui	a2,0xc
    12c4:	46d66e63          	bltu	a2,a3,1740 <main+0x6dc>
    12c8:	00010637          	lui	a2,0x10
    12cc:	fff60613          	addi	a2,a2,-1 # ffff <game_runtime.c.5770da7d+0x63f6>
    12d0:	010b1e93          	slli	t4,s6,0x10
    12d4:	00c37633          	and	a2,t1,a2
    12d8:	01d66633          	or	a2,a2,t4
    12dc:	00c7a423          	sw	a2,8(a5)
    12e0:	81f00613          	li	a2,-2017
    12e4:	00800f37          	lui	t5,0x800
    12e8:	00c79623          	sh	a2,12(a5)
    12ec:	f0100613          	li	a2,-255
    12f0:	01ef80b3          	add	ra,t6,t5
    12f4:	00c79723          	sh	a2,14(a5)
    12f8:	00100613          	li	a2,1
    12fc:	00c7a823          	sw	a2,16(a5)
    1300:	0017a023          	sw	ra,0(a5)
    1304:	0147a223          	sw	s4,4(a5)
    1308:	0007aa23          	sw	zero,20(a5)
    130c:	0007ac23          	sw	zero,24(a5)
    1310:	0007ae23          	sw	zero,28(a5)
    1314:	001585b3          	add	a1,a1,ra
    1318:	00008613          	mv	a2,ra
    131c:	00060023          	sb	zero,0(a2)
    1320:	00160613          	addi	a2,a2,1
    1324:	fec59ce3          	bne	a1,a2,131c <main+0x2b8>
    1328:	04812e83          	lw	t4,72(sp)
    132c:	002c1393          	slli	t2,s8,0x2
    1330:	00371593          	slli	a1,a4,0x3
    1334:	01d383b3          	add	t2,t2,t4
    1338:	02012e83          	lw	t4,32(sp)
    133c:	00181293          	slli	t0,a6,0x1
    1340:	00e585b3          	add	a1,a1,a4
    1344:	005e82b3          	add	t0,t4,t0
    1348:	00048993          	mv	s3,s1
    134c:	ffc00f93          	li	t6,-4
    1350:	00000f13          	li	t5,0
    1354:	00000613          	li	a2,0
    1358:	00600a93          	li	s5,6
    135c:	00be8eb3          	add	t4,t4,a1
    1360:	00040913          	mv	s2,s0
    1364:	02a12623          	sw	a0,44(sp)
    1368:	03112823          	sw	a7,48(sp)
    136c:	02f12a23          	sw	a5,52(sp)
    1370:	02e12c23          	sw	a4,56(sp)
    1374:	02d12e23          	sw	a3,60(sp)
    1378:	05c12023          	sw	t3,64(sp)
    137c:	00008493          	mv	s1,ra
    1380:	00265e13          	srli	t3,a2,0x2
    1384:	001e1793          	slli	a5,t3,0x1
    1388:	01c787b3          	add	a5,a5,t3
    138c:	00e00513          	li	a0,14
    1390:	40f50533          	sub	a0,a0,a5
    1394:	00165093          	srli	ra,a2,0x1
    1398:	01e48733          	add	a4,s1,t5
    139c:	ff000693          	li	a3,-16
    13a0:	00000793          	li	a5,0
    13a4:	01500893          	li	a7,21
    13a8:	ff860593          	addi	a1,a2,-8
    13ac:	00112823          	sw	ra,16(sp)
    13b0:	01c12a23          	sw	t3,20(sp)
    13b4:	00050413          	mv	s0,a0
    13b8:	1d88e863          	bltu	a7,s8,1588 <main+0x524>
    13bc:	271c0463          	beq	s8,a7,1624 <main+0x5c0>
    13c0:	250bf063          	bgeu	s7,a6,1600 <main+0x59c>
    13c4:	018d6e63          	bltu	s10,s8,13e0 <main+0x37c>
    13c8:	0003a503          	lw	a0,0(t2)
    13cc:	00050067          	jr	a0
    13d0:	00200513          	li	a0,2
    13d4:	7f5030ef          	jal	ra,53c8 <stop>
    13d8:	00300513          	li	a0,3
    13dc:	7ed030ef          	jal	ra,53c8 <stop>
    13e0:	02b58533          	mul	a0,a1,a1
    13e4:	ff878e13          	addi	t3,a5,-8
    13e8:	01c12c83          	lw	s9,28(sp)
    13ec:	03ce00b3          	mul	ra,t3,t3
    13f0:	00a080b3          	add	ra,ra,a0
    13f4:	00112c23          	sw	ra,24(sp)
    13f8:	00300093          	li	ra,3
    13fc:	2390fa63          	bgeu	ra,s9,1630 <main+0x5cc>
    1400:	00700093          	li	ra,7
    1404:	261c0663          	beq	s8,ra,1670 <main+0x60c>
    1408:	01812083          	lw	ra,24(sp)
    140c:	03000513          	li	a0,48
    1410:	24155463          	bge	a0,ra,1658 <main+0x5f4>
    1414:	0f800513          	li	a0,248
    1418:	01f00e13          	li	t3,31
    141c:	0180006f          	j	1434 <main+0x3d0>
    1420:	ff478513          	addi	a0,a5,-12
    1424:	00700e13          	li	t3,7
    1428:	feae76e3          	bgeu	t3,a0,1414 <main+0x3b0>
    142c:	0ff00513          	li	a0,255
    1430:	0c000e13          	li	t3,192
    1434:	01c70023          	sb	t3,0(a4)
    1438:	00a700a3          	sb	a0,1(a4)
    143c:	00178793          	addi	a5,a5,1
    1440:	00270713          	addi	a4,a4,2
    1444:	00168693          	addi	a3,a3,1
    1448:	f6f318e3          	bne	t1,a5,13b8 <main+0x354>
    144c:	00160613          	addi	a2,a2,1
    1450:	014f0f33          	add	t5,t5,s4
    1454:	001f8f93          	addi	t6,t6,1
    1458:	f2cb14e3          	bne	s6,a2,1380 <main+0x31c>
    145c:	02812583          	lw	a1,40(sp)
    1460:	03012883          	lw	a7,48(sp)
    1464:	03412783          	lw	a5,52(sp)
    1468:	00258593          	addi	a1,a1,2
    146c:	02b12423          	sw	a1,40(sp)
    1470:	01c12583          	lw	a1,28(sp)
    1474:	03812703          	lw	a4,56(sp)
    1478:	001c0c13          	addi	s8,s8,1
    147c:	00158593          	addi	a1,a1,1
    1480:	01a00613          	li	a2,26
    1484:	00b12e23          	sw	a1,28(sp)
    1488:	02c12503          	lw	a0,44(sp)
    148c:	03c12683          	lw	a3,60(sp)
    1490:	04012e03          	lw	t3,64(sp)
    1494:	00098493          	mv	s1,s3
    1498:	00090413          	mv	s0,s2
    149c:	00170713          	addi	a4,a4,1
    14a0:	02078793          	addi	a5,a5,32
    14a4:	00188893          	addi	a7,a7,1
    14a8:	2acc0063          	beq	s8,a2,1748 <main+0x6e4>
    14ac:	00068f93          	mv	t6,a3
    14b0:	dc0c16e3          	bnez	s8,127c <main+0x218>
    14b4:	ff700813          	li	a6,-9
    14b8:	02000b13          	li	s6,32
    14bc:	02000313          	li	t1,32
    14c0:	de5ff06f          	j	12a4 <main+0x240>
    14c4:	ffe78513          	addi	a0,a5,-2
    14c8:	00300e13          	li	t3,3
    14cc:	f4ae64e3          	bltu	t3,a0,1414 <main+0x3b0>
    14d0:	07f00513          	li	a0,127
    14d4:	0ff00e13          	li	t3,255
    14d8:	f5dff06f          	j	1434 <main+0x3d0>
    14dc:	fe060e13          	addi	t3,a2,-32
    14e0:	03ce0e33          	mul	t3,t3,t3
    14e4:	2a300093          	li	ra,675
    14e8:	fe078513          	addi	a0,a5,-32
    14ec:	02a50533          	mul	a0,a0,a0
    14f0:	01c50533          	add	a0,a0,t3
    14f4:	f2a0c0e3          	blt	ra,a0,1414 <main+0x3b0>
    14f8:	0ff00c93          	li	s9,255
    14fc:	16acd463          	bge	s9,a0,1664 <main+0x600>
    1500:	01f00513          	li	a0,31
    1504:	00a70023          	sb	a0,0(a4)
    1508:	07800513          	li	a0,120
    150c:	00a700a3          	sb	a0,1(a4)
    1510:	00178793          	addi	a5,a5,1
    1514:	00270713          	addi	a4,a4,2
    1518:	00168693          	addi	a3,a3,1
    151c:	fc6796e3          	bne	a5,t1,14e8 <main+0x484>
    1520:	00160613          	addi	a2,a2,1
    1524:	014f0f33          	add	t5,t5,s4
    1528:	001f8f93          	addi	t6,t6,1
    152c:	e4cb1ae3          	bne	s6,a2,1380 <main+0x31c>
    1530:	f2dff06f          	j	145c <main+0x3f8>
    1534:	01412e03          	lw	t3,20(sp)
    1538:	ff800513          	li	a0,-8
    153c:	00700593          	li	a1,7
    1540:	01f00893          	li	a7,31
    1544:	0027d693          	srli	a3,a5,0x2
    1548:	02de0463          	beq	t3,a3,1570 <main+0x50c>
    154c:	00de06b3          	add	a3,t3,a3
    1550:	02b68063          	beq	a3,a1,1570 <main+0x50c>
    1554:	01170023          	sb	a7,0(a4)
    1558:	00a700a3          	sb	a0,1(a4)
    155c:	00178793          	addi	a5,a5,1
    1560:	00270713          	addi	a4,a4,2
    1564:	eef304e3          	beq	t1,a5,144c <main+0x3e8>
    1568:	0027d693          	srli	a3,a5,0x2
    156c:	fede10e3          	bne	t3,a3,154c <main+0x4e8>
    1570:	00070023          	sb	zero,0(a4)
    1574:	00a700a3          	sb	a0,1(a4)
    1578:	00178793          	addi	a5,a5,1
    157c:	00270713          	addi	a4,a4,2
    1580:	fcf312e3          	bne	t1,a5,1544 <main+0x4e0>
    1584:	ec9ff06f          	j	144c <main+0x3e8>
    1588:	e8fde6e3          	bltu	s11,a5,1414 <main+0x3b0>
    158c:	0357d533          	divu	a0,a5,s5
    1590:	00ae8533          	add	a0,t4,a0
    1594:	08454503          	lbu	a0,132(a0)
    1598:	e6050ee3          	beqz	a0,1414 <main+0x3b0>
    159c:	00d00e13          	li	t3,13
    15a0:	e6ce6ae3          	bltu	t3,a2,1414 <main+0x3b0>
    15a4:	00600e13          	li	t3,6
    15a8:	03c7fe33          	remu	t3,a5,t3
    15ac:	00500093          	li	ra,5
    15b0:	e61e02e3          	beq	t3,ra,1414 <main+0x3b0>
    15b4:	fbf50513          	addi	a0,a0,-65
    15b8:	00351093          	slli	ra,a0,0x3
    15bc:	40a08533          	sub	a0,ra,a0
    15c0:	02012083          	lw	ra,32(sp)
    15c4:	00a08533          	add	a0,ra,a0
    15c8:	01012083          	lw	ra,16(sp)
    15cc:	00150533          	add	a0,a0,ra
    15d0:	0a854503          	lbu	a0,168(a0)
    15d4:	01000093          	li	ra,16
    15d8:	01c0d0b3          	srl	ra,ra,t3
    15dc:	00157533          	and	a0,a0,ra
    15e0:	e2050ae3          	beqz	a0,1414 <main+0x3b0>
    15e4:	01600093          	li	ra,22
    15e8:	0fd00513          	li	a0,253
    15ec:	02000e13          	li	t3,32
    15f0:	e41c12e3          	bne	s8,ra,1434 <main+0x3d0>
    15f4:	00700513          	li	a0,7
    15f8:	0e000e13          	li	t3,224
    15fc:	e39ff06f          	j	1434 <main+0x3d0>
    1600:	1602d503          	lhu	a0,352(t0)
    1604:	0027de13          	srli	t3,a5,0x2
    1608:	41c40e33          	sub	t3,s0,t3
    160c:	41c55533          	sra	a0,a0,t3
    1610:	00157513          	andi	a0,a0,1
    1614:	e00500e3          	beqz	a0,1414 <main+0x3b0>
    1618:	0cf00513          	li	a0,207
    161c:	0fb00e13          	li	t3,251
    1620:	e15ff06f          	j	1434 <main+0x3d0>
    1624:	03900513          	li	a0,57
    1628:	0c900e13          	li	t3,201
    162c:	e09ff06f          	j	1434 <main+0x3d0>
    1630:	01812083          	lw	ra,24(sp)
    1634:	03100513          	li	a0,49
    1638:	dc154ee3          	blt	a0,ra,1414 <main+0x3b0>
    163c:	00800513          	li	a0,8
    1640:	08155263          	bge	a0,ra,16c4 <main+0x660>
    1644:	02812503          	lw	a0,40(sp)
    1648:	ffc55503          	lhu	a0,-4(a0)
    164c:	0ff57e13          	zext.b	t3,a0
    1650:	00855513          	srli	a0,a0,0x8
    1654:	de1ff06f          	j	1434 <main+0x3d0>
    1658:	0ff00513          	li	a0,255
    165c:	0e000e13          	li	t3,224
    1660:	dd5ff06f          	j	1434 <main+0x3d0>
    1664:	00070023          	sb	zero,0(a4)
    1668:	ffd00513          	li	a0,-3
    166c:	ea1ff06f          	j	150c <main+0x4a8>
    1670:	41f5d093          	srai	ra,a1,0x1f
    1674:	41fe5c93          	srai	s9,t3,0x1f
    1678:	00112c23          	sw	ra,24(sp)
    167c:	01ccce33          	xor	t3,s9,t3
    1680:	05c12223          	sw	t3,68(sp)
    1684:	01812e03          	lw	t3,24(sp)
    1688:	00b0c0b3          	xor	ra,ra,a1
    168c:	41c080b3          	sub	ra,ra,t3
    1690:	04412e03          	lw	t3,68(sp)
    1694:	419e0e33          	sub	t3,t3,s9
    1698:	01c080b3          	add	ra,ra,t3
    169c:	021c4a63          	blt	s8,ra,16d0 <main+0x66c>
    16a0:	07f00e13          	li	t3,127
    16a4:	01c70023          	sb	t3,0(a4)
    16a8:	00600e13          	li	t3,6
    16ac:	01c700a3          	sb	t3,1(a4)
    16b0:	00178793          	addi	a5,a5,1
    16b4:	00270713          	addi	a4,a4,2
    16b8:	00168693          	addi	a3,a3,1
    16bc:	d26794e3          	bne	a5,t1,13e4 <main+0x380>
    16c0:	d8dff06f          	j	144c <main+0x3e8>
    16c4:	0ff00513          	li	a0,255
    16c8:	0ff00e13          	li	t3,255
    16cc:	d69ff06f          	j	1434 <main+0x3d0>
    16d0:	01f00e13          	li	t3,31
    16d4:	01c70023          	sb	t3,0(a4)
    16d8:	ff800e13          	li	t3,-8
    16dc:	fd1ff06f          	j	16ac <main+0x648>
    16e0:	00088813          	mv	a6,a7
    16e4:	02000b13          	li	s6,32
    16e8:	02000313          	li	t1,32
    16ec:	bb9ff06f          	j	12a4 <main+0x240>
    16f0:	211bfee3          	bgeu	s7,a7,210c <main+0x10a8>
    16f4:	01500693          	li	a3,21
    16f8:	00088813          	mv	a6,a7
    16fc:	00dc1c63          	bne	s8,a3,1714 <main+0x6b0>
    1700:	05412583          	lw	a1,84(sp)
    1704:	01000a13          	li	s4,16
    1708:	2d000b13          	li	s6,720
    170c:	00400313          	li	t1,4
    1710:	badff06f          	j	12bc <main+0x258>
    1714:	01000b13          	li	s6,16
    1718:	01000313          	li	t1,16
    171c:	b986f4e3          	bgeu	a3,s8,12a4 <main+0x240>
    1720:	000016b7          	lui	a3,0x1
    1724:	80068593          	addi	a1,a3,-2048 # 800 <CUSTOM2+0x7a5>
    1728:	01f586b3          	add	a3,a1,t6
    172c:	0000c637          	lui	a2,0xc
    1730:	08000a13          	li	s4,128
    1734:	01000b13          	li	s6,16
    1738:	04000313          	li	t1,64
    173c:	b8d676e3          	bgeu	a2,a3,12c8 <main+0x264>
    1740:	00400513          	li	a0,4
    1744:	485030ef          	jal	ra,53c8 <stop>
    1748:	000107b7          	lui	a5,0x10
    174c:	40d78b33          	sub	s6,a5,a3
    1750:	02012783          	lw	a5,32(sp)
    1754:	00098e93          	mv	t4,s3
    1758:	000e0593          	mv	a1,t3
    175c:	1747af03          	lw	t5,372(a5) # 10174 <game_runtime.c.5770da7d+0x656b>
    1760:	17478413          	addi	s0,a5,372
    1764:	00090e13          	mv	t3,s2
    1768:	000f4783          	lbu	a5,0(t5) # 800000 <__freertos_irq_stack_top+0x7e5ea0>
    176c:	00800937          	lui	s2,0x800
    1770:	00050813          	mv	a6,a0
    1774:	01268933          	add	s2,a3,s2
    1778:	340e0713          	addi	a4,t3,832 # 810340 <__freertos_irq_stack_top+0x7f61e0>
    177c:	400e0993          	addi	s3,t3,1024
    1780:	00000293          	li	t0,0
    1784:	01000093          	li	ra,16
    1788:	81f00d93          	li	s11,-2017
    178c:	01900f93          	li	t6,25
    1790:	00d00493          	li	s1,13
    1794:	000e8a13          	mv	s4,t4
    1798:	000e0893          	mv	a7,t3
    179c:	00000513          	li	a0,0
    17a0:	18078a63          	beqz	a5,1934 <main+0x8d0>
    17a4:	00150513          	addi	a0,a0,1
    17a8:	00af07b3          	add	a5,t5,a0
    17ac:	0007c783          	lbu	a5,0(a5)
    17b0:	fe079ae3          	bnez	a5,17a4 <main+0x740>
    17b4:	00151313          	slli	t1,a0,0x1
    17b8:	00a30333          	add	t1,t1,a0
    17bc:	00331393          	slli	t2,t1,0x3
    17c0:	00f38393          	addi	t2,t2,15
    17c4:	ff03f393          	andi	t2,t2,-16
    17c8:	00439e13          	slli	t3,t2,0x4
    17cc:	01c286b3          	add	a3,t0,t3
    17d0:	00231313          	slli	t1,t1,0x2
    17d4:	f6db66e3          	bltu	s6,a3,1740 <main+0x6dc>
    17d8:	01c907b3          	add	a5,s2,t3
    17dc:	00578633          	add	a2,a5,t0
    17e0:	0127beb3          	sltu	t4,a5,s2
    17e4:	00f637b3          	sltu	a5,a2,a5
    17e8:	01d787b3          	add	a5,a5,t4
    17ec:	f4079ae3          	bnez	a5,1740 <main+0x6dc>
    17f0:	100007b7          	lui	a5,0x10000
    17f4:	f4c7e6e3          	bltu	a5,a2,1740 <main+0x6dc>
    17f8:	f0100793          	li	a5,-255
    17fc:	005902b3          	add	t0,s2,t0
    1800:	00f71723          	sh	a5,14(a4)
    1804:	00100793          	li	a5,1
    1808:	00f72823          	sw	a5,16(a4)
    180c:	00572023          	sw	t0,0(a4)
    1810:	00772223          	sw	t2,4(a4)
    1814:	00671423          	sh	t1,8(a4)
    1818:	00171523          	sh	ra,10(a4)
    181c:	01b71623          	sh	s11,12(a4)
    1820:	00072a23          	sw	zero,20(a4)
    1824:	00072c23          	sw	zero,24(a4)
    1828:	00072e23          	sw	zero,28(a4)
    182c:	00028793          	mv	a5,t0
    1830:	005e0633          	add	a2,t3,t0
    1834:	000e0863          	beqz	t3,1844 <main+0x7e0>
    1838:	00078023          	sb	zero,0(a5) # 10000000 <__freertos_irq_stack_top+0xffe5ea0>
    183c:	00178793          	addi	a5,a5,1
    1840:	fef61ce3          	bne	a2,a5,1838 <main+0x7d4>
    1844:	00000e93          	li	t4,0
    1848:	00000e13          	li	t3,0
    184c:	00c00613          	li	a2,12
    1850:	0c030263          	beqz	t1,1914 <main+0x8b0>
    1854:	01412823          	sw	s4,16(sp)
    1858:	01112a23          	sw	a7,20(sp)
    185c:	01012c23          	sw	a6,24(sp)
    1860:	001e5a93          	srli	s5,t3,0x1
    1864:	01d28833          	add	a6,t0,t4
    1868:	00000793          	li	a5,0
    186c:	000a8c93          	mv	s9,s5
    1870:	0680006f          	j	18d8 <main+0x874>
    1874:	02c7f8b3          	remu	a7,a5,a2
    1878:	071be463          	bltu	s7,a7,18e0 <main+0x87c>
    187c:	014f0a33          	add	s4,t5,s4
    1880:	000a4a03          	lbu	s4,0(s4)
    1884:	fbfa0a13          	addi	s4,s4,-65
    1888:	0ffa7a93          	zext.b	s5,s4
    188c:	055fea63          	bltu	t6,s5,18e0 <main+0x87c>
    1890:	05c4e863          	bltu	s1,t3,18e0 <main+0x87c>
    1894:	003a1a93          	slli	s5,s4,0x3
    1898:	414a8a33          	sub	s4,s5,s4
    189c:	02012a83          	lw	s5,32(sp)
    18a0:	0018d893          	srli	a7,a7,0x1
    18a4:	0110d8b3          	srl	a7,ra,a7
    18a8:	014a8a33          	add	s4,s5,s4
    18ac:	019a0a33          	add	s4,s4,s9
    18b0:	18ca4a03          	lbu	s4,396(s4)
    18b4:	011a7a33          	and	s4,s4,a7
    18b8:	020a0463          	beqz	s4,18e0 <main+0x87c>
    18bc:	00700893          	li	a7,7
    18c0:	0ff00a13          	li	s4,255
    18c4:	01480023          	sb	s4,0(a6)
    18c8:	011800a3          	sb	a7,1(a6)
    18cc:	00178793          	addi	a5,a5,1
    18d0:	00280813          	addi	a6,a6,2
    18d4:	02678463          	beq	a5,t1,18fc <main+0x898>
    18d8:	02c7da33          	divu	s4,a5,a2
    18dc:	f8aa6ce3          	bltu	s4,a0,1874 <main+0x810>
    18e0:	0f800893          	li	a7,248
    18e4:	01f00a13          	li	s4,31
    18e8:	01480023          	sb	s4,0(a6)
    18ec:	011800a3          	sb	a7,1(a6)
    18f0:	00178793          	addi	a5,a5,1
    18f4:	00280813          	addi	a6,a6,2
    18f8:	fe6790e3          	bne	a5,t1,18d8 <main+0x874>
    18fc:	001e0e13          	addi	t3,t3,1
    1900:	007e8eb3          	add	t4,t4,t2
    1904:	f41e1ee3          	bne	t3,ra,1860 <main+0x7fc>
    1908:	01012a03          	lw	s4,16(sp)
    190c:	01412883          	lw	a7,20(sp)
    1910:	01812803          	lw	a6,24(sp)
    1914:	02070713          	addi	a4,a4,32
    1918:	00440413          	addi	s0,s0,4
    191c:	04e98063          	beq	s3,a4,195c <main+0x8f8>
    1920:	00042f03          	lw	t5,0(s0)
    1924:	00068293          	mv	t0,a3
    1928:	00000513          	li	a0,0
    192c:	000f4783          	lbu	a5,0(t5)
    1930:	e6079ae3          	bnez	a5,17a4 <main+0x740>
    1934:	e05b66e3          	bltu	s6,t0,1740 <main+0x6dc>
    1938:	00028693          	mv	a3,t0
    193c:	00000e13          	li	t3,0
    1940:	00000393          	li	t2,0
    1944:	00000313          	li	t1,0
    1948:	eb1ff06f          	j	17f8 <main+0x794>
    194c:	00b00813          	li	a6,11
    1950:	02000b13          	li	s6,32
    1954:	02000313          	li	t1,32
    1958:	94dff06f          	j	12a4 <main+0x240>
    195c:	000096b7          	lui	a3,0x9
    1960:	0000c737          	lui	a4,0xc
    1964:	000017b7          	lui	a5,0x1
    1968:	00d886b3          	add	a3,a7,a3
    196c:	00e88733          	add	a4,a7,a4
    1970:	84178793          	addi	a5,a5,-1983 # 841 <CUSTOM2+0x7e6>
    1974:	02000613          	li	a2,32
    1978:	01182823          	sw	a7,16(a6)
    197c:	00c82a23          	sw	a2,20(a6)
    1980:	01382c23          	sw	s3,24(a6)
    1984:	02d82023          	sw	a3,32(a6)
    1988:	02e82223          	sw	a4,36(a6)
    198c:	02f81623          	sh	a5,44(a6)
    1990:	020807a3          	sb	zero,47(a6)
    1994:	000a0e93          	mv	t4,s4
    1998:	00850e37          	lui	t3,0x850
    199c:	03080313          	addi	t1,a6,48
    19a0:	00059e63          	bnez	a1,19bc <main+0x958>
    19a4:	00100593          	li	a1,1
    19a8:	899ff06f          	j	1240 <main+0x1dc>
    19ac:	ff800813          	li	a6,-8
    19b0:	04000b13          	li	s6,64
    19b4:	04000313          	li	t1,64
    19b8:	8edff06f          	j	12a4 <main+0x240>
    19bc:	05812a23          	sw	s8,84(sp)
    19c0:	0ff0000f          	fence
    19c4:	0000500f          	.word	0x0000500f
    19c8:	0ff0000f          	fence
    19cc:	f8100737          	lui	a4,0xf8100
    19d0:	00c72683          	lw	a3,12(a4) # f810000c <__freertos_irq_stack_top+0xf80e5eac>
    19d4:	0016f693          	andi	a3,a3,1
    19d8:	04069c63          	bnez	a3,1a30 <main+0x9cc>
    19dc:	01412823          	sw	s4,16(sp)
    19e0:	002006b7          	lui	a3,0x200
    19e4:	04d72023          	sw	a3,64(a4)
    19e8:	003c26b7          	lui	a3,0x3c2
    19ec:	04d72223          	sw	a3,68(a4)
    19f0:	0ff0000f          	fence
    19f4:	00c72683          	lw	a3,12(a4)
    19f8:	0016f693          	andi	a3,a3,1
    19fc:	02069a63          	bnez	a3,1a30 <main+0x9cc>
    1a00:	06b72e23          	sw	a1,124(a4)
    1a04:	0ff0000f          	fence
    1a08:	00001737          	lui	a4,0x1
    1a0c:	2d000693          	li	a3,720
    1a10:	0b010813          	addi	a6,sp,176
    1a14:	a0070713          	addi	a4,a4,-1536 # a00 <CUSTOM2+0x9a5>
    1a18:	50000613          	li	a2,1280
    1a1c:	002005b7          	lui	a1,0x200
    1a20:	f8100537          	lui	a0,0xf8100
    1a24:	111010ef          	jal	ra,3334 <engine_fill_submit>
    1a28:	01012e83          	lw	t4,16(sp)
    1a2c:	0a050c63          	beqz	a0,1ae4 <main+0xa80>
    1a30:	00500513          	li	a0,5
    1a34:	195030ef          	jal	ra,53c8 <stop>
    1a38:	001fd893          	srli	a7,t6,0x1
    1a3c:	01800513          	li	a0,24
    1a40:	00188893          	addi	a7,a7,1
    1a44:	00200093          	li	ra,2
    1a48:	fff00e13          	li	t3,-1
    1a4c:	ff800413          	li	s0,-8
    1a50:	00068593          	mv	a1,a3
    1a54:	0206cc63          	bltz	a3,1a8c <main+0xa28>
    1a58:	05f56063          	bltu	a0,t6,1a98 <main+0xa34>
    1a5c:	02b8ee63          	bltu	a7,a1,1a98 <main+0xa34>
    1a60:	06b0d463          	bge	ra,a1,1ac8 <main+0xa64>
    1a64:	07f00593          	li	a1,127
    1a68:	00b70023          	sb	a1,0(a4)
    1a6c:	00600593          	li	a1,6
    1a70:	00b700a3          	sb	a1,1(a4)
    1a74:	00178793          	addi	a5,a5,1
    1a78:	00270713          	addi	a4,a4,2
    1a7c:	00168693          	addi	a3,a3,1 # 3c2001 <__freertos_irq_stack_top+0x3a7ea1>
    1a80:	9cf306e3          	beq	t1,a5,144c <main+0x3e8>
    1a84:	00068593          	mv	a1,a3
    1a88:	fc06d8e3          	bgez	a3,1a58 <main+0x9f4>
    1a8c:	01000593          	li	a1,16
    1a90:	40f585b3          	sub	a1,a1,a5
    1a94:	fdf574e3          	bgeu	a0,t6,1a5c <main+0x9f8>
    1a98:	01f00593          	li	a1,31
    1a9c:	00b70023          	sb	a1,0(a4)
    1aa0:	008700a3          	sb	s0,1(a4)
    1aa4:	00178793          	addi	a5,a5,1
    1aa8:	00270713          	addi	a4,a4,2
    1aac:	00168693          	addi	a3,a3,1
    1ab0:	faf310e3          	bne	t1,a5,1a50 <main+0x9ec>
    1ab4:	00160613          	addi	a2,a2,1 # c001 <game_runtime.c.5770da7d+0x23f8>
    1ab8:	014f0f33          	add	t5,t5,s4
    1abc:	001f8f93          	addi	t6,t6,1
    1ac0:	8ccb10e3          	bne	s6,a2,1380 <main+0x31c>
    1ac4:	999ff06f          	j	145c <main+0x3f8>
    1ac8:	01c70023          	sb	t3,0(a4)
    1acc:	01c700a3          	sb	t3,1(a4)
    1ad0:	00178793          	addi	a5,a5,1
    1ad4:	00270713          	addi	a4,a4,2
    1ad8:	00168693          	addi	a3,a3,1
    1adc:	f6f31ae3          	bne	t1,a5,1a50 <main+0x9ec>
    1ae0:	96dff06f          	j	144c <main+0x3e8>
    1ae4:	0b012783          	lw	a5,176(sp)
    1ae8:	f8100737          	lui	a4,0xf8100
    1aec:	03872683          	lw	a3,56(a4) # f8100038 <__freertos_irq_stack_top+0xf80e5ed8>
    1af0:	40f686b3          	sub	a3,a3,a5
    1af4:	fe06cce3          	bltz	a3,1aec <main+0xa88>
    1af8:	0ff0000f          	fence
    1afc:	08472683          	lw	a3,132(a4)
    1b00:	08072703          	lw	a4,128(a4)
    1b04:	5e069c63          	bnez	a3,20fc <main+0x1098>
    1b08:	f8101737          	lui	a4,0xf8101
    1b0c:	00072683          	lw	a3,0(a4) # f8101000 <__freertos_irq_stack_top+0xf80e6ea0>
    1b10:	445357b7          	lui	a5,0x44535
    1b14:	03178793          	addi	a5,a5,49 # 44535031 <__freertos_irq_stack_top+0x4451aed1>
    1b18:	00f68463          	beq	a3,a5,1b20 <main+0xabc>
    1b1c:	6d80106f          	j	31f4 <main+0x2190>
    1b20:	00472683          	lw	a3,4(a4)
    1b24:	000307b7          	lui	a5,0x30
    1b28:	00f68463          	beq	a3,a5,1b30 <main+0xacc>
    1b2c:	6c80106f          	j	31f4 <main+0x2190>
    1b30:	00872783          	lw	a5,8(a4)
    1b34:	0097f793          	andi	a5,a5,9
    1b38:	00078463          	beqz	a5,1b40 <main+0xadc>
    1b3c:	6b80106f          	j	31f4 <main+0x2190>
    1b40:	00c72783          	lw	a5,12(a4)
    1b44:	01072603          	lw	a2,16(a4)
    1b48:	00079463          	bnez	a5,1b50 <main+0xaec>
    1b4c:	6a80106f          	j	31f4 <main+0x2190>
    1b50:	00061463          	bnez	a2,1b58 <main+0xaf4>
    1b54:	6a00106f          	j	31f4 <main+0x2190>
    1b58:	00001837          	lui	a6,0x1
    1b5c:	00179793          	slli	a5,a5,0x1
    1b60:	a0080813          	addi	a6,a6,-1536 # a00 <CUSTOM2+0x9a5>
    1b64:	00f87463          	bgeu	a6,a5,1b6c <main+0xb08>
    1b68:	68c0106f          	j	31f4 <main+0x2190>
    1b6c:	fff60613          	addi	a2,a2,-1
    1b70:	00261693          	slli	a3,a2,0x2
    1b74:	00c68533          	add	a0,a3,a2
    1b78:	01e65593          	srli	a1,a2,0x1e
    1b7c:	ffe00637          	lui	a2,0xffe00
    1b80:	00d536b3          	sltu	a3,a0,a3
    1b84:	fff60613          	addi	a2,a2,-1 # ffdfffff <__freertos_irq_stack_top+0xffde5e9f>
    1b88:	00c78633          	add	a2,a5,a2
    1b8c:	00b686b3          	add	a3,a3,a1
    1b90:	00f637b3          	sltu	a5,a2,a5
    1b94:	00951593          	slli	a1,a0,0x9
    1b98:	00969693          	slli	a3,a3,0x9
    1b9c:	01755513          	srli	a0,a0,0x17
    1ba0:	00d566b3          	or	a3,a0,a3
    1ba4:	00c58633          	add	a2,a1,a2
    1ba8:	40f007b3          	neg	a5,a5
    1bac:	00b635b3          	sltu	a1,a2,a1
    1bb0:	40d787b3          	sub	a5,a5,a3
    1bb4:	00b78463          	beq	a5,a1,1bbc <main+0xb58>
    1bb8:	63c0106f          	j	31f4 <main+0x2190>
    1bbc:	ffc007b7          	lui	a5,0xffc00
    1bc0:	ffe78793          	addi	a5,a5,-2 # ffbffffe <__freertos_irq_stack_top+0xffbe5e9e>
    1bc4:	00c7e463          	bltu	a5,a2,1bcc <main+0xb68>
    1bc8:	62c0106f          	j	31f4 <main+0x2190>
    1bcc:	002007b7          	lui	a5,0x200
    1bd0:	00f72a23          	sw	a5,20(a4)
    1bd4:	004007b7          	lui	a5,0x400
    1bd8:	00f72c23          	sw	a5,24(a4)
    1bdc:	01072e23          	sw	a6,28(a4)
    1be0:	02072023          	sw	zero,32(a4)
    1be4:	0ff0000f          	fence
    1be8:	00100793          	li	a5,1
    1bec:	02f72223          	sw	a5,36(a4)
    1bf0:	0ff0000f          	fence
    1bf4:	f8101637          	lui	a2,0xf8101
    1bf8:	00862783          	lw	a5,8(a2) # f8101008 <__freertos_irq_stack_top+0xf80e6ea8>
    1bfc:	0087f713          	andi	a4,a5,8
    1c00:	fe071ce3          	bnez	a4,1bf8 <main+0xb94>
    1c04:	0107f713          	andi	a4,a5,16
    1c08:	00070463          	beqz	a4,1c10 <main+0xbac>
    1c0c:	5e00106f          	j	31ec <main+0x2188>
    1c10:	0017f313          	andi	t1,a5,1
    1c14:	fe0302e3          	beqz	t1,1bf8 <main+0xb94>
    1c18:	f81007b7          	lui	a5,0xf8100
    1c1c:	00c7a703          	lw	a4,12(a5) # f810000c <__freertos_irq_stack_top+0xf80e5eac>
    1c20:	00177713          	andi	a4,a4,1
    1c24:	00070463          	beqz	a4,1c2c <main+0xbc8>
    1c28:	5bc0106f          	j	31e4 <main+0x2180>
    1c2c:	008006b7          	lui	a3,0x800
    1c30:	04d7a423          	sw	a3,72(a5)
    1c34:	00890737          	lui	a4,0x890
    1c38:	04e7a623          	sw	a4,76(a5)
    1c3c:	0ff0000f          	fence
    1c40:	00c7a703          	lw	a4,12(a5)
    1c44:	00177713          	andi	a4,a4,1
    1c48:	00070463          	beqz	a4,1c50 <main+0xbec>
    1c4c:	5980106f          	j	31e4 <main+0x2180>
    1c50:	00700713          	li	a4,7
    1c54:	0ae7a423          	sw	a4,168(a5)
    1c58:	0ff0000f          	fence
    1c5c:	0047a583          	lw	a1,4(a5)
    1c60:	00050737          	lui	a4,0x50
    1c64:	00e58463          	beq	a1,a4,1c6c <main+0xc08>
    1c68:	57c0106f          	j	31e4 <main+0x2180>
    1c6c:	00c7a703          	lw	a4,12(a5)
    1c70:	00177713          	andi	a4,a4,1
    1c74:	00070463          	beqz	a4,1c7c <main+0xc18>
    1c78:	56c0106f          	j	31e4 <main+0x2180>
    1c7c:	0cd7a823          	sw	a3,208(a5)
    1c80:	00804737          	lui	a4,0x804
    1c84:	0ce7aa23          	sw	a4,212(a5)
    1c88:	04000713          	li	a4,64
    1c8c:	0ce7ac23          	sw	a4,216(a5)
    1c90:	0ff0000f          	fence
    1c94:	f81026b7          	lui	a3,0xf8102
    1c98:	00400713          	li	a4,4
    1c9c:	02e6a223          	sw	a4,36(a3) # f8102024 <__freertos_irq_stack_top+0xf80e7ec4>
    1ca0:	00200713          	li	a4,2
    1ca4:	02e6a423          	sw	a4,40(a3)
    1ca8:	10000513          	li	a0,256
    1cac:	02a6a623          	sw	a0,44(a3)
    1cb0:	0ff0000f          	fence
    1cb4:	00300713          	li	a4,3
    1cb8:	02e6a023          	sw	a4,32(a3)
    1cbc:	0ff0000f          	fence
    1cc0:	00100713          	li	a4,1
    1cc4:	02e6aa23          	sw	a4,52(a3)
    1cc8:	0ff0000f          	fence
    1ccc:	f8b0c5b7          	lui	a1,0xf8b0c
    1cd0:	ff85a403          	lw	s0,-8(a1) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1e98>
    1cd4:	ff85a803          	lw	a6,-8(a1)
    1cd8:	0cf12c23          	sw	a5,216(sp)
    1cdc:	000e17b7          	lui	a5,0xe1
    1ce0:	0cc12e23          	sw	a2,220(sp)
    1ce4:	0ed12023          	sw	a3,224(sp)
    1ce8:	0fd12223          	sw	t4,228(sp)
    1cec:	0e012423          	sw	zero,232(sp)
    1cf0:	0e012623          	sw	zero,236(sp)
    1cf4:	0e012823          	sw	zero,240(sp)
    1cf8:	0e012a23          	sw	zero,244(sp)
    1cfc:	0e012c23          	sw	zero,248(sp)
    1d00:	0e012e23          	sw	zero,252(sp)
    1d04:	10f12023          	sw	a5,256(sp)
    1d08:	10012223          	sw	zero,260(sp)
    1d0c:	10012423          	sw	zero,264(sp)
    1d10:	10012623          	sw	zero,268(sp)
    1d14:	ff85a783          	lw	a5,-8(a1)
    1d18:	00a00737          	lui	a4,0xa00
    1d1c:	465257b7          	lui	a5,0x46525
    1d20:	d3778793          	addi	a5,a5,-713 # 46524d37 <__freertos_irq_stack_top+0x4650abd7>
    1d24:	00f72023          	sw	a5,0(a4) # a00000 <__freertos_irq_stack_top+0x9e5ea0>
    1d28:	000017b7          	lui	a5,0x1
    1d2c:	00a72223          	sw	a0,4(a4)
    1d30:	80078793          	addi	a5,a5,-2048 # 800 <CUSTOM2+0x7a5>
    1d34:	00f72423          	sw	a5,8(a4)
    1d38:	00072623          	sw	zero,12(a4)
    1d3c:	01d72823          	sw	t4,16(a4)
    1d40:	50000793          	li	a5,1280
    1d44:	00f72a23          	sw	a5,20(a4)
    1d48:	2d000793          	li	a5,720
    1d4c:	00f72c23          	sw	a5,24(a4)
    1d50:	06862683          	lw	a3,104(a2)
    1d54:	00c007b7          	lui	a5,0xc00
    1d58:	00b00637          	lui	a2,0xb00
    1d5c:	00d72e23          	sw	a3,28(a4)
    1d60:	494e5737          	lui	a4,0x494e5
    1d64:	03570713          	addi	a4,a4,53 # 494e5035 <__freertos_irq_stack_top+0x494caed5>
    1d68:	00e7a023          	sw	a4,0(a5) # c00000 <__freertos_irq_stack_top+0xbe5ea0>
    1d6c:	01353737          	lui	a4,0x1353
    1d70:	83970713          	addi	a4,a4,-1991 # 1352839 <__freertos_irq_stack_top+0x13386d9>
    1d74:	00e7a223          	sw	a4,4(a5)
    1d78:	00010737          	lui	a4,0x10
    1d7c:	00e7a423          	sw	a4,8(a5)
    1d80:	0007a623          	sw	zero,12(a5)
    1d84:	0007a823          	sw	zero,16(a5)
    1d88:	03c00713          	li	a4,60
    1d8c:	00e7aa23          	sw	a4,20(a5)
    1d90:	04c12703          	lw	a4,76(sp)
    1d94:	20000793          	li	a5,512
    1d98:	000046b7          	lui	a3,0x4
    1d9c:	34f72a23          	sw	a5,852(a4) # 10354 <game_runtime.c.5770da7d+0x674b>
    1da0:	00000793          	li	a5,0
    1da4:	00279713          	slli	a4,a5,0x2
    1da8:	00c70733          	add	a4,a4,a2
    1dac:	00f72023          	sw	a5,0(a4)
    1db0:	00178793          	addi	a5,a5,1
    1db4:	fed798e3          	bne	a5,a3,1da4 <main+0xd40>
    1db8:	03c00793          	li	a5,60
    1dbc:	02fed7b3          	divu	a5,t4,a5
    1dc0:	00000d13          	li	s10,0
    1dc4:	02012823          	sw	zero,48(sp)
    1dc8:	00012c23          	sw	zero,24(sp)
    1dcc:	00012a23          	sw	zero,20(sp)
    1dd0:	00000c93          	li	s9,0
    1dd4:	00012823          	sw	zero,16(sp)
    1dd8:	00000d93          	li	s11,0
    1ddc:	00200a93          	li	s5,2
    1de0:	00200b13          	li	s6,2
    1de4:	07d12e23          	sw	t4,124(sp)
    1de8:	00030993          	mv	s3,t1
    1dec:	000d0913          	mv	s2,s10
    1df0:	04f12823          	sw	a5,80(sp)
    1df4:	fff00793          	li	a5,-1
    1df8:	02f12a23          	sw	a5,52(sp)
    1dfc:	8c818793          	addi	a5,gp,-1848 # 6dd0 <records>
    1e00:	06f12623          	sw	a5,108(sp)
    1e04:	000097b7          	lui	a5,0x9
    1e08:	80078793          	addi	a5,a5,-2048 # 8800 <game_scene.c.c3aa5d54+0x45>
    1e0c:	04f12223          	sw	a5,68(sp)
    1e10:	000127b7          	lui	a5,0x12
    1e14:	04878793          	addi	a5,a5,72 # 12048 <game_runtime.c.5770da7d+0x843f>
    1e18:	06f12c23          	sw	a5,120(sp)
    1e1c:	0d810513          	addi	a0,sp,216
    1e20:	5cc030ef          	jal	ra,53ec <service_frame>
    1e24:	f8b0c7b7          	lui	a5,0xf8b0c
    1e28:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1e98>
    1e2c:	00100493          	li	s1,1
    1e30:	f8102637          	lui	a2,0xf8102
    1e34:	02f12623          	sw	a5,44(sp)
    1e38:	00962623          	sw	s1,12(a2) # f810200c <__freertos_irq_stack_top+0xf80e7eac>
    1e3c:	0ff0000f          	fence
    1e40:	408787b3          	sub	a5,a5,s0
    1e44:	00479713          	slli	a4,a5,0x4
    1e48:	40f706b3          	sub	a3,a4,a5
    1e4c:	00d73733          	sltu	a4,a4,a3
    1e50:	01c7d793          	srli	a5,a5,0x1c
    1e54:	40e787b3          	sub	a5,a5,a4
    1e58:	00279793          	slli	a5,a5,0x2
    1e5c:	00269713          	slli	a4,a3,0x2
    1e60:	01e6d693          	srli	a3,a3,0x1e
    1e64:	01b70db3          	add	s11,a4,s11
    1e68:	00f6e7b3          	or	a5,a3,a5
    1e6c:	00edb733          	sltu	a4,s11,a4
    1e70:	012787b3          	add	a5,a5,s2
    1e74:	00f70433          	add	s0,a4,a5
    1e78:	01062c03          	lw	s8,16(a2)
    1e7c:	07c12903          	lw	s2,124(sp)
    1e80:	01462883          	lw	a7,20(a2)
    1e84:	01012783          	lw	a5,16(sp)
    1e88:	01862803          	lw	a6,24(a2)
    1e8c:	00000693          	li	a3,0
    1e90:	00090613          	mv	a2,s2
    1e94:	0107e7b3          	or	a5,a5,a6
    1e98:	000d8513          	mv	a0,s11
    1e9c:	00040593          	mv	a1,s0
    1ea0:	011d6d33          	or	s10,s10,a7
    1ea4:	00f12823          	sw	a5,16(sp)
    1ea8:	7a5030ef          	jal	ra,5e4c <__udivdi3>
    1eac:	00050793          	mv	a5,a0
    1eb0:	00090613          	mv	a2,s2
    1eb4:	000d8513          	mv	a0,s11
    1eb8:	00040593          	mv	a1,s0
    1ebc:	00000693          	li	a3,0
    1ec0:	00078413          	mv	s0,a5
    1ec4:	440040ef          	jal	ra,6304 <__umoddi3>
    1ec8:	00050d93          	mv	s11,a0
    1ecc:	00058913          	mv	s2,a1
    1ed0:	0084e463          	bltu	s1,s0,1ed8 <main+0xe74>
    1ed4:	3040106f          	j	31d8 <main+0x2174>
    1ed8:	010c7793          	andi	a5,s8,16
    1edc:	60000b93          	li	s7,1536
    1ee0:	00078463          	beqz	a5,1ee8 <main+0xe84>
    1ee4:	20000b93          	li	s7,512
    1ee8:	003c5713          	srli	a4,s8,0x3
    1eec:	002c5793          	srli	a5,s8,0x2
    1ef0:	001c5693          	srli	a3,s8,0x1
    1ef4:	0016f693          	andi	a3,a3,1
    1ef8:	00177713          	andi	a4,a4,1
    1efc:	0017f793          	andi	a5,a5,1
    1f00:	06d12823          	sw	a3,112(sp)
    1f04:	40f707b3          	sub	a5,a4,a5
    1f08:	001c7693          	andi	a3,s8,1
    1f0c:	000d0493          	mv	s1,s10
    1f10:	03612423          	sw	s6,40(sp)
    1f14:	00040d13          	mv	s10,s0
    1f18:	06d12a23          	sw	a3,116(sp)
    1f1c:	04f12023          	sw	a5,64(sp)
    1f20:	00098b13          	mv	s6,s3
    1f24:	09b12023          	sw	s11,128(sp)
    1f28:	09212223          	sw	s2,132(sp)
    1f2c:	0d810513          	addi	a0,sp,216
    1f30:	4bc030ef          	jal	ra,53ec <service_frame>
    1f34:	03012583          	lw	a1,48(sp)
    1f38:	000107b7          	lui	a5,0x10
    1f3c:	00f5e463          	bltu	a1,a5,1f44 <main+0xee0>
    1f40:	3840106f          	j	32c4 <main+0x2260>
    1f44:	00458793          	addi	a5,a1,4
    1f48:	00c00737          	lui	a4,0xc00
    1f4c:	00479693          	slli	a3,a5,0x4
    1f50:	00468793          	addi	a5,a3,4 # 4004 <game_export.constprop.0+0x898>
    1f54:	00d706b3          	add	a3,a4,a3
    1f58:	00b6a023          	sw	a1,0(a3)
    1f5c:	00f70633          	add	a2,a4,a5
    1f60:	00478693          	addi	a3,a5,4 # 10004 <game_runtime.c.5770da7d+0x63fb>
    1f64:	01862023          	sw	s8,0(a2)
    1f68:	00d706b3          	add	a3,a4,a3
    1f6c:	0096a023          	sw	s1,0(a3)
    1f70:	01012683          	lw	a3,16(sp)
    1f74:	00878793          	addi	a5,a5,8
    1f78:	00f707b3          	add	a5,a4,a5
    1f7c:	00d7a023          	sw	a3,0(a5)
    1f80:	0330000f          	fence	rw,rw
    1f84:	00158793          	addi	a5,a1,1
    1f88:	02f12823          	sw	a5,48(sp)
    1f8c:	00f72623          	sw	a5,12(a4) # c0000c <__freertos_irq_stack_top+0xbe5eac>
    1f90:	02412683          	lw	a3,36(sp)
    1f94:	f8b0c737          	lui	a4,0xf8b0c
    1f98:	ff872703          	lw	a4,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1e98>
    1f9c:	0086a783          	lw	a5,8(a3)
    1fa0:	0186a823          	sw	s8,16(a3)
    1fa4:	00e12e23          	sw	a4,28(sp)
    1fa8:	00178793          	addi	a5,a5,1
    1fac:	00f6a423          	sw	a5,8(a3)
    1fb0:	1004f793          	andi	a5,s1,256
    1fb4:	00f12823          	sw	a5,16(sp)
    1fb8:	0426c403          	lbu	s0,66(a3)
    1fbc:	00078463          	beqz	a5,1fc4 <main+0xf60>
    1fc0:	23c0106f          	j	31fc <main+0x2198>
    1fc4:	0804f793          	andi	a5,s1,128
    1fc8:	00079463          	bnez	a5,1fd0 <main+0xf6c>
    1fcc:	3080106f          	j	32d4 <main+0x2270>
    1fd0:	02412703          	lw	a4,36(sp)
    1fd4:	04374783          	lbu	a5,67(a4)
    1fd8:	00078463          	beqz	a5,1fe0 <main+0xf7c>
    1fdc:	2f80106f          	j	32d4 <main+0x2270>
    1fe0:	00144793          	xori	a5,s0,1
    1fe4:	04f70123          	sb	a5,66(a4)
    1fe8:	00100793          	li	a5,1
    1fec:	00f40463          	beq	s0,a5,1ff4 <main+0xf90>
    1ff0:	1dc0106f          	j	31cc <main+0x2168>
    1ff4:	02412703          	lw	a4,36(sp)
    1ff8:	07412683          	lw	a3,116(sp)
    1ffc:	02c72783          	lw	a5,44(a4)
    2000:	02f12c23          	sw	a5,56(sp)
    2004:	03072783          	lw	a5,48(a4)
    2008:	02f12e23          	sw	a5,60(sp)
    200c:	07012783          	lw	a5,112(sp)
    2010:	40d78733          	sub	a4,a5,a3
    2014:	10d79863          	bne	a5,a3,2124 <main+0x10c0>
    2018:	000b8793          	mv	a5,s7
    201c:	02f70733          	mul	a4,a4,a5
    2020:	03812603          	lw	a2,56(sp)
    2024:	0003b6b7          	lui	a3,0x3b
    2028:	00c70733          	add	a4,a4,a2
    202c:	00e6d463          	bge	a3,a4,2034 <main+0xfd0>
    2030:	0003b737          	lui	a4,0x3b
    2034:	000016b7          	lui	a3,0x1
    2038:	00d75463          	bge	a4,a3,2040 <main+0xfdc>
    203c:	00001737          	lui	a4,0x1
    2040:	04012683          	lw	a3,64(sp)
    2044:	02f687b3          	mul	a5,a3,a5
    2048:	02412683          	lw	a3,36(sp)
    204c:	02e6a623          	sw	a4,44(a3) # 102c <init+0x24>
    2050:	03c12683          	lw	a3,60(sp)
    2054:	0002c737          	lui	a4,0x2c
    2058:	00d787b3          	add	a5,a5,a3
    205c:	00f75463          	bge	a4,a5,2064 <main+0x1000>
    2060:	0002c7b7          	lui	a5,0x2c
    2064:	00001737          	lui	a4,0x1
    2068:	00e7d463          	bge	a5,a4,2070 <main+0x100c>
    206c:	000017b7          	lui	a5,0x1
    2070:	02412683          	lw	a3,36(sp)
    2074:	0386d703          	lhu	a4,56(a3)
    2078:	02f6a823          	sw	a5,48(a3)
    207c:	00070663          	beqz	a4,2088 <main+0x1024>
    2080:	fff70713          	addi	a4,a4,-1 # fff <CUSTOM2+0xfa4>
    2084:	02e69c23          	sh	a4,56(a3)
    2088:	0404f493          	andi	s1,s1,64
    208c:	0c048463          	beqz	s1,2154 <main+0x10f0>
    2090:	02412603          	lw	a2,36(sp)
    2094:	04164783          	lbu	a5,65(a2)
    2098:	0a078e63          	beqz	a5,2154 <main+0x10f0>
    209c:	fff78693          	addi	a3,a5,-1 # fff <CUSTOM2+0xfa4>
    20a0:	04d600a3          	sb	a3,65(a2)
    20a4:	07800693          	li	a3,120
    20a8:	03465783          	lhu	a5,52(a2)
    20ac:	03665703          	lhu	a4,54(a2)
    20b0:	01462883          	lw	a7,20(a2)
    20b4:	02d61c23          	sh	a3,56(a2)
    20b8:	00000813          	li	a6,0
    20bc:	00000613          	li	a2,0
    20c0:	00008337          	lui	t1,0x8
    20c4:	06f87e63          	bgeu	a6,a5,2140 <main+0x10dc>
    20c8:	00007537          	lui	a0,0x7
    20cc:	006806b3          	add	a3,a6,t1
    20d0:	11450593          	addi	a1,a0,276 # 7114 <game>
    20d4:	00169693          	slli	a3,a3,0x1
    20d8:	00d586b3          	add	a3,a1,a3
    20dc:	0006df03          	lhu	t5,0(a3)
    20e0:	11450513          	addi	a0,a0,276
    20e4:	005f1593          	slli	a1,t5,0x5
    20e8:	00b505b3          	add	a1,a0,a1
    20ec:	01a5c503          	lbu	a0,26(a1)
    20f0:	14050ae3          	beqz	a0,2a44 <main+0x19e0>
    20f4:	00180813          	addi	a6,a6,1
    20f8:	fcdff06f          	j	20c4 <main+0x1060>
    20fc:	40e787b3          	sub	a5,a5,a4
    2100:	a007c4e3          	bltz	a5,1b08 <main+0xaa4>
    2104:	00100513          	li	a0,1
    2108:	2c0030ef          	jal	ra,53c8 <stop>
    210c:	00088813          	mv	a6,a7
    2110:	28000593          	li	a1,640
    2114:	02000a13          	li	s4,32
    2118:	01400b13          	li	s6,20
    211c:	00c00313          	li	t1,12
    2120:	99cff06f          	j	12bc <main+0x258>
    2124:	04012683          	lw	a3,64(sp)
    2128:	000b8793          	mv	a5,s7
    212c:	ee0688e3          	beqz	a3,201c <main+0xfb8>
    2130:	0b500793          	li	a5,181
    2134:	02fb87b3          	mul	a5,s7,a5
    2138:	4087d793          	srai	a5,a5,0x8
    213c:	ee1ff06f          	j	201c <main+0xfb8>
    2140:	00060a63          	beqz	a2,2154 <main+0x10f0>
    2144:	02412683          	lw	a3,36(sp)
    2148:	02e69b23          	sh	a4,54(a3)
    214c:	02f69a23          	sh	a5,52(a3)
    2150:	0116aa23          	sw	a7,20(a3)
    2154:	02412683          	lw	a3,36(sp)
    2158:	f8b0c737          	lui	a4,0xf8b0c
    215c:	ff872483          	lw	s1,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1e98>
    2160:	03e6d783          	lhu	a5,62(a3)
    2164:	00c6aa03          	lw	s4,12(a3)
    2168:	0446d983          	lhu	s3,68(a3)
    216c:	140784e3          	beqz	a5,2ab4 <main+0x1a50>
    2170:	fff78793          	addi	a5,a5,-1
    2174:	01079793          	slli	a5,a5,0x10
    2178:	0107d793          	srli	a5,a5,0x10
    217c:	02f69f23          	sh	a5,62(a3)
    2180:	00079663          	bnez	a5,218c <main+0x1128>
    2184:	02800793          	li	a5,40
    2188:	02f69e23          	sh	a5,60(a3)
    218c:	02412683          	lw	a3,36(sp)
    2190:	020c7713          	andi	a4,s8,32
    2194:	03a6d783          	lhu	a5,58(a3)
    2198:	24078663          	beqz	a5,23e4 <main+0x1380>
    219c:	fff78793          	addi	a5,a5,-1
    21a0:	01079793          	slli	a5,a5,0x10
    21a4:	0107d793          	srli	a5,a5,0x10
    21a8:	02f69d23          	sh	a5,58(a3)
    21ac:	00070463          	beqz	a4,21b4 <main+0x1150>
    21b0:	22078c63          	beqz	a5,23e8 <main+0x1384>
    21b4:	02412683          	lw	a3,36(sp)
    21b8:	f8b0c7b7          	lui	a5,0xf8b0c
    21bc:	ff87a703          	lw	a4,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1e98>
    21c0:	ff87a583          	lw	a1,-8(a5)
    21c4:	02c6a783          	lw	a5,44(a3)
    21c8:	0146ad83          	lw	s11,20(a3)
    21cc:	03c6d803          	lhu	a6,60(a3)
    21d0:	06f12023          	sw	a5,96(sp)
    21d4:	0306a783          	lw	a5,48(a3)
    21d8:	0386d303          	lhu	t1,56(a3)
    21dc:	0346d883          	lhu	a7,52(a3)
    21e0:	06f12223          	sw	a5,100(sp)
    21e4:	0466c783          	lbu	a5,70(a3)
    21e8:	0366de03          	lhu	t3,54(a3)
    21ec:	00000e93          	li	t4,0
    21f0:	409704b3          	sub	s1,a4,s1
    21f4:	00000613          	li	a2,0
    21f8:	00000393          	li	t2,0
    21fc:	00000f13          	li	t5,0
    2200:	09a12823          	sw	s10,144(sp)
    2204:	09612a23          	sw	s6,148(sp)
    2208:	09812e23          	sw	s8,156(sp)
    220c:	000e8b13          	mv	s6,t4
    2210:	0b712223          	sw	s7,164(sp)
    2214:	000d8e93          	mv	t4,s11
    2218:	06f12423          	sw	a5,104(sp)
    221c:	00000993          	li	s3,0
    2220:	000082b7          	lui	t0,0x8
    2224:	00040fb7          	lui	t6,0x40
    2228:	000f0913          	mv	s2,t5
    222c:	08812423          	sw	s0,136(sp)
    2230:	09512623          	sw	s5,140(sp)
    2234:	00088d13          	mv	s10,a7
    2238:	04c12423          	sw	a2,72(sp)
    223c:	08912c23          	sw	s1,152(sp)
    2240:	00030c13          	mv	s8,t1
    2244:	0ab12023          	sw	a1,160(sp)
    2248:	00080d93          	mv	s11,a6
    224c:	00038b93          	mv	s7,t2
    2250:	3dab7263          	bgeu	s6,s10,2614 <main+0x15b0>
    2254:	00007737          	lui	a4,0x7
    2258:	005b07b3          	add	a5,s6,t0
    225c:	11470693          	addi	a3,a4,276 # 7114 <game>
    2260:	00179793          	slli	a5,a5,0x1
    2264:	00f687b3          	add	a5,a3,a5
    2268:	0007d783          	lhu	a5,0(a5)
    226c:	00100693          	li	a3,1
    2270:	00579a13          	slli	s4,a5,0x5
    2274:	04f12c23          	sw	a5,88(sp)
    2278:	11470793          	addi	a5,a4,276
    227c:	014787b3          	add	a5,a5,s4
    2280:	01c7c703          	lbu	a4,28(a5)
    2284:	0007a503          	lw	a0,0(a5)
    2288:	0047a583          	lw	a1,4(a5)
    228c:	04e12e23          	sw	a4,92(sp)
    2290:	34d70e63          	beq	a4,a3,25ec <main+0x1588>
    2294:	000077b7          	lui	a5,0x7
    2298:	11478793          	addi	a5,a5,276 # 7114 <game>
    229c:	014787b3          	add	a5,a5,s4
    22a0:	0167d703          	lhu	a4,22(a5)
    22a4:	0087a483          	lw	s1,8(a5)
    22a8:	00c7a403          	lw	s0,12(a5)
    22ac:	01a7c683          	lbu	a3,26(a5)
    22b0:	009504b3          	add	s1,a0,s1
    22b4:	00858433          	add	s0,a1,s0
    22b8:	00170713          	addi	a4,a4,1
    22bc:	0097a023          	sw	s1,0(a5)
    22c0:	0087a223          	sw	s0,4(a5)
    22c4:	00e79b23          	sh	a4,22(a5)
    22c8:	000027b7          	lui	a5,0x2
    22cc:	00f48ab3          	add	s5,s1,a5
    22d0:	16069c63          	bnez	a3,2448 <main+0x13e4>
    22d4:	03c12803          	lw	a6,60(sp)
    22d8:	06412683          	lw	a3,100(sp)
    22dc:	06012603          	lw	a2,96(sp)
    22e0:	410585b3          	sub	a1,a1,a6
    22e4:	03812803          	lw	a6,56(sp)
    22e8:	80078793          	addi	a5,a5,-2048 # 1800 <main+0x79c>
    22ec:	70000713          	li	a4,1792
    22f0:	40d406b3          	sub	a3,s0,a3
    22f4:	40c48633          	sub	a2,s1,a2
    22f8:	41050533          	sub	a0,a0,a6
    22fc:	0bd12623          	sw	t4,172(sp)
    2300:	0bc12423          	sw	t3,168(sp)
    2304:	234010ef          	jal	ra,3538 <game_sweep>
    2308:	00157713          	andi	a4,a0,1
    230c:	0a812e03          	lw	t3,168(sp)
    2310:	0ac12e83          	lw	t4,172(sp)
    2314:	00050793          	mv	a5,a0
    2318:	000082b7          	lui	t0,0x8
    231c:	00040fb7          	lui	t6,0x40
    2320:	10070263          	beqz	a4,2424 <main+0x13c0>
    2324:	100c1063          	bnez	s8,2424 <main+0x13c0>
    2328:	06812703          	lw	a4,104(sp)
    232c:	0e071c63          	bnez	a4,2424 <main+0x13c0>
    2330:	02412683          	lw	a3,36(sp)
    2334:	0406c783          	lbu	a5,64(a3)
    2338:	0246a703          	lw	a4,36(a3)
    233c:	fff78793          	addi	a5,a5,-1
    2340:	00170713          	addi	a4,a4,1
    2344:	0ff7f793          	zext.b	a5,a5
    2348:	02e6a223          	sw	a4,36(a3)
    234c:	04f68023          	sb	a5,64(a3)
    2350:	0c079863          	bnez	a5,2420 <main+0x13bc>
    2354:	00100793          	li	a5,1
    2358:	04f681a3          	sb	a5,67(a3)
    235c:	00100913          	li	s2,1
    2360:	07800c13          	li	s8,120
    2364:	fffd0893          	addi	a7,s10,-1
    2368:	01089d13          	slli	s10,a7,0x10
    236c:	010d5d13          	srli	s10,s10,0x10
    2370:	000075b7          	lui	a1,0x7
    2374:	005d07b3          	add	a5,s10,t0
    2378:	11458713          	addi	a4,a1,276 # 7114 <game>
    237c:	00179793          	slli	a5,a5,0x1
    2380:	00f707b3          	add	a5,a4,a5
    2384:	0007d603          	lhu	a2,0(a5)
    2388:	04412783          	lw	a5,68(sp)
    238c:	11458513          	addi	a0,a1,276
    2390:	11458593          	addi	a1,a1,276
    2394:	00fe0733          	add	a4,t3,a5
    2398:	005b07b3          	add	a5,s6,t0
    239c:	00179793          	slli	a5,a5,0x1
    23a0:	00f507b3          	add	a5,a0,a5
    23a4:	00c79023          	sh	a2,0(a5)
    23a8:	05812783          	lw	a5,88(sp)
    23ac:	00171713          	slli	a4,a4,0x1
    23b0:	00561693          	slli	a3,a2,0x5
    23b4:	001e0e13          	addi	t3,t3,1 # 850001 <__freertos_irq_stack_top+0x835ea1>
    23b8:	00e58733          	add	a4,a1,a4
    23bc:	00d506b3          	add	a3,a0,a3
    23c0:	01450a33          	add	s4,a0,s4
    23c4:	00f71023          	sh	a5,0(a4)
    23c8:	010e1e13          	slli	t3,t3,0x10
    23cc:	00100793          	li	a5,1
    23d0:	01669c23          	sh	s6,24(a3)
    23d4:	000a0f23          	sb	zero,30(s4)
    23d8:	010e5e13          	srli	t3,t3,0x10
    23dc:	04f12423          	sw	a5,72(sp)
    23e0:	e71ff06f          	j	2250 <main+0x11ec>
    23e4:	dc0708e3          	beqz	a4,21b4 <main+0x1150>
    23e8:	02412903          	lw	s2,36(sp)
    23ec:	fffff5b7          	lui	a1,0xfffff
    23f0:	00100793          	li	a5,1
    23f4:	03092883          	lw	a7,48(s2) # 800030 <__freertos_irq_stack_top+0x7e5ed0>
    23f8:	02c92503          	lw	a0,44(s2)
    23fc:	40058693          	addi	a3,a1,1024 # fffff400 <__freertos_irq_stack_top+0xfffe52a0>
    2400:	00000813          	li	a6,0
    2404:	05a00713          	li	a4,90
    2408:	00000613          	li	a2,0
    240c:	011585b3          	add	a1,a1,a7
    2410:	385020ef          	jal	ra,4f94 <game_spawn.constprop.0.isra.0>
    2414:	00600793          	li	a5,6
    2418:	02f91d23          	sh	a5,58(s2)
    241c:	d99ff06f          	j	21b4 <main+0x1150>
    2420:	f3dff06f          	j	235c <main+0x12f8>
    2424:	0037f793          	andi	a5,a5,3
    2428:	00200713          	li	a4,2
    242c:	16e78863          	beq	a5,a4,259c <main+0x1538>
    2430:	0b5ff463          	bgeu	t6,s5,24d8 <main+0x1474>
    2434:	000107b7          	lui	a5,0x10
    2438:	00f484b3          	add	s1,s1,a5
    243c:	0005c7b7          	lui	a5,0x5c
    2440:	0697ea63          	bltu	a5,s1,24b4 <main+0x1450>
    2444:	0600006f          	j	24a4 <main+0x1440>
    2448:	fe0d84e3          	beqz	s11,2430 <main+0x13cc>
    244c:	00002737          	lui	a4,0x2
    2450:	ffffa837          	lui	a6,0xffffa
    2454:	fffe28b7          	lui	a7,0xfffe2
    2458:	f0070793          	addi	a5,a4,-256 # 1f00 <main+0xe9c>
    245c:	00078713          	mv	a4,a5
    2460:	010406b3          	add	a3,s0,a6
    2464:	01148633          	add	a2,s1,a7
    2468:	010585b3          	add	a1,a1,a6
    246c:	01150533          	add	a0,a0,a7
    2470:	0bd12623          	sw	t4,172(sp)
    2474:	0bc12423          	sw	t3,168(sp)
    2478:	0c0010ef          	jal	ra,3538 <game_sweep>
    247c:	0a812e03          	lw	t3,168(sp)
    2480:	0ac12e83          	lw	t4,172(sp)
    2484:	000082b7          	lui	t0,0x8
    2488:	00040fb7          	lui	t6,0x40
    248c:	0c051463          	bnez	a0,2554 <main+0x14f0>
    2490:	055ff463          	bgeu	t6,s5,24d8 <main+0x1474>
    2494:	000107b7          	lui	a5,0x10
    2498:	00f487b3          	add	a5,s1,a5
    249c:	0005c737          	lui	a4,0x5c
    24a0:	00f76a63          	bltu	a4,a5,24b4 <main+0x1450>
    24a4:	ffff07b7          	lui	a5,0xffff0
    24a8:	00f44663          	blt	s0,a5,24b4 <main+0x1450>
    24ac:	0003d7b7          	lui	a5,0x3d
    24b0:	0287dc63          	bge	a5,s0,24e8 <main+0x1484>
    24b4:	000077b7          	lui	a5,0x7
    24b8:	11478793          	addi	a5,a5,276 # 7114 <game>
    24bc:	01478733          	add	a4,a5,s4
    24c0:	01475783          	lhu	a5,20(a4) # 5c014 <__freertos_irq_stack_top+0x41eb4>
    24c4:	fff78793          	addi	a5,a5,-1
    24c8:	00f71a23          	sh	a5,20(a4)
    24cc:	e99ff06f          	j	2364 <main+0x1300>
    24d0:	000407b7          	lui	a5,0x40
    24d4:	f757e0e3          	bltu	a5,s5,2434 <main+0x13d0>
    24d8:	ffffe7b7          	lui	a5,0xffffe
    24dc:	04f45263          	bge	s0,a5,2520 <main+0x14bc>
    24e0:	ffff07b7          	lui	a5,0xffff0
    24e4:	fcf448e3          	blt	s0,a5,24b4 <main+0x1450>
    24e8:	000077b7          	lui	a5,0x7
    24ec:	11478793          	addi	a5,a5,276 # 7114 <game>
    24f0:	01478733          	add	a4,a5,s4
    24f4:	01475783          	lhu	a5,20(a4)
    24f8:	fff78793          	addi	a5,a5,-1
    24fc:	01079793          	slli	a5,a5,0x10
    2500:	0107d793          	srli	a5,a5,0x10
    2504:	00f71a23          	sh	a5,20(a4)
    2508:	e4078ee3          	beqz	a5,2364 <main+0x1300>
    250c:	05c12783          	lw	a5,92(sp)
    2510:	e4078ae3          	beqz	a5,2364 <main+0x1300>
    2514:	001b0b13          	addi	s6,s6,1
    2518:	d39ff06f          	j	2250 <main+0x11ec>
    251c:	00100993          	li	s3,1
    2520:	0002f7b7          	lui	a5,0x2f
    2524:	f887c4e3          	blt	a5,s0,24ac <main+0x1448>
    2528:	000077b7          	lui	a5,0x7
    252c:	11478793          	addi	a5,a5,276 # 7114 <game>
    2530:	01478733          	add	a4,a5,s4
    2534:	01475783          	lhu	a5,20(a4)
    2538:	fff78793          	addi	a5,a5,-1
    253c:	01079793          	slli	a5,a5,0x10
    2540:	0107d793          	srli	a5,a5,0x10
    2544:	00f71a23          	sh	a5,20(a4)
    2548:	e0078ee3          	beqz	a5,2364 <main+0x1300>
    254c:	001b0b13          	addi	s6,s6,1
    2550:	d01ff06f          	j	2250 <main+0x11ec>
    2554:	fffd8813          	addi	a6,s11,-1
    2558:	01081d93          	slli	s11,a6,0x10
    255c:	010ddd93          	srli	s11,s11,0x10
    2560:	000d8a63          	beqz	s11,2574 <main+0x1510>
    2564:	064e8e93          	addi	t4,t4,100
    2568:	00100b93          	li	s7,1
    256c:	00100993          	li	s3,1
    2570:	df5ff06f          	j	2364 <main+0x1300>
    2574:	02412683          	lw	a3,36(sp)
    2578:	0b400713          	li	a4,180
    257c:	44ce8e93          	addi	t4,t4,1100
    2580:	0286a783          	lw	a5,40(a3)
    2584:	02e69f23          	sh	a4,62(a3)
    2588:	00100b93          	li	s7,1
    258c:	00178793          	addi	a5,a5,1
    2590:	02f6a423          	sw	a5,40(a3)
    2594:	00100993          	li	s3,1
    2598:	dcdff06f          	j	2364 <main+0x1300>
    259c:	000077b7          	lui	a5,0x7
    25a0:	11478793          	addi	a5,a5,276 # 7114 <game>
    25a4:	01478733          	add	a4,a5,s4
    25a8:	01d74783          	lbu	a5,29(a4)
    25ac:	f20792e3          	bnez	a5,24d0 <main+0x146c>
    25b0:	02412603          	lw	a2,36(sp)
    25b4:	00100693          	li	a3,1
    25b8:	00d70ea3          	sb	a3,29(a4)
    25bc:	01862783          	lw	a5,24(a2)
    25c0:	00ae8e93          	addi	t4,t4,10
    25c4:	00178793          	addi	a5,a5,1
    25c8:	00f62c23          	sw	a5,24(a2)
    25cc:	000407b7          	lui	a5,0x40
    25d0:	4557ee63          	bltu	a5,s5,2a2c <main+0x19c8>
    25d4:	ffffe7b7          	lui	a5,0xffffe
    25d8:	f4f452e3          	bge	s0,a5,251c <main+0x14b8>
    25dc:	ffff07b7          	lui	a5,0xffff0
    25e0:	00100993          	li	s3,1
    25e4:	ecf448e3          	blt	s0,a5,24b4 <main+0x1450>
    25e8:	f01ff06f          	j	24e8 <main+0x1484>
    25ec:	0167d703          	lhu	a4,22(a5) # ffff0016 <__freertos_irq_stack_top+0xfffd5eb6>
    25f0:	01e00693          	li	a3,30
    25f4:	cad710e3          	bne	a4,a3,2294 <main+0x1230>
    25f8:	00c7a703          	lw	a4,12(a5)
    25fc:	0087a683          	lw	a3,8(a5)
    2600:	40e00733          	neg	a4,a4
    2604:	40d006b3          	neg	a3,a3
    2608:	00d7a423          	sw	a3,8(a5)
    260c:	00e7a623          	sw	a4,12(a5)
    2610:	c85ff06f          	j	2294 <main+0x1230>
    2614:	04812603          	lw	a2,72(sp)
    2618:	000b8393          	mv	t2,s7
    261c:	000c0313          	mv	t1,s8
    2620:	000d8813          	mv	a6,s11
    2624:	000d0893          	mv	a7,s10
    2628:	08812403          	lw	s0,136(sp)
    262c:	08c12a83          	lw	s5,140(sp)
    2630:	09412b03          	lw	s6,148(sp)
    2634:	09012d03          	lw	s10,144(sp)
    2638:	09812483          	lw	s1,152(sp)
    263c:	09c12c03          	lw	s8,156(sp)
    2640:	0a012583          	lw	a1,160(sp)
    2644:	0a412b83          	lw	s7,164(sp)
    2648:	00090f13          	mv	t5,s2
    264c:	000e8d93          	mv	s11,t4
    2650:	00060863          	beqz	a2,2660 <main+0x15fc>
    2654:	02412783          	lw	a5,36(sp)
    2658:	03c79b23          	sh	t3,54(a5)
    265c:	03179a23          	sh	a7,52(a5)
    2660:	00038663          	beqz	t2,266c <main+0x1608>
    2664:	02412783          	lw	a5,36(sp)
    2668:	03079e23          	sh	a6,60(a5)
    266c:	00098663          	beqz	s3,2678 <main+0x1614>
    2670:	02412783          	lw	a5,36(sp)
    2674:	01b7aa23          	sw	s11,20(a5)
    2678:	000f0663          	beqz	t5,2684 <main+0x1620>
    267c:	02412783          	lw	a5,36(sp)
    2680:	02679c23          	sh	t1,56(a5)
    2684:	02412683          	lw	a3,36(sp)
    2688:	f8b0c7b7          	lui	a5,0xf8b0c
    268c:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1e98>
    2690:	00c6a703          	lw	a4,12(a3)
    2694:	40b787b3          	sub	a5,a5,a1
    2698:	00170713          	addi	a4,a4,1
    269c:	00e6a623          	sw	a4,12(a3)
    26a0:	f8b0c6b7          	lui	a3,0xf8b0c
    26a4:	ff86a703          	lw	a4,-8(a3) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1e98>
    26a8:	01c12583          	lw	a1,28(sp)
    26ac:	02412603          	lw	a2,36(sp)
    26b0:	ff86a683          	lw	a3,-8(a3)
    26b4:	40b70733          	sub	a4,a4,a1
    26b8:	00ec8733          	add	a4,s9,a4
    26bc:	00070c93          	mv	s9,a4
    26c0:	01412703          	lw	a4,20(sp)
    26c4:	04264603          	lbu	a2,66(a2)
    26c8:	00970733          	add	a4,a4,s1
    26cc:	00e12a23          	sw	a4,20(sp)
    26d0:	01812703          	lw	a4,24(sp)
    26d4:	00f707b3          	add	a5,a4,a5
    26d8:	00f12c23          	sw	a5,24(sp)
    26dc:	2e8600e3          	beq	a2,s0,31bc <main+0x2158>
    26e0:	000b0993          	mv	s3,s6
    26e4:	02812b03          	lw	s6,40(sp)
    26e8:	04c12783          	lw	a5,76(sp)
    26ec:	02d12623          	sw	a3,44(sp)
    26f0:	00012823          	sw	zero,16(sp)
    26f4:	3e07a023          	sw	zero,992(a5)
    26f8:	00000d13          	li	s10,0
    26fc:	00000d93          	li	s11,0
    2700:	00000913          	li	s2,0
    2704:	0d810513          	addi	a0,sp,216
    2708:	4e5020ef          	jal	ra,53ec <service_frame>
    270c:	02412783          	lw	a5,36(sp)
    2710:	03412703          	lw	a4,52(sp)
    2714:	00c7a783          	lw	a5,12(a5)
    2718:	28e784e3          	beq	a5,a4,31a0 <main+0x213c>
    271c:	10c12783          	lw	a5,268(sp)
    2720:	220792e3          	bnez	a5,3144 <main+0x20e0>
    2724:	0ec12783          	lw	a5,236(sp)
    2728:	260786e3          	beqz	a5,3194 <main+0x2130>
    272c:	0e812403          	lw	s0,232(sp)
    2730:	00144413          	xori	s0,s0,1
    2734:	06c12783          	lw	a5,108(sp)
    2738:	00841a13          	slli	s4,s0,0x8
    273c:	10812423          	sw	s0,264(sp)
    2740:	014787b3          	add	a5,a5,s4
    2744:	10078713          	addi	a4,a5,256
    2748:	0007a023          	sw	zero,0(a5)
    274c:	00478793          	addi	a5,a5,4
    2750:	fef71ce3          	bne	a4,a5,2748 <main+0x16e4>
    2754:	03000813          	li	a6,48
    2758:	03040833          	mul	a6,s0,a6
    275c:	f8b0c7b7          	lui	a5,0xf8b0c
    2760:	ff87ab83          	lw	s7,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1e98>
    2764:	04c12783          	lw	a5,76(sp)
    2768:	00001c37          	lui	s8,0x1
    276c:	f810cab7          	lui	s5,0xf810c
    2770:	872c0693          	addi	a3,s8,-1934 # 872 <CUSTOM2+0x817>
    2774:	750a8513          	addi	a0,s5,1872 # f810c750 <__freertos_irq_stack_top+0xf80f25f0>
    2778:	01078833          	add	a6,a5,a6
    277c:	38882783          	lw	a5,904(a6) # ffffa388 <__freertos_irq_stack_top+0xfffe0228>
    2780:	39882703          	lw	a4,920(a6)
    2784:	38c82603          	lw	a2,908(a6)
    2788:	00078593          	mv	a1,a5
    278c:	00f12e23          	sw	a5,28(sp)
    2790:	39c82783          	lw	a5,924(a6)
    2794:	39082483          	lw	s1,912(a6)
    2798:	748020ef          	jal	ra,4ee0 <engine_tiles_begin.constprop.0>
    279c:	1e0518e3          	bnez	a0,318c <main+0x2128>
    27a0:	01c12503          	lw	a0,28(sp)
    27a4:	750a8613          	addi	a2,s5,1872
    27a8:	00048593          	mv	a1,s1
    27ac:	7c1000ef          	jal	ra,376c <game_export.constprop.0>
    27b0:	1c054ae3          	bltz	a0,3184 <main+0x2120>
    27b4:	02412783          	lw	a5,36(sp)
    27b8:	04c12583          	lw	a1,76(sp)
    27bc:	00050a93          	mv	s5,a0
    27c0:	0347d703          	lhu	a4,52(a5)
    27c4:	0447d603          	lhu	a2,68(a5)
    27c8:	014587b3          	add	a5,a1,s4
    27cc:	34e5aa23          	sw	a4,852(a1)
    27d0:	18e7a423          	sw	a4,392(a5)
    27d4:	18c7a623          	sw	a2,396(a5)
    27d8:	1a0486e3          	beqz	s1,3184 <main+0x2120>
    27dc:	872c0c13          	addi	s8,s8,-1934
    27e0:	1aac42e3          	blt	s8,a0,3184 <main+0x2120>
    27e4:	40ac0c33          	sub	s8,s8,a0
    27e8:	04100793          	li	a5,65
    27ec:	1987fce3          	bgeu	a5,s8,3184 <main+0x2120>
    27f0:	00058793          	mv	a5,a1
    27f4:	3487a503          	lw	a0,840(a5)
    27f8:	3507a603          	lw	a2,848(a5)
    27fc:	3587a683          	lw	a3,856(a5)
    2800:	35c7a783          	lw	a5,860(a5)
    2804:	34c5a583          	lw	a1,844(a1)
    2808:	0ca12023          	sw	a0,192(sp)
    280c:	0cf12a23          	sw	a5,212(sp)
    2810:	02012783          	lw	a5,32(sp)
    2814:	0ce12623          	sw	a4,204(sp)
    2818:	05412503          	lw	a0,84(sp)
    281c:	00010737          	lui	a4,0x10
    2820:	fff70713          	addi	a4,a4,-1 # ffff <game_runtime.c.5770da7d+0x63f6>
    2824:	0cb12223          	sw	a1,196(sp)
    2828:	0cc12423          	sw	a2,200(sp)
    282c:	24478593          	addi	a1,a5,580
    2830:	0cd12823          	sw	a3,208(sp)
    2834:	0c010893          	addi	a7,sp,192
    2838:	f810c7b7          	lui	a5,0xf810c
    283c:	fff00b13          	li	s6,-1
    2840:	02e12c23          	sw	a4,56(sp)
    2844:	00040c13          	mv	s8,s0
    2848:	0005ae83          	lw	t4,0(a1)
    284c:	004a9313          	slli	t1,s5,0x4
    2850:	fe0006b7          	lui	a3,0xfe000
    2854:	00648733          	add	a4,s1,t1
    2858:	00da86b3          	add	a3,s5,a3
    285c:	0ff00613          	li	a2,255
    2860:	00c71323          	sh	a2,6(a4)
    2864:	01572423          	sw	s5,8(a4)
    2868:	00d72623          	sw	a3,12(a4)
    286c:	7907a683          	lw	a3,1936(a5) # f810c790 <__freertos_irq_stack_top+0xf80f2630>
    2870:	010e9613          	slli	a2,t4,0x10
    2874:	41065613          	srai	a2,a2,0x10
    2878:	3e800813          	li	a6,1000
    287c:	01071023          	sh	a6,0(a4)
    2880:	00c71123          	sh	a2,2(a4)
    2884:	00a71223          	sh	a0,4(a4)
    2888:	42069863          	bnez	a3,2cb8 <main+0x1c54>
    288c:	7807af03          	lw	t5,1920(a5)
    2890:	7787a683          	lw	a3,1912(a5)
    2894:	68df7e63          	bgeu	t5,a3,2f30 <main+0x1ecc>
    2898:	000f0663          	beqz	t5,28a4 <main+0x1840>
    289c:	7847a703          	lw	a4,1924(a5)
    28a0:	68eae863          	bltu	s5,a4,2f30 <main+0x1ecc>
    28a4:	7647a803          	lw	a6,1892(a5)
    28a8:	7507a683          	lw	a3,1872(a5)
    28ac:	7687a383          	lw	t2,1896(a5)
    28b0:	76c7a283          	lw	t0,1900(a5)
    28b4:	67057e63          	bgeu	a0,a6,2f30 <main+0x1ecc>
    28b8:	00551713          	slli	a4,a0,0x5
    28bc:	00e686b3          	add	a3,a3,a4
    28c0:	0086d703          	lhu	a4,8(a3) # fe000008 <__freertos_irq_stack_top+0xfdfe5ea8>
    28c4:	66070663          	beqz	a4,2f30 <main+0x1ecc>
    28c8:	00a6de03          	lhu	t3,10(a3)
    28cc:	660e0263          	beqz	t3,2f30 <main+0x1ecc>
    28d0:	00e6c803          	lbu	a6,14(a3)
    28d4:	00300f93          	li	t6,3
    28d8:	650fec63          	bltu	t6,a6,2f30 <main+0x1ecc>
    28dc:	0006af83          	lw	t6,0(a3)
    28e0:	07ffff93          	andi	t6,t6,127
    28e4:	640f9663          	bnez	t6,2f30 <main+0x1ecc>
    28e8:	0046af83          	lw	t6,4(a3)
    28ec:	00fff093          	andi	ra,t6,15
    28f0:	64009063          	bnez	ra,2f30 <main+0x1ecc>
    28f4:	00171093          	slli	ra,a4,0x1
    28f8:	621fec63          	bltu	t6,ra,2f30 <main+0x1ecc>
    28fc:	0146af83          	lw	t6,20(a3)
    2900:	620f9863          	bnez	t6,2f30 <main+0x1ecc>
    2904:	0186af83          	lw	t6,24(a3)
    2908:	620f9463          	bnez	t6,2f30 <main+0x1ecc>
    290c:	01c6af83          	lw	t6,28(a3)
    2910:	620f9063          	bnez	t6,2f30 <main+0x1ecc>
    2914:	3e870713          	addi	a4,a4,1000
    2918:	00e3d463          	bge	t2,a4,2920 <main+0x18bc>
    291c:	00038713          	mv	a4,t2
    2920:	3e800f93          	li	t6,1000
    2924:	36efdc63          	bge	t6,a4,2c9c <main+0x1c38>
    2928:	00060f93          	mv	t6,a2
    292c:	00065463          	bgez	a2,2934 <main+0x18d0>
    2930:	00000f93          	li	t6,0
    2934:	00ce0e33          	add	t3,t3,a2
    2938:	01c2d463          	bge	t0,t3,2940 <main+0x18dc>
    293c:	00028e13          	mv	t3,t0
    2940:	35cfde63          	bge	t6,t3,2c9c <main+0x1c38>
    2944:	41fe02b3          	sub	t0,t3,t6
    2948:	c1870613          	addi	a2,a4,-1000
    294c:	02560633          	mul	a2,a2,t0
    2950:	f810c2b7          	lui	t0,0xf810c
    2954:	78c2a283          	lw	t0,1932(t0) # f810c78c <__freertos_irq_stack_top+0xf80f262c>
    2958:	00c28633          	add	a2,t0,a2
    295c:	00567463          	bgeu	a2,t0,2964 <main+0x1900>
    2960:	fff00613          	li	a2,-1
    2964:	78c7a623          	sw	a2,1932(a5)
    2968:	00287813          	andi	a6,a6,2
    296c:	00f6c683          	lbu	a3,15(a3)
    2970:	00080463          	beqz	a6,2978 <main+0x1914>
    2974:	32068463          	beqz	a3,2c9c <main+0x1c38>
    2978:	006fd613          	srli	a2,t6,0x6
    297c:	fffe0693          	addi	a3,t3,-1
    2980:	fff70713          	addi	a4,a4,-1
    2984:	00100813          	li	a6,1
    2988:	00675713          	srli	a4,a4,0x6
    298c:	0066d693          	srli	a3,a3,0x6
    2990:	40c80833          	sub	a6,a6,a2
    2994:	ff270e13          	addi	t3,a4,-14
    2998:	00d80833          	add	a6,a6,a3
    299c:	03c80833          	mul	a6,a6,t3
    29a0:	7607ae03          	lw	t3,1888(a5)
    29a4:	001f0f93          	addi	t6,t5,1
    29a8:	003f1f13          	slli	t5,t5,0x3
    29ac:	01ee0e33          	add	t3,t3,t5
    29b0:	79f7a023          	sw	t6,1920(a5)
    29b4:	7957a223          	sw	s5,1924(a5)
    29b8:	016e2023          	sw	s6,0(t3)
    29bc:	7887af83          	lw	t6,1928(a5)
    29c0:	77c7af03          	lw	t5,1916(a5)
    29c4:	75078293          	addi	t0,a5,1872
    29c8:	41ff0f33          	sub	t5,t5,t6
    29cc:	570f6a63          	bltu	t5,a6,2f40 <main+0x1edc>
    29d0:	01f80fb3          	add	t6,a6,t6
    29d4:	01071f13          	slli	t5,a4,0x10
    29d8:	01069813          	slli	a6,a3,0x10
    29dc:	03f2ac23          	sw	t6,56(t0)
    29e0:	00ff6f13          	ori	t5,t5,15
    29e4:	00c86833          	or	a6,a6,a2
    29e8:	01ee2023          	sw	t5,0(t3)
    29ec:	010e2223          	sw	a6,4(t3)
    29f0:	2cc6e463          	bltu	a3,a2,2cb8 <main+0x1c54>
    29f4:	75c7af83          	lw	t6,1884(a5)
    29f8:	00f00e13          	li	t3,15
    29fc:	7707a803          	lw	a6,1904(a5)
    2a00:	03060833          	mul	a6,a2,a6
    2a04:	01c80833          	add	a6,a6,t3
    2a08:	00281813          	slli	a6,a6,0x2
    2a0c:	010f8833          	add	a6,t6,a6
    2a10:	00082f03          	lw	t5,0(a6)
    2a14:	001e0e13          	addi	t3,t3,1
    2a18:	001f0f13          	addi	t5,t5,1
    2a1c:	01e82023          	sw	t5,0(a6)
    2a20:	fdc77ee3          	bgeu	a4,t3,29fc <main+0x1998>
    2a24:	00160613          	addi	a2,a2,1
    2a28:	fc9ff06f          	j	29f0 <main+0x198c>
    2a2c:	000107b7          	lui	a5,0x10
    2a30:	00f487b3          	add	a5,s1,a5
    2a34:	0005c737          	lui	a4,0x5c
    2a38:	00100993          	li	s3,1
    2a3c:	a6f76ce3          	bltu	a4,a5,24b4 <main+0x1450>
    2a40:	a65ff06f          	j	24a4 <main+0x1440>
    2a44:	fff78793          	addi	a5,a5,-1 # ffff <game_runtime.c.5770da7d+0x63f6>
    2a48:	01079793          	slli	a5,a5,0x10
    2a4c:	0107d793          	srli	a5,a5,0x10
    2a50:	00007eb7          	lui	t4,0x7
    2a54:	00678633          	add	a2,a5,t1
    2a58:	114e8513          	addi	a0,t4,276 # 7114 <game>
    2a5c:	00161613          	slli	a2,a2,0x1
    2a60:	00c50633          	add	a2,a0,a2
    2a64:	00065e03          	lhu	t3,0(a2)
    2a68:	04412603          	lw	a2,68(sp)
    2a6c:	000e8f93          	mv	t6,t4
    2a70:	005e1513          	slli	a0,t3,0x5
    2a74:	00c70633          	add	a2,a4,a2
    2a78:	114e8e93          	addi	t4,t4,276
    2a7c:	00161613          	slli	a2,a2,0x1
    2a80:	00ae8533          	add	a0,t4,a0
    2a84:	00170e93          	addi	t4,a4,1 # 5c001 <__freertos_irq_stack_top+0x41ea1>
    2a88:	114f8713          	addi	a4,t6,276 # 40114 <__freertos_irq_stack_top+0x25fb4>
    2a8c:	00c70733          	add	a4,a4,a2
    2a90:	01e71023          	sh	t5,0(a4)
    2a94:	010e9713          	slli	a4,t4,0x10
    2a98:	01c69023          	sh	t3,0(a3)
    2a9c:	01051c23          	sh	a6,24(a0)
    2aa0:	00058f23          	sb	zero,30(a1)
    2aa4:	00a88893          	addi	a7,a7,10 # fffe200a <__freertos_irq_stack_top+0xfffc7eaa>
    2aa8:	01075713          	srli	a4,a4,0x10
    2aac:	00100613          	li	a2,1
    2ab0:	e14ff06f          	j	20c4 <main+0x1060>
    2ab4:	000027b7          	lui	a5,0x2
    2ab8:	90078713          	addi	a4,a5,-1792 # 1900 <main+0x89c>
    2abc:	01377463          	bgeu	a4,s3,2ac4 <main+0x1a60>
    2ac0:	00070993          	mv	s3,a4
    2ac4:	06400793          	li	a5,100
    2ac8:	00f9f463          	bgeu	s3,a5,2ad0 <main+0x1a6c>
    2acc:	06400993          	li	s3,100
    2ad0:	01e00d93          	li	s11,30
    2ad4:	03ba7db3          	remu	s11,s4,s11
    2ad8:	060d9863          	bnez	s11,2b48 <main+0x1ae4>
    2adc:	06400813          	li	a6,100
    2ae0:	0309d833          	divu	a6,s3,a6
    2ae4:	00048913          	mv	s2,s1
    2ae8:	0f100893          	li	a7,241
    2aec:	00040493          	mv	s1,s0
    2af0:	00080413          	mv	s0,a6
    2af4:	02412803          	lw	a6,36(sp)
    2af8:	00400713          	li	a4,4
    2afc:	06000693          	li	a3,96
    2b00:	00482783          	lw	a5,4(a6)
    2b04:	04000593          	li	a1,64
    2b08:	00000513          	li	a0,0
    2b0c:	00d79613          	slli	a2,a5,0xd
    2b10:	00c7c7b3          	xor	a5,a5,a2
    2b14:	0117d613          	srli	a2,a5,0x11
    2b18:	00c7c7b3          	xor	a5,a5,a2
    2b1c:	00579613          	slli	a2,a5,0x5
    2b20:	00c7c7b3          	xor	a5,a5,a2
    2b24:	00f82223          	sw	a5,4(a6)
    2b28:	0317f7b3          	remu	a5,a5,a7
    2b2c:	001d8d93          	addi	s11,s11,1
    2b30:	16878613          	addi	a2,a5,360
    2b34:	59c020ef          	jal	ra,50d0 <emit.constprop.0>
    2b38:	0f100893          	li	a7,241
    2b3c:	fbb41ce3          	bne	s0,s11,2af4 <main+0x1a90>
    2b40:	00048413          	mv	s0,s1
    2b44:	00090493          	mv	s1,s2
    2b48:	03c00d93          	li	s11,60
    2b4c:	03ba7db3          	remu	s11,s4,s11
    2b50:	060d9863          	bnez	s11,2bc0 <main+0x1b5c>
    2b54:	00700793          	li	a5,7
    2b58:	02f987b3          	mul	a5,s3,a5
    2b5c:	06400693          	li	a3,100
    2b60:	00040913          	mv	s2,s0
    2b64:	05712423          	sw	s7,72(sp)
    2b68:	03000893          	li	a7,48
    2b6c:	00098b93          	mv	s7,s3
    2b70:	00048993          	mv	s3,s1
    2b74:	02d7d7b3          	divu	a5,a5,a3
    2b78:	fff78813          	addi	a6,a5,-1
    2b7c:	00078413          	mv	s0,a5
    2b80:	00080493          	mv	s1,a6
    2b84:	031d85b3          	mul	a1,s11,a7
    2b88:	00300713          	li	a4,3
    2b8c:	07000693          	li	a3,112
    2b90:	1e000613          	li	a2,480
    2b94:	00100513          	li	a0,1
    2b98:	001d8d93          	addi	s11,s11,1
    2b9c:	0295d5b3          	divu	a1,a1,s1
    2ba0:	02858593          	addi	a1,a1,40
    2ba4:	52c020ef          	jal	ra,50d0 <emit.constprop.0>
    2ba8:	03000893          	li	a7,48
    2bac:	fdb41ce3          	bne	s0,s11,2b84 <main+0x1b20>
    2bb0:	00098493          	mv	s1,s3
    2bb4:	000b8993          	mv	s3,s7
    2bb8:	04812b83          	lw	s7,72(sp)
    2bbc:	00090413          	mv	s0,s2
    2bc0:	05a00813          	li	a6,90
    2bc4:	030a7833          	remu	a6,s4,a6
    2bc8:	08081463          	bnez	a6,2c50 <main+0x1bec>
    2bcc:	00499893          	slli	a7,s3,0x4
    2bd0:	06400793          	li	a5,100
    2bd4:	02f8d8b3          	divu	a7,a7,a5
    2bd8:	02412703          	lw	a4,36(sp)
    2bdc:	00040913          	mv	s2,s0
    2be0:	05712423          	sw	s7,72(sp)
    2be4:	00472783          	lw	a5,4(a4)
    2be8:	00098b93          	mv	s7,s3
    2bec:	00080413          	mv	s0,a6
    2bf0:	00d79693          	slli	a3,a5,0xd
    2bf4:	00d7c7b3          	xor	a5,a5,a3
    2bf8:	0117d693          	srli	a3,a5,0x11
    2bfc:	00d7c7b3          	xor	a5,a5,a3
    2c00:	00579693          	slli	a3,a5,0x5
    2c04:	00d7c7b3          	xor	a5,a5,a3
    2c08:	00048993          	mv	s3,s1
    2c0c:	00f72223          	sw	a5,4(a4)
    2c10:	0ff7fd93          	zext.b	s11,a5
    2c14:	00088493          	mv	s1,a7
    2c18:	00841593          	slli	a1,s0,0x8
    2c1c:	0295d5b3          	divu	a1,a1,s1
    2c20:	00140413          	addi	s0,s0,1
    2c24:	00200713          	li	a4,2
    2c28:	0a000693          	li	a3,160
    2c2c:	1e000613          	li	a2,480
    2c30:	00200513          	li	a0,2
    2c34:	01b585b3          	add	a1,a1,s11
    2c38:	498020ef          	jal	ra,50d0 <emit.constprop.0>
    2c3c:	fc849ee3          	bne	s1,s0,2c18 <main+0x1bb4>
    2c40:	00098493          	mv	s1,s3
    2c44:	000b8993          	mv	s3,s7
    2c48:	04812b83          	lw	s7,72(sp)
    2c4c:	00090413          	mv	s0,s2
    2c50:	00600793          	li	a5,6
    2c54:	02fa77b3          	remu	a5,s4,a5
    2c58:	d2079a63          	bnez	a5,218c <main+0x1128>
    2c5c:	06400693          	li	a3,100
    2c60:	02d9d9b3          	divu	s3,s3,a3
    2c64:	00500693          	li	a3,5
    2c68:	02da0db3          	mul	s11,s4,a3
    2c6c:	00078a13          	mv	s4,a5
    2c70:	008a1593          	slli	a1,s4,0x8
    2c74:	00300713          	li	a4,3
    2c78:	001a0a13          	addi	s4,s4,1
    2c7c:	09000693          	li	a3,144
    2c80:	1e000613          	li	a2,480
    2c84:	00300513          	li	a0,3
    2c88:	0335d5b3          	divu	a1,a1,s3
    2c8c:	01b585b3          	add	a1,a1,s11
    2c90:	440020ef          	jal	ra,50d0 <emit.constprop.0>
    2c94:	fd3a1ee3          	bne	s4,s3,2c70 <main+0x1c0c>
    2c98:	cf4ff06f          	j	218c <main+0x1128>
    2c9c:	7607a703          	lw	a4,1888(a5)
    2ca0:	001f0693          	addi	a3,t5,1
    2ca4:	003f1f13          	slli	t5,t5,0x3
    2ca8:	01e70733          	add	a4,a4,t5
    2cac:	78d7a023          	sw	a3,1920(a5)
    2cb0:	7957a223          	sw	s5,1924(a5)
    2cb4:	01672023          	sw	s6,0(a4)
    2cb8:	0008a703          	lw	a4,0(a7)
    2cbc:	001a8a93          	addi	s5,s5,1
    2cc0:	0b410693          	addi	a3,sp,180
    2cc4:	00000813          	li	a6,0
    2cc8:	00a00f13          	li	t5,10
    2ccc:	03e77e33          	remu	t3,a4,t5
    2cd0:	00070613          	mv	a2,a4
    2cd4:	00168693          	addi	a3,a3,1
    2cd8:	00180813          	addi	a6,a6,1
    2cdc:	ffc68fa3          	sb	t3,-1(a3)
    2ce0:	00900e13          	li	t3,9
    2ce4:	03e75733          	divu	a4,a4,t5
    2ce8:	fece60e3          	bltu	t3,a2,2cc8 <main+0x1c64>
    2cec:	016e8e93          	addi	t4,t4,22
    2cf0:	010e9e93          	slli	t4,t4,0x10
    2cf4:	410ede93          	srai	t4,t4,0x10
    2cf8:	000e8093          	mv	ra,t4
    2cfc:	000ed463          	bgez	t4,2d04 <main+0x1ca0>
    2d00:	00000093          	li	ra,0
    2d04:	0060d413          	srli	s0,ra,0x6
    2d08:	00100713          	li	a4,1
    2d0c:	40870733          	sub	a4,a4,s0
    2d10:	01030313          	addi	t1,t1,16 # 8010 <game_hud.c.b69fec6e+0x3ab>
    2d14:	02e12423          	sw	a4,40(sp)
    2d18:	010e9713          	slli	a4,t4,0x10
    2d1c:	00930333          	add	t1,t1,s1
    2d20:	00080393          	mv	t2,a6
    2d24:	000a8f93          	mv	t6,s5
    2d28:	3e800f13          	li	t5,1000
    2d2c:	02e12a23          	sw	a4,52(sp)
    2d30:	03812e23          	sw	s8,60(sp)
    2d34:	04912023          	sw	s1,64(sp)
    2d38:	05712423          	sw	s7,72(sp)
    2d3c:	04b12c23          	sw	a1,88(sp)
    2d40:	0b410713          	addi	a4,sp,180
    2d44:	fff38393          	addi	t2,t2,-1
    2d48:	007706b3          	add	a3,a4,t2
    2d4c:	fe000737          	lui	a4,0xfe000
    2d50:	00ef8e33          	add	t3,t6,a4
    2d54:	0ff00713          	li	a4,255
    2d58:	00e31323          	sh	a4,6(t1)
    2d5c:	03812703          	lw	a4,56(sp)
    2d60:	010f1613          	slli	a2,t5,0x10
    2d64:	01065613          	srli	a2,a2,0x10
    2d68:	00e67633          	and	a2,a2,a4
    2d6c:	0006c683          	lbu	a3,0(a3)
    2d70:	03412703          	lw	a4,52(sp)
    2d74:	01f32423          	sw	t6,8(t1)
    2d78:	01c32623          	sw	t3,12(t1)
    2d7c:	7907ae03          	lw	t3,1936(a5)
    2d80:	00968693          	addi	a3,a3,9
    2d84:	00e66633          	or	a2,a2,a4
    2d88:	00c32023          	sw	a2,0(t1)
    2d8c:	00d31223          	sh	a3,4(t1)
    2d90:	1c0e1c63          	bnez	t3,2f68 <main+0x1f04>
    2d94:	7807a283          	lw	t0,1920(a5)
    2d98:	7787ae03          	lw	t3,1912(a5)
    2d9c:	3bc2fc63          	bgeu	t0,t3,3154 <main+0x20f0>
    2da0:	00028663          	beqz	t0,2dac <main+0x1d48>
    2da4:	7847a603          	lw	a2,1924(a5)
    2da8:	3acfe663          	bltu	t6,a2,3154 <main+0x20f0>
    2dac:	7647a483          	lw	s1,1892(a5)
    2db0:	7507a603          	lw	a2,1872(a5)
    2db4:	7687ab83          	lw	s7,1896(a5)
    2db8:	76c7a583          	lw	a1,1900(a5)
    2dbc:	3896fc63          	bgeu	a3,s1,3154 <main+0x20f0>
    2dc0:	00569693          	slli	a3,a3,0x5
    2dc4:	00d60633          	add	a2,a2,a3
    2dc8:	00865683          	lhu	a3,8(a2)
    2dcc:	38068463          	beqz	a3,3154 <main+0x20f0>
    2dd0:	00a65c03          	lhu	s8,10(a2)
    2dd4:	380c0063          	beqz	s8,3154 <main+0x20f0>
    2dd8:	00e64703          	lbu	a4,14(a2)
    2ddc:	00300e13          	li	t3,3
    2de0:	36ee6a63          	bltu	t3,a4,3154 <main+0x20f0>
    2de4:	00062e03          	lw	t3,0(a2)
    2de8:	07fe7e13          	andi	t3,t3,127
    2dec:	360e1463          	bnez	t3,3154 <main+0x20f0>
    2df0:	00462e03          	lw	t3,4(a2)
    2df4:	00fe7493          	andi	s1,t3,15
    2df8:	34049e63          	bnez	s1,3154 <main+0x20f0>
    2dfc:	00169493          	slli	s1,a3,0x1
    2e00:	349e6a63          	bltu	t3,s1,3154 <main+0x20f0>
    2e04:	01462e03          	lw	t3,20(a2)
    2e08:	340e1663          	bnez	t3,3154 <main+0x20f0>
    2e0c:	01862e03          	lw	t3,24(a2)
    2e10:	340e1263          	bnez	t3,3154 <main+0x20f0>
    2e14:	01c62e03          	lw	t3,28(a2)
    2e18:	320e1e63          	bnez	t3,3154 <main+0x20f0>
    2e1c:	01e686b3          	add	a3,a3,t5
    2e20:	00dbd463          	bge	s7,a3,2e28 <main+0x1dc4>
    2e24:	000b8693          	mv	a3,s7
    2e28:	12df5263          	bge	t5,a3,2f4c <main+0x1ee8>
    2e2c:	01dc04b3          	add	s1,s8,t4
    2e30:	0095d463          	bge	a1,s1,2e38 <main+0x1dd4>
    2e34:	00058493          	mv	s1,a1
    2e38:	1090da63          	bge	ra,s1,2f4c <main+0x1ee8>
    2e3c:	40148bb3          	sub	s7,s1,ra
    2e40:	41e68e33          	sub	t3,a3,t5
    2e44:	037e0e33          	mul	t3,t3,s7
    2e48:	78c7ab83          	lw	s7,1932(a5)
    2e4c:	01cb8e33          	add	t3,s7,t3
    2e50:	017e7463          	bgeu	t3,s7,2e58 <main+0x1df4>
    2e54:	fff00e13          	li	t3,-1
    2e58:	79c7a623          	sw	t3,1932(a5)
    2e5c:	00277e13          	andi	t3,a4,2
    2e60:	00f64603          	lbu	a2,15(a2)
    2e64:	000e0463          	beqz	t3,2e6c <main+0x1e08>
    2e68:	0e060263          	beqz	a2,2f4c <main+0x1ee8>
    2e6c:	00100713          	li	a4,1
    2e70:	006f5b93          	srli	s7,t5,0x6
    2e74:	41770633          	sub	a2,a4,s7
    2e78:	02812703          	lw	a4,40(sp)
    2e7c:	fff48e13          	addi	t3,s1,-1
    2e80:	fff68693          	addi	a3,a3,-1
    2e84:	0066d693          	srli	a3,a3,0x6
    2e88:	006e5e13          	srli	t3,t3,0x6
    2e8c:	00d60633          	add	a2,a2,a3
    2e90:	00ee04b3          	add	s1,t3,a4
    2e94:	02960733          	mul	a4,a2,s1
    2e98:	7607ac03          	lw	s8,1888(a5)
    2e9c:	00128493          	addi	s1,t0,1
    2ea0:	00329613          	slli	a2,t0,0x3
    2ea4:	00cc0633          	add	a2,s8,a2
    2ea8:	7897a023          	sw	s1,1920(a5)
    2eac:	79f7a223          	sw	t6,1924(a5)
    2eb0:	01662023          	sw	s6,0(a2)
    2eb4:	7887ac03          	lw	s8,1928(a5)
    2eb8:	77c7a283          	lw	t0,1916(a5)
    2ebc:	75078493          	addi	s1,a5,1872
    2ec0:	418282b3          	sub	t0,t0,s8
    2ec4:	2ae2e063          	bltu	t0,a4,3164 <main+0x2100>
    2ec8:	01870c33          	add	s8,a4,s8
    2ecc:	010e1293          	slli	t0,t3,0x10
    2ed0:	01069713          	slli	a4,a3,0x10
    2ed4:	0384ac23          	sw	s8,56(s1)
    2ed8:	0082e2b3          	or	t0,t0,s0
    2edc:	017764b3          	or	s1,a4,s7
    2ee0:	00962023          	sw	s1,0(a2)
    2ee4:	00562223          	sw	t0,4(a2)
    2ee8:	00040493          	mv	s1,s0
    2eec:	069e6e63          	bltu	t3,s1,2f68 <main+0x1f04>
    2ef0:	0376ec63          	bltu	a3,s7,2f28 <main+0x1ec4>
    2ef4:	75c7a283          	lw	t0,1884(a5)
    2ef8:	000b8613          	mv	a2,s7
    2efc:	7707a703          	lw	a4,1904(a5)
    2f00:	00060593          	mv	a1,a2
    2f04:	02e48733          	mul	a4,s1,a4
    2f08:	00c70733          	add	a4,a4,a2
    2f0c:	00271713          	slli	a4,a4,0x2
    2f10:	00e28733          	add	a4,t0,a4
    2f14:	00072c03          	lw	s8,0(a4) # fe000000 <__freertos_irq_stack_top+0xfdfe5ea0>
    2f18:	00160613          	addi	a2,a2,1
    2f1c:	001c0c13          	addi	s8,s8,1
    2f20:	01872023          	sw	s8,0(a4)
    2f24:	fcd59ce3          	bne	a1,a3,2efc <main+0x1e98>
    2f28:	00148493          	addi	s1,s1,1
    2f2c:	fc1ff06f          	j	2eec <main+0x1e88>
    2f30:	f810c737          	lui	a4,0xf810c
    2f34:	ffe00693          	li	a3,-2
    2f38:	78d72823          	sw	a3,1936(a4) # f810c790 <__freertos_irq_stack_top+0xf80f2630>
    2f3c:	d7dff06f          	j	2cb8 <main+0x1c54>
    2f40:	ffc00713          	li	a4,-4
    2f44:	04e2a023          	sw	a4,64(t0)
    2f48:	d71ff06f          	j	2cb8 <main+0x1c54>
    2f4c:	7607a683          	lw	a3,1888(a5)
    2f50:	00128613          	addi	a2,t0,1
    2f54:	00329293          	slli	t0,t0,0x3
    2f58:	005686b3          	add	a3,a3,t0
    2f5c:	78c7a023          	sw	a2,1920(a5)
    2f60:	79f7a223          	sw	t6,1924(a5)
    2f64:	0166a023          	sw	s6,0(a3)
    2f68:	001f8f93          	addi	t6,t6,1
    2f6c:	01030313          	addi	t1,t1,16
    2f70:	010f0f13          	addi	t5,t5,16
    2f74:	dc0396e3          	bnez	t2,2d40 <main+0x1cdc>
    2f78:	05812583          	lw	a1,88(sp)
    2f7c:	00150513          	addi	a0,a0,1
    2f80:	02000713          	li	a4,32
    2f84:	03c12c03          	lw	s8,60(sp)
    2f88:	04012483          	lw	s1,64(sp)
    2f8c:	04812b83          	lw	s7,72(sp)
    2f90:	010a8ab3          	add	s5,s5,a6
    2f94:	00458593          	addi	a1,a1,4
    2f98:	00488893          	addi	a7,a7,4
    2f9c:	8ae516e3          	bne	a0,a4,2848 <main+0x17e4>
    2fa0:	000c0413          	mv	s0,s8
    2fa4:	1e0ac063          	bltz	s5,3184 <main+0x2120>
    2fa8:	03000793          	li	a5,48
    2fac:	02fc07b3          	mul	a5,s8,a5
    2fb0:	f8b0c637          	lui	a2,0xf8b0c
    2fb4:	ff862703          	lw	a4,-8(a2) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1e98>
    2fb8:	04c12583          	lw	a1,76(sp)
    2fbc:	0c012023          	sw	zero,192(sp)
    2fc0:	417706b3          	sub	a3,a4,s7
    2fc4:	014588b3          	add	a7,a1,s4
    2fc8:	18d8a823          	sw	a3,400(a7)
    2fcc:	0a08a423          	sw	zero,168(a7)
    2fd0:	f810c537          	lui	a0,0xf810c
    2fd4:	00f58833          	add	a6,a1,a5
    2fd8:	39582a23          	sw	s5,916(a6)
    2fdc:	ff862c03          	lw	s8,-8(a2)
    2fe0:	02878793          	addi	a5,a5,40
    2fe4:	ba018593          	addi	a1,gp,-1120 # 70a8 <scenes>
    2fe8:	40ec0733          	sub	a4,s8,a4
    2fec:	0d810693          	addi	a3,sp,216
    2ff0:	0c010613          	addi	a2,sp,192
    2ff4:	00f585b3          	add	a1,a1,a5
    2ff8:	75050513          	addi	a0,a0,1872 # f810c750 <__freertos_irq_stack_top+0xf80f25f0>
    2ffc:	03012423          	sw	a6,40(sp)
    3000:	18e8aa23          	sw	a4,404(a7)
    3004:	48d020ef          	jal	ra,5c90 <engine_tiles_finish.constprop.0>
    3008:	02812803          	lw	a6,40(sp)
    300c:	16050663          	beqz	a0,3178 <main+0x2114>
    3010:	ffc00713          	li	a4,-4
    3014:	16e51c63          	bne	a0,a4,318c <main+0x2128>
    3018:	01c12503          	lw	a0,28(sp)
    301c:	000a8613          	mv	a2,s5
    3020:	00048593          	mv	a1,s1
    3024:	3a080323          	sb	zero,934(a6)
    3028:	690000ef          	jal	ra,36b8 <work_size>
    302c:	0ca12023          	sw	a0,192(sp)
    3030:	03000793          	li	a5,48
    3034:	02f40733          	mul	a4,s0,a5
    3038:	04c12503          	lw	a0,76(sp)
    303c:	02412783          	lw	a5,36(sp)
    3040:	f8b0c5b7          	lui	a1,0xf8b0c
    3044:	ff85a683          	lw	a3,-8(a1) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1e98>
    3048:	00c7a803          	lw	a6,12(a5)
    304c:	014507b3          	add	a5,a0,s4
    3050:	0c012603          	lw	a2,192(sp)
    3054:	418686b3          	sub	a3,a3,s8
    3058:	18d7ac23          	sw	a3,408(a5)
    305c:	00e50733          	add	a4,a0,a4
    3060:	3a072703          	lw	a4,928(a4)
    3064:	0b07a223          	sw	a6,164(a5)
    3068:	0b57a623          	sw	s5,172(a5)
    306c:	0ae7a823          	sw	a4,176(a5)
    3070:	01412703          	lw	a4,20(sp)
    3074:	0ac7aa23          	sw	a2,180(a5)
    3078:	0b97ac23          	sw	s9,184(a5)
    307c:	0ae7ae23          	sw	a4,188(a5)
    3080:	01812703          	lw	a4,24(sp)
    3084:	33052683          	lw	a3,816(a0)
    3088:	03012a23          	sw	a6,52(sp)
    308c:	0ce7a023          	sw	a4,192(a5)
    3090:	ff85a703          	lw	a4,-8(a1)
    3094:	00050593          	mv	a1,a0
    3098:	05012503          	lw	a0,80(sp)
    309c:	41770733          	sub	a4,a4,s7
    30a0:	0ce7a223          	sw	a4,196(a5)
    30a4:	0ca7ac23          	sw	a0,216(a5)
    30a8:	0c068463          	beqz	a3,3170 <main+0x210c>
    30ac:	3345a503          	lw	a0,820(a1)
    30b0:	3385a703          	lw	a4,824(a1)
    30b4:	33c5a783          	lw	a5,828(a1)
    30b8:	02a606b3          	mul	a3,a2,a0
    30bc:	00f707b3          	add	a5,a4,a5
    30c0:	00e7b5b3          	sltu	a1,a5,a4
    30c4:	02a63633          	mulhu	a2,a2,a0
    30c8:	0ff68713          	addi	a4,a3,255
    30cc:	00d736b3          	sltu	a3,a4,a3
    30d0:	00875713          	srli	a4,a4,0x8
    30d4:	00c686b3          	add	a3,a3,a2
    30d8:	01869613          	slli	a2,a3,0x18
    30dc:	00e66733          	or	a4,a2,a4
    30e0:	00f707b3          	add	a5,a4,a5
    30e4:	0086d693          	srli	a3,a3,0x8
    30e8:	00e7b733          	sltu	a4,a5,a4
    30ec:	00b686b3          	add	a3,a3,a1
    30f0:	00d70733          	add	a4,a4,a3
    30f4:	06071e63          	bnez	a4,3170 <main+0x210c>
    30f8:	04c12703          	lw	a4,76(sp)
    30fc:	01470a33          	add	s4,a4,s4
    3100:	02412703          	lw	a4,36(sp)
    3104:	0cfa2a23          	sw	a5,212(s4)
    3108:	f8b0c7b7          	lui	a5,0xf8b0c
    310c:	04274b03          	lbu	s6,66(a4)
    3110:	04374a83          	lbu	s5,67(a4)
    3114:	ff87a703          	lw	a4,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1e98>
    3118:	0ff0000f          	fence
    311c:	0000500f          	.word	0x0000500f
    3120:	0ff0000f          	fence
    3124:	ff87a783          	lw	a5,-8(a5)
    3128:	00100693          	li	a3,1
    312c:	10d12623          	sw	a3,268(sp)
    3130:	40e787b3          	sub	a5,a5,a4
    3134:	18fa2e23          	sw	a5,412(s4)
    3138:	00012c23          	sw	zero,24(sp)
    313c:	00012a23          	sw	zero,20(sp)
    3140:	00000c93          	li	s9,0
    3144:	0d810513          	addi	a0,sp,216
    3148:	2a4020ef          	jal	ra,53ec <service_frame>
    314c:	02c12403          	lw	s0,44(sp)
    3150:	ccdfe06f          	j	1e1c <main+0xdb8>
    3154:	f810c6b7          	lui	a3,0xf810c
    3158:	ffe00613          	li	a2,-2
    315c:	78c6a823          	sw	a2,1936(a3) # f810c790 <__freertos_irq_stack_top+0xf80f2630>
    3160:	e09ff06f          	j	2f68 <main+0x1f04>
    3164:	ffc00693          	li	a3,-4
    3168:	04d4a023          	sw	a3,64(s1)
    316c:	dfdff06f          	j	2f68 <main+0x1f04>
    3170:	fff00793          	li	a5,-1
    3174:	f85ff06f          	j	30f8 <main+0x2094>
    3178:	00100793          	li	a5,1
    317c:	3af80323          	sb	a5,934(a6)
    3180:	eb1ff06f          	j	3030 <main+0x1fcc>
    3184:	00d00513          	li	a0,13
    3188:	240020ef          	jal	ra,53c8 <stop>
    318c:	00e00513          	li	a0,14
    3190:	238020ef          	jal	ra,53c8 <stop>
    3194:	10412403          	lw	s0,260(sp)
    3198:	00147413          	andi	s0,s0,1
    319c:	d98ff06f          	j	2734 <main+0x16d0>
    31a0:	02412783          	lw	a5,36(sp)
    31a4:	0427c783          	lbu	a5,66(a5)
    31a8:	d7679a63          	bne	a5,s6,271c <main+0x16b8>
    31ac:	02412783          	lw	a5,36(sp)
    31b0:	0437c783          	lbu	a5,67(a5)
    31b4:	d7579463          	bne	a5,s5,271c <main+0x16b8>
    31b8:	f8dff06f          	j	3144 <main+0x20e0>
    31bc:	fffd0d13          	addi	s10,s10,-1
    31c0:	140d0863          	beqz	s10,3310 <main+0x22ac>
    31c4:	00000493          	li	s1,0
    31c8:	d65fe06f          	j	1f2c <main+0xec8>
    31cc:	00000793          	li	a5,0
    31d0:	00000493          	li	s1,0
    31d4:	cccff06f          	j	26a0 <main+0x163c>
    31d8:	d2040663          	beqz	s0,2704 <main+0x16a0>
    31dc:	00098413          	mv	s0,s3
    31e0:	cf9fe06f          	j	1ed8 <main+0xe74>
    31e4:	00800513          	li	a0,8
    31e8:	1e0020ef          	jal	ra,53c8 <stop>
    31ec:	00700513          	li	a0,7
    31f0:	1d8020ef          	jal	ra,53c8 <stop>
    31f4:	00600513          	li	a0,6
    31f8:	1d0020ef          	jal	ra,53c8 <stop>
    31fc:	000b0993          	mv	s3,s6
    3200:	0006a783          	lw	a5,0(a3)
    3204:	02812b03          	lw	s6,40(sp)
    3208:	0446d583          	lhu	a1,68(a3)
    320c:	0466c603          	lbu	a2,70(a3)
    3210:	00000713          	li	a4,0
    3214:	000076b7          	lui	a3,0x7
    3218:	11468693          	addi	a3,a3,276 # 7114 <game>
    321c:	00e686b3          	add	a3,a3,a4
    3220:	00068023          	sb	zero,0(a3)
    3224:	07812683          	lw	a3,120(sp)
    3228:	00170713          	addi	a4,a4,1
    322c:	fed714e3          	bne	a4,a3,3214 <main+0x21b0>
    3230:	02412703          	lw	a4,36(sp)
    3234:	00f72023          	sw	a5,0(a4)
    3238:	00079463          	bnez	a5,3240 <main+0x21dc>
    323c:	00100793          	li	a5,1
    3240:	02412703          	lw	a4,36(sp)
    3244:	fff00693          	li	a3,-1
    3248:	00f72223          	sw	a5,4(a4)
    324c:	000017b7          	lui	a5,0x1
    3250:	80078793          	addi	a5,a5,-2048 # 800 <CUSTOM2+0x7a5>
    3254:	02f71b23          	sh	a5,54(a4)
    3258:	000187b7          	lui	a5,0x18
    325c:	11478713          	addi	a4,a5,276 # 18114 <game_runtime.c.5770da7d+0xe50b>
    3260:	7ff00793          	li	a5,2047
    3264:	00f71023          	sh	a5,0(a4)
    3268:	fff78793          	addi	a5,a5,-1
    326c:	00270713          	addi	a4,a4,2
    3270:	fed79ae3          	bne	a5,a3,3264 <main+0x2200>
    3274:	f8b0c737          	lui	a4,0xf8b0c
    3278:	ff872783          	lw	a5,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1e98>
    327c:	01c12683          	lw	a3,28(sp)
    3280:	02412503          	lw	a0,36(sp)
    3284:	40d787b3          	sub	a5,a5,a3
    3288:	ff872683          	lw	a3,-8(a4)
    328c:	0001e737          	lui	a4,0x1e
    3290:	02e52623          	sw	a4,44(a0)
    3294:	00024737          	lui	a4,0x24
    3298:	02e52823          	sw	a4,48(a0)
    329c:	30300713          	li	a4,771
    32a0:	04e51023          	sh	a4,64(a0)
    32a4:	00fc87b3          	add	a5,s9,a5
    32a8:	02800713          	li	a4,40
    32ac:	02e51e23          	sh	a4,60(a0)
    32b0:	01852823          	sw	s8,16(a0)
    32b4:	04b51223          	sh	a1,68(a0)
    32b8:	04c50323          	sb	a2,70(a0)
    32bc:	00078c93          	mv	s9,a5
    32c0:	c28ff06f          	j	26e8 <main+0x1684>
    32c4:	00c007b7          	lui	a5,0xc00
    32c8:	00100713          	li	a4,1
    32cc:	00e7a823          	sw	a4,16(a5) # c00010 <__freertos_irq_stack_top+0xbe5eb0>
    32d0:	cc1fe06f          	j	1f90 <main+0xf2c>
    32d4:	00041c63          	bnez	s0,32ec <main+0x2288>
    32d8:	02412783          	lw	a5,36(sp)
    32dc:	0437c703          	lbu	a4,67(a5)
    32e0:	00100793          	li	a5,1
    32e4:	00f70463          	beq	a4,a5,32ec <main+0x2288>
    32e8:	d0dfe06f          	j	1ff4 <main+0xf90>
    32ec:	f8b0c737          	lui	a4,0xf8b0c
    32f0:	ff872783          	lw	a5,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1e98>
    32f4:	ff872703          	lw	a4,-8(a4)
    32f8:	01c12703          	lw	a4,28(sp)
    32fc:	fffd0d13          	addi	s10,s10,-1
    3300:	40e787b3          	sub	a5,a5,a4
    3304:	00fc87b3          	add	a5,s9,a5
    3308:	00078c93          	mv	s9,a5
    330c:	eb5ff06f          	j	31c0 <main+0x215c>
    3310:	000b0993          	mv	s3,s6
    3314:	08012d83          	lw	s11,128(sp)
    3318:	02812b03          	lw	s6,40(sp)
    331c:	08412903          	lw	s2,132(sp)
    3320:	00012823          	sw	zero,16(sp)
    3324:	be0ff06f          	j	2704 <main+0x16a0>

00003328 <now>:
    3328:	f8b0c7b7          	lui	a5,0xf8b0c
    332c:	ff87a503          	lw	a0,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1e98>
    3330:	00008067          	ret

00003334 <engine_fill_submit>:
    3334:	00052303          	lw	t1,0(a0)
    3338:	324748b7          	lui	a7,0x32474
    333c:	34588893          	addi	a7,a7,837 # 32474345 <__freertos_irq_stack_top+0x3245a1e5>
    3340:	09131e63          	bne	t1,a7,33dc <engine_fill_submit+0xa8>
    3344:	00452303          	lw	t1,4(a0)
    3348:	000508b7          	lui	a7,0x50
    334c:	09131863          	bne	t1,a7,33dc <engine_fill_submit+0xa8>
    3350:	00852883          	lw	a7,8(a0)
    3354:	01100313          	li	t1,17
    3358:	0118f893          	andi	a7,a7,17
    335c:	08689063          	bne	a7,t1,33dc <engine_fill_submit+0xa8>
    3360:	00c52883          	lw	a7,12(a0)
    3364:	0028f893          	andi	a7,a7,2
    3368:	06089e63          	bnez	a7,33e4 <engine_fill_submit+0xb0>
    336c:	00100893          	li	a7,1
    3370:	01152823          	sw	a7,16(a0)
    3374:	00052a23          	sw	zero,20(a0)
    3378:	02052223          	sw	zero,36(a0)
    337c:	04052c23          	sw	zero,88(a0)
    3380:	04052e23          	sw	zero,92(a0)
    3384:	06052423          	sw	zero,104(a0)
    3388:	06052623          	sw	zero,108(a0)
    338c:	00b52c23          	sw	a1,24(a0)
    3390:	02e52423          	sw	a4,40(a0)
    3394:	04c52823          	sw	a2,80(a0)
    3398:	04d52a23          	sw	a3,84(a0)
    339c:	06052023          	sw	zero,96(a0)
    33a0:	06052223          	sw	zero,100(a0)
    33a4:	00c52e23          	sw	a2,28(a0)
    33a8:	02d52023          	sw	a3,32(a0)
    33ac:	02f52623          	sw	a5,44(a0)
    33b0:	06052823          	sw	zero,112(a0)
    33b4:	0ff00793          	li	a5,255
    33b8:	06f52a23          	sw	a5,116(a0)
    33bc:	06052c23          	sw	zero,120(a0)
    33c0:	0ff0000f          	fence
    33c4:	03152823          	sw	a7,48(a0)
    33c8:	0ff0000f          	fence
    33cc:	03452783          	lw	a5,52(a0)
    33d0:	00000513          	li	a0,0
    33d4:	00f82023          	sw	a5,0(a6)
    33d8:	00008067          	ret
    33dc:	ffd00513          	li	a0,-3
    33e0:	00008067          	ret
    33e4:	fff00513          	li	a0,-1
    33e8:	00008067          	ret

000033ec <validate>:
    33ec:	02e5c783          	lbu	a5,46(a1)
    33f0:	00100713          	li	a4,1
    33f4:	0cf76063          	bltu	a4,a5,34b4 <validate+0xc8>
    33f8:	02f5c683          	lbu	a3,47(a1)
    33fc:	0ad76c63          	bltu	a4,a3,34b4 <validate+0xc8>
    3400:	0a078863          	beqz	a5,34b0 <validate+0xc4>
    3404:	0045a683          	lw	a3,4(a1)
    3408:	0a068663          	beqz	a3,34b4 <validate+0xc8>
    340c:	0085a703          	lw	a4,8(a1)
    3410:	00010837          	lui	a6,0x10
    3414:	ffe80893          	addi	a7,a6,-2 # fffe <game_runtime.c.5770da7d+0x63f5>
    3418:	fff70713          	addi	a4,a4,-1
    341c:	08e8ec63          	bltu	a7,a4,34b4 <validate+0xc8>
    3420:	0906fa63          	bgeu	a3,a6,34b4 <validate+0xc8>
    3424:	00c5a883          	lw	a7,12(a1)
    3428:	0005a703          	lw	a4,0(a1)
    342c:	0105ae03          	lw	t3,16(a1)
    3430:	0185a303          	lw	t1,24(a1)
    3434:	00e8e733          	or	a4,a7,a4
    3438:	01c76733          	or	a4,a4,t3
    343c:	00676733          	or	a4,a4,t1
    3440:	00f77713          	andi	a4,a4,15
    3444:	06071863          	bnez	a4,34b4 <validate+0xc8>
    3448:	00169693          	slli	a3,a3,0x1
    344c:	06d8e463          	bltu	a7,a3,34b4 <validate+0xc8>
    3450:	0145a703          	lw	a4,20(a1)
    3454:	06e86063          	bltu	a6,a4,34b4 <validate+0xc8>
    3458:	06079263          	bnez	a5,34bc <validate+0xd0>
    345c:	0dc52683          	lw	a3,220(a0)
    3460:	04000713          	li	a4,64
    3464:	06e69863          	bne	a3,a4,34d4 <validate+0xe8>
    3468:	00462703          	lw	a4,4(a2)
    346c:	06071863          	bnez	a4,34dc <validate+0xf0>
    3470:	00052683          	lw	a3,0(a0)
    3474:	32474737          	lui	a4,0x32474
    3478:	34570713          	addi	a4,a4,837 # 32474345 <__freertos_irq_stack_top+0x3245a1e5>
    347c:	04e69c63          	bne	a3,a4,34d4 <validate+0xe8>
    3480:	00452683          	lw	a3,4(a0)
    3484:	00050737          	lui	a4,0x50
    3488:	04e69663          	bne	a3,a4,34d4 <validate+0xe8>
    348c:	0017b793          	seqz	a5,a5
    3490:	00852703          	lw	a4,8(a0)
    3494:	40f007b3          	neg	a5,a5
    3498:	f807f793          	andi	a5,a5,-128
    349c:	0e078793          	addi	a5,a5,224
    34a0:	00e7f733          	and	a4,a5,a4
    34a4:	00000513          	li	a0,0
    34a8:	02f71663          	bne	a4,a5,34d4 <validate+0xe8>
    34ac:	00008067          	ret
    34b0:	f4068ae3          	beqz	a3,3404 <validate+0x18>
    34b4:	ffe00513          	li	a0,-2
    34b8:	00008067          	ret
    34bc:	0205a703          	lw	a4,32(a1)
    34c0:	0245a683          	lw	a3,36(a1)
    34c4:	00d76733          	or	a4,a4,a3
    34c8:	00f77713          	andi	a4,a4,15
    34cc:	f80708e3          	beqz	a4,345c <validate+0x70>
    34d0:	fe5ff06f          	j	34b4 <validate+0xc8>
    34d4:	ffd00513          	li	a0,-3
    34d8:	00008067          	ret
    34dc:	fff00513          	li	a0,-1
    34e0:	00008067          	ret

000034e4 <platform_snapshot>:
    34e4:	00100793          	li	a5,1
    34e8:	02f52823          	sw	a5,48(a0)
    34ec:	0ff0000f          	fence
    34f0:	03852703          	lw	a4,56(a0)
    34f4:	0f050693          	addi	a3,a0,240
    34f8:	01058793          	addi	a5,a1,16
    34fc:	00e5a423          	sw	a4,8(a1)
    3500:	03c52803          	lw	a6,60(a0)
    3504:	04052603          	lw	a2,64(a0)
    3508:	04452703          	lw	a4,68(a0)
    350c:	40b686b3          	sub	a3,a3,a1
    3510:	00c5a223          	sw	a2,4(a1)
    3514:	0105a023          	sw	a6,0(a1)
    3518:	00e5a623          	sw	a4,12(a1)
    351c:	09058613          	addi	a2,a1,144
    3520:	00f68733          	add	a4,a3,a5
    3524:	00072703          	lw	a4,0(a4) # 50000 <__freertos_irq_stack_top+0x35ea0>
    3528:	00478793          	addi	a5,a5,4
    352c:	fee7ae23          	sw	a4,-4(a5)
    3530:	fec798e3          	bne	a5,a2,3520 <platform_snapshot+0x3c>
    3534:	00008067          	ret

00003538 <game_sweep>:
    3538:	00050813          	mv	a6,a0
    353c:	08a7de63          	bge	a5,a0,35d8 <game_sweep+0xa0>
    3540:	00000513          	li	a0,0
    3544:	40f008b3          	neg	a7,a5
    3548:	08c7c663          	blt	a5,a2,35d4 <game_sweep+0x9c>
    354c:	0ab7d063          	bge	a5,a1,35ec <game_sweep+0xb4>
    3550:	00000513          	li	a0,0
    3554:	0ed7c663          	blt	a5,a3,3640 <game_sweep+0x108>
    3558:	41060333          	sub	t1,a2,a6
    355c:	40b68e33          	sub	t3,a3,a1
    3560:	026308b3          	mul	a7,t1,t1
    3564:	03ce0533          	mul	a0,t3,t3
    3568:	00a888b3          	add	a7,a7,a0
    356c:	02e70733          	mul	a4,a4,a4
    3570:	02f787b3          	mul	a5,a5,a5
    3574:	0a088263          	beqz	a7,3618 <game_sweep+0xe0>
    3578:	02680533          	mul	a0,a6,t1
    357c:	03c58eb3          	mul	t4,a1,t3
    3580:	01d50533          	add	a0,a0,t4
    3584:	08055a63          	bgez	a0,3618 <game_sweep+0xe0>
    3588:	40a00533          	neg	a0,a0
    358c:	0d155a63          	bge	a0,a7,3660 <game_sweep+0x128>
    3590:	03c80833          	mul	a6,a6,t3
    3594:	00100513          	li	a0,1
    3598:	026585b3          	mul	a1,a1,t1
    359c:	40b80833          	sub	a6,a6,a1
    35a0:	030816b3          	mulh	a3,a6,a6
    35a4:	02f8a633          	mulhsu	a2,a7,a5
    35a8:	03080833          	mul	a6,a6,a6
    35ac:	031787b3          	mul	a5,a5,a7
    35b0:	0ad66463          	bltu	a2,a3,3658 <game_sweep+0x120>
    35b4:	0ac68063          	beq	a3,a2,3654 <game_sweep+0x11c>
    35b8:	00151513          	slli	a0,a0,0x1
    35bc:	00100793          	li	a5,1
    35c0:	02e8a633          	mulhsu	a2,a7,a4
    35c4:	03170733          	mul	a4,a4,a7
    35c8:	08d66063          	bltu	a2,a3,3648 <game_sweep+0x110>
    35cc:	06c68c63          	beq	a3,a2,3644 <game_sweep+0x10c>
    35d0:	00f56533          	or	a0,a0,a5
    35d4:	00008067          	ret
    35d8:	40f008b3          	neg	a7,a5
    35dc:	f71558e3          	bge	a0,a7,354c <game_sweep+0x14>
    35e0:	00000513          	li	a0,0
    35e4:	ff1648e3          	blt	a2,a7,35d4 <game_sweep+0x9c>
    35e8:	f6b7c4e3          	blt	a5,a1,3550 <game_sweep+0x18>
    35ec:	f715d6e3          	bge	a1,a7,3558 <game_sweep+0x20>
    35f0:	00000513          	li	a0,0
    35f4:	ff16c0e3          	blt	a3,a7,35d4 <game_sweep+0x9c>
    35f8:	41060333          	sub	t1,a2,a6
    35fc:	40b68e33          	sub	t3,a3,a1
    3600:	026308b3          	mul	a7,t1,t1
    3604:	03ce0533          	mul	a0,t3,t3
    3608:	00a888b3          	add	a7,a7,a0
    360c:	02e70733          	mul	a4,a4,a4
    3610:	02f787b3          	mul	a5,a5,a5
    3614:	f60892e3          	bnez	a7,3578 <game_sweep+0x40>
    3618:	02b585b3          	mul	a1,a1,a1
    361c:	03080833          	mul	a6,a6,a6
    3620:	00b80833          	add	a6,a6,a1
    3624:	0107b7b3          	sltu	a5,a5,a6
    3628:	0017c793          	xori	a5,a5,1
    362c:	01073833          	sltu	a6,a4,a6
    3630:	00179793          	slli	a5,a5,0x1
    3634:	00184813          	xori	a6,a6,1
    3638:	0107e533          	or	a0,a5,a6
    363c:	00008067          	ret
    3640:	00008067          	ret
    3644:	f90776e3          	bgeu	a4,a6,35d0 <game_sweep+0x98>
    3648:	00000793          	li	a5,0
    364c:	00f56533          	or	a0,a0,a5
    3650:	f85ff06f          	j	35d4 <game_sweep+0x9c>
    3654:	f707f2e3          	bgeu	a5,a6,35b8 <game_sweep+0x80>
    3658:	00000513          	li	a0,0
    365c:	f5dff06f          	j	35b8 <game_sweep+0x80>
    3660:	02d686b3          	mul	a3,a3,a3
    3664:	02c60633          	mul	a2,a2,a2
    3668:	00d60633          	add	a2,a2,a3
    366c:	00c7b7b3          	sltu	a5,a5,a2
    3670:	0017c793          	xori	a5,a5,1
    3674:	00c73633          	sltu	a2,a4,a2
    3678:	00179793          	slli	a5,a5,0x1
    367c:	00164613          	xori	a2,a2,1
    3680:	00c7e533          	or	a0,a5,a2
    3684:	00008067          	ret

00003688 <_putchar_s>:
    3688:	00054683          	lbu	a3,0(a0)
    368c:	02068463          	beqz	a3,36b4 <_putchar_s+0x2c>
    3690:	f8010737          	lui	a4,0xf8010
    3694:	00150513          	addi	a0,a0,1
    3698:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff5ea4>
    369c:	0107d793          	srli	a5,a5,0x10
    36a0:	0ff7f793          	zext.b	a5,a5
    36a4:	fe078ae3          	beqz	a5,3698 <_putchar_s+0x10>
    36a8:	00d72023          	sw	a3,0(a4)
    36ac:	00054683          	lbu	a3,0(a0)
    36b0:	fe0692e3          	bnez	a3,3694 <_putchar_s+0xc>
    36b4:	00008067          	ret

000036b8 <work_size>:
    36b8:	0a060663          	beqz	a2,3764 <work_size+0xac>
    36bc:	00461613          	slli	a2,a2,0x4
    36c0:	00c58833          	add	a6,a1,a2
    36c4:	000e18b7          	lui	a7,0xe1
    36c8:	00000e13          	li	t3,0
    36cc:	50000313          	li	t1,1280
    36d0:	2d000e93          	li	t4,720
    36d4:	0045d703          	lhu	a4,4(a1)
    36d8:	00059603          	lh	a2,0(a1)
    36dc:	00571713          	slli	a4,a4,0x5
    36e0:	00e50733          	add	a4,a0,a4
    36e4:	00875783          	lhu	a5,8(a4)
    36e8:	fff64693          	not	a3,a2
    36ec:	41f6d693          	srai	a3,a3,0x1f
    36f0:	00c787b3          	add	a5,a5,a2
    36f4:	00c6f6b3          	and	a3,a3,a2
    36f8:	00f35463          	bge	t1,a5,3700 <work_size+0x48>
    36fc:	50000793          	li	a5,1280
    3700:	04f6d663          	bge	a3,a5,374c <work_size+0x94>
    3704:	00259603          	lh	a2,2(a1)
    3708:	40d787b3          	sub	a5,a5,a3
    370c:	00a75683          	lhu	a3,10(a4)
    3710:	fff64713          	not	a4,a2
    3714:	41f75713          	srai	a4,a4,0x1f
    3718:	00c686b3          	add	a3,a3,a2
    371c:	00c77733          	and	a4,a4,a2
    3720:	00ded463          	bge	t4,a3,3728 <work_size+0x70>
    3724:	2d000693          	li	a3,720
    3728:	40e68633          	sub	a2,a3,a4
    372c:	02d75063          	bge	a4,a3,374c <work_size+0x94>
    3730:	02f60733          	mul	a4,a2,a5
    3734:	02f61633          	mulh	a2,a2,a5
    3738:	00e887b3          	add	a5,a7,a4
    373c:	0117b733          	sltu	a4,a5,a7
    3740:	00078893          	mv	a7,a5
    3744:	00ce0633          	add	a2,t3,a2
    3748:	00c70e33          	add	t3,a4,a2
    374c:	01058593          	addi	a1,a1,16
    3750:	f8b812e3          	bne	a6,a1,36d4 <work_size+0x1c>
    3754:	000e0463          	beqz	t3,375c <work_size+0xa4>
    3758:	fff00893          	li	a7,-1
    375c:	00088513          	mv	a0,a7
    3760:	00008067          	ret
    3764:	000e1537          	lui	a0,0xe1
    3768:	00008067          	ret

0000376c <game_export.constprop.0>:
    376c:	00051463          	bnez	a0,3774 <game_export.constprop.0+0x8>
    3770:	6f40106f          	j	4e64 <game_export.constprop.0+0x16f8>
    3774:	00059463          	bnez	a1,377c <game_export.constprop.0+0x10>
    3778:	6ec0106f          	j	4e64 <game_export.constprop.0+0x16f8>
    377c:	00007337          	lui	t1,0x7
    3780:	000127b7          	lui	a5,0x12
    3784:	11430313          	addi	t1,t1,276 # 7114 <game>
    3788:	00f306b3          	add	a3,t1,a5
    378c:	0346de83          	lhu	t4,52(a3)
    3790:	f9010113          	addi	sp,sp,-112
    3794:	000017b7          	lui	a5,0x1
    3798:	06812623          	sw	s0,108(sp)
    379c:	06912423          	sw	s1,104(sp)
    37a0:	07212223          	sw	s2,100(sp)
    37a4:	07312023          	sw	s3,96(sp)
    37a8:	05412e23          	sw	s4,92(sp)
    37ac:	05512c23          	sw	s5,88(sp)
    37b0:	05612a23          	sw	s6,84(sp)
    37b4:	05712823          	sw	s7,80(sp)
    37b8:	05812623          	sw	s8,76(sp)
    37bc:	05912423          	sw	s9,72(sp)
    37c0:	05a12223          	sw	s10,68(sp)
    37c4:	05b12023          	sw	s11,64(sp)
    37c8:	00d12823          	sw	a3,16(sp)
    37cc:	83078793          	addi	a5,a5,-2000 # 830 <CUSTOM2+0x7d5>
    37d0:	020e8713          	addi	a4,t4,32
    37d4:	00e7f463          	bgeu	a5,a4,37dc <game_export.constprop.0+0x70>
    37d8:	6a00106f          	j	4e78 <game_export.constprop.0+0x170c>
    37dc:	03c6db83          	lhu	s7,60(a3)
    37e0:	1e0b8463          	beqz	s7,39c8 <game_export.constprop.0+0x25c>
    37e4:	00061463          	bnez	a2,37ec <game_export.constprop.0+0x80>
    37e8:	4580106f          	j	4c40 <game_export.constprop.0+0x14d4>
    37ec:	04062783          	lw	a5,64(a2)
    37f0:	00078463          	beqz	a5,37f8 <game_export.constprop.0+0x8c>
    37f4:	44c0106f          	j	4c40 <game_export.constprop.0+0x14d4>
    37f8:	03062f03          	lw	t5,48(a2)
    37fc:	02862783          	lw	a5,40(a2)
    3800:	00ff6463          	bltu	t5,a5,3808 <game_export.constprop.0+0x9c>
    3804:	5cc0106f          	j	4dd0 <game_export.constprop.0+0x1664>
    3808:	000f0463          	beqz	t5,3810 <game_export.constprop.0+0xa4>
    380c:	5b80106f          	j	4dc4 <game_export.constprop.0+0x1658>
    3810:	01462703          	lw	a4,20(a2)
    3814:	00100793          	li	a5,1
    3818:	00062803          	lw	a6,0(a2)
    381c:	01862f83          	lw	t6,24(a2)
    3820:	01c62e03          	lw	t3,28(a2)
    3824:	00e7e463          	bltu	a5,a4,382c <game_export.constprop.0+0xc0>
    3828:	5a80106f          	j	4dd0 <game_export.constprop.0+0x1664>
    382c:	02885783          	lhu	a5,40(a6)
    3830:	00079463          	bnez	a5,3838 <game_export.constprop.0+0xcc>
    3834:	59c0106f          	j	4dd0 <game_export.constprop.0+0x1664>
    3838:	02a85683          	lhu	a3,42(a6)
    383c:	00069463          	bnez	a3,3844 <game_export.constprop.0+0xd8>
    3840:	5900106f          	j	4dd0 <game_export.constprop.0+0x1664>
    3844:	02e84883          	lbu	a7,46(a6)
    3848:	00300713          	li	a4,3
    384c:	01177463          	bgeu	a4,a7,3854 <game_export.constprop.0+0xe8>
    3850:	5800106f          	j	4dd0 <game_export.constprop.0+0x1664>
    3854:	02082703          	lw	a4,32(a6)
    3858:	07f77713          	andi	a4,a4,127
    385c:	00070463          	beqz	a4,3864 <game_export.constprop.0+0xf8>
    3860:	5700106f          	j	4dd0 <game_export.constprop.0+0x1664>
    3864:	02482703          	lw	a4,36(a6)
    3868:	00f77293          	andi	t0,a4,15
    386c:	00028463          	beqz	t0,3874 <game_export.constprop.0+0x108>
    3870:	5600106f          	j	4dd0 <game_export.constprop.0+0x1664>
    3874:	00179293          	slli	t0,a5,0x1
    3878:	00577463          	bgeu	a4,t0,3880 <game_export.constprop.0+0x114>
    387c:	5540106f          	j	4dd0 <game_export.constprop.0+0x1664>
    3880:	03482703          	lw	a4,52(a6)
    3884:	00070463          	beqz	a4,388c <game_export.constprop.0+0x120>
    3888:	5480106f          	j	4dd0 <game_export.constprop.0+0x1664>
    388c:	03882703          	lw	a4,56(a6)
    3890:	00070463          	beqz	a4,3898 <game_export.constprop.0+0x12c>
    3894:	53c0106f          	j	4dd0 <game_export.constprop.0+0x1664>
    3898:	03c82703          	lw	a4,60(a6)
    389c:	00070463          	beqz	a4,38a4 <game_export.constprop.0+0x138>
    38a0:	5300106f          	j	4dd0 <game_export.constprop.0+0x1664>
    38a4:	1c078793          	addi	a5,a5,448
    38a8:	00ffd463          	bge	t6,a5,38b0 <game_export.constprop.0+0x144>
    38ac:	000f8793          	mv	a5,t6
    38b0:	1c000713          	li	a4,448
    38b4:	00f74463          	blt	a4,a5,38bc <game_export.constprop.0+0x150>
    38b8:	3680106f          	j	4c20 <game_export.constprop.0+0x14b4>
    38bc:	04068693          	addi	a3,a3,64
    38c0:	00de5463          	bge	t3,a3,38c8 <game_export.constprop.0+0x15c>
    38c4:	5740106f          	j	4e38 <game_export.constprop.0+0x16cc>
    38c8:	04000713          	li	a4,64
    38cc:	00d74463          	blt	a4,a3,38d4 <game_export.constprop.0+0x168>
    38d0:	3500106f          	j	4c20 <game_export.constprop.0+0x14b4>
    38d4:	fc068e13          	addi	t3,a3,-64
    38d8:	e4078713          	addi	a4,a5,-448
    38dc:	03c70733          	mul	a4,a4,t3
    38e0:	03c62e03          	lw	t3,60(a2)
    38e4:	00ee0733          	add	a4,t3,a4
    38e8:	01c77463          	bgeu	a4,t3,38f0 <game_export.constprop.0+0x184>
    38ec:	fff00713          	li	a4,-1
    38f0:	02e62e23          	sw	a4,60(a2)
    38f4:	0028f893          	andi	a7,a7,2
    38f8:	02f84703          	lbu	a4,47(a6)
    38fc:	00088663          	beqz	a7,3908 <game_export.constprop.0+0x19c>
    3900:	00071463          	bnez	a4,3908 <game_export.constprop.0+0x19c>
    3904:	31c0106f          	j	4c20 <game_export.constprop.0+0x14b4>
    3908:	fff78793          	addi	a5,a5,-1
    390c:	0067d893          	srli	a7,a5,0x6
    3910:	fff68693          	addi	a3,a3,-1
    3914:	0066de13          	srli	t3,a3,0x6
    3918:	ffa88713          	addi	a4,a7,-6 # e0ffa <__freertos_irq_stack_top+0xc6e9a>
    391c:	03c70733          	mul	a4,a4,t3
    3920:	01062683          	lw	a3,16(a2)
    3924:	03862f83          	lw	t6,56(a2)
    3928:	02c62783          	lw	a5,44(a2)
    392c:	003f1813          	slli	a6,t5,0x3
    3930:	010686b3          	add	a3,a3,a6
    3934:	001f0f13          	addi	t5,t5,1
    3938:	fff00813          	li	a6,-1
    393c:	03e62823          	sw	t5,48(a2)
    3940:	02062a23          	sw	zero,52(a2)
    3944:	0106a023          	sw	a6,0(a3)
    3948:	41f787b3          	sub	a5,a5,t6
    394c:	00e7f463          	bgeu	a5,a4,3954 <game_export.constprop.0+0x1e8>
    3950:	5600106f          	j	4eb0 <game_export.constprop.0+0x1744>
    3954:	00c62283          	lw	t0,12(a2)
    3958:	02062383          	lw	t2,32(a2)
    395c:	01089813          	slli	a6,a7,0x10
    3960:	010e1793          	slli	a5,t3,0x10
    3964:	01f70733          	add	a4,a4,t6
    3968:	00786813          	ori	a6,a6,7
    396c:	0017e793          	ori	a5,a5,1
    3970:	02e62c23          	sw	a4,56(a2)
    3974:	0106a023          	sw	a6,0(a3)
    3978:	00f6a223          	sw	a5,4(a3)
    397c:	00038f13          	mv	t5,t2
    3980:	00100f93          	li	t6,1
    3984:	01c28293          	addi	t0,t0,28
    3988:	002f1793          	slli	a5,t5,0x2
    398c:	00f287b3          	add	a5,t0,a5
    3990:	00700693          	li	a3,7
    3994:	0007a703          	lw	a4,0(a5)
    3998:	00478793          	addi	a5,a5,4
    399c:	00068813          	mv	a6,a3
    39a0:	00170713          	addi	a4,a4,1
    39a4:	fee7ae23          	sw	a4,-4(a5)
    39a8:	00168693          	addi	a3,a3,1
    39ac:	ff0894e3          	bne	a7,a6,3994 <game_export.constprop.0+0x228>
    39b0:	001f8793          	addi	a5,t6,1
    39b4:	007f0f33          	add	t5,t5,t2
    39b8:	01fe1463          	bne	t3,t6,39c0 <game_export.constprop.0+0x254>
    39bc:	2840106f          	j	4c40 <game_export.constprop.0+0x14d4>
    39c0:	00078f93          	mv	t6,a5
    39c4:	fc5ff06f          	j	3988 <game_export.constprop.0+0x21c>
    39c8:	00058713          	mv	a4,a1
    39cc:	00100f93          	li	t6,1
    39d0:	00000f13          	li	t5,0
    39d4:	320e8663          	beqz	t4,3d00 <game_export.constprop.0+0x594>
    39d8:	00017837          	lui	a6,0x17
    39dc:	11480813          	addi	a6,a6,276 # 17114 <game_runtime.c.5770da7d+0xd50b>
    39e0:	001e9e93          	slli	t4,t4,0x1
    39e4:	000109b7          	lui	s3,0x10
    39e8:	01d80fb3          	add	t6,a6,t4
    39ec:	00100413          	li	s0,1
    39f0:	3bf00913          	li	s2,959
    39f4:	2cf00a13          	li	s4,719
    39f8:	fff98993          	addi	s3,s3,-1 # ffff <game_runtime.c.5770da7d+0x63f6>
    39fc:	00ff0ab7          	lui	s5,0xff0
    3a00:	00085e83          	lhu	t4,0(a6)
    3a04:	005e9e13          	slli	t3,t4,0x5
    3a08:	01c307b3          	add	a5,t1,t3
    3a0c:	01a7c703          	lbu	a4,26(a5)
    3a10:	00871463          	bne	a4,s0,3a18 <game_export.constprop.0+0x2ac>
    3a14:	0140106f          	j	4a28 <game_export.constprop.0+0x12bc>
    3a18:	01b7c683          	lbu	a3,27(a5)
    3a1c:	00268693          	addi	a3,a3,2
    3a20:	00569293          	slli	t0,a3,0x5
    3a24:	01c307b3          	add	a5,t1,t3
    3a28:	0007a783          	lw	a5,0(a5)
    3a2c:	4087d713          	srai	a4,a5,0x8
    3a30:	0007d863          	bgez	a5,3a40 <game_export.constprop.0+0x2d4>
    3a34:	fff7c713          	not	a4,a5
    3a38:	00875713          	srli	a4,a4,0x8
    3a3c:	fff74713          	not	a4,a4
    3a40:	005503b3          	add	t2,a0,t0
    3a44:	0083d883          	lhu	a7,8(t2)
    3a48:	01c307b3          	add	a5,t1,t3
    3a4c:	0047a783          	lw	a5,4(a5)
    3a50:	0018d493          	srli	s1,a7,0x1
    3a54:	40970733          	sub	a4,a4,s1
    3a58:	7c07c0e3          	bltz	a5,4a18 <game_export.constprop.0+0x12ac>
    3a5c:	4087d793          	srai	a5,a5,0x8
    3a60:	00e888b3          	add	a7,a7,a4
    3a64:	29105463          	blez	a7,3cec <game_export.constprop.0+0x580>
    3a68:	00a3d383          	lhu	t2,10(t2)
    3a6c:	0013d893          	srli	a7,t2,0x1
    3a70:	411788b3          	sub	a7,a5,a7
    3a74:	011383b3          	add	t2,t2,a7
    3a78:	26705a63          	blez	t2,3cec <game_export.constprop.0+0x580>
    3a7c:	26e94863          	blt	s2,a4,3cec <game_export.constprop.0+0x580>
    3a80:	271a4663          	blt	s4,a7,3cec <game_export.constprop.0+0x580>
    3a84:	01c30e33          	add	t3,t1,t3
    3a88:	010e2383          	lw	t2,16(t3)
    3a8c:	00b39393          	slli	t2,t2,0xb
    3a90:	01d3e3b3          	or	t2,t2,t4
    3a94:	22060663          	beqz	a2,3cc0 <game_export.constprop.0+0x554>
    3a98:	04062783          	lw	a5,64(a2)
    3a9c:	22079263          	bnez	a5,3cc0 <game_export.constprop.0+0x554>
    3aa0:	03062b03          	lw	s6,48(a2)
    3aa4:	02862783          	lw	a5,40(a2)
    3aa8:	00fb6463          	bltu	s6,a5,3ab0 <game_export.constprop.0+0x344>
    3aac:	3940106f          	j	4e40 <game_export.constprop.0+0x16d4>
    3ab0:	000b0863          	beqz	s6,3ac0 <game_export.constprop.0+0x354>
    3ab4:	03462783          	lw	a5,52(a2)
    3ab8:	00ff7463          	bgeu	t5,a5,3ac0 <game_export.constprop.0+0x354>
    3abc:	3840106f          	j	4e40 <game_export.constprop.0+0x16d4>
    3ac0:	01462e03          	lw	t3,20(a2)
    3ac4:	00062783          	lw	a5,0(a2)
    3ac8:	01862d03          	lw	s10,24(a2)
    3acc:	01c62c03          	lw	s8,28(a2)
    3ad0:	01c6e463          	bltu	a3,t3,3ad8 <game_export.constprop.0+0x36c>
    3ad4:	36c0106f          	j	4e40 <game_export.constprop.0+0x16d4>
    3ad8:	005787b3          	add	a5,a5,t0
    3adc:	0087de03          	lhu	t3,8(a5)
    3ae0:	000e1463          	bnez	t3,3ae8 <game_export.constprop.0+0x37c>
    3ae4:	35c0106f          	j	4e40 <game_export.constprop.0+0x16d4>
    3ae8:	00a7d483          	lhu	s1,10(a5)
    3aec:	00049463          	bnez	s1,3af4 <game_export.constprop.0+0x388>
    3af0:	3500106f          	j	4e40 <game_export.constprop.0+0x16d4>
    3af4:	00e7cc83          	lbu	s9,14(a5)
    3af8:	00300e93          	li	t4,3
    3afc:	019ef463          	bgeu	t4,s9,3b04 <game_export.constprop.0+0x398>
    3b00:	3400106f          	j	4e40 <game_export.constprop.0+0x16d4>
    3b04:	0007ae83          	lw	t4,0(a5)
    3b08:	07fefe93          	andi	t4,t4,127
    3b0c:	000e8463          	beqz	t4,3b14 <game_export.constprop.0+0x3a8>
    3b10:	3300106f          	j	4e40 <game_export.constprop.0+0x16d4>
    3b14:	0047ae83          	lw	t4,4(a5)
    3b18:	00fef293          	andi	t0,t4,15
    3b1c:	00028463          	beqz	t0,3b24 <game_export.constprop.0+0x3b8>
    3b20:	3200106f          	j	4e40 <game_export.constprop.0+0x16d4>
    3b24:	001e1293          	slli	t0,t3,0x1
    3b28:	005ef463          	bgeu	t4,t0,3b30 <game_export.constprop.0+0x3c4>
    3b2c:	3140106f          	j	4e40 <game_export.constprop.0+0x16d4>
    3b30:	0147ae83          	lw	t4,20(a5)
    3b34:	000e8463          	beqz	t4,3b3c <game_export.constprop.0+0x3d0>
    3b38:	3080106f          	j	4e40 <game_export.constprop.0+0x16d4>
    3b3c:	0187ae83          	lw	t4,24(a5)
    3b40:	000e8463          	beqz	t4,3b48 <game_export.constprop.0+0x3dc>
    3b44:	2fc0106f          	j	4e40 <game_export.constprop.0+0x16d4>
    3b48:	01c7ae83          	lw	t4,28(a5)
    3b4c:	000e8463          	beqz	t4,3b54 <game_export.constprop.0+0x3e8>
    3b50:	2f00106f          	j	4e40 <game_export.constprop.0+0x16d4>
    3b54:	01071293          	slli	t0,a4,0x10
    3b58:	4102d293          	srai	t0,t0,0x10
    3b5c:	fff2ce93          	not	t4,t0
    3b60:	41fede93          	srai	t4,t4,0x1f
    3b64:	005e0e33          	add	t3,t3,t0
    3b68:	01d2f2b3          	and	t0,t0,t4
    3b6c:	01cd5463          	bge	s10,t3,3b74 <game_export.constprop.0+0x408>
    3b70:	000d0e13          	mv	t3,s10
    3b74:	13c2d663          	bge	t0,t3,3ca0 <game_export.constprop.0+0x534>
    3b78:	01089e93          	slli	t4,a7,0x10
    3b7c:	410ede93          	srai	t4,t4,0x10
    3b80:	fffecd13          	not	s10,t4
    3b84:	41fd5d13          	srai	s10,s10,0x1f
    3b88:	01d484b3          	add	s1,s1,t4
    3b8c:	01aefeb3          	and	t4,t4,s10
    3b90:	009c5463          	bge	s8,s1,3b98 <game_export.constprop.0+0x42c>
    3b94:	1ec0106f          	j	4d80 <game_export.constprop.0+0x1614>
    3b98:	109ed463          	bge	t4,s1,3ca0 <game_export.constprop.0+0x534>
    3b9c:	41d48d33          	sub	s10,s1,t4
    3ba0:	405e0c33          	sub	s8,t3,t0
    3ba4:	03ac0c33          	mul	s8,s8,s10
    3ba8:	03c62d03          	lw	s10,60(a2)
    3bac:	018d0c33          	add	s8,s10,s8
    3bb0:	01ac7463          	bgeu	s8,s10,3bb8 <game_export.constprop.0+0x44c>
    3bb4:	fff00c13          	li	s8,-1
    3bb8:	03862e23          	sw	s8,60(a2)
    3bbc:	002cfc93          	andi	s9,s9,2
    3bc0:	00f7c783          	lbu	a5,15(a5)
    3bc4:	000c8463          	beqz	s9,3bcc <game_export.constprop.0+0x460>
    3bc8:	0c078c63          	beqz	a5,3ca0 <game_export.constprop.0+0x534>
    3bcc:	00100793          	li	a5,1
    3bd0:	0062d293          	srli	t0,t0,0x6
    3bd4:	006ede93          	srli	t4,t4,0x6
    3bd8:	fffe0e13          	addi	t3,t3,-1
    3bdc:	fff48493          	addi	s1,s1,-1
    3be0:	40578cb3          	sub	s9,a5,t0
    3be4:	41d78c33          	sub	s8,a5,t4
    3be8:	006e5e13          	srli	t3,t3,0x6
    3bec:	0064d493          	srli	s1,s1,0x6
    3bf0:	01cc87b3          	add	a5,s9,t3
    3bf4:	009c0c33          	add	s8,s8,s1
    3bf8:	038787b3          	mul	a5,a5,s8
    3bfc:	01062d83          	lw	s11,16(a2)
    3c00:	03862c83          	lw	s9,56(a2)
    3c04:	02c62d03          	lw	s10,44(a2)
    3c08:	003b1c13          	slli	s8,s6,0x3
    3c0c:	001b0b13          	addi	s6,s6,1
    3c10:	018d8c33          	add	s8,s11,s8
    3c14:	03662823          	sw	s6,48(a2)
    3c18:	fff00b13          	li	s6,-1
    3c1c:	03e62a23          	sw	t5,52(a2)
    3c20:	016c2023          	sw	s6,0(s8)
    3c24:	419d0d33          	sub	s10,s10,s9
    3c28:	00fd7463          	bgeu	s10,a5,3c30 <game_export.constprop.0+0x4c4>
    3c2c:	2600106f          	j	4e8c <game_export.constprop.0+0x1720>
    3c30:	010e1d13          	slli	s10,t3,0x10
    3c34:	01049b13          	slli	s6,s1,0x10
    3c38:	01978cb3          	add	s9,a5,s9
    3c3c:	005d6d33          	or	s10,s10,t0
    3c40:	01db67b3          	or	a5,s6,t4
    3c44:	03962c23          	sw	s9,56(a2)
    3c48:	01ac2023          	sw	s10,0(s8)
    3c4c:	00fc2223          	sw	a5,4(s8)
    3c50:	07d4e863          	bltu	s1,t4,3cc0 <game_export.constprop.0+0x554>
    3c54:	025e6e63          	bltu	t3,t0,3c90 <game_export.constprop.0+0x524>
    3c58:	02062b03          	lw	s6,32(a2)
    3c5c:	00c62783          	lw	a5,12(a2)
    3c60:	00028c13          	mv	s8,t0
    3c64:	036e8b33          	mul	s6,t4,s6
    3c68:	005b0b33          	add	s6,s6,t0
    3c6c:	002b1b13          	slli	s6,s6,0x2
    3c70:	016787b3          	add	a5,a5,s6
    3c74:	0007ab03          	lw	s6,0(a5)
    3c78:	00478793          	addi	a5,a5,4
    3c7c:	000c0c93          	mv	s9,s8
    3c80:	001b0b13          	addi	s6,s6,1
    3c84:	ff67ae23          	sw	s6,-4(a5)
    3c88:	001c0c13          	addi	s8,s8,1
    3c8c:	ff9e14e3          	bne	t3,s9,3c74 <game_export.constprop.0+0x508>
    3c90:	001e8793          	addi	a5,t4,1
    3c94:	03d48663          	beq	s1,t4,3cc0 <game_export.constprop.0+0x554>
    3c98:	00078e93          	mv	t4,a5
    3c9c:	fb9ff06f          	j	3c54 <game_export.constprop.0+0x4e8>
    3ca0:	01062783          	lw	a5,16(a2)
    3ca4:	003b1e13          	slli	t3,s6,0x3
    3ca8:	001b0b13          	addi	s6,s6,1
    3cac:	01c787b3          	add	a5,a5,t3
    3cb0:	fff00e13          	li	t3,-1
    3cb4:	03662823          	sw	s6,48(a2)
    3cb8:	03e62a23          	sw	t5,52(a2)
    3cbc:	01c7a023          	sw	t3,0(a5)
    3cc0:	004f1793          	slli	a5,t5,0x4
    3cc4:	01377733          	and	a4,a4,s3
    3cc8:	01089893          	slli	a7,a7,0x10
    3ccc:	00f587b3          	add	a5,a1,a5
    3cd0:	01176733          	or	a4,a4,a7
    3cd4:	0156e6b3          	or	a3,a3,s5
    3cd8:	01e7a423          	sw	t5,8(a5)
    3cdc:	00e7a023          	sw	a4,0(a5)
    3ce0:	00d7a223          	sw	a3,4(a5)
    3ce4:	0077a623          	sw	t2,12(a5)
    3ce8:	001f0f13          	addi	t5,t5,1
    3cec:	00280813          	addi	a6,a6,2
    3cf0:	d10f98e3          	bne	t6,a6,3a00 <game_export.constprop.0+0x294>
    3cf4:	004f1713          	slli	a4,t5,0x4
    3cf8:	00e58733          	add	a4,a1,a4
    3cfc:	001f0f93          	addi	t6,t5,1
    3d00:	01012683          	lw	a3,16(sp)
    3d04:	0436c503          	lbu	a0,67(a3)
    3d08:	2a051663          	bnez	a0,3fb4 <game_export.constprop.0+0x848>
    3d0c:	0466c783          	lbu	a5,70(a3)
    3d10:	00079863          	bnez	a5,3d20 <game_export.constprop.0+0x5b4>
    3d14:	0386d783          	lhu	a5,56(a3)
    3d18:	00078463          	beqz	a5,3d20 <game_export.constprop.0+0x5b4>
    3d1c:	0980106f          	j	4db4 <game_export.constprop.0+0x1648>
    3d20:	01012783          	lw	a5,16(sp)
    3d24:	02c7a783          	lw	a5,44(a5)
    3d28:	4087d813          	srai	a6,a5,0x8
    3d2c:	0007d863          	bgez	a5,3d3c <game_export.constprop.0+0x5d0>
    3d30:	fff7c813          	not	a6,a5
    3d34:	00885813          	srli	a6,a6,0x8
    3d38:	fff84813          	not	a6,a6
    3d3c:	01012783          	lw	a5,16(sp)
    3d40:	ff080813          	addi	a6,a6,-16
    3d44:	0307a783          	lw	a5,48(a5)
    3d48:	0007d463          	bgez	a5,3d50 <game_export.constprop.0+0x5e4>
    3d4c:	09c0106f          	j	4de8 <game_export.constprop.0+0x167c>
    3d50:	4087d793          	srai	a5,a5,0x8
    3d54:	ff078313          	addi	t1,a5,-16
    3d58:	22060063          	beqz	a2,3f78 <game_export.constprop.0+0x80c>
    3d5c:	04062783          	lw	a5,64(a2)
    3d60:	20079c63          	bnez	a5,3f78 <game_export.constprop.0+0x80c>
    3d64:	03062283          	lw	t0,48(a2)
    3d68:	02862783          	lw	a5,40(a2)
    3d6c:	00f2e463          	bltu	t0,a5,3d74 <game_export.constprop.0+0x608>
    3d70:	1280106f          	j	4e98 <game_export.constprop.0+0x172c>
    3d74:	00028863          	beqz	t0,3d84 <game_export.constprop.0+0x618>
    3d78:	03462783          	lw	a5,52(a2)
    3d7c:	00ff7463          	bgeu	t5,a5,3d84 <game_export.constprop.0+0x618>
    3d80:	1180106f          	j	4e98 <game_export.constprop.0+0x172c>
    3d84:	01462783          	lw	a5,20(a2)
    3d88:	00062883          	lw	a7,0(a2)
    3d8c:	01862e03          	lw	t3,24(a2)
    3d90:	01c62903          	lw	s2,28(a2)
    3d94:	00079463          	bnez	a5,3d9c <game_export.constprop.0+0x630>
    3d98:	1000106f          	j	4e98 <game_export.constprop.0+0x172c>
    3d9c:	0088d783          	lhu	a5,8(a7)
    3da0:	00079463          	bnez	a5,3da8 <game_export.constprop.0+0x63c>
    3da4:	0f40106f          	j	4e98 <game_export.constprop.0+0x172c>
    3da8:	00a8de83          	lhu	t4,10(a7)
    3dac:	000e9463          	bnez	t4,3db4 <game_export.constprop.0+0x648>
    3db0:	0e80106f          	j	4e98 <game_export.constprop.0+0x172c>
    3db4:	00e8c483          	lbu	s1,14(a7)
    3db8:	00300693          	li	a3,3
    3dbc:	0096f463          	bgeu	a3,s1,3dc4 <game_export.constprop.0+0x658>
    3dc0:	0d80106f          	j	4e98 <game_export.constprop.0+0x172c>
    3dc4:	0008a683          	lw	a3,0(a7)
    3dc8:	07f6f693          	andi	a3,a3,127
    3dcc:	00068463          	beqz	a3,3dd4 <game_export.constprop.0+0x668>
    3dd0:	0c80106f          	j	4e98 <game_export.constprop.0+0x172c>
    3dd4:	0048a683          	lw	a3,4(a7)
    3dd8:	00f6f393          	andi	t2,a3,15
    3ddc:	00038463          	beqz	t2,3de4 <game_export.constprop.0+0x678>
    3de0:	0b80106f          	j	4e98 <game_export.constprop.0+0x172c>
    3de4:	00179393          	slli	t2,a5,0x1
    3de8:	0076f463          	bgeu	a3,t2,3df0 <game_export.constprop.0+0x684>
    3dec:	0ac0106f          	j	4e98 <game_export.constprop.0+0x172c>
    3df0:	0148a683          	lw	a3,20(a7)
    3df4:	00068463          	beqz	a3,3dfc <game_export.constprop.0+0x690>
    3df8:	0a00106f          	j	4e98 <game_export.constprop.0+0x172c>
    3dfc:	0188a683          	lw	a3,24(a7)
    3e00:	00068463          	beqz	a3,3e08 <game_export.constprop.0+0x69c>
    3e04:	0940106f          	j	4e98 <game_export.constprop.0+0x172c>
    3e08:	01c8a683          	lw	a3,28(a7)
    3e0c:	00068463          	beqz	a3,3e14 <game_export.constprop.0+0x6a8>
    3e10:	0880106f          	j	4e98 <game_export.constprop.0+0x172c>
    3e14:	01081393          	slli	t2,a6,0x10
    3e18:	4103d393          	srai	t2,t2,0x10
    3e1c:	fff3c693          	not	a3,t2
    3e20:	41f6d693          	srai	a3,a3,0x1f
    3e24:	007787b3          	add	a5,a5,t2
    3e28:	00d3f3b3          	and	t2,t2,a3
    3e2c:	00fe5463          	bge	t3,a5,3e34 <game_export.constprop.0+0x6c8>
    3e30:	000e0793          	mv	a5,t3
    3e34:	12f3d263          	bge	t2,a5,3f58 <game_export.constprop.0+0x7ec>
    3e38:	01031e13          	slli	t3,t1,0x10
    3e3c:	410e5e13          	srai	t3,t3,0x10
    3e40:	fffe4413          	not	s0,t3
    3e44:	41f45413          	srai	s0,s0,0x1f
    3e48:	01ce8eb3          	add	t4,t4,t3
    3e4c:	008e7e33          	and	t3,t3,s0
    3e50:	7dd94ee3          	blt	s2,t4,4e2c <game_export.constprop.0+0x16c0>
    3e54:	11de5263          	bge	t3,t4,3f58 <game_export.constprop.0+0x7ec>
    3e58:	41ce8433          	sub	s0,t4,t3
    3e5c:	407786b3          	sub	a3,a5,t2
    3e60:	028686b3          	mul	a3,a3,s0
    3e64:	03c62403          	lw	s0,60(a2)
    3e68:	00d406b3          	add	a3,s0,a3
    3e6c:	0086f463          	bgeu	a3,s0,3e74 <game_export.constprop.0+0x708>
    3e70:	fff00693          	li	a3,-1
    3e74:	02d62e23          	sw	a3,60(a2)
    3e78:	0024f693          	andi	a3,s1,2
    3e7c:	00f8c883          	lbu	a7,15(a7)
    3e80:	00068463          	beqz	a3,3e88 <game_export.constprop.0+0x71c>
    3e84:	0c088a63          	beqz	a7,3f58 <game_export.constprop.0+0x7ec>
    3e88:	00100693          	li	a3,1
    3e8c:	fff78793          	addi	a5,a5,-1
    3e90:	0063d393          	srli	t2,t2,0x6
    3e94:	006e5e13          	srli	t3,t3,0x6
    3e98:	fffe8e93          	addi	t4,t4,-1
    3e9c:	0067d893          	srli	a7,a5,0x6
    3ea0:	006ede93          	srli	t4,t4,0x6
    3ea4:	407687b3          	sub	a5,a3,t2
    3ea8:	41c686b3          	sub	a3,a3,t3
    3eac:	01d686b3          	add	a3,a3,t4
    3eb0:	011787b3          	add	a5,a5,a7
    3eb4:	02d787b3          	mul	a5,a5,a3
    3eb8:	01062403          	lw	s0,16(a2)
    3ebc:	03862483          	lw	s1,56(a2)
    3ec0:	02c62683          	lw	a3,44(a2)
    3ec4:	00329913          	slli	s2,t0,0x3
    3ec8:	00128293          	addi	t0,t0,1
    3ecc:	01240433          	add	s0,s0,s2
    3ed0:	02562823          	sw	t0,48(a2)
    3ed4:	fff00293          	li	t0,-1
    3ed8:	03e62a23          	sw	t5,52(a2)
    3edc:	00542023          	sw	t0,0(s0)
    3ee0:	409686b3          	sub	a3,a3,s1
    3ee4:	7ef6e2e3          	bltu	a3,a5,4ec8 <game_export.constprop.0+0x175c>
    3ee8:	01089293          	slli	t0,a7,0x10
    3eec:	010e9693          	slli	a3,t4,0x10
    3ef0:	009787b3          	add	a5,a5,s1
    3ef4:	0072e2b3          	or	t0,t0,t2
    3ef8:	01c6e6b3          	or	a3,a3,t3
    3efc:	02f62c23          	sw	a5,56(a2)
    3f00:	00542023          	sw	t0,0(s0)
    3f04:	00d42223          	sw	a3,4(s0)
    3f08:	07cee863          	bltu	t4,t3,3f78 <game_export.constprop.0+0x80c>
    3f0c:	0278ee63          	bltu	a7,t2,3f48 <game_export.constprop.0+0x7dc>
    3f10:	02062683          	lw	a3,32(a2)
    3f14:	00c62783          	lw	a5,12(a2)
    3f18:	00038293          	mv	t0,t2
    3f1c:	02de06b3          	mul	a3,t3,a3
    3f20:	007686b3          	add	a3,a3,t2
    3f24:	00269693          	slli	a3,a3,0x2
    3f28:	00d787b3          	add	a5,a5,a3
    3f2c:	0007a683          	lw	a3,0(a5)
    3f30:	00478793          	addi	a5,a5,4
    3f34:	00028413          	mv	s0,t0
    3f38:	00168693          	addi	a3,a3,1
    3f3c:	fed7ae23          	sw	a3,-4(a5)
    3f40:	00128293          	addi	t0,t0,1
    3f44:	fe8894e3          	bne	a7,s0,3f2c <game_export.constprop.0+0x7c0>
    3f48:	001e0793          	addi	a5,t3,1
    3f4c:	03ce8663          	beq	t4,t3,3f78 <game_export.constprop.0+0x80c>
    3f50:	00078e13          	mv	t3,a5
    3f54:	fb9ff06f          	j	3f0c <game_export.constprop.0+0x7a0>
    3f58:	01062783          	lw	a5,16(a2)
    3f5c:	00329693          	slli	a3,t0,0x3
    3f60:	00128293          	addi	t0,t0,1
    3f64:	00d787b3          	add	a5,a5,a3
    3f68:	fff00693          	li	a3,-1
    3f6c:	02562823          	sw	t0,48(a2)
    3f70:	03e62a23          	sw	t5,52(a2)
    3f74:	00d7a023          	sw	a3,0(a5)
    3f78:	01081793          	slli	a5,a6,0x10
    3f7c:	0107d793          	srli	a5,a5,0x10
    3f80:	01031313          	slli	t1,t1,0x10
    3f84:	0067e7b3          	or	a5,a5,t1
    3f88:	00f72023          	sw	a5,0(a4)
    3f8c:	00ff07b7          	lui	a5,0xff0
    3f90:	00f72223          	sw	a5,4(a4)
    3f94:	ff0007b7          	lui	a5,0xff000
    3f98:	004f9693          	slli	a3,t6,0x4
    3f9c:	00278793          	addi	a5,a5,2 # ff000002 <__freertos_irq_stack_top+0xfefe5ea2>
    3fa0:	01e72423          	sw	t5,8(a4)
    3fa4:	00f72623          	sw	a5,12(a4)
    3fa8:	000f8f13          	mv	t5,t6
    3fac:	00d58733          	add	a4,a1,a3
    3fb0:	001f8f93          	addi	t6,t6,1
    3fb4:	0c060063          	beqz	a2,4074 <game_export.constprop.0+0x908>
    3fb8:	04062783          	lw	a5,64(a2)
    3fbc:	0a079c63          	bnez	a5,4074 <game_export.constprop.0+0x908>
    3fc0:	03062303          	lw	t1,48(a2)
    3fc4:	02862783          	lw	a5,40(a2)
    3fc8:	6af372e3          	bgeu	t1,a5,4e6c <game_export.constprop.0+0x1700>
    3fcc:	00030663          	beqz	t1,3fd8 <game_export.constprop.0+0x86c>
    3fd0:	03462783          	lw	a5,52(a2)
    3fd4:	68ff6ce3          	bltu	t5,a5,4e6c <game_export.constprop.0+0x1700>
    3fd8:	01462683          	lw	a3,20(a2)
    3fdc:	01500793          	li	a5,21
    3fe0:	00062803          	lw	a6,0(a2)
    3fe4:	01862383          	lw	t2,24(a2)
    3fe8:	01c62883          	lw	a7,28(a2)
    3fec:	68d7f0e3          	bgeu	a5,a3,4e6c <game_export.constprop.0+0x1700>
    3ff0:	2a885783          	lhu	a5,680(a6)
    3ff4:	66078ce3          	beqz	a5,4e6c <game_export.constprop.0+0x1700>
    3ff8:	2aa85683          	lhu	a3,682(a6)
    3ffc:	660688e3          	beqz	a3,4e6c <game_export.constprop.0+0x1700>
    4000:	2ae84283          	lbu	t0,686(a6)
    4004:	00300e13          	li	t3,3
    4008:	665e62e3          	bltu	t3,t0,4e6c <game_export.constprop.0+0x1700>
    400c:	2a082e03          	lw	t3,672(a6)
    4010:	07fe7e13          	andi	t3,t3,127
    4014:	640e1ce3          	bnez	t3,4e6c <game_export.constprop.0+0x1700>
    4018:	2a482e03          	lw	t3,676(a6)
    401c:	00fe7e93          	andi	t4,t3,15
    4020:	640e96e3          	bnez	t4,4e6c <game_export.constprop.0+0x1700>
    4024:	00179e93          	slli	t4,a5,0x1
    4028:	65de62e3          	bltu	t3,t4,4e6c <game_export.constprop.0+0x1700>
    402c:	2b482e03          	lw	t3,692(a6)
    4030:	620e1ee3          	bnez	t3,4e6c <game_export.constprop.0+0x1700>
    4034:	2b882e03          	lw	t3,696(a6)
    4038:	620e1ae3          	bnez	t3,4e6c <game_export.constprop.0+0x1700>
    403c:	2bc82e83          	lw	t4,700(a6)
    4040:	620e96e3          	bnez	t4,4e6c <game_export.constprop.0+0x1700>
    4044:	3c078793          	addi	a5,a5,960
    4048:	52f3c4e3          	blt	t2,a5,4d70 <game_export.constprop.0+0x1604>
    404c:	3c000e13          	li	t3,960
    4050:	42fe4ce3          	blt	t3,a5,4c88 <game_export.constprop.0+0x151c>
    4054:	01062683          	lw	a3,16(a2)
    4058:	00130793          	addi	a5,t1,1
    405c:	00331813          	slli	a6,t1,0x3
    4060:	010686b3          	add	a3,a3,a6
    4064:	02f62823          	sw	a5,48(a2)
    4068:	fff00793          	li	a5,-1
    406c:	03e62a23          	sw	t5,52(a2)
    4070:	00f6a023          	sw	a5,0(a3)
    4074:	01012683          	lw	a3,16(sp)
    4078:	00ff0937          	lui	s2,0xff0
    407c:	ff0007b7          	lui	a5,0xff000
    4080:	0406c683          	lbu	a3,64(a3)
    4084:	01590893          	addi	a7,s2,21 # ff0015 <__freertos_irq_stack_top+0xfd5eb5>
    4088:	00378813          	addi	a6,a5,3 # ff000003 <__freertos_irq_stack_top+0xfefe5ea3>
    408c:	3c000313          	li	t1,960
    4090:	00672023          	sw	t1,0(a4)
    4094:	01172223          	sw	a7,4(a4)
    4098:	01e72423          	sw	t5,8(a4)
    409c:	01072623          	sw	a6,12(a4)
    40a0:	20068863          	beqz	a3,42b0 <game_export.constprop.0+0xb44>
    40a4:	004f9813          	slli	a6,t6,0x4
    40a8:	000f8313          	mv	t1,t6
    40ac:	01078793          	addi	a5,a5,16
    40b0:	01058833          	add	a6,a1,a6
    40b4:	01f68fb3          	add	t6,a3,t6
    40b8:	3e800e13          	li	t3,1000
    40bc:	40678433          	sub	s0,a5,t1
    40c0:	00700c13          	li	s8,7
    40c4:	00300b13          	li	s6,3
    40c8:	fff00a13          	li	s4,-1
    40cc:	02800d13          	li	s10,40
    40d0:	00100c93          	li	s9,1
    40d4:	002809b7          	lui	s3,0x280
    40d8:	00790913          	addi	s2,s2,7
    40dc:	00640733          	add	a4,s0,t1
    40e0:	1a060663          	beqz	a2,428c <game_export.constprop.0+0xb20>
    40e4:	04062783          	lw	a5,64(a2)
    40e8:	1a079263          	bnez	a5,428c <game_export.constprop.0+0xb20>
    40ec:	03062883          	lw	a7,48(a2)
    40f0:	02862783          	lw	a5,40(a2)
    40f4:	52f8f0e3          	bgeu	a7,a5,4e14 <game_export.constprop.0+0x16a8>
    40f8:	00088663          	beqz	a7,4104 <game_export.constprop.0+0x998>
    40fc:	03462783          	lw	a5,52(a2)
    4100:	50f36ae3          	bltu	t1,a5,4e14 <game_export.constprop.0+0x16a8>
    4104:	01462783          	lw	a5,20(a2)
    4108:	00062683          	lw	a3,0(a2)
    410c:	01862a83          	lw	s5,24(a2)
    4110:	01c62483          	lw	s1,28(a2)
    4114:	50fc70e3          	bgeu	s8,a5,4e14 <game_export.constprop.0+0x16a8>
    4118:	0e86d783          	lhu	a5,232(a3)
    411c:	4e078ce3          	beqz	a5,4e14 <game_export.constprop.0+0x16a8>
    4120:	0ea6d383          	lhu	t2,234(a3)
    4124:	4e0388e3          	beqz	t2,4e14 <game_export.constprop.0+0x16a8>
    4128:	0ee6c283          	lbu	t0,238(a3)
    412c:	4e5b64e3          	bltu	s6,t0,4e14 <game_export.constprop.0+0x16a8>
    4130:	0e06ae83          	lw	t4,224(a3)
    4134:	07fefe93          	andi	t4,t4,127
    4138:	4c0e9ee3          	bnez	t4,4e14 <game_export.constprop.0+0x16a8>
    413c:	0e46ae83          	lw	t4,228(a3)
    4140:	00feff13          	andi	t5,t4,15
    4144:	4c0f18e3          	bnez	t5,4e14 <game_export.constprop.0+0x16a8>
    4148:	00179f13          	slli	t5,a5,0x1
    414c:	4deee4e3          	bltu	t4,t5,4e14 <game_export.constprop.0+0x16a8>
    4150:	0f46ae83          	lw	t4,244(a3)
    4154:	4c0e90e3          	bnez	t4,4e14 <game_export.constprop.0+0x16a8>
    4158:	0f86ae83          	lw	t4,248(a3)
    415c:	4a0e9ce3          	bnez	t4,4e14 <game_export.constprop.0+0x16a8>
    4160:	0fc6af03          	lw	t5,252(a3)
    4164:	4a0f18e3          	bnez	t5,4e14 <game_export.constprop.0+0x16a8>
    4168:	01c787b3          	add	a5,a5,t3
    416c:	00fad463          	bge	s5,a5,4174 <game_export.constprop.0+0xa08>
    4170:	000a8793          	mv	a5,s5
    4174:	0efe5e63          	bge	t3,a5,4270 <game_export.constprop.0+0xb04>
    4178:	02838393          	addi	t2,t2,40
    417c:	0074d463          	bge	s1,t2,4184 <game_export.constprop.0+0xa18>
    4180:	00048393          	mv	t2,s1
    4184:	0e7d5663          	bge	s10,t2,4270 <game_export.constprop.0+0xb04>
    4188:	fd838493          	addi	s1,t2,-40
    418c:	41c78eb3          	sub	t4,a5,t3
    4190:	029e8eb3          	mul	t4,t4,s1
    4194:	03c62483          	lw	s1,60(a2)
    4198:	01d48eb3          	add	t4,s1,t4
    419c:	009ef463          	bgeu	t4,s1,41a4 <game_export.constprop.0+0xa38>
    41a0:	fff00e93          	li	t4,-1
    41a4:	03d62e23          	sw	t4,60(a2)
    41a8:	0022f293          	andi	t0,t0,2
    41ac:	0ef6c683          	lbu	a3,239(a3)
    41b0:	00028463          	beqz	t0,41b8 <game_export.constprop.0+0xa4c>
    41b4:	0a068e63          	beqz	a3,4270 <game_export.constprop.0+0xb04>
    41b8:	fff78e93          	addi	t4,a5,-1
    41bc:	006e5293          	srli	t0,t3,0x6
    41c0:	fff38393          	addi	t2,t2,-1
    41c4:	006ede93          	srli	t4,t4,0x6
    41c8:	0063d393          	srli	t2,t2,0x6
    41cc:	405c86b3          	sub	a3,s9,t0
    41d0:	00138793          	addi	a5,t2,1
    41d4:	01d686b3          	add	a3,a3,t4
    41d8:	02f686b3          	mul	a3,a3,a5
    41dc:	00389493          	slli	s1,a7,0x3
    41e0:	00188793          	addi	a5,a7,1
    41e4:	01062883          	lw	a7,16(a2)
    41e8:	03862d83          	lw	s11,56(a2)
    41ec:	02c62a83          	lw	s5,44(a2)
    41f0:	009884b3          	add	s1,a7,s1
    41f4:	02f62823          	sw	a5,48(a2)
    41f8:	02662a23          	sw	t1,52(a2)
    41fc:	0144a023          	sw	s4,0(s1)
    4200:	41ba8ab3          	sub	s5,s5,s11
    4204:	44dae4e3          	bltu	s5,a3,4e4c <game_export.constprop.0+0x16e0>
    4208:	010e9793          	slli	a5,t4,0x10
    420c:	01b686b3          	add	a3,a3,s11
    4210:	0057e7b3          	or	a5,a5,t0
    4214:	01039893          	slli	a7,t2,0x10
    4218:	02d62c23          	sw	a3,56(a2)
    421c:	00f4a023          	sw	a5,0(s1)
    4220:	0114a223          	sw	a7,4(s1)
    4224:	025eee63          	bltu	t4,t0,4260 <game_export.constprop.0+0xaf4>
    4228:	02062683          	lw	a3,32(a2)
    422c:	00c62783          	lw	a5,12(a2)
    4230:	00028893          	mv	a7,t0
    4234:	02df06b3          	mul	a3,t5,a3
    4238:	005686b3          	add	a3,a3,t0
    423c:	00269693          	slli	a3,a3,0x2
    4240:	00d787b3          	add	a5,a5,a3
    4244:	0007a683          	lw	a3,0(a5)
    4248:	00478793          	addi	a5,a5,4
    424c:	00088493          	mv	s1,a7
    4250:	00168693          	addi	a3,a3,1
    4254:	fed7ae23          	sw	a3,-4(a5)
    4258:	00188893          	addi	a7,a7,1
    425c:	fe9e94e3          	bne	t4,s1,4244 <game_export.constprop.0+0xad8>
    4260:	001f0793          	addi	a5,t5,1
    4264:	03e38463          	beq	t2,t5,428c <game_export.constprop.0+0xb20>
    4268:	00078f13          	mv	t5,a5
    426c:	fb9ff06f          	j	4224 <game_export.constprop.0+0xab8>
    4270:	01062683          	lw	a3,16(a2)
    4274:	00389e93          	slli	t4,a7,0x3
    4278:	00188793          	addi	a5,a7,1
    427c:	01d686b3          	add	a3,a3,t4
    4280:	02f62823          	sw	a5,48(a2)
    4284:	02662a23          	sw	t1,52(a2)
    4288:	0146a023          	sw	s4,0(a3)
    428c:	013e67b3          	or	a5,t3,s3
    4290:	00682423          	sw	t1,8(a6)
    4294:	00f82023          	sw	a5,0(a6)
    4298:	01282223          	sw	s2,4(a6)
    429c:	00e82623          	sw	a4,12(a6)
    42a0:	00130313          	addi	t1,t1,1
    42a4:	018e0e13          	addi	t3,t3,24
    42a8:	01080813          	addi	a6,a6,16
    42ac:	e3f318e3          	bne	t1,t6,40dc <game_export.constprop.0+0x970>
    42b0:	01012783          	lw	a5,16(sp)
    42b4:	0417c783          	lbu	a5,65(a5)
    42b8:	20078e63          	beqz	a5,44d4 <game_export.constprop.0+0xd68>
    42bc:	ff000437          	lui	s0,0xff000
    42c0:	004f9e13          	slli	t3,t6,0x4
    42c4:	000f8f13          	mv	t5,t6
    42c8:	02040413          	addi	s0,s0,32 # ff000020 <__freertos_irq_stack_top+0xfefe5ec0>
    42cc:	00ff04b7          	lui	s1,0xff0
    42d0:	01c58e33          	add	t3,a1,t3
    42d4:	01f78fb3          	add	t6,a5,t6
    42d8:	3e800293          	li	t0,1000
    42dc:	41e40433          	sub	s0,s0,t5
    42e0:	00800a93          	li	s5,8
    42e4:	00300a13          	li	s4,3
    42e8:	fff00993          	li	s3,-1
    42ec:	05000c13          	li	s8,80
    42f0:	00100b13          	li	s6,1
    42f4:	00500937          	lui	s2,0x500
    42f8:	00848493          	addi	s1,s1,8 # ff0008 <__freertos_irq_stack_top+0xfd5ea8>
    42fc:	01e40cb3          	add	s9,s0,t5
    4300:	1a060863          	beqz	a2,44b0 <game_export.constprop.0+0xd44>
    4304:	04062783          	lw	a5,64(a2)
    4308:	1a079463          	bnez	a5,44b0 <game_export.constprop.0+0xd44>
    430c:	03062703          	lw	a4,48(a2)
    4310:	02862783          	lw	a5,40(a2)
    4314:	2ef77ae3          	bgeu	a4,a5,4e08 <game_export.constprop.0+0x169c>
    4318:	00070663          	beqz	a4,4324 <game_export.constprop.0+0xbb8>
    431c:	03462783          	lw	a5,52(a2)
    4320:	2eff64e3          	bltu	t5,a5,4e08 <game_export.constprop.0+0x169c>
    4324:	01462783          	lw	a5,20(a2)
    4328:	00062803          	lw	a6,0(a2)
    432c:	01862383          	lw	t2,24(a2)
    4330:	01c62e83          	lw	t4,28(a2)
    4334:	2cfafae3          	bgeu	s5,a5,4e08 <game_export.constprop.0+0x169c>
    4338:	10885783          	lhu	a5,264(a6)
    433c:	2c0786e3          	beqz	a5,4e08 <game_export.constprop.0+0x169c>
    4340:	10a85883          	lhu	a7,266(a6)
    4344:	2c0882e3          	beqz	a7,4e08 <game_export.constprop.0+0x169c>
    4348:	10e84303          	lbu	t1,270(a6)
    434c:	2a6a6ee3          	bltu	s4,t1,4e08 <game_export.constprop.0+0x169c>
    4350:	10082683          	lw	a3,256(a6)
    4354:	07f6f693          	andi	a3,a3,127
    4358:	2a0698e3          	bnez	a3,4e08 <game_export.constprop.0+0x169c>
    435c:	10482683          	lw	a3,260(a6)
    4360:	00f6fd13          	andi	s10,a3,15
    4364:	2a0d12e3          	bnez	s10,4e08 <game_export.constprop.0+0x169c>
    4368:	00179d13          	slli	s10,a5,0x1
    436c:	29a6eee3          	bltu	a3,s10,4e08 <game_export.constprop.0+0x169c>
    4370:	11482683          	lw	a3,276(a6)
    4374:	28069ae3          	bnez	a3,4e08 <game_export.constprop.0+0x169c>
    4378:	11882683          	lw	a3,280(a6)
    437c:	280696e3          	bnez	a3,4e08 <game_export.constprop.0+0x169c>
    4380:	11c82683          	lw	a3,284(a6)
    4384:	280692e3          	bnez	a3,4e08 <game_export.constprop.0+0x169c>
    4388:	005787b3          	add	a5,a5,t0
    438c:	00f3d463          	bge	t2,a5,4394 <game_export.constprop.0+0xc28>
    4390:	00038793          	mv	a5,t2
    4394:	10f2d063          	bge	t0,a5,4494 <game_export.constprop.0+0xd28>
    4398:	05088693          	addi	a3,a7,80
    439c:	00ded463          	bge	t4,a3,43a4 <game_export.constprop.0+0xc38>
    43a0:	000e8693          	mv	a3,t4
    43a4:	0edc5863          	bge	s8,a3,4494 <game_export.constprop.0+0xd28>
    43a8:	fb068e93          	addi	t4,a3,-80
    43ac:	405788b3          	sub	a7,a5,t0
    43b0:	03d888b3          	mul	a7,a7,t4
    43b4:	03c62e83          	lw	t4,60(a2)
    43b8:	011e88b3          	add	a7,t4,a7
    43bc:	01d8f463          	bgeu	a7,t4,43c4 <game_export.constprop.0+0xc58>
    43c0:	fff00893          	li	a7,-1
    43c4:	03162e23          	sw	a7,60(a2)
    43c8:	00237313          	andi	t1,t1,2
    43cc:	10f84803          	lbu	a6,271(a6)
    43d0:	00030463          	beqz	t1,43d8 <game_export.constprop.0+0xc6c>
    43d4:	0c080063          	beqz	a6,4494 <game_export.constprop.0+0xd28>
    43d8:	fff78893          	addi	a7,a5,-1
    43dc:	0062de93          	srli	t4,t0,0x6
    43e0:	fff68693          	addi	a3,a3,-1
    43e4:	41db07b3          	sub	a5,s6,t4
    43e8:	0068d893          	srli	a7,a7,0x6
    43ec:	0066d393          	srli	t2,a3,0x6
    43f0:	011786b3          	add	a3,a5,a7
    43f4:	027686b3          	mul	a3,a3,t2
    43f8:	01062803          	lw	a6,16(a2)
    43fc:	03862303          	lw	t1,56(a2)
    4400:	02c62783          	lw	a5,44(a2)
    4404:	00371d13          	slli	s10,a4,0x3
    4408:	01a80833          	add	a6,a6,s10
    440c:	00170713          	addi	a4,a4,1
    4410:	02e62823          	sw	a4,48(a2)
    4414:	03e62a23          	sw	t5,52(a2)
    4418:	01382023          	sw	s3,0(a6)
    441c:	406787b3          	sub	a5,a5,t1
    4420:	22d7ece3          	bltu	a5,a3,4e58 <game_export.constprop.0+0x16ec>
    4424:	01089713          	slli	a4,a7,0x10
    4428:	01039793          	slli	a5,t2,0x10
    442c:	006686b3          	add	a3,a3,t1
    4430:	01d76733          	or	a4,a4,t4
    4434:	0017e793          	ori	a5,a5,1
    4438:	02d62c23          	sw	a3,56(a2)
    443c:	00e82023          	sw	a4,0(a6)
    4440:	00f82223          	sw	a5,4(a6)
    4444:	00100313          	li	t1,1
    4448:	03d8ee63          	bltu	a7,t4,4484 <game_export.constprop.0+0xd18>
    444c:	02062703          	lw	a4,32(a2)
    4450:	00c62783          	lw	a5,12(a2)
    4454:	000e8693          	mv	a3,t4
    4458:	02e30733          	mul	a4,t1,a4
    445c:	01d70733          	add	a4,a4,t4
    4460:	00271713          	slli	a4,a4,0x2
    4464:	00e787b3          	add	a5,a5,a4
    4468:	0007a703          	lw	a4,0(a5)
    446c:	00478793          	addi	a5,a5,4
    4470:	00068813          	mv	a6,a3
    4474:	00170713          	addi	a4,a4,1
    4478:	fee7ae23          	sw	a4,-4(a5)
    447c:	00168693          	addi	a3,a3,1
    4480:	ff0894e3          	bne	a7,a6,4468 <game_export.constprop.0+0xcfc>
    4484:	00130793          	addi	a5,t1,1
    4488:	02638463          	beq	t2,t1,44b0 <game_export.constprop.0+0xd44>
    448c:	00078313          	mv	t1,a5
    4490:	fb9ff06f          	j	4448 <game_export.constprop.0+0xcdc>
    4494:	01062683          	lw	a3,16(a2)
    4498:	00371813          	slli	a6,a4,0x3
    449c:	00170793          	addi	a5,a4,1
    44a0:	01068733          	add	a4,a3,a6
    44a4:	02f62823          	sw	a5,48(a2)
    44a8:	03e62a23          	sw	t5,52(a2)
    44ac:	01372023          	sw	s3,0(a4)
    44b0:	0122e7b3          	or	a5,t0,s2
    44b4:	01ee2423          	sw	t5,8(t3)
    44b8:	00fe2023          	sw	a5,0(t3)
    44bc:	009e2223          	sw	s1,4(t3)
    44c0:	019e2623          	sw	s9,12(t3)
    44c4:	001f0f13          	addi	t5,t5,1
    44c8:	01828293          	addi	t0,t0,24
    44cc:	010e0e13          	addi	t3,t3,16
    44d0:	e3ff16e3          	bne	t5,t6,42fc <game_export.constprop.0+0xb90>
    44d4:	01012703          	lw	a4,16(sp)
    44d8:	000f4837          	lui	a6,0xf4
    44dc:	ff0004b7          	lui	s1,0xff000
    44e0:	01872783          	lw	a5,24(a4)
    44e4:	01472683          	lw	a3,20(a4)
    44e8:	004f9713          	slli	a4,t6,0x4
    44ec:	02f12c23          	sw	a5,56(sp)
    44f0:	24080813          	addi	a6,a6,576 # f4240 <__freertos_irq_stack_top+0xda0e0>
    44f4:	00e587b3          	add	a5,a1,a4
    44f8:	03048493          	addi	s1,s1,48 # ff000030 <__freertos_irq_stack_top+0xfefe5ed0>
    44fc:	00010a37          	lui	s4,0x10
    4500:	02d12a23          	sw	a3,52(sp)
    4504:	03712e23          	sw	s7,60(sp)
    4508:	41f484b3          	sub	s1,s1,t6
    450c:	03f12023          	sw	t6,32(sp)
    4510:	03410413          	addi	s0,sp,52
    4514:	00078f93          	mv	t6,a5
    4518:	08800393          	li	t2,136
    451c:	00000693          	li	a3,0
    4520:	03012223          	sw	a6,36(sp)
    4524:	fffa0a13          	addi	s4,s4,-1 # ffff <game_runtime.c.5770da7d+0x63f6>
    4528:	fff00d93          	li	s11,-1
    452c:	00ff0bb7          	lui	s7,0xff0
    4530:	00a00b13          	li	s6,10
    4534:	44800a93          	li	s5,1096
    4538:	02a12423          	sw	a0,40(sp)
    453c:	02e12623          	sw	a4,44(sp)
    4540:	00058793          	mv	a5,a1
    4544:	02012703          	lw	a4,32(sp)
    4548:	00042e83          	lw	t4,0(s0)
    454c:	0063d993          	srli	s3,t2,0x6
    4550:	00d70833          	add	a6,a4,a3
    4554:	02412703          	lw	a4,36(sp)
    4558:	01039913          	slli	s2,t2,0x10
    455c:	000f8593          	mv	a1,t6
    4560:	02eefeb3          	remu	t4,t4,a4
    4564:	00100713          	li	a4,1
    4568:	41370733          	sub	a4,a4,s3
    456c:	00e12623          	sw	a4,12(sp)
    4570:	00018737          	lui	a4,0x18
    4574:	3e800513          	li	a0,1000
    4578:	6a070313          	addi	t1,a4,1696 # 186a0 <game_runtime.c.5770da7d+0xea97>
    457c:	01f12a23          	sw	t6,20(sp)
    4580:	00812c23          	sw	s0,24(sp)
    4584:	00d12e23          	sw	a3,28(sp)
    4588:	01048fb3          	add	t6,s1,a6
    458c:	026ed6b3          	divu	a3,t4,t1
    4590:	00968693          	addi	a3,a3,9
    4594:	0146f6b3          	and	a3,a3,s4
    4598:	1c060663          	beqz	a2,4764 <game_export.constprop.0+0xff8>
    459c:	04062703          	lw	a4,64(a2)
    45a0:	1c071263          	bnez	a4,4764 <game_export.constprop.0+0xff8>
    45a4:	03062f03          	lw	t5,48(a2)
    45a8:	02862703          	lw	a4,40(a2)
    45ac:	02ef78e3          	bgeu	t5,a4,4ddc <game_export.constprop.0+0x1670>
    45b0:	000f0663          	beqz	t5,45bc <game_export.constprop.0+0xe50>
    45b4:	03462703          	lw	a4,52(a2)
    45b8:	02e862e3          	bltu	a6,a4,4ddc <game_export.constprop.0+0x1670>
    45bc:	01462703          	lw	a4,20(a2)
    45c0:	00062e03          	lw	t3,0(a2)
    45c4:	01862c03          	lw	s8,24(a2)
    45c8:	01c62d03          	lw	s10,28(a2)
    45cc:	00e6f8e3          	bgeu	a3,a4,4ddc <game_export.constprop.0+0x1670>
    45d0:	00569713          	slli	a4,a3,0x5
    45d4:	00ee0e33          	add	t3,t3,a4
    45d8:	008e5703          	lhu	a4,8(t3)
    45dc:	000700e3          	beqz	a4,4ddc <game_export.constprop.0+0x1670>
    45e0:	00ae5883          	lhu	a7,10(t3)
    45e4:	7e088c63          	beqz	a7,4ddc <game_export.constprop.0+0x1670>
    45e8:	00ee4283          	lbu	t0,14(t3)
    45ec:	00300413          	li	s0,3
    45f0:	7e546663          	bltu	s0,t0,4ddc <game_export.constprop.0+0x1670>
    45f4:	000e2403          	lw	s0,0(t3)
    45f8:	07f47413          	andi	s0,s0,127
    45fc:	7e041063          	bnez	s0,4ddc <game_export.constprop.0+0x1670>
    4600:	004e2403          	lw	s0,4(t3)
    4604:	00f47c93          	andi	s9,s0,15
    4608:	7c0c9a63          	bnez	s9,4ddc <game_export.constprop.0+0x1670>
    460c:	00171c93          	slli	s9,a4,0x1
    4610:	7d946663          	bltu	s0,s9,4ddc <game_export.constprop.0+0x1670>
    4614:	014e2403          	lw	s0,20(t3)
    4618:	7c041263          	bnez	s0,4ddc <game_export.constprop.0+0x1670>
    461c:	018e2403          	lw	s0,24(t3)
    4620:	7a041e63          	bnez	s0,4ddc <game_export.constprop.0+0x1670>
    4624:	01ce2403          	lw	s0,28(t3)
    4628:	7a041a63          	bnez	s0,4ddc <game_export.constprop.0+0x1670>
    462c:	00a70733          	add	a4,a4,a0
    4630:	00ec5463          	bge	s8,a4,4638 <game_export.constprop.0+0xecc>
    4634:	000c0713          	mv	a4,s8
    4638:	10e55863          	bge	a0,a4,4748 <game_export.constprop.0+0xfdc>
    463c:	007888b3          	add	a7,a7,t2
    4640:	011d5463          	bge	s10,a7,4648 <game_export.constprop.0+0xedc>
    4644:	000d0893          	mv	a7,s10
    4648:	1113d063          	bge	t2,a7,4748 <game_export.constprop.0+0xfdc>
    464c:	40788c33          	sub	s8,a7,t2
    4650:	40a70433          	sub	s0,a4,a0
    4654:	03840433          	mul	s0,s0,s8
    4658:	03c62c03          	lw	s8,60(a2)
    465c:	008c0433          	add	s0,s8,s0
    4660:	01847463          	bgeu	s0,s8,4668 <game_export.constprop.0+0xefc>
    4664:	fff00413          	li	s0,-1
    4668:	02862e23          	sw	s0,60(a2)
    466c:	0022f293          	andi	t0,t0,2
    4670:	00fe4e03          	lbu	t3,15(t3)
    4674:	00028463          	beqz	t0,467c <game_export.constprop.0+0xf10>
    4678:	0c0e0863          	beqz	t3,4748 <game_export.constprop.0+0xfdc>
    467c:	fff88893          	addi	a7,a7,-1
    4680:	fff70713          	addi	a4,a4,-1
    4684:	0068dc13          	srli	s8,a7,0x6
    4688:	00c12883          	lw	a7,12(sp)
    468c:	00675293          	srli	t0,a4,0x6
    4690:	00655413          	srli	s0,a0,0x6
    4694:	00100713          	li	a4,1
    4698:	40870733          	sub	a4,a4,s0
    469c:	011c08b3          	add	a7,s8,a7
    46a0:	00570733          	add	a4,a4,t0
    46a4:	03170733          	mul	a4,a4,a7
    46a8:	01062e03          	lw	t3,16(a2)
    46ac:	03862c83          	lw	s9,56(a2)
    46b0:	02c62d03          	lw	s10,44(a2)
    46b4:	003f1893          	slli	a7,t5,0x3
    46b8:	011e08b3          	add	a7,t3,a7
    46bc:	001f0f13          	addi	t5,t5,1
    46c0:	03e62823          	sw	t5,48(a2)
    46c4:	03062a23          	sw	a6,52(a2)
    46c8:	01b8a023          	sw	s11,0(a7)
    46cc:	419d0e33          	sub	t3,s10,s9
    46d0:	74ee6863          	bltu	t3,a4,4e20 <game_export.constprop.0+0x16b4>
    46d4:	01029f13          	slli	t5,t0,0x10
    46d8:	010c1e13          	slli	t3,s8,0x10
    46dc:	01970cb3          	add	s9,a4,s9
    46e0:	013e6e33          	or	t3,t3,s3
    46e4:	008f6733          	or	a4,t5,s0
    46e8:	03962c23          	sw	s9,56(a2)
    46ec:	00e8a023          	sw	a4,0(a7)
    46f0:	01c8a223          	sw	t3,4(a7)
    46f4:	00098f13          	mv	t5,s3
    46f8:	073c6663          	bltu	s8,s3,4764 <game_export.constprop.0+0xff8>
    46fc:	0282ee63          	bltu	t0,s0,4738 <game_export.constprop.0+0xfcc>
    4700:	02062883          	lw	a7,32(a2)
    4704:	00c62703          	lw	a4,12(a2)
    4708:	00040e13          	mv	t3,s0
    470c:	031f08b3          	mul	a7,t5,a7
    4710:	008888b3          	add	a7,a7,s0
    4714:	00289893          	slli	a7,a7,0x2
    4718:	01170733          	add	a4,a4,a7
    471c:	00072883          	lw	a7,0(a4)
    4720:	00470713          	addi	a4,a4,4
    4724:	000e0c93          	mv	s9,t3
    4728:	00188893          	addi	a7,a7,1
    472c:	ff172e23          	sw	a7,-4(a4)
    4730:	001e0e13          	addi	t3,t3,1
    4734:	ff9294e3          	bne	t0,s9,471c <game_export.constprop.0+0xfb0>
    4738:	001f0713          	addi	a4,t5,1
    473c:	03ec0463          	beq	s8,t5,4764 <game_export.constprop.0+0xff8>
    4740:	00070f13          	mv	t5,a4
    4744:	fb9ff06f          	j	46fc <game_export.constprop.0+0xf90>
    4748:	01062703          	lw	a4,16(a2)
    474c:	003f1893          	slli	a7,t5,0x3
    4750:	001f0f13          	addi	t5,t5,1
    4754:	01170733          	add	a4,a4,a7
    4758:	03e62823          	sw	t5,48(a2)
    475c:	03062a23          	sw	a6,52(a2)
    4760:	01b72023          	sw	s11,0(a4)
    4764:	00a96733          	or	a4,s2,a0
    4768:	0176e6b3          	or	a3,a3,s7
    476c:	0105a423          	sw	a6,8(a1)
    4770:	00e5a023          	sw	a4,0(a1)
    4774:	00d5a223          	sw	a3,4(a1)
    4778:	01f5a623          	sw	t6,12(a1)
    477c:	01050513          	addi	a0,a0,16 # e1010 <__freertos_irq_stack_top+0xc6eb0>
    4780:	026efeb3          	remu	t4,t4,t1
    4784:	00180813          	addi	a6,a6,1
    4788:	01058593          	addi	a1,a1,16
    478c:	03635333          	divu	t1,t1,s6
    4790:	df551ce3          	bne	a0,s5,4588 <game_export.constprop.0+0xe1c>
    4794:	01412f83          	lw	t6,20(sp)
    4798:	01812403          	lw	s0,24(sp)
    479c:	01c12683          	lw	a3,28(sp)
    47a0:	02838393          	addi	t2,t2,40
    47a4:	10000713          	li	a4,256
    47a8:	00668693          	addi	a3,a3,6
    47ac:	00440413          	addi	s0,s0,4
    47b0:	060f8f93          	addi	t6,t6,96
    47b4:	d8e398e3          	bne	t2,a4,4544 <game_export.constprop.0+0xdd8>
    47b8:	00078593          	mv	a1,a5
    47bc:	01012783          	lw	a5,16(sp)
    47c0:	02012f83          	lw	t6,32(sp)
    47c4:	02812503          	lw	a0,40(sp)
    47c8:	0427c783          	lbu	a5,66(a5)
    47cc:	02c12703          	lw	a4,44(sp)
    47d0:	012f8813          	addi	a6,t6,18
    47d4:	26079063          	bnez	a5,4a34 <game_export.constprop.0+0x12c8>
    47d8:	00100793          	li	a5,1
    47dc:	60f50e63          	beq	a0,a5,4df8 <game_export.constprop.0+0x168c>
    47e0:	00481893          	slli	a7,a6,0x4
    47e4:	011588b3          	add	a7,a1,a7
    47e8:	1c060663          	beqz	a2,49b4 <game_export.constprop.0+0x1248>
    47ec:	04062783          	lw	a5,64(a2)
    47f0:	1c079263          	bnez	a5,49b4 <game_export.constprop.0+0x1248>
    47f4:	03062683          	lw	a3,48(a2)
    47f8:	02862783          	lw	a5,40(a2)
    47fc:	6af6f463          	bgeu	a3,a5,4ea4 <game_export.constprop.0+0x1738>
    4800:	00068663          	beqz	a3,480c <game_export.constprop.0+0x10a0>
    4804:	03462783          	lw	a5,52(a2)
    4808:	68f86e63          	bltu	a6,a5,4ea4 <game_export.constprop.0+0x1738>
    480c:	01462583          	lw	a1,20(a2)
    4810:	01600793          	li	a5,22
    4814:	00062503          	lw	a0,0(a2)
    4818:	01862e83          	lw	t4,24(a2)
    481c:	01c62703          	lw	a4,28(a2)
    4820:	68b7f263          	bgeu	a5,a1,4ea4 <game_export.constprop.0+0x1738>
    4824:	2c855783          	lhu	a5,712(a0)
    4828:	66078e63          	beqz	a5,4ea4 <game_export.constprop.0+0x1738>
    482c:	2ca55583          	lhu	a1,714(a0)
    4830:	66058a63          	beqz	a1,4ea4 <game_export.constprop.0+0x1738>
    4834:	2ce54e03          	lbu	t3,718(a0)
    4838:	00300313          	li	t1,3
    483c:	67c36463          	bltu	t1,t3,4ea4 <game_export.constprop.0+0x1738>
    4840:	2c052303          	lw	t1,704(a0)
    4844:	07f37313          	andi	t1,t1,127
    4848:	64031e63          	bnez	t1,4ea4 <game_export.constprop.0+0x1738>
    484c:	2c452303          	lw	t1,708(a0)
    4850:	00f37f13          	andi	t5,t1,15
    4854:	640f1863          	bnez	t5,4ea4 <game_export.constprop.0+0x1738>
    4858:	00179f13          	slli	t5,a5,0x1
    485c:	65e36463          	bltu	t1,t5,4ea4 <game_export.constprop.0+0x1738>
    4860:	2d452303          	lw	t1,724(a0)
    4864:	64031063          	bnez	t1,4ea4 <game_export.constprop.0+0x1738>
    4868:	2d852303          	lw	t1,728(a0)
    486c:	62031c63          	bnez	t1,4ea4 <game_export.constprop.0+0x1738>
    4870:	2dc52303          	lw	t1,732(a0)
    4874:	62031863          	bnez	t1,4ea4 <game_export.constprop.0+0x1738>
    4878:	3e878793          	addi	a5,a5,1000
    487c:	3efece63          	blt	t4,a5,4c78 <game_export.constprop.0+0x150c>
    4880:	3e800313          	li	t1,1000
    4884:	10f35863          	bge	t1,a5,4994 <game_export.constprop.0+0x1228>
    4888:	14058593          	addi	a1,a1,320
    488c:	00b75463          	bge	a4,a1,4894 <game_export.constprop.0+0x1128>
    4890:	00070593          	mv	a1,a4
    4894:	14000713          	li	a4,320
    4898:	0eb75e63          	bge	a4,a1,4994 <game_export.constprop.0+0x1228>
    489c:	ec058313          	addi	t1,a1,-320
    48a0:	c1878713          	addi	a4,a5,-1000
    48a4:	02670733          	mul	a4,a4,t1
    48a8:	03c62303          	lw	t1,60(a2)
    48ac:	00e30733          	add	a4,t1,a4
    48b0:	00677463          	bgeu	a4,t1,48b8 <game_export.constprop.0+0x114c>
    48b4:	fff00713          	li	a4,-1
    48b8:	02e62e23          	sw	a4,60(a2)
    48bc:	002e7713          	andi	a4,t3,2
    48c0:	2cf54503          	lbu	a0,719(a0)
    48c4:	00070463          	beqz	a4,48cc <game_export.constprop.0+0x1160>
    48c8:	0c050663          	beqz	a0,4994 <game_export.constprop.0+0x1228>
    48cc:	fff78793          	addi	a5,a5,-1
    48d0:	fff58593          	addi	a1,a1,-1
    48d4:	0067d713          	srli	a4,a5,0x6
    48d8:	0065d513          	srli	a0,a1,0x6
    48dc:	ffc50793          	addi	a5,a0,-4
    48e0:	ff270593          	addi	a1,a4,-14
    48e4:	02f585b3          	mul	a1,a1,a5
    48e8:	01062e03          	lw	t3,16(a2)
    48ec:	03862283          	lw	t0,56(a2)
    48f0:	02c62783          	lw	a5,44(a2)
    48f4:	00369313          	slli	t1,a3,0x3
    48f8:	00168693          	addi	a3,a3,1
    48fc:	006e0e33          	add	t3,t3,t1
    4900:	02d62823          	sw	a3,48(a2)
    4904:	fff00693          	li	a3,-1
    4908:	03062a23          	sw	a6,52(a2)
    490c:	00de2023          	sw	a3,0(t3)
    4910:	405787b3          	sub	a5,a5,t0
    4914:	5ab7e463          	bltu	a5,a1,4ebc <game_export.constprop.0+0x1750>
    4918:	02062783          	lw	a5,32(a2)
    491c:	00c62f03          	lw	t5,12(a2)
    4920:	01071f93          	slli	t6,a4,0x10
    4924:	00279313          	slli	t1,a5,0x2
    4928:	00f306b3          	add	a3,t1,a5
    492c:	01051e93          	slli	t4,a0,0x10
    4930:	00e686b3          	add	a3,a3,a4
    4934:	40e007b3          	neg	a5,a4
    4938:	005585b3          	add	a1,a1,t0
    493c:	005ee713          	ori	a4,t4,5
    4940:	00ffef93          	ori	t6,t6,15
    4944:	00269693          	slli	a3,a3,0x2
    4948:	fc8f0e93          	addi	t4,t5,-56
    494c:	00279793          	slli	a5,a5,0x2
    4950:	02b62c23          	sw	a1,56(a2)
    4954:	01fe2023          	sw	t6,0(t3)
    4958:	00ee2223          	sw	a4,4(t3)
    495c:	01d686b3          	add	a3,a3,t4
    4960:	00500593          	li	a1,5
    4964:	03878613          	addi	a2,a5,56
    4968:	00d607b3          	add	a5,a2,a3
    496c:	03c7a703          	lw	a4,60(a5)
    4970:	00478793          	addi	a5,a5,4
    4974:	00170713          	addi	a4,a4,1
    4978:	02e7ac23          	sw	a4,56(a5)
    497c:	fef698e3          	bne	a3,a5,496c <game_export.constprop.0+0x1200>
    4980:	00158793          	addi	a5,a1,1
    4984:	006686b3          	add	a3,a3,t1
    4988:	02b50663          	beq	a0,a1,49b4 <game_export.constprop.0+0x1248>
    498c:	00078593          	mv	a1,a5
    4990:	fd9ff06f          	j	4968 <game_export.constprop.0+0x11fc>
    4994:	01062783          	lw	a5,16(a2)
    4998:	00369713          	slli	a4,a3,0x3
    499c:	00168693          	addi	a3,a3,1
    49a0:	00e787b3          	add	a5,a5,a4
    49a4:	fff00713          	li	a4,-1
    49a8:	02d62823          	sw	a3,48(a2)
    49ac:	03062a23          	sw	a6,52(a2)
    49b0:	00e7a023          	sw	a4,0(a5)
    49b4:	014007b7          	lui	a5,0x1400
    49b8:	3e878793          	addi	a5,a5,1000 # 14003e8 <__freertos_irq_stack_top+0x13e6288>
    49bc:	00f8a023          	sw	a5,0(a7)
    49c0:	00ff07b7          	lui	a5,0xff0
    49c4:	01678793          	addi	a5,a5,22 # ff0016 <__freertos_irq_stack_top+0xfd5eb6>
    49c8:	00f8a223          	sw	a5,4(a7)
    49cc:	ff0007b7          	lui	a5,0xff000
    49d0:	06178793          	addi	a5,a5,97 # ff000061 <__freertos_irq_stack_top+0xfefe5f01>
    49d4:	0108a423          	sw	a6,8(a7)
    49d8:	00f8a623          	sw	a5,12(a7)
    49dc:	00180513          	addi	a0,a6,1
    49e0:	06c12403          	lw	s0,108(sp)
    49e4:	06812483          	lw	s1,104(sp)
    49e8:	06412903          	lw	s2,100(sp)
    49ec:	06012983          	lw	s3,96(sp)
    49f0:	05c12a03          	lw	s4,92(sp)
    49f4:	05812a83          	lw	s5,88(sp)
    49f8:	05412b03          	lw	s6,84(sp)
    49fc:	05012b83          	lw	s7,80(sp)
    4a00:	04c12c03          	lw	s8,76(sp)
    4a04:	04812c83          	lw	s9,72(sp)
    4a08:	04412d03          	lw	s10,68(sp)
    4a0c:	04012d83          	lw	s11,64(sp)
    4a10:	07010113          	addi	sp,sp,112
    4a14:	00008067          	ret
    4a18:	fff7c793          	not	a5,a5
    4a1c:	0087d793          	srli	a5,a5,0x8
    4a20:	fff7c793          	not	a5,a5
    4a24:	83cff06f          	j	3a60 <game_export.constprop.0+0x2f4>
    4a28:	0c000293          	li	t0,192
    4a2c:	00600693          	li	a3,6
    4a30:	ff5fe06f          	j	3a24 <game_export.constprop.0+0x2b8>
    4a34:	00ff07b7          	lui	a5,0xff0
    4a38:	01378e93          	addi	t4,a5,19 # ff0013 <__freertos_irq_stack_top+0xfd5eb3>
    4a3c:	01300793          	li	a5,19
    4a40:	1a060863          	beqz	a2,4bf0 <game_export.constprop.0+0x1484>
    4a44:	04062683          	lw	a3,64(a2)
    4a48:	1a069463          	bnez	a3,4bf0 <game_export.constprop.0+0x1484>
    4a4c:	03062283          	lw	t0,48(a2)
    4a50:	02862683          	lw	a3,40(a2)
    4a54:	34d2f263          	bgeu	t0,a3,4d98 <game_export.constprop.0+0x162c>
    4a58:	32029c63          	bnez	t0,4d90 <game_export.constprop.0+0x1624>
    4a5c:	01462883          	lw	a7,20(a2)
    4a60:	00062683          	lw	a3,0(a2)
    4a64:	01862383          	lw	t2,24(a2)
    4a68:	01c62503          	lw	a0,28(a2)
    4a6c:	3317f663          	bgeu	a5,a7,4d98 <game_export.constprop.0+0x162c>
    4a70:	00579793          	slli	a5,a5,0x5
    4a74:	00f686b3          	add	a3,a3,a5
    4a78:	0086d783          	lhu	a5,8(a3)
    4a7c:	30078e63          	beqz	a5,4d98 <game_export.constprop.0+0x162c>
    4a80:	00a6d883          	lhu	a7,10(a3)
    4a84:	30088a63          	beqz	a7,4d98 <game_export.constprop.0+0x162c>
    4a88:	00e6cf03          	lbu	t5,14(a3)
    4a8c:	00300313          	li	t1,3
    4a90:	31e36463          	bltu	t1,t5,4d98 <game_export.constprop.0+0x162c>
    4a94:	0006a303          	lw	t1,0(a3)
    4a98:	07f37313          	andi	t1,t1,127
    4a9c:	2e031e63          	bnez	t1,4d98 <game_export.constprop.0+0x162c>
    4aa0:	0046a303          	lw	t1,4(a3)
    4aa4:	00f37e13          	andi	t3,t1,15
    4aa8:	2e0e1863          	bnez	t3,4d98 <game_export.constprop.0+0x162c>
    4aac:	00179e13          	slli	t3,a5,0x1
    4ab0:	2fc36463          	bltu	t1,t3,4d98 <game_export.constprop.0+0x162c>
    4ab4:	0146a303          	lw	t1,20(a3)
    4ab8:	2e031063          	bnez	t1,4d98 <game_export.constprop.0+0x162c>
    4abc:	0186a303          	lw	t1,24(a3)
    4ac0:	2c031c63          	bnez	t1,4d98 <game_export.constprop.0+0x162c>
    4ac4:	01c6ae03          	lw	t3,28(a3)
    4ac8:	2c0e1863          	bnez	t3,4d98 <game_export.constprop.0+0x162c>
    4acc:	44c78793          	addi	a5,a5,1100
    4ad0:	2cf3ca63          	blt	t2,a5,4da4 <game_export.constprop.0+0x1638>
    4ad4:	44c00313          	li	t1,1100
    4ad8:	0ef35c63          	bge	t1,a5,4bd0 <game_export.constprop.0+0x1464>
    4adc:	02888893          	addi	a7,a7,40
    4ae0:	01155463          	bge	a0,a7,4ae8 <game_export.constprop.0+0x137c>
    4ae4:	00050893          	mv	a7,a0
    4ae8:	02800513          	li	a0,40
    4aec:	0f155263          	bge	a0,a7,4bd0 <game_export.constprop.0+0x1464>
    4af0:	fd888313          	addi	t1,a7,-40
    4af4:	bb478513          	addi	a0,a5,-1100
    4af8:	02650533          	mul	a0,a0,t1
    4afc:	03c62303          	lw	t1,60(a2)
    4b00:	00a30533          	add	a0,t1,a0
    4b04:	00657463          	bgeu	a0,t1,4b0c <game_export.constprop.0+0x13a0>
    4b08:	fff00513          	li	a0,-1
    4b0c:	02a62e23          	sw	a0,60(a2)
    4b10:	002f7513          	andi	a0,t5,2
    4b14:	00f6c683          	lbu	a3,15(a3)
    4b18:	00050463          	beqz	a0,4b20 <game_export.constprop.0+0x13b4>
    4b1c:	0a068a63          	beqz	a3,4bd0 <game_export.constprop.0+0x1464>
    4b20:	fff78793          	addi	a5,a5,-1
    4b24:	fff88893          	addi	a7,a7,-1
    4b28:	0067d313          	srli	t1,a5,0x6
    4b2c:	0068df13          	srli	t5,a7,0x6
    4b30:	001f0793          	addi	a5,t5,1
    4b34:	ff030693          	addi	a3,t1,-16
    4b38:	02f686b3          	mul	a3,a3,a5
    4b3c:	01062503          	lw	a0,16(a2)
    4b40:	03862383          	lw	t2,56(a2)
    4b44:	02c62783          	lw	a5,44(a2)
    4b48:	00329893          	slli	a7,t0,0x3
    4b4c:	01150533          	add	a0,a0,a7
    4b50:	00128293          	addi	t0,t0,1
    4b54:	fff00893          	li	a7,-1
    4b58:	02562823          	sw	t0,48(a2)
    4b5c:	03062a23          	sw	a6,52(a2)
    4b60:	01152023          	sw	a7,0(a0)
    4b64:	407787b3          	sub	a5,a5,t2
    4b68:	36d7e663          	bltu	a5,a3,4ed4 <game_export.constprop.0+0x1768>
    4b6c:	02062283          	lw	t0,32(a2)
    4b70:	00c62883          	lw	a7,12(a2)
    4b74:	01031793          	slli	a5,t1,0x10
    4b78:	007686b3          	add	a3,a3,t2
    4b7c:	0117e793          	ori	a5,a5,17
    4b80:	010f1393          	slli	t2,t5,0x10
    4b84:	02d62c23          	sw	a3,56(a2)
    4b88:	00f52023          	sw	a5,0(a0)
    4b8c:	00752223          	sw	t2,4(a0)
    4b90:	00229293          	slli	t0,t0,0x2
    4b94:	04488893          	addi	a7,a7,68
    4b98:	00088793          	mv	a5,a7
    4b9c:	01100513          	li	a0,17
    4ba0:	0007a683          	lw	a3,0(a5)
    4ba4:	00478793          	addi	a5,a5,4
    4ba8:	00050393          	mv	t2,a0
    4bac:	00168693          	addi	a3,a3,1
    4bb0:	fed7ae23          	sw	a3,-4(a5)
    4bb4:	00150513          	addi	a0,a0,1
    4bb8:	fe7314e3          	bne	t1,t2,4ba0 <game_export.constprop.0+0x1434>
    4bbc:	001e0793          	addi	a5,t3,1
    4bc0:	005888b3          	add	a7,a7,t0
    4bc4:	03cf0663          	beq	t5,t3,4bf0 <game_export.constprop.0+0x1484>
    4bc8:	00078e13          	mv	t3,a5
    4bcc:	fcdff06f          	j	4b98 <game_export.constprop.0+0x142c>
    4bd0:	01062683          	lw	a3,16(a2)
    4bd4:	00128793          	addi	a5,t0,1
    4bd8:	00329513          	slli	a0,t0,0x3
    4bdc:	00a686b3          	add	a3,a3,a0
    4be0:	02f62823          	sw	a5,48(a2)
    4be4:	fff00793          	li	a5,-1
    4be8:	03062a23          	sw	a6,52(a2)
    4bec:	00f6a023          	sw	a5,0(a3)
    4bf0:	12070793          	addi	a5,a4,288
    4bf4:	00280737          	lui	a4,0x280
    4bf8:	00f587b3          	add	a5,a1,a5
    4bfc:	44c70713          	addi	a4,a4,1100 # 28044c <__freertos_irq_stack_top+0x2662ec>
    4c00:	00e7a023          	sw	a4,0(a5)
    4c04:	ff000737          	lui	a4,0xff000
    4c08:	06070713          	addi	a4,a4,96 # ff000060 <__freertos_irq_stack_top+0xfefe5f00>
    4c0c:	0107a423          	sw	a6,8(a5)
    4c10:	01d7a223          	sw	t4,4(a5)
    4c14:	00e7a623          	sw	a4,12(a5)
    4c18:	013f8813          	addi	a6,t6,19
    4c1c:	bc5ff06f          	j	47e0 <game_export.constprop.0+0x1074>
    4c20:	01062703          	lw	a4,16(a2)
    4c24:	001f0793          	addi	a5,t5,1
    4c28:	003f1693          	slli	a3,t5,0x3
    4c2c:	00d70733          	add	a4,a4,a3
    4c30:	02f62823          	sw	a5,48(a2)
    4c34:	fff00793          	li	a5,-1
    4c38:	02062a23          	sw	zero,52(a2)
    4c3c:	00f72023          	sw	a5,0(a4)
    4c40:	004007b7          	lui	a5,0x400
    4c44:	1c078793          	addi	a5,a5,448 # 4001c0 <__freertos_irq_stack_top+0x3e6060>
    4c48:	00f5a023          	sw	a5,0(a1)
    4c4c:	00ff07b7          	lui	a5,0xff0
    4c50:	00178793          	addi	a5,a5,1 # ff0001 <__freertos_irq_stack_top+0xfd5ea1>
    4c54:	00f5a223          	sw	a5,4(a1)
    4c58:	ff0007b7          	lui	a5,0xff000
    4c5c:	00178793          	addi	a5,a5,1 # ff000001 <__freertos_irq_stack_top+0xfefe5ea1>
    4c60:	0005a423          	sw	zero,8(a1)
    4c64:	00f5a623          	sw	a5,12(a1)
    4c68:	01058713          	addi	a4,a1,16
    4c6c:	00200f93          	li	t6,2
    4c70:	00100f13          	li	t5,1
    4c74:	d61fe06f          	j	39d4 <game_export.constprop.0+0x268>
    4c78:	000e8793          	mv	a5,t4
    4c7c:	3e800313          	li	t1,1000
    4c80:	d0f35ae3          	bge	t1,a5,4994 <game_export.constprop.0+0x1228>
    4c84:	c05ff06f          	j	4888 <game_export.constprop.0+0x111c>
    4c88:	00d8d463          	bge	a7,a3,4c90 <game_export.constprop.0+0x1524>
    4c8c:	00088693          	mv	a3,a7
    4c90:	bcd05263          	blez	a3,4054 <game_export.constprop.0+0x8e8>
    4c94:	c4078893          	addi	a7,a5,-960
    4c98:	02d888b3          	mul	a7,a7,a3
    4c9c:	03c62e03          	lw	t3,60(a2)
    4ca0:	011e08b3          	add	a7,t3,a7
    4ca4:	01c8f463          	bgeu	a7,t3,4cac <game_export.constprop.0+0x1540>
    4ca8:	fff00893          	li	a7,-1
    4cac:	03162e23          	sw	a7,60(a2)
    4cb0:	0022f893          	andi	a7,t0,2
    4cb4:	2af84803          	lbu	a6,687(a6)
    4cb8:	00088463          	beqz	a7,4cc0 <game_export.constprop.0+0x1554>
    4cbc:	b8080c63          	beqz	a6,4054 <game_export.constprop.0+0x8e8>
    4cc0:	fff78793          	addi	a5,a5,-1
    4cc4:	fff68693          	addi	a3,a3,-1
    4cc8:	0067d893          	srli	a7,a5,0x6
    4ccc:	0066de13          	srli	t3,a3,0x6
    4cd0:	001e0793          	addi	a5,t3,1
    4cd4:	ff288693          	addi	a3,a7,-14
    4cd8:	02f686b3          	mul	a3,a3,a5
    4cdc:	01062803          	lw	a6,16(a2)
    4ce0:	03862383          	lw	t2,56(a2)
    4ce4:	02c62783          	lw	a5,44(a2)
    4ce8:	00331293          	slli	t0,t1,0x3
    4cec:	00130313          	addi	t1,t1,1
    4cf0:	00580833          	add	a6,a6,t0
    4cf4:	02662823          	sw	t1,48(a2)
    4cf8:	fff00313          	li	t1,-1
    4cfc:	03e62a23          	sw	t5,52(a2)
    4d00:	00682023          	sw	t1,0(a6)
    4d04:	407787b3          	sub	a5,a5,t2
    4d08:	16d7ec63          	bltu	a5,a3,4e80 <game_export.constprop.0+0x1714>
    4d0c:	02062283          	lw	t0,32(a2)
    4d10:	00c62303          	lw	t1,12(a2)
    4d14:	01089793          	slli	a5,a7,0x10
    4d18:	007686b3          	add	a3,a3,t2
    4d1c:	00f7e793          	ori	a5,a5,15
    4d20:	010e1393          	slli	t2,t3,0x10
    4d24:	02d62c23          	sw	a3,56(a2)
    4d28:	00f82023          	sw	a5,0(a6)
    4d2c:	00782223          	sw	t2,4(a6)
    4d30:	00229293          	slli	t0,t0,0x2
    4d34:	03c30313          	addi	t1,t1,60
    4d38:	00030793          	mv	a5,t1
    4d3c:	00f00813          	li	a6,15
    4d40:	0007a683          	lw	a3,0(a5)
    4d44:	00478793          	addi	a5,a5,4
    4d48:	00080393          	mv	t2,a6
    4d4c:	00168693          	addi	a3,a3,1
    4d50:	fed7ae23          	sw	a3,-4(a5)
    4d54:	00180813          	addi	a6,a6,1
    4d58:	fe7894e3          	bne	a7,t2,4d40 <game_export.constprop.0+0x15d4>
    4d5c:	001e8793          	addi	a5,t4,1
    4d60:	00530333          	add	t1,t1,t0
    4d64:	b1de0863          	beq	t3,t4,4074 <game_export.constprop.0+0x908>
    4d68:	00078e93          	mv	t4,a5
    4d6c:	fcdff06f          	j	4d38 <game_export.constprop.0+0x15cc>
    4d70:	00038793          	mv	a5,t2
    4d74:	3c000e13          	li	t3,960
    4d78:	acfe5e63          	bge	t3,a5,4054 <game_export.constprop.0+0x8e8>
    4d7c:	f0dff06f          	j	4c88 <game_export.constprop.0+0x151c>
    4d80:	000c0493          	mv	s1,s8
    4d84:	009ec463          	blt	t4,s1,4d8c <game_export.constprop.0+0x1620>
    4d88:	f19fe06f          	j	3ca0 <game_export.constprop.0+0x534>
    4d8c:	e11fe06f          	j	3b9c <game_export.constprop.0+0x430>
    4d90:	03462683          	lw	a3,52(a2)
    4d94:	ccd874e3          	bgeu	a6,a3,4a5c <game_export.constprop.0+0x12f0>
    4d98:	ffe00793          	li	a5,-2
    4d9c:	04f62023          	sw	a5,64(a2)
    4da0:	e51ff06f          	j	4bf0 <game_export.constprop.0+0x1484>
    4da4:	00038793          	mv	a5,t2
    4da8:	44c00313          	li	t1,1100
    4dac:	e2f352e3          	bge	t1,a5,4bd0 <game_export.constprop.0+0x1464>
    4db0:	d2dff06f          	j	4adc <game_export.constprop.0+0x1370>
    4db4:	00c6a783          	lw	a5,12(a3)
    4db8:	0047f793          	andi	a5,a5,4
    4dbc:	9e079c63          	bnez	a5,3fb4 <game_export.constprop.0+0x848>
    4dc0:	f61fe06f          	j	3d20 <game_export.constprop.0+0x5b4>
    4dc4:	03462783          	lw	a5,52(a2)
    4dc8:	00079463          	bnez	a5,4dd0 <game_export.constprop.0+0x1664>
    4dcc:	a45fe06f          	j	3810 <game_export.constprop.0+0xa4>
    4dd0:	ffe00793          	li	a5,-2
    4dd4:	04f62023          	sw	a5,64(a2)
    4dd8:	e69ff06f          	j	4c40 <game_export.constprop.0+0x14d4>
    4ddc:	ffe00713          	li	a4,-2
    4de0:	04e62023          	sw	a4,64(a2)
    4de4:	981ff06f          	j	4764 <game_export.constprop.0+0xff8>
    4de8:	fff7c793          	not	a5,a5
    4dec:	0087d793          	srli	a5,a5,0x8
    4df0:	fff7c793          	not	a5,a5
    4df4:	f61fe06f          	j	3d54 <game_export.constprop.0+0x5e8>
    4df8:	00ff07b7          	lui	a5,0xff0
    4dfc:	01478e93          	addi	t4,a5,20 # ff0014 <__freertos_irq_stack_top+0xfd5eb4>
    4e00:	01400793          	li	a5,20
    4e04:	c3dff06f          	j	4a40 <game_export.constprop.0+0x12d4>
    4e08:	ffe00793          	li	a5,-2
    4e0c:	04f62023          	sw	a5,64(a2)
    4e10:	ea0ff06f          	j	44b0 <game_export.constprop.0+0xd44>
    4e14:	ffe00793          	li	a5,-2
    4e18:	04f62023          	sw	a5,64(a2)
    4e1c:	c70ff06f          	j	428c <game_export.constprop.0+0xb20>
    4e20:	ffc00713          	li	a4,-4
    4e24:	04e62023          	sw	a4,64(a2)
    4e28:	93dff06f          	j	4764 <game_export.constprop.0+0xff8>
    4e2c:	00090e93          	mv	t4,s2
    4e30:	93de5463          	bge	t3,t4,3f58 <game_export.constprop.0+0x7ec>
    4e34:	824ff06f          	j	3e58 <game_export.constprop.0+0x6ec>
    4e38:	000e0693          	mv	a3,t3
    4e3c:	a8dfe06f          	j	38c8 <game_export.constprop.0+0x15c>
    4e40:	ffe00793          	li	a5,-2
    4e44:	04f62023          	sw	a5,64(a2)
    4e48:	e79fe06f          	j	3cc0 <game_export.constprop.0+0x554>
    4e4c:	ffc00793          	li	a5,-4
    4e50:	04f62023          	sw	a5,64(a2)
    4e54:	c38ff06f          	j	428c <game_export.constprop.0+0xb20>
    4e58:	ffc00793          	li	a5,-4
    4e5c:	04f62023          	sw	a5,64(a2)
    4e60:	e50ff06f          	j	44b0 <game_export.constprop.0+0xd44>
    4e64:	ffe00513          	li	a0,-2
    4e68:	00008067          	ret
    4e6c:	ffe00793          	li	a5,-2
    4e70:	04f62023          	sw	a5,64(a2)
    4e74:	a00ff06f          	j	4074 <game_export.constprop.0+0x908>
    4e78:	ffc00513          	li	a0,-4
    4e7c:	b65ff06f          	j	49e0 <game_export.constprop.0+0x1274>
    4e80:	ffc00793          	li	a5,-4
    4e84:	04f62023          	sw	a5,64(a2)
    4e88:	9ecff06f          	j	4074 <game_export.constprop.0+0x908>
    4e8c:	ffc00793          	li	a5,-4
    4e90:	04f62023          	sw	a5,64(a2)
    4e94:	e2dfe06f          	j	3cc0 <game_export.constprop.0+0x554>
    4e98:	ffe00793          	li	a5,-2
    4e9c:	04f62023          	sw	a5,64(a2)
    4ea0:	8d8ff06f          	j	3f78 <game_export.constprop.0+0x80c>
    4ea4:	ffe00793          	li	a5,-2
    4ea8:	04f62023          	sw	a5,64(a2)
    4eac:	b09ff06f          	j	49b4 <game_export.constprop.0+0x1248>
    4eb0:	ffc00793          	li	a5,-4
    4eb4:	04f62023          	sw	a5,64(a2)
    4eb8:	d89ff06f          	j	4c40 <game_export.constprop.0+0x14d4>
    4ebc:	ffc00793          	li	a5,-4
    4ec0:	04f62023          	sw	a5,64(a2)
    4ec4:	af1ff06f          	j	49b4 <game_export.constprop.0+0x1248>
    4ec8:	ffc00793          	li	a5,-4
    4ecc:	04f62023          	sw	a5,64(a2)
    4ed0:	8a8ff06f          	j	3f78 <game_export.constprop.0+0x80c>
    4ed4:	ffc00793          	li	a5,-4
    4ed8:	04f62023          	sw	a5,64(a2)
    4edc:	d15ff06f          	j	4bf0 <game_export.constprop.0+0x1484>

00004ee0 <engine_tiles_begin.constprop.0>:
    4ee0:	ffe00813          	li	a6,-2
    4ee4:	05052023          	sw	a6,64(a0)
    4ee8:	02052823          	sw	zero,48(a0)
    4eec:	02052a23          	sw	zero,52(a0)
    4ef0:	02052c23          	sw	zero,56(a0)
    4ef4:	00070813          	mv	a6,a4
    4ef8:	06069e63          	bnez	a3,4f74 <engine_tiles_begin.constprop.0+0x94>
    4efc:	08070863          	beqz	a4,4f8c <engine_tiles_begin.constprop.0+0xac>
    4f00:	08078663          	beqz	a5,4f8c <engine_tiles_begin.constprop.0+0xac>
    4f04:	02d52423          	sw	a3,40(a0)
    4f08:	50000693          	li	a3,1280
    4f0c:	00d52c23          	sw	a3,24(a0)
    4f10:	2d000693          	li	a3,720
    4f14:	f81088b7          	lui	a7,0xf8108
    4f18:	00d52e23          	sw	a3,28(a0)
    4f1c:	00f52423          	sw	a5,8(a0)
    4f20:	01400693          	li	a3,20
    4f24:	000087b7          	lui	a5,0x8
    4f28:	3c088713          	addi	a4,a7,960 # f81083c0 <__freertos_irq_stack_top+0xf80ee260>
    4f2c:	02d52023          	sw	a3,32(a0)
    4f30:	02f52623          	sw	a5,44(a0)
    4f34:	0f000693          	li	a3,240
    4f38:	000e17b7          	lui	a5,0xe1
    4f3c:	02f52e23          	sw	a5,60(a0)
    4f40:	00b52023          	sw	a1,0(a0)
    4f44:	00c52a23          	sw	a2,20(a0)
    4f48:	02d52223          	sw	a3,36(a0)
    4f4c:	01052223          	sw	a6,4(a0)
    4f50:	01152623          	sw	a7,12(a0)
    4f54:	00e52823          	sw	a4,16(a0)
    4f58:	04052023          	sw	zero,64(a0)
    4f5c:	f81087b7          	lui	a5,0xf8108
    4f60:	0007a023          	sw	zero,0(a5) # f8108000 <__freertos_irq_stack_top+0xf80edea0>
    4f64:	00478793          	addi	a5,a5,4
    4f68:	fee79ce3          	bne	a5,a4,4f60 <engine_tiles_begin.constprop.0+0x80>
    4f6c:	00000513          	li	a0,0
    4f70:	00008067          	ret
    4f74:	00058c63          	beqz	a1,4f8c <engine_tiles_begin.constprop.0+0xac>
    4f78:	00070a63          	beqz	a4,4f8c <engine_tiles_begin.constprop.0+0xac>
    4f7c:	00078863          	beqz	a5,4f8c <engine_tiles_begin.constprop.0+0xac>
    4f80:	00001737          	lui	a4,0x1
    4f84:	87270713          	addi	a4,a4,-1934 # 872 <CUSTOM2+0x817>
    4f88:	f6d77ee3          	bgeu	a4,a3,4f04 <engine_tiles_begin.constprop.0+0x24>
    4f8c:	ffe00513          	li	a0,-2
    4f90:	00008067          	ret

00004f94 <game_spawn.constprop.0.isra.0>:
    4f94:	00300893          	li	a7,3
    4f98:	1308e263          	bltu	a7,a6,50bc <game_spawn.constprop.0.isra.0+0x128>
    4f9c:	000108b7          	lui	a7,0x10
    4fa0:	01150e33          	add	t3,a0,a7
    4fa4:	0005c337          	lui	t1,0x5c
    4fa8:	11c36a63          	bltu	t1,t3,50bc <game_spawn.constprop.0.isra.0+0x128>
    4fac:	011588b3          	add	a7,a1,a7
    4fb0:	0004d337          	lui	t1,0x4d
    4fb4:	11136463          	bltu	t1,a7,50bc <game_spawn.constprop.0.isra.0+0x128>
    4fb8:	00004337          	lui	t1,0x4
    4fbc:	00660e33          	add	t3,a2,t1
    4fc0:	000088b7          	lui	a7,0x8
    4fc4:	0fc8ec63          	bltu	a7,t3,50bc <game_spawn.constprop.0.isra.0+0x128>
    4fc8:	00668333          	add	t1,a3,t1
    4fcc:	0e68e863          	bltu	a7,t1,50bc <game_spawn.constprop.0.isra.0+0x128>
    4fd0:	00007eb7          	lui	t4,0x7
    4fd4:	114e8e93          	addi	t4,t4,276 # 7114 <game>
    4fd8:	00012e37          	lui	t3,0x12
    4fdc:	01ce8e33          	add	t3,t4,t3
    4fe0:	036e5303          	lhu	t1,54(t3) # 12036 <game_runtime.c.5770da7d+0x842d>
    4fe4:	0c030e63          	beqz	t1,50c0 <game_spawn.constprop.0.isra.0+0x12c>
    4fe8:	fff30313          	addi	t1,t1,-1 # 3fff <game_export.constprop.0+0x893>
    4fec:	01031f13          	slli	t5,t1,0x10
    4ff0:	00009337          	lui	t1,0x9
    4ff4:	010f5f13          	srli	t5,t5,0x10
    4ff8:	80030313          	addi	t1,t1,-2048 # 8800 <game_scene.c.c3aa5d54+0x45>
    4ffc:	006f0333          	add	t1,t5,t1
    5000:	00131313          	slli	t1,t1,0x1
    5004:	006e8333          	add	t1,t4,t1
    5008:	00035383          	lhu	t2,0(t1)
    500c:	ff010113          	addi	sp,sp,-16
    5010:	00812623          	sw	s0,12(sp)
    5014:	00539f93          	slli	t6,t2,0x5
    5018:	01fe8333          	add	t1,t4,t6
    501c:	01032283          	lw	t0,16(t1)
    5020:	00200437          	lui	s0,0x200
    5024:	fff40413          	addi	s0,s0,-1 # 1fffff <__freertos_irq_stack_top+0x1e5e9f>
    5028:	00128293          	addi	t0,t0,1
    502c:	0282f2b3          	remu	t0,t0,s0
    5030:	00e31a23          	sh	a4,20(t1)
    5034:	00007737          	lui	a4,0x7
    5038:	00d32623          	sw	a3,12(t1)
    503c:	010f8f93          	addi	t6,t6,16
    5040:	00881813          	slli	a6,a6,0x8
    5044:	11e70713          	addi	a4,a4,286 # 711e <game+0xa>
    5048:	000076b7          	lui	a3,0x7
    504c:	03ee1b23          	sh	t5,54(t3)
    5050:	00a32023          	sw	a0,0(t1)
    5054:	00b32223          	sw	a1,4(t1)
    5058:	00c32423          	sw	a2,8(t1)
    505c:	00031b23          	sh	zero,22(t1)
    5060:	00ef8733          	add	a4,t6,a4
    5064:	0107e7b3          	or	a5,a5,a6
    5068:	12068693          	addi	a3,a3,288 # 7120 <game+0xc>
    506c:	00df8fb3          	add	t6,t6,a3
    5070:	00c12403          	lw	s0,12(sp)
    5074:	00100693          	li	a3,1
    5078:	00532823          	sw	t0,16(t1)
    507c:	00f71023          	sh	a5,0(a4)
    5080:	000f9023          	sh	zero,0(t6)
    5084:	034e5703          	lhu	a4,52(t3)
    5088:	01ce2783          	lw	a5,28(t3)
    508c:	00d30f23          	sb	a3,30(t1)
    5090:	011708b3          	add	a7,a4,a7
    5094:	00189893          	slli	a7,a7,0x1
    5098:	00170693          	addi	a3,a4,1
    509c:	011e8eb3          	add	t4,t4,a7
    50a0:	00178793          	addi	a5,a5,1
    50a4:	00e31c23          	sh	a4,24(t1)
    50a8:	02de1a23          	sh	a3,52(t3)
    50ac:	007e9023          	sh	t2,0(t4)
    50b0:	00fe2e23          	sw	a5,28(t3)
    50b4:	01010113          	addi	sp,sp,16
    50b8:	00008067          	ret
    50bc:	00008067          	ret
    50c0:	020e2783          	lw	a5,32(t3)
    50c4:	00178793          	addi	a5,a5,1
    50c8:	02fe2023          	sw	a5,32(t3)
    50cc:	00008067          	ret

000050d0 <emit.constprop.0>:
    50d0:	04058e13          	addi	t3,a1,64
    50d4:	00058793          	mv	a5,a1
    50d8:	040e7893          	andi	a7,t3,64
    50dc:	00050813          	mv	a6,a0
    50e0:	00869593          	slli	a1,a3,0x8
    50e4:	00861513          	slli	a0,a2,0x8
    50e8:	03f7f313          	andi	t1,a5,63
    50ec:	00088663          	beqz	a7,50f8 <emit.constprop.0+0x28>
    50f0:	04000693          	li	a3,64
    50f4:	40668333          	sub	t1,a3,t1
    50f8:	000078b7          	lui	a7,0x7
    50fc:	9b888893          	addi	a7,a7,-1608 # 69b8 <sine>
    5100:	00131313          	slli	t1,t1,0x1
    5104:	00688333          	add	t1,a7,t1
    5108:	080e7e13          	andi	t3,t3,128
    510c:	00031603          	lh	a2,0(t1)
    5110:	000e0463          	beqz	t3,5118 <emit.constprop.0+0x48>
    5114:	40c00633          	neg	a2,a2
    5118:	0407f693          	andi	a3,a5,64
    511c:	02e60633          	mul	a2,a2,a4
    5120:	03f7f313          	andi	t1,a5,63
    5124:	00068663          	beqz	a3,5130 <emit.constprop.0+0x60>
    5128:	04000693          	li	a3,64
    512c:	40668333          	sub	t1,a3,t1
    5130:	00131313          	slli	t1,t1,0x1
    5134:	006888b3          	add	a7,a7,t1
    5138:	0807f793          	andi	a5,a5,128
    513c:	00089683          	lh	a3,0(a7)
    5140:	00078463          	beqz	a5,5148 <emit.constprop.0+0x78>
    5144:	40d006b3          	neg	a3,a3
    5148:	02e686b3          	mul	a3,a3,a4
    514c:	0ff87813          	zext.b	a6,a6
    5150:	00000793          	li	a5,0
    5154:	1e000713          	li	a4,480
    5158:	e3dff06f          	j	4f94 <game_spawn.constprop.0.isra.0>

0000515c <bsp_printf>:
    515c:	f9010113          	addi	sp,sp,-112
    5160:	05212023          	sw	s2,64(sp)
    5164:	04112623          	sw	ra,76(sp)
    5168:	04812423          	sw	s0,72(sp)
    516c:	04912223          	sw	s1,68(sp)
    5170:	03312e23          	sw	s3,60(sp)
    5174:	03412c23          	sw	s4,56(sp)
    5178:	03512a23          	sw	s5,52(sp)
    517c:	00050913          	mv	s2,a0
    5180:	00054503          	lbu	a0,0(a0)
    5184:	06f12223          	sw	a5,100(sp)
    5188:	05410793          	addi	a5,sp,84
    518c:	04b12a23          	sw	a1,84(sp)
    5190:	04c12c23          	sw	a2,88(sp)
    5194:	04d12e23          	sw	a3,92(sp)
    5198:	06e12023          	sw	a4,96(sp)
    519c:	07012423          	sw	a6,104(sp)
    51a0:	07112623          	sw	a7,108(sp)
    51a4:	00f12623          	sw	a5,12(sp)
    51a8:	04050263          	beqz	a0,51ec <bsp_printf+0x90>
    51ac:	00007a37          	lui	s4,0x7
    51b0:	00000493          	li	s1,0
    51b4:	02500993          	li	s3,37
    51b8:	02000a93          	li	s5,32
    51bc:	8e0a0a13          	addi	s4,s4,-1824 # 68e0 <_data+0x164>
    51c0:	f8010437          	lui	s0,0xf8010
    51c4:	05350663          	beq	a0,s3,5210 <bsp_printf+0xb4>
    51c8:	00442783          	lw	a5,4(s0) # f8010004 <__freertos_irq_stack_top+0xf7ff5ea4>
    51cc:	0107d793          	srli	a5,a5,0x10
    51d0:	0ff7f793          	zext.b	a5,a5
    51d4:	fe078ae3          	beqz	a5,51c8 <bsp_printf+0x6c>
    51d8:	00a42023          	sw	a0,0(s0)
    51dc:	00148493          	addi	s1,s1,1
    51e0:	009907b3          	add	a5,s2,s1
    51e4:	0007c503          	lbu	a0,0(a5)
    51e8:	fc051ee3          	bnez	a0,51c4 <bsp_printf+0x68>
    51ec:	04c12083          	lw	ra,76(sp)
    51f0:	04812403          	lw	s0,72(sp)
    51f4:	04412483          	lw	s1,68(sp)
    51f8:	04012903          	lw	s2,64(sp)
    51fc:	03c12983          	lw	s3,60(sp)
    5200:	03812a03          	lw	s4,56(sp)
    5204:	03412a83          	lw	s5,52(sp)
    5208:	07010113          	addi	sp,sp,112
    520c:	00008067          	ret
    5210:	00148493          	addi	s1,s1,1
    5214:	009907b3          	add	a5,s2,s1
    5218:	0007c783          	lbu	a5,0(a5)
    521c:	fc0780e3          	beqz	a5,51dc <bsp_printf+0x80>
    5220:	fa878793          	addi	a5,a5,-88
    5224:	0ff7f793          	zext.b	a5,a5
    5228:	fefae4e3          	bltu	s5,a5,5210 <bsp_printf+0xb4>
    522c:	00279793          	slli	a5,a5,0x2
    5230:	014787b3          	add	a5,a5,s4
    5234:	0007a783          	lw	a5,0(a5)
    5238:	00078067          	jr	a5
    523c:	00c12783          	lw	a5,12(sp)
    5240:	000065b7          	lui	a1,0x6
    5244:	01c00693          	li	a3,28
    5248:	0007a803          	lw	a6,0(a5)
    524c:	00478793          	addi	a5,a5,4
    5250:	00f12623          	sw	a5,12(sp)
    5254:	7c858593          	addi	a1,a1,1992 # 67c8 <_data+0x4c>
    5258:	f8010737          	lui	a4,0xf8010
    525c:	ffc00513          	li	a0,-4
    5260:	00d857b3          	srl	a5,a6,a3
    5264:	00f7f793          	andi	a5,a5,15
    5268:	00f587b3          	add	a5,a1,a5
    526c:	0007c603          	lbu	a2,0(a5)
    5270:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff5ea4>
    5274:	0107d793          	srli	a5,a5,0x10
    5278:	0ff7f793          	zext.b	a5,a5
    527c:	fe078ae3          	beqz	a5,5270 <bsp_printf+0x114>
    5280:	00c72023          	sw	a2,0(a4)
    5284:	ffc68693          	addi	a3,a3,-4
    5288:	fca69ce3          	bne	a3,a0,5260 <bsp_printf+0x104>
    528c:	f51ff06f          	j	51dc <bsp_printf+0x80>
    5290:	00c12783          	lw	a5,12(sp)
    5294:	0007a503          	lw	a0,0(a5)
    5298:	00478793          	addi	a5,a5,4
    529c:	00f12623          	sw	a5,12(sp)
    52a0:	be8fe0ef          	jal	ra,3688 <_putchar_s>
    52a4:	f39ff06f          	j	51dc <bsp_printf+0x80>
    52a8:	00006537          	lui	a0,0x6
    52ac:	77c50513          	addi	a0,a0,1916 # 677c <_data>
    52b0:	bd8fe0ef          	jal	ra,3688 <_putchar_s>
    52b4:	f29ff06f          	j	51dc <bsp_printf+0x80>
    52b8:	00c12703          	lw	a4,12(sp)
    52bc:	00072783          	lw	a5,0(a4)
    52c0:	00470713          	addi	a4,a4,4
    52c4:	00e12623          	sw	a4,12(sp)
    52c8:	0c07ce63          	bltz	a5,53a4 <bsp_printf+0x248>
    52cc:	01010593          	addi	a1,sp,16
    52d0:	00058713          	mv	a4,a1
    52d4:	00a00613          	li	a2,10
    52d8:	00079463          	bnez	a5,52e0 <bsp_printf+0x184>
    52dc:	0ab71063          	bne	a4,a1,537c <bsp_printf+0x220>
    52e0:	02c7e6b3          	rem	a3,a5,a2
    52e4:	00170713          	addi	a4,a4,1
    52e8:	03068693          	addi	a3,a3,48
    52ec:	02c7c7b3          	div	a5,a5,a2
    52f0:	fed70fa3          	sb	a3,-1(a4)
    52f4:	fe5ff06f          	j	52d8 <bsp_printf+0x17c>
    52f8:	00c12783          	lw	a5,12(sp)
    52fc:	f8010737          	lui	a4,0xf8010
    5300:	0007a683          	lw	a3,0(a5)
    5304:	00478793          	addi	a5,a5,4
    5308:	00f12623          	sw	a5,12(sp)
    530c:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff5ea4>
    5310:	0107d793          	srli	a5,a5,0x10
    5314:	0ff7f793          	zext.b	a5,a5
    5318:	fe078ae3          	beqz	a5,530c <bsp_printf+0x1b0>
    531c:	0ff6f793          	zext.b	a5,a3
    5320:	00f72023          	sw	a5,0(a4)
    5324:	eb9ff06f          	j	51dc <bsp_printf+0x80>
    5328:	00c12783          	lw	a5,12(sp)
    532c:	000065b7          	lui	a1,0x6
    5330:	01c00693          	li	a3,28
    5334:	0007a803          	lw	a6,0(a5)
    5338:	00478793          	addi	a5,a5,4
    533c:	00f12623          	sw	a5,12(sp)
    5340:	7dc58593          	addi	a1,a1,2012 # 67dc <_data+0x60>
    5344:	f8010737          	lui	a4,0xf8010
    5348:	ffc00513          	li	a0,-4
    534c:	00d857b3          	srl	a5,a6,a3
    5350:	00f7f793          	andi	a5,a5,15
    5354:	00f587b3          	add	a5,a1,a5
    5358:	0007c603          	lbu	a2,0(a5)
    535c:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff5ea4>
    5360:	0107d793          	srli	a5,a5,0x10
    5364:	0ff7f793          	zext.b	a5,a5
    5368:	fe078ae3          	beqz	a5,535c <bsp_printf+0x200>
    536c:	00c72023          	sw	a2,0(a4)
    5370:	ffc68693          	addi	a3,a3,-4
    5374:	fca69ce3          	bne	a3,a0,534c <bsp_printf+0x1f0>
    5378:	e65ff06f          	j	51dc <bsp_printf+0x80>
    537c:	f80106b7          	lui	a3,0xf8010
    5380:	fff74603          	lbu	a2,-1(a4)
    5384:	fff70713          	addi	a4,a4,-1
    5388:	0046a783          	lw	a5,4(a3) # f8010004 <__freertos_irq_stack_top+0xf7ff5ea4>
    538c:	0107d793          	srli	a5,a5,0x10
    5390:	0ff7f793          	zext.b	a5,a5
    5394:	fe078ae3          	beqz	a5,5388 <bsp_printf+0x22c>
    5398:	00c6a023          	sw	a2,0(a3)
    539c:	feb712e3          	bne	a4,a1,5380 <bsp_printf+0x224>
    53a0:	e3dff06f          	j	51dc <bsp_printf+0x80>
    53a4:	f80106b7          	lui	a3,0xf8010
    53a8:	0046a703          	lw	a4,4(a3) # f8010004 <__freertos_irq_stack_top+0xf7ff5ea4>
    53ac:	01075713          	srli	a4,a4,0x10
    53b0:	0ff77713          	zext.b	a4,a4
    53b4:	fe070ae3          	beqz	a4,53a8 <bsp_printf+0x24c>
    53b8:	02d00713          	li	a4,45
    53bc:	00e6a023          	sw	a4,0(a3)
    53c0:	40f007b3          	neg	a5,a5
    53c4:	f09ff06f          	j	52cc <bsp_printf+0x170>

000053c8 <stop>:
    53c8:	00050593          	mv	a1,a0
    53cc:	00006537          	lui	a0,0x6
    53d0:	ff010113          	addi	sp,sp,-16
    53d4:	7f050513          	addi	a0,a0,2032 # 67f0 <_data+0x74>
    53d8:	00112623          	sw	ra,12(sp)
    53dc:	d81ff0ef          	jal	ra,515c <bsp_printf>
    53e0:	00000013          	nop
    53e4:	00000013          	nop
    53e8:	ff9ff06f          	j	53e0 <stop+0x18>

000053ec <service_frame>:
    53ec:	01452783          	lw	a5,20(a0)
    53f0:	fb010113          	addi	sp,sp,-80
    53f4:	04812423          	sw	s0,72(sp)
    53f8:	04112623          	sw	ra,76(sp)
    53fc:	04912223          	sw	s1,68(sp)
    5400:	05212023          	sw	s2,64(sp)
    5404:	03312e23          	sw	s3,60(sp)
    5408:	03412c23          	sw	s4,56(sp)
    540c:	03512a23          	sw	s5,52(sp)
    5410:	03612823          	sw	s6,48(sp)
    5414:	03712623          	sw	s7,44(sp)
    5418:	03812423          	sw	s8,40(sp)
    541c:	03912223          	sw	s9,36(sp)
    5420:	03a12023          	sw	s10,32(sp)
    5424:	01b12e23          	sw	s11,28(sp)
    5428:	00050413          	mv	s0,a0
    542c:	08078463          	beqz	a5,54b4 <service_frame+0xc8>
    5430:	01052903          	lw	s2,16(a0)
    5434:	01852703          	lw	a4,24(a0)
    5438:	82818493          	addi	s1,gp,-2008 # 6d30 <slots>
    543c:	00391793          	slli	a5,s2,0x3
    5440:	00f486b3          	add	a3,s1,a5
    5444:	0006a683          	lw	a3,0(a3)
    5448:	24071863          	bnez	a4,5698 <service_frame+0x2ac>
    544c:	02452603          	lw	a2,36(a0)
    5450:	00052703          	lw	a4,0(a0)
    5454:	00891993          	slli	s3,s2,0x8
    5458:	4c060663          	beqz	a2,5924 <service_frame+0x538>
    545c:	00c72683          	lw	a3,12(a4)
    5460:	013489b3          	add	s3,s1,s3
    5464:	00f487b3          	add	a5,s1,a5
    5468:	0016f693          	andi	a3,a3,1
    546c:	0007a783          	lw	a5,0(a5)
    5470:	0a89a603          	lw	a2,168(s3) # 2800a8 <__freertos_irq_stack_top+0x265f48>
    5474:	0a09a583          	lw	a1,160(s3)
    5478:	00442503          	lw	a0,4(s0)
    547c:	0c069263          	bnez	a3,5540 <service_frame+0x154>
    5480:	03872683          	lw	a3,56(a4)
    5484:	02d79463          	bne	a5,a3,54ac <service_frame+0xc0>
    5488:	03872683          	lw	a3,56(a4)
    548c:	40f686b3          	sub	a3,a3,a5
    5490:	0a06c863          	bltz	a3,5540 <service_frame+0x154>
    5494:	0ff0000f          	fence
    5498:	08472683          	lw	a3,132(a4)
    549c:	08072703          	lw	a4,128(a4)
    54a0:	04068c63          	beqz	a3,54f8 <service_frame+0x10c>
    54a4:	40e78733          	sub	a4,a5,a4
    54a8:	04074863          	bltz	a4,54f8 <service_frame+0x10c>
    54ac:	00b00513          	li	a0,11
    54b0:	f19ff0ef          	jal	ra,53c8 <stop>
    54b4:	03452783          	lw	a5,52(a0)
    54b8:	08079c63          	bnez	a5,5550 <service_frame+0x164>
    54bc:	04c12083          	lw	ra,76(sp)
    54c0:	04812403          	lw	s0,72(sp)
    54c4:	04412483          	lw	s1,68(sp)
    54c8:	04012903          	lw	s2,64(sp)
    54cc:	03c12983          	lw	s3,60(sp)
    54d0:	03812a03          	lw	s4,56(sp)
    54d4:	03412a83          	lw	s5,52(sp)
    54d8:	03012b03          	lw	s6,48(sp)
    54dc:	02c12b83          	lw	s7,44(sp)
    54e0:	02812c03          	lw	s8,40(sp)
    54e4:	02412c83          	lw	s9,36(sp)
    54e8:	02012d03          	lw	s10,32(sp)
    54ec:	01c12d83          	lw	s11,28(sp)
    54f0:	05010113          	addi	sp,sp,80
    54f4:	00008067          	ret
    54f8:	06452703          	lw	a4,100(a0)
    54fc:	fae788e3          	beq	a5,a4,54ac <service_frame+0xc0>
    5500:	00852703          	lw	a4,8(a0)
    5504:	00177693          	andi	a3,a4,1
    5508:	fa0682e3          	beqz	a3,54ac <service_frame+0xc0>
    550c:	00277713          	andi	a4,a4,2
    5510:	02070863          	beqz	a4,5540 <service_frame+0x154>
    5514:	00259593          	slli	a1,a1,0x2
    5518:	0025d593          	srli	a1,a1,0x2
    551c:	01e61613          	slli	a2,a2,0x1e
    5520:	02f52823          	sw	a5,48(a0)
    5524:	00b66633          	or	a2,a2,a1
    5528:	02c52a23          	sw	a2,52(a0)
    552c:	0ff0000f          	fence
    5530:	00100793          	li	a5,1
    5534:	02f52c23          	sw	a5,56(a0)
    5538:	0ff0000f          	fence
    553c:	00f42c23          	sw	a5,24(s0)
    5540:	03442783          	lw	a5,52(s0)
    5544:	f6078ce3          	beqz	a5,54bc <service_frame+0xd0>
    5548:	01442783          	lw	a5,20(s0)
    554c:	f60798e3          	bnez	a5,54bc <service_frame+0xd0>
    5550:	00442783          	lw	a5,4(s0)
    5554:	03042a03          	lw	s4,48(s0)
    5558:	00042603          	lw	a2,0(s0)
    555c:	0087a703          	lw	a4,8(a5)
    5560:	00177693          	andi	a3,a4,1
    5564:	70068663          	beqz	a3,5c70 <engine.c.abacf3a2+0x20e>
    5568:	00277713          	andi	a4,a4,2
    556c:	f40708e3          	beqz	a4,54bc <service_frame+0xd0>
    5570:	001a1993          	slli	s3,s4,0x1
    5574:	0287a683          	lw	a3,40(a5)
    5578:	01498733          	add	a4,s3,s4
    557c:	82818493          	addi	s1,gp,-2008 # 6d30 <slots>
    5580:	00471713          	slli	a4,a4,0x4
    5584:	00e48933          	add	s2,s1,a4
    5588:	36d92c23          	sw	a3,888(s2) # 500378 <__freertos_irq_stack_top+0x4e6218>
    558c:	00c7a583          	lw	a1,12(a5)
    5590:	36b92e23          	sw	a1,892(s2)
    5594:	0107a583          	lw	a1,16(a5)
    5598:	38b92023          	sw	a1,896(s2)
    559c:	01c7a583          	lw	a1,28(a5)
    55a0:	38b92223          	sw	a1,900(s2)
    55a4:	02c7a783          	lw	a5,44(a5)
    55a8:	6cf6f463          	bgeu	a3,a5,5c70 <engine.c.abacf3a2+0x20e>
    55ac:	100005b7          	lui	a1,0x10000
    55b0:	6cf5e063          	bltu	a1,a5,5c70 <engine.c.abacf3a2+0x20e>
    55b4:	00c62583          	lw	a1,12(a2)
    55b8:	0015f593          	andi	a1,a1,1
    55bc:	f00590e3          	bnez	a1,54bc <service_frame+0xd0>
    55c0:	04d62023          	sw	a3,64(a2)
    55c4:	04f62223          	sw	a5,68(a2)
    55c8:	0ff0000f          	fence
    55cc:	00c62783          	lw	a5,12(a2)
    55d0:	0017f793          	andi	a5,a5,1
    55d4:	ee0794e3          	bnez	a5,54bc <service_frame+0xd0>
    55d8:	37848c13          	addi	s8,s1,888
    55dc:	00100d13          	li	s10,1
    55e0:	00ec0c33          	add	s8,s8,a4
    55e4:	07a62e23          	sw	s10,124(a2)
    55e8:	0ff0000f          	fence
    55ec:	00842503          	lw	a0,8(s0)
    55f0:	2a048593          	addi	a1,s1,672
    55f4:	f8b0c7b7          	lui	a5,0xf8b0c
    55f8:	ff87ab83          	lw	s7,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1e98>
    55fc:	ee9fd0ef          	jal	ra,34e4 <platform_snapshot>
    5600:	03042b03          	lw	s6,48(s0)
    5604:	00042a83          	lw	s5,0(s0)
    5608:	00810693          	addi	a3,sp,8
    560c:	003b1b13          	slli	s6,s6,0x3
    5610:	01648cb3          	add	s9,s1,s6
    5614:	000c8613          	mv	a2,s9
    5618:	000c0593          	mv	a1,s8
    561c:	000a8513          	mv	a0,s5
    5620:	dcdfd0ef          	jal	ra,33ec <validate>
    5624:	06051663          	bnez	a0,5690 <service_frame+0x2a4>
    5628:	3a794783          	lbu	a5,935(s2)
    562c:	06079263          	bnez	a5,5690 <service_frame+0x2a4>
    5630:	088aa683          	lw	a3,136(s5) # ff0088 <__freertos_irq_stack_top+0xfd5f28>
    5634:	3a694703          	lbu	a4,934(s2)
    5638:	00800793          	li	a5,8
    563c:	40d787b3          	sub	a5,a5,a3
    5640:	50071263          	bnez	a4,5b44 <engine.c.abacf3a2+0xe2>
    5644:	04fd7663          	bgeu	s10,a5,5690 <service_frame+0x2a4>
    5648:	014985b3          	add	a1,s3,s4
    564c:	00459593          	slli	a1,a1,0x4
    5650:	00b485b3          	add	a1,s1,a1
    5654:	3a45d783          	lhu	a5,932(a1) # 100003a4 <__freertos_irq_stack_top+0xffe6244>
    5658:	3845a703          	lw	a4,900(a1)
    565c:	3805a683          	lw	a3,896(a1)
    5660:	37c5a603          	lw	a2,892(a1)
    5664:	3785a583          	lw	a1,888(a1)
    5668:	00c10813          	addi	a6,sp,12
    566c:	000a8513          	mv	a0,s5
    5670:	cc5fd0ef          	jal	ra,3334 <engine_fill_submit>
    5674:	00051e63          	bnez	a0,5690 <service_frame+0x2a4>
    5678:	00810693          	addi	a3,sp,8
    567c:	000c8613          	mv	a2,s9
    5680:	000c0593          	mv	a1,s8
    5684:	000a8513          	mv	a0,s5
    5688:	d65fd0ef          	jal	ra,33ec <validate>
    568c:	4c050063          	beqz	a0,5b4c <engine.c.abacf3a2+0xea>
    5690:	01000513          	li	a0,16
    5694:	d35ff0ef          	jal	ra,53c8 <stop>
    5698:	00452783          	lw	a5,4(a0)
    569c:	05c7a703          	lw	a4,92(a5)
    56a0:	5c071c63          	bnez	a4,5c78 <engine.c.abacf3a2+0x216>
    56a4:	0607a703          	lw	a4,96(a5)
    56a8:	5c071863          	bnez	a4,5c78 <engine.c.abacf3a2+0x216>
    56ac:	0087a703          	lw	a4,8(a5)
    56b0:	02077713          	andi	a4,a4,32
    56b4:	e80706e3          	beqz	a4,5540 <service_frame+0x154>
    56b8:	0447a703          	lw	a4,68(a5)
    56bc:	e8d712e3          	bne	a4,a3,5540 <service_frame+0x154>
    56c0:	0ff0000f          	fence
    56c4:	0407a703          	lw	a4,64(a5)
    56c8:	01052a03          	lw	s4,16(a0)
    56cc:	0687ac03          	lw	s8,104(a5)
    56d0:	0487a603          	lw	a2,72(a5)
    56d4:	04c7a683          	lw	a3,76(a5)
    56d8:	0507ab03          	lw	s6,80(a5)
    56dc:	0547ab83          	lw	s7,84(a5)
    56e0:	f8b0c7b7          	lui	a5,0xf8b0c
    56e4:	02052583          	lw	a1,32(a0)
    56e8:	ff87aa83          	lw	s5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1e98>
    56ec:	00452703          	lw	a4,4(a0)
    56f0:	008a1a13          	slli	s4,s4,0x8
    56f4:	014487b3          	add	a5,s1,s4
    56f8:	40ba8ab3          	sub	s5,s5,a1
    56fc:	16c7ac23          	sw	a2,376(a5)
    5700:	0d57a823          	sw	s5,208(a5)
    5704:	16d7ae23          	sw	a3,380(a5)
    5708:	1967a023          	sw	s6,384(a5)
    570c:	1977a223          	sw	s7,388(a5)
    5710:	05872683          	lw	a3,88(a4)
    5714:	00c52503          	lw	a0,12(a0)
    5718:	0a07a903          	lw	s2,160(a5)
    571c:	0ed7a623          	sw	a3,236(a5)
    5720:	05c72683          	lw	a3,92(a4)
    5724:	3604a603          	lw	a2,864(s1)
    5728:	0a048593          	addi	a1,s1,160
    572c:	0ed7a823          	sw	a3,240(a5)
    5730:	06072703          	lw	a4,96(a4)
    5734:	3524a823          	sw	s2,848(s1)
    5738:	34d4ac23          	sw	a3,856(s1)
    573c:	0ee7aa23          	sw	a4,244(a5)
    5740:	34e4ae23          	sw	a4,860(s1)
    5744:	014589b3          	add	s3,a1,s4
    5748:	3a060e63          	beqz	a2,5b04 <engine.c.abacf3a2+0xa2>
    574c:	0fc7a783          	lw	a5,252(a5)
    5750:	3704a603          	lw	a2,880(s1)
    5754:	3744a683          	lw	a3,884(s1)
    5758:	3644a703          	lw	a4,868(s1)
    575c:	00c78633          	add	a2,a5,a2
    5760:	00f637b3          	sltu	a5,a2,a5
    5764:	00d786b3          	add	a3,a5,a3
    5768:	00170c93          	addi	s9,a4,1
    576c:	36c4a823          	sw	a2,880(s1)
    5770:	36d4aa23          	sw	a3,884(s1)
    5774:	3794a223          	sw	s9,868(s1)
    5778:	0a0c0863          	beqz	s8,5828 <service_frame+0x43c>
    577c:	3684ad03          	lw	s10,872(s1)
    5780:	36c4a783          	lw	a5,876(s1)
    5784:	41ab0d33          	sub	s10,s6,s10
    5788:	01ab3733          	sltu	a4,s6,s10
    578c:	40fb87b3          	sub	a5,s7,a5
    5790:	40e78db3          	sub	s11,a5,a4
    5794:	00e79463          	bne	a5,a4,579c <service_frame+0x3b0>
    5798:	098d6863          	bltu	s10,s8,5828 <service_frame+0x43c>
    579c:	00d667b3          	or	a5,a2,a3
    57a0:	08078463          	beqz	a5,5828 <service_frame+0x43c>
    57a4:	01f69793          	slli	a5,a3,0x1f
    57a8:	00165713          	srli	a4,a2,0x1
    57ac:	02ac85b3          	mul	a1,s9,a0
    57b0:	00e7e733          	or	a4,a5,a4
    57b4:	0016d813          	srli	a6,a3,0x1
    57b8:	02acb7b3          	mulhu	a5,s9,a0
    57bc:	00e58533          	add	a0,a1,a4
    57c0:	00b535b3          	sltu	a1,a0,a1
    57c4:	010787b3          	add	a5,a5,a6
    57c8:	00f585b3          	add	a1,a1,a5
    57cc:	680000ef          	jal	ra,5e4c <__udivdi3>
    57d0:	039c0733          	mul	a4,s8,s9
    57d4:	01fd9693          	slli	a3,s11,0x1f
    57d8:	001d5793          	srli	a5,s10,0x1
    57dc:	00f6e7b3          	or	a5,a3,a5
    57e0:	34a4a423          	sw	a0,840(s1)
    57e4:	001dd593          	srli	a1,s11,0x1
    57e8:	000d0613          	mv	a2,s10
    57ec:	000d8693          	mv	a3,s11
    57f0:	039c3c33          	mulhu	s8,s8,s9
    57f4:	00f70533          	add	a0,a4,a5
    57f8:	00e53733          	sltu	a4,a0,a4
    57fc:	00bc05b3          	add	a1,s8,a1
    5800:	00b705b3          	add	a1,a4,a1
    5804:	648000ef          	jal	ra,5e4c <__udivdi3>
    5808:	00000793          	li	a5,0
    580c:	00000813          	li	a6,0
    5810:	34a4a623          	sw	a0,844(s1)
    5814:	3764a423          	sw	s6,872(s1)
    5818:	3774a623          	sw	s7,876(s1)
    581c:	36f4a823          	sw	a5,880(s1)
    5820:	3704aa23          	sw	a6,884(s1)
    5824:	3604a223          	sw	zero,868(s1)
    5828:	014486b3          	add	a3,s1,s4
    582c:	0b86a603          	lw	a2,184(a3)
    5830:	0c46a783          	lw	a5,196(a3)
    5834:	0c86a703          	lw	a4,200(a3)
    5838:	0cc6a503          	lw	a0,204(a3)
    583c:	00f607b3          	add	a5,a2,a5
    5840:	00e78733          	add	a4,a5,a4
    5844:	00f735b3          	sltu	a1,a4,a5
    5848:	00c7b633          	sltu	a2,a5,a2
    584c:	00a708b3          	add	a7,a4,a0
    5850:	00c58633          	add	a2,a1,a2
    5854:	00e8b733          	sltu	a4,a7,a4
    5858:	00c70733          	add	a4,a4,a2
    585c:	0d86a583          	lw	a1,216(a3)
    5860:	00100813          	li	a6,1
    5864:	00071463          	bnez	a4,586c <service_frame+0x480>
    5868:	0115b833          	sltu	a6,a1,a7
    586c:	01448633          	add	a2,s1,s4
    5870:	10062703          	lw	a4,256(a2)
    5874:	10c62e03          	lw	t3,268(a2)
    5878:	10862303          	lw	t1,264(a2)
    587c:	11062883          	lw	a7,272(a2)
    5880:	01c70733          	add	a4,a4,t3
    5884:	00f5b7b3          	sltu	a5,a1,a5
    5888:	00670733          	add	a4,a4,t1
    588c:	0d06ae23          	sw	a6,220(a3)
    5890:	0ef62023          	sw	a5,224(a2)
    5894:	01170733          	add	a4,a4,a7
    5898:	00155693          	srli	a3,a0,0x1
    589c:	00e6f663          	bgeu	a3,a4,58a8 <service_frame+0x4bc>
    58a0:	0027e793          	ori	a5,a5,2
    58a4:	0ef62023          	sw	a5,224(a2)
    58a8:	00a5fa63          	bgeu	a1,a0,58bc <service_frame+0x4d0>
    58ac:	01448733          	add	a4,s1,s4
    58b0:	0e072783          	lw	a5,224(a4)
    58b4:	0047e793          	ori	a5,a5,4
    58b8:	0ef72023          	sw	a5,224(a4)
    58bc:	0155fa63          	bgeu	a1,s5,58d0 <service_frame+0x4e4>
    58c0:	01448733          	add	a4,s1,s4
    58c4:	0e072783          	lw	a5,224(a4)
    58c8:	0087e793          	ori	a5,a5,8
    58cc:	0ef72023          	sw	a5,224(a4)
    58d0:	fff90613          	addi	a2,s2,-1
    58d4:	7ff67613          	andi	a2,a2,2047
    58d8:	00861613          	slli	a2,a2,0x8
    58dc:	00a00537          	lui	a0,0xa00
    58e0:	41360633          	sub	a2,a2,s3
    58e4:	04050713          	addi	a4,a0,64 # a00040 <__freertos_irq_stack_top+0x9e5ee0>
    58e8:	00098793          	mv	a5,s3
    58ec:	10098593          	addi	a1,s3,256
    58f0:	00e60633          	add	a2,a2,a4
    58f4:	0007a683          	lw	a3,0(a5)
    58f8:	00f60733          	add	a4,a2,a5
    58fc:	00478793          	addi	a5,a5,4
    5900:	00d72023          	sw	a3,0(a4)
    5904:	fef598e3          	bne	a1,a5,58f4 <service_frame+0x508>
    5908:	0330000f          	fence	rw,rw
    590c:	01448a33          	add	s4,s1,s4
    5910:	0a0a2783          	lw	a5,160(s4)
    5914:	00f52623          	sw	a5,12(a0)
    5918:	00042a23          	sw	zero,20(s0)
    591c:	00042c23          	sw	zero,24(s0)
    5920:	c21ff06f          	j	5540 <service_frame+0x154>
    5924:	03872783          	lw	a5,56(a4)
    5928:	40d787b3          	sub	a5,a5,a3
    592c:	b807c8e3          	bltz	a5,54bc <service_frame+0xd0>
    5930:	0ff0000f          	fence
    5934:	08472783          	lw	a5,132(a4)
    5938:	08072703          	lw	a4,128(a4)
    593c:	1a079c63          	bnez	a5,5af4 <engine.c.abacf3a2+0x92>
    5940:	02442783          	lw	a5,36(s0)
    5944:	01042903          	lw	s2,16(s0)
    5948:	32079c63          	bnez	a5,5c80 <engine.c.abacf3a2+0x21e>
    594c:	f8b0c7b7          	lui	a5,0xf8b0c
    5950:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1e98>
    5954:	00842503          	lw	a0,8(s0)
    5958:	01048593          	addi	a1,s1,16
    595c:	02f42023          	sw	a5,32(s0)
    5960:	b85fd0ef          	jal	ra,34e4 <platform_snapshot>
    5964:	02042a83          	lw	s5,32(s0)
    5968:	01c42a03          	lw	s4,28(s0)
    596c:	00891993          	slli	s3,s2,0x8
    5970:	013487b3          	add	a5,s1,s3
    5974:	414a8933          	sub	s2,s5,s4
    5978:	0a048513          	addi	a0,s1,160
    597c:	05898693          	addi	a3,s3,88
    5980:	0d27a623          	sw	s2,204(a5)
    5984:	2b048613          	addi	a2,s1,688
    5988:	02048793          	addi	a5,s1,32
    598c:	00d506b3          	add	a3,a0,a3
    5990:	0007a703          	lw	a4,0(a5)
    5994:	00062583          	lw	a1,0(a2)
    5998:	00478793          	addi	a5,a5,4
    599c:	00460613          	addi	a2,a2,4
    59a0:	40b70733          	sub	a4,a4,a1
    59a4:	00e6a023          	sw	a4,0(a3)
    59a8:	00468693          	addi	a3,a3,4
    59ac:	fef512e3          	bne	a0,a5,5990 <service_frame+0x5a4>
    59b0:	013487b3          	add	a5,s1,s3
    59b4:	0b47ab03          	lw	s6,180(a5)
    59b8:	0d47ab83          	lw	s7,212(a5)
    59bc:	000b0613          	mv	a2,s6
    59c0:	120b0663          	beqz	s6,5aec <engine.c.abacf3a2+0x8a>
    59c4:	00891793          	slli	a5,s2,0x8
    59c8:	00c78533          	add	a0,a5,a2
    59cc:	00f537b3          	sltu	a5,a0,a5
    59d0:	01895713          	srli	a4,s2,0x18
    59d4:	00153593          	seqz	a1,a0
    59d8:	00e787b3          	add	a5,a5,a4
    59dc:	00000693          	li	a3,0
    59e0:	fff50513          	addi	a0,a0,-1
    59e4:	40b785b3          	sub	a1,a5,a1
    59e8:	464000ef          	jal	ra,5e4c <__udivdi3>
    59ec:	00058463          	beqz	a1,59f4 <service_frame+0x608>
    59f0:	fff00513          	li	a0,-1
    59f4:	3304a683          	lw	a3,816(s1)
    59f8:	0c068e63          	beqz	a3,5ad4 <engine.c.abacf3a2+0x72>
    59fc:	3344a603          	lw	a2,820(s1)
    5a00:	fff00813          	li	a6,-1
    5a04:	00361593          	slli	a1,a2,0x3
    5a08:	40c58733          	sub	a4,a1,a2
    5a0c:	00a707b3          	add	a5,a4,a0
    5a10:	00e5b5b3          	sltu	a1,a1,a4
    5a14:	01d65613          	srli	a2,a2,0x1d
    5a18:	00e7b733          	sltu	a4,a5,a4
    5a1c:	40b60633          	sub	a2,a2,a1
    5a20:	00c70733          	add	a4,a4,a2
    5a24:	01d71713          	slli	a4,a4,0x1d
    5a28:	0037d793          	srli	a5,a5,0x3
    5a2c:	00f767b3          	or	a5,a4,a5
    5a30:	32f4aa23          	sw	a5,820(s1)
    5a34:	050b8663          	beq	s7,a6,5a80 <engine.c.abacf3a2+0x1e>
    5a38:	33c4a783          	lw	a5,828(s1)
    5a3c:	00379613          	slli	a2,a5,0x3
    5a40:	40f60733          	sub	a4,a2,a5
    5a44:	00e63633          	sltu	a2,a2,a4
    5a48:	01d7d793          	srli	a5,a5,0x1d
    5a4c:	40c78633          	sub	a2,a5,a2
    5a50:	1f2bfc63          	bgeu	s7,s2,5c48 <engine.c.abacf3a2+0x1e6>
    5a54:	41790933          	sub	s2,s2,s7
    5a58:	00e90733          	add	a4,s2,a4
    5a5c:	3404a583          	lw	a1,832(s1)
    5a60:	012737b3          	sltu	a5,a4,s2
    5a64:	00c787b3          	add	a5,a5,a2
    5a68:	01d79793          	slli	a5,a5,0x1d
    5a6c:	00375713          	srli	a4,a4,0x3
    5a70:	00e7e733          	or	a4,a5,a4
    5a74:	00158793          	addi	a5,a1,1
    5a78:	32e4ae23          	sw	a4,828(s1)
    5a7c:	34f4a023          	sw	a5,832(s1)
    5a80:	fff00793          	li	a5,-1
    5a84:	04f69e63          	bne	a3,a5,5ae0 <engine.c.abacf3a2+0x7e>
    5a88:	01042683          	lw	a3,16(s0)
    5a8c:	00042703          	lw	a4,0(s0)
    5a90:	00369793          	slli	a5,a3,0x3
    5a94:	00f486b3          	add	a3,s1,a5
    5a98:	0046a583          	lw	a1,4(a3)
    5a9c:	0006a603          	lw	a2,0(a3)
    5aa0:	08058a63          	beqz	a1,5b34 <engine.c.abacf3a2+0xd2>
    5aa4:	03872583          	lw	a1,56(a4)
    5aa8:	40c585b3          	sub	a1,a1,a2
    5aac:	0205c063          	bltz	a1,5acc <engine.c.abacf3a2+0x6a>
    5ab0:	0ff0000f          	fence
    5ab4:	08472583          	lw	a1,132(a4)
    5ab8:	08072703          	lw	a4,128(a4)
    5abc:	04058e63          	beqz	a1,5b18 <engine.c.abacf3a2+0xb6>
    5ac0:	40e60633          	sub	a2,a2,a4
    5ac4:	04064a63          	bltz	a2,5b18 <engine.c.abacf3a2+0xb6>
    5ac8:	0006a223          	sw	zero,4(a3)
    5acc:	00a00513          	li	a0,10
    5ad0:	8f9ff0ef          	jal	ra,53c8 <stop>
    5ad4:	32a4aa23          	sw	a0,820(s1)
    5ad8:	3204ac23          	sw	zero,824(s1)
    5adc:	3204ae23          	sw	zero,828(s1)
    5ae0:	00168693          	addi	a3,a3,1
    5ae4:	32d4a823          	sw	a3,816(s1)
    5ae8:	fa1ff06f          	j	5a88 <engine.c.abacf3a2+0x26>
    5aec:	00100613          	li	a2,1
    5af0:	ed5ff06f          	j	59c4 <service_frame+0x5d8>
    5af4:	40e686b3          	sub	a3,a3,a4
    5af8:	e406c4e3          	bltz	a3,5940 <service_frame+0x554>
    5afc:	00900513          	li	a0,9
    5b00:	8c9ff0ef          	jal	ra,53c8 <stop>
    5b04:	00100793          	li	a5,1
    5b08:	36f4a023          	sw	a5,864(s1)
    5b0c:	3764a423          	sw	s6,872(s1)
    5b10:	3774a623          	sw	s7,876(s1)
    5b14:	d15ff06f          	j	5828 <service_frame+0x43c>
    5b18:	01042683          	lw	a3,16(s0)
    5b1c:	00f487b3          	add	a5,s1,a5
    5b20:	01348733          	add	a4,s1,s3
    5b24:	0b472b03          	lw	s6,180(a4)
    5b28:	00042703          	lw	a4,0(s0)
    5b2c:	0007a223          	sw	zero,4(a5)
    5b30:	00369793          	slli	a5,a3,0x3
    5b34:	00100693          	li	a3,1
    5b38:	02d42223          	sw	a3,36(s0)
    5b3c:	03642423          	sw	s6,40(s0)
    5b40:	91dff06f          	j	545c <service_frame+0x70>
    5b44:	b2079ae3          	bnez	a5,5678 <service_frame+0x28c>
    5b48:	b49ff06f          	j	5690 <service_frame+0x2a4>
    5b4c:	088aa703          	lw	a4,136(s5)
    5b50:	00800793          	li	a5,8
    5b54:	b2f70ee3          	beq	a4,a5,5690 <service_frame+0x2a4>
    5b58:	014987b3          	add	a5,s3,s4
    5b5c:	00479793          	slli	a5,a5,0x4
    5b60:	00f487b3          	add	a5,s1,a5
    5b64:	3a67c703          	lbu	a4,934(a5)
    5b68:	00e03733          	snez	a4,a4
    5b6c:	00570713          	addi	a4,a4,5
    5b70:	00eaa823          	sw	a4,16(s5)
    5b74:	3787a703          	lw	a4,888(a5)
    5b78:	00eaac23          	sw	a4,24(s5)
    5b7c:	3847a703          	lw	a4,900(a5)
    5b80:	02eaa423          	sw	a4,40(s5)
    5b84:	37c7a703          	lw	a4,892(a5)
    5b88:	04eaa823          	sw	a4,80(s5)
    5b8c:	3807a703          	lw	a4,896(a5)
    5b90:	04eaaa23          	sw	a4,84(s5)
    5b94:	3a47d703          	lhu	a4,932(a5)
    5b98:	02eaa623          	sw	a4,44(s5)
    5b9c:	3887a703          	lw	a4,904(a5)
    5ba0:	08eaa623          	sw	a4,140(s5)
    5ba4:	38c7a703          	lw	a4,908(a5)
    5ba8:	08eaa823          	sw	a4,144(s5)
    5bac:	3907a703          	lw	a4,912(a5)
    5bb0:	08eaaa23          	sw	a4,148(s5)
    5bb4:	3947a703          	lw	a4,916(a5)
    5bb8:	08eaac23          	sw	a4,152(s5)
    5bbc:	3987a703          	lw	a4,920(a5)
    5bc0:	08eaae23          	sw	a4,156(s5)
    5bc4:	39c7a703          	lw	a4,924(a5)
    5bc8:	0aeaa023          	sw	a4,160(s5)
    5bcc:	3a07a703          	lw	a4,928(a5)
    5bd0:	0aeaa223          	sw	a4,164(s5)
    5bd4:	3a77c783          	lbu	a5,935(a5)
    5bd8:	0cfaa623          	sw	a5,204(s5)
    5bdc:	0ff0000f          	fence
    5be0:	00100713          	li	a4,1
    5be4:	02eaa823          	sw	a4,48(s5)
    5be8:	0ff0000f          	fence
    5bec:	034aa783          	lw	a5,52(s5)
    5bf0:	01648b33          	add	s6,s1,s6
    5bf4:	03042583          	lw	a1,48(s0)
    5bf8:	00f12423          	sw	a5,8(sp)
    5bfc:	00fb2023          	sw	a5,0(s6)
    5c00:	00eb2223          	sw	a4,4(s6)
    5c04:	f8b0c637          	lui	a2,0xf8b0c
    5c08:	ff862683          	lw	a3,-8(a2) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1e98>
    5c0c:	02c42783          	lw	a5,44(s0)
    5c10:	00859513          	slli	a0,a1,0x8
    5c14:	00a484b3          	add	s1,s1,a0
    5c18:	417686b3          	sub	a3,a3,s7
    5c1c:	0cd4a423          	sw	a3,200(s1)
    5c20:	00178793          	addi	a5,a5,1
    5c24:	02f42623          	sw	a5,44(s0)
    5c28:	0af4a023          	sw	a5,160(s1)
    5c2c:	00b42823          	sw	a1,16(s0)
    5c30:	00e42a23          	sw	a4,20(s0)
    5c34:	02042a23          	sw	zero,52(s0)
    5c38:	02042223          	sw	zero,36(s0)
    5c3c:	ff862783          	lw	a5,-8(a2)
    5c40:	00f42e23          	sw	a5,28(s0)
    5c44:	879ff06f          	j	54bc <service_frame+0xd0>
    5c48:	415b87b3          	sub	a5,s7,s5
    5c4c:	014787b3          	add	a5,a5,s4
    5c50:	00e78733          	add	a4,a5,a4
    5c54:	00f737b3          	sltu	a5,a4,a5
    5c58:	00c787b3          	add	a5,a5,a2
    5c5c:	01d79793          	slli	a5,a5,0x1d
    5c60:	00375713          	srli	a4,a4,0x3
    5c64:	00e7e733          	or	a4,a5,a4
    5c68:	32e4ae23          	sw	a4,828(s1)
    5c6c:	e15ff06f          	j	5a80 <engine.c.abacf3a2+0x1e>
    5c70:	00f00513          	li	a0,15
    5c74:	f54ff0ef          	jal	ra,53c8 <stop>
    5c78:	00c00513          	li	a0,12
    5c7c:	f4cff0ef          	jal	ra,53c8 <stop>
    5c80:	00042703          	lw	a4,0(s0)
    5c84:	00891993          	slli	s3,s2,0x8
    5c88:	00391793          	slli	a5,s2,0x3
    5c8c:	fd0ff06f          	j	545c <service_frame+0x70>

00005c90 <engine_tiles_finish.constprop.0>:
    5c90:	fd010113          	addi	sp,sp,-48
    5c94:	01312e23          	sw	s3,28(sp)
    5c98:	02112623          	sw	ra,44(sp)
    5c9c:	02812423          	sw	s0,40(sp)
    5ca0:	02912223          	sw	s1,36(sp)
    5ca4:	03212023          	sw	s2,32(sp)
    5ca8:	01412c23          	sw	s4,24(sp)
    5cac:	01512a23          	sw	s5,20(sp)
    5cb0:	01612823          	sw	s6,16(sp)
    5cb4:	01712623          	sw	s7,12(sp)
    5cb8:	01812423          	sw	s8,8(sp)
    5cbc:	01912223          	sw	s9,4(sp)
    5cc0:	01a12023          	sw	s10,0(sp)
    5cc4:	0005a023          	sw	zero,0(a1)
    5cc8:	00062023          	sw	zero,0(a2)
    5ccc:	04052983          	lw	s3,64(a0)
    5cd0:	14099063          	bnez	s3,5e10 <engine_tiles_finish.constprop.0+0x180>
    5cd4:	02452b03          	lw	s6,36(a0)
    5cd8:	00058913          	mv	s2,a1
    5cdc:	00060493          	mv	s1,a2
    5ce0:	00050a13          	mv	s4,a0
    5ce4:	00068413          	mv	s0,a3
    5ce8:	040b0c63          	beqz	s6,5d40 <engine_tiles_finish.constprop.0+0xb0>
    5cec:	00000b13          	li	s6,0
    5cf0:	00000a93          	li	s5,0
    5cf4:	01f00b93          	li	s7,31
    5cf8:	00ca2783          	lw	a5,12(s4)
    5cfc:	002a9693          	slli	a3,s5,0x2
    5d00:	004a2703          	lw	a4,4(s4)
    5d04:	00d787b3          	add	a5,a5,a3
    5d08:	0007a683          	lw	a3,0(a5)
    5d0c:	003a9613          	slli	a2,s5,0x3
    5d10:	00c70733          	add	a4,a4,a2
    5d14:	01672023          	sw	s6,0(a4)
    5d18:	00d72223          	sw	a3,4(a4)
    5d1c:	0167a023          	sw	s6,0(a5)
    5d20:	01faf793          	andi	a5,s5,31
    5d24:	00db0b33          	add	s6,s6,a3
    5d28:	001a8a93          	addi	s5,s5,1
    5d2c:	01779663          	bne	a5,s7,5d38 <engine_tiles_finish.constprop.0+0xa8>
    5d30:	00040513          	mv	a0,s0
    5d34:	eb8ff0ef          	jal	ra,53ec <service_frame>
    5d38:	024a2783          	lw	a5,36(s4)
    5d3c:	fafaeee3          	bltu	s5,a5,5cf8 <engine_tiles_finish.constprop.0+0x68>
    5d40:	030a2783          	lw	a5,48(s4)
    5d44:	0c078063          	beqz	a5,5e04 <engine_tiles_finish.constprop.0+0x174>
    5d48:	00010cb7          	lui	s9,0x10
    5d4c:	00000b93          	li	s7,0
    5d50:	00000a93          	li	s5,0
    5d54:	fff00d13          	li	s10,-1
    5d58:	fffc8c93          	addi	s9,s9,-1 # ffff <game_runtime.c.5770da7d+0x63f6>
    5d5c:	01f00c13          	li	s8,31
    5d60:	0240006f          	j	5d84 <engine_tiles_finish.constprop.0+0xf4>
    5d64:	01faf793          	andi	a5,s5,31
    5d68:	01879663          	bne	a5,s8,5d74 <engine_tiles_finish.constprop.0+0xe4>
    5d6c:	00040513          	mv	a0,s0
    5d70:	e7cff0ef          	jal	ra,53ec <service_frame>
    5d74:	030a2783          	lw	a5,48(s4)
    5d78:	001a8a93          	addi	s5,s5,1
    5d7c:	008b8b93          	addi	s7,s7,8 # ff0008 <__freertos_irq_stack_top+0xfd5ea8>
    5d80:	08faf263          	bgeu	s5,a5,5e04 <engine_tiles_finish.constprop.0+0x174>
    5d84:	010a2783          	lw	a5,16(s4)
    5d88:	017787b3          	add	a5,a5,s7
    5d8c:	0007a503          	lw	a0,0(a5)
    5d90:	fda50ae3          	beq	a0,s10,5d64 <engine_tiles_finish.constprop.0+0xd4>
    5d94:	0047ae03          	lw	t3,4(a5)
    5d98:	01957333          	and	t1,a0,s9
    5d9c:	01055513          	srli	a0,a0,0x10
    5da0:	019e75b3          	and	a1,t3,s9
    5da4:	010e5e13          	srli	t3,t3,0x10
    5da8:	fabe6ee3          	bltu	t3,a1,5d64 <engine_tiles_finish.constprop.0+0xd4>
    5dac:	04656463          	bltu	a0,t1,5df4 <engine_tiles_finish.constprop.0+0x164>
    5db0:	008a2883          	lw	a7,8(s4)
    5db4:	00ca2803          	lw	a6,12(s4)
    5db8:	00030693          	mv	a3,t1
    5dbc:	020a2783          	lw	a5,32(s4)
    5dc0:	00068613          	mv	a2,a3
    5dc4:	02f587b3          	mul	a5,a1,a5
    5dc8:	00d787b3          	add	a5,a5,a3
    5dcc:	00279793          	slli	a5,a5,0x2
    5dd0:	00f807b3          	add	a5,a6,a5
    5dd4:	0007a703          	lw	a4,0(a5)
    5dd8:	00168693          	addi	a3,a3,1
    5ddc:	00170e93          	addi	t4,a4,1
    5de0:	00271713          	slli	a4,a4,0x2
    5de4:	01d7a023          	sw	t4,0(a5)
    5de8:	00e88733          	add	a4,a7,a4
    5dec:	01572023          	sw	s5,0(a4)
    5df0:	fca616e3          	bne	a2,a0,5dbc <engine_tiles_finish.constprop.0+0x12c>
    5df4:	00158793          	addi	a5,a1,1
    5df8:	f7c586e3          	beq	a1,t3,5d64 <engine_tiles_finish.constprop.0+0xd4>
    5dfc:	00078593          	mv	a1,a5
    5e00:	fadff06f          	j	5dac <engine_tiles_finish.constprop.0+0x11c>
    5e04:	01692023          	sw	s6,0(s2)
    5e08:	03ca2783          	lw	a5,60(s4)
    5e0c:	00f4a023          	sw	a5,0(s1)
    5e10:	02c12083          	lw	ra,44(sp)
    5e14:	02812403          	lw	s0,40(sp)
    5e18:	02412483          	lw	s1,36(sp)
    5e1c:	02012903          	lw	s2,32(sp)
    5e20:	01812a03          	lw	s4,24(sp)
    5e24:	01412a83          	lw	s5,20(sp)
    5e28:	01012b03          	lw	s6,16(sp)
    5e2c:	00c12b83          	lw	s7,12(sp)
    5e30:	00812c03          	lw	s8,8(sp)
    5e34:	00412c83          	lw	s9,4(sp)
    5e38:	00012d03          	lw	s10,0(sp)
    5e3c:	00098513          	mv	a0,s3
    5e40:	01c12983          	lw	s3,28(sp)
    5e44:	03010113          	addi	sp,sp,48
    5e48:	00008067          	ret

00005e4c <__udivdi3>:
    5e4c:	00060813          	mv	a6,a2
    5e50:	00050893          	mv	a7,a0
    5e54:	00058713          	mv	a4,a1
    5e58:	0e069263          	bnez	a3,5f3c <__udivdi3+0xf0>
    5e5c:	14c5f263          	bgeu	a1,a2,5fa0 <__udivdi3+0x154>
    5e60:	000107b7          	lui	a5,0x10
    5e64:	20f66263          	bltu	a2,a5,6068 <__udivdi3+0x21c>
    5e68:	010007b7          	lui	a5,0x1000
    5e6c:	00f637b3          	sltu	a5,a2,a5
    5e70:	40f007b3          	neg	a5,a5
    5e74:	ff87f793          	andi	a5,a5,-8
    5e78:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe5eb8>
    5e7c:	00f65333          	srl	t1,a2,a5
    5e80:	00001697          	auipc	a3,0x1
    5e84:	d9468693          	addi	a3,a3,-620 # 6c14 <__clz_tab>
    5e88:	006686b3          	add	a3,a3,t1
    5e8c:	0006c683          	lbu	a3,0(a3)
    5e90:	02000313          	li	t1,32
    5e94:	00f687b3          	add	a5,a3,a5
    5e98:	40f306b3          	sub	a3,t1,a5
    5e9c:	00f30c63          	beq	t1,a5,5eb4 <__udivdi3+0x68>
    5ea0:	00d59733          	sll	a4,a1,a3
    5ea4:	00f557b3          	srl	a5,a0,a5
    5ea8:	00d61833          	sll	a6,a2,a3
    5eac:	00e7e733          	or	a4,a5,a4
    5eb0:	00d518b3          	sll	a7,a0,a3
    5eb4:	01085613          	srli	a2,a6,0x10
    5eb8:	02c75533          	divu	a0,a4,a2
    5ebc:	01081693          	slli	a3,a6,0x10
    5ec0:	0106d693          	srli	a3,a3,0x10
    5ec4:	0108d793          	srli	a5,a7,0x10
    5ec8:	02c77733          	remu	a4,a4,a2
    5ecc:	02a685b3          	mul	a1,a3,a0
    5ed0:	01071713          	slli	a4,a4,0x10
    5ed4:	00e7e7b3          	or	a5,a5,a4
    5ed8:	00b7fc63          	bgeu	a5,a1,5ef0 <__udivdi3+0xa4>
    5edc:	00f807b3          	add	a5,a6,a5
    5ee0:	fff50713          	addi	a4,a0,-1
    5ee4:	0107e463          	bltu	a5,a6,5eec <__udivdi3+0xa0>
    5ee8:	40b7e263          	bltu	a5,a1,62ec <scene.c.9a8aed09+0xbb>
    5eec:	00070513          	mv	a0,a4
    5ef0:	40b787b3          	sub	a5,a5,a1
    5ef4:	02c7d733          	divu	a4,a5,a2
    5ef8:	01089893          	slli	a7,a7,0x10
    5efc:	0108d893          	srli	a7,a7,0x10
    5f00:	02c7f7b3          	remu	a5,a5,a2
    5f04:	02e686b3          	mul	a3,a3,a4
    5f08:	01079793          	slli	a5,a5,0x10
    5f0c:	00f8e8b3          	or	a7,a7,a5
    5f10:	00d8fe63          	bgeu	a7,a3,5f2c <__udivdi3+0xe0>
    5f14:	011808b3          	add	a7,a6,a7
    5f18:	fff70793          	addi	a5,a4,-1
    5f1c:	0108e663          	bltu	a7,a6,5f28 <__udivdi3+0xdc>
    5f20:	ffe70713          	addi	a4,a4,-2
    5f24:	00d8e463          	bltu	a7,a3,5f2c <__udivdi3+0xe0>
    5f28:	00078713          	mv	a4,a5
    5f2c:	01051513          	slli	a0,a0,0x10
    5f30:	00e56533          	or	a0,a0,a4
    5f34:	00000593          	li	a1,0
    5f38:	00008067          	ret
    5f3c:	00d5f863          	bgeu	a1,a3,5f4c <__udivdi3+0x100>
    5f40:	00000593          	li	a1,0
    5f44:	00000513          	li	a0,0
    5f48:	00008067          	ret
    5f4c:	000107b7          	lui	a5,0x10
    5f50:	1ef6ea63          	bltu	a3,a5,6144 <__udivdi3+0x2f8>
    5f54:	010007b7          	lui	a5,0x1000
    5f58:	00f6b7b3          	sltu	a5,a3,a5
    5f5c:	40f007b3          	neg	a5,a5
    5f60:	ff87f793          	andi	a5,a5,-8
    5f64:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe5eb8>
    5f68:	00f6d833          	srl	a6,a3,a5
    5f6c:	00001717          	auipc	a4,0x1
    5f70:	ca870713          	addi	a4,a4,-856 # 6c14 <__clz_tab>
    5f74:	01070733          	add	a4,a4,a6
    5f78:	00074703          	lbu	a4,0(a4)
    5f7c:	02000893          	li	a7,32
    5f80:	00f70733          	add	a4,a4,a5
    5f84:	40e88833          	sub	a6,a7,a4
    5f88:	1ee89663          	bne	a7,a4,6174 <__udivdi3+0x328>
    5f8c:	32b6e463          	bltu	a3,a1,62b4 <scene.c.9a8aed09+0x83>
    5f90:	00c53533          	sltu	a0,a0,a2
    5f94:	00154513          	xori	a0,a0,1
    5f98:	00000593          	li	a1,0
    5f9c:	00008067          	ret
    5fa0:	0c060c63          	beqz	a2,6078 <__udivdi3+0x22c>
    5fa4:	000107b7          	lui	a5,0x10
    5fa8:	2ef67c63          	bgeu	a2,a5,62a0 <scene.c.9a8aed09+0x6f>
    5fac:	10063713          	sltiu	a4,a2,256
    5fb0:	00174713          	xori	a4,a4,1
    5fb4:	00371713          	slli	a4,a4,0x3
    5fb8:	00e656b3          	srl	a3,a2,a4
    5fbc:	00001797          	auipc	a5,0x1
    5fc0:	c5878793          	addi	a5,a5,-936 # 6c14 <__clz_tab>
    5fc4:	00d787b3          	add	a5,a5,a3
    5fc8:	0007c783          	lbu	a5,0(a5)
    5fcc:	02000693          	li	a3,32
    5fd0:	00e787b3          	add	a5,a5,a4
    5fd4:	40f68eb3          	sub	t4,a3,a5
    5fd8:	0cf69463          	bne	a3,a5,60a0 <__udivdi3+0x254>
    5fdc:	40c587b3          	sub	a5,a1,a2
    5fe0:	01065693          	srli	a3,a2,0x10
    5fe4:	01061613          	slli	a2,a2,0x10
    5fe8:	01065613          	srli	a2,a2,0x10
    5fec:	00100593          	li	a1,1
    5ff0:	02d7d533          	divu	a0,a5,a3
    5ff4:	0108d713          	srli	a4,a7,0x10
    5ff8:	02d7f7b3          	remu	a5,a5,a3
    5ffc:	02c50333          	mul	t1,a0,a2
    6000:	01079793          	slli	a5,a5,0x10
    6004:	00f767b3          	or	a5,a4,a5
    6008:	0067fc63          	bgeu	a5,t1,6020 <__udivdi3+0x1d4>
    600c:	00f807b3          	add	a5,a6,a5
    6010:	fff50713          	addi	a4,a0,-1
    6014:	0107e463          	bltu	a5,a6,601c <__udivdi3+0x1d0>
    6018:	2c67e463          	bltu	a5,t1,62e0 <scene.c.9a8aed09+0xaf>
    601c:	00070513          	mv	a0,a4
    6020:	406787b3          	sub	a5,a5,t1
    6024:	02d7d733          	divu	a4,a5,a3
    6028:	01089893          	slli	a7,a7,0x10
    602c:	0108d893          	srli	a7,a7,0x10
    6030:	02d7f7b3          	remu	a5,a5,a3
    6034:	02c70633          	mul	a2,a4,a2
    6038:	01079793          	slli	a5,a5,0x10
    603c:	00f8e8b3          	or	a7,a7,a5
    6040:	00c8fe63          	bgeu	a7,a2,605c <__udivdi3+0x210>
    6044:	011808b3          	add	a7,a6,a7
    6048:	fff70793          	addi	a5,a4,-1
    604c:	0108e663          	bltu	a7,a6,6058 <__udivdi3+0x20c>
    6050:	ffe70713          	addi	a4,a4,-2
    6054:	00c8e463          	bltu	a7,a2,605c <__udivdi3+0x210>
    6058:	00078713          	mv	a4,a5
    605c:	01051513          	slli	a0,a0,0x10
    6060:	00e56533          	or	a0,a0,a4
    6064:	00008067          	ret
    6068:	10063793          	sltiu	a5,a2,256
    606c:	0017c793          	xori	a5,a5,1
    6070:	00379793          	slli	a5,a5,0x3
    6074:	e09ff06f          	j	5e7c <__udivdi3+0x30>
    6078:	00000693          	li	a3,0
    607c:	00001797          	auipc	a5,0x1
    6080:	b9878793          	addi	a5,a5,-1128 # 6c14 <__clz_tab>
    6084:	00d787b3          	add	a5,a5,a3
    6088:	0007c783          	lbu	a5,0(a5)
    608c:	00000713          	li	a4,0
    6090:	02000693          	li	a3,32
    6094:	00e787b3          	add	a5,a5,a4
    6098:	40f68eb3          	sub	t4,a3,a5
    609c:	f4f680e3          	beq	a3,a5,5fdc <__udivdi3+0x190>
    60a0:	01d61833          	sll	a6,a2,t4
    60a4:	00f5d333          	srl	t1,a1,a5
    60a8:	01085693          	srli	a3,a6,0x10
    60ac:	02d35e33          	divu	t3,t1,a3
    60b0:	01081613          	slli	a2,a6,0x10
    60b4:	01d595b3          	sll	a1,a1,t4
    60b8:	01065613          	srli	a2,a2,0x10
    60bc:	00f557b3          	srl	a5,a0,a5
    60c0:	00b7e7b3          	or	a5,a5,a1
    60c4:	0107d713          	srli	a4,a5,0x10
    60c8:	01d518b3          	sll	a7,a0,t4
    60cc:	02d37333          	remu	t1,t1,a3
    60d0:	03c605b3          	mul	a1,a2,t3
    60d4:	01031313          	slli	t1,t1,0x10
    60d8:	00676733          	or	a4,a4,t1
    60dc:	00b77e63          	bgeu	a4,a1,60f8 <__udivdi3+0x2ac>
    60e0:	00e80733          	add	a4,a6,a4
    60e4:	fffe0513          	addi	a0,t3,-1
    60e8:	1f076463          	bltu	a4,a6,62d0 <scene.c.9a8aed09+0x9f>
    60ec:	1eb77263          	bgeu	a4,a1,62d0 <scene.c.9a8aed09+0x9f>
    60f0:	ffee0e13          	addi	t3,t3,-2
    60f4:	01070733          	add	a4,a4,a6
    60f8:	40b70733          	sub	a4,a4,a1
    60fc:	02d75533          	divu	a0,a4,a3
    6100:	01079793          	slli	a5,a5,0x10
    6104:	0107d793          	srli	a5,a5,0x10
    6108:	02d77733          	remu	a4,a4,a3
    610c:	02a60333          	mul	t1,a2,a0
    6110:	01071713          	slli	a4,a4,0x10
    6114:	00e7e7b3          	or	a5,a5,a4
    6118:	0067fe63          	bgeu	a5,t1,6134 <__udivdi3+0x2e8>
    611c:	00f807b3          	add	a5,a6,a5
    6120:	fff50713          	addi	a4,a0,-1
    6124:	1907ee63          	bltu	a5,a6,62c0 <scene.c.9a8aed09+0x8f>
    6128:	1867fc63          	bgeu	a5,t1,62c0 <scene.c.9a8aed09+0x8f>
    612c:	ffe50513          	addi	a0,a0,-2
    6130:	010787b3          	add	a5,a5,a6
    6134:	010e1593          	slli	a1,t3,0x10
    6138:	406787b3          	sub	a5,a5,t1
    613c:	00a5e5b3          	or	a1,a1,a0
    6140:	eb1ff06f          	j	5ff0 <__udivdi3+0x1a4>
    6144:	1006b793          	sltiu	a5,a3,256
    6148:	0017c793          	xori	a5,a5,1
    614c:	00379793          	slli	a5,a5,0x3
    6150:	00f6d833          	srl	a6,a3,a5
    6154:	00001717          	auipc	a4,0x1
    6158:	ac070713          	addi	a4,a4,-1344 # 6c14 <__clz_tab>
    615c:	01070733          	add	a4,a4,a6
    6160:	00074703          	lbu	a4,0(a4)
    6164:	02000893          	li	a7,32
    6168:	00f70733          	add	a4,a4,a5
    616c:	40e88833          	sub	a6,a7,a4
    6170:	e0e88ee3          	beq	a7,a4,5f8c <__udivdi3+0x140>
    6174:	00e65e33          	srl	t3,a2,a4
    6178:	010696b3          	sll	a3,a3,a6
    617c:	00de6e33          	or	t3,t3,a3
    6180:	00e5d8b3          	srl	a7,a1,a4
    6184:	010e5e93          	srli	t4,t3,0x10
    6188:	03d8d7b3          	divu	a5,a7,t4
    618c:	010e1313          	slli	t1,t3,0x10
    6190:	010595b3          	sll	a1,a1,a6
    6194:	01035313          	srli	t1,t1,0x10
    6198:	00e55733          	srl	a4,a0,a4
    619c:	00b76733          	or	a4,a4,a1
    61a0:	01075693          	srli	a3,a4,0x10
    61a4:	01061633          	sll	a2,a2,a6
    61a8:	03d8f8b3          	remu	a7,a7,t4
    61ac:	02f305b3          	mul	a1,t1,a5
    61b0:	01089893          	slli	a7,a7,0x10
    61b4:	0116e6b3          	or	a3,a3,a7
    61b8:	00b6fe63          	bgeu	a3,a1,61d4 <__udivdi3+0x388>
    61bc:	00de06b3          	add	a3,t3,a3
    61c0:	fff78893          	addi	a7,a5,-1
    61c4:	11c6ea63          	bltu	a3,t3,62d8 <scene.c.9a8aed09+0xa7>
    61c8:	10b6f863          	bgeu	a3,a1,62d8 <scene.c.9a8aed09+0xa7>
    61cc:	ffe78793          	addi	a5,a5,-2
    61d0:	01c686b3          	add	a3,a3,t3
    61d4:	40b686b3          	sub	a3,a3,a1
    61d8:	03d6d5b3          	divu	a1,a3,t4
    61dc:	01071713          	slli	a4,a4,0x10
    61e0:	01075713          	srli	a4,a4,0x10
    61e4:	03d6f6b3          	remu	a3,a3,t4
    61e8:	02b308b3          	mul	a7,t1,a1
    61ec:	01069693          	slli	a3,a3,0x10
    61f0:	00d76733          	or	a4,a4,a3
    61f4:	01177e63          	bgeu	a4,a7,6210 <__udivdi3+0x3c4>
    61f8:	00ee0733          	add	a4,t3,a4
    61fc:	fff58693          	addi	a3,a1,-1
    6200:	0dc76463          	bltu	a4,t3,62c8 <scene.c.9a8aed09+0x97>
    6204:	0d177263          	bgeu	a4,a7,62c8 <scene.c.9a8aed09+0x97>
    6208:	ffe58593          	addi	a1,a1,-2
    620c:	01c70733          	add	a4,a4,t3
    6210:	01079793          	slli	a5,a5,0x10
    6214:	00010eb7          	lui	t4,0x10
    6218:	00b7e7b3          	or	a5,a5,a1
    621c:	fffe8693          	addi	a3,t4,-1 # ffff <game_runtime.c.5770da7d+0x63f6>
    6220:	00d7f5b3          	and	a1,a5,a3
    6224:	0107d313          	srli	t1,a5,0x10
    6228:	00d676b3          	and	a3,a2,a3
    622c:	01065613          	srli	a2,a2,0x10
    6230:	02d58e33          	mul	t3,a1,a3
    6234:	41170733          	sub	a4,a4,a7
    6238:	02d306b3          	mul	a3,t1,a3
    623c:	010e5893          	srli	a7,t3,0x10
    6240:	02c585b3          	mul	a1,a1,a2
    6244:	00d585b3          	add	a1,a1,a3
    6248:	00b885b3          	add	a1,a7,a1
    624c:	02c30333          	mul	t1,t1,a2
    6250:	00d5f463          	bgeu	a1,a3,6258 <scene.c.9a8aed09+0x27>
    6254:	01d30333          	add	t1,t1,t4
    6258:	0105d693          	srli	a3,a1,0x10
    625c:	006686b3          	add	a3,a3,t1
    6260:	02d76a63          	bltu	a4,a3,6294 <scene.c.9a8aed09+0x63>
    6264:	00d70863          	beq	a4,a3,6274 <scene.c.9a8aed09+0x43>
    6268:	00078513          	mv	a0,a5
    626c:	00000593          	li	a1,0
    6270:	00008067          	ret
    6274:	000106b7          	lui	a3,0x10
    6278:	fff68693          	addi	a3,a3,-1 # ffff <game_runtime.c.5770da7d+0x63f6>
    627c:	00d5f733          	and	a4,a1,a3
    6280:	01071713          	slli	a4,a4,0x10
    6284:	00de7e33          	and	t3,t3,a3
    6288:	01051533          	sll	a0,a0,a6
    628c:	01c70733          	add	a4,a4,t3
    6290:	fce57ce3          	bgeu	a0,a4,6268 <scene.c.9a8aed09+0x37>
    6294:	fff78513          	addi	a0,a5,-1
    6298:	00000593          	li	a1,0
    629c:	00008067          	ret
    62a0:	010007b7          	lui	a5,0x1000
    62a4:	04f67a63          	bgeu	a2,a5,62f8 <scene.c.9a8aed09+0xc7>
    62a8:	01065693          	srli	a3,a2,0x10
    62ac:	01000713          	li	a4,16
    62b0:	d0dff06f          	j	5fbc <__udivdi3+0x170>
    62b4:	00000593          	li	a1,0
    62b8:	00100513          	li	a0,1
    62bc:	00008067          	ret
    62c0:	00070513          	mv	a0,a4
    62c4:	e71ff06f          	j	6134 <__udivdi3+0x2e8>
    62c8:	00068593          	mv	a1,a3
    62cc:	f45ff06f          	j	6210 <__udivdi3+0x3c4>
    62d0:	00050e13          	mv	t3,a0
    62d4:	e25ff06f          	j	60f8 <__udivdi3+0x2ac>
    62d8:	00088793          	mv	a5,a7
    62dc:	ef9ff06f          	j	61d4 <__udivdi3+0x388>
    62e0:	ffe50513          	addi	a0,a0,-2
    62e4:	010787b3          	add	a5,a5,a6
    62e8:	d39ff06f          	j	6020 <__udivdi3+0x1d4>
    62ec:	ffe50513          	addi	a0,a0,-2
    62f0:	010787b3          	add	a5,a5,a6
    62f4:	bfdff06f          	j	5ef0 <__udivdi3+0xa4>
    62f8:	01865693          	srli	a3,a2,0x18
    62fc:	01800713          	li	a4,24
    6300:	cbdff06f          	j	5fbc <__udivdi3+0x170>

00006304 <__umoddi3>:
    6304:	00060813          	mv	a6,a2
    6308:	00050893          	mv	a7,a0
    630c:	00058313          	mv	t1,a1
    6310:	00058713          	mv	a4,a1
    6314:	0c069a63          	bnez	a3,63e8 <__umoddi3+0xe4>
    6318:	12c5fe63          	bgeu	a1,a2,6454 <__umoddi3+0x150>
    631c:	000107b7          	lui	a5,0x10
    6320:	1ef66063          	bltu	a2,a5,6500 <__umoddi3+0x1fc>
    6324:	010007b7          	lui	a5,0x1000
    6328:	00f637b3          	sltu	a5,a2,a5
    632c:	40f007b3          	neg	a5,a5
    6330:	ff87f793          	andi	a5,a5,-8
    6334:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe5eb8>
    6338:	00f65333          	srl	t1,a2,a5
    633c:	00001697          	auipc	a3,0x1
    6340:	8d868693          	addi	a3,a3,-1832 # 6c14 <__clz_tab>
    6344:	006686b3          	add	a3,a3,t1
    6348:	0006c683          	lbu	a3,0(a3)
    634c:	02000313          	li	t1,32
    6350:	00f687b3          	add	a5,a3,a5
    6354:	40f306b3          	sub	a3,t1,a5
    6358:	00f30c63          	beq	t1,a5,6370 <__umoddi3+0x6c>
    635c:	00d59733          	sll	a4,a1,a3
    6360:	00f557b3          	srl	a5,a0,a5
    6364:	00d61833          	sll	a6,a2,a3
    6368:	00e7e733          	or	a4,a5,a4
    636c:	00d518b3          	sll	a7,a0,a3
    6370:	01085593          	srli	a1,a6,0x10
    6374:	02b75633          	divu	a2,a4,a1
    6378:	01081313          	slli	t1,a6,0x10
    637c:	01035313          	srli	t1,t1,0x10
    6380:	0108d793          	srli	a5,a7,0x10
    6384:	02b77733          	remu	a4,a4,a1
    6388:	02660633          	mul	a2,a2,t1
    638c:	01071713          	slli	a4,a4,0x10
    6390:	00e7e7b3          	or	a5,a5,a4
    6394:	00c7f863          	bgeu	a5,a2,63a4 <__umoddi3+0xa0>
    6398:	00f807b3          	add	a5,a6,a5
    639c:	0107e463          	bltu	a5,a6,63a4 <__umoddi3+0xa0>
    63a0:	3cc7e463          	bltu	a5,a2,6768 <scene_bins.c.842c3950+0x16d>
    63a4:	40c787b3          	sub	a5,a5,a2
    63a8:	02b7d733          	divu	a4,a5,a1
    63ac:	01089513          	slli	a0,a7,0x10
    63b0:	01055513          	srli	a0,a0,0x10
    63b4:	02b7f7b3          	remu	a5,a5,a1
    63b8:	02670733          	mul	a4,a4,t1
    63bc:	01079793          	slli	a5,a5,0x10
    63c0:	00f56533          	or	a0,a0,a5
    63c4:	00e57a63          	bgeu	a0,a4,63d8 <__umoddi3+0xd4>
    63c8:	00a80533          	add	a0,a6,a0
    63cc:	01056663          	bltu	a0,a6,63d8 <__umoddi3+0xd4>
    63d0:	00e57463          	bgeu	a0,a4,63d8 <__umoddi3+0xd4>
    63d4:	01050533          	add	a0,a0,a6
    63d8:	40e50533          	sub	a0,a0,a4
    63dc:	00d55533          	srl	a0,a0,a3
    63e0:	00000593          	li	a1,0
    63e4:	00008067          	ret
    63e8:	00d5f463          	bgeu	a1,a3,63f0 <__umoddi3+0xec>
    63ec:	00008067          	ret
    63f0:	000107b7          	lui	a5,0x10
    63f4:	1cf6e863          	bltu	a3,a5,65c4 <__umoddi3+0x2c0>
    63f8:	010007b7          	lui	a5,0x1000
    63fc:	00f6b7b3          	sltu	a5,a3,a5
    6400:	40f007b3          	neg	a5,a5
    6404:	ff87f793          	andi	a5,a5,-8
    6408:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe5eb8>
    640c:	00f6d833          	srl	a6,a3,a5
    6410:	00001717          	auipc	a4,0x1
    6414:	80470713          	addi	a4,a4,-2044 # 6c14 <__clz_tab>
    6418:	01070733          	add	a4,a4,a6
    641c:	00074703          	lbu	a4,0(a4)
    6420:	02000e13          	li	t3,32
    6424:	00f70733          	add	a4,a4,a5
    6428:	40ee0833          	sub	a6,t3,a4
    642c:	1cee1463          	bne	t3,a4,65f4 <__umoddi3+0x2f0>
    6430:	00b6e463          	bltu	a3,a1,6438 <__umoddi3+0x134>
    6434:	00c56a63          	bltu	a0,a2,6448 <__umoddi3+0x144>
    6438:	40c508b3          	sub	a7,a0,a2
    643c:	40d586b3          	sub	a3,a1,a3
    6440:	01153333          	sltu	t1,a0,a7
    6444:	40668333          	sub	t1,a3,t1
    6448:	00088513          	mv	a0,a7
    644c:	00030593          	mv	a1,t1
    6450:	00008067          	ret
    6454:	0a060e63          	beqz	a2,6510 <__umoddi3+0x20c>
    6458:	000107b7          	lui	a5,0x10
    645c:	2ef67463          	bgeu	a2,a5,6744 <scene_bins.c.842c3950+0x149>
    6460:	10063713          	sltiu	a4,a2,256
    6464:	00174713          	xori	a4,a4,1
    6468:	00371713          	slli	a4,a4,0x3
    646c:	00e656b3          	srl	a3,a2,a4
    6470:	00000797          	auipc	a5,0x0
    6474:	7a478793          	addi	a5,a5,1956 # 6c14 <__clz_tab>
    6478:	00d787b3          	add	a5,a5,a3
    647c:	0007c783          	lbu	a5,0(a5)
    6480:	02000313          	li	t1,32
    6484:	00e787b3          	add	a5,a5,a4
    6488:	40f306b3          	sub	a3,t1,a5
    648c:	0af31663          	bne	t1,a5,6538 <__umoddi3+0x234>
    6490:	40c58733          	sub	a4,a1,a2
    6494:	01065313          	srli	t1,a2,0x10
    6498:	01061613          	slli	a2,a2,0x10
    649c:	01065613          	srli	a2,a2,0x10
    64a0:	026755b3          	divu	a1,a4,t1
    64a4:	0108d793          	srli	a5,a7,0x10
    64a8:	02677733          	remu	a4,a4,t1
    64ac:	02c585b3          	mul	a1,a1,a2
    64b0:	01071713          	slli	a4,a4,0x10
    64b4:	00e7e7b3          	or	a5,a5,a4
    64b8:	00b7fa63          	bgeu	a5,a1,64cc <__umoddi3+0x1c8>
    64bc:	00f807b3          	add	a5,a6,a5
    64c0:	0107e663          	bltu	a5,a6,64cc <__umoddi3+0x1c8>
    64c4:	00b7f463          	bgeu	a5,a1,64cc <__umoddi3+0x1c8>
    64c8:	010787b3          	add	a5,a5,a6
    64cc:	40b787b3          	sub	a5,a5,a1
    64d0:	0267d733          	divu	a4,a5,t1
    64d4:	01089893          	slli	a7,a7,0x10
    64d8:	0108d893          	srli	a7,a7,0x10
    64dc:	0267f7b3          	remu	a5,a5,t1
    64e0:	02c70733          	mul	a4,a4,a2
    64e4:	01079513          	slli	a0,a5,0x10
    64e8:	00a8e533          	or	a0,a7,a0
    64ec:	ece56ee3          	bltu	a0,a4,63c8 <__umoddi3+0xc4>
    64f0:	40e50533          	sub	a0,a0,a4
    64f4:	00d55533          	srl	a0,a0,a3
    64f8:	00000593          	li	a1,0
    64fc:	00008067          	ret
    6500:	10063793          	sltiu	a5,a2,256
    6504:	0017c793          	xori	a5,a5,1
    6508:	00379793          	slli	a5,a5,0x3
    650c:	e2dff06f          	j	6338 <__umoddi3+0x34>
    6510:	00000693          	li	a3,0
    6514:	00000797          	auipc	a5,0x0
    6518:	70078793          	addi	a5,a5,1792 # 6c14 <__clz_tab>
    651c:	00d787b3          	add	a5,a5,a3
    6520:	0007c783          	lbu	a5,0(a5)
    6524:	00000713          	li	a4,0
    6528:	02000313          	li	t1,32
    652c:	00e787b3          	add	a5,a5,a4
    6530:	40f306b3          	sub	a3,t1,a5
    6534:	f4f30ee3          	beq	t1,a5,6490 <__umoddi3+0x18c>
    6538:	00d61833          	sll	a6,a2,a3
    653c:	00f5de33          	srl	t3,a1,a5
    6540:	01085313          	srli	t1,a6,0x10
    6544:	026e5eb3          	divu	t4,t3,t1
    6548:	01081613          	slli	a2,a6,0x10
    654c:	00d595b3          	sll	a1,a1,a3
    6550:	00f55733          	srl	a4,a0,a5
    6554:	01065613          	srli	a2,a2,0x10
    6558:	00b76733          	or	a4,a4,a1
    655c:	01075793          	srli	a5,a4,0x10
    6560:	00d518b3          	sll	a7,a0,a3
    6564:	026e7e33          	remu	t3,t3,t1
    6568:	02ce85b3          	mul	a1,t4,a2
    656c:	010e1e13          	slli	t3,t3,0x10
    6570:	01c7e7b3          	or	a5,a5,t3
    6574:	00b7fa63          	bgeu	a5,a1,6588 <__umoddi3+0x284>
    6578:	00f807b3          	add	a5,a6,a5
    657c:	0107e663          	bltu	a5,a6,6588 <__umoddi3+0x284>
    6580:	00b7f463          	bgeu	a5,a1,6588 <__umoddi3+0x284>
    6584:	010787b3          	add	a5,a5,a6
    6588:	40b787b3          	sub	a5,a5,a1
    658c:	0267d5b3          	divu	a1,a5,t1
    6590:	01071713          	slli	a4,a4,0x10
    6594:	01075713          	srli	a4,a4,0x10
    6598:	0267f7b3          	remu	a5,a5,t1
    659c:	02c585b3          	mul	a1,a1,a2
    65a0:	01079793          	slli	a5,a5,0x10
    65a4:	00f76733          	or	a4,a4,a5
    65a8:	00b77a63          	bgeu	a4,a1,65bc <__umoddi3+0x2b8>
    65ac:	00e80733          	add	a4,a6,a4
    65b0:	01076663          	bltu	a4,a6,65bc <__umoddi3+0x2b8>
    65b4:	00b77463          	bgeu	a4,a1,65bc <__umoddi3+0x2b8>
    65b8:	01070733          	add	a4,a4,a6
    65bc:	40b70733          	sub	a4,a4,a1
    65c0:	ee1ff06f          	j	64a0 <__umoddi3+0x19c>
    65c4:	1006b793          	sltiu	a5,a3,256
    65c8:	0017c793          	xori	a5,a5,1
    65cc:	00379793          	slli	a5,a5,0x3
    65d0:	00f6d833          	srl	a6,a3,a5
    65d4:	00000717          	auipc	a4,0x0
    65d8:	64070713          	addi	a4,a4,1600 # 6c14 <__clz_tab>
    65dc:	01070733          	add	a4,a4,a6
    65e0:	00074703          	lbu	a4,0(a4)
    65e4:	02000e13          	li	t3,32
    65e8:	00f70733          	add	a4,a4,a5
    65ec:	40ee0833          	sub	a6,t3,a4
    65f0:	e4ee00e3          	beq	t3,a4,6430 <__umoddi3+0x12c>
    65f4:	010696b3          	sll	a3,a3,a6
    65f8:	00e658b3          	srl	a7,a2,a4
    65fc:	00d8e8b3          	or	a7,a7,a3
    6600:	00e5de33          	srl	t3,a1,a4
    6604:	0108df13          	srli	t5,a7,0x10
    6608:	03ee57b3          	divu	a5,t3,t5
    660c:	01089e93          	slli	t4,a7,0x10
    6610:	010ede93          	srli	t4,t4,0x10
    6614:	00e556b3          	srl	a3,a0,a4
    6618:	01051333          	sll	t1,a0,a6
    661c:	010595b3          	sll	a1,a1,a6
    6620:	00b6e5b3          	or	a1,a3,a1
    6624:	0105d693          	srli	a3,a1,0x10
    6628:	01061633          	sll	a2,a2,a6
    662c:	03ee7e33          	remu	t3,t3,t5
    6630:	02fe8533          	mul	a0,t4,a5
    6634:	010e1e13          	slli	t3,t3,0x10
    6638:	01c6e6b3          	or	a3,a3,t3
    663c:	00a6fe63          	bgeu	a3,a0,6658 <scene_bins.c.842c3950+0x5d>
    6640:	00d886b3          	add	a3,a7,a3
    6644:	fff78e13          	addi	t3,a5,-1
    6648:	1116ec63          	bltu	a3,a7,6760 <scene_bins.c.842c3950+0x165>
    664c:	10a6fa63          	bgeu	a3,a0,6760 <scene_bins.c.842c3950+0x165>
    6650:	ffe78793          	addi	a5,a5,-2
    6654:	011686b3          	add	a3,a3,a7
    6658:	40a686b3          	sub	a3,a3,a0
    665c:	03e6d533          	divu	a0,a3,t5
    6660:	01059593          	slli	a1,a1,0x10
    6664:	0105d593          	srli	a1,a1,0x10
    6668:	03e6f6b3          	remu	a3,a3,t5
    666c:	02ae8eb3          	mul	t4,t4,a0
    6670:	01069693          	slli	a3,a3,0x10
    6674:	00d5e5b3          	or	a1,a1,a3
    6678:	01d5fe63          	bgeu	a1,t4,6694 <scene_bins.c.842c3950+0x99>
    667c:	00b885b3          	add	a1,a7,a1
    6680:	fff50693          	addi	a3,a0,-1
    6684:	0d15ea63          	bltu	a1,a7,6758 <scene_bins.c.842c3950+0x15d>
    6688:	0dd5f863          	bgeu	a1,t4,6758 <scene_bins.c.842c3950+0x15d>
    668c:	ffe50513          	addi	a0,a0,-2
    6690:	011585b3          	add	a1,a1,a7
    6694:	01079693          	slli	a3,a5,0x10
    6698:	000102b7          	lui	t0,0x10
    669c:	00a6e6b3          	or	a3,a3,a0
    66a0:	fff28513          	addi	a0,t0,-1 # ffff <game_runtime.c.5770da7d+0x63f6>
    66a4:	00a6fe33          	and	t3,a3,a0
    66a8:	01065f93          	srli	t6,a2,0x10
    66ac:	0106d693          	srli	a3,a3,0x10
    66b0:	00a67533          	and	a0,a2,a0
    66b4:	02ae0f33          	mul	t5,t3,a0
    66b8:	41d585b3          	sub	a1,a1,t4
    66bc:	02a68533          	mul	a0,a3,a0
    66c0:	010f5793          	srli	a5,t5,0x10
    66c4:	03fe0e33          	mul	t3,t3,t6
    66c8:	00ae0e33          	add	t3,t3,a0
    66cc:	01c787b3          	add	a5,a5,t3
    66d0:	03f686b3          	mul	a3,a3,t6
    66d4:	00a7f463          	bgeu	a5,a0,66dc <scene_bins.c.842c3950+0xe1>
    66d8:	005686b3          	add	a3,a3,t0
    66dc:	00010eb7          	lui	t4,0x10
    66e0:	fffe8e93          	addi	t4,t4,-1 # ffff <game_runtime.c.5770da7d+0x63f6>
    66e4:	01d7f533          	and	a0,a5,t4
    66e8:	0107de13          	srli	t3,a5,0x10
    66ec:	01051513          	slli	a0,a0,0x10
    66f0:	01df7f33          	and	t5,t5,t4
    66f4:	00de07b3          	add	a5,t3,a3
    66f8:	01e50533          	add	a0,a0,t5
    66fc:	02f5e863          	bltu	a1,a5,672c <scene_bins.c.842c3950+0x131>
    6700:	02f58463          	beq	a1,a5,6728 <scene_bins.c.842c3950+0x12d>
    6704:	40a30533          	sub	a0,t1,a0
    6708:	00a33333          	sltu	t1,t1,a0
    670c:	40f585b3          	sub	a1,a1,a5
    6710:	406585b3          	sub	a1,a1,t1
    6714:	00e59733          	sll	a4,a1,a4
    6718:	01055533          	srl	a0,a0,a6
    671c:	00a76533          	or	a0,a4,a0
    6720:	0105d5b3          	srl	a1,a1,a6
    6724:	00008067          	ret
    6728:	fca37ee3          	bgeu	t1,a0,6704 <scene_bins.c.842c3950+0x109>
    672c:	40c50633          	sub	a2,a0,a2
    6730:	00c53533          	sltu	a0,a0,a2
    6734:	011508b3          	add	a7,a0,a7
    6738:	411787b3          	sub	a5,a5,a7
    673c:	00060513          	mv	a0,a2
    6740:	fc5ff06f          	j	6704 <scene_bins.c.842c3950+0x109>
    6744:	010007b7          	lui	a5,0x1000
    6748:	02f67463          	bgeu	a2,a5,6770 <scene_bins.c.842c3950+0x175>
    674c:	01065693          	srli	a3,a2,0x10
    6750:	01000713          	li	a4,16
    6754:	d1dff06f          	j	6470 <__umoddi3+0x16c>
    6758:	00068513          	mv	a0,a3
    675c:	f39ff06f          	j	6694 <scene_bins.c.842c3950+0x99>
    6760:	000e0793          	mv	a5,t3
    6764:	ef5ff06f          	j	6658 <scene_bins.c.842c3950+0x5d>
    6768:	010787b3          	add	a5,a5,a6
    676c:	c39ff06f          	j	63a4 <__umoddi3+0xa0>
    6770:	01865693          	srli	a3,a2,0x18
    6774:	01800713          	li	a4,24
    6778:	cf9ff06f          	j	6470 <__umoddi3+0x16c>
