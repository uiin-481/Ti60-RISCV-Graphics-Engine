
C:\Users\jinch\OneDrive\Competition\FPGA\Engine\build\platform_software\soc_scene_profile\soc_scene_profile.elf:     file format elf32-littleriscv


Disassembly of section .init:

00001000 <_start>:
    1000:	00003197          	auipc	gp,0x3
    1004:	c4818193          	addi	gp,gp,-952 # 3c48 <__global_pointer$>

00001008 <init>:
    1008:	00015117          	auipc	sp,0x15
    100c:	5d810113          	addi	sp,sp,1496 # 165e0 <__freertos_irq_stack_top>
    1010:	00002517          	auipc	a0,0x2
    1014:	2f050513          	addi	a0,a0,752 # 3300 <_data>
    1018:	00002597          	auipc	a1,0x2
    101c:	2e858593          	addi	a1,a1,744 # 3300 <_data>
    1020:	82418613          	addi	a2,gp,-2012 # 346c <__bss_start>
    1024:	00c5fc63          	bgeu	a1,a2,103c <init+0x34>
    1028:	00052283          	lw	t0,0(a0)
    102c:	0055a023          	sw	t0,0(a1)
    1030:	00450513          	addi	a0,a0,4
    1034:	00458593          	addi	a1,a1,4
    1038:	fec5e8e3          	bltu	a1,a2,1028 <init+0x20>
    103c:	82418513          	addi	a0,gp,-2012 # 346c <__bss_start>
    1040:	00014597          	auipc	a1,0x14
    1044:	59858593          	addi	a1,a1,1432 # 155d8 <_end>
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
    1064:	f2010113          	addi	sp,sp,-224
    1068:	f80107b7          	lui	a5,0xf8010
    106c:	0c112e23          	sw	ra,220(sp)
    1070:	0c812c23          	sw	s0,216(sp)
    1074:	0c912a23          	sw	s1,212(sp)
    1078:	0d212823          	sw	s2,208(sp)
    107c:	0d312623          	sw	s3,204(sp)
    1080:	0d412423          	sw	s4,200(sp)
    1084:	0d512223          	sw	s5,196(sp)
    1088:	0d612023          	sw	s6,192(sp)
    108c:	0b712e23          	sw	s7,188(sp)
    1090:	0b812c23          	sw	s8,184(sp)
    1094:	0b912a23          	sw	s9,180(sp)
    1098:	0ba12823          	sw	s10,176(sp)
    109c:	0bb12623          	sw	s11,172(sp)
    10a0:	0ab00713          	li	a4,171
    10a4:	00e7a423          	sw	a4,8(a5) # f8010008 <__freertos_irq_stack_top+0xf7ff9a28>
    10a8:	00700713          	li	a4,7
    10ac:	00e7a623          	sw	a4,12(a5)
    10b0:	00a03737          	lui	a4,0xa03
    10b4:	00a007b7          	lui	a5,0xa00
    10b8:	a2070713          	addi	a4,a4,-1504 # a02a20 <__freertos_irq_stack_top+0x9ec440>
    10bc:	0007a023          	sw	zero,0(a5) # a00000 <__freertos_irq_stack_top+0x9e9a20>
    10c0:	00478793          	addi	a5,a5,4
    10c4:	fee79ce3          	bne	a5,a4,10bc <main+0x58>
    10c8:	50524737          	lui	a4,0x50524
    10cc:	00a007b7          	lui	a5,0xa00
    10d0:	63170713          	addi	a4,a4,1585 # 50524631 <__freertos_irq_stack_top+0x5050e051>
    10d4:	00e7a023          	sw	a4,0(a5) # a00000 <__freertos_irq_stack_top+0x9e9a20>
    10d8:	00100713          	li	a4,1
    10dc:	00e7a223          	sw	a4,4(a5)
    10e0:	00e7a423          	sw	a4,8(a5)
    10e4:	09777737          	lui	a4,0x9777
    10e8:	46970713          	addi	a4,a4,1129 # 9777469 <__freertos_irq_stack_top+0x9760e89>
    10ec:	00e7a823          	sw	a4,16(a5)
    10f0:	00c00713          	li	a4,12
    10f4:	00e7aa23          	sw	a4,20(a5)
    10f8:	0c000713          	li	a4,192
    10fc:	00e7ae23          	sw	a4,28(a5)
    1100:	f81027b7          	lui	a5,0xf8102
    1104:	0007a683          	lw	a3,0(a5) # f8102000 <__freertos_irq_stack_top+0xf80eba20>
    1108:	504c4737          	lui	a4,0x504c4
    110c:	15470713          	addi	a4,a4,340 # 504c4154 <__freertos_irq_stack_top+0x504adb74>
    1110:	0ce69063          	bne	a3,a4,11d0 <main+0x16c>
    1114:	0047a683          	lw	a3,4(a5)
    1118:	000105b7          	lui	a1,0x10
    111c:	00158713          	addi	a4,a1,1 # 10001 <game_scene.c.9f133d74+0x9ae5>
    1120:	0ae69863          	bne	a3,a4,11d0 <main+0x16c>
    1124:	0487a683          	lw	a3,72(a5)
    1128:	00005737          	lui	a4,0x5
    112c:	0ae69263          	bne	a3,a4,11d0 <main+0x16c>
    1130:	00400713          	li	a4,4
    1134:	02e7a223          	sw	a4,36(a5)
    1138:	00200713          	li	a4,2
    113c:	02e7a423          	sw	a4,40(a5)
    1140:	10000713          	li	a4,256
    1144:	02e7a623          	sw	a4,44(a5)
    1148:	0ff0000f          	fence
    114c:	00300713          	li	a4,3
    1150:	02e7a023          	sw	a4,32(a5)
    1154:	0ff0000f          	fence
    1158:	81018b13          	addi	s6,gp,-2032 # 3458 <colors.0>
    115c:	fff58793          	addi	a5,a1,-1
    1160:	00f12c23          	sw	a5,24(sp)
    1164:	000037b7          	lui	a5,0x3
    1168:	30078793          	addi	a5,a5,768 # 3300 <_data>
    116c:	00f12e23          	sw	a5,28(sp)
    1170:	000037b7          	lui	a5,0x3
    1174:	35478793          	addi	a5,a5,852 # 3354 <labels.2>
    1178:	ff700613          	li	a2,-9
    117c:	00810737          	lui	a4,0x810
    1180:	fea00693          	li	a3,-22
    1184:	00000e13          	li	t3,0
    1188:	00000d93          	li	s11,0
    118c:	00900c93          	li	s9,9
    1190:	01400d13          	li	s10,20
    1194:	00f12223          	sw	a5,4(sp)
    1198:	02f00c13          	li	s8,47
    119c:	020d8e63          	beqz	s11,11d8 <main+0x174>
    11a0:	01300793          	li	a5,19
    11a4:	4afd8263          	beq	s11,a5,1648 <main+0x5e4>
    11a8:	01400793          	li	a5,20
    11ac:	4efd8663          	beq	s11,a5,1698 <main+0x634>
    11b0:	00100793          	li	a5,1
    11b4:	4cfd8a63          	beq	s11,a5,1688 <main+0x624>
    11b8:	00600793          	li	a5,6
    11bc:	48fd9e63          	bne	s11,a5,1658 <main+0x5f4>
    11c0:	ffd00313          	li	t1,-3
    11c4:	01800993          	li	s3,24
    11c8:	00800513          	li	a0,8
    11cc:	0180006f          	j	11e4 <main+0x180>
    11d0:	00100513          	li	a0,1
    11d4:	6f5000ef          	jal	ra,20c8 <fail>
    11d8:	ff700313          	li	t1,-9
    11dc:	02000993          	li	s3,32
    11e0:	02000513          	li	a0,32
    11e4:	00151793          	slli	a5,a0,0x1
    11e8:	00f78793          	addi	a5,a5,15
    11ec:	ff07f913          	andi	s2,a5,-16
    11f0:	03298833          	mul	a6,s3,s2
    11f4:	0000c5b7          	lui	a1,0xc
    11f8:	07f80813          	addi	a6,a6,127
    11fc:	f8087813          	andi	a6,a6,-128
    1200:	010e07b3          	add	a5,t3,a6
    1204:	22f5e2e3          	bltu	a1,a5,1c28 <main+0xbc4>
    1208:	01812583          	lw	a1,24(sp)
    120c:	01099893          	slli	a7,s3,0x10
    1210:	00800eb7          	lui	t4,0x800
    1214:	00b575b3          	and	a1,a0,a1
    1218:	0115e5b3          	or	a1,a1,a7
    121c:	00b72423          	sw	a1,8(a4) # 810008 <__freertos_irq_stack_top+0x7f9a28>
    1220:	81f00593          	li	a1,-2017
    1224:	00b71623          	sh	a1,12(a4)
    1228:	f0100593          	li	a1,-255
    122c:	01de00b3          	add	ra,t3,t4
    1230:	00b71723          	sh	a1,14(a4)
    1234:	00100593          	li	a1,1
    1238:	00b72823          	sw	a1,16(a4)
    123c:	00172023          	sw	ra,0(a4)
    1240:	01272223          	sw	s2,4(a4)
    1244:	00072a23          	sw	zero,20(a4)
    1248:	00072c23          	sw	zero,24(a4)
    124c:	00072e23          	sw	zero,28(a4)
    1250:	00180833          	add	a6,a6,ra
    1254:	00008593          	mv	a1,ra
    1258:	00058023          	sb	zero,0(a1) # c000 <game_scene.c.9f133d74+0x5ae4>
    125c:	00158593          	addi	a1,a1,1
    1260:	feb81ce3          	bne	a6,a1,1258 <main+0x1f4>
    1264:	01c12883          	lw	a7,28(sp)
    1268:	002d9413          	slli	s0,s11,0x2
    126c:	00369593          	slli	a1,a3,0x3
    1270:	01140433          	add	s0,s0,a7
    1274:	00412883          	lw	a7,4(sp)
    1278:	00131393          	slli	t2,t1,0x1
    127c:	00d585b3          	add	a1,a1,a3
    1280:	ffc00293          	li	t0,-4
    1284:	00000f13          	li	t5,0
    1288:	00000813          	li	a6,0
    128c:	007883b3          	add	t2,a7,t2
    1290:	00b88eb3          	add	t4,a7,a1
    1294:	ffed8b93          	addi	s7,s11,-2
    1298:	00068a13          	mv	s4,a3
    129c:	00f12623          	sw	a5,12(sp)
    12a0:	00e12823          	sw	a4,16(sp)
    12a4:	00c12a23          	sw	a2,20(sp)
    12a8:	00285893          	srli	a7,a6,0x2
    12ac:	00189793          	slli	a5,a7,0x1
    12b0:	011787b3          	add	a5,a5,a7
    12b4:	00e00593          	li	a1,14
    12b8:	00185493          	srli	s1,a6,0x1
    12bc:	01112023          	sw	a7,0(sp)
    12c0:	01500613          	li	a2,21
    12c4:	40f585b3          	sub	a1,a1,a5
    12c8:	001f0733          	add	a4,t5,ra
    12cc:	ff000693          	li	a3,-16
    12d0:	00000793          	li	a5,0
    12d4:	00600f93          	li	t6,6
    12d8:	00048893          	mv	a7,s1
    12dc:	19b66663          	bltu	a2,s11,1468 <main+0x404>
    12e0:	20cd8e63          	beq	s11,a2,14fc <main+0x498>
    12e4:	1e6cfa63          	bgeu	s9,t1,14d8 <main+0x474>
    12e8:	01bd6663          	bltu	s10,s11,12f4 <main+0x290>
    12ec:	00042e03          	lw	t3,0(s0)
    12f0:	000e0067          	jr	t3
    12f4:	ff880693          	addi	a3,a6,-8
    12f8:	02d685b3          	mul	a1,a3,a3
    12fc:	00300613          	li	a2,3
    1300:	ff878e13          	addi	t3,a5,-8
    1304:	03ce08b3          	mul	a7,t3,t3
    1308:	00b888b3          	add	a7,a7,a1
    130c:	25767263          	bgeu	a2,s7,1550 <main+0x4ec>
    1310:	00700f93          	li	t6,7
    1314:	27fd8e63          	beq	s11,t6,1590 <main+0x52c>
    1318:	03000e13          	li	t3,48
    131c:	211e4463          	blt	t3,a7,1524 <main+0x4c0>
    1320:	fe000893          	li	a7,-32
    1324:	01170023          	sb	a7,0(a4)
    1328:	fff00893          	li	a7,-1
    132c:	011700a3          	sb	a7,1(a4)
    1330:	00178793          	addi	a5,a5,1
    1334:	00270713          	addi	a4,a4,2
    1338:	fcf514e3          	bne	a0,a5,1300 <main+0x29c>
    133c:	00180813          	addi	a6,a6,1
    1340:	012f0f33          	add	t5,t5,s2
    1344:	00128293          	addi	t0,t0,1
    1348:	f70990e3          	bne	s3,a6,12a8 <main+0x244>
    134c:	01012703          	lw	a4,16(sp)
    1350:	01412603          	lw	a2,20(sp)
    1354:	001d8d93          	addi	s11,s11,1
    1358:	01a00593          	li	a1,26
    135c:	00c12783          	lw	a5,12(sp)
    1360:	002b0b13          	addi	s6,s6,2
    1364:	001a0693          	addi	a3,s4,1
    1368:	02070713          	addi	a4,a4,32
    136c:	00160613          	addi	a2,a2,1
    1370:	32bd8c63          	beq	s11,a1,16a8 <main+0x644>
    1374:	00078e13          	mv	t3,a5
    1378:	e25ff06f          	j	119c <main+0x138>
    137c:	fe080493          	addi	s1,a6,-32
    1380:	fe078e13          	addi	t3,a5,-32
    1384:	029484b3          	mul	s1,s1,s1
    1388:	2a300a93          	li	s5,675
    138c:	00b12423          	sw	a1,8(sp)
    1390:	03ce0e33          	mul	t3,t3,t3
    1394:	009e0e33          	add	t3,t3,s1
    1398:	03cacc63          	blt	s5,t3,13d0 <main+0x36c>
    139c:	0ff00593          	li	a1,255
    13a0:	1fc5c063          	blt	a1,t3,1580 <main+0x51c>
    13a4:	00070023          	sb	zero,0(a4)
    13a8:	ffd00593          	li	a1,-3
    13ac:	00b700a3          	sb	a1,1(a4)
    13b0:	00178793          	addi	a5,a5,1
    13b4:	00270713          	addi	a4,a4,2
    13b8:	00168693          	addi	a3,a3,1
    13bc:	f8f500e3          	beq	a0,a5,133c <main+0x2d8>
    13c0:	fe078e13          	addi	t3,a5,-32
    13c4:	03ce0e33          	mul	t3,t3,t3
    13c8:	009e0e33          	add	t3,t3,s1
    13cc:	fdcad8e3          	bge	s5,t3,139c <main+0x338>
    13d0:	00812583          	lw	a1,8(sp)
    13d4:	0f800e13          	li	t3,248
    13d8:	01f00493          	li	s1,31
    13dc:	0700006f          	j	144c <main+0x3e8>
    13e0:	00b12423          	sw	a1,8(sp)
    13e4:	00300e13          	li	t3,3
    13e8:	ffe78593          	addi	a1,a5,-2
    13ec:	01f00a93          	li	s5,31
    13f0:	ff800493          	li	s1,-8
    13f4:	02be7263          	bgeu	t3,a1,1418 <main+0x3b4>
    13f8:	01570023          	sb	s5,0(a4)
    13fc:	009700a3          	sb	s1,1(a4)
    1400:	00178793          	addi	a5,a5,1
    1404:	00270713          	addi	a4,a4,2
    1408:	00168693          	addi	a3,a3,1
    140c:	f2f508e3          	beq	a0,a5,133c <main+0x2d8>
    1410:	ffe78593          	addi	a1,a5,-2
    1414:	febe62e3          	bltu	t3,a1,13f8 <main+0x394>
    1418:	00812583          	lw	a1,8(sp)
    141c:	07f00e13          	li	t3,127
    1420:	0ff00493          	li	s1,255
    1424:	0280006f          	j	144c <main+0x3e8>
    1428:	00700e13          	li	t3,7
    142c:	01f00a93          	li	s5,31
    1430:	ff800493          	li	s1,-8
    1434:	00b12423          	sw	a1,8(sp)
    1438:	ff478593          	addi	a1,a5,-12
    143c:	0cbe7663          	bgeu	t3,a1,1508 <main+0x4a4>
    1440:	00812583          	lw	a1,8(sp)
    1444:	0ff00e13          	li	t3,255
    1448:	0c000493          	li	s1,192
    144c:	00970023          	sb	s1,0(a4)
    1450:	01c700a3          	sb	t3,1(a4)
    1454:	00178793          	addi	a5,a5,1
    1458:	00270713          	addi	a4,a4,2
    145c:	00168693          	addi	a3,a3,1
    1460:	ecf50ee3          	beq	a0,a5,133c <main+0x2d8>
    1464:	e7b67ee3          	bgeu	a2,s11,12e0 <main+0x27c>
    1468:	f6fc66e3          	bltu	s8,a5,13d4 <main+0x370>
    146c:	03f7de33          	divu	t3,a5,t6
    1470:	01ce8e33          	add	t3,t4,t3
    1474:	000e4e03          	lbu	t3,0(t3)
    1478:	f40e0ee3          	beqz	t3,13d4 <main+0x370>
    147c:	00d00493          	li	s1,13
    1480:	f504eae3          	bltu	s1,a6,13d4 <main+0x370>
    1484:	03f7f4b3          	remu	s1,a5,t6
    1488:	00500a93          	li	s5,5
    148c:	f55484e3          	beq	s1,s5,13d4 <main+0x370>
    1490:	fbfe0e13          	addi	t3,t3,-65
    1494:	003e1a93          	slli	s5,t3,0x3
    1498:	41ca8e33          	sub	t3,s5,t3
    149c:	00412a83          	lw	s5,4(sp)
    14a0:	01ca8e33          	add	t3,s5,t3
    14a4:	011e0e33          	add	t3,t3,a7
    14a8:	024e4e03          	lbu	t3,36(t3)
    14ac:	01000a93          	li	s5,16
    14b0:	009adab3          	srl	s5,s5,s1
    14b4:	015e7e33          	and	t3,t3,s5
    14b8:	f00e0ee3          	beqz	t3,13d4 <main+0x370>
    14bc:	01600a93          	li	s5,22
    14c0:	0fd00e13          	li	t3,253
    14c4:	02000493          	li	s1,32
    14c8:	f95d92e3          	bne	s11,s5,144c <main+0x3e8>
    14cc:	00700e13          	li	t3,7
    14d0:	0e000493          	li	s1,224
    14d4:	f79ff06f          	j	144c <main+0x3e8>
    14d8:	0dc3de03          	lhu	t3,220(t2)
    14dc:	0027d493          	srli	s1,a5,0x2
    14e0:	409584b3          	sub	s1,a1,s1
    14e4:	409e5e33          	sra	t3,t3,s1
    14e8:	001e7e13          	andi	t3,t3,1
    14ec:	ee0e04e3          	beqz	t3,13d4 <main+0x370>
    14f0:	0cf00e13          	li	t3,207
    14f4:	0fb00493          	li	s1,251
    14f8:	f55ff06f          	j	144c <main+0x3e8>
    14fc:	03900e13          	li	t3,57
    1500:	0c900493          	li	s1,201
    1504:	f49ff06f          	j	144c <main+0x3e8>
    1508:	01570023          	sb	s5,0(a4)
    150c:	009700a3          	sb	s1,1(a4)
    1510:	00178793          	addi	a5,a5,1
    1514:	00270713          	addi	a4,a4,2
    1518:	00168693          	addi	a3,a3,1
    151c:	f0f51ee3          	bne	a0,a5,1438 <main+0x3d4>
    1520:	e1dff06f          	j	133c <main+0x2d8>
    1524:	01f00893          	li	a7,31
    1528:	01170023          	sb	a7,0(a4)
    152c:	ff800893          	li	a7,-8
    1530:	011700a3          	sb	a7,1(a4)
    1534:	00178793          	addi	a5,a5,1
    1538:	00270713          	addi	a4,a4,2
    153c:	e0f500e3          	beq	a0,a5,133c <main+0x2d8>
    1540:	ff878e13          	addi	t3,a5,-8
    1544:	03ce08b3          	mul	a7,t3,t3
    1548:	00b888b3          	add	a7,a7,a1
    154c:	dd7662e3          	bltu	a2,s7,1310 <main+0x2ac>
    1550:	03100e13          	li	t3,49
    1554:	fd1e48e3          	blt	t3,a7,1524 <main+0x4c0>
    1558:	00800e13          	li	t3,8
    155c:	071e5a63          	bge	t3,a7,15d0 <main+0x56c>
    1560:	ffcb5883          	lhu	a7,-4(s6)
    1564:	00178793          	addi	a5,a5,1
    1568:	00270713          	addi	a4,a4,2
    156c:	0088de13          	srli	t3,a7,0x8
    1570:	ffc70fa3          	sb	t3,-1(a4)
    1574:	ff170f23          	sb	a7,-2(a4)
    1578:	d8a794e3          	bne	a5,a0,1300 <main+0x29c>
    157c:	dc1ff06f          	j	133c <main+0x2d8>
    1580:	01f00593          	li	a1,31
    1584:	00b70023          	sb	a1,0(a4)
    1588:	07800593          	li	a1,120
    158c:	e21ff06f          	j	13ac <main+0x348>
    1590:	41fe5493          	srai	s1,t3,0x1f
    1594:	41f6da93          	srai	s5,a3,0x1f
    1598:	01c4c8b3          	xor	a7,s1,t3
    159c:	00dacfb3          	xor	t6,s5,a3
    15a0:	415f8e33          	sub	t3,t6,s5
    15a4:	409888b3          	sub	a7,a7,s1
    15a8:	011e08b3          	add	a7,t3,a7
    15ac:	051dc063          	blt	s11,a7,15ec <main+0x588>
    15b0:	07f00893          	li	a7,127
    15b4:	01170023          	sb	a7,0(a4)
    15b8:	00600893          	li	a7,6
    15bc:	011700a3          	sb	a7,1(a4)
    15c0:	00178793          	addi	a5,a5,1
    15c4:	00270713          	addi	a4,a4,2
    15c8:	d2f51ce3          	bne	a0,a5,1300 <main+0x29c>
    15cc:	d71ff06f          	j	133c <main+0x2d8>
    15d0:	fff00893          	li	a7,-1
    15d4:	01170023          	sb	a7,0(a4)
    15d8:	011700a3          	sb	a7,1(a4)
    15dc:	00178793          	addi	a5,a5,1
    15e0:	00270713          	addi	a4,a4,2
    15e4:	d0f51ee3          	bne	a0,a5,1300 <main+0x29c>
    15e8:	d55ff06f          	j	133c <main+0x2d8>
    15ec:	01f00893          	li	a7,31
    15f0:	f39ff06f          	j	1528 <main+0x4c4>
    15f4:	00012883          	lw	a7,0(sp)
    15f8:	ff800593          	li	a1,-8
    15fc:	00700613          	li	a2,7
    1600:	01f00e13          	li	t3,31
    1604:	0027d693          	srli	a3,a5,0x2
    1608:	02d88463          	beq	a7,a3,1630 <main+0x5cc>
    160c:	00d886b3          	add	a3,a7,a3
    1610:	02c68063          	beq	a3,a2,1630 <main+0x5cc>
    1614:	01c70023          	sb	t3,0(a4)
    1618:	00b700a3          	sb	a1,1(a4)
    161c:	00178793          	addi	a5,a5,1
    1620:	00270713          	addi	a4,a4,2
    1624:	d0a78ce3          	beq	a5,a0,133c <main+0x2d8>
    1628:	0027d693          	srli	a3,a5,0x2
    162c:	fed890e3          	bne	a7,a3,160c <main+0x5a8>
    1630:	00070023          	sb	zero,0(a4)
    1634:	00b700a3          	sb	a1,1(a4)
    1638:	00178793          	addi	a5,a5,1
    163c:	00270713          	addi	a4,a4,2
    1640:	fcf512e3          	bne	a0,a5,1604 <main+0x5a0>
    1644:	cf9ff06f          	j	133c <main+0x2d8>
    1648:	00060313          	mv	t1,a2
    164c:	02000993          	li	s3,32
    1650:	02000513          	li	a0,32
    1654:	b91ff06f          	j	11e4 <main+0x180>
    1658:	00900793          	li	a5,9
    165c:	66c7fc63          	bgeu	a5,a2,1cd4 <main+0xc70>
    1660:	01500793          	li	a5,21
    1664:	00060313          	mv	t1,a2
    1668:	2d000993          	li	s3,720
    166c:	00400513          	li	a0,4
    1670:	b6fd8ae3          	beq	s11,a5,11e4 <main+0x180>
    1674:	01000993          	li	s3,16
    1678:	01000513          	li	a0,16
    167c:	b7b7f4e3          	bgeu	a5,s11,11e4 <main+0x180>
    1680:	04000513          	li	a0,64
    1684:	b61ff06f          	j	11e4 <main+0x180>
    1688:	ff800313          	li	t1,-8
    168c:	04000993          	li	s3,64
    1690:	04000513          	li	a0,64
    1694:	b51ff06f          	j	11e4 <main+0x180>
    1698:	00b00313          	li	t1,11
    169c:	02000993          	li	s3,32
    16a0:	02000513          	li	a0,32
    16a4:	b41ff06f          	j	11e4 <main+0x180>
    16a8:	f81007b7          	lui	a5,0xf8100
    16ac:	00c7a703          	lw	a4,12(a5) # f810000c <__freertos_irq_stack_top+0xf80e9a2c>
    16b0:	00177713          	andi	a4,a4,1
    16b4:	56071663          	bnez	a4,1c20 <main+0xbbc>
    16b8:	00200737          	lui	a4,0x200
    16bc:	04e7a023          	sw	a4,64(a5)
    16c0:	003c2737          	lui	a4,0x3c2
    16c4:	04e7a223          	sw	a4,68(a5)
    16c8:	0ff0000f          	fence
    16cc:	00c7a703          	lw	a4,12(a5)
    16d0:	00177713          	andi	a4,a4,1
    16d4:	54071663          	bnez	a4,1c20 <main+0xbbc>
    16d8:	00100713          	li	a4,1
    16dc:	06e7ae23          	sw	a4,124(a5)
    16e0:	0ff0000f          	fence
    16e4:	00001737          	lui	a4,0x1
    16e8:	84170793          	addi	a5,a4,-1983 # 841 <CUSTOM2+0x7e6>
    16ec:	02810813          	addi	a6,sp,40
    16f0:	a0070713          	addi	a4,a4,-1536
    16f4:	2d000693          	li	a3,720
    16f8:	50000613          	li	a2,1280
    16fc:	002005b7          	lui	a1,0x200
    1700:	f8100537          	lui	a0,0xf8100
    1704:	285000ef          	jal	ra,2188 <engine_fill_submit>
    1708:	50051c63          	bnez	a0,1c20 <main+0xbbc>
    170c:	02812783          	lw	a5,40(sp)
    1710:	f8100737          	lui	a4,0xf8100
    1714:	03872683          	lw	a3,56(a4) # f8100038 <__freertos_irq_stack_top+0xf80e9a58>
    1718:	40f686b3          	sub	a3,a3,a5
    171c:	fe06cce3          	bltz	a3,1714 <main+0x6b0>
    1720:	0ff0000f          	fence
    1724:	08472683          	lw	a3,132(a4)
    1728:	08072703          	lw	a4,128(a4)
    172c:	4e069663          	bnez	a3,1c18 <main+0xbb4>
    1730:	f8101737          	lui	a4,0xf8101
    1734:	00072683          	lw	a3,0(a4) # f8101000 <__freertos_irq_stack_top+0xf80eaa20>
    1738:	445357b7          	lui	a5,0x44535
    173c:	03178793          	addi	a5,a5,49 # 44535031 <__freertos_irq_stack_top+0x4451ea51>
    1740:	58f69663          	bne	a3,a5,1ccc <main+0xc68>
    1744:	00472683          	lw	a3,4(a4)
    1748:	000307b7          	lui	a5,0x30
    174c:	58f69063          	bne	a3,a5,1ccc <main+0xc68>
    1750:	00872783          	lw	a5,8(a4)
    1754:	0097f793          	andi	a5,a5,9
    1758:	56079a63          	bnez	a5,1ccc <main+0xc68>
    175c:	00c72783          	lw	a5,12(a4)
    1760:	01072603          	lw	a2,16(a4)
    1764:	56078463          	beqz	a5,1ccc <main+0xc68>
    1768:	56060263          	beqz	a2,1ccc <main+0xc68>
    176c:	00001837          	lui	a6,0x1
    1770:	00179793          	slli	a5,a5,0x1
    1774:	a0080813          	addi	a6,a6,-1536 # a00 <CUSTOM2+0x9a5>
    1778:	54f86a63          	bltu	a6,a5,1ccc <main+0xc68>
    177c:	fff60613          	addi	a2,a2,-1
    1780:	00261693          	slli	a3,a2,0x2
    1784:	00c68533          	add	a0,a3,a2
    1788:	01e65593          	srli	a1,a2,0x1e
    178c:	ffe00637          	lui	a2,0xffe00
    1790:	00d536b3          	sltu	a3,a0,a3
    1794:	fff60613          	addi	a2,a2,-1 # ffdfffff <__freertos_irq_stack_top+0xffde9a1f>
    1798:	00c78633          	add	a2,a5,a2
    179c:	00b686b3          	add	a3,a3,a1
    17a0:	00f637b3          	sltu	a5,a2,a5
    17a4:	00951593          	slli	a1,a0,0x9
    17a8:	00969693          	slli	a3,a3,0x9
    17ac:	01755513          	srli	a0,a0,0x17
    17b0:	00d566b3          	or	a3,a0,a3
    17b4:	00c58633          	add	a2,a1,a2
    17b8:	40f007b3          	neg	a5,a5
    17bc:	00b635b3          	sltu	a1,a2,a1
    17c0:	40d787b3          	sub	a5,a5,a3
    17c4:	50b79463          	bne	a5,a1,1ccc <main+0xc68>
    17c8:	ffc007b7          	lui	a5,0xffc00
    17cc:	ffe78793          	addi	a5,a5,-2 # ffbffffe <__freertos_irq_stack_top+0xffbe9a1e>
    17d0:	4ec7fe63          	bgeu	a5,a2,1ccc <main+0xc68>
    17d4:	002007b7          	lui	a5,0x200
    17d8:	00f72a23          	sw	a5,20(a4)
    17dc:	004007b7          	lui	a5,0x400
    17e0:	00f72c23          	sw	a5,24(a4)
    17e4:	01072e23          	sw	a6,28(a4)
    17e8:	02072023          	sw	zero,32(a4)
    17ec:	0ff0000f          	fence
    17f0:	00100793          	li	a5,1
    17f4:	02f72223          	sw	a5,36(a4)
    17f8:	0ff0000f          	fence
    17fc:	00872783          	lw	a5,8(a4)
    1800:	0087f693          	andi	a3,a5,8
    1804:	fe069ce3          	bnez	a3,17fc <main+0x798>
    1808:	0107f693          	andi	a3,a5,16
    180c:	fe0698e3          	bnez	a3,17fc <main+0x798>
    1810:	0017f793          	andi	a5,a5,1
    1814:	fe0784e3          	beqz	a5,17fc <main+0x798>
    1818:	f81007b7          	lui	a5,0xf8100
    181c:	00c7a703          	lw	a4,12(a5) # f810000c <__freertos_irq_stack_top+0xf80e9a2c>
    1820:	00177713          	andi	a4,a4,1
    1824:	4a071463          	bnez	a4,1ccc <main+0xc68>
    1828:	008006b7          	lui	a3,0x800
    182c:	04d7a423          	sw	a3,72(a5)
    1830:	00890737          	lui	a4,0x890
    1834:	04e7a623          	sw	a4,76(a5)
    1838:	0ff0000f          	fence
    183c:	00c7a703          	lw	a4,12(a5)
    1840:	00177713          	andi	a4,a4,1
    1844:	48071463          	bnez	a4,1ccc <main+0xc68>
    1848:	00700713          	li	a4,7
    184c:	0ae7a423          	sw	a4,168(a5)
    1850:	0ff0000f          	fence
    1854:	0047a603          	lw	a2,4(a5)
    1858:	00050737          	lui	a4,0x50
    185c:	46e61863          	bne	a2,a4,1ccc <main+0xc68>
    1860:	00c7a703          	lw	a4,12(a5)
    1864:	00177713          	andi	a4,a4,1
    1868:	46071263          	bnez	a4,1ccc <main+0xc68>
    186c:	0cd7a823          	sw	a3,208(a5)
    1870:	00804737          	lui	a4,0x804
    1874:	0ce7aa23          	sw	a4,212(a5)
    1878:	04000713          	li	a4,64
    187c:	0ce7ac23          	sw	a4,216(a5)
    1880:	0ff0000f          	fence
    1884:	008106b7          	lui	a3,0x810
    1888:	40068793          	addi	a5,a3,1024 # 810400 <__freertos_irq_stack_top+0x7f9e20>
    188c:	08d12023          	sw	a3,128(sp)
    1890:	01a00693          	li	a3,26
    1894:	08d12223          	sw	a3,132(sp)
    1898:	008196b7          	lui	a3,0x819
    189c:	08d12823          	sw	a3,144(sp)
    18a0:	0081c6b7          	lui	a3,0x81c
    18a4:	08012e23          	sw	zero,156(sp)
    18a8:	08d12a23          	sw	a3,148(sp)
    18ac:	00100693          	li	a3,1
    18b0:	00001737          	lui	a4,0x1
    18b4:	08d10f23          	sb	a3,158(sp)
    18b8:	004006b7          	lui	a3,0x400
    18bc:	84170613          	addi	a2,a4,-1983 # 841 <CUSTOM2+0x7e6>
    18c0:	06d12823          	sw	a3,112(sp)
    18c4:	a0070713          	addi	a4,a4,-1536
    18c8:	50000693          	li	a3,1280
    18cc:	06d12a23          	sw	a3,116(sp)
    18d0:	06e12e23          	sw	a4,124(sp)
    18d4:	2d000693          	li	a3,720
    18d8:	00818737          	lui	a4,0x818
    18dc:	08012623          	sw	zero,140(sp)
    18e0:	08012c23          	sw	zero,152(sp)
    18e4:	04012e23          	sw	zero,92(sp)
    18e8:	06012423          	sw	zero,104(sp)
    18ec:	06012623          	sw	zero,108(sp)
    18f0:	08f12423          	sw	a5,136(sp)
    18f4:	08c11e23          	sh	a2,156(sp)
    18f8:	06d12c23          	sw	a3,120(sp)
    18fc:	70070713          	addi	a4,a4,1792 # 818700 <__freertos_irq_stack_top+0x802120>
    1900:	0007a023          	sw	zero,0(a5)
    1904:	00478793          	addi	a5,a5,4
    1908:	fee79ce3          	bne	a5,a4,1900 <main+0x89c>
    190c:	00001737          	lui	a4,0x1
    1910:	84170693          	addi	a3,a4,-1983 # 841 <CUSTOM2+0x7e6>
    1914:	00810637          	lui	a2,0x810
    1918:	06d11623          	sh	a3,108(sp)
    191c:	00100693          	li	a3,1
    1920:	04c12823          	sw	a2,80(sp)
    1924:	06d10723          	sb	a3,110(sp)
    1928:	01a00613          	li	a2,26
    192c:	004006b7          	lui	a3,0x400
    1930:	a0070713          	addi	a4,a4,-1536
    1934:	008507b7          	lui	a5,0x850
    1938:	04c12a23          	sw	a2,84(sp)
    193c:	04d12023          	sw	a3,64(sp)
    1940:	00859637          	lui	a2,0x859
    1944:	50000693          	li	a3,1280
    1948:	40078793          	addi	a5,a5,1024 # 850400 <__freertos_irq_stack_top+0x839e20>
    194c:	06c12023          	sw	a2,96(sp)
    1950:	04d12223          	sw	a3,68(sp)
    1954:	0085c637          	lui	a2,0x85c
    1958:	2d000693          	li	a3,720
    195c:	04e12623          	sw	a4,76(sp)
    1960:	00858737          	lui	a4,0x858
    1964:	04f12c23          	sw	a5,88(sp)
    1968:	06c12223          	sw	a2,100(sp)
    196c:	04d12423          	sw	a3,72(sp)
    1970:	70070713          	addi	a4,a4,1792 # 858700 <__freertos_irq_stack_top+0x842120>
    1974:	0007a023          	sw	zero,0(a5)
    1978:	00478793          	addi	a5,a5,4
    197c:	fee79ce3          	bne	a5,a4,1974 <main+0x910>
    1980:	f81017b7          	lui	a5,0xf8101
    1984:	0087a703          	lw	a4,8(a5) # f8101008 <__freertos_irq_stack_top+0xf80eaa28>
    1988:	00177693          	andi	a3,a4,1
    198c:	34068063          	beqz	a3,1ccc <main+0xc68>
    1990:	00277713          	andi	a4,a4,2
    1994:	32070c63          	beqz	a4,1ccc <main+0xc68>
    1998:	0287a683          	lw	a3,40(a5)
    199c:	06d12823          	sw	a3,112(sp)
    19a0:	00c7a703          	lw	a4,12(a5)
    19a4:	06e12a23          	sw	a4,116(sp)
    19a8:	0107a703          	lw	a4,16(a5)
    19ac:	06e12c23          	sw	a4,120(sp)
    19b0:	01c7a703          	lw	a4,28(a5)
    19b4:	06e12e23          	sw	a4,124(sp)
    19b8:	02c7a703          	lw	a4,44(a5)
    19bc:	30e6f863          	bgeu	a3,a4,1ccc <main+0xc68>
    19c0:	100007b7          	lui	a5,0x10000
    19c4:	30e7e463          	bltu	a5,a4,1ccc <main+0xc68>
    19c8:	f81007b7          	lui	a5,0xf8100
    19cc:	00c7a603          	lw	a2,12(a5) # f810000c <__freertos_irq_stack_top+0xf80e9a2c>
    19d0:	00167613          	andi	a2,a2,1
    19d4:	2e061c63          	bnez	a2,1ccc <main+0xc68>
    19d8:	04d7a023          	sw	a3,64(a5)
    19dc:	04e7a223          	sw	a4,68(a5)
    19e0:	0ff0000f          	fence
    19e4:	00c7a703          	lw	a4,12(a5)
    19e8:	00177713          	andi	a4,a4,1
    19ec:	2e071063          	bnez	a4,1ccc <main+0xc68>
    19f0:	00100713          	li	a4,1
    19f4:	06e7ae23          	sw	a4,124(a5)
    19f8:	0ff0000f          	fence
    19fc:	000037b7          	lui	a5,0x3
    1a00:	35478793          	addi	a5,a5,852 # 3354 <labels.2>
    1a04:	0f078993          	addi	s3,a5,240
    1a08:	10078793          	addi	a5,a5,256
    1a0c:	00f12423          	sw	a5,8(sp)
    1a10:	000037b7          	lui	a5,0x3
    1a14:	59078c93          	addi	s9,a5,1424 # 3590 <game>
    1a18:	000147b7          	lui	a5,0x14
    1a1c:	59078793          	addi	a5,a5,1424 # 14590 <game_scene.c.9f133d74+0xe074>
    1a20:	00f12623          	sw	a5,12(sp)
    1a24:	000017b7          	lui	a5,0x1
    1a28:	80078793          	addi	a5,a5,-2048 # 800 <CUSTOM2+0x7a5>
    1a2c:	00f12023          	sw	a5,0(sp)
    1a30:	000037b7          	lui	a5,0x3
    1a34:	000158b7          	lui	a7,0x15
    1a38:	59478793          	addi	a5,a5,1428 # 3594 <game+0x4>
    1a3c:	82818413          	addi	s0,gp,-2008 # 3470 <before>
    1a40:	59088c13          	addi	s8,a7,1424 # 15590 <game_scene.c.9f133d74+0xf074>
    1a44:	00f12823          	sw	a5,16(sp)
    1a48:	00012737          	lui	a4,0x12
    1a4c:	00000793          	li	a5,0
    1a50:	04870713          	addi	a4,a4,72 # 12048 <game_scene.c.9f133d74+0xbb2c>
    1a54:	00fc86b3          	add	a3,s9,a5
    1a58:	00068023          	sb	zero,0(a3) # 400000 <__freertos_irq_stack_top+0x3e9a20>
    1a5c:	00178793          	addi	a5,a5,1
    1a60:	fee79ae3          	bne	a5,a4,1a54 <main+0x9f0>
    1a64:	013537b7          	lui	a5,0x1353
    1a68:	83978793          	addi	a5,a5,-1991 # 1352839 <__freertos_irq_stack_top+0x133c259>
    1a6c:	00fc2023          	sw	a5,0(s8)
    1a70:	00fc2223          	sw	a5,4(s8)
    1a74:	00012783          	lw	a5,0(sp)
    1a78:	00c12703          	lw	a4,12(sp)
    1a7c:	fff00693          	li	a3,-1
    1a80:	02fc1b23          	sh	a5,54(s8)
    1a84:	7ff00793          	li	a5,2047
    1a88:	00f71023          	sh	a5,0(a4)
    1a8c:	fff78793          	addi	a5,a5,-1
    1a90:	00270713          	addi	a4,a4,2
    1a94:	fed79ae3          	bne	a5,a3,1a88 <main+0xa24>
    1a98:	0001e7b7          	lui	a5,0x1e
    1a9c:	02fc2623          	sw	a5,44(s8)
    1aa0:	000247b7          	lui	a5,0x24
    1aa4:	02fc2823          	sw	a5,48(s8)
    1aa8:	30300793          	li	a5,771
    1aac:	04fc1023          	sh	a5,64(s8)
    1ab0:	02800793          	li	a5,40
    1ab4:	02fc1e23          	sh	a5,60(s8)
    1ab8:	06400793          	li	a5,100
    1abc:	04fc1223          	sh	a5,68(s8)
    1ac0:	00009f37          	lui	t5,0x9
    1ac4:	00100793          	li	a5,1
    1ac8:	00200eb7          	lui	t4,0x200
    1acc:	0009ab83          	lw	s7,0(s3)
    1ad0:	034c5503          	lhu	a0,52(s8)
    1ad4:	01cc2803          	lw	a6,28(s8)
    1ad8:	04fc0323          	sb	a5,70(s8)
    1adc:	00000693          	li	a3,0
    1ae0:	00000613          	li	a2,0
    1ae4:	7ff00b13          	li	s6,2047
    1ae8:	800f0f13          	addi	t5,t5,-2048 # 8800 <game_scene.c.9f133d74+0x22e4>
    1aec:	fffe8e93          	addi	t4,t4,-1 # 1fffff <__freertos_irq_stack_top+0x1e9a1f>
    1af0:	02500a93          	li	s5,37
    1af4:	3e800a13          	li	s4,1000
    1af8:	2f800913          	li	s2,760
    1afc:	25800493          	li	s1,600
    1b00:	00100093          	li	ra,1
    1b04:	000083b7          	lui	t2,0x8
    1b08:	fff00313          	li	t1,-1
    1b0c:	0c80006f          	j	1bd4 <main+0xb70>
    1b10:	40eb0733          	sub	a4,s6,a4
    1b14:	01071d93          	slli	s11,a4,0x10
    1b18:	010ddd93          	srli	s11,s11,0x10
    1b1c:	03d00613          	li	a2,61
    1b20:	035682b3          	mul	t0,a3,s5
    1b24:	01ed87b3          	add	a5,s11,t5
    1b28:	00179793          	slli	a5,a5,0x1
    1b2c:	00fc87b3          	add	a5,s9,a5
    1b30:	0007d883          	lhu	a7,0(a5) # 24000 <__freertos_irq_stack_top+0xda20>
    1b34:	01012e03          	lw	t3,16(sp)
    1b38:	007505b3          	add	a1,a0,t2
    1b3c:	00589f93          	slli	t6,a7,0x5
    1b40:	01fc87b3          	add	a5,s9,t6
    1b44:	0107a703          	lw	a4,16(a5)
    1b48:	02c68633          	mul	a2,a3,a2
    1b4c:	0007a423          	sw	zero,8(a5)
    1b50:	00170713          	addi	a4,a4,1
    1b54:	0007a623          	sw	zero,12(a5)
    1b58:	01fe0fb3          	add	t6,t3,t6
    1b5c:	00159593          	slli	a1,a1,0x1
    1b60:	0036fe13          	andi	t3,a3,3
    1b64:	00bc85b3          	add	a1,s9,a1
    1b68:	00150d13          	addi	s10,a0,1 # f8100001 <__freertos_irq_stack_top+0xf80e9a21>
    1b6c:	010d1d13          	slli	s10,s10,0x10
    1b70:	0342f2b3          	remu	t0,t0,s4
    1b74:	010d5d13          	srli	s10,s10,0x10
    1b78:	00180813          	addi	a6,a6,1
    1b7c:	03267633          	remu	a2,a2,s2
    1b80:	fec28293          	addi	t0,t0,-20
    1b84:	00829293          	slli	t0,t0,0x8
    1b88:	0057a023          	sw	t0,0(a5)
    1b8c:	03d77733          	remu	a4,a4,t4
    1b90:	fec60613          	addi	a2,a2,-20 # 85bfec <__freertos_irq_stack_top+0x845a0c>
    1b94:	00861613          	slli	a2,a2,0x8
    1b98:	00c7a223          	sw	a2,4(a5)
    1b9c:	00e7a823          	sw	a4,16(a5)
    1ba0:	009fa823          	sw	s1,16(t6)
    1ba4:	00079e23          	sh	zero,28(a5)
    1ba8:	00b71713          	slli	a4,a4,0xb
    1bac:	00078d23          	sb	zero,26(a5)
    1bb0:	01c78da3          	sb	t3,27(a5)
    1bb4:	00178f23          	sb	ra,30(a5)
    1bb8:	00a79c23          	sh	a0,24(a5)
    1bbc:	01159023          	sh	a7,0(a1) # 200000 <__freertos_irq_stack_top+0x1e9a20>
    1bc0:	011767b3          	or	a5,a4,a7
    1bc4:	4e678863          	beq	a5,t1,20b4 <main+0x1050>
    1bc8:	00168693          	addi	a3,a3,1
    1bcc:	000d0513          	mv	a0,s10
    1bd0:	00100613          	li	a2,1
    1bd4:	00012783          	lw	a5,0(sp)
    1bd8:	01069713          	slli	a4,a3,0x10
    1bdc:	01075713          	srli	a4,a4,0x10
    1be0:	40e787b3          	sub	a5,a5,a4
    1be4:	01079793          	slli	a5,a5,0x10
    1be8:	0107d793          	srli	a5,a5,0x10
    1bec:	0edb8c63          	beq	s7,a3,1ce4 <main+0xc80>
    1bf0:	80068593          	addi	a1,a3,-2048
    1bf4:	f0059ee3          	bnez	a1,1b10 <main+0xaac>
    1bf8:	00060863          	beqz	a2,1c08 <main+0xba4>
    1bfc:	010c2e23          	sw	a6,28(s8)
    1c00:	02ac1a23          	sh	a0,52(s8)
    1c04:	02fc1b23          	sh	a5,54(s8)
    1c08:	020c2783          	lw	a5,32(s8)
    1c0c:	00178793          	addi	a5,a5,1
    1c10:	02fc2023          	sw	a5,32(s8)
    1c14:	4ac0006f          	j	20c0 <main+0x105c>
    1c18:	40e787b3          	sub	a5,a5,a4
    1c1c:	b007cae3          	bltz	a5,1730 <main+0x6cc>
    1c20:	00300513          	li	a0,3
    1c24:	4a4000ef          	jal	ra,20c8 <fail>
    1c28:	00200513          	li	a0,2
    1c2c:	49c000ef          	jal	ra,20c8 <fail>
    1c30:	0012d893          	srli	a7,t0,0x1
    1c34:	01800593          	li	a1,24
    1c38:	01f00a93          	li	s5,31
    1c3c:	ff800493          	li	s1,-8
    1c40:	00188893          	addi	a7,a7,1
    1c44:	00200f93          	li	t6,2
    1c48:	fff00e13          	li	t3,-1
    1c4c:	00068613          	mv	a2,a3
    1c50:	0206cc63          	bltz	a3,1c88 <main+0xc24>
    1c54:	0455e063          	bltu	a1,t0,1c94 <main+0xc30>
    1c58:	02c8ee63          	bltu	a7,a2,1c94 <main+0xc30>
    1c5c:	04cfda63          	bge	t6,a2,1cb0 <main+0xc4c>
    1c60:	07f00613          	li	a2,127
    1c64:	00c70023          	sb	a2,0(a4)
    1c68:	00600613          	li	a2,6
    1c6c:	00c700a3          	sb	a2,1(a4)
    1c70:	00178793          	addi	a5,a5,1
    1c74:	00270713          	addi	a4,a4,2
    1c78:	00168693          	addi	a3,a3,1
    1c7c:	ecf50063          	beq	a0,a5,133c <main+0x2d8>
    1c80:	00068613          	mv	a2,a3
    1c84:	fc06d8e3          	bgez	a3,1c54 <main+0xbf0>
    1c88:	01000613          	li	a2,16
    1c8c:	40f60633          	sub	a2,a2,a5
    1c90:	fc55f4e3          	bgeu	a1,t0,1c58 <main+0xbf4>
    1c94:	01570023          	sb	s5,0(a4)
    1c98:	009700a3          	sb	s1,1(a4)
    1c9c:	00178793          	addi	a5,a5,1
    1ca0:	00270713          	addi	a4,a4,2
    1ca4:	00168693          	addi	a3,a3,1
    1ca8:	faf512e3          	bne	a0,a5,1c4c <main+0xbe8>
    1cac:	e90ff06f          	j	133c <main+0x2d8>
    1cb0:	01c70023          	sb	t3,0(a4)
    1cb4:	01c700a3          	sb	t3,1(a4)
    1cb8:	00178793          	addi	a5,a5,1
    1cbc:	00270713          	addi	a4,a4,2
    1cc0:	00168693          	addi	a3,a3,1
    1cc4:	f8a794e3          	bne	a5,a0,1c4c <main+0xbe8>
    1cc8:	e74ff06f          	j	133c <main+0x2d8>
    1ccc:	00400513          	li	a0,4
    1cd0:	3f8000ef          	jal	ra,20c8 <fail>
    1cd4:	00060313          	mv	t1,a2
    1cd8:	01400993          	li	s3,20
    1cdc:	00c00513          	li	a0,12
    1ce0:	d04ff06f          	j	11e4 <main+0x180>
    1ce4:	00060863          	beqz	a2,1cf4 <main+0xc90>
    1ce8:	010c2e23          	sw	a6,28(s8)
    1cec:	02ac1a23          	sh	a0,52(s8)
    1cf0:	02fc1b23          	sh	a5,54(s8)
    1cf4:	698000ef          	jal	ra,238c <game_hash.constprop.0>
    1cf8:	00050a13          	mv	s4,a0
    1cfc:	02c10693          	addi	a3,sp,44
    1d00:	03010613          	addi	a2,sp,48
    1d04:	f81085b7          	lui	a1,0xf8108
    1d08:	07010513          	addi	a0,sp,112
    1d0c:	435000ef          	jal	ra,2940 <build>
    1d10:	0ff0000f          	fence
    1d14:	0000500f          	.word	0x0000500f
    1d18:	0ff0000f          	fence
    1d1c:	07010513          	addi	a0,sp,112
    1d20:	3c8000ef          	jal	ra,20e8 <output_hash>
    1d24:	00098793          	mv	a5,s3
    1d28:	00000d13          	li	s10,0
    1d2c:	000a0993          	mv	s3,s4
    1d30:	00a00937          	lui	s2,0xa00
    1d34:	000d0b93          	mv	s7,s10
    1d38:	00050a13          	mv	s4,a0
    1d3c:	00078d93          	mv	s11,a5
    1d40:	00000a93          	li	s5,0
    1d44:	f8b0cb37          	lui	s6,0xf8b0c
    1d48:	017a8d33          	add	s10,s5,s7
    1d4c:	003d7793          	andi	a5,s10,3
    1d50:	00f12223          	sw	a5,4(sp)
    1d54:	02012c23          	sw	zero,56(sp)
    1d58:	02012e23          	sw	zero,60(sp)
    1d5c:	0ff0000f          	fence
    1d60:	0000500f          	.word	0x0000500f
    1d64:	0ff0000f          	fence
    1d68:	f8102537          	lui	a0,0xf8102
    1d6c:	00040593          	mv	a1,s0
    1d70:	5c8000ef          	jal	ra,2338 <platform_snapshot>
    1d74:	001d7793          	andi	a5,s10,1
    1d78:	16079463          	bnez	a5,1ee0 <main+0xe7c>
    1d7c:	ff8b2483          	lw	s1,-8(s6) # f8b0bff8 <__freertos_irq_stack_top+0xf8af5a18>
    1d80:	002d7d13          	andi	s10,s10,2
    1d84:	04010513          	addi	a0,sp,64
    1d88:	02c10693          	addi	a3,sp,44
    1d8c:	03010613          	addi	a2,sp,48
    1d90:	f81085b7          	lui	a1,0xf8108
    1d94:	000d0463          	beqz	s10,1d9c <main+0xd38>
    1d98:	009005b7          	lui	a1,0x900
    1d9c:	3a5000ef          	jal	ra,2940 <build>
    1da0:	ff8b2783          	lw	a5,-8(s6)
    1da4:	8b818593          	addi	a1,gp,-1864 # 3500 <after>
    1da8:	f8102537          	lui	a0,0xf8102
    1dac:	04010d13          	addi	s10,sp,64
    1db0:	409784b3          	sub	s1,a5,s1
    1db4:	584000ef          	jal	ra,2338 <platform_snapshot>
    1db8:	0ff0000f          	fence
    1dbc:	0000500f          	.word	0x0000500f
    1dc0:	0ff0000f          	fence
    1dc4:	000d0513          	mv	a0,s10
    1dc8:	320000ef          	jal	ra,20e8 <output_hash>
    1dcc:	2eaa1063          	bne	s4,a0,20ac <main+0x1048>
    1dd0:	5bc000ef          	jal	ra,238c <game_hash.constprop.0>
    1dd4:	2d351c63          	bne	a0,s3,20ac <main+0x1048>
    1dd8:	01892783          	lw	a5,24(s2) # a00018 <__freertos_irq_stack_top+0x9e9a38>
    1ddc:	03800713          	li	a4,56
    1de0:	000da883          	lw	a7,0(s11)
    1de4:	02e787b3          	mul	a5,a5,a4
    1de8:	00a00337          	lui	t1,0xa00
    1dec:	02030313          	addi	t1,t1,32 # a00020 <__freertos_irq_stack_top+0x9e9a40>
    1df0:	05042583          	lw	a1,80(s0)
    1df4:	0dc42683          	lw	a3,220(s0)
    1df8:	04c42503          	lw	a0,76(s0)
    1dfc:	0e042703          	lw	a4,224(s0)
    1e00:	0a442603          	lw	a2,164(s0)
    1e04:	01442803          	lw	a6,20(s0)
    1e08:	40a686b3          	sub	a3,a3,a0
    1e0c:	006787b3          	add	a5,a5,t1
    1e10:	0117a023          	sw	a7,0(a5)
    1e14:	00412883          	lw	a7,4(sp)
    1e18:	41060633          	sub	a2,a2,a6
    1e1c:	40b70733          	sub	a4,a4,a1
    1e20:	0117a223          	sw	a7,4(a5)
    1e24:	05c12883          	lw	a7,92(sp)
    1e28:	0177a423          	sw	s7,8(a5)
    1e2c:	0137a623          	sw	s3,12(a5)
    1e30:	0117a823          	sw	a7,16(a5)
    1e34:	06812883          	lw	a7,104(sp)
    1e38:	10c42583          	lw	a1,268(s0)
    1e3c:	0117aa23          	sw	a7,20(a5)
    1e40:	03012883          	lw	a7,48(sp)
    1e44:	0117ac23          	sw	a7,24(a5)
    1e48:	02c12883          	lw	a7,44(sp)
    1e4c:	0117ae23          	sw	a7,28(a5)
    1e50:	0297a023          	sw	s1,32(a5)
    1e54:	02c7a223          	sw	a2,36(a5)
    1e58:	02d7a423          	sw	a3,40(a5)
    1e5c:	02e7a623          	sw	a4,44(a5)
    1e60:	0347a823          	sw	s4,48(a5)
    1e64:	10842703          	lw	a4,264(s0)
    1e68:	f81016b7          	lui	a3,0xf8101
    1e6c:	05c6a603          	lw	a2,92(a3) # f810105c <__freertos_irq_stack_top+0xf80eaa7c>
    1e70:	0606a683          	lw	a3,96(a3)
    1e74:	00b76733          	or	a4,a4,a1
    1e78:	00c76733          	or	a4,a4,a2
    1e7c:	00d76733          	or	a4,a4,a3
    1e80:	02e7aa23          	sw	a4,52(a5)
    1e84:	0347a783          	lw	a5,52(a5)
    1e88:	20079e63          	bnez	a5,20a4 <main+0x1040>
    1e8c:	01892783          	lw	a5,24(s2)
    1e90:	00178793          	addi	a5,a5,1
    1e94:	00f92c23          	sw	a5,24(s2)
    1e98:	0ff0000f          	fence
    1e9c:	0000500f          	.word	0x0000500f
    1ea0:	0ff0000f          	fence
    1ea4:	00400793          	li	a5,4
    1ea8:	001a8a93          	addi	s5,s5,1
    1eac:	e8fa9ee3          	bne	s5,a5,1d48 <main+0xce4>
    1eb0:	001b8b93          	addi	s7,s7,1
    1eb4:	00c00793          	li	a5,12
    1eb8:	e8fb94e3          	bne	s7,a5,1d40 <main+0xcdc>
    1ebc:	00812783          	lw	a5,8(sp)
    1ec0:	004d8993          	addi	s3,s11,4
    1ec4:	b8f992e3          	bne	s3,a5,1a48 <main+0x9e4>
    1ec8:	00200793          	li	a5,2
    1ecc:	00f92423          	sw	a5,8(s2)
    1ed0:	0ff0000f          	fence
    1ed4:	0000500f          	.word	0x0000500f
    1ed8:	0ff0000f          	fence
    1edc:	0000006f          	j	1edc <main+0xe78>
    1ee0:	02810693          	addi	a3,sp,40
    1ee4:	03810613          	addi	a2,sp,56
    1ee8:	07010593          	addi	a1,sp,112
    1eec:	f8100537          	lui	a0,0xf8100
    1ef0:	350000ef          	jal	ra,2240 <validate>
    1ef4:	06051663          	bnez	a0,1f60 <main+0xefc>
    1ef8:	09f14783          	lbu	a5,159(sp)
    1efc:	06079263          	bnez	a5,1f60 <main+0xefc>
    1f00:	f81007b7          	lui	a5,0xf8100
    1f04:	0887a703          	lw	a4,136(a5) # f8100088 <__freertos_irq_stack_top+0xf80e9aa8>
    1f08:	09e14483          	lbu	s1,158(sp)
    1f0c:	00800793          	li	a5,8
    1f10:	40e787b3          	sub	a5,a5,a4
    1f14:	14049663          	bnez	s1,2060 <main+0xffc>
    1f18:	00100713          	li	a4,1
    1f1c:	04f77263          	bgeu	a4,a5,1f60 <main+0xefc>
    1f20:	09c15783          	lhu	a5,156(sp)
    1f24:	07c12703          	lw	a4,124(sp)
    1f28:	07812683          	lw	a3,120(sp)
    1f2c:	07412603          	lw	a2,116(sp)
    1f30:	07012583          	lw	a1,112(sp)
    1f34:	03410813          	addi	a6,sp,52
    1f38:	f8100537          	lui	a0,0xf8100
    1f3c:	24c000ef          	jal	ra,2188 <engine_fill_submit>
    1f40:	02051063          	bnez	a0,1f60 <main+0xefc>
    1f44:	02810693          	addi	a3,sp,40
    1f48:	03810613          	addi	a2,sp,56
    1f4c:	07010593          	addi	a1,sp,112
    1f50:	f8100537          	lui	a0,0xf8100
    1f54:	2ec000ef          	jal	ra,2240 <validate>
    1f58:	f81007b7          	lui	a5,0xf8100
    1f5c:	00050663          	beqz	a0,1f68 <main+0xf04>
    1f60:	00800513          	li	a0,8
    1f64:	164000ef          	jal	ra,20c8 <fail>
    1f68:	0887a683          	lw	a3,136(a5) # f8100088 <__freertos_irq_stack_top+0xf80e9aa8>
    1f6c:	00800713          	li	a4,8
    1f70:	fee688e3          	beq	a3,a4,1f60 <main+0xefc>
    1f74:	009034b3          	snez	s1,s1
    1f78:	00548493          	addi	s1,s1,5
    1f7c:	0097a823          	sw	s1,16(a5)
    1f80:	07012683          	lw	a3,112(sp)
    1f84:	09c15703          	lhu	a4,156(sp)
    1f88:	00d7ac23          	sw	a3,24(a5)
    1f8c:	07c12683          	lw	a3,124(sp)
    1f90:	02d7a423          	sw	a3,40(a5)
    1f94:	07412683          	lw	a3,116(sp)
    1f98:	04d7a823          	sw	a3,80(a5)
    1f9c:	07812683          	lw	a3,120(sp)
    1fa0:	04d7aa23          	sw	a3,84(a5)
    1fa4:	02e7a623          	sw	a4,44(a5)
    1fa8:	08012703          	lw	a4,128(sp)
    1fac:	08e7a623          	sw	a4,140(a5)
    1fb0:	08412703          	lw	a4,132(sp)
    1fb4:	08e7a823          	sw	a4,144(a5)
    1fb8:	08812703          	lw	a4,136(sp)
    1fbc:	08e7aa23          	sw	a4,148(a5)
    1fc0:	08c12703          	lw	a4,140(sp)
    1fc4:	08e7ac23          	sw	a4,152(a5)
    1fc8:	09012703          	lw	a4,144(sp)
    1fcc:	08e7ae23          	sw	a4,156(a5)
    1fd0:	09412703          	lw	a4,148(sp)
    1fd4:	0ae7a023          	sw	a4,160(a5)
    1fd8:	09812703          	lw	a4,152(sp)
    1fdc:	0ae7a223          	sw	a4,164(a5)
    1fe0:	0c07a623          	sw	zero,204(a5)
    1fe4:	0ff0000f          	fence
    1fe8:	00100713          	li	a4,1
    1fec:	02e7a823          	sw	a4,48(a5)
    1ff0:	0ff0000f          	fence
    1ff4:	0347a783          	lw	a5,52(a5)
    1ff8:	02e12e23          	sw	a4,60(sp)
    1ffc:	002d7d13          	andi	s10,s10,2
    2000:	02f12423          	sw	a5,40(sp)
    2004:	02f12c23          	sw	a5,56(sp)
    2008:	f8b0c7b7          	lui	a5,0xf8b0c
    200c:	ff87a803          	lw	a6,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af5a18>
    2010:	f81085b7          	lui	a1,0xf8108
    2014:	000d0463          	beqz	s10,201c <main+0xfb8>
    2018:	009005b7          	lui	a1,0x900
    201c:	02c10693          	addi	a3,sp,44
    2020:	03010613          	addi	a2,sp,48
    2024:	04010513          	addi	a0,sp,64
    2028:	01012a23          	sw	a6,20(sp)
    202c:	115000ef          	jal	ra,2940 <build>
    2030:	8b818593          	addi	a1,gp,-1864 # 3500 <after>
    2034:	f8102537          	lui	a0,0xf8102
    2038:	f8b0c7b7          	lui	a5,0xf8b0c
    203c:	ff87a483          	lw	s1,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af5a18>
    2040:	2f8000ef          	jal	ra,2338 <platform_snapshot>
    2044:	03c12703          	lw	a4,60(sp)
    2048:	03812783          	lw	a5,56(sp)
    204c:	01412803          	lw	a6,20(sp)
    2050:	04010d13          	addi	s10,sp,64
    2054:	00071a63          	bnez	a4,2068 <main+0x1004>
    2058:	410484b3          	sub	s1,s1,a6
    205c:	d5dff06f          	j	1db8 <main+0xd54>
    2060:	ee0792e3          	bnez	a5,1f44 <main+0xee0>
    2064:	efdff06f          	j	1f60 <main+0xefc>
    2068:	f8100737          	lui	a4,0xf8100
    206c:	03872683          	lw	a3,56(a4) # f8100038 <__freertos_irq_stack_top+0xf80e9a58>
    2070:	40f686b3          	sub	a3,a3,a5
    2074:	fe06cce3          	bltz	a3,206c <main+0x1008>
    2078:	0ff0000f          	fence
    207c:	08472683          	lw	a3,132(a4)
    2080:	08072703          	lw	a4,128(a4)
    2084:	00068a63          	beqz	a3,2098 <main+0x1034>
    2088:	40e787b3          	sub	a5,a5,a4
    208c:	0007c663          	bltz	a5,2098 <main+0x1034>
    2090:	00900513          	li	a0,9
    2094:	034000ef          	jal	ra,20c8 <fail>
    2098:	02012e23          	sw	zero,60(sp)
    209c:	410484b3          	sub	s1,s1,a6
    20a0:	d19ff06f          	j	1db8 <main+0xd54>
    20a4:	00b00513          	li	a0,11
    20a8:	020000ef          	jal	ra,20c8 <fail>
    20ac:	00a00513          	li	a0,10
    20b0:	018000ef          	jal	ra,20c8 <fail>
    20b4:	010c2e23          	sw	a6,28(s8)
    20b8:	03ac1a23          	sh	s10,52(s8)
    20bc:	03bc1b23          	sh	s11,54(s8)
    20c0:	00700513          	li	a0,7
    20c4:	004000ef          	jal	ra,20c8 <fail>

000020c8 <fail>:
    20c8:	00a007b7          	lui	a5,0xa00
    20cc:	00a7a623          	sw	a0,12(a5) # a0000c <__freertos_irq_stack_top+0x9e9a2c>
    20d0:	00300713          	li	a4,3
    20d4:	00e7a423          	sw	a4,8(a5)
    20d8:	0ff0000f          	fence
    20dc:	0000500f          	.word	0x0000500f
    20e0:	0ff0000f          	fence
    20e4:	0000006f          	j	20e4 <fail+0x1c>

000020e8 <output_hash>:
    20e8:	01c52683          	lw	a3,28(a0) # f810201c <__freertos_irq_stack_top+0xf80eba3c>
    20ec:	01852703          	lw	a4,24(a0)
    20f0:	00050593          	mv	a1,a0
    20f4:	00469693          	slli	a3,a3,0x4
    20f8:	08068263          	beqz	a3,217c <output_hash+0x94>
    20fc:	811ca7b7          	lui	a5,0x811ca
    2100:	01000637          	lui	a2,0x1000
    2104:	00d706b3          	add	a3,a4,a3
    2108:	dc578513          	addi	a0,a5,-571 # 811c9dc5 <__freertos_irq_stack_top+0x811b37e5>
    210c:	19360613          	addi	a2,a2,403 # 1000193 <__freertos_irq_stack_top+0xfe9bb3>
    2110:	00074783          	lbu	a5,0(a4)
    2114:	00170713          	addi	a4,a4,1
    2118:	00a7c533          	xor	a0,a5,a0
    211c:	02c50533          	mul	a0,a0,a2
    2120:	fee698e3          	bne	a3,a4,2110 <output_hash+0x28>
    2124:	0205a783          	lw	a5,32(a1) # 900020 <__freertos_irq_stack_top+0x8e9a40>
    2128:	010006b7          	lui	a3,0x1000
    212c:	19368693          	addi	a3,a3,403 # 1000193 <__freertos_irq_stack_top+0xfe9bb3>
    2130:	78078613          	addi	a2,a5,1920
    2134:	0007c703          	lbu	a4,0(a5)
    2138:	00178793          	addi	a5,a5,1
    213c:	00a74533          	xor	a0,a4,a0
    2140:	02d50533          	mul	a0,a0,a3
    2144:	fef618e3          	bne	a2,a5,2134 <output_hash+0x4c>
    2148:	0285a683          	lw	a3,40(a1)
    214c:	0245a783          	lw	a5,36(a1)
    2150:	00269693          	slli	a3,a3,0x2
    2154:	02068263          	beqz	a3,2178 <output_hash+0x90>
    2158:	01000637          	lui	a2,0x1000
    215c:	00d786b3          	add	a3,a5,a3
    2160:	19360613          	addi	a2,a2,403 # 1000193 <__freertos_irq_stack_top+0xfe9bb3>
    2164:	0007c703          	lbu	a4,0(a5)
    2168:	00178793          	addi	a5,a5,1
    216c:	00a74533          	xor	a0,a4,a0
    2170:	02c50533          	mul	a0,a0,a2
    2174:	fef698e3          	bne	a3,a5,2164 <output_hash+0x7c>
    2178:	00008067          	ret
    217c:	811ca7b7          	lui	a5,0x811ca
    2180:	dc578513          	addi	a0,a5,-571 # 811c9dc5 <__freertos_irq_stack_top+0x811b37e5>
    2184:	fa1ff06f          	j	2124 <output_hash+0x3c>

00002188 <engine_fill_submit>:
    2188:	00052303          	lw	t1,0(a0)
    218c:	324748b7          	lui	a7,0x32474
    2190:	34588893          	addi	a7,a7,837 # 32474345 <__freertos_irq_stack_top+0x3245dd65>
    2194:	09131e63          	bne	t1,a7,2230 <engine_fill_submit+0xa8>
    2198:	00452303          	lw	t1,4(a0)
    219c:	000508b7          	lui	a7,0x50
    21a0:	09131863          	bne	t1,a7,2230 <engine_fill_submit+0xa8>
    21a4:	00852883          	lw	a7,8(a0)
    21a8:	01100313          	li	t1,17
    21ac:	0118f893          	andi	a7,a7,17
    21b0:	08689063          	bne	a7,t1,2230 <engine_fill_submit+0xa8>
    21b4:	00c52883          	lw	a7,12(a0)
    21b8:	0028f893          	andi	a7,a7,2
    21bc:	06089e63          	bnez	a7,2238 <engine_fill_submit+0xb0>
    21c0:	00100893          	li	a7,1
    21c4:	01152823          	sw	a7,16(a0)
    21c8:	00052a23          	sw	zero,20(a0)
    21cc:	02052223          	sw	zero,36(a0)
    21d0:	04052c23          	sw	zero,88(a0)
    21d4:	04052e23          	sw	zero,92(a0)
    21d8:	06052423          	sw	zero,104(a0)
    21dc:	06052623          	sw	zero,108(a0)
    21e0:	00b52c23          	sw	a1,24(a0)
    21e4:	02e52423          	sw	a4,40(a0)
    21e8:	04c52823          	sw	a2,80(a0)
    21ec:	04d52a23          	sw	a3,84(a0)
    21f0:	06052023          	sw	zero,96(a0)
    21f4:	06052223          	sw	zero,100(a0)
    21f8:	00c52e23          	sw	a2,28(a0)
    21fc:	02d52023          	sw	a3,32(a0)
    2200:	02f52623          	sw	a5,44(a0)
    2204:	06052823          	sw	zero,112(a0)
    2208:	0ff00793          	li	a5,255
    220c:	06f52a23          	sw	a5,116(a0)
    2210:	06052c23          	sw	zero,120(a0)
    2214:	0ff0000f          	fence
    2218:	03152823          	sw	a7,48(a0)
    221c:	0ff0000f          	fence
    2220:	03452783          	lw	a5,52(a0)
    2224:	00000513          	li	a0,0
    2228:	00f82023          	sw	a5,0(a6)
    222c:	00008067          	ret
    2230:	ffd00513          	li	a0,-3
    2234:	00008067          	ret
    2238:	fff00513          	li	a0,-1
    223c:	00008067          	ret

00002240 <validate>:
    2240:	02e5c783          	lbu	a5,46(a1)
    2244:	00100713          	li	a4,1
    2248:	0cf76063          	bltu	a4,a5,2308 <validate+0xc8>
    224c:	02f5c683          	lbu	a3,47(a1)
    2250:	0ad76c63          	bltu	a4,a3,2308 <validate+0xc8>
    2254:	0a078863          	beqz	a5,2304 <validate+0xc4>
    2258:	0045a683          	lw	a3,4(a1)
    225c:	0a068663          	beqz	a3,2308 <validate+0xc8>
    2260:	0085a703          	lw	a4,8(a1)
    2264:	00010837          	lui	a6,0x10
    2268:	ffe80893          	addi	a7,a6,-2 # fffe <game_scene.c.9f133d74+0x9ae2>
    226c:	fff70713          	addi	a4,a4,-1
    2270:	08e8ec63          	bltu	a7,a4,2308 <validate+0xc8>
    2274:	0906fa63          	bgeu	a3,a6,2308 <validate+0xc8>
    2278:	00c5a883          	lw	a7,12(a1)
    227c:	0005a703          	lw	a4,0(a1)
    2280:	0105ae03          	lw	t3,16(a1)
    2284:	0185a303          	lw	t1,24(a1)
    2288:	00e8e733          	or	a4,a7,a4
    228c:	01c76733          	or	a4,a4,t3
    2290:	00676733          	or	a4,a4,t1
    2294:	00f77713          	andi	a4,a4,15
    2298:	06071863          	bnez	a4,2308 <validate+0xc8>
    229c:	00169693          	slli	a3,a3,0x1
    22a0:	06d8e463          	bltu	a7,a3,2308 <validate+0xc8>
    22a4:	0145a703          	lw	a4,20(a1)
    22a8:	06e86063          	bltu	a6,a4,2308 <validate+0xc8>
    22ac:	06079263          	bnez	a5,2310 <validate+0xd0>
    22b0:	0dc52683          	lw	a3,220(a0)
    22b4:	04000713          	li	a4,64
    22b8:	06e69863          	bne	a3,a4,2328 <validate+0xe8>
    22bc:	00462703          	lw	a4,4(a2)
    22c0:	06071863          	bnez	a4,2330 <validate+0xf0>
    22c4:	00052683          	lw	a3,0(a0)
    22c8:	32474737          	lui	a4,0x32474
    22cc:	34570713          	addi	a4,a4,837 # 32474345 <__freertos_irq_stack_top+0x3245dd65>
    22d0:	04e69c63          	bne	a3,a4,2328 <validate+0xe8>
    22d4:	00452683          	lw	a3,4(a0)
    22d8:	00050737          	lui	a4,0x50
    22dc:	04e69663          	bne	a3,a4,2328 <validate+0xe8>
    22e0:	0017b793          	seqz	a5,a5
    22e4:	00852703          	lw	a4,8(a0)
    22e8:	40f007b3          	neg	a5,a5
    22ec:	f807f793          	andi	a5,a5,-128
    22f0:	0e078793          	addi	a5,a5,224
    22f4:	00e7f733          	and	a4,a5,a4
    22f8:	00000513          	li	a0,0
    22fc:	02f71663          	bne	a4,a5,2328 <validate+0xe8>
    2300:	00008067          	ret
    2304:	f4068ae3          	beqz	a3,2258 <validate+0x18>
    2308:	ffe00513          	li	a0,-2
    230c:	00008067          	ret
    2310:	0205a703          	lw	a4,32(a1)
    2314:	0245a683          	lw	a3,36(a1)
    2318:	00d76733          	or	a4,a4,a3
    231c:	00f77713          	andi	a4,a4,15
    2320:	f80708e3          	beqz	a4,22b0 <validate+0x70>
    2324:	fe5ff06f          	j	2308 <validate+0xc8>
    2328:	ffd00513          	li	a0,-3
    232c:	00008067          	ret
    2330:	fff00513          	li	a0,-1
    2334:	00008067          	ret

00002338 <platform_snapshot>:
    2338:	00100793          	li	a5,1
    233c:	02f52823          	sw	a5,48(a0)
    2340:	0ff0000f          	fence
    2344:	03852703          	lw	a4,56(a0)
    2348:	0f050693          	addi	a3,a0,240
    234c:	01058793          	addi	a5,a1,16
    2350:	00e5a423          	sw	a4,8(a1)
    2354:	03c52803          	lw	a6,60(a0)
    2358:	04052603          	lw	a2,64(a0)
    235c:	04452703          	lw	a4,68(a0)
    2360:	40b686b3          	sub	a3,a3,a1
    2364:	00c5a223          	sw	a2,4(a1)
    2368:	0105a023          	sw	a6,0(a1)
    236c:	00e5a623          	sw	a4,12(a1)
    2370:	09058613          	addi	a2,a1,144
    2374:	00f68733          	add	a4,a3,a5
    2378:	00072703          	lw	a4,0(a4) # 50000 <__freertos_irq_stack_top+0x39a20>
    237c:	00478793          	addi	a5,a5,4
    2380:	fee7ae23          	sw	a4,-4(a5)
    2384:	fec798e3          	bne	a5,a2,2374 <platform_snapshot+0x3c>
    2388:	00008067          	ret

0000238c <game_hash.constprop.0>:
    238c:	00003837          	lui	a6,0x3
    2390:	59080813          	addi	a6,a6,1424 # 3590 <game>
    2394:	000126b7          	lui	a3,0x12
    2398:	00d806b3          	add	a3,a6,a3
    239c:	0006a583          	lw	a1,0(a3) # 12000 <game_scene.c.9f133d74+0xbae4>
    23a0:	811ca7b7          	lui	a5,0x811ca
    23a4:	01000537          	lui	a0,0x1000
    23a8:	00400613          	li	a2,4
    23ac:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__freertos_irq_stack_top+0x811b37e5>
    23b0:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9bb3>
    23b4:	0ff5f713          	zext.b	a4,a1
    23b8:	00f747b3          	xor	a5,a4,a5
    23bc:	fff60613          	addi	a2,a2,-1
    23c0:	02a787b3          	mul	a5,a5,a0
    23c4:	0085d593          	srli	a1,a1,0x8
    23c8:	fe0616e3          	bnez	a2,23b4 <game_hash.constprop.0+0x28>
    23cc:	0046a583          	lw	a1,4(a3)
    23d0:	01000537          	lui	a0,0x1000
    23d4:	00400613          	li	a2,4
    23d8:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9bb3>
    23dc:	0ff5f713          	zext.b	a4,a1
    23e0:	00f747b3          	xor	a5,a4,a5
    23e4:	fff60613          	addi	a2,a2,-1
    23e8:	02a787b3          	mul	a5,a5,a0
    23ec:	0085d593          	srli	a1,a1,0x8
    23f0:	fe0616e3          	bnez	a2,23dc <game_hash.constprop.0+0x50>
    23f4:	0086a583          	lw	a1,8(a3)
    23f8:	01000537          	lui	a0,0x1000
    23fc:	00400613          	li	a2,4
    2400:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9bb3>
    2404:	0ff5f713          	zext.b	a4,a1
    2408:	00f747b3          	xor	a5,a4,a5
    240c:	fff60613          	addi	a2,a2,-1
    2410:	02a787b3          	mul	a5,a5,a0
    2414:	0085d593          	srli	a1,a1,0x8
    2418:	fe0616e3          	bnez	a2,2404 <game_hash.constprop.0+0x78>
    241c:	00c6a583          	lw	a1,12(a3)
    2420:	01000537          	lui	a0,0x1000
    2424:	00400613          	li	a2,4
    2428:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9bb3>
    242c:	0ff5f713          	zext.b	a4,a1
    2430:	00f747b3          	xor	a5,a4,a5
    2434:	fff60613          	addi	a2,a2,-1
    2438:	02a787b3          	mul	a5,a5,a0
    243c:	0085d593          	srli	a1,a1,0x8
    2440:	fe0616e3          	bnez	a2,242c <game_hash.constprop.0+0xa0>
    2444:	0106a583          	lw	a1,16(a3)
    2448:	01000537          	lui	a0,0x1000
    244c:	00400613          	li	a2,4
    2450:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9bb3>
    2454:	0ff5f713          	zext.b	a4,a1
    2458:	00f747b3          	xor	a5,a4,a5
    245c:	fff60613          	addi	a2,a2,-1
    2460:	02a787b3          	mul	a5,a5,a0
    2464:	0085d593          	srli	a1,a1,0x8
    2468:	fe0616e3          	bnez	a2,2454 <game_hash.constprop.0+0xc8>
    246c:	0146a583          	lw	a1,20(a3)
    2470:	01000537          	lui	a0,0x1000
    2474:	00400613          	li	a2,4
    2478:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9bb3>
    247c:	0ff5f713          	zext.b	a4,a1
    2480:	00f747b3          	xor	a5,a4,a5
    2484:	fff60613          	addi	a2,a2,-1
    2488:	02a787b3          	mul	a5,a5,a0
    248c:	0085d593          	srli	a1,a1,0x8
    2490:	fe0616e3          	bnez	a2,247c <game_hash.constprop.0+0xf0>
    2494:	0186a583          	lw	a1,24(a3)
    2498:	01000537          	lui	a0,0x1000
    249c:	00400613          	li	a2,4
    24a0:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9bb3>
    24a4:	0ff5f713          	zext.b	a4,a1
    24a8:	00f747b3          	xor	a5,a4,a5
    24ac:	fff60613          	addi	a2,a2,-1
    24b0:	02a787b3          	mul	a5,a5,a0
    24b4:	0085d593          	srli	a1,a1,0x8
    24b8:	fe0616e3          	bnez	a2,24a4 <game_hash.constprop.0+0x118>
    24bc:	01c6a583          	lw	a1,28(a3)
    24c0:	01000537          	lui	a0,0x1000
    24c4:	00400613          	li	a2,4
    24c8:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9bb3>
    24cc:	0ff5f713          	zext.b	a4,a1
    24d0:	00f747b3          	xor	a5,a4,a5
    24d4:	fff60613          	addi	a2,a2,-1
    24d8:	02a787b3          	mul	a5,a5,a0
    24dc:	0085d593          	srli	a1,a1,0x8
    24e0:	fe0616e3          	bnez	a2,24cc <game_hash.constprop.0+0x140>
    24e4:	0206a583          	lw	a1,32(a3)
    24e8:	01000537          	lui	a0,0x1000
    24ec:	00400613          	li	a2,4
    24f0:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9bb3>
    24f4:	0ff5f713          	zext.b	a4,a1
    24f8:	00f747b3          	xor	a5,a4,a5
    24fc:	fff60613          	addi	a2,a2,-1
    2500:	02a787b3          	mul	a5,a5,a0
    2504:	0085d593          	srli	a1,a1,0x8
    2508:	fe0616e3          	bnez	a2,24f4 <game_hash.constprop.0+0x168>
    250c:	0246a583          	lw	a1,36(a3)
    2510:	01000537          	lui	a0,0x1000
    2514:	00400613          	li	a2,4
    2518:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9bb3>
    251c:	0ff5f713          	zext.b	a4,a1
    2520:	00f747b3          	xor	a5,a4,a5
    2524:	fff60613          	addi	a2,a2,-1
    2528:	02a787b3          	mul	a5,a5,a0
    252c:	0085d593          	srli	a1,a1,0x8
    2530:	fe0616e3          	bnez	a2,251c <game_hash.constprop.0+0x190>
    2534:	0286a583          	lw	a1,40(a3)
    2538:	01000537          	lui	a0,0x1000
    253c:	00400613          	li	a2,4
    2540:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9bb3>
    2544:	0ff5f713          	zext.b	a4,a1
    2548:	00f747b3          	xor	a5,a4,a5
    254c:	fff60613          	addi	a2,a2,-1
    2550:	02a787b3          	mul	a5,a5,a0
    2554:	0085d593          	srli	a1,a1,0x8
    2558:	fe0616e3          	bnez	a2,2544 <game_hash.constprop.0+0x1b8>
    255c:	02c6a583          	lw	a1,44(a3)
    2560:	01000537          	lui	a0,0x1000
    2564:	00400613          	li	a2,4
    2568:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9bb3>
    256c:	0ff5f713          	zext.b	a4,a1
    2570:	00f747b3          	xor	a5,a4,a5
    2574:	fff60613          	addi	a2,a2,-1
    2578:	02a787b3          	mul	a5,a5,a0
    257c:	0085d593          	srli	a1,a1,0x8
    2580:	fe0616e3          	bnez	a2,256c <game_hash.constprop.0+0x1e0>
    2584:	0306a583          	lw	a1,48(a3)
    2588:	01000537          	lui	a0,0x1000
    258c:	00400613          	li	a2,4
    2590:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9bb3>
    2594:	0ff5f713          	zext.b	a4,a1
    2598:	00f747b3          	xor	a5,a4,a5
    259c:	fff60613          	addi	a2,a2,-1
    25a0:	02a787b3          	mul	a5,a5,a0
    25a4:	0085d593          	srli	a1,a1,0x8
    25a8:	fe0616e3          	bnez	a2,2594 <game_hash.constprop.0+0x208>
    25ac:	0346de03          	lhu	t3,52(a3)
    25b0:	01000537          	lui	a0,0x1000
    25b4:	00400593          	li	a1,4
    25b8:	000e0613          	mv	a2,t3
    25bc:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9bb3>
    25c0:	0ff67713          	zext.b	a4,a2
    25c4:	00f747b3          	xor	a5,a4,a5
    25c8:	fff58593          	addi	a1,a1,-1
    25cc:	02a787b3          	mul	a5,a5,a0
    25d0:	00865613          	srli	a2,a2,0x8
    25d4:	fe0596e3          	bnez	a1,25c0 <game_hash.constprop.0+0x234>
    25d8:	0366de83          	lhu	t4,54(a3)
    25dc:	01000537          	lui	a0,0x1000
    25e0:	00400593          	li	a1,4
    25e4:	000e8613          	mv	a2,t4
    25e8:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9bb3>
    25ec:	0ff67713          	zext.b	a4,a2
    25f0:	00f747b3          	xor	a5,a4,a5
    25f4:	fff58593          	addi	a1,a1,-1
    25f8:	02a787b3          	mul	a5,a5,a0
    25fc:	00865613          	srli	a2,a2,0x8
    2600:	fe0596e3          	bnez	a1,25ec <game_hash.constprop.0+0x260>
    2604:	0386d583          	lhu	a1,56(a3)
    2608:	01000537          	lui	a0,0x1000
    260c:	00400613          	li	a2,4
    2610:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9bb3>
    2614:	0ff5f713          	zext.b	a4,a1
    2618:	00f747b3          	xor	a5,a4,a5
    261c:	fff60613          	addi	a2,a2,-1
    2620:	02a787b3          	mul	a5,a5,a0
    2624:	0085d593          	srli	a1,a1,0x8
    2628:	fe0616e3          	bnez	a2,2614 <game_hash.constprop.0+0x288>
    262c:	03a6d583          	lhu	a1,58(a3)
    2630:	01000537          	lui	a0,0x1000
    2634:	00400613          	li	a2,4
    2638:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9bb3>
    263c:	0ff5f713          	zext.b	a4,a1
    2640:	00f747b3          	xor	a5,a4,a5
    2644:	fff60613          	addi	a2,a2,-1
    2648:	02a787b3          	mul	a5,a5,a0
    264c:	0085d593          	srli	a1,a1,0x8
    2650:	fe0616e3          	bnez	a2,263c <game_hash.constprop.0+0x2b0>
    2654:	03c6d583          	lhu	a1,60(a3)
    2658:	01000537          	lui	a0,0x1000
    265c:	00400613          	li	a2,4
    2660:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9bb3>
    2664:	0ff5f713          	zext.b	a4,a1
    2668:	00f747b3          	xor	a5,a4,a5
    266c:	fff60613          	addi	a2,a2,-1
    2670:	02a787b3          	mul	a5,a5,a0
    2674:	0085d593          	srli	a1,a1,0x8
    2678:	fe0616e3          	bnez	a2,2664 <game_hash.constprop.0+0x2d8>
    267c:	03e6d583          	lhu	a1,62(a3)
    2680:	01000537          	lui	a0,0x1000
    2684:	00400613          	li	a2,4
    2688:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9bb3>
    268c:	0ff5f713          	zext.b	a4,a1
    2690:	00f747b3          	xor	a5,a4,a5
    2694:	fff60613          	addi	a2,a2,-1
    2698:	02a787b3          	mul	a5,a5,a0
    269c:	0085d593          	srli	a1,a1,0x8
    26a0:	fe0616e3          	bnez	a2,268c <game_hash.constprop.0+0x300>
    26a4:	0406c703          	lbu	a4,64(a3)
    26a8:	502c45b7          	lui	a1,0x502c4
    26ac:	f1158593          	addi	a1,a1,-239 # 502c3f11 <__freertos_irq_stack_top+0x502ad931>
    26b0:	00f747b3          	xor	a5,a4,a5
    26b4:	0416cf03          	lbu	t5,65(a3)
    26b8:	0426c303          	lbu	t1,66(a3)
    26bc:	0436c883          	lbu	a7,67(a3)
    26c0:	02b787b3          	mul	a5,a5,a1
    26c4:	0446d603          	lhu	a2,68(a3)
    26c8:	01000537          	lui	a0,0x1000
    26cc:	00400713          	li	a4,4
    26d0:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9bb3>
    26d4:	01e7c7b3          	xor	a5,a5,t5
    26d8:	02b787b3          	mul	a5,a5,a1
    26dc:	0067c7b3          	xor	a5,a5,t1
    26e0:	02b787b3          	mul	a5,a5,a1
    26e4:	0117c7b3          	xor	a5,a5,a7
    26e8:	02b787b3          	mul	a5,a5,a1
    26ec:	0ff67593          	zext.b	a1,a2
    26f0:	00f5c7b3          	xor	a5,a1,a5
    26f4:	fff70713          	addi	a4,a4,-1
    26f8:	00865613          	srli	a2,a2,0x8
    26fc:	02a787b3          	mul	a5,a5,a0
    2700:	fe0716e3          	bnez	a4,26ec <game_hash.constprop.0+0x360>
    2704:	0466c503          	lbu	a0,70(a3)
    2708:	502c4337          	lui	t1,0x502c4
    270c:	f1130313          	addi	t1,t1,-239 # 502c3f11 <__freertos_irq_stack_top+0x502ad931>
    2710:	00f54533          	xor	a0,a0,a5
    2714:	000108b7          	lui	a7,0x10
    2718:	00003637          	lui	a2,0x3
    271c:	01088893          	addi	a7,a7,16 # 10010 <game_scene.c.9f133d74+0x9af4>
    2720:	010005b7          	lui	a1,0x1000
    2724:	02650533          	mul	a0,a0,t1
    2728:	5a060613          	addi	a2,a2,1440 # 35a0 <game+0x10>
    272c:	011808b3          	add	a7,a6,a7
    2730:	19358593          	addi	a1,a1,403 # 1000193 <__freertos_irq_stack_top+0xfe9bb3>
    2734:	00062683          	lw	a3,0(a2)
    2738:	00400713          	li	a4,4
    273c:	0ff6f793          	zext.b	a5,a3
    2740:	00a7c7b3          	xor	a5,a5,a0
    2744:	fff70713          	addi	a4,a4,-1
    2748:	0086d693          	srli	a3,a3,0x8
    274c:	02b78533          	mul	a0,a5,a1
    2750:	fe0716e3          	bnez	a4,273c <game_hash.constprop.0+0x3b0>
    2754:	00e64783          	lbu	a5,14(a2)
    2758:	02060613          	addi	a2,a2,32
    275c:	00a7c7b3          	xor	a5,a5,a0
    2760:	02678533          	mul	a0,a5,t1
    2764:	fd1618e3          	bne	a2,a7,2734 <game_hash.constprop.0+0x3a8>
    2768:	040e8663          	beqz	t4,27b4 <game_hash.constprop.0+0x428>
    276c:	000118b7          	lui	a7,0x11
    2770:	011808b3          	add	a7,a6,a7
    2774:	001e9e93          	slli	t4,t4,0x1
    2778:	000145b7          	lui	a1,0x14
    277c:	01000637          	lui	a2,0x1000
    2780:	59058593          	addi	a1,a1,1424 # 14590 <game_scene.c.9f133d74+0xe074>
    2784:	01d888b3          	add	a7,a7,t4
    2788:	19360613          	addi	a2,a2,403 # 1000193 <__freertos_irq_stack_top+0xfe9bb3>
    278c:	0005d683          	lhu	a3,0(a1)
    2790:	00400713          	li	a4,4
    2794:	0ff6f793          	zext.b	a5,a3
    2798:	00a7c7b3          	xor	a5,a5,a0
    279c:	fff70713          	addi	a4,a4,-1
    27a0:	02c78533          	mul	a0,a5,a2
    27a4:	0086d693          	srli	a3,a3,0x8
    27a8:	fe0716e3          	bnez	a4,2794 <game_hash.constprop.0+0x408>
    27ac:	00258593          	addi	a1,a1,2
    27b0:	fd159ee3          	bne	a1,a7,278c <game_hash.constprop.0+0x400>
    27b4:	180e0463          	beqz	t3,293c <game_hash.constprop.0+0x5b0>
    27b8:	000108b7          	lui	a7,0x10
    27bc:	011808b3          	add	a7,a6,a7
    27c0:	001e1e13          	slli	t3,t3,0x1
    27c4:	000135b7          	lui	a1,0x13
    27c8:	010007b7          	lui	a5,0x1000
    27cc:	502c4637          	lui	a2,0x502c4
    27d0:	59058593          	addi	a1,a1,1424 # 13590 <game_scene.c.9f133d74+0xd074>
    27d4:	01c888b3          	add	a7,a7,t3
    27d8:	19378793          	addi	a5,a5,403 # 1000193 <__freertos_irq_stack_top+0xfe9bb3>
    27dc:	f1160613          	addi	a2,a2,-239 # 502c3f11 <__freertos_irq_stack_top+0x502ad931>
    27e0:	0005d703          	lhu	a4,0(a1)
    27e4:	00400e13          	li	t3,4
    27e8:	00070313          	mv	t1,a4
    27ec:	0ff37693          	zext.b	a3,t1
    27f0:	00a6c6b3          	xor	a3,a3,a0
    27f4:	fffe0e13          	addi	t3,t3,-1
    27f8:	02f68533          	mul	a0,a3,a5
    27fc:	00835313          	srli	t1,t1,0x8
    2800:	fe0e16e3          	bnez	t3,27ec <game_hash.constprop.0+0x460>
    2804:	00571713          	slli	a4,a4,0x5
    2808:	00e806b3          	add	a3,a6,a4
    280c:	0006ae03          	lw	t3,0(a3)
    2810:	00400313          	li	t1,4
    2814:	0ffe7693          	zext.b	a3,t3
    2818:	00a6c6b3          	xor	a3,a3,a0
    281c:	fff30313          	addi	t1,t1,-1
    2820:	02f68533          	mul	a0,a3,a5
    2824:	008e5e13          	srli	t3,t3,0x8
    2828:	fe0316e3          	bnez	t1,2814 <game_hash.constprop.0+0x488>
    282c:	00e806b3          	add	a3,a6,a4
    2830:	0046ae03          	lw	t3,4(a3)
    2834:	00400313          	li	t1,4
    2838:	0ffe7693          	zext.b	a3,t3
    283c:	00a6c6b3          	xor	a3,a3,a0
    2840:	fff30313          	addi	t1,t1,-1
    2844:	008e5e13          	srli	t3,t3,0x8
    2848:	02f68533          	mul	a0,a3,a5
    284c:	fe0316e3          	bnez	t1,2838 <game_hash.constprop.0+0x4ac>
    2850:	00e806b3          	add	a3,a6,a4
    2854:	0086ae03          	lw	t3,8(a3)
    2858:	00400313          	li	t1,4
    285c:	0ffe7693          	zext.b	a3,t3
    2860:	00a6c6b3          	xor	a3,a3,a0
    2864:	fff30313          	addi	t1,t1,-1
    2868:	008e5e13          	srli	t3,t3,0x8
    286c:	02f68533          	mul	a0,a3,a5
    2870:	fe0316e3          	bnez	t1,285c <game_hash.constprop.0+0x4d0>
    2874:	00e806b3          	add	a3,a6,a4
    2878:	00c6ae03          	lw	t3,12(a3)
    287c:	00400313          	li	t1,4
    2880:	0ffe7693          	zext.b	a3,t3
    2884:	00a6c6b3          	xor	a3,a3,a0
    2888:	fff30313          	addi	t1,t1,-1
    288c:	008e5e13          	srli	t3,t3,0x8
    2890:	02f68533          	mul	a0,a3,a5
    2894:	fe0316e3          	bnez	t1,2880 <game_hash.constprop.0+0x4f4>
    2898:	00e806b3          	add	a3,a6,a4
    289c:	0146de03          	lhu	t3,20(a3)
    28a0:	00400313          	li	t1,4
    28a4:	0ffe7693          	zext.b	a3,t3
    28a8:	00a6c6b3          	xor	a3,a3,a0
    28ac:	fff30313          	addi	t1,t1,-1
    28b0:	008e5e13          	srli	t3,t3,0x8
    28b4:	02f68533          	mul	a0,a3,a5
    28b8:	fe0316e3          	bnez	t1,28a4 <game_hash.constprop.0+0x518>
    28bc:	00e806b3          	add	a3,a6,a4
    28c0:	0166de03          	lhu	t3,22(a3)
    28c4:	00400313          	li	t1,4
    28c8:	0ffe7693          	zext.b	a3,t3
    28cc:	00a6c6b3          	xor	a3,a3,a0
    28d0:	fff30313          	addi	t1,t1,-1
    28d4:	008e5e13          	srli	t3,t3,0x8
    28d8:	02f68533          	mul	a0,a3,a5
    28dc:	fe0316e3          	bnez	t1,28c8 <game_hash.constprop.0+0x53c>
    28e0:	00e80333          	add	t1,a6,a4
    28e4:	01a34683          	lbu	a3,26(t1)
    28e8:	01b34e83          	lbu	t4,27(t1)
    28ec:	01c34e03          	lbu	t3,28(t1)
    28f0:	00a6c733          	xor	a4,a3,a0
    28f4:	01d34503          	lbu	a0,29(t1)
    28f8:	01835303          	lhu	t1,24(t1)
    28fc:	00400693          	li	a3,4
    2900:	02c70733          	mul	a4,a4,a2
    2904:	01d74733          	xor	a4,a4,t4
    2908:	02c70733          	mul	a4,a4,a2
    290c:	01c74733          	xor	a4,a4,t3
    2910:	02c70733          	mul	a4,a4,a2
    2914:	00a74733          	xor	a4,a4,a0
    2918:	02c70533          	mul	a0,a4,a2
    291c:	0ff37713          	zext.b	a4,t1
    2920:	00a74733          	xor	a4,a4,a0
    2924:	fff68693          	addi	a3,a3,-1
    2928:	00835313          	srli	t1,t1,0x8
    292c:	02f70533          	mul	a0,a4,a5
    2930:	fe0696e3          	bnez	a3,291c <game_hash.constprop.0+0x590>
    2934:	00258593          	addi	a1,a1,2
    2938:	eb1594e3          	bne	a1,a7,27e0 <game_hash.constprop.0+0x454>
    293c:	00008067          	ret

00002940 <build>:
    2940:	f8b0c737          	lui	a4,0xf8b0c
    2944:	ff872783          	lw	a5,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af5a18>
    2948:	01052383          	lw	t2,16(a0)
    294c:	f9010113          	addi	sp,sp,-112
    2950:	06112623          	sw	ra,108(sp)
    2954:	06812423          	sw	s0,104(sp)
    2958:	06912223          	sw	s1,100(sp)
    295c:	07212023          	sw	s2,96(sp)
    2960:	05312e23          	sw	s3,92(sp)
    2964:	05412c23          	sw	s4,88(sp)
    2968:	05512a23          	sw	s5,84(sp)
    296c:	05612823          	sw	s6,80(sp)
    2970:	05712623          	sw	s7,76(sp)
    2974:	05812423          	sw	s8,72(sp)
    2978:	05912223          	sw	s9,68(sp)
    297c:	05a12023          	sw	s10,64(sp)
    2980:	03b12e23          	sw	s11,60(sp)
    2984:	00f12823          	sw	a5,16(sp)
    2988:	01852803          	lw	a6,24(a0)
    298c:	160384e3          	beqz	t2,32f4 <build+0x9b4>
    2990:	160802e3          	beqz	a6,32f4 <build+0x9b4>
    2994:	00050e13          	mv	t3,a0
    2998:	00003537          	lui	a0,0x3
    299c:	59050513          	addi	a0,a0,1424 # 3590 <game>
    29a0:	00012337          	lui	t1,0x12
    29a4:	00650333          	add	t1,a0,t1
    29a8:	00068d93          	mv	s11,a3
    29ac:	03435683          	lhu	a3,52(t1) # 12034 <game_scene.c.9f133d74+0xbb18>
    29b0:	000017b7          	lui	a5,0x1
    29b4:	83078793          	addi	a5,a5,-2000 # 830 <CUSTOM2+0x7d5>
    29b8:	02068893          	addi	a7,a3,32
    29bc:	1317ece3          	bltu	a5,a7,32f4 <build+0x9b4>
    29c0:	03c35783          	lhu	a5,60(t1)
    29c4:	6e078c63          	beqz	a5,30bc <build+0x77c>
    29c8:	004007b7          	lui	a5,0x400
    29cc:	1c078793          	addi	a5,a5,448 # 4001c0 <__freertos_irq_stack_top+0x3e9be0>
    29d0:	00482883          	lw	a7,4(a6)
    29d4:	00f82023          	sw	a5,0(a6)
    29d8:	00ff07b7          	lui	a5,0xff0
    29dc:	00178793          	addi	a5,a5,1 # ff0001 <__freertos_irq_stack_top+0xfd9a21>
    29e0:	00882703          	lw	a4,8(a6)
    29e4:	00c82683          	lw	a3,12(a6)
    29e8:	00f88463          	beq	a7,a5,29f0 <build+0xb0>
    29ec:	00f82223          	sw	a5,4(a6)
    29f0:	00070463          	beqz	a4,29f8 <build+0xb8>
    29f4:	00082423          	sw	zero,8(a6)
    29f8:	ff000737          	lui	a4,0xff000
    29fc:	00170713          	addi	a4,a4,1 # ff000001 <__freertos_irq_stack_top+0xfefe9a21>
    2a00:	01080793          	addi	a5,a6,16
    2a04:	00e68463          	beq	a3,a4,2a0c <build+0xcc>
    2a08:	00e82623          	sw	a4,12(a6)
    2a0c:	03435683          	lhu	a3,52(t1)
    2a10:	00200713          	li	a4,2
    2a14:	00100293          	li	t0,1
    2a18:	10068663          	beqz	a3,2b24 <build+0x1e4>
    2a1c:	00013eb7          	lui	t4,0x13
    2a20:	00010937          	lui	s2,0x10
    2a24:	590e8e93          	addi	t4,t4,1424 # 13590 <game_scene.c.9f133d74+0xd074>
    2a28:	00000f13          	li	t5,0
    2a2c:	00100413          	li	s0,1
    2a30:	3bf00493          	li	s1,959
    2a34:	2cf00993          	li	s3,719
    2a38:	00ff0a37          	lui	s4,0xff0
    2a3c:	fff90913          	addi	s2,s2,-1 # ffff <game_scene.c.9f133d74+0x9ae3>
    2a40:	000edf83          	lhu	t6,0(t4)
    2a44:	005f9693          	slli	a3,t6,0x5
    2a48:	00d507b3          	add	a5,a0,a3
    2a4c:	01a7c703          	lbu	a4,26(a5)
    2a50:	78870e63          	beq	a4,s0,31ec <build+0x8ac>
    2a54:	01b7c883          	lbu	a7,27(a5)
    2a58:	00288893          	addi	a7,a7,2 # 10002 <game_scene.c.9f133d74+0x9ae6>
    2a5c:	00589b13          	slli	s6,a7,0x5
    2a60:	00d507b3          	add	a5,a0,a3
    2a64:	0007a783          	lw	a5,0(a5)
    2a68:	7607ca63          	bltz	a5,31dc <build+0x89c>
    2a6c:	4087d793          	srai	a5,a5,0x8
    2a70:	01638b33          	add	s6,t2,s6
    2a74:	008b5a83          	lhu	s5,8(s6)
    2a78:	00d50733          	add	a4,a0,a3
    2a7c:	00472703          	lw	a4,4(a4)
    2a80:	001adb93          	srli	s7,s5,0x1
    2a84:	417787b3          	sub	a5,a5,s7
    2a88:	74074263          	bltz	a4,31cc <build+0x88c>
    2a8c:	40875713          	srai	a4,a4,0x8
    2a90:	00fa8ab3          	add	s5,s5,a5
    2a94:	07505a63          	blez	s5,2b08 <build+0x1c8>
    2a98:	00ab5a83          	lhu	s5,10(s6)
    2a9c:	001adb13          	srli	s6,s5,0x1
    2aa0:	41670733          	sub	a4,a4,s6
    2aa4:	00ea8ab3          	add	s5,s5,a4
    2aa8:	07505063          	blez	s5,2b08 <build+0x1c8>
    2aac:	04f4ce63          	blt	s1,a5,2b08 <build+0x1c8>
    2ab0:	04e9cc63          	blt	s3,a4,2b08 <build+0x1c8>
    2ab4:	00429a93          	slli	s5,t0,0x4
    2ab8:	00d506b3          	add	a3,a0,a3
    2abc:	01580ab3          	add	s5,a6,s5
    2ac0:	0106a683          	lw	a3,16(a3)
    2ac4:	01071713          	slli	a4,a4,0x10
    2ac8:	0127f7b3          	and	a5,a5,s2
    2acc:	004aab03          	lw	s6,4(s5)
    2ad0:	00e7e7b3          	or	a5,a5,a4
    2ad4:	00faa023          	sw	a5,0(s5)
    2ad8:	00b69713          	slli	a4,a3,0xb
    2adc:	0148e8b3          	or	a7,a7,s4
    2ae0:	008aab83          	lw	s7,8(s5)
    2ae4:	00caa683          	lw	a3,12(s5)
    2ae8:	01f767b3          	or	a5,a4,t6
    2aec:	01688463          	beq	a7,s6,2af4 <build+0x1b4>
    2af0:	011aa223          	sw	a7,4(s5)
    2af4:	005b8463          	beq	s7,t0,2afc <build+0x1bc>
    2af8:	005aa423          	sw	t0,8(s5)
    2afc:	00d78463          	beq	a5,a3,2b04 <build+0x1c4>
    2b00:	00faa623          	sw	a5,12(s5)
    2b04:	00128293          	addi	t0,t0,1
    2b08:	03435783          	lhu	a5,52(t1)
    2b0c:	001f0f13          	addi	t5,t5,1
    2b10:	002e8e93          	addi	t4,t4,2
    2b14:	f2ff66e3          	bltu	t5,a5,2a40 <build+0x100>
    2b18:	00429793          	slli	a5,t0,0x4
    2b1c:	00f807b3          	add	a5,a6,a5
    2b20:	00128713          	addi	a4,t0,1
    2b24:	04334683          	lbu	a3,67(t1)
    2b28:	08069a63          	bnez	a3,2bbc <build+0x27c>
    2b2c:	04634683          	lbu	a3,70(t1)
    2b30:	00069663          	bnez	a3,2b3c <build+0x1fc>
    2b34:	03835683          	lhu	a3,56(t1)
    2b38:	78069863          	bnez	a3,32c8 <build+0x988>
    2b3c:	02c32683          	lw	a3,44(t1)
    2b40:	4086d513          	srai	a0,a3,0x8
    2b44:	0006d863          	bgez	a3,2b54 <build+0x214>
    2b48:	fff6c693          	not	a3,a3
    2b4c:	0086d693          	srli	a3,a3,0x8
    2b50:	fff6c513          	not	a0,a3
    2b54:	03032683          	lw	a3,48(t1)
    2b58:	ff050513          	addi	a0,a0,-16
    2b5c:	7806c463          	bltz	a3,32e4 <build+0x9a4>
    2b60:	4086d693          	srai	a3,a3,0x8
    2b64:	ff068693          	addi	a3,a3,-16
    2b68:	01051513          	slli	a0,a0,0x10
    2b6c:	01055513          	srli	a0,a0,0x10
    2b70:	01069693          	slli	a3,a3,0x10
    2b74:	0047ae83          	lw	t4,4(a5)
    2b78:	00a6e6b3          	or	a3,a3,a0
    2b7c:	00d7a023          	sw	a3,0(a5)
    2b80:	00ff06b7          	lui	a3,0xff0
    2b84:	0087a883          	lw	a7,8(a5)
    2b88:	00c7a503          	lw	a0,12(a5)
    2b8c:	00de8463          	beq	t4,a3,2b94 <build+0x254>
    2b90:	00d7a223          	sw	a3,4(a5)
    2b94:	00588463          	beq	a7,t0,2b9c <build+0x25c>
    2b98:	0057a423          	sw	t0,8(a5)
    2b9c:	ff0006b7          	lui	a3,0xff000
    2ba0:	00268693          	addi	a3,a3,2 # ff000002 <__freertos_irq_stack_top+0xfefe9a22>
    2ba4:	00d50463          	beq	a0,a3,2bac <build+0x26c>
    2ba8:	00d7a623          	sw	a3,12(a5)
    2bac:	00471793          	slli	a5,a4,0x4
    2bb0:	00070293          	mv	t0,a4
    2bb4:	00f807b3          	add	a5,a6,a5
    2bb8:	00170713          	addi	a4,a4,1
    2bbc:	3c000693          	li	a3,960
    2bc0:	0047ae83          	lw	t4,4(a5)
    2bc4:	00d7a023          	sw	a3,0(a5)
    2bc8:	00ff06b7          	lui	a3,0xff0
    2bcc:	01568693          	addi	a3,a3,21 # ff0015 <__freertos_irq_stack_top+0xfd9a35>
    2bd0:	0087a883          	lw	a7,8(a5)
    2bd4:	00c7a503          	lw	a0,12(a5)
    2bd8:	00de8463          	beq	t4,a3,2be0 <build+0x2a0>
    2bdc:	00d7a223          	sw	a3,4(a5)
    2be0:	01128463          	beq	t0,a7,2be8 <build+0x2a8>
    2be4:	0057a423          	sw	t0,8(a5)
    2be8:	ff0006b7          	lui	a3,0xff000
    2bec:	00368693          	addi	a3,a3,3 # ff000003 <__freertos_irq_stack_top+0xfefe9a23>
    2bf0:	00d50463          	beq	a0,a3,2bf8 <build+0x2b8>
    2bf4:	00d7a623          	sw	a3,12(a5)
    2bf8:	04034783          	lbu	a5,64(t1)
    2bfc:	06078a63          	beqz	a5,2c70 <build+0x330>
    2c00:	00471793          	slli	a5,a4,0x4
    2c04:	ff0006b7          	lui	a3,0xff000
    2c08:	00ff0fb7          	lui	t6,0xff0
    2c0c:	010002b7          	lui	t0,0x1000
    2c10:	010787b3          	add	a5,a5,a6
    2c14:	01068693          	addi	a3,a3,16 # ff000010 <__freertos_irq_stack_top+0xfefe9a30>
    2c18:	3e800513          	li	a0,1000
    2c1c:	002803b7          	lui	t2,0x280
    2c20:	007f8f93          	addi	t6,t6,7 # ff0007 <__freertos_irq_stack_top+0xfd9a27>
    2c24:	ff128293          	addi	t0,t0,-15 # fffff1 <__freertos_irq_stack_top+0xfe9a11>
    2c28:	0047af03          	lw	t5,4(a5)
    2c2c:	007568b3          	or	a7,a0,t2
    2c30:	0117a023          	sw	a7,0(a5)
    2c34:	0087ae83          	lw	t4,8(a5)
    2c38:	00c7a883          	lw	a7,12(a5)
    2c3c:	01ff0463          	beq	t5,t6,2c44 <build+0x304>
    2c40:	01f7a223          	sw	t6,4(a5)
    2c44:	01d70463          	beq	a4,t4,2c4c <build+0x30c>
    2c48:	00e7a423          	sw	a4,8(a5)
    2c4c:	00d88463          	beq	a7,a3,2c54 <build+0x314>
    2c50:	00d7a623          	sw	a3,12(a5)
    2c54:	04034e83          	lbu	t4,64(t1)
    2c58:	005688b3          	add	a7,a3,t0
    2c5c:	00170713          	addi	a4,a4,1
    2c60:	01078793          	addi	a5,a5,16
    2c64:	01850513          	addi	a0,a0,24
    2c68:	00168693          	addi	a3,a3,1
    2c6c:	fbd8eee3          	bltu	a7,t4,2c28 <build+0x2e8>
    2c70:	04134783          	lbu	a5,65(t1)
    2c74:	06078a63          	beqz	a5,2ce8 <build+0x3a8>
    2c78:	00471793          	slli	a5,a4,0x4
    2c7c:	ff0006b7          	lui	a3,0xff000
    2c80:	00ff0fb7          	lui	t6,0xff0
    2c84:	010002b7          	lui	t0,0x1000
    2c88:	010787b3          	add	a5,a5,a6
    2c8c:	02068693          	addi	a3,a3,32 # ff000020 <__freertos_irq_stack_top+0xfefe9a40>
    2c90:	3e800513          	li	a0,1000
    2c94:	005003b7          	lui	t2,0x500
    2c98:	008f8f93          	addi	t6,t6,8 # ff0008 <__freertos_irq_stack_top+0xfd9a28>
    2c9c:	fe128293          	addi	t0,t0,-31 # ffffe1 <__freertos_irq_stack_top+0xfe9a01>
    2ca0:	0047af03          	lw	t5,4(a5)
    2ca4:	007568b3          	or	a7,a0,t2
    2ca8:	0117a023          	sw	a7,0(a5)
    2cac:	0087ae83          	lw	t4,8(a5)
    2cb0:	00c7a883          	lw	a7,12(a5)
    2cb4:	01ff0463          	beq	t5,t6,2cbc <build+0x37c>
    2cb8:	01f7a223          	sw	t6,4(a5)
    2cbc:	00ee8463          	beq	t4,a4,2cc4 <build+0x384>
    2cc0:	00e7a423          	sw	a4,8(a5)
    2cc4:	00d88463          	beq	a7,a3,2ccc <build+0x38c>
    2cc8:	00d7a623          	sw	a3,12(a5)
    2ccc:	04134e83          	lbu	t4,65(t1)
    2cd0:	005688b3          	add	a7,a3,t0
    2cd4:	00170713          	addi	a4,a4,1
    2cd8:	01078793          	addi	a5,a5,16
    2cdc:	01850513          	addi	a0,a0,24
    2ce0:	00168693          	addi	a3,a3,1
    2ce4:	fbd8eee3          	bltu	a7,t4,2ca0 <build+0x360>
    2ce8:	03c35683          	lhu	a3,60(t1)
    2cec:	01832503          	lw	a0,24(t1)
    2cf0:	01432883          	lw	a7,20(t1)
    2cf4:	000f4a37          	lui	s4,0xf4
    2cf8:	ff0009b7          	lui	s3,0xff000
    2cfc:	00471793          	slli	a5,a4,0x4
    2d00:	02d12623          	sw	a3,44(sp)
    2d04:	03098993          	addi	s3,s3,48 # ff000030 <__freertos_irq_stack_top+0xfefe9a50>
    2d08:	240a0693          	addi	a3,s4,576 # f4240 <__freertos_irq_stack_top+0xddc60>
    2d0c:	00010fb7          	lui	t6,0x10
    2d10:	02a12423          	sw	a0,40(sp)
    2d14:	00f804b3          	add	s1,a6,a5
    2d18:	00f12e23          	sw	a5,28(sp)
    2d1c:	03112223          	sw	a7,36(sp)
    2d20:	02410913          	addi	s2,sp,36
    2d24:	00070e93          	mv	t4,a4
    2d28:	00880f37          	lui	t5,0x880
    2d2c:	00d12623          	sw	a3,12(sp)
    2d30:	40e989b3          	sub	s3,s3,a4
    2d34:	00018bb7          	lui	s7,0x18
    2d38:	ffff8f93          	addi	t6,t6,-1 # ffff <game_scene.c.9f133d74+0x9ae3>
    2d3c:	00ff0437          	lui	s0,0xff0
    2d40:	00a00513          	li	a0,10
    2d44:	44800393          	li	t2,1096
    2d48:	00280b37          	lui	s6,0x280
    2d4c:	01000ab7          	lui	s5,0x1000
    2d50:	01012a23          	sw	a6,20(sp)
    2d54:	00e12c23          	sw	a4,24(sp)
    2d58:	000e0793          	mv	a5,t3
    2d5c:	00092283          	lw	t0,0(s2)
    2d60:	00c12703          	lw	a4,12(sp)
    2d64:	01d98e33          	add	t3,s3,t4
    2d68:	000e8893          	mv	a7,t4
    2d6c:	02e2f2b3          	remu	t0,t0,a4
    2d70:	3e800693          	li	a3,1000
    2d74:	6a0b8813          	addi	a6,s7,1696 # 186a0 <__freertos_irq_stack_top+0x20c0>
    2d78:	c1848d13          	addi	s10,s1,-1000
    2d7c:	01d12423          	sw	t4,8(sp)
    2d80:	00dd0eb3          	add	t4,s10,a3
    2d84:	00df6733          	or	a4,t5,a3
    2d88:	00eea023          	sw	a4,0(t4)
    2d8c:	004eaa03          	lw	s4,4(t4)
    2d90:	008eac83          	lw	s9,8(t4)
    2d94:	00ceac03          	lw	s8,12(t4)
    2d98:	0302d733          	divu	a4,t0,a6
    2d9c:	00970713          	addi	a4,a4,9
    2da0:	01f77733          	and	a4,a4,t6
    2da4:	00876733          	or	a4,a4,s0
    2da8:	01470463          	beq	a4,s4,2db0 <build+0x470>
    2dac:	00eea223          	sw	a4,4(t4)
    2db0:	011c8463          	beq	s9,a7,2db8 <build+0x478>
    2db4:	011ea423          	sw	a7,8(t4)
    2db8:	01cc0463          	beq	s8,t3,2dc0 <build+0x480>
    2dbc:	01cea623          	sw	t3,12(t4)
    2dc0:	01068693          	addi	a3,a3,16
    2dc4:	0302f2b3          	remu	t0,t0,a6
    2dc8:	00188893          	addi	a7,a7,1
    2dcc:	001e0e13          	addi	t3,t3,1
    2dd0:	02a85833          	divu	a6,a6,a0
    2dd4:	fa7696e3          	bne	a3,t2,2d80 <build+0x440>
    2dd8:	00812e83          	lw	t4,8(sp)
    2ddc:	016f0f33          	add	t5,t5,s6
    2de0:	00490913          	addi	s2,s2,4
    2de4:	006e8e93          	addi	t4,t4,6
    2de8:	06048493          	addi	s1,s1,96
    2dec:	f75f18e3          	bne	t5,s5,2d5c <build+0x41c>
    2df0:	01812703          	lw	a4,24(sp)
    2df4:	04234683          	lbu	a3,66(t1)
    2df8:	00078e13          	mv	t3,a5
    2dfc:	01412803          	lw	a6,20(sp)
    2e00:	01c12783          	lw	a5,28(sp)
    2e04:	01270493          	addi	s1,a4,18
    2e08:	40069a63          	bnez	a3,321c <build+0x8dc>
    2e0c:	04334503          	lbu	a0,67(t1)
    2e10:	00100693          	li	a3,1
    2e14:	4cd50263          	beq	a0,a3,32d8 <build+0x998>
    2e18:	00449793          	slli	a5,s1,0x4
    2e1c:	00f80833          	add	a6,a6,a5
    2e20:	014007b7          	lui	a5,0x1400
    2e24:	3e878793          	addi	a5,a5,1000 # 14003e8 <__freertos_irq_stack_top+0x13e9e08>
    2e28:	00482503          	lw	a0,4(a6)
    2e2c:	00f82023          	sw	a5,0(a6)
    2e30:	00ff07b7          	lui	a5,0xff0
    2e34:	01678793          	addi	a5,a5,22 # ff0016 <__freertos_irq_stack_top+0xfd9a36>
    2e38:	00882683          	lw	a3,8(a6)
    2e3c:	00c82703          	lw	a4,12(a6)
    2e40:	00f50463          	beq	a0,a5,2e48 <build+0x508>
    2e44:	00f82223          	sw	a5,4(a6)
    2e48:	00d48463          	beq	s1,a3,2e50 <build+0x510>
    2e4c:	00982423          	sw	s1,8(a6)
    2e50:	ff0007b7          	lui	a5,0xff000
    2e54:	06178793          	addi	a5,a5,97 # ff000061 <__freertos_irq_stack_top+0xfefe9a81>
    2e58:	00f70463          	beq	a4,a5,2e60 <build+0x520>
    2e5c:	00f82623          	sw	a5,12(a6)
    2e60:	f8b0c7b7          	lui	a5,0xf8b0c
    2e64:	ff87ad03          	lw	s10,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af5a18>
    2e68:	00148813          	addi	a6,s1,1
    2e6c:	48084663          	bltz	a6,32f8 <build+0x9b8>
    2e70:	018e2f83          	lw	t6,24(t3)
    2e74:	010e2e23          	sw	a6,28(t3)
    2e78:	020e2423          	sw	zero,40(t3)
    2e7c:	010e2983          	lw	s3,16(t3)
    2e80:	020e2b03          	lw	s6,32(t3)
    2e84:	024e2783          	lw	a5,36(t3)
    2e88:	000f8693          	mv	a3,t6
    2e8c:	38080063          	beqz	a6,320c <build+0x8cc>
    2e90:	22098263          	beqz	s3,30b4 <build+0x774>
    2e94:	220f8063          	beqz	t6,30b4 <build+0x774>
    2e98:	200b0e63          	beqz	s6,30b4 <build+0x774>
    2e9c:	20058c63          	beqz	a1,30b4 <build+0x774>
    2ea0:	20078a63          	beqz	a5,30b4 <build+0x774>
    2ea4:	00001737          	lui	a4,0x1
    2ea8:	83070713          	addi	a4,a4,-2000 # 830 <CUSTOM2+0x7d5>
    2eac:	21076463          	bltu	a4,a6,30b4 <build+0x774>
    2eb0:	3c058413          	addi	s0,a1,960
    2eb4:	00058713          	mv	a4,a1
    2eb8:	00072023          	sw	zero,0(a4)
    2ebc:	00470713          	addi	a4,a4,4
    2ec0:	fee41ce3          	bne	s0,a4,2eb8 <build+0x578>
    2ec4:	22080663          	beqz	a6,30f0 <build+0x7b0>
    2ec8:	00f12c23          	sw	a5,24(sp)
    2ecc:	0046d783          	lhu	a5,4(a3)
    2ed0:	01900a13          	li	s4,25
    2ed4:	01a12423          	sw	s10,8(sp)
    2ed8:	01012623          	sw	a6,12(sp)
    2edc:	00812a23          	sw	s0,20(sp)
    2ee0:	00040f13          	mv	t5,s0
    2ee4:	00000913          	li	s2,0
    2ee8:	00000893          	li	a7,0
    2eec:	00000293          	li	t0,0
    2ef0:	00100393          	li	t2,1
    2ef4:	00300a93          	li	s5,3
    2ef8:	50000b93          	li	s7,1280
    2efc:	2d000c93          	li	s9,720
    2f00:	fff00c13          	li	s8,-1
    2f04:	1afa6863          	bltu	s4,a5,30b4 <build+0x774>
    2f08:	0076c403          	lbu	s0,7(a3)
    2f0c:	1a83e463          	bltu	t2,s0,30b4 <build+0x774>
    2f10:	00579793          	slli	a5,a5,0x5
    2f14:	00f987b3          	add	a5,s3,a5
    2f18:	0087d503          	lhu	a0,8(a5)
    2f1c:	18050c63          	beqz	a0,30b4 <build+0x774>
    2f20:	00a7d703          	lhu	a4,10(a5)
    2f24:	18070863          	beqz	a4,30b4 <build+0x774>
    2f28:	00e7ce83          	lbu	t4,14(a5)
    2f2c:	19dae463          	bltu	s5,t4,30b4 <build+0x774>
    2f30:	0007a803          	lw	a6,0(a5)
    2f34:	07f87813          	andi	a6,a6,127
    2f38:	16081e63          	bnez	a6,30b4 <build+0x774>
    2f3c:	0047a803          	lw	a6,4(a5)
    2f40:	00f87313          	andi	t1,a6,15
    2f44:	16031863          	bnez	t1,30b4 <build+0x774>
    2f48:	00151313          	slli	t1,a0,0x1
    2f4c:	16686463          	bltu	a6,t1,30b4 <build+0x774>
    2f50:	0147a803          	lw	a6,20(a5)
    2f54:	16081063          	bnez	a6,30b4 <build+0x774>
    2f58:	0187a803          	lw	a6,24(a5)
    2f5c:	14081c63          	bnez	a6,30b4 <build+0x774>
    2f60:	01c7a803          	lw	a6,28(a5)
    2f64:	14081863          	bnez	a6,30b4 <build+0x774>
    2f68:	00069303          	lh	t1,0(a3)
    2f6c:	00269803          	lh	a6,2(a3)
    2f70:	fff34d13          	not	s10,t1
    2f74:	41fd5d13          	srai	s10,s10,0x1f
    2f78:	00650533          	add	a0,a0,t1
    2f7c:	01a37333          	and	t1,t1,s10
    2f80:	00abd463          	bge	s7,a0,2f88 <build+0x648>
    2f84:	50000513          	li	a0,1280
    2f88:	14a35263          	bge	t1,a0,30cc <build+0x78c>
    2f8c:	fff84d13          	not	s10,a6
    2f90:	41fd5d13          	srai	s10,s10,0x1f
    2f94:	01070733          	add	a4,a4,a6
    2f98:	01a87833          	and	a6,a6,s10
    2f9c:	00ecd463          	bge	s9,a4,2fa4 <build+0x664>
    2fa0:	2d000713          	li	a4,720
    2fa4:	12e85463          	bge	a6,a4,30cc <build+0x78c>
    2fa8:	24040863          	beqz	s0,31f8 <build+0x8b8>
    2fac:	0066c783          	lbu	a5,6(a3)
    2fb0:	002efe93          	andi	t4,t4,2
    2fb4:	000e8463          	beqz	t4,2fbc <build+0x67c>
    2fb8:	24078463          	beqz	a5,3200 <build+0x8c0>
    2fbc:	00685693          	srli	a3,a6,0x6
    2fc0:	00635313          	srli	t1,t1,0x6
    2fc4:	fff70793          	addi	a5,a4,-1
    2fc8:	fff50513          	addi	a0,a0,-1
    2fcc:	00655513          	srli	a0,a0,0x6
    2fd0:	0067d793          	srli	a5,a5,0x6
    2fd4:	40638eb3          	sub	t4,t2,t1
    2fd8:	40d38733          	sub	a4,t2,a3
    2fdc:	00ae8eb3          	add	t4,t4,a0
    2fe0:	00f70733          	add	a4,a4,a5
    2fe4:	02ee8833          	mul	a6,t4,a4
    2fe8:	01051d13          	slli	s10,a0,0x10
    2fec:	01079413          	slli	s0,a5,0x10
    2ff0:	006d6d33          	or	s10,s10,t1
    2ff4:	00d46433          	or	s0,s0,a3
    2ff8:	01af2023          	sw	s10,0(t5) # 880000 <__freertos_irq_stack_top+0x869a20>
    2ffc:	008f2223          	sw	s0,4(t5)
    3000:	02eeb733          	mulhu	a4,t4,a4
    3004:	01090833          	add	a6,s2,a6
    3008:	01283eb3          	sltu	t4,a6,s2
    300c:	00080913          	mv	s2,a6
    3010:	00e88733          	add	a4,a7,a4
    3014:	00ee88b3          	add	a7,t4,a4
    3018:	08089e63          	bnez	a7,30b4 <build+0x774>
    301c:	00008737          	lui	a4,0x8
    3020:	09076a63          	bltu	a4,a6,30b4 <build+0x774>
    3024:	06d7e263          	bltu	a5,a3,3088 <build+0x748>
    3028:	00269813          	slli	a6,a3,0x2
    302c:	00d80833          	add	a6,a6,a3
    3030:	00178793          	addi	a5,a5,1
    3034:	00281813          	slli	a6,a6,0x2
    3038:	01030733          	add	a4,t1,a6
    303c:	00279d13          	slli	s10,a5,0x2
    3040:	40650433          	sub	s0,a0,t1
    3044:	00271713          	slli	a4,a4,0x2
    3048:	00fd0d33          	add	s10,s10,a5
    304c:	00140413          	addi	s0,s0,1 # ff0001 <__freertos_irq_stack_top+0xfd9a21>
    3050:	00e58733          	add	a4,a1,a4
    3054:	002d1d13          	slli	s10,s10,0x2
    3058:	00241413          	slli	s0,s0,0x2
    305c:	00e40eb3          	add	t4,s0,a4
    3060:	00070793          	mv	a5,a4
    3064:	00656c63          	bltu	a0,t1,307c <build+0x73c>
    3068:	0007a683          	lw	a3,0(a5)
    306c:	00478793          	addi	a5,a5,4
    3070:	00168693          	addi	a3,a3,1
    3074:	fed7ae23          	sw	a3,-4(a5)
    3078:	fefe98e3          	bne	t4,a5,3068 <build+0x728>
    307c:	01480813          	addi	a6,a6,20
    3080:	05070713          	addi	a4,a4,80 # 8050 <game_scene.c.9f133d74+0x1b34>
    3084:	fd0d1ce3          	bne	s10,a6,305c <build+0x71c>
    3088:	00128793          	addi	a5,t0,1
    308c:	008f0f13          	addi	t5,t5,8
    3090:	010f8693          	addi	a3,t6,16
    3094:	04548663          	beq	s1,t0,30e0 <build+0x7a0>
    3098:	0086a503          	lw	a0,8(a3)
    309c:	008fa703          	lw	a4,8(t6)
    30a0:	00e56a63          	bltu	a0,a4,30b4 <build+0x774>
    30a4:	00078293          	mv	t0,a5
    30a8:	0046d783          	lhu	a5,4(a3)
    30ac:	00068f93          	mv	t6,a3
    30b0:	e4fa7ce3          	bgeu	s4,a5,2f08 <build+0x5c8>
    30b4:	00600513          	li	a0,6
    30b8:	810ff0ef          	jal	ra,20c8 <fail>
    30bc:	00080793          	mv	a5,a6
    30c0:	00100713          	li	a4,1
    30c4:	00000293          	li	t0,0
    30c8:	951ff06f          	j	2a18 <build+0xd8>
    30cc:	018f2023          	sw	s8,0(t5)
    30d0:	00128793          	addi	a5,t0,1
    30d4:	008f0f13          	addi	t5,t5,8
    30d8:	010f8693          	addi	a3,t6,16
    30dc:	fa549ee3          	bne	s1,t0,3098 <build+0x758>
    30e0:	00812d03          	lw	s10,8(sp)
    30e4:	00c12803          	lw	a6,12(sp)
    30e8:	01412403          	lw	s0,20(sp)
    30ec:	01812783          	lw	a5,24(sp)
    30f0:	00058693          	mv	a3,a1
    30f4:	00000713          	li	a4,0
    30f8:	00eb2023          	sw	a4,0(s6) # 280000 <__freertos_irq_stack_top+0x269a20>
    30fc:	0006a503          	lw	a0,0(a3)
    3100:	00468693          	addi	a3,a3,4
    3104:	008b0b13          	addi	s6,s6,8
    3108:	feab2e23          	sw	a0,-4(s6)
    310c:	fee6ae23          	sw	a4,-4(a3)
    3110:	00a70733          	add	a4,a4,a0
    3114:	fed412e3          	bne	s0,a3,30f8 <build+0x7b8>
    3118:	00000893          	li	a7,0
    311c:	14080863          	beqz	a6,326c <build+0x92c>
    3120:	00010fb7          	lui	t6,0x10
    3124:	fff00293          	li	t0,-1
    3128:	ffff8f93          	addi	t6,t6,-1 # ffff <game_scene.c.9f133d74+0x9ae3>
    312c:	00458393          	addi	t2,a1,4
    3130:	00042e83          	lw	t4,0(s0)
    3134:	085e8263          	beq	t4,t0,31b8 <build+0x878>
    3138:	00442683          	lw	a3,4(s0)
    313c:	01fef933          	and	s2,t4,t6
    3140:	010ede93          	srli	t4,t4,0x10
    3144:	01f6f5b3          	and	a1,a3,t6
    3148:	0106d693          	srli	a3,a3,0x10
    314c:	06b6e663          	bltu	a3,a1,31b8 <build+0x878>
    3150:	00259313          	slli	t1,a1,0x2
    3154:	00b30333          	add	t1,t1,a1
    3158:	00168693          	addi	a3,a3,1
    315c:	00231313          	slli	t1,t1,0x2
    3160:	006e8833          	add	a6,t4,t1
    3164:	00269993          	slli	s3,a3,0x2
    3168:	41d90f33          	sub	t5,s2,t4
    316c:	00281813          	slli	a6,a6,0x2
    3170:	00d989b3          	add	s3,s3,a3
    3174:	002f1f13          	slli	t5,t5,0x2
    3178:	00780833          	add	a6,a6,t2
    317c:	00299993          	slli	s3,s3,0x2
    3180:	ffcf0f13          	addi	t5,t5,-4
    3184:	010f05b3          	add	a1,t5,a6
    3188:	032ee263          	bltu	t4,s2,31ac <build+0x86c>
    318c:	0005a683          	lw	a3,0(a1)
    3190:	00458593          	addi	a1,a1,4
    3194:	00168513          	addi	a0,a3,1
    3198:	00269693          	slli	a3,a3,0x2
    319c:	fea5ae23          	sw	a0,-4(a1)
    31a0:	00d786b3          	add	a3,a5,a3
    31a4:	0116a023          	sw	a7,0(a3)
    31a8:	feb812e3          	bne	a6,a1,318c <build+0x84c>
    31ac:	01430313          	addi	t1,t1,20
    31b0:	05080813          	addi	a6,a6,80
    31b4:	fc6998e3          	bne	s3,t1,3184 <build+0x844>
    31b8:	00188693          	addi	a3,a7,1
    31bc:	00840413          	addi	s0,s0,8
    31c0:	0a988663          	beq	a7,s1,326c <build+0x92c>
    31c4:	00068893          	mv	a7,a3
    31c8:	f69ff06f          	j	3130 <build+0x7f0>
    31cc:	fff74713          	not	a4,a4
    31d0:	00875713          	srli	a4,a4,0x8
    31d4:	fff74713          	not	a4,a4
    31d8:	8b9ff06f          	j	2a90 <build+0x150>
    31dc:	fff7c793          	not	a5,a5
    31e0:	0087d793          	srli	a5,a5,0x8
    31e4:	fff7c793          	not	a5,a5
    31e8:	889ff06f          	j	2a70 <build+0x130>
    31ec:	0c000b13          	li	s6,192
    31f0:	00600893          	li	a7,6
    31f4:	86dff06f          	j	2a60 <build+0x120>
    31f8:	00f7c783          	lbu	a5,15(a5)
    31fc:	db5ff06f          	j	2fb0 <build+0x670>
    3200:	fff00793          	li	a5,-1
    3204:	00ff2023          	sw	a5,0(t5)
    3208:	e81ff06f          	j	3088 <build+0x748>
    320c:	ea0b04e3          	beqz	s6,30b4 <build+0x774>
    3210:	ea0582e3          	beqz	a1,30b4 <build+0x774>
    3214:	c8079ee3          	bnez	a5,2eb0 <build+0x570>
    3218:	e9dff06f          	j	30b4 <build+0x774>
    321c:	00ff06b7          	lui	a3,0xff0
    3220:	01368693          	addi	a3,a3,19 # ff0013 <__freertos_irq_stack_top+0xfd9a33>
    3224:	12078793          	addi	a5,a5,288
    3228:	00f807b3          	add	a5,a6,a5
    322c:	00280537          	lui	a0,0x280
    3230:	0047a303          	lw	t1,4(a5)
    3234:	44c50513          	addi	a0,a0,1100 # 28044c <__freertos_irq_stack_top+0x269e6c>
    3238:	00a7a023          	sw	a0,0(a5)
    323c:	0087a883          	lw	a7,8(a5)
    3240:	00c7a503          	lw	a0,12(a5)
    3244:	00668463          	beq	a3,t1,324c <build+0x90c>
    3248:	00d7a223          	sw	a3,4(a5)
    324c:	00988463          	beq	a7,s1,3254 <build+0x914>
    3250:	0097a423          	sw	s1,8(a5)
    3254:	ff0006b7          	lui	a3,0xff000
    3258:	06068693          	addi	a3,a3,96 # ff000060 <__freertos_irq_stack_top+0xfefe9a80>
    325c:	00d50463          	beq	a0,a3,3264 <build+0x924>
    3260:	00d7a623          	sw	a3,12(a5)
    3264:	01370493          	addi	s1,a4,19
    3268:	bb1ff06f          	j	2e18 <build+0x4d8>
    326c:	01012783          	lw	a5,16(sp)
    3270:	02ee2423          	sw	a4,40(t3)
    3274:	06c12083          	lw	ra,108(sp)
    3278:	40fd07b3          	sub	a5,s10,a5
    327c:	00f62023          	sw	a5,0(a2)
    3280:	f8b0c7b7          	lui	a5,0xf8b0c
    3284:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af5a18>
    3288:	06812403          	lw	s0,104(sp)
    328c:	06412483          	lw	s1,100(sp)
    3290:	41a787b3          	sub	a5,a5,s10
    3294:	00fda023          	sw	a5,0(s11)
    3298:	06012903          	lw	s2,96(sp)
    329c:	05c12983          	lw	s3,92(sp)
    32a0:	05812a03          	lw	s4,88(sp)
    32a4:	05412a83          	lw	s5,84(sp)
    32a8:	05012b03          	lw	s6,80(sp)
    32ac:	04c12b83          	lw	s7,76(sp)
    32b0:	04812c03          	lw	s8,72(sp)
    32b4:	04412c83          	lw	s9,68(sp)
    32b8:	04012d03          	lw	s10,64(sp)
    32bc:	03c12d83          	lw	s11,60(sp)
    32c0:	07010113          	addi	sp,sp,112
    32c4:	00008067          	ret
    32c8:	00c32683          	lw	a3,12(t1)
    32cc:	0046f693          	andi	a3,a3,4
    32d0:	8e0696e3          	bnez	a3,2bbc <build+0x27c>
    32d4:	869ff06f          	j	2b3c <build+0x1fc>
    32d8:	00ff06b7          	lui	a3,0xff0
    32dc:	01468693          	addi	a3,a3,20 # ff0014 <__freertos_irq_stack_top+0xfd9a34>
    32e0:	f45ff06f          	j	3224 <build+0x8e4>
    32e4:	fff6c693          	not	a3,a3
    32e8:	0086d693          	srli	a3,a3,0x8
    32ec:	fff6c693          	not	a3,a3
    32f0:	875ff06f          	j	2b64 <build+0x224>
    32f4:	ff872783          	lw	a5,-8(a4)
    32f8:	00500513          	li	a0,5
    32fc:	dcdfe0ef          	jal	ra,20c8 <fail>
