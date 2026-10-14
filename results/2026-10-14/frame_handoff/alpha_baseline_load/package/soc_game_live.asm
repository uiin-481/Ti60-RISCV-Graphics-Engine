
C:\Users\jinch\OneDrive\Competition\FPGA\Engine\build\platform_software\soc_game_live\soc_game_live.elf:     file format elf32-littleriscv


Disassembly of section .init:

00001000 <_start>:
    1000:	00005197          	auipc	gp,0x5
    1004:	f9018193          	addi	gp,gp,-112 # 5f90 <__global_pointer$>

00001008 <init>:
    1008:	00018117          	auipc	sp,0x18
    100c:	be810113          	addi	sp,sp,-1048 # 18bf0 <__freertos_irq_stack_top>
    1010:	00004517          	auipc	a0,0x4
    1014:	1f450513          	addi	a0,a0,500 # 5204 <_data>
    1018:	00004597          	auipc	a1,0x4
    101c:	1ec58593          	addi	a1,a1,492 # 5204 <_data>
    1020:	82418613          	addi	a2,gp,-2012 # 57b4 <__bss_start>
    1024:	00c5fc63          	bgeu	a1,a2,103c <init+0x34>
    1028:	00052283          	lw	t0,0(a0)
    102c:	0055a023          	sw	t0,0(a1)
    1030:	00450513          	addi	a0,a0,4
    1034:	00458593          	addi	a1,a1,4
    1038:	fec5e8e3          	bltu	a1,a2,1028 <init+0x20>
    103c:	82418513          	addi	a0,gp,-2012 # 57b4 <__bss_start>
    1040:	00017597          	auipc	a1,0x17
    1044:	ba858593          	addi	a1,a1,-1112 # 17be8 <_end>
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
    10a4:	00e7a423          	sw	a4,8(a5) # f8010008 <__freertos_irq_stack_top+0xf7ff7418>
    10a8:	00700713          	li	a4,7
    10ac:	00e7a623          	sw	a4,12(a5)
    10b0:	f81027b7          	lui	a5,0xf8102
    10b4:	0007a683          	lw	a3,0(a5) # f8102000 <__freertos_irq_stack_top+0xf80e9410>
    10b8:	504c4737          	lui	a4,0x504c4
    10bc:	15470713          	addi	a4,a4,340 # 504c4154 <__freertos_irq_stack_top+0x504ab564>
    10c0:	30e69263          	bne	a3,a4,13c4 <main+0x360>
    10c4:	0047a683          	lw	a3,4(a5)
    10c8:	00010737          	lui	a4,0x10
    10cc:	00170713          	addi	a4,a4,1 # 10001 <game_runtime.c.84adc005+0x7adf>
    10d0:	2ee69a63          	bne	a3,a4,13c4 <main+0x360>
    10d4:	0487a683          	lw	a3,72(a5)
    10d8:	00005737          	lui	a4,0x5
    10dc:	2ee69463          	bne	a3,a4,13c4 <main+0x360>
    10e0:	0087a783          	lw	a5,8(a5)
    10e4:	04f12623          	sw	a5,76(sp)
    10e8:	2e078263          	beqz	a5,13cc <main+0x368>
    10ec:	00300793          	li	a5,3
    10f0:	00005537          	lui	a0,0x5
    10f4:	00f12023          	sw	a5,0(sp)
    10f8:	00100713          	li	a4,1
    10fc:	04000793          	li	a5,64
    1100:	20000693          	li	a3,512
    1104:	00012223          	sw	zero,4(sp)
    1108:	00300893          	li	a7,3
    110c:	00100813          	li	a6,1
    1110:	00000613          	li	a2,0
    1114:	00000593          	li	a1,0
    1118:	29050513          	addi	a0,a0,656 # 5290 <_data+0x8c>
    111c:	485020ef          	jal	ra,3da0 <bsp_printf>
    1120:	000067b7          	lui	a5,0x6
    1124:	00012737          	lui	a4,0x12
    1128:	b9c78693          	addi	a3,a5,-1124 # 5b9c <game>
    112c:	04870713          	addi	a4,a4,72 # 12048 <game_runtime.c.84adc005+0x9b26>
    1130:	00e68733          	add	a4,a3,a4
    1134:	b9c78793          	addi	a5,a5,-1124
    1138:	0007a023          	sw	zero,0(a5)
    113c:	00478793          	addi	a5,a5,4
    1140:	fef71ce3          	bne	a4,a5,1138 <main+0xd4>
    1144:	000067b7          	lui	a5,0x6
    1148:	00012637          	lui	a2,0x12
    114c:	b9c78793          	addi	a5,a5,-1124 # 5b9c <game>
    1150:	01353737          	lui	a4,0x1353
    1154:	00c785b3          	add	a1,a5,a2
    1158:	83970713          	addi	a4,a4,-1991 # 1352839 <__freertos_irq_stack_top+0x1339c49>
    115c:	00e5a023          	sw	a4,0(a1)
    1160:	00e5a223          	sw	a4,4(a1)
    1164:	00001737          	lui	a4,0x1
    1168:	80070713          	addi	a4,a4,-2048 # 800 <CUSTOM2+0x7a5>
    116c:	000177b7          	lui	a5,0x17
    1170:	02e59b23          	sh	a4,54(a1)
    1174:	02b12423          	sw	a1,40(sp)
    1178:	00c686b3          	add	a3,a3,a2
    117c:	b9c78793          	addi	a5,a5,-1124 # 16b9c <game_runtime.c.84adc005+0xe67a>
    1180:	7ff00713          	li	a4,2047
    1184:	00e79023          	sh	a4,0(a5)
    1188:	00278793          	addi	a5,a5,2
    118c:	fff70713          	addi	a4,a4,-1
    1190:	fef69ae3          	bne	a3,a5,1184 <main+0x120>
    1194:	02812703          	lw	a4,40(sp)
    1198:	0001e7b7          	lui	a5,0x1e
    119c:	00005537          	lui	a0,0x5
    11a0:	02f72623          	sw	a5,44(a4)
    11a4:	000247b7          	lui	a5,0x24
    11a8:	02f72823          	sw	a5,48(a4)
    11ac:	30300793          	li	a5,771
    11b0:	04f71023          	sh	a5,64(a4)
    11b4:	02800793          	li	a5,40
    11b8:	02f71e23          	sh	a5,60(a4)
    11bc:	3e800793          	li	a5,1000
    11c0:	04f71223          	sh	a5,68(a4)
    11c4:	00100613          	li	a2,1
    11c8:	00100793          	li	a5,1
    11cc:	3e800593          	li	a1,1000
    11d0:	2f850513          	addi	a0,a0,760 # 52f8 <_data+0xf4>
    11d4:	04f70323          	sb	a5,70(a4)
    11d8:	3c9020ef          	jal	ra,3da0 <bsp_printf>
    11dc:	82818713          	addi	a4,gp,-2008 # 57b8 <slots>
    11e0:	009007b7          	lui	a5,0x900
    11e4:	3cf72c23          	sw	a5,984(a4)
    11e8:	009107b7          	lui	a5,0x910
    11ec:	3cf72e23          	sw	a5,988(a4)
    11f0:	81018793          	addi	a5,gp,-2032 # 57a0 <colors.0>
    11f4:	04f12823          	sw	a5,80(sp)
    11f8:	000037b7          	lui	a5,0x3
    11fc:	d0078793          	addi	a5,a5,-768 # 2d00 <main+0x1c9c>
    1200:	04f12a23          	sw	a5,84(sp)
    1204:	000057b7          	lui	a5,0x5
    1208:	3ec78793          	addi	a5,a5,1004 # 53ec <scene.c.ce06e02f+0x8e>
    120c:	04f12223          	sw	a5,68(sp)
    1210:	000057b7          	lui	a5,0x5
    1214:	37870893          	addi	a7,a4,888
    1218:	44078793          	addi	a5,a5,1088 # 5440 <sine>
    121c:	04e12423          	sw	a4,72(sp)
    1220:	3e072023          	sw	zero,992(a4)
    1224:	00000813          	li	a6,0
    1228:	008105b7          	lui	a1,0x810
    122c:	01400c13          	li	s8,20
    1230:	00900d13          	li	s10,9
    1234:	02f12223          	sw	a5,36(sp)
    1238:	00088613          	mv	a2,a7
    123c:	05012783          	lw	a5,80(sp)
    1240:	ffe00693          	li	a3,-2
    1244:	02d12023          	sw	a3,32(sp)
    1248:	02f12623          	sw	a5,44(sp)
    124c:	00000d93          	li	s11,0
    1250:	00058793          	mv	a5,a1
    1254:	ff700893          	li	a7,-9
    1258:	fea00713          	li	a4,-22
    125c:	00000f13          	li	t5,0
    1260:	02f00c93          	li	s9,47
    1264:	00058493          	mv	s1,a1
    1268:	00060513          	mv	a0,a2
    126c:	00080e13          	mv	t3,a6
    1270:	220d8e63          	beqz	s11,14ac <main+0x448>
    1274:	01300693          	li	a3,19
    1278:	44dd8c63          	beq	s11,a3,16d0 <main+0x66c>
    127c:	6b8d8a63          	beq	s11,s8,1930 <main+0x8cc>
    1280:	00100693          	li	a3,1
    1284:	72dd8063          	beq	s11,a3,19a4 <main+0x940>
    1288:	00600693          	li	a3,6
    128c:	44dd9a63          	bne	s11,a3,16e0 <main+0x67c>
    1290:	ffd00813          	li	a6,-3
    1294:	01800b93          	li	s7,24
    1298:	00800313          	li	t1,8
    129c:	00131693          	slli	a3,t1,0x1
    12a0:	00f68693          	addi	a3,a3,15
    12a4:	ff06fa93          	andi	s5,a3,-16
    12a8:	037a85b3          	mul	a1,s5,s7
    12ac:	07f58593          	addi	a1,a1,127 # 81007f <__freertos_irq_stack_top+0x7f748f>
    12b0:	f805f593          	andi	a1,a1,-128
    12b4:	00bf06b3          	add	a3,t5,a1
    12b8:	0000c637          	lui	a2,0xc
    12bc:	46d66a63          	bltu	a2,a3,1730 <main+0x6cc>
    12c0:	00010637          	lui	a2,0x10
    12c4:	fff60613          	addi	a2,a2,-1 # ffff <game_runtime.c.84adc005+0x7add>
    12c8:	010b9e93          	slli	t4,s7,0x10
    12cc:	00c37633          	and	a2,t1,a2
    12d0:	01d66633          	or	a2,a2,t4
    12d4:	00c7a423          	sw	a2,8(a5)
    12d8:	81f00613          	li	a2,-2017
    12dc:	00800fb7          	lui	t6,0x800
    12e0:	00c79623          	sh	a2,12(a5)
    12e4:	f0100613          	li	a2,-255
    12e8:	01ff00b3          	add	ra,t5,t6
    12ec:	00c79723          	sh	a2,14(a5)
    12f0:	00100613          	li	a2,1
    12f4:	00c7a823          	sw	a2,16(a5)
    12f8:	0017a023          	sw	ra,0(a5)
    12fc:	0157a223          	sw	s5,4(a5)
    1300:	0007aa23          	sw	zero,20(a5)
    1304:	0007ac23          	sw	zero,24(a5)
    1308:	0007ae23          	sw	zero,28(a5)
    130c:	00b085b3          	add	a1,ra,a1
    1310:	00008613          	mv	a2,ra
    1314:	00060023          	sb	zero,0(a2)
    1318:	00160613          	addi	a2,a2,1
    131c:	fec59ce3          	bne	a1,a2,1314 <main+0x2b0>
    1320:	04412e83          	lw	t4,68(sp)
    1324:	002d9393          	slli	t2,s11,0x2
    1328:	00371593          	slli	a1,a4,0x3
    132c:	01d383b3          	add	t2,t2,t4
    1330:	02412e83          	lw	t4,36(sp)
    1334:	00181293          	slli	t0,a6,0x1
    1338:	00e585b3          	add	a1,a1,a4
    133c:	005e82b3          	add	t0,t4,t0
    1340:	ffc00f93          	li	t6,-4
    1344:	00000f13          	li	t5,0
    1348:	00000613          	li	a2,0
    134c:	00600b13          	li	s6,6
    1350:	00be8eb3          	add	t4,t4,a1
    1354:	00048a13          	mv	s4,s1
    1358:	00050993          	mv	s3,a0
    135c:	03112823          	sw	a7,48(sp)
    1360:	02f12a23          	sw	a5,52(sp)
    1364:	02e12c23          	sw	a4,56(sp)
    1368:	02d12e23          	sw	a3,60(sp)
    136c:	05c12023          	sw	t3,64(sp)
    1370:	00008913          	mv	s2,ra
    1374:	00265e13          	srli	t3,a2,0x2
    1378:	001e1793          	slli	a5,t3,0x1
    137c:	01c787b3          	add	a5,a5,t3
    1380:	00e00513          	li	a0,14
    1384:	40f50533          	sub	a0,a0,a5
    1388:	00165093          	srli	ra,a2,0x1
    138c:	01e90733          	add	a4,s2,t5
    1390:	ff000693          	li	a3,-16
    1394:	00000793          	li	a5,0
    1398:	01500893          	li	a7,21
    139c:	ff860593          	addi	a1,a2,-8
    13a0:	00050493          	mv	s1,a0
    13a4:	00112a23          	sw	ra,20(sp)
    13a8:	01c12c23          	sw	t3,24(sp)
    13ac:	1db8ea63          	bltu	a7,s11,1580 <main+0x51c>
    13b0:	271d8663          	beq	s11,a7,161c <main+0x5b8>
    13b4:	250d7263          	bgeu	s10,a6,15f8 <main+0x594>
    13b8:	01bc6e63          	bltu	s8,s11,13d4 <main+0x370>
    13bc:	0003a503          	lw	a0,0(t2)
    13c0:	00050067          	jr	a0
    13c4:	00200513          	li	a0,2
    13c8:	445020ef          	jal	ra,400c <stop>
    13cc:	00300513          	li	a0,3
    13d0:	43d020ef          	jal	ra,400c <stop>
    13d4:	02b58533          	mul	a0,a1,a1
    13d8:	00070e13          	mv	t3,a4
    13dc:	ff878713          	addi	a4,a5,-8
    13e0:	02012403          	lw	s0,32(sp)
    13e4:	02e700b3          	mul	ra,a4,a4
    13e8:	00a080b3          	add	ra,ra,a0
    13ec:	00112e23          	sw	ra,28(sp)
    13f0:	00300093          	li	ra,3
    13f4:	2280fa63          	bgeu	ra,s0,1628 <main+0x5c4>
    13f8:	00700093          	li	ra,7
    13fc:	261d8863          	beq	s11,ra,166c <main+0x608>
    1400:	01c12083          	lw	ra,28(sp)
    1404:	03000513          	li	a0,48
    1408:	000e0713          	mv	a4,t3
    140c:	24155463          	bge	a0,ra,1654 <main+0x5f0>
    1410:	0f800513          	li	a0,248
    1414:	01f00e13          	li	t3,31
    1418:	0180006f          	j	1430 <main+0x3cc>
    141c:	ff478513          	addi	a0,a5,-12
    1420:	00700e13          	li	t3,7
    1424:	feae76e3          	bgeu	t3,a0,1410 <main+0x3ac>
    1428:	0ff00513          	li	a0,255
    142c:	0c000e13          	li	t3,192
    1430:	01c70023          	sb	t3,0(a4)
    1434:	00a700a3          	sb	a0,1(a4)
    1438:	00178793          	addi	a5,a5,1
    143c:	00270713          	addi	a4,a4,2
    1440:	00168693          	addi	a3,a3,1
    1444:	f6f314e3          	bne	t1,a5,13ac <main+0x348>
    1448:	00160613          	addi	a2,a2,1
    144c:	015f0f33          	add	t5,t5,s5
    1450:	001f8f93          	addi	t6,t6,1 # 800001 <__freertos_irq_stack_top+0x7e7411>
    1454:	f2cb90e3          	bne	s7,a2,1374 <main+0x310>
    1458:	02c12583          	lw	a1,44(sp)
    145c:	03012883          	lw	a7,48(sp)
    1460:	03412783          	lw	a5,52(sp)
    1464:	00258593          	addi	a1,a1,2
    1468:	02b12623          	sw	a1,44(sp)
    146c:	02012583          	lw	a1,32(sp)
    1470:	03812703          	lw	a4,56(sp)
    1474:	001d8d93          	addi	s11,s11,1
    1478:	00158593          	addi	a1,a1,1
    147c:	01a00613          	li	a2,26
    1480:	02b12023          	sw	a1,32(sp)
    1484:	03c12683          	lw	a3,60(sp)
    1488:	04012e03          	lw	t3,64(sp)
    148c:	000a0493          	mv	s1,s4
    1490:	00098513          	mv	a0,s3
    1494:	00170713          	addi	a4,a4,1
    1498:	02078793          	addi	a5,a5,32
    149c:	00188893          	addi	a7,a7,1
    14a0:	28cd8c63          	beq	s11,a2,1738 <main+0x6d4>
    14a4:	00068f13          	mv	t5,a3
    14a8:	dc0d96e3          	bnez	s11,1274 <main+0x210>
    14ac:	ff700813          	li	a6,-9
    14b0:	02000b93          	li	s7,32
    14b4:	02000313          	li	t1,32
    14b8:	de5ff06f          	j	129c <main+0x238>
    14bc:	ffe78513          	addi	a0,a5,-2
    14c0:	00300e13          	li	t3,3
    14c4:	f4ae66e3          	bltu	t3,a0,1410 <main+0x3ac>
    14c8:	07f00513          	li	a0,127
    14cc:	0ff00e13          	li	t3,255
    14d0:	f61ff06f          	j	1430 <main+0x3cc>
    14d4:	fe060e13          	addi	t3,a2,-32
    14d8:	03ce0e33          	mul	t3,t3,t3
    14dc:	2a300093          	li	ra,675
    14e0:	fe078513          	addi	a0,a5,-32
    14e4:	02a50533          	mul	a0,a0,a0
    14e8:	01c50533          	add	a0,a0,t3
    14ec:	f2a0c2e3          	blt	ra,a0,1410 <main+0x3ac>
    14f0:	0ff00413          	li	s0,255
    14f4:	16a45663          	bge	s0,a0,1660 <main+0x5fc>
    14f8:	01f00513          	li	a0,31
    14fc:	00a70023          	sb	a0,0(a4)
    1500:	07800513          	li	a0,120
    1504:	00a700a3          	sb	a0,1(a4)
    1508:	00178793          	addi	a5,a5,1
    150c:	00270713          	addi	a4,a4,2
    1510:	00168693          	addi	a3,a3,1
    1514:	fcf316e3          	bne	t1,a5,14e0 <main+0x47c>
    1518:	00160613          	addi	a2,a2,1
    151c:	015f0f33          	add	t5,t5,s5
    1520:	001f8f93          	addi	t6,t6,1
    1524:	e4cb98e3          	bne	s7,a2,1374 <main+0x310>
    1528:	f31ff06f          	j	1458 <main+0x3f4>
    152c:	01812e03          	lw	t3,24(sp)
    1530:	ff800513          	li	a0,-8
    1534:	00700593          	li	a1,7
    1538:	01f00893          	li	a7,31
    153c:	0027d693          	srli	a3,a5,0x2
    1540:	02de0463          	beq	t3,a3,1568 <main+0x504>
    1544:	00de06b3          	add	a3,t3,a3
    1548:	02b68063          	beq	a3,a1,1568 <main+0x504>
    154c:	01170023          	sb	a7,0(a4)
    1550:	00a700a3          	sb	a0,1(a4)
    1554:	00178793          	addi	a5,a5,1
    1558:	00270713          	addi	a4,a4,2
    155c:	eef306e3          	beq	t1,a5,1448 <main+0x3e4>
    1560:	0027d693          	srli	a3,a5,0x2
    1564:	fede10e3          	bne	t3,a3,1544 <main+0x4e0>
    1568:	00070023          	sb	zero,0(a4)
    156c:	00a700a3          	sb	a0,1(a4)
    1570:	00178793          	addi	a5,a5,1
    1574:	00270713          	addi	a4,a4,2
    1578:	fcf312e3          	bne	t1,a5,153c <main+0x4d8>
    157c:	ecdff06f          	j	1448 <main+0x3e4>
    1580:	e8fce8e3          	bltu	s9,a5,1410 <main+0x3ac>
    1584:	0367d533          	divu	a0,a5,s6
    1588:	00ae8533          	add	a0,t4,a0
    158c:	08454503          	lbu	a0,132(a0)
    1590:	e80500e3          	beqz	a0,1410 <main+0x3ac>
    1594:	00d00e13          	li	t3,13
    1598:	e6ce6ce3          	bltu	t3,a2,1410 <main+0x3ac>
    159c:	00600e13          	li	t3,6
    15a0:	03c7fe33          	remu	t3,a5,t3
    15a4:	00500093          	li	ra,5
    15a8:	e61e04e3          	beq	t3,ra,1410 <main+0x3ac>
    15ac:	fbf50513          	addi	a0,a0,-65
    15b0:	00351093          	slli	ra,a0,0x3
    15b4:	40a08533          	sub	a0,ra,a0
    15b8:	02412083          	lw	ra,36(sp)
    15bc:	00a08533          	add	a0,ra,a0
    15c0:	01412083          	lw	ra,20(sp)
    15c4:	00150533          	add	a0,a0,ra
    15c8:	0a854503          	lbu	a0,168(a0)
    15cc:	01000093          	li	ra,16
    15d0:	01c0d0b3          	srl	ra,ra,t3
    15d4:	00157533          	and	a0,a0,ra
    15d8:	e2050ce3          	beqz	a0,1410 <main+0x3ac>
    15dc:	01600093          	li	ra,22
    15e0:	0fd00513          	li	a0,253
    15e4:	02000e13          	li	t3,32
    15e8:	e41d94e3          	bne	s11,ra,1430 <main+0x3cc>
    15ec:	00700513          	li	a0,7
    15f0:	0e000e13          	li	t3,224
    15f4:	e3dff06f          	j	1430 <main+0x3cc>
    15f8:	1602d503          	lhu	a0,352(t0)
    15fc:	0027de13          	srli	t3,a5,0x2
    1600:	41c48e33          	sub	t3,s1,t3
    1604:	41c55533          	sra	a0,a0,t3
    1608:	00157513          	andi	a0,a0,1
    160c:	e00502e3          	beqz	a0,1410 <main+0x3ac>
    1610:	0cf00513          	li	a0,207
    1614:	0fb00e13          	li	t3,251
    1618:	e19ff06f          	j	1430 <main+0x3cc>
    161c:	03900513          	li	a0,57
    1620:	0c900e13          	li	t3,201
    1624:	e0dff06f          	j	1430 <main+0x3cc>
    1628:	01c12083          	lw	ra,28(sp)
    162c:	03100513          	li	a0,49
    1630:	000e0713          	mv	a4,t3
    1634:	dc154ee3          	blt	a0,ra,1410 <main+0x3ac>
    1638:	00800513          	li	a0,8
    163c:	06155c63          	bge	a0,ra,16b4 <main+0x650>
    1640:	02c12503          	lw	a0,44(sp)
    1644:	ffc55503          	lhu	a0,-4(a0)
    1648:	0ff57e13          	zext.b	t3,a0
    164c:	00855513          	srli	a0,a0,0x8
    1650:	de1ff06f          	j	1430 <main+0x3cc>
    1654:	0ff00513          	li	a0,255
    1658:	0e000e13          	li	t3,224
    165c:	dd5ff06f          	j	1430 <main+0x3cc>
    1660:	00070023          	sb	zero,0(a4)
    1664:	ffd00513          	li	a0,-3
    1668:	e9dff06f          	j	1504 <main+0x4a0>
    166c:	41f75093          	srai	ra,a4,0x1f
    1670:	00e0c433          	xor	s0,ra,a4
    1674:	41f5d713          	srai	a4,a1,0x1f
    1678:	401400b3          	sub	ra,s0,ra
    167c:	00812e23          	sw	s0,28(sp)
    1680:	00b74433          	xor	s0,a4,a1
    1684:	40e40733          	sub	a4,s0,a4
    1688:	00e080b3          	add	ra,ra,a4
    168c:	021dca63          	blt	s11,ra,16c0 <main+0x65c>
    1690:	07f00713          	li	a4,127
    1694:	00ee0023          	sb	a4,0(t3)
    1698:	00600713          	li	a4,6
    169c:	00ee00a3          	sb	a4,1(t3)
    16a0:	00178793          	addi	a5,a5,1
    16a4:	002e0e13          	addi	t3,t3,2
    16a8:	00168693          	addi	a3,a3,1
    16ac:	d2f318e3          	bne	t1,a5,13dc <main+0x378>
    16b0:	d99ff06f          	j	1448 <main+0x3e4>
    16b4:	0ff00513          	li	a0,255
    16b8:	0ff00e13          	li	t3,255
    16bc:	d75ff06f          	j	1430 <main+0x3cc>
    16c0:	01f00713          	li	a4,31
    16c4:	00ee0023          	sb	a4,0(t3)
    16c8:	ff800713          	li	a4,-8
    16cc:	fd1ff06f          	j	169c <main+0x638>
    16d0:	00088813          	mv	a6,a7
    16d4:	02000b93          	li	s7,32
    16d8:	02000313          	li	t1,32
    16dc:	bc1ff06f          	j	129c <main+0x238>
    16e0:	1f1d74e3          	bgeu	s10,a7,20c8 <main+0x1064>
    16e4:	01500693          	li	a3,21
    16e8:	00088813          	mv	a6,a7
    16ec:	00dd9c63          	bne	s11,a3,1704 <main+0x6a0>
    16f0:	05412583          	lw	a1,84(sp)
    16f4:	01000a93          	li	s5,16
    16f8:	2d000b93          	li	s7,720
    16fc:	00400313          	li	t1,4
    1700:	bb5ff06f          	j	12b4 <main+0x250>
    1704:	01000b93          	li	s7,16
    1708:	01000313          	li	t1,16
    170c:	b9b6f8e3          	bgeu	a3,s11,129c <main+0x238>
    1710:	000016b7          	lui	a3,0x1
    1714:	80068593          	addi	a1,a3,-2048 # 800 <CUSTOM2+0x7a5>
    1718:	00bf06b3          	add	a3,t5,a1
    171c:	0000c637          	lui	a2,0xc
    1720:	08000a93          	li	s5,128
    1724:	01000b93          	li	s7,16
    1728:	04000313          	li	t1,64
    172c:	b8d67ae3          	bgeu	a2,a3,12c0 <main+0x25c>
    1730:	00400513          	li	a0,4
    1734:	0d9020ef          	jal	ra,400c <stop>
    1738:	000107b7          	lui	a5,0x10
    173c:	40d78b33          	sub	s6,a5,a3
    1740:	02412783          	lw	a5,36(sp)
    1744:	008009b7          	lui	s3,0x800
    1748:	013689b3          	add	s3,a3,s3
    174c:	1747ae83          	lw	t4,372(a5) # 10174 <game_runtime.c.84adc005+0x7c52>
    1750:	17478493          	addi	s1,a5,372
    1754:	340a0713          	addi	a4,s4,832
    1758:	000ec783          	lbu	a5,0(t4)
    175c:	400a0a93          	addi	s5,s4,1024
    1760:	00000293          	li	t0,0
    1764:	10000db7          	lui	s11,0x10000
    1768:	01000093          	li	ra,16
    176c:	81f00c93          	li	s9,-2017
    1770:	01900f93          	li	t6,25
    1774:	00d00913          	li	s2,13
    1778:	000e0b93          	mv	s7,t3
    177c:	000a0813          	mv	a6,s4
    1780:	00000593          	li	a1,0
    1784:	18078a63          	beqz	a5,1918 <main+0x8b4>
    1788:	00158593          	addi	a1,a1,1
    178c:	00be87b3          	add	a5,t4,a1
    1790:	0007c783          	lbu	a5,0(a5)
    1794:	fe079ae3          	bnez	a5,1788 <main+0x724>
    1798:	00159893          	slli	a7,a1,0x1
    179c:	00b888b3          	add	a7,a7,a1
    17a0:	00389393          	slli	t2,a7,0x3
    17a4:	00f38393          	addi	t2,t2,15
    17a8:	ff03f393          	andi	t2,t2,-16
    17ac:	00439313          	slli	t1,t2,0x4
    17b0:	005306b3          	add	a3,t1,t0
    17b4:	00289893          	slli	a7,a7,0x2
    17b8:	f6db6ce3          	bltu	s6,a3,1730 <main+0x6cc>
    17bc:	006987b3          	add	a5,s3,t1
    17c0:	00578633          	add	a2,a5,t0
    17c4:	0137be33          	sltu	t3,a5,s3
    17c8:	00f637b3          	sltu	a5,a2,a5
    17cc:	01c787b3          	add	a5,a5,t3
    17d0:	f60790e3          	bnez	a5,1730 <main+0x6cc>
    17d4:	f4cdeee3          	bltu	s11,a2,1730 <main+0x6cc>
    17d8:	f0100793          	li	a5,-255
    17dc:	00598f33          	add	t5,s3,t0
    17e0:	00f71723          	sh	a5,14(a4)
    17e4:	00100793          	li	a5,1
    17e8:	00f72823          	sw	a5,16(a4)
    17ec:	01e72023          	sw	t5,0(a4)
    17f0:	00772223          	sw	t2,4(a4)
    17f4:	01171423          	sh	a7,8(a4)
    17f8:	00171523          	sh	ra,10(a4)
    17fc:	01971623          	sh	s9,12(a4)
    1800:	00072a23          	sw	zero,20(a4)
    1804:	00072c23          	sw	zero,24(a4)
    1808:	00072e23          	sw	zero,28(a4)
    180c:	000f0793          	mv	a5,t5
    1810:	006f0633          	add	a2,t5,t1
    1814:	00030863          	beqz	t1,1824 <main+0x7c0>
    1818:	00078023          	sb	zero,0(a5)
    181c:	00178793          	addi	a5,a5,1
    1820:	fef61ce3          	bne	a2,a5,1818 <main+0x7b4>
    1824:	00000e13          	li	t3,0
    1828:	00000313          	li	t1,0
    182c:	00c00613          	li	a2,12
    1830:	0c088463          	beqz	a7,18f8 <main+0x894>
    1834:	01012e23          	sw	a6,28(sp)
    1838:	00068293          	mv	t0,a3
    183c:	00135a13          	srli	s4,t1,0x1
    1840:	01cf06b3          	add	a3,t5,t3
    1844:	00000793          	li	a5,0
    1848:	01c12a23          	sw	t3,20(sp)
    184c:	01412c23          	sw	s4,24(sp)
    1850:	06c0006f          	j	18bc <main+0x858>
    1854:	02c7f833          	remu	a6,a5,a2
    1858:	070d6663          	bltu	s10,a6,18c4 <main+0x860>
    185c:	01ce8e33          	add	t3,t4,t3
    1860:	000e4e03          	lbu	t3,0(t3)
    1864:	fbfe0e13          	addi	t3,t3,-65
    1868:	0ffe7a13          	zext.b	s4,t3
    186c:	054fec63          	bltu	t6,s4,18c4 <main+0x860>
    1870:	04696a63          	bltu	s2,t1,18c4 <main+0x860>
    1874:	02412403          	lw	s0,36(sp)
    1878:	003e1a13          	slli	s4,t3,0x3
    187c:	41ca0e33          	sub	t3,s4,t3
    1880:	01c40e33          	add	t3,s0,t3
    1884:	01812403          	lw	s0,24(sp)
    1888:	00185813          	srli	a6,a6,0x1
    188c:	0100d833          	srl	a6,ra,a6
    1890:	008e0e33          	add	t3,t3,s0
    1894:	18ce4e03          	lbu	t3,396(t3)
    1898:	010e7e33          	and	t3,t3,a6
    189c:	020e0463          	beqz	t3,18c4 <main+0x860>
    18a0:	00700813          	li	a6,7
    18a4:	0ff00e13          	li	t3,255
    18a8:	01c68023          	sb	t3,0(a3)
    18ac:	010680a3          	sb	a6,1(a3)
    18b0:	00178793          	addi	a5,a5,1
    18b4:	00268693          	addi	a3,a3,2
    18b8:	03178463          	beq	a5,a7,18e0 <main+0x87c>
    18bc:	02c7de33          	divu	t3,a5,a2
    18c0:	f8be6ae3          	bltu	t3,a1,1854 <main+0x7f0>
    18c4:	0f800813          	li	a6,248
    18c8:	01f00e13          	li	t3,31
    18cc:	01c68023          	sb	t3,0(a3)
    18d0:	010680a3          	sb	a6,1(a3)
    18d4:	00178793          	addi	a5,a5,1
    18d8:	00268693          	addi	a3,a3,2
    18dc:	ff1790e3          	bne	a5,a7,18bc <main+0x858>
    18e0:	01412e03          	lw	t3,20(sp)
    18e4:	00130313          	addi	t1,t1,1
    18e8:	007e0e33          	add	t3,t3,t2
    18ec:	f41318e3          	bne	t1,ra,183c <main+0x7d8>
    18f0:	01c12803          	lw	a6,28(sp)
    18f4:	00028693          	mv	a3,t0
    18f8:	02070713          	addi	a4,a4,32
    18fc:	00448493          	addi	s1,s1,4
    1900:	04ea8063          	beq	s5,a4,1940 <main+0x8dc>
    1904:	0004ae83          	lw	t4,0(s1)
    1908:	00068293          	mv	t0,a3
    190c:	00000593          	li	a1,0
    1910:	000ec783          	lbu	a5,0(t4)
    1914:	e6079ae3          	bnez	a5,1788 <main+0x724>
    1918:	e05b6ce3          	bltu	s6,t0,1730 <main+0x6cc>
    191c:	00028693          	mv	a3,t0
    1920:	00000313          	li	t1,0
    1924:	00000393          	li	t2,0
    1928:	00000893          	li	a7,0
    192c:	eadff06f          	j	17d8 <main+0x774>
    1930:	00b00813          	li	a6,11
    1934:	02000b93          	li	s7,32
    1938:	02000313          	li	t1,32
    193c:	961ff06f          	j	129c <main+0x238>
    1940:	ffff87b7          	lui	a5,0xffff8
    1944:	00378793          	addi	a5,a5,3 # ffff8003 <__freertos_irq_stack_top+0xfffdf413>
    1948:	04f81723          	sh	a5,78(a6)
    194c:	06f81723          	sh	a5,110(a6)
    1950:	08f81723          	sh	a5,142(a6)
    1954:	0af81723          	sh	a5,174(a6)
    1958:	000096b7          	lui	a3,0x9
    195c:	0000c737          	lui	a4,0xc
    1960:	000017b7          	lui	a5,0x1
    1964:	02000593          	li	a1,32
    1968:	00d806b3          	add	a3,a6,a3
    196c:	00e80733          	add	a4,a6,a4
    1970:	84178793          	addi	a5,a5,-1983 # 841 <CUSTOM2+0x7e6>
    1974:	00b52a23          	sw	a1,20(a0)
    1978:	01052823          	sw	a6,16(a0)
    197c:	01552c23          	sw	s5,24(a0)
    1980:	02d52023          	sw	a3,32(a0)
    1984:	02e52223          	sw	a4,36(a0)
    1988:	02f51623          	sh	a5,44(a0)
    198c:	020507a3          	sb	zero,47(a0)
    1990:	008505b7          	lui	a1,0x850
    1994:	03050613          	addi	a2,a0,48
    1998:	000b9e63          	bnez	s7,19b4 <main+0x950>
    199c:	00100813          	li	a6,1
    19a0:	89dff06f          	j	123c <main+0x1d8>
    19a4:	ff800813          	li	a6,-8
    19a8:	04000b93          	li	s7,64
    19ac:	04000313          	li	t1,64
    19b0:	8edff06f          	j	129c <main+0x238>
    19b4:	0ff0000f          	fence
    19b8:	0000500f          	.word	0x0000500f
    19bc:	0ff0000f          	fence
    19c0:	f8100737          	lui	a4,0xf8100
    19c4:	00c72683          	lw	a3,12(a4) # f810000c <__freertos_irq_stack_top+0xf80e741c>
    19c8:	0016f693          	andi	a3,a3,1
    19cc:	04069863          	bnez	a3,1a1c <main+0x9b8>
    19d0:	002006b7          	lui	a3,0x200
    19d4:	04d72023          	sw	a3,64(a4)
    19d8:	003c26b7          	lui	a3,0x3c2
    19dc:	04d72223          	sw	a3,68(a4)
    19e0:	0ff0000f          	fence
    19e4:	00c72683          	lw	a3,12(a4)
    19e8:	0016f693          	andi	a3,a3,1
    19ec:	02069863          	bnez	a3,1a1c <main+0x9b8>
    19f0:	07772e23          	sw	s7,124(a4)
    19f4:	0ff0000f          	fence
    19f8:	00001737          	lui	a4,0x1
    19fc:	2d000693          	li	a3,720
    1a00:	0b010813          	addi	a6,sp,176
    1a04:	a0070713          	addi	a4,a4,-1536 # a00 <CUSTOM2+0x9a5>
    1a08:	50000613          	li	a2,1280
    1a0c:	002005b7          	lui	a1,0x200
    1a10:	f8100537          	lui	a0,0xf8100
    1a14:	58d010ef          	jal	ra,37a0 <engine_fill_submit>
    1a18:	0a050c63          	beqz	a0,1ad0 <main+0xa6c>
    1a1c:	00500513          	li	a0,5
    1a20:	5ec020ef          	jal	ra,400c <stop>
    1a24:	001fd893          	srli	a7,t6,0x1
    1a28:	01800513          	li	a0,24
    1a2c:	00188893          	addi	a7,a7,1
    1a30:	00200093          	li	ra,2
    1a34:	fff00e13          	li	t3,-1
    1a38:	ff800493          	li	s1,-8
    1a3c:	00068593          	mv	a1,a3
    1a40:	0206cc63          	bltz	a3,1a78 <main+0xa14>
    1a44:	05f56063          	bltu	a0,t6,1a84 <main+0xa20>
    1a48:	02b8ee63          	bltu	a7,a1,1a84 <main+0xa20>
    1a4c:	06b0d463          	bge	ra,a1,1ab4 <main+0xa50>
    1a50:	07f00593          	li	a1,127
    1a54:	00b70023          	sb	a1,0(a4)
    1a58:	00600593          	li	a1,6
    1a5c:	00b700a3          	sb	a1,1(a4)
    1a60:	00178793          	addi	a5,a5,1
    1a64:	00270713          	addi	a4,a4,2
    1a68:	00168693          	addi	a3,a3,1 # 3c2001 <__freertos_irq_stack_top+0x3a9411>
    1a6c:	9cf30ee3          	beq	t1,a5,1448 <main+0x3e4>
    1a70:	00068593          	mv	a1,a3
    1a74:	fc06d8e3          	bgez	a3,1a44 <main+0x9e0>
    1a78:	01000593          	li	a1,16
    1a7c:	40f585b3          	sub	a1,a1,a5
    1a80:	fdf574e3          	bgeu	a0,t6,1a48 <main+0x9e4>
    1a84:	01f00593          	li	a1,31
    1a88:	00b70023          	sb	a1,0(a4)
    1a8c:	009700a3          	sb	s1,1(a4)
    1a90:	00178793          	addi	a5,a5,1
    1a94:	00270713          	addi	a4,a4,2
    1a98:	00168693          	addi	a3,a3,1
    1a9c:	fa6790e3          	bne	a5,t1,1a3c <main+0x9d8>
    1aa0:	00160613          	addi	a2,a2,1 # c001 <game_runtime.c.84adc005+0x3adf>
    1aa4:	015f0f33          	add	t5,t5,s5
    1aa8:	001f8f93          	addi	t6,t6,1
    1aac:	8ccb94e3          	bne	s7,a2,1374 <main+0x310>
    1ab0:	9a9ff06f          	j	1458 <main+0x3f4>
    1ab4:	01c70023          	sb	t3,0(a4)
    1ab8:	01c700a3          	sb	t3,1(a4)
    1abc:	00178793          	addi	a5,a5,1
    1ac0:	00270713          	addi	a4,a4,2
    1ac4:	00168693          	addi	a3,a3,1
    1ac8:	f6f31ae3          	bne	t1,a5,1a3c <main+0x9d8>
    1acc:	97dff06f          	j	1448 <main+0x3e4>
    1ad0:	0b012783          	lw	a5,176(sp)
    1ad4:	f8100737          	lui	a4,0xf8100
    1ad8:	03872683          	lw	a3,56(a4) # f8100038 <__freertos_irq_stack_top+0xf80e7448>
    1adc:	40f686b3          	sub	a3,a3,a5
    1ae0:	fe06cce3          	bltz	a3,1ad8 <main+0xa74>
    1ae4:	0ff0000f          	fence
    1ae8:	08472683          	lw	a3,132(a4)
    1aec:	08072703          	lw	a4,128(a4)
    1af0:	5c069463          	bnez	a3,20b8 <main+0x1054>
    1af4:	f81015b7          	lui	a1,0xf8101
    1af8:	0005a703          	lw	a4,0(a1) # f8101000 <__freertos_irq_stack_top+0xf80e8410>
    1afc:	445357b7          	lui	a5,0x44535
    1b00:	03178793          	addi	a5,a5,49 # 44535031 <__freertos_irq_stack_top+0x4451c441>
    1b04:	00f70463          	beq	a4,a5,1b0c <main+0xaa8>
    1b08:	0ac0106f          	j	2bb4 <main+0x1b50>
    1b0c:	0045a703          	lw	a4,4(a1)
    1b10:	000307b7          	lui	a5,0x30
    1b14:	00f70463          	beq	a4,a5,1b1c <main+0xab8>
    1b18:	09c0106f          	j	2bb4 <main+0x1b50>
    1b1c:	0085a783          	lw	a5,8(a1)
    1b20:	0097f793          	andi	a5,a5,9
    1b24:	00078463          	beqz	a5,1b2c <main+0xac8>
    1b28:	08c0106f          	j	2bb4 <main+0x1b50>
    1b2c:	00c5a783          	lw	a5,12(a1)
    1b30:	0105a683          	lw	a3,16(a1)
    1b34:	00079463          	bnez	a5,1b3c <main+0xad8>
    1b38:	07c0106f          	j	2bb4 <main+0x1b50>
    1b3c:	00069463          	bnez	a3,1b44 <main+0xae0>
    1b40:	0740106f          	j	2bb4 <main+0x1b50>
    1b44:	00001837          	lui	a6,0x1
    1b48:	00179793          	slli	a5,a5,0x1
    1b4c:	a0080813          	addi	a6,a6,-1536 # a00 <CUSTOM2+0x9a5>
    1b50:	00f87463          	bgeu	a6,a5,1b58 <main+0xaf4>
    1b54:	0600106f          	j	2bb4 <main+0x1b50>
    1b58:	fff68693          	addi	a3,a3,-1
    1b5c:	00269713          	slli	a4,a3,0x2
    1b60:	00d70533          	add	a0,a4,a3
    1b64:	01e6d613          	srli	a2,a3,0x1e
    1b68:	ffe006b7          	lui	a3,0xffe00
    1b6c:	00e53733          	sltu	a4,a0,a4
    1b70:	fff68693          	addi	a3,a3,-1 # ffdfffff <__freertos_irq_stack_top+0xffde740f>
    1b74:	00d786b3          	add	a3,a5,a3
    1b78:	00c70733          	add	a4,a4,a2
    1b7c:	00f6b7b3          	sltu	a5,a3,a5
    1b80:	00951613          	slli	a2,a0,0x9
    1b84:	00971713          	slli	a4,a4,0x9
    1b88:	01755513          	srli	a0,a0,0x17
    1b8c:	00e56733          	or	a4,a0,a4
    1b90:	00d606b3          	add	a3,a2,a3
    1b94:	40f007b3          	neg	a5,a5
    1b98:	00c6b633          	sltu	a2,a3,a2
    1b9c:	40e787b3          	sub	a5,a5,a4
    1ba0:	00c78463          	beq	a5,a2,1ba8 <main+0xb44>
    1ba4:	0100106f          	j	2bb4 <main+0x1b50>
    1ba8:	ffc007b7          	lui	a5,0xffc00
    1bac:	ffe78793          	addi	a5,a5,-2 # ffbffffe <__freertos_irq_stack_top+0xffbe740e>
    1bb0:	00d7e463          	bltu	a5,a3,1bb8 <main+0xb54>
    1bb4:	0000106f          	j	2bb4 <main+0x1b50>
    1bb8:	002007b7          	lui	a5,0x200
    1bbc:	00f5aa23          	sw	a5,20(a1)
    1bc0:	004007b7          	lui	a5,0x400
    1bc4:	00f5ac23          	sw	a5,24(a1)
    1bc8:	0105ae23          	sw	a6,28(a1)
    1bcc:	0205a023          	sw	zero,32(a1)
    1bd0:	0ff0000f          	fence
    1bd4:	00100793          	li	a5,1
    1bd8:	02f5a223          	sw	a5,36(a1)
    1bdc:	0ff0000f          	fence
    1be0:	f8101637          	lui	a2,0xf8101
    1be4:	00862783          	lw	a5,8(a2) # f8101008 <__freertos_irq_stack_top+0xf80e8418>
    1be8:	0087f713          	andi	a4,a5,8
    1bec:	fe071ce3          	bnez	a4,1be4 <main+0xb80>
    1bf0:	0107f713          	andi	a4,a5,16
    1bf4:	7a071ce3          	bnez	a4,2bac <main+0x1b48>
    1bf8:	0017f793          	andi	a5,a5,1
    1bfc:	fe0784e3          	beqz	a5,1be4 <main+0xb80>
    1c00:	04f12223          	sw	a5,68(sp)
    1c04:	f81007b7          	lui	a5,0xf8100
    1c08:	00c7a703          	lw	a4,12(a5) # f810000c <__freertos_irq_stack_top+0xf80e741c>
    1c0c:	00177713          	andi	a4,a4,1
    1c10:	78071ae3          	bnez	a4,2ba4 <main+0x1b40>
    1c14:	008006b7          	lui	a3,0x800
    1c18:	04d7a423          	sw	a3,72(a5)
    1c1c:	00890737          	lui	a4,0x890
    1c20:	04e7a623          	sw	a4,76(a5)
    1c24:	0ff0000f          	fence
    1c28:	00c7a703          	lw	a4,12(a5)
    1c2c:	00177713          	andi	a4,a4,1
    1c30:	76071ae3          	bnez	a4,2ba4 <main+0x1b40>
    1c34:	00700713          	li	a4,7
    1c38:	0ae7a423          	sw	a4,168(a5)
    1c3c:	0ff0000f          	fence
    1c40:	0047a583          	lw	a1,4(a5)
    1c44:	00050737          	lui	a4,0x50
    1c48:	74e59ee3          	bne	a1,a4,2ba4 <main+0x1b40>
    1c4c:	00c7a703          	lw	a4,12(a5)
    1c50:	00177713          	andi	a4,a4,1
    1c54:	740718e3          	bnez	a4,2ba4 <main+0x1b40>
    1c58:	0cd7a823          	sw	a3,208(a5)
    1c5c:	00804737          	lui	a4,0x804
    1c60:	0ce7aa23          	sw	a4,212(a5)
    1c64:	04000713          	li	a4,64
    1c68:	0ce7ac23          	sw	a4,216(a5)
    1c6c:	0ff0000f          	fence
    1c70:	f81026b7          	lui	a3,0xf8102
    1c74:	00400713          	li	a4,4
    1c78:	02e6a223          	sw	a4,36(a3) # f8102024 <__freertos_irq_stack_top+0xf80e9434>
    1c7c:	00200713          	li	a4,2
    1c80:	02e6a423          	sw	a4,40(a3)
    1c84:	10000513          	li	a0,256
    1c88:	02a6a623          	sw	a0,44(a3)
    1c8c:	0ff0000f          	fence
    1c90:	00300713          	li	a4,3
    1c94:	02e6a023          	sw	a4,32(a3)
    1c98:	0ff0000f          	fence
    1c9c:	00100713          	li	a4,1
    1ca0:	02e6aa23          	sw	a4,52(a3)
    1ca4:	0ff0000f          	fence
    1ca8:	f8b0c5b7          	lui	a1,0xf8b0c
    1cac:	ff85a983          	lw	s3,-8(a1) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3408>
    1cb0:	ff85a803          	lw	a6,-8(a1)
    1cb4:	0ed12023          	sw	a3,224(sp)
    1cb8:	04c12683          	lw	a3,76(sp)
    1cbc:	0cf12c23          	sw	a5,216(sp)
    1cc0:	000e17b7          	lui	a5,0xe1
    1cc4:	0cc12e23          	sw	a2,220(sp)
    1cc8:	0ed12223          	sw	a3,228(sp)
    1ccc:	0e012423          	sw	zero,232(sp)
    1cd0:	0e012623          	sw	zero,236(sp)
    1cd4:	0e012823          	sw	zero,240(sp)
    1cd8:	0e012a23          	sw	zero,244(sp)
    1cdc:	0e012c23          	sw	zero,248(sp)
    1ce0:	0e012e23          	sw	zero,252(sp)
    1ce4:	10f12023          	sw	a5,256(sp)
    1ce8:	10012223          	sw	zero,260(sp)
    1cec:	10012423          	sw	zero,264(sp)
    1cf0:	10012623          	sw	zero,268(sp)
    1cf4:	ff85a783          	lw	a5,-8(a1)
    1cf8:	00a00737          	lui	a4,0xa00
    1cfc:	465257b7          	lui	a5,0x46525
    1d00:	d3778793          	addi	a5,a5,-713 # 46524d37 <__freertos_irq_stack_top+0x4650c147>
    1d04:	00f72023          	sw	a5,0(a4) # a00000 <__freertos_irq_stack_top+0x9e7410>
    1d08:	000017b7          	lui	a5,0x1
    1d0c:	00a72223          	sw	a0,4(a4)
    1d10:	80078793          	addi	a5,a5,-2048 # 800 <CUSTOM2+0x7a5>
    1d14:	00f72423          	sw	a5,8(a4)
    1d18:	00072623          	sw	zero,12(a4)
    1d1c:	00d72823          	sw	a3,16(a4)
    1d20:	50000793          	li	a5,1280
    1d24:	00f72a23          	sw	a5,20(a4)
    1d28:	2d000793          	li	a5,720
    1d2c:	00f72c23          	sw	a5,24(a4)
    1d30:	06862683          	lw	a3,104(a2)
    1d34:	00c007b7          	lui	a5,0xc00
    1d38:	00b00637          	lui	a2,0xb00
    1d3c:	00d72e23          	sw	a3,28(a4)
    1d40:	494e5737          	lui	a4,0x494e5
    1d44:	03570713          	addi	a4,a4,53 # 494e5035 <__freertos_irq_stack_top+0x494cc445>
    1d48:	00e7a023          	sw	a4,0(a5) # c00000 <__freertos_irq_stack_top+0xbe7410>
    1d4c:	01353737          	lui	a4,0x1353
    1d50:	83970713          	addi	a4,a4,-1991 # 1352839 <__freertos_irq_stack_top+0x1339c49>
    1d54:	00e7a223          	sw	a4,4(a5)
    1d58:	00010737          	lui	a4,0x10
    1d5c:	00e7a423          	sw	a4,8(a5)
    1d60:	0007a623          	sw	zero,12(a5)
    1d64:	0007a823          	sw	zero,16(a5)
    1d68:	03c00713          	li	a4,60
    1d6c:	00e7aa23          	sw	a4,20(a5)
    1d70:	04812703          	lw	a4,72(sp)
    1d74:	20000793          	li	a5,512
    1d78:	000046b7          	lui	a3,0x4
    1d7c:	34f72a23          	sw	a5,852(a4) # 10354 <game_runtime.c.84adc005+0x7e32>
    1d80:	00000793          	li	a5,0
    1d84:	00279713          	slli	a4,a5,0x2
    1d88:	00c70733          	add	a4,a4,a2
    1d8c:	00f72023          	sw	a5,0(a4)
    1d90:	00178793          	addi	a5,a5,1
    1d94:	fed798e3          	bne	a5,a3,1d84 <main+0xd20>
    1d98:	04c12703          	lw	a4,76(sp)
    1d9c:	03c00793          	li	a5,60
    1da0:	02012623          	sw	zero,44(sp)
    1da4:	02f757b3          	divu	a5,a4,a5
    1da8:	02012023          	sw	zero,32(sp)
    1dac:	00012e23          	sw	zero,28(sp)
    1db0:	00012a23          	sw	zero,20(sp)
    1db4:	00012c23          	sw	zero,24(sp)
    1db8:	00000d13          	li	s10,0
    1dbc:	02012a23          	sw	zero,52(sp)
    1dc0:	02012c23          	sw	zero,56(sp)
    1dc4:	00200493          	li	s1,2
    1dc8:	00200a13          	li	s4,2
    1dcc:	fff00913          	li	s2,-1
    1dd0:	04f12e23          	sw	a5,92(sp)
    1dd4:	8c818793          	addi	a5,gp,-1848 # 5858 <records>
    1dd8:	06f12a23          	sw	a5,116(sp)
    1ddc:	000097b7          	lui	a5,0x9
    1de0:	80078793          	addi	a5,a5,-2048 # 8800 <game_runtime.c.84adc005+0x2de>
    1de4:	04f12a23          	sw	a5,84(sp)
    1de8:	000127b7          	lui	a5,0x12
    1dec:	04878793          	addi	a5,a5,72 # 12048 <game_runtime.c.84adc005+0x9b26>
    1df0:	08f12023          	sw	a5,128(sp)
    1df4:	0d810513          	addi	a0,sp,216
    1df8:	238020ef          	jal	ra,4030 <service_frame>
    1dfc:	00100b93          	li	s7,1
    1e00:	f8102637          	lui	a2,0xf8102
    1e04:	f8b0c7b7          	lui	a5,0xf8b0c
    1e08:	ff87aa83          	lw	s5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3408>
    1e0c:	01762623          	sw	s7,12(a2) # f810200c <__freertos_irq_stack_top+0xf80e941c>
    1e10:	0ff0000f          	fence
    1e14:	413a87b3          	sub	a5,s5,s3
    1e18:	00479713          	slli	a4,a5,0x4
    1e1c:	40f706b3          	sub	a3,a4,a5
    1e20:	00d73733          	sltu	a4,a4,a3
    1e24:	01c7d793          	srli	a5,a5,0x1c
    1e28:	40e787b3          	sub	a5,a5,a4
    1e2c:	03412583          	lw	a1,52(sp)
    1e30:	00269713          	slli	a4,a3,0x2
    1e34:	00279793          	slli	a5,a5,0x2
    1e38:	01e6d693          	srli	a3,a3,0x1e
    1e3c:	00f6e7b3          	or	a5,a3,a5
    1e40:	03812683          	lw	a3,56(sp)
    1e44:	00b70c33          	add	s8,a4,a1
    1e48:	00ec3733          	sltu	a4,s8,a4
    1e4c:	00d787b3          	add	a5,a5,a3
    1e50:	01062d83          	lw	s11,16(a2)
    1e54:	00f709b3          	add	s3,a4,a5
    1e58:	01462883          	lw	a7,20(a2)
    1e5c:	04c12403          	lw	s0,76(sp)
    1e60:	01862803          	lw	a6,24(a2)
    1e64:	01812783          	lw	a5,24(sp)
    1e68:	00040613          	mv	a2,s0
    1e6c:	00000693          	li	a3,0
    1e70:	0107e7b3          	or	a5,a5,a6
    1e74:	000c0513          	mv	a0,s8
    1e78:	00098593          	mv	a1,s3
    1e7c:	011d6d33          	or	s10,s10,a7
    1e80:	00f12c23          	sw	a5,24(sp)
    1e84:	251020ef          	jal	ra,48d4 <__udivdi3>
    1e88:	00050b13          	mv	s6,a0
    1e8c:	00040613          	mv	a2,s0
    1e90:	00000693          	li	a3,0
    1e94:	000c0513          	mv	a0,s8
    1e98:	00098593          	mv	a1,s3
    1e9c:	6f1020ef          	jal	ra,4d8c <__umoddi3>
    1ea0:	02a12a23          	sw	a0,52(sp)
    1ea4:	02b12c23          	sw	a1,56(sp)
    1ea8:	4f6bf8e3          	bgeu	s7,s6,2b98 <main+0x1b34>
    1eac:	60000713          	li	a4,1536
    1eb0:	010df793          	andi	a5,s11,16
    1eb4:	02e12823          	sw	a4,48(sp)
    1eb8:	00078663          	beqz	a5,1ec4 <main+0xe60>
    1ebc:	20000793          	li	a5,512
    1ec0:	02f12823          	sw	a5,48(sp)
    1ec4:	003dd713          	srli	a4,s11,0x3
    1ec8:	002dd793          	srli	a5,s11,0x2
    1ecc:	001dd693          	srli	a3,s11,0x1
    1ed0:	0016f693          	andi	a3,a3,1
    1ed4:	00177713          	andi	a4,a4,1
    1ed8:	0017f793          	andi	a5,a5,1
    1edc:	02c12c03          	lw	s8,44(sp)
    1ee0:	06d12c23          	sw	a3,120(sp)
    1ee4:	40f707b3          	sub	a5,a4,a5
    1ee8:	001df693          	andi	a3,s11,1
    1eec:	000d0993          	mv	s3,s10
    1ef0:	06d12e23          	sw	a3,124(sp)
    1ef4:	000b0d13          	mv	s10,s6
    1ef8:	04f12823          	sw	a5,80(sp)
    1efc:	000a8c93          	mv	s9,s5
    1f00:	03412e23          	sw	s4,60(sp)
    1f04:	0d810513          	addi	a0,sp,216
    1f08:	128020ef          	jal	ra,4030 <service_frame>
    1f0c:	000107b7          	lui	a5,0x10
    1f10:	56fc7ae3          	bgeu	s8,a5,2c84 <main+0x1c20>
    1f14:	004c0793          	addi	a5,s8,4
    1f18:	00c00737          	lui	a4,0xc00
    1f1c:	00479693          	slli	a3,a5,0x4
    1f20:	00468793          	addi	a5,a3,4 # 4004 <bsp_printf+0x264>
    1f24:	00d706b3          	add	a3,a4,a3
    1f28:	0186a023          	sw	s8,0(a3)
    1f2c:	00f70633          	add	a2,a4,a5
    1f30:	00478693          	addi	a3,a5,4 # 10004 <game_runtime.c.84adc005+0x7ae2>
    1f34:	01b62023          	sw	s11,0(a2)
    1f38:	00d706b3          	add	a3,a4,a3
    1f3c:	0136a023          	sw	s3,0(a3)
    1f40:	01812683          	lw	a3,24(sp)
    1f44:	00878793          	addi	a5,a5,8
    1f48:	00f707b3          	add	a5,a4,a5
    1f4c:	00d7a023          	sw	a3,0(a5)
    1f50:	0330000f          	fence	rw,rw
    1f54:	001c0c13          	addi	s8,s8,1
    1f58:	01872623          	sw	s8,12(a4) # c0000c <__freertos_irq_stack_top+0xbe741c>
    1f5c:	02812683          	lw	a3,40(sp)
    1f60:	f8b0c737          	lui	a4,0xf8b0c
    1f64:	ff872703          	lw	a4,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3408>
    1f68:	0086a783          	lw	a5,8(a3)
    1f6c:	01b6a823          	sw	s11,16(a3)
    1f70:	0426cb83          	lbu	s7,66(a3)
    1f74:	00178793          	addi	a5,a5,1
    1f78:	00f6a423          	sw	a5,8(a3)
    1f7c:	1009f793          	andi	a5,s3,256
    1f80:	00f12c23          	sw	a5,24(sp)
    1f84:	00070413          	mv	s0,a4
    1f88:	42079ae3          	bnez	a5,2bbc <main+0x1b58>
    1f8c:	0809f793          	andi	a5,s3,128
    1f90:	3a0788e3          	beqz	a5,2b40 <main+0x1adc>
    1f94:	02812703          	lw	a4,40(sp)
    1f98:	04374783          	lbu	a5,67(a4)
    1f9c:	3a0792e3          	bnez	a5,2b40 <main+0x1adc>
    1fa0:	001bc793          	xori	a5,s7,1
    1fa4:	04f70123          	sb	a5,66(a4)
    1fa8:	00100793          	li	a5,1
    1fac:	38fb94e3          	bne	s7,a5,2b34 <main+0x1ad0>
    1fb0:	02812703          	lw	a4,40(sp)
    1fb4:	07c12683          	lw	a3,124(sp)
    1fb8:	02c72783          	lw	a5,44(a4)
    1fbc:	02f12623          	sw	a5,44(sp)
    1fc0:	03072783          	lw	a5,48(a4)
    1fc4:	04f12023          	sw	a5,64(sp)
    1fc8:	07812783          	lw	a5,120(sp)
    1fcc:	40d78733          	sub	a4,a5,a3
    1fd0:	10d79863          	bne	a5,a3,20e0 <main+0x107c>
    1fd4:	03012783          	lw	a5,48(sp)
    1fd8:	02f70733          	mul	a4,a4,a5
    1fdc:	02c12603          	lw	a2,44(sp)
    1fe0:	0003b6b7          	lui	a3,0x3b
    1fe4:	00c70733          	add	a4,a4,a2
    1fe8:	00e6d463          	bge	a3,a4,1ff0 <main+0xf8c>
    1fec:	0003b737          	lui	a4,0x3b
    1ff0:	000016b7          	lui	a3,0x1
    1ff4:	00d75463          	bge	a4,a3,1ffc <main+0xf98>
    1ff8:	00001737          	lui	a4,0x1
    1ffc:	05012683          	lw	a3,80(sp)
    2000:	02f687b3          	mul	a5,a3,a5
    2004:	02812683          	lw	a3,40(sp)
    2008:	02e6a623          	sw	a4,44(a3) # 102c <init+0x24>
    200c:	04012683          	lw	a3,64(sp)
    2010:	0002c737          	lui	a4,0x2c
    2014:	00d787b3          	add	a5,a5,a3
    2018:	00f75463          	bge	a4,a5,2020 <main+0xfbc>
    201c:	0002c7b7          	lui	a5,0x2c
    2020:	00001737          	lui	a4,0x1
    2024:	00e7d463          	bge	a5,a4,202c <main+0xfc8>
    2028:	000017b7          	lui	a5,0x1
    202c:	02812683          	lw	a3,40(sp)
    2030:	0386d703          	lhu	a4,56(a3)
    2034:	02f6a823          	sw	a5,48(a3)
    2038:	00070663          	beqz	a4,2044 <main+0xfe0>
    203c:	fff70713          	addi	a4,a4,-1 # fff <CUSTOM2+0xfa4>
    2040:	02e69c23          	sh	a4,56(a3)
    2044:	0409f993          	andi	s3,s3,64
    2048:	0c098663          	beqz	s3,2114 <main+0x10b0>
    204c:	02812603          	lw	a2,40(sp)
    2050:	04164783          	lbu	a5,65(a2)
    2054:	0c078063          	beqz	a5,2114 <main+0x10b0>
    2058:	fff78693          	addi	a3,a5,-1 # fff <CUSTOM2+0xfa4>
    205c:	04d600a3          	sb	a3,65(a2)
    2060:	07800693          	li	a3,120
    2064:	03465783          	lhu	a5,52(a2)
    2068:	03665703          	lhu	a4,54(a2)
    206c:	01462883          	lw	a7,20(a2)
    2070:	02d61c23          	sh	a3,56(a2)
    2074:	00000813          	li	a6,0
    2078:	00000613          	li	a2,0
    207c:	00008337          	lui	t1,0x8
    2080:	08f87063          	bgeu	a6,a5,2100 <main+0x109c>
    2084:	00006537          	lui	a0,0x6
    2088:	006806b3          	add	a3,a6,t1
    208c:	b9c50593          	addi	a1,a0,-1124 # 5b9c <game>
    2090:	00169693          	slli	a3,a3,0x1
    2094:	00d586b3          	add	a3,a1,a3
    2098:	0006df03          	lhu	t5,0(a3)
    209c:	b9c50513          	addi	a0,a0,-1124
    20a0:	005f1593          	slli	a1,t5,0x5
    20a4:	00b505b3          	add	a1,a0,a1
    20a8:	01a5c503          	lbu	a0,26(a1)
    20ac:	000508e3          	beqz	a0,28bc <main+0x1858>
    20b0:	00180813          	addi	a6,a6,1
    20b4:	fcdff06f          	j	2080 <main+0x101c>
    20b8:	40e787b3          	sub	a5,a5,a4
    20bc:	a207cce3          	bltz	a5,1af4 <main+0xa90>
    20c0:	00100513          	li	a0,1
    20c4:	749010ef          	jal	ra,400c <stop>
    20c8:	00088813          	mv	a6,a7
    20cc:	28000593          	li	a1,640
    20d0:	02000a93          	li	s5,32
    20d4:	01400b93          	li	s7,20
    20d8:	00c00313          	li	t1,12
    20dc:	9d8ff06f          	j	12b4 <main+0x250>
    20e0:	03012683          	lw	a3,48(sp)
    20e4:	05012603          	lw	a2,80(sp)
    20e8:	00068793          	mv	a5,a3
    20ec:	ee0606e3          	beqz	a2,1fd8 <main+0xf74>
    20f0:	0b500793          	li	a5,181
    20f4:	02f687b3          	mul	a5,a3,a5
    20f8:	4087d793          	srai	a5,a5,0x8
    20fc:	eddff06f          	j	1fd8 <main+0xf74>
    2100:	00060a63          	beqz	a2,2114 <main+0x10b0>
    2104:	02812683          	lw	a3,40(sp)
    2108:	02e69b23          	sh	a4,54(a3)
    210c:	0116aa23          	sw	a7,20(a3)
    2110:	02f69a23          	sh	a5,52(a3)
    2114:	02812683          	lw	a3,40(sp)
    2118:	f8b0c737          	lui	a4,0xf8b0c
    211c:	ff872983          	lw	s3,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3408>
    2120:	03e6d783          	lhu	a5,62(a3)
    2124:	00c6aa03          	lw	s4,12(a3)
    2128:	0446da83          	lhu	s5,68(a3)
    212c:	000780e3          	beqz	a5,292c <main+0x18c8>
    2130:	fff78793          	addi	a5,a5,-1
    2134:	01079793          	slli	a5,a5,0x10
    2138:	0107d793          	srli	a5,a5,0x10
    213c:	02f69f23          	sh	a5,62(a3)
    2140:	00079663          	bnez	a5,214c <main+0x10e8>
    2144:	02800793          	li	a5,40
    2148:	02f69e23          	sh	a5,60(a3)
    214c:	02812683          	lw	a3,40(sp)
    2150:	020df713          	andi	a4,s11,32
    2154:	03a6d783          	lhu	a5,58(a3)
    2158:	24078663          	beqz	a5,23a4 <main+0x1340>
    215c:	fff78793          	addi	a5,a5,-1
    2160:	01079793          	slli	a5,a5,0x10
    2164:	0107d793          	srli	a5,a5,0x10
    2168:	02f69d23          	sh	a5,58(a3)
    216c:	00070463          	beqz	a4,2174 <main+0x1110>
    2170:	22078c63          	beqz	a5,23a8 <main+0x1344>
    2174:	02812683          	lw	a3,40(sp)
    2178:	f8b0c7b7          	lui	a5,0xf8b0c
    217c:	ff87a703          	lw	a4,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3408>
    2180:	ff87aa83          	lw	s5,-8(a5)
    2184:	02c6a783          	lw	a5,44(a3)
    2188:	0386da03          	lhu	s4,56(a3)
    218c:	0146a803          	lw	a6,20(a3)
    2190:	06f12423          	sw	a5,104(sp)
    2194:	0306a783          	lw	a5,48(a3)
    2198:	0346d303          	lhu	t1,52(a3)
    219c:	03c6d883          	lhu	a7,60(a3)
    21a0:	06f12623          	sw	a5,108(sp)
    21a4:	0466c783          	lbu	a5,70(a3)
    21a8:	0366d283          	lhu	t0,54(a3)
    21ac:	413709b3          	sub	s3,a4,s3
    21b0:	00000e93          	li	t4,0
    21b4:	00000e13          	li	t3,0
    21b8:	00000f13          	li	t5,0
    21bc:	00000613          	li	a2,0
    21c0:	09a12a23          	sw	s10,148(sp)
    21c4:	09812c23          	sw	s8,152(sp)
    21c8:	09312e23          	sw	s3,156(sp)
    21cc:	0bb12023          	sw	s11,160(sp)
    21d0:	000a0993          	mv	s3,s4
    21d4:	0b512223          	sw	s5,164(sp)
    21d8:	06f12823          	sw	a5,112(sp)
    21dc:	00000b13          	li	s6,0
    21e0:	00008fb7          	lui	t6,0x8
    21e4:	000403b7          	lui	t2,0x40
    21e8:	04c12c23          	sw	a2,88(sp)
    21ec:	09912223          	sw	s9,132(sp)
    21f0:	09712423          	sw	s7,136(sp)
    21f4:	09212623          	sw	s2,140(sp)
    21f8:	08912823          	sw	s1,144(sp)
    21fc:	00030d13          	mv	s10,t1
    2200:	000e8c13          	mv	s8,t4
    2204:	000f0a13          	mv	s4,t5
    2208:	000e0d93          	mv	s11,t3
    220c:	00080a93          	mv	s5,a6
    2210:	3dac7463          	bgeu	s8,s10,25d8 <main+0x1574>
    2214:	00006737          	lui	a4,0x6
    2218:	01fc07b3          	add	a5,s8,t6
    221c:	b9c70693          	addi	a3,a4,-1124 # 5b9c <game>
    2220:	00179793          	slli	a5,a5,0x1
    2224:	00f687b3          	add	a5,a3,a5
    2228:	0007d783          	lhu	a5,0(a5)
    222c:	00100693          	li	a3,1
    2230:	00579b93          	slli	s7,a5,0x5
    2234:	06f12023          	sw	a5,96(sp)
    2238:	b9c70793          	addi	a5,a4,-1124
    223c:	017787b3          	add	a5,a5,s7
    2240:	01c7c703          	lbu	a4,28(a5)
    2244:	0007a503          	lw	a0,0(a5)
    2248:	0047a583          	lw	a1,4(a5)
    224c:	06e12223          	sw	a4,100(sp)
    2250:	36d70063          	beq	a4,a3,25b0 <main+0x154c>
    2254:	000067b7          	lui	a5,0x6
    2258:	b9c78793          	addi	a5,a5,-1124 # 5b9c <game>
    225c:	017787b3          	add	a5,a5,s7
    2260:	0167d703          	lhu	a4,22(a5)
    2264:	0087a903          	lw	s2,8(a5)
    2268:	00c7a483          	lw	s1,12(a5)
    226c:	01a7c683          	lbu	a3,26(a5)
    2270:	01250933          	add	s2,a0,s2
    2274:	009584b3          	add	s1,a1,s1
    2278:	00170713          	addi	a4,a4,1
    227c:	0127a023          	sw	s2,0(a5)
    2280:	0097a223          	sw	s1,4(a5)
    2284:	00e79b23          	sh	a4,22(a5)
    2288:	000027b7          	lui	a5,0x2
    228c:	00f90cb3          	add	s9,s2,a5
    2290:	16069c63          	bnez	a3,2408 <main+0x13a4>
    2294:	04012803          	lw	a6,64(sp)
    2298:	06c12683          	lw	a3,108(sp)
    229c:	06812603          	lw	a2,104(sp)
    22a0:	410585b3          	sub	a1,a1,a6
    22a4:	02c12803          	lw	a6,44(sp)
    22a8:	80078793          	addi	a5,a5,-2048 # 1800 <main+0x79c>
    22ac:	70000713          	li	a4,1792
    22b0:	40d486b3          	sub	a3,s1,a3
    22b4:	40c90633          	sub	a2,s2,a2
    22b8:	41050533          	sub	a0,a0,a6
    22bc:	0a512623          	sw	t0,172(sp)
    22c0:	0b112423          	sw	a7,168(sp)
    22c4:	6e0010ef          	jal	ra,39a4 <game_sweep>
    22c8:	00157713          	andi	a4,a0,1
    22cc:	0a812883          	lw	a7,168(sp)
    22d0:	0ac12283          	lw	t0,172(sp)
    22d4:	00050793          	mv	a5,a0
    22d8:	00008fb7          	lui	t6,0x8
    22dc:	000403b7          	lui	t2,0x40
    22e0:	10070263          	beqz	a4,23e4 <main+0x1380>
    22e4:	10099063          	bnez	s3,23e4 <main+0x1380>
    22e8:	07012703          	lw	a4,112(sp)
    22ec:	0e071c63          	bnez	a4,23e4 <main+0x1380>
    22f0:	02812683          	lw	a3,40(sp)
    22f4:	0406c783          	lbu	a5,64(a3)
    22f8:	0246a703          	lw	a4,36(a3)
    22fc:	fff78793          	addi	a5,a5,-1
    2300:	00170713          	addi	a4,a4,1
    2304:	0ff7f793          	zext.b	a5,a5
    2308:	02e6a223          	sw	a4,36(a3)
    230c:	04f68023          	sb	a5,64(a3)
    2310:	0c079863          	bnez	a5,23e0 <main+0x137c>
    2314:	00100793          	li	a5,1
    2318:	04f681a3          	sb	a5,67(a3)
    231c:	00100a13          	li	s4,1
    2320:	07800993          	li	s3,120
    2324:	fffd0d13          	addi	s10,s10,-1
    2328:	010d1d13          	slli	s10,s10,0x10
    232c:	010d5d13          	srli	s10,s10,0x10
    2330:	000065b7          	lui	a1,0x6
    2334:	01fd07b3          	add	a5,s10,t6
    2338:	b9c58713          	addi	a4,a1,-1124 # 5b9c <game>
    233c:	00179793          	slli	a5,a5,0x1
    2340:	00f707b3          	add	a5,a4,a5
    2344:	0007d603          	lhu	a2,0(a5)
    2348:	05412783          	lw	a5,84(sp)
    234c:	b9c58513          	addi	a0,a1,-1124
    2350:	b9c58593          	addi	a1,a1,-1124
    2354:	00f28733          	add	a4,t0,a5
    2358:	01fc07b3          	add	a5,s8,t6
    235c:	00179793          	slli	a5,a5,0x1
    2360:	00f507b3          	add	a5,a0,a5
    2364:	00c79023          	sh	a2,0(a5)
    2368:	06012783          	lw	a5,96(sp)
    236c:	00171713          	slli	a4,a4,0x1
    2370:	00561693          	slli	a3,a2,0x5
    2374:	00128293          	addi	t0,t0,1
    2378:	00e58733          	add	a4,a1,a4
    237c:	00d506b3          	add	a3,a0,a3
    2380:	01750bb3          	add	s7,a0,s7
    2384:	00f71023          	sh	a5,0(a4)
    2388:	01029293          	slli	t0,t0,0x10
    238c:	00100793          	li	a5,1
    2390:	01869c23          	sh	s8,24(a3)
    2394:	000b8f23          	sb	zero,30(s7)
    2398:	0102d293          	srli	t0,t0,0x10
    239c:	04f12c23          	sw	a5,88(sp)
    23a0:	e71ff06f          	j	2210 <main+0x11ac>
    23a4:	dc0708e3          	beqz	a4,2174 <main+0x1110>
    23a8:	02812a03          	lw	s4,40(sp)
    23ac:	fffff5b7          	lui	a1,0xfffff
    23b0:	00100793          	li	a5,1
    23b4:	030a2883          	lw	a7,48(s4)
    23b8:	02ca2503          	lw	a0,44(s4)
    23bc:	40058693          	addi	a3,a1,1024 # fffff400 <__freertos_irq_stack_top+0xfffe6810>
    23c0:	00000813          	li	a6,0
    23c4:	05a00713          	li	a4,90
    23c8:	00000613          	li	a2,0
    23cc:	011585b3          	add	a1,a1,a7
    23d0:	009010ef          	jal	ra,3bd8 <game_spawn.constprop.0.isra.0>
    23d4:	00600793          	li	a5,6
    23d8:	02fa1d23          	sh	a5,58(s4)
    23dc:	d99ff06f          	j	2174 <main+0x1110>
    23e0:	f3dff06f          	j	231c <main+0x12b8>
    23e4:	0037f793          	andi	a5,a5,3
    23e8:	00200713          	li	a4,2
    23ec:	16e78a63          	beq	a5,a4,2560 <main+0x14fc>
    23f0:	0b93f063          	bgeu	t2,s9,2490 <main+0x142c>
    23f4:	000107b7          	lui	a5,0x10
    23f8:	00f90933          	add	s2,s2,a5
    23fc:	0005c7b7          	lui	a5,0x5c
    2400:	0727e663          	bltu	a5,s2,246c <main+0x1408>
    2404:	0600006f          	j	2464 <main+0x1400>
    2408:	fe0884e3          	beqz	a7,23f0 <main+0x138c>
    240c:	00002737          	lui	a4,0x2
    2410:	ffffa837          	lui	a6,0xffffa
    2414:	0b112423          	sw	a7,168(sp)
    2418:	f0070793          	addi	a5,a4,-256 # 1f00 <main+0xe9c>
    241c:	fffe28b7          	lui	a7,0xfffe2
    2420:	01190633          	add	a2,s2,a7
    2424:	01150533          	add	a0,a0,a7
    2428:	00078713          	mv	a4,a5
    242c:	010486b3          	add	a3,s1,a6
    2430:	010585b3          	add	a1,a1,a6
    2434:	0a512623          	sw	t0,172(sp)
    2438:	56c010ef          	jal	ra,39a4 <game_sweep>
    243c:	0a812883          	lw	a7,168(sp)
    2440:	0ac12283          	lw	t0,172(sp)
    2444:	00008fb7          	lui	t6,0x8
    2448:	000403b7          	lui	t2,0x40
    244c:	08051463          	bnez	a0,24d4 <main+0x1470>
    2450:	0593f063          	bgeu	t2,s9,2490 <main+0x142c>
    2454:	000107b7          	lui	a5,0x10
    2458:	00f907b3          	add	a5,s2,a5
    245c:	0005c737          	lui	a4,0x5c
    2460:	00f76663          	bltu	a4,a5,246c <main+0x1408>
    2464:	ffff07b7          	lui	a5,0xffff0
    2468:	08f4d663          	bge	s1,a5,24f4 <main+0x1490>
    246c:	000067b7          	lui	a5,0x6
    2470:	b9c78793          	addi	a5,a5,-1124 # 5b9c <game>
    2474:	01778733          	add	a4,a5,s7
    2478:	01475783          	lhu	a5,20(a4) # 5c014 <__freertos_irq_stack_top+0x43424>
    247c:	fff78793          	addi	a5,a5,-1
    2480:	00f71a23          	sh	a5,20(a4)
    2484:	ea1ff06f          	j	2324 <main+0x12c0>
    2488:	000407b7          	lui	a5,0x40
    248c:	f797e4e3          	bltu	a5,s9,23f4 <main+0x1390>
    2490:	ffffe7b7          	lui	a5,0xffffe
    2494:	08f4dc63          	bge	s1,a5,252c <main+0x14c8>
    2498:	ffff07b7          	lui	a5,0xffff0
    249c:	fcf4c8e3          	blt	s1,a5,246c <main+0x1408>
    24a0:	000067b7          	lui	a5,0x6
    24a4:	b9c78793          	addi	a5,a5,-1124 # 5b9c <game>
    24a8:	01778733          	add	a4,a5,s7
    24ac:	01475783          	lhu	a5,20(a4)
    24b0:	fff78793          	addi	a5,a5,-1
    24b4:	01079793          	slli	a5,a5,0x10
    24b8:	0107d793          	srli	a5,a5,0x10
    24bc:	00f71a23          	sh	a5,20(a4)
    24c0:	e60782e3          	beqz	a5,2324 <main+0x12c0>
    24c4:	06412783          	lw	a5,100(sp)
    24c8:	e4078ee3          	beqz	a5,2324 <main+0x12c0>
    24cc:	001c0c13          	addi	s8,s8,1
    24d0:	d41ff06f          	j	2210 <main+0x11ac>
    24d4:	fff88893          	addi	a7,a7,-1 # fffe1fff <__freertos_irq_stack_top+0xfffc940f>
    24d8:	01089893          	slli	a7,a7,0x10
    24dc:	0108d893          	srli	a7,a7,0x10
    24e0:	02088063          	beqz	a7,2500 <main+0x149c>
    24e4:	064a8a93          	addi	s5,s5,100
    24e8:	00100d93          	li	s11,1
    24ec:	00100b13          	li	s6,1
    24f0:	e35ff06f          	j	2324 <main+0x12c0>
    24f4:	0003d7b7          	lui	a5,0x3d
    24f8:	f697cae3          	blt	a5,s1,246c <main+0x1408>
    24fc:	fa5ff06f          	j	24a0 <main+0x143c>
    2500:	02812683          	lw	a3,40(sp)
    2504:	0b400713          	li	a4,180
    2508:	44ca8a93          	addi	s5,s5,1100
    250c:	0286a783          	lw	a5,40(a3)
    2510:	02e69f23          	sh	a4,62(a3)
    2514:	00100d93          	li	s11,1
    2518:	00178793          	addi	a5,a5,1 # 3d001 <__freertos_irq_stack_top+0x24411>
    251c:	02f6a423          	sw	a5,40(a3)
    2520:	00100b13          	li	s6,1
    2524:	e01ff06f          	j	2324 <main+0x12c0>
    2528:	00100b13          	li	s6,1
    252c:	0002f7b7          	lui	a5,0x2f
    2530:	fc97c2e3          	blt	a5,s1,24f4 <main+0x1490>
    2534:	000067b7          	lui	a5,0x6
    2538:	b9c78793          	addi	a5,a5,-1124 # 5b9c <game>
    253c:	01778733          	add	a4,a5,s7
    2540:	01475783          	lhu	a5,20(a4)
    2544:	fff78793          	addi	a5,a5,-1
    2548:	01079793          	slli	a5,a5,0x10
    254c:	0107d793          	srli	a5,a5,0x10
    2550:	00f71a23          	sh	a5,20(a4)
    2554:	dc0788e3          	beqz	a5,2324 <main+0x12c0>
    2558:	001c0c13          	addi	s8,s8,1
    255c:	cb5ff06f          	j	2210 <main+0x11ac>
    2560:	000067b7          	lui	a5,0x6
    2564:	b9c78793          	addi	a5,a5,-1124 # 5b9c <game>
    2568:	01778733          	add	a4,a5,s7
    256c:	01d74783          	lbu	a5,29(a4)
    2570:	f0079ce3          	bnez	a5,2488 <main+0x1424>
    2574:	02812603          	lw	a2,40(sp)
    2578:	00100693          	li	a3,1
    257c:	00d70ea3          	sb	a3,29(a4)
    2580:	01862783          	lw	a5,24(a2)
    2584:	00aa8a93          	addi	s5,s5,10
    2588:	00178793          	addi	a5,a5,1
    258c:	00f62c23          	sw	a5,24(a2)
    2590:	000407b7          	lui	a5,0x40
    2594:	5f97e663          	bltu	a5,s9,2b80 <main+0x1b1c>
    2598:	ffffe7b7          	lui	a5,0xffffe
    259c:	f8f4d6e3          	bge	s1,a5,2528 <main+0x14c4>
    25a0:	ffff07b7          	lui	a5,0xffff0
    25a4:	00100b13          	li	s6,1
    25a8:	ecf4c2e3          	blt	s1,a5,246c <main+0x1408>
    25ac:	ef5ff06f          	j	24a0 <main+0x143c>
    25b0:	0167d703          	lhu	a4,22(a5) # ffff0016 <__freertos_irq_stack_top+0xfffd7426>
    25b4:	01e00693          	li	a3,30
    25b8:	c8d71ee3          	bne	a4,a3,2254 <main+0x11f0>
    25bc:	00c7a703          	lw	a4,12(a5)
    25c0:	0087a683          	lw	a3,8(a5)
    25c4:	40e00733          	neg	a4,a4
    25c8:	40d006b3          	neg	a3,a3
    25cc:	00d7a423          	sw	a3,8(a5)
    25d0:	00e7a623          	sw	a4,12(a5)
    25d4:	c81ff06f          	j	2254 <main+0x11f0>
    25d8:	05812603          	lw	a2,88(sp)
    25dc:	000d0313          	mv	t1,s10
    25e0:	000a0f13          	mv	t5,s4
    25e4:	000a8813          	mv	a6,s5
    25e8:	000d8e13          	mv	t3,s11
    25ec:	00098a13          	mv	s4,s3
    25f0:	08412c83          	lw	s9,132(sp)
    25f4:	08812b83          	lw	s7,136(sp)
    25f8:	08c12903          	lw	s2,140(sp)
    25fc:	09012483          	lw	s1,144(sp)
    2600:	09412d03          	lw	s10,148(sp)
    2604:	09812c03          	lw	s8,152(sp)
    2608:	09c12983          	lw	s3,156(sp)
    260c:	0a012d83          	lw	s11,160(sp)
    2610:	0a412a83          	lw	s5,164(sp)
    2614:	160606e3          	beqz	a2,2f80 <main+0x1f1c>
    2618:	02812783          	lw	a5,40(sp)
    261c:	02579b23          	sh	t0,54(a5)
    2620:	000e0663          	beqz	t3,262c <main+0x15c8>
    2624:	02812783          	lw	a5,40(sp)
    2628:	03179e23          	sh	a7,60(a5)
    262c:	280b0063          	beqz	s6,28ac <main+0x1848>
    2630:	0107aa23          	sw	a6,20(a5)
    2634:	000f0463          	beqz	t5,263c <main+0x15d8>
    2638:	03479c23          	sh	s4,56(a5)
    263c:	02812783          	lw	a5,40(sp)
    2640:	02679a23          	sh	t1,52(a5)
    2644:	02812683          	lw	a3,40(sp)
    2648:	f8b0c7b7          	lui	a5,0xf8b0c
    264c:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3408>
    2650:	00c6a703          	lw	a4,12(a3)
    2654:	415787b3          	sub	a5,a5,s5
    2658:	00170713          	addi	a4,a4,1
    265c:	00e6a623          	sw	a4,12(a3)
    2660:	f8b0c6b7          	lui	a3,0xf8b0c
    2664:	ff86a703          	lw	a4,-8(a3) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3408>
    2668:	01412583          	lw	a1,20(sp)
    266c:	ff86a683          	lw	a3,-8(a3)
    2670:	40870733          	sub	a4,a4,s0
    2674:	00e58733          	add	a4,a1,a4
    2678:	00e12a23          	sw	a4,20(sp)
    267c:	01c12703          	lw	a4,28(sp)
    2680:	02812603          	lw	a2,40(sp)
    2684:	01370733          	add	a4,a4,s3
    2688:	00e12e23          	sw	a4,28(sp)
    268c:	02012703          	lw	a4,32(sp)
    2690:	04264603          	lbu	a2,66(a2)
    2694:	00f707b3          	add	a5,a4,a5
    2698:	02f12023          	sw	a5,32(sp)
    269c:	0d760ee3          	beq	a2,s7,2f78 <main+0x1f14>
    26a0:	03c12a03          	lw	s4,60(sp)
    26a4:	03812623          	sw	s8,44(sp)
    26a8:	04812783          	lw	a5,72(sp)
    26ac:	00068a93          	mv	s5,a3
    26b0:	00012c23          	sw	zero,24(sp)
    26b4:	3e07a023          	sw	zero,992(a5)
    26b8:	00000d13          	li	s10,0
    26bc:	02012a23          	sw	zero,52(sp)
    26c0:	02012c23          	sw	zero,56(sp)
    26c4:	0d810513          	addi	a0,sp,216
    26c8:	169010ef          	jal	ra,4030 <service_frame>
    26cc:	02812783          	lw	a5,40(sp)
    26d0:	00c7a783          	lw	a5,12(a5)
    26d4:	092784e3          	beq	a5,s2,2f5c <main+0x1ef8>
    26d8:	10c12783          	lw	a5,268(sp)
    26dc:	060798e3          	bnez	a5,2f4c <main+0x1ee8>
    26e0:	0ec12783          	lw	a5,236(sp)
    26e4:	5a078863          	beqz	a5,2c94 <main+0x1c30>
    26e8:	0e812983          	lw	s3,232(sp)
    26ec:	0019c993          	xori	s3,s3,1
    26f0:	07412783          	lw	a5,116(sp)
    26f4:	00899b93          	slli	s7,s3,0x8
    26f8:	11312423          	sw	s3,264(sp)
    26fc:	017787b3          	add	a5,a5,s7
    2700:	10078713          	addi	a4,a5,256
    2704:	0007a023          	sw	zero,0(a5)
    2708:	00478793          	addi	a5,a5,4
    270c:	fee79ce3          	bne	a5,a4,2704 <main+0x16a0>
    2710:	03000793          	li	a5,48
    2714:	02f987b3          	mul	a5,s3,a5
    2718:	f8b0c737          	lui	a4,0xf8b0c
    271c:	ff872703          	lw	a4,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3408>
    2720:	04e12023          	sw	a4,64(sp)
    2724:	04812703          	lw	a4,72(sp)
    2728:	00f707b3          	add	a5,a4,a5
    272c:	3907a903          	lw	s2,912(a5)
    2730:	3887ad83          	lw	s11,904(a5)
    2734:	05212823          	sw	s2,80(sp)
    2738:	5a0d82e3          	beqz	s11,34dc <main+0x2478>
    273c:	5a0900e3          	beqz	s2,34dc <main+0x2478>
    2740:	02812683          	lw	a3,40(sp)
    2744:	000017b7          	lui	a5,0x1
    2748:	83078793          	addi	a5,a5,-2000 # 830 <CUSTOM2+0x7d5>
    274c:	0346d703          	lhu	a4,52(a3)
    2750:	02070713          	addi	a4,a4,32
    2754:	58e7e4e3          	bltu	a5,a4,34dc <main+0x2478>
    2758:	03c6d703          	lhu	a4,60(a3)
    275c:	00000793          	li	a5,0
    2760:	02070863          	beqz	a4,2790 <main+0x172c>
    2764:	004007b7          	lui	a5,0x400
    2768:	1c078793          	addi	a5,a5,448 # 4001c0 <__freertos_irq_stack_top+0x3e75d0>
    276c:	00f92023          	sw	a5,0(s2)
    2770:	00ff07b7          	lui	a5,0xff0
    2774:	00178793          	addi	a5,a5,1 # ff0001 <__freertos_irq_stack_top+0xfd7411>
    2778:	00f92223          	sw	a5,4(s2)
    277c:	ff0007b7          	lui	a5,0xff000
    2780:	00178793          	addi	a5,a5,1 # ff000001 <__freertos_irq_stack_top+0xfefe7411>
    2784:	00f92623          	sw	a5,12(s2)
    2788:	04412783          	lw	a5,68(sp)
    278c:	00092423          	sw	zero,8(s2)
    2790:	00016837          	lui	a6,0x16
    2794:	00010e37          	lui	t3,0x10
    2798:	b9c80813          	addi	a6,a6,-1124 # 15b9c <game_runtime.c.84adc005+0xd67a>
    279c:	00000e93          	li	t4,0
    27a0:	00100093          	li	ra,1
    27a4:	3bf00393          	li	t2,959
    27a8:	2cf00293          	li	t0,719
    27ac:	fffe0e13          	addi	t3,t3,-1 # ffff <game_runtime.c.84adc005+0x7add>
    27b0:	00ff0fb7          	lui	t6,0xff0
    27b4:	0a40006f          	j	2858 <main+0x17f4>
    27b8:	40875713          	srai	a4,a4,0x8
    27bc:	00561893          	slli	a7,a2,0x5
    27c0:	000066b7          	lui	a3,0x6
    27c4:	011d88b3          	add	a7,s11,a7
    27c8:	b9c68693          	addi	a3,a3,-1124 # 5b9c <game>
    27cc:	0088d303          	lhu	t1,8(a7)
    27d0:	00a686b3          	add	a3,a3,a0
    27d4:	0046a683          	lw	a3,4(a3)
    27d8:	00135f13          	srli	t5,t1,0x1
    27dc:	41e70733          	sub	a4,a4,t5
    27e0:	7c06c063          	bltz	a3,2fa0 <main+0x1f3c>
    27e4:	4086d693          	srai	a3,a3,0x8
    27e8:	00e30333          	add	t1,t1,a4
    27ec:	06605263          	blez	t1,2850 <main+0x17ec>
    27f0:	00a8d883          	lhu	a7,10(a7)
    27f4:	0018d313          	srli	t1,a7,0x1
    27f8:	406686b3          	sub	a3,a3,t1
    27fc:	00d888b3          	add	a7,a7,a3
    2800:	05105863          	blez	a7,2850 <main+0x17ec>
    2804:	04e3c663          	blt	t2,a4,2850 <main+0x17ec>
    2808:	04d2c463          	blt	t0,a3,2850 <main+0x17ec>
    280c:	000068b7          	lui	a7,0x6
    2810:	b9c88893          	addi	a7,a7,-1124 # 5b9c <game>
    2814:	00a88533          	add	a0,a7,a0
    2818:	01052883          	lw	a7,16(a0)
    281c:	01c77733          	and	a4,a4,t3
    2820:	00479513          	slli	a0,a5,0x4
    2824:	00b89893          	slli	a7,a7,0xb
    2828:	01069693          	slli	a3,a3,0x10
    282c:	00a90533          	add	a0,s2,a0
    2830:	00b8e5b3          	or	a1,a7,a1
    2834:	00d76733          	or	a4,a4,a3
    2838:	01f66633          	or	a2,a2,t6
    283c:	00f52423          	sw	a5,8(a0)
    2840:	00e52023          	sw	a4,0(a0)
    2844:	00c52223          	sw	a2,4(a0)
    2848:	00b52623          	sw	a1,12(a0)
    284c:	00178793          	addi	a5,a5,1
    2850:	001e8e93          	addi	t4,t4,1
    2854:	00280813          	addi	a6,a6,2
    2858:	02812703          	lw	a4,40(sp)
    285c:	03475703          	lhu	a4,52(a4)
    2860:	74eefc63          	bgeu	t4,a4,2fb8 <main+0x1f54>
    2864:	00085583          	lhu	a1,0(a6)
    2868:	00006737          	lui	a4,0x6
    286c:	b9c70713          	addi	a4,a4,-1124 # 5b9c <game>
    2870:	00559513          	slli	a0,a1,0x5
    2874:	00a70733          	add	a4,a4,a0
    2878:	01a74683          	lbu	a3,26(a4)
    287c:	72168a63          	beq	a3,ra,2fb0 <main+0x1f4c>
    2880:	01b74603          	lbu	a2,27(a4)
    2884:	00260613          	addi	a2,a2,2
    2888:	00006737          	lui	a4,0x6
    288c:	b9c70713          	addi	a4,a4,-1124 # 5b9c <game>
    2890:	00a70733          	add	a4,a4,a0
    2894:	00072703          	lw	a4,0(a4)
    2898:	f20750e3          	bgez	a4,27b8 <main+0x1754>
    289c:	fff74713          	not	a4,a4
    28a0:	00875713          	srli	a4,a4,0x8
    28a4:	fff74713          	not	a4,a4
    28a8:	f15ff06f          	j	27bc <main+0x1758>
    28ac:	d80f08e3          	beqz	t5,263c <main+0x15d8>
    28b0:	02812783          	lw	a5,40(sp)
    28b4:	03479c23          	sh	s4,56(a5)
    28b8:	d85ff06f          	j	263c <main+0x15d8>
    28bc:	fff78793          	addi	a5,a5,-1
    28c0:	01079793          	slli	a5,a5,0x10
    28c4:	0107d793          	srli	a5,a5,0x10
    28c8:	00006eb7          	lui	t4,0x6
    28cc:	00678633          	add	a2,a5,t1
    28d0:	b9ce8513          	addi	a0,t4,-1124 # 5b9c <game>
    28d4:	00161613          	slli	a2,a2,0x1
    28d8:	00c50633          	add	a2,a0,a2
    28dc:	00065e03          	lhu	t3,0(a2)
    28e0:	05412603          	lw	a2,84(sp)
    28e4:	000e8f93          	mv	t6,t4
    28e8:	005e1513          	slli	a0,t3,0x5
    28ec:	00c70633          	add	a2,a4,a2
    28f0:	b9ce8e93          	addi	t4,t4,-1124
    28f4:	00161613          	slli	a2,a2,0x1
    28f8:	00ae8533          	add	a0,t4,a0
    28fc:	00170e93          	addi	t4,a4,1
    2900:	b9cf8713          	addi	a4,t6,-1124 # fefb9c <__freertos_irq_stack_top+0xfd6fac>
    2904:	00c70733          	add	a4,a4,a2
    2908:	01e71023          	sh	t5,0(a4)
    290c:	010e9713          	slli	a4,t4,0x10
    2910:	01c69023          	sh	t3,0(a3)
    2914:	01051c23          	sh	a6,24(a0)
    2918:	00058f23          	sb	zero,30(a1)
    291c:	00a88893          	addi	a7,a7,10
    2920:	01075713          	srli	a4,a4,0x10
    2924:	00100613          	li	a2,1
    2928:	f58ff06f          	j	2080 <main+0x101c>
    292c:	000027b7          	lui	a5,0x2
    2930:	90078713          	addi	a4,a5,-1792 # 1900 <main+0x89c>
    2934:	01577463          	bgeu	a4,s5,293c <main+0x18d8>
    2938:	00070a93          	mv	s5,a4
    293c:	06400793          	li	a5,100
    2940:	00faf463          	bgeu	s5,a5,2948 <main+0x18e4>
    2944:	06400a93          	li	s5,100
    2948:	01e00b13          	li	s6,30
    294c:	036a7b33          	remu	s6,s4,s6
    2950:	080b1063          	bnez	s6,29d0 <main+0x196c>
    2954:	06400813          	li	a6,100
    2958:	030ad833          	divu	a6,s5,a6
    295c:	05512c23          	sw	s5,88(sp)
    2960:	0f100893          	li	a7,241
    2964:	000a0a93          	mv	s5,s4
    2968:	00098a13          	mv	s4,s3
    296c:	00048993          	mv	s3,s1
    2970:	00080493          	mv	s1,a6
    2974:	02812803          	lw	a6,40(sp)
    2978:	00400713          	li	a4,4
    297c:	06000693          	li	a3,96
    2980:	00482783          	lw	a5,4(a6)
    2984:	04000593          	li	a1,64
    2988:	00000513          	li	a0,0
    298c:	00d79613          	slli	a2,a5,0xd
    2990:	00c7c7b3          	xor	a5,a5,a2
    2994:	0117d613          	srli	a2,a5,0x11
    2998:	00c7c7b3          	xor	a5,a5,a2
    299c:	00579613          	slli	a2,a5,0x5
    29a0:	00c7c7b3          	xor	a5,a5,a2
    29a4:	00f82223          	sw	a5,4(a6)
    29a8:	0317f7b3          	remu	a5,a5,a7
    29ac:	001b0b13          	addi	s6,s6,1
    29b0:	16878613          	addi	a2,a5,360
    29b4:	360010ef          	jal	ra,3d14 <emit.constprop.0>
    29b8:	0f100893          	li	a7,241
    29bc:	fa9b1ce3          	bne	s6,s1,2974 <main+0x1910>
    29c0:	00098493          	mv	s1,s3
    29c4:	000a0993          	mv	s3,s4
    29c8:	000a8a13          	mv	s4,s5
    29cc:	05812a83          	lw	s5,88(sp)
    29d0:	03c00b13          	li	s6,60
    29d4:	036a7b33          	remu	s6,s4,s6
    29d8:	060b1c63          	bnez	s6,2a50 <main+0x19ec>
    29dc:	00700793          	li	a5,7
    29e0:	02fa87b3          	mul	a5,s5,a5
    29e4:	06400693          	li	a3,100
    29e8:	05412c23          	sw	s4,88(sp)
    29ec:	07512023          	sw	s5,96(sp)
    29f0:	00048a13          	mv	s4,s1
    29f4:	00098a93          	mv	s5,s3
    29f8:	03000893          	li	a7,48
    29fc:	00090993          	mv	s3,s2
    2a00:	02d7d7b3          	divu	a5,a5,a3
    2a04:	fff78813          	addi	a6,a5,-1
    2a08:	00078493          	mv	s1,a5
    2a0c:	00080913          	mv	s2,a6
    2a10:	031b05b3          	mul	a1,s6,a7
    2a14:	00300713          	li	a4,3
    2a18:	07000693          	li	a3,112
    2a1c:	1e000613          	li	a2,480
    2a20:	00100513          	li	a0,1
    2a24:	001b0b13          	addi	s6,s6,1
    2a28:	0325d5b3          	divu	a1,a1,s2
    2a2c:	02858593          	addi	a1,a1,40
    2a30:	2e4010ef          	jal	ra,3d14 <emit.constprop.0>
    2a34:	03000893          	li	a7,48
    2a38:	fc9b1ce3          	bne	s6,s1,2a10 <main+0x19ac>
    2a3c:	00098913          	mv	s2,s3
    2a40:	000a0493          	mv	s1,s4
    2a44:	000a8993          	mv	s3,s5
    2a48:	05812a03          	lw	s4,88(sp)
    2a4c:	06012a83          	lw	s5,96(sp)
    2a50:	05a00813          	li	a6,90
    2a54:	030a7833          	remu	a6,s4,a6
    2a58:	08081863          	bnez	a6,2ae8 <main+0x1a84>
    2a5c:	004a9893          	slli	a7,s5,0x4
    2a60:	06400793          	li	a5,100
    2a64:	02f8d8b3          	divu	a7,a7,a5
    2a68:	02812703          	lw	a4,40(sp)
    2a6c:	05412c23          	sw	s4,88(sp)
    2a70:	07512023          	sw	s5,96(sp)
    2a74:	00472783          	lw	a5,4(a4)
    2a78:	00048a13          	mv	s4,s1
    2a7c:	00098a93          	mv	s5,s3
    2a80:	00d79693          	slli	a3,a5,0xd
    2a84:	00d7c7b3          	xor	a5,a5,a3
    2a88:	0117d693          	srli	a3,a5,0x11
    2a8c:	00d7c7b3          	xor	a5,a5,a3
    2a90:	00579693          	slli	a3,a5,0x5
    2a94:	00d7c7b3          	xor	a5,a5,a3
    2a98:	00090993          	mv	s3,s2
    2a9c:	00f72223          	sw	a5,4(a4)
    2aa0:	0ff7fb13          	zext.b	s6,a5
    2aa4:	00080493          	mv	s1,a6
    2aa8:	00088913          	mv	s2,a7
    2aac:	00849593          	slli	a1,s1,0x8
    2ab0:	0325d5b3          	divu	a1,a1,s2
    2ab4:	00148493          	addi	s1,s1,1
    2ab8:	00200713          	li	a4,2
    2abc:	0a000693          	li	a3,160
    2ac0:	1e000613          	li	a2,480
    2ac4:	00200513          	li	a0,2
    2ac8:	016585b3          	add	a1,a1,s6
    2acc:	248010ef          	jal	ra,3d14 <emit.constprop.0>
    2ad0:	fc991ee3          	bne	s2,s1,2aac <main+0x1a48>
    2ad4:	00098913          	mv	s2,s3
    2ad8:	000a0493          	mv	s1,s4
    2adc:	000a8993          	mv	s3,s5
    2ae0:	05812a03          	lw	s4,88(sp)
    2ae4:	06012a83          	lw	s5,96(sp)
    2ae8:	00600793          	li	a5,6
    2aec:	02fa77b3          	remu	a5,s4,a5
    2af0:	e4079e63          	bnez	a5,214c <main+0x10e8>
    2af4:	06400693          	li	a3,100
    2af8:	02dadab3          	divu	s5,s5,a3
    2afc:	00500693          	li	a3,5
    2b00:	02da0b33          	mul	s6,s4,a3
    2b04:	00078a13          	mv	s4,a5
    2b08:	008a1593          	slli	a1,s4,0x8
    2b0c:	00300713          	li	a4,3
    2b10:	001a0a13          	addi	s4,s4,1
    2b14:	09000693          	li	a3,144
    2b18:	1e000613          	li	a2,480
    2b1c:	00300513          	li	a0,3
    2b20:	0355d5b3          	divu	a1,a1,s5
    2b24:	016585b3          	add	a1,a1,s6
    2b28:	1ec010ef          	jal	ra,3d14 <emit.constprop.0>
    2b2c:	fd5a1ee3          	bne	s4,s5,2b08 <main+0x1aa4>
    2b30:	e1cff06f          	j	214c <main+0x10e8>
    2b34:	00000793          	li	a5,0
    2b38:	00000993          	li	s3,0
    2b3c:	b25ff06f          	j	2660 <main+0x15fc>
    2b40:	000b9a63          	bnez	s7,2b54 <main+0x1af0>
    2b44:	02812783          	lw	a5,40(sp)
    2b48:	0437c703          	lbu	a4,67(a5)
    2b4c:	00100793          	li	a5,1
    2b50:	c6f71063          	bne	a4,a5,1fb0 <main+0xf4c>
    2b54:	f8b0c737          	lui	a4,0xf8b0c
    2b58:	ff872783          	lw	a5,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3408>
    2b5c:	ff872703          	lw	a4,-8(a4)
    2b60:	01412703          	lw	a4,20(sp)
    2b64:	408787b3          	sub	a5,a5,s0
    2b68:	fffd0d13          	addi	s10,s10,-1
    2b6c:	00f707b3          	add	a5,a4,a5
    2b70:	00f12a23          	sw	a5,20(sp)
    2b74:	180d06e3          	beqz	s10,3500 <main+0x249c>
    2b78:	00000993          	li	s3,0
    2b7c:	b88ff06f          	j	1f04 <main+0xea0>
    2b80:	000107b7          	lui	a5,0x10
    2b84:	00f907b3          	add	a5,s2,a5
    2b88:	0005c737          	lui	a4,0x5c
    2b8c:	00100b13          	li	s6,1
    2b90:	8cf76ee3          	bltu	a4,a5,246c <main+0x1408>
    2b94:	8d1ff06f          	j	2464 <main+0x1400>
    2b98:	b20b06e3          	beqz	s6,26c4 <main+0x1660>
    2b9c:	04412b03          	lw	s6,68(sp)
    2ba0:	b0cff06f          	j	1eac <main+0xe48>
    2ba4:	00800513          	li	a0,8
    2ba8:	464010ef          	jal	ra,400c <stop>
    2bac:	00700513          	li	a0,7
    2bb0:	45c010ef          	jal	ra,400c <stop>
    2bb4:	00600513          	li	a0,6
    2bb8:	454010ef          	jal	ra,400c <stop>
    2bbc:	03c12a03          	lw	s4,60(sp)
    2bc0:	0006a783          	lw	a5,0(a3)
    2bc4:	0446d583          	lhu	a1,68(a3)
    2bc8:	0466c603          	lbu	a2,70(a3)
    2bcc:	03812623          	sw	s8,44(sp)
    2bd0:	00000713          	li	a4,0
    2bd4:	000066b7          	lui	a3,0x6
    2bd8:	b9c68693          	addi	a3,a3,-1124 # 5b9c <game>
    2bdc:	00e686b3          	add	a3,a3,a4
    2be0:	00068023          	sb	zero,0(a3)
    2be4:	08012683          	lw	a3,128(sp)
    2be8:	00170713          	addi	a4,a4,1 # 5c001 <__freertos_irq_stack_top+0x43411>
    2bec:	fed714e3          	bne	a4,a3,2bd4 <main+0x1b70>
    2bf0:	02812703          	lw	a4,40(sp)
    2bf4:	00f72023          	sw	a5,0(a4)
    2bf8:	00079463          	bnez	a5,2c00 <main+0x1b9c>
    2bfc:	00100793          	li	a5,1
    2c00:	02812703          	lw	a4,40(sp)
    2c04:	fff00693          	li	a3,-1
    2c08:	00f72223          	sw	a5,4(a4)
    2c0c:	000017b7          	lui	a5,0x1
    2c10:	80078793          	addi	a5,a5,-2048 # 800 <CUSTOM2+0x7a5>
    2c14:	02f71b23          	sh	a5,54(a4)
    2c18:	000177b7          	lui	a5,0x17
    2c1c:	b9c78713          	addi	a4,a5,-1124 # 16b9c <game_runtime.c.84adc005+0xe67a>
    2c20:	7ff00793          	li	a5,2047
    2c24:	00f71023          	sh	a5,0(a4)
    2c28:	fff78793          	addi	a5,a5,-1
    2c2c:	00270713          	addi	a4,a4,2
    2c30:	fed79ae3          	bne	a5,a3,2c24 <main+0x1bc0>
    2c34:	02812503          	lw	a0,40(sp)
    2c38:	f8b0c737          	lui	a4,0xf8b0c
    2c3c:	ff872783          	lw	a5,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3408>
    2c40:	ff872683          	lw	a3,-8(a4)
    2c44:	0001e737          	lui	a4,0x1e
    2c48:	02e52623          	sw	a4,44(a0)
    2c4c:	00024737          	lui	a4,0x24
    2c50:	02e52823          	sw	a4,48(a0)
    2c54:	30300713          	li	a4,771
    2c58:	04e51023          	sh	a4,64(a0)
    2c5c:	02800713          	li	a4,40
    2c60:	02e51e23          	sh	a4,60(a0)
    2c64:	01412703          	lw	a4,20(sp)
    2c68:	408787b3          	sub	a5,a5,s0
    2c6c:	01b52823          	sw	s11,16(a0)
    2c70:	00f707b3          	add	a5,a4,a5
    2c74:	04b51223          	sh	a1,68(a0)
    2c78:	04c50323          	sb	a2,70(a0)
    2c7c:	00f12a23          	sw	a5,20(sp)
    2c80:	a29ff06f          	j	26a8 <main+0x1644>
    2c84:	00c007b7          	lui	a5,0xc00
    2c88:	00100713          	li	a4,1
    2c8c:	00e7a823          	sw	a4,16(a5) # c00010 <__freertos_irq_stack_top+0xbe7420>
    2c90:	accff06f          	j	1f5c <main+0xef8>
    2c94:	10412983          	lw	s3,260(sp)
    2c98:	0019f993          	andi	s3,s3,1
    2c9c:	a55ff06f          	j	26f0 <main+0x168c>
    2ca0:	fff00793          	li	a5,-1
    2ca4:	00fb2023          	sw	a5,0(s6)
    2ca8:	01fa7793          	andi	a5,s4,31
    2cac:	01d79a63          	bne	a5,t4,2cc0 <main+0x1c5c>
    2cb0:	0d810513          	addi	a0,sp,216
    2cb4:	37c010ef          	jal	ra,4030 <service_frame>
    2cb8:	00100313          	li	t1,1
    2cbc:	01f00e93          	li	t4,31
    2cc0:	001a0a13          	addi	s4,s4,1
    2cc4:	008b0b13          	addi	s6,s6,8
    2cc8:	01090913          	addi	s2,s2,16
    2ccc:	149a0ee3          	beq	s4,s1,3628 <main+0x25c4>
    2cd0:	000a0863          	beqz	s4,2ce0 <main+0x1c7c>
    2cd4:	00892703          	lw	a4,8(s2)
    2cd8:	ff892783          	lw	a5,-8(s2)
    2cdc:	08f762e3          	bltu	a4,a5,3560 <main+0x24fc>
    2ce0:	00495783          	lhu	a5,4(s2)
    2ce4:	06012703          	lw	a4,96(sp)
    2ce8:	06e7fce3          	bgeu	a5,a4,3560 <main+0x24fc>
    2cec:	00794383          	lbu	t2,7(s2)
    2cf0:	067368e3          	bltu	t1,t2,3560 <main+0x24fc>
    2cf4:	00579693          	slli	a3,a5,0x5
    2cf8:	00dd86b3          	add	a3,s11,a3
    2cfc:	06fee6e3          	bltu	t4,a5,3568 <main+0x2504>
    2d00:	00f317b3          	sll	a5,t1,a5
    2d04:	0137f733          	and	a4,a5,s3
    2d08:	060702e3          	beqz	a4,356c <main+0x2508>
    2d0c:	0086d583          	lhu	a1,8(a3)
    2d10:	00a6d703          	lhu	a4,10(a3)
    2d14:	00091783          	lh	a5,0(s2)
    2d18:	00291f83          	lh	t6,2(s2)
    2d1c:	00078513          	mv	a0,a5
    2d20:	0007d463          	bgez	a5,2d28 <main+0x1cc4>
    2d24:	00000513          	li	a0,0
    2d28:	00f587b3          	add	a5,a1,a5
    2d2c:	50000593          	li	a1,1280
    2d30:	00f5d463          	bge	a1,a5,2d38 <main+0x1cd4>
    2d34:	50000793          	li	a5,1280
    2d38:	f6f554e3          	bge	a0,a5,2ca0 <main+0x1c3c>
    2d3c:	000f8593          	mv	a1,t6
    2d40:	000fd463          	bgez	t6,2d48 <main+0x1ce4>
    2d44:	00000593          	li	a1,0
    2d48:	01f70733          	add	a4,a4,t6
    2d4c:	2d000f93          	li	t6,720
    2d50:	00efd463          	bge	t6,a4,2d58 <main+0x1cf4>
    2d54:	2d000713          	li	a4,720
    2d58:	f4e5d4e3          	bge	a1,a4,2ca0 <main+0x1c3c>
    2d5c:	40b700b3          	sub	ra,a4,a1
    2d60:	40a782b3          	sub	t0,a5,a0
    2d64:	02128fb3          	mul	t6,t0,ra
    2d68:	021292b3          	mulh	t0,t0,ra
    2d6c:	01fc0fb3          	add	t6,s8,t6
    2d70:	018fb0b3          	sltu	ra,t6,s8
    2d74:	000f8c13          	mv	s8,t6
    2d78:	005c82b3          	add	t0,s9,t0
    2d7c:	00508cb3          	add	s9,ra,t0
    2d80:	0a0380e3          	beqz	t2,3620 <main+0x25bc>
    2d84:	00694f83          	lbu	t6,6(s2)
    2d88:	00e6c683          	lbu	a3,14(a3)
    2d8c:	0026f693          	andi	a3,a3,2
    2d90:	00068463          	beqz	a3,2d98 <main+0x1d34>
    2d94:	f00f86e3          	beqz	t6,2ca0 <main+0x1c3c>
    2d98:	00655513          	srli	a0,a0,0x6
    2d9c:	0065d593          	srli	a1,a1,0x6
    2da0:	fff78793          	addi	a5,a5,-1
    2da4:	fff70713          	addi	a4,a4,-1 # 23fff <__freertos_irq_stack_top+0xb40f>
    2da8:	0067d693          	srli	a3,a5,0x6
    2dac:	00675f93          	srli	t6,a4,0x6
    2db0:	40a307b3          	sub	a5,t1,a0
    2db4:	40b302b3          	sub	t0,t1,a1
    2db8:	01f282b3          	add	t0,t0,t6
    2dbc:	00d787b3          	add	a5,a5,a3
    2dc0:	02578733          	mul	a4,a5,t0
    2dc4:	01069093          	slli	ra,a3,0x10
    2dc8:	010f9393          	slli	t2,t6,0x10
    2dcc:	00a0e0b3          	or	ra,ra,a0
    2dd0:	00b3e3b3          	or	t2,t2,a1
    2dd4:	001b2023          	sw	ra,0(s6)
    2dd8:	007b2223          	sw	t2,4(s6)
    2ddc:	0257b7b3          	mulhu	a5,a5,t0
    2de0:	00ea8733          	add	a4,s5,a4
    2de4:	015732b3          	sltu	t0,a4,s5
    2de8:	00070a93          	mv	s5,a4
    2dec:	00fb87b3          	add	a5,s7,a5
    2df0:	00f28bb3          	add	s7,t0,a5
    2df4:	000b9663          	bnez	s7,2e00 <main+0x1d9c>
    2df8:	000087b7          	lui	a5,0x8
    2dfc:	7ce7f863          	bgeu	a5,a4,35cc <main+0x2568>
    2e00:	03012983          	lw	s3,48(sp)
    2e04:	03000793          	li	a5,48
    2e08:	04812703          	lw	a4,72(sp)
    2e0c:	02f987b3          	mul	a5,s3,a5
    2e10:	05012583          	lw	a1,80(sp)
    2e14:	00048613          	mv	a2,s1
    2e18:	000d8513          	mv	a0,s11
    2e1c:	03c12b83          	lw	s7,60(sp)
    2e20:	00040a93          	mv	s5,s0
    2e24:	00f707b3          	add	a5,a4,a5
    2e28:	3a078323          	sb	zero,934(a5) # 83a6 <game_visual.c.c3b531ef+0x6c2>
    2e2c:	4f9000ef          	jal	ra,3b24 <work_size>
    2e30:	00050793          	mv	a5,a0
    2e34:	03000713          	li	a4,48
    2e38:	02e989b3          	mul	s3,s3,a4
    2e3c:	f8b0c637          	lui	a2,0xf8b0c
    2e40:	ff862683          	lw	a3,-8(a2) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3408>
    2e44:	05812503          	lw	a0,88(sp)
    2e48:	04812583          	lw	a1,72(sp)
    2e4c:	02812703          	lw	a4,40(sp)
    2e50:	40a686b3          	sub	a3,a3,a0
    2e54:	01412503          	lw	a0,20(sp)
    2e58:	00c72903          	lw	s2,12(a4)
    2e5c:	01758733          	add	a4,a1,s7
    2e60:	013589b3          	add	s3,a1,s3
    2e64:	18d72c23          	sw	a3,408(a4)
    2e68:	3a09a683          	lw	a3,928(s3) # 8003a0 <__freertos_irq_stack_top+0x7e77b0>
    2e6c:	0aa72c23          	sw	a0,184(a4)
    2e70:	01c12503          	lw	a0,28(sp)
    2e74:	0ad72823          	sw	a3,176(a4)
    2e78:	02012683          	lw	a3,32(sp)
    2e7c:	0aa72e23          	sw	a0,188(a4)
    2e80:	05c12503          	lw	a0,92(sp)
    2e84:	0b272223          	sw	s2,164(a4)
    2e88:	0a972623          	sw	s1,172(a4)
    2e8c:	0af72a23          	sw	a5,180(a4)
    2e90:	0cd72023          	sw	a3,192(a4)
    2e94:	ff862683          	lw	a3,-8(a2)
    2e98:	0ca72c23          	sw	a0,216(a4)
    2e9c:	04012503          	lw	a0,64(sp)
    2ea0:	3305a603          	lw	a2,816(a1)
    2ea4:	40a686b3          	sub	a3,a3,a0
    2ea8:	0cd72223          	sw	a3,196(a4)
    2eac:	04060863          	beqz	a2,2efc <main+0x1e98>
    2eb0:	3345a503          	lw	a0,820(a1)
    2eb4:	3385a683          	lw	a3,824(a1)
    2eb8:	33c5a703          	lw	a4,828(a1)
    2ebc:	02a78633          	mul	a2,a5,a0
    2ec0:	00e68733          	add	a4,a3,a4
    2ec4:	00d735b3          	sltu	a1,a4,a3
    2ec8:	02a7b7b3          	mulhu	a5,a5,a0
    2ecc:	0ff60693          	addi	a3,a2,255
    2ed0:	00c6b633          	sltu	a2,a3,a2
    2ed4:	0086d693          	srli	a3,a3,0x8
    2ed8:	00f60633          	add	a2,a2,a5
    2edc:	01861793          	slli	a5,a2,0x18
    2ee0:	00d7e6b3          	or	a3,a5,a3
    2ee4:	00e687b3          	add	a5,a3,a4
    2ee8:	00865613          	srli	a2,a2,0x8
    2eec:	00d7b733          	sltu	a4,a5,a3
    2ef0:	00b606b3          	add	a3,a2,a1
    2ef4:	00d70733          	add	a4,a4,a3
    2ef8:	00070463          	beqz	a4,2f00 <main+0x1e9c>
    2efc:	fff00793          	li	a5,-1
    2f00:	04812703          	lw	a4,72(sp)
    2f04:	01770bb3          	add	s7,a4,s7
    2f08:	02812703          	lw	a4,40(sp)
    2f0c:	0cfbaa23          	sw	a5,212(s7)
    2f10:	f8b0c7b7          	lui	a5,0xf8b0c
    2f14:	04274a03          	lbu	s4,66(a4)
    2f18:	04374483          	lbu	s1,67(a4)
    2f1c:	ff87a703          	lw	a4,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3408>
    2f20:	0ff0000f          	fence
    2f24:	0000500f          	.word	0x0000500f
    2f28:	0ff0000f          	fence
    2f2c:	ff87a783          	lw	a5,-8(a5)
    2f30:	00100693          	li	a3,1
    2f34:	10d12623          	sw	a3,268(sp)
    2f38:	40e787b3          	sub	a5,a5,a4
    2f3c:	18fbae23          	sw	a5,412(s7)
    2f40:	02012023          	sw	zero,32(sp)
    2f44:	00012e23          	sw	zero,28(sp)
    2f48:	00012a23          	sw	zero,20(sp)
    2f4c:	0d810513          	addi	a0,sp,216
    2f50:	0e0010ef          	jal	ra,4030 <service_frame>
    2f54:	000a8993          	mv	s3,s5
    2f58:	e9dfe06f          	j	1df4 <main+0xd90>
    2f5c:	02812783          	lw	a5,40(sp)
    2f60:	0427c783          	lbu	a5,66(a5)
    2f64:	f7479a63          	bne	a5,s4,26d8 <main+0x1674>
    2f68:	02812783          	lw	a5,40(sp)
    2f6c:	0437c783          	lbu	a5,67(a5)
    2f70:	f6979463          	bne	a5,s1,26d8 <main+0x1674>
    2f74:	fd9ff06f          	j	2f4c <main+0x1ee8>
    2f78:	fffd0d13          	addi	s10,s10,-1
    2f7c:	bf9ff06f          	j	2b74 <main+0x1b10>
    2f80:	560e0a63          	beqz	t3,34f4 <main+0x2490>
    2f84:	02812783          	lw	a5,40(sp)
    2f88:	03179e23          	sh	a7,60(a5)
    2f8c:	540b0c63          	beqz	s6,34e4 <main+0x2480>
    2f90:	0107aa23          	sw	a6,20(a5)
    2f94:	ea0f0863          	beqz	t5,2644 <main+0x15e0>
    2f98:	03479c23          	sh	s4,56(a5)
    2f9c:	ea8ff06f          	j	2644 <main+0x15e0>
    2fa0:	fff6c693          	not	a3,a3
    2fa4:	0086d693          	srli	a3,a3,0x8
    2fa8:	fff6c693          	not	a3,a3
    2fac:	83dff06f          	j	27e8 <main+0x1784>
    2fb0:	00600613          	li	a2,6
    2fb4:	8d5ff06f          	j	2888 <main+0x1824>
    2fb8:	02812683          	lw	a3,40(sp)
    2fbc:	0436c703          	lbu	a4,67(a3)
    2fc0:	08071663          	bnez	a4,304c <main+0x1fe8>
    2fc4:	0466c703          	lbu	a4,70(a3)
    2fc8:	00071c63          	bnez	a4,2fe0 <main+0x1f7c>
    2fcc:	0386d703          	lhu	a4,56(a3)
    2fd0:	00070863          	beqz	a4,2fe0 <main+0x1f7c>
    2fd4:	00c6a703          	lw	a4,12(a3)
    2fd8:	00477713          	andi	a4,a4,4
    2fdc:	06071863          	bnez	a4,304c <main+0x1fe8>
    2fe0:	02812703          	lw	a4,40(sp)
    2fe4:	00479613          	slli	a2,a5,0x4
    2fe8:	00c90633          	add	a2,s2,a2
    2fec:	02c72703          	lw	a4,44(a4)
    2ff0:	40875693          	srai	a3,a4,0x8
    2ff4:	00075863          	bgez	a4,3004 <main+0x1fa0>
    2ff8:	fff74713          	not	a4,a4
    2ffc:	00875713          	srli	a4,a4,0x8
    3000:	fff74693          	not	a3,a4
    3004:	02812703          	lw	a4,40(sp)
    3008:	ff068693          	addi	a3,a3,-16
    300c:	03072703          	lw	a4,48(a4)
    3010:	4a074e63          	bltz	a4,34cc <main+0x2468>
    3014:	40875713          	srai	a4,a4,0x8
    3018:	ff070713          	addi	a4,a4,-16
    301c:	01069693          	slli	a3,a3,0x10
    3020:	01071713          	slli	a4,a4,0x10
    3024:	0106d693          	srli	a3,a3,0x10
    3028:	00d76733          	or	a4,a4,a3
    302c:	00e62023          	sw	a4,0(a2)
    3030:	00ff0737          	lui	a4,0xff0
    3034:	00e62223          	sw	a4,4(a2)
    3038:	ff000737          	lui	a4,0xff000
    303c:	00270713          	addi	a4,a4,2 # ff000002 <__freertos_irq_stack_top+0xfefe7412>
    3040:	00f62423          	sw	a5,8(a2)
    3044:	00e62623          	sw	a4,12(a2)
    3048:	00178793          	addi	a5,a5,1
    304c:	00ff0537          	lui	a0,0xff0
    3050:	ff000637          	lui	a2,0xff000
    3054:	00479713          	slli	a4,a5,0x4
    3058:	00e90733          	add	a4,s2,a4
    305c:	00360693          	addi	a3,a2,3 # ff000003 <__freertos_irq_stack_top+0xfefe7413>
    3060:	01550593          	addi	a1,a0,21 # ff0015 <__freertos_irq_stack_top+0xfd7425>
    3064:	3c000813          	li	a6,960
    3068:	01072023          	sw	a6,0(a4)
    306c:	00f72423          	sw	a5,8(a4)
    3070:	00d72623          	sw	a3,12(a4)
    3074:	00b72223          	sw	a1,4(a4)
    3078:	00178793          	addi	a5,a5,1
    307c:	00000693          	li	a3,0
    3080:	01800893          	li	a7,24
    3084:	00280837          	lui	a6,0x280
    3088:	00750513          	addi	a0,a0,7
    308c:	01060613          	addi	a2,a2,16
    3090:	02c0006f          	j	30bc <main+0x2058>
    3094:	03168733          	mul	a4,a3,a7
    3098:	00c68e33          	add	t3,a3,a2
    309c:	00f32423          	sw	a5,8(t1) # 8008 <game_visual.c.c3b531ef+0x324>
    30a0:	00a32223          	sw	a0,4(t1)
    30a4:	01c32623          	sw	t3,12(t1)
    30a8:	00058793          	mv	a5,a1
    30ac:	00168693          	addi	a3,a3,1
    30b0:	3e870713          	addi	a4,a4,1000
    30b4:	01076733          	or	a4,a4,a6
    30b8:	00e32023          	sw	a4,0(t1)
    30bc:	02812703          	lw	a4,40(sp)
    30c0:	00178593          	addi	a1,a5,1
    30c4:	04074e03          	lbu	t3,64(a4)
    30c8:	00479713          	slli	a4,a5,0x4
    30cc:	01270333          	add	t1,a4,s2
    30d0:	fdc6e2e3          	bltu	a3,t3,3094 <main+0x2030>
    30d4:	00ff08b7          	lui	a7,0xff0
    30d8:	ff000837          	lui	a6,0xff000
    30dc:	00000613          	li	a2,0
    30e0:	01800e13          	li	t3,24
    30e4:	00500337          	lui	t1,0x500
    30e8:	00888893          	addi	a7,a7,8 # ff0008 <__freertos_irq_stack_top+0xfd7418>
    30ec:	02080813          	addi	a6,a6,32 # ff000020 <__freertos_irq_stack_top+0xfefe7430>
    30f0:	0340006f          	j	3124 <main+0x20c0>
    30f4:	03c606b3          	mul	a3,a2,t3
    30f8:	01060eb3          	add	t4,a2,a6
    30fc:	00f52423          	sw	a5,8(a0)
    3100:	00459713          	slli	a4,a1,0x4
    3104:	00058793          	mv	a5,a1
    3108:	01152223          	sw	a7,4(a0)
    310c:	01d52623          	sw	t4,12(a0)
    3110:	00158593          	addi	a1,a1,1
    3114:	00160613          	addi	a2,a2,1
    3118:	3e868693          	addi	a3,a3,1000
    311c:	0066e6b3          	or	a3,a3,t1
    3120:	00d52023          	sw	a3,0(a0)
    3124:	02812683          	lw	a3,40(sp)
    3128:	00e90533          	add	a0,s2,a4
    312c:	0416c683          	lbu	a3,65(a3)
    3130:	fcd662e3          	bltu	a2,a3,30f4 <main+0x2090>
    3134:	02812683          	lw	a3,40(sp)
    3138:	000f4f37          	lui	t5,0xf4
    313c:	00010eb7          	lui	t4,0x10
    3140:	0186a583          	lw	a1,24(a3)
    3144:	0146a503          	lw	a0,20(a3)
    3148:	03c6d603          	lhu	a2,60(a3)
    314c:	0cb12223          	sw	a1,196(sp)
    3150:	010005b7          	lui	a1,0x1000
    3154:	ff0006b7          	lui	a3,0xff000
    3158:	fd058593          	addi	a1,a1,-48 # ffffd0 <__freertos_irq_stack_top+0xfe73e0>
    315c:	0ca12023          	sw	a0,192(sp)
    3160:	0cc12423          	sw	a2,200(sp)
    3164:	0c010293          	addi	t0,sp,192
    3168:	00880fb7          	lui	t6,0x880
    316c:	03068513          	addi	a0,a3,48 # ff000030 <__freertos_irq_stack_top+0xfefe7440>
    3170:	00b785b3          	add	a1,a5,a1
    3174:	240f0f13          	addi	t5,t5,576 # f4240 <__freertos_irq_stack_top+0xdb650>
    3178:	00018a37          	lui	s4,0x18
    317c:	fffe8e93          	addi	t4,t4,-1 # ffff <game_runtime.c.84adc005+0x7add>
    3180:	00ff04b7          	lui	s1,0xff0
    3184:	00a00093          	li	ra,10
    3188:	44800b13          	li	s6,1096
    318c:	00280c37          	lui	s8,0x280
    3190:	04268c93          	addi	s9,a3,66
    3194:	0002a803          	lw	a6,0(t0)
    3198:	00a58e33          	add	t3,a1,a0
    319c:	00050393          	mv	t2,a0
    31a0:	03e87833          	remu	a6,a6,t5
    31a4:	3e800313          	li	t1,1000
    31a8:	6a0a0893          	addi	a7,s4,1696 # 186a0 <_end+0xab8>
    31ac:	004e1613          	slli	a2,t3,0x4
    31b0:	01260633          	add	a2,a2,s2
    31b4:	01f366b3          	or	a3,t1,t6
    31b8:	00d62023          	sw	a3,0(a2)
    31bc:	01c62423          	sw	t3,8(a2)
    31c0:	00762623          	sw	t2,12(a2)
    31c4:	01030313          	addi	t1,t1,16 # 500010 <__freertos_irq_stack_top+0x4e7420>
    31c8:	001e0e13          	addi	t3,t3,1
    31cc:	00138393          	addi	t2,t2,1 # 40001 <__freertos_irq_stack_top+0x27411>
    31d0:	031856b3          	divu	a3,a6,a7
    31d4:	00968693          	addi	a3,a3,9
    31d8:	01d6f6b3          	and	a3,a3,t4
    31dc:	0096e6b3          	or	a3,a3,s1
    31e0:	00d62223          	sw	a3,4(a2)
    31e4:	03187833          	remu	a6,a6,a7
    31e8:	0218d8b3          	divu	a7,a7,ra
    31ec:	fd6310e3          	bne	t1,s6,31ac <main+0x2148>
    31f0:	00650513          	addi	a0,a0,6
    31f4:	00428293          	addi	t0,t0,4
    31f8:	018f8fb3          	add	t6,t6,s8
    31fc:	f9951ce3          	bne	a0,s9,3194 <main+0x2130>
    3200:	02812603          	lw	a2,40(sp)
    3204:	01278493          	addi	s1,a5,18
    3208:	04264683          	lbu	a3,66(a2)
    320c:	34069263          	bnez	a3,3550 <main+0x24ec>
    3210:	04364603          	lbu	a2,67(a2)
    3214:	00100693          	li	a3,1
    3218:	2ed60e63          	beq	a2,a3,3514 <main+0x24b0>
    321c:	00449793          	slli	a5,s1,0x4
    3220:	01400737          	lui	a4,0x1400
    3224:	00f907b3          	add	a5,s2,a5
    3228:	3e870713          	addi	a4,a4,1000 # 14003e8 <__freertos_irq_stack_top+0x13e77f8>
    322c:	00e7a023          	sw	a4,0(a5)
    3230:	00ff0737          	lui	a4,0xff0
    3234:	01670713          	addi	a4,a4,22 # ff0016 <__freertos_irq_stack_top+0xfd7426>
    3238:	00e7a223          	sw	a4,4(a5)
    323c:	ff000737          	lui	a4,0xff000
    3240:	06170713          	addi	a4,a4,97 # ff000061 <__freertos_irq_stack_top+0xfefe7471>
    3244:	0097a423          	sw	s1,8(a5)
    3248:	00e7a623          	sw	a4,12(a5)
    324c:	00148493          	addi	s1,s1,1 # ff0001 <__freertos_irq_stack_top+0xfd7411>
    3250:	2804c663          	bltz	s1,34dc <main+0x2478>
    3254:	02812783          	lw	a5,40(sp)
    3258:	04812603          	lw	a2,72(sp)
    325c:	0347d703          	lhu	a4,52(a5)
    3260:	0447d683          	lhu	a3,68(a5)
    3264:	017607b3          	add	a5,a2,s7
    3268:	18e7a423          	sw	a4,392(a5)
    326c:	18d7a623          	sw	a3,396(a5)
    3270:	000017b7          	lui	a5,0x1
    3274:	34e62a23          	sw	a4,852(a2)
    3278:	87278793          	addi	a5,a5,-1934 # 872 <CUSTOM2+0x817>
    327c:	2697c063          	blt	a5,s1,34dc <main+0x2478>
    3280:	409787b3          	sub	a5,a5,s1
    3284:	04100693          	li	a3,65
    3288:	24f6fa63          	bgeu	a3,a5,34dc <main+0x2478>
    328c:	00060793          	mv	a5,a2
    3290:	3587a683          	lw	a3,856(a5)
    3294:	3487a503          	lw	a0,840(a5)
    3298:	35c7a783          	lw	a5,860(a5)
    329c:	34c62583          	lw	a1,844(a2)
    32a0:	35062603          	lw	a2,848(a2)
    32a4:	0cf12a23          	sw	a5,212(sp)
    32a8:	02412783          	lw	a5,36(sp)
    32ac:	0ce12623          	sw	a4,204(sp)
    32b0:	0cd12823          	sw	a3,208(sp)
    32b4:	24478313          	addi	t1,a5,580
    32b8:	000107b7          	lui	a5,0x10
    32bc:	0ca12023          	sw	a0,192(sp)
    32c0:	0cb12223          	sw	a1,196(sp)
    32c4:	0cc12423          	sw	a2,200(sp)
    32c8:	0c010693          	addi	a3,sp,192
    32cc:	01a00713          	li	a4,26
    32d0:	3e800093          	li	ra,1000
    32d4:	0ff00293          	li	t0,255
    32d8:	fe000fb7          	lui	t6,0xfe000
    32dc:	00a00f13          	li	t5,10
    32e0:	00900393          	li	t2,9
    32e4:	fff78b13          	addi	s6,a5,-1 # ffff <game_runtime.c.84adc005+0x7add>
    32e8:	02000c13          	li	s8,32
    32ec:	00032603          	lw	a2,0(t1)
    32f0:	00449593          	slli	a1,s1,0x4
    32f4:	0006a503          	lw	a0,0(a3)
    32f8:	00b907b3          	add	a5,s2,a1
    32fc:	01f48833          	add	a6,s1,t6
    3300:	0097a423          	sw	s1,8(a5)
    3304:	00179023          	sh	ra,0(a5)
    3308:	00c79123          	sh	a2,2(a5)
    330c:	00e79223          	sh	a4,4(a5)
    3310:	00579323          	sh	t0,6(a5)
    3314:	0107a623          	sw	a6,12(a5)
    3318:	00148493          	addi	s1,s1,1
    331c:	0b410793          	addi	a5,sp,180
    3320:	00000893          	li	a7,0
    3324:	03e57e33          	remu	t3,a0,t5
    3328:	00050813          	mv	a6,a0
    332c:	00178793          	addi	a5,a5,1
    3330:	00188893          	addi	a7,a7,1
    3334:	ffc78fa3          	sb	t3,-1(a5)
    3338:	03e55533          	divu	a0,a0,t5
    333c:	ff03e4e3          	bltu	t2,a6,3324 <main+0x22c0>
    3340:	01058793          	addi	a5,a1,16
    3344:	01660613          	addi	a2,a2,22
    3348:	012787b3          	add	a5,a5,s2
    334c:	00088813          	mv	a6,a7
    3350:	00048513          	mv	a0,s1
    3354:	3e800593          	li	a1,1000
    3358:	01061613          	slli	a2,a2,0x10
    335c:	fff80813          	addi	a6,a6,-1
    3360:	0b410e13          	addi	t3,sp,180
    3364:	010e0e33          	add	t3,t3,a6
    3368:	000e4e03          	lbu	t3,0(t3)
    336c:	0165feb3          	and	t4,a1,s6
    3370:	01f50a33          	add	s4,a0,t6
    3374:	009e0e13          	addi	t3,t3,9
    3378:	00ceeeb3          	or	t4,t4,a2
    337c:	01058593          	addi	a1,a1,16
    3380:	00a7a423          	sw	a0,8(a5)
    3384:	01d7a023          	sw	t4,0(a5)
    3388:	01c79223          	sh	t3,4(a5)
    338c:	00579323          	sh	t0,6(a5)
    3390:	0147a623          	sw	s4,12(a5)
    3394:	01059593          	slli	a1,a1,0x10
    3398:	00150513          	addi	a0,a0,1
    339c:	0105d593          	srli	a1,a1,0x10
    33a0:	01078793          	addi	a5,a5,16
    33a4:	fa081ce3          	bnez	a6,335c <main+0x22f8>
    33a8:	00170713          	addi	a4,a4,1
    33ac:	01071713          	slli	a4,a4,0x10
    33b0:	01075713          	srli	a4,a4,0x10
    33b4:	011484b3          	add	s1,s1,a7
    33b8:	00430313          	addi	t1,t1,4
    33bc:	00468693          	addi	a3,a3,4
    33c0:	f38716e3          	bne	a4,s8,32ec <main+0x2288>
    33c4:	1004cc63          	bltz	s1,34dc <main+0x2478>
    33c8:	03000793          	li	a5,48
    33cc:	02f987b3          	mul	a5,s3,a5
    33d0:	f8b0c637          	lui	a2,0xf8b0c
    33d4:	ff862703          	lw	a4,-8(a2) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3408>
    33d8:	04812503          	lw	a0,72(sp)
    33dc:	04012583          	lw	a1,64(sp)
    33e0:	017506b3          	add	a3,a0,s7
    33e4:	40b705b3          	sub	a1,a4,a1
    33e8:	18b6a823          	sw	a1,400(a3)
    33ec:	0a06a423          	sw	zero,168(a3)
    33f0:	00f507b3          	add	a5,a0,a5
    33f4:	3897aa23          	sw	s1,916(a5)
    33f8:	ff862603          	lw	a2,-8(a2)
    33fc:	38c7a583          	lw	a1,908(a5)
    3400:	3a07a023          	sw	zero,928(a5)
    3404:	40e60733          	sub	a4,a2,a4
    3408:	04c12c23          	sw	a2,88(sp)
    340c:	06b12023          	sw	a1,96(sp)
    3410:	18e6aa23          	sw	a4,404(a3)
    3414:	3987ac83          	lw	s9,920(a5)
    3418:	39c7ac03          	lw	s8,924(a5)
    341c:	12048e63          	beqz	s1,3558 <main+0x24f4>
    3420:	140c8063          	beqz	s9,3560 <main+0x24fc>
    3424:	120c0e63          	beqz	s8,3560 <main+0x24fc>
    3428:	000017b7          	lui	a5,0x1
    342c:	87278793          	addi	a5,a5,-1934 # 872 <CUSTOM2+0x817>
    3430:	1297e863          	bltu	a5,s1,3560 <main+0x24fc>
    3434:	00000a13          	li	s4,0
    3438:	f81086b7          	lui	a3,0xf8108
    343c:	01f00713          	li	a4,31
    3440:	0f000b13          	li	s6,240
    3444:	002a1793          	slli	a5,s4,0x2
    3448:	00f687b3          	add	a5,a3,a5
    344c:	0007a023          	sw	zero,0(a5)
    3450:	01fa7793          	andi	a5,s4,31
    3454:	00e79a63          	bne	a5,a4,3468 <main+0x2404>
    3458:	0d810513          	addi	a0,sp,216
    345c:	3d5000ef          	jal	ra,4030 <service_frame>
    3460:	01f00713          	li	a4,31
    3464:	f81086b7          	lui	a3,0xf8108
    3468:	001a0a13          	addi	s4,s4,1
    346c:	fd6a1ce3          	bne	s4,s6,3444 <main+0x23e0>
    3470:	f8108837          	lui	a6,0xf8108
    3474:	000e1a37          	lui	s4,0xe1
    3478:	00000b13          	li	s6,0
    347c:	00000f13          	li	t5,0
    3480:	00000893          	li	a7,0
    3484:	3c080813          	addi	a6,a6,960 # f81083c0 <__freertos_irq_stack_top+0xf80ef7d0>
    3488:	00000e13          	li	t3,0
    348c:	00000613          	li	a2,0
    3490:	000a8413          	mv	s0,s5
    3494:	03312823          	sw	s3,48(sp)
    3498:	07912223          	sw	s9,100(sp)
    349c:	07812423          	sw	s8,104(sp)
    34a0:	000b0c93          	mv	s9,s6
    34a4:	000a0c13          	mv	s8,s4
    34a8:	03712e23          	sw	s7,60(sp)
    34ac:	00100313          	li	t1,1
    34b0:	01f00e93          	li	t4,31
    34b4:	000f0993          	mv	s3,t5
    34b8:	000e0a93          	mv	s5,t3
    34bc:	00088a13          	mv	s4,a7
    34c0:	00080b13          	mv	s6,a6
    34c4:	00060b93          	mv	s7,a2
    34c8:	805ff06f          	j	2ccc <main+0x1c68>
    34cc:	fff74713          	not	a4,a4
    34d0:	00875713          	srli	a4,a4,0x8
    34d4:	fff74713          	not	a4,a4
    34d8:	b41ff06f          	j	3018 <main+0x1fb4>
    34dc:	00d00513          	li	a0,13
    34e0:	32d000ef          	jal	ra,400c <stop>
    34e4:	960f0063          	beqz	t5,2644 <main+0x15e0>
    34e8:	02812783          	lw	a5,40(sp)
    34ec:	03479c23          	sh	s4,56(a5)
    34f0:	954ff06f          	j	2644 <main+0x15e0>
    34f4:	fe0b08e3          	beqz	s6,34e4 <main+0x2480>
    34f8:	02812783          	lw	a5,40(sp)
    34fc:	a95ff06f          	j	2f90 <main+0x1f2c>
    3500:	03c12a03          	lw	s4,60(sp)
    3504:	000c8a93          	mv	s5,s9
    3508:	03812623          	sw	s8,44(sp)
    350c:	00012c23          	sw	zero,24(sp)
    3510:	9b4ff06f          	j	26c4 <main+0x1660>
    3514:	01400693          	li	a3,20
    3518:	00ff0637          	lui	a2,0xff0
    351c:	12070713          	addi	a4,a4,288
    3520:	00e90733          	add	a4,s2,a4
    3524:	00c6e6b3          	or	a3,a3,a2
    3528:	00d72223          	sw	a3,4(a4)
    352c:	00280637          	lui	a2,0x280
    3530:	ff0006b7          	lui	a3,0xff000
    3534:	44c60613          	addi	a2,a2,1100 # 28044c <__freertos_irq_stack_top+0x26785c>
    3538:	06068693          	addi	a3,a3,96 # ff000060 <__freertos_irq_stack_top+0xfefe7470>
    353c:	00972423          	sw	s1,8(a4)
    3540:	00c72023          	sw	a2,0(a4)
    3544:	00d72623          	sw	a3,12(a4)
    3548:	01378493          	addi	s1,a5,19
    354c:	cd1ff06f          	j	321c <main+0x21b8>
    3550:	01300693          	li	a3,19
    3554:	fc5ff06f          	j	3518 <main+0x24b4>
    3558:	000c8463          	beqz	s9,3560 <main+0x24fc>
    355c:	ec0c1ce3          	bnez	s8,3434 <main+0x23d0>
    3560:	00e00513          	li	a0,14
    3564:	2a9000ef          	jal	ra,400c <stop>
    3568:	00000793          	li	a5,0
    356c:	0086d583          	lhu	a1,8(a3)
    3570:	fe0588e3          	beqz	a1,3560 <main+0x24fc>
    3574:	00a6d703          	lhu	a4,10(a3)
    3578:	fe0704e3          	beqz	a4,3560 <main+0x24fc>
    357c:	00e6c503          	lbu	a0,14(a3)
    3580:	00300613          	li	a2,3
    3584:	fca66ee3          	bltu	a2,a0,3560 <main+0x24fc>
    3588:	0006a503          	lw	a0,0(a3)
    358c:	07f57513          	andi	a0,a0,127
    3590:	fc0518e3          	bnez	a0,3560 <main+0x24fc>
    3594:	0046a503          	lw	a0,4(a3)
    3598:	00f57f93          	andi	t6,a0,15
    359c:	fc0f92e3          	bnez	t6,3560 <main+0x24fc>
    35a0:	00159f93          	slli	t6,a1,0x1
    35a4:	fbf56ee3          	bltu	a0,t6,3560 <main+0x24fc>
    35a8:	0146a503          	lw	a0,20(a3)
    35ac:	fa051ae3          	bnez	a0,3560 <main+0x24fc>
    35b0:	0186a503          	lw	a0,24(a3)
    35b4:	fa0516e3          	bnez	a0,3560 <main+0x24fc>
    35b8:	01c6a503          	lw	a0,28(a3)
    35bc:	fa0512e3          	bnez	a0,3560 <main+0x24fc>
    35c0:	00f9e9b3          	or	s3,s3,a5
    35c4:	f50ff06f          	j	2d14 <main+0x1cb0>
    35c8:	00158593          	addi	a1,a1,1
    35cc:	02bfec63          	bltu	t6,a1,3604 <main+0x25a0>
    35d0:	05000793          	li	a5,80
    35d4:	02f587b3          	mul	a5,a1,a5
    35d8:	f8108637          	lui	a2,0xf8108
    35dc:	00050713          	mv	a4,a0
    35e0:	00c787b3          	add	a5,a5,a2
    35e4:	fee6e2e3          	bltu	a3,a4,35c8 <main+0x2564>
    35e8:	00271613          	slli	a2,a4,0x2
    35ec:	00f60633          	add	a2,a2,a5
    35f0:	00062803          	lw	a6,0(a2) # f8108000 <__freertos_irq_stack_top+0xf80ef410>
    35f4:	00170713          	addi	a4,a4,1
    35f8:	00180813          	addi	a6,a6,1
    35fc:	01062023          	sw	a6,0(a2)
    3600:	fe5ff06f          	j	35e4 <main+0x2580>
    3604:	01fa7793          	andi	a5,s4,31
    3608:	ebd79c63          	bne	a5,t4,2cc0 <main+0x1c5c>
    360c:	0d810513          	addi	a0,sp,216
    3610:	221000ef          	jal	ra,4030 <service_frame>
    3614:	01f00e93          	li	t4,31
    3618:	00100313          	li	t1,1
    361c:	ea4ff06f          	j	2cc0 <main+0x1c5c>
    3620:	00f6cf83          	lbu	t6,15(a3)
    3624:	f64ff06f          	j	2d88 <main+0x1d24>
    3628:	000c0a13          	mv	s4,s8
    362c:	000c8b13          	mv	s6,s9
    3630:	03012983          	lw	s3,48(sp)
    3634:	06812c03          	lw	s8,104(sp)
    3638:	06412c83          	lw	s9,100(sp)
    363c:	03c12b83          	lw	s7,60(sp)
    3640:	00040a93          	mv	s5,s0
    3644:	00000d93          	li	s11,0
    3648:	00000913          	li	s2,0
    364c:	f81088b7          	lui	a7,0xf8108
    3650:	01f00813          	li	a6,31
    3654:	0f000593          	li	a1,240
    3658:	00391713          	slli	a4,s2,0x3
    365c:	01970733          	add	a4,a4,s9
    3660:	00291793          	slli	a5,s2,0x2
    3664:	01b72023          	sw	s11,0(a4)
    3668:	011787b3          	add	a5,a5,a7
    366c:	0007a603          	lw	a2,0(a5)
    3670:	01f97693          	andi	a3,s2,31
    3674:	00c72223          	sw	a2,4(a4)
    3678:	01b7a023          	sw	s11,0(a5)
    367c:	00cd8db3          	add	s11,s11,a2
    3680:	01069c63          	bne	a3,a6,3698 <main+0x2634>
    3684:	0d810513          	addi	a0,sp,216
    3688:	1a9000ef          	jal	ra,4030 <service_frame>
    368c:	0f000593          	li	a1,240
    3690:	01f00813          	li	a6,31
    3694:	f81088b7          	lui	a7,0xf8108
    3698:	00190913          	addi	s2,s2,1
    369c:	fab91ee3          	bne	s2,a1,3658 <main+0x25f4>
    36a0:	f8108937          	lui	s2,0xf8108
    36a4:	00010637          	lui	a2,0x10
    36a8:	00000c93          	li	s9,0
    36ac:	3c490913          	addi	s2,s2,964 # f81083c4 <__freertos_irq_stack_top+0xf80ef7d4>
    36b0:	fff00313          	li	t1,-1
    36b4:	fff60613          	addi	a2,a2,-1 # ffff <game_runtime.c.84adc005+0x7add>
    36b8:	05000f13          	li	t5,80
    36bc:	f8108fb7          	lui	t6,0xf8108
    36c0:	069c8063          	beq	s9,s1,3720 <main+0x26bc>
    36c4:	ffc92783          	lw	a5,-4(s2)
    36c8:	01fcf513          	andi	a0,s9,31
    36cc:	08678863          	beq	a5,t1,375c <main+0x26f8>
    36d0:	00092683          	lw	a3,0(s2)
    36d4:	00c7f8b3          	and	a7,a5,a2
    36d8:	0107d813          	srli	a6,a5,0x10
    36dc:	00c6f5b3          	and	a1,a3,a2
    36e0:	0106d693          	srli	a3,a3,0x10
    36e4:	06b6ec63          	bltu	a3,a1,375c <main+0x26f8>
    36e8:	03e58733          	mul	a4,a1,t5
    36ec:	00088e13          	mv	t3,a7
    36f0:	01f70733          	add	a4,a4,t6
    36f4:	09c86c63          	bltu	a6,t3,378c <main+0x2728>
    36f8:	002e1e93          	slli	t4,t3,0x2
    36fc:	01d70eb3          	add	t4,a4,t4
    3700:	000ea783          	lw	a5,0(t4)
    3704:	001e0e13          	addi	t3,t3,1
    3708:	00178293          	addi	t0,a5,1
    370c:	00279793          	slli	a5,a5,0x2
    3710:	005ea023          	sw	t0,0(t4)
    3714:	00fc07b3          	add	a5,s8,a5
    3718:	0197a023          	sw	s9,0(a5)
    371c:	fd9ff06f          	j	36f4 <main+0x2690>
    3720:	03000713          	li	a4,48
    3724:	02e98733          	mul	a4,s3,a4
    3728:	04812683          	lw	a3,72(sp)
    372c:	000a0793          	mv	a5,s4
    3730:	00e68733          	add	a4,a3,a4
    3734:	3bb72023          	sw	s11,928(a4)
    3738:	000b0463          	beqz	s6,3740 <main+0x26dc>
    373c:	fff00793          	li	a5,-1
    3740:	03000713          	li	a4,48
    3744:	02e98733          	mul	a4,s3,a4
    3748:	04812683          	lw	a3,72(sp)
    374c:	00e68733          	add	a4,a3,a4
    3750:	00100693          	li	a3,1
    3754:	3ad70323          	sb	a3,934(a4)
    3758:	edcff06f          	j	2e34 <main+0x1dd0>
    375c:	01f00793          	li	a5,31
    3760:	02f51063          	bne	a0,a5,3780 <main+0x271c>
    3764:	0d810513          	addi	a0,sp,216
    3768:	0c9000ef          	jal	ra,4030 <service_frame>
    376c:	000107b7          	lui	a5,0x10
    3770:	fff00313          	li	t1,-1
    3774:	fff78613          	addi	a2,a5,-1 # ffff <game_runtime.c.84adc005+0x7add>
    3778:	05000f13          	li	t5,80
    377c:	f8108fb7          	lui	t6,0xf8108
    3780:	001c8c93          	addi	s9,s9,1
    3784:	00890913          	addi	s2,s2,8
    3788:	f39ff06f          	j	36c0 <main+0x265c>
    378c:	00158593          	addi	a1,a1,1
    3790:	f55ff06f          	j	36e4 <main+0x2680>

00003794 <now>:
    3794:	f8b0c7b7          	lui	a5,0xf8b0c
    3798:	ff87a503          	lw	a0,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3408>
    379c:	00008067          	ret

000037a0 <engine_fill_submit>:
    37a0:	00052303          	lw	t1,0(a0)
    37a4:	324748b7          	lui	a7,0x32474
    37a8:	34588893          	addi	a7,a7,837 # 32474345 <__freertos_irq_stack_top+0x3245b755>
    37ac:	09131e63          	bne	t1,a7,3848 <engine_fill_submit+0xa8>
    37b0:	00452303          	lw	t1,4(a0)
    37b4:	000508b7          	lui	a7,0x50
    37b8:	09131863          	bne	t1,a7,3848 <engine_fill_submit+0xa8>
    37bc:	00852883          	lw	a7,8(a0)
    37c0:	01100313          	li	t1,17
    37c4:	0118f893          	andi	a7,a7,17
    37c8:	08689063          	bne	a7,t1,3848 <engine_fill_submit+0xa8>
    37cc:	00c52883          	lw	a7,12(a0)
    37d0:	0028f893          	andi	a7,a7,2
    37d4:	06089e63          	bnez	a7,3850 <engine_fill_submit+0xb0>
    37d8:	00100893          	li	a7,1
    37dc:	01152823          	sw	a7,16(a0)
    37e0:	00052a23          	sw	zero,20(a0)
    37e4:	02052223          	sw	zero,36(a0)
    37e8:	04052c23          	sw	zero,88(a0)
    37ec:	04052e23          	sw	zero,92(a0)
    37f0:	06052423          	sw	zero,104(a0)
    37f4:	06052623          	sw	zero,108(a0)
    37f8:	00b52c23          	sw	a1,24(a0)
    37fc:	02e52423          	sw	a4,40(a0)
    3800:	04c52823          	sw	a2,80(a0)
    3804:	04d52a23          	sw	a3,84(a0)
    3808:	06052023          	sw	zero,96(a0)
    380c:	06052223          	sw	zero,100(a0)
    3810:	00c52e23          	sw	a2,28(a0)
    3814:	02d52023          	sw	a3,32(a0)
    3818:	02f52623          	sw	a5,44(a0)
    381c:	06052823          	sw	zero,112(a0)
    3820:	0ff00793          	li	a5,255
    3824:	06f52a23          	sw	a5,116(a0)
    3828:	06052c23          	sw	zero,120(a0)
    382c:	0ff0000f          	fence
    3830:	03152823          	sw	a7,48(a0)
    3834:	0ff0000f          	fence
    3838:	03452783          	lw	a5,52(a0)
    383c:	00000513          	li	a0,0
    3840:	00f82023          	sw	a5,0(a6)
    3844:	00008067          	ret
    3848:	ffd00513          	li	a0,-3
    384c:	00008067          	ret
    3850:	fff00513          	li	a0,-1
    3854:	00008067          	ret

00003858 <validate>:
    3858:	02e5c783          	lbu	a5,46(a1)
    385c:	00100713          	li	a4,1
    3860:	0cf76063          	bltu	a4,a5,3920 <validate+0xc8>
    3864:	02f5c683          	lbu	a3,47(a1)
    3868:	0ad76c63          	bltu	a4,a3,3920 <validate+0xc8>
    386c:	0a078863          	beqz	a5,391c <validate+0xc4>
    3870:	0045a683          	lw	a3,4(a1)
    3874:	0a068663          	beqz	a3,3920 <validate+0xc8>
    3878:	0085a703          	lw	a4,8(a1)
    387c:	00010837          	lui	a6,0x10
    3880:	ffe80893          	addi	a7,a6,-2 # fffe <game_runtime.c.84adc005+0x7adc>
    3884:	fff70713          	addi	a4,a4,-1
    3888:	08e8ec63          	bltu	a7,a4,3920 <validate+0xc8>
    388c:	0906fa63          	bgeu	a3,a6,3920 <validate+0xc8>
    3890:	00c5a883          	lw	a7,12(a1)
    3894:	0005a703          	lw	a4,0(a1)
    3898:	0105ae03          	lw	t3,16(a1)
    389c:	0185a303          	lw	t1,24(a1)
    38a0:	00e8e733          	or	a4,a7,a4
    38a4:	01c76733          	or	a4,a4,t3
    38a8:	00676733          	or	a4,a4,t1
    38ac:	00f77713          	andi	a4,a4,15
    38b0:	06071863          	bnez	a4,3920 <validate+0xc8>
    38b4:	00169693          	slli	a3,a3,0x1
    38b8:	06d8e463          	bltu	a7,a3,3920 <validate+0xc8>
    38bc:	0145a703          	lw	a4,20(a1)
    38c0:	06e86063          	bltu	a6,a4,3920 <validate+0xc8>
    38c4:	06079263          	bnez	a5,3928 <validate+0xd0>
    38c8:	0dc52683          	lw	a3,220(a0)
    38cc:	04000713          	li	a4,64
    38d0:	06e69863          	bne	a3,a4,3940 <validate+0xe8>
    38d4:	00462703          	lw	a4,4(a2)
    38d8:	06071863          	bnez	a4,3948 <validate+0xf0>
    38dc:	00052683          	lw	a3,0(a0)
    38e0:	32474737          	lui	a4,0x32474
    38e4:	34570713          	addi	a4,a4,837 # 32474345 <__freertos_irq_stack_top+0x3245b755>
    38e8:	04e69c63          	bne	a3,a4,3940 <validate+0xe8>
    38ec:	00452683          	lw	a3,4(a0)
    38f0:	00050737          	lui	a4,0x50
    38f4:	04e69663          	bne	a3,a4,3940 <validate+0xe8>
    38f8:	0017b793          	seqz	a5,a5
    38fc:	00852703          	lw	a4,8(a0)
    3900:	40f007b3          	neg	a5,a5
    3904:	f807f793          	andi	a5,a5,-128
    3908:	0e078793          	addi	a5,a5,224
    390c:	00e7f733          	and	a4,a5,a4
    3910:	00000513          	li	a0,0
    3914:	02f71663          	bne	a4,a5,3940 <validate+0xe8>
    3918:	00008067          	ret
    391c:	f4068ae3          	beqz	a3,3870 <validate+0x18>
    3920:	ffe00513          	li	a0,-2
    3924:	00008067          	ret
    3928:	0205a703          	lw	a4,32(a1)
    392c:	0245a683          	lw	a3,36(a1)
    3930:	00d76733          	or	a4,a4,a3
    3934:	00f77713          	andi	a4,a4,15
    3938:	f80708e3          	beqz	a4,38c8 <validate+0x70>
    393c:	fe5ff06f          	j	3920 <validate+0xc8>
    3940:	ffd00513          	li	a0,-3
    3944:	00008067          	ret
    3948:	fff00513          	li	a0,-1
    394c:	00008067          	ret

00003950 <platform_snapshot>:
    3950:	00100793          	li	a5,1
    3954:	02f52823          	sw	a5,48(a0)
    3958:	0ff0000f          	fence
    395c:	03852703          	lw	a4,56(a0)
    3960:	0f050693          	addi	a3,a0,240
    3964:	01058793          	addi	a5,a1,16
    3968:	00e5a423          	sw	a4,8(a1)
    396c:	03c52803          	lw	a6,60(a0)
    3970:	04052603          	lw	a2,64(a0)
    3974:	04452703          	lw	a4,68(a0)
    3978:	40b686b3          	sub	a3,a3,a1
    397c:	00c5a223          	sw	a2,4(a1)
    3980:	0105a023          	sw	a6,0(a1)
    3984:	00e5a623          	sw	a4,12(a1)
    3988:	09058613          	addi	a2,a1,144
    398c:	00f68733          	add	a4,a3,a5
    3990:	00072703          	lw	a4,0(a4) # 50000 <__freertos_irq_stack_top+0x37410>
    3994:	00478793          	addi	a5,a5,4
    3998:	fee7ae23          	sw	a4,-4(a5)
    399c:	fec798e3          	bne	a5,a2,398c <platform_snapshot+0x3c>
    39a0:	00008067          	ret

000039a4 <game_sweep>:
    39a4:	00050813          	mv	a6,a0
    39a8:	08a7de63          	bge	a5,a0,3a44 <game_sweep+0xa0>
    39ac:	00000513          	li	a0,0
    39b0:	40f008b3          	neg	a7,a5
    39b4:	08c7c663          	blt	a5,a2,3a40 <game_sweep+0x9c>
    39b8:	0ab7d063          	bge	a5,a1,3a58 <game_sweep+0xb4>
    39bc:	00000513          	li	a0,0
    39c0:	0ed7c663          	blt	a5,a3,3aac <game_sweep+0x108>
    39c4:	41060333          	sub	t1,a2,a6
    39c8:	40b68e33          	sub	t3,a3,a1
    39cc:	026308b3          	mul	a7,t1,t1
    39d0:	03ce0533          	mul	a0,t3,t3
    39d4:	00a888b3          	add	a7,a7,a0
    39d8:	02e70733          	mul	a4,a4,a4
    39dc:	02f787b3          	mul	a5,a5,a5
    39e0:	0a088263          	beqz	a7,3a84 <game_sweep+0xe0>
    39e4:	02680533          	mul	a0,a6,t1
    39e8:	03c58eb3          	mul	t4,a1,t3
    39ec:	01d50533          	add	a0,a0,t4
    39f0:	08055a63          	bgez	a0,3a84 <game_sweep+0xe0>
    39f4:	40a00533          	neg	a0,a0
    39f8:	0d155a63          	bge	a0,a7,3acc <game_sweep+0x128>
    39fc:	03c80833          	mul	a6,a6,t3
    3a00:	00100513          	li	a0,1
    3a04:	026585b3          	mul	a1,a1,t1
    3a08:	40b80833          	sub	a6,a6,a1
    3a0c:	030816b3          	mulh	a3,a6,a6
    3a10:	02f8a633          	mulhsu	a2,a7,a5
    3a14:	03080833          	mul	a6,a6,a6
    3a18:	031787b3          	mul	a5,a5,a7
    3a1c:	0ad66463          	bltu	a2,a3,3ac4 <game_sweep+0x120>
    3a20:	0ac68063          	beq	a3,a2,3ac0 <game_sweep+0x11c>
    3a24:	00151513          	slli	a0,a0,0x1
    3a28:	00100793          	li	a5,1
    3a2c:	02e8a633          	mulhsu	a2,a7,a4
    3a30:	03170733          	mul	a4,a4,a7
    3a34:	08d66063          	bltu	a2,a3,3ab4 <game_sweep+0x110>
    3a38:	06c68c63          	beq	a3,a2,3ab0 <game_sweep+0x10c>
    3a3c:	00f56533          	or	a0,a0,a5
    3a40:	00008067          	ret
    3a44:	40f008b3          	neg	a7,a5
    3a48:	f71558e3          	bge	a0,a7,39b8 <game_sweep+0x14>
    3a4c:	00000513          	li	a0,0
    3a50:	ff1648e3          	blt	a2,a7,3a40 <game_sweep+0x9c>
    3a54:	f6b7c4e3          	blt	a5,a1,39bc <game_sweep+0x18>
    3a58:	f715d6e3          	bge	a1,a7,39c4 <game_sweep+0x20>
    3a5c:	00000513          	li	a0,0
    3a60:	ff16c0e3          	blt	a3,a7,3a40 <game_sweep+0x9c>
    3a64:	41060333          	sub	t1,a2,a6
    3a68:	40b68e33          	sub	t3,a3,a1
    3a6c:	026308b3          	mul	a7,t1,t1
    3a70:	03ce0533          	mul	a0,t3,t3
    3a74:	00a888b3          	add	a7,a7,a0
    3a78:	02e70733          	mul	a4,a4,a4
    3a7c:	02f787b3          	mul	a5,a5,a5
    3a80:	f60892e3          	bnez	a7,39e4 <game_sweep+0x40>
    3a84:	02b585b3          	mul	a1,a1,a1
    3a88:	03080833          	mul	a6,a6,a6
    3a8c:	00b80833          	add	a6,a6,a1
    3a90:	0107b7b3          	sltu	a5,a5,a6
    3a94:	0017c793          	xori	a5,a5,1
    3a98:	01073833          	sltu	a6,a4,a6
    3a9c:	00179793          	slli	a5,a5,0x1
    3aa0:	00184813          	xori	a6,a6,1
    3aa4:	0107e533          	or	a0,a5,a6
    3aa8:	00008067          	ret
    3aac:	00008067          	ret
    3ab0:	f90776e3          	bgeu	a4,a6,3a3c <game_sweep+0x98>
    3ab4:	00000793          	li	a5,0
    3ab8:	00f56533          	or	a0,a0,a5
    3abc:	f85ff06f          	j	3a40 <game_sweep+0x9c>
    3ac0:	f707f2e3          	bgeu	a5,a6,3a24 <game_sweep+0x80>
    3ac4:	00000513          	li	a0,0
    3ac8:	f5dff06f          	j	3a24 <game_sweep+0x80>
    3acc:	02d686b3          	mul	a3,a3,a3
    3ad0:	02c60633          	mul	a2,a2,a2
    3ad4:	00d60633          	add	a2,a2,a3
    3ad8:	00c7b7b3          	sltu	a5,a5,a2
    3adc:	0017c793          	xori	a5,a5,1
    3ae0:	00c73633          	sltu	a2,a4,a2
    3ae4:	00179793          	slli	a5,a5,0x1
    3ae8:	00164613          	xori	a2,a2,1
    3aec:	00c7e533          	or	a0,a5,a2
    3af0:	00008067          	ret

00003af4 <_putchar_s>:
    3af4:	00054683          	lbu	a3,0(a0)
    3af8:	02068463          	beqz	a3,3b20 <_putchar_s+0x2c>
    3afc:	f8010737          	lui	a4,0xf8010
    3b00:	00150513          	addi	a0,a0,1
    3b04:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff7414>
    3b08:	0107d793          	srli	a5,a5,0x10
    3b0c:	0ff7f793          	zext.b	a5,a5
    3b10:	fe078ae3          	beqz	a5,3b04 <_putchar_s+0x10>
    3b14:	00d72023          	sw	a3,0(a4)
    3b18:	00054683          	lbu	a3,0(a0)
    3b1c:	fe0692e3          	bnez	a3,3b00 <_putchar_s+0xc>
    3b20:	00008067          	ret

00003b24 <work_size>:
    3b24:	0a060663          	beqz	a2,3bd0 <work_size+0xac>
    3b28:	00461613          	slli	a2,a2,0x4
    3b2c:	00c58833          	add	a6,a1,a2
    3b30:	000e18b7          	lui	a7,0xe1
    3b34:	00000e13          	li	t3,0
    3b38:	50000313          	li	t1,1280
    3b3c:	2d000e93          	li	t4,720
    3b40:	0045d703          	lhu	a4,4(a1)
    3b44:	00059603          	lh	a2,0(a1)
    3b48:	00571713          	slli	a4,a4,0x5
    3b4c:	00e50733          	add	a4,a0,a4
    3b50:	00875783          	lhu	a5,8(a4)
    3b54:	fff64693          	not	a3,a2
    3b58:	41f6d693          	srai	a3,a3,0x1f
    3b5c:	00c787b3          	add	a5,a5,a2
    3b60:	00c6f6b3          	and	a3,a3,a2
    3b64:	00f35463          	bge	t1,a5,3b6c <work_size+0x48>
    3b68:	50000793          	li	a5,1280
    3b6c:	04f6d663          	bge	a3,a5,3bb8 <work_size+0x94>
    3b70:	00259603          	lh	a2,2(a1)
    3b74:	40d787b3          	sub	a5,a5,a3
    3b78:	00a75683          	lhu	a3,10(a4)
    3b7c:	fff64713          	not	a4,a2
    3b80:	41f75713          	srai	a4,a4,0x1f
    3b84:	00c686b3          	add	a3,a3,a2
    3b88:	00c77733          	and	a4,a4,a2
    3b8c:	00ded463          	bge	t4,a3,3b94 <work_size+0x70>
    3b90:	2d000693          	li	a3,720
    3b94:	40e68633          	sub	a2,a3,a4
    3b98:	02d75063          	bge	a4,a3,3bb8 <work_size+0x94>
    3b9c:	02f60733          	mul	a4,a2,a5
    3ba0:	02f61633          	mulh	a2,a2,a5
    3ba4:	00e887b3          	add	a5,a7,a4
    3ba8:	0117b733          	sltu	a4,a5,a7
    3bac:	00078893          	mv	a7,a5
    3bb0:	00ce0633          	add	a2,t3,a2
    3bb4:	00c70e33          	add	t3,a4,a2
    3bb8:	01058593          	addi	a1,a1,16
    3bbc:	f8b812e3          	bne	a6,a1,3b40 <work_size+0x1c>
    3bc0:	000e0463          	beqz	t3,3bc8 <work_size+0xa4>
    3bc4:	fff00893          	li	a7,-1
    3bc8:	00088513          	mv	a0,a7
    3bcc:	00008067          	ret
    3bd0:	000e1537          	lui	a0,0xe1
    3bd4:	00008067          	ret

00003bd8 <game_spawn.constprop.0.isra.0>:
    3bd8:	00300893          	li	a7,3
    3bdc:	1308e263          	bltu	a7,a6,3d00 <game_spawn.constprop.0.isra.0+0x128>
    3be0:	000108b7          	lui	a7,0x10
    3be4:	01150e33          	add	t3,a0,a7
    3be8:	0005c337          	lui	t1,0x5c
    3bec:	11c36a63          	bltu	t1,t3,3d00 <game_spawn.constprop.0.isra.0+0x128>
    3bf0:	011588b3          	add	a7,a1,a7
    3bf4:	0004d337          	lui	t1,0x4d
    3bf8:	11136463          	bltu	t1,a7,3d00 <game_spawn.constprop.0.isra.0+0x128>
    3bfc:	00004337          	lui	t1,0x4
    3c00:	00660e33          	add	t3,a2,t1
    3c04:	000088b7          	lui	a7,0x8
    3c08:	0fc8ec63          	bltu	a7,t3,3d00 <game_spawn.constprop.0.isra.0+0x128>
    3c0c:	00668333          	add	t1,a3,t1
    3c10:	0e68e863          	bltu	a7,t1,3d00 <game_spawn.constprop.0.isra.0+0x128>
    3c14:	00006eb7          	lui	t4,0x6
    3c18:	b9ce8e93          	addi	t4,t4,-1124 # 5b9c <game>
    3c1c:	00012e37          	lui	t3,0x12
    3c20:	01ce8e33          	add	t3,t4,t3
    3c24:	036e5303          	lhu	t1,54(t3) # 12036 <game_runtime.c.84adc005+0x9b14>
    3c28:	0c030e63          	beqz	t1,3d04 <game_spawn.constprop.0.isra.0+0x12c>
    3c2c:	fff30313          	addi	t1,t1,-1 # 3fff <bsp_printf+0x25f>
    3c30:	01031f13          	slli	t5,t1,0x10
    3c34:	00009337          	lui	t1,0x9
    3c38:	010f5f13          	srli	t5,t5,0x10
    3c3c:	80030313          	addi	t1,t1,-2048 # 8800 <game_runtime.c.84adc005+0x2de>
    3c40:	006f0333          	add	t1,t5,t1
    3c44:	00131313          	slli	t1,t1,0x1
    3c48:	006e8333          	add	t1,t4,t1
    3c4c:	00035383          	lhu	t2,0(t1)
    3c50:	ff010113          	addi	sp,sp,-16
    3c54:	00812623          	sw	s0,12(sp)
    3c58:	00539f93          	slli	t6,t2,0x5
    3c5c:	01fe8333          	add	t1,t4,t6
    3c60:	01032283          	lw	t0,16(t1)
    3c64:	00200437          	lui	s0,0x200
    3c68:	fff40413          	addi	s0,s0,-1 # 1fffff <__freertos_irq_stack_top+0x1e740f>
    3c6c:	00128293          	addi	t0,t0,1
    3c70:	0282f2b3          	remu	t0,t0,s0
    3c74:	00e31a23          	sh	a4,20(t1)
    3c78:	00006737          	lui	a4,0x6
    3c7c:	00d32623          	sw	a3,12(t1)
    3c80:	010f8f93          	addi	t6,t6,16 # f8108010 <__freertos_irq_stack_top+0xf80ef420>
    3c84:	00881813          	slli	a6,a6,0x8
    3c88:	ba670713          	addi	a4,a4,-1114 # 5ba6 <game+0xa>
    3c8c:	000066b7          	lui	a3,0x6
    3c90:	03ee1b23          	sh	t5,54(t3)
    3c94:	00a32023          	sw	a0,0(t1)
    3c98:	00b32223          	sw	a1,4(t1)
    3c9c:	00c32423          	sw	a2,8(t1)
    3ca0:	00031b23          	sh	zero,22(t1)
    3ca4:	00ef8733          	add	a4,t6,a4
    3ca8:	0107e7b3          	or	a5,a5,a6
    3cac:	ba868693          	addi	a3,a3,-1112 # 5ba8 <game+0xc>
    3cb0:	00df8fb3          	add	t6,t6,a3
    3cb4:	00c12403          	lw	s0,12(sp)
    3cb8:	00100693          	li	a3,1
    3cbc:	00532823          	sw	t0,16(t1)
    3cc0:	00f71023          	sh	a5,0(a4)
    3cc4:	000f9023          	sh	zero,0(t6)
    3cc8:	034e5703          	lhu	a4,52(t3)
    3ccc:	01ce2783          	lw	a5,28(t3)
    3cd0:	00d30f23          	sb	a3,30(t1)
    3cd4:	011708b3          	add	a7,a4,a7
    3cd8:	00189893          	slli	a7,a7,0x1
    3cdc:	00170693          	addi	a3,a4,1
    3ce0:	011e8eb3          	add	t4,t4,a7
    3ce4:	00178793          	addi	a5,a5,1
    3ce8:	00e31c23          	sh	a4,24(t1)
    3cec:	02de1a23          	sh	a3,52(t3)
    3cf0:	007e9023          	sh	t2,0(t4)
    3cf4:	00fe2e23          	sw	a5,28(t3)
    3cf8:	01010113          	addi	sp,sp,16
    3cfc:	00008067          	ret
    3d00:	00008067          	ret
    3d04:	020e2783          	lw	a5,32(t3)
    3d08:	00178793          	addi	a5,a5,1
    3d0c:	02fe2023          	sw	a5,32(t3)
    3d10:	00008067          	ret

00003d14 <emit.constprop.0>:
    3d14:	04058e13          	addi	t3,a1,64
    3d18:	00058793          	mv	a5,a1
    3d1c:	040e7893          	andi	a7,t3,64
    3d20:	00050813          	mv	a6,a0
    3d24:	00869593          	slli	a1,a3,0x8
    3d28:	00861513          	slli	a0,a2,0x8
    3d2c:	03f7f313          	andi	t1,a5,63
    3d30:	00088663          	beqz	a7,3d3c <emit.constprop.0+0x28>
    3d34:	04000693          	li	a3,64
    3d38:	40668333          	sub	t1,a3,t1
    3d3c:	000058b7          	lui	a7,0x5
    3d40:	44088893          	addi	a7,a7,1088 # 5440 <sine>
    3d44:	00131313          	slli	t1,t1,0x1
    3d48:	00688333          	add	t1,a7,t1
    3d4c:	080e7e13          	andi	t3,t3,128
    3d50:	00031603          	lh	a2,0(t1)
    3d54:	000e0463          	beqz	t3,3d5c <emit.constprop.0+0x48>
    3d58:	40c00633          	neg	a2,a2
    3d5c:	0407f693          	andi	a3,a5,64
    3d60:	02e60633          	mul	a2,a2,a4
    3d64:	03f7f313          	andi	t1,a5,63
    3d68:	00068663          	beqz	a3,3d74 <emit.constprop.0+0x60>
    3d6c:	04000693          	li	a3,64
    3d70:	40668333          	sub	t1,a3,t1
    3d74:	00131313          	slli	t1,t1,0x1
    3d78:	006888b3          	add	a7,a7,t1
    3d7c:	0807f793          	andi	a5,a5,128
    3d80:	00089683          	lh	a3,0(a7)
    3d84:	00078463          	beqz	a5,3d8c <emit.constprop.0+0x78>
    3d88:	40d006b3          	neg	a3,a3
    3d8c:	02e686b3          	mul	a3,a3,a4
    3d90:	0ff87813          	zext.b	a6,a6
    3d94:	00000793          	li	a5,0
    3d98:	1e000713          	li	a4,480
    3d9c:	e3dff06f          	j	3bd8 <game_spawn.constprop.0.isra.0>

00003da0 <bsp_printf>:
    3da0:	f9010113          	addi	sp,sp,-112
    3da4:	05212023          	sw	s2,64(sp)
    3da8:	04112623          	sw	ra,76(sp)
    3dac:	04812423          	sw	s0,72(sp)
    3db0:	04912223          	sw	s1,68(sp)
    3db4:	03312e23          	sw	s3,60(sp)
    3db8:	03412c23          	sw	s4,56(sp)
    3dbc:	03512a23          	sw	s5,52(sp)
    3dc0:	00050913          	mv	s2,a0
    3dc4:	00054503          	lbu	a0,0(a0) # e1000 <__freertos_irq_stack_top+0xc8410>
    3dc8:	06f12223          	sw	a5,100(sp)
    3dcc:	05410793          	addi	a5,sp,84
    3dd0:	04b12a23          	sw	a1,84(sp)
    3dd4:	04c12c23          	sw	a2,88(sp)
    3dd8:	04d12e23          	sw	a3,92(sp)
    3ddc:	06e12023          	sw	a4,96(sp)
    3de0:	07012423          	sw	a6,104(sp)
    3de4:	07112623          	sw	a7,108(sp)
    3de8:	00f12623          	sw	a5,12(sp)
    3dec:	04050263          	beqz	a0,3e30 <bsp_printf+0x90>
    3df0:	00005a37          	lui	s4,0x5
    3df4:	00000493          	li	s1,0
    3df8:	02500993          	li	s3,37
    3dfc:	02000a93          	li	s5,32
    3e00:	368a0a13          	addi	s4,s4,872 # 5368 <scene.c.ce06e02f+0xa>
    3e04:	f8010437          	lui	s0,0xf8010
    3e08:	05350663          	beq	a0,s3,3e54 <bsp_printf+0xb4>
    3e0c:	00442783          	lw	a5,4(s0) # f8010004 <__freertos_irq_stack_top+0xf7ff7414>
    3e10:	0107d793          	srli	a5,a5,0x10
    3e14:	0ff7f793          	zext.b	a5,a5
    3e18:	fe078ae3          	beqz	a5,3e0c <bsp_printf+0x6c>
    3e1c:	00a42023          	sw	a0,0(s0)
    3e20:	00148493          	addi	s1,s1,1
    3e24:	009907b3          	add	a5,s2,s1
    3e28:	0007c503          	lbu	a0,0(a5)
    3e2c:	fc051ee3          	bnez	a0,3e08 <bsp_printf+0x68>
    3e30:	04c12083          	lw	ra,76(sp)
    3e34:	04812403          	lw	s0,72(sp)
    3e38:	04412483          	lw	s1,68(sp)
    3e3c:	04012903          	lw	s2,64(sp)
    3e40:	03c12983          	lw	s3,60(sp)
    3e44:	03812a03          	lw	s4,56(sp)
    3e48:	03412a83          	lw	s5,52(sp)
    3e4c:	07010113          	addi	sp,sp,112
    3e50:	00008067          	ret
    3e54:	00148493          	addi	s1,s1,1
    3e58:	009907b3          	add	a5,s2,s1
    3e5c:	0007c783          	lbu	a5,0(a5)
    3e60:	fc0780e3          	beqz	a5,3e20 <bsp_printf+0x80>
    3e64:	fa878793          	addi	a5,a5,-88
    3e68:	0ff7f793          	zext.b	a5,a5
    3e6c:	fefae4e3          	bltu	s5,a5,3e54 <bsp_printf+0xb4>
    3e70:	00279793          	slli	a5,a5,0x2
    3e74:	014787b3          	add	a5,a5,s4
    3e78:	0007a783          	lw	a5,0(a5)
    3e7c:	00078067          	jr	a5
    3e80:	00c12783          	lw	a5,12(sp)
    3e84:	000055b7          	lui	a1,0x5
    3e88:	01c00693          	li	a3,28
    3e8c:	0007a803          	lw	a6,0(a5)
    3e90:	00478793          	addi	a5,a5,4
    3e94:	00f12623          	sw	a5,12(sp)
    3e98:	25058593          	addi	a1,a1,592 # 5250 <_data+0x4c>
    3e9c:	f8010737          	lui	a4,0xf8010
    3ea0:	ffc00513          	li	a0,-4
    3ea4:	00d857b3          	srl	a5,a6,a3
    3ea8:	00f7f793          	andi	a5,a5,15
    3eac:	00f587b3          	add	a5,a1,a5
    3eb0:	0007c603          	lbu	a2,0(a5)
    3eb4:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff7414>
    3eb8:	0107d793          	srli	a5,a5,0x10
    3ebc:	0ff7f793          	zext.b	a5,a5
    3ec0:	fe078ae3          	beqz	a5,3eb4 <bsp_printf+0x114>
    3ec4:	00c72023          	sw	a2,0(a4)
    3ec8:	ffc68693          	addi	a3,a3,-4
    3ecc:	fca69ce3          	bne	a3,a0,3ea4 <bsp_printf+0x104>
    3ed0:	f51ff06f          	j	3e20 <bsp_printf+0x80>
    3ed4:	00c12783          	lw	a5,12(sp)
    3ed8:	0007a503          	lw	a0,0(a5)
    3edc:	00478793          	addi	a5,a5,4
    3ee0:	00f12623          	sw	a5,12(sp)
    3ee4:	c11ff0ef          	jal	ra,3af4 <_putchar_s>
    3ee8:	f39ff06f          	j	3e20 <bsp_printf+0x80>
    3eec:	00005537          	lui	a0,0x5
    3ef0:	20450513          	addi	a0,a0,516 # 5204 <_data>
    3ef4:	c01ff0ef          	jal	ra,3af4 <_putchar_s>
    3ef8:	f29ff06f          	j	3e20 <bsp_printf+0x80>
    3efc:	00c12703          	lw	a4,12(sp)
    3f00:	00072783          	lw	a5,0(a4)
    3f04:	00470713          	addi	a4,a4,4
    3f08:	00e12623          	sw	a4,12(sp)
    3f0c:	0c07ce63          	bltz	a5,3fe8 <bsp_printf+0x248>
    3f10:	01010593          	addi	a1,sp,16
    3f14:	00058713          	mv	a4,a1
    3f18:	00a00613          	li	a2,10
    3f1c:	00079463          	bnez	a5,3f24 <bsp_printf+0x184>
    3f20:	0ab71063          	bne	a4,a1,3fc0 <bsp_printf+0x220>
    3f24:	02c7e6b3          	rem	a3,a5,a2
    3f28:	00170713          	addi	a4,a4,1
    3f2c:	03068693          	addi	a3,a3,48
    3f30:	02c7c7b3          	div	a5,a5,a2
    3f34:	fed70fa3          	sb	a3,-1(a4)
    3f38:	fe5ff06f          	j	3f1c <bsp_printf+0x17c>
    3f3c:	00c12783          	lw	a5,12(sp)
    3f40:	f8010737          	lui	a4,0xf8010
    3f44:	0007a683          	lw	a3,0(a5)
    3f48:	00478793          	addi	a5,a5,4
    3f4c:	00f12623          	sw	a5,12(sp)
    3f50:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff7414>
    3f54:	0107d793          	srli	a5,a5,0x10
    3f58:	0ff7f793          	zext.b	a5,a5
    3f5c:	fe078ae3          	beqz	a5,3f50 <bsp_printf+0x1b0>
    3f60:	0ff6f793          	zext.b	a5,a3
    3f64:	00f72023          	sw	a5,0(a4)
    3f68:	eb9ff06f          	j	3e20 <bsp_printf+0x80>
    3f6c:	00c12783          	lw	a5,12(sp)
    3f70:	000055b7          	lui	a1,0x5
    3f74:	01c00693          	li	a3,28
    3f78:	0007a803          	lw	a6,0(a5)
    3f7c:	00478793          	addi	a5,a5,4
    3f80:	00f12623          	sw	a5,12(sp)
    3f84:	26458593          	addi	a1,a1,612 # 5264 <_data+0x60>
    3f88:	f8010737          	lui	a4,0xf8010
    3f8c:	ffc00513          	li	a0,-4
    3f90:	00d857b3          	srl	a5,a6,a3
    3f94:	00f7f793          	andi	a5,a5,15
    3f98:	00f587b3          	add	a5,a1,a5
    3f9c:	0007c603          	lbu	a2,0(a5)
    3fa0:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff7414>
    3fa4:	0107d793          	srli	a5,a5,0x10
    3fa8:	0ff7f793          	zext.b	a5,a5
    3fac:	fe078ae3          	beqz	a5,3fa0 <bsp_printf+0x200>
    3fb0:	00c72023          	sw	a2,0(a4)
    3fb4:	ffc68693          	addi	a3,a3,-4
    3fb8:	fca69ce3          	bne	a3,a0,3f90 <bsp_printf+0x1f0>
    3fbc:	e65ff06f          	j	3e20 <bsp_printf+0x80>
    3fc0:	f80106b7          	lui	a3,0xf8010
    3fc4:	fff74603          	lbu	a2,-1(a4)
    3fc8:	fff70713          	addi	a4,a4,-1
    3fcc:	0046a783          	lw	a5,4(a3) # f8010004 <__freertos_irq_stack_top+0xf7ff7414>
    3fd0:	0107d793          	srli	a5,a5,0x10
    3fd4:	0ff7f793          	zext.b	a5,a5
    3fd8:	fe078ae3          	beqz	a5,3fcc <bsp_printf+0x22c>
    3fdc:	00c6a023          	sw	a2,0(a3)
    3fe0:	feb712e3          	bne	a4,a1,3fc4 <bsp_printf+0x224>
    3fe4:	e3dff06f          	j	3e20 <bsp_printf+0x80>
    3fe8:	f80106b7          	lui	a3,0xf8010
    3fec:	0046a703          	lw	a4,4(a3) # f8010004 <__freertos_irq_stack_top+0xf7ff7414>
    3ff0:	01075713          	srli	a4,a4,0x10
    3ff4:	0ff77713          	zext.b	a4,a4
    3ff8:	fe070ae3          	beqz	a4,3fec <bsp_printf+0x24c>
    3ffc:	02d00713          	li	a4,45
    4000:	00e6a023          	sw	a4,0(a3)
    4004:	40f007b3          	neg	a5,a5
    4008:	f09ff06f          	j	3f10 <bsp_printf+0x170>

0000400c <stop>:
    400c:	00050593          	mv	a1,a0
    4010:	00005537          	lui	a0,0x5
    4014:	ff010113          	addi	sp,sp,-16
    4018:	27850513          	addi	a0,a0,632 # 5278 <_data+0x74>
    401c:	00112623          	sw	ra,12(sp)
    4020:	d81ff0ef          	jal	ra,3da0 <bsp_printf>
    4024:	00000013          	nop
    4028:	00000013          	nop
    402c:	ff9ff06f          	j	4024 <stop+0x18>

00004030 <service_frame>:
    4030:	01452783          	lw	a5,20(a0)
    4034:	fb010113          	addi	sp,sp,-80
    4038:	04812423          	sw	s0,72(sp)
    403c:	04112623          	sw	ra,76(sp)
    4040:	04912223          	sw	s1,68(sp)
    4044:	05212023          	sw	s2,64(sp)
    4048:	03312e23          	sw	s3,60(sp)
    404c:	03412c23          	sw	s4,56(sp)
    4050:	03512a23          	sw	s5,52(sp)
    4054:	03612823          	sw	s6,48(sp)
    4058:	03712623          	sw	s7,44(sp)
    405c:	03812423          	sw	s8,40(sp)
    4060:	03912223          	sw	s9,36(sp)
    4064:	03a12023          	sw	s10,32(sp)
    4068:	01b12e23          	sw	s11,28(sp)
    406c:	00050413          	mv	s0,a0
    4070:	08078463          	beqz	a5,40f8 <service_frame+0xc8>
    4074:	01052903          	lw	s2,16(a0)
    4078:	01852703          	lw	a4,24(a0)
    407c:	82818493          	addi	s1,gp,-2008 # 57b8 <slots>
    4080:	00391793          	slli	a5,s2,0x3
    4084:	00f486b3          	add	a3,s1,a5
    4088:	0006a683          	lw	a3,0(a3)
    408c:	24071863          	bnez	a4,42dc <service_frame+0x2ac>
    4090:	02452603          	lw	a2,36(a0)
    4094:	00052703          	lw	a4,0(a0)
    4098:	00891993          	slli	s3,s2,0x8
    409c:	4c060663          	beqz	a2,4568 <service_frame+0x538>
    40a0:	00c72683          	lw	a3,12(a4)
    40a4:	013489b3          	add	s3,s1,s3
    40a8:	00f487b3          	add	a5,s1,a5
    40ac:	0016f693          	andi	a3,a3,1
    40b0:	0007a783          	lw	a5,0(a5)
    40b4:	0a89a603          	lw	a2,168(s3)
    40b8:	0a09a583          	lw	a1,160(s3)
    40bc:	00442503          	lw	a0,4(s0)
    40c0:	0c069263          	bnez	a3,4184 <service_frame+0x154>
    40c4:	03872683          	lw	a3,56(a4)
    40c8:	02d79463          	bne	a5,a3,40f0 <service_frame+0xc0>
    40cc:	03872683          	lw	a3,56(a4)
    40d0:	40f686b3          	sub	a3,a3,a5
    40d4:	0a06c863          	bltz	a3,4184 <service_frame+0x154>
    40d8:	0ff0000f          	fence
    40dc:	08472683          	lw	a3,132(a4)
    40e0:	08072703          	lw	a4,128(a4)
    40e4:	04068c63          	beqz	a3,413c <service_frame+0x10c>
    40e8:	40e78733          	sub	a4,a5,a4
    40ec:	04074863          	bltz	a4,413c <service_frame+0x10c>
    40f0:	00b00513          	li	a0,11
    40f4:	f19ff0ef          	jal	ra,400c <stop>
    40f8:	03452783          	lw	a5,52(a0)
    40fc:	08079c63          	bnez	a5,4194 <service_frame+0x164>
    4100:	04c12083          	lw	ra,76(sp)
    4104:	04812403          	lw	s0,72(sp)
    4108:	04412483          	lw	s1,68(sp)
    410c:	04012903          	lw	s2,64(sp)
    4110:	03c12983          	lw	s3,60(sp)
    4114:	03812a03          	lw	s4,56(sp)
    4118:	03412a83          	lw	s5,52(sp)
    411c:	03012b03          	lw	s6,48(sp)
    4120:	02c12b83          	lw	s7,44(sp)
    4124:	02812c03          	lw	s8,40(sp)
    4128:	02412c83          	lw	s9,36(sp)
    412c:	02012d03          	lw	s10,32(sp)
    4130:	01c12d83          	lw	s11,28(sp)
    4134:	05010113          	addi	sp,sp,80
    4138:	00008067          	ret
    413c:	06452703          	lw	a4,100(a0)
    4140:	fae788e3          	beq	a5,a4,40f0 <service_frame+0xc0>
    4144:	00852703          	lw	a4,8(a0)
    4148:	00177693          	andi	a3,a4,1
    414c:	fa0682e3          	beqz	a3,40f0 <service_frame+0xc0>
    4150:	00277713          	andi	a4,a4,2
    4154:	02070863          	beqz	a4,4184 <service_frame+0x154>
    4158:	00259593          	slli	a1,a1,0x2
    415c:	0025d593          	srli	a1,a1,0x2
    4160:	01e61613          	slli	a2,a2,0x1e
    4164:	02f52823          	sw	a5,48(a0)
    4168:	00b66633          	or	a2,a2,a1
    416c:	02c52a23          	sw	a2,52(a0)
    4170:	0ff0000f          	fence
    4174:	00100793          	li	a5,1
    4178:	02f52c23          	sw	a5,56(a0)
    417c:	0ff0000f          	fence
    4180:	00f42c23          	sw	a5,24(s0)
    4184:	03442783          	lw	a5,52(s0)
    4188:	f6078ce3          	beqz	a5,4100 <service_frame+0xd0>
    418c:	01442783          	lw	a5,20(s0)
    4190:	f60798e3          	bnez	a5,4100 <service_frame+0xd0>
    4194:	00442783          	lw	a5,4(s0)
    4198:	03042a03          	lw	s4,48(s0)
    419c:	00042603          	lw	a2,0(s0)
    41a0:	0087a703          	lw	a4,8(a5)
    41a4:	00177693          	andi	a3,a4,1
    41a8:	70068663          	beqz	a3,48b4 <service_frame+0x884>
    41ac:	00277713          	andi	a4,a4,2
    41b0:	f40708e3          	beqz	a4,4100 <service_frame+0xd0>
    41b4:	001a1993          	slli	s3,s4,0x1
    41b8:	0287a683          	lw	a3,40(a5)
    41bc:	01498733          	add	a4,s3,s4
    41c0:	82818493          	addi	s1,gp,-2008 # 57b8 <slots>
    41c4:	00471713          	slli	a4,a4,0x4
    41c8:	00e48933          	add	s2,s1,a4
    41cc:	36d92c23          	sw	a3,888(s2)
    41d0:	00c7a583          	lw	a1,12(a5)
    41d4:	36b92e23          	sw	a1,892(s2)
    41d8:	0107a583          	lw	a1,16(a5)
    41dc:	38b92023          	sw	a1,896(s2)
    41e0:	01c7a583          	lw	a1,28(a5)
    41e4:	38b92223          	sw	a1,900(s2)
    41e8:	02c7a783          	lw	a5,44(a5)
    41ec:	6cf6f463          	bgeu	a3,a5,48b4 <service_frame+0x884>
    41f0:	100005b7          	lui	a1,0x10000
    41f4:	6cf5e063          	bltu	a1,a5,48b4 <service_frame+0x884>
    41f8:	00c62583          	lw	a1,12(a2)
    41fc:	0015f593          	andi	a1,a1,1
    4200:	f00590e3          	bnez	a1,4100 <service_frame+0xd0>
    4204:	04d62023          	sw	a3,64(a2)
    4208:	04f62223          	sw	a5,68(a2)
    420c:	0ff0000f          	fence
    4210:	00c62783          	lw	a5,12(a2)
    4214:	0017f793          	andi	a5,a5,1
    4218:	ee0794e3          	bnez	a5,4100 <service_frame+0xd0>
    421c:	37848c13          	addi	s8,s1,888
    4220:	00100d13          	li	s10,1
    4224:	00ec0c33          	add	s8,s8,a4
    4228:	07a62e23          	sw	s10,124(a2)
    422c:	0ff0000f          	fence
    4230:	00842503          	lw	a0,8(s0)
    4234:	2a048593          	addi	a1,s1,672
    4238:	f8b0c7b7          	lui	a5,0xf8b0c
    423c:	ff87ab83          	lw	s7,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3408>
    4240:	f10ff0ef          	jal	ra,3950 <platform_snapshot>
    4244:	03042b03          	lw	s6,48(s0)
    4248:	00042a83          	lw	s5,0(s0)
    424c:	00810693          	addi	a3,sp,8
    4250:	003b1b13          	slli	s6,s6,0x3
    4254:	01648cb3          	add	s9,s1,s6
    4258:	000c8613          	mv	a2,s9
    425c:	000c0593          	mv	a1,s8
    4260:	000a8513          	mv	a0,s5
    4264:	df4ff0ef          	jal	ra,3858 <validate>
    4268:	06051663          	bnez	a0,42d4 <service_frame+0x2a4>
    426c:	3a794783          	lbu	a5,935(s2)
    4270:	06079263          	bnez	a5,42d4 <service_frame+0x2a4>
    4274:	088aa683          	lw	a3,136(s5)
    4278:	3a694703          	lbu	a4,934(s2)
    427c:	00800793          	li	a5,8
    4280:	40d787b3          	sub	a5,a5,a3
    4284:	50071263          	bnez	a4,4788 <service_frame+0x758>
    4288:	04fd7663          	bgeu	s10,a5,42d4 <service_frame+0x2a4>
    428c:	014985b3          	add	a1,s3,s4
    4290:	00459593          	slli	a1,a1,0x4
    4294:	00b485b3          	add	a1,s1,a1
    4298:	3a45d783          	lhu	a5,932(a1) # 100003a4 <__freertos_irq_stack_top+0xffe77b4>
    429c:	3845a703          	lw	a4,900(a1)
    42a0:	3805a683          	lw	a3,896(a1)
    42a4:	37c5a603          	lw	a2,892(a1)
    42a8:	3785a583          	lw	a1,888(a1)
    42ac:	00c10813          	addi	a6,sp,12
    42b0:	000a8513          	mv	a0,s5
    42b4:	cecff0ef          	jal	ra,37a0 <engine_fill_submit>
    42b8:	00051e63          	bnez	a0,42d4 <service_frame+0x2a4>
    42bc:	00810693          	addi	a3,sp,8
    42c0:	000c8613          	mv	a2,s9
    42c4:	000c0593          	mv	a1,s8
    42c8:	000a8513          	mv	a0,s5
    42cc:	d8cff0ef          	jal	ra,3858 <validate>
    42d0:	4c050063          	beqz	a0,4790 <service_frame+0x760>
    42d4:	01000513          	li	a0,16
    42d8:	d35ff0ef          	jal	ra,400c <stop>
    42dc:	00452783          	lw	a5,4(a0)
    42e0:	05c7a703          	lw	a4,92(a5)
    42e4:	5c071c63          	bnez	a4,48bc <service_frame+0x88c>
    42e8:	0607a703          	lw	a4,96(a5)
    42ec:	5c071863          	bnez	a4,48bc <service_frame+0x88c>
    42f0:	0087a703          	lw	a4,8(a5)
    42f4:	02077713          	andi	a4,a4,32
    42f8:	e80706e3          	beqz	a4,4184 <service_frame+0x154>
    42fc:	0447a703          	lw	a4,68(a5)
    4300:	e8d712e3          	bne	a4,a3,4184 <service_frame+0x154>
    4304:	0ff0000f          	fence
    4308:	0407a703          	lw	a4,64(a5)
    430c:	01052a03          	lw	s4,16(a0)
    4310:	0687ac03          	lw	s8,104(a5)
    4314:	0487a603          	lw	a2,72(a5)
    4318:	04c7a683          	lw	a3,76(a5)
    431c:	0507ab03          	lw	s6,80(a5)
    4320:	0547ab83          	lw	s7,84(a5)
    4324:	f8b0c7b7          	lui	a5,0xf8b0c
    4328:	02052583          	lw	a1,32(a0)
    432c:	ff87aa83          	lw	s5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3408>
    4330:	00452703          	lw	a4,4(a0)
    4334:	008a1a13          	slli	s4,s4,0x8
    4338:	014487b3          	add	a5,s1,s4
    433c:	40ba8ab3          	sub	s5,s5,a1
    4340:	16c7ac23          	sw	a2,376(a5)
    4344:	0d57a823          	sw	s5,208(a5)
    4348:	16d7ae23          	sw	a3,380(a5)
    434c:	1967a023          	sw	s6,384(a5)
    4350:	1977a223          	sw	s7,388(a5)
    4354:	05872683          	lw	a3,88(a4)
    4358:	00c52503          	lw	a0,12(a0)
    435c:	0a07a903          	lw	s2,160(a5)
    4360:	0ed7a623          	sw	a3,236(a5)
    4364:	05c72683          	lw	a3,92(a4)
    4368:	3604a603          	lw	a2,864(s1)
    436c:	0a048593          	addi	a1,s1,160
    4370:	0ed7a823          	sw	a3,240(a5)
    4374:	06072703          	lw	a4,96(a4)
    4378:	3524a823          	sw	s2,848(s1)
    437c:	34d4ac23          	sw	a3,856(s1)
    4380:	0ee7aa23          	sw	a4,244(a5)
    4384:	34e4ae23          	sw	a4,860(s1)
    4388:	014589b3          	add	s3,a1,s4
    438c:	3a060e63          	beqz	a2,4748 <service_frame+0x718>
    4390:	0fc7a783          	lw	a5,252(a5)
    4394:	3704a603          	lw	a2,880(s1)
    4398:	3744a683          	lw	a3,884(s1)
    439c:	3644a703          	lw	a4,868(s1)
    43a0:	00c78633          	add	a2,a5,a2
    43a4:	00f637b3          	sltu	a5,a2,a5
    43a8:	00d786b3          	add	a3,a5,a3
    43ac:	00170c93          	addi	s9,a4,1
    43b0:	36c4a823          	sw	a2,880(s1)
    43b4:	36d4aa23          	sw	a3,884(s1)
    43b8:	3794a223          	sw	s9,868(s1)
    43bc:	0a0c0863          	beqz	s8,446c <service_frame+0x43c>
    43c0:	3684ad03          	lw	s10,872(s1)
    43c4:	36c4a783          	lw	a5,876(s1)
    43c8:	41ab0d33          	sub	s10,s6,s10
    43cc:	01ab3733          	sltu	a4,s6,s10
    43d0:	40fb87b3          	sub	a5,s7,a5
    43d4:	40e78db3          	sub	s11,a5,a4
    43d8:	00e79463          	bne	a5,a4,43e0 <service_frame+0x3b0>
    43dc:	098d6863          	bltu	s10,s8,446c <service_frame+0x43c>
    43e0:	00d667b3          	or	a5,a2,a3
    43e4:	08078463          	beqz	a5,446c <service_frame+0x43c>
    43e8:	01f69793          	slli	a5,a3,0x1f
    43ec:	00165713          	srli	a4,a2,0x1
    43f0:	02ac85b3          	mul	a1,s9,a0
    43f4:	00e7e733          	or	a4,a5,a4
    43f8:	0016d813          	srli	a6,a3,0x1
    43fc:	02acb7b3          	mulhu	a5,s9,a0
    4400:	00e58533          	add	a0,a1,a4
    4404:	00b535b3          	sltu	a1,a0,a1
    4408:	010787b3          	add	a5,a5,a6
    440c:	00f585b3          	add	a1,a1,a5
    4410:	4c4000ef          	jal	ra,48d4 <__udivdi3>
    4414:	039c0733          	mul	a4,s8,s9
    4418:	01fd9693          	slli	a3,s11,0x1f
    441c:	001d5793          	srli	a5,s10,0x1
    4420:	00f6e7b3          	or	a5,a3,a5
    4424:	34a4a423          	sw	a0,840(s1)
    4428:	001dd593          	srli	a1,s11,0x1
    442c:	000d0613          	mv	a2,s10
    4430:	000d8693          	mv	a3,s11
    4434:	039c3c33          	mulhu	s8,s8,s9
    4438:	00f70533          	add	a0,a4,a5
    443c:	00e53733          	sltu	a4,a0,a4
    4440:	00bc05b3          	add	a1,s8,a1
    4444:	00b705b3          	add	a1,a4,a1
    4448:	48c000ef          	jal	ra,48d4 <__udivdi3>
    444c:	00000793          	li	a5,0
    4450:	00000813          	li	a6,0
    4454:	34a4a623          	sw	a0,844(s1)
    4458:	3764a423          	sw	s6,872(s1)
    445c:	3774a623          	sw	s7,876(s1)
    4460:	36f4a823          	sw	a5,880(s1)
    4464:	3704aa23          	sw	a6,884(s1)
    4468:	3604a223          	sw	zero,868(s1)
    446c:	014486b3          	add	a3,s1,s4
    4470:	0b86a603          	lw	a2,184(a3)
    4474:	0c46a783          	lw	a5,196(a3)
    4478:	0c86a703          	lw	a4,200(a3)
    447c:	0cc6a503          	lw	a0,204(a3)
    4480:	00f607b3          	add	a5,a2,a5
    4484:	00e78733          	add	a4,a5,a4
    4488:	00f735b3          	sltu	a1,a4,a5
    448c:	00c7b633          	sltu	a2,a5,a2
    4490:	00a708b3          	add	a7,a4,a0
    4494:	00c58633          	add	a2,a1,a2
    4498:	00e8b733          	sltu	a4,a7,a4
    449c:	00c70733          	add	a4,a4,a2
    44a0:	0d86a583          	lw	a1,216(a3)
    44a4:	00100813          	li	a6,1
    44a8:	00071463          	bnez	a4,44b0 <service_frame+0x480>
    44ac:	0115b833          	sltu	a6,a1,a7
    44b0:	01448633          	add	a2,s1,s4
    44b4:	10062703          	lw	a4,256(a2)
    44b8:	10c62e03          	lw	t3,268(a2)
    44bc:	10862303          	lw	t1,264(a2)
    44c0:	11062883          	lw	a7,272(a2)
    44c4:	01c70733          	add	a4,a4,t3
    44c8:	00f5b7b3          	sltu	a5,a1,a5
    44cc:	00670733          	add	a4,a4,t1
    44d0:	0d06ae23          	sw	a6,220(a3)
    44d4:	0ef62023          	sw	a5,224(a2)
    44d8:	01170733          	add	a4,a4,a7
    44dc:	00155693          	srli	a3,a0,0x1
    44e0:	00e6f663          	bgeu	a3,a4,44ec <service_frame+0x4bc>
    44e4:	0027e793          	ori	a5,a5,2
    44e8:	0ef62023          	sw	a5,224(a2)
    44ec:	00a5fa63          	bgeu	a1,a0,4500 <service_frame+0x4d0>
    44f0:	01448733          	add	a4,s1,s4
    44f4:	0e072783          	lw	a5,224(a4)
    44f8:	0047e793          	ori	a5,a5,4
    44fc:	0ef72023          	sw	a5,224(a4)
    4500:	0155fa63          	bgeu	a1,s5,4514 <service_frame+0x4e4>
    4504:	01448733          	add	a4,s1,s4
    4508:	0e072783          	lw	a5,224(a4)
    450c:	0087e793          	ori	a5,a5,8
    4510:	0ef72023          	sw	a5,224(a4)
    4514:	fff90613          	addi	a2,s2,-1
    4518:	7ff67613          	andi	a2,a2,2047
    451c:	00861613          	slli	a2,a2,0x8
    4520:	00a00537          	lui	a0,0xa00
    4524:	41360633          	sub	a2,a2,s3
    4528:	04050713          	addi	a4,a0,64 # a00040 <__freertos_irq_stack_top+0x9e7450>
    452c:	00098793          	mv	a5,s3
    4530:	10098593          	addi	a1,s3,256
    4534:	00e60633          	add	a2,a2,a4
    4538:	0007a683          	lw	a3,0(a5)
    453c:	00f60733          	add	a4,a2,a5
    4540:	00478793          	addi	a5,a5,4
    4544:	00d72023          	sw	a3,0(a4)
    4548:	fef598e3          	bne	a1,a5,4538 <service_frame+0x508>
    454c:	0330000f          	fence	rw,rw
    4550:	01448a33          	add	s4,s1,s4
    4554:	0a0a2783          	lw	a5,160(s4)
    4558:	00f52623          	sw	a5,12(a0)
    455c:	00042a23          	sw	zero,20(s0)
    4560:	00042c23          	sw	zero,24(s0)
    4564:	c21ff06f          	j	4184 <service_frame+0x154>
    4568:	03872783          	lw	a5,56(a4)
    456c:	40d787b3          	sub	a5,a5,a3
    4570:	b807c8e3          	bltz	a5,4100 <service_frame+0xd0>
    4574:	0ff0000f          	fence
    4578:	08472783          	lw	a5,132(a4)
    457c:	08072703          	lw	a4,128(a4)
    4580:	1a079c63          	bnez	a5,4738 <service_frame+0x708>
    4584:	02442783          	lw	a5,36(s0)
    4588:	01042903          	lw	s2,16(s0)
    458c:	32079c63          	bnez	a5,48c4 <service_frame+0x894>
    4590:	f8b0c7b7          	lui	a5,0xf8b0c
    4594:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3408>
    4598:	00842503          	lw	a0,8(s0)
    459c:	01048593          	addi	a1,s1,16
    45a0:	02f42023          	sw	a5,32(s0)
    45a4:	bacff0ef          	jal	ra,3950 <platform_snapshot>
    45a8:	02042a83          	lw	s5,32(s0)
    45ac:	01c42a03          	lw	s4,28(s0)
    45b0:	00891993          	slli	s3,s2,0x8
    45b4:	013487b3          	add	a5,s1,s3
    45b8:	414a8933          	sub	s2,s5,s4
    45bc:	0a048513          	addi	a0,s1,160
    45c0:	05898693          	addi	a3,s3,88
    45c4:	0d27a623          	sw	s2,204(a5)
    45c8:	2b048613          	addi	a2,s1,688
    45cc:	02048793          	addi	a5,s1,32
    45d0:	00d506b3          	add	a3,a0,a3
    45d4:	0007a703          	lw	a4,0(a5)
    45d8:	00062583          	lw	a1,0(a2)
    45dc:	00478793          	addi	a5,a5,4
    45e0:	00460613          	addi	a2,a2,4
    45e4:	40b70733          	sub	a4,a4,a1
    45e8:	00e6a023          	sw	a4,0(a3)
    45ec:	00468693          	addi	a3,a3,4
    45f0:	fef512e3          	bne	a0,a5,45d4 <service_frame+0x5a4>
    45f4:	013487b3          	add	a5,s1,s3
    45f8:	0b47ab03          	lw	s6,180(a5)
    45fc:	0d47ab83          	lw	s7,212(a5)
    4600:	000b0613          	mv	a2,s6
    4604:	120b0663          	beqz	s6,4730 <service_frame+0x700>
    4608:	00891793          	slli	a5,s2,0x8
    460c:	00c78533          	add	a0,a5,a2
    4610:	00f537b3          	sltu	a5,a0,a5
    4614:	01895713          	srli	a4,s2,0x18
    4618:	00153593          	seqz	a1,a0
    461c:	00e787b3          	add	a5,a5,a4
    4620:	00000693          	li	a3,0
    4624:	fff50513          	addi	a0,a0,-1
    4628:	40b785b3          	sub	a1,a5,a1
    462c:	2a8000ef          	jal	ra,48d4 <__udivdi3>
    4630:	00058463          	beqz	a1,4638 <service_frame+0x608>
    4634:	fff00513          	li	a0,-1
    4638:	3304a683          	lw	a3,816(s1)
    463c:	0c068e63          	beqz	a3,4718 <service_frame+0x6e8>
    4640:	3344a603          	lw	a2,820(s1)
    4644:	fff00813          	li	a6,-1
    4648:	00361593          	slli	a1,a2,0x3
    464c:	40c58733          	sub	a4,a1,a2
    4650:	00a707b3          	add	a5,a4,a0
    4654:	00e5b5b3          	sltu	a1,a1,a4
    4658:	01d65613          	srli	a2,a2,0x1d
    465c:	00e7b733          	sltu	a4,a5,a4
    4660:	40b60633          	sub	a2,a2,a1
    4664:	00c70733          	add	a4,a4,a2
    4668:	01d71713          	slli	a4,a4,0x1d
    466c:	0037d793          	srli	a5,a5,0x3
    4670:	00f767b3          	or	a5,a4,a5
    4674:	32f4aa23          	sw	a5,820(s1)
    4678:	050b8663          	beq	s7,a6,46c4 <service_frame+0x694>
    467c:	33c4a783          	lw	a5,828(s1)
    4680:	00379613          	slli	a2,a5,0x3
    4684:	40f60733          	sub	a4,a2,a5
    4688:	00e63633          	sltu	a2,a2,a4
    468c:	01d7d793          	srli	a5,a5,0x1d
    4690:	40c78633          	sub	a2,a5,a2
    4694:	1f2bfc63          	bgeu	s7,s2,488c <service_frame+0x85c>
    4698:	41790933          	sub	s2,s2,s7
    469c:	00e90733          	add	a4,s2,a4
    46a0:	3404a583          	lw	a1,832(s1)
    46a4:	012737b3          	sltu	a5,a4,s2
    46a8:	00c787b3          	add	a5,a5,a2
    46ac:	01d79793          	slli	a5,a5,0x1d
    46b0:	00375713          	srli	a4,a4,0x3
    46b4:	00e7e733          	or	a4,a5,a4
    46b8:	00158793          	addi	a5,a1,1
    46bc:	32e4ae23          	sw	a4,828(s1)
    46c0:	34f4a023          	sw	a5,832(s1)
    46c4:	fff00793          	li	a5,-1
    46c8:	04f69e63          	bne	a3,a5,4724 <service_frame+0x6f4>
    46cc:	01042683          	lw	a3,16(s0)
    46d0:	00042703          	lw	a4,0(s0)
    46d4:	00369793          	slli	a5,a3,0x3
    46d8:	00f486b3          	add	a3,s1,a5
    46dc:	0046a583          	lw	a1,4(a3)
    46e0:	0006a603          	lw	a2,0(a3)
    46e4:	08058a63          	beqz	a1,4778 <service_frame+0x748>
    46e8:	03872583          	lw	a1,56(a4)
    46ec:	40c585b3          	sub	a1,a1,a2
    46f0:	0205c063          	bltz	a1,4710 <service_frame+0x6e0>
    46f4:	0ff0000f          	fence
    46f8:	08472583          	lw	a1,132(a4)
    46fc:	08072703          	lw	a4,128(a4)
    4700:	04058e63          	beqz	a1,475c <service_frame+0x72c>
    4704:	40e60633          	sub	a2,a2,a4
    4708:	04064a63          	bltz	a2,475c <service_frame+0x72c>
    470c:	0006a223          	sw	zero,4(a3)
    4710:	00a00513          	li	a0,10
    4714:	8f9ff0ef          	jal	ra,400c <stop>
    4718:	32a4aa23          	sw	a0,820(s1)
    471c:	3204ac23          	sw	zero,824(s1)
    4720:	3204ae23          	sw	zero,828(s1)
    4724:	00168693          	addi	a3,a3,1
    4728:	32d4a823          	sw	a3,816(s1)
    472c:	fa1ff06f          	j	46cc <service_frame+0x69c>
    4730:	00100613          	li	a2,1
    4734:	ed5ff06f          	j	4608 <service_frame+0x5d8>
    4738:	40e686b3          	sub	a3,a3,a4
    473c:	e406c4e3          	bltz	a3,4584 <service_frame+0x554>
    4740:	00900513          	li	a0,9
    4744:	8c9ff0ef          	jal	ra,400c <stop>
    4748:	00100793          	li	a5,1
    474c:	36f4a023          	sw	a5,864(s1)
    4750:	3764a423          	sw	s6,872(s1)
    4754:	3774a623          	sw	s7,876(s1)
    4758:	d15ff06f          	j	446c <service_frame+0x43c>
    475c:	01042683          	lw	a3,16(s0)
    4760:	00f487b3          	add	a5,s1,a5
    4764:	01348733          	add	a4,s1,s3
    4768:	0b472b03          	lw	s6,180(a4)
    476c:	00042703          	lw	a4,0(s0)
    4770:	0007a223          	sw	zero,4(a5)
    4774:	00369793          	slli	a5,a3,0x3
    4778:	00100693          	li	a3,1
    477c:	02d42223          	sw	a3,36(s0)
    4780:	03642423          	sw	s6,40(s0)
    4784:	91dff06f          	j	40a0 <service_frame+0x70>
    4788:	b2079ae3          	bnez	a5,42bc <service_frame+0x28c>
    478c:	b49ff06f          	j	42d4 <service_frame+0x2a4>
    4790:	088aa703          	lw	a4,136(s5)
    4794:	00800793          	li	a5,8
    4798:	b2f70ee3          	beq	a4,a5,42d4 <service_frame+0x2a4>
    479c:	014987b3          	add	a5,s3,s4
    47a0:	00479793          	slli	a5,a5,0x4
    47a4:	00f487b3          	add	a5,s1,a5
    47a8:	3a67c703          	lbu	a4,934(a5)
    47ac:	00e03733          	snez	a4,a4
    47b0:	00570713          	addi	a4,a4,5
    47b4:	00eaa823          	sw	a4,16(s5)
    47b8:	3787a703          	lw	a4,888(a5)
    47bc:	00eaac23          	sw	a4,24(s5)
    47c0:	3847a703          	lw	a4,900(a5)
    47c4:	02eaa423          	sw	a4,40(s5)
    47c8:	37c7a703          	lw	a4,892(a5)
    47cc:	04eaa823          	sw	a4,80(s5)
    47d0:	3807a703          	lw	a4,896(a5)
    47d4:	04eaaa23          	sw	a4,84(s5)
    47d8:	3a47d703          	lhu	a4,932(a5)
    47dc:	02eaa623          	sw	a4,44(s5)
    47e0:	3887a703          	lw	a4,904(a5)
    47e4:	08eaa623          	sw	a4,140(s5)
    47e8:	38c7a703          	lw	a4,908(a5)
    47ec:	08eaa823          	sw	a4,144(s5)
    47f0:	3907a703          	lw	a4,912(a5)
    47f4:	08eaaa23          	sw	a4,148(s5)
    47f8:	3947a703          	lw	a4,916(a5)
    47fc:	08eaac23          	sw	a4,152(s5)
    4800:	3987a703          	lw	a4,920(a5)
    4804:	08eaae23          	sw	a4,156(s5)
    4808:	39c7a703          	lw	a4,924(a5)
    480c:	0aeaa023          	sw	a4,160(s5)
    4810:	3a07a703          	lw	a4,928(a5)
    4814:	0aeaa223          	sw	a4,164(s5)
    4818:	3a77c783          	lbu	a5,935(a5)
    481c:	0cfaa623          	sw	a5,204(s5)
    4820:	0ff0000f          	fence
    4824:	00100713          	li	a4,1
    4828:	02eaa823          	sw	a4,48(s5)
    482c:	0ff0000f          	fence
    4830:	034aa783          	lw	a5,52(s5)
    4834:	01648b33          	add	s6,s1,s6
    4838:	03042583          	lw	a1,48(s0)
    483c:	00f12423          	sw	a5,8(sp)
    4840:	00fb2023          	sw	a5,0(s6)
    4844:	00eb2223          	sw	a4,4(s6)
    4848:	f8b0c637          	lui	a2,0xf8b0c
    484c:	ff862683          	lw	a3,-8(a2) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3408>
    4850:	02c42783          	lw	a5,44(s0)
    4854:	00859513          	slli	a0,a1,0x8
    4858:	00a484b3          	add	s1,s1,a0
    485c:	417686b3          	sub	a3,a3,s7
    4860:	0cd4a423          	sw	a3,200(s1)
    4864:	00178793          	addi	a5,a5,1
    4868:	02f42623          	sw	a5,44(s0)
    486c:	0af4a023          	sw	a5,160(s1)
    4870:	00b42823          	sw	a1,16(s0)
    4874:	00e42a23          	sw	a4,20(s0)
    4878:	02042a23          	sw	zero,52(s0)
    487c:	02042223          	sw	zero,36(s0)
    4880:	ff862783          	lw	a5,-8(a2)
    4884:	00f42e23          	sw	a5,28(s0)
    4888:	879ff06f          	j	4100 <service_frame+0xd0>
    488c:	415b87b3          	sub	a5,s7,s5
    4890:	014787b3          	add	a5,a5,s4
    4894:	00e78733          	add	a4,a5,a4
    4898:	00f737b3          	sltu	a5,a4,a5
    489c:	00c787b3          	add	a5,a5,a2
    48a0:	01d79793          	slli	a5,a5,0x1d
    48a4:	00375713          	srli	a4,a4,0x3
    48a8:	00e7e733          	or	a4,a5,a4
    48ac:	32e4ae23          	sw	a4,828(s1)
    48b0:	e15ff06f          	j	46c4 <service_frame+0x694>
    48b4:	00f00513          	li	a0,15
    48b8:	f54ff0ef          	jal	ra,400c <stop>
    48bc:	00c00513          	li	a0,12
    48c0:	f4cff0ef          	jal	ra,400c <stop>
    48c4:	00042703          	lw	a4,0(s0)
    48c8:	00891993          	slli	s3,s2,0x8
    48cc:	00391793          	slli	a5,s2,0x3
    48d0:	fd0ff06f          	j	40a0 <service_frame+0x70>

000048d4 <__udivdi3>:
    48d4:	00060813          	mv	a6,a2
    48d8:	00050893          	mv	a7,a0
    48dc:	00058713          	mv	a4,a1
    48e0:	0e069263          	bnez	a3,49c4 <__udivdi3+0xf0>
    48e4:	14c5f263          	bgeu	a1,a2,4a28 <__udivdi3+0x154>
    48e8:	000107b7          	lui	a5,0x10
    48ec:	20f66263          	bltu	a2,a5,4af0 <__udivdi3+0x21c>
    48f0:	010007b7          	lui	a5,0x1000
    48f4:	00f637b3          	sltu	a5,a2,a5
    48f8:	40f007b3          	neg	a5,a5
    48fc:	ff87f793          	andi	a5,a5,-8
    4900:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe7428>
    4904:	00f65333          	srl	t1,a2,a5
    4908:	00001697          	auipc	a3,0x1
    490c:	d9468693          	addi	a3,a3,-620 # 569c <__clz_tab>
    4910:	006686b3          	add	a3,a3,t1
    4914:	0006c683          	lbu	a3,0(a3)
    4918:	02000313          	li	t1,32
    491c:	00f687b3          	add	a5,a3,a5
    4920:	40f306b3          	sub	a3,t1,a5
    4924:	00f30c63          	beq	t1,a5,493c <__udivdi3+0x68>
    4928:	00d59733          	sll	a4,a1,a3
    492c:	00f557b3          	srl	a5,a0,a5
    4930:	00d61833          	sll	a6,a2,a3
    4934:	00e7e733          	or	a4,a5,a4
    4938:	00d518b3          	sll	a7,a0,a3
    493c:	01085613          	srli	a2,a6,0x10
    4940:	02c75533          	divu	a0,a4,a2
    4944:	01081693          	slli	a3,a6,0x10
    4948:	0106d693          	srli	a3,a3,0x10
    494c:	0108d793          	srli	a5,a7,0x10
    4950:	02c77733          	remu	a4,a4,a2
    4954:	02a685b3          	mul	a1,a3,a0
    4958:	01071713          	slli	a4,a4,0x10
    495c:	00e7e7b3          	or	a5,a5,a4
    4960:	00b7fc63          	bgeu	a5,a1,4978 <__udivdi3+0xa4>
    4964:	00f807b3          	add	a5,a6,a5
    4968:	fff50713          	addi	a4,a0,-1
    496c:	0107e463          	bltu	a5,a6,4974 <__udivdi3+0xa0>
    4970:	40b7e263          	bltu	a5,a1,4d74 <engine.c.abacf3a2+0x1e5>
    4974:	00070513          	mv	a0,a4
    4978:	40b787b3          	sub	a5,a5,a1
    497c:	02c7d733          	divu	a4,a5,a2
    4980:	01089893          	slli	a7,a7,0x10
    4984:	0108d893          	srli	a7,a7,0x10
    4988:	02c7f7b3          	remu	a5,a5,a2
    498c:	02e686b3          	mul	a3,a3,a4
    4990:	01079793          	slli	a5,a5,0x10
    4994:	00f8e8b3          	or	a7,a7,a5
    4998:	00d8fe63          	bgeu	a7,a3,49b4 <__udivdi3+0xe0>
    499c:	011808b3          	add	a7,a6,a7
    49a0:	fff70793          	addi	a5,a4,-1
    49a4:	0108e663          	bltu	a7,a6,49b0 <__udivdi3+0xdc>
    49a8:	ffe70713          	addi	a4,a4,-2
    49ac:	00d8e463          	bltu	a7,a3,49b4 <__udivdi3+0xe0>
    49b0:	00078713          	mv	a4,a5
    49b4:	01051513          	slli	a0,a0,0x10
    49b8:	00e56533          	or	a0,a0,a4
    49bc:	00000593          	li	a1,0
    49c0:	00008067          	ret
    49c4:	00d5f863          	bgeu	a1,a3,49d4 <__udivdi3+0x100>
    49c8:	00000593          	li	a1,0
    49cc:	00000513          	li	a0,0
    49d0:	00008067          	ret
    49d4:	000107b7          	lui	a5,0x10
    49d8:	1ef6ea63          	bltu	a3,a5,4bcc <engine.c.abacf3a2+0x3d>
    49dc:	010007b7          	lui	a5,0x1000
    49e0:	00f6b7b3          	sltu	a5,a3,a5
    49e4:	40f007b3          	neg	a5,a5
    49e8:	ff87f793          	andi	a5,a5,-8
    49ec:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe7428>
    49f0:	00f6d833          	srl	a6,a3,a5
    49f4:	00001717          	auipc	a4,0x1
    49f8:	ca870713          	addi	a4,a4,-856 # 569c <__clz_tab>
    49fc:	01070733          	add	a4,a4,a6
    4a00:	00074703          	lbu	a4,0(a4)
    4a04:	02000893          	li	a7,32
    4a08:	00f70733          	add	a4,a4,a5
    4a0c:	40e88833          	sub	a6,a7,a4
    4a10:	1ee89663          	bne	a7,a4,4bfc <engine.c.abacf3a2+0x6d>
    4a14:	32b6e463          	bltu	a3,a1,4d3c <engine.c.abacf3a2+0x1ad>
    4a18:	00c53533          	sltu	a0,a0,a2
    4a1c:	00154513          	xori	a0,a0,1
    4a20:	00000593          	li	a1,0
    4a24:	00008067          	ret
    4a28:	0c060c63          	beqz	a2,4b00 <__udivdi3+0x22c>
    4a2c:	000107b7          	lui	a5,0x10
    4a30:	2ef67c63          	bgeu	a2,a5,4d28 <engine.c.abacf3a2+0x199>
    4a34:	10063713          	sltiu	a4,a2,256
    4a38:	00174713          	xori	a4,a4,1
    4a3c:	00371713          	slli	a4,a4,0x3
    4a40:	00e656b3          	srl	a3,a2,a4
    4a44:	00001797          	auipc	a5,0x1
    4a48:	c5878793          	addi	a5,a5,-936 # 569c <__clz_tab>
    4a4c:	00d787b3          	add	a5,a5,a3
    4a50:	0007c783          	lbu	a5,0(a5)
    4a54:	02000693          	li	a3,32
    4a58:	00e787b3          	add	a5,a5,a4
    4a5c:	40f68eb3          	sub	t4,a3,a5
    4a60:	0cf69463          	bne	a3,a5,4b28 <__udivdi3+0x254>
    4a64:	40c587b3          	sub	a5,a1,a2
    4a68:	01065693          	srli	a3,a2,0x10
    4a6c:	01061613          	slli	a2,a2,0x10
    4a70:	01065613          	srli	a2,a2,0x10
    4a74:	00100593          	li	a1,1
    4a78:	02d7d533          	divu	a0,a5,a3
    4a7c:	0108d713          	srli	a4,a7,0x10
    4a80:	02d7f7b3          	remu	a5,a5,a3
    4a84:	02c50333          	mul	t1,a0,a2
    4a88:	01079793          	slli	a5,a5,0x10
    4a8c:	00f767b3          	or	a5,a4,a5
    4a90:	0067fc63          	bgeu	a5,t1,4aa8 <__udivdi3+0x1d4>
    4a94:	00f807b3          	add	a5,a6,a5
    4a98:	fff50713          	addi	a4,a0,-1
    4a9c:	0107e463          	bltu	a5,a6,4aa4 <__udivdi3+0x1d0>
    4aa0:	2c67e463          	bltu	a5,t1,4d68 <engine.c.abacf3a2+0x1d9>
    4aa4:	00070513          	mv	a0,a4
    4aa8:	406787b3          	sub	a5,a5,t1
    4aac:	02d7d733          	divu	a4,a5,a3
    4ab0:	01089893          	slli	a7,a7,0x10
    4ab4:	0108d893          	srli	a7,a7,0x10
    4ab8:	02d7f7b3          	remu	a5,a5,a3
    4abc:	02c70633          	mul	a2,a4,a2
    4ac0:	01079793          	slli	a5,a5,0x10
    4ac4:	00f8e8b3          	or	a7,a7,a5
    4ac8:	00c8fe63          	bgeu	a7,a2,4ae4 <__udivdi3+0x210>
    4acc:	011808b3          	add	a7,a6,a7
    4ad0:	fff70793          	addi	a5,a4,-1
    4ad4:	0108e663          	bltu	a7,a6,4ae0 <__udivdi3+0x20c>
    4ad8:	ffe70713          	addi	a4,a4,-2
    4adc:	00c8e463          	bltu	a7,a2,4ae4 <__udivdi3+0x210>
    4ae0:	00078713          	mv	a4,a5
    4ae4:	01051513          	slli	a0,a0,0x10
    4ae8:	00e56533          	or	a0,a0,a4
    4aec:	00008067          	ret
    4af0:	10063793          	sltiu	a5,a2,256
    4af4:	0017c793          	xori	a5,a5,1
    4af8:	00379793          	slli	a5,a5,0x3
    4afc:	e09ff06f          	j	4904 <__udivdi3+0x30>
    4b00:	00000693          	li	a3,0
    4b04:	00001797          	auipc	a5,0x1
    4b08:	b9878793          	addi	a5,a5,-1128 # 569c <__clz_tab>
    4b0c:	00d787b3          	add	a5,a5,a3
    4b10:	0007c783          	lbu	a5,0(a5)
    4b14:	00000713          	li	a4,0
    4b18:	02000693          	li	a3,32
    4b1c:	00e787b3          	add	a5,a5,a4
    4b20:	40f68eb3          	sub	t4,a3,a5
    4b24:	f4f680e3          	beq	a3,a5,4a64 <__udivdi3+0x190>
    4b28:	01d61833          	sll	a6,a2,t4
    4b2c:	00f5d333          	srl	t1,a1,a5
    4b30:	01085693          	srli	a3,a6,0x10
    4b34:	02d35e33          	divu	t3,t1,a3
    4b38:	01081613          	slli	a2,a6,0x10
    4b3c:	01d595b3          	sll	a1,a1,t4
    4b40:	01065613          	srli	a2,a2,0x10
    4b44:	00f557b3          	srl	a5,a0,a5
    4b48:	00b7e7b3          	or	a5,a5,a1
    4b4c:	0107d713          	srli	a4,a5,0x10
    4b50:	01d518b3          	sll	a7,a0,t4
    4b54:	02d37333          	remu	t1,t1,a3
    4b58:	03c605b3          	mul	a1,a2,t3
    4b5c:	01031313          	slli	t1,t1,0x10
    4b60:	00676733          	or	a4,a4,t1
    4b64:	00b77e63          	bgeu	a4,a1,4b80 <main.c.f9ff5064+0x45>
    4b68:	00e80733          	add	a4,a6,a4
    4b6c:	fffe0513          	addi	a0,t3,-1
    4b70:	1f076463          	bltu	a4,a6,4d58 <engine.c.abacf3a2+0x1c9>
    4b74:	1eb77263          	bgeu	a4,a1,4d58 <engine.c.abacf3a2+0x1c9>
    4b78:	ffee0e13          	addi	t3,t3,-2
    4b7c:	01070733          	add	a4,a4,a6
    4b80:	40b70733          	sub	a4,a4,a1
    4b84:	02d75533          	divu	a0,a4,a3
    4b88:	01079793          	slli	a5,a5,0x10
    4b8c:	0107d793          	srli	a5,a5,0x10
    4b90:	02d77733          	remu	a4,a4,a3
    4b94:	02a60333          	mul	t1,a2,a0
    4b98:	01071713          	slli	a4,a4,0x10
    4b9c:	00e7e7b3          	or	a5,a5,a4
    4ba0:	0067fe63          	bgeu	a5,t1,4bbc <engine.c.abacf3a2+0x2d>
    4ba4:	00f807b3          	add	a5,a6,a5
    4ba8:	fff50713          	addi	a4,a0,-1
    4bac:	1907ee63          	bltu	a5,a6,4d48 <engine.c.abacf3a2+0x1b9>
    4bb0:	1867fc63          	bgeu	a5,t1,4d48 <engine.c.abacf3a2+0x1b9>
    4bb4:	ffe50513          	addi	a0,a0,-2
    4bb8:	010787b3          	add	a5,a5,a6
    4bbc:	010e1593          	slli	a1,t3,0x10
    4bc0:	406787b3          	sub	a5,a5,t1
    4bc4:	00a5e5b3          	or	a1,a1,a0
    4bc8:	eb1ff06f          	j	4a78 <__udivdi3+0x1a4>
    4bcc:	1006b793          	sltiu	a5,a3,256
    4bd0:	0017c793          	xori	a5,a5,1
    4bd4:	00379793          	slli	a5,a5,0x3
    4bd8:	00f6d833          	srl	a6,a3,a5
    4bdc:	00001717          	auipc	a4,0x1
    4be0:	ac070713          	addi	a4,a4,-1344 # 569c <__clz_tab>
    4be4:	01070733          	add	a4,a4,a6
    4be8:	00074703          	lbu	a4,0(a4)
    4bec:	02000893          	li	a7,32
    4bf0:	00f70733          	add	a4,a4,a5
    4bf4:	40e88833          	sub	a6,a7,a4
    4bf8:	e0e88ee3          	beq	a7,a4,4a14 <__udivdi3+0x140>
    4bfc:	00e65e33          	srl	t3,a2,a4
    4c00:	010696b3          	sll	a3,a3,a6
    4c04:	00de6e33          	or	t3,t3,a3
    4c08:	00e5d8b3          	srl	a7,a1,a4
    4c0c:	010e5e93          	srli	t4,t3,0x10
    4c10:	03d8d7b3          	divu	a5,a7,t4
    4c14:	010e1313          	slli	t1,t3,0x10
    4c18:	010595b3          	sll	a1,a1,a6
    4c1c:	01035313          	srli	t1,t1,0x10
    4c20:	00e55733          	srl	a4,a0,a4
    4c24:	00b76733          	or	a4,a4,a1
    4c28:	01075693          	srli	a3,a4,0x10
    4c2c:	01061633          	sll	a2,a2,a6
    4c30:	03d8f8b3          	remu	a7,a7,t4
    4c34:	02f305b3          	mul	a1,t1,a5
    4c38:	01089893          	slli	a7,a7,0x10
    4c3c:	0116e6b3          	or	a3,a3,a7
    4c40:	00b6fe63          	bgeu	a3,a1,4c5c <engine.c.abacf3a2+0xcd>
    4c44:	00de06b3          	add	a3,t3,a3
    4c48:	fff78893          	addi	a7,a5,-1
    4c4c:	11c6ea63          	bltu	a3,t3,4d60 <engine.c.abacf3a2+0x1d1>
    4c50:	10b6f863          	bgeu	a3,a1,4d60 <engine.c.abacf3a2+0x1d1>
    4c54:	ffe78793          	addi	a5,a5,-2
    4c58:	01c686b3          	add	a3,a3,t3
    4c5c:	40b686b3          	sub	a3,a3,a1
    4c60:	03d6d5b3          	divu	a1,a3,t4
    4c64:	01071713          	slli	a4,a4,0x10
    4c68:	01075713          	srli	a4,a4,0x10
    4c6c:	03d6f6b3          	remu	a3,a3,t4
    4c70:	02b308b3          	mul	a7,t1,a1
    4c74:	01069693          	slli	a3,a3,0x10
    4c78:	00d76733          	or	a4,a4,a3
    4c7c:	01177e63          	bgeu	a4,a7,4c98 <engine.c.abacf3a2+0x109>
    4c80:	00ee0733          	add	a4,t3,a4
    4c84:	fff58693          	addi	a3,a1,-1
    4c88:	0dc76463          	bltu	a4,t3,4d50 <engine.c.abacf3a2+0x1c1>
    4c8c:	0d177263          	bgeu	a4,a7,4d50 <engine.c.abacf3a2+0x1c1>
    4c90:	ffe58593          	addi	a1,a1,-2
    4c94:	01c70733          	add	a4,a4,t3
    4c98:	01079793          	slli	a5,a5,0x10
    4c9c:	00010eb7          	lui	t4,0x10
    4ca0:	00b7e7b3          	or	a5,a5,a1
    4ca4:	fffe8693          	addi	a3,t4,-1 # ffff <game_runtime.c.84adc005+0x7add>
    4ca8:	00d7f5b3          	and	a1,a5,a3
    4cac:	0107d313          	srli	t1,a5,0x10
    4cb0:	00d676b3          	and	a3,a2,a3
    4cb4:	01065613          	srli	a2,a2,0x10
    4cb8:	02d58e33          	mul	t3,a1,a3
    4cbc:	41170733          	sub	a4,a4,a7
    4cc0:	02d306b3          	mul	a3,t1,a3
    4cc4:	010e5893          	srli	a7,t3,0x10
    4cc8:	02c585b3          	mul	a1,a1,a2
    4ccc:	00d585b3          	add	a1,a1,a3
    4cd0:	00b885b3          	add	a1,a7,a1
    4cd4:	02c30333          	mul	t1,t1,a2
    4cd8:	00d5f463          	bgeu	a1,a3,4ce0 <engine.c.abacf3a2+0x151>
    4cdc:	01d30333          	add	t1,t1,t4
    4ce0:	0105d693          	srli	a3,a1,0x10
    4ce4:	006686b3          	add	a3,a3,t1
    4ce8:	02d76a63          	bltu	a4,a3,4d1c <engine.c.abacf3a2+0x18d>
    4cec:	00d70863          	beq	a4,a3,4cfc <engine.c.abacf3a2+0x16d>
    4cf0:	00078513          	mv	a0,a5
    4cf4:	00000593          	li	a1,0
    4cf8:	00008067          	ret
    4cfc:	000106b7          	lui	a3,0x10
    4d00:	fff68693          	addi	a3,a3,-1 # ffff <game_runtime.c.84adc005+0x7add>
    4d04:	00d5f733          	and	a4,a1,a3
    4d08:	01071713          	slli	a4,a4,0x10
    4d0c:	00de7e33          	and	t3,t3,a3
    4d10:	01051533          	sll	a0,a0,a6
    4d14:	01c70733          	add	a4,a4,t3
    4d18:	fce57ce3          	bgeu	a0,a4,4cf0 <engine.c.abacf3a2+0x161>
    4d1c:	fff78513          	addi	a0,a5,-1
    4d20:	00000593          	li	a1,0
    4d24:	00008067          	ret
    4d28:	010007b7          	lui	a5,0x1000
    4d2c:	04f67a63          	bgeu	a2,a5,4d80 <engine.c.abacf3a2+0x1f1>
    4d30:	01065693          	srli	a3,a2,0x10
    4d34:	01000713          	li	a4,16
    4d38:	d0dff06f          	j	4a44 <__udivdi3+0x170>
    4d3c:	00000593          	li	a1,0
    4d40:	00100513          	li	a0,1
    4d44:	00008067          	ret
    4d48:	00070513          	mv	a0,a4
    4d4c:	e71ff06f          	j	4bbc <engine.c.abacf3a2+0x2d>
    4d50:	00068593          	mv	a1,a3
    4d54:	f45ff06f          	j	4c98 <engine.c.abacf3a2+0x109>
    4d58:	00050e13          	mv	t3,a0
    4d5c:	e25ff06f          	j	4b80 <main.c.f9ff5064+0x45>
    4d60:	00088793          	mv	a5,a7
    4d64:	ef9ff06f          	j	4c5c <engine.c.abacf3a2+0xcd>
    4d68:	ffe50513          	addi	a0,a0,-2
    4d6c:	010787b3          	add	a5,a5,a6
    4d70:	d39ff06f          	j	4aa8 <__udivdi3+0x1d4>
    4d74:	ffe50513          	addi	a0,a0,-2
    4d78:	010787b3          	add	a5,a5,a6
    4d7c:	bfdff06f          	j	4978 <__udivdi3+0xa4>
    4d80:	01865693          	srli	a3,a2,0x18
    4d84:	01800713          	li	a4,24
    4d88:	cbdff06f          	j	4a44 <__udivdi3+0x170>

00004d8c <__umoddi3>:
    4d8c:	00060813          	mv	a6,a2
    4d90:	00050893          	mv	a7,a0
    4d94:	00058313          	mv	t1,a1
    4d98:	00058713          	mv	a4,a1
    4d9c:	0c069a63          	bnez	a3,4e70 <__umoddi3+0xe4>
    4da0:	12c5fe63          	bgeu	a1,a2,4edc <__umoddi3+0x150>
    4da4:	000107b7          	lui	a5,0x10
    4da8:	1ef66063          	bltu	a2,a5,4f88 <display.c.d42167d6+0x2a>
    4dac:	010007b7          	lui	a5,0x1000
    4db0:	00f637b3          	sltu	a5,a2,a5
    4db4:	40f007b3          	neg	a5,a5
    4db8:	ff87f793          	andi	a5,a5,-8
    4dbc:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe7428>
    4dc0:	00f65333          	srl	t1,a2,a5
    4dc4:	00001697          	auipc	a3,0x1
    4dc8:	8d868693          	addi	a3,a3,-1832 # 569c <__clz_tab>
    4dcc:	006686b3          	add	a3,a3,t1
    4dd0:	0006c683          	lbu	a3,0(a3)
    4dd4:	02000313          	li	t1,32
    4dd8:	00f687b3          	add	a5,a3,a5
    4ddc:	40f306b3          	sub	a3,t1,a5
    4de0:	00f30c63          	beq	t1,a5,4df8 <__umoddi3+0x6c>
    4de4:	00d59733          	sll	a4,a1,a3
    4de8:	00f557b3          	srl	a5,a0,a5
    4dec:	00d61833          	sll	a6,a2,a3
    4df0:	00e7e733          	or	a4,a5,a4
    4df4:	00d518b3          	sll	a7,a0,a3
    4df8:	01085593          	srli	a1,a6,0x10
    4dfc:	02b75633          	divu	a2,a4,a1
    4e00:	01081313          	slli	t1,a6,0x10
    4e04:	01035313          	srli	t1,t1,0x10
    4e08:	0108d793          	srli	a5,a7,0x10
    4e0c:	02b77733          	remu	a4,a4,a1
    4e10:	02660633          	mul	a2,a2,t1
    4e14:	01071713          	slli	a4,a4,0x10
    4e18:	00e7e7b3          	or	a5,a5,a4
    4e1c:	00c7f863          	bgeu	a5,a2,4e2c <__umoddi3+0xa0>
    4e20:	00f807b3          	add	a5,a6,a5
    4e24:	0107e463          	bltu	a5,a6,4e2c <__umoddi3+0xa0>
    4e28:	3cc7e463          	bltu	a5,a2,51f0 <display.c.d42167d6+0x292>
    4e2c:	40c787b3          	sub	a5,a5,a2
    4e30:	02b7d733          	divu	a4,a5,a1
    4e34:	01089513          	slli	a0,a7,0x10
    4e38:	01055513          	srli	a0,a0,0x10
    4e3c:	02b7f7b3          	remu	a5,a5,a1
    4e40:	02670733          	mul	a4,a4,t1
    4e44:	01079793          	slli	a5,a5,0x10
    4e48:	00f56533          	or	a0,a0,a5
    4e4c:	00e57a63          	bgeu	a0,a4,4e60 <__umoddi3+0xd4>
    4e50:	00a80533          	add	a0,a6,a0
    4e54:	01056663          	bltu	a0,a6,4e60 <__umoddi3+0xd4>
    4e58:	00e57463          	bgeu	a0,a4,4e60 <__umoddi3+0xd4>
    4e5c:	01050533          	add	a0,a0,a6
    4e60:	40e50533          	sub	a0,a0,a4
    4e64:	00d55533          	srl	a0,a0,a3
    4e68:	00000593          	li	a1,0
    4e6c:	00008067          	ret
    4e70:	00d5f463          	bgeu	a1,a3,4e78 <__umoddi3+0xec>
    4e74:	00008067          	ret
    4e78:	000107b7          	lui	a5,0x10
    4e7c:	1cf6e863          	bltu	a3,a5,504c <display.c.d42167d6+0xee>
    4e80:	010007b7          	lui	a5,0x1000
    4e84:	00f6b7b3          	sltu	a5,a3,a5
    4e88:	40f007b3          	neg	a5,a5
    4e8c:	ff87f793          	andi	a5,a5,-8
    4e90:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe7428>
    4e94:	00f6d833          	srl	a6,a3,a5
    4e98:	00001717          	auipc	a4,0x1
    4e9c:	80470713          	addi	a4,a4,-2044 # 569c <__clz_tab>
    4ea0:	01070733          	add	a4,a4,a6
    4ea4:	00074703          	lbu	a4,0(a4)
    4ea8:	02000e13          	li	t3,32
    4eac:	00f70733          	add	a4,a4,a5
    4eb0:	40ee0833          	sub	a6,t3,a4
    4eb4:	1cee1463          	bne	t3,a4,507c <display.c.d42167d6+0x11e>
    4eb8:	00b6e463          	bltu	a3,a1,4ec0 <__umoddi3+0x134>
    4ebc:	00c56a63          	bltu	a0,a2,4ed0 <__umoddi3+0x144>
    4ec0:	40c508b3          	sub	a7,a0,a2
    4ec4:	40d586b3          	sub	a3,a1,a3
    4ec8:	01153333          	sltu	t1,a0,a7
    4ecc:	40668333          	sub	t1,a3,t1
    4ed0:	00088513          	mv	a0,a7
    4ed4:	00030593          	mv	a1,t1
    4ed8:	00008067          	ret
    4edc:	0a060e63          	beqz	a2,4f98 <display.c.d42167d6+0x3a>
    4ee0:	000107b7          	lui	a5,0x10
    4ee4:	2ef67463          	bgeu	a2,a5,51cc <display.c.d42167d6+0x26e>
    4ee8:	10063713          	sltiu	a4,a2,256
    4eec:	00174713          	xori	a4,a4,1
    4ef0:	00371713          	slli	a4,a4,0x3
    4ef4:	00e656b3          	srl	a3,a2,a4
    4ef8:	00000797          	auipc	a5,0x0
    4efc:	7a478793          	addi	a5,a5,1956 # 569c <__clz_tab>
    4f00:	00d787b3          	add	a5,a5,a3
    4f04:	0007c783          	lbu	a5,0(a5)
    4f08:	02000313          	li	t1,32
    4f0c:	00e787b3          	add	a5,a5,a4
    4f10:	40f306b3          	sub	a3,t1,a5
    4f14:	0af31663          	bne	t1,a5,4fc0 <display.c.d42167d6+0x62>
    4f18:	40c58733          	sub	a4,a1,a2
    4f1c:	01065313          	srli	t1,a2,0x10
    4f20:	01061613          	slli	a2,a2,0x10
    4f24:	01065613          	srli	a2,a2,0x10
    4f28:	026755b3          	divu	a1,a4,t1
    4f2c:	0108d793          	srli	a5,a7,0x10
    4f30:	02677733          	remu	a4,a4,t1
    4f34:	02c585b3          	mul	a1,a1,a2
    4f38:	01071713          	slli	a4,a4,0x10
    4f3c:	00e7e7b3          	or	a5,a5,a4
    4f40:	00b7fa63          	bgeu	a5,a1,4f54 <__umoddi3+0x1c8>
    4f44:	00f807b3          	add	a5,a6,a5
    4f48:	0107e663          	bltu	a5,a6,4f54 <__umoddi3+0x1c8>
    4f4c:	00b7f463          	bgeu	a5,a1,4f54 <__umoddi3+0x1c8>
    4f50:	010787b3          	add	a5,a5,a6
    4f54:	40b787b3          	sub	a5,a5,a1
    4f58:	0267d733          	divu	a4,a5,t1
    4f5c:	01089893          	slli	a7,a7,0x10
    4f60:	0108d893          	srli	a7,a7,0x10
    4f64:	0267f7b3          	remu	a5,a5,t1
    4f68:	02c70733          	mul	a4,a4,a2
    4f6c:	01079513          	slli	a0,a5,0x10
    4f70:	00a8e533          	or	a0,a7,a0
    4f74:	ece56ee3          	bltu	a0,a4,4e50 <__umoddi3+0xc4>
    4f78:	40e50533          	sub	a0,a0,a4
    4f7c:	00d55533          	srl	a0,a0,a3
    4f80:	00000593          	li	a1,0
    4f84:	00008067          	ret
    4f88:	10063793          	sltiu	a5,a2,256
    4f8c:	0017c793          	xori	a5,a5,1
    4f90:	00379793          	slli	a5,a5,0x3
    4f94:	e2dff06f          	j	4dc0 <__umoddi3+0x34>
    4f98:	00000693          	li	a3,0
    4f9c:	00000797          	auipc	a5,0x0
    4fa0:	70078793          	addi	a5,a5,1792 # 569c <__clz_tab>
    4fa4:	00d787b3          	add	a5,a5,a3
    4fa8:	0007c783          	lbu	a5,0(a5)
    4fac:	00000713          	li	a4,0
    4fb0:	02000313          	li	t1,32
    4fb4:	00e787b3          	add	a5,a5,a4
    4fb8:	40f306b3          	sub	a3,t1,a5
    4fbc:	f4f30ee3          	beq	t1,a5,4f18 <__umoddi3+0x18c>
    4fc0:	00d61833          	sll	a6,a2,a3
    4fc4:	00f5de33          	srl	t3,a1,a5
    4fc8:	01085313          	srli	t1,a6,0x10
    4fcc:	026e5eb3          	divu	t4,t3,t1
    4fd0:	01081613          	slli	a2,a6,0x10
    4fd4:	00d595b3          	sll	a1,a1,a3
    4fd8:	00f55733          	srl	a4,a0,a5
    4fdc:	01065613          	srli	a2,a2,0x10
    4fe0:	00b76733          	or	a4,a4,a1
    4fe4:	01075793          	srli	a5,a4,0x10
    4fe8:	00d518b3          	sll	a7,a0,a3
    4fec:	026e7e33          	remu	t3,t3,t1
    4ff0:	02ce85b3          	mul	a1,t4,a2
    4ff4:	010e1e13          	slli	t3,t3,0x10
    4ff8:	01c7e7b3          	or	a5,a5,t3
    4ffc:	00b7fa63          	bgeu	a5,a1,5010 <display.c.d42167d6+0xb2>
    5000:	00f807b3          	add	a5,a6,a5
    5004:	0107e663          	bltu	a5,a6,5010 <display.c.d42167d6+0xb2>
    5008:	00b7f463          	bgeu	a5,a1,5010 <display.c.d42167d6+0xb2>
    500c:	010787b3          	add	a5,a5,a6
    5010:	40b787b3          	sub	a5,a5,a1
    5014:	0267d5b3          	divu	a1,a5,t1
    5018:	01071713          	slli	a4,a4,0x10
    501c:	01075713          	srli	a4,a4,0x10
    5020:	0267f7b3          	remu	a5,a5,t1
    5024:	02c585b3          	mul	a1,a1,a2
    5028:	01079793          	slli	a5,a5,0x10
    502c:	00f76733          	or	a4,a4,a5
    5030:	00b77a63          	bgeu	a4,a1,5044 <display.c.d42167d6+0xe6>
    5034:	00e80733          	add	a4,a6,a4
    5038:	01076663          	bltu	a4,a6,5044 <display.c.d42167d6+0xe6>
    503c:	00b77463          	bgeu	a4,a1,5044 <display.c.d42167d6+0xe6>
    5040:	01070733          	add	a4,a4,a6
    5044:	40b70733          	sub	a4,a4,a1
    5048:	ee1ff06f          	j	4f28 <__umoddi3+0x19c>
    504c:	1006b793          	sltiu	a5,a3,256
    5050:	0017c793          	xori	a5,a5,1
    5054:	00379793          	slli	a5,a5,0x3
    5058:	00f6d833          	srl	a6,a3,a5
    505c:	00000717          	auipc	a4,0x0
    5060:	64070713          	addi	a4,a4,1600 # 569c <__clz_tab>
    5064:	01070733          	add	a4,a4,a6
    5068:	00074703          	lbu	a4,0(a4)
    506c:	02000e13          	li	t3,32
    5070:	00f70733          	add	a4,a4,a5
    5074:	40ee0833          	sub	a6,t3,a4
    5078:	e4ee00e3          	beq	t3,a4,4eb8 <__umoddi3+0x12c>
    507c:	010696b3          	sll	a3,a3,a6
    5080:	00e658b3          	srl	a7,a2,a4
    5084:	00d8e8b3          	or	a7,a7,a3
    5088:	00e5de33          	srl	t3,a1,a4
    508c:	0108df13          	srli	t5,a7,0x10
    5090:	03ee57b3          	divu	a5,t3,t5
    5094:	01089e93          	slli	t4,a7,0x10
    5098:	010ede93          	srli	t4,t4,0x10
    509c:	00e556b3          	srl	a3,a0,a4
    50a0:	01051333          	sll	t1,a0,a6
    50a4:	010595b3          	sll	a1,a1,a6
    50a8:	00b6e5b3          	or	a1,a3,a1
    50ac:	0105d693          	srli	a3,a1,0x10
    50b0:	01061633          	sll	a2,a2,a6
    50b4:	03ee7e33          	remu	t3,t3,t5
    50b8:	02fe8533          	mul	a0,t4,a5
    50bc:	010e1e13          	slli	t3,t3,0x10
    50c0:	01c6e6b3          	or	a3,a3,t3
    50c4:	00a6fe63          	bgeu	a3,a0,50e0 <display.c.d42167d6+0x182>
    50c8:	00d886b3          	add	a3,a7,a3
    50cc:	fff78e13          	addi	t3,a5,-1
    50d0:	1116ec63          	bltu	a3,a7,51e8 <display.c.d42167d6+0x28a>
    50d4:	10a6fa63          	bgeu	a3,a0,51e8 <display.c.d42167d6+0x28a>
    50d8:	ffe78793          	addi	a5,a5,-2
    50dc:	011686b3          	add	a3,a3,a7
    50e0:	40a686b3          	sub	a3,a3,a0
    50e4:	03e6d533          	divu	a0,a3,t5
    50e8:	01059593          	slli	a1,a1,0x10
    50ec:	0105d593          	srli	a1,a1,0x10
    50f0:	03e6f6b3          	remu	a3,a3,t5
    50f4:	02ae8eb3          	mul	t4,t4,a0
    50f8:	01069693          	slli	a3,a3,0x10
    50fc:	00d5e5b3          	or	a1,a1,a3
    5100:	01d5fe63          	bgeu	a1,t4,511c <display.c.d42167d6+0x1be>
    5104:	00b885b3          	add	a1,a7,a1
    5108:	fff50693          	addi	a3,a0,-1
    510c:	0d15ea63          	bltu	a1,a7,51e0 <display.c.d42167d6+0x282>
    5110:	0dd5f863          	bgeu	a1,t4,51e0 <display.c.d42167d6+0x282>
    5114:	ffe50513          	addi	a0,a0,-2
    5118:	011585b3          	add	a1,a1,a7
    511c:	01079693          	slli	a3,a5,0x10
    5120:	000102b7          	lui	t0,0x10
    5124:	00a6e6b3          	or	a3,a3,a0
    5128:	fff28513          	addi	a0,t0,-1 # ffff <game_runtime.c.84adc005+0x7add>
    512c:	00a6fe33          	and	t3,a3,a0
    5130:	01065f93          	srli	t6,a2,0x10
    5134:	0106d693          	srli	a3,a3,0x10
    5138:	00a67533          	and	a0,a2,a0
    513c:	02ae0f33          	mul	t5,t3,a0
    5140:	41d585b3          	sub	a1,a1,t4
    5144:	02a68533          	mul	a0,a3,a0
    5148:	010f5793          	srli	a5,t5,0x10
    514c:	03fe0e33          	mul	t3,t3,t6
    5150:	00ae0e33          	add	t3,t3,a0
    5154:	01c787b3          	add	a5,a5,t3
    5158:	03f686b3          	mul	a3,a3,t6
    515c:	00a7f463          	bgeu	a5,a0,5164 <display.c.d42167d6+0x206>
    5160:	005686b3          	add	a3,a3,t0
    5164:	00010eb7          	lui	t4,0x10
    5168:	fffe8e93          	addi	t4,t4,-1 # ffff <game_runtime.c.84adc005+0x7add>
    516c:	01d7f533          	and	a0,a5,t4
    5170:	0107de13          	srli	t3,a5,0x10
    5174:	01051513          	slli	a0,a0,0x10
    5178:	01df7f33          	and	t5,t5,t4
    517c:	00de07b3          	add	a5,t3,a3
    5180:	01e50533          	add	a0,a0,t5
    5184:	02f5e863          	bltu	a1,a5,51b4 <display.c.d42167d6+0x256>
    5188:	02f58463          	beq	a1,a5,51b0 <display.c.d42167d6+0x252>
    518c:	40a30533          	sub	a0,t1,a0
    5190:	00a33333          	sltu	t1,t1,a0
    5194:	40f585b3          	sub	a1,a1,a5
    5198:	406585b3          	sub	a1,a1,t1
    519c:	00e59733          	sll	a4,a1,a4
    51a0:	01055533          	srl	a0,a0,a6
    51a4:	00a76533          	or	a0,a4,a0
    51a8:	0105d5b3          	srl	a1,a1,a6
    51ac:	00008067          	ret
    51b0:	fca37ee3          	bgeu	t1,a0,518c <display.c.d42167d6+0x22e>
    51b4:	40c50633          	sub	a2,a0,a2
    51b8:	00c53533          	sltu	a0,a0,a2
    51bc:	011508b3          	add	a7,a0,a7
    51c0:	411787b3          	sub	a5,a5,a7
    51c4:	00060513          	mv	a0,a2
    51c8:	fc5ff06f          	j	518c <display.c.d42167d6+0x22e>
    51cc:	010007b7          	lui	a5,0x1000
    51d0:	02f67463          	bgeu	a2,a5,51f8 <display.c.d42167d6+0x29a>
    51d4:	01065693          	srli	a3,a2,0x10
    51d8:	01000713          	li	a4,16
    51dc:	d1dff06f          	j	4ef8 <__umoddi3+0x16c>
    51e0:	00068513          	mv	a0,a3
    51e4:	f39ff06f          	j	511c <display.c.d42167d6+0x1be>
    51e8:	000e0793          	mv	a5,t3
    51ec:	ef5ff06f          	j	50e0 <display.c.d42167d6+0x182>
    51f0:	010787b3          	add	a5,a5,a6
    51f4:	c39ff06f          	j	4e2c <__umoddi3+0xa0>
    51f8:	01865693          	srli	a3,a2,0x18
    51fc:	01800713          	li	a4,24
    5200:	cf9ff06f          	j	4ef8 <__umoddi3+0x16c>
