
C:\Users\jinch\OneDrive\Competition\FPGA\Engine\build\platform_software\soc_game_stress\soc_game_stress.elf:     file format elf32-littleriscv


Disassembly of section .init:

00001000 <_start>:
    1000:	00006197          	auipc	gp,0x6
    1004:	e1818193          	addi	gp,gp,-488 # 6e18 <__global_pointer$>

00001008 <init>:
    1008:	0001a117          	auipc	sp,0x1a
    100c:	86810113          	addi	sp,sp,-1944 # 1a870 <__freertos_irq_stack_top>
    1010:	00005517          	auipc	a0,0x5
    1014:	2ac50513          	addi	a0,a0,684 # 62bc <sine>
    1018:	00005597          	auipc	a1,0x5
    101c:	2a458593          	addi	a1,a1,676 # 62bc <sine>
    1020:	82418613          	addi	a2,gp,-2012 # 663c <__bss_start>
    1024:	00c5fc63          	bgeu	a1,a2,103c <init+0x34>
    1028:	00052283          	lw	t0,0(a0)
    102c:	0055a023          	sw	t0,0(a1)
    1030:	00450513          	addi	a0,a0,4
    1034:	00458593          	addi	a1,a1,4
    1038:	fec5e8e3          	bltu	a1,a2,1028 <init+0x20>
    103c:	82418513          	addi	a0,gp,-2012 # 663c <__bss_start>
    1040:	00019597          	auipc	a1,0x19
    1044:	82858593          	addi	a1,a1,-2008 # 19868 <_end>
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
    1064:	00000593          	li	a1,0
    1068:	00100513          	li	a0,1
    106c:	3340306f          	j	43a0 <game_run>

00001070 <engine_set_window>:
    1070:	00050793          	mv	a5,a0
    1074:	02c5fa63          	bgeu	a1,a2,10a8 <engine_set_window+0x38>
    1078:	10000737          	lui	a4,0x10000
    107c:	ffe00513          	li	a0,-2
    1080:	02c76663          	bltu	a4,a2,10ac <engine_set_window+0x3c>
    1084:	00c7a703          	lw	a4,12(a5)
    1088:	fff00513          	li	a0,-1
    108c:	00177713          	andi	a4,a4,1
    1090:	00071e63          	bnez	a4,10ac <engine_set_window+0x3c>
    1094:	04b7a023          	sw	a1,64(a5)
    1098:	04c7a223          	sw	a2,68(a5)
    109c:	0ff0000f          	fence
    10a0:	00000513          	li	a0,0
    10a4:	00008067          	ret
    10a8:	ffe00513          	li	a0,-2
    10ac:	00008067          	ret

000010b0 <engine_set_source_window>:
    10b0:	00050793          	mv	a5,a0
    10b4:	02c5fa63          	bgeu	a1,a2,10e8 <engine_set_source_window+0x38>
    10b8:	10000737          	lui	a4,0x10000
    10bc:	ffe00513          	li	a0,-2
    10c0:	02c76663          	bltu	a4,a2,10ec <engine_set_source_window+0x3c>
    10c4:	00c7a703          	lw	a4,12(a5)
    10c8:	fff00513          	li	a0,-1
    10cc:	00177713          	andi	a4,a4,1
    10d0:	00071e63          	bnez	a4,10ec <engine_set_source_window+0x3c>
    10d4:	04b7a423          	sw	a1,72(a5)
    10d8:	04c7a623          	sw	a2,76(a5)
    10dc:	0ff0000f          	fence
    10e0:	00000513          	li	a0,0
    10e4:	00008067          	ret
    10e8:	ffe00513          	li	a0,-2
    10ec:	00008067          	ret

000010f0 <engine_begin_frame>:
    10f0:	00c52783          	lw	a5,12(a0)
    10f4:	0017f793          	andi	a5,a5,1
    10f8:	00079c63          	bnez	a5,1110 <engine_begin_frame+0x20>
    10fc:	00100793          	li	a5,1
    1100:	06f52e23          	sw	a5,124(a0)
    1104:	0ff0000f          	fence
    1108:	00000513          	li	a0,0
    110c:	00008067          	ret
    1110:	fff00513          	li	a0,-1
    1114:	00008067          	ret

00001118 <engine_cache_configure>:
    1118:	00d66733          	or	a4,a2,a3
    111c:	00050793          	mv	a5,a0
    1120:	00b76733          	or	a4,a4,a1
    1124:	00100513          	li	a0,1
    1128:	02e56a63          	bltu	a0,a4,115c <engine_cache_configure+0x44>
    112c:	00c7a703          	lw	a4,12(a5)
    1130:	fff00513          	li	a0,-1
    1134:	00177713          	andi	a4,a4,1
    1138:	02071463          	bnez	a4,1160 <engine_cache_configure+0x48>
    113c:	00161613          	slli	a2,a2,0x1
    1140:	00b665b3          	or	a1,a2,a1
    1144:	00269693          	slli	a3,a3,0x2
    1148:	00d5e5b3          	or	a1,a1,a3
    114c:	0ab7a423          	sw	a1,168(a5)
    1150:	0ff0000f          	fence
    1154:	00000513          	li	a0,0
    1158:	00008067          	ret
    115c:	ffe00513          	li	a0,-2
    1160:	00008067          	ret

00001164 <engine_queue_space>:
    1164:	08852783          	lw	a5,136(a0)
    1168:	00800513          	li	a0,8
    116c:	40f50533          	sub	a0,a0,a5
    1170:	00008067          	ret

00001174 <engine_cache_policy>:
    1174:	00c5e733          	or	a4,a1,a2
    1178:	07f77713          	andi	a4,a4,127
    117c:	00050793          	mv	a5,a0
    1180:	ffe00513          	li	a0,-2
    1184:	04071e63          	bnez	a4,11e0 <engine_cache_policy+0x6c>
    1188:	04b66c63          	bltu	a2,a1,11e0 <engine_cache_policy+0x6c>
    118c:	10000737          	lui	a4,0x10000
    1190:	04c76863          	bltu	a4,a2,11e0 <engine_cache_policy+0x6c>
    1194:	40b60733          	sub	a4,a2,a1
    1198:	00008837          	lui	a6,0x8
    119c:	04e86263          	bltu	a6,a4,11e0 <engine_cache_policy+0x6c>
    11a0:	00010737          	lui	a4,0x10
    11a4:	02e6fe63          	bgeu	a3,a4,11e0 <engine_cache_policy+0x6c>
    11a8:	0047a803          	lw	a6,4(a5)
    11ac:	00050737          	lui	a4,0x50
    11b0:	ffd00513          	li	a0,-3
    11b4:	02e81663          	bne	a6,a4,11e0 <engine_cache_policy+0x6c>
    11b8:	00c7a703          	lw	a4,12(a5)
    11bc:	fff00513          	li	a0,-1
    11c0:	00177713          	andi	a4,a4,1
    11c4:	00071e63          	bnez	a4,11e0 <engine_cache_policy+0x6c>
    11c8:	0cb7a823          	sw	a1,208(a5)
    11cc:	0cc7aa23          	sw	a2,212(a5)
    11d0:	0cd7ac23          	sw	a3,216(a5)
    11d4:	0ff0000f          	fence
    11d8:	00000513          	li	a0,0
    11dc:	00008067          	ret
    11e0:	00008067          	ret

000011e4 <engine_rect_submit>:
    11e4:	01812f83          	lw	t6,24(sp)
    11e8:	00050313          	mv	t1,a0
    11ec:	01412e83          	lw	t4,20(sp)
    11f0:	ffe00513          	li	a0,-2
    11f4:	100f8a63          	beqz	t6,1308 <engine_rect_submit+0x124>
    11f8:	10060863          	beqz	a2,1308 <engine_rect_submit+0x124>
    11fc:	fff58f13          	addi	t5,a1,-1
    1200:	00300e13          	li	t3,3
    1204:	11ee6263          	bltu	t3,t5,1308 <engine_rect_submit+0x124>
    1208:	00100e13          	li	t3,1
    120c:	0fc59263          	bne	a1,t3,12f0 <engine_rect_submit+0x10c>
    1210:	0e0e9c63          	bnez	t4,1308 <engine_rect_submit+0x124>
    1214:	00100e13          	li	t3,1
    1218:	00032283          	lw	t0,0(t1)
    121c:	01ee1e33          	sll	t3,t3,t5
    1220:	32474f37          	lui	t5,0x32474
    1224:	345f0f13          	addi	t5,t5,837 # 32474345 <__freertos_irq_stack_top+0x32459ad5>
    1228:	ffd00513          	li	a0,-3
    122c:	0de29e63          	bne	t0,t5,1308 <engine_rect_submit+0x124>
    1230:	00432283          	lw	t0,4(t1)
    1234:	00050f37          	lui	t5,0x50
    1238:	0de29863          	bne	t0,t5,1308 <engine_rect_submit+0x124>
    123c:	00832f03          	lw	t5,8(t1)
    1240:	010e6e13          	ori	t3,t3,16
    1244:	01ee7f33          	and	t5,t3,t5
    1248:	0dee1063          	bne	t3,t5,1308 <engine_rect_submit+0x124>
    124c:	00c32e03          	lw	t3,12(t1)
    1250:	fff00513          	li	a0,-1
    1254:	002e7e13          	andi	t3,t3,2
    1258:	0a0e1863          	bnez	t3,1308 <engine_rect_submit+0x124>
    125c:	00b32823          	sw	a1,16(t1)
    1260:	0a079663          	bnez	a5,130c <engine_rect_submit+0x128>
    1264:	00032a23          	sw	zero,20(t1)
    1268:	02032223          	sw	zero,36(t1)
    126c:	04032c23          	sw	zero,88(t1)
    1270:	05c32e23          	sw	t3,92(t1)
    1274:	07032423          	sw	a6,104(t1)
    1278:	07132623          	sw	a7,108(t1)
    127c:	00062783          	lw	a5,0(a2)
    1280:	00f32c23          	sw	a5,24(t1)
    1284:	00c62783          	lw	a5,12(a2)
    1288:	02f32423          	sw	a5,40(t1)
    128c:	00462783          	lw	a5,4(a2)
    1290:	04f32823          	sw	a5,80(t1)
    1294:	00862783          	lw	a5,8(a2)
    1298:	04f32a23          	sw	a5,84(t1)
    129c:	00012783          	lw	a5,0(sp)
    12a0:	06d32023          	sw	a3,96(t1)
    12a4:	06e32223          	sw	a4,100(t1)
    12a8:	00f32e23          	sw	a5,28(t1)
    12ac:	00412783          	lw	a5,4(sp)
    12b0:	02f32023          	sw	a5,32(t1)
    12b4:	00815783          	lhu	a5,8(sp)
    12b8:	02f32623          	sw	a5,44(t1)
    12bc:	00c15783          	lhu	a5,12(sp)
    12c0:	06f32823          	sw	a5,112(t1)
    12c4:	01014783          	lbu	a5,16(sp)
    12c8:	06f32a23          	sw	a5,116(t1)
    12cc:	07d32c23          	sw	t4,120(t1)
    12d0:	0ff0000f          	fence
    12d4:	00100793          	li	a5,1
    12d8:	02f32823          	sw	a5,48(t1)
    12dc:	0ff0000f          	fence
    12e0:	03432783          	lw	a5,52(t1)
    12e4:	00000513          	li	a0,0
    12e8:	00ffa023          	sw	a5,0(t6)
    12ec:	00008067          	ret
    12f0:	ffe00513          	li	a0,-2
    12f4:	00078a63          	beqz	a5,1308 <engine_rect_submit+0x124>
    12f8:	01de6863          	bltu	t3,t4,1308 <engine_rect_submit+0x124>
    12fc:	f00e8ce3          	beqz	t4,1214 <engine_rect_submit+0x30>
    1300:	00400e13          	li	t3,4
    1304:	f1c588e3          	beq	a1,t3,1214 <engine_rect_submit+0x30>
    1308:	00008067          	ret
    130c:	0007a583          	lw	a1,0(a5)
    1310:	00b32a23          	sw	a1,20(t1)
    1314:	00c7a583          	lw	a1,12(a5)
    1318:	02b32223          	sw	a1,36(t1)
    131c:	0047a583          	lw	a1,4(a5)
    1320:	04b32c23          	sw	a1,88(t1)
    1324:	0087ae03          	lw	t3,8(a5)
    1328:	f49ff06f          	j	1270 <engine_rect_submit+0x8c>

0000132c <engine_fill_submit>:
    132c:	fc010113          	addi	sp,sp,-64
    1330:	02e12623          	sw	a4,44(sp)
    1334:	0ff00713          	li	a4,255
    1338:	02b12023          	sw	a1,32(sp)
    133c:	02c12223          	sw	a2,36(sp)
    1340:	02d12423          	sw	a3,40(sp)
    1344:	01012c23          	sw	a6,24(sp)
    1348:	00e12823          	sw	a4,16(sp)
    134c:	00f12423          	sw	a5,8(sp)
    1350:	00d12223          	sw	a3,4(sp)
    1354:	00c12023          	sw	a2,0(sp)
    1358:	00012a23          	sw	zero,20(sp)
    135c:	00012623          	sw	zero,12(sp)
    1360:	02010613          	addi	a2,sp,32
    1364:	00000893          	li	a7,0
    1368:	00000813          	li	a6,0
    136c:	00000793          	li	a5,0
    1370:	00000713          	li	a4,0
    1374:	00000693          	li	a3,0
    1378:	00100593          	li	a1,1
    137c:	02112e23          	sw	ra,60(sp)
    1380:	e65ff0ef          	jal	ra,11e4 <engine_rect_submit>
    1384:	03c12083          	lw	ra,60(sp)
    1388:	04010113          	addi	sp,sp,64
    138c:	00008067          	ret

00001390 <engine_poll>:
    1390:	00050793          	mv	a5,a0
    1394:	02060e63          	beqz	a2,13d0 <engine_poll+0x40>
    1398:	03852703          	lw	a4,56(a0)
    139c:	00000513          	li	a0,0
    13a0:	40b70733          	sub	a4,a4,a1
    13a4:	02074863          	bltz	a4,13d4 <engine_poll+0x44>
    13a8:	0ff0000f          	fence
    13ac:	0847a703          	lw	a4,132(a5)
    13b0:	0807a783          	lw	a5,128(a5)
    13b4:	00070863          	beqz	a4,13c4 <engine_poll+0x34>
    13b8:	40f585b3          	sub	a1,a1,a5
    13bc:	0005d463          	bgez	a1,13c4 <engine_poll+0x34>
    13c0:	00000713          	li	a4,0
    13c4:	00e62023          	sw	a4,0(a2)
    13c8:	00100513          	li	a0,1
    13cc:	00008067          	ret
    13d0:	ffe00513          	li	a0,-2
    13d4:	00008067          	ret

000013d8 <display_configure>:
    13d8:	00050813          	mv	a6,a0
    13dc:	00052503          	lw	a0,0(a0)
    13e0:	445357b7          	lui	a5,0x44535
    13e4:	03178793          	addi	a5,a5,49 # 44535031 <__freertos_irq_stack_top+0x4451a7c1>
    13e8:	0cf51a63          	bne	a0,a5,14bc <display_configure+0xe4>
    13ec:	00482883          	lw	a7,4(a6) # 8004 <game+0x7e4>
    13f0:	000307b7          	lui	a5,0x30
    13f4:	ffd00513          	li	a0,-3
    13f8:	0cf89863          	bne	a7,a5,14c8 <display_configure+0xf0>
    13fc:	00882783          	lw	a5,8(a6)
    1400:	ffe00513          	li	a0,-2
    1404:	0017f893          	andi	a7,a5,1
    1408:	0c089063          	bnez	a7,14c8 <display_configure+0xf0>
    140c:	0087f793          	andi	a5,a5,8
    1410:	fff00513          	li	a0,-1
    1414:	0a079a63          	bnez	a5,14c8 <display_configure+0xf0>
    1418:	00c82783          	lw	a5,12(a6)
    141c:	01082883          	lw	a7,16(a6)
    1420:	ffe00513          	li	a0,-2
    1424:	0a078263          	beqz	a5,14c8 <display_configure+0xf0>
    1428:	0a088063          	beqz	a7,14c8 <display_configure+0xf0>
    142c:	00d66333          	or	t1,a2,a3
    1430:	00b36333          	or	t1,t1,a1
    1434:	00f37313          	andi	t1,t1,15
    1438:	08031863          	bnez	t1,14c8 <display_configure+0xf0>
    143c:	00179793          	slli	a5,a5,0x1
    1440:	08f6e463          	bltu	a3,a5,14c8 <display_configure+0xf0>
    1444:	fff88893          	addi	a7,a7,-1
    1448:	02d88533          	mul	a0,a7,a3
    144c:	02d8b8b3          	mulhu	a7,a7,a3
    1450:	00f507b3          	add	a5,a0,a5
    1454:	00a7b533          	sltu	a0,a5,a0
    1458:	01150533          	add	a0,a0,a7
    145c:	00f588b3          	add	a7,a1,a5
    1460:	00b8be33          	sltu	t3,a7,a1
    1464:	00f607b3          	add	a5,a2,a5
    1468:	00ae0e33          	add	t3,t3,a0
    146c:	00c7b333          	sltu	t1,a5,a2
    1470:	00a30533          	add	a0,t1,a0
    1474:	040e1863          	bnez	t3,14c4 <display_configure+0xec>
    1478:	10000337          	lui	t1,0x10000
    147c:	05136463          	bltu	t1,a7,14c4 <display_configure+0xec>
    1480:	04051263          	bnez	a0,14c4 <display_configure+0xec>
    1484:	04f36063          	bltu	t1,a5,14c4 <display_configure+0xec>
    1488:	01167663          	bgeu	a2,a7,1494 <display_configure+0xbc>
    148c:	ffe00513          	li	a0,-2
    1490:	02f5ec63          	bltu	a1,a5,14c8 <display_configure+0xf0>
    1494:	00b82a23          	sw	a1,20(a6)
    1498:	00c82c23          	sw	a2,24(a6)
    149c:	00d82e23          	sw	a3,28(a6)
    14a0:	02e82023          	sw	a4,32(a6)
    14a4:	0ff0000f          	fence
    14a8:	00100793          	li	a5,1
    14ac:	02f82223          	sw	a5,36(a6)
    14b0:	0ff0000f          	fence
    14b4:	00000513          	li	a0,0
    14b8:	00008067          	ret
    14bc:	ffd00513          	li	a0,-3
    14c0:	00008067          	ret
    14c4:	ffe00513          	li	a0,-2
    14c8:	00008067          	ret

000014cc <display_config_poll>:
    14cc:	00852783          	lw	a5,8(a0)
    14d0:	0087f713          	andi	a4,a5,8
    14d4:	00071c63          	bnez	a4,14ec <display_config_poll+0x20>
    14d8:	0107f713          	andi	a4,a5,16
    14dc:	ffe00513          	li	a0,-2
    14e0:	00071863          	bnez	a4,14f0 <display_config_poll+0x24>
    14e4:	0017f513          	andi	a0,a5,1
    14e8:	00008067          	ret
    14ec:	00000513          	li	a0,0
    14f0:	00008067          	ret

000014f4 <display_acquire_back_cpu>:
    14f4:	00050793          	mv	a5,a0
    14f8:	04058463          	beqz	a1,1540 <display_acquire_back_cpu+0x4c>
    14fc:	00852703          	lw	a4,8(a0)
    1500:	ffe00513          	li	a0,-2
    1504:	00177693          	andi	a3,a4,1
    1508:	02068e63          	beqz	a3,1544 <display_acquire_back_cpu+0x50>
    150c:	00277713          	andi	a4,a4,2
    1510:	fff00513          	li	a0,-1
    1514:	02070863          	beqz	a4,1544 <display_acquire_back_cpu+0x50>
    1518:	0287a703          	lw	a4,40(a5) # 30028 <__freertos_irq_stack_top+0x157b8>
    151c:	00000513          	li	a0,0
    1520:	00e5a023          	sw	a4,0(a1)
    1524:	00c7a703          	lw	a4,12(a5)
    1528:	00e5a223          	sw	a4,4(a1)
    152c:	0107a703          	lw	a4,16(a5)
    1530:	00e5a423          	sw	a4,8(a1)
    1534:	01c7a783          	lw	a5,28(a5)
    1538:	00f5a623          	sw	a5,12(a1)
    153c:	00008067          	ret
    1540:	ffe00513          	li	a0,-2
    1544:	00008067          	ret

00001548 <display_acquire_back>:
    1548:	ff010113          	addi	sp,sp,-16
    154c:	00812423          	sw	s0,8(sp)
    1550:	00058413          	mv	s0,a1
    1554:	00060593          	mv	a1,a2
    1558:	00912223          	sw	s1,4(sp)
    155c:	01212023          	sw	s2,0(sp)
    1560:	00112623          	sw	ra,12(sp)
    1564:	00050913          	mv	s2,a0
    1568:	00060493          	mv	s1,a2
    156c:	f89ff0ef          	jal	ra,14f4 <display_acquire_back_cpu>
    1570:	02051a63          	bnez	a0,15a4 <display_acquire_back+0x5c>
    1574:	02c92603          	lw	a2,44(s2)
    1578:	0004a583          	lw	a1,0(s1)
    157c:	00040513          	mv	a0,s0
    1580:	af1ff0ef          	jal	ra,1070 <engine_set_window>
    1584:	02051063          	bnez	a0,15a4 <display_acquire_back+0x5c>
    1588:	00040513          	mv	a0,s0
    158c:	00812403          	lw	s0,8(sp)
    1590:	00c12083          	lw	ra,12(sp)
    1594:	00412483          	lw	s1,4(sp)
    1598:	00012903          	lw	s2,0(sp)
    159c:	01010113          	addi	sp,sp,16
    15a0:	b51ff06f          	j	10f0 <engine_begin_frame>
    15a4:	00c12083          	lw	ra,12(sp)
    15a8:	00812403          	lw	s0,8(sp)
    15ac:	00412483          	lw	s1,4(sp)
    15b0:	00012903          	lw	s2,0(sp)
    15b4:	01010113          	addi	sp,sp,16
    15b8:	00008067          	ret

000015bc <display_publish>:
    15bc:	00c5a783          	lw	a5,12(a1)
    15c0:	0017f793          	andi	a5,a5,1
    15c4:	00078663          	beqz	a5,15d0 <display_publish+0x14>
    15c8:	fff00513          	li	a0,-1
    15cc:	00008067          	ret
    15d0:	fe010113          	addi	sp,sp,-32
    15d4:	00912a23          	sw	s1,20(sp)
    15d8:	0385a483          	lw	s1,56(a1)
    15dc:	00812c23          	sw	s0,24(sp)
    15e0:	00112e23          	sw	ra,28(sp)
    15e4:	01212823          	sw	s2,16(sp)
    15e8:	00050413          	mv	s0,a0
    15ec:	00058513          	mv	a0,a1
    15f0:	00c48663          	beq	s1,a2,15fc <display_publish+0x40>
    15f4:	ffe00513          	li	a0,-2
    15f8:	0240006f          	j	161c <display_publish+0x60>
    15fc:	00c10613          	addi	a2,sp,12
    1600:	00048593          	mv	a1,s1
    1604:	00068913          	mv	s2,a3
    1608:	d89ff0ef          	jal	ra,1390 <engine_poll>
    160c:	00100793          	li	a5,1
    1610:	02f50263          	beq	a0,a5,1634 <display_publish+0x78>
    1614:	00051463          	bnez	a0,161c <display_publish+0x60>
    1618:	fff00513          	li	a0,-1
    161c:	01c12083          	lw	ra,28(sp)
    1620:	01812403          	lw	s0,24(sp)
    1624:	01412483          	lw	s1,20(sp)
    1628:	01012903          	lw	s2,16(sp)
    162c:	02010113          	addi	sp,sp,32
    1630:	00008067          	ret
    1634:	00c12783          	lw	a5,12(sp)
    1638:	fa079ee3          	bnez	a5,15f4 <display_publish+0x38>
    163c:	06442783          	lw	a5,100(s0)
    1640:	faf48ae3          	beq	s1,a5,15f4 <display_publish+0x38>
    1644:	00842783          	lw	a5,8(s0)
    1648:	0017f713          	andi	a4,a5,1
    164c:	fa0704e3          	beqz	a4,15f4 <display_publish+0x38>
    1650:	0027f793          	andi	a5,a5,2
    1654:	fc0782e3          	beqz	a5,1618 <display_publish+0x5c>
    1658:	02942823          	sw	s1,48(s0)
    165c:	03242a23          	sw	s2,52(s0)
    1660:	0ff0000f          	fence
    1664:	02a42c23          	sw	a0,56(s0)
    1668:	0ff0000f          	fence
    166c:	00000513          	li	a0,0
    1670:	fadff06f          	j	161c <display_publish+0x60>

00001674 <display_poll>:
    1674:	00050793          	mv	a5,a0
    1678:	06060663          	beqz	a2,16e4 <display_poll+0x70>
    167c:	05c52703          	lw	a4,92(a0)
    1680:	ffe00513          	li	a0,-2
    1684:	06071263          	bnez	a4,16e8 <display_poll+0x74>
    1688:	0607a703          	lw	a4,96(a5)
    168c:	04071e63          	bnez	a4,16e8 <display_poll+0x74>
    1690:	0087a703          	lw	a4,8(a5)
    1694:	00000513          	li	a0,0
    1698:	02077713          	andi	a4,a4,32
    169c:	04070663          	beqz	a4,16e8 <display_poll+0x74>
    16a0:	0447a703          	lw	a4,68(a5)
    16a4:	04e59263          	bne	a1,a4,16e8 <display_poll+0x74>
    16a8:	0ff0000f          	fence
    16ac:	0407a703          	lw	a4,64(a5)
    16b0:	00100513          	li	a0,1
    16b4:	00e62023          	sw	a4,0(a2)
    16b8:	0687a703          	lw	a4,104(a5)
    16bc:	00e62223          	sw	a4,4(a2)
    16c0:	0487a683          	lw	a3,72(a5)
    16c4:	04c7a703          	lw	a4,76(a5)
    16c8:	00d62423          	sw	a3,8(a2)
    16cc:	00e62623          	sw	a4,12(a2)
    16d0:	0507a703          	lw	a4,80(a5)
    16d4:	0547a783          	lw	a5,84(a5)
    16d8:	00e62823          	sw	a4,16(a2)
    16dc:	00f62a23          	sw	a5,20(a2)
    16e0:	00008067          	ret
    16e4:	ffe00513          	li	a0,-2
    16e8:	00008067          	ret

000016ec <validate>:
    16ec:	00050713          	mv	a4,a0
    16f0:	ffe00513          	li	a0,-2
    16f4:	0e058e63          	beqz	a1,17f0 <validate+0x104>
    16f8:	0e060c63          	beqz	a2,17f0 <validate+0x104>
    16fc:	0e068a63          	beqz	a3,17f0 <validate+0x104>
    1700:	02e5c803          	lbu	a6,46(a1)
    1704:	00100693          	li	a3,1
    1708:	0f06e463          	bltu	a3,a6,17f0 <validate+0x104>
    170c:	02f5c783          	lbu	a5,47(a1)
    1710:	0ef6e063          	bltu	a3,a5,17f0 <validate+0x104>
    1714:	00081463          	bnez	a6,171c <validate+0x30>
    1718:	0c079c63          	bnez	a5,17f0 <validate+0x104>
    171c:	0045a683          	lw	a3,4(a1)
    1720:	ffe00513          	li	a0,-2
    1724:	0c068663          	beqz	a3,17f0 <validate+0x104>
    1728:	0085a783          	lw	a5,8(a1)
    172c:	000108b7          	lui	a7,0x10
    1730:	ffe88313          	addi	t1,a7,-2 # fffe <game+0x87de>
    1734:	fff78793          	addi	a5,a5,-1
    1738:	0af36c63          	bltu	t1,a5,17f0 <validate+0x104>
    173c:	0b16fa63          	bgeu	a3,a7,17f0 <validate+0x104>
    1740:	00c5a303          	lw	t1,12(a1)
    1744:	0005a783          	lw	a5,0(a1)
    1748:	0105a503          	lw	a0,16(a1)
    174c:	00f367b3          	or	a5,t1,a5
    1750:	00a7e7b3          	or	a5,a5,a0
    1754:	0185a503          	lw	a0,24(a1)
    1758:	00a7e7b3          	or	a5,a5,a0
    175c:	00f7f793          	andi	a5,a5,15
    1760:	ffe00513          	li	a0,-2
    1764:	08079663          	bnez	a5,17f0 <validate+0x104>
    1768:	00169693          	slli	a3,a3,0x1
    176c:	08d36263          	bltu	t1,a3,17f0 <validate+0x104>
    1770:	0145a783          	lw	a5,20(a1)
    1774:	06f8ee63          	bltu	a7,a5,17f0 <validate+0x104>
    1778:	00080c63          	beqz	a6,1790 <validate+0xa4>
    177c:	0205a783          	lw	a5,32(a1)
    1780:	0245a683          	lw	a3,36(a1)
    1784:	00d7e7b3          	or	a5,a5,a3
    1788:	00f7f793          	andi	a5,a5,15
    178c:	06079263          	bnez	a5,17f0 <validate+0x104>
    1790:	0dc72683          	lw	a3,220(a4) # 500dc <__freertos_irq_stack_top+0x3586c>
    1794:	02000793          	li	a5,32
    1798:	ffd00513          	li	a0,-3
    179c:	04f69a63          	bne	a3,a5,17f0 <validate+0x104>
    17a0:	00462783          	lw	a5,4(a2)
    17a4:	fff00513          	li	a0,-1
    17a8:	04079463          	bnez	a5,17f0 <validate+0x104>
    17ac:	00072683          	lw	a3,0(a4)
    17b0:	324747b7          	lui	a5,0x32474
    17b4:	34578793          	addi	a5,a5,837 # 32474345 <__freertos_irq_stack_top+0x32459ad5>
    17b8:	ffd00513          	li	a0,-3
    17bc:	02f69a63          	bne	a3,a5,17f0 <validate+0x104>
    17c0:	00472683          	lw	a3,4(a4)
    17c4:	000507b7          	lui	a5,0x50
    17c8:	02f69463          	bne	a3,a5,17f0 <validate+0x104>
    17cc:	06000793          	li	a5,96
    17d0:	00080463          	beqz	a6,17d8 <validate+0xec>
    17d4:	0e000793          	li	a5,224
    17d8:	00872703          	lw	a4,8(a4)
    17dc:	00000513          	li	a0,0
    17e0:	00e7f733          	and	a4,a5,a4
    17e4:	00f70663          	beq	a4,a5,17f0 <validate+0x104>
    17e8:	ffd00513          	li	a0,-3
    17ec:	00008067          	ret
    17f0:	00008067          	ret

000017f4 <engine_scene_submit>:
    17f4:	fe010113          	addi	sp,sp,-32
    17f8:	00812c23          	sw	s0,24(sp)
    17fc:	00912a23          	sw	s1,20(sp)
    1800:	01212823          	sw	s2,16(sp)
    1804:	01312623          	sw	s3,12(sp)
    1808:	01412423          	sw	s4,8(sp)
    180c:	00112e23          	sw	ra,28(sp)
    1810:	00050413          	mv	s0,a0
    1814:	00058493          	mv	s1,a1
    1818:	00060993          	mv	s3,a2
    181c:	00068a13          	mv	s4,a3
    1820:	ecdff0ef          	jal	ra,16ec <validate>
    1824:	00050913          	mv	s2,a0
    1828:	0a051463          	bnez	a0,18d0 <engine_scene_submit+0xdc>
    182c:	00040513          	mv	a0,s0
    1830:	935ff0ef          	jal	ra,1164 <engine_queue_space>
    1834:	0c050063          	beqz	a0,18f4 <engine_scene_submit+0x100>
    1838:	02e4c783          	lbu	a5,46(s1)
    183c:	00f037b3          	snez	a5,a5
    1840:	00578793          	addi	a5,a5,5 # 50005 <__freertos_irq_stack_top+0x35795>
    1844:	00f42823          	sw	a5,16(s0)
    1848:	0004a783          	lw	a5,0(s1)
    184c:	00f42c23          	sw	a5,24(s0)
    1850:	00c4a783          	lw	a5,12(s1)
    1854:	02f42423          	sw	a5,40(s0)
    1858:	0044a783          	lw	a5,4(s1)
    185c:	04f42823          	sw	a5,80(s0)
    1860:	0084a783          	lw	a5,8(s1)
    1864:	04f42a23          	sw	a5,84(s0)
    1868:	02c4d783          	lhu	a5,44(s1)
    186c:	02f42623          	sw	a5,44(s0)
    1870:	0104a783          	lw	a5,16(s1)
    1874:	08f42623          	sw	a5,140(s0)
    1878:	0144a783          	lw	a5,20(s1)
    187c:	08f42823          	sw	a5,144(s0)
    1880:	0184a783          	lw	a5,24(s1)
    1884:	08f42a23          	sw	a5,148(s0)
    1888:	01c4a783          	lw	a5,28(s1)
    188c:	08f42c23          	sw	a5,152(s0)
    1890:	0204a783          	lw	a5,32(s1)
    1894:	08f42e23          	sw	a5,156(s0)
    1898:	0244a783          	lw	a5,36(s1)
    189c:	0af42023          	sw	a5,160(s0)
    18a0:	0284a783          	lw	a5,40(s1)
    18a4:	0af42223          	sw	a5,164(s0)
    18a8:	02f4c783          	lbu	a5,47(s1)
    18ac:	0cf42623          	sw	a5,204(s0)
    18b0:	0ff0000f          	fence
    18b4:	00100793          	li	a5,1
    18b8:	02f42823          	sw	a5,48(s0)
    18bc:	0ff0000f          	fence
    18c0:	03442703          	lw	a4,52(s0)
    18c4:	00ea2023          	sw	a4,0(s4)
    18c8:	00e9a023          	sw	a4,0(s3)
    18cc:	00f9a223          	sw	a5,4(s3)
    18d0:	01c12083          	lw	ra,28(sp)
    18d4:	01812403          	lw	s0,24(sp)
    18d8:	01412483          	lw	s1,20(sp)
    18dc:	00c12983          	lw	s3,12(sp)
    18e0:	00812a03          	lw	s4,8(sp)
    18e4:	00090513          	mv	a0,s2
    18e8:	01012903          	lw	s2,16(sp)
    18ec:	02010113          	addi	sp,sp,32
    18f0:	00008067          	ret
    18f4:	fff00913          	li	s2,-1
    18f8:	fd9ff06f          	j	18d0 <engine_scene_submit+0xdc>

000018fc <engine_frame_submit>:
    18fc:	fd010113          	addi	sp,sp,-48
    1900:	02812423          	sw	s0,40(sp)
    1904:	02912223          	sw	s1,36(sp)
    1908:	03212023          	sw	s2,32(sp)
    190c:	01312e23          	sw	s3,28(sp)
    1910:	02112623          	sw	ra,44(sp)
    1914:	00050493          	mv	s1,a0
    1918:	00058413          	mv	s0,a1
    191c:	00060913          	mv	s2,a2
    1920:	00068993          	mv	s3,a3
    1924:	dc9ff0ef          	jal	ra,16ec <validate>
    1928:	08051263          	bnez	a0,19ac <engine_frame_submit+0xb0>
    192c:	02f44783          	lbu	a5,47(s0)
    1930:	06079c63          	bnez	a5,19a8 <engine_frame_submit+0xac>
    1934:	00048513          	mv	a0,s1
    1938:	82dff0ef          	jal	ra,1164 <engine_queue_space>
    193c:	02e44783          	lbu	a5,46(s0)
    1940:	00078863          	beqz	a5,1950 <engine_frame_submit+0x54>
    1944:	02051c63          	bnez	a0,197c <engine_frame_submit+0x80>
    1948:	fff00513          	li	a0,-1
    194c:	0600006f          	j	19ac <engine_frame_submit+0xb0>
    1950:	00100793          	li	a5,1
    1954:	fea7fae3          	bgeu	a5,a0,1948 <engine_frame_submit+0x4c>
    1958:	02c45783          	lhu	a5,44(s0)
    195c:	00c42703          	lw	a4,12(s0)
    1960:	00842683          	lw	a3,8(s0)
    1964:	00442603          	lw	a2,4(s0)
    1968:	00042583          	lw	a1,0(s0)
    196c:	00c10813          	addi	a6,sp,12
    1970:	00048513          	mv	a0,s1
    1974:	9b9ff0ef          	jal	ra,132c <engine_fill_submit>
    1978:	02051a63          	bnez	a0,19ac <engine_frame_submit+0xb0>
    197c:	00040593          	mv	a1,s0
    1980:	02812403          	lw	s0,40(sp)
    1984:	02c12083          	lw	ra,44(sp)
    1988:	00098693          	mv	a3,s3
    198c:	00090613          	mv	a2,s2
    1990:	01c12983          	lw	s3,28(sp)
    1994:	02012903          	lw	s2,32(sp)
    1998:	00048513          	mv	a0,s1
    199c:	02412483          	lw	s1,36(sp)
    19a0:	03010113          	addi	sp,sp,48
    19a4:	e51ff06f          	j	17f4 <engine_scene_submit>
    19a8:	ffe00513          	li	a0,-2
    19ac:	02c12083          	lw	ra,44(sp)
    19b0:	02812403          	lw	s0,40(sp)
    19b4:	02412483          	lw	s1,36(sp)
    19b8:	02012903          	lw	s2,32(sp)
    19bc:	01c12983          	lw	s3,28(sp)
    19c0:	03010113          	addi	sp,sp,48
    19c4:	00008067          	ret

000019c8 <engine_scene_reclaim>:
    19c8:	04058e63          	beqz	a1,1a24 <engine_scene_reclaim+0x5c>
    19cc:	ffe00793          	li	a5,-2
    19d0:	04060c63          	beqz	a2,1a28 <engine_scene_reclaim+0x60>
    19d4:	0045a783          	lw	a5,4(a1)
    19d8:	ff010113          	addi	sp,sp,-16
    19dc:	00812423          	sw	s0,8(sp)
    19e0:	00112623          	sw	ra,12(sp)
    19e4:	00058413          	mv	s0,a1
    19e8:	02079063          	bnez	a5,1a08 <engine_scene_reclaim+0x40>
    19ec:	00062023          	sw	zero,0(a2)
    19f0:	00100793          	li	a5,1
    19f4:	00c12083          	lw	ra,12(sp)
    19f8:	00812403          	lw	s0,8(sp)
    19fc:	00078513          	mv	a0,a5
    1a00:	01010113          	addi	sp,sp,16
    1a04:	00008067          	ret
    1a08:	0005a583          	lw	a1,0(a1)
    1a0c:	985ff0ef          	jal	ra,1390 <engine_poll>
    1a10:	00100713          	li	a4,1
    1a14:	00050793          	mv	a5,a0
    1a18:	fce51ee3          	bne	a0,a4,19f4 <engine_scene_reclaim+0x2c>
    1a1c:	00042223          	sw	zero,4(s0)
    1a20:	fd1ff06f          	j	19f0 <engine_scene_reclaim+0x28>
    1a24:	ffe00793          	li	a5,-2
    1a28:	00078513          	mv	a0,a5
    1a2c:	00008067          	ret

00001a30 <bounds>:
    1a30:	00465e03          	lhu	t3,4(a2)
    1a34:	00050313          	mv	t1,a0
    1a38:	10be7463          	bgeu	t3,a1,1b40 <bounds+0x110>
    1a3c:	00764f83          	lbu	t6,7(a2)
    1a40:	00100593          	li	a1,1
    1a44:	ffe00513          	li	a0,-2
    1a48:	0ff5ee63          	bltu	a1,t6,1b44 <bounds+0x114>
    1a4c:	005e1e13          	slli	t3,t3,0x5
    1a50:	01c305b3          	add	a1,t1,t3
    1a54:	0085d303          	lhu	t1,8(a1)
    1a58:	0e030663          	beqz	t1,1b44 <bounds+0x114>
    1a5c:	00a5de03          	lhu	t3,10(a1)
    1a60:	0e0e0263          	beqz	t3,1b44 <bounds+0x114>
    1a64:	00e5cf03          	lbu	t5,14(a1)
    1a68:	00300e93          	li	t4,3
    1a6c:	0deeec63          	bltu	t4,t5,1b44 <bounds+0x114>
    1a70:	0005ae83          	lw	t4,0(a1)
    1a74:	07fefe93          	andi	t4,t4,127
    1a78:	0c0e9663          	bnez	t4,1b44 <bounds+0x114>
    1a7c:	0045a283          	lw	t0,4(a1)
    1a80:	00f2fe93          	andi	t4,t0,15
    1a84:	0c0e9063          	bnez	t4,1b44 <bounds+0x114>
    1a88:	00131e93          	slli	t4,t1,0x1
    1a8c:	0bd2ec63          	bltu	t0,t4,1b44 <bounds+0x114>
    1a90:	0145ae83          	lw	t4,20(a1)
    1a94:	0a0e9863          	bnez	t4,1b44 <bounds+0x114>
    1a98:	0185ae83          	lw	t4,24(a1)
    1a9c:	0a0e9463          	bnez	t4,1b44 <bounds+0x114>
    1aa0:	01c5ae83          	lw	t4,28(a1)
    1aa4:	0a0e9063          	bnez	t4,1b44 <bounds+0x114>
    1aa8:	00061503          	lh	a0,0(a2)
    1aac:	00050e93          	mv	t4,a0
    1ab0:	00055463          	bgez	a0,1ab8 <bounds+0x88>
    1ab4:	00000e93          	li	t4,0
    1ab8:	00a30333          	add	t1,t1,a0
    1abc:	0066d463          	bge	a3,t1,1ac4 <bounds+0x94>
    1ac0:	00068313          	mv	t1,a3
    1ac4:	060f8a63          	beqz	t6,1b38 <bounds+0x108>
    1ac8:	00664583          	lbu	a1,6(a2)
    1acc:	00000513          	li	a0,0
    1ad0:	066eda63          	bge	t4,t1,1b44 <bounds+0x114>
    1ad4:	00261683          	lh	a3,2(a2)
    1ad8:	00068613          	mv	a2,a3
    1adc:	0006d463          	bgez	a3,1ae4 <bounds+0xb4>
    1ae0:	00000613          	li	a2,0
    1ae4:	00de06b3          	add	a3,t3,a3
    1ae8:	00d75463          	bge	a4,a3,1af0 <bounds+0xc0>
    1aec:	00070693          	mv	a3,a4
    1af0:	00000513          	li	a0,0
    1af4:	04d65863          	bge	a2,a3,1b44 <bounds+0x114>
    1af8:	002f7f13          	andi	t5,t5,2
    1afc:	000f0463          	beqz	t5,1b04 <bounds+0xd4>
    1b00:	04058263          	beqz	a1,1b44 <bounds+0x114>
    1b04:	005ede93          	srli	t4,t4,0x5
    1b08:	01d7a023          	sw	t4,0(a5)
    1b0c:	00565613          	srli	a2,a2,0x5
    1b10:	00012783          	lw	a5,0(sp)
    1b14:	fff30313          	addi	t1,t1,-1 # fffffff <__freertos_irq_stack_top+0xffe578f>
    1b18:	00c82023          	sw	a2,0(a6)
    1b1c:	00535313          	srli	t1,t1,0x5
    1b20:	fff68693          	addi	a3,a3,-1
    1b24:	0068a023          	sw	t1,0(a7)
    1b28:	0056d693          	srli	a3,a3,0x5
    1b2c:	00d7a023          	sw	a3,0(a5)
    1b30:	00100513          	li	a0,1
    1b34:	00008067          	ret
    1b38:	00f5c583          	lbu	a1,15(a1)
    1b3c:	f91ff06f          	j	1acc <bounds+0x9c>
    1b40:	ffe00513          	li	a0,-2
    1b44:	00008067          	ret

00001b48 <engine_build_tiles>:
    1b48:	f9010113          	addi	sp,sp,-112
    1b4c:	05712623          	sw	s7,76(sp)
    1b50:	07c12b83          	lw	s7,124(sp)
    1b54:	05812423          	sw	s8,72(sp)
    1b58:	06112623          	sw	ra,108(sp)
    1b5c:	06812423          	sw	s0,104(sp)
    1b60:	06912223          	sw	s1,100(sp)
    1b64:	07212023          	sw	s2,96(sp)
    1b68:	05312e23          	sw	s3,92(sp)
    1b6c:	05412c23          	sw	s4,88(sp)
    1b70:	05512a23          	sw	s5,84(sp)
    1b74:	05612823          	sw	s6,80(sp)
    1b78:	05912223          	sw	s9,68(sp)
    1b7c:	05a12023          	sw	s10,64(sp)
    1b80:	03b12e23          	sw	s11,60(sp)
    1b84:	00b12823          	sw	a1,16(sp)
    1b88:	07812c03          	lw	s8,120(sp)
    1b8c:	000b9663          	bnez	s7,1b98 <engine_build_tiles+0x50>
    1b90:	ffe00513          	li	a0,-2
    1b94:	1840006f          	j	1d18 <engine_build_tiles+0x1d0>
    1b98:	00078a93          	mv	s5,a5
    1b9c:	000107b7          	lui	a5,0x10
    1ba0:	00070a13          	mv	s4,a4
    1ba4:	000ba023          	sw	zero,0(s7)
    1ba8:	fff70713          	addi	a4,a4,-1
    1bac:	ffe78793          	addi	a5,a5,-2 # fffe <game+0x87de>
    1bb0:	fee7e0e3          	bltu	a5,a4,1b90 <engine_build_tiles+0x48>
    1bb4:	fffa8713          	addi	a4,s5,-1
    1bb8:	fce7ece3          	bltu	a5,a4,1b90 <engine_build_tiles+0x48>
    1bbc:	00050b13          	mv	s6,a0
    1bc0:	00068993          	mv	s3,a3
    1bc4:	00080913          	mv	s2,a6
    1bc8:	00068663          	beqz	a3,1bd4 <engine_build_tiles+0x8c>
    1bcc:	fc0502e3          	beqz	a0,1b90 <engine_build_tiles+0x48>
    1bd0:	fc0600e3          	beqz	a2,1b90 <engine_build_tiles+0x48>
    1bd4:	fa090ee3          	beqz	s2,1b90 <engine_build_tiles+0x48>
    1bd8:	fa0c0ce3          	beqz	s8,1b90 <engine_build_tiles+0x48>
    1bdc:	07412783          	lw	a5,116(sp)
    1be0:	00078663          	beqz	a5,1bec <engine_build_tiles+0xa4>
    1be4:	07012783          	lw	a5,112(sp)
    1be8:	fa0784e3          	beqz	a5,1b90 <engine_build_tiles+0x48>
    1bec:	01fa0413          	addi	s0,s4,31
    1bf0:	01fa8493          	addi	s1,s5,31
    1bf4:	00545413          	srli	s0,s0,0x5
    1bf8:	0054d493          	srli	s1,s1,0x5
    1bfc:	028484b3          	mul	s1,s1,s0
    1c00:	f898e8e3          	bltu	a7,s1,1b90 <engine_build_tiles+0x48>
    1c04:	00349713          	slli	a4,s1,0x3
    1c08:	00090c93          	mv	s9,s2
    1c0c:	00e90733          	add	a4,s2,a4
    1c10:	00090793          	mv	a5,s2
    1c14:	0007a223          	sw	zero,4(a5)
    1c18:	0007a023          	sw	zero,0(a5)
    1c1c:	00878793          	addi	a5,a5,8
    1c20:	fee79ae3          	bne	a5,a4,1c14 <engine_build_tiles+0xcc>
    1c24:	00060d93          	mv	s11,a2
    1c28:	14098663          	beqz	s3,1d74 <engine_build_tiles+0x22c>
    1c2c:	00060d13          	mv	s10,a2
    1c30:	00000f13          	li	t5,0
    1c34:	00000e93          	li	t4,0
    1c38:	00000f93          	li	t6,0
    1c3c:	02c10293          	addi	t0,sp,44
    1c40:	01012583          	lw	a1,16(sp)
    1c44:	00512023          	sw	t0,0(sp)
    1c48:	02810893          	addi	a7,sp,40
    1c4c:	02410813          	addi	a6,sp,36
    1c50:	02010793          	addi	a5,sp,32
    1c54:	000a8713          	mv	a4,s5
    1c58:	000a0693          	mv	a3,s4
    1c5c:	000b0513          	mv	a0,s6
    1c60:	01f12e23          	sw	t6,28(sp)
    1c64:	01d12c23          	sw	t4,24(sp)
    1c68:	01e12a23          	sw	t5,20(sp)
    1c6c:	dc5ff0ef          	jal	ra,1a30 <bounds>
    1c70:	0a054463          	bltz	a0,1d18 <engine_build_tiles+0x1d0>
    1c74:	01412f03          	lw	t5,20(sp)
    1c78:	01812e83          	lw	t4,24(sp)
    1c7c:	01c12f83          	lw	t6,28(sp)
    1c80:	02c10293          	addi	t0,sp,44
    1c84:	0c050863          	beqz	a0,1d54 <engine_build_tiles+0x20c>
    1c88:	02812883          	lw	a7,40(sp)
    1c8c:	02c12383          	lw	t2,44(sp)
    1c90:	02012603          	lw	a2,32(sp)
    1c94:	02412703          	lw	a4,36(sp)
    1c98:	00188793          	addi	a5,a7,1
    1c9c:	00138593          	addi	a1,t2,1
    1ca0:	40e585b3          	sub	a1,a1,a4
    1ca4:	40c787b3          	sub	a5,a5,a2
    1ca8:	02b786b3          	mul	a3,a5,a1
    1cac:	02b7b7b3          	mulhu	a5,a5,a1
    1cb0:	00de86b3          	add	a3,t4,a3
    1cb4:	01d6b5b3          	sltu	a1,a3,t4
    1cb8:	00068e93          	mv	t4,a3
    1cbc:	00ff87b3          	add	a5,t6,a5
    1cc0:	00f58fb3          	add	t6,a1,a5
    1cc4:	040f9863          	bnez	t6,1d14 <engine_build_tiles+0x1cc>
    1cc8:	07412783          	lw	a5,116(sp)
    1ccc:	04d7e463          	bltu	a5,a3,1d14 <engine_build_tiles+0x1cc>
    1cd0:	02870533          	mul	a0,a4,s0
    1cd4:	00361593          	slli	a1,a2,0x3
    1cd8:	00b905b3          	add	a1,s2,a1
    1cdc:	06e3ec63          	bltu	t2,a4,1d54 <engine_build_tiles+0x20c>
    1ce0:	00351793          	slli	a5,a0,0x3
    1ce4:	00b787b3          	add	a5,a5,a1
    1ce8:	00060693          	mv	a3,a2
    1cec:	0140006f          	j	1d00 <engine_build_tiles+0x1b8>
    1cf0:	ffc7a803          	lw	a6,-4(a5)
    1cf4:	00168693          	addi	a3,a3,1
    1cf8:	00180813          	addi	a6,a6,1
    1cfc:	ff07ae23          	sw	a6,-4(a5)
    1d00:	00878793          	addi	a5,a5,8
    1d04:	fed8f6e3          	bgeu	a7,a3,1cf0 <engine_build_tiles+0x1a8>
    1d08:	00170713          	addi	a4,a4,1
    1d0c:	00850533          	add	a0,a0,s0
    1d10:	fcdff06f          	j	1cdc <engine_build_tiles+0x194>
    1d14:	ffc00513          	li	a0,-4
    1d18:	06c12083          	lw	ra,108(sp)
    1d1c:	06812403          	lw	s0,104(sp)
    1d20:	06412483          	lw	s1,100(sp)
    1d24:	06012903          	lw	s2,96(sp)
    1d28:	05c12983          	lw	s3,92(sp)
    1d2c:	05812a03          	lw	s4,88(sp)
    1d30:	05412a83          	lw	s5,84(sp)
    1d34:	05012b03          	lw	s6,80(sp)
    1d38:	04c12b83          	lw	s7,76(sp)
    1d3c:	04812c03          	lw	s8,72(sp)
    1d40:	04412c83          	lw	s9,68(sp)
    1d44:	04012d03          	lw	s10,64(sp)
    1d48:	03c12d83          	lw	s11,60(sp)
    1d4c:	07010113          	addi	sp,sp,112
    1d50:	00008067          	ret
    1d54:	001f0f13          	addi	t5,t5,1 # 50001 <__freertos_irq_stack_top+0x35791>
    1d58:	010d0d13          	addi	s10,s10,16
    1d5c:	01e98c63          	beq	s3,t5,1d74 <engine_build_tiles+0x22c>
    1d60:	008d2703          	lw	a4,8(s10)
    1d64:	ff8d2783          	lw	a5,-8(s10)
    1d68:	000d0613          	mv	a2,s10
    1d6c:	ecf77ae3          	bgeu	a4,a5,1c40 <engine_build_tiles+0xf8>
    1d70:	e21ff06f          	j	1b90 <engine_build_tiles+0x48>
    1d74:	00000793          	li	a5,0
    1d78:	00000913          	li	s2,0
    1d7c:	00279713          	slli	a4,a5,0x2
    1d80:	012ca023          	sw	s2,0(s9)
    1d84:	00ec0733          	add	a4,s8,a4
    1d88:	01272023          	sw	s2,0(a4)
    1d8c:	004ca703          	lw	a4,4(s9)
    1d90:	00178793          	addi	a5,a5,1
    1d94:	008c8c93          	addi	s9,s9,8
    1d98:	00e90933          	add	s2,s2,a4
    1d9c:	fef490e3          	bne	s1,a5,1d7c <engine_build_tiles+0x234>
    1da0:	00000493          	li	s1,0
    1da4:	02c10d13          	addi	s10,sp,44
    1da8:	00100c93          	li	s9,1
    1dac:	01349863          	bne	s1,s3,1dbc <engine_build_tiles+0x274>
    1db0:	012ba023          	sw	s2,0(s7)
    1db4:	00000513          	li	a0,0
    1db8:	f61ff06f          	j	1d18 <engine_build_tiles+0x1d0>
    1dbc:	01012583          	lw	a1,16(sp)
    1dc0:	00449613          	slli	a2,s1,0x4
    1dc4:	01a12023          	sw	s10,0(sp)
    1dc8:	02810893          	addi	a7,sp,40
    1dcc:	02410813          	addi	a6,sp,36
    1dd0:	02010793          	addi	a5,sp,32
    1dd4:	000a8713          	mv	a4,s5
    1dd8:	000a0693          	mv	a3,s4
    1ddc:	00cd8633          	add	a2,s11,a2
    1de0:	000b0513          	mv	a0,s6
    1de4:	c4dff0ef          	jal	ra,1a30 <bounds>
    1de8:	01950663          	beq	a0,s9,1df4 <engine_build_tiles+0x2ac>
    1dec:	00148493          	addi	s1,s1,1
    1df0:	fbdff06f          	j	1dac <engine_build_tiles+0x264>
    1df4:	02412683          	lw	a3,36(sp)
    1df8:	02012803          	lw	a6,32(sp)
    1dfc:	02c12883          	lw	a7,44(sp)
    1e00:	02d405b3          	mul	a1,s0,a3
    1e04:	02812e03          	lw	t3,40(sp)
    1e08:	00281613          	slli	a2,a6,0x2
    1e0c:	00cc0633          	add	a2,s8,a2
    1e10:	fcd8eee3          	bltu	a7,a3,1dec <engine_build_tiles+0x2a4>
    1e14:	00259793          	slli	a5,a1,0x2
    1e18:	00c787b3          	add	a5,a5,a2
    1e1c:	00080513          	mv	a0,a6
    1e20:	00ae7863          	bgeu	t3,a0,1e30 <engine_build_tiles+0x2e8>
    1e24:	00168693          	addi	a3,a3,1
    1e28:	008585b3          	add	a1,a1,s0
    1e2c:	fe5ff06f          	j	1e10 <engine_build_tiles+0x2c8>
    1e30:	0007a703          	lw	a4,0(a5)
    1e34:	07012303          	lw	t1,112(sp)
    1e38:	00150513          	addi	a0,a0,1
    1e3c:	00170e93          	addi	t4,a4,1
    1e40:	00271713          	slli	a4,a4,0x2
    1e44:	01d7a023          	sw	t4,0(a5)
    1e48:	00e30733          	add	a4,t1,a4
    1e4c:	00972023          	sw	s1,0(a4)
    1e50:	00478793          	addi	a5,a5,4
    1e54:	fcdff06f          	j	1e20 <engine_build_tiles+0x2d8>

00001e58 <platform_init>:
    1e58:	00052703          	lw	a4,0(a0)
    1e5c:	504c47b7          	lui	a5,0x504c4
    1e60:	15478793          	addi	a5,a5,340 # 504c4154 <__freertos_irq_stack_top+0x504a98e4>
    1e64:	00f71e63          	bne	a4,a5,1e80 <platform_init+0x28>
    1e68:	00452703          	lw	a4,4(a0)
    1e6c:	000107b7          	lui	a5,0x10
    1e70:	ffd00513          	li	a0,-3
    1e74:	00f71863          	bne	a4,a5,1e84 <platform_init+0x2c>
    1e78:	00000513          	li	a0,0
    1e7c:	00008067          	ret
    1e80:	ffd00513          	li	a0,-3
    1e84:	00008067          	ret

00001e88 <platform_input>:
    1e88:	00100793          	li	a5,1
    1e8c:	00f52623          	sw	a5,12(a0)
    1e90:	0ff0000f          	fence
    1e94:	01052783          	lw	a5,16(a0)
    1e98:	00f5a023          	sw	a5,0(a1)
    1e9c:	01452783          	lw	a5,20(a0)
    1ea0:	00f5a223          	sw	a5,4(a1)
    1ea4:	01852783          	lw	a5,24(a0)
    1ea8:	00f5a423          	sw	a5,8(a1)
    1eac:	00008067          	ret

00001eb0 <platform_snapshot>:
    1eb0:	00100793          	li	a5,1
    1eb4:	02f52823          	sw	a5,48(a0)
    1eb8:	0ff0000f          	fence
    1ebc:	03852783          	lw	a5,56(a0)
    1ec0:	01058593          	addi	a1,a1,16
    1ec4:	fef5ac23          	sw	a5,-8(a1)
    1ec8:	03c52703          	lw	a4,60(a0)
    1ecc:	04052783          	lw	a5,64(a0)
    1ed0:	fee5a823          	sw	a4,-16(a1)
    1ed4:	fef5aa23          	sw	a5,-12(a1)
    1ed8:	04452783          	lw	a5,68(a0)
    1edc:	fef5ae23          	sw	a5,-4(a1)
    1ee0:	10050793          	addi	a5,a0,256
    1ee4:	18050513          	addi	a0,a0,384
    1ee8:	0007a703          	lw	a4,0(a5) # 10000 <game+0x87e0>
    1eec:	00478793          	addi	a5,a5,4
    1ef0:	00458593          	addi	a1,a1,4
    1ef4:	fee5ae23          	sw	a4,-4(a1)
    1ef8:	fea798e3          	bne	a5,a0,1ee8 <platform_snapshot+0x38>
    1efc:	00008067          	ret

00001f00 <platform_perf_clear>:
    1f00:	00100793          	li	a5,1
    1f04:	02f52a23          	sw	a5,52(a0)
    1f08:	0ff0000f          	fence
    1f0c:	00008067          	ret

00001f10 <platform_schedule>:
    1f10:	00050793          	mv	a5,a0
    1f14:	00300513          	li	a0,3
    1f18:	04b56663          	bltu	a0,a1,1f64 <platform_schedule+0x54>
    1f1c:	fff60813          	addi	a6,a2,-1
    1f20:	0fe00893          	li	a7,254
    1f24:	ffe00513          	li	a0,-2
    1f28:	0508e063          	bltu	a7,a6,1f68 <platform_schedule+0x58>
    1f2c:	fff68813          	addi	a6,a3,-1
    1f30:	0308ec63          	bltu	a7,a6,1f68 <platform_schedule+0x58>
    1f34:	00010837          	lui	a6,0x10
    1f38:	fff70893          	addi	a7,a4,-1
    1f3c:	ffe80813          	addi	a6,a6,-2 # fffe <game+0x87de>
    1f40:	03186463          	bltu	a6,a7,1f68 <platform_schedule+0x58>
    1f44:	02c7a223          	sw	a2,36(a5)
    1f48:	02d7a423          	sw	a3,40(a5)
    1f4c:	02e7a623          	sw	a4,44(a5)
    1f50:	0ff0000f          	fence
    1f54:	02b7a023          	sw	a1,32(a5)
    1f58:	0ff0000f          	fence
    1f5c:	00000513          	li	a0,0
    1f60:	00008067          	ret
    1f64:	ffe00513          	li	a0,-2
    1f68:	00008067          	ret

00001f6c <frame_budget_predict>:
    1f6c:	00052783          	lw	a5,0(a0)
    1f70:	04078863          	beqz	a5,1fc0 <frame_budget_predict+0x54>
    1f74:	00452783          	lw	a5,4(a0)
    1f78:	02f58733          	mul	a4,a1,a5
    1f7c:	02f5b5b3          	mulhu	a1,a1,a5
    1f80:	0ff70793          	addi	a5,a4,255
    1f84:	00e7b733          	sltu	a4,a5,a4
    1f88:	0087d793          	srli	a5,a5,0x8
    1f8c:	00b70733          	add	a4,a4,a1
    1f90:	01871693          	slli	a3,a4,0x18
    1f94:	00f6e7b3          	or	a5,a3,a5
    1f98:	00852683          	lw	a3,8(a0)
    1f9c:	00c52503          	lw	a0,12(a0)
    1fa0:	00875713          	srli	a4,a4,0x8
    1fa4:	00a68533          	add	a0,a3,a0
    1fa8:	00d536b3          	sltu	a3,a0,a3
    1fac:	00a78533          	add	a0,a5,a0
    1fb0:	00f537b3          	sltu	a5,a0,a5
    1fb4:	00d70733          	add	a4,a4,a3
    1fb8:	00e787b3          	add	a5,a5,a4
    1fbc:	00078463          	beqz	a5,1fc4 <frame_budget_predict+0x58>
    1fc0:	fff00513          	li	a0,-1
    1fc4:	00008067          	ret

00001fc8 <frame_budget_observe>:
    1fc8:	ff010113          	addi	sp,sp,-16
    1fcc:	00812423          	sw	s0,8(sp)
    1fd0:	00912223          	sw	s1,4(sp)
    1fd4:	01212023          	sw	s2,0(sp)
    1fd8:	00112623          	sw	ra,12(sp)
    1fdc:	00060913          	mv	s2,a2
    1fe0:	00050493          	mv	s1,a0
    1fe4:	00068413          	mv	s0,a3
    1fe8:	00100613          	li	a2,1
    1fec:	00058463          	beqz	a1,1ff4 <frame_budget_observe+0x2c>
    1ff0:	00058613          	mv	a2,a1
    1ff4:	00891713          	slli	a4,s2,0x8
    1ff8:	fff70593          	addi	a1,a4,-1
    1ffc:	00c58533          	add	a0,a1,a2
    2000:	00173713          	seqz	a4,a4
    2004:	01895793          	srli	a5,s2,0x18
    2008:	40e787b3          	sub	a5,a5,a4
    200c:	00b535b3          	sltu	a1,a0,a1
    2010:	00f585b3          	add	a1,a1,a5
    2014:	00000693          	li	a3,0
    2018:	175030ef          	jal	ra,598c <__udivdi3>
    201c:	00050793          	mv	a5,a0
    2020:	00058463          	beqz	a1,2028 <frame_budget_observe+0x60>
    2024:	fff00793          	li	a5,-1
    2028:	0004a683          	lw	a3,0(s1)
    202c:	00069e63          	bnez	a3,2048 <frame_budget_observe+0x80>
    2030:	00f4a223          	sw	a5,4(s1)
    2034:	0004a423          	sw	zero,8(s1)
    2038:	0004a623          	sw	zero,12(s1)
    203c:	00168693          	addi	a3,a3,1
    2040:	00d4a023          	sw	a3,0(s1)
    2044:	0900006f          	j	20d4 <frame_budget_observe+0x10c>
    2048:	0044a703          	lw	a4,4(s1)
    204c:	00371613          	slli	a2,a4,0x3
    2050:	01d75593          	srli	a1,a4,0x1d
    2054:	40e60733          	sub	a4,a2,a4
    2058:	00e63633          	sltu	a2,a2,a4
    205c:	00f707b3          	add	a5,a4,a5
    2060:	00e7b733          	sltu	a4,a5,a4
    2064:	40c58633          	sub	a2,a1,a2
    2068:	00c70733          	add	a4,a4,a2
    206c:	01d71713          	slli	a4,a4,0x1d
    2070:	0037d793          	srli	a5,a5,0x3
    2074:	00f767b3          	or	a5,a4,a5
    2078:	00f4a223          	sw	a5,4(s1)
    207c:	fff00793          	li	a5,-1
    2080:	04f40663          	beq	s0,a5,20cc <frame_budget_observe+0x104>
    2084:	00c4a783          	lw	a5,12(s1)
    2088:	00379613          	slli	a2,a5,0x3
    208c:	01d7d713          	srli	a4,a5,0x1d
    2090:	40f607b3          	sub	a5,a2,a5
    2094:	00f63633          	sltu	a2,a2,a5
    2098:	40c70733          	sub	a4,a4,a2
    209c:	05247863          	bgeu	s0,s2,20ec <frame_budget_observe+0x124>
    20a0:	40890433          	sub	s0,s2,s0
    20a4:	00f407b3          	add	a5,s0,a5
    20a8:	0087b433          	sltu	s0,a5,s0
    20ac:	00e40433          	add	s0,s0,a4
    20b0:	01d41413          	slli	s0,s0,0x1d
    20b4:	0037d793          	srli	a5,a5,0x3
    20b8:	00f467b3          	or	a5,s0,a5
    20bc:	00f4a623          	sw	a5,12(s1)
    20c0:	0104a783          	lw	a5,16(s1)
    20c4:	00178793          	addi	a5,a5,1
    20c8:	00f4a823          	sw	a5,16(s1)
    20cc:	fff00793          	li	a5,-1
    20d0:	f6f696e3          	bne	a3,a5,203c <frame_budget_observe+0x74>
    20d4:	00c12083          	lw	ra,12(sp)
    20d8:	00812403          	lw	s0,8(sp)
    20dc:	00412483          	lw	s1,4(sp)
    20e0:	00012903          	lw	s2,0(sp)
    20e4:	01010113          	addi	sp,sp,16
    20e8:	00008067          	ret
    20ec:	41240433          	sub	s0,s0,s2
    20f0:	00f407b3          	add	a5,s0,a5
    20f4:	0087b433          	sltu	s0,a5,s0
    20f8:	00e40433          	add	s0,s0,a4
    20fc:	01d41413          	slli	s0,s0,0x1d
    2100:	0037d793          	srli	a5,a5,0x3
    2104:	00f467b3          	or	a5,s0,a5
    2108:	00f4a623          	sw	a5,12(s1)
    210c:	fc1ff06f          	j	20cc <frame_budget_observe+0x104>

00002110 <frame_budget_fits>:
    2110:	00052783          	lw	a5,0(a0)
    2114:	02078663          	beqz	a5,2140 <frame_budget_fits+0x30>
    2118:	ff010113          	addi	sp,sp,-16
    211c:	00812423          	sw	s0,8(sp)
    2120:	00112623          	sw	ra,12(sp)
    2124:	00060413          	mv	s0,a2
    2128:	e45ff0ef          	jal	ra,1f6c <frame_budget_predict>
    212c:	00c12083          	lw	ra,12(sp)
    2130:	00853533          	sltu	a0,a0,s0
    2134:	00812403          	lw	s0,8(sp)
    2138:	01010113          	addi	sp,sp,16
    213c:	00008067          	ret
    2140:	00000513          	li	a0,0
    2144:	00008067          	ret

00002148 <sin8>:
    2148:	04057713          	andi	a4,a0,64
    214c:	00050793          	mv	a5,a0
    2150:	03f57693          	andi	a3,a0,63
    2154:	00070663          	beqz	a4,2160 <sin8+0x18>
    2158:	04000713          	li	a4,64
    215c:	40d706b3          	sub	a3,a4,a3
    2160:	00006737          	lui	a4,0x6
    2164:	00169693          	slli	a3,a3,0x1
    2168:	2bc70713          	addi	a4,a4,700 # 62bc <sine>
    216c:	00d70733          	add	a4,a4,a3
    2170:	0807f793          	andi	a5,a5,128
    2174:	00071503          	lh	a0,0(a4)
    2178:	00078463          	beqz	a5,2180 <sin8+0x38>
    217c:	40a00533          	neg	a0,a0
    2180:	00008067          	ret

00002184 <remove_at>:
    2184:	00159693          	slli	a3,a1,0x1
    2188:	00012737          	lui	a4,0x12
    218c:	00e50733          	add	a4,a0,a4
    2190:	00d506b3          	add	a3,a0,a3
    2194:	000107b7          	lui	a5,0x10
    2198:	00f686b3          	add	a3,a3,a5
    219c:	03475783          	lhu	a5,52(a4) # 12034 <game+0xa814>
    21a0:	00008837          	lui	a6,0x8
    21a4:	0006d603          	lhu	a2,0(a3)
    21a8:	fff78793          	addi	a5,a5,-1 # ffff <game+0x87df>
    21ac:	01079793          	slli	a5,a5,0x10
    21b0:	0107d793          	srli	a5,a5,0x10
    21b4:	02f71a23          	sh	a5,52(a4)
    21b8:	010787b3          	add	a5,a5,a6
    21bc:	00179793          	slli	a5,a5,0x1
    21c0:	00f507b3          	add	a5,a0,a5
    21c4:	0007d783          	lhu	a5,0(a5)
    21c8:	00f69023          	sh	a5,0(a3)
    21cc:	00579793          	slli	a5,a5,0x5
    21d0:	00f507b3          	add	a5,a0,a5
    21d4:	00b79c23          	sh	a1,24(a5)
    21d8:	00561793          	slli	a5,a2,0x5
    21dc:	00f507b3          	add	a5,a0,a5
    21e0:	00078f23          	sb	zero,30(a5)
    21e4:	03675783          	lhu	a5,54(a4)
    21e8:	00178693          	addi	a3,a5,1
    21ec:	02d71b23          	sh	a3,54(a4)
    21f0:	00009737          	lui	a4,0x9
    21f4:	80070713          	addi	a4,a4,-2048 # 8800 <game+0xfe0>
    21f8:	00e787b3          	add	a5,a5,a4
    21fc:	00179793          	slli	a5,a5,0x1
    2200:	00f50533          	add	a0,a0,a5
    2204:	00c51023          	sh	a2,0(a0)
    2208:	00008067          	ret

0000220c <game_init>:
    220c:	000127b7          	lui	a5,0x12
    2210:	00000713          	li	a4,0
    2214:	04478693          	addi	a3,a5,68 # 12044 <game+0xa824>
    2218:	00e50633          	add	a2,a0,a4
    221c:	00060023          	sb	zero,0(a2)
    2220:	00170713          	addi	a4,a4,1
    2224:	fed71ae3          	bne	a4,a3,2218 <game_init+0xc>
    2228:	00f507b3          	add	a5,a0,a5
    222c:	00b7a023          	sw	a1,0(a5)
    2230:	00059463          	bnez	a1,2238 <game_init+0x2c>
    2234:	00100593          	li	a1,1
    2238:	00b7a223          	sw	a1,4(a5)
    223c:	00001737          	lui	a4,0x1
    2240:	000127b7          	lui	a5,0x12
    2244:	00f507b3          	add	a5,a0,a5
    2248:	80070713          	addi	a4,a4,-2048 # 800 <CUSTOM2+0x7a5>
    224c:	02e79b23          	sh	a4,54(a5) # 12036 <game+0xa816>
    2250:	000117b7          	lui	a5,0x11
    2254:	00f507b3          	add	a5,a0,a5
    2258:	7ff00713          	li	a4,2047
    225c:	fff00693          	li	a3,-1
    2260:	00e79023          	sh	a4,0(a5) # 11000 <game+0x97e0>
    2264:	fff70713          	addi	a4,a4,-1
    2268:	00278793          	addi	a5,a5,2
    226c:	fed71ae3          	bne	a4,a3,2260 <game_init+0x54>
    2270:	000127b7          	lui	a5,0x12
    2274:	00f50533          	add	a0,a0,a5
    2278:	0001e7b7          	lui	a5,0x1e
    227c:	02f52623          	sw	a5,44(a0)
    2280:	000247b7          	lui	a5,0x24
    2284:	02f52823          	sw	a5,48(a0)
    2288:	30300793          	li	a5,771
    228c:	04f51023          	sh	a5,64(a0)
    2290:	02800793          	li	a5,40
    2294:	02f51e23          	sh	a5,60(a0)
    2298:	00008067          	ret

0000229c <game_spawn>:
    229c:	ff010113          	addi	sp,sp,-16
    22a0:	00812623          	sw	s0,12(sp)
    22a4:	01014283          	lbu	t0,16(sp)
    22a8:	06078463          	beqz	a5,2310 <game_spawn+0x74>
    22ac:	00586333          	or	t1,a6,t0
    22b0:	00100f93          	li	t6,1
    22b4:	046fee63          	bltu	t6,t1,2310 <game_spawn+0x74>
    22b8:	00300313          	li	t1,3
    22bc:	05136a63          	bltu	t1,a7,2310 <game_spawn+0x74>
    22c0:	00010337          	lui	t1,0x10
    22c4:	00658eb3          	add	t4,a1,t1
    22c8:	0005ce37          	lui	t3,0x5c
    22cc:	05de6263          	bltu	t3,t4,2310 <game_spawn+0x74>
    22d0:	00660333          	add	t1,a2,t1
    22d4:	0004de37          	lui	t3,0x4d
    22d8:	026e6c63          	bltu	t3,t1,2310 <game_spawn+0x74>
    22dc:	00004337          	lui	t1,0x4
    22e0:	00668e33          	add	t3,a3,t1
    22e4:	000083b7          	lui	t2,0x8
    22e8:	03c3e463          	bltu	t2,t3,2310 <game_spawn+0x74>
    22ec:	00670333          	add	t1,a4,t1
    22f0:	0263e063          	bltu	t2,t1,2310 <game_spawn+0x74>
    22f4:	00012eb7          	lui	t4,0x12
    22f8:	01d50eb3          	add	t4,a0,t4
    22fc:	036ed303          	lhu	t1,54(t4) # 12036 <game+0xa816>
    2300:	02031063          	bnez	t1,2320 <game_spawn+0x84>
    2304:	020ea783          	lw	a5,32(t4)
    2308:	00178793          	addi	a5,a5,1 # 24001 <__freertos_irq_stack_top+0x9791>
    230c:	02fea023          	sw	a5,32(t4)
    2310:	fff00513          	li	a0,-1
    2314:	00c12403          	lw	s0,12(sp)
    2318:	01010113          	addi	sp,sp,16
    231c:	00008067          	ret
    2320:	fff30313          	addi	t1,t1,-1 # 3fff <game_visual_apply+0x4b3>
    2324:	01031313          	slli	t1,t1,0x10
    2328:	00009e37          	lui	t3,0x9
    232c:	01035313          	srli	t1,t1,0x10
    2330:	800e0e13          	addi	t3,t3,-2048 # 8800 <game+0xfe0>
    2334:	026e9b23          	sh	t1,54(t4)
    2338:	01c30333          	add	t1,t1,t3
    233c:	00131313          	slli	t1,t1,0x1
    2340:	00650333          	add	t1,a0,t1
    2344:	00035f03          	lhu	t5,0(t1)
    2348:	00200437          	lui	s0,0x200
    234c:	fff40413          	addi	s0,s0,-1 # 1fffff <__freertos_irq_stack_top+0x1e578f>
    2350:	005f1313          	slli	t1,t5,0x5
    2354:	00650333          	add	t1,a0,t1
    2358:	01032e03          	lw	t3,16(t1)
    235c:	00e32623          	sw	a4,12(t1)
    2360:	00b32023          	sw	a1,0(t1)
    2364:	001e0e13          	addi	t3,t3,1
    2368:	028e7e33          	remu	t3,t3,s0
    236c:	00c32223          	sw	a2,4(t1)
    2370:	00d32423          	sw	a3,8(t1)
    2374:	00f31a23          	sh	a5,20(t1)
    2378:	00031b23          	sh	zero,22(t1)
    237c:	01030d23          	sb	a6,26(t1)
    2380:	01130da3          	sb	a7,27(t1)
    2384:	00530e23          	sb	t0,28(t1)
    2388:	00030ea3          	sb	zero,29(t1)
    238c:	01f30f23          	sb	t6,30(t1)
    2390:	01c32823          	sw	t3,16(t1)
    2394:	034ed783          	lhu	a5,52(t4)
    2398:	00f31c23          	sh	a5,24(t1)
    239c:	00178713          	addi	a4,a5,1
    23a0:	007787b3          	add	a5,a5,t2
    23a4:	00179793          	slli	a5,a5,0x1
    23a8:	00f50533          	add	a0,a0,a5
    23ac:	01cea783          	lw	a5,28(t4)
    23b0:	02ee9a23          	sh	a4,52(t4)
    23b4:	01e51023          	sh	t5,0(a0)
    23b8:	00178793          	addi	a5,a5,1
    23bc:	00be1513          	slli	a0,t3,0xb
    23c0:	00feae23          	sw	a5,28(t4)
    23c4:	01e56533          	or	a0,a0,t5
    23c8:	f4dff06f          	j	2314 <game_spawn+0x78>

000023cc <emit>:
    23cc:	fd010113          	addi	sp,sp,-48
    23d0:	03212023          	sw	s2,32(sp)
    23d4:	00050913          	mv	s2,a0
    23d8:	04060513          	addi	a0,a2,64
    23dc:	02112623          	sw	ra,44(sp)
    23e0:	02812423          	sw	s0,40(sp)
    23e4:	02912223          	sw	s1,36(sp)
    23e8:	01312e23          	sw	s3,28(sp)
    23ec:	01412c23          	sw	s4,24(sp)
    23f0:	01512a23          	sw	s5,20(sp)
    23f4:	01612823          	sw	s6,16(sp)
    23f8:	00078413          	mv	s0,a5
    23fc:	00058b13          	mv	s6,a1
    2400:	00060493          	mv	s1,a2
    2404:	00068993          	mv	s3,a3
    2408:	00070a13          	mv	s4,a4
    240c:	d3dff0ef          	jal	ra,2148 <sin8>
    2410:	00050a93          	mv	s5,a0
    2414:	00048513          	mv	a0,s1
    2418:	d31ff0ef          	jal	ra,2148 <sin8>
    241c:	02850733          	mul	a4,a0,s0
    2420:	00012023          	sw	zero,0(sp)
    2424:	0ffb7893          	zext.b	a7,s6
    2428:	008a1613          	slli	a2,s4,0x8
    242c:	00899593          	slli	a1,s3,0x8
    2430:	00090513          	mv	a0,s2
    2434:	00000813          	li	a6,0
    2438:	1e000793          	li	a5,480
    243c:	028a86b3          	mul	a3,s5,s0
    2440:	e5dff0ef          	jal	ra,229c <game_spawn>
    2444:	02c12083          	lw	ra,44(sp)
    2448:	02812403          	lw	s0,40(sp)
    244c:	02412483          	lw	s1,36(sp)
    2450:	02012903          	lw	s2,32(sp)
    2454:	01c12983          	lw	s3,28(sp)
    2458:	01812a03          	lw	s4,24(sp)
    245c:	01412a83          	lw	s5,20(sp)
    2460:	01012b03          	lw	s6,16(sp)
    2464:	03010113          	addi	sp,sp,48
    2468:	00008067          	ret

0000246c <game_sweep>:
    246c:	00050813          	mv	a6,a0
    2470:	00a7d663          	bge	a5,a0,247c <game_sweep+0x10>
    2474:	00000513          	li	a0,0
    2478:	2ec7c863          	blt	a5,a2,2768 <game_sweep+0x2fc>
    247c:	40f008b3          	neg	a7,a5
    2480:	01185663          	bge	a6,a7,248c <game_sweep+0x20>
    2484:	00000513          	li	a0,0
    2488:	2f164063          	blt	a2,a7,2768 <game_sweep+0x2fc>
    248c:	00b7d663          	bge	a5,a1,2498 <game_sweep+0x2c>
    2490:	00000513          	li	a0,0
    2494:	2cd7ca63          	blt	a5,a3,2768 <game_sweep+0x2fc>
    2498:	0115d663          	bge	a1,a7,24a4 <game_sweep+0x38>
    249c:	00000513          	li	a0,0
    24a0:	2d16c463          	blt	a3,a7,2768 <game_sweep+0x2fc>
    24a4:	fe010113          	addi	sp,sp,-32
    24a8:	41060e33          	sub	t3,a2,a6
    24ac:	01212a23          	sw	s2,20(sp)
    24b0:	41f65293          	srai	t0,a2,0x1f
    24b4:	41f85913          	srai	s2,a6,0x1f
    24b8:	01c63533          	sltu	a0,a2,t3
    24bc:	412282b3          	sub	t0,t0,s2
    24c0:	40a282b3          	sub	t0,t0,a0
    24c4:	03c28333          	mul	t1,t0,t3
    24c8:	40b688b3          	sub	a7,a3,a1
    24cc:	00812e23          	sw	s0,28(sp)
    24d0:	41f6d393          	srai	t2,a3,0x1f
    24d4:	41f5d413          	srai	s0,a1,0x1f
    24d8:	0116b533          	sltu	a0,a3,a7
    24dc:	408383b3          	sub	t2,t2,s0
    24e0:	40a383b3          	sub	t2,t2,a0
    24e4:	00912c23          	sw	s1,24(sp)
    24e8:	01312823          	sw	s3,16(sp)
    24ec:	03ce3eb3          	mulhu	t4,t3,t3
    24f0:	00131313          	slli	t1,t1,0x1
    24f4:	01412623          	sw	s4,12(sp)
    24f8:	01512423          	sw	s5,8(sp)
    24fc:	03138f33          	mul	t5,t2,a7
    2500:	01d30333          	add	t1,t1,t4
    2504:	03ce0533          	mul	a0,t3,t3
    2508:	001f1f13          	slli	t5,t5,0x1
    250c:	0318bfb3          	mulhu	t6,a7,a7
    2510:	03188eb3          	mul	t4,a7,a7
    2514:	01ff0f33          	add	t5,t5,t6
    2518:	01e30333          	add	t1,t1,t5
    251c:	01d50eb3          	add	t4,a0,t4
    2520:	00aeb533          	sltu	a0,t4,a0
    2524:	00650533          	add	a0,a0,t1
    2528:	00aeef33          	or	t5,t4,a0
    252c:	02e70fb3          	mul	t6,a4,a4
    2530:	02f78333          	mul	t1,a5,a5
    2534:	02e73733          	mulhu	a4,a4,a4
    2538:	02f7b7b3          	mulhu	a5,a5,a5
    253c:	060f1663          	bnez	t5,25a8 <game_sweep+0x13c>
    2540:	02b586b3          	mul	a3,a1,a1
    2544:	03080633          	mul	a2,a6,a6
    2548:	030818b3          	mulh	a7,a6,a6
    254c:	00c68633          	add	a2,a3,a2
    2550:	00d636b3          	sltu	a3,a2,a3
    2554:	02b59533          	mulh	a0,a1,a1
    2558:	01150533          	add	a0,a0,a7
    255c:	00a686b3          	add	a3,a3,a0
    2560:	00100893          	li	a7,1
    2564:	00d74663          	blt	a4,a3,2570 <game_sweep+0x104>
    2568:	00e69663          	bne	a3,a4,2574 <game_sweep+0x108>
    256c:	00cff463          	bgeu	t6,a2,2574 <game_sweep+0x108>
    2570:	00000893          	li	a7,0
    2574:	03080733          	mul	a4,a6,a6
    2578:	00100513          	li	a0,1
    257c:	02b586b3          	mul	a3,a1,a1
    2580:	03081833          	mulh	a6,a6,a6
    2584:	00d706b3          	add	a3,a4,a3
    2588:	00e6b733          	sltu	a4,a3,a4
    258c:	02b595b3          	mulh	a1,a1,a1
    2590:	00b80833          	add	a6,a6,a1
    2594:	01070733          	add	a4,a4,a6
    2598:	0ce7c263          	blt	a5,a4,265c <game_sweep+0x1f0>
    259c:	1af71263          	bne	a4,a5,2740 <game_sweep+0x2d4>
    25a0:	1ad37063          	bgeu	t1,a3,2740 <game_sweep+0x2d4>
    25a4:	0b80006f          	j	265c <game_sweep+0x1f0>
    25a8:	03028f33          	mul	t5,t0,a6
    25ac:	03c904b3          	mul	s1,s2,t3
    25b0:	03c839b3          	mulhu	s3,a6,t3
    25b4:	01e484b3          	add	s1,s1,t5
    25b8:	01348a33          	add	s4,s1,s3
    25bc:	02b384b3          	mul	s1,t2,a1
    25c0:	031409b3          	mul	s3,s0,a7
    25c4:	03c80f33          	mul	t5,a6,t3
    25c8:	009989b3          	add	s3,s3,s1
    25cc:	0315bab3          	mulhu	s5,a1,a7
    25d0:	031584b3          	mul	s1,a1,a7
    25d4:	015989b3          	add	s3,s3,s5
    25d8:	013a09b3          	add	s3,s4,s3
    25dc:	009f04b3          	add	s1,t5,s1
    25e0:	01e4bf33          	sltu	t5,s1,t5
    25e4:	013f0f33          	add	t5,t5,s3
    25e8:	f40f5ce3          	bgez	t5,2540 <game_sweep+0xd4>
    25ec:	409009b3          	neg	s3,s1
    25f0:	41e00f33          	neg	t5,t5
    25f4:	009034b3          	snez	s1,s1
    25f8:	409f0f33          	sub	t5,t5,s1
    25fc:	06af4463          	blt	t5,a0,2664 <game_sweep+0x1f8>
    2600:	01e51463          	bne	a0,t5,2608 <game_sweep+0x19c>
    2604:	07d9e063          	bltu	s3,t4,2664 <game_sweep+0x1f8>
    2608:	02c605b3          	mul	a1,a2,a2
    260c:	02d68533          	mul	a0,a3,a3
    2610:	02c61633          	mulh	a2,a2,a2
    2614:	00a58e33          	add	t3,a1,a0
    2618:	00be3833          	sltu	a6,t3,a1
    261c:	02d696b3          	mulh	a3,a3,a3
    2620:	00d608b3          	add	a7,a2,a3
    2624:	01180833          	add	a6,a6,a7
    2628:	00100893          	li	a7,1
    262c:	01074663          	blt	a4,a6,2638 <game_sweep+0x1cc>
    2630:	00e81663          	bne	a6,a4,263c <game_sweep+0x1d0>
    2634:	01cff463          	bgeu	t6,t3,263c <game_sweep+0x1d0>
    2638:	00000893          	li	a7,0
    263c:	00a58733          	add	a4,a1,a0
    2640:	00b735b3          	sltu	a1,a4,a1
    2644:	00d60633          	add	a2,a2,a3
    2648:	00c585b3          	add	a1,a1,a2
    264c:	00100513          	li	a0,1
    2650:	00b7c663          	blt	a5,a1,265c <game_sweep+0x1f0>
    2654:	0ef59663          	bne	a1,a5,2740 <game_sweep+0x2d4>
    2658:	0ee37463          	bgeu	t1,a4,2740 <game_sweep+0x2d4>
    265c:	00000513          	li	a0,0
    2660:	0e00006f          	j	2740 <game_sweep+0x2d4>
    2664:	031906b3          	mul	a3,s2,a7
    2668:	030383b3          	mul	t2,t2,a6
    266c:	03c40433          	mul	s0,s0,t3
    2670:	00768633          	add	a2,a3,t2
    2674:	02b282b3          	mul	t0,t0,a1
    2678:	03180f33          	mul	t5,a6,a7
    267c:	031834b3          	mulhu	s1,a6,a7
    2680:	005408b3          	add	a7,s0,t0
    2684:	03c58833          	mul	a6,a1,t3
    2688:	00960633          	add	a2,a2,s1
    268c:	03c5be33          	mulhu	t3,a1,t3
    2690:	410f05b3          	sub	a1,t5,a6
    2694:	00bf3933          	sltu	s2,t5,a1
    2698:	01c888b3          	add	a7,a7,t3
    269c:	41160633          	sub	a2,a2,a7
    26a0:	41260633          	sub	a2,a2,s2
    26a4:	02b60633          	mul	a2,a2,a1
    26a8:	00100893          	li	a7,1
    26ac:	02b58933          	mul	s2,a1,a1
    26b0:	00161613          	slli	a2,a2,0x1
    26b4:	02b5b5b3          	mulhu	a1,a1,a1
    26b8:	03d70733          	mul	a4,a4,t4
    26bc:	00b60633          	add	a2,a2,a1
    26c0:	03f505b3          	mul	a1,a0,t6
    26c4:	00e58733          	add	a4,a1,a4
    26c8:	03fe85b3          	mul	a1,t4,t6
    26cc:	03febfb3          	mulhu	t6,t4,t6
    26d0:	01f70733          	add	a4,a4,t6
    26d4:	00c74663          	blt	a4,a2,26e0 <game_sweep+0x274>
    26d8:	00e61663          	bne	a2,a4,26e4 <game_sweep+0x278>
    26dc:	0125f463          	bgeu	a1,s2,26e4 <game_sweep+0x278>
    26e0:	00000893          	li	a7,0
    26e4:	03d787b3          	mul	a5,a5,t4
    26e8:	00768733          	add	a4,a3,t2
    26ec:	00540433          	add	s0,s0,t0
    26f0:	410f06b3          	sub	a3,t5,a6
    26f4:	00970733          	add	a4,a4,s1
    26f8:	01c40433          	add	s0,s0,t3
    26fc:	00df3f33          	sltu	t5,t5,a3
    2700:	40870733          	sub	a4,a4,s0
    2704:	41e70733          	sub	a4,a4,t5
    2708:	02650533          	mul	a0,a0,t1
    270c:	02d70733          	mul	a4,a4,a3
    2710:	00f50533          	add	a0,a0,a5
    2714:	02d68633          	mul	a2,a3,a3
    2718:	00171713          	slli	a4,a4,0x1
    271c:	02d6b6b3          	mulhu	a3,a3,a3
    2720:	026e87b3          	mul	a5,t4,t1
    2724:	00d70733          	add	a4,a4,a3
    2728:	026ebeb3          	mulhu	t4,t4,t1
    272c:	01d50eb3          	add	t4,a0,t4
    2730:	00100513          	li	a0,1
    2734:	f2eec4e3          	blt	t4,a4,265c <game_sweep+0x1f0>
    2738:	01d71463          	bne	a4,t4,2740 <game_sweep+0x2d4>
    273c:	f2c7e0e3          	bltu	a5,a2,265c <game_sweep+0x1f0>
    2740:	01c12403          	lw	s0,28(sp)
    2744:	00151513          	slli	a0,a0,0x1
    2748:	01812483          	lw	s1,24(sp)
    274c:	01412903          	lw	s2,20(sp)
    2750:	01012983          	lw	s3,16(sp)
    2754:	00c12a03          	lw	s4,12(sp)
    2758:	00812a83          	lw	s5,8(sp)
    275c:	01156533          	or	a0,a0,a7
    2760:	02010113          	addi	sp,sp,32
    2764:	00008067          	ret
    2768:	00008067          	ret

0000276c <game_step_events>:
    276c:	f9010113          	addi	sp,sp,-112
    2770:	06812423          	sw	s0,104(sp)
    2774:	06912223          	sw	s1,100(sp)
    2778:	05312e23          	sw	s3,92(sp)
    277c:	05512a23          	sw	s5,84(sp)
    2780:	05612823          	sw	s6,80(sp)
    2784:	06112623          	sw	ra,108(sp)
    2788:	07212023          	sw	s2,96(sp)
    278c:	05412c23          	sw	s4,88(sp)
    2790:	05712623          	sw	s7,76(sp)
    2794:	05812423          	sw	s8,72(sp)
    2798:	05912223          	sw	s9,68(sp)
    279c:	05a12023          	sw	s10,64(sp)
    27a0:	03b12e23          	sw	s11,60(sp)
    27a4:	00012e23          	sw	zero,28(sp)
    27a8:	00050413          	mv	s0,a0
    27ac:	00058a93          	mv	s5,a1
    27b0:	00060b13          	mv	s6,a2
    27b4:	00068493          	mv	s1,a3
    27b8:	00070993          	mv	s3,a4
    27bc:	00068663          	beqz	a3,27c8 <game_step_events+0x5c>
    27c0:	000680e7          	jalr	a3
    27c4:	00a12e23          	sw	a0,28(sp)
    27c8:	00012a37          	lui	s4,0x12
    27cc:	01440a33          	add	s4,s0,s4
    27d0:	008a2783          	lw	a5,8(s4) # 12008 <game+0xa7e8>
    27d4:	015a2823          	sw	s5,16(s4)
    27d8:	100b7913          	andi	s2,s6,256
    27dc:	00178793          	addi	a5,a5,1
    27e0:	00fa2423          	sw	a5,8(s4)
    27e4:	06090e63          	beqz	s2,2860 <game_step_events+0xf4>
    27e8:	000a2583          	lw	a1,0(s4)
    27ec:	00040513          	mv	a0,s0
    27f0:	a1dff0ef          	jal	ra,220c <game_init>
    27f4:	015a2823          	sw	s5,16(s4)
    27f8:	00000913          	li	s2,0
    27fc:	00000a13          	li	s4,0
    2800:	02098263          	beqz	s3,2824 <game_step_events+0xb8>
    2804:	0149a223          	sw	s4,4(s3)
    2808:	0129a423          	sw	s2,8(s3)
    280c:	00000513          	li	a0,0
    2810:	00048863          	beqz	s1,2820 <game_step_events+0xb4>
    2814:	000480e7          	jalr	s1
    2818:	01c12783          	lw	a5,28(sp)
    281c:	40f50533          	sub	a0,a0,a5
    2820:	00a9a023          	sw	a0,0(s3)
    2824:	06c12083          	lw	ra,108(sp)
    2828:	06812403          	lw	s0,104(sp)
    282c:	06412483          	lw	s1,100(sp)
    2830:	06012903          	lw	s2,96(sp)
    2834:	05c12983          	lw	s3,92(sp)
    2838:	05812a03          	lw	s4,88(sp)
    283c:	05412a83          	lw	s5,84(sp)
    2840:	05012b03          	lw	s6,80(sp)
    2844:	04c12b83          	lw	s7,76(sp)
    2848:	04812c03          	lw	s8,72(sp)
    284c:	04412c83          	lw	s9,68(sp)
    2850:	04012d03          	lw	s10,64(sp)
    2854:	03c12d83          	lw	s11,60(sp)
    2858:	07010113          	addi	sp,sp,112
    285c:	00008067          	ret
    2860:	080b7793          	andi	a5,s6,128
    2864:	00078c63          	beqz	a5,287c <game_step_events+0x110>
    2868:	043a4783          	lbu	a5,67(s4)
    286c:	00079863          	bnez	a5,287c <game_step_events+0x110>
    2870:	042a4783          	lbu	a5,66(s4)
    2874:	0017c793          	xori	a5,a5,1
    2878:	04fa0123          	sb	a5,66(s4)
    287c:	000127b7          	lui	a5,0x12
    2880:	00f407b3          	add	a5,s0,a5
    2884:	0427c703          	lbu	a4,66(a5) # 12042 <game+0xa822>
    2888:	f60718e3          	bnez	a4,27f8 <game_step_events+0x8c>
    288c:	0437c683          	lbu	a3,67(a5)
    2890:	00100713          	li	a4,1
    2894:	f6e682e3          	beq	a3,a4,27f8 <game_step_events+0x8c>
    2898:	02c7a703          	lw	a4,44(a5)
    289c:	0307a783          	lw	a5,48(a5)
    28a0:	003ad693          	srli	a3,s5,0x3
    28a4:	02e12223          	sw	a4,36(sp)
    28a8:	001ad713          	srli	a4,s5,0x1
    28ac:	02f12423          	sw	a5,40(sp)
    28b0:	00177713          	andi	a4,a4,1
    28b4:	001af793          	andi	a5,s5,1
    28b8:	40f70733          	sub	a4,a4,a5
    28bc:	002ad793          	srli	a5,s5,0x2
    28c0:	0017f793          	andi	a5,a5,1
    28c4:	0016f693          	andi	a3,a3,1
    28c8:	010af613          	andi	a2,s5,16
    28cc:	40f686b3          	sub	a3,a3,a5
    28d0:	20000793          	li	a5,512
    28d4:	00061463          	bnez	a2,28dc <game_step_events+0x170>
    28d8:	60000793          	li	a5,1536
    28dc:	00070a63          	beqz	a4,28f0 <game_step_events+0x184>
    28e0:	00068863          	beqz	a3,28f0 <game_step_events+0x184>
    28e4:	0b500613          	li	a2,181
    28e8:	02c787b3          	mul	a5,a5,a2
    28ec:	4087d793          	srai	a5,a5,0x8
    28f0:	02e78733          	mul	a4,a5,a4
    28f4:	02412583          	lw	a1,36(sp)
    28f8:	00012637          	lui	a2,0x12
    28fc:	00c40633          	add	a2,s0,a2
    2900:	00b70733          	add	a4,a4,a1
    2904:	0003b5b7          	lui	a1,0x3b
    2908:	00e5d463          	bge	a1,a4,2910 <game_step_events+0x1a4>
    290c:	0003b737          	lui	a4,0x3b
    2910:	000015b7          	lui	a1,0x1
    2914:	00b75463          	bge	a4,a1,291c <game_step_events+0x1b0>
    2918:	00001737          	lui	a4,0x1
    291c:	02d787b3          	mul	a5,a5,a3
    2920:	02812683          	lw	a3,40(sp)
    2924:	02e62623          	sw	a4,44(a2) # 1202c <game+0xa80c>
    2928:	00012737          	lui	a4,0x12
    292c:	00e40733          	add	a4,s0,a4
    2930:	00d787b3          	add	a5,a5,a3
    2934:	0002c6b7          	lui	a3,0x2c
    2938:	00f6d463          	bge	a3,a5,2940 <game_step_events+0x1d4>
    293c:	0002c7b7          	lui	a5,0x2c
    2940:	000016b7          	lui	a3,0x1
    2944:	00d7d463          	bge	a5,a3,294c <game_step_events+0x1e0>
    2948:	000017b7          	lui	a5,0x1
    294c:	02f72823          	sw	a5,48(a4) # 12030 <game+0xa810>
    2950:	000127b7          	lui	a5,0x12
    2954:	00f407b3          	add	a5,s0,a5
    2958:	0387d703          	lhu	a4,56(a5) # 12038 <game+0xa818>
    295c:	00070663          	beqz	a4,2968 <game_step_events+0x1fc>
    2960:	fff70713          	addi	a4,a4,-1
    2964:	02e79c23          	sh	a4,56(a5)
    2968:	040b7b13          	andi	s6,s6,64
    296c:	100b1063          	bnez	s6,2a6c <game_step_events+0x300>
    2970:	00000b13          	li	s6,0
    2974:	00048663          	beqz	s1,2980 <game_step_events+0x214>
    2978:	000480e7          	jalr	s1
    297c:	00050b13          	mv	s6,a0
    2980:	000127b7          	lui	a5,0x12
    2984:	00f407b3          	add	a5,s0,a5
    2988:	03e7d703          	lhu	a4,62(a5) # 1203e <game+0xa81e>
    298c:	00c7ac83          	lw	s9,12(a5)
    2990:	14070863          	beqz	a4,2ae0 <game_step_events+0x374>
    2994:	fff70713          	addi	a4,a4,-1
    2998:	01071713          	slli	a4,a4,0x10
    299c:	01075713          	srli	a4,a4,0x10
    29a0:	02e79f23          	sh	a4,62(a5)
    29a4:	00071663          	bnez	a4,29b0 <game_step_events+0x244>
    29a8:	02800713          	li	a4,40
    29ac:	02e79e23          	sh	a4,60(a5)
    29b0:	000127b7          	lui	a5,0x12
    29b4:	00f407b3          	add	a5,s0,a5
    29b8:	03a7d703          	lhu	a4,58(a5) # 1203a <game+0xa81a>
    29bc:	00070663          	beqz	a4,29c8 <game_step_events+0x25c>
    29c0:	fff70713          	addi	a4,a4,-1
    29c4:	02e79d23          	sh	a4,58(a5)
    29c8:	020afa93          	andi	s5,s5,32
    29cc:	040a8663          	beqz	s5,2a18 <game_step_events+0x2ac>
    29d0:	00012a37          	lui	s4,0x12
    29d4:	01440a33          	add	s4,s0,s4
    29d8:	03aa5783          	lhu	a5,58(s4) # 1203a <game+0xa81a>
    29dc:	02079e63          	bnez	a5,2a18 <game_step_events+0x2ac>
    29e0:	030a2583          	lw	a1,48(s4)
    29e4:	fffff637          	lui	a2,0xfffff
    29e8:	00012023          	sw	zero,0(sp)
    29ec:	40060713          	addi	a4,a2,1024 # fffff400 <__freertos_irq_stack_top+0xfffe4b90>
    29f0:	00b60633          	add	a2,a2,a1
    29f4:	02ca2583          	lw	a1,44(s4)
    29f8:	05a00793          	li	a5,90
    29fc:	00000893          	li	a7,0
    2a00:	00100813          	li	a6,1
    2a04:	00000693          	li	a3,0
    2a08:	00040513          	mv	a0,s0
    2a0c:	891ff0ef          	jal	ra,229c <game_spawn>
    2a10:	00600793          	li	a5,6
    2a14:	02fa1d23          	sh	a5,58(s4)
    2a18:	1e048263          	beqz	s1,2bfc <game_step_events+0x490>
    2a1c:	000480e7          	jalr	s1
    2a20:	41650a33          	sub	s4,a0,s6
    2a24:	000480e7          	jalr	s1
    2a28:	02a12023          	sw	a0,32(sp)
    2a2c:	000128b7          	lui	a7,0x12
    2a30:	00000a93          	li	s5,0
    2a34:	01140c33          	add	s8,s0,a7
    2a38:	00002b37          	lui	s6,0x2
    2a3c:	034c5783          	lhu	a5,52(s8)
    2a40:	1cfae463          	bltu	s5,a5,2c08 <game_step_events+0x49c>
    2a44:	00048863          	beqz	s1,2a54 <game_step_events+0x2e8>
    2a48:	000480e7          	jalr	s1
    2a4c:	02012783          	lw	a5,32(sp)
    2a50:	40f50933          	sub	s2,a0,a5
    2a54:	000127b7          	lui	a5,0x12
    2a58:	00f407b3          	add	a5,s0,a5
    2a5c:	00c7a703          	lw	a4,12(a5) # 1200c <game+0xa7ec>
    2a60:	00170713          	addi	a4,a4,1
    2a64:	00e7a623          	sw	a4,12(a5)
    2a68:	d99ff06f          	j	2800 <game_step_events+0x94>
    2a6c:	00012a37          	lui	s4,0x12
    2a70:	01440a33          	add	s4,s0,s4
    2a74:	041a4783          	lbu	a5,65(s4) # 12041 <game+0xa821>
    2a78:	ee078ce3          	beqz	a5,2970 <game_step_events+0x204>
    2a7c:	fff78793          	addi	a5,a5,-1
    2a80:	04fa00a3          	sb	a5,65(s4)
    2a84:	07800793          	li	a5,120
    2a88:	02fa1c23          	sh	a5,56(s4)
    2a8c:	00000b13          	li	s6,0
    2a90:	00008cb7          	lui	s9,0x8
    2a94:	034a5783          	lhu	a5,52(s4)
    2a98:	ecfb7ce3          	bgeu	s6,a5,2970 <game_step_events+0x204>
    2a9c:	019b07b3          	add	a5,s6,s9
    2aa0:	00179793          	slli	a5,a5,0x1
    2aa4:	00f407b3          	add	a5,s0,a5
    2aa8:	0007d783          	lhu	a5,0(a5)
    2aac:	00579793          	slli	a5,a5,0x5
    2ab0:	00f407b3          	add	a5,s0,a5
    2ab4:	01a7c783          	lbu	a5,26(a5)
    2ab8:	02079063          	bnez	a5,2ad8 <game_step_events+0x36c>
    2abc:	000b0593          	mv	a1,s6
    2ac0:	00040513          	mv	a0,s0
    2ac4:	ec0ff0ef          	jal	ra,2184 <remove_at>
    2ac8:	014a2783          	lw	a5,20(s4)
    2acc:	00a78793          	addi	a5,a5,10
    2ad0:	00fa2a23          	sw	a5,20(s4)
    2ad4:	fc1ff06f          	j	2a94 <game_step_events+0x328>
    2ad8:	001b0b13          	addi	s6,s6,1 # 2001 <frame_budget_observe+0x39>
    2adc:	fb9ff06f          	j	2a94 <game_step_events+0x328>
    2ae0:	01e00713          	li	a4,30
    2ae4:	02ecf733          	remu	a4,s9,a4
    2ae8:	04071463          	bnez	a4,2b30 <game_step_events+0x3c4>
    2aec:	0047a683          	lw	a3,4(a5)
    2af0:	04000613          	li	a2,64
    2af4:	00000593          	li	a1,0
    2af8:	00d69713          	slli	a4,a3,0xd
    2afc:	00e6c6b3          	xor	a3,a3,a4
    2b00:	0116d713          	srli	a4,a3,0x11
    2b04:	00e6c6b3          	xor	a3,a3,a4
    2b08:	00569713          	slli	a4,a3,0x5
    2b0c:	00e6c6b3          	xor	a3,a3,a4
    2b10:	00d7a223          	sw	a3,4(a5)
    2b14:	0f100793          	li	a5,241
    2b18:	02f6f6b3          	remu	a3,a3,a5
    2b1c:	06000713          	li	a4,96
    2b20:	00400793          	li	a5,4
    2b24:	00040513          	mv	a0,s0
    2b28:	16868693          	addi	a3,a3,360 # 1168 <engine_queue_space+0x4>
    2b2c:	8a1ff0ef          	jal	ra,23cc <emit>
    2b30:	03c00793          	li	a5,60
    2b34:	02fcf7b3          	remu	a5,s9,a5
    2b38:	08078a63          	beqz	a5,2bcc <game_step_events+0x460>
    2b3c:	05a00793          	li	a5,90
    2b40:	02fcf7b3          	remu	a5,s9,a5
    2b44:	04079c63          	bnez	a5,2b9c <game_step_events+0x430>
    2b48:	000127b7          	lui	a5,0x12
    2b4c:	00f407b3          	add	a5,s0,a5
    2b50:	0047aa03          	lw	s4,4(a5) # 12004 <game+0xa7e4>
    2b54:	00da1713          	slli	a4,s4,0xd
    2b58:	00ea4a33          	xor	s4,s4,a4
    2b5c:	011a5713          	srli	a4,s4,0x11
    2b60:	00ea4a33          	xor	s4,s4,a4
    2b64:	005a1713          	slli	a4,s4,0x5
    2b68:	00ea4a33          	xor	s4,s4,a4
    2b6c:	0147a223          	sw	s4,4(a5)
    2b70:	0ffa7a13          	zext.b	s4,s4
    2b74:	100a0d13          	addi	s10,s4,256
    2b78:	000a0613          	mv	a2,s4
    2b7c:	00200793          	li	a5,2
    2b80:	0a000713          	li	a4,160
    2b84:	1e000693          	li	a3,480
    2b88:	00200593          	li	a1,2
    2b8c:	00040513          	mv	a0,s0
    2b90:	010a0a13          	addi	s4,s4,16
    2b94:	839ff0ef          	jal	ra,23cc <emit>
    2b98:	ff4d10e3          	bne	s10,s4,2b78 <game_step_events+0x40c>
    2b9c:	00600793          	li	a5,6
    2ba0:	02fcf7b3          	remu	a5,s9,a5
    2ba4:	e00796e3          	bnez	a5,29b0 <game_step_events+0x244>
    2ba8:	00500613          	li	a2,5
    2bac:	02cc8633          	mul	a2,s9,a2
    2bb0:	00300793          	li	a5,3
    2bb4:	09000713          	li	a4,144
    2bb8:	1e000693          	li	a3,480
    2bbc:	00300593          	li	a1,3
    2bc0:	00040513          	mv	a0,s0
    2bc4:	809ff0ef          	jal	ra,23cc <emit>
    2bc8:	de9ff06f          	j	29b0 <game_step_events+0x244>
    2bcc:	02800a13          	li	s4,40
    2bd0:	06000d13          	li	s10,96
    2bd4:	000a0613          	mv	a2,s4
    2bd8:	00300793          	li	a5,3
    2bdc:	07000713          	li	a4,112
    2be0:	1e000693          	li	a3,480
    2be4:	00100593          	li	a1,1
    2be8:	00040513          	mv	a0,s0
    2bec:	008a0a13          	addi	s4,s4,8
    2bf0:	fdcff0ef          	jal	ra,23cc <emit>
    2bf4:	ffaa10e3          	bne	s4,s10,2bd4 <game_step_events+0x468>
    2bf8:	f45ff06f          	j	2b3c <game_step_events+0x3d0>
    2bfc:	00000a13          	li	s4,0
    2c00:	02012023          	sw	zero,32(sp)
    2c04:	e29ff06f          	j	2a2c <game_step_events+0x2c0>
    2c08:	000087b7          	lui	a5,0x8
    2c0c:	00fa87b3          	add	a5,s5,a5
    2c10:	00179793          	slli	a5,a5,0x1
    2c14:	00f407b3          	add	a5,s0,a5
    2c18:	0007d303          	lhu	t1,0(a5) # 8000 <game+0x7e0>
    2c1c:	00100693          	li	a3,1
    2c20:	00531b93          	slli	s7,t1,0x5
    2c24:	017407b3          	add	a5,s0,s7
    2c28:	01c7c703          	lbu	a4,28(a5)
    2c2c:	0007a503          	lw	a0,0(a5)
    2c30:	0047a583          	lw	a1,4(a5)
    2c34:	00e12c23          	sw	a4,24(sp)
    2c38:	02d71463          	bne	a4,a3,2c60 <game_step_events+0x4f4>
    2c3c:	0167d703          	lhu	a4,22(a5)
    2c40:	01e00693          	li	a3,30
    2c44:	00d71e63          	bne	a4,a3,2c60 <game_step_events+0x4f4>
    2c48:	00c7a703          	lw	a4,12(a5)
    2c4c:	0087a683          	lw	a3,8(a5)
    2c50:	40e00733          	neg	a4,a4
    2c54:	40d006b3          	neg	a3,a3
    2c58:	00d7a423          	sw	a3,8(a5)
    2c5c:	00e7a623          	sw	a4,12(a5)
    2c60:	0087ae03          	lw	t3,8(a5)
    2c64:	00c7a803          	lw	a6,12(a5)
    2c68:	01c50d33          	add	s10,a0,t3
    2c6c:	01058cb3          	add	s9,a1,a6
    2c70:	01a7a023          	sw	s10,0(a5)
    2c74:	0197a223          	sw	s9,4(a5)
    2c78:	017407b3          	add	a5,s0,s7
    2c7c:	0167d703          	lhu	a4,22(a5)
    2c80:	016d0db3          	add	s11,s10,s6
    2c84:	00170713          	addi	a4,a4,1
    2c88:	00e79b23          	sh	a4,22(a5)
    2c8c:	01a7c783          	lbu	a5,26(a5)
    2c90:	0e079863          	bnez	a5,2d80 <game_step_events+0x614>
    2c94:	02812803          	lw	a6,40(sp)
    2c98:	030c2683          	lw	a3,48(s8)
    2c9c:	02cc2603          	lw	a2,44(s8)
    2ca0:	410585b3          	sub	a1,a1,a6
    2ca4:	02412803          	lw	a6,36(sp)
    2ca8:	800b0793          	addi	a5,s6,-2048
    2cac:	70000713          	li	a4,1792
    2cb0:	40dc86b3          	sub	a3,s9,a3
    2cb4:	40cd0633          	sub	a2,s10,a2
    2cb8:	41050533          	sub	a0,a0,a6
    2cbc:	fb0ff0ef          	jal	ra,246c <game_sweep>
    2cc0:	00157793          	andi	a5,a0,1
    2cc4:	04078663          	beqz	a5,2d10 <game_step_events+0x5a4>
    2cc8:	038c5783          	lhu	a5,56(s8)
    2ccc:	04079263          	bnez	a5,2d10 <game_step_events+0x5a4>
    2cd0:	024c2783          	lw	a5,36(s8)
    2cd4:	07800713          	li	a4,120
    2cd8:	02ec1c23          	sh	a4,56(s8)
    2cdc:	00178793          	addi	a5,a5,1
    2ce0:	02fc2223          	sw	a5,36(s8)
    2ce4:	040c4783          	lbu	a5,64(s8)
    2ce8:	fff78793          	addi	a5,a5,-1
    2cec:	0ff7f793          	zext.b	a5,a5
    2cf0:	04fc0023          	sb	a5,64(s8)
    2cf4:	00079663          	bnez	a5,2d00 <game_step_events+0x594>
    2cf8:	00100793          	li	a5,1
    2cfc:	04fc01a3          	sb	a5,67(s8)
    2d00:	000a8593          	mv	a1,s5
    2d04:	00040513          	mv	a0,s0
    2d08:	c7cff0ef          	jal	ra,2184 <remove_at>
    2d0c:	d31ff06f          	j	2a3c <game_step_events+0x2d0>
    2d10:	00357513          	andi	a0,a0,3
    2d14:	00200793          	li	a5,2
    2d18:	02f50863          	beq	a0,a5,2d48 <game_step_events+0x5dc>
    2d1c:	000407b7          	lui	a5,0x40
    2d20:	07b7f863          	bgeu	a5,s11,2d90 <game_step_events+0x624>
    2d24:	000107b7          	lui	a5,0x10
    2d28:	00fd07b3          	add	a5,s10,a5
    2d2c:	0005c737          	lui	a4,0x5c
    2d30:	10f77863          	bgeu	a4,a5,2e40 <game_step_events+0x6d4>
    2d34:	01740333          	add	t1,s0,s7
    2d38:	01435783          	lhu	a5,20(t1)
    2d3c:	fff78793          	addi	a5,a5,-1 # ffff <game+0x87df>
    2d40:	00f31a23          	sh	a5,20(t1)
    2d44:	fbdff06f          	j	2d00 <game_step_events+0x594>
    2d48:	017407b3          	add	a5,s0,s7
    2d4c:	01d7c703          	lbu	a4,29(a5)
    2d50:	fc0716e3          	bnez	a4,2d1c <game_step_events+0x5b0>
    2d54:	00100713          	li	a4,1
    2d58:	00e78ea3          	sb	a4,29(a5)
    2d5c:	000127b7          	lui	a5,0x12
    2d60:	00f407b3          	add	a5,s0,a5
    2d64:	0187a703          	lw	a4,24(a5) # 12018 <game+0xa7f8>
    2d68:	00170713          	addi	a4,a4,1 # 5c001 <__freertos_irq_stack_top+0x41791>
    2d6c:	00e7ac23          	sw	a4,24(a5)
    2d70:	0147a703          	lw	a4,20(a5)
    2d74:	00a70713          	addi	a4,a4,10
    2d78:	00e7aa23          	sw	a4,20(a5)
    2d7c:	fa1ff06f          	j	2d1c <game_step_events+0x5b0>
    2d80:	03cc5e83          	lhu	t4,60(s8)
    2d84:	020e9c63          	bnez	t4,2dbc <game_step_events+0x650>
    2d88:	000407b7          	lui	a5,0x40
    2d8c:	0bb7e263          	bltu	a5,s11,2e30 <game_step_events+0x6c4>
    2d90:	ffffe7b7          	lui	a5,0xffffe
    2d94:	0efcc463          	blt	s9,a5,2e7c <game_step_events+0x710>
    2d98:	0002f7b7          	lui	a5,0x2f
    2d9c:	0b97c663          	blt	a5,s9,2e48 <game_step_events+0x6dc>
    2da0:	01740333          	add	t1,s0,s7
    2da4:	01435783          	lhu	a5,20(t1)
    2da8:	fff78793          	addi	a5,a5,-1 # 2efff <__freertos_irq_stack_top+0x1478f>
    2dac:	01079793          	slli	a5,a5,0x10
    2db0:	0107d793          	srli	a5,a5,0x10
    2db4:	00f31a23          	sh	a5,20(t1)
    2db8:	0b80006f          	j	2e70 <game_step_events+0x704>
    2dbc:	00002737          	lui	a4,0x2
    2dc0:	ffffa837          	lui	a6,0xffffa
    2dc4:	fffe28b7          	lui	a7,0xfffe2
    2dc8:	f0070793          	addi	a5,a4,-256 # 1f00 <platform_perf_clear>
    2dcc:	00078713          	mv	a4,a5
    2dd0:	010c86b3          	add	a3,s9,a6
    2dd4:	011d0633          	add	a2,s10,a7
    2dd8:	010585b3          	add	a1,a1,a6
    2ddc:	01150533          	add	a0,a0,a7
    2de0:	03d12623          	sw	t4,44(sp)
    2de4:	e88ff0ef          	jal	ra,246c <game_sweep>
    2de8:	02c12e83          	lw	t4,44(sp)
    2dec:	f20508e3          	beqz	a0,2d1c <game_step_events+0x5b0>
    2df0:	014c2783          	lw	a5,20(s8)
    2df4:	fffe8e93          	addi	t4,t4,-1
    2df8:	010e9e93          	slli	t4,t4,0x10
    2dfc:	06478713          	addi	a4,a5,100
    2e00:	010ede93          	srli	t4,t4,0x10
    2e04:	00ec2a23          	sw	a4,20(s8)
    2e08:	03dc1e23          	sh	t4,60(s8)
    2e0c:	ee0e9ae3          	bnez	t4,2d00 <game_step_events+0x594>
    2e10:	028c2703          	lw	a4,40(s8)
    2e14:	44c78793          	addi	a5,a5,1100
    2e18:	00fc2a23          	sw	a5,20(s8)
    2e1c:	00170713          	addi	a4,a4,1
    2e20:	0b400793          	li	a5,180
    2e24:	02ec2423          	sw	a4,40(s8)
    2e28:	02fc1f23          	sh	a5,62(s8)
    2e2c:	ed5ff06f          	j	2d00 <game_step_events+0x594>
    2e30:	000107b7          	lui	a5,0x10
    2e34:	00fd0e33          	add	t3,s10,a5
    2e38:	0005c7b7          	lui	a5,0x5c
    2e3c:	efc7ece3          	bltu	a5,t3,2d34 <game_step_events+0x5c8>
    2e40:	ffff07b7          	lui	a5,0xffff0
    2e44:	eefcc8e3          	blt	s9,a5,2d34 <game_step_events+0x5c8>
    2e48:	0003d7b7          	lui	a5,0x3d
    2e4c:	ef97c4e3          	blt	a5,s9,2d34 <game_step_events+0x5c8>
    2e50:	01740333          	add	t1,s0,s7
    2e54:	01435783          	lhu	a5,20(t1)
    2e58:	fff78793          	addi	a5,a5,-1 # 3cfff <__freertos_irq_stack_top+0x2278f>
    2e5c:	01079793          	slli	a5,a5,0x10
    2e60:	0107d793          	srli	a5,a5,0x10
    2e64:	00f31a23          	sh	a5,20(t1)
    2e68:	e8078ce3          	beqz	a5,2d00 <game_step_events+0x594>
    2e6c:	01812783          	lw	a5,24(sp)
    2e70:	e80788e3          	beqz	a5,2d00 <game_step_events+0x594>
    2e74:	001a8a93          	addi	s5,s5,1
    2e78:	bc5ff06f          	j	2a3c <game_step_events+0x2d0>
    2e7c:	ffff07b7          	lui	a5,0xffff0
    2e80:	eafccae3          	blt	s9,a5,2d34 <game_step_events+0x5c8>
    2e84:	fcdff06f          	j	2e50 <game_step_events+0x6e4>

00002e88 <game_timer_init>:
    2e88:	00000793          	li	a5,0
    2e8c:	00000813          	li	a6,0
    2e90:	00b52023          	sw	a1,0(a0)
    2e94:	00c52223          	sw	a2,4(a0)
    2e98:	00f52823          	sw	a5,16(a0)
    2e9c:	01052a23          	sw	a6,20(a0)
    2ea0:	00052423          	sw	zero,8(a0)
    2ea4:	00008067          	ret

00002ea8 <game_timer_due>:
    2ea8:	fd010113          	addi	sp,sp,-48
    2eac:	02812423          	sw	s0,40(sp)
    2eb0:	02112623          	sw	ra,44(sp)
    2eb4:	02912223          	sw	s1,36(sp)
    2eb8:	03212023          	sw	s2,32(sp)
    2ebc:	01312e23          	sw	s3,28(sp)
    2ec0:	00052783          	lw	a5,0(a0)
    2ec4:	00b52023          	sw	a1,0(a0)
    2ec8:	00050413          	mv	s0,a0
    2ecc:	02060c63          	beqz	a2,2f04 <game_timer_due+0x5c>
    2ed0:	00000793          	li	a5,0
    2ed4:	00000813          	li	a6,0
    2ed8:	00f52823          	sw	a5,16(a0)
    2edc:	01052a23          	sw	a6,20(a0)
    2ee0:	00000913          	li	s2,0
    2ee4:	02c12083          	lw	ra,44(sp)
    2ee8:	02812403          	lw	s0,40(sp)
    2eec:	02412483          	lw	s1,36(sp)
    2ef0:	01c12983          	lw	s3,28(sp)
    2ef4:	00090513          	mv	a0,s2
    2ef8:	02012903          	lw	s2,32(sp)
    2efc:	03010113          	addi	sp,sp,48
    2f00:	00008067          	ret
    2f04:	40f585b3          	sub	a1,a1,a5
    2f08:	03c00793          	li	a5,60
    2f0c:	02f584b3          	mul	s1,a1,a5
    2f10:	01052983          	lw	s3,16(a0)
    2f14:	00452603          	lw	a2,4(a0)
    2f18:	02f5b5b3          	mulhu	a1,a1,a5
    2f1c:	01452783          	lw	a5,20(a0)
    2f20:	013489b3          	add	s3,s1,s3
    2f24:	0099b4b3          	sltu	s1,s3,s1
    2f28:	01352823          	sw	s3,16(a0)
    2f2c:	00f585b3          	add	a1,a1,a5
    2f30:	00b484b3          	add	s1,s1,a1
    2f34:	00952a23          	sw	s1,20(a0)
    2f38:	fa0604e3          	beqz	a2,2ee0 <game_timer_due+0x38>
    2f3c:	00000693          	li	a3,0
    2f40:	00098513          	mv	a0,s3
    2f44:	00048593          	mv	a1,s1
    2f48:	00c12623          	sw	a2,12(sp)
    2f4c:	241020ef          	jal	ra,598c <__udivdi3>
    2f50:	00c12603          	lw	a2,12(sp)
    2f54:	00050913          	mv	s2,a0
    2f58:	00000693          	li	a3,0
    2f5c:	00098513          	mv	a0,s3
    2f60:	00048593          	mv	a1,s1
    2f64:	6e1020ef          	jal	ra,5e44 <__umoddi3>
    2f68:	00a42823          	sw	a0,16(s0)
    2f6c:	00b42a23          	sw	a1,20(s0)
    2f70:	00100793          	li	a5,1
    2f74:	f727f8e3          	bgeu	a5,s2,2ee4 <game_timer_due+0x3c>
    2f78:	00842783          	lw	a5,8(s0)
    2f7c:	fff78793          	addi	a5,a5,-1 # fffeffff <__freertos_irq_stack_top+0xfffd578f>
    2f80:	012787b3          	add	a5,a5,s2
    2f84:	00f42423          	sw	a5,8(s0)
    2f88:	f5dff06f          	j	2ee4 <game_timer_due+0x3c>

00002f8c <game_demo_input>:
    2f8c:	1e000713          	li	a4,480
    2f90:	02e57733          	remu	a4,a0,a4
    2f94:	07700693          	li	a3,119
    2f98:	00050793          	mv	a5,a0
    2f9c:	02200513          	li	a0,34
    2fa0:	02e6f063          	bgeu	a3,a4,2fc0 <game_demo_input+0x34>
    2fa4:	0ef00693          	li	a3,239
    2fa8:	03100513          	li	a0,49
    2fac:	00e6fa63          	bgeu	a3,a4,2fc0 <game_demo_input+0x34>
    2fb0:	16700693          	li	a3,359
    2fb4:	03200513          	li	a0,50
    2fb8:	00e6e463          	bltu	a3,a4,2fc0 <game_demo_input+0x34>
    2fbc:	02100513          	li	a0,33
    2fc0:	25800713          	li	a4,600
    2fc4:	00e79663          	bne	a5,a4,2fd0 <game_demo_input+0x44>
    2fc8:	08056513          	ori	a0,a0,128
    2fcc:	00008067          	ret
    2fd0:	29400713          	li	a4,660
    2fd4:	fee78ae3          	beq	a5,a4,2fc8 <game_demo_input+0x3c>
    2fd8:	38400713          	li	a4,900
    2fdc:	00e78663          	beq	a5,a4,2fe8 <game_demo_input+0x5c>
    2fe0:	4b000713          	li	a4,1200
    2fe4:	00e79463          	bne	a5,a4,2fec <game_demo_input+0x60>
    2fe8:	04056513          	ori	a0,a0,64
    2fec:	00008067          	ret

00002ff0 <pixel>:
    2ff0:	00859593          	slli	a1,a1,0x8
    2ff4:	00054663          	bltz	a0,3000 <pixel+0x10>
    2ff8:	02b54533          	div	a0,a0,a1
    2ffc:	00008067          	ret
    3000:	40a58533          	sub	a0,a1,a0
    3004:	fff50513          	addi	a0,a0,-1
    3008:	02b54533          	div	a0,a0,a1
    300c:	40a00533          	neg	a0,a0
    3010:	00008067          	ret

00003014 <game_assets_init>:
    3014:	f9010113          	addi	sp,sp,-112
    3018:	06812623          	sw	s0,108(sp)
    301c:	06912423          	sw	s1,104(sp)
    3020:	07212223          	sw	s2,100(sp)
    3024:	07312023          	sw	s3,96(sp)
    3028:	05412e23          	sw	s4,92(sp)
    302c:	05512c23          	sw	s5,88(sp)
    3030:	05612a23          	sw	s6,84(sp)
    3034:	05712823          	sw	s7,80(sp)
    3038:	05812623          	sw	s8,76(sp)
    303c:	05912423          	sw	s9,72(sp)
    3040:	05a12223          	sw	s10,68(sp)
    3044:	05b12023          	sw	s11,64(sp)
    3048:	00b12a23          	sw	a1,20(sp)
    304c:	02d12023          	sw	a3,32(sp)
    3050:	4c050e63          	beqz	a0,352c <game_assets_init+0x518>
    3054:	00050793          	mv	a5,a0
    3058:	ffe00513          	li	a0,-2
    305c:	4c058a63          	beqz	a1,3530 <game_assets_init+0x51c>
    3060:	00100693          	li	a3,1
    3064:	00d70663          	beq	a4,a3,3070 <game_assets_init+0x5c>
    3068:	00400693          	li	a3,4
    306c:	4cd71263          	bne	a4,a3,3530 <game_assets_init+0x51c>
    3070:	07f67693          	andi	a3,a2,127
    3074:	ffe00513          	li	a0,-2
    3078:	4a069c63          	bnez	a3,3530 <game_assets_init+0x51c>
    307c:	00078593          	mv	a1,a5
    3080:	000067b7          	lui	a5,0x6
    3084:	41c78793          	addi	a5,a5,1052 # 641c <digits>
    3088:	02f12623          	sw	a5,44(sp)
    308c:	000067b7          	lui	a5,0x6
    3090:	3f878793          	addi	a5,a5,1016 # 63f8 <labels.2>
    3094:	02f12823          	sw	a5,48(sp)
    3098:	000047b7          	lui	a5,0x4
    309c:	9c978793          	addi	a5,a5,-1591 # 39c9 <game_export+0x459>
    30a0:	02f12a23          	sw	a5,52(sp)
    30a4:	000067b7          	lui	a5,0x6
    30a8:	00010f37          	lui	t5,0x10
    30ac:	34078793          	addi	a5,a5,832 # 6340 <font.1>
    30b0:	00175a13          	srli	s4,a4,0x1
    30b4:	81018413          	addi	s0,gp,-2032 # 6628 <colors.0>
    30b8:	00000513          	li	a0,0
    30bc:	ff700293          	li	t0,-9
    30c0:	02000893          	li	a7,32
    30c4:	81ff0813          	addi	a6,t5,-2017 # f81f <game+0x7fff>
    30c8:	02f12e23          	sw	a5,60(sp)
    30cc:	01500793          	li	a5,21
    30d0:	00088e13          	mv	t3,a7
    30d4:	00d7f663          	bgeu	a5,a3,30e0 <game_assets_init+0xcc>
    30d8:	01000e13          	li	t3,16
    30dc:	04000893          	li	a7,64
    30e0:	0000d7b7          	lui	a5,0xd
    30e4:	ffb78793          	addi	a5,a5,-5 # cffb <game+0x57db>
    30e8:	02f12c23          	sw	a5,56(sp)
    30ec:	0600006f          	j	314c <game_assets_init+0x138>
    30f0:	01400793          	li	a5,20
    30f4:	02f68e63          	beq	a3,a5,3130 <game_assets_init+0x11c>
    30f8:	00100793          	li	a5,1
    30fc:	04f68263          	beq	a3,a5,3140 <game_assets_init+0x12c>
    3100:	00600793          	li	a5,6
    3104:	16f68263          	beq	a3,a5,3268 <game_assets_init+0x254>
    3108:	01012783          	lw	a5,16(sp)
    310c:	ff878293          	addi	t0,a5,-8
    3110:	00900793          	li	a5,9
    3114:	1657f263          	bgeu	a5,t0,3278 <game_assets_init+0x264>
    3118:	01500793          	li	a5,21
    311c:	01000893          	li	a7,16
    3120:	faf696e3          	bne	a3,a5,30cc <game_assets_init+0xb8>
    3124:	2d000e13          	li	t3,720
    3128:	00400893          	li	a7,4
    312c:	0200006f          	j	314c <game_assets_init+0x138>
    3130:	00b00293          	li	t0,11
    3134:	02000e13          	li	t3,32
    3138:	02000893          	li	a7,32
    313c:	0100006f          	j	314c <game_assets_init+0x138>
    3140:	ff800293          	li	t0,-8
    3144:	04000e13          	li	t3,64
    3148:	04000893          	li	a7,64
    314c:	02e8d8b3          	divu	a7,a7,a4
    3150:	02012303          	lw	t1,32(sp)
    3154:	00050e93          	mv	t4,a0
    3158:	00d12823          	sw	a3,16(sp)
    315c:	02ee5e33          	divu	t3,t3,a4
    3160:	00189393          	slli	t2,a7,0x1
    3164:	00f38393          	addi	t2,t2,15 # 800f <game+0x7ef>
    3168:	ff03f393          	andi	t2,t2,-16
    316c:	027e07b3          	mul	a5,t3,t2
    3170:	07f78793          	addi	a5,a5,127
    3174:	f807f793          	andi	a5,a5,-128
    3178:	00a78533          	add	a0,a5,a0
    317c:	3ea36663          	bltu	t1,a0,3568 <game_assets_init+0x554>
    3180:	01d60333          	add	t1,a2,t4
    3184:	00f304b3          	add	s1,t1,a5
    3188:	00c33933          	sltu	s2,t1,a2
    318c:	0064bfb3          	sltu	t6,s1,t1
    3190:	012f8fb3          	add	t6,t6,s2
    3194:	3c0f9a63          	bnez	t6,3568 <game_assets_init+0x554>
    3198:	10000fb7          	lui	t6,0x10000
    319c:	3c9fe663          	bltu	t6,s1,3568 <game_assets_init+0x554>
    31a0:	0065a023          	sw	t1,0(a1) # 1000 <_start>
    31a4:	81f00313          	li	t1,-2017
    31a8:	00659623          	sh	t1,12(a1)
    31ac:	00100313          	li	t1,1
    31b0:	00658723          	sb	t1,14(a1)
    31b4:	0065a823          	sw	t1,16(a1)
    31b8:	01412303          	lw	t1,20(sp)
    31bc:	fff00f93          	li	t6,-1
    31c0:	0075a223          	sw	t2,4(a1)
    31c4:	01d30333          	add	t1,t1,t4
    31c8:	00612623          	sw	t1,12(sp)
    31cc:	01159423          	sh	a7,8(a1)
    31d0:	01c59523          	sh	t3,10(a1)
    31d4:	01f587a3          	sb	t6,15(a1)
    31d8:	0005aa23          	sw	zero,20(a1)
    31dc:	0005ac23          	sw	zero,24(a1)
    31e0:	0005ae23          	sw	zero,28(a1)
    31e4:	00000313          	li	t1,0
    31e8:	08f31e63          	bne	t1,a5,3284 <game_assets_init+0x270>
    31ec:	02c12303          	lw	t1,44(sp)
    31f0:	00129793          	slli	a5,t0,0x1
    31f4:	00000b13          	li	s6,0
    31f8:	00f307b3          	add	a5,t1,a5
    31fc:	02f12223          	sw	a5,36(sp)
    3200:	00900313          	li	t1,9
    3204:	fea68793          	addi	a5,a3,-22
    3208:	026787b3          	mul	a5,a5,t1
    320c:	03012303          	lw	t1,48(sp)
    3210:	000a0f93          	mv	t6,s4
    3214:	00000c13          	li	s8,0
    3218:	00f307b3          	add	a5,t1,a5
    321c:	02f12423          	sw	a5,40(sp)
    3220:	2fcc0463          	beq	s8,t3,3508 <game_assets_init+0x4f4>
    3224:	002fdb93          	srli	s7,t6,0x2
    3228:	00300793          	li	a5,3
    322c:	02fb87b3          	mul	a5,s7,a5
    3230:	00e00313          	li	t1,14
    3234:	01000493          	li	s1,16
    3238:	414484b3          	sub	s1,s1,s4
    323c:	00000a93          	li	s5,0
    3240:	01500c93          	li	s9,21
    3244:	00600913          	li	s2,6
    3248:	40f307b3          	sub	a5,t1,a5
    324c:	00f12e23          	sw	a5,28(sp)
    3250:	001fd793          	srli	a5,t6,0x1
    3254:	00f12c23          	sw	a5,24(sp)
    3258:	00c12783          	lw	a5,12(sp)
    325c:	000a0313          	mv	t1,s4
    3260:	016789b3          	add	s3,a5,s6
    3264:	0d00006f          	j	3334 <game_assets_init+0x320>
    3268:	ffd00293          	li	t0,-3
    326c:	01800e13          	li	t3,24
    3270:	00800893          	li	a7,8
    3274:	ed9ff06f          	j	314c <game_assets_init+0x138>
    3278:	01400e13          	li	t3,20
    327c:	00c00893          	li	a7,12
    3280:	ecdff06f          	j	314c <game_assets_init+0x138>
    3284:	00c12e83          	lw	t4,12(sp)
    3288:	006e8eb3          	add	t4,t4,t1
    328c:	000e8023          	sb	zero,0(t4)
    3290:	00130313          	addi	t1,t1,1
    3294:	f55ff06f          	j	31e8 <game_assets_init+0x1d4>
    3298:	0adcf863          	bgeu	s9,a3,3348 <game_assets_init+0x334>
    329c:	02f00e93          	li	t4,47
    32a0:	00080793          	mv	a5,a6
    32a4:	066eea63          	bltu	t4,t1,3318 <game_assets_init+0x304>
    32a8:	032357b3          	divu	a5,t1,s2
    32ac:	02812e83          	lw	t4,40(sp)
    32b0:	00fe87b3          	add	a5,t4,a5
    32b4:	0007ce83          	lbu	t4,0(a5)
    32b8:	00080793          	mv	a5,a6
    32bc:	040e8e63          	beqz	t4,3318 <game_assets_init+0x304>
    32c0:	00d00d13          	li	s10,13
    32c4:	05fd6a63          	bltu	s10,t6,3318 <game_assets_init+0x304>
    32c8:	03237d33          	remu	s10,t1,s2
    32cc:	00500d93          	li	s11,5
    32d0:	05bd0463          	beq	s10,s11,3318 <game_assets_init+0x304>
    32d4:	00700793          	li	a5,7
    32d8:	fbfe8e93          	addi	t4,t4,-65
    32dc:	02fe8eb3          	mul	t4,t4,a5
    32e0:	03c12783          	lw	a5,60(sp)
    32e4:	01d78eb3          	add	t4,a5,t4
    32e8:	01812783          	lw	a5,24(sp)
    32ec:	00fe8eb3          	add	t4,t4,a5
    32f0:	000ece83          	lbu	t4,0(t4)
    32f4:	01000793          	li	a5,16
    32f8:	01a7d7b3          	srl	a5,a5,s10
    32fc:	00fefeb3          	and	t4,t4,a5
    3300:	00080793          	mv	a5,a6
    3304:	000e8a63          	beqz	t4,3318 <game_assets_init+0x304>
    3308:	01600e93          	li	t4,22
    330c:	d20f0793          	addi	a5,t5,-736
    3310:	01d69463          	bne	a3,t4,3318 <game_assets_init+0x304>
    3314:	7e000793          	li	a5,2016
    3318:	00f98023          	sb	a5,0(s3)
    331c:	0087d793          	srli	a5,a5,0x8
    3320:	00f980a3          	sb	a5,1(s3)
    3324:	001a8a93          	addi	s5,s5,1
    3328:	00298993          	addi	s3,s3,2
    332c:	00e30333          	add	t1,t1,a4
    3330:	40e484b3          	sub	s1,s1,a4
    3334:	f71a92e3          	bne	s5,a7,3298 <game_assets_init+0x284>
    3338:	001c0c13          	addi	s8,s8,1
    333c:	00ef8fb3          	add	t6,t6,a4
    3340:	007b0b33          	add	s6,s6,t2
    3344:	eddff06f          	j	3220 <game_assets_init+0x20c>
    3348:	03412783          	lw	a5,52(sp)
    334c:	fd9686e3          	beq	a3,s9,3318 <game_assets_init+0x304>
    3350:	00900793          	li	a5,9
    3354:	0257e863          	bltu	a5,t0,3384 <game_assets_init+0x370>
    3358:	02412783          	lw	a5,36(sp)
    335c:	01c12d03          	lw	s10,28(sp)
    3360:	0007de83          	lhu	t4,0(a5)
    3364:	00235793          	srli	a5,t1,0x2
    3368:	40fd07b3          	sub	a5,s10,a5
    336c:	40fedeb3          	sra	t4,t4,a5
    3370:	001efe93          	andi	t4,t4,1
    3374:	00080793          	mv	a5,a6
    3378:	fa0e80e3          	beqz	t4,3318 <game_assets_init+0x304>
    337c:	03812783          	lw	a5,56(sp)
    3380:	f99ff06f          	j	3318 <game_assets_init+0x304>
    3384:	0f268063          	beq	a3,s2,3464 <game_assets_init+0x450>
    3388:	04d96263          	bltu	s2,a3,33cc <game_assets_init+0x3b8>
    338c:	0e068a63          	beqz	a3,3480 <game_assets_init+0x46c>
    3390:	00100793          	li	a5,1
    3394:	12f68463          	beq	a3,a5,34bc <game_assets_init+0x4a8>
    3398:	ff830e93          	addi	t4,t1,-8
    339c:	ff8f8793          	addi	a5,t6,-8 # ffffff8 <__freertos_irq_stack_top+0xffe5788>
    33a0:	02f787b3          	mul	a5,a5,a5
    33a4:	03100d13          	li	s10,49
    33a8:	03de8eb3          	mul	t4,t4,t4
    33ac:	00fe8eb3          	add	t4,t4,a5
    33b0:	00080793          	mv	a5,a6
    33b4:	f7dd42e3          	blt	s10,t4,3318 <game_assets_init+0x304>
    33b8:	00800d13          	li	s10,8
    33bc:	ffff0793          	addi	a5,t5,-1
    33c0:	f5dd5ce3          	bge	s10,t4,3318 <game_assets_init+0x304>
    33c4:	ffc45783          	lhu	a5,-4(s0)
    33c8:	f51ff06f          	j	3318 <game_assets_init+0x304>
    33cc:	01300793          	li	a5,19
    33d0:	04f68a63          	beq	a3,a5,3424 <game_assets_init+0x410>
    33d4:	01400793          	li	a5,20
    33d8:	06f68463          	beq	a3,a5,3440 <game_assets_init+0x42c>
    33dc:	ff830e93          	addi	t4,t1,-8
    33e0:	ff8f8793          	addi	a5,t6,-8
    33e4:	02f78db3          	mul	s11,a5,a5
    33e8:	03de8d33          	mul	s10,t4,t4
    33ec:	01bd0d33          	add	s10,s10,s11
    33f0:	00700d93          	li	s11,7
    33f4:	11b69063          	bne	a3,s11,34f4 <game_assets_init+0x4e0>
    33f8:	41fedd13          	srai	s10,t4,0x1f
    33fc:	01dd4eb3          	xor	t4,s10,t4
    3400:	41ae8eb3          	sub	t4,t4,s10
    3404:	41f7dd13          	srai	s10,a5,0x1f
    3408:	00fd47b3          	xor	a5,s10,a5
    340c:	41a787b3          	sub	a5,a5,s10
    3410:	00fe8eb3          	add	t4,t4,a5
    3414:	00080793          	mv	a5,a6
    3418:	f1d6c0e3          	blt	a3,t4,3318 <game_assets_init+0x304>
    341c:	67f00793          	li	a5,1663
    3420:	ef9ff06f          	j	3318 <game_assets_init+0x304>
    3424:	ff430e93          	addi	t4,t1,-12
    3428:	00700d13          	li	s10,7
    342c:	00080793          	mv	a5,a6
    3430:	efdd74e3          	bgeu	s10,t4,3318 <game_assets_init+0x304>
    3434:	000107b7          	lui	a5,0x10
    3438:	fc078793          	addi	a5,a5,-64 # ffc0 <game+0x87a0>
    343c:	eddff06f          	j	3318 <game_assets_init+0x304>
    3440:	00235e93          	srli	t4,t1,0x2
    3444:	800f0793          	addi	a5,t5,-2048
    3448:	eddb88e3          	beq	s7,t4,3318 <game_assets_init+0x304>
    344c:	01db8eb3          	add	t4,s7,t4
    3450:	00700d13          	li	s10,7
    3454:	00080793          	mv	a5,a6
    3458:	edae90e3          	bne	t4,s10,3318 <game_assets_init+0x304>
    345c:	800f0793          	addi	a5,t5,-2048
    3460:	eb9ff06f          	j	3318 <game_assets_init+0x304>
    3464:	ffe30e93          	addi	t4,t1,-2
    3468:	00300d13          	li	s10,3
    346c:	00080793          	mv	a5,a6
    3470:	ebdd64e3          	bltu	s10,t4,3318 <game_assets_init+0x304>
    3474:	000087b7          	lui	a5,0x8
    3478:	fff78793          	addi	a5,a5,-1 # 7fff <game+0x7df>
    347c:	e9dff06f          	j	3318 <game_assets_init+0x304>
    3480:	ff030d13          	addi	s10,t1,-16
    3484:	000d5463          	bgez	s10,348c <game_assets_init+0x478>
    3488:	00048d13          	mv	s10,s1
    348c:	ffcf8e93          	addi	t4,t6,-4
    3490:	01800d93          	li	s11,24
    3494:	00080793          	mv	a5,a6
    3498:	e9dde0e3          	bltu	s11,t4,3318 <game_assets_init+0x304>
    349c:	001ede93          	srli	t4,t4,0x1
    34a0:	001e8e93          	addi	t4,t4,1
    34a4:	e7aeeae3          	bltu	t4,s10,3318 <game_assets_init+0x304>
    34a8:	00200e93          	li	t4,2
    34ac:	67f00793          	li	a5,1663
    34b0:	e7aec4e3          	blt	t4,s10,3318 <game_assets_init+0x304>
    34b4:	ffff0793          	addi	a5,t5,-1
    34b8:	e61ff06f          	j	3318 <game_assets_init+0x304>
    34bc:	fe030e93          	addi	t4,t1,-32
    34c0:	fe0f8793          	addi	a5,t6,-32
    34c4:	02f787b3          	mul	a5,a5,a5
    34c8:	2a300d13          	li	s10,675
    34cc:	03de8eb3          	mul	t4,t4,t4
    34d0:	00fe8eb3          	add	t4,t4,a5
    34d4:	00080793          	mv	a5,a6
    34d8:	e5dd40e3          	blt	s10,t4,3318 <game_assets_init+0x304>
    34dc:	000087b7          	lui	a5,0x8
    34e0:	0ff00d13          	li	s10,255
    34e4:	81f78793          	addi	a5,a5,-2017 # 781f <slots+0xf>
    34e8:	e3dd48e3          	blt	s10,t4,3318 <game_assets_init+0x304>
    34ec:	d00f0793          	addi	a5,t5,-768
    34f0:	e29ff06f          	j	3318 <game_assets_init+0x304>
    34f4:	03000e93          	li	t4,48
    34f8:	00080793          	mv	a5,a6
    34fc:	e1aecee3          	blt	t4,s10,3318 <game_assets_init+0x304>
    3500:	fe0f0793          	addi	a5,t5,-32
    3504:	e15ff06f          	j	3318 <game_assets_init+0x304>
    3508:	00168693          	addi	a3,a3,1
    350c:	01a00793          	li	a5,26
    3510:	00240413          	addi	s0,s0,2
    3514:	02058593          	addi	a1,a1,32
    3518:	00f68c63          	beq	a3,a5,3530 <game_assets_init+0x51c>
    351c:	01300793          	li	a5,19
    3520:	bcf698e3          	bne	a3,a5,30f0 <game_assets_init+0xdc>
    3524:	00a00293          	li	t0,10
    3528:	c0dff06f          	j	3134 <game_assets_init+0x120>
    352c:	ffe00513          	li	a0,-2
    3530:	06c12403          	lw	s0,108(sp)
    3534:	06812483          	lw	s1,104(sp)
    3538:	06412903          	lw	s2,100(sp)
    353c:	06012983          	lw	s3,96(sp)
    3540:	05c12a03          	lw	s4,92(sp)
    3544:	05812a83          	lw	s5,88(sp)
    3548:	05412b03          	lw	s6,84(sp)
    354c:	05012b83          	lw	s7,80(sp)
    3550:	04c12c03          	lw	s8,76(sp)
    3554:	04812c83          	lw	s9,72(sp)
    3558:	04412d03          	lw	s10,68(sp)
    355c:	04012d83          	lw	s11,64(sp)
    3560:	07010113          	addi	sp,sp,112
    3564:	00008067          	ret
    3568:	ffc00513          	li	a0,-4
    356c:	fc5ff06f          	j	3530 <game_assets_init+0x51c>

00003570 <game_export>:
    3570:	50050863          	beqz	a0,3a80 <game_export+0x510>
    3574:	fa010113          	addi	sp,sp,-96
    3578:	05212823          	sw	s2,80(sp)
    357c:	05612023          	sw	s6,64(sp)
    3580:	04112e23          	sw	ra,92(sp)
    3584:	04812c23          	sw	s0,88(sp)
    3588:	04912a23          	sw	s1,84(sp)
    358c:	05312623          	sw	s3,76(sp)
    3590:	05412423          	sw	s4,72(sp)
    3594:	05512223          	sw	s5,68(sp)
    3598:	03712e23          	sw	s7,60(sp)
    359c:	03812c23          	sw	s8,56(sp)
    35a0:	03912a23          	sw	s9,52(sp)
    35a4:	03a12823          	sw	s10,48(sp)
    35a8:	03b12623          	sw	s11,44(sp)
    35ac:	00050913          	mv	s2,a0
    35b0:	00058b13          	mv	s6,a1
    35b4:	ffe00513          	li	a0,-2
    35b8:	30058063          	beqz	a1,38b8 <game_export+0x348>
    35bc:	00060493          	mv	s1,a2
    35c0:	2e060c63          	beqz	a2,38b8 <game_export+0x348>
    35c4:	00100793          	li	a5,1
    35c8:	00070413          	mv	s0,a4
    35cc:	00f70663          	beq	a4,a5,35d8 <game_export+0x68>
    35d0:	00400793          	li	a5,4
    35d4:	2ef71263          	bne	a4,a5,38b8 <game_export+0x348>
    35d8:	000127b7          	lui	a5,0x12
    35dc:	00f907b3          	add	a5,s2,a5
    35e0:	0347da83          	lhu	s5,52(a5) # 12034 <game+0xa814>
    35e4:	ffc00513          	li	a0,-4
    35e8:	020a8713          	addi	a4,s5,32
    35ec:	2ce6e663          	bltu	a3,a4,38b8 <game_export+0x348>
    35f0:	03c7da03          	lhu	s4,60(a5)
    35f4:	00000993          	li	s3,0
    35f8:	020a0e63          	beqz	s4,3634 <game_export+0xc4>
    35fc:	1c000793          	li	a5,448
    3600:	0287c7b3          	div	a5,a5,s0
    3604:	0004a423          	sw	zero,8(s1)
    3608:	00100993          	li	s3,1
    360c:	00f49023          	sh	a5,0(s1)
    3610:	04000793          	li	a5,64
    3614:	0287c7b3          	div	a5,a5,s0
    3618:	00f49123          	sh	a5,2(s1)
    361c:	00ff07b7          	lui	a5,0xff0
    3620:	00178793          	addi	a5,a5,1 # ff0001 <__freertos_irq_stack_top+0xfd5791>
    3624:	00f4a223          	sw	a5,4(s1)
    3628:	ff0007b7          	lui	a5,0xff000
    362c:	00178793          	addi	a5,a5,1 # ff000001 <__freertos_irq_stack_top+0xfefe5791>
    3630:	00f4a623          	sw	a5,12(s1)
    3634:	00010737          	lui	a4,0x10
    3638:	00e90c33          	add	s8,s2,a4
    363c:	001a9a93          	slli	s5,s5,0x1
    3640:	015c0ab3          	add	s5,s8,s5
    3644:	0ff00d93          	li	s11,255
    3648:	2b8a9663          	bne	s5,s8,38f4 <game_export+0x384>
    364c:	000127b7          	lui	a5,0x12
    3650:	00f907b3          	add	a5,s2,a5
    3654:	0437cb83          	lbu	s7,67(a5) # 12043 <game+0xa823>
    3658:	060b9a63          	bnez	s7,36cc <game_export+0x15c>
    365c:	0387d703          	lhu	a4,56(a5)
    3660:	00070863          	beqz	a4,3670 <game_export+0x100>
    3664:	00c7a783          	lw	a5,12(a5)
    3668:	0047f793          	andi	a5,a5,4
    366c:	06079063          	bnez	a5,36cc <game_export+0x15c>
    3670:	ff000b13          	li	s6,-16
    3674:	028b4b33          	div	s6,s6,s0
    3678:	00012c37          	lui	s8,0x12
    367c:	01890c33          	add	s8,s2,s8
    3680:	02cc2503          	lw	a0,44(s8) # 1202c <game+0xa80c>
    3684:	00040593          	mv	a1,s0
    3688:	00499a93          	slli	s5,s3,0x4
    368c:	965ff0ef          	jal	ra,2ff0 <pixel>
    3690:	00040593          	mv	a1,s0
    3694:	01548ab3          	add	s5,s1,s5
    3698:	01650cb3          	add	s9,a0,s6
    369c:	030c2503          	lw	a0,48(s8)
    36a0:	951ff0ef          	jal	ra,2ff0 <pixel>
    36a4:	00ff07b7          	lui	a5,0xff0
    36a8:	00faa223          	sw	a5,4(s5)
    36ac:	ff0007b7          	lui	a5,0xff000
    36b0:	00ab0b33          	add	s6,s6,a0
    36b4:	00278793          	addi	a5,a5,2 # ff000002 <__freertos_irq_stack_top+0xfefe5792>
    36b8:	013aa423          	sw	s3,8(s5)
    36bc:	019a9023          	sh	s9,0(s5)
    36c0:	016a9123          	sh	s6,2(s5)
    36c4:	00faa623          	sw	a5,12(s5)
    36c8:	00198993          	addi	s3,s3,1
    36cc:	3c000713          	li	a4,960
    36d0:	02874733          	div	a4,a4,s0
    36d4:	00499793          	slli	a5,s3,0x4
    36d8:	00f487b3          	add	a5,s1,a5
    36dc:	ff000637          	lui	a2,0xff000
    36e0:	00079123          	sh	zero,2(a5)
    36e4:	0137a423          	sw	s3,8(a5)
    36e8:	00000693          	li	a3,0
    36ec:	00198813          	addi	a6,s3,1
    36f0:	01800893          	li	a7,24
    36f4:	02800313          	li	t1,40
    36f8:	00700e13          	li	t3,7
    36fc:	fff00e93          	li	t4,-1
    3700:	01060593          	addi	a1,a2,16 # ff000010 <__freertos_irq_stack_top+0xfefe57a0>
    3704:	00e79023          	sh	a4,0(a5)
    3708:	00ff0737          	lui	a4,0xff0
    370c:	01570713          	addi	a4,a4,21 # ff0015 <__freertos_irq_stack_top+0xfd57a5>
    3710:	00e7a223          	sw	a4,4(a5)
    3714:	00360713          	addi	a4,a2,3
    3718:	00e7a623          	sw	a4,12(a5)
    371c:	00012737          	lui	a4,0x12
    3720:	00e90733          	add	a4,s2,a4
    3724:	04074703          	lbu	a4,64(a4) # 12040 <game+0xa820>
    3728:	00d80533          	add	a0,a6,a3
    372c:	01078793          	addi	a5,a5,16
    3730:	28e6ea63          	bltu	a3,a4,39c4 <game_export+0x454>
    3734:	00170713          	addi	a4,a4,1
    3738:	000127b7          	lui	a5,0x12
    373c:	00f907b3          	add	a5,s2,a5
    3740:	01370733          	add	a4,a4,s3
    3744:	0417c803          	lbu	a6,65(a5) # 12041 <game+0xa821>
    3748:	ff0005b7          	lui	a1,0xff000
    374c:	00471793          	slli	a5,a4,0x4
    3750:	00f487b3          	add	a5,s1,a5
    3754:	00000693          	li	a3,0
    3758:	01800893          	li	a7,24
    375c:	05000313          	li	t1,80
    3760:	00800e13          	li	t3,8
    3764:	fff00e93          	li	t4,-1
    3768:	02058593          	addi	a1,a1,32 # ff000020 <__freertos_irq_stack_top+0xfefe57b0>
    376c:	00e68533          	add	a0,a3,a4
    3770:	2906e663          	bltu	a3,a6,39fc <game_export+0x48c>
    3774:	000127b7          	lui	a5,0x12
    3778:	00f907b3          	add	a5,s2,a5
    377c:	00e80833          	add	a6,a6,a4
    3780:	0147a703          	lw	a4,20(a5) # 12014 <game+0xa7f4>
    3784:	0187a783          	lw	a5,24(a5)
    3788:	000f4eb7          	lui	t4,0xf4
    378c:	ff000f37          	lui	t5,0xff000
    3790:	01412e23          	sw	s4,28(sp)
    3794:	00e12a23          	sw	a4,20(sp)
    3798:	00f12c23          	sw	a5,24(sp)
    379c:	01410e13          	addi	t3,sp,20
    37a0:	00080313          	mv	t1,a6
    37a4:	00000513          	li	a0,0
    37a8:	240e8e93          	addi	t4,t4,576 # f4240 <__freertos_irq_stack_top+0xd99d0>
    37ac:	00600f93          	li	t6,6
    37b0:	02800993          	li	s3,40
    37b4:	000183b7          	lui	t2,0x18
    37b8:	fff00a13          	li	s4,-1
    37bc:	030f0f13          	addi	t5,t5,48 # ff000030 <__freertos_irq_stack_top+0xfefe57c0>
    37c0:	00a00a93          	li	s5,10
    37c4:	00300293          	li	t0,3
    37c8:	03350733          	mul	a4,a0,s3
    37cc:	000e2883          	lw	a7,0(t3)
    37d0:	00431793          	slli	a5,t1,0x4
    37d4:	00f487b3          	add	a5,s1,a5
    37d8:	00000693          	li	a3,0
    37dc:	6a038b13          	addi	s6,t2,1696 # 186a0 <game+0x10e80>
    37e0:	08870713          	addi	a4,a4,136
    37e4:	02875733          	divu	a4,a4,s0
    37e8:	03d8f8b3          	remu	a7,a7,t4
    37ec:	01071713          	slli	a4,a4,0x10
    37f0:	41075713          	srai	a4,a4,0x10
    37f4:	03f50633          	mul	a2,a0,t6
    37f8:	01e60633          	add	a2,a2,t5
    37fc:	00469593          	slli	a1,a3,0x4
    3800:	3e858593          	addi	a1,a1,1000
    3804:	0285d5b3          	divu	a1,a1,s0
    3808:	00e79123          	sh	a4,2(a5)
    380c:	01478323          	sb	s4,6(a5)
    3810:	000783a3          	sb	zero,7(a5)
    3814:	01078793          	addi	a5,a5,16
    3818:	feb79823          	sh	a1,-16(a5)
    381c:	0368d5b3          	divu	a1,a7,s6
    3820:	00958593          	addi	a1,a1,9
    3824:	feb79a23          	sh	a1,-12(a5)
    3828:	00d305b3          	add	a1,t1,a3
    382c:	feb7ac23          	sw	a1,-8(a5)
    3830:	00d605b3          	add	a1,a2,a3
    3834:	feb7ae23          	sw	a1,-4(a5)
    3838:	00168693          	addi	a3,a3,1
    383c:	0368f8b3          	remu	a7,a7,s6
    3840:	035b5b33          	divu	s6,s6,s5
    3844:	fbf69ce3          	bne	a3,t6,37fc <game_export+0x28c>
    3848:	00150513          	addi	a0,a0,1
    384c:	00630313          	addi	t1,t1,6
    3850:	004e0e13          	addi	t3,t3,4
    3854:	f6551ae3          	bne	a0,t0,37c8 <game_export+0x258>
    3858:	000127b7          	lui	a5,0x12
    385c:	00f90933          	add	s2,s2,a5
    3860:	04294783          	lbu	a5,66(s2)
    3864:	01280513          	addi	a0,a6,18 # ffffa012 <__freertos_irq_stack_top+0xfffdf7a2>
    3868:	1c079863          	bnez	a5,3a38 <game_export+0x4c8>
    386c:	00100793          	li	a5,1
    3870:	01400693          	li	a3,20
    3874:	1cfb8463          	beq	s7,a5,3a3c <game_export+0x4cc>
    3878:	00451793          	slli	a5,a0,0x4
    387c:	00f484b3          	add	s1,s1,a5
    3880:	3e800793          	li	a5,1000
    3884:	00a4a423          	sw	a0,8(s1)
    3888:	00150513          	addi	a0,a0,1
    388c:	0287d7b3          	divu	a5,a5,s0
    3890:	00f49023          	sh	a5,0(s1)
    3894:	14000793          	li	a5,320
    3898:	0287d7b3          	divu	a5,a5,s0
    389c:	00f49123          	sh	a5,2(s1)
    38a0:	00ff07b7          	lui	a5,0xff0
    38a4:	01678793          	addi	a5,a5,22 # ff0016 <__freertos_irq_stack_top+0xfd57a6>
    38a8:	00f4a223          	sw	a5,4(s1)
    38ac:	ff0007b7          	lui	a5,0xff000
    38b0:	06178793          	addi	a5,a5,97 # ff000061 <__freertos_irq_stack_top+0xfefe57f1>
    38b4:	00f4a623          	sw	a5,12(s1)
    38b8:	05c12083          	lw	ra,92(sp)
    38bc:	05812403          	lw	s0,88(sp)
    38c0:	05412483          	lw	s1,84(sp)
    38c4:	05012903          	lw	s2,80(sp)
    38c8:	04c12983          	lw	s3,76(sp)
    38cc:	04812a03          	lw	s4,72(sp)
    38d0:	04412a83          	lw	s5,68(sp)
    38d4:	04012b03          	lw	s6,64(sp)
    38d8:	03c12b83          	lw	s7,60(sp)
    38dc:	03812c03          	lw	s8,56(sp)
    38e0:	03412c83          	lw	s9,52(sp)
    38e4:	03012d03          	lw	s10,48(sp)
    38e8:	02c12d83          	lw	s11,44(sp)
    38ec:	06010113          	addi	sp,sp,96
    38f0:	00008067          	ret
    38f4:	000c5b83          	lhu	s7,0(s8)
    38f8:	00100713          	li	a4,1
    38fc:	00600c93          	li	s9,6
    3900:	005b9693          	slli	a3,s7,0x5
    3904:	00d907b3          	add	a5,s2,a3
    3908:	01a7c583          	lbu	a1,26(a5)
    390c:	00e58663          	beq	a1,a4,3918 <game_export+0x3a8>
    3910:	01b7c603          	lbu	a2,27(a5)
    3914:	00260c93          	addi	s9,a2,2
    3918:	00d90d33          	add	s10,s2,a3
    391c:	000d2503          	lw	a0,0(s10)
    3920:	00040593          	mv	a1,s0
    3924:	eccff0ef          	jal	ra,2ff0 <pixel>
    3928:	005c9793          	slli	a5,s9,0x5
    392c:	00fb07b3          	add	a5,s6,a5
    3930:	0087d583          	lhu	a1,8(a5)
    3934:	0015d893          	srli	a7,a1,0x1
    3938:	411508b3          	sub	a7,a0,a7
    393c:	011585b3          	add	a1,a1,a7
    3940:	01112623          	sw	a7,12(sp)
    3944:	06b05c63          	blez	a1,39bc <game_export+0x44c>
    3948:	00a7d783          	lhu	a5,10(a5)
    394c:	004d2503          	lw	a0,4(s10)
    3950:	00040593          	mv	a1,s0
    3954:	00f12423          	sw	a5,8(sp)
    3958:	e98ff0ef          	jal	ra,2ff0 <pixel>
    395c:	00812783          	lw	a5,8(sp)
    3960:	0017d593          	srli	a1,a5,0x1
    3964:	40b50533          	sub	a0,a0,a1
    3968:	00a787b3          	add	a5,a5,a0
    396c:	04f05863          	blez	a5,39bc <game_export+0x44c>
    3970:	3c000793          	li	a5,960
    3974:	0287c7b3          	div	a5,a5,s0
    3978:	00c12883          	lw	a7,12(sp)
    397c:	04f8d063          	bge	a7,a5,39bc <game_export+0x44c>
    3980:	2d000793          	li	a5,720
    3984:	0287c7b3          	div	a5,a5,s0
    3988:	02f55a63          	bge	a0,a5,39bc <game_export+0x44c>
    398c:	010d2683          	lw	a3,16(s10)
    3990:	00499793          	slli	a5,s3,0x4
    3994:	00f487b3          	add	a5,s1,a5
    3998:	00b69693          	slli	a3,a3,0xb
    399c:	0176e6b3          	or	a3,a3,s7
    39a0:	0137a423          	sw	s3,8(a5)
    39a4:	01179023          	sh	a7,0(a5)
    39a8:	00a79123          	sh	a0,2(a5)
    39ac:	01979223          	sh	s9,4(a5)
    39b0:	01b79323          	sh	s11,6(a5)
    39b4:	00d7a623          	sw	a3,12(a5)
    39b8:	00198993          	addi	s3,s3,1
    39bc:	002c0c13          	addi	s8,s8,2
    39c0:	c89ff06f          	j	3648 <game_export+0xd8>
    39c4:	03168633          	mul	a2,a3,a7
    39c8:	01c79223          	sh	t3,4(a5)
    39cc:	01d78323          	sb	t4,6(a5)
    39d0:	000783a3          	sb	zero,7(a5)
    39d4:	00a7a423          	sw	a0,8(a5)
    39d8:	3e860613          	addi	a2,a2,1000
    39dc:	02865633          	divu	a2,a2,s0
    39e0:	00c79023          	sh	a2,0(a5)
    39e4:	02835633          	divu	a2,t1,s0
    39e8:	00c79123          	sh	a2,2(a5)
    39ec:	00b68633          	add	a2,a3,a1
    39f0:	00c7a623          	sw	a2,12(a5)
    39f4:	00168693          	addi	a3,a3,1
    39f8:	d31ff06f          	j	3728 <game_export+0x1b8>
    39fc:	03168633          	mul	a2,a3,a7
    3a00:	01c79223          	sh	t3,4(a5)
    3a04:	01d78323          	sb	t4,6(a5)
    3a08:	000783a3          	sb	zero,7(a5)
    3a0c:	00a7a423          	sw	a0,8(a5)
    3a10:	01078793          	addi	a5,a5,16
    3a14:	3e860613          	addi	a2,a2,1000
    3a18:	02865633          	divu	a2,a2,s0
    3a1c:	fec79823          	sh	a2,-16(a5)
    3a20:	02835633          	divu	a2,t1,s0
    3a24:	fec79923          	sh	a2,-14(a5)
    3a28:	00b68633          	add	a2,a3,a1
    3a2c:	fec7ae23          	sw	a2,-4(a5)
    3a30:	00168693          	addi	a3,a3,1
    3a34:	d39ff06f          	j	376c <game_export+0x1fc>
    3a38:	01300693          	li	a3,19
    3a3c:	44c00713          	li	a4,1100
    3a40:	02875733          	divu	a4,a4,s0
    3a44:	00451793          	slli	a5,a0,0x4
    3a48:	00f487b3          	add	a5,s1,a5
    3a4c:	00a7a423          	sw	a0,8(a5)
    3a50:	00d79223          	sh	a3,4(a5)
    3a54:	01380513          	addi	a0,a6,19
    3a58:	00e79023          	sh	a4,0(a5)
    3a5c:	02800713          	li	a4,40
    3a60:	02875733          	divu	a4,a4,s0
    3a64:	00e79123          	sh	a4,2(a5)
    3a68:	0ff00713          	li	a4,255
    3a6c:	00e79323          	sh	a4,6(a5)
    3a70:	ff000737          	lui	a4,0xff000
    3a74:	06070713          	addi	a4,a4,96 # ff000060 <__freertos_irq_stack_top+0xfefe57f0>
    3a78:	00e7a623          	sw	a4,12(a5)
    3a7c:	dfdff06f          	j	3878 <game_export+0x308>
    3a80:	ffe00513          	li	a0,-2
    3a84:	00008067          	ret

00003a88 <game_visual_init>:
    3a88:	00b52023          	sw	a1,0(a0)
    3a8c:	00c52223          	sw	a2,4(a0)
    3a90:	00052423          	sw	zero,8(a0)
    3a94:	00008067          	ret

00003a98 <game_visual_capture>:
    3a98:	00452703          	lw	a4,4(a0)
    3a9c:	00052783          	lw	a5,0(a0)
    3aa0:	00e52023          	sw	a4,0(a0)
    3aa4:	00012737          	lui	a4,0x12
    3aa8:	00e58733          	add	a4,a1,a4
    3aac:	00872683          	lw	a3,8(a4) # 12008 <game+0xa7e8>
    3ab0:	00c72703          	lw	a4,12(a4)
    3ab4:	00f52223          	sw	a5,4(a0)
    3ab8:	00d7a023          	sw	a3,0(a5)
    3abc:	00e7a223          	sw	a4,4(a5)
    3ac0:	00000693          	li	a3,0
    3ac4:	00878793          	addi	a5,a5,8
    3ac8:	0005a703          	lw	a4,0(a1)
    3acc:	01c5c803          	lbu	a6,28(a1)
    3ad0:	00000613          	li	a2,0
    3ad4:	00e7a023          	sw	a4,0(a5)
    3ad8:	0045a703          	lw	a4,4(a1)
    3adc:	00e7a223          	sw	a4,4(a5)
    3ae0:	0085a703          	lw	a4,8(a1)
    3ae4:	00e7a423          	sw	a4,8(a5)
    3ae8:	00c5a703          	lw	a4,12(a1)
    3aec:	00e7a623          	sw	a4,12(a5)
    3af0:	0105a703          	lw	a4,16(a1)
    3af4:	00b71713          	slli	a4,a4,0xb
    3af8:	00d76733          	or	a4,a4,a3
    3afc:	00e7a823          	sw	a4,16(a5)
    3b00:	01e5c703          	lbu	a4,30(a1)
    3b04:	00e78a23          	sb	a4,20(a5)
    3b08:	01a5c703          	lbu	a4,26(a1)
    3b0c:	00e78aa3          	sb	a4,21(a5)
    3b10:	00081663          	bnez	a6,3b1c <game_visual_capture+0x84>
    3b14:	fff70713          	addi	a4,a4,-1
    3b18:	00173613          	seqz	a2,a4
    3b1c:	00168693          	addi	a3,a3,1
    3b20:	00c78b23          	sb	a2,22(a5)
    3b24:	80068713          	addi	a4,a3,-2048
    3b28:	02058593          	addi	a1,a1,32
    3b2c:	01878793          	addi	a5,a5,24
    3b30:	f8071ce3          	bnez	a4,3ac8 <game_visual_capture+0x30>
    3b34:	00852783          	lw	a5,8(a0)
    3b38:	00100713          	li	a4,1
    3b3c:	00f76663          	bltu	a4,a5,3b48 <game_visual_capture+0xb0>
    3b40:	00178793          	addi	a5,a5,1
    3b44:	00f52423          	sw	a5,8(a0)
    3b48:	00008067          	ret

00003b4c <game_visual_apply>:
    3b4c:	fa010113          	addi	sp,sp,-96
    3b50:	03812c23          	sw	s8,56(sp)
    3b54:	04112e23          	sw	ra,92(sp)
    3b58:	04812c23          	sw	s0,88(sp)
    3b5c:	04912a23          	sw	s1,84(sp)
    3b60:	05212823          	sw	s2,80(sp)
    3b64:	05312623          	sw	s3,76(sp)
    3b68:	05412423          	sw	s4,72(sp)
    3b6c:	05512223          	sw	s5,68(sp)
    3b70:	05612023          	sw	s6,64(sp)
    3b74:	03712e23          	sw	s7,60(sp)
    3b78:	03912a23          	sw	s9,52(sp)
    3b7c:	03a12823          	sw	s10,48(sp)
    3b80:	03b12623          	sw	s11,44(sp)
    3b84:	00c12823          	sw	a2,16(sp)
    3b88:	00e12a23          	sw	a4,20(sp)
    3b8c:	00f12023          	sw	a5,0(sp)
    3b90:	01112223          	sw	a7,4(sp)
    3b94:	06012c03          	lw	s8,96(sp)
    3b98:	4c050863          	beqz	a0,4068 <game_visual_apply+0x51c>
    3b9c:	00050e13          	mv	t3,a0
    3ba0:	ffe00513          	li	a0,-2
    3ba4:	04058863          	beqz	a1,3bf4 <game_visual_apply+0xa8>
    3ba8:	04060663          	beqz	a2,3bf4 <game_visual_apply+0xa8>
    3bac:	00068313          	mv	t1,a3
    3bb0:	04068263          	beqz	a3,3bf4 <game_visual_apply+0xa8>
    3bb4:	040c0063          	beqz	s8,3bf4 <game_visual_apply+0xa8>
    3bb8:	00100793          	li	a5,1
    3bbc:	00080b93          	mv	s7,a6
    3bc0:	00f88663          	beq	a7,a5,3bcc <game_visual_apply+0x80>
    3bc4:	00400793          	li	a5,4
    3bc8:	02f89663          	bne	a7,a5,3bf4 <game_visual_apply+0xa8>
    3bcc:	00010737          	lui	a4,0x10
    3bd0:	ffe00513          	li	a0,-2
    3bd4:	03776063          	bltu	a4,s7,3bf4 <game_visual_apply+0xa8>
    3bd8:	00012683          	lw	a3,0(sp)
    3bdc:	00200793          	li	a5,2
    3be0:	00d7ea63          	bltu	a5,a3,3bf4 <game_visual_apply+0xa8>
    3be4:	000c2023          	sw	zero,0(s8)
    3be8:	000c2223          	sw	zero,4(s8)
    3bec:	04069263          	bnez	a3,3c30 <game_visual_apply+0xe4>
    3bf0:	00000513          	li	a0,0
    3bf4:	05c12083          	lw	ra,92(sp)
    3bf8:	05812403          	lw	s0,88(sp)
    3bfc:	05412483          	lw	s1,84(sp)
    3c00:	05012903          	lw	s2,80(sp)
    3c04:	04c12983          	lw	s3,76(sp)
    3c08:	04812a03          	lw	s4,72(sp)
    3c0c:	04412a83          	lw	s5,68(sp)
    3c10:	04012b03          	lw	s6,64(sp)
    3c14:	03c12b83          	lw	s7,60(sp)
    3c18:	03812c03          	lw	s8,56(sp)
    3c1c:	03412c83          	lw	s9,52(sp)
    3c20:	03012d03          	lw	s10,48(sp)
    3c24:	02c12d83          	lw	s11,44(sp)
    3c28:	06010113          	addi	sp,sp,96
    3c2c:	00008067          	ret
    3c30:	008e2783          	lw	a5,8(t3)
    3c34:	00100693          	li	a3,1
    3c38:	fff00513          	li	a0,-1
    3c3c:	faf6fce3          	bgeu	a3,a5,3bf4 <game_visual_apply+0xa8>
    3c40:	004e2783          	lw	a5,4(t3)
    3c44:	000e2c83          	lw	s9,0(t3)
    3c48:	00012637          	lui	a2,0x12
    3c4c:	00c585b3          	add	a1,a1,a2
    3c50:	004cae83          	lw	t4,4(s9) # 8004 <game+0x7e4>
    3c54:	00f12423          	sw	a5,8(sp)
    3c58:	0405a603          	lw	a2,64(a1)
    3c5c:	0047a783          	lw	a5,4(a5)
    3c60:	41d78d33          	sub	s10,a5,t4
    3c64:	f8e678e3          	bgeu	a2,a4,3bf4 <game_visual_apply+0xa8>
    3c68:	00812703          	lw	a4,8(sp)
    3c6c:	0085a603          	lw	a2,8(a1)
    3c70:	00072703          	lw	a4,0(a4) # 10000 <game+0x87e0>
    3c74:	f8c710e3          	bne	a4,a2,3bf4 <game_visual_apply+0xa8>
    3c78:	00c5a603          	lw	a2,12(a1)
    3c7c:	f6c79ce3          	bne	a5,a2,3bf4 <game_visual_apply+0xa8>
    3c80:	f60d0ae3          	beqz	s10,3bf4 <game_visual_apply+0xa8>
    3c84:	00012603          	lw	a2,0(sp)
    3c88:	00200793          	li	a5,2
    3c8c:	00d60463          	beq	a2,a3,3c94 <game_visual_apply+0x148>
    3c90:	00100793          	li	a5,1
    3c94:	fff00513          	li	a0,-1
    3c98:	f5a7eee3          	bltu	a5,s10,3bf4 <game_visual_apply+0xa8>
    3c9c:	000ca783          	lw	a5,0(s9)
    3ca0:	00fd07b3          	add	a5,s10,a5
    3ca4:	f4f718e3          	bne	a4,a5,3bf4 <game_visual_apply+0xa8>
    3ca8:	00030a13          	mv	s4,t1
    3cac:	00012623          	sw	zero,12(sp)
    3cb0:	00c12783          	lw	a5,12(sp)
    3cb4:	01412703          	lw	a4,20(sp)
    3cb8:	f2e78ce3          	beq	a5,a4,3bf0 <game_visual_apply+0xa4>
    3cbc:	004a5783          	lhu	a5,4(s4)
    3cc0:	00600713          	li	a4,6
    3cc4:	38e79063          	bne	a5,a4,4044 <game_visual_apply+0x4f8>
    3cc8:	00ca2603          	lw	a2,12(s4)
    3ccc:	01800793          	li	a5,24
    3cd0:	7ff67713          	andi	a4,a2,2047
    3cd4:	02f70733          	mul	a4,a4,a5
    3cd8:	00ec86b3          	add	a3,s9,a4
    3cdc:	01c6c783          	lbu	a5,28(a3)
    3ce0:	36078263          	beqz	a5,4044 <game_visual_apply+0x4f8>
    3ce4:	00812783          	lw	a5,8(sp)
    3ce8:	00e78733          	add	a4,a5,a4
    3cec:	01c74783          	lbu	a5,28(a4)
    3cf0:	34078a63          	beqz	a5,4044 <game_visual_apply+0x4f8>
    3cf4:	01872583          	lw	a1,24(a4)
    3cf8:	0186a783          	lw	a5,24(a3)
    3cfc:	34b79463          	bne	a5,a1,4044 <game_visual_apply+0x4f8>
    3d00:	34f61263          	bne	a2,a5,4044 <game_visual_apply+0x4f8>
    3d04:	01e6c783          	lbu	a5,30(a3)
    3d08:	32078e63          	beqz	a5,4044 <game_visual_apply+0x4f8>
    3d0c:	01e74783          	lbu	a5,30(a4)
    3d10:	32078a63          	beqz	a5,4044 <game_visual_apply+0x4f8>
    3d14:	01072503          	lw	a0,16(a4)
    3d18:	0106a783          	lw	a5,16(a3)
    3d1c:	32a79463          	bne	a5,a0,4044 <game_visual_apply+0x4f8>
    3d20:	01472583          	lw	a1,20(a4)
    3d24:	0146a783          	lw	a5,20(a3)
    3d28:	30b79e63          	bne	a5,a1,4044 <game_visual_apply+0x4f8>
    3d2c:	00872b03          	lw	s6,8(a4)
    3d30:	03a52fb3          	mulhsu	t6,a0,s10
    3d34:	41fb5793          	srai	a5,s6,0x1f
    3d38:	00f12c23          	sw	a5,24(sp)
    3d3c:	0086a783          	lw	a5,8(a3)
    3d40:	41fb5613          	srai	a2,s6,0x1f
    3d44:	41f7d413          	srai	s0,a5,0x1f
    3d48:	40fb02b3          	sub	t0,s6,a5
    3d4c:	005b3e33          	sltu	t3,s6,t0
    3d50:	40860633          	sub	a2,a2,s0
    3d54:	41c60633          	sub	a2,a2,t3
    3d58:	02ad0e33          	mul	t3,s10,a0
    3d5c:	2fc29463          	bne	t0,t3,4044 <game_visual_apply+0x4f8>
    3d60:	2ff61263          	bne	a2,t6,4044 <game_visual_apply+0x4f8>
    3d64:	00c72983          	lw	s3,12(a4)
    3d68:	03a5a4b3          	mulhsu	s1,a1,s10
    3d6c:	41f9d713          	srai	a4,s3,0x1f
    3d70:	00e12c23          	sw	a4,24(sp)
    3d74:	00c6a703          	lw	a4,12(a3)
    3d78:	41f9d693          	srai	a3,s3,0x1f
    3d7c:	41f75d93          	srai	s11,a4,0x1f
    3d80:	40e98fb3          	sub	t6,s3,a4
    3d84:	01f9b3b3          	sltu	t2,s3,t6
    3d88:	41b686b3          	sub	a3,a3,s11
    3d8c:	407686b3          	sub	a3,a3,t2
    3d90:	02bd03b3          	mul	t2,s10,a1
    3d94:	2a7f9863          	bne	t6,t2,4044 <game_visual_apply+0x4f8>
    3d98:	2a969663          	bne	a3,s1,4044 <game_visual_apply+0x4f8>
    3d9c:	00012803          	lw	a6,0(sp)
    3da0:	00100393          	li	t2,1
    3da4:	18781e63          	bne	a6,t2,3f40 <game_visual_apply+0x3f4>
    3da8:	037284b3          	mul	s1,t0,s7
    3dac:	000105b7          	lui	a1,0x10
    3db0:	fff58593          	addi	a1,a1,-1 # ffff <game+0x87df>
    3db4:	03760633          	mul	a2,a2,s7
    3db8:	0372b2b3          	mulhu	t0,t0,s7
    3dbc:	00560633          	add	a2,a2,t0
    3dc0:	41f65513          	srai	a0,a2,0x1f
    3dc4:	00b57533          	and	a0,a0,a1
    3dc8:	009504b3          	add	s1,a0,s1
    3dcc:	00a4b533          	sltu	a0,s1,a0
    3dd0:	00c50533          	add	a0,a0,a2
    3dd4:	01051613          	slli	a2,a0,0x10
    3dd8:	0104d493          	srli	s1,s1,0x10
    3ddc:	009664b3          	or	s1,a2,s1
    3de0:	037686b3          	mul	a3,a3,s7
    3de4:	41055513          	srai	a0,a0,0x10
    3de8:	00850533          	add	a0,a0,s0
    3dec:	00f487b3          	add	a5,s1,a5
    3df0:	0097b4b3          	sltu	s1,a5,s1
    3df4:	00078a93          	mv	s5,a5
    3df8:	00a484b3          	add	s1,s1,a0
    3dfc:	037fb633          	mulhu	a2,t6,s7
    3e00:	037f8433          	mul	s0,t6,s7
    3e04:	00c68fb3          	add	t6,a3,a2
    3e08:	41ffd693          	srai	a3,t6,0x1f
    3e0c:	00b6f6b3          	and	a3,a3,a1
    3e10:	00868433          	add	s0,a3,s0
    3e14:	00d436b3          	sltu	a3,s0,a3
    3e18:	01f686b3          	add	a3,a3,t6
    3e1c:	01069613          	slli	a2,a3,0x10
    3e20:	01045413          	srli	s0,s0,0x10
    3e24:	00866433          	or	s0,a2,s0
    3e28:	00e40733          	add	a4,s0,a4
    3e2c:	4106d693          	srai	a3,a3,0x10
    3e30:	00873433          	sltu	s0,a4,s0
    3e34:	01b686b3          	add	a3,a3,s11
    3e38:	00070913          	mv	s2,a4
    3e3c:	00d40433          	add	s0,s0,a3
    3e40:	800006b7          	lui	a3,0x80000
    3e44:	00da8633          	add	a2,s5,a3
    3e48:	01563633          	sltu	a2,a2,s5
    3e4c:	00960633          	add	a2,a2,s1
    3e50:	1e061a63          	bnez	a2,4044 <game_visual_apply+0x4f8>
    3e54:	00d906b3          	add	a3,s2,a3
    3e58:	0126b6b3          	sltu	a3,a3,s2
    3e5c:	008686b3          	add	a3,a3,s0
    3e60:	1e069263          	bnez	a3,4044 <game_visual_apply+0x4f8>
    3e64:	00412783          	lw	a5,4(sp)
    3e68:	0187d693          	srli	a3,a5,0x18
    3e6c:	00879613          	slli	a2,a5,0x8
    3e70:	160ac263          	bltz	s5,3fd4 <game_visual_apply+0x488>
    3e74:	000a8513          	mv	a0,s5
    3e78:	00048593          	mv	a1,s1
    3e7c:	00c12e23          	sw	a2,28(sp)
    3e80:	00d12c23          	sw	a3,24(sp)
    3e84:	604010ef          	jal	ra,5488 <__divdi3>
    3e88:	01812683          	lw	a3,24(sp)
    3e8c:	01c12603          	lw	a2,28(sp)
    3e90:	01012783          	lw	a5,16(sp)
    3e94:	0c87d583          	lhu	a1,200(a5)
    3e98:	0ca7dd83          	lhu	s11,202(a5)
    3e9c:	0015d593          	srli	a1,a1,0x1
    3ea0:	40b50fb3          	sub	t6,a0,a1
    3ea4:	01f12c23          	sw	t6,24(sp)
    3ea8:	000085b7          	lui	a1,0x8
    3eac:	001ddd93          	srli	s11,s11,0x1
    3eb0:	00bf85b3          	add	a1,t6,a1
    3eb4:	00010537          	lui	a0,0x10
    3eb8:	14094a63          	bltz	s2,400c <game_visual_apply+0x4c0>
    3ebc:	18a5f463          	bgeu	a1,a0,4044 <game_visual_apply+0x4f8>
    3ec0:	00090513          	mv	a0,s2
    3ec4:	00040593          	mv	a1,s0
    3ec8:	5c0010ef          	jal	ra,5488 <__divdi3>
    3ecc:	01812f83          	lw	t6,24(sp)
    3ed0:	41b50533          	sub	a0,a0,s11
    3ed4:	000086b7          	lui	a3,0x8
    3ed8:	16d55663          	bge	a0,a3,4044 <game_visual_apply+0x4f8>
    3edc:	41fb5793          	srai	a5,s6,0x1f
    3ee0:	0097c663          	blt	a5,s1,3eec <game_visual_apply+0x3a0>
    3ee4:	16f49a63          	bne	s1,a5,4058 <game_visual_apply+0x50c>
    3ee8:	175b7863          	bgeu	s6,s5,4058 <game_visual_apply+0x50c>
    3eec:	416a88b3          	sub	a7,s5,s6
    3ef0:	41f9d793          	srai	a5,s3,0x1f
    3ef4:	0087c663          	blt	a5,s0,3f00 <game_visual_apply+0x3b4>
    3ef8:	16f41463          	bne	s0,a5,4060 <game_visual_apply+0x514>
    3efc:	1729f263          	bgeu	s3,s2,4060 <game_visual_apply+0x514>
    3f00:	41390e33          	sub	t3,s2,s3
    3f04:	01c8f463          	bgeu	a7,t3,3f0c <game_visual_apply+0x3c0>
    3f08:	000e0893          	mv	a7,t3
    3f0c:	004c2783          	lw	a5,4(s8)
    3f10:	0117f463          	bgeu	a5,a7,3f18 <game_visual_apply+0x3cc>
    3f14:	011c2223          	sw	a7,4(s8)
    3f18:	000a1783          	lh	a5,0(s4)
    3f1c:	01f79663          	bne	a5,t6,3f28 <game_visual_apply+0x3dc>
    3f20:	002a1783          	lh	a5,2(s4)
    3f24:	12f50063          	beq	a0,a5,4044 <game_visual_apply+0x4f8>
    3f28:	000c2783          	lw	a5,0(s8)
    3f2c:	01fa1023          	sh	t6,0(s4)
    3f30:	00aa1123          	sh	a0,2(s4)
    3f34:	00178793          	addi	a5,a5,1
    3f38:	00fc2023          	sw	a5,0(s8)
    3f3c:	1080006f          	j	4044 <game_visual_apply+0x4f8>
    3f40:	02ab84b3          	mul	s1,s7,a0
    3f44:	000106b7          	lui	a3,0x10
    3f48:	fff68693          	addi	a3,a3,-1 # ffff <game+0x87df>
    3f4c:	41fb5713          	srai	a4,s6,0x1f
    3f50:	03752533          	mulhsu	a0,a0,s7
    3f54:	02bb8433          	mul	s0,s7,a1
    3f58:	41f55793          	srai	a5,a0,0x1f
    3f5c:	00d7f7b3          	and	a5,a5,a3
    3f60:	009784b3          	add	s1,a5,s1
    3f64:	00f4b7b3          	sltu	a5,s1,a5
    3f68:	00a78533          	add	a0,a5,a0
    3f6c:	01051793          	slli	a5,a0,0x10
    3f70:	41055513          	srai	a0,a0,0x10
    3f74:	00e50533          	add	a0,a0,a4
    3f78:	0104d493          	srli	s1,s1,0x10
    3f7c:	0375a5b3          	mulhsu	a1,a1,s7
    3f80:	0097e4b3          	or	s1,a5,s1
    3f84:	016487b3          	add	a5,s1,s6
    3f88:	0097b4b3          	sltu	s1,a5,s1
    3f8c:	00078a93          	mv	s5,a5
    3f90:	41f9d793          	srai	a5,s3,0x1f
    3f94:	00a484b3          	add	s1,s1,a0
    3f98:	41f5d713          	srai	a4,a1,0x1f
    3f9c:	00d77733          	and	a4,a4,a3
    3fa0:	00870433          	add	s0,a4,s0
    3fa4:	00e43733          	sltu	a4,s0,a4
    3fa8:	00b705b3          	add	a1,a4,a1
    3fac:	01059713          	slli	a4,a1,0x10
    3fb0:	01045413          	srli	s0,s0,0x10
    3fb4:	00876433          	or	s0,a4,s0
    3fb8:	01340733          	add	a4,s0,s3
    3fbc:	4105d593          	srai	a1,a1,0x10
    3fc0:	00873433          	sltu	s0,a4,s0
    3fc4:	00f585b3          	add	a1,a1,a5
    3fc8:	00070913          	mv	s2,a4
    3fcc:	00b40433          	add	s0,s0,a1
    3fd0:	e71ff06f          	j	3e40 <game_visual_apply+0x2f4>
    3fd4:	41560533          	sub	a0,a2,s5
    3fd8:	00a63fb3          	sltu	t6,a2,a0
    3fdc:	409685b3          	sub	a1,a3,s1
    3fe0:	41f585b3          	sub	a1,a1,t6
    3fe4:	00153f93          	seqz	t6,a0
    3fe8:	41f585b3          	sub	a1,a1,t6
    3fec:	fff50513          	addi	a0,a0,-1 # ffff <game+0x87df>
    3ff0:	00c12e23          	sw	a2,28(sp)
    3ff4:	00d12c23          	sw	a3,24(sp)
    3ff8:	490010ef          	jal	ra,5488 <__divdi3>
    3ffc:	01c12603          	lw	a2,28(sp)
    4000:	01812683          	lw	a3,24(sp)
    4004:	40a00533          	neg	a0,a0
    4008:	e89ff06f          	j	3e90 <game_visual_apply+0x344>
    400c:	02a5fc63          	bgeu	a1,a0,4044 <game_visual_apply+0x4f8>
    4010:	41260533          	sub	a0,a2,s2
    4014:	00a632b3          	sltu	t0,a2,a0
    4018:	408685b3          	sub	a1,a3,s0
    401c:	405585b3          	sub	a1,a1,t0
    4020:	00153293          	seqz	t0,a0
    4024:	405585b3          	sub	a1,a1,t0
    4028:	fff50513          	addi	a0,a0,-1
    402c:	45c010ef          	jal	ra,5488 <__divdi3>
    4030:	40a00533          	neg	a0,a0
    4034:	41b50533          	sub	a0,a0,s11
    4038:	ffff86b7          	lui	a3,0xffff8
    403c:	01812f83          	lw	t6,24(sp)
    4040:	e8d55ae3          	bge	a0,a3,3ed4 <game_visual_apply+0x388>
    4044:	00c12783          	lw	a5,12(sp)
    4048:	010a0a13          	addi	s4,s4,16
    404c:	00178793          	addi	a5,a5,1
    4050:	00f12623          	sw	a5,12(sp)
    4054:	c5dff06f          	j	3cb0 <game_visual_apply+0x164>
    4058:	415b08b3          	sub	a7,s6,s5
    405c:	e95ff06f          	j	3ef0 <game_visual_apply+0x3a4>
    4060:	41298e33          	sub	t3,s3,s2
    4064:	ea1ff06f          	j	3f04 <game_visual_apply+0x3b8>
    4068:	ffe00513          	li	a0,-2
    406c:	b89ff06f          	j	3bf4 <game_visual_apply+0xa8>

00004070 <now>:
    4070:	f8b0c7b7          	lui	a5,0xf8b0c
    4074:	ff87a503          	lw	a0,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1788>
    4078:	00008067          	ret

0000407c <work_size>:
    407c:	00050e13          	mv	t3,a0
    4080:	00000313          	li	t1,0
    4084:	000e1537          	lui	a0,0xe1
    4088:	00000893          	li	a7,0
    408c:	50000f13          	li	t5,1280
    4090:	2d000f93          	li	t6,720
    4094:	00c31863          	bne	t1,a2,40a4 <work_size+0x28>
    4098:	00088463          	beqz	a7,40a0 <work_size+0x24>
    409c:	fff00513          	li	a0,-1
    40a0:	00008067          	ret
    40a4:	0045d703          	lhu	a4,4(a1) # 8004 <game+0x7e4>
    40a8:	00059683          	lh	a3,0(a1)
    40ac:	00571713          	slli	a4,a4,0x5
    40b0:	00ee0733          	add	a4,t3,a4
    40b4:	00068813          	mv	a6,a3
    40b8:	0006d463          	bgez	a3,40c0 <work_size+0x44>
    40bc:	00000813          	li	a6,0
    40c0:	00875783          	lhu	a5,8(a4)
    40c4:	01081813          	slli	a6,a6,0x10
    40c8:	41085813          	srai	a6,a6,0x10
    40cc:	00d787b3          	add	a5,a5,a3
    40d0:	00ff5463          	bge	t5,a5,40d8 <work_size+0x5c>
    40d4:	50000793          	li	a5,1280
    40d8:	04f85a63          	bge	a6,a5,412c <work_size+0xb0>
    40dc:	00259e83          	lh	t4,2(a1)
    40e0:	000e8693          	mv	a3,t4
    40e4:	000ed463          	bgez	t4,40ec <work_size+0x70>
    40e8:	00000693          	li	a3,0
    40ec:	00a75703          	lhu	a4,10(a4)
    40f0:	01069693          	slli	a3,a3,0x10
    40f4:	4106d693          	srai	a3,a3,0x10
    40f8:	01d70733          	add	a4,a4,t4
    40fc:	00efd463          	bge	t6,a4,4104 <work_size+0x88>
    4100:	2d000713          	li	a4,720
    4104:	02e6d463          	bge	a3,a4,412c <work_size+0xb0>
    4108:	40d70733          	sub	a4,a4,a3
    410c:	410787b3          	sub	a5,a5,a6
    4110:	02e786b3          	mul	a3,a5,a4
    4114:	02e797b3          	mulh	a5,a5,a4
    4118:	00d50733          	add	a4,a0,a3
    411c:	00a736b3          	sltu	a3,a4,a0
    4120:	00070513          	mv	a0,a4
    4124:	00f887b3          	add	a5,a7,a5
    4128:	00f688b3          	add	a7,a3,a5
    412c:	00130313          	addi	t1,t1,1
    4130:	01058593          	addi	a1,a1,16
    4134:	f61ff06f          	j	4094 <work_size+0x18>

00004138 <_putchar>:
    4138:	f8010737          	lui	a4,0xf8010
    413c:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff5794>
    4140:	0107d793          	srli	a5,a5,0x10
    4144:	0ff7f793          	zext.b	a5,a5
    4148:	fe078ae3          	beqz	a5,413c <_putchar+0x4>
    414c:	00a72023          	sw	a0,0(a4)
    4150:	00008067          	ret

00004154 <bsp_printf>:
    4154:	f8010113          	addi	sp,sp,-128
    4158:	06f12a23          	sw	a5,116(sp)
    415c:	06410793          	addi	a5,sp,100
    4160:	05212823          	sw	s2,80(sp)
    4164:	05312623          	sw	s3,76(sp)
    4168:	05412423          	sw	s4,72(sp)
    416c:	05512223          	sw	s5,68(sp)
    4170:	05612023          	sw	s6,64(sp)
    4174:	03712e23          	sw	s7,60(sp)
    4178:	04112e23          	sw	ra,92(sp)
    417c:	04812c23          	sw	s0,88(sp)
    4180:	04912a23          	sw	s1,84(sp)
    4184:	03812c23          	sw	s8,56(sp)
    4188:	03912a23          	sw	s9,52(sp)
    418c:	00050993          	mv	s3,a0
    4190:	06b12223          	sw	a1,100(sp)
    4194:	06c12423          	sw	a2,104(sp)
    4198:	06d12623          	sw	a3,108(sp)
    419c:	06e12823          	sw	a4,112(sp)
    41a0:	07012c23          	sw	a6,120(sp)
    41a4:	07112e23          	sw	a7,124(sp)
    41a8:	00f12623          	sw	a5,12(sp)
    41ac:	00000913          	li	s2,0
    41b0:	06600a13          	li	s4,102
    41b4:	07300a93          	li	s5,115
    41b8:	07800b13          	li	s6,120
    41bc:	06300b93          	li	s7,99
    41c0:	012987b3          	add	a5,s3,s2
    41c4:	0007c503          	lbu	a0,0(a5)
    41c8:	02051c63          	bnez	a0,4200 <bsp_printf+0xac>
    41cc:	05c12083          	lw	ra,92(sp)
    41d0:	05812403          	lw	s0,88(sp)
    41d4:	05412483          	lw	s1,84(sp)
    41d8:	05012903          	lw	s2,80(sp)
    41dc:	04c12983          	lw	s3,76(sp)
    41e0:	04812a03          	lw	s4,72(sp)
    41e4:	04412a83          	lw	s5,68(sp)
    41e8:	04012b03          	lw	s6,64(sp)
    41ec:	03c12b83          	lw	s7,60(sp)
    41f0:	03812c03          	lw	s8,56(sp)
    41f4:	03412c83          	lw	s9,52(sp)
    41f8:	08010113          	addi	sp,sp,128
    41fc:	00008067          	ret
    4200:	02500793          	li	a5,37
    4204:	0cf51463          	bne	a0,a5,42cc <bsp_printf+0x178>
    4208:	06400713          	li	a4,100
    420c:	05800693          	li	a3,88
    4210:	00190913          	addi	s2,s2,1
    4214:	012987b3          	add	a5,s3,s2
    4218:	0007c783          	lbu	a5,0(a5)
    421c:	0c078863          	beqz	a5,42ec <bsp_printf+0x198>
    4220:	15478a63          	beq	a5,s4,4374 <bsp_printf+0x220>
    4224:	04fa6863          	bltu	s4,a5,4274 <bsp_printf+0x120>
    4228:	09778a63          	beq	a5,s7,42bc <bsp_printf+0x168>
    422c:	0ce78a63          	beq	a5,a4,4300 <bsp_printf+0x1ac>
    4230:	fed790e3          	bne	a5,a3,4210 <bsp_printf+0xbc>
    4234:	00c12783          	lw	a5,12(sp)
    4238:	000064b7          	lui	s1,0x6
    423c:	01c00413          	li	s0,28
    4240:	0007ac83          	lw	s9,0(a5)
    4244:	00478713          	addi	a4,a5,4
    4248:	00e12623          	sw	a4,12(sp)
    424c:	47c48493          	addi	s1,s1,1148 # 647c <digits+0x60>
    4250:	ffc00c13          	li	s8,-4
    4254:	008cd7b3          	srl	a5,s9,s0
    4258:	00f7f793          	andi	a5,a5,15
    425c:	00f487b3          	add	a5,s1,a5
    4260:	0007c503          	lbu	a0,0(a5)
    4264:	ffc40413          	addi	s0,s0,-4
    4268:	ed1ff0ef          	jal	ra,4138 <_putchar>
    426c:	ff8414e3          	bne	s0,s8,4254 <bsp_printf+0x100>
    4270:	07c0006f          	j	42ec <bsp_printf+0x198>
    4274:	07578063          	beq	a5,s5,42d4 <bsp_printf+0x180>
    4278:	f9679ce3          	bne	a5,s6,4210 <bsp_printf+0xbc>
    427c:	00c12783          	lw	a5,12(sp)
    4280:	000064b7          	lui	s1,0x6
    4284:	01c00413          	li	s0,28
    4288:	0007ac83          	lw	s9,0(a5)
    428c:	00478713          	addi	a4,a5,4
    4290:	00e12623          	sw	a4,12(sp)
    4294:	49048493          	addi	s1,s1,1168 # 6490 <digits+0x74>
    4298:	ffc00c13          	li	s8,-4
    429c:	008cd7b3          	srl	a5,s9,s0
    42a0:	00f7f793          	andi	a5,a5,15
    42a4:	00f487b3          	add	a5,s1,a5
    42a8:	0007c503          	lbu	a0,0(a5)
    42ac:	ffc40413          	addi	s0,s0,-4
    42b0:	e89ff0ef          	jal	ra,4138 <_putchar>
    42b4:	ff8414e3          	bne	s0,s8,429c <bsp_printf+0x148>
    42b8:	0340006f          	j	42ec <bsp_printf+0x198>
    42bc:	00c12783          	lw	a5,12(sp)
    42c0:	0007c503          	lbu	a0,0(a5)
    42c4:	00478713          	addi	a4,a5,4
    42c8:	00e12623          	sw	a4,12(sp)
    42cc:	e6dff0ef          	jal	ra,4138 <_putchar>
    42d0:	01c0006f          	j	42ec <bsp_printf+0x198>
    42d4:	00c12783          	lw	a5,12(sp)
    42d8:	0007a403          	lw	s0,0(a5)
    42dc:	00478713          	addi	a4,a5,4
    42e0:	00e12623          	sw	a4,12(sp)
    42e4:	00044503          	lbu	a0,0(s0)
    42e8:	00051663          	bnez	a0,42f4 <bsp_printf+0x1a0>
    42ec:	00190913          	addi	s2,s2,1
    42f0:	ed1ff06f          	j	41c0 <bsp_printf+0x6c>
    42f4:	00140413          	addi	s0,s0,1
    42f8:	e41ff0ef          	jal	ra,4138 <_putchar>
    42fc:	fe9ff06f          	j	42e4 <bsp_printf+0x190>
    4300:	00c12783          	lw	a5,12(sp)
    4304:	0007a483          	lw	s1,0(a5)
    4308:	00478713          	addi	a4,a5,4
    430c:	00e12623          	sw	a4,12(sp)
    4310:	0004d863          	bgez	s1,4320 <bsp_printf+0x1cc>
    4314:	02d00513          	li	a0,45
    4318:	e21ff0ef          	jal	ra,4138 <_putchar>
    431c:	409004b3          	neg	s1,s1
    4320:	01010413          	addi	s0,sp,16
    4324:	00040c13          	mv	s8,s0
    4328:	00a00713          	li	a4,10
    432c:	00049e63          	bnez	s1,4348 <bsp_printf+0x1f4>
    4330:	01840c63          	beq	s0,s8,4348 <bsp_printf+0x1f4>
    4334:	fff44503          	lbu	a0,-1(s0)
    4338:	fff40413          	addi	s0,s0,-1
    433c:	dfdff0ef          	jal	ra,4138 <_putchar>
    4340:	ff841ae3          	bne	s0,s8,4334 <bsp_printf+0x1e0>
    4344:	fa9ff06f          	j	42ec <bsp_printf+0x198>
    4348:	02e4e7b3          	rem	a5,s1,a4
    434c:	00140413          	addi	s0,s0,1
    4350:	03078793          	addi	a5,a5,48
    4354:	02e4c4b3          	div	s1,s1,a4
    4358:	fef40fa3          	sb	a5,-1(s0)
    435c:	fd1ff06f          	j	432c <bsp_printf+0x1d8>
    4360:	00140413          	addi	s0,s0,1
    4364:	dd5ff0ef          	jal	ra,4138 <_putchar>
    4368:	00044503          	lbu	a0,0(s0)
    436c:	fe051ae3          	bnez	a0,4360 <bsp_printf+0x20c>
    4370:	f7dff06f          	j	42ec <bsp_printf+0x198>
    4374:	00006437          	lui	s0,0x6
    4378:	43040413          	addi	s0,s0,1072 # 6430 <digits+0x14>
    437c:	fedff06f          	j	4368 <bsp_printf+0x214>

00004380 <stop>:
    4380:	00050593          	mv	a1,a0
    4384:	00006537          	lui	a0,0x6
    4388:	ff010113          	addi	sp,sp,-16
    438c:	4a450513          	addi	a0,a0,1188 # 64a4 <digits+0x88>
    4390:	00112623          	sw	ra,12(sp)
    4394:	dc1ff0ef          	jal	ra,4154 <bsp_printf>
    4398:	00000013          	nop
    439c:	ffdff06f          	j	4398 <stop+0x18>

000043a0 <game_run>:
    43a0:	ee010113          	addi	sp,sp,-288
    43a4:	f80107b7          	lui	a5,0xf8010
    43a8:	10112e23          	sw	ra,284(sp)
    43ac:	10812c23          	sw	s0,280(sp)
    43b0:	10912a23          	sw	s1,276(sp)
    43b4:	11212823          	sw	s2,272(sp)
    43b8:	11312623          	sw	s3,268(sp)
    43bc:	11412423          	sw	s4,264(sp)
    43c0:	11512223          	sw	s5,260(sp)
    43c4:	11612023          	sw	s6,256(sp)
    43c8:	0f712e23          	sw	s7,252(sp)
    43cc:	0f812c23          	sw	s8,248(sp)
    43d0:	0f912a23          	sw	s9,244(sp)
    43d4:	0fa12823          	sw	s10,240(sp)
    43d8:	0fb12623          	sw	s11,236(sp)
    43dc:	00a12c23          	sw	a0,24(sp)
    43e0:	06b00713          	li	a4,107
    43e4:	00e7a423          	sw	a4,8(a5) # f8010008 <__freertos_irq_stack_top+0xf7ff5798>
    43e8:	00700713          	li	a4,7
    43ec:	00e7a623          	sw	a4,12(a5)
    43f0:	00200793          	li	a5,2
    43f4:	00b7f663          	bgeu	a5,a1,4400 <game_run+0x60>
    43f8:	00200513          	li	a0,2
    43fc:	f85ff0ef          	jal	ra,4380 <stop>
    4400:	f8102537          	lui	a0,0xf8102
    4404:	00058993          	mv	s3,a1
    4408:	a51fd0ef          	jal	ra,1e58 <platform_init>
    440c:	fe0516e3          	bnez	a0,43f8 <game_run+0x58>
    4410:	f81027b7          	lui	a5,0xf8102
    4414:	0087a783          	lw	a5,8(a5) # f8102008 <__freertos_irq_stack_top+0xf80e7798>
    4418:	00f12e23          	sw	a5,28(sp)
    441c:	00079663          	bnez	a5,4428 <game_run+0x88>
    4420:	00300513          	li	a0,3
    4424:	fd9ff06f          	j	43fc <game_run+0x5c>
    4428:	01812583          	lw	a1,24(sp)
    442c:	000016b7          	lui	a3,0x1
    4430:	00006537          	lui	a0,0x6
    4434:	04000793          	li	a5,64
    4438:	00300893          	li	a7,3
    443c:	00100813          	li	a6,1
    4440:	00100713          	li	a4,1
    4444:	80068693          	addi	a3,a3,-2048 # 800 <CUSTOM2+0x7a5>
    4448:	00098613          	mv	a2,s3
    444c:	4bc50513          	addi	a0,a0,1212 # 64bc <digits+0xa0>
    4450:	00012223          	sw	zero,4(sp)
    4454:	00012023          	sw	zero,0(sp)
    4458:	cfdff0ef          	jal	ra,4154 <bsp_printf>
    445c:	000084b7          	lui	s1,0x8
    4460:	013535b7          	lui	a1,0x1353
    4464:	82048513          	addi	a0,s1,-2016 # 7820 <game>
    4468:	83958593          	addi	a1,a1,-1991 # 1352839 <__freertos_irq_stack_top+0x1337fc9>
    446c:	da1fd0ef          	jal	ra,220c <game_init>
    4470:	95c18513          	addi	a0,gp,-1700 # 6774 <history>
    4474:	00910637          	lui	a2,0x910
    4478:	009005b7          	lui	a1,0x900
    447c:	e0cff0ef          	jal	ra,3a88 <game_visual_init>
    4480:	82048593          	addi	a1,s1,-2016
    4484:	95c18513          	addi	a0,gp,-1700 # 6774 <history>
    4488:	e10ff0ef          	jal	ra,3a98 <game_visual_capture>
    448c:	000077b7          	lui	a5,0x7
    4490:	7b078493          	addi	s1,a5,1968 # 77b0 <scenes>
    4494:	00001937          	lui	s2,0x1
    4498:	7b078793          	addi	a5,a5,1968
    449c:	00000d13          	li	s10,0
    44a0:	00810437          	lui	s0,0x810
    44a4:	06f12a23          	sw	a5,116(sp)
    44a8:	01a00a93          	li	s5,26
    44ac:	00009b37          	lui	s6,0x9
    44b0:	84190a13          	addi	s4,s2,-1983 # 841 <CUSTOM2+0x7e6>
    44b4:	00100713          	li	a4,1
    44b8:	0000c6b7          	lui	a3,0xc
    44bc:	00800637          	lui	a2,0x800
    44c0:	008005b7          	lui	a1,0x800
    44c4:	00040513          	mv	a0,s0
    44c8:	b4dfe0ef          	jal	ra,3014 <game_assets_init>
    44cc:	00055a63          	bgez	a0,44e0 <game_run+0x140>
    44d0:	00400513          	li	a0,4
    44d4:	f29ff06f          	j	43fc <game_run+0x5c>
    44d8:	00100d13          	li	s10,1
    44dc:	fd9ff06f          	j	44b4 <game_run+0x114>
    44e0:	01812783          	lw	a5,24(sp)
    44e4:	06079263          	bnez	a5,4548 <game_run+0x1a8>
    44e8:	40040793          	addi	a5,s0,1024 # 810400 <__freertos_irq_stack_top+0x7f5b90>
    44ec:	00f4ac23          	sw	a5,24(s1)
    44f0:	016407b3          	add	a5,s0,s6
    44f4:	02f4a023          	sw	a5,32(s1)
    44f8:	0000c7b7          	lui	a5,0xc
    44fc:	0084a823          	sw	s0,16(s1)
    4500:	00f40433          	add	s0,s0,a5
    4504:	0284a223          	sw	s0,36(s1)
    4508:	0154aa23          	sw	s5,20(s1)
    450c:	03449623          	sh	s4,44(s1)
    4510:	020487a3          	sb	zero,47(s1)
    4514:	00850437          	lui	s0,0x850
    4518:	03048493          	addi	s1,s1,48
    451c:	fa0d0ee3          	beqz	s10,44d8 <game_run+0x138>
    4520:	0ff0000f          	fence
    4524:	0000500f          	.word	0x0000500f
    4528:	0ff0000f          	fence
    452c:	003c2637          	lui	a2,0x3c2
    4530:	002005b7          	lui	a1,0x200
    4534:	f8100537          	lui	a0,0xf8100
    4538:	b39fc0ef          	jal	ra,1070 <engine_set_window>
    453c:	02050463          	beqz	a0,4564 <game_run+0x1c4>
    4540:	00500513          	li	a0,5
    4544:	eb9ff06f          	j	43fc <game_run+0x5c>
    4548:	ffff87b7          	lui	a5,0xffff8
    454c:	00378793          	addi	a5,a5,3 # ffff8003 <__freertos_irq_stack_top+0xfffdd793>
    4550:	04f41723          	sh	a5,78(s0) # 85004e <__freertos_irq_stack_top+0x8357de>
    4554:	06f41723          	sh	a5,110(s0)
    4558:	08f41723          	sh	a5,142(s0)
    455c:	0af41723          	sh	a5,174(s0)
    4560:	f89ff06f          	j	44e8 <game_run+0x148>
    4564:	f8100537          	lui	a0,0xf8100
    4568:	b89fc0ef          	jal	ra,10f0 <engine_begin_frame>
    456c:	fc051ae3          	bnez	a0,4540 <game_run+0x1a0>
    4570:	08810813          	addi	a6,sp,136
    4574:	000a0793          	mv	a5,s4
    4578:	a0090713          	addi	a4,s2,-1536
    457c:	2d000693          	li	a3,720
    4580:	50000613          	li	a2,1280
    4584:	002005b7          	lui	a1,0x200
    4588:	f8100537          	lui	a0,0xf8100
    458c:	da1fc0ef          	jal	ra,132c <engine_fill_submit>
    4590:	fa0518e3          	bnez	a0,4540 <game_run+0x1a0>
    4594:	08812403          	lw	s0,136(sp)
    4598:	0c810613          	addi	a2,sp,200
    459c:	00040593          	mv	a1,s0
    45a0:	f8100537          	lui	a0,0xf8100
    45a4:	dedfc0ef          	jal	ra,1390 <engine_poll>
    45a8:	00054863          	bltz	a0,45b8 <game_run+0x218>
    45ac:	fe0506e3          	beqz	a0,4598 <game_run+0x1f8>
    45b0:	0c812783          	lw	a5,200(sp)
    45b4:	00078663          	beqz	a5,45c0 <game_run+0x220>
    45b8:	00100513          	li	a0,1
    45bc:	e41ff06f          	j	43fc <game_run+0x5c>
    45c0:	000016b7          	lui	a3,0x1
    45c4:	00000713          	li	a4,0
    45c8:	a0068693          	addi	a3,a3,-1536 # a00 <CUSTOM2+0x9a5>
    45cc:	00400637          	lui	a2,0x400
    45d0:	002005b7          	lui	a1,0x200
    45d4:	f8101537          	lui	a0,0xf8101
    45d8:	e01fc0ef          	jal	ra,13d8 <display_configure>
    45dc:	00050663          	beqz	a0,45e8 <game_run+0x248>
    45e0:	00600513          	li	a0,6
    45e4:	e19ff06f          	j	43fc <game_run+0x5c>
    45e8:	f8101537          	lui	a0,0xf8101
    45ec:	ee1fc0ef          	jal	ra,14cc <display_config_poll>
    45f0:	00055663          	bgez	a0,45fc <game_run+0x25c>
    45f4:	00700513          	li	a0,7
    45f8:	e05ff06f          	j	43fc <game_run+0x5c>
    45fc:	fe0506e3          	beqz	a0,45e8 <game_run+0x248>
    4600:	00890637          	lui	a2,0x890
    4604:	008005b7          	lui	a1,0x800
    4608:	f8100537          	lui	a0,0xf8100
    460c:	aa5fc0ef          	jal	ra,10b0 <engine_set_source_window>
    4610:	00050663          	beqz	a0,461c <game_run+0x27c>
    4614:	00800513          	li	a0,8
    4618:	de5ff06f          	j	43fc <game_run+0x5c>
    461c:	00100693          	li	a3,1
    4620:	00100613          	li	a2,1
    4624:	00100593          	li	a1,1
    4628:	f8100537          	lui	a0,0xf8100
    462c:	aedfc0ef          	jal	ra,1118 <engine_cache_configure>
    4630:	fe0512e3          	bnez	a0,4614 <game_run+0x274>
    4634:	04000693          	li	a3,64
    4638:	00804637          	lui	a2,0x804
    463c:	008005b7          	lui	a1,0x800
    4640:	f8100537          	lui	a0,0xf8100
    4644:	b31fc0ef          	jal	ra,1174 <engine_cache_policy>
    4648:	fc0516e3          	bnez	a0,4614 <game_run+0x274>
    464c:	10000713          	li	a4,256
    4650:	00200693          	li	a3,2
    4654:	00400613          	li	a2,4
    4658:	00300593          	li	a1,3
    465c:	f8102537          	lui	a0,0xf8102
    4660:	8b1fd0ef          	jal	ra,1f10 <platform_schedule>
    4664:	fa0518e3          	bnez	a0,4614 <game_run+0x274>
    4668:	f8102537          	lui	a0,0xf8102
    466c:	895fd0ef          	jal	ra,1f00 <platform_perf_clear>
    4670:	f8b0c437          	lui	s0,0xf8b0c
    4674:	ff842583          	lw	a1,-8(s0) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1788>
    4678:	01c12603          	lw	a2,28(sp)
    467c:	09810513          	addi	a0,sp,152
    4680:	809fe0ef          	jal	ra,2e88 <game_timer_init>
    4684:	01c12603          	lw	a2,28(sp)
    4688:	ff842583          	lw	a1,-8(s0)
    468c:	0b010513          	addi	a0,sp,176
    4690:	ff8fe0ef          	jal	ra,2e88 <game_timer_init>
    4694:	ff842783          	lw	a5,-8(s0)
    4698:	46525737          	lui	a4,0x46525
    469c:	d3570713          	addi	a4,a4,-715 # 46524d35 <__freertos_irq_stack_top+0x4650a4c5>
    46a0:	02f12823          	sw	a5,48(sp)
    46a4:	00a007b7          	lui	a5,0xa00
    46a8:	00e7a023          	sw	a4,0(a5) # a00000 <__freertos_irq_stack_top+0x9e5790>
    46ac:	0e800713          	li	a4,232
    46b0:	00e7a223          	sw	a4,4(a5)
    46b4:	00001737          	lui	a4,0x1
    46b8:	80070713          	addi	a4,a4,-2048 # 800 <CUSTOM2+0x7a5>
    46bc:	00e7a423          	sw	a4,8(a5)
    46c0:	01c12703          	lw	a4,28(sp)
    46c4:	0007a623          	sw	zero,12(a5)
    46c8:	00b00637          	lui	a2,0xb00
    46cc:	00e7a823          	sw	a4,16(a5)
    46d0:	50000713          	li	a4,1280
    46d4:	00e7aa23          	sw	a4,20(a5)
    46d8:	2d000713          	li	a4,720
    46dc:	00e7ac23          	sw	a4,24(a5)
    46e0:	f8101737          	lui	a4,0xf8101
    46e4:	06872703          	lw	a4,104(a4) # f8101068 <__freertos_irq_stack_top+0xf80e67f8>
    46e8:	000046b7          	lui	a3,0x4
    46ec:	00e7ae23          	sw	a4,28(a5)
    46f0:	494e5737          	lui	a4,0x494e5
    46f4:	00c007b7          	lui	a5,0xc00
    46f8:	03570713          	addi	a4,a4,53 # 494e5035 <__freertos_irq_stack_top+0x494ca7c5>
    46fc:	00e7a023          	sw	a4,0(a5) # c00000 <__freertos_irq_stack_top+0xbe5790>
    4700:	01353737          	lui	a4,0x1353
    4704:	83970713          	addi	a4,a4,-1991 # 1352839 <__freertos_irq_stack_top+0x1337fc9>
    4708:	00e7a223          	sw	a4,4(a5)
    470c:	00010737          	lui	a4,0x10
    4710:	00e7a423          	sw	a4,8(a5)
    4714:	0007a623          	sw	zero,12(a5)
    4718:	0007a823          	sw	zero,16(a5)
    471c:	03c00713          	li	a4,60
    4720:	00e7aa23          	sw	a4,20(a5)
    4724:	00000793          	li	a5,0
    4728:	00279713          	slli	a4,a5,0x2
    472c:	00c70733          	add	a4,a4,a2
    4730:	00f72023          	sw	a5,0(a4) # 10000 <game+0x87e0>
    4734:	00178793          	addi	a5,a5,1
    4738:	fed798e3          	bne	a5,a3,4728 <game_run+0x388>
    473c:	01c12703          	lw	a4,28(sp)
    4740:	03c00793          	li	a5,60
    4744:	00012b37          	lui	s6,0x12
    4748:	02f757b3          	divu	a5,a4,a5
    474c:	02012023          	sw	zero,32(sp)
    4750:	04012023          	sw	zero,64(sp)
    4754:	04012423          	sw	zero,72(sp)
    4758:	04012623          	sw	zero,76(sp)
    475c:	02012a23          	sw	zero,52(sp)
    4760:	00012a23          	sw	zero,20(sp)
    4764:	00000a93          	li	s5,0
    4768:	02012c23          	sw	zero,56(sp)
    476c:	04012823          	sw	zero,80(sp)
    4770:	06012423          	sw	zero,104(sp)
    4774:	02012e23          	sw	zero,60(sp)
    4778:	00000b93          	li	s7,0
    477c:	00000493          	li	s1,0
    4780:	00000a13          	li	s4,0
    4784:	00000d93          	li	s11,0
    4788:	04012223          	sw	zero,68(sp)
    478c:	00000913          	li	s2,0
    4790:	02f12623          	sw	a5,44(sp)
    4794:	00179793          	slli	a5,a5,0x1
    4798:	04f12c23          	sw	a5,88(sp)
    479c:	000e17b7          	lui	a5,0xe1
    47a0:	06f12623          	sw	a5,108(sp)
    47a4:	fff00793          	li	a5,-1
    47a8:	02f12223          	sw	a5,36(sp)
    47ac:	00200793          	li	a5,2
    47b0:	06f12223          	sw	a5,100(sp)
    47b4:	06f12023          	sw	a5,96(sp)
    47b8:	fff00793          	li	a5,-1
    47bc:	04f12e23          	sw	a5,92(sp)
    47c0:	04f12a23          	sw	a5,84(sp)
    47c4:	000087b7          	lui	a5,0x8
    47c8:	82078793          	addi	a5,a5,-2016 # 7820 <game>
    47cc:	01678b33          	add	s6,a5,s6
    47d0:	f8b0c7b7          	lui	a5,0xf8b0c
    47d4:	08c10593          	addi	a1,sp,140
    47d8:	f8102537          	lui	a0,0xf8102
    47dc:	ff87ac03          	lw	s8,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1788>
    47e0:	ea8fd0ef          	jal	ra,1e88 <platform_input>
    47e4:	08c12783          	lw	a5,140(sp)
    47e8:	01412703          	lw	a4,20(sp)
    47ec:	00000613          	li	a2,0
    47f0:	02f12423          	sw	a5,40(sp)
    47f4:	09012783          	lw	a5,144(sp)
    47f8:	000c0593          	mv	a1,s8
    47fc:	09810513          	addi	a0,sp,152
    4800:	00f767b3          	or	a5,a4,a5
    4804:	00f12a23          	sw	a5,20(sp)
    4808:	03412703          	lw	a4,52(sp)
    480c:	09412783          	lw	a5,148(sp)
    4810:	00f767b3          	or	a5,a4,a5
    4814:	02f12a23          	sw	a5,52(sp)
    4818:	e90fe0ef          	jal	ra,2ea8 <game_timer_due>
    481c:	00100793          	li	a5,1
    4820:	00ad8433          	add	s0,s11,a0
    4824:	04f99c63          	bne	s3,a5,487c <game_run+0x4dc>
    4828:	00000613          	li	a2,0
    482c:	000c0593          	mv	a1,s8
    4830:	0b010513          	addi	a0,sp,176
    4834:	e74fe0ef          	jal	ra,2ea8 <game_timer_due>
    4838:	02051e63          	bnez	a0,4874 <game_run+0x4d4>
    483c:	2c89e663          	bltu	s3,s0,4b08 <game_run+0x768>
    4840:	040b2703          	lw	a4,64(s6) # 12040 <game+0xa820>
    4844:	000107b7          	lui	a5,0x10
    4848:	04f77263          	bgeu	a4,a5,488c <game_run+0x4ec>
    484c:	01412783          	lw	a5,20(sp)
    4850:	1807f793          	andi	a5,a5,384
    4854:	02079c63          	bnez	a5,488c <game_run+0x4ec>
    4858:	00803433          	snez	s0,s0
    485c:	040b9063          	bnez	s7,489c <game_run+0x4fc>
    4860:	00000813          	li	a6,0
    4864:	5840006f          	j	4de8 <game_run+0xa48>
    4868:	00000493          	li	s1,0
    486c:	00040b93          	mv	s7,s0
    4870:	f61ff06f          	j	47d0 <game_run+0x430>
    4874:	00100913          	li	s2,1
    4878:	fc5ff06f          	j	483c <game_run+0x49c>
    487c:	00200793          	li	a5,2
    4880:	00f99663          	bne	s3,a5,488c <game_run+0x4ec>
    4884:	01812783          	lw	a5,24(sp)
    4888:	00078663          	beqz	a5,4894 <game_run+0x4f4>
    488c:	fc0408e3          	beqz	s0,485c <game_run+0x4bc>
    4890:	2780006f          	j	4b08 <game_run+0x768>
    4894:	040b8c63          	beqz	s7,48ec <game_run+0x54c>
    4898:	26041863          	bnez	s0,4b08 <game_run+0x768>
    489c:	00008bb7          	lui	s7,0x8
    48a0:	810b8793          	addi	a5,s7,-2032 # 7810 <slots>
    48a4:	003a1713          	slli	a4,s4,0x3
    48a8:	00e787b3          	add	a5,a5,a4
    48ac:	0007a583          	lw	a1,0(a5) # 10000 <game+0x87e0>
    48b0:	03c12783          	lw	a5,60(sp)
    48b4:	810b8b93          	addi	s7,s7,-2032
    48b8:	58079c63          	bnez	a5,4e50 <game_run+0xab0>
    48bc:	03812783          	lw	a5,56(sp)
    48c0:	0c012423          	sw	zero,200(sp)
    48c4:	4a079663          	bnez	a5,4d70 <game_run+0x9d0>
    48c8:	0c810613          	addi	a2,sp,200
    48cc:	f8100537          	lui	a0,0xf8100
    48d0:	ac1fc0ef          	jal	ra,1390 <engine_poll>
    48d4:	00054863          	bltz	a0,48e4 <game_run+0x544>
    48d8:	56050863          	beqz	a0,4e48 <game_run+0xaa8>
    48dc:	0c812783          	lw	a5,200(sp)
    48e0:	3c078263          	beqz	a5,4ca4 <game_run+0x904>
    48e4:	00900513          	li	a0,9
    48e8:	b15ff06f          	j	43fc <game_run+0x5c>
    48ec:	1c048463          	beqz	s1,4ab4 <game_run+0x714>
    48f0:	20041c63          	bnez	s0,4b08 <game_run+0x768>
    48f4:	00000d93          	li	s11,0
    48f8:	00000813          	li	a6,0
    48fc:	00cb2783          	lw	a5,12(s6)
    4900:	05c12703          	lw	a4,92(sp)
    4904:	70e78063          	beq	a5,a4,5004 <game_run+0xc64>
    4908:	00100793          	li	a5,1
    490c:	72f99263          	bne	s3,a5,5030 <game_run+0xc90>
    4910:	70090a63          	beqz	s2,5024 <game_run+0xc84>
    4914:	9641a703          	lw	a4,-1692(gp) # 677c <history+0x8>
    4918:	00200793          	li	a5,2
    491c:	50f70463          	beq	a4,a5,4e24 <game_run+0xa84>
    4920:	70049c63          	bnez	s1,5038 <game_run+0xc98>
    4924:	04412783          	lw	a5,68(sp)
    4928:	0017fa93          	andi	s5,a5,1
    492c:	00040463          	beqz	s0,4934 <game_run+0x594>
    4930:	001a4a93          	xori	s5,s4,1
    4934:	0e800793          	li	a5,232
    4938:	02fa87b3          	mul	a5,s5,a5
    493c:	00007cb7          	lui	s9,0x7
    4940:	5e0c8713          	addi	a4,s9,1504 # 75e0 <records>
    4944:	0e800693          	li	a3,232
    4948:	5e0c8c93          	addi	s9,s9,1504
    494c:	00e787b3          	add	a5,a5,a4
    4950:	00000713          	li	a4,0
    4954:	00e78633          	add	a2,a5,a4
    4958:	00060023          	sb	zero,0(a2) # b00000 <__freertos_irq_stack_top+0xae5790>
    495c:	00170713          	addi	a4,a4,1
    4960:	fed71ae3          	bne	a4,a3,4954 <game_run+0x5b4>
    4964:	03000793          	li	a5,48
    4968:	02fa87b3          	mul	a5,s5,a5
    496c:	07412703          	lw	a4,116(sp)
    4970:	00f707b3          	add	a5,a4,a5
    4974:	0107a703          	lw	a4,16(a5)
    4978:	0187ac03          	lw	s8,24(a5)
    497c:	f8b0c7b7          	lui	a5,0xf8b0c
    4980:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1788>
    4984:	02e12423          	sw	a4,40(sp)
    4988:	06f12823          	sw	a5,112(sp)
    498c:	01812783          	lw	a5,24(sp)
    4990:	72078063          	beqz	a5,50b0 <game_run+0xd10>
    4994:	008b2603          	lw	a2,8(s6)
    4998:	00300593          	li	a1,3
    499c:	00000713          	li	a4,0
    49a0:	02b605b3          	mul	a1,a2,a1
    49a4:	02500e93          	li	t4,37
    49a8:	00161613          	slli	a2,a2,0x1
    49ac:	3b000e13          	li	t3,944
    49b0:	03d00313          	li	t1,61
    49b4:	2c000893          	li	a7,704
    49b8:	08000513          	li	a0,128
    49bc:	00471693          	slli	a3,a4,0x4
    49c0:	00dc06b3          	add	a3,s8,a3
    49c4:	00e6a423          	sw	a4,8(a3) # 4008 <game_visual_apply+0x4bc>
    49c8:	03d707b3          	mul	a5,a4,t4
    49cc:	00e6a623          	sw	a4,12(a3)
    49d0:	00a69323          	sh	a0,6(a3)
    49d4:	00b787b3          	add	a5,a5,a1
    49d8:	03c7f7b3          	remu	a5,a5,t3
    49dc:	00f69023          	sh	a5,0(a3)
    49e0:	026707b3          	mul	a5,a4,t1
    49e4:	00c787b3          	add	a5,a5,a2
    49e8:	0317f7b3          	remu	a5,a5,a7
    49ec:	00f69123          	sh	a5,2(a3)
    49f0:	00377793          	andi	a5,a4,3
    49f4:	00278793          	addi	a5,a5,2
    49f8:	00170713          	addi	a4,a4,1
    49fc:	00f69223          	sh	a5,4(a3)
    4a00:	80070793          	addi	a5,a4,-2048
    4a04:	fa079ce3          	bnez	a5,49bc <game_run+0x61c>
    4a08:	000087b7          	lui	a5,0x8
    4a0c:	01400737          	lui	a4,0x1400
    4a10:	00fc07b3          	add	a5,s8,a5
    4a14:	3e870713          	addi	a4,a4,1000 # 14003e8 <__freertos_irq_stack_top+0x13e5b78>
    4a18:	00e7a023          	sw	a4,0(a5) # 8000 <game+0x7e0>
    4a1c:	00ff0737          	lui	a4,0xff0
    4a20:	01970713          	addi	a4,a4,25 # ff0019 <__freertos_irq_stack_top+0xfd57a9>
    4a24:	00001bb7          	lui	s7,0x1
    4a28:	00e7a223          	sw	a4,4(a5)
    4a2c:	800b8713          	addi	a4,s7,-2048 # 800 <CUSTOM2+0x7a5>
    4a30:	00e7a423          	sw	a4,8(a5)
    4a34:	ff000737          	lui	a4,0xff000
    4a38:	06170713          	addi	a4,a4,97 # ff000061 <__freertos_irq_stack_top+0xfefe57f1>
    4a3c:	00e7a623          	sw	a4,12(a5)
    4a40:	801b8b93          	addi	s7,s7,-2047
    4a44:	00300713          	li	a4,3
    4a48:	0e800793          	li	a5,232
    4a4c:	02fa87b3          	mul	a5,s5,a5
    4a50:	00200693          	li	a3,2
    4a54:	00fc87b3          	add	a5,s9,a5
    4a58:	00e7a423          	sw	a4,8(a5)
    4a5c:	07012783          	lw	a5,112(sp)
    4a60:	03012703          	lw	a4,48(sp)
    4a64:	40e78733          	sub	a4,a5,a4
    4a68:	95c18793          	addi	a5,gp,-1700 # 6774 <history>
    4a6c:	0087a783          	lw	a5,8(a5)
    4a70:	95c18493          	addi	s1,gp,-1700 # 6774 <history>
    4a74:	66d79e63          	bne	a5,a3,50f0 <game_run+0xd50>
    4a78:	00100693          	li	a3,1
    4a7c:	66d99e63          	bne	s3,a3,50f8 <game_run+0xd58>
    4a80:	0044a603          	lw	a2,4(s1)
    4a84:	0004a683          	lw	a3,0(s1)
    4a88:	00462603          	lw	a2,4(a2)
    4a8c:	0046a683          	lw	a3,4(a3)
    4a90:	40d60633          	sub	a2,a2,a3
    4a94:	00f60463          	beq	a2,a5,4a9c <game_run+0x6fc>
    4a98:	00100613          	li	a2,1
    4a9c:	02c12783          	lw	a5,44(sp)
    4aa0:	02c787b3          	mul	a5,a5,a2
    4aa4:	00e7b7b3          	sltu	a5,a5,a4
    4aa8:	0017c793          	xori	a5,a5,1
    4aac:	00000513          	li	a0,0
    4ab0:	6a40006f          	j	5154 <game_run+0xdb4>
    4ab4:	1c0400e3          	beqz	s0,5474 <game_run+0x10d4>
    4ab8:	9641a783          	lw	a5,-1692(gp) # 677c <history+0x8>
    4abc:	05379663          	bne	a5,s3,4b08 <game_run+0x768>
    4ac0:	0001a7b7          	lui	a5,0x1a
    4ac4:	82078793          	addi	a5,a5,-2016 # 19820 <game+0x12000>
    4ac8:	0407a683          	lw	a3,64(a5)
    4acc:	00010737          	lui	a4,0x10
    4ad0:	02e6fc63          	bgeu	a3,a4,4b08 <game_run+0x768>
    4ad4:	0087a783          	lw	a5,8(a5)
    4ad8:	02412703          	lw	a4,36(sp)
    4adc:	02e78663          	beq	a5,a4,4b08 <game_run+0x768>
    4ae0:	03012783          	lw	a5,48(sp)
    4ae4:	40fc0c33          	sub	s8,s8,a5
    4ae8:	05812783          	lw	a5,88(sp)
    4aec:	0187ee63          	bltu	a5,s8,4b08 <game_run+0x768>
    4af0:	02c12603          	lw	a2,44(sp)
    4af4:	06c12583          	lw	a1,108(sp)
    4af8:	94818513          	addi	a0,gp,-1720 # 6760 <budget>
    4afc:	e14fd0ef          	jal	ra,2110 <frame_budget_fits>
    4b00:	00100813          	li	a6,1
    4b04:	16051ae3          	bnez	a0,5478 <game_run+0x10d8>
    4b08:	0001ac37          	lui	s8,0x1a
    4b0c:	820c0c13          	addi	s8,s8,-2016 # 19820 <game+0x12000>
    4b10:	1640006f          	j	4c74 <game_run+0x8d4>
    4b14:	01812783          	lw	a5,24(sp)
    4b18:	02812583          	lw	a1,40(sp)
    4b1c:	02078663          	beqz	a5,4b48 <game_run+0x7a8>
    4b20:	008c2503          	lw	a0,8(s8)
    4b24:	c68fe0ef          	jal	ra,2f8c <game_demo_input>
    4b28:	010c2783          	lw	a5,16(s8)
    4b2c:	00050593          	mv	a1,a0
    4b30:	fff7c713          	not	a4,a5
    4b34:	00a77733          	and	a4,a4,a0
    4b38:	00e12a23          	sw	a4,20(sp)
    4b3c:	fff54713          	not	a4,a0
    4b40:	00f777b3          	and	a5,a4,a5
    4b44:	02f12a23          	sw	a5,52(sp)
    4b48:	02012703          	lw	a4,32(sp)
    4b4c:	000107b7          	lui	a5,0x10
    4b50:	14f77263          	bgeu	a4,a5,4c94 <game_run+0x8f4>
    4b54:	02012603          	lw	a2,32(sp)
    4b58:	00470793          	addi	a5,a4,4 # 10004 <game+0x87e4>
    4b5c:	00479693          	slli	a3,a5,0x4
    4b60:	00c00737          	lui	a4,0xc00
    4b64:	00479793          	slli	a5,a5,0x4
    4b68:	00d706b3          	add	a3,a4,a3
    4b6c:	00478793          	addi	a5,a5,4 # 10004 <game+0x87e4>
    4b70:	00c6a023          	sw	a2,0(a3)
    4b74:	00f706b3          	add	a3,a4,a5
    4b78:	01412603          	lw	a2,20(sp)
    4b7c:	00b6a023          	sw	a1,0(a3)
    4b80:	00478693          	addi	a3,a5,4
    4b84:	00d706b3          	add	a3,a4,a3
    4b88:	00c6a023          	sw	a2,0(a3)
    4b8c:	03412683          	lw	a3,52(sp)
    4b90:	00878793          	addi	a5,a5,8
    4b94:	00f707b3          	add	a5,a4,a5
    4b98:	00d7a023          	sw	a3,0(a5)
    4b9c:	0330000f          	fence	rw,rw
    4ba0:	02012783          	lw	a5,32(sp)
    4ba4:	00178793          	addi	a5,a5,1
    4ba8:	02f12023          	sw	a5,32(sp)
    4bac:	00f72623          	sw	a5,12(a4) # c0000c <__freertos_irq_stack_top+0xbe579c>
    4bb0:	000047b7          	lui	a5,0x4
    4bb4:	01412603          	lw	a2,20(sp)
    4bb8:	07078693          	addi	a3,a5,112 # 4070 <now>
    4bbc:	000087b7          	lui	a5,0x8
    4bc0:	0c810713          	addi	a4,sp,200
    4bc4:	82078513          	addi	a0,a5,-2016 # 7820 <game>
    4bc8:	042c4d83          	lbu	s11,66(s8)
    4bcc:	ba1fd0ef          	jal	ra,276c <game_step_events>
    4bd0:	0c812783          	lw	a5,200(sp)
    4bd4:	04c12703          	lw	a4,76(sp)
    4bd8:	00f70733          	add	a4,a4,a5
    4bdc:	04e12623          	sw	a4,76(sp)
    4be0:	0cc12783          	lw	a5,204(sp)
    4be4:	04812703          	lw	a4,72(sp)
    4be8:	00f70733          	add	a4,a4,a5
    4bec:	04e12423          	sw	a4,72(sp)
    4bf0:	0d012783          	lw	a5,208(sp)
    4bf4:	04012703          	lw	a4,64(sp)
    4bf8:	00f70733          	add	a4,a4,a5
    4bfc:	04e12023          	sw	a4,64(sp)
    4c00:	00100793          	li	a5,1
    4c04:	00f98a63          	beq	s3,a5,4c18 <game_run+0x878>
    4c08:	000087b7          	lui	a5,0x8
    4c0c:	82078593          	addi	a1,a5,-2016 # 7820 <game>
    4c10:	95c18513          	addi	a0,gp,-1700 # 6774 <history>
    4c14:	e85fe0ef          	jal	ra,3a98 <game_visual_capture>
    4c18:	f8b0c7b7          	lui	a5,0xf8b0c
    4c1c:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1788>
    4c20:	02f12823          	sw	a5,48(sp)
    4c24:	042c4783          	lbu	a5,66(s8)
    4c28:	01b79a63          	bne	a5,s11,4c3c <game_run+0x89c>
    4c2c:	01412783          	lw	a5,20(sp)
    4c30:	fff40413          	addi	s0,s0,-1
    4c34:	1007f793          	andi	a5,a5,256
    4c38:	02078a63          	beqz	a5,4c6c <game_run+0x8cc>
    4c3c:	03012583          	lw	a1,48(sp)
    4c40:	00100613          	li	a2,1
    4c44:	09810513          	addi	a0,sp,152
    4c48:	a60fe0ef          	jal	ra,2ea8 <game_timer_due>
    4c4c:	03012583          	lw	a1,48(sp)
    4c50:	00100613          	li	a2,1
    4c54:	0b010513          	addi	a0,sp,176
    4c58:	a50fe0ef          	jal	ra,2ea8 <game_timer_due>
    4c5c:	95c18793          	addi	a5,gp,-1700 # 6774 <history>
    4c60:	0007a423          	sw	zero,8(a5)
    4c64:	00000413          	li	s0,0
    4c68:	00000913          	li	s2,0
    4c6c:	02012a23          	sw	zero,52(sp)
    4c70:	00012a23          	sw	zero,20(sp)
    4c74:	ea0410e3          	bnez	s0,4b14 <game_run+0x774>
    4c78:	00100793          	li	a5,1
    4c7c:	bef990e3          	bne	s3,a5,485c <game_run+0x4bc>
    4c80:	000085b7          	lui	a1,0x8
    4c84:	82058593          	addi	a1,a1,-2016 # 7820 <game>
    4c88:	95c18513          	addi	a0,gp,-1700 # 6774 <history>
    4c8c:	e0dfe0ef          	jal	ra,3a98 <game_visual_capture>
    4c90:	bcdff06f          	j	485c <game_run+0x4bc>
    4c94:	00c007b7          	lui	a5,0xc00
    4c98:	00100713          	li	a4,1
    4c9c:	00e7a823          	sw	a4,16(a5) # c00010 <__freertos_irq_stack_top+0xbe57a0>
    4ca0:	f11ff06f          	j	4bb0 <game_run+0x810>
    4ca4:	f8b0c7b7          	lui	a5,0xf8b0c
    4ca8:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1788>
    4cac:	f8102537          	lui	a0,0xf8102
    4cb0:	00007c37          	lui	s8,0x7
    4cb4:	04f12823          	sw	a5,80(sp)
    4cb8:	000067b7          	lui	a5,0x6
    4cbc:	64078593          	addi	a1,a5,1600 # 6640 <after>
    4cc0:	9f0fd0ef          	jal	ra,1eb0 <platform_snapshot>
    4cc4:	05012783          	lw	a5,80(sp)
    4cc8:	06812703          	lw	a4,104(sp)
    4ccc:	8b818813          	addi	a6,gp,-1864 # 66d0 <before>
    4cd0:	40e78633          	sub	a2,a5,a4
    4cd4:	0e800713          	li	a4,232
    4cd8:	02ea0733          	mul	a4,s4,a4
    4cdc:	5e0c0793          	addi	a5,s8,1504 # 75e0 <records>
    4ce0:	09000593          	li	a1,144
    4ce4:	5e0c0c13          	addi	s8,s8,1504
    4ce8:	00e787b3          	add	a5,a5,a4
    4cec:	02c7a623          	sw	a2,44(a5)
    4cf0:	01000713          	li	a4,16
    4cf4:	000066b7          	lui	a3,0x6
    4cf8:	64068693          	addi	a3,a3,1600 # 6640 <after>
    4cfc:	00d706b3          	add	a3,a4,a3
    4d00:	01070533          	add	a0,a4,a6
    4d04:	0006a683          	lw	a3,0(a3)
    4d08:	00052503          	lw	a0,0(a0) # f8102000 <__freertos_irq_stack_top+0xf80e7790>
    4d0c:	00470713          	addi	a4,a4,4
    4d10:	00478793          	addi	a5,a5,4
    4d14:	40a686b3          	sub	a3,a3,a0
    4d18:	04d7aa23          	sw	a3,84(a5)
    4d1c:	fcb71ce3          	bne	a4,a1,4cf4 <game_run+0x954>
    4d20:	0e800793          	li	a5,232
    4d24:	02fa07b3          	mul	a5,s4,a5
    4d28:	94818513          	addi	a0,gp,-1720 # 6760 <budget>
    4d2c:	00fc0c33          	add	s8,s8,a5
    4d30:	034c2683          	lw	a3,52(s8)
    4d34:	014c2583          	lw	a1,20(s8)
    4d38:	a90fd0ef          	jal	ra,1fc8 <frame_budget_observe>
    4d3c:	003a1593          	slli	a1,s4,0x3
    4d40:	0c810613          	addi	a2,sp,200
    4d44:	00bb85b3          	add	a1,s7,a1
    4d48:	f8100537          	lui	a0,0xf8100
    4d4c:	c7dfc0ef          	jal	ra,19c8 <engine_scene_reclaim>
    4d50:	00100793          	li	a5,1
    4d54:	00f51663          	bne	a0,a5,4d60 <game_run+0x9c0>
    4d58:	0c812783          	lw	a5,200(sp)
    4d5c:	00078663          	beqz	a5,4d68 <game_run+0x9c8>
    4d60:	00a00513          	li	a0,10
    4d64:	e98ff06f          	j	43fc <game_run+0x5c>
    4d68:	014c2783          	lw	a5,20(s8)
    4d6c:	06f12623          	sw	a5,108(sp)
    4d70:	0e800713          	li	a4,232
    4d74:	02ea0733          	mul	a4,s4,a4
    4d78:	003a1793          	slli	a5,s4,0x3
    4d7c:	00fb8bb3          	add	s7,s7,a5
    4d80:	000077b7          	lui	a5,0x7
    4d84:	5e078793          	addi	a5,a5,1504 # 75e0 <records>
    4d88:	000ba603          	lw	a2,0(s7)
    4d8c:	f81005b7          	lui	a1,0xf8100
    4d90:	f8101537          	lui	a0,0xf8101
    4d94:	00e787b3          	add	a5,a5,a4
    4d98:	0087a683          	lw	a3,8(a5)
    4d9c:	0007a783          	lw	a5,0(a5)
    4da0:	01e69693          	slli	a3,a3,0x1e
    4da4:	00279793          	slli	a5,a5,0x2
    4da8:	0027d793          	srli	a5,a5,0x2
    4dac:	00f6e6b3          	or	a3,a3,a5
    4db0:	80dfc0ef          	jal	ra,15bc <display_publish>
    4db4:	00150713          	addi	a4,a0,1 # f8101001 <__freertos_irq_stack_top+0xf80e6791>
    4db8:	00100793          	li	a5,1
    4dbc:	00e7f663          	bgeu	a5,a4,4dc8 <game_run+0xa28>
    4dc0:	00b00513          	li	a0,11
    4dc4:	e38ff06f          	j	43fc <game_run+0x5c>
    4dc8:	00153793          	seqz	a5,a0
    4dcc:	02f12c23          	sw	a5,56(sp)
    4dd0:	000d0793          	mv	a5,s10
    4dd4:	03812703          	lw	a4,56(sp)
    4dd8:	00000813          	li	a6,0
    4ddc:	02f12c23          	sw	a5,56(sp)
    4de0:	02e12e23          	sw	a4,60(sp)
    4de4:	000d0b93          	mv	s7,s10
    4de8:	01812783          	lw	a5,24(sp)
    4dec:	68078863          	beqz	a5,547c <game_run+0x10dc>
    4df0:	05412783          	lw	a5,84(sp)
    4df4:	008b2703          	lw	a4,8(s6)
    4df8:	00040d93          	mv	s11,s0
    4dfc:	000b8413          	mv	s0,s7
    4e00:	40f70733          	sub	a4,a4,a5
    4e04:	00090793          	mv	a5,s2
    4e08:	00e03933          	snez	s2,a4
    4e0c:	00100713          	li	a4,1
    4e10:	26e99c63          	bne	s3,a4,5088 <game_run+0xce8>
    4e14:	26078663          	beqz	a5,5080 <game_run+0xce0>
    4e18:	9641a683          	lw	a3,-1692(gp) # 677c <history+0x8>
    4e1c:	00200713          	li	a4,2
    4e20:	24e69a63          	bne	a3,a4,5074 <game_run+0xcd4>
    4e24:	040b2703          	lw	a4,64(s6)
    4e28:	000107b7          	lui	a5,0x10
    4e2c:	aef76ae3          	bltu	a4,a5,4920 <game_run+0x580>
    4e30:	20049463          	bnez	s1,5038 <game_run+0xc98>
    4e34:	000d0793          	mv	a5,s10
    4e38:	ae0916e3          	bnez	s2,4924 <game_run+0x584>
    4e3c:	00078493          	mv	s1,a5
    4e40:	00000793          	li	a5,0
    4e44:	61c0006f          	j	5460 <game_run+0x10c0>
    4e48:	00000793          	li	a5,0
    4e4c:	f89ff06f          	j	4dd4 <game_run+0xa34>
    4e50:	0c810613          	addi	a2,sp,200
    4e54:	f8101537          	lui	a0,0xf8101
    4e58:	f8101bb7          	lui	s7,0xf8101
    4e5c:	819fc0ef          	jal	ra,1674 <display_poll>
    4e60:	00055663          	bgez	a0,4e6c <game_run+0xacc>
    4e64:	00c00513          	li	a0,12
    4e68:	d94ff06f          	j	43fc <game_run+0x5c>
    4e6c:	18050663          	beqz	a0,4ff8 <game_run+0xc58>
    4e70:	0e800613          	li	a2,232
    4e74:	02ca0633          	mul	a2,s4,a2
    4e78:	f8b0c7b7          	lui	a5,0xf8b0c
    4e7c:	ff87a503          	lw	a0,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1788>
    4e80:	05012783          	lw	a5,80(sp)
    4e84:	0d012703          	lw	a4,208(sp)
    4e88:	00007e37          	lui	t3,0x7
    4e8c:	40f50533          	sub	a0,a0,a5
    4e90:	0d412783          	lw	a5,212(sp)
    4e94:	5e0e0313          	addi	t1,t3,1504 # 75e0 <records>
    4e98:	00c30333          	add	t1,t1,a2
    4e9c:	0ce32c23          	sw	a4,216(t1)
    4ea0:	0cf32e23          	sw	a5,220(t1)
    4ea4:	0d812703          	lw	a4,216(sp)
    4ea8:	0dc12783          	lw	a5,220(sp)
    4eac:	02a32823          	sw	a0,48(t1)
    4eb0:	0ee32023          	sw	a4,224(t1)
    4eb4:	0ef32223          	sw	a5,228(t1)
    4eb8:	058ba783          	lw	a5,88(s7) # f8101058 <__freertos_irq_stack_top+0xf80e67e8>
    4ebc:	01832703          	lw	a4,24(t1)
    4ec0:	02432883          	lw	a7,36(t1)
    4ec4:	04f32623          	sw	a5,76(t1)
    4ec8:	05cba783          	lw	a5,92(s7)
    4ecc:	011708b3          	add	a7,a4,a7
    4ed0:	00e8b6b3          	sltu	a3,a7,a4
    4ed4:	04f32823          	sw	a5,80(t1)
    4ed8:	02832703          	lw	a4,40(t1)
    4edc:	060ba783          	lw	a5,96(s7)
    4ee0:	02c32803          	lw	a6,44(t1)
    4ee4:	00e88733          	add	a4,a7,a4
    4ee8:	04f32a23          	sw	a5,84(t1)
    4eec:	01070eb3          	add	t4,a4,a6
    4ef0:	011737b3          	sltu	a5,a4,a7
    4ef4:	00d787b3          	add	a5,a5,a3
    4ef8:	00eeb733          	sltu	a4,t4,a4
    4efc:	00f70733          	add	a4,a4,a5
    4f00:	03832583          	lw	a1,56(t1)
    4f04:	00100693          	li	a3,1
    4f08:	5e0e0793          	addi	a5,t3,1504
    4f0c:	00071663          	bnez	a4,4f18 <game_run+0xb78>
    4f10:	01d5e463          	bltu	a1,t4,4f18 <game_run+0xb78>
    4f14:	00000693          	li	a3,0
    4f18:	0e800713          	li	a4,232
    4f1c:	02ea0733          	mul	a4,s4,a4
    4f20:	02d32e23          	sw	a3,60(t1)
    4f24:	0115b8b3          	sltu	a7,a1,a7
    4f28:	00e78733          	add	a4,a5,a4
    4f2c:	06c72303          	lw	t1,108(a4)
    4f30:	06072683          	lw	a3,96(a4)
    4f34:	05172023          	sw	a7,64(a4)
    4f38:	006686b3          	add	a3,a3,t1
    4f3c:	06872303          	lw	t1,104(a4)
    4f40:	006686b3          	add	a3,a3,t1
    4f44:	07072303          	lw	t1,112(a4)
    4f48:	006686b3          	add	a3,a3,t1
    4f4c:	00185313          	srli	t1,a6,0x1
    4f50:	00d37663          	bgeu	t1,a3,4f5c <game_run+0xbbc>
    4f54:	0028e893          	ori	a7,a7,2
    4f58:	05172023          	sw	a7,64(a4)
    4f5c:	0105fe63          	bgeu	a1,a6,4f78 <game_run+0xbd8>
    4f60:	0e800713          	li	a4,232
    4f64:	02ea0733          	mul	a4,s4,a4
    4f68:	00e78733          	add	a4,a5,a4
    4f6c:	04072683          	lw	a3,64(a4)
    4f70:	0046e693          	ori	a3,a3,4
    4f74:	04d72023          	sw	a3,64(a4)
    4f78:	00a5fe63          	bgeu	a1,a0,4f94 <game_run+0xbf4>
    4f7c:	0e800713          	li	a4,232
    4f80:	02ea0733          	mul	a4,s4,a4
    4f84:	00e78733          	add	a4,a5,a4
    4f88:	04072683          	lw	a3,64(a4)
    4f8c:	0086e693          	ori	a3,a3,8
    4f90:	04d72023          	sw	a3,64(a4)
    4f94:	0e800693          	li	a3,232
    4f98:	02da0733          	mul	a4,s4,a3
    4f9c:	00a00537          	lui	a0,0xa00
    4fa0:	04050593          	addi	a1,a0,64 # a00040 <__freertos_irq_stack_top+0x9e57d0>
    4fa4:	0e800813          	li	a6,232
    4fa8:	00e78733          	add	a4,a5,a4
    4fac:	00072703          	lw	a4,0(a4)
    4fb0:	fff70713          	addi	a4,a4,-1
    4fb4:	7ff77713          	andi	a4,a4,2047
    4fb8:	02d70733          	mul	a4,a4,a3
    4fbc:	00000693          	li	a3,0
    4fc0:	00b70733          	add	a4,a4,a1
    4fc4:	00c685b3          	add	a1,a3,a2
    4fc8:	00b785b3          	add	a1,a5,a1
    4fcc:	0005c583          	lbu	a1,0(a1) # f8100000 <__freertos_irq_stack_top+0xf80e5790>
    4fd0:	00d708b3          	add	a7,a4,a3
    4fd4:	00168693          	addi	a3,a3,1
    4fd8:	00b88023          	sb	a1,0(a7) # fffe2000 <__freertos_irq_stack_top+0xfffc7790>
    4fdc:	ff0694e3          	bne	a3,a6,4fc4 <game_run+0xc24>
    4fe0:	0330000f          	fence	rw,rw
    4fe4:	02da06b3          	mul	a3,s4,a3
    4fe8:	00d787b3          	add	a5,a5,a3
    4fec:	0007a783          	lw	a5,0(a5)
    4ff0:	00f52623          	sw	a5,12(a0)
    4ff4:	02012e23          	sw	zero,60(sp)
    4ff8:	03c12b83          	lw	s7,60(sp)
    4ffc:	00000813          	li	a6,0
    5000:	de9ff06f          	j	4de8 <game_run+0xa48>
    5004:	042b4783          	lbu	a5,66(s6)
    5008:	06012703          	lw	a4,96(sp)
    500c:	8ee79ee3          	bne	a5,a4,4908 <game_run+0x568>
    5010:	06412783          	lw	a5,100(sp)
    5014:	043b4703          	lbu	a4,67(s6)
    5018:	40f70733          	sub	a4,a4,a5
    501c:	00090793          	mv	a5,s2
    5020:	de9ff06f          	j	4e08 <game_run+0xa68>
    5024:	06048e63          	beqz	s1,50a0 <game_run+0xd00>
    5028:	00000493          	li	s1,0
    502c:	00c0006f          	j	5038 <game_run+0xc98>
    5030:	06048c63          	beqz	s1,50a8 <game_run+0xd08>
    5034:	00090493          	mv	s1,s2
    5038:	00040793          	mv	a5,s0
    503c:	42041263          	bnez	s0,5460 <game_run+0x10c0>
    5040:	03000913          	li	s2,48
    5044:	032a8933          	mul	s2,s5,s2
    5048:	07412783          	lw	a5,116(sp)
    504c:	f81005b7          	lui	a1,0xf8100
    5050:	f8101537          	lui	a0,0xf8101
    5054:	01278933          	add	s2,a5,s2
    5058:	00090613          	mv	a2,s2
    505c:	cecfc0ef          	jal	ra,1548 <display_acquire_back>
    5060:	00150713          	addi	a4,a0,1 # f8101001 <__freertos_irq_stack_top+0xf80e6791>
    5064:	00100793          	li	a5,1
    5068:	36e7f463          	bgeu	a5,a4,53d0 <game_run+0x1030>
    506c:	00f00513          	li	a0,15
    5070:	b8cff06f          	j	43fc <game_run+0x5c>
    5074:	fc0492e3          	bnez	s1,5038 <game_run+0xc98>
    5078:	dc0902e3          	beqz	s2,4e3c <game_run+0xa9c>
    507c:	8a9ff06f          	j	4924 <game_run+0x584>
    5080:	fa0494e3          	bnez	s1,5028 <game_run+0xc88>
    5084:	ff5ff06f          	j	5078 <game_run+0xcd8>
    5088:	3e049263          	bnez	s1,546c <game_run+0x10cc>
    508c:	88091ce3          	bnez	s2,4924 <game_run+0x584>
    5090:	00200713          	li	a4,2
    5094:	dae994e3          	bne	s3,a4,4e3c <game_run+0xa9c>
    5098:	da0d82e3          	beqz	s11,4e3c <game_run+0xa9c>
    509c:	889ff06f          	j	4924 <game_run+0x584>
    50a0:	00100913          	li	s2,1
    50a4:	881ff06f          	j	4924 <game_run+0x584>
    50a8:	000d0913          	mv	s2,s10
    50ac:	879ff06f          	j	4924 <game_run+0x584>
    50b0:	02812583          	lw	a1,40(sp)
    50b4:	000087b7          	lui	a5,0x8
    50b8:	000016b7          	lui	a3,0x1
    50bc:	00100713          	li	a4,1
    50c0:	83068693          	addi	a3,a3,-2000 # 830 <CUSTOM2+0x7d5>
    50c4:	000c0613          	mv	a2,s8
    50c8:	82078513          	addi	a0,a5,-2016 # 7820 <game>
    50cc:	07012c23          	sw	a6,120(sp)
    50d0:	ca0fe0ef          	jal	ra,3570 <game_export>
    50d4:	07812803          	lw	a6,120(sp)
    50d8:	00050b93          	mv	s7,a0
    50dc:	00055663          	bgez	a0,50e8 <game_run+0xd48>
    50e0:	00d00513          	li	a0,13
    50e4:	b18ff06f          	j	43fc <game_run+0x5c>
    50e8:	00000713          	li	a4,0
    50ec:	95dff06f          	j	4a48 <game_run+0x6a8>
    50f0:	00100793          	li	a5,1
    50f4:	9af982e3          	beq	s3,a5,4a98 <game_run+0x6f8>
    50f8:	00200793          	li	a5,2
    50fc:	10f99e63          	bne	s3,a5,5218 <game_run+0xe78>
    5100:	100d8c63          	beqz	s11,5218 <game_run+0xe78>
    5104:	05812783          	lw	a5,88(sp)
    5108:	10e7e863          	bltu	a5,a4,5218 <game_run+0xe78>
    510c:	008b2783          	lw	a5,8(s6)
    5110:	02412683          	lw	a3,36(sp)
    5114:	10d78263          	beq	a5,a3,5218 <game_run+0xe78>
    5118:	02812503          	lw	a0,40(sp)
    511c:	000b8613          	mv	a2,s7
    5120:	000c0593          	mv	a1,s8
    5124:	07012e23          	sw	a6,124(sp)
    5128:	06e12c23          	sw	a4,120(sp)
    512c:	f51fe0ef          	jal	ra,407c <work_size>
    5130:	02c12603          	lw	a2,44(sp)
    5134:	00050593          	mv	a1,a0
    5138:	94818513          	addi	a0,gp,-1720 # 6760 <budget>
    513c:	fd5fc0ef          	jal	ra,2110 <frame_budget_fits>
    5140:	07812703          	lw	a4,120(sp)
    5144:	07c12803          	lw	a6,124(sp)
    5148:	00a03533          	snez	a0,a0
    514c:	000d0613          	mv	a2,s10
    5150:	00000793          	li	a5,0
    5154:	00080663          	beqz	a6,5160 <game_run+0xdc0>
    5158:	008b2683          	lw	a3,8(s6)
    515c:	02d12223          	sw	a3,36(sp)
    5160:	01812683          	lw	a3,24(sp)
    5164:	00069c63          	bnez	a3,517c <game_run+0xddc>
    5168:	0084a583          	lw	a1,8(s1)
    516c:	00200693          	li	a3,2
    5170:	00d59663          	bne	a1,a3,517c <game_run+0xddc>
    5174:	0a079863          	bnez	a5,5224 <game_run+0xe84>
    5178:	0a051863          	bnez	a0,5228 <game_run+0xe88>
    517c:	00091c63          	bnez	s2,5194 <game_run+0xdf4>
    5180:	0e800793          	li	a5,232
    5184:	02fa87b3          	mul	a5,s5,a5
    5188:	00fc87b3          	add	a5,s9,a5
    518c:	0087a903          	lw	s2,8(a5)
    5190:	ec090c63          	beqz	s2,4868 <game_run+0x4c8>
    5194:	03000793          	li	a5,48
    5198:	02fa87b3          	mul	a5,s5,a5
    519c:	00007937          	lui	s2,0x7
    51a0:	7b090713          	addi	a4,s2,1968 # 77b0 <scenes>
    51a4:	02812503          	lw	a0,40(sp)
    51a8:	39800893          	li	a7,920
    51ac:	000b8693          	mv	a3,s7
    51b0:	000c0613          	mv	a2,s8
    51b4:	01a00593          	li	a1,26
    51b8:	00f70333          	add	t1,a4,a5
    51bc:	02878793          	addi	a5,a5,40
    51c0:	01732e23          	sw	s7,28(t1)
    51c4:	00e787b3          	add	a5,a5,a4
    51c8:	00f12623          	sw	a5,12(sp)
    51cc:	000067b7          	lui	a5,0x6
    51d0:	78078793          	addi	a5,a5,1920 # 6780 <scratch>
    51d4:	00f12423          	sw	a5,8(sp)
    51d8:	000087b7          	lui	a5,0x8
    51dc:	00f12223          	sw	a5,4(sp)
    51e0:	02432783          	lw	a5,36(t1)
    51e4:	50000713          	li	a4,1280
    51e8:	04612a23          	sw	t1,84(sp)
    51ec:	00f12023          	sw	a5,0(sp)
    51f0:	02032803          	lw	a6,32(t1)
    51f4:	2d000793          	li	a5,720
    51f8:	951fc0ef          	jal	ra,1b48 <engine_build_tiles>
    51fc:	00450493          	addi	s1,a0,4
    5200:	ffb4f493          	andi	s1,s1,-5
    5204:	05412303          	lw	t1,84(sp)
    5208:	7b090793          	addi	a5,s2,1968
    520c:	0c048e63          	beqz	s1,52e8 <game_run+0xf48>
    5210:	00e00513          	li	a0,14
    5214:	9e8ff06f          	j	43fc <game_run+0x5c>
    5218:	000d0613          	mv	a2,s10
    521c:	00000793          	li	a5,0
    5220:	88dff06f          	j	4aac <game_run+0x70c>
    5224:	00050663          	beqz	a0,5230 <game_run+0xe90>
    5228:	008b2783          	lw	a5,8(s6)
    522c:	02f12223          	sw	a5,36(sp)
    5230:	01c12783          	lw	a5,28(sp)
    5234:	003c0537          	lui	a0,0x3c0
    5238:	02a735b3          	mulhu	a1,a4,a0
    523c:	02c7b6b3          	mulhu	a3,a5,a2
    5240:	02a70533          	mul	a0,a4,a0
    5244:	02c78633          	mul	a2,a5,a2
    5248:	744000ef          	jal	ra,598c <__udivdi3>
    524c:	00050813          	mv	a6,a0
    5250:	00059663          	bnez	a1,525c <game_run+0xebc>
    5254:	000107b7          	lui	a5,0x10
    5258:	00a7f463          	bgeu	a5,a0,5260 <game_run+0xec0>
    525c:	00010837          	lui	a6,0x10
    5260:	02812603          	lw	a2,40(sp)
    5264:	0c810793          	addi	a5,sp,200
    5268:	000085b7          	lui	a1,0x8
    526c:	00f12023          	sw	a5,0(sp)
    5270:	00100893          	li	a7,1
    5274:	00098793          	mv	a5,s3
    5278:	000b8713          	mv	a4,s7
    527c:	000c0693          	mv	a3,s8
    5280:	82058593          	addi	a1,a1,-2016 # 7820 <game>
    5284:	95c18513          	addi	a0,gp,-1700 # 6774 <history>
    5288:	8c5fe0ef          	jal	ra,3b4c <game_visual_apply>
    528c:	ee0518e3          	bnez	a0,517c <game_run+0xddc>
    5290:	0c812703          	lw	a4,200(sp)
    5294:	ee0704e3          	beqz	a4,517c <game_run+0xddc>
    5298:	0e800793          	li	a5,232
    529c:	02fa87b3          	mul	a5,s5,a5
    52a0:	00fc87b3          	add	a5,s9,a5
    52a4:	04e7a223          	sw	a4,68(a5) # 10044 <game+0x8824>
    52a8:	0cc12703          	lw	a4,204(sp)
    52ac:	0137a423          	sw	s3,8(a5)
    52b0:	04e7a423          	sw	a4,72(a5)
    52b4:	00200793          	li	a5,2
    52b8:	00f99e63          	bne	s3,a5,52d4 <game_run+0xf34>
    52bc:	000087b7          	lui	a5,0x8
    52c0:	82078793          	addi	a5,a5,-2016 # 7820 <game>
    52c4:	00012737          	lui	a4,0x12
    52c8:	00e787b3          	add	a5,a5,a4
    52cc:	0087a783          	lw	a5,8(a5)
    52d0:	02f12223          	sw	a5,36(sp)
    52d4:	004b9793          	slli	a5,s7,0x4
    52d8:	00fc07b3          	add	a5,s8,a5
    52dc:	01698713          	addi	a4,s3,22
    52e0:	fee79a23          	sh	a4,-12(a5)
    52e4:	e99ff06f          	j	517c <game_run+0xddc>
    52e8:	01812703          	lw	a4,24(sp)
    52ec:	00153513          	seqz	a0,a0
    52f0:	0001a6b7          	lui	a3,0x1a
    52f4:	02a30723          	sb	a0,46(t1)
    52f8:	82068693          	addi	a3,a3,-2016 # 19820 <game+0x12000>
    52fc:	0c070663          	beqz	a4,53c8 <game_run+0x1028>
    5300:	0086a703          	lw	a4,8(a3)
    5304:	0e800913          	li	s2,232
    5308:	032a8933          	mul	s2,s5,s2
    530c:	02812503          	lw	a0,40(sp)
    5310:	000b8613          	mv	a2,s7
    5314:	000c0593          	mv	a1,s8
    5318:	012c8933          	add	s2,s9,s2
    531c:	00e92223          	sw	a4,4(s2)
    5320:	03000713          	li	a4,48
    5324:	02ea8733          	mul	a4,s5,a4
    5328:	01792623          	sw	s7,12(s2)
    532c:	00e787b3          	add	a5,a5,a4
    5330:	0287a783          	lw	a5,40(a5)
    5334:	00f92823          	sw	a5,16(s2)
    5338:	d45fe0ef          	jal	ra,407c <work_size>
    533c:	04c12783          	lw	a5,76(sp)
    5340:	00a92a23          	sw	a0,20(s2)
    5344:	07012703          	lw	a4,112(sp)
    5348:	00f92c23          	sw	a5,24(s2)
    534c:	04812783          	lw	a5,72(sp)
    5350:	00050593          	mv	a1,a0
    5354:	00f92e23          	sw	a5,28(s2)
    5358:	04012783          	lw	a5,64(sp)
    535c:	94818513          	addi	a0,gp,-1720 # 6760 <budget>
    5360:	02f92023          	sw	a5,32(s2)
    5364:	f8b0c7b7          	lui	a5,0xf8b0c
    5368:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1788>
    536c:	40e787b3          	sub	a5,a5,a4
    5370:	02f92223          	sw	a5,36(s2)
    5374:	02c12783          	lw	a5,44(sp)
    5378:	02f92c23          	sw	a5,56(s2)
    537c:	bf1fc0ef          	jal	ra,1f6c <frame_budget_predict>
    5380:	0001a7b7          	lui	a5,0x1a
    5384:	82078693          	addi	a3,a5,-2016 # 19820 <game+0x12000>
    5388:	0086a783          	lw	a5,8(a3)
    538c:	02a92a23          	sw	a0,52(s2)
    5390:	04f12a23          	sw	a5,84(sp)
    5394:	00c6a783          	lw	a5,12(a3)
    5398:	04f12e23          	sw	a5,92(sp)
    539c:	0426c783          	lbu	a5,66(a3)
    53a0:	06f12023          	sw	a5,96(sp)
    53a4:	0436c783          	lbu	a5,67(a3)
    53a8:	06f12223          	sw	a5,100(sp)
    53ac:	0ff0000f          	fence
    53b0:	0000500f          	.word	0x0000500f
    53b4:	0ff0000f          	fence
    53b8:	04012023          	sw	zero,64(sp)
    53bc:	04012423          	sw	zero,72(sp)
    53c0:	04012623          	sw	zero,76(sp)
    53c4:	c75ff06f          	j	5038 <game_run+0xc98>
    53c8:	00c6a703          	lw	a4,12(a3)
    53cc:	f39ff06f          	j	5304 <game_run+0xf64>
    53d0:	000d0793          	mv	a5,s10
    53d4:	08051663          	bnez	a0,5460 <game_run+0x10c0>
    53d8:	8b818593          	addi	a1,gp,-1864 # 66d0 <before>
    53dc:	f8102537          	lui	a0,0xf8102
    53e0:	f8b0c437          	lui	s0,0xf8b0c
    53e4:	ff842a03          	lw	s4,-8(s0) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1788>
    53e8:	ac9fc0ef          	jal	ra,1eb0 <platform_snapshot>
    53ec:	000087b7          	lui	a5,0x8
    53f0:	003a9613          	slli	a2,s5,0x3
    53f4:	81078793          	addi	a5,a5,-2032 # 7810 <slots>
    53f8:	08810693          	addi	a3,sp,136
    53fc:	00c78633          	add	a2,a5,a2
    5400:	00090593          	mv	a1,s2
    5404:	f8100537          	lui	a0,0xf8100
    5408:	cf4fc0ef          	jal	ra,18fc <engine_frame_submit>
    540c:	00050663          	beqz	a0,5418 <game_run+0x1078>
    5410:	01000513          	li	a0,16
    5414:	fe9fe06f          	j	43fc <game_run+0x5c>
    5418:	0e800693          	li	a3,232
    541c:	02da86b3          	mul	a3,s5,a3
    5420:	ff842703          	lw	a4,-8(s0)
    5424:	000077b7          	lui	a5,0x7
    5428:	5e078793          	addi	a5,a5,1504 # 75e0 <records>
    542c:	41470733          	sub	a4,a4,s4
    5430:	000a8a13          	mv	s4,s5
    5434:	00d787b3          	add	a5,a5,a3
    5438:	02e7a423          	sw	a4,40(a5)
    543c:	04412703          	lw	a4,68(sp)
    5440:	00170713          	addi	a4,a4,1 # 12001 <game+0xa7e1>
    5444:	00e7a023          	sw	a4,0(a5)
    5448:	ff842783          	lw	a5,-8(s0)
    544c:	04e12223          	sw	a4,68(sp)
    5450:	02012c23          	sw	zero,56(sp)
    5454:	06f12423          	sw	a5,104(sp)
    5458:	000d0413          	mv	s0,s10
    545c:	00000793          	li	a5,0
    5460:	00048913          	mv	s2,s1
    5464:	00078493          	mv	s1,a5
    5468:	c04ff06f          	j	486c <game_run+0x4cc>
    546c:	00078493          	mv	s1,a5
    5470:	bc9ff06f          	j	5038 <game_run+0xc98>
    5474:	00000813          	li	a6,0
    5478:	00000b93          	li	s7,0
    547c:	00040d93          	mv	s11,s0
    5480:	000b8413          	mv	s0,s7
    5484:	c78ff06f          	j	48fc <game_run+0x55c>

00005488 <__divdi3>:
    5488:	00000813          	li	a6,0
    548c:	1205c863          	bltz	a1,55bc <__divdi3+0x134>
    5490:	0006dc63          	bgez	a3,54a8 <__divdi3+0x20>
    5494:	00c037b3          	snez	a5,a2
    5498:	40d006b3          	neg	a3,a3
    549c:	fff84813          	not	a6,a6
    54a0:	40f686b3          	sub	a3,a3,a5
    54a4:	40c00633          	neg	a2,a2
    54a8:	00060893          	mv	a7,a2
    54ac:	00050713          	mv	a4,a0
    54b0:	00058313          	mv	t1,a1
    54b4:	0e069c63          	bnez	a3,55ac <__divdi3+0x124>
    54b8:	16c5f863          	bgeu	a1,a2,5628 <__divdi3+0x1a0>
    54bc:	000107b7          	lui	a5,0x10
    54c0:	22f66863          	bltu	a2,a5,56f0 <__divdi3+0x268>
    54c4:	010007b7          	lui	a5,0x1000
    54c8:	00f637b3          	sltu	a5,a2,a5
    54cc:	40f007b3          	neg	a5,a5
    54d0:	ff87f793          	andi	a5,a5,-8
    54d4:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe57a8>
    54d8:	00f65e33          	srl	t3,a2,a5
    54dc:	00001697          	auipc	a3,0x1
    54e0:	04868693          	addi	a3,a3,72 # 6524 <__clz_tab>
    54e4:	01c686b3          	add	a3,a3,t3
    54e8:	0006c683          	lbu	a3,0(a3)
    54ec:	02000e13          	li	t3,32
    54f0:	00f687b3          	add	a5,a3,a5
    54f4:	40fe06b3          	sub	a3,t3,a5
    54f8:	00fe0c63          	beq	t3,a5,5510 <__divdi3+0x88>
    54fc:	00d59333          	sll	t1,a1,a3
    5500:	00f557b3          	srl	a5,a0,a5
    5504:	00d618b3          	sll	a7,a2,a3
    5508:	0067e333          	or	t1,a5,t1
    550c:	00d51733          	sll	a4,a0,a3
    5510:	0108d613          	srli	a2,a7,0x10
    5514:	02c35533          	divu	a0,t1,a2
    5518:	01089693          	slli	a3,a7,0x10
    551c:	0106d693          	srli	a3,a3,0x10
    5520:	01075793          	srli	a5,a4,0x10
    5524:	02c37333          	remu	t1,t1,a2
    5528:	02a685b3          	mul	a1,a3,a0
    552c:	01031313          	slli	t1,t1,0x10
    5530:	0067e7b3          	or	a5,a5,t1
    5534:	00b7fc63          	bgeu	a5,a1,554c <__divdi3+0xc4>
    5538:	00f887b3          	add	a5,a7,a5
    553c:	fff50313          	addi	t1,a0,-1 # f80fffff <__freertos_irq_stack_top+0xf80e578f>
    5540:	0117e463          	bltu	a5,a7,5548 <__divdi3+0xc0>
    5544:	42b7e863          	bltu	a5,a1,5974 <__divdi3+0x4ec>
    5548:	00030513          	mv	a0,t1
    554c:	40b787b3          	sub	a5,a5,a1
    5550:	02c7d5b3          	divu	a1,a5,a2
    5554:	01071713          	slli	a4,a4,0x10
    5558:	01075713          	srli	a4,a4,0x10
    555c:	02c7f7b3          	remu	a5,a5,a2
    5560:	02b686b3          	mul	a3,a3,a1
    5564:	01079793          	slli	a5,a5,0x10
    5568:	00f76733          	or	a4,a4,a5
    556c:	00d77e63          	bgeu	a4,a3,5588 <__divdi3+0x100>
    5570:	00e88733          	add	a4,a7,a4
    5574:	fff58793          	addi	a5,a1,-1
    5578:	01176663          	bltu	a4,a7,5584 <__divdi3+0xfc>
    557c:	ffe58593          	addi	a1,a1,-2
    5580:	00d76463          	bltu	a4,a3,5588 <__divdi3+0x100>
    5584:	00078593          	mv	a1,a5
    5588:	01051513          	slli	a0,a0,0x10
    558c:	00b56533          	or	a0,a0,a1
    5590:	00000593          	li	a1,0
    5594:	00080a63          	beqz	a6,55a8 <__divdi3+0x120>
    5598:	00a037b3          	snez	a5,a0
    559c:	40b005b3          	neg	a1,a1
    55a0:	40f585b3          	sub	a1,a1,a5
    55a4:	40a00533          	neg	a0,a0
    55a8:	00008067          	ret
    55ac:	02d5f463          	bgeu	a1,a3,55d4 <__divdi3+0x14c>
    55b0:	00000593          	li	a1,0
    55b4:	00000513          	li	a0,0
    55b8:	fddff06f          	j	5594 <__divdi3+0x10c>
    55bc:	00a037b3          	snez	a5,a0
    55c0:	40b005b3          	neg	a1,a1
    55c4:	40f585b3          	sub	a1,a1,a5
    55c8:	40a00533          	neg	a0,a0
    55cc:	fff00813          	li	a6,-1
    55d0:	ec1ff06f          	j	5490 <__divdi3+0x8>
    55d4:	000107b7          	lui	a5,0x10
    55d8:	1ef6ea63          	bltu	a3,a5,57cc <__divdi3+0x344>
    55dc:	010007b7          	lui	a5,0x1000
    55e0:	00f6b7b3          	sltu	a5,a3,a5
    55e4:	40f007b3          	neg	a5,a5
    55e8:	ff87f793          	andi	a5,a5,-8
    55ec:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe57a8>
    55f0:	00f6d8b3          	srl	a7,a3,a5
    55f4:	00001717          	auipc	a4,0x1
    55f8:	f3070713          	addi	a4,a4,-208 # 6524 <__clz_tab>
    55fc:	01170733          	add	a4,a4,a7
    5600:	00074703          	lbu	a4,0(a4)
    5604:	02000313          	li	t1,32
    5608:	00f70733          	add	a4,a4,a5
    560c:	40e308b3          	sub	a7,t1,a4
    5610:	1ee31663          	bne	t1,a4,57fc <__divdi3+0x374>
    5614:	32b6e463          	bltu	a3,a1,593c <__divdi3+0x4b4>
    5618:	00c53533          	sltu	a0,a0,a2
    561c:	00154513          	xori	a0,a0,1
    5620:	00000593          	li	a1,0
    5624:	f71ff06f          	j	5594 <__divdi3+0x10c>
    5628:	0c060c63          	beqz	a2,5700 <__divdi3+0x278>
    562c:	000107b7          	lui	a5,0x10
    5630:	2ef67c63          	bgeu	a2,a5,5928 <__divdi3+0x4a0>
    5634:	10063313          	sltiu	t1,a2,256
    5638:	00134313          	xori	t1,t1,1
    563c:	00331313          	slli	t1,t1,0x3
    5640:	006656b3          	srl	a3,a2,t1
    5644:	00001797          	auipc	a5,0x1
    5648:	ee078793          	addi	a5,a5,-288 # 6524 <__clz_tab>
    564c:	00d787b3          	add	a5,a5,a3
    5650:	0007c683          	lbu	a3,0(a5)
    5654:	02000793          	li	a5,32
    5658:	006686b3          	add	a3,a3,t1
    565c:	40d78eb3          	sub	t4,a5,a3
    5660:	0cd79463          	bne	a5,a3,5728 <__divdi3+0x2a0>
    5664:	40c586b3          	sub	a3,a1,a2
    5668:	01065313          	srli	t1,a2,0x10
    566c:	01061613          	slli	a2,a2,0x10
    5670:	01065613          	srli	a2,a2,0x10
    5674:	00100593          	li	a1,1
    5678:	0266d533          	divu	a0,a3,t1
    567c:	01075793          	srli	a5,a4,0x10
    5680:	0266f6b3          	remu	a3,a3,t1
    5684:	02c50e33          	mul	t3,a0,a2
    5688:	01069693          	slli	a3,a3,0x10
    568c:	00d7e7b3          	or	a5,a5,a3
    5690:	01c7fc63          	bgeu	a5,t3,56a8 <__divdi3+0x220>
    5694:	00f887b3          	add	a5,a7,a5
    5698:	fff50693          	addi	a3,a0,-1
    569c:	0117e463          	bltu	a5,a7,56a4 <__divdi3+0x21c>
    56a0:	2dc7e463          	bltu	a5,t3,5968 <__divdi3+0x4e0>
    56a4:	00068513          	mv	a0,a3
    56a8:	41c787b3          	sub	a5,a5,t3
    56ac:	0267d6b3          	divu	a3,a5,t1
    56b0:	01071713          	slli	a4,a4,0x10
    56b4:	01075713          	srli	a4,a4,0x10
    56b8:	0267f7b3          	remu	a5,a5,t1
    56bc:	02c68633          	mul	a2,a3,a2
    56c0:	01079793          	slli	a5,a5,0x10
    56c4:	00f76733          	or	a4,a4,a5
    56c8:	00c77e63          	bgeu	a4,a2,56e4 <__divdi3+0x25c>
    56cc:	00e88733          	add	a4,a7,a4
    56d0:	fff68793          	addi	a5,a3,-1
    56d4:	01176663          	bltu	a4,a7,56e0 <__divdi3+0x258>
    56d8:	ffe68693          	addi	a3,a3,-2
    56dc:	00c76463          	bltu	a4,a2,56e4 <__divdi3+0x25c>
    56e0:	00078693          	mv	a3,a5
    56e4:	01051513          	slli	a0,a0,0x10
    56e8:	00d56533          	or	a0,a0,a3
    56ec:	ea9ff06f          	j	5594 <__divdi3+0x10c>
    56f0:	10063793          	sltiu	a5,a2,256
    56f4:	0017c793          	xori	a5,a5,1
    56f8:	00379793          	slli	a5,a5,0x3
    56fc:	dddff06f          	j	54d8 <__divdi3+0x50>
    5700:	00000693          	li	a3,0
    5704:	00001797          	auipc	a5,0x1
    5708:	e2078793          	addi	a5,a5,-480 # 6524 <__clz_tab>
    570c:	00d787b3          	add	a5,a5,a3
    5710:	0007c683          	lbu	a3,0(a5)
    5714:	00000313          	li	t1,0
    5718:	02000793          	li	a5,32
    571c:	006686b3          	add	a3,a3,t1
    5720:	40d78eb3          	sub	t4,a5,a3
    5724:	f4d780e3          	beq	a5,a3,5664 <__divdi3+0x1dc>
    5728:	01d618b3          	sll	a7,a2,t4
    572c:	00d5de33          	srl	t3,a1,a3
    5730:	0108d313          	srli	t1,a7,0x10
    5734:	026e57b3          	divu	a5,t3,t1
    5738:	01089613          	slli	a2,a7,0x10
    573c:	01065613          	srli	a2,a2,0x10
    5740:	00d556b3          	srl	a3,a0,a3
    5744:	01d51733          	sll	a4,a0,t4
    5748:	01d595b3          	sll	a1,a1,t4
    574c:	00b6e6b3          	or	a3,a3,a1
    5750:	0106d593          	srli	a1,a3,0x10
    5754:	026e7e33          	remu	t3,t3,t1
    5758:	02f60533          	mul	a0,a2,a5
    575c:	010e1e13          	slli	t3,t3,0x10
    5760:	01c5e5b3          	or	a1,a1,t3
    5764:	00a5fe63          	bgeu	a1,a0,5780 <__divdi3+0x2f8>
    5768:	00b885b3          	add	a1,a7,a1
    576c:	fff78e13          	addi	t3,a5,-1
    5770:	1f15e463          	bltu	a1,a7,5958 <__divdi3+0x4d0>
    5774:	1ea5f263          	bgeu	a1,a0,5958 <__divdi3+0x4d0>
    5778:	ffe78793          	addi	a5,a5,-2
    577c:	011585b3          	add	a1,a1,a7
    5780:	40a585b3          	sub	a1,a1,a0
    5784:	0265d533          	divu	a0,a1,t1
    5788:	01069693          	slli	a3,a3,0x10
    578c:	0106d693          	srli	a3,a3,0x10
    5790:	0265f5b3          	remu	a1,a1,t1
    5794:	02a60e33          	mul	t3,a2,a0
    5798:	01059593          	slli	a1,a1,0x10
    579c:	00b6e6b3          	or	a3,a3,a1
    57a0:	01c6fe63          	bgeu	a3,t3,57bc <__divdi3+0x334>
    57a4:	00d886b3          	add	a3,a7,a3
    57a8:	fff50593          	addi	a1,a0,-1
    57ac:	1916ee63          	bltu	a3,a7,5948 <__divdi3+0x4c0>
    57b0:	19c6fc63          	bgeu	a3,t3,5948 <__divdi3+0x4c0>
    57b4:	ffe50513          	addi	a0,a0,-2
    57b8:	011686b3          	add	a3,a3,a7
    57bc:	01079593          	slli	a1,a5,0x10
    57c0:	41c686b3          	sub	a3,a3,t3
    57c4:	00a5e5b3          	or	a1,a1,a0
    57c8:	eb1ff06f          	j	5678 <__divdi3+0x1f0>
    57cc:	1006b793          	sltiu	a5,a3,256
    57d0:	0017c793          	xori	a5,a5,1
    57d4:	00379793          	slli	a5,a5,0x3
    57d8:	00f6d8b3          	srl	a7,a3,a5
    57dc:	00001717          	auipc	a4,0x1
    57e0:	d4870713          	addi	a4,a4,-696 # 6524 <__clz_tab>
    57e4:	01170733          	add	a4,a4,a7
    57e8:	00074703          	lbu	a4,0(a4)
    57ec:	02000313          	li	t1,32
    57f0:	00f70733          	add	a4,a4,a5
    57f4:	40e308b3          	sub	a7,t1,a4
    57f8:	e0e30ee3          	beq	t1,a4,5614 <__divdi3+0x18c>
    57fc:	00e65eb3          	srl	t4,a2,a4
    5800:	011696b3          	sll	a3,a3,a7
    5804:	00deeeb3          	or	t4,t4,a3
    5808:	00e5d333          	srl	t1,a1,a4
    580c:	010edf13          	srli	t5,t4,0x10
    5810:	03e357b3          	divu	a5,t1,t5
    5814:	010e9e13          	slli	t3,t4,0x10
    5818:	011595b3          	sll	a1,a1,a7
    581c:	010e5e13          	srli	t3,t3,0x10
    5820:	00e55733          	srl	a4,a0,a4
    5824:	00b76733          	or	a4,a4,a1
    5828:	01075693          	srli	a3,a4,0x10
    582c:	01161633          	sll	a2,a2,a7
    5830:	03e37333          	remu	t1,t1,t5
    5834:	02fe05b3          	mul	a1,t3,a5
    5838:	01031313          	slli	t1,t1,0x10
    583c:	0066e6b3          	or	a3,a3,t1
    5840:	00b6fe63          	bgeu	a3,a1,585c <__divdi3+0x3d4>
    5844:	00de86b3          	add	a3,t4,a3
    5848:	fff78313          	addi	t1,a5,-1
    584c:	11d6ea63          	bltu	a3,t4,5960 <__divdi3+0x4d8>
    5850:	10b6f863          	bgeu	a3,a1,5960 <__divdi3+0x4d8>
    5854:	ffe78793          	addi	a5,a5,-2
    5858:	01d686b3          	add	a3,a3,t4
    585c:	40b686b3          	sub	a3,a3,a1
    5860:	03e6d5b3          	divu	a1,a3,t5
    5864:	01071713          	slli	a4,a4,0x10
    5868:	01075713          	srli	a4,a4,0x10
    586c:	03e6f6b3          	remu	a3,a3,t5
    5870:	02be0333          	mul	t1,t3,a1
    5874:	01069693          	slli	a3,a3,0x10
    5878:	00d76733          	or	a4,a4,a3
    587c:	00677e63          	bgeu	a4,t1,5898 <__divdi3+0x410>
    5880:	00ee8733          	add	a4,t4,a4
    5884:	fff58693          	addi	a3,a1,-1
    5888:	0dd76463          	bltu	a4,t4,5950 <__divdi3+0x4c8>
    588c:	0c677263          	bgeu	a4,t1,5950 <__divdi3+0x4c8>
    5890:	ffe58593          	addi	a1,a1,-2
    5894:	01d70733          	add	a4,a4,t4
    5898:	01079793          	slli	a5,a5,0x10
    589c:	00010f37          	lui	t5,0x10
    58a0:	00b7e7b3          	or	a5,a5,a1
    58a4:	ffff0693          	addi	a3,t5,-1 # ffff <game+0x87df>
    58a8:	00d7f5b3          	and	a1,a5,a3
    58ac:	0107de13          	srli	t3,a5,0x10
    58b0:	00d676b3          	and	a3,a2,a3
    58b4:	01065613          	srli	a2,a2,0x10
    58b8:	02d58eb3          	mul	t4,a1,a3
    58bc:	40670733          	sub	a4,a4,t1
    58c0:	02de06b3          	mul	a3,t3,a3
    58c4:	010ed313          	srli	t1,t4,0x10
    58c8:	02c585b3          	mul	a1,a1,a2
    58cc:	00d585b3          	add	a1,a1,a3
    58d0:	00b305b3          	add	a1,t1,a1
    58d4:	02ce0e33          	mul	t3,t3,a2
    58d8:	00d5f463          	bgeu	a1,a3,58e0 <__divdi3+0x458>
    58dc:	01ee0e33          	add	t3,t3,t5
    58e0:	0105d693          	srli	a3,a1,0x10
    58e4:	01c686b3          	add	a3,a3,t3
    58e8:	02d76a63          	bltu	a4,a3,591c <__divdi3+0x494>
    58ec:	00d70863          	beq	a4,a3,58fc <__divdi3+0x474>
    58f0:	00078513          	mv	a0,a5
    58f4:	00000593          	li	a1,0
    58f8:	c9dff06f          	j	5594 <__divdi3+0x10c>
    58fc:	000106b7          	lui	a3,0x10
    5900:	fff68693          	addi	a3,a3,-1 # ffff <game+0x87df>
    5904:	00d5f733          	and	a4,a1,a3
    5908:	01071713          	slli	a4,a4,0x10
    590c:	00defeb3          	and	t4,t4,a3
    5910:	01151533          	sll	a0,a0,a7
    5914:	01d70733          	add	a4,a4,t4
    5918:	fce57ce3          	bgeu	a0,a4,58f0 <__divdi3+0x468>
    591c:	fff78513          	addi	a0,a5,-1
    5920:	00000593          	li	a1,0
    5924:	c71ff06f          	j	5594 <__divdi3+0x10c>
    5928:	010007b7          	lui	a5,0x1000
    592c:	04f67a63          	bgeu	a2,a5,5980 <__divdi3+0x4f8>
    5930:	01065693          	srli	a3,a2,0x10
    5934:	01000313          	li	t1,16
    5938:	d0dff06f          	j	5644 <__divdi3+0x1bc>
    593c:	00000593          	li	a1,0
    5940:	00100513          	li	a0,1
    5944:	c51ff06f          	j	5594 <__divdi3+0x10c>
    5948:	00058513          	mv	a0,a1
    594c:	e71ff06f          	j	57bc <__divdi3+0x334>
    5950:	00068593          	mv	a1,a3
    5954:	f45ff06f          	j	5898 <__divdi3+0x410>
    5958:	000e0793          	mv	a5,t3
    595c:	e25ff06f          	j	5780 <__divdi3+0x2f8>
    5960:	00030793          	mv	a5,t1
    5964:	ef9ff06f          	j	585c <__divdi3+0x3d4>
    5968:	ffe50513          	addi	a0,a0,-2
    596c:	011787b3          	add	a5,a5,a7
    5970:	d39ff06f          	j	56a8 <__divdi3+0x220>
    5974:	ffe50513          	addi	a0,a0,-2
    5978:	011787b3          	add	a5,a5,a7
    597c:	bd1ff06f          	j	554c <__divdi3+0xc4>
    5980:	01865693          	srli	a3,a2,0x18
    5984:	01800313          	li	t1,24
    5988:	cbdff06f          	j	5644 <__divdi3+0x1bc>

0000598c <__udivdi3>:
    598c:	00060813          	mv	a6,a2
    5990:	00050893          	mv	a7,a0
    5994:	00058713          	mv	a4,a1
    5998:	0e069263          	bnez	a3,5a7c <__udivdi3+0xf0>
    599c:	14c5f263          	bgeu	a1,a2,5ae0 <__udivdi3+0x154>
    59a0:	000107b7          	lui	a5,0x10
    59a4:	20f66263          	bltu	a2,a5,5ba8 <__udivdi3+0x21c>
    59a8:	010007b7          	lui	a5,0x1000
    59ac:	00f637b3          	sltu	a5,a2,a5
    59b0:	40f007b3          	neg	a5,a5
    59b4:	ff87f793          	andi	a5,a5,-8
    59b8:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe57a8>
    59bc:	00f65333          	srl	t1,a2,a5
    59c0:	00001697          	auipc	a3,0x1
    59c4:	b6468693          	addi	a3,a3,-1180 # 6524 <__clz_tab>
    59c8:	006686b3          	add	a3,a3,t1
    59cc:	0006c683          	lbu	a3,0(a3)
    59d0:	02000313          	li	t1,32
    59d4:	00f687b3          	add	a5,a3,a5
    59d8:	40f306b3          	sub	a3,t1,a5
    59dc:	00f30c63          	beq	t1,a5,59f4 <__udivdi3+0x68>
    59e0:	00d59733          	sll	a4,a1,a3
    59e4:	00f557b3          	srl	a5,a0,a5
    59e8:	00d61833          	sll	a6,a2,a3
    59ec:	00e7e733          	or	a4,a5,a4
    59f0:	00d518b3          	sll	a7,a0,a3
    59f4:	01085613          	srli	a2,a6,0x10
    59f8:	02c75533          	divu	a0,a4,a2
    59fc:	01081693          	slli	a3,a6,0x10
    5a00:	0106d693          	srli	a3,a3,0x10
    5a04:	0108d793          	srli	a5,a7,0x10
    5a08:	02c77733          	remu	a4,a4,a2
    5a0c:	02a685b3          	mul	a1,a3,a0
    5a10:	01071713          	slli	a4,a4,0x10
    5a14:	00e7e7b3          	or	a5,a5,a4
    5a18:	00b7fc63          	bgeu	a5,a1,5a30 <__udivdi3+0xa4>
    5a1c:	00f807b3          	add	a5,a6,a5
    5a20:	fff50713          	addi	a4,a0,-1
    5a24:	0107e463          	bltu	a5,a6,5a2c <__udivdi3+0xa0>
    5a28:	40b7e263          	bltu	a5,a1,5e2c <__udivdi3+0x4a0>
    5a2c:	00070513          	mv	a0,a4
    5a30:	40b787b3          	sub	a5,a5,a1
    5a34:	02c7d733          	divu	a4,a5,a2
    5a38:	01089893          	slli	a7,a7,0x10
    5a3c:	0108d893          	srli	a7,a7,0x10
    5a40:	02c7f7b3          	remu	a5,a5,a2
    5a44:	02e686b3          	mul	a3,a3,a4
    5a48:	01079793          	slli	a5,a5,0x10
    5a4c:	00f8e8b3          	or	a7,a7,a5
    5a50:	00d8fe63          	bgeu	a7,a3,5a6c <__udivdi3+0xe0>
    5a54:	011808b3          	add	a7,a6,a7
    5a58:	fff70793          	addi	a5,a4,-1
    5a5c:	0108e663          	bltu	a7,a6,5a68 <__udivdi3+0xdc>
    5a60:	ffe70713          	addi	a4,a4,-2
    5a64:	00d8e463          	bltu	a7,a3,5a6c <__udivdi3+0xe0>
    5a68:	00078713          	mv	a4,a5
    5a6c:	01051513          	slli	a0,a0,0x10
    5a70:	00e56533          	or	a0,a0,a4
    5a74:	00000593          	li	a1,0
    5a78:	00008067          	ret
    5a7c:	00d5f863          	bgeu	a1,a3,5a8c <__udivdi3+0x100>
    5a80:	00000593          	li	a1,0
    5a84:	00000513          	li	a0,0
    5a88:	00008067          	ret
    5a8c:	000107b7          	lui	a5,0x10
    5a90:	1ef6ea63          	bltu	a3,a5,5c84 <__udivdi3+0x2f8>
    5a94:	010007b7          	lui	a5,0x1000
    5a98:	00f6b7b3          	sltu	a5,a3,a5
    5a9c:	40f007b3          	neg	a5,a5
    5aa0:	ff87f793          	andi	a5,a5,-8
    5aa4:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe57a8>
    5aa8:	00f6d833          	srl	a6,a3,a5
    5aac:	00001717          	auipc	a4,0x1
    5ab0:	a7870713          	addi	a4,a4,-1416 # 6524 <__clz_tab>
    5ab4:	01070733          	add	a4,a4,a6
    5ab8:	00074703          	lbu	a4,0(a4)
    5abc:	02000893          	li	a7,32
    5ac0:	00f70733          	add	a4,a4,a5
    5ac4:	40e88833          	sub	a6,a7,a4
    5ac8:	1ee89663          	bne	a7,a4,5cb4 <__udivdi3+0x328>
    5acc:	32b6e463          	bltu	a3,a1,5df4 <__udivdi3+0x468>
    5ad0:	00c53533          	sltu	a0,a0,a2
    5ad4:	00154513          	xori	a0,a0,1
    5ad8:	00000593          	li	a1,0
    5adc:	00008067          	ret
    5ae0:	0c060c63          	beqz	a2,5bb8 <__udivdi3+0x22c>
    5ae4:	000107b7          	lui	a5,0x10
    5ae8:	2ef67c63          	bgeu	a2,a5,5de0 <__udivdi3+0x454>
    5aec:	10063713          	sltiu	a4,a2,256
    5af0:	00174713          	xori	a4,a4,1
    5af4:	00371713          	slli	a4,a4,0x3
    5af8:	00e656b3          	srl	a3,a2,a4
    5afc:	00001797          	auipc	a5,0x1
    5b00:	a2878793          	addi	a5,a5,-1496 # 6524 <__clz_tab>
    5b04:	00d787b3          	add	a5,a5,a3
    5b08:	0007c783          	lbu	a5,0(a5)
    5b0c:	02000693          	li	a3,32
    5b10:	00e787b3          	add	a5,a5,a4
    5b14:	40f68eb3          	sub	t4,a3,a5
    5b18:	0cf69463          	bne	a3,a5,5be0 <__udivdi3+0x254>
    5b1c:	40c587b3          	sub	a5,a1,a2
    5b20:	01065693          	srli	a3,a2,0x10
    5b24:	01061613          	slli	a2,a2,0x10
    5b28:	01065613          	srli	a2,a2,0x10
    5b2c:	00100593          	li	a1,1
    5b30:	02d7d533          	divu	a0,a5,a3
    5b34:	0108d713          	srli	a4,a7,0x10
    5b38:	02d7f7b3          	remu	a5,a5,a3
    5b3c:	02c50333          	mul	t1,a0,a2
    5b40:	01079793          	slli	a5,a5,0x10
    5b44:	00f767b3          	or	a5,a4,a5
    5b48:	0067fc63          	bgeu	a5,t1,5b60 <__udivdi3+0x1d4>
    5b4c:	00f807b3          	add	a5,a6,a5
    5b50:	fff50713          	addi	a4,a0,-1
    5b54:	0107e463          	bltu	a5,a6,5b5c <__udivdi3+0x1d0>
    5b58:	2c67e463          	bltu	a5,t1,5e20 <__udivdi3+0x494>
    5b5c:	00070513          	mv	a0,a4
    5b60:	406787b3          	sub	a5,a5,t1
    5b64:	02d7d733          	divu	a4,a5,a3
    5b68:	01089893          	slli	a7,a7,0x10
    5b6c:	0108d893          	srli	a7,a7,0x10
    5b70:	02d7f7b3          	remu	a5,a5,a3
    5b74:	02c70633          	mul	a2,a4,a2
    5b78:	01079793          	slli	a5,a5,0x10
    5b7c:	00f8e8b3          	or	a7,a7,a5
    5b80:	00c8fe63          	bgeu	a7,a2,5b9c <__udivdi3+0x210>
    5b84:	011808b3          	add	a7,a6,a7
    5b88:	fff70793          	addi	a5,a4,-1
    5b8c:	0108e663          	bltu	a7,a6,5b98 <__udivdi3+0x20c>
    5b90:	ffe70713          	addi	a4,a4,-2
    5b94:	00c8e463          	bltu	a7,a2,5b9c <__udivdi3+0x210>
    5b98:	00078713          	mv	a4,a5
    5b9c:	01051513          	slli	a0,a0,0x10
    5ba0:	00e56533          	or	a0,a0,a4
    5ba4:	00008067          	ret
    5ba8:	10063793          	sltiu	a5,a2,256
    5bac:	0017c793          	xori	a5,a5,1
    5bb0:	00379793          	slli	a5,a5,0x3
    5bb4:	e09ff06f          	j	59bc <__udivdi3+0x30>
    5bb8:	00000693          	li	a3,0
    5bbc:	00001797          	auipc	a5,0x1
    5bc0:	96878793          	addi	a5,a5,-1688 # 6524 <__clz_tab>
    5bc4:	00d787b3          	add	a5,a5,a3
    5bc8:	0007c783          	lbu	a5,0(a5)
    5bcc:	00000713          	li	a4,0
    5bd0:	02000693          	li	a3,32
    5bd4:	00e787b3          	add	a5,a5,a4
    5bd8:	40f68eb3          	sub	t4,a3,a5
    5bdc:	f4f680e3          	beq	a3,a5,5b1c <__udivdi3+0x190>
    5be0:	01d61833          	sll	a6,a2,t4
    5be4:	00f5d333          	srl	t1,a1,a5
    5be8:	01085693          	srli	a3,a6,0x10
    5bec:	02d35e33          	divu	t3,t1,a3
    5bf0:	01081613          	slli	a2,a6,0x10
    5bf4:	01d595b3          	sll	a1,a1,t4
    5bf8:	01065613          	srli	a2,a2,0x10
    5bfc:	00f557b3          	srl	a5,a0,a5
    5c00:	00b7e7b3          	or	a5,a5,a1
    5c04:	0107d713          	srli	a4,a5,0x10
    5c08:	01d518b3          	sll	a7,a0,t4
    5c0c:	02d37333          	remu	t1,t1,a3
    5c10:	03c605b3          	mul	a1,a2,t3
    5c14:	01031313          	slli	t1,t1,0x10
    5c18:	00676733          	or	a4,a4,t1
    5c1c:	00b77e63          	bgeu	a4,a1,5c38 <__udivdi3+0x2ac>
    5c20:	00e80733          	add	a4,a6,a4
    5c24:	fffe0513          	addi	a0,t3,-1
    5c28:	1f076463          	bltu	a4,a6,5e10 <__udivdi3+0x484>
    5c2c:	1eb77263          	bgeu	a4,a1,5e10 <__udivdi3+0x484>
    5c30:	ffee0e13          	addi	t3,t3,-2
    5c34:	01070733          	add	a4,a4,a6
    5c38:	40b70733          	sub	a4,a4,a1
    5c3c:	02d75533          	divu	a0,a4,a3
    5c40:	01079793          	slli	a5,a5,0x10
    5c44:	0107d793          	srli	a5,a5,0x10
    5c48:	02d77733          	remu	a4,a4,a3
    5c4c:	02a60333          	mul	t1,a2,a0
    5c50:	01071713          	slli	a4,a4,0x10
    5c54:	00e7e7b3          	or	a5,a5,a4
    5c58:	0067fe63          	bgeu	a5,t1,5c74 <__udivdi3+0x2e8>
    5c5c:	00f807b3          	add	a5,a6,a5
    5c60:	fff50713          	addi	a4,a0,-1
    5c64:	1907ee63          	bltu	a5,a6,5e00 <__udivdi3+0x474>
    5c68:	1867fc63          	bgeu	a5,t1,5e00 <__udivdi3+0x474>
    5c6c:	ffe50513          	addi	a0,a0,-2
    5c70:	010787b3          	add	a5,a5,a6
    5c74:	010e1593          	slli	a1,t3,0x10
    5c78:	406787b3          	sub	a5,a5,t1
    5c7c:	00a5e5b3          	or	a1,a1,a0
    5c80:	eb1ff06f          	j	5b30 <__udivdi3+0x1a4>
    5c84:	1006b793          	sltiu	a5,a3,256
    5c88:	0017c793          	xori	a5,a5,1
    5c8c:	00379793          	slli	a5,a5,0x3
    5c90:	00f6d833          	srl	a6,a3,a5
    5c94:	00001717          	auipc	a4,0x1
    5c98:	89070713          	addi	a4,a4,-1904 # 6524 <__clz_tab>
    5c9c:	01070733          	add	a4,a4,a6
    5ca0:	00074703          	lbu	a4,0(a4)
    5ca4:	02000893          	li	a7,32
    5ca8:	00f70733          	add	a4,a4,a5
    5cac:	40e88833          	sub	a6,a7,a4
    5cb0:	e0e88ee3          	beq	a7,a4,5acc <__udivdi3+0x140>
    5cb4:	00e65e33          	srl	t3,a2,a4
    5cb8:	010696b3          	sll	a3,a3,a6
    5cbc:	00de6e33          	or	t3,t3,a3
    5cc0:	00e5d8b3          	srl	a7,a1,a4
    5cc4:	010e5e93          	srli	t4,t3,0x10
    5cc8:	03d8d7b3          	divu	a5,a7,t4
    5ccc:	010e1313          	slli	t1,t3,0x10
    5cd0:	010595b3          	sll	a1,a1,a6
    5cd4:	01035313          	srli	t1,t1,0x10
    5cd8:	00e55733          	srl	a4,a0,a4
    5cdc:	00b76733          	or	a4,a4,a1
    5ce0:	01075693          	srli	a3,a4,0x10
    5ce4:	01061633          	sll	a2,a2,a6
    5ce8:	03d8f8b3          	remu	a7,a7,t4
    5cec:	02f305b3          	mul	a1,t1,a5
    5cf0:	01089893          	slli	a7,a7,0x10
    5cf4:	0116e6b3          	or	a3,a3,a7
    5cf8:	00b6fe63          	bgeu	a3,a1,5d14 <__udivdi3+0x388>
    5cfc:	00de06b3          	add	a3,t3,a3
    5d00:	fff78893          	addi	a7,a5,-1
    5d04:	11c6ea63          	bltu	a3,t3,5e18 <__udivdi3+0x48c>
    5d08:	10b6f863          	bgeu	a3,a1,5e18 <__udivdi3+0x48c>
    5d0c:	ffe78793          	addi	a5,a5,-2
    5d10:	01c686b3          	add	a3,a3,t3
    5d14:	40b686b3          	sub	a3,a3,a1
    5d18:	03d6d5b3          	divu	a1,a3,t4
    5d1c:	01071713          	slli	a4,a4,0x10
    5d20:	01075713          	srli	a4,a4,0x10
    5d24:	03d6f6b3          	remu	a3,a3,t4
    5d28:	02b308b3          	mul	a7,t1,a1
    5d2c:	01069693          	slli	a3,a3,0x10
    5d30:	00d76733          	or	a4,a4,a3
    5d34:	01177e63          	bgeu	a4,a7,5d50 <__udivdi3+0x3c4>
    5d38:	00ee0733          	add	a4,t3,a4
    5d3c:	fff58693          	addi	a3,a1,-1
    5d40:	0dc76463          	bltu	a4,t3,5e08 <__udivdi3+0x47c>
    5d44:	0d177263          	bgeu	a4,a7,5e08 <__udivdi3+0x47c>
    5d48:	ffe58593          	addi	a1,a1,-2
    5d4c:	01c70733          	add	a4,a4,t3
    5d50:	01079793          	slli	a5,a5,0x10
    5d54:	00010eb7          	lui	t4,0x10
    5d58:	00b7e7b3          	or	a5,a5,a1
    5d5c:	fffe8693          	addi	a3,t4,-1 # ffff <game+0x87df>
    5d60:	00d7f5b3          	and	a1,a5,a3
    5d64:	0107d313          	srli	t1,a5,0x10
    5d68:	00d676b3          	and	a3,a2,a3
    5d6c:	01065613          	srli	a2,a2,0x10
    5d70:	02d58e33          	mul	t3,a1,a3
    5d74:	41170733          	sub	a4,a4,a7
    5d78:	02d306b3          	mul	a3,t1,a3
    5d7c:	010e5893          	srli	a7,t3,0x10
    5d80:	02c585b3          	mul	a1,a1,a2
    5d84:	00d585b3          	add	a1,a1,a3
    5d88:	00b885b3          	add	a1,a7,a1
    5d8c:	02c30333          	mul	t1,t1,a2
    5d90:	00d5f463          	bgeu	a1,a3,5d98 <__udivdi3+0x40c>
    5d94:	01d30333          	add	t1,t1,t4
    5d98:	0105d693          	srli	a3,a1,0x10
    5d9c:	006686b3          	add	a3,a3,t1
    5da0:	02d76a63          	bltu	a4,a3,5dd4 <__udivdi3+0x448>
    5da4:	00d70863          	beq	a4,a3,5db4 <__udivdi3+0x428>
    5da8:	00078513          	mv	a0,a5
    5dac:	00000593          	li	a1,0
    5db0:	00008067          	ret
    5db4:	000106b7          	lui	a3,0x10
    5db8:	fff68693          	addi	a3,a3,-1 # ffff <game+0x87df>
    5dbc:	00d5f733          	and	a4,a1,a3
    5dc0:	01071713          	slli	a4,a4,0x10
    5dc4:	00de7e33          	and	t3,t3,a3
    5dc8:	01051533          	sll	a0,a0,a6
    5dcc:	01c70733          	add	a4,a4,t3
    5dd0:	fce57ce3          	bgeu	a0,a4,5da8 <__udivdi3+0x41c>
    5dd4:	fff78513          	addi	a0,a5,-1
    5dd8:	00000593          	li	a1,0
    5ddc:	00008067          	ret
    5de0:	010007b7          	lui	a5,0x1000
    5de4:	04f67a63          	bgeu	a2,a5,5e38 <__udivdi3+0x4ac>
    5de8:	01065693          	srli	a3,a2,0x10
    5dec:	01000713          	li	a4,16
    5df0:	d0dff06f          	j	5afc <__udivdi3+0x170>
    5df4:	00000593          	li	a1,0
    5df8:	00100513          	li	a0,1
    5dfc:	00008067          	ret
    5e00:	00070513          	mv	a0,a4
    5e04:	e71ff06f          	j	5c74 <__udivdi3+0x2e8>
    5e08:	00068593          	mv	a1,a3
    5e0c:	f45ff06f          	j	5d50 <__udivdi3+0x3c4>
    5e10:	00050e13          	mv	t3,a0
    5e14:	e25ff06f          	j	5c38 <__udivdi3+0x2ac>
    5e18:	00088793          	mv	a5,a7
    5e1c:	ef9ff06f          	j	5d14 <__udivdi3+0x388>
    5e20:	ffe50513          	addi	a0,a0,-2
    5e24:	010787b3          	add	a5,a5,a6
    5e28:	d39ff06f          	j	5b60 <__udivdi3+0x1d4>
    5e2c:	ffe50513          	addi	a0,a0,-2
    5e30:	010787b3          	add	a5,a5,a6
    5e34:	bfdff06f          	j	5a30 <__udivdi3+0xa4>
    5e38:	01865693          	srli	a3,a2,0x18
    5e3c:	01800713          	li	a4,24
    5e40:	cbdff06f          	j	5afc <__udivdi3+0x170>

00005e44 <__umoddi3>:
    5e44:	00060813          	mv	a6,a2
    5e48:	00050893          	mv	a7,a0
    5e4c:	00058313          	mv	t1,a1
    5e50:	00058713          	mv	a4,a1
    5e54:	0c069a63          	bnez	a3,5f28 <__umoddi3+0xe4>
    5e58:	12c5fe63          	bgeu	a1,a2,5f94 <__umoddi3+0x150>
    5e5c:	000107b7          	lui	a5,0x10
    5e60:	1ef66063          	bltu	a2,a5,6040 <__umoddi3+0x1fc>
    5e64:	010007b7          	lui	a5,0x1000
    5e68:	00f637b3          	sltu	a5,a2,a5
    5e6c:	40f007b3          	neg	a5,a5
    5e70:	ff87f793          	andi	a5,a5,-8
    5e74:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe57a8>
    5e78:	00f65333          	srl	t1,a2,a5
    5e7c:	00000697          	auipc	a3,0x0
    5e80:	6a868693          	addi	a3,a3,1704 # 6524 <__clz_tab>
    5e84:	006686b3          	add	a3,a3,t1
    5e88:	0006c683          	lbu	a3,0(a3)
    5e8c:	02000313          	li	t1,32
    5e90:	00f687b3          	add	a5,a3,a5
    5e94:	40f306b3          	sub	a3,t1,a5
    5e98:	00f30c63          	beq	t1,a5,5eb0 <__umoddi3+0x6c>
    5e9c:	00d59733          	sll	a4,a1,a3
    5ea0:	00f557b3          	srl	a5,a0,a5
    5ea4:	00d61833          	sll	a6,a2,a3
    5ea8:	00e7e733          	or	a4,a5,a4
    5eac:	00d518b3          	sll	a7,a0,a3
    5eb0:	01085593          	srli	a1,a6,0x10
    5eb4:	02b75633          	divu	a2,a4,a1
    5eb8:	01081313          	slli	t1,a6,0x10
    5ebc:	01035313          	srli	t1,t1,0x10
    5ec0:	0108d793          	srli	a5,a7,0x10
    5ec4:	02b77733          	remu	a4,a4,a1
    5ec8:	02660633          	mul	a2,a2,t1
    5ecc:	01071713          	slli	a4,a4,0x10
    5ed0:	00e7e7b3          	or	a5,a5,a4
    5ed4:	00c7f863          	bgeu	a5,a2,5ee4 <__umoddi3+0xa0>
    5ed8:	00f807b3          	add	a5,a6,a5
    5edc:	0107e463          	bltu	a5,a6,5ee4 <__umoddi3+0xa0>
    5ee0:	3cc7e463          	bltu	a5,a2,62a8 <__umoddi3+0x464>
    5ee4:	40c787b3          	sub	a5,a5,a2
    5ee8:	02b7d733          	divu	a4,a5,a1
    5eec:	01089513          	slli	a0,a7,0x10
    5ef0:	01055513          	srli	a0,a0,0x10
    5ef4:	02b7f7b3          	remu	a5,a5,a1
    5ef8:	02670733          	mul	a4,a4,t1
    5efc:	01079793          	slli	a5,a5,0x10
    5f00:	00f56533          	or	a0,a0,a5
    5f04:	00e57a63          	bgeu	a0,a4,5f18 <__umoddi3+0xd4>
    5f08:	00a80533          	add	a0,a6,a0
    5f0c:	01056663          	bltu	a0,a6,5f18 <__umoddi3+0xd4>
    5f10:	00e57463          	bgeu	a0,a4,5f18 <__umoddi3+0xd4>
    5f14:	01050533          	add	a0,a0,a6
    5f18:	40e50533          	sub	a0,a0,a4
    5f1c:	00d55533          	srl	a0,a0,a3
    5f20:	00000593          	li	a1,0
    5f24:	00008067          	ret
    5f28:	00d5f463          	bgeu	a1,a3,5f30 <__umoddi3+0xec>
    5f2c:	00008067          	ret
    5f30:	000107b7          	lui	a5,0x10
    5f34:	1cf6e863          	bltu	a3,a5,6104 <__umoddi3+0x2c0>
    5f38:	010007b7          	lui	a5,0x1000
    5f3c:	00f6b7b3          	sltu	a5,a3,a5
    5f40:	40f007b3          	neg	a5,a5
    5f44:	ff87f793          	andi	a5,a5,-8
    5f48:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe57a8>
    5f4c:	00f6d833          	srl	a6,a3,a5
    5f50:	00000717          	auipc	a4,0x0
    5f54:	5d470713          	addi	a4,a4,1492 # 6524 <__clz_tab>
    5f58:	01070733          	add	a4,a4,a6
    5f5c:	00074703          	lbu	a4,0(a4)
    5f60:	02000e13          	li	t3,32
    5f64:	00f70733          	add	a4,a4,a5
    5f68:	40ee0833          	sub	a6,t3,a4
    5f6c:	1cee1463          	bne	t3,a4,6134 <__umoddi3+0x2f0>
    5f70:	00b6e463          	bltu	a3,a1,5f78 <__umoddi3+0x134>
    5f74:	00c56a63          	bltu	a0,a2,5f88 <__umoddi3+0x144>
    5f78:	40c508b3          	sub	a7,a0,a2
    5f7c:	40d586b3          	sub	a3,a1,a3
    5f80:	01153333          	sltu	t1,a0,a7
    5f84:	40668333          	sub	t1,a3,t1
    5f88:	00088513          	mv	a0,a7
    5f8c:	00030593          	mv	a1,t1
    5f90:	00008067          	ret
    5f94:	0a060e63          	beqz	a2,6050 <__umoddi3+0x20c>
    5f98:	000107b7          	lui	a5,0x10
    5f9c:	2ef67463          	bgeu	a2,a5,6284 <__umoddi3+0x440>
    5fa0:	10063713          	sltiu	a4,a2,256
    5fa4:	00174713          	xori	a4,a4,1
    5fa8:	00371713          	slli	a4,a4,0x3
    5fac:	00e656b3          	srl	a3,a2,a4
    5fb0:	00000797          	auipc	a5,0x0
    5fb4:	57478793          	addi	a5,a5,1396 # 6524 <__clz_tab>
    5fb8:	00d787b3          	add	a5,a5,a3
    5fbc:	0007c783          	lbu	a5,0(a5)
    5fc0:	02000313          	li	t1,32
    5fc4:	00e787b3          	add	a5,a5,a4
    5fc8:	40f306b3          	sub	a3,t1,a5
    5fcc:	0af31663          	bne	t1,a5,6078 <__umoddi3+0x234>
    5fd0:	40c58733          	sub	a4,a1,a2
    5fd4:	01065313          	srli	t1,a2,0x10
    5fd8:	01061613          	slli	a2,a2,0x10
    5fdc:	01065613          	srli	a2,a2,0x10
    5fe0:	026755b3          	divu	a1,a4,t1
    5fe4:	0108d793          	srli	a5,a7,0x10
    5fe8:	02677733          	remu	a4,a4,t1
    5fec:	02c585b3          	mul	a1,a1,a2
    5ff0:	01071713          	slli	a4,a4,0x10
    5ff4:	00e7e7b3          	or	a5,a5,a4
    5ff8:	00b7fa63          	bgeu	a5,a1,600c <__umoddi3+0x1c8>
    5ffc:	00f807b3          	add	a5,a6,a5
    6000:	0107e663          	bltu	a5,a6,600c <__umoddi3+0x1c8>
    6004:	00b7f463          	bgeu	a5,a1,600c <__umoddi3+0x1c8>
    6008:	010787b3          	add	a5,a5,a6
    600c:	40b787b3          	sub	a5,a5,a1
    6010:	0267d733          	divu	a4,a5,t1
    6014:	01089893          	slli	a7,a7,0x10
    6018:	0108d893          	srli	a7,a7,0x10
    601c:	0267f7b3          	remu	a5,a5,t1
    6020:	02c70733          	mul	a4,a4,a2
    6024:	01079513          	slli	a0,a5,0x10
    6028:	00a8e533          	or	a0,a7,a0
    602c:	ece56ee3          	bltu	a0,a4,5f08 <__umoddi3+0xc4>
    6030:	40e50533          	sub	a0,a0,a4
    6034:	00d55533          	srl	a0,a0,a3
    6038:	00000593          	li	a1,0
    603c:	00008067          	ret
    6040:	10063793          	sltiu	a5,a2,256
    6044:	0017c793          	xori	a5,a5,1
    6048:	00379793          	slli	a5,a5,0x3
    604c:	e2dff06f          	j	5e78 <__umoddi3+0x34>
    6050:	00000693          	li	a3,0
    6054:	00000797          	auipc	a5,0x0
    6058:	4d078793          	addi	a5,a5,1232 # 6524 <__clz_tab>
    605c:	00d787b3          	add	a5,a5,a3
    6060:	0007c783          	lbu	a5,0(a5)
    6064:	00000713          	li	a4,0
    6068:	02000313          	li	t1,32
    606c:	00e787b3          	add	a5,a5,a4
    6070:	40f306b3          	sub	a3,t1,a5
    6074:	f4f30ee3          	beq	t1,a5,5fd0 <__umoddi3+0x18c>
    6078:	00d61833          	sll	a6,a2,a3
    607c:	00f5de33          	srl	t3,a1,a5
    6080:	01085313          	srli	t1,a6,0x10
    6084:	026e5eb3          	divu	t4,t3,t1
    6088:	01081613          	slli	a2,a6,0x10
    608c:	00d595b3          	sll	a1,a1,a3
    6090:	00f55733          	srl	a4,a0,a5
    6094:	01065613          	srli	a2,a2,0x10
    6098:	00b76733          	or	a4,a4,a1
    609c:	01075793          	srli	a5,a4,0x10
    60a0:	00d518b3          	sll	a7,a0,a3
    60a4:	026e7e33          	remu	t3,t3,t1
    60a8:	02ce85b3          	mul	a1,t4,a2
    60ac:	010e1e13          	slli	t3,t3,0x10
    60b0:	01c7e7b3          	or	a5,a5,t3
    60b4:	00b7fa63          	bgeu	a5,a1,60c8 <__umoddi3+0x284>
    60b8:	00f807b3          	add	a5,a6,a5
    60bc:	0107e663          	bltu	a5,a6,60c8 <__umoddi3+0x284>
    60c0:	00b7f463          	bgeu	a5,a1,60c8 <__umoddi3+0x284>
    60c4:	010787b3          	add	a5,a5,a6
    60c8:	40b787b3          	sub	a5,a5,a1
    60cc:	0267d5b3          	divu	a1,a5,t1
    60d0:	01071713          	slli	a4,a4,0x10
    60d4:	01075713          	srli	a4,a4,0x10
    60d8:	0267f7b3          	remu	a5,a5,t1
    60dc:	02c585b3          	mul	a1,a1,a2
    60e0:	01079793          	slli	a5,a5,0x10
    60e4:	00f76733          	or	a4,a4,a5
    60e8:	00b77a63          	bgeu	a4,a1,60fc <__umoddi3+0x2b8>
    60ec:	00e80733          	add	a4,a6,a4
    60f0:	01076663          	bltu	a4,a6,60fc <__umoddi3+0x2b8>
    60f4:	00b77463          	bgeu	a4,a1,60fc <__umoddi3+0x2b8>
    60f8:	01070733          	add	a4,a4,a6
    60fc:	40b70733          	sub	a4,a4,a1
    6100:	ee1ff06f          	j	5fe0 <__umoddi3+0x19c>
    6104:	1006b793          	sltiu	a5,a3,256
    6108:	0017c793          	xori	a5,a5,1
    610c:	00379793          	slli	a5,a5,0x3
    6110:	00f6d833          	srl	a6,a3,a5
    6114:	00000717          	auipc	a4,0x0
    6118:	41070713          	addi	a4,a4,1040 # 6524 <__clz_tab>
    611c:	01070733          	add	a4,a4,a6
    6120:	00074703          	lbu	a4,0(a4)
    6124:	02000e13          	li	t3,32
    6128:	00f70733          	add	a4,a4,a5
    612c:	40ee0833          	sub	a6,t3,a4
    6130:	e4ee00e3          	beq	t3,a4,5f70 <__umoddi3+0x12c>
    6134:	010696b3          	sll	a3,a3,a6
    6138:	00e658b3          	srl	a7,a2,a4
    613c:	00d8e8b3          	or	a7,a7,a3
    6140:	00e5de33          	srl	t3,a1,a4
    6144:	0108df13          	srli	t5,a7,0x10
    6148:	03ee57b3          	divu	a5,t3,t5
    614c:	01089e93          	slli	t4,a7,0x10
    6150:	010ede93          	srli	t4,t4,0x10
    6154:	00e556b3          	srl	a3,a0,a4
    6158:	01051333          	sll	t1,a0,a6
    615c:	010595b3          	sll	a1,a1,a6
    6160:	00b6e5b3          	or	a1,a3,a1
    6164:	0105d693          	srli	a3,a1,0x10
    6168:	01061633          	sll	a2,a2,a6
    616c:	03ee7e33          	remu	t3,t3,t5
    6170:	02fe8533          	mul	a0,t4,a5
    6174:	010e1e13          	slli	t3,t3,0x10
    6178:	01c6e6b3          	or	a3,a3,t3
    617c:	00a6fe63          	bgeu	a3,a0,6198 <__umoddi3+0x354>
    6180:	00d886b3          	add	a3,a7,a3
    6184:	fff78e13          	addi	t3,a5,-1
    6188:	1116ec63          	bltu	a3,a7,62a0 <__umoddi3+0x45c>
    618c:	10a6fa63          	bgeu	a3,a0,62a0 <__umoddi3+0x45c>
    6190:	ffe78793          	addi	a5,a5,-2
    6194:	011686b3          	add	a3,a3,a7
    6198:	40a686b3          	sub	a3,a3,a0
    619c:	03e6d533          	divu	a0,a3,t5
    61a0:	01059593          	slli	a1,a1,0x10
    61a4:	0105d593          	srli	a1,a1,0x10
    61a8:	03e6f6b3          	remu	a3,a3,t5
    61ac:	02ae8eb3          	mul	t4,t4,a0
    61b0:	01069693          	slli	a3,a3,0x10
    61b4:	00d5e5b3          	or	a1,a1,a3
    61b8:	01d5fe63          	bgeu	a1,t4,61d4 <__umoddi3+0x390>
    61bc:	00b885b3          	add	a1,a7,a1
    61c0:	fff50693          	addi	a3,a0,-1
    61c4:	0d15ea63          	bltu	a1,a7,6298 <__umoddi3+0x454>
    61c8:	0dd5f863          	bgeu	a1,t4,6298 <__umoddi3+0x454>
    61cc:	ffe50513          	addi	a0,a0,-2
    61d0:	011585b3          	add	a1,a1,a7
    61d4:	01079693          	slli	a3,a5,0x10
    61d8:	000102b7          	lui	t0,0x10
    61dc:	00a6e6b3          	or	a3,a3,a0
    61e0:	fff28513          	addi	a0,t0,-1 # ffff <game+0x87df>
    61e4:	00a6fe33          	and	t3,a3,a0
    61e8:	01065f93          	srli	t6,a2,0x10
    61ec:	0106d693          	srli	a3,a3,0x10
    61f0:	00a67533          	and	a0,a2,a0
    61f4:	02ae0f33          	mul	t5,t3,a0
    61f8:	41d585b3          	sub	a1,a1,t4
    61fc:	02a68533          	mul	a0,a3,a0
    6200:	010f5793          	srli	a5,t5,0x10
    6204:	03fe0e33          	mul	t3,t3,t6
    6208:	00ae0e33          	add	t3,t3,a0
    620c:	01c787b3          	add	a5,a5,t3
    6210:	03f686b3          	mul	a3,a3,t6
    6214:	00a7f463          	bgeu	a5,a0,621c <__umoddi3+0x3d8>
    6218:	005686b3          	add	a3,a3,t0
    621c:	00010eb7          	lui	t4,0x10
    6220:	fffe8e93          	addi	t4,t4,-1 # ffff <game+0x87df>
    6224:	01d7f533          	and	a0,a5,t4
    6228:	0107de13          	srli	t3,a5,0x10
    622c:	01051513          	slli	a0,a0,0x10
    6230:	01df7f33          	and	t5,t5,t4
    6234:	00de07b3          	add	a5,t3,a3
    6238:	01e50533          	add	a0,a0,t5
    623c:	02f5e863          	bltu	a1,a5,626c <__umoddi3+0x428>
    6240:	02f58463          	beq	a1,a5,6268 <__umoddi3+0x424>
    6244:	40a30533          	sub	a0,t1,a0
    6248:	00a33333          	sltu	t1,t1,a0
    624c:	40f585b3          	sub	a1,a1,a5
    6250:	406585b3          	sub	a1,a1,t1
    6254:	00e59733          	sll	a4,a1,a4
    6258:	01055533          	srl	a0,a0,a6
    625c:	00a76533          	or	a0,a4,a0
    6260:	0105d5b3          	srl	a1,a1,a6
    6264:	00008067          	ret
    6268:	fca37ee3          	bgeu	t1,a0,6244 <__umoddi3+0x400>
    626c:	40c50633          	sub	a2,a0,a2
    6270:	00c53533          	sltu	a0,a0,a2
    6274:	011508b3          	add	a7,a0,a7
    6278:	411787b3          	sub	a5,a5,a7
    627c:	00060513          	mv	a0,a2
    6280:	fc5ff06f          	j	6244 <__umoddi3+0x400>
    6284:	010007b7          	lui	a5,0x1000
    6288:	02f67463          	bgeu	a2,a5,62b0 <__umoddi3+0x46c>
    628c:	01065693          	srli	a3,a2,0x10
    6290:	01000713          	li	a4,16
    6294:	d1dff06f          	j	5fb0 <__umoddi3+0x16c>
    6298:	00068513          	mv	a0,a3
    629c:	f39ff06f          	j	61d4 <__umoddi3+0x390>
    62a0:	000e0793          	mv	a5,t3
    62a4:	ef5ff06f          	j	6198 <__umoddi3+0x354>
    62a8:	010787b3          	add	a5,a5,a6
    62ac:	c39ff06f          	j	5ee4 <__umoddi3+0xa0>
    62b0:	01865693          	srli	a3,a2,0x18
    62b4:	01800713          	li	a4,24
    62b8:	cf9ff06f          	j	5fb0 <__umoddi3+0x16c>
