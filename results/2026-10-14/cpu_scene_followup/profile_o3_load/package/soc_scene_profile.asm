
C:\Users\jinch\OneDrive\Competition\FPGA\Engine\build\platform_software\soc_scene_profile\soc_scene_profile.elf:     file format elf32-littleriscv


Disassembly of section .init:

00001000 <_start>:
    1000:	00003197          	auipc	gp,0x3
    1004:	4e018193          	addi	gp,gp,1248 # 44e0 <__global_pointer$>

00001008 <init>:
    1008:	00016117          	auipc	sp,0x16
    100c:	e6810113          	addi	sp,sp,-408 # 16e70 <__freertos_irq_stack_top>
    1010:	00003517          	auipc	a0,0x3
    1014:	b3850513          	addi	a0,a0,-1224 # 3b48 <_data>
    1018:	00003597          	auipc	a1,0x3
    101c:	b3058593          	addi	a1,a1,-1232 # 3b48 <_data>
    1020:	82418613          	addi	a2,gp,-2012 # 3d04 <__bss_start>
    1024:	00c5fc63          	bgeu	a1,a2,103c <init+0x34>
    1028:	00052283          	lw	t0,0(a0)
    102c:	0055a023          	sw	t0,0(a1)
    1030:	00450513          	addi	a0,a0,4
    1034:	00458593          	addi	a1,a1,4
    1038:	fec5e8e3          	bltu	a1,a2,1028 <init+0x20>
    103c:	82418513          	addi	a0,gp,-2012 # 3d04 <__bss_start>
    1040:	00015597          	auipc	a1,0x15
    1044:	e3058593          	addi	a1,a1,-464 # 15e70 <_end>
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
    1064:	f1010113          	addi	sp,sp,-240
    1068:	f80107b7          	lui	a5,0xf8010
    106c:	0e112623          	sw	ra,236(sp)
    1070:	0e812423          	sw	s0,232(sp)
    1074:	0e912223          	sw	s1,228(sp)
    1078:	0f212023          	sw	s2,224(sp)
    107c:	0d312e23          	sw	s3,220(sp)
    1080:	0d412c23          	sw	s4,216(sp)
    1084:	0d512a23          	sw	s5,212(sp)
    1088:	0d612823          	sw	s6,208(sp)
    108c:	0d712623          	sw	s7,204(sp)
    1090:	0d812423          	sw	s8,200(sp)
    1094:	0d912223          	sw	s9,196(sp)
    1098:	0da12023          	sw	s10,192(sp)
    109c:	0bb12e23          	sw	s11,188(sp)
    10a0:	0ab00713          	li	a4,171
    10a4:	00e7a423          	sw	a4,8(a5) # f8010008 <__freertos_irq_stack_top+0xf7ff9198>
    10a8:	00700713          	li	a4,7
    10ac:	00e7a623          	sw	a4,12(a5)
    10b0:	00a03737          	lui	a4,0xa03
    10b4:	00a007b7          	lui	a5,0xa00
    10b8:	a2070713          	addi	a4,a4,-1504 # a02a20 <__freertos_irq_stack_top+0x9ebbb0>
    10bc:	0007a023          	sw	zero,0(a5) # a00000 <__freertos_irq_stack_top+0x9e9190>
    10c0:	00478793          	addi	a5,a5,4
    10c4:	fee79ce3          	bne	a5,a4,10bc <main+0x58>
    10c8:	50524737          	lui	a4,0x50524
    10cc:	00a007b7          	lui	a5,0xa00
    10d0:	63170713          	addi	a4,a4,1585 # 50524631 <__freertos_irq_stack_top+0x5050d7c1>
    10d4:	00e7a023          	sw	a4,0(a5) # a00000 <__freertos_irq_stack_top+0x9e9190>
    10d8:	00100713          	li	a4,1
    10dc:	00e7a223          	sw	a4,4(a5)
    10e0:	00e7a423          	sw	a4,8(a5)
    10e4:	09777737          	lui	a4,0x9777
    10e8:	46970713          	addi	a4,a4,1129 # 9777469 <__freertos_irq_stack_top+0x97605f9>
    10ec:	00e7a823          	sw	a4,16(a5)
    10f0:	00c00713          	li	a4,12
    10f4:	00e7aa23          	sw	a4,20(a5)
    10f8:	0c000713          	li	a4,192
    10fc:	00e7ae23          	sw	a4,28(a5)
    1100:	f81027b7          	lui	a5,0xf8102
    1104:	0007a683          	lw	a3,0(a5) # f8102000 <__freertos_irq_stack_top+0xf80eb190>
    1108:	504c4737          	lui	a4,0x504c4
    110c:	15470713          	addi	a4,a4,340 # 504c4154 <__freertos_irq_stack_top+0x504ad2e4>
    1110:	0ce69c63          	bne	a3,a4,11e8 <main+0x184>
    1114:	0047a603          	lw	a2,4(a5)
    1118:	000106b7          	lui	a3,0x10
    111c:	00168713          	addi	a4,a3,1 # 10001 <game_scene.c.f9c8488d+0x9cd9>
    1120:	0ce61463          	bne	a2,a4,11e8 <main+0x184>
    1124:	0487a603          	lw	a2,72(a5)
    1128:	00005737          	lui	a4,0x5
    112c:	0ae61e63          	bne	a2,a4,11e8 <main+0x184>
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
    1158:	fff68693          	addi	a3,a3,-1
    115c:	02d12a23          	sw	a3,52(sp)
    1160:	000046b7          	lui	a3,0x4
    1164:	bf068693          	addi	a3,a3,-1040 # 3bf0 <digits>
    1168:	00d12e23          	sw	a3,28(sp)
    116c:	000046b7          	lui	a3,0x4
    1170:	b4868693          	addi	a3,a3,-1208 # 3b48 <_data>
    1174:	02d12c23          	sw	a3,56(sp)
    1178:	000046b7          	lui	a3,0x4
    117c:	81018793          	addi	a5,gp,-2032 # 3cf0 <colors.0>
    1180:	b9c68693          	addi	a3,a3,-1124 # 3b9c <_data+0x54>
    1184:	ff700713          	li	a4,-9
    1188:	ffe00593          	li	a1,-2
    118c:	02f12023          	sw	a5,32(sp)
    1190:	02d12e23          	sw	a3,60(sp)
    1194:	008107b7          	lui	a5,0x810
    1198:	fea00613          	li	a2,-22
    119c:	00b12a23          	sw	a1,20(sp)
    11a0:	00000293          	li	t0,0
    11a4:	00000c13          	li	s8,0
    11a8:	00900d93          	li	s11,9
    11ac:	01400a93          	li	s5,20
    11b0:	00070693          	mv	a3,a4
    11b4:	020c0e63          	beqz	s8,11f0 <main+0x18c>
    11b8:	01300713          	li	a4,19
    11bc:	7eec0463          	beq	s8,a4,19a4 <main+0x940>
    11c0:	01400713          	li	a4,20
    11c4:	06ec06e3          	beq	s8,a4,1a30 <main+0x9cc>
    11c8:	00100713          	li	a4,1
    11cc:	04ec0ae3          	beq	s8,a4,1a20 <main+0x9bc>
    11d0:	00600713          	li	a4,6
    11d4:	7eec1063          	bne	s8,a4,19b4 <main+0x950>
    11d8:	ffd00813          	li	a6,-3
    11dc:	01800a13          	li	s4,24
    11e0:	00800093          	li	ra,8
    11e4:	0180006f          	j	11fc <main+0x198>
    11e8:	00100513          	li	a0,1
    11ec:	260010ef          	jal	ra,244c <fail>
    11f0:	ff700813          	li	a6,-9
    11f4:	02000a13          	li	s4,32
    11f8:	02000093          	li	ra,32
    11fc:	00109713          	slli	a4,ra,0x1
    1200:	00f70713          	addi	a4,a4,15 # 500f <scene.c.ce06e02f+0x369>
    1204:	ff077493          	andi	s1,a4,-16
    1208:	029a0533          	mul	a0,s4,s1
    120c:	0000c737          	lui	a4,0xc
    1210:	07f50513          	addi	a0,a0,127
    1214:	f8057513          	andi	a0,a0,-128
    1218:	005505b3          	add	a1,a0,t0
    121c:	58b762e3          	bltu	a4,a1,1fa0 <main+0xf3c>
    1220:	03412703          	lw	a4,52(sp)
    1224:	010a1893          	slli	a7,s4,0x10
    1228:	00800337          	lui	t1,0x800
    122c:	00e0f733          	and	a4,ra,a4
    1230:	01176733          	or	a4,a4,a7
    1234:	00e7a423          	sw	a4,8(a5) # 810008 <__freertos_irq_stack_top+0x7f9198>
    1238:	81f00713          	li	a4,-2017
    123c:	00e79623          	sh	a4,12(a5)
    1240:	f0100713          	li	a4,-255
    1244:	00628fb3          	add	t6,t0,t1
    1248:	00e79723          	sh	a4,14(a5)
    124c:	00100713          	li	a4,1
    1250:	00e7a823          	sw	a4,16(a5)
    1254:	01f7a023          	sw	t6,0(a5)
    1258:	0097a223          	sw	s1,4(a5)
    125c:	0007aa23          	sw	zero,20(a5)
    1260:	0007ac23          	sw	zero,24(a5)
    1264:	0007ae23          	sw	zero,28(a5)
    1268:	000f8713          	mv	a4,t6
    126c:	01f50533          	add	a0,a0,t6
    1270:	00072023          	sw	zero,0(a4) # c000 <game_scene.c.f9c8488d+0x5cd8>
    1274:	00470713          	addi	a4,a4,4
    1278:	fea71ce3          	bne	a4,a0,1270 <main+0x20c>
    127c:	01c12403          	lw	s0,28(sp)
    1280:	00361713          	slli	a4,a2,0x3
    1284:	00c70733          	add	a4,a4,a2
    1288:	002c1893          	slli	a7,s8,0x2
    128c:	00e40733          	add	a4,s0,a4
    1290:	00e12623          	sw	a4,12(sp)
    1294:	00088713          	mv	a4,a7
    1298:	03812883          	lw	a7,56(sp)
    129c:	00181313          	slli	t1,a6,0x1
    12a0:	00640d33          	add	s10,s0,t1
    12a4:	01170bb3          	add	s7,a4,a7
    12a8:	03c12883          	lw	a7,60(sp)
    12ac:	fff08393          	addi	t2,ra,-1
    12b0:	00008993          	mv	s3,ra
    12b4:	fe000293          	li	t0,-32
    12b8:	000d0093          	mv	ra,s10
    12bc:	ffc00f13          	li	t5,-4
    12c0:	ff800e93          	li	t4,-8
    12c4:	00000e13          	li	t3,0
    12c8:	00000513          	li	a0,0
    12cc:	01170cb3          	add	s9,a4,a7
    12d0:	02d12423          	sw	a3,40(sp)
    12d4:	02c12623          	sw	a2,44(sp)
    12d8:	000a0b13          	mv	s6,s4
    12dc:	02b12823          	sw	a1,48(sp)
    12e0:	000f8913          	mv	s2,t6
    12e4:	00078d13          	mv	s10,a5
    12e8:	00255f93          	srli	t6,a0,0x2
    12ec:	001f9793          	slli	a5,t6,0x1
    12f0:	01f787b3          	add	a5,a5,t6
    12f4:	00e00313          	li	t1,14
    12f8:	02f00713          	li	a4,47
    12fc:	40f30333          	sub	t1,t1,a5
    1300:	00155413          	srli	s0,a0,0x1
    1304:	00038793          	mv	a5,t2
    1308:	00777463          	bgeu	a4,t2,1310 <main+0x2ac>
    130c:	02f00793          	li	a5,47
    1310:	01c906b3          	add	a3,s2,t3
    1314:	00178713          	addi	a4,a5,1
    1318:	ff000593          	li	a1,-16
    131c:	00000613          	li	a2,0
    1320:	01500893          	li	a7,21
    1324:	01312423          	sw	s3,8(sp)
    1328:	00812823          	sw	s0,16(sp)
    132c:	2788e863          	bltu	a7,s8,159c <main+0x538>
    1330:	331c0663          	beq	s8,a7,165c <main+0x5f8>
    1334:	310df063          	bgeu	s11,a6,1634 <main+0x5d0>
    1338:	018ae663          	bltu	s5,s8,1344 <main+0x2e0>
    133c:	000ba403          	lw	s0,0(s7)
    1340:	00040067          	jr	s0
    1344:	ff860413          	addi	s0,a2,-8
    1348:	03de8a33          	mul	s4,t4,t4
    134c:	00812c23          	sw	s0,24(sp)
    1350:	028409b3          	mul	s3,s0,s0
    1354:	03412223          	sw	s4,36(sp)
    1358:	00300413          	li	s0,3
    135c:	014989b3          	add	s3,s3,s4
    1360:	01412a03          	lw	s4,20(sp)
    1364:	31447e63          	bgeu	s0,s4,1680 <main+0x61c>
    1368:	01812403          	lw	s0,24(sp)
    136c:	00700a13          	li	s4,7
    1370:	5b4c0e63          	beq	s8,s4,192c <main+0x8c8>
    1374:	03000413          	li	s0,48
    1378:	37345063          	bge	s0,s3,16d8 <main+0x674>
    137c:	00060993          	mv	s3,a2
    1380:	0f800413          	li	s0,248
    1384:	01f00a13          	li	s4,31
    1388:	01c0006f          	j	13a4 <main+0x340>
    138c:	ff460413          	addi	s0,a2,-12
    1390:	00700993          	li	s3,7
    1394:	fe89f4e3          	bgeu	s3,s0,137c <main+0x318>
    1398:	00060993          	mv	s3,a2
    139c:	0ff00413          	li	s0,255
    13a0:	0c000a13          	li	s4,192
    13a4:	01468023          	sb	s4,0(a3)
    13a8:	008680a3          	sb	s0,1(a3)
    13ac:	00160613          	addi	a2,a2,1
    13b0:	00268693          	addi	a3,a3,2
    13b4:	00158593          	addi	a1,a1,1
    13b8:	f7379ae3          	bne	a5,s3,132c <main+0x2c8>
    13bc:	00812983          	lw	s3,8(sp)
    13c0:	0b377063          	bgeu	a4,s3,1460 <main+0x3fc>
    13c4:	00171713          	slli	a4,a4,0x1
    13c8:	01c70733          	add	a4,a4,t3
    13cc:	00e90733          	add	a4,s2,a4
    13d0:	ff178793          	addi	a5,a5,-15
    13d4:	ff098613          	addi	a2,s3,-16
    13d8:	01500693          	li	a3,21
    13dc:	0586e863          	bltu	a3,s8,142c <main+0x3c8>
    13e0:	28dc0663          	beq	s8,a3,166c <main+0x608>
    13e4:	01078593          	addi	a1,a5,16
    13e8:	230df463          	bgeu	s11,a6,1610 <main+0x5ac>
    13ec:	018ae663          	bltu	s5,s8,13f8 <main+0x394>
    13f0:	000ca883          	lw	a7,0(s9)
    13f4:	00088067          	jr	a7
    13f8:	00878593          	addi	a1,a5,8
    13fc:	02b588b3          	mul	a7,a1,a1
    1400:	00b12423          	sw	a1,8(sp)
    1404:	01412583          	lw	a1,20(sp)
    1408:	00300413          	li	s0,3
    140c:	03de8a33          	mul	s4,t4,t4
    1410:	011a08b3          	add	a7,s4,a7
    1414:	28b47a63          	bgeu	s0,a1,16a8 <main+0x644>
    1418:	00812583          	lw	a1,8(sp)
    141c:	00700413          	li	s0,7
    1420:	4a8c0e63          	beq	s8,s0,18dc <main+0x878>
    1424:	03000593          	li	a1,48
    1428:	2d15d063          	bge	a1,a7,16e8 <main+0x684>
    142c:	0f800593          	li	a1,248
    1430:	01f00893          	li	a7,31
    1434:	0180006f          	j	144c <main+0x3e8>
    1438:	00478593          	addi	a1,a5,4
    143c:	00700893          	li	a7,7
    1440:	feb8f6e3          	bgeu	a7,a1,142c <main+0x3c8>
    1444:	0ff00593          	li	a1,255
    1448:	0c000893          	li	a7,192
    144c:	01170023          	sb	a7,0(a4)
    1450:	00b700a3          	sb	a1,1(a4)
    1454:	00178793          	addi	a5,a5,1
    1458:	00270713          	addi	a4,a4,2
    145c:	f8c790e3          	bne	a5,a2,13dc <main+0x378>
    1460:	00150513          	addi	a0,a0,1
    1464:	009e0e33          	add	t3,t3,s1
    1468:	001e8e93          	addi	t4,t4,1
    146c:	001f0f13          	addi	t5,t5,1
    1470:	00128293          	addi	t0,t0,1
    1474:	e6ab1ae3          	bne	s6,a0,12e8 <main+0x284>
    1478:	02012503          	lw	a0,32(sp)
    147c:	02812683          	lw	a3,40(sp)
    1480:	02c12603          	lw	a2,44(sp)
    1484:	00250513          	addi	a0,a0,2
    1488:	02a12023          	sw	a0,32(sp)
    148c:	01412503          	lw	a0,20(sp)
    1490:	001c0c13          	addi	s8,s8,1
    1494:	01a00713          	li	a4,26
    1498:	00150513          	addi	a0,a0,1
    149c:	00a12a23          	sw	a0,20(sp)
    14a0:	03012583          	lw	a1,48(sp)
    14a4:	00160613          	addi	a2,a2,1
    14a8:	020d0793          	addi	a5,s10,32
    14ac:	00168693          	addi	a3,a3,1
    14b0:	5aec0863          	beq	s8,a4,1a60 <main+0x9fc>
    14b4:	00058293          	mv	t0,a1
    14b8:	cfdff06f          	j	11b4 <main+0x150>
    14bc:	00e78593          	addi	a1,a5,14
    14c0:	00300893          	li	a7,3
    14c4:	f6b8e4e3          	bltu	a7,a1,142c <main+0x3c8>
    14c8:	fff00593          	li	a1,-1
    14cc:	00b70023          	sb	a1,0(a4)
    14d0:	07f00593          	li	a1,127
    14d4:	00b700a3          	sb	a1,1(a4)
    14d8:	00178793          	addi	a5,a5,1
    14dc:	00270713          	addi	a4,a4,2
    14e0:	efdff06f          	j	13dc <main+0x378>
    14e4:	ffe60413          	addi	s0,a2,-2
    14e8:	00300993          	li	s3,3
    14ec:	e889e8e3          	bltu	s3,s0,137c <main+0x318>
    14f0:	00060993          	mv	s3,a2
    14f4:	07f00413          	li	s0,127
    14f8:	0ff00a13          	li	s4,255
    14fc:	ea9ff06f          	j	13a4 <main+0x340>
    1500:	00700893          	li	a7,7
    1504:	ff800413          	li	s0,-8
    1508:	0025d593          	srli	a1,a1,0x2
    150c:	1cbf8063          	beq	t6,a1,16cc <main+0x668>
    1510:	00bf85b3          	add	a1,t6,a1
    1514:	1f158063          	beq	a1,a7,16f4 <main+0x690>
    1518:	01f00593          	li	a1,31
    151c:	00b70023          	sb	a1,0(a4)
    1520:	ff800593          	li	a1,-8
    1524:	00b700a3          	sb	a1,1(a4)
    1528:	00178a13          	addi	s4,a5,1
    152c:	00270713          	addi	a4,a4,2
    1530:	1d461c63          	bne	a2,s4,1708 <main+0x6a4>
    1534:	f2dff06f          	j	1460 <main+0x3fc>
    1538:	025289b3          	mul	s3,t0,t0
    153c:	2a300a13          	li	s4,675
    1540:	00e12c23          	sw	a4,24(sp)
    1544:	fe060413          	addi	s0,a2,-32
    1548:	02840433          	mul	s0,s0,s0
    154c:	01340433          	add	s0,s0,s3
    1550:	128a4463          	blt	s4,s0,1678 <main+0x614>
    1554:	0ff00713          	li	a4,255
    1558:	02875263          	bge	a4,s0,157c <main+0x518>
    155c:	01f00713          	li	a4,31
    1560:	00e68023          	sb	a4,0(a3)
    1564:	07800713          	li	a4,120
    1568:	00e680a3          	sb	a4,1(a3)
    156c:	02c79063          	bne	a5,a2,158c <main+0x528>
    1570:	00812983          	lw	s3,8(sp)
    1574:	01812703          	lw	a4,24(sp)
    1578:	e49ff06f          	j	13c0 <main+0x35c>
    157c:	ffd00713          	li	a4,-3
    1580:	00068023          	sb	zero,0(a3)
    1584:	00e680a3          	sb	a4,1(a3)
    1588:	fec784e3          	beq	a5,a2,1570 <main+0x50c>
    158c:	00160613          	addi	a2,a2,1
    1590:	00268693          	addi	a3,a3,2
    1594:	00158593          	addi	a1,a1,1
    1598:	fadff06f          	j	1544 <main+0x4e0>
    159c:	00600a13          	li	s4,6
    15a0:	03465433          	divu	s0,a2,s4
    15a4:	00c12983          	lw	s3,12(sp)
    15a8:	00898433          	add	s0,s3,s0
    15ac:	01444403          	lbu	s0,20(s0)
    15b0:	dc0406e3          	beqz	s0,137c <main+0x318>
    15b4:	00d00993          	li	s3,13
    15b8:	dca9e2e3          	bltu	s3,a0,137c <main+0x318>
    15bc:	034679b3          	remu	s3,a2,s4
    15c0:	00500a13          	li	s4,5
    15c4:	db498ce3          	beq	s3,s4,137c <main+0x318>
    15c8:	fbf40413          	addi	s0,s0,-65
    15cc:	00341a13          	slli	s4,s0,0x3
    15d0:	408a0433          	sub	s0,s4,s0
    15d4:	01c12a03          	lw	s4,28(sp)
    15d8:	008a0433          	add	s0,s4,s0
    15dc:	01012a03          	lw	s4,16(sp)
    15e0:	01440433          	add	s0,s0,s4
    15e4:	03844403          	lbu	s0,56(s0)
    15e8:	01000a13          	li	s4,16
    15ec:	013a5a33          	srl	s4,s4,s3
    15f0:	01447433          	and	s0,s0,s4
    15f4:	d80404e3          	beqz	s0,137c <main+0x318>
    15f8:	01600413          	li	s0,22
    15fc:	00060993          	mv	s3,a2
    1600:	2c8c0863          	beq	s8,s0,18d0 <main+0x86c>
    1604:	0fd00413          	li	s0,253
    1608:	02000a13          	li	s4,32
    160c:	d99ff06f          	j	13a4 <main+0x340>
    1610:	0000d883          	lhu	a7,0(ra)
    1614:	0025d593          	srli	a1,a1,0x2
    1618:	40b30433          	sub	s0,t1,a1
    161c:	4088d5b3          	sra	a1,a7,s0
    1620:	0015f593          	andi	a1,a1,1
    1624:	e00584e3          	beqz	a1,142c <main+0x3c8>
    1628:	0cf00593          	li	a1,207
    162c:	0fb00893          	li	a7,251
    1630:	e1dff06f          	j	144c <main+0x3e8>
    1634:	0000d403          	lhu	s0,0(ra)
    1638:	00265993          	srli	s3,a2,0x2
    163c:	413309b3          	sub	s3,t1,s3
    1640:	41345433          	sra	s0,s0,s3
    1644:	00147413          	andi	s0,s0,1
    1648:	d2040ae3          	beqz	s0,137c <main+0x318>
    164c:	00060993          	mv	s3,a2
    1650:	0cf00413          	li	s0,207
    1654:	0fb00a13          	li	s4,251
    1658:	d4dff06f          	j	13a4 <main+0x340>
    165c:	00060993          	mv	s3,a2
    1660:	03900413          	li	s0,57
    1664:	0c900a13          	li	s4,201
    1668:	d3dff06f          	j	13a4 <main+0x340>
    166c:	03900593          	li	a1,57
    1670:	0c900893          	li	a7,201
    1674:	dd9ff06f          	j	144c <main+0x3e8>
    1678:	01812703          	lw	a4,24(sp)
    167c:	d01ff06f          	j	137c <main+0x318>
    1680:	03100413          	li	s0,49
    1684:	cf344ce3          	blt	s0,s3,137c <main+0x318>
    1688:	00800413          	li	s0,8
    168c:	2f345e63          	bge	s0,s3,1988 <main+0x924>
    1690:	02012403          	lw	s0,32(sp)
    1694:	00060993          	mv	s3,a2
    1698:	ffc45403          	lhu	s0,-4(s0)
    169c:	0ff47a13          	zext.b	s4,s0
    16a0:	00845413          	srli	s0,s0,0x8
    16a4:	d01ff06f          	j	13a4 <main+0x340>
    16a8:	03100593          	li	a1,49
    16ac:	d915c0e3          	blt	a1,a7,142c <main+0x3c8>
    16b0:	00800593          	li	a1,8
    16b4:	2f15d263          	bge	a1,a7,1998 <main+0x934>
    16b8:	02012583          	lw	a1,32(sp)
    16bc:	ffc5d583          	lhu	a1,-4(a1)
    16c0:	0ff5f893          	zext.b	a7,a1
    16c4:	0085d593          	srli	a1,a1,0x8
    16c8:	d85ff06f          	j	144c <main+0x3e8>
    16cc:	0f800593          	li	a1,248
    16d0:	00000893          	li	a7,0
    16d4:	d79ff06f          	j	144c <main+0x3e8>
    16d8:	00060993          	mv	s3,a2
    16dc:	0ff00413          	li	s0,255
    16e0:	0e000a13          	li	s4,224
    16e4:	cc1ff06f          	j	13a4 <main+0x340>
    16e8:	0ff00593          	li	a1,255
    16ec:	0e000893          	li	a7,224
    16f0:	d5dff06f          	j	144c <main+0x3e8>
    16f4:	00070023          	sb	zero,0(a4)
    16f8:	008700a3          	sb	s0,1(a4)
    16fc:	00178a13          	addi	s4,a5,1
    1700:	00270713          	addi	a4,a4,2
    1704:	d5460ee3          	beq	a2,s4,1460 <main+0x3fc>
    1708:	01178593          	addi	a1,a5,17
    170c:	000a0793          	mv	a5,s4
    1710:	df9ff06f          	j	1508 <main+0x4a4>
    1714:	00265593          	srli	a1,a2,0x2
    1718:	00812983          	lw	s3,8(sp)
    171c:	ff800413          	li	s0,-8
    1720:	00700893          	li	a7,7
    1724:	01f00a13          	li	s4,31
    1728:	02bf8463          	beq	t6,a1,1750 <main+0x6ec>
    172c:	00bf85b3          	add	a1,t6,a1
    1730:	03158063          	beq	a1,a7,1750 <main+0x6ec>
    1734:	01468023          	sb	s4,0(a3)
    1738:	008680a3          	sb	s0,1(a3)
    173c:	c8c782e3          	beq	a5,a2,13c0 <main+0x35c>
    1740:	00160613          	addi	a2,a2,1
    1744:	00265593          	srli	a1,a2,0x2
    1748:	00268693          	addi	a3,a3,2
    174c:	febf90e3          	bne	t6,a1,172c <main+0x6c8>
    1750:	00068023          	sb	zero,0(a3)
    1754:	008680a3          	sb	s0,1(a3)
    1758:	c6c784e3          	beq	a5,a2,13c0 <main+0x35c>
    175c:	fe5ff06f          	j	1740 <main+0x6dc>
    1760:	001f5413          	srli	s0,t5,0x1
    1764:	00812983          	lw	s3,8(sp)
    1768:	01800a13          	li	s4,24
    176c:	00140413          	addi	s0,s0,1
    1770:	00e12423          	sw	a4,8(sp)
    1774:	00058893          	mv	a7,a1
    1778:	0205c863          	bltz	a1,17a8 <main+0x744>
    177c:	03ea6c63          	bltu	s4,t5,17b4 <main+0x750>
    1780:	03146a63          	bltu	s0,a7,17b4 <main+0x750>
    1784:	00200713          	li	a4,2
    1788:	0d175e63          	bge	a4,a7,1864 <main+0x800>
    178c:	07f00713          	li	a4,127
    1790:	00e68023          	sb	a4,0(a3)
    1794:	00600713          	li	a4,6
    1798:	00e680a3          	sb	a4,1(a3)
    179c:	02c79663          	bne	a5,a2,17c8 <main+0x764>
    17a0:	00812703          	lw	a4,8(sp)
    17a4:	c1dff06f          	j	13c0 <main+0x35c>
    17a8:	01000713          	li	a4,16
    17ac:	40c708b3          	sub	a7,a4,a2
    17b0:	fdea78e3          	bgeu	s4,t5,1780 <main+0x71c>
    17b4:	01f00713          	li	a4,31
    17b8:	00e68023          	sb	a4,0(a3)
    17bc:	ff800713          	li	a4,-8
    17c0:	00e680a3          	sb	a4,1(a3)
    17c4:	fcc78ee3          	beq	a5,a2,17a0 <main+0x73c>
    17c8:	00160613          	addi	a2,a2,1
    17cc:	00268693          	addi	a3,a3,2
    17d0:	00158593          	addi	a1,a1,1
    17d4:	fa1ff06f          	j	1774 <main+0x710>
    17d8:	02528433          	mul	s0,t0,t0
    17dc:	2a300893          	li	a7,675
    17e0:	0ff00a13          	li	s4,255
    17e4:	ff078593          	addi	a1,a5,-16
    17e8:	02b585b3          	mul	a1,a1,a1
    17ec:	00b405b3          	add	a1,s0,a1
    17f0:	c2b8cee3          	blt	a7,a1,142c <main+0x3c8>
    17f4:	0aba4063          	blt	s4,a1,1894 <main+0x830>
    17f8:	ffd00593          	li	a1,-3
    17fc:	00070023          	sb	zero,0(a4)
    1800:	00b700a3          	sb	a1,1(a4)
    1804:	00178793          	addi	a5,a5,1
    1808:	00270713          	addi	a4,a4,2
    180c:	fcf61ce3          	bne	a2,a5,17e4 <main+0x780>
    1810:	c51ff06f          	j	1460 <main+0x3fc>
    1814:	001f5893          	srli	a7,t5,0x1
    1818:	01800313          	li	t1,24
    181c:	00188893          	addi	a7,a7,1
    1820:	00200413          	li	s0,2
    1824:	fff00f93          	li	t6,-1
    1828:	01f00a13          	li	s4,31
    182c:	41f7d593          	srai	a1,a5,0x1f
    1830:	00f5c6b3          	xor	a3,a1,a5
    1834:	40b686b3          	sub	a3,a3,a1
    1838:	07e36e63          	bltu	t1,t5,18b4 <main+0x850>
    183c:	20d8e263          	bltu	a7,a3,1a40 <main+0x9dc>
    1840:	02d45e63          	bge	s0,a3,187c <main+0x818>
    1844:	07f00693          	li	a3,127
    1848:	00d70023          	sb	a3,0(a4)
    184c:	00600693          	li	a3,6
    1850:	00d700a3          	sb	a3,1(a4)
    1854:	00178793          	addi	a5,a5,1
    1858:	00270713          	addi	a4,a4,2
    185c:	fcf618e3          	bne	a2,a5,182c <main+0x7c8>
    1860:	c01ff06f          	j	1460 <main+0x3fc>
    1864:	fff00713          	li	a4,-1
    1868:	00e68023          	sb	a4,0(a3)
    186c:	00e680a3          	sb	a4,1(a3)
    1870:	f4c79ce3          	bne	a5,a2,17c8 <main+0x764>
    1874:	00812703          	lw	a4,8(sp)
    1878:	b49ff06f          	j	13c0 <main+0x35c>
    187c:	01f70023          	sb	t6,0(a4)
    1880:	01f700a3          	sb	t6,1(a4)
    1884:	00178793          	addi	a5,a5,1
    1888:	00270713          	addi	a4,a4,2
    188c:	faf610e3          	bne	a2,a5,182c <main+0x7c8>
    1890:	bd1ff06f          	j	1460 <main+0x3fc>
    1894:	01f00593          	li	a1,31
    1898:	00b70023          	sb	a1,0(a4)
    189c:	07800593          	li	a1,120
    18a0:	00b700a3          	sb	a1,1(a4)
    18a4:	00178793          	addi	a5,a5,1
    18a8:	00270713          	addi	a4,a4,2
    18ac:	f2c79ce3          	bne	a5,a2,17e4 <main+0x780>
    18b0:	bb1ff06f          	j	1460 <main+0x3fc>
    18b4:	ff800693          	li	a3,-8
    18b8:	01470023          	sb	s4,0(a4)
    18bc:	00d700a3          	sb	a3,1(a4)
    18c0:	00178793          	addi	a5,a5,1
    18c4:	00270713          	addi	a4,a4,2
    18c8:	f6f612e3          	bne	a2,a5,182c <main+0x7c8>
    18cc:	b95ff06f          	j	1460 <main+0x3fc>
    18d0:	00700413          	li	s0,7
    18d4:	0e000a13          	li	s4,224
    18d8:	acdff06f          	j	13a4 <main+0x340>
    18dc:	41f5d413          	srai	s0,a1,0x1f
    18e0:	00b445b3          	xor	a1,s0,a1
    18e4:	41fed893          	srai	a7,t4,0x1f
    18e8:	00b12423          	sw	a1,8(sp)
    18ec:	408585b3          	sub	a1,a1,s0
    18f0:	01d8c433          	xor	s0,a7,t4
    18f4:	41140433          	sub	s0,s0,a7
    18f8:	008585b3          	add	a1,a1,s0
    18fc:	10bc5263          	bge	s8,a1,1a00 <main+0x99c>
    1900:	01f00593          	li	a1,31
    1904:	00b70023          	sb	a1,0(a4)
    1908:	ff800593          	li	a1,-8
    190c:	00b700a3          	sb	a1,1(a4)
    1910:	00178793          	addi	a5,a5,1
    1914:	00270713          	addi	a4,a4,2
    1918:	b4c784e3          	beq	a5,a2,1460 <main+0x3fc>
    191c:	00878593          	addi	a1,a5,8
    1920:	02b588b3          	mul	a7,a1,a1
    1924:	011a08b3          	add	a7,s4,a7
    1928:	af5ff06f          	j	141c <main+0x3b8>
    192c:	41f45a13          	srai	s4,s0,0x1f
    1930:	41fed993          	srai	s3,t4,0x1f
    1934:	01412c23          	sw	s4,24(sp)
    1938:	008a4433          	xor	s0,s4,s0
    193c:	01d9ca33          	xor	s4,s3,t4
    1940:	413a09b3          	sub	s3,s4,s3
    1944:	01812a03          	lw	s4,24(sp)
    1948:	41440433          	sub	s0,s0,s4
    194c:	00898433          	add	s0,s3,s0
    1950:	088c5a63          	bge	s8,s0,19e4 <main+0x980>
    1954:	01f00413          	li	s0,31
    1958:	00868023          	sb	s0,0(a3)
    195c:	ff800413          	li	s0,-8
    1960:	008680a3          	sb	s0,1(a3)
    1964:	a4c78ce3          	beq	a5,a2,13bc <main+0x358>
    1968:	00160613          	addi	a2,a2,1
    196c:	ff860413          	addi	s0,a2,-8
    1970:	028409b3          	mul	s3,s0,s0
    1974:	02412a03          	lw	s4,36(sp)
    1978:	00268693          	addi	a3,a3,2
    197c:	00158593          	addi	a1,a1,1
    1980:	014989b3          	add	s3,s3,s4
    1984:	9e9ff06f          	j	136c <main+0x308>
    1988:	00060993          	mv	s3,a2
    198c:	0ff00413          	li	s0,255
    1990:	0ff00a13          	li	s4,255
    1994:	a11ff06f          	j	13a4 <main+0x340>
    1998:	0ff00593          	li	a1,255
    199c:	0ff00893          	li	a7,255
    19a0:	aadff06f          	j	144c <main+0x3e8>
    19a4:	00068813          	mv	a6,a3
    19a8:	02000a13          	li	s4,32
    19ac:	02000093          	li	ra,32
    19b0:	84dff06f          	j	11fc <main+0x198>
    19b4:	00900713          	li	a4,9
    19b8:	5ed77863          	bgeu	a4,a3,1fa8 <main+0xf44>
    19bc:	01500713          	li	a4,21
    19c0:	00068813          	mv	a6,a3
    19c4:	2d000a13          	li	s4,720
    19c8:	00400093          	li	ra,4
    19cc:	82ec08e3          	beq	s8,a4,11fc <main+0x198>
    19d0:	01000a13          	li	s4,16
    19d4:	01000093          	li	ra,16
    19d8:	838772e3          	bgeu	a4,s8,11fc <main+0x198>
    19dc:	04000093          	li	ra,64
    19e0:	81dff06f          	j	11fc <main+0x198>
    19e4:	07f00413          	li	s0,127
    19e8:	00868023          	sb	s0,0(a3)
    19ec:	00600413          	li	s0,6
    19f0:	008680a3          	sb	s0,1(a3)
    19f4:	f6c79ae3          	bne	a5,a2,1968 <main+0x904>
    19f8:	00812983          	lw	s3,8(sp)
    19fc:	9c5ff06f          	j	13c0 <main+0x35c>
    1a00:	07f00593          	li	a1,127
    1a04:	00b70023          	sb	a1,0(a4)
    1a08:	00600593          	li	a1,6
    1a0c:	00b700a3          	sb	a1,1(a4)
    1a10:	00178793          	addi	a5,a5,1
    1a14:	00270713          	addi	a4,a4,2
    1a18:	f0c792e3          	bne	a5,a2,191c <main+0x8b8>
    1a1c:	a45ff06f          	j	1460 <main+0x3fc>
    1a20:	ff800813          	li	a6,-8
    1a24:	04000a13          	li	s4,64
    1a28:	04000093          	li	ra,64
    1a2c:	fd0ff06f          	j	11fc <main+0x198>
    1a30:	00b00813          	li	a6,11
    1a34:	02000a13          	li	s4,32
    1a38:	02000093          	li	ra,32
    1a3c:	fc0ff06f          	j	11fc <main+0x198>
    1a40:	01f00693          	li	a3,31
    1a44:	00d70023          	sb	a3,0(a4)
    1a48:	ff800693          	li	a3,-8
    1a4c:	00d700a3          	sb	a3,1(a4)
    1a50:	00178793          	addi	a5,a5,1
    1a54:	00270713          	addi	a4,a4,2
    1a58:	dcf61ae3          	bne	a2,a5,182c <main+0x7c8>
    1a5c:	a05ff06f          	j	1460 <main+0x3fc>
    1a60:	f81007b7          	lui	a5,0xf8100
    1a64:	00c7a703          	lw	a4,12(a5) # f810000c <__freertos_irq_stack_top+0xf80e919c>
    1a68:	00177713          	andi	a4,a4,1
    1a6c:	52071663          	bnez	a4,1f98 <main+0xf34>
    1a70:	00200737          	lui	a4,0x200
    1a74:	04e7a023          	sw	a4,64(a5)
    1a78:	003c2737          	lui	a4,0x3c2
    1a7c:	04e7a223          	sw	a4,68(a5)
    1a80:	0ff0000f          	fence
    1a84:	00c7a703          	lw	a4,12(a5)
    1a88:	00177713          	andi	a4,a4,1
    1a8c:	50071663          	bnez	a4,1f98 <main+0xf34>
    1a90:	00100713          	li	a4,1
    1a94:	06e7ae23          	sw	a4,124(a5)
    1a98:	0ff0000f          	fence
    1a9c:	00001737          	lui	a4,0x1
    1aa0:	84170793          	addi	a5,a4,-1983 # 841 <CUSTOM2+0x7e6>
    1aa4:	04010813          	addi	a6,sp,64
    1aa8:	a0070713          	addi	a4,a4,-1536
    1aac:	2d000693          	li	a3,720
    1ab0:	50000613          	li	a2,1280
    1ab4:	002005b7          	lui	a1,0x200
    1ab8:	f8100537          	lui	a0,0xf8100
    1abc:	251000ef          	jal	ra,250c <engine_fill_submit>
    1ac0:	4c051c63          	bnez	a0,1f98 <main+0xf34>
    1ac4:	04012783          	lw	a5,64(sp)
    1ac8:	f8100737          	lui	a4,0xf8100
    1acc:	03872683          	lw	a3,56(a4) # f8100038 <__freertos_irq_stack_top+0xf80e91c8>
    1ad0:	40f686b3          	sub	a3,a3,a5
    1ad4:	fe06cce3          	bltz	a3,1acc <main+0xa68>
    1ad8:	0ff0000f          	fence
    1adc:	08472683          	lw	a3,132(a4)
    1ae0:	08072703          	lw	a4,128(a4)
    1ae4:	4a069663          	bnez	a3,1f90 <main+0xf2c>
    1ae8:	f8101737          	lui	a4,0xf8101
    1aec:	00072683          	lw	a3,0(a4) # f8101000 <__freertos_irq_stack_top+0xf80ea190>
    1af0:	445357b7          	lui	a5,0x44535
    1af4:	03178793          	addi	a5,a5,49 # 44535031 <__freertos_irq_stack_top+0x4451e1c1>
    1af8:	4cf69063          	bne	a3,a5,1fb8 <main+0xf54>
    1afc:	00472683          	lw	a3,4(a4)
    1b00:	000307b7          	lui	a5,0x30
    1b04:	4af69a63          	bne	a3,a5,1fb8 <main+0xf54>
    1b08:	00872783          	lw	a5,8(a4)
    1b0c:	0097f793          	andi	a5,a5,9
    1b10:	4a079463          	bnez	a5,1fb8 <main+0xf54>
    1b14:	00c72783          	lw	a5,12(a4)
    1b18:	01072603          	lw	a2,16(a4)
    1b1c:	48078e63          	beqz	a5,1fb8 <main+0xf54>
    1b20:	48060c63          	beqz	a2,1fb8 <main+0xf54>
    1b24:	00001837          	lui	a6,0x1
    1b28:	00179793          	slli	a5,a5,0x1
    1b2c:	a0080813          	addi	a6,a6,-1536 # a00 <CUSTOM2+0x9a5>
    1b30:	48f86463          	bltu	a6,a5,1fb8 <main+0xf54>
    1b34:	fff60613          	addi	a2,a2,-1
    1b38:	00261693          	slli	a3,a2,0x2
    1b3c:	00c68533          	add	a0,a3,a2
    1b40:	01e65593          	srli	a1,a2,0x1e
    1b44:	ffe00637          	lui	a2,0xffe00
    1b48:	00d536b3          	sltu	a3,a0,a3
    1b4c:	fff60613          	addi	a2,a2,-1 # ffdfffff <__freertos_irq_stack_top+0xffde918f>
    1b50:	00c78633          	add	a2,a5,a2
    1b54:	00b686b3          	add	a3,a3,a1
    1b58:	00f637b3          	sltu	a5,a2,a5
    1b5c:	00951593          	slli	a1,a0,0x9
    1b60:	00969693          	slli	a3,a3,0x9
    1b64:	01755513          	srli	a0,a0,0x17
    1b68:	00d566b3          	or	a3,a0,a3
    1b6c:	00c58633          	add	a2,a1,a2
    1b70:	40f007b3          	neg	a5,a5
    1b74:	00b635b3          	sltu	a1,a2,a1
    1b78:	40d787b3          	sub	a5,a5,a3
    1b7c:	42b79e63          	bne	a5,a1,1fb8 <main+0xf54>
    1b80:	ffc007b7          	lui	a5,0xffc00
    1b84:	ffe78793          	addi	a5,a5,-2 # ffbffffe <__freertos_irq_stack_top+0xffbe918e>
    1b88:	42c7f863          	bgeu	a5,a2,1fb8 <main+0xf54>
    1b8c:	002007b7          	lui	a5,0x200
    1b90:	00f72a23          	sw	a5,20(a4)
    1b94:	004007b7          	lui	a5,0x400
    1b98:	00f72c23          	sw	a5,24(a4)
    1b9c:	01072e23          	sw	a6,28(a4)
    1ba0:	02072023          	sw	zero,32(a4)
    1ba4:	0ff0000f          	fence
    1ba8:	00100793          	li	a5,1
    1bac:	02f72223          	sw	a5,36(a4)
    1bb0:	0ff0000f          	fence
    1bb4:	f8101637          	lui	a2,0xf8101
    1bb8:	00862783          	lw	a5,8(a2) # f8101008 <__freertos_irq_stack_top+0xf80ea198>
    1bbc:	0087f713          	andi	a4,a5,8
    1bc0:	fe071ce3          	bnez	a4,1bb8 <main+0xb54>
    1bc4:	0107f713          	andi	a4,a5,16
    1bc8:	fe0718e3          	bnez	a4,1bb8 <main+0xb54>
    1bcc:	0017f793          	andi	a5,a5,1
    1bd0:	fe0784e3          	beqz	a5,1bb8 <main+0xb54>
    1bd4:	f81007b7          	lui	a5,0xf8100
    1bd8:	00c7a703          	lw	a4,12(a5) # f810000c <__freertos_irq_stack_top+0xf80e919c>
    1bdc:	00177713          	andi	a4,a4,1
    1be0:	3c071c63          	bnez	a4,1fb8 <main+0xf54>
    1be4:	008006b7          	lui	a3,0x800
    1be8:	04d7a423          	sw	a3,72(a5)
    1bec:	00890737          	lui	a4,0x890
    1bf0:	04e7a623          	sw	a4,76(a5)
    1bf4:	0ff0000f          	fence
    1bf8:	00c7a703          	lw	a4,12(a5)
    1bfc:	00177713          	andi	a4,a4,1
    1c00:	3a071c63          	bnez	a4,1fb8 <main+0xf54>
    1c04:	00700713          	li	a4,7
    1c08:	0ae7a423          	sw	a4,168(a5)
    1c0c:	0ff0000f          	fence
    1c10:	0047a583          	lw	a1,4(a5)
    1c14:	00050737          	lui	a4,0x50
    1c18:	3ae59063          	bne	a1,a4,1fb8 <main+0xf54>
    1c1c:	00c7a703          	lw	a4,12(a5)
    1c20:	00177713          	andi	a4,a4,1
    1c24:	38071a63          	bnez	a4,1fb8 <main+0xf54>
    1c28:	0cd7a823          	sw	a3,208(a5)
    1c2c:	00804737          	lui	a4,0x804
    1c30:	0ce7aa23          	sw	a4,212(a5)
    1c34:	04000713          	li	a4,64
    1c38:	0ce7ac23          	sw	a4,216(a5)
    1c3c:	0ff0000f          	fence
    1c40:	00810737          	lui	a4,0x810
    1c44:	40070e13          	addi	t3,a4,1024 # 810400 <__freertos_irq_stack_top+0x7f9590>
    1c48:	08e12823          	sw	a4,144(sp)
    1c4c:	06e12023          	sw	a4,96(sp)
    1c50:	00850737          	lui	a4,0x850
    1c54:	40070713          	addi	a4,a4,1024 # 850400 <__freertos_irq_stack_top+0x839590>
    1c58:	000017b7          	lui	a5,0x1
    1c5c:	09c12c23          	sw	t3,152(sp)
    1c60:	06e12423          	sw	a4,104(sp)
    1c64:	00819e37          	lui	t3,0x819
    1c68:	00859737          	lui	a4,0x859
    1c6c:	0a012623          	sw	zero,172(sp)
    1c70:	06012e23          	sw	zero,124(sp)
    1c74:	a0078693          	addi	a3,a5,-1536 # a00 <CUSTOM2+0x9a5>
    1c78:	01a00313          	li	t1,26
    1c7c:	00100893          	li	a7,1
    1c80:	00400837          	lui	a6,0x400
    1c84:	50000513          	li	a0,1280
    1c88:	2d000593          	li	a1,720
    1c8c:	0bc12023          	sw	t3,160(sp)
    1c90:	06e12823          	sw	a4,112(sp)
    1c94:	0081ce37          	lui	t3,0x81c
    1c98:	0085c737          	lui	a4,0x85c
    1c9c:	08012e23          	sw	zero,156(sp)
    1ca0:	0a012423          	sw	zero,168(sp)
    1ca4:	06012623          	sw	zero,108(sp)
    1ca8:	06012c23          	sw	zero,120(sp)
    1cac:	08612a23          	sw	t1,148(sp)
    1cb0:	0bc12223          	sw	t3,164(sp)
    1cb4:	0b110723          	sb	a7,174(sp)
    1cb8:	09012023          	sw	a6,128(sp)
    1cbc:	08a12223          	sw	a0,132(sp)
    1cc0:	08b12423          	sw	a1,136(sp)
    1cc4:	08d12623          	sw	a3,140(sp)
    1cc8:	06612223          	sw	t1,100(sp)
    1ccc:	06e12a23          	sw	a4,116(sp)
    1cd0:	07110f23          	sb	a7,126(sp)
    1cd4:	05012823          	sw	a6,80(sp)
    1cd8:	04a12a23          	sw	a0,84(sp)
    1cdc:	04b12c23          	sw	a1,88(sp)
    1ce0:	04d12e23          	sw	a3,92(sp)
    1ce4:	00862703          	lw	a4,8(a2)
    1ce8:	84178793          	addi	a5,a5,-1983
    1cec:	0af11623          	sh	a5,172(sp)
    1cf0:	06f11e23          	sh	a5,124(sp)
    1cf4:	00177793          	andi	a5,a4,1
    1cf8:	2c078063          	beqz	a5,1fb8 <main+0xf54>
    1cfc:	00277713          	andi	a4,a4,2
    1d00:	2a070c63          	beqz	a4,1fb8 <main+0xf54>
    1d04:	02862683          	lw	a3,40(a2)
    1d08:	08d12023          	sw	a3,128(sp)
    1d0c:	00c62783          	lw	a5,12(a2)
    1d10:	08f12223          	sw	a5,132(sp)
    1d14:	01062783          	lw	a5,16(a2)
    1d18:	08f12423          	sw	a5,136(sp)
    1d1c:	01c62783          	lw	a5,28(a2)
    1d20:	08f12623          	sw	a5,140(sp)
    1d24:	02c62703          	lw	a4,44(a2)
    1d28:	28e6f863          	bgeu	a3,a4,1fb8 <main+0xf54>
    1d2c:	100007b7          	lui	a5,0x10000
    1d30:	28e7e463          	bltu	a5,a4,1fb8 <main+0xf54>
    1d34:	f81007b7          	lui	a5,0xf8100
    1d38:	00c7a603          	lw	a2,12(a5) # f810000c <__freertos_irq_stack_top+0xf80e919c>
    1d3c:	00167613          	andi	a2,a2,1
    1d40:	26061c63          	bnez	a2,1fb8 <main+0xf54>
    1d44:	04d7a023          	sw	a3,64(a5)
    1d48:	04e7a223          	sw	a4,68(a5)
    1d4c:	0ff0000f          	fence
    1d50:	00c7a703          	lw	a4,12(a5)
    1d54:	00177713          	andi	a4,a4,1
    1d58:	26071063          	bnez	a4,1fb8 <main+0xf54>
    1d5c:	00100713          	li	a4,1
    1d60:	06e7ae23          	sw	a4,124(a5)
    1d64:	0ff0000f          	fence
    1d68:	000047b7          	lui	a5,0x4
    1d6c:	bf078793          	addi	a5,a5,-1040 # 3bf0 <digits>
    1d70:	0f078b93          	addi	s7,a5,240
    1d74:	10078793          	addi	a5,a5,256
    1d78:	00f12c23          	sw	a5,24(sp)
    1d7c:	000047b7          	lui	a5,0x4
    1d80:	e2878793          	addi	a5,a5,-472 # 3e28 <game>
    1d84:	00f12823          	sw	a5,16(sp)
    1d88:	000157b7          	lui	a5,0x15
    1d8c:	e2878793          	addi	a5,a5,-472 # 14e28 <game_scene.c.f9c8488d+0xeb00>
    1d90:	00f12e23          	sw	a5,28(sp)
    1d94:	000017b7          	lui	a5,0x1
    1d98:	80078793          	addi	a5,a5,-2048 # 800 <CUSTOM2+0x7a5>
    1d9c:	00f12623          	sw	a5,12(sp)
    1da0:	000047b7          	lui	a5,0x4
    1da4:	000168b7          	lui	a7,0x16
    1da8:	e2c78793          	addi	a5,a5,-468 # 3e2c <game+0x4>
    1dac:	82818413          	addi	s0,gp,-2008 # 3d08 <before>
    1db0:	e2888913          	addi	s2,a7,-472 # 15e28 <game_scene.c.f9c8488d+0xfb00>
    1db4:	02f12023          	sw	a5,32(sp)
    1db8:	00012737          	lui	a4,0x12
    1dbc:	00000793          	li	a5,0
    1dc0:	04870713          	addi	a4,a4,72 # 12048 <game_scene.c.f9c8488d+0xbd20>
    1dc4:	01012683          	lw	a3,16(sp)
    1dc8:	00f686b3          	add	a3,a3,a5
    1dcc:	00068023          	sb	zero,0(a3) # 800000 <__freertos_irq_stack_top+0x7e9190>
    1dd0:	00178793          	addi	a5,a5,1
    1dd4:	fee798e3          	bne	a5,a4,1dc4 <main+0xd60>
    1dd8:	013537b7          	lui	a5,0x1353
    1ddc:	83978793          	addi	a5,a5,-1991 # 1352839 <__freertos_irq_stack_top+0x133b9c9>
    1de0:	00f92023          	sw	a5,0(s2)
    1de4:	00f92223          	sw	a5,4(s2)
    1de8:	00c12783          	lw	a5,12(sp)
    1dec:	01c12703          	lw	a4,28(sp)
    1df0:	fff00693          	li	a3,-1
    1df4:	02f91b23          	sh	a5,54(s2)
    1df8:	7ff00793          	li	a5,2047
    1dfc:	00f71023          	sh	a5,0(a4)
    1e00:	fff78793          	addi	a5,a5,-1
    1e04:	00270713          	addi	a4,a4,2
    1e08:	fed79ae3          	bne	a5,a3,1dfc <main+0xd98>
    1e0c:	0001e7b7          	lui	a5,0x1e
    1e10:	02f92623          	sw	a5,44(s2)
    1e14:	000247b7          	lui	a5,0x24
    1e18:	02f92823          	sw	a5,48(s2)
    1e1c:	30300793          	li	a5,771
    1e20:	04f91023          	sh	a5,64(s2)
    1e24:	02800793          	li	a5,40
    1e28:	02f91e23          	sh	a5,60(s2)
    1e2c:	06400793          	li	a5,100
    1e30:	04f91223          	sh	a5,68(s2)
    1e34:	00009e37          	lui	t3,0x9
    1e38:	00100793          	li	a5,1
    1e3c:	00200337          	lui	t1,0x200
    1e40:	000bab03          	lw	s6,0(s7)
    1e44:	03495503          	lhu	a0,52(s2)
    1e48:	01c92803          	lw	a6,28(s2)
    1e4c:	04f90323          	sb	a5,70(s2)
    1e50:	00000693          	li	a3,0
    1e54:	00000613          	li	a2,0
    1e58:	7ff00a93          	li	s5,2047
    1e5c:	800e0e13          	addi	t3,t3,-2048 # 8800 <game_scene.c.f9c8488d+0x24d8>
    1e60:	fff30313          	addi	t1,t1,-1 # 1fffff <__freertos_irq_stack_top+0x1e918f>
    1e64:	02500a13          	li	s4,37
    1e68:	3e800993          	li	s3,1000
    1e6c:	03d00493          	li	s1,61
    1e70:	2f800093          	li	ra,760
    1e74:	25800393          	li	t2,600
    1e78:	00100293          	li	t0,1
    1e7c:	00008fb7          	lui	t6,0x8
    1e80:	fff00f13          	li	t5,-1
    1e84:	0c80006f          	j	1f4c <main+0xee8>
    1e88:	40ea8733          	sub	a4,s5,a4
    1e8c:	01071d93          	slli	s11,a4,0x10
    1e90:	01012d03          	lw	s10,16(sp)
    1e94:	010ddd93          	srli	s11,s11,0x10
    1e98:	03468cb3          	mul	s9,a3,s4
    1e9c:	01cd87b3          	add	a5,s11,t3
    1ea0:	00179793          	slli	a5,a5,0x1
    1ea4:	00fd07b3          	add	a5,s10,a5
    1ea8:	0007d883          	lhu	a7,0(a5) # 24000 <__freertos_irq_stack_top+0xd190>
    1eac:	02012e83          	lw	t4,32(sp)
    1eb0:	01f505b3          	add	a1,a0,t6
    1eb4:	00589c13          	slli	s8,a7,0x5
    1eb8:	018d07b3          	add	a5,s10,s8
    1ebc:	0107a703          	lw	a4,16(a5)
    1ec0:	02968633          	mul	a2,a3,s1
    1ec4:	0007a423          	sw	zero,8(a5)
    1ec8:	00170713          	addi	a4,a4,1
    1ecc:	0007a623          	sw	zero,12(a5)
    1ed0:	018e8c33          	add	s8,t4,s8
    1ed4:	00159593          	slli	a1,a1,0x1
    1ed8:	00bd05b3          	add	a1,s10,a1
    1edc:	0036fe93          	andi	t4,a3,3
    1ee0:	00150d13          	addi	s10,a0,1 # f8100001 <__freertos_irq_stack_top+0xf80e9191>
    1ee4:	010d1d13          	slli	s10,s10,0x10
    1ee8:	033cfcb3          	remu	s9,s9,s3
    1eec:	010d5d13          	srli	s10,s10,0x10
    1ef0:	00180813          	addi	a6,a6,1 # 400001 <__freertos_irq_stack_top+0x3e9191>
    1ef4:	02167633          	remu	a2,a2,ra
    1ef8:	fecc8c93          	addi	s9,s9,-20
    1efc:	008c9c93          	slli	s9,s9,0x8
    1f00:	0197a023          	sw	s9,0(a5)
    1f04:	02677733          	remu	a4,a4,t1
    1f08:	fec60613          	addi	a2,a2,-20
    1f0c:	00861613          	slli	a2,a2,0x8
    1f10:	00c7a223          	sw	a2,4(a5)
    1f14:	00e7a823          	sw	a4,16(a5)
    1f18:	007c2823          	sw	t2,16(s8)
    1f1c:	00079e23          	sh	zero,28(a5)
    1f20:	00b71713          	slli	a4,a4,0xb
    1f24:	00078d23          	sb	zero,26(a5)
    1f28:	01d78da3          	sb	t4,27(a5)
    1f2c:	00578f23          	sb	t0,30(a5)
    1f30:	00a79c23          	sh	a0,24(a5)
    1f34:	01159023          	sh	a7,0(a1) # 200000 <__freertos_irq_stack_top+0x1e9190>
    1f38:	011767b3          	or	a5,a4,a7
    1f3c:	4fe78a63          	beq	a5,t5,2430 <main+0x13cc>
    1f40:	00168693          	addi	a3,a3,1
    1f44:	000d0513          	mv	a0,s10
    1f48:	00100613          	li	a2,1
    1f4c:	00c12783          	lw	a5,12(sp)
    1f50:	01069713          	slli	a4,a3,0x10
    1f54:	01075713          	srli	a4,a4,0x10
    1f58:	40e787b3          	sub	a5,a5,a4
    1f5c:	01079793          	slli	a5,a5,0x10
    1f60:	0107d793          	srli	a5,a5,0x10
    1f64:	04db0e63          	beq	s6,a3,1fc0 <main+0xf5c>
    1f68:	80068593          	addi	a1,a3,-2048
    1f6c:	f0059ee3          	bnez	a1,1e88 <main+0xe24>
    1f70:	00060863          	beqz	a2,1f80 <main+0xf1c>
    1f74:	01092e23          	sw	a6,28(s2)
    1f78:	02a91a23          	sh	a0,52(s2)
    1f7c:	02f91b23          	sh	a5,54(s2)
    1f80:	02092783          	lw	a5,32(s2)
    1f84:	00178793          	addi	a5,a5,1
    1f88:	02f92023          	sw	a5,32(s2)
    1f8c:	4b00006f          	j	243c <main+0x13d8>
    1f90:	40e787b3          	sub	a5,a5,a4
    1f94:	b407cae3          	bltz	a5,1ae8 <main+0xa84>
    1f98:	00300513          	li	a0,3
    1f9c:	4b0000ef          	jal	ra,244c <fail>
    1fa0:	00200513          	li	a0,2
    1fa4:	4a8000ef          	jal	ra,244c <fail>
    1fa8:	00068813          	mv	a6,a3
    1fac:	01400a13          	li	s4,20
    1fb0:	00c00093          	li	ra,12
    1fb4:	a48ff06f          	j	11fc <main+0x198>
    1fb8:	00400513          	li	a0,4
    1fbc:	490000ef          	jal	ra,244c <fail>
    1fc0:	00060863          	beqz	a2,1fd0 <main+0xf6c>
    1fc4:	01092e23          	sw	a6,28(s2)
    1fc8:	02a91a23          	sh	a0,52(s2)
    1fcc:	02f91b23          	sh	a5,54(s2)
    1fd0:	648000ef          	jal	ra,2618 <game_hash.constprop.0>
    1fd4:	00050993          	mv	s3,a0
    1fd8:	04410693          	addi	a3,sp,68
    1fdc:	04810613          	addi	a2,sp,72
    1fe0:	f81085b7          	lui	a1,0xf8108
    1fe4:	08010513          	addi	a0,sp,128
    1fe8:	6a5000ef          	jal	ra,2e8c <build>
    1fec:	0ff0000f          	fence
    1ff0:	0000500f          	.word	0x0000500f
    1ff4:	0ff0000f          	fence
    1ff8:	08010513          	addi	a0,sp,128
    1ffc:	470000ef          	jal	ra,246c <output_hash>
    2000:	00000d93          	li	s11,0
    2004:	00098c13          	mv	s8,s3
    2008:	00a00cb7          	lui	s9,0xa00
    200c:	00a12423          	sw	a0,8(sp)
    2010:	000d8993          	mv	s3,s11
    2014:	000b8d13          	mv	s10,s7
    2018:	00000493          	li	s1,0
    201c:	f8b0ca37          	lui	s4,0xf8b0c
    2020:	00100b13          	li	s6,1
    2024:	f8101ab7          	lui	s5,0xf8101
    2028:	01348db3          	add	s11,s1,s3
    202c:	003df793          	andi	a5,s11,3
    2030:	00f12a23          	sw	a5,20(sp)
    2034:	0ff0000f          	fence
    2038:	0000500f          	.word	0x0000500f
    203c:	0ff0000f          	fence
    2040:	f8102537          	lui	a0,0xf8102
    2044:	00040593          	mv	a1,s0
    2048:	57c000ef          	jal	ra,25c4 <platform_snapshot>
    204c:	001df793          	andi	a5,s11,1
    2050:	16079663          	bnez	a5,21bc <main+0x1158>
    2054:	ff8a2b83          	lw	s7,-8(s4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af5188>
    2058:	002dfd93          	andi	s11,s11,2
    205c:	05010513          	addi	a0,sp,80
    2060:	04410693          	addi	a3,sp,68
    2064:	04810613          	addi	a2,sp,72
    2068:	009005b7          	lui	a1,0x900
    206c:	000d9463          	bnez	s11,2074 <main+0x1010>
    2070:	f81085b7          	lui	a1,0xf8108
    2074:	619000ef          	jal	ra,2e8c <build>
    2078:	ff8a2783          	lw	a5,-8(s4)
    207c:	8b818593          	addi	a1,gp,-1864 # 3d98 <after>
    2080:	f8102537          	lui	a0,0xf8102
    2084:	05010d93          	addi	s11,sp,80
    2088:	41778bb3          	sub	s7,a5,s7
    208c:	538000ef          	jal	ra,25c4 <platform_snapshot>
    2090:	0ff0000f          	fence
    2094:	0000500f          	.word	0x0000500f
    2098:	0ff0000f          	fence
    209c:	000d8513          	mv	a0,s11
    20a0:	3cc000ef          	jal	ra,246c <output_hash>
    20a4:	00812783          	lw	a5,8(sp)
    20a8:	38a79e63          	bne	a5,a0,2444 <main+0x13e0>
    20ac:	56c000ef          	jal	ra,2618 <game_hash.constprop.0>
    20b0:	39851a63          	bne	a0,s8,2444 <main+0x13e0>
    20b4:	018ca783          	lw	a5,24(s9) # a00018 <__freertos_irq_stack_top+0x9e91a8>
    20b8:	03800713          	li	a4,56
    20bc:	000d2883          	lw	a7,0(s10)
    20c0:	02e787b3          	mul	a5,a5,a4
    20c4:	00a00337          	lui	t1,0xa00
    20c8:	02030313          	addi	t1,t1,32 # a00020 <__freertos_irq_stack_top+0x9e91b0>
    20cc:	05042583          	lw	a1,80(s0)
    20d0:	0dc42683          	lw	a3,220(s0)
    20d4:	04c42503          	lw	a0,76(s0)
    20d8:	0e042703          	lw	a4,224(s0)
    20dc:	0a442603          	lw	a2,164(s0)
    20e0:	01442803          	lw	a6,20(s0)
    20e4:	40a686b3          	sub	a3,a3,a0
    20e8:	006787b3          	add	a5,a5,t1
    20ec:	0117a023          	sw	a7,0(a5)
    20f0:	01412883          	lw	a7,20(sp)
    20f4:	41060633          	sub	a2,a2,a6
    20f8:	40b70733          	sub	a4,a4,a1
    20fc:	0117a223          	sw	a7,4(a5)
    2100:	06c12883          	lw	a7,108(sp)
    2104:	0137a423          	sw	s3,8(a5)
    2108:	0187a623          	sw	s8,12(a5)
    210c:	0117a823          	sw	a7,16(a5)
    2110:	07812883          	lw	a7,120(sp)
    2114:	10c42583          	lw	a1,268(s0)
    2118:	0117aa23          	sw	a7,20(a5)
    211c:	04812883          	lw	a7,72(sp)
    2120:	0117ac23          	sw	a7,24(a5)
    2124:	04412883          	lw	a7,68(sp)
    2128:	0117ae23          	sw	a7,28(a5)
    212c:	0377a023          	sw	s7,32(a5)
    2130:	02c7a223          	sw	a2,36(a5)
    2134:	02d7a423          	sw	a3,40(a5)
    2138:	02e7a623          	sw	a4,44(a5)
    213c:	00812703          	lw	a4,8(sp)
    2140:	02e7a823          	sw	a4,48(a5)
    2144:	10842703          	lw	a4,264(s0)
    2148:	05caa603          	lw	a2,92(s5) # f810105c <__freertos_irq_stack_top+0xf80ea1ec>
    214c:	060aa683          	lw	a3,96(s5)
    2150:	00b76733          	or	a4,a4,a1
    2154:	00c76733          	or	a4,a4,a2
    2158:	00d76733          	or	a4,a4,a3
    215c:	02e7aa23          	sw	a4,52(a5)
    2160:	0347a783          	lw	a5,52(a5)
    2164:	2c079263          	bnez	a5,2428 <main+0x13c4>
    2168:	018ca783          	lw	a5,24(s9)
    216c:	00178793          	addi	a5,a5,1
    2170:	00fcac23          	sw	a5,24(s9)
    2174:	0ff0000f          	fence
    2178:	0000500f          	.word	0x0000500f
    217c:	0ff0000f          	fence
    2180:	00400793          	li	a5,4
    2184:	00148493          	addi	s1,s1,1
    2188:	eaf490e3          	bne	s1,a5,2028 <main+0xfc4>
    218c:	00198993          	addi	s3,s3,1
    2190:	00c00793          	li	a5,12
    2194:	e8f992e3          	bne	s3,a5,2018 <main+0xfb4>
    2198:	01812783          	lw	a5,24(sp)
    219c:	004d0b93          	addi	s7,s10,4
    21a0:	c0fb9ce3          	bne	s7,a5,1db8 <main+0xd54>
    21a4:	00200793          	li	a5,2
    21a8:	00fca423          	sw	a5,8(s9)
    21ac:	0ff0000f          	fence
    21b0:	0000500f          	.word	0x0000500f
    21b4:	0ff0000f          	fence
    21b8:	0000006f          	j	21b8 <main+0x1154>
    21bc:	0ae14b83          	lbu	s7,174(sp)
    21c0:	277b6063          	bltu	s6,s7,2420 <main+0x13bc>
    21c4:	0af14503          	lbu	a0,175(sp)
    21c8:	24ab6c63          	bltu	s6,a0,2420 <main+0x13bc>
    21cc:	000b9463          	bnez	s7,21d4 <main+0x1170>
    21d0:	24051863          	bnez	a0,2420 <main+0x13bc>
    21d4:	08412603          	lw	a2,132(sp)
    21d8:	24060463          	beqz	a2,2420 <main+0x13bc>
    21dc:	08812683          	lw	a3,136(sp)
    21e0:	00010837          	lui	a6,0x10
    21e4:	ffe80793          	addi	a5,a6,-2 # fffe <game_scene.c.f9c8488d+0x9cd6>
    21e8:	fff68713          	addi	a4,a3,-1
    21ec:	22e7ea63          	bltu	a5,a4,2420 <main+0x13bc>
    21f0:	23067863          	bgeu	a2,a6,2420 <main+0x13bc>
    21f4:	08012583          	lw	a1,128(sp)
    21f8:	08c12703          	lw	a4,140(sp)
    21fc:	09012883          	lw	a7,144(sp)
    2200:	00e5e7b3          	or	a5,a1,a4
    2204:	0117e7b3          	or	a5,a5,a7
    2208:	09812883          	lw	a7,152(sp)
    220c:	0117e7b3          	or	a5,a5,a7
    2210:	00f7f793          	andi	a5,a5,15
    2214:	20079663          	bnez	a5,2420 <main+0x13bc>
    2218:	00161793          	slli	a5,a2,0x1
    221c:	20f76263          	bltu	a4,a5,2420 <main+0x13bc>
    2220:	09412783          	lw	a5,148(sp)
    2224:	1ef86e63          	bltu	a6,a5,2420 <main+0x13bc>
    2228:	000b8c63          	beqz	s7,2240 <main+0x11dc>
    222c:	0a012783          	lw	a5,160(sp)
    2230:	0a412803          	lw	a6,164(sp)
    2234:	0107e7b3          	or	a5,a5,a6
    2238:	00f7f793          	andi	a5,a5,15
    223c:	1e079263          	bnez	a5,2420 <main+0x13bc>
    2240:	f81007b7          	lui	a5,0xf8100
    2244:	0dc7a883          	lw	a7,220(a5) # f81000dc <__freertos_irq_stack_top+0xf80e926c>
    2248:	04000813          	li	a6,64
    224c:	1d089a63          	bne	a7,a6,2420 <main+0x13bc>
    2250:	0007a883          	lw	a7,0(a5)
    2254:	32474837          	lui	a6,0x32474
    2258:	34580813          	addi	a6,a6,837 # 32474345 <__freertos_irq_stack_top+0x3245d4d5>
    225c:	1d089263          	bne	a7,a6,2420 <main+0x13bc>
    2260:	0047a803          	lw	a6,4(a5)
    2264:	000507b7          	lui	a5,0x50
    2268:	1af81c63          	bne	a6,a5,2420 <main+0x13bc>
    226c:	0e000893          	li	a7,224
    2270:	000b9463          	bnez	s7,2278 <main+0x1214>
    2274:	06000893          	li	a7,96
    2278:	f8100837          	lui	a6,0xf8100
    227c:	00882783          	lw	a5,8(a6) # f8100008 <__freertos_irq_stack_top+0xf80e9198>
    2280:	0117f7b3          	and	a5,a5,a7
    2284:	18f89e63          	bne	a7,a5,2420 <main+0x13bc>
    2288:	18051c63          	bnez	a0,2420 <main+0x13bc>
    228c:	08882503          	lw	a0,136(a6)
    2290:	00800793          	li	a5,8
    2294:	40a787b3          	sub	a5,a5,a0
    2298:	160b9863          	bnez	s7,2408 <main+0x13a4>
    229c:	00100513          	li	a0,1
    22a0:	18f57063          	bgeu	a0,a5,2420 <main+0x13bc>
    22a4:	0ac15783          	lhu	a5,172(sp)
    22a8:	04c10813          	addi	a6,sp,76
    22ac:	f8100537          	lui	a0,0xf8100
    22b0:	03112223          	sw	a7,36(sp)
    22b4:	258000ef          	jal	ra,250c <engine_fill_submit>
    22b8:	02412883          	lw	a7,36(sp)
    22bc:	16051263          	bnez	a0,2420 <main+0x13bc>
    22c0:	f81007b7          	lui	a5,0xf8100
    22c4:	0dc7a683          	lw	a3,220(a5) # f81000dc <__freertos_irq_stack_top+0xf80e926c>
    22c8:	04000713          	li	a4,64
    22cc:	14e69a63          	bne	a3,a4,2420 <main+0x13bc>
    22d0:	0007a683          	lw	a3,0(a5)
    22d4:	32474737          	lui	a4,0x32474
    22d8:	34570713          	addi	a4,a4,837 # 32474345 <__freertos_irq_stack_top+0x3245d4d5>
    22dc:	14e69263          	bne	a3,a4,2420 <main+0x13bc>
    22e0:	0047a683          	lw	a3,4(a5)
    22e4:	00050737          	lui	a4,0x50
    22e8:	12e69c63          	bne	a3,a4,2420 <main+0x13bc>
    22ec:	0087a703          	lw	a4,8(a5)
    22f0:	00e8f733          	and	a4,a7,a4
    22f4:	12e89663          	bne	a7,a4,2420 <main+0x13bc>
    22f8:	0887a683          	lw	a3,136(a5)
    22fc:	00800713          	li	a4,8
    2300:	12e68063          	beq	a3,a4,2420 <main+0x13bc>
    2304:	01703bb3          	snez	s7,s7
    2308:	005b8b93          	addi	s7,s7,5
    230c:	0177a823          	sw	s7,16(a5)
    2310:	08012683          	lw	a3,128(sp)
    2314:	0ac15703          	lhu	a4,172(sp)
    2318:	00d7ac23          	sw	a3,24(a5)
    231c:	08c12683          	lw	a3,140(sp)
    2320:	02d7a423          	sw	a3,40(a5)
    2324:	08412683          	lw	a3,132(sp)
    2328:	04d7a823          	sw	a3,80(a5)
    232c:	08812683          	lw	a3,136(sp)
    2330:	04d7aa23          	sw	a3,84(a5)
    2334:	02e7a623          	sw	a4,44(a5)
    2338:	09012703          	lw	a4,144(sp)
    233c:	08e7a623          	sw	a4,140(a5)
    2340:	09412703          	lw	a4,148(sp)
    2344:	08e7a823          	sw	a4,144(a5)
    2348:	09812703          	lw	a4,152(sp)
    234c:	08e7aa23          	sw	a4,148(a5)
    2350:	09c12703          	lw	a4,156(sp)
    2354:	08e7ac23          	sw	a4,152(a5)
    2358:	0a012703          	lw	a4,160(sp)
    235c:	08e7ae23          	sw	a4,156(a5)
    2360:	0a412703          	lw	a4,164(sp)
    2364:	0ae7a023          	sw	a4,160(a5)
    2368:	0a812703          	lw	a4,168(sp)
    236c:	0ae7a223          	sw	a4,164(a5)
    2370:	0c07a623          	sw	zero,204(a5)
    2374:	0ff0000f          	fence
    2378:	00100713          	li	a4,1
    237c:	02e7a823          	sw	a4,48(a5)
    2380:	0ff0000f          	fence
    2384:	0347a783          	lw	a5,52(a5)
    2388:	f8b0c737          	lui	a4,0xf8b0c
    238c:	002dfd93          	andi	s11,s11,2
    2390:	04f12023          	sw	a5,64(sp)
    2394:	ff872b83          	lw	s7,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af5188>
    2398:	009005b7          	lui	a1,0x900
    239c:	000d9463          	bnez	s11,23a4 <main+0x1340>
    23a0:	f81085b7          	lui	a1,0xf8108
    23a4:	04410693          	addi	a3,sp,68
    23a8:	04810613          	addi	a2,sp,72
    23ac:	05010513          	addi	a0,sp,80
    23b0:	02f12223          	sw	a5,36(sp)
    23b4:	2d9000ef          	jal	ra,2e8c <build>
    23b8:	f8b0c737          	lui	a4,0xf8b0c
    23bc:	ff872703          	lw	a4,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af5188>
    23c0:	8b818593          	addi	a1,gp,-1864 # 3d98 <after>
    23c4:	f8102537          	lui	a0,0xf8102
    23c8:	41770bb3          	sub	s7,a4,s7
    23cc:	1f8000ef          	jal	ra,25c4 <platform_snapshot>
    23d0:	02412783          	lw	a5,36(sp)
    23d4:	05010d93          	addi	s11,sp,80
    23d8:	f8100737          	lui	a4,0xf8100
    23dc:	03872683          	lw	a3,56(a4) # f8100038 <__freertos_irq_stack_top+0xf80e91c8>
    23e0:	40f686b3          	sub	a3,a3,a5
    23e4:	fe06cce3          	bltz	a3,23dc <main+0x1378>
    23e8:	0ff0000f          	fence
    23ec:	08472683          	lw	a3,132(a4)
    23f0:	08072703          	lw	a4,128(a4)
    23f4:	c8068ee3          	beqz	a3,2090 <main+0x102c>
    23f8:	40e787b3          	sub	a5,a5,a4
    23fc:	c807cae3          	bltz	a5,2090 <main+0x102c>
    2400:	00900513          	li	a0,9
    2404:	048000ef          	jal	ra,244c <fail>
    2408:	00078c63          	beqz	a5,2420 <main+0x13bc>
    240c:	0a012783          	lw	a5,160(sp)
    2410:	0a412703          	lw	a4,164(sp)
    2414:	00e7e7b3          	or	a5,a5,a4
    2418:	00f7f793          	andi	a5,a5,15
    241c:	ea0782e3          	beqz	a5,22c0 <main+0x125c>
    2420:	00800513          	li	a0,8
    2424:	028000ef          	jal	ra,244c <fail>
    2428:	00b00513          	li	a0,11
    242c:	020000ef          	jal	ra,244c <fail>
    2430:	01092e23          	sw	a6,28(s2)
    2434:	03a91a23          	sh	s10,52(s2)
    2438:	03b91b23          	sh	s11,54(s2)
    243c:	00700513          	li	a0,7
    2440:	00c000ef          	jal	ra,244c <fail>
    2444:	00a00513          	li	a0,10
    2448:	004000ef          	jal	ra,244c <fail>

0000244c <fail>:
    244c:	00a007b7          	lui	a5,0xa00
    2450:	00a7a623          	sw	a0,12(a5) # a0000c <__freertos_irq_stack_top+0x9e919c>
    2454:	00300713          	li	a4,3
    2458:	00e7a423          	sw	a4,8(a5)
    245c:	0ff0000f          	fence
    2460:	0000500f          	.word	0x0000500f
    2464:	0ff0000f          	fence
    2468:	0000006f          	j	2468 <fail+0x1c>

0000246c <output_hash>:
    246c:	01c52683          	lw	a3,28(a0) # f810201c <__freertos_irq_stack_top+0xf80eb1ac>
    2470:	01852703          	lw	a4,24(a0)
    2474:	00050593          	mv	a1,a0
    2478:	00469693          	slli	a3,a3,0x4
    247c:	08068263          	beqz	a3,2500 <output_hash+0x94>
    2480:	811ca7b7          	lui	a5,0x811ca
    2484:	01000637          	lui	a2,0x1000
    2488:	00d706b3          	add	a3,a4,a3
    248c:	dc578513          	addi	a0,a5,-571 # 811c9dc5 <__freertos_irq_stack_top+0x811b2f55>
    2490:	19360613          	addi	a2,a2,403 # 1000193 <__freertos_irq_stack_top+0xfe9323>
    2494:	00074783          	lbu	a5,0(a4)
    2498:	00170713          	addi	a4,a4,1
    249c:	00a7c533          	xor	a0,a5,a0
    24a0:	02c50533          	mul	a0,a0,a2
    24a4:	fee698e3          	bne	a3,a4,2494 <output_hash+0x28>
    24a8:	0205a783          	lw	a5,32(a1) # f8108020 <__freertos_irq_stack_top+0xf80f11b0>
    24ac:	010006b7          	lui	a3,0x1000
    24b0:	19368693          	addi	a3,a3,403 # 1000193 <__freertos_irq_stack_top+0xfe9323>
    24b4:	78078613          	addi	a2,a5,1920
    24b8:	0007c703          	lbu	a4,0(a5)
    24bc:	00178793          	addi	a5,a5,1
    24c0:	00a74533          	xor	a0,a4,a0
    24c4:	02d50533          	mul	a0,a0,a3
    24c8:	fef618e3          	bne	a2,a5,24b8 <output_hash+0x4c>
    24cc:	0285a683          	lw	a3,40(a1)
    24d0:	0245a783          	lw	a5,36(a1)
    24d4:	00269693          	slli	a3,a3,0x2
    24d8:	02068263          	beqz	a3,24fc <output_hash+0x90>
    24dc:	01000637          	lui	a2,0x1000
    24e0:	00d786b3          	add	a3,a5,a3
    24e4:	19360613          	addi	a2,a2,403 # 1000193 <__freertos_irq_stack_top+0xfe9323>
    24e8:	0007c703          	lbu	a4,0(a5)
    24ec:	00178793          	addi	a5,a5,1
    24f0:	00a74533          	xor	a0,a4,a0
    24f4:	02c50533          	mul	a0,a0,a2
    24f8:	fef698e3          	bne	a3,a5,24e8 <output_hash+0x7c>
    24fc:	00008067          	ret
    2500:	811ca7b7          	lui	a5,0x811ca
    2504:	dc578513          	addi	a0,a5,-571 # 811c9dc5 <__freertos_irq_stack_top+0x811b2f55>
    2508:	fa1ff06f          	j	24a8 <output_hash+0x3c>

0000250c <engine_fill_submit>:
    250c:	00052303          	lw	t1,0(a0)
    2510:	324748b7          	lui	a7,0x32474
    2514:	34588893          	addi	a7,a7,837 # 32474345 <__freertos_irq_stack_top+0x3245d4d5>
    2518:	09131e63          	bne	t1,a7,25b4 <engine_fill_submit+0xa8>
    251c:	00452303          	lw	t1,4(a0)
    2520:	000508b7          	lui	a7,0x50
    2524:	09131863          	bne	t1,a7,25b4 <engine_fill_submit+0xa8>
    2528:	00852883          	lw	a7,8(a0)
    252c:	01100313          	li	t1,17
    2530:	0118f893          	andi	a7,a7,17
    2534:	08689063          	bne	a7,t1,25b4 <engine_fill_submit+0xa8>
    2538:	00c52883          	lw	a7,12(a0)
    253c:	0028f893          	andi	a7,a7,2
    2540:	06089e63          	bnez	a7,25bc <engine_fill_submit+0xb0>
    2544:	00100893          	li	a7,1
    2548:	01152823          	sw	a7,16(a0)
    254c:	00052a23          	sw	zero,20(a0)
    2550:	02052223          	sw	zero,36(a0)
    2554:	04052c23          	sw	zero,88(a0)
    2558:	04052e23          	sw	zero,92(a0)
    255c:	06052423          	sw	zero,104(a0)
    2560:	06052623          	sw	zero,108(a0)
    2564:	00b52c23          	sw	a1,24(a0)
    2568:	02e52423          	sw	a4,40(a0)
    256c:	04c52823          	sw	a2,80(a0)
    2570:	04d52a23          	sw	a3,84(a0)
    2574:	06052023          	sw	zero,96(a0)
    2578:	06052223          	sw	zero,100(a0)
    257c:	00c52e23          	sw	a2,28(a0)
    2580:	02d52023          	sw	a3,32(a0)
    2584:	02f52623          	sw	a5,44(a0)
    2588:	06052823          	sw	zero,112(a0)
    258c:	0ff00793          	li	a5,255
    2590:	06f52a23          	sw	a5,116(a0)
    2594:	06052c23          	sw	zero,120(a0)
    2598:	0ff0000f          	fence
    259c:	03152823          	sw	a7,48(a0)
    25a0:	0ff0000f          	fence
    25a4:	03452783          	lw	a5,52(a0)
    25a8:	00000513          	li	a0,0
    25ac:	00f82023          	sw	a5,0(a6)
    25b0:	00008067          	ret
    25b4:	ffd00513          	li	a0,-3
    25b8:	00008067          	ret
    25bc:	fff00513          	li	a0,-1
    25c0:	00008067          	ret

000025c4 <platform_snapshot>:
    25c4:	00100793          	li	a5,1
    25c8:	02f52823          	sw	a5,48(a0)
    25cc:	0ff0000f          	fence
    25d0:	03852703          	lw	a4,56(a0)
    25d4:	0f050693          	addi	a3,a0,240
    25d8:	01058793          	addi	a5,a1,16
    25dc:	00e5a423          	sw	a4,8(a1)
    25e0:	03c52803          	lw	a6,60(a0)
    25e4:	04052603          	lw	a2,64(a0)
    25e8:	04452703          	lw	a4,68(a0)
    25ec:	40b686b3          	sub	a3,a3,a1
    25f0:	00c5a223          	sw	a2,4(a1)
    25f4:	0105a023          	sw	a6,0(a1)
    25f8:	00e5a623          	sw	a4,12(a1)
    25fc:	09058613          	addi	a2,a1,144
    2600:	00f68733          	add	a4,a3,a5
    2604:	00072703          	lw	a4,0(a4)
    2608:	00478793          	addi	a5,a5,4
    260c:	fee7ae23          	sw	a4,-4(a5)
    2610:	fec798e3          	bne	a5,a2,2600 <platform_snapshot+0x3c>
    2614:	00008067          	ret

00002618 <game_hash.constprop.0>:
    2618:	f3010113          	addi	sp,sp,-208
    261c:	0b612a23          	sw	s6,180(sp)
    2620:	00004b37          	lui	s6,0x4
    2624:	e28b0293          	addi	t0,s6,-472 # 3e28 <game>
    2628:	00012737          	lui	a4,0x12
    262c:	00e28733          	add	a4,t0,a4
    2630:	00072583          	lw	a1,0(a4) # 12000 <game_scene.c.f9c8488d+0xbcd8>
    2634:	811ca637          	lui	a2,0x811ca
    2638:	dc560613          	addi	a2,a2,-571 # 811c9dc5 <__freertos_irq_stack_top+0x811b2f55>
    263c:	0ff5f693          	zext.b	a3,a1
    2640:	010007b7          	lui	a5,0x1000
    2644:	19378793          	addi	a5,a5,403 # 1000193 <__freertos_irq_stack_top+0xfe9323>
    2648:	00c6c6b3          	xor	a3,a3,a2
    264c:	02f686b3          	mul	a3,a3,a5
    2650:	0085de13          	srli	t3,a1,0x8
    2654:	0ffe7e13          	zext.b	t3,t3
    2658:	0105d613          	srli	a2,a1,0x10
    265c:	0ff67613          	zext.b	a2,a2
    2660:	0185d893          	srli	a7,a1,0x18
    2664:	00472803          	lw	a6,4(a4)
    2668:	0b512c23          	sw	s5,184(sp)
    266c:	00872503          	lw	a0,8(a4)
    2670:	0ff87313          	zext.b	t1,a6
    2674:	01c6c6b3          	xor	a3,a3,t3
    2678:	02f686b3          	mul	a3,a3,a5
    267c:	00885a93          	srli	s5,a6,0x8
    2680:	0ffafa93          	zext.b	s5,s5
    2684:	01085f93          	srli	t6,a6,0x10
    2688:	0fffff93          	zext.b	t6,t6
    268c:	01885813          	srli	a6,a6,0x18
    2690:	0ba12223          	sw	s10,164(sp)
    2694:	0ff57d13          	zext.b	s10,a0
    2698:	0c812623          	sw	s0,204(sp)
    269c:	0b412e23          	sw	s4,188(sp)
    26a0:	00d646b3          	xor	a3,a2,a3
    26a4:	02f686b3          	mul	a3,a3,a5
    26a8:	01872403          	lw	s0,24(a4)
    26ac:	00855a13          	srli	s4,a0,0x8
    26b0:	0ffa7a13          	zext.b	s4,s4
    26b4:	01c72383          	lw	t2,28(a4)
    26b8:	0bb12023          	sw	s11,160(sp)
    26bc:	0ff47d93          	zext.b	s11,s0
    26c0:	01b12823          	sw	s11,16(sp)
    26c4:	00845d93          	srli	s11,s0,0x8
    26c8:	01072603          	lw	a2,16(a4)
    26cc:	00d8c8b3          	xor	a7,a7,a3
    26d0:	02f888b3          	mul	a7,a7,a5
    26d4:	01055f13          	srli	t5,a0,0x10
    26d8:	0fff7f13          	zext.b	t5,t5
    26dc:	0d212223          	sw	s2,196(sp)
    26e0:	0b812623          	sw	s8,172(sp)
    26e4:	00865913          	srli	s2,a2,0x8
    26e8:	0ff67c13          	zext.b	s8,a2
    26ec:	01065e13          	srli	t3,a2,0x10
    26f0:	01865613          	srli	a2,a2,0x18
    26f4:	0c912423          	sw	s1,200(sp)
    26f8:	0068c8b3          	xor	a7,a7,t1
    26fc:	02f888b3          	mul	a7,a7,a5
    2700:	0d312023          	sw	s3,192(sp)
    2704:	0b712823          	sw	s7,176(sp)
    2708:	0b912423          	sw	s9,168(sp)
    270c:	00c12423          	sw	a2,8(sp)
    2710:	00c72583          	lw	a1,12(a4)
    2714:	01472683          	lw	a3,20(a4)
    2718:	01855513          	srli	a0,a0,0x18
    271c:	0ff5fc93          	zext.b	s9,a1
    2720:	0085d993          	srli	s3,a1,0x8
    2724:	0158c8b3          	xor	a7,a7,s5
    2728:	02f888b3          	mul	a7,a7,a5
    272c:	01045a93          	srli	s5,s0,0x10
    2730:	01845413          	srli	s0,s0,0x18
    2734:	00812c23          	sw	s0,24(sp)
    2738:	0ff3f413          	zext.b	s0,t2
    273c:	0ffafa93          	zext.b	s5,s5
    2740:	00812e23          	sw	s0,28(sp)
    2744:	0083d413          	srli	s0,t2,0x8
    2748:	01512a23          	sw	s5,20(sp)
    274c:	0ff47a93          	zext.b	s5,s0
    2750:	011fc8b3          	xor	a7,t6,a7
    2754:	02f888b3          	mul	a7,a7,a5
    2758:	0103d413          	srli	s0,t2,0x10
    275c:	0ff47413          	zext.b	s0,s0
    2760:	02812223          	sw	s0,36(sp)
    2764:	02072403          	lw	s0,32(a4)
    2768:	0183d393          	srli	t2,t2,0x18
    276c:	02712423          	sw	t2,40(sp)
    2770:	02472383          	lw	t2,36(a4)
    2774:	03512023          	sw	s5,32(sp)
    2778:	0ff47a93          	zext.b	s5,s0
    277c:	01184833          	xor	a6,a6,a7
    2780:	02f80833          	mul	a6,a6,a5
    2784:	03512623          	sw	s5,44(sp)
    2788:	00845a93          	srli	s5,s0,0x8
    278c:	0ff3f893          	zext.b	a7,t2
    2790:	0ffafa93          	zext.b	s5,s5
    2794:	02872f83          	lw	t6,40(a4)
    2798:	03512823          	sw	s5,48(sp)
    279c:	03112c23          	sw	a7,56(sp)
    27a0:	0083d893          	srli	a7,t2,0x8
    27a4:	0ff8f893          	zext.b	a7,a7
    27a8:	01a84833          	xor	a6,a6,s10
    27ac:	02f80833          	mul	a6,a6,a5
    27b0:	03112e23          	sw	a7,60(sp)
    27b4:	0103d893          	srli	a7,t2,0x10
    27b8:	0183d393          	srli	t2,t2,0x18
    27bc:	04712223          	sw	t2,68(sp)
    27c0:	0ffff393          	zext.b	t2,t6
    27c4:	0ff8f893          	zext.b	a7,a7
    27c8:	04712423          	sw	t2,72(sp)
    27cc:	02c72383          	lw	t2,44(a4)
    27d0:	05112023          	sw	a7,64(sp)
    27d4:	01484833          	xor	a6,a6,s4
    27d8:	02f80833          	mul	a6,a6,a5
    27dc:	008fd893          	srli	a7,t6,0x8
    27e0:	01045a93          	srli	s5,s0,0x10
    27e4:	0ff8f893          	zext.b	a7,a7
    27e8:	01845413          	srli	s0,s0,0x18
    27ec:	02812a23          	sw	s0,52(sp)
    27f0:	05112623          	sw	a7,76(sp)
    27f4:	0ff3f413          	zext.b	s0,t2
    27f8:	010fd893          	srli	a7,t6,0x10
    27fc:	018fdf93          	srli	t6,t6,0x18
    2800:	010f4f33          	xor	t5,t5,a6
    2804:	02ff0f33          	mul	t5,t5,a5
    2808:	05f12823          	sw	t6,80(sp)
    280c:	04812a23          	sw	s0,84(sp)
    2810:	03072f83          	lw	t6,48(a4)
    2814:	0083d413          	srli	s0,t2,0x8
    2818:	0ff47413          	zext.b	s0,s0
    281c:	04812c23          	sw	s0,88(sp)
    2820:	0103d413          	srli	s0,t2,0x10
    2824:	0183d393          	srli	t2,t2,0x18
    2828:	04712e23          	sw	t2,92(sp)
    282c:	01e54533          	xor	a0,a0,t5
    2830:	02f50533          	mul	a0,a0,a5
    2834:	0ffff393          	zext.b	t2,t6
    2838:	06712023          	sw	t2,96(sp)
    283c:	008fd393          	srli	t2,t6,0x8
    2840:	0ff3f393          	zext.b	t2,t2
    2844:	0ff47a13          	zext.b	s4,s0
    2848:	06712223          	sw	t2,100(sp)
    284c:	03875403          	lhu	s0,56(a4)
    2850:	010fd393          	srli	t2,t6,0x10
    2854:	0ff3f393          	zext.b	t2,t2
    2858:	06712423          	sw	t2,104(sp)
    285c:	03a75383          	lhu	t2,58(a4)
    2860:	0ff47f13          	zext.b	t5,s0
    2864:	07e12823          	sw	t5,112(sp)
    2868:	00845f13          	srli	t5,s0,0x8
    286c:	07e12a23          	sw	t5,116(sp)
    2870:	0ff3ff13          	zext.b	t5,t2
    2874:	07e12c23          	sw	t5,120(sp)
    2878:	01954533          	xor	a0,a0,s9
    287c:	0083df13          	srli	t5,t2,0x8
    2880:	04074603          	lbu	a2,64(a4)
    2884:	03c75383          	lhu	t2,60(a4)
    2888:	02f50533          	mul	a0,a0,a5
    288c:	07e12e23          	sw	t5,124(sp)
    2890:	03e75f03          	lhu	t5,62(a4)
    2894:	0083d413          	srli	s0,t2,0x8
    2898:	018fdf93          	srli	t6,t6,0x18
    289c:	08c12623          	sw	a2,140(sp)
    28a0:	0fff7c93          	zext.b	s9,t5
    28a4:	0ff3f613          	zext.b	a2,t2
    28a8:	008f5f13          	srli	t5,t5,0x8
    28ac:	0ff8fd13          	zext.b	s10,a7
    28b0:	07f12623          	sw	t6,108(sp)
    28b4:	03475883          	lhu	a7,52(a4)
    28b8:	03675f83          	lhu	t6,54(a4)
    28bc:	08812223          	sw	s0,132(sp)
    28c0:	09e12423          	sw	t5,136(sp)
    28c4:	08c12023          	sw	a2,128(sp)
    28c8:	04174603          	lbu	a2,65(a4)
    28cc:	04274383          	lbu	t2,66(a4)
    28d0:	04374403          	lbu	s0,67(a4)
    28d4:	0ff9f993          	zext.b	s3,s3
    28d8:	08712a23          	sw	t2,148(sp)
    28dc:	04475383          	lhu	t2,68(a4)
    28e0:	04674703          	lbu	a4,70(a4)
    28e4:	0105de93          	srli	t4,a1,0x10
    28e8:	0ffefe93          	zext.b	t4,t4
    28ec:	08e12e23          	sw	a4,156(sp)
    28f0:	01354733          	xor	a4,a0,s3
    28f4:	02f70733          	mul	a4,a4,a5
    28f8:	0185d593          	srli	a1,a1,0x18
    28fc:	0ff97913          	zext.b	s2,s2
    2900:	0ffe7e13          	zext.b	t3,t3
    2904:	08c12823          	sw	a2,144(sp)
    2908:	00812603          	lw	a2,8(sp)
    290c:	0ff6fb93          	zext.b	s7,a3
    2910:	0086d493          	srli	s1,a3,0x8
    2914:	0ff4f493          	zext.b	s1,s1
    2918:	0106d313          	srli	t1,a3,0x10
    291c:	00eec733          	xor	a4,t4,a4
    2920:	02f70733          	mul	a4,a4,a5
    2924:	0ff37313          	zext.b	t1,t1
    2928:	0186d693          	srli	a3,a3,0x18
    292c:	0ffdfd93          	zext.b	s11,s11
    2930:	0ffafa93          	zext.b	s5,s5
    2934:	e28b0b13          	addi	s6,s6,-472
    2938:	08812c23          	sw	s0,152(sp)
    293c:	01612623          	sw	s6,12(sp)
    2940:	3ee6b837          	lui	a6,0x3ee6b
    2944:	34b80813          	addi	a6,a6,843 # 3ee6b34b <__freertos_irq_stack_top+0x3ee544db>
    2948:	00e5c733          	xor	a4,a1,a4
    294c:	02f70733          	mul	a4,a4,a5
    2950:	502c4f37          	lui	t5,0x502c4
    2954:	f11f0f13          	addi	t5,t5,-239 # 502c3f11 <__freertos_irq_stack_top+0x502ad0a1>
    2958:	0ff3f513          	zext.b	a0,t2
    295c:	0083d993          	srli	s3,t2,0x8
    2960:	00010437          	lui	s0,0x10
    2964:	000043b7          	lui	t2,0x4
    2968:	01040413          	addi	s0,s0,16 # 10010 <game_scene.c.f9c8488d+0x9ce8>
    296c:	e3838393          	addi	t2,t2,-456 # 3e38 <game+0x10>
    2970:	00828433          	add	s0,t0,s0
    2974:	01874733          	xor	a4,a4,s8
    2978:	02f70733          	mul	a4,a4,a5
    297c:	01274733          	xor	a4,a4,s2
    2980:	02f70733          	mul	a4,a4,a5
    2984:	00ee4733          	xor	a4,t3,a4
    2988:	02f70733          	mul	a4,a4,a5
    298c:	00e64733          	xor	a4,a2,a4
    2990:	02f70733          	mul	a4,a4,a5
    2994:	0ffff613          	zext.b	a2,t6
    2998:	01774733          	xor	a4,a4,s7
    299c:	02f70733          	mul	a4,a4,a5
    29a0:	00974733          	xor	a4,a4,s1
    29a4:	02f70733          	mul	a4,a4,a5
    29a8:	00e34733          	xor	a4,t1,a4
    29ac:	02f70733          	mul	a4,a4,a5
    29b0:	00e6c733          	xor	a4,a3,a4
    29b4:	02f70733          	mul	a4,a4,a5
    29b8:	01012683          	lw	a3,16(sp)
    29bc:	00d74733          	xor	a4,a4,a3
    29c0:	02f70733          	mul	a4,a4,a5
    29c4:	01412683          	lw	a3,20(sp)
    29c8:	01b74733          	xor	a4,a4,s11
    29cc:	02f70733          	mul	a4,a4,a5
    29d0:	00e6c733          	xor	a4,a3,a4
    29d4:	02f70733          	mul	a4,a4,a5
    29d8:	01812683          	lw	a3,24(sp)
    29dc:	00e6c733          	xor	a4,a3,a4
    29e0:	02f70733          	mul	a4,a4,a5
    29e4:	01c12683          	lw	a3,28(sp)
    29e8:	00d74733          	xor	a4,a4,a3
    29ec:	02f70733          	mul	a4,a4,a5
    29f0:	02012683          	lw	a3,32(sp)
    29f4:	00d74733          	xor	a4,a4,a3
    29f8:	02f70733          	mul	a4,a4,a5
    29fc:	02412683          	lw	a3,36(sp)
    2a00:	00e6c733          	xor	a4,a3,a4
    2a04:	02f70733          	mul	a4,a4,a5
    2a08:	02812683          	lw	a3,40(sp)
    2a0c:	00e6c733          	xor	a4,a3,a4
    2a10:	02f70733          	mul	a4,a4,a5
    2a14:	02c12683          	lw	a3,44(sp)
    2a18:	00d74733          	xor	a4,a4,a3
    2a1c:	02f70733          	mul	a4,a4,a5
    2a20:	03012683          	lw	a3,48(sp)
    2a24:	00d74733          	xor	a4,a4,a3
    2a28:	02f70733          	mul	a4,a4,a5
    2a2c:	03412683          	lw	a3,52(sp)
    2a30:	00eac733          	xor	a4,s5,a4
    2a34:	02f70733          	mul	a4,a4,a5
    2a38:	00e6c733          	xor	a4,a3,a4
    2a3c:	02f70733          	mul	a4,a4,a5
    2a40:	03812683          	lw	a3,56(sp)
    2a44:	00d74733          	xor	a4,a4,a3
    2a48:	02f70733          	mul	a4,a4,a5
    2a4c:	03c12683          	lw	a3,60(sp)
    2a50:	00d74733          	xor	a4,a4,a3
    2a54:	02f70733          	mul	a4,a4,a5
    2a58:	04012683          	lw	a3,64(sp)
    2a5c:	00e6c733          	xor	a4,a3,a4
    2a60:	02f70733          	mul	a4,a4,a5
    2a64:	04412683          	lw	a3,68(sp)
    2a68:	00e6c733          	xor	a4,a3,a4
    2a6c:	02f70733          	mul	a4,a4,a5
    2a70:	04812683          	lw	a3,72(sp)
    2a74:	00d74733          	xor	a4,a4,a3
    2a78:	02f70733          	mul	a4,a4,a5
    2a7c:	04c12683          	lw	a3,76(sp)
    2a80:	00d74733          	xor	a4,a4,a3
    2a84:	02f70733          	mul	a4,a4,a5
    2a88:	05012683          	lw	a3,80(sp)
    2a8c:	00ed4733          	xor	a4,s10,a4
    2a90:	02f70733          	mul	a4,a4,a5
    2a94:	00e6c733          	xor	a4,a3,a4
    2a98:	02f70733          	mul	a4,a4,a5
    2a9c:	05412683          	lw	a3,84(sp)
    2aa0:	00d74733          	xor	a4,a4,a3
    2aa4:	02f70733          	mul	a4,a4,a5
    2aa8:	05812683          	lw	a3,88(sp)
    2aac:	00d74733          	xor	a4,a4,a3
    2ab0:	02f70733          	mul	a4,a4,a5
    2ab4:	05c12683          	lw	a3,92(sp)
    2ab8:	00ea4733          	xor	a4,s4,a4
    2abc:	02f70733          	mul	a4,a4,a5
    2ac0:	00e6c733          	xor	a4,a3,a4
    2ac4:	02f70733          	mul	a4,a4,a5
    2ac8:	06012683          	lw	a3,96(sp)
    2acc:	00d74733          	xor	a4,a4,a3
    2ad0:	02f70733          	mul	a4,a4,a5
    2ad4:	06412683          	lw	a3,100(sp)
    2ad8:	00d74733          	xor	a4,a4,a3
    2adc:	02f70733          	mul	a4,a4,a5
    2ae0:	06812683          	lw	a3,104(sp)
    2ae4:	00e6c733          	xor	a4,a3,a4
    2ae8:	02f70733          	mul	a4,a4,a5
    2aec:	06c12683          	lw	a3,108(sp)
    2af0:	00e6c733          	xor	a4,a3,a4
    2af4:	02f70733          	mul	a4,a4,a5
    2af8:	0ff8f693          	zext.b	a3,a7
    2afc:	00d74733          	xor	a4,a4,a3
    2b00:	02f70733          	mul	a4,a4,a5
    2b04:	0088d693          	srli	a3,a7,0x8
    2b08:	00d74733          	xor	a4,a4,a3
    2b0c:	03070733          	mul	a4,a4,a6
    2b10:	07012683          	lw	a3,112(sp)
    2b14:	00c74733          	xor	a4,a4,a2
    2b18:	02f70733          	mul	a4,a4,a5
    2b1c:	008fd613          	srli	a2,t6,0x8
    2b20:	00c74733          	xor	a4,a4,a2
    2b24:	03070733          	mul	a4,a4,a6
    2b28:	08c12603          	lw	a2,140(sp)
    2b2c:	00d74733          	xor	a4,a4,a3
    2b30:	02f70733          	mul	a4,a4,a5
    2b34:	07412683          	lw	a3,116(sp)
    2b38:	00d74733          	xor	a4,a4,a3
    2b3c:	03070733          	mul	a4,a4,a6
    2b40:	07812683          	lw	a3,120(sp)
    2b44:	00d74733          	xor	a4,a4,a3
    2b48:	02f70733          	mul	a4,a4,a5
    2b4c:	07c12683          	lw	a3,124(sp)
    2b50:	00d74733          	xor	a4,a4,a3
    2b54:	03070733          	mul	a4,a4,a6
    2b58:	08012683          	lw	a3,128(sp)
    2b5c:	00d74733          	xor	a4,a4,a3
    2b60:	02f70733          	mul	a4,a4,a5
    2b64:	08412683          	lw	a3,132(sp)
    2b68:	00d74733          	xor	a4,a4,a3
    2b6c:	03070733          	mul	a4,a4,a6
    2b70:	08812683          	lw	a3,136(sp)
    2b74:	00ecc733          	xor	a4,s9,a4
    2b78:	02f70733          	mul	a4,a4,a5
    2b7c:	00d74733          	xor	a4,a4,a3
    2b80:	03070733          	mul	a4,a4,a6
    2b84:	09412683          	lw	a3,148(sp)
    2b88:	00c74733          	xor	a4,a4,a2
    2b8c:	03e70733          	mul	a4,a4,t5
    2b90:	09012603          	lw	a2,144(sp)
    2b94:	00c74733          	xor	a4,a4,a2
    2b98:	03e70733          	mul	a4,a4,t5
    2b9c:	00d74733          	xor	a4,a4,a3
    2ba0:	03e70733          	mul	a4,a4,t5
    2ba4:	09812683          	lw	a3,152(sp)
    2ba8:	00d74733          	xor	a4,a4,a3
    2bac:	03e70733          	mul	a4,a4,t5
    2bb0:	00a74533          	xor	a0,a4,a0
    2bb4:	02f50533          	mul	a0,a0,a5
    2bb8:	09c12703          	lw	a4,156(sp)
    2bbc:	01354533          	xor	a0,a0,s3
    2bc0:	03050533          	mul	a0,a0,a6
    2bc4:	00e54533          	xor	a0,a0,a4
    2bc8:	03e50533          	mul	a0,a0,t5
    2bcc:	0003a603          	lw	a2,0(t2)
    2bd0:	00e3c583          	lbu	a1,14(t2)
    2bd4:	02038393          	addi	t2,t2,32
    2bd8:	0ff67693          	zext.b	a3,a2
    2bdc:	00a6c6b3          	xor	a3,a3,a0
    2be0:	00865513          	srli	a0,a2,0x8
    2be4:	0ff57513          	zext.b	a0,a0
    2be8:	01065713          	srli	a4,a2,0x10
    2bec:	0ff77713          	zext.b	a4,a4
    2bf0:	02f686b3          	mul	a3,a3,a5
    2bf4:	01865613          	srli	a2,a2,0x18
    2bf8:	00a6c6b3          	xor	a3,a3,a0
    2bfc:	02f686b3          	mul	a3,a3,a5
    2c00:	00d74733          	xor	a4,a4,a3
    2c04:	02f70733          	mul	a4,a4,a5
    2c08:	00c74733          	xor	a4,a4,a2
    2c0c:	02f70733          	mul	a4,a4,a5
    2c10:	00e5c733          	xor	a4,a1,a4
    2c14:	03e70533          	mul	a0,a4,t5
    2c18:	fa839ae3          	bne	t2,s0,2bcc <game_hash.constprop.0+0x5b4>
    2c1c:	040f8863          	beqz	t6,2c6c <game_hash.constprop.0+0x654>
    2c20:	00011637          	lui	a2,0x11
    2c24:	00c28633          	add	a2,t0,a2
    2c28:	001f9f93          	slli	t6,t6,0x1
    2c2c:	000156b7          	lui	a3,0x15
    2c30:	01000837          	lui	a6,0x1000
    2c34:	3ee6b5b7          	lui	a1,0x3ee6b
    2c38:	e2868693          	addi	a3,a3,-472 # 14e28 <game_scene.c.f9c8488d+0xeb00>
    2c3c:	01f60633          	add	a2,a2,t6
    2c40:	19380813          	addi	a6,a6,403 # 1000193 <__freertos_irq_stack_top+0xfe9323>
    2c44:	34b58593          	addi	a1,a1,843 # 3ee6b34b <__freertos_irq_stack_top+0x3ee544db>
    2c48:	0006d703          	lhu	a4,0(a3)
    2c4c:	00268693          	addi	a3,a3,2
    2c50:	0ff77793          	zext.b	a5,a4
    2c54:	00a7c7b3          	xor	a5,a5,a0
    2c58:	030787b3          	mul	a5,a5,a6
    2c5c:	00875713          	srli	a4,a4,0x8
    2c60:	00e7c7b3          	xor	a5,a5,a4
    2c64:	02b78533          	mul	a0,a5,a1
    2c68:	fec690e3          	bne	a3,a2,2c48 <game_hash.constprop.0+0x630>
    2c6c:	1e088463          	beqz	a7,2e54 <game_hash.constprop.0+0x83c>
    2c70:	000107b7          	lui	a5,0x10
    2c74:	00189893          	slli	a7,a7,0x1
    2c78:	00f282b3          	add	t0,t0,a5
    2c7c:	011287b3          	add	a5,t0,a7
    2c80:	00014a37          	lui	s4,0x14
    2c84:	00f12823          	sw	a5,16(sp)
    2c88:	01000737          	lui	a4,0x1000
    2c8c:	3ee6b9b7          	lui	s3,0x3ee6b
    2c90:	502c47b7          	lui	a5,0x502c4
    2c94:	e28a0a13          	addi	s4,s4,-472 # 13e28 <game_scene.c.f9c8488d+0xdb00>
    2c98:	19370713          	addi	a4,a4,403 # 1000193 <__freertos_irq_stack_top+0xfe9323>
    2c9c:	34b98993          	addi	s3,s3,843 # 3ee6b34b <__freertos_irq_stack_top+0x3ee544db>
    2ca0:	f1178893          	addi	a7,a5,-239 # 502c3f11 <__freertos_irq_stack_top+0x502ad0a1>
    2ca4:	000a5483          	lhu	s1,0(s4)
    2ca8:	00c12683          	lw	a3,12(sp)
    2cac:	002a0a13          	addi	s4,s4,2
    2cb0:	0ff4f793          	zext.b	a5,s1
    2cb4:	00a7c7b3          	xor	a5,a5,a0
    2cb8:	02e787b3          	mul	a5,a5,a4
    2cbc:	0084d613          	srli	a2,s1,0x8
    2cc0:	00549493          	slli	s1,s1,0x5
    2cc4:	009684b3          	add	s1,a3,s1
    2cc8:	0004a403          	lw	s0,0(s1)
    2ccc:	0044a383          	lw	t2,4(s1)
    2cd0:	0084a283          	lw	t0,8(s1)
    2cd4:	0ff47693          	zext.b	a3,s0
    2cd8:	00845813          	srli	a6,s0,0x8
    2cdc:	0ff87813          	zext.b	a6,a6
    2ce0:	00c7c7b3          	xor	a5,a5,a2
    2ce4:	033787b3          	mul	a5,a5,s3
    2ce8:	01045513          	srli	a0,s0,0x10
    2cec:	0ff57513          	zext.b	a0,a0
    2cf0:	01845413          	srli	s0,s0,0x18
    2cf4:	0ff3ff13          	zext.b	t5,t2
    2cf8:	0083dc13          	srli	s8,t2,0x8
    2cfc:	0ffc7c13          	zext.b	s8,s8
    2d00:	0103d593          	srli	a1,t2,0x10
    2d04:	0ff5f593          	zext.b	a1,a1
    2d08:	0183d393          	srli	t2,t2,0x18
    2d0c:	00f6c7b3          	xor	a5,a3,a5
    2d10:	02e787b3          	mul	a5,a5,a4
    2d14:	0ff2fe93          	zext.b	t4,t0
    2d18:	0082db93          	srli	s7,t0,0x8
    2d1c:	0ffbfb93          	zext.b	s7,s7
    2d20:	0102d613          	srli	a2,t0,0x10
    2d24:	0ff67613          	zext.b	a2,a2
    2d28:	0182d293          	srli	t0,t0,0x18
    2d2c:	00c4af83          	lw	t6,12(s1)
    2d30:	0144da83          	lhu	s5,20(s1)
    2d34:	0164d903          	lhu	s2,22(s1)
    2d38:	0107c7b3          	xor	a5,a5,a6
    2d3c:	02e787b3          	mul	a5,a5,a4
    2d40:	0ffffe13          	zext.b	t3,t6
    2d44:	008fdb13          	srli	s6,t6,0x8
    2d48:	0ffb7b13          	zext.b	s6,s6
    2d4c:	010fd693          	srli	a3,t6,0x10
    2d50:	0ff6f693          	zext.b	a3,a3
    2d54:	018fdf93          	srli	t6,t6,0x18
    2d58:	0ffaf313          	zext.b	t1,s5
    2d5c:	008ada93          	srli	s5,s5,0x8
    2d60:	0ff97813          	zext.b	a6,s2
    2d64:	00f54533          	xor	a0,a0,a5
    2d68:	02e50533          	mul	a0,a0,a4
    2d6c:	00895913          	srli	s2,s2,0x8
    2d70:	01a4c783          	lbu	a5,26(s1)
    2d74:	01b4cd83          	lbu	s11,27(s1)
    2d78:	01c4cc83          	lbu	s9,28(s1)
    2d7c:	01d4cd03          	lbu	s10,29(s1)
    2d80:	0184d483          	lhu	s1,24(s1)
    2d84:	01912423          	sw	s9,8(sp)
    2d88:	0ff4fc93          	zext.b	s9,s1
    2d8c:	00854533          	xor	a0,a0,s0
    2d90:	02e50533          	mul	a0,a0,a4
    2d94:	0084d493          	srli	s1,s1,0x8
    2d98:	00af4533          	xor	a0,t5,a0
    2d9c:	02e50533          	mul	a0,a0,a4
    2da0:	01854533          	xor	a0,a0,s8
    2da4:	02e50533          	mul	a0,a0,a4
    2da8:	00a5c5b3          	xor	a1,a1,a0
    2dac:	02e585b3          	mul	a1,a1,a4
    2db0:	0075c5b3          	xor	a1,a1,t2
    2db4:	02e585b3          	mul	a1,a1,a4
    2db8:	00bec5b3          	xor	a1,t4,a1
    2dbc:	02e585b3          	mul	a1,a1,a4
    2dc0:	0175c5b3          	xor	a1,a1,s7
    2dc4:	02e585b3          	mul	a1,a1,a4
    2dc8:	00b64633          	xor	a2,a2,a1
    2dcc:	02e60633          	mul	a2,a2,a4
    2dd0:	00564633          	xor	a2,a2,t0
    2dd4:	02e60633          	mul	a2,a2,a4
    2dd8:	00ce4633          	xor	a2,t3,a2
    2ddc:	02e60633          	mul	a2,a2,a4
    2de0:	01664633          	xor	a2,a2,s6
    2de4:	02e60633          	mul	a2,a2,a4
    2de8:	00c6c6b3          	xor	a3,a3,a2
    2dec:	02e686b3          	mul	a3,a3,a4
    2df0:	01f6c6b3          	xor	a3,a3,t6
    2df4:	02e686b3          	mul	a3,a3,a4
    2df8:	00d346b3          	xor	a3,t1,a3
    2dfc:	02e686b3          	mul	a3,a3,a4
    2e00:	0156c6b3          	xor	a3,a3,s5
    2e04:	033686b3          	mul	a3,a3,s3
    2e08:	00d846b3          	xor	a3,a6,a3
    2e0c:	02e686b3          	mul	a3,a3,a4
    2e10:	0126c6b3          	xor	a3,a3,s2
    2e14:	033686b3          	mul	a3,a3,s3
    2e18:	00d7c533          	xor	a0,a5,a3
    2e1c:	03150533          	mul	a0,a0,a7
    2e20:	00812783          	lw	a5,8(sp)
    2e24:	01b54533          	xor	a0,a0,s11
    2e28:	03150533          	mul	a0,a0,a7
    2e2c:	00f54533          	xor	a0,a0,a5
    2e30:	03150533          	mul	a0,a0,a7
    2e34:	01012783          	lw	a5,16(sp)
    2e38:	01a54533          	xor	a0,a0,s10
    2e3c:	03150533          	mul	a0,a0,a7
    2e40:	01954533          	xor	a0,a0,s9
    2e44:	02e50533          	mul	a0,a0,a4
    2e48:	00954533          	xor	a0,a0,s1
    2e4c:	03350533          	mul	a0,a0,s3
    2e50:	e4fa1ae3          	bne	s4,a5,2ca4 <game_hash.constprop.0+0x68c>
    2e54:	0cc12403          	lw	s0,204(sp)
    2e58:	0c812483          	lw	s1,200(sp)
    2e5c:	0c412903          	lw	s2,196(sp)
    2e60:	0c012983          	lw	s3,192(sp)
    2e64:	0bc12a03          	lw	s4,188(sp)
    2e68:	0b812a83          	lw	s5,184(sp)
    2e6c:	0b412b03          	lw	s6,180(sp)
    2e70:	0b012b83          	lw	s7,176(sp)
    2e74:	0ac12c03          	lw	s8,172(sp)
    2e78:	0a812c83          	lw	s9,168(sp)
    2e7c:	0a412d03          	lw	s10,164(sp)
    2e80:	0a012d83          	lw	s11,160(sp)
    2e84:	0d010113          	addi	sp,sp,208
    2e88:	00008067          	ret

00002e8c <build>:
    2e8c:	f8b0c837          	lui	a6,0xf8b0c
    2e90:	ff882783          	lw	a5,-8(a6) # f8b0bff8 <__freertos_irq_stack_top+0xf8af5188>
    2e94:	01052283          	lw	t0,16(a0)
    2e98:	f5010113          	addi	sp,sp,-176
    2e9c:	0a112623          	sw	ra,172(sp)
    2ea0:	0a812423          	sw	s0,168(sp)
    2ea4:	0a912223          	sw	s1,164(sp)
    2ea8:	0b212023          	sw	s2,160(sp)
    2eac:	09312e23          	sw	s3,156(sp)
    2eb0:	09412c23          	sw	s4,152(sp)
    2eb4:	09512a23          	sw	s5,148(sp)
    2eb8:	09612823          	sw	s6,144(sp)
    2ebc:	09712623          	sw	s7,140(sp)
    2ec0:	09812423          	sw	s8,136(sp)
    2ec4:	09912223          	sw	s9,132(sp)
    2ec8:	09a12023          	sw	s10,128(sp)
    2ecc:	07b12e23          	sw	s11,124(sp)
    2ed0:	00f12823          	sw	a5,16(sp)
    2ed4:	04c12c23          	sw	a2,88(sp)
    2ed8:	04d12e23          	sw	a3,92(sp)
    2edc:	01852703          	lw	a4,24(a0)
    2ee0:	44028ee3          	beqz	t0,3b3c <main.c.44cfdda9+0x777>
    2ee4:	44070ce3          	beqz	a4,3b3c <main.c.44cfdda9+0x777>
    2ee8:	00050893          	mv	a7,a0
    2eec:	00004537          	lui	a0,0x4
    2ef0:	e2850513          	addi	a0,a0,-472 # 3e28 <game>
    2ef4:	000126b7          	lui	a3,0x12
    2ef8:	00d506b3          	add	a3,a0,a3
    2efc:	0346df03          	lhu	t5,52(a3) # 12034 <game_scene.c.f9c8488d+0xbd0c>
    2f00:	000017b7          	lui	a5,0x1
    2f04:	83078793          	addi	a5,a5,-2000 # 830 <CUSTOM2+0x7d5>
    2f08:	020f0613          	addi	a2,t5,32
    2f0c:	42c7e8e3          	bltu	a5,a2,3b3c <main.c.44cfdda9+0x777>
    2f10:	03c6d783          	lhu	a5,60(a3)
    2f14:	00058993          	mv	s3,a1
    2f18:	14078263          	beqz	a5,305c <build+0x1d0>
    2f1c:	004007b7          	lui	a5,0x400
    2f20:	1c078793          	addi	a5,a5,448 # 4001c0 <__freertos_irq_stack_top+0x3e9350>
    2f24:	00f72023          	sw	a5,0(a4)
    2f28:	00ff07b7          	lui	a5,0xff0
    2f2c:	00178793          	addi	a5,a5,1 # ff0001 <__freertos_irq_stack_top+0xfd9191>
    2f30:	00f72223          	sw	a5,4(a4)
    2f34:	ff0007b7          	lui	a5,0xff000
    2f38:	00178793          	addi	a5,a5,1 # ff000001 <__freertos_irq_stack_top+0xfefe9191>
    2f3c:	00f72623          	sw	a5,12(a4)
    2f40:	00072423          	sw	zero,8(a4)
    2f44:	0346df03          	lhu	t5,52(a3)
    2f48:	01070613          	addi	a2,a4,16
    2f4c:	00200793          	li	a5,2
    2f50:	00100f93          	li	t6,1
    2f54:	100f0c63          	beqz	t5,306c <build+0x1e0>
    2f58:	00014337          	lui	t1,0x14
    2f5c:	000104b7          	lui	s1,0x10
    2f60:	e2830313          	addi	t1,t1,-472 # 13e28 <game_scene.c.f9c8488d+0xdb00>
    2f64:	00000e13          	li	t3,0
    2f68:	00100393          	li	t2,1
    2f6c:	3bf00413          	li	s0,959
    2f70:	2cf00913          	li	s2,719
    2f74:	fff48493          	addi	s1,s1,-1 # ffff <game_scene.c.f9c8488d+0x9cd7>
    2f78:	00ff0a37          	lui	s4,0xff0
    2f7c:	0780006f          	j	2ff4 <build+0x168>
    2f80:	4087d793          	srai	a5,a5,0x8
    2f84:	00ca8ab3          	add	s5,s5,a2
    2f88:	07505063          	blez	s5,2fe8 <build+0x15c>
    2f8c:	00ab5a83          	lhu	s5,10(s6)
    2f90:	001adb13          	srli	s6,s5,0x1
    2f94:	416787b3          	sub	a5,a5,s6
    2f98:	00fa8ab3          	add	s5,s5,a5
    2f9c:	05505663          	blez	s5,2fe8 <build+0x15c>
    2fa0:	04c44463          	blt	s0,a2,2fe8 <build+0x15c>
    2fa4:	04f94263          	blt	s2,a5,2fe8 <build+0x15c>
    2fa8:	00b505b3          	add	a1,a0,a1
    2fac:	0105af03          	lw	t5,16(a1)
    2fb0:	00967633          	and	a2,a2,s1
    2fb4:	004f9593          	slli	a1,t6,0x4
    2fb8:	00bf1f13          	slli	t5,t5,0xb
    2fbc:	01079793          	slli	a5,a5,0x10
    2fc0:	00b705b3          	add	a1,a4,a1
    2fc4:	01df6eb3          	or	t4,t5,t4
    2fc8:	00f667b3          	or	a5,a2,a5
    2fcc:	01486833          	or	a6,a6,s4
    2fd0:	01f5a423          	sw	t6,8(a1)
    2fd4:	00f5a023          	sw	a5,0(a1)
    2fd8:	0105a223          	sw	a6,4(a1)
    2fdc:	01d5a623          	sw	t4,12(a1)
    2fe0:	0346df03          	lhu	t5,52(a3)
    2fe4:	001f8f93          	addi	t6,t6,1 # 8001 <game_scene.c.f9c8488d+0x1cd9>
    2fe8:	001e0e13          	addi	t3,t3,1
    2fec:	00230313          	addi	t1,t1,2
    2ff0:	27ee74e3          	bgeu	t3,t5,3a58 <main.c.44cfdda9+0x693>
    2ff4:	00035e83          	lhu	t4,0(t1)
    2ff8:	005e9593          	slli	a1,t4,0x5
    2ffc:	00b507b3          	add	a5,a0,a1
    3000:	01a7c603          	lbu	a2,26(a5)
    3004:	147604e3          	beq	a2,t2,394c <main.c.44cfdda9+0x587>
    3008:	01b7c803          	lbu	a6,27(a5)
    300c:	00280813          	addi	a6,a6,2
    3010:	00581b13          	slli	s6,a6,0x5
    3014:	00b507b3          	add	a5,a0,a1
    3018:	0007a783          	lw	a5,0(a5)
    301c:	4087d613          	srai	a2,a5,0x8
    3020:	0007d863          	bgez	a5,3030 <build+0x1a4>
    3024:	fff7c613          	not	a2,a5
    3028:	00865613          	srli	a2,a2,0x8
    302c:	fff64613          	not	a2,a2
    3030:	01628b33          	add	s6,t0,s6
    3034:	008b5a83          	lhu	s5,8(s6)
    3038:	00b507b3          	add	a5,a0,a1
    303c:	0047a783          	lw	a5,4(a5)
    3040:	001adb93          	srli	s7,s5,0x1
    3044:	41760633          	sub	a2,a2,s7
    3048:	f207dce3          	bgez	a5,2f80 <build+0xf4>
    304c:	fff7c793          	not	a5,a5
    3050:	0087d793          	srli	a5,a5,0x8
    3054:	fff7c793          	not	a5,a5
    3058:	f2dff06f          	j	2f84 <build+0xf8>
    305c:	00070613          	mv	a2,a4
    3060:	00100793          	li	a5,1
    3064:	00000f93          	li	t6,0
    3068:	ee0f18e3          	bnez	t5,2f58 <build+0xcc>
    306c:	0436c583          	lbu	a1,67(a3)
    3070:	06059e63          	bnez	a1,30ec <build+0x260>
    3074:	0466c583          	lbu	a1,70(a3)
    3078:	00059663          	bnez	a1,3084 <build+0x1f8>
    307c:	0386d583          	lhu	a1,56(a3)
    3080:	28059ee3          	bnez	a1,3b1c <main.c.44cfdda9+0x757>
    3084:	02c6a583          	lw	a1,44(a3)
    3088:	4085d513          	srai	a0,a1,0x8
    308c:	0005d863          	bgez	a1,309c <build+0x210>
    3090:	fff5c593          	not	a1,a1
    3094:	0085d593          	srli	a1,a1,0x8
    3098:	fff5c513          	not	a0,a1
    309c:	0306a583          	lw	a1,48(a3)
    30a0:	ff050513          	addi	a0,a0,-16
    30a4:	2805c4e3          	bltz	a1,3b2c <main.c.44cfdda9+0x767>
    30a8:	4085d593          	srai	a1,a1,0x8
    30ac:	ff058593          	addi	a1,a1,-16
    30b0:	01051513          	slli	a0,a0,0x10
    30b4:	01059593          	slli	a1,a1,0x10
    30b8:	01055513          	srli	a0,a0,0x10
    30bc:	00a5e5b3          	or	a1,a1,a0
    30c0:	00b62023          	sw	a1,0(a2) # 11000 <game_scene.c.f9c8488d+0xacd8>
    30c4:	00ff05b7          	lui	a1,0xff0
    30c8:	00b62223          	sw	a1,4(a2)
    30cc:	ff0005b7          	lui	a1,0xff000
    30d0:	00479813          	slli	a6,a5,0x4
    30d4:	00258593          	addi	a1,a1,2 # ff000002 <__freertos_irq_stack_top+0xfefe9192>
    30d8:	01f62423          	sw	t6,8(a2)
    30dc:	00b62623          	sw	a1,12(a2)
    30e0:	00078f93          	mv	t6,a5
    30e4:	01070633          	add	a2,a4,a6
    30e8:	00178793          	addi	a5,a5,1
    30ec:	00ff0eb7          	lui	t4,0xff0
    30f0:	ff000e37          	lui	t3,0xff000
    30f4:	015e8513          	addi	a0,t4,21 # ff0015 <__freertos_irq_stack_top+0xfd91a5>
    30f8:	003e0593          	addi	a1,t3,3 # ff000003 <__freertos_irq_stack_top+0xfefe9193>
    30fc:	3c000813          	li	a6,960
    3100:	01062023          	sw	a6,0(a2)
    3104:	00a62223          	sw	a0,4(a2)
    3108:	01f62423          	sw	t6,8(a2)
    310c:	00b62623          	sw	a1,12(a2)
    3110:	0406c603          	lbu	a2,64(a3)
    3114:	04060863          	beqz	a2,3164 <build+0x2d8>
    3118:	00479613          	slli	a2,a5,0x4
    311c:	00e60633          	add	a2,a2,a4
    3120:	3e800513          	li	a0,1000
    3124:	00000593          	li	a1,0
    3128:	00280f37          	lui	t5,0x280
    312c:	007e8e93          	addi	t4,t4,7
    3130:	010e0e13          	addi	t3,t3,16
    3134:	01c58833          	add	a6,a1,t3
    3138:	01e56333          	or	t1,a0,t5
    313c:	00f62423          	sw	a5,8(a2)
    3140:	00662023          	sw	t1,0(a2)
    3144:	01d62223          	sw	t4,4(a2)
    3148:	01062623          	sw	a6,12(a2)
    314c:	0406c803          	lbu	a6,64(a3)
    3150:	00158593          	addi	a1,a1,1
    3154:	00178793          	addi	a5,a5,1
    3158:	01850513          	addi	a0,a0,24
    315c:	01060613          	addi	a2,a2,16
    3160:	fd05eae3          	bltu	a1,a6,3134 <build+0x2a8>
    3164:	0416c603          	lbu	a2,65(a3)
    3168:	04060c63          	beqz	a2,31c0 <build+0x334>
    316c:	00479613          	slli	a2,a5,0x4
    3170:	00ff0eb7          	lui	t4,0xff0
    3174:	ff000e37          	lui	t3,0xff000
    3178:	00e60633          	add	a2,a2,a4
    317c:	3e800513          	li	a0,1000
    3180:	00000593          	li	a1,0
    3184:	00500f37          	lui	t5,0x500
    3188:	008e8e93          	addi	t4,t4,8 # ff0008 <__freertos_irq_stack_top+0xfd9198>
    318c:	020e0e13          	addi	t3,t3,32 # ff000020 <__freertos_irq_stack_top+0xfefe91b0>
    3190:	01c58833          	add	a6,a1,t3
    3194:	01e56333          	or	t1,a0,t5
    3198:	00f62423          	sw	a5,8(a2)
    319c:	00662023          	sw	t1,0(a2)
    31a0:	01d62223          	sw	t4,4(a2)
    31a4:	01062623          	sw	a6,12(a2)
    31a8:	0416c803          	lbu	a6,65(a3)
    31ac:	00158593          	addi	a1,a1,1
    31b0:	00178793          	addi	a5,a5,1
    31b4:	01850513          	addi	a0,a0,24
    31b8:	01060613          	addi	a2,a2,16
    31bc:	fd05eae3          	bltu	a1,a6,3190 <build+0x304>
    31c0:	0146a603          	lw	a2,20(a3)
    31c4:	000f4fb7          	lui	t6,0xf4
    31c8:	240f8f93          	addi	t6,t6,576 # f4240 <__freertos_irq_stack_top+0xdd3d0>
    31cc:	03f67d33          	remu	s10,a2,t6
    31d0:	0186a383          	lw	t2,24(a3)
    31d4:	00880f37          	lui	t5,0x880
    31d8:	00018eb7          	lui	t4,0x18
    31dc:	6a0e8e93          	addi	t4,t4,1696 # 186a0 <__freertos_irq_stack_top+0x1830>
    31e0:	3e8f0493          	addi	s1,t5,1000 # 8803e8 <__freertos_irq_stack_top+0x869578>
    31e4:	438f0f13          	addi	t5,t5,1080
    31e8:	07e12023          	sw	t5,96(sp)
    31ec:	03c6d603          	lhu	a2,60(a3)
    31f0:	00002837          	lui	a6,0x2
    31f4:	71080813          	addi	a6,a6,1808 # 2710 <game_hash.constprop.0+0xf8>
    31f8:	00c12023          	sw	a2,0(sp)
    31fc:	00479613          	slli	a2,a5,0x4
    3200:	06060a13          	addi	s4,a2,96
    3204:	01470a33          	add	s4,a4,s4
    3208:	05412423          	sw	s4,72(sp)
    320c:	00c70db3          	add	s11,a4,a2
    3210:	009da023          	sw	s1,0(s11)
    3214:	08060493          	addi	s1,a2,128
    3218:	009704b3          	add	s1,a4,s1
    321c:	02912e23          	sw	s1,60(sp)
    3220:	3e800e13          	li	t3,1000
    3224:	06400313          	li	t1,100
    3228:	ff000537          	lui	a0,0xff000
    322c:	03050413          	addi	s0,a0,48 # ff000030 <__freertos_irq_stack_top+0xfefe91c0>
    3230:	04150513          	addi	a0,a0,65
    3234:	008da623          	sw	s0,12(s11)
    3238:	00fda423          	sw	a5,8(s11)
    323c:	06a12623          	sw	a0,108(sp)
    3240:	00ff05b7          	lui	a1,0xff0
    3244:	01060c93          	addi	s9,a2,16
    3248:	01970cb3          	add	s9,a4,s9
    324c:	02060c13          	addi	s8,a2,32
    3250:	01870c33          	add	s8,a4,s8
    3254:	03dd7f33          	remu	t5,s10,t4
    3258:	05a12a23          	sw	s10,84(sp)
    325c:	03060b93          	addi	s7,a2,48
    3260:	01770bb3          	add	s7,a4,s7
    3264:	00a00293          	li	t0,10
    3268:	04060b13          	addi	s6,a2,64
    326c:	01670b33          	add	s6,a4,s6
    3270:	05060a93          	addi	s5,a2,80
    3274:	01570ab3          	add	s5,a4,s5
    3278:	07060913          	addi	s2,a2,112
    327c:	01270933          	add	s2,a4,s2
    3280:	09060413          	addi	s0,a2,144
    3284:	00870433          	add	s0,a4,s0
    3288:	0b060d13          	addi	s10,a2,176
    328c:	01a70d33          	add	s10,a4,s10
    3290:	01278513          	addi	a0,a5,18
    3294:	03f3f3b3          	remu	t2,t2,t6
    3298:	00b00fb7          	lui	t6,0xb00
    329c:	438f8a13          	addi	s4,t6,1080 # b00438 <__freertos_irq_stack_top+0xae95c8>
    32a0:	0c060f93          	addi	t6,a2,192
    32a4:	01f70fb3          	add	t6,a4,t6
    32a8:	01f12a23          	sw	t6,20(sp)
    32ac:	0d060f93          	addi	t6,a2,208
    32b0:	01f70fb3          	add	t6,a4,t6
    32b4:	01f12c23          	sw	t6,24(sp)
    32b8:	0e060f93          	addi	t6,a2,224
    32bc:	01f70fb3          	add	t6,a4,t6
    32c0:	01f12e23          	sw	t6,28(sp)
    32c4:	0f060f93          	addi	t6,a2,240
    32c8:	01f70fb3          	add	t6,a4,t6
    32cc:	03f12423          	sw	t6,40(sp)
    32d0:	10060f93          	addi	t6,a2,256
    32d4:	01e12623          	sw	t5,12(sp)
    32d8:	01f70fb3          	add	t6,a4,t6
    32dc:	00d80f37          	lui	t5,0xd80
    32e0:	07412223          	sw	s4,100(sp)
    32e4:	03f12823          	sw	t6,48(sp)
    32e8:	438f0a13          	addi	s4,t5,1080 # d80438 <__freertos_irq_stack_top+0xd695c8>
    32ec:	00c12f03          	lw	t5,12(sp)
    32f0:	07412423          	sw	s4,104(sp)
    32f4:	00712423          	sw	t2,8(sp)
    32f8:	00812f83          	lw	t6,8(sp)
    32fc:	030f7f33          	remu	t5,t5,a6
    3300:	0a060393          	addi	t2,a2,160
    3304:	007703b3          	add	t2,a4,t2
    3308:	03dff4b3          	remu	s1,t6,t4
    330c:	11060f93          	addi	t6,a2,272
    3310:	01f70fb3          	add	t6,a4,t6
    3314:	03f12a23          	sw	t6,52(sp)
    3318:	00012f83          	lw	t6,0(sp)
    331c:	03cf7a33          	remu	s4,t5,t3
    3320:	04912223          	sw	s1,68(sp)
    3324:	0304f4b3          	remu	s1,s1,a6
    3328:	05412823          	sw	s4,80(sp)
    332c:	030fffb3          	remu	t6,t6,a6
    3330:	04912023          	sw	s1,64(sp)
    3334:	03c4fa33          	remu	s4,s1,t3
    3338:	03f12023          	sw	t6,32(sp)
    333c:	01412223          	sw	s4,4(sp)
    3340:	03cffa33          	remu	s4,t6,t3
    3344:	000a0493          	mv	s1,s4
    3348:	03cf7a33          	remu	s4,t5,t3
    334c:	026a7a33          	remu	s4,s4,t1
    3350:	05412623          	sw	s4,76(sp)
    3354:	00412a03          	lw	s4,4(sp)
    3358:	03cf5f33          	divu	t5,t5,t3
    335c:	026a7a33          	remu	s4,s4,t1
    3360:	009f0f13          	addi	t5,t5,9
    3364:	00bf6f33          	or	t5,t5,a1
    3368:	03412c23          	sw	s4,56(sp)
    336c:	05412f83          	lw	t6,84(sp)
    3370:	0264fa33          	remu	s4,s1,t1
    3374:	02912223          	sw	s1,36(sp)
    3378:	00c12483          	lw	s1,12(sp)
    337c:	03dfdfb3          	divu	t6,t6,t4
    3380:	03412623          	sw	s4,44(sp)
    3384:	0304d4b3          	divu	s1,s1,a6
    3388:	009f8f93          	addi	t6,t6,9
    338c:	00bfefb3          	or	t6,t6,a1
    3390:	01fda223          	sw	t6,4(s11)
    3394:	00880db7          	lui	s11,0x880
    3398:	000d8a13          	mv	s4,s11
    339c:	3f8d8d93          	addi	s11,s11,1016 # 8803f8 <__freertos_irq_stack_top+0x869588>
    33a0:	01bca023          	sw	s11,0(s9)
    33a4:	00178f93          	addi	t6,a5,1
    33a8:	ff000db7          	lui	s11,0xff000
    33ac:	01fca423          	sw	t6,8(s9)
    33b0:	031d8f93          	addi	t6,s11,49 # ff000031 <__freertos_irq_stack_top+0xfefe91c1>
    33b4:	01fca623          	sw	t6,12(s9)
    33b8:	00948f93          	addi	t6,s1,9
    33bc:	00bfefb3          	or	t6,t6,a1
    33c0:	01fca223          	sw	t6,4(s9)
    33c4:	000a0493          	mv	s1,s4
    33c8:	408a0c93          	addi	s9,s4,1032 # ff0408 <__freertos_irq_stack_top+0xfd9598>
    33cc:	05012a03          	lw	s4,80(sp)
    33d0:	00278f93          	addi	t6,a5,2
    33d4:	01fc2423          	sw	t6,8(s8)
    33d8:	026a5fb3          	divu	t6,s4,t1
    33dc:	019c2023          	sw	s9,0(s8)
    33e0:	000d8c93          	mv	s9,s11
    33e4:	032d8d93          	addi	s11,s11,50
    33e8:	01ec2223          	sw	t5,4(s8)
    33ec:	01bc2623          	sw	s11,12(s8)
    33f0:	41848c13          	addi	s8,s1,1048
    33f4:	018ba023          	sw	s8,0(s7)
    33f8:	000c8c13          	mv	s8,s9
    33fc:	033c8c93          	addi	s9,s9,51
    3400:	019ba623          	sw	s9,12(s7)
    3404:	04c12c83          	lw	s9,76(sp)
    3408:	00378f13          	addi	t5,a5,3
    340c:	01eba423          	sw	t5,8(s7)
    3410:	04812a03          	lw	s4,72(sp)
    3414:	025cdf33          	divu	t5,s9,t0
    3418:	009f8f93          	addi	t6,t6,9
    341c:	00bfefb3          	or	t6,t6,a1
    3420:	01fba223          	sw	t6,4(s7)
    3424:	00478f93          	addi	t6,a5,4
    3428:	01fb2423          	sw	t6,8(s6)
    342c:	42848b93          	addi	s7,s1,1064
    3430:	017b2023          	sw	s7,0(s6)
    3434:	000c0b93          	mv	s7,s8
    3438:	034c0c13          	addi	s8,s8,52
    343c:	018b2623          	sw	s8,12(s6)
    3440:	025cffb3          	remu	t6,s9,t0
    3444:	009f0f13          	addi	t5,t5,9
    3448:	00bf6f33          	or	t5,t5,a1
    344c:	01eb2223          	sw	t5,4(s6)
    3450:	00578f13          	addi	t5,a5,5
    3454:	01eaa423          	sw	t5,8(s5)
    3458:	00812f03          	lw	t5,8(sp)
    345c:	06012b03          	lw	s6,96(sp)
    3460:	016aa023          	sw	s6,0(s5)
    3464:	000b8b13          	mv	s6,s7
    3468:	035b8b93          	addi	s7,s7,53
    346c:	017aa623          	sw	s7,12(s5)
    3470:	03df5eb3          	divu	t4,t5,t4
    3474:	009f8f13          	addi	t5,t6,9
    3478:	00bf6f33          	or	t5,t5,a1
    347c:	01eaa223          	sw	t5,4(s5)
    3480:	00b00ab7          	lui	s5,0xb00
    3484:	3e8a8f13          	addi	t5,s5,1000 # b003e8 <__freertos_irq_stack_top+0xae9578>
    3488:	01ea2023          	sw	t5,0(s4)
    348c:	00678f13          	addi	t5,a5,6
    3490:	01ea2423          	sw	t5,8(s4)
    3494:	036b0f13          	addi	t5,s6,54
    3498:	01ea2623          	sw	t5,12(s4)
    349c:	04412483          	lw	s1,68(sp)
    34a0:	0304df33          	divu	t5,s1,a6
    34a4:	009e8e93          	addi	t4,t4,9
    34a8:	04012483          	lw	s1,64(sp)
    34ac:	00beeeb3          	or	t4,t4,a1
    34b0:	01da2223          	sw	t4,4(s4)
    34b4:	000a8a13          	mv	s4,s5
    34b8:	3f8a8a93          	addi	s5,s5,1016
    34bc:	01592023          	sw	s5,0(s2)
    34c0:	009f0f13          	addi	t5,t5,9
    34c4:	00bf6f33          	or	t5,t5,a1
    34c8:	01e92223          	sw	t5,4(s2)
    34cc:	03c4deb3          	divu	t4,s1,t3
    34d0:	00778f13          	addi	t5,a5,7
    34d4:	03c12483          	lw	s1,60(sp)
    34d8:	01e92423          	sw	t5,8(s2)
    34dc:	037b0f13          	addi	t5,s6,55
    34e0:	01e92623          	sw	t5,12(s2)
    34e4:	000a0913          	mv	s2,s4
    34e8:	408a0f13          	addi	t5,s4,1032
    34ec:	00412a03          	lw	s4,4(sp)
    34f0:	01e4a023          	sw	t5,0(s1)
    34f4:	00878f13          	addi	t5,a5,8
    34f8:	01e4a423          	sw	t5,8(s1)
    34fc:	038b0f13          	addi	t5,s6,56
    3500:	01e4a623          	sw	t5,12(s1)
    3504:	41890a93          	addi	s5,s2,1048
    3508:	026a5f33          	divu	t5,s4,t1
    350c:	009e8e93          	addi	t4,t4,9
    3510:	00beeeb3          	or	t4,t4,a1
    3514:	01d4a223          	sw	t4,4(s1)
    3518:	00090493          	mv	s1,s2
    351c:	03812903          	lw	s2,56(sp)
    3520:	01542023          	sw	s5,0(s0)
    3524:	00978e93          	addi	t4,a5,9
    3528:	039b0a93          	addi	s5,s6,57
    352c:	01d42423          	sw	t4,8(s0)
    3530:	01542623          	sw	s5,12(s0)
    3534:	009f0f13          	addi	t5,t5,9
    3538:	00bf6f33          	or	t5,t5,a1
    353c:	01e42223          	sw	t5,4(s0)
    3540:	02595eb3          	divu	t4,s2,t0
    3544:	42848f13          	addi	t5,s1,1064
    3548:	01e3a023          	sw	t5,0(t2)
    354c:	00a78f13          	addi	t5,a5,10
    3550:	01e3a423          	sw	t5,8(t2)
    3554:	03ab0f13          	addi	t5,s6,58
    3558:	01e3a623          	sw	t5,12(t2)
    355c:	00012403          	lw	s0,0(sp)
    3560:	02597f33          	remu	t5,s2,t0
    3564:	009e8e93          	addi	t4,t4,9
    3568:	00beeeb3          	or	t4,t4,a1
    356c:	01d3a223          	sw	t4,4(t2)
    3570:	06412903          	lw	s2,100(sp)
    3574:	00b78e93          	addi	t4,a5,11
    3578:	01dd2423          	sw	t4,8(s10)
    357c:	01412383          	lw	t2,20(sp)
    3580:	012d2023          	sw	s2,0(s10)
    3584:	03bb0913          	addi	s2,s6,59
    3588:	012d2623          	sw	s2,12(s10)
    358c:	009f0e93          	addi	t4,t5,9
    3590:	00beeeb3          	or	t4,t4,a1
    3594:	01dd2223          	sw	t4,4(s10)
    3598:	00ff0eb7          	lui	t4,0xff0
    359c:	00d80f37          	lui	t5,0xd80
    35a0:	009e8e93          	addi	t4,t4,9 # ff0009 <__freertos_irq_stack_top+0xfd9199>
    35a4:	01d3a223          	sw	t4,4(t2)
    35a8:	03045833          	divu	a6,s0,a6
    35ac:	00c78e93          	addi	t4,a5,12
    35b0:	3e8f0413          	addi	s0,t5,1000 # d803e8 <__freertos_irq_stack_top+0xd69578>
    35b4:	0083a023          	sw	s0,0(t2)
    35b8:	01d3a423          	sw	t4,8(t2)
    35bc:	03cb0413          	addi	s0,s6,60
    35c0:	0083a623          	sw	s0,12(t2)
    35c4:	02012483          	lw	s1,32(sp)
    35c8:	01812383          	lw	t2,24(sp)
    35cc:	01c12f83          	lw	t6,28(sp)
    35d0:	3f8f0e93          	addi	t4,t5,1016
    35d4:	01d3a023          	sw	t4,0(t2)
    35d8:	03db0413          	addi	s0,s6,61
    35dc:	00d78e93          	addi	t4,a5,13
    35e0:	01d3a423          	sw	t4,8(t2)
    35e4:	0083a623          	sw	s0,12(t2)
    35e8:	06812a03          	lw	s4,104(sp)
    35ec:	03c4de33          	divu	t3,s1,t3
    35f0:	02412483          	lw	s1,36(sp)
    35f4:	00980813          	addi	a6,a6,9
    35f8:	00b86833          	or	a6,a6,a1
    35fc:	0103a223          	sw	a6,4(t2)
    3600:	408f0813          	addi	a6,t5,1032
    3604:	010fa023          	sw	a6,0(t6)
    3608:	00e78813          	addi	a6,a5,14
    360c:	010fa423          	sw	a6,8(t6)
    3610:	03eb0813          	addi	a6,s6,62
    3614:	010fa623          	sw	a6,12(t6)
    3618:	02c12383          	lw	t2,44(sp)
    361c:	0264d333          	divu	t1,s1,t1
    3620:	009e0e13          	addi	t3,t3,9
    3624:	00be6833          	or	a6,t3,a1
    3628:	010fa223          	sw	a6,4(t6)
    362c:	02812f83          	lw	t6,40(sp)
    3630:	418f0813          	addi	a6,t5,1048
    3634:	010fa023          	sw	a6,0(t6)
    3638:	00930313          	addi	t1,t1,9
    363c:	00b36833          	or	a6,t1,a1
    3640:	010fa223          	sw	a6,4(t6)
    3644:	03012303          	lw	t1,48(sp)
    3648:	00f78813          	addi	a6,a5,15
    364c:	010fa423          	sw	a6,8(t6)
    3650:	0253de33          	divu	t3,t2,t0
    3654:	03fb0813          	addi	a6,s6,63
    3658:	010fa623          	sw	a6,12(t6)
    365c:	428f0813          	addi	a6,t5,1064
    3660:	01032023          	sw	a6,0(t1)
    3664:	01078813          	addi	a6,a5,16
    3668:	01032423          	sw	a6,8(t1)
    366c:	040b0813          	addi	a6,s6,64
    3670:	01032623          	sw	a6,12(t1)
    3674:	00030f13          	mv	t5,t1
    3678:	0253f833          	remu	a6,t2,t0
    367c:	009e0313          	addi	t1,t3,9
    3680:	03412e03          	lw	t3,52(sp)
    3684:	00b36333          	or	t1,t1,a1
    3688:	006f2223          	sw	t1,4(t5)
    368c:	01178313          	addi	t1,a5,17
    3690:	006e2423          	sw	t1,8(t3)
    3694:	014e2023          	sw	s4,0(t3)
    3698:	000e0313          	mv	t1,t3
    369c:	06c12e03          	lw	t3,108(sp)
    36a0:	01c32623          	sw	t3,12(t1)
    36a4:	00980813          	addi	a6,a6,9
    36a8:	00b86833          	or	a6,a6,a1
    36ac:	01032223          	sw	a6,4(t1)
    36b0:	0426c803          	lbu	a6,66(a3)
    36b4:	3c081063          	bnez	a6,3a74 <main.c.44cfdda9+0x6af>
    36b8:	0436c803          	lbu	a6,67(a3)
    36bc:	00100693          	li	a3,1
    36c0:	01458593          	addi	a1,a1,20 # ff0014 <__freertos_irq_stack_top+0xfd91a4>
    36c4:	3ad80a63          	beq	a6,a3,3a78 <main.c.44cfdda9+0x6b3>
    36c8:	00451793          	slli	a5,a0,0x4
    36cc:	00f70733          	add	a4,a4,a5
    36d0:	014007b7          	lui	a5,0x1400
    36d4:	3e878793          	addi	a5,a5,1000 # 14003e8 <__freertos_irq_stack_top+0x13e9578>
    36d8:	00f72023          	sw	a5,0(a4)
    36dc:	00ff07b7          	lui	a5,0xff0
    36e0:	01678793          	addi	a5,a5,22 # ff0016 <__freertos_irq_stack_top+0xfd91a6>
    36e4:	00f72223          	sw	a5,4(a4)
    36e8:	ff0007b7          	lui	a5,0xff000
    36ec:	06178793          	addi	a5,a5,97 # ff000061 <__freertos_irq_stack_top+0xfefe91f1>
    36f0:	00f72623          	sw	a5,12(a4)
    36f4:	00a72423          	sw	a0,8(a4)
    36f8:	f8b0c7b7          	lui	a5,0xf8b0c
    36fc:	ff87ab83          	lw	s7,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af5188>
    3700:	00150d13          	addi	s10,a0,1
    3704:	420d4e63          	bltz	s10,3b40 <main.c.44cfdda9+0x77b>
    3708:	0188af03          	lw	t5,24(a7) # 50018 <__freertos_irq_stack_top+0x391a8>
    370c:	01a8ae23          	sw	s10,28(a7)
    3710:	0208a423          	sw	zero,40(a7)
    3714:	0108a403          	lw	s0,16(a7)
    3718:	0208a303          	lw	t1,32(a7)
    371c:	0248a683          	lw	a3,36(a7)
    3720:	000f0613          	mv	a2,t5
    3724:	380d0263          	beqz	s10,3aa8 <main.c.44cfdda9+0x6e3>
    3728:	20040e63          	beqz	s0,3944 <main.c.44cfdda9+0x57f>
    372c:	200f0c63          	beqz	t5,3944 <main.c.44cfdda9+0x57f>
    3730:	20030a63          	beqz	t1,3944 <main.c.44cfdda9+0x57f>
    3734:	20098863          	beqz	s3,3944 <main.c.44cfdda9+0x57f>
    3738:	20068663          	beqz	a3,3944 <main.c.44cfdda9+0x57f>
    373c:	000017b7          	lui	a5,0x1
    3740:	83078793          	addi	a5,a5,-2000 # 830 <CUSTOM2+0x7d5>
    3744:	21a7e063          	bltu	a5,s10,3944 <main.c.44cfdda9+0x57f>
    3748:	3c098393          	addi	t2,s3,960
    374c:	00098793          	mv	a5,s3
    3750:	0007a023          	sw	zero,0(a5)
    3754:	00478793          	addi	a5,a5,4
    3758:	fef39ce3          	bne	t2,a5,3750 <main.c.44cfdda9+0x38b>
    375c:	200d0c63          	beqz	s10,3974 <main.c.44cfdda9+0x5af>
    3760:	00465703          	lhu	a4,4(a2)
    3764:	01900493          	li	s1,25
    3768:	01712023          	sw	s7,0(sp)
    376c:	01a12223          	sw	s10,4(sp)
    3770:	00038e93          	mv	t4,t2
    3774:	00000593          	li	a1,0
    3778:	00000e13          	li	t3,0
    377c:	00000f93          	li	t6,0
    3780:	00100293          	li	t0,1
    3784:	00300913          	li	s2,3
    3788:	50000a13          	li	s4,1280
    378c:	2d000b13          	li	s6,720
    3790:	fff00a93          	li	s5,-1
    3794:	1ae4e863          	bltu	s1,a4,3944 <main.c.44cfdda9+0x57f>
    3798:	00764d03          	lbu	s10,7(a2)
    379c:	1ba2e463          	bltu	t0,s10,3944 <main.c.44cfdda9+0x57f>
    37a0:	00571713          	slli	a4,a4,0x5
    37a4:	00e40733          	add	a4,s0,a4
    37a8:	00875783          	lhu	a5,8(a4)
    37ac:	18078c63          	beqz	a5,3944 <main.c.44cfdda9+0x57f>
    37b0:	00a75c03          	lhu	s8,10(a4)
    37b4:	180c0863          	beqz	s8,3944 <main.c.44cfdda9+0x57f>
    37b8:	00e74c83          	lbu	s9,14(a4)
    37bc:	19996463          	bltu	s2,s9,3944 <main.c.44cfdda9+0x57f>
    37c0:	00072803          	lw	a6,0(a4)
    37c4:	07f87813          	andi	a6,a6,127
    37c8:	16081e63          	bnez	a6,3944 <main.c.44cfdda9+0x57f>
    37cc:	00472803          	lw	a6,4(a4)
    37d0:	00f87b93          	andi	s7,a6,15
    37d4:	160b9863          	bnez	s7,3944 <main.c.44cfdda9+0x57f>
    37d8:	00179b93          	slli	s7,a5,0x1
    37dc:	17786463          	bltu	a6,s7,3944 <main.c.44cfdda9+0x57f>
    37e0:	01472803          	lw	a6,20(a4)
    37e4:	16081063          	bnez	a6,3944 <main.c.44cfdda9+0x57f>
    37e8:	01872803          	lw	a6,24(a4)
    37ec:	14081c63          	bnez	a6,3944 <main.c.44cfdda9+0x57f>
    37f0:	01c72803          	lw	a6,28(a4)
    37f4:	14081863          	bnez	a6,3944 <main.c.44cfdda9+0x57f>
    37f8:	00061803          	lh	a6,0(a2)
    37fc:	00261b83          	lh	s7,2(a2)
    3800:	fff84d93          	not	s11,a6
    3804:	41fddd93          	srai	s11,s11,0x1f
    3808:	010787b3          	add	a5,a5,a6
    380c:	01b87833          	and	a6,a6,s11
    3810:	00fa5463          	bge	s4,a5,3818 <main.c.44cfdda9+0x453>
    3814:	50000793          	li	a5,1280
    3818:	14f85063          	bge	a6,a5,3958 <main.c.44cfdda9+0x593>
    381c:	fffbcd93          	not	s11,s7
    3820:	41fddd93          	srai	s11,s11,0x1f
    3824:	017c0c33          	add	s8,s8,s7
    3828:	01bbfbb3          	and	s7,s7,s11
    382c:	018b5463          	bge	s6,s8,3834 <main.c.44cfdda9+0x46f>
    3830:	2d000c13          	li	s8,720
    3834:	138bd263          	bge	s7,s8,3958 <main.c.44cfdda9+0x593>
    3838:	200d0c63          	beqz	s10,3a50 <main.c.44cfdda9+0x68b>
    383c:	00664703          	lbu	a4,6(a2)
    3840:	002cfc93          	andi	s9,s9,2
    3844:	000c8463          	beqz	s9,384c <main.c.44cfdda9+0x487>
    3848:	22070063          	beqz	a4,3a68 <main.c.44cfdda9+0x6a3>
    384c:	00685813          	srli	a6,a6,0x6
    3850:	006bd713          	srli	a4,s7,0x6
    3854:	fffc0613          	addi	a2,s8,-1
    3858:	fff78793          	addi	a5,a5,-1
    385c:	0067d793          	srli	a5,a5,0x6
    3860:	00665613          	srli	a2,a2,0x6
    3864:	41028cb3          	sub	s9,t0,a6
    3868:	40e28bb3          	sub	s7,t0,a4
    386c:	00fc8cb3          	add	s9,s9,a5
    3870:	00cb8bb3          	add	s7,s7,a2
    3874:	037c8c33          	mul	s8,s9,s7
    3878:	01079d93          	slli	s11,a5,0x10
    387c:	01061d13          	slli	s10,a2,0x10
    3880:	010dedb3          	or	s11,s11,a6
    3884:	00ed6d33          	or	s10,s10,a4
    3888:	01bea023          	sw	s11,0(t4)
    388c:	01aea223          	sw	s10,4(t4)
    3890:	037cbbb3          	mulhu	s7,s9,s7
    3894:	01858c33          	add	s8,a1,s8
    3898:	00bc3cb3          	sltu	s9,s8,a1
    389c:	000c0593          	mv	a1,s8
    38a0:	017e0bb3          	add	s7,t3,s7
    38a4:	017c8e33          	add	t3,s9,s7
    38a8:	080e1e63          	bnez	t3,3944 <main.c.44cfdda9+0x57f>
    38ac:	00008bb7          	lui	s7,0x8
    38b0:	098bea63          	bltu	s7,s8,3944 <main.c.44cfdda9+0x57f>
    38b4:	06e66263          	bltu	a2,a4,3918 <main.c.44cfdda9+0x553>
    38b8:	0707e063          	bltu	a5,a6,3918 <main.c.44cfdda9+0x553>
    38bc:	00271b93          	slli	s7,a4,0x2
    38c0:	00eb8bb3          	add	s7,s7,a4
    38c4:	002b9b93          	slli	s7,s7,0x2
    38c8:	00160713          	addi	a4,a2,1
    38cc:	00271c93          	slli	s9,a4,0x2
    38d0:	01780633          	add	a2,a6,s7
    38d4:	41078833          	sub	a6,a5,a6
    38d8:	00ec8cb3          	add	s9,s9,a4
    38dc:	00261793          	slli	a5,a2,0x2
    38e0:	00180813          	addi	a6,a6,1
    38e4:	00f98633          	add	a2,s3,a5
    38e8:	002c9c93          	slli	s9,s9,0x2
    38ec:	00281813          	slli	a6,a6,0x2
    38f0:	00c80c33          	add	s8,a6,a2
    38f4:	00060793          	mv	a5,a2
    38f8:	0007a703          	lw	a4,0(a5)
    38fc:	00478793          	addi	a5,a5,4
    3900:	00170713          	addi	a4,a4,1
    3904:	fee7ae23          	sw	a4,-4(a5)
    3908:	fefc18e3          	bne	s8,a5,38f8 <main.c.44cfdda9+0x533>
    390c:	014b8b93          	addi	s7,s7,20 # 8014 <game_scene.c.f9c8488d+0x1cec>
    3910:	05060613          	addi	a2,a2,80
    3914:	fd7c9ee3          	bne	s9,s7,38f0 <main.c.44cfdda9+0x52b>
    3918:	001f8793          	addi	a5,t6,1
    391c:	008e8e93          	addi	t4,t4,8
    3920:	010f0613          	addi	a2,t5,16
    3924:	05f50463          	beq	a0,t6,396c <main.c.44cfdda9+0x5a7>
    3928:	00862803          	lw	a6,8(a2)
    392c:	008f2703          	lw	a4,8(t5)
    3930:	00e86a63          	bltu	a6,a4,3944 <main.c.44cfdda9+0x57f>
    3934:	00465703          	lhu	a4,4(a2)
    3938:	00060f13          	mv	t5,a2
    393c:	00078f93          	mv	t6,a5
    3940:	e4e4fce3          	bgeu	s1,a4,3798 <main.c.44cfdda9+0x3d3>
    3944:	00600513          	li	a0,6
    3948:	b05fe0ef          	jal	ra,244c <fail>
    394c:	0c000b13          	li	s6,192
    3950:	00600813          	li	a6,6
    3954:	ec0ff06f          	j	3014 <build+0x188>
    3958:	015ea023          	sw	s5,0(t4)
    395c:	001f8793          	addi	a5,t6,1
    3960:	008e8e93          	addi	t4,t4,8
    3964:	010f0613          	addi	a2,t5,16
    3968:	fdf510e3          	bne	a0,t6,3928 <main.c.44cfdda9+0x563>
    396c:	00012b83          	lw	s7,0(sp)
    3970:	00412d03          	lw	s10,4(sp)
    3974:	00098713          	mv	a4,s3
    3978:	00000793          	li	a5,0
    397c:	00f32023          	sw	a5,0(t1)
    3980:	00072603          	lw	a2,0(a4)
    3984:	00470713          	addi	a4,a4,4
    3988:	00830313          	addi	t1,t1,8
    398c:	fec32e23          	sw	a2,-4(t1)
    3990:	fef72e23          	sw	a5,-4(a4)
    3994:	00c787b3          	add	a5,a5,a2
    3998:	fee392e3          	bne	t2,a4,397c <main.c.44cfdda9+0x5b7>
    399c:	00000813          	li	a6,0
    39a0:	100d0c63          	beqz	s10,3ab8 <main.c.44cfdda9+0x6f3>
    39a4:	00010f37          	lui	t5,0x10
    39a8:	fff00f93          	li	t6,-1
    39ac:	ffff0f13          	addi	t5,t5,-1 # ffff <game_scene.c.f9c8488d+0x9cd7>
    39b0:	00498993          	addi	s3,s3,4
    39b4:	0003a603          	lw	a2,0(t2)
    39b8:	09f60263          	beq	a2,t6,3a3c <main.c.44cfdda9+0x677>
    39bc:	0043a583          	lw	a1,4(t2)
    39c0:	01e67733          	and	a4,a2,t5
    39c4:	01065613          	srli	a2,a2,0x10
    39c8:	01e5f333          	and	t1,a1,t5
    39cc:	0105d593          	srli	a1,a1,0x10
    39d0:	0665e663          	bltu	a1,t1,3a3c <main.c.44cfdda9+0x677>
    39d4:	06e66463          	bltu	a2,a4,3a3c <main.c.44cfdda9+0x677>
    39d8:	00231e13          	slli	t3,t1,0x2
    39dc:	006e0e33          	add	t3,t3,t1
    39e0:	00158593          	addi	a1,a1,1
    39e4:	002e1e13          	slli	t3,t3,0x2
    39e8:	01c60333          	add	t1,a2,t3
    39ec:	00259293          	slli	t0,a1,0x2
    39f0:	40c70eb3          	sub	t4,a4,a2
    39f4:	00231313          	slli	t1,t1,0x2
    39f8:	00b282b3          	add	t0,t0,a1
    39fc:	002e9e93          	slli	t4,t4,0x2
    3a00:	01330333          	add	t1,t1,s3
    3a04:	00229293          	slli	t0,t0,0x2
    3a08:	ffce8e93          	addi	t4,t4,-4
    3a0c:	006e8633          	add	a2,t4,t1
    3a10:	00062703          	lw	a4,0(a2)
    3a14:	00460613          	addi	a2,a2,4
    3a18:	00170593          	addi	a1,a4,1
    3a1c:	00271713          	slli	a4,a4,0x2
    3a20:	feb62e23          	sw	a1,-4(a2)
    3a24:	00e68733          	add	a4,a3,a4
    3a28:	01072023          	sw	a6,0(a4)
    3a2c:	fe6612e3          	bne	a2,t1,3a10 <main.c.44cfdda9+0x64b>
    3a30:	014e0e13          	addi	t3,t3,20
    3a34:	05030313          	addi	t1,t1,80
    3a38:	fc5e1ae3          	bne	t3,t0,3a0c <main.c.44cfdda9+0x647>
    3a3c:	00180713          	addi	a4,a6,1
    3a40:	00838393          	addi	t2,t2,8
    3a44:	07050a63          	beq	a0,a6,3ab8 <main.c.44cfdda9+0x6f3>
    3a48:	00070813          	mv	a6,a4
    3a4c:	f69ff06f          	j	39b4 <main.c.44cfdda9+0x5ef>
    3a50:	00f74703          	lbu	a4,15(a4)
    3a54:	dedff06f          	j	3840 <main.c.44cfdda9+0x47b>
    3a58:	004f9613          	slli	a2,t6,0x4
    3a5c:	00c70633          	add	a2,a4,a2
    3a60:	001f8793          	addi	a5,t6,1
    3a64:	e08ff06f          	j	306c <build+0x1e0>
    3a68:	fff00793          	li	a5,-1
    3a6c:	00fea023          	sw	a5,0(t4)
    3a70:	ea9ff06f          	j	3918 <main.c.44cfdda9+0x553>
    3a74:	01358593          	addi	a1,a1,19
    3a78:	12060693          	addi	a3,a2,288
    3a7c:	00280637          	lui	a2,0x280
    3a80:	00d706b3          	add	a3,a4,a3
    3a84:	44c60613          	addi	a2,a2,1100 # 28044c <__freertos_irq_stack_top+0x2695dc>
    3a88:	00c6a023          	sw	a2,0(a3)
    3a8c:	ff000637          	lui	a2,0xff000
    3a90:	06060613          	addi	a2,a2,96 # ff000060 <__freertos_irq_stack_top+0xfefe91f0>
    3a94:	00a6a423          	sw	a0,8(a3)
    3a98:	00b6a223          	sw	a1,4(a3)
    3a9c:	00c6a623          	sw	a2,12(a3)
    3aa0:	01378513          	addi	a0,a5,19
    3aa4:	c25ff06f          	j	36c8 <main.c.44cfdda9+0x303>
    3aa8:	e8030ee3          	beqz	t1,3944 <main.c.44cfdda9+0x57f>
    3aac:	e8098ce3          	beqz	s3,3944 <main.c.44cfdda9+0x57f>
    3ab0:	c8069ce3          	bnez	a3,3748 <main.c.44cfdda9+0x383>
    3ab4:	e91ff06f          	j	3944 <main.c.44cfdda9+0x57f>
    3ab8:	02f8a423          	sw	a5,40(a7)
    3abc:	01012783          	lw	a5,16(sp)
    3ac0:	05812703          	lw	a4,88(sp)
    3ac4:	0ac12083          	lw	ra,172(sp)
    3ac8:	40fb87b3          	sub	a5,s7,a5
    3acc:	00f72023          	sw	a5,0(a4)
    3ad0:	f8b0c7b7          	lui	a5,0xf8b0c
    3ad4:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af5188>
    3ad8:	05c12703          	lw	a4,92(sp)
    3adc:	0a812403          	lw	s0,168(sp)
    3ae0:	417787b3          	sub	a5,a5,s7
    3ae4:	00f72023          	sw	a5,0(a4)
    3ae8:	0a412483          	lw	s1,164(sp)
    3aec:	0a012903          	lw	s2,160(sp)
    3af0:	09c12983          	lw	s3,156(sp)
    3af4:	09812a03          	lw	s4,152(sp)
    3af8:	09412a83          	lw	s5,148(sp)
    3afc:	09012b03          	lw	s6,144(sp)
    3b00:	08c12b83          	lw	s7,140(sp)
    3b04:	08812c03          	lw	s8,136(sp)
    3b08:	08412c83          	lw	s9,132(sp)
    3b0c:	08012d03          	lw	s10,128(sp)
    3b10:	07c12d83          	lw	s11,124(sp)
    3b14:	0b010113          	addi	sp,sp,176
    3b18:	00008067          	ret
    3b1c:	00c6a583          	lw	a1,12(a3)
    3b20:	0045f593          	andi	a1,a1,4
    3b24:	dc059463          	bnez	a1,30ec <build+0x260>
    3b28:	d5cff06f          	j	3084 <build+0x1f8>
    3b2c:	fff5c593          	not	a1,a1
    3b30:	0085d593          	srli	a1,a1,0x8
    3b34:	fff5c593          	not	a1,a1
    3b38:	d74ff06f          	j	30ac <build+0x220>
    3b3c:	ff882783          	lw	a5,-8(a6)
    3b40:	00500513          	li	a0,5
    3b44:	909fe0ef          	jal	ra,244c <fail>
