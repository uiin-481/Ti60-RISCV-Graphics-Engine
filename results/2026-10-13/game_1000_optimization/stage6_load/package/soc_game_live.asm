
C:\Users\jinch\OneDrive\Competition\FPGA\Engine\build\platform_software\soc_game_live\soc_game_live.elf:     file format elf32-littleriscv


Disassembly of section .init:

00001000 <_start>:
    1000:	00005197          	auipc	gp,0x5
    1004:	ec018193          	addi	gp,gp,-320 # 5ec0 <__global_pointer$>

00001008 <init>:
    1008:	00018117          	auipc	sp,0x18
    100c:	b1810113          	addi	sp,sp,-1256 # 18b20 <__freertos_irq_stack_top>
    1010:	00004517          	auipc	a0,0x4
    1014:	12450513          	addi	a0,a0,292 # 5134 <_data>
    1018:	00004597          	auipc	a1,0x4
    101c:	11c58593          	addi	a1,a1,284 # 5134 <_data>
    1020:	82418613          	addi	a2,gp,-2012 # 56e4 <__bss_start>
    1024:	00c5fc63          	bgeu	a1,a2,103c <init+0x34>
    1028:	00052283          	lw	t0,0(a0)
    102c:	0055a023          	sw	t0,0(a1)
    1030:	00450513          	addi	a0,a0,4
    1034:	00458593          	addi	a1,a1,4
    1038:	fec5e8e3          	bltu	a1,a2,1028 <init+0x20>
    103c:	82418513          	addi	a0,gp,-2012 # 56e4 <__bss_start>
    1040:	00017597          	auipc	a1,0x17
    1044:	ad858593          	addi	a1,a1,-1320 # 17b18 <_end>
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
    10a4:	00e7a423          	sw	a4,8(a5) # f8010008 <__freertos_irq_stack_top+0xf7ff74e8>
    10a8:	00700713          	li	a4,7
    10ac:	00e7a623          	sw	a4,12(a5)
    10b0:	f81027b7          	lui	a5,0xf8102
    10b4:	0007a683          	lw	a3,0(a5) # f8102000 <__freertos_irq_stack_top+0xf80e94e0>
    10b8:	504c4737          	lui	a4,0x504c4
    10bc:	15470713          	addi	a4,a4,340 # 504c4154 <__freertos_irq_stack_top+0x504ab634>
    10c0:	2ee69863          	bne	a3,a4,13b0 <main+0x34c>
    10c4:	0047a683          	lw	a3,4(a5)
    10c8:	00010737          	lui	a4,0x10
    10cc:	2ee69263          	bne	a3,a4,13b0 <main+0x34c>
    10d0:	0087a783          	lw	a5,8(a5)
    10d4:	04f12623          	sw	a5,76(sp)
    10d8:	2e078063          	beqz	a5,13b8 <main+0x354>
    10dc:	00005537          	lui	a0,0x5
    10e0:	04000793          	li	a5,64
    10e4:	00100713          	li	a4,1
    10e8:	20000693          	li	a3,512
    10ec:	00012223          	sw	zero,4(sp)
    10f0:	00012023          	sw	zero,0(sp)
    10f4:	00300893          	li	a7,3
    10f8:	00100813          	li	a6,1
    10fc:	00000613          	li	a2,0
    1100:	00000593          	li	a1,0
    1104:	1c050513          	addi	a0,a0,448 # 51c0 <_data+0x8c>
    1108:	3c9020ef          	jal	ra,3cd0 <bsp_printf>
    110c:	000067b7          	lui	a5,0x6
    1110:	00012737          	lui	a4,0x12
    1114:	acc78693          	addi	a3,a5,-1332 # 5acc <game>
    1118:	04870713          	addi	a4,a4,72 # 12048 <game_runtime.c.8deeb232+0x9bf9>
    111c:	00e68733          	add	a4,a3,a4
    1120:	acc78793          	addi	a5,a5,-1332
    1124:	0007a023          	sw	zero,0(a5)
    1128:	00478793          	addi	a5,a5,4
    112c:	fef71ce3          	bne	a4,a5,1124 <main+0xc0>
    1130:	000067b7          	lui	a5,0x6
    1134:	00012637          	lui	a2,0x12
    1138:	acc78793          	addi	a5,a5,-1332 # 5acc <game>
    113c:	01353737          	lui	a4,0x1353
    1140:	00c785b3          	add	a1,a5,a2
    1144:	83970713          	addi	a4,a4,-1991 # 1352839 <__freertos_irq_stack_top+0x1339d19>
    1148:	00e5a023          	sw	a4,0(a1)
    114c:	00e5a223          	sw	a4,4(a1)
    1150:	00001737          	lui	a4,0x1
    1154:	80070713          	addi	a4,a4,-2048 # 800 <CUSTOM2+0x7a5>
    1158:	000177b7          	lui	a5,0x17
    115c:	02e59b23          	sh	a4,54(a1)
    1160:	02b12423          	sw	a1,40(sp)
    1164:	00c686b3          	add	a3,a3,a2
    1168:	acc78793          	addi	a5,a5,-1332 # 16acc <game_runtime.c.8deeb232+0xe67d>
    116c:	7ff00713          	li	a4,2047
    1170:	00e79023          	sh	a4,0(a5)
    1174:	00278793          	addi	a5,a5,2
    1178:	fff70713          	addi	a4,a4,-1
    117c:	fef69ae3          	bne	a3,a5,1170 <main+0x10c>
    1180:	02812703          	lw	a4,40(sp)
    1184:	0001e7b7          	lui	a5,0x1e
    1188:	00005537          	lui	a0,0x5
    118c:	02f72623          	sw	a5,44(a4)
    1190:	000247b7          	lui	a5,0x24
    1194:	02f72823          	sw	a5,48(a4)
    1198:	30300793          	li	a5,771
    119c:	04f71023          	sh	a5,64(a4)
    11a0:	02800793          	li	a5,40
    11a4:	02f71e23          	sh	a5,60(a4)
    11a8:	3e800793          	li	a5,1000
    11ac:	04f71223          	sh	a5,68(a4)
    11b0:	00100613          	li	a2,1
    11b4:	00100793          	li	a5,1
    11b8:	22850513          	addi	a0,a0,552 # 5228 <_data+0xf4>
    11bc:	3e800593          	li	a1,1000
    11c0:	04f70323          	sb	a5,70(a4)
    11c4:	30d020ef          	jal	ra,3cd0 <bsp_printf>
    11c8:	82818713          	addi	a4,gp,-2008 # 56e8 <slots>
    11cc:	009007b7          	lui	a5,0x900
    11d0:	3cf72c23          	sw	a5,984(a4)
    11d4:	009107b7          	lui	a5,0x910
    11d8:	3cf72e23          	sw	a5,988(a4)
    11dc:	81018793          	addi	a5,gp,-2032 # 56d0 <colors.0>
    11e0:	04f12823          	sw	a5,80(sp)
    11e4:	000037b7          	lui	a5,0x3
    11e8:	d0078793          	addi	a5,a5,-768 # 2d00 <main+0x1c9c>
    11ec:	04f12a23          	sw	a5,84(sp)
    11f0:	000057b7          	lui	a5,0x5
    11f4:	31c78793          	addi	a5,a5,796 # 531c <scene.c.ce06e02f+0x46>
    11f8:	04f12223          	sw	a5,68(sp)
    11fc:	000057b7          	lui	a5,0x5
    1200:	37870893          	addi	a7,a4,888
    1204:	37078793          	addi	a5,a5,880 # 5370 <sine>
    1208:	04e12423          	sw	a4,72(sp)
    120c:	3e072023          	sw	zero,992(a4)
    1210:	00000513          	li	a0,0
    1214:	00810e37          	lui	t3,0x810
    1218:	01400c13          	li	s8,20
    121c:	00900d13          	li	s10,9
    1220:	02f12223          	sw	a5,36(sp)
    1224:	00088613          	mv	a2,a7
    1228:	05012783          	lw	a5,80(sp)
    122c:	ffe00693          	li	a3,-2
    1230:	02d12023          	sw	a3,32(sp)
    1234:	02f12623          	sw	a5,44(sp)
    1238:	00000d93          	li	s11,0
    123c:	000e0793          	mv	a5,t3
    1240:	000e0493          	mv	s1,t3
    1244:	ff700893          	li	a7,-9
    1248:	00050e13          	mv	t3,a0
    124c:	fea00713          	li	a4,-22
    1250:	00000f93          	li	t6,0
    1254:	02f00c93          	li	s9,47
    1258:	00060513          	mv	a0,a2
    125c:	220d8e63          	beqz	s11,1498 <main+0x434>
    1260:	01300693          	li	a3,19
    1264:	44dd8c63          	beq	s11,a3,16bc <main+0x658>
    1268:	6d8d8263          	beq	s11,s8,192c <main+0x8c8>
    126c:	00100693          	li	a3,1
    1270:	70dd8c63          	beq	s11,a3,1988 <main+0x924>
    1274:	00600693          	li	a3,6
    1278:	44dd9a63          	bne	s11,a3,16cc <main+0x668>
    127c:	ffd00813          	li	a6,-3
    1280:	01800b93          	li	s7,24
    1284:	00800313          	li	t1,8
    1288:	00131693          	slli	a3,t1,0x1
    128c:	00f68693          	addi	a3,a3,15
    1290:	ff06fa93          	andi	s5,a3,-16
    1294:	037a85b3          	mul	a1,s5,s7
    1298:	07f58593          	addi	a1,a1,127
    129c:	f805f593          	andi	a1,a1,-128
    12a0:	01f586b3          	add	a3,a1,t6
    12a4:	0000c637          	lui	a2,0xc
    12a8:	46d66a63          	bltu	a2,a3,171c <main+0x6b8>
    12ac:	00010637          	lui	a2,0x10
    12b0:	fff60613          	addi	a2,a2,-1 # ffff <game_runtime.c.8deeb232+0x7bb0>
    12b4:	010b9e93          	slli	t4,s7,0x10
    12b8:	00c37633          	and	a2,t1,a2
    12bc:	01d66633          	or	a2,a2,t4
    12c0:	00c7a423          	sw	a2,8(a5)
    12c4:	81f00613          	li	a2,-2017
    12c8:	00800f37          	lui	t5,0x800
    12cc:	00c79623          	sh	a2,12(a5)
    12d0:	f0100613          	li	a2,-255
    12d4:	01ef80b3          	add	ra,t6,t5
    12d8:	00c79723          	sh	a2,14(a5)
    12dc:	00100613          	li	a2,1
    12e0:	00c7a823          	sw	a2,16(a5)
    12e4:	0017a023          	sw	ra,0(a5)
    12e8:	0157a223          	sw	s5,4(a5)
    12ec:	0007aa23          	sw	zero,20(a5)
    12f0:	0007ac23          	sw	zero,24(a5)
    12f4:	0007ae23          	sw	zero,28(a5)
    12f8:	00b085b3          	add	a1,ra,a1
    12fc:	00008613          	mv	a2,ra
    1300:	00060023          	sb	zero,0(a2)
    1304:	00160613          	addi	a2,a2,1
    1308:	fec59ce3          	bne	a1,a2,1300 <main+0x29c>
    130c:	04412e83          	lw	t4,68(sp)
    1310:	002d9393          	slli	t2,s11,0x2
    1314:	00371593          	slli	a1,a4,0x3
    1318:	01d383b3          	add	t2,t2,t4
    131c:	02412e83          	lw	t4,36(sp)
    1320:	00181293          	slli	t0,a6,0x1
    1324:	00e585b3          	add	a1,a1,a4
    1328:	005e82b3          	add	t0,t4,t0
    132c:	ffc00f93          	li	t6,-4
    1330:	00000f13          	li	t5,0
    1334:	00000613          	li	a2,0
    1338:	00600b13          	li	s6,6
    133c:	00be8eb3          	add	t4,t4,a1
    1340:	00048a13          	mv	s4,s1
    1344:	00050993          	mv	s3,a0
    1348:	03112823          	sw	a7,48(sp)
    134c:	02f12a23          	sw	a5,52(sp)
    1350:	02e12c23          	sw	a4,56(sp)
    1354:	02d12e23          	sw	a3,60(sp)
    1358:	05c12023          	sw	t3,64(sp)
    135c:	00008913          	mv	s2,ra
    1360:	00265e13          	srli	t3,a2,0x2
    1364:	001e1793          	slli	a5,t3,0x1
    1368:	01c787b3          	add	a5,a5,t3
    136c:	00e00513          	li	a0,14
    1370:	40f50533          	sub	a0,a0,a5
    1374:	00165093          	srli	ra,a2,0x1
    1378:	01e90733          	add	a4,s2,t5
    137c:	ff000693          	li	a3,-16
    1380:	00000793          	li	a5,0
    1384:	01500893          	li	a7,21
    1388:	ff860593          	addi	a1,a2,-8
    138c:	00112a23          	sw	ra,20(sp)
    1390:	01c12c23          	sw	t3,24(sp)
    1394:	00050493          	mv	s1,a0
    1398:	1db8ea63          	bltu	a7,s11,156c <main+0x508>
    139c:	271d8663          	beq	s11,a7,1608 <main+0x5a4>
    13a0:	250d7263          	bgeu	s10,a6,15e4 <main+0x580>
    13a4:	01bc6e63          	bltu	s8,s11,13c0 <main+0x35c>
    13a8:	0003a503          	lw	a0,0(t2)
    13ac:	00050067          	jr	a0
    13b0:	00200513          	li	a0,2
    13b4:	389020ef          	jal	ra,3f3c <stop>
    13b8:	00300513          	li	a0,3
    13bc:	381020ef          	jal	ra,3f3c <stop>
    13c0:	02b58533          	mul	a0,a1,a1
    13c4:	00070e13          	mv	t3,a4
    13c8:	ff878713          	addi	a4,a5,-8
    13cc:	02012403          	lw	s0,32(sp)
    13d0:	02e700b3          	mul	ra,a4,a4
    13d4:	00a080b3          	add	ra,ra,a0
    13d8:	00112e23          	sw	ra,28(sp)
    13dc:	00300093          	li	ra,3
    13e0:	2280fa63          	bgeu	ra,s0,1614 <main+0x5b0>
    13e4:	00700093          	li	ra,7
    13e8:	261d8863          	beq	s11,ra,1658 <main+0x5f4>
    13ec:	01c12083          	lw	ra,28(sp)
    13f0:	03000513          	li	a0,48
    13f4:	000e0713          	mv	a4,t3
    13f8:	24155463          	bge	a0,ra,1640 <main+0x5dc>
    13fc:	0f800513          	li	a0,248
    1400:	01f00e13          	li	t3,31
    1404:	0180006f          	j	141c <main+0x3b8>
    1408:	ff478513          	addi	a0,a5,-12
    140c:	00700e13          	li	t3,7
    1410:	feae76e3          	bgeu	t3,a0,13fc <main+0x398>
    1414:	0ff00513          	li	a0,255
    1418:	0c000e13          	li	t3,192
    141c:	01c70023          	sb	t3,0(a4)
    1420:	00a700a3          	sb	a0,1(a4)
    1424:	00178793          	addi	a5,a5,1
    1428:	00270713          	addi	a4,a4,2
    142c:	00168693          	addi	a3,a3,1
    1430:	f6f314e3          	bne	t1,a5,1398 <main+0x334>
    1434:	00160613          	addi	a2,a2,1
    1438:	015f0f33          	add	t5,t5,s5
    143c:	001f8f93          	addi	t6,t6,1
    1440:	f2cb90e3          	bne	s7,a2,1360 <main+0x2fc>
    1444:	02c12583          	lw	a1,44(sp)
    1448:	03012883          	lw	a7,48(sp)
    144c:	03412783          	lw	a5,52(sp)
    1450:	00258593          	addi	a1,a1,2
    1454:	02b12623          	sw	a1,44(sp)
    1458:	02012583          	lw	a1,32(sp)
    145c:	03812703          	lw	a4,56(sp)
    1460:	001d8d93          	addi	s11,s11,1
    1464:	00158593          	addi	a1,a1,1
    1468:	01a00613          	li	a2,26
    146c:	02b12023          	sw	a1,32(sp)
    1470:	03c12683          	lw	a3,60(sp)
    1474:	04012e03          	lw	t3,64(sp)
    1478:	000a0493          	mv	s1,s4
    147c:	00098513          	mv	a0,s3
    1480:	00170713          	addi	a4,a4,1
    1484:	02078793          	addi	a5,a5,32
    1488:	00188893          	addi	a7,a7,1
    148c:	28cd8c63          	beq	s11,a2,1724 <main+0x6c0>
    1490:	00068f93          	mv	t6,a3
    1494:	dc0d96e3          	bnez	s11,1260 <main+0x1fc>
    1498:	ff700813          	li	a6,-9
    149c:	02000b93          	li	s7,32
    14a0:	02000313          	li	t1,32
    14a4:	de5ff06f          	j	1288 <main+0x224>
    14a8:	ffe78513          	addi	a0,a5,-2
    14ac:	00300e13          	li	t3,3
    14b0:	f4ae66e3          	bltu	t3,a0,13fc <main+0x398>
    14b4:	07f00513          	li	a0,127
    14b8:	0ff00e13          	li	t3,255
    14bc:	f61ff06f          	j	141c <main+0x3b8>
    14c0:	fe060e13          	addi	t3,a2,-32
    14c4:	03ce0e33          	mul	t3,t3,t3
    14c8:	2a300093          	li	ra,675
    14cc:	fe078513          	addi	a0,a5,-32
    14d0:	02a50533          	mul	a0,a0,a0
    14d4:	01c50533          	add	a0,a0,t3
    14d8:	f2a0c2e3          	blt	ra,a0,13fc <main+0x398>
    14dc:	0ff00413          	li	s0,255
    14e0:	16a45663          	bge	s0,a0,164c <main+0x5e8>
    14e4:	01f00513          	li	a0,31
    14e8:	00a70023          	sb	a0,0(a4)
    14ec:	07800513          	li	a0,120
    14f0:	00a700a3          	sb	a0,1(a4)
    14f4:	00178793          	addi	a5,a5,1
    14f8:	00270713          	addi	a4,a4,2
    14fc:	00168693          	addi	a3,a3,1
    1500:	fcf316e3          	bne	t1,a5,14cc <main+0x468>
    1504:	00160613          	addi	a2,a2,1
    1508:	015f0f33          	add	t5,t5,s5
    150c:	001f8f93          	addi	t6,t6,1
    1510:	e4cb98e3          	bne	s7,a2,1360 <main+0x2fc>
    1514:	f31ff06f          	j	1444 <main+0x3e0>
    1518:	01812e03          	lw	t3,24(sp)
    151c:	ff800513          	li	a0,-8
    1520:	00700593          	li	a1,7
    1524:	01f00893          	li	a7,31
    1528:	0027d693          	srli	a3,a5,0x2
    152c:	02de0463          	beq	t3,a3,1554 <main+0x4f0>
    1530:	00de06b3          	add	a3,t3,a3
    1534:	02b68063          	beq	a3,a1,1554 <main+0x4f0>
    1538:	01170023          	sb	a7,0(a4)
    153c:	00a700a3          	sb	a0,1(a4)
    1540:	00178793          	addi	a5,a5,1
    1544:	00270713          	addi	a4,a4,2
    1548:	eef306e3          	beq	t1,a5,1434 <main+0x3d0>
    154c:	0027d693          	srli	a3,a5,0x2
    1550:	fede10e3          	bne	t3,a3,1530 <main+0x4cc>
    1554:	00070023          	sb	zero,0(a4)
    1558:	00a700a3          	sb	a0,1(a4)
    155c:	00178793          	addi	a5,a5,1
    1560:	00270713          	addi	a4,a4,2
    1564:	fcf312e3          	bne	t1,a5,1528 <main+0x4c4>
    1568:	ecdff06f          	j	1434 <main+0x3d0>
    156c:	e8fce8e3          	bltu	s9,a5,13fc <main+0x398>
    1570:	0367d533          	divu	a0,a5,s6
    1574:	00ae8533          	add	a0,t4,a0
    1578:	08454503          	lbu	a0,132(a0)
    157c:	e80500e3          	beqz	a0,13fc <main+0x398>
    1580:	00d00e13          	li	t3,13
    1584:	e6ce6ce3          	bltu	t3,a2,13fc <main+0x398>
    1588:	00600e13          	li	t3,6
    158c:	03c7fe33          	remu	t3,a5,t3
    1590:	00500093          	li	ra,5
    1594:	e61e04e3          	beq	t3,ra,13fc <main+0x398>
    1598:	fbf50513          	addi	a0,a0,-65
    159c:	00351093          	slli	ra,a0,0x3
    15a0:	40a08533          	sub	a0,ra,a0
    15a4:	02412083          	lw	ra,36(sp)
    15a8:	00a08533          	add	a0,ra,a0
    15ac:	01412083          	lw	ra,20(sp)
    15b0:	00150533          	add	a0,a0,ra
    15b4:	0a854503          	lbu	a0,168(a0)
    15b8:	01000093          	li	ra,16
    15bc:	01c0d0b3          	srl	ra,ra,t3
    15c0:	00157533          	and	a0,a0,ra
    15c4:	e2050ce3          	beqz	a0,13fc <main+0x398>
    15c8:	01600093          	li	ra,22
    15cc:	0fd00513          	li	a0,253
    15d0:	02000e13          	li	t3,32
    15d4:	e41d94e3          	bne	s11,ra,141c <main+0x3b8>
    15d8:	00700513          	li	a0,7
    15dc:	0e000e13          	li	t3,224
    15e0:	e3dff06f          	j	141c <main+0x3b8>
    15e4:	1602d503          	lhu	a0,352(t0)
    15e8:	0027de13          	srli	t3,a5,0x2
    15ec:	41c48e33          	sub	t3,s1,t3
    15f0:	41c55533          	sra	a0,a0,t3
    15f4:	00157513          	andi	a0,a0,1
    15f8:	e00502e3          	beqz	a0,13fc <main+0x398>
    15fc:	0cf00513          	li	a0,207
    1600:	0fb00e13          	li	t3,251
    1604:	e19ff06f          	j	141c <main+0x3b8>
    1608:	03900513          	li	a0,57
    160c:	0c900e13          	li	t3,201
    1610:	e0dff06f          	j	141c <main+0x3b8>
    1614:	01c12083          	lw	ra,28(sp)
    1618:	03100513          	li	a0,49
    161c:	000e0713          	mv	a4,t3
    1620:	dc154ee3          	blt	a0,ra,13fc <main+0x398>
    1624:	00800513          	li	a0,8
    1628:	06155c63          	bge	a0,ra,16a0 <main+0x63c>
    162c:	02c12503          	lw	a0,44(sp)
    1630:	ffc55503          	lhu	a0,-4(a0)
    1634:	0ff57e13          	zext.b	t3,a0
    1638:	00855513          	srli	a0,a0,0x8
    163c:	de1ff06f          	j	141c <main+0x3b8>
    1640:	0ff00513          	li	a0,255
    1644:	0e000e13          	li	t3,224
    1648:	dd5ff06f          	j	141c <main+0x3b8>
    164c:	00070023          	sb	zero,0(a4)
    1650:	ffd00513          	li	a0,-3
    1654:	e9dff06f          	j	14f0 <main+0x48c>
    1658:	41f75093          	srai	ra,a4,0x1f
    165c:	00e0c433          	xor	s0,ra,a4
    1660:	41f5d713          	srai	a4,a1,0x1f
    1664:	401400b3          	sub	ra,s0,ra
    1668:	00812e23          	sw	s0,28(sp)
    166c:	00b74433          	xor	s0,a4,a1
    1670:	40e40733          	sub	a4,s0,a4
    1674:	00e080b3          	add	ra,ra,a4
    1678:	021dca63          	blt	s11,ra,16ac <main+0x648>
    167c:	07f00713          	li	a4,127
    1680:	00ee0023          	sb	a4,0(t3) # 810000 <__freertos_irq_stack_top+0x7f74e0>
    1684:	00600713          	li	a4,6
    1688:	00ee00a3          	sb	a4,1(t3)
    168c:	00178793          	addi	a5,a5,1
    1690:	002e0e13          	addi	t3,t3,2
    1694:	00168693          	addi	a3,a3,1
    1698:	d2f318e3          	bne	t1,a5,13c8 <main+0x364>
    169c:	d99ff06f          	j	1434 <main+0x3d0>
    16a0:	0ff00513          	li	a0,255
    16a4:	0ff00e13          	li	t3,255
    16a8:	d75ff06f          	j	141c <main+0x3b8>
    16ac:	01f00713          	li	a4,31
    16b0:	00ee0023          	sb	a4,0(t3)
    16b4:	ff800713          	li	a4,-8
    16b8:	fd1ff06f          	j	1688 <main+0x624>
    16bc:	00088813          	mv	a6,a7
    16c0:	02000b93          	li	s7,32
    16c4:	02000313          	li	t1,32
    16c8:	bc1ff06f          	j	1288 <main+0x224>
    16cc:	1f1d70e3          	bgeu	s10,a7,20ac <main+0x1048>
    16d0:	01500693          	li	a3,21
    16d4:	00088813          	mv	a6,a7
    16d8:	00dd9c63          	bne	s11,a3,16f0 <main+0x68c>
    16dc:	05412583          	lw	a1,84(sp)
    16e0:	01000a93          	li	s5,16
    16e4:	2d000b93          	li	s7,720
    16e8:	00400313          	li	t1,4
    16ec:	bb5ff06f          	j	12a0 <main+0x23c>
    16f0:	01000b93          	li	s7,16
    16f4:	01000313          	li	t1,16
    16f8:	b9b6f8e3          	bgeu	a3,s11,1288 <main+0x224>
    16fc:	000016b7          	lui	a3,0x1
    1700:	80068593          	addi	a1,a3,-2048 # 800 <CUSTOM2+0x7a5>
    1704:	01f586b3          	add	a3,a1,t6
    1708:	0000c637          	lui	a2,0xc
    170c:	08000a93          	li	s5,128
    1710:	01000b93          	li	s7,16
    1714:	04000313          	li	t1,64
    1718:	b8d67ae3          	bgeu	a2,a3,12ac <main+0x248>
    171c:	00400513          	li	a0,4
    1720:	01d020ef          	jal	ra,3f3c <stop>
    1724:	000107b7          	lui	a5,0x10
    1728:	40d78b33          	sub	s6,a5,a3
    172c:	02412783          	lw	a5,36(sp)
    1730:	00098613          	mv	a2,s3
    1734:	008009b7          	lui	s3,0x800
    1738:	1747ae83          	lw	t4,372(a5) # 10174 <game_runtime.c.8deeb232+0x7d25>
    173c:	17478493          	addi	s1,a5,372
    1740:	013689b3          	add	s3,a3,s3
    1744:	000ec783          	lbu	a5,0(t4)
    1748:	340a0713          	addi	a4,s4,832
    174c:	400a0a93          	addi	s5,s4,1024
    1750:	00000293          	li	t0,0
    1754:	10000db7          	lui	s11,0x10000
    1758:	01000093          	li	ra,16
    175c:	81f00c93          	li	s9,-2017
    1760:	01900f93          	li	t6,25
    1764:	00d00913          	li	s2,13
    1768:	000a0813          	mv	a6,s4
    176c:	000e0b93          	mv	s7,t3
    1770:	00060513          	mv	a0,a2
    1774:	00000593          	li	a1,0
    1778:	18078e63          	beqz	a5,1914 <main+0x8b0>
    177c:	00158593          	addi	a1,a1,1
    1780:	00be87b3          	add	a5,t4,a1
    1784:	0007c783          	lbu	a5,0(a5)
    1788:	fe079ae3          	bnez	a5,177c <main+0x718>
    178c:	00159893          	slli	a7,a1,0x1
    1790:	00b888b3          	add	a7,a7,a1
    1794:	00389393          	slli	t2,a7,0x3
    1798:	00f38393          	addi	t2,t2,15
    179c:	ff03f393          	andi	t2,t2,-16
    17a0:	00439313          	slli	t1,t2,0x4
    17a4:	005306b3          	add	a3,t1,t0
    17a8:	00289893          	slli	a7,a7,0x2
    17ac:	f6db68e3          	bltu	s6,a3,171c <main+0x6b8>
    17b0:	006987b3          	add	a5,s3,t1
    17b4:	00578633          	add	a2,a5,t0
    17b8:	0137be33          	sltu	t3,a5,s3
    17bc:	00f637b3          	sltu	a5,a2,a5
    17c0:	01c787b3          	add	a5,a5,t3
    17c4:	f4079ce3          	bnez	a5,171c <main+0x6b8>
    17c8:	f4cdeae3          	bltu	s11,a2,171c <main+0x6b8>
    17cc:	f0100793          	li	a5,-255
    17d0:	00598f33          	add	t5,s3,t0
    17d4:	00f71723          	sh	a5,14(a4)
    17d8:	00100793          	li	a5,1
    17dc:	00f72823          	sw	a5,16(a4)
    17e0:	01e72023          	sw	t5,0(a4)
    17e4:	00772223          	sw	t2,4(a4)
    17e8:	01171423          	sh	a7,8(a4)
    17ec:	00171523          	sh	ra,10(a4)
    17f0:	01971623          	sh	s9,12(a4)
    17f4:	00072a23          	sw	zero,20(a4)
    17f8:	00072c23          	sw	zero,24(a4)
    17fc:	00072e23          	sw	zero,28(a4)
    1800:	000f0793          	mv	a5,t5
    1804:	006f0633          	add	a2,t5,t1
    1808:	00030863          	beqz	t1,1818 <main+0x7b4>
    180c:	00078023          	sb	zero,0(a5)
    1810:	00178793          	addi	a5,a5,1
    1814:	fef61ce3          	bne	a2,a5,180c <main+0x7a8>
    1818:	00000313          	li	t1,0
    181c:	00000e13          	li	t3,0
    1820:	00c00613          	li	a2,12
    1824:	0c088863          	beqz	a7,18f4 <main+0x890>
    1828:	01012e23          	sw	a6,28(sp)
    182c:	00098813          	mv	a6,s3
    1830:	00050993          	mv	s3,a0
    1834:	00135a13          	srli	s4,t1,0x1
    1838:	01cf0533          	add	a0,t5,t3
    183c:	00000793          	li	a5,0
    1840:	01c12a23          	sw	t3,20(sp)
    1844:	01412c23          	sw	s4,24(sp)
    1848:	06c0006f          	j	18b4 <main+0x850>
    184c:	02c7fe33          	remu	t3,a5,a2
    1850:	07cd6663          	bltu	s10,t3,18bc <main+0x858>
    1854:	005e82b3          	add	t0,t4,t0
    1858:	0002c283          	lbu	t0,0(t0)
    185c:	fbf28293          	addi	t0,t0,-65
    1860:	0ff2fa13          	zext.b	s4,t0
    1864:	054fec63          	bltu	t6,s4,18bc <main+0x858>
    1868:	04696a63          	bltu	s2,t1,18bc <main+0x858>
    186c:	02412403          	lw	s0,36(sp)
    1870:	00329a13          	slli	s4,t0,0x3
    1874:	405a02b3          	sub	t0,s4,t0
    1878:	005402b3          	add	t0,s0,t0
    187c:	01812403          	lw	s0,24(sp)
    1880:	001e5e13          	srli	t3,t3,0x1
    1884:	01c0de33          	srl	t3,ra,t3
    1888:	008282b3          	add	t0,t0,s0
    188c:	18c2c283          	lbu	t0,396(t0)
    1890:	01c2f2b3          	and	t0,t0,t3
    1894:	02028463          	beqz	t0,18bc <main+0x858>
    1898:	00700e13          	li	t3,7
    189c:	0ff00293          	li	t0,255
    18a0:	00550023          	sb	t0,0(a0)
    18a4:	01c500a3          	sb	t3,1(a0)
    18a8:	00178793          	addi	a5,a5,1
    18ac:	00250513          	addi	a0,a0,2
    18b0:	03178463          	beq	a5,a7,18d8 <main+0x874>
    18b4:	02c7d2b3          	divu	t0,a5,a2
    18b8:	f8b2eae3          	bltu	t0,a1,184c <main+0x7e8>
    18bc:	0f800e13          	li	t3,248
    18c0:	01f00293          	li	t0,31
    18c4:	00550023          	sb	t0,0(a0)
    18c8:	01c500a3          	sb	t3,1(a0)
    18cc:	00178793          	addi	a5,a5,1
    18d0:	00250513          	addi	a0,a0,2
    18d4:	ff1790e3          	bne	a5,a7,18b4 <main+0x850>
    18d8:	01412e03          	lw	t3,20(sp)
    18dc:	00130313          	addi	t1,t1,1
    18e0:	007e0e33          	add	t3,t3,t2
    18e4:	f41318e3          	bne	t1,ra,1834 <main+0x7d0>
    18e8:	00098513          	mv	a0,s3
    18ec:	00080993          	mv	s3,a6
    18f0:	01c12803          	lw	a6,28(sp)
    18f4:	02070713          	addi	a4,a4,32
    18f8:	00448493          	addi	s1,s1,4
    18fc:	04ea8063          	beq	s5,a4,193c <main+0x8d8>
    1900:	0004ae83          	lw	t4,0(s1)
    1904:	00068293          	mv	t0,a3
    1908:	00000593          	li	a1,0
    190c:	000ec783          	lbu	a5,0(t4)
    1910:	e60796e3          	bnez	a5,177c <main+0x718>
    1914:	e05b64e3          	bltu	s6,t0,171c <main+0x6b8>
    1918:	00028693          	mv	a3,t0
    191c:	00000313          	li	t1,0
    1920:	00000393          	li	t2,0
    1924:	00000893          	li	a7,0
    1928:	ea5ff06f          	j	17cc <main+0x768>
    192c:	00b00813          	li	a6,11
    1930:	02000b93          	li	s7,32
    1934:	02000313          	li	t1,32
    1938:	951ff06f          	j	1288 <main+0x224>
    193c:	000096b7          	lui	a3,0x9
    1940:	0000c737          	lui	a4,0xc
    1944:	000017b7          	lui	a5,0x1
    1948:	00d806b3          	add	a3,a6,a3
    194c:	00e80733          	add	a4,a6,a4
    1950:	84178793          	addi	a5,a5,-1983 # 841 <CUSTOM2+0x7e6>
    1954:	02000593          	li	a1,32
    1958:	01052823          	sw	a6,16(a0)
    195c:	00b52a23          	sw	a1,20(a0)
    1960:	01552c23          	sw	s5,24(a0)
    1964:	02d52023          	sw	a3,32(a0)
    1968:	02e52223          	sw	a4,36(a0)
    196c:	02f51623          	sh	a5,44(a0)
    1970:	020507a3          	sb	zero,47(a0)
    1974:	00850e37          	lui	t3,0x850
    1978:	03050613          	addi	a2,a0,48
    197c:	000b9e63          	bnez	s7,1998 <main+0x934>
    1980:	00100513          	li	a0,1
    1984:	8a5ff06f          	j	1228 <main+0x1c4>
    1988:	ff800813          	li	a6,-8
    198c:	04000b93          	li	s7,64
    1990:	04000313          	li	t1,64
    1994:	8f5ff06f          	j	1288 <main+0x224>
    1998:	0ff0000f          	fence
    199c:	0000500f          	.word	0x0000500f
    19a0:	0ff0000f          	fence
    19a4:	f8100737          	lui	a4,0xf8100
    19a8:	00c72683          	lw	a3,12(a4) # f810000c <__freertos_irq_stack_top+0xf80e74ec>
    19ac:	0016f693          	andi	a3,a3,1
    19b0:	04069863          	bnez	a3,1a00 <main+0x99c>
    19b4:	002006b7          	lui	a3,0x200
    19b8:	04d72023          	sw	a3,64(a4)
    19bc:	003c26b7          	lui	a3,0x3c2
    19c0:	04d72223          	sw	a3,68(a4)
    19c4:	0ff0000f          	fence
    19c8:	00c72683          	lw	a3,12(a4)
    19cc:	0016f693          	andi	a3,a3,1
    19d0:	02069863          	bnez	a3,1a00 <main+0x99c>
    19d4:	07772e23          	sw	s7,124(a4)
    19d8:	0ff0000f          	fence
    19dc:	00001737          	lui	a4,0x1
    19e0:	2d000693          	li	a3,720
    19e4:	0b010813          	addi	a6,sp,176
    19e8:	a0070713          	addi	a4,a4,-1536 # a00 <CUSTOM2+0x9a5>
    19ec:	50000613          	li	a2,1280
    19f0:	002005b7          	lui	a1,0x200
    19f4:	f8100537          	lui	a0,0xf8100
    19f8:	4d9010ef          	jal	ra,36d0 <engine_fill_submit>
    19fc:	0a050c63          	beqz	a0,1ab4 <main+0xa50>
    1a00:	00500513          	li	a0,5
    1a04:	538020ef          	jal	ra,3f3c <stop>
    1a08:	001fd893          	srli	a7,t6,0x1
    1a0c:	01800513          	li	a0,24
    1a10:	00188893          	addi	a7,a7,1
    1a14:	00200093          	li	ra,2
    1a18:	fff00e13          	li	t3,-1
    1a1c:	ff800493          	li	s1,-8
    1a20:	00068593          	mv	a1,a3
    1a24:	0206cc63          	bltz	a3,1a5c <main+0x9f8>
    1a28:	05f56063          	bltu	a0,t6,1a68 <main+0xa04>
    1a2c:	02b8ee63          	bltu	a7,a1,1a68 <main+0xa04>
    1a30:	06b0d463          	bge	ra,a1,1a98 <main+0xa34>
    1a34:	07f00593          	li	a1,127
    1a38:	00b70023          	sb	a1,0(a4)
    1a3c:	00600593          	li	a1,6
    1a40:	00b700a3          	sb	a1,1(a4)
    1a44:	00178793          	addi	a5,a5,1
    1a48:	00270713          	addi	a4,a4,2
    1a4c:	00168693          	addi	a3,a3,1 # 3c2001 <__freertos_irq_stack_top+0x3a94e1>
    1a50:	9ef302e3          	beq	t1,a5,1434 <main+0x3d0>
    1a54:	00068593          	mv	a1,a3
    1a58:	fc06d8e3          	bgez	a3,1a28 <main+0x9c4>
    1a5c:	01000593          	li	a1,16
    1a60:	40f585b3          	sub	a1,a1,a5
    1a64:	fdf574e3          	bgeu	a0,t6,1a2c <main+0x9c8>
    1a68:	01f00593          	li	a1,31
    1a6c:	00b70023          	sb	a1,0(a4)
    1a70:	009700a3          	sb	s1,1(a4)
    1a74:	00178793          	addi	a5,a5,1
    1a78:	00270713          	addi	a4,a4,2
    1a7c:	00168693          	addi	a3,a3,1
    1a80:	fa6790e3          	bne	a5,t1,1a20 <main+0x9bc>
    1a84:	00160613          	addi	a2,a2,1 # c001 <game_runtime.c.8deeb232+0x3bb2>
    1a88:	015f0f33          	add	t5,t5,s5
    1a8c:	001f8f93          	addi	t6,t6,1
    1a90:	8ccb98e3          	bne	s7,a2,1360 <main+0x2fc>
    1a94:	9b1ff06f          	j	1444 <main+0x3e0>
    1a98:	01c70023          	sb	t3,0(a4)
    1a9c:	01c700a3          	sb	t3,1(a4)
    1aa0:	00178793          	addi	a5,a5,1
    1aa4:	00270713          	addi	a4,a4,2
    1aa8:	00168693          	addi	a3,a3,1
    1aac:	f6f31ae3          	bne	t1,a5,1a20 <main+0x9bc>
    1ab0:	985ff06f          	j	1434 <main+0x3d0>
    1ab4:	0b012783          	lw	a5,176(sp)
    1ab8:	f8100737          	lui	a4,0xf8100
    1abc:	03872683          	lw	a3,56(a4) # f8100038 <__freertos_irq_stack_top+0xf80e7518>
    1ac0:	40f686b3          	sub	a3,a3,a5
    1ac4:	fe06cce3          	bltz	a3,1abc <main+0xa58>
    1ac8:	0ff0000f          	fence
    1acc:	08472683          	lw	a3,132(a4)
    1ad0:	08072703          	lw	a4,128(a4)
    1ad4:	5c069463          	bnez	a3,209c <main+0x1038>
    1ad8:	f8101737          	lui	a4,0xf8101
    1adc:	00072683          	lw	a3,0(a4) # f8101000 <__freertos_irq_stack_top+0xf80e84e0>
    1ae0:	445357b7          	lui	a5,0x44535
    1ae4:	03178793          	addi	a5,a5,49 # 44535031 <__freertos_irq_stack_top+0x4451c511>
    1ae8:	00f68463          	beq	a3,a5,1af0 <main+0xa8c>
    1aec:	0940106f          	j	2b80 <main+0x1b1c>
    1af0:	00472683          	lw	a3,4(a4)
    1af4:	000307b7          	lui	a5,0x30
    1af8:	00f68463          	beq	a3,a5,1b00 <main+0xa9c>
    1afc:	0840106f          	j	2b80 <main+0x1b1c>
    1b00:	00872783          	lw	a5,8(a4)
    1b04:	0097f793          	andi	a5,a5,9
    1b08:	00078463          	beqz	a5,1b10 <main+0xaac>
    1b0c:	0740106f          	j	2b80 <main+0x1b1c>
    1b10:	00c72783          	lw	a5,12(a4)
    1b14:	01072603          	lw	a2,16(a4)
    1b18:	00079463          	bnez	a5,1b20 <main+0xabc>
    1b1c:	0640106f          	j	2b80 <main+0x1b1c>
    1b20:	00061463          	bnez	a2,1b28 <main+0xac4>
    1b24:	05c0106f          	j	2b80 <main+0x1b1c>
    1b28:	00001837          	lui	a6,0x1
    1b2c:	00179793          	slli	a5,a5,0x1
    1b30:	a0080813          	addi	a6,a6,-1536 # a00 <CUSTOM2+0x9a5>
    1b34:	00f87463          	bgeu	a6,a5,1b3c <main+0xad8>
    1b38:	0480106f          	j	2b80 <main+0x1b1c>
    1b3c:	fff60613          	addi	a2,a2,-1
    1b40:	00261693          	slli	a3,a2,0x2
    1b44:	00c68533          	add	a0,a3,a2
    1b48:	01e65593          	srli	a1,a2,0x1e
    1b4c:	ffe00637          	lui	a2,0xffe00
    1b50:	00d536b3          	sltu	a3,a0,a3
    1b54:	fff60613          	addi	a2,a2,-1 # ffdfffff <__freertos_irq_stack_top+0xffde74df>
    1b58:	00c78633          	add	a2,a5,a2
    1b5c:	00b686b3          	add	a3,a3,a1
    1b60:	00f637b3          	sltu	a5,a2,a5
    1b64:	00951593          	slli	a1,a0,0x9
    1b68:	00969693          	slli	a3,a3,0x9
    1b6c:	01755513          	srli	a0,a0,0x17
    1b70:	00d566b3          	or	a3,a0,a3
    1b74:	00c58633          	add	a2,a1,a2
    1b78:	40f007b3          	neg	a5,a5
    1b7c:	00b635b3          	sltu	a1,a2,a1
    1b80:	40d787b3          	sub	a5,a5,a3
    1b84:	00b78463          	beq	a5,a1,1b8c <main+0xb28>
    1b88:	7f90006f          	j	2b80 <main+0x1b1c>
    1b8c:	ffc007b7          	lui	a5,0xffc00
    1b90:	ffe78793          	addi	a5,a5,-2 # ffbffffe <__freertos_irq_stack_top+0xffbe74de>
    1b94:	00c7e463          	bltu	a5,a2,1b9c <main+0xb38>
    1b98:	7e90006f          	j	2b80 <main+0x1b1c>
    1b9c:	002007b7          	lui	a5,0x200
    1ba0:	00f72a23          	sw	a5,20(a4)
    1ba4:	004007b7          	lui	a5,0x400
    1ba8:	00f72c23          	sw	a5,24(a4)
    1bac:	01072e23          	sw	a6,28(a4)
    1bb0:	02072023          	sw	zero,32(a4)
    1bb4:	0ff0000f          	fence
    1bb8:	00100793          	li	a5,1
    1bbc:	02f72223          	sw	a5,36(a4)
    1bc0:	0ff0000f          	fence
    1bc4:	f8101537          	lui	a0,0xf8101
    1bc8:	00852783          	lw	a5,8(a0) # f8101008 <__freertos_irq_stack_top+0xf80e84e8>
    1bcc:	0087f713          	andi	a4,a5,8
    1bd0:	fe071ce3          	bnez	a4,1bc8 <main+0xb64>
    1bd4:	0107f713          	andi	a4,a5,16
    1bd8:	7a0710e3          	bnez	a4,2b78 <main+0x1b14>
    1bdc:	0017f793          	andi	a5,a5,1
    1be0:	fe0784e3          	beqz	a5,1bc8 <main+0xb64>
    1be4:	04f12823          	sw	a5,80(sp)
    1be8:	f81007b7          	lui	a5,0xf8100
    1bec:	00c7a703          	lw	a4,12(a5) # f810000c <__freertos_irq_stack_top+0xf80e74ec>
    1bf0:	00177713          	andi	a4,a4,1
    1bf4:	76071ee3          	bnez	a4,2b70 <main+0x1b0c>
    1bf8:	008006b7          	lui	a3,0x800
    1bfc:	04d7a423          	sw	a3,72(a5)
    1c00:	00890737          	lui	a4,0x890
    1c04:	04e7a623          	sw	a4,76(a5)
    1c08:	0ff0000f          	fence
    1c0c:	00c7a703          	lw	a4,12(a5)
    1c10:	00177713          	andi	a4,a4,1
    1c14:	74071ee3          	bnez	a4,2b70 <main+0x1b0c>
    1c18:	00700713          	li	a4,7
    1c1c:	0ae7a423          	sw	a4,168(a5)
    1c20:	0ff0000f          	fence
    1c24:	0047a603          	lw	a2,4(a5)
    1c28:	00050737          	lui	a4,0x50
    1c2c:	74e612e3          	bne	a2,a4,2b70 <main+0x1b0c>
    1c30:	00c7a703          	lw	a4,12(a5)
    1c34:	00177713          	andi	a4,a4,1
    1c38:	72071ce3          	bnez	a4,2b70 <main+0x1b0c>
    1c3c:	0cd7a823          	sw	a3,208(a5)
    1c40:	00804737          	lui	a4,0x804
    1c44:	0ce7aa23          	sw	a4,212(a5)
    1c48:	04000713          	li	a4,64
    1c4c:	0ce7ac23          	sw	a4,216(a5)
    1c50:	0ff0000f          	fence
    1c54:	f81026b7          	lui	a3,0xf8102
    1c58:	00400713          	li	a4,4
    1c5c:	02e6a223          	sw	a4,36(a3) # f8102024 <__freertos_irq_stack_top+0xf80e9504>
    1c60:	00200713          	li	a4,2
    1c64:	02e6a423          	sw	a4,40(a3)
    1c68:	10000593          	li	a1,256
    1c6c:	02b6a623          	sw	a1,44(a3)
    1c70:	0ff0000f          	fence
    1c74:	00300713          	li	a4,3
    1c78:	02e6a023          	sw	a4,32(a3)
    1c7c:	0ff0000f          	fence
    1c80:	00100713          	li	a4,1
    1c84:	02e6aa23          	sw	a4,52(a3)
    1c88:	0ff0000f          	fence
    1c8c:	f8b0c637          	lui	a2,0xf8b0c
    1c90:	ff862903          	lw	s2,-8(a2) # f8b0bff8 <__freertos_irq_stack_top+0xf8af34d8>
    1c94:	ff862803          	lw	a6,-8(a2)
    1c98:	0ed12023          	sw	a3,224(sp)
    1c9c:	04c12683          	lw	a3,76(sp)
    1ca0:	0cf12c23          	sw	a5,216(sp)
    1ca4:	000e17b7          	lui	a5,0xe1
    1ca8:	0ca12e23          	sw	a0,220(sp)
    1cac:	0ed12223          	sw	a3,228(sp)
    1cb0:	0e012423          	sw	zero,232(sp)
    1cb4:	0e012623          	sw	zero,236(sp)
    1cb8:	0e012823          	sw	zero,240(sp)
    1cbc:	0e012a23          	sw	zero,244(sp)
    1cc0:	0e012c23          	sw	zero,248(sp)
    1cc4:	0e012e23          	sw	zero,252(sp)
    1cc8:	10f12023          	sw	a5,256(sp)
    1ccc:	10012223          	sw	zero,260(sp)
    1cd0:	10012423          	sw	zero,264(sp)
    1cd4:	10012623          	sw	zero,268(sp)
    1cd8:	ff862783          	lw	a5,-8(a2)
    1cdc:	00a00737          	lui	a4,0xa00
    1ce0:	465257b7          	lui	a5,0x46525
    1ce4:	d3778793          	addi	a5,a5,-713 # 46524d37 <__freertos_irq_stack_top+0x4650c217>
    1ce8:	00f72023          	sw	a5,0(a4) # a00000 <__freertos_irq_stack_top+0x9e74e0>
    1cec:	000017b7          	lui	a5,0x1
    1cf0:	00b72223          	sw	a1,4(a4)
    1cf4:	80078793          	addi	a5,a5,-2048 # 800 <CUSTOM2+0x7a5>
    1cf8:	00f72423          	sw	a5,8(a4)
    1cfc:	00072623          	sw	zero,12(a4)
    1d00:	00d72823          	sw	a3,16(a4)
    1d04:	50000793          	li	a5,1280
    1d08:	00f72a23          	sw	a5,20(a4)
    1d0c:	2d000793          	li	a5,720
    1d10:	00f72c23          	sw	a5,24(a4)
    1d14:	06852683          	lw	a3,104(a0)
    1d18:	00c007b7          	lui	a5,0xc00
    1d1c:	00b00637          	lui	a2,0xb00
    1d20:	00d72e23          	sw	a3,28(a4)
    1d24:	494e5737          	lui	a4,0x494e5
    1d28:	03570713          	addi	a4,a4,53 # 494e5035 <__freertos_irq_stack_top+0x494cc515>
    1d2c:	00e7a023          	sw	a4,0(a5) # c00000 <__freertos_irq_stack_top+0xbe74e0>
    1d30:	01353737          	lui	a4,0x1353
    1d34:	83970713          	addi	a4,a4,-1991 # 1352839 <__freertos_irq_stack_top+0x1339d19>
    1d38:	00e7a223          	sw	a4,4(a5)
    1d3c:	00010737          	lui	a4,0x10
    1d40:	00e7a423          	sw	a4,8(a5)
    1d44:	0007a623          	sw	zero,12(a5)
    1d48:	0007a823          	sw	zero,16(a5)
    1d4c:	03c00713          	li	a4,60
    1d50:	00e7aa23          	sw	a4,20(a5)
    1d54:	04812703          	lw	a4,72(sp)
    1d58:	20000793          	li	a5,512
    1d5c:	000046b7          	lui	a3,0x4
    1d60:	34f72a23          	sw	a5,852(a4) # 10354 <game_runtime.c.8deeb232+0x7f05>
    1d64:	00000793          	li	a5,0
    1d68:	00279713          	slli	a4,a5,0x2
    1d6c:	00c70733          	add	a4,a4,a2
    1d70:	00f72023          	sw	a5,0(a4)
    1d74:	00178793          	addi	a5,a5,1
    1d78:	fed798e3          	bne	a5,a3,1d68 <main+0xd04>
    1d7c:	04c12703          	lw	a4,76(sp)
    1d80:	03c00793          	li	a5,60
    1d84:	02012623          	sw	zero,44(sp)
    1d88:	02f757b3          	divu	a5,a4,a5
    1d8c:	02012023          	sw	zero,32(sp)
    1d90:	00012e23          	sw	zero,28(sp)
    1d94:	00012a23          	sw	zero,20(sp)
    1d98:	00012c23          	sw	zero,24(sp)
    1d9c:	00000d13          	li	s10,0
    1da0:	02012a23          	sw	zero,52(sp)
    1da4:	02012c23          	sw	zero,56(sp)
    1da8:	00200493          	li	s1,2
    1dac:	00200b13          	li	s6,2
    1db0:	fff00a13          	li	s4,-1
    1db4:	04f12e23          	sw	a5,92(sp)
    1db8:	8c818793          	addi	a5,gp,-1848 # 5788 <records>
    1dbc:	06f12a23          	sw	a5,116(sp)
    1dc0:	000097b7          	lui	a5,0x9
    1dc4:	80078793          	addi	a5,a5,-2048 # 8800 <game_runtime.c.8deeb232+0x3b1>
    1dc8:	04f12a23          	sw	a5,84(sp)
    1dcc:	000127b7          	lui	a5,0x12
    1dd0:	04878793          	addi	a5,a5,72 # 12048 <game_runtime.c.8deeb232+0x9bf9>
    1dd4:	08f12023          	sw	a5,128(sp)
    1dd8:	0d810513          	addi	a0,sp,216
    1ddc:	184020ef          	jal	ra,3f60 <service_frame>
    1de0:	00100a93          	li	s5,1
    1de4:	f8102637          	lui	a2,0xf8102
    1de8:	f8b0c7b7          	lui	a5,0xf8b0c
    1dec:	ff87a983          	lw	s3,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af34d8>
    1df0:	01562623          	sw	s5,12(a2) # f810200c <__freertos_irq_stack_top+0xf80e94ec>
    1df4:	0ff0000f          	fence
    1df8:	412987b3          	sub	a5,s3,s2
    1dfc:	00479713          	slli	a4,a5,0x4
    1e00:	40f706b3          	sub	a3,a4,a5
    1e04:	00d73733          	sltu	a4,a4,a3
    1e08:	01c7d793          	srli	a5,a5,0x1c
    1e0c:	40e787b3          	sub	a5,a5,a4
    1e10:	03412583          	lw	a1,52(sp)
    1e14:	00269713          	slli	a4,a3,0x2
    1e18:	00279793          	slli	a5,a5,0x2
    1e1c:	01e6d693          	srli	a3,a3,0x1e
    1e20:	00f6e7b3          	or	a5,a3,a5
    1e24:	03812683          	lw	a3,56(sp)
    1e28:	00b70c33          	add	s8,a4,a1
    1e2c:	00ec3733          	sltu	a4,s8,a4
    1e30:	00d787b3          	add	a5,a5,a3
    1e34:	01062d83          	lw	s11,16(a2)
    1e38:	00f70933          	add	s2,a4,a5
    1e3c:	01462883          	lw	a7,20(a2)
    1e40:	04c12403          	lw	s0,76(sp)
    1e44:	01862803          	lw	a6,24(a2)
    1e48:	01812783          	lw	a5,24(sp)
    1e4c:	00040613          	mv	a2,s0
    1e50:	00000693          	li	a3,0
    1e54:	0107e7b3          	or	a5,a5,a6
    1e58:	000c0513          	mv	a0,s8
    1e5c:	00090593          	mv	a1,s2
    1e60:	011d6d33          	or	s10,s10,a7
    1e64:	00f12c23          	sw	a5,24(sp)
    1e68:	19d020ef          	jal	ra,4804 <__udivdi3>
    1e6c:	00050b93          	mv	s7,a0
    1e70:	00040613          	mv	a2,s0
    1e74:	00000693          	li	a3,0
    1e78:	000c0513          	mv	a0,s8
    1e7c:	00090593          	mv	a1,s2
    1e80:	63d020ef          	jal	ra,4cbc <__umoddi3>
    1e84:	02a12a23          	sw	a0,52(sp)
    1e88:	02b12c23          	sw	a1,56(sp)
    1e8c:	4d7afce3          	bgeu	s5,s7,2b64 <main+0x1b00>
    1e90:	60000713          	li	a4,1536
    1e94:	010df793          	andi	a5,s11,16
    1e98:	02e12823          	sw	a4,48(sp)
    1e9c:	00078663          	beqz	a5,1ea8 <main+0xe44>
    1ea0:	20000793          	li	a5,512
    1ea4:	02f12823          	sw	a5,48(sp)
    1ea8:	003dd713          	srli	a4,s11,0x3
    1eac:	002dd793          	srli	a5,s11,0x2
    1eb0:	001dd693          	srli	a3,s11,0x1
    1eb4:	0016f693          	andi	a3,a3,1
    1eb8:	00177713          	andi	a4,a4,1
    1ebc:	0017f793          	andi	a5,a5,1
    1ec0:	02c12c03          	lw	s8,44(sp)
    1ec4:	06d12c23          	sw	a3,120(sp)
    1ec8:	40f707b3          	sub	a5,a4,a5
    1ecc:	001df693          	andi	a3,s11,1
    1ed0:	000d0913          	mv	s2,s10
    1ed4:	06d12e23          	sw	a3,124(sp)
    1ed8:	000b8d13          	mv	s10,s7
    1edc:	04f12223          	sw	a5,68(sp)
    1ee0:	00098c93          	mv	s9,s3
    1ee4:	03612e23          	sw	s6,60(sp)
    1ee8:	0d810513          	addi	a0,sp,216
    1eec:	074020ef          	jal	ra,3f60 <service_frame>
    1ef0:	000107b7          	lui	a5,0x10
    1ef4:	54fc7ee3          	bgeu	s8,a5,2c50 <main+0x1bec>
    1ef8:	004c0793          	addi	a5,s8,4
    1efc:	00c00737          	lui	a4,0xc00
    1f00:	00479693          	slli	a3,a5,0x4
    1f04:	00468793          	addi	a5,a3,4 # 4004 <service_frame+0xa4>
    1f08:	00d706b3          	add	a3,a4,a3
    1f0c:	0186a023          	sw	s8,0(a3)
    1f10:	00f70633          	add	a2,a4,a5
    1f14:	00478693          	addi	a3,a5,4 # 10004 <game_runtime.c.8deeb232+0x7bb5>
    1f18:	01b62023          	sw	s11,0(a2)
    1f1c:	00d706b3          	add	a3,a4,a3
    1f20:	0126a023          	sw	s2,0(a3)
    1f24:	01812683          	lw	a3,24(sp)
    1f28:	00878793          	addi	a5,a5,8
    1f2c:	00f707b3          	add	a5,a4,a5
    1f30:	00d7a023          	sw	a3,0(a5)
    1f34:	0330000f          	fence	rw,rw
    1f38:	001c0c13          	addi	s8,s8,1
    1f3c:	01872623          	sw	s8,12(a4) # c0000c <__freertos_irq_stack_top+0xbe74ec>
    1f40:	02812683          	lw	a3,40(sp)
    1f44:	f8b0c737          	lui	a4,0xf8b0c
    1f48:	ff872703          	lw	a4,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af34d8>
    1f4c:	0086a783          	lw	a5,8(a3)
    1f50:	01b6a823          	sw	s11,16(a3)
    1f54:	0426cb83          	lbu	s7,66(a3)
    1f58:	00178793          	addi	a5,a5,1
    1f5c:	00f6a423          	sw	a5,8(a3)
    1f60:	10097793          	andi	a5,s2,256
    1f64:	00f12c23          	sw	a5,24(sp)
    1f68:	00070413          	mv	s0,a4
    1f6c:	40079ee3          	bnez	a5,2b88 <main+0x1b24>
    1f70:	08097793          	andi	a5,s2,128
    1f74:	38078ce3          	beqz	a5,2b0c <main+0x1aa8>
    1f78:	02812703          	lw	a4,40(sp)
    1f7c:	04374783          	lbu	a5,67(a4)
    1f80:	380796e3          	bnez	a5,2b0c <main+0x1aa8>
    1f84:	001bc793          	xori	a5,s7,1
    1f88:	04f70123          	sb	a5,66(a4)
    1f8c:	00100793          	li	a5,1
    1f90:	36fb98e3          	bne	s7,a5,2b00 <main+0x1a9c>
    1f94:	02812703          	lw	a4,40(sp)
    1f98:	07c12683          	lw	a3,124(sp)
    1f9c:	02c72783          	lw	a5,44(a4)
    1fa0:	02f12623          	sw	a5,44(sp)
    1fa4:	03072783          	lw	a5,48(a4)
    1fa8:	04f12023          	sw	a5,64(sp)
    1fac:	07812783          	lw	a5,120(sp)
    1fb0:	40d78733          	sub	a4,a5,a3
    1fb4:	10d79863          	bne	a5,a3,20c4 <main+0x1060>
    1fb8:	03012783          	lw	a5,48(sp)
    1fbc:	02f70733          	mul	a4,a4,a5
    1fc0:	02c12603          	lw	a2,44(sp)
    1fc4:	0003b6b7          	lui	a3,0x3b
    1fc8:	00c70733          	add	a4,a4,a2
    1fcc:	00e6d463          	bge	a3,a4,1fd4 <main+0xf70>
    1fd0:	0003b737          	lui	a4,0x3b
    1fd4:	000016b7          	lui	a3,0x1
    1fd8:	00d75463          	bge	a4,a3,1fe0 <main+0xf7c>
    1fdc:	00001737          	lui	a4,0x1
    1fe0:	04412683          	lw	a3,68(sp)
    1fe4:	02f687b3          	mul	a5,a3,a5
    1fe8:	02812683          	lw	a3,40(sp)
    1fec:	02e6a623          	sw	a4,44(a3) # 102c <init+0x24>
    1ff0:	04012683          	lw	a3,64(sp)
    1ff4:	0002c737          	lui	a4,0x2c
    1ff8:	00d787b3          	add	a5,a5,a3
    1ffc:	00f75463          	bge	a4,a5,2004 <main+0xfa0>
    2000:	0002c7b7          	lui	a5,0x2c
    2004:	00001737          	lui	a4,0x1
    2008:	00e7d463          	bge	a5,a4,2010 <main+0xfac>
    200c:	000017b7          	lui	a5,0x1
    2010:	02812683          	lw	a3,40(sp)
    2014:	0386d703          	lhu	a4,56(a3)
    2018:	02f6a823          	sw	a5,48(a3)
    201c:	00070663          	beqz	a4,2028 <main+0xfc4>
    2020:	fff70713          	addi	a4,a4,-1 # fff <CUSTOM2+0xfa4>
    2024:	02e69c23          	sh	a4,56(a3)
    2028:	04097913          	andi	s2,s2,64
    202c:	0c090663          	beqz	s2,20f8 <main+0x1094>
    2030:	02812603          	lw	a2,40(sp)
    2034:	04164783          	lbu	a5,65(a2)
    2038:	0c078063          	beqz	a5,20f8 <main+0x1094>
    203c:	fff78693          	addi	a3,a5,-1 # fff <CUSTOM2+0xfa4>
    2040:	04d600a3          	sb	a3,65(a2)
    2044:	07800693          	li	a3,120
    2048:	03465783          	lhu	a5,52(a2)
    204c:	03665703          	lhu	a4,54(a2)
    2050:	01462883          	lw	a7,20(a2)
    2054:	02d61c23          	sh	a3,56(a2)
    2058:	00000813          	li	a6,0
    205c:	00000613          	li	a2,0
    2060:	00008337          	lui	t1,0x8
    2064:	08f87063          	bgeu	a6,a5,20e4 <main+0x1080>
    2068:	00006537          	lui	a0,0x6
    206c:	006806b3          	add	a3,a6,t1
    2070:	acc50593          	addi	a1,a0,-1332 # 5acc <game>
    2074:	00169693          	slli	a3,a3,0x1
    2078:	00d586b3          	add	a3,a1,a3
    207c:	0006df03          	lhu	t5,0(a3)
    2080:	acc50513          	addi	a0,a0,-1332
    2084:	005f1593          	slli	a1,t5,0x5
    2088:	00b505b3          	add	a1,a0,a1
    208c:	01a5c503          	lbu	a0,26(a1) # 20001a <__freertos_irq_stack_top+0x1e74fa>
    2090:	000508e3          	beqz	a0,28a0 <main+0x183c>
    2094:	00180813          	addi	a6,a6,1
    2098:	fcdff06f          	j	2064 <main+0x1000>
    209c:	40e787b3          	sub	a5,a5,a4
    20a0:	a207cce3          	bltz	a5,1ad8 <main+0xa74>
    20a4:	00100513          	li	a0,1
    20a8:	695010ef          	jal	ra,3f3c <stop>
    20ac:	00088813          	mv	a6,a7
    20b0:	28000593          	li	a1,640
    20b4:	02000a93          	li	s5,32
    20b8:	01400b93          	li	s7,20
    20bc:	00c00313          	li	t1,12
    20c0:	9e0ff06f          	j	12a0 <main+0x23c>
    20c4:	03012683          	lw	a3,48(sp)
    20c8:	04412603          	lw	a2,68(sp)
    20cc:	00068793          	mv	a5,a3
    20d0:	ee0606e3          	beqz	a2,1fbc <main+0xf58>
    20d4:	0b500793          	li	a5,181
    20d8:	02f687b3          	mul	a5,a3,a5
    20dc:	4087d793          	srai	a5,a5,0x8
    20e0:	eddff06f          	j	1fbc <main+0xf58>
    20e4:	00060a63          	beqz	a2,20f8 <main+0x1094>
    20e8:	02812683          	lw	a3,40(sp)
    20ec:	02e69b23          	sh	a4,54(a3)
    20f0:	0116aa23          	sw	a7,20(a3)
    20f4:	02f69a23          	sh	a5,52(a3)
    20f8:	02812683          	lw	a3,40(sp)
    20fc:	f8b0c737          	lui	a4,0xf8b0c
    2100:	ff872903          	lw	s2,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af34d8>
    2104:	03e6d783          	lhu	a5,62(a3)
    2108:	00c6ab03          	lw	s6,12(a3)
    210c:	0446d983          	lhu	s3,68(a3)
    2110:	000780e3          	beqz	a5,2910 <main+0x18ac>
    2114:	fff78793          	addi	a5,a5,-1
    2118:	01079793          	slli	a5,a5,0x10
    211c:	0107d793          	srli	a5,a5,0x10
    2120:	02f69f23          	sh	a5,62(a3)
    2124:	00079663          	bnez	a5,2130 <main+0x10cc>
    2128:	02800793          	li	a5,40
    212c:	02f69e23          	sh	a5,60(a3)
    2130:	02812683          	lw	a3,40(sp)
    2134:	020df713          	andi	a4,s11,32
    2138:	03a6d783          	lhu	a5,58(a3)
    213c:	24078863          	beqz	a5,238c <main+0x1328>
    2140:	fff78793          	addi	a5,a5,-1
    2144:	01079793          	slli	a5,a5,0x10
    2148:	0107d793          	srli	a5,a5,0x10
    214c:	02f69d23          	sh	a5,58(a3)
    2150:	00070463          	beqz	a4,2158 <main+0x10f4>
    2154:	22078e63          	beqz	a5,2390 <main+0x132c>
    2158:	02812683          	lw	a3,40(sp)
    215c:	f8b0c7b7          	lui	a5,0xf8b0c
    2160:	ff87a703          	lw	a4,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af34d8>
    2164:	ff87a983          	lw	s3,-8(a5)
    2168:	02c6a783          	lw	a5,44(a3)
    216c:	0386db03          	lhu	s6,56(a3)
    2170:	0346d303          	lhu	t1,52(a3)
    2174:	06f12423          	sw	a5,104(sp)
    2178:	0306a783          	lw	a5,48(a3)
    217c:	03c6d883          	lhu	a7,60(a3)
    2180:	0146a803          	lw	a6,20(a3)
    2184:	06f12623          	sw	a5,108(sp)
    2188:	0466c783          	lbu	a5,70(a3)
    218c:	0366d283          	lhu	t0,54(a3)
    2190:	41270933          	sub	s2,a4,s2
    2194:	00000e93          	li	t4,0
    2198:	00000e13          	li	t3,0
    219c:	00000f13          	li	t5,0
    21a0:	00000613          	li	a2,0
    21a4:	09912223          	sw	s9,132(sp)
    21a8:	09a12c23          	sw	s10,152(sp)
    21ac:	00030c93          	mv	s9,t1
    21b0:	09b12e23          	sw	s11,156(sp)
    21b4:	0b312023          	sw	s3,160(sp)
    21b8:	0b212223          	sw	s2,164(sp)
    21bc:	000b0313          	mv	t1,s6
    21c0:	06f12823          	sw	a5,112(sp)
    21c4:	00000a93          	li	s5,0
    21c8:	00008fb7          	lui	t6,0x8
    21cc:	000403b7          	lui	t2,0x40
    21d0:	09712423          	sw	s7,136(sp)
    21d4:	09412623          	sw	s4,140(sp)
    21d8:	08912823          	sw	s1,144(sp)
    21dc:	09812a23          	sw	s8,148(sp)
    21e0:	000e8d13          	mv	s10,t4
    21e4:	00088d93          	mv	s11,a7
    21e8:	00080993          	mv	s3,a6
    21ec:	000e0913          	mv	s2,t3
    21f0:	04c12c23          	sw	a2,88(sp)
    21f4:	000f0b13          	mv	s6,t5
    21f8:	3d9d7263          	bgeu	s10,s9,25bc <main+0x1558>
    21fc:	00006737          	lui	a4,0x6
    2200:	01fd07b3          	add	a5,s10,t6
    2204:	acc70693          	addi	a3,a4,-1332 # 5acc <game>
    2208:	00179793          	slli	a5,a5,0x1
    220c:	00f687b3          	add	a5,a3,a5
    2210:	0007d783          	lhu	a5,0(a5)
    2214:	00100693          	li	a3,1
    2218:	00579b93          	slli	s7,a5,0x5
    221c:	06f12023          	sw	a5,96(sp)
    2220:	acc70793          	addi	a5,a4,-1332
    2224:	017787b3          	add	a5,a5,s7
    2228:	01c7c703          	lbu	a4,28(a5)
    222c:	0007a503          	lw	a0,0(a5)
    2230:	0047a583          	lw	a1,4(a5)
    2234:	06e12223          	sw	a4,100(sp)
    2238:	34d70e63          	beq	a4,a3,2594 <main+0x1530>
    223c:	000067b7          	lui	a5,0x6
    2240:	acc78793          	addi	a5,a5,-1332 # 5acc <game>
    2244:	017787b3          	add	a5,a5,s7
    2248:	0167d703          	lhu	a4,22(a5)
    224c:	0087aa03          	lw	s4,8(a5)
    2250:	00c7a483          	lw	s1,12(a5)
    2254:	01a7c683          	lbu	a3,26(a5)
    2258:	01450a33          	add	s4,a0,s4
    225c:	009584b3          	add	s1,a1,s1
    2260:	00170713          	addi	a4,a4,1
    2264:	0147a023          	sw	s4,0(a5)
    2268:	0097a223          	sw	s1,4(a5)
    226c:	00e79b23          	sh	a4,22(a5)
    2270:	000027b7          	lui	a5,0x2
    2274:	00fa0c33          	add	s8,s4,a5
    2278:	16069c63          	bnez	a3,23f0 <main+0x138c>
    227c:	04012803          	lw	a6,64(sp)
    2280:	06c12683          	lw	a3,108(sp)
    2284:	06812603          	lw	a2,104(sp)
    2288:	410585b3          	sub	a1,a1,a6
    228c:	02c12803          	lw	a6,44(sp)
    2290:	80078793          	addi	a5,a5,-2048 # 1800 <main+0x79c>
    2294:	70000713          	li	a4,1792
    2298:	40d486b3          	sub	a3,s1,a3
    229c:	40ca0633          	sub	a2,s4,a2
    22a0:	41050533          	sub	a0,a0,a6
    22a4:	0a612623          	sw	t1,172(sp)
    22a8:	0a512423          	sw	t0,168(sp)
    22ac:	628010ef          	jal	ra,38d4 <game_sweep>
    22b0:	00157713          	andi	a4,a0,1
    22b4:	0a812283          	lw	t0,168(sp)
    22b8:	0ac12303          	lw	t1,172(sp)
    22bc:	00050793          	mv	a5,a0
    22c0:	00008fb7          	lui	t6,0x8
    22c4:	000403b7          	lui	t2,0x40
    22c8:	10070263          	beqz	a4,23cc <main+0x1368>
    22cc:	10031063          	bnez	t1,23cc <main+0x1368>
    22d0:	07012703          	lw	a4,112(sp)
    22d4:	0e071c63          	bnez	a4,23cc <main+0x1368>
    22d8:	02812683          	lw	a3,40(sp)
    22dc:	0406c783          	lbu	a5,64(a3)
    22e0:	0246a703          	lw	a4,36(a3)
    22e4:	fff78793          	addi	a5,a5,-1
    22e8:	00170713          	addi	a4,a4,1
    22ec:	0ff7f793          	zext.b	a5,a5
    22f0:	02e6a223          	sw	a4,36(a3)
    22f4:	04f68023          	sb	a5,64(a3)
    22f8:	0c079863          	bnez	a5,23c8 <main+0x1364>
    22fc:	00100793          	li	a5,1
    2300:	04f681a3          	sb	a5,67(a3)
    2304:	00100b13          	li	s6,1
    2308:	07800313          	li	t1,120
    230c:	fffc8c93          	addi	s9,s9,-1
    2310:	010c9c93          	slli	s9,s9,0x10
    2314:	010cdc93          	srli	s9,s9,0x10
    2318:	000065b7          	lui	a1,0x6
    231c:	01fc87b3          	add	a5,s9,t6
    2320:	acc58713          	addi	a4,a1,-1332 # 5acc <game>
    2324:	00179793          	slli	a5,a5,0x1
    2328:	00f707b3          	add	a5,a4,a5
    232c:	0007d603          	lhu	a2,0(a5)
    2330:	05412783          	lw	a5,84(sp)
    2334:	acc58513          	addi	a0,a1,-1332
    2338:	acc58593          	addi	a1,a1,-1332
    233c:	00f28733          	add	a4,t0,a5
    2340:	01fd07b3          	add	a5,s10,t6
    2344:	00179793          	slli	a5,a5,0x1
    2348:	00f507b3          	add	a5,a0,a5
    234c:	00c79023          	sh	a2,0(a5)
    2350:	06012783          	lw	a5,96(sp)
    2354:	00171713          	slli	a4,a4,0x1
    2358:	00561693          	slli	a3,a2,0x5
    235c:	00128293          	addi	t0,t0,1
    2360:	00e58733          	add	a4,a1,a4
    2364:	00d506b3          	add	a3,a0,a3
    2368:	01750bb3          	add	s7,a0,s7
    236c:	00f71023          	sh	a5,0(a4)
    2370:	01029293          	slli	t0,t0,0x10
    2374:	00100793          	li	a5,1
    2378:	01a69c23          	sh	s10,24(a3)
    237c:	000b8f23          	sb	zero,30(s7)
    2380:	0102d293          	srli	t0,t0,0x10
    2384:	04f12c23          	sw	a5,88(sp)
    2388:	e71ff06f          	j	21f8 <main+0x1194>
    238c:	dc0706e3          	beqz	a4,2158 <main+0x10f4>
    2390:	02812983          	lw	s3,40(sp)
    2394:	fffff5b7          	lui	a1,0xfffff
    2398:	00100793          	li	a5,1
    239c:	0309a883          	lw	a7,48(s3) # 800030 <__freertos_irq_stack_top+0x7e7510>
    23a0:	02c9a503          	lw	a0,44(s3)
    23a4:	40058693          	addi	a3,a1,1024 # fffff400 <__freertos_irq_stack_top+0xfffe68e0>
    23a8:	00000813          	li	a6,0
    23ac:	05a00713          	li	a4,90
    23b0:	00000613          	li	a2,0
    23b4:	011585b3          	add	a1,a1,a7
    23b8:	750010ef          	jal	ra,3b08 <game_spawn.constprop.0.isra.0>
    23bc:	00600793          	li	a5,6
    23c0:	02f99d23          	sh	a5,58(s3)
    23c4:	d95ff06f          	j	2158 <main+0x10f4>
    23c8:	f3dff06f          	j	2304 <main+0x12a0>
    23cc:	0037f793          	andi	a5,a5,3
    23d0:	00200713          	li	a4,2
    23d4:	16e78863          	beq	a5,a4,2544 <main+0x14e0>
    23d8:	0b83f463          	bgeu	t2,s8,2480 <main+0x141c>
    23dc:	000107b7          	lui	a5,0x10
    23e0:	00fa0a33          	add	s4,s4,a5
    23e4:	0005c7b7          	lui	a5,0x5c
    23e8:	0747ea63          	bltu	a5,s4,245c <main+0x13f8>
    23ec:	0600006f          	j	244c <main+0x13e8>
    23f0:	fe0d84e3          	beqz	s11,23d8 <main+0x1374>
    23f4:	00002737          	lui	a4,0x2
    23f8:	ffffa837          	lui	a6,0xffffa
    23fc:	fffe28b7          	lui	a7,0xfffe2
    2400:	f0070793          	addi	a5,a4,-256 # 1f00 <main+0xe9c>
    2404:	00078713          	mv	a4,a5
    2408:	010486b3          	add	a3,s1,a6
    240c:	011a0633          	add	a2,s4,a7
    2410:	010585b3          	add	a1,a1,a6
    2414:	01150533          	add	a0,a0,a7
    2418:	0a612623          	sw	t1,172(sp)
    241c:	0a512423          	sw	t0,168(sp)
    2420:	4b4010ef          	jal	ra,38d4 <game_sweep>
    2424:	0a812283          	lw	t0,168(sp)
    2428:	0ac12303          	lw	t1,172(sp)
    242c:	00008fb7          	lui	t6,0x8
    2430:	000403b7          	lui	t2,0x40
    2434:	0c051463          	bnez	a0,24fc <main+0x1498>
    2438:	0583f463          	bgeu	t2,s8,2480 <main+0x141c>
    243c:	000107b7          	lui	a5,0x10
    2440:	00fa07b3          	add	a5,s4,a5
    2444:	0005c737          	lui	a4,0x5c
    2448:	00f76a63          	bltu	a4,a5,245c <main+0x13f8>
    244c:	ffff07b7          	lui	a5,0xffff0
    2450:	00f4c663          	blt	s1,a5,245c <main+0x13f8>
    2454:	0003d7b7          	lui	a5,0x3d
    2458:	0297dc63          	bge	a5,s1,2490 <main+0x142c>
    245c:	000067b7          	lui	a5,0x6
    2460:	acc78793          	addi	a5,a5,-1332 # 5acc <game>
    2464:	01778733          	add	a4,a5,s7
    2468:	01475783          	lhu	a5,20(a4) # 5c014 <__freertos_irq_stack_top+0x434f4>
    246c:	fff78793          	addi	a5,a5,-1
    2470:	00f71a23          	sh	a5,20(a4)
    2474:	e99ff06f          	j	230c <main+0x12a8>
    2478:	000407b7          	lui	a5,0x40
    247c:	f787e0e3          	bltu	a5,s8,23dc <main+0x1378>
    2480:	ffffe7b7          	lui	a5,0xffffe
    2484:	04f4d263          	bge	s1,a5,24c8 <main+0x1464>
    2488:	ffff07b7          	lui	a5,0xffff0
    248c:	fcf4c8e3          	blt	s1,a5,245c <main+0x13f8>
    2490:	000067b7          	lui	a5,0x6
    2494:	acc78793          	addi	a5,a5,-1332 # 5acc <game>
    2498:	01778733          	add	a4,a5,s7
    249c:	01475783          	lhu	a5,20(a4)
    24a0:	fff78793          	addi	a5,a5,-1
    24a4:	01079793          	slli	a5,a5,0x10
    24a8:	0107d793          	srli	a5,a5,0x10
    24ac:	00f71a23          	sh	a5,20(a4)
    24b0:	e4078ee3          	beqz	a5,230c <main+0x12a8>
    24b4:	06412783          	lw	a5,100(sp)
    24b8:	e4078ae3          	beqz	a5,230c <main+0x12a8>
    24bc:	001d0d13          	addi	s10,s10,1
    24c0:	d39ff06f          	j	21f8 <main+0x1194>
    24c4:	00100a93          	li	s5,1
    24c8:	0002f7b7          	lui	a5,0x2f
    24cc:	f897c4e3          	blt	a5,s1,2454 <main+0x13f0>
    24d0:	000067b7          	lui	a5,0x6
    24d4:	acc78793          	addi	a5,a5,-1332 # 5acc <game>
    24d8:	01778733          	add	a4,a5,s7
    24dc:	01475783          	lhu	a5,20(a4)
    24e0:	fff78793          	addi	a5,a5,-1
    24e4:	01079793          	slli	a5,a5,0x10
    24e8:	0107d793          	srli	a5,a5,0x10
    24ec:	00f71a23          	sh	a5,20(a4)
    24f0:	e0078ee3          	beqz	a5,230c <main+0x12a8>
    24f4:	001d0d13          	addi	s10,s10,1
    24f8:	d01ff06f          	j	21f8 <main+0x1194>
    24fc:	fffd8893          	addi	a7,s11,-1 # fffffff <__freertos_irq_stack_top+0xffe74df>
    2500:	01089d93          	slli	s11,a7,0x10
    2504:	010ddd93          	srli	s11,s11,0x10
    2508:	000d8a63          	beqz	s11,251c <main+0x14b8>
    250c:	06498993          	addi	s3,s3,100
    2510:	00100913          	li	s2,1
    2514:	00100a93          	li	s5,1
    2518:	df5ff06f          	j	230c <main+0x12a8>
    251c:	02812683          	lw	a3,40(sp)
    2520:	0b400713          	li	a4,180
    2524:	44c98993          	addi	s3,s3,1100
    2528:	0286a783          	lw	a5,40(a3)
    252c:	02e69f23          	sh	a4,62(a3)
    2530:	00100913          	li	s2,1
    2534:	00178793          	addi	a5,a5,1
    2538:	02f6a423          	sw	a5,40(a3)
    253c:	00100a93          	li	s5,1
    2540:	dcdff06f          	j	230c <main+0x12a8>
    2544:	000067b7          	lui	a5,0x6
    2548:	acc78793          	addi	a5,a5,-1332 # 5acc <game>
    254c:	01778733          	add	a4,a5,s7
    2550:	01d74783          	lbu	a5,29(a4)
    2554:	f20792e3          	bnez	a5,2478 <main+0x1414>
    2558:	02812603          	lw	a2,40(sp)
    255c:	00100693          	li	a3,1
    2560:	00d70ea3          	sb	a3,29(a4)
    2564:	01862783          	lw	a5,24(a2)
    2568:	00a98993          	addi	s3,s3,10
    256c:	00178793          	addi	a5,a5,1
    2570:	00f62c23          	sw	a5,24(a2)
    2574:	000407b7          	lui	a5,0x40
    2578:	5d87ea63          	bltu	a5,s8,2b4c <main+0x1ae8>
    257c:	ffffe7b7          	lui	a5,0xffffe
    2580:	f4f4d2e3          	bge	s1,a5,24c4 <main+0x1460>
    2584:	ffff07b7          	lui	a5,0xffff0
    2588:	00100a93          	li	s5,1
    258c:	ecf4c8e3          	blt	s1,a5,245c <main+0x13f8>
    2590:	f01ff06f          	j	2490 <main+0x142c>
    2594:	0167d703          	lhu	a4,22(a5) # ffff0016 <__freertos_irq_stack_top+0xfffd74f6>
    2598:	01e00693          	li	a3,30
    259c:	cad710e3          	bne	a4,a3,223c <main+0x11d8>
    25a0:	00c7a703          	lw	a4,12(a5)
    25a4:	0087a683          	lw	a3,8(a5)
    25a8:	40e00733          	neg	a4,a4
    25ac:	40d006b3          	neg	a3,a3
    25b0:	00d7a423          	sw	a3,8(a5)
    25b4:	00e7a623          	sw	a4,12(a5)
    25b8:	c85ff06f          	j	223c <main+0x11d8>
    25bc:	05812603          	lw	a2,88(sp)
    25c0:	00098813          	mv	a6,s3
    25c4:	000b0f13          	mv	t5,s6
    25c8:	000d8893          	mv	a7,s11
    25cc:	00090e13          	mv	t3,s2
    25d0:	00030b13          	mv	s6,t1
    25d4:	08812b83          	lw	s7,136(sp)
    25d8:	000c8313          	mv	t1,s9
    25dc:	08c12a03          	lw	s4,140(sp)
    25e0:	09012483          	lw	s1,144(sp)
    25e4:	09412c03          	lw	s8,148(sp)
    25e8:	09812d03          	lw	s10,152(sp)
    25ec:	09c12d83          	lw	s11,156(sp)
    25f0:	0a012983          	lw	s3,160(sp)
    25f4:	0a412903          	lw	s2,164(sp)
    25f8:	08412c83          	lw	s9,132(sp)
    25fc:	140600e3          	beqz	a2,2f3c <main+0x1ed8>
    2600:	02812783          	lw	a5,40(sp)
    2604:	02579b23          	sh	t0,54(a5)
    2608:	000e0663          	beqz	t3,2614 <main+0x15b0>
    260c:	02812783          	lw	a5,40(sp)
    2610:	03179e23          	sh	a7,60(a5)
    2614:	260a8e63          	beqz	s5,2890 <main+0x182c>
    2618:	0107aa23          	sw	a6,20(a5)
    261c:	000f0463          	beqz	t5,2624 <main+0x15c0>
    2620:	03679c23          	sh	s6,56(a5)
    2624:	02812783          	lw	a5,40(sp)
    2628:	02679a23          	sh	t1,52(a5)
    262c:	02812683          	lw	a3,40(sp)
    2630:	f8b0c7b7          	lui	a5,0xf8b0c
    2634:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af34d8>
    2638:	00c6a703          	lw	a4,12(a3)
    263c:	413787b3          	sub	a5,a5,s3
    2640:	00170713          	addi	a4,a4,1
    2644:	00e6a623          	sw	a4,12(a3)
    2648:	f8b0c6b7          	lui	a3,0xf8b0c
    264c:	ff86a703          	lw	a4,-8(a3) # f8b0bff8 <__freertos_irq_stack_top+0xf8af34d8>
    2650:	01412583          	lw	a1,20(sp)
    2654:	ff86a683          	lw	a3,-8(a3)
    2658:	40870733          	sub	a4,a4,s0
    265c:	00e58733          	add	a4,a1,a4
    2660:	00e12a23          	sw	a4,20(sp)
    2664:	01c12703          	lw	a4,28(sp)
    2668:	02812603          	lw	a2,40(sp)
    266c:	01270733          	add	a4,a4,s2
    2670:	00e12e23          	sw	a4,28(sp)
    2674:	02012703          	lw	a4,32(sp)
    2678:	04264603          	lbu	a2,66(a2)
    267c:	00f707b3          	add	a5,a4,a5
    2680:	02f12023          	sw	a5,32(sp)
    2684:	0b7608e3          	beq	a2,s7,2f34 <main+0x1ed0>
    2688:	03c12b03          	lw	s6,60(sp)
    268c:	03812623          	sw	s8,44(sp)
    2690:	04812783          	lw	a5,72(sp)
    2694:	00068993          	mv	s3,a3
    2698:	00012c23          	sw	zero,24(sp)
    269c:	3e07a023          	sw	zero,992(a5)
    26a0:	00000d13          	li	s10,0
    26a4:	02012a23          	sw	zero,52(sp)
    26a8:	02012c23          	sw	zero,56(sp)
    26ac:	0d810513          	addi	a0,sp,216
    26b0:	0b1010ef          	jal	ra,3f60 <service_frame>
    26b4:	02812783          	lw	a5,40(sp)
    26b8:	00c7a783          	lw	a5,12(a5)
    26bc:	05478ee3          	beq	a5,s4,2f18 <main+0x1eb4>
    26c0:	10c12783          	lw	a5,268(sp)
    26c4:	040792e3          	bnez	a5,2f08 <main+0x1ea4>
    26c8:	0ec12783          	lw	a5,236(sp)
    26cc:	58078a63          	beqz	a5,2c60 <main+0x1bfc>
    26d0:	0e812483          	lw	s1,232(sp)
    26d4:	0014c493          	xori	s1,s1,1
    26d8:	07412783          	lw	a5,116(sp)
    26dc:	00849913          	slli	s2,s1,0x8
    26e0:	10912423          	sw	s1,264(sp)
    26e4:	012787b3          	add	a5,a5,s2
    26e8:	10078713          	addi	a4,a5,256
    26ec:	0007a023          	sw	zero,0(a5)
    26f0:	00478793          	addi	a5,a5,4
    26f4:	fef71ce3          	bne	a4,a5,26ec <main+0x1688>
    26f8:	03000793          	li	a5,48
    26fc:	02f487b3          	mul	a5,s1,a5
    2700:	f8b0c737          	lui	a4,0xf8b0c
    2704:	ff872703          	lw	a4,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af34d8>
    2708:	04e12223          	sw	a4,68(sp)
    270c:	04812703          	lw	a4,72(sp)
    2710:	00f707b3          	add	a5,a4,a5
    2714:	3887aa03          	lw	s4,904(a5)
    2718:	3907ad83          	lw	s11,912(a5)
    271c:	580a00e3          	beqz	s4,349c <main+0x2438>
    2720:	560d8ee3          	beqz	s11,349c <main+0x2438>
    2724:	02812683          	lw	a3,40(sp)
    2728:	000017b7          	lui	a5,0x1
    272c:	83078793          	addi	a5,a5,-2000 # 830 <CUSTOM2+0x7d5>
    2730:	0346d703          	lhu	a4,52(a3)
    2734:	02070713          	addi	a4,a4,32
    2738:	56e7e2e3          	bltu	a5,a4,349c <main+0x2438>
    273c:	03c6d703          	lhu	a4,60(a3)
    2740:	00000793          	li	a5,0
    2744:	02070863          	beqz	a4,2774 <main+0x1710>
    2748:	004007b7          	lui	a5,0x400
    274c:	1c078793          	addi	a5,a5,448 # 4001c0 <__freertos_irq_stack_top+0x3e76a0>
    2750:	00fda023          	sw	a5,0(s11)
    2754:	00ff07b7          	lui	a5,0xff0
    2758:	00178793          	addi	a5,a5,1 # ff0001 <__freertos_irq_stack_top+0xfd74e1>
    275c:	00fda223          	sw	a5,4(s11)
    2760:	ff0007b7          	lui	a5,0xff000
    2764:	00178793          	addi	a5,a5,1 # ff000001 <__freertos_irq_stack_top+0xfefe74e1>
    2768:	00fda623          	sw	a5,12(s11)
    276c:	05012783          	lw	a5,80(sp)
    2770:	000da423          	sw	zero,8(s11)
    2774:	00016837          	lui	a6,0x16
    2778:	00010e37          	lui	t3,0x10
    277c:	acc80813          	addi	a6,a6,-1332 # 15acc <game_runtime.c.8deeb232+0xd67d>
    2780:	00000e93          	li	t4,0
    2784:	00100093          	li	ra,1
    2788:	3bf00393          	li	t2,959
    278c:	2cf00293          	li	t0,719
    2790:	fffe0e13          	addi	t3,t3,-1 # ffff <game_runtime.c.8deeb232+0x7bb0>
    2794:	00ff0fb7          	lui	t6,0xff0
    2798:	0a40006f          	j	283c <main+0x17d8>
    279c:	40875713          	srai	a4,a4,0x8
    27a0:	00561893          	slli	a7,a2,0x5
    27a4:	000066b7          	lui	a3,0x6
    27a8:	011a08b3          	add	a7,s4,a7
    27ac:	acc68693          	addi	a3,a3,-1332 # 5acc <game>
    27b0:	0088d303          	lhu	t1,8(a7) # fffe2008 <__freertos_irq_stack_top+0xfffc94e8>
    27b4:	00a686b3          	add	a3,a3,a0
    27b8:	0046a683          	lw	a3,4(a3)
    27bc:	00135f13          	srli	t5,t1,0x1
    27c0:	41e70733          	sub	a4,a4,t5
    27c4:	7806cc63          	bltz	a3,2f5c <main+0x1ef8>
    27c8:	4086d693          	srai	a3,a3,0x8
    27cc:	00e30333          	add	t1,t1,a4
    27d0:	06605263          	blez	t1,2834 <main+0x17d0>
    27d4:	00a8d883          	lhu	a7,10(a7)
    27d8:	0018d313          	srli	t1,a7,0x1
    27dc:	406686b3          	sub	a3,a3,t1
    27e0:	00d888b3          	add	a7,a7,a3
    27e4:	05105863          	blez	a7,2834 <main+0x17d0>
    27e8:	04e3c663          	blt	t2,a4,2834 <main+0x17d0>
    27ec:	04d2c463          	blt	t0,a3,2834 <main+0x17d0>
    27f0:	000068b7          	lui	a7,0x6
    27f4:	acc88893          	addi	a7,a7,-1332 # 5acc <game>
    27f8:	00a88533          	add	a0,a7,a0
    27fc:	01052883          	lw	a7,16(a0)
    2800:	01c77733          	and	a4,a4,t3
    2804:	00479513          	slli	a0,a5,0x4
    2808:	00b89893          	slli	a7,a7,0xb
    280c:	01069693          	slli	a3,a3,0x10
    2810:	00ad8533          	add	a0,s11,a0
    2814:	00b8e5b3          	or	a1,a7,a1
    2818:	00d76733          	or	a4,a4,a3
    281c:	01f66633          	or	a2,a2,t6
    2820:	00f52423          	sw	a5,8(a0)
    2824:	00e52023          	sw	a4,0(a0)
    2828:	00c52223          	sw	a2,4(a0)
    282c:	00b52623          	sw	a1,12(a0)
    2830:	00178793          	addi	a5,a5,1
    2834:	001e8e93          	addi	t4,t4,1
    2838:	00280813          	addi	a6,a6,2
    283c:	02812703          	lw	a4,40(sp)
    2840:	03475703          	lhu	a4,52(a4)
    2844:	72eef863          	bgeu	t4,a4,2f74 <main+0x1f10>
    2848:	00085583          	lhu	a1,0(a6)
    284c:	00006737          	lui	a4,0x6
    2850:	acc70713          	addi	a4,a4,-1332 # 5acc <game>
    2854:	00559513          	slli	a0,a1,0x5
    2858:	00a70733          	add	a4,a4,a0
    285c:	01a74683          	lbu	a3,26(a4)
    2860:	70168663          	beq	a3,ra,2f6c <main+0x1f08>
    2864:	01b74603          	lbu	a2,27(a4)
    2868:	00260613          	addi	a2,a2,2
    286c:	00006737          	lui	a4,0x6
    2870:	acc70713          	addi	a4,a4,-1332 # 5acc <game>
    2874:	00a70733          	add	a4,a4,a0
    2878:	00072703          	lw	a4,0(a4)
    287c:	f20750e3          	bgez	a4,279c <main+0x1738>
    2880:	fff74713          	not	a4,a4
    2884:	00875713          	srli	a4,a4,0x8
    2888:	fff74713          	not	a4,a4
    288c:	f15ff06f          	j	27a0 <main+0x173c>
    2890:	d80f0ae3          	beqz	t5,2624 <main+0x15c0>
    2894:	02812783          	lw	a5,40(sp)
    2898:	03679c23          	sh	s6,56(a5)
    289c:	d89ff06f          	j	2624 <main+0x15c0>
    28a0:	fff78793          	addi	a5,a5,-1
    28a4:	01079793          	slli	a5,a5,0x10
    28a8:	0107d793          	srli	a5,a5,0x10
    28ac:	00006eb7          	lui	t4,0x6
    28b0:	00678633          	add	a2,a5,t1
    28b4:	acce8513          	addi	a0,t4,-1332 # 5acc <game>
    28b8:	00161613          	slli	a2,a2,0x1
    28bc:	00c50633          	add	a2,a0,a2
    28c0:	00065e03          	lhu	t3,0(a2)
    28c4:	05412603          	lw	a2,84(sp)
    28c8:	000e8f93          	mv	t6,t4
    28cc:	005e1513          	slli	a0,t3,0x5
    28d0:	00c70633          	add	a2,a4,a2
    28d4:	acce8e93          	addi	t4,t4,-1332
    28d8:	00161613          	slli	a2,a2,0x1
    28dc:	00ae8533          	add	a0,t4,a0
    28e0:	00170e93          	addi	t4,a4,1
    28e4:	accf8713          	addi	a4,t6,-1332 # fefacc <__freertos_irq_stack_top+0xfd6fac>
    28e8:	00c70733          	add	a4,a4,a2
    28ec:	01e71023          	sh	t5,0(a4)
    28f0:	010e9713          	slli	a4,t4,0x10
    28f4:	01c69023          	sh	t3,0(a3)
    28f8:	01051c23          	sh	a6,24(a0)
    28fc:	00058f23          	sb	zero,30(a1)
    2900:	00a88893          	addi	a7,a7,10
    2904:	01075713          	srli	a4,a4,0x10
    2908:	00100613          	li	a2,1
    290c:	f58ff06f          	j	2064 <main+0x1000>
    2910:	000027b7          	lui	a5,0x2
    2914:	90078713          	addi	a4,a5,-1792 # 1900 <main+0x89c>
    2918:	01377463          	bgeu	a4,s3,2920 <main+0x18bc>
    291c:	00070993          	mv	s3,a4
    2920:	06400793          	li	a5,100
    2924:	00f9f463          	bgeu	s3,a5,292c <main+0x18c8>
    2928:	06400993          	li	s3,100
    292c:	01e00a93          	li	s5,30
    2930:	035b7ab3          	remu	s5,s6,s5
    2934:	060a9c63          	bnez	s5,29ac <main+0x1948>
    2938:	06400813          	li	a6,100
    293c:	0309d833          	divu	a6,s3,a6
    2940:	05312c23          	sw	s3,88(sp)
    2944:	0f100893          	li	a7,241
    2948:	00090993          	mv	s3,s2
    294c:	00048913          	mv	s2,s1
    2950:	00080493          	mv	s1,a6
    2954:	02812803          	lw	a6,40(sp)
    2958:	00400713          	li	a4,4
    295c:	06000693          	li	a3,96
    2960:	00482783          	lw	a5,4(a6)
    2964:	04000593          	li	a1,64
    2968:	00000513          	li	a0,0
    296c:	00d79613          	slli	a2,a5,0xd
    2970:	00c7c7b3          	xor	a5,a5,a2
    2974:	0117d613          	srli	a2,a5,0x11
    2978:	00c7c7b3          	xor	a5,a5,a2
    297c:	00579613          	slli	a2,a5,0x5
    2980:	00c7c7b3          	xor	a5,a5,a2
    2984:	00f82223          	sw	a5,4(a6)
    2988:	0317f7b3          	remu	a5,a5,a7
    298c:	001a8a93          	addi	s5,s5,1
    2990:	16878613          	addi	a2,a5,360
    2994:	2b0010ef          	jal	ra,3c44 <emit.constprop.0>
    2998:	0f100893          	li	a7,241
    299c:	fb549ce3          	bne	s1,s5,2954 <main+0x18f0>
    29a0:	00090493          	mv	s1,s2
    29a4:	00098913          	mv	s2,s3
    29a8:	05812983          	lw	s3,88(sp)
    29ac:	03c00a93          	li	s5,60
    29b0:	035b7ab3          	remu	s5,s6,s5
    29b4:	060a9863          	bnez	s5,2a24 <main+0x19c0>
    29b8:	00700793          	li	a5,7
    29bc:	02f987b3          	mul	a5,s3,a5
    29c0:	06400693          	li	a3,100
    29c4:	05612c23          	sw	s6,88(sp)
    29c8:	07312023          	sw	s3,96(sp)
    29cc:	00090b13          	mv	s6,s2
    29d0:	00048993          	mv	s3,s1
    29d4:	03000893          	li	a7,48
    29d8:	02d7d7b3          	divu	a5,a5,a3
    29dc:	fff78813          	addi	a6,a5,-1
    29e0:	00078493          	mv	s1,a5
    29e4:	00080913          	mv	s2,a6
    29e8:	031a85b3          	mul	a1,s5,a7
    29ec:	00300713          	li	a4,3
    29f0:	07000693          	li	a3,112
    29f4:	1e000613          	li	a2,480
    29f8:	00100513          	li	a0,1
    29fc:	001a8a93          	addi	s5,s5,1
    2a00:	0325d5b3          	divu	a1,a1,s2
    2a04:	02858593          	addi	a1,a1,40
    2a08:	23c010ef          	jal	ra,3c44 <emit.constprop.0>
    2a0c:	03000893          	li	a7,48
    2a10:	fd549ce3          	bne	s1,s5,29e8 <main+0x1984>
    2a14:	00098493          	mv	s1,s3
    2a18:	000b0913          	mv	s2,s6
    2a1c:	06012983          	lw	s3,96(sp)
    2a20:	05812b03          	lw	s6,88(sp)
    2a24:	05a00813          	li	a6,90
    2a28:	030b7833          	remu	a6,s6,a6
    2a2c:	08081463          	bnez	a6,2ab4 <main+0x1a50>
    2a30:	00499893          	slli	a7,s3,0x4
    2a34:	06400793          	li	a5,100
    2a38:	02f8d8b3          	divu	a7,a7,a5
    2a3c:	02812703          	lw	a4,40(sp)
    2a40:	05612c23          	sw	s6,88(sp)
    2a44:	07312023          	sw	s3,96(sp)
    2a48:	00472783          	lw	a5,4(a4)
    2a4c:	00090b13          	mv	s6,s2
    2a50:	00048993          	mv	s3,s1
    2a54:	00d79693          	slli	a3,a5,0xd
    2a58:	00d7c7b3          	xor	a5,a5,a3
    2a5c:	0117d693          	srli	a3,a5,0x11
    2a60:	00d7c7b3          	xor	a5,a5,a3
    2a64:	00579693          	slli	a3,a5,0x5
    2a68:	00d7c7b3          	xor	a5,a5,a3
    2a6c:	00f72223          	sw	a5,4(a4)
    2a70:	0ff7fa93          	zext.b	s5,a5
    2a74:	00080493          	mv	s1,a6
    2a78:	00088913          	mv	s2,a7
    2a7c:	00849593          	slli	a1,s1,0x8
    2a80:	0325d5b3          	divu	a1,a1,s2
    2a84:	00148493          	addi	s1,s1,1
    2a88:	00200713          	li	a4,2
    2a8c:	0a000693          	li	a3,160
    2a90:	1e000613          	li	a2,480
    2a94:	00200513          	li	a0,2
    2a98:	015585b3          	add	a1,a1,s5
    2a9c:	1a8010ef          	jal	ra,3c44 <emit.constprop.0>
    2aa0:	fc991ee3          	bne	s2,s1,2a7c <main+0x1a18>
    2aa4:	00098493          	mv	s1,s3
    2aa8:	000b0913          	mv	s2,s6
    2aac:	06012983          	lw	s3,96(sp)
    2ab0:	05812b03          	lw	s6,88(sp)
    2ab4:	00600793          	li	a5,6
    2ab8:	02fb77b3          	remu	a5,s6,a5
    2abc:	e6079a63          	bnez	a5,2130 <main+0x10cc>
    2ac0:	06400693          	li	a3,100
    2ac4:	02d9d9b3          	divu	s3,s3,a3
    2ac8:	00500693          	li	a3,5
    2acc:	02db0ab3          	mul	s5,s6,a3
    2ad0:	00078b13          	mv	s6,a5
    2ad4:	008b1593          	slli	a1,s6,0x8
    2ad8:	00300713          	li	a4,3
    2adc:	001b0b13          	addi	s6,s6,1
    2ae0:	09000693          	li	a3,144
    2ae4:	1e000613          	li	a2,480
    2ae8:	00300513          	li	a0,3
    2aec:	0335d5b3          	divu	a1,a1,s3
    2af0:	015585b3          	add	a1,a1,s5
    2af4:	150010ef          	jal	ra,3c44 <emit.constprop.0>
    2af8:	fd699ee3          	bne	s3,s6,2ad4 <main+0x1a70>
    2afc:	e34ff06f          	j	2130 <main+0x10cc>
    2b00:	00000793          	li	a5,0
    2b04:	00000913          	li	s2,0
    2b08:	b41ff06f          	j	2648 <main+0x15e4>
    2b0c:	000b9a63          	bnez	s7,2b20 <main+0x1abc>
    2b10:	02812783          	lw	a5,40(sp)
    2b14:	0437c703          	lbu	a4,67(a5)
    2b18:	00100793          	li	a5,1
    2b1c:	c6f71c63          	bne	a4,a5,1f94 <main+0xf30>
    2b20:	f8b0c737          	lui	a4,0xf8b0c
    2b24:	ff872783          	lw	a5,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af34d8>
    2b28:	ff872703          	lw	a4,-8(a4)
    2b2c:	01412703          	lw	a4,20(sp)
    2b30:	408787b3          	sub	a5,a5,s0
    2b34:	fffd0d13          	addi	s10,s10,-1
    2b38:	00f707b3          	add	a5,a4,a5
    2b3c:	00f12a23          	sw	a5,20(sp)
    2b40:	180d00e3          	beqz	s10,34c0 <main+0x245c>
    2b44:	00000913          	li	s2,0
    2b48:	ba0ff06f          	j	1ee8 <main+0xe84>
    2b4c:	000107b7          	lui	a5,0x10
    2b50:	00fa07b3          	add	a5,s4,a5
    2b54:	0005c737          	lui	a4,0x5c
    2b58:	00100a93          	li	s5,1
    2b5c:	90f760e3          	bltu	a4,a5,245c <main+0x13f8>
    2b60:	8edff06f          	j	244c <main+0x13e8>
    2b64:	b40b84e3          	beqz	s7,26ac <main+0x1648>
    2b68:	05012b83          	lw	s7,80(sp)
    2b6c:	b24ff06f          	j	1e90 <main+0xe2c>
    2b70:	00800513          	li	a0,8
    2b74:	3c8010ef          	jal	ra,3f3c <stop>
    2b78:	00700513          	li	a0,7
    2b7c:	3c0010ef          	jal	ra,3f3c <stop>
    2b80:	00600513          	li	a0,6
    2b84:	3b8010ef          	jal	ra,3f3c <stop>
    2b88:	03c12b03          	lw	s6,60(sp)
    2b8c:	0006a783          	lw	a5,0(a3)
    2b90:	0446d583          	lhu	a1,68(a3)
    2b94:	0466c603          	lbu	a2,70(a3)
    2b98:	03812623          	sw	s8,44(sp)
    2b9c:	00000713          	li	a4,0
    2ba0:	000066b7          	lui	a3,0x6
    2ba4:	acc68693          	addi	a3,a3,-1332 # 5acc <game>
    2ba8:	00e686b3          	add	a3,a3,a4
    2bac:	00068023          	sb	zero,0(a3)
    2bb0:	08012683          	lw	a3,128(sp)
    2bb4:	00170713          	addi	a4,a4,1 # 5c001 <__freertos_irq_stack_top+0x434e1>
    2bb8:	fed714e3          	bne	a4,a3,2ba0 <main+0x1b3c>
    2bbc:	02812703          	lw	a4,40(sp)
    2bc0:	00f72023          	sw	a5,0(a4)
    2bc4:	00079463          	bnez	a5,2bcc <main+0x1b68>
    2bc8:	00100793          	li	a5,1
    2bcc:	02812703          	lw	a4,40(sp)
    2bd0:	fff00693          	li	a3,-1
    2bd4:	00f72223          	sw	a5,4(a4)
    2bd8:	000017b7          	lui	a5,0x1
    2bdc:	80078793          	addi	a5,a5,-2048 # 800 <CUSTOM2+0x7a5>
    2be0:	02f71b23          	sh	a5,54(a4)
    2be4:	000177b7          	lui	a5,0x17
    2be8:	acc78713          	addi	a4,a5,-1332 # 16acc <game_runtime.c.8deeb232+0xe67d>
    2bec:	7ff00793          	li	a5,2047
    2bf0:	00f71023          	sh	a5,0(a4)
    2bf4:	fff78793          	addi	a5,a5,-1
    2bf8:	00270713          	addi	a4,a4,2
    2bfc:	fed79ae3          	bne	a5,a3,2bf0 <main+0x1b8c>
    2c00:	02812503          	lw	a0,40(sp)
    2c04:	f8b0c737          	lui	a4,0xf8b0c
    2c08:	ff872783          	lw	a5,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af34d8>
    2c0c:	ff872683          	lw	a3,-8(a4)
    2c10:	0001e737          	lui	a4,0x1e
    2c14:	02e52623          	sw	a4,44(a0)
    2c18:	00024737          	lui	a4,0x24
    2c1c:	02e52823          	sw	a4,48(a0)
    2c20:	30300713          	li	a4,771
    2c24:	04e51023          	sh	a4,64(a0)
    2c28:	02800713          	li	a4,40
    2c2c:	02e51e23          	sh	a4,60(a0)
    2c30:	01412703          	lw	a4,20(sp)
    2c34:	408787b3          	sub	a5,a5,s0
    2c38:	01b52823          	sw	s11,16(a0)
    2c3c:	00f707b3          	add	a5,a4,a5
    2c40:	04b51223          	sh	a1,68(a0)
    2c44:	04c50323          	sb	a2,70(a0)
    2c48:	00f12a23          	sw	a5,20(sp)
    2c4c:	a45ff06f          	j	2690 <main+0x162c>
    2c50:	00c007b7          	lui	a5,0xc00
    2c54:	00100713          	li	a4,1
    2c58:	00e7a823          	sw	a4,16(a5) # c00010 <__freertos_irq_stack_top+0xbe74f0>
    2c5c:	ae4ff06f          	j	1f40 <main+0xedc>
    2c60:	10412483          	lw	s1,260(sp)
    2c64:	0014f493          	andi	s1,s1,1
    2c68:	a71ff06f          	j	26d8 <main+0x1674>
    2c6c:	fff00793          	li	a5,-1
    2c70:	00f92023          	sw	a5,0(s2)
    2c74:	01f00713          	li	a4,31
    2c78:	01f4f793          	andi	a5,s1,31
    2c7c:	1ee780e3          	beq	a5,a4,365c <main+0x25f8>
    2c80:	00148493          	addi	s1,s1,1
    2c84:	00890913          	addi	s2,s2,8
    2c88:	010d8d93          	addi	s11,s11,16
    2c8c:	09748ee3          	beq	s1,s7,3528 <main+0x24c4>
    2c90:	00048863          	beqz	s1,2ca0 <main+0x1c3c>
    2c94:	008da703          	lw	a4,8(s11)
    2c98:	ff8da783          	lw	a5,-8(s11)
    2c9c:	08f762e3          	bltu	a4,a5,3520 <main+0x24bc>
    2ca0:	004dd783          	lhu	a5,4(s11)
    2ca4:	06012703          	lw	a4,96(sp)
    2ca8:	06e7fce3          	bgeu	a5,a4,3520 <main+0x24bc>
    2cac:	007dcf03          	lbu	t5,7(s11)
    2cb0:	07ec68e3          	bltu	s8,t5,3520 <main+0x24bc>
    2cb4:	00579793          	slli	a5,a5,0x5
    2cb8:	00fa07b3          	add	a5,s4,a5
    2cbc:	0087de03          	lhu	t3,8(a5)
    2cc0:	060e00e3          	beqz	t3,3520 <main+0x24bc>
    2cc4:	00a7d703          	lhu	a4,10(a5)
    2cc8:	04070ce3          	beqz	a4,3520 <main+0x24bc>
    2ccc:	00e7c603          	lbu	a2,14(a5)
    2cd0:	00300693          	li	a3,3
    2cd4:	04c6e6e3          	bltu	a3,a2,3520 <main+0x24bc>
    2cd8:	0007a583          	lw	a1,0(a5)
    2cdc:	07f5f593          	andi	a1,a1,127
    2ce0:	040590e3          	bnez	a1,3520 <main+0x24bc>
    2ce4:	0047a583          	lw	a1,4(a5)
    2ce8:	00f5f513          	andi	a0,a1,15
    2cec:	02051ae3          	bnez	a0,3520 <main+0x24bc>
    2cf0:	001e1513          	slli	a0,t3,0x1
    2cf4:	02a5e6e3          	bltu	a1,a0,3520 <main+0x24bc>
    2cf8:	0147a583          	lw	a1,20(a5)
    2cfc:	020592e3          	bnez	a1,3520 <main+0x24bc>
    2d00:	0187a583          	lw	a1,24(a5)
    2d04:	00059ee3          	bnez	a1,3520 <main+0x24bc>
    2d08:	01c7a583          	lw	a1,28(a5)
    2d0c:	00059ae3          	bnez	a1,3520 <main+0x24bc>
    2d10:	000d9583          	lh	a1,0(s11)
    2d14:	002d9e83          	lh	t4,2(s11)
    2d18:	00058513          	mv	a0,a1
    2d1c:	0005d463          	bgez	a1,2d24 <main+0x1cc0>
    2d20:	00000513          	li	a0,0
    2d24:	00be0e33          	add	t3,t3,a1
    2d28:	50000593          	li	a1,1280
    2d2c:	01c5d463          	bge	a1,t3,2d34 <main+0x1cd0>
    2d30:	50000e13          	li	t3,1280
    2d34:	120f0ae3          	beqz	t5,3668 <main+0x2604>
    2d38:	006dc783          	lbu	a5,6(s11)
    2d3c:	f3c558e3          	bge	a0,t3,2c6c <main+0x1c08>
    2d40:	000e8593          	mv	a1,t4
    2d44:	000ed463          	bgez	t4,2d4c <main+0x1ce8>
    2d48:	00000593          	li	a1,0
    2d4c:	01d70733          	add	a4,a4,t4
    2d50:	2d000e93          	li	t4,720
    2d54:	00eed463          	bge	t4,a4,2d5c <main+0x1cf8>
    2d58:	2d000713          	li	a4,720
    2d5c:	f0e5d8e3          	bge	a1,a4,2c6c <main+0x1c08>
    2d60:	00267613          	andi	a2,a2,2
    2d64:	00060463          	beqz	a2,2d6c <main+0x1d08>
    2d68:	f00782e3          	beqz	a5,2c6c <main+0x1c08>
    2d6c:	00655513          	srli	a0,a0,0x6
    2d70:	0065d593          	srli	a1,a1,0x6
    2d74:	fffe0793          	addi	a5,t3,-1
    2d78:	fff70713          	addi	a4,a4,-1 # 23fff <__freertos_irq_stack_top+0xb4df>
    2d7c:	0067d793          	srli	a5,a5,0x6
    2d80:	00675713          	srli	a4,a4,0x6
    2d84:	40ac0633          	sub	a2,s8,a0
    2d88:	40bc0eb3          	sub	t4,s8,a1
    2d8c:	00ee8eb3          	add	t4,t4,a4
    2d90:	00f60633          	add	a2,a2,a5
    2d94:	03d60e33          	mul	t3,a2,t4
    2d98:	01079f93          	slli	t6,a5,0x10
    2d9c:	01071f13          	slli	t5,a4,0x10
    2da0:	00afefb3          	or	t6,t6,a0
    2da4:	00bf6f33          	or	t5,t5,a1
    2da8:	01f92023          	sw	t6,0(s2)
    2dac:	01e92223          	sw	t5,4(s2)
    2db0:	03d63633          	mulhu	a2,a2,t4
    2db4:	01c98e33          	add	t3,s3,t3
    2db8:	013e3eb3          	sltu	t4,t3,s3
    2dbc:	000e0993          	mv	s3,t3
    2dc0:	00ca86b3          	add	a3,s5,a2
    2dc4:	00de8ab3          	add	s5,t4,a3
    2dc8:	000a9663          	bnez	s5,2dd4 <main+0x1d70>
    2dcc:	00008637          	lui	a2,0x8
    2dd0:	05c674e3          	bgeu	a2,t3,3618 <main+0x25b4>
    2dd4:	03012483          	lw	s1,48(sp)
    2dd8:	03c12a83          	lw	s5,60(sp)
    2ddc:	04012903          	lw	s2,64(sp)
    2de0:	00040993          	mv	s3,s0
    2de4:	ffc00693          	li	a3,-4
    2de8:	03000713          	li	a4,48
    2dec:	02e48733          	mul	a4,s1,a4
    2df0:	04812883          	lw	a7,72(sp)
    2df4:	02812783          	lw	a5,40(sp)
    2df8:	0016b613          	seqz	a2,a3
    2dfc:	f8b0c5b7          	lui	a1,0xf8b0c
    2e00:	00c7aa03          	lw	s4,12(a5)
    2e04:	05812783          	lw	a5,88(sp)
    2e08:	012886b3          	add	a3,a7,s2
    2e0c:	3308a503          	lw	a0,816(a7)
    2e10:	00e88733          	add	a4,a7,a4
    2e14:	3ac70323          	sb	a2,934(a4)
    2e18:	ff85a603          	lw	a2,-8(a1) # f8b0bff8 <__freertos_irq_stack_top+0xf8af34d8>
    2e1c:	3a072803          	lw	a6,928(a4)
    2e20:	0b46a223          	sw	s4,164(a3)
    2e24:	40f60733          	sub	a4,a2,a5
    2e28:	01412783          	lw	a5,20(sp)
    2e2c:	18e6ac23          	sw	a4,408(a3)
    2e30:	05c12703          	lw	a4,92(sp)
    2e34:	0af6ac23          	sw	a5,184(a3)
    2e38:	01c12783          	lw	a5,28(sp)
    2e3c:	0b76a623          	sw	s7,172(a3)
    2e40:	0b06a823          	sw	a6,176(a3)
    2e44:	0af6ae23          	sw	a5,188(a3)
    2e48:	02012783          	lw	a5,32(sp)
    2e4c:	0b56aa23          	sw	s5,180(a3)
    2e50:	0cf6a023          	sw	a5,192(a3)
    2e54:	ff85a783          	lw	a5,-8(a1)
    2e58:	0ce6ac23          	sw	a4,216(a3)
    2e5c:	04412703          	lw	a4,68(sp)
    2e60:	40e787b3          	sub	a5,a5,a4
    2e64:	0cf6a223          	sw	a5,196(a3)
    2e68:	04050863          	beqz	a0,2eb8 <main+0x1e54>
    2e6c:	3348a583          	lw	a1,820(a7)
    2e70:	3388a703          	lw	a4,824(a7)
    2e74:	33c8a783          	lw	a5,828(a7)
    2e78:	02ba86b3          	mul	a3,s5,a1
    2e7c:	00f707b3          	add	a5,a4,a5
    2e80:	00e7b633          	sltu	a2,a5,a4
    2e84:	02babab3          	mulhu	s5,s5,a1
    2e88:	0ff68713          	addi	a4,a3,255
    2e8c:	00d736b3          	sltu	a3,a4,a3
    2e90:	00875713          	srli	a4,a4,0x8
    2e94:	015686b3          	add	a3,a3,s5
    2e98:	01869593          	slli	a1,a3,0x18
    2e9c:	00e5e733          	or	a4,a1,a4
    2ea0:	00f707b3          	add	a5,a4,a5
    2ea4:	0086d693          	srli	a3,a3,0x8
    2ea8:	00e7b733          	sltu	a4,a5,a4
    2eac:	00c686b3          	add	a3,a3,a2
    2eb0:	00d70733          	add	a4,a4,a3
    2eb4:	00070463          	beqz	a4,2ebc <main+0x1e58>
    2eb8:	fff00793          	li	a5,-1
    2ebc:	04812703          	lw	a4,72(sp)
    2ec0:	01270933          	add	s2,a4,s2
    2ec4:	02812703          	lw	a4,40(sp)
    2ec8:	0cf92a23          	sw	a5,212(s2)
    2ecc:	f8b0c7b7          	lui	a5,0xf8b0c
    2ed0:	04274b03          	lbu	s6,66(a4)
    2ed4:	04374483          	lbu	s1,67(a4)
    2ed8:	ff87a703          	lw	a4,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af34d8>
    2edc:	0ff0000f          	fence
    2ee0:	0000500f          	.word	0x0000500f
    2ee4:	0ff0000f          	fence
    2ee8:	ff87a783          	lw	a5,-8(a5)
    2eec:	00100693          	li	a3,1
    2ef0:	10d12623          	sw	a3,268(sp)
    2ef4:	40e787b3          	sub	a5,a5,a4
    2ef8:	18f92e23          	sw	a5,412(s2)
    2efc:	02012023          	sw	zero,32(sp)
    2f00:	00012e23          	sw	zero,28(sp)
    2f04:	00012a23          	sw	zero,20(sp)
    2f08:	0d810513          	addi	a0,sp,216
    2f0c:	054010ef          	jal	ra,3f60 <service_frame>
    2f10:	00098913          	mv	s2,s3
    2f14:	ec5fe06f          	j	1dd8 <main+0xd74>
    2f18:	02812783          	lw	a5,40(sp)
    2f1c:	0427c783          	lbu	a5,66(a5)
    2f20:	fb679063          	bne	a5,s6,26c0 <main+0x165c>
    2f24:	02812783          	lw	a5,40(sp)
    2f28:	0437c783          	lbu	a5,67(a5)
    2f2c:	f8979a63          	bne	a5,s1,26c0 <main+0x165c>
    2f30:	fd9ff06f          	j	2f08 <main+0x1ea4>
    2f34:	fffd0d13          	addi	s10,s10,-1
    2f38:	c09ff06f          	j	2b40 <main+0x1adc>
    2f3c:	560e0c63          	beqz	t3,34b4 <main+0x2450>
    2f40:	02812783          	lw	a5,40(sp)
    2f44:	03179e23          	sh	a7,60(a5)
    2f48:	540a8e63          	beqz	s5,34a4 <main+0x2440>
    2f4c:	0107aa23          	sw	a6,20(a5)
    2f50:	ec0f0e63          	beqz	t5,262c <main+0x15c8>
    2f54:	03679c23          	sh	s6,56(a5)
    2f58:	ed4ff06f          	j	262c <main+0x15c8>
    2f5c:	fff6c693          	not	a3,a3
    2f60:	0086d693          	srli	a3,a3,0x8
    2f64:	fff6c693          	not	a3,a3
    2f68:	865ff06f          	j	27cc <main+0x1768>
    2f6c:	00600613          	li	a2,6
    2f70:	8fdff06f          	j	286c <main+0x1808>
    2f74:	02812683          	lw	a3,40(sp)
    2f78:	0436c703          	lbu	a4,67(a3)
    2f7c:	08071663          	bnez	a4,3008 <main+0x1fa4>
    2f80:	0466c703          	lbu	a4,70(a3)
    2f84:	00071c63          	bnez	a4,2f9c <main+0x1f38>
    2f88:	0386d703          	lhu	a4,56(a3)
    2f8c:	00070863          	beqz	a4,2f9c <main+0x1f38>
    2f90:	00c6a703          	lw	a4,12(a3)
    2f94:	00477713          	andi	a4,a4,4
    2f98:	06071863          	bnez	a4,3008 <main+0x1fa4>
    2f9c:	02812703          	lw	a4,40(sp)
    2fa0:	00479613          	slli	a2,a5,0x4
    2fa4:	00cd8633          	add	a2,s11,a2
    2fa8:	02c72703          	lw	a4,44(a4)
    2fac:	40875693          	srai	a3,a4,0x8
    2fb0:	00075863          	bgez	a4,2fc0 <main+0x1f5c>
    2fb4:	fff74713          	not	a4,a4
    2fb8:	00875713          	srli	a4,a4,0x8
    2fbc:	fff74693          	not	a3,a4
    2fc0:	02812703          	lw	a4,40(sp)
    2fc4:	ff068693          	addi	a3,a3,-16
    2fc8:	03072703          	lw	a4,48(a4)
    2fcc:	4c074063          	bltz	a4,348c <main+0x2428>
    2fd0:	40875713          	srai	a4,a4,0x8
    2fd4:	ff070713          	addi	a4,a4,-16
    2fd8:	01069693          	slli	a3,a3,0x10
    2fdc:	01071713          	slli	a4,a4,0x10
    2fe0:	0106d693          	srli	a3,a3,0x10
    2fe4:	00d76733          	or	a4,a4,a3
    2fe8:	00e62023          	sw	a4,0(a2) # 8000 <game_visual.c.c3b531ef+0x3ef>
    2fec:	00ff0737          	lui	a4,0xff0
    2ff0:	00e62223          	sw	a4,4(a2)
    2ff4:	ff000737          	lui	a4,0xff000
    2ff8:	00270713          	addi	a4,a4,2 # ff000002 <__freertos_irq_stack_top+0xfefe74e2>
    2ffc:	00f62423          	sw	a5,8(a2)
    3000:	00e62623          	sw	a4,12(a2)
    3004:	00178793          	addi	a5,a5,1
    3008:	00ff05b7          	lui	a1,0xff0
    300c:	ff000637          	lui	a2,0xff000
    3010:	00479713          	slli	a4,a5,0x4
    3014:	00ed8733          	add	a4,s11,a4
    3018:	00360693          	addi	a3,a2,3 # ff000003 <__freertos_irq_stack_top+0xfefe74e3>
    301c:	3c000813          	li	a6,960
    3020:	01558513          	addi	a0,a1,21 # ff0015 <__freertos_irq_stack_top+0xfd74f5>
    3024:	01072023          	sw	a6,0(a4)
    3028:	00f72423          	sw	a5,8(a4)
    302c:	00d72623          	sw	a3,12(a4)
    3030:	00a72223          	sw	a0,4(a4)
    3034:	00178793          	addi	a5,a5,1
    3038:	00000693          	li	a3,0
    303c:	01800313          	li	t1,24
    3040:	002808b7          	lui	a7,0x280
    3044:	00758813          	addi	a6,a1,7
    3048:	01060613          	addi	a2,a2,16
    304c:	02c0006f          	j	3078 <main+0x2014>
    3050:	02668733          	mul	a4,a3,t1
    3054:	00c68e33          	add	t3,a3,a2
    3058:	00f52423          	sw	a5,8(a0)
    305c:	01052223          	sw	a6,4(a0)
    3060:	01c52623          	sw	t3,12(a0)
    3064:	00058793          	mv	a5,a1
    3068:	00168693          	addi	a3,a3,1
    306c:	3e870713          	addi	a4,a4,1000
    3070:	01176733          	or	a4,a4,a7
    3074:	00e52023          	sw	a4,0(a0)
    3078:	02812703          	lw	a4,40(sp)
    307c:	00178593          	addi	a1,a5,1
    3080:	04074e03          	lbu	t3,64(a4)
    3084:	00479713          	slli	a4,a5,0x4
    3088:	01b70533          	add	a0,a4,s11
    308c:	fdc6e2e3          	bltu	a3,t3,3050 <main+0x1fec>
    3090:	00ff08b7          	lui	a7,0xff0
    3094:	ff000837          	lui	a6,0xff000
    3098:	00000613          	li	a2,0
    309c:	01800e13          	li	t3,24
    30a0:	00500337          	lui	t1,0x500
    30a4:	00888893          	addi	a7,a7,8 # ff0008 <__freertos_irq_stack_top+0xfd74e8>
    30a8:	02080813          	addi	a6,a6,32 # ff000020 <__freertos_irq_stack_top+0xfefe7500>
    30ac:	0340006f          	j	30e0 <main+0x207c>
    30b0:	03c606b3          	mul	a3,a2,t3
    30b4:	01060eb3          	add	t4,a2,a6
    30b8:	00f52423          	sw	a5,8(a0)
    30bc:	00459713          	slli	a4,a1,0x4
    30c0:	00058793          	mv	a5,a1
    30c4:	01152223          	sw	a7,4(a0)
    30c8:	01d52623          	sw	t4,12(a0)
    30cc:	00158593          	addi	a1,a1,1
    30d0:	00160613          	addi	a2,a2,1
    30d4:	3e868693          	addi	a3,a3,1000
    30d8:	0066e6b3          	or	a3,a3,t1
    30dc:	00d52023          	sw	a3,0(a0)
    30e0:	02812683          	lw	a3,40(sp)
    30e4:	00ed8533          	add	a0,s11,a4
    30e8:	0416c683          	lbu	a3,65(a3)
    30ec:	fcd662e3          	bltu	a2,a3,30b0 <main+0x204c>
    30f0:	02812683          	lw	a3,40(sp)
    30f4:	000f4f37          	lui	t5,0xf4
    30f8:	00010eb7          	lui	t4,0x10
    30fc:	0186a583          	lw	a1,24(a3)
    3100:	0146a503          	lw	a0,20(a3)
    3104:	03c6d603          	lhu	a2,60(a3)
    3108:	0cb12223          	sw	a1,196(sp)
    310c:	010005b7          	lui	a1,0x1000
    3110:	ff0006b7          	lui	a3,0xff000
    3114:	fd058593          	addi	a1,a1,-48 # ffffd0 <__freertos_irq_stack_top+0xfe74b0>
    3118:	0ca12023          	sw	a0,192(sp)
    311c:	0cc12423          	sw	a2,200(sp)
    3120:	0c010293          	addi	t0,sp,192
    3124:	00880fb7          	lui	t6,0x880
    3128:	03068513          	addi	a0,a3,48 # ff000030 <__freertos_irq_stack_top+0xfefe7510>
    312c:	00b785b3          	add	a1,a5,a1
    3130:	240f0f13          	addi	t5,t5,576 # f4240 <__freertos_irq_stack_top+0xdb720>
    3134:	00018b37          	lui	s6,0x18
    3138:	fffe8e93          	addi	t4,t4,-1 # ffff <game_runtime.c.8deeb232+0x7bb0>
    313c:	00ff0ab7          	lui	s5,0xff0
    3140:	00a00093          	li	ra,10
    3144:	44800c13          	li	s8,1096
    3148:	00280cb7          	lui	s9,0x280
    314c:	04268b93          	addi	s7,a3,66
    3150:	0002a803          	lw	a6,0(t0)
    3154:	00b50e33          	add	t3,a0,a1
    3158:	00050393          	mv	t2,a0
    315c:	03e87833          	remu	a6,a6,t5
    3160:	3e800313          	li	t1,1000
    3164:	6a0b0893          	addi	a7,s6,1696 # 186a0 <_end+0xb88>
    3168:	004e1613          	slli	a2,t3,0x4
    316c:	01b60633          	add	a2,a2,s11
    3170:	01f366b3          	or	a3,t1,t6
    3174:	00d62023          	sw	a3,0(a2)
    3178:	01c62423          	sw	t3,8(a2)
    317c:	00762623          	sw	t2,12(a2)
    3180:	01030313          	addi	t1,t1,16 # 500010 <__freertos_irq_stack_top+0x4e74f0>
    3184:	001e0e13          	addi	t3,t3,1
    3188:	00138393          	addi	t2,t2,1 # 40001 <__freertos_irq_stack_top+0x274e1>
    318c:	031856b3          	divu	a3,a6,a7
    3190:	00968693          	addi	a3,a3,9
    3194:	01d6f6b3          	and	a3,a3,t4
    3198:	0156e6b3          	or	a3,a3,s5
    319c:	00d62223          	sw	a3,4(a2)
    31a0:	03187833          	remu	a6,a6,a7
    31a4:	0218d8b3          	divu	a7,a7,ra
    31a8:	fd8310e3          	bne	t1,s8,3168 <main+0x2104>
    31ac:	00650513          	addi	a0,a0,6
    31b0:	00428293          	addi	t0,t0,4
    31b4:	019f8fb3          	add	t6,t6,s9
    31b8:	f9751ce3          	bne	a0,s7,3150 <main+0x20ec>
    31bc:	02812583          	lw	a1,40(sp)
    31c0:	01278693          	addi	a3,a5,18
    31c4:	0425c603          	lbu	a2,66(a1)
    31c8:	34061463          	bnez	a2,3510 <main+0x24ac>
    31cc:	0435c583          	lbu	a1,67(a1)
    31d0:	00100613          	li	a2,1
    31d4:	30c58063          	beq	a1,a2,34d4 <main+0x2470>
    31d8:	00469713          	slli	a4,a3,0x4
    31dc:	014007b7          	lui	a5,0x1400
    31e0:	00ed8733          	add	a4,s11,a4
    31e4:	3e878793          	addi	a5,a5,1000 # 14003e8 <__freertos_irq_stack_top+0x13e78c8>
    31e8:	00f72023          	sw	a5,0(a4)
    31ec:	00ff07b7          	lui	a5,0xff0
    31f0:	01678793          	addi	a5,a5,22 # ff0016 <__freertos_irq_stack_top+0xfd74f6>
    31f4:	00f72223          	sw	a5,4(a4)
    31f8:	ff0007b7          	lui	a5,0xff000
    31fc:	06178793          	addi	a5,a5,97 # ff000061 <__freertos_irq_stack_top+0xfefe7541>
    3200:	00d72423          	sw	a3,8(a4)
    3204:	00f72623          	sw	a5,12(a4)
    3208:	00168b93          	addi	s7,a3,1
    320c:	280bc863          	bltz	s7,349c <main+0x2438>
    3210:	02812783          	lw	a5,40(sp)
    3214:	0347d683          	lhu	a3,52(a5)
    3218:	0447d603          	lhu	a2,68(a5)
    321c:	04812783          	lw	a5,72(sp)
    3220:	01278733          	add	a4,a5,s2
    3224:	18d72423          	sw	a3,392(a4)
    3228:	18c72623          	sw	a2,396(a4)
    322c:	00001737          	lui	a4,0x1
    3230:	34d7aa23          	sw	a3,852(a5)
    3234:	87270713          	addi	a4,a4,-1934 # 872 <CUSTOM2+0x817>
    3238:	27774263          	blt	a4,s7,349c <main+0x2438>
    323c:	41770733          	sub	a4,a4,s7
    3240:	04100613          	li	a2,65
    3244:	24e67c63          	bgeu	a2,a4,349c <main+0x2438>
    3248:	35c7a703          	lw	a4,860(a5)
    324c:	3507a583          	lw	a1,848(a5)
    3250:	34c7a503          	lw	a0,844(a5)
    3254:	3487a803          	lw	a6,840(a5)
    3258:	3587a603          	lw	a2,856(a5)
    325c:	02412783          	lw	a5,36(sp)
    3260:	0ce12a23          	sw	a4,212(sp)
    3264:	00010737          	lui	a4,0x10
    3268:	0cb12423          	sw	a1,200(sp)
    326c:	0cd12623          	sw	a3,204(sp)
    3270:	0d012023          	sw	a6,192(sp)
    3274:	0ca12223          	sw	a0,196(sp)
    3278:	0cc12823          	sw	a2,208(sp)
    327c:	24478313          	addi	t1,a5,580
    3280:	0c010593          	addi	a1,sp,192
    3284:	01a00693          	li	a3,26
    3288:	3e800a93          	li	s5,1000
    328c:	0ff00293          	li	t0,255
    3290:	fe000fb7          	lui	t6,0xfe000
    3294:	00a00f13          	li	t5,10
    3298:	00900093          	li	ra,9
    329c:	fff70c13          	addi	s8,a4,-1 # ffff <game_runtime.c.8deeb232+0x7bb0>
    32a0:	02000c93          	li	s9,32
    32a4:	00032703          	lw	a4,0(t1)
    32a8:	004b9613          	slli	a2,s7,0x4
    32ac:	0005a503          	lw	a0,0(a1)
    32b0:	00cd87b3          	add	a5,s11,a2
    32b4:	01fb8833          	add	a6,s7,t6
    32b8:	0177a423          	sw	s7,8(a5)
    32bc:	01579023          	sh	s5,0(a5)
    32c0:	00e79123          	sh	a4,2(a5)
    32c4:	00d79223          	sh	a3,4(a5)
    32c8:	00579323          	sh	t0,6(a5)
    32cc:	0107a623          	sw	a6,12(a5)
    32d0:	001b8b93          	addi	s7,s7,1
    32d4:	0b410793          	addi	a5,sp,180
    32d8:	00000893          	li	a7,0
    32dc:	03e57e33          	remu	t3,a0,t5
    32e0:	00050813          	mv	a6,a0
    32e4:	00178793          	addi	a5,a5,1
    32e8:	00188893          	addi	a7,a7,1
    32ec:	ffc78fa3          	sb	t3,-1(a5)
    32f0:	03e55533          	divu	a0,a0,t5
    32f4:	ff00e4e3          	bltu	ra,a6,32dc <main+0x2278>
    32f8:	01060793          	addi	a5,a2,16
    32fc:	01670713          	addi	a4,a4,22
    3300:	01b787b3          	add	a5,a5,s11
    3304:	00088813          	mv	a6,a7
    3308:	000b8513          	mv	a0,s7
    330c:	3e800613          	li	a2,1000
    3310:	01071713          	slli	a4,a4,0x10
    3314:	fff80813          	addi	a6,a6,-1
    3318:	0b410e13          	addi	t3,sp,180
    331c:	010e0e33          	add	t3,t3,a6
    3320:	000e4e03          	lbu	t3,0(t3)
    3324:	01867eb3          	and	t4,a2,s8
    3328:	01f503b3          	add	t2,a0,t6
    332c:	009e0e13          	addi	t3,t3,9
    3330:	00eeeeb3          	or	t4,t4,a4
    3334:	01060613          	addi	a2,a2,16
    3338:	00a7a423          	sw	a0,8(a5)
    333c:	01d7a023          	sw	t4,0(a5)
    3340:	01c79223          	sh	t3,4(a5)
    3344:	00579323          	sh	t0,6(a5)
    3348:	0077a623          	sw	t2,12(a5)
    334c:	01061613          	slli	a2,a2,0x10
    3350:	00150513          	addi	a0,a0,1
    3354:	01065613          	srli	a2,a2,0x10
    3358:	01078793          	addi	a5,a5,16
    335c:	fa081ce3          	bnez	a6,3314 <main+0x22b0>
    3360:	00168693          	addi	a3,a3,1
    3364:	01069693          	slli	a3,a3,0x10
    3368:	0106d693          	srli	a3,a3,0x10
    336c:	011b8bb3          	add	s7,s7,a7
    3370:	00430313          	addi	t1,t1,4
    3374:	00458593          	addi	a1,a1,4
    3378:	f39696e3          	bne	a3,s9,32a4 <main+0x2240>
    337c:	120bc063          	bltz	s7,349c <main+0x2438>
    3380:	f8b0cc37          	lui	s8,0xf8b0c
    3384:	ff8c2b03          	lw	s6,-8(s8) # f8b0bff8 <__freertos_irq_stack_top+0xf8af34d8>
    3388:	04412783          	lw	a5,68(sp)
    338c:	04812403          	lw	s0,72(sp)
    3390:	000b8613          	mv	a2,s7
    3394:	40fb0733          	sub	a4,s6,a5
    3398:	01240cb3          	add	s9,s0,s2
    339c:	000d8593          	mv	a1,s11
    33a0:	000a0513          	mv	a0,s4
    33a4:	18eca823          	sw	a4,400(s9) # 280190 <__freertos_irq_stack_top+0x267670>
    33a8:	0a0ca423          	sw	zero,168(s9)
    33ac:	6a8000ef          	jal	ra,3a54 <work_size>
    33b0:	03000713          	li	a4,48
    33b4:	02e48733          	mul	a4,s1,a4
    33b8:	00050a93          	mv	s5,a0
    33bc:	00e40733          	add	a4,s0,a4
    33c0:	39772a23          	sw	s7,916(a4)
    33c4:	ff8c2783          	lw	a5,-8(s8)
    33c8:	38c72683          	lw	a3,908(a4)
    33cc:	3a072023          	sw	zero,928(a4)
    33d0:	41678b33          	sub	s6,a5,s6
    33d4:	196caa23          	sw	s6,404(s9)
    33d8:	04f12c23          	sw	a5,88(sp)
    33dc:	06d12023          	sw	a3,96(sp)
    33e0:	39872c83          	lw	s9,920(a4)
    33e4:	39c72b03          	lw	s6,924(a4)
    33e8:	120b8863          	beqz	s7,3518 <main+0x24b4>
    33ec:	120c8a63          	beqz	s9,3520 <main+0x24bc>
    33f0:	120b0863          	beqz	s6,3520 <main+0x24bc>
    33f4:	00001737          	lui	a4,0x1
    33f8:	87270713          	addi	a4,a4,-1934 # 872 <CUSTOM2+0x817>
    33fc:	13776263          	bltu	a4,s7,3520 <main+0x24bc>
    3400:	00000713          	li	a4,0
    3404:	00090413          	mv	s0,s2
    3408:	00d20837          	lui	a6,0xd20
    340c:	00048913          	mv	s2,s1
    3410:	01f00593          	li	a1,31
    3414:	0f000c13          	li	s8,240
    3418:	00070493          	mv	s1,a4
    341c:	00249793          	slli	a5,s1,0x2
    3420:	00f807b3          	add	a5,a6,a5
    3424:	0007a023          	sw	zero,0(a5)
    3428:	01f4f793          	andi	a5,s1,31
    342c:	00b79a63          	bne	a5,a1,3440 <main+0x23dc>
    3430:	0d810513          	addi	a0,sp,216
    3434:	32d000ef          	jal	ra,3f60 <service_frame>
    3438:	01f00593          	li	a1,31
    343c:	00d20837          	lui	a6,0xd20
    3440:	00148493          	addi	s1,s1,1
    3444:	fd849ce3          	bne	s1,s8,341c <main+0x23b8>
    3448:	00d20837          	lui	a6,0xd20
    344c:	00090493          	mv	s1,s2
    3450:	00000893          	li	a7,0
    3454:	00040913          	mv	s2,s0
    3458:	3c080813          	addi	a6,a6,960 # d203c0 <__freertos_irq_stack_top+0xd078a0>
    345c:	00000313          	li	t1,0
    3460:	00000693          	li	a3,0
    3464:	00098413          	mv	s0,s3
    3468:	02912823          	sw	s1,48(sp)
    346c:	03512e23          	sw	s5,60(sp)
    3470:	05212023          	sw	s2,64(sp)
    3474:	00100c13          	li	s8,1
    3478:	00088493          	mv	s1,a7
    347c:	00030993          	mv	s3,t1
    3480:	00068a93          	mv	s5,a3
    3484:	00080913          	mv	s2,a6
    3488:	805ff06f          	j	2c8c <main+0x1c28>
    348c:	fff74713          	not	a4,a4
    3490:	00875713          	srli	a4,a4,0x8
    3494:	fff74713          	not	a4,a4
    3498:	b3dff06f          	j	2fd4 <main+0x1f70>
    349c:	00d00513          	li	a0,13
    34a0:	29d000ef          	jal	ra,3f3c <stop>
    34a4:	980f0463          	beqz	t5,262c <main+0x15c8>
    34a8:	02812783          	lw	a5,40(sp)
    34ac:	03679c23          	sh	s6,56(a5)
    34b0:	97cff06f          	j	262c <main+0x15c8>
    34b4:	fe0a88e3          	beqz	s5,34a4 <main+0x2440>
    34b8:	02812783          	lw	a5,40(sp)
    34bc:	a91ff06f          	j	2f4c <main+0x1ee8>
    34c0:	03c12b03          	lw	s6,60(sp)
    34c4:	000c8993          	mv	s3,s9
    34c8:	03812623          	sw	s8,44(sp)
    34cc:	00012c23          	sw	zero,24(sp)
    34d0:	9dcff06f          	j	26ac <main+0x1648>
    34d4:	01400613          	li	a2,20
    34d8:	12070713          	addi	a4,a4,288
    34dc:	00ed8733          	add	a4,s11,a4
    34e0:	00d72423          	sw	a3,8(a4)
    34e4:	002806b7          	lui	a3,0x280
    34e8:	44c68693          	addi	a3,a3,1100 # 28044c <__freertos_irq_stack_top+0x26792c>
    34ec:	00ff05b7          	lui	a1,0xff0
    34f0:	00d72023          	sw	a3,0(a4)
    34f4:	ff0006b7          	lui	a3,0xff000
    34f8:	06068693          	addi	a3,a3,96 # ff000060 <__freertos_irq_stack_top+0xfefe7540>
    34fc:	00b66633          	or	a2,a2,a1
    3500:	00d72623          	sw	a3,12(a4)
    3504:	00c72223          	sw	a2,4(a4)
    3508:	01378693          	addi	a3,a5,19
    350c:	ccdff06f          	j	31d8 <main+0x2174>
    3510:	01300613          	li	a2,19
    3514:	fc5ff06f          	j	34d8 <main+0x2474>
    3518:	000c8463          	beqz	s9,3520 <main+0x24bc>
    351c:	ee0b12e3          	bnez	s6,3400 <main+0x239c>
    3520:	00e00513          	li	a0,14
    3524:	219000ef          	jal	ra,3f3c <stop>
    3528:	03012483          	lw	s1,48(sp)
    352c:	03c12a83          	lw	s5,60(sp)
    3530:	04012903          	lw	s2,64(sp)
    3534:	00040993          	mv	s3,s0
    3538:	00000d93          	li	s11,0
    353c:	00000a13          	li	s4,0
    3540:	00d20337          	lui	t1,0xd20
    3544:	01f00893          	li	a7,31
    3548:	0f000813          	li	a6,240
    354c:	003a1713          	slli	a4,s4,0x3
    3550:	01970733          	add	a4,a4,s9
    3554:	002a1793          	slli	a5,s4,0x2
    3558:	01b72023          	sw	s11,0(a4)
    355c:	006787b3          	add	a5,a5,t1
    3560:	0007a603          	lw	a2,0(a5)
    3564:	01fa7693          	andi	a3,s4,31
    3568:	00c72223          	sw	a2,4(a4)
    356c:	01b7a023          	sw	s11,0(a5)
    3570:	00cd8db3          	add	s11,s11,a2
    3574:	01169c63          	bne	a3,a7,358c <main+0x2528>
    3578:	0d810513          	addi	a0,sp,216
    357c:	1e5000ef          	jal	ra,3f60 <service_frame>
    3580:	0f000813          	li	a6,240
    3584:	01f00893          	li	a7,31
    3588:	00d20337          	lui	t1,0xd20
    358c:	001a0a13          	addi	s4,s4,1
    3590:	fb0a1ee3          	bne	s4,a6,354c <main+0x24e8>
    3594:	00d20a37          	lui	s4,0xd20
    3598:	000105b7          	lui	a1,0x10
    359c:	00000c93          	li	s9,0
    35a0:	3c4a0a13          	addi	s4,s4,964 # d203c4 <__freertos_irq_stack_top+0xd078a4>
    35a4:	fff00e93          	li	t4,-1
    35a8:	fff58593          	addi	a1,a1,-1 # ffff <game_runtime.c.8deeb232+0x7bb0>
    35ac:	05000e13          	li	t3,80
    35b0:	00d202b7          	lui	t0,0xd20
    35b4:	0f7c8663          	beq	s9,s7,36a0 <main+0x263c>
    35b8:	ffca2703          	lw	a4,-4(s4)
    35bc:	01fcf793          	andi	a5,s9,31
    35c0:	0bd70863          	beq	a4,t4,3670 <main+0x260c>
    35c4:	000a2603          	lw	a2,0(s4)
    35c8:	00b77333          	and	t1,a4,a1
    35cc:	01075713          	srli	a4,a4,0x10
    35d0:	00b67533          	and	a0,a2,a1
    35d4:	01065613          	srli	a2,a2,0x10
    35d8:	08a66c63          	bltu	a2,a0,3670 <main+0x260c>
    35dc:	03c50833          	mul	a6,a0,t3
    35e0:	00030893          	mv	a7,t1
    35e4:	00580833          	add	a6,a6,t0
    35e8:	0d176a63          	bltu	a4,a7,36bc <main+0x2658>
    35ec:	00289f13          	slli	t5,a7,0x2
    35f0:	010f0f33          	add	t5,t5,a6
    35f4:	000f2683          	lw	a3,0(t5)
    35f8:	00188893          	addi	a7,a7,1
    35fc:	00168f93          	addi	t6,a3,1
    3600:	00269693          	slli	a3,a3,0x2
    3604:	01ff2023          	sw	t6,0(t5)
    3608:	00db06b3          	add	a3,s6,a3
    360c:	0196a023          	sw	s9,0(a3)
    3610:	fd9ff06f          	j	35e8 <main+0x2584>
    3614:	00158593          	addi	a1,a1,1
    3618:	02b76c63          	bltu	a4,a1,3650 <main+0x25ec>
    361c:	05000693          	li	a3,80
    3620:	02d586b3          	mul	a3,a1,a3
    3624:	00d20837          	lui	a6,0xd20
    3628:	00050613          	mv	a2,a0
    362c:	010686b3          	add	a3,a3,a6
    3630:	fec7e2e3          	bltu	a5,a2,3614 <main+0x25b0>
    3634:	00261813          	slli	a6,a2,0x2
    3638:	00d80833          	add	a6,a6,a3
    363c:	00082883          	lw	a7,0(a6) # d20000 <__freertos_irq_stack_top+0xd074e0>
    3640:	00160613          	addi	a2,a2,1
    3644:	00188893          	addi	a7,a7,1
    3648:	01182023          	sw	a7,0(a6)
    364c:	fe5ff06f          	j	3630 <main+0x25cc>
    3650:	01f4f793          	andi	a5,s1,31
    3654:	01f00713          	li	a4,31
    3658:	e2e79463          	bne	a5,a4,2c80 <main+0x1c1c>
    365c:	0d810513          	addi	a0,sp,216
    3660:	101000ef          	jal	ra,3f60 <service_frame>
    3664:	e1cff06f          	j	2c80 <main+0x1c1c>
    3668:	00f7c783          	lbu	a5,15(a5)
    366c:	ed0ff06f          	j	2d3c <main+0x1cd8>
    3670:	01f00713          	li	a4,31
    3674:	02e79063          	bne	a5,a4,3694 <main+0x2630>
    3678:	0d810513          	addi	a0,sp,216
    367c:	0e5000ef          	jal	ra,3f60 <service_frame>
    3680:	000107b7          	lui	a5,0x10
    3684:	fff00e93          	li	t4,-1
    3688:	fff78593          	addi	a1,a5,-1 # ffff <game_runtime.c.8deeb232+0x7bb0>
    368c:	05000e13          	li	t3,80
    3690:	00d202b7          	lui	t0,0xd20
    3694:	001c8c93          	addi	s9,s9,1
    3698:	008a0a13          	addi	s4,s4,8
    369c:	f19ff06f          	j	35b4 <main+0x2550>
    36a0:	03000713          	li	a4,48
    36a4:	02e48733          	mul	a4,s1,a4
    36a8:	04812783          	lw	a5,72(sp)
    36ac:	00000693          	li	a3,0
    36b0:	00e78733          	add	a4,a5,a4
    36b4:	3bb72023          	sw	s11,928(a4)
    36b8:	f30ff06f          	j	2de8 <main+0x1d84>
    36bc:	00150513          	addi	a0,a0,1
    36c0:	f19ff06f          	j	35d8 <main+0x2574>

000036c4 <now>:
    36c4:	f8b0c7b7          	lui	a5,0xf8b0c
    36c8:	ff87a503          	lw	a0,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af34d8>
    36cc:	00008067          	ret

000036d0 <engine_fill_submit>:
    36d0:	00052303          	lw	t1,0(a0)
    36d4:	324748b7          	lui	a7,0x32474
    36d8:	34588893          	addi	a7,a7,837 # 32474345 <__freertos_irq_stack_top+0x3245b825>
    36dc:	09131e63          	bne	t1,a7,3778 <engine_fill_submit+0xa8>
    36e0:	00452303          	lw	t1,4(a0)
    36e4:	000508b7          	lui	a7,0x50
    36e8:	09131863          	bne	t1,a7,3778 <engine_fill_submit+0xa8>
    36ec:	00852883          	lw	a7,8(a0)
    36f0:	01100313          	li	t1,17
    36f4:	0118f893          	andi	a7,a7,17
    36f8:	08689063          	bne	a7,t1,3778 <engine_fill_submit+0xa8>
    36fc:	00c52883          	lw	a7,12(a0)
    3700:	0028f893          	andi	a7,a7,2
    3704:	06089e63          	bnez	a7,3780 <engine_fill_submit+0xb0>
    3708:	00100893          	li	a7,1
    370c:	01152823          	sw	a7,16(a0)
    3710:	00052a23          	sw	zero,20(a0)
    3714:	02052223          	sw	zero,36(a0)
    3718:	04052c23          	sw	zero,88(a0)
    371c:	04052e23          	sw	zero,92(a0)
    3720:	06052423          	sw	zero,104(a0)
    3724:	06052623          	sw	zero,108(a0)
    3728:	00b52c23          	sw	a1,24(a0)
    372c:	02e52423          	sw	a4,40(a0)
    3730:	04c52823          	sw	a2,80(a0)
    3734:	04d52a23          	sw	a3,84(a0)
    3738:	06052023          	sw	zero,96(a0)
    373c:	06052223          	sw	zero,100(a0)
    3740:	00c52e23          	sw	a2,28(a0)
    3744:	02d52023          	sw	a3,32(a0)
    3748:	02f52623          	sw	a5,44(a0)
    374c:	06052823          	sw	zero,112(a0)
    3750:	0ff00793          	li	a5,255
    3754:	06f52a23          	sw	a5,116(a0)
    3758:	06052c23          	sw	zero,120(a0)
    375c:	0ff0000f          	fence
    3760:	03152823          	sw	a7,48(a0)
    3764:	0ff0000f          	fence
    3768:	03452783          	lw	a5,52(a0)
    376c:	00000513          	li	a0,0
    3770:	00f82023          	sw	a5,0(a6)
    3774:	00008067          	ret
    3778:	ffd00513          	li	a0,-3
    377c:	00008067          	ret
    3780:	fff00513          	li	a0,-1
    3784:	00008067          	ret

00003788 <validate>:
    3788:	02e5c783          	lbu	a5,46(a1)
    378c:	00100713          	li	a4,1
    3790:	0cf76063          	bltu	a4,a5,3850 <validate+0xc8>
    3794:	02f5c683          	lbu	a3,47(a1)
    3798:	0ad76c63          	bltu	a4,a3,3850 <validate+0xc8>
    379c:	0a078863          	beqz	a5,384c <validate+0xc4>
    37a0:	0045a683          	lw	a3,4(a1)
    37a4:	0a068663          	beqz	a3,3850 <validate+0xc8>
    37a8:	0085a703          	lw	a4,8(a1)
    37ac:	00010837          	lui	a6,0x10
    37b0:	ffe80893          	addi	a7,a6,-2 # fffe <game_runtime.c.8deeb232+0x7baf>
    37b4:	fff70713          	addi	a4,a4,-1
    37b8:	08e8ec63          	bltu	a7,a4,3850 <validate+0xc8>
    37bc:	0906fa63          	bgeu	a3,a6,3850 <validate+0xc8>
    37c0:	00c5a883          	lw	a7,12(a1)
    37c4:	0005a703          	lw	a4,0(a1)
    37c8:	0105ae03          	lw	t3,16(a1)
    37cc:	0185a303          	lw	t1,24(a1)
    37d0:	00e8e733          	or	a4,a7,a4
    37d4:	01c76733          	or	a4,a4,t3
    37d8:	00676733          	or	a4,a4,t1
    37dc:	00f77713          	andi	a4,a4,15
    37e0:	06071863          	bnez	a4,3850 <validate+0xc8>
    37e4:	00169693          	slli	a3,a3,0x1
    37e8:	06d8e463          	bltu	a7,a3,3850 <validate+0xc8>
    37ec:	0145a703          	lw	a4,20(a1)
    37f0:	06e86063          	bltu	a6,a4,3850 <validate+0xc8>
    37f4:	06079263          	bnez	a5,3858 <validate+0xd0>
    37f8:	0dc52683          	lw	a3,220(a0)
    37fc:	04000713          	li	a4,64
    3800:	06e69863          	bne	a3,a4,3870 <validate+0xe8>
    3804:	00462703          	lw	a4,4(a2)
    3808:	06071863          	bnez	a4,3878 <validate+0xf0>
    380c:	00052683          	lw	a3,0(a0)
    3810:	32474737          	lui	a4,0x32474
    3814:	34570713          	addi	a4,a4,837 # 32474345 <__freertos_irq_stack_top+0x3245b825>
    3818:	04e69c63          	bne	a3,a4,3870 <validate+0xe8>
    381c:	00452683          	lw	a3,4(a0)
    3820:	00050737          	lui	a4,0x50
    3824:	04e69663          	bne	a3,a4,3870 <validate+0xe8>
    3828:	0017b793          	seqz	a5,a5
    382c:	00852703          	lw	a4,8(a0)
    3830:	40f007b3          	neg	a5,a5
    3834:	f807f793          	andi	a5,a5,-128
    3838:	0e078793          	addi	a5,a5,224
    383c:	00e7f733          	and	a4,a5,a4
    3840:	00000513          	li	a0,0
    3844:	02f71663          	bne	a4,a5,3870 <validate+0xe8>
    3848:	00008067          	ret
    384c:	f4068ae3          	beqz	a3,37a0 <validate+0x18>
    3850:	ffe00513          	li	a0,-2
    3854:	00008067          	ret
    3858:	0205a703          	lw	a4,32(a1)
    385c:	0245a683          	lw	a3,36(a1)
    3860:	00d76733          	or	a4,a4,a3
    3864:	00f77713          	andi	a4,a4,15
    3868:	f80708e3          	beqz	a4,37f8 <validate+0x70>
    386c:	fe5ff06f          	j	3850 <validate+0xc8>
    3870:	ffd00513          	li	a0,-3
    3874:	00008067          	ret
    3878:	fff00513          	li	a0,-1
    387c:	00008067          	ret

00003880 <platform_snapshot>:
    3880:	00100793          	li	a5,1
    3884:	02f52823          	sw	a5,48(a0)
    3888:	0ff0000f          	fence
    388c:	03852703          	lw	a4,56(a0)
    3890:	0f050693          	addi	a3,a0,240
    3894:	01058793          	addi	a5,a1,16
    3898:	00e5a423          	sw	a4,8(a1)
    389c:	03c52803          	lw	a6,60(a0)
    38a0:	04052603          	lw	a2,64(a0)
    38a4:	04452703          	lw	a4,68(a0)
    38a8:	40b686b3          	sub	a3,a3,a1
    38ac:	00c5a223          	sw	a2,4(a1)
    38b0:	0105a023          	sw	a6,0(a1)
    38b4:	00e5a623          	sw	a4,12(a1)
    38b8:	09058613          	addi	a2,a1,144
    38bc:	00f68733          	add	a4,a3,a5
    38c0:	00072703          	lw	a4,0(a4) # 50000 <__freertos_irq_stack_top+0x374e0>
    38c4:	00478793          	addi	a5,a5,4
    38c8:	fee7ae23          	sw	a4,-4(a5)
    38cc:	fec798e3          	bne	a5,a2,38bc <platform_snapshot+0x3c>
    38d0:	00008067          	ret

000038d4 <game_sweep>:
    38d4:	00050813          	mv	a6,a0
    38d8:	08a7de63          	bge	a5,a0,3974 <game_sweep+0xa0>
    38dc:	00000513          	li	a0,0
    38e0:	40f008b3          	neg	a7,a5
    38e4:	08c7c663          	blt	a5,a2,3970 <game_sweep+0x9c>
    38e8:	0ab7d063          	bge	a5,a1,3988 <game_sweep+0xb4>
    38ec:	00000513          	li	a0,0
    38f0:	0ed7c663          	blt	a5,a3,39dc <game_sweep+0x108>
    38f4:	41060333          	sub	t1,a2,a6
    38f8:	40b68e33          	sub	t3,a3,a1
    38fc:	026308b3          	mul	a7,t1,t1
    3900:	03ce0533          	mul	a0,t3,t3
    3904:	00a888b3          	add	a7,a7,a0
    3908:	02e70733          	mul	a4,a4,a4
    390c:	02f787b3          	mul	a5,a5,a5
    3910:	0a088263          	beqz	a7,39b4 <game_sweep+0xe0>
    3914:	02680533          	mul	a0,a6,t1
    3918:	03c58eb3          	mul	t4,a1,t3
    391c:	01d50533          	add	a0,a0,t4
    3920:	08055a63          	bgez	a0,39b4 <game_sweep+0xe0>
    3924:	40a00533          	neg	a0,a0
    3928:	0d155a63          	bge	a0,a7,39fc <game_sweep+0x128>
    392c:	03c80833          	mul	a6,a6,t3
    3930:	00100513          	li	a0,1
    3934:	026585b3          	mul	a1,a1,t1
    3938:	40b80833          	sub	a6,a6,a1
    393c:	030816b3          	mulh	a3,a6,a6
    3940:	02f8a633          	mulhsu	a2,a7,a5
    3944:	03080833          	mul	a6,a6,a6
    3948:	031787b3          	mul	a5,a5,a7
    394c:	0ad66463          	bltu	a2,a3,39f4 <game_sweep+0x120>
    3950:	0ac68063          	beq	a3,a2,39f0 <game_sweep+0x11c>
    3954:	00151513          	slli	a0,a0,0x1
    3958:	00100793          	li	a5,1
    395c:	02e8a633          	mulhsu	a2,a7,a4
    3960:	03170733          	mul	a4,a4,a7
    3964:	08d66063          	bltu	a2,a3,39e4 <game_sweep+0x110>
    3968:	06c68c63          	beq	a3,a2,39e0 <game_sweep+0x10c>
    396c:	00f56533          	or	a0,a0,a5
    3970:	00008067          	ret
    3974:	40f008b3          	neg	a7,a5
    3978:	f71558e3          	bge	a0,a7,38e8 <game_sweep+0x14>
    397c:	00000513          	li	a0,0
    3980:	ff1648e3          	blt	a2,a7,3970 <game_sweep+0x9c>
    3984:	f6b7c4e3          	blt	a5,a1,38ec <game_sweep+0x18>
    3988:	f715d6e3          	bge	a1,a7,38f4 <game_sweep+0x20>
    398c:	00000513          	li	a0,0
    3990:	ff16c0e3          	blt	a3,a7,3970 <game_sweep+0x9c>
    3994:	41060333          	sub	t1,a2,a6
    3998:	40b68e33          	sub	t3,a3,a1
    399c:	026308b3          	mul	a7,t1,t1
    39a0:	03ce0533          	mul	a0,t3,t3
    39a4:	00a888b3          	add	a7,a7,a0
    39a8:	02e70733          	mul	a4,a4,a4
    39ac:	02f787b3          	mul	a5,a5,a5
    39b0:	f60892e3          	bnez	a7,3914 <game_sweep+0x40>
    39b4:	02b585b3          	mul	a1,a1,a1
    39b8:	03080833          	mul	a6,a6,a6
    39bc:	00b80833          	add	a6,a6,a1
    39c0:	0107b7b3          	sltu	a5,a5,a6
    39c4:	0017c793          	xori	a5,a5,1
    39c8:	01073833          	sltu	a6,a4,a6
    39cc:	00179793          	slli	a5,a5,0x1
    39d0:	00184813          	xori	a6,a6,1
    39d4:	0107e533          	or	a0,a5,a6
    39d8:	00008067          	ret
    39dc:	00008067          	ret
    39e0:	f90776e3          	bgeu	a4,a6,396c <game_sweep+0x98>
    39e4:	00000793          	li	a5,0
    39e8:	00f56533          	or	a0,a0,a5
    39ec:	f85ff06f          	j	3970 <game_sweep+0x9c>
    39f0:	f707f2e3          	bgeu	a5,a6,3954 <game_sweep+0x80>
    39f4:	00000513          	li	a0,0
    39f8:	f5dff06f          	j	3954 <game_sweep+0x80>
    39fc:	02d686b3          	mul	a3,a3,a3
    3a00:	02c60633          	mul	a2,a2,a2
    3a04:	00d60633          	add	a2,a2,a3
    3a08:	00c7b7b3          	sltu	a5,a5,a2
    3a0c:	0017c793          	xori	a5,a5,1
    3a10:	00c73633          	sltu	a2,a4,a2
    3a14:	00179793          	slli	a5,a5,0x1
    3a18:	00164613          	xori	a2,a2,1
    3a1c:	00c7e533          	or	a0,a5,a2
    3a20:	00008067          	ret

00003a24 <_putchar_s>:
    3a24:	00054683          	lbu	a3,0(a0)
    3a28:	02068463          	beqz	a3,3a50 <_putchar_s+0x2c>
    3a2c:	f8010737          	lui	a4,0xf8010
    3a30:	00150513          	addi	a0,a0,1
    3a34:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff74e4>
    3a38:	0107d793          	srli	a5,a5,0x10
    3a3c:	0ff7f793          	zext.b	a5,a5
    3a40:	fe078ae3          	beqz	a5,3a34 <_putchar_s+0x10>
    3a44:	00d72023          	sw	a3,0(a4)
    3a48:	00054683          	lbu	a3,0(a0)
    3a4c:	fe0692e3          	bnez	a3,3a30 <_putchar_s+0xc>
    3a50:	00008067          	ret

00003a54 <work_size>:
    3a54:	0a060663          	beqz	a2,3b00 <work_size+0xac>
    3a58:	00461613          	slli	a2,a2,0x4
    3a5c:	00c58833          	add	a6,a1,a2
    3a60:	000e18b7          	lui	a7,0xe1
    3a64:	00000e13          	li	t3,0
    3a68:	50000313          	li	t1,1280
    3a6c:	2d000e93          	li	t4,720
    3a70:	0045d703          	lhu	a4,4(a1)
    3a74:	00059603          	lh	a2,0(a1)
    3a78:	00571713          	slli	a4,a4,0x5
    3a7c:	00e50733          	add	a4,a0,a4
    3a80:	00875783          	lhu	a5,8(a4)
    3a84:	fff64693          	not	a3,a2
    3a88:	41f6d693          	srai	a3,a3,0x1f
    3a8c:	00c787b3          	add	a5,a5,a2
    3a90:	00c6f6b3          	and	a3,a3,a2
    3a94:	00f35463          	bge	t1,a5,3a9c <work_size+0x48>
    3a98:	50000793          	li	a5,1280
    3a9c:	04f6d663          	bge	a3,a5,3ae8 <work_size+0x94>
    3aa0:	00259603          	lh	a2,2(a1)
    3aa4:	40d787b3          	sub	a5,a5,a3
    3aa8:	00a75683          	lhu	a3,10(a4)
    3aac:	fff64713          	not	a4,a2
    3ab0:	41f75713          	srai	a4,a4,0x1f
    3ab4:	00c686b3          	add	a3,a3,a2
    3ab8:	00c77733          	and	a4,a4,a2
    3abc:	00ded463          	bge	t4,a3,3ac4 <work_size+0x70>
    3ac0:	2d000693          	li	a3,720
    3ac4:	40e68633          	sub	a2,a3,a4
    3ac8:	02d75063          	bge	a4,a3,3ae8 <work_size+0x94>
    3acc:	02f60733          	mul	a4,a2,a5
    3ad0:	02f61633          	mulh	a2,a2,a5
    3ad4:	00e887b3          	add	a5,a7,a4
    3ad8:	0117b733          	sltu	a4,a5,a7
    3adc:	00078893          	mv	a7,a5
    3ae0:	00ce0633          	add	a2,t3,a2
    3ae4:	00c70e33          	add	t3,a4,a2
    3ae8:	01058593          	addi	a1,a1,16
    3aec:	f8b812e3          	bne	a6,a1,3a70 <work_size+0x1c>
    3af0:	000e0463          	beqz	t3,3af8 <work_size+0xa4>
    3af4:	fff00893          	li	a7,-1
    3af8:	00088513          	mv	a0,a7
    3afc:	00008067          	ret
    3b00:	000e1537          	lui	a0,0xe1
    3b04:	00008067          	ret

00003b08 <game_spawn.constprop.0.isra.0>:
    3b08:	00300893          	li	a7,3
    3b0c:	1308e263          	bltu	a7,a6,3c30 <game_spawn.constprop.0.isra.0+0x128>
    3b10:	000108b7          	lui	a7,0x10
    3b14:	01150e33          	add	t3,a0,a7
    3b18:	0005c337          	lui	t1,0x5c
    3b1c:	11c36a63          	bltu	t1,t3,3c30 <game_spawn.constprop.0.isra.0+0x128>
    3b20:	011588b3          	add	a7,a1,a7
    3b24:	0004d337          	lui	t1,0x4d
    3b28:	11136463          	bltu	t1,a7,3c30 <game_spawn.constprop.0.isra.0+0x128>
    3b2c:	00004337          	lui	t1,0x4
    3b30:	00660e33          	add	t3,a2,t1
    3b34:	000088b7          	lui	a7,0x8
    3b38:	0fc8ec63          	bltu	a7,t3,3c30 <game_spawn.constprop.0.isra.0+0x128>
    3b3c:	00668333          	add	t1,a3,t1
    3b40:	0e68e863          	bltu	a7,t1,3c30 <game_spawn.constprop.0.isra.0+0x128>
    3b44:	00006eb7          	lui	t4,0x6
    3b48:	acce8e93          	addi	t4,t4,-1332 # 5acc <game>
    3b4c:	00012e37          	lui	t3,0x12
    3b50:	01ce8e33          	add	t3,t4,t3
    3b54:	036e5303          	lhu	t1,54(t3) # 12036 <game_runtime.c.8deeb232+0x9be7>
    3b58:	0c030e63          	beqz	t1,3c34 <game_spawn.constprop.0.isra.0+0x12c>
    3b5c:	fff30313          	addi	t1,t1,-1 # 3fff <service_frame+0x9f>
    3b60:	01031f13          	slli	t5,t1,0x10
    3b64:	00009337          	lui	t1,0x9
    3b68:	010f5f13          	srli	t5,t5,0x10
    3b6c:	80030313          	addi	t1,t1,-2048 # 8800 <game_runtime.c.8deeb232+0x3b1>
    3b70:	006f0333          	add	t1,t5,t1
    3b74:	00131313          	slli	t1,t1,0x1
    3b78:	006e8333          	add	t1,t4,t1
    3b7c:	00035383          	lhu	t2,0(t1)
    3b80:	ff010113          	addi	sp,sp,-16
    3b84:	00812623          	sw	s0,12(sp)
    3b88:	00539f93          	slli	t6,t2,0x5
    3b8c:	01fe8333          	add	t1,t4,t6
    3b90:	01032283          	lw	t0,16(t1)
    3b94:	00200437          	lui	s0,0x200
    3b98:	fff40413          	addi	s0,s0,-1 # 1fffff <__freertos_irq_stack_top+0x1e74df>
    3b9c:	00128293          	addi	t0,t0,1 # d20001 <__freertos_irq_stack_top+0xd074e1>
    3ba0:	0282f2b3          	remu	t0,t0,s0
    3ba4:	00e31a23          	sh	a4,20(t1)
    3ba8:	00006737          	lui	a4,0x6
    3bac:	00d32623          	sw	a3,12(t1)
    3bb0:	010f8f93          	addi	t6,t6,16 # fe000010 <__freertos_irq_stack_top+0xfdfe74f0>
    3bb4:	00881813          	slli	a6,a6,0x8
    3bb8:	ad670713          	addi	a4,a4,-1322 # 5ad6 <game+0xa>
    3bbc:	000066b7          	lui	a3,0x6
    3bc0:	03ee1b23          	sh	t5,54(t3)
    3bc4:	00a32023          	sw	a0,0(t1)
    3bc8:	00b32223          	sw	a1,4(t1)
    3bcc:	00c32423          	sw	a2,8(t1)
    3bd0:	00031b23          	sh	zero,22(t1)
    3bd4:	00ef8733          	add	a4,t6,a4
    3bd8:	0107e7b3          	or	a5,a5,a6
    3bdc:	ad868693          	addi	a3,a3,-1320 # 5ad8 <game+0xc>
    3be0:	00df8fb3          	add	t6,t6,a3
    3be4:	00c12403          	lw	s0,12(sp)
    3be8:	00100693          	li	a3,1
    3bec:	00532823          	sw	t0,16(t1)
    3bf0:	00f71023          	sh	a5,0(a4)
    3bf4:	000f9023          	sh	zero,0(t6)
    3bf8:	034e5703          	lhu	a4,52(t3)
    3bfc:	01ce2783          	lw	a5,28(t3)
    3c00:	00d30f23          	sb	a3,30(t1)
    3c04:	011708b3          	add	a7,a4,a7
    3c08:	00189893          	slli	a7,a7,0x1
    3c0c:	00170693          	addi	a3,a4,1
    3c10:	011e8eb3          	add	t4,t4,a7
    3c14:	00178793          	addi	a5,a5,1
    3c18:	00e31c23          	sh	a4,24(t1)
    3c1c:	02de1a23          	sh	a3,52(t3)
    3c20:	007e9023          	sh	t2,0(t4)
    3c24:	00fe2e23          	sw	a5,28(t3)
    3c28:	01010113          	addi	sp,sp,16
    3c2c:	00008067          	ret
    3c30:	00008067          	ret
    3c34:	020e2783          	lw	a5,32(t3)
    3c38:	00178793          	addi	a5,a5,1
    3c3c:	02fe2023          	sw	a5,32(t3)
    3c40:	00008067          	ret

00003c44 <emit.constprop.0>:
    3c44:	04058e13          	addi	t3,a1,64
    3c48:	00058793          	mv	a5,a1
    3c4c:	040e7893          	andi	a7,t3,64
    3c50:	00050813          	mv	a6,a0
    3c54:	00869593          	slli	a1,a3,0x8
    3c58:	00861513          	slli	a0,a2,0x8
    3c5c:	03f7f313          	andi	t1,a5,63
    3c60:	00088663          	beqz	a7,3c6c <emit.constprop.0+0x28>
    3c64:	04000693          	li	a3,64
    3c68:	40668333          	sub	t1,a3,t1
    3c6c:	000058b7          	lui	a7,0x5
    3c70:	37088893          	addi	a7,a7,880 # 5370 <sine>
    3c74:	00131313          	slli	t1,t1,0x1
    3c78:	00688333          	add	t1,a7,t1
    3c7c:	080e7e13          	andi	t3,t3,128
    3c80:	00031603          	lh	a2,0(t1)
    3c84:	000e0463          	beqz	t3,3c8c <emit.constprop.0+0x48>
    3c88:	40c00633          	neg	a2,a2
    3c8c:	0407f693          	andi	a3,a5,64
    3c90:	02e60633          	mul	a2,a2,a4
    3c94:	03f7f313          	andi	t1,a5,63
    3c98:	00068663          	beqz	a3,3ca4 <emit.constprop.0+0x60>
    3c9c:	04000693          	li	a3,64
    3ca0:	40668333          	sub	t1,a3,t1
    3ca4:	00131313          	slli	t1,t1,0x1
    3ca8:	006888b3          	add	a7,a7,t1
    3cac:	0807f793          	andi	a5,a5,128
    3cb0:	00089683          	lh	a3,0(a7)
    3cb4:	00078463          	beqz	a5,3cbc <emit.constprop.0+0x78>
    3cb8:	40d006b3          	neg	a3,a3
    3cbc:	02e686b3          	mul	a3,a3,a4
    3cc0:	0ff87813          	zext.b	a6,a6
    3cc4:	00000793          	li	a5,0
    3cc8:	1e000713          	li	a4,480
    3ccc:	e3dff06f          	j	3b08 <game_spawn.constprop.0.isra.0>

00003cd0 <bsp_printf>:
    3cd0:	f9010113          	addi	sp,sp,-112
    3cd4:	05212023          	sw	s2,64(sp)
    3cd8:	04112623          	sw	ra,76(sp)
    3cdc:	04812423          	sw	s0,72(sp)
    3ce0:	04912223          	sw	s1,68(sp)
    3ce4:	03312e23          	sw	s3,60(sp)
    3ce8:	03412c23          	sw	s4,56(sp)
    3cec:	03512a23          	sw	s5,52(sp)
    3cf0:	00050913          	mv	s2,a0
    3cf4:	00054503          	lbu	a0,0(a0) # e1000 <__freertos_irq_stack_top+0xc84e0>
    3cf8:	06f12223          	sw	a5,100(sp)
    3cfc:	05410793          	addi	a5,sp,84
    3d00:	04b12a23          	sw	a1,84(sp)
    3d04:	04c12c23          	sw	a2,88(sp)
    3d08:	04d12e23          	sw	a3,92(sp)
    3d0c:	06e12023          	sw	a4,96(sp)
    3d10:	07012423          	sw	a6,104(sp)
    3d14:	07112623          	sw	a7,108(sp)
    3d18:	00f12623          	sw	a5,12(sp)
    3d1c:	04050263          	beqz	a0,3d60 <bsp_printf+0x90>
    3d20:	00005a37          	lui	s4,0x5
    3d24:	00000493          	li	s1,0
    3d28:	02500993          	li	s3,37
    3d2c:	02000a93          	li	s5,32
    3d30:	298a0a13          	addi	s4,s4,664 # 5298 <_data+0x164>
    3d34:	f8010437          	lui	s0,0xf8010
    3d38:	05350663          	beq	a0,s3,3d84 <bsp_printf+0xb4>
    3d3c:	00442783          	lw	a5,4(s0) # f8010004 <__freertos_irq_stack_top+0xf7ff74e4>
    3d40:	0107d793          	srli	a5,a5,0x10
    3d44:	0ff7f793          	zext.b	a5,a5
    3d48:	fe078ae3          	beqz	a5,3d3c <bsp_printf+0x6c>
    3d4c:	00a42023          	sw	a0,0(s0)
    3d50:	00148493          	addi	s1,s1,1
    3d54:	009907b3          	add	a5,s2,s1
    3d58:	0007c503          	lbu	a0,0(a5)
    3d5c:	fc051ee3          	bnez	a0,3d38 <bsp_printf+0x68>
    3d60:	04c12083          	lw	ra,76(sp)
    3d64:	04812403          	lw	s0,72(sp)
    3d68:	04412483          	lw	s1,68(sp)
    3d6c:	04012903          	lw	s2,64(sp)
    3d70:	03c12983          	lw	s3,60(sp)
    3d74:	03812a03          	lw	s4,56(sp)
    3d78:	03412a83          	lw	s5,52(sp)
    3d7c:	07010113          	addi	sp,sp,112
    3d80:	00008067          	ret
    3d84:	00148493          	addi	s1,s1,1
    3d88:	009907b3          	add	a5,s2,s1
    3d8c:	0007c783          	lbu	a5,0(a5)
    3d90:	fc0780e3          	beqz	a5,3d50 <bsp_printf+0x80>
    3d94:	fa878793          	addi	a5,a5,-88
    3d98:	0ff7f793          	zext.b	a5,a5
    3d9c:	fefae4e3          	bltu	s5,a5,3d84 <bsp_printf+0xb4>
    3da0:	00279793          	slli	a5,a5,0x2
    3da4:	014787b3          	add	a5,a5,s4
    3da8:	0007a783          	lw	a5,0(a5)
    3dac:	00078067          	jr	a5
    3db0:	00c12783          	lw	a5,12(sp)
    3db4:	000055b7          	lui	a1,0x5
    3db8:	01c00693          	li	a3,28
    3dbc:	0007a803          	lw	a6,0(a5)
    3dc0:	00478793          	addi	a5,a5,4
    3dc4:	00f12623          	sw	a5,12(sp)
    3dc8:	18058593          	addi	a1,a1,384 # 5180 <_data+0x4c>
    3dcc:	f8010737          	lui	a4,0xf8010
    3dd0:	ffc00513          	li	a0,-4
    3dd4:	00d857b3          	srl	a5,a6,a3
    3dd8:	00f7f793          	andi	a5,a5,15
    3ddc:	00f587b3          	add	a5,a1,a5
    3de0:	0007c603          	lbu	a2,0(a5)
    3de4:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff74e4>
    3de8:	0107d793          	srli	a5,a5,0x10
    3dec:	0ff7f793          	zext.b	a5,a5
    3df0:	fe078ae3          	beqz	a5,3de4 <bsp_printf+0x114>
    3df4:	00c72023          	sw	a2,0(a4)
    3df8:	ffc68693          	addi	a3,a3,-4
    3dfc:	fca69ce3          	bne	a3,a0,3dd4 <bsp_printf+0x104>
    3e00:	f51ff06f          	j	3d50 <bsp_printf+0x80>
    3e04:	00c12783          	lw	a5,12(sp)
    3e08:	0007a503          	lw	a0,0(a5)
    3e0c:	00478793          	addi	a5,a5,4
    3e10:	00f12623          	sw	a5,12(sp)
    3e14:	c11ff0ef          	jal	ra,3a24 <_putchar_s>
    3e18:	f39ff06f          	j	3d50 <bsp_printf+0x80>
    3e1c:	00005537          	lui	a0,0x5
    3e20:	13450513          	addi	a0,a0,308 # 5134 <_data>
    3e24:	c01ff0ef          	jal	ra,3a24 <_putchar_s>
    3e28:	f29ff06f          	j	3d50 <bsp_printf+0x80>
    3e2c:	00c12703          	lw	a4,12(sp)
    3e30:	00072783          	lw	a5,0(a4)
    3e34:	00470713          	addi	a4,a4,4
    3e38:	00e12623          	sw	a4,12(sp)
    3e3c:	0c07ce63          	bltz	a5,3f18 <bsp_printf+0x248>
    3e40:	01010593          	addi	a1,sp,16
    3e44:	00058713          	mv	a4,a1
    3e48:	00a00613          	li	a2,10
    3e4c:	00079463          	bnez	a5,3e54 <bsp_printf+0x184>
    3e50:	0ab71063          	bne	a4,a1,3ef0 <bsp_printf+0x220>
    3e54:	02c7e6b3          	rem	a3,a5,a2
    3e58:	00170713          	addi	a4,a4,1
    3e5c:	03068693          	addi	a3,a3,48
    3e60:	02c7c7b3          	div	a5,a5,a2
    3e64:	fed70fa3          	sb	a3,-1(a4)
    3e68:	fe5ff06f          	j	3e4c <bsp_printf+0x17c>
    3e6c:	00c12783          	lw	a5,12(sp)
    3e70:	f8010737          	lui	a4,0xf8010
    3e74:	0007a683          	lw	a3,0(a5)
    3e78:	00478793          	addi	a5,a5,4
    3e7c:	00f12623          	sw	a5,12(sp)
    3e80:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff74e4>
    3e84:	0107d793          	srli	a5,a5,0x10
    3e88:	0ff7f793          	zext.b	a5,a5
    3e8c:	fe078ae3          	beqz	a5,3e80 <bsp_printf+0x1b0>
    3e90:	0ff6f793          	zext.b	a5,a3
    3e94:	00f72023          	sw	a5,0(a4)
    3e98:	eb9ff06f          	j	3d50 <bsp_printf+0x80>
    3e9c:	00c12783          	lw	a5,12(sp)
    3ea0:	000055b7          	lui	a1,0x5
    3ea4:	01c00693          	li	a3,28
    3ea8:	0007a803          	lw	a6,0(a5)
    3eac:	00478793          	addi	a5,a5,4
    3eb0:	00f12623          	sw	a5,12(sp)
    3eb4:	19458593          	addi	a1,a1,404 # 5194 <_data+0x60>
    3eb8:	f8010737          	lui	a4,0xf8010
    3ebc:	ffc00513          	li	a0,-4
    3ec0:	00d857b3          	srl	a5,a6,a3
    3ec4:	00f7f793          	andi	a5,a5,15
    3ec8:	00f587b3          	add	a5,a1,a5
    3ecc:	0007c603          	lbu	a2,0(a5)
    3ed0:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff74e4>
    3ed4:	0107d793          	srli	a5,a5,0x10
    3ed8:	0ff7f793          	zext.b	a5,a5
    3edc:	fe078ae3          	beqz	a5,3ed0 <bsp_printf+0x200>
    3ee0:	00c72023          	sw	a2,0(a4)
    3ee4:	ffc68693          	addi	a3,a3,-4
    3ee8:	fca69ce3          	bne	a3,a0,3ec0 <bsp_printf+0x1f0>
    3eec:	e65ff06f          	j	3d50 <bsp_printf+0x80>
    3ef0:	f80106b7          	lui	a3,0xf8010
    3ef4:	fff74603          	lbu	a2,-1(a4)
    3ef8:	fff70713          	addi	a4,a4,-1
    3efc:	0046a783          	lw	a5,4(a3) # f8010004 <__freertos_irq_stack_top+0xf7ff74e4>
    3f00:	0107d793          	srli	a5,a5,0x10
    3f04:	0ff7f793          	zext.b	a5,a5
    3f08:	fe078ae3          	beqz	a5,3efc <bsp_printf+0x22c>
    3f0c:	00c6a023          	sw	a2,0(a3)
    3f10:	feb712e3          	bne	a4,a1,3ef4 <bsp_printf+0x224>
    3f14:	e3dff06f          	j	3d50 <bsp_printf+0x80>
    3f18:	f80106b7          	lui	a3,0xf8010
    3f1c:	0046a703          	lw	a4,4(a3) # f8010004 <__freertos_irq_stack_top+0xf7ff74e4>
    3f20:	01075713          	srli	a4,a4,0x10
    3f24:	0ff77713          	zext.b	a4,a4
    3f28:	fe070ae3          	beqz	a4,3f1c <bsp_printf+0x24c>
    3f2c:	02d00713          	li	a4,45
    3f30:	00e6a023          	sw	a4,0(a3)
    3f34:	40f007b3          	neg	a5,a5
    3f38:	f09ff06f          	j	3e40 <bsp_printf+0x170>

00003f3c <stop>:
    3f3c:	00050593          	mv	a1,a0
    3f40:	00005537          	lui	a0,0x5
    3f44:	ff010113          	addi	sp,sp,-16
    3f48:	1a850513          	addi	a0,a0,424 # 51a8 <_data+0x74>
    3f4c:	00112623          	sw	ra,12(sp)
    3f50:	d81ff0ef          	jal	ra,3cd0 <bsp_printf>
    3f54:	00000013          	nop
    3f58:	00000013          	nop
    3f5c:	ff9ff06f          	j	3f54 <stop+0x18>

00003f60 <service_frame>:
    3f60:	01452783          	lw	a5,20(a0)
    3f64:	fb010113          	addi	sp,sp,-80
    3f68:	04812423          	sw	s0,72(sp)
    3f6c:	04112623          	sw	ra,76(sp)
    3f70:	04912223          	sw	s1,68(sp)
    3f74:	05212023          	sw	s2,64(sp)
    3f78:	03312e23          	sw	s3,60(sp)
    3f7c:	03412c23          	sw	s4,56(sp)
    3f80:	03512a23          	sw	s5,52(sp)
    3f84:	03612823          	sw	s6,48(sp)
    3f88:	03712623          	sw	s7,44(sp)
    3f8c:	03812423          	sw	s8,40(sp)
    3f90:	03912223          	sw	s9,36(sp)
    3f94:	03a12023          	sw	s10,32(sp)
    3f98:	01b12e23          	sw	s11,28(sp)
    3f9c:	00050413          	mv	s0,a0
    3fa0:	08078463          	beqz	a5,4028 <service_frame+0xc8>
    3fa4:	01052903          	lw	s2,16(a0)
    3fa8:	01852703          	lw	a4,24(a0)
    3fac:	82818493          	addi	s1,gp,-2008 # 56e8 <slots>
    3fb0:	00391793          	slli	a5,s2,0x3
    3fb4:	00f486b3          	add	a3,s1,a5
    3fb8:	0006a683          	lw	a3,0(a3)
    3fbc:	24071863          	bnez	a4,420c <service_frame+0x2ac>
    3fc0:	02452603          	lw	a2,36(a0)
    3fc4:	00052703          	lw	a4,0(a0)
    3fc8:	00891993          	slli	s3,s2,0x8
    3fcc:	4c060663          	beqz	a2,4498 <service_frame+0x538>
    3fd0:	00c72683          	lw	a3,12(a4)
    3fd4:	013489b3          	add	s3,s1,s3
    3fd8:	00f487b3          	add	a5,s1,a5
    3fdc:	0016f693          	andi	a3,a3,1
    3fe0:	0007a783          	lw	a5,0(a5)
    3fe4:	0a89a603          	lw	a2,168(s3)
    3fe8:	0a09a583          	lw	a1,160(s3)
    3fec:	00442503          	lw	a0,4(s0)
    3ff0:	0c069263          	bnez	a3,40b4 <service_frame+0x154>
    3ff4:	03872683          	lw	a3,56(a4)
    3ff8:	02d79463          	bne	a5,a3,4020 <service_frame+0xc0>
    3ffc:	03872683          	lw	a3,56(a4)
    4000:	40f686b3          	sub	a3,a3,a5
    4004:	0a06c863          	bltz	a3,40b4 <service_frame+0x154>
    4008:	0ff0000f          	fence
    400c:	08472683          	lw	a3,132(a4)
    4010:	08072703          	lw	a4,128(a4)
    4014:	04068c63          	beqz	a3,406c <service_frame+0x10c>
    4018:	40e78733          	sub	a4,a5,a4
    401c:	04074863          	bltz	a4,406c <service_frame+0x10c>
    4020:	00b00513          	li	a0,11
    4024:	f19ff0ef          	jal	ra,3f3c <stop>
    4028:	03452783          	lw	a5,52(a0)
    402c:	08079c63          	bnez	a5,40c4 <service_frame+0x164>
    4030:	04c12083          	lw	ra,76(sp)
    4034:	04812403          	lw	s0,72(sp)
    4038:	04412483          	lw	s1,68(sp)
    403c:	04012903          	lw	s2,64(sp)
    4040:	03c12983          	lw	s3,60(sp)
    4044:	03812a03          	lw	s4,56(sp)
    4048:	03412a83          	lw	s5,52(sp)
    404c:	03012b03          	lw	s6,48(sp)
    4050:	02c12b83          	lw	s7,44(sp)
    4054:	02812c03          	lw	s8,40(sp)
    4058:	02412c83          	lw	s9,36(sp)
    405c:	02012d03          	lw	s10,32(sp)
    4060:	01c12d83          	lw	s11,28(sp)
    4064:	05010113          	addi	sp,sp,80
    4068:	00008067          	ret
    406c:	06452703          	lw	a4,100(a0)
    4070:	fae788e3          	beq	a5,a4,4020 <service_frame+0xc0>
    4074:	00852703          	lw	a4,8(a0)
    4078:	00177693          	andi	a3,a4,1
    407c:	fa0682e3          	beqz	a3,4020 <service_frame+0xc0>
    4080:	00277713          	andi	a4,a4,2
    4084:	02070863          	beqz	a4,40b4 <service_frame+0x154>
    4088:	00259593          	slli	a1,a1,0x2
    408c:	0025d593          	srli	a1,a1,0x2
    4090:	01e61613          	slli	a2,a2,0x1e
    4094:	02f52823          	sw	a5,48(a0)
    4098:	00b66633          	or	a2,a2,a1
    409c:	02c52a23          	sw	a2,52(a0)
    40a0:	0ff0000f          	fence
    40a4:	00100793          	li	a5,1
    40a8:	02f52c23          	sw	a5,56(a0)
    40ac:	0ff0000f          	fence
    40b0:	00f42c23          	sw	a5,24(s0)
    40b4:	03442783          	lw	a5,52(s0)
    40b8:	f6078ce3          	beqz	a5,4030 <service_frame+0xd0>
    40bc:	01442783          	lw	a5,20(s0)
    40c0:	f60798e3          	bnez	a5,4030 <service_frame+0xd0>
    40c4:	00442783          	lw	a5,4(s0)
    40c8:	03042a03          	lw	s4,48(s0)
    40cc:	00042603          	lw	a2,0(s0)
    40d0:	0087a703          	lw	a4,8(a5)
    40d4:	00177693          	andi	a3,a4,1
    40d8:	70068663          	beqz	a3,47e4 <service_frame+0x884>
    40dc:	00277713          	andi	a4,a4,2
    40e0:	f40708e3          	beqz	a4,4030 <service_frame+0xd0>
    40e4:	001a1993          	slli	s3,s4,0x1
    40e8:	0287a683          	lw	a3,40(a5)
    40ec:	01498733          	add	a4,s3,s4
    40f0:	82818493          	addi	s1,gp,-2008 # 56e8 <slots>
    40f4:	00471713          	slli	a4,a4,0x4
    40f8:	00e48933          	add	s2,s1,a4
    40fc:	36d92c23          	sw	a3,888(s2)
    4100:	00c7a583          	lw	a1,12(a5)
    4104:	36b92e23          	sw	a1,892(s2)
    4108:	0107a583          	lw	a1,16(a5)
    410c:	38b92023          	sw	a1,896(s2)
    4110:	01c7a583          	lw	a1,28(a5)
    4114:	38b92223          	sw	a1,900(s2)
    4118:	02c7a783          	lw	a5,44(a5)
    411c:	6cf6f463          	bgeu	a3,a5,47e4 <service_frame+0x884>
    4120:	100005b7          	lui	a1,0x10000
    4124:	6cf5e063          	bltu	a1,a5,47e4 <service_frame+0x884>
    4128:	00c62583          	lw	a1,12(a2)
    412c:	0015f593          	andi	a1,a1,1
    4130:	f00590e3          	bnez	a1,4030 <service_frame+0xd0>
    4134:	04d62023          	sw	a3,64(a2)
    4138:	04f62223          	sw	a5,68(a2)
    413c:	0ff0000f          	fence
    4140:	00c62783          	lw	a5,12(a2)
    4144:	0017f793          	andi	a5,a5,1
    4148:	ee0794e3          	bnez	a5,4030 <service_frame+0xd0>
    414c:	37848c13          	addi	s8,s1,888
    4150:	00100d13          	li	s10,1
    4154:	00ec0c33          	add	s8,s8,a4
    4158:	07a62e23          	sw	s10,124(a2)
    415c:	0ff0000f          	fence
    4160:	00842503          	lw	a0,8(s0)
    4164:	2a048593          	addi	a1,s1,672
    4168:	f8b0c7b7          	lui	a5,0xf8b0c
    416c:	ff87ab83          	lw	s7,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af34d8>
    4170:	f10ff0ef          	jal	ra,3880 <platform_snapshot>
    4174:	03042b03          	lw	s6,48(s0)
    4178:	00042a83          	lw	s5,0(s0)
    417c:	00810693          	addi	a3,sp,8
    4180:	003b1b13          	slli	s6,s6,0x3
    4184:	01648cb3          	add	s9,s1,s6
    4188:	000c8613          	mv	a2,s9
    418c:	000c0593          	mv	a1,s8
    4190:	000a8513          	mv	a0,s5
    4194:	df4ff0ef          	jal	ra,3788 <validate>
    4198:	06051663          	bnez	a0,4204 <service_frame+0x2a4>
    419c:	3a794783          	lbu	a5,935(s2)
    41a0:	06079263          	bnez	a5,4204 <service_frame+0x2a4>
    41a4:	088aa683          	lw	a3,136(s5) # ff0088 <__freertos_irq_stack_top+0xfd7568>
    41a8:	3a694703          	lbu	a4,934(s2)
    41ac:	00800793          	li	a5,8
    41b0:	40d787b3          	sub	a5,a5,a3
    41b4:	50071263          	bnez	a4,46b8 <service_frame+0x758>
    41b8:	04fd7663          	bgeu	s10,a5,4204 <service_frame+0x2a4>
    41bc:	014985b3          	add	a1,s3,s4
    41c0:	00459593          	slli	a1,a1,0x4
    41c4:	00b485b3          	add	a1,s1,a1
    41c8:	3a45d783          	lhu	a5,932(a1) # 100003a4 <__freertos_irq_stack_top+0xffe7884>
    41cc:	3845a703          	lw	a4,900(a1)
    41d0:	3805a683          	lw	a3,896(a1)
    41d4:	37c5a603          	lw	a2,892(a1)
    41d8:	3785a583          	lw	a1,888(a1)
    41dc:	00c10813          	addi	a6,sp,12
    41e0:	000a8513          	mv	a0,s5
    41e4:	cecff0ef          	jal	ra,36d0 <engine_fill_submit>
    41e8:	00051e63          	bnez	a0,4204 <service_frame+0x2a4>
    41ec:	00810693          	addi	a3,sp,8
    41f0:	000c8613          	mv	a2,s9
    41f4:	000c0593          	mv	a1,s8
    41f8:	000a8513          	mv	a0,s5
    41fc:	d8cff0ef          	jal	ra,3788 <validate>
    4200:	4c050063          	beqz	a0,46c0 <service_frame+0x760>
    4204:	01000513          	li	a0,16
    4208:	d35ff0ef          	jal	ra,3f3c <stop>
    420c:	00452783          	lw	a5,4(a0)
    4210:	05c7a703          	lw	a4,92(a5)
    4214:	5c071c63          	bnez	a4,47ec <service_frame+0x88c>
    4218:	0607a703          	lw	a4,96(a5)
    421c:	5c071863          	bnez	a4,47ec <service_frame+0x88c>
    4220:	0087a703          	lw	a4,8(a5)
    4224:	02077713          	andi	a4,a4,32
    4228:	e80706e3          	beqz	a4,40b4 <service_frame+0x154>
    422c:	0447a703          	lw	a4,68(a5)
    4230:	e8d712e3          	bne	a4,a3,40b4 <service_frame+0x154>
    4234:	0ff0000f          	fence
    4238:	0407a703          	lw	a4,64(a5)
    423c:	01052a03          	lw	s4,16(a0)
    4240:	0687ac03          	lw	s8,104(a5)
    4244:	0487a603          	lw	a2,72(a5)
    4248:	04c7a683          	lw	a3,76(a5)
    424c:	0507ab03          	lw	s6,80(a5)
    4250:	0547ab83          	lw	s7,84(a5)
    4254:	f8b0c7b7          	lui	a5,0xf8b0c
    4258:	02052583          	lw	a1,32(a0)
    425c:	ff87aa83          	lw	s5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af34d8>
    4260:	00452703          	lw	a4,4(a0)
    4264:	008a1a13          	slli	s4,s4,0x8
    4268:	014487b3          	add	a5,s1,s4
    426c:	40ba8ab3          	sub	s5,s5,a1
    4270:	16c7ac23          	sw	a2,376(a5)
    4274:	0d57a823          	sw	s5,208(a5)
    4278:	16d7ae23          	sw	a3,380(a5)
    427c:	1967a023          	sw	s6,384(a5)
    4280:	1977a223          	sw	s7,388(a5)
    4284:	05872683          	lw	a3,88(a4)
    4288:	00c52503          	lw	a0,12(a0)
    428c:	0a07a903          	lw	s2,160(a5)
    4290:	0ed7a623          	sw	a3,236(a5)
    4294:	05c72683          	lw	a3,92(a4)
    4298:	3604a603          	lw	a2,864(s1)
    429c:	0a048593          	addi	a1,s1,160
    42a0:	0ed7a823          	sw	a3,240(a5)
    42a4:	06072703          	lw	a4,96(a4)
    42a8:	3524a823          	sw	s2,848(s1)
    42ac:	34d4ac23          	sw	a3,856(s1)
    42b0:	0ee7aa23          	sw	a4,244(a5)
    42b4:	34e4ae23          	sw	a4,860(s1)
    42b8:	014589b3          	add	s3,a1,s4
    42bc:	3a060e63          	beqz	a2,4678 <service_frame+0x718>
    42c0:	0fc7a783          	lw	a5,252(a5)
    42c4:	3704a603          	lw	a2,880(s1)
    42c8:	3744a683          	lw	a3,884(s1)
    42cc:	3644a703          	lw	a4,868(s1)
    42d0:	00c78633          	add	a2,a5,a2
    42d4:	00f637b3          	sltu	a5,a2,a5
    42d8:	00d786b3          	add	a3,a5,a3
    42dc:	00170c93          	addi	s9,a4,1
    42e0:	36c4a823          	sw	a2,880(s1)
    42e4:	36d4aa23          	sw	a3,884(s1)
    42e8:	3794a223          	sw	s9,868(s1)
    42ec:	0a0c0863          	beqz	s8,439c <service_frame+0x43c>
    42f0:	3684ad03          	lw	s10,872(s1)
    42f4:	36c4a783          	lw	a5,876(s1)
    42f8:	41ab0d33          	sub	s10,s6,s10
    42fc:	01ab3733          	sltu	a4,s6,s10
    4300:	40fb87b3          	sub	a5,s7,a5
    4304:	40e78db3          	sub	s11,a5,a4
    4308:	00e79463          	bne	a5,a4,4310 <service_frame+0x3b0>
    430c:	098d6863          	bltu	s10,s8,439c <service_frame+0x43c>
    4310:	00d667b3          	or	a5,a2,a3
    4314:	08078463          	beqz	a5,439c <service_frame+0x43c>
    4318:	01f69793          	slli	a5,a3,0x1f
    431c:	00165713          	srli	a4,a2,0x1
    4320:	02ac85b3          	mul	a1,s9,a0
    4324:	00e7e733          	or	a4,a5,a4
    4328:	0016d813          	srli	a6,a3,0x1
    432c:	02acb7b3          	mulhu	a5,s9,a0
    4330:	00e58533          	add	a0,a1,a4
    4334:	00b535b3          	sltu	a1,a0,a1
    4338:	010787b3          	add	a5,a5,a6
    433c:	00f585b3          	add	a1,a1,a5
    4340:	4c4000ef          	jal	ra,4804 <__udivdi3>
    4344:	039c0733          	mul	a4,s8,s9
    4348:	01fd9693          	slli	a3,s11,0x1f
    434c:	001d5793          	srli	a5,s10,0x1
    4350:	00f6e7b3          	or	a5,a3,a5
    4354:	34a4a423          	sw	a0,840(s1)
    4358:	001dd593          	srli	a1,s11,0x1
    435c:	000d0613          	mv	a2,s10
    4360:	000d8693          	mv	a3,s11
    4364:	039c3c33          	mulhu	s8,s8,s9
    4368:	00f70533          	add	a0,a4,a5
    436c:	00e53733          	sltu	a4,a0,a4
    4370:	00bc05b3          	add	a1,s8,a1
    4374:	00b705b3          	add	a1,a4,a1
    4378:	48c000ef          	jal	ra,4804 <__udivdi3>
    437c:	00000793          	li	a5,0
    4380:	00000813          	li	a6,0
    4384:	34a4a623          	sw	a0,844(s1)
    4388:	3764a423          	sw	s6,872(s1)
    438c:	3774a623          	sw	s7,876(s1)
    4390:	36f4a823          	sw	a5,880(s1)
    4394:	3704aa23          	sw	a6,884(s1)
    4398:	3604a223          	sw	zero,868(s1)
    439c:	014486b3          	add	a3,s1,s4
    43a0:	0b86a603          	lw	a2,184(a3)
    43a4:	0c46a783          	lw	a5,196(a3)
    43a8:	0c86a703          	lw	a4,200(a3)
    43ac:	0cc6a503          	lw	a0,204(a3)
    43b0:	00f607b3          	add	a5,a2,a5
    43b4:	00e78733          	add	a4,a5,a4
    43b8:	00f735b3          	sltu	a1,a4,a5
    43bc:	00c7b633          	sltu	a2,a5,a2
    43c0:	00a708b3          	add	a7,a4,a0
    43c4:	00c58633          	add	a2,a1,a2
    43c8:	00e8b733          	sltu	a4,a7,a4
    43cc:	00c70733          	add	a4,a4,a2
    43d0:	0d86a583          	lw	a1,216(a3)
    43d4:	00100813          	li	a6,1
    43d8:	00071463          	bnez	a4,43e0 <service_frame+0x480>
    43dc:	0115b833          	sltu	a6,a1,a7
    43e0:	01448633          	add	a2,s1,s4
    43e4:	10062703          	lw	a4,256(a2)
    43e8:	10c62e03          	lw	t3,268(a2)
    43ec:	10862303          	lw	t1,264(a2)
    43f0:	11062883          	lw	a7,272(a2)
    43f4:	01c70733          	add	a4,a4,t3
    43f8:	00f5b7b3          	sltu	a5,a1,a5
    43fc:	00670733          	add	a4,a4,t1
    4400:	0d06ae23          	sw	a6,220(a3)
    4404:	0ef62023          	sw	a5,224(a2)
    4408:	01170733          	add	a4,a4,a7
    440c:	00155693          	srli	a3,a0,0x1
    4410:	00e6f663          	bgeu	a3,a4,441c <service_frame+0x4bc>
    4414:	0027e793          	ori	a5,a5,2
    4418:	0ef62023          	sw	a5,224(a2)
    441c:	00a5fa63          	bgeu	a1,a0,4430 <service_frame+0x4d0>
    4420:	01448733          	add	a4,s1,s4
    4424:	0e072783          	lw	a5,224(a4)
    4428:	0047e793          	ori	a5,a5,4
    442c:	0ef72023          	sw	a5,224(a4)
    4430:	0155fa63          	bgeu	a1,s5,4444 <service_frame+0x4e4>
    4434:	01448733          	add	a4,s1,s4
    4438:	0e072783          	lw	a5,224(a4)
    443c:	0087e793          	ori	a5,a5,8
    4440:	0ef72023          	sw	a5,224(a4)
    4444:	fff90613          	addi	a2,s2,-1
    4448:	7ff67613          	andi	a2,a2,2047
    444c:	00861613          	slli	a2,a2,0x8
    4450:	00a00537          	lui	a0,0xa00
    4454:	41360633          	sub	a2,a2,s3
    4458:	04050713          	addi	a4,a0,64 # a00040 <__freertos_irq_stack_top+0x9e7520>
    445c:	00098793          	mv	a5,s3
    4460:	10098593          	addi	a1,s3,256
    4464:	00e60633          	add	a2,a2,a4
    4468:	0007a683          	lw	a3,0(a5)
    446c:	00f60733          	add	a4,a2,a5
    4470:	00478793          	addi	a5,a5,4
    4474:	00d72023          	sw	a3,0(a4)
    4478:	fef598e3          	bne	a1,a5,4468 <service_frame+0x508>
    447c:	0330000f          	fence	rw,rw
    4480:	01448a33          	add	s4,s1,s4
    4484:	0a0a2783          	lw	a5,160(s4)
    4488:	00f52623          	sw	a5,12(a0)
    448c:	00042a23          	sw	zero,20(s0)
    4490:	00042c23          	sw	zero,24(s0)
    4494:	c21ff06f          	j	40b4 <service_frame+0x154>
    4498:	03872783          	lw	a5,56(a4)
    449c:	40d787b3          	sub	a5,a5,a3
    44a0:	b807c8e3          	bltz	a5,4030 <service_frame+0xd0>
    44a4:	0ff0000f          	fence
    44a8:	08472783          	lw	a5,132(a4)
    44ac:	08072703          	lw	a4,128(a4)
    44b0:	1a079c63          	bnez	a5,4668 <service_frame+0x708>
    44b4:	02442783          	lw	a5,36(s0)
    44b8:	01042903          	lw	s2,16(s0)
    44bc:	32079c63          	bnez	a5,47f4 <service_frame+0x894>
    44c0:	f8b0c7b7          	lui	a5,0xf8b0c
    44c4:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af34d8>
    44c8:	00842503          	lw	a0,8(s0)
    44cc:	01048593          	addi	a1,s1,16
    44d0:	02f42023          	sw	a5,32(s0)
    44d4:	bacff0ef          	jal	ra,3880 <platform_snapshot>
    44d8:	02042a83          	lw	s5,32(s0)
    44dc:	01c42a03          	lw	s4,28(s0)
    44e0:	00891993          	slli	s3,s2,0x8
    44e4:	013487b3          	add	a5,s1,s3
    44e8:	414a8933          	sub	s2,s5,s4
    44ec:	0a048513          	addi	a0,s1,160
    44f0:	05898693          	addi	a3,s3,88
    44f4:	0d27a623          	sw	s2,204(a5)
    44f8:	2b048613          	addi	a2,s1,688
    44fc:	02048793          	addi	a5,s1,32
    4500:	00d506b3          	add	a3,a0,a3
    4504:	0007a703          	lw	a4,0(a5)
    4508:	00062583          	lw	a1,0(a2)
    450c:	00478793          	addi	a5,a5,4
    4510:	00460613          	addi	a2,a2,4
    4514:	40b70733          	sub	a4,a4,a1
    4518:	00e6a023          	sw	a4,0(a3)
    451c:	00468693          	addi	a3,a3,4
    4520:	fef512e3          	bne	a0,a5,4504 <service_frame+0x5a4>
    4524:	013487b3          	add	a5,s1,s3
    4528:	0b47ab03          	lw	s6,180(a5)
    452c:	0d47ab83          	lw	s7,212(a5)
    4530:	000b0613          	mv	a2,s6
    4534:	120b0663          	beqz	s6,4660 <service_frame+0x700>
    4538:	00891793          	slli	a5,s2,0x8
    453c:	00c78533          	add	a0,a5,a2
    4540:	00f537b3          	sltu	a5,a0,a5
    4544:	01895713          	srli	a4,s2,0x18
    4548:	00153593          	seqz	a1,a0
    454c:	00e787b3          	add	a5,a5,a4
    4550:	00000693          	li	a3,0
    4554:	fff50513          	addi	a0,a0,-1
    4558:	40b785b3          	sub	a1,a5,a1
    455c:	2a8000ef          	jal	ra,4804 <__udivdi3>
    4560:	00058463          	beqz	a1,4568 <service_frame+0x608>
    4564:	fff00513          	li	a0,-1
    4568:	3304a683          	lw	a3,816(s1)
    456c:	0c068e63          	beqz	a3,4648 <service_frame+0x6e8>
    4570:	3344a603          	lw	a2,820(s1)
    4574:	fff00813          	li	a6,-1
    4578:	00361593          	slli	a1,a2,0x3
    457c:	40c58733          	sub	a4,a1,a2
    4580:	00a707b3          	add	a5,a4,a0
    4584:	00e5b5b3          	sltu	a1,a1,a4
    4588:	01d65613          	srli	a2,a2,0x1d
    458c:	00e7b733          	sltu	a4,a5,a4
    4590:	40b60633          	sub	a2,a2,a1
    4594:	00c70733          	add	a4,a4,a2
    4598:	01d71713          	slli	a4,a4,0x1d
    459c:	0037d793          	srli	a5,a5,0x3
    45a0:	00f767b3          	or	a5,a4,a5
    45a4:	32f4aa23          	sw	a5,820(s1)
    45a8:	050b8663          	beq	s7,a6,45f4 <service_frame+0x694>
    45ac:	33c4a783          	lw	a5,828(s1)
    45b0:	00379613          	slli	a2,a5,0x3
    45b4:	40f60733          	sub	a4,a2,a5
    45b8:	00e63633          	sltu	a2,a2,a4
    45bc:	01d7d793          	srli	a5,a5,0x1d
    45c0:	40c78633          	sub	a2,a5,a2
    45c4:	1f2bfc63          	bgeu	s7,s2,47bc <service_frame+0x85c>
    45c8:	41790933          	sub	s2,s2,s7
    45cc:	00e90733          	add	a4,s2,a4
    45d0:	3404a583          	lw	a1,832(s1)
    45d4:	012737b3          	sltu	a5,a4,s2
    45d8:	00c787b3          	add	a5,a5,a2
    45dc:	01d79793          	slli	a5,a5,0x1d
    45e0:	00375713          	srli	a4,a4,0x3
    45e4:	00e7e733          	or	a4,a5,a4
    45e8:	00158793          	addi	a5,a1,1
    45ec:	32e4ae23          	sw	a4,828(s1)
    45f0:	34f4a023          	sw	a5,832(s1)
    45f4:	fff00793          	li	a5,-1
    45f8:	04f69e63          	bne	a3,a5,4654 <service_frame+0x6f4>
    45fc:	01042683          	lw	a3,16(s0)
    4600:	00042703          	lw	a4,0(s0)
    4604:	00369793          	slli	a5,a3,0x3
    4608:	00f486b3          	add	a3,s1,a5
    460c:	0046a583          	lw	a1,4(a3)
    4610:	0006a603          	lw	a2,0(a3)
    4614:	08058a63          	beqz	a1,46a8 <service_frame+0x748>
    4618:	03872583          	lw	a1,56(a4)
    461c:	40c585b3          	sub	a1,a1,a2
    4620:	0205c063          	bltz	a1,4640 <service_frame+0x6e0>
    4624:	0ff0000f          	fence
    4628:	08472583          	lw	a1,132(a4)
    462c:	08072703          	lw	a4,128(a4)
    4630:	04058e63          	beqz	a1,468c <service_frame+0x72c>
    4634:	40e60633          	sub	a2,a2,a4
    4638:	04064a63          	bltz	a2,468c <service_frame+0x72c>
    463c:	0006a223          	sw	zero,4(a3)
    4640:	00a00513          	li	a0,10
    4644:	8f9ff0ef          	jal	ra,3f3c <stop>
    4648:	32a4aa23          	sw	a0,820(s1)
    464c:	3204ac23          	sw	zero,824(s1)
    4650:	3204ae23          	sw	zero,828(s1)
    4654:	00168693          	addi	a3,a3,1
    4658:	32d4a823          	sw	a3,816(s1)
    465c:	fa1ff06f          	j	45fc <service_frame+0x69c>
    4660:	00100613          	li	a2,1
    4664:	ed5ff06f          	j	4538 <service_frame+0x5d8>
    4668:	40e686b3          	sub	a3,a3,a4
    466c:	e406c4e3          	bltz	a3,44b4 <service_frame+0x554>
    4670:	00900513          	li	a0,9
    4674:	8c9ff0ef          	jal	ra,3f3c <stop>
    4678:	00100793          	li	a5,1
    467c:	36f4a023          	sw	a5,864(s1)
    4680:	3764a423          	sw	s6,872(s1)
    4684:	3774a623          	sw	s7,876(s1)
    4688:	d15ff06f          	j	439c <service_frame+0x43c>
    468c:	01042683          	lw	a3,16(s0)
    4690:	00f487b3          	add	a5,s1,a5
    4694:	01348733          	add	a4,s1,s3
    4698:	0b472b03          	lw	s6,180(a4)
    469c:	00042703          	lw	a4,0(s0)
    46a0:	0007a223          	sw	zero,4(a5)
    46a4:	00369793          	slli	a5,a3,0x3
    46a8:	00100693          	li	a3,1
    46ac:	02d42223          	sw	a3,36(s0)
    46b0:	03642423          	sw	s6,40(s0)
    46b4:	91dff06f          	j	3fd0 <service_frame+0x70>
    46b8:	b2079ae3          	bnez	a5,41ec <service_frame+0x28c>
    46bc:	b49ff06f          	j	4204 <service_frame+0x2a4>
    46c0:	088aa703          	lw	a4,136(s5)
    46c4:	00800793          	li	a5,8
    46c8:	b2f70ee3          	beq	a4,a5,4204 <service_frame+0x2a4>
    46cc:	014987b3          	add	a5,s3,s4
    46d0:	00479793          	slli	a5,a5,0x4
    46d4:	00f487b3          	add	a5,s1,a5
    46d8:	3a67c703          	lbu	a4,934(a5)
    46dc:	00e03733          	snez	a4,a4
    46e0:	00570713          	addi	a4,a4,5
    46e4:	00eaa823          	sw	a4,16(s5)
    46e8:	3787a703          	lw	a4,888(a5)
    46ec:	00eaac23          	sw	a4,24(s5)
    46f0:	3847a703          	lw	a4,900(a5)
    46f4:	02eaa423          	sw	a4,40(s5)
    46f8:	37c7a703          	lw	a4,892(a5)
    46fc:	04eaa823          	sw	a4,80(s5)
    4700:	3807a703          	lw	a4,896(a5)
    4704:	04eaaa23          	sw	a4,84(s5)
    4708:	3a47d703          	lhu	a4,932(a5)
    470c:	02eaa623          	sw	a4,44(s5)
    4710:	3887a703          	lw	a4,904(a5)
    4714:	08eaa623          	sw	a4,140(s5)
    4718:	38c7a703          	lw	a4,908(a5)
    471c:	08eaa823          	sw	a4,144(s5)
    4720:	3907a703          	lw	a4,912(a5)
    4724:	08eaaa23          	sw	a4,148(s5)
    4728:	3947a703          	lw	a4,916(a5)
    472c:	08eaac23          	sw	a4,152(s5)
    4730:	3987a703          	lw	a4,920(a5)
    4734:	08eaae23          	sw	a4,156(s5)
    4738:	39c7a703          	lw	a4,924(a5)
    473c:	0aeaa023          	sw	a4,160(s5)
    4740:	3a07a703          	lw	a4,928(a5)
    4744:	0aeaa223          	sw	a4,164(s5)
    4748:	3a77c783          	lbu	a5,935(a5)
    474c:	0cfaa623          	sw	a5,204(s5)
    4750:	0ff0000f          	fence
    4754:	00100713          	li	a4,1
    4758:	02eaa823          	sw	a4,48(s5)
    475c:	0ff0000f          	fence
    4760:	034aa783          	lw	a5,52(s5)
    4764:	01648b33          	add	s6,s1,s6
    4768:	03042583          	lw	a1,48(s0)
    476c:	00f12423          	sw	a5,8(sp)
    4770:	00fb2023          	sw	a5,0(s6)
    4774:	00eb2223          	sw	a4,4(s6)
    4778:	f8b0c637          	lui	a2,0xf8b0c
    477c:	ff862683          	lw	a3,-8(a2) # f8b0bff8 <__freertos_irq_stack_top+0xf8af34d8>
    4780:	02c42783          	lw	a5,44(s0)
    4784:	00859513          	slli	a0,a1,0x8
    4788:	00a484b3          	add	s1,s1,a0
    478c:	417686b3          	sub	a3,a3,s7
    4790:	0cd4a423          	sw	a3,200(s1)
    4794:	00178793          	addi	a5,a5,1
    4798:	02f42623          	sw	a5,44(s0)
    479c:	0af4a023          	sw	a5,160(s1)
    47a0:	00b42823          	sw	a1,16(s0)
    47a4:	00e42a23          	sw	a4,20(s0)
    47a8:	02042a23          	sw	zero,52(s0)
    47ac:	02042223          	sw	zero,36(s0)
    47b0:	ff862783          	lw	a5,-8(a2)
    47b4:	00f42e23          	sw	a5,28(s0)
    47b8:	879ff06f          	j	4030 <service_frame+0xd0>
    47bc:	415b87b3          	sub	a5,s7,s5
    47c0:	014787b3          	add	a5,a5,s4
    47c4:	00e78733          	add	a4,a5,a4
    47c8:	00f737b3          	sltu	a5,a4,a5
    47cc:	00c787b3          	add	a5,a5,a2
    47d0:	01d79793          	slli	a5,a5,0x1d
    47d4:	00375713          	srli	a4,a4,0x3
    47d8:	00e7e733          	or	a4,a5,a4
    47dc:	32e4ae23          	sw	a4,828(s1)
    47e0:	e15ff06f          	j	45f4 <service_frame+0x694>
    47e4:	00f00513          	li	a0,15
    47e8:	f54ff0ef          	jal	ra,3f3c <stop>
    47ec:	00c00513          	li	a0,12
    47f0:	f4cff0ef          	jal	ra,3f3c <stop>
    47f4:	00042703          	lw	a4,0(s0)
    47f8:	00891993          	slli	s3,s2,0x8
    47fc:	00391793          	slli	a5,s2,0x3
    4800:	fd0ff06f          	j	3fd0 <service_frame+0x70>

00004804 <__udivdi3>:
    4804:	00060813          	mv	a6,a2
    4808:	00050893          	mv	a7,a0
    480c:	00058713          	mv	a4,a1
    4810:	0e069263          	bnez	a3,48f4 <__udivdi3+0xf0>
    4814:	14c5f263          	bgeu	a1,a2,4958 <__udivdi3+0x154>
    4818:	000107b7          	lui	a5,0x10
    481c:	20f66263          	bltu	a2,a5,4a20 <__udivdi3+0x21c>
    4820:	010007b7          	lui	a5,0x1000
    4824:	00f637b3          	sltu	a5,a2,a5
    4828:	40f007b3          	neg	a5,a5
    482c:	ff87f793          	andi	a5,a5,-8
    4830:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe74f8>
    4834:	00f65333          	srl	t1,a2,a5
    4838:	00001697          	auipc	a3,0x1
    483c:	d9468693          	addi	a3,a3,-620 # 55cc <__clz_tab>
    4840:	006686b3          	add	a3,a3,t1
    4844:	0006c683          	lbu	a3,0(a3)
    4848:	02000313          	li	t1,32
    484c:	00f687b3          	add	a5,a3,a5
    4850:	40f306b3          	sub	a3,t1,a5
    4854:	00f30c63          	beq	t1,a5,486c <__udivdi3+0x68>
    4858:	00d59733          	sll	a4,a1,a3
    485c:	00f557b3          	srl	a5,a0,a5
    4860:	00d61833          	sll	a6,a2,a3
    4864:	00e7e733          	or	a4,a5,a4
    4868:	00d518b3          	sll	a7,a0,a3
    486c:	01085613          	srli	a2,a6,0x10
    4870:	02c75533          	divu	a0,a4,a2
    4874:	01081693          	slli	a3,a6,0x10
    4878:	0106d693          	srli	a3,a3,0x10
    487c:	0108d793          	srli	a5,a7,0x10
    4880:	02c77733          	remu	a4,a4,a2
    4884:	02a685b3          	mul	a1,a3,a0
    4888:	01071713          	slli	a4,a4,0x10
    488c:	00e7e7b3          	or	a5,a5,a4
    4890:	00b7fc63          	bgeu	a5,a1,48a8 <__udivdi3+0xa4>
    4894:	00f807b3          	add	a5,a6,a5
    4898:	fff50713          	addi	a4,a0,-1
    489c:	0107e463          	bltu	a5,a6,48a4 <__udivdi3+0xa0>
    48a0:	40b7e263          	bltu	a5,a1,4ca4 <engine.c.abacf3a2+0x19d>
    48a4:	00070513          	mv	a0,a4
    48a8:	40b787b3          	sub	a5,a5,a1
    48ac:	02c7d733          	divu	a4,a5,a2
    48b0:	01089893          	slli	a7,a7,0x10
    48b4:	0108d893          	srli	a7,a7,0x10
    48b8:	02c7f7b3          	remu	a5,a5,a2
    48bc:	02e686b3          	mul	a3,a3,a4
    48c0:	01079793          	slli	a5,a5,0x10
    48c4:	00f8e8b3          	or	a7,a7,a5
    48c8:	00d8fe63          	bgeu	a7,a3,48e4 <__udivdi3+0xe0>
    48cc:	011808b3          	add	a7,a6,a7
    48d0:	fff70793          	addi	a5,a4,-1
    48d4:	0108e663          	bltu	a7,a6,48e0 <__udivdi3+0xdc>
    48d8:	ffe70713          	addi	a4,a4,-2
    48dc:	00d8e463          	bltu	a7,a3,48e4 <__udivdi3+0xe0>
    48e0:	00078713          	mv	a4,a5
    48e4:	01051513          	slli	a0,a0,0x10
    48e8:	00e56533          	or	a0,a0,a4
    48ec:	00000593          	li	a1,0
    48f0:	00008067          	ret
    48f4:	00d5f863          	bgeu	a1,a3,4904 <__udivdi3+0x100>
    48f8:	00000593          	li	a1,0
    48fc:	00000513          	li	a0,0
    4900:	00008067          	ret
    4904:	000107b7          	lui	a5,0x10
    4908:	1ef6ea63          	bltu	a3,a5,4afc <main.c.f9ff5064+0x49>
    490c:	010007b7          	lui	a5,0x1000
    4910:	00f6b7b3          	sltu	a5,a3,a5
    4914:	40f007b3          	neg	a5,a5
    4918:	ff87f793          	andi	a5,a5,-8
    491c:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe74f8>
    4920:	00f6d833          	srl	a6,a3,a5
    4924:	00001717          	auipc	a4,0x1
    4928:	ca870713          	addi	a4,a4,-856 # 55cc <__clz_tab>
    492c:	01070733          	add	a4,a4,a6
    4930:	00074703          	lbu	a4,0(a4)
    4934:	02000893          	li	a7,32
    4938:	00f70733          	add	a4,a4,a5
    493c:	40e88833          	sub	a6,a7,a4
    4940:	1ee89663          	bne	a7,a4,4b2c <engine.c.abacf3a2+0x25>
    4944:	32b6e463          	bltu	a3,a1,4c6c <engine.c.abacf3a2+0x165>
    4948:	00c53533          	sltu	a0,a0,a2
    494c:	00154513          	xori	a0,a0,1
    4950:	00000593          	li	a1,0
    4954:	00008067          	ret
    4958:	0c060c63          	beqz	a2,4a30 <__udivdi3+0x22c>
    495c:	000107b7          	lui	a5,0x10
    4960:	2ef67c63          	bgeu	a2,a5,4c58 <engine.c.abacf3a2+0x151>
    4964:	10063713          	sltiu	a4,a2,256
    4968:	00174713          	xori	a4,a4,1
    496c:	00371713          	slli	a4,a4,0x3
    4970:	00e656b3          	srl	a3,a2,a4
    4974:	00001797          	auipc	a5,0x1
    4978:	c5878793          	addi	a5,a5,-936 # 55cc <__clz_tab>
    497c:	00d787b3          	add	a5,a5,a3
    4980:	0007c783          	lbu	a5,0(a5)
    4984:	02000693          	li	a3,32
    4988:	00e787b3          	add	a5,a5,a4
    498c:	40f68eb3          	sub	t4,a3,a5
    4990:	0cf69463          	bne	a3,a5,4a58 <__udivdi3+0x254>
    4994:	40c587b3          	sub	a5,a1,a2
    4998:	01065693          	srli	a3,a2,0x10
    499c:	01061613          	slli	a2,a2,0x10
    49a0:	01065613          	srli	a2,a2,0x10
    49a4:	00100593          	li	a1,1
    49a8:	02d7d533          	divu	a0,a5,a3
    49ac:	0108d713          	srli	a4,a7,0x10
    49b0:	02d7f7b3          	remu	a5,a5,a3
    49b4:	02c50333          	mul	t1,a0,a2
    49b8:	01079793          	slli	a5,a5,0x10
    49bc:	00f767b3          	or	a5,a4,a5
    49c0:	0067fc63          	bgeu	a5,t1,49d8 <__udivdi3+0x1d4>
    49c4:	00f807b3          	add	a5,a6,a5
    49c8:	fff50713          	addi	a4,a0,-1
    49cc:	0107e463          	bltu	a5,a6,49d4 <__udivdi3+0x1d0>
    49d0:	2c67e463          	bltu	a5,t1,4c98 <engine.c.abacf3a2+0x191>
    49d4:	00070513          	mv	a0,a4
    49d8:	406787b3          	sub	a5,a5,t1
    49dc:	02d7d733          	divu	a4,a5,a3
    49e0:	01089893          	slli	a7,a7,0x10
    49e4:	0108d893          	srli	a7,a7,0x10
    49e8:	02d7f7b3          	remu	a5,a5,a3
    49ec:	02c70633          	mul	a2,a4,a2
    49f0:	01079793          	slli	a5,a5,0x10
    49f4:	00f8e8b3          	or	a7,a7,a5
    49f8:	00c8fe63          	bgeu	a7,a2,4a14 <__udivdi3+0x210>
    49fc:	011808b3          	add	a7,a6,a7
    4a00:	fff70793          	addi	a5,a4,-1
    4a04:	0108e663          	bltu	a7,a6,4a10 <__udivdi3+0x20c>
    4a08:	ffe70713          	addi	a4,a4,-2
    4a0c:	00c8e463          	bltu	a7,a2,4a14 <__udivdi3+0x210>
    4a10:	00078713          	mv	a4,a5
    4a14:	01051513          	slli	a0,a0,0x10
    4a18:	00e56533          	or	a0,a0,a4
    4a1c:	00008067          	ret
    4a20:	10063793          	sltiu	a5,a2,256
    4a24:	0017c793          	xori	a5,a5,1
    4a28:	00379793          	slli	a5,a5,0x3
    4a2c:	e09ff06f          	j	4834 <__udivdi3+0x30>
    4a30:	00000693          	li	a3,0
    4a34:	00001797          	auipc	a5,0x1
    4a38:	b9878793          	addi	a5,a5,-1128 # 55cc <__clz_tab>
    4a3c:	00d787b3          	add	a5,a5,a3
    4a40:	0007c783          	lbu	a5,0(a5)
    4a44:	00000713          	li	a4,0
    4a48:	02000693          	li	a3,32
    4a4c:	00e787b3          	add	a5,a5,a4
    4a50:	40f68eb3          	sub	t4,a3,a5
    4a54:	f4f680e3          	beq	a3,a5,4994 <__udivdi3+0x190>
    4a58:	01d61833          	sll	a6,a2,t4
    4a5c:	00f5d333          	srl	t1,a1,a5
    4a60:	01085693          	srli	a3,a6,0x10
    4a64:	02d35e33          	divu	t3,t1,a3
    4a68:	01081613          	slli	a2,a6,0x10
    4a6c:	01d595b3          	sll	a1,a1,t4
    4a70:	01065613          	srli	a2,a2,0x10
    4a74:	00f557b3          	srl	a5,a0,a5
    4a78:	00b7e7b3          	or	a5,a5,a1
    4a7c:	0107d713          	srli	a4,a5,0x10
    4a80:	01d518b3          	sll	a7,a0,t4
    4a84:	02d37333          	remu	t1,t1,a3
    4a88:	03c605b3          	mul	a1,a2,t3
    4a8c:	01031313          	slli	t1,t1,0x10
    4a90:	00676733          	or	a4,a4,t1
    4a94:	00b77e63          	bgeu	a4,a1,4ab0 <__udivdi3+0x2ac>
    4a98:	00e80733          	add	a4,a6,a4
    4a9c:	fffe0513          	addi	a0,t3,-1
    4aa0:	1f076463          	bltu	a4,a6,4c88 <engine.c.abacf3a2+0x181>
    4aa4:	1eb77263          	bgeu	a4,a1,4c88 <engine.c.abacf3a2+0x181>
    4aa8:	ffee0e13          	addi	t3,t3,-2
    4aac:	01070733          	add	a4,a4,a6
    4ab0:	40b70733          	sub	a4,a4,a1
    4ab4:	02d75533          	divu	a0,a4,a3
    4ab8:	01079793          	slli	a5,a5,0x10
    4abc:	0107d793          	srli	a5,a5,0x10
    4ac0:	02d77733          	remu	a4,a4,a3
    4ac4:	02a60333          	mul	t1,a2,a0
    4ac8:	01071713          	slli	a4,a4,0x10
    4acc:	00e7e7b3          	or	a5,a5,a4
    4ad0:	0067fe63          	bgeu	a5,t1,4aec <main.c.f9ff5064+0x39>
    4ad4:	00f807b3          	add	a5,a6,a5
    4ad8:	fff50713          	addi	a4,a0,-1
    4adc:	1907ee63          	bltu	a5,a6,4c78 <engine.c.abacf3a2+0x171>
    4ae0:	1867fc63          	bgeu	a5,t1,4c78 <engine.c.abacf3a2+0x171>
    4ae4:	ffe50513          	addi	a0,a0,-2
    4ae8:	010787b3          	add	a5,a5,a6
    4aec:	010e1593          	slli	a1,t3,0x10
    4af0:	406787b3          	sub	a5,a5,t1
    4af4:	00a5e5b3          	or	a1,a1,a0
    4af8:	eb1ff06f          	j	49a8 <__udivdi3+0x1a4>
    4afc:	1006b793          	sltiu	a5,a3,256
    4b00:	0017c793          	xori	a5,a5,1
    4b04:	00379793          	slli	a5,a5,0x3
    4b08:	00f6d833          	srl	a6,a3,a5
    4b0c:	00001717          	auipc	a4,0x1
    4b10:	ac070713          	addi	a4,a4,-1344 # 55cc <__clz_tab>
    4b14:	01070733          	add	a4,a4,a6
    4b18:	00074703          	lbu	a4,0(a4)
    4b1c:	02000893          	li	a7,32
    4b20:	00f70733          	add	a4,a4,a5
    4b24:	40e88833          	sub	a6,a7,a4
    4b28:	e0e88ee3          	beq	a7,a4,4944 <__udivdi3+0x140>
    4b2c:	00e65e33          	srl	t3,a2,a4
    4b30:	010696b3          	sll	a3,a3,a6
    4b34:	00de6e33          	or	t3,t3,a3
    4b38:	00e5d8b3          	srl	a7,a1,a4
    4b3c:	010e5e93          	srli	t4,t3,0x10
    4b40:	03d8d7b3          	divu	a5,a7,t4
    4b44:	010e1313          	slli	t1,t3,0x10
    4b48:	010595b3          	sll	a1,a1,a6
    4b4c:	01035313          	srli	t1,t1,0x10
    4b50:	00e55733          	srl	a4,a0,a4
    4b54:	00b76733          	or	a4,a4,a1
    4b58:	01075693          	srli	a3,a4,0x10
    4b5c:	01061633          	sll	a2,a2,a6
    4b60:	03d8f8b3          	remu	a7,a7,t4
    4b64:	02f305b3          	mul	a1,t1,a5
    4b68:	01089893          	slli	a7,a7,0x10
    4b6c:	0116e6b3          	or	a3,a3,a7
    4b70:	00b6fe63          	bgeu	a3,a1,4b8c <engine.c.abacf3a2+0x85>
    4b74:	00de06b3          	add	a3,t3,a3
    4b78:	fff78893          	addi	a7,a5,-1
    4b7c:	11c6ea63          	bltu	a3,t3,4c90 <engine.c.abacf3a2+0x189>
    4b80:	10b6f863          	bgeu	a3,a1,4c90 <engine.c.abacf3a2+0x189>
    4b84:	ffe78793          	addi	a5,a5,-2
    4b88:	01c686b3          	add	a3,a3,t3
    4b8c:	40b686b3          	sub	a3,a3,a1
    4b90:	03d6d5b3          	divu	a1,a3,t4
    4b94:	01071713          	slli	a4,a4,0x10
    4b98:	01075713          	srli	a4,a4,0x10
    4b9c:	03d6f6b3          	remu	a3,a3,t4
    4ba0:	02b308b3          	mul	a7,t1,a1
    4ba4:	01069693          	slli	a3,a3,0x10
    4ba8:	00d76733          	or	a4,a4,a3
    4bac:	01177e63          	bgeu	a4,a7,4bc8 <engine.c.abacf3a2+0xc1>
    4bb0:	00ee0733          	add	a4,t3,a4
    4bb4:	fff58693          	addi	a3,a1,-1
    4bb8:	0dc76463          	bltu	a4,t3,4c80 <engine.c.abacf3a2+0x179>
    4bbc:	0d177263          	bgeu	a4,a7,4c80 <engine.c.abacf3a2+0x179>
    4bc0:	ffe58593          	addi	a1,a1,-2
    4bc4:	01c70733          	add	a4,a4,t3
    4bc8:	01079793          	slli	a5,a5,0x10
    4bcc:	00010eb7          	lui	t4,0x10
    4bd0:	00b7e7b3          	or	a5,a5,a1
    4bd4:	fffe8693          	addi	a3,t4,-1 # ffff <game_runtime.c.8deeb232+0x7bb0>
    4bd8:	00d7f5b3          	and	a1,a5,a3
    4bdc:	0107d313          	srli	t1,a5,0x10
    4be0:	00d676b3          	and	a3,a2,a3
    4be4:	01065613          	srli	a2,a2,0x10
    4be8:	02d58e33          	mul	t3,a1,a3
    4bec:	41170733          	sub	a4,a4,a7
    4bf0:	02d306b3          	mul	a3,t1,a3
    4bf4:	010e5893          	srli	a7,t3,0x10
    4bf8:	02c585b3          	mul	a1,a1,a2
    4bfc:	00d585b3          	add	a1,a1,a3
    4c00:	00b885b3          	add	a1,a7,a1
    4c04:	02c30333          	mul	t1,t1,a2
    4c08:	00d5f463          	bgeu	a1,a3,4c10 <engine.c.abacf3a2+0x109>
    4c0c:	01d30333          	add	t1,t1,t4
    4c10:	0105d693          	srli	a3,a1,0x10
    4c14:	006686b3          	add	a3,a3,t1
    4c18:	02d76a63          	bltu	a4,a3,4c4c <engine.c.abacf3a2+0x145>
    4c1c:	00d70863          	beq	a4,a3,4c2c <engine.c.abacf3a2+0x125>
    4c20:	00078513          	mv	a0,a5
    4c24:	00000593          	li	a1,0
    4c28:	00008067          	ret
    4c2c:	000106b7          	lui	a3,0x10
    4c30:	fff68693          	addi	a3,a3,-1 # ffff <game_runtime.c.8deeb232+0x7bb0>
    4c34:	00d5f733          	and	a4,a1,a3
    4c38:	01071713          	slli	a4,a4,0x10
    4c3c:	00de7e33          	and	t3,t3,a3
    4c40:	01051533          	sll	a0,a0,a6
    4c44:	01c70733          	add	a4,a4,t3
    4c48:	fce57ce3          	bgeu	a0,a4,4c20 <engine.c.abacf3a2+0x119>
    4c4c:	fff78513          	addi	a0,a5,-1
    4c50:	00000593          	li	a1,0
    4c54:	00008067          	ret
    4c58:	010007b7          	lui	a5,0x1000
    4c5c:	04f67a63          	bgeu	a2,a5,4cb0 <engine.c.abacf3a2+0x1a9>
    4c60:	01065693          	srli	a3,a2,0x10
    4c64:	01000713          	li	a4,16
    4c68:	d0dff06f          	j	4974 <__udivdi3+0x170>
    4c6c:	00000593          	li	a1,0
    4c70:	00100513          	li	a0,1
    4c74:	00008067          	ret
    4c78:	00070513          	mv	a0,a4
    4c7c:	e71ff06f          	j	4aec <main.c.f9ff5064+0x39>
    4c80:	00068593          	mv	a1,a3
    4c84:	f45ff06f          	j	4bc8 <engine.c.abacf3a2+0xc1>
    4c88:	00050e13          	mv	t3,a0
    4c8c:	e25ff06f          	j	4ab0 <__udivdi3+0x2ac>
    4c90:	00088793          	mv	a5,a7
    4c94:	ef9ff06f          	j	4b8c <engine.c.abacf3a2+0x85>
    4c98:	ffe50513          	addi	a0,a0,-2
    4c9c:	010787b3          	add	a5,a5,a6
    4ca0:	d39ff06f          	j	49d8 <__udivdi3+0x1d4>
    4ca4:	ffe50513          	addi	a0,a0,-2
    4ca8:	010787b3          	add	a5,a5,a6
    4cac:	bfdff06f          	j	48a8 <__udivdi3+0xa4>
    4cb0:	01865693          	srli	a3,a2,0x18
    4cb4:	01800713          	li	a4,24
    4cb8:	cbdff06f          	j	4974 <__udivdi3+0x170>

00004cbc <__umoddi3>:
    4cbc:	00060813          	mv	a6,a2
    4cc0:	00050893          	mv	a7,a0
    4cc4:	00058313          	mv	t1,a1
    4cc8:	00058713          	mv	a4,a1
    4ccc:	0c069a63          	bnez	a3,4da0 <__umoddi3+0xe4>
    4cd0:	12c5fe63          	bgeu	a1,a2,4e0c <__umoddi3+0x150>
    4cd4:	000107b7          	lui	a5,0x10
    4cd8:	1ef66063          	bltu	a2,a5,4eb8 <__umoddi3+0x1fc>
    4cdc:	010007b7          	lui	a5,0x1000
    4ce0:	00f637b3          	sltu	a5,a2,a5
    4ce4:	40f007b3          	neg	a5,a5
    4ce8:	ff87f793          	andi	a5,a5,-8
    4cec:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe74f8>
    4cf0:	00f65333          	srl	t1,a2,a5
    4cf4:	00001697          	auipc	a3,0x1
    4cf8:	8d868693          	addi	a3,a3,-1832 # 55cc <__clz_tab>
    4cfc:	006686b3          	add	a3,a3,t1
    4d00:	0006c683          	lbu	a3,0(a3)
    4d04:	02000313          	li	t1,32
    4d08:	00f687b3          	add	a5,a3,a5
    4d0c:	40f306b3          	sub	a3,t1,a5
    4d10:	00f30c63          	beq	t1,a5,4d28 <__umoddi3+0x6c>
    4d14:	00d59733          	sll	a4,a1,a3
    4d18:	00f557b3          	srl	a5,a0,a5
    4d1c:	00d61833          	sll	a6,a2,a3
    4d20:	00e7e733          	or	a4,a5,a4
    4d24:	00d518b3          	sll	a7,a0,a3
    4d28:	01085593          	srli	a1,a6,0x10
    4d2c:	02b75633          	divu	a2,a4,a1
    4d30:	01081313          	slli	t1,a6,0x10
    4d34:	01035313          	srli	t1,t1,0x10
    4d38:	0108d793          	srli	a5,a7,0x10
    4d3c:	02b77733          	remu	a4,a4,a1
    4d40:	02660633          	mul	a2,a2,t1
    4d44:	01071713          	slli	a4,a4,0x10
    4d48:	00e7e7b3          	or	a5,a5,a4
    4d4c:	00c7f863          	bgeu	a5,a2,4d5c <__umoddi3+0xa0>
    4d50:	00f807b3          	add	a5,a6,a5
    4d54:	0107e463          	bltu	a5,a6,4d5c <__umoddi3+0xa0>
    4d58:	3cc7e463          	bltu	a5,a2,5120 <display.c.d42167d6+0x24a>
    4d5c:	40c787b3          	sub	a5,a5,a2
    4d60:	02b7d733          	divu	a4,a5,a1
    4d64:	01089513          	slli	a0,a7,0x10
    4d68:	01055513          	srli	a0,a0,0x10
    4d6c:	02b7f7b3          	remu	a5,a5,a1
    4d70:	02670733          	mul	a4,a4,t1
    4d74:	01079793          	slli	a5,a5,0x10
    4d78:	00f56533          	or	a0,a0,a5
    4d7c:	00e57a63          	bgeu	a0,a4,4d90 <__umoddi3+0xd4>
    4d80:	00a80533          	add	a0,a6,a0
    4d84:	01056663          	bltu	a0,a6,4d90 <__umoddi3+0xd4>
    4d88:	00e57463          	bgeu	a0,a4,4d90 <__umoddi3+0xd4>
    4d8c:	01050533          	add	a0,a0,a6
    4d90:	40e50533          	sub	a0,a0,a4
    4d94:	00d55533          	srl	a0,a0,a3
    4d98:	00000593          	li	a1,0
    4d9c:	00008067          	ret
    4da0:	00d5f463          	bgeu	a1,a3,4da8 <__umoddi3+0xec>
    4da4:	00008067          	ret
    4da8:	000107b7          	lui	a5,0x10
    4dac:	1cf6e863          	bltu	a3,a5,4f7c <display.c.d42167d6+0xa6>
    4db0:	010007b7          	lui	a5,0x1000
    4db4:	00f6b7b3          	sltu	a5,a3,a5
    4db8:	40f007b3          	neg	a5,a5
    4dbc:	ff87f793          	andi	a5,a5,-8
    4dc0:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe74f8>
    4dc4:	00f6d833          	srl	a6,a3,a5
    4dc8:	00001717          	auipc	a4,0x1
    4dcc:	80470713          	addi	a4,a4,-2044 # 55cc <__clz_tab>
    4dd0:	01070733          	add	a4,a4,a6
    4dd4:	00074703          	lbu	a4,0(a4)
    4dd8:	02000e13          	li	t3,32
    4ddc:	00f70733          	add	a4,a4,a5
    4de0:	40ee0833          	sub	a6,t3,a4
    4de4:	1cee1463          	bne	t3,a4,4fac <display.c.d42167d6+0xd6>
    4de8:	00b6e463          	bltu	a3,a1,4df0 <__umoddi3+0x134>
    4dec:	00c56a63          	bltu	a0,a2,4e00 <__umoddi3+0x144>
    4df0:	40c508b3          	sub	a7,a0,a2
    4df4:	40d586b3          	sub	a3,a1,a3
    4df8:	01153333          	sltu	t1,a0,a7
    4dfc:	40668333          	sub	t1,a3,t1
    4e00:	00088513          	mv	a0,a7
    4e04:	00030593          	mv	a1,t1
    4e08:	00008067          	ret
    4e0c:	0a060e63          	beqz	a2,4ec8 <__umoddi3+0x20c>
    4e10:	000107b7          	lui	a5,0x10
    4e14:	2ef67463          	bgeu	a2,a5,50fc <display.c.d42167d6+0x226>
    4e18:	10063713          	sltiu	a4,a2,256
    4e1c:	00174713          	xori	a4,a4,1
    4e20:	00371713          	slli	a4,a4,0x3
    4e24:	00e656b3          	srl	a3,a2,a4
    4e28:	00000797          	auipc	a5,0x0
    4e2c:	7a478793          	addi	a5,a5,1956 # 55cc <__clz_tab>
    4e30:	00d787b3          	add	a5,a5,a3
    4e34:	0007c783          	lbu	a5,0(a5)
    4e38:	02000313          	li	t1,32
    4e3c:	00e787b3          	add	a5,a5,a4
    4e40:	40f306b3          	sub	a3,t1,a5
    4e44:	0af31663          	bne	t1,a5,4ef0 <display.c.d42167d6+0x1a>
    4e48:	40c58733          	sub	a4,a1,a2
    4e4c:	01065313          	srli	t1,a2,0x10
    4e50:	01061613          	slli	a2,a2,0x10
    4e54:	01065613          	srli	a2,a2,0x10
    4e58:	026755b3          	divu	a1,a4,t1
    4e5c:	0108d793          	srli	a5,a7,0x10
    4e60:	02677733          	remu	a4,a4,t1
    4e64:	02c585b3          	mul	a1,a1,a2
    4e68:	01071713          	slli	a4,a4,0x10
    4e6c:	00e7e7b3          	or	a5,a5,a4
    4e70:	00b7fa63          	bgeu	a5,a1,4e84 <__umoddi3+0x1c8>
    4e74:	00f807b3          	add	a5,a6,a5
    4e78:	0107e663          	bltu	a5,a6,4e84 <__umoddi3+0x1c8>
    4e7c:	00b7f463          	bgeu	a5,a1,4e84 <__umoddi3+0x1c8>
    4e80:	010787b3          	add	a5,a5,a6
    4e84:	40b787b3          	sub	a5,a5,a1
    4e88:	0267d733          	divu	a4,a5,t1
    4e8c:	01089893          	slli	a7,a7,0x10
    4e90:	0108d893          	srli	a7,a7,0x10
    4e94:	0267f7b3          	remu	a5,a5,t1
    4e98:	02c70733          	mul	a4,a4,a2
    4e9c:	01079513          	slli	a0,a5,0x10
    4ea0:	00a8e533          	or	a0,a7,a0
    4ea4:	ece56ee3          	bltu	a0,a4,4d80 <__umoddi3+0xc4>
    4ea8:	40e50533          	sub	a0,a0,a4
    4eac:	00d55533          	srl	a0,a0,a3
    4eb0:	00000593          	li	a1,0
    4eb4:	00008067          	ret
    4eb8:	10063793          	sltiu	a5,a2,256
    4ebc:	0017c793          	xori	a5,a5,1
    4ec0:	00379793          	slli	a5,a5,0x3
    4ec4:	e2dff06f          	j	4cf0 <__umoddi3+0x34>
    4ec8:	00000693          	li	a3,0
    4ecc:	00000797          	auipc	a5,0x0
    4ed0:	70078793          	addi	a5,a5,1792 # 55cc <__clz_tab>
    4ed4:	00d787b3          	add	a5,a5,a3
    4ed8:	0007c783          	lbu	a5,0(a5)
    4edc:	00000713          	li	a4,0
    4ee0:	02000313          	li	t1,32
    4ee4:	00e787b3          	add	a5,a5,a4
    4ee8:	40f306b3          	sub	a3,t1,a5
    4eec:	f4f30ee3          	beq	t1,a5,4e48 <__umoddi3+0x18c>
    4ef0:	00d61833          	sll	a6,a2,a3
    4ef4:	00f5de33          	srl	t3,a1,a5
    4ef8:	01085313          	srli	t1,a6,0x10
    4efc:	026e5eb3          	divu	t4,t3,t1
    4f00:	01081613          	slli	a2,a6,0x10
    4f04:	00d595b3          	sll	a1,a1,a3
    4f08:	00f55733          	srl	a4,a0,a5
    4f0c:	01065613          	srli	a2,a2,0x10
    4f10:	00b76733          	or	a4,a4,a1
    4f14:	01075793          	srli	a5,a4,0x10
    4f18:	00d518b3          	sll	a7,a0,a3
    4f1c:	026e7e33          	remu	t3,t3,t1
    4f20:	02ce85b3          	mul	a1,t4,a2
    4f24:	010e1e13          	slli	t3,t3,0x10
    4f28:	01c7e7b3          	or	a5,a5,t3
    4f2c:	00b7fa63          	bgeu	a5,a1,4f40 <display.c.d42167d6+0x6a>
    4f30:	00f807b3          	add	a5,a6,a5
    4f34:	0107e663          	bltu	a5,a6,4f40 <display.c.d42167d6+0x6a>
    4f38:	00b7f463          	bgeu	a5,a1,4f40 <display.c.d42167d6+0x6a>
    4f3c:	010787b3          	add	a5,a5,a6
    4f40:	40b787b3          	sub	a5,a5,a1
    4f44:	0267d5b3          	divu	a1,a5,t1
    4f48:	01071713          	slli	a4,a4,0x10
    4f4c:	01075713          	srli	a4,a4,0x10
    4f50:	0267f7b3          	remu	a5,a5,t1
    4f54:	02c585b3          	mul	a1,a1,a2
    4f58:	01079793          	slli	a5,a5,0x10
    4f5c:	00f76733          	or	a4,a4,a5
    4f60:	00b77a63          	bgeu	a4,a1,4f74 <display.c.d42167d6+0x9e>
    4f64:	00e80733          	add	a4,a6,a4
    4f68:	01076663          	bltu	a4,a6,4f74 <display.c.d42167d6+0x9e>
    4f6c:	00b77463          	bgeu	a4,a1,4f74 <display.c.d42167d6+0x9e>
    4f70:	01070733          	add	a4,a4,a6
    4f74:	40b70733          	sub	a4,a4,a1
    4f78:	ee1ff06f          	j	4e58 <__umoddi3+0x19c>
    4f7c:	1006b793          	sltiu	a5,a3,256
    4f80:	0017c793          	xori	a5,a5,1
    4f84:	00379793          	slli	a5,a5,0x3
    4f88:	00f6d833          	srl	a6,a3,a5
    4f8c:	00000717          	auipc	a4,0x0
    4f90:	64070713          	addi	a4,a4,1600 # 55cc <__clz_tab>
    4f94:	01070733          	add	a4,a4,a6
    4f98:	00074703          	lbu	a4,0(a4)
    4f9c:	02000e13          	li	t3,32
    4fa0:	00f70733          	add	a4,a4,a5
    4fa4:	40ee0833          	sub	a6,t3,a4
    4fa8:	e4ee00e3          	beq	t3,a4,4de8 <__umoddi3+0x12c>
    4fac:	010696b3          	sll	a3,a3,a6
    4fb0:	00e658b3          	srl	a7,a2,a4
    4fb4:	00d8e8b3          	or	a7,a7,a3
    4fb8:	00e5de33          	srl	t3,a1,a4
    4fbc:	0108df13          	srli	t5,a7,0x10
    4fc0:	03ee57b3          	divu	a5,t3,t5
    4fc4:	01089e93          	slli	t4,a7,0x10
    4fc8:	010ede93          	srli	t4,t4,0x10
    4fcc:	00e556b3          	srl	a3,a0,a4
    4fd0:	01051333          	sll	t1,a0,a6
    4fd4:	010595b3          	sll	a1,a1,a6
    4fd8:	00b6e5b3          	or	a1,a3,a1
    4fdc:	0105d693          	srli	a3,a1,0x10
    4fe0:	01061633          	sll	a2,a2,a6
    4fe4:	03ee7e33          	remu	t3,t3,t5
    4fe8:	02fe8533          	mul	a0,t4,a5
    4fec:	010e1e13          	slli	t3,t3,0x10
    4ff0:	01c6e6b3          	or	a3,a3,t3
    4ff4:	00a6fe63          	bgeu	a3,a0,5010 <display.c.d42167d6+0x13a>
    4ff8:	00d886b3          	add	a3,a7,a3
    4ffc:	fff78e13          	addi	t3,a5,-1
    5000:	1116ec63          	bltu	a3,a7,5118 <display.c.d42167d6+0x242>
    5004:	10a6fa63          	bgeu	a3,a0,5118 <display.c.d42167d6+0x242>
    5008:	ffe78793          	addi	a5,a5,-2
    500c:	011686b3          	add	a3,a3,a7
    5010:	40a686b3          	sub	a3,a3,a0
    5014:	03e6d533          	divu	a0,a3,t5
    5018:	01059593          	slli	a1,a1,0x10
    501c:	0105d593          	srli	a1,a1,0x10
    5020:	03e6f6b3          	remu	a3,a3,t5
    5024:	02ae8eb3          	mul	t4,t4,a0
    5028:	01069693          	slli	a3,a3,0x10
    502c:	00d5e5b3          	or	a1,a1,a3
    5030:	01d5fe63          	bgeu	a1,t4,504c <display.c.d42167d6+0x176>
    5034:	00b885b3          	add	a1,a7,a1
    5038:	fff50693          	addi	a3,a0,-1
    503c:	0d15ea63          	bltu	a1,a7,5110 <display.c.d42167d6+0x23a>
    5040:	0dd5f863          	bgeu	a1,t4,5110 <display.c.d42167d6+0x23a>
    5044:	ffe50513          	addi	a0,a0,-2
    5048:	011585b3          	add	a1,a1,a7
    504c:	01079693          	slli	a3,a5,0x10
    5050:	000102b7          	lui	t0,0x10
    5054:	00a6e6b3          	or	a3,a3,a0
    5058:	fff28513          	addi	a0,t0,-1 # ffff <game_runtime.c.8deeb232+0x7bb0>
    505c:	00a6fe33          	and	t3,a3,a0
    5060:	01065f93          	srli	t6,a2,0x10
    5064:	0106d693          	srli	a3,a3,0x10
    5068:	00a67533          	and	a0,a2,a0
    506c:	02ae0f33          	mul	t5,t3,a0
    5070:	41d585b3          	sub	a1,a1,t4
    5074:	02a68533          	mul	a0,a3,a0
    5078:	010f5793          	srli	a5,t5,0x10
    507c:	03fe0e33          	mul	t3,t3,t6
    5080:	00ae0e33          	add	t3,t3,a0
    5084:	01c787b3          	add	a5,a5,t3
    5088:	03f686b3          	mul	a3,a3,t6
    508c:	00a7f463          	bgeu	a5,a0,5094 <display.c.d42167d6+0x1be>
    5090:	005686b3          	add	a3,a3,t0
    5094:	00010eb7          	lui	t4,0x10
    5098:	fffe8e93          	addi	t4,t4,-1 # ffff <game_runtime.c.8deeb232+0x7bb0>
    509c:	01d7f533          	and	a0,a5,t4
    50a0:	0107de13          	srli	t3,a5,0x10
    50a4:	01051513          	slli	a0,a0,0x10
    50a8:	01df7f33          	and	t5,t5,t4
    50ac:	00de07b3          	add	a5,t3,a3
    50b0:	01e50533          	add	a0,a0,t5
    50b4:	02f5e863          	bltu	a1,a5,50e4 <display.c.d42167d6+0x20e>
    50b8:	02f58463          	beq	a1,a5,50e0 <display.c.d42167d6+0x20a>
    50bc:	40a30533          	sub	a0,t1,a0
    50c0:	00a33333          	sltu	t1,t1,a0
    50c4:	40f585b3          	sub	a1,a1,a5
    50c8:	406585b3          	sub	a1,a1,t1
    50cc:	00e59733          	sll	a4,a1,a4
    50d0:	01055533          	srl	a0,a0,a6
    50d4:	00a76533          	or	a0,a4,a0
    50d8:	0105d5b3          	srl	a1,a1,a6
    50dc:	00008067          	ret
    50e0:	fca37ee3          	bgeu	t1,a0,50bc <display.c.d42167d6+0x1e6>
    50e4:	40c50633          	sub	a2,a0,a2
    50e8:	00c53533          	sltu	a0,a0,a2
    50ec:	011508b3          	add	a7,a0,a7
    50f0:	411787b3          	sub	a5,a5,a7
    50f4:	00060513          	mv	a0,a2
    50f8:	fc5ff06f          	j	50bc <display.c.d42167d6+0x1e6>
    50fc:	010007b7          	lui	a5,0x1000
    5100:	02f67463          	bgeu	a2,a5,5128 <display.c.d42167d6+0x252>
    5104:	01065693          	srli	a3,a2,0x10
    5108:	01000713          	li	a4,16
    510c:	d1dff06f          	j	4e28 <__umoddi3+0x16c>
    5110:	00068513          	mv	a0,a3
    5114:	f39ff06f          	j	504c <display.c.d42167d6+0x176>
    5118:	000e0793          	mv	a5,t3
    511c:	ef5ff06f          	j	5010 <display.c.d42167d6+0x13a>
    5120:	010787b3          	add	a5,a5,a6
    5124:	c39ff06f          	j	4d5c <__umoddi3+0xa0>
    5128:	01865693          	srli	a3,a2,0x18
    512c:	01800713          	li	a4,24
    5130:	cf9ff06f          	j	4e28 <__umoddi3+0x16c>
