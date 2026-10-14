
C:\Users\jinch\OneDrive\Competition\FPGA\Engine\build\platform_software\soc_render_benchmark\soc_render_benchmark.elf:     file format elf32-littleriscv


Disassembly of section .init:

00001000 <_start>:
    1000:	00003197          	auipc	gp,0x3
    1004:	53818193          	addi	gp,gp,1336 # 4538 <__global_pointer$>

00001008 <init>:
    1008:	00005117          	auipc	sp,0x5
    100c:	1c810113          	addi	sp,sp,456 # 61d0 <__freertos_irq_stack_top>
    1010:	00003517          	auipc	a0,0x3
    1014:	a1c50513          	addi	a0,a0,-1508 # 3a2c <_data>
    1018:	00003597          	auipc	a1,0x3
    101c:	a1458593          	addi	a1,a1,-1516 # 3a2c <_data>
    1020:	82c18613          	addi	a2,gp,-2004 # 3d64 <__bss_start>
    1024:	00c5fc63          	bgeu	a1,a2,103c <init+0x34>
    1028:	00052283          	lw	t0,0(a0)
    102c:	0055a023          	sw	t0,0(a1)
    1030:	00450513          	addi	a0,a0,4
    1034:	00458593          	addi	a1,a1,4
    1038:	fec5e8e3          	bltu	a1,a2,1028 <init+0x20>
    103c:	82c18513          	addi	a0,gp,-2004 # 3d64 <__bss_start>
    1040:	00004597          	auipc	a1,0x4
    1044:	18858593          	addi	a1,a1,392 # 51c8 <_end>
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
    10a4:	00e7a423          	sw	a4,8(a5) # f8010008 <__freertos_irq_stack_top+0xf8009e38>
    10a8:	00700713          	li	a4,7
    10ac:	00e7a623          	sw	a4,12(a5)
    10b0:	00a00737          	lui	a4,0xa00
    10b4:	00a007b7          	lui	a5,0xa00
    10b8:	43070693          	addi	a3,a4,1072 # a00430 <__freertos_irq_stack_top+0x9fa260>
    10bc:	00072023          	sw	zero,0(a4)
    10c0:	00470713          	addi	a4,a4,4
    10c4:	fed71ce3          	bne	a4,a3,10bc <main+0x58>
    10c8:	42455737          	lui	a4,0x42455
    10cc:	e3270713          	addi	a4,a4,-462 # 42454e32 <__freertos_irq_stack_top+0x4244ec62>
    10d0:	00e7a023          	sw	a4,0(a5) # a00000 <__freertos_irq_stack_top+0x9f9e30>
    10d4:	00100713          	li	a4,1
    10d8:	00e7a223          	sw	a4,4(a5)
    10dc:	00e7a423          	sw	a4,8(a5)
    10e0:	09777737          	lui	a4,0x9777
    10e4:	46970713          	addi	a4,a4,1129 # 9777469 <__freertos_irq_stack_top+0x9771299>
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
    111c:	6fd010ef          	jal	ra,3018 <game_assets_init>
    1120:	0a054e63          	bltz	a0,11dc <main+0x178>
    1124:	ffff8737          	lui	a4,0xffff8
    1128:	008107b7          	lui	a5,0x810
    112c:	00170693          	addi	a3,a4,1 # ffff8001 <__freertos_irq_stack_top+0xffff1e31>
    1130:	04e79723          	sh	a4,78(a5) # 81004e <__freertos_irq_stack_top+0x809e7e>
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
    1180:	84178793          	addi	a5,a5,-1983 # 10841 <__freertos_irq_stack_top+0xa671>
    1184:	05010513          	addi	a0,sp,80
    1188:	04912a23          	sw	s1,84(sp)
    118c:	04812e23          	sw	s0,92(sp)
    1190:	06e12223          	sw	a4,100(sp)
    1194:	06012623          	sw	zero,108(sp)
    1198:	06012c23          	sw	zero,120(sp)
    119c:	06f12e23          	sw	a5,124(sp)
    11a0:	005010ef          	jal	ra,29a4 <software_render>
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
    1238:	168c0c13          	addi	s8,s8,360 # 4168 <scratch>
    123c:	b3018a13          	addi	s4,gp,-1232 # 4068 <ticks>
    1240:	d6890493          	addi	s1,s2,-664 # 3d68 <presented>
    1244:	007b9b13          	slli	s6,s7,0x7
    1248:	00000413          	li	s0,0
    124c:	1f40006f          	j	1440 <main+0x3dc>
    1250:	05010593          	addi	a1,sp,80
    1254:	f8101537          	lui	a0,0xf8101
    1258:	469000ef          	jal	ra,1ec0 <display_acquire_back_cpu>
    125c:	2840006f          	j	14e0 <main+0x47c>
    1260:	800007b7          	lui	a5,0x80000
    1264:	00178793          	addi	a5,a5,1 # 80000001 <__freertos_irq_stack_top+0x7fff9e31>
    1268:	00f407b3          	add	a5,s0,a5
    126c:	02f12423          	sw	a5,40(sp)
    1270:	f8b0c7b7          	lui	a5,0xf8b0c
    1274:	ff87ac83          	lw	s9,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8b05e28>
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
    12cc:	40060613          	addi	a2,a2,1024 # 810400 <__freertos_irq_stack_top+0x80a230>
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
    1364:	640010ef          	jal	ra,29a4 <software_render>
    1368:	00050663          	beqz	a0,1374 <main+0x310>
    136c:	00a00513          	li	a0,10
    1370:	e71ff06f          	j	11e0 <main+0x17c>
    1374:	4ac000ef          	jal	ra,1820 <flush>
    1378:	f8b0c7b7          	lui	a5,0xf8b0c
    137c:	ff87a703          	lw	a4,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8b05e28>
    1380:	b3018793          	addi	a5,gp,-1232 # 4068 <ticks>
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
    13fc:	ff87a703          	lw	a4,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8b05e28>
    1400:	a3018793          	addi	a5,gp,-1488 # 3f68 <frame_ticks>
    1404:	00fb07b3          	add	a5,s6,a5
    1408:	41970733          	sub	a4,a4,s9
    140c:	04812603          	lw	a2,72(sp)
    1410:	04c12683          	lw	a3,76(sp)
    1414:	00e7a023          	sw	a4,0(a5)
    1418:	001b1793          	slli	a5,s6,0x1
    141c:	d6890713          	addi	a4,s2,-664
    1420:	00e787b3          	add	a5,a5,a4
    1424:	00c7a023          	sw	a2,0(a5)
    1428:	00d7a223          	sw	a3,4(a5)
    142c:	00140413          	addi	s0,s0,1
    1430:	02000793          	li	a5,32
    1434:	004b0b13          	addi	s6,s6,4
    1438:	a3018a93          	addi	s5,gp,-1488 # 3f68 <frame_ticks>
    143c:	0af40a63          	beq	s0,a5,14f0 <main+0x48c>
    1440:	00300593          	li	a1,3
    1444:	02b405b3          	mul	a1,s0,a1
    1448:	00810637          	lui	a2,0x810
    144c:	00141f13          	slli	t5,s0,0x1
    1450:	00000793          	li	a5,0
    1454:	40060613          	addi	a2,a2,1024 # 810400 <__freertos_irq_stack_top+0x80a230>
    1458:	02500e93          	li	t4,37
    145c:	50800e13          	li	t3,1288
    1460:	03d00313          	li	t1,61
    1464:	2d800893          	li	a7,728
    1468:	06000813          	li	a6,96
    146c:	04000513          	li	a0,64
    1470:	03d786b3          	mul	a3,a5,t4
    1474:	00479713          	slli	a4,a5,0x4
    1478:	00c70733          	add	a4,a4,a2
    147c:	00f72423          	sw	a5,8(a4) # 200008 <__freertos_irq_stack_top+0x1f9e38>
    1480:	00f72623          	sw	a5,12(a4)
    1484:	01070323          	sb	a6,6(a4)
    1488:	00b686b3          	add	a3,a3,a1
    148c:	03c6f6b3          	remu	a3,a3,t3
    1490:	ffc68693          	addi	a3,a3,-4 # bffc <__freertos_irq_stack_top+0x5e2c>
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
    1524:	ab4c8513          	addi	a0,s9,-1356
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
    156c:	438010ef          	jal	ra,29a4 <software_render>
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
    159c:	0007d703          	lhu	a4,0(a5) # 600000 <__freertos_irq_stack_top+0x5f9e30>
    15a0:	00e58463          	beq	a1,a4,15a8 <main+0x544>
    15a4:	00140413          	addi	s0,s0,1
    15a8:	00278793          	addi	a5,a5,2
    15ac:	fed792e3          	bne	a5,a3,1590 <main+0x52c>
    15b0:	00a007b7          	lui	a5,0xa00
    15b4:	0287a023          	sw	s0,32(a5) # a00020 <__freertos_irq_stack_top+0x9f9e50>
    15b8:	18041863          	bnez	s0,1748 <main+0x6e4>
    15bc:	000a0c13          	mv	s8,s4
    15c0:	000a8593          	mv	a1,s5
    15c4:	00048b93          	mv	s7,s1
    15c8:	d6890913          	addi	s2,s2,-664
    15cc:	b3018993          	addi	s3,gp,-1232 # 4068 <ticks>
    15d0:	00000693          	li	a3,0
    15d4:	00a00537          	lui	a0,0xa00
    15d8:	02000813          	li	a6,32
    15dc:	0009a703          	lw	a4,0(s3)
    15e0:	00269793          	slli	a5,a3,0x2
    15e4:	00f507b3          	add	a5,a0,a5
    15e8:	02e7a823          	sw	a4,48(a5)
    15ec:	0005a703          	lw	a4,0(a1) # f8100000 <__freertos_irq_stack_top+0xf80f9e30>
    15f0:	04668613          	addi	a2,a3,70 # 7c2046 <__freertos_irq_stack_top+0x7bbe76>
    15f4:	00361613          	slli	a2,a2,0x3
    15f8:	12e7a823          	sw	a4,304(a5)
    15fc:	00092703          	lw	a4,0(s2)
    1600:	00492783          	lw	a5,4(s2)
    1604:	00c50633          	add	a2,a0,a2
    1608:	00e62023          	sw	a4,0(a2) # ffa00000 <__freertos_irq_stack_top+0xff9f9e30>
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
    1680:	8101a903          	lw	s2,-2032(gp) # 3d48 <__clz_tab+0x104>
    1684:	8141a983          	lw	s3,-2028(gp) # 3d4c <__clz_tab+0x108>
    1688:	5bf33a37          	lui	s4,0x5bf33
    168c:	02000c93          	li	s9,32
    1690:	d60a0a13          	addi	s4,s4,-672 # 5bf32d60 <__freertos_irq_stack_top+0x5bf2cb90>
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
    16dc:	699010ef          	jal	ra,3574 <__udivdi3>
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
    1714:	661010ef          	jal	ra,3574 <__udivdi3>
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
    1760:	244010ef          	jal	ra,29a4 <software_render>
    1764:	00050663          	beqz	a0,1770 <main+0x70c>
    1768:	00e00513          	li	a0,14
    176c:	a75ff06f          	j	11e0 <main+0x17c>
    1770:	03010613          	addi	a2,sp,48
    1774:	02810593          	addi	a1,sp,40
    1778:	05010513          	addi	a0,sp,80
    177c:	6c0010ef          	jal	ra,2e3c <benchmark_screen>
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
    17d0:	05c42703          	lw	a4,92(s0) # f810105c <__freertos_irq_stack_top+0xf80fae8c>
    17d4:	00a007b7          	lui	a5,0xa00
    17d8:	02e7a223          	sw	a4,36(a5) # a00024 <__freertos_irq_stack_top+0x9f9e54>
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
    1814:	ad850513          	addi	a0,a0,-1320 # 3ad8 <_data+0xac>
    1818:	034000ef          	jal	ra,184c <bsp_printf>
    181c:	0000006f          	j	181c <main+0x7b8>

00001820 <flush>:
    1820:	0ff0000f          	fence
    1824:	0000500f          	.word	0x0000500f
    1828:	0ff0000f          	fence
    182c:	00008067          	ret

00001830 <_putchar>:
    1830:	f8010737          	lui	a4,0xf8010
    1834:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf8009e34>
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
    1944:	a7c48493          	addi	s1,s1,-1412 # 3a7c <_data+0x50>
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
    198c:	a9048493          	addi	s1,s1,-1392 # 3a90 <_data+0x64>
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
    1a70:	a3040413          	addi	s0,s0,-1488 # 3a30 <_data+0x4>
    1a74:	fedff06f          	j	1a60 <bsp_printf+0x214>

00001a78 <fail>:
    1a78:	fe010113          	addi	sp,sp,-32
    1a7c:	00112e23          	sw	ra,28(sp)
    1a80:	00a007b7          	lui	a5,0xa00
    1a84:	00a7a623          	sw	a0,12(a5) # a0000c <__freertos_irq_stack_top+0x9f9e3c>
    1a88:	00a12623          	sw	a0,12(sp)
    1a8c:	00300713          	li	a4,3
    1a90:	00e7a423          	sw	a4,8(a5)
    1a94:	d8dff0ef          	jal	ra,1820 <flush>
    1a98:	00c12583          	lw	a1,12(sp)
    1a9c:	00004537          	lui	a0,0x4
    1aa0:	aa450513          	addi	a0,a0,-1372 # 3aa4 <_data+0x78>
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
    1bc8:	fff58f13          	addi	t5,a1,-1 # 8000ffff <__freertos_irq_stack_top+0x80009e2f>
    1bcc:	00300e13          	li	t3,3
    1bd0:	11ee6263          	bltu	t3,t5,1cd4 <engine_rect_submit+0x124>
    1bd4:	00100e13          	li	t3,1
    1bd8:	0fc59263          	bne	a1,t3,1cbc <engine_rect_submit+0x10c>
    1bdc:	0e0e9c63          	bnez	t4,1cd4 <engine_rect_submit+0x124>
    1be0:	00100e13          	li	t3,1
    1be4:	00032283          	lw	t0,0(t1)
    1be8:	01ee1e33          	sll	t3,t3,t5
    1bec:	32474f37          	lui	t5,0x32474
    1bf0:	345f0f13          	addi	t5,t5,837 # 32474345 <__freertos_irq_stack_top+0x3246e175>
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
    1c48:	00062783          	lw	a5,0(a2) # 80010000 <__freertos_irq_stack_top+0x80009e30>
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
    1db0:	03178793          	addi	a5,a5,49 # 44535031 <__freertos_irq_stack_top+0x4452ee61>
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
    1ee4:	0287a703          	lw	a4,40(a5) # 30028 <__freertos_irq_stack_top+0x29e58>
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
    2158:	ffe88313          	addi	t1,a7,-2 # fffe <__freertos_irq_stack_top+0x9e2e>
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
    21b8:	0dc72683          	lw	a3,220(a4) # 100000dc <__freertos_irq_stack_top+0xfff9f0c>
    21bc:	04000793          	li	a5,64
    21c0:	ffd00513          	li	a0,-3
    21c4:	04f69a63          	bne	a3,a5,2218 <validate+0x104>
    21c8:	00462783          	lw	a5,4(a2)
    21cc:	fff00513          	li	a0,-1
    21d0:	04079463          	bnez	a5,2218 <validate+0x104>
    21d4:	00072683          	lw	a3,0(a4)
    21d8:	324747b7          	lui	a5,0x32474
    21dc:	34578793          	addi	a5,a5,837 # 32474345 <__freertos_irq_stack_top+0x3246e175>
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
    2268:	00578793          	addi	a5,a5,5 # 50005 <__freertos_irq_stack_top+0x49e35>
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
    245c:	05812423          	sw	s8,72(sp)
    2460:	00070c13          	mv	s8,a4
    2464:	08012703          	lw	a4,128(sp)
    2468:	05512a23          	sw	s5,84(sp)
    246c:	05612823          	sw	s6,80(sp)
    2470:	05712623          	sw	s7,76(sp)
    2474:	05912223          	sw	s9,68(sp)
    2478:	06112623          	sw	ra,108(sp)
    247c:	06812423          	sw	s0,104(sp)
    2480:	06912223          	sw	s1,100(sp)
    2484:	07212023          	sw	s2,96(sp)
    2488:	05312e23          	sw	s3,92(sp)
    248c:	05412c23          	sw	s4,88(sp)
    2490:	05a12023          	sw	s10,64(sp)
    2494:	03b12e23          	sw	s11,60(sp)
    2498:	00a12223          	sw	a0,4(sp)
    249c:	00b12623          	sw	a1,12(sp)
    24a0:	01012423          	sw	a6,8(sp)
    24a4:	00078c93          	mv	s9,a5
    24a8:	07812a83          	lw	s5,120(sp)
    24ac:	07c12783          	lw	a5,124(sp)
    24b0:	08412b03          	lw	s6,132(sp)
    24b4:	08812b83          	lw	s7,136(sp)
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
    2518:	fffc0693          	addi	a3,s8,-1
    251c:	ffe70713          	addi	a4,a4,-2 # fffe <__freertos_irq_stack_top+0x9e2e>
    2520:	f8d76ee3          	bltu	a4,a3,24bc <engine_build_tiles+0x64>
    2524:	fffc8693          	addi	a3,s9,-1 # 3fff <frame_ticks+0x97>
    2528:	f8d76ae3          	bltu	a4,a3,24bc <engine_build_tiles+0x64>
    252c:	000a0863          	beqz	s4,253c <engine_build_tiles+0xe4>
    2530:	00412703          	lw	a4,4(sp)
    2534:	f80704e3          	beqz	a4,24bc <engine_build_tiles+0x64>
    2538:	f80402e3          	beqz	s0,24bc <engine_build_tiles+0x64>
    253c:	00812703          	lw	a4,8(sp)
    2540:	f6070ee3          	beqz	a4,24bc <engine_build_tiles+0x64>
    2544:	f60a8ce3          	beqz	s5,24bc <engine_build_tiles+0x64>
    2548:	07412703          	lw	a4,116(sp)
    254c:	00070663          	beqz	a4,2558 <engine_build_tiles+0x100>
    2550:	07012703          	lw	a4,112(sp)
    2554:	f60704e3          	beqz	a4,24bc <engine_build_tiles+0x64>
    2558:	03fc0993          	addi	s3,s8,63
    255c:	03fc8493          	addi	s1,s9,63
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
    2588:	00000d13          	li	s10,0
    258c:	01f00d93          	li	s11,31
    2590:	002d1793          	slli	a5,s10,0x2
    2594:	00fa87b3          	add	a5,s5,a5
    2598:	0007a023          	sw	zero,0(a5)
    259c:	000b8a63          	beqz	s7,25b0 <engine_build_tiles+0x158>
    25a0:	01fd7793          	andi	a5,s10,31
    25a4:	01b79663          	bne	a5,s11,25b0 <engine_build_tiles+0x158>
    25a8:	08c12503          	lw	a0,140(sp)
    25ac:	000b80e7          	jalr	s7
    25b0:	001d0d13          	addi	s10,s10,1
    25b4:	fda49ee3          	bne	s1,s10,2590 <engine_build_tiles+0x138>
    25b8:	039c0733          	mul	a4,s8,s9
    25bc:	00000d93          	li	s11,0
    25c0:	039c37b3          	mulhu	a5,s8,s9
    25c4:	02e12423          	sw	a4,40(sp)
    25c8:	02f12623          	sw	a5,44(sp)
    25cc:	000b0463          	beqz	s6,25d4 <engine_build_tiles+0x17c>
    25d0:	02810d93          	addi	s11,sp,40
    25d4:	00090793          	mv	a5,s2
    25d8:	00000893          	li	a7,0
    25dc:	00000d13          	li	s10,0
    25e0:	00000713          	li	a4,0
    25e4:	00000313          	li	t1,0
    25e8:	00100813          	li	a6,1
    25ec:	01f00e13          	li	t3,31
    25f0:	074d1e63          	bne	s10,s4,266c <engine_build_tiles+0x214>
    25f4:	00812403          	lw	s0,8(sp)
    25f8:	000a8d13          	mv	s10,s5
    25fc:	00000c93          	li	s9,0
    2600:	00000c13          	li	s8,0
    2604:	01f00d93          	li	s11,31
    2608:	01842023          	sw	s8,0(s0)
    260c:	000d2783          	lw	a5,0(s10)
    2610:	00f42223          	sw	a5,4(s0)
    2614:	018d2023          	sw	s8,0(s10)
    2618:	00fc0c33          	add	s8,s8,a5
    261c:	000b8a63          	beqz	s7,2630 <engine_build_tiles+0x1d8>
    2620:	01fcf793          	andi	a5,s9,31
    2624:	01b79663          	bne	a5,s11,2630 <engine_build_tiles+0x1d8>
    2628:	08c12503          	lw	a0,140(sp)
    262c:	000b80e7          	jalr	s7
    2630:	001c8c93          	addi	s9,s9,1
    2634:	00840413          	addi	s0,s0,8
    2638:	004d0d13          	addi	s10,s10,4
    263c:	fd9496e3          	bne	s1,s9,2608 <engine_build_tiles+0x1b0>
    2640:	000104b7          	lui	s1,0x10
    2644:	00000413          	li	s0,0
    2648:	fff00d13          	li	s10,-1
    264c:	fff48493          	addi	s1,s1,-1 # ffff <__freertos_irq_stack_top+0x9e2f>
    2650:	01f00c93          	li	s9,31
    2654:	2b441063          	bne	s0,s4,28f4 <engine_build_tiles+0x49c>
    2658:	08012783          	lw	a5,128(sp)
    265c:	0187a023          	sw	s8,0(a5)
    2660:	320b1263          	bnez	s6,2984 <engine_build_tiles+0x52c>
    2664:	00000513          	li	a0,0
    2668:	e59ff06f          	j	24c0 <engine_build_tiles+0x68>
    266c:	000d0863          	beqz	s10,267c <engine_build_tiles+0x224>
    2670:	00842603          	lw	a2,8(s0)
    2674:	ff842683          	lw	a3,-8(s0)
    2678:	e4d662e3          	bltu	a2,a3,24bc <engine_build_tiles+0x64>
    267c:	00445683          	lhu	a3,4(s0)
    2680:	00c12603          	lw	a2,12(sp)
    2684:	e2c6fce3          	bgeu	a3,a2,24bc <engine_build_tiles+0x64>
    2688:	00744283          	lbu	t0,7(s0)
    268c:	e25868e3          	bltu	a6,t0,24bc <engine_build_tiles+0x64>
    2690:	00412603          	lw	a2,4(sp)
    2694:	00569513          	slli	a0,a3,0x5
    2698:	00a60533          	add	a0,a2,a0
    269c:	00855583          	lhu	a1,8(a0)
    26a0:	18de6663          	bltu	t3,a3,282c <engine_build_tiles+0x3d4>
    26a4:	00d816b3          	sll	a3,a6,a3
    26a8:	0116f633          	and	a2,a3,a7
    26ac:	04061c63          	bnez	a2,2704 <engine_build_tiles+0x2ac>
    26b0:	e00586e3          	beqz	a1,24bc <engine_build_tiles+0x64>
    26b4:	00a55603          	lhu	a2,10(a0)
    26b8:	e00602e3          	beqz	a2,24bc <engine_build_tiles+0x64>
    26bc:	00e54603          	lbu	a2,14(a0)
    26c0:	00300e93          	li	t4,3
    26c4:	deceece3          	bltu	t4,a2,24bc <engine_build_tiles+0x64>
    26c8:	00052603          	lw	a2,0(a0)
    26cc:	07f67613          	andi	a2,a2,127
    26d0:	de0616e3          	bnez	a2,24bc <engine_build_tiles+0x64>
    26d4:	00452603          	lw	a2,4(a0)
    26d8:	00f67e93          	andi	t4,a2,15
    26dc:	de0e90e3          	bnez	t4,24bc <engine_build_tiles+0x64>
    26e0:	00159e93          	slli	t4,a1,0x1
    26e4:	ddd66ce3          	bltu	a2,t4,24bc <engine_build_tiles+0x64>
    26e8:	01452603          	lw	a2,20(a0)
    26ec:	dc0618e3          	bnez	a2,24bc <engine_build_tiles+0x64>
    26f0:	01852603          	lw	a2,24(a0)
    26f4:	dc0614e3          	bnez	a2,24bc <engine_build_tiles+0x64>
    26f8:	01c52603          	lw	a2,28(a0)
    26fc:	dc0610e3          	bnez	a2,24bc <engine_build_tiles+0x64>
    2700:	00d8e8b3          	or	a7,a7,a3
    2704:	00041603          	lh	a2,0(s0)
    2708:	00241f03          	lh	t5,2(s0)
    270c:	00060e93          	mv	t4,a2
    2710:	00065463          	bgez	a2,2718 <engine_build_tiles+0x2c0>
    2714:	00000e93          	li	t4,0
    2718:	000f0693          	mv	a3,t5
    271c:	000f5463          	bgez	t5,2724 <engine_build_tiles+0x2cc>
    2720:	00000693          	li	a3,0
    2724:	00c585b3          	add	a1,a1,a2
    2728:	00bc5463          	bge	s8,a1,2730 <engine_build_tiles+0x2d8>
    272c:	000c0593          	mv	a1,s8
    2730:	00a55603          	lhu	a2,10(a0)
    2734:	01e60633          	add	a2,a2,t5
    2738:	00ccd463          	bge	s9,a2,2740 <engine_build_tiles+0x2e8>
    273c:	000c8613          	mv	a2,s9
    2740:	040d8263          	beqz	s11,2784 <engine_build_tiles+0x32c>
    2744:	0ebedc63          	bge	t4,a1,283c <engine_build_tiles+0x3e4>
    2748:	0ec6da63          	bge	a3,a2,283c <engine_build_tiles+0x3e4>
    274c:	41d58f33          	sub	t5,a1,t4
    2750:	40d603b3          	sub	t2,a2,a3
    2754:	027f0fb3          	mul	t6,t5,t2
    2758:	027f13b3          	mulh	t2,t5,t2
    275c:	000daf03          	lw	t5,0(s11)
    2760:	01ff0fb3          	add	t6,t5,t6
    2764:	01efbf33          	sltu	t5,t6,t5
    2768:	01e12823          	sw	t5,16(sp)
    276c:	004daf03          	lw	t5,4(s11)
    2770:	01fda023          	sw	t6,0(s11)
    2774:	007f03b3          	add	t2,t5,t2
    2778:	01012f03          	lw	t5,16(sp)
    277c:	007f0f33          	add	t5,t5,t2
    2780:	01eda223          	sw	t5,4(s11)
    2784:	0a028863          	beqz	t0,2834 <engine_build_tiles+0x3dc>
    2788:	00644f03          	lbu	t5,6(s0)
    278c:	0abed863          	bge	t4,a1,283c <engine_build_tiles+0x3e4>
    2790:	0ac6d663          	bge	a3,a2,283c <engine_build_tiles+0x3e4>
    2794:	00e54503          	lbu	a0,14(a0)
    2798:	00257513          	andi	a0,a0,2
    279c:	00050463          	beqz	a0,27a4 <engine_build_tiles+0x34c>
    27a0:	080f0e63          	beqz	t5,283c <engine_build_tiles+0x3e4>
    27a4:	fff58593          	addi	a1,a1,-1
    27a8:	0065d593          	srli	a1,a1,0x6
    27ac:	0066d513          	srli	a0,a3,0x6
    27b0:	006ede93          	srli	t4,t4,0x6
    27b4:	fff60613          	addi	a2,a2,-1
    27b8:	01059693          	slli	a3,a1,0x10
    27bc:	00665613          	srli	a2,a2,0x6
    27c0:	01d6e6b3          	or	a3,a3,t4
    27c4:	00d7a023          	sw	a3,0(a5)
    27c8:	41d80fb3          	sub	t6,a6,t4
    27cc:	01061693          	slli	a3,a2,0x10
    27d0:	40a80f33          	sub	t5,a6,a0
    27d4:	00cf0f33          	add	t5,t5,a2
    27d8:	00a6e6b3          	or	a3,a3,a0
    27dc:	00bf8fb3          	add	t6,t6,a1
    27e0:	00d7a223          	sw	a3,4(a5)
    27e4:	03ef86b3          	mul	a3,t6,t5
    27e8:	03efbfb3          	mulhu	t6,t6,t5
    27ec:	00d706b3          	add	a3,a4,a3
    27f0:	00e6bf33          	sltu	t5,a3,a4
    27f4:	00068713          	mv	a4,a3
    27f8:	01f30fb3          	add	t6,t1,t6
    27fc:	01ff0333          	add	t1,t5,t6
    2800:	18031e63          	bnez	t1,299c <engine_build_tiles+0x544>
    2804:	07412683          	lw	a3,116(sp)
    2808:	18e6ea63          	bltu	a3,a4,299c <engine_build_tiles+0x544>
    280c:	02a982b3          	mul	t0,s3,a0
    2810:	002e9f93          	slli	t6,t4,0x2
    2814:	01fa8fb3          	add	t6,s5,t6
    2818:	08a66e63          	bltu	a2,a0,28b4 <engine_build_tiles+0x45c>
    281c:	00229693          	slli	a3,t0,0x2
    2820:	01f686b3          	add	a3,a3,t6
    2824:	000e8f13          	mv	t5,t4
    2828:	07c0006f          	j	28a4 <engine_build_tiles+0x44c>
    282c:	00000693          	li	a3,0
    2830:	e81ff06f          	j	26b0 <engine_build_tiles+0x258>
    2834:	00f54f03          	lbu	t5,15(a0)
    2838:	f55ff06f          	j	278c <engine_build_tiles+0x334>
    283c:	fff00693          	li	a3,-1
    2840:	00d7a023          	sw	a3,0(a5)
    2844:	020b8e63          	beqz	s7,2880 <engine_build_tiles+0x428>
    2848:	01fd7693          	andi	a3,s10,31
    284c:	03c69a63          	bne	a3,t3,2880 <engine_build_tiles+0x428>
    2850:	08c12503          	lw	a0,140(sp)
    2854:	00612e23          	sw	t1,28(sp)
    2858:	00e12c23          	sw	a4,24(sp)
    285c:	01112a23          	sw	a7,20(sp)
    2860:	00f12823          	sw	a5,16(sp)
    2864:	000b80e7          	jalr	s7
    2868:	01012783          	lw	a5,16(sp)
    286c:	01412883          	lw	a7,20(sp)
    2870:	01812703          	lw	a4,24(sp)
    2874:	01c12303          	lw	t1,28(sp)
    2878:	00100813          	li	a6,1
    287c:	01f00e13          	li	t3,31
    2880:	001d0d13          	addi	s10,s10,1
    2884:	00878793          	addi	a5,a5,8
    2888:	01040413          	addi	s0,s0,16
    288c:	d65ff06f          	j	25f0 <engine_build_tiles+0x198>
    2890:	0006a383          	lw	t2,0(a3)
    2894:	001f0f13          	addi	t5,t5,1 # 50001 <__freertos_irq_stack_top+0x49e31>
    2898:	00468693          	addi	a3,a3,4
    289c:	00138393          	addi	t2,t2,1
    28a0:	fe76ae23          	sw	t2,-4(a3)
    28a4:	ffe5f6e3          	bgeu	a1,t5,2890 <engine_build_tiles+0x438>
    28a8:	00150513          	addi	a0,a0,1
    28ac:	013282b3          	add	t0,t0,s3
    28b0:	f69ff06f          	j	2818 <engine_build_tiles+0x3c0>
    28b4:	fc0b86e3          	beqz	s7,2880 <engine_build_tiles+0x428>
    28b8:	01fd7693          	andi	a3,s10,31
    28bc:	fdc692e3          	bne	a3,t3,2880 <engine_build_tiles+0x428>
    28c0:	08c12503          	lw	a0,140(sp)
    28c4:	00612e23          	sw	t1,28(sp)
    28c8:	00e12c23          	sw	a4,24(sp)
    28cc:	01112a23          	sw	a7,20(sp)
    28d0:	00f12823          	sw	a5,16(sp)
    28d4:	000b80e7          	jalr	s7
    28d8:	01c12303          	lw	t1,28(sp)
    28dc:	01812703          	lw	a4,24(sp)
    28e0:	01412883          	lw	a7,20(sp)
    28e4:	01012783          	lw	a5,16(sp)
    28e8:	01f00e13          	li	t3,31
    28ec:	00100813          	li	a6,1
    28f0:	f91ff06f          	j	2880 <engine_build_tiles+0x428>
    28f4:	00092703          	lw	a4,0(s2)
    28f8:	03a71263          	bne	a4,s10,291c <engine_build_tiles+0x4c4>
    28fc:	000b8a63          	beqz	s7,2910 <engine_build_tiles+0x4b8>
    2900:	01f47793          	andi	a5,s0,31
    2904:	01979663          	bne	a5,s9,2910 <engine_build_tiles+0x4b8>
    2908:	08c12503          	lw	a0,140(sp)
    290c:	000b80e7          	jalr	s7
    2910:	00140413          	addi	s0,s0,1
    2914:	00890913          	addi	s2,s2,8
    2918:	d3dff06f          	j	2654 <engine_build_tiles+0x1fc>
    291c:	00492783          	lw	a5,4(s2)
    2920:	009778b3          	and	a7,a4,s1
    2924:	00289513          	slli	a0,a7,0x2
    2928:	0097f6b3          	and	a3,a5,s1
    292c:	02d98833          	mul	a6,s3,a3
    2930:	01075313          	srli	t1,a4,0x10
    2934:	0107d613          	srli	a2,a5,0x10
    2938:	00aa8533          	add	a0,s5,a0
    293c:	fcd660e3          	bltu	a2,a3,28fc <engine_build_tiles+0x4a4>
    2940:	00281793          	slli	a5,a6,0x2
    2944:	00a787b3          	add	a5,a5,a0
    2948:	00088593          	mv	a1,a7
    294c:	0280006f          	j	2974 <engine_build_tiles+0x51c>
    2950:	0007a703          	lw	a4,0(a5)
    2954:	00158593          	addi	a1,a1,1
    2958:	00478793          	addi	a5,a5,4
    295c:	00170e13          	addi	t3,a4,1
    2960:	ffc7ae23          	sw	t3,-4(a5)
    2964:	07012e03          	lw	t3,112(sp)
    2968:	00271713          	slli	a4,a4,0x2
    296c:	00ee0733          	add	a4,t3,a4
    2970:	00872023          	sw	s0,0(a4)
    2974:	fcb37ee3          	bgeu	t1,a1,2950 <engine_build_tiles+0x4f8>
    2978:	00168693          	addi	a3,a3,1
    297c:	01380833          	add	a6,a6,s3
    2980:	fbdff06f          	j	293c <engine_build_tiles+0x4e4>
    2984:	02c12703          	lw	a4,44(sp)
    2988:	02812783          	lw	a5,40(sp)
    298c:	00070463          	beqz	a4,2994 <engine_build_tiles+0x53c>
    2990:	fff00793          	li	a5,-1
    2994:	00fb2023          	sw	a5,0(s6)
    2998:	ccdff06f          	j	2664 <engine_build_tiles+0x20c>
    299c:	ffc00513          	li	a0,-4
    29a0:	b21ff06f          	j	24c0 <engine_build_tiles+0x68>

000029a4 <software_render>:
    29a4:	04051463          	bnez	a0,29ec <software_render+0x48>
    29a8:	ffe00513          	li	a0,-2
    29ac:	00008067          	ret
    29b0:	ffe00513          	li	a0,-2
    29b4:	03c12403          	lw	s0,60(sp)
    29b8:	03812483          	lw	s1,56(sp)
    29bc:	03412903          	lw	s2,52(sp)
    29c0:	03012983          	lw	s3,48(sp)
    29c4:	02c12a03          	lw	s4,44(sp)
    29c8:	02812a83          	lw	s5,40(sp)
    29cc:	02412b03          	lw	s6,36(sp)
    29d0:	02012b83          	lw	s7,32(sp)
    29d4:	01c12c03          	lw	s8,28(sp)
    29d8:	01812c83          	lw	s9,24(sp)
    29dc:	01412d03          	lw	s10,20(sp)
    29e0:	01012d83          	lw	s11,16(sp)
    29e4:	04010113          	addi	sp,sp,64
    29e8:	00008067          	ret
    29ec:	00452e83          	lw	t4,4(a0)
    29f0:	fa0e8ce3          	beqz	t4,29a8 <software_render+0x4>
    29f4:	fc010113          	addi	sp,sp,-64
    29f8:	02912c23          	sw	s1,56(sp)
    29fc:	00852483          	lw	s1,8(a0)
    2a00:	02812e23          	sw	s0,60(sp)
    2a04:	03212a23          	sw	s2,52(sp)
    2a08:	03312823          	sw	s3,48(sp)
    2a0c:	03412623          	sw	s4,44(sp)
    2a10:	03512423          	sw	s5,40(sp)
    2a14:	03612223          	sw	s6,36(sp)
    2a18:	03712023          	sw	s7,32(sp)
    2a1c:	01812e23          	sw	s8,28(sp)
    2a20:	01912c23          	sw	s9,24(sp)
    2a24:	01a12a23          	sw	s10,20(sp)
    2a28:	01b12823          	sw	s11,16(sp)
    2a2c:	f80482e3          	beqz	s1,29b0 <software_render+0xc>
    2a30:	00c52903          	lw	s2,12(a0)
    2a34:	001e9793          	slli	a5,t4,0x1
    2a38:	f6f96ce3          	bltu	s2,a5,29b0 <software_render+0xc>
    2a3c:	01052783          	lw	a5,16(a0)
    2a40:	00f12623          	sw	a5,12(sp)
    2a44:	01852783          	lw	a5,24(a0)
    2a48:	00f12223          	sw	a5,4(sp)
    2a4c:	02f54783          	lbu	a5,47(a0)
    2a50:	02078263          	beqz	a5,2a74 <software_render+0xd0>
    2a54:	01c52783          	lw	a5,28(a0)
    2a58:	00000413          	li	s0,0
    2a5c:	0ff00993          	li	s3,255
    2a60:	00f12423          	sw	a5,8(sp)
    2a64:	00812783          	lw	a5,8(sp)
    2a68:	04879063          	bne	a5,s0,2aa8 <software_render+0x104>
    2a6c:	00000513          	li	a0,0
    2a70:	f45ff06f          	j	29b4 <software_render+0x10>
    2a74:	00052683          	lw	a3,0(a0)
    2a78:	00000713          	li	a4,0
    2a7c:	00000793          	li	a5,0
    2a80:	02c55583          	lhu	a1,44(a0)
    2a84:	00179613          	slli	a2,a5,0x1
    2a88:	00d60633          	add	a2,a2,a3
    2a8c:	00b61023          	sh	a1,0(a2)
    2a90:	00178793          	addi	a5,a5,1
    2a94:	fefe96e3          	bne	t4,a5,2a80 <software_render+0xdc>
    2a98:	00170713          	addi	a4,a4,1
    2a9c:	012686b3          	add	a3,a3,s2
    2aa0:	fce49ee3          	bne	s1,a4,2a7c <software_render+0xd8>
    2aa4:	fb1ff06f          	j	2a54 <software_render+0xb0>
    2aa8:	00412783          	lw	a5,4(sp)
    2aac:	00441593          	slli	a1,s0,0x4
    2ab0:	00f585b3          	add	a1,a1,a5
    2ab4:	0045d603          	lhu	a2,4(a1)
    2ab8:	01452783          	lw	a5,20(a0)
    2abc:	eef67ae3          	bgeu	a2,a5,29b0 <software_render+0xc>
    2ac0:	0075c783          	lbu	a5,7(a1)
    2ac4:	00100713          	li	a4,1
    2ac8:	eef764e3          	bltu	a4,a5,29b0 <software_render+0xc>
    2acc:	00c12703          	lw	a4,12(sp)
    2ad0:	00561613          	slli	a2,a2,0x5
    2ad4:	00c70633          	add	a2,a4,a2
    2ad8:	00e64283          	lbu	t0,14(a2)
    2adc:	00300713          	li	a4,3
    2ae0:	ec5768e3          	bltu	a4,t0,29b0 <software_render+0xc>
    2ae4:	00865703          	lhu	a4,8(a2)
    2ae8:	00462d03          	lw	s10,4(a2)
    2aec:	00171693          	slli	a3,a4,0x1
    2af0:	ecdd60e3          	bltu	s10,a3,29b0 <software_render+0xc>
    2af4:	06078a63          	beqz	a5,2b68 <software_render+0x1c4>
    2af8:	0065cf83          	lbu	t6,6(a1)
    2afc:	00059883          	lh	a7,0(a1)
    2b00:	00088a93          	mv	s5,a7
    2b04:	0008d463          	bgez	a7,2b0c <software_render+0x168>
    2b08:	00000a93          	li	s5,0
    2b0c:	00259783          	lh	a5,2(a1)
    2b10:	010a9a93          	slli	s5,s5,0x10
    2b14:	410ada93          	srai	s5,s5,0x10
    2b18:	00078813          	mv	a6,a5
    2b1c:	0007d463          	bgez	a5,2b24 <software_render+0x180>
    2b20:	00000813          	li	a6,0
    2b24:	01081813          	slli	a6,a6,0x10
    2b28:	41085813          	srai	a6,a6,0x10
    2b2c:	00e888b3          	add	a7,a7,a4
    2b30:	00080a13          	mv	s4,a6
    2b34:	011ed463          	bge	t4,a7,2b3c <software_render+0x198>
    2b38:	000e8893          	mv	a7,t4
    2b3c:	00a65f03          	lhu	t5,10(a2)
    2b40:	00ff0f33          	add	t5,t5,a5
    2b44:	01e4d463          	bge	s1,t5,2b4c <software_render+0x1a8>
    2b48:	00048f13          	mv	t5,s1
    2b4c:	03280833          	mul	a6,a6,s2
    2b50:	0012fd93          	andi	s11,t0,1
    2b54:	41f98bb3          	sub	s7,s3,t6
    2b58:	0022f293          	andi	t0,t0,2
    2b5c:	01ea4a63          	blt	s4,t5,2b70 <software_render+0x1cc>
    2b60:	00140413          	addi	s0,s0,1
    2b64:	f01ff06f          	j	2a64 <software_render+0xc0>
    2b68:	00f64f83          	lbu	t6,15(a2)
    2b6c:	f91ff06f          	j	2afc <software_render+0x158>
    2b70:	00259303          	lh	t1,2(a1)
    2b74:	00052c03          	lw	s8,0(a0)
    2b78:	00062783          	lw	a5,0(a2)
    2b7c:	406a0333          	sub	t1,s4,t1
    2b80:	03a30333          	mul	t1,t1,s10
    2b84:	01880c33          	add	s8,a6,s8
    2b88:	000a8393          	mv	t2,s5
    2b8c:	00f30333          	add	t1,t1,a5
    2b90:	0113c863          	blt	t2,a7,2ba0 <software_render+0x1fc>
    2b94:	001a0a13          	addi	s4,s4,1
    2b98:	01280833          	add	a6,a6,s2
    2b9c:	fc1ff06f          	j	2b5c <software_render+0x1b8>
    2ba0:	00059783          	lh	a5,0(a1)
    2ba4:	40f387b3          	sub	a5,t2,a5
    2ba8:	00179793          	slli	a5,a5,0x1
    2bac:	00f307b3          	add	a5,t1,a5
    2bb0:	0007d783          	lhu	a5,0(a5)
    2bb4:	000d8663          	beqz	s11,2bc0 <software_render+0x21c>
    2bb8:	00c65703          	lhu	a4,12(a2)
    2bbc:	08f70a63          	beq	a4,a5,2c50 <software_render+0x2ac>
    2bc0:	00139b13          	slli	s6,t2,0x1
    2bc4:	018b0b33          	add	s6,s6,s8
    2bc8:	08028263          	beqz	t0,2c4c <software_render+0x2a8>
    2bcc:	000b5e03          	lhu	t3,0(s6)
    2bd0:	0057d713          	srli	a4,a5,0x5
    2bd4:	03f77713          	andi	a4,a4,63
    2bd8:	005e5693          	srli	a3,t3,0x5
    2bdc:	03f6f693          	andi	a3,a3,63
    2be0:	037686b3          	mul	a3,a3,s7
    2be4:	00be5c93          	srli	s9,t3,0xb
    2be8:	01fe7e13          	andi	t3,t3,31
    2bec:	03f70733          	mul	a4,a4,t6
    2bf0:	00d70733          	add	a4,a4,a3
    2bf4:	00b7d693          	srli	a3,a5,0xb
    2bf8:	03f686b3          	mul	a3,a3,t6
    2bfc:	01f7f793          	andi	a5,a5,31
    2c00:	07f70713          	addi	a4,a4,127
    2c04:	037c8cb3          	mul	s9,s9,s7
    2c08:	03f787b3          	mul	a5,a5,t6
    2c0c:	019686b3          	add	a3,a3,s9
    2c10:	07f68693          	addi	a3,a3,127
    2c14:	037e0e33          	mul	t3,t3,s7
    2c18:	01c787b3          	add	a5,a5,t3
    2c1c:	0336d6b3          	divu	a3,a3,s3
    2c20:	07f78793          	addi	a5,a5,127
    2c24:	0337d7b3          	divu	a5,a5,s3
    2c28:	00b69693          	slli	a3,a3,0xb
    2c2c:	03375733          	divu	a4,a4,s3
    2c30:	00f6e6b3          	or	a3,a3,a5
    2c34:	01069693          	slli	a3,a3,0x10
    2c38:	0106d693          	srli	a3,a3,0x10
    2c3c:	00571713          	slli	a4,a4,0x5
    2c40:	01071713          	slli	a4,a4,0x10
    2c44:	01075713          	srli	a4,a4,0x10
    2c48:	00e6e7b3          	or	a5,a3,a4
    2c4c:	00fb1023          	sh	a5,0(s6)
    2c50:	00138393          	addi	t2,t2,1
    2c54:	f3dff06f          	j	2b90 <software_render+0x1ec>

00002c58 <text>:
    2c58:	fe010113          	addi	sp,sp,-32
    2c5c:	00004fb7          	lui	t6,0x4
    2c60:	000042b7          	lui	t0,0x4
    2c64:	00912c23          	sw	s1,24(sp)
    2c68:	01212a23          	sw	s2,20(sp)
    2c6c:	01312823          	sw	s3,16(sp)
    2c70:	00812e23          	sw	s0,28(sp)
    2c74:	01412623          	sw	s4,12(sp)
    2c78:	01512423          	sw	s5,8(sp)
    2c7c:	01612223          	sw	s6,4(sp)
    2c80:	01712023          	sw	s7,0(sp)
    2c84:	00271493          	slli	s1,a4,0x2
    2c88:	b3cf8f93          	addi	t6,t6,-1220 # 3b3c <alphabet.1>
    2c8c:	b0c28293          	addi	t0,t0,-1268 # 3b0c <shapes.0>
    2c90:	00300913          	li	s2,3
    2c94:	fff00993          	li	s3,-1
    2c98:	0006c883          	lbu	a7,0(a3)
    2c9c:	0e089263          	bnez	a7,2d80 <text+0x128>
    2ca0:	01c12403          	lw	s0,28(sp)
    2ca4:	01812483          	lw	s1,24(sp)
    2ca8:	01412903          	lw	s2,20(sp)
    2cac:	01012983          	lw	s3,16(sp)
    2cb0:	00c12a03          	lw	s4,12(sp)
    2cb4:	00812a83          	lw	s5,8(sp)
    2cb8:	00412b03          	lw	s6,4(sp)
    2cbc:	00012b83          	lw	s7,0(sp)
    2cc0:	02010113          	addi	sp,sp,32
    2cc4:	00008067          	ret
    2cc8:	0a689063          	bne	a7,t1,2d68 <text+0x110>
    2ccc:	00181813          	slli	a6,a6,0x1
    2cd0:	01028833          	add	a6,t0,a6
    2cd4:	00085a03          	lhu	s4,0(a6)
    2cd8:	00060f13          	mv	t5,a2
    2cdc:	00e00e93          	li	t4,14
    2ce0:	00058393          	mv	t2,a1
    2ce4:	00000e13          	li	t3,0
    2ce8:	41ce8833          	sub	a6,t4,t3
    2cec:	010a5833          	srl	a6,s4,a6
    2cf0:	00187813          	andi	a6,a6,1
    2cf4:	00e38ab3          	add	s5,t2,a4
    2cf8:	04080663          	beqz	a6,2d44 <text+0xec>
    2cfc:	00452b03          	lw	s6,4(a0)
    2d00:	000f0893          	mv	a7,t5
    2d04:	01e70bb3          	add	s7,a4,t5
    2d08:	00038813          	mv	a6,t2
    2d0c:	03687463          	bgeu	a6,s6,2d34 <text+0xdc>
    2d10:	00852303          	lw	t1,8(a0)
    2d14:	0268f063          	bgeu	a7,t1,2d34 <text+0xdc>
    2d18:	00c52403          	lw	s0,12(a0)
    2d1c:	00181313          	slli	t1,a6,0x1
    2d20:	02888433          	mul	s0,a7,s0
    2d24:	00830333          	add	t1,t1,s0
    2d28:	00052403          	lw	s0,0(a0)
    2d2c:	00830333          	add	t1,t1,s0
    2d30:	00f31023          	sh	a5,0(t1) # 10000000 <__freertos_irq_stack_top+0xfff9e30>
    2d34:	00180813          	addi	a6,a6,1
    2d38:	fd581ae3          	bne	a6,s5,2d0c <text+0xb4>
    2d3c:	00188893          	addi	a7,a7,1
    2d40:	fd7894e3          	bne	a7,s7,2d08 <text+0xb0>
    2d44:	001e0e13          	addi	t3,t3,1
    2d48:	000a8393          	mv	t2,s5
    2d4c:	f92e1ee3          	bne	t3,s2,2ce8 <text+0x90>
    2d50:	ffde8e93          	addi	t4,t4,-3
    2d54:	00ef0f33          	add	t5,t5,a4
    2d58:	f93e94e3          	bne	t4,s3,2ce0 <text+0x88>
    2d5c:	00168693          	addi	a3,a3,1
    2d60:	009585b3          	add	a1,a1,s1
    2d64:	f35ff06f          	j	2c98 <text+0x40>
    2d68:	00180813          	addi	a6,a6,1
    2d6c:	01f80333          	add	t1,a6,t6
    2d70:	00034303          	lbu	t1,0(t1)
    2d74:	f4031ae3          	bnez	t1,2cc8 <text+0x70>
    2d78:	00000a13          	li	s4,0
    2d7c:	f5dff06f          	j	2cd8 <text+0x80>
    2d80:	00000813          	li	a6,0
    2d84:	fe9ff06f          	j	2d6c <text+0x114>

00002d88 <number>:
    2d88:	00068793          	mv	a5,a3
    2d8c:	00a00693          	li	a3,10
    2d90:	02d7d6b3          	divu	a3,a5,a3
    2d94:	fd010113          	addi	sp,sp,-48
    2d98:	00410313          	addi	t1,sp,4
    2d9c:	02112623          	sw	ra,44(sp)
    2da0:	00000813          	li	a6,0
    2da4:	00030f13          	mv	t5,t1
    2da8:	00a00e93          	li	t4,10
    2dac:	00900f93          	li	t6,9
    2db0:	00080893          	mv	a7,a6
    2db4:	00130313          	addi	t1,t1,1
    2db8:	00180813          	addi	a6,a6,1
    2dbc:	03d6fe33          	remu	t3,a3,t4
    2dc0:	030e0e13          	addi	t3,t3,48
    2dc4:	ffc30fa3          	sb	t3,-1(t1)
    2dc8:	00068e13          	mv	t3,a3
    2dcc:	03d6d6b3          	divu	a3,a3,t4
    2dd0:	ffcfe0e3          	bltu	t6,t3,2db0 <number+0x28>
    2dd4:	01010e13          	addi	t3,sp,16
    2dd8:	00080313          	mv	t1,a6
    2ddc:	000e0693          	mv	a3,t3
    2de0:	fff30313          	addi	t1,t1,-1
    2de4:	006f0eb3          	add	t4,t5,t1
    2de8:	000ece83          	lbu	t4,0(t4)
    2dec:	001e0e13          	addi	t3,t3,1
    2df0:	ffde0fa3          	sb	t4,-1(t3)
    2df4:	fe0316e3          	bnez	t1,2de0 <number+0x58>
    2df8:	02080813          	addi	a6,a6,32
    2dfc:	00280833          	add	a6,a6,sp
    2e00:	02e00313          	li	t1,46
    2e04:	fe680823          	sb	t1,-16(a6)
    2e08:	02088813          	addi	a6,a7,32
    2e0c:	00a00893          	li	a7,10
    2e10:	00280833          	add	a6,a6,sp
    2e14:	fe0809a3          	sb	zero,-13(a6)
    2e18:	0317f7b3          	remu	a5,a5,a7
    2e1c:	03078793          	addi	a5,a5,48
    2e20:	fef80923          	sb	a5,-14(a6)
    2e24:	000107b7          	lui	a5,0x10
    2e28:	fff78793          	addi	a5,a5,-1 # ffff <__freertos_irq_stack_top+0x9e2f>
    2e2c:	e2dff0ef          	jal	ra,2c58 <text>
    2e30:	02c12083          	lw	ra,44(sp)
    2e34:	03010113          	addi	sp,sp,48
    2e38:	00008067          	ret

00002e3c <benchmark_screen>:
    2e3c:	fc010113          	addi	sp,sp,-64
    2e40:	03312623          	sw	s3,44(sp)
    2e44:	00452983          	lw	s3,4(a0)
    2e48:	02812c23          	sw	s0,56(sp)
    2e4c:	03212823          	sw	s2,48(sp)
    2e50:	01712e23          	sw	s7,28(sp)
    2e54:	01812c23          	sw	s8,24(sp)
    2e58:	02112e23          	sw	ra,60(sp)
    2e5c:	02912a23          	sw	s1,52(sp)
    2e60:	03412423          	sw	s4,40(sp)
    2e64:	03512223          	sw	s5,36(sp)
    2e68:	03612023          	sw	s6,32(sp)
    2e6c:	01912a23          	sw	s9,20(sp)
    2e70:	01a12823          	sw	s10,16(sp)
    2e74:	09f00793          	li	a5,159
    2e78:	00050413          	mv	s0,a0
    2e7c:	00058c13          	mv	s8,a1
    2e80:	00060b93          	mv	s7,a2
    2e84:	00100913          	li	s2,1
    2e88:	0137f663          	bgeu	a5,s3,2e94 <benchmark_screen+0x58>
    2e8c:	0a000913          	li	s2,160
    2e90:	0329d933          	divu	s2,s3,s2
    2e94:	00c00a13          	li	s4,12
    2e98:	00842483          	lw	s1,8(s0)
    2e9c:	0049da93          	srli	s5,s3,0x4
    2ea0:	00010b37          	lui	s6,0x10
    2ea4:	0034d493          	srli	s1,s1,0x3
    2ea8:	000046b7          	lui	a3,0x4
    2eac:	fe0b0793          	addi	a5,s6,-32 # ffe0 <__freertos_irq_stack_top+0x9e10>
    2eb0:	00090713          	mv	a4,s2
    2eb4:	00048613          	mv	a2,s1
    2eb8:	000a8593          	mv	a1,s5
    2ebc:	00040513          	mv	a0,s0
    2ec0:	ae868693          	addi	a3,a3,-1304 # 3ae8 <_data+0xbc>
    2ec4:	d95ff0ef          	jal	ra,2c58 <text>
    2ec8:	0019d993          	srli	s3,s3,0x1
    2ecc:	000046b7          	lui	a3,0x4
    2ed0:	00090713          	mv	a4,s2
    2ed4:	00048613          	mv	a2,s1
    2ed8:	00098593          	mv	a1,s3
    2edc:	00040513          	mv	a0,s0
    2ee0:	7ff00793          	li	a5,2047
    2ee4:	aec68693          	addi	a3,a3,-1300 # 3aec <_data+0xc0>
    2ee8:	00195c93          	srli	s9,s2,0x1
    2eec:	d6dff0ef          	jal	ra,2c58 <text>
    2ef0:	001c8c93          	addi	s9,s9,1
    2ef4:	00004d37          	lui	s10,0x4
    2ef8:	fffb0793          	addi	a5,s6,-1
    2efc:	000c8713          	mv	a4,s9
    2f00:	af4d0693          	addi	a3,s10,-1292 # 3af4 <_data+0xc8>
    2f04:	000a8593          	mv	a1,s5
    2f08:	00040513          	mv	a0,s0
    2f0c:	03490a33          	mul	s4,s2,s4
    2f10:	009a04b3          	add	s1,s4,s1
    2f14:	00048613          	mv	a2,s1
    2f18:	d41ff0ef          	jal	ra,2c58 <text>
    2f1c:	fffb0793          	addi	a5,s6,-1
    2f20:	000c8713          	mv	a4,s9
    2f24:	af4d0693          	addi	a3,s10,-1292
    2f28:	00048613          	mv	a2,s1
    2f2c:	00098593          	mv	a1,s3
    2f30:	00040513          	mv	a0,s0
    2f34:	d25ff0ef          	jal	ra,2c58 <text>
    2f38:	00391d13          	slli	s10,s2,0x3
    2f3c:	000c2683          	lw	a3,0(s8)
    2f40:	009d04b3          	add	s1,s10,s1
    2f44:	00090713          	mv	a4,s2
    2f48:	00048613          	mv	a2,s1
    2f4c:	000a8593          	mv	a1,s5
    2f50:	00040513          	mv	a0,s0
    2f54:	e35ff0ef          	jal	ra,2d88 <number>
    2f58:	004c2683          	lw	a3,4(s8)
    2f5c:	00090713          	mv	a4,s2
    2f60:	00048613          	mv	a2,s1
    2f64:	00098593          	mv	a1,s3
    2f68:	00040513          	mv	a0,s0
    2f6c:	e1dff0ef          	jal	ra,2d88 <number>
    2f70:	009a04b3          	add	s1,s4,s1
    2f74:	00004a37          	lui	s4,0x4
    2f78:	fffb0793          	addi	a5,s6,-1
    2f7c:	000c8713          	mv	a4,s9
    2f80:	b00a0693          	addi	a3,s4,-1280 # 3b00 <_data+0xd4>
    2f84:	00048613          	mv	a2,s1
    2f88:	000a8593          	mv	a1,s5
    2f8c:	00040513          	mv	a0,s0
    2f90:	cc9ff0ef          	jal	ra,2c58 <text>
    2f94:	fffb0793          	addi	a5,s6,-1
    2f98:	000c8713          	mv	a4,s9
    2f9c:	b00a0693          	addi	a3,s4,-1280
    2fa0:	00048613          	mv	a2,s1
    2fa4:	00098593          	mv	a1,s3
    2fa8:	00040513          	mv	a0,s0
    2fac:	cadff0ef          	jal	ra,2c58 <text>
    2fb0:	000ba683          	lw	a3,0(s7)
    2fb4:	009d0633          	add	a2,s10,s1
    2fb8:	00090713          	mv	a4,s2
    2fbc:	000a8593          	mv	a1,s5
    2fc0:	00040513          	mv	a0,s0
    2fc4:	00c12623          	sw	a2,12(sp)
    2fc8:	dc1ff0ef          	jal	ra,2d88 <number>
    2fcc:	00040513          	mv	a0,s0
    2fd0:	03812403          	lw	s0,56(sp)
    2fd4:	004ba683          	lw	a3,4(s7)
    2fd8:	00c12603          	lw	a2,12(sp)
    2fdc:	03c12083          	lw	ra,60(sp)
    2fe0:	03412483          	lw	s1,52(sp)
    2fe4:	02812a03          	lw	s4,40(sp)
    2fe8:	02412a83          	lw	s5,36(sp)
    2fec:	02012b03          	lw	s6,32(sp)
    2ff0:	01c12b83          	lw	s7,28(sp)
    2ff4:	01812c03          	lw	s8,24(sp)
    2ff8:	01412c83          	lw	s9,20(sp)
    2ffc:	01012d03          	lw	s10,16(sp)
    3000:	00090713          	mv	a4,s2
    3004:	00098593          	mv	a1,s3
    3008:	03012903          	lw	s2,48(sp)
    300c:	02c12983          	lw	s3,44(sp)
    3010:	04010113          	addi	sp,sp,64
    3014:	d75ff06f          	j	2d88 <number>

00003018 <game_assets_init>:
    3018:	f9010113          	addi	sp,sp,-112
    301c:	06812623          	sw	s0,108(sp)
    3020:	06912423          	sw	s1,104(sp)
    3024:	07212223          	sw	s2,100(sp)
    3028:	07312023          	sw	s3,96(sp)
    302c:	05412e23          	sw	s4,92(sp)
    3030:	05512c23          	sw	s5,88(sp)
    3034:	05612a23          	sw	s6,84(sp)
    3038:	05712823          	sw	s7,80(sp)
    303c:	05812623          	sw	s8,76(sp)
    3040:	05912423          	sw	s9,72(sp)
    3044:	05a12223          	sw	s10,68(sp)
    3048:	05b12023          	sw	s11,64(sp)
    304c:	00b12a23          	sw	a1,20(sp)
    3050:	02d12023          	sw	a3,32(sp)
    3054:	4c050e63          	beqz	a0,3530 <game_assets_init+0x518>
    3058:	00050793          	mv	a5,a0
    305c:	ffe00513          	li	a0,-2
    3060:	4c058a63          	beqz	a1,3534 <game_assets_init+0x51c>
    3064:	00100693          	li	a3,1
    3068:	00d70663          	beq	a4,a3,3074 <game_assets_init+0x5c>
    306c:	00400693          	li	a3,4
    3070:	4cd71263          	bne	a4,a3,3534 <game_assets_init+0x51c>
    3074:	07f67693          	andi	a3,a2,127
    3078:	ffe00513          	li	a0,-2
    307c:	4a069c63          	bnez	a3,3534 <game_assets_init+0x51c>
    3080:	00078593          	mv	a1,a5
    3084:	000047b7          	lui	a5,0x4
    3088:	c3078793          	addi	a5,a5,-976 # 3c30 <digits>
    308c:	02f12623          	sw	a5,44(sp)
    3090:	000047b7          	lui	a5,0x4
    3094:	c0c78793          	addi	a5,a5,-1012 # 3c0c <labels.2>
    3098:	02f12823          	sw	a5,48(sp)
    309c:	000047b7          	lui	a5,0x4
    30a0:	9c978793          	addi	a5,a5,-1591 # 39c9 <__udivdi3+0x455>
    30a4:	02f12a23          	sw	a5,52(sp)
    30a8:	000047b7          	lui	a5,0x4
    30ac:	00010f37          	lui	t5,0x10
    30b0:	b5478793          	addi	a5,a5,-1196 # 3b54 <font.1>
    30b4:	00175a13          	srli	s4,a4,0x1
    30b8:	81818413          	addi	s0,gp,-2024 # 3d50 <colors.0>
    30bc:	00000513          	li	a0,0
    30c0:	ff700293          	li	t0,-9
    30c4:	02000893          	li	a7,32
    30c8:	81ff0813          	addi	a6,t5,-2017 # f81f <__freertos_irq_stack_top+0x964f>
    30cc:	02f12e23          	sw	a5,60(sp)
    30d0:	01500793          	li	a5,21
    30d4:	00088e13          	mv	t3,a7
    30d8:	00d7f663          	bgeu	a5,a3,30e4 <game_assets_init+0xcc>
    30dc:	01000e13          	li	t3,16
    30e0:	04000893          	li	a7,64
    30e4:	0000d7b7          	lui	a5,0xd
    30e8:	ffb78793          	addi	a5,a5,-5 # cffb <__freertos_irq_stack_top+0x6e2b>
    30ec:	02f12c23          	sw	a5,56(sp)
    30f0:	0600006f          	j	3150 <game_assets_init+0x138>
    30f4:	01400793          	li	a5,20
    30f8:	02f68e63          	beq	a3,a5,3134 <game_assets_init+0x11c>
    30fc:	00100793          	li	a5,1
    3100:	04f68263          	beq	a3,a5,3144 <game_assets_init+0x12c>
    3104:	00600793          	li	a5,6
    3108:	16f68263          	beq	a3,a5,326c <game_assets_init+0x254>
    310c:	01012783          	lw	a5,16(sp)
    3110:	ff878293          	addi	t0,a5,-8
    3114:	00900793          	li	a5,9
    3118:	1657f263          	bgeu	a5,t0,327c <game_assets_init+0x264>
    311c:	01500793          	li	a5,21
    3120:	01000893          	li	a7,16
    3124:	faf696e3          	bne	a3,a5,30d0 <game_assets_init+0xb8>
    3128:	2d000e13          	li	t3,720
    312c:	00400893          	li	a7,4
    3130:	0200006f          	j	3150 <game_assets_init+0x138>
    3134:	00b00293          	li	t0,11
    3138:	02000e13          	li	t3,32
    313c:	02000893          	li	a7,32
    3140:	0100006f          	j	3150 <game_assets_init+0x138>
    3144:	ff800293          	li	t0,-8
    3148:	04000e13          	li	t3,64
    314c:	04000893          	li	a7,64
    3150:	02e8d8b3          	divu	a7,a7,a4
    3154:	02012303          	lw	t1,32(sp)
    3158:	00050e93          	mv	t4,a0
    315c:	00d12823          	sw	a3,16(sp)
    3160:	02ee5e33          	divu	t3,t3,a4
    3164:	00189393          	slli	t2,a7,0x1
    3168:	00f38393          	addi	t2,t2,15
    316c:	ff03f393          	andi	t2,t2,-16
    3170:	027e07b3          	mul	a5,t3,t2
    3174:	07f78793          	addi	a5,a5,127
    3178:	f807f793          	andi	a5,a5,-128
    317c:	00a78533          	add	a0,a5,a0
    3180:	3ea36663          	bltu	t1,a0,356c <game_assets_init+0x554>
    3184:	01d60333          	add	t1,a2,t4
    3188:	00f304b3          	add	s1,t1,a5
    318c:	00c33933          	sltu	s2,t1,a2
    3190:	0064bfb3          	sltu	t6,s1,t1
    3194:	012f8fb3          	add	t6,t6,s2
    3198:	3c0f9a63          	bnez	t6,356c <game_assets_init+0x554>
    319c:	10000fb7          	lui	t6,0x10000
    31a0:	3c9fe663          	bltu	t6,s1,356c <game_assets_init+0x554>
    31a4:	0065a023          	sw	t1,0(a1)
    31a8:	81f00313          	li	t1,-2017
    31ac:	00659623          	sh	t1,12(a1)
    31b0:	00100313          	li	t1,1
    31b4:	00658723          	sb	t1,14(a1)
    31b8:	0065a823          	sw	t1,16(a1)
    31bc:	01412303          	lw	t1,20(sp)
    31c0:	fff00f93          	li	t6,-1
    31c4:	0075a223          	sw	t2,4(a1)
    31c8:	01d30333          	add	t1,t1,t4
    31cc:	00612623          	sw	t1,12(sp)
    31d0:	01159423          	sh	a7,8(a1)
    31d4:	01c59523          	sh	t3,10(a1)
    31d8:	01f587a3          	sb	t6,15(a1)
    31dc:	0005aa23          	sw	zero,20(a1)
    31e0:	0005ac23          	sw	zero,24(a1)
    31e4:	0005ae23          	sw	zero,28(a1)
    31e8:	00000313          	li	t1,0
    31ec:	08f31e63          	bne	t1,a5,3288 <game_assets_init+0x270>
    31f0:	02c12303          	lw	t1,44(sp)
    31f4:	00129793          	slli	a5,t0,0x1
    31f8:	00000b13          	li	s6,0
    31fc:	00f307b3          	add	a5,t1,a5
    3200:	02f12223          	sw	a5,36(sp)
    3204:	00900313          	li	t1,9
    3208:	fea68793          	addi	a5,a3,-22
    320c:	026787b3          	mul	a5,a5,t1
    3210:	03012303          	lw	t1,48(sp)
    3214:	000a0f93          	mv	t6,s4
    3218:	00000c13          	li	s8,0
    321c:	00f307b3          	add	a5,t1,a5
    3220:	02f12423          	sw	a5,40(sp)
    3224:	2fcc0463          	beq	s8,t3,350c <game_assets_init+0x4f4>
    3228:	002fdb93          	srli	s7,t6,0x2
    322c:	00300793          	li	a5,3
    3230:	02fb87b3          	mul	a5,s7,a5
    3234:	00e00313          	li	t1,14
    3238:	01000493          	li	s1,16
    323c:	414484b3          	sub	s1,s1,s4
    3240:	00000a93          	li	s5,0
    3244:	01500c93          	li	s9,21
    3248:	00600913          	li	s2,6
    324c:	40f307b3          	sub	a5,t1,a5
    3250:	00f12e23          	sw	a5,28(sp)
    3254:	001fd793          	srli	a5,t6,0x1
    3258:	00f12c23          	sw	a5,24(sp)
    325c:	00c12783          	lw	a5,12(sp)
    3260:	000a0313          	mv	t1,s4
    3264:	016789b3          	add	s3,a5,s6
    3268:	0d00006f          	j	3338 <game_assets_init+0x320>
    326c:	ffd00293          	li	t0,-3
    3270:	01800e13          	li	t3,24
    3274:	00800893          	li	a7,8
    3278:	ed9ff06f          	j	3150 <game_assets_init+0x138>
    327c:	01400e13          	li	t3,20
    3280:	00c00893          	li	a7,12
    3284:	ecdff06f          	j	3150 <game_assets_init+0x138>
    3288:	00c12e83          	lw	t4,12(sp)
    328c:	006e8eb3          	add	t4,t4,t1
    3290:	000e8023          	sb	zero,0(t4)
    3294:	00130313          	addi	t1,t1,1
    3298:	f55ff06f          	j	31ec <game_assets_init+0x1d4>
    329c:	0adcf863          	bgeu	s9,a3,334c <game_assets_init+0x334>
    32a0:	02f00e93          	li	t4,47
    32a4:	00080793          	mv	a5,a6
    32a8:	066eea63          	bltu	t4,t1,331c <game_assets_init+0x304>
    32ac:	032357b3          	divu	a5,t1,s2
    32b0:	02812e83          	lw	t4,40(sp)
    32b4:	00fe87b3          	add	a5,t4,a5
    32b8:	0007ce83          	lbu	t4,0(a5)
    32bc:	00080793          	mv	a5,a6
    32c0:	040e8e63          	beqz	t4,331c <game_assets_init+0x304>
    32c4:	00d00d13          	li	s10,13
    32c8:	05fd6a63          	bltu	s10,t6,331c <game_assets_init+0x304>
    32cc:	03237d33          	remu	s10,t1,s2
    32d0:	00500d93          	li	s11,5
    32d4:	05bd0463          	beq	s10,s11,331c <game_assets_init+0x304>
    32d8:	00700793          	li	a5,7
    32dc:	fbfe8e93          	addi	t4,t4,-65
    32e0:	02fe8eb3          	mul	t4,t4,a5
    32e4:	03c12783          	lw	a5,60(sp)
    32e8:	01d78eb3          	add	t4,a5,t4
    32ec:	01812783          	lw	a5,24(sp)
    32f0:	00fe8eb3          	add	t4,t4,a5
    32f4:	000ece83          	lbu	t4,0(t4)
    32f8:	01000793          	li	a5,16
    32fc:	01a7d7b3          	srl	a5,a5,s10
    3300:	00fefeb3          	and	t4,t4,a5
    3304:	00080793          	mv	a5,a6
    3308:	000e8a63          	beqz	t4,331c <game_assets_init+0x304>
    330c:	01600e93          	li	t4,22
    3310:	d20f0793          	addi	a5,t5,-736
    3314:	01d69463          	bne	a3,t4,331c <game_assets_init+0x304>
    3318:	7e000793          	li	a5,2016
    331c:	00f98023          	sb	a5,0(s3)
    3320:	0087d793          	srli	a5,a5,0x8
    3324:	00f980a3          	sb	a5,1(s3)
    3328:	001a8a93          	addi	s5,s5,1
    332c:	00298993          	addi	s3,s3,2
    3330:	00e30333          	add	t1,t1,a4
    3334:	40e484b3          	sub	s1,s1,a4
    3338:	f71a92e3          	bne	s5,a7,329c <game_assets_init+0x284>
    333c:	001c0c13          	addi	s8,s8,1
    3340:	00ef8fb3          	add	t6,t6,a4
    3344:	007b0b33          	add	s6,s6,t2
    3348:	eddff06f          	j	3224 <game_assets_init+0x20c>
    334c:	03412783          	lw	a5,52(sp)
    3350:	fd9686e3          	beq	a3,s9,331c <game_assets_init+0x304>
    3354:	00900793          	li	a5,9
    3358:	0257e863          	bltu	a5,t0,3388 <game_assets_init+0x370>
    335c:	02412783          	lw	a5,36(sp)
    3360:	01c12d03          	lw	s10,28(sp)
    3364:	0007de83          	lhu	t4,0(a5)
    3368:	00235793          	srli	a5,t1,0x2
    336c:	40fd07b3          	sub	a5,s10,a5
    3370:	40fedeb3          	sra	t4,t4,a5
    3374:	001efe93          	andi	t4,t4,1
    3378:	00080793          	mv	a5,a6
    337c:	fa0e80e3          	beqz	t4,331c <game_assets_init+0x304>
    3380:	03812783          	lw	a5,56(sp)
    3384:	f99ff06f          	j	331c <game_assets_init+0x304>
    3388:	0f268063          	beq	a3,s2,3468 <game_assets_init+0x450>
    338c:	04d96263          	bltu	s2,a3,33d0 <game_assets_init+0x3b8>
    3390:	0e068a63          	beqz	a3,3484 <game_assets_init+0x46c>
    3394:	00100793          	li	a5,1
    3398:	12f68463          	beq	a3,a5,34c0 <game_assets_init+0x4a8>
    339c:	ff830e93          	addi	t4,t1,-8
    33a0:	ff8f8793          	addi	a5,t6,-8 # ffffff8 <__freertos_irq_stack_top+0xfff9e28>
    33a4:	02f787b3          	mul	a5,a5,a5
    33a8:	03100d13          	li	s10,49
    33ac:	03de8eb3          	mul	t4,t4,t4
    33b0:	00fe8eb3          	add	t4,t4,a5
    33b4:	00080793          	mv	a5,a6
    33b8:	f7dd42e3          	blt	s10,t4,331c <game_assets_init+0x304>
    33bc:	00800d13          	li	s10,8
    33c0:	ffff0793          	addi	a5,t5,-1
    33c4:	f5dd5ce3          	bge	s10,t4,331c <game_assets_init+0x304>
    33c8:	ffc45783          	lhu	a5,-4(s0)
    33cc:	f51ff06f          	j	331c <game_assets_init+0x304>
    33d0:	01300793          	li	a5,19
    33d4:	04f68a63          	beq	a3,a5,3428 <game_assets_init+0x410>
    33d8:	01400793          	li	a5,20
    33dc:	06f68463          	beq	a3,a5,3444 <game_assets_init+0x42c>
    33e0:	ff830e93          	addi	t4,t1,-8
    33e4:	ff8f8793          	addi	a5,t6,-8
    33e8:	02f78db3          	mul	s11,a5,a5
    33ec:	03de8d33          	mul	s10,t4,t4
    33f0:	01bd0d33          	add	s10,s10,s11
    33f4:	00700d93          	li	s11,7
    33f8:	11b69063          	bne	a3,s11,34f8 <game_assets_init+0x4e0>
    33fc:	41fedd13          	srai	s10,t4,0x1f
    3400:	01dd4eb3          	xor	t4,s10,t4
    3404:	41ae8eb3          	sub	t4,t4,s10
    3408:	41f7dd13          	srai	s10,a5,0x1f
    340c:	00fd47b3          	xor	a5,s10,a5
    3410:	41a787b3          	sub	a5,a5,s10
    3414:	00fe8eb3          	add	t4,t4,a5
    3418:	00080793          	mv	a5,a6
    341c:	f1d6c0e3          	blt	a3,t4,331c <game_assets_init+0x304>
    3420:	67f00793          	li	a5,1663
    3424:	ef9ff06f          	j	331c <game_assets_init+0x304>
    3428:	ff430e93          	addi	t4,t1,-12
    342c:	00700d13          	li	s10,7
    3430:	00080793          	mv	a5,a6
    3434:	efdd74e3          	bgeu	s10,t4,331c <game_assets_init+0x304>
    3438:	000107b7          	lui	a5,0x10
    343c:	fc078793          	addi	a5,a5,-64 # ffc0 <__freertos_irq_stack_top+0x9df0>
    3440:	eddff06f          	j	331c <game_assets_init+0x304>
    3444:	00235e93          	srli	t4,t1,0x2
    3448:	800f0793          	addi	a5,t5,-2048
    344c:	eddb88e3          	beq	s7,t4,331c <game_assets_init+0x304>
    3450:	01db8eb3          	add	t4,s7,t4
    3454:	00700d13          	li	s10,7
    3458:	00080793          	mv	a5,a6
    345c:	edae90e3          	bne	t4,s10,331c <game_assets_init+0x304>
    3460:	800f0793          	addi	a5,t5,-2048
    3464:	eb9ff06f          	j	331c <game_assets_init+0x304>
    3468:	ffe30e93          	addi	t4,t1,-2
    346c:	00300d13          	li	s10,3
    3470:	00080793          	mv	a5,a6
    3474:	ebdd64e3          	bltu	s10,t4,331c <game_assets_init+0x304>
    3478:	000087b7          	lui	a5,0x8
    347c:	fff78793          	addi	a5,a5,-1 # 7fff <__freertos_irq_stack_top+0x1e2f>
    3480:	e9dff06f          	j	331c <game_assets_init+0x304>
    3484:	ff030d13          	addi	s10,t1,-16
    3488:	000d5463          	bgez	s10,3490 <game_assets_init+0x478>
    348c:	00048d13          	mv	s10,s1
    3490:	ffcf8e93          	addi	t4,t6,-4
    3494:	01800d93          	li	s11,24
    3498:	00080793          	mv	a5,a6
    349c:	e9dde0e3          	bltu	s11,t4,331c <game_assets_init+0x304>
    34a0:	001ede93          	srli	t4,t4,0x1
    34a4:	001e8e93          	addi	t4,t4,1
    34a8:	e7aeeae3          	bltu	t4,s10,331c <game_assets_init+0x304>
    34ac:	00200e93          	li	t4,2
    34b0:	67f00793          	li	a5,1663
    34b4:	e7aec4e3          	blt	t4,s10,331c <game_assets_init+0x304>
    34b8:	ffff0793          	addi	a5,t5,-1
    34bc:	e61ff06f          	j	331c <game_assets_init+0x304>
    34c0:	fe030e93          	addi	t4,t1,-32
    34c4:	fe0f8793          	addi	a5,t6,-32
    34c8:	02f787b3          	mul	a5,a5,a5
    34cc:	2a300d13          	li	s10,675
    34d0:	03de8eb3          	mul	t4,t4,t4
    34d4:	00fe8eb3          	add	t4,t4,a5
    34d8:	00080793          	mv	a5,a6
    34dc:	e5dd40e3          	blt	s10,t4,331c <game_assets_init+0x304>
    34e0:	000087b7          	lui	a5,0x8
    34e4:	0ff00d13          	li	s10,255
    34e8:	81f78793          	addi	a5,a5,-2017 # 781f <__freertos_irq_stack_top+0x164f>
    34ec:	e3dd48e3          	blt	s10,t4,331c <game_assets_init+0x304>
    34f0:	d00f0793          	addi	a5,t5,-768
    34f4:	e29ff06f          	j	331c <game_assets_init+0x304>
    34f8:	03000e93          	li	t4,48
    34fc:	00080793          	mv	a5,a6
    3500:	e1aecee3          	blt	t4,s10,331c <game_assets_init+0x304>
    3504:	fe0f0793          	addi	a5,t5,-32
    3508:	e15ff06f          	j	331c <game_assets_init+0x304>
    350c:	00168693          	addi	a3,a3,1
    3510:	01a00793          	li	a5,26
    3514:	00240413          	addi	s0,s0,2
    3518:	02058593          	addi	a1,a1,32
    351c:	00f68c63          	beq	a3,a5,3534 <game_assets_init+0x51c>
    3520:	01300793          	li	a5,19
    3524:	bcf698e3          	bne	a3,a5,30f4 <game_assets_init+0xdc>
    3528:	00a00293          	li	t0,10
    352c:	c0dff06f          	j	3138 <game_assets_init+0x120>
    3530:	ffe00513          	li	a0,-2
    3534:	06c12403          	lw	s0,108(sp)
    3538:	06812483          	lw	s1,104(sp)
    353c:	06412903          	lw	s2,100(sp)
    3540:	06012983          	lw	s3,96(sp)
    3544:	05c12a03          	lw	s4,92(sp)
    3548:	05812a83          	lw	s5,88(sp)
    354c:	05412b03          	lw	s6,84(sp)
    3550:	05012b83          	lw	s7,80(sp)
    3554:	04c12c03          	lw	s8,76(sp)
    3558:	04812c83          	lw	s9,72(sp)
    355c:	04412d03          	lw	s10,68(sp)
    3560:	04012d83          	lw	s11,64(sp)
    3564:	07010113          	addi	sp,sp,112
    3568:	00008067          	ret
    356c:	ffc00513          	li	a0,-4
    3570:	fc5ff06f          	j	3534 <game_assets_init+0x51c>

00003574 <__udivdi3>:
    3574:	00060813          	mv	a6,a2
    3578:	00050893          	mv	a7,a0
    357c:	00058713          	mv	a4,a1
    3580:	0e069263          	bnez	a3,3664 <__udivdi3+0xf0>
    3584:	14c5f263          	bgeu	a1,a2,36c8 <__udivdi3+0x154>
    3588:	000107b7          	lui	a5,0x10
    358c:	20f66263          	bltu	a2,a5,3790 <__udivdi3+0x21c>
    3590:	010007b7          	lui	a5,0x1000
    3594:	00f637b3          	sltu	a5,a2,a5
    3598:	40f007b3          	neg	a5,a5
    359c:	ff87f793          	andi	a5,a5,-8
    35a0:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xff9e48>
    35a4:	00f65333          	srl	t1,a2,a5
    35a8:	00000697          	auipc	a3,0x0
    35ac:	69c68693          	addi	a3,a3,1692 # 3c44 <__clz_tab>
    35b0:	006686b3          	add	a3,a3,t1
    35b4:	0006c683          	lbu	a3,0(a3)
    35b8:	02000313          	li	t1,32
    35bc:	00f687b3          	add	a5,a3,a5
    35c0:	40f306b3          	sub	a3,t1,a5
    35c4:	00f30c63          	beq	t1,a5,35dc <__udivdi3+0x68>
    35c8:	00d59733          	sll	a4,a1,a3
    35cc:	00f557b3          	srl	a5,a0,a5
    35d0:	00d61833          	sll	a6,a2,a3
    35d4:	00e7e733          	or	a4,a5,a4
    35d8:	00d518b3          	sll	a7,a0,a3
    35dc:	01085613          	srli	a2,a6,0x10
    35e0:	02c75533          	divu	a0,a4,a2
    35e4:	01081693          	slli	a3,a6,0x10
    35e8:	0106d693          	srli	a3,a3,0x10
    35ec:	0108d793          	srli	a5,a7,0x10
    35f0:	02c77733          	remu	a4,a4,a2
    35f4:	02a685b3          	mul	a1,a3,a0
    35f8:	01071713          	slli	a4,a4,0x10
    35fc:	00e7e7b3          	or	a5,a5,a4
    3600:	00b7fc63          	bgeu	a5,a1,3618 <__udivdi3+0xa4>
    3604:	00f807b3          	add	a5,a6,a5
    3608:	fff50713          	addi	a4,a0,-1
    360c:	0107e463          	bltu	a5,a6,3614 <__udivdi3+0xa0>
    3610:	40b7e263          	bltu	a5,a1,3a14 <__udivdi3+0x4a0>
    3614:	00070513          	mv	a0,a4
    3618:	40b787b3          	sub	a5,a5,a1
    361c:	02c7d733          	divu	a4,a5,a2
    3620:	01089893          	slli	a7,a7,0x10
    3624:	0108d893          	srli	a7,a7,0x10
    3628:	02c7f7b3          	remu	a5,a5,a2
    362c:	02e686b3          	mul	a3,a3,a4
    3630:	01079793          	slli	a5,a5,0x10
    3634:	00f8e8b3          	or	a7,a7,a5
    3638:	00d8fe63          	bgeu	a7,a3,3654 <__udivdi3+0xe0>
    363c:	011808b3          	add	a7,a6,a7
    3640:	fff70793          	addi	a5,a4,-1
    3644:	0108e663          	bltu	a7,a6,3650 <__udivdi3+0xdc>
    3648:	ffe70713          	addi	a4,a4,-2
    364c:	00d8e463          	bltu	a7,a3,3654 <__udivdi3+0xe0>
    3650:	00078713          	mv	a4,a5
    3654:	01051513          	slli	a0,a0,0x10
    3658:	00e56533          	or	a0,a0,a4
    365c:	00000593          	li	a1,0
    3660:	00008067          	ret
    3664:	00d5f863          	bgeu	a1,a3,3674 <__udivdi3+0x100>
    3668:	00000593          	li	a1,0
    366c:	00000513          	li	a0,0
    3670:	00008067          	ret
    3674:	000107b7          	lui	a5,0x10
    3678:	1ef6ea63          	bltu	a3,a5,386c <__udivdi3+0x2f8>
    367c:	010007b7          	lui	a5,0x1000
    3680:	00f6b7b3          	sltu	a5,a3,a5
    3684:	40f007b3          	neg	a5,a5
    3688:	ff87f793          	andi	a5,a5,-8
    368c:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xff9e48>
    3690:	00f6d833          	srl	a6,a3,a5
    3694:	00000717          	auipc	a4,0x0
    3698:	5b070713          	addi	a4,a4,1456 # 3c44 <__clz_tab>
    369c:	01070733          	add	a4,a4,a6
    36a0:	00074703          	lbu	a4,0(a4)
    36a4:	02000893          	li	a7,32
    36a8:	00f70733          	add	a4,a4,a5
    36ac:	40e88833          	sub	a6,a7,a4
    36b0:	1ee89663          	bne	a7,a4,389c <__udivdi3+0x328>
    36b4:	32b6e463          	bltu	a3,a1,39dc <__udivdi3+0x468>
    36b8:	00c53533          	sltu	a0,a0,a2
    36bc:	00154513          	xori	a0,a0,1
    36c0:	00000593          	li	a1,0
    36c4:	00008067          	ret
    36c8:	0c060c63          	beqz	a2,37a0 <__udivdi3+0x22c>
    36cc:	000107b7          	lui	a5,0x10
    36d0:	2ef67c63          	bgeu	a2,a5,39c8 <__udivdi3+0x454>
    36d4:	10063713          	sltiu	a4,a2,256
    36d8:	00174713          	xori	a4,a4,1
    36dc:	00371713          	slli	a4,a4,0x3
    36e0:	00e656b3          	srl	a3,a2,a4
    36e4:	00000797          	auipc	a5,0x0
    36e8:	56078793          	addi	a5,a5,1376 # 3c44 <__clz_tab>
    36ec:	00d787b3          	add	a5,a5,a3
    36f0:	0007c783          	lbu	a5,0(a5)
    36f4:	02000693          	li	a3,32
    36f8:	00e787b3          	add	a5,a5,a4
    36fc:	40f68eb3          	sub	t4,a3,a5
    3700:	0cf69463          	bne	a3,a5,37c8 <__udivdi3+0x254>
    3704:	40c587b3          	sub	a5,a1,a2
    3708:	01065693          	srli	a3,a2,0x10
    370c:	01061613          	slli	a2,a2,0x10
    3710:	01065613          	srli	a2,a2,0x10
    3714:	00100593          	li	a1,1
    3718:	02d7d533          	divu	a0,a5,a3
    371c:	0108d713          	srli	a4,a7,0x10
    3720:	02d7f7b3          	remu	a5,a5,a3
    3724:	02c50333          	mul	t1,a0,a2
    3728:	01079793          	slli	a5,a5,0x10
    372c:	00f767b3          	or	a5,a4,a5
    3730:	0067fc63          	bgeu	a5,t1,3748 <__udivdi3+0x1d4>
    3734:	00f807b3          	add	a5,a6,a5
    3738:	fff50713          	addi	a4,a0,-1
    373c:	0107e463          	bltu	a5,a6,3744 <__udivdi3+0x1d0>
    3740:	2c67e463          	bltu	a5,t1,3a08 <__udivdi3+0x494>
    3744:	00070513          	mv	a0,a4
    3748:	406787b3          	sub	a5,a5,t1
    374c:	02d7d733          	divu	a4,a5,a3
    3750:	01089893          	slli	a7,a7,0x10
    3754:	0108d893          	srli	a7,a7,0x10
    3758:	02d7f7b3          	remu	a5,a5,a3
    375c:	02c70633          	mul	a2,a4,a2
    3760:	01079793          	slli	a5,a5,0x10
    3764:	00f8e8b3          	or	a7,a7,a5
    3768:	00c8fe63          	bgeu	a7,a2,3784 <__udivdi3+0x210>
    376c:	011808b3          	add	a7,a6,a7
    3770:	fff70793          	addi	a5,a4,-1
    3774:	0108e663          	bltu	a7,a6,3780 <__udivdi3+0x20c>
    3778:	ffe70713          	addi	a4,a4,-2
    377c:	00c8e463          	bltu	a7,a2,3784 <__udivdi3+0x210>
    3780:	00078713          	mv	a4,a5
    3784:	01051513          	slli	a0,a0,0x10
    3788:	00e56533          	or	a0,a0,a4
    378c:	00008067          	ret
    3790:	10063793          	sltiu	a5,a2,256
    3794:	0017c793          	xori	a5,a5,1
    3798:	00379793          	slli	a5,a5,0x3
    379c:	e09ff06f          	j	35a4 <__udivdi3+0x30>
    37a0:	00000693          	li	a3,0
    37a4:	00000797          	auipc	a5,0x0
    37a8:	4a078793          	addi	a5,a5,1184 # 3c44 <__clz_tab>
    37ac:	00d787b3          	add	a5,a5,a3
    37b0:	0007c783          	lbu	a5,0(a5)
    37b4:	00000713          	li	a4,0
    37b8:	02000693          	li	a3,32
    37bc:	00e787b3          	add	a5,a5,a4
    37c0:	40f68eb3          	sub	t4,a3,a5
    37c4:	f4f680e3          	beq	a3,a5,3704 <__udivdi3+0x190>
    37c8:	01d61833          	sll	a6,a2,t4
    37cc:	00f5d333          	srl	t1,a1,a5
    37d0:	01085693          	srli	a3,a6,0x10
    37d4:	02d35e33          	divu	t3,t1,a3
    37d8:	01081613          	slli	a2,a6,0x10
    37dc:	01d595b3          	sll	a1,a1,t4
    37e0:	01065613          	srli	a2,a2,0x10
    37e4:	00f557b3          	srl	a5,a0,a5
    37e8:	00b7e7b3          	or	a5,a5,a1
    37ec:	0107d713          	srli	a4,a5,0x10
    37f0:	01d518b3          	sll	a7,a0,t4
    37f4:	02d37333          	remu	t1,t1,a3
    37f8:	03c605b3          	mul	a1,a2,t3
    37fc:	01031313          	slli	t1,t1,0x10
    3800:	00676733          	or	a4,a4,t1
    3804:	00b77e63          	bgeu	a4,a1,3820 <__udivdi3+0x2ac>
    3808:	00e80733          	add	a4,a6,a4
    380c:	fffe0513          	addi	a0,t3,-1
    3810:	1f076463          	bltu	a4,a6,39f8 <__udivdi3+0x484>
    3814:	1eb77263          	bgeu	a4,a1,39f8 <__udivdi3+0x484>
    3818:	ffee0e13          	addi	t3,t3,-2
    381c:	01070733          	add	a4,a4,a6
    3820:	40b70733          	sub	a4,a4,a1
    3824:	02d75533          	divu	a0,a4,a3
    3828:	01079793          	slli	a5,a5,0x10
    382c:	0107d793          	srli	a5,a5,0x10
    3830:	02d77733          	remu	a4,a4,a3
    3834:	02a60333          	mul	t1,a2,a0
    3838:	01071713          	slli	a4,a4,0x10
    383c:	00e7e7b3          	or	a5,a5,a4
    3840:	0067fe63          	bgeu	a5,t1,385c <__udivdi3+0x2e8>
    3844:	00f807b3          	add	a5,a6,a5
    3848:	fff50713          	addi	a4,a0,-1
    384c:	1907ee63          	bltu	a5,a6,39e8 <__udivdi3+0x474>
    3850:	1867fc63          	bgeu	a5,t1,39e8 <__udivdi3+0x474>
    3854:	ffe50513          	addi	a0,a0,-2
    3858:	010787b3          	add	a5,a5,a6
    385c:	010e1593          	slli	a1,t3,0x10
    3860:	406787b3          	sub	a5,a5,t1
    3864:	00a5e5b3          	or	a1,a1,a0
    3868:	eb1ff06f          	j	3718 <__udivdi3+0x1a4>
    386c:	1006b793          	sltiu	a5,a3,256
    3870:	0017c793          	xori	a5,a5,1
    3874:	00379793          	slli	a5,a5,0x3
    3878:	00f6d833          	srl	a6,a3,a5
    387c:	00000717          	auipc	a4,0x0
    3880:	3c870713          	addi	a4,a4,968 # 3c44 <__clz_tab>
    3884:	01070733          	add	a4,a4,a6
    3888:	00074703          	lbu	a4,0(a4)
    388c:	02000893          	li	a7,32
    3890:	00f70733          	add	a4,a4,a5
    3894:	40e88833          	sub	a6,a7,a4
    3898:	e0e88ee3          	beq	a7,a4,36b4 <__udivdi3+0x140>
    389c:	00e65e33          	srl	t3,a2,a4
    38a0:	010696b3          	sll	a3,a3,a6
    38a4:	00de6e33          	or	t3,t3,a3
    38a8:	00e5d8b3          	srl	a7,a1,a4
    38ac:	010e5e93          	srli	t4,t3,0x10
    38b0:	03d8d7b3          	divu	a5,a7,t4
    38b4:	010e1313          	slli	t1,t3,0x10
    38b8:	010595b3          	sll	a1,a1,a6
    38bc:	01035313          	srli	t1,t1,0x10
    38c0:	00e55733          	srl	a4,a0,a4
    38c4:	00b76733          	or	a4,a4,a1
    38c8:	01075693          	srli	a3,a4,0x10
    38cc:	01061633          	sll	a2,a2,a6
    38d0:	03d8f8b3          	remu	a7,a7,t4
    38d4:	02f305b3          	mul	a1,t1,a5
    38d8:	01089893          	slli	a7,a7,0x10
    38dc:	0116e6b3          	or	a3,a3,a7
    38e0:	00b6fe63          	bgeu	a3,a1,38fc <__udivdi3+0x388>
    38e4:	00de06b3          	add	a3,t3,a3
    38e8:	fff78893          	addi	a7,a5,-1
    38ec:	11c6ea63          	bltu	a3,t3,3a00 <__udivdi3+0x48c>
    38f0:	10b6f863          	bgeu	a3,a1,3a00 <__udivdi3+0x48c>
    38f4:	ffe78793          	addi	a5,a5,-2
    38f8:	01c686b3          	add	a3,a3,t3
    38fc:	40b686b3          	sub	a3,a3,a1
    3900:	03d6d5b3          	divu	a1,a3,t4
    3904:	01071713          	slli	a4,a4,0x10
    3908:	01075713          	srli	a4,a4,0x10
    390c:	03d6f6b3          	remu	a3,a3,t4
    3910:	02b308b3          	mul	a7,t1,a1
    3914:	01069693          	slli	a3,a3,0x10
    3918:	00d76733          	or	a4,a4,a3
    391c:	01177e63          	bgeu	a4,a7,3938 <__udivdi3+0x3c4>
    3920:	00ee0733          	add	a4,t3,a4
    3924:	fff58693          	addi	a3,a1,-1
    3928:	0dc76463          	bltu	a4,t3,39f0 <__udivdi3+0x47c>
    392c:	0d177263          	bgeu	a4,a7,39f0 <__udivdi3+0x47c>
    3930:	ffe58593          	addi	a1,a1,-2
    3934:	01c70733          	add	a4,a4,t3
    3938:	01079793          	slli	a5,a5,0x10
    393c:	00010eb7          	lui	t4,0x10
    3940:	00b7e7b3          	or	a5,a5,a1
    3944:	fffe8693          	addi	a3,t4,-1 # ffff <__freertos_irq_stack_top+0x9e2f>
    3948:	00d7f5b3          	and	a1,a5,a3
    394c:	0107d313          	srli	t1,a5,0x10
    3950:	00d676b3          	and	a3,a2,a3
    3954:	01065613          	srli	a2,a2,0x10
    3958:	02d58e33          	mul	t3,a1,a3
    395c:	41170733          	sub	a4,a4,a7
    3960:	02d306b3          	mul	a3,t1,a3
    3964:	010e5893          	srli	a7,t3,0x10
    3968:	02c585b3          	mul	a1,a1,a2
    396c:	00d585b3          	add	a1,a1,a3
    3970:	00b885b3          	add	a1,a7,a1
    3974:	02c30333          	mul	t1,t1,a2
    3978:	00d5f463          	bgeu	a1,a3,3980 <__udivdi3+0x40c>
    397c:	01d30333          	add	t1,t1,t4
    3980:	0105d693          	srli	a3,a1,0x10
    3984:	006686b3          	add	a3,a3,t1
    3988:	02d76a63          	bltu	a4,a3,39bc <__udivdi3+0x448>
    398c:	00d70863          	beq	a4,a3,399c <__udivdi3+0x428>
    3990:	00078513          	mv	a0,a5
    3994:	00000593          	li	a1,0
    3998:	00008067          	ret
    399c:	000106b7          	lui	a3,0x10
    39a0:	fff68693          	addi	a3,a3,-1 # ffff <__freertos_irq_stack_top+0x9e2f>
    39a4:	00d5f733          	and	a4,a1,a3
    39a8:	01071713          	slli	a4,a4,0x10
    39ac:	00de7e33          	and	t3,t3,a3
    39b0:	01051533          	sll	a0,a0,a6
    39b4:	01c70733          	add	a4,a4,t3
    39b8:	fce57ce3          	bgeu	a0,a4,3990 <__udivdi3+0x41c>
    39bc:	fff78513          	addi	a0,a5,-1
    39c0:	00000593          	li	a1,0
    39c4:	00008067          	ret
    39c8:	010007b7          	lui	a5,0x1000
    39cc:	04f67a63          	bgeu	a2,a5,3a20 <__udivdi3+0x4ac>
    39d0:	01065693          	srli	a3,a2,0x10
    39d4:	01000713          	li	a4,16
    39d8:	d0dff06f          	j	36e4 <__udivdi3+0x170>
    39dc:	00000593          	li	a1,0
    39e0:	00100513          	li	a0,1
    39e4:	00008067          	ret
    39e8:	00070513          	mv	a0,a4
    39ec:	e71ff06f          	j	385c <__udivdi3+0x2e8>
    39f0:	00068593          	mv	a1,a3
    39f4:	f45ff06f          	j	3938 <__udivdi3+0x3c4>
    39f8:	00050e13          	mv	t3,a0
    39fc:	e25ff06f          	j	3820 <__udivdi3+0x2ac>
    3a00:	00088793          	mv	a5,a7
    3a04:	ef9ff06f          	j	38fc <__udivdi3+0x388>
    3a08:	ffe50513          	addi	a0,a0,-2
    3a0c:	010787b3          	add	a5,a5,a6
    3a10:	d39ff06f          	j	3748 <__udivdi3+0x1d4>
    3a14:	ffe50513          	addi	a0,a0,-2
    3a18:	010787b3          	add	a5,a5,a6
    3a1c:	bfdff06f          	j	3618 <__udivdi3+0xa4>
    3a20:	01865693          	srli	a3,a2,0x18
    3a24:	01800713          	li	a4,24
    3a28:	cbdff06f          	j	36e4 <__udivdi3+0x170>
