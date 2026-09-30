
C:\Users\jinch\OneDrive\Competition\FPGA\Engine\build\platform_software\soc_fill_smoke\soc_fill_smoke.elf:     file format elf32-littleriscv


Disassembly of section .init:

00001000 <_start>:
    1000:	00001197          	auipc	gp,0x1
    1004:	e8818193          	addi	gp,gp,-376 # 1e88 <__global_pointer$>

00001008 <init>:
    1008:	00001117          	auipc	sp,0x1
    100c:	6a810113          	addi	sp,sp,1704 # 26b0 <__freertos_irq_stack_top>
    1010:	00000517          	auipc	a0,0x0
    1014:	5dc50513          	addi	a0,a0,1500 # 15ec <_data>
    1018:	00000597          	auipc	a1,0x0
    101c:	5d458593          	addi	a1,a1,1492 # 15ec <_data>
    1020:	81c18613          	addi	a2,gp,-2020 # 16a4 <__bss_start>
    1024:	00c5fc63          	bgeu	a1,a2,103c <init+0x34>
    1028:	00052283          	lw	t0,0(a0)
    102c:	0055a023          	sw	t0,0(a1)
    1030:	00450513          	addi	a0,a0,4
    1034:	00458593          	addi	a1,a1,4
    1038:	fec5e8e3          	bltu	a1,a2,1028 <init+0x20>
    103c:	81c18513          	addi	a0,gp,-2020 # 16a4 <__bss_start>
    1040:	82018593          	addi	a1,gp,-2016 # 16a8 <_end>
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
    1084:	00e7a423          	sw	a4,8(a5) # f8010008 <__freertos_irq_stack_top+0xf800d958>
    1088:	00700713          	li	a4,7
    108c:	00e7a623          	sw	a4,12(a5)
    1090:	ffffa737          	lui	a4,0xffffa
    1094:	000087b7          	lui	a5,0x8
    1098:	55a70713          	addi	a4,a4,1370 # ffffa55a <__freertos_irq_stack_top+0xffff7eaa>
    109c:	000096b7          	lui	a3,0x9
    10a0:	00e79023          	sh	a4,0(a5) # 8000 <__freertos_irq_stack_top+0x5950>
    10a4:	00278793          	addi	a5,a5,2
    10a8:	fed79ce3          	bne	a5,a3,10a0 <main+0x40>
    10ac:	0ff0000f          	fence
    10b0:	0000500f          	.word	0x0000500f
    10b4:	0ff0000f          	fence
    10b8:	0000a737          	lui	a4,0xa
    10bc:	000087b7          	lui	a5,0x8
    10c0:	55a70713          	addi	a4,a4,1370 # a55a <__freertos_irq_stack_top+0x7eaa>
    10c4:	000096b7          	lui	a3,0x9
    10c8:	0007d603          	lhu	a2,0(a5) # 8000 <__freertos_irq_stack_top+0x5950>
    10cc:	00e60663          	beq	a2,a4,10d8 <main+0x78>
    10d0:	00100513          	li	a0,1
    10d4:	408000ef          	jal	ra,14dc <fail>
    10d8:	00278793          	addi	a5,a5,2
    10dc:	fed796e3          	bne	a5,a3,10c8 <main+0x68>
    10e0:	00009637          	lui	a2,0x9
    10e4:	000085b7          	lui	a1,0x8
    10e8:	f8100537          	lui	a0,0xf8100
    10ec:	410000ef          	jal	ra,14fc <engine_set_window>
    10f0:	00050663          	beqz	a0,10fc <main+0x9c>
    10f4:	00200513          	li	a0,2
    10f8:	fddff06f          	j	10d4 <main+0x74>
    10fc:	000047b7          	lui	a5,0x4
    1100:	000085b7          	lui	a1,0x8
    1104:	9e778793          	addi	a5,a5,-1561 # 39e7 <__freertos_irq_stack_top+0x1337>
    1108:	00810813          	addi	a6,sp,8
    110c:	06000713          	li	a4,96
    1110:	00700693          	li	a3,7
    1114:	02300613          	li	a2,35
    1118:	01258593          	addi	a1,a1,18 # 8012 <__freertos_irq_stack_top+0x5962>
    111c:	f8100537          	lui	a0,0xf8100
    1120:	41c000ef          	jal	ra,153c <engine_fill_submit>
    1124:	00000793          	li	a5,0
    1128:	06051263          	bnez	a0,118c <main+0x12c>
    112c:	000095b7          	lui	a1,0x9
    1130:	00006637          	lui	a2,0x6
    1134:	01258593          	addi	a1,a1,18 # 9012 <__freertos_irq_stack_top+0x6962>
    1138:	20060613          	addi	a2,a2,512 # 6200 <__freertos_irq_stack_top+0x3b50>
    113c:	04000513          	li	a0,64
    1140:	00c786b3          	add	a3,a5,a2
    1144:	00179713          	slli	a4,a5,0x1
    1148:	01069693          	slli	a3,a3,0x10
    114c:	00b70733          	add	a4,a4,a1
    1150:	0106d693          	srli	a3,a3,0x10
    1154:	00d71023          	sh	a3,0(a4)
    1158:	00178793          	addi	a5,a5,1
    115c:	fea792e3          	bne	a5,a0,1140 <main+0xe0>
    1160:	00018437          	lui	s0,0x18
    1164:	00000493          	li	s1,0
    1168:	00100913          	li	s2,1
    116c:	6a040413          	addi	s0,s0,1696 # 186a0 <__freertos_irq_stack_top+0x15ff0>
    1170:	00812583          	lw	a1,8(sp)
    1174:	00c10613          	addi	a2,sp,12
    1178:	f8100537          	lui	a0,0xf8100
    117c:	440000ef          	jal	ra,15bc <engine_poll>
    1180:	00055a63          	bgez	a0,1194 <main+0x134>
    1184:	00400513          	li	a0,4
    1188:	f4dff06f          	j	10d4 <main+0x74>
    118c:	00300513          	li	a0,3
    1190:	f45ff06f          	j	10d4 <main+0x74>
    1194:	01250a63          	beq	a0,s2,11a8 <main+0x148>
    1198:	00148493          	addi	s1,s1,1
    119c:	fc849ae3          	bne	s1,s0,1170 <main+0x110>
    11a0:	00500513          	li	a0,5
    11a4:	f31ff06f          	j	10d4 <main+0x74>
    11a8:	00c12703          	lw	a4,12(sp)
    11ac:	fe071ae3          	bnez	a4,11a0 <main+0x140>
    11b0:	0ff0000f          	fence
    11b4:	0000500f          	.word	0x0000500f
    11b8:	0ff0000f          	fence
    11bc:	000096b7          	lui	a3,0x9
    11c0:	00006637          	lui	a2,0x6
    11c4:	00000793          	li	a5,0
    11c8:	01268693          	addi	a3,a3,18 # 9012 <__freertos_irq_stack_top+0x6962>
    11cc:	20060613          	addi	a2,a2,512 # 6200 <__freertos_irq_stack_top+0x3b50>
    11d0:	04000513          	li	a0,64
    11d4:	00179593          	slli	a1,a5,0x1
    11d8:	00d585b3          	add	a1,a1,a3
    11dc:	0005d803          	lhu	a6,0(a1)
    11e0:	00c785b3          	add	a1,a5,a2
    11e4:	01059593          	slli	a1,a1,0x10
    11e8:	0105d593          	srli	a1,a1,0x10
    11ec:	00b80863          	beq	a6,a1,11fc <main+0x19c>
    11f0:	00002537          	lui	a0,0x2
    11f4:	00a78533          	add	a0,a5,a0
    11f8:	eddff06f          	j	10d4 <main+0x74>
    11fc:	00178793          	addi	a5,a5,1
    1200:	fca79ae3          	bne	a5,a0,11d4 <main+0x174>
    1204:	000085b7          	lui	a1,0x8
    1208:	0000a537          	lui	a0,0xa
    120c:	fee00693          	li	a3,-18
    1210:	01258593          	addi	a1,a1,18 # 8012 <__freertos_irq_stack_top+0x5962>
    1214:	29f00813          	li	a6,671
    1218:	55a50513          	addi	a0,a0,1370 # a55a <__freertos_irq_stack_top+0x7eaa>
    121c:	00b68633          	add	a2,a3,a1
    1220:	02d86c63          	bltu	a6,a3,1258 <main+0x1f8>
    1224:	06000793          	li	a5,96
    1228:	02f6f7b3          	remu	a5,a3,a5
    122c:	04500893          	li	a7,69
    1230:	02f8e463          	bltu	a7,a5,1258 <main+0x1f8>
    1234:	00065783          	lhu	a5,0(a2)
    1238:	00004637          	lui	a2,0x4
    123c:	9e760613          	addi	a2,a2,-1561 # 39e7 <__freertos_irq_stack_top+0x1337>
    1240:	01079793          	slli	a5,a5,0x10
    1244:	0107d793          	srli	a5,a5,0x10
    1248:	02f60263          	beq	a2,a5,126c <main+0x20c>
    124c:	00001537          	lui	a0,0x1
    1250:	00a70533          	add	a0,a4,a0
    1254:	e81ff06f          	j	10d4 <main+0x74>
    1258:	00065783          	lhu	a5,0(a2)
    125c:	00050613          	mv	a2,a0
    1260:	01079793          	slli	a5,a5,0x10
    1264:	0107d793          	srli	a5,a5,0x10
    1268:	fe1ff06f          	j	1248 <main+0x1e8>
    126c:	00170713          	addi	a4,a4,1
    1270:	80070793          	addi	a5,a4,-2048
    1274:	00268693          	addi	a3,a3,2
    1278:	fa0792e3          	bnez	a5,121c <main+0x1bc>
    127c:	00812583          	lw	a1,8(sp)
    1280:	00001537          	lui	a0,0x1
    1284:	67850513          	addi	a0,a0,1656 # 1678 <_data+0x8c>
    1288:	028000ef          	jal	ra,12b0 <bsp_printf>
    128c:	00000013          	nop
    1290:	ffdff06f          	j	128c <main+0x22c>

00001294 <_putchar>:
    1294:	f8010737          	lui	a4,0xf8010
    1298:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf800d954>
    129c:	0107d793          	srli	a5,a5,0x10
    12a0:	0ff7f793          	zext.b	a5,a5
    12a4:	fe078ae3          	beqz	a5,1298 <_putchar+0x4>
    12a8:	00a72023          	sw	a0,0(a4)
    12ac:	00008067          	ret

000012b0 <bsp_printf>:
    12b0:	f8010113          	addi	sp,sp,-128
    12b4:	06f12a23          	sw	a5,116(sp)
    12b8:	06410793          	addi	a5,sp,100
    12bc:	05212823          	sw	s2,80(sp)
    12c0:	05312623          	sw	s3,76(sp)
    12c4:	05412423          	sw	s4,72(sp)
    12c8:	05512223          	sw	s5,68(sp)
    12cc:	05612023          	sw	s6,64(sp)
    12d0:	03712e23          	sw	s7,60(sp)
    12d4:	04112e23          	sw	ra,92(sp)
    12d8:	04812c23          	sw	s0,88(sp)
    12dc:	04912a23          	sw	s1,84(sp)
    12e0:	03812c23          	sw	s8,56(sp)
    12e4:	03912a23          	sw	s9,52(sp)
    12e8:	00050993          	mv	s3,a0
    12ec:	06b12223          	sw	a1,100(sp)
    12f0:	06c12423          	sw	a2,104(sp)
    12f4:	06d12623          	sw	a3,108(sp)
    12f8:	06e12823          	sw	a4,112(sp)
    12fc:	07012c23          	sw	a6,120(sp)
    1300:	07112e23          	sw	a7,124(sp)
    1304:	00f12623          	sw	a5,12(sp)
    1308:	00000913          	li	s2,0
    130c:	06600a13          	li	s4,102
    1310:	07300a93          	li	s5,115
    1314:	07800b13          	li	s6,120
    1318:	06300b93          	li	s7,99
    131c:	012987b3          	add	a5,s3,s2
    1320:	0007c503          	lbu	a0,0(a5)
    1324:	02051c63          	bnez	a0,135c <bsp_printf+0xac>
    1328:	05c12083          	lw	ra,92(sp)
    132c:	05812403          	lw	s0,88(sp)
    1330:	05412483          	lw	s1,84(sp)
    1334:	05012903          	lw	s2,80(sp)
    1338:	04c12983          	lw	s3,76(sp)
    133c:	04812a03          	lw	s4,72(sp)
    1340:	04412a83          	lw	s5,68(sp)
    1344:	04012b03          	lw	s6,64(sp)
    1348:	03c12b83          	lw	s7,60(sp)
    134c:	03812c03          	lw	s8,56(sp)
    1350:	03412c83          	lw	s9,52(sp)
    1354:	08010113          	addi	sp,sp,128
    1358:	00008067          	ret
    135c:	02500793          	li	a5,37
    1360:	0cf51463          	bne	a0,a5,1428 <bsp_printf+0x178>
    1364:	06400713          	li	a4,100
    1368:	05800693          	li	a3,88
    136c:	00190913          	addi	s2,s2,1
    1370:	012987b3          	add	a5,s3,s2
    1374:	0007c783          	lbu	a5,0(a5)
    1378:	0c078863          	beqz	a5,1448 <bsp_printf+0x198>
    137c:	15478a63          	beq	a5,s4,14d0 <bsp_printf+0x220>
    1380:	04fa6863          	bltu	s4,a5,13d0 <bsp_printf+0x120>
    1384:	09778a63          	beq	a5,s7,1418 <bsp_printf+0x168>
    1388:	0ce78a63          	beq	a5,a4,145c <bsp_printf+0x1ac>
    138c:	fed790e3          	bne	a5,a3,136c <bsp_printf+0xbc>
    1390:	00c12783          	lw	a5,12(sp)
    1394:	000014b7          	lui	s1,0x1
    1398:	01c00413          	li	s0,28
    139c:	0007ac83          	lw	s9,0(a5)
    13a0:	00478713          	addi	a4,a5,4
    13a4:	00e12623          	sw	a4,12(sp)
    13a8:	63848493          	addi	s1,s1,1592 # 1638 <_data+0x4c>
    13ac:	ffc00c13          	li	s8,-4
    13b0:	008cd7b3          	srl	a5,s9,s0
    13b4:	00f7f793          	andi	a5,a5,15
    13b8:	00f487b3          	add	a5,s1,a5
    13bc:	0007c503          	lbu	a0,0(a5)
    13c0:	ffc40413          	addi	s0,s0,-4
    13c4:	ed1ff0ef          	jal	ra,1294 <_putchar>
    13c8:	ff8414e3          	bne	s0,s8,13b0 <bsp_printf+0x100>
    13cc:	07c0006f          	j	1448 <bsp_printf+0x198>
    13d0:	07578063          	beq	a5,s5,1430 <bsp_printf+0x180>
    13d4:	f9679ce3          	bne	a5,s6,136c <bsp_printf+0xbc>
    13d8:	00c12783          	lw	a5,12(sp)
    13dc:	000014b7          	lui	s1,0x1
    13e0:	01c00413          	li	s0,28
    13e4:	0007ac83          	lw	s9,0(a5)
    13e8:	00478713          	addi	a4,a5,4
    13ec:	00e12623          	sw	a4,12(sp)
    13f0:	64c48493          	addi	s1,s1,1612 # 164c <_data+0x60>
    13f4:	ffc00c13          	li	s8,-4
    13f8:	008cd7b3          	srl	a5,s9,s0
    13fc:	00f7f793          	andi	a5,a5,15
    1400:	00f487b3          	add	a5,s1,a5
    1404:	0007c503          	lbu	a0,0(a5)
    1408:	ffc40413          	addi	s0,s0,-4
    140c:	e89ff0ef          	jal	ra,1294 <_putchar>
    1410:	ff8414e3          	bne	s0,s8,13f8 <bsp_printf+0x148>
    1414:	0340006f          	j	1448 <bsp_printf+0x198>
    1418:	00c12783          	lw	a5,12(sp)
    141c:	0007c503          	lbu	a0,0(a5)
    1420:	00478713          	addi	a4,a5,4
    1424:	00e12623          	sw	a4,12(sp)
    1428:	e6dff0ef          	jal	ra,1294 <_putchar>
    142c:	01c0006f          	j	1448 <bsp_printf+0x198>
    1430:	00c12783          	lw	a5,12(sp)
    1434:	0007a403          	lw	s0,0(a5)
    1438:	00478713          	addi	a4,a5,4
    143c:	00e12623          	sw	a4,12(sp)
    1440:	00044503          	lbu	a0,0(s0)
    1444:	00051663          	bnez	a0,1450 <bsp_printf+0x1a0>
    1448:	00190913          	addi	s2,s2,1
    144c:	ed1ff06f          	j	131c <bsp_printf+0x6c>
    1450:	00140413          	addi	s0,s0,1
    1454:	e41ff0ef          	jal	ra,1294 <_putchar>
    1458:	fe9ff06f          	j	1440 <bsp_printf+0x190>
    145c:	00c12783          	lw	a5,12(sp)
    1460:	0007a483          	lw	s1,0(a5)
    1464:	00478713          	addi	a4,a5,4
    1468:	00e12623          	sw	a4,12(sp)
    146c:	0004d863          	bgez	s1,147c <bsp_printf+0x1cc>
    1470:	02d00513          	li	a0,45
    1474:	e21ff0ef          	jal	ra,1294 <_putchar>
    1478:	409004b3          	neg	s1,s1
    147c:	01010413          	addi	s0,sp,16
    1480:	00040c13          	mv	s8,s0
    1484:	00a00713          	li	a4,10
    1488:	00049e63          	bnez	s1,14a4 <bsp_printf+0x1f4>
    148c:	01840c63          	beq	s0,s8,14a4 <bsp_printf+0x1f4>
    1490:	fff44503          	lbu	a0,-1(s0)
    1494:	fff40413          	addi	s0,s0,-1
    1498:	dfdff0ef          	jal	ra,1294 <_putchar>
    149c:	ff841ae3          	bne	s0,s8,1490 <bsp_printf+0x1e0>
    14a0:	fa9ff06f          	j	1448 <bsp_printf+0x198>
    14a4:	02e4e7b3          	rem	a5,s1,a4
    14a8:	00140413          	addi	s0,s0,1
    14ac:	03078793          	addi	a5,a5,48
    14b0:	02e4c4b3          	div	s1,s1,a4
    14b4:	fef40fa3          	sb	a5,-1(s0)
    14b8:	fd1ff06f          	j	1488 <bsp_printf+0x1d8>
    14bc:	00140413          	addi	s0,s0,1
    14c0:	dd5ff0ef          	jal	ra,1294 <_putchar>
    14c4:	00044503          	lbu	a0,0(s0)
    14c8:	fe051ae3          	bnez	a0,14bc <bsp_printf+0x20c>
    14cc:	f7dff06f          	j	1448 <bsp_printf+0x198>
    14d0:	00001437          	lui	s0,0x1
    14d4:	5ec40413          	addi	s0,s0,1516 # 15ec <_data>
    14d8:	fedff06f          	j	14c4 <bsp_printf+0x214>

000014dc <fail>:
    14dc:	00050593          	mv	a1,a0
    14e0:	00001537          	lui	a0,0x1
    14e4:	ff010113          	addi	sp,sp,-16
    14e8:	66050513          	addi	a0,a0,1632 # 1660 <_data+0x74>
    14ec:	00112623          	sw	ra,12(sp)
    14f0:	dc1ff0ef          	jal	ra,12b0 <bsp_printf>
    14f4:	00000013          	nop
    14f8:	ffdff06f          	j	14f4 <fail+0x18>

000014fc <engine_set_window>:
    14fc:	00050793          	mv	a5,a0
    1500:	02c5fa63          	bgeu	a1,a2,1534 <engine_set_window+0x38>
    1504:	10000737          	lui	a4,0x10000
    1508:	ffe00513          	li	a0,-2
    150c:	02c76663          	bltu	a4,a2,1538 <engine_set_window+0x3c>
    1510:	00c7a703          	lw	a4,12(a5)
    1514:	fff00513          	li	a0,-1
    1518:	00177713          	andi	a4,a4,1
    151c:	00071e63          	bnez	a4,1538 <engine_set_window+0x3c>
    1520:	04b7a023          	sw	a1,64(a5)
    1524:	04c7a223          	sw	a2,68(a5)
    1528:	0ff0000f          	fence
    152c:	00000513          	li	a0,0
    1530:	00008067          	ret
    1534:	ffe00513          	li	a0,-2
    1538:	00008067          	ret

0000153c <engine_fill_submit>:
    153c:	00050893          	mv	a7,a0
    1540:	06080a63          	beqz	a6,15b4 <engine_fill_submit+0x78>
    1544:	00052e03          	lw	t3,0(a0)
    1548:	32474337          	lui	t1,0x32474
    154c:	34530313          	addi	t1,t1,837 # 32474345 <__freertos_irq_stack_top+0x32471c95>
    1550:	ffd00513          	li	a0,-3
    1554:	066e1263          	bne	t3,t1,15b8 <engine_fill_submit+0x7c>
    1558:	0088a303          	lw	t1,8(a7)
    155c:	00137313          	andi	t1,t1,1
    1560:	04030c63          	beqz	t1,15b8 <engine_fill_submit+0x7c>
    1564:	00c8a303          	lw	t1,12(a7)
    1568:	fff00513          	li	a0,-1
    156c:	00137313          	andi	t1,t1,1
    1570:	04031463          	bnez	t1,15b8 <engine_fill_submit+0x7c>
    1574:	00100513          	li	a0,1
    1578:	00a8a823          	sw	a0,16(a7)
    157c:	0008aa23          	sw	zero,20(a7)
    1580:	0208a223          	sw	zero,36(a7)
    1584:	00b8ac23          	sw	a1,24(a7)
    1588:	00c8ae23          	sw	a2,28(a7)
    158c:	02d8a023          	sw	a3,32(a7)
    1590:	02e8a423          	sw	a4,40(a7)
    1594:	02f8a623          	sw	a5,44(a7)
    1598:	0ff0000f          	fence
    159c:	02a8a823          	sw	a0,48(a7)
    15a0:	0ff0000f          	fence
    15a4:	0348a783          	lw	a5,52(a7)
    15a8:	00000513          	li	a0,0
    15ac:	00f82023          	sw	a5,0(a6)
    15b0:	00008067          	ret
    15b4:	ffe00513          	li	a0,-2
    15b8:	00008067          	ret

000015bc <engine_poll>:
    15bc:	00050793          	mv	a5,a0
    15c0:	02060263          	beqz	a2,15e4 <engine_poll+0x28>
    15c4:	03852703          	lw	a4,56(a0)
    15c8:	00000513          	li	a0,0
    15cc:	00e59e63          	bne	a1,a4,15e8 <engine_poll+0x2c>
    15d0:	0ff0000f          	fence
    15d4:	03c7a783          	lw	a5,60(a5)
    15d8:	00100513          	li	a0,1
    15dc:	00f62023          	sw	a5,0(a2)
    15e0:	00008067          	ret
    15e4:	ffe00513          	li	a0,-2
    15e8:	00008067          	ret
