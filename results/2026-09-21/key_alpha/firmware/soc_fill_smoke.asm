
C:\Users\jinch\OneDrive\Competition\FPGA\Engine\build\platform_software\soc_fill_smoke\soc_fill_smoke.elf:     file format elf32-littleriscv


Disassembly of section .init:

00001000 <_start>:
    1000:	00001197          	auipc	gp,0x1
    1004:	64018193          	addi	gp,gp,1600 # 2640 <__global_pointer$>

00001008 <init>:
    1008:	00002117          	auipc	sp,0x2
    100c:	e5810113          	addi	sp,sp,-424 # 2e60 <__freertos_irq_stack_top>
    1010:	00001517          	auipc	a0,0x1
    1014:	d4450513          	addi	a0,a0,-700 # 1d54 <_data>
    1018:	00001597          	auipc	a1,0x1
    101c:	d3c58593          	addi	a1,a1,-708 # 1d54 <_data>
    1020:	81c18613          	addi	a2,gp,-2020 # 1e5c <__bss_start>
    1024:	00c5fc63          	bgeu	a1,a2,103c <init+0x34>
    1028:	00052283          	lw	t0,0(a0)
    102c:	0055a023          	sw	t0,0(a1)
    1030:	00450513          	addi	a0,a0,4
    1034:	00458593          	addi	a1,a1,4
    1038:	fec5e8e3          	bltu	a1,a2,1028 <init+0x20>
    103c:	81c18513          	addi	a0,gp,-2020 # 1e5c <__bss_start>
    1040:	82018593          	addi	a1,gp,-2016 # 1e60 <_end>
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
    1060:	fb010113          	addi	sp,sp,-80
    1064:	f80107b7          	lui	a5,0xf8010
    1068:	04112623          	sw	ra,76(sp)
    106c:	04812423          	sw	s0,72(sp)
    1070:	04912223          	sw	s1,68(sp)
    1074:	05212023          	sw	s2,64(sp)
    1078:	03312e23          	sw	s3,60(sp)
    107c:	02012423          	sw	zero,40(sp)
    1080:	02012623          	sw	zero,44(sp)
    1084:	06b00713          	li	a4,107
    1088:	00e7a423          	sw	a4,8(a5) # f8010008 <__freertos_irq_stack_top+0xf800d1a8>
    108c:	00700713          	li	a4,7
    1090:	00e7a623          	sw	a4,12(a5)
    1094:	ffffa737          	lui	a4,0xffffa
    1098:	000087b7          	lui	a5,0x8
    109c:	55a70713          	addi	a4,a4,1370 # ffffa55a <__freertos_irq_stack_top+0xffff76fa>
    10a0:	000096b7          	lui	a3,0x9
    10a4:	00e79023          	sh	a4,0(a5) # 8000 <__freertos_irq_stack_top+0x51a0>
    10a8:	00278793          	addi	a5,a5,2
    10ac:	fed79ce3          	bne	a5,a3,10a4 <main+0x44>
    10b0:	588000ef          	jal	ra,1638 <invalidate>
    10b4:	0000a737          	lui	a4,0xa
    10b8:	000087b7          	lui	a5,0x8
    10bc:	55a70713          	addi	a4,a4,1370 # a55a <__freertos_irq_stack_top+0x76fa>
    10c0:	000096b7          	lui	a3,0x9
    10c4:	0007d603          	lhu	a2,0(a5) # 8000 <__freertos_irq_stack_top+0x51a0>
    10c8:	00e60663          	beq	a2,a4,10d4 <main+0x74>
    10cc:	00100513          	li	a0,1
    10d0:	7c0000ef          	jal	ra,1890 <fail>
    10d4:	00278793          	addi	a5,a5,2
    10d8:	fed796e3          	bne	a5,a3,10c4 <main+0x64>
    10dc:	00009637          	lui	a2,0x9
    10e0:	000085b7          	lui	a1,0x8
    10e4:	f8100537          	lui	a0,0xf8100
    10e8:	211000ef          	jal	ra,1af8 <engine_set_window>
    10ec:	00050663          	beqz	a0,10f8 <main+0x98>
    10f0:	00200513          	li	a0,2
    10f4:	fddff06f          	j	10d0 <main+0x70>
    10f8:	000047b7          	lui	a5,0x4
    10fc:	000085b7          	lui	a1,0x8
    1100:	9e778793          	addi	a5,a5,-1561 # 39e7 <__freertos_irq_stack_top+0xb87>
    1104:	02810813          	addi	a6,sp,40
    1108:	06000713          	li	a4,96
    110c:	00700693          	li	a3,7
    1110:	02300613          	li	a2,35
    1114:	01258593          	addi	a1,a1,18 # 8012 <__freertos_irq_stack_top+0x51b2>
    1118:	f8100537          	lui	a0,0xf8100
    111c:	3a5000ef          	jal	ra,1cc0 <engine_fill_submit>
    1120:	00000793          	li	a5,0
    1124:	06051263          	bnez	a0,1188 <main+0x128>
    1128:	000095b7          	lui	a1,0x9
    112c:	00006637          	lui	a2,0x6
    1130:	01258593          	addi	a1,a1,18 # 9012 <__freertos_irq_stack_top+0x61b2>
    1134:	20060613          	addi	a2,a2,512 # 6200 <__freertos_irq_stack_top+0x33a0>
    1138:	04000513          	li	a0,64
    113c:	00c786b3          	add	a3,a5,a2
    1140:	00179713          	slli	a4,a5,0x1
    1144:	01069693          	slli	a3,a3,0x10
    1148:	00b70733          	add	a4,a4,a1
    114c:	0106d693          	srli	a3,a3,0x10
    1150:	00d71023          	sh	a3,0(a4)
    1154:	00178793          	addi	a5,a5,1
    1158:	fea792e3          	bne	a5,a0,113c <main+0xdc>
    115c:	00018437          	lui	s0,0x18
    1160:	00000493          	li	s1,0
    1164:	00100913          	li	s2,1
    1168:	6a040413          	addi	s0,s0,1696 # 186a0 <__freertos_irq_stack_top+0x15840>
    116c:	02812583          	lw	a1,40(sp)
    1170:	02c10613          	addi	a2,sp,44
    1174:	f8100537          	lui	a0,0xf8100
    1178:	3ad000ef          	jal	ra,1d24 <engine_poll>
    117c:	00055a63          	bgez	a0,1190 <main+0x130>
    1180:	00400513          	li	a0,4
    1184:	f4dff06f          	j	10d0 <main+0x70>
    1188:	00300513          	li	a0,3
    118c:	f45ff06f          	j	10d0 <main+0x70>
    1190:	01250a63          	beq	a0,s2,11a4 <main+0x144>
    1194:	00148493          	addi	s1,s1,1
    1198:	fc849ae3          	bne	s1,s0,116c <main+0x10c>
    119c:	00500513          	li	a0,5
    11a0:	f31ff06f          	j	10d0 <main+0x70>
    11a4:	02c12783          	lw	a5,44(sp)
    11a8:	fe079ae3          	bnez	a5,119c <main+0x13c>
    11ac:	48c000ef          	jal	ra,1638 <invalidate>
    11b0:	00009737          	lui	a4,0x9
    11b4:	000066b7          	lui	a3,0x6
    11b8:	00000793          	li	a5,0
    11bc:	01270713          	addi	a4,a4,18 # 9012 <__freertos_irq_stack_top+0x61b2>
    11c0:	20068693          	addi	a3,a3,512 # 6200 <__freertos_irq_stack_top+0x33a0>
    11c4:	04000593          	li	a1,64
    11c8:	00179613          	slli	a2,a5,0x1
    11cc:	00e60633          	add	a2,a2,a4
    11d0:	00065503          	lhu	a0,0(a2)
    11d4:	00d78633          	add	a2,a5,a3
    11d8:	01061613          	slli	a2,a2,0x10
    11dc:	01065613          	srli	a2,a2,0x10
    11e0:	00c50863          	beq	a0,a2,11f0 <main+0x190>
    11e4:	00002537          	lui	a0,0x2
    11e8:	00a78533          	add	a0,a5,a0
    11ec:	ee5ff06f          	j	10d0 <main+0x70>
    11f0:	00178793          	addi	a5,a5,1
    11f4:	fcb79ae3          	bne	a5,a1,11c8 <main+0x168>
    11f8:	000085b7          	lui	a1,0x8
    11fc:	0000a537          	lui	a0,0xa
    1200:	00000693          	li	a3,0
    1204:	fee00713          	li	a4,-18
    1208:	01258593          	addi	a1,a1,18 # 8012 <__freertos_irq_stack_top+0x51b2>
    120c:	29f00813          	li	a6,671
    1210:	55a50513          	addi	a0,a0,1370 # a55a <__freertos_irq_stack_top+0x76fa>
    1214:	00b70633          	add	a2,a4,a1
    1218:	02e86c63          	bltu	a6,a4,1250 <main+0x1f0>
    121c:	06000793          	li	a5,96
    1220:	02f777b3          	remu	a5,a4,a5
    1224:	04500893          	li	a7,69
    1228:	02f8e463          	bltu	a7,a5,1250 <main+0x1f0>
    122c:	00065783          	lhu	a5,0(a2)
    1230:	00004637          	lui	a2,0x4
    1234:	9e760613          	addi	a2,a2,-1561 # 39e7 <__freertos_irq_stack_top+0xb87>
    1238:	01079793          	slli	a5,a5,0x10
    123c:	0107d793          	srli	a5,a5,0x10
    1240:	02f60263          	beq	a2,a5,1264 <main+0x204>
    1244:	00001537          	lui	a0,0x1
    1248:	00a68533          	add	a0,a3,a0
    124c:	e85ff06f          	j	10d0 <main+0x70>
    1250:	00065783          	lhu	a5,0(a2)
    1254:	00050613          	mv	a2,a0
    1258:	01079793          	slli	a5,a5,0x10
    125c:	0107d793          	srli	a5,a5,0x10
    1260:	fe1ff06f          	j	1240 <main+0x1e0>
    1264:	00168693          	addi	a3,a3,1
    1268:	80068793          	addi	a5,a3,-2048
    126c:	00270713          	addi	a4,a4,2
    1270:	fa0792e3          	bnez	a5,1214 <main+0x1b4>
    1274:	ffffa7b7          	lui	a5,0xffffa
    1278:	0000b437          	lui	s0,0xb
    127c:	55a78793          	addi	a5,a5,1370 # ffffa55a <__freertos_irq_stack_top+0xffff76fa>
    1280:	0000c737          	lui	a4,0xc
    1284:	00f41023          	sh	a5,0(s0) # b000 <__freertos_irq_stack_top+0x81a0>
    1288:	00240413          	addi	s0,s0,2
    128c:	fee41ce3          	bne	s0,a4,1284 <main+0x224>
    1290:	0000a5b7          	lui	a1,0xa
    1294:	00006837          	lui	a6,0x6
    1298:	00000713          	li	a4,0
    129c:	07000893          	li	a7,112
    12a0:	00258593          	addi	a1,a1,2 # a002 <__freertos_irq_stack_top+0x71a2>
    12a4:	80080813          	addi	a6,a6,-2048 # 5800 <__freertos_irq_stack_top+0x29a0>
    12a8:	03000313          	li	t1,48
    12ac:	00c00e13          	li	t3,12
    12b0:	031707b3          	mul	a5,a4,a7
    12b4:	00671513          	slli	a0,a4,0x6
    12b8:	01051513          	slli	a0,a0,0x10
    12bc:	01055513          	srli	a0,a0,0x10
    12c0:	00000613          	li	a2,0
    12c4:	00b787b3          	add	a5,a5,a1
    12c8:	00c506b3          	add	a3,a0,a2
    12cc:	0106c6b3          	xor	a3,a3,a6
    12d0:	01069693          	slli	a3,a3,0x10
    12d4:	0106d693          	srli	a3,a3,0x10
    12d8:	00d79023          	sh	a3,0(a5)
    12dc:	00160613          	addi	a2,a2,1
    12e0:	00278793          	addi	a5,a5,2
    12e4:	fe6612e3          	bne	a2,t1,12c8 <main+0x268>
    12e8:	00170713          	addi	a4,a4,1 # c001 <__freertos_irq_stack_top+0x91a1>
    12ec:	fdc712e3          	bne	a4,t3,12b0 <main+0x250>
    12f0:	348000ef          	jal	ra,1638 <invalidate>
    12f4:	0000b5b7          	lui	a1,0xb
    12f8:	0000c637          	lui	a2,0xc
    12fc:	00658593          	addi	a1,a1,6 # b006 <__freertos_irq_stack_top+0x81a6>
    1300:	f8100537          	lui	a0,0xf8100
    1304:	7f4000ef          	jal	ra,1af8 <engine_set_window>
    1308:	00050663          	beqz	a0,1314 <main+0x2b4>
    130c:	00005537          	lui	a0,0x5
    1310:	dc1ff06f          	j	10d0 <main+0x70>
    1314:	0000a5b7          	lui	a1,0xa
    1318:	0000b637          	lui	a2,0xb
    131c:	00258593          	addi	a1,a1,2 # a002 <__freertos_irq_stack_top+0x71a2>
    1320:	f8100537          	lui	a0,0xf8100
    1324:	015000ef          	jal	ra,1b38 <engine_set_source_window>
    1328:	fe0512e3          	bnez	a0,130c <main+0x2ac>
    132c:	02810793          	addi	a5,sp,40
    1330:	00f12c23          	sw	a5,24(sp)
    1334:	0ff00793          	li	a5,255
    1338:	00f12823          	sw	a5,16(sp)
    133c:	00900793          	li	a5,9
    1340:	00f12223          	sw	a5,4(sp)
    1344:	02300793          	li	a5,35
    1348:	00f12023          	sw	a5,0(sp)
    134c:	000024b7          	lui	s1,0x2
    1350:	000027b7          	lui	a5,0x2
    1354:	e3078793          	addi	a5,a5,-464 # 1e30 <src.3>
    1358:	00012a23          	sw	zero,20(sp)
    135c:	00012623          	sw	zero,12(sp)
    1360:	00012423          	sw	zero,8(sp)
    1364:	00100893          	li	a7,1
    1368:	00200813          	li	a6,2
    136c:	fff00713          	li	a4,-1
    1370:	ffd00693          	li	a3,-3
    1374:	e4048613          	addi	a2,s1,-448 # 1e40 <dst.4>
    1378:	00200593          	li	a1,2
    137c:	f8100537          	lui	a0,0xf8100
    1380:	7f8000ef          	jal	ra,1b78 <engine_rect_submit>
    1384:	0000e7b7          	lui	a5,0xe
    1388:	00050863          	beqz	a0,1398 <main+0x338>
    138c:	00005537          	lui	a0,0x5
    1390:	00150513          	addi	a0,a0,1 # 5001 <__freertos_irq_stack_top+0x21a1>
    1394:	d3dff06f          	j	10d0 <main+0x70>
    1398:	00045703          	lhu	a4,0(s0)
    139c:	00070863          	beqz	a4,13ac <main+0x34c>
    13a0:	00005537          	lui	a0,0x5
    13a4:	00250513          	addi	a0,a0,2 # 5002 <__freertos_irq_stack_top+0x21a2>
    13a8:	d29ff06f          	j	10d0 <main+0x70>
    13ac:	00240413          	addi	s0,s0,2
    13b0:	fef414e3          	bne	s0,a5,1398 <main+0x338>
    13b4:	02812583          	lw	a1,40(sp)
    13b8:	f8100537          	lui	a0,0xf8100
    13bc:	6a8000ef          	jal	ra,1a64 <wait_for.constprop.0>
    13c0:	278000ef          	jal	ra,1638 <invalidate>
    13c4:	00000513          	li	a0,0
    13c8:	4e8000ef          	jal	ra,18b0 <check_copy>
    13cc:	0000b5b7          	lui	a1,0xb
    13d0:	0000c637          	lui	a2,0xc
    13d4:	00658593          	addi	a1,a1,6 # b006 <__freertos_irq_stack_top+0x81a6>
    13d8:	f8100537          	lui	a0,0xf8100
    13dc:	75c000ef          	jal	ra,1b38 <engine_set_source_window>
    13e0:	00050863          	beqz	a0,13f0 <main+0x390>
    13e4:	00005537          	lui	a0,0x5
    13e8:	00350513          	addi	a0,a0,3 # 5003 <__freertos_irq_stack_top+0x21a3>
    13ec:	ce5ff06f          	j	10d0 <main+0x70>
    13f0:	02810793          	addi	a5,sp,40
    13f4:	00f12c23          	sw	a5,24(sp)
    13f8:	0ff00793          	li	a5,255
    13fc:	00f12823          	sw	a5,16(sp)
    1400:	00800793          	li	a5,8
    1404:	00f12223          	sw	a5,4(sp)
    1408:	02000793          	li	a5,32
    140c:	00f12023          	sw	a5,0(sp)
    1410:	00012a23          	sw	zero,20(sp)
    1414:	00012623          	sw	zero,12(sp)
    1418:	00012423          	sw	zero,8(sp)
    141c:	00000893          	li	a7,0
    1420:	00000813          	li	a6,0
    1424:	e4048793          	addi	a5,s1,-448
    1428:	00100713          	li	a4,1
    142c:	00300693          	li	a3,3
    1430:	e4048613          	addi	a2,s1,-448
    1434:	00200593          	li	a1,2
    1438:	f8100537          	lui	a0,0xf8100
    143c:	73c000ef          	jal	ra,1b78 <engine_rect_submit>
    1440:	00050863          	beqz	a0,1450 <main+0x3f0>
    1444:	00005537          	lui	a0,0x5
    1448:	00450513          	addi	a0,a0,4 # 5004 <__freertos_irq_stack_top+0x21a4>
    144c:	c85ff06f          	j	10d0 <main+0x70>
    1450:	02812583          	lw	a1,40(sp)
    1454:	f8100537          	lui	a0,0xf8100
    1458:	0000e4b7          	lui	s1,0xe
    145c:	608000ef          	jal	ra,1a64 <wait_for.constprop.0>
    1460:	1d8000ef          	jal	ra,1638 <invalidate>
    1464:	00100513          	li	a0,1
    1468:	448000ef          	jal	ra,18b0 <check_copy>
    146c:	81f00793          	li	a5,-2017
    1470:	00f41023          	sh	a5,0(s0)
    1474:	00f41823          	sh	a5,16(s0)
    1478:	80100713          	li	a4,-2047
    147c:	00e41123          	sh	a4,2(s0)
    1480:	7fe00713          	li	a4,2046
    1484:	00e41923          	sh	a4,18(s0)
    1488:	00f41223          	sh	a5,4(s0)
    148c:	00f41a23          	sh	a5,20(s0)
    1490:	80300713          	li	a4,-2045
    1494:	00e41323          	sh	a4,6(s0)
    1498:	7fc00713          	li	a4,2044
    149c:	00e41b23          	sh	a4,22(s0)
    14a0:	00f41423          	sh	a5,8(s0)
    14a4:	00f41c23          	sh	a5,24(s0)
    14a8:	80500713          	li	a4,-2043
    14ac:	00e41523          	sh	a4,10(s0)
    14b0:	7fa00713          	li	a4,2042
    14b4:	00e41d23          	sh	a4,26(s0)
    14b8:	00f41623          	sh	a5,12(s0)
    14bc:	00f41e23          	sh	a5,28(s0)
    14c0:	80700793          	li	a5,-2041
    14c4:	00f41723          	sh	a5,14(s0)
    14c8:	7f800793          	li	a5,2040
    14cc:	00f41f23          	sh	a5,30(s0)
    14d0:	ffffa7b7          	lui	a5,0xffffa
    14d4:	10040413          	addi	s0,s0,256
    14d8:	55a78793          	addi	a5,a5,1370 # ffffa55a <__freertos_irq_stack_top+0xffff76fa>
    14dc:	14048713          	addi	a4,s1,320 # e140 <__freertos_irq_stack_top+0xb2e0>
    14e0:	00f41023          	sh	a5,0(s0)
    14e4:	00240413          	addi	s0,s0,2
    14e8:	fee41ce3          	bne	s0,a4,14e0 <main+0x480>
    14ec:	14c000ef          	jal	ra,1638 <invalidate>
    14f0:	12048613          	addi	a2,s1,288
    14f4:	11048593          	addi	a1,s1,272
    14f8:	f8100537          	lui	a0,0xf8100
    14fc:	5fc000ef          	jal	ra,1af8 <engine_set_window>
    1500:	00050863          	beqz	a0,1510 <main+0x4b0>
    1504:	00006537          	lui	a0,0x6
    1508:	20050513          	addi	a0,a0,512 # 6200 <__freertos_irq_stack_top+0x33a0>
    150c:	bc5ff06f          	j	10d0 <main+0x70>
    1510:	02048613          	addi	a2,s1,32
    1514:	0000e5b7          	lui	a1,0xe
    1518:	f8100537          	lui	a0,0xf8100
    151c:	61c000ef          	jal	ra,1b38 <engine_set_source_window>
    1520:	fe0512e3          	bnez	a0,1504 <main+0x4a4>
    1524:	02810793          	addi	a5,sp,40
    1528:	00f12c23          	sw	a5,24(sp)
    152c:	00010437          	lui	s0,0x10
    1530:	0ff00793          	li	a5,255
    1534:	00f12823          	sw	a5,16(sp)
    1538:	81f40413          	addi	s0,s0,-2017 # f81f <__freertos_irq_stack_top+0xc9bf>
    153c:	00100493          	li	s1,1
    1540:	00800993          	li	s3,8
    1544:	000027b7          	lui	a5,0x2
    1548:	00002937          	lui	s2,0x2
    154c:	00012a23          	sw	zero,20(sp)
    1550:	00812623          	sw	s0,12(sp)
    1554:	00012423          	sw	zero,8(sp)
    1558:	00912223          	sw	s1,4(sp)
    155c:	01312023          	sw	s3,0(sp)
    1560:	00000893          	li	a7,0
    1564:	00000813          	li	a6,0
    1568:	e1078793          	addi	a5,a5,-496 # 1e10 <key_src.1>
    156c:	00000713          	li	a4,0
    1570:	00000693          	li	a3,0
    1574:	e2090613          	addi	a2,s2,-480 # 1e20 <layer_dst.2>
    1578:	00300593          	li	a1,3
    157c:	f8100537          	lui	a0,0xf8100
    1580:	5f8000ef          	jal	ra,1b78 <engine_rect_submit>
    1584:	00050863          	beqz	a0,1594 <main+0x534>
    1588:	00006537          	lui	a0,0x6
    158c:	20150513          	addi	a0,a0,513 # 6201 <__freertos_irq_stack_top+0x33a1>
    1590:	b41ff06f          	j	10d0 <main+0x70>
    1594:	02812583          	lw	a1,40(sp)
    1598:	f8100537          	lui	a0,0xf8100
    159c:	4c8000ef          	jal	ra,1a64 <wait_for.constprop.0>
    15a0:	098000ef          	jal	ra,1638 <invalidate>
    15a4:	00000513          	li	a0,0
    15a8:	404000ef          	jal	ra,19ac <check_layers>
    15ac:	02810793          	addi	a5,sp,40
    15b0:	00f12c23          	sw	a5,24(sp)
    15b4:	08000793          	li	a5,128
    15b8:	00f12823          	sw	a5,16(sp)
    15bc:	000027b7          	lui	a5,0x2
    15c0:	00912a23          	sw	s1,20(sp)
    15c4:	00812623          	sw	s0,12(sp)
    15c8:	00012423          	sw	zero,8(sp)
    15cc:	00912223          	sw	s1,4(sp)
    15d0:	01312023          	sw	s3,0(sp)
    15d4:	00000893          	li	a7,0
    15d8:	00000813          	li	a6,0
    15dc:	e0078793          	addi	a5,a5,-512 # 1e00 <alpha_src.0>
    15e0:	00000713          	li	a4,0
    15e4:	00000693          	li	a3,0
    15e8:	e2090613          	addi	a2,s2,-480
    15ec:	00400593          	li	a1,4
    15f0:	f8100537          	lui	a0,0xf8100
    15f4:	584000ef          	jal	ra,1b78 <engine_rect_submit>
    15f8:	00050863          	beqz	a0,1608 <main+0x5a8>
    15fc:	00006537          	lui	a0,0x6
    1600:	20250513          	addi	a0,a0,514 # 6202 <__freertos_irq_stack_top+0x33a2>
    1604:	acdff06f          	j	10d0 <main+0x70>
    1608:	02812583          	lw	a1,40(sp)
    160c:	f8100537          	lui	a0,0xf8100
    1610:	454000ef          	jal	ra,1a64 <wait_for.constprop.0>
    1614:	024000ef          	jal	ra,1638 <invalidate>
    1618:	00100513          	li	a0,1
    161c:	390000ef          	jal	ra,19ac <check_layers>
    1620:	02812583          	lw	a1,40(sp)
    1624:	00002537          	lui	a0,0x2
    1628:	de450513          	addi	a0,a0,-540 # 1de4 <_data+0x90>
    162c:	038000ef          	jal	ra,1664 <bsp_printf>
    1630:	00000013          	nop
    1634:	ffdff06f          	j	1630 <main+0x5d0>

00001638 <invalidate>:
    1638:	0ff0000f          	fence
    163c:	0000500f          	.word	0x0000500f
    1640:	0ff0000f          	fence
    1644:	00008067          	ret

00001648 <_putchar>:
    1648:	f8010737          	lui	a4,0xf8010
    164c:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf800d1a4>
    1650:	0107d793          	srli	a5,a5,0x10
    1654:	0ff7f793          	zext.b	a5,a5
    1658:	fe078ae3          	beqz	a5,164c <_putchar+0x4>
    165c:	00a72023          	sw	a0,0(a4)
    1660:	00008067          	ret

00001664 <bsp_printf>:
    1664:	f8010113          	addi	sp,sp,-128
    1668:	06f12a23          	sw	a5,116(sp)
    166c:	06410793          	addi	a5,sp,100
    1670:	05212823          	sw	s2,80(sp)
    1674:	05312623          	sw	s3,76(sp)
    1678:	05412423          	sw	s4,72(sp)
    167c:	05512223          	sw	s5,68(sp)
    1680:	05612023          	sw	s6,64(sp)
    1684:	03712e23          	sw	s7,60(sp)
    1688:	04112e23          	sw	ra,92(sp)
    168c:	04812c23          	sw	s0,88(sp)
    1690:	04912a23          	sw	s1,84(sp)
    1694:	03812c23          	sw	s8,56(sp)
    1698:	03912a23          	sw	s9,52(sp)
    169c:	00050993          	mv	s3,a0
    16a0:	06b12223          	sw	a1,100(sp)
    16a4:	06c12423          	sw	a2,104(sp)
    16a8:	06d12623          	sw	a3,108(sp)
    16ac:	06e12823          	sw	a4,112(sp)
    16b0:	07012c23          	sw	a6,120(sp)
    16b4:	07112e23          	sw	a7,124(sp)
    16b8:	00f12623          	sw	a5,12(sp)
    16bc:	00000913          	li	s2,0
    16c0:	06600a13          	li	s4,102
    16c4:	07300a93          	li	s5,115
    16c8:	07800b13          	li	s6,120
    16cc:	06300b93          	li	s7,99
    16d0:	012987b3          	add	a5,s3,s2
    16d4:	0007c503          	lbu	a0,0(a5)
    16d8:	02051c63          	bnez	a0,1710 <bsp_printf+0xac>
    16dc:	05c12083          	lw	ra,92(sp)
    16e0:	05812403          	lw	s0,88(sp)
    16e4:	05412483          	lw	s1,84(sp)
    16e8:	05012903          	lw	s2,80(sp)
    16ec:	04c12983          	lw	s3,76(sp)
    16f0:	04812a03          	lw	s4,72(sp)
    16f4:	04412a83          	lw	s5,68(sp)
    16f8:	04012b03          	lw	s6,64(sp)
    16fc:	03c12b83          	lw	s7,60(sp)
    1700:	03812c03          	lw	s8,56(sp)
    1704:	03412c83          	lw	s9,52(sp)
    1708:	08010113          	addi	sp,sp,128
    170c:	00008067          	ret
    1710:	02500793          	li	a5,37
    1714:	0cf51463          	bne	a0,a5,17dc <bsp_printf+0x178>
    1718:	06400713          	li	a4,100
    171c:	05800693          	li	a3,88
    1720:	00190913          	addi	s2,s2,1
    1724:	012987b3          	add	a5,s3,s2
    1728:	0007c783          	lbu	a5,0(a5)
    172c:	0c078863          	beqz	a5,17fc <bsp_printf+0x198>
    1730:	15478a63          	beq	a5,s4,1884 <bsp_printf+0x220>
    1734:	04fa6863          	bltu	s4,a5,1784 <bsp_printf+0x120>
    1738:	09778a63          	beq	a5,s7,17cc <bsp_printf+0x168>
    173c:	0ce78a63          	beq	a5,a4,1810 <bsp_printf+0x1ac>
    1740:	fed790e3          	bne	a5,a3,1720 <bsp_printf+0xbc>
    1744:	00c12783          	lw	a5,12(sp)
    1748:	000024b7          	lui	s1,0x2
    174c:	01c00413          	li	s0,28
    1750:	0007ac83          	lw	s9,0(a5)
    1754:	00478713          	addi	a4,a5,4
    1758:	00e12623          	sw	a4,12(sp)
    175c:	da048493          	addi	s1,s1,-608 # 1da0 <_data+0x4c>
    1760:	ffc00c13          	li	s8,-4
    1764:	008cd7b3          	srl	a5,s9,s0
    1768:	00f7f793          	andi	a5,a5,15
    176c:	00f487b3          	add	a5,s1,a5
    1770:	0007c503          	lbu	a0,0(a5)
    1774:	ffc40413          	addi	s0,s0,-4
    1778:	ed1ff0ef          	jal	ra,1648 <_putchar>
    177c:	ff8414e3          	bne	s0,s8,1764 <bsp_printf+0x100>
    1780:	07c0006f          	j	17fc <bsp_printf+0x198>
    1784:	07578063          	beq	a5,s5,17e4 <bsp_printf+0x180>
    1788:	f9679ce3          	bne	a5,s6,1720 <bsp_printf+0xbc>
    178c:	00c12783          	lw	a5,12(sp)
    1790:	000024b7          	lui	s1,0x2
    1794:	01c00413          	li	s0,28
    1798:	0007ac83          	lw	s9,0(a5)
    179c:	00478713          	addi	a4,a5,4
    17a0:	00e12623          	sw	a4,12(sp)
    17a4:	db448493          	addi	s1,s1,-588 # 1db4 <_data+0x60>
    17a8:	ffc00c13          	li	s8,-4
    17ac:	008cd7b3          	srl	a5,s9,s0
    17b0:	00f7f793          	andi	a5,a5,15
    17b4:	00f487b3          	add	a5,s1,a5
    17b8:	0007c503          	lbu	a0,0(a5)
    17bc:	ffc40413          	addi	s0,s0,-4
    17c0:	e89ff0ef          	jal	ra,1648 <_putchar>
    17c4:	ff8414e3          	bne	s0,s8,17ac <bsp_printf+0x148>
    17c8:	0340006f          	j	17fc <bsp_printf+0x198>
    17cc:	00c12783          	lw	a5,12(sp)
    17d0:	0007c503          	lbu	a0,0(a5)
    17d4:	00478713          	addi	a4,a5,4
    17d8:	00e12623          	sw	a4,12(sp)
    17dc:	e6dff0ef          	jal	ra,1648 <_putchar>
    17e0:	01c0006f          	j	17fc <bsp_printf+0x198>
    17e4:	00c12783          	lw	a5,12(sp)
    17e8:	0007a403          	lw	s0,0(a5)
    17ec:	00478713          	addi	a4,a5,4
    17f0:	00e12623          	sw	a4,12(sp)
    17f4:	00044503          	lbu	a0,0(s0)
    17f8:	00051663          	bnez	a0,1804 <bsp_printf+0x1a0>
    17fc:	00190913          	addi	s2,s2,1
    1800:	ed1ff06f          	j	16d0 <bsp_printf+0x6c>
    1804:	00140413          	addi	s0,s0,1
    1808:	e41ff0ef          	jal	ra,1648 <_putchar>
    180c:	fe9ff06f          	j	17f4 <bsp_printf+0x190>
    1810:	00c12783          	lw	a5,12(sp)
    1814:	0007a483          	lw	s1,0(a5)
    1818:	00478713          	addi	a4,a5,4
    181c:	00e12623          	sw	a4,12(sp)
    1820:	0004d863          	bgez	s1,1830 <bsp_printf+0x1cc>
    1824:	02d00513          	li	a0,45
    1828:	e21ff0ef          	jal	ra,1648 <_putchar>
    182c:	409004b3          	neg	s1,s1
    1830:	01010413          	addi	s0,sp,16
    1834:	00040c13          	mv	s8,s0
    1838:	00a00713          	li	a4,10
    183c:	00049e63          	bnez	s1,1858 <bsp_printf+0x1f4>
    1840:	01840c63          	beq	s0,s8,1858 <bsp_printf+0x1f4>
    1844:	fff44503          	lbu	a0,-1(s0)
    1848:	fff40413          	addi	s0,s0,-1
    184c:	dfdff0ef          	jal	ra,1648 <_putchar>
    1850:	ff841ae3          	bne	s0,s8,1844 <bsp_printf+0x1e0>
    1854:	fa9ff06f          	j	17fc <bsp_printf+0x198>
    1858:	02e4e7b3          	rem	a5,s1,a4
    185c:	00140413          	addi	s0,s0,1
    1860:	03078793          	addi	a5,a5,48
    1864:	02e4c4b3          	div	s1,s1,a4
    1868:	fef40fa3          	sb	a5,-1(s0)
    186c:	fd1ff06f          	j	183c <bsp_printf+0x1d8>
    1870:	00140413          	addi	s0,s0,1
    1874:	dd5ff0ef          	jal	ra,1648 <_putchar>
    1878:	00044503          	lbu	a0,0(s0)
    187c:	fe051ae3          	bnez	a0,1870 <bsp_printf+0x20c>
    1880:	f7dff06f          	j	17fc <bsp_printf+0x198>
    1884:	00002437          	lui	s0,0x2
    1888:	d5440413          	addi	s0,s0,-684 # 1d54 <_data>
    188c:	fedff06f          	j	1878 <bsp_printf+0x214>

00001890 <fail>:
    1890:	00050593          	mv	a1,a0
    1894:	00002537          	lui	a0,0x2
    1898:	ff010113          	addi	sp,sp,-16
    189c:	dc850513          	addi	a0,a0,-568 # 1dc8 <_data+0x74>
    18a0:	00112623          	sw	ra,12(sp)
    18a4:	dc1ff0ef          	jal	ra,1664 <bsp_printf>
    18a8:	00000013          	nop
    18ac:	ffdff06f          	j	18a8 <fail+0x18>

000018b0 <check_copy>:
    18b0:	0000a837          	lui	a6,0xa
    18b4:	0000b8b7          	lui	a7,0xb
    18b8:	ffa00693          	li	a3,-6
    18bc:	00000593          	li	a1,0
    18c0:	00500e13          	li	t3,5
    18c4:	07800313          	li	t1,120
    18c8:	05f00e93          	li	t4,95
    18cc:	55a80813          	addi	a6,a6,1370 # a55a <__freertos_irq_stack_top+0x76fa>
    18d0:	59f00f13          	li	t5,1439
    18d4:	00688893          	addi	a7,a7,6 # b006 <__freertos_irq_stack_top+0x81a6>
    18d8:	00159793          	slli	a5,a1,0x1
    18dc:	08fe7863          	bgeu	t3,a5,196c <check_copy+0xbc>
    18e0:	0266ffb3          	remu	t6,a3,t1
    18e4:	00080793          	mv	a5,a6
    18e8:	05feee63          	bltu	t4,t6,1944 <check_copy+0x94>
    18ec:	04df6c63          	bltu	t5,a3,1944 <check_copy+0x94>
    18f0:	0266d733          	divu	a4,a3,t1
    18f4:	001fd613          	srli	a2,t6,0x1
    18f8:	08050063          	beqz	a0,1978 <check_copy+0xc8>
    18fc:	ffaf8f93          	addi	t6,t6,-6
    1900:	03f00793          	li	a5,63
    1904:	07f7ea63          	bltu	a5,t6,1978 <check_copy+0xc8>
    1908:	07700793          	li	a5,119
    190c:	04d7fc63          	bgeu	a5,a3,1964 <check_copy+0xb4>
    1910:	0000a7b7          	lui	a5,0xa
    1914:	43700f93          	li	t6,1079
    1918:	55a78793          	addi	a5,a5,1370 # a55a <__freertos_irq_stack_top+0x76fa>
    191c:	02dfe463          	bltu	t6,a3,1944 <check_copy+0x94>
    1920:	00170713          	addi	a4,a4,1
    1924:	00671713          	slli	a4,a4,0x6
    1928:	00260613          	addi	a2,a2,2 # c002 <__freertos_irq_stack_top+0x91a2>
    192c:	000067b7          	lui	a5,0x6
    1930:	80078793          	addi	a5,a5,-2048 # 5800 <__freertos_irq_stack_top+0x29a0>
    1934:	00c70733          	add	a4,a4,a2
    1938:	00f74733          	xor	a4,a4,a5
    193c:	01071793          	slli	a5,a4,0x10
    1940:	0107d793          	srli	a5,a5,0x10
    1944:	01168733          	add	a4,a3,a7
    1948:	00075703          	lhu	a4,0(a4)
    194c:	04f70663          	beq	a4,a5,1998 <check_copy+0xe8>
    1950:	00004537          	lui	a0,0x4
    1954:	ff010113          	addi	sp,sp,-16
    1958:	00a58533          	add	a0,a1,a0
    195c:	00112623          	sw	ra,12(sp)
    1960:	f31ff0ef          	jal	ra,1890 <fail>
    1964:	01f00793          	li	a5,31
    1968:	02c7f063          	bgeu	a5,a2,1988 <check_copy+0xd8>
    196c:	0000a7b7          	lui	a5,0xa
    1970:	55a78793          	addi	a5,a5,1370 # a55a <__freertos_irq_stack_top+0x76fa>
    1974:	fd1ff06f          	j	1944 <check_copy+0x94>
    1978:	01f00793          	li	a5,31
    197c:	fec7e8e3          	bltu	a5,a2,196c <check_copy+0xbc>
    1980:	3bf00793          	li	a5,959
    1984:	fed7e4e3          	bltu	a5,a3,196c <check_copy+0xbc>
    1988:	00270713          	addi	a4,a4,2
    198c:	00671713          	slli	a4,a4,0x6
    1990:	00560613          	addi	a2,a2,5
    1994:	f99ff06f          	j	192c <check_copy+0x7c>
    1998:	00158593          	addi	a1,a1,1 # e001 <__freertos_irq_stack_top+0xb1a1>
    199c:	80058793          	addi	a5,a1,-2048
    19a0:	00268693          	addi	a3,a3,2
    19a4:	f2079ae3          	bnez	a5,18d8 <check_copy+0x28>
    19a8:	00008067          	ret

000019ac <check_layers>:
    19ac:	0000e5b7          	lui	a1,0xe
    19b0:	0000a837          	lui	a6,0xa
    19b4:	ff800793          	li	a5,-8
    19b8:	00700e13          	li	t3,7
    19bc:	11058593          	addi	a1,a1,272 # e110 <__freertos_irq_stack_top+0xb2b0>
    19c0:	55a80813          	addi	a6,a6,1370 # a55a <__freertos_irq_stack_top+0x76fa>
    19c4:	01800313          	li	t1,24
    19c8:	00878893          	addi	a7,a5,8
    19cc:	00179713          	slli	a4,a5,0x1
    19d0:	00178693          	addi	a3,a5,1
    19d4:	04fe6e63          	bltu	t3,a5,1a30 <check_layers+0x84>
    19d8:	0018f613          	andi	a2,a7,1
    19dc:	02061463          	bnez	a2,1a04 <check_layers+0x58>
    19e0:	0000e7b7          	lui	a5,0xe
    19e4:	11078793          	addi	a5,a5,272 # e110 <__freertos_irq_stack_top+0xb2b0>
    19e8:	00f70733          	add	a4,a4,a5
    19ec:	00075703          	lhu	a4,0(a4)
    19f0:	0000a7b7          	lui	a5,0xa
    19f4:	55a78793          	addi	a5,a5,1370 # a55a <__freertos_irq_stack_top+0x76fa>
    19f8:	04f71263          	bne	a4,a5,1a3c <check_layers+0x90>
    19fc:	00068793          	mv	a5,a3
    1a00:	fc9ff06f          	j	19c8 <check_layers+0x1c>
    1a04:	0000e637          	lui	a2,0xe
    1a08:	11060613          	addi	a2,a2,272 # e110 <__freertos_irq_stack_top+0xb2b0>
    1a0c:	00c70733          	add	a4,a4,a2
    1a10:	8007e793          	ori	a5,a5,-2048
    1a14:	00075703          	lhu	a4,0(a4)
    1a18:	01079793          	slli	a5,a5,0x10
    1a1c:	0107d793          	srli	a5,a5,0x10
    1a20:	fc050ce3          	beqz	a0,19f8 <check_layers+0x4c>
    1a24:	000087b7          	lui	a5,0x8
    1a28:	c1078793          	addi	a5,a5,-1008 # 7c10 <__freertos_irq_stack_top+0x4db0>
    1a2c:	fcdff06f          	j	19f8 <check_layers+0x4c>
    1a30:	00b70733          	add	a4,a4,a1
    1a34:	00075783          	lhu	a5,0(a4)
    1a38:	03078063          	beq	a5,a6,1a58 <check_layers+0xac>
    1a3c:	00851513          	slli	a0,a0,0x8
    1a40:	000067b7          	lui	a5,0x6
    1a44:	00f50533          	add	a0,a0,a5
    1a48:	ff010113          	addi	sp,sp,-16
    1a4c:	01150533          	add	a0,a0,a7
    1a50:	00112623          	sw	ra,12(sp)
    1a54:	e3dff0ef          	jal	ra,1890 <fail>
    1a58:	00068793          	mv	a5,a3
    1a5c:	f66696e3          	bne	a3,t1,19c8 <check_layers+0x1c>
    1a60:	00008067          	ret

00001a64 <wait_for.constprop.0>:
    1a64:	fd010113          	addi	sp,sp,-48
    1a68:	02812423          	sw	s0,40(sp)
    1a6c:	00018437          	lui	s0,0x18
    1a70:	02912223          	sw	s1,36(sp)
    1a74:	03212023          	sw	s2,32(sp)
    1a78:	01312e23          	sw	s3,28(sp)
    1a7c:	02112623          	sw	ra,44(sp)
    1a80:	00050493          	mv	s1,a0
    1a84:	00058913          	mv	s2,a1
    1a88:	6a040413          	addi	s0,s0,1696 # 186a0 <__freertos_irq_stack_top+0x15840>
    1a8c:	00100993          	li	s3,1
    1a90:	00c10613          	addi	a2,sp,12
    1a94:	00090593          	mv	a1,s2
    1a98:	00048513          	mv	a0,s1
    1a9c:	288000ef          	jal	ra,1d24 <engine_poll>
    1aa0:	00055663          	bgez	a0,1aac <wait_for.constprop.0+0x48>
    1aa4:	00003537          	lui	a0,0x3
    1aa8:	de9ff0ef          	jal	ra,1890 <fail>
    1aac:	01351e63          	bne	a0,s3,1ac8 <wait_for.constprop.0+0x64>
    1ab0:	00c12503          	lw	a0,12(sp)
    1ab4:	02050463          	beqz	a0,1adc <wait_for.constprop.0+0x78>
    1ab8:	000037b7          	lui	a5,0x3
    1abc:	10078793          	addi	a5,a5,256 # 3100 <__freertos_irq_stack_top+0x2a0>
    1ac0:	00f50533          	add	a0,a0,a5
    1ac4:	fe5ff06f          	j	1aa8 <wait_for.constprop.0+0x44>
    1ac8:	fff40413          	addi	s0,s0,-1
    1acc:	fc0412e3          	bnez	s0,1a90 <wait_for.constprop.0+0x2c>
    1ad0:	00003537          	lui	a0,0x3
    1ad4:	20050513          	addi	a0,a0,512 # 3200 <__freertos_irq_stack_top+0x3a0>
    1ad8:	fd1ff06f          	j	1aa8 <wait_for.constprop.0+0x44>
    1adc:	02c12083          	lw	ra,44(sp)
    1ae0:	02812403          	lw	s0,40(sp)
    1ae4:	02412483          	lw	s1,36(sp)
    1ae8:	02012903          	lw	s2,32(sp)
    1aec:	01c12983          	lw	s3,28(sp)
    1af0:	03010113          	addi	sp,sp,48
    1af4:	00008067          	ret

00001af8 <engine_set_window>:
    1af8:	00050793          	mv	a5,a0
    1afc:	02c5fa63          	bgeu	a1,a2,1b30 <engine_set_window+0x38>
    1b00:	10000737          	lui	a4,0x10000
    1b04:	ffe00513          	li	a0,-2
    1b08:	02c76663          	bltu	a4,a2,1b34 <engine_set_window+0x3c>
    1b0c:	00c7a703          	lw	a4,12(a5)
    1b10:	fff00513          	li	a0,-1
    1b14:	00177713          	andi	a4,a4,1
    1b18:	00071e63          	bnez	a4,1b34 <engine_set_window+0x3c>
    1b1c:	04b7a023          	sw	a1,64(a5)
    1b20:	04c7a223          	sw	a2,68(a5)
    1b24:	0ff0000f          	fence
    1b28:	00000513          	li	a0,0
    1b2c:	00008067          	ret
    1b30:	ffe00513          	li	a0,-2
    1b34:	00008067          	ret

00001b38 <engine_set_source_window>:
    1b38:	00050793          	mv	a5,a0
    1b3c:	02c5fa63          	bgeu	a1,a2,1b70 <engine_set_source_window+0x38>
    1b40:	10000737          	lui	a4,0x10000
    1b44:	ffe00513          	li	a0,-2
    1b48:	02c76663          	bltu	a4,a2,1b74 <engine_set_source_window+0x3c>
    1b4c:	00c7a703          	lw	a4,12(a5)
    1b50:	fff00513          	li	a0,-1
    1b54:	00177713          	andi	a4,a4,1
    1b58:	00071e63          	bnez	a4,1b74 <engine_set_source_window+0x3c>
    1b5c:	04b7a423          	sw	a1,72(a5)
    1b60:	04c7a623          	sw	a2,76(a5)
    1b64:	0ff0000f          	fence
    1b68:	00000513          	li	a0,0
    1b6c:	00008067          	ret
    1b70:	ffe00513          	li	a0,-2
    1b74:	00008067          	ret

00001b78 <engine_rect_submit>:
    1b78:	01812f83          	lw	t6,24(sp)
    1b7c:	00050313          	mv	t1,a0
    1b80:	01412e83          	lw	t4,20(sp)
    1b84:	ffe00513          	li	a0,-2
    1b88:	100f8a63          	beqz	t6,1c9c <engine_rect_submit+0x124>
    1b8c:	10060863          	beqz	a2,1c9c <engine_rect_submit+0x124>
    1b90:	fff58f13          	addi	t5,a1,-1
    1b94:	00300e13          	li	t3,3
    1b98:	11ee6263          	bltu	t3,t5,1c9c <engine_rect_submit+0x124>
    1b9c:	00100e13          	li	t3,1
    1ba0:	0fc59263          	bne	a1,t3,1c84 <engine_rect_submit+0x10c>
    1ba4:	0e0e9c63          	bnez	t4,1c9c <engine_rect_submit+0x124>
    1ba8:	00100e13          	li	t3,1
    1bac:	00032283          	lw	t0,0(t1)
    1bb0:	01ee1e33          	sll	t3,t3,t5
    1bb4:	32474f37          	lui	t5,0x32474
    1bb8:	345f0f13          	addi	t5,t5,837 # 32474345 <__freertos_irq_stack_top+0x324714e5>
    1bbc:	ffd00513          	li	a0,-3
    1bc0:	0de29e63          	bne	t0,t5,1c9c <engine_rect_submit+0x124>
    1bc4:	00432283          	lw	t0,4(t1)
    1bc8:	00030f37          	lui	t5,0x30
    1bcc:	0de29863          	bne	t0,t5,1c9c <engine_rect_submit+0x124>
    1bd0:	00832f03          	lw	t5,8(t1)
    1bd4:	010e6e13          	ori	t3,t3,16
    1bd8:	01ee7f33          	and	t5,t3,t5
    1bdc:	0dee1063          	bne	t3,t5,1c9c <engine_rect_submit+0x124>
    1be0:	00c32e03          	lw	t3,12(t1)
    1be4:	fff00513          	li	a0,-1
    1be8:	001e7e13          	andi	t3,t3,1
    1bec:	0a0e1863          	bnez	t3,1c9c <engine_rect_submit+0x124>
    1bf0:	00b32823          	sw	a1,16(t1)
    1bf4:	0a079663          	bnez	a5,1ca0 <engine_rect_submit+0x128>
    1bf8:	00032a23          	sw	zero,20(t1)
    1bfc:	02032223          	sw	zero,36(t1)
    1c00:	04032c23          	sw	zero,88(t1)
    1c04:	05c32e23          	sw	t3,92(t1)
    1c08:	07032423          	sw	a6,104(t1)
    1c0c:	07132623          	sw	a7,108(t1)
    1c10:	00062783          	lw	a5,0(a2)
    1c14:	00f32c23          	sw	a5,24(t1)
    1c18:	00c62783          	lw	a5,12(a2)
    1c1c:	02f32423          	sw	a5,40(t1)
    1c20:	00462783          	lw	a5,4(a2)
    1c24:	04f32823          	sw	a5,80(t1)
    1c28:	00862783          	lw	a5,8(a2)
    1c2c:	04f32a23          	sw	a5,84(t1)
    1c30:	00012783          	lw	a5,0(sp)
    1c34:	06d32023          	sw	a3,96(t1)
    1c38:	06e32223          	sw	a4,100(t1)
    1c3c:	00f32e23          	sw	a5,28(t1)
    1c40:	00412783          	lw	a5,4(sp)
    1c44:	02f32023          	sw	a5,32(t1)
    1c48:	00815783          	lhu	a5,8(sp)
    1c4c:	02f32623          	sw	a5,44(t1)
    1c50:	00c15783          	lhu	a5,12(sp)
    1c54:	06f32823          	sw	a5,112(t1)
    1c58:	01014783          	lbu	a5,16(sp)
    1c5c:	06f32a23          	sw	a5,116(t1)
    1c60:	07d32c23          	sw	t4,120(t1)
    1c64:	0ff0000f          	fence
    1c68:	00100793          	li	a5,1
    1c6c:	02f32823          	sw	a5,48(t1)
    1c70:	0ff0000f          	fence
    1c74:	03432783          	lw	a5,52(t1)
    1c78:	00000513          	li	a0,0
    1c7c:	00ffa023          	sw	a5,0(t6)
    1c80:	00008067          	ret
    1c84:	ffe00513          	li	a0,-2
    1c88:	00078a63          	beqz	a5,1c9c <engine_rect_submit+0x124>
    1c8c:	01de6863          	bltu	t3,t4,1c9c <engine_rect_submit+0x124>
    1c90:	f00e8ce3          	beqz	t4,1ba8 <engine_rect_submit+0x30>
    1c94:	00400e13          	li	t3,4
    1c98:	f1c588e3          	beq	a1,t3,1ba8 <engine_rect_submit+0x30>
    1c9c:	00008067          	ret
    1ca0:	0007a583          	lw	a1,0(a5)
    1ca4:	00b32a23          	sw	a1,20(t1)
    1ca8:	00c7a583          	lw	a1,12(a5)
    1cac:	02b32223          	sw	a1,36(t1)
    1cb0:	0047a583          	lw	a1,4(a5)
    1cb4:	04b32c23          	sw	a1,88(t1)
    1cb8:	0087ae03          	lw	t3,8(a5)
    1cbc:	f49ff06f          	j	1c04 <engine_rect_submit+0x8c>

00001cc0 <engine_fill_submit>:
    1cc0:	fc010113          	addi	sp,sp,-64
    1cc4:	02e12623          	sw	a4,44(sp)
    1cc8:	0ff00713          	li	a4,255
    1ccc:	02b12023          	sw	a1,32(sp)
    1cd0:	02c12223          	sw	a2,36(sp)
    1cd4:	02d12423          	sw	a3,40(sp)
    1cd8:	01012c23          	sw	a6,24(sp)
    1cdc:	00e12823          	sw	a4,16(sp)
    1ce0:	00f12423          	sw	a5,8(sp)
    1ce4:	00d12223          	sw	a3,4(sp)
    1ce8:	00c12023          	sw	a2,0(sp)
    1cec:	00012a23          	sw	zero,20(sp)
    1cf0:	00012623          	sw	zero,12(sp)
    1cf4:	02010613          	addi	a2,sp,32
    1cf8:	00000893          	li	a7,0
    1cfc:	00000813          	li	a6,0
    1d00:	00000793          	li	a5,0
    1d04:	00000713          	li	a4,0
    1d08:	00000693          	li	a3,0
    1d0c:	00100593          	li	a1,1
    1d10:	02112e23          	sw	ra,60(sp)
    1d14:	e65ff0ef          	jal	ra,1b78 <engine_rect_submit>
    1d18:	03c12083          	lw	ra,60(sp)
    1d1c:	04010113          	addi	sp,sp,64
    1d20:	00008067          	ret

00001d24 <engine_poll>:
    1d24:	00050793          	mv	a5,a0
    1d28:	02060263          	beqz	a2,1d4c <engine_poll+0x28>
    1d2c:	03852703          	lw	a4,56(a0)
    1d30:	00000513          	li	a0,0
    1d34:	00e59e63          	bne	a1,a4,1d50 <engine_poll+0x2c>
    1d38:	0ff0000f          	fence
    1d3c:	03c7a783          	lw	a5,60(a5)
    1d40:	00100513          	li	a0,1
    1d44:	00f62023          	sw	a5,0(a2)
    1d48:	00008067          	ret
    1d4c:	ffe00513          	li	a0,-2
    1d50:	00008067          	ret
