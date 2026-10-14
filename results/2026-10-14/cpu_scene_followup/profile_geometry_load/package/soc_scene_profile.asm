
C:\Users\jinch\OneDrive\Competition\FPGA\Engine\build\platform_software\soc_scene_profile\soc_scene_profile.elf:     file format elf32-littleriscv


Disassembly of section .init:

00001000 <_start>:
    1000:	00003197          	auipc	gp,0x3
    1004:	b5018193          	addi	gp,gp,-1200 # 3b50 <__global_pointer$>

00001008 <init>:
    1008:	00015117          	auipc	sp,0x15
    100c:	4d810113          	addi	sp,sp,1240 # 164e0 <__freertos_irq_stack_top>
    1010:	00002517          	auipc	a0,0x2
    1014:	1f850513          	addi	a0,a0,504 # 3208 <_data>
    1018:	00002597          	auipc	a1,0x2
    101c:	1f058593          	addi	a1,a1,496 # 3208 <_data>
    1020:	82418613          	addi	a2,gp,-2012 # 3374 <__bss_start>
    1024:	00c5fc63          	bgeu	a1,a2,103c <init+0x34>
    1028:	00052283          	lw	t0,0(a0)
    102c:	0055a023          	sw	t0,0(a1)
    1030:	00450513          	addi	a0,a0,4
    1034:	00458593          	addi	a1,a1,4
    1038:	fec5e8e3          	bltu	a1,a2,1028 <init+0x20>
    103c:	82418513          	addi	a0,gp,-2012 # 3374 <__bss_start>
    1040:	00014597          	auipc	a1,0x14
    1044:	4a058593          	addi	a1,a1,1184 # 154e0 <_end>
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
    10a4:	00e7a423          	sw	a4,8(a5) # f8010008 <__freertos_irq_stack_top+0xf7ff9b28>
    10a8:	00700713          	li	a4,7
    10ac:	00e7a623          	sw	a4,12(a5)
    10b0:	00a03737          	lui	a4,0xa03
    10b4:	00a007b7          	lui	a5,0xa00
    10b8:	a2070713          	addi	a4,a4,-1504 # a02a20 <__freertos_irq_stack_top+0x9ec540>
    10bc:	0007a023          	sw	zero,0(a5) # a00000 <__freertos_irq_stack_top+0x9e9b20>
    10c0:	00478793          	addi	a5,a5,4
    10c4:	fee79ce3          	bne	a5,a4,10bc <main+0x58>
    10c8:	50524737          	lui	a4,0x50524
    10cc:	00a007b7          	lui	a5,0xa00
    10d0:	63170713          	addi	a4,a4,1585 # 50524631 <__freertos_irq_stack_top+0x5050e151>
    10d4:	00e7a023          	sw	a4,0(a5) # a00000 <__freertos_irq_stack_top+0x9e9b20>
    10d8:	00100713          	li	a4,1
    10dc:	00e7a223          	sw	a4,4(a5)
    10e0:	00e7a423          	sw	a4,8(a5)
    10e4:	09777737          	lui	a4,0x9777
    10e8:	46970713          	addi	a4,a4,1129 # 9777469 <__freertos_irq_stack_top+0x9760f89>
    10ec:	00e7a823          	sw	a4,16(a5)
    10f0:	00c00713          	li	a4,12
    10f4:	00e7aa23          	sw	a4,20(a5)
    10f8:	0c000713          	li	a4,192
    10fc:	00e7ae23          	sw	a4,28(a5)
    1100:	f81027b7          	lui	a5,0xf8102
    1104:	0007a683          	lw	a3,0(a5) # f8102000 <__freertos_irq_stack_top+0xf80ebb20>
    1108:	504c4737          	lui	a4,0x504c4
    110c:	15470713          	addi	a4,a4,340 # 504c4154 <__freertos_irq_stack_top+0x504adc74>
    1110:	0ce69063          	bne	a3,a4,11d0 <main+0x16c>
    1114:	0047a683          	lw	a3,4(a5)
    1118:	000105b7          	lui	a1,0x10
    111c:	00158713          	addi	a4,a1,1 # 10001 <game_scene.c.2f9f1824+0x9c23>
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
    1158:	81018b13          	addi	s6,gp,-2032 # 3360 <colors.0>
    115c:	fff58793          	addi	a5,a1,-1
    1160:	00f12c23          	sw	a5,24(sp)
    1164:	000037b7          	lui	a5,0x3
    1168:	20878793          	addi	a5,a5,520 # 3208 <_data>
    116c:	00f12e23          	sw	a5,28(sp)
    1170:	000037b7          	lui	a5,0x3
    1174:	25c78793          	addi	a5,a5,604 # 325c <labels.2>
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
    11a4:	4afd8463          	beq	s11,a5,164c <main+0x5e8>
    11a8:	01400793          	li	a5,20
    11ac:	4efd8863          	beq	s11,a5,169c <main+0x638>
    11b0:	00100793          	li	a5,1
    11b4:	4cfd8c63          	beq	s11,a5,168c <main+0x628>
    11b8:	00600793          	li	a5,6
    11bc:	4afd9063          	bne	s11,a5,165c <main+0x5f8>
    11c0:	ffd00313          	li	t1,-3
    11c4:	01800993          	li	s3,24
    11c8:	00800513          	li	a0,8
    11cc:	0180006f          	j	11e4 <main+0x180>
    11d0:	00100513          	li	a0,1
    11d4:	6ad000ef          	jal	ra,2080 <fail>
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
    1204:	1cf5eee3          	bltu	a1,a5,1be0 <main+0xb7c>
    1208:	01812583          	lw	a1,24(sp)
    120c:	01099893          	slli	a7,s3,0x10
    1210:	00800eb7          	lui	t4,0x800
    1214:	00b575b3          	and	a1,a0,a1
    1218:	0115e5b3          	or	a1,a1,a7
    121c:	00b72423          	sw	a1,8(a4) # 810008 <__freertos_irq_stack_top+0x7f9b28>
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
    1258:	00058023          	sb	zero,0(a1) # c000 <game_scene.c.2f9f1824+0x5c22>
    125c:	00158593          	addi	a1,a1,1
    1260:	ff059ce3          	bne	a1,a6,1258 <main+0x1f4>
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
    1298:	00078a13          	mv	s4,a5
    129c:	00c12623          	sw	a2,12(sp)
    12a0:	00d12823          	sw	a3,16(sp)
    12a4:	00e12a23          	sw	a4,20(sp)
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
    12dc:	19b66863          	bltu	a2,s11,146c <main+0x408>
    12e0:	22cd8063          	beq	s11,a2,1500 <main+0x49c>
    12e4:	1e6cfc63          	bgeu	s9,t1,14dc <main+0x478>
    12e8:	01bd6663          	bltu	s10,s11,12f4 <main+0x290>
    12ec:	00042e03          	lw	t3,0(s0)
    12f0:	000e0067          	jr	t3
    12f4:	ff880693          	addi	a3,a6,-8
    12f8:	02d685b3          	mul	a1,a3,a3
    12fc:	00300613          	li	a2,3
    1300:	ff878e13          	addi	t3,a5,-8
    1304:	03ce08b3          	mul	a7,t3,t3
    1308:	00b888b3          	add	a7,a7,a1
    130c:	25767463          	bgeu	a2,s7,1554 <main+0x4f0>
    1310:	00700f93          	li	t6,7
    1314:	29fd8063          	beq	s11,t6,1594 <main+0x530>
    1318:	03000e13          	li	t3,48
    131c:	211e4663          	blt	t3,a7,1528 <main+0x4c4>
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
    134c:	00c12603          	lw	a2,12(sp)
    1350:	01012683          	lw	a3,16(sp)
    1354:	01412703          	lw	a4,20(sp)
    1358:	001d8d93          	addi	s11,s11,1
    135c:	01a00593          	li	a1,26
    1360:	000a0793          	mv	a5,s4
    1364:	002b0b13          	addi	s6,s6,2
    1368:	00168693          	addi	a3,a3,1
    136c:	02070713          	addi	a4,a4,32
    1370:	00160613          	addi	a2,a2,1
    1374:	32bd8c63          	beq	s11,a1,16ac <main+0x648>
    1378:	00078e13          	mv	t3,a5
    137c:	e21ff06f          	j	119c <main+0x138>
    1380:	fe080493          	addi	s1,a6,-32
    1384:	fe078e13          	addi	t3,a5,-32
    1388:	029484b3          	mul	s1,s1,s1
    138c:	2a300a93          	li	s5,675
    1390:	00b12423          	sw	a1,8(sp)
    1394:	03ce0e33          	mul	t3,t3,t3
    1398:	009e0e33          	add	t3,t3,s1
    139c:	03cacc63          	blt	s5,t3,13d4 <main+0x370>
    13a0:	0ff00593          	li	a1,255
    13a4:	1fc5c063          	blt	a1,t3,1584 <main+0x520>
    13a8:	00070023          	sb	zero,0(a4)
    13ac:	ffd00593          	li	a1,-3
    13b0:	00b700a3          	sb	a1,1(a4)
    13b4:	00178793          	addi	a5,a5,1
    13b8:	00270713          	addi	a4,a4,2
    13bc:	00168693          	addi	a3,a3,1
    13c0:	f6f50ee3          	beq	a0,a5,133c <main+0x2d8>
    13c4:	fe078e13          	addi	t3,a5,-32
    13c8:	03ce0e33          	mul	t3,t3,t3
    13cc:	009e0e33          	add	t3,t3,s1
    13d0:	fdcad8e3          	bge	s5,t3,13a0 <main+0x33c>
    13d4:	00812583          	lw	a1,8(sp)
    13d8:	0f800e13          	li	t3,248
    13dc:	01f00493          	li	s1,31
    13e0:	0700006f          	j	1450 <main+0x3ec>
    13e4:	00b12423          	sw	a1,8(sp)
    13e8:	00300e13          	li	t3,3
    13ec:	ffe78593          	addi	a1,a5,-2
    13f0:	01f00a93          	li	s5,31
    13f4:	ff800493          	li	s1,-8
    13f8:	02be7263          	bgeu	t3,a1,141c <main+0x3b8>
    13fc:	01570023          	sb	s5,0(a4)
    1400:	009700a3          	sb	s1,1(a4)
    1404:	00178793          	addi	a5,a5,1
    1408:	00270713          	addi	a4,a4,2
    140c:	00168693          	addi	a3,a3,1
    1410:	f2f506e3          	beq	a0,a5,133c <main+0x2d8>
    1414:	ffe78593          	addi	a1,a5,-2
    1418:	febe62e3          	bltu	t3,a1,13fc <main+0x398>
    141c:	00812583          	lw	a1,8(sp)
    1420:	07f00e13          	li	t3,127
    1424:	0ff00493          	li	s1,255
    1428:	0280006f          	j	1450 <main+0x3ec>
    142c:	00700e13          	li	t3,7
    1430:	01f00a93          	li	s5,31
    1434:	ff800493          	li	s1,-8
    1438:	00b12423          	sw	a1,8(sp)
    143c:	ff478593          	addi	a1,a5,-12
    1440:	0cbe7663          	bgeu	t3,a1,150c <main+0x4a8>
    1444:	00812583          	lw	a1,8(sp)
    1448:	0ff00e13          	li	t3,255
    144c:	0c000493          	li	s1,192
    1450:	00970023          	sb	s1,0(a4)
    1454:	01c700a3          	sb	t3,1(a4)
    1458:	00178793          	addi	a5,a5,1
    145c:	00270713          	addi	a4,a4,2
    1460:	00168693          	addi	a3,a3,1
    1464:	ecf50ce3          	beq	a0,a5,133c <main+0x2d8>
    1468:	e7b67ce3          	bgeu	a2,s11,12e0 <main+0x27c>
    146c:	f6fc66e3          	bltu	s8,a5,13d8 <main+0x374>
    1470:	03f7de33          	divu	t3,a5,t6
    1474:	01ce8e33          	add	t3,t4,t3
    1478:	000e4e03          	lbu	t3,0(t3)
    147c:	f40e0ee3          	beqz	t3,13d8 <main+0x374>
    1480:	00d00493          	li	s1,13
    1484:	f504eae3          	bltu	s1,a6,13d8 <main+0x374>
    1488:	03f7f4b3          	remu	s1,a5,t6
    148c:	00500a93          	li	s5,5
    1490:	f55484e3          	beq	s1,s5,13d8 <main+0x374>
    1494:	fbfe0e13          	addi	t3,t3,-65
    1498:	003e1a93          	slli	s5,t3,0x3
    149c:	41ca8e33          	sub	t3,s5,t3
    14a0:	00412a83          	lw	s5,4(sp)
    14a4:	01ca8e33          	add	t3,s5,t3
    14a8:	011e0e33          	add	t3,t3,a7
    14ac:	024e4e03          	lbu	t3,36(t3)
    14b0:	01000a93          	li	s5,16
    14b4:	009adab3          	srl	s5,s5,s1
    14b8:	015e7e33          	and	t3,t3,s5
    14bc:	f00e0ee3          	beqz	t3,13d8 <main+0x374>
    14c0:	01600a93          	li	s5,22
    14c4:	0fd00e13          	li	t3,253
    14c8:	02000493          	li	s1,32
    14cc:	f95d92e3          	bne	s11,s5,1450 <main+0x3ec>
    14d0:	00700e13          	li	t3,7
    14d4:	0e000493          	li	s1,224
    14d8:	f79ff06f          	j	1450 <main+0x3ec>
    14dc:	0dc3de03          	lhu	t3,220(t2)
    14e0:	0027d493          	srli	s1,a5,0x2
    14e4:	409584b3          	sub	s1,a1,s1
    14e8:	409e5e33          	sra	t3,t3,s1
    14ec:	001e7e13          	andi	t3,t3,1
    14f0:	ee0e04e3          	beqz	t3,13d8 <main+0x374>
    14f4:	0cf00e13          	li	t3,207
    14f8:	0fb00493          	li	s1,251
    14fc:	f55ff06f          	j	1450 <main+0x3ec>
    1500:	03900e13          	li	t3,57
    1504:	0c900493          	li	s1,201
    1508:	f49ff06f          	j	1450 <main+0x3ec>
    150c:	01570023          	sb	s5,0(a4)
    1510:	009700a3          	sb	s1,1(a4)
    1514:	00178793          	addi	a5,a5,1
    1518:	00270713          	addi	a4,a4,2
    151c:	00168693          	addi	a3,a3,1
    1520:	f0f51ee3          	bne	a0,a5,143c <main+0x3d8>
    1524:	e19ff06f          	j	133c <main+0x2d8>
    1528:	01f00893          	li	a7,31
    152c:	01170023          	sb	a7,0(a4)
    1530:	ff800893          	li	a7,-8
    1534:	011700a3          	sb	a7,1(a4)
    1538:	00178793          	addi	a5,a5,1
    153c:	00270713          	addi	a4,a4,2
    1540:	def50ee3          	beq	a0,a5,133c <main+0x2d8>
    1544:	ff878e13          	addi	t3,a5,-8
    1548:	03ce08b3          	mul	a7,t3,t3
    154c:	00b888b3          	add	a7,a7,a1
    1550:	dd7660e3          	bltu	a2,s7,1310 <main+0x2ac>
    1554:	03100e13          	li	t3,49
    1558:	fd1e48e3          	blt	t3,a7,1528 <main+0x4c4>
    155c:	00800e13          	li	t3,8
    1560:	071e5a63          	bge	t3,a7,15d4 <main+0x570>
    1564:	ffcb5883          	lhu	a7,-4(s6)
    1568:	00178793          	addi	a5,a5,1
    156c:	00270713          	addi	a4,a4,2
    1570:	0088de13          	srli	t3,a7,0x8
    1574:	ffc70fa3          	sb	t3,-1(a4)
    1578:	ff170f23          	sb	a7,-2(a4)
    157c:	d8a792e3          	bne	a5,a0,1300 <main+0x29c>
    1580:	dbdff06f          	j	133c <main+0x2d8>
    1584:	01f00593          	li	a1,31
    1588:	00b70023          	sb	a1,0(a4)
    158c:	07800593          	li	a1,120
    1590:	e21ff06f          	j	13b0 <main+0x34c>
    1594:	41fe5493          	srai	s1,t3,0x1f
    1598:	41f6da93          	srai	s5,a3,0x1f
    159c:	01c4c8b3          	xor	a7,s1,t3
    15a0:	00dacfb3          	xor	t6,s5,a3
    15a4:	415f8e33          	sub	t3,t6,s5
    15a8:	409888b3          	sub	a7,a7,s1
    15ac:	011e08b3          	add	a7,t3,a7
    15b0:	051dc063          	blt	s11,a7,15f0 <main+0x58c>
    15b4:	07f00893          	li	a7,127
    15b8:	01170023          	sb	a7,0(a4)
    15bc:	00600893          	li	a7,6
    15c0:	011700a3          	sb	a7,1(a4)
    15c4:	00178793          	addi	a5,a5,1
    15c8:	00270713          	addi	a4,a4,2
    15cc:	d2f51ae3          	bne	a0,a5,1300 <main+0x29c>
    15d0:	d6dff06f          	j	133c <main+0x2d8>
    15d4:	fff00893          	li	a7,-1
    15d8:	01170023          	sb	a7,0(a4)
    15dc:	011700a3          	sb	a7,1(a4)
    15e0:	00178793          	addi	a5,a5,1
    15e4:	00270713          	addi	a4,a4,2
    15e8:	d0f51ce3          	bne	a0,a5,1300 <main+0x29c>
    15ec:	d51ff06f          	j	133c <main+0x2d8>
    15f0:	01f00893          	li	a7,31
    15f4:	f39ff06f          	j	152c <main+0x4c8>
    15f8:	00012883          	lw	a7,0(sp)
    15fc:	ff800593          	li	a1,-8
    1600:	00700613          	li	a2,7
    1604:	01f00e13          	li	t3,31
    1608:	0027d693          	srli	a3,a5,0x2
    160c:	02d88463          	beq	a7,a3,1634 <main+0x5d0>
    1610:	00d886b3          	add	a3,a7,a3
    1614:	02c68063          	beq	a3,a2,1634 <main+0x5d0>
    1618:	01c70023          	sb	t3,0(a4)
    161c:	00b700a3          	sb	a1,1(a4)
    1620:	00178793          	addi	a5,a5,1
    1624:	00270713          	addi	a4,a4,2
    1628:	d0a78ae3          	beq	a5,a0,133c <main+0x2d8>
    162c:	0027d693          	srli	a3,a5,0x2
    1630:	fed890e3          	bne	a7,a3,1610 <main+0x5ac>
    1634:	00070023          	sb	zero,0(a4)
    1638:	00b700a3          	sb	a1,1(a4)
    163c:	00178793          	addi	a5,a5,1
    1640:	00270713          	addi	a4,a4,2
    1644:	fca792e3          	bne	a5,a0,1608 <main+0x5a4>
    1648:	cf5ff06f          	j	133c <main+0x2d8>
    164c:	00060313          	mv	t1,a2
    1650:	02000993          	li	s3,32
    1654:	02000513          	li	a0,32
    1658:	b8dff06f          	j	11e4 <main+0x180>
    165c:	00900793          	li	a5,9
    1660:	62c7f663          	bgeu	a5,a2,1c8c <main+0xc28>
    1664:	01500793          	li	a5,21
    1668:	00060313          	mv	t1,a2
    166c:	2d000993          	li	s3,720
    1670:	00400513          	li	a0,4
    1674:	b6fd88e3          	beq	s11,a5,11e4 <main+0x180>
    1678:	01000993          	li	s3,16
    167c:	01000513          	li	a0,16
    1680:	b7b7f2e3          	bgeu	a5,s11,11e4 <main+0x180>
    1684:	04000513          	li	a0,64
    1688:	b5dff06f          	j	11e4 <main+0x180>
    168c:	ff800313          	li	t1,-8
    1690:	04000993          	li	s3,64
    1694:	04000513          	li	a0,64
    1698:	b4dff06f          	j	11e4 <main+0x180>
    169c:	00b00313          	li	t1,11
    16a0:	02000993          	li	s3,32
    16a4:	02000513          	li	a0,32
    16a8:	b3dff06f          	j	11e4 <main+0x180>
    16ac:	f81007b7          	lui	a5,0xf8100
    16b0:	00c7a703          	lw	a4,12(a5) # f810000c <__freertos_irq_stack_top+0xf80e9b2c>
    16b4:	00177713          	andi	a4,a4,1
    16b8:	52071063          	bnez	a4,1bd8 <main+0xb74>
    16bc:	00200737          	lui	a4,0x200
    16c0:	04e7a023          	sw	a4,64(a5)
    16c4:	003c2737          	lui	a4,0x3c2
    16c8:	04e7a223          	sw	a4,68(a5)
    16cc:	0ff0000f          	fence
    16d0:	00c7a703          	lw	a4,12(a5)
    16d4:	00177713          	andi	a4,a4,1
    16d8:	50071063          	bnez	a4,1bd8 <main+0xb74>
    16dc:	00100713          	li	a4,1
    16e0:	06e7ae23          	sw	a4,124(a5)
    16e4:	0ff0000f          	fence
    16e8:	00001737          	lui	a4,0x1
    16ec:	84170793          	addi	a5,a4,-1983 # 841 <CUSTOM2+0x7e6>
    16f0:	02810813          	addi	a6,sp,40
    16f4:	a0070713          	addi	a4,a4,-1536
    16f8:	2d000693          	li	a3,720
    16fc:	50000613          	li	a2,1280
    1700:	002005b7          	lui	a1,0x200
    1704:	f8100537          	lui	a0,0xf8100
    1708:	239000ef          	jal	ra,2140 <engine_fill_submit>
    170c:	4c051663          	bnez	a0,1bd8 <main+0xb74>
    1710:	02812783          	lw	a5,40(sp)
    1714:	f8100737          	lui	a4,0xf8100
    1718:	03872683          	lw	a3,56(a4) # f8100038 <__freertos_irq_stack_top+0xf80e9b58>
    171c:	40f686b3          	sub	a3,a3,a5
    1720:	fe06cce3          	bltz	a3,1718 <main+0x6b4>
    1724:	0ff0000f          	fence
    1728:	08472683          	lw	a3,132(a4)
    172c:	08072703          	lw	a4,128(a4)
    1730:	4a069063          	bnez	a3,1bd0 <main+0xb6c>
    1734:	f8101737          	lui	a4,0xf8101
    1738:	00072683          	lw	a3,0(a4) # f8101000 <__freertos_irq_stack_top+0xf80eab20>
    173c:	445357b7          	lui	a5,0x44535
    1740:	03178793          	addi	a5,a5,49 # 44535031 <__freertos_irq_stack_top+0x4451eb51>
    1744:	54f69063          	bne	a3,a5,1c84 <main+0xc20>
    1748:	00472683          	lw	a3,4(a4)
    174c:	000307b7          	lui	a5,0x30
    1750:	52f69a63          	bne	a3,a5,1c84 <main+0xc20>
    1754:	00872783          	lw	a5,8(a4)
    1758:	0097f793          	andi	a5,a5,9
    175c:	52079463          	bnez	a5,1c84 <main+0xc20>
    1760:	00c72783          	lw	a5,12(a4)
    1764:	01072603          	lw	a2,16(a4)
    1768:	50078e63          	beqz	a5,1c84 <main+0xc20>
    176c:	50060c63          	beqz	a2,1c84 <main+0xc20>
    1770:	00001837          	lui	a6,0x1
    1774:	00179793          	slli	a5,a5,0x1
    1778:	a0080813          	addi	a6,a6,-1536 # a00 <CUSTOM2+0x9a5>
    177c:	50f86463          	bltu	a6,a5,1c84 <main+0xc20>
    1780:	fff60613          	addi	a2,a2,-1
    1784:	00261693          	slli	a3,a2,0x2
    1788:	00c68533          	add	a0,a3,a2
    178c:	01e65593          	srli	a1,a2,0x1e
    1790:	ffe00637          	lui	a2,0xffe00
    1794:	00d536b3          	sltu	a3,a0,a3
    1798:	fff60613          	addi	a2,a2,-1 # ffdfffff <__freertos_irq_stack_top+0xffde9b1f>
    179c:	00c78633          	add	a2,a5,a2
    17a0:	00b686b3          	add	a3,a3,a1
    17a4:	00f637b3          	sltu	a5,a2,a5
    17a8:	00951593          	slli	a1,a0,0x9
    17ac:	00969693          	slli	a3,a3,0x9
    17b0:	01755513          	srli	a0,a0,0x17
    17b4:	00d566b3          	or	a3,a0,a3
    17b8:	00c58633          	add	a2,a1,a2
    17bc:	40f007b3          	neg	a5,a5
    17c0:	00b635b3          	sltu	a1,a2,a1
    17c4:	40d787b3          	sub	a5,a5,a3
    17c8:	4ab79e63          	bne	a5,a1,1c84 <main+0xc20>
    17cc:	ffc007b7          	lui	a5,0xffc00
    17d0:	ffe78793          	addi	a5,a5,-2 # ffbffffe <__freertos_irq_stack_top+0xffbe9b1e>
    17d4:	4ac7f863          	bgeu	a5,a2,1c84 <main+0xc20>
    17d8:	002007b7          	lui	a5,0x200
    17dc:	00f72a23          	sw	a5,20(a4)
    17e0:	004007b7          	lui	a5,0x400
    17e4:	00f72c23          	sw	a5,24(a4)
    17e8:	01072e23          	sw	a6,28(a4)
    17ec:	02072023          	sw	zero,32(a4)
    17f0:	0ff0000f          	fence
    17f4:	00100793          	li	a5,1
    17f8:	02f72223          	sw	a5,36(a4)
    17fc:	0ff0000f          	fence
    1800:	f8101637          	lui	a2,0xf8101
    1804:	00862783          	lw	a5,8(a2) # f8101008 <__freertos_irq_stack_top+0xf80eab28>
    1808:	0087f713          	andi	a4,a5,8
    180c:	fe071ce3          	bnez	a4,1804 <main+0x7a0>
    1810:	0107f713          	andi	a4,a5,16
    1814:	fe0718e3          	bnez	a4,1804 <main+0x7a0>
    1818:	0017f793          	andi	a5,a5,1
    181c:	fe0784e3          	beqz	a5,1804 <main+0x7a0>
    1820:	f81007b7          	lui	a5,0xf8100
    1824:	00c7a703          	lw	a4,12(a5) # f810000c <__freertos_irq_stack_top+0xf80e9b2c>
    1828:	00177713          	andi	a4,a4,1
    182c:	44071c63          	bnez	a4,1c84 <main+0xc20>
    1830:	008006b7          	lui	a3,0x800
    1834:	04d7a423          	sw	a3,72(a5)
    1838:	00890737          	lui	a4,0x890
    183c:	04e7a623          	sw	a4,76(a5)
    1840:	0ff0000f          	fence
    1844:	00c7a703          	lw	a4,12(a5)
    1848:	00177713          	andi	a4,a4,1
    184c:	42071c63          	bnez	a4,1c84 <main+0xc20>
    1850:	00700713          	li	a4,7
    1854:	0ae7a423          	sw	a4,168(a5)
    1858:	0ff0000f          	fence
    185c:	0047a583          	lw	a1,4(a5)
    1860:	00050737          	lui	a4,0x50
    1864:	42e59063          	bne	a1,a4,1c84 <main+0xc20>
    1868:	00c7a703          	lw	a4,12(a5)
    186c:	00177713          	andi	a4,a4,1
    1870:	40071a63          	bnez	a4,1c84 <main+0xc20>
    1874:	0cd7a823          	sw	a3,208(a5)
    1878:	00804737          	lui	a4,0x804
    187c:	0ce7aa23          	sw	a4,212(a5)
    1880:	04000713          	li	a4,64
    1884:	0ce7ac23          	sw	a4,216(a5)
    1888:	0ff0000f          	fence
    188c:	00810737          	lui	a4,0x810
    1890:	40070e13          	addi	t3,a4,1024 # 810400 <__freertos_irq_stack_top+0x7f9f20>
    1894:	08e12023          	sw	a4,128(sp)
    1898:	04e12823          	sw	a4,80(sp)
    189c:	00850737          	lui	a4,0x850
    18a0:	40070713          	addi	a4,a4,1024 # 850400 <__freertos_irq_stack_top+0x839f20>
    18a4:	000017b7          	lui	a5,0x1
    18a8:	09c12423          	sw	t3,136(sp)
    18ac:	04e12c23          	sw	a4,88(sp)
    18b0:	00819e37          	lui	t3,0x819
    18b4:	00859737          	lui	a4,0x859
    18b8:	08012e23          	sw	zero,156(sp)
    18bc:	06012623          	sw	zero,108(sp)
    18c0:	a0078693          	addi	a3,a5,-1536 # a00 <CUSTOM2+0x9a5>
    18c4:	01a00313          	li	t1,26
    18c8:	00100893          	li	a7,1
    18cc:	00400837          	lui	a6,0x400
    18d0:	50000513          	li	a0,1280
    18d4:	2d000593          	li	a1,720
    18d8:	09c12823          	sw	t3,144(sp)
    18dc:	06e12023          	sw	a4,96(sp)
    18e0:	0081ce37          	lui	t3,0x81c
    18e4:	0085c737          	lui	a4,0x85c
    18e8:	08012623          	sw	zero,140(sp)
    18ec:	08012c23          	sw	zero,152(sp)
    18f0:	04012e23          	sw	zero,92(sp)
    18f4:	06012423          	sw	zero,104(sp)
    18f8:	08612223          	sw	t1,132(sp)
    18fc:	09c12a23          	sw	t3,148(sp)
    1900:	09110f23          	sb	a7,158(sp)
    1904:	07012823          	sw	a6,112(sp)
    1908:	06a12a23          	sw	a0,116(sp)
    190c:	06b12c23          	sw	a1,120(sp)
    1910:	06d12e23          	sw	a3,124(sp)
    1914:	04612a23          	sw	t1,84(sp)
    1918:	06e12223          	sw	a4,100(sp)
    191c:	07110723          	sb	a7,110(sp)
    1920:	05012023          	sw	a6,64(sp)
    1924:	04a12223          	sw	a0,68(sp)
    1928:	04b12423          	sw	a1,72(sp)
    192c:	04d12623          	sw	a3,76(sp)
    1930:	00862703          	lw	a4,8(a2)
    1934:	84178793          	addi	a5,a5,-1983
    1938:	08f11e23          	sh	a5,156(sp)
    193c:	06f11623          	sh	a5,108(sp)
    1940:	00177793          	andi	a5,a4,1
    1944:	34078063          	beqz	a5,1c84 <main+0xc20>
    1948:	00277713          	andi	a4,a4,2
    194c:	32070c63          	beqz	a4,1c84 <main+0xc20>
    1950:	02862683          	lw	a3,40(a2)
    1954:	06d12823          	sw	a3,112(sp)
    1958:	00c62783          	lw	a5,12(a2)
    195c:	06f12a23          	sw	a5,116(sp)
    1960:	01062783          	lw	a5,16(a2)
    1964:	06f12c23          	sw	a5,120(sp)
    1968:	01c62783          	lw	a5,28(a2)
    196c:	06f12e23          	sw	a5,124(sp)
    1970:	02c62703          	lw	a4,44(a2)
    1974:	30e6f863          	bgeu	a3,a4,1c84 <main+0xc20>
    1978:	100007b7          	lui	a5,0x10000
    197c:	30e7e463          	bltu	a5,a4,1c84 <main+0xc20>
    1980:	f81007b7          	lui	a5,0xf8100
    1984:	00c7a603          	lw	a2,12(a5) # f810000c <__freertos_irq_stack_top+0xf80e9b2c>
    1988:	00167613          	andi	a2,a2,1
    198c:	2e061c63          	bnez	a2,1c84 <main+0xc20>
    1990:	04d7a023          	sw	a3,64(a5)
    1994:	04e7a223          	sw	a4,68(a5)
    1998:	0ff0000f          	fence
    199c:	00c7a703          	lw	a4,12(a5)
    19a0:	00177713          	andi	a4,a4,1
    19a4:	2e071063          	bnez	a4,1c84 <main+0xc20>
    19a8:	00100713          	li	a4,1
    19ac:	06e7ae23          	sw	a4,124(a5)
    19b0:	0ff0000f          	fence
    19b4:	000037b7          	lui	a5,0x3
    19b8:	25c78793          	addi	a5,a5,604 # 325c <labels.2>
    19bc:	0f078993          	addi	s3,a5,240
    19c0:	10078793          	addi	a5,a5,256
    19c4:	00f12423          	sw	a5,8(sp)
    19c8:	000037b7          	lui	a5,0x3
    19cc:	49878c93          	addi	s9,a5,1176 # 3498 <game>
    19d0:	000147b7          	lui	a5,0x14
    19d4:	49878793          	addi	a5,a5,1176 # 14498 <game_scene.c.2f9f1824+0xe0ba>
    19d8:	00f12623          	sw	a5,12(sp)
    19dc:	000017b7          	lui	a5,0x1
    19e0:	80078793          	addi	a5,a5,-2048 # 800 <CUSTOM2+0x7a5>
    19e4:	00f12023          	sw	a5,0(sp)
    19e8:	000037b7          	lui	a5,0x3
    19ec:	000158b7          	lui	a7,0x15
    19f0:	49c78793          	addi	a5,a5,1180 # 349c <game+0x4>
    19f4:	82818413          	addi	s0,gp,-2008 # 3378 <before>
    19f8:	49888c13          	addi	s8,a7,1176 # 15498 <game_scene.c.2f9f1824+0xf0ba>
    19fc:	00f12823          	sw	a5,16(sp)
    1a00:	00012737          	lui	a4,0x12
    1a04:	00000793          	li	a5,0
    1a08:	04870713          	addi	a4,a4,72 # 12048 <game_scene.c.2f9f1824+0xbc6a>
    1a0c:	00fc86b3          	add	a3,s9,a5
    1a10:	00068023          	sb	zero,0(a3) # 800000 <__freertos_irq_stack_top+0x7e9b20>
    1a14:	00178793          	addi	a5,a5,1
    1a18:	fee79ae3          	bne	a5,a4,1a0c <main+0x9a8>
    1a1c:	013537b7          	lui	a5,0x1353
    1a20:	83978793          	addi	a5,a5,-1991 # 1352839 <__freertos_irq_stack_top+0x133c359>
    1a24:	00fc2023          	sw	a5,0(s8)
    1a28:	00fc2223          	sw	a5,4(s8)
    1a2c:	00012783          	lw	a5,0(sp)
    1a30:	00c12703          	lw	a4,12(sp)
    1a34:	fff00693          	li	a3,-1
    1a38:	02fc1b23          	sh	a5,54(s8)
    1a3c:	7ff00793          	li	a5,2047
    1a40:	00f71023          	sh	a5,0(a4)
    1a44:	fff78793          	addi	a5,a5,-1
    1a48:	00270713          	addi	a4,a4,2
    1a4c:	fed79ae3          	bne	a5,a3,1a40 <main+0x9dc>
    1a50:	0001e7b7          	lui	a5,0x1e
    1a54:	02fc2623          	sw	a5,44(s8)
    1a58:	000247b7          	lui	a5,0x24
    1a5c:	02fc2823          	sw	a5,48(s8)
    1a60:	30300793          	li	a5,771
    1a64:	04fc1023          	sh	a5,64(s8)
    1a68:	02800793          	li	a5,40
    1a6c:	02fc1e23          	sh	a5,60(s8)
    1a70:	06400793          	li	a5,100
    1a74:	04fc1223          	sh	a5,68(s8)
    1a78:	00009f37          	lui	t5,0x9
    1a7c:	00100793          	li	a5,1
    1a80:	00200eb7          	lui	t4,0x200
    1a84:	0009ab83          	lw	s7,0(s3)
    1a88:	034c5503          	lhu	a0,52(s8)
    1a8c:	01cc2803          	lw	a6,28(s8)
    1a90:	04fc0323          	sb	a5,70(s8)
    1a94:	00000693          	li	a3,0
    1a98:	00000613          	li	a2,0
    1a9c:	7ff00b13          	li	s6,2047
    1aa0:	800f0f13          	addi	t5,t5,-2048 # 8800 <game_scene.c.2f9f1824+0x2422>
    1aa4:	fffe8e93          	addi	t4,t4,-1 # 1fffff <__freertos_irq_stack_top+0x1e9b1f>
    1aa8:	02500a93          	li	s5,37
    1aac:	3e800a13          	li	s4,1000
    1ab0:	2f800913          	li	s2,760
    1ab4:	25800493          	li	s1,600
    1ab8:	00100093          	li	ra,1
    1abc:	000083b7          	lui	t2,0x8
    1ac0:	fff00313          	li	t1,-1
    1ac4:	0c80006f          	j	1b8c <main+0xb28>
    1ac8:	40eb0733          	sub	a4,s6,a4
    1acc:	01071d93          	slli	s11,a4,0x10
    1ad0:	010ddd93          	srli	s11,s11,0x10
    1ad4:	03d00613          	li	a2,61
    1ad8:	035682b3          	mul	t0,a3,s5
    1adc:	01ed87b3          	add	a5,s11,t5
    1ae0:	00179793          	slli	a5,a5,0x1
    1ae4:	00fc87b3          	add	a5,s9,a5
    1ae8:	0007d883          	lhu	a7,0(a5) # 24000 <__freertos_irq_stack_top+0xdb20>
    1aec:	01012e03          	lw	t3,16(sp)
    1af0:	007505b3          	add	a1,a0,t2
    1af4:	00589f93          	slli	t6,a7,0x5
    1af8:	01fc87b3          	add	a5,s9,t6
    1afc:	0107a703          	lw	a4,16(a5)
    1b00:	02c68633          	mul	a2,a3,a2
    1b04:	0007a423          	sw	zero,8(a5)
    1b08:	00170713          	addi	a4,a4,1
    1b0c:	0007a623          	sw	zero,12(a5)
    1b10:	01fe0fb3          	add	t6,t3,t6
    1b14:	00159593          	slli	a1,a1,0x1
    1b18:	0036fe13          	andi	t3,a3,3
    1b1c:	00bc85b3          	add	a1,s9,a1
    1b20:	00150d13          	addi	s10,a0,1 # f8100001 <__freertos_irq_stack_top+0xf80e9b21>
    1b24:	010d1d13          	slli	s10,s10,0x10
    1b28:	0342f2b3          	remu	t0,t0,s4
    1b2c:	010d5d13          	srli	s10,s10,0x10
    1b30:	00180813          	addi	a6,a6,1 # 400001 <__freertos_irq_stack_top+0x3e9b21>
    1b34:	03267633          	remu	a2,a2,s2
    1b38:	fec28293          	addi	t0,t0,-20
    1b3c:	00829293          	slli	t0,t0,0x8
    1b40:	0057a023          	sw	t0,0(a5)
    1b44:	03d77733          	remu	a4,a4,t4
    1b48:	fec60613          	addi	a2,a2,-20
    1b4c:	00861613          	slli	a2,a2,0x8
    1b50:	00c7a223          	sw	a2,4(a5)
    1b54:	00e7a823          	sw	a4,16(a5)
    1b58:	009fa823          	sw	s1,16(t6)
    1b5c:	00079e23          	sh	zero,28(a5)
    1b60:	00b71713          	slli	a4,a4,0xb
    1b64:	00078d23          	sb	zero,26(a5)
    1b68:	01c78da3          	sb	t3,27(a5)
    1b6c:	00178f23          	sb	ra,30(a5)
    1b70:	00a79c23          	sh	a0,24(a5)
    1b74:	01159023          	sh	a7,0(a1) # 200000 <__freertos_irq_stack_top+0x1e9b20>
    1b78:	011767b3          	or	a5,a4,a7
    1b7c:	4e678863          	beq	a5,t1,206c <main+0x1008>
    1b80:	00168693          	addi	a3,a3,1
    1b84:	000d0513          	mv	a0,s10
    1b88:	00100613          	li	a2,1
    1b8c:	00012783          	lw	a5,0(sp)
    1b90:	01069713          	slli	a4,a3,0x10
    1b94:	01075713          	srli	a4,a4,0x10
    1b98:	40e787b3          	sub	a5,a5,a4
    1b9c:	01079793          	slli	a5,a5,0x10
    1ba0:	0107d793          	srli	a5,a5,0x10
    1ba4:	0edb8c63          	beq	s7,a3,1c9c <main+0xc38>
    1ba8:	80068593          	addi	a1,a3,-2048
    1bac:	f0059ee3          	bnez	a1,1ac8 <main+0xa64>
    1bb0:	00060863          	beqz	a2,1bc0 <main+0xb5c>
    1bb4:	010c2e23          	sw	a6,28(s8)
    1bb8:	02ac1a23          	sh	a0,52(s8)
    1bbc:	02fc1b23          	sh	a5,54(s8)
    1bc0:	020c2783          	lw	a5,32(s8)
    1bc4:	00178793          	addi	a5,a5,1
    1bc8:	02fc2023          	sw	a5,32(s8)
    1bcc:	4ac0006f          	j	2078 <main+0x1014>
    1bd0:	40e787b3          	sub	a5,a5,a4
    1bd4:	b607c0e3          	bltz	a5,1734 <main+0x6d0>
    1bd8:	00300513          	li	a0,3
    1bdc:	4a4000ef          	jal	ra,2080 <fail>
    1be0:	00200513          	li	a0,2
    1be4:	49c000ef          	jal	ra,2080 <fail>
    1be8:	0012d893          	srli	a7,t0,0x1
    1bec:	01800593          	li	a1,24
    1bf0:	01f00a93          	li	s5,31
    1bf4:	ff800493          	li	s1,-8
    1bf8:	00188893          	addi	a7,a7,1
    1bfc:	00200f93          	li	t6,2
    1c00:	fff00e13          	li	t3,-1
    1c04:	00068613          	mv	a2,a3
    1c08:	0206cc63          	bltz	a3,1c40 <main+0xbdc>
    1c0c:	0455e063          	bltu	a1,t0,1c4c <main+0xbe8>
    1c10:	02c8ee63          	bltu	a7,a2,1c4c <main+0xbe8>
    1c14:	04cfda63          	bge	t6,a2,1c68 <main+0xc04>
    1c18:	07f00613          	li	a2,127
    1c1c:	00c70023          	sb	a2,0(a4)
    1c20:	00600613          	li	a2,6
    1c24:	00c700a3          	sb	a2,1(a4)
    1c28:	00178793          	addi	a5,a5,1
    1c2c:	00270713          	addi	a4,a4,2
    1c30:	00168693          	addi	a3,a3,1
    1c34:	f0f50463          	beq	a0,a5,133c <main+0x2d8>
    1c38:	00068613          	mv	a2,a3
    1c3c:	fc06d8e3          	bgez	a3,1c0c <main+0xba8>
    1c40:	01000613          	li	a2,16
    1c44:	40f60633          	sub	a2,a2,a5
    1c48:	fc55f4e3          	bgeu	a1,t0,1c10 <main+0xbac>
    1c4c:	01570023          	sb	s5,0(a4)
    1c50:	009700a3          	sb	s1,1(a4)
    1c54:	00178793          	addi	a5,a5,1
    1c58:	00270713          	addi	a4,a4,2
    1c5c:	00168693          	addi	a3,a3,1
    1c60:	faf512e3          	bne	a0,a5,1c04 <main+0xba0>
    1c64:	ed8ff06f          	j	133c <main+0x2d8>
    1c68:	01c70023          	sb	t3,0(a4)
    1c6c:	01c700a3          	sb	t3,1(a4)
    1c70:	00178793          	addi	a5,a5,1
    1c74:	00270713          	addi	a4,a4,2
    1c78:	00168693          	addi	a3,a3,1
    1c7c:	f8f514e3          	bne	a0,a5,1c04 <main+0xba0>
    1c80:	ebcff06f          	j	133c <main+0x2d8>
    1c84:	00400513          	li	a0,4
    1c88:	3f8000ef          	jal	ra,2080 <fail>
    1c8c:	00060313          	mv	t1,a2
    1c90:	01400993          	li	s3,20
    1c94:	00c00513          	li	a0,12
    1c98:	d4cff06f          	j	11e4 <main+0x180>
    1c9c:	00060863          	beqz	a2,1cac <main+0xc48>
    1ca0:	010c2e23          	sw	a6,28(s8)
    1ca4:	02ac1a23          	sh	a0,52(s8)
    1ca8:	02fc1b23          	sh	a5,54(s8)
    1cac:	698000ef          	jal	ra,2344 <game_hash.constprop.0>
    1cb0:	00050a13          	mv	s4,a0
    1cb4:	02c10693          	addi	a3,sp,44
    1cb8:	03010613          	addi	a2,sp,48
    1cbc:	f81085b7          	lui	a1,0xf8108
    1cc0:	07010513          	addi	a0,sp,112
    1cc4:	435000ef          	jal	ra,28f8 <build>
    1cc8:	0ff0000f          	fence
    1ccc:	0000500f          	.word	0x0000500f
    1cd0:	0ff0000f          	fence
    1cd4:	07010513          	addi	a0,sp,112
    1cd8:	3c8000ef          	jal	ra,20a0 <output_hash>
    1cdc:	00098793          	mv	a5,s3
    1ce0:	00000d13          	li	s10,0
    1ce4:	000a0993          	mv	s3,s4
    1ce8:	00a00937          	lui	s2,0xa00
    1cec:	000d0b93          	mv	s7,s10
    1cf0:	00050a13          	mv	s4,a0
    1cf4:	00078d93          	mv	s11,a5
    1cf8:	00000a93          	li	s5,0
    1cfc:	f8b0cb37          	lui	s6,0xf8b0c
    1d00:	015b8d33          	add	s10,s7,s5
    1d04:	003d7793          	andi	a5,s10,3
    1d08:	00f12223          	sw	a5,4(sp)
    1d0c:	02012c23          	sw	zero,56(sp)
    1d10:	02012e23          	sw	zero,60(sp)
    1d14:	0ff0000f          	fence
    1d18:	0000500f          	.word	0x0000500f
    1d1c:	0ff0000f          	fence
    1d20:	f8102537          	lui	a0,0xf8102
    1d24:	00040593          	mv	a1,s0
    1d28:	5c8000ef          	jal	ra,22f0 <platform_snapshot>
    1d2c:	001d7793          	andi	a5,s10,1
    1d30:	16079463          	bnez	a5,1e98 <main+0xe34>
    1d34:	ff8b2483          	lw	s1,-8(s6) # f8b0bff8 <__freertos_irq_stack_top+0xf8af5b18>
    1d38:	002d7d13          	andi	s10,s10,2
    1d3c:	04010513          	addi	a0,sp,64
    1d40:	02c10693          	addi	a3,sp,44
    1d44:	03010613          	addi	a2,sp,48
    1d48:	f81085b7          	lui	a1,0xf8108
    1d4c:	000d0463          	beqz	s10,1d54 <main+0xcf0>
    1d50:	009005b7          	lui	a1,0x900
    1d54:	3a5000ef          	jal	ra,28f8 <build>
    1d58:	ff8b2783          	lw	a5,-8(s6)
    1d5c:	8b818593          	addi	a1,gp,-1864 # 3408 <after>
    1d60:	f8102537          	lui	a0,0xf8102
    1d64:	04010d13          	addi	s10,sp,64
    1d68:	409784b3          	sub	s1,a5,s1
    1d6c:	584000ef          	jal	ra,22f0 <platform_snapshot>
    1d70:	0ff0000f          	fence
    1d74:	0000500f          	.word	0x0000500f
    1d78:	0ff0000f          	fence
    1d7c:	000d0513          	mv	a0,s10
    1d80:	320000ef          	jal	ra,20a0 <output_hash>
    1d84:	2eaa1063          	bne	s4,a0,2064 <main+0x1000>
    1d88:	5bc000ef          	jal	ra,2344 <game_hash.constprop.0>
    1d8c:	2d351c63          	bne	a0,s3,2064 <main+0x1000>
    1d90:	01892783          	lw	a5,24(s2) # a00018 <__freertos_irq_stack_top+0x9e9b38>
    1d94:	03800713          	li	a4,56
    1d98:	000da883          	lw	a7,0(s11)
    1d9c:	02e787b3          	mul	a5,a5,a4
    1da0:	00a00337          	lui	t1,0xa00
    1da4:	02030313          	addi	t1,t1,32 # a00020 <__freertos_irq_stack_top+0x9e9b40>
    1da8:	05042583          	lw	a1,80(s0)
    1dac:	0dc42683          	lw	a3,220(s0)
    1db0:	04c42503          	lw	a0,76(s0)
    1db4:	0e042703          	lw	a4,224(s0)
    1db8:	0a442603          	lw	a2,164(s0)
    1dbc:	01442803          	lw	a6,20(s0)
    1dc0:	40a686b3          	sub	a3,a3,a0
    1dc4:	006787b3          	add	a5,a5,t1
    1dc8:	0117a023          	sw	a7,0(a5)
    1dcc:	00412883          	lw	a7,4(sp)
    1dd0:	41060633          	sub	a2,a2,a6
    1dd4:	40b70733          	sub	a4,a4,a1
    1dd8:	0117a223          	sw	a7,4(a5)
    1ddc:	05c12883          	lw	a7,92(sp)
    1de0:	0177a423          	sw	s7,8(a5)
    1de4:	0137a623          	sw	s3,12(a5)
    1de8:	0117a823          	sw	a7,16(a5)
    1dec:	06812883          	lw	a7,104(sp)
    1df0:	10c42583          	lw	a1,268(s0)
    1df4:	0117aa23          	sw	a7,20(a5)
    1df8:	03012883          	lw	a7,48(sp)
    1dfc:	0117ac23          	sw	a7,24(a5)
    1e00:	02c12883          	lw	a7,44(sp)
    1e04:	0117ae23          	sw	a7,28(a5)
    1e08:	0297a023          	sw	s1,32(a5)
    1e0c:	02c7a223          	sw	a2,36(a5)
    1e10:	02d7a423          	sw	a3,40(a5)
    1e14:	02e7a623          	sw	a4,44(a5)
    1e18:	0347a823          	sw	s4,48(a5)
    1e1c:	10842703          	lw	a4,264(s0)
    1e20:	f81016b7          	lui	a3,0xf8101
    1e24:	05c6a603          	lw	a2,92(a3) # f810105c <__freertos_irq_stack_top+0xf80eab7c>
    1e28:	0606a683          	lw	a3,96(a3)
    1e2c:	00b76733          	or	a4,a4,a1
    1e30:	00c76733          	or	a4,a4,a2
    1e34:	00d76733          	or	a4,a4,a3
    1e38:	02e7aa23          	sw	a4,52(a5)
    1e3c:	0347a783          	lw	a5,52(a5)
    1e40:	20079e63          	bnez	a5,205c <main+0xff8>
    1e44:	01892783          	lw	a5,24(s2)
    1e48:	00178793          	addi	a5,a5,1
    1e4c:	00f92c23          	sw	a5,24(s2)
    1e50:	0ff0000f          	fence
    1e54:	0000500f          	.word	0x0000500f
    1e58:	0ff0000f          	fence
    1e5c:	00400793          	li	a5,4
    1e60:	001a8a93          	addi	s5,s5,1
    1e64:	e8fa9ee3          	bne	s5,a5,1d00 <main+0xc9c>
    1e68:	001b8b93          	addi	s7,s7,1
    1e6c:	00c00793          	li	a5,12
    1e70:	e8fb94e3          	bne	s7,a5,1cf8 <main+0xc94>
    1e74:	00812783          	lw	a5,8(sp)
    1e78:	004d8993          	addi	s3,s11,4
    1e7c:	b8f992e3          	bne	s3,a5,1a00 <main+0x99c>
    1e80:	00200793          	li	a5,2
    1e84:	00f92423          	sw	a5,8(s2)
    1e88:	0ff0000f          	fence
    1e8c:	0000500f          	.word	0x0000500f
    1e90:	0ff0000f          	fence
    1e94:	0000006f          	j	1e94 <main+0xe30>
    1e98:	02810693          	addi	a3,sp,40
    1e9c:	03810613          	addi	a2,sp,56
    1ea0:	07010593          	addi	a1,sp,112
    1ea4:	f8100537          	lui	a0,0xf8100
    1ea8:	350000ef          	jal	ra,21f8 <validate>
    1eac:	06051663          	bnez	a0,1f18 <main+0xeb4>
    1eb0:	09f14783          	lbu	a5,159(sp)
    1eb4:	06079263          	bnez	a5,1f18 <main+0xeb4>
    1eb8:	f81007b7          	lui	a5,0xf8100
    1ebc:	0887a703          	lw	a4,136(a5) # f8100088 <__freertos_irq_stack_top+0xf80e9ba8>
    1ec0:	09e14483          	lbu	s1,158(sp)
    1ec4:	00800793          	li	a5,8
    1ec8:	40e787b3          	sub	a5,a5,a4
    1ecc:	14049663          	bnez	s1,2018 <main+0xfb4>
    1ed0:	00100713          	li	a4,1
    1ed4:	04f77263          	bgeu	a4,a5,1f18 <main+0xeb4>
    1ed8:	09c15783          	lhu	a5,156(sp)
    1edc:	07c12703          	lw	a4,124(sp)
    1ee0:	07812683          	lw	a3,120(sp)
    1ee4:	07412603          	lw	a2,116(sp)
    1ee8:	07012583          	lw	a1,112(sp)
    1eec:	03410813          	addi	a6,sp,52
    1ef0:	f8100537          	lui	a0,0xf8100
    1ef4:	24c000ef          	jal	ra,2140 <engine_fill_submit>
    1ef8:	02051063          	bnez	a0,1f18 <main+0xeb4>
    1efc:	02810693          	addi	a3,sp,40
    1f00:	03810613          	addi	a2,sp,56
    1f04:	07010593          	addi	a1,sp,112
    1f08:	f8100537          	lui	a0,0xf8100
    1f0c:	2ec000ef          	jal	ra,21f8 <validate>
    1f10:	f81007b7          	lui	a5,0xf8100
    1f14:	00050663          	beqz	a0,1f20 <main+0xebc>
    1f18:	00800513          	li	a0,8
    1f1c:	164000ef          	jal	ra,2080 <fail>
    1f20:	0887a683          	lw	a3,136(a5) # f8100088 <__freertos_irq_stack_top+0xf80e9ba8>
    1f24:	00800713          	li	a4,8
    1f28:	fee688e3          	beq	a3,a4,1f18 <main+0xeb4>
    1f2c:	009034b3          	snez	s1,s1
    1f30:	00548493          	addi	s1,s1,5
    1f34:	0097a823          	sw	s1,16(a5)
    1f38:	07012683          	lw	a3,112(sp)
    1f3c:	09c15703          	lhu	a4,156(sp)
    1f40:	00d7ac23          	sw	a3,24(a5)
    1f44:	07c12683          	lw	a3,124(sp)
    1f48:	02d7a423          	sw	a3,40(a5)
    1f4c:	07412683          	lw	a3,116(sp)
    1f50:	04d7a823          	sw	a3,80(a5)
    1f54:	07812683          	lw	a3,120(sp)
    1f58:	04d7aa23          	sw	a3,84(a5)
    1f5c:	02e7a623          	sw	a4,44(a5)
    1f60:	08012703          	lw	a4,128(sp)
    1f64:	08e7a623          	sw	a4,140(a5)
    1f68:	08412703          	lw	a4,132(sp)
    1f6c:	08e7a823          	sw	a4,144(a5)
    1f70:	08812703          	lw	a4,136(sp)
    1f74:	08e7aa23          	sw	a4,148(a5)
    1f78:	08c12703          	lw	a4,140(sp)
    1f7c:	08e7ac23          	sw	a4,152(a5)
    1f80:	09012703          	lw	a4,144(sp)
    1f84:	08e7ae23          	sw	a4,156(a5)
    1f88:	09412703          	lw	a4,148(sp)
    1f8c:	0ae7a023          	sw	a4,160(a5)
    1f90:	09812703          	lw	a4,152(sp)
    1f94:	0ae7a223          	sw	a4,164(a5)
    1f98:	0c07a623          	sw	zero,204(a5)
    1f9c:	0ff0000f          	fence
    1fa0:	00100713          	li	a4,1
    1fa4:	02e7a823          	sw	a4,48(a5)
    1fa8:	0ff0000f          	fence
    1fac:	0347a783          	lw	a5,52(a5)
    1fb0:	02e12e23          	sw	a4,60(sp)
    1fb4:	002d7d13          	andi	s10,s10,2
    1fb8:	02f12423          	sw	a5,40(sp)
    1fbc:	02f12c23          	sw	a5,56(sp)
    1fc0:	f8b0c7b7          	lui	a5,0xf8b0c
    1fc4:	ff87a803          	lw	a6,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af5b18>
    1fc8:	f81085b7          	lui	a1,0xf8108
    1fcc:	000d0463          	beqz	s10,1fd4 <main+0xf70>
    1fd0:	009005b7          	lui	a1,0x900
    1fd4:	02c10693          	addi	a3,sp,44
    1fd8:	03010613          	addi	a2,sp,48
    1fdc:	04010513          	addi	a0,sp,64
    1fe0:	01012a23          	sw	a6,20(sp)
    1fe4:	115000ef          	jal	ra,28f8 <build>
    1fe8:	8b818593          	addi	a1,gp,-1864 # 3408 <after>
    1fec:	f8102537          	lui	a0,0xf8102
    1ff0:	f8b0c7b7          	lui	a5,0xf8b0c
    1ff4:	ff87a483          	lw	s1,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af5b18>
    1ff8:	2f8000ef          	jal	ra,22f0 <platform_snapshot>
    1ffc:	03c12703          	lw	a4,60(sp)
    2000:	03812783          	lw	a5,56(sp)
    2004:	01412803          	lw	a6,20(sp)
    2008:	04010d13          	addi	s10,sp,64
    200c:	00071a63          	bnez	a4,2020 <main+0xfbc>
    2010:	410484b3          	sub	s1,s1,a6
    2014:	d5dff06f          	j	1d70 <main+0xd0c>
    2018:	ee0792e3          	bnez	a5,1efc <main+0xe98>
    201c:	efdff06f          	j	1f18 <main+0xeb4>
    2020:	f8100737          	lui	a4,0xf8100
    2024:	03872683          	lw	a3,56(a4) # f8100038 <__freertos_irq_stack_top+0xf80e9b58>
    2028:	40f686b3          	sub	a3,a3,a5
    202c:	fe06cce3          	bltz	a3,2024 <main+0xfc0>
    2030:	0ff0000f          	fence
    2034:	08472683          	lw	a3,132(a4)
    2038:	08072703          	lw	a4,128(a4)
    203c:	00068a63          	beqz	a3,2050 <main+0xfec>
    2040:	40e787b3          	sub	a5,a5,a4
    2044:	0007c663          	bltz	a5,2050 <main+0xfec>
    2048:	00900513          	li	a0,9
    204c:	034000ef          	jal	ra,2080 <fail>
    2050:	02012e23          	sw	zero,60(sp)
    2054:	410484b3          	sub	s1,s1,a6
    2058:	d19ff06f          	j	1d70 <main+0xd0c>
    205c:	00b00513          	li	a0,11
    2060:	020000ef          	jal	ra,2080 <fail>
    2064:	00a00513          	li	a0,10
    2068:	018000ef          	jal	ra,2080 <fail>
    206c:	010c2e23          	sw	a6,28(s8)
    2070:	03ac1a23          	sh	s10,52(s8)
    2074:	03bc1b23          	sh	s11,54(s8)
    2078:	00700513          	li	a0,7
    207c:	004000ef          	jal	ra,2080 <fail>

00002080 <fail>:
    2080:	00a007b7          	lui	a5,0xa00
    2084:	00a7a623          	sw	a0,12(a5) # a0000c <__freertos_irq_stack_top+0x9e9b2c>
    2088:	00300713          	li	a4,3
    208c:	00e7a423          	sw	a4,8(a5)
    2090:	0ff0000f          	fence
    2094:	0000500f          	.word	0x0000500f
    2098:	0ff0000f          	fence
    209c:	0000006f          	j	209c <fail+0x1c>

000020a0 <output_hash>:
    20a0:	01c52683          	lw	a3,28(a0) # f810201c <__freertos_irq_stack_top+0xf80ebb3c>
    20a4:	01852703          	lw	a4,24(a0)
    20a8:	00050593          	mv	a1,a0
    20ac:	00469693          	slli	a3,a3,0x4
    20b0:	08068263          	beqz	a3,2134 <output_hash+0x94>
    20b4:	811ca7b7          	lui	a5,0x811ca
    20b8:	01000637          	lui	a2,0x1000
    20bc:	00d706b3          	add	a3,a4,a3
    20c0:	dc578513          	addi	a0,a5,-571 # 811c9dc5 <__freertos_irq_stack_top+0x811b38e5>
    20c4:	19360613          	addi	a2,a2,403 # 1000193 <__freertos_irq_stack_top+0xfe9cb3>
    20c8:	00074783          	lbu	a5,0(a4)
    20cc:	00170713          	addi	a4,a4,1
    20d0:	00a7c533          	xor	a0,a5,a0
    20d4:	02c50533          	mul	a0,a0,a2
    20d8:	fee698e3          	bne	a3,a4,20c8 <output_hash+0x28>
    20dc:	0205a783          	lw	a5,32(a1) # 900020 <__freertos_irq_stack_top+0x8e9b40>
    20e0:	010006b7          	lui	a3,0x1000
    20e4:	19368693          	addi	a3,a3,403 # 1000193 <__freertos_irq_stack_top+0xfe9cb3>
    20e8:	78078613          	addi	a2,a5,1920
    20ec:	0007c703          	lbu	a4,0(a5)
    20f0:	00178793          	addi	a5,a5,1
    20f4:	00a74533          	xor	a0,a4,a0
    20f8:	02d50533          	mul	a0,a0,a3
    20fc:	fef618e3          	bne	a2,a5,20ec <output_hash+0x4c>
    2100:	0285a683          	lw	a3,40(a1)
    2104:	0245a783          	lw	a5,36(a1)
    2108:	00269693          	slli	a3,a3,0x2
    210c:	02068263          	beqz	a3,2130 <output_hash+0x90>
    2110:	01000637          	lui	a2,0x1000
    2114:	00d786b3          	add	a3,a5,a3
    2118:	19360613          	addi	a2,a2,403 # 1000193 <__freertos_irq_stack_top+0xfe9cb3>
    211c:	0007c703          	lbu	a4,0(a5)
    2120:	00178793          	addi	a5,a5,1
    2124:	00a74533          	xor	a0,a4,a0
    2128:	02c50533          	mul	a0,a0,a2
    212c:	fef698e3          	bne	a3,a5,211c <output_hash+0x7c>
    2130:	00008067          	ret
    2134:	811ca7b7          	lui	a5,0x811ca
    2138:	dc578513          	addi	a0,a5,-571 # 811c9dc5 <__freertos_irq_stack_top+0x811b38e5>
    213c:	fa1ff06f          	j	20dc <output_hash+0x3c>

00002140 <engine_fill_submit>:
    2140:	00052303          	lw	t1,0(a0)
    2144:	324748b7          	lui	a7,0x32474
    2148:	34588893          	addi	a7,a7,837 # 32474345 <__freertos_irq_stack_top+0x3245de65>
    214c:	09131e63          	bne	t1,a7,21e8 <engine_fill_submit+0xa8>
    2150:	00452303          	lw	t1,4(a0)
    2154:	000508b7          	lui	a7,0x50
    2158:	09131863          	bne	t1,a7,21e8 <engine_fill_submit+0xa8>
    215c:	00852883          	lw	a7,8(a0)
    2160:	01100313          	li	t1,17
    2164:	0118f893          	andi	a7,a7,17
    2168:	08689063          	bne	a7,t1,21e8 <engine_fill_submit+0xa8>
    216c:	00c52883          	lw	a7,12(a0)
    2170:	0028f893          	andi	a7,a7,2
    2174:	06089e63          	bnez	a7,21f0 <engine_fill_submit+0xb0>
    2178:	00100893          	li	a7,1
    217c:	01152823          	sw	a7,16(a0)
    2180:	00052a23          	sw	zero,20(a0)
    2184:	02052223          	sw	zero,36(a0)
    2188:	04052c23          	sw	zero,88(a0)
    218c:	04052e23          	sw	zero,92(a0)
    2190:	06052423          	sw	zero,104(a0)
    2194:	06052623          	sw	zero,108(a0)
    2198:	00b52c23          	sw	a1,24(a0)
    219c:	02e52423          	sw	a4,40(a0)
    21a0:	04c52823          	sw	a2,80(a0)
    21a4:	04d52a23          	sw	a3,84(a0)
    21a8:	06052023          	sw	zero,96(a0)
    21ac:	06052223          	sw	zero,100(a0)
    21b0:	00c52e23          	sw	a2,28(a0)
    21b4:	02d52023          	sw	a3,32(a0)
    21b8:	02f52623          	sw	a5,44(a0)
    21bc:	06052823          	sw	zero,112(a0)
    21c0:	0ff00793          	li	a5,255
    21c4:	06f52a23          	sw	a5,116(a0)
    21c8:	06052c23          	sw	zero,120(a0)
    21cc:	0ff0000f          	fence
    21d0:	03152823          	sw	a7,48(a0)
    21d4:	0ff0000f          	fence
    21d8:	03452783          	lw	a5,52(a0)
    21dc:	00000513          	li	a0,0
    21e0:	00f82023          	sw	a5,0(a6)
    21e4:	00008067          	ret
    21e8:	ffd00513          	li	a0,-3
    21ec:	00008067          	ret
    21f0:	fff00513          	li	a0,-1
    21f4:	00008067          	ret

000021f8 <validate>:
    21f8:	02e5c783          	lbu	a5,46(a1)
    21fc:	00100713          	li	a4,1
    2200:	0cf76063          	bltu	a4,a5,22c0 <validate+0xc8>
    2204:	02f5c683          	lbu	a3,47(a1)
    2208:	0ad76c63          	bltu	a4,a3,22c0 <validate+0xc8>
    220c:	0a078863          	beqz	a5,22bc <validate+0xc4>
    2210:	0045a683          	lw	a3,4(a1)
    2214:	0a068663          	beqz	a3,22c0 <validate+0xc8>
    2218:	0085a703          	lw	a4,8(a1)
    221c:	00010837          	lui	a6,0x10
    2220:	ffe80893          	addi	a7,a6,-2 # fffe <game_scene.c.2f9f1824+0x9c20>
    2224:	fff70713          	addi	a4,a4,-1
    2228:	08e8ec63          	bltu	a7,a4,22c0 <validate+0xc8>
    222c:	0906fa63          	bgeu	a3,a6,22c0 <validate+0xc8>
    2230:	00c5a883          	lw	a7,12(a1)
    2234:	0005a703          	lw	a4,0(a1)
    2238:	0105ae03          	lw	t3,16(a1)
    223c:	0185a303          	lw	t1,24(a1)
    2240:	00e8e733          	or	a4,a7,a4
    2244:	01c76733          	or	a4,a4,t3
    2248:	00676733          	or	a4,a4,t1
    224c:	00f77713          	andi	a4,a4,15
    2250:	06071863          	bnez	a4,22c0 <validate+0xc8>
    2254:	00169693          	slli	a3,a3,0x1
    2258:	06d8e463          	bltu	a7,a3,22c0 <validate+0xc8>
    225c:	0145a703          	lw	a4,20(a1)
    2260:	06e86063          	bltu	a6,a4,22c0 <validate+0xc8>
    2264:	06079263          	bnez	a5,22c8 <validate+0xd0>
    2268:	0dc52683          	lw	a3,220(a0)
    226c:	04000713          	li	a4,64
    2270:	06e69863          	bne	a3,a4,22e0 <validate+0xe8>
    2274:	00462703          	lw	a4,4(a2)
    2278:	06071863          	bnez	a4,22e8 <validate+0xf0>
    227c:	00052683          	lw	a3,0(a0)
    2280:	32474737          	lui	a4,0x32474
    2284:	34570713          	addi	a4,a4,837 # 32474345 <__freertos_irq_stack_top+0x3245de65>
    2288:	04e69c63          	bne	a3,a4,22e0 <validate+0xe8>
    228c:	00452683          	lw	a3,4(a0)
    2290:	00050737          	lui	a4,0x50
    2294:	04e69663          	bne	a3,a4,22e0 <validate+0xe8>
    2298:	0017b793          	seqz	a5,a5
    229c:	00852703          	lw	a4,8(a0)
    22a0:	40f007b3          	neg	a5,a5
    22a4:	f807f793          	andi	a5,a5,-128
    22a8:	0e078793          	addi	a5,a5,224
    22ac:	00e7f733          	and	a4,a5,a4
    22b0:	00000513          	li	a0,0
    22b4:	02f71663          	bne	a4,a5,22e0 <validate+0xe8>
    22b8:	00008067          	ret
    22bc:	f4068ae3          	beqz	a3,2210 <validate+0x18>
    22c0:	ffe00513          	li	a0,-2
    22c4:	00008067          	ret
    22c8:	0205a703          	lw	a4,32(a1)
    22cc:	0245a683          	lw	a3,36(a1)
    22d0:	00d76733          	or	a4,a4,a3
    22d4:	00f77713          	andi	a4,a4,15
    22d8:	f80708e3          	beqz	a4,2268 <validate+0x70>
    22dc:	fe5ff06f          	j	22c0 <validate+0xc8>
    22e0:	ffd00513          	li	a0,-3
    22e4:	00008067          	ret
    22e8:	fff00513          	li	a0,-1
    22ec:	00008067          	ret

000022f0 <platform_snapshot>:
    22f0:	00100793          	li	a5,1
    22f4:	02f52823          	sw	a5,48(a0)
    22f8:	0ff0000f          	fence
    22fc:	03852703          	lw	a4,56(a0)
    2300:	0f050693          	addi	a3,a0,240
    2304:	01058793          	addi	a5,a1,16
    2308:	00e5a423          	sw	a4,8(a1)
    230c:	03c52803          	lw	a6,60(a0)
    2310:	04052603          	lw	a2,64(a0)
    2314:	04452703          	lw	a4,68(a0)
    2318:	40b686b3          	sub	a3,a3,a1
    231c:	00c5a223          	sw	a2,4(a1)
    2320:	0105a023          	sw	a6,0(a1)
    2324:	00e5a623          	sw	a4,12(a1)
    2328:	09058613          	addi	a2,a1,144
    232c:	00f68733          	add	a4,a3,a5
    2330:	00072703          	lw	a4,0(a4) # 50000 <__freertos_irq_stack_top+0x39b20>
    2334:	00478793          	addi	a5,a5,4
    2338:	fee7ae23          	sw	a4,-4(a5)
    233c:	fec798e3          	bne	a5,a2,232c <platform_snapshot+0x3c>
    2340:	00008067          	ret

00002344 <game_hash.constprop.0>:
    2344:	00003837          	lui	a6,0x3
    2348:	49880813          	addi	a6,a6,1176 # 3498 <game>
    234c:	000126b7          	lui	a3,0x12
    2350:	00d806b3          	add	a3,a6,a3
    2354:	0006a583          	lw	a1,0(a3) # 12000 <game_scene.c.2f9f1824+0xbc22>
    2358:	811ca7b7          	lui	a5,0x811ca
    235c:	01000537          	lui	a0,0x1000
    2360:	00400613          	li	a2,4
    2364:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__freertos_irq_stack_top+0x811b38e5>
    2368:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9cb3>
    236c:	0ff5f713          	zext.b	a4,a1
    2370:	00f747b3          	xor	a5,a4,a5
    2374:	fff60613          	addi	a2,a2,-1
    2378:	02a787b3          	mul	a5,a5,a0
    237c:	0085d593          	srli	a1,a1,0x8
    2380:	fe0616e3          	bnez	a2,236c <game_hash.constprop.0+0x28>
    2384:	0046a583          	lw	a1,4(a3)
    2388:	01000537          	lui	a0,0x1000
    238c:	00400613          	li	a2,4
    2390:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9cb3>
    2394:	0ff5f713          	zext.b	a4,a1
    2398:	00f747b3          	xor	a5,a4,a5
    239c:	fff60613          	addi	a2,a2,-1
    23a0:	02a787b3          	mul	a5,a5,a0
    23a4:	0085d593          	srli	a1,a1,0x8
    23a8:	fe0616e3          	bnez	a2,2394 <game_hash.constprop.0+0x50>
    23ac:	0086a583          	lw	a1,8(a3)
    23b0:	01000537          	lui	a0,0x1000
    23b4:	00400613          	li	a2,4
    23b8:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9cb3>
    23bc:	0ff5f713          	zext.b	a4,a1
    23c0:	00f747b3          	xor	a5,a4,a5
    23c4:	fff60613          	addi	a2,a2,-1
    23c8:	02a787b3          	mul	a5,a5,a0
    23cc:	0085d593          	srli	a1,a1,0x8
    23d0:	fe0616e3          	bnez	a2,23bc <game_hash.constprop.0+0x78>
    23d4:	00c6a583          	lw	a1,12(a3)
    23d8:	01000537          	lui	a0,0x1000
    23dc:	00400613          	li	a2,4
    23e0:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9cb3>
    23e4:	0ff5f713          	zext.b	a4,a1
    23e8:	00f747b3          	xor	a5,a4,a5
    23ec:	fff60613          	addi	a2,a2,-1
    23f0:	02a787b3          	mul	a5,a5,a0
    23f4:	0085d593          	srli	a1,a1,0x8
    23f8:	fe0616e3          	bnez	a2,23e4 <game_hash.constprop.0+0xa0>
    23fc:	0106a583          	lw	a1,16(a3)
    2400:	01000537          	lui	a0,0x1000
    2404:	00400613          	li	a2,4
    2408:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9cb3>
    240c:	0ff5f713          	zext.b	a4,a1
    2410:	00f747b3          	xor	a5,a4,a5
    2414:	fff60613          	addi	a2,a2,-1
    2418:	02a787b3          	mul	a5,a5,a0
    241c:	0085d593          	srli	a1,a1,0x8
    2420:	fe0616e3          	bnez	a2,240c <game_hash.constprop.0+0xc8>
    2424:	0146a583          	lw	a1,20(a3)
    2428:	01000537          	lui	a0,0x1000
    242c:	00400613          	li	a2,4
    2430:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9cb3>
    2434:	0ff5f713          	zext.b	a4,a1
    2438:	00f747b3          	xor	a5,a4,a5
    243c:	fff60613          	addi	a2,a2,-1
    2440:	02a787b3          	mul	a5,a5,a0
    2444:	0085d593          	srli	a1,a1,0x8
    2448:	fe0616e3          	bnez	a2,2434 <game_hash.constprop.0+0xf0>
    244c:	0186a583          	lw	a1,24(a3)
    2450:	01000537          	lui	a0,0x1000
    2454:	00400613          	li	a2,4
    2458:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9cb3>
    245c:	0ff5f713          	zext.b	a4,a1
    2460:	00f747b3          	xor	a5,a4,a5
    2464:	fff60613          	addi	a2,a2,-1
    2468:	02a787b3          	mul	a5,a5,a0
    246c:	0085d593          	srli	a1,a1,0x8
    2470:	fe0616e3          	bnez	a2,245c <game_hash.constprop.0+0x118>
    2474:	01c6a583          	lw	a1,28(a3)
    2478:	01000537          	lui	a0,0x1000
    247c:	00400613          	li	a2,4
    2480:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9cb3>
    2484:	0ff5f713          	zext.b	a4,a1
    2488:	00f747b3          	xor	a5,a4,a5
    248c:	fff60613          	addi	a2,a2,-1
    2490:	02a787b3          	mul	a5,a5,a0
    2494:	0085d593          	srli	a1,a1,0x8
    2498:	fe0616e3          	bnez	a2,2484 <game_hash.constprop.0+0x140>
    249c:	0206a583          	lw	a1,32(a3)
    24a0:	01000537          	lui	a0,0x1000
    24a4:	00400613          	li	a2,4
    24a8:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9cb3>
    24ac:	0ff5f713          	zext.b	a4,a1
    24b0:	00f747b3          	xor	a5,a4,a5
    24b4:	fff60613          	addi	a2,a2,-1
    24b8:	02a787b3          	mul	a5,a5,a0
    24bc:	0085d593          	srli	a1,a1,0x8
    24c0:	fe0616e3          	bnez	a2,24ac <game_hash.constprop.0+0x168>
    24c4:	0246a583          	lw	a1,36(a3)
    24c8:	01000537          	lui	a0,0x1000
    24cc:	00400613          	li	a2,4
    24d0:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9cb3>
    24d4:	0ff5f713          	zext.b	a4,a1
    24d8:	00f747b3          	xor	a5,a4,a5
    24dc:	fff60613          	addi	a2,a2,-1
    24e0:	02a787b3          	mul	a5,a5,a0
    24e4:	0085d593          	srli	a1,a1,0x8
    24e8:	fe0616e3          	bnez	a2,24d4 <game_hash.constprop.0+0x190>
    24ec:	0286a583          	lw	a1,40(a3)
    24f0:	01000537          	lui	a0,0x1000
    24f4:	00400613          	li	a2,4
    24f8:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9cb3>
    24fc:	0ff5f713          	zext.b	a4,a1
    2500:	00f747b3          	xor	a5,a4,a5
    2504:	fff60613          	addi	a2,a2,-1
    2508:	02a787b3          	mul	a5,a5,a0
    250c:	0085d593          	srli	a1,a1,0x8
    2510:	fe0616e3          	bnez	a2,24fc <game_hash.constprop.0+0x1b8>
    2514:	02c6a583          	lw	a1,44(a3)
    2518:	01000537          	lui	a0,0x1000
    251c:	00400613          	li	a2,4
    2520:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9cb3>
    2524:	0ff5f713          	zext.b	a4,a1
    2528:	00f747b3          	xor	a5,a4,a5
    252c:	fff60613          	addi	a2,a2,-1
    2530:	02a787b3          	mul	a5,a5,a0
    2534:	0085d593          	srli	a1,a1,0x8
    2538:	fe0616e3          	bnez	a2,2524 <game_hash.constprop.0+0x1e0>
    253c:	0306a583          	lw	a1,48(a3)
    2540:	01000537          	lui	a0,0x1000
    2544:	00400613          	li	a2,4
    2548:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9cb3>
    254c:	0ff5f713          	zext.b	a4,a1
    2550:	00f747b3          	xor	a5,a4,a5
    2554:	fff60613          	addi	a2,a2,-1
    2558:	02a787b3          	mul	a5,a5,a0
    255c:	0085d593          	srli	a1,a1,0x8
    2560:	fe0616e3          	bnez	a2,254c <game_hash.constprop.0+0x208>
    2564:	0346de03          	lhu	t3,52(a3)
    2568:	01000537          	lui	a0,0x1000
    256c:	00400593          	li	a1,4
    2570:	000e0613          	mv	a2,t3
    2574:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9cb3>
    2578:	0ff67713          	zext.b	a4,a2
    257c:	00f747b3          	xor	a5,a4,a5
    2580:	fff58593          	addi	a1,a1,-1
    2584:	02a787b3          	mul	a5,a5,a0
    2588:	00865613          	srli	a2,a2,0x8
    258c:	fe0596e3          	bnez	a1,2578 <game_hash.constprop.0+0x234>
    2590:	0366de83          	lhu	t4,54(a3)
    2594:	01000537          	lui	a0,0x1000
    2598:	00400593          	li	a1,4
    259c:	000e8613          	mv	a2,t4
    25a0:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9cb3>
    25a4:	0ff67713          	zext.b	a4,a2
    25a8:	00f747b3          	xor	a5,a4,a5
    25ac:	fff58593          	addi	a1,a1,-1
    25b0:	02a787b3          	mul	a5,a5,a0
    25b4:	00865613          	srli	a2,a2,0x8
    25b8:	fe0596e3          	bnez	a1,25a4 <game_hash.constprop.0+0x260>
    25bc:	0386d583          	lhu	a1,56(a3)
    25c0:	01000537          	lui	a0,0x1000
    25c4:	00400613          	li	a2,4
    25c8:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9cb3>
    25cc:	0ff5f713          	zext.b	a4,a1
    25d0:	00f747b3          	xor	a5,a4,a5
    25d4:	fff60613          	addi	a2,a2,-1
    25d8:	02a787b3          	mul	a5,a5,a0
    25dc:	0085d593          	srli	a1,a1,0x8
    25e0:	fe0616e3          	bnez	a2,25cc <game_hash.constprop.0+0x288>
    25e4:	03a6d583          	lhu	a1,58(a3)
    25e8:	01000537          	lui	a0,0x1000
    25ec:	00400613          	li	a2,4
    25f0:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9cb3>
    25f4:	0ff5f713          	zext.b	a4,a1
    25f8:	00f747b3          	xor	a5,a4,a5
    25fc:	fff60613          	addi	a2,a2,-1
    2600:	02a787b3          	mul	a5,a5,a0
    2604:	0085d593          	srli	a1,a1,0x8
    2608:	fe0616e3          	bnez	a2,25f4 <game_hash.constprop.0+0x2b0>
    260c:	03c6d583          	lhu	a1,60(a3)
    2610:	01000537          	lui	a0,0x1000
    2614:	00400613          	li	a2,4
    2618:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9cb3>
    261c:	0ff5f713          	zext.b	a4,a1
    2620:	00f747b3          	xor	a5,a4,a5
    2624:	fff60613          	addi	a2,a2,-1
    2628:	02a787b3          	mul	a5,a5,a0
    262c:	0085d593          	srli	a1,a1,0x8
    2630:	fe0616e3          	bnez	a2,261c <game_hash.constprop.0+0x2d8>
    2634:	03e6d583          	lhu	a1,62(a3)
    2638:	01000537          	lui	a0,0x1000
    263c:	00400613          	li	a2,4
    2640:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9cb3>
    2644:	0ff5f713          	zext.b	a4,a1
    2648:	00f747b3          	xor	a5,a4,a5
    264c:	fff60613          	addi	a2,a2,-1
    2650:	02a787b3          	mul	a5,a5,a0
    2654:	0085d593          	srli	a1,a1,0x8
    2658:	fe0616e3          	bnez	a2,2644 <game_hash.constprop.0+0x300>
    265c:	0406c703          	lbu	a4,64(a3)
    2660:	502c45b7          	lui	a1,0x502c4
    2664:	f1158593          	addi	a1,a1,-239 # 502c3f11 <__freertos_irq_stack_top+0x502ada31>
    2668:	00f747b3          	xor	a5,a4,a5
    266c:	0416cf03          	lbu	t5,65(a3)
    2670:	0426c303          	lbu	t1,66(a3)
    2674:	0436c883          	lbu	a7,67(a3)
    2678:	02b787b3          	mul	a5,a5,a1
    267c:	0446d603          	lhu	a2,68(a3)
    2680:	01000537          	lui	a0,0x1000
    2684:	00400713          	li	a4,4
    2688:	19350513          	addi	a0,a0,403 # 1000193 <__freertos_irq_stack_top+0xfe9cb3>
    268c:	01e7c7b3          	xor	a5,a5,t5
    2690:	02b787b3          	mul	a5,a5,a1
    2694:	0067c7b3          	xor	a5,a5,t1
    2698:	02b787b3          	mul	a5,a5,a1
    269c:	0117c7b3          	xor	a5,a5,a7
    26a0:	02b787b3          	mul	a5,a5,a1
    26a4:	0ff67593          	zext.b	a1,a2
    26a8:	00f5c7b3          	xor	a5,a1,a5
    26ac:	fff70713          	addi	a4,a4,-1
    26b0:	00865613          	srli	a2,a2,0x8
    26b4:	02a787b3          	mul	a5,a5,a0
    26b8:	fe0716e3          	bnez	a4,26a4 <game_hash.constprop.0+0x360>
    26bc:	0466c503          	lbu	a0,70(a3)
    26c0:	502c4337          	lui	t1,0x502c4
    26c4:	f1130313          	addi	t1,t1,-239 # 502c3f11 <__freertos_irq_stack_top+0x502ada31>
    26c8:	00f54533          	xor	a0,a0,a5
    26cc:	000108b7          	lui	a7,0x10
    26d0:	00003637          	lui	a2,0x3
    26d4:	01088893          	addi	a7,a7,16 # 10010 <game_scene.c.2f9f1824+0x9c32>
    26d8:	010005b7          	lui	a1,0x1000
    26dc:	02650533          	mul	a0,a0,t1
    26e0:	4a860613          	addi	a2,a2,1192 # 34a8 <game+0x10>
    26e4:	011808b3          	add	a7,a6,a7
    26e8:	19358593          	addi	a1,a1,403 # 1000193 <__freertos_irq_stack_top+0xfe9cb3>
    26ec:	00062683          	lw	a3,0(a2)
    26f0:	00400713          	li	a4,4
    26f4:	0ff6f793          	zext.b	a5,a3
    26f8:	00a7c7b3          	xor	a5,a5,a0
    26fc:	fff70713          	addi	a4,a4,-1
    2700:	0086d693          	srli	a3,a3,0x8
    2704:	02b78533          	mul	a0,a5,a1
    2708:	fe0716e3          	bnez	a4,26f4 <game_hash.constprop.0+0x3b0>
    270c:	00e64783          	lbu	a5,14(a2)
    2710:	02060613          	addi	a2,a2,32
    2714:	00a7c7b3          	xor	a5,a5,a0
    2718:	02678533          	mul	a0,a5,t1
    271c:	fd1618e3          	bne	a2,a7,26ec <game_hash.constprop.0+0x3a8>
    2720:	040e8663          	beqz	t4,276c <game_hash.constprop.0+0x428>
    2724:	000118b7          	lui	a7,0x11
    2728:	011808b3          	add	a7,a6,a7
    272c:	001e9e93          	slli	t4,t4,0x1
    2730:	000145b7          	lui	a1,0x14
    2734:	01000637          	lui	a2,0x1000
    2738:	49858593          	addi	a1,a1,1176 # 14498 <game_scene.c.2f9f1824+0xe0ba>
    273c:	01d888b3          	add	a7,a7,t4
    2740:	19360613          	addi	a2,a2,403 # 1000193 <__freertos_irq_stack_top+0xfe9cb3>
    2744:	0005d683          	lhu	a3,0(a1)
    2748:	00400713          	li	a4,4
    274c:	0ff6f793          	zext.b	a5,a3
    2750:	00a7c7b3          	xor	a5,a5,a0
    2754:	fff70713          	addi	a4,a4,-1
    2758:	02c78533          	mul	a0,a5,a2
    275c:	0086d693          	srli	a3,a3,0x8
    2760:	fe0716e3          	bnez	a4,274c <game_hash.constprop.0+0x408>
    2764:	00258593          	addi	a1,a1,2
    2768:	fd159ee3          	bne	a1,a7,2744 <game_hash.constprop.0+0x400>
    276c:	180e0463          	beqz	t3,28f4 <game_hash.constprop.0+0x5b0>
    2770:	000108b7          	lui	a7,0x10
    2774:	011808b3          	add	a7,a6,a7
    2778:	001e1e13          	slli	t3,t3,0x1
    277c:	000135b7          	lui	a1,0x13
    2780:	010007b7          	lui	a5,0x1000
    2784:	502c4637          	lui	a2,0x502c4
    2788:	49858593          	addi	a1,a1,1176 # 13498 <game_scene.c.2f9f1824+0xd0ba>
    278c:	01c888b3          	add	a7,a7,t3
    2790:	19378793          	addi	a5,a5,403 # 1000193 <__freertos_irq_stack_top+0xfe9cb3>
    2794:	f1160613          	addi	a2,a2,-239 # 502c3f11 <__freertos_irq_stack_top+0x502ada31>
    2798:	0005d703          	lhu	a4,0(a1)
    279c:	00400e13          	li	t3,4
    27a0:	00070313          	mv	t1,a4
    27a4:	0ff37693          	zext.b	a3,t1
    27a8:	00a6c6b3          	xor	a3,a3,a0
    27ac:	fffe0e13          	addi	t3,t3,-1 # 81bfff <__freertos_irq_stack_top+0x805b1f>
    27b0:	02f68533          	mul	a0,a3,a5
    27b4:	00835313          	srli	t1,t1,0x8
    27b8:	fe0e16e3          	bnez	t3,27a4 <game_hash.constprop.0+0x460>
    27bc:	00571713          	slli	a4,a4,0x5
    27c0:	00e806b3          	add	a3,a6,a4
    27c4:	0006ae03          	lw	t3,0(a3)
    27c8:	00400313          	li	t1,4
    27cc:	0ffe7693          	zext.b	a3,t3
    27d0:	00a6c6b3          	xor	a3,a3,a0
    27d4:	fff30313          	addi	t1,t1,-1
    27d8:	02f68533          	mul	a0,a3,a5
    27dc:	008e5e13          	srli	t3,t3,0x8
    27e0:	fe0316e3          	bnez	t1,27cc <game_hash.constprop.0+0x488>
    27e4:	00e806b3          	add	a3,a6,a4
    27e8:	0046ae03          	lw	t3,4(a3)
    27ec:	00400313          	li	t1,4
    27f0:	0ffe7693          	zext.b	a3,t3
    27f4:	00a6c6b3          	xor	a3,a3,a0
    27f8:	fff30313          	addi	t1,t1,-1
    27fc:	008e5e13          	srli	t3,t3,0x8
    2800:	02f68533          	mul	a0,a3,a5
    2804:	fe0316e3          	bnez	t1,27f0 <game_hash.constprop.0+0x4ac>
    2808:	00e806b3          	add	a3,a6,a4
    280c:	0086ae03          	lw	t3,8(a3)
    2810:	00400313          	li	t1,4
    2814:	0ffe7693          	zext.b	a3,t3
    2818:	00a6c6b3          	xor	a3,a3,a0
    281c:	fff30313          	addi	t1,t1,-1
    2820:	008e5e13          	srli	t3,t3,0x8
    2824:	02f68533          	mul	a0,a3,a5
    2828:	fe0316e3          	bnez	t1,2814 <game_hash.constprop.0+0x4d0>
    282c:	00e806b3          	add	a3,a6,a4
    2830:	00c6ae03          	lw	t3,12(a3)
    2834:	00400313          	li	t1,4
    2838:	0ffe7693          	zext.b	a3,t3
    283c:	00a6c6b3          	xor	a3,a3,a0
    2840:	fff30313          	addi	t1,t1,-1
    2844:	008e5e13          	srli	t3,t3,0x8
    2848:	02f68533          	mul	a0,a3,a5
    284c:	fe0316e3          	bnez	t1,2838 <game_hash.constprop.0+0x4f4>
    2850:	00e806b3          	add	a3,a6,a4
    2854:	0146de03          	lhu	t3,20(a3)
    2858:	00400313          	li	t1,4
    285c:	0ffe7693          	zext.b	a3,t3
    2860:	00a6c6b3          	xor	a3,a3,a0
    2864:	fff30313          	addi	t1,t1,-1
    2868:	008e5e13          	srli	t3,t3,0x8
    286c:	02f68533          	mul	a0,a3,a5
    2870:	fe0316e3          	bnez	t1,285c <game_hash.constprop.0+0x518>
    2874:	00e806b3          	add	a3,a6,a4
    2878:	0166de03          	lhu	t3,22(a3)
    287c:	00400313          	li	t1,4
    2880:	0ffe7693          	zext.b	a3,t3
    2884:	00a6c6b3          	xor	a3,a3,a0
    2888:	fff30313          	addi	t1,t1,-1
    288c:	008e5e13          	srli	t3,t3,0x8
    2890:	02f68533          	mul	a0,a3,a5
    2894:	fe0316e3          	bnez	t1,2880 <game_hash.constprop.0+0x53c>
    2898:	00e80333          	add	t1,a6,a4
    289c:	01a34683          	lbu	a3,26(t1)
    28a0:	01b34e83          	lbu	t4,27(t1)
    28a4:	01c34e03          	lbu	t3,28(t1)
    28a8:	00a6c733          	xor	a4,a3,a0
    28ac:	01d34503          	lbu	a0,29(t1)
    28b0:	01835303          	lhu	t1,24(t1)
    28b4:	00400693          	li	a3,4
    28b8:	02c70733          	mul	a4,a4,a2
    28bc:	01d74733          	xor	a4,a4,t4
    28c0:	02c70733          	mul	a4,a4,a2
    28c4:	01c74733          	xor	a4,a4,t3
    28c8:	02c70733          	mul	a4,a4,a2
    28cc:	00a74733          	xor	a4,a4,a0
    28d0:	02c70533          	mul	a0,a4,a2
    28d4:	0ff37713          	zext.b	a4,t1
    28d8:	00a74733          	xor	a4,a4,a0
    28dc:	fff68693          	addi	a3,a3,-1
    28e0:	00835313          	srli	t1,t1,0x8
    28e4:	02f70533          	mul	a0,a4,a5
    28e8:	fe0696e3          	bnez	a3,28d4 <game_hash.constprop.0+0x590>
    28ec:	00258593          	addi	a1,a1,2
    28f0:	eb1594e3          	bne	a1,a7,2798 <game_hash.constprop.0+0x454>
    28f4:	00008067          	ret

000028f8 <build>:
    28f8:	f7010113          	addi	sp,sp,-144
    28fc:	00050713          	mv	a4,a0
    2900:	f8b0c837          	lui	a6,0xf8b0c
    2904:	01052503          	lw	a0,16(a0)
    2908:	05b12e23          	sw	s11,92(sp)
    290c:	ff882d83          	lw	s11,-8(a6) # f8b0bff8 <__freertos_irq_stack_top+0xf8af5b18>
    2910:	08112623          	sw	ra,140(sp)
    2914:	08812423          	sw	s0,136(sp)
    2918:	08912223          	sw	s1,132(sp)
    291c:	09212023          	sw	s2,128(sp)
    2920:	07312e23          	sw	s3,124(sp)
    2924:	07412c23          	sw	s4,120(sp)
    2928:	07512a23          	sw	s5,116(sp)
    292c:	07612823          	sw	s6,112(sp)
    2930:	07712623          	sw	s7,108(sp)
    2934:	07812423          	sw	s8,104(sp)
    2938:	07912223          	sw	s9,100(sp)
    293c:	07a12023          	sw	s10,96(sp)
    2940:	01872783          	lw	a5,24(a4)
    2944:	0a050ce3          	beqz	a0,31fc <build+0x904>
    2948:	0a078ae3          	beqz	a5,31fc <build+0x904>
    294c:	00003e37          	lui	t3,0x3
    2950:	498e0e13          	addi	t3,t3,1176 # 3498 <game>
    2954:	000128b7          	lui	a7,0x12
    2958:	011e08b3          	add	a7,t3,a7
    295c:	0348d303          	lhu	t1,52(a7) # 12034 <game_scene.c.2f9f1824+0xbc56>
    2960:	00068c13          	mv	s8,a3
    2964:	000016b7          	lui	a3,0x1
    2968:	00060d13          	mv	s10,a2
    296c:	83068693          	addi	a3,a3,-2000 # 830 <CUSTOM2+0x7d5>
    2970:	02030613          	addi	a2,t1,32
    2974:	08c6e4e3          	bltu	a3,a2,31fc <build+0x904>
    2978:	04050613          	addi	a2,a0,64
    297c:	00058993          	mv	s3,a1
    2980:	03c10693          	addi	a3,sp,60
    2984:	05010513          	addi	a0,sp,80
    2988:	00862583          	lw	a1,8(a2)
    298c:	00468693          	addi	a3,a3,4
    2990:	02060613          	addi	a2,a2,32
    2994:	feb6ae23          	sw	a1,-4(a3)
    2998:	fed518e3          	bne	a0,a3,2988 <build+0x90>
    299c:	03c8d683          	lhu	a3,60(a7)
    29a0:	16068c63          	beqz	a3,2b18 <build+0x220>
    29a4:	004006b7          	lui	a3,0x400
    29a8:	1c068693          	addi	a3,a3,448 # 4001c0 <__freertos_irq_stack_top+0x3e9ce0>
    29ac:	00d7a023          	sw	a3,0(a5)
    29b0:	00ff06b7          	lui	a3,0xff0
    29b4:	00168693          	addi	a3,a3,1 # ff0001 <__freertos_irq_stack_top+0xfd9b21>
    29b8:	00d7a223          	sw	a3,4(a5)
    29bc:	ff0006b7          	lui	a3,0xff000
    29c0:	00168693          	addi	a3,a3,1 # ff000001 <__freertos_irq_stack_top+0xfefe9b21>
    29c4:	00d7a623          	sw	a3,12(a5)
    29c8:	0007a423          	sw	zero,8(a5)
    29cc:	0348d303          	lhu	t1,52(a7)
    29d0:	01078693          	addi	a3,a5,16
    29d4:	00200813          	li	a6,2
    29d8:	00100393          	li	t2,1
    29dc:	14030663          	beqz	t1,2b28 <build+0x230>
    29e0:	00013eb7          	lui	t4,0x13
    29e4:	000102b7          	lui	t0,0x10
    29e8:	498e8e93          	addi	t4,t4,1176 # 13498 <game_scene.c.2f9f1824+0xd0ba>
    29ec:	00000f13          	li	t5,0
    29f0:	00100413          	li	s0,1
    29f4:	fff28293          	addi	t0,t0,-1 # ffff <game_scene.c.2f9f1824+0x9c21>
    29f8:	3bf00493          	li	s1,959
    29fc:	2cf00913          	li	s2,719
    2a00:	00ff0a37          	lui	s4,0xff0
    2a04:	0980006f          	j	2a9c <build+0x1a4>
    2a08:	010e0633          	add	a2,t3,a6
    2a0c:	01fad593          	srli	a1,s5,0x1f
    2a10:	00462603          	lw	a2,4(a2)
    2a14:	015585b3          	add	a1,a1,s5
    2a18:	4086d693          	srai	a3,a3,0x8
    2a1c:	4015d593          	srai	a1,a1,0x1
    2a20:	40b686b3          	sub	a3,a3,a1
    2a24:	0e064263          	bltz	a2,2b08 <build+0x210>
    2a28:	40865613          	srai	a2,a2,0x8
    2a2c:	00da8ab3          	add	s5,s5,a3
    2a30:	05505e63          	blez	s5,2a8c <build+0x194>
    2a34:	01155593          	srli	a1,a0,0x11
    2a38:	40b60633          	sub	a2,a2,a1
    2a3c:	01055513          	srli	a0,a0,0x10
    2a40:	00c50533          	add	a0,a0,a2
    2a44:	04a05463          	blez	a0,2a8c <build+0x194>
    2a48:	04d4c263          	blt	s1,a3,2a8c <build+0x194>
    2a4c:	04c94063          	blt	s2,a2,2a8c <build+0x194>
    2a50:	010e0833          	add	a6,t3,a6
    2a54:	01082503          	lw	a0,16(a6)
    2a58:	00439593          	slli	a1,t2,0x4
    2a5c:	0056f6b3          	and	a3,a3,t0
    2a60:	00b51513          	slli	a0,a0,0xb
    2a64:	01061613          	slli	a2,a2,0x10
    2a68:	00b785b3          	add	a1,a5,a1
    2a6c:	01f56533          	or	a0,a0,t6
    2a70:	00c6e6b3          	or	a3,a3,a2
    2a74:	01436333          	or	t1,t1,s4
    2a78:	0075a423          	sw	t2,8(a1)
    2a7c:	00d5a023          	sw	a3,0(a1)
    2a80:	0065a223          	sw	t1,4(a1)
    2a84:	00a5a623          	sw	a0,12(a1)
    2a88:	00138393          	addi	t2,t2,1 # 8001 <game_scene.c.2f9f1824+0x1c23>
    2a8c:	0348d683          	lhu	a3,52(a7)
    2a90:	001f0f13          	addi	t5,t5,1
    2a94:	002e8e93          	addi	t4,t4,2
    2a98:	68df7663          	bgeu	t5,a3,3124 <build+0x82c>
    2a9c:	000edf83          	lhu	t6,0(t4)
    2aa0:	00600313          	li	t1,6
    2aa4:	005f9813          	slli	a6,t6,0x5
    2aa8:	010e06b3          	add	a3,t3,a6
    2aac:	01a6c603          	lbu	a2,26(a3)
    2ab0:	00860663          	beq	a2,s0,2abc <build+0x1c4>
    2ab4:	01b6c303          	lbu	t1,27(a3)
    2ab8:	00230313          	addi	t1,t1,2
    2abc:	00231613          	slli	a2,t1,0x2
    2ac0:	03060693          	addi	a3,a2,48
    2ac4:	02010613          	addi	a2,sp,32
    2ac8:	00c68633          	add	a2,a3,a2
    2acc:	010e06b3          	add	a3,t3,a6
    2ad0:	fe462503          	lw	a0,-28(a2)
    2ad4:	0006a683          	lw	a3,0(a3)
    2ad8:	00557ab3          	and	s5,a0,t0
    2adc:	f206d6e3          	bgez	a3,2a08 <build+0x110>
    2ae0:	010e0633          	add	a2,t3,a6
    2ae4:	fff6c693          	not	a3,a3
    2ae8:	01fad593          	srli	a1,s5,0x1f
    2aec:	00462603          	lw	a2,4(a2)
    2af0:	0086d693          	srli	a3,a3,0x8
    2af4:	015585b3          	add	a1,a1,s5
    2af8:	fff6c693          	not	a3,a3
    2afc:	4015d593          	srai	a1,a1,0x1
    2b00:	40b686b3          	sub	a3,a3,a1
    2b04:	f20652e3          	bgez	a2,2a28 <build+0x130>
    2b08:	fff64613          	not	a2,a2
    2b0c:	00865613          	srli	a2,a2,0x8
    2b10:	fff64613          	not	a2,a2
    2b14:	f19ff06f          	j	2a2c <build+0x134>
    2b18:	00078693          	mv	a3,a5
    2b1c:	00100813          	li	a6,1
    2b20:	00000393          	li	t2,0
    2b24:	ea031ee3          	bnez	t1,29e0 <build+0xe8>
    2b28:	0438c603          	lbu	a2,67(a7)
    2b2c:	06061e63          	bnez	a2,2ba8 <build+0x2b0>
    2b30:	0468c603          	lbu	a2,70(a7)
    2b34:	00061663          	bnez	a2,2b40 <build+0x248>
    2b38:	0388d603          	lhu	a2,56(a7)
    2b3c:	6a061063          	bnez	a2,31dc <build+0x8e4>
    2b40:	02c8a603          	lw	a2,44(a7)
    2b44:	40865593          	srai	a1,a2,0x8
    2b48:	00065863          	bgez	a2,2b58 <build+0x260>
    2b4c:	fff64613          	not	a2,a2
    2b50:	00865613          	srli	a2,a2,0x8
    2b54:	fff64593          	not	a1,a2
    2b58:	0308a603          	lw	a2,48(a7)
    2b5c:	ff058593          	addi	a1,a1,-16
    2b60:	68064663          	bltz	a2,31ec <build+0x8f4>
    2b64:	40865613          	srai	a2,a2,0x8
    2b68:	ff060613          	addi	a2,a2,-16
    2b6c:	01059593          	slli	a1,a1,0x10
    2b70:	01061613          	slli	a2,a2,0x10
    2b74:	0105d593          	srli	a1,a1,0x10
    2b78:	00b66633          	or	a2,a2,a1
    2b7c:	00c6a023          	sw	a2,0(a3)
    2b80:	00ff0637          	lui	a2,0xff0
    2b84:	00c6a223          	sw	a2,4(a3)
    2b88:	ff000637          	lui	a2,0xff000
    2b8c:	00481513          	slli	a0,a6,0x4
    2b90:	00260613          	addi	a2,a2,2 # ff000002 <__freertos_irq_stack_top+0xfefe9b22>
    2b94:	0076a423          	sw	t2,8(a3)
    2b98:	00c6a623          	sw	a2,12(a3)
    2b9c:	00080393          	mv	t2,a6
    2ba0:	00a786b3          	add	a3,a5,a0
    2ba4:	00180813          	addi	a6,a6,1
    2ba8:	00ff0eb7          	lui	t4,0xff0
    2bac:	ff000e37          	lui	t3,0xff000
    2bb0:	015e8593          	addi	a1,t4,21 # ff0015 <__freertos_irq_stack_top+0xfd9b35>
    2bb4:	003e0613          	addi	a2,t3,3 # ff000003 <__freertos_irq_stack_top+0xfefe9b23>
    2bb8:	3c000513          	li	a0,960
    2bbc:	00a6a023          	sw	a0,0(a3)
    2bc0:	00b6a223          	sw	a1,4(a3)
    2bc4:	0076a423          	sw	t2,8(a3)
    2bc8:	00c6a623          	sw	a2,12(a3)
    2bcc:	0408c683          	lbu	a3,64(a7)
    2bd0:	04068863          	beqz	a3,2c20 <build+0x328>
    2bd4:	00481693          	slli	a3,a6,0x4
    2bd8:	00f686b3          	add	a3,a3,a5
    2bdc:	3e800593          	li	a1,1000
    2be0:	00000613          	li	a2,0
    2be4:	00280f37          	lui	t5,0x280
    2be8:	007e8e93          	addi	t4,t4,7
    2bec:	010e0e13          	addi	t3,t3,16
    2bf0:	01c60533          	add	a0,a2,t3
    2bf4:	01e5e333          	or	t1,a1,t5
    2bf8:	0106a423          	sw	a6,8(a3)
    2bfc:	0066a023          	sw	t1,0(a3)
    2c00:	01d6a223          	sw	t4,4(a3)
    2c04:	00a6a623          	sw	a0,12(a3)
    2c08:	0408c503          	lbu	a0,64(a7)
    2c0c:	00160613          	addi	a2,a2,1
    2c10:	00180813          	addi	a6,a6,1
    2c14:	01858593          	addi	a1,a1,24
    2c18:	01068693          	addi	a3,a3,16
    2c1c:	fca66ae3          	bltu	a2,a0,2bf0 <build+0x2f8>
    2c20:	0418c683          	lbu	a3,65(a7)
    2c24:	04068c63          	beqz	a3,2c7c <build+0x384>
    2c28:	00481693          	slli	a3,a6,0x4
    2c2c:	00ff0eb7          	lui	t4,0xff0
    2c30:	ff000e37          	lui	t3,0xff000
    2c34:	00f686b3          	add	a3,a3,a5
    2c38:	3e800593          	li	a1,1000
    2c3c:	00000613          	li	a2,0
    2c40:	00500f37          	lui	t5,0x500
    2c44:	008e8e93          	addi	t4,t4,8 # ff0008 <__freertos_irq_stack_top+0xfd9b28>
    2c48:	020e0e13          	addi	t3,t3,32 # ff000020 <__freertos_irq_stack_top+0xfefe9b40>
    2c4c:	01c60533          	add	a0,a2,t3
    2c50:	01e5e333          	or	t1,a1,t5
    2c54:	0106a423          	sw	a6,8(a3)
    2c58:	0066a023          	sw	t1,0(a3)
    2c5c:	01d6a223          	sw	t4,4(a3)
    2c60:	00a6a623          	sw	a0,12(a3)
    2c64:	0418c503          	lbu	a0,65(a7)
    2c68:	00160613          	addi	a2,a2,1
    2c6c:	00180813          	addi	a6,a6,1
    2c70:	01858593          	addi	a1,a1,24
    2c74:	01068693          	addi	a3,a3,16
    2c78:	fca66ae3          	bltu	a2,a0,2c4c <build+0x354>
    2c7c:	0188a583          	lw	a1,24(a7)
    2c80:	0148a503          	lw	a0,20(a7)
    2c84:	03c8d603          	lhu	a2,60(a7)
    2c88:	ff000f37          	lui	t5,0xff000
    2c8c:	00481693          	slli	a3,a6,0x4
    2c90:	000f4a37          	lui	s4,0xf4
    2c94:	000102b7          	lui	t0,0x10
    2c98:	030f0f13          	addi	t5,t5,48 # ff000030 <__freertos_irq_stack_top+0xfefe9b50>
    2c9c:	02a12423          	sw	a0,40(sp)
    2ca0:	02b12623          	sw	a1,44(sp)
    2ca4:	02c12823          	sw	a2,48(sp)
    2ca8:	02810913          	addi	s2,sp,40
    2cac:	00d78e33          	add	t3,a5,a3
    2cb0:	00880eb7          	lui	t4,0x880
    2cb4:	00000313          	li	t1,0
    2cb8:	240a0a13          	addi	s4,s4,576 # f4240 <__freertos_irq_stack_top+0xddd60>
    2cbc:	00018bb7          	lui	s7,0x18
    2cc0:	fff28293          	addi	t0,t0,-1 # ffff <game_scene.c.2f9f1824+0x9c21>
    2cc4:	00ff0fb7          	lui	t6,0xff0
    2cc8:	410f0f33          	sub	t5,t5,a6
    2ccc:	00a00493          	li	s1,10
    2cd0:	44800413          	li	s0,1096
    2cd4:	00280b37          	lui	s6,0x280
    2cd8:	01000ab7          	lui	s5,0x1000
    2cdc:	00f12823          	sw	a5,16(sp)
    2ce0:	01b12a23          	sw	s11,20(sp)
    2ce4:	01012623          	sw	a6,12(sp)
    2ce8:	00068393          	mv	t2,a3
    2cec:	00092503          	lw	a0,0(s2)
    2cf0:	00c12783          	lw	a5,12(sp)
    2cf4:	6a0b8613          	addi	a2,s7,1696 # 186a0 <__freertos_irq_stack_top+0x21c0>
    2cf8:	03457533          	remu	a0,a0,s4
    2cfc:	00f305b3          	add	a1,t1,a5
    2d00:	c18e0d93          	addi	s11,t3,-1000
    2d04:	3e800793          	li	a5,1000
    2d08:	00fd86b3          	add	a3,s11,a5
    2d0c:	00bf0833          	add	a6,t5,a1
    2d10:	0106a623          	sw	a6,12(a3)
    2d14:	00feecb3          	or	s9,t4,a5
    2d18:	00b6a423          	sw	a1,8(a3)
    2d1c:	0196a023          	sw	s9,0(a3)
    2d20:	01078793          	addi	a5,a5,16
    2d24:	00158593          	addi	a1,a1,1
    2d28:	02c55833          	divu	a6,a0,a2
    2d2c:	00980813          	addi	a6,a6,9
    2d30:	00587833          	and	a6,a6,t0
    2d34:	01f86833          	or	a6,a6,t6
    2d38:	0106a223          	sw	a6,4(a3)
    2d3c:	02c57533          	remu	a0,a0,a2
    2d40:	02965633          	divu	a2,a2,s1
    2d44:	fc8792e3          	bne	a5,s0,2d08 <build+0x410>
    2d48:	016e8eb3          	add	t4,t4,s6
    2d4c:	00630313          	addi	t1,t1,6
    2d50:	00490913          	addi	s2,s2,4
    2d54:	060e0e13          	addi	t3,t3,96
    2d58:	f95e9ae3          	bne	t4,s5,2cec <build+0x3f4>
    2d5c:	00c12803          	lw	a6,12(sp)
    2d60:	0428c603          	lbu	a2,66(a7)
    2d64:	01012783          	lw	a5,16(sp)
    2d68:	01412d83          	lw	s11,20(sp)
    2d6c:	00038693          	mv	a3,t2
    2d70:	01280413          	addi	s0,a6,18
    2d74:	3c061663          	bnez	a2,3140 <build+0x848>
    2d78:	0438c583          	lbu	a1,67(a7)
    2d7c:	00100613          	li	a2,1
    2d80:	014f8f93          	addi	t6,t6,20 # ff0014 <__freertos_irq_stack_top+0xfd9b34>
    2d84:	3cc58063          	beq	a1,a2,3144 <build+0x84c>
    2d88:	00441693          	slli	a3,s0,0x4
    2d8c:	00d787b3          	add	a5,a5,a3
    2d90:	014006b7          	lui	a3,0x1400
    2d94:	3e868693          	addi	a3,a3,1000 # 14003e8 <__freertos_irq_stack_top+0x13e9f08>
    2d98:	00d7a023          	sw	a3,0(a5)
    2d9c:	00ff06b7          	lui	a3,0xff0
    2da0:	01668693          	addi	a3,a3,22 # ff0016 <__freertos_irq_stack_top+0xfd9b36>
    2da4:	00d7a223          	sw	a3,4(a5)
    2da8:	ff0006b7          	lui	a3,0xff000
    2dac:	06168693          	addi	a3,a3,97 # ff000061 <__freertos_irq_stack_top+0xfefe9b81>
    2db0:	0087a423          	sw	s0,8(a5)
    2db4:	00d7a623          	sw	a3,12(a5)
    2db8:	f8b0c7b7          	lui	a5,0xf8b0c
    2dbc:	ff87ac83          	lw	s9,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af5b18>
    2dc0:	00140893          	addi	a7,s0,1
    2dc4:	4208ce63          	bltz	a7,3200 <build+0x908>
    2dc8:	01872f83          	lw	t6,24(a4)
    2dcc:	01172e23          	sw	a7,28(a4)
    2dd0:	02072423          	sw	zero,40(a4)
    2dd4:	01072483          	lw	s1,16(a4)
    2dd8:	02072603          	lw	a2,32(a4)
    2ddc:	02472783          	lw	a5,36(a4)
    2de0:	000f8813          	mv	a6,t6
    2de4:	38088863          	beqz	a7,3174 <build+0x87c>
    2de8:	22048463          	beqz	s1,3010 <build+0x718>
    2dec:	220f8263          	beqz	t6,3010 <build+0x718>
    2df0:	22060063          	beqz	a2,3010 <build+0x718>
    2df4:	20098e63          	beqz	s3,3010 <build+0x718>
    2df8:	20078c63          	beqz	a5,3010 <build+0x718>
    2dfc:	000016b7          	lui	a3,0x1
    2e00:	83068693          	addi	a3,a3,-2000 # 830 <CUSTOM2+0x7d5>
    2e04:	2116e663          	bltu	a3,a7,3010 <build+0x718>
    2e08:	3c098593          	addi	a1,s3,960
    2e0c:	00098693          	mv	a3,s3
    2e10:	0006a023          	sw	zero,0(a3)
    2e14:	00468693          	addi	a3,a3,4
    2e18:	fed59ce3          	bne	a1,a3,2e10 <build+0x518>
    2e1c:	22088263          	beqz	a7,3040 <build+0x748>
    2e20:	00485683          	lhu	a3,4(a6)
    2e24:	01900913          	li	s2,25
    2e28:	01912623          	sw	s9,12(sp)
    2e2c:	01b12823          	sw	s11,16(sp)
    2e30:	01112a23          	sw	a7,20(sp)
    2e34:	00b12c23          	sw	a1,24(sp)
    2e38:	00c12e23          	sw	a2,28(sp)
    2e3c:	00058f13          	mv	t5,a1
    2e40:	00000513          	li	a0,0
    2e44:	00000313          	li	t1,0
    2e48:	00000293          	li	t0,0
    2e4c:	00100393          	li	t2,1
    2e50:	00300a13          	li	s4,3
    2e54:	50000a93          	li	s5,1280
    2e58:	2d000b93          	li	s7,720
    2e5c:	fff00b13          	li	s6,-1
    2e60:	1ad96863          	bltu	s2,a3,3010 <build+0x718>
    2e64:	00784c83          	lbu	s9,7(a6)
    2e68:	1b93e463          	bltu	t2,s9,3010 <build+0x718>
    2e6c:	00569693          	slli	a3,a3,0x5
    2e70:	00d486b3          	add	a3,s1,a3
    2e74:	0086d583          	lhu	a1,8(a3)
    2e78:	18058c63          	beqz	a1,3010 <build+0x718>
    2e7c:	00a6d603          	lhu	a2,10(a3)
    2e80:	18060863          	beqz	a2,3010 <build+0x718>
    2e84:	00e6ce83          	lbu	t4,14(a3)
    2e88:	19da6463          	bltu	s4,t4,3010 <build+0x718>
    2e8c:	0006a883          	lw	a7,0(a3)
    2e90:	07f8f893          	andi	a7,a7,127
    2e94:	16089e63          	bnez	a7,3010 <build+0x718>
    2e98:	0046a883          	lw	a7,4(a3)
    2e9c:	00f8fe13          	andi	t3,a7,15
    2ea0:	160e1863          	bnez	t3,3010 <build+0x718>
    2ea4:	00159e13          	slli	t3,a1,0x1
    2ea8:	17c8e463          	bltu	a7,t3,3010 <build+0x718>
    2eac:	0146a883          	lw	a7,20(a3)
    2eb0:	16089063          	bnez	a7,3010 <build+0x718>
    2eb4:	0186a883          	lw	a7,24(a3)
    2eb8:	14089c63          	bnez	a7,3010 <build+0x718>
    2ebc:	01c6a883          	lw	a7,28(a3)
    2ec0:	14089863          	bnez	a7,3010 <build+0x718>
    2ec4:	00081e03          	lh	t3,0(a6)
    2ec8:	00281883          	lh	a7,2(a6)
    2ecc:	fffe4d93          	not	s11,t3
    2ed0:	41fddd93          	srai	s11,s11,0x1f
    2ed4:	01c585b3          	add	a1,a1,t3
    2ed8:	01be7e33          	and	t3,t3,s11
    2edc:	00bad463          	bge	s5,a1,2ee4 <build+0x5ec>
    2ee0:	50000593          	li	a1,1280
    2ee4:	12be5a63          	bge	t3,a1,3018 <build+0x720>
    2ee8:	fff8cd93          	not	s11,a7
    2eec:	41fddd93          	srai	s11,s11,0x1f
    2ef0:	01160633          	add	a2,a2,a7
    2ef4:	01b8f8b3          	and	a7,a7,s11
    2ef8:	00cbd463          	bge	s7,a2,2f00 <build+0x608>
    2efc:	2d000613          	li	a2,720
    2f00:	10c8dc63          	bge	a7,a2,3018 <build+0x720>
    2f04:	200c8c63          	beqz	s9,311c <build+0x824>
    2f08:	00684683          	lbu	a3,6(a6)
    2f0c:	002efe93          	andi	t4,t4,2
    2f10:	000e8463          	beqz	t4,2f18 <build+0x620>
    2f14:	22068063          	beqz	a3,3134 <build+0x83c>
    2f18:	006e5e13          	srli	t3,t3,0x6
    2f1c:	0068d893          	srli	a7,a7,0x6
    2f20:	fff58593          	addi	a1,a1,-1
    2f24:	fff60693          	addi	a3,a2,-1
    2f28:	0065d813          	srli	a6,a1,0x6
    2f2c:	0066d693          	srli	a3,a3,0x6
    2f30:	41c38eb3          	sub	t4,t2,t3
    2f34:	41138633          	sub	a2,t2,a7
    2f38:	010e8eb3          	add	t4,t4,a6
    2f3c:	00d60633          	add	a2,a2,a3
    2f40:	02ce85b3          	mul	a1,t4,a2
    2f44:	01081d93          	slli	s11,a6,0x10
    2f48:	01069c93          	slli	s9,a3,0x10
    2f4c:	01cdedb3          	or	s11,s11,t3
    2f50:	011cecb3          	or	s9,s9,a7
    2f54:	01bf2023          	sw	s11,0(t5)
    2f58:	019f2223          	sw	s9,4(t5)
    2f5c:	02ceb633          	mulhu	a2,t4,a2
    2f60:	00b505b3          	add	a1,a0,a1
    2f64:	00a5beb3          	sltu	t4,a1,a0
    2f68:	00058513          	mv	a0,a1
    2f6c:	00c30633          	add	a2,t1,a2
    2f70:	00ce8333          	add	t1,t4,a2
    2f74:	08031e63          	bnez	t1,3010 <build+0x718>
    2f78:	00008637          	lui	a2,0x8
    2f7c:	08b66a63          	bltu	a2,a1,3010 <build+0x718>
    2f80:	0716e263          	bltu	a3,a7,2fe4 <build+0x6ec>
    2f84:	00289613          	slli	a2,a7,0x2
    2f88:	011608b3          	add	a7,a2,a7
    2f8c:	00168693          	addi	a3,a3,1
    2f90:	00289893          	slli	a7,a7,0x2
    2f94:	011e0633          	add	a2,t3,a7
    2f98:	00269d93          	slli	s11,a3,0x2
    2f9c:	41c80cb3          	sub	s9,a6,t3
    2fa0:	00261613          	slli	a2,a2,0x2
    2fa4:	00dd8db3          	add	s11,s11,a3
    2fa8:	001c8c93          	addi	s9,s9,1
    2fac:	00c98633          	add	a2,s3,a2
    2fb0:	002d9d93          	slli	s11,s11,0x2
    2fb4:	002c9c93          	slli	s9,s9,0x2
    2fb8:	00cc8eb3          	add	t4,s9,a2
    2fbc:	00060693          	mv	a3,a2
    2fc0:	01c86c63          	bltu	a6,t3,2fd8 <build+0x6e0>
    2fc4:	0006a583          	lw	a1,0(a3)
    2fc8:	00468693          	addi	a3,a3,4
    2fcc:	00158593          	addi	a1,a1,1
    2fd0:	feb6ae23          	sw	a1,-4(a3)
    2fd4:	fede98e3          	bne	t4,a3,2fc4 <build+0x6cc>
    2fd8:	01488893          	addi	a7,a7,20
    2fdc:	05060613          	addi	a2,a2,80 # 8050 <game_scene.c.2f9f1824+0x1c72>
    2fe0:	fd1d9ce3          	bne	s11,a7,2fb8 <build+0x6c0>
    2fe4:	00128693          	addi	a3,t0,1
    2fe8:	008f0f13          	addi	t5,t5,8
    2fec:	010f8813          	addi	a6,t6,16
    2ff0:	02828e63          	beq	t0,s0,302c <build+0x734>
    2ff4:	00882583          	lw	a1,8(a6)
    2ff8:	008fa603          	lw	a2,8(t6)
    2ffc:	00c5ea63          	bltu	a1,a2,3010 <build+0x718>
    3000:	00068293          	mv	t0,a3
    3004:	00485683          	lhu	a3,4(a6)
    3008:	00080f93          	mv	t6,a6
    300c:	e4d97ce3          	bgeu	s2,a3,2e64 <build+0x56c>
    3010:	00600513          	li	a0,6
    3014:	86cff0ef          	jal	ra,2080 <fail>
    3018:	016f2023          	sw	s6,0(t5)
    301c:	00128693          	addi	a3,t0,1
    3020:	008f0f13          	addi	t5,t5,8
    3024:	010f8813          	addi	a6,t6,16
    3028:	fc8296e3          	bne	t0,s0,2ff4 <build+0x6fc>
    302c:	00c12c83          	lw	s9,12(sp)
    3030:	01012d83          	lw	s11,16(sp)
    3034:	01412883          	lw	a7,20(sp)
    3038:	01812583          	lw	a1,24(sp)
    303c:	01c12603          	lw	a2,28(sp)
    3040:	00098513          	mv	a0,s3
    3044:	00000693          	li	a3,0
    3048:	00d62023          	sw	a3,0(a2)
    304c:	00052803          	lw	a6,0(a0)
    3050:	00450513          	addi	a0,a0,4
    3054:	00860613          	addi	a2,a2,8
    3058:	ff062e23          	sw	a6,-4(a2)
    305c:	fed52e23          	sw	a3,-4(a0)
    3060:	010686b3          	add	a3,a3,a6
    3064:	fea592e3          	bne	a1,a0,3048 <build+0x750>
    3068:	00000313          	li	t1,0
    306c:	10088c63          	beqz	a7,3184 <build+0x88c>
    3070:	00010fb7          	lui	t6,0x10
    3074:	fff00293          	li	t0,-1
    3078:	ffff8f93          	addi	t6,t6,-1 # ffff <game_scene.c.2f9f1824+0x9c21>
    307c:	00498993          	addi	s3,s3,4
    3080:	0005ae83          	lw	t4,0(a1)
    3084:	085e8263          	beq	t4,t0,3108 <build+0x810>
    3088:	0045a603          	lw	a2,4(a1)
    308c:	01fef3b3          	and	t2,t4,t6
    3090:	010ede93          	srli	t4,t4,0x10
    3094:	01f67533          	and	a0,a2,t6
    3098:	01065613          	srli	a2,a2,0x10
    309c:	06a66663          	bltu	a2,a0,3108 <build+0x810>
    30a0:	00251e13          	slli	t3,a0,0x2
    30a4:	00ae0e33          	add	t3,t3,a0
    30a8:	00160613          	addi	a2,a2,1
    30ac:	002e1e13          	slli	t3,t3,0x2
    30b0:	01ce88b3          	add	a7,t4,t3
    30b4:	00261493          	slli	s1,a2,0x2
    30b8:	41d38f33          	sub	t5,t2,t4
    30bc:	00289893          	slli	a7,a7,0x2
    30c0:	00c484b3          	add	s1,s1,a2
    30c4:	002f1f13          	slli	t5,t5,0x2
    30c8:	013888b3          	add	a7,a7,s3
    30cc:	00249493          	slli	s1,s1,0x2
    30d0:	ffcf0f13          	addi	t5,t5,-4
    30d4:	011f0533          	add	a0,t5,a7
    30d8:	027ee263          	bltu	t4,t2,30fc <build+0x804>
    30dc:	00052603          	lw	a2,0(a0)
    30e0:	00450513          	addi	a0,a0,4
    30e4:	00160813          	addi	a6,a2,1
    30e8:	00261613          	slli	a2,a2,0x2
    30ec:	ff052e23          	sw	a6,-4(a0)
    30f0:	00c78633          	add	a2,a5,a2
    30f4:	00662023          	sw	t1,0(a2)
    30f8:	ff1512e3          	bne	a0,a7,30dc <build+0x7e4>
    30fc:	014e0e13          	addi	t3,t3,20
    3100:	05088893          	addi	a7,a7,80
    3104:	fdc498e3          	bne	s1,t3,30d4 <build+0x7dc>
    3108:	00130613          	addi	a2,t1,1
    310c:	00858593          	addi	a1,a1,8
    3110:	06830a63          	beq	t1,s0,3184 <build+0x88c>
    3114:	00060313          	mv	t1,a2
    3118:	f69ff06f          	j	3080 <build+0x788>
    311c:	00f6c683          	lbu	a3,15(a3)
    3120:	dedff06f          	j	2f0c <build+0x614>
    3124:	00439693          	slli	a3,t2,0x4
    3128:	00d786b3          	add	a3,a5,a3
    312c:	00138813          	addi	a6,t2,1
    3130:	9f9ff06f          	j	2b28 <build+0x230>
    3134:	fff00693          	li	a3,-1
    3138:	00df2023          	sw	a3,0(t5)
    313c:	ea9ff06f          	j	2fe4 <build+0x6ec>
    3140:	013f8f93          	addi	t6,t6,19
    3144:	12068693          	addi	a3,a3,288
    3148:	00280637          	lui	a2,0x280
    314c:	00d786b3          	add	a3,a5,a3
    3150:	44c60613          	addi	a2,a2,1100 # 28044c <__freertos_irq_stack_top+0x269f6c>
    3154:	00c6a023          	sw	a2,0(a3)
    3158:	ff000637          	lui	a2,0xff000
    315c:	06060613          	addi	a2,a2,96 # ff000060 <__freertos_irq_stack_top+0xfefe9b80>
    3160:	0086a423          	sw	s0,8(a3)
    3164:	01f6a223          	sw	t6,4(a3)
    3168:	00c6a623          	sw	a2,12(a3)
    316c:	01380413          	addi	s0,a6,19
    3170:	c19ff06f          	j	2d88 <build+0x490>
    3174:	e8060ee3          	beqz	a2,3010 <build+0x718>
    3178:	e8098ce3          	beqz	s3,3010 <build+0x718>
    317c:	c80796e3          	bnez	a5,2e08 <build+0x510>
    3180:	e91ff06f          	j	3010 <build+0x718>
    3184:	02d72423          	sw	a3,40(a4)
    3188:	41bc87b3          	sub	a5,s9,s11
    318c:	00fd2023          	sw	a5,0(s10)
    3190:	f8b0c7b7          	lui	a5,0xf8b0c
    3194:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af5b18>
    3198:	08c12083          	lw	ra,140(sp)
    319c:	08812403          	lw	s0,136(sp)
    31a0:	419787b3          	sub	a5,a5,s9
    31a4:	00fc2023          	sw	a5,0(s8)
    31a8:	08412483          	lw	s1,132(sp)
    31ac:	08012903          	lw	s2,128(sp)
    31b0:	07c12983          	lw	s3,124(sp)
    31b4:	07812a03          	lw	s4,120(sp)
    31b8:	07412a83          	lw	s5,116(sp)
    31bc:	07012b03          	lw	s6,112(sp)
    31c0:	06c12b83          	lw	s7,108(sp)
    31c4:	06812c03          	lw	s8,104(sp)
    31c8:	06412c83          	lw	s9,100(sp)
    31cc:	06012d03          	lw	s10,96(sp)
    31d0:	05c12d83          	lw	s11,92(sp)
    31d4:	09010113          	addi	sp,sp,144
    31d8:	00008067          	ret
    31dc:	00c8a603          	lw	a2,12(a7)
    31e0:	00467613          	andi	a2,a2,4
    31e4:	9c0612e3          	bnez	a2,2ba8 <build+0x2b0>
    31e8:	959ff06f          	j	2b40 <build+0x248>
    31ec:	fff64613          	not	a2,a2
    31f0:	00865613          	srli	a2,a2,0x8
    31f4:	fff64613          	not	a2,a2
    31f8:	971ff06f          	j	2b68 <build+0x270>
    31fc:	ff882783          	lw	a5,-8(a6)
    3200:	00500513          	li	a0,5
    3204:	e7dfe0ef          	jal	ra,2080 <fail>
