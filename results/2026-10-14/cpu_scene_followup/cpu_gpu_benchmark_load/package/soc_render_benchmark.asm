
C:\Users\jinch\OneDrive\Competition\FPGA\Engine\build\platform_software\soc_render_benchmark\soc_render_benchmark.elf:     file format elf32-littleriscv


Disassembly of section .init:

00001000 <_start>:
    1000:	00003197          	auipc	gp,0x3
    1004:	4f018193          	addi	gp,gp,1264 # 44f0 <__global_pointer$>

00001008 <init>:
    1008:	00005117          	auipc	sp,0x5
    100c:	17810113          	addi	sp,sp,376 # 6180 <__freertos_irq_stack_top>
    1010:	00003517          	auipc	a0,0x3
    1014:	9d850513          	addi	a0,a0,-1576 # 39e8 <_data>
    1018:	00003597          	auipc	a1,0x3
    101c:	9d058593          	addi	a1,a1,-1584 # 39e8 <_data>
    1020:	82c18613          	addi	a2,gp,-2004 # 3d1c <__bss_start>
    1024:	00c5fc63          	bgeu	a1,a2,103c <init+0x34>
    1028:	00052283          	lw	t0,0(a0)
    102c:	0055a023          	sw	t0,0(a1)
    1030:	00450513          	addi	a0,a0,4
    1034:	00458593          	addi	a1,a1,4
    1038:	fec5e8e3          	bltu	a1,a2,1028 <init+0x20>
    103c:	82c18513          	addi	a0,gp,-2004 # 3d1c <__bss_start>
    1040:	00004597          	auipc	a1,0x4
    1044:	14058593          	addi	a1,a1,320 # 5180 <_end>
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
    1064:	f4010113          	addi	sp,sp,-192
    1068:	f80107b7          	lui	a5,0xf8010
    106c:	0a112e23          	sw	ra,188(sp)
    1070:	0a812c23          	sw	s0,184(sp)
    1074:	0a912a23          	sw	s1,180(sp)
    1078:	0b212823          	sw	s2,176(sp)
    107c:	0b312623          	sw	s3,172(sp)
    1080:	0b412423          	sw	s4,168(sp)
    1084:	0b512223          	sw	s5,164(sp)
    1088:	0b612023          	sw	s6,160(sp)
    108c:	09712e23          	sw	s7,156(sp)
    1090:	09812c23          	sw	s8,152(sp)
    1094:	09912a23          	sw	s9,148(sp)
    1098:	09a12823          	sw	s10,144(sp)
    109c:	09b12623          	sw	s11,140(sp)
    10a0:	0ab00713          	li	a4,171
    10a4:	00e7a423          	sw	a4,8(a5) # f8010008 <__freertos_irq_stack_top+0xf8009e88>
    10a8:	00700713          	li	a4,7
    10ac:	00e7a623          	sw	a4,12(a5)
    10b0:	00a00737          	lui	a4,0xa00
    10b4:	00a007b7          	lui	a5,0xa00
    10b8:	43070693          	addi	a3,a4,1072 # a00430 <__freertos_irq_stack_top+0x9fa2b0>
    10bc:	00072023          	sw	zero,0(a4)
    10c0:	00470713          	addi	a4,a4,4
    10c4:	fed71ce3          	bne	a4,a3,10bc <main+0x58>
    10c8:	42455737          	lui	a4,0x42455
    10cc:	e3270713          	addi	a4,a4,-462 # 42454e32 <__freertos_irq_stack_top+0x4244ecb2>
    10d0:	00e7a023          	sw	a4,0(a5) # a00000 <__freertos_irq_stack_top+0x9f9e80>
    10d4:	00100713          	li	a4,1
    10d8:	00e7a223          	sw	a4,4(a5)
    10dc:	00e7a423          	sw	a4,8(a5)
    10e0:	09777737          	lui	a4,0x9777
    10e4:	46970713          	addi	a4,a4,1129 # 9777469 <__freertos_irq_stack_top+0x97712e9>
    10e8:	00e7a823          	sw	a4,16(a5)
    10ec:	02000713          	li	a4,32
    10f0:	00e7aa23          	sw	a4,20(a5)
    10f4:	50000493          	li	s1,1280
    10f8:	0097ac23          	sw	s1,24(a5)
    10fc:	2d000413          	li	s0,720
    1100:	0087ae23          	sw	s0,28(a5)
    1104:	71c000ef          	jal	ra,1820 <flush>
    1108:	00100713          	li	a4,1
    110c:	0000c6b7          	lui	a3,0xc
    1110:	00800637          	lui	a2,0x800
    1114:	008005b7          	lui	a1,0x800
    1118:	00810537          	lui	a0,0x810
    111c:	6b9010ef          	jal	ra,2fd4 <game_assets_init>
    1120:	0a054e63          	bltz	a0,11dc <main+0x178>
    1124:	ffff8737          	lui	a4,0xffff8
    1128:	008107b7          	lui	a5,0x810
    112c:	00170693          	addi	a3,a4,1 # ffff8001 <__freertos_irq_stack_top+0xffff1e81>
    1130:	04e79723          	sh	a4,78(a5) # 81004e <__freertos_irq_stack_top+0x809ece>
    1134:	06d79723          	sh	a3,110(a5)
    1138:	00270693          	addi	a3,a4,2
    113c:	00370713          	addi	a4,a4,3
    1140:	0ae79723          	sh	a4,174(a5)
    1144:	08d79723          	sh	a3,142(a5)
    1148:	06f12023          	sw	a5,96(sp)
    114c:	40078793          	addi	a5,a5,1024
    1150:	06f12423          	sw	a5,104(sp)
    1154:	008157b7          	lui	a5,0x815
    1158:	06f12823          	sw	a5,112(sp)
    115c:	008187b7          	lui	a5,0x818
    1160:	00200737          	lui	a4,0x200
    1164:	04812c23          	sw	s0,88(sp)
    1168:	06f12a23          	sw	a5,116(sp)
    116c:	00001437          	lui	s0,0x1
    1170:	000117b7          	lui	a5,0x11
    1174:	04e12823          	sw	a4,80(sp)
    1178:	a0040413          	addi	s0,s0,-1536 # a00 <CUSTOM2+0x9a5>
    117c:	01a00713          	li	a4,26
    1180:	84178793          	addi	a5,a5,-1983 # 10841 <__freertos_irq_stack_top+0xa6c1>
    1184:	05010513          	addi	a0,sp,80
    1188:	04912a23          	sw	s1,84(sp)
    118c:	04812e23          	sw	s0,92(sp)
    1190:	06e12223          	sw	a4,100(sp)
    1194:	06012623          	sw	zero,108(sp)
    1198:	06012c23          	sw	zero,120(sp)
    119c:	06f12e23          	sw	a5,124(sp)
    11a0:	7c0010ef          	jal	ra,2960 <software_render>
    11a4:	04051063          	bnez	a0,11e4 <main+0x180>
    11a8:	04000793          	li	a5,64
    11ac:	06f12623          	sw	a5,108(sp)
    11b0:	670000ef          	jal	ra,1820 <flush>
    11b4:	00040693          	mv	a3,s0
    11b8:	00000713          	li	a4,0
    11bc:	00400637          	lui	a2,0x400
    11c0:	002005b7          	lui	a1,0x200
    11c4:	f8101537          	lui	a0,0xf8101
    11c8:	3dd000ef          	jal	ra,1da4 <display_configure>
    11cc:	00100413          	li	s0,1
    11d0:	00050e63          	beqz	a0,11ec <main+0x188>
    11d4:	00400513          	li	a0,4
    11d8:	0080006f          	j	11e0 <main+0x17c>
    11dc:	00200513          	li	a0,2
    11e0:	099000ef          	jal	ra,1a78 <fail>
    11e4:	00300513          	li	a0,3
    11e8:	ff9ff06f          	j	11e0 <main+0x17c>
    11ec:	f8101537          	lui	a0,0xf8101
    11f0:	4a9000ef          	jal	ra,1e98 <display_config_poll>
    11f4:	fe851ce3          	bne	a0,s0,11ec <main+0x188>
    11f8:	00850637          	lui	a2,0x850
    11fc:	008005b7          	lui	a1,0x800
    1200:	f8100537          	lui	a0,0xf8100
    1204:	0e9000ef          	jal	ra,1aec <engine_set_source_window>
    1208:	00050663          	beqz	a0,1214 <main+0x1b0>
    120c:	00500513          	li	a0,5
    1210:	fd1ff06f          	j	11e0 <main+0x17c>
    1214:	00100693          	li	a3,1
    1218:	00100613          	li	a2,1
    121c:	00100593          	li	a1,1
    1220:	f8100537          	lui	a0,0xf8100
    1224:	131000ef          	jal	ra,1b54 <engine_cache_configure>
    1228:	fe0512e3          	bnez	a0,120c <main+0x1a8>
    122c:	00004c37          	lui	s8,0x4
    1230:	00004937          	lui	s2,0x4
    1234:	00000b93          	li	s7,0
    1238:	120c0c13          	addi	s8,s8,288 # 4120 <scratch>
    123c:	b3018a13          	addi	s4,gp,-1232 # 4020 <ticks>
    1240:	d2090493          	addi	s1,s2,-736 # 3d20 <presented>
    1244:	007b9b13          	slli	s6,s7,0x7
    1248:	00000413          	li	s0,0
    124c:	1f40006f          	j	1440 <main+0x3dc>
    1250:	05010593          	addi	a1,sp,80
    1254:	f8101537          	lui	a0,0xf8101
    1258:	469000ef          	jal	ra,1ec0 <display_acquire_back_cpu>
    125c:	2840006f          	j	14e0 <main+0x47c>
    1260:	800007b7          	lui	a5,0x80000
    1264:	00178793          	addi	a5,a5,1 # 80000001 <__freertos_irq_stack_top+0x7fff9e81>
    1268:	00f407b3          	add	a5,s0,a5
    126c:	02f12423          	sw	a5,40(sp)
    1270:	f8b0c7b7          	lui	a5,0xf8b0c
    1274:	ff87ac83          	lw	s9,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8b05e78>
    1278:	02012823          	sw	zero,48(sp)
    127c:	02012a23          	sw	zero,52(sp)
    1280:	0e0b8063          	beqz	s7,1360 <main+0x2fc>
    1284:	07810793          	addi	a5,sp,120
    1288:	00f12823          	sw	a5,16(sp)
    128c:	41800793          	li	a5,1048
    1290:	00f12623          	sw	a5,12(sp)
    1294:	000087b7          	lui	a5,0x8
    1298:	00f12223          	sw	a5,4(sp)
    129c:	07412783          	lw	a5,116(sp)
    12a0:	07012803          	lw	a6,112(sp)
    12a4:	00810637          	lui	a2,0x810
    12a8:	00f12023          	sw	a5,0(sp)
    12ac:	00012e23          	sw	zero,28(sp)
    12b0:	00012c23          	sw	zero,24(sp)
    12b4:	00012a23          	sw	zero,20(sp)
    12b8:	01812423          	sw	s8,8(sp)
    12bc:	39800893          	li	a7,920
    12c0:	2d000793          	li	a5,720
    12c4:	50000713          	li	a4,1280
    12c8:	04000693          	li	a3,64
    12cc:	40060613          	addi	a2,a2,1024 # 810400 <__freertos_irq_stack_top+0x80a280>
    12d0:	01a00593          	li	a1,26
    12d4:	00810537          	lui	a0,0x810
    12d8:	180010ef          	jal	ra,2458 <engine_build_tiles>
    12dc:	00050663          	beqz	a0,12e8 <main+0x284>
    12e0:	00700513          	li	a0,7
    12e4:	efdff06f          	j	11e0 <main+0x17c>
    12e8:	538000ef          	jal	ra,1820 <flush>
    12ec:	02810693          	addi	a3,sp,40
    12f0:	03010613          	addi	a2,sp,48
    12f4:	05010593          	addi	a1,sp,80
    12f8:	f8100537          	lui	a0,0xf8100
    12fc:	028010ef          	jal	ra,2324 <engine_frame_submit>
    1300:	00050663          	beqz	a0,130c <main+0x2a8>
    1304:	00800513          	li	a0,8
    1308:	ed9ff06f          	j	11e0 <main+0x17c>
    130c:	02812a83          	lw	s5,40(sp)
    1310:	03810613          	addi	a2,sp,56
    1314:	000a8593          	mv	a1,s5
    1318:	f8100537          	lui	a0,0xf8100
    131c:	241000ef          	jal	ra,1d5c <engine_poll>
    1320:	00054863          	bltz	a0,1330 <main+0x2cc>
    1324:	fe0506e3          	beqz	a0,1310 <main+0x2ac>
    1328:	03812783          	lw	a5,56(sp)
    132c:	00078663          	beqz	a5,1338 <main+0x2d4>
    1330:	00100513          	li	a0,1
    1334:	eadff06f          	j	11e0 <main+0x17c>
    1338:	03810613          	addi	a2,sp,56
    133c:	03010593          	addi	a1,sp,48
    1340:	f8100537          	lui	a0,0xf8100
    1344:	0ac010ef          	jal	ra,23f0 <engine_scene_reclaim>
    1348:	00100793          	li	a5,1
    134c:	00f51663          	bne	a0,a5,1358 <main+0x2f4>
    1350:	03812783          	lw	a5,56(sp)
    1354:	02078263          	beqz	a5,1378 <main+0x314>
    1358:	00900513          	li	a0,9
    135c:	e85ff06f          	j	11e0 <main+0x17c>
    1360:	05010513          	addi	a0,sp,80
    1364:	5fc010ef          	jal	ra,2960 <software_render>
    1368:	00050663          	beqz	a0,1374 <main+0x310>
    136c:	00a00513          	li	a0,10
    1370:	e71ff06f          	j	11e0 <main+0x17c>
    1374:	4ac000ef          	jal	ra,1820 <flush>
    1378:	f8b0c7b7          	lui	a5,0xf8b0c
    137c:	ff87a703          	lw	a4,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8b05e78>
    1380:	b3018793          	addi	a5,gp,-1232 # 4020 <ticks>
    1384:	00fb07b3          	add	a5,s6,a5
    1388:	41970733          	sub	a4,a4,s9
    138c:	00e7a023          	sw	a4,0(a5)
    1390:	00140d13          	addi	s10,s0,1
    1394:	02140d93          	addi	s11,s0,33
    1398:	fff00a93          	li	s5,-1
    139c:	02812603          	lw	a2,40(sp)
    13a0:	020b8263          	beqz	s7,13c4 <main+0x360>
    13a4:	000d8693          	mv	a3,s11
    13a8:	f81005b7          	lui	a1,0xf8100
    13ac:	f8101537          	lui	a0,0xf8101
    13b0:	3d9000ef          	jal	ra,1f88 <display_publish>
    13b4:	ff5504e3          	beq	a0,s5,139c <main+0x338>
    13b8:	02050063          	beqz	a0,13d8 <main+0x374>
    13bc:	00b00513          	li	a0,11
    13c0:	e21ff06f          	j	11e0 <main+0x17c>
    13c4:	000d0693          	mv	a3,s10
    13c8:	f81005b7          	lui	a1,0xf8100
    13cc:	f8101537          	lui	a0,0xf8101
    13d0:	471000ef          	jal	ra,2040 <display_publish_cpu>
    13d4:	fe1ff06f          	j	13b4 <main+0x350>
    13d8:	02812583          	lw	a1,40(sp)
    13dc:	03810613          	addi	a2,sp,56
    13e0:	f8101537          	lui	a0,0xf8101
    13e4:	4b9000ef          	jal	ra,209c <display_poll>
    13e8:	fe0508e3          	beqz	a0,13d8 <main+0x374>
    13ec:	00055663          	bgez	a0,13f8 <main+0x394>
    13f0:	00c00513          	li	a0,12
    13f4:	dedff06f          	j	11e0 <main+0x17c>
    13f8:	f8b0c7b7          	lui	a5,0xf8b0c
    13fc:	ff87a703          	lw	a4,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8b05e78>
    1400:	a3018793          	addi	a5,gp,-1488 # 3f20 <frame_ticks>
    1404:	00fb07b3          	add	a5,s6,a5
    1408:	41970733          	sub	a4,a4,s9
    140c:	04812603          	lw	a2,72(sp)
    1410:	04c12683          	lw	a3,76(sp)
    1414:	00e7a023          	sw	a4,0(a5)
    1418:	001b1793          	slli	a5,s6,0x1
    141c:	d2090713          	addi	a4,s2,-736
    1420:	00e787b3          	add	a5,a5,a4
    1424:	00c7a023          	sw	a2,0(a5)
    1428:	00d7a223          	sw	a3,4(a5)
    142c:	00140413          	addi	s0,s0,1
    1430:	02000793          	li	a5,32
    1434:	004b0b13          	addi	s6,s6,4
    1438:	a3018a93          	addi	s5,gp,-1488 # 3f20 <frame_ticks>
    143c:	0af40a63          	beq	s0,a5,14f0 <main+0x48c>
    1440:	00300593          	li	a1,3
    1444:	02b405b3          	mul	a1,s0,a1
    1448:	00810637          	lui	a2,0x810
    144c:	00141f13          	slli	t5,s0,0x1
    1450:	00000793          	li	a5,0
    1454:	40060613          	addi	a2,a2,1024 # 810400 <__freertos_irq_stack_top+0x80a280>
    1458:	02500e93          	li	t4,37
    145c:	50800e13          	li	t3,1288
    1460:	03d00313          	li	t1,61
    1464:	2d800893          	li	a7,728
    1468:	06000813          	li	a6,96
    146c:	04000513          	li	a0,64
    1470:	03d786b3          	mul	a3,a5,t4
    1474:	00479713          	slli	a4,a5,0x4
    1478:	00c70733          	add	a4,a4,a2
    147c:	00f72423          	sw	a5,8(a4) # 200008 <__freertos_irq_stack_top+0x1f9e88>
    1480:	00f72623          	sw	a5,12(a4)
    1484:	01070323          	sb	a6,6(a4)
    1488:	00b686b3          	add	a3,a3,a1
    148c:	03c6f6b3          	remu	a3,a3,t3
    1490:	ffc68693          	addi	a3,a3,-4 # bffc <__freertos_irq_stack_top+0x5e7c>
    1494:	00d71023          	sh	a3,0(a4)
    1498:	026786b3          	mul	a3,a5,t1
    149c:	01e686b3          	add	a3,a3,t5
    14a0:	0316f6b3          	remu	a3,a3,a7
    14a4:	ffc68693          	addi	a3,a3,-4
    14a8:	00d71123          	sh	a3,2(a4)
    14ac:	0037f693          	andi	a3,a5,3
    14b0:	00268693          	addi	a3,a3,2
    14b4:	00d71223          	sh	a3,4(a4)
    14b8:	0017f693          	andi	a3,a5,1
    14bc:	00d703a3          	sb	a3,7(a4)
    14c0:	00178793          	addi	a5,a5,1
    14c4:	faa796e3          	bne	a5,a0,1470 <main+0x40c>
    14c8:	fff00a93          	li	s5,-1
    14cc:	d80b82e3          	beqz	s7,1250 <main+0x1ec>
    14d0:	05010613          	addi	a2,sp,80
    14d4:	f81005b7          	lui	a1,0xf8100
    14d8:	f8101537          	lui	a0,0xf8101
    14dc:	239000ef          	jal	ra,1f14 <display_acquire_back>
    14e0:	ff5506e3          	beq	a0,s5,14cc <main+0x468>
    14e4:	d6050ee3          	beqz	a0,1260 <main+0x1fc>
    14e8:	00600513          	li	a0,6
    14ec:	cf5ff06f          	j	11e0 <main+0x17c>
    14f0:	040b9e63          	bnez	s7,154c <main+0x4e8>
    14f4:	00100b93          	li	s7,1
    14f8:	d4dff06f          	j	1244 <main+0x1e0>
    14fc:	00141793          	slli	a5,s0,0x1
    1500:	00f487b3          	add	a5,s1,a5
    1504:	008a8733          	add	a4,s5,s0
    1508:	008a06b3          	add	a3,s4,s0
    150c:	0007a803          	lw	a6,0(a5)
    1510:	00072703          	lw	a4,0(a4)
    1514:	0047a783          	lw	a5,4(a5)
    1518:	0006a683          	lw	a3,0(a3)
    151c:	000c0613          	mv	a2,s8
    1520:	000b0593          	mv	a1,s6
    1524:	a6cc8513          	addi	a0,s9,-1428
    1528:	001c0c13          	addi	s8,s8,1
    152c:	320000ef          	jal	ra,184c <bsp_printf>
    1530:	00440413          	addi	s0,s0,4
    1534:	fdac14e3          	bne	s8,s10,14fc <main+0x498>
    1538:	020b1263          	bnez	s6,155c <main+0x4f8>
    153c:	000b8b13          	mv	s6,s7
    1540:	007b1413          	slli	s0,s6,0x7
    1544:	00000c13          	li	s8,0
    1548:	fb5ff06f          	j	14fc <main+0x498>
    154c:	00000b13          	li	s6,0
    1550:	00004cb7          	lui	s9,0x4
    1554:	02000d13          	li	s10,32
    1558:	fe9ff06f          	j	1540 <main+0x4dc>
    155c:	006007b7          	lui	a5,0x600
    1560:	05010513          	addi	a0,sp,80
    1564:	05012b83          	lw	s7,80(sp)
    1568:	04f12823          	sw	a5,80(sp)
    156c:	3f4010ef          	jal	ra,2960 <software_render>
    1570:	00050663          	beqz	a0,157c <main+0x518>
    1574:	01000513          	li	a0,16
    1578:	c69ff06f          	j	11e0 <main+0x17c>
    157c:	2a4000ef          	jal	ra,1820 <flush>
    1580:	006007b7          	lui	a5,0x600
    1584:	00000413          	li	s0,0
    1588:	ffa00637          	lui	a2,0xffa00
    158c:	007c26b7          	lui	a3,0x7c2
    1590:	00fb8733          	add	a4,s7,a5
    1594:	00e60733          	add	a4,a2,a4
    1598:	00075583          	lhu	a1,0(a4)
    159c:	0007d703          	lhu	a4,0(a5) # 600000 <__freertos_irq_stack_top+0x5f9e80>
    15a0:	00e58463          	beq	a1,a4,15a8 <main+0x544>
    15a4:	00140413          	addi	s0,s0,1
    15a8:	00278793          	addi	a5,a5,2
    15ac:	fed792e3          	bne	a5,a3,1590 <main+0x52c>
    15b0:	00a007b7          	lui	a5,0xa00
    15b4:	0287a023          	sw	s0,32(a5) # a00020 <__freertos_irq_stack_top+0x9f9ea0>
    15b8:	18041863          	bnez	s0,1748 <main+0x6e4>
    15bc:	000a0c13          	mv	s8,s4
    15c0:	000a8593          	mv	a1,s5
    15c4:	00048b93          	mv	s7,s1
    15c8:	d2090913          	addi	s2,s2,-736
    15cc:	b3018993          	addi	s3,gp,-1232 # 4020 <ticks>
    15d0:	00000693          	li	a3,0
    15d4:	00a00537          	lui	a0,0xa00
    15d8:	02000813          	li	a6,32
    15dc:	0009a703          	lw	a4,0(s3)
    15e0:	00269793          	slli	a5,a3,0x2
    15e4:	00f507b3          	add	a5,a0,a5
    15e8:	02e7a823          	sw	a4,48(a5)
    15ec:	0005a703          	lw	a4,0(a1) # f8100000 <__freertos_irq_stack_top+0xf80f9e80>
    15f0:	04668613          	addi	a2,a3,70 # 7c2046 <__freertos_irq_stack_top+0x7bbec6>
    15f4:	00361613          	slli	a2,a2,0x3
    15f8:	12e7a823          	sw	a4,304(a5)
    15fc:	00092703          	lw	a4,0(s2)
    1600:	00492783          	lw	a5,4(s2)
    1604:	00c50633          	add	a2,a0,a2
    1608:	00e62023          	sw	a4,0(a2) # ffa00000 <__freertos_irq_stack_top+0xff9f9e80>
    160c:	00f62223          	sw	a5,4(a2)
    1610:	00168693          	addi	a3,a3,1
    1614:	00498993          	addi	s3,s3,4
    1618:	00458593          	addi	a1,a1,4
    161c:	00890913          	addi	s2,s2,8
    1620:	fb069ee3          	bne	a3,a6,15dc <main+0x578>
    1624:	00000693          	li	a3,0
    1628:	08000593          	li	a1,128
    162c:	00a00537          	lui	a0,0xa00
    1630:	02000813          	li	a6,32
    1634:	00ba07b3          	add	a5,s4,a1
    1638:	0007a703          	lw	a4,0(a5)
    163c:	00269793          	slli	a5,a3,0x2
    1640:	00f507b3          	add	a5,a0,a5
    1644:	0ae7a823          	sw	a4,176(a5)
    1648:	00ba8733          	add	a4,s5,a1
    164c:	00072703          	lw	a4,0(a4)
    1650:	06668613          	addi	a2,a3,102
    1654:	00361613          	slli	a2,a2,0x3
    1658:	1ae7a823          	sw	a4,432(a5)
    165c:	1004a703          	lw	a4,256(s1)
    1660:	1044a783          	lw	a5,260(s1)
    1664:	00c50633          	add	a2,a0,a2
    1668:	00e62023          	sw	a4,0(a2)
    166c:	00f62223          	sw	a5,4(a2)
    1670:	00168693          	addi	a3,a3,1
    1674:	00848493          	addi	s1,s1,8
    1678:	00458593          	addi	a1,a1,4
    167c:	fb069ce3          	bne	a3,a6,1634 <main+0x5d0>
    1680:	8101a903          	lw	s2,-2032(gp) # 3d00 <__clz_tab+0x104>
    1684:	8141a983          	lw	s3,-2028(gp) # 3d04 <__clz_tab+0x108>
    1688:	5bf33a37          	lui	s4,0x5bf33
    168c:	02000c93          	li	s9,32
    1690:	d60a0a13          	addi	s4,s4,-672 # 5bf32d60 <__freertos_irq_stack_top+0x5bf2cbe0>
    1694:	00500a93          	li	s5,5
    1698:	00400493          	li	s1,4
    169c:	000c0593          	mv	a1,s8
    16a0:	000b0713          	mv	a4,s6
    16a4:	00000613          	li	a2,0
    16a8:	00000693          	li	a3,0
    16ac:	0045a783          	lw	a5,4(a1)
    16b0:	00170713          	addi	a4,a4,1
    16b4:	00458593          	addi	a1,a1,4
    16b8:	00f607b3          	add	a5,a2,a5
    16bc:	00c7b533          	sltu	a0,a5,a2
    16c0:	00d506b3          	add	a3,a0,a3
    16c4:	00078613          	mv	a2,a5
    16c8:	ff9712e3          	bne	a4,s9,16ac <main+0x648>
    16cc:	02810793          	addi	a5,sp,40
    16d0:	00090513          	mv	a0,s2
    16d4:	00098593          	mv	a1,s3
    16d8:	00878d33          	add	s10,a5,s0
    16dc:	655010ef          	jal	ra,3530 <__udivdi3>
    16e0:	03010793          	addi	a5,sp,48
    16e4:	00ad2023          	sw	a0,0(s10)
    16e8:	000ba603          	lw	a2,0(s7)
    16ec:	00878d33          	add	s10,a5,s0
    16f0:	0f8ba783          	lw	a5,248(s7)
    16f4:	004ba703          	lw	a4,4(s7)
    16f8:	0fcba683          	lw	a3,252(s7)
    16fc:	40c78633          	sub	a2,a5,a2
    1700:	00c7b7b3          	sltu	a5,a5,a2
    1704:	40e686b3          	sub	a3,a3,a4
    1708:	40f686b3          	sub	a3,a3,a5
    170c:	000a0513          	mv	a0,s4
    1710:	000a8593          	mv	a1,s5
    1714:	61d010ef          	jal	ra,3530 <__udivdi3>
    1718:	00ad2023          	sw	a0,0(s10)
    171c:	100b8b93          	addi	s7,s7,256
    1720:	080c0c13          	addi	s8,s8,128
    1724:	02941663          	bne	s0,s1,1750 <main+0x6ec>
    1728:	fff00413          	li	s0,-1
    172c:	05010593          	addi	a1,sp,80
    1730:	f8101537          	lui	a0,0xf8101
    1734:	78c000ef          	jal	ra,1ec0 <display_acquire_back_cpu>
    1738:	fe850ae3          	beq	a0,s0,172c <main+0x6c8>
    173c:	00050e63          	beqz	a0,1758 <main+0x6f4>
    1740:	00d00513          	li	a0,13
    1744:	a9dff06f          	j	11e0 <main+0x17c>
    1748:	01100513          	li	a0,17
    174c:	a95ff06f          	j	11e0 <main+0x17c>
    1750:	00400413          	li	s0,4
    1754:	f49ff06f          	j	169c <main+0x638>
    1758:	05010513          	addi	a0,sp,80
    175c:	06012623          	sw	zero,108(sp)
    1760:	200010ef          	jal	ra,2960 <software_render>
    1764:	00050663          	beqz	a0,1770 <main+0x70c>
    1768:	00e00513          	li	a0,14
    176c:	a75ff06f          	j	11e0 <main+0x17c>
    1770:	03010613          	addi	a2,sp,48
    1774:	02810593          	addi	a1,sp,40
    1778:	05010513          	addi	a0,sp,80
    177c:	67c010ef          	jal	ra,2df8 <benchmark_screen>
    1780:	fff00413          	li	s0,-1
    1784:	09c000ef          	jal	ra,1820 <flush>
    1788:	00900693          	li	a3,9
    178c:	80010637          	lui	a2,0x80010
    1790:	f81005b7          	lui	a1,0xf8100
    1794:	f8101537          	lui	a0,0xf8101
    1798:	0a9000ef          	jal	ra,2040 <display_publish_cpu>
    179c:	fe8506e3          	beq	a0,s0,1788 <main+0x724>
    17a0:	f8101437          	lui	s0,0xf8101
    17a4:	00050663          	beqz	a0,17b0 <main+0x74c>
    17a8:	00f00513          	li	a0,15
    17ac:	a35ff06f          	j	11e0 <main+0x17c>
    17b0:	03810613          	addi	a2,sp,56
    17b4:	800105b7          	lui	a1,0x80010
    17b8:	f8101537          	lui	a0,0xf8101
    17bc:	0e1000ef          	jal	ra,209c <display_poll>
    17c0:	fe0508e3          	beqz	a0,17b0 <main+0x74c>
    17c4:	00055663          	bgez	a0,17d0 <main+0x76c>
    17c8:	01200513          	li	a0,18
    17cc:	a15ff06f          	j	11e0 <main+0x17c>
    17d0:	05c42703          	lw	a4,92(s0) # f810105c <__freertos_irq_stack_top+0xf80faedc>
    17d4:	00a007b7          	lui	a5,0xa00
    17d8:	02e7a223          	sw	a4,36(a5) # a00024 <__freertos_irq_stack_top+0x9f9ea4>
    17dc:	06042703          	lw	a4,96(s0)
    17e0:	02e7a423          	sw	a4,40(a5)
    17e4:	05012703          	lw	a4,80(sp)
    17e8:	02e7a623          	sw	a4,44(a5)
    17ec:	0247a703          	lw	a4,36(a5)
    17f0:	00071663          	bnez	a4,17fc <main+0x798>
    17f4:	0287a703          	lw	a4,40(a5)
    17f8:	00070663          	beqz	a4,1804 <main+0x7a0>
    17fc:	01300513          	li	a0,19
    1800:	9e1ff06f          	j	11e0 <main+0x17c>
    1804:	00200713          	li	a4,2
    1808:	00e7a423          	sw	a4,8(a5)
    180c:	014000ef          	jal	ra,1820 <flush>
    1810:	00004537          	lui	a0,0x4
    1814:	a9050513          	addi	a0,a0,-1392 # 3a90 <_data+0xa8>
    1818:	034000ef          	jal	ra,184c <bsp_printf>
    181c:	0000006f          	j	181c <main+0x7b8>

00001820 <flush>:
    1820:	0ff0000f          	fence
    1824:	0000500f          	.word	0x0000500f
    1828:	0ff0000f          	fence
    182c:	00008067          	ret

00001830 <_putchar>:
    1830:	f8010737          	lui	a4,0xf8010
    1834:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf8009e84>
    1838:	0107d793          	srli	a5,a5,0x10
    183c:	0ff7f793          	zext.b	a5,a5
    1840:	fe078ae3          	beqz	a5,1834 <_putchar+0x4>
    1844:	00a72023          	sw	a0,0(a4)
    1848:	00008067          	ret

0000184c <bsp_printf>:
    184c:	f8010113          	addi	sp,sp,-128
    1850:	06f12a23          	sw	a5,116(sp)
    1854:	06410793          	addi	a5,sp,100
    1858:	05212823          	sw	s2,80(sp)
    185c:	05312623          	sw	s3,76(sp)
    1860:	05412423          	sw	s4,72(sp)
    1864:	05512223          	sw	s5,68(sp)
    1868:	05612023          	sw	s6,64(sp)
    186c:	03712e23          	sw	s7,60(sp)
    1870:	04112e23          	sw	ra,92(sp)
    1874:	04812c23          	sw	s0,88(sp)
    1878:	04912a23          	sw	s1,84(sp)
    187c:	03812c23          	sw	s8,56(sp)
    1880:	03912a23          	sw	s9,52(sp)
    1884:	00050993          	mv	s3,a0
    1888:	06b12223          	sw	a1,100(sp)
    188c:	06c12423          	sw	a2,104(sp)
    1890:	06d12623          	sw	a3,108(sp)
    1894:	06e12823          	sw	a4,112(sp)
    1898:	07012c23          	sw	a6,120(sp)
    189c:	07112e23          	sw	a7,124(sp)
    18a0:	00f12623          	sw	a5,12(sp)
    18a4:	00000913          	li	s2,0
    18a8:	06600a13          	li	s4,102
    18ac:	07300a93          	li	s5,115
    18b0:	07800b13          	li	s6,120
    18b4:	06300b93          	li	s7,99
    18b8:	012987b3          	add	a5,s3,s2
    18bc:	0007c503          	lbu	a0,0(a5)
    18c0:	02051c63          	bnez	a0,18f8 <bsp_printf+0xac>
    18c4:	05c12083          	lw	ra,92(sp)
    18c8:	05812403          	lw	s0,88(sp)
    18cc:	05412483          	lw	s1,84(sp)
    18d0:	05012903          	lw	s2,80(sp)
    18d4:	04c12983          	lw	s3,76(sp)
    18d8:	04812a03          	lw	s4,72(sp)
    18dc:	04412a83          	lw	s5,68(sp)
    18e0:	04012b03          	lw	s6,64(sp)
    18e4:	03c12b83          	lw	s7,60(sp)
    18e8:	03812c03          	lw	s8,56(sp)
    18ec:	03412c83          	lw	s9,52(sp)
    18f0:	08010113          	addi	sp,sp,128
    18f4:	00008067          	ret
    18f8:	02500793          	li	a5,37
    18fc:	0cf51463          	bne	a0,a5,19c4 <bsp_printf+0x178>
    1900:	06400713          	li	a4,100
    1904:	05800693          	li	a3,88
    1908:	00190913          	addi	s2,s2,1
    190c:	012987b3          	add	a5,s3,s2
    1910:	0007c783          	lbu	a5,0(a5)
    1914:	0c078863          	beqz	a5,19e4 <bsp_printf+0x198>
    1918:	15478a63          	beq	a5,s4,1a6c <bsp_printf+0x220>
    191c:	04fa6863          	bltu	s4,a5,196c <bsp_printf+0x120>
    1920:	09778a63          	beq	a5,s7,19b4 <bsp_printf+0x168>
    1924:	0ce78a63          	beq	a5,a4,19f8 <bsp_printf+0x1ac>
    1928:	fed790e3          	bne	a5,a3,1908 <bsp_printf+0xbc>
    192c:	00c12783          	lw	a5,12(sp)
    1930:	000044b7          	lui	s1,0x4
    1934:	01c00413          	li	s0,28
    1938:	0007ac83          	lw	s9,0(a5)
    193c:	00478713          	addi	a4,a5,4
    1940:	00e12623          	sw	a4,12(sp)
    1944:	a3448493          	addi	s1,s1,-1484 # 3a34 <_data+0x4c>
    1948:	ffc00c13          	li	s8,-4
    194c:	008cd7b3          	srl	a5,s9,s0
    1950:	00f7f793          	andi	a5,a5,15
    1954:	00f487b3          	add	a5,s1,a5
    1958:	0007c503          	lbu	a0,0(a5)
    195c:	ffc40413          	addi	s0,s0,-4
    1960:	ed1ff0ef          	jal	ra,1830 <_putchar>
    1964:	ff8414e3          	bne	s0,s8,194c <bsp_printf+0x100>
    1968:	07c0006f          	j	19e4 <bsp_printf+0x198>
    196c:	07578063          	beq	a5,s5,19cc <bsp_printf+0x180>
    1970:	f9679ce3          	bne	a5,s6,1908 <bsp_printf+0xbc>
    1974:	00c12783          	lw	a5,12(sp)
    1978:	000044b7          	lui	s1,0x4
    197c:	01c00413          	li	s0,28
    1980:	0007ac83          	lw	s9,0(a5)
    1984:	00478713          	addi	a4,a5,4
    1988:	00e12623          	sw	a4,12(sp)
    198c:	a4848493          	addi	s1,s1,-1464 # 3a48 <_data+0x60>
    1990:	ffc00c13          	li	s8,-4
    1994:	008cd7b3          	srl	a5,s9,s0
    1998:	00f7f793          	andi	a5,a5,15
    199c:	00f487b3          	add	a5,s1,a5
    19a0:	0007c503          	lbu	a0,0(a5)
    19a4:	ffc40413          	addi	s0,s0,-4
    19a8:	e89ff0ef          	jal	ra,1830 <_putchar>
    19ac:	ff8414e3          	bne	s0,s8,1994 <bsp_printf+0x148>
    19b0:	0340006f          	j	19e4 <bsp_printf+0x198>
    19b4:	00c12783          	lw	a5,12(sp)
    19b8:	0007c503          	lbu	a0,0(a5)
    19bc:	00478713          	addi	a4,a5,4
    19c0:	00e12623          	sw	a4,12(sp)
    19c4:	e6dff0ef          	jal	ra,1830 <_putchar>
    19c8:	01c0006f          	j	19e4 <bsp_printf+0x198>
    19cc:	00c12783          	lw	a5,12(sp)
    19d0:	0007a403          	lw	s0,0(a5)
    19d4:	00478713          	addi	a4,a5,4
    19d8:	00e12623          	sw	a4,12(sp)
    19dc:	00044503          	lbu	a0,0(s0)
    19e0:	00051663          	bnez	a0,19ec <bsp_printf+0x1a0>
    19e4:	00190913          	addi	s2,s2,1
    19e8:	ed1ff06f          	j	18b8 <bsp_printf+0x6c>
    19ec:	00140413          	addi	s0,s0,1
    19f0:	e41ff0ef          	jal	ra,1830 <_putchar>
    19f4:	fe9ff06f          	j	19dc <bsp_printf+0x190>
    19f8:	00c12783          	lw	a5,12(sp)
    19fc:	0007a483          	lw	s1,0(a5)
    1a00:	00478713          	addi	a4,a5,4
    1a04:	00e12623          	sw	a4,12(sp)
    1a08:	0004d863          	bgez	s1,1a18 <bsp_printf+0x1cc>
    1a0c:	02d00513          	li	a0,45
    1a10:	e21ff0ef          	jal	ra,1830 <_putchar>
    1a14:	409004b3          	neg	s1,s1
    1a18:	01010413          	addi	s0,sp,16
    1a1c:	00040c13          	mv	s8,s0
    1a20:	00a00713          	li	a4,10
    1a24:	00049e63          	bnez	s1,1a40 <bsp_printf+0x1f4>
    1a28:	01840c63          	beq	s0,s8,1a40 <bsp_printf+0x1f4>
    1a2c:	fff44503          	lbu	a0,-1(s0)
    1a30:	fff40413          	addi	s0,s0,-1
    1a34:	dfdff0ef          	jal	ra,1830 <_putchar>
    1a38:	ff841ae3          	bne	s0,s8,1a2c <bsp_printf+0x1e0>
    1a3c:	fa9ff06f          	j	19e4 <bsp_printf+0x198>
    1a40:	02e4e7b3          	rem	a5,s1,a4
    1a44:	00140413          	addi	s0,s0,1
    1a48:	03078793          	addi	a5,a5,48
    1a4c:	02e4c4b3          	div	s1,s1,a4
    1a50:	fef40fa3          	sb	a5,-1(s0)
    1a54:	fd1ff06f          	j	1a24 <bsp_printf+0x1d8>
    1a58:	00140413          	addi	s0,s0,1
    1a5c:	dd5ff0ef          	jal	ra,1830 <_putchar>
    1a60:	00044503          	lbu	a0,0(s0)
    1a64:	fe051ae3          	bnez	a0,1a58 <bsp_printf+0x20c>
    1a68:	f7dff06f          	j	19e4 <bsp_printf+0x198>
    1a6c:	00004437          	lui	s0,0x4
    1a70:	9e840413          	addi	s0,s0,-1560 # 39e8 <_data>
    1a74:	fedff06f          	j	1a60 <bsp_printf+0x214>

00001a78 <fail>:
    1a78:	fe010113          	addi	sp,sp,-32
    1a7c:	00112e23          	sw	ra,28(sp)
    1a80:	00a007b7          	lui	a5,0xa00
    1a84:	00a7a623          	sw	a0,12(a5) # a0000c <__freertos_irq_stack_top+0x9f9e8c>
    1a88:	00a12623          	sw	a0,12(sp)
    1a8c:	00300713          	li	a4,3
    1a90:	00e7a423          	sw	a4,8(a5)
    1a94:	d8dff0ef          	jal	ra,1820 <flush>
    1a98:	00c12583          	lw	a1,12(sp)
    1a9c:	00004537          	lui	a0,0x4
    1aa0:	a5c50513          	addi	a0,a0,-1444 # 3a5c <_data+0x74>
    1aa4:	da9ff0ef          	jal	ra,184c <bsp_printf>
    1aa8:	0000006f          	j	1aa8 <fail+0x30>

00001aac <engine_set_window>:
    1aac:	00050793          	mv	a5,a0
    1ab0:	02c5fa63          	bgeu	a1,a2,1ae4 <engine_set_window+0x38>
    1ab4:	10000737          	lui	a4,0x10000
    1ab8:	ffe00513          	li	a0,-2
    1abc:	02c76663          	bltu	a4,a2,1ae8 <engine_set_window+0x3c>
    1ac0:	00c7a703          	lw	a4,12(a5)
    1ac4:	fff00513          	li	a0,-1
    1ac8:	00177713          	andi	a4,a4,1
    1acc:	00071e63          	bnez	a4,1ae8 <engine_set_window+0x3c>
    1ad0:	04b7a023          	sw	a1,64(a5)
    1ad4:	04c7a223          	sw	a2,68(a5)
    1ad8:	0ff0000f          	fence
    1adc:	00000513          	li	a0,0
    1ae0:	00008067          	ret
    1ae4:	ffe00513          	li	a0,-2
    1ae8:	00008067          	ret

00001aec <engine_set_source_window>:
    1aec:	00050793          	mv	a5,a0
    1af0:	02c5fa63          	bgeu	a1,a2,1b24 <engine_set_source_window+0x38>
    1af4:	10000737          	lui	a4,0x10000
    1af8:	ffe00513          	li	a0,-2
    1afc:	02c76663          	bltu	a4,a2,1b28 <engine_set_source_window+0x3c>
    1b00:	00c7a703          	lw	a4,12(a5)
    1b04:	fff00513          	li	a0,-1
    1b08:	00177713          	andi	a4,a4,1
    1b0c:	00071e63          	bnez	a4,1b28 <engine_set_source_window+0x3c>
    1b10:	04b7a423          	sw	a1,72(a5)
    1b14:	04c7a623          	sw	a2,76(a5)
    1b18:	0ff0000f          	fence
    1b1c:	00000513          	li	a0,0
    1b20:	00008067          	ret
    1b24:	ffe00513          	li	a0,-2
    1b28:	00008067          	ret

00001b2c <engine_begin_frame>:
    1b2c:	00c52783          	lw	a5,12(a0)
    1b30:	0017f793          	andi	a5,a5,1
    1b34:	00079c63          	bnez	a5,1b4c <engine_begin_frame+0x20>
    1b38:	00100793          	li	a5,1
    1b3c:	06f52e23          	sw	a5,124(a0)
    1b40:	0ff0000f          	fence
    1b44:	00000513          	li	a0,0
    1b48:	00008067          	ret
    1b4c:	fff00513          	li	a0,-1
    1b50:	00008067          	ret

00001b54 <engine_cache_configure>:
    1b54:	00d66733          	or	a4,a2,a3
    1b58:	00050793          	mv	a5,a0
    1b5c:	00b76733          	or	a4,a4,a1
    1b60:	00100513          	li	a0,1
    1b64:	02e56a63          	bltu	a0,a4,1b98 <engine_cache_configure+0x44>
    1b68:	00c7a703          	lw	a4,12(a5)
    1b6c:	fff00513          	li	a0,-1
    1b70:	00177713          	andi	a4,a4,1
    1b74:	02071463          	bnez	a4,1b9c <engine_cache_configure+0x48>
    1b78:	00161613          	slli	a2,a2,0x1
    1b7c:	00b665b3          	or	a1,a2,a1
    1b80:	00269693          	slli	a3,a3,0x2
    1b84:	00d5e5b3          	or	a1,a1,a3
    1b88:	0ab7a423          	sw	a1,168(a5)
    1b8c:	0ff0000f          	fence
    1b90:	00000513          	li	a0,0
    1b94:	00008067          	ret
    1b98:	ffe00513          	li	a0,-2
    1b9c:	00008067          	ret

00001ba0 <engine_queue_space>:
    1ba0:	08852783          	lw	a5,136(a0)
    1ba4:	00800513          	li	a0,8
    1ba8:	40f50533          	sub	a0,a0,a5
    1bac:	00008067          	ret

00001bb0 <engine_rect_submit>:
    1bb0:	01812f83          	lw	t6,24(sp)
    1bb4:	00050313          	mv	t1,a0
    1bb8:	01412e83          	lw	t4,20(sp)
    1bbc:	ffe00513          	li	a0,-2
    1bc0:	100f8a63          	beqz	t6,1cd4 <engine_rect_submit+0x124>
    1bc4:	10060863          	beqz	a2,1cd4 <engine_rect_submit+0x124>
    1bc8:	fff58f13          	addi	t5,a1,-1 # 8000ffff <__freertos_irq_stack_top+0x80009e7f>
    1bcc:	00300e13          	li	t3,3
    1bd0:	11ee6263          	bltu	t3,t5,1cd4 <engine_rect_submit+0x124>
    1bd4:	00100e13          	li	t3,1
    1bd8:	0fc59263          	bne	a1,t3,1cbc <engine_rect_submit+0x10c>
    1bdc:	0e0e9c63          	bnez	t4,1cd4 <engine_rect_submit+0x124>
    1be0:	00100e13          	li	t3,1
    1be4:	00032283          	lw	t0,0(t1)
    1be8:	01ee1e33          	sll	t3,t3,t5
    1bec:	32474f37          	lui	t5,0x32474
    1bf0:	345f0f13          	addi	t5,t5,837 # 32474345 <__freertos_irq_stack_top+0x3246e1c5>
    1bf4:	ffd00513          	li	a0,-3
    1bf8:	0de29e63          	bne	t0,t5,1cd4 <engine_rect_submit+0x124>
    1bfc:	00432283          	lw	t0,4(t1)
    1c00:	00050f37          	lui	t5,0x50
    1c04:	0de29863          	bne	t0,t5,1cd4 <engine_rect_submit+0x124>
    1c08:	00832f03          	lw	t5,8(t1)
    1c0c:	010e6e13          	ori	t3,t3,16
    1c10:	01ee7f33          	and	t5,t3,t5
    1c14:	0dee1063          	bne	t3,t5,1cd4 <engine_rect_submit+0x124>
    1c18:	00c32e03          	lw	t3,12(t1)
    1c1c:	fff00513          	li	a0,-1
    1c20:	002e7e13          	andi	t3,t3,2
    1c24:	0a0e1863          	bnez	t3,1cd4 <engine_rect_submit+0x124>
    1c28:	00b32823          	sw	a1,16(t1)
    1c2c:	0a079663          	bnez	a5,1cd8 <engine_rect_submit+0x128>
    1c30:	00032a23          	sw	zero,20(t1)
    1c34:	02032223          	sw	zero,36(t1)
    1c38:	04032c23          	sw	zero,88(t1)
    1c3c:	05c32e23          	sw	t3,92(t1)
    1c40:	07032423          	sw	a6,104(t1)
    1c44:	07132623          	sw	a7,108(t1)
    1c48:	00062783          	lw	a5,0(a2) # 80010000 <__freertos_irq_stack_top+0x80009e80>
    1c4c:	00f32c23          	sw	a5,24(t1)
    1c50:	00c62783          	lw	a5,12(a2)
    1c54:	02f32423          	sw	a5,40(t1)
    1c58:	00462783          	lw	a5,4(a2)
    1c5c:	04f32823          	sw	a5,80(t1)
    1c60:	00862783          	lw	a5,8(a2)
    1c64:	04f32a23          	sw	a5,84(t1)
    1c68:	00012783          	lw	a5,0(sp)
    1c6c:	06d32023          	sw	a3,96(t1)
    1c70:	06e32223          	sw	a4,100(t1)
    1c74:	00f32e23          	sw	a5,28(t1)
    1c78:	00412783          	lw	a5,4(sp)
    1c7c:	02f32023          	sw	a5,32(t1)
    1c80:	00815783          	lhu	a5,8(sp)
    1c84:	02f32623          	sw	a5,44(t1)
    1c88:	00c15783          	lhu	a5,12(sp)
    1c8c:	06f32823          	sw	a5,112(t1)
    1c90:	01014783          	lbu	a5,16(sp)
    1c94:	06f32a23          	sw	a5,116(t1)
    1c98:	07d32c23          	sw	t4,120(t1)
    1c9c:	0ff0000f          	fence
    1ca0:	00100793          	li	a5,1
    1ca4:	02f32823          	sw	a5,48(t1)
    1ca8:	0ff0000f          	fence
    1cac:	03432783          	lw	a5,52(t1)
    1cb0:	00000513          	li	a0,0
    1cb4:	00ffa023          	sw	a5,0(t6)
    1cb8:	00008067          	ret
    1cbc:	ffe00513          	li	a0,-2
    1cc0:	00078a63          	beqz	a5,1cd4 <engine_rect_submit+0x124>
    1cc4:	01de6863          	bltu	t3,t4,1cd4 <engine_rect_submit+0x124>
    1cc8:	f00e8ce3          	beqz	t4,1be0 <engine_rect_submit+0x30>
    1ccc:	00400e13          	li	t3,4
    1cd0:	f1c588e3          	beq	a1,t3,1be0 <engine_rect_submit+0x30>
    1cd4:	00008067          	ret
    1cd8:	0007a583          	lw	a1,0(a5)
    1cdc:	00b32a23          	sw	a1,20(t1)
    1ce0:	00c7a583          	lw	a1,12(a5)
    1ce4:	02b32223          	sw	a1,36(t1)
    1ce8:	0047a583          	lw	a1,4(a5)
    1cec:	04b32c23          	sw	a1,88(t1)
    1cf0:	0087ae03          	lw	t3,8(a5)
    1cf4:	f49ff06f          	j	1c3c <engine_rect_submit+0x8c>

00001cf8 <engine_fill_submit>:
    1cf8:	fc010113          	addi	sp,sp,-64
    1cfc:	02e12623          	sw	a4,44(sp)
    1d00:	0ff00713          	li	a4,255
    1d04:	02b12023          	sw	a1,32(sp)
    1d08:	02c12223          	sw	a2,36(sp)
    1d0c:	02d12423          	sw	a3,40(sp)
    1d10:	01012c23          	sw	a6,24(sp)
    1d14:	00e12823          	sw	a4,16(sp)
    1d18:	00f12423          	sw	a5,8(sp)
    1d1c:	00d12223          	sw	a3,4(sp)
    1d20:	00c12023          	sw	a2,0(sp)
    1d24:	00012a23          	sw	zero,20(sp)
    1d28:	00012623          	sw	zero,12(sp)
    1d2c:	02010613          	addi	a2,sp,32
    1d30:	00000893          	li	a7,0
    1d34:	00000813          	li	a6,0
    1d38:	00000793          	li	a5,0
    1d3c:	00000713          	li	a4,0
    1d40:	00000693          	li	a3,0
    1d44:	00100593          	li	a1,1
    1d48:	02112e23          	sw	ra,60(sp)
    1d4c:	e65ff0ef          	jal	ra,1bb0 <engine_rect_submit>
    1d50:	03c12083          	lw	ra,60(sp)
    1d54:	04010113          	addi	sp,sp,64
    1d58:	00008067          	ret

00001d5c <engine_poll>:
    1d5c:	00050793          	mv	a5,a0
    1d60:	02060e63          	beqz	a2,1d9c <engine_poll+0x40>
    1d64:	03852703          	lw	a4,56(a0)
    1d68:	00000513          	li	a0,0
    1d6c:	40b70733          	sub	a4,a4,a1
    1d70:	02074863          	bltz	a4,1da0 <engine_poll+0x44>
    1d74:	0ff0000f          	fence
    1d78:	0847a703          	lw	a4,132(a5)
    1d7c:	0807a783          	lw	a5,128(a5)
    1d80:	00070863          	beqz	a4,1d90 <engine_poll+0x34>
    1d84:	40f585b3          	sub	a1,a1,a5
    1d88:	0005d463          	bgez	a1,1d90 <engine_poll+0x34>
    1d8c:	00000713          	li	a4,0
    1d90:	00e62023          	sw	a4,0(a2)
    1d94:	00100513          	li	a0,1
    1d98:	00008067          	ret
    1d9c:	ffe00513          	li	a0,-2
    1da0:	00008067          	ret

00001da4 <display_configure>:
    1da4:	00050813          	mv	a6,a0
    1da8:	00052503          	lw	a0,0(a0)
    1dac:	445357b7          	lui	a5,0x44535
    1db0:	03178793          	addi	a5,a5,49 # 44535031 <__freertos_irq_stack_top+0x4452eeb1>
    1db4:	0cf51a63          	bne	a0,a5,1e88 <display_configure+0xe4>
    1db8:	00482883          	lw	a7,4(a6)
    1dbc:	000307b7          	lui	a5,0x30
    1dc0:	ffd00513          	li	a0,-3
    1dc4:	0cf89863          	bne	a7,a5,1e94 <display_configure+0xf0>
    1dc8:	00882783          	lw	a5,8(a6)
    1dcc:	ffe00513          	li	a0,-2
    1dd0:	0017f893          	andi	a7,a5,1
    1dd4:	0c089063          	bnez	a7,1e94 <display_configure+0xf0>
    1dd8:	0087f793          	andi	a5,a5,8
    1ddc:	fff00513          	li	a0,-1
    1de0:	0a079a63          	bnez	a5,1e94 <display_configure+0xf0>
    1de4:	00c82783          	lw	a5,12(a6)
    1de8:	01082883          	lw	a7,16(a6)
    1dec:	ffe00513          	li	a0,-2
    1df0:	0a078263          	beqz	a5,1e94 <display_configure+0xf0>
    1df4:	0a088063          	beqz	a7,1e94 <display_configure+0xf0>
    1df8:	00d66333          	or	t1,a2,a3
    1dfc:	00b36333          	or	t1,t1,a1
    1e00:	00f37313          	andi	t1,t1,15
    1e04:	08031863          	bnez	t1,1e94 <display_configure+0xf0>
    1e08:	00179793          	slli	a5,a5,0x1
    1e0c:	08f6e463          	bltu	a3,a5,1e94 <display_configure+0xf0>
    1e10:	fff88893          	addi	a7,a7,-1
    1e14:	02d88533          	mul	a0,a7,a3
    1e18:	02d8b8b3          	mulhu	a7,a7,a3
    1e1c:	00f507b3          	add	a5,a0,a5
    1e20:	00a7b533          	sltu	a0,a5,a0
    1e24:	01150533          	add	a0,a0,a7
    1e28:	00f588b3          	add	a7,a1,a5
    1e2c:	00b8be33          	sltu	t3,a7,a1
    1e30:	00f607b3          	add	a5,a2,a5
    1e34:	00ae0e33          	add	t3,t3,a0
    1e38:	00c7b333          	sltu	t1,a5,a2
    1e3c:	00a30533          	add	a0,t1,a0
    1e40:	040e1863          	bnez	t3,1e90 <display_configure+0xec>
    1e44:	10000337          	lui	t1,0x10000
    1e48:	05136463          	bltu	t1,a7,1e90 <display_configure+0xec>
    1e4c:	04051263          	bnez	a0,1e90 <display_configure+0xec>
    1e50:	04f36063          	bltu	t1,a5,1e90 <display_configure+0xec>
    1e54:	01167663          	bgeu	a2,a7,1e60 <display_configure+0xbc>
    1e58:	ffe00513          	li	a0,-2
    1e5c:	02f5ec63          	bltu	a1,a5,1e94 <display_configure+0xf0>
    1e60:	00b82a23          	sw	a1,20(a6)
    1e64:	00c82c23          	sw	a2,24(a6)
    1e68:	00d82e23          	sw	a3,28(a6)
    1e6c:	02e82023          	sw	a4,32(a6)
    1e70:	0ff0000f          	fence
    1e74:	00100793          	li	a5,1
    1e78:	02f82223          	sw	a5,36(a6)
    1e7c:	0ff0000f          	fence
    1e80:	00000513          	li	a0,0
    1e84:	00008067          	ret
    1e88:	ffd00513          	li	a0,-3
    1e8c:	00008067          	ret
    1e90:	ffe00513          	li	a0,-2
    1e94:	00008067          	ret

00001e98 <display_config_poll>:
    1e98:	00852783          	lw	a5,8(a0)
    1e9c:	0087f713          	andi	a4,a5,8
    1ea0:	00071c63          	bnez	a4,1eb8 <display_config_poll+0x20>
    1ea4:	0107f713          	andi	a4,a5,16
    1ea8:	ffe00513          	li	a0,-2
    1eac:	00071863          	bnez	a4,1ebc <display_config_poll+0x24>
    1eb0:	0017f513          	andi	a0,a5,1
    1eb4:	00008067          	ret
    1eb8:	00000513          	li	a0,0
    1ebc:	00008067          	ret

00001ec0 <display_acquire_back_cpu>:
    1ec0:	00050793          	mv	a5,a0
    1ec4:	04058463          	beqz	a1,1f0c <display_acquire_back_cpu+0x4c>
    1ec8:	00852703          	lw	a4,8(a0)
    1ecc:	ffe00513          	li	a0,-2
    1ed0:	00177693          	andi	a3,a4,1
    1ed4:	02068e63          	beqz	a3,1f10 <display_acquire_back_cpu+0x50>
    1ed8:	00277713          	andi	a4,a4,2
    1edc:	fff00513          	li	a0,-1
    1ee0:	02070863          	beqz	a4,1f10 <display_acquire_back_cpu+0x50>
    1ee4:	0287a703          	lw	a4,40(a5) # 30028 <__freertos_irq_stack_top+0x29ea8>
    1ee8:	00000513          	li	a0,0
    1eec:	00e5a023          	sw	a4,0(a1)
    1ef0:	00c7a703          	lw	a4,12(a5)
    1ef4:	00e5a223          	sw	a4,4(a1)
    1ef8:	0107a703          	lw	a4,16(a5)
    1efc:	00e5a423          	sw	a4,8(a1)
    1f00:	01c7a783          	lw	a5,28(a5)
    1f04:	00f5a623          	sw	a5,12(a1)
    1f08:	00008067          	ret
    1f0c:	ffe00513          	li	a0,-2
    1f10:	00008067          	ret

00001f14 <display_acquire_back>:
    1f14:	ff010113          	addi	sp,sp,-16
    1f18:	00812423          	sw	s0,8(sp)
    1f1c:	00058413          	mv	s0,a1
    1f20:	00060593          	mv	a1,a2
    1f24:	00912223          	sw	s1,4(sp)
    1f28:	01212023          	sw	s2,0(sp)
    1f2c:	00112623          	sw	ra,12(sp)
    1f30:	00050913          	mv	s2,a0
    1f34:	00060493          	mv	s1,a2
    1f38:	f89ff0ef          	jal	ra,1ec0 <display_acquire_back_cpu>
    1f3c:	02051a63          	bnez	a0,1f70 <display_acquire_back+0x5c>
    1f40:	02c92603          	lw	a2,44(s2)
    1f44:	0004a583          	lw	a1,0(s1)
    1f48:	00040513          	mv	a0,s0
    1f4c:	b61ff0ef          	jal	ra,1aac <engine_set_window>
    1f50:	02051063          	bnez	a0,1f70 <display_acquire_back+0x5c>
    1f54:	00040513          	mv	a0,s0
    1f58:	00812403          	lw	s0,8(sp)
    1f5c:	00c12083          	lw	ra,12(sp)
    1f60:	00412483          	lw	s1,4(sp)
    1f64:	00012903          	lw	s2,0(sp)
    1f68:	01010113          	addi	sp,sp,16
    1f6c:	bc1ff06f          	j	1b2c <engine_begin_frame>
    1f70:	00c12083          	lw	ra,12(sp)
    1f74:	00812403          	lw	s0,8(sp)
    1f78:	00412483          	lw	s1,4(sp)
    1f7c:	00012903          	lw	s2,0(sp)
    1f80:	01010113          	addi	sp,sp,16
    1f84:	00008067          	ret

00001f88 <display_publish>:
    1f88:	00c5a783          	lw	a5,12(a1)
    1f8c:	0017f793          	andi	a5,a5,1
    1f90:	00078663          	beqz	a5,1f9c <display_publish+0x14>
    1f94:	fff00513          	li	a0,-1
    1f98:	00008067          	ret
    1f9c:	fe010113          	addi	sp,sp,-32
    1fa0:	00912a23          	sw	s1,20(sp)
    1fa4:	0385a483          	lw	s1,56(a1)
    1fa8:	00812c23          	sw	s0,24(sp)
    1fac:	00112e23          	sw	ra,28(sp)
    1fb0:	01212823          	sw	s2,16(sp)
    1fb4:	00050413          	mv	s0,a0
    1fb8:	00058513          	mv	a0,a1
    1fbc:	00c48663          	beq	s1,a2,1fc8 <display_publish+0x40>
    1fc0:	ffe00513          	li	a0,-2
    1fc4:	0240006f          	j	1fe8 <display_publish+0x60>
    1fc8:	00c10613          	addi	a2,sp,12
    1fcc:	00048593          	mv	a1,s1
    1fd0:	00068913          	mv	s2,a3
    1fd4:	d89ff0ef          	jal	ra,1d5c <engine_poll>
    1fd8:	00100793          	li	a5,1
    1fdc:	02f50263          	beq	a0,a5,2000 <display_publish+0x78>
    1fe0:	00051463          	bnez	a0,1fe8 <display_publish+0x60>
    1fe4:	fff00513          	li	a0,-1
    1fe8:	01c12083          	lw	ra,28(sp)
    1fec:	01812403          	lw	s0,24(sp)
    1ff0:	01412483          	lw	s1,20(sp)
    1ff4:	01012903          	lw	s2,16(sp)
    1ff8:	02010113          	addi	sp,sp,32
    1ffc:	00008067          	ret
    2000:	00c12783          	lw	a5,12(sp)
    2004:	fa079ee3          	bnez	a5,1fc0 <display_publish+0x38>
    2008:	06442783          	lw	a5,100(s0)
    200c:	faf48ae3          	beq	s1,a5,1fc0 <display_publish+0x38>
    2010:	00842783          	lw	a5,8(s0)
    2014:	0017f713          	andi	a4,a5,1
    2018:	fa0704e3          	beqz	a4,1fc0 <display_publish+0x38>
    201c:	0027f793          	andi	a5,a5,2
    2020:	fc0782e3          	beqz	a5,1fe4 <display_publish+0x5c>
    2024:	02942823          	sw	s1,48(s0)
    2028:	03242a23          	sw	s2,52(s0)
    202c:	0ff0000f          	fence
    2030:	02a42c23          	sw	a0,56(s0)
    2034:	0ff0000f          	fence
    2038:	00000513          	li	a0,0
    203c:	fadff06f          	j	1fe8 <display_publish+0x60>

00002040 <display_publish_cpu>:
    2040:	00c5a703          	lw	a4,12(a1)
    2044:	00050793          	mv	a5,a0
    2048:	00177713          	andi	a4,a4,1
    204c:	04071463          	bnez	a4,2094 <display_publish_cpu+0x54>
    2050:	06452703          	lw	a4,100(a0)
    2054:	ffe00513          	li	a0,-2
    2058:	04e60063          	beq	a2,a4,2098 <display_publish_cpu+0x58>
    205c:	0087a703          	lw	a4,8(a5)
    2060:	00177593          	andi	a1,a4,1
    2064:	02058a63          	beqz	a1,2098 <display_publish_cpu+0x58>
    2068:	00277713          	andi	a4,a4,2
    206c:	fff00513          	li	a0,-1
    2070:	02070463          	beqz	a4,2098 <display_publish_cpu+0x58>
    2074:	02c7a823          	sw	a2,48(a5)
    2078:	02d7aa23          	sw	a3,52(a5)
    207c:	0ff0000f          	fence
    2080:	00200713          	li	a4,2
    2084:	02e7ac23          	sw	a4,56(a5)
    2088:	0ff0000f          	fence
    208c:	00000513          	li	a0,0
    2090:	00008067          	ret
    2094:	fff00513          	li	a0,-1
    2098:	00008067          	ret

0000209c <display_poll>:
    209c:	00050793          	mv	a5,a0
    20a0:	06060663          	beqz	a2,210c <display_poll+0x70>
    20a4:	05c52703          	lw	a4,92(a0)
    20a8:	ffe00513          	li	a0,-2
    20ac:	06071263          	bnez	a4,2110 <display_poll+0x74>
    20b0:	0607a703          	lw	a4,96(a5)
    20b4:	04071e63          	bnez	a4,2110 <display_poll+0x74>
    20b8:	0087a703          	lw	a4,8(a5)
    20bc:	00000513          	li	a0,0
    20c0:	02077713          	andi	a4,a4,32
    20c4:	04070663          	beqz	a4,2110 <display_poll+0x74>
    20c8:	0447a703          	lw	a4,68(a5)
    20cc:	04e59263          	bne	a1,a4,2110 <display_poll+0x74>
    20d0:	0ff0000f          	fence
    20d4:	0407a703          	lw	a4,64(a5)
    20d8:	00100513          	li	a0,1
    20dc:	00e62023          	sw	a4,0(a2)
    20e0:	0687a703          	lw	a4,104(a5)
    20e4:	00e62223          	sw	a4,4(a2)
    20e8:	0487a683          	lw	a3,72(a5)
    20ec:	04c7a703          	lw	a4,76(a5)
    20f0:	00d62423          	sw	a3,8(a2)
    20f4:	00e62623          	sw	a4,12(a2)
    20f8:	0507a703          	lw	a4,80(a5)
    20fc:	0547a783          	lw	a5,84(a5)
    2100:	00e62823          	sw	a4,16(a2)
    2104:	00f62a23          	sw	a5,20(a2)
    2108:	00008067          	ret
    210c:	ffe00513          	li	a0,-2
    2110:	00008067          	ret

00002114 <validate>:
    2114:	00050713          	mv	a4,a0
    2118:	ffe00513          	li	a0,-2
    211c:	0e058e63          	beqz	a1,2218 <validate+0x104>
    2120:	0e060c63          	beqz	a2,2218 <validate+0x104>
    2124:	0e068a63          	beqz	a3,2218 <validate+0x104>
    2128:	02e5c803          	lbu	a6,46(a1)
    212c:	00100693          	li	a3,1
    2130:	0f06e463          	bltu	a3,a6,2218 <validate+0x104>
    2134:	02f5c783          	lbu	a5,47(a1)
    2138:	0ef6e063          	bltu	a3,a5,2218 <validate+0x104>
    213c:	00081463          	bnez	a6,2144 <validate+0x30>
    2140:	0c079c63          	bnez	a5,2218 <validate+0x104>
    2144:	0045a683          	lw	a3,4(a1)
    2148:	ffe00513          	li	a0,-2
    214c:	0c068663          	beqz	a3,2218 <validate+0x104>
    2150:	0085a783          	lw	a5,8(a1)
    2154:	000108b7          	lui	a7,0x10
    2158:	ffe88313          	addi	t1,a7,-2 # fffe <__freertos_irq_stack_top+0x9e7e>
    215c:	fff78793          	addi	a5,a5,-1
    2160:	0af36c63          	bltu	t1,a5,2218 <validate+0x104>
    2164:	0b16fa63          	bgeu	a3,a7,2218 <validate+0x104>
    2168:	00c5a303          	lw	t1,12(a1)
    216c:	0005a783          	lw	a5,0(a1)
    2170:	0105a503          	lw	a0,16(a1)
    2174:	00f367b3          	or	a5,t1,a5
    2178:	00a7e7b3          	or	a5,a5,a0
    217c:	0185a503          	lw	a0,24(a1)
    2180:	00a7e7b3          	or	a5,a5,a0
    2184:	00f7f793          	andi	a5,a5,15
    2188:	ffe00513          	li	a0,-2
    218c:	08079663          	bnez	a5,2218 <validate+0x104>
    2190:	00169693          	slli	a3,a3,0x1
    2194:	08d36263          	bltu	t1,a3,2218 <validate+0x104>
    2198:	0145a783          	lw	a5,20(a1)
    219c:	06f8ee63          	bltu	a7,a5,2218 <validate+0x104>
    21a0:	00080c63          	beqz	a6,21b8 <validate+0xa4>
    21a4:	0205a783          	lw	a5,32(a1)
    21a8:	0245a683          	lw	a3,36(a1)
    21ac:	00d7e7b3          	or	a5,a5,a3
    21b0:	00f7f793          	andi	a5,a5,15
    21b4:	06079263          	bnez	a5,2218 <validate+0x104>
    21b8:	0dc72683          	lw	a3,220(a4) # 100000dc <__freertos_irq_stack_top+0xfff9f5c>
    21bc:	04000793          	li	a5,64
    21c0:	ffd00513          	li	a0,-3
    21c4:	04f69a63          	bne	a3,a5,2218 <validate+0x104>
    21c8:	00462783          	lw	a5,4(a2)
    21cc:	fff00513          	li	a0,-1
    21d0:	04079463          	bnez	a5,2218 <validate+0x104>
    21d4:	00072683          	lw	a3,0(a4)
    21d8:	324747b7          	lui	a5,0x32474
    21dc:	34578793          	addi	a5,a5,837 # 32474345 <__freertos_irq_stack_top+0x3246e1c5>
    21e0:	ffd00513          	li	a0,-3
    21e4:	02f69a63          	bne	a3,a5,2218 <validate+0x104>
    21e8:	00472683          	lw	a3,4(a4)
    21ec:	000507b7          	lui	a5,0x50
    21f0:	02f69463          	bne	a3,a5,2218 <validate+0x104>
    21f4:	06000793          	li	a5,96
    21f8:	00080463          	beqz	a6,2200 <validate+0xec>
    21fc:	0e000793          	li	a5,224
    2200:	00872703          	lw	a4,8(a4)
    2204:	00000513          	li	a0,0
    2208:	00e7f733          	and	a4,a5,a4
    220c:	00f70663          	beq	a4,a5,2218 <validate+0x104>
    2210:	ffd00513          	li	a0,-3
    2214:	00008067          	ret
    2218:	00008067          	ret

0000221c <engine_scene_submit>:
    221c:	fe010113          	addi	sp,sp,-32
    2220:	00812c23          	sw	s0,24(sp)
    2224:	00912a23          	sw	s1,20(sp)
    2228:	01212823          	sw	s2,16(sp)
    222c:	01312623          	sw	s3,12(sp)
    2230:	01412423          	sw	s4,8(sp)
    2234:	00112e23          	sw	ra,28(sp)
    2238:	00050413          	mv	s0,a0
    223c:	00058493          	mv	s1,a1
    2240:	00060993          	mv	s3,a2
    2244:	00068a13          	mv	s4,a3
    2248:	ecdff0ef          	jal	ra,2114 <validate>
    224c:	00050913          	mv	s2,a0
    2250:	0a051463          	bnez	a0,22f8 <engine_scene_submit+0xdc>
    2254:	00040513          	mv	a0,s0
    2258:	949ff0ef          	jal	ra,1ba0 <engine_queue_space>
    225c:	0c050063          	beqz	a0,231c <engine_scene_submit+0x100>
    2260:	02e4c783          	lbu	a5,46(s1)
    2264:	00f037b3          	snez	a5,a5
    2268:	00578793          	addi	a5,a5,5 # 50005 <__freertos_irq_stack_top+0x49e85>
    226c:	00f42823          	sw	a5,16(s0)
    2270:	0004a783          	lw	a5,0(s1)
    2274:	00f42c23          	sw	a5,24(s0)
    2278:	00c4a783          	lw	a5,12(s1)
    227c:	02f42423          	sw	a5,40(s0)
    2280:	0044a783          	lw	a5,4(s1)
    2284:	04f42823          	sw	a5,80(s0)
    2288:	0084a783          	lw	a5,8(s1)
    228c:	04f42a23          	sw	a5,84(s0)
    2290:	02c4d783          	lhu	a5,44(s1)
    2294:	02f42623          	sw	a5,44(s0)
    2298:	0104a783          	lw	a5,16(s1)
    229c:	08f42623          	sw	a5,140(s0)
    22a0:	0144a783          	lw	a5,20(s1)
    22a4:	08f42823          	sw	a5,144(s0)
    22a8:	0184a783          	lw	a5,24(s1)
    22ac:	08f42a23          	sw	a5,148(s0)
    22b0:	01c4a783          	lw	a5,28(s1)
    22b4:	08f42c23          	sw	a5,152(s0)
    22b8:	0204a783          	lw	a5,32(s1)
    22bc:	08f42e23          	sw	a5,156(s0)
    22c0:	0244a783          	lw	a5,36(s1)
    22c4:	0af42023          	sw	a5,160(s0)
    22c8:	0284a783          	lw	a5,40(s1)
    22cc:	0af42223          	sw	a5,164(s0)
    22d0:	02f4c783          	lbu	a5,47(s1)
    22d4:	0cf42623          	sw	a5,204(s0)
    22d8:	0ff0000f          	fence
    22dc:	00100793          	li	a5,1
    22e0:	02f42823          	sw	a5,48(s0)
    22e4:	0ff0000f          	fence
    22e8:	03442703          	lw	a4,52(s0)
    22ec:	00ea2023          	sw	a4,0(s4)
    22f0:	00e9a023          	sw	a4,0(s3)
    22f4:	00f9a223          	sw	a5,4(s3)
    22f8:	01c12083          	lw	ra,28(sp)
    22fc:	01812403          	lw	s0,24(sp)
    2300:	01412483          	lw	s1,20(sp)
    2304:	00c12983          	lw	s3,12(sp)
    2308:	00812a03          	lw	s4,8(sp)
    230c:	00090513          	mv	a0,s2
    2310:	01012903          	lw	s2,16(sp)
    2314:	02010113          	addi	sp,sp,32
    2318:	00008067          	ret
    231c:	fff00913          	li	s2,-1
    2320:	fd9ff06f          	j	22f8 <engine_scene_submit+0xdc>

00002324 <engine_frame_submit>:
    2324:	fd010113          	addi	sp,sp,-48
    2328:	02812423          	sw	s0,40(sp)
    232c:	02912223          	sw	s1,36(sp)
    2330:	03212023          	sw	s2,32(sp)
    2334:	01312e23          	sw	s3,28(sp)
    2338:	02112623          	sw	ra,44(sp)
    233c:	00050493          	mv	s1,a0
    2340:	00058413          	mv	s0,a1
    2344:	00060913          	mv	s2,a2
    2348:	00068993          	mv	s3,a3
    234c:	dc9ff0ef          	jal	ra,2114 <validate>
    2350:	08051263          	bnez	a0,23d4 <engine_frame_submit+0xb0>
    2354:	02f44783          	lbu	a5,47(s0)
    2358:	06079c63          	bnez	a5,23d0 <engine_frame_submit+0xac>
    235c:	00048513          	mv	a0,s1
    2360:	841ff0ef          	jal	ra,1ba0 <engine_queue_space>
    2364:	02e44783          	lbu	a5,46(s0)
    2368:	00078863          	beqz	a5,2378 <engine_frame_submit+0x54>
    236c:	02051c63          	bnez	a0,23a4 <engine_frame_submit+0x80>
    2370:	fff00513          	li	a0,-1
    2374:	0600006f          	j	23d4 <engine_frame_submit+0xb0>
    2378:	00100793          	li	a5,1
    237c:	fea7fae3          	bgeu	a5,a0,2370 <engine_frame_submit+0x4c>
    2380:	02c45783          	lhu	a5,44(s0)
    2384:	00c42703          	lw	a4,12(s0)
    2388:	00842683          	lw	a3,8(s0)
    238c:	00442603          	lw	a2,4(s0)
    2390:	00042583          	lw	a1,0(s0)
    2394:	00c10813          	addi	a6,sp,12
    2398:	00048513          	mv	a0,s1
    239c:	95dff0ef          	jal	ra,1cf8 <engine_fill_submit>
    23a0:	02051a63          	bnez	a0,23d4 <engine_frame_submit+0xb0>
    23a4:	00040593          	mv	a1,s0
    23a8:	02812403          	lw	s0,40(sp)
    23ac:	02c12083          	lw	ra,44(sp)
    23b0:	00098693          	mv	a3,s3
    23b4:	00090613          	mv	a2,s2
    23b8:	01c12983          	lw	s3,28(sp)
    23bc:	02012903          	lw	s2,32(sp)
    23c0:	00048513          	mv	a0,s1
    23c4:	02412483          	lw	s1,36(sp)
    23c8:	03010113          	addi	sp,sp,48
    23cc:	e51ff06f          	j	221c <engine_scene_submit>
    23d0:	ffe00513          	li	a0,-2
    23d4:	02c12083          	lw	ra,44(sp)
    23d8:	02812403          	lw	s0,40(sp)
    23dc:	02412483          	lw	s1,36(sp)
    23e0:	02012903          	lw	s2,32(sp)
    23e4:	01c12983          	lw	s3,28(sp)
    23e8:	03010113          	addi	sp,sp,48
    23ec:	00008067          	ret

000023f0 <engine_scene_reclaim>:
    23f0:	04058e63          	beqz	a1,244c <engine_scene_reclaim+0x5c>
    23f4:	ffe00793          	li	a5,-2
    23f8:	04060c63          	beqz	a2,2450 <engine_scene_reclaim+0x60>
    23fc:	0045a783          	lw	a5,4(a1)
    2400:	ff010113          	addi	sp,sp,-16
    2404:	00812423          	sw	s0,8(sp)
    2408:	00112623          	sw	ra,12(sp)
    240c:	00058413          	mv	s0,a1
    2410:	02079063          	bnez	a5,2430 <engine_scene_reclaim+0x40>
    2414:	00062023          	sw	zero,0(a2)
    2418:	00100793          	li	a5,1
    241c:	00c12083          	lw	ra,12(sp)
    2420:	00812403          	lw	s0,8(sp)
    2424:	00078513          	mv	a0,a5
    2428:	01010113          	addi	sp,sp,16
    242c:	00008067          	ret
    2430:	0005a583          	lw	a1,0(a1)
    2434:	929ff0ef          	jal	ra,1d5c <engine_poll>
    2438:	00100713          	li	a4,1
    243c:	00050793          	mv	a5,a0
    2440:	fce51ee3          	bne	a0,a4,241c <engine_scene_reclaim+0x2c>
    2444:	00042223          	sw	zero,4(s0)
    2448:	fd1ff06f          	j	2418 <engine_scene_reclaim+0x28>
    244c:	ffe00793          	li	a5,-2
    2450:	00078513          	mv	a0,a5
    2454:	00008067          	ret

00002458 <engine_build_tiles>:
    2458:	f9010113          	addi	sp,sp,-112
    245c:	05912223          	sw	s9,68(sp)
    2460:	00070c93          	mv	s9,a4
    2464:	08012703          	lw	a4,128(sp)
    2468:	05512a23          	sw	s5,84(sp)
    246c:	05612823          	sw	s6,80(sp)
    2470:	05812423          	sw	s8,72(sp)
    2474:	05a12023          	sw	s10,64(sp)
    2478:	06112623          	sw	ra,108(sp)
    247c:	06812423          	sw	s0,104(sp)
    2480:	06912223          	sw	s1,100(sp)
    2484:	07212023          	sw	s2,96(sp)
    2488:	05312e23          	sw	s3,92(sp)
    248c:	05412c23          	sw	s4,88(sp)
    2490:	05712623          	sw	s7,76(sp)
    2494:	03b12e23          	sw	s11,60(sp)
    2498:	00a12423          	sw	a0,8(sp)
    249c:	00b12823          	sw	a1,16(sp)
    24a0:	01012623          	sw	a6,12(sp)
    24a4:	00078d13          	mv	s10,a5
    24a8:	07812a83          	lw	s5,120(sp)
    24ac:	07c12783          	lw	a5,124(sp)
    24b0:	08412b03          	lw	s6,132(sp)
    24b4:	08812c03          	lw	s8,136(sp)
    24b8:	04071263          	bnez	a4,24fc <engine_build_tiles+0xa4>
    24bc:	ffe00513          	li	a0,-2
    24c0:	06c12083          	lw	ra,108(sp)
    24c4:	06812403          	lw	s0,104(sp)
    24c8:	06412483          	lw	s1,100(sp)
    24cc:	06012903          	lw	s2,96(sp)
    24d0:	05c12983          	lw	s3,92(sp)
    24d4:	05812a03          	lw	s4,88(sp)
    24d8:	05412a83          	lw	s5,84(sp)
    24dc:	05012b03          	lw	s6,80(sp)
    24e0:	04c12b83          	lw	s7,76(sp)
    24e4:	04812c03          	lw	s8,72(sp)
    24e8:	04412c83          	lw	s9,68(sp)
    24ec:	04012d03          	lw	s10,64(sp)
    24f0:	03c12d83          	lw	s11,60(sp)
    24f4:	07010113          	addi	sp,sp,112
    24f8:	00008067          	ret
    24fc:	08012703          	lw	a4,128(sp)
    2500:	00060413          	mv	s0,a2
    2504:	00068a13          	mv	s4,a3
    2508:	00072023          	sw	zero,0(a4)
    250c:	000b0463          	beqz	s6,2514 <engine_build_tiles+0xbc>
    2510:	000b2023          	sw	zero,0(s6)
    2514:	00010737          	lui	a4,0x10
    2518:	fffc8693          	addi	a3,s9,-1 # 3fff <frame_ticks+0xdf>
    251c:	ffe70713          	addi	a4,a4,-2 # fffe <__freertos_irq_stack_top+0x9e7e>
    2520:	f8d76ee3          	bltu	a4,a3,24bc <engine_build_tiles+0x64>
    2524:	fffd0693          	addi	a3,s10,-1
    2528:	f8d76ae3          	bltu	a4,a3,24bc <engine_build_tiles+0x64>
    252c:	000a0863          	beqz	s4,253c <engine_build_tiles+0xe4>
    2530:	00812703          	lw	a4,8(sp)
    2534:	f80704e3          	beqz	a4,24bc <engine_build_tiles+0x64>
    2538:	f80402e3          	beqz	s0,24bc <engine_build_tiles+0x64>
    253c:	00c12703          	lw	a4,12(sp)
    2540:	f6070ee3          	beqz	a4,24bc <engine_build_tiles+0x64>
    2544:	f60a8ce3          	beqz	s5,24bc <engine_build_tiles+0x64>
    2548:	07412703          	lw	a4,116(sp)
    254c:	00070663          	beqz	a4,2558 <engine_build_tiles+0x100>
    2550:	07012703          	lw	a4,112(sp)
    2554:	f60704e3          	beqz	a4,24bc <engine_build_tiles+0x64>
    2558:	03fc8993          	addi	s3,s9,63
    255c:	03fd0493          	addi	s1,s10,63
    2560:	0069d993          	srli	s3,s3,0x6
    2564:	0064d493          	srli	s1,s1,0x6
    2568:	033484b3          	mul	s1,s1,s3
    256c:	f498e8e3          	bltu	a7,s1,24bc <engine_build_tiles+0x64>
    2570:	f497e6e3          	bltu	a5,s1,24bc <engine_build_tiles+0x64>
    2574:	409787b3          	sub	a5,a5,s1
    2578:	0017d793          	srli	a5,a5,0x1
    257c:	f547e0e3          	bltu	a5,s4,24bc <engine_build_tiles+0x64>
    2580:	00249913          	slli	s2,s1,0x2
    2584:	012a8933          	add	s2,s5,s2
    2588:	00000b93          	li	s7,0
    258c:	01f00d93          	li	s11,31
    2590:	002b9793          	slli	a5,s7,0x2
    2594:	00fa87b3          	add	a5,s5,a5
    2598:	0007a023          	sw	zero,0(a5)
    259c:	000c0a63          	beqz	s8,25b0 <engine_build_tiles+0x158>
    25a0:	01fbf793          	andi	a5,s7,31
    25a4:	01b79663          	bne	a5,s11,25b0 <engine_build_tiles+0x158>
    25a8:	08c12503          	lw	a0,140(sp)
    25ac:	000c00e7          	jalr	s8
    25b0:	001b8b93          	addi	s7,s7,1
    25b4:	fd749ee3          	bne	s1,s7,2590 <engine_build_tiles+0x138>
    25b8:	03acb7b3          	mulhu	a5,s9,s10
    25bc:	03ac8733          	mul	a4,s9,s10
    25c0:	02f12623          	sw	a5,44(sp)
    25c4:	00000793          	li	a5,0
    25c8:	02e12423          	sw	a4,40(sp)
    25cc:	000b0463          	beqz	s6,25d4 <engine_build_tiles+0x17c>
    25d0:	02810793          	addi	a5,sp,40
    25d4:	00090b93          	mv	s7,s2
    25d8:	00000d93          	li	s11,0
    25dc:	00000313          	li	t1,0
    25e0:	00000f13          	li	t5,0
    25e4:	00100f93          	li	t6,1
    25e8:	074d9e63          	bne	s11,s4,2664 <engine_build_tiles+0x20c>
    25ec:	00c12403          	lw	s0,12(sp)
    25f0:	000a8d13          	mv	s10,s5
    25f4:	00000c93          	li	s9,0
    25f8:	00000b93          	li	s7,0
    25fc:	01f00d93          	li	s11,31
    2600:	01742023          	sw	s7,0(s0)
    2604:	000d2783          	lw	a5,0(s10)
    2608:	00f42223          	sw	a5,4(s0)
    260c:	017d2023          	sw	s7,0(s10)
    2610:	00fb8bb3          	add	s7,s7,a5
    2614:	000c0a63          	beqz	s8,2628 <engine_build_tiles+0x1d0>
    2618:	01fcf793          	andi	a5,s9,31
    261c:	01b79663          	bne	a5,s11,2628 <engine_build_tiles+0x1d0>
    2620:	08c12503          	lw	a0,140(sp)
    2624:	000c00e7          	jalr	s8
    2628:	001c8c93          	addi	s9,s9,1
    262c:	00840413          	addi	s0,s0,8
    2630:	004d0d13          	addi	s10,s10,4
    2634:	fd9496e3          	bne	s1,s9,2600 <engine_build_tiles+0x1a8>
    2638:	000104b7          	lui	s1,0x10
    263c:	00000413          	li	s0,0
    2640:	fff00d13          	li	s10,-1
    2644:	fff48493          	addi	s1,s1,-1 # ffff <__freertos_irq_stack_top+0x9e7f>
    2648:	01f00c93          	li	s9,31
    264c:	27441263          	bne	s0,s4,28b0 <engine_build_tiles+0x458>
    2650:	08012783          	lw	a5,128(sp)
    2654:	0177a023          	sw	s7,0(a5)
    2658:	2e0b1463          	bnez	s6,2940 <engine_build_tiles+0x4e8>
    265c:	00000513          	li	a0,0
    2660:	e61ff06f          	j	24c0 <engine_build_tiles+0x68>
    2664:	000d8863          	beqz	s11,2674 <engine_build_tiles+0x21c>
    2668:	00842683          	lw	a3,8(s0)
    266c:	ff842703          	lw	a4,-8(s0)
    2670:	e4e6e6e3          	bltu	a3,a4,24bc <engine_build_tiles+0x64>
    2674:	00445603          	lhu	a2,4(s0)
    2678:	01012703          	lw	a4,16(sp)
    267c:	e4e670e3          	bgeu	a2,a4,24bc <engine_build_tiles+0x64>
    2680:	00744283          	lbu	t0,7(s0)
    2684:	e25fece3          	bltu	t6,t0,24bc <engine_build_tiles+0x64>
    2688:	00812703          	lw	a4,8(sp)
    268c:	00561613          	slli	a2,a2,0x5
    2690:	00c70633          	add	a2,a4,a2
    2694:	00865583          	lhu	a1,8(a2)
    2698:	e20582e3          	beqz	a1,24bc <engine_build_tiles+0x64>
    269c:	00a65503          	lhu	a0,10(a2)
    26a0:	e0050ee3          	beqz	a0,24bc <engine_build_tiles+0x64>
    26a4:	00e64e03          	lbu	t3,14(a2)
    26a8:	00300713          	li	a4,3
    26ac:	e1c768e3          	bltu	a4,t3,24bc <engine_build_tiles+0x64>
    26b0:	00062703          	lw	a4,0(a2)
    26b4:	07f77713          	andi	a4,a4,127
    26b8:	e00712e3          	bnez	a4,24bc <engine_build_tiles+0x64>
    26bc:	00462703          	lw	a4,4(a2)
    26c0:	00f77693          	andi	a3,a4,15
    26c4:	de069ce3          	bnez	a3,24bc <engine_build_tiles+0x64>
    26c8:	00159693          	slli	a3,a1,0x1
    26cc:	ded768e3          	bltu	a4,a3,24bc <engine_build_tiles+0x64>
    26d0:	01462703          	lw	a4,20(a2)
    26d4:	de0714e3          	bnez	a4,24bc <engine_build_tiles+0x64>
    26d8:	01862703          	lw	a4,24(a2)
    26dc:	de0710e3          	bnez	a4,24bc <engine_build_tiles+0x64>
    26e0:	01c62703          	lw	a4,28(a2)
    26e4:	dc071ce3          	bnez	a4,24bc <engine_build_tiles+0x64>
    26e8:	00041e83          	lh	t4,0(s0)
    26ec:	00241703          	lh	a4,2(s0)
    26f0:	000e8693          	mv	a3,t4
    26f4:	000ed463          	bgez	t4,26fc <engine_build_tiles+0x2a4>
    26f8:	00000693          	li	a3,0
    26fc:	00070813          	mv	a6,a4
    2700:	00075463          	bgez	a4,2708 <engine_build_tiles+0x2b0>
    2704:	00000813          	li	a6,0
    2708:	01d585b3          	add	a1,a1,t4
    270c:	00bcd463          	bge	s9,a1,2714 <engine_build_tiles+0x2bc>
    2710:	000c8593          	mv	a1,s9
    2714:	00e50533          	add	a0,a0,a4
    2718:	00ad5463          	bge	s10,a0,2720 <engine_build_tiles+0x2c8>
    271c:	000d0513          	mv	a0,s10
    2720:	02078e63          	beqz	a5,275c <engine_build_tiles+0x304>
    2724:	0eb6d263          	bge	a3,a1,2808 <engine_build_tiles+0x3b0>
    2728:	0ea85063          	bge	a6,a0,2808 <engine_build_tiles+0x3b0>
    272c:	40d58733          	sub	a4,a1,a3
    2730:	410503b3          	sub	t2,a0,a6
    2734:	02770eb3          	mul	t4,a4,t2
    2738:	0047a883          	lw	a7,4(a5)
    273c:	027713b3          	mulh	t2,a4,t2
    2740:	0007a703          	lw	a4,0(a5)
    2744:	01d70eb3          	add	t4,a4,t4
    2748:	00eeb733          	sltu	a4,t4,a4
    274c:	01d7a023          	sw	t4,0(a5)
    2750:	007883b3          	add	t2,a7,t2
    2754:	00770733          	add	a4,a4,t2
    2758:	00e7a223          	sw	a4,4(a5)
    275c:	0a028263          	beqz	t0,2800 <engine_build_tiles+0x3a8>
    2760:	00644703          	lbu	a4,6(s0)
    2764:	0ab6d263          	bge	a3,a1,2808 <engine_build_tiles+0x3b0>
    2768:	0aa85063          	bge	a6,a0,2808 <engine_build_tiles+0x3b0>
    276c:	002e7e13          	andi	t3,t3,2
    2770:	000e0463          	beqz	t3,2778 <engine_build_tiles+0x320>
    2774:	08070a63          	beqz	a4,2808 <engine_build_tiles+0x3b0>
    2778:	fff58593          	addi	a1,a1,-1
    277c:	0065d593          	srli	a1,a1,0x6
    2780:	0066d693          	srli	a3,a3,0x6
    2784:	fff50513          	addi	a0,a0,-1
    2788:	01059713          	slli	a4,a1,0x10
    278c:	00685813          	srli	a6,a6,0x6
    2790:	00655513          	srli	a0,a0,0x6
    2794:	00d76733          	or	a4,a4,a3
    2798:	00eba023          	sw	a4,0(s7)
    279c:	40df8e33          	sub	t3,t6,a3
    27a0:	01051713          	slli	a4,a0,0x10
    27a4:	410f8633          	sub	a2,t6,a6
    27a8:	00a60633          	add	a2,a2,a0
    27ac:	01076733          	or	a4,a4,a6
    27b0:	00be0e33          	add	t3,t3,a1
    27b4:	00eba223          	sw	a4,4(s7)
    27b8:	02ce0733          	mul	a4,t3,a2
    27bc:	02ce3e33          	mulhu	t3,t3,a2
    27c0:	00e30733          	add	a4,t1,a4
    27c4:	00673633          	sltu	a2,a4,t1
    27c8:	00070313          	mv	t1,a4
    27cc:	01cf0e33          	add	t3,t5,t3
    27d0:	01c60f33          	add	t5,a2,t3
    27d4:	180f1263          	bnez	t5,2958 <engine_build_tiles+0x500>
    27d8:	07412703          	lw	a4,116(sp)
    27dc:	16676e63          	bltu	a4,t1,2958 <engine_build_tiles+0x500>
    27e0:	03098eb3          	mul	t4,s3,a6
    27e4:	00269e13          	slli	t3,a3,0x2
    27e8:	01ca8e33          	add	t3,s5,t3
    27ec:	09056663          	bltu	a0,a6,2878 <engine_build_tiles+0x420>
    27f0:	002e9713          	slli	a4,t4,0x2
    27f4:	01c70733          	add	a4,a4,t3
    27f8:	00068613          	mv	a2,a3
    27fc:	06c0006f          	j	2868 <engine_build_tiles+0x410>
    2800:	00f64703          	lbu	a4,15(a2)
    2804:	f61ff06f          	j	2764 <engine_build_tiles+0x30c>
    2808:	fff00713          	li	a4,-1
    280c:	00eba023          	sw	a4,0(s7)
    2810:	020c0a63          	beqz	s8,2844 <engine_build_tiles+0x3ec>
    2814:	01fdf713          	andi	a4,s11,31
    2818:	01f00693          	li	a3,31
    281c:	02d71463          	bne	a4,a3,2844 <engine_build_tiles+0x3ec>
    2820:	08c12503          	lw	a0,140(sp)
    2824:	01e12e23          	sw	t5,28(sp)
    2828:	00612c23          	sw	t1,24(sp)
    282c:	00f12a23          	sw	a5,20(sp)
    2830:	000c00e7          	jalr	s8
    2834:	01412783          	lw	a5,20(sp)
    2838:	01812303          	lw	t1,24(sp)
    283c:	01c12f03          	lw	t5,28(sp)
    2840:	00100f93          	li	t6,1
    2844:	001d8d93          	addi	s11,s11,1
    2848:	008b8b93          	addi	s7,s7,8
    284c:	01040413          	addi	s0,s0,16
    2850:	d99ff06f          	j	25e8 <engine_build_tiles+0x190>
    2854:	00072283          	lw	t0,0(a4)
    2858:	00160613          	addi	a2,a2,1
    285c:	00470713          	addi	a4,a4,4
    2860:	00128293          	addi	t0,t0,1
    2864:	fe572e23          	sw	t0,-4(a4)
    2868:	fec5f6e3          	bgeu	a1,a2,2854 <engine_build_tiles+0x3fc>
    286c:	00180813          	addi	a6,a6,1
    2870:	013e8eb3          	add	t4,t4,s3
    2874:	f79ff06f          	j	27ec <engine_build_tiles+0x394>
    2878:	fc0c06e3          	beqz	s8,2844 <engine_build_tiles+0x3ec>
    287c:	01fdf713          	andi	a4,s11,31
    2880:	01f00693          	li	a3,31
    2884:	fcd710e3          	bne	a4,a3,2844 <engine_build_tiles+0x3ec>
    2888:	08c12503          	lw	a0,140(sp)
    288c:	01e12e23          	sw	t5,28(sp)
    2890:	00612c23          	sw	t1,24(sp)
    2894:	00f12a23          	sw	a5,20(sp)
    2898:	000c00e7          	jalr	s8
    289c:	01c12f03          	lw	t5,28(sp)
    28a0:	01812303          	lw	t1,24(sp)
    28a4:	01412783          	lw	a5,20(sp)
    28a8:	00100f93          	li	t6,1
    28ac:	f99ff06f          	j	2844 <engine_build_tiles+0x3ec>
    28b0:	00092703          	lw	a4,0(s2)
    28b4:	03a71263          	bne	a4,s10,28d8 <engine_build_tiles+0x480>
    28b8:	000c0a63          	beqz	s8,28cc <engine_build_tiles+0x474>
    28bc:	01f47793          	andi	a5,s0,31
    28c0:	01979663          	bne	a5,s9,28cc <engine_build_tiles+0x474>
    28c4:	08c12503          	lw	a0,140(sp)
    28c8:	000c00e7          	jalr	s8
    28cc:	00140413          	addi	s0,s0,1
    28d0:	00890913          	addi	s2,s2,8
    28d4:	d79ff06f          	j	264c <engine_build_tiles+0x1f4>
    28d8:	00492783          	lw	a5,4(s2)
    28dc:	009778b3          	and	a7,a4,s1
    28e0:	00289513          	slli	a0,a7,0x2
    28e4:	0097f6b3          	and	a3,a5,s1
    28e8:	02d98833          	mul	a6,s3,a3
    28ec:	01075313          	srli	t1,a4,0x10
    28f0:	0107d613          	srli	a2,a5,0x10
    28f4:	00aa8533          	add	a0,s5,a0
    28f8:	fcd660e3          	bltu	a2,a3,28b8 <engine_build_tiles+0x460>
    28fc:	00281793          	slli	a5,a6,0x2
    2900:	00a787b3          	add	a5,a5,a0
    2904:	00088593          	mv	a1,a7
    2908:	0280006f          	j	2930 <engine_build_tiles+0x4d8>
    290c:	0007a703          	lw	a4,0(a5)
    2910:	00158593          	addi	a1,a1,1
    2914:	00478793          	addi	a5,a5,4
    2918:	00170e13          	addi	t3,a4,1
    291c:	ffc7ae23          	sw	t3,-4(a5)
    2920:	07012e03          	lw	t3,112(sp)
    2924:	00271713          	slli	a4,a4,0x2
    2928:	00ee0733          	add	a4,t3,a4
    292c:	00872023          	sw	s0,0(a4)
    2930:	fcb37ee3          	bgeu	t1,a1,290c <engine_build_tiles+0x4b4>
    2934:	00168693          	addi	a3,a3,1
    2938:	01380833          	add	a6,a6,s3
    293c:	fbdff06f          	j	28f8 <engine_build_tiles+0x4a0>
    2940:	02c12703          	lw	a4,44(sp)
    2944:	02812783          	lw	a5,40(sp)
    2948:	00070463          	beqz	a4,2950 <engine_build_tiles+0x4f8>
    294c:	fff00793          	li	a5,-1
    2950:	00fb2023          	sw	a5,0(s6)
    2954:	d09ff06f          	j	265c <engine_build_tiles+0x204>
    2958:	ffc00513          	li	a0,-4
    295c:	b65ff06f          	j	24c0 <engine_build_tiles+0x68>

00002960 <software_render>:
    2960:	04051463          	bnez	a0,29a8 <software_render+0x48>
    2964:	ffe00513          	li	a0,-2
    2968:	00008067          	ret
    296c:	ffe00513          	li	a0,-2
    2970:	03c12403          	lw	s0,60(sp)
    2974:	03812483          	lw	s1,56(sp)
    2978:	03412903          	lw	s2,52(sp)
    297c:	03012983          	lw	s3,48(sp)
    2980:	02c12a03          	lw	s4,44(sp)
    2984:	02812a83          	lw	s5,40(sp)
    2988:	02412b03          	lw	s6,36(sp)
    298c:	02012b83          	lw	s7,32(sp)
    2990:	01c12c03          	lw	s8,28(sp)
    2994:	01812c83          	lw	s9,24(sp)
    2998:	01412d03          	lw	s10,20(sp)
    299c:	01012d83          	lw	s11,16(sp)
    29a0:	04010113          	addi	sp,sp,64
    29a4:	00008067          	ret
    29a8:	00452e83          	lw	t4,4(a0)
    29ac:	fa0e8ce3          	beqz	t4,2964 <software_render+0x4>
    29b0:	fc010113          	addi	sp,sp,-64
    29b4:	02912c23          	sw	s1,56(sp)
    29b8:	00852483          	lw	s1,8(a0)
    29bc:	02812e23          	sw	s0,60(sp)
    29c0:	03212a23          	sw	s2,52(sp)
    29c4:	03312823          	sw	s3,48(sp)
    29c8:	03412623          	sw	s4,44(sp)
    29cc:	03512423          	sw	s5,40(sp)
    29d0:	03612223          	sw	s6,36(sp)
    29d4:	03712023          	sw	s7,32(sp)
    29d8:	01812e23          	sw	s8,28(sp)
    29dc:	01912c23          	sw	s9,24(sp)
    29e0:	01a12a23          	sw	s10,20(sp)
    29e4:	01b12823          	sw	s11,16(sp)
    29e8:	f80482e3          	beqz	s1,296c <software_render+0xc>
    29ec:	00c52903          	lw	s2,12(a0)
    29f0:	001e9793          	slli	a5,t4,0x1
    29f4:	f6f96ce3          	bltu	s2,a5,296c <software_render+0xc>
    29f8:	01052783          	lw	a5,16(a0)
    29fc:	00f12623          	sw	a5,12(sp)
    2a00:	01852783          	lw	a5,24(a0)
    2a04:	00f12223          	sw	a5,4(sp)
    2a08:	02f54783          	lbu	a5,47(a0)
    2a0c:	02078263          	beqz	a5,2a30 <software_render+0xd0>
    2a10:	01c52783          	lw	a5,28(a0)
    2a14:	00000413          	li	s0,0
    2a18:	0ff00993          	li	s3,255
    2a1c:	00f12423          	sw	a5,8(sp)
    2a20:	00812783          	lw	a5,8(sp)
    2a24:	04879063          	bne	a5,s0,2a64 <software_render+0x104>
    2a28:	00000513          	li	a0,0
    2a2c:	f45ff06f          	j	2970 <software_render+0x10>
    2a30:	00052683          	lw	a3,0(a0)
    2a34:	00000713          	li	a4,0
    2a38:	00000793          	li	a5,0
    2a3c:	02c55583          	lhu	a1,44(a0)
    2a40:	00179613          	slli	a2,a5,0x1
    2a44:	00d60633          	add	a2,a2,a3
    2a48:	00b61023          	sh	a1,0(a2)
    2a4c:	00178793          	addi	a5,a5,1
    2a50:	fefe96e3          	bne	t4,a5,2a3c <software_render+0xdc>
    2a54:	00170713          	addi	a4,a4,1
    2a58:	012686b3          	add	a3,a3,s2
    2a5c:	fce49ee3          	bne	s1,a4,2a38 <software_render+0xd8>
    2a60:	fb1ff06f          	j	2a10 <software_render+0xb0>
    2a64:	00412783          	lw	a5,4(sp)
    2a68:	00441593          	slli	a1,s0,0x4
    2a6c:	00f585b3          	add	a1,a1,a5
    2a70:	0045d603          	lhu	a2,4(a1)
    2a74:	01452783          	lw	a5,20(a0)
    2a78:	eef67ae3          	bgeu	a2,a5,296c <software_render+0xc>
    2a7c:	0075c783          	lbu	a5,7(a1)
    2a80:	00100713          	li	a4,1
    2a84:	eef764e3          	bltu	a4,a5,296c <software_render+0xc>
    2a88:	00c12703          	lw	a4,12(sp)
    2a8c:	00561613          	slli	a2,a2,0x5
    2a90:	00c70633          	add	a2,a4,a2
    2a94:	00e64283          	lbu	t0,14(a2)
    2a98:	00300713          	li	a4,3
    2a9c:	ec5768e3          	bltu	a4,t0,296c <software_render+0xc>
    2aa0:	00865703          	lhu	a4,8(a2)
    2aa4:	00462d03          	lw	s10,4(a2)
    2aa8:	00171693          	slli	a3,a4,0x1
    2aac:	ecdd60e3          	bltu	s10,a3,296c <software_render+0xc>
    2ab0:	06078a63          	beqz	a5,2b24 <software_render+0x1c4>
    2ab4:	0065cf83          	lbu	t6,6(a1)
    2ab8:	00059883          	lh	a7,0(a1)
    2abc:	00088a93          	mv	s5,a7
    2ac0:	0008d463          	bgez	a7,2ac8 <software_render+0x168>
    2ac4:	00000a93          	li	s5,0
    2ac8:	00259783          	lh	a5,2(a1)
    2acc:	010a9a93          	slli	s5,s5,0x10
    2ad0:	410ada93          	srai	s5,s5,0x10
    2ad4:	00078813          	mv	a6,a5
    2ad8:	0007d463          	bgez	a5,2ae0 <software_render+0x180>
    2adc:	00000813          	li	a6,0
    2ae0:	01081813          	slli	a6,a6,0x10
    2ae4:	41085813          	srai	a6,a6,0x10
    2ae8:	00e888b3          	add	a7,a7,a4
    2aec:	00080a13          	mv	s4,a6
    2af0:	011ed463          	bge	t4,a7,2af8 <software_render+0x198>
    2af4:	000e8893          	mv	a7,t4
    2af8:	00a65f03          	lhu	t5,10(a2)
    2afc:	00ff0f33          	add	t5,t5,a5
    2b00:	01e4d463          	bge	s1,t5,2b08 <software_render+0x1a8>
    2b04:	00048f13          	mv	t5,s1
    2b08:	03280833          	mul	a6,a6,s2
    2b0c:	0012fd93          	andi	s11,t0,1
    2b10:	41f98bb3          	sub	s7,s3,t6
    2b14:	0022f293          	andi	t0,t0,2
    2b18:	01ea4a63          	blt	s4,t5,2b2c <software_render+0x1cc>
    2b1c:	00140413          	addi	s0,s0,1
    2b20:	f01ff06f          	j	2a20 <software_render+0xc0>
    2b24:	00f64f83          	lbu	t6,15(a2)
    2b28:	f91ff06f          	j	2ab8 <software_render+0x158>
    2b2c:	00259303          	lh	t1,2(a1)
    2b30:	00052c03          	lw	s8,0(a0)
    2b34:	00062783          	lw	a5,0(a2)
    2b38:	406a0333          	sub	t1,s4,t1
    2b3c:	03a30333          	mul	t1,t1,s10
    2b40:	01880c33          	add	s8,a6,s8
    2b44:	000a8393          	mv	t2,s5
    2b48:	00f30333          	add	t1,t1,a5
    2b4c:	0113c863          	blt	t2,a7,2b5c <software_render+0x1fc>
    2b50:	001a0a13          	addi	s4,s4,1
    2b54:	01280833          	add	a6,a6,s2
    2b58:	fc1ff06f          	j	2b18 <software_render+0x1b8>
    2b5c:	00059783          	lh	a5,0(a1)
    2b60:	40f387b3          	sub	a5,t2,a5
    2b64:	00179793          	slli	a5,a5,0x1
    2b68:	00f307b3          	add	a5,t1,a5
    2b6c:	0007d783          	lhu	a5,0(a5)
    2b70:	000d8663          	beqz	s11,2b7c <software_render+0x21c>
    2b74:	00c65703          	lhu	a4,12(a2)
    2b78:	08f70a63          	beq	a4,a5,2c0c <software_render+0x2ac>
    2b7c:	00139b13          	slli	s6,t2,0x1
    2b80:	018b0b33          	add	s6,s6,s8
    2b84:	08028263          	beqz	t0,2c08 <software_render+0x2a8>
    2b88:	000b5e03          	lhu	t3,0(s6)
    2b8c:	0057d713          	srli	a4,a5,0x5
    2b90:	03f77713          	andi	a4,a4,63
    2b94:	005e5693          	srli	a3,t3,0x5
    2b98:	03f6f693          	andi	a3,a3,63
    2b9c:	037686b3          	mul	a3,a3,s7
    2ba0:	00be5c93          	srli	s9,t3,0xb
    2ba4:	01fe7e13          	andi	t3,t3,31
    2ba8:	03f70733          	mul	a4,a4,t6
    2bac:	00d70733          	add	a4,a4,a3
    2bb0:	00b7d693          	srli	a3,a5,0xb
    2bb4:	03f686b3          	mul	a3,a3,t6
    2bb8:	01f7f793          	andi	a5,a5,31
    2bbc:	07f70713          	addi	a4,a4,127
    2bc0:	037c8cb3          	mul	s9,s9,s7
    2bc4:	03f787b3          	mul	a5,a5,t6
    2bc8:	019686b3          	add	a3,a3,s9
    2bcc:	07f68693          	addi	a3,a3,127
    2bd0:	037e0e33          	mul	t3,t3,s7
    2bd4:	01c787b3          	add	a5,a5,t3
    2bd8:	0336d6b3          	divu	a3,a3,s3
    2bdc:	07f78793          	addi	a5,a5,127
    2be0:	0337d7b3          	divu	a5,a5,s3
    2be4:	00b69693          	slli	a3,a3,0xb
    2be8:	03375733          	divu	a4,a4,s3
    2bec:	00f6e6b3          	or	a3,a3,a5
    2bf0:	01069693          	slli	a3,a3,0x10
    2bf4:	0106d693          	srli	a3,a3,0x10
    2bf8:	00571713          	slli	a4,a4,0x5
    2bfc:	01071713          	slli	a4,a4,0x10
    2c00:	01075713          	srli	a4,a4,0x10
    2c04:	00e6e7b3          	or	a5,a3,a4
    2c08:	00fb1023          	sh	a5,0(s6)
    2c0c:	00138393          	addi	t2,t2,1
    2c10:	f3dff06f          	j	2b4c <software_render+0x1ec>

00002c14 <text>:
    2c14:	fe010113          	addi	sp,sp,-32
    2c18:	00004fb7          	lui	t6,0x4
    2c1c:	000042b7          	lui	t0,0x4
    2c20:	00912c23          	sw	s1,24(sp)
    2c24:	01212a23          	sw	s2,20(sp)
    2c28:	01312823          	sw	s3,16(sp)
    2c2c:	00812e23          	sw	s0,28(sp)
    2c30:	01412623          	sw	s4,12(sp)
    2c34:	01512423          	sw	s5,8(sp)
    2c38:	01612223          	sw	s6,4(sp)
    2c3c:	01712023          	sw	s7,0(sp)
    2c40:	00271493          	slli	s1,a4,0x2
    2c44:	af4f8f93          	addi	t6,t6,-1292 # 3af4 <alphabet.1>
    2c48:	ac428293          	addi	t0,t0,-1340 # 3ac4 <shapes.0>
    2c4c:	00300913          	li	s2,3
    2c50:	fff00993          	li	s3,-1
    2c54:	0006c883          	lbu	a7,0(a3)
    2c58:	0e089263          	bnez	a7,2d3c <text+0x128>
    2c5c:	01c12403          	lw	s0,28(sp)
    2c60:	01812483          	lw	s1,24(sp)
    2c64:	01412903          	lw	s2,20(sp)
    2c68:	01012983          	lw	s3,16(sp)
    2c6c:	00c12a03          	lw	s4,12(sp)
    2c70:	00812a83          	lw	s5,8(sp)
    2c74:	00412b03          	lw	s6,4(sp)
    2c78:	00012b83          	lw	s7,0(sp)
    2c7c:	02010113          	addi	sp,sp,32
    2c80:	00008067          	ret
    2c84:	0a689063          	bne	a7,t1,2d24 <text+0x110>
    2c88:	00181813          	slli	a6,a6,0x1
    2c8c:	01028833          	add	a6,t0,a6
    2c90:	00085a03          	lhu	s4,0(a6)
    2c94:	00060f13          	mv	t5,a2
    2c98:	00e00e93          	li	t4,14
    2c9c:	00058393          	mv	t2,a1
    2ca0:	00000e13          	li	t3,0
    2ca4:	41ce8833          	sub	a6,t4,t3
    2ca8:	010a5833          	srl	a6,s4,a6
    2cac:	00187813          	andi	a6,a6,1
    2cb0:	00e38ab3          	add	s5,t2,a4
    2cb4:	04080663          	beqz	a6,2d00 <text+0xec>
    2cb8:	00452b03          	lw	s6,4(a0)
    2cbc:	000f0893          	mv	a7,t5
    2cc0:	01e70bb3          	add	s7,a4,t5
    2cc4:	00038813          	mv	a6,t2
    2cc8:	03687463          	bgeu	a6,s6,2cf0 <text+0xdc>
    2ccc:	00852303          	lw	t1,8(a0)
    2cd0:	0268f063          	bgeu	a7,t1,2cf0 <text+0xdc>
    2cd4:	00c52403          	lw	s0,12(a0)
    2cd8:	00181313          	slli	t1,a6,0x1
    2cdc:	02888433          	mul	s0,a7,s0
    2ce0:	00830333          	add	t1,t1,s0
    2ce4:	00052403          	lw	s0,0(a0)
    2ce8:	00830333          	add	t1,t1,s0
    2cec:	00f31023          	sh	a5,0(t1) # 10000000 <__freertos_irq_stack_top+0xfff9e80>
    2cf0:	00180813          	addi	a6,a6,1
    2cf4:	fd581ae3          	bne	a6,s5,2cc8 <text+0xb4>
    2cf8:	00188893          	addi	a7,a7,1
    2cfc:	fd7894e3          	bne	a7,s7,2cc4 <text+0xb0>
    2d00:	001e0e13          	addi	t3,t3,1
    2d04:	000a8393          	mv	t2,s5
    2d08:	f92e1ee3          	bne	t3,s2,2ca4 <text+0x90>
    2d0c:	ffde8e93          	addi	t4,t4,-3
    2d10:	00ef0f33          	add	t5,t5,a4
    2d14:	f93e94e3          	bne	t4,s3,2c9c <text+0x88>
    2d18:	00168693          	addi	a3,a3,1
    2d1c:	009585b3          	add	a1,a1,s1
    2d20:	f35ff06f          	j	2c54 <text+0x40>
    2d24:	00180813          	addi	a6,a6,1
    2d28:	01f80333          	add	t1,a6,t6
    2d2c:	00034303          	lbu	t1,0(t1)
    2d30:	f4031ae3          	bnez	t1,2c84 <text+0x70>
    2d34:	00000a13          	li	s4,0
    2d38:	f5dff06f          	j	2c94 <text+0x80>
    2d3c:	00000813          	li	a6,0
    2d40:	fe9ff06f          	j	2d28 <text+0x114>

00002d44 <number>:
    2d44:	00068793          	mv	a5,a3
    2d48:	00a00693          	li	a3,10
    2d4c:	02d7d6b3          	divu	a3,a5,a3
    2d50:	fd010113          	addi	sp,sp,-48
    2d54:	00410313          	addi	t1,sp,4
    2d58:	02112623          	sw	ra,44(sp)
    2d5c:	00000813          	li	a6,0
    2d60:	00030f13          	mv	t5,t1
    2d64:	00a00e93          	li	t4,10
    2d68:	00900f93          	li	t6,9
    2d6c:	00080893          	mv	a7,a6
    2d70:	00130313          	addi	t1,t1,1
    2d74:	00180813          	addi	a6,a6,1
    2d78:	03d6fe33          	remu	t3,a3,t4
    2d7c:	030e0e13          	addi	t3,t3,48
    2d80:	ffc30fa3          	sb	t3,-1(t1)
    2d84:	00068e13          	mv	t3,a3
    2d88:	03d6d6b3          	divu	a3,a3,t4
    2d8c:	ffcfe0e3          	bltu	t6,t3,2d6c <number+0x28>
    2d90:	01010e13          	addi	t3,sp,16
    2d94:	00080313          	mv	t1,a6
    2d98:	000e0693          	mv	a3,t3
    2d9c:	fff30313          	addi	t1,t1,-1
    2da0:	006f0eb3          	add	t4,t5,t1
    2da4:	000ece83          	lbu	t4,0(t4)
    2da8:	001e0e13          	addi	t3,t3,1
    2dac:	ffde0fa3          	sb	t4,-1(t3)
    2db0:	fe0316e3          	bnez	t1,2d9c <number+0x58>
    2db4:	02080813          	addi	a6,a6,32
    2db8:	00280833          	add	a6,a6,sp
    2dbc:	02e00313          	li	t1,46
    2dc0:	fe680823          	sb	t1,-16(a6)
    2dc4:	02088813          	addi	a6,a7,32
    2dc8:	00a00893          	li	a7,10
    2dcc:	00280833          	add	a6,a6,sp
    2dd0:	fe0809a3          	sb	zero,-13(a6)
    2dd4:	0317f7b3          	remu	a5,a5,a7
    2dd8:	03078793          	addi	a5,a5,48
    2ddc:	fef80923          	sb	a5,-14(a6)
    2de0:	000107b7          	lui	a5,0x10
    2de4:	fff78793          	addi	a5,a5,-1 # ffff <__freertos_irq_stack_top+0x9e7f>
    2de8:	e2dff0ef          	jal	ra,2c14 <text>
    2dec:	02c12083          	lw	ra,44(sp)
    2df0:	03010113          	addi	sp,sp,48
    2df4:	00008067          	ret

00002df8 <benchmark_screen>:
    2df8:	fc010113          	addi	sp,sp,-64
    2dfc:	03312623          	sw	s3,44(sp)
    2e00:	00452983          	lw	s3,4(a0)
    2e04:	02812c23          	sw	s0,56(sp)
    2e08:	03212823          	sw	s2,48(sp)
    2e0c:	01712e23          	sw	s7,28(sp)
    2e10:	01812c23          	sw	s8,24(sp)
    2e14:	02112e23          	sw	ra,60(sp)
    2e18:	02912a23          	sw	s1,52(sp)
    2e1c:	03412423          	sw	s4,40(sp)
    2e20:	03512223          	sw	s5,36(sp)
    2e24:	03612023          	sw	s6,32(sp)
    2e28:	01912a23          	sw	s9,20(sp)
    2e2c:	01a12823          	sw	s10,16(sp)
    2e30:	09f00793          	li	a5,159
    2e34:	00050413          	mv	s0,a0
    2e38:	00058c13          	mv	s8,a1
    2e3c:	00060b93          	mv	s7,a2
    2e40:	00100913          	li	s2,1
    2e44:	0137f663          	bgeu	a5,s3,2e50 <benchmark_screen+0x58>
    2e48:	0a000913          	li	s2,160
    2e4c:	0329d933          	divu	s2,s3,s2
    2e50:	00c00a13          	li	s4,12
    2e54:	00842483          	lw	s1,8(s0)
    2e58:	0049da93          	srli	s5,s3,0x4
    2e5c:	00010b37          	lui	s6,0x10
    2e60:	0034d493          	srli	s1,s1,0x3
    2e64:	000046b7          	lui	a3,0x4
    2e68:	fe0b0793          	addi	a5,s6,-32 # ffe0 <__freertos_irq_stack_top+0x9e60>
    2e6c:	00090713          	mv	a4,s2
    2e70:	00048613          	mv	a2,s1
    2e74:	000a8593          	mv	a1,s5
    2e78:	00040513          	mv	a0,s0
    2e7c:	aa068693          	addi	a3,a3,-1376 # 3aa0 <_data+0xb8>
    2e80:	d95ff0ef          	jal	ra,2c14 <text>
    2e84:	0019d993          	srli	s3,s3,0x1
    2e88:	000046b7          	lui	a3,0x4
    2e8c:	00090713          	mv	a4,s2
    2e90:	00048613          	mv	a2,s1
    2e94:	00098593          	mv	a1,s3
    2e98:	00040513          	mv	a0,s0
    2e9c:	7ff00793          	li	a5,2047
    2ea0:	aa468693          	addi	a3,a3,-1372 # 3aa4 <_data+0xbc>
    2ea4:	00195c93          	srli	s9,s2,0x1
    2ea8:	d6dff0ef          	jal	ra,2c14 <text>
    2eac:	001c8c93          	addi	s9,s9,1
    2eb0:	00004d37          	lui	s10,0x4
    2eb4:	fffb0793          	addi	a5,s6,-1
    2eb8:	000c8713          	mv	a4,s9
    2ebc:	aacd0693          	addi	a3,s10,-1364 # 3aac <_data+0xc4>
    2ec0:	000a8593          	mv	a1,s5
    2ec4:	00040513          	mv	a0,s0
    2ec8:	03490a33          	mul	s4,s2,s4
    2ecc:	009a04b3          	add	s1,s4,s1
    2ed0:	00048613          	mv	a2,s1
    2ed4:	d41ff0ef          	jal	ra,2c14 <text>
    2ed8:	fffb0793          	addi	a5,s6,-1
    2edc:	000c8713          	mv	a4,s9
    2ee0:	aacd0693          	addi	a3,s10,-1364
    2ee4:	00048613          	mv	a2,s1
    2ee8:	00098593          	mv	a1,s3
    2eec:	00040513          	mv	a0,s0
    2ef0:	d25ff0ef          	jal	ra,2c14 <text>
    2ef4:	00391d13          	slli	s10,s2,0x3
    2ef8:	000c2683          	lw	a3,0(s8)
    2efc:	009d04b3          	add	s1,s10,s1
    2f00:	00090713          	mv	a4,s2
    2f04:	00048613          	mv	a2,s1
    2f08:	000a8593          	mv	a1,s5
    2f0c:	00040513          	mv	a0,s0
    2f10:	e35ff0ef          	jal	ra,2d44 <number>
    2f14:	004c2683          	lw	a3,4(s8)
    2f18:	00090713          	mv	a4,s2
    2f1c:	00048613          	mv	a2,s1
    2f20:	00098593          	mv	a1,s3
    2f24:	00040513          	mv	a0,s0
    2f28:	e1dff0ef          	jal	ra,2d44 <number>
    2f2c:	009a04b3          	add	s1,s4,s1
    2f30:	00004a37          	lui	s4,0x4
    2f34:	fffb0793          	addi	a5,s6,-1
    2f38:	000c8713          	mv	a4,s9
    2f3c:	ab8a0693          	addi	a3,s4,-1352 # 3ab8 <_data+0xd0>
    2f40:	00048613          	mv	a2,s1
    2f44:	000a8593          	mv	a1,s5
    2f48:	00040513          	mv	a0,s0
    2f4c:	cc9ff0ef          	jal	ra,2c14 <text>
    2f50:	fffb0793          	addi	a5,s6,-1
    2f54:	000c8713          	mv	a4,s9
    2f58:	ab8a0693          	addi	a3,s4,-1352
    2f5c:	00048613          	mv	a2,s1
    2f60:	00098593          	mv	a1,s3
    2f64:	00040513          	mv	a0,s0
    2f68:	cadff0ef          	jal	ra,2c14 <text>
    2f6c:	000ba683          	lw	a3,0(s7)
    2f70:	009d0633          	add	a2,s10,s1
    2f74:	00090713          	mv	a4,s2
    2f78:	000a8593          	mv	a1,s5
    2f7c:	00040513          	mv	a0,s0
    2f80:	00c12623          	sw	a2,12(sp)
    2f84:	dc1ff0ef          	jal	ra,2d44 <number>
    2f88:	00040513          	mv	a0,s0
    2f8c:	03812403          	lw	s0,56(sp)
    2f90:	004ba683          	lw	a3,4(s7)
    2f94:	00c12603          	lw	a2,12(sp)
    2f98:	03c12083          	lw	ra,60(sp)
    2f9c:	03412483          	lw	s1,52(sp)
    2fa0:	02812a03          	lw	s4,40(sp)
    2fa4:	02412a83          	lw	s5,36(sp)
    2fa8:	02012b03          	lw	s6,32(sp)
    2fac:	01c12b83          	lw	s7,28(sp)
    2fb0:	01812c03          	lw	s8,24(sp)
    2fb4:	01412c83          	lw	s9,20(sp)
    2fb8:	01012d03          	lw	s10,16(sp)
    2fbc:	00090713          	mv	a4,s2
    2fc0:	00098593          	mv	a1,s3
    2fc4:	03012903          	lw	s2,48(sp)
    2fc8:	02c12983          	lw	s3,44(sp)
    2fcc:	04010113          	addi	sp,sp,64
    2fd0:	d75ff06f          	j	2d44 <number>

00002fd4 <game_assets_init>:
    2fd4:	f9010113          	addi	sp,sp,-112
    2fd8:	06812623          	sw	s0,108(sp)
    2fdc:	06912423          	sw	s1,104(sp)
    2fe0:	07212223          	sw	s2,100(sp)
    2fe4:	07312023          	sw	s3,96(sp)
    2fe8:	05412e23          	sw	s4,92(sp)
    2fec:	05512c23          	sw	s5,88(sp)
    2ff0:	05612a23          	sw	s6,84(sp)
    2ff4:	05712823          	sw	s7,80(sp)
    2ff8:	05812623          	sw	s8,76(sp)
    2ffc:	05912423          	sw	s9,72(sp)
    3000:	05a12223          	sw	s10,68(sp)
    3004:	05b12023          	sw	s11,64(sp)
    3008:	00b12a23          	sw	a1,20(sp)
    300c:	02d12023          	sw	a3,32(sp)
    3010:	4c050e63          	beqz	a0,34ec <game_assets_init+0x518>
    3014:	00050793          	mv	a5,a0
    3018:	ffe00513          	li	a0,-2
    301c:	4c058a63          	beqz	a1,34f0 <game_assets_init+0x51c>
    3020:	00100693          	li	a3,1
    3024:	00d70663          	beq	a4,a3,3030 <game_assets_init+0x5c>
    3028:	00400693          	li	a3,4
    302c:	4cd71263          	bne	a4,a3,34f0 <game_assets_init+0x51c>
    3030:	07f67693          	andi	a3,a2,127
    3034:	ffe00513          	li	a0,-2
    3038:	4a069c63          	bnez	a3,34f0 <game_assets_init+0x51c>
    303c:	00078593          	mv	a1,a5
    3040:	000047b7          	lui	a5,0x4
    3044:	be878793          	addi	a5,a5,-1048 # 3be8 <digits>
    3048:	02f12623          	sw	a5,44(sp)
    304c:	000047b7          	lui	a5,0x4
    3050:	bc478793          	addi	a5,a5,-1084 # 3bc4 <labels.2>
    3054:	02f12823          	sw	a5,48(sp)
    3058:	000047b7          	lui	a5,0x4
    305c:	9c978793          	addi	a5,a5,-1591 # 39c9 <__udivdi3+0x499>
    3060:	02f12a23          	sw	a5,52(sp)
    3064:	000047b7          	lui	a5,0x4
    3068:	00010f37          	lui	t5,0x10
    306c:	b0c78793          	addi	a5,a5,-1268 # 3b0c <font.1>
    3070:	00175a13          	srli	s4,a4,0x1
    3074:	81818413          	addi	s0,gp,-2024 # 3d08 <colors.0>
    3078:	00000513          	li	a0,0
    307c:	ff700293          	li	t0,-9
    3080:	02000893          	li	a7,32
    3084:	81ff0813          	addi	a6,t5,-2017 # f81f <__freertos_irq_stack_top+0x969f>
    3088:	02f12e23          	sw	a5,60(sp)
    308c:	01500793          	li	a5,21
    3090:	00088e13          	mv	t3,a7
    3094:	00d7f663          	bgeu	a5,a3,30a0 <game_assets_init+0xcc>
    3098:	01000e13          	li	t3,16
    309c:	04000893          	li	a7,64
    30a0:	0000d7b7          	lui	a5,0xd
    30a4:	ffb78793          	addi	a5,a5,-5 # cffb <__freertos_irq_stack_top+0x6e7b>
    30a8:	02f12c23          	sw	a5,56(sp)
    30ac:	0600006f          	j	310c <game_assets_init+0x138>
    30b0:	01400793          	li	a5,20
    30b4:	02f68e63          	beq	a3,a5,30f0 <game_assets_init+0x11c>
    30b8:	00100793          	li	a5,1
    30bc:	04f68263          	beq	a3,a5,3100 <game_assets_init+0x12c>
    30c0:	00600793          	li	a5,6
    30c4:	16f68263          	beq	a3,a5,3228 <game_assets_init+0x254>
    30c8:	01012783          	lw	a5,16(sp)
    30cc:	ff878293          	addi	t0,a5,-8
    30d0:	00900793          	li	a5,9
    30d4:	1657f263          	bgeu	a5,t0,3238 <game_assets_init+0x264>
    30d8:	01500793          	li	a5,21
    30dc:	01000893          	li	a7,16
    30e0:	faf696e3          	bne	a3,a5,308c <game_assets_init+0xb8>
    30e4:	2d000e13          	li	t3,720
    30e8:	00400893          	li	a7,4
    30ec:	0200006f          	j	310c <game_assets_init+0x138>
    30f0:	00b00293          	li	t0,11
    30f4:	02000e13          	li	t3,32
    30f8:	02000893          	li	a7,32
    30fc:	0100006f          	j	310c <game_assets_init+0x138>
    3100:	ff800293          	li	t0,-8
    3104:	04000e13          	li	t3,64
    3108:	04000893          	li	a7,64
    310c:	02e8d8b3          	divu	a7,a7,a4
    3110:	02012303          	lw	t1,32(sp)
    3114:	00050e93          	mv	t4,a0
    3118:	00d12823          	sw	a3,16(sp)
    311c:	02ee5e33          	divu	t3,t3,a4
    3120:	00189393          	slli	t2,a7,0x1
    3124:	00f38393          	addi	t2,t2,15
    3128:	ff03f393          	andi	t2,t2,-16
    312c:	027e07b3          	mul	a5,t3,t2
    3130:	07f78793          	addi	a5,a5,127
    3134:	f807f793          	andi	a5,a5,-128
    3138:	00a78533          	add	a0,a5,a0
    313c:	3ea36663          	bltu	t1,a0,3528 <game_assets_init+0x554>
    3140:	01d60333          	add	t1,a2,t4
    3144:	00f304b3          	add	s1,t1,a5
    3148:	00c33933          	sltu	s2,t1,a2
    314c:	0064bfb3          	sltu	t6,s1,t1
    3150:	012f8fb3          	add	t6,t6,s2
    3154:	3c0f9a63          	bnez	t6,3528 <game_assets_init+0x554>
    3158:	10000fb7          	lui	t6,0x10000
    315c:	3c9fe663          	bltu	t6,s1,3528 <game_assets_init+0x554>
    3160:	0065a023          	sw	t1,0(a1)
    3164:	81f00313          	li	t1,-2017
    3168:	00659623          	sh	t1,12(a1)
    316c:	00100313          	li	t1,1
    3170:	00658723          	sb	t1,14(a1)
    3174:	0065a823          	sw	t1,16(a1)
    3178:	01412303          	lw	t1,20(sp)
    317c:	fff00f93          	li	t6,-1
    3180:	0075a223          	sw	t2,4(a1)
    3184:	01d30333          	add	t1,t1,t4
    3188:	00612623          	sw	t1,12(sp)
    318c:	01159423          	sh	a7,8(a1)
    3190:	01c59523          	sh	t3,10(a1)
    3194:	01f587a3          	sb	t6,15(a1)
    3198:	0005aa23          	sw	zero,20(a1)
    319c:	0005ac23          	sw	zero,24(a1)
    31a0:	0005ae23          	sw	zero,28(a1)
    31a4:	00000313          	li	t1,0
    31a8:	08f31e63          	bne	t1,a5,3244 <game_assets_init+0x270>
    31ac:	02c12303          	lw	t1,44(sp)
    31b0:	00129793          	slli	a5,t0,0x1
    31b4:	00000b13          	li	s6,0
    31b8:	00f307b3          	add	a5,t1,a5
    31bc:	02f12223          	sw	a5,36(sp)
    31c0:	00900313          	li	t1,9
    31c4:	fea68793          	addi	a5,a3,-22
    31c8:	026787b3          	mul	a5,a5,t1
    31cc:	03012303          	lw	t1,48(sp)
    31d0:	000a0f93          	mv	t6,s4
    31d4:	00000c13          	li	s8,0
    31d8:	00f307b3          	add	a5,t1,a5
    31dc:	02f12423          	sw	a5,40(sp)
    31e0:	2fcc0463          	beq	s8,t3,34c8 <game_assets_init+0x4f4>
    31e4:	002fdb93          	srli	s7,t6,0x2
    31e8:	00300793          	li	a5,3
    31ec:	02fb87b3          	mul	a5,s7,a5
    31f0:	00e00313          	li	t1,14
    31f4:	01000493          	li	s1,16
    31f8:	414484b3          	sub	s1,s1,s4
    31fc:	00000a93          	li	s5,0
    3200:	01500c93          	li	s9,21
    3204:	00600913          	li	s2,6
    3208:	40f307b3          	sub	a5,t1,a5
    320c:	00f12e23          	sw	a5,28(sp)
    3210:	001fd793          	srli	a5,t6,0x1
    3214:	00f12c23          	sw	a5,24(sp)
    3218:	00c12783          	lw	a5,12(sp)
    321c:	000a0313          	mv	t1,s4
    3220:	016789b3          	add	s3,a5,s6
    3224:	0d00006f          	j	32f4 <game_assets_init+0x320>
    3228:	ffd00293          	li	t0,-3
    322c:	01800e13          	li	t3,24
    3230:	00800893          	li	a7,8
    3234:	ed9ff06f          	j	310c <game_assets_init+0x138>
    3238:	01400e13          	li	t3,20
    323c:	00c00893          	li	a7,12
    3240:	ecdff06f          	j	310c <game_assets_init+0x138>
    3244:	00c12e83          	lw	t4,12(sp)
    3248:	006e8eb3          	add	t4,t4,t1
    324c:	000e8023          	sb	zero,0(t4)
    3250:	00130313          	addi	t1,t1,1
    3254:	f55ff06f          	j	31a8 <game_assets_init+0x1d4>
    3258:	0adcf863          	bgeu	s9,a3,3308 <game_assets_init+0x334>
    325c:	02f00e93          	li	t4,47
    3260:	00080793          	mv	a5,a6
    3264:	066eea63          	bltu	t4,t1,32d8 <game_assets_init+0x304>
    3268:	032357b3          	divu	a5,t1,s2
    326c:	02812e83          	lw	t4,40(sp)
    3270:	00fe87b3          	add	a5,t4,a5
    3274:	0007ce83          	lbu	t4,0(a5)
    3278:	00080793          	mv	a5,a6
    327c:	040e8e63          	beqz	t4,32d8 <game_assets_init+0x304>
    3280:	00d00d13          	li	s10,13
    3284:	05fd6a63          	bltu	s10,t6,32d8 <game_assets_init+0x304>
    3288:	03237d33          	remu	s10,t1,s2
    328c:	00500d93          	li	s11,5
    3290:	05bd0463          	beq	s10,s11,32d8 <game_assets_init+0x304>
    3294:	00700793          	li	a5,7
    3298:	fbfe8e93          	addi	t4,t4,-65
    329c:	02fe8eb3          	mul	t4,t4,a5
    32a0:	03c12783          	lw	a5,60(sp)
    32a4:	01d78eb3          	add	t4,a5,t4
    32a8:	01812783          	lw	a5,24(sp)
    32ac:	00fe8eb3          	add	t4,t4,a5
    32b0:	000ece83          	lbu	t4,0(t4)
    32b4:	01000793          	li	a5,16
    32b8:	01a7d7b3          	srl	a5,a5,s10
    32bc:	00fefeb3          	and	t4,t4,a5
    32c0:	00080793          	mv	a5,a6
    32c4:	000e8a63          	beqz	t4,32d8 <game_assets_init+0x304>
    32c8:	01600e93          	li	t4,22
    32cc:	d20f0793          	addi	a5,t5,-736
    32d0:	01d69463          	bne	a3,t4,32d8 <game_assets_init+0x304>
    32d4:	7e000793          	li	a5,2016
    32d8:	00f98023          	sb	a5,0(s3)
    32dc:	0087d793          	srli	a5,a5,0x8
    32e0:	00f980a3          	sb	a5,1(s3)
    32e4:	001a8a93          	addi	s5,s5,1
    32e8:	00298993          	addi	s3,s3,2
    32ec:	00e30333          	add	t1,t1,a4
    32f0:	40e484b3          	sub	s1,s1,a4
    32f4:	f71a92e3          	bne	s5,a7,3258 <game_assets_init+0x284>
    32f8:	001c0c13          	addi	s8,s8,1
    32fc:	00ef8fb3          	add	t6,t6,a4
    3300:	007b0b33          	add	s6,s6,t2
    3304:	eddff06f          	j	31e0 <game_assets_init+0x20c>
    3308:	03412783          	lw	a5,52(sp)
    330c:	fd9686e3          	beq	a3,s9,32d8 <game_assets_init+0x304>
    3310:	00900793          	li	a5,9
    3314:	0257e863          	bltu	a5,t0,3344 <game_assets_init+0x370>
    3318:	02412783          	lw	a5,36(sp)
    331c:	01c12d03          	lw	s10,28(sp)
    3320:	0007de83          	lhu	t4,0(a5)
    3324:	00235793          	srli	a5,t1,0x2
    3328:	40fd07b3          	sub	a5,s10,a5
    332c:	40fedeb3          	sra	t4,t4,a5
    3330:	001efe93          	andi	t4,t4,1
    3334:	00080793          	mv	a5,a6
    3338:	fa0e80e3          	beqz	t4,32d8 <game_assets_init+0x304>
    333c:	03812783          	lw	a5,56(sp)
    3340:	f99ff06f          	j	32d8 <game_assets_init+0x304>
    3344:	0f268063          	beq	a3,s2,3424 <game_assets_init+0x450>
    3348:	04d96263          	bltu	s2,a3,338c <game_assets_init+0x3b8>
    334c:	0e068a63          	beqz	a3,3440 <game_assets_init+0x46c>
    3350:	00100793          	li	a5,1
    3354:	12f68463          	beq	a3,a5,347c <game_assets_init+0x4a8>
    3358:	ff830e93          	addi	t4,t1,-8
    335c:	ff8f8793          	addi	a5,t6,-8 # ffffff8 <__freertos_irq_stack_top+0xfff9e78>
    3360:	02f787b3          	mul	a5,a5,a5
    3364:	03100d13          	li	s10,49
    3368:	03de8eb3          	mul	t4,t4,t4
    336c:	00fe8eb3          	add	t4,t4,a5
    3370:	00080793          	mv	a5,a6
    3374:	f7dd42e3          	blt	s10,t4,32d8 <game_assets_init+0x304>
    3378:	00800d13          	li	s10,8
    337c:	ffff0793          	addi	a5,t5,-1
    3380:	f5dd5ce3          	bge	s10,t4,32d8 <game_assets_init+0x304>
    3384:	ffc45783          	lhu	a5,-4(s0)
    3388:	f51ff06f          	j	32d8 <game_assets_init+0x304>
    338c:	01300793          	li	a5,19
    3390:	04f68a63          	beq	a3,a5,33e4 <game_assets_init+0x410>
    3394:	01400793          	li	a5,20
    3398:	06f68463          	beq	a3,a5,3400 <game_assets_init+0x42c>
    339c:	ff830e93          	addi	t4,t1,-8
    33a0:	ff8f8793          	addi	a5,t6,-8
    33a4:	02f78db3          	mul	s11,a5,a5
    33a8:	03de8d33          	mul	s10,t4,t4
    33ac:	01bd0d33          	add	s10,s10,s11
    33b0:	00700d93          	li	s11,7
    33b4:	11b69063          	bne	a3,s11,34b4 <game_assets_init+0x4e0>
    33b8:	41fedd13          	srai	s10,t4,0x1f
    33bc:	01dd4eb3          	xor	t4,s10,t4
    33c0:	41ae8eb3          	sub	t4,t4,s10
    33c4:	41f7dd13          	srai	s10,a5,0x1f
    33c8:	00fd47b3          	xor	a5,s10,a5
    33cc:	41a787b3          	sub	a5,a5,s10
    33d0:	00fe8eb3          	add	t4,t4,a5
    33d4:	00080793          	mv	a5,a6
    33d8:	f1d6c0e3          	blt	a3,t4,32d8 <game_assets_init+0x304>
    33dc:	67f00793          	li	a5,1663
    33e0:	ef9ff06f          	j	32d8 <game_assets_init+0x304>
    33e4:	ff430e93          	addi	t4,t1,-12
    33e8:	00700d13          	li	s10,7
    33ec:	00080793          	mv	a5,a6
    33f0:	efdd74e3          	bgeu	s10,t4,32d8 <game_assets_init+0x304>
    33f4:	000107b7          	lui	a5,0x10
    33f8:	fc078793          	addi	a5,a5,-64 # ffc0 <__freertos_irq_stack_top+0x9e40>
    33fc:	eddff06f          	j	32d8 <game_assets_init+0x304>
    3400:	00235e93          	srli	t4,t1,0x2
    3404:	800f0793          	addi	a5,t5,-2048
    3408:	eddb88e3          	beq	s7,t4,32d8 <game_assets_init+0x304>
    340c:	01db8eb3          	add	t4,s7,t4
    3410:	00700d13          	li	s10,7
    3414:	00080793          	mv	a5,a6
    3418:	edae90e3          	bne	t4,s10,32d8 <game_assets_init+0x304>
    341c:	800f0793          	addi	a5,t5,-2048
    3420:	eb9ff06f          	j	32d8 <game_assets_init+0x304>
    3424:	ffe30e93          	addi	t4,t1,-2
    3428:	00300d13          	li	s10,3
    342c:	00080793          	mv	a5,a6
    3430:	ebdd64e3          	bltu	s10,t4,32d8 <game_assets_init+0x304>
    3434:	000087b7          	lui	a5,0x8
    3438:	fff78793          	addi	a5,a5,-1 # 7fff <__freertos_irq_stack_top+0x1e7f>
    343c:	e9dff06f          	j	32d8 <game_assets_init+0x304>
    3440:	ff030d13          	addi	s10,t1,-16
    3444:	000d5463          	bgez	s10,344c <game_assets_init+0x478>
    3448:	00048d13          	mv	s10,s1
    344c:	ffcf8e93          	addi	t4,t6,-4
    3450:	01800d93          	li	s11,24
    3454:	00080793          	mv	a5,a6
    3458:	e9dde0e3          	bltu	s11,t4,32d8 <game_assets_init+0x304>
    345c:	001ede93          	srli	t4,t4,0x1
    3460:	001e8e93          	addi	t4,t4,1
    3464:	e7aeeae3          	bltu	t4,s10,32d8 <game_assets_init+0x304>
    3468:	00200e93          	li	t4,2
    346c:	67f00793          	li	a5,1663
    3470:	e7aec4e3          	blt	t4,s10,32d8 <game_assets_init+0x304>
    3474:	ffff0793          	addi	a5,t5,-1
    3478:	e61ff06f          	j	32d8 <game_assets_init+0x304>
    347c:	fe030e93          	addi	t4,t1,-32
    3480:	fe0f8793          	addi	a5,t6,-32
    3484:	02f787b3          	mul	a5,a5,a5
    3488:	2a300d13          	li	s10,675
    348c:	03de8eb3          	mul	t4,t4,t4
    3490:	00fe8eb3          	add	t4,t4,a5
    3494:	00080793          	mv	a5,a6
    3498:	e5dd40e3          	blt	s10,t4,32d8 <game_assets_init+0x304>
    349c:	000087b7          	lui	a5,0x8
    34a0:	0ff00d13          	li	s10,255
    34a4:	81f78793          	addi	a5,a5,-2017 # 781f <__freertos_irq_stack_top+0x169f>
    34a8:	e3dd48e3          	blt	s10,t4,32d8 <game_assets_init+0x304>
    34ac:	d00f0793          	addi	a5,t5,-768
    34b0:	e29ff06f          	j	32d8 <game_assets_init+0x304>
    34b4:	03000e93          	li	t4,48
    34b8:	00080793          	mv	a5,a6
    34bc:	e1aecee3          	blt	t4,s10,32d8 <game_assets_init+0x304>
    34c0:	fe0f0793          	addi	a5,t5,-32
    34c4:	e15ff06f          	j	32d8 <game_assets_init+0x304>
    34c8:	00168693          	addi	a3,a3,1
    34cc:	01a00793          	li	a5,26
    34d0:	00240413          	addi	s0,s0,2
    34d4:	02058593          	addi	a1,a1,32
    34d8:	00f68c63          	beq	a3,a5,34f0 <game_assets_init+0x51c>
    34dc:	01300793          	li	a5,19
    34e0:	bcf698e3          	bne	a3,a5,30b0 <game_assets_init+0xdc>
    34e4:	00a00293          	li	t0,10
    34e8:	c0dff06f          	j	30f4 <game_assets_init+0x120>
    34ec:	ffe00513          	li	a0,-2
    34f0:	06c12403          	lw	s0,108(sp)
    34f4:	06812483          	lw	s1,104(sp)
    34f8:	06412903          	lw	s2,100(sp)
    34fc:	06012983          	lw	s3,96(sp)
    3500:	05c12a03          	lw	s4,92(sp)
    3504:	05812a83          	lw	s5,88(sp)
    3508:	05412b03          	lw	s6,84(sp)
    350c:	05012b83          	lw	s7,80(sp)
    3510:	04c12c03          	lw	s8,76(sp)
    3514:	04812c83          	lw	s9,72(sp)
    3518:	04412d03          	lw	s10,68(sp)
    351c:	04012d83          	lw	s11,64(sp)
    3520:	07010113          	addi	sp,sp,112
    3524:	00008067          	ret
    3528:	ffc00513          	li	a0,-4
    352c:	fc5ff06f          	j	34f0 <game_assets_init+0x51c>

00003530 <__udivdi3>:
    3530:	00060813          	mv	a6,a2
    3534:	00050893          	mv	a7,a0
    3538:	00058713          	mv	a4,a1
    353c:	0e069263          	bnez	a3,3620 <__udivdi3+0xf0>
    3540:	14c5f263          	bgeu	a1,a2,3684 <__udivdi3+0x154>
    3544:	000107b7          	lui	a5,0x10
    3548:	20f66263          	bltu	a2,a5,374c <__udivdi3+0x21c>
    354c:	010007b7          	lui	a5,0x1000
    3550:	00f637b3          	sltu	a5,a2,a5
    3554:	40f007b3          	neg	a5,a5
    3558:	ff87f793          	andi	a5,a5,-8
    355c:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xff9e98>
    3560:	00f65333          	srl	t1,a2,a5
    3564:	00000697          	auipc	a3,0x0
    3568:	69868693          	addi	a3,a3,1688 # 3bfc <__clz_tab>
    356c:	006686b3          	add	a3,a3,t1
    3570:	0006c683          	lbu	a3,0(a3)
    3574:	02000313          	li	t1,32
    3578:	00f687b3          	add	a5,a3,a5
    357c:	40f306b3          	sub	a3,t1,a5
    3580:	00f30c63          	beq	t1,a5,3598 <__udivdi3+0x68>
    3584:	00d59733          	sll	a4,a1,a3
    3588:	00f557b3          	srl	a5,a0,a5
    358c:	00d61833          	sll	a6,a2,a3
    3590:	00e7e733          	or	a4,a5,a4
    3594:	00d518b3          	sll	a7,a0,a3
    3598:	01085613          	srli	a2,a6,0x10
    359c:	02c75533          	divu	a0,a4,a2
    35a0:	01081693          	slli	a3,a6,0x10
    35a4:	0106d693          	srli	a3,a3,0x10
    35a8:	0108d793          	srli	a5,a7,0x10
    35ac:	02c77733          	remu	a4,a4,a2
    35b0:	02a685b3          	mul	a1,a3,a0
    35b4:	01071713          	slli	a4,a4,0x10
    35b8:	00e7e7b3          	or	a5,a5,a4
    35bc:	00b7fc63          	bgeu	a5,a1,35d4 <__udivdi3+0xa4>
    35c0:	00f807b3          	add	a5,a6,a5
    35c4:	fff50713          	addi	a4,a0,-1
    35c8:	0107e463          	bltu	a5,a6,35d0 <__udivdi3+0xa0>
    35cc:	40b7e263          	bltu	a5,a1,39d0 <__udivdi3+0x4a0>
    35d0:	00070513          	mv	a0,a4
    35d4:	40b787b3          	sub	a5,a5,a1
    35d8:	02c7d733          	divu	a4,a5,a2
    35dc:	01089893          	slli	a7,a7,0x10
    35e0:	0108d893          	srli	a7,a7,0x10
    35e4:	02c7f7b3          	remu	a5,a5,a2
    35e8:	02e686b3          	mul	a3,a3,a4
    35ec:	01079793          	slli	a5,a5,0x10
    35f0:	00f8e8b3          	or	a7,a7,a5
    35f4:	00d8fe63          	bgeu	a7,a3,3610 <__udivdi3+0xe0>
    35f8:	011808b3          	add	a7,a6,a7
    35fc:	fff70793          	addi	a5,a4,-1
    3600:	0108e663          	bltu	a7,a6,360c <__udivdi3+0xdc>
    3604:	ffe70713          	addi	a4,a4,-2
    3608:	00d8e463          	bltu	a7,a3,3610 <__udivdi3+0xe0>
    360c:	00078713          	mv	a4,a5
    3610:	01051513          	slli	a0,a0,0x10
    3614:	00e56533          	or	a0,a0,a4
    3618:	00000593          	li	a1,0
    361c:	00008067          	ret
    3620:	00d5f863          	bgeu	a1,a3,3630 <__udivdi3+0x100>
    3624:	00000593          	li	a1,0
    3628:	00000513          	li	a0,0
    362c:	00008067          	ret
    3630:	000107b7          	lui	a5,0x10
    3634:	1ef6ea63          	bltu	a3,a5,3828 <__udivdi3+0x2f8>
    3638:	010007b7          	lui	a5,0x1000
    363c:	00f6b7b3          	sltu	a5,a3,a5
    3640:	40f007b3          	neg	a5,a5
    3644:	ff87f793          	andi	a5,a5,-8
    3648:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xff9e98>
    364c:	00f6d833          	srl	a6,a3,a5
    3650:	00000717          	auipc	a4,0x0
    3654:	5ac70713          	addi	a4,a4,1452 # 3bfc <__clz_tab>
    3658:	01070733          	add	a4,a4,a6
    365c:	00074703          	lbu	a4,0(a4)
    3660:	02000893          	li	a7,32
    3664:	00f70733          	add	a4,a4,a5
    3668:	40e88833          	sub	a6,a7,a4
    366c:	1ee89663          	bne	a7,a4,3858 <__udivdi3+0x328>
    3670:	32b6e463          	bltu	a3,a1,3998 <__udivdi3+0x468>
    3674:	00c53533          	sltu	a0,a0,a2
    3678:	00154513          	xori	a0,a0,1
    367c:	00000593          	li	a1,0
    3680:	00008067          	ret
    3684:	0c060c63          	beqz	a2,375c <__udivdi3+0x22c>
    3688:	000107b7          	lui	a5,0x10
    368c:	2ef67c63          	bgeu	a2,a5,3984 <__udivdi3+0x454>
    3690:	10063713          	sltiu	a4,a2,256
    3694:	00174713          	xori	a4,a4,1
    3698:	00371713          	slli	a4,a4,0x3
    369c:	00e656b3          	srl	a3,a2,a4
    36a0:	00000797          	auipc	a5,0x0
    36a4:	55c78793          	addi	a5,a5,1372 # 3bfc <__clz_tab>
    36a8:	00d787b3          	add	a5,a5,a3
    36ac:	0007c783          	lbu	a5,0(a5)
    36b0:	02000693          	li	a3,32
    36b4:	00e787b3          	add	a5,a5,a4
    36b8:	40f68eb3          	sub	t4,a3,a5
    36bc:	0cf69463          	bne	a3,a5,3784 <__udivdi3+0x254>
    36c0:	40c587b3          	sub	a5,a1,a2
    36c4:	01065693          	srli	a3,a2,0x10
    36c8:	01061613          	slli	a2,a2,0x10
    36cc:	01065613          	srli	a2,a2,0x10
    36d0:	00100593          	li	a1,1
    36d4:	02d7d533          	divu	a0,a5,a3
    36d8:	0108d713          	srli	a4,a7,0x10
    36dc:	02d7f7b3          	remu	a5,a5,a3
    36e0:	02c50333          	mul	t1,a0,a2
    36e4:	01079793          	slli	a5,a5,0x10
    36e8:	00f767b3          	or	a5,a4,a5
    36ec:	0067fc63          	bgeu	a5,t1,3704 <__udivdi3+0x1d4>
    36f0:	00f807b3          	add	a5,a6,a5
    36f4:	fff50713          	addi	a4,a0,-1
    36f8:	0107e463          	bltu	a5,a6,3700 <__udivdi3+0x1d0>
    36fc:	2c67e463          	bltu	a5,t1,39c4 <__udivdi3+0x494>
    3700:	00070513          	mv	a0,a4
    3704:	406787b3          	sub	a5,a5,t1
    3708:	02d7d733          	divu	a4,a5,a3
    370c:	01089893          	slli	a7,a7,0x10
    3710:	0108d893          	srli	a7,a7,0x10
    3714:	02d7f7b3          	remu	a5,a5,a3
    3718:	02c70633          	mul	a2,a4,a2
    371c:	01079793          	slli	a5,a5,0x10
    3720:	00f8e8b3          	or	a7,a7,a5
    3724:	00c8fe63          	bgeu	a7,a2,3740 <__udivdi3+0x210>
    3728:	011808b3          	add	a7,a6,a7
    372c:	fff70793          	addi	a5,a4,-1
    3730:	0108e663          	bltu	a7,a6,373c <__udivdi3+0x20c>
    3734:	ffe70713          	addi	a4,a4,-2
    3738:	00c8e463          	bltu	a7,a2,3740 <__udivdi3+0x210>
    373c:	00078713          	mv	a4,a5
    3740:	01051513          	slli	a0,a0,0x10
    3744:	00e56533          	or	a0,a0,a4
    3748:	00008067          	ret
    374c:	10063793          	sltiu	a5,a2,256
    3750:	0017c793          	xori	a5,a5,1
    3754:	00379793          	slli	a5,a5,0x3
    3758:	e09ff06f          	j	3560 <__udivdi3+0x30>
    375c:	00000693          	li	a3,0
    3760:	00000797          	auipc	a5,0x0
    3764:	49c78793          	addi	a5,a5,1180 # 3bfc <__clz_tab>
    3768:	00d787b3          	add	a5,a5,a3
    376c:	0007c783          	lbu	a5,0(a5)
    3770:	00000713          	li	a4,0
    3774:	02000693          	li	a3,32
    3778:	00e787b3          	add	a5,a5,a4
    377c:	40f68eb3          	sub	t4,a3,a5
    3780:	f4f680e3          	beq	a3,a5,36c0 <__udivdi3+0x190>
    3784:	01d61833          	sll	a6,a2,t4
    3788:	00f5d333          	srl	t1,a1,a5
    378c:	01085693          	srli	a3,a6,0x10
    3790:	02d35e33          	divu	t3,t1,a3
    3794:	01081613          	slli	a2,a6,0x10
    3798:	01d595b3          	sll	a1,a1,t4
    379c:	01065613          	srli	a2,a2,0x10
    37a0:	00f557b3          	srl	a5,a0,a5
    37a4:	00b7e7b3          	or	a5,a5,a1
    37a8:	0107d713          	srli	a4,a5,0x10
    37ac:	01d518b3          	sll	a7,a0,t4
    37b0:	02d37333          	remu	t1,t1,a3
    37b4:	03c605b3          	mul	a1,a2,t3
    37b8:	01031313          	slli	t1,t1,0x10
    37bc:	00676733          	or	a4,a4,t1
    37c0:	00b77e63          	bgeu	a4,a1,37dc <__udivdi3+0x2ac>
    37c4:	00e80733          	add	a4,a6,a4
    37c8:	fffe0513          	addi	a0,t3,-1
    37cc:	1f076463          	bltu	a4,a6,39b4 <__udivdi3+0x484>
    37d0:	1eb77263          	bgeu	a4,a1,39b4 <__udivdi3+0x484>
    37d4:	ffee0e13          	addi	t3,t3,-2
    37d8:	01070733          	add	a4,a4,a6
    37dc:	40b70733          	sub	a4,a4,a1
    37e0:	02d75533          	divu	a0,a4,a3
    37e4:	01079793          	slli	a5,a5,0x10
    37e8:	0107d793          	srli	a5,a5,0x10
    37ec:	02d77733          	remu	a4,a4,a3
    37f0:	02a60333          	mul	t1,a2,a0
    37f4:	01071713          	slli	a4,a4,0x10
    37f8:	00e7e7b3          	or	a5,a5,a4
    37fc:	0067fe63          	bgeu	a5,t1,3818 <__udivdi3+0x2e8>
    3800:	00f807b3          	add	a5,a6,a5
    3804:	fff50713          	addi	a4,a0,-1
    3808:	1907ee63          	bltu	a5,a6,39a4 <__udivdi3+0x474>
    380c:	1867fc63          	bgeu	a5,t1,39a4 <__udivdi3+0x474>
    3810:	ffe50513          	addi	a0,a0,-2
    3814:	010787b3          	add	a5,a5,a6
    3818:	010e1593          	slli	a1,t3,0x10
    381c:	406787b3          	sub	a5,a5,t1
    3820:	00a5e5b3          	or	a1,a1,a0
    3824:	eb1ff06f          	j	36d4 <__udivdi3+0x1a4>
    3828:	1006b793          	sltiu	a5,a3,256
    382c:	0017c793          	xori	a5,a5,1
    3830:	00379793          	slli	a5,a5,0x3
    3834:	00f6d833          	srl	a6,a3,a5
    3838:	00000717          	auipc	a4,0x0
    383c:	3c470713          	addi	a4,a4,964 # 3bfc <__clz_tab>
    3840:	01070733          	add	a4,a4,a6
    3844:	00074703          	lbu	a4,0(a4)
    3848:	02000893          	li	a7,32
    384c:	00f70733          	add	a4,a4,a5
    3850:	40e88833          	sub	a6,a7,a4
    3854:	e0e88ee3          	beq	a7,a4,3670 <__udivdi3+0x140>
    3858:	00e65e33          	srl	t3,a2,a4
    385c:	010696b3          	sll	a3,a3,a6
    3860:	00de6e33          	or	t3,t3,a3
    3864:	00e5d8b3          	srl	a7,a1,a4
    3868:	010e5e93          	srli	t4,t3,0x10
    386c:	03d8d7b3          	divu	a5,a7,t4
    3870:	010e1313          	slli	t1,t3,0x10
    3874:	010595b3          	sll	a1,a1,a6
    3878:	01035313          	srli	t1,t1,0x10
    387c:	00e55733          	srl	a4,a0,a4
    3880:	00b76733          	or	a4,a4,a1
    3884:	01075693          	srli	a3,a4,0x10
    3888:	01061633          	sll	a2,a2,a6
    388c:	03d8f8b3          	remu	a7,a7,t4
    3890:	02f305b3          	mul	a1,t1,a5
    3894:	01089893          	slli	a7,a7,0x10
    3898:	0116e6b3          	or	a3,a3,a7
    389c:	00b6fe63          	bgeu	a3,a1,38b8 <__udivdi3+0x388>
    38a0:	00de06b3          	add	a3,t3,a3
    38a4:	fff78893          	addi	a7,a5,-1
    38a8:	11c6ea63          	bltu	a3,t3,39bc <__udivdi3+0x48c>
    38ac:	10b6f863          	bgeu	a3,a1,39bc <__udivdi3+0x48c>
    38b0:	ffe78793          	addi	a5,a5,-2
    38b4:	01c686b3          	add	a3,a3,t3
    38b8:	40b686b3          	sub	a3,a3,a1
    38bc:	03d6d5b3          	divu	a1,a3,t4
    38c0:	01071713          	slli	a4,a4,0x10
    38c4:	01075713          	srli	a4,a4,0x10
    38c8:	03d6f6b3          	remu	a3,a3,t4
    38cc:	02b308b3          	mul	a7,t1,a1
    38d0:	01069693          	slli	a3,a3,0x10
    38d4:	00d76733          	or	a4,a4,a3
    38d8:	01177e63          	bgeu	a4,a7,38f4 <__udivdi3+0x3c4>
    38dc:	00ee0733          	add	a4,t3,a4
    38e0:	fff58693          	addi	a3,a1,-1
    38e4:	0dc76463          	bltu	a4,t3,39ac <__udivdi3+0x47c>
    38e8:	0d177263          	bgeu	a4,a7,39ac <__udivdi3+0x47c>
    38ec:	ffe58593          	addi	a1,a1,-2
    38f0:	01c70733          	add	a4,a4,t3
    38f4:	01079793          	slli	a5,a5,0x10
    38f8:	00010eb7          	lui	t4,0x10
    38fc:	00b7e7b3          	or	a5,a5,a1
    3900:	fffe8693          	addi	a3,t4,-1 # ffff <__freertos_irq_stack_top+0x9e7f>
    3904:	00d7f5b3          	and	a1,a5,a3
    3908:	0107d313          	srli	t1,a5,0x10
    390c:	00d676b3          	and	a3,a2,a3
    3910:	01065613          	srli	a2,a2,0x10
    3914:	02d58e33          	mul	t3,a1,a3
    3918:	41170733          	sub	a4,a4,a7
    391c:	02d306b3          	mul	a3,t1,a3
    3920:	010e5893          	srli	a7,t3,0x10
    3924:	02c585b3          	mul	a1,a1,a2
    3928:	00d585b3          	add	a1,a1,a3
    392c:	00b885b3          	add	a1,a7,a1
    3930:	02c30333          	mul	t1,t1,a2
    3934:	00d5f463          	bgeu	a1,a3,393c <__udivdi3+0x40c>
    3938:	01d30333          	add	t1,t1,t4
    393c:	0105d693          	srli	a3,a1,0x10
    3940:	006686b3          	add	a3,a3,t1
    3944:	02d76a63          	bltu	a4,a3,3978 <__udivdi3+0x448>
    3948:	00d70863          	beq	a4,a3,3958 <__udivdi3+0x428>
    394c:	00078513          	mv	a0,a5
    3950:	00000593          	li	a1,0
    3954:	00008067          	ret
    3958:	000106b7          	lui	a3,0x10
    395c:	fff68693          	addi	a3,a3,-1 # ffff <__freertos_irq_stack_top+0x9e7f>
    3960:	00d5f733          	and	a4,a1,a3
    3964:	01071713          	slli	a4,a4,0x10
    3968:	00de7e33          	and	t3,t3,a3
    396c:	01051533          	sll	a0,a0,a6
    3970:	01c70733          	add	a4,a4,t3
    3974:	fce57ce3          	bgeu	a0,a4,394c <__udivdi3+0x41c>
    3978:	fff78513          	addi	a0,a5,-1
    397c:	00000593          	li	a1,0
    3980:	00008067          	ret
    3984:	010007b7          	lui	a5,0x1000
    3988:	04f67a63          	bgeu	a2,a5,39dc <__udivdi3+0x4ac>
    398c:	01065693          	srli	a3,a2,0x10
    3990:	01000713          	li	a4,16
    3994:	d0dff06f          	j	36a0 <__udivdi3+0x170>
    3998:	00000593          	li	a1,0
    399c:	00100513          	li	a0,1
    39a0:	00008067          	ret
    39a4:	00070513          	mv	a0,a4
    39a8:	e71ff06f          	j	3818 <__udivdi3+0x2e8>
    39ac:	00068593          	mv	a1,a3
    39b0:	f45ff06f          	j	38f4 <__udivdi3+0x3c4>
    39b4:	00050e13          	mv	t3,a0
    39b8:	e25ff06f          	j	37dc <__udivdi3+0x2ac>
    39bc:	00088793          	mv	a5,a7
    39c0:	ef9ff06f          	j	38b8 <__udivdi3+0x388>
    39c4:	ffe50513          	addi	a0,a0,-2
    39c8:	010787b3          	add	a5,a5,a6
    39cc:	d39ff06f          	j	3704 <__udivdi3+0x1d4>
    39d0:	ffe50513          	addi	a0,a0,-2
    39d4:	010787b3          	add	a5,a5,a6
    39d8:	bfdff06f          	j	35d4 <__udivdi3+0xa4>
    39dc:	01865693          	srli	a3,a2,0x18
    39e0:	01800713          	li	a4,24
    39e4:	cbdff06f          	j	36a0 <__udivdi3+0x170>
