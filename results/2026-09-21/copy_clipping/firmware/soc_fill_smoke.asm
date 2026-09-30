
C:\Users\jinch\OneDrive\Competition\FPGA\Engine\build\platform_software\soc_fill_smoke\soc_fill_smoke.elf:     file format elf32-littleriscv


Disassembly of section .init:

00001000 <_start>:
    1000:	00001197          	auipc	gp,0x1
    1004:	34018193          	addi	gp,gp,832 # 2340 <__global_pointer$>

00001008 <init>:
    1008:	00002117          	auipc	sp,0x2
    100c:	b5810113          	addi	sp,sp,-1192 # 2b60 <__freertos_irq_stack_top>
    1010:	00001517          	auipc	a0,0x1
    1014:	a7450513          	addi	a0,a0,-1420 # 1a84 <_data>
    1018:	00001597          	auipc	a1,0x1
    101c:	a6c58593          	addi	a1,a1,-1428 # 1a84 <_data>
    1020:	81c18613          	addi	a2,gp,-2020 # 1b5c <__bss_start>
    1024:	00c5fc63          	bgeu	a1,a2,103c <init+0x34>
    1028:	00052283          	lw	t0,0(a0)
    102c:	0055a023          	sw	t0,0(a1)
    1030:	00450513          	addi	a0,a0,4
    1034:	00458593          	addi	a1,a1,4
    1038:	fec5e8e3          	bltu	a1,a2,1028 <init+0x20>
    103c:	81c18513          	addi	a0,gp,-2020 # 1b5c <__bss_start>
    1040:	82018593          	addi	a1,gp,-2016 # 1b60 <_end>
    1044:	00b57863          	bgeu	a0,a1,1054 <init+0x4c>
    1048:	00052023          	sw	zero,0(a0)
    104c:	00450513          	addi	a0,a0,4
    1050:	feb56ce3          	bltu	a0,a1,1048 <init+0x40>
    1054:	00c000ef          	jal	ra,1060 <main>

00001058 <mainDone>:
    1058:	0000006f          	j	1058 <mainDone>

0000105c <_init>:
    105c:	00008067          	ret

Disassembly of section .text:

00001060 <main>:
    1060:	fd010113          	addi	sp,sp,-48
    1064:	f80107b7          	lui	a5,0xf8010
    1068:	02112623          	sw	ra,44(sp)
    106c:	02812423          	sw	s0,40(sp)
    1070:	02912223          	sw	s1,36(sp)
    1074:	03212023          	sw	s2,32(sp)
    1078:	00012c23          	sw	zero,24(sp)
    107c:	00012e23          	sw	zero,28(sp)
    1080:	06b00713          	li	a4,107
    1084:	00e7a423          	sw	a4,8(a5) # f8010008 <__freertos_irq_stack_top+0xf800d4a8>
    1088:	00700713          	li	a4,7
    108c:	00e7a623          	sw	a4,12(a5)
    1090:	ffffa737          	lui	a4,0xffffa
    1094:	000087b7          	lui	a5,0x8
    1098:	55a70713          	addi	a4,a4,1370 # ffffa55a <__freertos_irq_stack_top+0xffff79fa>
    109c:	000096b7          	lui	a3,0x9
    10a0:	00e79023          	sh	a4,0(a5) # 8000 <__freertos_irq_stack_top+0x54a0>
    10a4:	00278793          	addi	a5,a5,2
    10a8:	fed79ce3          	bne	a5,a3,10a0 <main+0x40>
    10ac:	3b0000ef          	jal	ra,145c <invalidate>
    10b0:	0000a737          	lui	a4,0xa
    10b4:	000087b7          	lui	a5,0x8
    10b8:	55a70713          	addi	a4,a4,1370 # a55a <__freertos_irq_stack_top+0x79fa>
    10bc:	000096b7          	lui	a3,0x9
    10c0:	0007d603          	lhu	a2,0(a5) # 8000 <__freertos_irq_stack_top+0x54a0>
    10c4:	00e60663          	beq	a2,a4,10d0 <main+0x70>
    10c8:	00100513          	li	a0,1
    10cc:	5e8000ef          	jal	ra,16b4 <fail>
    10d0:	00278793          	addi	a5,a5,2
    10d4:	fed796e3          	bne	a5,a3,10c0 <main+0x60>
    10d8:	00009637          	lui	a2,0x9
    10dc:	000085b7          	lui	a1,0x8
    10e0:	f8100537          	lui	a0,0xf8100
    10e4:	780000ef          	jal	ra,1864 <engine_set_window>
    10e8:	00050663          	beqz	a0,10f4 <main+0x94>
    10ec:	00200513          	li	a0,2
    10f0:	fddff06f          	j	10cc <main+0x6c>
    10f4:	000047b7          	lui	a5,0x4
    10f8:	000085b7          	lui	a1,0x8
    10fc:	9e778793          	addi	a5,a5,-1561 # 39e7 <__freertos_irq_stack_top+0xe87>
    1100:	01810813          	addi	a6,sp,24
    1104:	06000713          	li	a4,96
    1108:	00700693          	li	a3,7
    110c:	02300613          	li	a2,35
    1110:	01258593          	addi	a1,a1,18 # 8012 <__freertos_irq_stack_top+0x54b2>
    1114:	f8100537          	lui	a0,0xf8100
    1118:	0e9000ef          	jal	ra,1a00 <engine_fill_submit>
    111c:	00000793          	li	a5,0
    1120:	06051263          	bnez	a0,1184 <main+0x124>
    1124:	000095b7          	lui	a1,0x9
    1128:	00006637          	lui	a2,0x6
    112c:	01258593          	addi	a1,a1,18 # 9012 <__freertos_irq_stack_top+0x64b2>
    1130:	20060613          	addi	a2,a2,512 # 6200 <__freertos_irq_stack_top+0x36a0>
    1134:	04000513          	li	a0,64
    1138:	00c786b3          	add	a3,a5,a2
    113c:	00179713          	slli	a4,a5,0x1
    1140:	01069693          	slli	a3,a3,0x10
    1144:	00b70733          	add	a4,a4,a1
    1148:	0106d693          	srli	a3,a3,0x10
    114c:	00d71023          	sh	a3,0(a4)
    1150:	00178793          	addi	a5,a5,1
    1154:	fea792e3          	bne	a5,a0,1138 <main+0xd8>
    1158:	00018437          	lui	s0,0x18
    115c:	00000493          	li	s1,0
    1160:	00100913          	li	s2,1
    1164:	6a040413          	addi	s0,s0,1696 # 186a0 <__freertos_irq_stack_top+0x15b40>
    1168:	01812583          	lw	a1,24(sp)
    116c:	01c10613          	addi	a2,sp,28
    1170:	f8100537          	lui	a0,0xf8100
    1174:	0e1000ef          	jal	ra,1a54 <engine_poll>
    1178:	00055a63          	bgez	a0,118c <main+0x12c>
    117c:	00400513          	li	a0,4
    1180:	f4dff06f          	j	10cc <main+0x6c>
    1184:	00300513          	li	a0,3
    1188:	f45ff06f          	j	10cc <main+0x6c>
    118c:	01250a63          	beq	a0,s2,11a0 <main+0x140>
    1190:	00148493          	addi	s1,s1,1
    1194:	fc849ae3          	bne	s1,s0,1168 <main+0x108>
    1198:	00500513          	li	a0,5
    119c:	f31ff06f          	j	10cc <main+0x6c>
    11a0:	01c12783          	lw	a5,28(sp)
    11a4:	fe079ae3          	bnez	a5,1198 <main+0x138>
    11a8:	2b4000ef          	jal	ra,145c <invalidate>
    11ac:	00009737          	lui	a4,0x9
    11b0:	000066b7          	lui	a3,0x6
    11b4:	00000793          	li	a5,0
    11b8:	01270713          	addi	a4,a4,18 # 9012 <__freertos_irq_stack_top+0x64b2>
    11bc:	20068693          	addi	a3,a3,512 # 6200 <__freertos_irq_stack_top+0x36a0>
    11c0:	04000593          	li	a1,64
    11c4:	00179613          	slli	a2,a5,0x1
    11c8:	00e60633          	add	a2,a2,a4
    11cc:	00065503          	lhu	a0,0(a2)
    11d0:	00d78633          	add	a2,a5,a3
    11d4:	01061613          	slli	a2,a2,0x10
    11d8:	01065613          	srli	a2,a2,0x10
    11dc:	00c50863          	beq	a0,a2,11ec <main+0x18c>
    11e0:	00002537          	lui	a0,0x2
    11e4:	00a78533          	add	a0,a5,a0
    11e8:	ee5ff06f          	j	10cc <main+0x6c>
    11ec:	00178793          	addi	a5,a5,1
    11f0:	fcb79ae3          	bne	a5,a1,11c4 <main+0x164>
    11f4:	000085b7          	lui	a1,0x8
    11f8:	0000a537          	lui	a0,0xa
    11fc:	00000693          	li	a3,0
    1200:	fee00713          	li	a4,-18
    1204:	01258593          	addi	a1,a1,18 # 8012 <__freertos_irq_stack_top+0x54b2>
    1208:	29f00813          	li	a6,671
    120c:	55a50513          	addi	a0,a0,1370 # a55a <__freertos_irq_stack_top+0x79fa>
    1210:	00b70633          	add	a2,a4,a1
    1214:	02e86c63          	bltu	a6,a4,124c <main+0x1ec>
    1218:	06000793          	li	a5,96
    121c:	02f777b3          	remu	a5,a4,a5
    1220:	04500893          	li	a7,69
    1224:	02f8e463          	bltu	a7,a5,124c <main+0x1ec>
    1228:	00065783          	lhu	a5,0(a2)
    122c:	00004637          	lui	a2,0x4
    1230:	9e760613          	addi	a2,a2,-1561 # 39e7 <__freertos_irq_stack_top+0xe87>
    1234:	01079793          	slli	a5,a5,0x10
    1238:	0107d793          	srli	a5,a5,0x10
    123c:	02f60263          	beq	a2,a5,1260 <main+0x200>
    1240:	00001537          	lui	a0,0x1
    1244:	00a68533          	add	a0,a3,a0
    1248:	e85ff06f          	j	10cc <main+0x6c>
    124c:	00065783          	lhu	a5,0(a2)
    1250:	00050613          	mv	a2,a0
    1254:	01079793          	slli	a5,a5,0x10
    1258:	0107d793          	srli	a5,a5,0x10
    125c:	fe1ff06f          	j	123c <main+0x1dc>
    1260:	00168693          	addi	a3,a3,1
    1264:	80068793          	addi	a5,a3,-2048
    1268:	00270713          	addi	a4,a4,2
    126c:	fa0792e3          	bnez	a5,1210 <main+0x1b0>
    1270:	ffffa7b7          	lui	a5,0xffffa
    1274:	0000b437          	lui	s0,0xb
    1278:	55a78793          	addi	a5,a5,1370 # ffffa55a <__freertos_irq_stack_top+0xffff79fa>
    127c:	0000c737          	lui	a4,0xc
    1280:	00f41023          	sh	a5,0(s0) # b000 <__freertos_irq_stack_top+0x84a0>
    1284:	00240413          	addi	s0,s0,2
    1288:	fee41ce3          	bne	s0,a4,1280 <main+0x220>
    128c:	0000a5b7          	lui	a1,0xa
    1290:	00006837          	lui	a6,0x6
    1294:	00000713          	li	a4,0
    1298:	07000893          	li	a7,112
    129c:	00258593          	addi	a1,a1,2 # a002 <__freertos_irq_stack_top+0x74a2>
    12a0:	80080813          	addi	a6,a6,-2048 # 5800 <__freertos_irq_stack_top+0x2ca0>
    12a4:	03000313          	li	t1,48
    12a8:	00c00e13          	li	t3,12
    12ac:	031707b3          	mul	a5,a4,a7
    12b0:	00671513          	slli	a0,a4,0x6
    12b4:	01051513          	slli	a0,a0,0x10
    12b8:	01055513          	srli	a0,a0,0x10
    12bc:	00000613          	li	a2,0
    12c0:	00b787b3          	add	a5,a5,a1
    12c4:	00c506b3          	add	a3,a0,a2
    12c8:	0106c6b3          	xor	a3,a3,a6
    12cc:	01069693          	slli	a3,a3,0x10
    12d0:	0106d693          	srli	a3,a3,0x10
    12d4:	00d79023          	sh	a3,0(a5)
    12d8:	00160613          	addi	a2,a2,1
    12dc:	00278793          	addi	a5,a5,2
    12e0:	fe6612e3          	bne	a2,t1,12c4 <main+0x264>
    12e4:	00170713          	addi	a4,a4,1 # c001 <__freertos_irq_stack_top+0x94a1>
    12e8:	fdc712e3          	bne	a4,t3,12ac <main+0x24c>
    12ec:	170000ef          	jal	ra,145c <invalidate>
    12f0:	0000b5b7          	lui	a1,0xb
    12f4:	0000c637          	lui	a2,0xc
    12f8:	00658593          	addi	a1,a1,6 # b006 <__freertos_irq_stack_top+0x84a6>
    12fc:	f8100537          	lui	a0,0xf8100
    1300:	564000ef          	jal	ra,1864 <engine_set_window>
    1304:	00050663          	beqz	a0,1310 <main+0x2b0>
    1308:	00005537          	lui	a0,0x5
    130c:	dc1ff06f          	j	10cc <main+0x6c>
    1310:	0000a5b7          	lui	a1,0xa
    1314:	0000b637          	lui	a2,0xb
    1318:	00258593          	addi	a1,a1,2 # a002 <__freertos_irq_stack_top+0x74a2>
    131c:	f8100537          	lui	a0,0xf8100
    1320:	584000ef          	jal	ra,18a4 <engine_set_source_window>
    1324:	fe0512e3          	bnez	a0,1308 <main+0x2a8>
    1328:	01810793          	addi	a5,sp,24
    132c:	00f12623          	sw	a5,12(sp)
    1330:	00900793          	li	a5,9
    1334:	00f12223          	sw	a5,4(sp)
    1338:	02300793          	li	a5,35
    133c:	00f12023          	sw	a5,0(sp)
    1340:	000024b7          	lui	s1,0x2
    1344:	000027b7          	lui	a5,0x2
    1348:	b3078793          	addi	a5,a5,-1232 # 1b30 <src.0>
    134c:	00012423          	sw	zero,8(sp)
    1350:	00100893          	li	a7,1
    1354:	00200813          	li	a6,2
    1358:	fff00713          	li	a4,-1
    135c:	ffd00693          	li	a3,-3
    1360:	b4048613          	addi	a2,s1,-1216 # 1b40 <dst.1>
    1364:	00200593          	li	a1,2
    1368:	f8100537          	lui	a0,0xf8100
    136c:	578000ef          	jal	ra,18e4 <engine_rect_submit>
    1370:	0000e7b7          	lui	a5,0xe
    1374:	00050863          	beqz	a0,1384 <main+0x324>
    1378:	00005537          	lui	a0,0x5
    137c:	00150513          	addi	a0,a0,1 # 5001 <__freertos_irq_stack_top+0x24a1>
    1380:	d4dff06f          	j	10cc <main+0x6c>
    1384:	00045703          	lhu	a4,0(s0)
    1388:	00070863          	beqz	a4,1398 <main+0x338>
    138c:	00005537          	lui	a0,0x5
    1390:	00250513          	addi	a0,a0,2 # 5002 <__freertos_irq_stack_top+0x24a2>
    1394:	d39ff06f          	j	10cc <main+0x6c>
    1398:	00240413          	addi	s0,s0,2
    139c:	fef414e3          	bne	s0,a5,1384 <main+0x324>
    13a0:	01812583          	lw	a1,24(sp)
    13a4:	f8100537          	lui	a0,0xf8100
    13a8:	428000ef          	jal	ra,17d0 <wait_for.constprop.0>
    13ac:	0b0000ef          	jal	ra,145c <invalidate>
    13b0:	00000513          	li	a0,0
    13b4:	320000ef          	jal	ra,16d4 <check_copy>
    13b8:	0000b5b7          	lui	a1,0xb
    13bc:	0000c637          	lui	a2,0xc
    13c0:	00658593          	addi	a1,a1,6 # b006 <__freertos_irq_stack_top+0x84a6>
    13c4:	f8100537          	lui	a0,0xf8100
    13c8:	4dc000ef          	jal	ra,18a4 <engine_set_source_window>
    13cc:	00050863          	beqz	a0,13dc <main+0x37c>
    13d0:	00005537          	lui	a0,0x5
    13d4:	00350513          	addi	a0,a0,3 # 5003 <__freertos_irq_stack_top+0x24a3>
    13d8:	cf5ff06f          	j	10cc <main+0x6c>
    13dc:	01810793          	addi	a5,sp,24
    13e0:	00f12623          	sw	a5,12(sp)
    13e4:	00800793          	li	a5,8
    13e8:	00f12223          	sw	a5,4(sp)
    13ec:	02000793          	li	a5,32
    13f0:	00f12023          	sw	a5,0(sp)
    13f4:	00012423          	sw	zero,8(sp)
    13f8:	00000893          	li	a7,0
    13fc:	00000813          	li	a6,0
    1400:	b4048793          	addi	a5,s1,-1216
    1404:	00100713          	li	a4,1
    1408:	00300693          	li	a3,3
    140c:	b4048613          	addi	a2,s1,-1216
    1410:	00200593          	li	a1,2
    1414:	f8100537          	lui	a0,0xf8100
    1418:	4cc000ef          	jal	ra,18e4 <engine_rect_submit>
    141c:	00050863          	beqz	a0,142c <main+0x3cc>
    1420:	00005537          	lui	a0,0x5
    1424:	00450513          	addi	a0,a0,4 # 5004 <__freertos_irq_stack_top+0x24a4>
    1428:	ca5ff06f          	j	10cc <main+0x6c>
    142c:	01812583          	lw	a1,24(sp)
    1430:	f8100537          	lui	a0,0xf8100
    1434:	39c000ef          	jal	ra,17d0 <wait_for.constprop.0>
    1438:	024000ef          	jal	ra,145c <invalidate>
    143c:	00100513          	li	a0,1
    1440:	294000ef          	jal	ra,16d4 <check_copy>
    1444:	01812583          	lw	a1,24(sp)
    1448:	00002537          	lui	a0,0x2
    144c:	b1450513          	addi	a0,a0,-1260 # 1b14 <_data+0x90>
    1450:	038000ef          	jal	ra,1488 <bsp_printf>
    1454:	00000013          	nop
    1458:	ffdff06f          	j	1454 <main+0x3f4>

0000145c <invalidate>:
    145c:	0ff0000f          	fence
    1460:	0000500f          	.word	0x0000500f
    1464:	0ff0000f          	fence
    1468:	00008067          	ret

0000146c <_putchar>:
    146c:	f8010737          	lui	a4,0xf8010
    1470:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf800d4a4>
    1474:	0107d793          	srli	a5,a5,0x10
    1478:	0ff7f793          	zext.b	a5,a5
    147c:	fe078ae3          	beqz	a5,1470 <_putchar+0x4>
    1480:	00a72023          	sw	a0,0(a4)
    1484:	00008067          	ret

00001488 <bsp_printf>:
    1488:	f8010113          	addi	sp,sp,-128
    148c:	06f12a23          	sw	a5,116(sp)
    1490:	06410793          	addi	a5,sp,100
    1494:	05212823          	sw	s2,80(sp)
    1498:	05312623          	sw	s3,76(sp)
    149c:	05412423          	sw	s4,72(sp)
    14a0:	05512223          	sw	s5,68(sp)
    14a4:	05612023          	sw	s6,64(sp)
    14a8:	03712e23          	sw	s7,60(sp)
    14ac:	04112e23          	sw	ra,92(sp)
    14b0:	04812c23          	sw	s0,88(sp)
    14b4:	04912a23          	sw	s1,84(sp)
    14b8:	03812c23          	sw	s8,56(sp)
    14bc:	03912a23          	sw	s9,52(sp)
    14c0:	00050993          	mv	s3,a0
    14c4:	06b12223          	sw	a1,100(sp)
    14c8:	06c12423          	sw	a2,104(sp)
    14cc:	06d12623          	sw	a3,108(sp)
    14d0:	06e12823          	sw	a4,112(sp)
    14d4:	07012c23          	sw	a6,120(sp)
    14d8:	07112e23          	sw	a7,124(sp)
    14dc:	00f12623          	sw	a5,12(sp)
    14e0:	00000913          	li	s2,0
    14e4:	06600a13          	li	s4,102
    14e8:	07300a93          	li	s5,115
    14ec:	07800b13          	li	s6,120
    14f0:	06300b93          	li	s7,99
    14f4:	012987b3          	add	a5,s3,s2
    14f8:	0007c503          	lbu	a0,0(a5) # e000 <__freertos_irq_stack_top+0xb4a0>
    14fc:	02051c63          	bnez	a0,1534 <bsp_printf+0xac>
    1500:	05c12083          	lw	ra,92(sp)
    1504:	05812403          	lw	s0,88(sp)
    1508:	05412483          	lw	s1,84(sp)
    150c:	05012903          	lw	s2,80(sp)
    1510:	04c12983          	lw	s3,76(sp)
    1514:	04812a03          	lw	s4,72(sp)
    1518:	04412a83          	lw	s5,68(sp)
    151c:	04012b03          	lw	s6,64(sp)
    1520:	03c12b83          	lw	s7,60(sp)
    1524:	03812c03          	lw	s8,56(sp)
    1528:	03412c83          	lw	s9,52(sp)
    152c:	08010113          	addi	sp,sp,128
    1530:	00008067          	ret
    1534:	02500793          	li	a5,37
    1538:	0cf51463          	bne	a0,a5,1600 <bsp_printf+0x178>
    153c:	06400713          	li	a4,100
    1540:	05800693          	li	a3,88
    1544:	00190913          	addi	s2,s2,1
    1548:	012987b3          	add	a5,s3,s2
    154c:	0007c783          	lbu	a5,0(a5)
    1550:	0c078863          	beqz	a5,1620 <bsp_printf+0x198>
    1554:	15478a63          	beq	a5,s4,16a8 <bsp_printf+0x220>
    1558:	04fa6863          	bltu	s4,a5,15a8 <bsp_printf+0x120>
    155c:	09778a63          	beq	a5,s7,15f0 <bsp_printf+0x168>
    1560:	0ce78a63          	beq	a5,a4,1634 <bsp_printf+0x1ac>
    1564:	fed790e3          	bne	a5,a3,1544 <bsp_printf+0xbc>
    1568:	00c12783          	lw	a5,12(sp)
    156c:	000024b7          	lui	s1,0x2
    1570:	01c00413          	li	s0,28
    1574:	0007ac83          	lw	s9,0(a5)
    1578:	00478713          	addi	a4,a5,4
    157c:	00e12623          	sw	a4,12(sp)
    1580:	ad048493          	addi	s1,s1,-1328 # 1ad0 <_data+0x4c>
    1584:	ffc00c13          	li	s8,-4
    1588:	008cd7b3          	srl	a5,s9,s0
    158c:	00f7f793          	andi	a5,a5,15
    1590:	00f487b3          	add	a5,s1,a5
    1594:	0007c503          	lbu	a0,0(a5)
    1598:	ffc40413          	addi	s0,s0,-4
    159c:	ed1ff0ef          	jal	ra,146c <_putchar>
    15a0:	ff8414e3          	bne	s0,s8,1588 <bsp_printf+0x100>
    15a4:	07c0006f          	j	1620 <bsp_printf+0x198>
    15a8:	07578063          	beq	a5,s5,1608 <bsp_printf+0x180>
    15ac:	f9679ce3          	bne	a5,s6,1544 <bsp_printf+0xbc>
    15b0:	00c12783          	lw	a5,12(sp)
    15b4:	000024b7          	lui	s1,0x2
    15b8:	01c00413          	li	s0,28
    15bc:	0007ac83          	lw	s9,0(a5)
    15c0:	00478713          	addi	a4,a5,4
    15c4:	00e12623          	sw	a4,12(sp)
    15c8:	ae448493          	addi	s1,s1,-1308 # 1ae4 <_data+0x60>
    15cc:	ffc00c13          	li	s8,-4
    15d0:	008cd7b3          	srl	a5,s9,s0
    15d4:	00f7f793          	andi	a5,a5,15
    15d8:	00f487b3          	add	a5,s1,a5
    15dc:	0007c503          	lbu	a0,0(a5)
    15e0:	ffc40413          	addi	s0,s0,-4
    15e4:	e89ff0ef          	jal	ra,146c <_putchar>
    15e8:	ff8414e3          	bne	s0,s8,15d0 <bsp_printf+0x148>
    15ec:	0340006f          	j	1620 <bsp_printf+0x198>
    15f0:	00c12783          	lw	a5,12(sp)
    15f4:	0007c503          	lbu	a0,0(a5)
    15f8:	00478713          	addi	a4,a5,4
    15fc:	00e12623          	sw	a4,12(sp)
    1600:	e6dff0ef          	jal	ra,146c <_putchar>
    1604:	01c0006f          	j	1620 <bsp_printf+0x198>
    1608:	00c12783          	lw	a5,12(sp)
    160c:	0007a403          	lw	s0,0(a5)
    1610:	00478713          	addi	a4,a5,4
    1614:	00e12623          	sw	a4,12(sp)
    1618:	00044503          	lbu	a0,0(s0)
    161c:	00051663          	bnez	a0,1628 <bsp_printf+0x1a0>
    1620:	00190913          	addi	s2,s2,1
    1624:	ed1ff06f          	j	14f4 <bsp_printf+0x6c>
    1628:	00140413          	addi	s0,s0,1
    162c:	e41ff0ef          	jal	ra,146c <_putchar>
    1630:	fe9ff06f          	j	1618 <bsp_printf+0x190>
    1634:	00c12783          	lw	a5,12(sp)
    1638:	0007a483          	lw	s1,0(a5)
    163c:	00478713          	addi	a4,a5,4
    1640:	00e12623          	sw	a4,12(sp)
    1644:	0004d863          	bgez	s1,1654 <bsp_printf+0x1cc>
    1648:	02d00513          	li	a0,45
    164c:	e21ff0ef          	jal	ra,146c <_putchar>
    1650:	409004b3          	neg	s1,s1
    1654:	01010413          	addi	s0,sp,16
    1658:	00040c13          	mv	s8,s0
    165c:	00a00713          	li	a4,10
    1660:	00049e63          	bnez	s1,167c <bsp_printf+0x1f4>
    1664:	01840c63          	beq	s0,s8,167c <bsp_printf+0x1f4>
    1668:	fff44503          	lbu	a0,-1(s0)
    166c:	fff40413          	addi	s0,s0,-1
    1670:	dfdff0ef          	jal	ra,146c <_putchar>
    1674:	ff841ae3          	bne	s0,s8,1668 <bsp_printf+0x1e0>
    1678:	fa9ff06f          	j	1620 <bsp_printf+0x198>
    167c:	02e4e7b3          	rem	a5,s1,a4
    1680:	00140413          	addi	s0,s0,1
    1684:	03078793          	addi	a5,a5,48
    1688:	02e4c4b3          	div	s1,s1,a4
    168c:	fef40fa3          	sb	a5,-1(s0)
    1690:	fd1ff06f          	j	1660 <bsp_printf+0x1d8>
    1694:	00140413          	addi	s0,s0,1
    1698:	dd5ff0ef          	jal	ra,146c <_putchar>
    169c:	00044503          	lbu	a0,0(s0)
    16a0:	fe051ae3          	bnez	a0,1694 <bsp_printf+0x20c>
    16a4:	f7dff06f          	j	1620 <bsp_printf+0x198>
    16a8:	00002437          	lui	s0,0x2
    16ac:	a8440413          	addi	s0,s0,-1404 # 1a84 <_data>
    16b0:	fedff06f          	j	169c <bsp_printf+0x214>

000016b4 <fail>:
    16b4:	00050593          	mv	a1,a0
    16b8:	00002537          	lui	a0,0x2
    16bc:	ff010113          	addi	sp,sp,-16
    16c0:	af850513          	addi	a0,a0,-1288 # 1af8 <_data+0x74>
    16c4:	00112623          	sw	ra,12(sp)
    16c8:	dc1ff0ef          	jal	ra,1488 <bsp_printf>
    16cc:	00000013          	nop
    16d0:	ffdff06f          	j	16cc <fail+0x18>

000016d4 <check_copy>:
    16d4:	0000a837          	lui	a6,0xa
    16d8:	0000b8b7          	lui	a7,0xb
    16dc:	ffa00693          	li	a3,-6
    16e0:	00000593          	li	a1,0
    16e4:	00500e13          	li	t3,5
    16e8:	07800313          	li	t1,120
    16ec:	05f00e93          	li	t4,95
    16f0:	55a80813          	addi	a6,a6,1370 # a55a <__freertos_irq_stack_top+0x79fa>
    16f4:	59f00f13          	li	t5,1439
    16f8:	00688893          	addi	a7,a7,6 # b006 <__freertos_irq_stack_top+0x84a6>
    16fc:	00159793          	slli	a5,a1,0x1
    1700:	08fe7863          	bgeu	t3,a5,1790 <check_copy+0xbc>
    1704:	0266ffb3          	remu	t6,a3,t1
    1708:	00080793          	mv	a5,a6
    170c:	05feee63          	bltu	t4,t6,1768 <check_copy+0x94>
    1710:	04df6c63          	bltu	t5,a3,1768 <check_copy+0x94>
    1714:	0266d733          	divu	a4,a3,t1
    1718:	001fd613          	srli	a2,t6,0x1
    171c:	08050063          	beqz	a0,179c <check_copy+0xc8>
    1720:	ffaf8f93          	addi	t6,t6,-6
    1724:	03f00793          	li	a5,63
    1728:	07f7ea63          	bltu	a5,t6,179c <check_copy+0xc8>
    172c:	07700793          	li	a5,119
    1730:	04d7fc63          	bgeu	a5,a3,1788 <check_copy+0xb4>
    1734:	0000a7b7          	lui	a5,0xa
    1738:	43700f93          	li	t6,1079
    173c:	55a78793          	addi	a5,a5,1370 # a55a <__freertos_irq_stack_top+0x79fa>
    1740:	02dfe463          	bltu	t6,a3,1768 <check_copy+0x94>
    1744:	00170713          	addi	a4,a4,1
    1748:	00671713          	slli	a4,a4,0x6
    174c:	00260613          	addi	a2,a2,2 # c002 <__freertos_irq_stack_top+0x94a2>
    1750:	000067b7          	lui	a5,0x6
    1754:	80078793          	addi	a5,a5,-2048 # 5800 <__freertos_irq_stack_top+0x2ca0>
    1758:	00c70733          	add	a4,a4,a2
    175c:	00f74733          	xor	a4,a4,a5
    1760:	01071793          	slli	a5,a4,0x10
    1764:	0107d793          	srli	a5,a5,0x10
    1768:	01168733          	add	a4,a3,a7
    176c:	00075703          	lhu	a4,0(a4)
    1770:	04f70663          	beq	a4,a5,17bc <check_copy+0xe8>
    1774:	00004537          	lui	a0,0x4
    1778:	ff010113          	addi	sp,sp,-16
    177c:	00a58533          	add	a0,a1,a0
    1780:	00112623          	sw	ra,12(sp)
    1784:	f31ff0ef          	jal	ra,16b4 <fail>
    1788:	01f00793          	li	a5,31
    178c:	02c7f063          	bgeu	a5,a2,17ac <check_copy+0xd8>
    1790:	0000a7b7          	lui	a5,0xa
    1794:	55a78793          	addi	a5,a5,1370 # a55a <__freertos_irq_stack_top+0x79fa>
    1798:	fd1ff06f          	j	1768 <check_copy+0x94>
    179c:	01f00793          	li	a5,31
    17a0:	fec7e8e3          	bltu	a5,a2,1790 <check_copy+0xbc>
    17a4:	3bf00793          	li	a5,959
    17a8:	fed7e4e3          	bltu	a5,a3,1790 <check_copy+0xbc>
    17ac:	00270713          	addi	a4,a4,2
    17b0:	00671713          	slli	a4,a4,0x6
    17b4:	00560613          	addi	a2,a2,5
    17b8:	f99ff06f          	j	1750 <check_copy+0x7c>
    17bc:	00158593          	addi	a1,a1,1
    17c0:	80058793          	addi	a5,a1,-2048
    17c4:	00268693          	addi	a3,a3,2
    17c8:	f2079ae3          	bnez	a5,16fc <check_copy+0x28>
    17cc:	00008067          	ret

000017d0 <wait_for.constprop.0>:
    17d0:	fd010113          	addi	sp,sp,-48
    17d4:	02812423          	sw	s0,40(sp)
    17d8:	00018437          	lui	s0,0x18
    17dc:	02912223          	sw	s1,36(sp)
    17e0:	03212023          	sw	s2,32(sp)
    17e4:	01312e23          	sw	s3,28(sp)
    17e8:	02112623          	sw	ra,44(sp)
    17ec:	00050493          	mv	s1,a0
    17f0:	00058913          	mv	s2,a1
    17f4:	6a040413          	addi	s0,s0,1696 # 186a0 <__freertos_irq_stack_top+0x15b40>
    17f8:	00100993          	li	s3,1
    17fc:	00c10613          	addi	a2,sp,12
    1800:	00090593          	mv	a1,s2
    1804:	00048513          	mv	a0,s1
    1808:	24c000ef          	jal	ra,1a54 <engine_poll>
    180c:	00055663          	bgez	a0,1818 <wait_for.constprop.0+0x48>
    1810:	00003537          	lui	a0,0x3
    1814:	ea1ff0ef          	jal	ra,16b4 <fail>
    1818:	01351e63          	bne	a0,s3,1834 <wait_for.constprop.0+0x64>
    181c:	00c12503          	lw	a0,12(sp)
    1820:	02050463          	beqz	a0,1848 <wait_for.constprop.0+0x78>
    1824:	000037b7          	lui	a5,0x3
    1828:	10078793          	addi	a5,a5,256 # 3100 <__freertos_irq_stack_top+0x5a0>
    182c:	00f50533          	add	a0,a0,a5
    1830:	fe5ff06f          	j	1814 <wait_for.constprop.0+0x44>
    1834:	fff40413          	addi	s0,s0,-1
    1838:	fc0412e3          	bnez	s0,17fc <wait_for.constprop.0+0x2c>
    183c:	00003537          	lui	a0,0x3
    1840:	20050513          	addi	a0,a0,512 # 3200 <__freertos_irq_stack_top+0x6a0>
    1844:	fd1ff06f          	j	1814 <wait_for.constprop.0+0x44>
    1848:	02c12083          	lw	ra,44(sp)
    184c:	02812403          	lw	s0,40(sp)
    1850:	02412483          	lw	s1,36(sp)
    1854:	02012903          	lw	s2,32(sp)
    1858:	01c12983          	lw	s3,28(sp)
    185c:	03010113          	addi	sp,sp,48
    1860:	00008067          	ret

00001864 <engine_set_window>:
    1864:	00050793          	mv	a5,a0
    1868:	02c5fa63          	bgeu	a1,a2,189c <engine_set_window+0x38>
    186c:	10000737          	lui	a4,0x10000
    1870:	ffe00513          	li	a0,-2
    1874:	02c76663          	bltu	a4,a2,18a0 <engine_set_window+0x3c>
    1878:	00c7a703          	lw	a4,12(a5)
    187c:	fff00513          	li	a0,-1
    1880:	00177713          	andi	a4,a4,1
    1884:	00071e63          	bnez	a4,18a0 <engine_set_window+0x3c>
    1888:	04b7a023          	sw	a1,64(a5)
    188c:	04c7a223          	sw	a2,68(a5)
    1890:	0ff0000f          	fence
    1894:	00000513          	li	a0,0
    1898:	00008067          	ret
    189c:	ffe00513          	li	a0,-2
    18a0:	00008067          	ret

000018a4 <engine_set_source_window>:
    18a4:	00050793          	mv	a5,a0
    18a8:	02c5fa63          	bgeu	a1,a2,18dc <engine_set_source_window+0x38>
    18ac:	10000737          	lui	a4,0x10000
    18b0:	ffe00513          	li	a0,-2
    18b4:	02c76663          	bltu	a4,a2,18e0 <engine_set_source_window+0x3c>
    18b8:	00c7a703          	lw	a4,12(a5)
    18bc:	fff00513          	li	a0,-1
    18c0:	00177713          	andi	a4,a4,1
    18c4:	00071e63          	bnez	a4,18e0 <engine_set_source_window+0x3c>
    18c8:	04b7a423          	sw	a1,72(a5)
    18cc:	04c7a623          	sw	a2,76(a5)
    18d0:	0ff0000f          	fence
    18d4:	00000513          	li	a0,0
    18d8:	00008067          	ret
    18dc:	ffe00513          	li	a0,-2
    18e0:	00008067          	ret

000018e4 <engine_rect_submit>:
    18e4:	00c12f03          	lw	t5,12(sp)
    18e8:	00050313          	mv	t1,a0
    18ec:	ffe00513          	li	a0,-2
    18f0:	100f0663          	beqz	t5,19fc <engine_rect_submit+0x118>
    18f4:	10060463          	beqz	a2,19fc <engine_rect_submit+0x118>
    18f8:	fff58e13          	addi	t3,a1,-1
    18fc:	00100e93          	li	t4,1
    1900:	0fceee63          	bltu	t4,t3,19fc <engine_rect_submit+0x118>
    1904:	00200513          	li	a0,2
    1908:	00100e13          	li	t3,1
    190c:	00a59863          	bne	a1,a0,191c <engine_rect_submit+0x38>
    1910:	ffe00513          	li	a0,-2
    1914:	0e078463          	beqz	a5,19fc <engine_rect_submit+0x118>
    1918:	00200e13          	li	t3,2
    191c:	00032f83          	lw	t6,0(t1)
    1920:	32474eb7          	lui	t4,0x32474
    1924:	345e8e93          	addi	t4,t4,837 # 32474345 <__freertos_irq_stack_top+0x324717e5>
    1928:	ffd00513          	li	a0,-3
    192c:	0ddf9863          	bne	t6,t4,19fc <engine_rect_submit+0x118>
    1930:	00432f83          	lw	t6,4(t1)
    1934:	00020eb7          	lui	t4,0x20
    1938:	0ddf9263          	bne	t6,t4,19fc <engine_rect_submit+0x118>
    193c:	00832e83          	lw	t4,8(t1)
    1940:	010e6e13          	ori	t3,t3,16
    1944:	01de7eb3          	and	t4,t3,t4
    1948:	0bde1a63          	bne	t3,t4,19fc <engine_rect_submit+0x118>
    194c:	00c32e03          	lw	t3,12(t1)
    1950:	fff00513          	li	a0,-1
    1954:	001e7e13          	andi	t3,t3,1
    1958:	0a0e1263          	bnez	t3,19fc <engine_rect_submit+0x118>
    195c:	00b32823          	sw	a1,16(t1)
    1960:	06079e63          	bnez	a5,19dc <engine_rect_submit+0xf8>
    1964:	00032a23          	sw	zero,20(t1)
    1968:	02032223          	sw	zero,36(t1)
    196c:	04032c23          	sw	zero,88(t1)
    1970:	05c32e23          	sw	t3,92(t1)
    1974:	07032423          	sw	a6,104(t1)
    1978:	07132623          	sw	a7,108(t1)
    197c:	00062783          	lw	a5,0(a2)
    1980:	00f32c23          	sw	a5,24(t1)
    1984:	00c62783          	lw	a5,12(a2)
    1988:	02f32423          	sw	a5,40(t1)
    198c:	00462783          	lw	a5,4(a2)
    1990:	04f32823          	sw	a5,80(t1)
    1994:	00862783          	lw	a5,8(a2)
    1998:	04f32a23          	sw	a5,84(t1)
    199c:	00012783          	lw	a5,0(sp)
    19a0:	06d32023          	sw	a3,96(t1)
    19a4:	06e32223          	sw	a4,100(t1)
    19a8:	00f32e23          	sw	a5,28(t1)
    19ac:	00412783          	lw	a5,4(sp)
    19b0:	02f32023          	sw	a5,32(t1)
    19b4:	00815783          	lhu	a5,8(sp)
    19b8:	02f32623          	sw	a5,44(t1)
    19bc:	0ff0000f          	fence
    19c0:	00100793          	li	a5,1
    19c4:	02f32823          	sw	a5,48(t1)
    19c8:	0ff0000f          	fence
    19cc:	03432783          	lw	a5,52(t1)
    19d0:	00000513          	li	a0,0
    19d4:	00ff2023          	sw	a5,0(t5)
    19d8:	00008067          	ret
    19dc:	0007a583          	lw	a1,0(a5)
    19e0:	00b32a23          	sw	a1,20(t1)
    19e4:	00c7a583          	lw	a1,12(a5)
    19e8:	02b32223          	sw	a1,36(t1)
    19ec:	0047a583          	lw	a1,4(a5)
    19f0:	04b32c23          	sw	a1,88(t1)
    19f4:	0087ae03          	lw	t3,8(a5)
    19f8:	f79ff06f          	j	1970 <engine_rect_submit+0x8c>
    19fc:	00008067          	ret

00001a00 <engine_fill_submit>:
    1a00:	fd010113          	addi	sp,sp,-48
    1a04:	00b12823          	sw	a1,16(sp)
    1a08:	00c12a23          	sw	a2,20(sp)
    1a0c:	00d12c23          	sw	a3,24(sp)
    1a10:	00e12e23          	sw	a4,28(sp)
    1a14:	01012623          	sw	a6,12(sp)
    1a18:	00f12423          	sw	a5,8(sp)
    1a1c:	00d12223          	sw	a3,4(sp)
    1a20:	00c12023          	sw	a2,0(sp)
    1a24:	00000893          	li	a7,0
    1a28:	01010613          	addi	a2,sp,16
    1a2c:	00000813          	li	a6,0
    1a30:	00000793          	li	a5,0
    1a34:	00000713          	li	a4,0
    1a38:	00000693          	li	a3,0
    1a3c:	00100593          	li	a1,1
    1a40:	02112623          	sw	ra,44(sp)
    1a44:	ea1ff0ef          	jal	ra,18e4 <engine_rect_submit>
    1a48:	02c12083          	lw	ra,44(sp)
    1a4c:	03010113          	addi	sp,sp,48
    1a50:	00008067          	ret

00001a54 <engine_poll>:
    1a54:	00050793          	mv	a5,a0
    1a58:	02060263          	beqz	a2,1a7c <engine_poll+0x28>
    1a5c:	03852703          	lw	a4,56(a0)
    1a60:	00000513          	li	a0,0
    1a64:	00e59e63          	bne	a1,a4,1a80 <engine_poll+0x2c>
    1a68:	0ff0000f          	fence
    1a6c:	03c7a783          	lw	a5,60(a5)
    1a70:	00100513          	li	a0,1
    1a74:	00f62023          	sw	a5,0(a2)
    1a78:	00008067          	ret
    1a7c:	ffe00513          	li	a0,-2
    1a80:	00008067          	ret
