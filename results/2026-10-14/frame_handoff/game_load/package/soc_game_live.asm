
C:\Users\jinch\OneDrive\Competition\FPGA\Engine\build\platform_software\soc_game_live\soc_game_live.elf:     file format elf32-littleriscv


Disassembly of section .init:

00001000 <_start>:
    1000:	00005197          	auipc	gp,0x5
    1004:	b5818193          	addi	gp,gp,-1192 # 5b58 <__global_pointer$>

00001008 <init>:
    1008:	00017117          	auipc	sp,0x17
    100c:	68810113          	addi	sp,sp,1672 # 18690 <__freertos_irq_stack_top>
    1010:	00004517          	auipc	a0,0x4
    1014:	dbc50513          	addi	a0,a0,-580 # 4dcc <_data>
    1018:	00004597          	auipc	a1,0x4
    101c:	db458593          	addi	a1,a1,-588 # 4dcc <_data>
    1020:	82418613          	addi	a2,gp,-2012 # 537c <__bss_start>
    1024:	00c5fc63          	bgeu	a1,a2,103c <init+0x34>
    1028:	00052283          	lw	t0,0(a0)
    102c:	0055a023          	sw	t0,0(a1)
    1030:	00450513          	addi	a0,a0,4
    1034:	00458593          	addi	a1,a1,4
    1038:	fec5e8e3          	bltu	a1,a2,1028 <init+0x20>
    103c:	82418513          	addi	a0,gp,-2012 # 537c <__bss_start>
    1040:	00016597          	auipc	a1,0x16
    1044:	65058593          	addi	a1,a1,1616 # 17690 <_end>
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
    1064:	ec010113          	addi	sp,sp,-320
    1068:	f80107b7          	lui	a5,0xf8010
    106c:	12112e23          	sw	ra,316(sp)
    1070:	12812c23          	sw	s0,312(sp)
    1074:	12912a23          	sw	s1,308(sp)
    1078:	13212823          	sw	s2,304(sp)
    107c:	13312623          	sw	s3,300(sp)
    1080:	13412423          	sw	s4,296(sp)
    1084:	13512223          	sw	s5,292(sp)
    1088:	13612023          	sw	s6,288(sp)
    108c:	11712e23          	sw	s7,284(sp)
    1090:	11812c23          	sw	s8,280(sp)
    1094:	11912a23          	sw	s9,276(sp)
    1098:	11a12823          	sw	s10,272(sp)
    109c:	11b12623          	sw	s11,268(sp)
    10a0:	0ab00713          	li	a4,171
    10a4:	00e7a423          	sw	a4,8(a5) # f8010008 <__freertos_irq_stack_top+0xf7ff7978>
    10a8:	00700713          	li	a4,7
    10ac:	00e7a623          	sw	a4,12(a5)
    10b0:	f81027b7          	lui	a5,0xf8102
    10b4:	0007a683          	lw	a3,0(a5) # f8102000 <__freertos_irq_stack_top+0xf80e9970>
    10b8:	504c4737          	lui	a4,0x504c4
    10bc:	15470713          	addi	a4,a4,340 # 504c4154 <__freertos_irq_stack_top+0x504abac4>
    10c0:	30e69063          	bne	a3,a4,13c0 <main+0x35c>
    10c4:	0047a683          	lw	a3,4(a5)
    10c8:	00010737          	lui	a4,0x10
    10cc:	00170713          	addi	a4,a4,1 # 10001 <game_runtime.c.4a3c6c43+0x872d>
    10d0:	2ee69863          	bne	a3,a4,13c0 <main+0x35c>
    10d4:	0487a683          	lw	a3,72(a5)
    10d8:	00005737          	lui	a4,0x5
    10dc:	2ee69263          	bne	a3,a4,13c0 <main+0x35c>
    10e0:	0087a783          	lw	a5,8(a5)
    10e4:	04f12823          	sw	a5,80(sp)
    10e8:	2e078063          	beqz	a5,13c8 <main+0x364>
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
    1118:	e5850513          	addi	a0,a0,-424 # 4e58 <_data+0x8c>
    111c:	231020ef          	jal	ra,3b4c <bsp_printf>
    1120:	000057b7          	lui	a5,0x5
    1124:	00012737          	lui	a4,0x12
    1128:	64478693          	addi	a3,a5,1604 # 5644 <game>
    112c:	04870713          	addi	a4,a4,72 # 12048 <game_runtime.c.4a3c6c43+0xa774>
    1130:	00e68733          	add	a4,a3,a4
    1134:	64478793          	addi	a5,a5,1604
    1138:	0007a023          	sw	zero,0(a5)
    113c:	00478793          	addi	a5,a5,4
    1140:	fef71ce3          	bne	a4,a5,1138 <main+0xd4>
    1144:	000057b7          	lui	a5,0x5
    1148:	00012637          	lui	a2,0x12
    114c:	64478793          	addi	a5,a5,1604 # 5644 <game>
    1150:	01353737          	lui	a4,0x1353
    1154:	00c785b3          	add	a1,a5,a2
    1158:	83970713          	addi	a4,a4,-1991 # 1352839 <__freertos_irq_stack_top+0x133a1a9>
    115c:	00e5a023          	sw	a4,0(a1)
    1160:	00e5a223          	sw	a4,4(a1)
    1164:	00001737          	lui	a4,0x1
    1168:	80070713          	addi	a4,a4,-2048 # 800 <CUSTOM2+0x7a5>
    116c:	000167b7          	lui	a5,0x16
    1170:	02e59b23          	sh	a4,54(a1)
    1174:	02b12423          	sw	a1,40(sp)
    1178:	00c686b3          	add	a3,a3,a2
    117c:	64478793          	addi	a5,a5,1604 # 16644 <game_runtime.c.4a3c6c43+0xed70>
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
    11d0:	ec050513          	addi	a0,a0,-320 # 4ec0 <_data+0xf4>
    11d4:	04f70323          	sb	a5,70(a4)
    11d8:	175020ef          	jal	ra,3b4c <bsp_printf>
    11dc:	82818713          	addi	a4,gp,-2008 # 5380 <slots>
    11e0:	009007b7          	lui	a5,0x900
    11e4:	2af72c23          	sw	a5,696(a4)
    11e8:	009107b7          	lui	a5,0x910
    11ec:	2af72e23          	sw	a5,700(a4)
    11f0:	81018793          	addi	a5,gp,-2032 # 5368 <colors.0>
    11f4:	04f12a23          	sw	a5,84(sp)
    11f8:	000037b7          	lui	a5,0x3
    11fc:	d0078793          	addi	a5,a5,-768 # 2d00 <main+0x1c9c>
    1200:	04f12c23          	sw	a5,88(sp)
    1204:	000057b7          	lui	a5,0x5
    1208:	fb478793          	addi	a5,a5,-76 # 4fb4 <_data+0x1e8>
    120c:	04f12423          	sw	a5,72(sp)
    1210:	000057b7          	lui	a5,0x5
    1214:	008108b7          	lui	a7,0x810
    1218:	00878793          	addi	a5,a5,8 # 5008 <sine>
    121c:	04e12623          	sw	a4,76(sp)
    1220:	2c072023          	sw	zero,704(a4)
    1224:	25870593          	addi	a1,a4,600
    1228:	00000e13          	li	t3,0
    122c:	01400c13          	li	s8,20
    1230:	00900d13          	li	s10,9
    1234:	02f12223          	sw	a5,36(sp)
    1238:	00088613          	mv	a2,a7
    123c:	05412783          	lw	a5,84(sp)
    1240:	ffe00693          	li	a3,-2
    1244:	02d12023          	sw	a3,32(sp)
    1248:	02f12623          	sw	a5,44(sp)
    124c:	00000d93          	li	s11,0
    1250:	00060793          	mv	a5,a2
    1254:	ff700893          	li	a7,-9
    1258:	fea00713          	li	a4,-22
    125c:	00000f93          	li	t6,0
    1260:	02f00c93          	li	s9,47
    1264:	00060493          	mv	s1,a2
    1268:	00058513          	mv	a0,a1
    126c:	220d8a63          	beqz	s11,14a0 <main+0x43c>
    1270:	01300693          	li	a3,19
    1274:	44dd8c63          	beq	s11,a3,16cc <main+0x668>
    1278:	6b8d8c63          	beq	s11,s8,1930 <main+0x8cc>
    127c:	00100693          	li	a3,1
    1280:	74dd8463          	beq	s11,a3,19c8 <main+0x964>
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
    12b0:	00bf86b3          	add	a3,t6,a1
    12b4:	0000c637          	lui	a2,0xc
    12b8:	46d66a63          	bltu	a2,a3,172c <main+0x6c8>
    12bc:	00010637          	lui	a2,0x10
    12c0:	fff60613          	addi	a2,a2,-1 # ffff <game_runtime.c.4a3c6c43+0x872b>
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
    131c:	04812e83          	lw	t4,72(sp)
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
    135c:	02d12a23          	sw	a3,52(sp)
    1360:	02f12c23          	sw	a5,56(sp)
    1364:	02e12e23          	sw	a4,60(sp)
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
    13a8:	1db8e663          	bltu	a7,s11,1574 <main+0x510>
    13ac:	271d8263          	beq	s11,a7,1610 <main+0x5ac>
    13b0:	230d7e63          	bgeu	s10,a6,15ec <main+0x588>
    13b4:	01bc6e63          	bltu	s8,s11,13d0 <main+0x36c>
    13b8:	0003a503          	lw	a0,0(t2)
    13bc:	00050067          	jr	a0
    13c0:	00200513          	li	a0,2
    13c4:	1f5020ef          	jal	ra,3db8 <stop>
    13c8:	00300513          	li	a0,3
    13cc:	1ed020ef          	jal	ra,3db8 <stop>
    13d0:	02b58533          	mul	a0,a1,a1
    13d4:	ff878e13          	addi	t3,a5,-8
    13d8:	02012403          	lw	s0,32(sp)
    13dc:	03ce00b3          	mul	ra,t3,t3
    13e0:	00a080b3          	add	ra,ra,a0
    13e4:	00112e23          	sw	ra,28(sp)
    13e8:	00300093          	li	ra,3
    13ec:	2280f863          	bgeu	ra,s0,161c <main+0x5b8>
    13f0:	00700093          	li	ra,7
    13f4:	261d8463          	beq	s11,ra,165c <main+0x5f8>
    13f8:	01c12083          	lw	ra,28(sp)
    13fc:	03000513          	li	a0,48
    1400:	24155263          	bge	a0,ra,1644 <main+0x5e0>
    1404:	0f800513          	li	a0,248
    1408:	01f00e13          	li	t3,31
    140c:	0180006f          	j	1424 <main+0x3c0>
    1410:	ff478513          	addi	a0,a5,-12
    1414:	00700e13          	li	t3,7
    1418:	feae76e3          	bgeu	t3,a0,1404 <main+0x3a0>
    141c:	0ff00513          	li	a0,255
    1420:	0c000e13          	li	t3,192
    1424:	01c70023          	sb	t3,0(a4)
    1428:	00a700a3          	sb	a0,1(a4)
    142c:	00178793          	addi	a5,a5,1
    1430:	00270713          	addi	a4,a4,2
    1434:	00168693          	addi	a3,a3,1
    1438:	f6f318e3          	bne	t1,a5,13a8 <main+0x344>
    143c:	00160613          	addi	a2,a2,1
    1440:	015f0f33          	add	t5,t5,s5
    1444:	001f8f93          	addi	t6,t6,1
    1448:	f2cb94e3          	bne	s7,a2,1370 <main+0x30c>
    144c:	02c12583          	lw	a1,44(sp)
    1450:	03012883          	lw	a7,48(sp)
    1454:	03812783          	lw	a5,56(sp)
    1458:	00258593          	addi	a1,a1,2
    145c:	02b12623          	sw	a1,44(sp)
    1460:	02012583          	lw	a1,32(sp)
    1464:	03c12703          	lw	a4,60(sp)
    1468:	001d8d93          	addi	s11,s11,1
    146c:	00158593          	addi	a1,a1,1
    1470:	01a00613          	li	a2,26
    1474:	02b12023          	sw	a1,32(sp)
    1478:	03412683          	lw	a3,52(sp)
    147c:	04012e03          	lw	t3,64(sp)
    1480:	000a0493          	mv	s1,s4
    1484:	00098513          	mv	a0,s3
    1488:	00170713          	addi	a4,a4,1
    148c:	02078793          	addi	a5,a5,32
    1490:	00188893          	addi	a7,a7,1 # 810001 <__freertos_irq_stack_top+0x7f7971>
    1494:	2acd8063          	beq	s11,a2,1734 <main+0x6d0>
    1498:	00068f93          	mv	t6,a3
    149c:	dc0d9ae3          	bnez	s11,1270 <main+0x20c>
    14a0:	ff700813          	li	a6,-9
    14a4:	02000b93          	li	s7,32
    14a8:	02000313          	li	t1,32
    14ac:	dedff06f          	j	1298 <main+0x234>
    14b0:	ffe78513          	addi	a0,a5,-2
    14b4:	00300e13          	li	t3,3
    14b8:	f4ae66e3          	bltu	t3,a0,1404 <main+0x3a0>
    14bc:	07f00513          	li	a0,127
    14c0:	0ff00e13          	li	t3,255
    14c4:	f61ff06f          	j	1424 <main+0x3c0>
    14c8:	fe060e13          	addi	t3,a2,-32
    14cc:	03ce0e33          	mul	t3,t3,t3
    14d0:	2a300093          	li	ra,675
    14d4:	fe078513          	addi	a0,a5,-32
    14d8:	02a50533          	mul	a0,a0,a0
    14dc:	01c50533          	add	a0,a0,t3
    14e0:	f2a0c2e3          	blt	ra,a0,1404 <main+0x3a0>
    14e4:	0ff00413          	li	s0,255
    14e8:	16a45463          	bge	s0,a0,1650 <main+0x5ec>
    14ec:	01f00513          	li	a0,31
    14f0:	00a70023          	sb	a0,0(a4)
    14f4:	07800513          	li	a0,120
    14f8:	00a700a3          	sb	a0,1(a4)
    14fc:	00178793          	addi	a5,a5,1
    1500:	00270713          	addi	a4,a4,2
    1504:	00168693          	addi	a3,a3,1
    1508:	fc6796e3          	bne	a5,t1,14d4 <main+0x470>
    150c:	00160613          	addi	a2,a2,1
    1510:	015f0f33          	add	t5,t5,s5
    1514:	001f8f93          	addi	t6,t6,1
    1518:	e4cb9ce3          	bne	s7,a2,1370 <main+0x30c>
    151c:	f31ff06f          	j	144c <main+0x3e8>
    1520:	01812e03          	lw	t3,24(sp)
    1524:	ff800513          	li	a0,-8
    1528:	00700593          	li	a1,7
    152c:	01f00893          	li	a7,31
    1530:	0027d693          	srli	a3,a5,0x2
    1534:	02de0463          	beq	t3,a3,155c <main+0x4f8>
    1538:	00de06b3          	add	a3,t3,a3
    153c:	02b68063          	beq	a3,a1,155c <main+0x4f8>
    1540:	01170023          	sb	a7,0(a4)
    1544:	00a700a3          	sb	a0,1(a4)
    1548:	00178793          	addi	a5,a5,1
    154c:	00270713          	addi	a4,a4,2
    1550:	ee6786e3          	beq	a5,t1,143c <main+0x3d8>
    1554:	0027d693          	srli	a3,a5,0x2
    1558:	fede10e3          	bne	t3,a3,1538 <main+0x4d4>
    155c:	00070023          	sb	zero,0(a4)
    1560:	00a700a3          	sb	a0,1(a4)
    1564:	00178793          	addi	a5,a5,1
    1568:	00270713          	addi	a4,a4,2
    156c:	fcf312e3          	bne	t1,a5,1530 <main+0x4cc>
    1570:	ecdff06f          	j	143c <main+0x3d8>
    1574:	e8fce8e3          	bltu	s9,a5,1404 <main+0x3a0>
    1578:	0367d533          	divu	a0,a5,s6
    157c:	00ae8533          	add	a0,t4,a0
    1580:	08454503          	lbu	a0,132(a0)
    1584:	e80500e3          	beqz	a0,1404 <main+0x3a0>
    1588:	00d00e13          	li	t3,13
    158c:	e6ce6ce3          	bltu	t3,a2,1404 <main+0x3a0>
    1590:	00600e13          	li	t3,6
    1594:	03c7fe33          	remu	t3,a5,t3
    1598:	00500093          	li	ra,5
    159c:	e61e04e3          	beq	t3,ra,1404 <main+0x3a0>
    15a0:	fbf50513          	addi	a0,a0,-65
    15a4:	00351093          	slli	ra,a0,0x3
    15a8:	40a08533          	sub	a0,ra,a0
    15ac:	02412083          	lw	ra,36(sp)
    15b0:	00a08533          	add	a0,ra,a0
    15b4:	01412083          	lw	ra,20(sp)
    15b8:	00150533          	add	a0,a0,ra
    15bc:	0a854503          	lbu	a0,168(a0)
    15c0:	01000093          	li	ra,16
    15c4:	01c0d0b3          	srl	ra,ra,t3
    15c8:	00157533          	and	a0,a0,ra
    15cc:	e2050ce3          	beqz	a0,1404 <main+0x3a0>
    15d0:	01600093          	li	ra,22
    15d4:	0fd00513          	li	a0,253
    15d8:	02000e13          	li	t3,32
    15dc:	e41d94e3          	bne	s11,ra,1424 <main+0x3c0>
    15e0:	00700513          	li	a0,7
    15e4:	0e000e13          	li	t3,224
    15e8:	e3dff06f          	j	1424 <main+0x3c0>
    15ec:	1602d503          	lhu	a0,352(t0)
    15f0:	0027de13          	srli	t3,a5,0x2
    15f4:	41c48e33          	sub	t3,s1,t3
    15f8:	41c55533          	sra	a0,a0,t3
    15fc:	00157513          	andi	a0,a0,1
    1600:	e00502e3          	beqz	a0,1404 <main+0x3a0>
    1604:	0cf00513          	li	a0,207
    1608:	0fb00e13          	li	t3,251
    160c:	e19ff06f          	j	1424 <main+0x3c0>
    1610:	03900513          	li	a0,57
    1614:	0c900e13          	li	t3,201
    1618:	e0dff06f          	j	1424 <main+0x3c0>
    161c:	01c12083          	lw	ra,28(sp)
    1620:	03100513          	li	a0,49
    1624:	de1540e3          	blt	a0,ra,1404 <main+0x3a0>
    1628:	00800513          	li	a0,8
    162c:	08155263          	bge	a0,ra,16b0 <main+0x64c>
    1630:	02c12503          	lw	a0,44(sp)
    1634:	ffc55503          	lhu	a0,-4(a0)
    1638:	0ff57e13          	zext.b	t3,a0
    163c:	00855513          	srli	a0,a0,0x8
    1640:	de5ff06f          	j	1424 <main+0x3c0>
    1644:	0ff00513          	li	a0,255
    1648:	0e000e13          	li	t3,224
    164c:	dd9ff06f          	j	1424 <main+0x3c0>
    1650:	00070023          	sb	zero,0(a4)
    1654:	ffd00513          	li	a0,-3
    1658:	ea1ff06f          	j	14f8 <main+0x494>
    165c:	41f5d093          	srai	ra,a1,0x1f
    1660:	41fe5413          	srai	s0,t3,0x1f
    1664:	00112e23          	sw	ra,28(sp)
    1668:	01c44e33          	xor	t3,s0,t3
    166c:	05c12223          	sw	t3,68(sp)
    1670:	01c12e03          	lw	t3,28(sp)
    1674:	00b0c0b3          	xor	ra,ra,a1
    1678:	41c080b3          	sub	ra,ra,t3
    167c:	04412e03          	lw	t3,68(sp)
    1680:	408e0e33          	sub	t3,t3,s0
    1684:	01c080b3          	add	ra,ra,t3
    1688:	021dca63          	blt	s11,ra,16bc <main+0x658>
    168c:	07f00e13          	li	t3,127
    1690:	01c70023          	sb	t3,0(a4)
    1694:	00600e13          	li	t3,6
    1698:	01c700a3          	sb	t3,1(a4)
    169c:	00178793          	addi	a5,a5,1
    16a0:	00270713          	addi	a4,a4,2
    16a4:	00168693          	addi	a3,a3,1
    16a8:	d2f316e3          	bne	t1,a5,13d4 <main+0x370>
    16ac:	d91ff06f          	j	143c <main+0x3d8>
    16b0:	0ff00513          	li	a0,255
    16b4:	0ff00e13          	li	t3,255
    16b8:	d6dff06f          	j	1424 <main+0x3c0>
    16bc:	01f00e13          	li	t3,31
    16c0:	01c70023          	sb	t3,0(a4)
    16c4:	ff800e13          	li	t3,-8
    16c8:	fd1ff06f          	j	1698 <main+0x634>
    16cc:	00088813          	mv	a6,a7
    16d0:	02000b93          	li	s7,32
    16d4:	02000313          	li	t1,32
    16d8:	bc1ff06f          	j	1298 <main+0x234>
    16dc:	2f1d70e3          	bgeu	s10,a7,21bc <main+0x1158>
    16e0:	01500693          	li	a3,21
    16e4:	00088813          	mv	a6,a7
    16e8:	00dd9c63          	bne	s11,a3,1700 <main+0x69c>
    16ec:	05812583          	lw	a1,88(sp)
    16f0:	01000a93          	li	s5,16
    16f4:	2d000b93          	li	s7,720
    16f8:	00400313          	li	t1,4
    16fc:	bb5ff06f          	j	12b0 <main+0x24c>
    1700:	01000b93          	li	s7,16
    1704:	01000313          	li	t1,16
    1708:	b9b6f8e3          	bgeu	a3,s11,1298 <main+0x234>
    170c:	000016b7          	lui	a3,0x1
    1710:	80068593          	addi	a1,a3,-2048 # 800 <CUSTOM2+0x7a5>
    1714:	00bf86b3          	add	a3,t6,a1
    1718:	0000c637          	lui	a2,0xc
    171c:	08000a93          	li	s5,128
    1720:	01000b93          	li	s7,16
    1724:	04000313          	li	t1,64
    1728:	b8d67ae3          	bgeu	a2,a3,12bc <main+0x258>
    172c:	00400513          	li	a0,4
    1730:	688020ef          	jal	ra,3db8 <stop>
    1734:	000107b7          	lui	a5,0x10
    1738:	40d78b33          	sub	s6,a5,a3
    173c:	02412783          	lw	a5,36(sp)
    1740:	000a0613          	mv	a2,s4
    1744:	00800a37          	lui	s4,0x800
    1748:	1747ae83          	lw	t4,372(a5) # 10174 <game_runtime.c.4a3c6c43+0x88a0>
    174c:	17478993          	addi	s3,a5,372
    1750:	34048713          	addi	a4,s1,832
    1754:	000ec783          	lbu	a5,0(t4)
    1758:	01468a33          	add	s4,a3,s4
    175c:	40048493          	addi	s1,s1,1024
    1760:	00000293          	li	t0,0
    1764:	10000db7          	lui	s11,0x10000
    1768:	01000093          	li	ra,16
    176c:	81f00c93          	li	s9,-2017
    1770:	01900f93          	li	t6,25
    1774:	00d00913          	li	s2,13
    1778:	00060813          	mv	a6,a2
    177c:	000e0b93          	mv	s7,t3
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
    17b8:	f6db6ae3          	bltu	s6,a3,172c <main+0x6c8>
    17bc:	006a07b3          	add	a5,s4,t1
    17c0:	00578633          	add	a2,a5,t0
    17c4:	0147be33          	sltu	t3,a5,s4
    17c8:	00f637b3          	sltu	a5,a2,a5
    17cc:	01c787b3          	add	a5,a5,t3
    17d0:	f4079ee3          	bnez	a5,172c <main+0x6c8>
    17d4:	f4cdece3          	bltu	s11,a2,172c <main+0x6c8>
    17d8:	f0100793          	li	a5,-255
    17dc:	01428f33          	add	t5,t0,s4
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
    183c:	00135a93          	srli	s5,t1,0x1
    1840:	01cf06b3          	add	a3,t5,t3
    1844:	00000793          	li	a5,0
    1848:	01c12a23          	sw	t3,20(sp)
    184c:	01512c23          	sw	s5,24(sp)
    1850:	06c0006f          	j	18bc <main+0x858>
    1854:	02c7f833          	remu	a6,a5,a2
    1858:	070d6663          	bltu	s10,a6,18c4 <main+0x860>
    185c:	01ce8e33          	add	t3,t4,t3
    1860:	000e4e03          	lbu	t3,0(t3)
    1864:	fbfe0e13          	addi	t3,t3,-65
    1868:	0ffe7a93          	zext.b	s5,t3
    186c:	055fec63          	bltu	t6,s5,18c4 <main+0x860>
    1870:	04696a63          	bltu	s2,t1,18c4 <main+0x860>
    1874:	02412403          	lw	s0,36(sp)
    1878:	003e1a93          	slli	s5,t3,0x3
    187c:	41ca8e33          	sub	t3,s5,t3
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
    18b8:	02f88463          	beq	a7,a5,18e0 <main+0x87c>
    18bc:	02c7de33          	divu	t3,a5,a2
    18c0:	f8be6ae3          	bltu	t3,a1,1854 <main+0x7f0>
    18c4:	0f800813          	li	a6,248
    18c8:	01f00e13          	li	t3,31
    18cc:	01c68023          	sb	t3,0(a3)
    18d0:	010680a3          	sb	a6,1(a3)
    18d4:	00178793          	addi	a5,a5,1
    18d8:	00268693          	addi	a3,a3,2
    18dc:	fef890e3          	bne	a7,a5,18bc <main+0x858>
    18e0:	01412e03          	lw	t3,20(sp)
    18e4:	00130313          	addi	t1,t1,1
    18e8:	007e0e33          	add	t3,t3,t2
    18ec:	f41318e3          	bne	t1,ra,183c <main+0x7d8>
    18f0:	01c12803          	lw	a6,28(sp)
    18f4:	00028693          	mv	a3,t0
    18f8:	02070713          	addi	a4,a4,32
    18fc:	00498993          	addi	s3,s3,4
    1900:	04e48063          	beq	s1,a4,1940 <main+0x8dc>
    1904:	0009ae83          	lw	t4,0(s3)
    1908:	00068293          	mv	t0,a3
    190c:	00000593          	li	a1,0
    1910:	000ec783          	lbu	a5,0(t4)
    1914:	e6079ae3          	bnez	a5,1788 <main+0x724>
    1918:	e05b6ae3          	bltu	s6,t0,172c <main+0x6c8>
    191c:	00028693          	mv	a3,t0
    1920:	00000313          	li	t1,0
    1924:	00000393          	li	t2,0
    1928:	00000893          	li	a7,0
    192c:	eadff06f          	j	17d8 <main+0x774>
    1930:	00b00813          	li	a6,11
    1934:	02000b93          	li	s7,32
    1938:	02000313          	li	t1,32
    193c:	95dff06f          	j	1298 <main+0x234>
    1940:	ffff87b7          	lui	a5,0xffff8
    1944:	00378793          	addi	a5,a5,3 # ffff8003 <__freertos_irq_stack_top+0xfffdf973>
    1948:	00050593          	mv	a1,a0
    194c:	04f81723          	sh	a5,78(a6)
    1950:	06f81723          	sh	a5,110(a6)
    1954:	08f81723          	sh	a5,142(a6)
    1958:	0af81723          	sh	a5,174(a6)
    195c:	00080613          	mv	a2,a6
    1960:	00001537          	lui	a0,0x1
    1964:	000098b7          	lui	a7,0x9
    1968:	0000c7b7          	lui	a5,0xc
    196c:	011808b3          	add	a7,a6,a7
    1970:	00f807b3          	add	a5,a6,a5
    1974:	00c5a823          	sw	a2,16(a1)
    1978:	a0050813          	addi	a6,a0,-1536 # a00 <CUSTOM2+0x9a5>
    197c:	02000613          	li	a2,32
    1980:	50000693          	li	a3,1280
    1984:	2d000713          	li	a4,720
    1988:	84150513          	addi	a0,a0,-1983
    198c:	00c5aa23          	sw	a2,20(a1)
    1990:	0005a023          	sw	zero,0(a1)
    1994:	00d5a223          	sw	a3,4(a1)
    1998:	00e5a423          	sw	a4,8(a1)
    199c:	0105a623          	sw	a6,12(a1)
    19a0:	0095ac23          	sw	s1,24(a1)
    19a4:	0315a023          	sw	a7,32(a1)
    19a8:	02f5a223          	sw	a5,36(a1)
    19ac:	02a59623          	sh	a0,44(a1)
    19b0:	020587a3          	sb	zero,47(a1)
    19b4:	00850637          	lui	a2,0x850
    19b8:	03058593          	addi	a1,a1,48
    19bc:	000b9e63          	bnez	s7,19d8 <main+0x974>
    19c0:	00100e13          	li	t3,1
    19c4:	879ff06f          	j	123c <main+0x1d8>
    19c8:	ff800813          	li	a6,-8
    19cc:	04000b93          	li	s7,64
    19d0:	04000313          	li	t1,64
    19d4:	8c5ff06f          	j	1298 <main+0x234>
    19d8:	0ff0000f          	fence
    19dc:	0000500f          	.word	0x0000500f
    19e0:	0ff0000f          	fence
    19e4:	f81007b7          	lui	a5,0xf8100
    19e8:	00c7a603          	lw	a2,12(a5) # f810000c <__freertos_irq_stack_top+0xf80e797c>
    19ec:	00167613          	andi	a2,a2,1
    19f0:	70061463          	bnez	a2,20f8 <main+0x1094>
    19f4:	002005b7          	lui	a1,0x200
    19f8:	04b7a023          	sw	a1,64(a5)
    19fc:	003c2637          	lui	a2,0x3c2
    1a00:	04c7a223          	sw	a2,68(a5)
    1a04:	0ff0000f          	fence
    1a08:	00c7a603          	lw	a2,12(a5)
    1a0c:	00167613          	andi	a2,a2,1
    1a10:	6e061463          	bnez	a2,20f8 <main+0x1094>
    1a14:	0777ae23          	sw	s7,124(a5)
    1a18:	0ff0000f          	fence
    1a1c:	0007a883          	lw	a7,0(a5)
    1a20:	32474637          	lui	a2,0x32474
    1a24:	34560613          	addi	a2,a2,837 # 32474345 <__freertos_irq_stack_top+0x3245bcb5>
    1a28:	6cc89863          	bne	a7,a2,20f8 <main+0x1094>
    1a2c:	0047a883          	lw	a7,4(a5)
    1a30:	00050637          	lui	a2,0x50
    1a34:	6cc89263          	bne	a7,a2,20f8 <main+0x1094>
    1a38:	0087a603          	lw	a2,8(a5)
    1a3c:	01100893          	li	a7,17
    1a40:	01167613          	andi	a2,a2,17
    1a44:	6b161a63          	bne	a2,a7,20f8 <main+0x1094>
    1a48:	00c7a603          	lw	a2,12(a5)
    1a4c:	00267613          	andi	a2,a2,2
    1a50:	6a061463          	bnez	a2,20f8 <main+0x1094>
    1a54:	0177a823          	sw	s7,16(a5)
    1a58:	0007aa23          	sw	zero,20(a5)
    1a5c:	0207a223          	sw	zero,36(a5)
    1a60:	0407ac23          	sw	zero,88(a5)
    1a64:	0407ae23          	sw	zero,92(a5)
    1a68:	0607a423          	sw	zero,104(a5)
    1a6c:	0607a623          	sw	zero,108(a5)
    1a70:	00b7ac23          	sw	a1,24(a5)
    1a74:	0307a423          	sw	a6,40(a5)
    1a78:	04d7a823          	sw	a3,80(a5)
    1a7c:	04e7aa23          	sw	a4,84(a5)
    1a80:	0607a023          	sw	zero,96(a5)
    1a84:	0607a223          	sw	zero,100(a5)
    1a88:	00d7ae23          	sw	a3,28(a5)
    1a8c:	02e7a023          	sw	a4,32(a5)
    1a90:	02a7a623          	sw	a0,44(a5)
    1a94:	0607a823          	sw	zero,112(a5)
    1a98:	0ff00713          	li	a4,255
    1a9c:	06e7aa23          	sw	a4,116(a5)
    1aa0:	0607ac23          	sw	zero,120(a5)
    1aa4:	0ff0000f          	fence
    1aa8:	0377a823          	sw	s7,48(a5)
    1aac:	0ff0000f          	fence
    1ab0:	0347a783          	lw	a5,52(a5)
    1ab4:	f8100737          	lui	a4,0xf8100
    1ab8:	03872683          	lw	a3,56(a4) # f8100038 <__freertos_irq_stack_top+0xf80e79a8>
    1abc:	40f686b3          	sub	a3,a3,a5
    1ac0:	fe06cce3          	bltz	a3,1ab8 <main+0xa54>
    1ac4:	0ff0000f          	fence
    1ac8:	08472683          	lw	a3,132(a4)
    1acc:	08072703          	lw	a4,128(a4)
    1ad0:	6c069e63          	bnez	a3,21ac <main+0x1148>
    1ad4:	f81015b7          	lui	a1,0xf8101
    1ad8:	0005a703          	lw	a4,0(a1) # f8101000 <__freertos_irq_stack_top+0xf80e8970>
    1adc:	445357b7          	lui	a5,0x44535
    1ae0:	03178793          	addi	a5,a5,49 # 44535031 <__freertos_irq_stack_top+0x4451c9a1>
    1ae4:	00f70463          	beq	a4,a5,1aec <main+0xa88>
    1ae8:	66c0106f          	j	3154 <main+0x20f0>
    1aec:	0045a703          	lw	a4,4(a1)
    1af0:	000307b7          	lui	a5,0x30
    1af4:	00f70463          	beq	a4,a5,1afc <main+0xa98>
    1af8:	65c0106f          	j	3154 <main+0x20f0>
    1afc:	0085a783          	lw	a5,8(a1)
    1b00:	0097f793          	andi	a5,a5,9
    1b04:	00078463          	beqz	a5,1b0c <main+0xaa8>
    1b08:	64c0106f          	j	3154 <main+0x20f0>
    1b0c:	00c5a783          	lw	a5,12(a1)
    1b10:	0105a683          	lw	a3,16(a1)
    1b14:	00079463          	bnez	a5,1b1c <main+0xab8>
    1b18:	63c0106f          	j	3154 <main+0x20f0>
    1b1c:	00069463          	bnez	a3,1b24 <main+0xac0>
    1b20:	6340106f          	j	3154 <main+0x20f0>
    1b24:	00001837          	lui	a6,0x1
    1b28:	00179793          	slli	a5,a5,0x1
    1b2c:	a0080813          	addi	a6,a6,-1536 # a00 <CUSTOM2+0x9a5>
    1b30:	00f87463          	bgeu	a6,a5,1b38 <main+0xad4>
    1b34:	6200106f          	j	3154 <main+0x20f0>
    1b38:	fff68693          	addi	a3,a3,-1
    1b3c:	00269713          	slli	a4,a3,0x2
    1b40:	00d70533          	add	a0,a4,a3
    1b44:	01e6d613          	srli	a2,a3,0x1e
    1b48:	ffe006b7          	lui	a3,0xffe00
    1b4c:	00e53733          	sltu	a4,a0,a4
    1b50:	fff68693          	addi	a3,a3,-1 # ffdfffff <__freertos_irq_stack_top+0xffde796f>
    1b54:	00d786b3          	add	a3,a5,a3
    1b58:	00c70733          	add	a4,a4,a2
    1b5c:	00f6b7b3          	sltu	a5,a3,a5
    1b60:	00951613          	slli	a2,a0,0x9
    1b64:	00971713          	slli	a4,a4,0x9
    1b68:	01755513          	srli	a0,a0,0x17
    1b6c:	00e56733          	or	a4,a0,a4
    1b70:	00d606b3          	add	a3,a2,a3
    1b74:	40f007b3          	neg	a5,a5
    1b78:	00c6b633          	sltu	a2,a3,a2
    1b7c:	40e787b3          	sub	a5,a5,a4
    1b80:	00c78463          	beq	a5,a2,1b88 <main+0xb24>
    1b84:	5d00106f          	j	3154 <main+0x20f0>
    1b88:	ffc007b7          	lui	a5,0xffc00
    1b8c:	ffe78793          	addi	a5,a5,-2 # ffbffffe <__freertos_irq_stack_top+0xffbe796e>
    1b90:	00d7e463          	bltu	a5,a3,1b98 <main+0xb34>
    1b94:	5c00106f          	j	3154 <main+0x20f0>
    1b98:	002007b7          	lui	a5,0x200
    1b9c:	00f5aa23          	sw	a5,20(a1)
    1ba0:	004007b7          	lui	a5,0x400
    1ba4:	00f5ac23          	sw	a5,24(a1)
    1ba8:	0105ae23          	sw	a6,28(a1)
    1bac:	0205a023          	sw	zero,32(a1)
    1bb0:	0ff0000f          	fence
    1bb4:	00100793          	li	a5,1
    1bb8:	02f5a223          	sw	a5,36(a1)
    1bbc:	0ff0000f          	fence
    1bc0:	f8101737          	lui	a4,0xf8101
    1bc4:	00872783          	lw	a5,8(a4) # f8101008 <__freertos_irq_stack_top+0xf80e8978>
    1bc8:	0087f693          	andi	a3,a5,8
    1bcc:	fe069ce3          	bnez	a3,1bc4 <main+0xb60>
    1bd0:	0107f693          	andi	a3,a5,16
    1bd4:	00068463          	beqz	a3,1bdc <main+0xb78>
    1bd8:	5740106f          	j	314c <main+0x20e8>
    1bdc:	0017f793          	andi	a5,a5,1
    1be0:	fe0782e3          	beqz	a5,1bc4 <main+0xb60>
    1be4:	f81007b7          	lui	a5,0xf8100
    1be8:	00c7a703          	lw	a4,12(a5) # f810000c <__freertos_irq_stack_top+0xf80e797c>
    1bec:	00177713          	andi	a4,a4,1
    1bf0:	00070463          	beqz	a4,1bf8 <main+0xb94>
    1bf4:	5680106f          	j	315c <main+0x20f8>
    1bf8:	008006b7          	lui	a3,0x800
    1bfc:	04d7a423          	sw	a3,72(a5)
    1c00:	00890737          	lui	a4,0x890
    1c04:	04e7a623          	sw	a4,76(a5)
    1c08:	0ff0000f          	fence
    1c0c:	00c7a703          	lw	a4,12(a5)
    1c10:	00177713          	andi	a4,a4,1
    1c14:	00070463          	beqz	a4,1c1c <main+0xbb8>
    1c18:	5440106f          	j	315c <main+0x20f8>
    1c1c:	00700713          	li	a4,7
    1c20:	0ae7a423          	sw	a4,168(a5)
    1c24:	0ff0000f          	fence
    1c28:	0047a603          	lw	a2,4(a5)
    1c2c:	00050737          	lui	a4,0x50
    1c30:	00e60463          	beq	a2,a4,1c38 <main+0xbd4>
    1c34:	5280106f          	j	315c <main+0x20f8>
    1c38:	00c7a703          	lw	a4,12(a5)
    1c3c:	00177713          	andi	a4,a4,1
    1c40:	00070463          	beqz	a4,1c48 <main+0xbe4>
    1c44:	5180106f          	j	315c <main+0x20f8>
    1c48:	0cd7a823          	sw	a3,208(a5)
    1c4c:	00804737          	lui	a4,0x804
    1c50:	0ce7aa23          	sw	a4,212(a5)
    1c54:	04000713          	li	a4,64
    1c58:	0ce7ac23          	sw	a4,216(a5)
    1c5c:	0ff0000f          	fence
    1c60:	f81027b7          	lui	a5,0xf8102
    1c64:	00400713          	li	a4,4
    1c68:	02e7a223          	sw	a4,36(a5) # f8102024 <__freertos_irq_stack_top+0xf80e9994>
    1c6c:	00200713          	li	a4,2
    1c70:	02e7a423          	sw	a4,40(a5)
    1c74:	10000713          	li	a4,256
    1c78:	02e7a623          	sw	a4,44(a5)
    1c7c:	0ff0000f          	fence
    1c80:	00300713          	li	a4,3
    1c84:	02e7a023          	sw	a4,32(a5)
    1c88:	0ff0000f          	fence
    1c8c:	00100693          	li	a3,1
    1c90:	02d7aa23          	sw	a3,52(a5)
    1c94:	0ff0000f          	fence
    1c98:	f8b0c737          	lui	a4,0xf8b0c
    1c9c:	ff872483          	lw	s1,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3968>
    1ca0:	ff872703          	lw	a4,-8(a4)
    1ca4:	05012703          	lw	a4,80(sp)
    1ca8:	f81037b7          	lui	a5,0xf8103
    1cac:	0ef12023          	sw	a5,224(sp)
    1cb0:	0ee12223          	sw	a4,228(sp)
    1cb4:	0007a603          	lw	a2,0(a5) # f8103000 <__freertos_irq_stack_top+0xf80ea970>
    1cb8:	46524737          	lui	a4,0x46524
    1cbc:	14d70713          	addi	a4,a4,333 # 4652414d <__freertos_irq_stack_top+0x4650babd>
    1cc0:	00e60463          	beq	a2,a4,1cc8 <main+0xc64>
    1cc4:	4800106f          	j	3144 <main+0x20e0>
    1cc8:	0047a703          	lw	a4,4(a5)
    1ccc:	04e12223          	sw	a4,68(sp)
    1cd0:	00d70463          	beq	a4,a3,1cd8 <main+0xc74>
    1cd4:	4700106f          	j	3144 <main+0x20e0>
    1cd8:	0087a783          	lw	a5,8(a5)
    1cdc:	3047f793          	andi	a5,a5,772
    1ce0:	00078463          	beqz	a5,1ce8 <main+0xc84>
    1ce4:	4600106f          	j	3144 <main+0x20e0>
    1ce8:	000e17b7          	lui	a5,0xe1
    1cec:	0ef12a23          	sw	a5,244(sp)
    1cf0:	0e012423          	sw	zero,232(sp)
    1cf4:	0e012623          	sw	zero,236(sp)
    1cf8:	0e012823          	sw	zero,240(sp)
    1cfc:	0e012c23          	sw	zero,248(sp)
    1d00:	0e012e23          	sw	zero,252(sp)
    1d04:	f8b0c737          	lui	a4,0xf8b0c
    1d08:	ff872703          	lw	a4,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3968>
    1d0c:	00a007b7          	lui	a5,0xa00
    1d10:	46525737          	lui	a4,0x46525
    1d14:	d3770713          	addi	a4,a4,-713 # 46524d37 <__freertos_irq_stack_top+0x4650c6a7>
    1d18:	00e7a023          	sw	a4,0(a5) # a00000 <__freertos_irq_stack_top+0x9e7970>
    1d1c:	10000713          	li	a4,256
    1d20:	00e7a223          	sw	a4,4(a5)
    1d24:	00001737          	lui	a4,0x1
    1d28:	80070713          	addi	a4,a4,-2048 # 800 <CUSTOM2+0x7a5>
    1d2c:	00e7a423          	sw	a4,8(a5)
    1d30:	05012703          	lw	a4,80(sp)
    1d34:	0007a623          	sw	zero,12(a5)
    1d38:	00b00637          	lui	a2,0xb00
    1d3c:	00e7a823          	sw	a4,16(a5)
    1d40:	50000713          	li	a4,1280
    1d44:	00e7aa23          	sw	a4,20(a5)
    1d48:	2d000713          	li	a4,720
    1d4c:	00e7ac23          	sw	a4,24(a5)
    1d50:	f8101737          	lui	a4,0xf8101
    1d54:	06872683          	lw	a3,104(a4) # f8101068 <__freertos_irq_stack_top+0xf80e89d8>
    1d58:	00c00737          	lui	a4,0xc00
    1d5c:	00d7ae23          	sw	a3,28(a5)
    1d60:	494e57b7          	lui	a5,0x494e5
    1d64:	03578793          	addi	a5,a5,53 # 494e5035 <__freertos_irq_stack_top+0x494cc9a5>
    1d68:	00f72023          	sw	a5,0(a4) # c00000 <__freertos_irq_stack_top+0xbe7970>
    1d6c:	013537b7          	lui	a5,0x1353
    1d70:	83978793          	addi	a5,a5,-1991 # 1352839 <__freertos_irq_stack_top+0x133a1a9>
    1d74:	00f72223          	sw	a5,4(a4)
    1d78:	000107b7          	lui	a5,0x10
    1d7c:	00f72423          	sw	a5,8(a4)
    1d80:	00072623          	sw	zero,12(a4)
    1d84:	00072823          	sw	zero,16(a4)
    1d88:	03c00793          	li	a5,60
    1d8c:	00f72a23          	sw	a5,20(a4)
    1d90:	04c12703          	lw	a4,76(sp)
    1d94:	20000793          	li	a5,512
    1d98:	000046b7          	lui	a3,0x4
    1d9c:	22f72a23          	sw	a5,564(a4)
    1da0:	00000793          	li	a5,0
    1da4:	00279713          	slli	a4,a5,0x2
    1da8:	00c70733          	add	a4,a4,a2
    1dac:	00f72023          	sw	a5,0(a4)
    1db0:	00178793          	addi	a5,a5,1 # 10001 <game_runtime.c.4a3c6c43+0x872d>
    1db4:	fed798e3          	bne	a5,a3,1da4 <main+0xd40>
    1db8:	05012703          	lw	a4,80(sp)
    1dbc:	03c00793          	li	a5,60
    1dc0:	00200913          	li	s2,2
    1dc4:	02f757b3          	divu	a5,a4,a5
    1dc8:	02012623          	sw	zero,44(sp)
    1dcc:	02012023          	sw	zero,32(sp)
    1dd0:	00012e23          	sw	zero,28(sp)
    1dd4:	00012a23          	sw	zero,20(sp)
    1dd8:	00012c23          	sw	zero,24(sp)
    1ddc:	00000d13          	li	s10,0
    1de0:	02012a23          	sw	zero,52(sp)
    1de4:	02012c23          	sw	zero,56(sp)
    1de8:	00200a13          	li	s4,2
    1dec:	fff00b13          	li	s6,-1
    1df0:	00090993          	mv	s3,s2
    1df4:	06f12023          	sw	a5,96(sp)
    1df8:	83818793          	addi	a5,gp,-1992 # 5390 <records>
    1dfc:	06f12c23          	sw	a5,120(sp)
    1e00:	000097b7          	lui	a5,0x9
    1e04:	80078793          	addi	a5,a5,-2048 # 8800 <game_runtime.c.4a3c6c43+0xf2c>
    1e08:	04f12c23          	sw	a5,88(sp)
    1e0c:	000127b7          	lui	a5,0x12
    1e10:	04878793          	addi	a5,a5,72 # 12048 <game_runtime.c.4a3c6c43+0xa774>
    1e14:	08f12223          	sw	a5,132(sp)
    1e18:	0e010513          	addi	a0,sp,224
    1e1c:	7c1010ef          	jal	ra,3ddc <service_frame>
    1e20:	00100c13          	li	s8,1
    1e24:	f8102637          	lui	a2,0xf8102
    1e28:	f8b0c7b7          	lui	a5,0xf8b0c
    1e2c:	ff87aa83          	lw	s5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3968>
    1e30:	01862623          	sw	s8,12(a2) # f810200c <__freertos_irq_stack_top+0xf80e997c>
    1e34:	0ff0000f          	fence
    1e38:	409a87b3          	sub	a5,s5,s1
    1e3c:	00479713          	slli	a4,a5,0x4
    1e40:	40f706b3          	sub	a3,a4,a5
    1e44:	00d73733          	sltu	a4,a4,a3
    1e48:	01c7d793          	srli	a5,a5,0x1c
    1e4c:	40e787b3          	sub	a5,a5,a4
    1e50:	03412583          	lw	a1,52(sp)
    1e54:	00269713          	slli	a4,a3,0x2
    1e58:	00279793          	slli	a5,a5,0x2
    1e5c:	01e6d693          	srli	a3,a3,0x1e
    1e60:	00f6e7b3          	or	a5,a3,a5
    1e64:	03812683          	lw	a3,56(sp)
    1e68:	00b70cb3          	add	s9,a4,a1
    1e6c:	00ecb733          	sltu	a4,s9,a4
    1e70:	00d787b3          	add	a5,a5,a3
    1e74:	01062903          	lw	s2,16(a2)
    1e78:	00f704b3          	add	s1,a4,a5
    1e7c:	01462883          	lw	a7,20(a2)
    1e80:	05012403          	lw	s0,80(sp)
    1e84:	01862803          	lw	a6,24(a2)
    1e88:	01812783          	lw	a5,24(sp)
    1e8c:	00040613          	mv	a2,s0
    1e90:	00000693          	li	a3,0
    1e94:	0107e7b3          	or	a5,a5,a6
    1e98:	000c8513          	mv	a0,s9
    1e9c:	00048593          	mv	a1,s1
    1ea0:	011d6d33          	or	s10,s10,a7
    1ea4:	00f12c23          	sw	a5,24(sp)
    1ea8:	5f4020ef          	jal	ra,449c <__udivdi3>
    1eac:	00050b93          	mv	s7,a0
    1eb0:	00040613          	mv	a2,s0
    1eb4:	00000693          	li	a3,0
    1eb8:	000c8513          	mv	a0,s9
    1ebc:	00048593          	mv	a1,s1
    1ec0:	295020ef          	jal	ra,4954 <__umoddi3>
    1ec4:	02a12a23          	sw	a0,52(sp)
    1ec8:	02b12c23          	sw	a1,56(sp)
    1ecc:	017c6463          	bltu	s8,s7,1ed4 <main+0xe70>
    1ed0:	2680106f          	j	3138 <main+0x20d4>
    1ed4:	60000713          	li	a4,1536
    1ed8:	01097793          	andi	a5,s2,16
    1edc:	02e12823          	sw	a4,48(sp)
    1ee0:	00078663          	beqz	a5,1eec <main+0xe88>
    1ee4:	20000793          	li	a5,512
    1ee8:	02f12823          	sw	a5,48(sp)
    1eec:	00395713          	srli	a4,s2,0x3
    1ef0:	00295793          	srli	a5,s2,0x2
    1ef4:	00195693          	srli	a3,s2,0x1
    1ef8:	0016f693          	andi	a3,a3,1
    1efc:	00177713          	andi	a4,a4,1
    1f00:	0017f793          	andi	a5,a5,1
    1f04:	02c12c83          	lw	s9,44(sp)
    1f08:	06d12e23          	sw	a3,124(sp)
    1f0c:	40f707b3          	sub	a5,a4,a5
    1f10:	00197693          	andi	a3,s2,1
    1f14:	000d0493          	mv	s1,s10
    1f18:	08d12023          	sw	a3,128(sp)
    1f1c:	000b8d13          	mv	s10,s7
    1f20:	04f12a23          	sw	a5,84(sp)
    1f24:	000a8d93          	mv	s11,s5
    1f28:	03612e23          	sw	s6,60(sp)
    1f2c:	05412023          	sw	s4,64(sp)
    1f30:	0e010513          	addi	a0,sp,224
    1f34:	6a9010ef          	jal	ra,3ddc <service_frame>
    1f38:	000107b7          	lui	a5,0x10
    1f3c:	00fce463          	bltu	s9,a5,1f44 <main+0xee0>
    1f40:	1e80106f          	j	3128 <main+0x20c4>
    1f44:	004c8793          	addi	a5,s9,4
    1f48:	00c00737          	lui	a4,0xc00
    1f4c:	00479693          	slli	a3,a5,0x4
    1f50:	00468793          	addi	a5,a3,4 # 4004 <service_frame+0x228>
    1f54:	00d706b3          	add	a3,a4,a3
    1f58:	0196a023          	sw	s9,0(a3)
    1f5c:	00f70633          	add	a2,a4,a5
    1f60:	00478693          	addi	a3,a5,4 # 10004 <game_runtime.c.4a3c6c43+0x8730>
    1f64:	01262023          	sw	s2,0(a2)
    1f68:	00d706b3          	add	a3,a4,a3
    1f6c:	0096a023          	sw	s1,0(a3)
    1f70:	01812683          	lw	a3,24(sp)
    1f74:	00878793          	addi	a5,a5,8
    1f78:	00f707b3          	add	a5,a4,a5
    1f7c:	00d7a023          	sw	a3,0(a5)
    1f80:	0330000f          	fence	rw,rw
    1f84:	001c8c93          	addi	s9,s9,1
    1f88:	01972623          	sw	s9,12(a4) # c0000c <__freertos_irq_stack_top+0xbe797c>
    1f8c:	02812683          	lw	a3,40(sp)
    1f90:	f8b0c737          	lui	a4,0xf8b0c
    1f94:	ff872703          	lw	a4,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3968>
    1f98:	0086a783          	lw	a5,8(a3)
    1f9c:	0126a823          	sw	s2,16(a3)
    1fa0:	0426cc03          	lbu	s8,66(a3)
    1fa4:	00178793          	addi	a5,a5,1
    1fa8:	00f6a423          	sw	a5,8(a3)
    1fac:	1004f793          	andi	a5,s1,256
    1fb0:	00f12c23          	sw	a5,24(sp)
    1fb4:	00070413          	mv	s0,a4
    1fb8:	00078463          	beqz	a5,1fc0 <main+0xf5c>
    1fbc:	0a00106f          	j	305c <main+0x1ff8>
    1fc0:	0804f793          	andi	a5,s1,128
    1fc4:	00079463          	bnez	a5,1fcc <main+0xf68>
    1fc8:	0580106f          	j	3020 <main+0x1fbc>
    1fcc:	02812703          	lw	a4,40(sp)
    1fd0:	04374783          	lbu	a5,67(a4)
    1fd4:	00078463          	beqz	a5,1fdc <main+0xf78>
    1fd8:	0480106f          	j	3020 <main+0x1fbc>
    1fdc:	001c4793          	xori	a5,s8,1
    1fe0:	04f70123          	sb	a5,66(a4)
    1fe4:	00100793          	li	a5,1
    1fe8:	20fc1663          	bne	s8,a5,21f4 <main+0x1190>
    1fec:	02812703          	lw	a4,40(sp)
    1ff0:	08012683          	lw	a3,128(sp)
    1ff4:	02c72783          	lw	a5,44(a4)
    1ff8:	02f12623          	sw	a5,44(sp)
    1ffc:	03072783          	lw	a5,48(a4)
    2000:	04f12423          	sw	a5,72(sp)
    2004:	07c12783          	lw	a5,124(sp)
    2008:	40d78733          	sub	a4,a5,a3
    200c:	1cd79463          	bne	a5,a3,21d4 <main+0x1170>
    2010:	03012783          	lw	a5,48(sp)
    2014:	02f70733          	mul	a4,a4,a5
    2018:	02c12603          	lw	a2,44(sp)
    201c:	0003b6b7          	lui	a3,0x3b
    2020:	00c70733          	add	a4,a4,a2
    2024:	00e6d463          	bge	a3,a4,202c <main+0xfc8>
    2028:	0003b737          	lui	a4,0x3b
    202c:	000016b7          	lui	a3,0x1
    2030:	00d75463          	bge	a4,a3,2038 <main+0xfd4>
    2034:	00001737          	lui	a4,0x1
    2038:	05412683          	lw	a3,84(sp)
    203c:	02f687b3          	mul	a5,a3,a5
    2040:	02812683          	lw	a3,40(sp)
    2044:	02e6a623          	sw	a4,44(a3) # 102c <init+0x24>
    2048:	04812683          	lw	a3,72(sp)
    204c:	0002c737          	lui	a4,0x2c
    2050:	00d787b3          	add	a5,a5,a3
    2054:	00f75463          	bge	a4,a5,205c <main+0xff8>
    2058:	0002c7b7          	lui	a5,0x2c
    205c:	00001737          	lui	a4,0x1
    2060:	00e7d463          	bge	a5,a4,2068 <main+0x1004>
    2064:	000017b7          	lui	a5,0x1
    2068:	02812683          	lw	a3,40(sp)
    206c:	0386d703          	lhu	a4,56(a3)
    2070:	02f6a823          	sw	a5,48(a3)
    2074:	00070663          	beqz	a4,2080 <main+0x101c>
    2078:	fff70713          	addi	a4,a4,-1 # fff <CUSTOM2+0xfa4>
    207c:	02e69c23          	sh	a4,56(a3)
    2080:	0404f493          	andi	s1,s1,64
    2084:	260482e3          	beqz	s1,2ae8 <main+0x1a84>
    2088:	02812603          	lw	a2,40(sp)
    208c:	04164783          	lbu	a5,65(a2)
    2090:	24078ce3          	beqz	a5,2ae8 <main+0x1a84>
    2094:	fff78693          	addi	a3,a5,-1 # fff <CUSTOM2+0xfa4>
    2098:	04d600a3          	sb	a3,65(a2)
    209c:	07800693          	li	a3,120
    20a0:	03465783          	lhu	a5,52(a2)
    20a4:	03665703          	lhu	a4,54(a2)
    20a8:	01462883          	lw	a7,20(a2)
    20ac:	02d61c23          	sh	a3,56(a2)
    20b0:	00000813          	li	a6,0
    20b4:	00000613          	li	a2,0
    20b8:	00008337          	lui	t1,0x8
    20bc:	20f87ce3          	bgeu	a6,a5,2ad4 <main+0x1a70>
    20c0:	00005537          	lui	a0,0x5
    20c4:	006806b3          	add	a3,a6,t1
    20c8:	64450593          	addi	a1,a0,1604 # 5644 <game>
    20cc:	00169693          	slli	a3,a3,0x1
    20d0:	00d586b3          	add	a3,a1,a3
    20d4:	0006df03          	lhu	t5,0(a3)
    20d8:	64450513          	addi	a0,a0,1604
    20dc:	005f1593          	slli	a1,t5,0x5
    20e0:	00b505b3          	add	a1,a0,a1
    20e4:	01a5c503          	lbu	a0,26(a1)
    20e8:	00051463          	bnez	a0,20f0 <main+0x108c>
    20ec:	0780106f          	j	3164 <main+0x2100>
    20f0:	00180813          	addi	a6,a6,1
    20f4:	fc9ff06f          	j	20bc <main+0x1058>
    20f8:	00500513          	li	a0,5
    20fc:	4bd010ef          	jal	ra,3db8 <stop>
    2100:	001fd893          	srli	a7,t6,0x1
    2104:	01800513          	li	a0,24
    2108:	00188893          	addi	a7,a7,1 # 9001 <game_runtime.c.4a3c6c43+0x172d>
    210c:	00200093          	li	ra,2
    2110:	fff00e13          	li	t3,-1
    2114:	ff800493          	li	s1,-8
    2118:	00068593          	mv	a1,a3
    211c:	0206cc63          	bltz	a3,2154 <main+0x10f0>
    2120:	05f56063          	bltu	a0,t6,2160 <main+0x10fc>
    2124:	02b8ee63          	bltu	a7,a1,2160 <main+0x10fc>
    2128:	06b0d463          	bge	ra,a1,2190 <main+0x112c>
    212c:	07f00593          	li	a1,127
    2130:	00b70023          	sb	a1,0(a4)
    2134:	00600593          	li	a1,6
    2138:	00b700a3          	sb	a1,1(a4)
    213c:	00178793          	addi	a5,a5,1
    2140:	00270713          	addi	a4,a4,2
    2144:	00168693          	addi	a3,a3,1
    2148:	aef30a63          	beq	t1,a5,143c <main+0x3d8>
    214c:	00068593          	mv	a1,a3
    2150:	fc06d8e3          	bgez	a3,2120 <main+0x10bc>
    2154:	01000593          	li	a1,16
    2158:	40f585b3          	sub	a1,a1,a5
    215c:	fdf574e3          	bgeu	a0,t6,2124 <main+0x10c0>
    2160:	01f00593          	li	a1,31
    2164:	00b70023          	sb	a1,0(a4)
    2168:	009700a3          	sb	s1,1(a4)
    216c:	00178793          	addi	a5,a5,1
    2170:	00270713          	addi	a4,a4,2
    2174:	00168693          	addi	a3,a3,1
    2178:	fa6790e3          	bne	a5,t1,2118 <main+0x10b4>
    217c:	00160613          	addi	a2,a2,1
    2180:	015f0f33          	add	t5,t5,s5
    2184:	001f8f93          	addi	t6,t6,1
    2188:	9ecb9463          	bne	s7,a2,1370 <main+0x30c>
    218c:	ac0ff06f          	j	144c <main+0x3e8>
    2190:	01c70023          	sb	t3,0(a4)
    2194:	01c700a3          	sb	t3,1(a4)
    2198:	00178793          	addi	a5,a5,1
    219c:	00270713          	addi	a4,a4,2
    21a0:	00168693          	addi	a3,a3,1
    21a4:	f6f31ae3          	bne	t1,a5,2118 <main+0x10b4>
    21a8:	a94ff06f          	j	143c <main+0x3d8>
    21ac:	40e787b3          	sub	a5,a5,a4
    21b0:	9207c2e3          	bltz	a5,1ad4 <main+0xa70>
    21b4:	00100513          	li	a0,1
    21b8:	401010ef          	jal	ra,3db8 <stop>
    21bc:	00088813          	mv	a6,a7
    21c0:	28000593          	li	a1,640
    21c4:	02000a93          	li	s5,32
    21c8:	01400b93          	li	s7,20
    21cc:	00c00313          	li	t1,12
    21d0:	8e0ff06f          	j	12b0 <main+0x24c>
    21d4:	03012683          	lw	a3,48(sp)
    21d8:	05412603          	lw	a2,84(sp)
    21dc:	00068793          	mv	a5,a3
    21e0:	e2060ae3          	beqz	a2,2014 <main+0xfb0>
    21e4:	0b500793          	li	a5,181
    21e8:	02f687b3          	mul	a5,a3,a5
    21ec:	4087d793          	srai	a5,a5,0x8
    21f0:	e25ff06f          	j	2014 <main+0xfb0>
    21f4:	00000793          	li	a5,0
    21f8:	00000493          	li	s1,0
    21fc:	f8b0c6b7          	lui	a3,0xf8b0c
    2200:	ff86a703          	lw	a4,-8(a3) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3968>
    2204:	01412583          	lw	a1,20(sp)
    2208:	ff86a683          	lw	a3,-8(a3)
    220c:	40870733          	sub	a4,a4,s0
    2210:	00e58733          	add	a4,a1,a4
    2214:	00e12a23          	sw	a4,20(sp)
    2218:	01c12703          	lw	a4,28(sp)
    221c:	02812603          	lw	a2,40(sp)
    2220:	00970733          	add	a4,a4,s1
    2224:	00e12e23          	sw	a4,28(sp)
    2228:	02012703          	lw	a4,32(sp)
    222c:	04264603          	lbu	a2,66(a2)
    2230:	00f707b3          	add	a5,a4,a5
    2234:	02f12023          	sw	a5,32(sp)
    2238:	09860063          	beq	a2,s8,22b8 <main+0x1254>
    223c:	03c12b03          	lw	s6,60(sp)
    2240:	04012a03          	lw	s4,64(sp)
    2244:	03912623          	sw	s9,44(sp)
    2248:	04c12783          	lw	a5,76(sp)
    224c:	00068a93          	mv	s5,a3
    2250:	00012c23          	sw	zero,24(sp)
    2254:	2c07a023          	sw	zero,704(a5)
    2258:	00000d13          	li	s10,0
    225c:	02012a23          	sw	zero,52(sp)
    2260:	02012c23          	sw	zero,56(sp)
    2264:	0e010513          	addi	a0,sp,224
    2268:	375010ef          	jal	ra,3ddc <service_frame>
    226c:	02812783          	lw	a5,40(sp)
    2270:	00c7a783          	lw	a5,12(a5)
    2274:	03678463          	beq	a5,s6,229c <main+0x1238>
    2278:	0fc12783          	lw	a5,252(sp)
    227c:	00079863          	bnez	a5,228c <main+0x1228>
    2280:	0e812703          	lw	a4,232(sp)
    2284:	00100793          	li	a5,1
    2288:	04e7f263          	bgeu	a5,a4,22cc <main+0x1268>
    228c:	0e010513          	addi	a0,sp,224
    2290:	34d010ef          	jal	ra,3ddc <service_frame>
    2294:	000a8493          	mv	s1,s5
    2298:	b81ff06f          	j	1e18 <main+0xdb4>
    229c:	02812783          	lw	a5,40(sp)
    22a0:	0427c783          	lbu	a5,66(a5)
    22a4:	fd479ae3          	bne	a5,s4,2278 <main+0x1214>
    22a8:	02812783          	lw	a5,40(sp)
    22ac:	0437c783          	lbu	a5,67(a5)
    22b0:	fd3794e3          	bne	a5,s3,2278 <main+0x1214>
    22b4:	fd9ff06f          	j	228c <main+0x1228>
    22b8:	fffd0d13          	addi	s10,s10,-1
    22bc:	000d1463          	bnez	s10,22c4 <main+0x1260>
    22c0:	0e40106f          	j	33a4 <main+0x2340>
    22c4:	00000493          	li	s1,0
    22c8:	c69ff06f          	j	1f30 <main+0xecc>
    22cc:	0f012903          	lw	s2,240(sp)
    22d0:	07812783          	lw	a5,120(sp)
    22d4:	00197913          	andi	s2,s2,1
    22d8:	00891993          	slli	s3,s2,0x8
    22dc:	013787b3          	add	a5,a5,s3
    22e0:	0f212c23          	sw	s2,248(sp)
    22e4:	10078713          	addi	a4,a5,256
    22e8:	0007a023          	sw	zero,0(a5)
    22ec:	00478793          	addi	a5,a5,4
    22f0:	fef71ce3          	bne	a4,a5,22e8 <main+0x1284>
    22f4:	03000713          	li	a4,48
    22f8:	02e90733          	mul	a4,s2,a4
    22fc:	f8b0c7b7          	lui	a5,0xf8b0c
    2300:	ff87ac83          	lw	s9,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3968>
    2304:	04c12783          	lw	a5,76(sp)
    2308:	00e78733          	add	a4,a5,a4
    230c:	27072783          	lw	a5,624(a4)
    2310:	26872503          	lw	a0,616(a4)
    2314:	02f12e23          	sw	a5,60(sp)
    2318:	7a050a63          	beqz	a0,2acc <main+0x1a68>
    231c:	7a078863          	beqz	a5,2acc <main+0x1a68>
    2320:	02812603          	lw	a2,40(sp)
    2324:	00001737          	lui	a4,0x1
    2328:	83070713          	addi	a4,a4,-2000 # 830 <CUSTOM2+0x7d5>
    232c:	03465683          	lhu	a3,52(a2)
    2330:	02068693          	addi	a3,a3,32
    2334:	78d76c63          	bltu	a4,a3,2acc <main+0x1a68>
    2338:	03c65683          	lhu	a3,60(a2)
    233c:	00000713          	li	a4,0
    2340:	02068863          	beqz	a3,2370 <main+0x130c>
    2344:	00400737          	lui	a4,0x400
    2348:	1c070713          	addi	a4,a4,448 # 4001c0 <__freertos_irq_stack_top+0x3e7b30>
    234c:	00e7a023          	sw	a4,0(a5)
    2350:	00ff0737          	lui	a4,0xff0
    2354:	00170713          	addi	a4,a4,1 # ff0001 <__freertos_irq_stack_top+0xfd7971>
    2358:	00e7a223          	sw	a4,4(a5)
    235c:	ff000737          	lui	a4,0xff000
    2360:	00170713          	addi	a4,a4,1 # ff000001 <__freertos_irq_stack_top+0xfefe7971>
    2364:	00e7a623          	sw	a4,12(a5)
    2368:	04412703          	lw	a4,68(sp)
    236c:	0007a423          	sw	zero,8(a5)
    2370:	00015e37          	lui	t3,0x15
    2374:	00010fb7          	lui	t6,0x10
    2378:	644e0e13          	addi	t3,t3,1604 # 15644 <game_runtime.c.4a3c6c43+0xdd70>
    237c:	00000293          	li	t0,0
    2380:	00100b13          	li	s6,1
    2384:	3bf00a13          	li	s4,959
    2388:	2cf00493          	li	s1,719
    238c:	ffff8f93          	addi	t6,t6,-1 # ffff <game_runtime.c.4a3c6c43+0x872b>
    2390:	00ff00b7          	lui	ra,0xff0
    2394:	0a40006f          	j	2438 <main+0x13d4>
    2398:	4086d693          	srai	a3,a3,0x8
    239c:	00559313          	slli	t1,a1,0x5
    23a0:	00005637          	lui	a2,0x5
    23a4:	00650333          	add	t1,a0,t1
    23a8:	64460613          	addi	a2,a2,1604 # 5644 <game>
    23ac:	00835e83          	lhu	t4,8(t1) # 8008 <game_runtime.c.4a3c6c43+0x734>
    23b0:	01160633          	add	a2,a2,a7
    23b4:	00462603          	lw	a2,4(a2)
    23b8:	001edf13          	srli	t5,t4,0x1
    23bc:	41e686b3          	sub	a3,a3,t5
    23c0:	0c064663          	bltz	a2,248c <main+0x1428>
    23c4:	40865613          	srai	a2,a2,0x8
    23c8:	00de8eb3          	add	t4,t4,a3
    23cc:	07d05263          	blez	t4,2430 <main+0x13cc>
    23d0:	00a35303          	lhu	t1,10(t1)
    23d4:	00135e93          	srli	t4,t1,0x1
    23d8:	41d60633          	sub	a2,a2,t4
    23dc:	00c30333          	add	t1,t1,a2
    23e0:	04605863          	blez	t1,2430 <main+0x13cc>
    23e4:	04da4663          	blt	s4,a3,2430 <main+0x13cc>
    23e8:	04c4c463          	blt	s1,a2,2430 <main+0x13cc>
    23ec:	00005337          	lui	t1,0x5
    23f0:	64430313          	addi	t1,t1,1604 # 5644 <game>
    23f4:	011308b3          	add	a7,t1,a7
    23f8:	0108a303          	lw	t1,16(a7)
    23fc:	01f6f6b3          	and	a3,a3,t6
    2400:	00471893          	slli	a7,a4,0x4
    2404:	00b31313          	slli	t1,t1,0xb
    2408:	01061613          	slli	a2,a2,0x10
    240c:	011788b3          	add	a7,a5,a7
    2410:	01036833          	or	a6,t1,a6
    2414:	00c6e6b3          	or	a3,a3,a2
    2418:	0015e5b3          	or	a1,a1,ra
    241c:	00e8a423          	sw	a4,8(a7)
    2420:	00d8a023          	sw	a3,0(a7)
    2424:	00b8a223          	sw	a1,4(a7)
    2428:	0108a623          	sw	a6,12(a7)
    242c:	00170713          	addi	a4,a4,1
    2430:	00128293          	addi	t0,t0,1
    2434:	002e0e13          	addi	t3,t3,2
    2438:	02812683          	lw	a3,40(sp)
    243c:	0346d683          	lhu	a3,52(a3)
    2440:	06d2f263          	bgeu	t0,a3,24a4 <main+0x1440>
    2444:	000e5803          	lhu	a6,0(t3)
    2448:	000056b7          	lui	a3,0x5
    244c:	64468693          	addi	a3,a3,1604 # 5644 <game>
    2450:	00581893          	slli	a7,a6,0x5
    2454:	011686b3          	add	a3,a3,a7
    2458:	01a6c603          	lbu	a2,26(a3)
    245c:	05660063          	beq	a2,s6,249c <main+0x1438>
    2460:	01b6c583          	lbu	a1,27(a3)
    2464:	00258593          	addi	a1,a1,2
    2468:	000056b7          	lui	a3,0x5
    246c:	64468693          	addi	a3,a3,1604 # 5644 <game>
    2470:	011686b3          	add	a3,a3,a7
    2474:	0006a683          	lw	a3,0(a3)
    2478:	f206d0e3          	bgez	a3,2398 <main+0x1334>
    247c:	fff6c693          	not	a3,a3
    2480:	0086d693          	srli	a3,a3,0x8
    2484:	fff6c693          	not	a3,a3
    2488:	f15ff06f          	j	239c <main+0x1338>
    248c:	fff64613          	not	a2,a2
    2490:	00865613          	srli	a2,a2,0x8
    2494:	fff64613          	not	a2,a2
    2498:	f31ff06f          	j	23c8 <main+0x1364>
    249c:	00600593          	li	a1,6
    24a0:	fc9ff06f          	j	2468 <main+0x1404>
    24a4:	02812603          	lw	a2,40(sp)
    24a8:	04364683          	lbu	a3,67(a2)
    24ac:	08069663          	bnez	a3,2538 <main+0x14d4>
    24b0:	04664683          	lbu	a3,70(a2)
    24b4:	00069c63          	bnez	a3,24cc <main+0x1468>
    24b8:	03865683          	lhu	a3,56(a2)
    24bc:	00068863          	beqz	a3,24cc <main+0x1468>
    24c0:	00c62683          	lw	a3,12(a2)
    24c4:	0046f693          	andi	a3,a3,4
    24c8:	06069863          	bnez	a3,2538 <main+0x14d4>
    24cc:	02812683          	lw	a3,40(sp)
    24d0:	00471593          	slli	a1,a4,0x4
    24d4:	00b785b3          	add	a1,a5,a1
    24d8:	02c6a683          	lw	a3,44(a3)
    24dc:	4086d613          	srai	a2,a3,0x8
    24e0:	0006d863          	bgez	a3,24f0 <main+0x148c>
    24e4:	fff6c693          	not	a3,a3
    24e8:	0086d693          	srli	a3,a3,0x8
    24ec:	fff6c613          	not	a2,a3
    24f0:	02812683          	lw	a3,40(sp)
    24f4:	ff060613          	addi	a2,a2,-16
    24f8:	0306a683          	lw	a3,48(a3)
    24fc:	5c06c063          	bltz	a3,2abc <main+0x1a58>
    2500:	4086d693          	srai	a3,a3,0x8
    2504:	ff068693          	addi	a3,a3,-16
    2508:	01061613          	slli	a2,a2,0x10
    250c:	01069693          	slli	a3,a3,0x10
    2510:	01065613          	srli	a2,a2,0x10
    2514:	00c6e6b3          	or	a3,a3,a2
    2518:	00d5a023          	sw	a3,0(a1)
    251c:	00ff06b7          	lui	a3,0xff0
    2520:	00d5a223          	sw	a3,4(a1)
    2524:	ff0006b7          	lui	a3,0xff000
    2528:	00268693          	addi	a3,a3,2 # ff000002 <__freertos_irq_stack_top+0xfefe7972>
    252c:	00e5a423          	sw	a4,8(a1)
    2530:	00d5a623          	sw	a3,12(a1)
    2534:	00170713          	addi	a4,a4,1
    2538:	00ff08b7          	lui	a7,0xff0
    253c:	ff0005b7          	lui	a1,0xff000
    2540:	00471693          	slli	a3,a4,0x4
    2544:	00d786b3          	add	a3,a5,a3
    2548:	00358613          	addi	a2,a1,3 # ff000003 <__freertos_irq_stack_top+0xfefe7973>
    254c:	01588813          	addi	a6,a7,21 # ff0015 <__freertos_irq_stack_top+0xfd7985>
    2550:	3c000e13          	li	t3,960
    2554:	00e6a423          	sw	a4,8(a3)
    2558:	00c6a623          	sw	a2,12(a3)
    255c:	01c6a023          	sw	t3,0(a3)
    2560:	0106a223          	sw	a6,4(a3)
    2564:	00170713          	addi	a4,a4,1
    2568:	00000613          	li	a2,0
    256c:	01800f13          	li	t5,24
    2570:	00280eb7          	lui	t4,0x280
    2574:	00788893          	addi	a7,a7,7
    2578:	01058593          	addi	a1,a1,16
    257c:	02c0006f          	j	25a8 <main+0x1544>
    2580:	03e606b3          	mul	a3,a2,t5
    2584:	00b60e33          	add	t3,a2,a1
    2588:	00e32423          	sw	a4,8(t1)
    258c:	01132223          	sw	a7,4(t1)
    2590:	01c32623          	sw	t3,12(t1)
    2594:	00080713          	mv	a4,a6
    2598:	00160613          	addi	a2,a2,1
    259c:	3e868693          	addi	a3,a3,1000
    25a0:	01d6e6b3          	or	a3,a3,t4
    25a4:	00d32023          	sw	a3,0(t1)
    25a8:	02812683          	lw	a3,40(sp)
    25ac:	00170813          	addi	a6,a4,1
    25b0:	0406ce03          	lbu	t3,64(a3)
    25b4:	00471693          	slli	a3,a4,0x4
    25b8:	00f68333          	add	t1,a3,a5
    25bc:	fdc662e3          	bltu	a2,t3,2580 <main+0x151c>
    25c0:	00ff0eb7          	lui	t4,0xff0
    25c4:	ff000e37          	lui	t3,0xff000
    25c8:	00000593          	li	a1,0
    25cc:	01800f93          	li	t6,24
    25d0:	00500f37          	lui	t5,0x500
    25d4:	008e8e93          	addi	t4,t4,8 # ff0008 <__freertos_irq_stack_top+0xfd7978>
    25d8:	020e0e13          	addi	t3,t3,32 # ff000020 <__freertos_irq_stack_top+0xfefe7990>
    25dc:	0340006f          	j	2610 <main+0x15ac>
    25e0:	03f58633          	mul	a2,a1,t6
    25e4:	01c58333          	add	t1,a1,t3
    25e8:	00e8a423          	sw	a4,8(a7)
    25ec:	00481693          	slli	a3,a6,0x4
    25f0:	00080713          	mv	a4,a6
    25f4:	01d8a223          	sw	t4,4(a7)
    25f8:	0068a623          	sw	t1,12(a7)
    25fc:	00180813          	addi	a6,a6,1
    2600:	00158593          	addi	a1,a1,1
    2604:	3e860613          	addi	a2,a2,1000
    2608:	01e66633          	or	a2,a2,t5
    260c:	00c8a023          	sw	a2,0(a7)
    2610:	02812603          	lw	a2,40(sp)
    2614:	00d788b3          	add	a7,a5,a3
    2618:	04164603          	lbu	a2,65(a2)
    261c:	fcc5e2e3          	bltu	a1,a2,25e0 <main+0x157c>
    2620:	02812603          	lw	a2,40(sp)
    2624:	000f43b7          	lui	t2,0xf4
    2628:	000102b7          	lui	t0,0x10
    262c:	01862803          	lw	a6,24(a2)
    2630:	01462883          	lw	a7,20(a2)
    2634:	03c65583          	lhu	a1,60(a2)
    2638:	0d012623          	sw	a6,204(sp)
    263c:	01000837          	lui	a6,0x1000
    2640:	ff000637          	lui	a2,0xff000
    2644:	fd080813          	addi	a6,a6,-48 # ffffd0 <__freertos_irq_stack_top+0xfe7940>
    2648:	0d112423          	sw	a7,200(sp)
    264c:	0cb12823          	sw	a1,208(sp)
    2650:	0c810493          	addi	s1,sp,200
    2654:	008800b7          	lui	ra,0x880
    2658:	03060893          	addi	a7,a2,48 # ff000030 <__freertos_irq_stack_top+0xfefe79a0>
    265c:	01070833          	add	a6,a4,a6
    2660:	24038393          	addi	t2,t2,576 # f4240 <__freertos_irq_stack_top+0xdbbb0>
    2664:	00018bb7          	lui	s7,0x18
    2668:	fff28293          	addi	t0,t0,-1 # ffff <game_runtime.c.4a3c6c43+0x872b>
    266c:	00ff0b37          	lui	s6,0xff0
    2670:	00a00c13          	li	s8,10
    2674:	44800d93          	li	s11,1096
    2678:	04260313          	addi	t1,a2,66
    267c:	0004ae03          	lw	t3,0(s1)
    2680:	01088fb3          	add	t6,a7,a6
    2684:	00088a13          	mv	s4,a7
    2688:	027e7e33          	remu	t3,t3,t2
    268c:	3e800f13          	li	t5,1000
    2690:	6a0b8e93          	addi	t4,s7,1696 # 186a0 <__freertos_irq_stack_top+0x10>
    2694:	004f9593          	slli	a1,t6,0x4
    2698:	00f585b3          	add	a1,a1,a5
    269c:	001f6633          	or	a2,t5,ra
    26a0:	00c5a023          	sw	a2,0(a1)
    26a4:	01f5a423          	sw	t6,8(a1)
    26a8:	0145a623          	sw	s4,12(a1)
    26ac:	010f0f13          	addi	t5,t5,16 # 500010 <__freertos_irq_stack_top+0x4e7980>
    26b0:	001f8f93          	addi	t6,t6,1
    26b4:	001a0a13          	addi	s4,s4,1 # 800001 <__freertos_irq_stack_top+0x7e7971>
    26b8:	03de5633          	divu	a2,t3,t4
    26bc:	00960613          	addi	a2,a2,9
    26c0:	00567633          	and	a2,a2,t0
    26c4:	01666633          	or	a2,a2,s6
    26c8:	00c5a223          	sw	a2,4(a1)
    26cc:	03de7e33          	remu	t3,t3,t4
    26d0:	038edeb3          	divu	t4,t4,s8
    26d4:	fdbf10e3          	bne	t5,s11,2694 <main+0x1630>
    26d8:	00280637          	lui	a2,0x280
    26dc:	00688893          	addi	a7,a7,6
    26e0:	00448493          	addi	s1,s1,4
    26e4:	00c080b3          	add	ra,ra,a2
    26e8:	f8689ae3          	bne	a7,t1,267c <main+0x1618>
    26ec:	02812583          	lw	a1,40(sp)
    26f0:	01270493          	addi	s1,a4,18
    26f4:	0425c603          	lbu	a2,66(a1)
    26f8:	560610e3          	bnez	a2,3458 <main+0x23f4>
    26fc:	0435c583          	lbu	a1,67(a1)
    2700:	00100613          	li	a2,1
    2704:	50c58ce3          	beq	a1,a2,341c <main+0x23b8>
    2708:	00449713          	slli	a4,s1,0x4
    270c:	014006b7          	lui	a3,0x1400
    2710:	00e78733          	add	a4,a5,a4
    2714:	3e868693          	addi	a3,a3,1000 # 14003e8 <__freertos_irq_stack_top+0x13e7d58>
    2718:	00d72023          	sw	a3,0(a4)
    271c:	00ff06b7          	lui	a3,0xff0
    2720:	01668693          	addi	a3,a3,22 # ff0016 <__freertos_irq_stack_top+0xfd7986>
    2724:	00d72223          	sw	a3,4(a4)
    2728:	ff0006b7          	lui	a3,0xff000
    272c:	06168693          	addi	a3,a3,97 # ff000061 <__freertos_irq_stack_top+0xfefe79d1>
    2730:	00972423          	sw	s1,8(a4)
    2734:	00d72623          	sw	a3,12(a4)
    2738:	00148493          	addi	s1,s1,1
    273c:	3804c863          	bltz	s1,2acc <main+0x1a68>
    2740:	02812703          	lw	a4,40(sp)
    2744:	04c12583          	lw	a1,76(sp)
    2748:	03475683          	lhu	a3,52(a4)
    274c:	04475603          	lhu	a2,68(a4)
    2750:	01358733          	add	a4,a1,s3
    2754:	0ed72c23          	sw	a3,248(a4)
    2758:	0ec72e23          	sw	a2,252(a4)
    275c:	00001737          	lui	a4,0x1
    2760:	22d5aa23          	sw	a3,564(a1)
    2764:	87270713          	addi	a4,a4,-1934 # 872 <CUSTOM2+0x817>
    2768:	36974263          	blt	a4,s1,2acc <main+0x1a68>
    276c:	40970733          	sub	a4,a4,s1
    2770:	04100613          	li	a2,65
    2774:	34e67c63          	bgeu	a2,a4,2acc <main+0x1a68>
    2778:	00058713          	mv	a4,a1
    277c:	23872603          	lw	a2,568(a4)
    2780:	22872883          	lw	a7,552(a4)
    2784:	23c72703          	lw	a4,572(a4)
    2788:	22c5a803          	lw	a6,556(a1)
    278c:	2305a583          	lw	a1,560(a1)
    2790:	0ce12e23          	sw	a4,220(sp)
    2794:	02412703          	lw	a4,36(sp)
    2798:	0cd12a23          	sw	a3,212(sp)
    279c:	0cc12c23          	sw	a2,216(sp)
    27a0:	24470f13          	addi	t5,a4,580
    27a4:	00010737          	lui	a4,0x10
    27a8:	0d112423          	sw	a7,200(sp)
    27ac:	0d012623          	sw	a6,204(sp)
    27b0:	0cb12823          	sw	a1,208(sp)
    27b4:	0c810613          	addi	a2,sp,200
    27b8:	01a00693          	li	a3,26
    27bc:	3e800b13          	li	s6,1000
    27c0:	0ff00a13          	li	s4,255
    27c4:	fe0000b7          	lui	ra,0xfe000
    27c8:	00a00393          	li	t2,10
    27cc:	00900c13          	li	s8,9
    27d0:	fff70d93          	addi	s11,a4,-1 # ffff <game_runtime.c.4a3c6c43+0x872b>
    27d4:	02000313          	li	t1,32
    27d8:	000f2583          	lw	a1,0(t5)
    27dc:	00449813          	slli	a6,s1,0x4
    27e0:	00062883          	lw	a7,0(a2) # 280000 <__freertos_irq_stack_top+0x267970>
    27e4:	01078733          	add	a4,a5,a6
    27e8:	00148e33          	add	t3,s1,ra
    27ec:	00972423          	sw	s1,8(a4)
    27f0:	01671023          	sh	s6,0(a4)
    27f4:	00b71123          	sh	a1,2(a4)
    27f8:	00d71223          	sh	a3,4(a4)
    27fc:	01471323          	sh	s4,6(a4)
    2800:	01c72623          	sw	t3,12(a4)
    2804:	00148493          	addi	s1,s1,1
    2808:	0bc10713          	addi	a4,sp,188
    280c:	00000e93          	li	t4,0
    2810:	0278ffb3          	remu	t6,a7,t2
    2814:	00088e13          	mv	t3,a7
    2818:	00170713          	addi	a4,a4,1
    281c:	001e8e93          	addi	t4,t4,1
    2820:	fff70fa3          	sb	t6,-1(a4)
    2824:	0278d8b3          	divu	a7,a7,t2
    2828:	ffcc64e3          	bltu	s8,t3,2810 <main+0x17ac>
    282c:	01080713          	addi	a4,a6,16
    2830:	01658593          	addi	a1,a1,22
    2834:	00f70733          	add	a4,a4,a5
    2838:	000e8e13          	mv	t3,t4
    283c:	00048893          	mv	a7,s1
    2840:	3e800813          	li	a6,1000
    2844:	01059593          	slli	a1,a1,0x10
    2848:	fffe0e13          	addi	t3,t3,-1
    284c:	0bc10f93          	addi	t6,sp,188
    2850:	01cf8fb3          	add	t6,t6,t3
    2854:	000fcf83          	lbu	t6,0(t6)
    2858:	01b872b3          	and	t0,a6,s11
    285c:	00188bb3          	add	s7,a7,ra
    2860:	009f8f93          	addi	t6,t6,9
    2864:	00b2e2b3          	or	t0,t0,a1
    2868:	01080813          	addi	a6,a6,16
    286c:	01172423          	sw	a7,8(a4)
    2870:	00572023          	sw	t0,0(a4)
    2874:	01f71223          	sh	t6,4(a4)
    2878:	01471323          	sh	s4,6(a4)
    287c:	01772623          	sw	s7,12(a4)
    2880:	01081813          	slli	a6,a6,0x10
    2884:	00188893          	addi	a7,a7,1
    2888:	01085813          	srli	a6,a6,0x10
    288c:	01070713          	addi	a4,a4,16
    2890:	fa0e1ce3          	bnez	t3,2848 <main+0x17e4>
    2894:	00168693          	addi	a3,a3,1
    2898:	01069693          	slli	a3,a3,0x10
    289c:	0106d693          	srli	a3,a3,0x10
    28a0:	01d484b3          	add	s1,s1,t4
    28a4:	004f0f13          	addi	t5,t5,4
    28a8:	00460613          	addi	a2,a2,4
    28ac:	f26696e3          	bne	a3,t1,27d8 <main+0x1774>
    28b0:	2004ce63          	bltz	s1,2acc <main+0x1a68>
    28b4:	03000713          	li	a4,48
    28b8:	02e90733          	mul	a4,s2,a4
    28bc:	f8b0c5b7          	lui	a1,0xf8b0c
    28c0:	ff85a683          	lw	a3,-8(a1) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3968>
    28c4:	04c12883          	lw	a7,76(sp)
    28c8:	41968833          	sub	a6,a3,s9
    28cc:	01388633          	add	a2,a7,s3
    28d0:	00062c23          	sw	zero,24(a2)
    28d4:	11062023          	sw	a6,256(a2)
    28d8:	00e88733          	add	a4,a7,a4
    28dc:	26972a23          	sw	s1,628(a4)
    28e0:	ff85ac03          	lw	s8,-8(a1)
    28e4:	28072023          	sw	zero,640(a4)
    28e8:	26c72d83          	lw	s11,620(a4)
    28ec:	40dc06b3          	sub	a3,s8,a3
    28f0:	10d62223          	sw	a3,260(a2)
    28f4:	27872e83          	lw	t4,632(a4)
    28f8:	27c72083          	lw	ra,636(a4)
    28fc:	36048ee3          	beqz	s1,3478 <main+0x2414>
    2900:	380e80e3          	beqz	t4,3480 <main+0x241c>
    2904:	36008ee3          	beqz	ra,3480 <main+0x241c>
    2908:	00001737          	lui	a4,0x1
    290c:	87270713          	addi	a4,a4,-1934 # 872 <CUSTOM2+0x817>
    2910:	369768e3          	bltu	a4,s1,3480 <main+0x241c>
    2914:	f8108737          	lui	a4,0xf8108
    2918:	f8108f37          	lui	t5,0xf8108
    291c:	3c070713          	addi	a4,a4,960 # f81083c0 <__freertos_irq_stack_top+0xf80efd30>
    2920:	000f2023          	sw	zero,0(t5) # f8108000 <__freertos_irq_stack_top+0xf80ef970>
    2924:	004f0f13          	addi	t5,t5,4
    2928:	feef1ce3          	bne	t5,a4,2920 <main+0x18bc>
    292c:	00000a13          	li	s4,0
    2930:	00000393          	li	t2,0
    2934:	000e1737          	lui	a4,0xe1
    2938:	00000813          	li	a6,0
    293c:	00000293          	li	t0,0
    2940:	00000e13          	li	t3,0
    2944:	00100f93          	li	t6,1
    2948:	03512823          	sw	s5,48(sp)
    294c:	05d12023          	sw	t4,64(sp)
    2950:	4e938ee3          	beq	t2,s1,364c <main+0x25e8>
    2954:	00038863          	beqz	t2,2964 <main+0x1900>
    2958:	0087a603          	lw	a2,8(a5)
    295c:	ff87a683          	lw	a3,-8(a5)
    2960:	32d660e3          	bltu	a2,a3,3480 <main+0x241c>
    2964:	0047d683          	lhu	a3,4(a5)
    2968:	31b6fce3          	bgeu	a3,s11,3480 <main+0x241c>
    296c:	0077ce83          	lbu	t4,7(a5)
    2970:	31dfe8e3          	bltu	t6,t4,3480 <main+0x241c>
    2974:	00569593          	slli	a1,a3,0x5
    2978:	01f00613          	li	a2,31
    297c:	00b505b3          	add	a1,a0,a1
    2980:	30d664e3          	bltu	a2,a3,3488 <main+0x2424>
    2984:	00df96b3          	sll	a3,t6,a3
    2988:	0146f633          	and	a2,a3,s4
    298c:	300600e3          	beqz	a2,348c <main+0x2428>
    2990:	0085d303          	lhu	t1,8(a1)
    2994:	00a5d603          	lhu	a2,10(a1)
    2998:	00079683          	lh	a3,0(a5)
    299c:	00279883          	lh	a7,2(a5)
    29a0:	00068b13          	mv	s6,a3
    29a4:	0006d463          	bgez	a3,29ac <main+0x1948>
    29a8:	00000b13          	li	s6,0
    29ac:	00d306b3          	add	a3,t1,a3
    29b0:	50000313          	li	t1,1280
    29b4:	00d35463          	bge	t1,a3,29bc <main+0x1958>
    29b8:	50000693          	li	a3,1280
    29bc:	32db56e3          	bge	s6,a3,34e8 <main+0x2484>
    29c0:	00088a93          	mv	s5,a7
    29c4:	0008d463          	bgez	a7,29cc <main+0x1968>
    29c8:	00000a93          	li	s5,0
    29cc:	01160633          	add	a2,a2,a7
    29d0:	2d000893          	li	a7,720
    29d4:	00c8d463          	bge	a7,a2,29dc <main+0x1978>
    29d8:	2d000613          	li	a2,720
    29dc:	30cad6e3          	bge	s5,a2,34e8 <main+0x2484>
    29e0:	41560bb3          	sub	s7,a2,s5
    29e4:	41668333          	sub	t1,a3,s6
    29e8:	037308b3          	mul	a7,t1,s7
    29ec:	03731333          	mulh	t1,t1,s7
    29f0:	011708b3          	add	a7,a4,a7
    29f4:	00e8bbb3          	sltu	s7,a7,a4
    29f8:	00088713          	mv	a4,a7
    29fc:	00680333          	add	t1,a6,t1
    2a00:	006b8833          	add	a6,s7,t1
    2a04:	440e80e3          	beqz	t4,3644 <main+0x25e0>
    2a08:	0067c883          	lbu	a7,6(a5)
    2a0c:	00e5c583          	lbu	a1,14(a1)
    2a10:	0025f593          	andi	a1,a1,2
    2a14:	00058463          	beqz	a1,2a1c <main+0x19b8>
    2a18:	2c0888e3          	beqz	a7,34e8 <main+0x2484>
    2a1c:	006ad593          	srli	a1,s5,0x6
    2a20:	006b5b13          	srli	s6,s6,0x6
    2a24:	fff68693          	addi	a3,a3,-1
    2a28:	fff60613          	addi	a2,a2,-1
    2a2c:	0066d693          	srli	a3,a3,0x6
    2a30:	00665613          	srli	a2,a2,0x6
    2a34:	40bf8333          	sub	t1,t6,a1
    2a38:	416f88b3          	sub	a7,t6,s6
    2a3c:	00c30bb3          	add	s7,t1,a2
    2a40:	00d888b3          	add	a7,a7,a3
    2a44:	03788eb3          	mul	t4,a7,s7
    2a48:	01061313          	slli	t1,a2,0x10
    2a4c:	00b36333          	or	t1,t1,a1
    2a50:	01069a93          	slli	s5,a3,0x10
    2a54:	016aeab3          	or	s5,s5,s6
    2a58:	006f2223          	sw	t1,4(t5)
    2a5c:	015f2023          	sw	s5,0(t5)
    2a60:	0378b8b3          	mulhu	a7,a7,s7
    2a64:	01d28333          	add	t1,t0,t4
    2a68:	00533ab3          	sltu	s5,t1,t0
    2a6c:	00030293          	mv	t0,t1
    2a70:	011e08b3          	add	a7,t3,a7
    2a74:	011a8e33          	add	t3,s5,a7
    2a78:	280e18e3          	bnez	t3,3508 <main+0x24a4>
    2a7c:	000088b7          	lui	a7,0x8
    2a80:	2868e4e3          	bltu	a7,t1,3508 <main+0x24a4>
    2a84:	26b666e3          	bltu	a2,a1,34f0 <main+0x248c>
    2a88:	05000893          	li	a7,80
    2a8c:	031588b3          	mul	a7,a1,a7
    2a90:	f8108337          	lui	t1,0xf8108
    2a94:	000b0e93          	mv	t4,s6
    2a98:	006888b3          	add	a7,a7,t1
    2a9c:	27d6e2e3          	bltu	a3,t4,3500 <main+0x249c>
    2aa0:	002e9313          	slli	t1,t4,0x2
    2aa4:	01130333          	add	t1,t1,a7
    2aa8:	00032a83          	lw	s5,0(t1) # f8108000 <__freertos_irq_stack_top+0xf80ef970>
    2aac:	001e8e93          	addi	t4,t4,1
    2ab0:	001a8a93          	addi	s5,s5,1
    2ab4:	01532023          	sw	s5,0(t1)
    2ab8:	fe5ff06f          	j	2a9c <main+0x1a38>
    2abc:	fff6c693          	not	a3,a3
    2ac0:	0086d693          	srli	a3,a3,0x8
    2ac4:	fff6c693          	not	a3,a3
    2ac8:	a3dff06f          	j	2504 <main+0x14a0>
    2acc:	00d00513          	li	a0,13
    2ad0:	2e8010ef          	jal	ra,3db8 <stop>
    2ad4:	00060a63          	beqz	a2,2ae8 <main+0x1a84>
    2ad8:	02812683          	lw	a3,40(sp)
    2adc:	02e69b23          	sh	a4,54(a3)
    2ae0:	0116aa23          	sw	a7,20(a3)
    2ae4:	02f69a23          	sh	a5,52(a3)
    2ae8:	02812683          	lw	a3,40(sp)
    2aec:	f8b0c737          	lui	a4,0xf8b0c
    2af0:	ff872483          	lw	s1,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3968>
    2af4:	03e6d783          	lhu	a5,62(a3)
    2af8:	00c6aa03          	lw	s4,12(a3)
    2afc:	0446da83          	lhu	s5,68(a3)
    2b00:	6c078a63          	beqz	a5,31d4 <main+0x2170>
    2b04:	fff78793          	addi	a5,a5,-1
    2b08:	01079793          	slli	a5,a5,0x10
    2b0c:	0107d793          	srli	a5,a5,0x10
    2b10:	02f69f23          	sh	a5,62(a3)
    2b14:	00079663          	bnez	a5,2b20 <main+0x1abc>
    2b18:	02800793          	li	a5,40
    2b1c:	02f69e23          	sh	a5,60(a3)
    2b20:	02812683          	lw	a3,40(sp)
    2b24:	02097713          	andi	a4,s2,32
    2b28:	03a6d783          	lhu	a5,58(a3)
    2b2c:	46078263          	beqz	a5,2f90 <main+0x1f2c>
    2b30:	fff78793          	addi	a5,a5,-1
    2b34:	01079793          	slli	a5,a5,0x10
    2b38:	0107d793          	srli	a5,a5,0x10
    2b3c:	02f69d23          	sh	a5,58(a3)
    2b40:	00070463          	beqz	a4,2b48 <main+0x1ae4>
    2b44:	44078863          	beqz	a5,2f94 <main+0x1f30>
    2b48:	02812683          	lw	a3,40(sp)
    2b4c:	f8b0c7b7          	lui	a5,0xf8b0c
    2b50:	ff87a703          	lw	a4,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3968>
    2b54:	ff87aa83          	lw	s5,-8(a5)
    2b58:	02c6a783          	lw	a5,44(a3)
    2b5c:	0386da03          	lhu	s4,56(a3)
    2b60:	03c6d883          	lhu	a7,60(a3)
    2b64:	06f12623          	sw	a5,108(sp)
    2b68:	0306a783          	lw	a5,48(a3)
    2b6c:	0146a803          	lw	a6,20(a3)
    2b70:	0346db03          	lhu	s6,52(a3)
    2b74:	06f12823          	sw	a5,112(sp)
    2b78:	0466c783          	lbu	a5,70(a3)
    2b7c:	0366d283          	lhu	t0,54(a3)
    2b80:	409704b3          	sub	s1,a4,s1
    2b84:	00000e93          	li	t4,0
    2b88:	00000e13          	li	t3,0
    2b8c:	00000f13          	li	t5,0
    2b90:	00000613          	li	a2,0
    2b94:	09912c23          	sw	s9,152(sp)
    2b98:	09212e23          	sw	s2,156(sp)
    2b9c:	0b512023          	sw	s5,160(sp)
    2ba0:	000a0313          	mv	t1,s4
    2ba4:	0a912223          	sw	s1,164(sp)
    2ba8:	06f12a23          	sw	a5,116(sp)
    2bac:	00000b93          	li	s7,0
    2bb0:	00008fb7          	lui	t6,0x8
    2bb4:	000403b7          	lui	t2,0x40
    2bb8:	09b12423          	sw	s11,136(sp)
    2bbc:	09a12623          	sw	s10,140(sp)
    2bc0:	09812823          	sw	s8,144(sp)
    2bc4:	09312a23          	sw	s3,148(sp)
    2bc8:	00088c93          	mv	s9,a7
    2bcc:	000f0913          	mv	s2,t5
    2bd0:	00080a93          	mv	s5,a6
    2bd4:	000e8a13          	mv	s4,t4
    2bd8:	000e0493          	mv	s1,t3
    2bdc:	04c12e23          	sw	a2,92(sp)
    2be0:	316a7263          	bgeu	s4,s6,2ee4 <main+0x1e80>
    2be4:	00005737          	lui	a4,0x5
    2be8:	01fa07b3          	add	a5,s4,t6
    2bec:	64470693          	addi	a3,a4,1604 # 5644 <game>
    2bf0:	00179793          	slli	a5,a5,0x1
    2bf4:	00f687b3          	add	a5,a3,a5
    2bf8:	0007d783          	lhu	a5,0(a5)
    2bfc:	00100693          	li	a3,1
    2c00:	00579d13          	slli	s10,a5,0x5
    2c04:	06f12223          	sw	a5,100(sp)
    2c08:	64470793          	addi	a5,a4,1604
    2c0c:	01a787b3          	add	a5,a5,s10
    2c10:	01c7c703          	lbu	a4,28(a5)
    2c14:	0007a503          	lw	a0,0(a5)
    2c18:	0047a583          	lw	a1,4(a5)
    2c1c:	06e12423          	sw	a4,104(sp)
    2c20:	34d70463          	beq	a4,a3,2f68 <main+0x1f04>
    2c24:	000057b7          	lui	a5,0x5
    2c28:	64478793          	addi	a5,a5,1604 # 5644 <game>
    2c2c:	01a787b3          	add	a5,a5,s10
    2c30:	0167d703          	lhu	a4,22(a5)
    2c34:	0087ac03          	lw	s8,8(a5)
    2c38:	00c7a983          	lw	s3,12(a5)
    2c3c:	01a7c683          	lbu	a3,26(a5)
    2c40:	01850c33          	add	s8,a0,s8
    2c44:	013589b3          	add	s3,a1,s3
    2c48:	00170713          	addi	a4,a4,1
    2c4c:	0187a023          	sw	s8,0(a5)
    2c50:	0137a223          	sw	s3,4(a5)
    2c54:	00e79b23          	sh	a4,22(a5)
    2c58:	000027b7          	lui	a5,0x2
    2c5c:	00fc0db3          	add	s11,s8,a5
    2c60:	10069a63          	bnez	a3,2d74 <main+0x1d10>
    2c64:	04812803          	lw	a6,72(sp)
    2c68:	07012683          	lw	a3,112(sp)
    2c6c:	06c12603          	lw	a2,108(sp)
    2c70:	410585b3          	sub	a1,a1,a6
    2c74:	02c12803          	lw	a6,44(sp)
    2c78:	80078793          	addi	a5,a5,-2048 # 1800 <main+0x79c>
    2c7c:	70000713          	li	a4,1792
    2c80:	40d986b3          	sub	a3,s3,a3
    2c84:	40cc0633          	sub	a2,s8,a2
    2c88:	41050533          	sub	a0,a0,a6
    2c8c:	0a612623          	sw	t1,172(sp)
    2c90:	0a512423          	sw	t0,168(sp)
    2c94:	2bd000ef          	jal	ra,3750 <game_sweep>
    2c98:	00157713          	andi	a4,a0,1
    2c9c:	0a812283          	lw	t0,168(sp)
    2ca0:	0ac12303          	lw	t1,172(sp)
    2ca4:	00050793          	mv	a5,a0
    2ca8:	00008fb7          	lui	t6,0x8
    2cac:	000403b7          	lui	t2,0x40
    2cb0:	70070863          	beqz	a4,33c0 <main+0x235c>
    2cb4:	70031663          	bnez	t1,33c0 <main+0x235c>
    2cb8:	07412703          	lw	a4,116(sp)
    2cbc:	70071263          	bnez	a4,33c0 <main+0x235c>
    2cc0:	02812683          	lw	a3,40(sp)
    2cc4:	0406c783          	lbu	a5,64(a3)
    2cc8:	0246a703          	lw	a4,36(a3)
    2ccc:	fff78793          	addi	a5,a5,-1
    2cd0:	00170713          	addi	a4,a4,1
    2cd4:	0ff7f793          	zext.b	a5,a5
    2cd8:	02e6a223          	sw	a4,36(a3)
    2cdc:	04f68023          	sb	a5,64(a3)
    2ce0:	6c079e63          	bnez	a5,33bc <main+0x2358>
    2ce4:	00100793          	li	a5,1
    2ce8:	04f681a3          	sb	a5,67(a3)
    2cec:	00100913          	li	s2,1
    2cf0:	07800313          	li	t1,120
    2cf4:	fffb0b13          	addi	s6,s6,-1 # feffff <__freertos_irq_stack_top+0xfd796f>
    2cf8:	010b1b13          	slli	s6,s6,0x10
    2cfc:	010b5b13          	srli	s6,s6,0x10
    2d00:	000055b7          	lui	a1,0x5
    2d04:	01fb07b3          	add	a5,s6,t6
    2d08:	64458713          	addi	a4,a1,1604 # 5644 <game>
    2d0c:	00179793          	slli	a5,a5,0x1
    2d10:	00f707b3          	add	a5,a4,a5
    2d14:	0007d603          	lhu	a2,0(a5)
    2d18:	05812783          	lw	a5,88(sp)
    2d1c:	64458513          	addi	a0,a1,1604
    2d20:	64458593          	addi	a1,a1,1604
    2d24:	00f28733          	add	a4,t0,a5
    2d28:	01fa07b3          	add	a5,s4,t6
    2d2c:	00179793          	slli	a5,a5,0x1
    2d30:	00f507b3          	add	a5,a0,a5
    2d34:	00c79023          	sh	a2,0(a5)
    2d38:	06412783          	lw	a5,100(sp)
    2d3c:	00171713          	slli	a4,a4,0x1
    2d40:	00561693          	slli	a3,a2,0x5
    2d44:	00128293          	addi	t0,t0,1
    2d48:	00e58733          	add	a4,a1,a4
    2d4c:	00d506b3          	add	a3,a0,a3
    2d50:	01a50d33          	add	s10,a0,s10
    2d54:	00f71023          	sh	a5,0(a4)
    2d58:	01029293          	slli	t0,t0,0x10
    2d5c:	00100793          	li	a5,1
    2d60:	01469c23          	sh	s4,24(a3)
    2d64:	000d0f23          	sb	zero,30(s10)
    2d68:	0102d293          	srli	t0,t0,0x10
    2d6c:	04f12e23          	sw	a5,92(sp)
    2d70:	e71ff06f          	j	2be0 <main+0x1b7c>
    2d74:	080c8063          	beqz	s9,2df4 <main+0x1d90>
    2d78:	00002737          	lui	a4,0x2
    2d7c:	ffffa837          	lui	a6,0xffffa
    2d80:	fffe28b7          	lui	a7,0xfffe2
    2d84:	f0070793          	addi	a5,a4,-256 # 1f00 <main+0xe9c>
    2d88:	00078713          	mv	a4,a5
    2d8c:	010986b3          	add	a3,s3,a6
    2d90:	011c0633          	add	a2,s8,a7
    2d94:	010585b3          	add	a1,a1,a6
    2d98:	01150533          	add	a0,a0,a7
    2d9c:	0a612623          	sw	t1,172(sp)
    2da0:	0a512423          	sw	t0,168(sp)
    2da4:	1ad000ef          	jal	ra,3750 <game_sweep>
    2da8:	0a812283          	lw	t0,168(sp)
    2dac:	0ac12303          	lw	t1,172(sp)
    2db0:	00008fb7          	lui	t6,0x8
    2db4:	000403b7          	lui	t2,0x40
    2db8:	0a051063          	bnez	a0,2e58 <main+0x1df4>
    2dbc:	05b3fc63          	bgeu	t2,s11,2e14 <main+0x1db0>
    2dc0:	000107b7          	lui	a5,0x10
    2dc4:	00fc07b3          	add	a5,s8,a5
    2dc8:	0005c737          	lui	a4,0x5c
    2dcc:	00f76663          	bltu	a4,a5,2dd8 <main+0x1d74>
    2dd0:	ffff07b7          	lui	a5,0xffff0
    2dd4:	0af9d863          	bge	s3,a5,2e84 <main+0x1e20>
    2dd8:	000057b7          	lui	a5,0x5
    2ddc:	64478793          	addi	a5,a5,1604 # 5644 <game>
    2de0:	01a78733          	add	a4,a5,s10
    2de4:	01475783          	lhu	a5,20(a4) # 5c014 <__freertos_irq_stack_top+0x43984>
    2de8:	fff78793          	addi	a5,a5,-1
    2dec:	00f71a23          	sh	a5,20(a4)
    2df0:	f05ff06f          	j	2cf4 <main+0x1c90>
    2df4:	03b3f063          	bgeu	t2,s11,2e14 <main+0x1db0>
    2df8:	000107b7          	lui	a5,0x10
    2dfc:	00fc0c33          	add	s8,s8,a5
    2e00:	0005c7b7          	lui	a5,0x5c
    2e04:	fd87eae3          	bltu	a5,s8,2dd8 <main+0x1d74>
    2e08:	fc9ff06f          	j	2dd0 <main+0x1d6c>
    2e0c:	000407b7          	lui	a5,0x40
    2e10:	ffb7e4e3          	bltu	a5,s11,2df8 <main+0x1d94>
    2e14:	ffffe7b7          	lui	a5,0xffffe
    2e18:	06f9d263          	bge	s3,a5,2e7c <main+0x1e18>
    2e1c:	ffff07b7          	lui	a5,0xffff0
    2e20:	faf9cce3          	blt	s3,a5,2dd8 <main+0x1d74>
    2e24:	000057b7          	lui	a5,0x5
    2e28:	64478793          	addi	a5,a5,1604 # 5644 <game>
    2e2c:	01a78733          	add	a4,a5,s10
    2e30:	01475783          	lhu	a5,20(a4)
    2e34:	fff78793          	addi	a5,a5,-1
    2e38:	01079793          	slli	a5,a5,0x10
    2e3c:	0107d793          	srli	a5,a5,0x10
    2e40:	00f71a23          	sh	a5,20(a4)
    2e44:	ea0788e3          	beqz	a5,2cf4 <main+0x1c90>
    2e48:	06812783          	lw	a5,104(sp)
    2e4c:	ea0784e3          	beqz	a5,2cf4 <main+0x1c90>
    2e50:	001a0a13          	addi	s4,s4,1
    2e54:	d8dff06f          	j	2be0 <main+0x1b7c>
    2e58:	fffc8893          	addi	a7,s9,-1
    2e5c:	01089c93          	slli	s9,a7,0x10
    2e60:	010cdc93          	srli	s9,s9,0x10
    2e64:	040c8c63          	beqz	s9,2ebc <main+0x1e58>
    2e68:	064a8a93          	addi	s5,s5,100
    2e6c:	00100493          	li	s1,1
    2e70:	00100b93          	li	s7,1
    2e74:	e81ff06f          	j	2cf4 <main+0x1c90>
    2e78:	00100b93          	li	s7,1
    2e7c:	0002f7b7          	lui	a5,0x2f
    2e80:	0137d863          	bge	a5,s3,2e90 <main+0x1e2c>
    2e84:	0003d7b7          	lui	a5,0x3d
    2e88:	f537c8e3          	blt	a5,s3,2dd8 <main+0x1d74>
    2e8c:	f99ff06f          	j	2e24 <main+0x1dc0>
    2e90:	000057b7          	lui	a5,0x5
    2e94:	64478793          	addi	a5,a5,1604 # 5644 <game>
    2e98:	01a78733          	add	a4,a5,s10
    2e9c:	01475783          	lhu	a5,20(a4)
    2ea0:	fff78793          	addi	a5,a5,-1
    2ea4:	01079793          	slli	a5,a5,0x10
    2ea8:	0107d793          	srli	a5,a5,0x10
    2eac:	00f71a23          	sh	a5,20(a4)
    2eb0:	e40782e3          	beqz	a5,2cf4 <main+0x1c90>
    2eb4:	001a0a13          	addi	s4,s4,1
    2eb8:	d29ff06f          	j	2be0 <main+0x1b7c>
    2ebc:	02812683          	lw	a3,40(sp)
    2ec0:	0b400713          	li	a4,180
    2ec4:	44ca8a93          	addi	s5,s5,1100
    2ec8:	0286a783          	lw	a5,40(a3)
    2ecc:	02e69f23          	sh	a4,62(a3)
    2ed0:	00100493          	li	s1,1
    2ed4:	00178793          	addi	a5,a5,1
    2ed8:	02f6a423          	sw	a5,40(a3)
    2edc:	00100b93          	li	s7,1
    2ee0:	e15ff06f          	j	2cf4 <main+0x1c90>
    2ee4:	05c12603          	lw	a2,92(sp)
    2ee8:	00090f13          	mv	t5,s2
    2eec:	000a8813          	mv	a6,s5
    2ef0:	000c8893          	mv	a7,s9
    2ef4:	00048e13          	mv	t3,s1
    2ef8:	08812d83          	lw	s11,136(sp)
    2efc:	08c12d03          	lw	s10,140(sp)
    2f00:	09012c03          	lw	s8,144(sp)
    2f04:	09412983          	lw	s3,148(sp)
    2f08:	09812c83          	lw	s9,152(sp)
    2f0c:	09c12903          	lw	s2,156(sp)
    2f10:	0a012a83          	lw	s5,160(sp)
    2f14:	0a412483          	lw	s1,164(sp)
    2f18:	00030a13          	mv	s4,t1
    2f1c:	0a060863          	beqz	a2,2fcc <main+0x1f68>
    2f20:	02812783          	lw	a5,40(sp)
    2f24:	02579b23          	sh	t0,54(a5)
    2f28:	000e0663          	beqz	t3,2f34 <main+0x1ed0>
    2f2c:	02812783          	lw	a5,40(sp)
    2f30:	03179e23          	sh	a7,60(a5)
    2f34:	0c0b8063          	beqz	s7,2ff4 <main+0x1f90>
    2f38:	0107aa23          	sw	a6,20(a5)
    2f3c:	0a0f1863          	bnez	t5,2fec <main+0x1f88>
    2f40:	02812783          	lw	a5,40(sp)
    2f44:	03679a23          	sh	s6,52(a5)
    2f48:	02812683          	lw	a3,40(sp)
    2f4c:	f8b0c7b7          	lui	a5,0xf8b0c
    2f50:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3968>
    2f54:	00c6a703          	lw	a4,12(a3)
    2f58:	415787b3          	sub	a5,a5,s5
    2f5c:	00170713          	addi	a4,a4,1
    2f60:	00e6a623          	sw	a4,12(a3)
    2f64:	a98ff06f          	j	21fc <main+0x1198>
    2f68:	0167d703          	lhu	a4,22(a5)
    2f6c:	01e00693          	li	a3,30
    2f70:	cad71ae3          	bne	a4,a3,2c24 <main+0x1bc0>
    2f74:	00c7a703          	lw	a4,12(a5)
    2f78:	0087a683          	lw	a3,8(a5)
    2f7c:	40e00733          	neg	a4,a4
    2f80:	40d006b3          	neg	a3,a3
    2f84:	00d7a423          	sw	a3,8(a5)
    2f88:	00e7a623          	sw	a4,12(a5)
    2f8c:	c99ff06f          	j	2c24 <main+0x1bc0>
    2f90:	ba070ce3          	beqz	a4,2b48 <main+0x1ae4>
    2f94:	02812a03          	lw	s4,40(sp)
    2f98:	fffff5b7          	lui	a1,0xfffff
    2f9c:	00100793          	li	a5,1
    2fa0:	030a2883          	lw	a7,48(s4)
    2fa4:	02ca2503          	lw	a0,44(s4)
    2fa8:	40058693          	addi	a3,a1,1024 # fffff400 <__freertos_irq_stack_top+0xfffe6d70>
    2fac:	00000813          	li	a6,0
    2fb0:	05a00713          	li	a4,90
    2fb4:	00000613          	li	a2,0
    2fb8:	011585b3          	add	a1,a1,a7
    2fbc:	1c9000ef          	jal	ra,3984 <game_spawn.constprop.0.isra.0>
    2fc0:	00600793          	li	a5,6
    2fc4:	02fa1d23          	sh	a5,58(s4)
    2fc8:	b81ff06f          	j	2b48 <main+0x1ae4>
    2fcc:	040e0463          	beqz	t3,3014 <main+0x1fb0>
    2fd0:	02812783          	lw	a5,40(sp)
    2fd4:	03179e23          	sh	a7,60(a5)
    2fd8:	020b8663          	beqz	s7,3004 <main+0x1fa0>
    2fdc:	0107aa23          	sw	a6,20(a5)
    2fe0:	f60f04e3          	beqz	t5,2f48 <main+0x1ee4>
    2fe4:	03479c23          	sh	s4,56(a5)
    2fe8:	f61ff06f          	j	2f48 <main+0x1ee4>
    2fec:	03479c23          	sh	s4,56(a5)
    2ff0:	f51ff06f          	j	2f40 <main+0x1edc>
    2ff4:	f40f06e3          	beqz	t5,2f40 <main+0x1edc>
    2ff8:	02812783          	lw	a5,40(sp)
    2ffc:	03479c23          	sh	s4,56(a5)
    3000:	f41ff06f          	j	2f40 <main+0x1edc>
    3004:	f40f02e3          	beqz	t5,2f48 <main+0x1ee4>
    3008:	02812783          	lw	a5,40(sp)
    300c:	03479c23          	sh	s4,56(a5)
    3010:	f39ff06f          	j	2f48 <main+0x1ee4>
    3014:	fe0b88e3          	beqz	s7,3004 <main+0x1fa0>
    3018:	02812783          	lw	a5,40(sp)
    301c:	fc1ff06f          	j	2fdc <main+0x1f78>
    3020:	000c1c63          	bnez	s8,3038 <main+0x1fd4>
    3024:	02812783          	lw	a5,40(sp)
    3028:	0437c703          	lbu	a4,67(a5)
    302c:	00100793          	li	a5,1
    3030:	00f70463          	beq	a4,a5,3038 <main+0x1fd4>
    3034:	fb9fe06f          	j	1fec <main+0xf88>
    3038:	f8b0c737          	lui	a4,0xf8b0c
    303c:	ff872783          	lw	a5,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3968>
    3040:	ff872703          	lw	a4,-8(a4)
    3044:	01412703          	lw	a4,20(sp)
    3048:	408787b3          	sub	a5,a5,s0
    304c:	fffd0d13          	addi	s10,s10,-1
    3050:	00f707b3          	add	a5,a4,a5
    3054:	00f12a23          	sw	a5,20(sp)
    3058:	a64ff06f          	j	22bc <main+0x1258>
    305c:	03c12b03          	lw	s6,60(sp)
    3060:	04012a03          	lw	s4,64(sp)
    3064:	0006a783          	lw	a5,0(a3)
    3068:	0446d583          	lhu	a1,68(a3)
    306c:	0466c603          	lbu	a2,70(a3)
    3070:	03912623          	sw	s9,44(sp)
    3074:	00000713          	li	a4,0
    3078:	000056b7          	lui	a3,0x5
    307c:	64468693          	addi	a3,a3,1604 # 5644 <game>
    3080:	00e686b3          	add	a3,a3,a4
    3084:	00068023          	sb	zero,0(a3)
    3088:	08412683          	lw	a3,132(sp)
    308c:	00170713          	addi	a4,a4,1
    3090:	fed714e3          	bne	a4,a3,3078 <main+0x2014>
    3094:	02812703          	lw	a4,40(sp)
    3098:	00f72023          	sw	a5,0(a4)
    309c:	00079463          	bnez	a5,30a4 <main+0x2040>
    30a0:	00100793          	li	a5,1
    30a4:	02812703          	lw	a4,40(sp)
    30a8:	fff00693          	li	a3,-1
    30ac:	00f72223          	sw	a5,4(a4)
    30b0:	000017b7          	lui	a5,0x1
    30b4:	80078793          	addi	a5,a5,-2048 # 800 <CUSTOM2+0x7a5>
    30b8:	02f71b23          	sh	a5,54(a4)
    30bc:	000167b7          	lui	a5,0x16
    30c0:	64478713          	addi	a4,a5,1604 # 16644 <game_runtime.c.4a3c6c43+0xed70>
    30c4:	7ff00793          	li	a5,2047
    30c8:	00f71023          	sh	a5,0(a4)
    30cc:	fff78793          	addi	a5,a5,-1
    30d0:	00270713          	addi	a4,a4,2
    30d4:	fed79ae3          	bne	a5,a3,30c8 <main+0x2064>
    30d8:	02812503          	lw	a0,40(sp)
    30dc:	f8b0c737          	lui	a4,0xf8b0c
    30e0:	ff872783          	lw	a5,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3968>
    30e4:	ff872683          	lw	a3,-8(a4)
    30e8:	0001e737          	lui	a4,0x1e
    30ec:	02e52623          	sw	a4,44(a0)
    30f0:	00024737          	lui	a4,0x24
    30f4:	02e52823          	sw	a4,48(a0)
    30f8:	30300713          	li	a4,771
    30fc:	04e51023          	sh	a4,64(a0)
    3100:	02800713          	li	a4,40
    3104:	02e51e23          	sh	a4,60(a0)
    3108:	01412703          	lw	a4,20(sp)
    310c:	408787b3          	sub	a5,a5,s0
    3110:	01252823          	sw	s2,16(a0)
    3114:	00f707b3          	add	a5,a4,a5
    3118:	04b51223          	sh	a1,68(a0)
    311c:	04c50323          	sb	a2,70(a0)
    3120:	00f12a23          	sw	a5,20(sp)
    3124:	924ff06f          	j	2248 <main+0x11e4>
    3128:	00c007b7          	lui	a5,0xc00
    312c:	00100713          	li	a4,1
    3130:	00e7a823          	sw	a4,16(a5) # c00010 <__freertos_irq_stack_top+0xbe7980>
    3134:	e59fe06f          	j	1f8c <main+0xf28>
    3138:	920b8663          	beqz	s7,2264 <main+0x1200>
    313c:	04412b83          	lw	s7,68(sp)
    3140:	d95fe06f          	j	1ed4 <main+0xe70>
    3144:	01100513          	li	a0,17
    3148:	471000ef          	jal	ra,3db8 <stop>
    314c:	00700513          	li	a0,7
    3150:	469000ef          	jal	ra,3db8 <stop>
    3154:	00600513          	li	a0,6
    3158:	461000ef          	jal	ra,3db8 <stop>
    315c:	00800513          	li	a0,8
    3160:	459000ef          	jal	ra,3db8 <stop>
    3164:	fff78793          	addi	a5,a5,-1
    3168:	01079793          	slli	a5,a5,0x10
    316c:	0107d793          	srli	a5,a5,0x10
    3170:	00005eb7          	lui	t4,0x5
    3174:	00678633          	add	a2,a5,t1
    3178:	644e8513          	addi	a0,t4,1604 # 5644 <game>
    317c:	00161613          	slli	a2,a2,0x1
    3180:	00c50633          	add	a2,a0,a2
    3184:	00065e03          	lhu	t3,0(a2)
    3188:	05812603          	lw	a2,88(sp)
    318c:	000e8f93          	mv	t6,t4
    3190:	005e1513          	slli	a0,t3,0x5
    3194:	00c70633          	add	a2,a4,a2
    3198:	644e8e93          	addi	t4,t4,1604
    319c:	00161613          	slli	a2,a2,0x1
    31a0:	00ae8533          	add	a0,t4,a0
    31a4:	00170e93          	addi	t4,a4,1 # 24001 <__freertos_irq_stack_top+0xb971>
    31a8:	644f8713          	addi	a4,t6,1604 # 8644 <game_runtime.c.4a3c6c43+0xd70>
    31ac:	00c70733          	add	a4,a4,a2
    31b0:	01e71023          	sh	t5,0(a4)
    31b4:	010e9713          	slli	a4,t4,0x10
    31b8:	01c69023          	sh	t3,0(a3)
    31bc:	01051c23          	sh	a6,24(a0)
    31c0:	00058f23          	sb	zero,30(a1)
    31c4:	00a88893          	addi	a7,a7,10 # fffe200a <__freertos_irq_stack_top+0xfffc997a>
    31c8:	01075713          	srli	a4,a4,0x10
    31cc:	00100613          	li	a2,1
    31d0:	eedfe06f          	j	20bc <main+0x1058>
    31d4:	000027b7          	lui	a5,0x2
    31d8:	90078713          	addi	a4,a5,-1792 # 1900 <main+0x89c>
    31dc:	01577463          	bgeu	a4,s5,31e4 <main+0x2180>
    31e0:	00070a93          	mv	s5,a4
    31e4:	06400793          	li	a5,100
    31e8:	00faf463          	bgeu	s5,a5,31f0 <main+0x218c>
    31ec:	06400a93          	li	s5,100
    31f0:	01e00b93          	li	s7,30
    31f4:	037a7bb3          	remu	s7,s4,s7
    31f8:	060b9a63          	bnez	s7,326c <main+0x2208>
    31fc:	06400813          	li	a6,100
    3200:	030ad833          	divu	a6,s5,a6
    3204:	05512e23          	sw	s5,92(sp)
    3208:	0f100b13          	li	s6,241
    320c:	000a0a93          	mv	s5,s4
    3210:	00048a13          	mv	s4,s1
    3214:	00080493          	mv	s1,a6
    3218:	02812803          	lw	a6,40(sp)
    321c:	001b8b93          	addi	s7,s7,1
    3220:	00400713          	li	a4,4
    3224:	00482783          	lw	a5,4(a6) # ffffa004 <__freertos_irq_stack_top+0xfffe1974>
    3228:	06000693          	li	a3,96
    322c:	04000593          	li	a1,64
    3230:	00d79613          	slli	a2,a5,0xd
    3234:	00c7c7b3          	xor	a5,a5,a2
    3238:	0117d613          	srli	a2,a5,0x11
    323c:	00c7c7b3          	xor	a5,a5,a2
    3240:	00579613          	slli	a2,a5,0x5
    3244:	00c7c7b3          	xor	a5,a5,a2
    3248:	00f82223          	sw	a5,4(a6)
    324c:	0367f7b3          	remu	a5,a5,s6
    3250:	00000513          	li	a0,0
    3254:	16878613          	addi	a2,a5,360
    3258:	069000ef          	jal	ra,3ac0 <emit.constprop.0>
    325c:	fb749ee3          	bne	s1,s7,3218 <main+0x21b4>
    3260:	000a0493          	mv	s1,s4
    3264:	000a8a13          	mv	s4,s5
    3268:	05c12a83          	lw	s5,92(sp)
    326c:	03c00b93          	li	s7,60
    3270:	037a7bb3          	remu	s7,s4,s7
    3274:	060b9263          	bnez	s7,32d8 <main+0x2274>
    3278:	00700793          	li	a5,7
    327c:	02fa87b3          	mul	a5,s5,a5
    3280:	06400693          	li	a3,100
    3284:	05512e23          	sw	s5,92(sp)
    3288:	03000893          	li	a7,48
    328c:	000a0a93          	mv	s5,s4
    3290:	00048a13          	mv	s4,s1
    3294:	02d7d7b3          	divu	a5,a5,a3
    3298:	fff78b13          	addi	s6,a5,-1
    329c:	00078493          	mv	s1,a5
    32a0:	031b85b3          	mul	a1,s7,a7
    32a4:	00300713          	li	a4,3
    32a8:	07000693          	li	a3,112
    32ac:	1e000613          	li	a2,480
    32b0:	00100513          	li	a0,1
    32b4:	001b8b93          	addi	s7,s7,1
    32b8:	0365d5b3          	divu	a1,a1,s6
    32bc:	02858593          	addi	a1,a1,40
    32c0:	001000ef          	jal	ra,3ac0 <emit.constprop.0>
    32c4:	03000893          	li	a7,48
    32c8:	fd749ce3          	bne	s1,s7,32a0 <main+0x223c>
    32cc:	000a0493          	mv	s1,s4
    32d0:	000a8a13          	mv	s4,s5
    32d4:	05c12a83          	lw	s5,92(sp)
    32d8:	05a00813          	li	a6,90
    32dc:	030a7833          	remu	a6,s4,a6
    32e0:	06081e63          	bnez	a6,335c <main+0x22f8>
    32e4:	02812703          	lw	a4,40(sp)
    32e8:	004a9893          	slli	a7,s5,0x4
    32ec:	06400793          	li	a5,100
    32f0:	02f8db33          	divu	s6,a7,a5
    32f4:	00472783          	lw	a5,4(a4)
    32f8:	05512e23          	sw	s5,92(sp)
    32fc:	000a0a93          	mv	s5,s4
    3300:	00d79693          	slli	a3,a5,0xd
    3304:	00d7c7b3          	xor	a5,a5,a3
    3308:	0117d693          	srli	a3,a5,0x11
    330c:	00d7c7b3          	xor	a5,a5,a3
    3310:	00579693          	slli	a3,a5,0x5
    3314:	00d7c7b3          	xor	a5,a5,a3
    3318:	00048a13          	mv	s4,s1
    331c:	00f72223          	sw	a5,4(a4)
    3320:	0ff7fb93          	zext.b	s7,a5
    3324:	00080493          	mv	s1,a6
    3328:	00849593          	slli	a1,s1,0x8
    332c:	00200713          	li	a4,2
    3330:	00148493          	addi	s1,s1,1
    3334:	0a000693          	li	a3,160
    3338:	1e000613          	li	a2,480
    333c:	00200513          	li	a0,2
    3340:	0365d5b3          	divu	a1,a1,s6
    3344:	017585b3          	add	a1,a1,s7
    3348:	778000ef          	jal	ra,3ac0 <emit.constprop.0>
    334c:	fc9b1ee3          	bne	s6,s1,3328 <main+0x22c4>
    3350:	000a0493          	mv	s1,s4
    3354:	000a8a13          	mv	s4,s5
    3358:	05c12a83          	lw	s5,92(sp)
    335c:	00600793          	li	a5,6
    3360:	02fa7b33          	remu	s6,s4,a5
    3364:	fa0b1e63          	bnez	s6,2b20 <main+0x1abc>
    3368:	06400693          	li	a3,100
    336c:	02dadab3          	divu	s5,s5,a3
    3370:	00500693          	li	a3,5
    3374:	02da0bb3          	mul	s7,s4,a3
    3378:	008b1593          	slli	a1,s6,0x8
    337c:	00300713          	li	a4,3
    3380:	001b0b13          	addi	s6,s6,1
    3384:	09000693          	li	a3,144
    3388:	1e000613          	li	a2,480
    338c:	00300513          	li	a0,3
    3390:	0355d5b3          	divu	a1,a1,s5
    3394:	017585b3          	add	a1,a1,s7
    3398:	728000ef          	jal	ra,3ac0 <emit.constprop.0>
    339c:	fd5b1ee3          	bne	s6,s5,3378 <main+0x2314>
    33a0:	f80ff06f          	j	2b20 <main+0x1abc>
    33a4:	03c12b03          	lw	s6,60(sp)
    33a8:	04012a03          	lw	s4,64(sp)
    33ac:	000d8a93          	mv	s5,s11
    33b0:	03912623          	sw	s9,44(sp)
    33b4:	00012c23          	sw	zero,24(sp)
    33b8:	eadfe06f          	j	2264 <main+0x1200>
    33bc:	931ff06f          	j	2cec <main+0x1c88>
    33c0:	0037f793          	andi	a5,a5,3
    33c4:	00200713          	li	a4,2
    33c8:	a2e796e3          	bne	a5,a4,2df4 <main+0x1d90>
    33cc:	000057b7          	lui	a5,0x5
    33d0:	64478793          	addi	a5,a5,1604 # 5644 <game>
    33d4:	01a78733          	add	a4,a5,s10
    33d8:	01d74783          	lbu	a5,29(a4)
    33dc:	a20798e3          	bnez	a5,2e0c <main+0x1da8>
    33e0:	02812603          	lw	a2,40(sp)
    33e4:	00100693          	li	a3,1
    33e8:	00d70ea3          	sb	a3,29(a4)
    33ec:	01862783          	lw	a5,24(a2)
    33f0:	00aa8a93          	addi	s5,s5,10
    33f4:	00178793          	addi	a5,a5,1
    33f8:	00f62c23          	sw	a5,24(a2)
    33fc:	000407b7          	lui	a5,0x40
    3400:	07b7e063          	bltu	a5,s11,3460 <main+0x23fc>
    3404:	ffffe7b7          	lui	a5,0xffffe
    3408:	a6f9d8e3          	bge	s3,a5,2e78 <main+0x1e14>
    340c:	ffff07b7          	lui	a5,0xffff0
    3410:	00100b93          	li	s7,1
    3414:	9cf9c2e3          	blt	s3,a5,2dd8 <main+0x1d74>
    3418:	a0dff06f          	j	2e24 <main+0x1dc0>
    341c:	01400613          	li	a2,20
    3420:	00ff05b7          	lui	a1,0xff0
    3424:	12068693          	addi	a3,a3,288
    3428:	00d786b3          	add	a3,a5,a3
    342c:	00b66633          	or	a2,a2,a1
    3430:	00c6a223          	sw	a2,4(a3)
    3434:	002805b7          	lui	a1,0x280
    3438:	ff000637          	lui	a2,0xff000
    343c:	44c58593          	addi	a1,a1,1100 # 28044c <__freertos_irq_stack_top+0x267dbc>
    3440:	06060613          	addi	a2,a2,96 # ff000060 <__freertos_irq_stack_top+0xfefe79d0>
    3444:	0096a423          	sw	s1,8(a3)
    3448:	00b6a023          	sw	a1,0(a3)
    344c:	00c6a623          	sw	a2,12(a3)
    3450:	01370493          	addi	s1,a4,19
    3454:	ab4ff06f          	j	2708 <main+0x16a4>
    3458:	01300613          	li	a2,19
    345c:	fc5ff06f          	j	3420 <main+0x23bc>
    3460:	000107b7          	lui	a5,0x10
    3464:	00fc07b3          	add	a5,s8,a5
    3468:	0005c737          	lui	a4,0x5c
    346c:	00100b93          	li	s7,1
    3470:	96f764e3          	bltu	a4,a5,2dd8 <main+0x1d74>
    3474:	95dff06f          	j	2dd0 <main+0x1d6c>
    3478:	000e8463          	beqz	t4,3480 <main+0x241c>
    347c:	c8009c63          	bnez	ra,2914 <main+0x18b0>
    3480:	00e00513          	li	a0,14
    3484:	135000ef          	jal	ra,3db8 <stop>
    3488:	00000693          	li	a3,0
    348c:	0085d303          	lhu	t1,8(a1)
    3490:	fe0308e3          	beqz	t1,3480 <main+0x241c>
    3494:	00a5d603          	lhu	a2,10(a1)
    3498:	fe0604e3          	beqz	a2,3480 <main+0x241c>
    349c:	00e5c883          	lbu	a7,14(a1)
    34a0:	00300413          	li	s0,3
    34a4:	fd146ee3          	bltu	s0,a7,3480 <main+0x241c>
    34a8:	0005a883          	lw	a7,0(a1)
    34ac:	07f8f893          	andi	a7,a7,127
    34b0:	fc0898e3          	bnez	a7,3480 <main+0x241c>
    34b4:	0045a883          	lw	a7,4(a1)
    34b8:	00f8fa93          	andi	s5,a7,15
    34bc:	fc0a92e3          	bnez	s5,3480 <main+0x241c>
    34c0:	00131a93          	slli	s5,t1,0x1
    34c4:	fb58eee3          	bltu	a7,s5,3480 <main+0x241c>
    34c8:	0145a883          	lw	a7,20(a1)
    34cc:	fa089ae3          	bnez	a7,3480 <main+0x241c>
    34d0:	0185a883          	lw	a7,24(a1)
    34d4:	fa0896e3          	bnez	a7,3480 <main+0x241c>
    34d8:	01c5a883          	lw	a7,28(a1)
    34dc:	fa0892e3          	bnez	a7,3480 <main+0x241c>
    34e0:	00da6a33          	or	s4,s4,a3
    34e4:	cb4ff06f          	j	2998 <main+0x1934>
    34e8:	fff00693          	li	a3,-1
    34ec:	00df2023          	sw	a3,0(t5)
    34f0:	00138393          	addi	t2,t2,1 # 40001 <__freertos_irq_stack_top+0x27971>
    34f4:	008f0f13          	addi	t5,t5,8
    34f8:	01078793          	addi	a5,a5,16 # 10010 <game_runtime.c.4a3c6c43+0x873c>
    34fc:	c54ff06f          	j	2950 <main+0x18ec>
    3500:	00158593          	addi	a1,a1,1
    3504:	d80ff06f          	j	2a84 <main+0x1a20>
    3508:	03000793          	li	a5,48
    350c:	02f907b3          	mul	a5,s2,a5
    3510:	04c12703          	lw	a4,76(sp)
    3514:	03c12583          	lw	a1,60(sp)
    3518:	00048613          	mv	a2,s1
    351c:	03012a83          	lw	s5,48(sp)
    3520:	00f707b3          	add	a5,a4,a5
    3524:	28078323          	sb	zero,646(a5)
    3528:	3a8000ef          	jal	ra,38d0 <work_size>
    352c:	00050793          	mv	a5,a0
    3530:	03000713          	li	a4,48
    3534:	02e90933          	mul	s2,s2,a4
    3538:	f8b0c637          	lui	a2,0xf8b0c
    353c:	ff862683          	lw	a3,-8(a2) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3968>
    3540:	04c12583          	lw	a1,76(sp)
    3544:	02812703          	lw	a4,40(sp)
    3548:	418686b3          	sub	a3,a3,s8
    354c:	01412503          	lw	a0,20(sp)
    3550:	00c72b03          	lw	s6,12(a4) # 5c00c <__freertos_irq_stack_top+0x4397c>
    3554:	01358733          	add	a4,a1,s3
    3558:	10d72423          	sw	a3,264(a4)
    355c:	01258933          	add	s2,a1,s2
    3560:	28092683          	lw	a3,640(s2)
    3564:	02a72423          	sw	a0,40(a4)
    3568:	01c12503          	lw	a0,28(sp)
    356c:	02d72023          	sw	a3,32(a4)
    3570:	02012683          	lw	a3,32(sp)
    3574:	02a72623          	sw	a0,44(a4)
    3578:	01672a23          	sw	s6,20(a4)
    357c:	00972e23          	sw	s1,28(a4)
    3580:	02f72223          	sw	a5,36(a4)
    3584:	02d72823          	sw	a3,48(a4)
    3588:	ff862683          	lw	a3,-8(a2)
    358c:	06012503          	lw	a0,96(sp)
    3590:	2105a603          	lw	a2,528(a1)
    3594:	419686b3          	sub	a3,a3,s9
    3598:	04a72423          	sw	a0,72(a4)
    359c:	02d72a23          	sw	a3,52(a4)
    35a0:	04060863          	beqz	a2,35f0 <main+0x258c>
    35a4:	2145a503          	lw	a0,532(a1)
    35a8:	2185a683          	lw	a3,536(a1)
    35ac:	21c5a703          	lw	a4,540(a1)
    35b0:	02a78633          	mul	a2,a5,a0
    35b4:	00e68733          	add	a4,a3,a4
    35b8:	00d735b3          	sltu	a1,a4,a3
    35bc:	02a7b7b3          	mulhu	a5,a5,a0
    35c0:	0ff60693          	addi	a3,a2,255
    35c4:	00c6b633          	sltu	a2,a3,a2
    35c8:	0086d693          	srli	a3,a3,0x8
    35cc:	00f60633          	add	a2,a2,a5
    35d0:	01861793          	slli	a5,a2,0x18
    35d4:	00d7e6b3          	or	a3,a5,a3
    35d8:	00e687b3          	add	a5,a3,a4
    35dc:	00865613          	srli	a2,a2,0x8
    35e0:	00d7b733          	sltu	a4,a5,a3
    35e4:	00b606b3          	add	a3,a2,a1
    35e8:	00d70733          	add	a4,a4,a3
    35ec:	00070463          	beqz	a4,35f4 <main+0x2590>
    35f0:	fff00793          	li	a5,-1
    35f4:	04c12703          	lw	a4,76(sp)
    35f8:	02812683          	lw	a3,40(sp)
    35fc:	01370733          	add	a4,a4,s3
    3600:	04f72223          	sw	a5,68(a4)
    3604:	f8b0c7b7          	lui	a5,0xf8b0c
    3608:	0426ca03          	lbu	s4,66(a3)
    360c:	0436c983          	lbu	s3,67(a3)
    3610:	ff87a683          	lw	a3,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3968>
    3614:	0ff0000f          	fence
    3618:	0000500f          	.word	0x0000500f
    361c:	0ff0000f          	fence
    3620:	ff87a783          	lw	a5,-8(a5)
    3624:	00100613          	li	a2,1
    3628:	0ec12e23          	sw	a2,252(sp)
    362c:	40d787b3          	sub	a5,a5,a3
    3630:	10f72623          	sw	a5,268(a4)
    3634:	02012023          	sw	zero,32(sp)
    3638:	00012e23          	sw	zero,28(sp)
    363c:	00012a23          	sw	zero,20(sp)
    3640:	c4dfe06f          	j	228c <main+0x1228>
    3644:	00f5c883          	lbu	a7,15(a1)
    3648:	bc4ff06f          	j	2a0c <main+0x19a8>
    364c:	03012a83          	lw	s5,48(sp)
    3650:	04012e83          	lw	t4,64(sp)
    3654:	f81087b7          	lui	a5,0xf8108
    3658:	00000613          	li	a2,0
    365c:	3c078593          	addi	a1,a5,960 # f81083c0 <__freertos_irq_stack_top+0xf80efd30>
    3660:	00cea023          	sw	a2,0(t4)
    3664:	0007a683          	lw	a3,0(a5)
    3668:	00478793          	addi	a5,a5,4
    366c:	008e8e93          	addi	t4,t4,8
    3670:	fedeae23          	sw	a3,-4(t4)
    3674:	fec7ae23          	sw	a2,-4(a5)
    3678:	00d60633          	add	a2,a2,a3
    367c:	feb792e3          	bne	a5,a1,3660 <main+0x25fc>
    3680:	000108b7          	lui	a7,0x10
    3684:	00000313          	li	t1,0
    3688:	fff00393          	li	t2,-1
    368c:	fff88893          	addi	a7,a7,-1 # ffff <game_runtime.c.4a3c6c43+0x872b>
    3690:	05000293          	li	t0,80
    3694:	f8108bb7          	lui	s7,0xf8108
    3698:	04930e63          	beq	t1,s1,36f4 <main+0x2690>
    369c:	0007a583          	lw	a1,0(a5)
    36a0:	08758863          	beq	a1,t2,3730 <main+0x26cc>
    36a4:	0047ae03          	lw	t3,4(a5)
    36a8:	0115fa33          	and	s4,a1,a7
    36ac:	0105d593          	srli	a1,a1,0x10
    36b0:	011e7eb3          	and	t4,t3,a7
    36b4:	010e5e13          	srli	t3,t3,0x10
    36b8:	07de6c63          	bltu	t3,t4,3730 <main+0x26cc>
    36bc:	025e8533          	mul	a0,t4,t0
    36c0:	000a0f13          	mv	t5,s4
    36c4:	01750533          	add	a0,a0,s7
    36c8:	07e5ea63          	bltu	a1,t5,373c <main+0x26d8>
    36cc:	002f1f93          	slli	t6,t5,0x2
    36d0:	00af8fb3          	add	t6,t6,a0
    36d4:	000fa683          	lw	a3,0(t6)
    36d8:	001f0f13          	addi	t5,t5,1
    36dc:	00168b13          	addi	s6,a3,1
    36e0:	00269693          	slli	a3,a3,0x2
    36e4:	016fa023          	sw	s6,0(t6)
    36e8:	00d086b3          	add	a3,ra,a3
    36ec:	0066a023          	sw	t1,0(a3)
    36f0:	fd9ff06f          	j	36c8 <main+0x2664>
    36f4:	03000693          	li	a3,48
    36f8:	02d906b3          	mul	a3,s2,a3
    36fc:	00070793          	mv	a5,a4
    3700:	04c12703          	lw	a4,76(sp)
    3704:	00d70733          	add	a4,a4,a3
    3708:	28c72023          	sw	a2,640(a4)
    370c:	00080463          	beqz	a6,3714 <main+0x26b0>
    3710:	fff00793          	li	a5,-1
    3714:	03000713          	li	a4,48
    3718:	02e90733          	mul	a4,s2,a4
    371c:	04c12683          	lw	a3,76(sp)
    3720:	00e68733          	add	a4,a3,a4
    3724:	00100693          	li	a3,1
    3728:	28d70323          	sb	a3,646(a4)
    372c:	e05ff06f          	j	3530 <main+0x24cc>
    3730:	00130313          	addi	t1,t1,1
    3734:	00878793          	addi	a5,a5,8
    3738:	f61ff06f          	j	3698 <main+0x2634>
    373c:	001e8e93          	addi	t4,t4,1
    3740:	f79ff06f          	j	36b8 <main+0x2654>

00003744 <now>:
    3744:	f8b0c7b7          	lui	a5,0xf8b0c
    3748:	ff87a503          	lw	a0,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3968>
    374c:	00008067          	ret

00003750 <game_sweep>:
    3750:	00050813          	mv	a6,a0
    3754:	08a7de63          	bge	a5,a0,37f0 <game_sweep+0xa0>
    3758:	00000513          	li	a0,0
    375c:	40f008b3          	neg	a7,a5
    3760:	08c7c663          	blt	a5,a2,37ec <game_sweep+0x9c>
    3764:	0ab7d063          	bge	a5,a1,3804 <game_sweep+0xb4>
    3768:	00000513          	li	a0,0
    376c:	0ed7c663          	blt	a5,a3,3858 <game_sweep+0x108>
    3770:	41060333          	sub	t1,a2,a6
    3774:	40b68e33          	sub	t3,a3,a1
    3778:	026308b3          	mul	a7,t1,t1
    377c:	03ce0533          	mul	a0,t3,t3
    3780:	00a888b3          	add	a7,a7,a0
    3784:	02e70733          	mul	a4,a4,a4
    3788:	02f787b3          	mul	a5,a5,a5
    378c:	0a088263          	beqz	a7,3830 <game_sweep+0xe0>
    3790:	02680533          	mul	a0,a6,t1
    3794:	03c58eb3          	mul	t4,a1,t3
    3798:	01d50533          	add	a0,a0,t4
    379c:	08055a63          	bgez	a0,3830 <game_sweep+0xe0>
    37a0:	40a00533          	neg	a0,a0
    37a4:	0d155a63          	bge	a0,a7,3878 <game_sweep+0x128>
    37a8:	03c80833          	mul	a6,a6,t3
    37ac:	00100513          	li	a0,1
    37b0:	026585b3          	mul	a1,a1,t1
    37b4:	40b80833          	sub	a6,a6,a1
    37b8:	030816b3          	mulh	a3,a6,a6
    37bc:	02f8a633          	mulhsu	a2,a7,a5
    37c0:	03080833          	mul	a6,a6,a6
    37c4:	031787b3          	mul	a5,a5,a7
    37c8:	0ad66463          	bltu	a2,a3,3870 <game_sweep+0x120>
    37cc:	0ac68063          	beq	a3,a2,386c <game_sweep+0x11c>
    37d0:	00151513          	slli	a0,a0,0x1
    37d4:	00100793          	li	a5,1
    37d8:	02e8a633          	mulhsu	a2,a7,a4
    37dc:	03170733          	mul	a4,a4,a7
    37e0:	08d66063          	bltu	a2,a3,3860 <game_sweep+0x110>
    37e4:	06c68c63          	beq	a3,a2,385c <game_sweep+0x10c>
    37e8:	00f56533          	or	a0,a0,a5
    37ec:	00008067          	ret
    37f0:	40f008b3          	neg	a7,a5
    37f4:	f71558e3          	bge	a0,a7,3764 <game_sweep+0x14>
    37f8:	00000513          	li	a0,0
    37fc:	ff1648e3          	blt	a2,a7,37ec <game_sweep+0x9c>
    3800:	f6b7c4e3          	blt	a5,a1,3768 <game_sweep+0x18>
    3804:	f715d6e3          	bge	a1,a7,3770 <game_sweep+0x20>
    3808:	00000513          	li	a0,0
    380c:	ff16c0e3          	blt	a3,a7,37ec <game_sweep+0x9c>
    3810:	41060333          	sub	t1,a2,a6
    3814:	40b68e33          	sub	t3,a3,a1
    3818:	026308b3          	mul	a7,t1,t1
    381c:	03ce0533          	mul	a0,t3,t3
    3820:	00a888b3          	add	a7,a7,a0
    3824:	02e70733          	mul	a4,a4,a4
    3828:	02f787b3          	mul	a5,a5,a5
    382c:	f60892e3          	bnez	a7,3790 <game_sweep+0x40>
    3830:	02b585b3          	mul	a1,a1,a1
    3834:	03080833          	mul	a6,a6,a6
    3838:	00b80833          	add	a6,a6,a1
    383c:	0107b7b3          	sltu	a5,a5,a6
    3840:	0017c793          	xori	a5,a5,1
    3844:	01073833          	sltu	a6,a4,a6
    3848:	00179793          	slli	a5,a5,0x1
    384c:	00184813          	xori	a6,a6,1
    3850:	0107e533          	or	a0,a5,a6
    3854:	00008067          	ret
    3858:	00008067          	ret
    385c:	f90776e3          	bgeu	a4,a6,37e8 <game_sweep+0x98>
    3860:	00000793          	li	a5,0
    3864:	00f56533          	or	a0,a0,a5
    3868:	f85ff06f          	j	37ec <game_sweep+0x9c>
    386c:	f707f2e3          	bgeu	a5,a6,37d0 <game_sweep+0x80>
    3870:	00000513          	li	a0,0
    3874:	f5dff06f          	j	37d0 <game_sweep+0x80>
    3878:	02d686b3          	mul	a3,a3,a3
    387c:	02c60633          	mul	a2,a2,a2
    3880:	00d60633          	add	a2,a2,a3
    3884:	00c7b7b3          	sltu	a5,a5,a2
    3888:	0017c793          	xori	a5,a5,1
    388c:	00c73633          	sltu	a2,a4,a2
    3890:	00179793          	slli	a5,a5,0x1
    3894:	00164613          	xori	a2,a2,1
    3898:	00c7e533          	or	a0,a5,a2
    389c:	00008067          	ret

000038a0 <_putchar_s>:
    38a0:	00054683          	lbu	a3,0(a0)
    38a4:	02068463          	beqz	a3,38cc <_putchar_s+0x2c>
    38a8:	f8010737          	lui	a4,0xf8010
    38ac:	00150513          	addi	a0,a0,1
    38b0:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff7974>
    38b4:	0107d793          	srli	a5,a5,0x10
    38b8:	0ff7f793          	zext.b	a5,a5
    38bc:	fe078ae3          	beqz	a5,38b0 <_putchar_s+0x10>
    38c0:	00d72023          	sw	a3,0(a4)
    38c4:	00054683          	lbu	a3,0(a0)
    38c8:	fe0692e3          	bnez	a3,38ac <_putchar_s+0xc>
    38cc:	00008067          	ret

000038d0 <work_size>:
    38d0:	0a060663          	beqz	a2,397c <work_size+0xac>
    38d4:	00461613          	slli	a2,a2,0x4
    38d8:	00c58833          	add	a6,a1,a2
    38dc:	000e18b7          	lui	a7,0xe1
    38e0:	00000e13          	li	t3,0
    38e4:	50000313          	li	t1,1280
    38e8:	2d000e93          	li	t4,720
    38ec:	0045d703          	lhu	a4,4(a1)
    38f0:	00059603          	lh	a2,0(a1)
    38f4:	00571713          	slli	a4,a4,0x5
    38f8:	00e50733          	add	a4,a0,a4
    38fc:	00875783          	lhu	a5,8(a4)
    3900:	fff64693          	not	a3,a2
    3904:	41f6d693          	srai	a3,a3,0x1f
    3908:	00c787b3          	add	a5,a5,a2
    390c:	00c6f6b3          	and	a3,a3,a2
    3910:	00f35463          	bge	t1,a5,3918 <work_size+0x48>
    3914:	50000793          	li	a5,1280
    3918:	04f6d663          	bge	a3,a5,3964 <work_size+0x94>
    391c:	00259603          	lh	a2,2(a1)
    3920:	40d787b3          	sub	a5,a5,a3
    3924:	00a75683          	lhu	a3,10(a4)
    3928:	fff64713          	not	a4,a2
    392c:	41f75713          	srai	a4,a4,0x1f
    3930:	00c686b3          	add	a3,a3,a2
    3934:	00c77733          	and	a4,a4,a2
    3938:	00ded463          	bge	t4,a3,3940 <work_size+0x70>
    393c:	2d000693          	li	a3,720
    3940:	40e68633          	sub	a2,a3,a4
    3944:	02d75063          	bge	a4,a3,3964 <work_size+0x94>
    3948:	02f60733          	mul	a4,a2,a5
    394c:	02f61633          	mulh	a2,a2,a5
    3950:	00e887b3          	add	a5,a7,a4
    3954:	0117b733          	sltu	a4,a5,a7
    3958:	00078893          	mv	a7,a5
    395c:	00ce0633          	add	a2,t3,a2
    3960:	00c70e33          	add	t3,a4,a2
    3964:	01058593          	addi	a1,a1,16
    3968:	f8b812e3          	bne	a6,a1,38ec <work_size+0x1c>
    396c:	000e0463          	beqz	t3,3974 <work_size+0xa4>
    3970:	fff00893          	li	a7,-1
    3974:	00088513          	mv	a0,a7
    3978:	00008067          	ret
    397c:	000e1537          	lui	a0,0xe1
    3980:	00008067          	ret

00003984 <game_spawn.constprop.0.isra.0>:
    3984:	00300893          	li	a7,3
    3988:	1308e263          	bltu	a7,a6,3aac <game_spawn.constprop.0.isra.0+0x128>
    398c:	000108b7          	lui	a7,0x10
    3990:	01150e33          	add	t3,a0,a7
    3994:	0005c337          	lui	t1,0x5c
    3998:	11c36a63          	bltu	t1,t3,3aac <game_spawn.constprop.0.isra.0+0x128>
    399c:	011588b3          	add	a7,a1,a7
    39a0:	0004d337          	lui	t1,0x4d
    39a4:	11136463          	bltu	t1,a7,3aac <game_spawn.constprop.0.isra.0+0x128>
    39a8:	00004337          	lui	t1,0x4
    39ac:	00660e33          	add	t3,a2,t1
    39b0:	000088b7          	lui	a7,0x8
    39b4:	0fc8ec63          	bltu	a7,t3,3aac <game_spawn.constprop.0.isra.0+0x128>
    39b8:	00668333          	add	t1,a3,t1
    39bc:	0e68e863          	bltu	a7,t1,3aac <game_spawn.constprop.0.isra.0+0x128>
    39c0:	00005eb7          	lui	t4,0x5
    39c4:	644e8e93          	addi	t4,t4,1604 # 5644 <game>
    39c8:	00012e37          	lui	t3,0x12
    39cc:	01ce8e33          	add	t3,t4,t3
    39d0:	036e5303          	lhu	t1,54(t3) # 12036 <game_runtime.c.4a3c6c43+0xa762>
    39d4:	0c030e63          	beqz	t1,3ab0 <game_spawn.constprop.0.isra.0+0x12c>
    39d8:	fff30313          	addi	t1,t1,-1 # 3fff <service_frame+0x223>
    39dc:	01031f13          	slli	t5,t1,0x10
    39e0:	00009337          	lui	t1,0x9
    39e4:	010f5f13          	srli	t5,t5,0x10
    39e8:	80030313          	addi	t1,t1,-2048 # 8800 <game_runtime.c.4a3c6c43+0xf2c>
    39ec:	006f0333          	add	t1,t5,t1
    39f0:	00131313          	slli	t1,t1,0x1
    39f4:	006e8333          	add	t1,t4,t1
    39f8:	00035383          	lhu	t2,0(t1)
    39fc:	ff010113          	addi	sp,sp,-16
    3a00:	00812623          	sw	s0,12(sp)
    3a04:	00539f93          	slli	t6,t2,0x5
    3a08:	01fe8333          	add	t1,t4,t6
    3a0c:	01032283          	lw	t0,16(t1)
    3a10:	00200437          	lui	s0,0x200
    3a14:	fff40413          	addi	s0,s0,-1 # 1fffff <__freertos_irq_stack_top+0x1e796f>
    3a18:	00128293          	addi	t0,t0,1
    3a1c:	0282f2b3          	remu	t0,t0,s0
    3a20:	00e31a23          	sh	a4,20(t1)
    3a24:	00005737          	lui	a4,0x5
    3a28:	00d32623          	sw	a3,12(t1)
    3a2c:	010f8f93          	addi	t6,t6,16
    3a30:	00881813          	slli	a6,a6,0x8
    3a34:	64e70713          	addi	a4,a4,1614 # 564e <game+0xa>
    3a38:	000056b7          	lui	a3,0x5
    3a3c:	03ee1b23          	sh	t5,54(t3)
    3a40:	00a32023          	sw	a0,0(t1)
    3a44:	00b32223          	sw	a1,4(t1)
    3a48:	00c32423          	sw	a2,8(t1)
    3a4c:	00031b23          	sh	zero,22(t1)
    3a50:	00ef8733          	add	a4,t6,a4
    3a54:	0107e7b3          	or	a5,a5,a6
    3a58:	65068693          	addi	a3,a3,1616 # 5650 <game+0xc>
    3a5c:	00df8fb3          	add	t6,t6,a3
    3a60:	00c12403          	lw	s0,12(sp)
    3a64:	00100693          	li	a3,1
    3a68:	00532823          	sw	t0,16(t1)
    3a6c:	00f71023          	sh	a5,0(a4)
    3a70:	000f9023          	sh	zero,0(t6)
    3a74:	034e5703          	lhu	a4,52(t3)
    3a78:	01ce2783          	lw	a5,28(t3)
    3a7c:	00d30f23          	sb	a3,30(t1)
    3a80:	011708b3          	add	a7,a4,a7
    3a84:	00189893          	slli	a7,a7,0x1
    3a88:	00170693          	addi	a3,a4,1
    3a8c:	011e8eb3          	add	t4,t4,a7
    3a90:	00178793          	addi	a5,a5,1
    3a94:	00e31c23          	sh	a4,24(t1)
    3a98:	02de1a23          	sh	a3,52(t3)
    3a9c:	007e9023          	sh	t2,0(t4)
    3aa0:	00fe2e23          	sw	a5,28(t3)
    3aa4:	01010113          	addi	sp,sp,16
    3aa8:	00008067          	ret
    3aac:	00008067          	ret
    3ab0:	020e2783          	lw	a5,32(t3)
    3ab4:	00178793          	addi	a5,a5,1
    3ab8:	02fe2023          	sw	a5,32(t3)
    3abc:	00008067          	ret

00003ac0 <emit.constprop.0>:
    3ac0:	04058e13          	addi	t3,a1,64
    3ac4:	00058793          	mv	a5,a1
    3ac8:	040e7893          	andi	a7,t3,64
    3acc:	00050813          	mv	a6,a0
    3ad0:	00869593          	slli	a1,a3,0x8
    3ad4:	00861513          	slli	a0,a2,0x8
    3ad8:	03f7f313          	andi	t1,a5,63
    3adc:	00088663          	beqz	a7,3ae8 <emit.constprop.0+0x28>
    3ae0:	04000693          	li	a3,64
    3ae4:	40668333          	sub	t1,a3,t1
    3ae8:	000058b7          	lui	a7,0x5
    3aec:	00888893          	addi	a7,a7,8 # 5008 <sine>
    3af0:	00131313          	slli	t1,t1,0x1
    3af4:	00688333          	add	t1,a7,t1
    3af8:	080e7e13          	andi	t3,t3,128
    3afc:	00031603          	lh	a2,0(t1)
    3b00:	000e0463          	beqz	t3,3b08 <emit.constprop.0+0x48>
    3b04:	40c00633          	neg	a2,a2
    3b08:	0407f693          	andi	a3,a5,64
    3b0c:	02e60633          	mul	a2,a2,a4
    3b10:	03f7f313          	andi	t1,a5,63
    3b14:	00068663          	beqz	a3,3b20 <emit.constprop.0+0x60>
    3b18:	04000693          	li	a3,64
    3b1c:	40668333          	sub	t1,a3,t1
    3b20:	00131313          	slli	t1,t1,0x1
    3b24:	006888b3          	add	a7,a7,t1
    3b28:	0807f793          	andi	a5,a5,128
    3b2c:	00089683          	lh	a3,0(a7)
    3b30:	00078463          	beqz	a5,3b38 <emit.constprop.0+0x78>
    3b34:	40d006b3          	neg	a3,a3
    3b38:	02e686b3          	mul	a3,a3,a4
    3b3c:	0ff87813          	zext.b	a6,a6
    3b40:	00000793          	li	a5,0
    3b44:	1e000713          	li	a4,480
    3b48:	e3dff06f          	j	3984 <game_spawn.constprop.0.isra.0>

00003b4c <bsp_printf>:
    3b4c:	f9010113          	addi	sp,sp,-112
    3b50:	05212023          	sw	s2,64(sp)
    3b54:	04112623          	sw	ra,76(sp)
    3b58:	04812423          	sw	s0,72(sp)
    3b5c:	04912223          	sw	s1,68(sp)
    3b60:	03312e23          	sw	s3,60(sp)
    3b64:	03412c23          	sw	s4,56(sp)
    3b68:	03512a23          	sw	s5,52(sp)
    3b6c:	00050913          	mv	s2,a0
    3b70:	00054503          	lbu	a0,0(a0) # e1000 <__freertos_irq_stack_top+0xc8970>
    3b74:	06f12223          	sw	a5,100(sp)
    3b78:	05410793          	addi	a5,sp,84
    3b7c:	04b12a23          	sw	a1,84(sp)
    3b80:	04c12c23          	sw	a2,88(sp)
    3b84:	04d12e23          	sw	a3,92(sp)
    3b88:	06e12023          	sw	a4,96(sp)
    3b8c:	07012423          	sw	a6,104(sp)
    3b90:	07112623          	sw	a7,108(sp)
    3b94:	00f12623          	sw	a5,12(sp)
    3b98:	04050263          	beqz	a0,3bdc <bsp_printf+0x90>
    3b9c:	00005a37          	lui	s4,0x5
    3ba0:	00000493          	li	s1,0
    3ba4:	02500993          	li	s3,37
    3ba8:	02000a93          	li	s5,32
    3bac:	f30a0a13          	addi	s4,s4,-208 # 4f30 <_data+0x164>
    3bb0:	f8010437          	lui	s0,0xf8010
    3bb4:	05350663          	beq	a0,s3,3c00 <bsp_printf+0xb4>
    3bb8:	00442783          	lw	a5,4(s0) # f8010004 <__freertos_irq_stack_top+0xf7ff7974>
    3bbc:	0107d793          	srli	a5,a5,0x10
    3bc0:	0ff7f793          	zext.b	a5,a5
    3bc4:	fe078ae3          	beqz	a5,3bb8 <bsp_printf+0x6c>
    3bc8:	00a42023          	sw	a0,0(s0)
    3bcc:	00148493          	addi	s1,s1,1
    3bd0:	009907b3          	add	a5,s2,s1
    3bd4:	0007c503          	lbu	a0,0(a5)
    3bd8:	fc051ee3          	bnez	a0,3bb4 <bsp_printf+0x68>
    3bdc:	04c12083          	lw	ra,76(sp)
    3be0:	04812403          	lw	s0,72(sp)
    3be4:	04412483          	lw	s1,68(sp)
    3be8:	04012903          	lw	s2,64(sp)
    3bec:	03c12983          	lw	s3,60(sp)
    3bf0:	03812a03          	lw	s4,56(sp)
    3bf4:	03412a83          	lw	s5,52(sp)
    3bf8:	07010113          	addi	sp,sp,112
    3bfc:	00008067          	ret
    3c00:	00148493          	addi	s1,s1,1
    3c04:	009907b3          	add	a5,s2,s1
    3c08:	0007c783          	lbu	a5,0(a5)
    3c0c:	fc0780e3          	beqz	a5,3bcc <bsp_printf+0x80>
    3c10:	fa878793          	addi	a5,a5,-88
    3c14:	0ff7f793          	zext.b	a5,a5
    3c18:	fefae4e3          	bltu	s5,a5,3c00 <bsp_printf+0xb4>
    3c1c:	00279793          	slli	a5,a5,0x2
    3c20:	014787b3          	add	a5,a5,s4
    3c24:	0007a783          	lw	a5,0(a5)
    3c28:	00078067          	jr	a5
    3c2c:	00c12783          	lw	a5,12(sp)
    3c30:	000055b7          	lui	a1,0x5
    3c34:	01c00693          	li	a3,28
    3c38:	0007a803          	lw	a6,0(a5)
    3c3c:	00478793          	addi	a5,a5,4
    3c40:	00f12623          	sw	a5,12(sp)
    3c44:	e1858593          	addi	a1,a1,-488 # 4e18 <_data+0x4c>
    3c48:	f8010737          	lui	a4,0xf8010
    3c4c:	ffc00513          	li	a0,-4
    3c50:	00d857b3          	srl	a5,a6,a3
    3c54:	00f7f793          	andi	a5,a5,15
    3c58:	00f587b3          	add	a5,a1,a5
    3c5c:	0007c603          	lbu	a2,0(a5)
    3c60:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff7974>
    3c64:	0107d793          	srli	a5,a5,0x10
    3c68:	0ff7f793          	zext.b	a5,a5
    3c6c:	fe078ae3          	beqz	a5,3c60 <bsp_printf+0x114>
    3c70:	00c72023          	sw	a2,0(a4)
    3c74:	ffc68693          	addi	a3,a3,-4
    3c78:	fca69ce3          	bne	a3,a0,3c50 <bsp_printf+0x104>
    3c7c:	f51ff06f          	j	3bcc <bsp_printf+0x80>
    3c80:	00c12783          	lw	a5,12(sp)
    3c84:	0007a503          	lw	a0,0(a5)
    3c88:	00478793          	addi	a5,a5,4
    3c8c:	00f12623          	sw	a5,12(sp)
    3c90:	c11ff0ef          	jal	ra,38a0 <_putchar_s>
    3c94:	f39ff06f          	j	3bcc <bsp_printf+0x80>
    3c98:	00005537          	lui	a0,0x5
    3c9c:	dcc50513          	addi	a0,a0,-564 # 4dcc <_data>
    3ca0:	c01ff0ef          	jal	ra,38a0 <_putchar_s>
    3ca4:	f29ff06f          	j	3bcc <bsp_printf+0x80>
    3ca8:	00c12703          	lw	a4,12(sp)
    3cac:	00072783          	lw	a5,0(a4)
    3cb0:	00470713          	addi	a4,a4,4
    3cb4:	00e12623          	sw	a4,12(sp)
    3cb8:	0c07ce63          	bltz	a5,3d94 <main.c.f9ff5064+0x2d>
    3cbc:	01010593          	addi	a1,sp,16
    3cc0:	00058713          	mv	a4,a1
    3cc4:	00a00613          	li	a2,10
    3cc8:	00079463          	bnez	a5,3cd0 <bsp_printf+0x184>
    3ccc:	0ab71063          	bne	a4,a1,3d6c <main.c.f9ff5064+0x5>
    3cd0:	02c7e6b3          	rem	a3,a5,a2
    3cd4:	00170713          	addi	a4,a4,1
    3cd8:	03068693          	addi	a3,a3,48
    3cdc:	02c7c7b3          	div	a5,a5,a2
    3ce0:	fed70fa3          	sb	a3,-1(a4)
    3ce4:	fe5ff06f          	j	3cc8 <bsp_printf+0x17c>
    3ce8:	00c12783          	lw	a5,12(sp)
    3cec:	f8010737          	lui	a4,0xf8010
    3cf0:	0007a683          	lw	a3,0(a5)
    3cf4:	00478793          	addi	a5,a5,4
    3cf8:	00f12623          	sw	a5,12(sp)
    3cfc:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff7974>
    3d00:	0107d793          	srli	a5,a5,0x10
    3d04:	0ff7f793          	zext.b	a5,a5
    3d08:	fe078ae3          	beqz	a5,3cfc <bsp_printf+0x1b0>
    3d0c:	0ff6f793          	zext.b	a5,a3
    3d10:	00f72023          	sw	a5,0(a4)
    3d14:	eb9ff06f          	j	3bcc <bsp_printf+0x80>
    3d18:	00c12783          	lw	a5,12(sp)
    3d1c:	000055b7          	lui	a1,0x5
    3d20:	01c00693          	li	a3,28
    3d24:	0007a803          	lw	a6,0(a5)
    3d28:	00478793          	addi	a5,a5,4
    3d2c:	00f12623          	sw	a5,12(sp)
    3d30:	e2c58593          	addi	a1,a1,-468 # 4e2c <_data+0x60>
    3d34:	f8010737          	lui	a4,0xf8010
    3d38:	ffc00513          	li	a0,-4
    3d3c:	00d857b3          	srl	a5,a6,a3
    3d40:	00f7f793          	andi	a5,a5,15
    3d44:	00f587b3          	add	a5,a1,a5
    3d48:	0007c603          	lbu	a2,0(a5)
    3d4c:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff7974>
    3d50:	0107d793          	srli	a5,a5,0x10
    3d54:	0ff7f793          	zext.b	a5,a5
    3d58:	fe078ae3          	beqz	a5,3d4c <bsp_printf+0x200>
    3d5c:	00c72023          	sw	a2,0(a4)
    3d60:	ffc68693          	addi	a3,a3,-4
    3d64:	fca69ce3          	bne	a3,a0,3d3c <bsp_printf+0x1f0>
    3d68:	e65ff06f          	j	3bcc <bsp_printf+0x80>
    3d6c:	f80106b7          	lui	a3,0xf8010
    3d70:	fff74603          	lbu	a2,-1(a4)
    3d74:	fff70713          	addi	a4,a4,-1
    3d78:	0046a783          	lw	a5,4(a3) # f8010004 <__freertos_irq_stack_top+0xf7ff7974>
    3d7c:	0107d793          	srli	a5,a5,0x10
    3d80:	0ff7f793          	zext.b	a5,a5
    3d84:	fe078ae3          	beqz	a5,3d78 <main.c.f9ff5064+0x11>
    3d88:	00c6a023          	sw	a2,0(a3)
    3d8c:	feb712e3          	bne	a4,a1,3d70 <main.c.f9ff5064+0x9>
    3d90:	e3dff06f          	j	3bcc <bsp_printf+0x80>
    3d94:	f80106b7          	lui	a3,0xf8010
    3d98:	0046a703          	lw	a4,4(a3) # f8010004 <__freertos_irq_stack_top+0xf7ff7974>
    3d9c:	01075713          	srli	a4,a4,0x10
    3da0:	0ff77713          	zext.b	a4,a4
    3da4:	fe070ae3          	beqz	a4,3d98 <main.c.f9ff5064+0x31>
    3da8:	02d00713          	li	a4,45
    3dac:	00e6a023          	sw	a4,0(a3)
    3db0:	40f007b3          	neg	a5,a5
    3db4:	f09ff06f          	j	3cbc <bsp_printf+0x170>

00003db8 <stop>:
    3db8:	00050593          	mv	a1,a0
    3dbc:	00005537          	lui	a0,0x5
    3dc0:	ff010113          	addi	sp,sp,-16
    3dc4:	e4050513          	addi	a0,a0,-448 # 4e40 <_data+0x74>
    3dc8:	00112623          	sw	ra,12(sp)
    3dcc:	d81ff0ef          	jal	ra,3b4c <bsp_printf>
    3dd0:	00000013          	nop
    3dd4:	00000013          	nop
    3dd8:	ff9ff06f          	j	3dd0 <engine.c.abacf3a2+0x15>

00003ddc <service_frame>:
    3ddc:	00852783          	lw	a5,8(a0)
    3de0:	ef010113          	addi	sp,sp,-272
    3de4:	11212023          	sw	s2,256(sp)
    3de8:	10112623          	sw	ra,268(sp)
    3dec:	10812423          	sw	s0,264(sp)
    3df0:	10912223          	sw	s1,260(sp)
    3df4:	0f312e23          	sw	s3,252(sp)
    3df8:	0f412c23          	sw	s4,248(sp)
    3dfc:	0f512a23          	sw	s5,244(sp)
    3e00:	0f612823          	sw	s6,240(sp)
    3e04:	0f712623          	sw	s7,236(sp)
    3e08:	0f812423          	sw	s8,232(sp)
    3e0c:	0f912223          	sw	s9,228(sp)
    3e10:	0fa12023          	sw	s10,224(sp)
    3e14:	0db12e23          	sw	s11,220(sp)
    3e18:	00050913          	mv	s2,a0
    3e1c:	04079463          	bnez	a5,3e64 <service_frame+0x88>
    3e20:	01c52783          	lw	a5,28(a0)
    3e24:	3c079e63          	bnez	a5,4200 <display.c.d42167d6+0x76>
    3e28:	10c12083          	lw	ra,268(sp)
    3e2c:	10812403          	lw	s0,264(sp)
    3e30:	10412483          	lw	s1,260(sp)
    3e34:	10012903          	lw	s2,256(sp)
    3e38:	0fc12983          	lw	s3,252(sp)
    3e3c:	0f812a03          	lw	s4,248(sp)
    3e40:	0f412a83          	lw	s5,244(sp)
    3e44:	0f012b03          	lw	s6,240(sp)
    3e48:	0ec12b83          	lw	s7,236(sp)
    3e4c:	0e812c03          	lw	s8,232(sp)
    3e50:	0e412c83          	lw	s9,228(sp)
    3e54:	0e012d03          	lw	s10,224(sp)
    3e58:	0dc12d83          	lw	s11,220(sp)
    3e5c:	11010113          	addi	sp,sp,272
    3e60:	00008067          	ret
    3e64:	00c52a03          	lw	s4,12(a0)
    3e68:	82818993          	addi	s3,gp,-2008 # 5380 <slots>
    3e6c:	001a7a13          	andi	s4,s4,1
    3e70:	003a1593          	slli	a1,s4,0x3
    3e74:	00b986b3          	add	a3,s3,a1
    3e78:	0046a703          	lw	a4,4(a3)
    3e7c:	00052503          	lw	a0,0(a0)
    3e80:	60070663          	beqz	a4,448c <display.c.d42167d6+0x302>
    3e84:	00852703          	lw	a4,8(a0)
    3e88:	00277713          	andi	a4,a4,2
    3e8c:	36070063          	beqz	a4,41ec <display.c.d42167d6+0x62>
    3e90:	20052703          	lw	a4,512(a0)
    3e94:	0006a783          	lw	a5,0(a3)
    3e98:	5ef71a63          	bne	a4,a5,448c <display.c.d42167d6+0x302>
    3e9c:	01010793          	addi	a5,sp,16
    3ea0:	40f50633          	sub	a2,a0,a5
    3ea4:	0d010693          	addi	a3,sp,208
    3ea8:	20060613          	addi	a2,a2,512
    3eac:	00f60733          	add	a4,a2,a5
    3eb0:	00072703          	lw	a4,0(a4)
    3eb4:	00478793          	addi	a5,a5,4
    3eb8:	fee7ae23          	sw	a4,-4(a5)
    3ebc:	fed798e3          	bne	a5,a3,3eac <service_frame+0xd0>
    3ec0:	0ff0000f          	fence
    3ec4:	00b985b3          	add	a1,s3,a1
    3ec8:	0005a783          	lw	a5,0(a1)
    3ecc:	00f52c23          	sw	a5,24(a0)
    3ed0:	0ff0000f          	fence
    3ed4:	01812783          	lw	a5,24(sp)
    3ed8:	0005a223          	sw	zero,4(a1)
    3edc:	5a079863          	bnez	a5,448c <display.c.d42167d6+0x302>
    3ee0:	008a1a13          	slli	s4,s4,0x8
    3ee4:	014987b3          	add	a5,s3,s4
    3ee8:	0107a403          	lw	s0,16(a5)
    3eec:	0187a603          	lw	a2,24(a5)
    3ef0:	01412503          	lw	a0,20(sp)
    3ef4:	00241593          	slli	a1,s0,0x2
    3ef8:	01e61613          	slli	a2,a2,0x1e
    3efc:	0025d593          	srli	a1,a1,0x2
    3f00:	01098713          	addi	a4,s3,16
    3f04:	00b66633          	or	a2,a2,a1
    3f08:	014704b3          	add	s1,a4,s4
    3f0c:	58c51463          	bne	a0,a2,4494 <display.c.d42167d6+0x30a>
    3f10:	03412583          	lw	a1,52(sp)
    3f14:	01c12a83          	lw	s5,28(sp)
    3f18:	02012b03          	lw	s6,32(sp)
    3f1c:	0eb7a623          	sw	a1,236(a5)
    3f20:	03812b83          	lw	s7,56(sp)
    3f24:	03c12d03          	lw	s10,60(sp)
    3f28:	04412c83          	lw	s9,68(sp)
    3f2c:	04812c03          	lw	s8,72(sp)
    3f30:	03012503          	lw	a0,48(sp)
    3f34:	04012583          	lw	a1,64(sp)
    3f38:	058a0613          	addi	a2,s4,88
    3f3c:	0357ae23          	sw	s5,60(a5)
    3f40:	0567a023          	sw	s6,64(a5)
    3f44:	0ea7a423          	sw	a0,232(a5)
    3f48:	0f77a823          	sw	s7,240(a5)
    3f4c:	0fa7aa23          	sw	s10,244(a5)
    3f50:	04b7ae23          	sw	a1,92(a5)
    3f54:	0797a023          	sw	s9,96(a5)
    3f58:	0787a223          	sw	s8,100(a5)
    3f5c:	00c70733          	add	a4,a4,a2
    3f60:	05010793          	addi	a5,sp,80
    3f64:	0007a603          	lw	a2,0(a5)
    3f68:	00478793          	addi	a5,a5,4
    3f6c:	00470713          	addi	a4,a4,4
    3f70:	fec72e23          	sw	a2,-4(a4)
    3f74:	fed798e3          	bne	a5,a3,3f64 <service_frame+0x188>
    3f78:	014987b3          	add	a5,s3,s4
    3f7c:	0247a803          	lw	a6,36(a5)
    3f80:	0447ad83          	lw	s11,68(a5)
    3f84:	00080613          	mv	a2,a6
    3f88:	00081463          	bnez	a6,3f90 <service_frame+0x1b4>
    3f8c:	00100613          	li	a2,1
    3f90:	008a9713          	slli	a4,s5,0x8
    3f94:	fff70793          	addi	a5,a4,-1
    3f98:	00c78533          	add	a0,a5,a2
    3f9c:	00173713          	seqz	a4,a4
    3fa0:	018ad593          	srli	a1,s5,0x18
    3fa4:	40e585b3          	sub	a1,a1,a4
    3fa8:	00f537b3          	sltu	a5,a0,a5
    3fac:	00000693          	li	a3,0
    3fb0:	00b785b3          	add	a1,a5,a1
    3fb4:	01012623          	sw	a6,12(sp)
    3fb8:	4e4000ef          	jal	ra,449c <__udivdi3>
    3fbc:	00c12803          	lw	a6,12(sp)
    3fc0:	00058463          	beqz	a1,3fc8 <service_frame+0x1ec>
    3fc4:	fff00513          	li	a0,-1
    3fc8:	2109a683          	lw	a3,528(s3)
    3fcc:	3e069463          	bnez	a3,43b4 <display.c.d42167d6+0x22a>
    3fd0:	20a9aa23          	sw	a0,532(s3)
    3fd4:	2009ac23          	sw	zero,536(s3)
    3fd8:	2009ae23          	sw	zero,540(s3)
    3fdc:	00168693          	addi	a3,a3,1
    3fe0:	20d9a823          	sw	a3,528(s3)
    3fe4:	2409a703          	lw	a4,576(s3)
    3fe8:	01092a23          	sw	a6,20(s2)
    3fec:	00492503          	lw	a0,4(s2)
    3ff0:	2399ac23          	sw	s9,568(s3)
    3ff4:	2289a823          	sw	s0,560(s3)
    3ff8:	2389ae23          	sw	s8,572(s3)
    3ffc:	02c12c83          	lw	s9,44(sp)
    4000:	44070263          	beqz	a4,4444 <display.c.d42167d6+0x2ba>
    4004:	014987b3          	add	a5,s3,s4
    4008:	06c7a783          	lw	a5,108(a5)
    400c:	2509a603          	lw	a2,592(s3)
    4010:	2549a683          	lw	a3,596(s3)
    4014:	2449a583          	lw	a1,580(s3)
    4018:	00c78633          	add	a2,a5,a2
    401c:	00f637b3          	sltu	a5,a2,a5
    4020:	00d786b3          	add	a3,a5,a3
    4024:	00158c13          	addi	s8,a1,1
    4028:	24c9a823          	sw	a2,592(s3)
    402c:	24d9aa23          	sw	a3,596(s3)
    4030:	2589a223          	sw	s8,580(s3)
    4034:	0a0c8a63          	beqz	s9,40e8 <service_frame+0x30c>
    4038:	2489ad83          	lw	s11,584(s3)
    403c:	24c9a703          	lw	a4,588(s3)
    4040:	41bb8db3          	sub	s11,s7,s11
    4044:	01bbb7b3          	sltu	a5,s7,s11
    4048:	40ed0733          	sub	a4,s10,a4
    404c:	40f70833          	sub	a6,a4,a5
    4050:	42f70663          	beq	a4,a5,447c <display.c.d42167d6+0x2f2>
    4054:	01012623          	sw	a6,12(sp)
    4058:	00d667b3          	or	a5,a2,a3
    405c:	08078663          	beqz	a5,40e8 <service_frame+0x30c>
    4060:	01f69713          	slli	a4,a3,0x1f
    4064:	00165793          	srli	a5,a2,0x1
    4068:	02ac05b3          	mul	a1,s8,a0
    406c:	00f767b3          	or	a5,a4,a5
    4070:	0016d893          	srli	a7,a3,0x1
    4074:	02ac3733          	mulhu	a4,s8,a0
    4078:	00f58533          	add	a0,a1,a5
    407c:	00b535b3          	sltu	a1,a0,a1
    4080:	01170733          	add	a4,a4,a7
    4084:	00e585b3          	add	a1,a1,a4
    4088:	414000ef          	jal	ra,449c <__udivdi3>
    408c:	00c12803          	lw	a6,12(sp)
    4090:	038c85b3          	mul	a1,s9,s8
    4094:	001dd713          	srli	a4,s11,0x1
    4098:	01f81793          	slli	a5,a6,0x1f
    409c:	00e7e733          	or	a4,a5,a4
    40a0:	00185893          	srli	a7,a6,0x1
    40a4:	22a9a423          	sw	a0,552(s3)
    40a8:	00080693          	mv	a3,a6
    40ac:	000d8613          	mv	a2,s11
    40b0:	038cb7b3          	mulhu	a5,s9,s8
    40b4:	00e58533          	add	a0,a1,a4
    40b8:	00b535b3          	sltu	a1,a0,a1
    40bc:	011787b3          	add	a5,a5,a7
    40c0:	00f585b3          	add	a1,a1,a5
    40c4:	3d8000ef          	jal	ra,449c <__udivdi3>
    40c8:	00000793          	li	a5,0
    40cc:	00000813          	li	a6,0
    40d0:	22a9a623          	sw	a0,556(s3)
    40d4:	2579a423          	sw	s7,584(s3)
    40d8:	25a9a623          	sw	s10,588(s3)
    40dc:	24f9a823          	sw	a5,592(s3)
    40e0:	2509aa23          	sw	a6,596(s3)
    40e4:	2409a223          	sw	zero,580(s3)
    40e8:	01498533          	add	a0,s3,s4
    40ec:	02852683          	lw	a3,40(a0)
    40f0:	03452783          	lw	a5,52(a0)
    40f4:	03852603          	lw	a2,56(a0)
    40f8:	04852803          	lw	a6,72(a0)
    40fc:	00f687b3          	add	a5,a3,a5
    4100:	01578733          	add	a4,a5,s5
    4104:	00f735b3          	sltu	a1,a4,a5
    4108:	00d7b6b3          	sltu	a3,a5,a3
    410c:	00c70633          	add	a2,a4,a2
    4110:	00d586b3          	add	a3,a1,a3
    4114:	00e63733          	sltu	a4,a2,a4
    4118:	00d70733          	add	a4,a4,a3
    411c:	00100593          	li	a1,1
    4120:	00071463          	bnez	a4,4128 <service_frame+0x34c>
    4124:	00c835b3          	sltu	a1,a6,a2
    4128:	014986b3          	add	a3,s3,s4
    412c:	0706a703          	lw	a4,112(a3)
    4130:	07c6a303          	lw	t1,124(a3)
    4134:	0786a883          	lw	a7,120(a3)
    4138:	0806a603          	lw	a2,128(a3)
    413c:	00670733          	add	a4,a4,t1
    4140:	00f837b3          	sltu	a5,a6,a5
    4144:	01170733          	add	a4,a4,a7
    4148:	00c70733          	add	a4,a4,a2
    414c:	04b52623          	sw	a1,76(a0)
    4150:	04f6a823          	sw	a5,80(a3)
    4154:	001ad613          	srli	a2,s5,0x1
    4158:	00e67663          	bgeu	a2,a4,4164 <service_frame+0x388>
    415c:	0027e793          	ori	a5,a5,2
    4160:	04f6a823          	sw	a5,80(a3)
    4164:	01587a63          	bgeu	a6,s5,4178 <service_frame+0x39c>
    4168:	01498733          	add	a4,s3,s4
    416c:	05072783          	lw	a5,80(a4)
    4170:	0047e793          	ori	a5,a5,4
    4174:	04f72823          	sw	a5,80(a4)
    4178:	01687a63          	bgeu	a6,s6,418c <display.c.d42167d6+0x2>
    417c:	01498733          	add	a4,s3,s4
    4180:	05072783          	lw	a5,80(a4)
    4184:	0087e793          	ori	a5,a5,8
    4188:	04f72823          	sw	a5,80(a4)
    418c:	fff40613          	addi	a2,s0,-1
    4190:	7ff67613          	andi	a2,a2,2047
    4194:	00861613          	slli	a2,a2,0x8
    4198:	00a00537          	lui	a0,0xa00
    419c:	40960633          	sub	a2,a2,s1
    41a0:	04050713          	addi	a4,a0,64 # a00040 <__freertos_irq_stack_top+0x9e79b0>
    41a4:	00048793          	mv	a5,s1
    41a8:	10048593          	addi	a1,s1,256
    41ac:	00e60633          	add	a2,a2,a4
    41b0:	0007a683          	lw	a3,0(a5)
    41b4:	00f60733          	add	a4,a2,a5
    41b8:	00478793          	addi	a5,a5,4
    41bc:	00d72023          	sw	a3,0(a4)
    41c0:	fef598e3          	bne	a1,a5,41b0 <display.c.d42167d6+0x26>
    41c4:	0330000f          	fence	rw,rw
    41c8:	01498a33          	add	s4,s3,s4
    41cc:	010a2783          	lw	a5,16(s4)
    41d0:	00f52623          	sw	a5,12(a0)
    41d4:	00c92703          	lw	a4,12(s2)
    41d8:	00892783          	lw	a5,8(s2)
    41dc:	00170713          	addi	a4,a4,1
    41e0:	fff78793          	addi	a5,a5,-1
    41e4:	00e92623          	sw	a4,12(s2)
    41e8:	00f92423          	sw	a5,8(s2)
    41ec:	01c92703          	lw	a4,28(s2)
    41f0:	c2070ce3          	beqz	a4,3e28 <service_frame+0x4c>
    41f4:	00100713          	li	a4,1
    41f8:	c2f768e3          	bltu	a4,a5,3e28 <service_frame+0x4c>
    41fc:	0080006f          	j	4204 <display.c.d42167d6+0x7a>
    4200:	82818993          	addi	s3,gp,-2008 # 5380 <slots>
    4204:	01892503          	lw	a0,24(s2)
    4208:	01092803          	lw	a6,16(s2)
    420c:	f8b0c8b7          	lui	a7,0xf8b0c
    4210:	00151713          	slli	a4,a0,0x1
    4214:	00851313          	slli	t1,a0,0x8
    4218:	00a707b3          	add	a5,a4,a0
    421c:	006986b3          	add	a3,s3,t1
    4220:	00479793          	slli	a5,a5,0x4
    4224:	0186a603          	lw	a2,24(a3)
    4228:	00f987b3          	add	a5,s3,a5
    422c:	00180813          	addi	a6,a6,1
    4230:	2867c583          	lbu	a1,646(a5)
    4234:	00281693          	slli	a3,a6,0x2
    4238:	ff88a883          	lw	a7,-8(a7) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3968>
    423c:	01e61613          	slli	a2,a2,0x1e
    4240:	0026d693          	srli	a3,a3,0x2
    4244:	00100e93          	li	t4,1
    4248:	00092e03          	lw	t3,0(s2)
    424c:	00d66633          	or	a2,a2,a3
    4250:	22beea63          	bltu	t4,a1,4484 <display.c.d42167d6+0x2fa>
    4254:	2877c683          	lbu	a3,647(a5)
    4258:	22069663          	bnez	a3,4484 <display.c.d42167d6+0x2fa>
    425c:	25c7ae83          	lw	t4,604(a5)
    4260:	220e8263          	beqz	t4,4484 <display.c.d42167d6+0x2fa>
    4264:	2607a403          	lw	s0,608(a5)
    4268:	00010fb7          	lui	t6,0x10
    426c:	ffef8693          	addi	a3,t6,-2 # fffe <game_runtime.c.4a3c6c43+0x872a>
    4270:	fff40f13          	addi	t5,s0,-1
    4274:	21e6e863          	bltu	a3,t5,4484 <display.c.d42167d6+0x2fa>
    4278:	21fef663          	bgeu	t4,t6,4484 <display.c.d42167d6+0x2fa>
    427c:	2647af03          	lw	t5,612(a5)
    4280:	001e9693          	slli	a3,t4,0x1
    4284:	20df6063          	bltu	t5,a3,4484 <display.c.d42167d6+0x2fa>
    4288:	2687a383          	lw	t2,616(a5)
    428c:	2707a283          	lw	t0,624(a5)
    4290:	007f66b3          	or	a3,t5,t2
    4294:	0056e6b3          	or	a3,a3,t0
    4298:	00f6f693          	andi	a3,a3,15
    429c:	1e069463          	bnez	a3,4484 <display.c.d42167d6+0x2fa>
    42a0:	26c7a483          	lw	s1,620(a5)
    42a4:	1e9fe063          	bltu	t6,s1,4484 <display.c.d42167d6+0x2fa>
    42a8:	2787aa03          	lw	s4,632(a5)
    42ac:	27c7af83          	lw	t6,636(a5)
    42b0:	00058863          	beqz	a1,42c0 <display.c.d42167d6+0x136>
    42b4:	014fe7b3          	or	a5,t6,s4
    42b8:	00f7f793          	andi	a5,a5,15
    42bc:	1c079463          	bnez	a5,4484 <display.c.d42167d6+0x2fa>
    42c0:	00a70733          	add	a4,a4,a0
    42c4:	00471713          	slli	a4,a4,0x4
    42c8:	00e98733          	add	a4,s3,a4
    42cc:	28072783          	lw	a5,640(a4)
    42d0:	28475b03          	lhu	s6,644(a4)
    42d4:	27472a83          	lw	s5,628(a4)
    42d8:	008e2683          	lw	a3,8(t3)
    42dc:	0015c713          	xori	a4,a1,1
    42e0:	04f12223          	sw	a5,68(sp)
    42e4:	00e12823          	sw	a4,16(sp)
    42e8:	00c12a23          	sw	a2,20(sp)
    42ec:	00012c23          	sw	zero,24(sp)
    42f0:	01d12e23          	sw	t4,28(sp)
    42f4:	02812023          	sw	s0,32(sp)
    42f8:	03e12223          	sw	t5,36(sp)
    42fc:	03612423          	sw	s6,40(sp)
    4300:	02712623          	sw	t2,44(sp)
    4304:	02912823          	sw	s1,48(sp)
    4308:	02512a23          	sw	t0,52(sp)
    430c:	03512c23          	sw	s5,56(sp)
    4310:	03412e23          	sw	s4,60(sp)
    4314:	05f12023          	sw	t6,64(sp)
    4318:	04012423          	sw	zero,72(sp)
    431c:	04012623          	sw	zero,76(sp)
    4320:	0046f793          	andi	a5,a3,4
    4324:	16079063          	bnez	a5,4484 <display.c.d42167d6+0x2fa>
    4328:	00351513          	slli	a0,a0,0x3
    432c:	00a987b3          	add	a5,s3,a0
    4330:	0047a783          	lw	a5,4(a5)
    4334:	ae079ae3          	bnez	a5,3e28 <service_frame+0x4c>
    4338:	0016f693          	andi	a3,a3,1
    433c:	ae0686e3          	beqz	a3,3e28 <service_frame+0x4c>
    4340:	01010793          	addi	a5,sp,16
    4344:	40fe0633          	sub	a2,t3,a5
    4348:	05010593          	addi	a1,sp,80
    434c:	10060613          	addi	a2,a2,256
    4350:	0007a683          	lw	a3,0(a5)
    4354:	00f60733          	add	a4,a2,a5
    4358:	00478793          	addi	a5,a5,4
    435c:	00d72023          	sw	a3,0(a4)
    4360:	fef598e3          	bne	a1,a5,4350 <display.c.d42167d6+0x1c6>
    4364:	0ff0000f          	fence
    4368:	00100713          	li	a4,1
    436c:	00ee2823          	sw	a4,16(t3)
    4370:	0ff0000f          	fence
    4374:	014e2683          	lw	a3,20(t3)
    4378:	00a987b3          	add	a5,s3,a0
    437c:	00e7a223          	sw	a4,4(a5)
    4380:	00d7a023          	sw	a3,0(a5)
    4384:	f8b0c7b7          	lui	a5,0xf8b0c
    4388:	ff87a683          	lw	a3,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3968>
    438c:	00892703          	lw	a4,8(s2)
    4390:	006987b3          	add	a5,s3,t1
    4394:	411686b3          	sub	a3,a3,a7
    4398:	02d7ac23          	sw	a3,56(a5)
    439c:	0107a823          	sw	a6,16(a5)
    43a0:	00170793          	addi	a5,a4,1
    43a4:	01092823          	sw	a6,16(s2)
    43a8:	00f92423          	sw	a5,8(s2)
    43ac:	00092e23          	sw	zero,28(s2)
    43b0:	a79ff06f          	j	3e28 <service_frame+0x4c>
    43b4:	2149a603          	lw	a2,532(s3)
    43b8:	fff00893          	li	a7,-1
    43bc:	00361593          	slli	a1,a2,0x3
    43c0:	40c58733          	sub	a4,a1,a2
    43c4:	00a707b3          	add	a5,a4,a0
    43c8:	00e5b5b3          	sltu	a1,a1,a4
    43cc:	01d65613          	srli	a2,a2,0x1d
    43d0:	00e7b733          	sltu	a4,a5,a4
    43d4:	40b60633          	sub	a2,a2,a1
    43d8:	00c70733          	add	a4,a4,a2
    43dc:	01d71713          	slli	a4,a4,0x1d
    43e0:	0037d793          	srli	a5,a5,0x3
    43e4:	00f767b3          	or	a5,a4,a5
    43e8:	20f9aa23          	sw	a5,532(s3)
    43ec:	051d8663          	beq	s11,a7,4438 <display.c.d42167d6+0x2ae>
    43f0:	21c9a703          	lw	a4,540(s3)
    43f4:	00371613          	slli	a2,a4,0x3
    43f8:	40e607b3          	sub	a5,a2,a4
    43fc:	00f63633          	sltu	a2,a2,a5
    4400:	01d75713          	srli	a4,a4,0x1d
    4404:	40c70633          	sub	a2,a4,a2
    4408:	055df863          	bgeu	s11,s5,4458 <display.c.d42167d6+0x2ce>
    440c:	41ba8db3          	sub	s11,s5,s11
    4410:	00fd87b3          	add	a5,s11,a5
    4414:	2209a583          	lw	a1,544(s3)
    4418:	01b7b733          	sltu	a4,a5,s11
    441c:	00c70733          	add	a4,a4,a2
    4420:	01d71713          	slli	a4,a4,0x1d
    4424:	0037d793          	srli	a5,a5,0x3
    4428:	00f767b3          	or	a5,a4,a5
    442c:	00158713          	addi	a4,a1,1
    4430:	20f9ae23          	sw	a5,540(s3)
    4434:	22e9a023          	sw	a4,544(s3)
    4438:	fff00793          	li	a5,-1
    443c:	baf684e3          	beq	a3,a5,3fe4 <service_frame+0x208>
    4440:	b9dff06f          	j	3fdc <service_frame+0x200>
    4444:	00100793          	li	a5,1
    4448:	24f9a023          	sw	a5,576(s3)
    444c:	2579a423          	sw	s7,584(s3)
    4450:	25a9a623          	sw	s10,588(s3)
    4454:	c95ff06f          	j	40e8 <service_frame+0x30c>
    4458:	415d8db3          	sub	s11,s11,s5
    445c:	00fd8733          	add	a4,s11,a5
    4460:	01b737b3          	sltu	a5,a4,s11
    4464:	00c787b3          	add	a5,a5,a2
    4468:	01d79793          	slli	a5,a5,0x1d
    446c:	00375713          	srli	a4,a4,0x3
    4470:	00e7e733          	or	a4,a5,a4
    4474:	20e9ae23          	sw	a4,540(s3)
    4478:	fc1ff06f          	j	4438 <display.c.d42167d6+0x2ae>
    447c:	c79de6e3          	bltu	s11,s9,40e8 <service_frame+0x30c>
    4480:	bd5ff06f          	j	4054 <service_frame+0x278>
    4484:	01000513          	li	a0,16
    4488:	931ff0ef          	jal	ra,3db8 <stop>
    448c:	00900513          	li	a0,9
    4490:	929ff0ef          	jal	ra,3db8 <stop>
    4494:	00a00513          	li	a0,10
    4498:	921ff0ef          	jal	ra,3db8 <stop>

0000449c <__udivdi3>:
    449c:	00060813          	mv	a6,a2
    44a0:	00050893          	mv	a7,a0
    44a4:	00058713          	mv	a4,a1
    44a8:	0e069263          	bnez	a3,458c <scene_bins.c.2126d4f8+0x2>
    44ac:	14c5f263          	bgeu	a1,a2,45f0 <scene_bins.c.2126d4f8+0x66>
    44b0:	000107b7          	lui	a5,0x10
    44b4:	20f66263          	bltu	a2,a5,46b8 <scene_bins.c.2126d4f8+0x12e>
    44b8:	010007b7          	lui	a5,0x1000
    44bc:	00f637b3          	sltu	a5,a2,a5
    44c0:	40f007b3          	neg	a5,a5
    44c4:	ff87f793          	andi	a5,a5,-8
    44c8:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe7988>
    44cc:	00f65333          	srl	t1,a2,a5
    44d0:	00001697          	auipc	a3,0x1
    44d4:	d9468693          	addi	a3,a3,-620 # 5264 <__clz_tab>
    44d8:	006686b3          	add	a3,a3,t1
    44dc:	0006c683          	lbu	a3,0(a3)
    44e0:	02000313          	li	t1,32
    44e4:	00f687b3          	add	a5,a3,a5
    44e8:	40f306b3          	sub	a3,t1,a5
    44ec:	00f30c63          	beq	t1,a5,4504 <__udivdi3+0x68>
    44f0:	00d59733          	sll	a4,a1,a3
    44f4:	00f557b3          	srl	a5,a0,a5
    44f8:	00d61833          	sll	a6,a2,a3
    44fc:	00e7e733          	or	a4,a5,a4
    4500:	00d518b3          	sll	a7,a0,a3
    4504:	01085613          	srli	a2,a6,0x10
    4508:	02c75533          	divu	a0,a4,a2
    450c:	01081693          	slli	a3,a6,0x10
    4510:	0106d693          	srli	a3,a3,0x10
    4514:	0108d793          	srli	a5,a7,0x10
    4518:	02c77733          	remu	a4,a4,a2
    451c:	02a685b3          	mul	a1,a3,a0
    4520:	01071713          	slli	a4,a4,0x10
    4524:	00e7e7b3          	or	a5,a5,a4
    4528:	00b7fc63          	bgeu	a5,a1,4540 <__udivdi3+0xa4>
    452c:	00f807b3          	add	a5,a6,a5
    4530:	fff50713          	addi	a4,a0,-1
    4534:	0107e463          	bltu	a5,a6,453c <__udivdi3+0xa0>
    4538:	40b7e263          	bltu	a5,a1,493c <scene_bins.c.2126d4f8+0x3b2>
    453c:	00070513          	mv	a0,a4
    4540:	40b787b3          	sub	a5,a5,a1
    4544:	02c7d733          	divu	a4,a5,a2
    4548:	01089893          	slli	a7,a7,0x10
    454c:	0108d893          	srli	a7,a7,0x10
    4550:	02c7f7b3          	remu	a5,a5,a2
    4554:	02e686b3          	mul	a3,a3,a4
    4558:	01079793          	slli	a5,a5,0x10
    455c:	00f8e8b3          	or	a7,a7,a5
    4560:	00d8fe63          	bgeu	a7,a3,457c <__udivdi3+0xe0>
    4564:	011808b3          	add	a7,a6,a7
    4568:	fff70793          	addi	a5,a4,-1
    456c:	0108e663          	bltu	a7,a6,4578 <__udivdi3+0xdc>
    4570:	ffe70713          	addi	a4,a4,-2
    4574:	00d8e463          	bltu	a7,a3,457c <__udivdi3+0xe0>
    4578:	00078713          	mv	a4,a5
    457c:	01051513          	slli	a0,a0,0x10
    4580:	00e56533          	or	a0,a0,a4
    4584:	00000593          	li	a1,0
    4588:	00008067          	ret
    458c:	00d5f863          	bgeu	a1,a3,459c <scene_bins.c.2126d4f8+0x12>
    4590:	00000593          	li	a1,0
    4594:	00000513          	li	a0,0
    4598:	00008067          	ret
    459c:	000107b7          	lui	a5,0x10
    45a0:	1ef6ea63          	bltu	a3,a5,4794 <scene_bins.c.2126d4f8+0x20a>
    45a4:	010007b7          	lui	a5,0x1000
    45a8:	00f6b7b3          	sltu	a5,a3,a5
    45ac:	40f007b3          	neg	a5,a5
    45b0:	ff87f793          	andi	a5,a5,-8
    45b4:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe7988>
    45b8:	00f6d833          	srl	a6,a3,a5
    45bc:	00001717          	auipc	a4,0x1
    45c0:	ca870713          	addi	a4,a4,-856 # 5264 <__clz_tab>
    45c4:	01070733          	add	a4,a4,a6
    45c8:	00074703          	lbu	a4,0(a4)
    45cc:	02000893          	li	a7,32
    45d0:	00f70733          	add	a4,a4,a5
    45d4:	40e88833          	sub	a6,a7,a4
    45d8:	1ee89663          	bne	a7,a4,47c4 <scene_bins.c.2126d4f8+0x23a>
    45dc:	32b6e463          	bltu	a3,a1,4904 <scene_bins.c.2126d4f8+0x37a>
    45e0:	00c53533          	sltu	a0,a0,a2
    45e4:	00154513          	xori	a0,a0,1
    45e8:	00000593          	li	a1,0
    45ec:	00008067          	ret
    45f0:	0c060c63          	beqz	a2,46c8 <scene_bins.c.2126d4f8+0x13e>
    45f4:	000107b7          	lui	a5,0x10
    45f8:	2ef67c63          	bgeu	a2,a5,48f0 <scene_bins.c.2126d4f8+0x366>
    45fc:	10063713          	sltiu	a4,a2,256
    4600:	00174713          	xori	a4,a4,1
    4604:	00371713          	slli	a4,a4,0x3
    4608:	00e656b3          	srl	a3,a2,a4
    460c:	00001797          	auipc	a5,0x1
    4610:	c5878793          	addi	a5,a5,-936 # 5264 <__clz_tab>
    4614:	00d787b3          	add	a5,a5,a3
    4618:	0007c783          	lbu	a5,0(a5)
    461c:	02000693          	li	a3,32
    4620:	00e787b3          	add	a5,a5,a4
    4624:	40f68eb3          	sub	t4,a3,a5
    4628:	0cf69463          	bne	a3,a5,46f0 <scene_bins.c.2126d4f8+0x166>
    462c:	40c587b3          	sub	a5,a1,a2
    4630:	01065693          	srli	a3,a2,0x10
    4634:	01061613          	slli	a2,a2,0x10
    4638:	01065613          	srli	a2,a2,0x10
    463c:	00100593          	li	a1,1
    4640:	02d7d533          	divu	a0,a5,a3
    4644:	0108d713          	srli	a4,a7,0x10
    4648:	02d7f7b3          	remu	a5,a5,a3
    464c:	02c50333          	mul	t1,a0,a2
    4650:	01079793          	slli	a5,a5,0x10
    4654:	00f767b3          	or	a5,a4,a5
    4658:	0067fc63          	bgeu	a5,t1,4670 <scene_bins.c.2126d4f8+0xe6>
    465c:	00f807b3          	add	a5,a6,a5
    4660:	fff50713          	addi	a4,a0,-1
    4664:	0107e463          	bltu	a5,a6,466c <scene_bins.c.2126d4f8+0xe2>
    4668:	2c67e463          	bltu	a5,t1,4930 <scene_bins.c.2126d4f8+0x3a6>
    466c:	00070513          	mv	a0,a4
    4670:	406787b3          	sub	a5,a5,t1
    4674:	02d7d733          	divu	a4,a5,a3
    4678:	01089893          	slli	a7,a7,0x10
    467c:	0108d893          	srli	a7,a7,0x10
    4680:	02d7f7b3          	remu	a5,a5,a3
    4684:	02c70633          	mul	a2,a4,a2
    4688:	01079793          	slli	a5,a5,0x10
    468c:	00f8e8b3          	or	a7,a7,a5
    4690:	00c8fe63          	bgeu	a7,a2,46ac <scene_bins.c.2126d4f8+0x122>
    4694:	011808b3          	add	a7,a6,a7
    4698:	fff70793          	addi	a5,a4,-1
    469c:	0108e663          	bltu	a7,a6,46a8 <scene_bins.c.2126d4f8+0x11e>
    46a0:	ffe70713          	addi	a4,a4,-2
    46a4:	00c8e463          	bltu	a7,a2,46ac <scene_bins.c.2126d4f8+0x122>
    46a8:	00078713          	mv	a4,a5
    46ac:	01051513          	slli	a0,a0,0x10
    46b0:	00e56533          	or	a0,a0,a4
    46b4:	00008067          	ret
    46b8:	10063793          	sltiu	a5,a2,256
    46bc:	0017c793          	xori	a5,a5,1
    46c0:	00379793          	slli	a5,a5,0x3
    46c4:	e09ff06f          	j	44cc <__udivdi3+0x30>
    46c8:	00000693          	li	a3,0
    46cc:	00001797          	auipc	a5,0x1
    46d0:	b9878793          	addi	a5,a5,-1128 # 5264 <__clz_tab>
    46d4:	00d787b3          	add	a5,a5,a3
    46d8:	0007c783          	lbu	a5,0(a5)
    46dc:	00000713          	li	a4,0
    46e0:	02000693          	li	a3,32
    46e4:	00e787b3          	add	a5,a5,a4
    46e8:	40f68eb3          	sub	t4,a3,a5
    46ec:	f4f680e3          	beq	a3,a5,462c <scene_bins.c.2126d4f8+0xa2>
    46f0:	01d61833          	sll	a6,a2,t4
    46f4:	00f5d333          	srl	t1,a1,a5
    46f8:	01085693          	srli	a3,a6,0x10
    46fc:	02d35e33          	divu	t3,t1,a3
    4700:	01081613          	slli	a2,a6,0x10
    4704:	01d595b3          	sll	a1,a1,t4
    4708:	01065613          	srli	a2,a2,0x10
    470c:	00f557b3          	srl	a5,a0,a5
    4710:	00b7e7b3          	or	a5,a5,a1
    4714:	0107d713          	srli	a4,a5,0x10
    4718:	01d518b3          	sll	a7,a0,t4
    471c:	02d37333          	remu	t1,t1,a3
    4720:	03c605b3          	mul	a1,a2,t3
    4724:	01031313          	slli	t1,t1,0x10
    4728:	00676733          	or	a4,a4,t1
    472c:	00b77e63          	bgeu	a4,a1,4748 <scene_bins.c.2126d4f8+0x1be>
    4730:	00e80733          	add	a4,a6,a4
    4734:	fffe0513          	addi	a0,t3,-1
    4738:	1f076463          	bltu	a4,a6,4920 <scene_bins.c.2126d4f8+0x396>
    473c:	1eb77263          	bgeu	a4,a1,4920 <scene_bins.c.2126d4f8+0x396>
    4740:	ffee0e13          	addi	t3,t3,-2
    4744:	01070733          	add	a4,a4,a6
    4748:	40b70733          	sub	a4,a4,a1
    474c:	02d75533          	divu	a0,a4,a3
    4750:	01079793          	slli	a5,a5,0x10
    4754:	0107d793          	srli	a5,a5,0x10
    4758:	02d77733          	remu	a4,a4,a3
    475c:	02a60333          	mul	t1,a2,a0
    4760:	01071713          	slli	a4,a4,0x10
    4764:	00e7e7b3          	or	a5,a5,a4
    4768:	0067fe63          	bgeu	a5,t1,4784 <scene_bins.c.2126d4f8+0x1fa>
    476c:	00f807b3          	add	a5,a6,a5
    4770:	fff50713          	addi	a4,a0,-1
    4774:	1907ee63          	bltu	a5,a6,4910 <scene_bins.c.2126d4f8+0x386>
    4778:	1867fc63          	bgeu	a5,t1,4910 <scene_bins.c.2126d4f8+0x386>
    477c:	ffe50513          	addi	a0,a0,-2
    4780:	010787b3          	add	a5,a5,a6
    4784:	010e1593          	slli	a1,t3,0x10
    4788:	406787b3          	sub	a5,a5,t1
    478c:	00a5e5b3          	or	a1,a1,a0
    4790:	eb1ff06f          	j	4640 <scene_bins.c.2126d4f8+0xb6>
    4794:	1006b793          	sltiu	a5,a3,256
    4798:	0017c793          	xori	a5,a5,1
    479c:	00379793          	slli	a5,a5,0x3
    47a0:	00f6d833          	srl	a6,a3,a5
    47a4:	00001717          	auipc	a4,0x1
    47a8:	ac070713          	addi	a4,a4,-1344 # 5264 <__clz_tab>
    47ac:	01070733          	add	a4,a4,a6
    47b0:	00074703          	lbu	a4,0(a4)
    47b4:	02000893          	li	a7,32
    47b8:	00f70733          	add	a4,a4,a5
    47bc:	40e88833          	sub	a6,a7,a4
    47c0:	e0e88ee3          	beq	a7,a4,45dc <scene_bins.c.2126d4f8+0x52>
    47c4:	00e65e33          	srl	t3,a2,a4
    47c8:	010696b3          	sll	a3,a3,a6
    47cc:	00de6e33          	or	t3,t3,a3
    47d0:	00e5d8b3          	srl	a7,a1,a4
    47d4:	010e5e93          	srli	t4,t3,0x10
    47d8:	03d8d7b3          	divu	a5,a7,t4
    47dc:	010e1313          	slli	t1,t3,0x10
    47e0:	010595b3          	sll	a1,a1,a6
    47e4:	01035313          	srli	t1,t1,0x10
    47e8:	00e55733          	srl	a4,a0,a4
    47ec:	00b76733          	or	a4,a4,a1
    47f0:	01075693          	srli	a3,a4,0x10
    47f4:	01061633          	sll	a2,a2,a6
    47f8:	03d8f8b3          	remu	a7,a7,t4
    47fc:	02f305b3          	mul	a1,t1,a5
    4800:	01089893          	slli	a7,a7,0x10
    4804:	0116e6b3          	or	a3,a3,a7
    4808:	00b6fe63          	bgeu	a3,a1,4824 <scene_bins.c.2126d4f8+0x29a>
    480c:	00de06b3          	add	a3,t3,a3
    4810:	fff78893          	addi	a7,a5,-1
    4814:	11c6ea63          	bltu	a3,t3,4928 <scene_bins.c.2126d4f8+0x39e>
    4818:	10b6f863          	bgeu	a3,a1,4928 <scene_bins.c.2126d4f8+0x39e>
    481c:	ffe78793          	addi	a5,a5,-2
    4820:	01c686b3          	add	a3,a3,t3
    4824:	40b686b3          	sub	a3,a3,a1
    4828:	03d6d5b3          	divu	a1,a3,t4
    482c:	01071713          	slli	a4,a4,0x10
    4830:	01075713          	srli	a4,a4,0x10
    4834:	03d6f6b3          	remu	a3,a3,t4
    4838:	02b308b3          	mul	a7,t1,a1
    483c:	01069693          	slli	a3,a3,0x10
    4840:	00d76733          	or	a4,a4,a3
    4844:	01177e63          	bgeu	a4,a7,4860 <scene_bins.c.2126d4f8+0x2d6>
    4848:	00ee0733          	add	a4,t3,a4
    484c:	fff58693          	addi	a3,a1,-1
    4850:	0dc76463          	bltu	a4,t3,4918 <scene_bins.c.2126d4f8+0x38e>
    4854:	0d177263          	bgeu	a4,a7,4918 <scene_bins.c.2126d4f8+0x38e>
    4858:	ffe58593          	addi	a1,a1,-2
    485c:	01c70733          	add	a4,a4,t3
    4860:	01079793          	slli	a5,a5,0x10
    4864:	00010eb7          	lui	t4,0x10
    4868:	00b7e7b3          	or	a5,a5,a1
    486c:	fffe8693          	addi	a3,t4,-1 # ffff <game_runtime.c.4a3c6c43+0x872b>
    4870:	00d7f5b3          	and	a1,a5,a3
    4874:	0107d313          	srli	t1,a5,0x10
    4878:	00d676b3          	and	a3,a2,a3
    487c:	01065613          	srli	a2,a2,0x10
    4880:	02d58e33          	mul	t3,a1,a3
    4884:	41170733          	sub	a4,a4,a7
    4888:	02d306b3          	mul	a3,t1,a3
    488c:	010e5893          	srli	a7,t3,0x10
    4890:	02c585b3          	mul	a1,a1,a2
    4894:	00d585b3          	add	a1,a1,a3
    4898:	00b885b3          	add	a1,a7,a1
    489c:	02c30333          	mul	t1,t1,a2
    48a0:	00d5f463          	bgeu	a1,a3,48a8 <scene_bins.c.2126d4f8+0x31e>
    48a4:	01d30333          	add	t1,t1,t4
    48a8:	0105d693          	srli	a3,a1,0x10
    48ac:	006686b3          	add	a3,a3,t1
    48b0:	02d76a63          	bltu	a4,a3,48e4 <scene_bins.c.2126d4f8+0x35a>
    48b4:	00d70863          	beq	a4,a3,48c4 <scene_bins.c.2126d4f8+0x33a>
    48b8:	00078513          	mv	a0,a5
    48bc:	00000593          	li	a1,0
    48c0:	00008067          	ret
    48c4:	000106b7          	lui	a3,0x10
    48c8:	fff68693          	addi	a3,a3,-1 # ffff <game_runtime.c.4a3c6c43+0x872b>
    48cc:	00d5f733          	and	a4,a1,a3
    48d0:	01071713          	slli	a4,a4,0x10
    48d4:	00de7e33          	and	t3,t3,a3
    48d8:	01051533          	sll	a0,a0,a6
    48dc:	01c70733          	add	a4,a4,t3
    48e0:	fce57ce3          	bgeu	a0,a4,48b8 <scene_bins.c.2126d4f8+0x32e>
    48e4:	fff78513          	addi	a0,a5,-1
    48e8:	00000593          	li	a1,0
    48ec:	00008067          	ret
    48f0:	010007b7          	lui	a5,0x1000
    48f4:	04f67a63          	bgeu	a2,a5,4948 <scene_bins.c.2126d4f8+0x3be>
    48f8:	01065693          	srli	a3,a2,0x10
    48fc:	01000713          	li	a4,16
    4900:	d0dff06f          	j	460c <scene_bins.c.2126d4f8+0x82>
    4904:	00000593          	li	a1,0
    4908:	00100513          	li	a0,1
    490c:	00008067          	ret
    4910:	00070513          	mv	a0,a4
    4914:	e71ff06f          	j	4784 <scene_bins.c.2126d4f8+0x1fa>
    4918:	00068593          	mv	a1,a3
    491c:	f45ff06f          	j	4860 <scene_bins.c.2126d4f8+0x2d6>
    4920:	00050e13          	mv	t3,a0
    4924:	e25ff06f          	j	4748 <scene_bins.c.2126d4f8+0x1be>
    4928:	00088793          	mv	a5,a7
    492c:	ef9ff06f          	j	4824 <scene_bins.c.2126d4f8+0x29a>
    4930:	ffe50513          	addi	a0,a0,-2
    4934:	010787b3          	add	a5,a5,a6
    4938:	d39ff06f          	j	4670 <scene_bins.c.2126d4f8+0xe6>
    493c:	ffe50513          	addi	a0,a0,-2
    4940:	010787b3          	add	a5,a5,a6
    4944:	bfdff06f          	j	4540 <__udivdi3+0xa4>
    4948:	01865693          	srli	a3,a2,0x18
    494c:	01800713          	li	a4,24
    4950:	cbdff06f          	j	460c <scene_bins.c.2126d4f8+0x82>

00004954 <__umoddi3>:
    4954:	00060813          	mv	a6,a2
    4958:	00050893          	mv	a7,a0
    495c:	00058313          	mv	t1,a1
    4960:	00058713          	mv	a4,a1
    4964:	0c069a63          	bnez	a3,4a38 <__umoddi3+0xe4>
    4968:	12c5fe63          	bgeu	a1,a2,4aa4 <platform.c.c65b650e+0x36>
    496c:	000107b7          	lui	a5,0x10
    4970:	1ef66063          	bltu	a2,a5,4b50 <platform.c.c65b650e+0xe2>
    4974:	010007b7          	lui	a5,0x1000
    4978:	00f637b3          	sltu	a5,a2,a5
    497c:	40f007b3          	neg	a5,a5
    4980:	ff87f793          	andi	a5,a5,-8
    4984:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe7988>
    4988:	00f65333          	srl	t1,a2,a5
    498c:	00001697          	auipc	a3,0x1
    4990:	8d868693          	addi	a3,a3,-1832 # 5264 <__clz_tab>
    4994:	006686b3          	add	a3,a3,t1
    4998:	0006c683          	lbu	a3,0(a3)
    499c:	02000313          	li	t1,32
    49a0:	00f687b3          	add	a5,a3,a5
    49a4:	40f306b3          	sub	a3,t1,a5
    49a8:	00f30c63          	beq	t1,a5,49c0 <__umoddi3+0x6c>
    49ac:	00d59733          	sll	a4,a1,a3
    49b0:	00f557b3          	srl	a5,a0,a5
    49b4:	00d61833          	sll	a6,a2,a3
    49b8:	00e7e733          	or	a4,a5,a4
    49bc:	00d518b3          	sll	a7,a0,a3
    49c0:	01085593          	srli	a1,a6,0x10
    49c4:	02b75633          	divu	a2,a4,a1
    49c8:	01081313          	slli	t1,a6,0x10
    49cc:	01035313          	srli	t1,t1,0x10
    49d0:	0108d793          	srli	a5,a7,0x10
    49d4:	02b77733          	remu	a4,a4,a1
    49d8:	02660633          	mul	a2,a2,t1
    49dc:	01071713          	slli	a4,a4,0x10
    49e0:	00e7e7b3          	or	a5,a5,a4
    49e4:	00c7f863          	bgeu	a5,a2,49f4 <__umoddi3+0xa0>
    49e8:	00f807b3          	add	a5,a6,a5
    49ec:	0107e463          	bltu	a5,a6,49f4 <__umoddi3+0xa0>
    49f0:	3cc7e463          	bltu	a5,a2,4db8 <frame.c.d6f473f6+0x29>
    49f4:	40c787b3          	sub	a5,a5,a2
    49f8:	02b7d733          	divu	a4,a5,a1
    49fc:	01089513          	slli	a0,a7,0x10
    4a00:	01055513          	srli	a0,a0,0x10
    4a04:	02b7f7b3          	remu	a5,a5,a1
    4a08:	02670733          	mul	a4,a4,t1
    4a0c:	01079793          	slli	a5,a5,0x10
    4a10:	00f56533          	or	a0,a0,a5
    4a14:	00e57a63          	bgeu	a0,a4,4a28 <__umoddi3+0xd4>
    4a18:	00a80533          	add	a0,a6,a0
    4a1c:	01056663          	bltu	a0,a6,4a28 <__umoddi3+0xd4>
    4a20:	00e57463          	bgeu	a0,a4,4a28 <__umoddi3+0xd4>
    4a24:	01050533          	add	a0,a0,a6
    4a28:	40e50533          	sub	a0,a0,a4
    4a2c:	00d55533          	srl	a0,a0,a3
    4a30:	00000593          	li	a1,0
    4a34:	00008067          	ret
    4a38:	00d5f463          	bgeu	a1,a3,4a40 <__umoddi3+0xec>
    4a3c:	00008067          	ret
    4a40:	000107b7          	lui	a5,0x10
    4a44:	1cf6e863          	bltu	a3,a5,4c14 <platform.c.c65b650e+0x1a6>
    4a48:	010007b7          	lui	a5,0x1000
    4a4c:	00f6b7b3          	sltu	a5,a3,a5
    4a50:	40f007b3          	neg	a5,a5
    4a54:	ff87f793          	andi	a5,a5,-8
    4a58:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe7988>
    4a5c:	00f6d833          	srl	a6,a3,a5
    4a60:	00001717          	auipc	a4,0x1
    4a64:	80470713          	addi	a4,a4,-2044 # 5264 <__clz_tab>
    4a68:	01070733          	add	a4,a4,a6
    4a6c:	00074703          	lbu	a4,0(a4)
    4a70:	02000e13          	li	t3,32
    4a74:	00f70733          	add	a4,a4,a5
    4a78:	40ee0833          	sub	a6,t3,a4
    4a7c:	1cee1463          	bne	t3,a4,4c44 <platform.c.c65b650e+0x1d6>
    4a80:	00b6e463          	bltu	a3,a1,4a88 <platform.c.c65b650e+0x1a>
    4a84:	00c56a63          	bltu	a0,a2,4a98 <platform.c.c65b650e+0x2a>
    4a88:	40c508b3          	sub	a7,a0,a2
    4a8c:	40d586b3          	sub	a3,a1,a3
    4a90:	01153333          	sltu	t1,a0,a7
    4a94:	40668333          	sub	t1,a3,t1
    4a98:	00088513          	mv	a0,a7
    4a9c:	00030593          	mv	a1,t1
    4aa0:	00008067          	ret
    4aa4:	0a060e63          	beqz	a2,4b60 <platform.c.c65b650e+0xf2>
    4aa8:	000107b7          	lui	a5,0x10
    4aac:	2ef67463          	bgeu	a2,a5,4d94 <frame.c.d6f473f6+0x5>
    4ab0:	10063713          	sltiu	a4,a2,256
    4ab4:	00174713          	xori	a4,a4,1
    4ab8:	00371713          	slli	a4,a4,0x3
    4abc:	00e656b3          	srl	a3,a2,a4
    4ac0:	00000797          	auipc	a5,0x0
    4ac4:	7a478793          	addi	a5,a5,1956 # 5264 <__clz_tab>
    4ac8:	00d787b3          	add	a5,a5,a3
    4acc:	0007c783          	lbu	a5,0(a5)
    4ad0:	02000313          	li	t1,32
    4ad4:	00e787b3          	add	a5,a5,a4
    4ad8:	40f306b3          	sub	a3,t1,a5
    4adc:	0af31663          	bne	t1,a5,4b88 <platform.c.c65b650e+0x11a>
    4ae0:	40c58733          	sub	a4,a1,a2
    4ae4:	01065313          	srli	t1,a2,0x10
    4ae8:	01061613          	slli	a2,a2,0x10
    4aec:	01065613          	srli	a2,a2,0x10
    4af0:	026755b3          	divu	a1,a4,t1
    4af4:	0108d793          	srli	a5,a7,0x10
    4af8:	02677733          	remu	a4,a4,t1
    4afc:	02c585b3          	mul	a1,a1,a2
    4b00:	01071713          	slli	a4,a4,0x10
    4b04:	00e7e7b3          	or	a5,a5,a4
    4b08:	00b7fa63          	bgeu	a5,a1,4b1c <platform.c.c65b650e+0xae>
    4b0c:	00f807b3          	add	a5,a6,a5
    4b10:	0107e663          	bltu	a5,a6,4b1c <platform.c.c65b650e+0xae>
    4b14:	00b7f463          	bgeu	a5,a1,4b1c <platform.c.c65b650e+0xae>
    4b18:	010787b3          	add	a5,a5,a6
    4b1c:	40b787b3          	sub	a5,a5,a1
    4b20:	0267d733          	divu	a4,a5,t1
    4b24:	01089893          	slli	a7,a7,0x10
    4b28:	0108d893          	srli	a7,a7,0x10
    4b2c:	0267f7b3          	remu	a5,a5,t1
    4b30:	02c70733          	mul	a4,a4,a2
    4b34:	01079513          	slli	a0,a5,0x10
    4b38:	00a8e533          	or	a0,a7,a0
    4b3c:	ece56ee3          	bltu	a0,a4,4a18 <__umoddi3+0xc4>
    4b40:	40e50533          	sub	a0,a0,a4
    4b44:	00d55533          	srl	a0,a0,a3
    4b48:	00000593          	li	a1,0
    4b4c:	00008067          	ret
    4b50:	10063793          	sltiu	a5,a2,256
    4b54:	0017c793          	xori	a5,a5,1
    4b58:	00379793          	slli	a5,a5,0x3
    4b5c:	e2dff06f          	j	4988 <__umoddi3+0x34>
    4b60:	00000693          	li	a3,0
    4b64:	00000797          	auipc	a5,0x0
    4b68:	70078793          	addi	a5,a5,1792 # 5264 <__clz_tab>
    4b6c:	00d787b3          	add	a5,a5,a3
    4b70:	0007c783          	lbu	a5,0(a5)
    4b74:	00000713          	li	a4,0
    4b78:	02000313          	li	t1,32
    4b7c:	00e787b3          	add	a5,a5,a4
    4b80:	40f306b3          	sub	a3,t1,a5
    4b84:	f4f30ee3          	beq	t1,a5,4ae0 <platform.c.c65b650e+0x72>
    4b88:	00d61833          	sll	a6,a2,a3
    4b8c:	00f5de33          	srl	t3,a1,a5
    4b90:	01085313          	srli	t1,a6,0x10
    4b94:	026e5eb3          	divu	t4,t3,t1
    4b98:	01081613          	slli	a2,a6,0x10
    4b9c:	00d595b3          	sll	a1,a1,a3
    4ba0:	00f55733          	srl	a4,a0,a5
    4ba4:	01065613          	srli	a2,a2,0x10
    4ba8:	00b76733          	or	a4,a4,a1
    4bac:	01075793          	srli	a5,a4,0x10
    4bb0:	00d518b3          	sll	a7,a0,a3
    4bb4:	026e7e33          	remu	t3,t3,t1
    4bb8:	02ce85b3          	mul	a1,t4,a2
    4bbc:	010e1e13          	slli	t3,t3,0x10
    4bc0:	01c7e7b3          	or	a5,a5,t3
    4bc4:	00b7fa63          	bgeu	a5,a1,4bd8 <platform.c.c65b650e+0x16a>
    4bc8:	00f807b3          	add	a5,a6,a5
    4bcc:	0107e663          	bltu	a5,a6,4bd8 <platform.c.c65b650e+0x16a>
    4bd0:	00b7f463          	bgeu	a5,a1,4bd8 <platform.c.c65b650e+0x16a>
    4bd4:	010787b3          	add	a5,a5,a6
    4bd8:	40b787b3          	sub	a5,a5,a1
    4bdc:	0267d5b3          	divu	a1,a5,t1
    4be0:	01071713          	slli	a4,a4,0x10
    4be4:	01075713          	srli	a4,a4,0x10
    4be8:	0267f7b3          	remu	a5,a5,t1
    4bec:	02c585b3          	mul	a1,a1,a2
    4bf0:	01079793          	slli	a5,a5,0x10
    4bf4:	00f76733          	or	a4,a4,a5
    4bf8:	00b77a63          	bgeu	a4,a1,4c0c <platform.c.c65b650e+0x19e>
    4bfc:	00e80733          	add	a4,a6,a4
    4c00:	01076663          	bltu	a4,a6,4c0c <platform.c.c65b650e+0x19e>
    4c04:	00b77463          	bgeu	a4,a1,4c0c <platform.c.c65b650e+0x19e>
    4c08:	01070733          	add	a4,a4,a6
    4c0c:	40b70733          	sub	a4,a4,a1
    4c10:	ee1ff06f          	j	4af0 <platform.c.c65b650e+0x82>
    4c14:	1006b793          	sltiu	a5,a3,256
    4c18:	0017c793          	xori	a5,a5,1
    4c1c:	00379793          	slli	a5,a5,0x3
    4c20:	00f6d833          	srl	a6,a3,a5
    4c24:	00000717          	auipc	a4,0x0
    4c28:	64070713          	addi	a4,a4,1600 # 5264 <__clz_tab>
    4c2c:	01070733          	add	a4,a4,a6
    4c30:	00074703          	lbu	a4,0(a4)
    4c34:	02000e13          	li	t3,32
    4c38:	00f70733          	add	a4,a4,a5
    4c3c:	40ee0833          	sub	a6,t3,a4
    4c40:	e4ee00e3          	beq	t3,a4,4a80 <platform.c.c65b650e+0x12>
    4c44:	010696b3          	sll	a3,a3,a6
    4c48:	00e658b3          	srl	a7,a2,a4
    4c4c:	00d8e8b3          	or	a7,a7,a3
    4c50:	00e5de33          	srl	t3,a1,a4
    4c54:	0108df13          	srli	t5,a7,0x10
    4c58:	03ee57b3          	divu	a5,t3,t5
    4c5c:	01089e93          	slli	t4,a7,0x10
    4c60:	010ede93          	srli	t4,t4,0x10
    4c64:	00e556b3          	srl	a3,a0,a4
    4c68:	01051333          	sll	t1,a0,a6
    4c6c:	010595b3          	sll	a1,a1,a6
    4c70:	00b6e5b3          	or	a1,a3,a1
    4c74:	0105d693          	srli	a3,a1,0x10
    4c78:	01061633          	sll	a2,a2,a6
    4c7c:	03ee7e33          	remu	t3,t3,t5
    4c80:	02fe8533          	mul	a0,t4,a5
    4c84:	010e1e13          	slli	t3,t3,0x10
    4c88:	01c6e6b3          	or	a3,a3,t3
    4c8c:	00a6fe63          	bgeu	a3,a0,4ca8 <platform.c.c65b650e+0x23a>
    4c90:	00d886b3          	add	a3,a7,a3
    4c94:	fff78e13          	addi	t3,a5,-1
    4c98:	1116ec63          	bltu	a3,a7,4db0 <frame.c.d6f473f6+0x21>
    4c9c:	10a6fa63          	bgeu	a3,a0,4db0 <frame.c.d6f473f6+0x21>
    4ca0:	ffe78793          	addi	a5,a5,-2
    4ca4:	011686b3          	add	a3,a3,a7
    4ca8:	40a686b3          	sub	a3,a3,a0
    4cac:	03e6d533          	divu	a0,a3,t5
    4cb0:	01059593          	slli	a1,a1,0x10
    4cb4:	0105d593          	srli	a1,a1,0x10
    4cb8:	03e6f6b3          	remu	a3,a3,t5
    4cbc:	02ae8eb3          	mul	t4,t4,a0
    4cc0:	01069693          	slli	a3,a3,0x10
    4cc4:	00d5e5b3          	or	a1,a1,a3
    4cc8:	01d5fe63          	bgeu	a1,t4,4ce4 <platform.c.c65b650e+0x276>
    4ccc:	00b885b3          	add	a1,a7,a1
    4cd0:	fff50693          	addi	a3,a0,-1
    4cd4:	0d15ea63          	bltu	a1,a7,4da8 <frame.c.d6f473f6+0x19>
    4cd8:	0dd5f863          	bgeu	a1,t4,4da8 <frame.c.d6f473f6+0x19>
    4cdc:	ffe50513          	addi	a0,a0,-2
    4ce0:	011585b3          	add	a1,a1,a7
    4ce4:	01079693          	slli	a3,a5,0x10
    4ce8:	000102b7          	lui	t0,0x10
    4cec:	00a6e6b3          	or	a3,a3,a0
    4cf0:	fff28513          	addi	a0,t0,-1 # ffff <game_runtime.c.4a3c6c43+0x872b>
    4cf4:	00a6fe33          	and	t3,a3,a0
    4cf8:	01065f93          	srli	t6,a2,0x10
    4cfc:	0106d693          	srli	a3,a3,0x10
    4d00:	00a67533          	and	a0,a2,a0
    4d04:	02ae0f33          	mul	t5,t3,a0
    4d08:	41d585b3          	sub	a1,a1,t4
    4d0c:	02a68533          	mul	a0,a3,a0
    4d10:	010f5793          	srli	a5,t5,0x10
    4d14:	03fe0e33          	mul	t3,t3,t6
    4d18:	00ae0e33          	add	t3,t3,a0
    4d1c:	01c787b3          	add	a5,a5,t3
    4d20:	03f686b3          	mul	a3,a3,t6
    4d24:	00a7f463          	bgeu	a5,a0,4d2c <platform.c.c65b650e+0x2be>
    4d28:	005686b3          	add	a3,a3,t0
    4d2c:	00010eb7          	lui	t4,0x10
    4d30:	fffe8e93          	addi	t4,t4,-1 # ffff <game_runtime.c.4a3c6c43+0x872b>
    4d34:	01d7f533          	and	a0,a5,t4
    4d38:	0107de13          	srli	t3,a5,0x10
    4d3c:	01051513          	slli	a0,a0,0x10
    4d40:	01df7f33          	and	t5,t5,t4
    4d44:	00de07b3          	add	a5,t3,a3
    4d48:	01e50533          	add	a0,a0,t5
    4d4c:	02f5e863          	bltu	a1,a5,4d7c <platform.c.c65b650e+0x30e>
    4d50:	02f58463          	beq	a1,a5,4d78 <platform.c.c65b650e+0x30a>
    4d54:	40a30533          	sub	a0,t1,a0
    4d58:	00a33333          	sltu	t1,t1,a0
    4d5c:	40f585b3          	sub	a1,a1,a5
    4d60:	406585b3          	sub	a1,a1,t1
    4d64:	00e59733          	sll	a4,a1,a4
    4d68:	01055533          	srl	a0,a0,a6
    4d6c:	00a76533          	or	a0,a4,a0
    4d70:	0105d5b3          	srl	a1,a1,a6
    4d74:	00008067          	ret
    4d78:	fca37ee3          	bgeu	t1,a0,4d54 <platform.c.c65b650e+0x2e6>
    4d7c:	40c50633          	sub	a2,a0,a2
    4d80:	00c53533          	sltu	a0,a0,a2
    4d84:	011508b3          	add	a7,a0,a7
    4d88:	411787b3          	sub	a5,a5,a7
    4d8c:	00060513          	mv	a0,a2
    4d90:	fc5ff06f          	j	4d54 <platform.c.c65b650e+0x2e6>
    4d94:	010007b7          	lui	a5,0x1000
    4d98:	02f67463          	bgeu	a2,a5,4dc0 <frame.c.d6f473f6+0x31>
    4d9c:	01065693          	srli	a3,a2,0x10
    4da0:	01000713          	li	a4,16
    4da4:	d1dff06f          	j	4ac0 <platform.c.c65b650e+0x52>
    4da8:	00068513          	mv	a0,a3
    4dac:	f39ff06f          	j	4ce4 <platform.c.c65b650e+0x276>
    4db0:	000e0793          	mv	a5,t3
    4db4:	ef5ff06f          	j	4ca8 <platform.c.c65b650e+0x23a>
    4db8:	010787b3          	add	a5,a5,a6
    4dbc:	c39ff06f          	j	49f4 <__umoddi3+0xa0>
    4dc0:	01865693          	srli	a3,a2,0x18
    4dc4:	01800713          	li	a4,24
    4dc8:	cf9ff06f          	j	4ac0 <platform.c.c65b650e+0x52>
