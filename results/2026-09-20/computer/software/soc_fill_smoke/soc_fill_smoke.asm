
C:\Users\jinch\OneDrive\Competition\FPGA\Engine\build\platform_software\soc_fill_smoke\soc_fill_smoke.elf:     file format elf32-littleriscv


Disassembly of section .init:

00001000 <_start>:
    1000:	00001197          	auipc	gp,0x1
    1004:	e0818193          	addi	gp,gp,-504 # 1e08 <__global_pointer$>

00001008 <init>:
    1008:	00001117          	auipc	sp,0x1
    100c:	62810113          	addi	sp,sp,1576 # 2630 <__freertos_irq_stack_top>
    1010:	00000517          	auipc	a0,0x0
    1014:	55c50513          	addi	a0,a0,1372 # 156c <_data>
    1018:	00000597          	auipc	a1,0x0
    101c:	55458593          	addi	a1,a1,1364 # 156c <_data>
    1020:	81c18613          	addi	a2,gp,-2020 # 1624 <__bss_start>
    1024:	00c5fc63          	bgeu	a1,a2,103c <init+0x34>
    1028:	00052283          	lw	t0,0(a0)
    102c:	0055a023          	sw	t0,0(a1)
    1030:	00450513          	addi	a0,a0,4
    1034:	00458593          	addi	a1,a1,4
    1038:	fec5e8e3          	bltu	a1,a2,1028 <init+0x20>
    103c:	81c18513          	addi	a0,gp,-2020 # 1624 <__bss_start>
    1040:	82018593          	addi	a1,gp,-2016 # 1628 <_end>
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
    1060:	fe010113          	addi	sp,sp,-32
    1064:	f80107b7          	lui	a5,0xf8010
    1068:	00112e23          	sw	ra,28(sp)
    106c:	00812c23          	sw	s0,24(sp)
    1070:	00912a23          	sw	s1,20(sp)
    1074:	01212823          	sw	s2,16(sp)
    1078:	00012423          	sw	zero,8(sp)
    107c:	00012623          	sw	zero,12(sp)
    1080:	06b00713          	li	a4,107
    1084:	00e7a423          	sw	a4,8(a5) # f8010008 <__freertos_irq_stack_top+0xf800d9d8>
    1088:	00700713          	li	a4,7
    108c:	00e7a623          	sw	a4,12(a5)
    1090:	ffffa737          	lui	a4,0xffffa
    1094:	000087b7          	lui	a5,0x8
    1098:	55a70713          	addi	a4,a4,1370 # ffffa55a <__freertos_irq_stack_top+0xffff7f2a>
    109c:	000096b7          	lui	a3,0x9
    10a0:	00e79023          	sh	a4,0(a5) # 8000 <__freertos_irq_stack_top+0x59d0>
    10a4:	00278793          	addi	a5,a5,2
    10a8:	fed79ce3          	bne	a5,a3,10a0 <main+0x40>
    10ac:	0ff0000f          	fence
    10b0:	0000500f          	.word	0x0000500f
    10b4:	0ff0000f          	fence
    10b8:	0000a737          	lui	a4,0xa
    10bc:	000087b7          	lui	a5,0x8
    10c0:	55a70713          	addi	a4,a4,1370 # a55a <__freertos_irq_stack_top+0x7f2a>
    10c4:	000096b7          	lui	a3,0x9
    10c8:	0007d603          	lhu	a2,0(a5) # 8000 <__freertos_irq_stack_top+0x59d0>
    10cc:	00e60663          	beq	a2,a4,10d8 <main+0x78>
    10d0:	00100513          	li	a0,1
    10d4:	388000ef          	jal	ra,145c <fail>
    10d8:	00278793          	addi	a5,a5,2
    10dc:	fed796e3          	bne	a5,a3,10c8 <main+0x68>
    10e0:	00009637          	lui	a2,0x9
    10e4:	000085b7          	lui	a1,0x8
    10e8:	f8100537          	lui	a0,0xf8100
    10ec:	390000ef          	jal	ra,147c <engine_set_window>
    10f0:	00050663          	beqz	a0,10fc <main+0x9c>
    10f4:	00200513          	li	a0,2
    10f8:	fddff06f          	j	10d4 <main+0x74>
    10fc:	000047b7          	lui	a5,0x4
    1100:	000085b7          	lui	a1,0x8
    1104:	00810813          	addi	a6,sp,8
    1108:	9e778793          	addi	a5,a5,-1561 # 39e7 <__freertos_irq_stack_top+0x13b7>
    110c:	06000713          	li	a4,96
    1110:	00700693          	li	a3,7
    1114:	02300613          	li	a2,35
    1118:	01258593          	addi	a1,a1,18 # 8012 <__freertos_irq_stack_top+0x59e2>
    111c:	f8100537          	lui	a0,0xf8100
    1120:	39c000ef          	jal	ra,14bc <engine_fill_submit>
    1124:	00000493          	li	s1,0
    1128:	02051663          	bnez	a0,1154 <main+0xf4>
    112c:	00018437          	lui	s0,0x18
    1130:	00100913          	li	s2,1
    1134:	6a040413          	addi	s0,s0,1696 # 186a0 <__freertos_irq_stack_top+0x16070>
    1138:	00812583          	lw	a1,8(sp)
    113c:	00c10613          	addi	a2,sp,12
    1140:	f8100537          	lui	a0,0xf8100
    1144:	3f8000ef          	jal	ra,153c <engine_poll>
    1148:	00055a63          	bgez	a0,115c <main+0xfc>
    114c:	00400513          	li	a0,4
    1150:	f85ff06f          	j	10d4 <main+0x74>
    1154:	00300513          	li	a0,3
    1158:	f7dff06f          	j	10d4 <main+0x74>
    115c:	01250a63          	beq	a0,s2,1170 <main+0x110>
    1160:	00148493          	addi	s1,s1,1
    1164:	fc849ae3          	bne	s1,s0,1138 <main+0xd8>
    1168:	00500513          	li	a0,5
    116c:	f69ff06f          	j	10d4 <main+0x74>
    1170:	00c12703          	lw	a4,12(sp)
    1174:	fe071ae3          	bnez	a4,1168 <main+0x108>
    1178:	0ff0000f          	fence
    117c:	0000500f          	.word	0x0000500f
    1180:	0ff0000f          	fence
    1184:	000085b7          	lui	a1,0x8
    1188:	0000a537          	lui	a0,0xa
    118c:	fee00693          	li	a3,-18
    1190:	01258593          	addi	a1,a1,18 # 8012 <__freertos_irq_stack_top+0x59e2>
    1194:	29f00813          	li	a6,671
    1198:	55a50513          	addi	a0,a0,1370 # a55a <__freertos_irq_stack_top+0x7f2a>
    119c:	00b68633          	add	a2,a3,a1
    11a0:	02d86c63          	bltu	a6,a3,11d8 <main+0x178>
    11a4:	06000793          	li	a5,96
    11a8:	02f6f7b3          	remu	a5,a3,a5
    11ac:	04500893          	li	a7,69
    11b0:	02f8e463          	bltu	a7,a5,11d8 <main+0x178>
    11b4:	00065783          	lhu	a5,0(a2) # 9000 <__freertos_irq_stack_top+0x69d0>
    11b8:	00004637          	lui	a2,0x4
    11bc:	9e760613          	addi	a2,a2,-1561 # 39e7 <__freertos_irq_stack_top+0x13b7>
    11c0:	01079793          	slli	a5,a5,0x10
    11c4:	0107d793          	srli	a5,a5,0x10
    11c8:	02f60263          	beq	a2,a5,11ec <main+0x18c>
    11cc:	00001537          	lui	a0,0x1
    11d0:	00a70533          	add	a0,a4,a0
    11d4:	f01ff06f          	j	10d4 <main+0x74>
    11d8:	00065783          	lhu	a5,0(a2)
    11dc:	00050613          	mv	a2,a0
    11e0:	01079793          	slli	a5,a5,0x10
    11e4:	0107d793          	srli	a5,a5,0x10
    11e8:	fe1ff06f          	j	11c8 <main+0x168>
    11ec:	00170713          	addi	a4,a4,1
    11f0:	80070793          	addi	a5,a4,-2048
    11f4:	00268693          	addi	a3,a3,2 # 9002 <__freertos_irq_stack_top+0x69d2>
    11f8:	fa0792e3          	bnez	a5,119c <main+0x13c>
    11fc:	00812583          	lw	a1,8(sp)
    1200:	00001537          	lui	a0,0x1
    1204:	5f850513          	addi	a0,a0,1528 # 15f8 <_data+0x8c>
    1208:	028000ef          	jal	ra,1230 <bsp_printf>
    120c:	00000013          	nop
    1210:	ffdff06f          	j	120c <main+0x1ac>

00001214 <_putchar>:
    1214:	f8010737          	lui	a4,0xf8010
    1218:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf800d9d4>
    121c:	0107d793          	srli	a5,a5,0x10
    1220:	0ff7f793          	zext.b	a5,a5
    1224:	fe078ae3          	beqz	a5,1218 <_putchar+0x4>
    1228:	00a72023          	sw	a0,0(a4)
    122c:	00008067          	ret

00001230 <bsp_printf>:
    1230:	f8010113          	addi	sp,sp,-128
    1234:	06f12a23          	sw	a5,116(sp)
    1238:	06410793          	addi	a5,sp,100
    123c:	05212823          	sw	s2,80(sp)
    1240:	05312623          	sw	s3,76(sp)
    1244:	05412423          	sw	s4,72(sp)
    1248:	05512223          	sw	s5,68(sp)
    124c:	05612023          	sw	s6,64(sp)
    1250:	03712e23          	sw	s7,60(sp)
    1254:	04112e23          	sw	ra,92(sp)
    1258:	04812c23          	sw	s0,88(sp)
    125c:	04912a23          	sw	s1,84(sp)
    1260:	03812c23          	sw	s8,56(sp)
    1264:	03912a23          	sw	s9,52(sp)
    1268:	00050993          	mv	s3,a0
    126c:	06b12223          	sw	a1,100(sp)
    1270:	06c12423          	sw	a2,104(sp)
    1274:	06d12623          	sw	a3,108(sp)
    1278:	06e12823          	sw	a4,112(sp)
    127c:	07012c23          	sw	a6,120(sp)
    1280:	07112e23          	sw	a7,124(sp)
    1284:	00f12623          	sw	a5,12(sp)
    1288:	00000913          	li	s2,0
    128c:	06600a13          	li	s4,102
    1290:	07300a93          	li	s5,115
    1294:	07800b13          	li	s6,120
    1298:	06300b93          	li	s7,99
    129c:	012987b3          	add	a5,s3,s2
    12a0:	0007c503          	lbu	a0,0(a5)
    12a4:	02051c63          	bnez	a0,12dc <bsp_printf+0xac>
    12a8:	05c12083          	lw	ra,92(sp)
    12ac:	05812403          	lw	s0,88(sp)
    12b0:	05412483          	lw	s1,84(sp)
    12b4:	05012903          	lw	s2,80(sp)
    12b8:	04c12983          	lw	s3,76(sp)
    12bc:	04812a03          	lw	s4,72(sp)
    12c0:	04412a83          	lw	s5,68(sp)
    12c4:	04012b03          	lw	s6,64(sp)
    12c8:	03c12b83          	lw	s7,60(sp)
    12cc:	03812c03          	lw	s8,56(sp)
    12d0:	03412c83          	lw	s9,52(sp)
    12d4:	08010113          	addi	sp,sp,128
    12d8:	00008067          	ret
    12dc:	02500793          	li	a5,37
    12e0:	0cf51463          	bne	a0,a5,13a8 <bsp_printf+0x178>
    12e4:	06400713          	li	a4,100
    12e8:	05800693          	li	a3,88
    12ec:	00190913          	addi	s2,s2,1
    12f0:	012987b3          	add	a5,s3,s2
    12f4:	0007c783          	lbu	a5,0(a5)
    12f8:	0c078863          	beqz	a5,13c8 <bsp_printf+0x198>
    12fc:	15478a63          	beq	a5,s4,1450 <bsp_printf+0x220>
    1300:	04fa6863          	bltu	s4,a5,1350 <bsp_printf+0x120>
    1304:	09778a63          	beq	a5,s7,1398 <bsp_printf+0x168>
    1308:	0ce78a63          	beq	a5,a4,13dc <bsp_printf+0x1ac>
    130c:	fed790e3          	bne	a5,a3,12ec <bsp_printf+0xbc>
    1310:	00c12783          	lw	a5,12(sp)
    1314:	000014b7          	lui	s1,0x1
    1318:	01c00413          	li	s0,28
    131c:	0007ac83          	lw	s9,0(a5)
    1320:	00478713          	addi	a4,a5,4
    1324:	00e12623          	sw	a4,12(sp)
    1328:	5b848493          	addi	s1,s1,1464 # 15b8 <_data+0x4c>
    132c:	ffc00c13          	li	s8,-4
    1330:	008cd7b3          	srl	a5,s9,s0
    1334:	00f7f793          	andi	a5,a5,15
    1338:	00f487b3          	add	a5,s1,a5
    133c:	0007c503          	lbu	a0,0(a5)
    1340:	ffc40413          	addi	s0,s0,-4
    1344:	ed1ff0ef          	jal	ra,1214 <_putchar>
    1348:	ff8414e3          	bne	s0,s8,1330 <bsp_printf+0x100>
    134c:	07c0006f          	j	13c8 <bsp_printf+0x198>
    1350:	07578063          	beq	a5,s5,13b0 <bsp_printf+0x180>
    1354:	f9679ce3          	bne	a5,s6,12ec <bsp_printf+0xbc>
    1358:	00c12783          	lw	a5,12(sp)
    135c:	000014b7          	lui	s1,0x1
    1360:	01c00413          	li	s0,28
    1364:	0007ac83          	lw	s9,0(a5)
    1368:	00478713          	addi	a4,a5,4
    136c:	00e12623          	sw	a4,12(sp)
    1370:	5cc48493          	addi	s1,s1,1484 # 15cc <_data+0x60>
    1374:	ffc00c13          	li	s8,-4
    1378:	008cd7b3          	srl	a5,s9,s0
    137c:	00f7f793          	andi	a5,a5,15
    1380:	00f487b3          	add	a5,s1,a5
    1384:	0007c503          	lbu	a0,0(a5)
    1388:	ffc40413          	addi	s0,s0,-4
    138c:	e89ff0ef          	jal	ra,1214 <_putchar>
    1390:	ff8414e3          	bne	s0,s8,1378 <bsp_printf+0x148>
    1394:	0340006f          	j	13c8 <bsp_printf+0x198>
    1398:	00c12783          	lw	a5,12(sp)
    139c:	0007c503          	lbu	a0,0(a5)
    13a0:	00478713          	addi	a4,a5,4
    13a4:	00e12623          	sw	a4,12(sp)
    13a8:	e6dff0ef          	jal	ra,1214 <_putchar>
    13ac:	01c0006f          	j	13c8 <bsp_printf+0x198>
    13b0:	00c12783          	lw	a5,12(sp)
    13b4:	0007a403          	lw	s0,0(a5)
    13b8:	00478713          	addi	a4,a5,4
    13bc:	00e12623          	sw	a4,12(sp)
    13c0:	00044503          	lbu	a0,0(s0)
    13c4:	00051663          	bnez	a0,13d0 <bsp_printf+0x1a0>
    13c8:	00190913          	addi	s2,s2,1
    13cc:	ed1ff06f          	j	129c <bsp_printf+0x6c>
    13d0:	00140413          	addi	s0,s0,1
    13d4:	e41ff0ef          	jal	ra,1214 <_putchar>
    13d8:	fe9ff06f          	j	13c0 <bsp_printf+0x190>
    13dc:	00c12783          	lw	a5,12(sp)
    13e0:	0007a483          	lw	s1,0(a5)
    13e4:	00478713          	addi	a4,a5,4
    13e8:	00e12623          	sw	a4,12(sp)
    13ec:	0004d863          	bgez	s1,13fc <bsp_printf+0x1cc>
    13f0:	02d00513          	li	a0,45
    13f4:	e21ff0ef          	jal	ra,1214 <_putchar>
    13f8:	409004b3          	neg	s1,s1
    13fc:	01010413          	addi	s0,sp,16
    1400:	00040c13          	mv	s8,s0
    1404:	00a00713          	li	a4,10
    1408:	00049e63          	bnez	s1,1424 <bsp_printf+0x1f4>
    140c:	01840c63          	beq	s0,s8,1424 <bsp_printf+0x1f4>
    1410:	fff44503          	lbu	a0,-1(s0)
    1414:	fff40413          	addi	s0,s0,-1
    1418:	dfdff0ef          	jal	ra,1214 <_putchar>
    141c:	ff841ae3          	bne	s0,s8,1410 <bsp_printf+0x1e0>
    1420:	fa9ff06f          	j	13c8 <bsp_printf+0x198>
    1424:	02e4e7b3          	rem	a5,s1,a4
    1428:	00140413          	addi	s0,s0,1
    142c:	03078793          	addi	a5,a5,48
    1430:	02e4c4b3          	div	s1,s1,a4
    1434:	fef40fa3          	sb	a5,-1(s0)
    1438:	fd1ff06f          	j	1408 <bsp_printf+0x1d8>
    143c:	00140413          	addi	s0,s0,1
    1440:	dd5ff0ef          	jal	ra,1214 <_putchar>
    1444:	00044503          	lbu	a0,0(s0)
    1448:	fe051ae3          	bnez	a0,143c <bsp_printf+0x20c>
    144c:	f7dff06f          	j	13c8 <bsp_printf+0x198>
    1450:	00001437          	lui	s0,0x1
    1454:	56c40413          	addi	s0,s0,1388 # 156c <_data>
    1458:	fedff06f          	j	1444 <bsp_printf+0x214>

0000145c <fail>:
    145c:	00050593          	mv	a1,a0
    1460:	00001537          	lui	a0,0x1
    1464:	ff010113          	addi	sp,sp,-16
    1468:	5e050513          	addi	a0,a0,1504 # 15e0 <_data+0x74>
    146c:	00112623          	sw	ra,12(sp)
    1470:	dc1ff0ef          	jal	ra,1230 <bsp_printf>
    1474:	00000013          	nop
    1478:	ffdff06f          	j	1474 <fail+0x18>

0000147c <engine_set_window>:
    147c:	00050793          	mv	a5,a0
    1480:	02c5fa63          	bgeu	a1,a2,14b4 <engine_set_window+0x38>
    1484:	10000737          	lui	a4,0x10000
    1488:	ffe00513          	li	a0,-2
    148c:	02c76663          	bltu	a4,a2,14b8 <engine_set_window+0x3c>
    1490:	00c7a703          	lw	a4,12(a5)
    1494:	fff00513          	li	a0,-1
    1498:	00177713          	andi	a4,a4,1
    149c:	00071e63          	bnez	a4,14b8 <engine_set_window+0x3c>
    14a0:	04b7a023          	sw	a1,64(a5)
    14a4:	04c7a223          	sw	a2,68(a5)
    14a8:	0ff0000f          	fence
    14ac:	00000513          	li	a0,0
    14b0:	00008067          	ret
    14b4:	ffe00513          	li	a0,-2
    14b8:	00008067          	ret

000014bc <engine_fill_submit>:
    14bc:	00050893          	mv	a7,a0
    14c0:	06080a63          	beqz	a6,1534 <engine_fill_submit+0x78>
    14c4:	00052e03          	lw	t3,0(a0)
    14c8:	32474337          	lui	t1,0x32474
    14cc:	34530313          	addi	t1,t1,837 # 32474345 <__freertos_irq_stack_top+0x32471d15>
    14d0:	ffd00513          	li	a0,-3
    14d4:	066e1263          	bne	t3,t1,1538 <engine_fill_submit+0x7c>
    14d8:	0088a303          	lw	t1,8(a7)
    14dc:	00137313          	andi	t1,t1,1
    14e0:	04030c63          	beqz	t1,1538 <engine_fill_submit+0x7c>
    14e4:	00c8a303          	lw	t1,12(a7)
    14e8:	fff00513          	li	a0,-1
    14ec:	00137313          	andi	t1,t1,1
    14f0:	04031463          	bnez	t1,1538 <engine_fill_submit+0x7c>
    14f4:	00100513          	li	a0,1
    14f8:	00a8a823          	sw	a0,16(a7)
    14fc:	0008aa23          	sw	zero,20(a7)
    1500:	0208a223          	sw	zero,36(a7)
    1504:	00b8ac23          	sw	a1,24(a7)
    1508:	00c8ae23          	sw	a2,28(a7)
    150c:	02d8a023          	sw	a3,32(a7)
    1510:	02e8a423          	sw	a4,40(a7)
    1514:	02f8a623          	sw	a5,44(a7)
    1518:	0ff0000f          	fence
    151c:	02a8a823          	sw	a0,48(a7)
    1520:	0ff0000f          	fence
    1524:	0348a783          	lw	a5,52(a7)
    1528:	00000513          	li	a0,0
    152c:	00f82023          	sw	a5,0(a6)
    1530:	00008067          	ret
    1534:	ffe00513          	li	a0,-2
    1538:	00008067          	ret

0000153c <engine_poll>:
    153c:	00050793          	mv	a5,a0
    1540:	02060263          	beqz	a2,1564 <engine_poll+0x28>
    1544:	03852703          	lw	a4,56(a0)
    1548:	00000513          	li	a0,0
    154c:	00e59e63          	bne	a1,a4,1568 <engine_poll+0x2c>
    1550:	0ff0000f          	fence
    1554:	03c7a783          	lw	a5,60(a5)
    1558:	00100513          	li	a0,1
    155c:	00f62023          	sw	a5,0(a2)
    1560:	00008067          	ret
    1564:	ffe00513          	li	a0,-2
    1568:	00008067          	ret
