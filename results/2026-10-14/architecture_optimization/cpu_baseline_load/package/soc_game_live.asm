
C:\Users\jinch\OneDrive\Competition\FPGA\Engine\results\2026-10-14\architecture_optimization\baseline_source\build\platform_software\soc_game_live\soc_game_live.elf:     file format elf32-littleriscv


Disassembly of section .init:

00001000 <_start>:
    1000:	00005197          	auipc	gp,0x5
    1004:	f2818193          	addi	gp,gp,-216 # 5f28 <__global_pointer$>

00001008 <init>:
    1008:	00018117          	auipc	sp,0x18
    100c:	b7810113          	addi	sp,sp,-1160 # 18b80 <__freertos_irq_stack_top>
    1010:	00004517          	auipc	a0,0x4
    1014:	18c50513          	addi	a0,a0,396 # 519c <_data>
    1018:	00004597          	auipc	a1,0x4
    101c:	18458593          	addi	a1,a1,388 # 519c <_data>
    1020:	82418613          	addi	a2,gp,-2012 # 574c <__bss_start>
    1024:	00c5fc63          	bgeu	a1,a2,103c <init+0x34>
    1028:	00052283          	lw	t0,0(a0)
    102c:	0055a023          	sw	t0,0(a1)
    1030:	00450513          	addi	a0,a0,4
    1034:	00458593          	addi	a1,a1,4
    1038:	fec5e8e3          	bltu	a1,a2,1028 <init+0x20>
    103c:	82418513          	addi	a0,gp,-2012 # 574c <__bss_start>
    1040:	00017597          	auipc	a1,0x17
    1044:	b4058593          	addi	a1,a1,-1216 # 17b80 <_end>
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
    10a4:	00e7a423          	sw	a4,8(a5) # f8010008 <__freertos_irq_stack_top+0xf7ff7488>
    10a8:	00700713          	li	a4,7
    10ac:	00e7a623          	sw	a4,12(a5)
    10b0:	f81027b7          	lui	a5,0xf8102
    10b4:	0007a683          	lw	a3,0(a5) # f8102000 <__freertos_irq_stack_top+0xf80e9480>
    10b8:	504c4737          	lui	a4,0x504c4
    10bc:	15470713          	addi	a4,a4,340 # 504c4154 <__freertos_irq_stack_top+0x504ab5d4>
    10c0:	30e69063          	bne	a3,a4,13c0 <main+0x35c>
    10c4:	0047a683          	lw	a3,4(a5)
    10c8:	00010737          	lui	a4,0x10
    10cc:	00170713          	addi	a4,a4,1 # 10001 <game_runtime.c.2c9547a9+0x7b3f>
    10d0:	2ee69863          	bne	a3,a4,13c0 <main+0x35c>
    10d4:	0487a683          	lw	a3,72(a5)
    10d8:	00005737          	lui	a4,0x5
    10dc:	2ee69263          	bne	a3,a4,13c0 <main+0x35c>
    10e0:	0087a783          	lw	a5,8(a5)
    10e4:	04f12623          	sw	a5,76(sp)
    10e8:	2e078063          	beqz	a5,13c8 <main+0x364>
    10ec:	00005537          	lui	a0,0x5
    10f0:	04000793          	li	a5,64
    10f4:	00100713          	li	a4,1
    10f8:	20000693          	li	a3,512
    10fc:	00012223          	sw	zero,4(sp)
    1100:	00012023          	sw	zero,0(sp)
    1104:	00300893          	li	a7,3
    1108:	00100813          	li	a6,1
    110c:	00000613          	li	a2,0
    1110:	00000593          	li	a1,0
    1114:	22850513          	addi	a0,a0,552 # 5228 <_data+0x8c>
    1118:	421020ef          	jal	ra,3d38 <bsp_printf>
    111c:	000067b7          	lui	a5,0x6
    1120:	00012737          	lui	a4,0x12
    1124:	b3478693          	addi	a3,a5,-1228 # 5b34 <game>
    1128:	04870713          	addi	a4,a4,72 # 12048 <game_runtime.c.2c9547a9+0x9b86>
    112c:	00e68733          	add	a4,a3,a4
    1130:	b3478793          	addi	a5,a5,-1228
    1134:	0007a023          	sw	zero,0(a5)
    1138:	00478793          	addi	a5,a5,4
    113c:	fef71ce3          	bne	a4,a5,1134 <main+0xd0>
    1140:	000067b7          	lui	a5,0x6
    1144:	00012637          	lui	a2,0x12
    1148:	b3478793          	addi	a5,a5,-1228 # 5b34 <game>
    114c:	01353737          	lui	a4,0x1353
    1150:	00c785b3          	add	a1,a5,a2
    1154:	83970713          	addi	a4,a4,-1991 # 1352839 <__freertos_irq_stack_top+0x1339cb9>
    1158:	00e5a023          	sw	a4,0(a1)
    115c:	00e5a223          	sw	a4,4(a1)
    1160:	00001737          	lui	a4,0x1
    1164:	80070713          	addi	a4,a4,-2048 # 800 <CUSTOM2+0x7a5>
    1168:	000177b7          	lui	a5,0x17
    116c:	02e59b23          	sh	a4,54(a1)
    1170:	02b12423          	sw	a1,40(sp)
    1174:	00c686b3          	add	a3,a3,a2
    1178:	b3478793          	addi	a5,a5,-1228 # 16b34 <game_runtime.c.2c9547a9+0xe672>
    117c:	7ff00713          	li	a4,2047
    1180:	00e79023          	sh	a4,0(a5)
    1184:	00278793          	addi	a5,a5,2
    1188:	fff70713          	addi	a4,a4,-1
    118c:	fef69ae3          	bne	a3,a5,1180 <main+0x11c>
    1190:	02812703          	lw	a4,40(sp)
    1194:	0001e7b7          	lui	a5,0x1e
    1198:	00005537          	lui	a0,0x5
    119c:	02f72623          	sw	a5,44(a4)
    11a0:	000247b7          	lui	a5,0x24
    11a4:	02f72823          	sw	a5,48(a4)
    11a8:	30300793          	li	a5,771
    11ac:	04f71023          	sh	a5,64(a4)
    11b0:	02800793          	li	a5,40
    11b4:	02f71e23          	sh	a5,60(a4)
    11b8:	3e800793          	li	a5,1000
    11bc:	04f71223          	sh	a5,68(a4)
    11c0:	00100613          	li	a2,1
    11c4:	00100793          	li	a5,1
    11c8:	29050513          	addi	a0,a0,656 # 5290 <_data+0xf4>
    11cc:	3e800593          	li	a1,1000
    11d0:	04f70323          	sb	a5,70(a4)
    11d4:	365020ef          	jal	ra,3d38 <bsp_printf>
    11d8:	82818713          	addi	a4,gp,-2008 # 5750 <slots>
    11dc:	009007b7          	lui	a5,0x900
    11e0:	3cf72c23          	sw	a5,984(a4)
    11e4:	009107b7          	lui	a5,0x910
    11e8:	3cf72e23          	sw	a5,988(a4)
    11ec:	81018793          	addi	a5,gp,-2032 # 5738 <colors.0>
    11f0:	04f12823          	sw	a5,80(sp)
    11f4:	000037b7          	lui	a5,0x3
    11f8:	d0078793          	addi	a5,a5,-768 # 2d00 <main+0x1c9c>
    11fc:	04f12a23          	sw	a5,84(sp)
    1200:	000057b7          	lui	a5,0x5
    1204:	38478793          	addi	a5,a5,900 # 5384 <scene.c.ea6cca0d+0x65>
    1208:	04f12223          	sw	a5,68(sp)
    120c:	000057b7          	lui	a5,0x5
    1210:	37870893          	addi	a7,a4,888
    1214:	3d878793          	addi	a5,a5,984 # 53d8 <sine>
    1218:	04e12423          	sw	a4,72(sp)
    121c:	3e072023          	sw	zero,992(a4)
    1220:	00000513          	li	a0,0
    1224:	00810e37          	lui	t3,0x810
    1228:	01400c13          	li	s8,20
    122c:	00900d13          	li	s10,9
    1230:	02f12223          	sw	a5,36(sp)
    1234:	00088613          	mv	a2,a7
    1238:	05012783          	lw	a5,80(sp)
    123c:	ffe00693          	li	a3,-2
    1240:	02d12023          	sw	a3,32(sp)
    1244:	02f12623          	sw	a5,44(sp)
    1248:	00000d93          	li	s11,0
    124c:	000e0793          	mv	a5,t3
    1250:	000e0493          	mv	s1,t3
    1254:	ff700893          	li	a7,-9
    1258:	00050e13          	mv	t3,a0
    125c:	fea00713          	li	a4,-22
    1260:	00000f93          	li	t6,0
    1264:	02f00c93          	li	s9,47
    1268:	00060513          	mv	a0,a2
    126c:	220d8e63          	beqz	s11,14a8 <main+0x444>
    1270:	01300693          	li	a3,19
    1274:	44dd8c63          	beq	s11,a3,16cc <main+0x668>
    1278:	6b8d8e63          	beq	s11,s8,1934 <main+0x8d0>
    127c:	00100693          	li	a3,1
    1280:	70dd8863          	beq	s11,a3,1990 <main+0x92c>
    1284:	00600693          	li	a3,6
    1288:	44dd9a63          	bne	s11,a3,16dc <main+0x678>
    128c:	ffd00813          	li	a6,-3
    1290:	01800b93          	li	s7,24
    1294:	00800313          	li	t1,8
    1298:	00131693          	slli	a3,t1,0x1
    129c:	00f68693          	addi	a3,a3,15
    12a0:	ff06fa93          	andi	s5,a3,-16
    12a4:	037a85b3          	mul	a1,s5,s7
    12a8:	07f58593          	addi	a1,a1,127
    12ac:	f805f593          	andi	a1,a1,-128
    12b0:	01f586b3          	add	a3,a1,t6
    12b4:	0000c637          	lui	a2,0xc
    12b8:	46d66a63          	bltu	a2,a3,172c <main+0x6c8>
    12bc:	00010637          	lui	a2,0x10
    12c0:	fff60613          	addi	a2,a2,-1 # ffff <game_runtime.c.2c9547a9+0x7b3d>
    12c4:	010b9e93          	slli	t4,s7,0x10
    12c8:	00c37633          	and	a2,t1,a2
    12cc:	01d66633          	or	a2,a2,t4
    12d0:	00c7a423          	sw	a2,8(a5)
    12d4:	81f00613          	li	a2,-2017
    12d8:	00800f37          	lui	t5,0x800
    12dc:	00c79623          	sh	a2,12(a5)
    12e0:	f0100613          	li	a2,-255
    12e4:	01ef80b3          	add	ra,t6,t5
    12e8:	00c79723          	sh	a2,14(a5)
    12ec:	00100613          	li	a2,1
    12f0:	00c7a823          	sw	a2,16(a5)
    12f4:	0017a023          	sw	ra,0(a5)
    12f8:	0157a223          	sw	s5,4(a5)
    12fc:	0007aa23          	sw	zero,20(a5)
    1300:	0007ac23          	sw	zero,24(a5)
    1304:	0007ae23          	sw	zero,28(a5)
    1308:	00b085b3          	add	a1,ra,a1
    130c:	00008613          	mv	a2,ra
    1310:	00060023          	sb	zero,0(a2)
    1314:	00160613          	addi	a2,a2,1
    1318:	fec59ce3          	bne	a1,a2,1310 <main+0x2ac>
    131c:	04412e83          	lw	t4,68(sp)
    1320:	002d9393          	slli	t2,s11,0x2
    1324:	00371593          	slli	a1,a4,0x3
    1328:	01d383b3          	add	t2,t2,t4
    132c:	02412e83          	lw	t4,36(sp)
    1330:	00181293          	slli	t0,a6,0x1
    1334:	00e585b3          	add	a1,a1,a4
    1338:	005e82b3          	add	t0,t4,t0
    133c:	ffc00f93          	li	t6,-4
    1340:	00000f13          	li	t5,0
    1344:	00000613          	li	a2,0
    1348:	00600b13          	li	s6,6
    134c:	00be8eb3          	add	t4,t4,a1
    1350:	00048a13          	mv	s4,s1
    1354:	00050993          	mv	s3,a0
    1358:	03112823          	sw	a7,48(sp)
    135c:	02f12a23          	sw	a5,52(sp)
    1360:	02e12c23          	sw	a4,56(sp)
    1364:	02d12e23          	sw	a3,60(sp)
    1368:	05c12023          	sw	t3,64(sp)
    136c:	00008913          	mv	s2,ra
    1370:	00265e13          	srli	t3,a2,0x2
    1374:	001e1793          	slli	a5,t3,0x1
    1378:	01c787b3          	add	a5,a5,t3
    137c:	00e00513          	li	a0,14
    1380:	40f50533          	sub	a0,a0,a5
    1384:	00165093          	srli	ra,a2,0x1
    1388:	01e90733          	add	a4,s2,t5
    138c:	ff000693          	li	a3,-16
    1390:	00000793          	li	a5,0
    1394:	01500893          	li	a7,21
    1398:	ff860593          	addi	a1,a2,-8
    139c:	00112a23          	sw	ra,20(sp)
    13a0:	01c12c23          	sw	t3,24(sp)
    13a4:	00050493          	mv	s1,a0
    13a8:	1db8ea63          	bltu	a7,s11,157c <main+0x518>
    13ac:	271d8663          	beq	s11,a7,1618 <main+0x5b4>
    13b0:	250d7263          	bgeu	s10,a6,15f4 <main+0x590>
    13b4:	01bc6e63          	bltu	s8,s11,13d0 <main+0x36c>
    13b8:	0003a503          	lw	a0,0(t2)
    13bc:	00050067          	jr	a0
    13c0:	00200513          	li	a0,2
    13c4:	3e1020ef          	jal	ra,3fa4 <stop>
    13c8:	00300513          	li	a0,3
    13cc:	3d9020ef          	jal	ra,3fa4 <stop>
    13d0:	02b58533          	mul	a0,a1,a1
    13d4:	00070e13          	mv	t3,a4
    13d8:	ff878713          	addi	a4,a5,-8
    13dc:	02012403          	lw	s0,32(sp)
    13e0:	02e700b3          	mul	ra,a4,a4
    13e4:	00a080b3          	add	ra,ra,a0
    13e8:	00112e23          	sw	ra,28(sp)
    13ec:	00300093          	li	ra,3
    13f0:	2280fa63          	bgeu	ra,s0,1624 <main+0x5c0>
    13f4:	00700093          	li	ra,7
    13f8:	261d8863          	beq	s11,ra,1668 <main+0x604>
    13fc:	01c12083          	lw	ra,28(sp)
    1400:	03000513          	li	a0,48
    1404:	000e0713          	mv	a4,t3
    1408:	24155463          	bge	a0,ra,1650 <main+0x5ec>
    140c:	0f800513          	li	a0,248
    1410:	01f00e13          	li	t3,31
    1414:	0180006f          	j	142c <main+0x3c8>
    1418:	ff478513          	addi	a0,a5,-12
    141c:	00700e13          	li	t3,7
    1420:	feae76e3          	bgeu	t3,a0,140c <main+0x3a8>
    1424:	0ff00513          	li	a0,255
    1428:	0c000e13          	li	t3,192
    142c:	01c70023          	sb	t3,0(a4)
    1430:	00a700a3          	sb	a0,1(a4)
    1434:	00178793          	addi	a5,a5,1
    1438:	00270713          	addi	a4,a4,2
    143c:	00168693          	addi	a3,a3,1
    1440:	f6f314e3          	bne	t1,a5,13a8 <main+0x344>
    1444:	00160613          	addi	a2,a2,1
    1448:	015f0f33          	add	t5,t5,s5
    144c:	001f8f93          	addi	t6,t6,1
    1450:	f2cb90e3          	bne	s7,a2,1370 <main+0x30c>
    1454:	02c12583          	lw	a1,44(sp)
    1458:	03012883          	lw	a7,48(sp)
    145c:	03412783          	lw	a5,52(sp)
    1460:	00258593          	addi	a1,a1,2
    1464:	02b12623          	sw	a1,44(sp)
    1468:	02012583          	lw	a1,32(sp)
    146c:	03812703          	lw	a4,56(sp)
    1470:	001d8d93          	addi	s11,s11,1
    1474:	00158593          	addi	a1,a1,1
    1478:	01a00613          	li	a2,26
    147c:	02b12023          	sw	a1,32(sp)
    1480:	03c12683          	lw	a3,60(sp)
    1484:	04012e03          	lw	t3,64(sp)
    1488:	000a0493          	mv	s1,s4
    148c:	00098513          	mv	a0,s3
    1490:	00170713          	addi	a4,a4,1
    1494:	02078793          	addi	a5,a5,32
    1498:	00188893          	addi	a7,a7,1
    149c:	28cd8c63          	beq	s11,a2,1734 <main+0x6d0>
    14a0:	00068f93          	mv	t6,a3
    14a4:	dc0d96e3          	bnez	s11,1270 <main+0x20c>
    14a8:	ff700813          	li	a6,-9
    14ac:	02000b93          	li	s7,32
    14b0:	02000313          	li	t1,32
    14b4:	de5ff06f          	j	1298 <main+0x234>
    14b8:	ffe78513          	addi	a0,a5,-2
    14bc:	00300e13          	li	t3,3
    14c0:	f4ae66e3          	bltu	t3,a0,140c <main+0x3a8>
    14c4:	07f00513          	li	a0,127
    14c8:	0ff00e13          	li	t3,255
    14cc:	f61ff06f          	j	142c <main+0x3c8>
    14d0:	fe060e13          	addi	t3,a2,-32
    14d4:	03ce0e33          	mul	t3,t3,t3
    14d8:	2a300093          	li	ra,675
    14dc:	fe078513          	addi	a0,a5,-32
    14e0:	02a50533          	mul	a0,a0,a0
    14e4:	01c50533          	add	a0,a0,t3
    14e8:	f2a0c2e3          	blt	ra,a0,140c <main+0x3a8>
    14ec:	0ff00413          	li	s0,255
    14f0:	16a45663          	bge	s0,a0,165c <main+0x5f8>
    14f4:	01f00513          	li	a0,31
    14f8:	00a70023          	sb	a0,0(a4)
    14fc:	07800513          	li	a0,120
    1500:	00a700a3          	sb	a0,1(a4)
    1504:	00178793          	addi	a5,a5,1
    1508:	00270713          	addi	a4,a4,2
    150c:	00168693          	addi	a3,a3,1
    1510:	fcf316e3          	bne	t1,a5,14dc <main+0x478>
    1514:	00160613          	addi	a2,a2,1
    1518:	015f0f33          	add	t5,t5,s5
    151c:	001f8f93          	addi	t6,t6,1
    1520:	e4cb98e3          	bne	s7,a2,1370 <main+0x30c>
    1524:	f31ff06f          	j	1454 <main+0x3f0>
    1528:	01812e03          	lw	t3,24(sp)
    152c:	ff800513          	li	a0,-8
    1530:	00700593          	li	a1,7
    1534:	01f00893          	li	a7,31
    1538:	0027d693          	srli	a3,a5,0x2
    153c:	02de0463          	beq	t3,a3,1564 <main+0x500>
    1540:	00de06b3          	add	a3,t3,a3
    1544:	02b68063          	beq	a3,a1,1564 <main+0x500>
    1548:	01170023          	sb	a7,0(a4)
    154c:	00a700a3          	sb	a0,1(a4)
    1550:	00178793          	addi	a5,a5,1
    1554:	00270713          	addi	a4,a4,2
    1558:	eef306e3          	beq	t1,a5,1444 <main+0x3e0>
    155c:	0027d693          	srli	a3,a5,0x2
    1560:	fede10e3          	bne	t3,a3,1540 <main+0x4dc>
    1564:	00070023          	sb	zero,0(a4)
    1568:	00a700a3          	sb	a0,1(a4)
    156c:	00178793          	addi	a5,a5,1
    1570:	00270713          	addi	a4,a4,2
    1574:	fcf312e3          	bne	t1,a5,1538 <main+0x4d4>
    1578:	ecdff06f          	j	1444 <main+0x3e0>
    157c:	e8fce8e3          	bltu	s9,a5,140c <main+0x3a8>
    1580:	0367d533          	divu	a0,a5,s6
    1584:	00ae8533          	add	a0,t4,a0
    1588:	08454503          	lbu	a0,132(a0)
    158c:	e80500e3          	beqz	a0,140c <main+0x3a8>
    1590:	00d00e13          	li	t3,13
    1594:	e6ce6ce3          	bltu	t3,a2,140c <main+0x3a8>
    1598:	00600e13          	li	t3,6
    159c:	03c7fe33          	remu	t3,a5,t3
    15a0:	00500093          	li	ra,5
    15a4:	e61e04e3          	beq	t3,ra,140c <main+0x3a8>
    15a8:	fbf50513          	addi	a0,a0,-65
    15ac:	00351093          	slli	ra,a0,0x3
    15b0:	40a08533          	sub	a0,ra,a0
    15b4:	02412083          	lw	ra,36(sp)
    15b8:	00a08533          	add	a0,ra,a0
    15bc:	01412083          	lw	ra,20(sp)
    15c0:	00150533          	add	a0,a0,ra
    15c4:	0a854503          	lbu	a0,168(a0)
    15c8:	01000093          	li	ra,16
    15cc:	01c0d0b3          	srl	ra,ra,t3
    15d0:	00157533          	and	a0,a0,ra
    15d4:	e2050ce3          	beqz	a0,140c <main+0x3a8>
    15d8:	01600093          	li	ra,22
    15dc:	0fd00513          	li	a0,253
    15e0:	02000e13          	li	t3,32
    15e4:	e41d94e3          	bne	s11,ra,142c <main+0x3c8>
    15e8:	00700513          	li	a0,7
    15ec:	0e000e13          	li	t3,224
    15f0:	e3dff06f          	j	142c <main+0x3c8>
    15f4:	1602d503          	lhu	a0,352(t0)
    15f8:	0027de13          	srli	t3,a5,0x2
    15fc:	41c48e33          	sub	t3,s1,t3
    1600:	41c55533          	sra	a0,a0,t3
    1604:	00157513          	andi	a0,a0,1
    1608:	e00502e3          	beqz	a0,140c <main+0x3a8>
    160c:	0cf00513          	li	a0,207
    1610:	0fb00e13          	li	t3,251
    1614:	e19ff06f          	j	142c <main+0x3c8>
    1618:	03900513          	li	a0,57
    161c:	0c900e13          	li	t3,201
    1620:	e0dff06f          	j	142c <main+0x3c8>
    1624:	01c12083          	lw	ra,28(sp)
    1628:	03100513          	li	a0,49
    162c:	000e0713          	mv	a4,t3
    1630:	dc154ee3          	blt	a0,ra,140c <main+0x3a8>
    1634:	00800513          	li	a0,8
    1638:	06155c63          	bge	a0,ra,16b0 <main+0x64c>
    163c:	02c12503          	lw	a0,44(sp)
    1640:	ffc55503          	lhu	a0,-4(a0)
    1644:	0ff57e13          	zext.b	t3,a0
    1648:	00855513          	srli	a0,a0,0x8
    164c:	de1ff06f          	j	142c <main+0x3c8>
    1650:	0ff00513          	li	a0,255
    1654:	0e000e13          	li	t3,224
    1658:	dd5ff06f          	j	142c <main+0x3c8>
    165c:	00070023          	sb	zero,0(a4)
    1660:	ffd00513          	li	a0,-3
    1664:	e9dff06f          	j	1500 <main+0x49c>
    1668:	41f75093          	srai	ra,a4,0x1f
    166c:	00e0c433          	xor	s0,ra,a4
    1670:	41f5d713          	srai	a4,a1,0x1f
    1674:	401400b3          	sub	ra,s0,ra
    1678:	00812e23          	sw	s0,28(sp)
    167c:	00b74433          	xor	s0,a4,a1
    1680:	40e40733          	sub	a4,s0,a4
    1684:	00e080b3          	add	ra,ra,a4
    1688:	021dca63          	blt	s11,ra,16bc <main+0x658>
    168c:	07f00713          	li	a4,127
    1690:	00ee0023          	sb	a4,0(t3) # 810000 <__freertos_irq_stack_top+0x7f7480>
    1694:	00600713          	li	a4,6
    1698:	00ee00a3          	sb	a4,1(t3)
    169c:	00178793          	addi	a5,a5,1
    16a0:	002e0e13          	addi	t3,t3,2
    16a4:	00168693          	addi	a3,a3,1
    16a8:	d2f318e3          	bne	t1,a5,13d8 <main+0x374>
    16ac:	d99ff06f          	j	1444 <main+0x3e0>
    16b0:	0ff00513          	li	a0,255
    16b4:	0ff00e13          	li	t3,255
    16b8:	d75ff06f          	j	142c <main+0x3c8>
    16bc:	01f00713          	li	a4,31
    16c0:	00ee0023          	sb	a4,0(t3)
    16c4:	ff800713          	li	a4,-8
    16c8:	fd1ff06f          	j	1698 <main+0x634>
    16cc:	00088813          	mv	a6,a7
    16d0:	02000b93          	li	s7,32
    16d4:	02000313          	li	t1,32
    16d8:	bc1ff06f          	j	1298 <main+0x234>
    16dc:	1d1d7ce3          	bgeu	s10,a7,20b4 <main+0x1050>
    16e0:	01500693          	li	a3,21
    16e4:	00088813          	mv	a6,a7
    16e8:	00dd9c63          	bne	s11,a3,1700 <main+0x69c>
    16ec:	05412583          	lw	a1,84(sp)
    16f0:	01000a93          	li	s5,16
    16f4:	2d000b93          	li	s7,720
    16f8:	00400313          	li	t1,4
    16fc:	bb5ff06f          	j	12b0 <main+0x24c>
    1700:	01000b93          	li	s7,16
    1704:	01000313          	li	t1,16
    1708:	b9b6f8e3          	bgeu	a3,s11,1298 <main+0x234>
    170c:	000016b7          	lui	a3,0x1
    1710:	80068593          	addi	a1,a3,-2048 # 800 <CUSTOM2+0x7a5>
    1714:	01f586b3          	add	a3,a1,t6
    1718:	0000c637          	lui	a2,0xc
    171c:	08000a93          	li	s5,128
    1720:	01000b93          	li	s7,16
    1724:	04000313          	li	t1,64
    1728:	b8d67ae3          	bgeu	a2,a3,12bc <main+0x258>
    172c:	00400513          	li	a0,4
    1730:	075020ef          	jal	ra,3fa4 <stop>
    1734:	000107b7          	lui	a5,0x10
    1738:	40d78b33          	sub	s6,a5,a3
    173c:	02412783          	lw	a5,36(sp)
    1740:	00098613          	mv	a2,s3
    1744:	008009b7          	lui	s3,0x800
    1748:	1747ae83          	lw	t4,372(a5) # 10174 <game_runtime.c.2c9547a9+0x7cb2>
    174c:	17478493          	addi	s1,a5,372
    1750:	013689b3          	add	s3,a3,s3
    1754:	000ec783          	lbu	a5,0(t4)
    1758:	340a0713          	addi	a4,s4,832
    175c:	400a0a93          	addi	s5,s4,1024
    1760:	00000293          	li	t0,0
    1764:	10000db7          	lui	s11,0x10000
    1768:	01000093          	li	ra,16
    176c:	81f00c93          	li	s9,-2017
    1770:	01900f93          	li	t6,25
    1774:	00d00913          	li	s2,13
    1778:	000a0813          	mv	a6,s4
    177c:	000e0b93          	mv	s7,t3
    1780:	00060513          	mv	a0,a2
    1784:	00000593          	li	a1,0
    1788:	18078a63          	beqz	a5,191c <main+0x8b8>
    178c:	00158593          	addi	a1,a1,1
    1790:	00be87b3          	add	a5,t4,a1
    1794:	0007c783          	lbu	a5,0(a5)
    1798:	fe079ae3          	bnez	a5,178c <main+0x728>
    179c:	00159893          	slli	a7,a1,0x1
    17a0:	00b888b3          	add	a7,a7,a1
    17a4:	00389393          	slli	t2,a7,0x3
    17a8:	00f38393          	addi	t2,t2,15
    17ac:	ff03f393          	andi	t2,t2,-16
    17b0:	00439313          	slli	t1,t2,0x4
    17b4:	005306b3          	add	a3,t1,t0
    17b8:	00289893          	slli	a7,a7,0x2
    17bc:	f6db68e3          	bltu	s6,a3,172c <main+0x6c8>
    17c0:	006987b3          	add	a5,s3,t1
    17c4:	00578633          	add	a2,a5,t0
    17c8:	0137be33          	sltu	t3,a5,s3
    17cc:	00f637b3          	sltu	a5,a2,a5
    17d0:	01c787b3          	add	a5,a5,t3
    17d4:	f4079ce3          	bnez	a5,172c <main+0x6c8>
    17d8:	f4cdeae3          	bltu	s11,a2,172c <main+0x6c8>
    17dc:	f0100793          	li	a5,-255
    17e0:	00598f33          	add	t5,s3,t0
    17e4:	00f71723          	sh	a5,14(a4)
    17e8:	00100793          	li	a5,1
    17ec:	00f72823          	sw	a5,16(a4)
    17f0:	01e72023          	sw	t5,0(a4)
    17f4:	00772223          	sw	t2,4(a4)
    17f8:	01171423          	sh	a7,8(a4)
    17fc:	00171523          	sh	ra,10(a4)
    1800:	01971623          	sh	s9,12(a4)
    1804:	00072a23          	sw	zero,20(a4)
    1808:	00072c23          	sw	zero,24(a4)
    180c:	00072e23          	sw	zero,28(a4)
    1810:	000f0793          	mv	a5,t5
    1814:	006f0633          	add	a2,t5,t1
    1818:	00030863          	beqz	t1,1828 <main+0x7c4>
    181c:	00078023          	sb	zero,0(a5)
    1820:	00178793          	addi	a5,a5,1
    1824:	fef61ce3          	bne	a2,a5,181c <main+0x7b8>
    1828:	00000e13          	li	t3,0
    182c:	00000313          	li	t1,0
    1830:	00c00613          	li	a2,12
    1834:	0c088463          	beqz	a7,18fc <main+0x898>
    1838:	01012e23          	sw	a6,28(sp)
    183c:	00068293          	mv	t0,a3
    1840:	00135a13          	srli	s4,t1,0x1
    1844:	01cf06b3          	add	a3,t5,t3
    1848:	00000793          	li	a5,0
    184c:	01c12a23          	sw	t3,20(sp)
    1850:	01412c23          	sw	s4,24(sp)
    1854:	06c0006f          	j	18c0 <main+0x85c>
    1858:	02c7f833          	remu	a6,a5,a2
    185c:	070d6663          	bltu	s10,a6,18c8 <main+0x864>
    1860:	01ce8e33          	add	t3,t4,t3
    1864:	000e4e03          	lbu	t3,0(t3)
    1868:	fbfe0e13          	addi	t3,t3,-65
    186c:	0ffe7a13          	zext.b	s4,t3
    1870:	054fec63          	bltu	t6,s4,18c8 <main+0x864>
    1874:	04696a63          	bltu	s2,t1,18c8 <main+0x864>
    1878:	02412403          	lw	s0,36(sp)
    187c:	003e1a13          	slli	s4,t3,0x3
    1880:	41ca0e33          	sub	t3,s4,t3
    1884:	01c40e33          	add	t3,s0,t3
    1888:	01812403          	lw	s0,24(sp)
    188c:	00185813          	srli	a6,a6,0x1
    1890:	0100d833          	srl	a6,ra,a6
    1894:	008e0e33          	add	t3,t3,s0
    1898:	18ce4e03          	lbu	t3,396(t3)
    189c:	010e7e33          	and	t3,t3,a6
    18a0:	020e0463          	beqz	t3,18c8 <main+0x864>
    18a4:	00700813          	li	a6,7
    18a8:	0ff00e13          	li	t3,255
    18ac:	01c68023          	sb	t3,0(a3)
    18b0:	010680a3          	sb	a6,1(a3)
    18b4:	00178793          	addi	a5,a5,1
    18b8:	00268693          	addi	a3,a3,2
    18bc:	03178463          	beq	a5,a7,18e4 <main+0x880>
    18c0:	02c7de33          	divu	t3,a5,a2
    18c4:	f8be6ae3          	bltu	t3,a1,1858 <main+0x7f4>
    18c8:	0f800813          	li	a6,248
    18cc:	01f00e13          	li	t3,31
    18d0:	01c68023          	sb	t3,0(a3)
    18d4:	010680a3          	sb	a6,1(a3)
    18d8:	00178793          	addi	a5,a5,1
    18dc:	00268693          	addi	a3,a3,2
    18e0:	ff1790e3          	bne	a5,a7,18c0 <main+0x85c>
    18e4:	01412e03          	lw	t3,20(sp)
    18e8:	00130313          	addi	t1,t1,1
    18ec:	007e0e33          	add	t3,t3,t2
    18f0:	f41318e3          	bne	t1,ra,1840 <main+0x7dc>
    18f4:	01c12803          	lw	a6,28(sp)
    18f8:	00028693          	mv	a3,t0
    18fc:	02070713          	addi	a4,a4,32
    1900:	00448493          	addi	s1,s1,4
    1904:	04ea8063          	beq	s5,a4,1944 <main+0x8e0>
    1908:	0004ae83          	lw	t4,0(s1)
    190c:	00068293          	mv	t0,a3
    1910:	00000593          	li	a1,0
    1914:	000ec783          	lbu	a5,0(t4)
    1918:	e6079ae3          	bnez	a5,178c <main+0x728>
    191c:	e05b68e3          	bltu	s6,t0,172c <main+0x6c8>
    1920:	00028693          	mv	a3,t0
    1924:	00000313          	li	t1,0
    1928:	00000393          	li	t2,0
    192c:	00000893          	li	a7,0
    1930:	eadff06f          	j	17dc <main+0x778>
    1934:	00b00813          	li	a6,11
    1938:	02000b93          	li	s7,32
    193c:	02000313          	li	t1,32
    1940:	959ff06f          	j	1298 <main+0x234>
    1944:	000096b7          	lui	a3,0x9
    1948:	0000c737          	lui	a4,0xc
    194c:	000017b7          	lui	a5,0x1
    1950:	00d806b3          	add	a3,a6,a3
    1954:	00e80733          	add	a4,a6,a4
    1958:	84178793          	addi	a5,a5,-1983 # 841 <CUSTOM2+0x7e6>
    195c:	02000593          	li	a1,32
    1960:	01052823          	sw	a6,16(a0)
    1964:	00b52a23          	sw	a1,20(a0)
    1968:	01552c23          	sw	s5,24(a0)
    196c:	02d52023          	sw	a3,32(a0)
    1970:	02e52223          	sw	a4,36(a0)
    1974:	02f51623          	sh	a5,44(a0)
    1978:	020507a3          	sb	zero,47(a0)
    197c:	00850e37          	lui	t3,0x850
    1980:	03050613          	addi	a2,a0,48
    1984:	000b9e63          	bnez	s7,19a0 <main+0x93c>
    1988:	00100513          	li	a0,1
    198c:	8adff06f          	j	1238 <main+0x1d4>
    1990:	ff800813          	li	a6,-8
    1994:	04000b93          	li	s7,64
    1998:	04000313          	li	t1,64
    199c:	8fdff06f          	j	1298 <main+0x234>
    19a0:	0ff0000f          	fence
    19a4:	0000500f          	.word	0x0000500f
    19a8:	0ff0000f          	fence
    19ac:	f8100737          	lui	a4,0xf8100
    19b0:	00c72683          	lw	a3,12(a4) # f810000c <__freertos_irq_stack_top+0xf80e748c>
    19b4:	0016f693          	andi	a3,a3,1
    19b8:	04069863          	bnez	a3,1a08 <main+0x9a4>
    19bc:	002006b7          	lui	a3,0x200
    19c0:	04d72023          	sw	a3,64(a4)
    19c4:	003c26b7          	lui	a3,0x3c2
    19c8:	04d72223          	sw	a3,68(a4)
    19cc:	0ff0000f          	fence
    19d0:	00c72683          	lw	a3,12(a4)
    19d4:	0016f693          	andi	a3,a3,1
    19d8:	02069863          	bnez	a3,1a08 <main+0x9a4>
    19dc:	07772e23          	sw	s7,124(a4)
    19e0:	0ff0000f          	fence
    19e4:	00001737          	lui	a4,0x1
    19e8:	2d000693          	li	a3,720
    19ec:	0b010813          	addi	a6,sp,176
    19f0:	a0070713          	addi	a4,a4,-1536 # a00 <CUSTOM2+0x9a5>
    19f4:	50000613          	li	a2,1280
    19f8:	002005b7          	lui	a1,0x200
    19fc:	f8100537          	lui	a0,0xf8100
    1a00:	539010ef          	jal	ra,3738 <engine_fill_submit>
    1a04:	0a050c63          	beqz	a0,1abc <main+0xa58>
    1a08:	00500513          	li	a0,5
    1a0c:	598020ef          	jal	ra,3fa4 <stop>
    1a10:	001fd893          	srli	a7,t6,0x1
    1a14:	01800513          	li	a0,24
    1a18:	00188893          	addi	a7,a7,1
    1a1c:	00200093          	li	ra,2
    1a20:	fff00e13          	li	t3,-1
    1a24:	ff800493          	li	s1,-8
    1a28:	00068593          	mv	a1,a3
    1a2c:	0206cc63          	bltz	a3,1a64 <main+0xa00>
    1a30:	05f56063          	bltu	a0,t6,1a70 <main+0xa0c>
    1a34:	02b8ee63          	bltu	a7,a1,1a70 <main+0xa0c>
    1a38:	06b0d463          	bge	ra,a1,1aa0 <main+0xa3c>
    1a3c:	07f00593          	li	a1,127
    1a40:	00b70023          	sb	a1,0(a4)
    1a44:	00600593          	li	a1,6
    1a48:	00b700a3          	sb	a1,1(a4)
    1a4c:	00178793          	addi	a5,a5,1
    1a50:	00270713          	addi	a4,a4,2
    1a54:	00168693          	addi	a3,a3,1 # 3c2001 <__freertos_irq_stack_top+0x3a9481>
    1a58:	9ef306e3          	beq	t1,a5,1444 <main+0x3e0>
    1a5c:	00068593          	mv	a1,a3
    1a60:	fc06d8e3          	bgez	a3,1a30 <main+0x9cc>
    1a64:	01000593          	li	a1,16
    1a68:	40f585b3          	sub	a1,a1,a5
    1a6c:	fdf574e3          	bgeu	a0,t6,1a34 <main+0x9d0>
    1a70:	01f00593          	li	a1,31
    1a74:	00b70023          	sb	a1,0(a4)
    1a78:	009700a3          	sb	s1,1(a4)
    1a7c:	00178793          	addi	a5,a5,1
    1a80:	00270713          	addi	a4,a4,2
    1a84:	00168693          	addi	a3,a3,1
    1a88:	fa6790e3          	bne	a5,t1,1a28 <main+0x9c4>
    1a8c:	00160613          	addi	a2,a2,1 # c001 <game_runtime.c.2c9547a9+0x3b3f>
    1a90:	015f0f33          	add	t5,t5,s5
    1a94:	001f8f93          	addi	t6,t6,1
    1a98:	8ccb9ce3          	bne	s7,a2,1370 <main+0x30c>
    1a9c:	9b9ff06f          	j	1454 <main+0x3f0>
    1aa0:	01c70023          	sb	t3,0(a4)
    1aa4:	01c700a3          	sb	t3,1(a4)
    1aa8:	00178793          	addi	a5,a5,1
    1aac:	00270713          	addi	a4,a4,2
    1ab0:	00168693          	addi	a3,a3,1
    1ab4:	f6f31ae3          	bne	t1,a5,1a28 <main+0x9c4>
    1ab8:	98dff06f          	j	1444 <main+0x3e0>
    1abc:	0b012783          	lw	a5,176(sp)
    1ac0:	f8100737          	lui	a4,0xf8100
    1ac4:	03872683          	lw	a3,56(a4) # f8100038 <__freertos_irq_stack_top+0xf80e74b8>
    1ac8:	40f686b3          	sub	a3,a3,a5
    1acc:	fe06cce3          	bltz	a3,1ac4 <main+0xa60>
    1ad0:	0ff0000f          	fence
    1ad4:	08472683          	lw	a3,132(a4)
    1ad8:	08072703          	lw	a4,128(a4)
    1adc:	5c069463          	bnez	a3,20a4 <main+0x1040>
    1ae0:	f81015b7          	lui	a1,0xf8101
    1ae4:	0005a703          	lw	a4,0(a1) # f8101000 <__freertos_irq_stack_top+0xf80e8480>
    1ae8:	445357b7          	lui	a5,0x44535
    1aec:	03178793          	addi	a5,a5,49 # 44535031 <__freertos_irq_stack_top+0x4451c4b1>
    1af0:	00f70463          	beq	a4,a5,1af8 <main+0xa94>
    1af4:	0a80106f          	j	2b9c <main+0x1b38>
    1af8:	0045a703          	lw	a4,4(a1)
    1afc:	000307b7          	lui	a5,0x30
    1b00:	00f70463          	beq	a4,a5,1b08 <main+0xaa4>
    1b04:	0980106f          	j	2b9c <main+0x1b38>
    1b08:	0085a783          	lw	a5,8(a1)
    1b0c:	0097f793          	andi	a5,a5,9
    1b10:	00078463          	beqz	a5,1b18 <main+0xab4>
    1b14:	0880106f          	j	2b9c <main+0x1b38>
    1b18:	00c5a783          	lw	a5,12(a1)
    1b1c:	0105a683          	lw	a3,16(a1)
    1b20:	00079463          	bnez	a5,1b28 <main+0xac4>
    1b24:	0780106f          	j	2b9c <main+0x1b38>
    1b28:	00069463          	bnez	a3,1b30 <main+0xacc>
    1b2c:	0700106f          	j	2b9c <main+0x1b38>
    1b30:	00001837          	lui	a6,0x1
    1b34:	00179793          	slli	a5,a5,0x1
    1b38:	a0080813          	addi	a6,a6,-1536 # a00 <CUSTOM2+0x9a5>
    1b3c:	00f87463          	bgeu	a6,a5,1b44 <main+0xae0>
    1b40:	05c0106f          	j	2b9c <main+0x1b38>
    1b44:	fff68693          	addi	a3,a3,-1
    1b48:	00269713          	slli	a4,a3,0x2
    1b4c:	00d70533          	add	a0,a4,a3
    1b50:	01e6d613          	srli	a2,a3,0x1e
    1b54:	ffe006b7          	lui	a3,0xffe00
    1b58:	00e53733          	sltu	a4,a0,a4
    1b5c:	fff68693          	addi	a3,a3,-1 # ffdfffff <__freertos_irq_stack_top+0xffde747f>
    1b60:	00d786b3          	add	a3,a5,a3
    1b64:	00c70733          	add	a4,a4,a2
    1b68:	00f6b7b3          	sltu	a5,a3,a5
    1b6c:	00951613          	slli	a2,a0,0x9
    1b70:	00971713          	slli	a4,a4,0x9
    1b74:	01755513          	srli	a0,a0,0x17
    1b78:	00e56733          	or	a4,a0,a4
    1b7c:	00d606b3          	add	a3,a2,a3
    1b80:	40f007b3          	neg	a5,a5
    1b84:	00c6b633          	sltu	a2,a3,a2
    1b88:	40e787b3          	sub	a5,a5,a4
    1b8c:	00c78463          	beq	a5,a2,1b94 <main+0xb30>
    1b90:	00c0106f          	j	2b9c <main+0x1b38>
    1b94:	ffc007b7          	lui	a5,0xffc00
    1b98:	ffe78793          	addi	a5,a5,-2 # ffbffffe <__freertos_irq_stack_top+0xffbe747e>
    1b9c:	00d7e463          	bltu	a5,a3,1ba4 <main+0xb40>
    1ba0:	7fd0006f          	j	2b9c <main+0x1b38>
    1ba4:	002007b7          	lui	a5,0x200
    1ba8:	00f5aa23          	sw	a5,20(a1)
    1bac:	004007b7          	lui	a5,0x400
    1bb0:	00f5ac23          	sw	a5,24(a1)
    1bb4:	0105ae23          	sw	a6,28(a1)
    1bb8:	0205a023          	sw	zero,32(a1)
    1bbc:	0ff0000f          	fence
    1bc0:	00100793          	li	a5,1
    1bc4:	02f5a223          	sw	a5,36(a1)
    1bc8:	0ff0000f          	fence
    1bcc:	f8101637          	lui	a2,0xf8101
    1bd0:	00862783          	lw	a5,8(a2) # f8101008 <__freertos_irq_stack_top+0xf80e8488>
    1bd4:	0087f713          	andi	a4,a5,8
    1bd8:	fe071ce3          	bnez	a4,1bd0 <main+0xb6c>
    1bdc:	0107f713          	andi	a4,a5,16
    1be0:	7a071ae3          	bnez	a4,2b94 <main+0x1b30>
    1be4:	0017f793          	andi	a5,a5,1
    1be8:	fe0784e3          	beqz	a5,1bd0 <main+0xb6c>
    1bec:	04f12223          	sw	a5,68(sp)
    1bf0:	f81007b7          	lui	a5,0xf8100
    1bf4:	00c7a703          	lw	a4,12(a5) # f810000c <__freertos_irq_stack_top+0xf80e748c>
    1bf8:	00177713          	andi	a4,a4,1
    1bfc:	780718e3          	bnez	a4,2b8c <main+0x1b28>
    1c00:	008006b7          	lui	a3,0x800
    1c04:	04d7a423          	sw	a3,72(a5)
    1c08:	00890737          	lui	a4,0x890
    1c0c:	04e7a623          	sw	a4,76(a5)
    1c10:	0ff0000f          	fence
    1c14:	00c7a703          	lw	a4,12(a5)
    1c18:	00177713          	andi	a4,a4,1
    1c1c:	760718e3          	bnez	a4,2b8c <main+0x1b28>
    1c20:	00700713          	li	a4,7
    1c24:	0ae7a423          	sw	a4,168(a5)
    1c28:	0ff0000f          	fence
    1c2c:	0047a583          	lw	a1,4(a5)
    1c30:	00050737          	lui	a4,0x50
    1c34:	74e59ce3          	bne	a1,a4,2b8c <main+0x1b28>
    1c38:	00c7a703          	lw	a4,12(a5)
    1c3c:	00177713          	andi	a4,a4,1
    1c40:	740716e3          	bnez	a4,2b8c <main+0x1b28>
    1c44:	0cd7a823          	sw	a3,208(a5)
    1c48:	00804737          	lui	a4,0x804
    1c4c:	0ce7aa23          	sw	a4,212(a5)
    1c50:	04000713          	li	a4,64
    1c54:	0ce7ac23          	sw	a4,216(a5)
    1c58:	0ff0000f          	fence
    1c5c:	f81026b7          	lui	a3,0xf8102
    1c60:	00400713          	li	a4,4
    1c64:	02e6a223          	sw	a4,36(a3) # f8102024 <__freertos_irq_stack_top+0xf80e94a4>
    1c68:	00200713          	li	a4,2
    1c6c:	02e6a423          	sw	a4,40(a3)
    1c70:	10000513          	li	a0,256
    1c74:	02a6a623          	sw	a0,44(a3)
    1c78:	0ff0000f          	fence
    1c7c:	00300713          	li	a4,3
    1c80:	02e6a023          	sw	a4,32(a3)
    1c84:	0ff0000f          	fence
    1c88:	00100713          	li	a4,1
    1c8c:	02e6aa23          	sw	a4,52(a3)
    1c90:	0ff0000f          	fence
    1c94:	f8b0c5b7          	lui	a1,0xf8b0c
    1c98:	ff85a983          	lw	s3,-8(a1) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3478>
    1c9c:	ff85a803          	lw	a6,-8(a1)
    1ca0:	0ed12023          	sw	a3,224(sp)
    1ca4:	04c12683          	lw	a3,76(sp)
    1ca8:	0cf12c23          	sw	a5,216(sp)
    1cac:	000e17b7          	lui	a5,0xe1
    1cb0:	0cc12e23          	sw	a2,220(sp)
    1cb4:	0ed12223          	sw	a3,228(sp)
    1cb8:	0e012423          	sw	zero,232(sp)
    1cbc:	0e012623          	sw	zero,236(sp)
    1cc0:	0e012823          	sw	zero,240(sp)
    1cc4:	0e012a23          	sw	zero,244(sp)
    1cc8:	0e012c23          	sw	zero,248(sp)
    1ccc:	0e012e23          	sw	zero,252(sp)
    1cd0:	10f12023          	sw	a5,256(sp)
    1cd4:	10012223          	sw	zero,260(sp)
    1cd8:	10012423          	sw	zero,264(sp)
    1cdc:	10012623          	sw	zero,268(sp)
    1ce0:	ff85a783          	lw	a5,-8(a1)
    1ce4:	00a00737          	lui	a4,0xa00
    1ce8:	465257b7          	lui	a5,0x46525
    1cec:	d3778793          	addi	a5,a5,-713 # 46524d37 <__freertos_irq_stack_top+0x4650c1b7>
    1cf0:	00f72023          	sw	a5,0(a4) # a00000 <__freertos_irq_stack_top+0x9e7480>
    1cf4:	000017b7          	lui	a5,0x1
    1cf8:	00a72223          	sw	a0,4(a4)
    1cfc:	80078793          	addi	a5,a5,-2048 # 800 <CUSTOM2+0x7a5>
    1d00:	00f72423          	sw	a5,8(a4)
    1d04:	00072623          	sw	zero,12(a4)
    1d08:	00d72823          	sw	a3,16(a4)
    1d0c:	50000793          	li	a5,1280
    1d10:	00f72a23          	sw	a5,20(a4)
    1d14:	2d000793          	li	a5,720
    1d18:	00f72c23          	sw	a5,24(a4)
    1d1c:	06862683          	lw	a3,104(a2)
    1d20:	00c007b7          	lui	a5,0xc00
    1d24:	00b00637          	lui	a2,0xb00
    1d28:	00d72e23          	sw	a3,28(a4)
    1d2c:	494e5737          	lui	a4,0x494e5
    1d30:	03570713          	addi	a4,a4,53 # 494e5035 <__freertos_irq_stack_top+0x494cc4b5>
    1d34:	00e7a023          	sw	a4,0(a5) # c00000 <__freertos_irq_stack_top+0xbe7480>
    1d38:	01353737          	lui	a4,0x1353
    1d3c:	83970713          	addi	a4,a4,-1991 # 1352839 <__freertos_irq_stack_top+0x1339cb9>
    1d40:	00e7a223          	sw	a4,4(a5)
    1d44:	00010737          	lui	a4,0x10
    1d48:	00e7a423          	sw	a4,8(a5)
    1d4c:	0007a623          	sw	zero,12(a5)
    1d50:	0007a823          	sw	zero,16(a5)
    1d54:	03c00713          	li	a4,60
    1d58:	00e7aa23          	sw	a4,20(a5)
    1d5c:	04812703          	lw	a4,72(sp)
    1d60:	20000793          	li	a5,512
    1d64:	000046b7          	lui	a3,0x4
    1d68:	34f72a23          	sw	a5,852(a4) # 10354 <game_runtime.c.2c9547a9+0x7e92>
    1d6c:	00000793          	li	a5,0
    1d70:	00279713          	slli	a4,a5,0x2
    1d74:	00c70733          	add	a4,a4,a2
    1d78:	00f72023          	sw	a5,0(a4)
    1d7c:	00178793          	addi	a5,a5,1
    1d80:	fed798e3          	bne	a5,a3,1d70 <main+0xd0c>
    1d84:	04c12703          	lw	a4,76(sp)
    1d88:	03c00793          	li	a5,60
    1d8c:	02012623          	sw	zero,44(sp)
    1d90:	02f757b3          	divu	a5,a4,a5
    1d94:	02012023          	sw	zero,32(sp)
    1d98:	00012e23          	sw	zero,28(sp)
    1d9c:	00012a23          	sw	zero,20(sp)
    1da0:	00012c23          	sw	zero,24(sp)
    1da4:	00000d13          	li	s10,0
    1da8:	02012a23          	sw	zero,52(sp)
    1dac:	02012c23          	sw	zero,56(sp)
    1db0:	00200493          	li	s1,2
    1db4:	00200a13          	li	s4,2
    1db8:	fff00913          	li	s2,-1
    1dbc:	04f12e23          	sw	a5,92(sp)
    1dc0:	8c818793          	addi	a5,gp,-1848 # 57f0 <records>
    1dc4:	06f12a23          	sw	a5,116(sp)
    1dc8:	000097b7          	lui	a5,0x9
    1dcc:	80078793          	addi	a5,a5,-2048 # 8800 <game_runtime.c.2c9547a9+0x33e>
    1dd0:	04f12a23          	sw	a5,84(sp)
    1dd4:	000127b7          	lui	a5,0x12
    1dd8:	04878793          	addi	a5,a5,72 # 12048 <game_runtime.c.2c9547a9+0x9b86>
    1ddc:	08f12023          	sw	a5,128(sp)
    1de0:	0d810513          	addi	a0,sp,216
    1de4:	1e4020ef          	jal	ra,3fc8 <service_frame>
    1de8:	00100b93          	li	s7,1
    1dec:	f8102637          	lui	a2,0xf8102
    1df0:	f8b0c7b7          	lui	a5,0xf8b0c
    1df4:	ff87aa83          	lw	s5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3478>
    1df8:	01762623          	sw	s7,12(a2) # f810200c <__freertos_irq_stack_top+0xf80e948c>
    1dfc:	0ff0000f          	fence
    1e00:	413a87b3          	sub	a5,s5,s3
    1e04:	00479713          	slli	a4,a5,0x4
    1e08:	40f706b3          	sub	a3,a4,a5
    1e0c:	00d73733          	sltu	a4,a4,a3
    1e10:	01c7d793          	srli	a5,a5,0x1c
    1e14:	40e787b3          	sub	a5,a5,a4
    1e18:	03412583          	lw	a1,52(sp)
    1e1c:	00269713          	slli	a4,a3,0x2
    1e20:	00279793          	slli	a5,a5,0x2
    1e24:	01e6d693          	srli	a3,a3,0x1e
    1e28:	00f6e7b3          	or	a5,a3,a5
    1e2c:	03812683          	lw	a3,56(sp)
    1e30:	00b70c33          	add	s8,a4,a1
    1e34:	00ec3733          	sltu	a4,s8,a4
    1e38:	00d787b3          	add	a5,a5,a3
    1e3c:	01062d83          	lw	s11,16(a2)
    1e40:	00f709b3          	add	s3,a4,a5
    1e44:	01462883          	lw	a7,20(a2)
    1e48:	04c12403          	lw	s0,76(sp)
    1e4c:	01862803          	lw	a6,24(a2)
    1e50:	01812783          	lw	a5,24(sp)
    1e54:	00040613          	mv	a2,s0
    1e58:	00000693          	li	a3,0
    1e5c:	0107e7b3          	or	a5,a5,a6
    1e60:	000c0513          	mv	a0,s8
    1e64:	00098593          	mv	a1,s3
    1e68:	011d6d33          	or	s10,s10,a7
    1e6c:	00f12c23          	sw	a5,24(sp)
    1e70:	1fd020ef          	jal	ra,486c <__udivdi3>
    1e74:	00050b13          	mv	s6,a0
    1e78:	00040613          	mv	a2,s0
    1e7c:	00000693          	li	a3,0
    1e80:	000c0513          	mv	a0,s8
    1e84:	00098593          	mv	a1,s3
    1e88:	69d020ef          	jal	ra,4d24 <__umoddi3>
    1e8c:	02a12a23          	sw	a0,52(sp)
    1e90:	02b12c23          	sw	a1,56(sp)
    1e94:	4f6bf6e3          	bgeu	s7,s6,2b80 <main+0x1b1c>
    1e98:	60000713          	li	a4,1536
    1e9c:	010df793          	andi	a5,s11,16
    1ea0:	02e12823          	sw	a4,48(sp)
    1ea4:	00078663          	beqz	a5,1eb0 <main+0xe4c>
    1ea8:	20000793          	li	a5,512
    1eac:	02f12823          	sw	a5,48(sp)
    1eb0:	003dd713          	srli	a4,s11,0x3
    1eb4:	002dd793          	srli	a5,s11,0x2
    1eb8:	001dd693          	srli	a3,s11,0x1
    1ebc:	0016f693          	andi	a3,a3,1
    1ec0:	00177713          	andi	a4,a4,1
    1ec4:	0017f793          	andi	a5,a5,1
    1ec8:	02c12c03          	lw	s8,44(sp)
    1ecc:	06d12c23          	sw	a3,120(sp)
    1ed0:	40f707b3          	sub	a5,a4,a5
    1ed4:	001df693          	andi	a3,s11,1
    1ed8:	000d0993          	mv	s3,s10
    1edc:	06d12e23          	sw	a3,124(sp)
    1ee0:	000b0d13          	mv	s10,s6
    1ee4:	04f12823          	sw	a5,80(sp)
    1ee8:	000a8c93          	mv	s9,s5
    1eec:	03412e23          	sw	s4,60(sp)
    1ef0:	0d810513          	addi	a0,sp,216
    1ef4:	0d4020ef          	jal	ra,3fc8 <service_frame>
    1ef8:	000107b7          	lui	a5,0x10
    1efc:	56fc78e3          	bgeu	s8,a5,2c6c <main+0x1c08>
    1f00:	004c0793          	addi	a5,s8,4
    1f04:	00c00737          	lui	a4,0xc00
    1f08:	00479693          	slli	a3,a5,0x4
    1f0c:	00468793          	addi	a5,a3,4 # 4004 <service_frame+0x3c>
    1f10:	00d706b3          	add	a3,a4,a3
    1f14:	0186a023          	sw	s8,0(a3)
    1f18:	00f70633          	add	a2,a4,a5
    1f1c:	00478693          	addi	a3,a5,4 # 10004 <game_runtime.c.2c9547a9+0x7b42>
    1f20:	01b62023          	sw	s11,0(a2)
    1f24:	00d706b3          	add	a3,a4,a3
    1f28:	0136a023          	sw	s3,0(a3)
    1f2c:	01812683          	lw	a3,24(sp)
    1f30:	00878793          	addi	a5,a5,8
    1f34:	00f707b3          	add	a5,a4,a5
    1f38:	00d7a023          	sw	a3,0(a5)
    1f3c:	0330000f          	fence	rw,rw
    1f40:	001c0c13          	addi	s8,s8,1
    1f44:	01872623          	sw	s8,12(a4) # c0000c <__freertos_irq_stack_top+0xbe748c>
    1f48:	02812683          	lw	a3,40(sp)
    1f4c:	f8b0c737          	lui	a4,0xf8b0c
    1f50:	ff872703          	lw	a4,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3478>
    1f54:	0086a783          	lw	a5,8(a3)
    1f58:	01b6a823          	sw	s11,16(a3)
    1f5c:	0426cb83          	lbu	s7,66(a3)
    1f60:	00178793          	addi	a5,a5,1
    1f64:	00f6a423          	sw	a5,8(a3)
    1f68:	1009f793          	andi	a5,s3,256
    1f6c:	00f12c23          	sw	a5,24(sp)
    1f70:	00070413          	mv	s0,a4
    1f74:	420798e3          	bnez	a5,2ba4 <main+0x1b40>
    1f78:	0809f793          	andi	a5,s3,128
    1f7c:	3a0786e3          	beqz	a5,2b28 <main+0x1ac4>
    1f80:	02812703          	lw	a4,40(sp)
    1f84:	04374783          	lbu	a5,67(a4)
    1f88:	3a0790e3          	bnez	a5,2b28 <main+0x1ac4>
    1f8c:	001bc793          	xori	a5,s7,1
    1f90:	04f70123          	sb	a5,66(a4)
    1f94:	00100793          	li	a5,1
    1f98:	38fb92e3          	bne	s7,a5,2b1c <main+0x1ab8>
    1f9c:	02812703          	lw	a4,40(sp)
    1fa0:	07c12683          	lw	a3,124(sp)
    1fa4:	02c72783          	lw	a5,44(a4)
    1fa8:	02f12623          	sw	a5,44(sp)
    1fac:	03072783          	lw	a5,48(a4)
    1fb0:	04f12023          	sw	a5,64(sp)
    1fb4:	07812783          	lw	a5,120(sp)
    1fb8:	40d78733          	sub	a4,a5,a3
    1fbc:	10d79863          	bne	a5,a3,20cc <main+0x1068>
    1fc0:	03012783          	lw	a5,48(sp)
    1fc4:	02f70733          	mul	a4,a4,a5
    1fc8:	02c12603          	lw	a2,44(sp)
    1fcc:	0003b6b7          	lui	a3,0x3b
    1fd0:	00c70733          	add	a4,a4,a2
    1fd4:	00e6d463          	bge	a3,a4,1fdc <main+0xf78>
    1fd8:	0003b737          	lui	a4,0x3b
    1fdc:	000016b7          	lui	a3,0x1
    1fe0:	00d75463          	bge	a4,a3,1fe8 <main+0xf84>
    1fe4:	00001737          	lui	a4,0x1
    1fe8:	05012683          	lw	a3,80(sp)
    1fec:	02f687b3          	mul	a5,a3,a5
    1ff0:	02812683          	lw	a3,40(sp)
    1ff4:	02e6a623          	sw	a4,44(a3) # 102c <init+0x24>
    1ff8:	04012683          	lw	a3,64(sp)
    1ffc:	0002c737          	lui	a4,0x2c
    2000:	00d787b3          	add	a5,a5,a3
    2004:	00f75463          	bge	a4,a5,200c <main+0xfa8>
    2008:	0002c7b7          	lui	a5,0x2c
    200c:	00001737          	lui	a4,0x1
    2010:	00e7d463          	bge	a5,a4,2018 <main+0xfb4>
    2014:	000017b7          	lui	a5,0x1
    2018:	02812683          	lw	a3,40(sp)
    201c:	0386d703          	lhu	a4,56(a3)
    2020:	02f6a823          	sw	a5,48(a3)
    2024:	00070663          	beqz	a4,2030 <main+0xfcc>
    2028:	fff70713          	addi	a4,a4,-1 # fff <CUSTOM2+0xfa4>
    202c:	02e69c23          	sh	a4,56(a3)
    2030:	0409f993          	andi	s3,s3,64
    2034:	0c098663          	beqz	s3,2100 <main+0x109c>
    2038:	02812603          	lw	a2,40(sp)
    203c:	04164783          	lbu	a5,65(a2)
    2040:	0c078063          	beqz	a5,2100 <main+0x109c>
    2044:	fff78693          	addi	a3,a5,-1 # fff <CUSTOM2+0xfa4>
    2048:	04d600a3          	sb	a3,65(a2)
    204c:	07800693          	li	a3,120
    2050:	03465783          	lhu	a5,52(a2)
    2054:	03665703          	lhu	a4,54(a2)
    2058:	01462883          	lw	a7,20(a2)
    205c:	02d61c23          	sh	a3,56(a2)
    2060:	00000813          	li	a6,0
    2064:	00000613          	li	a2,0
    2068:	00008337          	lui	t1,0x8
    206c:	08f87063          	bgeu	a6,a5,20ec <main+0x1088>
    2070:	00006537          	lui	a0,0x6
    2074:	006806b3          	add	a3,a6,t1
    2078:	b3450593          	addi	a1,a0,-1228 # 5b34 <game>
    207c:	00169693          	slli	a3,a3,0x1
    2080:	00d586b3          	add	a3,a1,a3
    2084:	0006df03          	lhu	t5,0(a3)
    2088:	b3450513          	addi	a0,a0,-1228
    208c:	005f1593          	slli	a1,t5,0x5
    2090:	00b505b3          	add	a1,a0,a1
    2094:	01a5c503          	lbu	a0,26(a1)
    2098:	000506e3          	beqz	a0,28a4 <main+0x1840>
    209c:	00180813          	addi	a6,a6,1
    20a0:	fcdff06f          	j	206c <main+0x1008>
    20a4:	40e787b3          	sub	a5,a5,a4
    20a8:	a207cce3          	bltz	a5,1ae0 <main+0xa7c>
    20ac:	00100513          	li	a0,1
    20b0:	6f5010ef          	jal	ra,3fa4 <stop>
    20b4:	00088813          	mv	a6,a7
    20b8:	28000593          	li	a1,640
    20bc:	02000a93          	li	s5,32
    20c0:	01400b93          	li	s7,20
    20c4:	00c00313          	li	t1,12
    20c8:	9e8ff06f          	j	12b0 <main+0x24c>
    20cc:	03012683          	lw	a3,48(sp)
    20d0:	05012603          	lw	a2,80(sp)
    20d4:	00068793          	mv	a5,a3
    20d8:	ee0606e3          	beqz	a2,1fc4 <main+0xf60>
    20dc:	0b500793          	li	a5,181
    20e0:	02f687b3          	mul	a5,a3,a5
    20e4:	4087d793          	srai	a5,a5,0x8
    20e8:	eddff06f          	j	1fc4 <main+0xf60>
    20ec:	00060a63          	beqz	a2,2100 <main+0x109c>
    20f0:	02812683          	lw	a3,40(sp)
    20f4:	02e69b23          	sh	a4,54(a3)
    20f8:	0116aa23          	sw	a7,20(a3)
    20fc:	02f69a23          	sh	a5,52(a3)
    2100:	02812683          	lw	a3,40(sp)
    2104:	f8b0c737          	lui	a4,0xf8b0c
    2108:	ff872983          	lw	s3,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3478>
    210c:	03e6d783          	lhu	a5,62(a3)
    2110:	00c6aa03          	lw	s4,12(a3)
    2114:	0446da83          	lhu	s5,68(a3)
    2118:	7e078e63          	beqz	a5,2914 <main+0x18b0>
    211c:	fff78793          	addi	a5,a5,-1
    2120:	01079793          	slli	a5,a5,0x10
    2124:	0107d793          	srli	a5,a5,0x10
    2128:	02f69f23          	sh	a5,62(a3)
    212c:	00079663          	bnez	a5,2138 <main+0x10d4>
    2130:	02800793          	li	a5,40
    2134:	02f69e23          	sh	a5,60(a3)
    2138:	02812683          	lw	a3,40(sp)
    213c:	020df713          	andi	a4,s11,32
    2140:	03a6d783          	lhu	a5,58(a3)
    2144:	24078663          	beqz	a5,2390 <main+0x132c>
    2148:	fff78793          	addi	a5,a5,-1
    214c:	01079793          	slli	a5,a5,0x10
    2150:	0107d793          	srli	a5,a5,0x10
    2154:	02f69d23          	sh	a5,58(a3)
    2158:	00070463          	beqz	a4,2160 <main+0x10fc>
    215c:	22078c63          	beqz	a5,2394 <main+0x1330>
    2160:	02812683          	lw	a3,40(sp)
    2164:	f8b0c7b7          	lui	a5,0xf8b0c
    2168:	ff87a703          	lw	a4,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3478>
    216c:	ff87aa83          	lw	s5,-8(a5)
    2170:	02c6a783          	lw	a5,44(a3)
    2174:	0386da03          	lhu	s4,56(a3)
    2178:	03c6d883          	lhu	a7,60(a3)
    217c:	06f12423          	sw	a5,104(sp)
    2180:	0306a783          	lw	a5,48(a3)
    2184:	0146a803          	lw	a6,20(a3)
    2188:	0346d303          	lhu	t1,52(a3)
    218c:	06f12623          	sw	a5,108(sp)
    2190:	0466c783          	lbu	a5,70(a3)
    2194:	0366d283          	lhu	t0,54(a3)
    2198:	413709b3          	sub	s3,a4,s3
    219c:	00000e93          	li	t4,0
    21a0:	00000f13          	li	t5,0
    21a4:	00000613          	li	a2,0
    21a8:	09912223          	sw	s9,132(sp)
    21ac:	09812c23          	sw	s8,152(sp)
    21b0:	09a12e23          	sw	s10,156(sp)
    21b4:	0bb12023          	sw	s11,160(sp)
    21b8:	0b512223          	sw	s5,164(sp)
    21bc:	06f12823          	sw	a5,112(sp)
    21c0:	000a0a93          	mv	s5,s4
    21c4:	00000e13          	li	t3,0
    21c8:	00000b13          	li	s6,0
    21cc:	00008fb7          	lui	t6,0x8
    21d0:	000403b7          	lui	t2,0x40
    21d4:	09712423          	sw	s7,136(sp)
    21d8:	09212623          	sw	s2,140(sp)
    21dc:	08912823          	sw	s1,144(sp)
    21e0:	00030c93          	mv	s9,t1
    21e4:	09312a23          	sw	s3,148(sp)
    21e8:	000f0c13          	mv	s8,t5
    21ec:	00080d13          	mv	s10,a6
    21f0:	000e8d93          	mv	s11,t4
    21f4:	00088a13          	mv	s4,a7
    21f8:	04c12c23          	sw	a2,88(sp)
    21fc:	3d9df263          	bgeu	s11,s9,25c0 <main+0x155c>
    2200:	00006737          	lui	a4,0x6
    2204:	01fd87b3          	add	a5,s11,t6
    2208:	b3470693          	addi	a3,a4,-1228 # 5b34 <game>
    220c:	00179793          	slli	a5,a5,0x1
    2210:	00f687b3          	add	a5,a3,a5
    2214:	0007d783          	lhu	a5,0(a5)
    2218:	00100693          	li	a3,1
    221c:	00579993          	slli	s3,a5,0x5
    2220:	06f12023          	sw	a5,96(sp)
    2224:	b3470793          	addi	a5,a4,-1228
    2228:	013787b3          	add	a5,a5,s3
    222c:	01c7c703          	lbu	a4,28(a5)
    2230:	0007a503          	lw	a0,0(a5)
    2234:	0047a583          	lw	a1,4(a5)
    2238:	06e12223          	sw	a4,100(sp)
    223c:	34d70e63          	beq	a4,a3,2598 <main+0x1534>
    2240:	000067b7          	lui	a5,0x6
    2244:	b3478793          	addi	a5,a5,-1228 # 5b34 <game>
    2248:	013787b3          	add	a5,a5,s3
    224c:	0167d703          	lhu	a4,22(a5)
    2250:	0087a903          	lw	s2,8(a5)
    2254:	00c7a483          	lw	s1,12(a5)
    2258:	01a7c683          	lbu	a3,26(a5)
    225c:	01250933          	add	s2,a0,s2
    2260:	009584b3          	add	s1,a1,s1
    2264:	00170713          	addi	a4,a4,1
    2268:	0127a023          	sw	s2,0(a5)
    226c:	0097a223          	sw	s1,4(a5)
    2270:	00e79b23          	sh	a4,22(a5)
    2274:	000027b7          	lui	a5,0x2
    2278:	00f90bb3          	add	s7,s2,a5
    227c:	16069c63          	bnez	a3,23f4 <main+0x1390>
    2280:	04012803          	lw	a6,64(sp)
    2284:	06c12683          	lw	a3,108(sp)
    2288:	06812603          	lw	a2,104(sp)
    228c:	410585b3          	sub	a1,a1,a6
    2290:	02c12803          	lw	a6,44(sp)
    2294:	80078793          	addi	a5,a5,-2048 # 1800 <main+0x79c>
    2298:	70000713          	li	a4,1792
    229c:	40d486b3          	sub	a3,s1,a3
    22a0:	40c90633          	sub	a2,s2,a2
    22a4:	41050533          	sub	a0,a0,a6
    22a8:	0a512623          	sw	t0,172(sp)
    22ac:	0bc12423          	sw	t3,168(sp)
    22b0:	68c010ef          	jal	ra,393c <game_sweep>
    22b4:	00157713          	andi	a4,a0,1
    22b8:	0a812e03          	lw	t3,168(sp)
    22bc:	0ac12283          	lw	t0,172(sp)
    22c0:	00050793          	mv	a5,a0
    22c4:	00008fb7          	lui	t6,0x8
    22c8:	000403b7          	lui	t2,0x40
    22cc:	10070263          	beqz	a4,23d0 <main+0x136c>
    22d0:	100a9063          	bnez	s5,23d0 <main+0x136c>
    22d4:	07012703          	lw	a4,112(sp)
    22d8:	0e071c63          	bnez	a4,23d0 <main+0x136c>
    22dc:	02812683          	lw	a3,40(sp)
    22e0:	0406c783          	lbu	a5,64(a3)
    22e4:	0246a703          	lw	a4,36(a3)
    22e8:	fff78793          	addi	a5,a5,-1
    22ec:	00170713          	addi	a4,a4,1
    22f0:	0ff7f793          	zext.b	a5,a5
    22f4:	02e6a223          	sw	a4,36(a3)
    22f8:	04f68023          	sb	a5,64(a3)
    22fc:	0c079863          	bnez	a5,23cc <main+0x1368>
    2300:	00100793          	li	a5,1
    2304:	04f681a3          	sb	a5,67(a3)
    2308:	00100c13          	li	s8,1
    230c:	07800a93          	li	s5,120
    2310:	fffc8c93          	addi	s9,s9,-1
    2314:	010c9c93          	slli	s9,s9,0x10
    2318:	010cdc93          	srli	s9,s9,0x10
    231c:	000065b7          	lui	a1,0x6
    2320:	01fc87b3          	add	a5,s9,t6
    2324:	b3458713          	addi	a4,a1,-1228 # 5b34 <game>
    2328:	00179793          	slli	a5,a5,0x1
    232c:	00f707b3          	add	a5,a4,a5
    2330:	0007d603          	lhu	a2,0(a5)
    2334:	05412783          	lw	a5,84(sp)
    2338:	b3458513          	addi	a0,a1,-1228
    233c:	b3458593          	addi	a1,a1,-1228
    2340:	00f28733          	add	a4,t0,a5
    2344:	01fd87b3          	add	a5,s11,t6
    2348:	00179793          	slli	a5,a5,0x1
    234c:	00f507b3          	add	a5,a0,a5
    2350:	00c79023          	sh	a2,0(a5)
    2354:	06012783          	lw	a5,96(sp)
    2358:	00171713          	slli	a4,a4,0x1
    235c:	00561693          	slli	a3,a2,0x5
    2360:	00128293          	addi	t0,t0,1
    2364:	00e58733          	add	a4,a1,a4
    2368:	00d506b3          	add	a3,a0,a3
    236c:	013509b3          	add	s3,a0,s3
    2370:	00f71023          	sh	a5,0(a4)
    2374:	01029293          	slli	t0,t0,0x10
    2378:	00100793          	li	a5,1
    237c:	01b69c23          	sh	s11,24(a3)
    2380:	00098f23          	sb	zero,30(s3) # 80001e <__freertos_irq_stack_top+0x7e749e>
    2384:	0102d293          	srli	t0,t0,0x10
    2388:	04f12c23          	sw	a5,88(sp)
    238c:	e71ff06f          	j	21fc <main+0x1198>
    2390:	dc0708e3          	beqz	a4,2160 <main+0x10fc>
    2394:	02812a03          	lw	s4,40(sp)
    2398:	fffff5b7          	lui	a1,0xfffff
    239c:	00100793          	li	a5,1
    23a0:	030a2883          	lw	a7,48(s4)
    23a4:	02ca2503          	lw	a0,44(s4)
    23a8:	40058693          	addi	a3,a1,1024 # fffff400 <__freertos_irq_stack_top+0xfffe6880>
    23ac:	00000813          	li	a6,0
    23b0:	05a00713          	li	a4,90
    23b4:	00000613          	li	a2,0
    23b8:	011585b3          	add	a1,a1,a7
    23bc:	7b4010ef          	jal	ra,3b70 <game_spawn.constprop.0.isra.0>
    23c0:	00600793          	li	a5,6
    23c4:	02fa1d23          	sh	a5,58(s4)
    23c8:	d99ff06f          	j	2160 <main+0x10fc>
    23cc:	f3dff06f          	j	2308 <main+0x12a4>
    23d0:	0037f793          	andi	a5,a5,3
    23d4:	00200713          	li	a4,2
    23d8:	16e78863          	beq	a5,a4,2548 <main+0x14e4>
    23dc:	0b73f463          	bgeu	t2,s7,2484 <main+0x1420>
    23e0:	000107b7          	lui	a5,0x10
    23e4:	00f90933          	add	s2,s2,a5
    23e8:	0005c7b7          	lui	a5,0x5c
    23ec:	0727ea63          	bltu	a5,s2,2460 <main+0x13fc>
    23f0:	0600006f          	j	2450 <main+0x13ec>
    23f4:	fe0a04e3          	beqz	s4,23dc <main+0x1378>
    23f8:	00002737          	lui	a4,0x2
    23fc:	ffffa837          	lui	a6,0xffffa
    2400:	fffe28b7          	lui	a7,0xfffe2
    2404:	f0070793          	addi	a5,a4,-256 # 1f00 <main+0xe9c>
    2408:	00078713          	mv	a4,a5
    240c:	010486b3          	add	a3,s1,a6
    2410:	01190633          	add	a2,s2,a7
    2414:	010585b3          	add	a1,a1,a6
    2418:	01150533          	add	a0,a0,a7
    241c:	0a512623          	sw	t0,172(sp)
    2420:	0bc12423          	sw	t3,168(sp)
    2424:	518010ef          	jal	ra,393c <game_sweep>
    2428:	0ac12283          	lw	t0,172(sp)
    242c:	00008fb7          	lui	t6,0x8
    2430:	000403b7          	lui	t2,0x40
    2434:	0c051663          	bnez	a0,2500 <main+0x149c>
    2438:	0a812e03          	lw	t3,168(sp)
    243c:	0573f463          	bgeu	t2,s7,2484 <main+0x1420>
    2440:	000107b7          	lui	a5,0x10
    2444:	00f907b3          	add	a5,s2,a5
    2448:	0005c737          	lui	a4,0x5c
    244c:	00f76a63          	bltu	a4,a5,2460 <main+0x13fc>
    2450:	ffff07b7          	lui	a5,0xffff0
    2454:	00f4c663          	blt	s1,a5,2460 <main+0x13fc>
    2458:	0003d7b7          	lui	a5,0x3d
    245c:	0297dc63          	bge	a5,s1,2494 <main+0x1430>
    2460:	000067b7          	lui	a5,0x6
    2464:	b3478793          	addi	a5,a5,-1228 # 5b34 <game>
    2468:	01378733          	add	a4,a5,s3
    246c:	01475783          	lhu	a5,20(a4) # 5c014 <__freertos_irq_stack_top+0x43494>
    2470:	fff78793          	addi	a5,a5,-1
    2474:	00f71a23          	sh	a5,20(a4)
    2478:	e99ff06f          	j	2310 <main+0x12ac>
    247c:	000407b7          	lui	a5,0x40
    2480:	f777e0e3          	bltu	a5,s7,23e0 <main+0x137c>
    2484:	ffffe7b7          	lui	a5,0xffffe
    2488:	04f4d263          	bge	s1,a5,24cc <main+0x1468>
    248c:	ffff07b7          	lui	a5,0xffff0
    2490:	fcf4c8e3          	blt	s1,a5,2460 <main+0x13fc>
    2494:	000067b7          	lui	a5,0x6
    2498:	b3478793          	addi	a5,a5,-1228 # 5b34 <game>
    249c:	01378733          	add	a4,a5,s3
    24a0:	01475783          	lhu	a5,20(a4)
    24a4:	fff78793          	addi	a5,a5,-1
    24a8:	01079793          	slli	a5,a5,0x10
    24ac:	0107d793          	srli	a5,a5,0x10
    24b0:	00f71a23          	sh	a5,20(a4)
    24b4:	e4078ee3          	beqz	a5,2310 <main+0x12ac>
    24b8:	06412783          	lw	a5,100(sp)
    24bc:	e4078ae3          	beqz	a5,2310 <main+0x12ac>
    24c0:	001d8d93          	addi	s11,s11,1 # 10000001 <__freertos_irq_stack_top+0xffe7481>
    24c4:	d39ff06f          	j	21fc <main+0x1198>
    24c8:	00100b13          	li	s6,1
    24cc:	0002f7b7          	lui	a5,0x2f
    24d0:	f897c4e3          	blt	a5,s1,2458 <main+0x13f4>
    24d4:	000067b7          	lui	a5,0x6
    24d8:	b3478793          	addi	a5,a5,-1228 # 5b34 <game>
    24dc:	01378733          	add	a4,a5,s3
    24e0:	01475783          	lhu	a5,20(a4)
    24e4:	fff78793          	addi	a5,a5,-1
    24e8:	01079793          	slli	a5,a5,0x10
    24ec:	0107d793          	srli	a5,a5,0x10
    24f0:	00f71a23          	sh	a5,20(a4)
    24f4:	e0078ee3          	beqz	a5,2310 <main+0x12ac>
    24f8:	001d8d93          	addi	s11,s11,1
    24fc:	d01ff06f          	j	21fc <main+0x1198>
    2500:	fffa0893          	addi	a7,s4,-1
    2504:	01089a13          	slli	s4,a7,0x10
    2508:	010a5a13          	srli	s4,s4,0x10
    250c:	000a0a63          	beqz	s4,2520 <main+0x14bc>
    2510:	064d0d13          	addi	s10,s10,100
    2514:	00100e13          	li	t3,1
    2518:	00100b13          	li	s6,1
    251c:	df5ff06f          	j	2310 <main+0x12ac>
    2520:	02812683          	lw	a3,40(sp)
    2524:	0b400713          	li	a4,180
    2528:	44cd0d13          	addi	s10,s10,1100
    252c:	0286a783          	lw	a5,40(a3)
    2530:	02e69f23          	sh	a4,62(a3)
    2534:	00100e13          	li	t3,1
    2538:	00178793          	addi	a5,a5,1
    253c:	02f6a423          	sw	a5,40(a3)
    2540:	00100b13          	li	s6,1
    2544:	dcdff06f          	j	2310 <main+0x12ac>
    2548:	000067b7          	lui	a5,0x6
    254c:	b3478793          	addi	a5,a5,-1228 # 5b34 <game>
    2550:	01378733          	add	a4,a5,s3
    2554:	01d74783          	lbu	a5,29(a4)
    2558:	f20792e3          	bnez	a5,247c <main+0x1418>
    255c:	02812603          	lw	a2,40(sp)
    2560:	00100693          	li	a3,1
    2564:	00d70ea3          	sb	a3,29(a4)
    2568:	01862783          	lw	a5,24(a2)
    256c:	00ad0d13          	addi	s10,s10,10
    2570:	00178793          	addi	a5,a5,1
    2574:	00f62c23          	sw	a5,24(a2)
    2578:	000407b7          	lui	a5,0x40
    257c:	5f77e663          	bltu	a5,s7,2b68 <main+0x1b04>
    2580:	ffffe7b7          	lui	a5,0xffffe
    2584:	f4f4d2e3          	bge	s1,a5,24c8 <main+0x1464>
    2588:	ffff07b7          	lui	a5,0xffff0
    258c:	00100b13          	li	s6,1
    2590:	ecf4c8e3          	blt	s1,a5,2460 <main+0x13fc>
    2594:	f01ff06f          	j	2494 <main+0x1430>
    2598:	0167d703          	lhu	a4,22(a5) # ffff0016 <__freertos_irq_stack_top+0xfffd7496>
    259c:	01e00693          	li	a3,30
    25a0:	cad710e3          	bne	a4,a3,2240 <main+0x11dc>
    25a4:	00c7a703          	lw	a4,12(a5)
    25a8:	0087a683          	lw	a3,8(a5)
    25ac:	40e00733          	neg	a4,a4
    25b0:	40d006b3          	neg	a3,a3
    25b4:	00d7a423          	sw	a3,8(a5)
    25b8:	00e7a623          	sw	a4,12(a5)
    25bc:	c85ff06f          	j	2240 <main+0x11dc>
    25c0:	05812603          	lw	a2,88(sp)
    25c4:	000c8313          	mv	t1,s9
    25c8:	000c0f13          	mv	t5,s8
    25cc:	000d0813          	mv	a6,s10
    25d0:	000a0893          	mv	a7,s4
    25d4:	08812b83          	lw	s7,136(sp)
    25d8:	000a8a13          	mv	s4,s5
    25dc:	08c12903          	lw	s2,140(sp)
    25e0:	09012483          	lw	s1,144(sp)
    25e4:	08412c83          	lw	s9,132(sp)
    25e8:	09412983          	lw	s3,148(sp)
    25ec:	09812c03          	lw	s8,152(sp)
    25f0:	09c12d03          	lw	s10,156(sp)
    25f4:	0a012d83          	lw	s11,160(sp)
    25f8:	0a412a83          	lw	s5,164(sp)
    25fc:	18060ce3          	beqz	a2,2f94 <main+0x1f30>
    2600:	02812783          	lw	a5,40(sp)
    2604:	02579b23          	sh	t0,54(a5)
    2608:	000e0663          	beqz	t3,2614 <main+0x15b0>
    260c:	02812783          	lw	a5,40(sp)
    2610:	03179e23          	sh	a7,60(a5)
    2614:	280b0063          	beqz	s6,2894 <main+0x1830>
    2618:	0107aa23          	sw	a6,20(a5)
    261c:	000f0463          	beqz	t5,2624 <main+0x15c0>
    2620:	03479c23          	sh	s4,56(a5)
    2624:	02812783          	lw	a5,40(sp)
    2628:	02679a23          	sh	t1,52(a5)
    262c:	02812683          	lw	a3,40(sp)
    2630:	f8b0c7b7          	lui	a5,0xf8b0c
    2634:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3478>
    2638:	00c6a703          	lw	a4,12(a3)
    263c:	415787b3          	sub	a5,a5,s5
    2640:	00170713          	addi	a4,a4,1
    2644:	00e6a623          	sw	a4,12(a3)
    2648:	f8b0c6b7          	lui	a3,0xf8b0c
    264c:	ff86a703          	lw	a4,-8(a3) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3478>
    2650:	01412583          	lw	a1,20(sp)
    2654:	ff86a683          	lw	a3,-8(a3)
    2658:	40870733          	sub	a4,a4,s0
    265c:	00e58733          	add	a4,a1,a4
    2660:	00e12a23          	sw	a4,20(sp)
    2664:	01c12703          	lw	a4,28(sp)
    2668:	02812603          	lw	a2,40(sp)
    266c:	01370733          	add	a4,a4,s3
    2670:	00e12e23          	sw	a4,28(sp)
    2674:	02012703          	lw	a4,32(sp)
    2678:	04264603          	lbu	a2,66(a2)
    267c:	00f707b3          	add	a5,a4,a5
    2680:	02f12023          	sw	a5,32(sp)
    2684:	117604e3          	beq	a2,s7,2f8c <main+0x1f28>
    2688:	03c12a03          	lw	s4,60(sp)
    268c:	03812623          	sw	s8,44(sp)
    2690:	04812783          	lw	a5,72(sp)
    2694:	00068a93          	mv	s5,a3
    2698:	00012c23          	sw	zero,24(sp)
    269c:	3e07a023          	sw	zero,992(a5)
    26a0:	00000d13          	li	s10,0
    26a4:	02012a23          	sw	zero,52(sp)
    26a8:	02012c23          	sw	zero,56(sp)
    26ac:	0d810513          	addi	a0,sp,216
    26b0:	119010ef          	jal	ra,3fc8 <service_frame>
    26b4:	02812783          	lw	a5,40(sp)
    26b8:	00c7a783          	lw	a5,12(a5)
    26bc:	0b278ae3          	beq	a5,s2,2f70 <main+0x1f0c>
    26c0:	10c12783          	lw	a5,268(sp)
    26c4:	08079ee3          	bnez	a5,2f60 <main+0x1efc>
    26c8:	0ec12783          	lw	a5,236(sp)
    26cc:	5a078863          	beqz	a5,2c7c <main+0x1c18>
    26d0:	0e812983          	lw	s3,232(sp)
    26d4:	0019c993          	xori	s3,s3,1
    26d8:	07412783          	lw	a5,116(sp)
    26dc:	00899b93          	slli	s7,s3,0x8
    26e0:	11312423          	sw	s3,264(sp)
    26e4:	017787b3          	add	a5,a5,s7
    26e8:	10078713          	addi	a4,a5,256
    26ec:	0007a023          	sw	zero,0(a5)
    26f0:	00478793          	addi	a5,a5,4
    26f4:	fef71ce3          	bne	a4,a5,26ec <main+0x1688>
    26f8:	03000793          	li	a5,48
    26fc:	02f987b3          	mul	a5,s3,a5
    2700:	f8b0c737          	lui	a4,0xf8b0c
    2704:	ff872703          	lw	a4,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3478>
    2708:	04e12023          	sw	a4,64(sp)
    270c:	04812703          	lw	a4,72(sp)
    2710:	00f707b3          	add	a5,a4,a5
    2714:	3907a903          	lw	s2,912(a5)
    2718:	3887ad83          	lw	s11,904(a5)
    271c:	05212823          	sw	s2,80(sp)
    2720:	5a0d8ee3          	beqz	s11,34dc <main+0x2478>
    2724:	5a090ce3          	beqz	s2,34dc <main+0x2478>
    2728:	02812683          	lw	a3,40(sp)
    272c:	000017b7          	lui	a5,0x1
    2730:	83078793          	addi	a5,a5,-2000 # 830 <CUSTOM2+0x7d5>
    2734:	0346d703          	lhu	a4,52(a3)
    2738:	02070713          	addi	a4,a4,32
    273c:	5ae7e0e3          	bltu	a5,a4,34dc <main+0x2478>
    2740:	03c6d703          	lhu	a4,60(a3)
    2744:	00000793          	li	a5,0
    2748:	02070863          	beqz	a4,2778 <main+0x1714>
    274c:	004007b7          	lui	a5,0x400
    2750:	1c078793          	addi	a5,a5,448 # 4001c0 <__freertos_irq_stack_top+0x3e7640>
    2754:	00f92023          	sw	a5,0(s2)
    2758:	00ff07b7          	lui	a5,0xff0
    275c:	00178793          	addi	a5,a5,1 # ff0001 <__freertos_irq_stack_top+0xfd7481>
    2760:	00f92223          	sw	a5,4(s2)
    2764:	ff0007b7          	lui	a5,0xff000
    2768:	00178793          	addi	a5,a5,1 # ff000001 <__freertos_irq_stack_top+0xfefe7481>
    276c:	00f92623          	sw	a5,12(s2)
    2770:	04412783          	lw	a5,68(sp)
    2774:	00092423          	sw	zero,8(s2)
    2778:	00016837          	lui	a6,0x16
    277c:	00010e37          	lui	t3,0x10
    2780:	b3480813          	addi	a6,a6,-1228 # 15b34 <game_runtime.c.2c9547a9+0xd672>
    2784:	00000e93          	li	t4,0
    2788:	00100093          	li	ra,1
    278c:	3bf00393          	li	t2,959
    2790:	2cf00293          	li	t0,719
    2794:	fffe0e13          	addi	t3,t3,-1 # ffff <game_runtime.c.2c9547a9+0x7b3d>
    2798:	00ff0fb7          	lui	t6,0xff0
    279c:	0a40006f          	j	2840 <main+0x17dc>
    27a0:	40875713          	srai	a4,a4,0x8
    27a4:	00561893          	slli	a7,a2,0x5
    27a8:	000066b7          	lui	a3,0x6
    27ac:	011d88b3          	add	a7,s11,a7
    27b0:	b3468693          	addi	a3,a3,-1228 # 5b34 <game>
    27b4:	0088d303          	lhu	t1,8(a7) # fffe2008 <__freertos_irq_stack_top+0xfffc9488>
    27b8:	00a686b3          	add	a3,a3,a0
    27bc:	0046a683          	lw	a3,4(a3)
    27c0:	00135f13          	srli	t5,t1,0x1
    27c4:	41e70733          	sub	a4,a4,t5
    27c8:	7e06c663          	bltz	a3,2fb4 <main+0x1f50>
    27cc:	4086d693          	srai	a3,a3,0x8
    27d0:	00e30333          	add	t1,t1,a4
    27d4:	06605263          	blez	t1,2838 <main+0x17d4>
    27d8:	00a8d883          	lhu	a7,10(a7)
    27dc:	0018d313          	srli	t1,a7,0x1
    27e0:	406686b3          	sub	a3,a3,t1
    27e4:	00d888b3          	add	a7,a7,a3
    27e8:	05105863          	blez	a7,2838 <main+0x17d4>
    27ec:	04e3c663          	blt	t2,a4,2838 <main+0x17d4>
    27f0:	04d2c463          	blt	t0,a3,2838 <main+0x17d4>
    27f4:	000068b7          	lui	a7,0x6
    27f8:	b3488893          	addi	a7,a7,-1228 # 5b34 <game>
    27fc:	00a88533          	add	a0,a7,a0
    2800:	01052883          	lw	a7,16(a0)
    2804:	01c77733          	and	a4,a4,t3
    2808:	00479513          	slli	a0,a5,0x4
    280c:	00b89893          	slli	a7,a7,0xb
    2810:	01069693          	slli	a3,a3,0x10
    2814:	00a90533          	add	a0,s2,a0
    2818:	00b8e5b3          	or	a1,a7,a1
    281c:	00d76733          	or	a4,a4,a3
    2820:	01f66633          	or	a2,a2,t6
    2824:	00f52423          	sw	a5,8(a0)
    2828:	00e52023          	sw	a4,0(a0)
    282c:	00c52223          	sw	a2,4(a0)
    2830:	00b52623          	sw	a1,12(a0)
    2834:	00178793          	addi	a5,a5,1
    2838:	001e8e93          	addi	t4,t4,1
    283c:	00280813          	addi	a6,a6,2
    2840:	02812703          	lw	a4,40(sp)
    2844:	03475703          	lhu	a4,52(a4)
    2848:	78eef263          	bgeu	t4,a4,2fcc <main+0x1f68>
    284c:	00085583          	lhu	a1,0(a6)
    2850:	00006737          	lui	a4,0x6
    2854:	b3470713          	addi	a4,a4,-1228 # 5b34 <game>
    2858:	00559513          	slli	a0,a1,0x5
    285c:	00a70733          	add	a4,a4,a0
    2860:	01a74683          	lbu	a3,26(a4)
    2864:	76168063          	beq	a3,ra,2fc4 <main+0x1f60>
    2868:	01b74603          	lbu	a2,27(a4)
    286c:	00260613          	addi	a2,a2,2
    2870:	00006737          	lui	a4,0x6
    2874:	b3470713          	addi	a4,a4,-1228 # 5b34 <game>
    2878:	00a70733          	add	a4,a4,a0
    287c:	00072703          	lw	a4,0(a4)
    2880:	f20750e3          	bgez	a4,27a0 <main+0x173c>
    2884:	fff74713          	not	a4,a4
    2888:	00875713          	srli	a4,a4,0x8
    288c:	fff74713          	not	a4,a4
    2890:	f15ff06f          	j	27a4 <main+0x1740>
    2894:	d80f08e3          	beqz	t5,2624 <main+0x15c0>
    2898:	02812783          	lw	a5,40(sp)
    289c:	03479c23          	sh	s4,56(a5)
    28a0:	d85ff06f          	j	2624 <main+0x15c0>
    28a4:	fff78793          	addi	a5,a5,-1
    28a8:	01079793          	slli	a5,a5,0x10
    28ac:	0107d793          	srli	a5,a5,0x10
    28b0:	00006eb7          	lui	t4,0x6
    28b4:	00678633          	add	a2,a5,t1
    28b8:	b34e8513          	addi	a0,t4,-1228 # 5b34 <game>
    28bc:	00161613          	slli	a2,a2,0x1
    28c0:	00c50633          	add	a2,a0,a2
    28c4:	00065e03          	lhu	t3,0(a2)
    28c8:	05412603          	lw	a2,84(sp)
    28cc:	000e8f93          	mv	t6,t4
    28d0:	005e1513          	slli	a0,t3,0x5
    28d4:	00c70633          	add	a2,a4,a2
    28d8:	b34e8e93          	addi	t4,t4,-1228
    28dc:	00161613          	slli	a2,a2,0x1
    28e0:	00ae8533          	add	a0,t4,a0
    28e4:	00170e93          	addi	t4,a4,1
    28e8:	b34f8713          	addi	a4,t6,-1228 # fefb34 <__freertos_irq_stack_top+0xfd6fb4>
    28ec:	00c70733          	add	a4,a4,a2
    28f0:	01e71023          	sh	t5,0(a4)
    28f4:	010e9713          	slli	a4,t4,0x10
    28f8:	01c69023          	sh	t3,0(a3)
    28fc:	01051c23          	sh	a6,24(a0)
    2900:	00058f23          	sb	zero,30(a1)
    2904:	00a88893          	addi	a7,a7,10
    2908:	01075713          	srli	a4,a4,0x10
    290c:	00100613          	li	a2,1
    2910:	f5cff06f          	j	206c <main+0x1008>
    2914:	000027b7          	lui	a5,0x2
    2918:	90078713          	addi	a4,a5,-1792 # 1900 <main+0x89c>
    291c:	01577463          	bgeu	a4,s5,2924 <main+0x18c0>
    2920:	00070a93          	mv	s5,a4
    2924:	06400793          	li	a5,100
    2928:	00faf463          	bgeu	s5,a5,2930 <main+0x18cc>
    292c:	06400a93          	li	s5,100
    2930:	01e00b13          	li	s6,30
    2934:	036a7b33          	remu	s6,s4,s6
    2938:	080b1063          	bnez	s6,29b8 <main+0x1954>
    293c:	06400813          	li	a6,100
    2940:	030ad833          	divu	a6,s5,a6
    2944:	05512c23          	sw	s5,88(sp)
    2948:	0f100893          	li	a7,241
    294c:	000a0a93          	mv	s5,s4
    2950:	00098a13          	mv	s4,s3
    2954:	00048993          	mv	s3,s1
    2958:	00080493          	mv	s1,a6
    295c:	02812803          	lw	a6,40(sp)
    2960:	00400713          	li	a4,4
    2964:	06000693          	li	a3,96
    2968:	00482783          	lw	a5,4(a6)
    296c:	04000593          	li	a1,64
    2970:	00000513          	li	a0,0
    2974:	00d79613          	slli	a2,a5,0xd
    2978:	00c7c7b3          	xor	a5,a5,a2
    297c:	0117d613          	srli	a2,a5,0x11
    2980:	00c7c7b3          	xor	a5,a5,a2
    2984:	00579613          	slli	a2,a5,0x5
    2988:	00c7c7b3          	xor	a5,a5,a2
    298c:	00f82223          	sw	a5,4(a6)
    2990:	0317f7b3          	remu	a5,a5,a7
    2994:	001b0b13          	addi	s6,s6,1
    2998:	16878613          	addi	a2,a5,360
    299c:	310010ef          	jal	ra,3cac <emit.constprop.0>
    29a0:	0f100893          	li	a7,241
    29a4:	fb649ce3          	bne	s1,s6,295c <main+0x18f8>
    29a8:	00098493          	mv	s1,s3
    29ac:	000a0993          	mv	s3,s4
    29b0:	000a8a13          	mv	s4,s5
    29b4:	05812a83          	lw	s5,88(sp)
    29b8:	03c00b13          	li	s6,60
    29bc:	036a7b33          	remu	s6,s4,s6
    29c0:	060b1c63          	bnez	s6,2a38 <main+0x19d4>
    29c4:	00700793          	li	a5,7
    29c8:	02fa87b3          	mul	a5,s5,a5
    29cc:	06400693          	li	a3,100
    29d0:	05412c23          	sw	s4,88(sp)
    29d4:	07512023          	sw	s5,96(sp)
    29d8:	00048a13          	mv	s4,s1
    29dc:	00098a93          	mv	s5,s3
    29e0:	03000893          	li	a7,48
    29e4:	00090993          	mv	s3,s2
    29e8:	02d7d7b3          	divu	a5,a5,a3
    29ec:	fff78813          	addi	a6,a5,-1
    29f0:	00078493          	mv	s1,a5
    29f4:	00080913          	mv	s2,a6
    29f8:	031b05b3          	mul	a1,s6,a7
    29fc:	00300713          	li	a4,3
    2a00:	07000693          	li	a3,112
    2a04:	1e000613          	li	a2,480
    2a08:	00100513          	li	a0,1
    2a0c:	001b0b13          	addi	s6,s6,1
    2a10:	0325d5b3          	divu	a1,a1,s2
    2a14:	02858593          	addi	a1,a1,40
    2a18:	294010ef          	jal	ra,3cac <emit.constprop.0>
    2a1c:	03000893          	li	a7,48
    2a20:	fc9b1ce3          	bne	s6,s1,29f8 <main+0x1994>
    2a24:	00098913          	mv	s2,s3
    2a28:	000a0493          	mv	s1,s4
    2a2c:	000a8993          	mv	s3,s5
    2a30:	05812a03          	lw	s4,88(sp)
    2a34:	06012a83          	lw	s5,96(sp)
    2a38:	05a00813          	li	a6,90
    2a3c:	030a7833          	remu	a6,s4,a6
    2a40:	08081863          	bnez	a6,2ad0 <main+0x1a6c>
    2a44:	004a9893          	slli	a7,s5,0x4
    2a48:	06400793          	li	a5,100
    2a4c:	02f8d8b3          	divu	a7,a7,a5
    2a50:	02812703          	lw	a4,40(sp)
    2a54:	05412c23          	sw	s4,88(sp)
    2a58:	07512023          	sw	s5,96(sp)
    2a5c:	00472783          	lw	a5,4(a4)
    2a60:	00048a13          	mv	s4,s1
    2a64:	00098a93          	mv	s5,s3
    2a68:	00d79693          	slli	a3,a5,0xd
    2a6c:	00d7c7b3          	xor	a5,a5,a3
    2a70:	0117d693          	srli	a3,a5,0x11
    2a74:	00d7c7b3          	xor	a5,a5,a3
    2a78:	00579693          	slli	a3,a5,0x5
    2a7c:	00d7c7b3          	xor	a5,a5,a3
    2a80:	00090993          	mv	s3,s2
    2a84:	00f72223          	sw	a5,4(a4)
    2a88:	0ff7fb13          	zext.b	s6,a5
    2a8c:	00080493          	mv	s1,a6
    2a90:	00088913          	mv	s2,a7
    2a94:	00849593          	slli	a1,s1,0x8
    2a98:	0325d5b3          	divu	a1,a1,s2
    2a9c:	00148493          	addi	s1,s1,1
    2aa0:	00200713          	li	a4,2
    2aa4:	0a000693          	li	a3,160
    2aa8:	1e000613          	li	a2,480
    2aac:	00200513          	li	a0,2
    2ab0:	016585b3          	add	a1,a1,s6
    2ab4:	1f8010ef          	jal	ra,3cac <emit.constprop.0>
    2ab8:	fc991ee3          	bne	s2,s1,2a94 <main+0x1a30>
    2abc:	00098913          	mv	s2,s3
    2ac0:	000a0493          	mv	s1,s4
    2ac4:	000a8993          	mv	s3,s5
    2ac8:	05812a03          	lw	s4,88(sp)
    2acc:	06012a83          	lw	s5,96(sp)
    2ad0:	00600793          	li	a5,6
    2ad4:	02fa77b3          	remu	a5,s4,a5
    2ad8:	e6079063          	bnez	a5,2138 <main+0x10d4>
    2adc:	06400693          	li	a3,100
    2ae0:	02dadab3          	divu	s5,s5,a3
    2ae4:	00500693          	li	a3,5
    2ae8:	02da0b33          	mul	s6,s4,a3
    2aec:	00078a13          	mv	s4,a5
    2af0:	008a1593          	slli	a1,s4,0x8
    2af4:	00300713          	li	a4,3
    2af8:	001a0a13          	addi	s4,s4,1
    2afc:	09000693          	li	a3,144
    2b00:	1e000613          	li	a2,480
    2b04:	00300513          	li	a0,3
    2b08:	0355d5b3          	divu	a1,a1,s5
    2b0c:	016585b3          	add	a1,a1,s6
    2b10:	19c010ef          	jal	ra,3cac <emit.constprop.0>
    2b14:	fd5a1ee3          	bne	s4,s5,2af0 <main+0x1a8c>
    2b18:	e20ff06f          	j	2138 <main+0x10d4>
    2b1c:	00000793          	li	a5,0
    2b20:	00000993          	li	s3,0
    2b24:	b25ff06f          	j	2648 <main+0x15e4>
    2b28:	000b9a63          	bnez	s7,2b3c <main+0x1ad8>
    2b2c:	02812783          	lw	a5,40(sp)
    2b30:	0437c703          	lbu	a4,67(a5)
    2b34:	00100793          	li	a5,1
    2b38:	c6f71263          	bne	a4,a5,1f9c <main+0xf38>
    2b3c:	f8b0c737          	lui	a4,0xf8b0c
    2b40:	ff872783          	lw	a5,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3478>
    2b44:	ff872703          	lw	a4,-8(a4)
    2b48:	01412703          	lw	a4,20(sp)
    2b4c:	408787b3          	sub	a5,a5,s0
    2b50:	fffd0d13          	addi	s10,s10,-1
    2b54:	00f707b3          	add	a5,a4,a5
    2b58:	00f12a23          	sw	a5,20(sp)
    2b5c:	1a0d02e3          	beqz	s10,3500 <main+0x249c>
    2b60:	00000993          	li	s3,0
    2b64:	b8cff06f          	j	1ef0 <main+0xe8c>
    2b68:	000107b7          	lui	a5,0x10
    2b6c:	00f907b3          	add	a5,s2,a5
    2b70:	0005c737          	lui	a4,0x5c
    2b74:	00100b13          	li	s6,1
    2b78:	8ef764e3          	bltu	a4,a5,2460 <main+0x13fc>
    2b7c:	8d5ff06f          	j	2450 <main+0x13ec>
    2b80:	b20b06e3          	beqz	s6,26ac <main+0x1648>
    2b84:	04412b03          	lw	s6,68(sp)
    2b88:	b10ff06f          	j	1e98 <main+0xe34>
    2b8c:	00800513          	li	a0,8
    2b90:	414010ef          	jal	ra,3fa4 <stop>
    2b94:	00700513          	li	a0,7
    2b98:	40c010ef          	jal	ra,3fa4 <stop>
    2b9c:	00600513          	li	a0,6
    2ba0:	404010ef          	jal	ra,3fa4 <stop>
    2ba4:	03c12a03          	lw	s4,60(sp)
    2ba8:	0006a783          	lw	a5,0(a3)
    2bac:	0446d583          	lhu	a1,68(a3)
    2bb0:	0466c603          	lbu	a2,70(a3)
    2bb4:	03812623          	sw	s8,44(sp)
    2bb8:	00000713          	li	a4,0
    2bbc:	000066b7          	lui	a3,0x6
    2bc0:	b3468693          	addi	a3,a3,-1228 # 5b34 <game>
    2bc4:	00e686b3          	add	a3,a3,a4
    2bc8:	00068023          	sb	zero,0(a3)
    2bcc:	08012683          	lw	a3,128(sp)
    2bd0:	00170713          	addi	a4,a4,1 # 5c001 <__freertos_irq_stack_top+0x43481>
    2bd4:	fed714e3          	bne	a4,a3,2bbc <main+0x1b58>
    2bd8:	02812703          	lw	a4,40(sp)
    2bdc:	00f72023          	sw	a5,0(a4)
    2be0:	00079463          	bnez	a5,2be8 <main+0x1b84>
    2be4:	00100793          	li	a5,1
    2be8:	02812703          	lw	a4,40(sp)
    2bec:	fff00693          	li	a3,-1
    2bf0:	00f72223          	sw	a5,4(a4)
    2bf4:	000017b7          	lui	a5,0x1
    2bf8:	80078793          	addi	a5,a5,-2048 # 800 <CUSTOM2+0x7a5>
    2bfc:	02f71b23          	sh	a5,54(a4)
    2c00:	000177b7          	lui	a5,0x17
    2c04:	b3478713          	addi	a4,a5,-1228 # 16b34 <game_runtime.c.2c9547a9+0xe672>
    2c08:	7ff00793          	li	a5,2047
    2c0c:	00f71023          	sh	a5,0(a4)
    2c10:	fff78793          	addi	a5,a5,-1
    2c14:	00270713          	addi	a4,a4,2
    2c18:	fed79ae3          	bne	a5,a3,2c0c <main+0x1ba8>
    2c1c:	02812503          	lw	a0,40(sp)
    2c20:	f8b0c737          	lui	a4,0xf8b0c
    2c24:	ff872783          	lw	a5,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3478>
    2c28:	ff872683          	lw	a3,-8(a4)
    2c2c:	0001e737          	lui	a4,0x1e
    2c30:	02e52623          	sw	a4,44(a0)
    2c34:	00024737          	lui	a4,0x24
    2c38:	02e52823          	sw	a4,48(a0)
    2c3c:	30300713          	li	a4,771
    2c40:	04e51023          	sh	a4,64(a0)
    2c44:	02800713          	li	a4,40
    2c48:	02e51e23          	sh	a4,60(a0)
    2c4c:	01412703          	lw	a4,20(sp)
    2c50:	408787b3          	sub	a5,a5,s0
    2c54:	01b52823          	sw	s11,16(a0)
    2c58:	00f707b3          	add	a5,a4,a5
    2c5c:	04b51223          	sh	a1,68(a0)
    2c60:	04c50323          	sb	a2,70(a0)
    2c64:	00f12a23          	sw	a5,20(sp)
    2c68:	a29ff06f          	j	2690 <main+0x162c>
    2c6c:	00c007b7          	lui	a5,0xc00
    2c70:	00100713          	li	a4,1
    2c74:	00e7a823          	sw	a4,16(a5) # c00010 <__freertos_irq_stack_top+0xbe7490>
    2c78:	ad0ff06f          	j	1f48 <main+0xee4>
    2c7c:	10412983          	lw	s3,260(sp)
    2c80:	0019f993          	andi	s3,s3,1
    2c84:	a55ff06f          	j	26d8 <main+0x1674>
    2c88:	fff00793          	li	a5,-1
    2c8c:	00f9a023          	sw	a5,0(s3)
    2c90:	01f00713          	li	a4,31
    2c94:	01fa7793          	andi	a5,s4,31
    2c98:	20e784e3          	beq	a5,a4,36a0 <main+0x263c>
    2c9c:	001a0a13          	addi	s4,s4,1
    2ca0:	00898993          	addi	s3,s3,8
    2ca4:	01090913          	addi	s2,s2,16
    2ca8:	0c9a00e3          	beq	s4,s1,3568 <main+0x2504>
    2cac:	000a0863          	beqz	s4,2cbc <main+0x1c58>
    2cb0:	00892703          	lw	a4,8(s2)
    2cb4:	ff892783          	lw	a5,-8(s2)
    2cb8:	0af764e3          	bltu	a4,a5,3560 <main+0x24fc>
    2cbc:	00495783          	lhu	a5,4(s2)
    2cc0:	06012703          	lw	a4,96(sp)
    2cc4:	08e7fee3          	bgeu	a5,a4,3560 <main+0x24fc>
    2cc8:	00794f83          	lbu	t6,7(s2)
    2ccc:	09ff6ae3          	bltu	t5,t6,3560 <main+0x24fc>
    2cd0:	00579793          	slli	a5,a5,0x5
    2cd4:	00fd87b3          	add	a5,s11,a5
    2cd8:	0087d703          	lhu	a4,8(a5)
    2cdc:	080702e3          	beqz	a4,3560 <main+0x24fc>
    2ce0:	00a7d683          	lhu	a3,10(a5)
    2ce4:	06068ee3          	beqz	a3,3560 <main+0x24fc>
    2ce8:	00e7ce03          	lbu	t3,14(a5)
    2cec:	00300613          	li	a2,3
    2cf0:	07c668e3          	bltu	a2,t3,3560 <main+0x24fc>
    2cf4:	0007a803          	lw	a6,0(a5)
    2cf8:	07f87813          	andi	a6,a6,127
    2cfc:	060812e3          	bnez	a6,3560 <main+0x24fc>
    2d00:	0047a503          	lw	a0,4(a5)
    2d04:	00f57813          	andi	a6,a0,15
    2d08:	04081ce3          	bnez	a6,3560 <main+0x24fc>
    2d0c:	00171813          	slli	a6,a4,0x1
    2d10:	050568e3          	bltu	a0,a6,3560 <main+0x24fc>
    2d14:	0147a503          	lw	a0,20(a5)
    2d18:	040514e3          	bnez	a0,3560 <main+0x24fc>
    2d1c:	0187a503          	lw	a0,24(a5)
    2d20:	040510e3          	bnez	a0,3560 <main+0x24fc>
    2d24:	01c7a503          	lw	a0,28(a5)
    2d28:	02051ce3          	bnez	a0,3560 <main+0x24fc>
    2d2c:	00091803          	lh	a6,0(s2)
    2d30:	00291283          	lh	t0,2(s2)
    2d34:	00080893          	mv	a7,a6
    2d38:	00085463          	bgez	a6,2d40 <main+0x1cdc>
    2d3c:	00000893          	li	a7,0
    2d40:	01070733          	add	a4,a4,a6
    2d44:	50000513          	li	a0,1280
    2d48:	00e55463          	bge	a0,a4,2d50 <main+0x1cec>
    2d4c:	50000713          	li	a4,1280
    2d50:	f2e8dce3          	bge	a7,a4,2c88 <main+0x1c24>
    2d54:	00028813          	mv	a6,t0
    2d58:	0002d463          	bgez	t0,2d60 <main+0x1cfc>
    2d5c:	00000813          	li	a6,0
    2d60:	00568533          	add	a0,a3,t0
    2d64:	2d000693          	li	a3,720
    2d68:	00a6d463          	bge	a3,a0,2d70 <main+0x1d0c>
    2d6c:	2d000513          	li	a0,720
    2d70:	f0a85ce3          	bge	a6,a0,2c88 <main+0x1c24>
    2d74:	410503b3          	sub	t2,a0,a6
    2d78:	411706b3          	sub	a3,a4,a7
    2d7c:	027682b3          	mul	t0,a3,t2
    2d80:	027696b3          	mulh	a3,a3,t2
    2d84:	005a82b3          	add	t0,s5,t0
    2d88:	0152b3b3          	sltu	t2,t0,s5
    2d8c:	00028a93          	mv	s5,t0
    2d90:	00db0b33          	add	s6,s6,a3
    2d94:	01638b33          	add	s6,t2,s6
    2d98:	100f8ce3          	beqz	t6,36b0 <main+0x264c>
    2d9c:	00694783          	lbu	a5,6(s2)
    2da0:	002e7e13          	andi	t3,t3,2
    2da4:	000e0463          	beqz	t3,2dac <main+0x1d48>
    2da8:	ee0780e3          	beqz	a5,2c88 <main+0x1c24>
    2dac:	0068d893          	srli	a7,a7,0x6
    2db0:	00685813          	srli	a6,a6,0x6
    2db4:	fff70793          	addi	a5,a4,-1 # 23fff <__freertos_irq_stack_top+0xb47f>
    2db8:	fff50693          	addi	a3,a0,-1
    2dbc:	0067d793          	srli	a5,a5,0x6
    2dc0:	0066d693          	srli	a3,a3,0x6
    2dc4:	411f0733          	sub	a4,t5,a7
    2dc8:	410f0e33          	sub	t3,t5,a6
    2dcc:	00de0e33          	add	t3,t3,a3
    2dd0:	00f70733          	add	a4,a4,a5
    2dd4:	03c70533          	mul	a0,a4,t3
    2dd8:	01079293          	slli	t0,a5,0x10
    2ddc:	01069f93          	slli	t6,a3,0x10
    2de0:	0112e2b3          	or	t0,t0,a7
    2de4:	010fefb3          	or	t6,t6,a6
    2de8:	0059a023          	sw	t0,0(s3)
    2dec:	01f9a223          	sw	t6,4(s3)
    2df0:	03c73733          	mulhu	a4,a4,t3
    2df4:	00ab8533          	add	a0,s7,a0
    2df8:	01753e33          	sltu	t3,a0,s7
    2dfc:	00050b93          	mv	s7,a0
    2e00:	00ec0733          	add	a4,s8,a4
    2e04:	00ee0c33          	add	s8,t3,a4
    2e08:	000c1663          	bnez	s8,2e14 <main+0x1db0>
    2e0c:	00008737          	lui	a4,0x8
    2e10:	04a776e3          	bgeu	a4,a0,365c <main+0x25f8>
    2e14:	03012983          	lw	s3,48(sp)
    2e18:	03000793          	li	a5,48
    2e1c:	04812703          	lw	a4,72(sp)
    2e20:	02f987b3          	mul	a5,s3,a5
    2e24:	05012583          	lw	a1,80(sp)
    2e28:	00048613          	mv	a2,s1
    2e2c:	000d8513          	mv	a0,s11
    2e30:	03c12b83          	lw	s7,60(sp)
    2e34:	00040a93          	mv	s5,s0
    2e38:	00f707b3          	add	a5,a4,a5
    2e3c:	3a078323          	sb	zero,934(a5)
    2e40:	47d000ef          	jal	ra,3abc <work_size>
    2e44:	00050793          	mv	a5,a0
    2e48:	03000713          	li	a4,48
    2e4c:	02e989b3          	mul	s3,s3,a4
    2e50:	f8b0c637          	lui	a2,0xf8b0c
    2e54:	ff862683          	lw	a3,-8(a2) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3478>
    2e58:	05812503          	lw	a0,88(sp)
    2e5c:	04812583          	lw	a1,72(sp)
    2e60:	02812703          	lw	a4,40(sp)
    2e64:	40a686b3          	sub	a3,a3,a0
    2e68:	01412503          	lw	a0,20(sp)
    2e6c:	00c72903          	lw	s2,12(a4) # 800c <game_visual.c.d7a876a4+0x388>
    2e70:	01758733          	add	a4,a1,s7
    2e74:	013589b3          	add	s3,a1,s3
    2e78:	18d72c23          	sw	a3,408(a4)
    2e7c:	3a09a683          	lw	a3,928(s3)
    2e80:	0aa72c23          	sw	a0,184(a4)
    2e84:	01c12503          	lw	a0,28(sp)
    2e88:	0ad72823          	sw	a3,176(a4)
    2e8c:	02012683          	lw	a3,32(sp)
    2e90:	0aa72e23          	sw	a0,188(a4)
    2e94:	05c12503          	lw	a0,92(sp)
    2e98:	0b272223          	sw	s2,164(a4)
    2e9c:	0a972623          	sw	s1,172(a4)
    2ea0:	0af72a23          	sw	a5,180(a4)
    2ea4:	0cd72023          	sw	a3,192(a4)
    2ea8:	ff862683          	lw	a3,-8(a2)
    2eac:	0ca72c23          	sw	a0,216(a4)
    2eb0:	04012503          	lw	a0,64(sp)
    2eb4:	3305a603          	lw	a2,816(a1)
    2eb8:	40a686b3          	sub	a3,a3,a0
    2ebc:	0cd72223          	sw	a3,196(a4)
    2ec0:	04060863          	beqz	a2,2f10 <main+0x1eac>
    2ec4:	3345a503          	lw	a0,820(a1)
    2ec8:	3385a683          	lw	a3,824(a1)
    2ecc:	33c5a703          	lw	a4,828(a1)
    2ed0:	02a78633          	mul	a2,a5,a0
    2ed4:	00e68733          	add	a4,a3,a4
    2ed8:	00d735b3          	sltu	a1,a4,a3
    2edc:	02a7b7b3          	mulhu	a5,a5,a0
    2ee0:	0ff60693          	addi	a3,a2,255
    2ee4:	00c6b633          	sltu	a2,a3,a2
    2ee8:	0086d693          	srli	a3,a3,0x8
    2eec:	00f60633          	add	a2,a2,a5
    2ef0:	01861793          	slli	a5,a2,0x18
    2ef4:	00d7e6b3          	or	a3,a5,a3
    2ef8:	00e687b3          	add	a5,a3,a4
    2efc:	00865613          	srli	a2,a2,0x8
    2f00:	00d7b733          	sltu	a4,a5,a3
    2f04:	00b606b3          	add	a3,a2,a1
    2f08:	00d70733          	add	a4,a4,a3
    2f0c:	00070463          	beqz	a4,2f14 <main+0x1eb0>
    2f10:	fff00793          	li	a5,-1
    2f14:	04812703          	lw	a4,72(sp)
    2f18:	01770bb3          	add	s7,a4,s7
    2f1c:	02812703          	lw	a4,40(sp)
    2f20:	0cfbaa23          	sw	a5,212(s7)
    2f24:	f8b0c7b7          	lui	a5,0xf8b0c
    2f28:	04274a03          	lbu	s4,66(a4)
    2f2c:	04374483          	lbu	s1,67(a4)
    2f30:	ff87a703          	lw	a4,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3478>
    2f34:	0ff0000f          	fence
    2f38:	0000500f          	.word	0x0000500f
    2f3c:	0ff0000f          	fence
    2f40:	ff87a783          	lw	a5,-8(a5)
    2f44:	00100693          	li	a3,1
    2f48:	10d12623          	sw	a3,268(sp)
    2f4c:	40e787b3          	sub	a5,a5,a4
    2f50:	18fbae23          	sw	a5,412(s7)
    2f54:	02012023          	sw	zero,32(sp)
    2f58:	00012e23          	sw	zero,28(sp)
    2f5c:	00012a23          	sw	zero,20(sp)
    2f60:	0d810513          	addi	a0,sp,216
    2f64:	064010ef          	jal	ra,3fc8 <service_frame>
    2f68:	000a8993          	mv	s3,s5
    2f6c:	e75fe06f          	j	1de0 <main+0xd7c>
    2f70:	02812783          	lw	a5,40(sp)
    2f74:	0427c783          	lbu	a5,66(a5)
    2f78:	f5479463          	bne	a5,s4,26c0 <main+0x165c>
    2f7c:	02812783          	lw	a5,40(sp)
    2f80:	0437c783          	lbu	a5,67(a5)
    2f84:	f2979e63          	bne	a5,s1,26c0 <main+0x165c>
    2f88:	fd9ff06f          	j	2f60 <main+0x1efc>
    2f8c:	fffd0d13          	addi	s10,s10,-1
    2f90:	bcdff06f          	j	2b5c <main+0x1af8>
    2f94:	560e0063          	beqz	t3,34f4 <main+0x2490>
    2f98:	02812783          	lw	a5,40(sp)
    2f9c:	03179e23          	sh	a7,60(a5)
    2fa0:	540b0263          	beqz	s6,34e4 <main+0x2480>
    2fa4:	0107aa23          	sw	a6,20(a5)
    2fa8:	e80f0263          	beqz	t5,262c <main+0x15c8>
    2fac:	03479c23          	sh	s4,56(a5)
    2fb0:	e7cff06f          	j	262c <main+0x15c8>
    2fb4:	fff6c693          	not	a3,a3
    2fb8:	0086d693          	srli	a3,a3,0x8
    2fbc:	fff6c693          	not	a3,a3
    2fc0:	811ff06f          	j	27d0 <main+0x176c>
    2fc4:	00600613          	li	a2,6
    2fc8:	8a9ff06f          	j	2870 <main+0x180c>
    2fcc:	02812683          	lw	a3,40(sp)
    2fd0:	0436c703          	lbu	a4,67(a3)
    2fd4:	08071663          	bnez	a4,3060 <main+0x1ffc>
    2fd8:	0466c703          	lbu	a4,70(a3)
    2fdc:	00071c63          	bnez	a4,2ff4 <main+0x1f90>
    2fe0:	0386d703          	lhu	a4,56(a3)
    2fe4:	00070863          	beqz	a4,2ff4 <main+0x1f90>
    2fe8:	00c6a703          	lw	a4,12(a3)
    2fec:	00477713          	andi	a4,a4,4
    2ff0:	06071863          	bnez	a4,3060 <main+0x1ffc>
    2ff4:	02812703          	lw	a4,40(sp)
    2ff8:	00479613          	slli	a2,a5,0x4
    2ffc:	00c90633          	add	a2,s2,a2
    3000:	02c72703          	lw	a4,44(a4)
    3004:	40875693          	srai	a3,a4,0x8
    3008:	00075863          	bgez	a4,3018 <main+0x1fb4>
    300c:	fff74713          	not	a4,a4
    3010:	00875713          	srli	a4,a4,0x8
    3014:	fff74693          	not	a3,a4
    3018:	02812703          	lw	a4,40(sp)
    301c:	ff068693          	addi	a3,a3,-16
    3020:	03072703          	lw	a4,48(a4)
    3024:	4a074463          	bltz	a4,34cc <main+0x2468>
    3028:	40875713          	srai	a4,a4,0x8
    302c:	ff070713          	addi	a4,a4,-16
    3030:	01069693          	slli	a3,a3,0x10
    3034:	01071713          	slli	a4,a4,0x10
    3038:	0106d693          	srli	a3,a3,0x10
    303c:	00d76733          	or	a4,a4,a3
    3040:	00e62023          	sw	a4,0(a2)
    3044:	00ff0737          	lui	a4,0xff0
    3048:	00e62223          	sw	a4,4(a2)
    304c:	ff000737          	lui	a4,0xff000
    3050:	00270713          	addi	a4,a4,2 # ff000002 <__freertos_irq_stack_top+0xfefe7482>
    3054:	00f62423          	sw	a5,8(a2)
    3058:	00e62623          	sw	a4,12(a2)
    305c:	00178793          	addi	a5,a5,1
    3060:	00ff0537          	lui	a0,0xff0
    3064:	ff000637          	lui	a2,0xff000
    3068:	00479713          	slli	a4,a5,0x4
    306c:	00e90733          	add	a4,s2,a4
    3070:	00360693          	addi	a3,a2,3 # ff000003 <__freertos_irq_stack_top+0xfefe7483>
    3074:	01550593          	addi	a1,a0,21 # ff0015 <__freertos_irq_stack_top+0xfd7495>
    3078:	3c000813          	li	a6,960
    307c:	01072023          	sw	a6,0(a4)
    3080:	00f72423          	sw	a5,8(a4)
    3084:	00d72623          	sw	a3,12(a4)
    3088:	00b72223          	sw	a1,4(a4)
    308c:	00178793          	addi	a5,a5,1
    3090:	00000693          	li	a3,0
    3094:	01800893          	li	a7,24
    3098:	00280837          	lui	a6,0x280
    309c:	00750513          	addi	a0,a0,7
    30a0:	01060613          	addi	a2,a2,16
    30a4:	02c0006f          	j	30d0 <main+0x206c>
    30a8:	03168733          	mul	a4,a3,a7
    30ac:	00c68e33          	add	t3,a3,a2
    30b0:	00f32423          	sw	a5,8(t1) # 8008 <game_visual.c.d7a876a4+0x384>
    30b4:	00a32223          	sw	a0,4(t1)
    30b8:	01c32623          	sw	t3,12(t1)
    30bc:	00058793          	mv	a5,a1
    30c0:	00168693          	addi	a3,a3,1
    30c4:	3e870713          	addi	a4,a4,1000
    30c8:	01076733          	or	a4,a4,a6
    30cc:	00e32023          	sw	a4,0(t1)
    30d0:	02812703          	lw	a4,40(sp)
    30d4:	00178593          	addi	a1,a5,1
    30d8:	04074e03          	lbu	t3,64(a4)
    30dc:	00479713          	slli	a4,a5,0x4
    30e0:	01270333          	add	t1,a4,s2
    30e4:	fdc6e2e3          	bltu	a3,t3,30a8 <main+0x2044>
    30e8:	00ff08b7          	lui	a7,0xff0
    30ec:	ff000837          	lui	a6,0xff000
    30f0:	00000613          	li	a2,0
    30f4:	01800e13          	li	t3,24
    30f8:	00500337          	lui	t1,0x500
    30fc:	00888893          	addi	a7,a7,8 # ff0008 <__freertos_irq_stack_top+0xfd7488>
    3100:	02080813          	addi	a6,a6,32 # ff000020 <__freertos_irq_stack_top+0xfefe74a0>
    3104:	0340006f          	j	3138 <main+0x20d4>
    3108:	03c606b3          	mul	a3,a2,t3
    310c:	01060eb3          	add	t4,a2,a6
    3110:	00f52423          	sw	a5,8(a0)
    3114:	00459713          	slli	a4,a1,0x4
    3118:	00058793          	mv	a5,a1
    311c:	01152223          	sw	a7,4(a0)
    3120:	01d52623          	sw	t4,12(a0)
    3124:	00158593          	addi	a1,a1,1
    3128:	00160613          	addi	a2,a2,1
    312c:	3e868693          	addi	a3,a3,1000
    3130:	0066e6b3          	or	a3,a3,t1
    3134:	00d52023          	sw	a3,0(a0)
    3138:	02812683          	lw	a3,40(sp)
    313c:	00e90533          	add	a0,s2,a4
    3140:	0416c683          	lbu	a3,65(a3)
    3144:	fcd662e3          	bltu	a2,a3,3108 <main+0x20a4>
    3148:	02812683          	lw	a3,40(sp)
    314c:	000f4f37          	lui	t5,0xf4
    3150:	00010eb7          	lui	t4,0x10
    3154:	0186a583          	lw	a1,24(a3)
    3158:	0146a503          	lw	a0,20(a3)
    315c:	03c6d603          	lhu	a2,60(a3)
    3160:	0cb12223          	sw	a1,196(sp)
    3164:	010005b7          	lui	a1,0x1000
    3168:	ff0006b7          	lui	a3,0xff000
    316c:	fd058593          	addi	a1,a1,-48 # ffffd0 <__freertos_irq_stack_top+0xfe7450>
    3170:	0ca12023          	sw	a0,192(sp)
    3174:	0cc12423          	sw	a2,200(sp)
    3178:	0c010293          	addi	t0,sp,192
    317c:	00880fb7          	lui	t6,0x880
    3180:	03068513          	addi	a0,a3,48 # ff000030 <__freertos_irq_stack_top+0xfefe74b0>
    3184:	00b785b3          	add	a1,a5,a1
    3188:	240f0f13          	addi	t5,t5,576 # f4240 <__freertos_irq_stack_top+0xdb6c0>
    318c:	00018a37          	lui	s4,0x18
    3190:	fffe8e93          	addi	t4,t4,-1 # ffff <game_runtime.c.2c9547a9+0x7b3d>
    3194:	00ff04b7          	lui	s1,0xff0
    3198:	00a00093          	li	ra,10
    319c:	44800b13          	li	s6,1096
    31a0:	00280c37          	lui	s8,0x280
    31a4:	04268c93          	addi	s9,a3,66
    31a8:	0002a803          	lw	a6,0(t0)
    31ac:	00b50e33          	add	t3,a0,a1
    31b0:	00050393          	mv	t2,a0
    31b4:	03e87833          	remu	a6,a6,t5
    31b8:	3e800313          	li	t1,1000
    31bc:	6a0a0893          	addi	a7,s4,1696 # 186a0 <_end+0xb20>
    31c0:	004e1613          	slli	a2,t3,0x4
    31c4:	01260633          	add	a2,a2,s2
    31c8:	01f366b3          	or	a3,t1,t6
    31cc:	00d62023          	sw	a3,0(a2)
    31d0:	01c62423          	sw	t3,8(a2)
    31d4:	00762623          	sw	t2,12(a2)
    31d8:	01030313          	addi	t1,t1,16 # 500010 <__freertos_irq_stack_top+0x4e7490>
    31dc:	001e0e13          	addi	t3,t3,1
    31e0:	00138393          	addi	t2,t2,1 # 40001 <__freertos_irq_stack_top+0x27481>
    31e4:	031856b3          	divu	a3,a6,a7
    31e8:	00968693          	addi	a3,a3,9
    31ec:	01d6f6b3          	and	a3,a3,t4
    31f0:	0096e6b3          	or	a3,a3,s1
    31f4:	00d62223          	sw	a3,4(a2)
    31f8:	03187833          	remu	a6,a6,a7
    31fc:	0218d8b3          	divu	a7,a7,ra
    3200:	fd6310e3          	bne	t1,s6,31c0 <main+0x215c>
    3204:	00650513          	addi	a0,a0,6
    3208:	00428293          	addi	t0,t0,4
    320c:	018f8fb3          	add	t6,t6,s8
    3210:	f9951ce3          	bne	a0,s9,31a8 <main+0x2144>
    3214:	02812603          	lw	a2,40(sp)
    3218:	01278493          	addi	s1,a5,18
    321c:	04264683          	lbu	a3,66(a2)
    3220:	32069863          	bnez	a3,3550 <main+0x24ec>
    3224:	04364603          	lbu	a2,67(a2)
    3228:	00100693          	li	a3,1
    322c:	2ed60463          	beq	a2,a3,3514 <main+0x24b0>
    3230:	00449793          	slli	a5,s1,0x4
    3234:	01400737          	lui	a4,0x1400
    3238:	00f907b3          	add	a5,s2,a5
    323c:	3e870713          	addi	a4,a4,1000 # 14003e8 <__freertos_irq_stack_top+0x13e7868>
    3240:	00e7a023          	sw	a4,0(a5)
    3244:	00ff0737          	lui	a4,0xff0
    3248:	01670713          	addi	a4,a4,22 # ff0016 <__freertos_irq_stack_top+0xfd7496>
    324c:	00e7a223          	sw	a4,4(a5)
    3250:	ff000737          	lui	a4,0xff000
    3254:	06170713          	addi	a4,a4,97 # ff000061 <__freertos_irq_stack_top+0xfefe74e1>
    3258:	0097a423          	sw	s1,8(a5)
    325c:	00e7a623          	sw	a4,12(a5)
    3260:	00148493          	addi	s1,s1,1 # ff0001 <__freertos_irq_stack_top+0xfd7481>
    3264:	2604cc63          	bltz	s1,34dc <main+0x2478>
    3268:	02812783          	lw	a5,40(sp)
    326c:	04812603          	lw	a2,72(sp)
    3270:	0347d703          	lhu	a4,52(a5)
    3274:	0447d683          	lhu	a3,68(a5)
    3278:	017607b3          	add	a5,a2,s7
    327c:	18e7a423          	sw	a4,392(a5)
    3280:	18d7a623          	sw	a3,396(a5)
    3284:	000017b7          	lui	a5,0x1
    3288:	34e62a23          	sw	a4,852(a2)
    328c:	87278793          	addi	a5,a5,-1934 # 872 <CUSTOM2+0x817>
    3290:	2497c663          	blt	a5,s1,34dc <main+0x2478>
    3294:	409787b3          	sub	a5,a5,s1
    3298:	04100693          	li	a3,65
    329c:	24f6f063          	bgeu	a3,a5,34dc <main+0x2478>
    32a0:	00060793          	mv	a5,a2
    32a4:	3587a683          	lw	a3,856(a5)
    32a8:	3487a503          	lw	a0,840(a5)
    32ac:	35c7a783          	lw	a5,860(a5)
    32b0:	34c62583          	lw	a1,844(a2)
    32b4:	35062603          	lw	a2,848(a2)
    32b8:	0cf12a23          	sw	a5,212(sp)
    32bc:	02412783          	lw	a5,36(sp)
    32c0:	0ce12623          	sw	a4,204(sp)
    32c4:	0cd12823          	sw	a3,208(sp)
    32c8:	24478313          	addi	t1,a5,580
    32cc:	000107b7          	lui	a5,0x10
    32d0:	0ca12023          	sw	a0,192(sp)
    32d4:	0cb12223          	sw	a1,196(sp)
    32d8:	0cc12423          	sw	a2,200(sp)
    32dc:	0c010693          	addi	a3,sp,192
    32e0:	01a00713          	li	a4,26
    32e4:	3e800093          	li	ra,1000
    32e8:	0ff00293          	li	t0,255
    32ec:	fe000fb7          	lui	t6,0xfe000
    32f0:	00a00f13          	li	t5,10
    32f4:	00900393          	li	t2,9
    32f8:	fff78b13          	addi	s6,a5,-1 # ffff <game_runtime.c.2c9547a9+0x7b3d>
    32fc:	02000c13          	li	s8,32
    3300:	00032603          	lw	a2,0(t1)
    3304:	00449593          	slli	a1,s1,0x4
    3308:	0006a503          	lw	a0,0(a3)
    330c:	00b907b3          	add	a5,s2,a1
    3310:	01f48833          	add	a6,s1,t6
    3314:	0097a423          	sw	s1,8(a5)
    3318:	00179023          	sh	ra,0(a5)
    331c:	00c79123          	sh	a2,2(a5)
    3320:	00e79223          	sh	a4,4(a5)
    3324:	00579323          	sh	t0,6(a5)
    3328:	0107a623          	sw	a6,12(a5)
    332c:	00148493          	addi	s1,s1,1
    3330:	0b410793          	addi	a5,sp,180
    3334:	00000893          	li	a7,0
    3338:	03e57e33          	remu	t3,a0,t5
    333c:	00050813          	mv	a6,a0
    3340:	00178793          	addi	a5,a5,1
    3344:	00188893          	addi	a7,a7,1
    3348:	ffc78fa3          	sb	t3,-1(a5)
    334c:	03e55533          	divu	a0,a0,t5
    3350:	ff03e4e3          	bltu	t2,a6,3338 <main+0x22d4>
    3354:	01058793          	addi	a5,a1,16
    3358:	01660613          	addi	a2,a2,22
    335c:	012787b3          	add	a5,a5,s2
    3360:	00088813          	mv	a6,a7
    3364:	00048513          	mv	a0,s1
    3368:	3e800593          	li	a1,1000
    336c:	01061613          	slli	a2,a2,0x10
    3370:	fff80813          	addi	a6,a6,-1
    3374:	0b410e13          	addi	t3,sp,180
    3378:	010e0e33          	add	t3,t3,a6
    337c:	000e4e03          	lbu	t3,0(t3)
    3380:	0165feb3          	and	t4,a1,s6
    3384:	01f50a33          	add	s4,a0,t6
    3388:	009e0e13          	addi	t3,t3,9
    338c:	00ceeeb3          	or	t4,t4,a2
    3390:	01058593          	addi	a1,a1,16
    3394:	00a7a423          	sw	a0,8(a5)
    3398:	01d7a023          	sw	t4,0(a5)
    339c:	01c79223          	sh	t3,4(a5)
    33a0:	00579323          	sh	t0,6(a5)
    33a4:	0147a623          	sw	s4,12(a5)
    33a8:	01059593          	slli	a1,a1,0x10
    33ac:	00150513          	addi	a0,a0,1
    33b0:	0105d593          	srli	a1,a1,0x10
    33b4:	01078793          	addi	a5,a5,16
    33b8:	fa081ce3          	bnez	a6,3370 <main+0x230c>
    33bc:	00170713          	addi	a4,a4,1
    33c0:	01071713          	slli	a4,a4,0x10
    33c4:	01075713          	srli	a4,a4,0x10
    33c8:	011484b3          	add	s1,s1,a7
    33cc:	00430313          	addi	t1,t1,4
    33d0:	00468693          	addi	a3,a3,4
    33d4:	f38716e3          	bne	a4,s8,3300 <main+0x229c>
    33d8:	1004c263          	bltz	s1,34dc <main+0x2478>
    33dc:	03000793          	li	a5,48
    33e0:	02f987b3          	mul	a5,s3,a5
    33e4:	f8b0c637          	lui	a2,0xf8b0c
    33e8:	ff862703          	lw	a4,-8(a2) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3478>
    33ec:	04812503          	lw	a0,72(sp)
    33f0:	04012583          	lw	a1,64(sp)
    33f4:	017506b3          	add	a3,a0,s7
    33f8:	40b705b3          	sub	a1,a4,a1
    33fc:	18b6a823          	sw	a1,400(a3)
    3400:	0a06a423          	sw	zero,168(a3)
    3404:	00f507b3          	add	a5,a0,a5
    3408:	3897aa23          	sw	s1,916(a5)
    340c:	ff862603          	lw	a2,-8(a2)
    3410:	38c7a583          	lw	a1,908(a5)
    3414:	3a07a023          	sw	zero,928(a5)
    3418:	40e60733          	sub	a4,a2,a4
    341c:	04c12c23          	sw	a2,88(sp)
    3420:	06b12023          	sw	a1,96(sp)
    3424:	18e6aa23          	sw	a4,404(a3)
    3428:	3987ac83          	lw	s9,920(a5)
    342c:	39c7ac03          	lw	s8,924(a5)
    3430:	12048463          	beqz	s1,3558 <main+0x24f4>
    3434:	120c8663          	beqz	s9,3560 <main+0x24fc>
    3438:	120c0463          	beqz	s8,3560 <main+0x24fc>
    343c:	000017b7          	lui	a5,0x1
    3440:	87278793          	addi	a5,a5,-1934 # 872 <CUSTOM2+0x817>
    3444:	1097ee63          	bltu	a5,s1,3560 <main+0x24fc>
    3448:	00000a13          	li	s4,0
    344c:	f81086b7          	lui	a3,0xf8108
    3450:	01f00713          	li	a4,31
    3454:	0f000b13          	li	s6,240
    3458:	002a1793          	slli	a5,s4,0x2
    345c:	00f687b3          	add	a5,a3,a5
    3460:	0007a023          	sw	zero,0(a5)
    3464:	01fa7793          	andi	a5,s4,31
    3468:	00e79a63          	bne	a5,a4,347c <main+0x2418>
    346c:	0d810513          	addi	a0,sp,216
    3470:	359000ef          	jal	ra,3fc8 <service_frame>
    3474:	01f00713          	li	a4,31
    3478:	f81086b7          	lui	a3,0xf8108
    347c:	001a0a13          	addi	s4,s4,1
    3480:	fd6a1ce3          	bne	s4,s6,3458 <main+0x23f4>
    3484:	f8108337          	lui	t1,0xf8108
    3488:	000e1a37          	lui	s4,0xe1
    348c:	00000e13          	li	t3,0
    3490:	3c030313          	addi	t1,t1,960 # f81083c0 <__freertos_irq_stack_top+0xf80ef840>
    3494:	00000e93          	li	t4,0
    3498:	00000613          	li	a2,0
    349c:	000a8413          	mv	s0,s5
    34a0:	03312823          	sw	s3,48(sp)
    34a4:	07812223          	sw	s8,100(sp)
    34a8:	000a0a93          	mv	s5,s4
    34ac:	03712e23          	sw	s7,60(sp)
    34b0:	00000b13          	li	s6,0
    34b4:	00100f13          	li	t5,1
    34b8:	00030993          	mv	s3,t1
    34bc:	000e0a13          	mv	s4,t3
    34c0:	00060c13          	mv	s8,a2
    34c4:	000e8b93          	mv	s7,t4
    34c8:	fe0ff06f          	j	2ca8 <main+0x1c44>
    34cc:	fff74713          	not	a4,a4
    34d0:	00875713          	srli	a4,a4,0x8
    34d4:	fff74713          	not	a4,a4
    34d8:	b55ff06f          	j	302c <main+0x1fc8>
    34dc:	00d00513          	li	a0,13
    34e0:	2c5000ef          	jal	ra,3fa4 <stop>
    34e4:	940f0463          	beqz	t5,262c <main+0x15c8>
    34e8:	02812783          	lw	a5,40(sp)
    34ec:	03479c23          	sh	s4,56(a5)
    34f0:	93cff06f          	j	262c <main+0x15c8>
    34f4:	fe0b08e3          	beqz	s6,34e4 <main+0x2480>
    34f8:	02812783          	lw	a5,40(sp)
    34fc:	aa9ff06f          	j	2fa4 <main+0x1f40>
    3500:	03c12a03          	lw	s4,60(sp)
    3504:	000c8a93          	mv	s5,s9
    3508:	03812623          	sw	s8,44(sp)
    350c:	00012c23          	sw	zero,24(sp)
    3510:	99cff06f          	j	26ac <main+0x1648>
    3514:	01400693          	li	a3,20
    3518:	00ff0637          	lui	a2,0xff0
    351c:	12070713          	addi	a4,a4,288
    3520:	00e90733          	add	a4,s2,a4
    3524:	00c6e6b3          	or	a3,a3,a2
    3528:	00d72223          	sw	a3,4(a4)
    352c:	00280637          	lui	a2,0x280
    3530:	ff0006b7          	lui	a3,0xff000
    3534:	44c60613          	addi	a2,a2,1100 # 28044c <__freertos_irq_stack_top+0x2678cc>
    3538:	06068693          	addi	a3,a3,96 # ff000060 <__freertos_irq_stack_top+0xfefe74e0>
    353c:	00972423          	sw	s1,8(a4)
    3540:	00c72023          	sw	a2,0(a4)
    3544:	00d72623          	sw	a3,12(a4)
    3548:	01378493          	addi	s1,a5,19
    354c:	ce5ff06f          	j	3230 <main+0x21cc>
    3550:	01300693          	li	a3,19
    3554:	fc5ff06f          	j	3518 <main+0x24b4>
    3558:	000c8463          	beqz	s9,3560 <main+0x24fc>
    355c:	ee0c16e3          	bnez	s8,3448 <main+0x23e4>
    3560:	00e00513          	li	a0,14
    3564:	241000ef          	jal	ra,3fa4 <stop>
    3568:	03012983          	lw	s3,48(sp)
    356c:	06412c03          	lw	s8,100(sp)
    3570:	03c12b83          	lw	s7,60(sp)
    3574:	000a8a13          	mv	s4,s5
    3578:	00000d93          	li	s11,0
    357c:	00040a93          	mv	s5,s0
    3580:	00000913          	li	s2,0
    3584:	f81088b7          	lui	a7,0xf8108
    3588:	01f00813          	li	a6,31
    358c:	0f000593          	li	a1,240
    3590:	00391713          	slli	a4,s2,0x3
    3594:	01970733          	add	a4,a4,s9
    3598:	00291793          	slli	a5,s2,0x2
    359c:	01b72023          	sw	s11,0(a4)
    35a0:	011787b3          	add	a5,a5,a7
    35a4:	0007a603          	lw	a2,0(a5)
    35a8:	01f97693          	andi	a3,s2,31
    35ac:	00c72223          	sw	a2,4(a4)
    35b0:	01b7a023          	sw	s11,0(a5)
    35b4:	00cd8db3          	add	s11,s11,a2
    35b8:	01069c63          	bne	a3,a6,35d0 <main+0x256c>
    35bc:	0d810513          	addi	a0,sp,216
    35c0:	209000ef          	jal	ra,3fc8 <service_frame>
    35c4:	0f000593          	li	a1,240
    35c8:	01f00813          	li	a6,31
    35cc:	f81088b7          	lui	a7,0xf8108
    35d0:	00190913          	addi	s2,s2,1
    35d4:	fab91ee3          	bne	s2,a1,3590 <main+0x252c>
    35d8:	f8108937          	lui	s2,0xf8108
    35dc:	00010637          	lui	a2,0x10
    35e0:	00000c93          	li	s9,0
    35e4:	3c490913          	addi	s2,s2,964 # f81083c4 <__freertos_irq_stack_top+0xf80ef844>
    35e8:	fff00313          	li	t1,-1
    35ec:	fff60613          	addi	a2,a2,-1 # ffff <game_runtime.c.2c9547a9+0x7b3d>
    35f0:	05000f13          	li	t5,80
    35f4:	f8108fb7          	lui	t6,0xf8108
    35f8:	0e9c8863          	beq	s9,s1,36e8 <main+0x2684>
    35fc:	ffc92783          	lw	a5,-4(s2)
    3600:	01fcf513          	andi	a0,s9,31
    3604:	0a678a63          	beq	a5,t1,36b8 <main+0x2654>
    3608:	00092683          	lw	a3,0(s2)
    360c:	00c7f8b3          	and	a7,a5,a2
    3610:	0107d813          	srli	a6,a5,0x10
    3614:	00c6f5b3          	and	a1,a3,a2
    3618:	0106d693          	srli	a3,a3,0x10
    361c:	08b6ee63          	bltu	a3,a1,36b8 <main+0x2654>
    3620:	03e58733          	mul	a4,a1,t5
    3624:	00088e13          	mv	t3,a7
    3628:	01f70733          	add	a4,a4,t6
    362c:	0fc86c63          	bltu	a6,t3,3724 <main+0x26c0>
    3630:	002e1e93          	slli	t4,t3,0x2
    3634:	01d70eb3          	add	t4,a4,t4
    3638:	000ea783          	lw	a5,0(t4)
    363c:	001e0e13          	addi	t3,t3,1
    3640:	00178293          	addi	t0,a5,1
    3644:	00279793          	slli	a5,a5,0x2
    3648:	005ea023          	sw	t0,0(t4)
    364c:	00fc07b3          	add	a5,s8,a5
    3650:	0197a023          	sw	s9,0(a5)
    3654:	fd9ff06f          	j	362c <main+0x25c8>
    3658:	00180813          	addi	a6,a6,1
    365c:	0306ec63          	bltu	a3,a6,3694 <main+0x2630>
    3660:	05000713          	li	a4,80
    3664:	02e80733          	mul	a4,a6,a4
    3668:	f81085b7          	lui	a1,0xf8108
    366c:	00088613          	mv	a2,a7
    3670:	00b70733          	add	a4,a4,a1
    3674:	fec7e2e3          	bltu	a5,a2,3658 <main+0x25f4>
    3678:	00261593          	slli	a1,a2,0x2
    367c:	00e585b3          	add	a1,a1,a4
    3680:	0005a503          	lw	a0,0(a1) # f8108000 <__freertos_irq_stack_top+0xf80ef480>
    3684:	00160613          	addi	a2,a2,1
    3688:	00150513          	addi	a0,a0,1
    368c:	00a5a023          	sw	a0,0(a1)
    3690:	fe5ff06f          	j	3674 <main+0x2610>
    3694:	01fa7793          	andi	a5,s4,31
    3698:	01f00713          	li	a4,31
    369c:	e0e79063          	bne	a5,a4,2c9c <main+0x1c38>
    36a0:	0d810513          	addi	a0,sp,216
    36a4:	125000ef          	jal	ra,3fc8 <service_frame>
    36a8:	00100f13          	li	t5,1
    36ac:	df0ff06f          	j	2c9c <main+0x1c38>
    36b0:	00f7c783          	lbu	a5,15(a5)
    36b4:	eecff06f          	j	2da0 <main+0x1d3c>
    36b8:	01f00793          	li	a5,31
    36bc:	02f51063          	bne	a0,a5,36dc <main+0x2678>
    36c0:	0d810513          	addi	a0,sp,216
    36c4:	105000ef          	jal	ra,3fc8 <service_frame>
    36c8:	000107b7          	lui	a5,0x10
    36cc:	fff00313          	li	t1,-1
    36d0:	fff78613          	addi	a2,a5,-1 # ffff <game_runtime.c.2c9547a9+0x7b3d>
    36d4:	05000f13          	li	t5,80
    36d8:	f8108fb7          	lui	t6,0xf8108
    36dc:	001c8c93          	addi	s9,s9,1
    36e0:	00890913          	addi	s2,s2,8
    36e4:	f15ff06f          	j	35f8 <main+0x2594>
    36e8:	03000713          	li	a4,48
    36ec:	02e98733          	mul	a4,s3,a4
    36f0:	04812683          	lw	a3,72(sp)
    36f4:	000a0793          	mv	a5,s4
    36f8:	00e68733          	add	a4,a3,a4
    36fc:	3bb72023          	sw	s11,928(a4)
    3700:	000b0463          	beqz	s6,3708 <main+0x26a4>
    3704:	fff00793          	li	a5,-1
    3708:	03000713          	li	a4,48
    370c:	02e98733          	mul	a4,s3,a4
    3710:	04812683          	lw	a3,72(sp)
    3714:	00e68733          	add	a4,a3,a4
    3718:	00100693          	li	a3,1
    371c:	3ad70323          	sb	a3,934(a4)
    3720:	f28ff06f          	j	2e48 <main+0x1de4>
    3724:	00158593          	addi	a1,a1,1
    3728:	ef5ff06f          	j	361c <main+0x25b8>

0000372c <now>:
    372c:	f8b0c7b7          	lui	a5,0xf8b0c
    3730:	ff87a503          	lw	a0,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3478>
    3734:	00008067          	ret

00003738 <engine_fill_submit>:
    3738:	00052303          	lw	t1,0(a0)
    373c:	324748b7          	lui	a7,0x32474
    3740:	34588893          	addi	a7,a7,837 # 32474345 <__freertos_irq_stack_top+0x3245b7c5>
    3744:	09131e63          	bne	t1,a7,37e0 <engine_fill_submit+0xa8>
    3748:	00452303          	lw	t1,4(a0)
    374c:	000508b7          	lui	a7,0x50
    3750:	09131863          	bne	t1,a7,37e0 <engine_fill_submit+0xa8>
    3754:	00852883          	lw	a7,8(a0)
    3758:	01100313          	li	t1,17
    375c:	0118f893          	andi	a7,a7,17
    3760:	08689063          	bne	a7,t1,37e0 <engine_fill_submit+0xa8>
    3764:	00c52883          	lw	a7,12(a0)
    3768:	0028f893          	andi	a7,a7,2
    376c:	06089e63          	bnez	a7,37e8 <engine_fill_submit+0xb0>
    3770:	00100893          	li	a7,1
    3774:	01152823          	sw	a7,16(a0)
    3778:	00052a23          	sw	zero,20(a0)
    377c:	02052223          	sw	zero,36(a0)
    3780:	04052c23          	sw	zero,88(a0)
    3784:	04052e23          	sw	zero,92(a0)
    3788:	06052423          	sw	zero,104(a0)
    378c:	06052623          	sw	zero,108(a0)
    3790:	00b52c23          	sw	a1,24(a0)
    3794:	02e52423          	sw	a4,40(a0)
    3798:	04c52823          	sw	a2,80(a0)
    379c:	04d52a23          	sw	a3,84(a0)
    37a0:	06052023          	sw	zero,96(a0)
    37a4:	06052223          	sw	zero,100(a0)
    37a8:	00c52e23          	sw	a2,28(a0)
    37ac:	02d52023          	sw	a3,32(a0)
    37b0:	02f52623          	sw	a5,44(a0)
    37b4:	06052823          	sw	zero,112(a0)
    37b8:	0ff00793          	li	a5,255
    37bc:	06f52a23          	sw	a5,116(a0)
    37c0:	06052c23          	sw	zero,120(a0)
    37c4:	0ff0000f          	fence
    37c8:	03152823          	sw	a7,48(a0)
    37cc:	0ff0000f          	fence
    37d0:	03452783          	lw	a5,52(a0)
    37d4:	00000513          	li	a0,0
    37d8:	00f82023          	sw	a5,0(a6)
    37dc:	00008067          	ret
    37e0:	ffd00513          	li	a0,-3
    37e4:	00008067          	ret
    37e8:	fff00513          	li	a0,-1
    37ec:	00008067          	ret

000037f0 <validate>:
    37f0:	02e5c783          	lbu	a5,46(a1)
    37f4:	00100713          	li	a4,1
    37f8:	0cf76063          	bltu	a4,a5,38b8 <validate+0xc8>
    37fc:	02f5c683          	lbu	a3,47(a1)
    3800:	0ad76c63          	bltu	a4,a3,38b8 <validate+0xc8>
    3804:	0a078863          	beqz	a5,38b4 <validate+0xc4>
    3808:	0045a683          	lw	a3,4(a1)
    380c:	0a068663          	beqz	a3,38b8 <validate+0xc8>
    3810:	0085a703          	lw	a4,8(a1)
    3814:	00010837          	lui	a6,0x10
    3818:	ffe80893          	addi	a7,a6,-2 # fffe <game_runtime.c.2c9547a9+0x7b3c>
    381c:	fff70713          	addi	a4,a4,-1
    3820:	08e8ec63          	bltu	a7,a4,38b8 <validate+0xc8>
    3824:	0906fa63          	bgeu	a3,a6,38b8 <validate+0xc8>
    3828:	00c5a883          	lw	a7,12(a1)
    382c:	0005a703          	lw	a4,0(a1)
    3830:	0105ae03          	lw	t3,16(a1)
    3834:	0185a303          	lw	t1,24(a1)
    3838:	00e8e733          	or	a4,a7,a4
    383c:	01c76733          	or	a4,a4,t3
    3840:	00676733          	or	a4,a4,t1
    3844:	00f77713          	andi	a4,a4,15
    3848:	06071863          	bnez	a4,38b8 <validate+0xc8>
    384c:	00169693          	slli	a3,a3,0x1
    3850:	06d8e463          	bltu	a7,a3,38b8 <validate+0xc8>
    3854:	0145a703          	lw	a4,20(a1)
    3858:	06e86063          	bltu	a6,a4,38b8 <validate+0xc8>
    385c:	06079263          	bnez	a5,38c0 <validate+0xd0>
    3860:	0dc52683          	lw	a3,220(a0)
    3864:	04000713          	li	a4,64
    3868:	06e69863          	bne	a3,a4,38d8 <validate+0xe8>
    386c:	00462703          	lw	a4,4(a2)
    3870:	06071863          	bnez	a4,38e0 <validate+0xf0>
    3874:	00052683          	lw	a3,0(a0)
    3878:	32474737          	lui	a4,0x32474
    387c:	34570713          	addi	a4,a4,837 # 32474345 <__freertos_irq_stack_top+0x3245b7c5>
    3880:	04e69c63          	bne	a3,a4,38d8 <validate+0xe8>
    3884:	00452683          	lw	a3,4(a0)
    3888:	00050737          	lui	a4,0x50
    388c:	04e69663          	bne	a3,a4,38d8 <validate+0xe8>
    3890:	0017b793          	seqz	a5,a5
    3894:	00852703          	lw	a4,8(a0)
    3898:	40f007b3          	neg	a5,a5
    389c:	f807f793          	andi	a5,a5,-128
    38a0:	0e078793          	addi	a5,a5,224
    38a4:	00e7f733          	and	a4,a5,a4
    38a8:	00000513          	li	a0,0
    38ac:	02f71663          	bne	a4,a5,38d8 <validate+0xe8>
    38b0:	00008067          	ret
    38b4:	f4068ae3          	beqz	a3,3808 <validate+0x18>
    38b8:	ffe00513          	li	a0,-2
    38bc:	00008067          	ret
    38c0:	0205a703          	lw	a4,32(a1)
    38c4:	0245a683          	lw	a3,36(a1)
    38c8:	00d76733          	or	a4,a4,a3
    38cc:	00f77713          	andi	a4,a4,15
    38d0:	f80708e3          	beqz	a4,3860 <validate+0x70>
    38d4:	fe5ff06f          	j	38b8 <validate+0xc8>
    38d8:	ffd00513          	li	a0,-3
    38dc:	00008067          	ret
    38e0:	fff00513          	li	a0,-1
    38e4:	00008067          	ret

000038e8 <platform_snapshot>:
    38e8:	00100793          	li	a5,1
    38ec:	02f52823          	sw	a5,48(a0)
    38f0:	0ff0000f          	fence
    38f4:	03852703          	lw	a4,56(a0)
    38f8:	0f050693          	addi	a3,a0,240
    38fc:	01058793          	addi	a5,a1,16
    3900:	00e5a423          	sw	a4,8(a1)
    3904:	03c52803          	lw	a6,60(a0)
    3908:	04052603          	lw	a2,64(a0)
    390c:	04452703          	lw	a4,68(a0)
    3910:	40b686b3          	sub	a3,a3,a1
    3914:	00c5a223          	sw	a2,4(a1)
    3918:	0105a023          	sw	a6,0(a1)
    391c:	00e5a623          	sw	a4,12(a1)
    3920:	09058613          	addi	a2,a1,144
    3924:	00f68733          	add	a4,a3,a5
    3928:	00072703          	lw	a4,0(a4) # 50000 <__freertos_irq_stack_top+0x37480>
    392c:	00478793          	addi	a5,a5,4
    3930:	fee7ae23          	sw	a4,-4(a5)
    3934:	fec798e3          	bne	a5,a2,3924 <platform_snapshot+0x3c>
    3938:	00008067          	ret

0000393c <game_sweep>:
    393c:	00050813          	mv	a6,a0
    3940:	08a7de63          	bge	a5,a0,39dc <game_sweep+0xa0>
    3944:	00000513          	li	a0,0
    3948:	40f008b3          	neg	a7,a5
    394c:	08c7c663          	blt	a5,a2,39d8 <game_sweep+0x9c>
    3950:	0ab7d063          	bge	a5,a1,39f0 <game_sweep+0xb4>
    3954:	00000513          	li	a0,0
    3958:	0ed7c663          	blt	a5,a3,3a44 <game_sweep+0x108>
    395c:	41060333          	sub	t1,a2,a6
    3960:	40b68e33          	sub	t3,a3,a1
    3964:	026308b3          	mul	a7,t1,t1
    3968:	03ce0533          	mul	a0,t3,t3
    396c:	00a888b3          	add	a7,a7,a0
    3970:	02e70733          	mul	a4,a4,a4
    3974:	02f787b3          	mul	a5,a5,a5
    3978:	0a088263          	beqz	a7,3a1c <game_sweep+0xe0>
    397c:	02680533          	mul	a0,a6,t1
    3980:	03c58eb3          	mul	t4,a1,t3
    3984:	01d50533          	add	a0,a0,t4
    3988:	08055a63          	bgez	a0,3a1c <game_sweep+0xe0>
    398c:	40a00533          	neg	a0,a0
    3990:	0d155a63          	bge	a0,a7,3a64 <game_sweep+0x128>
    3994:	03c80833          	mul	a6,a6,t3
    3998:	00100513          	li	a0,1
    399c:	026585b3          	mul	a1,a1,t1
    39a0:	40b80833          	sub	a6,a6,a1
    39a4:	030816b3          	mulh	a3,a6,a6
    39a8:	02f8a633          	mulhsu	a2,a7,a5
    39ac:	03080833          	mul	a6,a6,a6
    39b0:	031787b3          	mul	a5,a5,a7
    39b4:	0ad66463          	bltu	a2,a3,3a5c <game_sweep+0x120>
    39b8:	0ac68063          	beq	a3,a2,3a58 <game_sweep+0x11c>
    39bc:	00151513          	slli	a0,a0,0x1
    39c0:	00100793          	li	a5,1
    39c4:	02e8a633          	mulhsu	a2,a7,a4
    39c8:	03170733          	mul	a4,a4,a7
    39cc:	08d66063          	bltu	a2,a3,3a4c <game_sweep+0x110>
    39d0:	06c68c63          	beq	a3,a2,3a48 <game_sweep+0x10c>
    39d4:	00f56533          	or	a0,a0,a5
    39d8:	00008067          	ret
    39dc:	40f008b3          	neg	a7,a5
    39e0:	f71558e3          	bge	a0,a7,3950 <game_sweep+0x14>
    39e4:	00000513          	li	a0,0
    39e8:	ff1648e3          	blt	a2,a7,39d8 <game_sweep+0x9c>
    39ec:	f6b7c4e3          	blt	a5,a1,3954 <game_sweep+0x18>
    39f0:	f715d6e3          	bge	a1,a7,395c <game_sweep+0x20>
    39f4:	00000513          	li	a0,0
    39f8:	ff16c0e3          	blt	a3,a7,39d8 <game_sweep+0x9c>
    39fc:	41060333          	sub	t1,a2,a6
    3a00:	40b68e33          	sub	t3,a3,a1
    3a04:	026308b3          	mul	a7,t1,t1
    3a08:	03ce0533          	mul	a0,t3,t3
    3a0c:	00a888b3          	add	a7,a7,a0
    3a10:	02e70733          	mul	a4,a4,a4
    3a14:	02f787b3          	mul	a5,a5,a5
    3a18:	f60892e3          	bnez	a7,397c <game_sweep+0x40>
    3a1c:	02b585b3          	mul	a1,a1,a1
    3a20:	03080833          	mul	a6,a6,a6
    3a24:	00b80833          	add	a6,a6,a1
    3a28:	0107b7b3          	sltu	a5,a5,a6
    3a2c:	0017c793          	xori	a5,a5,1
    3a30:	01073833          	sltu	a6,a4,a6
    3a34:	00179793          	slli	a5,a5,0x1
    3a38:	00184813          	xori	a6,a6,1
    3a3c:	0107e533          	or	a0,a5,a6
    3a40:	00008067          	ret
    3a44:	00008067          	ret
    3a48:	f90776e3          	bgeu	a4,a6,39d4 <game_sweep+0x98>
    3a4c:	00000793          	li	a5,0
    3a50:	00f56533          	or	a0,a0,a5
    3a54:	f85ff06f          	j	39d8 <game_sweep+0x9c>
    3a58:	f707f2e3          	bgeu	a5,a6,39bc <game_sweep+0x80>
    3a5c:	00000513          	li	a0,0
    3a60:	f5dff06f          	j	39bc <game_sweep+0x80>
    3a64:	02d686b3          	mul	a3,a3,a3
    3a68:	02c60633          	mul	a2,a2,a2
    3a6c:	00d60633          	add	a2,a2,a3
    3a70:	00c7b7b3          	sltu	a5,a5,a2
    3a74:	0017c793          	xori	a5,a5,1
    3a78:	00c73633          	sltu	a2,a4,a2
    3a7c:	00179793          	slli	a5,a5,0x1
    3a80:	00164613          	xori	a2,a2,1
    3a84:	00c7e533          	or	a0,a5,a2
    3a88:	00008067          	ret

00003a8c <_putchar_s>:
    3a8c:	00054683          	lbu	a3,0(a0)
    3a90:	02068463          	beqz	a3,3ab8 <_putchar_s+0x2c>
    3a94:	f8010737          	lui	a4,0xf8010
    3a98:	00150513          	addi	a0,a0,1
    3a9c:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff7484>
    3aa0:	0107d793          	srli	a5,a5,0x10
    3aa4:	0ff7f793          	zext.b	a5,a5
    3aa8:	fe078ae3          	beqz	a5,3a9c <_putchar_s+0x10>
    3aac:	00d72023          	sw	a3,0(a4)
    3ab0:	00054683          	lbu	a3,0(a0)
    3ab4:	fe0692e3          	bnez	a3,3a98 <_putchar_s+0xc>
    3ab8:	00008067          	ret

00003abc <work_size>:
    3abc:	0a060663          	beqz	a2,3b68 <work_size+0xac>
    3ac0:	00461613          	slli	a2,a2,0x4
    3ac4:	00c58833          	add	a6,a1,a2
    3ac8:	000e18b7          	lui	a7,0xe1
    3acc:	00000e13          	li	t3,0
    3ad0:	50000313          	li	t1,1280
    3ad4:	2d000e93          	li	t4,720
    3ad8:	0045d703          	lhu	a4,4(a1)
    3adc:	00059603          	lh	a2,0(a1)
    3ae0:	00571713          	slli	a4,a4,0x5
    3ae4:	00e50733          	add	a4,a0,a4
    3ae8:	00875783          	lhu	a5,8(a4)
    3aec:	fff64693          	not	a3,a2
    3af0:	41f6d693          	srai	a3,a3,0x1f
    3af4:	00c787b3          	add	a5,a5,a2
    3af8:	00c6f6b3          	and	a3,a3,a2
    3afc:	00f35463          	bge	t1,a5,3b04 <work_size+0x48>
    3b00:	50000793          	li	a5,1280
    3b04:	04f6d663          	bge	a3,a5,3b50 <work_size+0x94>
    3b08:	00259603          	lh	a2,2(a1)
    3b0c:	40d787b3          	sub	a5,a5,a3
    3b10:	00a75683          	lhu	a3,10(a4)
    3b14:	fff64713          	not	a4,a2
    3b18:	41f75713          	srai	a4,a4,0x1f
    3b1c:	00c686b3          	add	a3,a3,a2
    3b20:	00c77733          	and	a4,a4,a2
    3b24:	00ded463          	bge	t4,a3,3b2c <work_size+0x70>
    3b28:	2d000693          	li	a3,720
    3b2c:	40e68633          	sub	a2,a3,a4
    3b30:	02d75063          	bge	a4,a3,3b50 <work_size+0x94>
    3b34:	02f60733          	mul	a4,a2,a5
    3b38:	02f61633          	mulh	a2,a2,a5
    3b3c:	00e887b3          	add	a5,a7,a4
    3b40:	0117b733          	sltu	a4,a5,a7
    3b44:	00078893          	mv	a7,a5
    3b48:	00ce0633          	add	a2,t3,a2
    3b4c:	00c70e33          	add	t3,a4,a2
    3b50:	01058593          	addi	a1,a1,16
    3b54:	f8b812e3          	bne	a6,a1,3ad8 <work_size+0x1c>
    3b58:	000e0463          	beqz	t3,3b60 <work_size+0xa4>
    3b5c:	fff00893          	li	a7,-1
    3b60:	00088513          	mv	a0,a7
    3b64:	00008067          	ret
    3b68:	000e1537          	lui	a0,0xe1
    3b6c:	00008067          	ret

00003b70 <game_spawn.constprop.0.isra.0>:
    3b70:	00300893          	li	a7,3
    3b74:	1308e263          	bltu	a7,a6,3c98 <game_spawn.constprop.0.isra.0+0x128>
    3b78:	000108b7          	lui	a7,0x10
    3b7c:	01150e33          	add	t3,a0,a7
    3b80:	0005c337          	lui	t1,0x5c
    3b84:	11c36a63          	bltu	t1,t3,3c98 <game_spawn.constprop.0.isra.0+0x128>
    3b88:	011588b3          	add	a7,a1,a7
    3b8c:	0004d337          	lui	t1,0x4d
    3b90:	11136463          	bltu	t1,a7,3c98 <game_spawn.constprop.0.isra.0+0x128>
    3b94:	00004337          	lui	t1,0x4
    3b98:	00660e33          	add	t3,a2,t1
    3b9c:	000088b7          	lui	a7,0x8
    3ba0:	0fc8ec63          	bltu	a7,t3,3c98 <game_spawn.constprop.0.isra.0+0x128>
    3ba4:	00668333          	add	t1,a3,t1
    3ba8:	0e68e863          	bltu	a7,t1,3c98 <game_spawn.constprop.0.isra.0+0x128>
    3bac:	00006eb7          	lui	t4,0x6
    3bb0:	b34e8e93          	addi	t4,t4,-1228 # 5b34 <game>
    3bb4:	00012e37          	lui	t3,0x12
    3bb8:	01ce8e33          	add	t3,t4,t3
    3bbc:	036e5303          	lhu	t1,54(t3) # 12036 <game_runtime.c.2c9547a9+0x9b74>
    3bc0:	0c030e63          	beqz	t1,3c9c <game_spawn.constprop.0.isra.0+0x12c>
    3bc4:	fff30313          	addi	t1,t1,-1 # 3fff <service_frame+0x37>
    3bc8:	01031f13          	slli	t5,t1,0x10
    3bcc:	00009337          	lui	t1,0x9
    3bd0:	010f5f13          	srli	t5,t5,0x10
    3bd4:	80030313          	addi	t1,t1,-2048 # 8800 <game_runtime.c.2c9547a9+0x33e>
    3bd8:	006f0333          	add	t1,t5,t1
    3bdc:	00131313          	slli	t1,t1,0x1
    3be0:	006e8333          	add	t1,t4,t1
    3be4:	00035383          	lhu	t2,0(t1)
    3be8:	ff010113          	addi	sp,sp,-16
    3bec:	00812623          	sw	s0,12(sp)
    3bf0:	00539f93          	slli	t6,t2,0x5
    3bf4:	01fe8333          	add	t1,t4,t6
    3bf8:	01032283          	lw	t0,16(t1)
    3bfc:	00200437          	lui	s0,0x200
    3c00:	fff40413          	addi	s0,s0,-1 # 1fffff <__freertos_irq_stack_top+0x1e747f>
    3c04:	00128293          	addi	t0,t0,1
    3c08:	0282f2b3          	remu	t0,t0,s0
    3c0c:	00e31a23          	sh	a4,20(t1)
    3c10:	00006737          	lui	a4,0x6
    3c14:	00d32623          	sw	a3,12(t1)
    3c18:	010f8f93          	addi	t6,t6,16 # f8108010 <__freertos_irq_stack_top+0xf80ef490>
    3c1c:	00881813          	slli	a6,a6,0x8
    3c20:	b3e70713          	addi	a4,a4,-1218 # 5b3e <game+0xa>
    3c24:	000066b7          	lui	a3,0x6
    3c28:	03ee1b23          	sh	t5,54(t3)
    3c2c:	00a32023          	sw	a0,0(t1)
    3c30:	00b32223          	sw	a1,4(t1)
    3c34:	00c32423          	sw	a2,8(t1)
    3c38:	00031b23          	sh	zero,22(t1)
    3c3c:	00ef8733          	add	a4,t6,a4
    3c40:	0107e7b3          	or	a5,a5,a6
    3c44:	b4068693          	addi	a3,a3,-1216 # 5b40 <game+0xc>
    3c48:	00df8fb3          	add	t6,t6,a3
    3c4c:	00c12403          	lw	s0,12(sp)
    3c50:	00100693          	li	a3,1
    3c54:	00532823          	sw	t0,16(t1)
    3c58:	00f71023          	sh	a5,0(a4)
    3c5c:	000f9023          	sh	zero,0(t6)
    3c60:	034e5703          	lhu	a4,52(t3)
    3c64:	01ce2783          	lw	a5,28(t3)
    3c68:	00d30f23          	sb	a3,30(t1)
    3c6c:	011708b3          	add	a7,a4,a7
    3c70:	00189893          	slli	a7,a7,0x1
    3c74:	00170693          	addi	a3,a4,1
    3c78:	011e8eb3          	add	t4,t4,a7
    3c7c:	00178793          	addi	a5,a5,1
    3c80:	00e31c23          	sh	a4,24(t1)
    3c84:	02de1a23          	sh	a3,52(t3)
    3c88:	007e9023          	sh	t2,0(t4)
    3c8c:	00fe2e23          	sw	a5,28(t3)
    3c90:	01010113          	addi	sp,sp,16
    3c94:	00008067          	ret
    3c98:	00008067          	ret
    3c9c:	020e2783          	lw	a5,32(t3)
    3ca0:	00178793          	addi	a5,a5,1
    3ca4:	02fe2023          	sw	a5,32(t3)
    3ca8:	00008067          	ret

00003cac <emit.constprop.0>:
    3cac:	04058e13          	addi	t3,a1,64
    3cb0:	00058793          	mv	a5,a1
    3cb4:	040e7893          	andi	a7,t3,64
    3cb8:	00050813          	mv	a6,a0
    3cbc:	00869593          	slli	a1,a3,0x8
    3cc0:	00861513          	slli	a0,a2,0x8
    3cc4:	03f7f313          	andi	t1,a5,63
    3cc8:	00088663          	beqz	a7,3cd4 <emit.constprop.0+0x28>
    3ccc:	04000693          	li	a3,64
    3cd0:	40668333          	sub	t1,a3,t1
    3cd4:	000058b7          	lui	a7,0x5
    3cd8:	3d888893          	addi	a7,a7,984 # 53d8 <sine>
    3cdc:	00131313          	slli	t1,t1,0x1
    3ce0:	00688333          	add	t1,a7,t1
    3ce4:	080e7e13          	andi	t3,t3,128
    3ce8:	00031603          	lh	a2,0(t1)
    3cec:	000e0463          	beqz	t3,3cf4 <emit.constprop.0+0x48>
    3cf0:	40c00633          	neg	a2,a2
    3cf4:	0407f693          	andi	a3,a5,64
    3cf8:	02e60633          	mul	a2,a2,a4
    3cfc:	03f7f313          	andi	t1,a5,63
    3d00:	00068663          	beqz	a3,3d0c <emit.constprop.0+0x60>
    3d04:	04000693          	li	a3,64
    3d08:	40668333          	sub	t1,a3,t1
    3d0c:	00131313          	slli	t1,t1,0x1
    3d10:	006888b3          	add	a7,a7,t1
    3d14:	0807f793          	andi	a5,a5,128
    3d18:	00089683          	lh	a3,0(a7)
    3d1c:	00078463          	beqz	a5,3d24 <emit.constprop.0+0x78>
    3d20:	40d006b3          	neg	a3,a3
    3d24:	02e686b3          	mul	a3,a3,a4
    3d28:	0ff87813          	zext.b	a6,a6
    3d2c:	00000793          	li	a5,0
    3d30:	1e000713          	li	a4,480
    3d34:	e3dff06f          	j	3b70 <game_spawn.constprop.0.isra.0>

00003d38 <bsp_printf>:
    3d38:	f9010113          	addi	sp,sp,-112
    3d3c:	05212023          	sw	s2,64(sp)
    3d40:	04112623          	sw	ra,76(sp)
    3d44:	04812423          	sw	s0,72(sp)
    3d48:	04912223          	sw	s1,68(sp)
    3d4c:	03312e23          	sw	s3,60(sp)
    3d50:	03412c23          	sw	s4,56(sp)
    3d54:	03512a23          	sw	s5,52(sp)
    3d58:	00050913          	mv	s2,a0
    3d5c:	00054503          	lbu	a0,0(a0) # e1000 <__freertos_irq_stack_top+0xc8480>
    3d60:	06f12223          	sw	a5,100(sp)
    3d64:	05410793          	addi	a5,sp,84
    3d68:	04b12a23          	sw	a1,84(sp)
    3d6c:	04c12c23          	sw	a2,88(sp)
    3d70:	04d12e23          	sw	a3,92(sp)
    3d74:	06e12023          	sw	a4,96(sp)
    3d78:	07012423          	sw	a6,104(sp)
    3d7c:	07112623          	sw	a7,108(sp)
    3d80:	00f12623          	sw	a5,12(sp)
    3d84:	04050263          	beqz	a0,3dc8 <bsp_printf+0x90>
    3d88:	00005a37          	lui	s4,0x5
    3d8c:	00000493          	li	s1,0
    3d90:	02500993          	li	s3,37
    3d94:	02000a93          	li	s5,32
    3d98:	300a0a13          	addi	s4,s4,768 # 5300 <_data+0x164>
    3d9c:	f8010437          	lui	s0,0xf8010
    3da0:	05350663          	beq	a0,s3,3dec <bsp_printf+0xb4>
    3da4:	00442783          	lw	a5,4(s0) # f8010004 <__freertos_irq_stack_top+0xf7ff7484>
    3da8:	0107d793          	srli	a5,a5,0x10
    3dac:	0ff7f793          	zext.b	a5,a5
    3db0:	fe078ae3          	beqz	a5,3da4 <bsp_printf+0x6c>
    3db4:	00a42023          	sw	a0,0(s0)
    3db8:	00148493          	addi	s1,s1,1
    3dbc:	009907b3          	add	a5,s2,s1
    3dc0:	0007c503          	lbu	a0,0(a5)
    3dc4:	fc051ee3          	bnez	a0,3da0 <bsp_printf+0x68>
    3dc8:	04c12083          	lw	ra,76(sp)
    3dcc:	04812403          	lw	s0,72(sp)
    3dd0:	04412483          	lw	s1,68(sp)
    3dd4:	04012903          	lw	s2,64(sp)
    3dd8:	03c12983          	lw	s3,60(sp)
    3ddc:	03812a03          	lw	s4,56(sp)
    3de0:	03412a83          	lw	s5,52(sp)
    3de4:	07010113          	addi	sp,sp,112
    3de8:	00008067          	ret
    3dec:	00148493          	addi	s1,s1,1
    3df0:	009907b3          	add	a5,s2,s1
    3df4:	0007c783          	lbu	a5,0(a5)
    3df8:	fc0780e3          	beqz	a5,3db8 <bsp_printf+0x80>
    3dfc:	fa878793          	addi	a5,a5,-88
    3e00:	0ff7f793          	zext.b	a5,a5
    3e04:	fefae4e3          	bltu	s5,a5,3dec <bsp_printf+0xb4>
    3e08:	00279793          	slli	a5,a5,0x2
    3e0c:	014787b3          	add	a5,a5,s4
    3e10:	0007a783          	lw	a5,0(a5)
    3e14:	00078067          	jr	a5
    3e18:	00c12783          	lw	a5,12(sp)
    3e1c:	000055b7          	lui	a1,0x5
    3e20:	01c00693          	li	a3,28
    3e24:	0007a803          	lw	a6,0(a5)
    3e28:	00478793          	addi	a5,a5,4
    3e2c:	00f12623          	sw	a5,12(sp)
    3e30:	1e858593          	addi	a1,a1,488 # 51e8 <_data+0x4c>
    3e34:	f8010737          	lui	a4,0xf8010
    3e38:	ffc00513          	li	a0,-4
    3e3c:	00d857b3          	srl	a5,a6,a3
    3e40:	00f7f793          	andi	a5,a5,15
    3e44:	00f587b3          	add	a5,a1,a5
    3e48:	0007c603          	lbu	a2,0(a5)
    3e4c:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff7484>
    3e50:	0107d793          	srli	a5,a5,0x10
    3e54:	0ff7f793          	zext.b	a5,a5
    3e58:	fe078ae3          	beqz	a5,3e4c <bsp_printf+0x114>
    3e5c:	00c72023          	sw	a2,0(a4)
    3e60:	ffc68693          	addi	a3,a3,-4
    3e64:	fca69ce3          	bne	a3,a0,3e3c <bsp_printf+0x104>
    3e68:	f51ff06f          	j	3db8 <bsp_printf+0x80>
    3e6c:	00c12783          	lw	a5,12(sp)
    3e70:	0007a503          	lw	a0,0(a5)
    3e74:	00478793          	addi	a5,a5,4
    3e78:	00f12623          	sw	a5,12(sp)
    3e7c:	c11ff0ef          	jal	ra,3a8c <_putchar_s>
    3e80:	f39ff06f          	j	3db8 <bsp_printf+0x80>
    3e84:	00005537          	lui	a0,0x5
    3e88:	19c50513          	addi	a0,a0,412 # 519c <_data>
    3e8c:	c01ff0ef          	jal	ra,3a8c <_putchar_s>
    3e90:	f29ff06f          	j	3db8 <bsp_printf+0x80>
    3e94:	00c12703          	lw	a4,12(sp)
    3e98:	00072783          	lw	a5,0(a4)
    3e9c:	00470713          	addi	a4,a4,4
    3ea0:	00e12623          	sw	a4,12(sp)
    3ea4:	0c07ce63          	bltz	a5,3f80 <bsp_printf+0x248>
    3ea8:	01010593          	addi	a1,sp,16
    3eac:	00058713          	mv	a4,a1
    3eb0:	00a00613          	li	a2,10
    3eb4:	00079463          	bnez	a5,3ebc <bsp_printf+0x184>
    3eb8:	0ab71063          	bne	a4,a1,3f58 <bsp_printf+0x220>
    3ebc:	02c7e6b3          	rem	a3,a5,a2
    3ec0:	00170713          	addi	a4,a4,1
    3ec4:	03068693          	addi	a3,a3,48
    3ec8:	02c7c7b3          	div	a5,a5,a2
    3ecc:	fed70fa3          	sb	a3,-1(a4)
    3ed0:	fe5ff06f          	j	3eb4 <bsp_printf+0x17c>
    3ed4:	00c12783          	lw	a5,12(sp)
    3ed8:	f8010737          	lui	a4,0xf8010
    3edc:	0007a683          	lw	a3,0(a5)
    3ee0:	00478793          	addi	a5,a5,4
    3ee4:	00f12623          	sw	a5,12(sp)
    3ee8:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff7484>
    3eec:	0107d793          	srli	a5,a5,0x10
    3ef0:	0ff7f793          	zext.b	a5,a5
    3ef4:	fe078ae3          	beqz	a5,3ee8 <bsp_printf+0x1b0>
    3ef8:	0ff6f793          	zext.b	a5,a3
    3efc:	00f72023          	sw	a5,0(a4)
    3f00:	eb9ff06f          	j	3db8 <bsp_printf+0x80>
    3f04:	00c12783          	lw	a5,12(sp)
    3f08:	000055b7          	lui	a1,0x5
    3f0c:	01c00693          	li	a3,28
    3f10:	0007a803          	lw	a6,0(a5)
    3f14:	00478793          	addi	a5,a5,4
    3f18:	00f12623          	sw	a5,12(sp)
    3f1c:	1fc58593          	addi	a1,a1,508 # 51fc <_data+0x60>
    3f20:	f8010737          	lui	a4,0xf8010
    3f24:	ffc00513          	li	a0,-4
    3f28:	00d857b3          	srl	a5,a6,a3
    3f2c:	00f7f793          	andi	a5,a5,15
    3f30:	00f587b3          	add	a5,a1,a5
    3f34:	0007c603          	lbu	a2,0(a5)
    3f38:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff7484>
    3f3c:	0107d793          	srli	a5,a5,0x10
    3f40:	0ff7f793          	zext.b	a5,a5
    3f44:	fe078ae3          	beqz	a5,3f38 <bsp_printf+0x200>
    3f48:	00c72023          	sw	a2,0(a4)
    3f4c:	ffc68693          	addi	a3,a3,-4
    3f50:	fca69ce3          	bne	a3,a0,3f28 <bsp_printf+0x1f0>
    3f54:	e65ff06f          	j	3db8 <bsp_printf+0x80>
    3f58:	f80106b7          	lui	a3,0xf8010
    3f5c:	fff74603          	lbu	a2,-1(a4)
    3f60:	fff70713          	addi	a4,a4,-1
    3f64:	0046a783          	lw	a5,4(a3) # f8010004 <__freertos_irq_stack_top+0xf7ff7484>
    3f68:	0107d793          	srli	a5,a5,0x10
    3f6c:	0ff7f793          	zext.b	a5,a5
    3f70:	fe078ae3          	beqz	a5,3f64 <bsp_printf+0x22c>
    3f74:	00c6a023          	sw	a2,0(a3)
    3f78:	feb712e3          	bne	a4,a1,3f5c <bsp_printf+0x224>
    3f7c:	e3dff06f          	j	3db8 <bsp_printf+0x80>
    3f80:	f80106b7          	lui	a3,0xf8010
    3f84:	0046a703          	lw	a4,4(a3) # f8010004 <__freertos_irq_stack_top+0xf7ff7484>
    3f88:	01075713          	srli	a4,a4,0x10
    3f8c:	0ff77713          	zext.b	a4,a4
    3f90:	fe070ae3          	beqz	a4,3f84 <bsp_printf+0x24c>
    3f94:	02d00713          	li	a4,45
    3f98:	00e6a023          	sw	a4,0(a3)
    3f9c:	40f007b3          	neg	a5,a5
    3fa0:	f09ff06f          	j	3ea8 <bsp_printf+0x170>

00003fa4 <stop>:
    3fa4:	00050593          	mv	a1,a0
    3fa8:	00005537          	lui	a0,0x5
    3fac:	ff010113          	addi	sp,sp,-16
    3fb0:	21050513          	addi	a0,a0,528 # 5210 <_data+0x74>
    3fb4:	00112623          	sw	ra,12(sp)
    3fb8:	d81ff0ef          	jal	ra,3d38 <bsp_printf>
    3fbc:	00000013          	nop
    3fc0:	00000013          	nop
    3fc4:	ff9ff06f          	j	3fbc <stop+0x18>

00003fc8 <service_frame>:
    3fc8:	01452783          	lw	a5,20(a0)
    3fcc:	fb010113          	addi	sp,sp,-80
    3fd0:	04812423          	sw	s0,72(sp)
    3fd4:	04112623          	sw	ra,76(sp)
    3fd8:	04912223          	sw	s1,68(sp)
    3fdc:	05212023          	sw	s2,64(sp)
    3fe0:	03312e23          	sw	s3,60(sp)
    3fe4:	03412c23          	sw	s4,56(sp)
    3fe8:	03512a23          	sw	s5,52(sp)
    3fec:	03612823          	sw	s6,48(sp)
    3ff0:	03712623          	sw	s7,44(sp)
    3ff4:	03812423          	sw	s8,40(sp)
    3ff8:	03912223          	sw	s9,36(sp)
    3ffc:	03a12023          	sw	s10,32(sp)
    4000:	01b12e23          	sw	s11,28(sp)
    4004:	00050413          	mv	s0,a0
    4008:	08078463          	beqz	a5,4090 <service_frame+0xc8>
    400c:	01052903          	lw	s2,16(a0)
    4010:	01852703          	lw	a4,24(a0)
    4014:	82818493          	addi	s1,gp,-2008 # 5750 <slots>
    4018:	00391793          	slli	a5,s2,0x3
    401c:	00f486b3          	add	a3,s1,a5
    4020:	0006a683          	lw	a3,0(a3)
    4024:	24071863          	bnez	a4,4274 <service_frame+0x2ac>
    4028:	02452603          	lw	a2,36(a0)
    402c:	00052703          	lw	a4,0(a0)
    4030:	00891993          	slli	s3,s2,0x8
    4034:	4c060663          	beqz	a2,4500 <service_frame+0x538>
    4038:	00c72683          	lw	a3,12(a4)
    403c:	013489b3          	add	s3,s1,s3
    4040:	00f487b3          	add	a5,s1,a5
    4044:	0016f693          	andi	a3,a3,1
    4048:	0007a783          	lw	a5,0(a5)
    404c:	0a89a603          	lw	a2,168(s3)
    4050:	0a09a583          	lw	a1,160(s3)
    4054:	00442503          	lw	a0,4(s0)
    4058:	0c069263          	bnez	a3,411c <service_frame+0x154>
    405c:	03872683          	lw	a3,56(a4)
    4060:	02d79463          	bne	a5,a3,4088 <service_frame+0xc0>
    4064:	03872683          	lw	a3,56(a4)
    4068:	40f686b3          	sub	a3,a3,a5
    406c:	0a06c863          	bltz	a3,411c <service_frame+0x154>
    4070:	0ff0000f          	fence
    4074:	08472683          	lw	a3,132(a4)
    4078:	08072703          	lw	a4,128(a4)
    407c:	04068c63          	beqz	a3,40d4 <service_frame+0x10c>
    4080:	40e78733          	sub	a4,a5,a4
    4084:	04074863          	bltz	a4,40d4 <service_frame+0x10c>
    4088:	00b00513          	li	a0,11
    408c:	f19ff0ef          	jal	ra,3fa4 <stop>
    4090:	03452783          	lw	a5,52(a0)
    4094:	08079c63          	bnez	a5,412c <service_frame+0x164>
    4098:	04c12083          	lw	ra,76(sp)
    409c:	04812403          	lw	s0,72(sp)
    40a0:	04412483          	lw	s1,68(sp)
    40a4:	04012903          	lw	s2,64(sp)
    40a8:	03c12983          	lw	s3,60(sp)
    40ac:	03812a03          	lw	s4,56(sp)
    40b0:	03412a83          	lw	s5,52(sp)
    40b4:	03012b03          	lw	s6,48(sp)
    40b8:	02c12b83          	lw	s7,44(sp)
    40bc:	02812c03          	lw	s8,40(sp)
    40c0:	02412c83          	lw	s9,36(sp)
    40c4:	02012d03          	lw	s10,32(sp)
    40c8:	01c12d83          	lw	s11,28(sp)
    40cc:	05010113          	addi	sp,sp,80
    40d0:	00008067          	ret
    40d4:	06452703          	lw	a4,100(a0)
    40d8:	fae788e3          	beq	a5,a4,4088 <service_frame+0xc0>
    40dc:	00852703          	lw	a4,8(a0)
    40e0:	00177693          	andi	a3,a4,1
    40e4:	fa0682e3          	beqz	a3,4088 <service_frame+0xc0>
    40e8:	00277713          	andi	a4,a4,2
    40ec:	02070863          	beqz	a4,411c <service_frame+0x154>
    40f0:	00259593          	slli	a1,a1,0x2
    40f4:	0025d593          	srli	a1,a1,0x2
    40f8:	01e61613          	slli	a2,a2,0x1e
    40fc:	02f52823          	sw	a5,48(a0)
    4100:	00b66633          	or	a2,a2,a1
    4104:	02c52a23          	sw	a2,52(a0)
    4108:	0ff0000f          	fence
    410c:	00100793          	li	a5,1
    4110:	02f52c23          	sw	a5,56(a0)
    4114:	0ff0000f          	fence
    4118:	00f42c23          	sw	a5,24(s0)
    411c:	03442783          	lw	a5,52(s0)
    4120:	f6078ce3          	beqz	a5,4098 <service_frame+0xd0>
    4124:	01442783          	lw	a5,20(s0)
    4128:	f60798e3          	bnez	a5,4098 <service_frame+0xd0>
    412c:	00442783          	lw	a5,4(s0)
    4130:	03042a03          	lw	s4,48(s0)
    4134:	00042603          	lw	a2,0(s0)
    4138:	0087a703          	lw	a4,8(a5)
    413c:	00177693          	andi	a3,a4,1
    4140:	70068663          	beqz	a3,484c <service_frame+0x884>
    4144:	00277713          	andi	a4,a4,2
    4148:	f40708e3          	beqz	a4,4098 <service_frame+0xd0>
    414c:	001a1993          	slli	s3,s4,0x1
    4150:	0287a683          	lw	a3,40(a5)
    4154:	01498733          	add	a4,s3,s4
    4158:	82818493          	addi	s1,gp,-2008 # 5750 <slots>
    415c:	00471713          	slli	a4,a4,0x4
    4160:	00e48933          	add	s2,s1,a4
    4164:	36d92c23          	sw	a3,888(s2)
    4168:	00c7a583          	lw	a1,12(a5)
    416c:	36b92e23          	sw	a1,892(s2)
    4170:	0107a583          	lw	a1,16(a5)
    4174:	38b92023          	sw	a1,896(s2)
    4178:	01c7a583          	lw	a1,28(a5)
    417c:	38b92223          	sw	a1,900(s2)
    4180:	02c7a783          	lw	a5,44(a5)
    4184:	6cf6f463          	bgeu	a3,a5,484c <service_frame+0x884>
    4188:	100005b7          	lui	a1,0x10000
    418c:	6cf5e063          	bltu	a1,a5,484c <service_frame+0x884>
    4190:	00c62583          	lw	a1,12(a2)
    4194:	0015f593          	andi	a1,a1,1
    4198:	f00590e3          	bnez	a1,4098 <service_frame+0xd0>
    419c:	04d62023          	sw	a3,64(a2)
    41a0:	04f62223          	sw	a5,68(a2)
    41a4:	0ff0000f          	fence
    41a8:	00c62783          	lw	a5,12(a2)
    41ac:	0017f793          	andi	a5,a5,1
    41b0:	ee0794e3          	bnez	a5,4098 <service_frame+0xd0>
    41b4:	37848c13          	addi	s8,s1,888
    41b8:	00100d13          	li	s10,1
    41bc:	00ec0c33          	add	s8,s8,a4
    41c0:	07a62e23          	sw	s10,124(a2)
    41c4:	0ff0000f          	fence
    41c8:	00842503          	lw	a0,8(s0)
    41cc:	2a048593          	addi	a1,s1,672
    41d0:	f8b0c7b7          	lui	a5,0xf8b0c
    41d4:	ff87ab83          	lw	s7,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3478>
    41d8:	f10ff0ef          	jal	ra,38e8 <platform_snapshot>
    41dc:	03042b03          	lw	s6,48(s0)
    41e0:	00042a83          	lw	s5,0(s0)
    41e4:	00810693          	addi	a3,sp,8
    41e8:	003b1b13          	slli	s6,s6,0x3
    41ec:	01648cb3          	add	s9,s1,s6
    41f0:	000c8613          	mv	a2,s9
    41f4:	000c0593          	mv	a1,s8
    41f8:	000a8513          	mv	a0,s5
    41fc:	df4ff0ef          	jal	ra,37f0 <validate>
    4200:	06051663          	bnez	a0,426c <service_frame+0x2a4>
    4204:	3a794783          	lbu	a5,935(s2)
    4208:	06079263          	bnez	a5,426c <service_frame+0x2a4>
    420c:	088aa683          	lw	a3,136(s5)
    4210:	3a694703          	lbu	a4,934(s2)
    4214:	00800793          	li	a5,8
    4218:	40d787b3          	sub	a5,a5,a3
    421c:	50071263          	bnez	a4,4720 <service_frame+0x758>
    4220:	04fd7663          	bgeu	s10,a5,426c <service_frame+0x2a4>
    4224:	014985b3          	add	a1,s3,s4
    4228:	00459593          	slli	a1,a1,0x4
    422c:	00b485b3          	add	a1,s1,a1
    4230:	3a45d783          	lhu	a5,932(a1) # 100003a4 <__freertos_irq_stack_top+0xffe7824>
    4234:	3845a703          	lw	a4,900(a1)
    4238:	3805a683          	lw	a3,896(a1)
    423c:	37c5a603          	lw	a2,892(a1)
    4240:	3785a583          	lw	a1,888(a1)
    4244:	00c10813          	addi	a6,sp,12
    4248:	000a8513          	mv	a0,s5
    424c:	cecff0ef          	jal	ra,3738 <engine_fill_submit>
    4250:	00051e63          	bnez	a0,426c <service_frame+0x2a4>
    4254:	00810693          	addi	a3,sp,8
    4258:	000c8613          	mv	a2,s9
    425c:	000c0593          	mv	a1,s8
    4260:	000a8513          	mv	a0,s5
    4264:	d8cff0ef          	jal	ra,37f0 <validate>
    4268:	4c050063          	beqz	a0,4728 <service_frame+0x760>
    426c:	01000513          	li	a0,16
    4270:	d35ff0ef          	jal	ra,3fa4 <stop>
    4274:	00452783          	lw	a5,4(a0)
    4278:	05c7a703          	lw	a4,92(a5)
    427c:	5c071c63          	bnez	a4,4854 <service_frame+0x88c>
    4280:	0607a703          	lw	a4,96(a5)
    4284:	5c071863          	bnez	a4,4854 <service_frame+0x88c>
    4288:	0087a703          	lw	a4,8(a5)
    428c:	02077713          	andi	a4,a4,32
    4290:	e80706e3          	beqz	a4,411c <service_frame+0x154>
    4294:	0447a703          	lw	a4,68(a5)
    4298:	e8d712e3          	bne	a4,a3,411c <service_frame+0x154>
    429c:	0ff0000f          	fence
    42a0:	0407a703          	lw	a4,64(a5)
    42a4:	01052a03          	lw	s4,16(a0)
    42a8:	0687ac03          	lw	s8,104(a5)
    42ac:	0487a603          	lw	a2,72(a5)
    42b0:	04c7a683          	lw	a3,76(a5)
    42b4:	0507ab03          	lw	s6,80(a5)
    42b8:	0547ab83          	lw	s7,84(a5)
    42bc:	f8b0c7b7          	lui	a5,0xf8b0c
    42c0:	02052583          	lw	a1,32(a0)
    42c4:	ff87aa83          	lw	s5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3478>
    42c8:	00452703          	lw	a4,4(a0)
    42cc:	008a1a13          	slli	s4,s4,0x8
    42d0:	014487b3          	add	a5,s1,s4
    42d4:	40ba8ab3          	sub	s5,s5,a1
    42d8:	16c7ac23          	sw	a2,376(a5)
    42dc:	0d57a823          	sw	s5,208(a5)
    42e0:	16d7ae23          	sw	a3,380(a5)
    42e4:	1967a023          	sw	s6,384(a5)
    42e8:	1977a223          	sw	s7,388(a5)
    42ec:	05872683          	lw	a3,88(a4)
    42f0:	00c52503          	lw	a0,12(a0)
    42f4:	0a07a903          	lw	s2,160(a5)
    42f8:	0ed7a623          	sw	a3,236(a5)
    42fc:	05c72683          	lw	a3,92(a4)
    4300:	3604a603          	lw	a2,864(s1)
    4304:	0a048593          	addi	a1,s1,160
    4308:	0ed7a823          	sw	a3,240(a5)
    430c:	06072703          	lw	a4,96(a4)
    4310:	3524a823          	sw	s2,848(s1)
    4314:	34d4ac23          	sw	a3,856(s1)
    4318:	0ee7aa23          	sw	a4,244(a5)
    431c:	34e4ae23          	sw	a4,860(s1)
    4320:	014589b3          	add	s3,a1,s4
    4324:	3a060e63          	beqz	a2,46e0 <service_frame+0x718>
    4328:	0fc7a783          	lw	a5,252(a5)
    432c:	3704a603          	lw	a2,880(s1)
    4330:	3744a683          	lw	a3,884(s1)
    4334:	3644a703          	lw	a4,868(s1)
    4338:	00c78633          	add	a2,a5,a2
    433c:	00f637b3          	sltu	a5,a2,a5
    4340:	00d786b3          	add	a3,a5,a3
    4344:	00170c93          	addi	s9,a4,1
    4348:	36c4a823          	sw	a2,880(s1)
    434c:	36d4aa23          	sw	a3,884(s1)
    4350:	3794a223          	sw	s9,868(s1)
    4354:	0a0c0863          	beqz	s8,4404 <service_frame+0x43c>
    4358:	3684ad03          	lw	s10,872(s1)
    435c:	36c4a783          	lw	a5,876(s1)
    4360:	41ab0d33          	sub	s10,s6,s10
    4364:	01ab3733          	sltu	a4,s6,s10
    4368:	40fb87b3          	sub	a5,s7,a5
    436c:	40e78db3          	sub	s11,a5,a4
    4370:	00e79463          	bne	a5,a4,4378 <service_frame+0x3b0>
    4374:	098d6863          	bltu	s10,s8,4404 <service_frame+0x43c>
    4378:	00d667b3          	or	a5,a2,a3
    437c:	08078463          	beqz	a5,4404 <service_frame+0x43c>
    4380:	01f69793          	slli	a5,a3,0x1f
    4384:	00165713          	srli	a4,a2,0x1
    4388:	02ac85b3          	mul	a1,s9,a0
    438c:	00e7e733          	or	a4,a5,a4
    4390:	0016d813          	srli	a6,a3,0x1
    4394:	02acb7b3          	mulhu	a5,s9,a0
    4398:	00e58533          	add	a0,a1,a4
    439c:	00b535b3          	sltu	a1,a0,a1
    43a0:	010787b3          	add	a5,a5,a6
    43a4:	00f585b3          	add	a1,a1,a5
    43a8:	4c4000ef          	jal	ra,486c <__udivdi3>
    43ac:	039c0733          	mul	a4,s8,s9
    43b0:	01fd9693          	slli	a3,s11,0x1f
    43b4:	001d5793          	srli	a5,s10,0x1
    43b8:	00f6e7b3          	or	a5,a3,a5
    43bc:	34a4a423          	sw	a0,840(s1)
    43c0:	001dd593          	srli	a1,s11,0x1
    43c4:	000d0613          	mv	a2,s10
    43c8:	000d8693          	mv	a3,s11
    43cc:	039c3c33          	mulhu	s8,s8,s9
    43d0:	00f70533          	add	a0,a4,a5
    43d4:	00e53733          	sltu	a4,a0,a4
    43d8:	00bc05b3          	add	a1,s8,a1
    43dc:	00b705b3          	add	a1,a4,a1
    43e0:	48c000ef          	jal	ra,486c <__udivdi3>
    43e4:	00000793          	li	a5,0
    43e8:	00000813          	li	a6,0
    43ec:	34a4a623          	sw	a0,844(s1)
    43f0:	3764a423          	sw	s6,872(s1)
    43f4:	3774a623          	sw	s7,876(s1)
    43f8:	36f4a823          	sw	a5,880(s1)
    43fc:	3704aa23          	sw	a6,884(s1)
    4400:	3604a223          	sw	zero,868(s1)
    4404:	014486b3          	add	a3,s1,s4
    4408:	0b86a603          	lw	a2,184(a3)
    440c:	0c46a783          	lw	a5,196(a3)
    4410:	0c86a703          	lw	a4,200(a3)
    4414:	0cc6a503          	lw	a0,204(a3)
    4418:	00f607b3          	add	a5,a2,a5
    441c:	00e78733          	add	a4,a5,a4
    4420:	00f735b3          	sltu	a1,a4,a5
    4424:	00c7b633          	sltu	a2,a5,a2
    4428:	00a708b3          	add	a7,a4,a0
    442c:	00c58633          	add	a2,a1,a2
    4430:	00e8b733          	sltu	a4,a7,a4
    4434:	00c70733          	add	a4,a4,a2
    4438:	0d86a583          	lw	a1,216(a3)
    443c:	00100813          	li	a6,1
    4440:	00071463          	bnez	a4,4448 <service_frame+0x480>
    4444:	0115b833          	sltu	a6,a1,a7
    4448:	01448633          	add	a2,s1,s4
    444c:	10062703          	lw	a4,256(a2)
    4450:	10c62e03          	lw	t3,268(a2)
    4454:	10862303          	lw	t1,264(a2)
    4458:	11062883          	lw	a7,272(a2)
    445c:	01c70733          	add	a4,a4,t3
    4460:	00f5b7b3          	sltu	a5,a1,a5
    4464:	00670733          	add	a4,a4,t1
    4468:	0d06ae23          	sw	a6,220(a3)
    446c:	0ef62023          	sw	a5,224(a2)
    4470:	01170733          	add	a4,a4,a7
    4474:	00155693          	srli	a3,a0,0x1
    4478:	00e6f663          	bgeu	a3,a4,4484 <service_frame+0x4bc>
    447c:	0027e793          	ori	a5,a5,2
    4480:	0ef62023          	sw	a5,224(a2)
    4484:	00a5fa63          	bgeu	a1,a0,4498 <service_frame+0x4d0>
    4488:	01448733          	add	a4,s1,s4
    448c:	0e072783          	lw	a5,224(a4)
    4490:	0047e793          	ori	a5,a5,4
    4494:	0ef72023          	sw	a5,224(a4)
    4498:	0155fa63          	bgeu	a1,s5,44ac <service_frame+0x4e4>
    449c:	01448733          	add	a4,s1,s4
    44a0:	0e072783          	lw	a5,224(a4)
    44a4:	0087e793          	ori	a5,a5,8
    44a8:	0ef72023          	sw	a5,224(a4)
    44ac:	fff90613          	addi	a2,s2,-1
    44b0:	7ff67613          	andi	a2,a2,2047
    44b4:	00861613          	slli	a2,a2,0x8
    44b8:	00a00537          	lui	a0,0xa00
    44bc:	41360633          	sub	a2,a2,s3
    44c0:	04050713          	addi	a4,a0,64 # a00040 <__freertos_irq_stack_top+0x9e74c0>
    44c4:	00098793          	mv	a5,s3
    44c8:	10098593          	addi	a1,s3,256
    44cc:	00e60633          	add	a2,a2,a4
    44d0:	0007a683          	lw	a3,0(a5)
    44d4:	00f60733          	add	a4,a2,a5
    44d8:	00478793          	addi	a5,a5,4
    44dc:	00d72023          	sw	a3,0(a4)
    44e0:	fef598e3          	bne	a1,a5,44d0 <service_frame+0x508>
    44e4:	0330000f          	fence	rw,rw
    44e8:	01448a33          	add	s4,s1,s4
    44ec:	0a0a2783          	lw	a5,160(s4)
    44f0:	00f52623          	sw	a5,12(a0)
    44f4:	00042a23          	sw	zero,20(s0)
    44f8:	00042c23          	sw	zero,24(s0)
    44fc:	c21ff06f          	j	411c <service_frame+0x154>
    4500:	03872783          	lw	a5,56(a4)
    4504:	40d787b3          	sub	a5,a5,a3
    4508:	b807c8e3          	bltz	a5,4098 <service_frame+0xd0>
    450c:	0ff0000f          	fence
    4510:	08472783          	lw	a5,132(a4)
    4514:	08072703          	lw	a4,128(a4)
    4518:	1a079c63          	bnez	a5,46d0 <service_frame+0x708>
    451c:	02442783          	lw	a5,36(s0)
    4520:	01042903          	lw	s2,16(s0)
    4524:	32079c63          	bnez	a5,485c <service_frame+0x894>
    4528:	f8b0c7b7          	lui	a5,0xf8b0c
    452c:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3478>
    4530:	00842503          	lw	a0,8(s0)
    4534:	01048593          	addi	a1,s1,16
    4538:	02f42023          	sw	a5,32(s0)
    453c:	bacff0ef          	jal	ra,38e8 <platform_snapshot>
    4540:	02042a83          	lw	s5,32(s0)
    4544:	01c42a03          	lw	s4,28(s0)
    4548:	00891993          	slli	s3,s2,0x8
    454c:	013487b3          	add	a5,s1,s3
    4550:	414a8933          	sub	s2,s5,s4
    4554:	0a048513          	addi	a0,s1,160
    4558:	05898693          	addi	a3,s3,88
    455c:	0d27a623          	sw	s2,204(a5)
    4560:	2b048613          	addi	a2,s1,688
    4564:	02048793          	addi	a5,s1,32
    4568:	00d506b3          	add	a3,a0,a3
    456c:	0007a703          	lw	a4,0(a5)
    4570:	00062583          	lw	a1,0(a2)
    4574:	00478793          	addi	a5,a5,4
    4578:	00460613          	addi	a2,a2,4
    457c:	40b70733          	sub	a4,a4,a1
    4580:	00e6a023          	sw	a4,0(a3)
    4584:	00468693          	addi	a3,a3,4
    4588:	fef512e3          	bne	a0,a5,456c <service_frame+0x5a4>
    458c:	013487b3          	add	a5,s1,s3
    4590:	0b47ab03          	lw	s6,180(a5)
    4594:	0d47ab83          	lw	s7,212(a5)
    4598:	000b0613          	mv	a2,s6
    459c:	120b0663          	beqz	s6,46c8 <service_frame+0x700>
    45a0:	00891793          	slli	a5,s2,0x8
    45a4:	00c78533          	add	a0,a5,a2
    45a8:	00f537b3          	sltu	a5,a0,a5
    45ac:	01895713          	srli	a4,s2,0x18
    45b0:	00153593          	seqz	a1,a0
    45b4:	00e787b3          	add	a5,a5,a4
    45b8:	00000693          	li	a3,0
    45bc:	fff50513          	addi	a0,a0,-1
    45c0:	40b785b3          	sub	a1,a5,a1
    45c4:	2a8000ef          	jal	ra,486c <__udivdi3>
    45c8:	00058463          	beqz	a1,45d0 <service_frame+0x608>
    45cc:	fff00513          	li	a0,-1
    45d0:	3304a683          	lw	a3,816(s1)
    45d4:	0c068e63          	beqz	a3,46b0 <service_frame+0x6e8>
    45d8:	3344a603          	lw	a2,820(s1)
    45dc:	fff00813          	li	a6,-1
    45e0:	00361593          	slli	a1,a2,0x3
    45e4:	40c58733          	sub	a4,a1,a2
    45e8:	00a707b3          	add	a5,a4,a0
    45ec:	00e5b5b3          	sltu	a1,a1,a4
    45f0:	01d65613          	srli	a2,a2,0x1d
    45f4:	00e7b733          	sltu	a4,a5,a4
    45f8:	40b60633          	sub	a2,a2,a1
    45fc:	00c70733          	add	a4,a4,a2
    4600:	01d71713          	slli	a4,a4,0x1d
    4604:	0037d793          	srli	a5,a5,0x3
    4608:	00f767b3          	or	a5,a4,a5
    460c:	32f4aa23          	sw	a5,820(s1)
    4610:	050b8663          	beq	s7,a6,465c <service_frame+0x694>
    4614:	33c4a783          	lw	a5,828(s1)
    4618:	00379613          	slli	a2,a5,0x3
    461c:	40f60733          	sub	a4,a2,a5
    4620:	00e63633          	sltu	a2,a2,a4
    4624:	01d7d793          	srli	a5,a5,0x1d
    4628:	40c78633          	sub	a2,a5,a2
    462c:	1f2bfc63          	bgeu	s7,s2,4824 <service_frame+0x85c>
    4630:	41790933          	sub	s2,s2,s7
    4634:	00e90733          	add	a4,s2,a4
    4638:	3404a583          	lw	a1,832(s1)
    463c:	012737b3          	sltu	a5,a4,s2
    4640:	00c787b3          	add	a5,a5,a2
    4644:	01d79793          	slli	a5,a5,0x1d
    4648:	00375713          	srli	a4,a4,0x3
    464c:	00e7e733          	or	a4,a5,a4
    4650:	00158793          	addi	a5,a1,1
    4654:	32e4ae23          	sw	a4,828(s1)
    4658:	34f4a023          	sw	a5,832(s1)
    465c:	fff00793          	li	a5,-1
    4660:	04f69e63          	bne	a3,a5,46bc <service_frame+0x6f4>
    4664:	01042683          	lw	a3,16(s0)
    4668:	00042703          	lw	a4,0(s0)
    466c:	00369793          	slli	a5,a3,0x3
    4670:	00f486b3          	add	a3,s1,a5
    4674:	0046a583          	lw	a1,4(a3)
    4678:	0006a603          	lw	a2,0(a3)
    467c:	08058a63          	beqz	a1,4710 <service_frame+0x748>
    4680:	03872583          	lw	a1,56(a4)
    4684:	40c585b3          	sub	a1,a1,a2
    4688:	0205c063          	bltz	a1,46a8 <service_frame+0x6e0>
    468c:	0ff0000f          	fence
    4690:	08472583          	lw	a1,132(a4)
    4694:	08072703          	lw	a4,128(a4)
    4698:	04058e63          	beqz	a1,46f4 <service_frame+0x72c>
    469c:	40e60633          	sub	a2,a2,a4
    46a0:	04064a63          	bltz	a2,46f4 <service_frame+0x72c>
    46a4:	0006a223          	sw	zero,4(a3)
    46a8:	00a00513          	li	a0,10
    46ac:	8f9ff0ef          	jal	ra,3fa4 <stop>
    46b0:	32a4aa23          	sw	a0,820(s1)
    46b4:	3204ac23          	sw	zero,824(s1)
    46b8:	3204ae23          	sw	zero,828(s1)
    46bc:	00168693          	addi	a3,a3,1
    46c0:	32d4a823          	sw	a3,816(s1)
    46c4:	fa1ff06f          	j	4664 <service_frame+0x69c>
    46c8:	00100613          	li	a2,1
    46cc:	ed5ff06f          	j	45a0 <service_frame+0x5d8>
    46d0:	40e686b3          	sub	a3,a3,a4
    46d4:	e406c4e3          	bltz	a3,451c <service_frame+0x554>
    46d8:	00900513          	li	a0,9
    46dc:	8c9ff0ef          	jal	ra,3fa4 <stop>
    46e0:	00100793          	li	a5,1
    46e4:	36f4a023          	sw	a5,864(s1)
    46e8:	3764a423          	sw	s6,872(s1)
    46ec:	3774a623          	sw	s7,876(s1)
    46f0:	d15ff06f          	j	4404 <service_frame+0x43c>
    46f4:	01042683          	lw	a3,16(s0)
    46f8:	00f487b3          	add	a5,s1,a5
    46fc:	01348733          	add	a4,s1,s3
    4700:	0b472b03          	lw	s6,180(a4)
    4704:	00042703          	lw	a4,0(s0)
    4708:	0007a223          	sw	zero,4(a5)
    470c:	00369793          	slli	a5,a3,0x3
    4710:	00100693          	li	a3,1
    4714:	02d42223          	sw	a3,36(s0)
    4718:	03642423          	sw	s6,40(s0)
    471c:	91dff06f          	j	4038 <service_frame+0x70>
    4720:	b2079ae3          	bnez	a5,4254 <service_frame+0x28c>
    4724:	b49ff06f          	j	426c <service_frame+0x2a4>
    4728:	088aa703          	lw	a4,136(s5)
    472c:	00800793          	li	a5,8
    4730:	b2f70ee3          	beq	a4,a5,426c <service_frame+0x2a4>
    4734:	014987b3          	add	a5,s3,s4
    4738:	00479793          	slli	a5,a5,0x4
    473c:	00f487b3          	add	a5,s1,a5
    4740:	3a67c703          	lbu	a4,934(a5)
    4744:	00e03733          	snez	a4,a4
    4748:	00570713          	addi	a4,a4,5
    474c:	00eaa823          	sw	a4,16(s5)
    4750:	3787a703          	lw	a4,888(a5)
    4754:	00eaac23          	sw	a4,24(s5)
    4758:	3847a703          	lw	a4,900(a5)
    475c:	02eaa423          	sw	a4,40(s5)
    4760:	37c7a703          	lw	a4,892(a5)
    4764:	04eaa823          	sw	a4,80(s5)
    4768:	3807a703          	lw	a4,896(a5)
    476c:	04eaaa23          	sw	a4,84(s5)
    4770:	3a47d703          	lhu	a4,932(a5)
    4774:	02eaa623          	sw	a4,44(s5)
    4778:	3887a703          	lw	a4,904(a5)
    477c:	08eaa623          	sw	a4,140(s5)
    4780:	38c7a703          	lw	a4,908(a5)
    4784:	08eaa823          	sw	a4,144(s5)
    4788:	3907a703          	lw	a4,912(a5)
    478c:	08eaaa23          	sw	a4,148(s5)
    4790:	3947a703          	lw	a4,916(a5)
    4794:	08eaac23          	sw	a4,152(s5)
    4798:	3987a703          	lw	a4,920(a5)
    479c:	08eaae23          	sw	a4,156(s5)
    47a0:	39c7a703          	lw	a4,924(a5)
    47a4:	0aeaa023          	sw	a4,160(s5)
    47a8:	3a07a703          	lw	a4,928(a5)
    47ac:	0aeaa223          	sw	a4,164(s5)
    47b0:	3a77c783          	lbu	a5,935(a5)
    47b4:	0cfaa623          	sw	a5,204(s5)
    47b8:	0ff0000f          	fence
    47bc:	00100713          	li	a4,1
    47c0:	02eaa823          	sw	a4,48(s5)
    47c4:	0ff0000f          	fence
    47c8:	034aa783          	lw	a5,52(s5)
    47cc:	01648b33          	add	s6,s1,s6
    47d0:	03042583          	lw	a1,48(s0)
    47d4:	00f12423          	sw	a5,8(sp)
    47d8:	00fb2023          	sw	a5,0(s6)
    47dc:	00eb2223          	sw	a4,4(s6)
    47e0:	f8b0c637          	lui	a2,0xf8b0c
    47e4:	ff862683          	lw	a3,-8(a2) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3478>
    47e8:	02c42783          	lw	a5,44(s0)
    47ec:	00859513          	slli	a0,a1,0x8
    47f0:	00a484b3          	add	s1,s1,a0
    47f4:	417686b3          	sub	a3,a3,s7
    47f8:	0cd4a423          	sw	a3,200(s1)
    47fc:	00178793          	addi	a5,a5,1
    4800:	02f42623          	sw	a5,44(s0)
    4804:	0af4a023          	sw	a5,160(s1)
    4808:	00b42823          	sw	a1,16(s0)
    480c:	00e42a23          	sw	a4,20(s0)
    4810:	02042a23          	sw	zero,52(s0)
    4814:	02042223          	sw	zero,36(s0)
    4818:	ff862783          	lw	a5,-8(a2)
    481c:	00f42e23          	sw	a5,28(s0)
    4820:	879ff06f          	j	4098 <service_frame+0xd0>
    4824:	415b87b3          	sub	a5,s7,s5
    4828:	014787b3          	add	a5,a5,s4
    482c:	00e78733          	add	a4,a5,a4
    4830:	00f737b3          	sltu	a5,a4,a5
    4834:	00c787b3          	add	a5,a5,a2
    4838:	01d79793          	slli	a5,a5,0x1d
    483c:	00375713          	srli	a4,a4,0x3
    4840:	00e7e733          	or	a4,a5,a4
    4844:	32e4ae23          	sw	a4,828(s1)
    4848:	e15ff06f          	j	465c <service_frame+0x694>
    484c:	00f00513          	li	a0,15
    4850:	f54ff0ef          	jal	ra,3fa4 <stop>
    4854:	00c00513          	li	a0,12
    4858:	f4cff0ef          	jal	ra,3fa4 <stop>
    485c:	00042703          	lw	a4,0(s0)
    4860:	00891993          	slli	s3,s2,0x8
    4864:	00391793          	slli	a5,s2,0x3
    4868:	fd0ff06f          	j	4038 <service_frame+0x70>

0000486c <__udivdi3>:
    486c:	00060813          	mv	a6,a2
    4870:	00050893          	mv	a7,a0
    4874:	00058713          	mv	a4,a1
    4878:	0e069263          	bnez	a3,495c <__udivdi3+0xf0>
    487c:	14c5f263          	bgeu	a1,a2,49c0 <__udivdi3+0x154>
    4880:	000107b7          	lui	a5,0x10
    4884:	20f66263          	bltu	a2,a5,4a88 <__udivdi3+0x21c>
    4888:	010007b7          	lui	a5,0x1000
    488c:	00f637b3          	sltu	a5,a2,a5
    4890:	40f007b3          	neg	a5,a5
    4894:	ff87f793          	andi	a5,a5,-8
    4898:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe7498>
    489c:	00f65333          	srl	t1,a2,a5
    48a0:	00001697          	auipc	a3,0x1
    48a4:	d9468693          	addi	a3,a3,-620 # 5634 <__clz_tab>
    48a8:	006686b3          	add	a3,a3,t1
    48ac:	0006c683          	lbu	a3,0(a3)
    48b0:	02000313          	li	t1,32
    48b4:	00f687b3          	add	a5,a3,a5
    48b8:	40f306b3          	sub	a3,t1,a5
    48bc:	00f30c63          	beq	t1,a5,48d4 <__udivdi3+0x68>
    48c0:	00d59733          	sll	a4,a1,a3
    48c4:	00f557b3          	srl	a5,a0,a5
    48c8:	00d61833          	sll	a6,a2,a3
    48cc:	00e7e733          	or	a4,a5,a4
    48d0:	00d518b3          	sll	a7,a0,a3
    48d4:	01085613          	srli	a2,a6,0x10
    48d8:	02c75533          	divu	a0,a4,a2
    48dc:	01081693          	slli	a3,a6,0x10
    48e0:	0106d693          	srli	a3,a3,0x10
    48e4:	0108d793          	srli	a5,a7,0x10
    48e8:	02c77733          	remu	a4,a4,a2
    48ec:	02a685b3          	mul	a1,a3,a0
    48f0:	01071713          	slli	a4,a4,0x10
    48f4:	00e7e7b3          	or	a5,a5,a4
    48f8:	00b7fc63          	bgeu	a5,a1,4910 <__udivdi3+0xa4>
    48fc:	00f807b3          	add	a5,a6,a5
    4900:	fff50713          	addi	a4,a0,-1
    4904:	0107e463          	bltu	a5,a6,490c <__udivdi3+0xa0>
    4908:	40b7e263          	bltu	a5,a1,4d0c <engine.c.6ccdd2a1+0x1bc>
    490c:	00070513          	mv	a0,a4
    4910:	40b787b3          	sub	a5,a5,a1
    4914:	02c7d733          	divu	a4,a5,a2
    4918:	01089893          	slli	a7,a7,0x10
    491c:	0108d893          	srli	a7,a7,0x10
    4920:	02c7f7b3          	remu	a5,a5,a2
    4924:	02e686b3          	mul	a3,a3,a4
    4928:	01079793          	slli	a5,a5,0x10
    492c:	00f8e8b3          	or	a7,a7,a5
    4930:	00d8fe63          	bgeu	a7,a3,494c <__udivdi3+0xe0>
    4934:	011808b3          	add	a7,a6,a7
    4938:	fff70793          	addi	a5,a4,-1
    493c:	0108e663          	bltu	a7,a6,4948 <__udivdi3+0xdc>
    4940:	ffe70713          	addi	a4,a4,-2
    4944:	00d8e463          	bltu	a7,a3,494c <__udivdi3+0xe0>
    4948:	00078713          	mv	a4,a5
    494c:	01051513          	slli	a0,a0,0x10
    4950:	00e56533          	or	a0,a0,a4
    4954:	00000593          	li	a1,0
    4958:	00008067          	ret
    495c:	00d5f863          	bgeu	a1,a3,496c <__udivdi3+0x100>
    4960:	00000593          	li	a1,0
    4964:	00000513          	li	a0,0
    4968:	00008067          	ret
    496c:	000107b7          	lui	a5,0x10
    4970:	1ef6ea63          	bltu	a3,a5,4b64 <engine.c.6ccdd2a1+0x14>
    4974:	010007b7          	lui	a5,0x1000
    4978:	00f6b7b3          	sltu	a5,a3,a5
    497c:	40f007b3          	neg	a5,a5
    4980:	ff87f793          	andi	a5,a5,-8
    4984:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe7498>
    4988:	00f6d833          	srl	a6,a3,a5
    498c:	00001717          	auipc	a4,0x1
    4990:	ca870713          	addi	a4,a4,-856 # 5634 <__clz_tab>
    4994:	01070733          	add	a4,a4,a6
    4998:	00074703          	lbu	a4,0(a4)
    499c:	02000893          	li	a7,32
    49a0:	00f70733          	add	a4,a4,a5
    49a4:	40e88833          	sub	a6,a7,a4
    49a8:	1ee89663          	bne	a7,a4,4b94 <engine.c.6ccdd2a1+0x44>
    49ac:	32b6e463          	bltu	a3,a1,4cd4 <engine.c.6ccdd2a1+0x184>
    49b0:	00c53533          	sltu	a0,a0,a2
    49b4:	00154513          	xori	a0,a0,1
    49b8:	00000593          	li	a1,0
    49bc:	00008067          	ret
    49c0:	0c060c63          	beqz	a2,4a98 <__udivdi3+0x22c>
    49c4:	000107b7          	lui	a5,0x10
    49c8:	2ef67c63          	bgeu	a2,a5,4cc0 <engine.c.6ccdd2a1+0x170>
    49cc:	10063713          	sltiu	a4,a2,256
    49d0:	00174713          	xori	a4,a4,1
    49d4:	00371713          	slli	a4,a4,0x3
    49d8:	00e656b3          	srl	a3,a2,a4
    49dc:	00001797          	auipc	a5,0x1
    49e0:	c5878793          	addi	a5,a5,-936 # 5634 <__clz_tab>
    49e4:	00d787b3          	add	a5,a5,a3
    49e8:	0007c783          	lbu	a5,0(a5)
    49ec:	02000693          	li	a3,32
    49f0:	00e787b3          	add	a5,a5,a4
    49f4:	40f68eb3          	sub	t4,a3,a5
    49f8:	0cf69463          	bne	a3,a5,4ac0 <__udivdi3+0x254>
    49fc:	40c587b3          	sub	a5,a1,a2
    4a00:	01065693          	srli	a3,a2,0x10
    4a04:	01061613          	slli	a2,a2,0x10
    4a08:	01065613          	srli	a2,a2,0x10
    4a0c:	00100593          	li	a1,1
    4a10:	02d7d533          	divu	a0,a5,a3
    4a14:	0108d713          	srli	a4,a7,0x10
    4a18:	02d7f7b3          	remu	a5,a5,a3
    4a1c:	02c50333          	mul	t1,a0,a2
    4a20:	01079793          	slli	a5,a5,0x10
    4a24:	00f767b3          	or	a5,a4,a5
    4a28:	0067fc63          	bgeu	a5,t1,4a40 <__udivdi3+0x1d4>
    4a2c:	00f807b3          	add	a5,a6,a5
    4a30:	fff50713          	addi	a4,a0,-1
    4a34:	0107e463          	bltu	a5,a6,4a3c <__udivdi3+0x1d0>
    4a38:	2c67e463          	bltu	a5,t1,4d00 <engine.c.6ccdd2a1+0x1b0>
    4a3c:	00070513          	mv	a0,a4
    4a40:	406787b3          	sub	a5,a5,t1
    4a44:	02d7d733          	divu	a4,a5,a3
    4a48:	01089893          	slli	a7,a7,0x10
    4a4c:	0108d893          	srli	a7,a7,0x10
    4a50:	02d7f7b3          	remu	a5,a5,a3
    4a54:	02c70633          	mul	a2,a4,a2
    4a58:	01079793          	slli	a5,a5,0x10
    4a5c:	00f8e8b3          	or	a7,a7,a5
    4a60:	00c8fe63          	bgeu	a7,a2,4a7c <__udivdi3+0x210>
    4a64:	011808b3          	add	a7,a6,a7
    4a68:	fff70793          	addi	a5,a4,-1
    4a6c:	0108e663          	bltu	a7,a6,4a78 <__udivdi3+0x20c>
    4a70:	ffe70713          	addi	a4,a4,-2
    4a74:	00c8e463          	bltu	a7,a2,4a7c <__udivdi3+0x210>
    4a78:	00078713          	mv	a4,a5
    4a7c:	01051513          	slli	a0,a0,0x10
    4a80:	00e56533          	or	a0,a0,a4
    4a84:	00008067          	ret
    4a88:	10063793          	sltiu	a5,a2,256
    4a8c:	0017c793          	xori	a5,a5,1
    4a90:	00379793          	slli	a5,a5,0x3
    4a94:	e09ff06f          	j	489c <__udivdi3+0x30>
    4a98:	00000693          	li	a3,0
    4a9c:	00001797          	auipc	a5,0x1
    4aa0:	b9878793          	addi	a5,a5,-1128 # 5634 <__clz_tab>
    4aa4:	00d787b3          	add	a5,a5,a3
    4aa8:	0007c783          	lbu	a5,0(a5)
    4aac:	00000713          	li	a4,0
    4ab0:	02000693          	li	a3,32
    4ab4:	00e787b3          	add	a5,a5,a4
    4ab8:	40f68eb3          	sub	t4,a3,a5
    4abc:	f4f680e3          	beq	a3,a5,49fc <__udivdi3+0x190>
    4ac0:	01d61833          	sll	a6,a2,t4
    4ac4:	00f5d333          	srl	t1,a1,a5
    4ac8:	01085693          	srli	a3,a6,0x10
    4acc:	02d35e33          	divu	t3,t1,a3
    4ad0:	01081613          	slli	a2,a6,0x10
    4ad4:	01d595b3          	sll	a1,a1,t4
    4ad8:	01065613          	srli	a2,a2,0x10
    4adc:	00f557b3          	srl	a5,a0,a5
    4ae0:	00b7e7b3          	or	a5,a5,a1
    4ae4:	0107d713          	srli	a4,a5,0x10
    4ae8:	01d518b3          	sll	a7,a0,t4
    4aec:	02d37333          	remu	t1,t1,a3
    4af0:	03c605b3          	mul	a1,a2,t3
    4af4:	01031313          	slli	t1,t1,0x10
    4af8:	00676733          	or	a4,a4,t1
    4afc:	00b77e63          	bgeu	a4,a1,4b18 <main.c.fc826311+0x1c>
    4b00:	00e80733          	add	a4,a6,a4
    4b04:	fffe0513          	addi	a0,t3,-1
    4b08:	1f076463          	bltu	a4,a6,4cf0 <engine.c.6ccdd2a1+0x1a0>
    4b0c:	1eb77263          	bgeu	a4,a1,4cf0 <engine.c.6ccdd2a1+0x1a0>
    4b10:	ffee0e13          	addi	t3,t3,-2
    4b14:	01070733          	add	a4,a4,a6
    4b18:	40b70733          	sub	a4,a4,a1
    4b1c:	02d75533          	divu	a0,a4,a3
    4b20:	01079793          	slli	a5,a5,0x10
    4b24:	0107d793          	srli	a5,a5,0x10
    4b28:	02d77733          	remu	a4,a4,a3
    4b2c:	02a60333          	mul	t1,a2,a0
    4b30:	01071713          	slli	a4,a4,0x10
    4b34:	00e7e7b3          	or	a5,a5,a4
    4b38:	0067fe63          	bgeu	a5,t1,4b54 <engine.c.6ccdd2a1+0x4>
    4b3c:	00f807b3          	add	a5,a6,a5
    4b40:	fff50713          	addi	a4,a0,-1
    4b44:	1907ee63          	bltu	a5,a6,4ce0 <engine.c.6ccdd2a1+0x190>
    4b48:	1867fc63          	bgeu	a5,t1,4ce0 <engine.c.6ccdd2a1+0x190>
    4b4c:	ffe50513          	addi	a0,a0,-2
    4b50:	010787b3          	add	a5,a5,a6
    4b54:	010e1593          	slli	a1,t3,0x10
    4b58:	406787b3          	sub	a5,a5,t1
    4b5c:	00a5e5b3          	or	a1,a1,a0
    4b60:	eb1ff06f          	j	4a10 <__udivdi3+0x1a4>
    4b64:	1006b793          	sltiu	a5,a3,256
    4b68:	0017c793          	xori	a5,a5,1
    4b6c:	00379793          	slli	a5,a5,0x3
    4b70:	00f6d833          	srl	a6,a3,a5
    4b74:	00001717          	auipc	a4,0x1
    4b78:	ac070713          	addi	a4,a4,-1344 # 5634 <__clz_tab>
    4b7c:	01070733          	add	a4,a4,a6
    4b80:	00074703          	lbu	a4,0(a4)
    4b84:	02000893          	li	a7,32
    4b88:	00f70733          	add	a4,a4,a5
    4b8c:	40e88833          	sub	a6,a7,a4
    4b90:	e0e88ee3          	beq	a7,a4,49ac <__udivdi3+0x140>
    4b94:	00e65e33          	srl	t3,a2,a4
    4b98:	010696b3          	sll	a3,a3,a6
    4b9c:	00de6e33          	or	t3,t3,a3
    4ba0:	00e5d8b3          	srl	a7,a1,a4
    4ba4:	010e5e93          	srli	t4,t3,0x10
    4ba8:	03d8d7b3          	divu	a5,a7,t4
    4bac:	010e1313          	slli	t1,t3,0x10
    4bb0:	010595b3          	sll	a1,a1,a6
    4bb4:	01035313          	srli	t1,t1,0x10
    4bb8:	00e55733          	srl	a4,a0,a4
    4bbc:	00b76733          	or	a4,a4,a1
    4bc0:	01075693          	srli	a3,a4,0x10
    4bc4:	01061633          	sll	a2,a2,a6
    4bc8:	03d8f8b3          	remu	a7,a7,t4
    4bcc:	02f305b3          	mul	a1,t1,a5
    4bd0:	01089893          	slli	a7,a7,0x10
    4bd4:	0116e6b3          	or	a3,a3,a7
    4bd8:	00b6fe63          	bgeu	a3,a1,4bf4 <engine.c.6ccdd2a1+0xa4>
    4bdc:	00de06b3          	add	a3,t3,a3
    4be0:	fff78893          	addi	a7,a5,-1
    4be4:	11c6ea63          	bltu	a3,t3,4cf8 <engine.c.6ccdd2a1+0x1a8>
    4be8:	10b6f863          	bgeu	a3,a1,4cf8 <engine.c.6ccdd2a1+0x1a8>
    4bec:	ffe78793          	addi	a5,a5,-2
    4bf0:	01c686b3          	add	a3,a3,t3
    4bf4:	40b686b3          	sub	a3,a3,a1
    4bf8:	03d6d5b3          	divu	a1,a3,t4
    4bfc:	01071713          	slli	a4,a4,0x10
    4c00:	01075713          	srli	a4,a4,0x10
    4c04:	03d6f6b3          	remu	a3,a3,t4
    4c08:	02b308b3          	mul	a7,t1,a1
    4c0c:	01069693          	slli	a3,a3,0x10
    4c10:	00d76733          	or	a4,a4,a3
    4c14:	01177e63          	bgeu	a4,a7,4c30 <engine.c.6ccdd2a1+0xe0>
    4c18:	00ee0733          	add	a4,t3,a4
    4c1c:	fff58693          	addi	a3,a1,-1
    4c20:	0dc76463          	bltu	a4,t3,4ce8 <engine.c.6ccdd2a1+0x198>
    4c24:	0d177263          	bgeu	a4,a7,4ce8 <engine.c.6ccdd2a1+0x198>
    4c28:	ffe58593          	addi	a1,a1,-2
    4c2c:	01c70733          	add	a4,a4,t3
    4c30:	01079793          	slli	a5,a5,0x10
    4c34:	00010eb7          	lui	t4,0x10
    4c38:	00b7e7b3          	or	a5,a5,a1
    4c3c:	fffe8693          	addi	a3,t4,-1 # ffff <game_runtime.c.2c9547a9+0x7b3d>
    4c40:	00d7f5b3          	and	a1,a5,a3
    4c44:	0107d313          	srli	t1,a5,0x10
    4c48:	00d676b3          	and	a3,a2,a3
    4c4c:	01065613          	srli	a2,a2,0x10
    4c50:	02d58e33          	mul	t3,a1,a3
    4c54:	41170733          	sub	a4,a4,a7
    4c58:	02d306b3          	mul	a3,t1,a3
    4c5c:	010e5893          	srli	a7,t3,0x10
    4c60:	02c585b3          	mul	a1,a1,a2
    4c64:	00d585b3          	add	a1,a1,a3
    4c68:	00b885b3          	add	a1,a7,a1
    4c6c:	02c30333          	mul	t1,t1,a2
    4c70:	00d5f463          	bgeu	a1,a3,4c78 <engine.c.6ccdd2a1+0x128>
    4c74:	01d30333          	add	t1,t1,t4
    4c78:	0105d693          	srli	a3,a1,0x10
    4c7c:	006686b3          	add	a3,a3,t1
    4c80:	02d76a63          	bltu	a4,a3,4cb4 <engine.c.6ccdd2a1+0x164>
    4c84:	00d70863          	beq	a4,a3,4c94 <engine.c.6ccdd2a1+0x144>
    4c88:	00078513          	mv	a0,a5
    4c8c:	00000593          	li	a1,0
    4c90:	00008067          	ret
    4c94:	000106b7          	lui	a3,0x10
    4c98:	fff68693          	addi	a3,a3,-1 # ffff <game_runtime.c.2c9547a9+0x7b3d>
    4c9c:	00d5f733          	and	a4,a1,a3
    4ca0:	01071713          	slli	a4,a4,0x10
    4ca4:	00de7e33          	and	t3,t3,a3
    4ca8:	01051533          	sll	a0,a0,a6
    4cac:	01c70733          	add	a4,a4,t3
    4cb0:	fce57ce3          	bgeu	a0,a4,4c88 <engine.c.6ccdd2a1+0x138>
    4cb4:	fff78513          	addi	a0,a5,-1
    4cb8:	00000593          	li	a1,0
    4cbc:	00008067          	ret
    4cc0:	010007b7          	lui	a5,0x1000
    4cc4:	04f67a63          	bgeu	a2,a5,4d18 <engine.c.6ccdd2a1+0x1c8>
    4cc8:	01065693          	srli	a3,a2,0x10
    4ccc:	01000713          	li	a4,16
    4cd0:	d0dff06f          	j	49dc <__udivdi3+0x170>
    4cd4:	00000593          	li	a1,0
    4cd8:	00100513          	li	a0,1
    4cdc:	00008067          	ret
    4ce0:	00070513          	mv	a0,a4
    4ce4:	e71ff06f          	j	4b54 <engine.c.6ccdd2a1+0x4>
    4ce8:	00068593          	mv	a1,a3
    4cec:	f45ff06f          	j	4c30 <engine.c.6ccdd2a1+0xe0>
    4cf0:	00050e13          	mv	t3,a0
    4cf4:	e25ff06f          	j	4b18 <main.c.fc826311+0x1c>
    4cf8:	00088793          	mv	a5,a7
    4cfc:	ef9ff06f          	j	4bf4 <engine.c.6ccdd2a1+0xa4>
    4d00:	ffe50513          	addi	a0,a0,-2
    4d04:	010787b3          	add	a5,a5,a6
    4d08:	d39ff06f          	j	4a40 <__udivdi3+0x1d4>
    4d0c:	ffe50513          	addi	a0,a0,-2
    4d10:	010787b3          	add	a5,a5,a6
    4d14:	bfdff06f          	j	4910 <__udivdi3+0xa4>
    4d18:	01865693          	srli	a3,a2,0x18
    4d1c:	01800713          	li	a4,24
    4d20:	cbdff06f          	j	49dc <__udivdi3+0x170>

00004d24 <__umoddi3>:
    4d24:	00060813          	mv	a6,a2
    4d28:	00050893          	mv	a7,a0
    4d2c:	00058313          	mv	t1,a1
    4d30:	00058713          	mv	a4,a1
    4d34:	0c069a63          	bnez	a3,4e08 <__umoddi3+0xe4>
    4d38:	12c5fe63          	bgeu	a1,a2,4e74 <__umoddi3+0x150>
    4d3c:	000107b7          	lui	a5,0x10
    4d40:	1ef66063          	bltu	a2,a5,4f20 <display.c.0c042bce+0x1>
    4d44:	010007b7          	lui	a5,0x1000
    4d48:	00f637b3          	sltu	a5,a2,a5
    4d4c:	40f007b3          	neg	a5,a5
    4d50:	ff87f793          	andi	a5,a5,-8
    4d54:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe7498>
    4d58:	00f65333          	srl	t1,a2,a5
    4d5c:	00001697          	auipc	a3,0x1
    4d60:	8d868693          	addi	a3,a3,-1832 # 5634 <__clz_tab>
    4d64:	006686b3          	add	a3,a3,t1
    4d68:	0006c683          	lbu	a3,0(a3)
    4d6c:	02000313          	li	t1,32
    4d70:	00f687b3          	add	a5,a3,a5
    4d74:	40f306b3          	sub	a3,t1,a5
    4d78:	00f30c63          	beq	t1,a5,4d90 <__umoddi3+0x6c>
    4d7c:	00d59733          	sll	a4,a1,a3
    4d80:	00f557b3          	srl	a5,a0,a5
    4d84:	00d61833          	sll	a6,a2,a3
    4d88:	00e7e733          	or	a4,a5,a4
    4d8c:	00d518b3          	sll	a7,a0,a3
    4d90:	01085593          	srli	a1,a6,0x10
    4d94:	02b75633          	divu	a2,a4,a1
    4d98:	01081313          	slli	t1,a6,0x10
    4d9c:	01035313          	srli	t1,t1,0x10
    4da0:	0108d793          	srli	a5,a7,0x10
    4da4:	02b77733          	remu	a4,a4,a1
    4da8:	02660633          	mul	a2,a2,t1
    4dac:	01071713          	slli	a4,a4,0x10
    4db0:	00e7e7b3          	or	a5,a5,a4
    4db4:	00c7f863          	bgeu	a5,a2,4dc4 <__umoddi3+0xa0>
    4db8:	00f807b3          	add	a5,a6,a5
    4dbc:	0107e463          	bltu	a5,a6,4dc4 <__umoddi3+0xa0>
    4dc0:	3cc7e463          	bltu	a5,a2,5188 <display.c.0c042bce+0x269>
    4dc4:	40c787b3          	sub	a5,a5,a2
    4dc8:	02b7d733          	divu	a4,a5,a1
    4dcc:	01089513          	slli	a0,a7,0x10
    4dd0:	01055513          	srli	a0,a0,0x10
    4dd4:	02b7f7b3          	remu	a5,a5,a1
    4dd8:	02670733          	mul	a4,a4,t1
    4ddc:	01079793          	slli	a5,a5,0x10
    4de0:	00f56533          	or	a0,a0,a5
    4de4:	00e57a63          	bgeu	a0,a4,4df8 <__umoddi3+0xd4>
    4de8:	00a80533          	add	a0,a6,a0
    4dec:	01056663          	bltu	a0,a6,4df8 <__umoddi3+0xd4>
    4df0:	00e57463          	bgeu	a0,a4,4df8 <__umoddi3+0xd4>
    4df4:	01050533          	add	a0,a0,a6
    4df8:	40e50533          	sub	a0,a0,a4
    4dfc:	00d55533          	srl	a0,a0,a3
    4e00:	00000593          	li	a1,0
    4e04:	00008067          	ret
    4e08:	00d5f463          	bgeu	a1,a3,4e10 <__umoddi3+0xec>
    4e0c:	00008067          	ret
    4e10:	000107b7          	lui	a5,0x10
    4e14:	1cf6e863          	bltu	a3,a5,4fe4 <display.c.0c042bce+0xc5>
    4e18:	010007b7          	lui	a5,0x1000
    4e1c:	00f6b7b3          	sltu	a5,a3,a5
    4e20:	40f007b3          	neg	a5,a5
    4e24:	ff87f793          	andi	a5,a5,-8
    4e28:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe7498>
    4e2c:	00f6d833          	srl	a6,a3,a5
    4e30:	00001717          	auipc	a4,0x1
    4e34:	80470713          	addi	a4,a4,-2044 # 5634 <__clz_tab>
    4e38:	01070733          	add	a4,a4,a6
    4e3c:	00074703          	lbu	a4,0(a4)
    4e40:	02000e13          	li	t3,32
    4e44:	00f70733          	add	a4,a4,a5
    4e48:	40ee0833          	sub	a6,t3,a4
    4e4c:	1cee1463          	bne	t3,a4,5014 <display.c.0c042bce+0xf5>
    4e50:	00b6e463          	bltu	a3,a1,4e58 <__umoddi3+0x134>
    4e54:	00c56a63          	bltu	a0,a2,4e68 <__umoddi3+0x144>
    4e58:	40c508b3          	sub	a7,a0,a2
    4e5c:	40d586b3          	sub	a3,a1,a3
    4e60:	01153333          	sltu	t1,a0,a7
    4e64:	40668333          	sub	t1,a3,t1
    4e68:	00088513          	mv	a0,a7
    4e6c:	00030593          	mv	a1,t1
    4e70:	00008067          	ret
    4e74:	0a060e63          	beqz	a2,4f30 <display.c.0c042bce+0x11>
    4e78:	000107b7          	lui	a5,0x10
    4e7c:	2ef67463          	bgeu	a2,a5,5164 <display.c.0c042bce+0x245>
    4e80:	10063713          	sltiu	a4,a2,256
    4e84:	00174713          	xori	a4,a4,1
    4e88:	00371713          	slli	a4,a4,0x3
    4e8c:	00e656b3          	srl	a3,a2,a4
    4e90:	00000797          	auipc	a5,0x0
    4e94:	7a478793          	addi	a5,a5,1956 # 5634 <__clz_tab>
    4e98:	00d787b3          	add	a5,a5,a3
    4e9c:	0007c783          	lbu	a5,0(a5)
    4ea0:	02000313          	li	t1,32
    4ea4:	00e787b3          	add	a5,a5,a4
    4ea8:	40f306b3          	sub	a3,t1,a5
    4eac:	0af31663          	bne	t1,a5,4f58 <display.c.0c042bce+0x39>
    4eb0:	40c58733          	sub	a4,a1,a2
    4eb4:	01065313          	srli	t1,a2,0x10
    4eb8:	01061613          	slli	a2,a2,0x10
    4ebc:	01065613          	srli	a2,a2,0x10
    4ec0:	026755b3          	divu	a1,a4,t1
    4ec4:	0108d793          	srli	a5,a7,0x10
    4ec8:	02677733          	remu	a4,a4,t1
    4ecc:	02c585b3          	mul	a1,a1,a2
    4ed0:	01071713          	slli	a4,a4,0x10
    4ed4:	00e7e7b3          	or	a5,a5,a4
    4ed8:	00b7fa63          	bgeu	a5,a1,4eec <__umoddi3+0x1c8>
    4edc:	00f807b3          	add	a5,a6,a5
    4ee0:	0107e663          	bltu	a5,a6,4eec <__umoddi3+0x1c8>
    4ee4:	00b7f463          	bgeu	a5,a1,4eec <__umoddi3+0x1c8>
    4ee8:	010787b3          	add	a5,a5,a6
    4eec:	40b787b3          	sub	a5,a5,a1
    4ef0:	0267d733          	divu	a4,a5,t1
    4ef4:	01089893          	slli	a7,a7,0x10
    4ef8:	0108d893          	srli	a7,a7,0x10
    4efc:	0267f7b3          	remu	a5,a5,t1
    4f00:	02c70733          	mul	a4,a4,a2
    4f04:	01079513          	slli	a0,a5,0x10
    4f08:	00a8e533          	or	a0,a7,a0
    4f0c:	ece56ee3          	bltu	a0,a4,4de8 <__umoddi3+0xc4>
    4f10:	40e50533          	sub	a0,a0,a4
    4f14:	00d55533          	srl	a0,a0,a3
    4f18:	00000593          	li	a1,0
    4f1c:	00008067          	ret
    4f20:	10063793          	sltiu	a5,a2,256
    4f24:	0017c793          	xori	a5,a5,1
    4f28:	00379793          	slli	a5,a5,0x3
    4f2c:	e2dff06f          	j	4d58 <__umoddi3+0x34>
    4f30:	00000693          	li	a3,0
    4f34:	00000797          	auipc	a5,0x0
    4f38:	70078793          	addi	a5,a5,1792 # 5634 <__clz_tab>
    4f3c:	00d787b3          	add	a5,a5,a3
    4f40:	0007c783          	lbu	a5,0(a5)
    4f44:	00000713          	li	a4,0
    4f48:	02000313          	li	t1,32
    4f4c:	00e787b3          	add	a5,a5,a4
    4f50:	40f306b3          	sub	a3,t1,a5
    4f54:	f4f30ee3          	beq	t1,a5,4eb0 <__umoddi3+0x18c>
    4f58:	00d61833          	sll	a6,a2,a3
    4f5c:	00f5de33          	srl	t3,a1,a5
    4f60:	01085313          	srli	t1,a6,0x10
    4f64:	026e5eb3          	divu	t4,t3,t1
    4f68:	01081613          	slli	a2,a6,0x10
    4f6c:	00d595b3          	sll	a1,a1,a3
    4f70:	00f55733          	srl	a4,a0,a5
    4f74:	01065613          	srli	a2,a2,0x10
    4f78:	00b76733          	or	a4,a4,a1
    4f7c:	01075793          	srli	a5,a4,0x10
    4f80:	00d518b3          	sll	a7,a0,a3
    4f84:	026e7e33          	remu	t3,t3,t1
    4f88:	02ce85b3          	mul	a1,t4,a2
    4f8c:	010e1e13          	slli	t3,t3,0x10
    4f90:	01c7e7b3          	or	a5,a5,t3
    4f94:	00b7fa63          	bgeu	a5,a1,4fa8 <display.c.0c042bce+0x89>
    4f98:	00f807b3          	add	a5,a6,a5
    4f9c:	0107e663          	bltu	a5,a6,4fa8 <display.c.0c042bce+0x89>
    4fa0:	00b7f463          	bgeu	a5,a1,4fa8 <display.c.0c042bce+0x89>
    4fa4:	010787b3          	add	a5,a5,a6
    4fa8:	40b787b3          	sub	a5,a5,a1
    4fac:	0267d5b3          	divu	a1,a5,t1
    4fb0:	01071713          	slli	a4,a4,0x10
    4fb4:	01075713          	srli	a4,a4,0x10
    4fb8:	0267f7b3          	remu	a5,a5,t1
    4fbc:	02c585b3          	mul	a1,a1,a2
    4fc0:	01079793          	slli	a5,a5,0x10
    4fc4:	00f76733          	or	a4,a4,a5
    4fc8:	00b77a63          	bgeu	a4,a1,4fdc <display.c.0c042bce+0xbd>
    4fcc:	00e80733          	add	a4,a6,a4
    4fd0:	01076663          	bltu	a4,a6,4fdc <display.c.0c042bce+0xbd>
    4fd4:	00b77463          	bgeu	a4,a1,4fdc <display.c.0c042bce+0xbd>
    4fd8:	01070733          	add	a4,a4,a6
    4fdc:	40b70733          	sub	a4,a4,a1
    4fe0:	ee1ff06f          	j	4ec0 <__umoddi3+0x19c>
    4fe4:	1006b793          	sltiu	a5,a3,256
    4fe8:	0017c793          	xori	a5,a5,1
    4fec:	00379793          	slli	a5,a5,0x3
    4ff0:	00f6d833          	srl	a6,a3,a5
    4ff4:	00000717          	auipc	a4,0x0
    4ff8:	64070713          	addi	a4,a4,1600 # 5634 <__clz_tab>
    4ffc:	01070733          	add	a4,a4,a6
    5000:	00074703          	lbu	a4,0(a4)
    5004:	02000e13          	li	t3,32
    5008:	00f70733          	add	a4,a4,a5
    500c:	40ee0833          	sub	a6,t3,a4
    5010:	e4ee00e3          	beq	t3,a4,4e50 <__umoddi3+0x12c>
    5014:	010696b3          	sll	a3,a3,a6
    5018:	00e658b3          	srl	a7,a2,a4
    501c:	00d8e8b3          	or	a7,a7,a3
    5020:	00e5de33          	srl	t3,a1,a4
    5024:	0108df13          	srli	t5,a7,0x10
    5028:	03ee57b3          	divu	a5,t3,t5
    502c:	01089e93          	slli	t4,a7,0x10
    5030:	010ede93          	srli	t4,t4,0x10
    5034:	00e556b3          	srl	a3,a0,a4
    5038:	01051333          	sll	t1,a0,a6
    503c:	010595b3          	sll	a1,a1,a6
    5040:	00b6e5b3          	or	a1,a3,a1
    5044:	0105d693          	srli	a3,a1,0x10
    5048:	01061633          	sll	a2,a2,a6
    504c:	03ee7e33          	remu	t3,t3,t5
    5050:	02fe8533          	mul	a0,t4,a5
    5054:	010e1e13          	slli	t3,t3,0x10
    5058:	01c6e6b3          	or	a3,a3,t3
    505c:	00a6fe63          	bgeu	a3,a0,5078 <display.c.0c042bce+0x159>
    5060:	00d886b3          	add	a3,a7,a3
    5064:	fff78e13          	addi	t3,a5,-1
    5068:	1116ec63          	bltu	a3,a7,5180 <display.c.0c042bce+0x261>
    506c:	10a6fa63          	bgeu	a3,a0,5180 <display.c.0c042bce+0x261>
    5070:	ffe78793          	addi	a5,a5,-2
    5074:	011686b3          	add	a3,a3,a7
    5078:	40a686b3          	sub	a3,a3,a0
    507c:	03e6d533          	divu	a0,a3,t5
    5080:	01059593          	slli	a1,a1,0x10
    5084:	0105d593          	srli	a1,a1,0x10
    5088:	03e6f6b3          	remu	a3,a3,t5
    508c:	02ae8eb3          	mul	t4,t4,a0
    5090:	01069693          	slli	a3,a3,0x10
    5094:	00d5e5b3          	or	a1,a1,a3
    5098:	01d5fe63          	bgeu	a1,t4,50b4 <display.c.0c042bce+0x195>
    509c:	00b885b3          	add	a1,a7,a1
    50a0:	fff50693          	addi	a3,a0,-1
    50a4:	0d15ea63          	bltu	a1,a7,5178 <display.c.0c042bce+0x259>
    50a8:	0dd5f863          	bgeu	a1,t4,5178 <display.c.0c042bce+0x259>
    50ac:	ffe50513          	addi	a0,a0,-2
    50b0:	011585b3          	add	a1,a1,a7
    50b4:	01079693          	slli	a3,a5,0x10
    50b8:	000102b7          	lui	t0,0x10
    50bc:	00a6e6b3          	or	a3,a3,a0
    50c0:	fff28513          	addi	a0,t0,-1 # ffff <game_runtime.c.2c9547a9+0x7b3d>
    50c4:	00a6fe33          	and	t3,a3,a0
    50c8:	01065f93          	srli	t6,a2,0x10
    50cc:	0106d693          	srli	a3,a3,0x10
    50d0:	00a67533          	and	a0,a2,a0
    50d4:	02ae0f33          	mul	t5,t3,a0
    50d8:	41d585b3          	sub	a1,a1,t4
    50dc:	02a68533          	mul	a0,a3,a0
    50e0:	010f5793          	srli	a5,t5,0x10
    50e4:	03fe0e33          	mul	t3,t3,t6
    50e8:	00ae0e33          	add	t3,t3,a0
    50ec:	01c787b3          	add	a5,a5,t3
    50f0:	03f686b3          	mul	a3,a3,t6
    50f4:	00a7f463          	bgeu	a5,a0,50fc <display.c.0c042bce+0x1dd>
    50f8:	005686b3          	add	a3,a3,t0
    50fc:	00010eb7          	lui	t4,0x10
    5100:	fffe8e93          	addi	t4,t4,-1 # ffff <game_runtime.c.2c9547a9+0x7b3d>
    5104:	01d7f533          	and	a0,a5,t4
    5108:	0107de13          	srli	t3,a5,0x10
    510c:	01051513          	slli	a0,a0,0x10
    5110:	01df7f33          	and	t5,t5,t4
    5114:	00de07b3          	add	a5,t3,a3
    5118:	01e50533          	add	a0,a0,t5
    511c:	02f5e863          	bltu	a1,a5,514c <display.c.0c042bce+0x22d>
    5120:	02f58463          	beq	a1,a5,5148 <display.c.0c042bce+0x229>
    5124:	40a30533          	sub	a0,t1,a0
    5128:	00a33333          	sltu	t1,t1,a0
    512c:	40f585b3          	sub	a1,a1,a5
    5130:	406585b3          	sub	a1,a1,t1
    5134:	00e59733          	sll	a4,a1,a4
    5138:	01055533          	srl	a0,a0,a6
    513c:	00a76533          	or	a0,a4,a0
    5140:	0105d5b3          	srl	a1,a1,a6
    5144:	00008067          	ret
    5148:	fca37ee3          	bgeu	t1,a0,5124 <display.c.0c042bce+0x205>
    514c:	40c50633          	sub	a2,a0,a2
    5150:	00c53533          	sltu	a0,a0,a2
    5154:	011508b3          	add	a7,a0,a7
    5158:	411787b3          	sub	a5,a5,a7
    515c:	00060513          	mv	a0,a2
    5160:	fc5ff06f          	j	5124 <display.c.0c042bce+0x205>
    5164:	010007b7          	lui	a5,0x1000
    5168:	02f67463          	bgeu	a2,a5,5190 <display.c.0c042bce+0x271>
    516c:	01065693          	srli	a3,a2,0x10
    5170:	01000713          	li	a4,16
    5174:	d1dff06f          	j	4e90 <__umoddi3+0x16c>
    5178:	00068513          	mv	a0,a3
    517c:	f39ff06f          	j	50b4 <display.c.0c042bce+0x195>
    5180:	000e0793          	mv	a5,t3
    5184:	ef5ff06f          	j	5078 <display.c.0c042bce+0x159>
    5188:	010787b3          	add	a5,a5,a6
    518c:	c39ff06f          	j	4dc4 <__umoddi3+0xa0>
    5190:	01865693          	srli	a3,a2,0x18
    5194:	01800713          	li	a4,24
    5198:	cf9ff06f          	j	4e90 <__umoddi3+0x16c>
