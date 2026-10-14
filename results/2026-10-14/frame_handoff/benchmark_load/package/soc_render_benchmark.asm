
C:\Users\jinch\OneDrive\Competition\FPGA\Engine\build\platform_software\soc_render_benchmark\soc_render_benchmark.elf:     file format elf32-littleriscv


Disassembly of section .init:

00001000 <_start>:
    1000:	00003197          	auipc	gp,0x3
    1004:	0b018193          	addi	gp,gp,176 # 40b0 <__global_pointer$>

00001008 <init>:
    1008:	00005117          	auipc	sp,0x5
    100c:	d3810113          	addi	sp,sp,-712 # 5d40 <__freertos_irq_stack_top>
    1010:	00002517          	auipc	a0,0x2
    1014:	59850513          	addi	a0,a0,1432 # 35a8 <_data>
    1018:	00002597          	auipc	a1,0x2
    101c:	59058593          	addi	a1,a1,1424 # 35a8 <_data>
    1020:	82c18613          	addi	a2,gp,-2004 # 38dc <__bss_start>
    1024:	00c5fc63          	bgeu	a1,a2,103c <init+0x34>
    1028:	00052283          	lw	t0,0(a0)
    102c:	0055a023          	sw	t0,0(a1)
    1030:	00450513          	addi	a0,a0,4
    1034:	00458593          	addi	a1,a1,4
    1038:	fec5e8e3          	bltu	a1,a2,1028 <init+0x20>
    103c:	82c18513          	addi	a0,gp,-2004 # 38dc <__bss_start>
    1040:	00004597          	auipc	a1,0x4
    1044:	d0058593          	addi	a1,a1,-768 # 4d40 <_end>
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
    1064:	e7010113          	addi	sp,sp,-400
    1068:	f80107b7          	lui	a5,0xf8010
    106c:	18112623          	sw	ra,396(sp)
    1070:	18812423          	sw	s0,392(sp)
    1074:	18912223          	sw	s1,388(sp)
    1078:	19212023          	sw	s2,384(sp)
    107c:	17312e23          	sw	s3,380(sp)
    1080:	17412c23          	sw	s4,376(sp)
    1084:	17512a23          	sw	s5,372(sp)
    1088:	17612823          	sw	s6,368(sp)
    108c:	17712623          	sw	s7,364(sp)
    1090:	17812423          	sw	s8,360(sp)
    1094:	17912223          	sw	s9,356(sp)
    1098:	17a12023          	sw	s10,352(sp)
    109c:	15b12e23          	sw	s11,348(sp)
    10a0:	0ab00713          	li	a4,171
    10a4:	00e7a423          	sw	a4,8(a5) # f8010008 <__freertos_irq_stack_top+0xf800a2c8>
    10a8:	00700713          	li	a4,7
    10ac:	00e7a623          	sw	a4,12(a5)
    10b0:	00a00737          	lui	a4,0xa00
    10b4:	00a007b7          	lui	a5,0xa00
    10b8:	43070693          	addi	a3,a4,1072 # a00430 <__freertos_irq_stack_top+0x9fa6f0>
    10bc:	00072023          	sw	zero,0(a4)
    10c0:	00470713          	addi	a4,a4,4
    10c4:	fed71ce3          	bne	a4,a3,10bc <main+0x58>
    10c8:	42455737          	lui	a4,0x42455
    10cc:	e3270713          	addi	a4,a4,-462 # 42454e32 <__freertos_irq_stack_top+0x4244f0f2>
    10d0:	00e7a023          	sw	a4,0(a5) # a00000 <__freertos_irq_stack_top+0x9fa2c0>
    10d4:	00100713          	li	a4,1
    10d8:	00e7a223          	sw	a4,4(a5)
    10dc:	00e7a423          	sw	a4,8(a5)
    10e0:	09777737          	lui	a4,0x9777
    10e4:	46970713          	addi	a4,a4,1129 # 9777469 <__freertos_irq_stack_top+0x9771729>
    10e8:	00e7a823          	sw	a4,16(a5)
    10ec:	02000713          	li	a4,32
    10f0:	00e7aa23          	sw	a4,20(a5)
    10f4:	50000493          	li	s1,1280
    10f8:	0097ac23          	sw	s1,24(a5)
    10fc:	2d000413          	li	s0,720
    1100:	0087ae23          	sw	s0,28(a5)
    1104:	6f8000ef          	jal	ra,17fc <flush>
    1108:	00100713          	li	a4,1
    110c:	0000c6b7          	lui	a3,0xc
    1110:	00800637          	lui	a2,0x800
    1114:	008005b7          	lui	a1,0x800
    1118:	00810537          	lui	a0,0x810
    111c:	279010ef          	jal	ra,2b94 <game_assets_init>
    1120:	0a054e63          	bltz	a0,11dc <main+0x178>
    1124:	ffff8737          	lui	a4,0xffff8
    1128:	008107b7          	lui	a5,0x810
    112c:	00170693          	addi	a3,a4,1 # ffff8001 <__freertos_irq_stack_top+0xffff22c1>
    1130:	04e79723          	sh	a4,78(a5) # 81004e <__freertos_irq_stack_top+0x80a30e>
    1134:	06d79723          	sh	a3,110(a5)
    1138:	00270693          	addi	a3,a4,2
    113c:	00370713          	addi	a4,a4,3
    1140:	0ae79723          	sh	a4,174(a5)
    1144:	08d79723          	sh	a3,142(a5)
    1148:	06f12823          	sw	a5,112(sp)
    114c:	40078793          	addi	a5,a5,1024
    1150:	06f12c23          	sw	a5,120(sp)
    1154:	008157b7          	lui	a5,0x815
    1158:	08f12023          	sw	a5,128(sp)
    115c:	008187b7          	lui	a5,0x818
    1160:	00200737          	lui	a4,0x200
    1164:	06812423          	sw	s0,104(sp)
    1168:	08f12223          	sw	a5,132(sp)
    116c:	00001437          	lui	s0,0x1
    1170:	000117b7          	lui	a5,0x11
    1174:	06e12023          	sw	a4,96(sp)
    1178:	a0040413          	addi	s0,s0,-1536 # a00 <CUSTOM2+0x9a5>
    117c:	01a00713          	li	a4,26
    1180:	84178793          	addi	a5,a5,-1983 # 10841 <__freertos_irq_stack_top+0xab01>
    1184:	06010513          	addi	a0,sp,96
    1188:	06912223          	sw	s1,100(sp)
    118c:	06812623          	sw	s0,108(sp)
    1190:	06e12a23          	sw	a4,116(sp)
    1194:	06012e23          	sw	zero,124(sp)
    1198:	08012423          	sw	zero,136(sp)
    119c:	08f12623          	sw	a5,140(sp)
    11a0:	030010ef          	jal	ra,21d0 <software_render>
    11a4:	04051063          	bnez	a0,11e4 <main+0x180>
    11a8:	04000793          	li	a5,64
    11ac:	06f12e23          	sw	a5,124(sp)
    11b0:	64c000ef          	jal	ra,17fc <flush>
    11b4:	00040693          	mv	a3,s0
    11b8:	00000713          	li	a4,0
    11bc:	00400637          	lui	a2,0x400
    11c0:	002005b7          	lui	a1,0x200
    11c4:	f8101537          	lui	a0,0xf8101
    11c8:	14d000ef          	jal	ra,1b14 <display_configure>
    11cc:	00100413          	li	s0,1
    11d0:	00050e63          	beqz	a0,11ec <main+0x188>
    11d4:	00400513          	li	a0,4
    11d8:	0080006f          	j	11e0 <main+0x17c>
    11dc:	00200513          	li	a0,2
    11e0:	075000ef          	jal	ra,1a54 <fail>
    11e4:	00300513          	li	a0,3
    11e8:	ff9ff06f          	j	11e0 <main+0x17c>
    11ec:	f8101537          	lui	a0,0xf8101
    11f0:	219000ef          	jal	ra,1c08 <display_config_poll>
    11f4:	fe851ce3          	bne	a0,s0,11ec <main+0x188>
    11f8:	00850637          	lui	a2,0x850
    11fc:	008005b7          	lui	a1,0x800
    1200:	f8100537          	lui	a0,0xf8100
    1204:	085000ef          	jal	ra,1a88 <engine_set_source_window>
    1208:	00050663          	beqz	a0,1214 <main+0x1b0>
    120c:	00500513          	li	a0,5
    1210:	fd1ff06f          	j	11e0 <main+0x17c>
    1214:	00100693          	li	a3,1
    1218:	00100613          	li	a2,1
    121c:	00100593          	li	a1,1
    1220:	f8100537          	lui	a0,0xf8100
    1224:	0a5000ef          	jal	ra,1ac8 <engine_cache_configure>
    1228:	fe0512e3          	bnez	a0,120c <main+0x1a8>
    122c:	f8103537          	lui	a0,0xf8103
    1230:	2d4010ef          	jal	ra,2504 <frame_init>
    1234:	28050c63          	beqz	a0,14cc <main+0x468>
    1238:	01400513          	li	a0,20
    123c:	fa5ff06f          	j	11e0 <main+0x17c>
    1240:	f8103537          	lui	a0,0xf8103
    1244:	2b8010ef          	jal	ra,24fc <frame_clock>
    1248:	04012c23          	sw	zero,88(sp)
    124c:	04012e23          	sw	zero,92(sp)
    1250:	00050a13          	mv	s4,a0
    1254:	08098663          	beqz	s3,12e0 <main+0x27c>
    1258:	08810793          	addi	a5,sp,136
    125c:	00f12823          	sw	a5,16(sp)
    1260:	41800793          	li	a5,1048
    1264:	00f12623          	sw	a5,12(sp)
    1268:	03c12783          	lw	a5,60(sp)
    126c:	08012803          	lw	a6,128(sp)
    1270:	03012603          	lw	a2,48(sp)
    1274:	00f12423          	sw	a5,8(sp)
    1278:	000087b7          	lui	a5,0x8
    127c:	00f12223          	sw	a5,4(sp)
    1280:	08412783          	lw	a5,132(sp)
    1284:	00012e23          	sw	zero,28(sp)
    1288:	00012c23          	sw	zero,24(sp)
    128c:	00f12023          	sw	a5,0(sp)
    1290:	00012a23          	sw	zero,20(sp)
    1294:	39800893          	li	a7,920
    1298:	2d000793          	li	a5,720
    129c:	50000713          	li	a4,1280
    12a0:	04000693          	li	a3,64
    12a4:	01a00593          	li	a1,26
    12a8:	00810537          	lui	a0,0x810
    12ac:	1d9000ef          	jal	ra,1c84 <engine_build_tiles>
    12b0:	00050663          	beqz	a0,12bc <main+0x258>
    12b4:	00700513          	li	a0,7
    12b8:	f29ff06f          	j	11e0 <main+0x17c>
    12bc:	540000ef          	jal	ra,17fc <flush>
    12c0:	05810693          	addi	a3,sp,88
    12c4:	02190613          	addi	a2,s2,33
    12c8:	06010593          	addi	a1,sp,96
    12cc:	f8103537          	lui	a0,0xf8103
    12d0:	278010ef          	jal	ra,2548 <frame_submit>
    12d4:	04050a63          	beqz	a0,1328 <main+0x2c4>
    12d8:	00800513          	li	a0,8
    12dc:	f05ff06f          	j	11e0 <main+0x17c>
    12e0:	06010513          	addi	a0,sp,96
    12e4:	6ed000ef          	jal	ra,21d0 <software_render>
    12e8:	00050663          	beqz	a0,12f4 <main+0x290>
    12ec:	00a00513          	li	a0,10
    12f0:	ef1ff06f          	j	11e0 <main+0x17c>
    12f4:	508000ef          	jal	ra,17fc <flush>
    12f8:	f8103537          	lui	a0,0xf8103
    12fc:	200010ef          	jal	ra,24fc <frame_clock>
    1300:	41450533          	sub	a0,a0,s4
    1304:	00ab2023          	sw	a0,0(s6)
    1308:	05810693          	addi	a3,sp,88
    130c:	00190613          	addi	a2,s2,1
    1310:	06010593          	addi	a1,sp,96
    1314:	f8103537          	lui	a0,0xf8103
    1318:	378010ef          	jal	ra,2690 <frame_publish_cpu>
    131c:	00050663          	beqz	a0,1328 <main+0x2c4>
    1320:	00b00513          	li	a0,11
    1324:	ebdff06f          	j	11e0 <main+0x17c>
    1328:	09010613          	addi	a2,sp,144
    132c:	05810593          	addi	a1,sp,88
    1330:	f8103537          	lui	a0,0xf8103
    1334:	424010ef          	jal	ra,2758 <frame_reclaim>
    1338:	fe0508e3          	beqz	a0,1328 <main+0x2c4>
    133c:	00054663          	bltz	a0,1348 <main+0x2e4>
    1340:	09812403          	lw	s0,152(sp)
    1344:	00040663          	beqz	s0,1350 <main+0x2ec>
    1348:	00c00513          	li	a0,12
    134c:	e95ff06f          	j	11e0 <main+0x17c>
    1350:	00098863          	beqz	s3,1360 <main+0x2fc>
    1354:	0cc12783          	lw	a5,204(sp)
    1358:	414787b3          	sub	a5,a5,s4
    135c:	08fb2023          	sw	a5,128(s6)
    1360:	0a412783          	lw	a5,164(sp)
    1364:	f8103537          	lui	a0,0xf8103
    1368:	00190913          	addi	s2,s2,1
    136c:	06f12023          	sw	a5,96(sp)
    1370:	18c010ef          	jal	ra,24fc <frame_clock>
    1374:	02c12783          	lw	a5,44(sp)
    1378:	41450533          	sub	a0,a0,s4
    137c:	0b812703          	lw	a4,184(sp)
    1380:	00a7a023          	sw	a0,0(a5) # 8000 <__freertos_irq_stack_top+0x22c0>
    1384:	0bc12783          	lw	a5,188(sp)
    1388:	00eca023          	sw	a4,0(s9)
    138c:	004b0b13          	addi	s6,s6,4
    1390:	00fca223          	sw	a5,4(s9)
    1394:	02c12783          	lw	a5,44(sp)
    1398:	008c8c93          	addi	s9,s9,8
    139c:	00478793          	addi	a5,a5,4
    13a0:	02f12623          	sw	a5,44(sp)
    13a4:	02000793          	li	a5,32
    13a8:	0af90863          	beq	s2,a5,1458 <main+0x3f4>
    13ac:	00300793          	li	a5,3
    13b0:	02f90e33          	mul	t3,s2,a5
    13b4:	00191313          	slli	t1,s2,0x1
    13b8:	00000793          	li	a5,0
    13bc:	50800893          	li	a7,1288
    13c0:	03d00813          	li	a6,61
    13c4:	2d800513          	li	a0,728
    13c8:	06000593          	li	a1,96
    13cc:	04000613          	li	a2,64
    13d0:	03012683          	lw	a3,48(sp)
    13d4:	00479713          	slli	a4,a5,0x4
    13d8:	00d70733          	add	a4,a4,a3
    13dc:	02500693          	li	a3,37
    13e0:	02d786b3          	mul	a3,a5,a3
    13e4:	00f72423          	sw	a5,8(a4) # 200008 <__freertos_irq_stack_top+0x1fa2c8>
    13e8:	00f72623          	sw	a5,12(a4)
    13ec:	00b70323          	sb	a1,6(a4)
    13f0:	01c686b3          	add	a3,a3,t3
    13f4:	0316f6b3          	remu	a3,a3,a7
    13f8:	ffc68693          	addi	a3,a3,-4 # bffc <__freertos_irq_stack_top+0x62bc>
    13fc:	00d71023          	sh	a3,0(a4)
    1400:	030786b3          	mul	a3,a5,a6
    1404:	006686b3          	add	a3,a3,t1
    1408:	02a6f6b3          	remu	a3,a3,a0
    140c:	ffc68693          	addi	a3,a3,-4
    1410:	00d71123          	sh	a3,2(a4)
    1414:	0037f693          	andi	a3,a5,3
    1418:	00268693          	addi	a3,a3,2
    141c:	00d71223          	sh	a3,4(a4)
    1420:	0017f693          	andi	a3,a5,1
    1424:	00d703a3          	sb	a3,7(a4)
    1428:	00178793          	addi	a5,a5,1
    142c:	fac792e3          	bne	a5,a2,13d0 <main+0x36c>
    1430:	fff00413          	li	s0,-1
    1434:	06010693          	addi	a3,sp,96
    1438:	f8100637          	lui	a2,0xf8100
    143c:	f81015b7          	lui	a1,0xf8101
    1440:	f8103537          	lui	a0,0xf8103
    1444:	20c010ef          	jal	ra,2650 <frame_acquire_cpu>
    1448:	fe8506e3          	beq	a0,s0,1434 <main+0x3d0>
    144c:	de050ae3          	beqz	a0,1240 <main+0x1dc>
    1450:	00600513          	li	a0,6
    1454:	d8dff06f          	j	11e0 <main+0x17c>
    1458:	080c0c13          	addi	s8,s8,128
    145c:	100d0d13          	addi	s10,s10,256
    1460:	0c098263          	beqz	s3,1524 <main+0x4c0>
    1464:	00000a13          	li	s4,0
    1468:	00003c37          	lui	s8,0x3
    146c:	02000c93          	li	s9,32
    1470:	007a1913          	slli	s2,s4,0x7
    1474:	00000b13          	li	s6,0
    1478:	03812703          	lw	a4,56(sp)
    147c:	00191793          	slli	a5,s2,0x1
    1480:	00f707b3          	add	a5,a4,a5
    1484:	03412703          	lw	a4,52(sp)
    1488:	b3018693          	addi	a3,gp,-1232 # 3be0 <ticks>
    148c:	012686b3          	add	a3,a3,s2
    1490:	01270733          	add	a4,a4,s2
    1494:	0007a803          	lw	a6,0(a5)
    1498:	00072703          	lw	a4,0(a4)
    149c:	0047a783          	lw	a5,4(a5)
    14a0:	0006a683          	lw	a3,0(a3)
    14a4:	000b0613          	mv	a2,s6
    14a8:	000a0593          	mv	a1,s4
    14ac:	62cc0513          	addi	a0,s8,1580 # 362c <_data+0x84>
    14b0:	001b0b13          	addi	s6,s6,1
    14b4:	374000ef          	jal	ra,1828 <bsp_printf>
    14b8:	00490913          	addi	s2,s2,4
    14bc:	fb9b1ee3          	bne	s6,s9,1478 <main+0x414>
    14c0:	060a1663          	bnez	s4,152c <main+0x4c8>
    14c4:	00098a13          	mv	s4,s3
    14c8:	fa9ff06f          	j	1470 <main+0x40c>
    14cc:	000047b7          	lui	a5,0x4
    14d0:	8e078493          	addi	s1,a5,-1824 # 38e0 <presented>
    14d4:	8e078d13          	addi	s10,a5,-1824
    14d8:	8e078793          	addi	a5,a5,-1824
    14dc:	02f12c23          	sw	a5,56(sp)
    14e0:	008107b7          	lui	a5,0x810
    14e4:	40078793          	addi	a5,a5,1024 # 810400 <__freertos_irq_stack_top+0x80a6c0>
    14e8:	02f12823          	sw	a5,48(sp)
    14ec:	000047b7          	lui	a5,0x4
    14f0:	a3018b93          	addi	s7,gp,-1488 # 3ae0 <frame_ticks>
    14f4:	a3018c13          	addi	s8,gp,-1488 # 3ae0 <frame_ticks>
    14f8:	ce078793          	addi	a5,a5,-800 # 3ce0 <scratch>
    14fc:	a3018713          	addi	a4,gp,-1488 # 3ae0 <frame_ticks>
    1500:	00000993          	li	s3,0
    1504:	02e12a23          	sw	a4,52(sp)
    1508:	02f12e23          	sw	a5,60(sp)
    150c:	b3018a93          	addi	s5,gp,-1232 # 3be0 <ticks>
    1510:	b3018b13          	addi	s6,gp,-1232 # 3be0 <ticks>
    1514:	000d0c93          	mv	s9,s10
    1518:	03812623          	sw	s8,44(sp)
    151c:	00000913          	li	s2,0
    1520:	e8dff06f          	j	13ac <main+0x348>
    1524:	00100993          	li	s3,1
    1528:	fe5ff06f          	j	150c <main+0x4a8>
    152c:	006007b7          	lui	a5,0x600
    1530:	06010513          	addi	a0,sp,96
    1534:	06012903          	lw	s2,96(sp)
    1538:	06f12023          	sw	a5,96(sp)
    153c:	495000ef          	jal	ra,21d0 <software_render>
    1540:	00050663          	beqz	a0,154c <main+0x4e8>
    1544:	01000513          	li	a0,16
    1548:	c99ff06f          	j	11e0 <main+0x17c>
    154c:	2b0000ef          	jal	ra,17fc <flush>
    1550:	006007b7          	lui	a5,0x600
    1554:	ffa00637          	lui	a2,0xffa00
    1558:	007c26b7          	lui	a3,0x7c2
    155c:	01278733          	add	a4,a5,s2
    1560:	00e60733          	add	a4,a2,a4
    1564:	00075583          	lhu	a1,0(a4)
    1568:	0007d703          	lhu	a4,0(a5) # 600000 <__freertos_irq_stack_top+0x5fa2c0>
    156c:	00e58463          	beq	a1,a4,1574 <main+0x510>
    1570:	00140413          	addi	s0,s0,1
    1574:	00278793          	addi	a5,a5,2
    1578:	fed792e3          	bne	a5,a3,155c <main+0x4f8>
    157c:	00a007b7          	lui	a5,0xa00
    1580:	0287a023          	sw	s0,32(a5) # a00020 <__freertos_irq_stack_top+0x9fa2e0>
    1584:	18041c63          	bnez	s0,171c <main+0x6b8>
    1588:	00048593          	mv	a1,s1
    158c:	000a8513          	mv	a0,s5
    1590:	00000793          	li	a5,0
    1594:	00a00837          	lui	a6,0xa00
    1598:	02000893          	li	a7,32
    159c:	00052683          	lw	a3,0(a0) # f8103000 <__freertos_irq_stack_top+0xf80fd2c0>
    15a0:	00279713          	slli	a4,a5,0x2
    15a4:	00e80733          	add	a4,a6,a4
    15a8:	02d72823          	sw	a3,48(a4)
    15ac:	000ba683          	lw	a3,0(s7)
    15b0:	00450513          	addi	a0,a0,4
    15b4:	004b8b93          	addi	s7,s7,4
    15b8:	12d72823          	sw	a3,304(a4)
    15bc:	0005a603          	lw	a2,0(a1) # f8101000 <__freertos_irq_stack_top+0xf80fb2c0>
    15c0:	04678713          	addi	a4,a5,70
    15c4:	0045a683          	lw	a3,4(a1)
    15c8:	00371713          	slli	a4,a4,0x3
    15cc:	00e80733          	add	a4,a6,a4
    15d0:	00c72023          	sw	a2,0(a4)
    15d4:	00d72223          	sw	a3,4(a4)
    15d8:	00178793          	addi	a5,a5,1
    15dc:	00858593          	addi	a1,a1,8
    15e0:	fb179ee3          	bne	a5,a7,159c <main+0x538>
    15e4:	00048513          	mv	a0,s1
    15e8:	00000793          	li	a5,0
    15ec:	08000593          	li	a1,128
    15f0:	00a00837          	lui	a6,0xa00
    15f4:	02000893          	li	a7,32
    15f8:	b3018713          	addi	a4,gp,-1232 # 3be0 <ticks>
    15fc:	00b70733          	add	a4,a4,a1
    1600:	00072683          	lw	a3,0(a4)
    1604:	00279713          	slli	a4,a5,0x2
    1608:	00e80733          	add	a4,a6,a4
    160c:	0ad72823          	sw	a3,176(a4)
    1610:	03412683          	lw	a3,52(sp)
    1614:	00850513          	addi	a0,a0,8
    1618:	00b686b3          	add	a3,a3,a1
    161c:	0006a683          	lw	a3,0(a3) # 7c2000 <__freertos_irq_stack_top+0x7bc2c0>
    1620:	00458593          	addi	a1,a1,4
    1624:	1ad72823          	sw	a3,432(a4)
    1628:	0f852603          	lw	a2,248(a0)
    162c:	06678713          	addi	a4,a5,102
    1630:	0fc52683          	lw	a3,252(a0)
    1634:	00371713          	slli	a4,a4,0x3
    1638:	00e80733          	add	a4,a6,a4
    163c:	00c72023          	sw	a2,0(a4)
    1640:	00d72223          	sw	a3,4(a4)
    1644:	00178793          	addi	a5,a5,1
    1648:	fb1798e3          	bne	a5,a7,15f8 <main+0x594>
    164c:	8101a903          	lw	s2,-2032(gp) # 38c0 <__clz_tab+0x104>
    1650:	8141a983          	lw	s3,-2028(gp) # 38c4 <__clz_tab+0x108>
    1654:	5bf33b37          	lui	s6,0x5bf33
    1658:	02000c93          	li	s9,32
    165c:	d60b0b13          	addi	s6,s6,-672 # 5bf32d60 <__freertos_irq_stack_top+0x5bf2d020>
    1660:	00500b93          	li	s7,5
    1664:	00400c13          	li	s8,4
    1668:	000a8593          	mv	a1,s5
    166c:	000a0713          	mv	a4,s4
    1670:	00000613          	li	a2,0
    1674:	00000693          	li	a3,0
    1678:	0045a783          	lw	a5,4(a1)
    167c:	00170713          	addi	a4,a4,1
    1680:	00458593          	addi	a1,a1,4
    1684:	00f607b3          	add	a5,a2,a5
    1688:	00c7b533          	sltu	a0,a5,a2
    168c:	00d506b3          	add	a3,a0,a3
    1690:	00078613          	mv	a2,a5
    1694:	ff9712e3          	bne	a4,s9,1678 <main+0x614>
    1698:	04810793          	addi	a5,sp,72
    169c:	00090513          	mv	a0,s2
    16a0:	00098593          	mv	a1,s3
    16a4:	00878d33          	add	s10,a5,s0
    16a8:	249010ef          	jal	ra,30f0 <__udivdi3>
    16ac:	05010793          	addi	a5,sp,80
    16b0:	00ad2023          	sw	a0,0(s10)
    16b4:	0004a603          	lw	a2,0(s1)
    16b8:	00878d33          	add	s10,a5,s0
    16bc:	0f84a783          	lw	a5,248(s1)
    16c0:	0044a703          	lw	a4,4(s1)
    16c4:	0fc4a683          	lw	a3,252(s1)
    16c8:	40c78633          	sub	a2,a5,a2
    16cc:	00c7b7b3          	sltu	a5,a5,a2
    16d0:	40e686b3          	sub	a3,a3,a4
    16d4:	40f686b3          	sub	a3,a3,a5
    16d8:	000b0513          	mv	a0,s6
    16dc:	000b8593          	mv	a1,s7
    16e0:	211010ef          	jal	ra,30f0 <__udivdi3>
    16e4:	00ad2023          	sw	a0,0(s10)
    16e8:	10048493          	addi	s1,s1,256
    16ec:	080a8a93          	addi	s5,s5,128
    16f0:	03841a63          	bne	s0,s8,1724 <main+0x6c0>
    16f4:	fff00413          	li	s0,-1
    16f8:	06010693          	addi	a3,sp,96
    16fc:	f8100637          	lui	a2,0xf8100
    1700:	f81015b7          	lui	a1,0xf8101
    1704:	f8103537          	lui	a0,0xf8103
    1708:	749000ef          	jal	ra,2650 <frame_acquire_cpu>
    170c:	fe8506e3          	beq	a0,s0,16f8 <main+0x694>
    1710:	00050e63          	beqz	a0,172c <main+0x6c8>
    1714:	00d00513          	li	a0,13
    1718:	ac9ff06f          	j	11e0 <main+0x17c>
    171c:	01100513          	li	a0,17
    1720:	ac1ff06f          	j	11e0 <main+0x17c>
    1724:	00400413          	li	s0,4
    1728:	f41ff06f          	j	1668 <main+0x604>
    172c:	06010513          	addi	a0,sp,96
    1730:	06012e23          	sw	zero,124(sp)
    1734:	29d000ef          	jal	ra,21d0 <software_render>
    1738:	00050663          	beqz	a0,1744 <main+0x6e0>
    173c:	00e00513          	li	a0,14
    1740:	aa1ff06f          	j	11e0 <main+0x17c>
    1744:	05010613          	addi	a2,sp,80
    1748:	04810593          	addi	a1,sp,72
    174c:	06010513          	addi	a0,sp,96
    1750:	268010ef          	jal	ra,29b8 <benchmark_screen>
    1754:	0a8000ef          	jal	ra,17fc <flush>
    1758:	05810693          	addi	a3,sp,88
    175c:	00900613          	li	a2,9
    1760:	06010593          	addi	a1,sp,96
    1764:	f8103537          	lui	a0,0xf8103
    1768:	04012c23          	sw	zero,88(sp)
    176c:	04012e23          	sw	zero,92(sp)
    1770:	721000ef          	jal	ra,2690 <frame_publish_cpu>
    1774:	00050663          	beqz	a0,1780 <main+0x71c>
    1778:	00f00513          	li	a0,15
    177c:	a65ff06f          	j	11e0 <main+0x17c>
    1780:	09010613          	addi	a2,sp,144
    1784:	05810593          	addi	a1,sp,88
    1788:	f8103537          	lui	a0,0xf8103
    178c:	7cd000ef          	jal	ra,2758 <frame_reclaim>
    1790:	fe0508e3          	beqz	a0,1780 <main+0x71c>
    1794:	00054663          	bltz	a0,17a0 <main+0x73c>
    1798:	09812783          	lw	a5,152(sp)
    179c:	00078663          	beqz	a5,17a8 <main+0x744>
    17a0:	01200513          	li	a0,18
    17a4:	a3dff06f          	j	11e0 <main+0x17c>
    17a8:	f8101737          	lui	a4,0xf8101
    17ac:	05c72683          	lw	a3,92(a4) # f810105c <__freertos_irq_stack_top+0xf80fb31c>
    17b0:	00a007b7          	lui	a5,0xa00
    17b4:	02d7a223          	sw	a3,36(a5) # a00024 <__freertos_irq_stack_top+0x9fa2e4>
    17b8:	06072703          	lw	a4,96(a4)
    17bc:	02e7a423          	sw	a4,40(a5)
    17c0:	06012703          	lw	a4,96(sp)
    17c4:	02e7a623          	sw	a4,44(a5)
    17c8:	0247a703          	lw	a4,36(a5)
    17cc:	00071663          	bnez	a4,17d8 <main+0x774>
    17d0:	0287a703          	lw	a4,40(a5)
    17d4:	00070663          	beqz	a4,17e0 <main+0x77c>
    17d8:	01300513          	li	a0,19
    17dc:	a05ff06f          	j	11e0 <main+0x17c>
    17e0:	00200713          	li	a4,2
    17e4:	00e7a423          	sw	a4,8(a5)
    17e8:	014000ef          	jal	ra,17fc <flush>
    17ec:	00003537          	lui	a0,0x3
    17f0:	65050513          	addi	a0,a0,1616 # 3650 <_data+0xa8>
    17f4:	034000ef          	jal	ra,1828 <bsp_printf>
    17f8:	0000006f          	j	17f8 <main+0x794>

000017fc <flush>:
    17fc:	0ff0000f          	fence
    1800:	0000500f          	.word	0x0000500f
    1804:	0ff0000f          	fence
    1808:	00008067          	ret

0000180c <_putchar>:
    180c:	f8010737          	lui	a4,0xf8010
    1810:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf800a2c4>
    1814:	0107d793          	srli	a5,a5,0x10
    1818:	0ff7f793          	zext.b	a5,a5
    181c:	fe078ae3          	beqz	a5,1810 <_putchar+0x4>
    1820:	00a72023          	sw	a0,0(a4)
    1824:	00008067          	ret

00001828 <bsp_printf>:
    1828:	f8010113          	addi	sp,sp,-128
    182c:	06f12a23          	sw	a5,116(sp)
    1830:	06410793          	addi	a5,sp,100
    1834:	05212823          	sw	s2,80(sp)
    1838:	05312623          	sw	s3,76(sp)
    183c:	05412423          	sw	s4,72(sp)
    1840:	05512223          	sw	s5,68(sp)
    1844:	05612023          	sw	s6,64(sp)
    1848:	03712e23          	sw	s7,60(sp)
    184c:	04112e23          	sw	ra,92(sp)
    1850:	04812c23          	sw	s0,88(sp)
    1854:	04912a23          	sw	s1,84(sp)
    1858:	03812c23          	sw	s8,56(sp)
    185c:	03912a23          	sw	s9,52(sp)
    1860:	00050993          	mv	s3,a0
    1864:	06b12223          	sw	a1,100(sp)
    1868:	06c12423          	sw	a2,104(sp)
    186c:	06d12623          	sw	a3,108(sp)
    1870:	06e12823          	sw	a4,112(sp)
    1874:	07012c23          	sw	a6,120(sp)
    1878:	07112e23          	sw	a7,124(sp)
    187c:	00f12623          	sw	a5,12(sp)
    1880:	00000913          	li	s2,0
    1884:	06600a13          	li	s4,102
    1888:	07300a93          	li	s5,115
    188c:	07800b13          	li	s6,120
    1890:	06300b93          	li	s7,99
    1894:	012987b3          	add	a5,s3,s2
    1898:	0007c503          	lbu	a0,0(a5)
    189c:	02051c63          	bnez	a0,18d4 <bsp_printf+0xac>
    18a0:	05c12083          	lw	ra,92(sp)
    18a4:	05812403          	lw	s0,88(sp)
    18a8:	05412483          	lw	s1,84(sp)
    18ac:	05012903          	lw	s2,80(sp)
    18b0:	04c12983          	lw	s3,76(sp)
    18b4:	04812a03          	lw	s4,72(sp)
    18b8:	04412a83          	lw	s5,68(sp)
    18bc:	04012b03          	lw	s6,64(sp)
    18c0:	03c12b83          	lw	s7,60(sp)
    18c4:	03812c03          	lw	s8,56(sp)
    18c8:	03412c83          	lw	s9,52(sp)
    18cc:	08010113          	addi	sp,sp,128
    18d0:	00008067          	ret
    18d4:	02500793          	li	a5,37
    18d8:	0cf51463          	bne	a0,a5,19a0 <bsp_printf+0x178>
    18dc:	06400713          	li	a4,100
    18e0:	05800693          	li	a3,88
    18e4:	00190913          	addi	s2,s2,1
    18e8:	012987b3          	add	a5,s3,s2
    18ec:	0007c783          	lbu	a5,0(a5)
    18f0:	0c078863          	beqz	a5,19c0 <bsp_printf+0x198>
    18f4:	15478a63          	beq	a5,s4,1a48 <bsp_printf+0x220>
    18f8:	04fa6863          	bltu	s4,a5,1948 <bsp_printf+0x120>
    18fc:	09778a63          	beq	a5,s7,1990 <bsp_printf+0x168>
    1900:	0ce78a63          	beq	a5,a4,19d4 <bsp_printf+0x1ac>
    1904:	fed790e3          	bne	a5,a3,18e4 <bsp_printf+0xbc>
    1908:	00c12783          	lw	a5,12(sp)
    190c:	000034b7          	lui	s1,0x3
    1910:	01c00413          	li	s0,28
    1914:	0007ac83          	lw	s9,0(a5)
    1918:	00478713          	addi	a4,a5,4
    191c:	00e12623          	sw	a4,12(sp)
    1920:	5f448493          	addi	s1,s1,1524 # 35f4 <_data+0x4c>
    1924:	ffc00c13          	li	s8,-4
    1928:	008cd7b3          	srl	a5,s9,s0
    192c:	00f7f793          	andi	a5,a5,15
    1930:	00f487b3          	add	a5,s1,a5
    1934:	0007c503          	lbu	a0,0(a5)
    1938:	ffc40413          	addi	s0,s0,-4
    193c:	ed1ff0ef          	jal	ra,180c <_putchar>
    1940:	ff8414e3          	bne	s0,s8,1928 <bsp_printf+0x100>
    1944:	07c0006f          	j	19c0 <bsp_printf+0x198>
    1948:	07578063          	beq	a5,s5,19a8 <bsp_printf+0x180>
    194c:	f9679ce3          	bne	a5,s6,18e4 <bsp_printf+0xbc>
    1950:	00c12783          	lw	a5,12(sp)
    1954:	000034b7          	lui	s1,0x3
    1958:	01c00413          	li	s0,28
    195c:	0007ac83          	lw	s9,0(a5)
    1960:	00478713          	addi	a4,a5,4
    1964:	00e12623          	sw	a4,12(sp)
    1968:	60848493          	addi	s1,s1,1544 # 3608 <_data+0x60>
    196c:	ffc00c13          	li	s8,-4
    1970:	008cd7b3          	srl	a5,s9,s0
    1974:	00f7f793          	andi	a5,a5,15
    1978:	00f487b3          	add	a5,s1,a5
    197c:	0007c503          	lbu	a0,0(a5)
    1980:	ffc40413          	addi	s0,s0,-4
    1984:	e89ff0ef          	jal	ra,180c <_putchar>
    1988:	ff8414e3          	bne	s0,s8,1970 <bsp_printf+0x148>
    198c:	0340006f          	j	19c0 <bsp_printf+0x198>
    1990:	00c12783          	lw	a5,12(sp)
    1994:	0007c503          	lbu	a0,0(a5)
    1998:	00478713          	addi	a4,a5,4
    199c:	00e12623          	sw	a4,12(sp)
    19a0:	e6dff0ef          	jal	ra,180c <_putchar>
    19a4:	01c0006f          	j	19c0 <bsp_printf+0x198>
    19a8:	00c12783          	lw	a5,12(sp)
    19ac:	0007a403          	lw	s0,0(a5)
    19b0:	00478713          	addi	a4,a5,4
    19b4:	00e12623          	sw	a4,12(sp)
    19b8:	00044503          	lbu	a0,0(s0)
    19bc:	00051663          	bnez	a0,19c8 <bsp_printf+0x1a0>
    19c0:	00190913          	addi	s2,s2,1
    19c4:	ed1ff06f          	j	1894 <bsp_printf+0x6c>
    19c8:	00140413          	addi	s0,s0,1
    19cc:	e41ff0ef          	jal	ra,180c <_putchar>
    19d0:	fe9ff06f          	j	19b8 <bsp_printf+0x190>
    19d4:	00c12783          	lw	a5,12(sp)
    19d8:	0007a483          	lw	s1,0(a5)
    19dc:	00478713          	addi	a4,a5,4
    19e0:	00e12623          	sw	a4,12(sp)
    19e4:	0004d863          	bgez	s1,19f4 <bsp_printf+0x1cc>
    19e8:	02d00513          	li	a0,45
    19ec:	e21ff0ef          	jal	ra,180c <_putchar>
    19f0:	409004b3          	neg	s1,s1
    19f4:	01010413          	addi	s0,sp,16
    19f8:	00040c13          	mv	s8,s0
    19fc:	00a00713          	li	a4,10
    1a00:	00049e63          	bnez	s1,1a1c <bsp_printf+0x1f4>
    1a04:	01840c63          	beq	s0,s8,1a1c <bsp_printf+0x1f4>
    1a08:	fff44503          	lbu	a0,-1(s0)
    1a0c:	fff40413          	addi	s0,s0,-1
    1a10:	dfdff0ef          	jal	ra,180c <_putchar>
    1a14:	ff841ae3          	bne	s0,s8,1a08 <bsp_printf+0x1e0>
    1a18:	fa9ff06f          	j	19c0 <bsp_printf+0x198>
    1a1c:	02e4e7b3          	rem	a5,s1,a4
    1a20:	00140413          	addi	s0,s0,1
    1a24:	03078793          	addi	a5,a5,48
    1a28:	02e4c4b3          	div	s1,s1,a4
    1a2c:	fef40fa3          	sb	a5,-1(s0)
    1a30:	fd1ff06f          	j	1a00 <bsp_printf+0x1d8>
    1a34:	00140413          	addi	s0,s0,1
    1a38:	dd5ff0ef          	jal	ra,180c <_putchar>
    1a3c:	00044503          	lbu	a0,0(s0)
    1a40:	fe051ae3          	bnez	a0,1a34 <bsp_printf+0x20c>
    1a44:	f7dff06f          	j	19c0 <bsp_printf+0x198>
    1a48:	00003437          	lui	s0,0x3
    1a4c:	5a840413          	addi	s0,s0,1448 # 35a8 <_data>
    1a50:	fedff06f          	j	1a3c <bsp_printf+0x214>

00001a54 <fail>:
    1a54:	fe010113          	addi	sp,sp,-32
    1a58:	00112e23          	sw	ra,28(sp)
    1a5c:	00a007b7          	lui	a5,0xa00
    1a60:	00a7a623          	sw	a0,12(a5) # a0000c <__freertos_irq_stack_top+0x9fa2cc>
    1a64:	00a12623          	sw	a0,12(sp)
    1a68:	00300713          	li	a4,3
    1a6c:	00e7a423          	sw	a4,8(a5)
    1a70:	d8dff0ef          	jal	ra,17fc <flush>
    1a74:	00c12583          	lw	a1,12(sp)
    1a78:	00003537          	lui	a0,0x3
    1a7c:	61c50513          	addi	a0,a0,1564 # 361c <_data+0x74>
    1a80:	da9ff0ef          	jal	ra,1828 <bsp_printf>
    1a84:	0000006f          	j	1a84 <fail+0x30>

00001a88 <engine_set_source_window>:
    1a88:	00050793          	mv	a5,a0
    1a8c:	02c5fa63          	bgeu	a1,a2,1ac0 <engine_set_source_window+0x38>
    1a90:	10000737          	lui	a4,0x10000
    1a94:	ffe00513          	li	a0,-2
    1a98:	02c76663          	bltu	a4,a2,1ac4 <engine_set_source_window+0x3c>
    1a9c:	00c7a703          	lw	a4,12(a5)
    1aa0:	fff00513          	li	a0,-1
    1aa4:	00177713          	andi	a4,a4,1
    1aa8:	00071e63          	bnez	a4,1ac4 <engine_set_source_window+0x3c>
    1aac:	04b7a423          	sw	a1,72(a5)
    1ab0:	04c7a623          	sw	a2,76(a5)
    1ab4:	0ff0000f          	fence
    1ab8:	00000513          	li	a0,0
    1abc:	00008067          	ret
    1ac0:	ffe00513          	li	a0,-2
    1ac4:	00008067          	ret

00001ac8 <engine_cache_configure>:
    1ac8:	00d66733          	or	a4,a2,a3
    1acc:	00050793          	mv	a5,a0
    1ad0:	00b76733          	or	a4,a4,a1
    1ad4:	00100513          	li	a0,1
    1ad8:	02e56a63          	bltu	a0,a4,1b0c <engine_cache_configure+0x44>
    1adc:	00c7a703          	lw	a4,12(a5)
    1ae0:	fff00513          	li	a0,-1
    1ae4:	00177713          	andi	a4,a4,1
    1ae8:	02071463          	bnez	a4,1b10 <engine_cache_configure+0x48>
    1aec:	00161613          	slli	a2,a2,0x1
    1af0:	00b665b3          	or	a1,a2,a1
    1af4:	00269693          	slli	a3,a3,0x2
    1af8:	00d5e5b3          	or	a1,a1,a3
    1afc:	0ab7a423          	sw	a1,168(a5)
    1b00:	0ff0000f          	fence
    1b04:	00000513          	li	a0,0
    1b08:	00008067          	ret
    1b0c:	ffe00513          	li	a0,-2
    1b10:	00008067          	ret

00001b14 <display_configure>:
    1b14:	00050813          	mv	a6,a0
    1b18:	00052503          	lw	a0,0(a0)
    1b1c:	445357b7          	lui	a5,0x44535
    1b20:	03178793          	addi	a5,a5,49 # 44535031 <__freertos_irq_stack_top+0x4452f2f1>
    1b24:	0cf51a63          	bne	a0,a5,1bf8 <display_configure+0xe4>
    1b28:	00482883          	lw	a7,4(a6) # a00004 <__freertos_irq_stack_top+0x9fa2c4>
    1b2c:	000307b7          	lui	a5,0x30
    1b30:	ffd00513          	li	a0,-3
    1b34:	0cf89863          	bne	a7,a5,1c04 <display_configure+0xf0>
    1b38:	00882783          	lw	a5,8(a6)
    1b3c:	ffe00513          	li	a0,-2
    1b40:	0017f893          	andi	a7,a5,1
    1b44:	0c089063          	bnez	a7,1c04 <display_configure+0xf0>
    1b48:	0087f793          	andi	a5,a5,8
    1b4c:	fff00513          	li	a0,-1
    1b50:	0a079a63          	bnez	a5,1c04 <display_configure+0xf0>
    1b54:	00c82783          	lw	a5,12(a6)
    1b58:	01082883          	lw	a7,16(a6)
    1b5c:	ffe00513          	li	a0,-2
    1b60:	0a078263          	beqz	a5,1c04 <display_configure+0xf0>
    1b64:	0a088063          	beqz	a7,1c04 <display_configure+0xf0>
    1b68:	00d66333          	or	t1,a2,a3
    1b6c:	00b36333          	or	t1,t1,a1
    1b70:	00f37313          	andi	t1,t1,15
    1b74:	08031863          	bnez	t1,1c04 <display_configure+0xf0>
    1b78:	00179793          	slli	a5,a5,0x1
    1b7c:	08f6e463          	bltu	a3,a5,1c04 <display_configure+0xf0>
    1b80:	fff88893          	addi	a7,a7,-1
    1b84:	02d88533          	mul	a0,a7,a3
    1b88:	02d8b8b3          	mulhu	a7,a7,a3
    1b8c:	00f507b3          	add	a5,a0,a5
    1b90:	00a7b533          	sltu	a0,a5,a0
    1b94:	01150533          	add	a0,a0,a7
    1b98:	00f588b3          	add	a7,a1,a5
    1b9c:	00b8be33          	sltu	t3,a7,a1
    1ba0:	00f607b3          	add	a5,a2,a5
    1ba4:	00ae0e33          	add	t3,t3,a0
    1ba8:	00c7b333          	sltu	t1,a5,a2
    1bac:	00a30533          	add	a0,t1,a0
    1bb0:	040e1863          	bnez	t3,1c00 <display_configure+0xec>
    1bb4:	10000337          	lui	t1,0x10000
    1bb8:	05136463          	bltu	t1,a7,1c00 <display_configure+0xec>
    1bbc:	04051263          	bnez	a0,1c00 <display_configure+0xec>
    1bc0:	04f36063          	bltu	t1,a5,1c00 <display_configure+0xec>
    1bc4:	01167663          	bgeu	a2,a7,1bd0 <display_configure+0xbc>
    1bc8:	ffe00513          	li	a0,-2
    1bcc:	02f5ec63          	bltu	a1,a5,1c04 <display_configure+0xf0>
    1bd0:	00b82a23          	sw	a1,20(a6)
    1bd4:	00c82c23          	sw	a2,24(a6)
    1bd8:	00d82e23          	sw	a3,28(a6)
    1bdc:	02e82023          	sw	a4,32(a6)
    1be0:	0ff0000f          	fence
    1be4:	00100793          	li	a5,1
    1be8:	02f82223          	sw	a5,36(a6)
    1bec:	0ff0000f          	fence
    1bf0:	00000513          	li	a0,0
    1bf4:	00008067          	ret
    1bf8:	ffd00513          	li	a0,-3
    1bfc:	00008067          	ret
    1c00:	ffe00513          	li	a0,-2
    1c04:	00008067          	ret

00001c08 <display_config_poll>:
    1c08:	00852783          	lw	a5,8(a0)
    1c0c:	0087f713          	andi	a4,a5,8
    1c10:	00071c63          	bnez	a4,1c28 <display_config_poll+0x20>
    1c14:	0107f713          	andi	a4,a5,16
    1c18:	ffe00513          	li	a0,-2
    1c1c:	00071863          	bnez	a4,1c2c <display_config_poll+0x24>
    1c20:	0017f513          	andi	a0,a5,1
    1c24:	00008067          	ret
    1c28:	00000513          	li	a0,0
    1c2c:	00008067          	ret

00001c30 <display_acquire_back_cpu>:
    1c30:	00050793          	mv	a5,a0
    1c34:	04058463          	beqz	a1,1c7c <display_acquire_back_cpu+0x4c>
    1c38:	00852703          	lw	a4,8(a0)
    1c3c:	ffe00513          	li	a0,-2
    1c40:	00177693          	andi	a3,a4,1
    1c44:	02068e63          	beqz	a3,1c80 <display_acquire_back_cpu+0x50>
    1c48:	00277713          	andi	a4,a4,2
    1c4c:	fff00513          	li	a0,-1
    1c50:	02070863          	beqz	a4,1c80 <display_acquire_back_cpu+0x50>
    1c54:	0287a703          	lw	a4,40(a5) # 30028 <__freertos_irq_stack_top+0x2a2e8>
    1c58:	00000513          	li	a0,0
    1c5c:	00e5a023          	sw	a4,0(a1) # f8101000 <__freertos_irq_stack_top+0xf80fb2c0>
    1c60:	00c7a703          	lw	a4,12(a5)
    1c64:	00e5a223          	sw	a4,4(a1)
    1c68:	0107a703          	lw	a4,16(a5)
    1c6c:	00e5a423          	sw	a4,8(a1)
    1c70:	01c7a783          	lw	a5,28(a5)
    1c74:	00f5a623          	sw	a5,12(a1)
    1c78:	00008067          	ret
    1c7c:	ffe00513          	li	a0,-2
    1c80:	00008067          	ret

00001c84 <engine_build_tiles>:
    1c84:	f9010113          	addi	sp,sp,-112
    1c88:	05812423          	sw	s8,72(sp)
    1c8c:	00070c13          	mv	s8,a4
    1c90:	08012703          	lw	a4,128(sp)
    1c94:	05512a23          	sw	s5,84(sp)
    1c98:	05612823          	sw	s6,80(sp)
    1c9c:	05712623          	sw	s7,76(sp)
    1ca0:	05912223          	sw	s9,68(sp)
    1ca4:	06112623          	sw	ra,108(sp)
    1ca8:	06812423          	sw	s0,104(sp)
    1cac:	06912223          	sw	s1,100(sp)
    1cb0:	07212023          	sw	s2,96(sp)
    1cb4:	05312e23          	sw	s3,92(sp)
    1cb8:	05412c23          	sw	s4,88(sp)
    1cbc:	05a12023          	sw	s10,64(sp)
    1cc0:	03b12e23          	sw	s11,60(sp)
    1cc4:	00a12223          	sw	a0,4(sp)
    1cc8:	00b12623          	sw	a1,12(sp)
    1ccc:	01012423          	sw	a6,8(sp)
    1cd0:	00078c93          	mv	s9,a5
    1cd4:	07812a83          	lw	s5,120(sp)
    1cd8:	07c12783          	lw	a5,124(sp)
    1cdc:	08412b03          	lw	s6,132(sp)
    1ce0:	08812b83          	lw	s7,136(sp)
    1ce4:	04071263          	bnez	a4,1d28 <engine_build_tiles+0xa4>
    1ce8:	ffe00513          	li	a0,-2
    1cec:	06c12083          	lw	ra,108(sp)
    1cf0:	06812403          	lw	s0,104(sp)
    1cf4:	06412483          	lw	s1,100(sp)
    1cf8:	06012903          	lw	s2,96(sp)
    1cfc:	05c12983          	lw	s3,92(sp)
    1d00:	05812a03          	lw	s4,88(sp)
    1d04:	05412a83          	lw	s5,84(sp)
    1d08:	05012b03          	lw	s6,80(sp)
    1d0c:	04c12b83          	lw	s7,76(sp)
    1d10:	04812c03          	lw	s8,72(sp)
    1d14:	04412c83          	lw	s9,68(sp)
    1d18:	04012d03          	lw	s10,64(sp)
    1d1c:	03c12d83          	lw	s11,60(sp)
    1d20:	07010113          	addi	sp,sp,112
    1d24:	00008067          	ret
    1d28:	08012703          	lw	a4,128(sp)
    1d2c:	00060413          	mv	s0,a2
    1d30:	00068a13          	mv	s4,a3
    1d34:	00072023          	sw	zero,0(a4) # 10000000 <__freertos_irq_stack_top+0xfffa2c0>
    1d38:	000b0463          	beqz	s6,1d40 <engine_build_tiles+0xbc>
    1d3c:	000b2023          	sw	zero,0(s6)
    1d40:	00010737          	lui	a4,0x10
    1d44:	fffc0693          	addi	a3,s8,-1
    1d48:	ffe70713          	addi	a4,a4,-2 # fffe <__freertos_irq_stack_top+0xa2be>
    1d4c:	f8d76ee3          	bltu	a4,a3,1ce8 <engine_build_tiles+0x64>
    1d50:	fffc8693          	addi	a3,s9,-1
    1d54:	f8d76ae3          	bltu	a4,a3,1ce8 <engine_build_tiles+0x64>
    1d58:	000a0863          	beqz	s4,1d68 <engine_build_tiles+0xe4>
    1d5c:	00412703          	lw	a4,4(sp)
    1d60:	f80704e3          	beqz	a4,1ce8 <engine_build_tiles+0x64>
    1d64:	f80402e3          	beqz	s0,1ce8 <engine_build_tiles+0x64>
    1d68:	00812703          	lw	a4,8(sp)
    1d6c:	f6070ee3          	beqz	a4,1ce8 <engine_build_tiles+0x64>
    1d70:	f60a8ce3          	beqz	s5,1ce8 <engine_build_tiles+0x64>
    1d74:	07412703          	lw	a4,116(sp)
    1d78:	00070663          	beqz	a4,1d84 <engine_build_tiles+0x100>
    1d7c:	07012703          	lw	a4,112(sp)
    1d80:	f60704e3          	beqz	a4,1ce8 <engine_build_tiles+0x64>
    1d84:	03fc0993          	addi	s3,s8,63
    1d88:	03fc8493          	addi	s1,s9,63
    1d8c:	0069d993          	srli	s3,s3,0x6
    1d90:	0064d493          	srli	s1,s1,0x6
    1d94:	033484b3          	mul	s1,s1,s3
    1d98:	f498e8e3          	bltu	a7,s1,1ce8 <engine_build_tiles+0x64>
    1d9c:	f497e6e3          	bltu	a5,s1,1ce8 <engine_build_tiles+0x64>
    1da0:	409787b3          	sub	a5,a5,s1
    1da4:	0017d793          	srli	a5,a5,0x1
    1da8:	f547e0e3          	bltu	a5,s4,1ce8 <engine_build_tiles+0x64>
    1dac:	00249913          	slli	s2,s1,0x2
    1db0:	012a8933          	add	s2,s5,s2
    1db4:	00000d13          	li	s10,0
    1db8:	01f00d93          	li	s11,31
    1dbc:	002d1793          	slli	a5,s10,0x2
    1dc0:	00fa87b3          	add	a5,s5,a5
    1dc4:	0007a023          	sw	zero,0(a5)
    1dc8:	000b8a63          	beqz	s7,1ddc <engine_build_tiles+0x158>
    1dcc:	01fd7793          	andi	a5,s10,31
    1dd0:	01b79663          	bne	a5,s11,1ddc <engine_build_tiles+0x158>
    1dd4:	08c12503          	lw	a0,140(sp)
    1dd8:	000b80e7          	jalr	s7
    1ddc:	001d0d13          	addi	s10,s10,1
    1de0:	fda49ee3          	bne	s1,s10,1dbc <engine_build_tiles+0x138>
    1de4:	039c0733          	mul	a4,s8,s9
    1de8:	00000d93          	li	s11,0
    1dec:	039c37b3          	mulhu	a5,s8,s9
    1df0:	02e12423          	sw	a4,40(sp)
    1df4:	02f12623          	sw	a5,44(sp)
    1df8:	000b0463          	beqz	s6,1e00 <engine_build_tiles+0x17c>
    1dfc:	02810d93          	addi	s11,sp,40
    1e00:	00090793          	mv	a5,s2
    1e04:	00000893          	li	a7,0
    1e08:	00000d13          	li	s10,0
    1e0c:	00000713          	li	a4,0
    1e10:	00000313          	li	t1,0
    1e14:	00100813          	li	a6,1
    1e18:	01f00e13          	li	t3,31
    1e1c:	074d1e63          	bne	s10,s4,1e98 <engine_build_tiles+0x214>
    1e20:	00812403          	lw	s0,8(sp)
    1e24:	000a8d13          	mv	s10,s5
    1e28:	00000c93          	li	s9,0
    1e2c:	00000c13          	li	s8,0
    1e30:	01f00d93          	li	s11,31
    1e34:	01842023          	sw	s8,0(s0)
    1e38:	000d2783          	lw	a5,0(s10)
    1e3c:	00f42223          	sw	a5,4(s0)
    1e40:	018d2023          	sw	s8,0(s10)
    1e44:	00fc0c33          	add	s8,s8,a5
    1e48:	000b8a63          	beqz	s7,1e5c <engine_build_tiles+0x1d8>
    1e4c:	01fcf793          	andi	a5,s9,31
    1e50:	01b79663          	bne	a5,s11,1e5c <engine_build_tiles+0x1d8>
    1e54:	08c12503          	lw	a0,140(sp)
    1e58:	000b80e7          	jalr	s7
    1e5c:	001c8c93          	addi	s9,s9,1
    1e60:	00840413          	addi	s0,s0,8
    1e64:	004d0d13          	addi	s10,s10,4
    1e68:	fd9496e3          	bne	s1,s9,1e34 <engine_build_tiles+0x1b0>
    1e6c:	000104b7          	lui	s1,0x10
    1e70:	00000413          	li	s0,0
    1e74:	fff00d13          	li	s10,-1
    1e78:	fff48493          	addi	s1,s1,-1 # ffff <__freertos_irq_stack_top+0xa2bf>
    1e7c:	01f00c93          	li	s9,31
    1e80:	2b441063          	bne	s0,s4,2120 <engine_build_tiles+0x49c>
    1e84:	08012783          	lw	a5,128(sp)
    1e88:	0187a023          	sw	s8,0(a5)
    1e8c:	320b1263          	bnez	s6,21b0 <engine_build_tiles+0x52c>
    1e90:	00000513          	li	a0,0
    1e94:	e59ff06f          	j	1cec <engine_build_tiles+0x68>
    1e98:	000d0863          	beqz	s10,1ea8 <engine_build_tiles+0x224>
    1e9c:	00842603          	lw	a2,8(s0)
    1ea0:	ff842683          	lw	a3,-8(s0)
    1ea4:	e4d662e3          	bltu	a2,a3,1ce8 <engine_build_tiles+0x64>
    1ea8:	00445683          	lhu	a3,4(s0)
    1eac:	00c12603          	lw	a2,12(sp)
    1eb0:	e2c6fce3          	bgeu	a3,a2,1ce8 <engine_build_tiles+0x64>
    1eb4:	00744283          	lbu	t0,7(s0)
    1eb8:	e25868e3          	bltu	a6,t0,1ce8 <engine_build_tiles+0x64>
    1ebc:	00412603          	lw	a2,4(sp)
    1ec0:	00569513          	slli	a0,a3,0x5
    1ec4:	00a60533          	add	a0,a2,a0
    1ec8:	00855583          	lhu	a1,8(a0)
    1ecc:	18de6663          	bltu	t3,a3,2058 <engine_build_tiles+0x3d4>
    1ed0:	00d816b3          	sll	a3,a6,a3
    1ed4:	0116f633          	and	a2,a3,a7
    1ed8:	04061c63          	bnez	a2,1f30 <engine_build_tiles+0x2ac>
    1edc:	e00586e3          	beqz	a1,1ce8 <engine_build_tiles+0x64>
    1ee0:	00a55603          	lhu	a2,10(a0)
    1ee4:	e00602e3          	beqz	a2,1ce8 <engine_build_tiles+0x64>
    1ee8:	00e54603          	lbu	a2,14(a0)
    1eec:	00300e93          	li	t4,3
    1ef0:	deceece3          	bltu	t4,a2,1ce8 <engine_build_tiles+0x64>
    1ef4:	00052603          	lw	a2,0(a0)
    1ef8:	07f67613          	andi	a2,a2,127
    1efc:	de0616e3          	bnez	a2,1ce8 <engine_build_tiles+0x64>
    1f00:	00452603          	lw	a2,4(a0)
    1f04:	00f67e93          	andi	t4,a2,15
    1f08:	de0e90e3          	bnez	t4,1ce8 <engine_build_tiles+0x64>
    1f0c:	00159e93          	slli	t4,a1,0x1
    1f10:	ddd66ce3          	bltu	a2,t4,1ce8 <engine_build_tiles+0x64>
    1f14:	01452603          	lw	a2,20(a0)
    1f18:	dc0618e3          	bnez	a2,1ce8 <engine_build_tiles+0x64>
    1f1c:	01852603          	lw	a2,24(a0)
    1f20:	dc0614e3          	bnez	a2,1ce8 <engine_build_tiles+0x64>
    1f24:	01c52603          	lw	a2,28(a0)
    1f28:	dc0610e3          	bnez	a2,1ce8 <engine_build_tiles+0x64>
    1f2c:	00d8e8b3          	or	a7,a7,a3
    1f30:	00041603          	lh	a2,0(s0)
    1f34:	00241f03          	lh	t5,2(s0)
    1f38:	00060e93          	mv	t4,a2
    1f3c:	00065463          	bgez	a2,1f44 <engine_build_tiles+0x2c0>
    1f40:	00000e93          	li	t4,0
    1f44:	000f0693          	mv	a3,t5
    1f48:	000f5463          	bgez	t5,1f50 <engine_build_tiles+0x2cc>
    1f4c:	00000693          	li	a3,0
    1f50:	00c585b3          	add	a1,a1,a2
    1f54:	00bc5463          	bge	s8,a1,1f5c <engine_build_tiles+0x2d8>
    1f58:	000c0593          	mv	a1,s8
    1f5c:	00a55603          	lhu	a2,10(a0)
    1f60:	01e60633          	add	a2,a2,t5
    1f64:	00ccd463          	bge	s9,a2,1f6c <engine_build_tiles+0x2e8>
    1f68:	000c8613          	mv	a2,s9
    1f6c:	040d8263          	beqz	s11,1fb0 <engine_build_tiles+0x32c>
    1f70:	0ebedc63          	bge	t4,a1,2068 <engine_build_tiles+0x3e4>
    1f74:	0ec6da63          	bge	a3,a2,2068 <engine_build_tiles+0x3e4>
    1f78:	41d58f33          	sub	t5,a1,t4
    1f7c:	40d603b3          	sub	t2,a2,a3
    1f80:	027f0fb3          	mul	t6,t5,t2
    1f84:	027f13b3          	mulh	t2,t5,t2
    1f88:	000daf03          	lw	t5,0(s11)
    1f8c:	01ff0fb3          	add	t6,t5,t6
    1f90:	01efbf33          	sltu	t5,t6,t5
    1f94:	01e12823          	sw	t5,16(sp)
    1f98:	004daf03          	lw	t5,4(s11)
    1f9c:	01fda023          	sw	t6,0(s11)
    1fa0:	007f03b3          	add	t2,t5,t2
    1fa4:	01012f03          	lw	t5,16(sp)
    1fa8:	007f0f33          	add	t5,t5,t2
    1fac:	01eda223          	sw	t5,4(s11)
    1fb0:	0a028863          	beqz	t0,2060 <engine_build_tiles+0x3dc>
    1fb4:	00644f03          	lbu	t5,6(s0)
    1fb8:	0abed863          	bge	t4,a1,2068 <engine_build_tiles+0x3e4>
    1fbc:	0ac6d663          	bge	a3,a2,2068 <engine_build_tiles+0x3e4>
    1fc0:	00e54503          	lbu	a0,14(a0)
    1fc4:	00257513          	andi	a0,a0,2
    1fc8:	00050463          	beqz	a0,1fd0 <engine_build_tiles+0x34c>
    1fcc:	080f0e63          	beqz	t5,2068 <engine_build_tiles+0x3e4>
    1fd0:	fff58593          	addi	a1,a1,-1
    1fd4:	0065d593          	srli	a1,a1,0x6
    1fd8:	0066d513          	srli	a0,a3,0x6
    1fdc:	006ede93          	srli	t4,t4,0x6
    1fe0:	fff60613          	addi	a2,a2,-1 # f80fffff <__freertos_irq_stack_top+0xf80fa2bf>
    1fe4:	01059693          	slli	a3,a1,0x10
    1fe8:	00665613          	srli	a2,a2,0x6
    1fec:	01d6e6b3          	or	a3,a3,t4
    1ff0:	00d7a023          	sw	a3,0(a5)
    1ff4:	41d80fb3          	sub	t6,a6,t4
    1ff8:	01061693          	slli	a3,a2,0x10
    1ffc:	40a80f33          	sub	t5,a6,a0
    2000:	00cf0f33          	add	t5,t5,a2
    2004:	00a6e6b3          	or	a3,a3,a0
    2008:	00bf8fb3          	add	t6,t6,a1
    200c:	00d7a223          	sw	a3,4(a5)
    2010:	03ef86b3          	mul	a3,t6,t5
    2014:	03efbfb3          	mulhu	t6,t6,t5
    2018:	00d706b3          	add	a3,a4,a3
    201c:	00e6bf33          	sltu	t5,a3,a4
    2020:	00068713          	mv	a4,a3
    2024:	01f30fb3          	add	t6,t1,t6
    2028:	01ff0333          	add	t1,t5,t6
    202c:	18031e63          	bnez	t1,21c8 <engine_build_tiles+0x544>
    2030:	07412683          	lw	a3,116(sp)
    2034:	18e6ea63          	bltu	a3,a4,21c8 <engine_build_tiles+0x544>
    2038:	02a982b3          	mul	t0,s3,a0
    203c:	002e9f93          	slli	t6,t4,0x2
    2040:	01fa8fb3          	add	t6,s5,t6
    2044:	08a66e63          	bltu	a2,a0,20e0 <engine_build_tiles+0x45c>
    2048:	00229693          	slli	a3,t0,0x2
    204c:	01f686b3          	add	a3,a3,t6
    2050:	000e8f13          	mv	t5,t4
    2054:	07c0006f          	j	20d0 <engine_build_tiles+0x44c>
    2058:	00000693          	li	a3,0
    205c:	e81ff06f          	j	1edc <engine_build_tiles+0x258>
    2060:	00f54f03          	lbu	t5,15(a0)
    2064:	f55ff06f          	j	1fb8 <engine_build_tiles+0x334>
    2068:	fff00693          	li	a3,-1
    206c:	00d7a023          	sw	a3,0(a5)
    2070:	020b8e63          	beqz	s7,20ac <engine_build_tiles+0x428>
    2074:	01fd7693          	andi	a3,s10,31
    2078:	03c69a63          	bne	a3,t3,20ac <engine_build_tiles+0x428>
    207c:	08c12503          	lw	a0,140(sp)
    2080:	00612e23          	sw	t1,28(sp)
    2084:	00e12c23          	sw	a4,24(sp)
    2088:	01112a23          	sw	a7,20(sp)
    208c:	00f12823          	sw	a5,16(sp)
    2090:	000b80e7          	jalr	s7
    2094:	01012783          	lw	a5,16(sp)
    2098:	01412883          	lw	a7,20(sp)
    209c:	01812703          	lw	a4,24(sp)
    20a0:	01c12303          	lw	t1,28(sp)
    20a4:	00100813          	li	a6,1
    20a8:	01f00e13          	li	t3,31
    20ac:	001d0d13          	addi	s10,s10,1
    20b0:	00878793          	addi	a5,a5,8
    20b4:	01040413          	addi	s0,s0,16
    20b8:	d65ff06f          	j	1e1c <engine_build_tiles+0x198>
    20bc:	0006a383          	lw	t2,0(a3)
    20c0:	001f0f13          	addi	t5,t5,1
    20c4:	00468693          	addi	a3,a3,4
    20c8:	00138393          	addi	t2,t2,1
    20cc:	fe76ae23          	sw	t2,-4(a3)
    20d0:	ffe5f6e3          	bgeu	a1,t5,20bc <engine_build_tiles+0x438>
    20d4:	00150513          	addi	a0,a0,1
    20d8:	013282b3          	add	t0,t0,s3
    20dc:	f69ff06f          	j	2044 <engine_build_tiles+0x3c0>
    20e0:	fc0b86e3          	beqz	s7,20ac <engine_build_tiles+0x428>
    20e4:	01fd7693          	andi	a3,s10,31
    20e8:	fdc692e3          	bne	a3,t3,20ac <engine_build_tiles+0x428>
    20ec:	08c12503          	lw	a0,140(sp)
    20f0:	00612e23          	sw	t1,28(sp)
    20f4:	00e12c23          	sw	a4,24(sp)
    20f8:	01112a23          	sw	a7,20(sp)
    20fc:	00f12823          	sw	a5,16(sp)
    2100:	000b80e7          	jalr	s7
    2104:	01c12303          	lw	t1,28(sp)
    2108:	01812703          	lw	a4,24(sp)
    210c:	01412883          	lw	a7,20(sp)
    2110:	01012783          	lw	a5,16(sp)
    2114:	01f00e13          	li	t3,31
    2118:	00100813          	li	a6,1
    211c:	f91ff06f          	j	20ac <engine_build_tiles+0x428>
    2120:	00092703          	lw	a4,0(s2)
    2124:	03a71263          	bne	a4,s10,2148 <engine_build_tiles+0x4c4>
    2128:	000b8a63          	beqz	s7,213c <engine_build_tiles+0x4b8>
    212c:	01f47793          	andi	a5,s0,31
    2130:	01979663          	bne	a5,s9,213c <engine_build_tiles+0x4b8>
    2134:	08c12503          	lw	a0,140(sp)
    2138:	000b80e7          	jalr	s7
    213c:	00140413          	addi	s0,s0,1
    2140:	00890913          	addi	s2,s2,8
    2144:	d3dff06f          	j	1e80 <engine_build_tiles+0x1fc>
    2148:	00492783          	lw	a5,4(s2)
    214c:	009778b3          	and	a7,a4,s1
    2150:	00289513          	slli	a0,a7,0x2
    2154:	0097f6b3          	and	a3,a5,s1
    2158:	02d98833          	mul	a6,s3,a3
    215c:	01075313          	srli	t1,a4,0x10
    2160:	0107d613          	srli	a2,a5,0x10
    2164:	00aa8533          	add	a0,s5,a0
    2168:	fcd660e3          	bltu	a2,a3,2128 <engine_build_tiles+0x4a4>
    216c:	00281793          	slli	a5,a6,0x2
    2170:	00a787b3          	add	a5,a5,a0
    2174:	00088593          	mv	a1,a7
    2178:	0280006f          	j	21a0 <engine_build_tiles+0x51c>
    217c:	0007a703          	lw	a4,0(a5)
    2180:	00158593          	addi	a1,a1,1
    2184:	00478793          	addi	a5,a5,4
    2188:	00170e13          	addi	t3,a4,1
    218c:	ffc7ae23          	sw	t3,-4(a5)
    2190:	07012e03          	lw	t3,112(sp)
    2194:	00271713          	slli	a4,a4,0x2
    2198:	00ee0733          	add	a4,t3,a4
    219c:	00872023          	sw	s0,0(a4)
    21a0:	fcb37ee3          	bgeu	t1,a1,217c <engine_build_tiles+0x4f8>
    21a4:	00168693          	addi	a3,a3,1
    21a8:	01380833          	add	a6,a6,s3
    21ac:	fbdff06f          	j	2168 <engine_build_tiles+0x4e4>
    21b0:	02c12703          	lw	a4,44(sp)
    21b4:	02812783          	lw	a5,40(sp)
    21b8:	00070463          	beqz	a4,21c0 <engine_build_tiles+0x53c>
    21bc:	fff00793          	li	a5,-1
    21c0:	00fb2023          	sw	a5,0(s6)
    21c4:	ccdff06f          	j	1e90 <engine_build_tiles+0x20c>
    21c8:	ffc00513          	li	a0,-4
    21cc:	b21ff06f          	j	1cec <engine_build_tiles+0x68>

000021d0 <software_render>:
    21d0:	04051463          	bnez	a0,2218 <software_render+0x48>
    21d4:	ffe00513          	li	a0,-2
    21d8:	00008067          	ret
    21dc:	ffe00513          	li	a0,-2
    21e0:	03c12403          	lw	s0,60(sp)
    21e4:	03812483          	lw	s1,56(sp)
    21e8:	03412903          	lw	s2,52(sp)
    21ec:	03012983          	lw	s3,48(sp)
    21f0:	02c12a03          	lw	s4,44(sp)
    21f4:	02812a83          	lw	s5,40(sp)
    21f8:	02412b03          	lw	s6,36(sp)
    21fc:	02012b83          	lw	s7,32(sp)
    2200:	01c12c03          	lw	s8,28(sp)
    2204:	01812c83          	lw	s9,24(sp)
    2208:	01412d03          	lw	s10,20(sp)
    220c:	01012d83          	lw	s11,16(sp)
    2210:	04010113          	addi	sp,sp,64
    2214:	00008067          	ret
    2218:	00452e83          	lw	t4,4(a0)
    221c:	fa0e8ce3          	beqz	t4,21d4 <software_render+0x4>
    2220:	fc010113          	addi	sp,sp,-64
    2224:	02912c23          	sw	s1,56(sp)
    2228:	00852483          	lw	s1,8(a0)
    222c:	02812e23          	sw	s0,60(sp)
    2230:	03212a23          	sw	s2,52(sp)
    2234:	03312823          	sw	s3,48(sp)
    2238:	03412623          	sw	s4,44(sp)
    223c:	03512423          	sw	s5,40(sp)
    2240:	03612223          	sw	s6,36(sp)
    2244:	03712023          	sw	s7,32(sp)
    2248:	01812e23          	sw	s8,28(sp)
    224c:	01912c23          	sw	s9,24(sp)
    2250:	01a12a23          	sw	s10,20(sp)
    2254:	01b12823          	sw	s11,16(sp)
    2258:	f80482e3          	beqz	s1,21dc <software_render+0xc>
    225c:	00c52903          	lw	s2,12(a0)
    2260:	001e9793          	slli	a5,t4,0x1
    2264:	f6f96ce3          	bltu	s2,a5,21dc <software_render+0xc>
    2268:	01052783          	lw	a5,16(a0)
    226c:	00f12623          	sw	a5,12(sp)
    2270:	01852783          	lw	a5,24(a0)
    2274:	00f12223          	sw	a5,4(sp)
    2278:	02f54783          	lbu	a5,47(a0)
    227c:	02078263          	beqz	a5,22a0 <software_render+0xd0>
    2280:	01c52783          	lw	a5,28(a0)
    2284:	00000413          	li	s0,0
    2288:	0ff00993          	li	s3,255
    228c:	00f12423          	sw	a5,8(sp)
    2290:	00812783          	lw	a5,8(sp)
    2294:	04879063          	bne	a5,s0,22d4 <software_render+0x104>
    2298:	00000513          	li	a0,0
    229c:	f45ff06f          	j	21e0 <software_render+0x10>
    22a0:	00052683          	lw	a3,0(a0)
    22a4:	00000713          	li	a4,0
    22a8:	00000793          	li	a5,0
    22ac:	02c55583          	lhu	a1,44(a0)
    22b0:	00179613          	slli	a2,a5,0x1
    22b4:	00d60633          	add	a2,a2,a3
    22b8:	00b61023          	sh	a1,0(a2)
    22bc:	00178793          	addi	a5,a5,1
    22c0:	fefe96e3          	bne	t4,a5,22ac <software_render+0xdc>
    22c4:	00170713          	addi	a4,a4,1
    22c8:	012686b3          	add	a3,a3,s2
    22cc:	fce49ee3          	bne	s1,a4,22a8 <software_render+0xd8>
    22d0:	fb1ff06f          	j	2280 <software_render+0xb0>
    22d4:	00412783          	lw	a5,4(sp)
    22d8:	00441593          	slli	a1,s0,0x4
    22dc:	00f585b3          	add	a1,a1,a5
    22e0:	0045d603          	lhu	a2,4(a1)
    22e4:	01452783          	lw	a5,20(a0)
    22e8:	eef67ae3          	bgeu	a2,a5,21dc <software_render+0xc>
    22ec:	0075c783          	lbu	a5,7(a1)
    22f0:	00100713          	li	a4,1
    22f4:	eef764e3          	bltu	a4,a5,21dc <software_render+0xc>
    22f8:	00c12703          	lw	a4,12(sp)
    22fc:	00561613          	slli	a2,a2,0x5
    2300:	00c70633          	add	a2,a4,a2
    2304:	00e64283          	lbu	t0,14(a2)
    2308:	00300713          	li	a4,3
    230c:	ec5768e3          	bltu	a4,t0,21dc <software_render+0xc>
    2310:	00865703          	lhu	a4,8(a2)
    2314:	00462d03          	lw	s10,4(a2)
    2318:	00171693          	slli	a3,a4,0x1
    231c:	ecdd60e3          	bltu	s10,a3,21dc <software_render+0xc>
    2320:	06078a63          	beqz	a5,2394 <software_render+0x1c4>
    2324:	0065cf83          	lbu	t6,6(a1)
    2328:	00059883          	lh	a7,0(a1)
    232c:	00088a93          	mv	s5,a7
    2330:	0008d463          	bgez	a7,2338 <software_render+0x168>
    2334:	00000a93          	li	s5,0
    2338:	00259783          	lh	a5,2(a1)
    233c:	010a9a93          	slli	s5,s5,0x10
    2340:	410ada93          	srai	s5,s5,0x10
    2344:	00078813          	mv	a6,a5
    2348:	0007d463          	bgez	a5,2350 <software_render+0x180>
    234c:	00000813          	li	a6,0
    2350:	01081813          	slli	a6,a6,0x10
    2354:	41085813          	srai	a6,a6,0x10
    2358:	00e888b3          	add	a7,a7,a4
    235c:	00080a13          	mv	s4,a6
    2360:	011ed463          	bge	t4,a7,2368 <software_render+0x198>
    2364:	000e8893          	mv	a7,t4
    2368:	00a65f03          	lhu	t5,10(a2)
    236c:	00ff0f33          	add	t5,t5,a5
    2370:	01e4d463          	bge	s1,t5,2378 <software_render+0x1a8>
    2374:	00048f13          	mv	t5,s1
    2378:	03280833          	mul	a6,a6,s2
    237c:	0012fd93          	andi	s11,t0,1
    2380:	41f98bb3          	sub	s7,s3,t6
    2384:	0022f293          	andi	t0,t0,2
    2388:	01ea4a63          	blt	s4,t5,239c <software_render+0x1cc>
    238c:	00140413          	addi	s0,s0,1
    2390:	f01ff06f          	j	2290 <software_render+0xc0>
    2394:	00f64f83          	lbu	t6,15(a2)
    2398:	f91ff06f          	j	2328 <software_render+0x158>
    239c:	00259303          	lh	t1,2(a1)
    23a0:	00052c03          	lw	s8,0(a0)
    23a4:	00062783          	lw	a5,0(a2)
    23a8:	406a0333          	sub	t1,s4,t1
    23ac:	03a30333          	mul	t1,t1,s10
    23b0:	01880c33          	add	s8,a6,s8
    23b4:	000a8393          	mv	t2,s5
    23b8:	00f30333          	add	t1,t1,a5
    23bc:	0113c863          	blt	t2,a7,23cc <software_render+0x1fc>
    23c0:	001a0a13          	addi	s4,s4,1
    23c4:	01280833          	add	a6,a6,s2
    23c8:	fc1ff06f          	j	2388 <software_render+0x1b8>
    23cc:	00059783          	lh	a5,0(a1)
    23d0:	40f387b3          	sub	a5,t2,a5
    23d4:	00179793          	slli	a5,a5,0x1
    23d8:	00f307b3          	add	a5,t1,a5
    23dc:	0007d783          	lhu	a5,0(a5)
    23e0:	000d8663          	beqz	s11,23ec <software_render+0x21c>
    23e4:	00c65703          	lhu	a4,12(a2)
    23e8:	08f70a63          	beq	a4,a5,247c <software_render+0x2ac>
    23ec:	00139b13          	slli	s6,t2,0x1
    23f0:	018b0b33          	add	s6,s6,s8
    23f4:	08028263          	beqz	t0,2478 <software_render+0x2a8>
    23f8:	000b5e03          	lhu	t3,0(s6)
    23fc:	0057d713          	srli	a4,a5,0x5
    2400:	03f77713          	andi	a4,a4,63
    2404:	005e5693          	srli	a3,t3,0x5
    2408:	03f6f693          	andi	a3,a3,63
    240c:	037686b3          	mul	a3,a3,s7
    2410:	00be5c93          	srli	s9,t3,0xb
    2414:	01fe7e13          	andi	t3,t3,31
    2418:	03f70733          	mul	a4,a4,t6
    241c:	00d70733          	add	a4,a4,a3
    2420:	00b7d693          	srli	a3,a5,0xb
    2424:	03f686b3          	mul	a3,a3,t6
    2428:	01f7f793          	andi	a5,a5,31
    242c:	07f70713          	addi	a4,a4,127
    2430:	037c8cb3          	mul	s9,s9,s7
    2434:	03f787b3          	mul	a5,a5,t6
    2438:	019686b3          	add	a3,a3,s9
    243c:	07f68693          	addi	a3,a3,127
    2440:	037e0e33          	mul	t3,t3,s7
    2444:	01c787b3          	add	a5,a5,t3
    2448:	0336d6b3          	divu	a3,a3,s3
    244c:	07f78793          	addi	a5,a5,127
    2450:	0337d7b3          	divu	a5,a5,s3
    2454:	00b69693          	slli	a3,a3,0xb
    2458:	03375733          	divu	a4,a4,s3
    245c:	00f6e6b3          	or	a3,a3,a5
    2460:	01069693          	slli	a3,a3,0x10
    2464:	0106d693          	srli	a3,a3,0x10
    2468:	00571713          	slli	a4,a4,0x5
    246c:	01071713          	slli	a4,a4,0x10
    2470:	01075713          	srli	a4,a4,0x10
    2474:	00e6e7b3          	or	a5,a3,a4
    2478:	00fb1023          	sh	a5,0(s6)
    247c:	00138393          	addi	t2,t2,1
    2480:	f3dff06f          	j	23bc <software_render+0x1ec>

00002484 <submit.constprop.0>:
    2484:	00050793          	mv	a5,a0
    2488:	06060663          	beqz	a2,24f4 <submit.constprop.0+0x70>
    248c:	00852683          	lw	a3,8(a0)
    2490:	ffd00513          	li	a0,-3
    2494:	0046f713          	andi	a4,a3,4
    2498:	06071063          	bnez	a4,24f8 <submit.constprop.0+0x74>
    249c:	00462703          	lw	a4,4(a2)
    24a0:	fff00513          	li	a0,-1
    24a4:	04071a63          	bnez	a4,24f8 <submit.constprop.0+0x74>
    24a8:	0016f693          	andi	a3,a3,1
    24ac:	04068663          	beqz	a3,24f8 <submit.constprop.0+0x74>
    24b0:	10078893          	addi	a7,a5,256
    24b4:	04000693          	li	a3,64
    24b8:	00e58533          	add	a0,a1,a4
    24bc:	00052803          	lw	a6,0(a0)
    24c0:	00e88533          	add	a0,a7,a4
    24c4:	00470713          	addi	a4,a4,4
    24c8:	01052023          	sw	a6,0(a0)
    24cc:	fed716e3          	bne	a4,a3,24b8 <submit.constprop.0+0x34>
    24d0:	0ff0000f          	fence
    24d4:	00100713          	li	a4,1
    24d8:	00e7a823          	sw	a4,16(a5)
    24dc:	0ff0000f          	fence
    24e0:	0147a783          	lw	a5,20(a5)
    24e4:	00000513          	li	a0,0
    24e8:	00e62223          	sw	a4,4(a2)
    24ec:	00f62023          	sw	a5,0(a2)
    24f0:	00008067          	ret
    24f4:	ffe00513          	li	a0,-2
    24f8:	00008067          	ret

000024fc <frame_clock>:
    24fc:	01c52503          	lw	a0,28(a0)
    2500:	00008067          	ret

00002504 <frame_init>:
    2504:	00052683          	lw	a3,0(a0)
    2508:	46524737          	lui	a4,0x46524
    250c:	14d70713          	addi	a4,a4,333 # 4652414d <__freertos_irq_stack_top+0x4651e40d>
    2510:	00050793          	mv	a5,a0
    2514:	02e69663          	bne	a3,a4,2540 <frame_init+0x3c>
    2518:	00452683          	lw	a3,4(a0)
    251c:	00100713          	li	a4,1
    2520:	ffd00513          	li	a0,-3
    2524:	02e69063          	bne	a3,a4,2544 <frame_init+0x40>
    2528:	0087a783          	lw	a5,8(a5)
    252c:	00000513          	li	a0,0
    2530:	3047f793          	andi	a5,a5,772
    2534:	00078863          	beqz	a5,2544 <frame_init+0x40>
    2538:	ffe00513          	li	a0,-2
    253c:	00008067          	ret
    2540:	ffd00513          	li	a0,-3
    2544:	00008067          	ret

00002548 <frame_submit>:
    2548:	0e058e63          	beqz	a1,2644 <frame_submit+0xfc>
    254c:	02e5c783          	lbu	a5,46(a1)
    2550:	00100713          	li	a4,1
    2554:	00050893          	mv	a7,a0
    2558:	ffe00513          	li	a0,-2
    255c:	0ef76863          	bltu	a4,a5,264c <frame_submit+0x104>
    2560:	02f5c703          	lbu	a4,47(a1)
    2564:	0e071463          	bnez	a4,264c <frame_submit+0x104>
    2568:	0045a803          	lw	a6,4(a1)
    256c:	0e080063          	beqz	a6,264c <frame_submit+0x104>
    2570:	0085a383          	lw	t2,8(a1)
    2574:	00010e37          	lui	t3,0x10
    2578:	00060313          	mv	t1,a2
    257c:	ffee0713          	addi	a4,t3,-2 # fffe <__freertos_irq_stack_top+0xa2be>
    2580:	00068613          	mv	a2,a3
    2584:	fff38693          	addi	a3,t2,-1
    2588:	0cd76263          	bltu	a4,a3,264c <frame_submit+0x104>
    258c:	0dc87063          	bgeu	a6,t3,264c <frame_submit+0x104>
    2590:	00c5a683          	lw	a3,12(a1)
    2594:	00181713          	slli	a4,a6,0x1
    2598:	0ae6ea63          	bltu	a3,a4,264c <frame_submit+0x104>
    259c:	0105a283          	lw	t0,16(a1)
    25a0:	0185af03          	lw	t5,24(a1)
    25a4:	0056e733          	or	a4,a3,t0
    25a8:	01e76733          	or	a4,a4,t5
    25ac:	00f77713          	andi	a4,a4,15
    25b0:	08071e63          	bnez	a4,264c <frame_submit+0x104>
    25b4:	0145af83          	lw	t6,20(a1)
    25b8:	09fe6a63          	bltu	t3,t6,264c <frame_submit+0x104>
    25bc:	0205ae83          	lw	t4,32(a1)
    25c0:	0245ae03          	lw	t3,36(a1)
    25c4:	00078863          	beqz	a5,25d4 <frame_submit+0x8c>
    25c8:	01cee733          	or	a4,t4,t3
    25cc:	00f77713          	andi	a4,a4,15
    25d0:	06071e63          	bnez	a4,264c <frame_submit+0x104>
    25d4:	fb010113          	addi	sp,sp,-80
    25d8:	0017c793          	xori	a5,a5,1
    25dc:	00f12023          	sw	a5,0(sp)
    25e0:	02c5d783          	lhu	a5,44(a1)
    25e4:	00088513          	mv	a0,a7
    25e8:	04112623          	sw	ra,76(sp)
    25ec:	00f12c23          	sw	a5,24(sp)
    25f0:	01c5a783          	lw	a5,28(a1)
    25f4:	00612223          	sw	t1,4(sp)
    25f8:	00012423          	sw	zero,8(sp)
    25fc:	02f12423          	sw	a5,40(sp)
    2600:	0285a783          	lw	a5,40(a1)
    2604:	00010593          	mv	a1,sp
    2608:	01012623          	sw	a6,12(sp)
    260c:	00712823          	sw	t2,16(sp)
    2610:	00d12a23          	sw	a3,20(sp)
    2614:	00512e23          	sw	t0,28(sp)
    2618:	03f12023          	sw	t6,32(sp)
    261c:	03e12223          	sw	t5,36(sp)
    2620:	03d12623          	sw	t4,44(sp)
    2624:	03c12823          	sw	t3,48(sp)
    2628:	02f12a23          	sw	a5,52(sp)
    262c:	02012c23          	sw	zero,56(sp)
    2630:	02012e23          	sw	zero,60(sp)
    2634:	e51ff0ef          	jal	ra,2484 <submit.constprop.0>
    2638:	04c12083          	lw	ra,76(sp)
    263c:	05010113          	addi	sp,sp,80
    2640:	00008067          	ret
    2644:	ffe00513          	li	a0,-2
    2648:	00008067          	ret
    264c:	00008067          	ret

00002650 <frame_acquire_cpu>:
    2650:	00050793          	mv	a5,a0
    2654:	0087a783          	lw	a5,8(a5)
    2658:	00058513          	mv	a0,a1
    265c:	00068593          	mv	a1,a3
    2660:	0047f713          	andi	a4,a5,4
    2664:	00071e63          	bnez	a4,2680 <frame_acquire_cpu+0x30>
    2668:	3007f793          	andi	a5,a5,768
    266c:	00079e63          	bnez	a5,2688 <frame_acquire_cpu+0x38>
    2670:	00c62783          	lw	a5,12(a2)
    2674:	0017f793          	andi	a5,a5,1
    2678:	00079863          	bnez	a5,2688 <frame_acquire_cpu+0x38>
    267c:	db4ff06f          	j	1c30 <display_acquire_back_cpu>
    2680:	ffd00513          	li	a0,-3
    2684:	00008067          	ret
    2688:	fff00513          	li	a0,-1
    268c:	00008067          	ret

00002690 <frame_publish_cpu>:
    2690:	0a058e63          	beqz	a1,274c <frame_publish_cpu+0xbc>
    2694:	0045a703          	lw	a4,4(a1)
    2698:	ffe00793          	li	a5,-2
    269c:	0a070a63          	beqz	a4,2750 <frame_publish_cpu+0xc0>
    26a0:	0085a303          	lw	t1,8(a1)
    26a4:	00060813          	mv	a6,a2
    26a8:	00068613          	mv	a2,a3
    26ac:	000106b7          	lui	a3,0x10
    26b0:	fff30e93          	addi	t4,t1,-1 # fffffff <__freertos_irq_stack_top+0xfffa2bf>
    26b4:	ffe68e13          	addi	t3,a3,-2 # fffe <__freertos_irq_stack_top+0xa2be>
    26b8:	09de6c63          	bltu	t3,t4,2750 <frame_publish_cpu+0xc0>
    26bc:	08d77a63          	bgeu	a4,a3,2750 <frame_publish_cpu+0xc0>
    26c0:	0005ae03          	lw	t3,0(a1)
    26c4:	00c5a683          	lw	a3,12(a1)
    26c8:	00de65b3          	or	a1,t3,a3
    26cc:	00f5f593          	andi	a1,a1,15
    26d0:	08059063          	bnez	a1,2750 <frame_publish_cpu+0xc0>
    26d4:	00171593          	slli	a1,a4,0x1
    26d8:	06b6ec63          	bltu	a3,a1,2750 <frame_publish_cpu+0xc0>
    26dc:	00852583          	lw	a1,8(a0)
    26e0:	fff00793          	li	a5,-1
    26e4:	3005f593          	andi	a1,a1,768
    26e8:	06059463          	bnez	a1,2750 <frame_publish_cpu+0xc0>
    26ec:	fb010113          	addi	sp,sp,-80
    26f0:	00200793          	li	a5,2
    26f4:	00010593          	mv	a1,sp
    26f8:	04112623          	sw	ra,76(sp)
    26fc:	00f12023          	sw	a5,0(sp)
    2700:	01012223          	sw	a6,4(sp)
    2704:	01c12423          	sw	t3,8(sp)
    2708:	00e12623          	sw	a4,12(sp)
    270c:	00612823          	sw	t1,16(sp)
    2710:	00d12a23          	sw	a3,20(sp)
    2714:	00012c23          	sw	zero,24(sp)
    2718:	00012e23          	sw	zero,28(sp)
    271c:	02012023          	sw	zero,32(sp)
    2720:	02012223          	sw	zero,36(sp)
    2724:	02012423          	sw	zero,40(sp)
    2728:	02012623          	sw	zero,44(sp)
    272c:	02012823          	sw	zero,48(sp)
    2730:	02012a23          	sw	zero,52(sp)
    2734:	02012c23          	sw	zero,56(sp)
    2738:	02012e23          	sw	zero,60(sp)
    273c:	d49ff0ef          	jal	ra,2484 <submit.constprop.0>
    2740:	04c12083          	lw	ra,76(sp)
    2744:	05010113          	addi	sp,sp,80
    2748:	00008067          	ret
    274c:	ffe00793          	li	a5,-2
    2750:	00078513          	mv	a0,a5
    2754:	00008067          	ret

00002758 <frame_reclaim>:
    2758:	00050793          	mv	a5,a0
    275c:	ffe00513          	li	a0,-2
    2760:	06058863          	beqz	a1,27d0 <frame_reclaim+0x78>
    2764:	06060663          	beqz	a2,27d0 <frame_reclaim+0x78>
    2768:	0045a703          	lw	a4,4(a1)
    276c:	06070263          	beqz	a4,27d0 <frame_reclaim+0x78>
    2770:	0087a703          	lw	a4,8(a5)
    2774:	00000513          	li	a0,0
    2778:	00277713          	andi	a4,a4,2
    277c:	04070a63          	beqz	a4,27d0 <frame_reclaim+0x78>
    2780:	2007a703          	lw	a4,512(a5)
    2784:	0005a683          	lw	a3,0(a1)
    2788:	20078893          	addi	a7,a5,512
    278c:	ffe00513          	li	a0,-2
    2790:	04e69063          	bne	a3,a4,27d0 <frame_reclaim+0x78>
    2794:	00000713          	li	a4,0
    2798:	0c000693          	li	a3,192
    279c:	00e88533          	add	a0,a7,a4
    27a0:	00052803          	lw	a6,0(a0)
    27a4:	00e60533          	add	a0,a2,a4
    27a8:	00470713          	addi	a4,a4,4
    27ac:	01052023          	sw	a6,0(a0)
    27b0:	fed716e3          	bne	a4,a3,279c <frame_reclaim+0x44>
    27b4:	0ff0000f          	fence
    27b8:	0005a703          	lw	a4,0(a1)
    27bc:	00e7ac23          	sw	a4,24(a5)
    27c0:	0ff0000f          	fence
    27c4:	00100513          	li	a0,1
    27c8:	0005a223          	sw	zero,4(a1)
    27cc:	00008067          	ret
    27d0:	00008067          	ret

000027d4 <text>:
    27d4:	fe010113          	addi	sp,sp,-32
    27d8:	00003fb7          	lui	t6,0x3
    27dc:	000032b7          	lui	t0,0x3
    27e0:	00912c23          	sw	s1,24(sp)
    27e4:	01212a23          	sw	s2,20(sp)
    27e8:	01312823          	sw	s3,16(sp)
    27ec:	00812e23          	sw	s0,28(sp)
    27f0:	01412623          	sw	s4,12(sp)
    27f4:	01512423          	sw	s5,8(sp)
    27f8:	01612223          	sw	s6,4(sp)
    27fc:	01712023          	sw	s7,0(sp)
    2800:	00271493          	slli	s1,a4,0x2
    2804:	6b4f8f93          	addi	t6,t6,1716 # 36b4 <alphabet.1>
    2808:	68428293          	addi	t0,t0,1668 # 3684 <shapes.0>
    280c:	00300913          	li	s2,3
    2810:	fff00993          	li	s3,-1
    2814:	0006c883          	lbu	a7,0(a3)
    2818:	0e089263          	bnez	a7,28fc <text+0x128>
    281c:	01c12403          	lw	s0,28(sp)
    2820:	01812483          	lw	s1,24(sp)
    2824:	01412903          	lw	s2,20(sp)
    2828:	01012983          	lw	s3,16(sp)
    282c:	00c12a03          	lw	s4,12(sp)
    2830:	00812a83          	lw	s5,8(sp)
    2834:	00412b03          	lw	s6,4(sp)
    2838:	00012b83          	lw	s7,0(sp)
    283c:	02010113          	addi	sp,sp,32
    2840:	00008067          	ret
    2844:	0a689063          	bne	a7,t1,28e4 <text+0x110>
    2848:	00181813          	slli	a6,a6,0x1
    284c:	01028833          	add	a6,t0,a6
    2850:	00085a03          	lhu	s4,0(a6)
    2854:	00060f13          	mv	t5,a2
    2858:	00e00e93          	li	t4,14
    285c:	00058393          	mv	t2,a1
    2860:	00000e13          	li	t3,0
    2864:	41ce8833          	sub	a6,t4,t3
    2868:	010a5833          	srl	a6,s4,a6
    286c:	00187813          	andi	a6,a6,1
    2870:	00e38ab3          	add	s5,t2,a4
    2874:	04080663          	beqz	a6,28c0 <text+0xec>
    2878:	00452b03          	lw	s6,4(a0)
    287c:	000f0893          	mv	a7,t5
    2880:	01e70bb3          	add	s7,a4,t5
    2884:	00038813          	mv	a6,t2
    2888:	03687463          	bgeu	a6,s6,28b0 <text+0xdc>
    288c:	00852303          	lw	t1,8(a0)
    2890:	0268f063          	bgeu	a7,t1,28b0 <text+0xdc>
    2894:	00c52403          	lw	s0,12(a0)
    2898:	00181313          	slli	t1,a6,0x1
    289c:	02888433          	mul	s0,a7,s0
    28a0:	00830333          	add	t1,t1,s0
    28a4:	00052403          	lw	s0,0(a0)
    28a8:	00830333          	add	t1,t1,s0
    28ac:	00f31023          	sh	a5,0(t1)
    28b0:	00180813          	addi	a6,a6,1
    28b4:	fd581ae3          	bne	a6,s5,2888 <text+0xb4>
    28b8:	00188893          	addi	a7,a7,1
    28bc:	fd7894e3          	bne	a7,s7,2884 <text+0xb0>
    28c0:	001e0e13          	addi	t3,t3,1
    28c4:	000a8393          	mv	t2,s5
    28c8:	f92e1ee3          	bne	t3,s2,2864 <text+0x90>
    28cc:	ffde8e93          	addi	t4,t4,-3
    28d0:	00ef0f33          	add	t5,t5,a4
    28d4:	f93e94e3          	bne	t4,s3,285c <text+0x88>
    28d8:	00168693          	addi	a3,a3,1
    28dc:	009585b3          	add	a1,a1,s1
    28e0:	f35ff06f          	j	2814 <text+0x40>
    28e4:	00180813          	addi	a6,a6,1
    28e8:	01f80333          	add	t1,a6,t6
    28ec:	00034303          	lbu	t1,0(t1)
    28f0:	f4031ae3          	bnez	t1,2844 <text+0x70>
    28f4:	00000a13          	li	s4,0
    28f8:	f5dff06f          	j	2854 <text+0x80>
    28fc:	00000813          	li	a6,0
    2900:	fe9ff06f          	j	28e8 <text+0x114>

00002904 <number>:
    2904:	00068793          	mv	a5,a3
    2908:	00a00693          	li	a3,10
    290c:	02d7d6b3          	divu	a3,a5,a3
    2910:	fd010113          	addi	sp,sp,-48
    2914:	00410313          	addi	t1,sp,4
    2918:	02112623          	sw	ra,44(sp)
    291c:	00000813          	li	a6,0
    2920:	00030f13          	mv	t5,t1
    2924:	00a00e93          	li	t4,10
    2928:	00900f93          	li	t6,9
    292c:	00080893          	mv	a7,a6
    2930:	00130313          	addi	t1,t1,1
    2934:	00180813          	addi	a6,a6,1
    2938:	03d6fe33          	remu	t3,a3,t4
    293c:	030e0e13          	addi	t3,t3,48
    2940:	ffc30fa3          	sb	t3,-1(t1)
    2944:	00068e13          	mv	t3,a3
    2948:	03d6d6b3          	divu	a3,a3,t4
    294c:	ffcfe0e3          	bltu	t6,t3,292c <number+0x28>
    2950:	01010e13          	addi	t3,sp,16
    2954:	00080313          	mv	t1,a6
    2958:	000e0693          	mv	a3,t3
    295c:	fff30313          	addi	t1,t1,-1
    2960:	006f0eb3          	add	t4,t5,t1
    2964:	000ece83          	lbu	t4,0(t4)
    2968:	001e0e13          	addi	t3,t3,1
    296c:	ffde0fa3          	sb	t4,-1(t3)
    2970:	fe0316e3          	bnez	t1,295c <number+0x58>
    2974:	02080813          	addi	a6,a6,32
    2978:	00280833          	add	a6,a6,sp
    297c:	02e00313          	li	t1,46
    2980:	fe680823          	sb	t1,-16(a6)
    2984:	02088813          	addi	a6,a7,32
    2988:	00a00893          	li	a7,10
    298c:	00280833          	add	a6,a6,sp
    2990:	fe0809a3          	sb	zero,-13(a6)
    2994:	0317f7b3          	remu	a5,a5,a7
    2998:	03078793          	addi	a5,a5,48
    299c:	fef80923          	sb	a5,-14(a6)
    29a0:	000107b7          	lui	a5,0x10
    29a4:	fff78793          	addi	a5,a5,-1 # ffff <__freertos_irq_stack_top+0xa2bf>
    29a8:	e2dff0ef          	jal	ra,27d4 <text>
    29ac:	02c12083          	lw	ra,44(sp)
    29b0:	03010113          	addi	sp,sp,48
    29b4:	00008067          	ret

000029b8 <benchmark_screen>:
    29b8:	fc010113          	addi	sp,sp,-64
    29bc:	03312623          	sw	s3,44(sp)
    29c0:	00452983          	lw	s3,4(a0)
    29c4:	02812c23          	sw	s0,56(sp)
    29c8:	03212823          	sw	s2,48(sp)
    29cc:	01712e23          	sw	s7,28(sp)
    29d0:	01812c23          	sw	s8,24(sp)
    29d4:	02112e23          	sw	ra,60(sp)
    29d8:	02912a23          	sw	s1,52(sp)
    29dc:	03412423          	sw	s4,40(sp)
    29e0:	03512223          	sw	s5,36(sp)
    29e4:	03612023          	sw	s6,32(sp)
    29e8:	01912a23          	sw	s9,20(sp)
    29ec:	01a12823          	sw	s10,16(sp)
    29f0:	09f00793          	li	a5,159
    29f4:	00050413          	mv	s0,a0
    29f8:	00058c13          	mv	s8,a1
    29fc:	00060b93          	mv	s7,a2
    2a00:	00100913          	li	s2,1
    2a04:	0137f663          	bgeu	a5,s3,2a10 <benchmark_screen+0x58>
    2a08:	0a000913          	li	s2,160
    2a0c:	0329d933          	divu	s2,s3,s2
    2a10:	00c00a13          	li	s4,12
    2a14:	00842483          	lw	s1,8(s0)
    2a18:	0049da93          	srli	s5,s3,0x4
    2a1c:	00010b37          	lui	s6,0x10
    2a20:	0034d493          	srli	s1,s1,0x3
    2a24:	000036b7          	lui	a3,0x3
    2a28:	fe0b0793          	addi	a5,s6,-32 # ffe0 <__freertos_irq_stack_top+0xa2a0>
    2a2c:	00090713          	mv	a4,s2
    2a30:	00048613          	mv	a2,s1
    2a34:	000a8593          	mv	a1,s5
    2a38:	00040513          	mv	a0,s0
    2a3c:	66068693          	addi	a3,a3,1632 # 3660 <_data+0xb8>
    2a40:	d95ff0ef          	jal	ra,27d4 <text>
    2a44:	0019d993          	srli	s3,s3,0x1
    2a48:	000036b7          	lui	a3,0x3
    2a4c:	00090713          	mv	a4,s2
    2a50:	00048613          	mv	a2,s1
    2a54:	00098593          	mv	a1,s3
    2a58:	00040513          	mv	a0,s0
    2a5c:	7ff00793          	li	a5,2047
    2a60:	66468693          	addi	a3,a3,1636 # 3664 <_data+0xbc>
    2a64:	00195c93          	srli	s9,s2,0x1
    2a68:	d6dff0ef          	jal	ra,27d4 <text>
    2a6c:	001c8c93          	addi	s9,s9,1
    2a70:	00003d37          	lui	s10,0x3
    2a74:	fffb0793          	addi	a5,s6,-1
    2a78:	000c8713          	mv	a4,s9
    2a7c:	66cd0693          	addi	a3,s10,1644 # 366c <_data+0xc4>
    2a80:	000a8593          	mv	a1,s5
    2a84:	00040513          	mv	a0,s0
    2a88:	03490a33          	mul	s4,s2,s4
    2a8c:	009a04b3          	add	s1,s4,s1
    2a90:	00048613          	mv	a2,s1
    2a94:	d41ff0ef          	jal	ra,27d4 <text>
    2a98:	fffb0793          	addi	a5,s6,-1
    2a9c:	000c8713          	mv	a4,s9
    2aa0:	66cd0693          	addi	a3,s10,1644
    2aa4:	00048613          	mv	a2,s1
    2aa8:	00098593          	mv	a1,s3
    2aac:	00040513          	mv	a0,s0
    2ab0:	d25ff0ef          	jal	ra,27d4 <text>
    2ab4:	00391d13          	slli	s10,s2,0x3
    2ab8:	000c2683          	lw	a3,0(s8)
    2abc:	009d04b3          	add	s1,s10,s1
    2ac0:	00090713          	mv	a4,s2
    2ac4:	00048613          	mv	a2,s1
    2ac8:	000a8593          	mv	a1,s5
    2acc:	00040513          	mv	a0,s0
    2ad0:	e35ff0ef          	jal	ra,2904 <number>
    2ad4:	004c2683          	lw	a3,4(s8)
    2ad8:	00090713          	mv	a4,s2
    2adc:	00048613          	mv	a2,s1
    2ae0:	00098593          	mv	a1,s3
    2ae4:	00040513          	mv	a0,s0
    2ae8:	e1dff0ef          	jal	ra,2904 <number>
    2aec:	009a04b3          	add	s1,s4,s1
    2af0:	00003a37          	lui	s4,0x3
    2af4:	fffb0793          	addi	a5,s6,-1
    2af8:	000c8713          	mv	a4,s9
    2afc:	678a0693          	addi	a3,s4,1656 # 3678 <_data+0xd0>
    2b00:	00048613          	mv	a2,s1
    2b04:	000a8593          	mv	a1,s5
    2b08:	00040513          	mv	a0,s0
    2b0c:	cc9ff0ef          	jal	ra,27d4 <text>
    2b10:	fffb0793          	addi	a5,s6,-1
    2b14:	000c8713          	mv	a4,s9
    2b18:	678a0693          	addi	a3,s4,1656
    2b1c:	00048613          	mv	a2,s1
    2b20:	00098593          	mv	a1,s3
    2b24:	00040513          	mv	a0,s0
    2b28:	cadff0ef          	jal	ra,27d4 <text>
    2b2c:	000ba683          	lw	a3,0(s7)
    2b30:	009d0633          	add	a2,s10,s1
    2b34:	00090713          	mv	a4,s2
    2b38:	000a8593          	mv	a1,s5
    2b3c:	00040513          	mv	a0,s0
    2b40:	00c12623          	sw	a2,12(sp)
    2b44:	dc1ff0ef          	jal	ra,2904 <number>
    2b48:	00040513          	mv	a0,s0
    2b4c:	03812403          	lw	s0,56(sp)
    2b50:	004ba683          	lw	a3,4(s7)
    2b54:	00c12603          	lw	a2,12(sp)
    2b58:	03c12083          	lw	ra,60(sp)
    2b5c:	03412483          	lw	s1,52(sp)
    2b60:	02812a03          	lw	s4,40(sp)
    2b64:	02412a83          	lw	s5,36(sp)
    2b68:	02012b03          	lw	s6,32(sp)
    2b6c:	01c12b83          	lw	s7,28(sp)
    2b70:	01812c03          	lw	s8,24(sp)
    2b74:	01412c83          	lw	s9,20(sp)
    2b78:	01012d03          	lw	s10,16(sp)
    2b7c:	00090713          	mv	a4,s2
    2b80:	00098593          	mv	a1,s3
    2b84:	03012903          	lw	s2,48(sp)
    2b88:	02c12983          	lw	s3,44(sp)
    2b8c:	04010113          	addi	sp,sp,64
    2b90:	d75ff06f          	j	2904 <number>

00002b94 <game_assets_init>:
    2b94:	f9010113          	addi	sp,sp,-112
    2b98:	06812623          	sw	s0,108(sp)
    2b9c:	06912423          	sw	s1,104(sp)
    2ba0:	07212223          	sw	s2,100(sp)
    2ba4:	07312023          	sw	s3,96(sp)
    2ba8:	05412e23          	sw	s4,92(sp)
    2bac:	05512c23          	sw	s5,88(sp)
    2bb0:	05612a23          	sw	s6,84(sp)
    2bb4:	05712823          	sw	s7,80(sp)
    2bb8:	05812623          	sw	s8,76(sp)
    2bbc:	05912423          	sw	s9,72(sp)
    2bc0:	05a12223          	sw	s10,68(sp)
    2bc4:	05b12023          	sw	s11,64(sp)
    2bc8:	00b12a23          	sw	a1,20(sp)
    2bcc:	02d12023          	sw	a3,32(sp)
    2bd0:	4c050e63          	beqz	a0,30ac <game_assets_init+0x518>
    2bd4:	00050793          	mv	a5,a0
    2bd8:	ffe00513          	li	a0,-2
    2bdc:	4c058a63          	beqz	a1,30b0 <game_assets_init+0x51c>
    2be0:	00100693          	li	a3,1
    2be4:	00d70663          	beq	a4,a3,2bf0 <game_assets_init+0x5c>
    2be8:	00400693          	li	a3,4
    2bec:	4cd71263          	bne	a4,a3,30b0 <game_assets_init+0x51c>
    2bf0:	07f67693          	andi	a3,a2,127
    2bf4:	ffe00513          	li	a0,-2
    2bf8:	4a069c63          	bnez	a3,30b0 <game_assets_init+0x51c>
    2bfc:	00078593          	mv	a1,a5
    2c00:	000037b7          	lui	a5,0x3
    2c04:	7a878793          	addi	a5,a5,1960 # 37a8 <digits>
    2c08:	02f12623          	sw	a5,44(sp)
    2c0c:	000037b7          	lui	a5,0x3
    2c10:	78478793          	addi	a5,a5,1924 # 3784 <labels.2>
    2c14:	02f12823          	sw	a5,48(sp)
    2c18:	000047b7          	lui	a5,0x4
    2c1c:	9c978793          	addi	a5,a5,-1591 # 39c9 <presented+0xe9>
    2c20:	02f12a23          	sw	a5,52(sp)
    2c24:	000037b7          	lui	a5,0x3
    2c28:	00010f37          	lui	t5,0x10
    2c2c:	6cc78793          	addi	a5,a5,1740 # 36cc <font.1>
    2c30:	00175a13          	srli	s4,a4,0x1
    2c34:	81818413          	addi	s0,gp,-2024 # 38c8 <colors.0>
    2c38:	00000513          	li	a0,0
    2c3c:	ff700293          	li	t0,-9
    2c40:	02000893          	li	a7,32
    2c44:	81ff0813          	addi	a6,t5,-2017 # f81f <__freertos_irq_stack_top+0x9adf>
    2c48:	02f12e23          	sw	a5,60(sp)
    2c4c:	01500793          	li	a5,21
    2c50:	00088e13          	mv	t3,a7
    2c54:	00d7f663          	bgeu	a5,a3,2c60 <game_assets_init+0xcc>
    2c58:	01000e13          	li	t3,16
    2c5c:	04000893          	li	a7,64
    2c60:	0000d7b7          	lui	a5,0xd
    2c64:	ffb78793          	addi	a5,a5,-5 # cffb <__freertos_irq_stack_top+0x72bb>
    2c68:	02f12c23          	sw	a5,56(sp)
    2c6c:	0600006f          	j	2ccc <game_assets_init+0x138>
    2c70:	01400793          	li	a5,20
    2c74:	02f68e63          	beq	a3,a5,2cb0 <game_assets_init+0x11c>
    2c78:	00100793          	li	a5,1
    2c7c:	04f68263          	beq	a3,a5,2cc0 <game_assets_init+0x12c>
    2c80:	00600793          	li	a5,6
    2c84:	16f68263          	beq	a3,a5,2de8 <game_assets_init+0x254>
    2c88:	01012783          	lw	a5,16(sp)
    2c8c:	ff878293          	addi	t0,a5,-8
    2c90:	00900793          	li	a5,9
    2c94:	1657f263          	bgeu	a5,t0,2df8 <game_assets_init+0x264>
    2c98:	01500793          	li	a5,21
    2c9c:	01000893          	li	a7,16
    2ca0:	faf696e3          	bne	a3,a5,2c4c <game_assets_init+0xb8>
    2ca4:	2d000e13          	li	t3,720
    2ca8:	00400893          	li	a7,4
    2cac:	0200006f          	j	2ccc <game_assets_init+0x138>
    2cb0:	00b00293          	li	t0,11
    2cb4:	02000e13          	li	t3,32
    2cb8:	02000893          	li	a7,32
    2cbc:	0100006f          	j	2ccc <game_assets_init+0x138>
    2cc0:	ff800293          	li	t0,-8
    2cc4:	04000e13          	li	t3,64
    2cc8:	04000893          	li	a7,64
    2ccc:	02e8d8b3          	divu	a7,a7,a4
    2cd0:	02012303          	lw	t1,32(sp)
    2cd4:	00050e93          	mv	t4,a0
    2cd8:	00d12823          	sw	a3,16(sp)
    2cdc:	02ee5e33          	divu	t3,t3,a4
    2ce0:	00189393          	slli	t2,a7,0x1
    2ce4:	00f38393          	addi	t2,t2,15
    2ce8:	ff03f393          	andi	t2,t2,-16
    2cec:	027e07b3          	mul	a5,t3,t2
    2cf0:	07f78793          	addi	a5,a5,127
    2cf4:	f807f793          	andi	a5,a5,-128
    2cf8:	00a78533          	add	a0,a5,a0
    2cfc:	3ea36663          	bltu	t1,a0,30e8 <game_assets_init+0x554>
    2d00:	01d60333          	add	t1,a2,t4
    2d04:	00f304b3          	add	s1,t1,a5
    2d08:	00c33933          	sltu	s2,t1,a2
    2d0c:	0064bfb3          	sltu	t6,s1,t1
    2d10:	012f8fb3          	add	t6,t6,s2
    2d14:	3c0f9a63          	bnez	t6,30e8 <game_assets_init+0x554>
    2d18:	10000fb7          	lui	t6,0x10000
    2d1c:	3c9fe663          	bltu	t6,s1,30e8 <game_assets_init+0x554>
    2d20:	0065a023          	sw	t1,0(a1)
    2d24:	81f00313          	li	t1,-2017
    2d28:	00659623          	sh	t1,12(a1)
    2d2c:	00100313          	li	t1,1
    2d30:	00658723          	sb	t1,14(a1)
    2d34:	0065a823          	sw	t1,16(a1)
    2d38:	01412303          	lw	t1,20(sp)
    2d3c:	fff00f93          	li	t6,-1
    2d40:	0075a223          	sw	t2,4(a1)
    2d44:	01d30333          	add	t1,t1,t4
    2d48:	00612623          	sw	t1,12(sp)
    2d4c:	01159423          	sh	a7,8(a1)
    2d50:	01c59523          	sh	t3,10(a1)
    2d54:	01f587a3          	sb	t6,15(a1)
    2d58:	0005aa23          	sw	zero,20(a1)
    2d5c:	0005ac23          	sw	zero,24(a1)
    2d60:	0005ae23          	sw	zero,28(a1)
    2d64:	00000313          	li	t1,0
    2d68:	08f31e63          	bne	t1,a5,2e04 <game_assets_init+0x270>
    2d6c:	02c12303          	lw	t1,44(sp)
    2d70:	00129793          	slli	a5,t0,0x1
    2d74:	00000b13          	li	s6,0
    2d78:	00f307b3          	add	a5,t1,a5
    2d7c:	02f12223          	sw	a5,36(sp)
    2d80:	00900313          	li	t1,9
    2d84:	fea68793          	addi	a5,a3,-22
    2d88:	026787b3          	mul	a5,a5,t1
    2d8c:	03012303          	lw	t1,48(sp)
    2d90:	000a0f93          	mv	t6,s4
    2d94:	00000c13          	li	s8,0
    2d98:	00f307b3          	add	a5,t1,a5
    2d9c:	02f12423          	sw	a5,40(sp)
    2da0:	2fcc0463          	beq	s8,t3,3088 <game_assets_init+0x4f4>
    2da4:	002fdb93          	srli	s7,t6,0x2
    2da8:	00300793          	li	a5,3
    2dac:	02fb87b3          	mul	a5,s7,a5
    2db0:	00e00313          	li	t1,14
    2db4:	01000493          	li	s1,16
    2db8:	414484b3          	sub	s1,s1,s4
    2dbc:	00000a93          	li	s5,0
    2dc0:	01500c93          	li	s9,21
    2dc4:	00600913          	li	s2,6
    2dc8:	40f307b3          	sub	a5,t1,a5
    2dcc:	00f12e23          	sw	a5,28(sp)
    2dd0:	001fd793          	srli	a5,t6,0x1
    2dd4:	00f12c23          	sw	a5,24(sp)
    2dd8:	00c12783          	lw	a5,12(sp)
    2ddc:	000a0313          	mv	t1,s4
    2de0:	016789b3          	add	s3,a5,s6
    2de4:	0d00006f          	j	2eb4 <game_assets_init+0x320>
    2de8:	ffd00293          	li	t0,-3
    2dec:	01800e13          	li	t3,24
    2df0:	00800893          	li	a7,8
    2df4:	ed9ff06f          	j	2ccc <game_assets_init+0x138>
    2df8:	01400e13          	li	t3,20
    2dfc:	00c00893          	li	a7,12
    2e00:	ecdff06f          	j	2ccc <game_assets_init+0x138>
    2e04:	00c12e83          	lw	t4,12(sp)
    2e08:	006e8eb3          	add	t4,t4,t1
    2e0c:	000e8023          	sb	zero,0(t4)
    2e10:	00130313          	addi	t1,t1,1
    2e14:	f55ff06f          	j	2d68 <game_assets_init+0x1d4>
    2e18:	0adcf863          	bgeu	s9,a3,2ec8 <game_assets_init+0x334>
    2e1c:	02f00e93          	li	t4,47
    2e20:	00080793          	mv	a5,a6
    2e24:	066eea63          	bltu	t4,t1,2e98 <game_assets_init+0x304>
    2e28:	032357b3          	divu	a5,t1,s2
    2e2c:	02812e83          	lw	t4,40(sp)
    2e30:	00fe87b3          	add	a5,t4,a5
    2e34:	0007ce83          	lbu	t4,0(a5)
    2e38:	00080793          	mv	a5,a6
    2e3c:	040e8e63          	beqz	t4,2e98 <game_assets_init+0x304>
    2e40:	00d00d13          	li	s10,13
    2e44:	05fd6a63          	bltu	s10,t6,2e98 <game_assets_init+0x304>
    2e48:	03237d33          	remu	s10,t1,s2
    2e4c:	00500d93          	li	s11,5
    2e50:	05bd0463          	beq	s10,s11,2e98 <game_assets_init+0x304>
    2e54:	00700793          	li	a5,7
    2e58:	fbfe8e93          	addi	t4,t4,-65
    2e5c:	02fe8eb3          	mul	t4,t4,a5
    2e60:	03c12783          	lw	a5,60(sp)
    2e64:	01d78eb3          	add	t4,a5,t4
    2e68:	01812783          	lw	a5,24(sp)
    2e6c:	00fe8eb3          	add	t4,t4,a5
    2e70:	000ece83          	lbu	t4,0(t4)
    2e74:	01000793          	li	a5,16
    2e78:	01a7d7b3          	srl	a5,a5,s10
    2e7c:	00fefeb3          	and	t4,t4,a5
    2e80:	00080793          	mv	a5,a6
    2e84:	000e8a63          	beqz	t4,2e98 <game_assets_init+0x304>
    2e88:	01600e93          	li	t4,22
    2e8c:	d20f0793          	addi	a5,t5,-736
    2e90:	01d69463          	bne	a3,t4,2e98 <game_assets_init+0x304>
    2e94:	7e000793          	li	a5,2016
    2e98:	00f98023          	sb	a5,0(s3)
    2e9c:	0087d793          	srli	a5,a5,0x8
    2ea0:	00f980a3          	sb	a5,1(s3)
    2ea4:	001a8a93          	addi	s5,s5,1
    2ea8:	00298993          	addi	s3,s3,2
    2eac:	00e30333          	add	t1,t1,a4
    2eb0:	40e484b3          	sub	s1,s1,a4
    2eb4:	f71a92e3          	bne	s5,a7,2e18 <game_assets_init+0x284>
    2eb8:	001c0c13          	addi	s8,s8,1
    2ebc:	00ef8fb3          	add	t6,t6,a4
    2ec0:	007b0b33          	add	s6,s6,t2
    2ec4:	eddff06f          	j	2da0 <game_assets_init+0x20c>
    2ec8:	03412783          	lw	a5,52(sp)
    2ecc:	fd9686e3          	beq	a3,s9,2e98 <game_assets_init+0x304>
    2ed0:	00900793          	li	a5,9
    2ed4:	0257e863          	bltu	a5,t0,2f04 <game_assets_init+0x370>
    2ed8:	02412783          	lw	a5,36(sp)
    2edc:	01c12d03          	lw	s10,28(sp)
    2ee0:	0007de83          	lhu	t4,0(a5)
    2ee4:	00235793          	srli	a5,t1,0x2
    2ee8:	40fd07b3          	sub	a5,s10,a5
    2eec:	40fedeb3          	sra	t4,t4,a5
    2ef0:	001efe93          	andi	t4,t4,1
    2ef4:	00080793          	mv	a5,a6
    2ef8:	fa0e80e3          	beqz	t4,2e98 <game_assets_init+0x304>
    2efc:	03812783          	lw	a5,56(sp)
    2f00:	f99ff06f          	j	2e98 <game_assets_init+0x304>
    2f04:	0f268063          	beq	a3,s2,2fe4 <game_assets_init+0x450>
    2f08:	04d96263          	bltu	s2,a3,2f4c <game_assets_init+0x3b8>
    2f0c:	0e068a63          	beqz	a3,3000 <game_assets_init+0x46c>
    2f10:	00100793          	li	a5,1
    2f14:	12f68463          	beq	a3,a5,303c <game_assets_init+0x4a8>
    2f18:	ff830e93          	addi	t4,t1,-8
    2f1c:	ff8f8793          	addi	a5,t6,-8 # ffffff8 <__freertos_irq_stack_top+0xfffa2b8>
    2f20:	02f787b3          	mul	a5,a5,a5
    2f24:	03100d13          	li	s10,49
    2f28:	03de8eb3          	mul	t4,t4,t4
    2f2c:	00fe8eb3          	add	t4,t4,a5
    2f30:	00080793          	mv	a5,a6
    2f34:	f7dd42e3          	blt	s10,t4,2e98 <game_assets_init+0x304>
    2f38:	00800d13          	li	s10,8
    2f3c:	ffff0793          	addi	a5,t5,-1
    2f40:	f5dd5ce3          	bge	s10,t4,2e98 <game_assets_init+0x304>
    2f44:	ffc45783          	lhu	a5,-4(s0)
    2f48:	f51ff06f          	j	2e98 <game_assets_init+0x304>
    2f4c:	01300793          	li	a5,19
    2f50:	04f68a63          	beq	a3,a5,2fa4 <game_assets_init+0x410>
    2f54:	01400793          	li	a5,20
    2f58:	06f68463          	beq	a3,a5,2fc0 <game_assets_init+0x42c>
    2f5c:	ff830e93          	addi	t4,t1,-8
    2f60:	ff8f8793          	addi	a5,t6,-8
    2f64:	02f78db3          	mul	s11,a5,a5
    2f68:	03de8d33          	mul	s10,t4,t4
    2f6c:	01bd0d33          	add	s10,s10,s11
    2f70:	00700d93          	li	s11,7
    2f74:	11b69063          	bne	a3,s11,3074 <game_assets_init+0x4e0>
    2f78:	41fedd13          	srai	s10,t4,0x1f
    2f7c:	01dd4eb3          	xor	t4,s10,t4
    2f80:	41ae8eb3          	sub	t4,t4,s10
    2f84:	41f7dd13          	srai	s10,a5,0x1f
    2f88:	00fd47b3          	xor	a5,s10,a5
    2f8c:	41a787b3          	sub	a5,a5,s10
    2f90:	00fe8eb3          	add	t4,t4,a5
    2f94:	00080793          	mv	a5,a6
    2f98:	f1d6c0e3          	blt	a3,t4,2e98 <game_assets_init+0x304>
    2f9c:	67f00793          	li	a5,1663
    2fa0:	ef9ff06f          	j	2e98 <game_assets_init+0x304>
    2fa4:	ff430e93          	addi	t4,t1,-12
    2fa8:	00700d13          	li	s10,7
    2fac:	00080793          	mv	a5,a6
    2fb0:	efdd74e3          	bgeu	s10,t4,2e98 <game_assets_init+0x304>
    2fb4:	000107b7          	lui	a5,0x10
    2fb8:	fc078793          	addi	a5,a5,-64 # ffc0 <__freertos_irq_stack_top+0xa280>
    2fbc:	eddff06f          	j	2e98 <game_assets_init+0x304>
    2fc0:	00235e93          	srli	t4,t1,0x2
    2fc4:	800f0793          	addi	a5,t5,-2048
    2fc8:	eddb88e3          	beq	s7,t4,2e98 <game_assets_init+0x304>
    2fcc:	01db8eb3          	add	t4,s7,t4
    2fd0:	00700d13          	li	s10,7
    2fd4:	00080793          	mv	a5,a6
    2fd8:	edae90e3          	bne	t4,s10,2e98 <game_assets_init+0x304>
    2fdc:	800f0793          	addi	a5,t5,-2048
    2fe0:	eb9ff06f          	j	2e98 <game_assets_init+0x304>
    2fe4:	ffe30e93          	addi	t4,t1,-2
    2fe8:	00300d13          	li	s10,3
    2fec:	00080793          	mv	a5,a6
    2ff0:	ebdd64e3          	bltu	s10,t4,2e98 <game_assets_init+0x304>
    2ff4:	000087b7          	lui	a5,0x8
    2ff8:	fff78793          	addi	a5,a5,-1 # 7fff <__freertos_irq_stack_top+0x22bf>
    2ffc:	e9dff06f          	j	2e98 <game_assets_init+0x304>
    3000:	ff030d13          	addi	s10,t1,-16
    3004:	000d5463          	bgez	s10,300c <game_assets_init+0x478>
    3008:	00048d13          	mv	s10,s1
    300c:	ffcf8e93          	addi	t4,t6,-4
    3010:	01800d93          	li	s11,24
    3014:	00080793          	mv	a5,a6
    3018:	e9dde0e3          	bltu	s11,t4,2e98 <game_assets_init+0x304>
    301c:	001ede93          	srli	t4,t4,0x1
    3020:	001e8e93          	addi	t4,t4,1
    3024:	e7aeeae3          	bltu	t4,s10,2e98 <game_assets_init+0x304>
    3028:	00200e93          	li	t4,2
    302c:	67f00793          	li	a5,1663
    3030:	e7aec4e3          	blt	t4,s10,2e98 <game_assets_init+0x304>
    3034:	ffff0793          	addi	a5,t5,-1
    3038:	e61ff06f          	j	2e98 <game_assets_init+0x304>
    303c:	fe030e93          	addi	t4,t1,-32
    3040:	fe0f8793          	addi	a5,t6,-32
    3044:	02f787b3          	mul	a5,a5,a5
    3048:	2a300d13          	li	s10,675
    304c:	03de8eb3          	mul	t4,t4,t4
    3050:	00fe8eb3          	add	t4,t4,a5
    3054:	00080793          	mv	a5,a6
    3058:	e5dd40e3          	blt	s10,t4,2e98 <game_assets_init+0x304>
    305c:	000087b7          	lui	a5,0x8
    3060:	0ff00d13          	li	s10,255
    3064:	81f78793          	addi	a5,a5,-2017 # 781f <__freertos_irq_stack_top+0x1adf>
    3068:	e3dd48e3          	blt	s10,t4,2e98 <game_assets_init+0x304>
    306c:	d00f0793          	addi	a5,t5,-768
    3070:	e29ff06f          	j	2e98 <game_assets_init+0x304>
    3074:	03000e93          	li	t4,48
    3078:	00080793          	mv	a5,a6
    307c:	e1aecee3          	blt	t4,s10,2e98 <game_assets_init+0x304>
    3080:	fe0f0793          	addi	a5,t5,-32
    3084:	e15ff06f          	j	2e98 <game_assets_init+0x304>
    3088:	00168693          	addi	a3,a3,1
    308c:	01a00793          	li	a5,26
    3090:	00240413          	addi	s0,s0,2
    3094:	02058593          	addi	a1,a1,32
    3098:	00f68c63          	beq	a3,a5,30b0 <game_assets_init+0x51c>
    309c:	01300793          	li	a5,19
    30a0:	bcf698e3          	bne	a3,a5,2c70 <game_assets_init+0xdc>
    30a4:	00a00293          	li	t0,10
    30a8:	c0dff06f          	j	2cb4 <game_assets_init+0x120>
    30ac:	ffe00513          	li	a0,-2
    30b0:	06c12403          	lw	s0,108(sp)
    30b4:	06812483          	lw	s1,104(sp)
    30b8:	06412903          	lw	s2,100(sp)
    30bc:	06012983          	lw	s3,96(sp)
    30c0:	05c12a03          	lw	s4,92(sp)
    30c4:	05812a83          	lw	s5,88(sp)
    30c8:	05412b03          	lw	s6,84(sp)
    30cc:	05012b83          	lw	s7,80(sp)
    30d0:	04c12c03          	lw	s8,76(sp)
    30d4:	04812c83          	lw	s9,72(sp)
    30d8:	04412d03          	lw	s10,68(sp)
    30dc:	04012d83          	lw	s11,64(sp)
    30e0:	07010113          	addi	sp,sp,112
    30e4:	00008067          	ret
    30e8:	ffc00513          	li	a0,-4
    30ec:	fc5ff06f          	j	30b0 <game_assets_init+0x51c>

000030f0 <__udivdi3>:
    30f0:	00060813          	mv	a6,a2
    30f4:	00050893          	mv	a7,a0
    30f8:	00058713          	mv	a4,a1
    30fc:	0e069263          	bnez	a3,31e0 <__udivdi3+0xf0>
    3100:	14c5f263          	bgeu	a1,a2,3244 <__udivdi3+0x154>
    3104:	000107b7          	lui	a5,0x10
    3108:	20f66263          	bltu	a2,a5,330c <__udivdi3+0x21c>
    310c:	010007b7          	lui	a5,0x1000
    3110:	00f637b3          	sltu	a5,a2,a5
    3114:	40f007b3          	neg	a5,a5
    3118:	ff87f793          	andi	a5,a5,-8
    311c:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xffa2d8>
    3120:	00f65333          	srl	t1,a2,a5
    3124:	00000697          	auipc	a3,0x0
    3128:	69868693          	addi	a3,a3,1688 # 37bc <__clz_tab>
    312c:	006686b3          	add	a3,a3,t1
    3130:	0006c683          	lbu	a3,0(a3)
    3134:	02000313          	li	t1,32
    3138:	00f687b3          	add	a5,a3,a5
    313c:	40f306b3          	sub	a3,t1,a5
    3140:	00f30c63          	beq	t1,a5,3158 <__udivdi3+0x68>
    3144:	00d59733          	sll	a4,a1,a3
    3148:	00f557b3          	srl	a5,a0,a5
    314c:	00d61833          	sll	a6,a2,a3
    3150:	00e7e733          	or	a4,a5,a4
    3154:	00d518b3          	sll	a7,a0,a3
    3158:	01085613          	srli	a2,a6,0x10
    315c:	02c75533          	divu	a0,a4,a2
    3160:	01081693          	slli	a3,a6,0x10
    3164:	0106d693          	srli	a3,a3,0x10
    3168:	0108d793          	srli	a5,a7,0x10
    316c:	02c77733          	remu	a4,a4,a2
    3170:	02a685b3          	mul	a1,a3,a0
    3174:	01071713          	slli	a4,a4,0x10
    3178:	00e7e7b3          	or	a5,a5,a4
    317c:	00b7fc63          	bgeu	a5,a1,3194 <__udivdi3+0xa4>
    3180:	00f807b3          	add	a5,a6,a5
    3184:	fff50713          	addi	a4,a0,-1
    3188:	0107e463          	bltu	a5,a6,3190 <__udivdi3+0xa0>
    318c:	40b7e263          	bltu	a5,a1,3590 <__udivdi3+0x4a0>
    3190:	00070513          	mv	a0,a4
    3194:	40b787b3          	sub	a5,a5,a1
    3198:	02c7d733          	divu	a4,a5,a2
    319c:	01089893          	slli	a7,a7,0x10
    31a0:	0108d893          	srli	a7,a7,0x10
    31a4:	02c7f7b3          	remu	a5,a5,a2
    31a8:	02e686b3          	mul	a3,a3,a4
    31ac:	01079793          	slli	a5,a5,0x10
    31b0:	00f8e8b3          	or	a7,a7,a5
    31b4:	00d8fe63          	bgeu	a7,a3,31d0 <__udivdi3+0xe0>
    31b8:	011808b3          	add	a7,a6,a7
    31bc:	fff70793          	addi	a5,a4,-1
    31c0:	0108e663          	bltu	a7,a6,31cc <__udivdi3+0xdc>
    31c4:	ffe70713          	addi	a4,a4,-2
    31c8:	00d8e463          	bltu	a7,a3,31d0 <__udivdi3+0xe0>
    31cc:	00078713          	mv	a4,a5
    31d0:	01051513          	slli	a0,a0,0x10
    31d4:	00e56533          	or	a0,a0,a4
    31d8:	00000593          	li	a1,0
    31dc:	00008067          	ret
    31e0:	00d5f863          	bgeu	a1,a3,31f0 <__udivdi3+0x100>
    31e4:	00000593          	li	a1,0
    31e8:	00000513          	li	a0,0
    31ec:	00008067          	ret
    31f0:	000107b7          	lui	a5,0x10
    31f4:	1ef6ea63          	bltu	a3,a5,33e8 <__udivdi3+0x2f8>
    31f8:	010007b7          	lui	a5,0x1000
    31fc:	00f6b7b3          	sltu	a5,a3,a5
    3200:	40f007b3          	neg	a5,a5
    3204:	ff87f793          	andi	a5,a5,-8
    3208:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xffa2d8>
    320c:	00f6d833          	srl	a6,a3,a5
    3210:	00000717          	auipc	a4,0x0
    3214:	5ac70713          	addi	a4,a4,1452 # 37bc <__clz_tab>
    3218:	01070733          	add	a4,a4,a6
    321c:	00074703          	lbu	a4,0(a4)
    3220:	02000893          	li	a7,32
    3224:	00f70733          	add	a4,a4,a5
    3228:	40e88833          	sub	a6,a7,a4
    322c:	1ee89663          	bne	a7,a4,3418 <__udivdi3+0x328>
    3230:	32b6e463          	bltu	a3,a1,3558 <__udivdi3+0x468>
    3234:	00c53533          	sltu	a0,a0,a2
    3238:	00154513          	xori	a0,a0,1
    323c:	00000593          	li	a1,0
    3240:	00008067          	ret
    3244:	0c060c63          	beqz	a2,331c <__udivdi3+0x22c>
    3248:	000107b7          	lui	a5,0x10
    324c:	2ef67c63          	bgeu	a2,a5,3544 <__udivdi3+0x454>
    3250:	10063713          	sltiu	a4,a2,256
    3254:	00174713          	xori	a4,a4,1
    3258:	00371713          	slli	a4,a4,0x3
    325c:	00e656b3          	srl	a3,a2,a4
    3260:	00000797          	auipc	a5,0x0
    3264:	55c78793          	addi	a5,a5,1372 # 37bc <__clz_tab>
    3268:	00d787b3          	add	a5,a5,a3
    326c:	0007c783          	lbu	a5,0(a5)
    3270:	02000693          	li	a3,32
    3274:	00e787b3          	add	a5,a5,a4
    3278:	40f68eb3          	sub	t4,a3,a5
    327c:	0cf69463          	bne	a3,a5,3344 <__udivdi3+0x254>
    3280:	40c587b3          	sub	a5,a1,a2
    3284:	01065693          	srli	a3,a2,0x10
    3288:	01061613          	slli	a2,a2,0x10
    328c:	01065613          	srli	a2,a2,0x10
    3290:	00100593          	li	a1,1
    3294:	02d7d533          	divu	a0,a5,a3
    3298:	0108d713          	srli	a4,a7,0x10
    329c:	02d7f7b3          	remu	a5,a5,a3
    32a0:	02c50333          	mul	t1,a0,a2
    32a4:	01079793          	slli	a5,a5,0x10
    32a8:	00f767b3          	or	a5,a4,a5
    32ac:	0067fc63          	bgeu	a5,t1,32c4 <__udivdi3+0x1d4>
    32b0:	00f807b3          	add	a5,a6,a5
    32b4:	fff50713          	addi	a4,a0,-1
    32b8:	0107e463          	bltu	a5,a6,32c0 <__udivdi3+0x1d0>
    32bc:	2c67e463          	bltu	a5,t1,3584 <__udivdi3+0x494>
    32c0:	00070513          	mv	a0,a4
    32c4:	406787b3          	sub	a5,a5,t1
    32c8:	02d7d733          	divu	a4,a5,a3
    32cc:	01089893          	slli	a7,a7,0x10
    32d0:	0108d893          	srli	a7,a7,0x10
    32d4:	02d7f7b3          	remu	a5,a5,a3
    32d8:	02c70633          	mul	a2,a4,a2
    32dc:	01079793          	slli	a5,a5,0x10
    32e0:	00f8e8b3          	or	a7,a7,a5
    32e4:	00c8fe63          	bgeu	a7,a2,3300 <__udivdi3+0x210>
    32e8:	011808b3          	add	a7,a6,a7
    32ec:	fff70793          	addi	a5,a4,-1
    32f0:	0108e663          	bltu	a7,a6,32fc <__udivdi3+0x20c>
    32f4:	ffe70713          	addi	a4,a4,-2
    32f8:	00c8e463          	bltu	a7,a2,3300 <__udivdi3+0x210>
    32fc:	00078713          	mv	a4,a5
    3300:	01051513          	slli	a0,a0,0x10
    3304:	00e56533          	or	a0,a0,a4
    3308:	00008067          	ret
    330c:	10063793          	sltiu	a5,a2,256
    3310:	0017c793          	xori	a5,a5,1
    3314:	00379793          	slli	a5,a5,0x3
    3318:	e09ff06f          	j	3120 <__udivdi3+0x30>
    331c:	00000693          	li	a3,0
    3320:	00000797          	auipc	a5,0x0
    3324:	49c78793          	addi	a5,a5,1180 # 37bc <__clz_tab>
    3328:	00d787b3          	add	a5,a5,a3
    332c:	0007c783          	lbu	a5,0(a5)
    3330:	00000713          	li	a4,0
    3334:	02000693          	li	a3,32
    3338:	00e787b3          	add	a5,a5,a4
    333c:	40f68eb3          	sub	t4,a3,a5
    3340:	f4f680e3          	beq	a3,a5,3280 <__udivdi3+0x190>
    3344:	01d61833          	sll	a6,a2,t4
    3348:	00f5d333          	srl	t1,a1,a5
    334c:	01085693          	srli	a3,a6,0x10
    3350:	02d35e33          	divu	t3,t1,a3
    3354:	01081613          	slli	a2,a6,0x10
    3358:	01d595b3          	sll	a1,a1,t4
    335c:	01065613          	srli	a2,a2,0x10
    3360:	00f557b3          	srl	a5,a0,a5
    3364:	00b7e7b3          	or	a5,a5,a1
    3368:	0107d713          	srli	a4,a5,0x10
    336c:	01d518b3          	sll	a7,a0,t4
    3370:	02d37333          	remu	t1,t1,a3
    3374:	03c605b3          	mul	a1,a2,t3
    3378:	01031313          	slli	t1,t1,0x10
    337c:	00676733          	or	a4,a4,t1
    3380:	00b77e63          	bgeu	a4,a1,339c <__udivdi3+0x2ac>
    3384:	00e80733          	add	a4,a6,a4
    3388:	fffe0513          	addi	a0,t3,-1
    338c:	1f076463          	bltu	a4,a6,3574 <__udivdi3+0x484>
    3390:	1eb77263          	bgeu	a4,a1,3574 <__udivdi3+0x484>
    3394:	ffee0e13          	addi	t3,t3,-2
    3398:	01070733          	add	a4,a4,a6
    339c:	40b70733          	sub	a4,a4,a1
    33a0:	02d75533          	divu	a0,a4,a3
    33a4:	01079793          	slli	a5,a5,0x10
    33a8:	0107d793          	srli	a5,a5,0x10
    33ac:	02d77733          	remu	a4,a4,a3
    33b0:	02a60333          	mul	t1,a2,a0
    33b4:	01071713          	slli	a4,a4,0x10
    33b8:	00e7e7b3          	or	a5,a5,a4
    33bc:	0067fe63          	bgeu	a5,t1,33d8 <__udivdi3+0x2e8>
    33c0:	00f807b3          	add	a5,a6,a5
    33c4:	fff50713          	addi	a4,a0,-1
    33c8:	1907ee63          	bltu	a5,a6,3564 <__udivdi3+0x474>
    33cc:	1867fc63          	bgeu	a5,t1,3564 <__udivdi3+0x474>
    33d0:	ffe50513          	addi	a0,a0,-2
    33d4:	010787b3          	add	a5,a5,a6
    33d8:	010e1593          	slli	a1,t3,0x10
    33dc:	406787b3          	sub	a5,a5,t1
    33e0:	00a5e5b3          	or	a1,a1,a0
    33e4:	eb1ff06f          	j	3294 <__udivdi3+0x1a4>
    33e8:	1006b793          	sltiu	a5,a3,256
    33ec:	0017c793          	xori	a5,a5,1
    33f0:	00379793          	slli	a5,a5,0x3
    33f4:	00f6d833          	srl	a6,a3,a5
    33f8:	00000717          	auipc	a4,0x0
    33fc:	3c470713          	addi	a4,a4,964 # 37bc <__clz_tab>
    3400:	01070733          	add	a4,a4,a6
    3404:	00074703          	lbu	a4,0(a4)
    3408:	02000893          	li	a7,32
    340c:	00f70733          	add	a4,a4,a5
    3410:	40e88833          	sub	a6,a7,a4
    3414:	e0e88ee3          	beq	a7,a4,3230 <__udivdi3+0x140>
    3418:	00e65e33          	srl	t3,a2,a4
    341c:	010696b3          	sll	a3,a3,a6
    3420:	00de6e33          	or	t3,t3,a3
    3424:	00e5d8b3          	srl	a7,a1,a4
    3428:	010e5e93          	srli	t4,t3,0x10
    342c:	03d8d7b3          	divu	a5,a7,t4
    3430:	010e1313          	slli	t1,t3,0x10
    3434:	010595b3          	sll	a1,a1,a6
    3438:	01035313          	srli	t1,t1,0x10
    343c:	00e55733          	srl	a4,a0,a4
    3440:	00b76733          	or	a4,a4,a1
    3444:	01075693          	srli	a3,a4,0x10
    3448:	01061633          	sll	a2,a2,a6
    344c:	03d8f8b3          	remu	a7,a7,t4
    3450:	02f305b3          	mul	a1,t1,a5
    3454:	01089893          	slli	a7,a7,0x10
    3458:	0116e6b3          	or	a3,a3,a7
    345c:	00b6fe63          	bgeu	a3,a1,3478 <__udivdi3+0x388>
    3460:	00de06b3          	add	a3,t3,a3
    3464:	fff78893          	addi	a7,a5,-1
    3468:	11c6ea63          	bltu	a3,t3,357c <__udivdi3+0x48c>
    346c:	10b6f863          	bgeu	a3,a1,357c <__udivdi3+0x48c>
    3470:	ffe78793          	addi	a5,a5,-2
    3474:	01c686b3          	add	a3,a3,t3
    3478:	40b686b3          	sub	a3,a3,a1
    347c:	03d6d5b3          	divu	a1,a3,t4
    3480:	01071713          	slli	a4,a4,0x10
    3484:	01075713          	srli	a4,a4,0x10
    3488:	03d6f6b3          	remu	a3,a3,t4
    348c:	02b308b3          	mul	a7,t1,a1
    3490:	01069693          	slli	a3,a3,0x10
    3494:	00d76733          	or	a4,a4,a3
    3498:	01177e63          	bgeu	a4,a7,34b4 <__udivdi3+0x3c4>
    349c:	00ee0733          	add	a4,t3,a4
    34a0:	fff58693          	addi	a3,a1,-1
    34a4:	0dc76463          	bltu	a4,t3,356c <__udivdi3+0x47c>
    34a8:	0d177263          	bgeu	a4,a7,356c <__udivdi3+0x47c>
    34ac:	ffe58593          	addi	a1,a1,-2
    34b0:	01c70733          	add	a4,a4,t3
    34b4:	01079793          	slli	a5,a5,0x10
    34b8:	00010eb7          	lui	t4,0x10
    34bc:	00b7e7b3          	or	a5,a5,a1
    34c0:	fffe8693          	addi	a3,t4,-1 # ffff <__freertos_irq_stack_top+0xa2bf>
    34c4:	00d7f5b3          	and	a1,a5,a3
    34c8:	0107d313          	srli	t1,a5,0x10
    34cc:	00d676b3          	and	a3,a2,a3
    34d0:	01065613          	srli	a2,a2,0x10
    34d4:	02d58e33          	mul	t3,a1,a3
    34d8:	41170733          	sub	a4,a4,a7
    34dc:	02d306b3          	mul	a3,t1,a3
    34e0:	010e5893          	srli	a7,t3,0x10
    34e4:	02c585b3          	mul	a1,a1,a2
    34e8:	00d585b3          	add	a1,a1,a3
    34ec:	00b885b3          	add	a1,a7,a1
    34f0:	02c30333          	mul	t1,t1,a2
    34f4:	00d5f463          	bgeu	a1,a3,34fc <__udivdi3+0x40c>
    34f8:	01d30333          	add	t1,t1,t4
    34fc:	0105d693          	srli	a3,a1,0x10
    3500:	006686b3          	add	a3,a3,t1
    3504:	02d76a63          	bltu	a4,a3,3538 <__udivdi3+0x448>
    3508:	00d70863          	beq	a4,a3,3518 <__udivdi3+0x428>
    350c:	00078513          	mv	a0,a5
    3510:	00000593          	li	a1,0
    3514:	00008067          	ret
    3518:	000106b7          	lui	a3,0x10
    351c:	fff68693          	addi	a3,a3,-1 # ffff <__freertos_irq_stack_top+0xa2bf>
    3520:	00d5f733          	and	a4,a1,a3
    3524:	01071713          	slli	a4,a4,0x10
    3528:	00de7e33          	and	t3,t3,a3
    352c:	01051533          	sll	a0,a0,a6
    3530:	01c70733          	add	a4,a4,t3
    3534:	fce57ce3          	bgeu	a0,a4,350c <__udivdi3+0x41c>
    3538:	fff78513          	addi	a0,a5,-1
    353c:	00000593          	li	a1,0
    3540:	00008067          	ret
    3544:	010007b7          	lui	a5,0x1000
    3548:	04f67a63          	bgeu	a2,a5,359c <__udivdi3+0x4ac>
    354c:	01065693          	srli	a3,a2,0x10
    3550:	01000713          	li	a4,16
    3554:	d0dff06f          	j	3260 <__udivdi3+0x170>
    3558:	00000593          	li	a1,0
    355c:	00100513          	li	a0,1
    3560:	00008067          	ret
    3564:	00070513          	mv	a0,a4
    3568:	e71ff06f          	j	33d8 <__udivdi3+0x2e8>
    356c:	00068593          	mv	a1,a3
    3570:	f45ff06f          	j	34b4 <__udivdi3+0x3c4>
    3574:	00050e13          	mv	t3,a0
    3578:	e25ff06f          	j	339c <__udivdi3+0x2ac>
    357c:	00088793          	mv	a5,a7
    3580:	ef9ff06f          	j	3478 <__udivdi3+0x388>
    3584:	ffe50513          	addi	a0,a0,-2
    3588:	010787b3          	add	a5,a5,a6
    358c:	d39ff06f          	j	32c4 <__udivdi3+0x1d4>
    3590:	ffe50513          	addi	a0,a0,-2
    3594:	010787b3          	add	a5,a5,a6
    3598:	bfdff06f          	j	3194 <__udivdi3+0xa4>
    359c:	01865693          	srli	a3,a2,0x18
    35a0:	01800713          	li	a4,24
    35a4:	cbdff06f          	j	3260 <__udivdi3+0x170>
