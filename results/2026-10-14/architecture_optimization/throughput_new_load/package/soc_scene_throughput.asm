
C:\Users\jinch\OneDrive\Competition\FPGA\Engine\build\platform_software\soc_scene_throughput\soc_scene_throughput.elf:     file format elf32-littleriscv


Disassembly of section .init:

00001000 <_start>:
    1000:	00002197          	auipc	gp,0x2
    1004:	64818193          	addi	gp,gp,1608 # 3648 <__global_pointer$>

00001008 <init>:
    1008:	00008117          	auipc	sp,0x8
    100c:	de810113          	addi	sp,sp,-536 # 8df0 <__freertos_irq_stack_top>
    1010:	00002517          	auipc	a0,0x2
    1014:	d4850513          	addi	a0,a0,-696 # 2d58 <counts.0>
    1018:	00002597          	auipc	a1,0x2
    101c:	d4058593          	addi	a1,a1,-704 # 2d58 <counts.0>
    1020:	82418613          	addi	a2,gp,-2012 # 2e6c <__bss_start>
    1024:	00c5fc63          	bgeu	a1,a2,103c <init+0x34>
    1028:	00052283          	lw	t0,0(a0)
    102c:	0055a023          	sw	t0,0(a1)
    1030:	00450513          	addi	a0,a0,4
    1034:	00458593          	addi	a1,a1,4
    1038:	fec5e8e3          	bltu	a1,a2,1028 <init+0x20>
    103c:	82418513          	addi	a0,gp,-2012 # 2e6c <__bss_start>
    1040:	00007597          	auipc	a1,0x7
    1044:	db058593          	addi	a1,a1,-592 # 7df0 <_end>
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
    1064:	f6010113          	addi	sp,sp,-160
    1068:	f80107b7          	lui	a5,0xf8010
    106c:	08112e23          	sw	ra,156(sp)
    1070:	08812c23          	sw	s0,152(sp)
    1074:	08912a23          	sw	s1,148(sp)
    1078:	09212823          	sw	s2,144(sp)
    107c:	09312623          	sw	s3,140(sp)
    1080:	09412423          	sw	s4,136(sp)
    1084:	09512223          	sw	s5,132(sp)
    1088:	09612023          	sw	s6,128(sp)
    108c:	07712e23          	sw	s7,124(sp)
    1090:	07812c23          	sw	s8,120(sp)
    1094:	07912a23          	sw	s9,116(sp)
    1098:	07a12823          	sw	s10,112(sp)
    109c:	07b12623          	sw	s11,108(sp)
    10a0:	0ab00713          	li	a4,171
    10a4:	00e7a423          	sw	a4,8(a5) # f8010008 <__freertos_irq_stack_top+0xf8007218>
    10a8:	00700713          	li	a4,7
    10ac:	00e7a623          	sw	a4,12(a5)
    10b0:	00a00737          	lui	a4,0xa00
    10b4:	00a007b7          	lui	a5,0xa00
    10b8:	72c70693          	addi	a3,a4,1836 # a0072c <__freertos_irq_stack_top+0x9f793c>
    10bc:	00072023          	sw	zero,0(a4)
    10c0:	00470713          	addi	a4,a4,4
    10c4:	fed71ce3          	bne	a4,a3,10bc <main+0x58>
    10c8:	54505737          	lui	a4,0x54505
    10cc:	24670713          	addi	a4,a4,582 # 54505246 <__freertos_irq_stack_top+0x544fc456>
    10d0:	00e7a023          	sw	a4,0(a5) # a00000 <__freertos_irq_stack_top+0x9f7210>
    10d4:	00100413          	li	s0,1
    10d8:	0087a223          	sw	s0,4(a5)
    10dc:	09777737          	lui	a4,0x9777
    10e0:	0087a423          	sw	s0,8(a5)
    10e4:	46970713          	addi	a4,a4,1129 # 9777469 <__freertos_irq_stack_top+0x976e679>
    10e8:	00e7a823          	sw	a4,16(a5)
    10ec:	02000713          	li	a4,32
    10f0:	00e7aa23          	sw	a4,20(a5)
    10f4:	50000913          	li	s2,1280
    10f8:	0127ae23          	sw	s2,28(a5)
    10fc:	2d000493          	li	s1,720
    1100:	0297a023          	sw	s1,32(a5)
    1104:	520000ef          	jal	ra,1624 <flush>
    1108:	f8102537          	lui	a0,0xf8102
    110c:	600010ef          	jal	ra,270c <platform_init>
    1110:	00050663          	beqz	a0,111c <main+0xb8>
    1114:	00100513          	li	a0,1
    1118:	51c000ef          	jal	ra,1634 <fail>
    111c:	10000713          	li	a4,256
    1120:	00200693          	li	a3,2
    1124:	00400613          	li	a2,4
    1128:	00300593          	li	a1,3
    112c:	f8102537          	lui	a0,0xf8102
    1130:	670010ef          	jal	ra,27a0 <platform_schedule>
    1134:	fe0510e3          	bnez	a0,1114 <main+0xb0>
    1138:	00100713          	li	a4,1
    113c:	0000c6b7          	lui	a3,0xc
    1140:	00800637          	lui	a2,0x800
    1144:	008005b7          	lui	a1,0x800
    1148:	00810537          	lui	a0,0x810
    114c:	6b0010ef          	jal	ra,27fc <game_assets_init>
    1150:	0a054c63          	bltz	a0,1208 <main+0x1a4>
    1154:	ffff8737          	lui	a4,0xffff8
    1158:	008107b7          	lui	a5,0x810
    115c:	00170693          	addi	a3,a4,1 # ffff8001 <__freertos_irq_stack_top+0xfffef211>
    1160:	04e79723          	sh	a4,78(a5) # 81004e <__freertos_irq_stack_top+0x80725e>
    1164:	06d79723          	sh	a3,110(a5)
    1168:	00270693          	addi	a3,a4,2
    116c:	00370713          	addi	a4,a4,3
    1170:	0ae79723          	sh	a4,174(a5)
    1174:	08d79723          	sh	a3,142(a5)
    1178:	04f12023          	sw	a5,64(sp)
    117c:	40078793          	addi	a5,a5,1024
    1180:	04012e23          	sw	zero,92(sp)
    1184:	04f12423          	sw	a5,72(sp)
    1188:	008197b7          	lui	a5,0x819
    118c:	04f12823          	sw	a5,80(sp)
    1190:	04810f23          	sb	s0,94(sp)
    1194:	0081b7b7          	lui	a5,0x81b
    1198:	00001437          	lui	s0,0x1
    119c:	04f12a23          	sw	a5,84(sp)
    11a0:	84140793          	addi	a5,s0,-1983 # 841 <CUSTOM2+0x7e6>
    11a4:	01a00713          	li	a4,26
    11a8:	04f11e23          	sh	a5,92(sp)
    11ac:	a0040413          	addi	s0,s0,-1536
    11b0:	002007b7          	lui	a5,0x200
    11b4:	03010513          	addi	a0,sp,48
    11b8:	04012623          	sw	zero,76(sp)
    11bc:	04012c23          	sw	zero,88(sp)
    11c0:	04e12223          	sw	a4,68(sp)
    11c4:	02f12823          	sw	a5,48(sp)
    11c8:	03212a23          	sw	s2,52(sp)
    11cc:	02912c23          	sw	s1,56(sp)
    11d0:	02812e23          	sw	s0,60(sp)
    11d4:	284010ef          	jal	ra,2458 <software_render>
    11d8:	02051c63          	bnez	a0,1210 <main+0x1ac>
    11dc:	448000ef          	jal	ra,1624 <flush>
    11e0:	00040693          	mv	a3,s0
    11e4:	00000713          	li	a4,0
    11e8:	00400637          	lui	a2,0x400
    11ec:	002005b7          	lui	a1,0x200
    11f0:	f8101537          	lui	a0,0xf8101
    11f4:	035000ef          	jal	ra,1a28 <display_configure>
    11f8:	00100413          	li	s0,1
    11fc:	00050e63          	beqz	a0,1218 <main+0x1b4>
    1200:	00400513          	li	a0,4
    1204:	f15ff06f          	j	1118 <main+0xb4>
    1208:	00200513          	li	a0,2
    120c:	f0dff06f          	j	1118 <main+0xb4>
    1210:	00300513          	li	a0,3
    1214:	f05ff06f          	j	1118 <main+0xb4>
    1218:	f8101537          	lui	a0,0xf8101
    121c:	101000ef          	jal	ra,1b1c <display_config_poll>
    1220:	fe851ce3          	bne	a0,s0,1218 <main+0x1b4>
    1224:	00850637          	lui	a2,0x850
    1228:	008005b7          	lui	a1,0x800
    122c:	f8100537          	lui	a0,0xf8100
    1230:	4d0000ef          	jal	ra,1700 <engine_set_source_window>
    1234:	00050663          	beqz	a0,1240 <main+0x1dc>
    1238:	00500513          	li	a0,5
    123c:	eddff06f          	j	1118 <main+0xb4>
    1240:	00100693          	li	a3,1
    1244:	00100613          	li	a2,1
    1248:	00100593          	li	a1,1
    124c:	f8100537          	lui	a0,0xf8100
    1250:	518000ef          	jal	ra,1768 <engine_cache_configure>
    1254:	fe0512e3          	bnez	a0,1238 <main+0x1d4>
    1258:	04000693          	li	a3,64
    125c:	00804637          	lui	a2,0x804
    1260:	008005b7          	lui	a1,0x800
    1264:	f8100537          	lui	a0,0xf8100
    1268:	55c000ef          	jal	ra,17c4 <engine_cache_policy>
    126c:	fc0516e3          	bnez	a0,1238 <main+0x1d4>
    1270:	03010613          	addi	a2,sp,48
    1274:	f81005b7          	lui	a1,0xf8100
    1278:	f8101537          	lui	a0,0xf8101
    127c:	11d000ef          	jal	ra,1b98 <display_acquire_back>
    1280:	00000493          	li	s1,0
    1284:	0e051463          	bnez	a0,136c <main+0x308>
    1288:	000039b7          	lui	s3,0x3
    128c:	00810937          	lui	s2,0x810
    1290:	00003a37          	lui	s4,0x3
    1294:	00003ab7          	lui	s5,0x3
    1298:	d5898993          	addi	s3,s3,-680 # 2d58 <counts.0>
    129c:	40090913          	addi	s2,s2,1024 # 810400 <__freertos_irq_stack_top+0x807610>
    12a0:	f90a0a13          	addi	s4,s4,-112 # 2f90 <scratch>
    12a4:	e70a8b13          	addi	s6,s5,-400 # 2e70 <after>
    12a8:	00300713          	li	a4,3
    12ac:	02e4f7b3          	remu	a5,s1,a4
    12b0:	12c00413          	li	s0,300
    12b4:	00000693          	li	a3,0
    12b8:	00200513          	li	a0,2
    12bc:	02500813          	li	a6,37
    12c0:	50800893          	li	a7,1288
    12c4:	03d00313          	li	t1,61
    12c8:	2d800e13          	li	t3,728
    12cc:	00700e93          	li	t4,7
    12d0:	06000f13          	li	t5,96
    12d4:	02e4d733          	divu	a4,s1,a4
    12d8:	00279793          	slli	a5,a5,0x2
    12dc:	00f987b3          	add	a5,s3,a5
    12e0:	0007a583          	lw	a1,0(a5) # 200000 <__freertos_irq_stack_top+0x1f7210>
    12e4:	00a007b7          	lui	a5,0xa00
    12e8:	02478793          	addi	a5,a5,36 # a00024 <__freertos_irq_stack_top+0x9f7234>
    12ec:	04b12623          	sw	a1,76(sp)
    12f0:	02848433          	mul	s0,s1,s0
    12f4:	00f40433          	add	s0,s0,a5
    12f8:	00b42023          	sw	a1,0(s0)
    12fc:	00e42223          	sw	a4,4(s0)
    1300:	06b69a63          	bne	a3,a1,1374 <main+0x310>
    1304:	05810793          	addi	a5,sp,88
    1308:	f8b0cbb7          	lui	s7,0xf8b0c
    130c:	ff8bac03          	lw	s8,-8(s7) # f8b0bff8 <__freertos_irq_stack_top+0xf8b03208>
    1310:	00f12823          	sw	a5,16(sp)
    1314:	000017b7          	lui	a5,0x1
    1318:	39878793          	addi	a5,a5,920 # 1398 <main+0x334>
    131c:	00f12623          	sw	a5,12(sp)
    1320:	000087b7          	lui	a5,0x8
    1324:	00f12223          	sw	a5,4(sp)
    1328:	05412783          	lw	a5,84(sp)
    132c:	05012803          	lw	a6,80(sp)
    1330:	00012e23          	sw	zero,28(sp)
    1334:	00f12023          	sw	a5,0(sp)
    1338:	00012c23          	sw	zero,24(sp)
    133c:	00012a23          	sw	zero,20(sp)
    1340:	01412423          	sw	s4,8(sp)
    1344:	39800893          	li	a7,920
    1348:	2d000793          	li	a5,720
    134c:	50000713          	li	a4,1280
    1350:	00090613          	mv	a2,s2
    1354:	01a00593          	li	a1,26
    1358:	00810537          	lui	a0,0x810
    135c:	3f5000ef          	jal	ra,1f50 <engine_build_tiles>
    1360:	08050863          	beqz	a0,13f0 <main+0x38c>
    1364:	00700513          	li	a0,7
    1368:	db1ff06f          	j	1118 <main+0xb4>
    136c:	00600513          	li	a0,6
    1370:	da9ff06f          	j	1118 <main+0xb4>
    1374:	00469613          	slli	a2,a3,0x4
    1378:	01260633          	add	a2,a2,s2
    137c:	04957463          	bgeu	a0,s1,13c4 <main+0x360>
    1380:	03d687b3          	mul	a5,a3,t4
    1384:	03f6f713          	andi	a4,a3,63
    1388:	24070713          	addi	a4,a4,576
    138c:	03f7f793          	andi	a5,a5,63
    1390:	13078793          	addi	a5,a5,304 # 8130 <_end+0x340>
    1394:	00f61123          	sh	a5,2(a2) # 804002 <__freertos_irq_stack_top+0x7fb212>
    1398:	0036f793          	andi	a5,a3,3
    139c:	00278793          	addi	a5,a5,2
    13a0:	00f61223          	sh	a5,4(a2)
    13a4:	0016f793          	andi	a5,a3,1
    13a8:	00d62423          	sw	a3,8(a2)
    13ac:	00d62623          	sw	a3,12(a2)
    13b0:	00e61023          	sh	a4,0(a2)
    13b4:	01e60323          	sb	t5,6(a2)
    13b8:	00f603a3          	sb	a5,7(a2)
    13bc:	00168693          	addi	a3,a3,1 # c001 <__freertos_irq_stack_top+0x3211>
    13c0:	f41ff06f          	j	1300 <main+0x29c>
    13c4:	03068733          	mul	a4,a3,a6
    13c8:	026687b3          	mul	a5,a3,t1
    13cc:	03177733          	remu	a4,a4,a7
    13d0:	03c7f7b3          	remu	a5,a5,t3
    13d4:	ffc70713          	addi	a4,a4,-4
    13d8:	01071713          	slli	a4,a4,0x10
    13dc:	41075713          	srai	a4,a4,0x10
    13e0:	ffc78793          	addi	a5,a5,-4
    13e4:	01079793          	slli	a5,a5,0x10
    13e8:	4107d793          	srai	a5,a5,0x10
    13ec:	fa9ff06f          	j	1394 <main+0x330>
    13f0:	ff8ba783          	lw	a5,-8(s7)
    13f4:	03010513          	addi	a0,sp,48
    13f8:	418787b3          	sub	a5,a5,s8
    13fc:	00f42423          	sw	a5,8(s0)
    1400:	05812783          	lw	a5,88(sp)
    1404:	00f42623          	sw	a5,12(s0)
    1408:	006007b7          	lui	a5,0x600
    140c:	02f12823          	sw	a5,48(sp)
    1410:	048010ef          	jal	ra,2458 <software_render>
    1414:	00050663          	beqz	a0,1420 <main+0x3bc>
    1418:	00800513          	li	a0,8
    141c:	cfdff06f          	j	1118 <main+0xb4>
    1420:	004007b7          	lui	a5,0x400
    1424:	02f12823          	sw	a5,48(sp)
    1428:	1fc000ef          	jal	ra,1624 <flush>
    142c:	00100693          	li	a3,1
    1430:	00100613          	li	a2,1
    1434:	00100593          	li	a1,1
    1438:	f8100537          	lui	a0,0xf8100
    143c:	32c000ef          	jal	ra,1768 <engine_cache_configure>
    1440:	00050663          	beqz	a0,144c <main+0x3e8>
    1444:	00900513          	li	a0,9
    1448:	cd1ff06f          	j	1118 <main+0xb4>
    144c:	03010593          	addi	a1,sp,48
    1450:	f8100537          	lui	a0,0xf8100
    1454:	ff8bac03          	lw	s8,-8(s7)
    1458:	1fc000ef          	jal	ra,1654 <render.constprop.0>
    145c:	ff8ba783          	lw	a5,-8(s7)
    1460:	00000b93          	li	s7,0
    1464:	418787b3          	sub	a5,a5,s8
    1468:	00f42823          	sw	a5,16(s0)
    146c:	1b8000ef          	jal	ra,1624 <flush>
    1470:	006007b7          	lui	a5,0x600
    1474:	ffe00637          	lui	a2,0xffe00
    1478:	007c26b7          	lui	a3,0x7c2
    147c:	00f60733          	add	a4,a2,a5
    1480:	0007d583          	lhu	a1,0(a5) # 600000 <__freertos_irq_stack_top+0x5f7210>
    1484:	00075703          	lhu	a4,0(a4)
    1488:	00e58463          	beq	a1,a4,1490 <main+0x42c>
    148c:	001b8b93          	addi	s7,s7,1
    1490:	00278793          	addi	a5,a5,2
    1494:	fed794e3          	bne	a5,a3,147c <main+0x418>
    1498:	03742023          	sw	s7,32(s0)
    149c:	000b8663          	beqz	s7,14a8 <main+0x444>
    14a0:	00a00513          	li	a0,10
    14a4:	c75ff06f          	j	1118 <main+0xb4>
    14a8:	fff00793          	li	a5,-1
    14ac:	00f42c23          	sw	a5,24(s0)
    14b0:	8b818593          	addi	a1,gp,-1864 # 2f00 <before>
    14b4:	f8102537          	lui	a0,0xf8102
    14b8:	298010ef          	jal	ra,2750 <platform_snapshot>
    14bc:	f8b0c7b7          	lui	a5,0xf8b0c
    14c0:	ff87ad83          	lw	s11,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8b03208>
    14c4:	00000c93          	li	s9,0
    14c8:	f8b0cd37          	lui	s10,0xf8b0c
    14cc:	ff8d2703          	lw	a4,-8(s10) # f8b0bff8 <__freertos_irq_stack_top+0xf8b03208>
    14d0:	03010593          	addi	a1,sp,48
    14d4:	f8100537          	lui	a0,0xf8100
    14d8:	02e12623          	sw	a4,44(sp)
    14dc:	178000ef          	jal	ra,1654 <render.constprop.0>
    14e0:	ff8d2783          	lw	a5,-8(s10)
    14e4:	02c12703          	lw	a4,44(sp)
    14e8:	02000693          	li	a3,32
    14ec:	40e787b3          	sub	a5,a5,a4
    14f0:	028c8713          	addi	a4,s9,40
    14f4:	00271713          	slli	a4,a4,0x2
    14f8:	00e40733          	add	a4,s0,a4
    14fc:	00f72623          	sw	a5,12(a4)
    1500:	01842703          	lw	a4,24(s0)
    1504:	00e7f463          	bgeu	a5,a4,150c <main+0x4a8>
    1508:	00f42c23          	sw	a5,24(s0)
    150c:	01c42703          	lw	a4,28(s0)
    1510:	00f77463          	bgeu	a4,a5,1518 <main+0x4b4>
    1514:	00f42e23          	sw	a5,28(s0)
    1518:	001c8c93          	addi	s9,s9,1
    151c:	fadc98e3          	bne	s9,a3,14cc <main+0x468>
    1520:	f8b0c7b7          	lui	a5,0xf8b0c
    1524:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8b03208>
    1528:	e70a8593          	addi	a1,s5,-400
    152c:	f8102537          	lui	a0,0xf8102
    1530:	41b787b3          	sub	a5,a5,s11
    1534:	00f42a23          	sw	a5,20(s0)
    1538:	218010ef          	jal	ra,2750 <platform_snapshot>
    153c:	00000713          	li	a4,0
    1540:	01000693          	li	a3,16
    1544:	8b818c13          	addi	s8,gp,-1864 # 2f00 <before>
    1548:	02000593          	li	a1,32
    154c:	01668633          	add	a2,a3,s6
    1550:	018687b3          	add	a5,a3,s8
    1554:	00062603          	lw	a2,0(a2) # ffe00000 <__freertos_irq_stack_top+0xffdf7210>
    1558:	0007a783          	lw	a5,0(a5)
    155c:	00468693          	addi	a3,a3,4 # 7c2004 <__freertos_irq_stack_top+0x7b9214>
    1560:	40f60633          	sub	a2,a2,a5
    1564:	00870793          	addi	a5,a4,8
    1568:	00279793          	slli	a5,a5,0x2
    156c:	00f407b3          	add	a5,s0,a5
    1570:	00c7a623          	sw	a2,12(a5)
    1574:	00170713          	addi	a4,a4,1
    1578:	fcb71ae3          	bne	a4,a1,154c <main+0x4e8>
    157c:	0a8000ef          	jal	ra,1624 <flush>
    1580:	006007b7          	lui	a5,0x600
    1584:	ffe00637          	lui	a2,0xffe00
    1588:	007c26b7          	lui	a3,0x7c2
    158c:	00f60733          	add	a4,a2,a5
    1590:	0007d583          	lhu	a1,0(a5) # 600000 <__freertos_irq_stack_top+0x5f7210>
    1594:	00075703          	lhu	a4,0(a4)
    1598:	00e58463          	beq	a1,a4,15a0 <main+0x53c>
    159c:	001b8b93          	addi	s7,s7,1
    15a0:	00278793          	addi	a5,a5,2
    15a4:	fed794e3          	bne	a5,a3,158c <main+0x528>
    15a8:	02042783          	lw	a5,32(s0)
    15ac:	017787b3          	add	a5,a5,s7
    15b0:	02f42023          	sw	a5,32(s0)
    15b4:	000b8663          	beqz	s7,15c0 <main+0x55c>
    15b8:	00c00513          	li	a0,12
    15bc:	b5dff06f          	j	1118 <main+0xb4>
    15c0:	f81017b7          	lui	a5,0xf8101
    15c4:	05c7a703          	lw	a4,92(a5) # f810105c <__freertos_irq_stack_top+0xf80f826c>
    15c8:	02e42223          	sw	a4,36(s0)
    15cc:	0607a783          	lw	a5,96(a5)
    15d0:	02f42423          	sw	a5,40(s0)
    15d4:	02442783          	lw	a5,36(s0)
    15d8:	00079e63          	bnez	a5,15f4 <main+0x590>
    15dc:	02842783          	lw	a5,40(s0)
    15e0:	00079a63          	bnez	a5,15f4 <main+0x590>
    15e4:	09442783          	lw	a5,148(s0)
    15e8:	00079663          	bnez	a5,15f4 <main+0x590>
    15ec:	09842783          	lw	a5,152(s0)
    15f0:	00078663          	beqz	a5,15fc <main+0x598>
    15f4:	00b00513          	li	a0,11
    15f8:	b21ff06f          	j	1118 <main+0xb4>
    15fc:	00148493          	addi	s1,s1,1
    1600:	00a00437          	lui	s0,0xa00
    1604:	00942c23          	sw	s1,24(s0) # a00018 <__freertos_irq_stack_top+0x9f7228>
    1608:	01c000ef          	jal	ra,1624 <flush>
    160c:	00600793          	li	a5,6
    1610:	c8f49ce3          	bne	s1,a5,12a8 <main+0x244>
    1614:	00200793          	li	a5,2
    1618:	00f42423          	sw	a5,8(s0)
    161c:	008000ef          	jal	ra,1624 <flush>
    1620:	0000006f          	j	1620 <main+0x5bc>

00001624 <flush>:
    1624:	0ff0000f          	fence
    1628:	0000500f          	.word	0x0000500f
    162c:	0ff0000f          	fence
    1630:	00008067          	ret

00001634 <fail>:
    1634:	ff010113          	addi	sp,sp,-16
    1638:	00112623          	sw	ra,12(sp)
    163c:	00a007b7          	lui	a5,0xa00
    1640:	00a7a623          	sw	a0,12(a5) # a0000c <__freertos_irq_stack_top+0x9f721c>
    1644:	00300713          	li	a4,3
    1648:	00e7a423          	sw	a4,8(a5)
    164c:	fd9ff0ef          	jal	ra,1624 <flush>
    1650:	0000006f          	j	1650 <fail+0x1c>

00001654 <render.constprop.0>:
    1654:	fe010113          	addi	sp,sp,-32
    1658:	00010693          	mv	a3,sp
    165c:	00810613          	addi	a2,sp,8
    1660:	00812c23          	sw	s0,24(sp)
    1664:	00112e23          	sw	ra,28(sp)
    1668:	00050413          	mv	s0,a0
    166c:	00012423          	sw	zero,8(sp)
    1670:	00012623          	sw	zero,12(sp)
    1674:	7a8000ef          	jal	ra,1e1c <engine_frame_submit>
    1678:	00050663          	beqz	a0,1684 <render.constprop.0+0x30>
    167c:	01400513          	li	a0,20
    1680:	fb5ff0ef          	jal	ra,1634 <fail>
    1684:	00410613          	addi	a2,sp,4
    1688:	00810593          	addi	a1,sp,8
    168c:	00040513          	mv	a0,s0
    1690:	059000ef          	jal	ra,1ee8 <engine_scene_reclaim>
    1694:	fe0508e3          	beqz	a0,1684 <render.constprop.0+0x30>
    1698:	00100793          	li	a5,1
    169c:	00f51663          	bne	a0,a5,16a8 <render.constprop.0+0x54>
    16a0:	00412783          	lw	a5,4(sp)
    16a4:	00078663          	beqz	a5,16b0 <render.constprop.0+0x5c>
    16a8:	01500513          	li	a0,21
    16ac:	fd5ff06f          	j	1680 <render.constprop.0+0x2c>
    16b0:	01c12083          	lw	ra,28(sp)
    16b4:	01812403          	lw	s0,24(sp)
    16b8:	02010113          	addi	sp,sp,32
    16bc:	00008067          	ret

000016c0 <engine_set_window>:
    16c0:	00050793          	mv	a5,a0
    16c4:	02c5fa63          	bgeu	a1,a2,16f8 <engine_set_window+0x38>
    16c8:	10000737          	lui	a4,0x10000
    16cc:	ffe00513          	li	a0,-2
    16d0:	02c76663          	bltu	a4,a2,16fc <engine_set_window+0x3c>
    16d4:	00c7a703          	lw	a4,12(a5)
    16d8:	fff00513          	li	a0,-1
    16dc:	00177713          	andi	a4,a4,1
    16e0:	00071e63          	bnez	a4,16fc <engine_set_window+0x3c>
    16e4:	04b7a023          	sw	a1,64(a5)
    16e8:	04c7a223          	sw	a2,68(a5)
    16ec:	0ff0000f          	fence
    16f0:	00000513          	li	a0,0
    16f4:	00008067          	ret
    16f8:	ffe00513          	li	a0,-2
    16fc:	00008067          	ret

00001700 <engine_set_source_window>:
    1700:	00050793          	mv	a5,a0
    1704:	02c5fa63          	bgeu	a1,a2,1738 <engine_set_source_window+0x38>
    1708:	10000737          	lui	a4,0x10000
    170c:	ffe00513          	li	a0,-2
    1710:	02c76663          	bltu	a4,a2,173c <engine_set_source_window+0x3c>
    1714:	00c7a703          	lw	a4,12(a5)
    1718:	fff00513          	li	a0,-1
    171c:	00177713          	andi	a4,a4,1
    1720:	00071e63          	bnez	a4,173c <engine_set_source_window+0x3c>
    1724:	04b7a423          	sw	a1,72(a5)
    1728:	04c7a623          	sw	a2,76(a5)
    172c:	0ff0000f          	fence
    1730:	00000513          	li	a0,0
    1734:	00008067          	ret
    1738:	ffe00513          	li	a0,-2
    173c:	00008067          	ret

00001740 <engine_begin_frame>:
    1740:	00c52783          	lw	a5,12(a0) # f810200c <__freertos_irq_stack_top+0xf80f921c>
    1744:	0017f793          	andi	a5,a5,1
    1748:	00079c63          	bnez	a5,1760 <engine_begin_frame+0x20>
    174c:	00100793          	li	a5,1
    1750:	06f52e23          	sw	a5,124(a0)
    1754:	0ff0000f          	fence
    1758:	00000513          	li	a0,0
    175c:	00008067          	ret
    1760:	fff00513          	li	a0,-1
    1764:	00008067          	ret

00001768 <engine_cache_configure>:
    1768:	00d66733          	or	a4,a2,a3
    176c:	00050793          	mv	a5,a0
    1770:	00b76733          	or	a4,a4,a1
    1774:	00100513          	li	a0,1
    1778:	02e56a63          	bltu	a0,a4,17ac <engine_cache_configure+0x44>
    177c:	00c7a703          	lw	a4,12(a5)
    1780:	fff00513          	li	a0,-1
    1784:	00177713          	andi	a4,a4,1
    1788:	02071463          	bnez	a4,17b0 <engine_cache_configure+0x48>
    178c:	00161613          	slli	a2,a2,0x1
    1790:	00b665b3          	or	a1,a2,a1
    1794:	00269693          	slli	a3,a3,0x2
    1798:	00d5e5b3          	or	a1,a1,a3
    179c:	0ab7a423          	sw	a1,168(a5)
    17a0:	0ff0000f          	fence
    17a4:	00000513          	li	a0,0
    17a8:	00008067          	ret
    17ac:	ffe00513          	li	a0,-2
    17b0:	00008067          	ret

000017b4 <engine_queue_space>:
    17b4:	08852783          	lw	a5,136(a0)
    17b8:	00800513          	li	a0,8
    17bc:	40f50533          	sub	a0,a0,a5
    17c0:	00008067          	ret

000017c4 <engine_cache_policy>:
    17c4:	00c5e733          	or	a4,a1,a2
    17c8:	07f77713          	andi	a4,a4,127
    17cc:	00050793          	mv	a5,a0
    17d0:	ffe00513          	li	a0,-2
    17d4:	04071e63          	bnez	a4,1830 <engine_cache_policy+0x6c>
    17d8:	04b66c63          	bltu	a2,a1,1830 <engine_cache_policy+0x6c>
    17dc:	10000737          	lui	a4,0x10000
    17e0:	04c76863          	bltu	a4,a2,1830 <engine_cache_policy+0x6c>
    17e4:	40b60733          	sub	a4,a2,a1
    17e8:	00008837          	lui	a6,0x8
    17ec:	04e86263          	bltu	a6,a4,1830 <engine_cache_policy+0x6c>
    17f0:	00010737          	lui	a4,0x10
    17f4:	02e6fe63          	bgeu	a3,a4,1830 <engine_cache_policy+0x6c>
    17f8:	0047a803          	lw	a6,4(a5)
    17fc:	00050737          	lui	a4,0x50
    1800:	ffd00513          	li	a0,-3
    1804:	02e81663          	bne	a6,a4,1830 <engine_cache_policy+0x6c>
    1808:	00c7a703          	lw	a4,12(a5)
    180c:	fff00513          	li	a0,-1
    1810:	00177713          	andi	a4,a4,1
    1814:	00071e63          	bnez	a4,1830 <engine_cache_policy+0x6c>
    1818:	0cb7a823          	sw	a1,208(a5)
    181c:	0cc7aa23          	sw	a2,212(a5)
    1820:	0cd7ac23          	sw	a3,216(a5)
    1824:	0ff0000f          	fence
    1828:	00000513          	li	a0,0
    182c:	00008067          	ret
    1830:	00008067          	ret

00001834 <engine_rect_submit>:
    1834:	01812f83          	lw	t6,24(sp)
    1838:	00050313          	mv	t1,a0
    183c:	01412e83          	lw	t4,20(sp)
    1840:	ffe00513          	li	a0,-2
    1844:	100f8a63          	beqz	t6,1958 <engine_rect_submit+0x124>
    1848:	10060863          	beqz	a2,1958 <engine_rect_submit+0x124>
    184c:	fff58f13          	addi	t5,a1,-1 # f80fffff <__freertos_irq_stack_top+0xf80f720f>
    1850:	00300e13          	li	t3,3
    1854:	11ee6263          	bltu	t3,t5,1958 <engine_rect_submit+0x124>
    1858:	00100e13          	li	t3,1
    185c:	0fc59263          	bne	a1,t3,1940 <engine_rect_submit+0x10c>
    1860:	0e0e9c63          	bnez	t4,1958 <engine_rect_submit+0x124>
    1864:	00100e13          	li	t3,1
    1868:	00032283          	lw	t0,0(t1)
    186c:	01ee1e33          	sll	t3,t3,t5
    1870:	32474f37          	lui	t5,0x32474
    1874:	345f0f13          	addi	t5,t5,837 # 32474345 <__freertos_irq_stack_top+0x3246b555>
    1878:	ffd00513          	li	a0,-3
    187c:	0de29e63          	bne	t0,t5,1958 <engine_rect_submit+0x124>
    1880:	00432283          	lw	t0,4(t1)
    1884:	00050f37          	lui	t5,0x50
    1888:	0de29863          	bne	t0,t5,1958 <engine_rect_submit+0x124>
    188c:	00832f03          	lw	t5,8(t1)
    1890:	010e6e13          	ori	t3,t3,16
    1894:	01ee7f33          	and	t5,t3,t5
    1898:	0dee1063          	bne	t3,t5,1958 <engine_rect_submit+0x124>
    189c:	00c32e03          	lw	t3,12(t1)
    18a0:	fff00513          	li	a0,-1
    18a4:	002e7e13          	andi	t3,t3,2
    18a8:	0a0e1863          	bnez	t3,1958 <engine_rect_submit+0x124>
    18ac:	00b32823          	sw	a1,16(t1)
    18b0:	0a079663          	bnez	a5,195c <engine_rect_submit+0x128>
    18b4:	00032a23          	sw	zero,20(t1)
    18b8:	02032223          	sw	zero,36(t1)
    18bc:	04032c23          	sw	zero,88(t1)
    18c0:	05c32e23          	sw	t3,92(t1)
    18c4:	07032423          	sw	a6,104(t1)
    18c8:	07132623          	sw	a7,108(t1)
    18cc:	00062783          	lw	a5,0(a2) # ffe00000 <__freertos_irq_stack_top+0xffdf7210>
    18d0:	00f32c23          	sw	a5,24(t1)
    18d4:	00c62783          	lw	a5,12(a2)
    18d8:	02f32423          	sw	a5,40(t1)
    18dc:	00462783          	lw	a5,4(a2)
    18e0:	04f32823          	sw	a5,80(t1)
    18e4:	00862783          	lw	a5,8(a2)
    18e8:	04f32a23          	sw	a5,84(t1)
    18ec:	00012783          	lw	a5,0(sp)
    18f0:	06d32023          	sw	a3,96(t1)
    18f4:	06e32223          	sw	a4,100(t1)
    18f8:	00f32e23          	sw	a5,28(t1)
    18fc:	00412783          	lw	a5,4(sp)
    1900:	02f32023          	sw	a5,32(t1)
    1904:	00815783          	lhu	a5,8(sp)
    1908:	02f32623          	sw	a5,44(t1)
    190c:	00c15783          	lhu	a5,12(sp)
    1910:	06f32823          	sw	a5,112(t1)
    1914:	01014783          	lbu	a5,16(sp)
    1918:	06f32a23          	sw	a5,116(t1)
    191c:	07d32c23          	sw	t4,120(t1)
    1920:	0ff0000f          	fence
    1924:	00100793          	li	a5,1
    1928:	02f32823          	sw	a5,48(t1)
    192c:	0ff0000f          	fence
    1930:	03432783          	lw	a5,52(t1)
    1934:	00000513          	li	a0,0
    1938:	00ffa023          	sw	a5,0(t6)
    193c:	00008067          	ret
    1940:	ffe00513          	li	a0,-2
    1944:	00078a63          	beqz	a5,1958 <engine_rect_submit+0x124>
    1948:	01de6863          	bltu	t3,t4,1958 <engine_rect_submit+0x124>
    194c:	f00e8ce3          	beqz	t4,1864 <engine_rect_submit+0x30>
    1950:	00400e13          	li	t3,4
    1954:	f1c588e3          	beq	a1,t3,1864 <engine_rect_submit+0x30>
    1958:	00008067          	ret
    195c:	0007a583          	lw	a1,0(a5)
    1960:	00b32a23          	sw	a1,20(t1)
    1964:	00c7a583          	lw	a1,12(a5)
    1968:	02b32223          	sw	a1,36(t1)
    196c:	0047a583          	lw	a1,4(a5)
    1970:	04b32c23          	sw	a1,88(t1)
    1974:	0087ae03          	lw	t3,8(a5)
    1978:	f49ff06f          	j	18c0 <engine_rect_submit+0x8c>

0000197c <engine_fill_submit>:
    197c:	fc010113          	addi	sp,sp,-64
    1980:	02e12623          	sw	a4,44(sp)
    1984:	0ff00713          	li	a4,255
    1988:	02b12023          	sw	a1,32(sp)
    198c:	02c12223          	sw	a2,36(sp)
    1990:	02d12423          	sw	a3,40(sp)
    1994:	01012c23          	sw	a6,24(sp)
    1998:	00e12823          	sw	a4,16(sp)
    199c:	00f12423          	sw	a5,8(sp)
    19a0:	00d12223          	sw	a3,4(sp)
    19a4:	00c12023          	sw	a2,0(sp)
    19a8:	00012a23          	sw	zero,20(sp)
    19ac:	00012623          	sw	zero,12(sp)
    19b0:	02010613          	addi	a2,sp,32
    19b4:	00000893          	li	a7,0
    19b8:	00000813          	li	a6,0
    19bc:	00000793          	li	a5,0
    19c0:	00000713          	li	a4,0
    19c4:	00000693          	li	a3,0
    19c8:	00100593          	li	a1,1
    19cc:	02112e23          	sw	ra,60(sp)
    19d0:	e65ff0ef          	jal	ra,1834 <engine_rect_submit>
    19d4:	03c12083          	lw	ra,60(sp)
    19d8:	04010113          	addi	sp,sp,64
    19dc:	00008067          	ret

000019e0 <engine_poll>:
    19e0:	00050793          	mv	a5,a0
    19e4:	02060e63          	beqz	a2,1a20 <engine_poll+0x40>
    19e8:	03852703          	lw	a4,56(a0)
    19ec:	00000513          	li	a0,0
    19f0:	40b70733          	sub	a4,a4,a1
    19f4:	02074863          	bltz	a4,1a24 <engine_poll+0x44>
    19f8:	0ff0000f          	fence
    19fc:	0847a703          	lw	a4,132(a5)
    1a00:	0807a783          	lw	a5,128(a5)
    1a04:	00070863          	beqz	a4,1a14 <engine_poll+0x34>
    1a08:	40f585b3          	sub	a1,a1,a5
    1a0c:	0005d463          	bgez	a1,1a14 <engine_poll+0x34>
    1a10:	00000713          	li	a4,0
    1a14:	00e62023          	sw	a4,0(a2)
    1a18:	00100513          	li	a0,1
    1a1c:	00008067          	ret
    1a20:	ffe00513          	li	a0,-2
    1a24:	00008067          	ret

00001a28 <display_configure>:
    1a28:	00050813          	mv	a6,a0
    1a2c:	00052503          	lw	a0,0(a0)
    1a30:	445357b7          	lui	a5,0x44535
    1a34:	03178793          	addi	a5,a5,49 # 44535031 <__freertos_irq_stack_top+0x4452c241>
    1a38:	0cf51a63          	bne	a0,a5,1b0c <display_configure+0xe4>
    1a3c:	00482883          	lw	a7,4(a6) # 8004 <_end+0x214>
    1a40:	000307b7          	lui	a5,0x30
    1a44:	ffd00513          	li	a0,-3
    1a48:	0cf89863          	bne	a7,a5,1b18 <display_configure+0xf0>
    1a4c:	00882783          	lw	a5,8(a6)
    1a50:	ffe00513          	li	a0,-2
    1a54:	0017f893          	andi	a7,a5,1
    1a58:	0c089063          	bnez	a7,1b18 <display_configure+0xf0>
    1a5c:	0087f793          	andi	a5,a5,8
    1a60:	fff00513          	li	a0,-1
    1a64:	0a079a63          	bnez	a5,1b18 <display_configure+0xf0>
    1a68:	00c82783          	lw	a5,12(a6)
    1a6c:	01082883          	lw	a7,16(a6)
    1a70:	ffe00513          	li	a0,-2
    1a74:	0a078263          	beqz	a5,1b18 <display_configure+0xf0>
    1a78:	0a088063          	beqz	a7,1b18 <display_configure+0xf0>
    1a7c:	00d66333          	or	t1,a2,a3
    1a80:	00b36333          	or	t1,t1,a1
    1a84:	00f37313          	andi	t1,t1,15
    1a88:	08031863          	bnez	t1,1b18 <display_configure+0xf0>
    1a8c:	00179793          	slli	a5,a5,0x1
    1a90:	08f6e463          	bltu	a3,a5,1b18 <display_configure+0xf0>
    1a94:	fff88893          	addi	a7,a7,-1
    1a98:	02d88533          	mul	a0,a7,a3
    1a9c:	02d8b8b3          	mulhu	a7,a7,a3
    1aa0:	00f507b3          	add	a5,a0,a5
    1aa4:	00a7b533          	sltu	a0,a5,a0
    1aa8:	01150533          	add	a0,a0,a7
    1aac:	00f588b3          	add	a7,a1,a5
    1ab0:	00b8be33          	sltu	t3,a7,a1
    1ab4:	00f607b3          	add	a5,a2,a5
    1ab8:	00ae0e33          	add	t3,t3,a0
    1abc:	00c7b333          	sltu	t1,a5,a2
    1ac0:	00a30533          	add	a0,t1,a0
    1ac4:	040e1863          	bnez	t3,1b14 <display_configure+0xec>
    1ac8:	10000337          	lui	t1,0x10000
    1acc:	05136463          	bltu	t1,a7,1b14 <display_configure+0xec>
    1ad0:	04051263          	bnez	a0,1b14 <display_configure+0xec>
    1ad4:	04f36063          	bltu	t1,a5,1b14 <display_configure+0xec>
    1ad8:	01167663          	bgeu	a2,a7,1ae4 <display_configure+0xbc>
    1adc:	ffe00513          	li	a0,-2
    1ae0:	02f5ec63          	bltu	a1,a5,1b18 <display_configure+0xf0>
    1ae4:	00b82a23          	sw	a1,20(a6)
    1ae8:	00c82c23          	sw	a2,24(a6)
    1aec:	00d82e23          	sw	a3,28(a6)
    1af0:	02e82023          	sw	a4,32(a6)
    1af4:	0ff0000f          	fence
    1af8:	00100793          	li	a5,1
    1afc:	02f82223          	sw	a5,36(a6)
    1b00:	0ff0000f          	fence
    1b04:	00000513          	li	a0,0
    1b08:	00008067          	ret
    1b0c:	ffd00513          	li	a0,-3
    1b10:	00008067          	ret
    1b14:	ffe00513          	li	a0,-2
    1b18:	00008067          	ret

00001b1c <display_config_poll>:
    1b1c:	00852783          	lw	a5,8(a0)
    1b20:	0087f713          	andi	a4,a5,8
    1b24:	00071c63          	bnez	a4,1b3c <display_config_poll+0x20>
    1b28:	0107f713          	andi	a4,a5,16
    1b2c:	ffe00513          	li	a0,-2
    1b30:	00071863          	bnez	a4,1b40 <display_config_poll+0x24>
    1b34:	0017f513          	andi	a0,a5,1
    1b38:	00008067          	ret
    1b3c:	00000513          	li	a0,0
    1b40:	00008067          	ret

00001b44 <display_acquire_back_cpu>:
    1b44:	00050793          	mv	a5,a0
    1b48:	04058463          	beqz	a1,1b90 <display_acquire_back_cpu+0x4c>
    1b4c:	00852703          	lw	a4,8(a0)
    1b50:	ffe00513          	li	a0,-2
    1b54:	00177693          	andi	a3,a4,1
    1b58:	02068e63          	beqz	a3,1b94 <display_acquire_back_cpu+0x50>
    1b5c:	00277713          	andi	a4,a4,2
    1b60:	fff00513          	li	a0,-1
    1b64:	02070863          	beqz	a4,1b94 <display_acquire_back_cpu+0x50>
    1b68:	0287a703          	lw	a4,40(a5) # 30028 <__freertos_irq_stack_top+0x27238>
    1b6c:	00000513          	li	a0,0
    1b70:	00e5a023          	sw	a4,0(a1)
    1b74:	00c7a703          	lw	a4,12(a5)
    1b78:	00e5a223          	sw	a4,4(a1)
    1b7c:	0107a703          	lw	a4,16(a5)
    1b80:	00e5a423          	sw	a4,8(a1)
    1b84:	01c7a783          	lw	a5,28(a5)
    1b88:	00f5a623          	sw	a5,12(a1)
    1b8c:	00008067          	ret
    1b90:	ffe00513          	li	a0,-2
    1b94:	00008067          	ret

00001b98 <display_acquire_back>:
    1b98:	ff010113          	addi	sp,sp,-16
    1b9c:	00812423          	sw	s0,8(sp)
    1ba0:	00058413          	mv	s0,a1
    1ba4:	00060593          	mv	a1,a2
    1ba8:	00912223          	sw	s1,4(sp)
    1bac:	01212023          	sw	s2,0(sp)
    1bb0:	00112623          	sw	ra,12(sp)
    1bb4:	00050913          	mv	s2,a0
    1bb8:	00060493          	mv	s1,a2
    1bbc:	f89ff0ef          	jal	ra,1b44 <display_acquire_back_cpu>
    1bc0:	02051a63          	bnez	a0,1bf4 <display_acquire_back+0x5c>
    1bc4:	02c92603          	lw	a2,44(s2)
    1bc8:	0004a583          	lw	a1,0(s1)
    1bcc:	00040513          	mv	a0,s0
    1bd0:	af1ff0ef          	jal	ra,16c0 <engine_set_window>
    1bd4:	02051063          	bnez	a0,1bf4 <display_acquire_back+0x5c>
    1bd8:	00040513          	mv	a0,s0
    1bdc:	00812403          	lw	s0,8(sp)
    1be0:	00c12083          	lw	ra,12(sp)
    1be4:	00412483          	lw	s1,4(sp)
    1be8:	00012903          	lw	s2,0(sp)
    1bec:	01010113          	addi	sp,sp,16
    1bf0:	b51ff06f          	j	1740 <engine_begin_frame>
    1bf4:	00c12083          	lw	ra,12(sp)
    1bf8:	00812403          	lw	s0,8(sp)
    1bfc:	00412483          	lw	s1,4(sp)
    1c00:	00012903          	lw	s2,0(sp)
    1c04:	01010113          	addi	sp,sp,16
    1c08:	00008067          	ret

00001c0c <validate>:
    1c0c:	00050713          	mv	a4,a0
    1c10:	ffe00513          	li	a0,-2
    1c14:	0e058e63          	beqz	a1,1d10 <validate+0x104>
    1c18:	0e060c63          	beqz	a2,1d10 <validate+0x104>
    1c1c:	0e068a63          	beqz	a3,1d10 <validate+0x104>
    1c20:	02e5c803          	lbu	a6,46(a1)
    1c24:	00100693          	li	a3,1
    1c28:	0f06e463          	bltu	a3,a6,1d10 <validate+0x104>
    1c2c:	02f5c783          	lbu	a5,47(a1)
    1c30:	0ef6e063          	bltu	a3,a5,1d10 <validate+0x104>
    1c34:	00081463          	bnez	a6,1c3c <validate+0x30>
    1c38:	0c079c63          	bnez	a5,1d10 <validate+0x104>
    1c3c:	0045a683          	lw	a3,4(a1)
    1c40:	ffe00513          	li	a0,-2
    1c44:	0c068663          	beqz	a3,1d10 <validate+0x104>
    1c48:	0085a783          	lw	a5,8(a1)
    1c4c:	000108b7          	lui	a7,0x10
    1c50:	ffe88313          	addi	t1,a7,-2 # fffe <__freertos_irq_stack_top+0x720e>
    1c54:	fff78793          	addi	a5,a5,-1
    1c58:	0af36c63          	bltu	t1,a5,1d10 <validate+0x104>
    1c5c:	0b16fa63          	bgeu	a3,a7,1d10 <validate+0x104>
    1c60:	00c5a303          	lw	t1,12(a1)
    1c64:	0005a783          	lw	a5,0(a1)
    1c68:	0105a503          	lw	a0,16(a1)
    1c6c:	00f367b3          	or	a5,t1,a5
    1c70:	00a7e7b3          	or	a5,a5,a0
    1c74:	0185a503          	lw	a0,24(a1)
    1c78:	00a7e7b3          	or	a5,a5,a0
    1c7c:	00f7f793          	andi	a5,a5,15
    1c80:	ffe00513          	li	a0,-2
    1c84:	08079663          	bnez	a5,1d10 <validate+0x104>
    1c88:	00169693          	slli	a3,a3,0x1
    1c8c:	08d36263          	bltu	t1,a3,1d10 <validate+0x104>
    1c90:	0145a783          	lw	a5,20(a1)
    1c94:	06f8ee63          	bltu	a7,a5,1d10 <validate+0x104>
    1c98:	00080c63          	beqz	a6,1cb0 <validate+0xa4>
    1c9c:	0205a783          	lw	a5,32(a1)
    1ca0:	0245a683          	lw	a3,36(a1)
    1ca4:	00d7e7b3          	or	a5,a5,a3
    1ca8:	00f7f793          	andi	a5,a5,15
    1cac:	06079263          	bnez	a5,1d10 <validate+0x104>
    1cb0:	0dc72683          	lw	a3,220(a4) # 500dc <__freertos_irq_stack_top+0x472ec>
    1cb4:	04000793          	li	a5,64
    1cb8:	ffd00513          	li	a0,-3
    1cbc:	04f69a63          	bne	a3,a5,1d10 <validate+0x104>
    1cc0:	00462783          	lw	a5,4(a2)
    1cc4:	fff00513          	li	a0,-1
    1cc8:	04079463          	bnez	a5,1d10 <validate+0x104>
    1ccc:	00072683          	lw	a3,0(a4)
    1cd0:	324747b7          	lui	a5,0x32474
    1cd4:	34578793          	addi	a5,a5,837 # 32474345 <__freertos_irq_stack_top+0x3246b555>
    1cd8:	ffd00513          	li	a0,-3
    1cdc:	02f69a63          	bne	a3,a5,1d10 <validate+0x104>
    1ce0:	00472683          	lw	a3,4(a4)
    1ce4:	000507b7          	lui	a5,0x50
    1ce8:	02f69463          	bne	a3,a5,1d10 <validate+0x104>
    1cec:	06000793          	li	a5,96
    1cf0:	00080463          	beqz	a6,1cf8 <validate+0xec>
    1cf4:	0e000793          	li	a5,224
    1cf8:	00872703          	lw	a4,8(a4)
    1cfc:	00000513          	li	a0,0
    1d00:	00e7f733          	and	a4,a5,a4
    1d04:	00f70663          	beq	a4,a5,1d10 <validate+0x104>
    1d08:	ffd00513          	li	a0,-3
    1d0c:	00008067          	ret
    1d10:	00008067          	ret

00001d14 <engine_scene_submit>:
    1d14:	fe010113          	addi	sp,sp,-32
    1d18:	00812c23          	sw	s0,24(sp)
    1d1c:	00912a23          	sw	s1,20(sp)
    1d20:	01212823          	sw	s2,16(sp)
    1d24:	01312623          	sw	s3,12(sp)
    1d28:	01412423          	sw	s4,8(sp)
    1d2c:	00112e23          	sw	ra,28(sp)
    1d30:	00050413          	mv	s0,a0
    1d34:	00058493          	mv	s1,a1
    1d38:	00060993          	mv	s3,a2
    1d3c:	00068a13          	mv	s4,a3
    1d40:	ecdff0ef          	jal	ra,1c0c <validate>
    1d44:	00050913          	mv	s2,a0
    1d48:	0a051463          	bnez	a0,1df0 <engine_scene_submit+0xdc>
    1d4c:	00040513          	mv	a0,s0
    1d50:	a65ff0ef          	jal	ra,17b4 <engine_queue_space>
    1d54:	0c050063          	beqz	a0,1e14 <engine_scene_submit+0x100>
    1d58:	02e4c783          	lbu	a5,46(s1)
    1d5c:	00f037b3          	snez	a5,a5
    1d60:	00578793          	addi	a5,a5,5 # 50005 <__freertos_irq_stack_top+0x47215>
    1d64:	00f42823          	sw	a5,16(s0)
    1d68:	0004a783          	lw	a5,0(s1)
    1d6c:	00f42c23          	sw	a5,24(s0)
    1d70:	00c4a783          	lw	a5,12(s1)
    1d74:	02f42423          	sw	a5,40(s0)
    1d78:	0044a783          	lw	a5,4(s1)
    1d7c:	04f42823          	sw	a5,80(s0)
    1d80:	0084a783          	lw	a5,8(s1)
    1d84:	04f42a23          	sw	a5,84(s0)
    1d88:	02c4d783          	lhu	a5,44(s1)
    1d8c:	02f42623          	sw	a5,44(s0)
    1d90:	0104a783          	lw	a5,16(s1)
    1d94:	08f42623          	sw	a5,140(s0)
    1d98:	0144a783          	lw	a5,20(s1)
    1d9c:	08f42823          	sw	a5,144(s0)
    1da0:	0184a783          	lw	a5,24(s1)
    1da4:	08f42a23          	sw	a5,148(s0)
    1da8:	01c4a783          	lw	a5,28(s1)
    1dac:	08f42c23          	sw	a5,152(s0)
    1db0:	0204a783          	lw	a5,32(s1)
    1db4:	08f42e23          	sw	a5,156(s0)
    1db8:	0244a783          	lw	a5,36(s1)
    1dbc:	0af42023          	sw	a5,160(s0)
    1dc0:	0284a783          	lw	a5,40(s1)
    1dc4:	0af42223          	sw	a5,164(s0)
    1dc8:	02f4c783          	lbu	a5,47(s1)
    1dcc:	0cf42623          	sw	a5,204(s0)
    1dd0:	0ff0000f          	fence
    1dd4:	00100793          	li	a5,1
    1dd8:	02f42823          	sw	a5,48(s0)
    1ddc:	0ff0000f          	fence
    1de0:	03442703          	lw	a4,52(s0)
    1de4:	00ea2023          	sw	a4,0(s4)
    1de8:	00e9a023          	sw	a4,0(s3)
    1dec:	00f9a223          	sw	a5,4(s3)
    1df0:	01c12083          	lw	ra,28(sp)
    1df4:	01812403          	lw	s0,24(sp)
    1df8:	01412483          	lw	s1,20(sp)
    1dfc:	00c12983          	lw	s3,12(sp)
    1e00:	00812a03          	lw	s4,8(sp)
    1e04:	00090513          	mv	a0,s2
    1e08:	01012903          	lw	s2,16(sp)
    1e0c:	02010113          	addi	sp,sp,32
    1e10:	00008067          	ret
    1e14:	fff00913          	li	s2,-1
    1e18:	fd9ff06f          	j	1df0 <engine_scene_submit+0xdc>

00001e1c <engine_frame_submit>:
    1e1c:	fd010113          	addi	sp,sp,-48
    1e20:	02812423          	sw	s0,40(sp)
    1e24:	02912223          	sw	s1,36(sp)
    1e28:	03212023          	sw	s2,32(sp)
    1e2c:	01312e23          	sw	s3,28(sp)
    1e30:	02112623          	sw	ra,44(sp)
    1e34:	00050493          	mv	s1,a0
    1e38:	00058413          	mv	s0,a1
    1e3c:	00060913          	mv	s2,a2
    1e40:	00068993          	mv	s3,a3
    1e44:	dc9ff0ef          	jal	ra,1c0c <validate>
    1e48:	08051263          	bnez	a0,1ecc <engine_frame_submit+0xb0>
    1e4c:	02f44783          	lbu	a5,47(s0)
    1e50:	06079c63          	bnez	a5,1ec8 <engine_frame_submit+0xac>
    1e54:	00048513          	mv	a0,s1
    1e58:	95dff0ef          	jal	ra,17b4 <engine_queue_space>
    1e5c:	02e44783          	lbu	a5,46(s0)
    1e60:	00078863          	beqz	a5,1e70 <engine_frame_submit+0x54>
    1e64:	02051c63          	bnez	a0,1e9c <engine_frame_submit+0x80>
    1e68:	fff00513          	li	a0,-1
    1e6c:	0600006f          	j	1ecc <engine_frame_submit+0xb0>
    1e70:	00100793          	li	a5,1
    1e74:	fea7fae3          	bgeu	a5,a0,1e68 <engine_frame_submit+0x4c>
    1e78:	02c45783          	lhu	a5,44(s0)
    1e7c:	00c42703          	lw	a4,12(s0)
    1e80:	00842683          	lw	a3,8(s0)
    1e84:	00442603          	lw	a2,4(s0)
    1e88:	00042583          	lw	a1,0(s0)
    1e8c:	00c10813          	addi	a6,sp,12
    1e90:	00048513          	mv	a0,s1
    1e94:	ae9ff0ef          	jal	ra,197c <engine_fill_submit>
    1e98:	02051a63          	bnez	a0,1ecc <engine_frame_submit+0xb0>
    1e9c:	00040593          	mv	a1,s0
    1ea0:	02812403          	lw	s0,40(sp)
    1ea4:	02c12083          	lw	ra,44(sp)
    1ea8:	00098693          	mv	a3,s3
    1eac:	00090613          	mv	a2,s2
    1eb0:	01c12983          	lw	s3,28(sp)
    1eb4:	02012903          	lw	s2,32(sp)
    1eb8:	00048513          	mv	a0,s1
    1ebc:	02412483          	lw	s1,36(sp)
    1ec0:	03010113          	addi	sp,sp,48
    1ec4:	e51ff06f          	j	1d14 <engine_scene_submit>
    1ec8:	ffe00513          	li	a0,-2
    1ecc:	02c12083          	lw	ra,44(sp)
    1ed0:	02812403          	lw	s0,40(sp)
    1ed4:	02412483          	lw	s1,36(sp)
    1ed8:	02012903          	lw	s2,32(sp)
    1edc:	01c12983          	lw	s3,28(sp)
    1ee0:	03010113          	addi	sp,sp,48
    1ee4:	00008067          	ret

00001ee8 <engine_scene_reclaim>:
    1ee8:	04058e63          	beqz	a1,1f44 <engine_scene_reclaim+0x5c>
    1eec:	ffe00793          	li	a5,-2
    1ef0:	04060c63          	beqz	a2,1f48 <engine_scene_reclaim+0x60>
    1ef4:	0045a783          	lw	a5,4(a1)
    1ef8:	ff010113          	addi	sp,sp,-16
    1efc:	00812423          	sw	s0,8(sp)
    1f00:	00112623          	sw	ra,12(sp)
    1f04:	00058413          	mv	s0,a1
    1f08:	02079063          	bnez	a5,1f28 <engine_scene_reclaim+0x40>
    1f0c:	00062023          	sw	zero,0(a2)
    1f10:	00100793          	li	a5,1
    1f14:	00c12083          	lw	ra,12(sp)
    1f18:	00812403          	lw	s0,8(sp)
    1f1c:	00078513          	mv	a0,a5
    1f20:	01010113          	addi	sp,sp,16
    1f24:	00008067          	ret
    1f28:	0005a583          	lw	a1,0(a1)
    1f2c:	ab5ff0ef          	jal	ra,19e0 <engine_poll>
    1f30:	00100713          	li	a4,1
    1f34:	00050793          	mv	a5,a0
    1f38:	fce51ee3          	bne	a0,a4,1f14 <engine_scene_reclaim+0x2c>
    1f3c:	00042223          	sw	zero,4(s0)
    1f40:	fd1ff06f          	j	1f10 <engine_scene_reclaim+0x28>
    1f44:	ffe00793          	li	a5,-2
    1f48:	00078513          	mv	a0,a5
    1f4c:	00008067          	ret

00001f50 <engine_build_tiles>:
    1f50:	f9010113          	addi	sp,sp,-112
    1f54:	05912223          	sw	s9,68(sp)
    1f58:	00070c93          	mv	s9,a4
    1f5c:	08012703          	lw	a4,128(sp)
    1f60:	05512a23          	sw	s5,84(sp)
    1f64:	05612823          	sw	s6,80(sp)
    1f68:	05812423          	sw	s8,72(sp)
    1f6c:	05a12023          	sw	s10,64(sp)
    1f70:	06112623          	sw	ra,108(sp)
    1f74:	06812423          	sw	s0,104(sp)
    1f78:	06912223          	sw	s1,100(sp)
    1f7c:	07212023          	sw	s2,96(sp)
    1f80:	05312e23          	sw	s3,92(sp)
    1f84:	05412c23          	sw	s4,88(sp)
    1f88:	05712623          	sw	s7,76(sp)
    1f8c:	03b12e23          	sw	s11,60(sp)
    1f90:	00a12423          	sw	a0,8(sp)
    1f94:	00b12823          	sw	a1,16(sp)
    1f98:	01012623          	sw	a6,12(sp)
    1f9c:	00078d13          	mv	s10,a5
    1fa0:	07812a83          	lw	s5,120(sp)
    1fa4:	07c12783          	lw	a5,124(sp)
    1fa8:	08412b03          	lw	s6,132(sp)
    1fac:	08812c03          	lw	s8,136(sp)
    1fb0:	04071263          	bnez	a4,1ff4 <engine_build_tiles+0xa4>
    1fb4:	ffe00513          	li	a0,-2
    1fb8:	06c12083          	lw	ra,108(sp)
    1fbc:	06812403          	lw	s0,104(sp)
    1fc0:	06412483          	lw	s1,100(sp)
    1fc4:	06012903          	lw	s2,96(sp)
    1fc8:	05c12983          	lw	s3,92(sp)
    1fcc:	05812a03          	lw	s4,88(sp)
    1fd0:	05412a83          	lw	s5,84(sp)
    1fd4:	05012b03          	lw	s6,80(sp)
    1fd8:	04c12b83          	lw	s7,76(sp)
    1fdc:	04812c03          	lw	s8,72(sp)
    1fe0:	04412c83          	lw	s9,68(sp)
    1fe4:	04012d03          	lw	s10,64(sp)
    1fe8:	03c12d83          	lw	s11,60(sp)
    1fec:	07010113          	addi	sp,sp,112
    1ff0:	00008067          	ret
    1ff4:	08012703          	lw	a4,128(sp)
    1ff8:	00060413          	mv	s0,a2
    1ffc:	00068a13          	mv	s4,a3
    2000:	00072023          	sw	zero,0(a4)
    2004:	000b0463          	beqz	s6,200c <engine_build_tiles+0xbc>
    2008:	000b2023          	sw	zero,0(s6)
    200c:	00010737          	lui	a4,0x10
    2010:	fffc8693          	addi	a3,s9,-1
    2014:	ffe70713          	addi	a4,a4,-2 # fffe <__freertos_irq_stack_top+0x720e>
    2018:	f8d76ee3          	bltu	a4,a3,1fb4 <engine_build_tiles+0x64>
    201c:	fffd0693          	addi	a3,s10,-1
    2020:	f8d76ae3          	bltu	a4,a3,1fb4 <engine_build_tiles+0x64>
    2024:	000a0863          	beqz	s4,2034 <engine_build_tiles+0xe4>
    2028:	00812703          	lw	a4,8(sp)
    202c:	f80704e3          	beqz	a4,1fb4 <engine_build_tiles+0x64>
    2030:	f80402e3          	beqz	s0,1fb4 <engine_build_tiles+0x64>
    2034:	00c12703          	lw	a4,12(sp)
    2038:	f6070ee3          	beqz	a4,1fb4 <engine_build_tiles+0x64>
    203c:	f60a8ce3          	beqz	s5,1fb4 <engine_build_tiles+0x64>
    2040:	07412703          	lw	a4,116(sp)
    2044:	00070663          	beqz	a4,2050 <engine_build_tiles+0x100>
    2048:	07012703          	lw	a4,112(sp)
    204c:	f60704e3          	beqz	a4,1fb4 <engine_build_tiles+0x64>
    2050:	03fc8993          	addi	s3,s9,63
    2054:	03fd0493          	addi	s1,s10,63
    2058:	0069d993          	srli	s3,s3,0x6
    205c:	0064d493          	srli	s1,s1,0x6
    2060:	033484b3          	mul	s1,s1,s3
    2064:	f498e8e3          	bltu	a7,s1,1fb4 <engine_build_tiles+0x64>
    2068:	f497e6e3          	bltu	a5,s1,1fb4 <engine_build_tiles+0x64>
    206c:	409787b3          	sub	a5,a5,s1
    2070:	0017d793          	srli	a5,a5,0x1
    2074:	f547e0e3          	bltu	a5,s4,1fb4 <engine_build_tiles+0x64>
    2078:	00249913          	slli	s2,s1,0x2
    207c:	012a8933          	add	s2,s5,s2
    2080:	00000b93          	li	s7,0
    2084:	01f00d93          	li	s11,31
    2088:	002b9793          	slli	a5,s7,0x2
    208c:	00fa87b3          	add	a5,s5,a5
    2090:	0007a023          	sw	zero,0(a5)
    2094:	000c0a63          	beqz	s8,20a8 <engine_build_tiles+0x158>
    2098:	01fbf793          	andi	a5,s7,31
    209c:	01b79663          	bne	a5,s11,20a8 <engine_build_tiles+0x158>
    20a0:	08c12503          	lw	a0,140(sp)
    20a4:	000c00e7          	jalr	s8
    20a8:	001b8b93          	addi	s7,s7,1
    20ac:	fd749ee3          	bne	s1,s7,2088 <engine_build_tiles+0x138>
    20b0:	03acb7b3          	mulhu	a5,s9,s10
    20b4:	03ac8733          	mul	a4,s9,s10
    20b8:	02f12623          	sw	a5,44(sp)
    20bc:	00000793          	li	a5,0
    20c0:	02e12423          	sw	a4,40(sp)
    20c4:	000b0463          	beqz	s6,20cc <engine_build_tiles+0x17c>
    20c8:	02810793          	addi	a5,sp,40
    20cc:	00090b93          	mv	s7,s2
    20d0:	00000d93          	li	s11,0
    20d4:	00000313          	li	t1,0
    20d8:	00000f13          	li	t5,0
    20dc:	00100f93          	li	t6,1
    20e0:	074d9e63          	bne	s11,s4,215c <engine_build_tiles+0x20c>
    20e4:	00c12403          	lw	s0,12(sp)
    20e8:	000a8d13          	mv	s10,s5
    20ec:	00000c93          	li	s9,0
    20f0:	00000b93          	li	s7,0
    20f4:	01f00d93          	li	s11,31
    20f8:	01742023          	sw	s7,0(s0)
    20fc:	000d2783          	lw	a5,0(s10)
    2100:	00f42223          	sw	a5,4(s0)
    2104:	017d2023          	sw	s7,0(s10)
    2108:	00fb8bb3          	add	s7,s7,a5
    210c:	000c0a63          	beqz	s8,2120 <engine_build_tiles+0x1d0>
    2110:	01fcf793          	andi	a5,s9,31
    2114:	01b79663          	bne	a5,s11,2120 <engine_build_tiles+0x1d0>
    2118:	08c12503          	lw	a0,140(sp)
    211c:	000c00e7          	jalr	s8
    2120:	001c8c93          	addi	s9,s9,1
    2124:	00840413          	addi	s0,s0,8
    2128:	004d0d13          	addi	s10,s10,4
    212c:	fd9496e3          	bne	s1,s9,20f8 <engine_build_tiles+0x1a8>
    2130:	000104b7          	lui	s1,0x10
    2134:	00000413          	li	s0,0
    2138:	fff00d13          	li	s10,-1
    213c:	fff48493          	addi	s1,s1,-1 # ffff <__freertos_irq_stack_top+0x720f>
    2140:	01f00c93          	li	s9,31
    2144:	27441263          	bne	s0,s4,23a8 <engine_build_tiles+0x458>
    2148:	08012783          	lw	a5,128(sp)
    214c:	0177a023          	sw	s7,0(a5)
    2150:	2e0b1463          	bnez	s6,2438 <engine_build_tiles+0x4e8>
    2154:	00000513          	li	a0,0
    2158:	e61ff06f          	j	1fb8 <engine_build_tiles+0x68>
    215c:	000d8863          	beqz	s11,216c <engine_build_tiles+0x21c>
    2160:	00842683          	lw	a3,8(s0)
    2164:	ff842703          	lw	a4,-8(s0)
    2168:	e4e6e6e3          	bltu	a3,a4,1fb4 <engine_build_tiles+0x64>
    216c:	00445603          	lhu	a2,4(s0)
    2170:	01012703          	lw	a4,16(sp)
    2174:	e4e670e3          	bgeu	a2,a4,1fb4 <engine_build_tiles+0x64>
    2178:	00744283          	lbu	t0,7(s0)
    217c:	e25fece3          	bltu	t6,t0,1fb4 <engine_build_tiles+0x64>
    2180:	00812703          	lw	a4,8(sp)
    2184:	00561613          	slli	a2,a2,0x5
    2188:	00c70633          	add	a2,a4,a2
    218c:	00865583          	lhu	a1,8(a2)
    2190:	e20582e3          	beqz	a1,1fb4 <engine_build_tiles+0x64>
    2194:	00a65503          	lhu	a0,10(a2)
    2198:	e0050ee3          	beqz	a0,1fb4 <engine_build_tiles+0x64>
    219c:	00e64e03          	lbu	t3,14(a2)
    21a0:	00300713          	li	a4,3
    21a4:	e1c768e3          	bltu	a4,t3,1fb4 <engine_build_tiles+0x64>
    21a8:	00062703          	lw	a4,0(a2)
    21ac:	07f77713          	andi	a4,a4,127
    21b0:	e00712e3          	bnez	a4,1fb4 <engine_build_tiles+0x64>
    21b4:	00462703          	lw	a4,4(a2)
    21b8:	00f77693          	andi	a3,a4,15
    21bc:	de069ce3          	bnez	a3,1fb4 <engine_build_tiles+0x64>
    21c0:	00159693          	slli	a3,a1,0x1
    21c4:	ded768e3          	bltu	a4,a3,1fb4 <engine_build_tiles+0x64>
    21c8:	01462703          	lw	a4,20(a2)
    21cc:	de0714e3          	bnez	a4,1fb4 <engine_build_tiles+0x64>
    21d0:	01862703          	lw	a4,24(a2)
    21d4:	de0710e3          	bnez	a4,1fb4 <engine_build_tiles+0x64>
    21d8:	01c62703          	lw	a4,28(a2)
    21dc:	dc071ce3          	bnez	a4,1fb4 <engine_build_tiles+0x64>
    21e0:	00041e83          	lh	t4,0(s0)
    21e4:	00241703          	lh	a4,2(s0)
    21e8:	000e8693          	mv	a3,t4
    21ec:	000ed463          	bgez	t4,21f4 <engine_build_tiles+0x2a4>
    21f0:	00000693          	li	a3,0
    21f4:	00070813          	mv	a6,a4
    21f8:	00075463          	bgez	a4,2200 <engine_build_tiles+0x2b0>
    21fc:	00000813          	li	a6,0
    2200:	01d585b3          	add	a1,a1,t4
    2204:	00bcd463          	bge	s9,a1,220c <engine_build_tiles+0x2bc>
    2208:	000c8593          	mv	a1,s9
    220c:	00e50533          	add	a0,a0,a4
    2210:	00ad5463          	bge	s10,a0,2218 <engine_build_tiles+0x2c8>
    2214:	000d0513          	mv	a0,s10
    2218:	02078e63          	beqz	a5,2254 <engine_build_tiles+0x304>
    221c:	0eb6d263          	bge	a3,a1,2300 <engine_build_tiles+0x3b0>
    2220:	0ea85063          	bge	a6,a0,2300 <engine_build_tiles+0x3b0>
    2224:	40d58733          	sub	a4,a1,a3
    2228:	410503b3          	sub	t2,a0,a6
    222c:	02770eb3          	mul	t4,a4,t2
    2230:	0047a883          	lw	a7,4(a5)
    2234:	027713b3          	mulh	t2,a4,t2
    2238:	0007a703          	lw	a4,0(a5)
    223c:	01d70eb3          	add	t4,a4,t4
    2240:	00eeb733          	sltu	a4,t4,a4
    2244:	01d7a023          	sw	t4,0(a5)
    2248:	007883b3          	add	t2,a7,t2
    224c:	00770733          	add	a4,a4,t2
    2250:	00e7a223          	sw	a4,4(a5)
    2254:	0a028263          	beqz	t0,22f8 <engine_build_tiles+0x3a8>
    2258:	00644703          	lbu	a4,6(s0)
    225c:	0ab6d263          	bge	a3,a1,2300 <engine_build_tiles+0x3b0>
    2260:	0aa85063          	bge	a6,a0,2300 <engine_build_tiles+0x3b0>
    2264:	002e7e13          	andi	t3,t3,2
    2268:	000e0463          	beqz	t3,2270 <engine_build_tiles+0x320>
    226c:	08070a63          	beqz	a4,2300 <engine_build_tiles+0x3b0>
    2270:	fff58593          	addi	a1,a1,-1
    2274:	0065d593          	srli	a1,a1,0x6
    2278:	0066d693          	srli	a3,a3,0x6
    227c:	fff50513          	addi	a0,a0,-1
    2280:	01059713          	slli	a4,a1,0x10
    2284:	00685813          	srli	a6,a6,0x6
    2288:	00655513          	srli	a0,a0,0x6
    228c:	00d76733          	or	a4,a4,a3
    2290:	00eba023          	sw	a4,0(s7)
    2294:	40df8e33          	sub	t3,t6,a3
    2298:	01051713          	slli	a4,a0,0x10
    229c:	410f8633          	sub	a2,t6,a6
    22a0:	00a60633          	add	a2,a2,a0
    22a4:	01076733          	or	a4,a4,a6
    22a8:	00be0e33          	add	t3,t3,a1
    22ac:	00eba223          	sw	a4,4(s7)
    22b0:	02ce0733          	mul	a4,t3,a2
    22b4:	02ce3e33          	mulhu	t3,t3,a2
    22b8:	00e30733          	add	a4,t1,a4
    22bc:	00673633          	sltu	a2,a4,t1
    22c0:	00070313          	mv	t1,a4
    22c4:	01cf0e33          	add	t3,t5,t3
    22c8:	01c60f33          	add	t5,a2,t3
    22cc:	180f1263          	bnez	t5,2450 <engine_build_tiles+0x500>
    22d0:	07412703          	lw	a4,116(sp)
    22d4:	16676e63          	bltu	a4,t1,2450 <engine_build_tiles+0x500>
    22d8:	03098eb3          	mul	t4,s3,a6
    22dc:	00269e13          	slli	t3,a3,0x2
    22e0:	01ca8e33          	add	t3,s5,t3
    22e4:	09056663          	bltu	a0,a6,2370 <engine_build_tiles+0x420>
    22e8:	002e9713          	slli	a4,t4,0x2
    22ec:	01c70733          	add	a4,a4,t3
    22f0:	00068613          	mv	a2,a3
    22f4:	06c0006f          	j	2360 <engine_build_tiles+0x410>
    22f8:	00f64703          	lbu	a4,15(a2)
    22fc:	f61ff06f          	j	225c <engine_build_tiles+0x30c>
    2300:	fff00713          	li	a4,-1
    2304:	00eba023          	sw	a4,0(s7)
    2308:	020c0a63          	beqz	s8,233c <engine_build_tiles+0x3ec>
    230c:	01fdf713          	andi	a4,s11,31
    2310:	01f00693          	li	a3,31
    2314:	02d71463          	bne	a4,a3,233c <engine_build_tiles+0x3ec>
    2318:	08c12503          	lw	a0,140(sp)
    231c:	01e12e23          	sw	t5,28(sp)
    2320:	00612c23          	sw	t1,24(sp)
    2324:	00f12a23          	sw	a5,20(sp)
    2328:	000c00e7          	jalr	s8
    232c:	01412783          	lw	a5,20(sp)
    2330:	01812303          	lw	t1,24(sp)
    2334:	01c12f03          	lw	t5,28(sp)
    2338:	00100f93          	li	t6,1
    233c:	001d8d93          	addi	s11,s11,1
    2340:	008b8b93          	addi	s7,s7,8
    2344:	01040413          	addi	s0,s0,16
    2348:	d99ff06f          	j	20e0 <engine_build_tiles+0x190>
    234c:	00072283          	lw	t0,0(a4)
    2350:	00160613          	addi	a2,a2,1
    2354:	00470713          	addi	a4,a4,4
    2358:	00128293          	addi	t0,t0,1
    235c:	fe572e23          	sw	t0,-4(a4)
    2360:	fec5f6e3          	bgeu	a1,a2,234c <engine_build_tiles+0x3fc>
    2364:	00180813          	addi	a6,a6,1
    2368:	013e8eb3          	add	t4,t4,s3
    236c:	f79ff06f          	j	22e4 <engine_build_tiles+0x394>
    2370:	fc0c06e3          	beqz	s8,233c <engine_build_tiles+0x3ec>
    2374:	01fdf713          	andi	a4,s11,31
    2378:	01f00693          	li	a3,31
    237c:	fcd710e3          	bne	a4,a3,233c <engine_build_tiles+0x3ec>
    2380:	08c12503          	lw	a0,140(sp)
    2384:	01e12e23          	sw	t5,28(sp)
    2388:	00612c23          	sw	t1,24(sp)
    238c:	00f12a23          	sw	a5,20(sp)
    2390:	000c00e7          	jalr	s8
    2394:	01c12f03          	lw	t5,28(sp)
    2398:	01812303          	lw	t1,24(sp)
    239c:	01412783          	lw	a5,20(sp)
    23a0:	00100f93          	li	t6,1
    23a4:	f99ff06f          	j	233c <engine_build_tiles+0x3ec>
    23a8:	00092703          	lw	a4,0(s2)
    23ac:	03a71263          	bne	a4,s10,23d0 <engine_build_tiles+0x480>
    23b0:	000c0a63          	beqz	s8,23c4 <engine_build_tiles+0x474>
    23b4:	01f47793          	andi	a5,s0,31
    23b8:	01979663          	bne	a5,s9,23c4 <engine_build_tiles+0x474>
    23bc:	08c12503          	lw	a0,140(sp)
    23c0:	000c00e7          	jalr	s8
    23c4:	00140413          	addi	s0,s0,1
    23c8:	00890913          	addi	s2,s2,8
    23cc:	d79ff06f          	j	2144 <engine_build_tiles+0x1f4>
    23d0:	00492783          	lw	a5,4(s2)
    23d4:	009778b3          	and	a7,a4,s1
    23d8:	00289513          	slli	a0,a7,0x2
    23dc:	0097f6b3          	and	a3,a5,s1
    23e0:	02d98833          	mul	a6,s3,a3
    23e4:	01075313          	srli	t1,a4,0x10
    23e8:	0107d613          	srli	a2,a5,0x10
    23ec:	00aa8533          	add	a0,s5,a0
    23f0:	fcd660e3          	bltu	a2,a3,23b0 <engine_build_tiles+0x460>
    23f4:	00281793          	slli	a5,a6,0x2
    23f8:	00a787b3          	add	a5,a5,a0
    23fc:	00088593          	mv	a1,a7
    2400:	0280006f          	j	2428 <engine_build_tiles+0x4d8>
    2404:	0007a703          	lw	a4,0(a5)
    2408:	00158593          	addi	a1,a1,1
    240c:	00478793          	addi	a5,a5,4
    2410:	00170e13          	addi	t3,a4,1
    2414:	ffc7ae23          	sw	t3,-4(a5)
    2418:	07012e03          	lw	t3,112(sp)
    241c:	00271713          	slli	a4,a4,0x2
    2420:	00ee0733          	add	a4,t3,a4
    2424:	00872023          	sw	s0,0(a4)
    2428:	fcb37ee3          	bgeu	t1,a1,2404 <engine_build_tiles+0x4b4>
    242c:	00168693          	addi	a3,a3,1 # 7c2001 <__freertos_irq_stack_top+0x7b9211>
    2430:	01380833          	add	a6,a6,s3
    2434:	fbdff06f          	j	23f0 <engine_build_tiles+0x4a0>
    2438:	02c12703          	lw	a4,44(sp)
    243c:	02812783          	lw	a5,40(sp)
    2440:	00070463          	beqz	a4,2448 <engine_build_tiles+0x4f8>
    2444:	fff00793          	li	a5,-1
    2448:	00fb2023          	sw	a5,0(s6)
    244c:	d09ff06f          	j	2154 <engine_build_tiles+0x204>
    2450:	ffc00513          	li	a0,-4
    2454:	b65ff06f          	j	1fb8 <engine_build_tiles+0x68>

00002458 <software_render>:
    2458:	04051463          	bnez	a0,24a0 <software_render+0x48>
    245c:	ffe00513          	li	a0,-2
    2460:	00008067          	ret
    2464:	ffe00513          	li	a0,-2
    2468:	03c12403          	lw	s0,60(sp)
    246c:	03812483          	lw	s1,56(sp)
    2470:	03412903          	lw	s2,52(sp)
    2474:	03012983          	lw	s3,48(sp)
    2478:	02c12a03          	lw	s4,44(sp)
    247c:	02812a83          	lw	s5,40(sp)
    2480:	02412b03          	lw	s6,36(sp)
    2484:	02012b83          	lw	s7,32(sp)
    2488:	01c12c03          	lw	s8,28(sp)
    248c:	01812c83          	lw	s9,24(sp)
    2490:	01412d03          	lw	s10,20(sp)
    2494:	01012d83          	lw	s11,16(sp)
    2498:	04010113          	addi	sp,sp,64
    249c:	00008067          	ret
    24a0:	00452e83          	lw	t4,4(a0)
    24a4:	fa0e8ce3          	beqz	t4,245c <software_render+0x4>
    24a8:	fc010113          	addi	sp,sp,-64
    24ac:	02912c23          	sw	s1,56(sp)
    24b0:	00852483          	lw	s1,8(a0)
    24b4:	02812e23          	sw	s0,60(sp)
    24b8:	03212a23          	sw	s2,52(sp)
    24bc:	03312823          	sw	s3,48(sp)
    24c0:	03412623          	sw	s4,44(sp)
    24c4:	03512423          	sw	s5,40(sp)
    24c8:	03612223          	sw	s6,36(sp)
    24cc:	03712023          	sw	s7,32(sp)
    24d0:	01812e23          	sw	s8,28(sp)
    24d4:	01912c23          	sw	s9,24(sp)
    24d8:	01a12a23          	sw	s10,20(sp)
    24dc:	01b12823          	sw	s11,16(sp)
    24e0:	f80482e3          	beqz	s1,2464 <software_render+0xc>
    24e4:	00c52903          	lw	s2,12(a0)
    24e8:	001e9793          	slli	a5,t4,0x1
    24ec:	f6f96ce3          	bltu	s2,a5,2464 <software_render+0xc>
    24f0:	01052783          	lw	a5,16(a0)
    24f4:	00f12623          	sw	a5,12(sp)
    24f8:	01852783          	lw	a5,24(a0)
    24fc:	00f12223          	sw	a5,4(sp)
    2500:	02f54783          	lbu	a5,47(a0)
    2504:	02078263          	beqz	a5,2528 <software_render+0xd0>
    2508:	01c52783          	lw	a5,28(a0)
    250c:	00000413          	li	s0,0
    2510:	0ff00993          	li	s3,255
    2514:	00f12423          	sw	a5,8(sp)
    2518:	00812783          	lw	a5,8(sp)
    251c:	04879063          	bne	a5,s0,255c <software_render+0x104>
    2520:	00000513          	li	a0,0
    2524:	f45ff06f          	j	2468 <software_render+0x10>
    2528:	00052683          	lw	a3,0(a0)
    252c:	00000713          	li	a4,0
    2530:	00000793          	li	a5,0
    2534:	02c55583          	lhu	a1,44(a0)
    2538:	00179613          	slli	a2,a5,0x1
    253c:	00d60633          	add	a2,a2,a3
    2540:	00b61023          	sh	a1,0(a2)
    2544:	00178793          	addi	a5,a5,1
    2548:	fefe96e3          	bne	t4,a5,2534 <software_render+0xdc>
    254c:	00170713          	addi	a4,a4,1
    2550:	012686b3          	add	a3,a3,s2
    2554:	fce49ee3          	bne	s1,a4,2530 <software_render+0xd8>
    2558:	fb1ff06f          	j	2508 <software_render+0xb0>
    255c:	00412783          	lw	a5,4(sp)
    2560:	00441593          	slli	a1,s0,0x4
    2564:	00f585b3          	add	a1,a1,a5
    2568:	0045d603          	lhu	a2,4(a1)
    256c:	01452783          	lw	a5,20(a0)
    2570:	eef67ae3          	bgeu	a2,a5,2464 <software_render+0xc>
    2574:	0075c783          	lbu	a5,7(a1)
    2578:	00100713          	li	a4,1
    257c:	eef764e3          	bltu	a4,a5,2464 <software_render+0xc>
    2580:	00c12703          	lw	a4,12(sp)
    2584:	00561613          	slli	a2,a2,0x5
    2588:	00c70633          	add	a2,a4,a2
    258c:	00e64283          	lbu	t0,14(a2)
    2590:	00300713          	li	a4,3
    2594:	ec5768e3          	bltu	a4,t0,2464 <software_render+0xc>
    2598:	00865703          	lhu	a4,8(a2)
    259c:	00462d03          	lw	s10,4(a2)
    25a0:	00171693          	slli	a3,a4,0x1
    25a4:	ecdd60e3          	bltu	s10,a3,2464 <software_render+0xc>
    25a8:	06078a63          	beqz	a5,261c <software_render+0x1c4>
    25ac:	0065cf83          	lbu	t6,6(a1)
    25b0:	00059883          	lh	a7,0(a1)
    25b4:	00088a93          	mv	s5,a7
    25b8:	0008d463          	bgez	a7,25c0 <software_render+0x168>
    25bc:	00000a93          	li	s5,0
    25c0:	00259783          	lh	a5,2(a1)
    25c4:	010a9a93          	slli	s5,s5,0x10
    25c8:	410ada93          	srai	s5,s5,0x10
    25cc:	00078813          	mv	a6,a5
    25d0:	0007d463          	bgez	a5,25d8 <software_render+0x180>
    25d4:	00000813          	li	a6,0
    25d8:	01081813          	slli	a6,a6,0x10
    25dc:	41085813          	srai	a6,a6,0x10
    25e0:	00e888b3          	add	a7,a7,a4
    25e4:	00080a13          	mv	s4,a6
    25e8:	011ed463          	bge	t4,a7,25f0 <software_render+0x198>
    25ec:	000e8893          	mv	a7,t4
    25f0:	00a65f03          	lhu	t5,10(a2)
    25f4:	00ff0f33          	add	t5,t5,a5
    25f8:	01e4d463          	bge	s1,t5,2600 <software_render+0x1a8>
    25fc:	00048f13          	mv	t5,s1
    2600:	03280833          	mul	a6,a6,s2
    2604:	0012fd93          	andi	s11,t0,1
    2608:	41f98bb3          	sub	s7,s3,t6
    260c:	0022f293          	andi	t0,t0,2
    2610:	01ea4a63          	blt	s4,t5,2624 <software_render+0x1cc>
    2614:	00140413          	addi	s0,s0,1
    2618:	f01ff06f          	j	2518 <software_render+0xc0>
    261c:	00f64f83          	lbu	t6,15(a2)
    2620:	f91ff06f          	j	25b0 <software_render+0x158>
    2624:	00259303          	lh	t1,2(a1)
    2628:	00052c03          	lw	s8,0(a0)
    262c:	00062783          	lw	a5,0(a2)
    2630:	406a0333          	sub	t1,s4,t1
    2634:	03a30333          	mul	t1,t1,s10
    2638:	01880c33          	add	s8,a6,s8
    263c:	000a8393          	mv	t2,s5
    2640:	00f30333          	add	t1,t1,a5
    2644:	0113c863          	blt	t2,a7,2654 <software_render+0x1fc>
    2648:	001a0a13          	addi	s4,s4,1
    264c:	01280833          	add	a6,a6,s2
    2650:	fc1ff06f          	j	2610 <software_render+0x1b8>
    2654:	00059783          	lh	a5,0(a1)
    2658:	40f387b3          	sub	a5,t2,a5
    265c:	00179793          	slli	a5,a5,0x1
    2660:	00f307b3          	add	a5,t1,a5
    2664:	0007d783          	lhu	a5,0(a5)
    2668:	000d8663          	beqz	s11,2674 <software_render+0x21c>
    266c:	00c65703          	lhu	a4,12(a2)
    2670:	08f70a63          	beq	a4,a5,2704 <software_render+0x2ac>
    2674:	00139b13          	slli	s6,t2,0x1
    2678:	018b0b33          	add	s6,s6,s8
    267c:	08028263          	beqz	t0,2700 <software_render+0x2a8>
    2680:	000b5e03          	lhu	t3,0(s6)
    2684:	0057d713          	srli	a4,a5,0x5
    2688:	03f77713          	andi	a4,a4,63
    268c:	005e5693          	srli	a3,t3,0x5
    2690:	03f6f693          	andi	a3,a3,63
    2694:	037686b3          	mul	a3,a3,s7
    2698:	00be5c93          	srli	s9,t3,0xb
    269c:	01fe7e13          	andi	t3,t3,31
    26a0:	03f70733          	mul	a4,a4,t6
    26a4:	00d70733          	add	a4,a4,a3
    26a8:	00b7d693          	srli	a3,a5,0xb
    26ac:	03f686b3          	mul	a3,a3,t6
    26b0:	01f7f793          	andi	a5,a5,31
    26b4:	07f70713          	addi	a4,a4,127
    26b8:	037c8cb3          	mul	s9,s9,s7
    26bc:	03f787b3          	mul	a5,a5,t6
    26c0:	019686b3          	add	a3,a3,s9
    26c4:	07f68693          	addi	a3,a3,127
    26c8:	037e0e33          	mul	t3,t3,s7
    26cc:	01c787b3          	add	a5,a5,t3
    26d0:	0336d6b3          	divu	a3,a3,s3
    26d4:	07f78793          	addi	a5,a5,127
    26d8:	0337d7b3          	divu	a5,a5,s3
    26dc:	00b69693          	slli	a3,a3,0xb
    26e0:	03375733          	divu	a4,a4,s3
    26e4:	00f6e6b3          	or	a3,a3,a5
    26e8:	01069693          	slli	a3,a3,0x10
    26ec:	0106d693          	srli	a3,a3,0x10
    26f0:	00571713          	slli	a4,a4,0x5
    26f4:	01071713          	slli	a4,a4,0x10
    26f8:	01075713          	srli	a4,a4,0x10
    26fc:	00e6e7b3          	or	a5,a3,a4
    2700:	00fb1023          	sh	a5,0(s6)
    2704:	00138393          	addi	t2,t2,1
    2708:	f3dff06f          	j	2644 <software_render+0x1ec>

0000270c <platform_init>:
    270c:	00052683          	lw	a3,0(a0)
    2710:	504c4737          	lui	a4,0x504c4
    2714:	15470713          	addi	a4,a4,340 # 504c4154 <__freertos_irq_stack_top+0x504bb364>
    2718:	00050793          	mv	a5,a0
    271c:	02e69663          	bne	a3,a4,2748 <platform_init+0x3c>
    2720:	00452683          	lw	a3,4(a0)
    2724:	00010737          	lui	a4,0x10
    2728:	00170713          	addi	a4,a4,1 # 10001 <__freertos_irq_stack_top+0x7211>
    272c:	ffd00513          	li	a0,-3
    2730:	00e69e63          	bne	a3,a4,274c <platform_init+0x40>
    2734:	0487a703          	lw	a4,72(a5)
    2738:	000057b7          	lui	a5,0x5
    273c:	00f71863          	bne	a4,a5,274c <platform_init+0x40>
    2740:	00000513          	li	a0,0
    2744:	00008067          	ret
    2748:	ffd00513          	li	a0,-3
    274c:	00008067          	ret

00002750 <platform_snapshot>:
    2750:	00100793          	li	a5,1
    2754:	02f52823          	sw	a5,48(a0)
    2758:	0ff0000f          	fence
    275c:	03852783          	lw	a5,56(a0)
    2760:	01058593          	addi	a1,a1,16
    2764:	fef5ac23          	sw	a5,-8(a1)
    2768:	03c52703          	lw	a4,60(a0)
    276c:	04052783          	lw	a5,64(a0)
    2770:	fee5a823          	sw	a4,-16(a1)
    2774:	fef5aa23          	sw	a5,-12(a1)
    2778:	04452783          	lw	a5,68(a0)
    277c:	fef5ae23          	sw	a5,-4(a1)
    2780:	10050793          	addi	a5,a0,256
    2784:	18050513          	addi	a0,a0,384
    2788:	0007a703          	lw	a4,0(a5) # 5000 <__global_pointer$+0x19b8>
    278c:	00478793          	addi	a5,a5,4
    2790:	00458593          	addi	a1,a1,4
    2794:	fee5ae23          	sw	a4,-4(a1)
    2798:	fea798e3          	bne	a5,a0,2788 <platform_snapshot+0x38>
    279c:	00008067          	ret

000027a0 <platform_schedule>:
    27a0:	00050793          	mv	a5,a0
    27a4:	00300513          	li	a0,3
    27a8:	04b56663          	bltu	a0,a1,27f4 <platform_schedule+0x54>
    27ac:	fff60813          	addi	a6,a2,-1
    27b0:	0fe00893          	li	a7,254
    27b4:	ffe00513          	li	a0,-2
    27b8:	0508e063          	bltu	a7,a6,27f8 <platform_schedule+0x58>
    27bc:	fff68813          	addi	a6,a3,-1
    27c0:	0308ec63          	bltu	a7,a6,27f8 <platform_schedule+0x58>
    27c4:	00010837          	lui	a6,0x10
    27c8:	fff70893          	addi	a7,a4,-1
    27cc:	ffe80813          	addi	a6,a6,-2 # fffe <__freertos_irq_stack_top+0x720e>
    27d0:	03186463          	bltu	a6,a7,27f8 <platform_schedule+0x58>
    27d4:	02c7a223          	sw	a2,36(a5)
    27d8:	02d7a423          	sw	a3,40(a5)
    27dc:	02e7a623          	sw	a4,44(a5)
    27e0:	0ff0000f          	fence
    27e4:	02b7a023          	sw	a1,32(a5)
    27e8:	0ff0000f          	fence
    27ec:	00000513          	li	a0,0
    27f0:	00008067          	ret
    27f4:	ffe00513          	li	a0,-2
    27f8:	00008067          	ret

000027fc <game_assets_init>:
    27fc:	f9010113          	addi	sp,sp,-112
    2800:	06812623          	sw	s0,108(sp)
    2804:	06912423          	sw	s1,104(sp)
    2808:	07212223          	sw	s2,100(sp)
    280c:	07312023          	sw	s3,96(sp)
    2810:	05412e23          	sw	s4,92(sp)
    2814:	05512c23          	sw	s5,88(sp)
    2818:	05612a23          	sw	s6,84(sp)
    281c:	05712823          	sw	s7,80(sp)
    2820:	05812623          	sw	s8,76(sp)
    2824:	05912423          	sw	s9,72(sp)
    2828:	05a12223          	sw	s10,68(sp)
    282c:	05b12023          	sw	s11,64(sp)
    2830:	00b12a23          	sw	a1,20(sp)
    2834:	02d12023          	sw	a3,32(sp)
    2838:	4c050e63          	beqz	a0,2d14 <game_assets_init+0x518>
    283c:	00050793          	mv	a5,a0
    2840:	ffe00513          	li	a0,-2
    2844:	4c058a63          	beqz	a1,2d18 <game_assets_init+0x51c>
    2848:	00100693          	li	a3,1
    284c:	00d70663          	beq	a4,a3,2858 <game_assets_init+0x5c>
    2850:	00400693          	li	a3,4
    2854:	4cd71263          	bne	a4,a3,2d18 <game_assets_init+0x51c>
    2858:	07f67693          	andi	a3,a2,127
    285c:	ffe00513          	li	a0,-2
    2860:	4a069c63          	bnez	a3,2d18 <game_assets_init+0x51c>
    2864:	00078593          	mv	a1,a5
    2868:	000037b7          	lui	a5,0x3
    286c:	e4078793          	addi	a5,a5,-448 # 2e40 <digits>
    2870:	02f12623          	sw	a5,44(sp)
    2874:	000037b7          	lui	a5,0x3
    2878:	e1c78793          	addi	a5,a5,-484 # 2e1c <labels.2>
    287c:	02f12823          	sw	a5,48(sp)
    2880:	000047b7          	lui	a5,0x4
    2884:	9c978793          	addi	a5,a5,-1591 # 39c9 <__global_pointer$+0x381>
    2888:	02f12a23          	sw	a5,52(sp)
    288c:	000037b7          	lui	a5,0x3
    2890:	00010f37          	lui	t5,0x10
    2894:	d6478793          	addi	a5,a5,-668 # 2d64 <font.1>
    2898:	00175a13          	srli	s4,a4,0x1
    289c:	81018413          	addi	s0,gp,-2032 # 2e58 <colors.0>
    28a0:	00000513          	li	a0,0
    28a4:	ff700293          	li	t0,-9
    28a8:	02000893          	li	a7,32
    28ac:	81ff0813          	addi	a6,t5,-2017 # f81f <__freertos_irq_stack_top+0x6a2f>
    28b0:	02f12e23          	sw	a5,60(sp)
    28b4:	01500793          	li	a5,21
    28b8:	00088e13          	mv	t3,a7
    28bc:	00d7f663          	bgeu	a5,a3,28c8 <game_assets_init+0xcc>
    28c0:	01000e13          	li	t3,16
    28c4:	04000893          	li	a7,64
    28c8:	0000d7b7          	lui	a5,0xd
    28cc:	ffb78793          	addi	a5,a5,-5 # cffb <__freertos_irq_stack_top+0x420b>
    28d0:	02f12c23          	sw	a5,56(sp)
    28d4:	0600006f          	j	2934 <game_assets_init+0x138>
    28d8:	01400793          	li	a5,20
    28dc:	02f68e63          	beq	a3,a5,2918 <game_assets_init+0x11c>
    28e0:	00100793          	li	a5,1
    28e4:	04f68263          	beq	a3,a5,2928 <game_assets_init+0x12c>
    28e8:	00600793          	li	a5,6
    28ec:	16f68263          	beq	a3,a5,2a50 <game_assets_init+0x254>
    28f0:	01012783          	lw	a5,16(sp)
    28f4:	ff878293          	addi	t0,a5,-8
    28f8:	00900793          	li	a5,9
    28fc:	1657f263          	bgeu	a5,t0,2a60 <game_assets_init+0x264>
    2900:	01500793          	li	a5,21
    2904:	01000893          	li	a7,16
    2908:	faf696e3          	bne	a3,a5,28b4 <game_assets_init+0xb8>
    290c:	2d000e13          	li	t3,720
    2910:	00400893          	li	a7,4
    2914:	0200006f          	j	2934 <game_assets_init+0x138>
    2918:	00b00293          	li	t0,11
    291c:	02000e13          	li	t3,32
    2920:	02000893          	li	a7,32
    2924:	0100006f          	j	2934 <game_assets_init+0x138>
    2928:	ff800293          	li	t0,-8
    292c:	04000e13          	li	t3,64
    2930:	04000893          	li	a7,64
    2934:	02e8d8b3          	divu	a7,a7,a4
    2938:	02012303          	lw	t1,32(sp)
    293c:	00050e93          	mv	t4,a0
    2940:	00d12823          	sw	a3,16(sp)
    2944:	02ee5e33          	divu	t3,t3,a4
    2948:	00189393          	slli	t2,a7,0x1
    294c:	00f38393          	addi	t2,t2,15
    2950:	ff03f393          	andi	t2,t2,-16
    2954:	027e07b3          	mul	a5,t3,t2
    2958:	07f78793          	addi	a5,a5,127
    295c:	f807f793          	andi	a5,a5,-128
    2960:	00a78533          	add	a0,a5,a0
    2964:	3ea36663          	bltu	t1,a0,2d50 <game_assets_init+0x554>
    2968:	01d60333          	add	t1,a2,t4
    296c:	00f304b3          	add	s1,t1,a5
    2970:	00c33933          	sltu	s2,t1,a2
    2974:	0064bfb3          	sltu	t6,s1,t1
    2978:	012f8fb3          	add	t6,t6,s2
    297c:	3c0f9a63          	bnez	t6,2d50 <game_assets_init+0x554>
    2980:	10000fb7          	lui	t6,0x10000
    2984:	3c9fe663          	bltu	t6,s1,2d50 <game_assets_init+0x554>
    2988:	0065a023          	sw	t1,0(a1)
    298c:	81f00313          	li	t1,-2017
    2990:	00659623          	sh	t1,12(a1)
    2994:	00100313          	li	t1,1
    2998:	00658723          	sb	t1,14(a1)
    299c:	0065a823          	sw	t1,16(a1)
    29a0:	01412303          	lw	t1,20(sp)
    29a4:	fff00f93          	li	t6,-1
    29a8:	0075a223          	sw	t2,4(a1)
    29ac:	01d30333          	add	t1,t1,t4
    29b0:	00612623          	sw	t1,12(sp)
    29b4:	01159423          	sh	a7,8(a1)
    29b8:	01c59523          	sh	t3,10(a1)
    29bc:	01f587a3          	sb	t6,15(a1)
    29c0:	0005aa23          	sw	zero,20(a1)
    29c4:	0005ac23          	sw	zero,24(a1)
    29c8:	0005ae23          	sw	zero,28(a1)
    29cc:	00000313          	li	t1,0
    29d0:	08f31e63          	bne	t1,a5,2a6c <game_assets_init+0x270>
    29d4:	02c12303          	lw	t1,44(sp)
    29d8:	00129793          	slli	a5,t0,0x1
    29dc:	00000b13          	li	s6,0
    29e0:	00f307b3          	add	a5,t1,a5
    29e4:	02f12223          	sw	a5,36(sp)
    29e8:	00900313          	li	t1,9
    29ec:	fea68793          	addi	a5,a3,-22
    29f0:	026787b3          	mul	a5,a5,t1
    29f4:	03012303          	lw	t1,48(sp)
    29f8:	000a0f93          	mv	t6,s4
    29fc:	00000c13          	li	s8,0
    2a00:	00f307b3          	add	a5,t1,a5
    2a04:	02f12423          	sw	a5,40(sp)
    2a08:	2fcc0463          	beq	s8,t3,2cf0 <game_assets_init+0x4f4>
    2a0c:	002fdb93          	srli	s7,t6,0x2
    2a10:	00300793          	li	a5,3
    2a14:	02fb87b3          	mul	a5,s7,a5
    2a18:	00e00313          	li	t1,14
    2a1c:	01000493          	li	s1,16
    2a20:	414484b3          	sub	s1,s1,s4
    2a24:	00000a93          	li	s5,0
    2a28:	01500c93          	li	s9,21
    2a2c:	00600913          	li	s2,6
    2a30:	40f307b3          	sub	a5,t1,a5
    2a34:	00f12e23          	sw	a5,28(sp)
    2a38:	001fd793          	srli	a5,t6,0x1
    2a3c:	00f12c23          	sw	a5,24(sp)
    2a40:	00c12783          	lw	a5,12(sp)
    2a44:	000a0313          	mv	t1,s4
    2a48:	016789b3          	add	s3,a5,s6
    2a4c:	0d00006f          	j	2b1c <game_assets_init+0x320>
    2a50:	ffd00293          	li	t0,-3
    2a54:	01800e13          	li	t3,24
    2a58:	00800893          	li	a7,8
    2a5c:	ed9ff06f          	j	2934 <game_assets_init+0x138>
    2a60:	01400e13          	li	t3,20
    2a64:	00c00893          	li	a7,12
    2a68:	ecdff06f          	j	2934 <game_assets_init+0x138>
    2a6c:	00c12e83          	lw	t4,12(sp)
    2a70:	006e8eb3          	add	t4,t4,t1
    2a74:	000e8023          	sb	zero,0(t4)
    2a78:	00130313          	addi	t1,t1,1 # 10000001 <__freertos_irq_stack_top+0xfff7211>
    2a7c:	f55ff06f          	j	29d0 <game_assets_init+0x1d4>
    2a80:	0adcf863          	bgeu	s9,a3,2b30 <game_assets_init+0x334>
    2a84:	02f00e93          	li	t4,47
    2a88:	00080793          	mv	a5,a6
    2a8c:	066eea63          	bltu	t4,t1,2b00 <game_assets_init+0x304>
    2a90:	032357b3          	divu	a5,t1,s2
    2a94:	02812e83          	lw	t4,40(sp)
    2a98:	00fe87b3          	add	a5,t4,a5
    2a9c:	0007ce83          	lbu	t4,0(a5)
    2aa0:	00080793          	mv	a5,a6
    2aa4:	040e8e63          	beqz	t4,2b00 <game_assets_init+0x304>
    2aa8:	00d00d13          	li	s10,13
    2aac:	05fd6a63          	bltu	s10,t6,2b00 <game_assets_init+0x304>
    2ab0:	03237d33          	remu	s10,t1,s2
    2ab4:	00500d93          	li	s11,5
    2ab8:	05bd0463          	beq	s10,s11,2b00 <game_assets_init+0x304>
    2abc:	00700793          	li	a5,7
    2ac0:	fbfe8e93          	addi	t4,t4,-65
    2ac4:	02fe8eb3          	mul	t4,t4,a5
    2ac8:	03c12783          	lw	a5,60(sp)
    2acc:	01d78eb3          	add	t4,a5,t4
    2ad0:	01812783          	lw	a5,24(sp)
    2ad4:	00fe8eb3          	add	t4,t4,a5
    2ad8:	000ece83          	lbu	t4,0(t4)
    2adc:	01000793          	li	a5,16
    2ae0:	01a7d7b3          	srl	a5,a5,s10
    2ae4:	00fefeb3          	and	t4,t4,a5
    2ae8:	00080793          	mv	a5,a6
    2aec:	000e8a63          	beqz	t4,2b00 <game_assets_init+0x304>
    2af0:	01600e93          	li	t4,22
    2af4:	d20f0793          	addi	a5,t5,-736
    2af8:	01d69463          	bne	a3,t4,2b00 <game_assets_init+0x304>
    2afc:	7e000793          	li	a5,2016
    2b00:	00f98023          	sb	a5,0(s3)
    2b04:	0087d793          	srli	a5,a5,0x8
    2b08:	00f980a3          	sb	a5,1(s3)
    2b0c:	001a8a93          	addi	s5,s5,1
    2b10:	00298993          	addi	s3,s3,2
    2b14:	00e30333          	add	t1,t1,a4
    2b18:	40e484b3          	sub	s1,s1,a4
    2b1c:	f71a92e3          	bne	s5,a7,2a80 <game_assets_init+0x284>
    2b20:	001c0c13          	addi	s8,s8,1
    2b24:	00ef8fb3          	add	t6,t6,a4
    2b28:	007b0b33          	add	s6,s6,t2
    2b2c:	eddff06f          	j	2a08 <game_assets_init+0x20c>
    2b30:	03412783          	lw	a5,52(sp)
    2b34:	fd9686e3          	beq	a3,s9,2b00 <game_assets_init+0x304>
    2b38:	00900793          	li	a5,9
    2b3c:	0257e863          	bltu	a5,t0,2b6c <game_assets_init+0x370>
    2b40:	02412783          	lw	a5,36(sp)
    2b44:	01c12d03          	lw	s10,28(sp)
    2b48:	0007de83          	lhu	t4,0(a5)
    2b4c:	00235793          	srli	a5,t1,0x2
    2b50:	40fd07b3          	sub	a5,s10,a5
    2b54:	40fedeb3          	sra	t4,t4,a5
    2b58:	001efe93          	andi	t4,t4,1
    2b5c:	00080793          	mv	a5,a6
    2b60:	fa0e80e3          	beqz	t4,2b00 <game_assets_init+0x304>
    2b64:	03812783          	lw	a5,56(sp)
    2b68:	f99ff06f          	j	2b00 <game_assets_init+0x304>
    2b6c:	0f268063          	beq	a3,s2,2c4c <game_assets_init+0x450>
    2b70:	04d96263          	bltu	s2,a3,2bb4 <game_assets_init+0x3b8>
    2b74:	0e068a63          	beqz	a3,2c68 <game_assets_init+0x46c>
    2b78:	00100793          	li	a5,1
    2b7c:	12f68463          	beq	a3,a5,2ca4 <game_assets_init+0x4a8>
    2b80:	ff830e93          	addi	t4,t1,-8
    2b84:	ff8f8793          	addi	a5,t6,-8 # ffffff8 <__freertos_irq_stack_top+0xfff7208>
    2b88:	02f787b3          	mul	a5,a5,a5
    2b8c:	03100d13          	li	s10,49
    2b90:	03de8eb3          	mul	t4,t4,t4
    2b94:	00fe8eb3          	add	t4,t4,a5
    2b98:	00080793          	mv	a5,a6
    2b9c:	f7dd42e3          	blt	s10,t4,2b00 <game_assets_init+0x304>
    2ba0:	00800d13          	li	s10,8
    2ba4:	ffff0793          	addi	a5,t5,-1
    2ba8:	f5dd5ce3          	bge	s10,t4,2b00 <game_assets_init+0x304>
    2bac:	ffc45783          	lhu	a5,-4(s0)
    2bb0:	f51ff06f          	j	2b00 <game_assets_init+0x304>
    2bb4:	01300793          	li	a5,19
    2bb8:	04f68a63          	beq	a3,a5,2c0c <game_assets_init+0x410>
    2bbc:	01400793          	li	a5,20
    2bc0:	06f68463          	beq	a3,a5,2c28 <game_assets_init+0x42c>
    2bc4:	ff830e93          	addi	t4,t1,-8
    2bc8:	ff8f8793          	addi	a5,t6,-8
    2bcc:	02f78db3          	mul	s11,a5,a5
    2bd0:	03de8d33          	mul	s10,t4,t4
    2bd4:	01bd0d33          	add	s10,s10,s11
    2bd8:	00700d93          	li	s11,7
    2bdc:	11b69063          	bne	a3,s11,2cdc <game_assets_init+0x4e0>
    2be0:	41fedd13          	srai	s10,t4,0x1f
    2be4:	01dd4eb3          	xor	t4,s10,t4
    2be8:	41ae8eb3          	sub	t4,t4,s10
    2bec:	41f7dd13          	srai	s10,a5,0x1f
    2bf0:	00fd47b3          	xor	a5,s10,a5
    2bf4:	41a787b3          	sub	a5,a5,s10
    2bf8:	00fe8eb3          	add	t4,t4,a5
    2bfc:	00080793          	mv	a5,a6
    2c00:	f1d6c0e3          	blt	a3,t4,2b00 <game_assets_init+0x304>
    2c04:	67f00793          	li	a5,1663
    2c08:	ef9ff06f          	j	2b00 <game_assets_init+0x304>
    2c0c:	ff430e93          	addi	t4,t1,-12
    2c10:	00700d13          	li	s10,7
    2c14:	00080793          	mv	a5,a6
    2c18:	efdd74e3          	bgeu	s10,t4,2b00 <game_assets_init+0x304>
    2c1c:	000107b7          	lui	a5,0x10
    2c20:	fc078793          	addi	a5,a5,-64 # ffc0 <__freertos_irq_stack_top+0x71d0>
    2c24:	eddff06f          	j	2b00 <game_assets_init+0x304>
    2c28:	00235e93          	srli	t4,t1,0x2
    2c2c:	800f0793          	addi	a5,t5,-2048
    2c30:	eddb88e3          	beq	s7,t4,2b00 <game_assets_init+0x304>
    2c34:	01db8eb3          	add	t4,s7,t4
    2c38:	00700d13          	li	s10,7
    2c3c:	00080793          	mv	a5,a6
    2c40:	edae90e3          	bne	t4,s10,2b00 <game_assets_init+0x304>
    2c44:	800f0793          	addi	a5,t5,-2048
    2c48:	eb9ff06f          	j	2b00 <game_assets_init+0x304>
    2c4c:	ffe30e93          	addi	t4,t1,-2
    2c50:	00300d13          	li	s10,3
    2c54:	00080793          	mv	a5,a6
    2c58:	ebdd64e3          	bltu	s10,t4,2b00 <game_assets_init+0x304>
    2c5c:	000087b7          	lui	a5,0x8
    2c60:	fff78793          	addi	a5,a5,-1 # 7fff <_end+0x20f>
    2c64:	e9dff06f          	j	2b00 <game_assets_init+0x304>
    2c68:	ff030d13          	addi	s10,t1,-16
    2c6c:	000d5463          	bgez	s10,2c74 <game_assets_init+0x478>
    2c70:	00048d13          	mv	s10,s1
    2c74:	ffcf8e93          	addi	t4,t6,-4
    2c78:	01800d93          	li	s11,24
    2c7c:	00080793          	mv	a5,a6
    2c80:	e9dde0e3          	bltu	s11,t4,2b00 <game_assets_init+0x304>
    2c84:	001ede93          	srli	t4,t4,0x1
    2c88:	001e8e93          	addi	t4,t4,1
    2c8c:	e7aeeae3          	bltu	t4,s10,2b00 <game_assets_init+0x304>
    2c90:	00200e93          	li	t4,2
    2c94:	67f00793          	li	a5,1663
    2c98:	e7aec4e3          	blt	t4,s10,2b00 <game_assets_init+0x304>
    2c9c:	ffff0793          	addi	a5,t5,-1
    2ca0:	e61ff06f          	j	2b00 <game_assets_init+0x304>
    2ca4:	fe030e93          	addi	t4,t1,-32
    2ca8:	fe0f8793          	addi	a5,t6,-32
    2cac:	02f787b3          	mul	a5,a5,a5
    2cb0:	2a300d13          	li	s10,675
    2cb4:	03de8eb3          	mul	t4,t4,t4
    2cb8:	00fe8eb3          	add	t4,t4,a5
    2cbc:	00080793          	mv	a5,a6
    2cc0:	e5dd40e3          	blt	s10,t4,2b00 <game_assets_init+0x304>
    2cc4:	000087b7          	lui	a5,0x8
    2cc8:	0ff00d13          	li	s10,255
    2ccc:	81f78793          	addi	a5,a5,-2017 # 781f <__global_pointer$+0x41d7>
    2cd0:	e3dd48e3          	blt	s10,t4,2b00 <game_assets_init+0x304>
    2cd4:	d00f0793          	addi	a5,t5,-768
    2cd8:	e29ff06f          	j	2b00 <game_assets_init+0x304>
    2cdc:	03000e93          	li	t4,48
    2ce0:	00080793          	mv	a5,a6
    2ce4:	e1aecee3          	blt	t4,s10,2b00 <game_assets_init+0x304>
    2ce8:	fe0f0793          	addi	a5,t5,-32
    2cec:	e15ff06f          	j	2b00 <game_assets_init+0x304>
    2cf0:	00168693          	addi	a3,a3,1
    2cf4:	01a00793          	li	a5,26
    2cf8:	00240413          	addi	s0,s0,2
    2cfc:	02058593          	addi	a1,a1,32
    2d00:	00f68c63          	beq	a3,a5,2d18 <game_assets_init+0x51c>
    2d04:	01300793          	li	a5,19
    2d08:	bcf698e3          	bne	a3,a5,28d8 <game_assets_init+0xdc>
    2d0c:	00a00293          	li	t0,10
    2d10:	c0dff06f          	j	291c <game_assets_init+0x120>
    2d14:	ffe00513          	li	a0,-2
    2d18:	06c12403          	lw	s0,108(sp)
    2d1c:	06812483          	lw	s1,104(sp)
    2d20:	06412903          	lw	s2,100(sp)
    2d24:	06012983          	lw	s3,96(sp)
    2d28:	05c12a03          	lw	s4,92(sp)
    2d2c:	05812a83          	lw	s5,88(sp)
    2d30:	05412b03          	lw	s6,84(sp)
    2d34:	05012b83          	lw	s7,80(sp)
    2d38:	04c12c03          	lw	s8,76(sp)
    2d3c:	04812c83          	lw	s9,72(sp)
    2d40:	04412d03          	lw	s10,68(sp)
    2d44:	04012d83          	lw	s11,64(sp)
    2d48:	07010113          	addi	sp,sp,112
    2d4c:	00008067          	ret
    2d50:	ffc00513          	li	a0,-4
    2d54:	fc5ff06f          	j	2d18 <game_assets_init+0x51c>
