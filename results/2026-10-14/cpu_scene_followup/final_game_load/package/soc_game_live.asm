
C:\Users\jinch\OneDrive\Competition\FPGA\Engine\build\platform_software\soc_game_live\soc_game_live.elf:     file format elf32-littleriscv


Disassembly of section .init:

00001000 <_start>:
    1000:	00005197          	auipc	gp,0x5
    1004:	f8018193          	addi	gp,gp,-128 # 5f80 <__global_pointer$>

00001008 <init>:
    1008:	00018117          	auipc	sp,0x18
    100c:	bd810113          	addi	sp,sp,-1064 # 18be0 <__freertos_irq_stack_top>
    1010:	00004517          	auipc	a0,0x4
    1014:	1e450513          	addi	a0,a0,484 # 51f4 <_data>
    1018:	00004597          	auipc	a1,0x4
    101c:	1dc58593          	addi	a1,a1,476 # 51f4 <_data>
    1020:	82418613          	addi	a2,gp,-2012 # 57a4 <__bss_start>
    1024:	00c5fc63          	bgeu	a1,a2,103c <init+0x34>
    1028:	00052283          	lw	t0,0(a0)
    102c:	0055a023          	sw	t0,0(a1)
    1030:	00450513          	addi	a0,a0,4
    1034:	00458593          	addi	a1,a1,4
    1038:	fec5e8e3          	bltu	a1,a2,1028 <init+0x20>
    103c:	82418513          	addi	a0,gp,-2012 # 57a4 <__bss_start>
    1040:	00017597          	auipc	a1,0x17
    1044:	b9858593          	addi	a1,a1,-1128 # 17bd8 <_end>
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
    10a4:	00e7a423          	sw	a4,8(a5) # f8010008 <__freertos_irq_stack_top+0xf7ff7428>
    10a8:	00700713          	li	a4,7
    10ac:	00e7a623          	sw	a4,12(a5)
    10b0:	f81027b7          	lui	a5,0xf8102
    10b4:	0007a683          	lw	a3,0(a5) # f8102000 <__freertos_irq_stack_top+0xf80e9420>
    10b8:	504c4737          	lui	a4,0x504c4
    10bc:	15470713          	addi	a4,a4,340 # 504c4154 <__freertos_irq_stack_top+0x504ab574>
    10c0:	30e69063          	bne	a3,a4,13c0 <main+0x35c>
    10c4:	0047a683          	lw	a3,4(a5)
    10c8:	00010737          	lui	a4,0x10
    10cc:	00170713          	addi	a4,a4,1 # 10001 <game_runtime.c.84adc005+0x7aee>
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
    1114:	28050513          	addi	a0,a0,640 # 5280 <_data+0x8c>
    1118:	479020ef          	jal	ra,3d90 <bsp_printf>
    111c:	000067b7          	lui	a5,0x6
    1120:	00012737          	lui	a4,0x12
    1124:	b8c78693          	addi	a3,a5,-1140 # 5b8c <game>
    1128:	04870713          	addi	a4,a4,72 # 12048 <game_runtime.c.84adc005+0x9b35>
    112c:	00e68733          	add	a4,a3,a4
    1130:	b8c78793          	addi	a5,a5,-1140
    1134:	0007a023          	sw	zero,0(a5)
    1138:	00478793          	addi	a5,a5,4
    113c:	fef71ce3          	bne	a4,a5,1134 <main+0xd0>
    1140:	000067b7          	lui	a5,0x6
    1144:	00012637          	lui	a2,0x12
    1148:	b8c78793          	addi	a5,a5,-1140 # 5b8c <game>
    114c:	01353737          	lui	a4,0x1353
    1150:	00c785b3          	add	a1,a5,a2
    1154:	83970713          	addi	a4,a4,-1991 # 1352839 <__freertos_irq_stack_top+0x1339c59>
    1158:	00e5a023          	sw	a4,0(a1)
    115c:	00e5a223          	sw	a4,4(a1)
    1160:	00001737          	lui	a4,0x1
    1164:	80070713          	addi	a4,a4,-2048 # 800 <CUSTOM2+0x7a5>
    1168:	000177b7          	lui	a5,0x17
    116c:	02e59b23          	sh	a4,54(a1)
    1170:	02b12423          	sw	a1,40(sp)
    1174:	00c686b3          	add	a3,a3,a2
    1178:	b8c78793          	addi	a5,a5,-1140 # 16b8c <game_runtime.c.84adc005+0xe679>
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
    11c8:	2e850513          	addi	a0,a0,744 # 52e8 <_data+0xf4>
    11cc:	3e800593          	li	a1,1000
    11d0:	04f70323          	sb	a5,70(a4)
    11d4:	3bd020ef          	jal	ra,3d90 <bsp_printf>
    11d8:	82818713          	addi	a4,gp,-2008 # 57a8 <slots>
    11dc:	009007b7          	lui	a5,0x900
    11e0:	3cf72c23          	sw	a5,984(a4)
    11e4:	009107b7          	lui	a5,0x910
    11e8:	3cf72e23          	sw	a5,988(a4)
    11ec:	81018793          	addi	a5,gp,-2032 # 5790 <colors.0>
    11f0:	04f12823          	sw	a5,80(sp)
    11f4:	000037b7          	lui	a5,0x3
    11f8:	d0078793          	addi	a5,a5,-768 # 2d00 <main+0x1c9c>
    11fc:	04f12a23          	sw	a5,84(sp)
    1200:	000057b7          	lui	a5,0x5
    1204:	3dc78793          	addi	a5,a5,988 # 53dc <scene.c.ce06e02f+0x8d>
    1208:	04f12223          	sw	a5,68(sp)
    120c:	000057b7          	lui	a5,0x5
    1210:	37870893          	addi	a7,a4,888
    1214:	43078793          	addi	a5,a5,1072 # 5430 <sine>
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
    12a4:	035b85b3          	mul	a1,s7,s5
    12a8:	07f58593          	addi	a1,a1,127
    12ac:	f805f593          	andi	a1,a1,-128
    12b0:	00bf86b3          	add	a3,t6,a1
    12b4:	0000c637          	lui	a2,0xc
    12b8:	46d66a63          	bltu	a2,a3,172c <main+0x6c8>
    12bc:	00010637          	lui	a2,0x10
    12c0:	fff60613          	addi	a2,a2,-1 # ffff <game_runtime.c.84adc005+0x7aec>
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
    13c4:	439020ef          	jal	ra,3ffc <stop>
    13c8:	00300513          	li	a0,3
    13cc:	431020ef          	jal	ra,3ffc <stop>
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
    1510:	fc6796e3          	bne	a5,t1,14dc <main+0x478>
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
    1690:	00ee0023          	sb	a4,0(t3) # 810000 <__freertos_irq_stack_top+0x7f7420>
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
    1714:	00bf86b3          	add	a3,t6,a1
    1718:	0000c637          	lui	a2,0xc
    171c:	08000a93          	li	s5,128
    1720:	01000b93          	li	s7,16
    1724:	04000313          	li	t1,64
    1728:	b8d67ae3          	bgeu	a2,a3,12bc <main+0x258>
    172c:	00400513          	li	a0,4
    1730:	0cd020ef          	jal	ra,3ffc <stop>
    1734:	000107b7          	lui	a5,0x10
    1738:	40d78b33          	sub	s6,a5,a3
    173c:	02412783          	lw	a5,36(sp)
    1740:	00098613          	mv	a2,s3
    1744:	008009b7          	lui	s3,0x800
    1748:	1747ae83          	lw	t4,372(a5) # 10174 <game_runtime.c.84adc005+0x7c61>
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
    17b4:	006286b3          	add	a3,t0,t1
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
    17e0:	01328f33          	add	t5,t0,s3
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
    1828:	00000313          	li	t1,0
    182c:	00000e13          	li	t3,0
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
    19b0:	00c72683          	lw	a3,12(a4) # f810000c <__freertos_irq_stack_top+0xf80e742c>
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
    1a00:	591010ef          	jal	ra,3790 <engine_fill_submit>
    1a04:	0a050c63          	beqz	a0,1abc <main+0xa58>
    1a08:	00500513          	li	a0,5
    1a0c:	5f0020ef          	jal	ra,3ffc <stop>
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
    1a54:	00168693          	addi	a3,a3,1 # 3c2001 <__freertos_irq_stack_top+0x3a9421>
    1a58:	9e6786e3          	beq	a5,t1,1444 <main+0x3e0>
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
    1a8c:	00160613          	addi	a2,a2,1 # c001 <game_runtime.c.84adc005+0x3aee>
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
    1ac4:	03872683          	lw	a3,56(a4) # f8100038 <__freertos_irq_stack_top+0xf80e7458>
    1ac8:	40f686b3          	sub	a3,a3,a5
    1acc:	fe06cce3          	bltz	a3,1ac4 <main+0xa60>
    1ad0:	0ff0000f          	fence
    1ad4:	08472683          	lw	a3,132(a4)
    1ad8:	08072703          	lw	a4,128(a4)
    1adc:	5c069463          	bnez	a3,20a4 <main+0x1040>
    1ae0:	f81015b7          	lui	a1,0xf8101
    1ae4:	0005a703          	lw	a4,0(a1) # f8101000 <__freertos_irq_stack_top+0xf80e8420>
    1ae8:	445357b7          	lui	a5,0x44535
    1aec:	03178793          	addi	a5,a5,49 # 44535031 <__freertos_irq_stack_top+0x4451c451>
    1af0:	00f70463          	beq	a4,a5,1af8 <main+0xa94>
    1af4:	0b00106f          	j	2ba4 <main+0x1b40>
    1af8:	0045a703          	lw	a4,4(a1)
    1afc:	000307b7          	lui	a5,0x30
    1b00:	00f70463          	beq	a4,a5,1b08 <main+0xaa4>
    1b04:	0a00106f          	j	2ba4 <main+0x1b40>
    1b08:	0085a783          	lw	a5,8(a1)
    1b0c:	0097f793          	andi	a5,a5,9
    1b10:	00078463          	beqz	a5,1b18 <main+0xab4>
    1b14:	0900106f          	j	2ba4 <main+0x1b40>
    1b18:	00c5a783          	lw	a5,12(a1)
    1b1c:	0105a683          	lw	a3,16(a1)
    1b20:	00079463          	bnez	a5,1b28 <main+0xac4>
    1b24:	0800106f          	j	2ba4 <main+0x1b40>
    1b28:	00069463          	bnez	a3,1b30 <main+0xacc>
    1b2c:	0780106f          	j	2ba4 <main+0x1b40>
    1b30:	00001837          	lui	a6,0x1
    1b34:	00179793          	slli	a5,a5,0x1
    1b38:	a0080813          	addi	a6,a6,-1536 # a00 <CUSTOM2+0x9a5>
    1b3c:	00f87463          	bgeu	a6,a5,1b44 <main+0xae0>
    1b40:	0640106f          	j	2ba4 <main+0x1b40>
    1b44:	fff68693          	addi	a3,a3,-1
    1b48:	00269713          	slli	a4,a3,0x2
    1b4c:	00d70533          	add	a0,a4,a3
    1b50:	01e6d613          	srli	a2,a3,0x1e
    1b54:	ffe006b7          	lui	a3,0xffe00
    1b58:	00e53733          	sltu	a4,a0,a4
    1b5c:	fff68693          	addi	a3,a3,-1 # ffdfffff <__freertos_irq_stack_top+0xffde741f>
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
    1b90:	0140106f          	j	2ba4 <main+0x1b40>
    1b94:	ffc007b7          	lui	a5,0xffc00
    1b98:	ffe78793          	addi	a5,a5,-2 # ffbffffe <__freertos_irq_stack_top+0xffbe741e>
    1b9c:	00d7e463          	bltu	a5,a3,1ba4 <main+0xb40>
    1ba0:	0040106f          	j	2ba4 <main+0x1b40>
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
    1bd0:	00862783          	lw	a5,8(a2) # f8101008 <__freertos_irq_stack_top+0xf80e8428>
    1bd4:	0087f713          	andi	a4,a5,8
    1bd8:	fe071ce3          	bnez	a4,1bd0 <main+0xb6c>
    1bdc:	0107f713          	andi	a4,a5,16
    1be0:	7a071ee3          	bnez	a4,2b9c <main+0x1b38>
    1be4:	0017f793          	andi	a5,a5,1
    1be8:	fe0784e3          	beqz	a5,1bd0 <main+0xb6c>
    1bec:	04f12223          	sw	a5,68(sp)
    1bf0:	f81007b7          	lui	a5,0xf8100
    1bf4:	00c7a703          	lw	a4,12(a5) # f810000c <__freertos_irq_stack_top+0xf80e742c>
    1bf8:	00177713          	andi	a4,a4,1
    1bfc:	78071ce3          	bnez	a4,2b94 <main+0x1b30>
    1c00:	008006b7          	lui	a3,0x800
    1c04:	04d7a423          	sw	a3,72(a5)
    1c08:	00890737          	lui	a4,0x890
    1c0c:	04e7a623          	sw	a4,76(a5)
    1c10:	0ff0000f          	fence
    1c14:	00c7a703          	lw	a4,12(a5)
    1c18:	00177713          	andi	a4,a4,1
    1c1c:	76071ce3          	bnez	a4,2b94 <main+0x1b30>
    1c20:	00700713          	li	a4,7
    1c24:	0ae7a423          	sw	a4,168(a5)
    1c28:	0ff0000f          	fence
    1c2c:	0047a583          	lw	a1,4(a5)
    1c30:	00050737          	lui	a4,0x50
    1c34:	76e590e3          	bne	a1,a4,2b94 <main+0x1b30>
    1c38:	00c7a703          	lw	a4,12(a5)
    1c3c:	00177713          	andi	a4,a4,1
    1c40:	74071ae3          	bnez	a4,2b94 <main+0x1b30>
    1c44:	0cd7a823          	sw	a3,208(a5)
    1c48:	00804737          	lui	a4,0x804
    1c4c:	0ce7aa23          	sw	a4,212(a5)
    1c50:	04000713          	li	a4,64
    1c54:	0ce7ac23          	sw	a4,216(a5)
    1c58:	0ff0000f          	fence
    1c5c:	f81026b7          	lui	a3,0xf8102
    1c60:	00400713          	li	a4,4
    1c64:	02e6a223          	sw	a4,36(a3) # f8102024 <__freertos_irq_stack_top+0xf80e9444>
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
    1c98:	ff85a983          	lw	s3,-8(a1) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3418>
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
    1cec:	d3778793          	addi	a5,a5,-713 # 46524d37 <__freertos_irq_stack_top+0x4650c157>
    1cf0:	00f72023          	sw	a5,0(a4) # a00000 <__freertos_irq_stack_top+0x9e7420>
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
    1d30:	03570713          	addi	a4,a4,53 # 494e5035 <__freertos_irq_stack_top+0x494cc455>
    1d34:	00e7a023          	sw	a4,0(a5) # c00000 <__freertos_irq_stack_top+0xbe7420>
    1d38:	01353737          	lui	a4,0x1353
    1d3c:	83970713          	addi	a4,a4,-1991 # 1352839 <__freertos_irq_stack_top+0x1339c59>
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
    1d68:	34f72a23          	sw	a5,852(a4) # 10354 <game_runtime.c.84adc005+0x7e41>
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
    1dc0:	8c818793          	addi	a5,gp,-1848 # 5848 <records>
    1dc4:	06f12a23          	sw	a5,116(sp)
    1dc8:	000097b7          	lui	a5,0x9
    1dcc:	80078793          	addi	a5,a5,-2048 # 8800 <game_runtime.c.84adc005+0x2ed>
    1dd0:	04f12a23          	sw	a5,84(sp)
    1dd4:	000127b7          	lui	a5,0x12
    1dd8:	04878793          	addi	a5,a5,72 # 12048 <game_runtime.c.84adc005+0x9b35>
    1ddc:	08f12023          	sw	a5,128(sp)
    1de0:	0d810513          	addi	a0,sp,216
    1de4:	23c020ef          	jal	ra,4020 <service_frame>
    1de8:	00100b93          	li	s7,1
    1dec:	f8102637          	lui	a2,0xf8102
    1df0:	f8b0c7b7          	lui	a5,0xf8b0c
    1df4:	ff87aa83          	lw	s5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3418>
    1df8:	01762623          	sw	s7,12(a2) # f810200c <__freertos_irq_stack_top+0xf80e942c>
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
    1e70:	255020ef          	jal	ra,48c4 <__udivdi3>
    1e74:	00050b13          	mv	s6,a0
    1e78:	00040613          	mv	a2,s0
    1e7c:	00000693          	li	a3,0
    1e80:	000c0513          	mv	a0,s8
    1e84:	00098593          	mv	a1,s3
    1e88:	6f5020ef          	jal	ra,4d7c <__umoddi3>
    1e8c:	02a12a23          	sw	a0,52(sp)
    1e90:	02b12c23          	sw	a1,56(sp)
    1e94:	4f6bfae3          	bgeu	s7,s6,2b88 <main+0x1b24>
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
    1ef4:	12c020ef          	jal	ra,4020 <service_frame>
    1ef8:	000107b7          	lui	a5,0x10
    1efc:	56fc7ce3          	bgeu	s8,a5,2c74 <main+0x1c10>
    1f00:	004c0793          	addi	a5,s8,4
    1f04:	00c00737          	lui	a4,0xc00
    1f08:	00479693          	slli	a3,a5,0x4
    1f0c:	00468793          	addi	a5,a3,4 # 4004 <stop+0x8>
    1f10:	00d706b3          	add	a3,a4,a3
    1f14:	0186a023          	sw	s8,0(a3)
    1f18:	00f70633          	add	a2,a4,a5
    1f1c:	00478693          	addi	a3,a5,4 # 10004 <game_runtime.c.84adc005+0x7af1>
    1f20:	01b62023          	sw	s11,0(a2)
    1f24:	00d706b3          	add	a3,a4,a3
    1f28:	0136a023          	sw	s3,0(a3)
    1f2c:	01812683          	lw	a3,24(sp)
    1f30:	00878793          	addi	a5,a5,8
    1f34:	00f707b3          	add	a5,a4,a5
    1f38:	00d7a023          	sw	a3,0(a5)
    1f3c:	0330000f          	fence	rw,rw
    1f40:	001c0c13          	addi	s8,s8,1
    1f44:	01872623          	sw	s8,12(a4) # c0000c <__freertos_irq_stack_top+0xbe742c>
    1f48:	02812683          	lw	a3,40(sp)
    1f4c:	f8b0c737          	lui	a4,0xf8b0c
    1f50:	ff872703          	lw	a4,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3418>
    1f54:	0086a783          	lw	a5,8(a3)
    1f58:	01b6a823          	sw	s11,16(a3)
    1f5c:	0426cb83          	lbu	s7,66(a3)
    1f60:	00178793          	addi	a5,a5,1
    1f64:	00f6a423          	sw	a5,8(a3)
    1f68:	1009f793          	andi	a5,s3,256
    1f6c:	00f12c23          	sw	a5,24(sp)
    1f70:	00070413          	mv	s0,a4
    1f74:	42079ce3          	bnez	a5,2bac <main+0x1b48>
    1f78:	0809f793          	andi	a5,s3,128
    1f7c:	3a078ae3          	beqz	a5,2b30 <main+0x1acc>
    1f80:	02812703          	lw	a4,40(sp)
    1f84:	04374783          	lbu	a5,67(a4)
    1f88:	3a0794e3          	bnez	a5,2b30 <main+0x1acc>
    1f8c:	001bc793          	xori	a5,s7,1
    1f90:	04f70123          	sb	a5,66(a4)
    1f94:	00100793          	li	a5,1
    1f98:	38fb96e3          	bne	s7,a5,2b24 <main+0x1ac0>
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
    2078:	b8c50593          	addi	a1,a0,-1140 # 5b8c <game>
    207c:	00169693          	slli	a3,a3,0x1
    2080:	00d586b3          	add	a3,a1,a3
    2084:	0006df03          	lhu	t5,0(a3)
    2088:	b8c50513          	addi	a0,a0,-1140
    208c:	005f1593          	slli	a1,t5,0x5
    2090:	00b505b3          	add	a1,a0,a1
    2094:	01a5c503          	lbu	a0,26(a1)
    2098:	00050ae3          	beqz	a0,28ac <main+0x1848>
    209c:	00180813          	addi	a6,a6,1
    20a0:	fcdff06f          	j	206c <main+0x1008>
    20a4:	40e787b3          	sub	a5,a5,a4
    20a8:	a207cce3          	bltz	a5,1ae0 <main+0xa7c>
    20ac:	00100513          	li	a0,1
    20b0:	74d010ef          	jal	ra,3ffc <stop>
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
    2108:	ff872983          	lw	s3,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3418>
    210c:	03e6d783          	lhu	a5,62(a3)
    2110:	00c6aa03          	lw	s4,12(a3)
    2114:	0446da83          	lhu	s5,68(a3)
    2118:	000782e3          	beqz	a5,291c <main+0x18b8>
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
    2144:	24078863          	beqz	a5,2394 <main+0x1330>
    2148:	fff78793          	addi	a5,a5,-1
    214c:	01079793          	slli	a5,a5,0x10
    2150:	0107d793          	srli	a5,a5,0x10
    2154:	02f69d23          	sh	a5,58(a3)
    2158:	00070463          	beqz	a4,2160 <main+0x10fc>
    215c:	22078e63          	beqz	a5,2398 <main+0x1334>
    2160:	02812683          	lw	a3,40(sp)
    2164:	f8b0c7b7          	lui	a5,0xf8b0c
    2168:	ff87a703          	lw	a4,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3418>
    216c:	ff87aa83          	lw	s5,-8(a5)
    2170:	02c6a783          	lw	a5,44(a3)
    2174:	0386da03          	lhu	s4,56(a3)
    2178:	0346d303          	lhu	t1,52(a3)
    217c:	06f12423          	sw	a5,104(sp)
    2180:	0306a783          	lw	a5,48(a3)
    2184:	03c6d883          	lhu	a7,60(a3)
    2188:	0146a803          	lw	a6,20(a3)
    218c:	06f12623          	sw	a5,108(sp)
    2190:	0466c783          	lbu	a5,70(a3)
    2194:	0366d283          	lhu	t0,54(a3)
    2198:	413709b3          	sub	s3,a4,s3
    219c:	00000e93          	li	t4,0
    21a0:	00000e13          	li	t3,0
    21a4:	00000f13          	li	t5,0
    21a8:	00000613          	li	a2,0
    21ac:	09912223          	sw	s9,132(sp)
    21b0:	09a12c23          	sw	s10,152(sp)
    21b4:	00030c93          	mv	s9,t1
    21b8:	09812e23          	sw	s8,156(sp)
    21bc:	0bb12023          	sw	s11,160(sp)
    21c0:	0b512223          	sw	s5,164(sp)
    21c4:	000a0313          	mv	t1,s4
    21c8:	06f12823          	sw	a5,112(sp)
    21cc:	00000b13          	li	s6,0
    21d0:	00008fb7          	lui	t6,0x8
    21d4:	000403b7          	lui	t2,0x40
    21d8:	09712423          	sw	s7,136(sp)
    21dc:	09212623          	sw	s2,140(sp)
    21e0:	08912823          	sw	s1,144(sp)
    21e4:	09312a23          	sw	s3,148(sp)
    21e8:	00080c13          	mv	s8,a6
    21ec:	000e8d13          	mv	s10,t4
    21f0:	00088d93          	mv	s11,a7
    21f4:	000f0a93          	mv	s5,t5
    21f8:	000e0a13          	mv	s4,t3
    21fc:	04c12c23          	sw	a2,88(sp)
    2200:	3d9d7263          	bgeu	s10,s9,25c4 <main+0x1560>
    2204:	00006737          	lui	a4,0x6
    2208:	01fd07b3          	add	a5,s10,t6
    220c:	b8c70693          	addi	a3,a4,-1140 # 5b8c <game>
    2210:	00179793          	slli	a5,a5,0x1
    2214:	00f687b3          	add	a5,a3,a5
    2218:	0007d783          	lhu	a5,0(a5)
    221c:	00100693          	li	a3,1
    2220:	00579993          	slli	s3,a5,0x5
    2224:	06f12023          	sw	a5,96(sp)
    2228:	b8c70793          	addi	a5,a4,-1140
    222c:	013787b3          	add	a5,a5,s3
    2230:	01c7c703          	lbu	a4,28(a5)
    2234:	0007a503          	lw	a0,0(a5)
    2238:	0047a583          	lw	a1,4(a5)
    223c:	06e12223          	sw	a4,100(sp)
    2240:	34d70e63          	beq	a4,a3,259c <main+0x1538>
    2244:	000067b7          	lui	a5,0x6
    2248:	b8c78793          	addi	a5,a5,-1140 # 5b8c <game>
    224c:	013787b3          	add	a5,a5,s3
    2250:	0167d703          	lhu	a4,22(a5)
    2254:	0087a903          	lw	s2,8(a5)
    2258:	00c7a483          	lw	s1,12(a5)
    225c:	01a7c683          	lbu	a3,26(a5)
    2260:	01250933          	add	s2,a0,s2
    2264:	009584b3          	add	s1,a1,s1
    2268:	00170713          	addi	a4,a4,1
    226c:	0127a023          	sw	s2,0(a5)
    2270:	0097a223          	sw	s1,4(a5)
    2274:	00e79b23          	sh	a4,22(a5)
    2278:	000027b7          	lui	a5,0x2
    227c:	00f90bb3          	add	s7,s2,a5
    2280:	16069c63          	bnez	a3,23f8 <main+0x1394>
    2284:	04012803          	lw	a6,64(sp)
    2288:	06c12683          	lw	a3,108(sp)
    228c:	06812603          	lw	a2,104(sp)
    2290:	410585b3          	sub	a1,a1,a6
    2294:	02c12803          	lw	a6,44(sp)
    2298:	80078793          	addi	a5,a5,-2048 # 1800 <main+0x79c>
    229c:	70000713          	li	a4,1792
    22a0:	40d486b3          	sub	a3,s1,a3
    22a4:	40c90633          	sub	a2,s2,a2
    22a8:	41050533          	sub	a0,a0,a6
    22ac:	0a612623          	sw	t1,172(sp)
    22b0:	0a512423          	sw	t0,168(sp)
    22b4:	6e0010ef          	jal	ra,3994 <game_sweep>
    22b8:	00157713          	andi	a4,a0,1
    22bc:	0a812283          	lw	t0,168(sp)
    22c0:	0ac12303          	lw	t1,172(sp)
    22c4:	00050793          	mv	a5,a0
    22c8:	00008fb7          	lui	t6,0x8
    22cc:	000403b7          	lui	t2,0x40
    22d0:	10070263          	beqz	a4,23d4 <main+0x1370>
    22d4:	10031063          	bnez	t1,23d4 <main+0x1370>
    22d8:	07012703          	lw	a4,112(sp)
    22dc:	0e071c63          	bnez	a4,23d4 <main+0x1370>
    22e0:	02812683          	lw	a3,40(sp)
    22e4:	0406c783          	lbu	a5,64(a3)
    22e8:	0246a703          	lw	a4,36(a3)
    22ec:	fff78793          	addi	a5,a5,-1
    22f0:	00170713          	addi	a4,a4,1
    22f4:	0ff7f793          	zext.b	a5,a5
    22f8:	02e6a223          	sw	a4,36(a3)
    22fc:	04f68023          	sb	a5,64(a3)
    2300:	0c079863          	bnez	a5,23d0 <main+0x136c>
    2304:	00100793          	li	a5,1
    2308:	04f681a3          	sb	a5,67(a3)
    230c:	00100a93          	li	s5,1
    2310:	07800313          	li	t1,120
    2314:	fffc8c93          	addi	s9,s9,-1
    2318:	010c9c93          	slli	s9,s9,0x10
    231c:	010cdc93          	srli	s9,s9,0x10
    2320:	000065b7          	lui	a1,0x6
    2324:	01fc87b3          	add	a5,s9,t6
    2328:	b8c58713          	addi	a4,a1,-1140 # 5b8c <game>
    232c:	00179793          	slli	a5,a5,0x1
    2330:	00f707b3          	add	a5,a4,a5
    2334:	0007d603          	lhu	a2,0(a5)
    2338:	05412783          	lw	a5,84(sp)
    233c:	b8c58513          	addi	a0,a1,-1140
    2340:	b8c58593          	addi	a1,a1,-1140
    2344:	00f28733          	add	a4,t0,a5
    2348:	01fd07b3          	add	a5,s10,t6
    234c:	00179793          	slli	a5,a5,0x1
    2350:	00f507b3          	add	a5,a0,a5
    2354:	00c79023          	sh	a2,0(a5)
    2358:	06012783          	lw	a5,96(sp)
    235c:	00171713          	slli	a4,a4,0x1
    2360:	00561693          	slli	a3,a2,0x5
    2364:	00128293          	addi	t0,t0,1
    2368:	00e58733          	add	a4,a1,a4
    236c:	00d506b3          	add	a3,a0,a3
    2370:	013509b3          	add	s3,a0,s3
    2374:	00f71023          	sh	a5,0(a4)
    2378:	01029293          	slli	t0,t0,0x10
    237c:	00100793          	li	a5,1
    2380:	01a69c23          	sh	s10,24(a3)
    2384:	00098f23          	sb	zero,30(s3) # 80001e <__freertos_irq_stack_top+0x7e743e>
    2388:	0102d293          	srli	t0,t0,0x10
    238c:	04f12c23          	sw	a5,88(sp)
    2390:	e71ff06f          	j	2200 <main+0x119c>
    2394:	dc0706e3          	beqz	a4,2160 <main+0x10fc>
    2398:	02812a03          	lw	s4,40(sp)
    239c:	fffff5b7          	lui	a1,0xfffff
    23a0:	00100793          	li	a5,1
    23a4:	030a2883          	lw	a7,48(s4)
    23a8:	02ca2503          	lw	a0,44(s4)
    23ac:	40058693          	addi	a3,a1,1024 # fffff400 <__freertos_irq_stack_top+0xfffe6820>
    23b0:	00000813          	li	a6,0
    23b4:	05a00713          	li	a4,90
    23b8:	00000613          	li	a2,0
    23bc:	011585b3          	add	a1,a1,a7
    23c0:	009010ef          	jal	ra,3bc8 <game_spawn.constprop.0.isra.0>
    23c4:	00600793          	li	a5,6
    23c8:	02fa1d23          	sh	a5,58(s4)
    23cc:	d95ff06f          	j	2160 <main+0x10fc>
    23d0:	f3dff06f          	j	230c <main+0x12a8>
    23d4:	0037f793          	andi	a5,a5,3
    23d8:	00200713          	li	a4,2
    23dc:	16e78863          	beq	a5,a4,254c <main+0x14e8>
    23e0:	0b73f463          	bgeu	t2,s7,2488 <main+0x1424>
    23e4:	000107b7          	lui	a5,0x10
    23e8:	00f90933          	add	s2,s2,a5
    23ec:	0005c7b7          	lui	a5,0x5c
    23f0:	0727ea63          	bltu	a5,s2,2464 <main+0x1400>
    23f4:	0600006f          	j	2454 <main+0x13f0>
    23f8:	fe0d84e3          	beqz	s11,23e0 <main+0x137c>
    23fc:	00002737          	lui	a4,0x2
    2400:	ffffa837          	lui	a6,0xffffa
    2404:	fffe28b7          	lui	a7,0xfffe2
    2408:	f0070793          	addi	a5,a4,-256 # 1f00 <main+0xe9c>
    240c:	00078713          	mv	a4,a5
    2410:	010486b3          	add	a3,s1,a6
    2414:	01190633          	add	a2,s2,a7
    2418:	010585b3          	add	a1,a1,a6
    241c:	01150533          	add	a0,a0,a7
    2420:	0a612623          	sw	t1,172(sp)
    2424:	0a512423          	sw	t0,168(sp)
    2428:	56c010ef          	jal	ra,3994 <game_sweep>
    242c:	0a812283          	lw	t0,168(sp)
    2430:	0ac12303          	lw	t1,172(sp)
    2434:	00008fb7          	lui	t6,0x8
    2438:	000403b7          	lui	t2,0x40
    243c:	0c051463          	bnez	a0,2504 <main+0x14a0>
    2440:	0573f463          	bgeu	t2,s7,2488 <main+0x1424>
    2444:	000107b7          	lui	a5,0x10
    2448:	00f907b3          	add	a5,s2,a5
    244c:	0005c737          	lui	a4,0x5c
    2450:	00f76a63          	bltu	a4,a5,2464 <main+0x1400>
    2454:	ffff07b7          	lui	a5,0xffff0
    2458:	00f4c663          	blt	s1,a5,2464 <main+0x1400>
    245c:	0003d7b7          	lui	a5,0x3d
    2460:	0297dc63          	bge	a5,s1,2498 <main+0x1434>
    2464:	000067b7          	lui	a5,0x6
    2468:	b8c78793          	addi	a5,a5,-1140 # 5b8c <game>
    246c:	01378733          	add	a4,a5,s3
    2470:	01475783          	lhu	a5,20(a4) # 5c014 <__freertos_irq_stack_top+0x43434>
    2474:	fff78793          	addi	a5,a5,-1
    2478:	00f71a23          	sh	a5,20(a4)
    247c:	e99ff06f          	j	2314 <main+0x12b0>
    2480:	000407b7          	lui	a5,0x40
    2484:	f777e0e3          	bltu	a5,s7,23e4 <main+0x1380>
    2488:	ffffe7b7          	lui	a5,0xffffe
    248c:	04f4d263          	bge	s1,a5,24d0 <main+0x146c>
    2490:	ffff07b7          	lui	a5,0xffff0
    2494:	fcf4c8e3          	blt	s1,a5,2464 <main+0x1400>
    2498:	000067b7          	lui	a5,0x6
    249c:	b8c78793          	addi	a5,a5,-1140 # 5b8c <game>
    24a0:	01378733          	add	a4,a5,s3
    24a4:	01475783          	lhu	a5,20(a4)
    24a8:	fff78793          	addi	a5,a5,-1
    24ac:	01079793          	slli	a5,a5,0x10
    24b0:	0107d793          	srli	a5,a5,0x10
    24b4:	00f71a23          	sh	a5,20(a4)
    24b8:	e4078ee3          	beqz	a5,2314 <main+0x12b0>
    24bc:	06412783          	lw	a5,100(sp)
    24c0:	e4078ae3          	beqz	a5,2314 <main+0x12b0>
    24c4:	001d0d13          	addi	s10,s10,1
    24c8:	d39ff06f          	j	2200 <main+0x119c>
    24cc:	00100b13          	li	s6,1
    24d0:	0002f7b7          	lui	a5,0x2f
    24d4:	f897c4e3          	blt	a5,s1,245c <main+0x13f8>
    24d8:	000067b7          	lui	a5,0x6
    24dc:	b8c78793          	addi	a5,a5,-1140 # 5b8c <game>
    24e0:	01378733          	add	a4,a5,s3
    24e4:	01475783          	lhu	a5,20(a4)
    24e8:	fff78793          	addi	a5,a5,-1
    24ec:	01079793          	slli	a5,a5,0x10
    24f0:	0107d793          	srli	a5,a5,0x10
    24f4:	00f71a23          	sh	a5,20(a4)
    24f8:	e0078ee3          	beqz	a5,2314 <main+0x12b0>
    24fc:	001d0d13          	addi	s10,s10,1
    2500:	d01ff06f          	j	2200 <main+0x119c>
    2504:	fffd8893          	addi	a7,s11,-1 # fffffff <__freertos_irq_stack_top+0xffe741f>
    2508:	01089d93          	slli	s11,a7,0x10
    250c:	010ddd93          	srli	s11,s11,0x10
    2510:	000d8a63          	beqz	s11,2524 <main+0x14c0>
    2514:	064c0c13          	addi	s8,s8,100
    2518:	00100a13          	li	s4,1
    251c:	00100b13          	li	s6,1
    2520:	df5ff06f          	j	2314 <main+0x12b0>
    2524:	02812683          	lw	a3,40(sp)
    2528:	0b400713          	li	a4,180
    252c:	44cc0c13          	addi	s8,s8,1100
    2530:	0286a783          	lw	a5,40(a3)
    2534:	02e69f23          	sh	a4,62(a3)
    2538:	00100a13          	li	s4,1
    253c:	00178793          	addi	a5,a5,1
    2540:	02f6a423          	sw	a5,40(a3)
    2544:	00100b13          	li	s6,1
    2548:	dcdff06f          	j	2314 <main+0x12b0>
    254c:	000067b7          	lui	a5,0x6
    2550:	b8c78793          	addi	a5,a5,-1140 # 5b8c <game>
    2554:	01378733          	add	a4,a5,s3
    2558:	01d74783          	lbu	a5,29(a4)
    255c:	f20792e3          	bnez	a5,2480 <main+0x141c>
    2560:	02812603          	lw	a2,40(sp)
    2564:	00100693          	li	a3,1
    2568:	00d70ea3          	sb	a3,29(a4)
    256c:	01862783          	lw	a5,24(a2)
    2570:	00ac0c13          	addi	s8,s8,10
    2574:	00178793          	addi	a5,a5,1
    2578:	00f62c23          	sw	a5,24(a2)
    257c:	000407b7          	lui	a5,0x40
    2580:	5f77e863          	bltu	a5,s7,2b70 <main+0x1b0c>
    2584:	ffffe7b7          	lui	a5,0xffffe
    2588:	f4f4d2e3          	bge	s1,a5,24cc <main+0x1468>
    258c:	ffff07b7          	lui	a5,0xffff0
    2590:	00100b13          	li	s6,1
    2594:	ecf4c8e3          	blt	s1,a5,2464 <main+0x1400>
    2598:	f01ff06f          	j	2498 <main+0x1434>
    259c:	0167d703          	lhu	a4,22(a5) # ffff0016 <__freertos_irq_stack_top+0xfffd7436>
    25a0:	01e00693          	li	a3,30
    25a4:	cad710e3          	bne	a4,a3,2244 <main+0x11e0>
    25a8:	00c7a703          	lw	a4,12(a5)
    25ac:	0087a683          	lw	a3,8(a5)
    25b0:	40e00733          	neg	a4,a4
    25b4:	40d006b3          	neg	a3,a3
    25b8:	00d7a423          	sw	a3,8(a5)
    25bc:	00e7a623          	sw	a4,12(a5)
    25c0:	c85ff06f          	j	2244 <main+0x11e0>
    25c4:	05812603          	lw	a2,88(sp)
    25c8:	000a8f13          	mv	t5,s5
    25cc:	000c0813          	mv	a6,s8
    25d0:	000d8893          	mv	a7,s11
    25d4:	000a0e13          	mv	t3,s4
    25d8:	08812b83          	lw	s7,136(sp)
    25dc:	00030a13          	mv	s4,t1
    25e0:	08c12903          	lw	s2,140(sp)
    25e4:	000c8313          	mv	t1,s9
    25e8:	09012483          	lw	s1,144(sp)
    25ec:	09412983          	lw	s3,148(sp)
    25f0:	09812d03          	lw	s10,152(sp)
    25f4:	09c12c03          	lw	s8,156(sp)
    25f8:	0a012d83          	lw	s11,160(sp)
    25fc:	0a412a83          	lw	s5,164(sp)
    2600:	08412c83          	lw	s9,132(sp)
    2604:	160606e3          	beqz	a2,2f70 <main+0x1f0c>
    2608:	02812783          	lw	a5,40(sp)
    260c:	02579b23          	sh	t0,54(a5)
    2610:	000e0663          	beqz	t3,261c <main+0x15b8>
    2614:	02812783          	lw	a5,40(sp)
    2618:	03179e23          	sh	a7,60(a5)
    261c:	280b0063          	beqz	s6,289c <main+0x1838>
    2620:	0107aa23          	sw	a6,20(a5)
    2624:	000f0463          	beqz	t5,262c <main+0x15c8>
    2628:	03479c23          	sh	s4,56(a5)
    262c:	02812783          	lw	a5,40(sp)
    2630:	02679a23          	sh	t1,52(a5)
    2634:	02812683          	lw	a3,40(sp)
    2638:	f8b0c7b7          	lui	a5,0xf8b0c
    263c:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3418>
    2640:	00c6a703          	lw	a4,12(a3)
    2644:	415787b3          	sub	a5,a5,s5
    2648:	00170713          	addi	a4,a4,1
    264c:	00e6a623          	sw	a4,12(a3)
    2650:	f8b0c6b7          	lui	a3,0xf8b0c
    2654:	ff86a703          	lw	a4,-8(a3) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3418>
    2658:	01412583          	lw	a1,20(sp)
    265c:	ff86a683          	lw	a3,-8(a3)
    2660:	40870733          	sub	a4,a4,s0
    2664:	00e58733          	add	a4,a1,a4
    2668:	00e12a23          	sw	a4,20(sp)
    266c:	01c12703          	lw	a4,28(sp)
    2670:	02812603          	lw	a2,40(sp)
    2674:	01370733          	add	a4,a4,s3
    2678:	00e12e23          	sw	a4,28(sp)
    267c:	02012703          	lw	a4,32(sp)
    2680:	04264603          	lbu	a2,66(a2)
    2684:	00f707b3          	add	a5,a4,a5
    2688:	02f12023          	sw	a5,32(sp)
    268c:	0d760ee3          	beq	a2,s7,2f68 <main+0x1f04>
    2690:	03c12a03          	lw	s4,60(sp)
    2694:	03812623          	sw	s8,44(sp)
    2698:	04812783          	lw	a5,72(sp)
    269c:	00068a93          	mv	s5,a3
    26a0:	00012c23          	sw	zero,24(sp)
    26a4:	3e07a023          	sw	zero,992(a5)
    26a8:	00000d13          	li	s10,0
    26ac:	02012a23          	sw	zero,52(sp)
    26b0:	02012c23          	sw	zero,56(sp)
    26b4:	0d810513          	addi	a0,sp,216
    26b8:	169010ef          	jal	ra,4020 <service_frame>
    26bc:	02812783          	lw	a5,40(sp)
    26c0:	00c7a783          	lw	a5,12(a5)
    26c4:	092784e3          	beq	a5,s2,2f4c <main+0x1ee8>
    26c8:	10c12783          	lw	a5,268(sp)
    26cc:	060798e3          	bnez	a5,2f3c <main+0x1ed8>
    26d0:	0ec12783          	lw	a5,236(sp)
    26d4:	5a078863          	beqz	a5,2c84 <main+0x1c20>
    26d8:	0e812983          	lw	s3,232(sp)
    26dc:	0019c993          	xori	s3,s3,1
    26e0:	07412783          	lw	a5,116(sp)
    26e4:	00899b93          	slli	s7,s3,0x8
    26e8:	11312423          	sw	s3,264(sp)
    26ec:	017787b3          	add	a5,a5,s7
    26f0:	10078713          	addi	a4,a5,256
    26f4:	0007a023          	sw	zero,0(a5)
    26f8:	00478793          	addi	a5,a5,4
    26fc:	fef71ce3          	bne	a4,a5,26f4 <main+0x1690>
    2700:	03000793          	li	a5,48
    2704:	02f987b3          	mul	a5,s3,a5
    2708:	f8b0c737          	lui	a4,0xf8b0c
    270c:	ff872703          	lw	a4,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3418>
    2710:	04e12023          	sw	a4,64(sp)
    2714:	04812703          	lw	a4,72(sp)
    2718:	00f707b3          	add	a5,a4,a5
    271c:	3907a903          	lw	s2,912(a5)
    2720:	3887ad83          	lw	s11,904(a5)
    2724:	05212823          	sw	s2,80(sp)
    2728:	5a0d82e3          	beqz	s11,34cc <main+0x2468>
    272c:	5a0900e3          	beqz	s2,34cc <main+0x2468>
    2730:	02812683          	lw	a3,40(sp)
    2734:	000017b7          	lui	a5,0x1
    2738:	83078793          	addi	a5,a5,-2000 # 830 <CUSTOM2+0x7d5>
    273c:	0346d703          	lhu	a4,52(a3)
    2740:	02070713          	addi	a4,a4,32
    2744:	58e7e4e3          	bltu	a5,a4,34cc <main+0x2468>
    2748:	03c6d703          	lhu	a4,60(a3)
    274c:	00000793          	li	a5,0
    2750:	02070863          	beqz	a4,2780 <main+0x171c>
    2754:	004007b7          	lui	a5,0x400
    2758:	1c078793          	addi	a5,a5,448 # 4001c0 <__freertos_irq_stack_top+0x3e75e0>
    275c:	00f92023          	sw	a5,0(s2)
    2760:	00ff07b7          	lui	a5,0xff0
    2764:	00178793          	addi	a5,a5,1 # ff0001 <__freertos_irq_stack_top+0xfd7421>
    2768:	00f92223          	sw	a5,4(s2)
    276c:	ff0007b7          	lui	a5,0xff000
    2770:	00178793          	addi	a5,a5,1 # ff000001 <__freertos_irq_stack_top+0xfefe7421>
    2774:	00f92623          	sw	a5,12(s2)
    2778:	04412783          	lw	a5,68(sp)
    277c:	00092423          	sw	zero,8(s2)
    2780:	00016837          	lui	a6,0x16
    2784:	00010e37          	lui	t3,0x10
    2788:	b8c80813          	addi	a6,a6,-1140 # 15b8c <game_runtime.c.84adc005+0xd679>
    278c:	00000e93          	li	t4,0
    2790:	00100093          	li	ra,1
    2794:	3bf00393          	li	t2,959
    2798:	2cf00293          	li	t0,719
    279c:	fffe0e13          	addi	t3,t3,-1 # ffff <game_runtime.c.84adc005+0x7aec>
    27a0:	00ff0fb7          	lui	t6,0xff0
    27a4:	0a40006f          	j	2848 <main+0x17e4>
    27a8:	40875713          	srai	a4,a4,0x8
    27ac:	00561893          	slli	a7,a2,0x5
    27b0:	000066b7          	lui	a3,0x6
    27b4:	011d88b3          	add	a7,s11,a7
    27b8:	b8c68693          	addi	a3,a3,-1140 # 5b8c <game>
    27bc:	0088d303          	lhu	t1,8(a7) # fffe2008 <__freertos_irq_stack_top+0xfffc9428>
    27c0:	00a686b3          	add	a3,a3,a0
    27c4:	0046a683          	lw	a3,4(a3)
    27c8:	00135f13          	srli	t5,t1,0x1
    27cc:	41e70733          	sub	a4,a4,t5
    27d0:	7c06c063          	bltz	a3,2f90 <main+0x1f2c>
    27d4:	4086d693          	srai	a3,a3,0x8
    27d8:	00e30333          	add	t1,t1,a4
    27dc:	06605263          	blez	t1,2840 <main+0x17dc>
    27e0:	00a8d883          	lhu	a7,10(a7)
    27e4:	0018d313          	srli	t1,a7,0x1
    27e8:	406686b3          	sub	a3,a3,t1
    27ec:	00d888b3          	add	a7,a7,a3
    27f0:	05105863          	blez	a7,2840 <main+0x17dc>
    27f4:	04e3c663          	blt	t2,a4,2840 <main+0x17dc>
    27f8:	04d2c463          	blt	t0,a3,2840 <main+0x17dc>
    27fc:	000068b7          	lui	a7,0x6
    2800:	b8c88893          	addi	a7,a7,-1140 # 5b8c <game>
    2804:	00a88533          	add	a0,a7,a0
    2808:	01052883          	lw	a7,16(a0)
    280c:	01c77733          	and	a4,a4,t3
    2810:	00479513          	slli	a0,a5,0x4
    2814:	00b89893          	slli	a7,a7,0xb
    2818:	01069693          	slli	a3,a3,0x10
    281c:	00a90533          	add	a0,s2,a0
    2820:	00b8e5b3          	or	a1,a7,a1
    2824:	00d76733          	or	a4,a4,a3
    2828:	01f66633          	or	a2,a2,t6
    282c:	00f52423          	sw	a5,8(a0)
    2830:	00e52023          	sw	a4,0(a0)
    2834:	00c52223          	sw	a2,4(a0)
    2838:	00b52623          	sw	a1,12(a0)
    283c:	00178793          	addi	a5,a5,1
    2840:	001e8e93          	addi	t4,t4,1
    2844:	00280813          	addi	a6,a6,2
    2848:	02812703          	lw	a4,40(sp)
    284c:	03475703          	lhu	a4,52(a4)
    2850:	74eefc63          	bgeu	t4,a4,2fa8 <main+0x1f44>
    2854:	00085583          	lhu	a1,0(a6)
    2858:	00006737          	lui	a4,0x6
    285c:	b8c70713          	addi	a4,a4,-1140 # 5b8c <game>
    2860:	00559513          	slli	a0,a1,0x5
    2864:	00a70733          	add	a4,a4,a0
    2868:	01a74683          	lbu	a3,26(a4)
    286c:	72168a63          	beq	a3,ra,2fa0 <main+0x1f3c>
    2870:	01b74603          	lbu	a2,27(a4)
    2874:	00260613          	addi	a2,a2,2
    2878:	00006737          	lui	a4,0x6
    287c:	b8c70713          	addi	a4,a4,-1140 # 5b8c <game>
    2880:	00a70733          	add	a4,a4,a0
    2884:	00072703          	lw	a4,0(a4)
    2888:	f20750e3          	bgez	a4,27a8 <main+0x1744>
    288c:	fff74713          	not	a4,a4
    2890:	00875713          	srli	a4,a4,0x8
    2894:	fff74713          	not	a4,a4
    2898:	f15ff06f          	j	27ac <main+0x1748>
    289c:	d80f08e3          	beqz	t5,262c <main+0x15c8>
    28a0:	02812783          	lw	a5,40(sp)
    28a4:	03479c23          	sh	s4,56(a5)
    28a8:	d85ff06f          	j	262c <main+0x15c8>
    28ac:	fff78793          	addi	a5,a5,-1
    28b0:	01079793          	slli	a5,a5,0x10
    28b4:	0107d793          	srli	a5,a5,0x10
    28b8:	00006eb7          	lui	t4,0x6
    28bc:	00678633          	add	a2,a5,t1
    28c0:	b8ce8513          	addi	a0,t4,-1140 # 5b8c <game>
    28c4:	00161613          	slli	a2,a2,0x1
    28c8:	00c50633          	add	a2,a0,a2
    28cc:	00065e03          	lhu	t3,0(a2)
    28d0:	05412603          	lw	a2,84(sp)
    28d4:	000e8f93          	mv	t6,t4
    28d8:	005e1513          	slli	a0,t3,0x5
    28dc:	00c70633          	add	a2,a4,a2
    28e0:	b8ce8e93          	addi	t4,t4,-1140
    28e4:	00161613          	slli	a2,a2,0x1
    28e8:	00ae8533          	add	a0,t4,a0
    28ec:	00170e93          	addi	t4,a4,1
    28f0:	b8cf8713          	addi	a4,t6,-1140 # fefb8c <__freertos_irq_stack_top+0xfd6fac>
    28f4:	00c70733          	add	a4,a4,a2
    28f8:	01e71023          	sh	t5,0(a4)
    28fc:	010e9713          	slli	a4,t4,0x10
    2900:	01c69023          	sh	t3,0(a3)
    2904:	01051c23          	sh	a6,24(a0)
    2908:	00058f23          	sb	zero,30(a1)
    290c:	00a88893          	addi	a7,a7,10
    2910:	01075713          	srli	a4,a4,0x10
    2914:	00100613          	li	a2,1
    2918:	f54ff06f          	j	206c <main+0x1008>
    291c:	000027b7          	lui	a5,0x2
    2920:	90078713          	addi	a4,a5,-1792 # 1900 <main+0x89c>
    2924:	01577463          	bgeu	a4,s5,292c <main+0x18c8>
    2928:	00070a93          	mv	s5,a4
    292c:	06400793          	li	a5,100
    2930:	00faf463          	bgeu	s5,a5,2938 <main+0x18d4>
    2934:	06400a93          	li	s5,100
    2938:	01e00b13          	li	s6,30
    293c:	036a7b33          	remu	s6,s4,s6
    2940:	080b1063          	bnez	s6,29c0 <main+0x195c>
    2944:	06400813          	li	a6,100
    2948:	030ad833          	divu	a6,s5,a6
    294c:	05512c23          	sw	s5,88(sp)
    2950:	0f100893          	li	a7,241
    2954:	000a0a93          	mv	s5,s4
    2958:	00098a13          	mv	s4,s3
    295c:	00048993          	mv	s3,s1
    2960:	00080493          	mv	s1,a6
    2964:	02812803          	lw	a6,40(sp)
    2968:	00400713          	li	a4,4
    296c:	06000693          	li	a3,96
    2970:	00482783          	lw	a5,4(a6)
    2974:	04000593          	li	a1,64
    2978:	00000513          	li	a0,0
    297c:	00d79613          	slli	a2,a5,0xd
    2980:	00c7c7b3          	xor	a5,a5,a2
    2984:	0117d613          	srli	a2,a5,0x11
    2988:	00c7c7b3          	xor	a5,a5,a2
    298c:	00579613          	slli	a2,a5,0x5
    2990:	00c7c7b3          	xor	a5,a5,a2
    2994:	00f82223          	sw	a5,4(a6)
    2998:	0317f7b3          	remu	a5,a5,a7
    299c:	001b0b13          	addi	s6,s6,1
    29a0:	16878613          	addi	a2,a5,360
    29a4:	360010ef          	jal	ra,3d04 <emit.constprop.0>
    29a8:	0f100893          	li	a7,241
    29ac:	fa9b1ce3          	bne	s6,s1,2964 <main+0x1900>
    29b0:	00098493          	mv	s1,s3
    29b4:	000a0993          	mv	s3,s4
    29b8:	000a8a13          	mv	s4,s5
    29bc:	05812a83          	lw	s5,88(sp)
    29c0:	03c00b13          	li	s6,60
    29c4:	036a7b33          	remu	s6,s4,s6
    29c8:	060b1c63          	bnez	s6,2a40 <main+0x19dc>
    29cc:	00700793          	li	a5,7
    29d0:	02fa87b3          	mul	a5,s5,a5
    29d4:	06400693          	li	a3,100
    29d8:	05412c23          	sw	s4,88(sp)
    29dc:	07512023          	sw	s5,96(sp)
    29e0:	00048a13          	mv	s4,s1
    29e4:	00098a93          	mv	s5,s3
    29e8:	03000893          	li	a7,48
    29ec:	00090993          	mv	s3,s2
    29f0:	02d7d7b3          	divu	a5,a5,a3
    29f4:	fff78813          	addi	a6,a5,-1
    29f8:	00078493          	mv	s1,a5
    29fc:	00080913          	mv	s2,a6
    2a00:	031b05b3          	mul	a1,s6,a7
    2a04:	00300713          	li	a4,3
    2a08:	07000693          	li	a3,112
    2a0c:	1e000613          	li	a2,480
    2a10:	00100513          	li	a0,1
    2a14:	001b0b13          	addi	s6,s6,1
    2a18:	0325d5b3          	divu	a1,a1,s2
    2a1c:	02858593          	addi	a1,a1,40
    2a20:	2e4010ef          	jal	ra,3d04 <emit.constprop.0>
    2a24:	03000893          	li	a7,48
    2a28:	fc9b1ce3          	bne	s6,s1,2a00 <main+0x199c>
    2a2c:	00098913          	mv	s2,s3
    2a30:	000a0493          	mv	s1,s4
    2a34:	000a8993          	mv	s3,s5
    2a38:	05812a03          	lw	s4,88(sp)
    2a3c:	06012a83          	lw	s5,96(sp)
    2a40:	05a00813          	li	a6,90
    2a44:	030a7833          	remu	a6,s4,a6
    2a48:	08081863          	bnez	a6,2ad8 <main+0x1a74>
    2a4c:	004a9893          	slli	a7,s5,0x4
    2a50:	06400793          	li	a5,100
    2a54:	02f8d8b3          	divu	a7,a7,a5
    2a58:	02812703          	lw	a4,40(sp)
    2a5c:	05412c23          	sw	s4,88(sp)
    2a60:	07512023          	sw	s5,96(sp)
    2a64:	00472783          	lw	a5,4(a4)
    2a68:	00048a13          	mv	s4,s1
    2a6c:	00098a93          	mv	s5,s3
    2a70:	00d79693          	slli	a3,a5,0xd
    2a74:	00d7c7b3          	xor	a5,a5,a3
    2a78:	0117d693          	srli	a3,a5,0x11
    2a7c:	00d7c7b3          	xor	a5,a5,a3
    2a80:	00579693          	slli	a3,a5,0x5
    2a84:	00d7c7b3          	xor	a5,a5,a3
    2a88:	00090993          	mv	s3,s2
    2a8c:	00f72223          	sw	a5,4(a4)
    2a90:	0ff7fb13          	zext.b	s6,a5
    2a94:	00080493          	mv	s1,a6
    2a98:	00088913          	mv	s2,a7
    2a9c:	00849593          	slli	a1,s1,0x8
    2aa0:	0325d5b3          	divu	a1,a1,s2
    2aa4:	00148493          	addi	s1,s1,1
    2aa8:	00200713          	li	a4,2
    2aac:	0a000693          	li	a3,160
    2ab0:	1e000613          	li	a2,480
    2ab4:	00200513          	li	a0,2
    2ab8:	016585b3          	add	a1,a1,s6
    2abc:	248010ef          	jal	ra,3d04 <emit.constprop.0>
    2ac0:	fc991ee3          	bne	s2,s1,2a9c <main+0x1a38>
    2ac4:	00098913          	mv	s2,s3
    2ac8:	000a0493          	mv	s1,s4
    2acc:	000a8993          	mv	s3,s5
    2ad0:	05812a03          	lw	s4,88(sp)
    2ad4:	06012a83          	lw	s5,96(sp)
    2ad8:	00600793          	li	a5,6
    2adc:	02fa77b3          	remu	a5,s4,a5
    2ae0:	e4079c63          	bnez	a5,2138 <main+0x10d4>
    2ae4:	06400693          	li	a3,100
    2ae8:	02dadab3          	divu	s5,s5,a3
    2aec:	00500693          	li	a3,5
    2af0:	02da0b33          	mul	s6,s4,a3
    2af4:	00078a13          	mv	s4,a5
    2af8:	008a1593          	slli	a1,s4,0x8
    2afc:	00300713          	li	a4,3
    2b00:	001a0a13          	addi	s4,s4,1
    2b04:	09000693          	li	a3,144
    2b08:	1e000613          	li	a2,480
    2b0c:	00300513          	li	a0,3
    2b10:	0355d5b3          	divu	a1,a1,s5
    2b14:	016585b3          	add	a1,a1,s6
    2b18:	1ec010ef          	jal	ra,3d04 <emit.constprop.0>
    2b1c:	fd5a1ee3          	bne	s4,s5,2af8 <main+0x1a94>
    2b20:	e18ff06f          	j	2138 <main+0x10d4>
    2b24:	00000793          	li	a5,0
    2b28:	00000993          	li	s3,0
    2b2c:	b25ff06f          	j	2650 <main+0x15ec>
    2b30:	000b9a63          	bnez	s7,2b44 <main+0x1ae0>
    2b34:	02812783          	lw	a5,40(sp)
    2b38:	0437c703          	lbu	a4,67(a5)
    2b3c:	00100793          	li	a5,1
    2b40:	c4f71e63          	bne	a4,a5,1f9c <main+0xf38>
    2b44:	f8b0c737          	lui	a4,0xf8b0c
    2b48:	ff872783          	lw	a5,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3418>
    2b4c:	ff872703          	lw	a4,-8(a4)
    2b50:	01412703          	lw	a4,20(sp)
    2b54:	408787b3          	sub	a5,a5,s0
    2b58:	fffd0d13          	addi	s10,s10,-1
    2b5c:	00f707b3          	add	a5,a4,a5
    2b60:	00f12a23          	sw	a5,20(sp)
    2b64:	180d06e3          	beqz	s10,34f0 <main+0x248c>
    2b68:	00000993          	li	s3,0
    2b6c:	b84ff06f          	j	1ef0 <main+0xe8c>
    2b70:	000107b7          	lui	a5,0x10
    2b74:	00f907b3          	add	a5,s2,a5
    2b78:	0005c737          	lui	a4,0x5c
    2b7c:	00100b13          	li	s6,1
    2b80:	8ef762e3          	bltu	a4,a5,2464 <main+0x1400>
    2b84:	8d1ff06f          	j	2454 <main+0x13f0>
    2b88:	b20b06e3          	beqz	s6,26b4 <main+0x1650>
    2b8c:	04412b03          	lw	s6,68(sp)
    2b90:	b08ff06f          	j	1e98 <main+0xe34>
    2b94:	00800513          	li	a0,8
    2b98:	464010ef          	jal	ra,3ffc <stop>
    2b9c:	00700513          	li	a0,7
    2ba0:	45c010ef          	jal	ra,3ffc <stop>
    2ba4:	00600513          	li	a0,6
    2ba8:	454010ef          	jal	ra,3ffc <stop>
    2bac:	03c12a03          	lw	s4,60(sp)
    2bb0:	0006a783          	lw	a5,0(a3)
    2bb4:	0446d583          	lhu	a1,68(a3)
    2bb8:	0466c603          	lbu	a2,70(a3)
    2bbc:	03812623          	sw	s8,44(sp)
    2bc0:	00000713          	li	a4,0
    2bc4:	000066b7          	lui	a3,0x6
    2bc8:	b8c68693          	addi	a3,a3,-1140 # 5b8c <game>
    2bcc:	00e686b3          	add	a3,a3,a4
    2bd0:	00068023          	sb	zero,0(a3)
    2bd4:	08012683          	lw	a3,128(sp)
    2bd8:	00170713          	addi	a4,a4,1 # 5c001 <__freertos_irq_stack_top+0x43421>
    2bdc:	fed714e3          	bne	a4,a3,2bc4 <main+0x1b60>
    2be0:	02812703          	lw	a4,40(sp)
    2be4:	00f72023          	sw	a5,0(a4)
    2be8:	00079463          	bnez	a5,2bf0 <main+0x1b8c>
    2bec:	00100793          	li	a5,1
    2bf0:	02812703          	lw	a4,40(sp)
    2bf4:	fff00693          	li	a3,-1
    2bf8:	00f72223          	sw	a5,4(a4)
    2bfc:	000017b7          	lui	a5,0x1
    2c00:	80078793          	addi	a5,a5,-2048 # 800 <CUSTOM2+0x7a5>
    2c04:	02f71b23          	sh	a5,54(a4)
    2c08:	000177b7          	lui	a5,0x17
    2c0c:	b8c78713          	addi	a4,a5,-1140 # 16b8c <game_runtime.c.84adc005+0xe679>
    2c10:	7ff00793          	li	a5,2047
    2c14:	00f71023          	sh	a5,0(a4)
    2c18:	fff78793          	addi	a5,a5,-1
    2c1c:	00270713          	addi	a4,a4,2
    2c20:	fed79ae3          	bne	a5,a3,2c14 <main+0x1bb0>
    2c24:	02812503          	lw	a0,40(sp)
    2c28:	f8b0c737          	lui	a4,0xf8b0c
    2c2c:	ff872783          	lw	a5,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3418>
    2c30:	ff872683          	lw	a3,-8(a4)
    2c34:	0001e737          	lui	a4,0x1e
    2c38:	02e52623          	sw	a4,44(a0)
    2c3c:	00024737          	lui	a4,0x24
    2c40:	02e52823          	sw	a4,48(a0)
    2c44:	30300713          	li	a4,771
    2c48:	04e51023          	sh	a4,64(a0)
    2c4c:	02800713          	li	a4,40
    2c50:	02e51e23          	sh	a4,60(a0)
    2c54:	01412703          	lw	a4,20(sp)
    2c58:	408787b3          	sub	a5,a5,s0
    2c5c:	01b52823          	sw	s11,16(a0)
    2c60:	00f707b3          	add	a5,a4,a5
    2c64:	04b51223          	sh	a1,68(a0)
    2c68:	04c50323          	sb	a2,70(a0)
    2c6c:	00f12a23          	sw	a5,20(sp)
    2c70:	a29ff06f          	j	2698 <main+0x1634>
    2c74:	00c007b7          	lui	a5,0xc00
    2c78:	00100713          	li	a4,1
    2c7c:	00e7a823          	sw	a4,16(a5) # c00010 <__freertos_irq_stack_top+0xbe7430>
    2c80:	ac8ff06f          	j	1f48 <main+0xee4>
    2c84:	10412983          	lw	s3,260(sp)
    2c88:	0019f993          	andi	s3,s3,1
    2c8c:	a55ff06f          	j	26e0 <main+0x167c>
    2c90:	fff00793          	li	a5,-1
    2c94:	00fb2023          	sw	a5,0(s6)
    2c98:	01fa7793          	andi	a5,s4,31
    2c9c:	01c79a63          	bne	a5,t3,2cb0 <main+0x1c4c>
    2ca0:	0d810513          	addi	a0,sp,216
    2ca4:	37c010ef          	jal	ra,4020 <service_frame>
    2ca8:	00100893          	li	a7,1
    2cac:	01f00e13          	li	t3,31
    2cb0:	001a0a13          	addi	s4,s4,1
    2cb4:	008b0b13          	addi	s6,s6,8
    2cb8:	01090913          	addi	s2,s2,16
    2cbc:	149a0ee3          	beq	s4,s1,3618 <main+0x25b4>
    2cc0:	000a0863          	beqz	s4,2cd0 <main+0x1c6c>
    2cc4:	00892703          	lw	a4,8(s2)
    2cc8:	ff892783          	lw	a5,-8(s2)
    2ccc:	08f762e3          	bltu	a4,a5,3550 <main+0x24ec>
    2cd0:	00495783          	lhu	a5,4(s2)
    2cd4:	06012703          	lw	a4,96(sp)
    2cd8:	06e7fce3          	bgeu	a5,a4,3550 <main+0x24ec>
    2cdc:	00794383          	lbu	t2,7(s2)
    2ce0:	0678e8e3          	bltu	a7,t2,3550 <main+0x24ec>
    2ce4:	00579713          	slli	a4,a5,0x5
    2ce8:	00ed8733          	add	a4,s11,a4
    2cec:	06fe66e3          	bltu	t3,a5,3558 <main+0x24f4>
    2cf0:	00f897b3          	sll	a5,a7,a5
    2cf4:	0137f6b3          	and	a3,a5,s3
    2cf8:	060682e3          	beqz	a3,355c <main+0x24f8>
    2cfc:	00875503          	lhu	a0,8(a4) # 24008 <__freertos_irq_stack_top+0xb428>
    2d00:	00a75683          	lhu	a3,10(a4)
    2d04:	00091783          	lh	a5,0(s2)
    2d08:	00291f83          	lh	t6,2(s2)
    2d0c:	00078f13          	mv	t5,a5
    2d10:	0007d463          	bgez	a5,2d18 <main+0x1cb4>
    2d14:	00000f13          	li	t5,0
    2d18:	00f507b3          	add	a5,a0,a5
    2d1c:	50000513          	li	a0,1280
    2d20:	00f55463          	bge	a0,a5,2d28 <main+0x1cc4>
    2d24:	50000793          	li	a5,1280
    2d28:	f6ff54e3          	bge	t5,a5,2c90 <main+0x1c2c>
    2d2c:	000f8513          	mv	a0,t6
    2d30:	000fd463          	bgez	t6,2d38 <main+0x1cd4>
    2d34:	00000513          	li	a0,0
    2d38:	01f686b3          	add	a3,a3,t6
    2d3c:	2d000f93          	li	t6,720
    2d40:	00dfd463          	bge	t6,a3,2d48 <main+0x1ce4>
    2d44:	2d000693          	li	a3,720
    2d48:	f4d554e3          	bge	a0,a3,2c90 <main+0x1c2c>
    2d4c:	40a680b3          	sub	ra,a3,a0
    2d50:	41e782b3          	sub	t0,a5,t5
    2d54:	02128fb3          	mul	t6,t0,ra
    2d58:	021292b3          	mulh	t0,t0,ra
    2d5c:	01fc0fb3          	add	t6,s8,t6
    2d60:	018fb0b3          	sltu	ra,t6,s8
    2d64:	000f8c13          	mv	s8,t6
    2d68:	005c82b3          	add	t0,s9,t0
    2d6c:	00508cb3          	add	s9,ra,t0
    2d70:	0a0380e3          	beqz	t2,3610 <main+0x25ac>
    2d74:	00694f83          	lbu	t6,6(s2)
    2d78:	00e74703          	lbu	a4,14(a4)
    2d7c:	00277713          	andi	a4,a4,2
    2d80:	00070463          	beqz	a4,2d88 <main+0x1d24>
    2d84:	f00f86e3          	beqz	t6,2c90 <main+0x1c2c>
    2d88:	006f5f13          	srli	t5,t5,0x6
    2d8c:	00655513          	srli	a0,a0,0x6
    2d90:	fff68713          	addi	a4,a3,-1
    2d94:	fff78793          	addi	a5,a5,-1
    2d98:	0067d793          	srli	a5,a5,0x6
    2d9c:	00675713          	srli	a4,a4,0x6
    2da0:	41e886b3          	sub	a3,a7,t5
    2da4:	40a882b3          	sub	t0,a7,a0
    2da8:	00e282b3          	add	t0,t0,a4
    2dac:	00f686b3          	add	a3,a3,a5
    2db0:	02568fb3          	mul	t6,a3,t0
    2db4:	01079093          	slli	ra,a5,0x10
    2db8:	01071393          	slli	t2,a4,0x10
    2dbc:	01e0e0b3          	or	ra,ra,t5
    2dc0:	00a3e3b3          	or	t2,t2,a0
    2dc4:	001b2023          	sw	ra,0(s6)
    2dc8:	007b2223          	sw	t2,4(s6)
    2dcc:	0256b6b3          	mulhu	a3,a3,t0
    2dd0:	01fa8fb3          	add	t6,s5,t6
    2dd4:	015fb2b3          	sltu	t0,t6,s5
    2dd8:	000f8a93          	mv	s5,t6
    2ddc:	00db86b3          	add	a3,s7,a3
    2de0:	00d28bb3          	add	s7,t0,a3
    2de4:	000b9663          	bnez	s7,2df0 <main+0x1d8c>
    2de8:	000086b7          	lui	a3,0x8
    2dec:	7df6f863          	bgeu	a3,t6,35bc <main+0x2558>
    2df0:	03012983          	lw	s3,48(sp)
    2df4:	03000793          	li	a5,48
    2df8:	04812703          	lw	a4,72(sp)
    2dfc:	02f987b3          	mul	a5,s3,a5
    2e00:	05012583          	lw	a1,80(sp)
    2e04:	00048613          	mv	a2,s1
    2e08:	000d8513          	mv	a0,s11
    2e0c:	03c12b83          	lw	s7,60(sp)
    2e10:	00040a93          	mv	s5,s0
    2e14:	00f707b3          	add	a5,a4,a5
    2e18:	3a078323          	sb	zero,934(a5)
    2e1c:	4f9000ef          	jal	ra,3b14 <work_size>
    2e20:	00050793          	mv	a5,a0
    2e24:	03000713          	li	a4,48
    2e28:	02e989b3          	mul	s3,s3,a4
    2e2c:	f8b0c637          	lui	a2,0xf8b0c
    2e30:	ff862683          	lw	a3,-8(a2) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3418>
    2e34:	05812503          	lw	a0,88(sp)
    2e38:	04812583          	lw	a1,72(sp)
    2e3c:	02812703          	lw	a4,40(sp)
    2e40:	40a686b3          	sub	a3,a3,a0
    2e44:	01412503          	lw	a0,20(sp)
    2e48:	00c72903          	lw	s2,12(a4)
    2e4c:	01758733          	add	a4,a1,s7
    2e50:	013589b3          	add	s3,a1,s3
    2e54:	18d72c23          	sw	a3,408(a4)
    2e58:	3a09a683          	lw	a3,928(s3)
    2e5c:	0aa72c23          	sw	a0,184(a4)
    2e60:	01c12503          	lw	a0,28(sp)
    2e64:	0ad72823          	sw	a3,176(a4)
    2e68:	02012683          	lw	a3,32(sp)
    2e6c:	0aa72e23          	sw	a0,188(a4)
    2e70:	05c12503          	lw	a0,92(sp)
    2e74:	0b272223          	sw	s2,164(a4)
    2e78:	0a972623          	sw	s1,172(a4)
    2e7c:	0af72a23          	sw	a5,180(a4)
    2e80:	0cd72023          	sw	a3,192(a4)
    2e84:	ff862683          	lw	a3,-8(a2)
    2e88:	0ca72c23          	sw	a0,216(a4)
    2e8c:	04012503          	lw	a0,64(sp)
    2e90:	3305a603          	lw	a2,816(a1)
    2e94:	40a686b3          	sub	a3,a3,a0
    2e98:	0cd72223          	sw	a3,196(a4)
    2e9c:	04060863          	beqz	a2,2eec <main+0x1e88>
    2ea0:	3345a503          	lw	a0,820(a1)
    2ea4:	3385a683          	lw	a3,824(a1)
    2ea8:	33c5a703          	lw	a4,828(a1)
    2eac:	02a78633          	mul	a2,a5,a0
    2eb0:	00e68733          	add	a4,a3,a4
    2eb4:	00d735b3          	sltu	a1,a4,a3
    2eb8:	02a7b7b3          	mulhu	a5,a5,a0
    2ebc:	0ff60693          	addi	a3,a2,255
    2ec0:	00c6b633          	sltu	a2,a3,a2
    2ec4:	0086d693          	srli	a3,a3,0x8
    2ec8:	00f60633          	add	a2,a2,a5
    2ecc:	01861793          	slli	a5,a2,0x18
    2ed0:	00d7e6b3          	or	a3,a5,a3
    2ed4:	00e687b3          	add	a5,a3,a4
    2ed8:	00865613          	srli	a2,a2,0x8
    2edc:	00d7b733          	sltu	a4,a5,a3
    2ee0:	00b606b3          	add	a3,a2,a1
    2ee4:	00d70733          	add	a4,a4,a3
    2ee8:	00070463          	beqz	a4,2ef0 <main+0x1e8c>
    2eec:	fff00793          	li	a5,-1
    2ef0:	04812703          	lw	a4,72(sp)
    2ef4:	01770bb3          	add	s7,a4,s7
    2ef8:	02812703          	lw	a4,40(sp)
    2efc:	0cfbaa23          	sw	a5,212(s7)
    2f00:	f8b0c7b7          	lui	a5,0xf8b0c
    2f04:	04274a03          	lbu	s4,66(a4)
    2f08:	04374483          	lbu	s1,67(a4)
    2f0c:	ff87a703          	lw	a4,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3418>
    2f10:	0ff0000f          	fence
    2f14:	0000500f          	.word	0x0000500f
    2f18:	0ff0000f          	fence
    2f1c:	ff87a783          	lw	a5,-8(a5)
    2f20:	00100693          	li	a3,1
    2f24:	10d12623          	sw	a3,268(sp)
    2f28:	40e787b3          	sub	a5,a5,a4
    2f2c:	18fbae23          	sw	a5,412(s7)
    2f30:	02012023          	sw	zero,32(sp)
    2f34:	00012e23          	sw	zero,28(sp)
    2f38:	00012a23          	sw	zero,20(sp)
    2f3c:	0d810513          	addi	a0,sp,216
    2f40:	0e0010ef          	jal	ra,4020 <service_frame>
    2f44:	000a8993          	mv	s3,s5
    2f48:	e99fe06f          	j	1de0 <main+0xd7c>
    2f4c:	02812783          	lw	a5,40(sp)
    2f50:	0427c783          	lbu	a5,66(a5)
    2f54:	f7479a63          	bne	a5,s4,26c8 <main+0x1664>
    2f58:	02812783          	lw	a5,40(sp)
    2f5c:	0437c783          	lbu	a5,67(a5)
    2f60:	f6979463          	bne	a5,s1,26c8 <main+0x1664>
    2f64:	fd9ff06f          	j	2f3c <main+0x1ed8>
    2f68:	fffd0d13          	addi	s10,s10,-1
    2f6c:	bf9ff06f          	j	2b64 <main+0x1b00>
    2f70:	560e0a63          	beqz	t3,34e4 <main+0x2480>
    2f74:	02812783          	lw	a5,40(sp)
    2f78:	03179e23          	sh	a7,60(a5)
    2f7c:	540b0c63          	beqz	s6,34d4 <main+0x2470>
    2f80:	0107aa23          	sw	a6,20(a5)
    2f84:	ea0f0863          	beqz	t5,2634 <main+0x15d0>
    2f88:	03479c23          	sh	s4,56(a5)
    2f8c:	ea8ff06f          	j	2634 <main+0x15d0>
    2f90:	fff6c693          	not	a3,a3
    2f94:	0086d693          	srli	a3,a3,0x8
    2f98:	fff6c693          	not	a3,a3
    2f9c:	83dff06f          	j	27d8 <main+0x1774>
    2fa0:	00600613          	li	a2,6
    2fa4:	8d5ff06f          	j	2878 <main+0x1814>
    2fa8:	02812683          	lw	a3,40(sp)
    2fac:	0436c703          	lbu	a4,67(a3) # 8043 <game_visual.c.c3b531ef+0x36e>
    2fb0:	08071663          	bnez	a4,303c <main+0x1fd8>
    2fb4:	0466c703          	lbu	a4,70(a3)
    2fb8:	00071c63          	bnez	a4,2fd0 <main+0x1f6c>
    2fbc:	0386d703          	lhu	a4,56(a3)
    2fc0:	00070863          	beqz	a4,2fd0 <main+0x1f6c>
    2fc4:	00c6a703          	lw	a4,12(a3)
    2fc8:	00477713          	andi	a4,a4,4
    2fcc:	06071863          	bnez	a4,303c <main+0x1fd8>
    2fd0:	02812703          	lw	a4,40(sp)
    2fd4:	00479613          	slli	a2,a5,0x4
    2fd8:	00c90633          	add	a2,s2,a2
    2fdc:	02c72703          	lw	a4,44(a4)
    2fe0:	40875693          	srai	a3,a4,0x8
    2fe4:	00075863          	bgez	a4,2ff4 <main+0x1f90>
    2fe8:	fff74713          	not	a4,a4
    2fec:	00875713          	srli	a4,a4,0x8
    2ff0:	fff74693          	not	a3,a4
    2ff4:	02812703          	lw	a4,40(sp)
    2ff8:	ff068693          	addi	a3,a3,-16
    2ffc:	03072703          	lw	a4,48(a4)
    3000:	4a074e63          	bltz	a4,34bc <main+0x2458>
    3004:	40875713          	srai	a4,a4,0x8
    3008:	ff070713          	addi	a4,a4,-16
    300c:	01069693          	slli	a3,a3,0x10
    3010:	01071713          	slli	a4,a4,0x10
    3014:	0106d693          	srli	a3,a3,0x10
    3018:	00d76733          	or	a4,a4,a3
    301c:	00e62023          	sw	a4,0(a2)
    3020:	00ff0737          	lui	a4,0xff0
    3024:	00e62223          	sw	a4,4(a2)
    3028:	ff000737          	lui	a4,0xff000
    302c:	00270713          	addi	a4,a4,2 # ff000002 <__freertos_irq_stack_top+0xfefe7422>
    3030:	00f62423          	sw	a5,8(a2)
    3034:	00e62623          	sw	a4,12(a2)
    3038:	00178793          	addi	a5,a5,1
    303c:	00ff0537          	lui	a0,0xff0
    3040:	ff000637          	lui	a2,0xff000
    3044:	00479713          	slli	a4,a5,0x4
    3048:	00e90733          	add	a4,s2,a4
    304c:	00360693          	addi	a3,a2,3 # ff000003 <__freertos_irq_stack_top+0xfefe7423>
    3050:	01550593          	addi	a1,a0,21 # ff0015 <__freertos_irq_stack_top+0xfd7435>
    3054:	3c000813          	li	a6,960
    3058:	01072023          	sw	a6,0(a4)
    305c:	00f72423          	sw	a5,8(a4)
    3060:	00d72623          	sw	a3,12(a4)
    3064:	00b72223          	sw	a1,4(a4)
    3068:	00178793          	addi	a5,a5,1
    306c:	00000693          	li	a3,0
    3070:	01800893          	li	a7,24
    3074:	00280837          	lui	a6,0x280
    3078:	00750513          	addi	a0,a0,7
    307c:	01060613          	addi	a2,a2,16
    3080:	02c0006f          	j	30ac <main+0x2048>
    3084:	03168733          	mul	a4,a3,a7
    3088:	00c68e33          	add	t3,a3,a2
    308c:	00f32423          	sw	a5,8(t1) # 8008 <game_visual.c.c3b531ef+0x333>
    3090:	00a32223          	sw	a0,4(t1)
    3094:	01c32623          	sw	t3,12(t1)
    3098:	00058793          	mv	a5,a1
    309c:	00168693          	addi	a3,a3,1
    30a0:	3e870713          	addi	a4,a4,1000
    30a4:	01076733          	or	a4,a4,a6
    30a8:	00e32023          	sw	a4,0(t1)
    30ac:	02812703          	lw	a4,40(sp)
    30b0:	00178593          	addi	a1,a5,1
    30b4:	04074e03          	lbu	t3,64(a4)
    30b8:	00479713          	slli	a4,a5,0x4
    30bc:	01270333          	add	t1,a4,s2
    30c0:	fdc6e2e3          	bltu	a3,t3,3084 <main+0x2020>
    30c4:	00ff08b7          	lui	a7,0xff0
    30c8:	ff000837          	lui	a6,0xff000
    30cc:	00000613          	li	a2,0
    30d0:	01800e13          	li	t3,24
    30d4:	00500337          	lui	t1,0x500
    30d8:	00888893          	addi	a7,a7,8 # ff0008 <__freertos_irq_stack_top+0xfd7428>
    30dc:	02080813          	addi	a6,a6,32 # ff000020 <__freertos_irq_stack_top+0xfefe7440>
    30e0:	0340006f          	j	3114 <main+0x20b0>
    30e4:	03c606b3          	mul	a3,a2,t3
    30e8:	01060eb3          	add	t4,a2,a6
    30ec:	00f52423          	sw	a5,8(a0)
    30f0:	00459713          	slli	a4,a1,0x4
    30f4:	00058793          	mv	a5,a1
    30f8:	01152223          	sw	a7,4(a0)
    30fc:	01d52623          	sw	t4,12(a0)
    3100:	00158593          	addi	a1,a1,1
    3104:	00160613          	addi	a2,a2,1
    3108:	3e868693          	addi	a3,a3,1000
    310c:	0066e6b3          	or	a3,a3,t1
    3110:	00d52023          	sw	a3,0(a0)
    3114:	02812683          	lw	a3,40(sp)
    3118:	00e90533          	add	a0,s2,a4
    311c:	0416c683          	lbu	a3,65(a3)
    3120:	fcd662e3          	bltu	a2,a3,30e4 <main+0x2080>
    3124:	02812683          	lw	a3,40(sp)
    3128:	000f4f37          	lui	t5,0xf4
    312c:	00010eb7          	lui	t4,0x10
    3130:	0186a583          	lw	a1,24(a3)
    3134:	0146a503          	lw	a0,20(a3)
    3138:	03c6d603          	lhu	a2,60(a3)
    313c:	0cb12223          	sw	a1,196(sp)
    3140:	010005b7          	lui	a1,0x1000
    3144:	ff0006b7          	lui	a3,0xff000
    3148:	fd058593          	addi	a1,a1,-48 # ffffd0 <__freertos_irq_stack_top+0xfe73f0>
    314c:	0ca12023          	sw	a0,192(sp)
    3150:	0cc12423          	sw	a2,200(sp)
    3154:	0c010293          	addi	t0,sp,192
    3158:	00880fb7          	lui	t6,0x880
    315c:	03068513          	addi	a0,a3,48 # ff000030 <__freertos_irq_stack_top+0xfefe7450>
    3160:	00b785b3          	add	a1,a5,a1
    3164:	240f0f13          	addi	t5,t5,576 # f4240 <__freertos_irq_stack_top+0xdb660>
    3168:	00018a37          	lui	s4,0x18
    316c:	fffe8e93          	addi	t4,t4,-1 # ffff <game_runtime.c.84adc005+0x7aec>
    3170:	00ff04b7          	lui	s1,0xff0
    3174:	00a00093          	li	ra,10
    3178:	44800b13          	li	s6,1096
    317c:	00280c37          	lui	s8,0x280
    3180:	04268c93          	addi	s9,a3,66
    3184:	0002a803          	lw	a6,0(t0)
    3188:	00a58e33          	add	t3,a1,a0
    318c:	00050393          	mv	t2,a0
    3190:	03e87833          	remu	a6,a6,t5
    3194:	3e800313          	li	t1,1000
    3198:	6a0a0893          	addi	a7,s4,1696 # 186a0 <_end+0xac8>
    319c:	004e1613          	slli	a2,t3,0x4
    31a0:	01260633          	add	a2,a2,s2
    31a4:	01f366b3          	or	a3,t1,t6
    31a8:	00d62023          	sw	a3,0(a2)
    31ac:	01c62423          	sw	t3,8(a2)
    31b0:	00762623          	sw	t2,12(a2)
    31b4:	01030313          	addi	t1,t1,16 # 500010 <__freertos_irq_stack_top+0x4e7430>
    31b8:	001e0e13          	addi	t3,t3,1
    31bc:	00138393          	addi	t2,t2,1 # 40001 <__freertos_irq_stack_top+0x27421>
    31c0:	031856b3          	divu	a3,a6,a7
    31c4:	00968693          	addi	a3,a3,9
    31c8:	01d6f6b3          	and	a3,a3,t4
    31cc:	0096e6b3          	or	a3,a3,s1
    31d0:	00d62223          	sw	a3,4(a2)
    31d4:	03187833          	remu	a6,a6,a7
    31d8:	0218d8b3          	divu	a7,a7,ra
    31dc:	fd6310e3          	bne	t1,s6,319c <main+0x2138>
    31e0:	00650513          	addi	a0,a0,6
    31e4:	00428293          	addi	t0,t0,4
    31e8:	018f8fb3          	add	t6,t6,s8
    31ec:	f9951ce3          	bne	a0,s9,3184 <main+0x2120>
    31f0:	02812603          	lw	a2,40(sp)
    31f4:	01278493          	addi	s1,a5,18
    31f8:	04264683          	lbu	a3,66(a2)
    31fc:	34069263          	bnez	a3,3540 <main+0x24dc>
    3200:	04364603          	lbu	a2,67(a2)
    3204:	00100693          	li	a3,1
    3208:	2ed60e63          	beq	a2,a3,3504 <main+0x24a0>
    320c:	00449793          	slli	a5,s1,0x4
    3210:	01400737          	lui	a4,0x1400
    3214:	00f907b3          	add	a5,s2,a5
    3218:	3e870713          	addi	a4,a4,1000 # 14003e8 <__freertos_irq_stack_top+0x13e7808>
    321c:	00e7a023          	sw	a4,0(a5)
    3220:	00ff0737          	lui	a4,0xff0
    3224:	01670713          	addi	a4,a4,22 # ff0016 <__freertos_irq_stack_top+0xfd7436>
    3228:	00e7a223          	sw	a4,4(a5)
    322c:	ff000737          	lui	a4,0xff000
    3230:	06170713          	addi	a4,a4,97 # ff000061 <__freertos_irq_stack_top+0xfefe7481>
    3234:	0097a423          	sw	s1,8(a5)
    3238:	00e7a623          	sw	a4,12(a5)
    323c:	00148493          	addi	s1,s1,1 # ff0001 <__freertos_irq_stack_top+0xfd7421>
    3240:	2804c663          	bltz	s1,34cc <main+0x2468>
    3244:	02812783          	lw	a5,40(sp)
    3248:	04812603          	lw	a2,72(sp)
    324c:	0347d703          	lhu	a4,52(a5)
    3250:	0447d683          	lhu	a3,68(a5)
    3254:	017607b3          	add	a5,a2,s7
    3258:	18e7a423          	sw	a4,392(a5)
    325c:	18d7a623          	sw	a3,396(a5)
    3260:	000017b7          	lui	a5,0x1
    3264:	34e62a23          	sw	a4,852(a2)
    3268:	87278793          	addi	a5,a5,-1934 # 872 <CUSTOM2+0x817>
    326c:	2697c063          	blt	a5,s1,34cc <main+0x2468>
    3270:	409787b3          	sub	a5,a5,s1
    3274:	04100693          	li	a3,65
    3278:	24f6fa63          	bgeu	a3,a5,34cc <main+0x2468>
    327c:	00060793          	mv	a5,a2
    3280:	3587a683          	lw	a3,856(a5)
    3284:	3487a503          	lw	a0,840(a5)
    3288:	35c7a783          	lw	a5,860(a5)
    328c:	34c62583          	lw	a1,844(a2)
    3290:	35062603          	lw	a2,848(a2)
    3294:	0cf12a23          	sw	a5,212(sp)
    3298:	02412783          	lw	a5,36(sp)
    329c:	0ce12623          	sw	a4,204(sp)
    32a0:	0cd12823          	sw	a3,208(sp)
    32a4:	24478313          	addi	t1,a5,580
    32a8:	000107b7          	lui	a5,0x10
    32ac:	0ca12023          	sw	a0,192(sp)
    32b0:	0cb12223          	sw	a1,196(sp)
    32b4:	0cc12423          	sw	a2,200(sp)
    32b8:	0c010693          	addi	a3,sp,192
    32bc:	01a00713          	li	a4,26
    32c0:	3e800093          	li	ra,1000
    32c4:	0ff00293          	li	t0,255
    32c8:	fe000fb7          	lui	t6,0xfe000
    32cc:	00a00f13          	li	t5,10
    32d0:	00900393          	li	t2,9
    32d4:	fff78b13          	addi	s6,a5,-1 # ffff <game_runtime.c.84adc005+0x7aec>
    32d8:	02000c13          	li	s8,32
    32dc:	00032603          	lw	a2,0(t1)
    32e0:	00449593          	slli	a1,s1,0x4
    32e4:	0006a503          	lw	a0,0(a3)
    32e8:	00b907b3          	add	a5,s2,a1
    32ec:	01f48833          	add	a6,s1,t6
    32f0:	0097a423          	sw	s1,8(a5)
    32f4:	00179023          	sh	ra,0(a5)
    32f8:	00c79123          	sh	a2,2(a5)
    32fc:	00e79223          	sh	a4,4(a5)
    3300:	00579323          	sh	t0,6(a5)
    3304:	0107a623          	sw	a6,12(a5)
    3308:	00148493          	addi	s1,s1,1
    330c:	0b410793          	addi	a5,sp,180
    3310:	00000893          	li	a7,0
    3314:	03e57e33          	remu	t3,a0,t5
    3318:	00050813          	mv	a6,a0
    331c:	00178793          	addi	a5,a5,1
    3320:	00188893          	addi	a7,a7,1
    3324:	ffc78fa3          	sb	t3,-1(a5)
    3328:	03e55533          	divu	a0,a0,t5
    332c:	ff03e4e3          	bltu	t2,a6,3314 <main+0x22b0>
    3330:	01058793          	addi	a5,a1,16
    3334:	01660613          	addi	a2,a2,22
    3338:	012787b3          	add	a5,a5,s2
    333c:	00088813          	mv	a6,a7
    3340:	00048513          	mv	a0,s1
    3344:	3e800593          	li	a1,1000
    3348:	01061613          	slli	a2,a2,0x10
    334c:	fff80813          	addi	a6,a6,-1
    3350:	0b410e13          	addi	t3,sp,180
    3354:	010e0e33          	add	t3,t3,a6
    3358:	000e4e03          	lbu	t3,0(t3)
    335c:	0165feb3          	and	t4,a1,s6
    3360:	01f50a33          	add	s4,a0,t6
    3364:	009e0e13          	addi	t3,t3,9
    3368:	00ceeeb3          	or	t4,t4,a2
    336c:	01058593          	addi	a1,a1,16
    3370:	00a7a423          	sw	a0,8(a5)
    3374:	01d7a023          	sw	t4,0(a5)
    3378:	01c79223          	sh	t3,4(a5)
    337c:	00579323          	sh	t0,6(a5)
    3380:	0147a623          	sw	s4,12(a5)
    3384:	01059593          	slli	a1,a1,0x10
    3388:	00150513          	addi	a0,a0,1
    338c:	0105d593          	srli	a1,a1,0x10
    3390:	01078793          	addi	a5,a5,16
    3394:	fa081ce3          	bnez	a6,334c <main+0x22e8>
    3398:	00170713          	addi	a4,a4,1
    339c:	01071713          	slli	a4,a4,0x10
    33a0:	01075713          	srli	a4,a4,0x10
    33a4:	011484b3          	add	s1,s1,a7
    33a8:	00430313          	addi	t1,t1,4
    33ac:	00468693          	addi	a3,a3,4
    33b0:	f38716e3          	bne	a4,s8,32dc <main+0x2278>
    33b4:	1004cc63          	bltz	s1,34cc <main+0x2468>
    33b8:	03000793          	li	a5,48
    33bc:	02f987b3          	mul	a5,s3,a5
    33c0:	f8b0c637          	lui	a2,0xf8b0c
    33c4:	ff862703          	lw	a4,-8(a2) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3418>
    33c8:	04812503          	lw	a0,72(sp)
    33cc:	04012583          	lw	a1,64(sp)
    33d0:	017506b3          	add	a3,a0,s7
    33d4:	40b705b3          	sub	a1,a4,a1
    33d8:	18b6a823          	sw	a1,400(a3)
    33dc:	0a06a423          	sw	zero,168(a3)
    33e0:	00f507b3          	add	a5,a0,a5
    33e4:	3897aa23          	sw	s1,916(a5)
    33e8:	ff862603          	lw	a2,-8(a2)
    33ec:	38c7a583          	lw	a1,908(a5)
    33f0:	3a07a023          	sw	zero,928(a5)
    33f4:	40e60733          	sub	a4,a2,a4
    33f8:	04c12c23          	sw	a2,88(sp)
    33fc:	06b12023          	sw	a1,96(sp)
    3400:	18e6aa23          	sw	a4,404(a3)
    3404:	3987ac83          	lw	s9,920(a5)
    3408:	39c7ac03          	lw	s8,924(a5)
    340c:	12048e63          	beqz	s1,3548 <main+0x24e4>
    3410:	140c8063          	beqz	s9,3550 <main+0x24ec>
    3414:	120c0e63          	beqz	s8,3550 <main+0x24ec>
    3418:	000017b7          	lui	a5,0x1
    341c:	87278793          	addi	a5,a5,-1934 # 872 <CUSTOM2+0x817>
    3420:	1297e863          	bltu	a5,s1,3550 <main+0x24ec>
    3424:	00000a13          	li	s4,0
    3428:	f81086b7          	lui	a3,0xf8108
    342c:	01f00713          	li	a4,31
    3430:	0f000b13          	li	s6,240
    3434:	002a1793          	slli	a5,s4,0x2
    3438:	00f687b3          	add	a5,a3,a5
    343c:	0007a023          	sw	zero,0(a5)
    3440:	01fa7793          	andi	a5,s4,31
    3444:	00e79a63          	bne	a5,a4,3458 <main+0x23f4>
    3448:	0d810513          	addi	a0,sp,216
    344c:	3d5000ef          	jal	ra,4020 <service_frame>
    3450:	01f00713          	li	a4,31
    3454:	f81086b7          	lui	a3,0xf8108
    3458:	001a0a13          	addi	s4,s4,1
    345c:	fd6a1ce3          	bne	s4,s6,3434 <main+0x23d0>
    3460:	f81085b7          	lui	a1,0xf8108
    3464:	000e1a37          	lui	s4,0xe1
    3468:	00000b13          	li	s6,0
    346c:	00000e93          	li	t4,0
    3470:	00000813          	li	a6,0
    3474:	3c058593          	addi	a1,a1,960 # f81083c0 <__freertos_irq_stack_top+0xf80ef7e0>
    3478:	00000313          	li	t1,0
    347c:	00000613          	li	a2,0
    3480:	000a8413          	mv	s0,s5
    3484:	03312823          	sw	s3,48(sp)
    3488:	07912223          	sw	s9,100(sp)
    348c:	07812423          	sw	s8,104(sp)
    3490:	000b0c93          	mv	s9,s6
    3494:	000a0c13          	mv	s8,s4
    3498:	03712e23          	sw	s7,60(sp)
    349c:	00100893          	li	a7,1
    34a0:	01f00e13          	li	t3,31
    34a4:	000e8993          	mv	s3,t4
    34a8:	00030a93          	mv	s5,t1
    34ac:	00080a13          	mv	s4,a6
    34b0:	00058b13          	mv	s6,a1
    34b4:	00060b93          	mv	s7,a2
    34b8:	805ff06f          	j	2cbc <main+0x1c58>
    34bc:	fff74713          	not	a4,a4
    34c0:	00875713          	srli	a4,a4,0x8
    34c4:	fff74713          	not	a4,a4
    34c8:	b41ff06f          	j	3008 <main+0x1fa4>
    34cc:	00d00513          	li	a0,13
    34d0:	32d000ef          	jal	ra,3ffc <stop>
    34d4:	960f0063          	beqz	t5,2634 <main+0x15d0>
    34d8:	02812783          	lw	a5,40(sp)
    34dc:	03479c23          	sh	s4,56(a5)
    34e0:	954ff06f          	j	2634 <main+0x15d0>
    34e4:	fe0b08e3          	beqz	s6,34d4 <main+0x2470>
    34e8:	02812783          	lw	a5,40(sp)
    34ec:	a95ff06f          	j	2f80 <main+0x1f1c>
    34f0:	03c12a03          	lw	s4,60(sp)
    34f4:	000c8a93          	mv	s5,s9
    34f8:	03812623          	sw	s8,44(sp)
    34fc:	00012c23          	sw	zero,24(sp)
    3500:	9b4ff06f          	j	26b4 <main+0x1650>
    3504:	01400693          	li	a3,20
    3508:	00ff0637          	lui	a2,0xff0
    350c:	12070713          	addi	a4,a4,288
    3510:	00e90733          	add	a4,s2,a4
    3514:	00c6e6b3          	or	a3,a3,a2
    3518:	00d72223          	sw	a3,4(a4)
    351c:	00280637          	lui	a2,0x280
    3520:	ff0006b7          	lui	a3,0xff000
    3524:	44c60613          	addi	a2,a2,1100 # 28044c <__freertos_irq_stack_top+0x26786c>
    3528:	06068693          	addi	a3,a3,96 # ff000060 <__freertos_irq_stack_top+0xfefe7480>
    352c:	00972423          	sw	s1,8(a4)
    3530:	00c72023          	sw	a2,0(a4)
    3534:	00d72623          	sw	a3,12(a4)
    3538:	01378493          	addi	s1,a5,19
    353c:	cd1ff06f          	j	320c <main+0x21a8>
    3540:	01300693          	li	a3,19
    3544:	fc5ff06f          	j	3508 <main+0x24a4>
    3548:	000c8463          	beqz	s9,3550 <main+0x24ec>
    354c:	ec0c1ce3          	bnez	s8,3424 <main+0x23c0>
    3550:	00e00513          	li	a0,14
    3554:	2a9000ef          	jal	ra,3ffc <stop>
    3558:	00000793          	li	a5,0
    355c:	00875503          	lhu	a0,8(a4)
    3560:	fe0508e3          	beqz	a0,3550 <main+0x24ec>
    3564:	00a75683          	lhu	a3,10(a4)
    3568:	fe0684e3          	beqz	a3,3550 <main+0x24ec>
    356c:	00e74f03          	lbu	t5,14(a4)
    3570:	00300613          	li	a2,3
    3574:	fde66ee3          	bltu	a2,t5,3550 <main+0x24ec>
    3578:	00072f03          	lw	t5,0(a4)
    357c:	07ff7f13          	andi	t5,t5,127
    3580:	fc0f18e3          	bnez	t5,3550 <main+0x24ec>
    3584:	00472f03          	lw	t5,4(a4)
    3588:	00ff7f93          	andi	t6,t5,15
    358c:	fc0f92e3          	bnez	t6,3550 <main+0x24ec>
    3590:	00151f93          	slli	t6,a0,0x1
    3594:	fbff6ee3          	bltu	t5,t6,3550 <main+0x24ec>
    3598:	01472f03          	lw	t5,20(a4)
    359c:	fa0f1ae3          	bnez	t5,3550 <main+0x24ec>
    35a0:	01872f03          	lw	t5,24(a4)
    35a4:	fa0f16e3          	bnez	t5,3550 <main+0x24ec>
    35a8:	01c72f03          	lw	t5,28(a4)
    35ac:	fa0f12e3          	bnez	t5,3550 <main+0x24ec>
    35b0:	00f9e9b3          	or	s3,s3,a5
    35b4:	f50ff06f          	j	2d04 <main+0x1ca0>
    35b8:	00150513          	addi	a0,a0,1
    35bc:	02a76c63          	bltu	a4,a0,35f4 <main+0x2590>
    35c0:	05000693          	li	a3,80
    35c4:	02d506b3          	mul	a3,a0,a3
    35c8:	f81085b7          	lui	a1,0xf8108
    35cc:	000f0613          	mv	a2,t5
    35d0:	00b686b3          	add	a3,a3,a1
    35d4:	fec7e2e3          	bltu	a5,a2,35b8 <main+0x2554>
    35d8:	00261593          	slli	a1,a2,0x2
    35dc:	00d585b3          	add	a1,a1,a3
    35e0:	0005a803          	lw	a6,0(a1) # f8108000 <__freertos_irq_stack_top+0xf80ef420>
    35e4:	00160613          	addi	a2,a2,1
    35e8:	00180813          	addi	a6,a6,1
    35ec:	0105a023          	sw	a6,0(a1)
    35f0:	fe5ff06f          	j	35d4 <main+0x2570>
    35f4:	01fa7793          	andi	a5,s4,31
    35f8:	ebc79c63          	bne	a5,t3,2cb0 <main+0x1c4c>
    35fc:	0d810513          	addi	a0,sp,216
    3600:	221000ef          	jal	ra,4020 <service_frame>
    3604:	01f00e13          	li	t3,31
    3608:	00100893          	li	a7,1
    360c:	ea4ff06f          	j	2cb0 <main+0x1c4c>
    3610:	00f74f83          	lbu	t6,15(a4)
    3614:	f64ff06f          	j	2d78 <main+0x1d14>
    3618:	000c0a13          	mv	s4,s8
    361c:	000c8b13          	mv	s6,s9
    3620:	03012983          	lw	s3,48(sp)
    3624:	06812c03          	lw	s8,104(sp)
    3628:	06412c83          	lw	s9,100(sp)
    362c:	03c12b83          	lw	s7,60(sp)
    3630:	00040a93          	mv	s5,s0
    3634:	00000d93          	li	s11,0
    3638:	00000913          	li	s2,0
    363c:	f81088b7          	lui	a7,0xf8108
    3640:	01f00813          	li	a6,31
    3644:	0f000593          	li	a1,240
    3648:	00391713          	slli	a4,s2,0x3
    364c:	01970733          	add	a4,a4,s9
    3650:	00291793          	slli	a5,s2,0x2
    3654:	01b72023          	sw	s11,0(a4)
    3658:	011787b3          	add	a5,a5,a7
    365c:	0007a603          	lw	a2,0(a5)
    3660:	01f97693          	andi	a3,s2,31
    3664:	00c72223          	sw	a2,4(a4)
    3668:	01b7a023          	sw	s11,0(a5)
    366c:	00cd8db3          	add	s11,s11,a2
    3670:	01069c63          	bne	a3,a6,3688 <main+0x2624>
    3674:	0d810513          	addi	a0,sp,216
    3678:	1a9000ef          	jal	ra,4020 <service_frame>
    367c:	0f000593          	li	a1,240
    3680:	01f00813          	li	a6,31
    3684:	f81088b7          	lui	a7,0xf8108
    3688:	00190913          	addi	s2,s2,1
    368c:	fab91ee3          	bne	s2,a1,3648 <main+0x25e4>
    3690:	f8108937          	lui	s2,0xf8108
    3694:	00010637          	lui	a2,0x10
    3698:	00000c93          	li	s9,0
    369c:	3c490913          	addi	s2,s2,964 # f81083c4 <__freertos_irq_stack_top+0xf80ef7e4>
    36a0:	fff00313          	li	t1,-1
    36a4:	fff60613          	addi	a2,a2,-1 # ffff <game_runtime.c.84adc005+0x7aec>
    36a8:	05000f13          	li	t5,80
    36ac:	f8108fb7          	lui	t6,0xf8108
    36b0:	069c8063          	beq	s9,s1,3710 <main+0x26ac>
    36b4:	ffc92783          	lw	a5,-4(s2)
    36b8:	01fcf513          	andi	a0,s9,31
    36bc:	08678863          	beq	a5,t1,374c <main+0x26e8>
    36c0:	00092683          	lw	a3,0(s2)
    36c4:	00c7f8b3          	and	a7,a5,a2
    36c8:	0107d813          	srli	a6,a5,0x10
    36cc:	00c6f5b3          	and	a1,a3,a2
    36d0:	0106d693          	srli	a3,a3,0x10
    36d4:	06b6ec63          	bltu	a3,a1,374c <main+0x26e8>
    36d8:	03e58733          	mul	a4,a1,t5
    36dc:	00088e13          	mv	t3,a7
    36e0:	01f70733          	add	a4,a4,t6
    36e4:	09c86c63          	bltu	a6,t3,377c <main+0x2718>
    36e8:	002e1e93          	slli	t4,t3,0x2
    36ec:	00ee8eb3          	add	t4,t4,a4
    36f0:	000ea783          	lw	a5,0(t4)
    36f4:	001e0e13          	addi	t3,t3,1
    36f8:	00178293          	addi	t0,a5,1
    36fc:	00279793          	slli	a5,a5,0x2
    3700:	005ea023          	sw	t0,0(t4)
    3704:	00fc07b3          	add	a5,s8,a5
    3708:	0197a023          	sw	s9,0(a5)
    370c:	fd9ff06f          	j	36e4 <main+0x2680>
    3710:	03000713          	li	a4,48
    3714:	02e98733          	mul	a4,s3,a4
    3718:	04812683          	lw	a3,72(sp)
    371c:	000a0793          	mv	a5,s4
    3720:	00e68733          	add	a4,a3,a4
    3724:	3bb72023          	sw	s11,928(a4)
    3728:	000b0463          	beqz	s6,3730 <main+0x26cc>
    372c:	fff00793          	li	a5,-1
    3730:	03000713          	li	a4,48
    3734:	02e98733          	mul	a4,s3,a4
    3738:	04812683          	lw	a3,72(sp)
    373c:	00e68733          	add	a4,a3,a4
    3740:	00100693          	li	a3,1
    3744:	3ad70323          	sb	a3,934(a4)
    3748:	edcff06f          	j	2e24 <main+0x1dc0>
    374c:	01f00793          	li	a5,31
    3750:	02f51063          	bne	a0,a5,3770 <main+0x270c>
    3754:	0d810513          	addi	a0,sp,216
    3758:	0c9000ef          	jal	ra,4020 <service_frame>
    375c:	000107b7          	lui	a5,0x10
    3760:	fff00313          	li	t1,-1
    3764:	fff78613          	addi	a2,a5,-1 # ffff <game_runtime.c.84adc005+0x7aec>
    3768:	05000f13          	li	t5,80
    376c:	f8108fb7          	lui	t6,0xf8108
    3770:	001c8c93          	addi	s9,s9,1
    3774:	00890913          	addi	s2,s2,8
    3778:	f39ff06f          	j	36b0 <main+0x264c>
    377c:	00158593          	addi	a1,a1,1
    3780:	f55ff06f          	j	36d4 <main+0x2670>

00003784 <now>:
    3784:	f8b0c7b7          	lui	a5,0xf8b0c
    3788:	ff87a503          	lw	a0,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3418>
    378c:	00008067          	ret

00003790 <engine_fill_submit>:
    3790:	00052303          	lw	t1,0(a0)
    3794:	324748b7          	lui	a7,0x32474
    3798:	34588893          	addi	a7,a7,837 # 32474345 <__freertos_irq_stack_top+0x3245b765>
    379c:	09131e63          	bne	t1,a7,3838 <engine_fill_submit+0xa8>
    37a0:	00452303          	lw	t1,4(a0)
    37a4:	000508b7          	lui	a7,0x50
    37a8:	09131863          	bne	t1,a7,3838 <engine_fill_submit+0xa8>
    37ac:	00852883          	lw	a7,8(a0)
    37b0:	01100313          	li	t1,17
    37b4:	0118f893          	andi	a7,a7,17
    37b8:	08689063          	bne	a7,t1,3838 <engine_fill_submit+0xa8>
    37bc:	00c52883          	lw	a7,12(a0)
    37c0:	0028f893          	andi	a7,a7,2
    37c4:	06089e63          	bnez	a7,3840 <engine_fill_submit+0xb0>
    37c8:	00100893          	li	a7,1
    37cc:	01152823          	sw	a7,16(a0)
    37d0:	00052a23          	sw	zero,20(a0)
    37d4:	02052223          	sw	zero,36(a0)
    37d8:	04052c23          	sw	zero,88(a0)
    37dc:	04052e23          	sw	zero,92(a0)
    37e0:	06052423          	sw	zero,104(a0)
    37e4:	06052623          	sw	zero,108(a0)
    37e8:	00b52c23          	sw	a1,24(a0)
    37ec:	02e52423          	sw	a4,40(a0)
    37f0:	04c52823          	sw	a2,80(a0)
    37f4:	04d52a23          	sw	a3,84(a0)
    37f8:	06052023          	sw	zero,96(a0)
    37fc:	06052223          	sw	zero,100(a0)
    3800:	00c52e23          	sw	a2,28(a0)
    3804:	02d52023          	sw	a3,32(a0)
    3808:	02f52623          	sw	a5,44(a0)
    380c:	06052823          	sw	zero,112(a0)
    3810:	0ff00793          	li	a5,255
    3814:	06f52a23          	sw	a5,116(a0)
    3818:	06052c23          	sw	zero,120(a0)
    381c:	0ff0000f          	fence
    3820:	03152823          	sw	a7,48(a0)
    3824:	0ff0000f          	fence
    3828:	03452783          	lw	a5,52(a0)
    382c:	00000513          	li	a0,0
    3830:	00f82023          	sw	a5,0(a6)
    3834:	00008067          	ret
    3838:	ffd00513          	li	a0,-3
    383c:	00008067          	ret
    3840:	fff00513          	li	a0,-1
    3844:	00008067          	ret

00003848 <validate>:
    3848:	02e5c783          	lbu	a5,46(a1)
    384c:	00100713          	li	a4,1
    3850:	0cf76063          	bltu	a4,a5,3910 <validate+0xc8>
    3854:	02f5c683          	lbu	a3,47(a1)
    3858:	0ad76c63          	bltu	a4,a3,3910 <validate+0xc8>
    385c:	0a078863          	beqz	a5,390c <validate+0xc4>
    3860:	0045a683          	lw	a3,4(a1)
    3864:	0a068663          	beqz	a3,3910 <validate+0xc8>
    3868:	0085a703          	lw	a4,8(a1)
    386c:	00010837          	lui	a6,0x10
    3870:	ffe80893          	addi	a7,a6,-2 # fffe <game_runtime.c.84adc005+0x7aeb>
    3874:	fff70713          	addi	a4,a4,-1
    3878:	08e8ec63          	bltu	a7,a4,3910 <validate+0xc8>
    387c:	0906fa63          	bgeu	a3,a6,3910 <validate+0xc8>
    3880:	00c5a883          	lw	a7,12(a1)
    3884:	0005a703          	lw	a4,0(a1)
    3888:	0105ae03          	lw	t3,16(a1)
    388c:	0185a303          	lw	t1,24(a1)
    3890:	00e8e733          	or	a4,a7,a4
    3894:	01c76733          	or	a4,a4,t3
    3898:	00676733          	or	a4,a4,t1
    389c:	00f77713          	andi	a4,a4,15
    38a0:	06071863          	bnez	a4,3910 <validate+0xc8>
    38a4:	00169693          	slli	a3,a3,0x1
    38a8:	06d8e463          	bltu	a7,a3,3910 <validate+0xc8>
    38ac:	0145a703          	lw	a4,20(a1)
    38b0:	06e86063          	bltu	a6,a4,3910 <validate+0xc8>
    38b4:	06079263          	bnez	a5,3918 <validate+0xd0>
    38b8:	0dc52683          	lw	a3,220(a0)
    38bc:	04000713          	li	a4,64
    38c0:	06e69863          	bne	a3,a4,3930 <validate+0xe8>
    38c4:	00462703          	lw	a4,4(a2)
    38c8:	06071863          	bnez	a4,3938 <validate+0xf0>
    38cc:	00052683          	lw	a3,0(a0)
    38d0:	32474737          	lui	a4,0x32474
    38d4:	34570713          	addi	a4,a4,837 # 32474345 <__freertos_irq_stack_top+0x3245b765>
    38d8:	04e69c63          	bne	a3,a4,3930 <validate+0xe8>
    38dc:	00452683          	lw	a3,4(a0)
    38e0:	00050737          	lui	a4,0x50
    38e4:	04e69663          	bne	a3,a4,3930 <validate+0xe8>
    38e8:	0017b793          	seqz	a5,a5
    38ec:	00852703          	lw	a4,8(a0)
    38f0:	40f007b3          	neg	a5,a5
    38f4:	f807f793          	andi	a5,a5,-128
    38f8:	0e078793          	addi	a5,a5,224
    38fc:	00e7f733          	and	a4,a5,a4
    3900:	00000513          	li	a0,0
    3904:	02f71663          	bne	a4,a5,3930 <validate+0xe8>
    3908:	00008067          	ret
    390c:	f4068ae3          	beqz	a3,3860 <validate+0x18>
    3910:	ffe00513          	li	a0,-2
    3914:	00008067          	ret
    3918:	0205a703          	lw	a4,32(a1)
    391c:	0245a683          	lw	a3,36(a1)
    3920:	00d76733          	or	a4,a4,a3
    3924:	00f77713          	andi	a4,a4,15
    3928:	f80708e3          	beqz	a4,38b8 <validate+0x70>
    392c:	fe5ff06f          	j	3910 <validate+0xc8>
    3930:	ffd00513          	li	a0,-3
    3934:	00008067          	ret
    3938:	fff00513          	li	a0,-1
    393c:	00008067          	ret

00003940 <platform_snapshot>:
    3940:	00100793          	li	a5,1
    3944:	02f52823          	sw	a5,48(a0)
    3948:	0ff0000f          	fence
    394c:	03852703          	lw	a4,56(a0)
    3950:	0f050693          	addi	a3,a0,240
    3954:	01058793          	addi	a5,a1,16
    3958:	00e5a423          	sw	a4,8(a1)
    395c:	03c52803          	lw	a6,60(a0)
    3960:	04052603          	lw	a2,64(a0)
    3964:	04452703          	lw	a4,68(a0)
    3968:	40b686b3          	sub	a3,a3,a1
    396c:	00c5a223          	sw	a2,4(a1)
    3970:	0105a023          	sw	a6,0(a1)
    3974:	00e5a623          	sw	a4,12(a1)
    3978:	09058613          	addi	a2,a1,144
    397c:	00f68733          	add	a4,a3,a5
    3980:	00072703          	lw	a4,0(a4) # 50000 <__freertos_irq_stack_top+0x37420>
    3984:	00478793          	addi	a5,a5,4
    3988:	fee7ae23          	sw	a4,-4(a5)
    398c:	fec798e3          	bne	a5,a2,397c <platform_snapshot+0x3c>
    3990:	00008067          	ret

00003994 <game_sweep>:
    3994:	00050813          	mv	a6,a0
    3998:	08a7de63          	bge	a5,a0,3a34 <game_sweep+0xa0>
    399c:	00000513          	li	a0,0
    39a0:	40f008b3          	neg	a7,a5
    39a4:	08c7c663          	blt	a5,a2,3a30 <game_sweep+0x9c>
    39a8:	0ab7d063          	bge	a5,a1,3a48 <game_sweep+0xb4>
    39ac:	00000513          	li	a0,0
    39b0:	0ed7c663          	blt	a5,a3,3a9c <game_sweep+0x108>
    39b4:	41060333          	sub	t1,a2,a6
    39b8:	40b68e33          	sub	t3,a3,a1
    39bc:	026308b3          	mul	a7,t1,t1
    39c0:	03ce0533          	mul	a0,t3,t3
    39c4:	00a888b3          	add	a7,a7,a0
    39c8:	02e70733          	mul	a4,a4,a4
    39cc:	02f787b3          	mul	a5,a5,a5
    39d0:	0a088263          	beqz	a7,3a74 <game_sweep+0xe0>
    39d4:	02680533          	mul	a0,a6,t1
    39d8:	03c58eb3          	mul	t4,a1,t3
    39dc:	01d50533          	add	a0,a0,t4
    39e0:	08055a63          	bgez	a0,3a74 <game_sweep+0xe0>
    39e4:	40a00533          	neg	a0,a0
    39e8:	0d155a63          	bge	a0,a7,3abc <game_sweep+0x128>
    39ec:	03c80833          	mul	a6,a6,t3
    39f0:	00100513          	li	a0,1
    39f4:	026585b3          	mul	a1,a1,t1
    39f8:	40b80833          	sub	a6,a6,a1
    39fc:	030816b3          	mulh	a3,a6,a6
    3a00:	02f8a633          	mulhsu	a2,a7,a5
    3a04:	03080833          	mul	a6,a6,a6
    3a08:	031787b3          	mul	a5,a5,a7
    3a0c:	0ad66463          	bltu	a2,a3,3ab4 <game_sweep+0x120>
    3a10:	0ac68063          	beq	a3,a2,3ab0 <game_sweep+0x11c>
    3a14:	00151513          	slli	a0,a0,0x1
    3a18:	00100793          	li	a5,1
    3a1c:	02e8a633          	mulhsu	a2,a7,a4
    3a20:	03170733          	mul	a4,a4,a7
    3a24:	08d66063          	bltu	a2,a3,3aa4 <game_sweep+0x110>
    3a28:	06c68c63          	beq	a3,a2,3aa0 <game_sweep+0x10c>
    3a2c:	00f56533          	or	a0,a0,a5
    3a30:	00008067          	ret
    3a34:	40f008b3          	neg	a7,a5
    3a38:	f71558e3          	bge	a0,a7,39a8 <game_sweep+0x14>
    3a3c:	00000513          	li	a0,0
    3a40:	ff1648e3          	blt	a2,a7,3a30 <game_sweep+0x9c>
    3a44:	f6b7c4e3          	blt	a5,a1,39ac <game_sweep+0x18>
    3a48:	f715d6e3          	bge	a1,a7,39b4 <game_sweep+0x20>
    3a4c:	00000513          	li	a0,0
    3a50:	ff16c0e3          	blt	a3,a7,3a30 <game_sweep+0x9c>
    3a54:	41060333          	sub	t1,a2,a6
    3a58:	40b68e33          	sub	t3,a3,a1
    3a5c:	026308b3          	mul	a7,t1,t1
    3a60:	03ce0533          	mul	a0,t3,t3
    3a64:	00a888b3          	add	a7,a7,a0
    3a68:	02e70733          	mul	a4,a4,a4
    3a6c:	02f787b3          	mul	a5,a5,a5
    3a70:	f60892e3          	bnez	a7,39d4 <game_sweep+0x40>
    3a74:	02b585b3          	mul	a1,a1,a1
    3a78:	03080833          	mul	a6,a6,a6
    3a7c:	00b80833          	add	a6,a6,a1
    3a80:	0107b7b3          	sltu	a5,a5,a6
    3a84:	0017c793          	xori	a5,a5,1
    3a88:	01073833          	sltu	a6,a4,a6
    3a8c:	00179793          	slli	a5,a5,0x1
    3a90:	00184813          	xori	a6,a6,1
    3a94:	0107e533          	or	a0,a5,a6
    3a98:	00008067          	ret
    3a9c:	00008067          	ret
    3aa0:	f90776e3          	bgeu	a4,a6,3a2c <game_sweep+0x98>
    3aa4:	00000793          	li	a5,0
    3aa8:	00f56533          	or	a0,a0,a5
    3aac:	f85ff06f          	j	3a30 <game_sweep+0x9c>
    3ab0:	f707f2e3          	bgeu	a5,a6,3a14 <game_sweep+0x80>
    3ab4:	00000513          	li	a0,0
    3ab8:	f5dff06f          	j	3a14 <game_sweep+0x80>
    3abc:	02d686b3          	mul	a3,a3,a3
    3ac0:	02c60633          	mul	a2,a2,a2
    3ac4:	00d60633          	add	a2,a2,a3
    3ac8:	00c7b7b3          	sltu	a5,a5,a2
    3acc:	0017c793          	xori	a5,a5,1
    3ad0:	00c73633          	sltu	a2,a4,a2
    3ad4:	00179793          	slli	a5,a5,0x1
    3ad8:	00164613          	xori	a2,a2,1
    3adc:	00c7e533          	or	a0,a5,a2
    3ae0:	00008067          	ret

00003ae4 <_putchar_s>:
    3ae4:	00054683          	lbu	a3,0(a0)
    3ae8:	02068463          	beqz	a3,3b10 <_putchar_s+0x2c>
    3aec:	f8010737          	lui	a4,0xf8010
    3af0:	00150513          	addi	a0,a0,1
    3af4:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff7424>
    3af8:	0107d793          	srli	a5,a5,0x10
    3afc:	0ff7f793          	zext.b	a5,a5
    3b00:	fe078ae3          	beqz	a5,3af4 <_putchar_s+0x10>
    3b04:	00d72023          	sw	a3,0(a4)
    3b08:	00054683          	lbu	a3,0(a0)
    3b0c:	fe0692e3          	bnez	a3,3af0 <_putchar_s+0xc>
    3b10:	00008067          	ret

00003b14 <work_size>:
    3b14:	0a060663          	beqz	a2,3bc0 <work_size+0xac>
    3b18:	00461613          	slli	a2,a2,0x4
    3b1c:	00c58833          	add	a6,a1,a2
    3b20:	000e18b7          	lui	a7,0xe1
    3b24:	00000e13          	li	t3,0
    3b28:	50000313          	li	t1,1280
    3b2c:	2d000e93          	li	t4,720
    3b30:	0045d703          	lhu	a4,4(a1)
    3b34:	00059603          	lh	a2,0(a1)
    3b38:	00571713          	slli	a4,a4,0x5
    3b3c:	00e50733          	add	a4,a0,a4
    3b40:	00875783          	lhu	a5,8(a4)
    3b44:	fff64693          	not	a3,a2
    3b48:	41f6d693          	srai	a3,a3,0x1f
    3b4c:	00c787b3          	add	a5,a5,a2
    3b50:	00c6f6b3          	and	a3,a3,a2
    3b54:	00f35463          	bge	t1,a5,3b5c <work_size+0x48>
    3b58:	50000793          	li	a5,1280
    3b5c:	04f6d663          	bge	a3,a5,3ba8 <work_size+0x94>
    3b60:	00259603          	lh	a2,2(a1)
    3b64:	40d787b3          	sub	a5,a5,a3
    3b68:	00a75683          	lhu	a3,10(a4)
    3b6c:	fff64713          	not	a4,a2
    3b70:	41f75713          	srai	a4,a4,0x1f
    3b74:	00c686b3          	add	a3,a3,a2
    3b78:	00c77733          	and	a4,a4,a2
    3b7c:	00ded463          	bge	t4,a3,3b84 <work_size+0x70>
    3b80:	2d000693          	li	a3,720
    3b84:	40e68633          	sub	a2,a3,a4
    3b88:	02d75063          	bge	a4,a3,3ba8 <work_size+0x94>
    3b8c:	02f60733          	mul	a4,a2,a5
    3b90:	02f61633          	mulh	a2,a2,a5
    3b94:	00e887b3          	add	a5,a7,a4
    3b98:	0117b733          	sltu	a4,a5,a7
    3b9c:	00078893          	mv	a7,a5
    3ba0:	00ce0633          	add	a2,t3,a2
    3ba4:	00c70e33          	add	t3,a4,a2
    3ba8:	01058593          	addi	a1,a1,16
    3bac:	f8b812e3          	bne	a6,a1,3b30 <work_size+0x1c>
    3bb0:	000e0463          	beqz	t3,3bb8 <work_size+0xa4>
    3bb4:	fff00893          	li	a7,-1
    3bb8:	00088513          	mv	a0,a7
    3bbc:	00008067          	ret
    3bc0:	000e1537          	lui	a0,0xe1
    3bc4:	00008067          	ret

00003bc8 <game_spawn.constprop.0.isra.0>:
    3bc8:	00300893          	li	a7,3
    3bcc:	1308e263          	bltu	a7,a6,3cf0 <game_spawn.constprop.0.isra.0+0x128>
    3bd0:	000108b7          	lui	a7,0x10
    3bd4:	01150e33          	add	t3,a0,a7
    3bd8:	0005c337          	lui	t1,0x5c
    3bdc:	11c36a63          	bltu	t1,t3,3cf0 <game_spawn.constprop.0.isra.0+0x128>
    3be0:	011588b3          	add	a7,a1,a7
    3be4:	0004d337          	lui	t1,0x4d
    3be8:	11136463          	bltu	t1,a7,3cf0 <game_spawn.constprop.0.isra.0+0x128>
    3bec:	00004337          	lui	t1,0x4
    3bf0:	00660e33          	add	t3,a2,t1
    3bf4:	000088b7          	lui	a7,0x8
    3bf8:	0fc8ec63          	bltu	a7,t3,3cf0 <game_spawn.constprop.0.isra.0+0x128>
    3bfc:	00668333          	add	t1,a3,t1
    3c00:	0e68e863          	bltu	a7,t1,3cf0 <game_spawn.constprop.0.isra.0+0x128>
    3c04:	00006eb7          	lui	t4,0x6
    3c08:	b8ce8e93          	addi	t4,t4,-1140 # 5b8c <game>
    3c0c:	00012e37          	lui	t3,0x12
    3c10:	01ce8e33          	add	t3,t4,t3
    3c14:	036e5303          	lhu	t1,54(t3) # 12036 <game_runtime.c.84adc005+0x9b23>
    3c18:	0c030e63          	beqz	t1,3cf4 <game_spawn.constprop.0.isra.0+0x12c>
    3c1c:	fff30313          	addi	t1,t1,-1 # 3fff <stop+0x3>
    3c20:	01031f13          	slli	t5,t1,0x10
    3c24:	00009337          	lui	t1,0x9
    3c28:	010f5f13          	srli	t5,t5,0x10
    3c2c:	80030313          	addi	t1,t1,-2048 # 8800 <game_runtime.c.84adc005+0x2ed>
    3c30:	006f0333          	add	t1,t5,t1
    3c34:	00131313          	slli	t1,t1,0x1
    3c38:	006e8333          	add	t1,t4,t1
    3c3c:	00035383          	lhu	t2,0(t1)
    3c40:	ff010113          	addi	sp,sp,-16
    3c44:	00812623          	sw	s0,12(sp)
    3c48:	00539f93          	slli	t6,t2,0x5
    3c4c:	01fe8333          	add	t1,t4,t6
    3c50:	01032283          	lw	t0,16(t1)
    3c54:	00200437          	lui	s0,0x200
    3c58:	fff40413          	addi	s0,s0,-1 # 1fffff <__freertos_irq_stack_top+0x1e741f>
    3c5c:	00128293          	addi	t0,t0,1
    3c60:	0282f2b3          	remu	t0,t0,s0
    3c64:	00e31a23          	sh	a4,20(t1)
    3c68:	00006737          	lui	a4,0x6
    3c6c:	00d32623          	sw	a3,12(t1)
    3c70:	010f8f93          	addi	t6,t6,16 # f8108010 <__freertos_irq_stack_top+0xf80ef430>
    3c74:	00881813          	slli	a6,a6,0x8
    3c78:	b9670713          	addi	a4,a4,-1130 # 5b96 <game+0xa>
    3c7c:	000066b7          	lui	a3,0x6
    3c80:	03ee1b23          	sh	t5,54(t3)
    3c84:	00a32023          	sw	a0,0(t1)
    3c88:	00b32223          	sw	a1,4(t1)
    3c8c:	00c32423          	sw	a2,8(t1)
    3c90:	00031b23          	sh	zero,22(t1)
    3c94:	00ef8733          	add	a4,t6,a4
    3c98:	0107e7b3          	or	a5,a5,a6
    3c9c:	b9868693          	addi	a3,a3,-1128 # 5b98 <game+0xc>
    3ca0:	00df8fb3          	add	t6,t6,a3
    3ca4:	00c12403          	lw	s0,12(sp)
    3ca8:	00100693          	li	a3,1
    3cac:	00532823          	sw	t0,16(t1)
    3cb0:	00f71023          	sh	a5,0(a4)
    3cb4:	000f9023          	sh	zero,0(t6)
    3cb8:	034e5703          	lhu	a4,52(t3)
    3cbc:	01ce2783          	lw	a5,28(t3)
    3cc0:	00d30f23          	sb	a3,30(t1)
    3cc4:	011708b3          	add	a7,a4,a7
    3cc8:	00189893          	slli	a7,a7,0x1
    3ccc:	00170693          	addi	a3,a4,1
    3cd0:	011e8eb3          	add	t4,t4,a7
    3cd4:	00178793          	addi	a5,a5,1
    3cd8:	00e31c23          	sh	a4,24(t1)
    3cdc:	02de1a23          	sh	a3,52(t3)
    3ce0:	007e9023          	sh	t2,0(t4)
    3ce4:	00fe2e23          	sw	a5,28(t3)
    3ce8:	01010113          	addi	sp,sp,16
    3cec:	00008067          	ret
    3cf0:	00008067          	ret
    3cf4:	020e2783          	lw	a5,32(t3)
    3cf8:	00178793          	addi	a5,a5,1
    3cfc:	02fe2023          	sw	a5,32(t3)
    3d00:	00008067          	ret

00003d04 <emit.constprop.0>:
    3d04:	04058e13          	addi	t3,a1,64
    3d08:	00058793          	mv	a5,a1
    3d0c:	040e7893          	andi	a7,t3,64
    3d10:	00050813          	mv	a6,a0
    3d14:	00869593          	slli	a1,a3,0x8
    3d18:	00861513          	slli	a0,a2,0x8
    3d1c:	03f7f313          	andi	t1,a5,63
    3d20:	00088663          	beqz	a7,3d2c <emit.constprop.0+0x28>
    3d24:	04000693          	li	a3,64
    3d28:	40668333          	sub	t1,a3,t1
    3d2c:	000058b7          	lui	a7,0x5
    3d30:	43088893          	addi	a7,a7,1072 # 5430 <sine>
    3d34:	00131313          	slli	t1,t1,0x1
    3d38:	00688333          	add	t1,a7,t1
    3d3c:	080e7e13          	andi	t3,t3,128
    3d40:	00031603          	lh	a2,0(t1)
    3d44:	000e0463          	beqz	t3,3d4c <emit.constprop.0+0x48>
    3d48:	40c00633          	neg	a2,a2
    3d4c:	0407f693          	andi	a3,a5,64
    3d50:	02e60633          	mul	a2,a2,a4
    3d54:	03f7f313          	andi	t1,a5,63
    3d58:	00068663          	beqz	a3,3d64 <emit.constprop.0+0x60>
    3d5c:	04000693          	li	a3,64
    3d60:	40668333          	sub	t1,a3,t1
    3d64:	00131313          	slli	t1,t1,0x1
    3d68:	006888b3          	add	a7,a7,t1
    3d6c:	0807f793          	andi	a5,a5,128
    3d70:	00089683          	lh	a3,0(a7)
    3d74:	00078463          	beqz	a5,3d7c <emit.constprop.0+0x78>
    3d78:	40d006b3          	neg	a3,a3
    3d7c:	02e686b3          	mul	a3,a3,a4
    3d80:	0ff87813          	zext.b	a6,a6
    3d84:	00000793          	li	a5,0
    3d88:	1e000713          	li	a4,480
    3d8c:	e3dff06f          	j	3bc8 <game_spawn.constprop.0.isra.0>

00003d90 <bsp_printf>:
    3d90:	f9010113          	addi	sp,sp,-112
    3d94:	05212023          	sw	s2,64(sp)
    3d98:	04112623          	sw	ra,76(sp)
    3d9c:	04812423          	sw	s0,72(sp)
    3da0:	04912223          	sw	s1,68(sp)
    3da4:	03312e23          	sw	s3,60(sp)
    3da8:	03412c23          	sw	s4,56(sp)
    3dac:	03512a23          	sw	s5,52(sp)
    3db0:	00050913          	mv	s2,a0
    3db4:	00054503          	lbu	a0,0(a0) # e1000 <__freertos_irq_stack_top+0xc8420>
    3db8:	06f12223          	sw	a5,100(sp)
    3dbc:	05410793          	addi	a5,sp,84
    3dc0:	04b12a23          	sw	a1,84(sp)
    3dc4:	04c12c23          	sw	a2,88(sp)
    3dc8:	04d12e23          	sw	a3,92(sp)
    3dcc:	06e12023          	sw	a4,96(sp)
    3dd0:	07012423          	sw	a6,104(sp)
    3dd4:	07112623          	sw	a7,108(sp)
    3dd8:	00f12623          	sw	a5,12(sp)
    3ddc:	04050263          	beqz	a0,3e20 <bsp_printf+0x90>
    3de0:	00005a37          	lui	s4,0x5
    3de4:	00000493          	li	s1,0
    3de8:	02500993          	li	s3,37
    3dec:	02000a93          	li	s5,32
    3df0:	358a0a13          	addi	s4,s4,856 # 5358 <scene.c.ce06e02f+0x9>
    3df4:	f8010437          	lui	s0,0xf8010
    3df8:	05350663          	beq	a0,s3,3e44 <bsp_printf+0xb4>
    3dfc:	00442783          	lw	a5,4(s0) # f8010004 <__freertos_irq_stack_top+0xf7ff7424>
    3e00:	0107d793          	srli	a5,a5,0x10
    3e04:	0ff7f793          	zext.b	a5,a5
    3e08:	fe078ae3          	beqz	a5,3dfc <bsp_printf+0x6c>
    3e0c:	00a42023          	sw	a0,0(s0)
    3e10:	00148493          	addi	s1,s1,1
    3e14:	009907b3          	add	a5,s2,s1
    3e18:	0007c503          	lbu	a0,0(a5)
    3e1c:	fc051ee3          	bnez	a0,3df8 <bsp_printf+0x68>
    3e20:	04c12083          	lw	ra,76(sp)
    3e24:	04812403          	lw	s0,72(sp)
    3e28:	04412483          	lw	s1,68(sp)
    3e2c:	04012903          	lw	s2,64(sp)
    3e30:	03c12983          	lw	s3,60(sp)
    3e34:	03812a03          	lw	s4,56(sp)
    3e38:	03412a83          	lw	s5,52(sp)
    3e3c:	07010113          	addi	sp,sp,112
    3e40:	00008067          	ret
    3e44:	00148493          	addi	s1,s1,1
    3e48:	009907b3          	add	a5,s2,s1
    3e4c:	0007c783          	lbu	a5,0(a5)
    3e50:	fc0780e3          	beqz	a5,3e10 <bsp_printf+0x80>
    3e54:	fa878793          	addi	a5,a5,-88
    3e58:	0ff7f793          	zext.b	a5,a5
    3e5c:	fefae4e3          	bltu	s5,a5,3e44 <bsp_printf+0xb4>
    3e60:	00279793          	slli	a5,a5,0x2
    3e64:	014787b3          	add	a5,a5,s4
    3e68:	0007a783          	lw	a5,0(a5)
    3e6c:	00078067          	jr	a5
    3e70:	00c12783          	lw	a5,12(sp)
    3e74:	000055b7          	lui	a1,0x5
    3e78:	01c00693          	li	a3,28
    3e7c:	0007a803          	lw	a6,0(a5)
    3e80:	00478793          	addi	a5,a5,4
    3e84:	00f12623          	sw	a5,12(sp)
    3e88:	24058593          	addi	a1,a1,576 # 5240 <_data+0x4c>
    3e8c:	f8010737          	lui	a4,0xf8010
    3e90:	ffc00513          	li	a0,-4
    3e94:	00d857b3          	srl	a5,a6,a3
    3e98:	00f7f793          	andi	a5,a5,15
    3e9c:	00f587b3          	add	a5,a1,a5
    3ea0:	0007c603          	lbu	a2,0(a5)
    3ea4:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff7424>
    3ea8:	0107d793          	srli	a5,a5,0x10
    3eac:	0ff7f793          	zext.b	a5,a5
    3eb0:	fe078ae3          	beqz	a5,3ea4 <bsp_printf+0x114>
    3eb4:	00c72023          	sw	a2,0(a4)
    3eb8:	ffc68693          	addi	a3,a3,-4
    3ebc:	fca69ce3          	bne	a3,a0,3e94 <bsp_printf+0x104>
    3ec0:	f51ff06f          	j	3e10 <bsp_printf+0x80>
    3ec4:	00c12783          	lw	a5,12(sp)
    3ec8:	0007a503          	lw	a0,0(a5)
    3ecc:	00478793          	addi	a5,a5,4
    3ed0:	00f12623          	sw	a5,12(sp)
    3ed4:	c11ff0ef          	jal	ra,3ae4 <_putchar_s>
    3ed8:	f39ff06f          	j	3e10 <bsp_printf+0x80>
    3edc:	00005537          	lui	a0,0x5
    3ee0:	1f450513          	addi	a0,a0,500 # 51f4 <_data>
    3ee4:	c01ff0ef          	jal	ra,3ae4 <_putchar_s>
    3ee8:	f29ff06f          	j	3e10 <bsp_printf+0x80>
    3eec:	00c12703          	lw	a4,12(sp)
    3ef0:	00072783          	lw	a5,0(a4)
    3ef4:	00470713          	addi	a4,a4,4
    3ef8:	00e12623          	sw	a4,12(sp)
    3efc:	0c07ce63          	bltz	a5,3fd8 <bsp_printf+0x248>
    3f00:	01010593          	addi	a1,sp,16
    3f04:	00058713          	mv	a4,a1
    3f08:	00a00613          	li	a2,10
    3f0c:	00079463          	bnez	a5,3f14 <bsp_printf+0x184>
    3f10:	0ab71063          	bne	a4,a1,3fb0 <bsp_printf+0x220>
    3f14:	02c7e6b3          	rem	a3,a5,a2
    3f18:	00170713          	addi	a4,a4,1
    3f1c:	03068693          	addi	a3,a3,48
    3f20:	02c7c7b3          	div	a5,a5,a2
    3f24:	fed70fa3          	sb	a3,-1(a4)
    3f28:	fe5ff06f          	j	3f0c <bsp_printf+0x17c>
    3f2c:	00c12783          	lw	a5,12(sp)
    3f30:	f8010737          	lui	a4,0xf8010
    3f34:	0007a683          	lw	a3,0(a5)
    3f38:	00478793          	addi	a5,a5,4
    3f3c:	00f12623          	sw	a5,12(sp)
    3f40:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff7424>
    3f44:	0107d793          	srli	a5,a5,0x10
    3f48:	0ff7f793          	zext.b	a5,a5
    3f4c:	fe078ae3          	beqz	a5,3f40 <bsp_printf+0x1b0>
    3f50:	0ff6f793          	zext.b	a5,a3
    3f54:	00f72023          	sw	a5,0(a4)
    3f58:	eb9ff06f          	j	3e10 <bsp_printf+0x80>
    3f5c:	00c12783          	lw	a5,12(sp)
    3f60:	000055b7          	lui	a1,0x5
    3f64:	01c00693          	li	a3,28
    3f68:	0007a803          	lw	a6,0(a5)
    3f6c:	00478793          	addi	a5,a5,4
    3f70:	00f12623          	sw	a5,12(sp)
    3f74:	25458593          	addi	a1,a1,596 # 5254 <_data+0x60>
    3f78:	f8010737          	lui	a4,0xf8010
    3f7c:	ffc00513          	li	a0,-4
    3f80:	00d857b3          	srl	a5,a6,a3
    3f84:	00f7f793          	andi	a5,a5,15
    3f88:	00f587b3          	add	a5,a1,a5
    3f8c:	0007c603          	lbu	a2,0(a5)
    3f90:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff7424>
    3f94:	0107d793          	srli	a5,a5,0x10
    3f98:	0ff7f793          	zext.b	a5,a5
    3f9c:	fe078ae3          	beqz	a5,3f90 <bsp_printf+0x200>
    3fa0:	00c72023          	sw	a2,0(a4)
    3fa4:	ffc68693          	addi	a3,a3,-4
    3fa8:	fca69ce3          	bne	a3,a0,3f80 <bsp_printf+0x1f0>
    3fac:	e65ff06f          	j	3e10 <bsp_printf+0x80>
    3fb0:	f80106b7          	lui	a3,0xf8010
    3fb4:	fff74603          	lbu	a2,-1(a4)
    3fb8:	fff70713          	addi	a4,a4,-1
    3fbc:	0046a783          	lw	a5,4(a3) # f8010004 <__freertos_irq_stack_top+0xf7ff7424>
    3fc0:	0107d793          	srli	a5,a5,0x10
    3fc4:	0ff7f793          	zext.b	a5,a5
    3fc8:	fe078ae3          	beqz	a5,3fbc <bsp_printf+0x22c>
    3fcc:	00c6a023          	sw	a2,0(a3)
    3fd0:	feb712e3          	bne	a4,a1,3fb4 <bsp_printf+0x224>
    3fd4:	e3dff06f          	j	3e10 <bsp_printf+0x80>
    3fd8:	f80106b7          	lui	a3,0xf8010
    3fdc:	0046a703          	lw	a4,4(a3) # f8010004 <__freertos_irq_stack_top+0xf7ff7424>
    3fe0:	01075713          	srli	a4,a4,0x10
    3fe4:	0ff77713          	zext.b	a4,a4
    3fe8:	fe070ae3          	beqz	a4,3fdc <bsp_printf+0x24c>
    3fec:	02d00713          	li	a4,45
    3ff0:	00e6a023          	sw	a4,0(a3)
    3ff4:	40f007b3          	neg	a5,a5
    3ff8:	f09ff06f          	j	3f00 <bsp_printf+0x170>

00003ffc <stop>:
    3ffc:	00050593          	mv	a1,a0
    4000:	00005537          	lui	a0,0x5
    4004:	ff010113          	addi	sp,sp,-16
    4008:	26850513          	addi	a0,a0,616 # 5268 <_data+0x74>
    400c:	00112623          	sw	ra,12(sp)
    4010:	d81ff0ef          	jal	ra,3d90 <bsp_printf>
    4014:	00000013          	nop
    4018:	00000013          	nop
    401c:	ff9ff06f          	j	4014 <stop+0x18>

00004020 <service_frame>:
    4020:	01452783          	lw	a5,20(a0)
    4024:	fb010113          	addi	sp,sp,-80
    4028:	04812423          	sw	s0,72(sp)
    402c:	04112623          	sw	ra,76(sp)
    4030:	04912223          	sw	s1,68(sp)
    4034:	05212023          	sw	s2,64(sp)
    4038:	03312e23          	sw	s3,60(sp)
    403c:	03412c23          	sw	s4,56(sp)
    4040:	03512a23          	sw	s5,52(sp)
    4044:	03612823          	sw	s6,48(sp)
    4048:	03712623          	sw	s7,44(sp)
    404c:	03812423          	sw	s8,40(sp)
    4050:	03912223          	sw	s9,36(sp)
    4054:	03a12023          	sw	s10,32(sp)
    4058:	01b12e23          	sw	s11,28(sp)
    405c:	00050413          	mv	s0,a0
    4060:	08078463          	beqz	a5,40e8 <service_frame+0xc8>
    4064:	01052903          	lw	s2,16(a0)
    4068:	01852703          	lw	a4,24(a0)
    406c:	82818493          	addi	s1,gp,-2008 # 57a8 <slots>
    4070:	00391793          	slli	a5,s2,0x3
    4074:	00f486b3          	add	a3,s1,a5
    4078:	0006a683          	lw	a3,0(a3)
    407c:	24071863          	bnez	a4,42cc <service_frame+0x2ac>
    4080:	02452603          	lw	a2,36(a0)
    4084:	00052703          	lw	a4,0(a0)
    4088:	00891993          	slli	s3,s2,0x8
    408c:	4c060663          	beqz	a2,4558 <service_frame+0x538>
    4090:	00c72683          	lw	a3,12(a4)
    4094:	013489b3          	add	s3,s1,s3
    4098:	00f487b3          	add	a5,s1,a5
    409c:	0016f693          	andi	a3,a3,1
    40a0:	0007a783          	lw	a5,0(a5)
    40a4:	0a89a603          	lw	a2,168(s3)
    40a8:	0a09a583          	lw	a1,160(s3)
    40ac:	00442503          	lw	a0,4(s0)
    40b0:	0c069263          	bnez	a3,4174 <service_frame+0x154>
    40b4:	03872683          	lw	a3,56(a4)
    40b8:	02d79463          	bne	a5,a3,40e0 <service_frame+0xc0>
    40bc:	03872683          	lw	a3,56(a4)
    40c0:	40f686b3          	sub	a3,a3,a5
    40c4:	0a06c863          	bltz	a3,4174 <service_frame+0x154>
    40c8:	0ff0000f          	fence
    40cc:	08472683          	lw	a3,132(a4)
    40d0:	08072703          	lw	a4,128(a4)
    40d4:	04068c63          	beqz	a3,412c <service_frame+0x10c>
    40d8:	40e78733          	sub	a4,a5,a4
    40dc:	04074863          	bltz	a4,412c <service_frame+0x10c>
    40e0:	00b00513          	li	a0,11
    40e4:	f19ff0ef          	jal	ra,3ffc <stop>
    40e8:	03452783          	lw	a5,52(a0)
    40ec:	08079c63          	bnez	a5,4184 <service_frame+0x164>
    40f0:	04c12083          	lw	ra,76(sp)
    40f4:	04812403          	lw	s0,72(sp)
    40f8:	04412483          	lw	s1,68(sp)
    40fc:	04012903          	lw	s2,64(sp)
    4100:	03c12983          	lw	s3,60(sp)
    4104:	03812a03          	lw	s4,56(sp)
    4108:	03412a83          	lw	s5,52(sp)
    410c:	03012b03          	lw	s6,48(sp)
    4110:	02c12b83          	lw	s7,44(sp)
    4114:	02812c03          	lw	s8,40(sp)
    4118:	02412c83          	lw	s9,36(sp)
    411c:	02012d03          	lw	s10,32(sp)
    4120:	01c12d83          	lw	s11,28(sp)
    4124:	05010113          	addi	sp,sp,80
    4128:	00008067          	ret
    412c:	06452703          	lw	a4,100(a0)
    4130:	fae788e3          	beq	a5,a4,40e0 <service_frame+0xc0>
    4134:	00852703          	lw	a4,8(a0)
    4138:	00177693          	andi	a3,a4,1
    413c:	fa0682e3          	beqz	a3,40e0 <service_frame+0xc0>
    4140:	00277713          	andi	a4,a4,2
    4144:	02070863          	beqz	a4,4174 <service_frame+0x154>
    4148:	00259593          	slli	a1,a1,0x2
    414c:	0025d593          	srli	a1,a1,0x2
    4150:	01e61613          	slli	a2,a2,0x1e
    4154:	02f52823          	sw	a5,48(a0)
    4158:	00b66633          	or	a2,a2,a1
    415c:	02c52a23          	sw	a2,52(a0)
    4160:	0ff0000f          	fence
    4164:	00100793          	li	a5,1
    4168:	02f52c23          	sw	a5,56(a0)
    416c:	0ff0000f          	fence
    4170:	00f42c23          	sw	a5,24(s0)
    4174:	03442783          	lw	a5,52(s0)
    4178:	f6078ce3          	beqz	a5,40f0 <service_frame+0xd0>
    417c:	01442783          	lw	a5,20(s0)
    4180:	f60798e3          	bnez	a5,40f0 <service_frame+0xd0>
    4184:	00442783          	lw	a5,4(s0)
    4188:	03042a03          	lw	s4,48(s0)
    418c:	00042603          	lw	a2,0(s0)
    4190:	0087a703          	lw	a4,8(a5)
    4194:	00177693          	andi	a3,a4,1
    4198:	70068663          	beqz	a3,48a4 <service_frame+0x884>
    419c:	00277713          	andi	a4,a4,2
    41a0:	f40708e3          	beqz	a4,40f0 <service_frame+0xd0>
    41a4:	001a1993          	slli	s3,s4,0x1
    41a8:	0287a683          	lw	a3,40(a5)
    41ac:	01498733          	add	a4,s3,s4
    41b0:	82818493          	addi	s1,gp,-2008 # 57a8 <slots>
    41b4:	00471713          	slli	a4,a4,0x4
    41b8:	00e48933          	add	s2,s1,a4
    41bc:	36d92c23          	sw	a3,888(s2)
    41c0:	00c7a583          	lw	a1,12(a5)
    41c4:	36b92e23          	sw	a1,892(s2)
    41c8:	0107a583          	lw	a1,16(a5)
    41cc:	38b92023          	sw	a1,896(s2)
    41d0:	01c7a583          	lw	a1,28(a5)
    41d4:	38b92223          	sw	a1,900(s2)
    41d8:	02c7a783          	lw	a5,44(a5)
    41dc:	6cf6f463          	bgeu	a3,a5,48a4 <service_frame+0x884>
    41e0:	100005b7          	lui	a1,0x10000
    41e4:	6cf5e063          	bltu	a1,a5,48a4 <service_frame+0x884>
    41e8:	00c62583          	lw	a1,12(a2)
    41ec:	0015f593          	andi	a1,a1,1
    41f0:	f00590e3          	bnez	a1,40f0 <service_frame+0xd0>
    41f4:	04d62023          	sw	a3,64(a2)
    41f8:	04f62223          	sw	a5,68(a2)
    41fc:	0ff0000f          	fence
    4200:	00c62783          	lw	a5,12(a2)
    4204:	0017f793          	andi	a5,a5,1
    4208:	ee0794e3          	bnez	a5,40f0 <service_frame+0xd0>
    420c:	37848c13          	addi	s8,s1,888
    4210:	00100d13          	li	s10,1
    4214:	00ec0c33          	add	s8,s8,a4
    4218:	07a62e23          	sw	s10,124(a2)
    421c:	0ff0000f          	fence
    4220:	00842503          	lw	a0,8(s0)
    4224:	2a048593          	addi	a1,s1,672
    4228:	f8b0c7b7          	lui	a5,0xf8b0c
    422c:	ff87ab83          	lw	s7,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3418>
    4230:	f10ff0ef          	jal	ra,3940 <platform_snapshot>
    4234:	03042b03          	lw	s6,48(s0)
    4238:	00042a83          	lw	s5,0(s0)
    423c:	00810693          	addi	a3,sp,8
    4240:	003b1b13          	slli	s6,s6,0x3
    4244:	01648cb3          	add	s9,s1,s6
    4248:	000c8613          	mv	a2,s9
    424c:	000c0593          	mv	a1,s8
    4250:	000a8513          	mv	a0,s5
    4254:	df4ff0ef          	jal	ra,3848 <validate>
    4258:	06051663          	bnez	a0,42c4 <service_frame+0x2a4>
    425c:	3a794783          	lbu	a5,935(s2)
    4260:	06079263          	bnez	a5,42c4 <service_frame+0x2a4>
    4264:	088aa683          	lw	a3,136(s5)
    4268:	3a694703          	lbu	a4,934(s2)
    426c:	00800793          	li	a5,8
    4270:	40d787b3          	sub	a5,a5,a3
    4274:	50071263          	bnez	a4,4778 <service_frame+0x758>
    4278:	04fd7663          	bgeu	s10,a5,42c4 <service_frame+0x2a4>
    427c:	014985b3          	add	a1,s3,s4
    4280:	00459593          	slli	a1,a1,0x4
    4284:	00b485b3          	add	a1,s1,a1
    4288:	3a45d783          	lhu	a5,932(a1) # 100003a4 <__freertos_irq_stack_top+0xffe77c4>
    428c:	3845a703          	lw	a4,900(a1)
    4290:	3805a683          	lw	a3,896(a1)
    4294:	37c5a603          	lw	a2,892(a1)
    4298:	3785a583          	lw	a1,888(a1)
    429c:	00c10813          	addi	a6,sp,12
    42a0:	000a8513          	mv	a0,s5
    42a4:	cecff0ef          	jal	ra,3790 <engine_fill_submit>
    42a8:	00051e63          	bnez	a0,42c4 <service_frame+0x2a4>
    42ac:	00810693          	addi	a3,sp,8
    42b0:	000c8613          	mv	a2,s9
    42b4:	000c0593          	mv	a1,s8
    42b8:	000a8513          	mv	a0,s5
    42bc:	d8cff0ef          	jal	ra,3848 <validate>
    42c0:	4c050063          	beqz	a0,4780 <service_frame+0x760>
    42c4:	01000513          	li	a0,16
    42c8:	d35ff0ef          	jal	ra,3ffc <stop>
    42cc:	00452783          	lw	a5,4(a0)
    42d0:	05c7a703          	lw	a4,92(a5)
    42d4:	5c071c63          	bnez	a4,48ac <service_frame+0x88c>
    42d8:	0607a703          	lw	a4,96(a5)
    42dc:	5c071863          	bnez	a4,48ac <service_frame+0x88c>
    42e0:	0087a703          	lw	a4,8(a5)
    42e4:	02077713          	andi	a4,a4,32
    42e8:	e80706e3          	beqz	a4,4174 <service_frame+0x154>
    42ec:	0447a703          	lw	a4,68(a5)
    42f0:	e8d712e3          	bne	a4,a3,4174 <service_frame+0x154>
    42f4:	0ff0000f          	fence
    42f8:	0407a703          	lw	a4,64(a5)
    42fc:	01052a03          	lw	s4,16(a0)
    4300:	0687ac03          	lw	s8,104(a5)
    4304:	0487a603          	lw	a2,72(a5)
    4308:	04c7a683          	lw	a3,76(a5)
    430c:	0507ab03          	lw	s6,80(a5)
    4310:	0547ab83          	lw	s7,84(a5)
    4314:	f8b0c7b7          	lui	a5,0xf8b0c
    4318:	02052583          	lw	a1,32(a0)
    431c:	ff87aa83          	lw	s5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3418>
    4320:	00452703          	lw	a4,4(a0)
    4324:	008a1a13          	slli	s4,s4,0x8
    4328:	014487b3          	add	a5,s1,s4
    432c:	40ba8ab3          	sub	s5,s5,a1
    4330:	16c7ac23          	sw	a2,376(a5)
    4334:	0d57a823          	sw	s5,208(a5)
    4338:	16d7ae23          	sw	a3,380(a5)
    433c:	1967a023          	sw	s6,384(a5)
    4340:	1977a223          	sw	s7,388(a5)
    4344:	05872683          	lw	a3,88(a4)
    4348:	00c52503          	lw	a0,12(a0)
    434c:	0a07a903          	lw	s2,160(a5)
    4350:	0ed7a623          	sw	a3,236(a5)
    4354:	05c72683          	lw	a3,92(a4)
    4358:	3604a603          	lw	a2,864(s1)
    435c:	0a048593          	addi	a1,s1,160
    4360:	0ed7a823          	sw	a3,240(a5)
    4364:	06072703          	lw	a4,96(a4)
    4368:	3524a823          	sw	s2,848(s1)
    436c:	34d4ac23          	sw	a3,856(s1)
    4370:	0ee7aa23          	sw	a4,244(a5)
    4374:	34e4ae23          	sw	a4,860(s1)
    4378:	014589b3          	add	s3,a1,s4
    437c:	3a060e63          	beqz	a2,4738 <service_frame+0x718>
    4380:	0fc7a783          	lw	a5,252(a5)
    4384:	3704a603          	lw	a2,880(s1)
    4388:	3744a683          	lw	a3,884(s1)
    438c:	3644a703          	lw	a4,868(s1)
    4390:	00c78633          	add	a2,a5,a2
    4394:	00f637b3          	sltu	a5,a2,a5
    4398:	00d786b3          	add	a3,a5,a3
    439c:	00170c93          	addi	s9,a4,1
    43a0:	36c4a823          	sw	a2,880(s1)
    43a4:	36d4aa23          	sw	a3,884(s1)
    43a8:	3794a223          	sw	s9,868(s1)
    43ac:	0a0c0863          	beqz	s8,445c <service_frame+0x43c>
    43b0:	3684ad03          	lw	s10,872(s1)
    43b4:	36c4a783          	lw	a5,876(s1)
    43b8:	41ab0d33          	sub	s10,s6,s10
    43bc:	01ab3733          	sltu	a4,s6,s10
    43c0:	40fb87b3          	sub	a5,s7,a5
    43c4:	40e78db3          	sub	s11,a5,a4
    43c8:	00e79463          	bne	a5,a4,43d0 <service_frame+0x3b0>
    43cc:	098d6863          	bltu	s10,s8,445c <service_frame+0x43c>
    43d0:	00d667b3          	or	a5,a2,a3
    43d4:	08078463          	beqz	a5,445c <service_frame+0x43c>
    43d8:	01f69793          	slli	a5,a3,0x1f
    43dc:	00165713          	srli	a4,a2,0x1
    43e0:	02ac85b3          	mul	a1,s9,a0
    43e4:	00e7e733          	or	a4,a5,a4
    43e8:	0016d813          	srli	a6,a3,0x1
    43ec:	02acb7b3          	mulhu	a5,s9,a0
    43f0:	00e58533          	add	a0,a1,a4
    43f4:	00b535b3          	sltu	a1,a0,a1
    43f8:	010787b3          	add	a5,a5,a6
    43fc:	00f585b3          	add	a1,a1,a5
    4400:	4c4000ef          	jal	ra,48c4 <__udivdi3>
    4404:	039c0733          	mul	a4,s8,s9
    4408:	01fd9693          	slli	a3,s11,0x1f
    440c:	001d5793          	srli	a5,s10,0x1
    4410:	00f6e7b3          	or	a5,a3,a5
    4414:	34a4a423          	sw	a0,840(s1)
    4418:	001dd593          	srli	a1,s11,0x1
    441c:	000d0613          	mv	a2,s10
    4420:	000d8693          	mv	a3,s11
    4424:	039c3c33          	mulhu	s8,s8,s9
    4428:	00f70533          	add	a0,a4,a5
    442c:	00e53733          	sltu	a4,a0,a4
    4430:	00bc05b3          	add	a1,s8,a1
    4434:	00b705b3          	add	a1,a4,a1
    4438:	48c000ef          	jal	ra,48c4 <__udivdi3>
    443c:	00000793          	li	a5,0
    4440:	00000813          	li	a6,0
    4444:	34a4a623          	sw	a0,844(s1)
    4448:	3764a423          	sw	s6,872(s1)
    444c:	3774a623          	sw	s7,876(s1)
    4450:	36f4a823          	sw	a5,880(s1)
    4454:	3704aa23          	sw	a6,884(s1)
    4458:	3604a223          	sw	zero,868(s1)
    445c:	014486b3          	add	a3,s1,s4
    4460:	0b86a603          	lw	a2,184(a3)
    4464:	0c46a783          	lw	a5,196(a3)
    4468:	0c86a703          	lw	a4,200(a3)
    446c:	0cc6a503          	lw	a0,204(a3)
    4470:	00f607b3          	add	a5,a2,a5
    4474:	00e78733          	add	a4,a5,a4
    4478:	00f735b3          	sltu	a1,a4,a5
    447c:	00c7b633          	sltu	a2,a5,a2
    4480:	00a708b3          	add	a7,a4,a0
    4484:	00c58633          	add	a2,a1,a2
    4488:	00e8b733          	sltu	a4,a7,a4
    448c:	00c70733          	add	a4,a4,a2
    4490:	0d86a583          	lw	a1,216(a3)
    4494:	00100813          	li	a6,1
    4498:	00071463          	bnez	a4,44a0 <service_frame+0x480>
    449c:	0115b833          	sltu	a6,a1,a7
    44a0:	01448633          	add	a2,s1,s4
    44a4:	10062703          	lw	a4,256(a2)
    44a8:	10c62e03          	lw	t3,268(a2)
    44ac:	10862303          	lw	t1,264(a2)
    44b0:	11062883          	lw	a7,272(a2)
    44b4:	01c70733          	add	a4,a4,t3
    44b8:	00f5b7b3          	sltu	a5,a1,a5
    44bc:	00670733          	add	a4,a4,t1
    44c0:	0d06ae23          	sw	a6,220(a3)
    44c4:	0ef62023          	sw	a5,224(a2)
    44c8:	01170733          	add	a4,a4,a7
    44cc:	00155693          	srli	a3,a0,0x1
    44d0:	00e6f663          	bgeu	a3,a4,44dc <service_frame+0x4bc>
    44d4:	0027e793          	ori	a5,a5,2
    44d8:	0ef62023          	sw	a5,224(a2)
    44dc:	00a5fa63          	bgeu	a1,a0,44f0 <service_frame+0x4d0>
    44e0:	01448733          	add	a4,s1,s4
    44e4:	0e072783          	lw	a5,224(a4)
    44e8:	0047e793          	ori	a5,a5,4
    44ec:	0ef72023          	sw	a5,224(a4)
    44f0:	0155fa63          	bgeu	a1,s5,4504 <service_frame+0x4e4>
    44f4:	01448733          	add	a4,s1,s4
    44f8:	0e072783          	lw	a5,224(a4)
    44fc:	0087e793          	ori	a5,a5,8
    4500:	0ef72023          	sw	a5,224(a4)
    4504:	fff90613          	addi	a2,s2,-1
    4508:	7ff67613          	andi	a2,a2,2047
    450c:	00861613          	slli	a2,a2,0x8
    4510:	00a00537          	lui	a0,0xa00
    4514:	41360633          	sub	a2,a2,s3
    4518:	04050713          	addi	a4,a0,64 # a00040 <__freertos_irq_stack_top+0x9e7460>
    451c:	00098793          	mv	a5,s3
    4520:	10098593          	addi	a1,s3,256
    4524:	00e60633          	add	a2,a2,a4
    4528:	0007a683          	lw	a3,0(a5)
    452c:	00f60733          	add	a4,a2,a5
    4530:	00478793          	addi	a5,a5,4
    4534:	00d72023          	sw	a3,0(a4)
    4538:	fef598e3          	bne	a1,a5,4528 <service_frame+0x508>
    453c:	0330000f          	fence	rw,rw
    4540:	01448a33          	add	s4,s1,s4
    4544:	0a0a2783          	lw	a5,160(s4)
    4548:	00f52623          	sw	a5,12(a0)
    454c:	00042a23          	sw	zero,20(s0)
    4550:	00042c23          	sw	zero,24(s0)
    4554:	c21ff06f          	j	4174 <service_frame+0x154>
    4558:	03872783          	lw	a5,56(a4)
    455c:	40d787b3          	sub	a5,a5,a3
    4560:	b807c8e3          	bltz	a5,40f0 <service_frame+0xd0>
    4564:	0ff0000f          	fence
    4568:	08472783          	lw	a5,132(a4)
    456c:	08072703          	lw	a4,128(a4)
    4570:	1a079c63          	bnez	a5,4728 <service_frame+0x708>
    4574:	02442783          	lw	a5,36(s0)
    4578:	01042903          	lw	s2,16(s0)
    457c:	32079c63          	bnez	a5,48b4 <service_frame+0x894>
    4580:	f8b0c7b7          	lui	a5,0xf8b0c
    4584:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3418>
    4588:	00842503          	lw	a0,8(s0)
    458c:	01048593          	addi	a1,s1,16
    4590:	02f42023          	sw	a5,32(s0)
    4594:	bacff0ef          	jal	ra,3940 <platform_snapshot>
    4598:	02042a83          	lw	s5,32(s0)
    459c:	01c42a03          	lw	s4,28(s0)
    45a0:	00891993          	slli	s3,s2,0x8
    45a4:	013487b3          	add	a5,s1,s3
    45a8:	414a8933          	sub	s2,s5,s4
    45ac:	0a048513          	addi	a0,s1,160
    45b0:	05898693          	addi	a3,s3,88
    45b4:	0d27a623          	sw	s2,204(a5)
    45b8:	2b048613          	addi	a2,s1,688
    45bc:	02048793          	addi	a5,s1,32
    45c0:	00d506b3          	add	a3,a0,a3
    45c4:	0007a703          	lw	a4,0(a5)
    45c8:	00062583          	lw	a1,0(a2)
    45cc:	00478793          	addi	a5,a5,4
    45d0:	00460613          	addi	a2,a2,4
    45d4:	40b70733          	sub	a4,a4,a1
    45d8:	00e6a023          	sw	a4,0(a3)
    45dc:	00468693          	addi	a3,a3,4
    45e0:	fef512e3          	bne	a0,a5,45c4 <service_frame+0x5a4>
    45e4:	013487b3          	add	a5,s1,s3
    45e8:	0b47ab03          	lw	s6,180(a5)
    45ec:	0d47ab83          	lw	s7,212(a5)
    45f0:	000b0613          	mv	a2,s6
    45f4:	120b0663          	beqz	s6,4720 <service_frame+0x700>
    45f8:	00891793          	slli	a5,s2,0x8
    45fc:	00c78533          	add	a0,a5,a2
    4600:	00f537b3          	sltu	a5,a0,a5
    4604:	01895713          	srli	a4,s2,0x18
    4608:	00153593          	seqz	a1,a0
    460c:	00e787b3          	add	a5,a5,a4
    4610:	00000693          	li	a3,0
    4614:	fff50513          	addi	a0,a0,-1
    4618:	40b785b3          	sub	a1,a5,a1
    461c:	2a8000ef          	jal	ra,48c4 <__udivdi3>
    4620:	00058463          	beqz	a1,4628 <service_frame+0x608>
    4624:	fff00513          	li	a0,-1
    4628:	3304a683          	lw	a3,816(s1)
    462c:	0c068e63          	beqz	a3,4708 <service_frame+0x6e8>
    4630:	3344a603          	lw	a2,820(s1)
    4634:	fff00813          	li	a6,-1
    4638:	00361593          	slli	a1,a2,0x3
    463c:	40c58733          	sub	a4,a1,a2
    4640:	00a707b3          	add	a5,a4,a0
    4644:	00e5b5b3          	sltu	a1,a1,a4
    4648:	01d65613          	srli	a2,a2,0x1d
    464c:	00e7b733          	sltu	a4,a5,a4
    4650:	40b60633          	sub	a2,a2,a1
    4654:	00c70733          	add	a4,a4,a2
    4658:	01d71713          	slli	a4,a4,0x1d
    465c:	0037d793          	srli	a5,a5,0x3
    4660:	00f767b3          	or	a5,a4,a5
    4664:	32f4aa23          	sw	a5,820(s1)
    4668:	050b8663          	beq	s7,a6,46b4 <service_frame+0x694>
    466c:	33c4a783          	lw	a5,828(s1)
    4670:	00379613          	slli	a2,a5,0x3
    4674:	40f60733          	sub	a4,a2,a5
    4678:	00e63633          	sltu	a2,a2,a4
    467c:	01d7d793          	srli	a5,a5,0x1d
    4680:	40c78633          	sub	a2,a5,a2
    4684:	1f2bfc63          	bgeu	s7,s2,487c <service_frame+0x85c>
    4688:	41790933          	sub	s2,s2,s7
    468c:	00e90733          	add	a4,s2,a4
    4690:	3404a583          	lw	a1,832(s1)
    4694:	012737b3          	sltu	a5,a4,s2
    4698:	00c787b3          	add	a5,a5,a2
    469c:	01d79793          	slli	a5,a5,0x1d
    46a0:	00375713          	srli	a4,a4,0x3
    46a4:	00e7e733          	or	a4,a5,a4
    46a8:	00158793          	addi	a5,a1,1
    46ac:	32e4ae23          	sw	a4,828(s1)
    46b0:	34f4a023          	sw	a5,832(s1)
    46b4:	fff00793          	li	a5,-1
    46b8:	04f69e63          	bne	a3,a5,4714 <service_frame+0x6f4>
    46bc:	01042683          	lw	a3,16(s0)
    46c0:	00042703          	lw	a4,0(s0)
    46c4:	00369793          	slli	a5,a3,0x3
    46c8:	00f486b3          	add	a3,s1,a5
    46cc:	0046a583          	lw	a1,4(a3)
    46d0:	0006a603          	lw	a2,0(a3)
    46d4:	08058a63          	beqz	a1,4768 <service_frame+0x748>
    46d8:	03872583          	lw	a1,56(a4)
    46dc:	40c585b3          	sub	a1,a1,a2
    46e0:	0205c063          	bltz	a1,4700 <service_frame+0x6e0>
    46e4:	0ff0000f          	fence
    46e8:	08472583          	lw	a1,132(a4)
    46ec:	08072703          	lw	a4,128(a4)
    46f0:	04058e63          	beqz	a1,474c <service_frame+0x72c>
    46f4:	40e60633          	sub	a2,a2,a4
    46f8:	04064a63          	bltz	a2,474c <service_frame+0x72c>
    46fc:	0006a223          	sw	zero,4(a3)
    4700:	00a00513          	li	a0,10
    4704:	8f9ff0ef          	jal	ra,3ffc <stop>
    4708:	32a4aa23          	sw	a0,820(s1)
    470c:	3204ac23          	sw	zero,824(s1)
    4710:	3204ae23          	sw	zero,828(s1)
    4714:	00168693          	addi	a3,a3,1
    4718:	32d4a823          	sw	a3,816(s1)
    471c:	fa1ff06f          	j	46bc <service_frame+0x69c>
    4720:	00100613          	li	a2,1
    4724:	ed5ff06f          	j	45f8 <service_frame+0x5d8>
    4728:	40e686b3          	sub	a3,a3,a4
    472c:	e406c4e3          	bltz	a3,4574 <service_frame+0x554>
    4730:	00900513          	li	a0,9
    4734:	8c9ff0ef          	jal	ra,3ffc <stop>
    4738:	00100793          	li	a5,1
    473c:	36f4a023          	sw	a5,864(s1)
    4740:	3764a423          	sw	s6,872(s1)
    4744:	3774a623          	sw	s7,876(s1)
    4748:	d15ff06f          	j	445c <service_frame+0x43c>
    474c:	01042683          	lw	a3,16(s0)
    4750:	00f487b3          	add	a5,s1,a5
    4754:	01348733          	add	a4,s1,s3
    4758:	0b472b03          	lw	s6,180(a4)
    475c:	00042703          	lw	a4,0(s0)
    4760:	0007a223          	sw	zero,4(a5)
    4764:	00369793          	slli	a5,a3,0x3
    4768:	00100693          	li	a3,1
    476c:	02d42223          	sw	a3,36(s0)
    4770:	03642423          	sw	s6,40(s0)
    4774:	91dff06f          	j	4090 <service_frame+0x70>
    4778:	b2079ae3          	bnez	a5,42ac <service_frame+0x28c>
    477c:	b49ff06f          	j	42c4 <service_frame+0x2a4>
    4780:	088aa703          	lw	a4,136(s5)
    4784:	00800793          	li	a5,8
    4788:	b2f70ee3          	beq	a4,a5,42c4 <service_frame+0x2a4>
    478c:	014987b3          	add	a5,s3,s4
    4790:	00479793          	slli	a5,a5,0x4
    4794:	00f487b3          	add	a5,s1,a5
    4798:	3a67c703          	lbu	a4,934(a5)
    479c:	00e03733          	snez	a4,a4
    47a0:	00570713          	addi	a4,a4,5
    47a4:	00eaa823          	sw	a4,16(s5)
    47a8:	3787a703          	lw	a4,888(a5)
    47ac:	00eaac23          	sw	a4,24(s5)
    47b0:	3847a703          	lw	a4,900(a5)
    47b4:	02eaa423          	sw	a4,40(s5)
    47b8:	37c7a703          	lw	a4,892(a5)
    47bc:	04eaa823          	sw	a4,80(s5)
    47c0:	3807a703          	lw	a4,896(a5)
    47c4:	04eaaa23          	sw	a4,84(s5)
    47c8:	3a47d703          	lhu	a4,932(a5)
    47cc:	02eaa623          	sw	a4,44(s5)
    47d0:	3887a703          	lw	a4,904(a5)
    47d4:	08eaa623          	sw	a4,140(s5)
    47d8:	38c7a703          	lw	a4,908(a5)
    47dc:	08eaa823          	sw	a4,144(s5)
    47e0:	3907a703          	lw	a4,912(a5)
    47e4:	08eaaa23          	sw	a4,148(s5)
    47e8:	3947a703          	lw	a4,916(a5)
    47ec:	08eaac23          	sw	a4,152(s5)
    47f0:	3987a703          	lw	a4,920(a5)
    47f4:	08eaae23          	sw	a4,156(s5)
    47f8:	39c7a703          	lw	a4,924(a5)
    47fc:	0aeaa023          	sw	a4,160(s5)
    4800:	3a07a703          	lw	a4,928(a5)
    4804:	0aeaa223          	sw	a4,164(s5)
    4808:	3a77c783          	lbu	a5,935(a5)
    480c:	0cfaa623          	sw	a5,204(s5)
    4810:	0ff0000f          	fence
    4814:	00100713          	li	a4,1
    4818:	02eaa823          	sw	a4,48(s5)
    481c:	0ff0000f          	fence
    4820:	034aa783          	lw	a5,52(s5)
    4824:	01648b33          	add	s6,s1,s6
    4828:	03042583          	lw	a1,48(s0)
    482c:	00f12423          	sw	a5,8(sp)
    4830:	00fb2023          	sw	a5,0(s6)
    4834:	00eb2223          	sw	a4,4(s6)
    4838:	f8b0c637          	lui	a2,0xf8b0c
    483c:	ff862683          	lw	a3,-8(a2) # f8b0bff8 <__freertos_irq_stack_top+0xf8af3418>
    4840:	02c42783          	lw	a5,44(s0)
    4844:	00859513          	slli	a0,a1,0x8
    4848:	00a484b3          	add	s1,s1,a0
    484c:	417686b3          	sub	a3,a3,s7
    4850:	0cd4a423          	sw	a3,200(s1)
    4854:	00178793          	addi	a5,a5,1
    4858:	02f42623          	sw	a5,44(s0)
    485c:	0af4a023          	sw	a5,160(s1)
    4860:	00b42823          	sw	a1,16(s0)
    4864:	00e42a23          	sw	a4,20(s0)
    4868:	02042a23          	sw	zero,52(s0)
    486c:	02042223          	sw	zero,36(s0)
    4870:	ff862783          	lw	a5,-8(a2)
    4874:	00f42e23          	sw	a5,28(s0)
    4878:	879ff06f          	j	40f0 <service_frame+0xd0>
    487c:	415b87b3          	sub	a5,s7,s5
    4880:	014787b3          	add	a5,a5,s4
    4884:	00e78733          	add	a4,a5,a4
    4888:	00f737b3          	sltu	a5,a4,a5
    488c:	00c787b3          	add	a5,a5,a2
    4890:	01d79793          	slli	a5,a5,0x1d
    4894:	00375713          	srli	a4,a4,0x3
    4898:	00e7e733          	or	a4,a5,a4
    489c:	32e4ae23          	sw	a4,828(s1)
    48a0:	e15ff06f          	j	46b4 <service_frame+0x694>
    48a4:	00f00513          	li	a0,15
    48a8:	f54ff0ef          	jal	ra,3ffc <stop>
    48ac:	00c00513          	li	a0,12
    48b0:	f4cff0ef          	jal	ra,3ffc <stop>
    48b4:	00042703          	lw	a4,0(s0)
    48b8:	00891993          	slli	s3,s2,0x8
    48bc:	00391793          	slli	a5,s2,0x3
    48c0:	fd0ff06f          	j	4090 <service_frame+0x70>

000048c4 <__udivdi3>:
    48c4:	00060813          	mv	a6,a2
    48c8:	00050893          	mv	a7,a0
    48cc:	00058713          	mv	a4,a1
    48d0:	0e069263          	bnez	a3,49b4 <__udivdi3+0xf0>
    48d4:	14c5f263          	bgeu	a1,a2,4a18 <__udivdi3+0x154>
    48d8:	000107b7          	lui	a5,0x10
    48dc:	20f66263          	bltu	a2,a5,4ae0 <__udivdi3+0x21c>
    48e0:	010007b7          	lui	a5,0x1000
    48e4:	00f637b3          	sltu	a5,a2,a5
    48e8:	40f007b3          	neg	a5,a5
    48ec:	ff87f793          	andi	a5,a5,-8
    48f0:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe7438>
    48f4:	00f65333          	srl	t1,a2,a5
    48f8:	00001697          	auipc	a3,0x1
    48fc:	d9468693          	addi	a3,a3,-620 # 568c <__clz_tab>
    4900:	006686b3          	add	a3,a3,t1
    4904:	0006c683          	lbu	a3,0(a3)
    4908:	02000313          	li	t1,32
    490c:	00f687b3          	add	a5,a3,a5
    4910:	40f306b3          	sub	a3,t1,a5
    4914:	00f30c63          	beq	t1,a5,492c <__udivdi3+0x68>
    4918:	00d59733          	sll	a4,a1,a3
    491c:	00f557b3          	srl	a5,a0,a5
    4920:	00d61833          	sll	a6,a2,a3
    4924:	00e7e733          	or	a4,a5,a4
    4928:	00d518b3          	sll	a7,a0,a3
    492c:	01085613          	srli	a2,a6,0x10
    4930:	02c75533          	divu	a0,a4,a2
    4934:	01081693          	slli	a3,a6,0x10
    4938:	0106d693          	srli	a3,a3,0x10
    493c:	0108d793          	srli	a5,a7,0x10
    4940:	02c77733          	remu	a4,a4,a2
    4944:	02a685b3          	mul	a1,a3,a0
    4948:	01071713          	slli	a4,a4,0x10
    494c:	00e7e7b3          	or	a5,a5,a4
    4950:	00b7fc63          	bgeu	a5,a1,4968 <__udivdi3+0xa4>
    4954:	00f807b3          	add	a5,a6,a5
    4958:	fff50713          	addi	a4,a0,-1
    495c:	0107e463          	bltu	a5,a6,4964 <__udivdi3+0xa0>
    4960:	40b7e263          	bltu	a5,a1,4d64 <engine.c.abacf3a2+0x1e4>
    4964:	00070513          	mv	a0,a4
    4968:	40b787b3          	sub	a5,a5,a1
    496c:	02c7d733          	divu	a4,a5,a2
    4970:	01089893          	slli	a7,a7,0x10
    4974:	0108d893          	srli	a7,a7,0x10
    4978:	02c7f7b3          	remu	a5,a5,a2
    497c:	02e686b3          	mul	a3,a3,a4
    4980:	01079793          	slli	a5,a5,0x10
    4984:	00f8e8b3          	or	a7,a7,a5
    4988:	00d8fe63          	bgeu	a7,a3,49a4 <__udivdi3+0xe0>
    498c:	011808b3          	add	a7,a6,a7
    4990:	fff70793          	addi	a5,a4,-1
    4994:	0108e663          	bltu	a7,a6,49a0 <__udivdi3+0xdc>
    4998:	ffe70713          	addi	a4,a4,-2
    499c:	00d8e463          	bltu	a7,a3,49a4 <__udivdi3+0xe0>
    49a0:	00078713          	mv	a4,a5
    49a4:	01051513          	slli	a0,a0,0x10
    49a8:	00e56533          	or	a0,a0,a4
    49ac:	00000593          	li	a1,0
    49b0:	00008067          	ret
    49b4:	00d5f863          	bgeu	a1,a3,49c4 <__udivdi3+0x100>
    49b8:	00000593          	li	a1,0
    49bc:	00000513          	li	a0,0
    49c0:	00008067          	ret
    49c4:	000107b7          	lui	a5,0x10
    49c8:	1ef6ea63          	bltu	a3,a5,4bbc <engine.c.abacf3a2+0x3c>
    49cc:	010007b7          	lui	a5,0x1000
    49d0:	00f6b7b3          	sltu	a5,a3,a5
    49d4:	40f007b3          	neg	a5,a5
    49d8:	ff87f793          	andi	a5,a5,-8
    49dc:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe7438>
    49e0:	00f6d833          	srl	a6,a3,a5
    49e4:	00001717          	auipc	a4,0x1
    49e8:	ca870713          	addi	a4,a4,-856 # 568c <__clz_tab>
    49ec:	01070733          	add	a4,a4,a6
    49f0:	00074703          	lbu	a4,0(a4)
    49f4:	02000893          	li	a7,32
    49f8:	00f70733          	add	a4,a4,a5
    49fc:	40e88833          	sub	a6,a7,a4
    4a00:	1ee89663          	bne	a7,a4,4bec <engine.c.abacf3a2+0x6c>
    4a04:	32b6e463          	bltu	a3,a1,4d2c <engine.c.abacf3a2+0x1ac>
    4a08:	00c53533          	sltu	a0,a0,a2
    4a0c:	00154513          	xori	a0,a0,1
    4a10:	00000593          	li	a1,0
    4a14:	00008067          	ret
    4a18:	0c060c63          	beqz	a2,4af0 <__udivdi3+0x22c>
    4a1c:	000107b7          	lui	a5,0x10
    4a20:	2ef67c63          	bgeu	a2,a5,4d18 <engine.c.abacf3a2+0x198>
    4a24:	10063713          	sltiu	a4,a2,256
    4a28:	00174713          	xori	a4,a4,1
    4a2c:	00371713          	slli	a4,a4,0x3
    4a30:	00e656b3          	srl	a3,a2,a4
    4a34:	00001797          	auipc	a5,0x1
    4a38:	c5878793          	addi	a5,a5,-936 # 568c <__clz_tab>
    4a3c:	00d787b3          	add	a5,a5,a3
    4a40:	0007c783          	lbu	a5,0(a5)
    4a44:	02000693          	li	a3,32
    4a48:	00e787b3          	add	a5,a5,a4
    4a4c:	40f68eb3          	sub	t4,a3,a5
    4a50:	0cf69463          	bne	a3,a5,4b18 <__udivdi3+0x254>
    4a54:	40c587b3          	sub	a5,a1,a2
    4a58:	01065693          	srli	a3,a2,0x10
    4a5c:	01061613          	slli	a2,a2,0x10
    4a60:	01065613          	srli	a2,a2,0x10
    4a64:	00100593          	li	a1,1
    4a68:	02d7d533          	divu	a0,a5,a3
    4a6c:	0108d713          	srli	a4,a7,0x10
    4a70:	02d7f7b3          	remu	a5,a5,a3
    4a74:	02c50333          	mul	t1,a0,a2
    4a78:	01079793          	slli	a5,a5,0x10
    4a7c:	00f767b3          	or	a5,a4,a5
    4a80:	0067fc63          	bgeu	a5,t1,4a98 <__udivdi3+0x1d4>
    4a84:	00f807b3          	add	a5,a6,a5
    4a88:	fff50713          	addi	a4,a0,-1
    4a8c:	0107e463          	bltu	a5,a6,4a94 <__udivdi3+0x1d0>
    4a90:	2c67e463          	bltu	a5,t1,4d58 <engine.c.abacf3a2+0x1d8>
    4a94:	00070513          	mv	a0,a4
    4a98:	406787b3          	sub	a5,a5,t1
    4a9c:	02d7d733          	divu	a4,a5,a3
    4aa0:	01089893          	slli	a7,a7,0x10
    4aa4:	0108d893          	srli	a7,a7,0x10
    4aa8:	02d7f7b3          	remu	a5,a5,a3
    4aac:	02c70633          	mul	a2,a4,a2
    4ab0:	01079793          	slli	a5,a5,0x10
    4ab4:	00f8e8b3          	or	a7,a7,a5
    4ab8:	00c8fe63          	bgeu	a7,a2,4ad4 <__udivdi3+0x210>
    4abc:	011808b3          	add	a7,a6,a7
    4ac0:	fff70793          	addi	a5,a4,-1
    4ac4:	0108e663          	bltu	a7,a6,4ad0 <__udivdi3+0x20c>
    4ac8:	ffe70713          	addi	a4,a4,-2
    4acc:	00c8e463          	bltu	a7,a2,4ad4 <__udivdi3+0x210>
    4ad0:	00078713          	mv	a4,a5
    4ad4:	01051513          	slli	a0,a0,0x10
    4ad8:	00e56533          	or	a0,a0,a4
    4adc:	00008067          	ret
    4ae0:	10063793          	sltiu	a5,a2,256
    4ae4:	0017c793          	xori	a5,a5,1
    4ae8:	00379793          	slli	a5,a5,0x3
    4aec:	e09ff06f          	j	48f4 <__udivdi3+0x30>
    4af0:	00000693          	li	a3,0
    4af4:	00001797          	auipc	a5,0x1
    4af8:	b9878793          	addi	a5,a5,-1128 # 568c <__clz_tab>
    4afc:	00d787b3          	add	a5,a5,a3
    4b00:	0007c783          	lbu	a5,0(a5)
    4b04:	00000713          	li	a4,0
    4b08:	02000693          	li	a3,32
    4b0c:	00e787b3          	add	a5,a5,a4
    4b10:	40f68eb3          	sub	t4,a3,a5
    4b14:	f4f680e3          	beq	a3,a5,4a54 <__udivdi3+0x190>
    4b18:	01d61833          	sll	a6,a2,t4
    4b1c:	00f5d333          	srl	t1,a1,a5
    4b20:	01085693          	srli	a3,a6,0x10
    4b24:	02d35e33          	divu	t3,t1,a3
    4b28:	01081613          	slli	a2,a6,0x10
    4b2c:	01d595b3          	sll	a1,a1,t4
    4b30:	01065613          	srli	a2,a2,0x10
    4b34:	00f557b3          	srl	a5,a0,a5
    4b38:	00b7e7b3          	or	a5,a5,a1
    4b3c:	0107d713          	srli	a4,a5,0x10
    4b40:	01d518b3          	sll	a7,a0,t4
    4b44:	02d37333          	remu	t1,t1,a3
    4b48:	03c605b3          	mul	a1,a2,t3
    4b4c:	01031313          	slli	t1,t1,0x10
    4b50:	00676733          	or	a4,a4,t1
    4b54:	00b77e63          	bgeu	a4,a1,4b70 <main.c.f9ff5064+0x44>
    4b58:	00e80733          	add	a4,a6,a4
    4b5c:	fffe0513          	addi	a0,t3,-1
    4b60:	1f076463          	bltu	a4,a6,4d48 <engine.c.abacf3a2+0x1c8>
    4b64:	1eb77263          	bgeu	a4,a1,4d48 <engine.c.abacf3a2+0x1c8>
    4b68:	ffee0e13          	addi	t3,t3,-2
    4b6c:	01070733          	add	a4,a4,a6
    4b70:	40b70733          	sub	a4,a4,a1
    4b74:	02d75533          	divu	a0,a4,a3
    4b78:	01079793          	slli	a5,a5,0x10
    4b7c:	0107d793          	srli	a5,a5,0x10
    4b80:	02d77733          	remu	a4,a4,a3
    4b84:	02a60333          	mul	t1,a2,a0
    4b88:	01071713          	slli	a4,a4,0x10
    4b8c:	00e7e7b3          	or	a5,a5,a4
    4b90:	0067fe63          	bgeu	a5,t1,4bac <engine.c.abacf3a2+0x2c>
    4b94:	00f807b3          	add	a5,a6,a5
    4b98:	fff50713          	addi	a4,a0,-1
    4b9c:	1907ee63          	bltu	a5,a6,4d38 <engine.c.abacf3a2+0x1b8>
    4ba0:	1867fc63          	bgeu	a5,t1,4d38 <engine.c.abacf3a2+0x1b8>
    4ba4:	ffe50513          	addi	a0,a0,-2
    4ba8:	010787b3          	add	a5,a5,a6
    4bac:	010e1593          	slli	a1,t3,0x10
    4bb0:	406787b3          	sub	a5,a5,t1
    4bb4:	00a5e5b3          	or	a1,a1,a0
    4bb8:	eb1ff06f          	j	4a68 <__udivdi3+0x1a4>
    4bbc:	1006b793          	sltiu	a5,a3,256
    4bc0:	0017c793          	xori	a5,a5,1
    4bc4:	00379793          	slli	a5,a5,0x3
    4bc8:	00f6d833          	srl	a6,a3,a5
    4bcc:	00001717          	auipc	a4,0x1
    4bd0:	ac070713          	addi	a4,a4,-1344 # 568c <__clz_tab>
    4bd4:	01070733          	add	a4,a4,a6
    4bd8:	00074703          	lbu	a4,0(a4)
    4bdc:	02000893          	li	a7,32
    4be0:	00f70733          	add	a4,a4,a5
    4be4:	40e88833          	sub	a6,a7,a4
    4be8:	e0e88ee3          	beq	a7,a4,4a04 <__udivdi3+0x140>
    4bec:	00e65e33          	srl	t3,a2,a4
    4bf0:	010696b3          	sll	a3,a3,a6
    4bf4:	00de6e33          	or	t3,t3,a3
    4bf8:	00e5d8b3          	srl	a7,a1,a4
    4bfc:	010e5e93          	srli	t4,t3,0x10
    4c00:	03d8d7b3          	divu	a5,a7,t4
    4c04:	010e1313          	slli	t1,t3,0x10
    4c08:	010595b3          	sll	a1,a1,a6
    4c0c:	01035313          	srli	t1,t1,0x10
    4c10:	00e55733          	srl	a4,a0,a4
    4c14:	00b76733          	or	a4,a4,a1
    4c18:	01075693          	srli	a3,a4,0x10
    4c1c:	01061633          	sll	a2,a2,a6
    4c20:	03d8f8b3          	remu	a7,a7,t4
    4c24:	02f305b3          	mul	a1,t1,a5
    4c28:	01089893          	slli	a7,a7,0x10
    4c2c:	0116e6b3          	or	a3,a3,a7
    4c30:	00b6fe63          	bgeu	a3,a1,4c4c <engine.c.abacf3a2+0xcc>
    4c34:	00de06b3          	add	a3,t3,a3
    4c38:	fff78893          	addi	a7,a5,-1
    4c3c:	11c6ea63          	bltu	a3,t3,4d50 <engine.c.abacf3a2+0x1d0>
    4c40:	10b6f863          	bgeu	a3,a1,4d50 <engine.c.abacf3a2+0x1d0>
    4c44:	ffe78793          	addi	a5,a5,-2
    4c48:	01c686b3          	add	a3,a3,t3
    4c4c:	40b686b3          	sub	a3,a3,a1
    4c50:	03d6d5b3          	divu	a1,a3,t4
    4c54:	01071713          	slli	a4,a4,0x10
    4c58:	01075713          	srli	a4,a4,0x10
    4c5c:	03d6f6b3          	remu	a3,a3,t4
    4c60:	02b308b3          	mul	a7,t1,a1
    4c64:	01069693          	slli	a3,a3,0x10
    4c68:	00d76733          	or	a4,a4,a3
    4c6c:	01177e63          	bgeu	a4,a7,4c88 <engine.c.abacf3a2+0x108>
    4c70:	00ee0733          	add	a4,t3,a4
    4c74:	fff58693          	addi	a3,a1,-1
    4c78:	0dc76463          	bltu	a4,t3,4d40 <engine.c.abacf3a2+0x1c0>
    4c7c:	0d177263          	bgeu	a4,a7,4d40 <engine.c.abacf3a2+0x1c0>
    4c80:	ffe58593          	addi	a1,a1,-2
    4c84:	01c70733          	add	a4,a4,t3
    4c88:	01079793          	slli	a5,a5,0x10
    4c8c:	00010eb7          	lui	t4,0x10
    4c90:	00b7e7b3          	or	a5,a5,a1
    4c94:	fffe8693          	addi	a3,t4,-1 # ffff <game_runtime.c.84adc005+0x7aec>
    4c98:	00d7f5b3          	and	a1,a5,a3
    4c9c:	0107d313          	srli	t1,a5,0x10
    4ca0:	00d676b3          	and	a3,a2,a3
    4ca4:	01065613          	srli	a2,a2,0x10
    4ca8:	02d58e33          	mul	t3,a1,a3
    4cac:	41170733          	sub	a4,a4,a7
    4cb0:	02d306b3          	mul	a3,t1,a3
    4cb4:	010e5893          	srli	a7,t3,0x10
    4cb8:	02c585b3          	mul	a1,a1,a2
    4cbc:	00d585b3          	add	a1,a1,a3
    4cc0:	00b885b3          	add	a1,a7,a1
    4cc4:	02c30333          	mul	t1,t1,a2
    4cc8:	00d5f463          	bgeu	a1,a3,4cd0 <engine.c.abacf3a2+0x150>
    4ccc:	01d30333          	add	t1,t1,t4
    4cd0:	0105d693          	srli	a3,a1,0x10
    4cd4:	006686b3          	add	a3,a3,t1
    4cd8:	02d76a63          	bltu	a4,a3,4d0c <engine.c.abacf3a2+0x18c>
    4cdc:	00d70863          	beq	a4,a3,4cec <engine.c.abacf3a2+0x16c>
    4ce0:	00078513          	mv	a0,a5
    4ce4:	00000593          	li	a1,0
    4ce8:	00008067          	ret
    4cec:	000106b7          	lui	a3,0x10
    4cf0:	fff68693          	addi	a3,a3,-1 # ffff <game_runtime.c.84adc005+0x7aec>
    4cf4:	00d5f733          	and	a4,a1,a3
    4cf8:	01071713          	slli	a4,a4,0x10
    4cfc:	00de7e33          	and	t3,t3,a3
    4d00:	01051533          	sll	a0,a0,a6
    4d04:	01c70733          	add	a4,a4,t3
    4d08:	fce57ce3          	bgeu	a0,a4,4ce0 <engine.c.abacf3a2+0x160>
    4d0c:	fff78513          	addi	a0,a5,-1
    4d10:	00000593          	li	a1,0
    4d14:	00008067          	ret
    4d18:	010007b7          	lui	a5,0x1000
    4d1c:	04f67a63          	bgeu	a2,a5,4d70 <engine.c.abacf3a2+0x1f0>
    4d20:	01065693          	srli	a3,a2,0x10
    4d24:	01000713          	li	a4,16
    4d28:	d0dff06f          	j	4a34 <__udivdi3+0x170>
    4d2c:	00000593          	li	a1,0
    4d30:	00100513          	li	a0,1
    4d34:	00008067          	ret
    4d38:	00070513          	mv	a0,a4
    4d3c:	e71ff06f          	j	4bac <engine.c.abacf3a2+0x2c>
    4d40:	00068593          	mv	a1,a3
    4d44:	f45ff06f          	j	4c88 <engine.c.abacf3a2+0x108>
    4d48:	00050e13          	mv	t3,a0
    4d4c:	e25ff06f          	j	4b70 <main.c.f9ff5064+0x44>
    4d50:	00088793          	mv	a5,a7
    4d54:	ef9ff06f          	j	4c4c <engine.c.abacf3a2+0xcc>
    4d58:	ffe50513          	addi	a0,a0,-2
    4d5c:	010787b3          	add	a5,a5,a6
    4d60:	d39ff06f          	j	4a98 <__udivdi3+0x1d4>
    4d64:	ffe50513          	addi	a0,a0,-2
    4d68:	010787b3          	add	a5,a5,a6
    4d6c:	bfdff06f          	j	4968 <__udivdi3+0xa4>
    4d70:	01865693          	srli	a3,a2,0x18
    4d74:	01800713          	li	a4,24
    4d78:	cbdff06f          	j	4a34 <__udivdi3+0x170>

00004d7c <__umoddi3>:
    4d7c:	00060813          	mv	a6,a2
    4d80:	00050893          	mv	a7,a0
    4d84:	00058313          	mv	t1,a1
    4d88:	00058713          	mv	a4,a1
    4d8c:	0c069a63          	bnez	a3,4e60 <__umoddi3+0xe4>
    4d90:	12c5fe63          	bgeu	a1,a2,4ecc <__umoddi3+0x150>
    4d94:	000107b7          	lui	a5,0x10
    4d98:	1ef66063          	bltu	a2,a5,4f78 <display.c.d42167d6+0x29>
    4d9c:	010007b7          	lui	a5,0x1000
    4da0:	00f637b3          	sltu	a5,a2,a5
    4da4:	40f007b3          	neg	a5,a5
    4da8:	ff87f793          	andi	a5,a5,-8
    4dac:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe7438>
    4db0:	00f65333          	srl	t1,a2,a5
    4db4:	00001697          	auipc	a3,0x1
    4db8:	8d868693          	addi	a3,a3,-1832 # 568c <__clz_tab>
    4dbc:	006686b3          	add	a3,a3,t1
    4dc0:	0006c683          	lbu	a3,0(a3)
    4dc4:	02000313          	li	t1,32
    4dc8:	00f687b3          	add	a5,a3,a5
    4dcc:	40f306b3          	sub	a3,t1,a5
    4dd0:	00f30c63          	beq	t1,a5,4de8 <__umoddi3+0x6c>
    4dd4:	00d59733          	sll	a4,a1,a3
    4dd8:	00f557b3          	srl	a5,a0,a5
    4ddc:	00d61833          	sll	a6,a2,a3
    4de0:	00e7e733          	or	a4,a5,a4
    4de4:	00d518b3          	sll	a7,a0,a3
    4de8:	01085593          	srli	a1,a6,0x10
    4dec:	02b75633          	divu	a2,a4,a1
    4df0:	01081313          	slli	t1,a6,0x10
    4df4:	01035313          	srli	t1,t1,0x10
    4df8:	0108d793          	srli	a5,a7,0x10
    4dfc:	02b77733          	remu	a4,a4,a1
    4e00:	02660633          	mul	a2,a2,t1
    4e04:	01071713          	slli	a4,a4,0x10
    4e08:	00e7e7b3          	or	a5,a5,a4
    4e0c:	00c7f863          	bgeu	a5,a2,4e1c <__umoddi3+0xa0>
    4e10:	00f807b3          	add	a5,a6,a5
    4e14:	0107e463          	bltu	a5,a6,4e1c <__umoddi3+0xa0>
    4e18:	3cc7e463          	bltu	a5,a2,51e0 <display.c.d42167d6+0x291>
    4e1c:	40c787b3          	sub	a5,a5,a2
    4e20:	02b7d733          	divu	a4,a5,a1
    4e24:	01089513          	slli	a0,a7,0x10
    4e28:	01055513          	srli	a0,a0,0x10
    4e2c:	02b7f7b3          	remu	a5,a5,a1
    4e30:	02670733          	mul	a4,a4,t1
    4e34:	01079793          	slli	a5,a5,0x10
    4e38:	00f56533          	or	a0,a0,a5
    4e3c:	00e57a63          	bgeu	a0,a4,4e50 <__umoddi3+0xd4>
    4e40:	00a80533          	add	a0,a6,a0
    4e44:	01056663          	bltu	a0,a6,4e50 <__umoddi3+0xd4>
    4e48:	00e57463          	bgeu	a0,a4,4e50 <__umoddi3+0xd4>
    4e4c:	01050533          	add	a0,a0,a6
    4e50:	40e50533          	sub	a0,a0,a4
    4e54:	00d55533          	srl	a0,a0,a3
    4e58:	00000593          	li	a1,0
    4e5c:	00008067          	ret
    4e60:	00d5f463          	bgeu	a1,a3,4e68 <__umoddi3+0xec>
    4e64:	00008067          	ret
    4e68:	000107b7          	lui	a5,0x10
    4e6c:	1cf6e863          	bltu	a3,a5,503c <display.c.d42167d6+0xed>
    4e70:	010007b7          	lui	a5,0x1000
    4e74:	00f6b7b3          	sltu	a5,a3,a5
    4e78:	40f007b3          	neg	a5,a5
    4e7c:	ff87f793          	andi	a5,a5,-8
    4e80:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe7438>
    4e84:	00f6d833          	srl	a6,a3,a5
    4e88:	00001717          	auipc	a4,0x1
    4e8c:	80470713          	addi	a4,a4,-2044 # 568c <__clz_tab>
    4e90:	01070733          	add	a4,a4,a6
    4e94:	00074703          	lbu	a4,0(a4)
    4e98:	02000e13          	li	t3,32
    4e9c:	00f70733          	add	a4,a4,a5
    4ea0:	40ee0833          	sub	a6,t3,a4
    4ea4:	1cee1463          	bne	t3,a4,506c <display.c.d42167d6+0x11d>
    4ea8:	00b6e463          	bltu	a3,a1,4eb0 <__umoddi3+0x134>
    4eac:	00c56a63          	bltu	a0,a2,4ec0 <__umoddi3+0x144>
    4eb0:	40c508b3          	sub	a7,a0,a2
    4eb4:	40d586b3          	sub	a3,a1,a3
    4eb8:	01153333          	sltu	t1,a0,a7
    4ebc:	40668333          	sub	t1,a3,t1
    4ec0:	00088513          	mv	a0,a7
    4ec4:	00030593          	mv	a1,t1
    4ec8:	00008067          	ret
    4ecc:	0a060e63          	beqz	a2,4f88 <display.c.d42167d6+0x39>
    4ed0:	000107b7          	lui	a5,0x10
    4ed4:	2ef67463          	bgeu	a2,a5,51bc <display.c.d42167d6+0x26d>
    4ed8:	10063713          	sltiu	a4,a2,256
    4edc:	00174713          	xori	a4,a4,1
    4ee0:	00371713          	slli	a4,a4,0x3
    4ee4:	00e656b3          	srl	a3,a2,a4
    4ee8:	00000797          	auipc	a5,0x0
    4eec:	7a478793          	addi	a5,a5,1956 # 568c <__clz_tab>
    4ef0:	00d787b3          	add	a5,a5,a3
    4ef4:	0007c783          	lbu	a5,0(a5)
    4ef8:	02000313          	li	t1,32
    4efc:	00e787b3          	add	a5,a5,a4
    4f00:	40f306b3          	sub	a3,t1,a5
    4f04:	0af31663          	bne	t1,a5,4fb0 <display.c.d42167d6+0x61>
    4f08:	40c58733          	sub	a4,a1,a2
    4f0c:	01065313          	srli	t1,a2,0x10
    4f10:	01061613          	slli	a2,a2,0x10
    4f14:	01065613          	srli	a2,a2,0x10
    4f18:	026755b3          	divu	a1,a4,t1
    4f1c:	0108d793          	srli	a5,a7,0x10
    4f20:	02677733          	remu	a4,a4,t1
    4f24:	02c585b3          	mul	a1,a1,a2
    4f28:	01071713          	slli	a4,a4,0x10
    4f2c:	00e7e7b3          	or	a5,a5,a4
    4f30:	00b7fa63          	bgeu	a5,a1,4f44 <__umoddi3+0x1c8>
    4f34:	00f807b3          	add	a5,a6,a5
    4f38:	0107e663          	bltu	a5,a6,4f44 <__umoddi3+0x1c8>
    4f3c:	00b7f463          	bgeu	a5,a1,4f44 <__umoddi3+0x1c8>
    4f40:	010787b3          	add	a5,a5,a6
    4f44:	40b787b3          	sub	a5,a5,a1
    4f48:	0267d733          	divu	a4,a5,t1
    4f4c:	01089893          	slli	a7,a7,0x10
    4f50:	0108d893          	srli	a7,a7,0x10
    4f54:	0267f7b3          	remu	a5,a5,t1
    4f58:	02c70733          	mul	a4,a4,a2
    4f5c:	01079513          	slli	a0,a5,0x10
    4f60:	00a8e533          	or	a0,a7,a0
    4f64:	ece56ee3          	bltu	a0,a4,4e40 <__umoddi3+0xc4>
    4f68:	40e50533          	sub	a0,a0,a4
    4f6c:	00d55533          	srl	a0,a0,a3
    4f70:	00000593          	li	a1,0
    4f74:	00008067          	ret
    4f78:	10063793          	sltiu	a5,a2,256
    4f7c:	0017c793          	xori	a5,a5,1
    4f80:	00379793          	slli	a5,a5,0x3
    4f84:	e2dff06f          	j	4db0 <__umoddi3+0x34>
    4f88:	00000693          	li	a3,0
    4f8c:	00000797          	auipc	a5,0x0
    4f90:	70078793          	addi	a5,a5,1792 # 568c <__clz_tab>
    4f94:	00d787b3          	add	a5,a5,a3
    4f98:	0007c783          	lbu	a5,0(a5)
    4f9c:	00000713          	li	a4,0
    4fa0:	02000313          	li	t1,32
    4fa4:	00e787b3          	add	a5,a5,a4
    4fa8:	40f306b3          	sub	a3,t1,a5
    4fac:	f4f30ee3          	beq	t1,a5,4f08 <__umoddi3+0x18c>
    4fb0:	00d61833          	sll	a6,a2,a3
    4fb4:	00f5de33          	srl	t3,a1,a5
    4fb8:	01085313          	srli	t1,a6,0x10
    4fbc:	026e5eb3          	divu	t4,t3,t1
    4fc0:	01081613          	slli	a2,a6,0x10
    4fc4:	00d595b3          	sll	a1,a1,a3
    4fc8:	00f55733          	srl	a4,a0,a5
    4fcc:	01065613          	srli	a2,a2,0x10
    4fd0:	00b76733          	or	a4,a4,a1
    4fd4:	01075793          	srli	a5,a4,0x10
    4fd8:	00d518b3          	sll	a7,a0,a3
    4fdc:	026e7e33          	remu	t3,t3,t1
    4fe0:	02ce85b3          	mul	a1,t4,a2
    4fe4:	010e1e13          	slli	t3,t3,0x10
    4fe8:	01c7e7b3          	or	a5,a5,t3
    4fec:	00b7fa63          	bgeu	a5,a1,5000 <display.c.d42167d6+0xb1>
    4ff0:	00f807b3          	add	a5,a6,a5
    4ff4:	0107e663          	bltu	a5,a6,5000 <display.c.d42167d6+0xb1>
    4ff8:	00b7f463          	bgeu	a5,a1,5000 <display.c.d42167d6+0xb1>
    4ffc:	010787b3          	add	a5,a5,a6
    5000:	40b787b3          	sub	a5,a5,a1
    5004:	0267d5b3          	divu	a1,a5,t1
    5008:	01071713          	slli	a4,a4,0x10
    500c:	01075713          	srli	a4,a4,0x10
    5010:	0267f7b3          	remu	a5,a5,t1
    5014:	02c585b3          	mul	a1,a1,a2
    5018:	01079793          	slli	a5,a5,0x10
    501c:	00f76733          	or	a4,a4,a5
    5020:	00b77a63          	bgeu	a4,a1,5034 <display.c.d42167d6+0xe5>
    5024:	00e80733          	add	a4,a6,a4
    5028:	01076663          	bltu	a4,a6,5034 <display.c.d42167d6+0xe5>
    502c:	00b77463          	bgeu	a4,a1,5034 <display.c.d42167d6+0xe5>
    5030:	01070733          	add	a4,a4,a6
    5034:	40b70733          	sub	a4,a4,a1
    5038:	ee1ff06f          	j	4f18 <__umoddi3+0x19c>
    503c:	1006b793          	sltiu	a5,a3,256
    5040:	0017c793          	xori	a5,a5,1
    5044:	00379793          	slli	a5,a5,0x3
    5048:	00f6d833          	srl	a6,a3,a5
    504c:	00000717          	auipc	a4,0x0
    5050:	64070713          	addi	a4,a4,1600 # 568c <__clz_tab>
    5054:	01070733          	add	a4,a4,a6
    5058:	00074703          	lbu	a4,0(a4)
    505c:	02000e13          	li	t3,32
    5060:	00f70733          	add	a4,a4,a5
    5064:	40ee0833          	sub	a6,t3,a4
    5068:	e4ee00e3          	beq	t3,a4,4ea8 <__umoddi3+0x12c>
    506c:	010696b3          	sll	a3,a3,a6
    5070:	00e658b3          	srl	a7,a2,a4
    5074:	00d8e8b3          	or	a7,a7,a3
    5078:	00e5de33          	srl	t3,a1,a4
    507c:	0108df13          	srli	t5,a7,0x10
    5080:	03ee57b3          	divu	a5,t3,t5
    5084:	01089e93          	slli	t4,a7,0x10
    5088:	010ede93          	srli	t4,t4,0x10
    508c:	00e556b3          	srl	a3,a0,a4
    5090:	01051333          	sll	t1,a0,a6
    5094:	010595b3          	sll	a1,a1,a6
    5098:	00b6e5b3          	or	a1,a3,a1
    509c:	0105d693          	srli	a3,a1,0x10
    50a0:	01061633          	sll	a2,a2,a6
    50a4:	03ee7e33          	remu	t3,t3,t5
    50a8:	02fe8533          	mul	a0,t4,a5
    50ac:	010e1e13          	slli	t3,t3,0x10
    50b0:	01c6e6b3          	or	a3,a3,t3
    50b4:	00a6fe63          	bgeu	a3,a0,50d0 <display.c.d42167d6+0x181>
    50b8:	00d886b3          	add	a3,a7,a3
    50bc:	fff78e13          	addi	t3,a5,-1
    50c0:	1116ec63          	bltu	a3,a7,51d8 <display.c.d42167d6+0x289>
    50c4:	10a6fa63          	bgeu	a3,a0,51d8 <display.c.d42167d6+0x289>
    50c8:	ffe78793          	addi	a5,a5,-2
    50cc:	011686b3          	add	a3,a3,a7
    50d0:	40a686b3          	sub	a3,a3,a0
    50d4:	03e6d533          	divu	a0,a3,t5
    50d8:	01059593          	slli	a1,a1,0x10
    50dc:	0105d593          	srli	a1,a1,0x10
    50e0:	03e6f6b3          	remu	a3,a3,t5
    50e4:	02ae8eb3          	mul	t4,t4,a0
    50e8:	01069693          	slli	a3,a3,0x10
    50ec:	00d5e5b3          	or	a1,a1,a3
    50f0:	01d5fe63          	bgeu	a1,t4,510c <display.c.d42167d6+0x1bd>
    50f4:	00b885b3          	add	a1,a7,a1
    50f8:	fff50693          	addi	a3,a0,-1
    50fc:	0d15ea63          	bltu	a1,a7,51d0 <display.c.d42167d6+0x281>
    5100:	0dd5f863          	bgeu	a1,t4,51d0 <display.c.d42167d6+0x281>
    5104:	ffe50513          	addi	a0,a0,-2
    5108:	011585b3          	add	a1,a1,a7
    510c:	01079693          	slli	a3,a5,0x10
    5110:	000102b7          	lui	t0,0x10
    5114:	00a6e6b3          	or	a3,a3,a0
    5118:	fff28513          	addi	a0,t0,-1 # ffff <game_runtime.c.84adc005+0x7aec>
    511c:	00a6fe33          	and	t3,a3,a0
    5120:	01065f93          	srli	t6,a2,0x10
    5124:	0106d693          	srli	a3,a3,0x10
    5128:	00a67533          	and	a0,a2,a0
    512c:	02ae0f33          	mul	t5,t3,a0
    5130:	41d585b3          	sub	a1,a1,t4
    5134:	02a68533          	mul	a0,a3,a0
    5138:	010f5793          	srli	a5,t5,0x10
    513c:	03fe0e33          	mul	t3,t3,t6
    5140:	00ae0e33          	add	t3,t3,a0
    5144:	01c787b3          	add	a5,a5,t3
    5148:	03f686b3          	mul	a3,a3,t6
    514c:	00a7f463          	bgeu	a5,a0,5154 <display.c.d42167d6+0x205>
    5150:	005686b3          	add	a3,a3,t0
    5154:	00010eb7          	lui	t4,0x10
    5158:	fffe8e93          	addi	t4,t4,-1 # ffff <game_runtime.c.84adc005+0x7aec>
    515c:	01d7f533          	and	a0,a5,t4
    5160:	0107de13          	srli	t3,a5,0x10
    5164:	01051513          	slli	a0,a0,0x10
    5168:	01df7f33          	and	t5,t5,t4
    516c:	00de07b3          	add	a5,t3,a3
    5170:	01e50533          	add	a0,a0,t5
    5174:	02f5e863          	bltu	a1,a5,51a4 <display.c.d42167d6+0x255>
    5178:	02f58463          	beq	a1,a5,51a0 <display.c.d42167d6+0x251>
    517c:	40a30533          	sub	a0,t1,a0
    5180:	00a33333          	sltu	t1,t1,a0
    5184:	40f585b3          	sub	a1,a1,a5
    5188:	406585b3          	sub	a1,a1,t1
    518c:	00e59733          	sll	a4,a1,a4
    5190:	01055533          	srl	a0,a0,a6
    5194:	00a76533          	or	a0,a4,a0
    5198:	0105d5b3          	srl	a1,a1,a6
    519c:	00008067          	ret
    51a0:	fca37ee3          	bgeu	t1,a0,517c <display.c.d42167d6+0x22d>
    51a4:	40c50633          	sub	a2,a0,a2
    51a8:	00c53533          	sltu	a0,a0,a2
    51ac:	011508b3          	add	a7,a0,a7
    51b0:	411787b3          	sub	a5,a5,a7
    51b4:	00060513          	mv	a0,a2
    51b8:	fc5ff06f          	j	517c <display.c.d42167d6+0x22d>
    51bc:	010007b7          	lui	a5,0x1000
    51c0:	02f67463          	bgeu	a2,a5,51e8 <display.c.d42167d6+0x299>
    51c4:	01065693          	srli	a3,a2,0x10
    51c8:	01000713          	li	a4,16
    51cc:	d1dff06f          	j	4ee8 <__umoddi3+0x16c>
    51d0:	00068513          	mv	a0,a3
    51d4:	f39ff06f          	j	510c <display.c.d42167d6+0x1bd>
    51d8:	000e0793          	mv	a5,t3
    51dc:	ef5ff06f          	j	50d0 <display.c.d42167d6+0x181>
    51e0:	010787b3          	add	a5,a5,a6
    51e4:	c39ff06f          	j	4e1c <__umoddi3+0xa0>
    51e8:	01865693          	srli	a3,a2,0x18
    51ec:	01800713          	li	a4,24
    51f0:	cf9ff06f          	j	4ee8 <__umoddi3+0x16c>
