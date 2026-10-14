
C:\Users\jinch\OneDrive\Competition\FPGA\Engine\build\platform_software\soc_game_live\soc_game_live.elf:     file format elf32-littleriscv


Disassembly of section .init:

00001000 <_start>:
    1000:	00006197          	auipc	gp,0x6
    1004:	78018193          	addi	gp,gp,1920 # 7780 <__global_pointer$>

00001008 <init>:
    1008:	0001e117          	auipc	sp,0x1e
    100c:	59810113          	addi	sp,sp,1432 # 1f5a0 <__freertos_irq_stack_top>
    1010:	00006517          	auipc	a0,0x6
    1014:	abc50513          	addi	a0,a0,-1348 # 6acc <sine>
    1018:	00006597          	auipc	a1,0x6
    101c:	ab458593          	addi	a1,a1,-1356 # 6acc <sine>
    1020:	82418613          	addi	a2,gp,-2012 # 6fa4 <__bss_start>
    1024:	00c5fc63          	bgeu	a1,a2,103c <init+0x34>
    1028:	00052283          	lw	t0,0(a0)
    102c:	0055a023          	sw	t0,0(a1)
    1030:	00450513          	addi	a0,a0,4
    1034:	00458593          	addi	a1,a1,4
    1038:	fec5e8e3          	bltu	a1,a2,1028 <init+0x20>
    103c:	82418513          	addi	a0,gp,-2012 # 6fa4 <__bss_start>
    1040:	0001d597          	auipc	a1,0x1d
    1044:	56058593          	addi	a1,a1,1376 # 1e5a0 <_end>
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
    1068:	00000513          	li	a0,0
    106c:	5ad0306f          	j	4e18 <game_run>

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
    1224:	345f0f13          	addi	t5,t5,837 # 32474345 <__freertos_irq_stack_top+0x32454da5>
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
    13e4:	03178793          	addi	a5,a5,49 # 44535031 <__freertos_irq_stack_top+0x44515a91>
    13e8:	0cf51a63          	bne	a0,a5,14bc <display_configure+0xe4>
    13ec:	00482883          	lw	a7,4(a6) # 8004 <__global_pointer$+0x884>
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
    1518:	0287a703          	lw	a4,40(a5) # 30028 <__freertos_irq_stack_top+0x10a88>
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
    1730:	ffe88313          	addi	t1,a7,-2 # fffe <game+0x3aa6>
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
    1790:	0dc72683          	lw	a3,220(a4) # 500dc <__freertos_irq_stack_top+0x30b3c>
    1794:	02000793          	li	a5,32
    1798:	ffd00513          	li	a0,-3
    179c:	04f69a63          	bne	a3,a5,17f0 <validate+0x104>
    17a0:	00462783          	lw	a5,4(a2)
    17a4:	fff00513          	li	a0,-1
    17a8:	04079463          	bnez	a5,17f0 <validate+0x104>
    17ac:	00072683          	lw	a3,0(a4)
    17b0:	324747b7          	lui	a5,0x32474
    17b4:	34578793          	addi	a5,a5,837 # 32474345 <__freertos_irq_stack_top+0x32454da5>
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
    1840:	00578793          	addi	a5,a5,5 # 50005 <__freertos_irq_stack_top+0x30a65>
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

00001a30 <engine_build_tiles>:
    1a30:	fb010113          	addi	sp,sp,-80
    1a34:	03712623          	sw	s7,44(sp)
    1a38:	00070b93          	mv	s7,a4
    1a3c:	06012703          	lw	a4,96(sp)
    1a40:	03612823          	sw	s6,48(sp)
    1a44:	03812423          	sw	s8,40(sp)
    1a48:	01b12e23          	sw	s11,28(sp)
    1a4c:	04112623          	sw	ra,76(sp)
    1a50:	04812423          	sw	s0,72(sp)
    1a54:	04912223          	sw	s1,68(sp)
    1a58:	05212023          	sw	s2,64(sp)
    1a5c:	03312e23          	sw	s3,60(sp)
    1a60:	03412c23          	sw	s4,56(sp)
    1a64:	03512a23          	sw	s5,52(sp)
    1a68:	03912223          	sw	s9,36(sp)
    1a6c:	03a12023          	sw	s10,32(sp)
    1a70:	00a12023          	sw	a0,0(sp)
    1a74:	00b12223          	sw	a1,4(sp)
    1a78:	00078c13          	mv	s8,a5
    1a7c:	05812b03          	lw	s6,88(sp)
    1a80:	05c12783          	lw	a5,92(sp)
    1a84:	06412d83          	lw	s11,100(sp)
    1a88:	04071263          	bnez	a4,1acc <engine_build_tiles+0x9c>
    1a8c:	ffe00513          	li	a0,-2
    1a90:	04c12083          	lw	ra,76(sp)
    1a94:	04812403          	lw	s0,72(sp)
    1a98:	04412483          	lw	s1,68(sp)
    1a9c:	04012903          	lw	s2,64(sp)
    1aa0:	03c12983          	lw	s3,60(sp)
    1aa4:	03812a03          	lw	s4,56(sp)
    1aa8:	03412a83          	lw	s5,52(sp)
    1aac:	03012b03          	lw	s6,48(sp)
    1ab0:	02c12b83          	lw	s7,44(sp)
    1ab4:	02812c03          	lw	s8,40(sp)
    1ab8:	02412c83          	lw	s9,36(sp)
    1abc:	02012d03          	lw	s10,32(sp)
    1ac0:	01c12d83          	lw	s11,28(sp)
    1ac4:	05010113          	addi	sp,sp,80
    1ac8:	00008067          	ret
    1acc:	06012703          	lw	a4,96(sp)
    1ad0:	00060413          	mv	s0,a2
    1ad4:	fffb8613          	addi	a2,s7,-1
    1ad8:	00072023          	sw	zero,0(a4)
    1adc:	00010737          	lui	a4,0x10
    1ae0:	ffe70713          	addi	a4,a4,-2 # fffe <game+0x3aa6>
    1ae4:	fac764e3          	bltu	a4,a2,1a8c <engine_build_tiles+0x5c>
    1ae8:	fffc0613          	addi	a2,s8,-1
    1aec:	fac760e3          	bltu	a4,a2,1a8c <engine_build_tiles+0x5c>
    1af0:	00068a93          	mv	s5,a3
    1af4:	00080993          	mv	s3,a6
    1af8:	00068863          	beqz	a3,1b08 <engine_build_tiles+0xd8>
    1afc:	00012703          	lw	a4,0(sp)
    1b00:	f80706e3          	beqz	a4,1a8c <engine_build_tiles+0x5c>
    1b04:	f80404e3          	beqz	s0,1a8c <engine_build_tiles+0x5c>
    1b08:	f80982e3          	beqz	s3,1a8c <engine_build_tiles+0x5c>
    1b0c:	f80b00e3          	beqz	s6,1a8c <engine_build_tiles+0x5c>
    1b10:	05412703          	lw	a4,84(sp)
    1b14:	00070663          	beqz	a4,1b20 <engine_build_tiles+0xf0>
    1b18:	05012703          	lw	a4,80(sp)
    1b1c:	f60708e3          	beqz	a4,1a8c <engine_build_tiles+0x5c>
    1b20:	01fb8a13          	addi	s4,s7,31
    1b24:	01fc0493          	addi	s1,s8,31
    1b28:	005a5a13          	srli	s4,s4,0x5
    1b2c:	0054d493          	srli	s1,s1,0x5
    1b30:	034484b3          	mul	s1,s1,s4
    1b34:	f498ece3          	bltu	a7,s1,1a8c <engine_build_tiles+0x5c>
    1b38:	f497eae3          	bltu	a5,s1,1a8c <engine_build_tiles+0x5c>
    1b3c:	409787b3          	sub	a5,a5,s1
    1b40:	0017d793          	srli	a5,a5,0x1
    1b44:	f557e4e3          	bltu	a5,s5,1a8c <engine_build_tiles+0x5c>
    1b48:	00249913          	slli	s2,s1,0x2
    1b4c:	012b0933          	add	s2,s6,s2
    1b50:	00000d13          	li	s10,0
    1b54:	01f00c93          	li	s9,31
    1b58:	002d1793          	slli	a5,s10,0x2
    1b5c:	00fb07b3          	add	a5,s6,a5
    1b60:	0007a023          	sw	zero,0(a5)
    1b64:	000d8a63          	beqz	s11,1b78 <engine_build_tiles+0x148>
    1b68:	01fd7793          	andi	a5,s10,31
    1b6c:	01979663          	bne	a5,s9,1b78 <engine_build_tiles+0x148>
    1b70:	06812503          	lw	a0,104(sp)
    1b74:	000d80e7          	jalr	s11
    1b78:	001d0d13          	addi	s10,s10,1
    1b7c:	fda49ee3          	bne	s1,s10,1b58 <engine_build_tiles+0x128>
    1b80:	00090d13          	mv	s10,s2
    1b84:	00000c93          	li	s9,0
    1b88:	00000313          	li	t1,0
    1b8c:	00000e13          	li	t3,0
    1b90:	00100e93          	li	t4,1
    1b94:	075c9a63          	bne	s9,s5,1c08 <engine_build_tiles+0x1d8>
    1b98:	000b0b93          	mv	s7,s6
    1b9c:	00000413          	li	s0,0
    1ba0:	00000c13          	li	s8,0
    1ba4:	01f00c93          	li	s9,31
    1ba8:	0189a023          	sw	s8,0(s3)
    1bac:	000ba783          	lw	a5,0(s7)
    1bb0:	00f9a223          	sw	a5,4(s3)
    1bb4:	018ba023          	sw	s8,0(s7)
    1bb8:	00fc0c33          	add	s8,s8,a5
    1bbc:	000d8a63          	beqz	s11,1bd0 <engine_build_tiles+0x1a0>
    1bc0:	01f47793          	andi	a5,s0,31
    1bc4:	01979663          	bne	a5,s9,1bd0 <engine_build_tiles+0x1a0>
    1bc8:	06812503          	lw	a0,104(sp)
    1bcc:	000d80e7          	jalr	s11
    1bd0:	00140413          	addi	s0,s0,1
    1bd4:	00898993          	addi	s3,s3,8
    1bd8:	004b8b93          	addi	s7,s7,4
    1bdc:	fc8496e3          	bne	s1,s0,1ba8 <engine_build_tiles+0x178>
    1be0:	000104b7          	lui	s1,0x10
    1be4:	00000413          	li	s0,0
    1be8:	fff00b93          	li	s7,-1
    1bec:	fff48493          	addi	s1,s1,-1 # ffff <game+0x3aa7>
    1bf0:	01f00993          	li	s3,31
    1bf4:	21541a63          	bne	s0,s5,1e08 <engine_build_tiles+0x3d8>
    1bf8:	06012783          	lw	a5,96(sp)
    1bfc:	00000513          	li	a0,0
    1c00:	0187a023          	sw	s8,0(a5)
    1c04:	e8dff06f          	j	1a90 <engine_build_tiles+0x60>
    1c08:	000c8863          	beqz	s9,1c18 <engine_build_tiles+0x1e8>
    1c0c:	00842703          	lw	a4,8(s0)
    1c10:	ff842783          	lw	a5,-8(s0)
    1c14:	e6f76ce3          	bltu	a4,a5,1a8c <engine_build_tiles+0x5c>
    1c18:	00445603          	lhu	a2,4(s0)
    1c1c:	00412783          	lw	a5,4(sp)
    1c20:	e6f676e3          	bgeu	a2,a5,1a8c <engine_build_tiles+0x5c>
    1c24:	00744f83          	lbu	t6,7(s0)
    1c28:	e7fee2e3          	bltu	t4,t6,1a8c <engine_build_tiles+0x5c>
    1c2c:	00012783          	lw	a5,0(sp)
    1c30:	00561613          	slli	a2,a2,0x5
    1c34:	00c78633          	add	a2,a5,a2
    1c38:	00865783          	lhu	a5,8(a2)
    1c3c:	e40788e3          	beqz	a5,1a8c <engine_build_tiles+0x5c>
    1c40:	00a65703          	lhu	a4,10(a2)
    1c44:	e40704e3          	beqz	a4,1a8c <engine_build_tiles+0x5c>
    1c48:	00e64503          	lbu	a0,14(a2)
    1c4c:	00300693          	li	a3,3
    1c50:	e2a6eee3          	bltu	a3,a0,1a8c <engine_build_tiles+0x5c>
    1c54:	00062583          	lw	a1,0(a2)
    1c58:	07f5f593          	andi	a1,a1,127
    1c5c:	e20598e3          	bnez	a1,1a8c <engine_build_tiles+0x5c>
    1c60:	00462583          	lw	a1,4(a2)
    1c64:	00f5ff13          	andi	t5,a1,15
    1c68:	e20f12e3          	bnez	t5,1a8c <engine_build_tiles+0x5c>
    1c6c:	00179f13          	slli	t5,a5,0x1
    1c70:	e1e5eee3          	bltu	a1,t5,1a8c <engine_build_tiles+0x5c>
    1c74:	01462583          	lw	a1,20(a2)
    1c78:	e0059ae3          	bnez	a1,1a8c <engine_build_tiles+0x5c>
    1c7c:	01862583          	lw	a1,24(a2)
    1c80:	e00596e3          	bnez	a1,1a8c <engine_build_tiles+0x5c>
    1c84:	01c62583          	lw	a1,28(a2)
    1c88:	e00592e3          	bnez	a1,1a8c <engine_build_tiles+0x5c>
    1c8c:	00041283          	lh	t0,0(s0)
    1c90:	00241f03          	lh	t5,2(s0)
    1c94:	00028593          	mv	a1,t0
    1c98:	0002d463          	bgez	t0,1ca0 <engine_build_tiles+0x270>
    1c9c:	00000593          	li	a1,0
    1ca0:	005787b3          	add	a5,a5,t0
    1ca4:	00fbd463          	bge	s7,a5,1cac <engine_build_tiles+0x27c>
    1ca8:	000b8793          	mv	a5,s7
    1cac:	0a0f8e63          	beqz	t6,1d68 <engine_build_tiles+0x338>
    1cb0:	00644f83          	lbu	t6,6(s0)
    1cb4:	0af5de63          	bge	a1,a5,1d70 <engine_build_tiles+0x340>
    1cb8:	000f0613          	mv	a2,t5
    1cbc:	000f5463          	bgez	t5,1cc4 <engine_build_tiles+0x294>
    1cc0:	00000613          	li	a2,0
    1cc4:	01e70733          	add	a4,a4,t5
    1cc8:	00ec5463          	bge	s8,a4,1cd0 <engine_build_tiles+0x2a0>
    1ccc:	000c0713          	mv	a4,s8
    1cd0:	0ae65063          	bge	a2,a4,1d70 <engine_build_tiles+0x340>
    1cd4:	00257513          	andi	a0,a0,2
    1cd8:	00050463          	beqz	a0,1ce0 <engine_build_tiles+0x2b0>
    1cdc:	080f8a63          	beqz	t6,1d70 <engine_build_tiles+0x340>
    1ce0:	fff78793          	addi	a5,a5,-1
    1ce4:	0057d793          	srli	a5,a5,0x5
    1ce8:	0055d593          	srli	a1,a1,0x5
    1cec:	fff70713          	addi	a4,a4,-1
    1cf0:	01079513          	slli	a0,a5,0x10
    1cf4:	00575713          	srli	a4,a4,0x5
    1cf8:	00b56533          	or	a0,a0,a1
    1cfc:	00565613          	srli	a2,a2,0x5
    1d00:	00ad2023          	sw	a0,0(s10)
    1d04:	01071513          	slli	a0,a4,0x10
    1d08:	00c56533          	or	a0,a0,a2
    1d0c:	00ad2223          	sw	a0,4(s10)
    1d10:	40ce8fb3          	sub	t6,t4,a2
    1d14:	40be8533          	sub	a0,t4,a1
    1d18:	00ef8fb3          	add	t6,t6,a4
    1d1c:	00f50533          	add	a0,a0,a5
    1d20:	03f50f33          	mul	t5,a0,t6
    1d24:	03f53533          	mulhu	a0,a0,t6
    1d28:	01e30f33          	add	t5,t1,t5
    1d2c:	006f3fb3          	sltu	t6,t5,t1
    1d30:	000f0313          	mv	t1,t5
    1d34:	00ae0533          	add	a0,t3,a0
    1d38:	00af8e33          	add	t3,t6,a0
    1d3c:	140e1e63          	bnez	t3,1e98 <engine_build_tiles+0x468>
    1d40:	05412683          	lw	a3,84(sp)
    1d44:	15e6ea63          	bltu	a3,t5,1e98 <engine_build_tiles+0x468>
    1d48:	02ca02b3          	mul	t0,s4,a2
    1d4c:	00259f93          	slli	t6,a1,0x2
    1d50:	01fb0fb3          	add	t6,s6,t6
    1d54:	08c76263          	bltu	a4,a2,1dd8 <engine_build_tiles+0x3a8>
    1d58:	00229513          	slli	a0,t0,0x2
    1d5c:	01f50533          	add	a0,a0,t6
    1d60:	00058f13          	mv	t5,a1
    1d64:	0640006f          	j	1dc8 <engine_build_tiles+0x398>
    1d68:	00f64f83          	lbu	t6,15(a2)
    1d6c:	f49ff06f          	j	1cb4 <engine_build_tiles+0x284>
    1d70:	fff00793          	li	a5,-1
    1d74:	00fd2023          	sw	a5,0(s10)
    1d78:	020d8663          	beqz	s11,1da4 <engine_build_tiles+0x374>
    1d7c:	01fcf793          	andi	a5,s9,31
    1d80:	01f00713          	li	a4,31
    1d84:	02e79063          	bne	a5,a4,1da4 <engine_build_tiles+0x374>
    1d88:	06812503          	lw	a0,104(sp)
    1d8c:	01c12623          	sw	t3,12(sp)
    1d90:	00612423          	sw	t1,8(sp)
    1d94:	000d80e7          	jalr	s11
    1d98:	00812303          	lw	t1,8(sp)
    1d9c:	00c12e03          	lw	t3,12(sp)
    1da0:	00100e93          	li	t4,1
    1da4:	001c8c93          	addi	s9,s9,1
    1da8:	008d0d13          	addi	s10,s10,8
    1dac:	01040413          	addi	s0,s0,16
    1db0:	de5ff06f          	j	1b94 <engine_build_tiles+0x164>
    1db4:	00052383          	lw	t2,0(a0)
    1db8:	001f0f13          	addi	t5,t5,1 # 50001 <__freertos_irq_stack_top+0x30a61>
    1dbc:	00450513          	addi	a0,a0,4
    1dc0:	00138393          	addi	t2,t2,1
    1dc4:	fe752e23          	sw	t2,-4(a0)
    1dc8:	ffe7f6e3          	bgeu	a5,t5,1db4 <engine_build_tiles+0x384>
    1dcc:	00160613          	addi	a2,a2,1
    1dd0:	014282b3          	add	t0,t0,s4
    1dd4:	f81ff06f          	j	1d54 <engine_build_tiles+0x324>
    1dd8:	fc0d86e3          	beqz	s11,1da4 <engine_build_tiles+0x374>
    1ddc:	01fcf793          	andi	a5,s9,31
    1de0:	01f00713          	li	a4,31
    1de4:	fce790e3          	bne	a5,a4,1da4 <engine_build_tiles+0x374>
    1de8:	06812503          	lw	a0,104(sp)
    1dec:	01c12623          	sw	t3,12(sp)
    1df0:	00612423          	sw	t1,8(sp)
    1df4:	000d80e7          	jalr	s11
    1df8:	00c12e03          	lw	t3,12(sp)
    1dfc:	00812303          	lw	t1,8(sp)
    1e00:	00100e93          	li	t4,1
    1e04:	fa1ff06f          	j	1da4 <engine_build_tiles+0x374>
    1e08:	00092783          	lw	a5,0(s2)
    1e0c:	03779263          	bne	a5,s7,1e30 <engine_build_tiles+0x400>
    1e10:	000d8a63          	beqz	s11,1e24 <engine_build_tiles+0x3f4>
    1e14:	01f47793          	andi	a5,s0,31
    1e18:	01379663          	bne	a5,s3,1e24 <engine_build_tiles+0x3f4>
    1e1c:	06812503          	lw	a0,104(sp)
    1e20:	000d80e7          	jalr	s11
    1e24:	00140413          	addi	s0,s0,1
    1e28:	00890913          	addi	s2,s2,8
    1e2c:	dc9ff06f          	j	1bf4 <engine_build_tiles+0x1c4>
    1e30:	00492703          	lw	a4,4(s2)
    1e34:	0097fe33          	and	t3,a5,s1
    1e38:	002e1893          	slli	a7,t3,0x2
    1e3c:	009775b3          	and	a1,a4,s1
    1e40:	02ba0333          	mul	t1,s4,a1
    1e44:	0107d613          	srli	a2,a5,0x10
    1e48:	01075513          	srli	a0,a4,0x10
    1e4c:	011b08b3          	add	a7,s6,a7
    1e50:	fcb560e3          	bltu	a0,a1,1e10 <engine_build_tiles+0x3e0>
    1e54:	00231793          	slli	a5,t1,0x2
    1e58:	011787b3          	add	a5,a5,a7
    1e5c:	000e0813          	mv	a6,t3
    1e60:	0280006f          	j	1e88 <engine_build_tiles+0x458>
    1e64:	0007a703          	lw	a4,0(a5)
    1e68:	05012683          	lw	a3,80(sp)
    1e6c:	00180813          	addi	a6,a6,1
    1e70:	00170e93          	addi	t4,a4,1
    1e74:	00271713          	slli	a4,a4,0x2
    1e78:	01d7a023          	sw	t4,0(a5)
    1e7c:	00e68733          	add	a4,a3,a4
    1e80:	00872023          	sw	s0,0(a4)
    1e84:	00478793          	addi	a5,a5,4
    1e88:	fd067ee3          	bgeu	a2,a6,1e64 <engine_build_tiles+0x434>
    1e8c:	00158593          	addi	a1,a1,1
    1e90:	01430333          	add	t1,t1,s4
    1e94:	fbdff06f          	j	1e50 <engine_build_tiles+0x420>
    1e98:	ffc00513          	li	a0,-4
    1e9c:	bf5ff06f          	j	1a90 <engine_build_tiles+0x60>

00001ea0 <platform_init>:
    1ea0:	00052703          	lw	a4,0(a0)
    1ea4:	504c47b7          	lui	a5,0x504c4
    1ea8:	15478793          	addi	a5,a5,340 # 504c4154 <__freertos_irq_stack_top+0x504a4bb4>
    1eac:	00f71e63          	bne	a4,a5,1ec8 <platform_init+0x28>
    1eb0:	00452703          	lw	a4,4(a0)
    1eb4:	000107b7          	lui	a5,0x10
    1eb8:	ffd00513          	li	a0,-3
    1ebc:	00f71863          	bne	a4,a5,1ecc <platform_init+0x2c>
    1ec0:	00000513          	li	a0,0
    1ec4:	00008067          	ret
    1ec8:	ffd00513          	li	a0,-3
    1ecc:	00008067          	ret

00001ed0 <platform_input>:
    1ed0:	00100793          	li	a5,1
    1ed4:	00f52623          	sw	a5,12(a0)
    1ed8:	0ff0000f          	fence
    1edc:	01052783          	lw	a5,16(a0)
    1ee0:	00f5a023          	sw	a5,0(a1)
    1ee4:	01452783          	lw	a5,20(a0)
    1ee8:	00f5a223          	sw	a5,4(a1)
    1eec:	01852783          	lw	a5,24(a0)
    1ef0:	00f5a423          	sw	a5,8(a1)
    1ef4:	00008067          	ret

00001ef8 <platform_snapshot>:
    1ef8:	00100793          	li	a5,1
    1efc:	02f52823          	sw	a5,48(a0)
    1f00:	0ff0000f          	fence
    1f04:	03852783          	lw	a5,56(a0)
    1f08:	01058593          	addi	a1,a1,16
    1f0c:	fef5ac23          	sw	a5,-8(a1)
    1f10:	03c52703          	lw	a4,60(a0)
    1f14:	04052783          	lw	a5,64(a0)
    1f18:	fee5a823          	sw	a4,-16(a1)
    1f1c:	fef5aa23          	sw	a5,-12(a1)
    1f20:	04452783          	lw	a5,68(a0)
    1f24:	fef5ae23          	sw	a5,-4(a1)
    1f28:	10050793          	addi	a5,a0,256
    1f2c:	18050513          	addi	a0,a0,384
    1f30:	0007a703          	lw	a4,0(a5) # 10000 <game+0x3aa8>
    1f34:	00478793          	addi	a5,a5,4
    1f38:	00458593          	addi	a1,a1,4
    1f3c:	fee5ae23          	sw	a4,-4(a1)
    1f40:	fea798e3          	bne	a5,a0,1f30 <platform_snapshot+0x38>
    1f44:	00008067          	ret

00001f48 <platform_perf_clear>:
    1f48:	00100793          	li	a5,1
    1f4c:	02f52a23          	sw	a5,52(a0)
    1f50:	0ff0000f          	fence
    1f54:	00008067          	ret

00001f58 <platform_schedule>:
    1f58:	00050793          	mv	a5,a0
    1f5c:	00300513          	li	a0,3
    1f60:	04b56663          	bltu	a0,a1,1fac <platform_schedule+0x54>
    1f64:	fff60813          	addi	a6,a2,-1
    1f68:	0fe00893          	li	a7,254
    1f6c:	ffe00513          	li	a0,-2
    1f70:	0508e063          	bltu	a7,a6,1fb0 <platform_schedule+0x58>
    1f74:	fff68813          	addi	a6,a3,-1
    1f78:	0308ec63          	bltu	a7,a6,1fb0 <platform_schedule+0x58>
    1f7c:	00010837          	lui	a6,0x10
    1f80:	fff70893          	addi	a7,a4,-1
    1f84:	ffe80813          	addi	a6,a6,-2 # fffe <game+0x3aa6>
    1f88:	03186463          	bltu	a6,a7,1fb0 <platform_schedule+0x58>
    1f8c:	02c7a223          	sw	a2,36(a5)
    1f90:	02d7a423          	sw	a3,40(a5)
    1f94:	02e7a623          	sw	a4,44(a5)
    1f98:	0ff0000f          	fence
    1f9c:	02b7a023          	sw	a1,32(a5)
    1fa0:	0ff0000f          	fence
    1fa4:	00000513          	li	a0,0
    1fa8:	00008067          	ret
    1fac:	ffe00513          	li	a0,-2
    1fb0:	00008067          	ret

00001fb4 <frame_budget_predict>:
    1fb4:	00052783          	lw	a5,0(a0)
    1fb8:	04078863          	beqz	a5,2008 <frame_budget_predict+0x54>
    1fbc:	00452783          	lw	a5,4(a0)
    1fc0:	02f58733          	mul	a4,a1,a5
    1fc4:	02f5b5b3          	mulhu	a1,a1,a5
    1fc8:	0ff70793          	addi	a5,a4,255
    1fcc:	00e7b733          	sltu	a4,a5,a4
    1fd0:	0087d793          	srli	a5,a5,0x8
    1fd4:	00b70733          	add	a4,a4,a1
    1fd8:	01871693          	slli	a3,a4,0x18
    1fdc:	00f6e7b3          	or	a5,a3,a5
    1fe0:	00852683          	lw	a3,8(a0)
    1fe4:	00c52503          	lw	a0,12(a0)
    1fe8:	00875713          	srli	a4,a4,0x8
    1fec:	00a68533          	add	a0,a3,a0
    1ff0:	00d536b3          	sltu	a3,a0,a3
    1ff4:	00a78533          	add	a0,a5,a0
    1ff8:	00f537b3          	sltu	a5,a0,a5
    1ffc:	00d70733          	add	a4,a4,a3
    2000:	00e787b3          	add	a5,a5,a4
    2004:	00078463          	beqz	a5,200c <frame_budget_predict+0x58>
    2008:	fff00513          	li	a0,-1
    200c:	00008067          	ret

00002010 <frame_budget_observe>:
    2010:	ff010113          	addi	sp,sp,-16
    2014:	00812423          	sw	s0,8(sp)
    2018:	00912223          	sw	s1,4(sp)
    201c:	01212023          	sw	s2,0(sp)
    2020:	00112623          	sw	ra,12(sp)
    2024:	00060913          	mv	s2,a2
    2028:	00050493          	mv	s1,a0
    202c:	00068413          	mv	s0,a3
    2030:	00100613          	li	a2,1
    2034:	00058463          	beqz	a1,203c <frame_budget_observe+0x2c>
    2038:	00058613          	mv	a2,a1
    203c:	00891713          	slli	a4,s2,0x8
    2040:	fff70593          	addi	a1,a4,-1
    2044:	00c58533          	add	a0,a1,a2
    2048:	00173713          	seqz	a4,a4
    204c:	01895793          	srli	a5,s2,0x18
    2050:	40e787b3          	sub	a5,a5,a4
    2054:	00b535b3          	sltu	a1,a0,a1
    2058:	00f585b3          	add	a1,a1,a5
    205c:	00000693          	li	a3,0
    2060:	13c040ef          	jal	ra,619c <__udivdi3>
    2064:	00050793          	mv	a5,a0
    2068:	00058463          	beqz	a1,2070 <frame_budget_observe+0x60>
    206c:	fff00793          	li	a5,-1
    2070:	0004a683          	lw	a3,0(s1)
    2074:	00069e63          	bnez	a3,2090 <frame_budget_observe+0x80>
    2078:	00f4a223          	sw	a5,4(s1)
    207c:	0004a423          	sw	zero,8(s1)
    2080:	0004a623          	sw	zero,12(s1)
    2084:	00168693          	addi	a3,a3,1
    2088:	00d4a023          	sw	a3,0(s1)
    208c:	0900006f          	j	211c <frame_budget_observe+0x10c>
    2090:	0044a703          	lw	a4,4(s1)
    2094:	00371613          	slli	a2,a4,0x3
    2098:	01d75593          	srli	a1,a4,0x1d
    209c:	40e60733          	sub	a4,a2,a4
    20a0:	00e63633          	sltu	a2,a2,a4
    20a4:	00f707b3          	add	a5,a4,a5
    20a8:	00e7b733          	sltu	a4,a5,a4
    20ac:	40c58633          	sub	a2,a1,a2
    20b0:	00c70733          	add	a4,a4,a2
    20b4:	01d71713          	slli	a4,a4,0x1d
    20b8:	0037d793          	srli	a5,a5,0x3
    20bc:	00f767b3          	or	a5,a4,a5
    20c0:	00f4a223          	sw	a5,4(s1)
    20c4:	fff00793          	li	a5,-1
    20c8:	04f40663          	beq	s0,a5,2114 <frame_budget_observe+0x104>
    20cc:	00c4a783          	lw	a5,12(s1)
    20d0:	00379613          	slli	a2,a5,0x3
    20d4:	01d7d713          	srli	a4,a5,0x1d
    20d8:	40f607b3          	sub	a5,a2,a5
    20dc:	00f63633          	sltu	a2,a2,a5
    20e0:	40c70733          	sub	a4,a4,a2
    20e4:	05247863          	bgeu	s0,s2,2134 <frame_budget_observe+0x124>
    20e8:	40890433          	sub	s0,s2,s0
    20ec:	00f407b3          	add	a5,s0,a5
    20f0:	0087b433          	sltu	s0,a5,s0
    20f4:	00e40433          	add	s0,s0,a4
    20f8:	01d41413          	slli	s0,s0,0x1d
    20fc:	0037d793          	srli	a5,a5,0x3
    2100:	00f467b3          	or	a5,s0,a5
    2104:	00f4a623          	sw	a5,12(s1)
    2108:	0104a783          	lw	a5,16(s1)
    210c:	00178793          	addi	a5,a5,1
    2110:	00f4a823          	sw	a5,16(s1)
    2114:	fff00793          	li	a5,-1
    2118:	f6f696e3          	bne	a3,a5,2084 <frame_budget_observe+0x74>
    211c:	00c12083          	lw	ra,12(sp)
    2120:	00812403          	lw	s0,8(sp)
    2124:	00412483          	lw	s1,4(sp)
    2128:	00012903          	lw	s2,0(sp)
    212c:	01010113          	addi	sp,sp,16
    2130:	00008067          	ret
    2134:	41240433          	sub	s0,s0,s2
    2138:	00f407b3          	add	a5,s0,a5
    213c:	0087b433          	sltu	s0,a5,s0
    2140:	00e40433          	add	s0,s0,a4
    2144:	01d41413          	slli	s0,s0,0x1d
    2148:	0037d793          	srli	a5,a5,0x3
    214c:	00f467b3          	or	a5,s0,a5
    2150:	00f4a623          	sw	a5,12(s1)
    2154:	fc1ff06f          	j	2114 <frame_budget_observe+0x104>

00002158 <frame_budget_fits>:
    2158:	00052783          	lw	a5,0(a0)
    215c:	02078663          	beqz	a5,2188 <frame_budget_fits+0x30>
    2160:	ff010113          	addi	sp,sp,-16
    2164:	00812423          	sw	s0,8(sp)
    2168:	00112623          	sw	ra,12(sp)
    216c:	00060413          	mv	s0,a2
    2170:	e45ff0ef          	jal	ra,1fb4 <frame_budget_predict>
    2174:	00c12083          	lw	ra,12(sp)
    2178:	00853533          	sltu	a0,a0,s0
    217c:	00812403          	lw	s0,8(sp)
    2180:	01010113          	addi	sp,sp,16
    2184:	00008067          	ret
    2188:	00000513          	li	a0,0
    218c:	00008067          	ret

00002190 <sin8>:
    2190:	04057713          	andi	a4,a0,64
    2194:	00050793          	mv	a5,a0
    2198:	03f57693          	andi	a3,a0,63
    219c:	00070663          	beqz	a4,21a8 <sin8+0x18>
    21a0:	04000713          	li	a4,64
    21a4:	40d706b3          	sub	a3,a4,a3
    21a8:	00007737          	lui	a4,0x7
    21ac:	00169693          	slli	a3,a3,0x1
    21b0:	acc70713          	addi	a4,a4,-1332 # 6acc <sine>
    21b4:	00d70733          	add	a4,a4,a3
    21b8:	0807f793          	andi	a5,a5,128
    21bc:	00071503          	lh	a0,0(a4)
    21c0:	00078463          	beqz	a5,21c8 <sin8+0x38>
    21c4:	40a00533          	neg	a0,a0
    21c8:	00008067          	ret

000021cc <remove_at>:
    21cc:	00159693          	slli	a3,a1,0x1
    21d0:	00012737          	lui	a4,0x12
    21d4:	00e50733          	add	a4,a0,a4
    21d8:	00d506b3          	add	a3,a0,a3
    21dc:	000107b7          	lui	a5,0x10
    21e0:	00f686b3          	add	a3,a3,a5
    21e4:	03475783          	lhu	a5,52(a4) # 12034 <game+0x5adc>
    21e8:	00008837          	lui	a6,0x8
    21ec:	0006d603          	lhu	a2,0(a3)
    21f0:	fff78793          	addi	a5,a5,-1 # ffff <game+0x3aa7>
    21f4:	01079793          	slli	a5,a5,0x10
    21f8:	0107d793          	srli	a5,a5,0x10
    21fc:	02f71a23          	sh	a5,52(a4)
    2200:	010787b3          	add	a5,a5,a6
    2204:	00179793          	slli	a5,a5,0x1
    2208:	00f507b3          	add	a5,a0,a5
    220c:	0007d783          	lhu	a5,0(a5)
    2210:	00f69023          	sh	a5,0(a3)
    2214:	00579793          	slli	a5,a5,0x5
    2218:	00f507b3          	add	a5,a0,a5
    221c:	00b79c23          	sh	a1,24(a5)
    2220:	00561793          	slli	a5,a2,0x5
    2224:	00f507b3          	add	a5,a0,a5
    2228:	00078f23          	sb	zero,30(a5)
    222c:	03675783          	lhu	a5,54(a4)
    2230:	00178693          	addi	a3,a5,1
    2234:	02d71b23          	sh	a3,54(a4)
    2238:	00009737          	lui	a4,0x9
    223c:	80070713          	addi	a4,a4,-2048 # 8800 <__global_pointer$+0x1080>
    2240:	00e787b3          	add	a5,a5,a4
    2244:	00179793          	slli	a5,a5,0x1
    2248:	00f50533          	add	a0,a0,a5
    224c:	00c51023          	sh	a2,0(a0)
    2250:	00008067          	ret

00002254 <game_init>:
    2254:	000127b7          	lui	a5,0x12
    2258:	00000713          	li	a4,0
    225c:	04878693          	addi	a3,a5,72 # 12048 <game+0x5af0>
    2260:	00e50633          	add	a2,a0,a4
    2264:	00060023          	sb	zero,0(a2)
    2268:	00170713          	addi	a4,a4,1
    226c:	fed71ae3          	bne	a4,a3,2260 <game_init+0xc>
    2270:	00f507b3          	add	a5,a0,a5
    2274:	00b7a023          	sw	a1,0(a5)
    2278:	00059463          	bnez	a1,2280 <game_init+0x2c>
    227c:	00100593          	li	a1,1
    2280:	00b7a223          	sw	a1,4(a5)
    2284:	00001737          	lui	a4,0x1
    2288:	000127b7          	lui	a5,0x12
    228c:	00f507b3          	add	a5,a0,a5
    2290:	80070713          	addi	a4,a4,-2048 # 800 <CUSTOM2+0x7a5>
    2294:	02e79b23          	sh	a4,54(a5) # 12036 <game+0x5ade>
    2298:	000117b7          	lui	a5,0x11
    229c:	00f507b3          	add	a5,a0,a5
    22a0:	7ff00713          	li	a4,2047
    22a4:	fff00693          	li	a3,-1
    22a8:	00e79023          	sh	a4,0(a5) # 11000 <game+0x4aa8>
    22ac:	fff70713          	addi	a4,a4,-1
    22b0:	00278793          	addi	a5,a5,2
    22b4:	fed71ae3          	bne	a4,a3,22a8 <game_init+0x54>
    22b8:	000127b7          	lui	a5,0x12
    22bc:	00f50533          	add	a0,a0,a5
    22c0:	0001e7b7          	lui	a5,0x1e
    22c4:	02f52623          	sw	a5,44(a0)
    22c8:	000247b7          	lui	a5,0x24
    22cc:	02f52823          	sw	a5,48(a0)
    22d0:	30300793          	li	a5,771
    22d4:	04f51023          	sh	a5,64(a0)
    22d8:	02800793          	li	a5,40
    22dc:	02f51e23          	sh	a5,60(a0)
    22e0:	06400793          	li	a5,100
    22e4:	04f51223          	sh	a5,68(a0)
    22e8:	00008067          	ret

000022ec <game_spawn>:
    22ec:	ff010113          	addi	sp,sp,-16
    22f0:	00812623          	sw	s0,12(sp)
    22f4:	01014283          	lbu	t0,16(sp)
    22f8:	06078463          	beqz	a5,2360 <game_spawn+0x74>
    22fc:	00586333          	or	t1,a6,t0
    2300:	00100f93          	li	t6,1
    2304:	046fee63          	bltu	t6,t1,2360 <game_spawn+0x74>
    2308:	00300313          	li	t1,3
    230c:	05136a63          	bltu	t1,a7,2360 <game_spawn+0x74>
    2310:	00010337          	lui	t1,0x10
    2314:	00658eb3          	add	t4,a1,t1
    2318:	0005ce37          	lui	t3,0x5c
    231c:	05de6263          	bltu	t3,t4,2360 <game_spawn+0x74>
    2320:	00660333          	add	t1,a2,t1
    2324:	0004de37          	lui	t3,0x4d
    2328:	026e6c63          	bltu	t3,t1,2360 <game_spawn+0x74>
    232c:	00004337          	lui	t1,0x4
    2330:	00668e33          	add	t3,a3,t1
    2334:	000083b7          	lui	t2,0x8
    2338:	03c3e463          	bltu	t2,t3,2360 <game_spawn+0x74>
    233c:	00670333          	add	t1,a4,t1
    2340:	0263e063          	bltu	t2,t1,2360 <game_spawn+0x74>
    2344:	00012eb7          	lui	t4,0x12
    2348:	01d50eb3          	add	t4,a0,t4
    234c:	036ed303          	lhu	t1,54(t4) # 12036 <game+0x5ade>
    2350:	02031063          	bnez	t1,2370 <game_spawn+0x84>
    2354:	020ea783          	lw	a5,32(t4)
    2358:	00178793          	addi	a5,a5,1 # 24001 <__freertos_irq_stack_top+0x4a61>
    235c:	02fea023          	sw	a5,32(t4)
    2360:	fff00513          	li	a0,-1
    2364:	00c12403          	lw	s0,12(sp)
    2368:	01010113          	addi	sp,sp,16
    236c:	00008067          	ret
    2370:	fff30313          	addi	t1,t1,-1 # 3fff <game_export+0x3d7>
    2374:	01031313          	slli	t1,t1,0x10
    2378:	00009e37          	lui	t3,0x9
    237c:	01035313          	srli	t1,t1,0x10
    2380:	800e0e13          	addi	t3,t3,-2048 # 8800 <__global_pointer$+0x1080>
    2384:	026e9b23          	sh	t1,54(t4)
    2388:	01c30333          	add	t1,t1,t3
    238c:	00131313          	slli	t1,t1,0x1
    2390:	00650333          	add	t1,a0,t1
    2394:	00035f03          	lhu	t5,0(t1)
    2398:	00200437          	lui	s0,0x200
    239c:	fff40413          	addi	s0,s0,-1 # 1fffff <__freertos_irq_stack_top+0x1e0a5f>
    23a0:	005f1313          	slli	t1,t5,0x5
    23a4:	00650333          	add	t1,a0,t1
    23a8:	01032e03          	lw	t3,16(t1)
    23ac:	00e32623          	sw	a4,12(t1)
    23b0:	00b32023          	sw	a1,0(t1)
    23b4:	001e0e13          	addi	t3,t3,1
    23b8:	028e7e33          	remu	t3,t3,s0
    23bc:	00c32223          	sw	a2,4(t1)
    23c0:	00d32423          	sw	a3,8(t1)
    23c4:	00f31a23          	sh	a5,20(t1)
    23c8:	00031b23          	sh	zero,22(t1)
    23cc:	01030d23          	sb	a6,26(t1)
    23d0:	01130da3          	sb	a7,27(t1)
    23d4:	00530e23          	sb	t0,28(t1)
    23d8:	00030ea3          	sb	zero,29(t1)
    23dc:	01f30f23          	sb	t6,30(t1)
    23e0:	01c32823          	sw	t3,16(t1)
    23e4:	034ed783          	lhu	a5,52(t4)
    23e8:	00f31c23          	sh	a5,24(t1)
    23ec:	00178713          	addi	a4,a5,1
    23f0:	007787b3          	add	a5,a5,t2
    23f4:	00179793          	slli	a5,a5,0x1
    23f8:	00f50533          	add	a0,a0,a5
    23fc:	01cea783          	lw	a5,28(t4)
    2400:	02ee9a23          	sh	a4,52(t4)
    2404:	01e51023          	sh	t5,0(a0)
    2408:	00178793          	addi	a5,a5,1
    240c:	00be1513          	slli	a0,t3,0xb
    2410:	00feae23          	sw	a5,28(t4)
    2414:	01e56533          	or	a0,a0,t5
    2418:	f4dff06f          	j	2364 <game_spawn+0x78>

0000241c <emit>:
    241c:	fd010113          	addi	sp,sp,-48
    2420:	03212023          	sw	s2,32(sp)
    2424:	00050913          	mv	s2,a0
    2428:	04060513          	addi	a0,a2,64
    242c:	02112623          	sw	ra,44(sp)
    2430:	02812423          	sw	s0,40(sp)
    2434:	02912223          	sw	s1,36(sp)
    2438:	01312e23          	sw	s3,28(sp)
    243c:	01412c23          	sw	s4,24(sp)
    2440:	01512a23          	sw	s5,20(sp)
    2444:	01612823          	sw	s6,16(sp)
    2448:	00078413          	mv	s0,a5
    244c:	00058b13          	mv	s6,a1
    2450:	00060493          	mv	s1,a2
    2454:	00068993          	mv	s3,a3
    2458:	00070a13          	mv	s4,a4
    245c:	d35ff0ef          	jal	ra,2190 <sin8>
    2460:	00050a93          	mv	s5,a0
    2464:	00048513          	mv	a0,s1
    2468:	d29ff0ef          	jal	ra,2190 <sin8>
    246c:	02850733          	mul	a4,a0,s0
    2470:	00012023          	sw	zero,0(sp)
    2474:	0ffb7893          	zext.b	a7,s6
    2478:	008a1613          	slli	a2,s4,0x8
    247c:	00899593          	slli	a1,s3,0x8
    2480:	00090513          	mv	a0,s2
    2484:	00000813          	li	a6,0
    2488:	1e000793          	li	a5,480
    248c:	028a86b3          	mul	a3,s5,s0
    2490:	e5dff0ef          	jal	ra,22ec <game_spawn>
    2494:	02c12083          	lw	ra,44(sp)
    2498:	02812403          	lw	s0,40(sp)
    249c:	02412483          	lw	s1,36(sp)
    24a0:	02012903          	lw	s2,32(sp)
    24a4:	01c12983          	lw	s3,28(sp)
    24a8:	01812a03          	lw	s4,24(sp)
    24ac:	01412a83          	lw	s5,20(sp)
    24b0:	01012b03          	lw	s6,16(sp)
    24b4:	03010113          	addi	sp,sp,48
    24b8:	00008067          	ret

000024bc <game_sweep>:
    24bc:	00050813          	mv	a6,a0
    24c0:	00a7d663          	bge	a5,a0,24cc <game_sweep+0x10>
    24c4:	00000513          	li	a0,0
    24c8:	2ec7c863          	blt	a5,a2,27b8 <game_sweep+0x2fc>
    24cc:	40f008b3          	neg	a7,a5
    24d0:	01185663          	bge	a6,a7,24dc <game_sweep+0x20>
    24d4:	00000513          	li	a0,0
    24d8:	2f164063          	blt	a2,a7,27b8 <game_sweep+0x2fc>
    24dc:	00b7d663          	bge	a5,a1,24e8 <game_sweep+0x2c>
    24e0:	00000513          	li	a0,0
    24e4:	2cd7ca63          	blt	a5,a3,27b8 <game_sweep+0x2fc>
    24e8:	0115d663          	bge	a1,a7,24f4 <game_sweep+0x38>
    24ec:	00000513          	li	a0,0
    24f0:	2d16c463          	blt	a3,a7,27b8 <game_sweep+0x2fc>
    24f4:	fe010113          	addi	sp,sp,-32
    24f8:	41060e33          	sub	t3,a2,a6
    24fc:	01212a23          	sw	s2,20(sp)
    2500:	41f65293          	srai	t0,a2,0x1f
    2504:	41f85913          	srai	s2,a6,0x1f
    2508:	01c63533          	sltu	a0,a2,t3
    250c:	412282b3          	sub	t0,t0,s2
    2510:	40a282b3          	sub	t0,t0,a0
    2514:	03c28333          	mul	t1,t0,t3
    2518:	40b688b3          	sub	a7,a3,a1
    251c:	00812e23          	sw	s0,28(sp)
    2520:	41f6d393          	srai	t2,a3,0x1f
    2524:	41f5d413          	srai	s0,a1,0x1f
    2528:	0116b533          	sltu	a0,a3,a7
    252c:	408383b3          	sub	t2,t2,s0
    2530:	40a383b3          	sub	t2,t2,a0
    2534:	00912c23          	sw	s1,24(sp)
    2538:	01312823          	sw	s3,16(sp)
    253c:	03ce3eb3          	mulhu	t4,t3,t3
    2540:	00131313          	slli	t1,t1,0x1
    2544:	01412623          	sw	s4,12(sp)
    2548:	01512423          	sw	s5,8(sp)
    254c:	03138f33          	mul	t5,t2,a7
    2550:	01d30333          	add	t1,t1,t4
    2554:	03ce0533          	mul	a0,t3,t3
    2558:	001f1f13          	slli	t5,t5,0x1
    255c:	0318bfb3          	mulhu	t6,a7,a7
    2560:	03188eb3          	mul	t4,a7,a7
    2564:	01ff0f33          	add	t5,t5,t6
    2568:	01e30333          	add	t1,t1,t5
    256c:	01d50eb3          	add	t4,a0,t4
    2570:	00aeb533          	sltu	a0,t4,a0
    2574:	00650533          	add	a0,a0,t1
    2578:	00aeef33          	or	t5,t4,a0
    257c:	02e70fb3          	mul	t6,a4,a4
    2580:	02f78333          	mul	t1,a5,a5
    2584:	02e73733          	mulhu	a4,a4,a4
    2588:	02f7b7b3          	mulhu	a5,a5,a5
    258c:	060f1663          	bnez	t5,25f8 <game_sweep+0x13c>
    2590:	02b586b3          	mul	a3,a1,a1
    2594:	03080633          	mul	a2,a6,a6
    2598:	030818b3          	mulh	a7,a6,a6
    259c:	00c68633          	add	a2,a3,a2
    25a0:	00d636b3          	sltu	a3,a2,a3
    25a4:	02b59533          	mulh	a0,a1,a1
    25a8:	01150533          	add	a0,a0,a7
    25ac:	00a686b3          	add	a3,a3,a0
    25b0:	00100893          	li	a7,1
    25b4:	00d74663          	blt	a4,a3,25c0 <game_sweep+0x104>
    25b8:	00e69663          	bne	a3,a4,25c4 <game_sweep+0x108>
    25bc:	00cff463          	bgeu	t6,a2,25c4 <game_sweep+0x108>
    25c0:	00000893          	li	a7,0
    25c4:	03080733          	mul	a4,a6,a6
    25c8:	00100513          	li	a0,1
    25cc:	02b586b3          	mul	a3,a1,a1
    25d0:	03081833          	mulh	a6,a6,a6
    25d4:	00d706b3          	add	a3,a4,a3
    25d8:	00e6b733          	sltu	a4,a3,a4
    25dc:	02b595b3          	mulh	a1,a1,a1
    25e0:	00b80833          	add	a6,a6,a1
    25e4:	01070733          	add	a4,a4,a6
    25e8:	0ce7c263          	blt	a5,a4,26ac <game_sweep+0x1f0>
    25ec:	1af71263          	bne	a4,a5,2790 <game_sweep+0x2d4>
    25f0:	1ad37063          	bgeu	t1,a3,2790 <game_sweep+0x2d4>
    25f4:	0b80006f          	j	26ac <game_sweep+0x1f0>
    25f8:	03028f33          	mul	t5,t0,a6
    25fc:	03c904b3          	mul	s1,s2,t3
    2600:	03c839b3          	mulhu	s3,a6,t3
    2604:	01e484b3          	add	s1,s1,t5
    2608:	01348a33          	add	s4,s1,s3
    260c:	02b384b3          	mul	s1,t2,a1
    2610:	031409b3          	mul	s3,s0,a7
    2614:	03c80f33          	mul	t5,a6,t3
    2618:	009989b3          	add	s3,s3,s1
    261c:	0315bab3          	mulhu	s5,a1,a7
    2620:	031584b3          	mul	s1,a1,a7
    2624:	015989b3          	add	s3,s3,s5
    2628:	013a09b3          	add	s3,s4,s3
    262c:	009f04b3          	add	s1,t5,s1
    2630:	01e4bf33          	sltu	t5,s1,t5
    2634:	013f0f33          	add	t5,t5,s3
    2638:	f40f5ce3          	bgez	t5,2590 <game_sweep+0xd4>
    263c:	409009b3          	neg	s3,s1
    2640:	41e00f33          	neg	t5,t5
    2644:	009034b3          	snez	s1,s1
    2648:	409f0f33          	sub	t5,t5,s1
    264c:	06af4463          	blt	t5,a0,26b4 <game_sweep+0x1f8>
    2650:	01e51463          	bne	a0,t5,2658 <game_sweep+0x19c>
    2654:	07d9e063          	bltu	s3,t4,26b4 <game_sweep+0x1f8>
    2658:	02c605b3          	mul	a1,a2,a2
    265c:	02d68533          	mul	a0,a3,a3
    2660:	02c61633          	mulh	a2,a2,a2
    2664:	00a58e33          	add	t3,a1,a0
    2668:	00be3833          	sltu	a6,t3,a1
    266c:	02d696b3          	mulh	a3,a3,a3
    2670:	00d608b3          	add	a7,a2,a3
    2674:	01180833          	add	a6,a6,a7
    2678:	00100893          	li	a7,1
    267c:	01074663          	blt	a4,a6,2688 <game_sweep+0x1cc>
    2680:	00e81663          	bne	a6,a4,268c <game_sweep+0x1d0>
    2684:	01cff463          	bgeu	t6,t3,268c <game_sweep+0x1d0>
    2688:	00000893          	li	a7,0
    268c:	00a58733          	add	a4,a1,a0
    2690:	00b735b3          	sltu	a1,a4,a1
    2694:	00d60633          	add	a2,a2,a3
    2698:	00c585b3          	add	a1,a1,a2
    269c:	00100513          	li	a0,1
    26a0:	00b7c663          	blt	a5,a1,26ac <game_sweep+0x1f0>
    26a4:	0ef59663          	bne	a1,a5,2790 <game_sweep+0x2d4>
    26a8:	0ee37463          	bgeu	t1,a4,2790 <game_sweep+0x2d4>
    26ac:	00000513          	li	a0,0
    26b0:	0e00006f          	j	2790 <game_sweep+0x2d4>
    26b4:	031906b3          	mul	a3,s2,a7
    26b8:	030383b3          	mul	t2,t2,a6
    26bc:	03c40433          	mul	s0,s0,t3
    26c0:	00768633          	add	a2,a3,t2
    26c4:	02b282b3          	mul	t0,t0,a1
    26c8:	03180f33          	mul	t5,a6,a7
    26cc:	031834b3          	mulhu	s1,a6,a7
    26d0:	005408b3          	add	a7,s0,t0
    26d4:	03c58833          	mul	a6,a1,t3
    26d8:	00960633          	add	a2,a2,s1
    26dc:	03c5be33          	mulhu	t3,a1,t3
    26e0:	410f05b3          	sub	a1,t5,a6
    26e4:	00bf3933          	sltu	s2,t5,a1
    26e8:	01c888b3          	add	a7,a7,t3
    26ec:	41160633          	sub	a2,a2,a7
    26f0:	41260633          	sub	a2,a2,s2
    26f4:	02b60633          	mul	a2,a2,a1
    26f8:	00100893          	li	a7,1
    26fc:	02b58933          	mul	s2,a1,a1
    2700:	00161613          	slli	a2,a2,0x1
    2704:	02b5b5b3          	mulhu	a1,a1,a1
    2708:	03d70733          	mul	a4,a4,t4
    270c:	00b60633          	add	a2,a2,a1
    2710:	03f505b3          	mul	a1,a0,t6
    2714:	00e58733          	add	a4,a1,a4
    2718:	03fe85b3          	mul	a1,t4,t6
    271c:	03febfb3          	mulhu	t6,t4,t6
    2720:	01f70733          	add	a4,a4,t6
    2724:	00c74663          	blt	a4,a2,2730 <game_sweep+0x274>
    2728:	00e61663          	bne	a2,a4,2734 <game_sweep+0x278>
    272c:	0125f463          	bgeu	a1,s2,2734 <game_sweep+0x278>
    2730:	00000893          	li	a7,0
    2734:	03d787b3          	mul	a5,a5,t4
    2738:	00768733          	add	a4,a3,t2
    273c:	00540433          	add	s0,s0,t0
    2740:	410f06b3          	sub	a3,t5,a6
    2744:	00970733          	add	a4,a4,s1
    2748:	01c40433          	add	s0,s0,t3
    274c:	00df3f33          	sltu	t5,t5,a3
    2750:	40870733          	sub	a4,a4,s0
    2754:	41e70733          	sub	a4,a4,t5
    2758:	02650533          	mul	a0,a0,t1
    275c:	02d70733          	mul	a4,a4,a3
    2760:	00f50533          	add	a0,a0,a5
    2764:	02d68633          	mul	a2,a3,a3
    2768:	00171713          	slli	a4,a4,0x1
    276c:	02d6b6b3          	mulhu	a3,a3,a3
    2770:	026e87b3          	mul	a5,t4,t1
    2774:	00d70733          	add	a4,a4,a3
    2778:	026ebeb3          	mulhu	t4,t4,t1
    277c:	01d50eb3          	add	t4,a0,t4
    2780:	00100513          	li	a0,1
    2784:	f2eec4e3          	blt	t4,a4,26ac <game_sweep+0x1f0>
    2788:	01d71463          	bne	a4,t4,2790 <game_sweep+0x2d4>
    278c:	f2c7e0e3          	bltu	a5,a2,26ac <game_sweep+0x1f0>
    2790:	01c12403          	lw	s0,28(sp)
    2794:	00151513          	slli	a0,a0,0x1
    2798:	01812483          	lw	s1,24(sp)
    279c:	01412903          	lw	s2,20(sp)
    27a0:	01012983          	lw	s3,16(sp)
    27a4:	00c12a03          	lw	s4,12(sp)
    27a8:	00812a83          	lw	s5,8(sp)
    27ac:	01156533          	or	a0,a0,a7
    27b0:	02010113          	addi	sp,sp,32
    27b4:	00008067          	ret
    27b8:	00008067          	ret

000027bc <game_step_events>:
    27bc:	f9010113          	addi	sp,sp,-112
    27c0:	06812423          	sw	s0,104(sp)
    27c4:	06912223          	sw	s1,100(sp)
    27c8:	05312e23          	sw	s3,92(sp)
    27cc:	05412c23          	sw	s4,88(sp)
    27d0:	05612823          	sw	s6,80(sp)
    27d4:	06112623          	sw	ra,108(sp)
    27d8:	07212023          	sw	s2,96(sp)
    27dc:	05512a23          	sw	s5,84(sp)
    27e0:	05712623          	sw	s7,76(sp)
    27e4:	05812423          	sw	s8,72(sp)
    27e8:	05912223          	sw	s9,68(sp)
    27ec:	05a12023          	sw	s10,64(sp)
    27f0:	03b12e23          	sw	s11,60(sp)
    27f4:	00012c23          	sw	zero,24(sp)
    27f8:	00050413          	mv	s0,a0
    27fc:	00058a13          	mv	s4,a1
    2800:	00060b13          	mv	s6,a2
    2804:	00068493          	mv	s1,a3
    2808:	00070993          	mv	s3,a4
    280c:	00068663          	beqz	a3,2818 <game_step_events+0x5c>
    2810:	000680e7          	jalr	a3
    2814:	00a12c23          	sw	a0,24(sp)
    2818:	00012ab7          	lui	s5,0x12
    281c:	01540ab3          	add	s5,s0,s5
    2820:	008aa783          	lw	a5,8(s5) # 12008 <game+0x5ab0>
    2824:	014aa823          	sw	s4,16(s5)
    2828:	100b7913          	andi	s2,s6,256
    282c:	00178793          	addi	a5,a5,1
    2830:	00faa423          	sw	a5,8(s5)
    2834:	08090663          	beqz	s2,28c0 <game_step_events+0x104>
    2838:	044adb03          	lhu	s6,68(s5)
    283c:	046ac903          	lbu	s2,70(s5)
    2840:	000aa583          	lw	a1,0(s5)
    2844:	00040513          	mv	a0,s0
    2848:	a0dff0ef          	jal	ra,2254 <game_init>
    284c:	014aa823          	sw	s4,16(s5)
    2850:	056a9223          	sh	s6,68(s5)
    2854:	052a8323          	sb	s2,70(s5)
    2858:	00000913          	li	s2,0
    285c:	00000a13          	li	s4,0
    2860:	02098263          	beqz	s3,2884 <game_step_events+0xc8>
    2864:	0149a223          	sw	s4,4(s3)
    2868:	0129a423          	sw	s2,8(s3)
    286c:	00000513          	li	a0,0
    2870:	00048863          	beqz	s1,2880 <game_step_events+0xc4>
    2874:	000480e7          	jalr	s1
    2878:	01812783          	lw	a5,24(sp)
    287c:	40f50533          	sub	a0,a0,a5
    2880:	00a9a023          	sw	a0,0(s3)
    2884:	06c12083          	lw	ra,108(sp)
    2888:	06812403          	lw	s0,104(sp)
    288c:	06412483          	lw	s1,100(sp)
    2890:	06012903          	lw	s2,96(sp)
    2894:	05c12983          	lw	s3,92(sp)
    2898:	05812a03          	lw	s4,88(sp)
    289c:	05412a83          	lw	s5,84(sp)
    28a0:	05012b03          	lw	s6,80(sp)
    28a4:	04c12b83          	lw	s7,76(sp)
    28a8:	04812c03          	lw	s8,72(sp)
    28ac:	04412c83          	lw	s9,68(sp)
    28b0:	04012d03          	lw	s10,64(sp)
    28b4:	03c12d83          	lw	s11,60(sp)
    28b8:	07010113          	addi	sp,sp,112
    28bc:	00008067          	ret
    28c0:	080b7793          	andi	a5,s6,128
    28c4:	00078c63          	beqz	a5,28dc <game_step_events+0x120>
    28c8:	043ac783          	lbu	a5,67(s5)
    28cc:	00079863          	bnez	a5,28dc <game_step_events+0x120>
    28d0:	042ac783          	lbu	a5,66(s5)
    28d4:	0017c793          	xori	a5,a5,1
    28d8:	04fa8123          	sb	a5,66(s5)
    28dc:	000127b7          	lui	a5,0x12
    28e0:	00f407b3          	add	a5,s0,a5
    28e4:	0427c703          	lbu	a4,66(a5) # 12042 <game+0x5aea>
    28e8:	f60718e3          	bnez	a4,2858 <game_step_events+0x9c>
    28ec:	0437c683          	lbu	a3,67(a5)
    28f0:	00100713          	li	a4,1
    28f4:	f6e682e3          	beq	a3,a4,2858 <game_step_events+0x9c>
    28f8:	02c7a703          	lw	a4,44(a5)
    28fc:	0307a783          	lw	a5,48(a5)
    2900:	003a5693          	srli	a3,s4,0x3
    2904:	02e12023          	sw	a4,32(sp)
    2908:	001a5713          	srli	a4,s4,0x1
    290c:	02f12223          	sw	a5,36(sp)
    2910:	00177713          	andi	a4,a4,1
    2914:	001a7793          	andi	a5,s4,1
    2918:	40f70733          	sub	a4,a4,a5
    291c:	002a5793          	srli	a5,s4,0x2
    2920:	0017f793          	andi	a5,a5,1
    2924:	0016f693          	andi	a3,a3,1
    2928:	010a7613          	andi	a2,s4,16
    292c:	40f686b3          	sub	a3,a3,a5
    2930:	20000793          	li	a5,512
    2934:	00061463          	bnez	a2,293c <game_step_events+0x180>
    2938:	60000793          	li	a5,1536
    293c:	00070a63          	beqz	a4,2950 <game_step_events+0x194>
    2940:	00068863          	beqz	a3,2950 <game_step_events+0x194>
    2944:	0b500613          	li	a2,181
    2948:	02c787b3          	mul	a5,a5,a2
    294c:	4087d793          	srai	a5,a5,0x8
    2950:	02e78733          	mul	a4,a5,a4
    2954:	02012583          	lw	a1,32(sp)
    2958:	00012637          	lui	a2,0x12
    295c:	00c40633          	add	a2,s0,a2
    2960:	00b70733          	add	a4,a4,a1
    2964:	0003b5b7          	lui	a1,0x3b
    2968:	00e5d463          	bge	a1,a4,2970 <game_step_events+0x1b4>
    296c:	0003b737          	lui	a4,0x3b
    2970:	000015b7          	lui	a1,0x1
    2974:	00b75463          	bge	a4,a1,297c <game_step_events+0x1c0>
    2978:	00001737          	lui	a4,0x1
    297c:	02d787b3          	mul	a5,a5,a3
    2980:	02412683          	lw	a3,36(sp)
    2984:	02e62623          	sw	a4,44(a2) # 1202c <game+0x5ad4>
    2988:	00012737          	lui	a4,0x12
    298c:	00e40733          	add	a4,s0,a4
    2990:	00d787b3          	add	a5,a5,a3
    2994:	0002c6b7          	lui	a3,0x2c
    2998:	00f6d463          	bge	a3,a5,29a0 <game_step_events+0x1e4>
    299c:	0002c7b7          	lui	a5,0x2c
    29a0:	000016b7          	lui	a3,0x1
    29a4:	00d7d463          	bge	a5,a3,29ac <game_step_events+0x1f0>
    29a8:	000017b7          	lui	a5,0x1
    29ac:	02f72823          	sw	a5,48(a4) # 12030 <game+0x5ad8>
    29b0:	000127b7          	lui	a5,0x12
    29b4:	00f407b3          	add	a5,s0,a5
    29b8:	0387d703          	lhu	a4,56(a5) # 12038 <game+0x5ae0>
    29bc:	00070663          	beqz	a4,29c8 <game_step_events+0x20c>
    29c0:	fff70713          	addi	a4,a4,-1
    29c4:	02e79c23          	sh	a4,56(a5)
    29c8:	040b7b13          	andi	s6,s6,64
    29cc:	100b1463          	bnez	s6,2ad4 <game_step_events+0x318>
    29d0:	00000a93          	li	s5,0
    29d4:	00048663          	beqz	s1,29e0 <game_step_events+0x224>
    29d8:	000480e7          	jalr	s1
    29dc:	00050a93          	mv	s5,a0
    29e0:	000127b7          	lui	a5,0x12
    29e4:	00f407b3          	add	a5,s0,a5
    29e8:	03e7d703          	lhu	a4,62(a5) # 1203e <game+0x5ae6>
    29ec:	00c7ac03          	lw	s8,12(a5)
    29f0:	0447db83          	lhu	s7,68(a5)
    29f4:	14070a63          	beqz	a4,2b48 <game_step_events+0x38c>
    29f8:	fff70713          	addi	a4,a4,-1
    29fc:	01071713          	slli	a4,a4,0x10
    2a00:	01075713          	srli	a4,a4,0x10
    2a04:	02e79f23          	sh	a4,62(a5)
    2a08:	00071663          	bnez	a4,2a14 <game_step_events+0x258>
    2a0c:	02800713          	li	a4,40
    2a10:	02e79e23          	sh	a4,60(a5)
    2a14:	000127b7          	lui	a5,0x12
    2a18:	00f407b3          	add	a5,s0,a5
    2a1c:	03a7d703          	lhu	a4,58(a5) # 1203a <game+0x5ae2>
    2a20:	00070663          	beqz	a4,2a2c <game_step_events+0x270>
    2a24:	fff70713          	addi	a4,a4,-1
    2a28:	02e79d23          	sh	a4,58(a5)
    2a2c:	020a7a13          	andi	s4,s4,32
    2a30:	040a0663          	beqz	s4,2a7c <game_step_events+0x2c0>
    2a34:	00012a37          	lui	s4,0x12
    2a38:	01440a33          	add	s4,s0,s4
    2a3c:	03aa5783          	lhu	a5,58(s4) # 1203a <game+0x5ae2>
    2a40:	02079e63          	bnez	a5,2a7c <game_step_events+0x2c0>
    2a44:	030a2583          	lw	a1,48(s4)
    2a48:	fffff637          	lui	a2,0xfffff
    2a4c:	00012023          	sw	zero,0(sp)
    2a50:	40060713          	addi	a4,a2,1024 # fffff400 <__freertos_irq_stack_top+0xfffdfe60>
    2a54:	00b60633          	add	a2,a2,a1
    2a58:	02ca2583          	lw	a1,44(s4)
    2a5c:	05a00793          	li	a5,90
    2a60:	00000893          	li	a7,0
    2a64:	00100813          	li	a6,1
    2a68:	00000693          	li	a3,0
    2a6c:	00040513          	mv	a0,s0
    2a70:	87dff0ef          	jal	ra,22ec <game_spawn>
    2a74:	00600793          	li	a5,6
    2a78:	02fa1d23          	sh	a5,58(s4)
    2a7c:	26048263          	beqz	s1,2ce0 <game_step_events+0x524>
    2a80:	000480e7          	jalr	s1
    2a84:	41550a33          	sub	s4,a0,s5
    2a88:	000480e7          	jalr	s1
    2a8c:	00a12e23          	sw	a0,28(sp)
    2a90:	00012837          	lui	a6,0x12
    2a94:	00000a93          	li	s5,0
    2a98:	01040cb3          	add	s9,s0,a6
    2a9c:	00002bb7          	lui	s7,0x2
    2aa0:	00040c37          	lui	s8,0x40
    2aa4:	034cd783          	lhu	a5,52(s9)
    2aa8:	24fae263          	bltu	s5,a5,2cec <game_step_events+0x530>
    2aac:	00048863          	beqz	s1,2abc <game_step_events+0x300>
    2ab0:	000480e7          	jalr	s1
    2ab4:	01c12783          	lw	a5,28(sp)
    2ab8:	40f50933          	sub	s2,a0,a5
    2abc:	000127b7          	lui	a5,0x12
    2ac0:	00f407b3          	add	a5,s0,a5
    2ac4:	00c7a703          	lw	a4,12(a5) # 1200c <game+0x5ab4>
    2ac8:	00170713          	addi	a4,a4,1
    2acc:	00e7a623          	sw	a4,12(a5)
    2ad0:	d91ff06f          	j	2860 <game_step_events+0xa4>
    2ad4:	00012ab7          	lui	s5,0x12
    2ad8:	01540ab3          	add	s5,s0,s5
    2adc:	041ac783          	lbu	a5,65(s5) # 12041 <game+0x5ae9>
    2ae0:	ee0788e3          	beqz	a5,29d0 <game_step_events+0x214>
    2ae4:	fff78793          	addi	a5,a5,-1
    2ae8:	04fa80a3          	sb	a5,65(s5)
    2aec:	07800793          	li	a5,120
    2af0:	02fa9c23          	sh	a5,56(s5)
    2af4:	00000b13          	li	s6,0
    2af8:	00008bb7          	lui	s7,0x8
    2afc:	034ad783          	lhu	a5,52(s5)
    2b00:	ecfb78e3          	bgeu	s6,a5,29d0 <game_step_events+0x214>
    2b04:	017b07b3          	add	a5,s6,s7
    2b08:	00179793          	slli	a5,a5,0x1
    2b0c:	00f407b3          	add	a5,s0,a5
    2b10:	0007d783          	lhu	a5,0(a5)
    2b14:	00579793          	slli	a5,a5,0x5
    2b18:	00f407b3          	add	a5,s0,a5
    2b1c:	01a7c783          	lbu	a5,26(a5)
    2b20:	02079063          	bnez	a5,2b40 <game_step_events+0x384>
    2b24:	000b0593          	mv	a1,s6
    2b28:	00040513          	mv	a0,s0
    2b2c:	ea0ff0ef          	jal	ra,21cc <remove_at>
    2b30:	014aa783          	lw	a5,20(s5)
    2b34:	00a78793          	addi	a5,a5,10
    2b38:	00faaa23          	sw	a5,20(s5)
    2b3c:	fc1ff06f          	j	2afc <game_step_events+0x340>
    2b40:	001b0b13          	addi	s6,s6,1
    2b44:	fb9ff06f          	j	2afc <game_step_events+0x340>
    2b48:	000027b7          	lui	a5,0x2
    2b4c:	90078793          	addi	a5,a5,-1792 # 1900 <engine_frame_submit+0x4>
    2b50:	0177f463          	bgeu	a5,s7,2b58 <game_step_events+0x39c>
    2b54:	00078b93          	mv	s7,a5
    2b58:	06400793          	li	a5,100
    2b5c:	00fbf463          	bgeu	s7,a5,2b64 <game_step_events+0x3a8>
    2b60:	06400b93          	li	s7,100
    2b64:	01e00b13          	li	s6,30
    2b68:	036c7b33          	remu	s6,s8,s6
    2b6c:	0c0b0663          	beqz	s6,2c38 <game_step_events+0x47c>
    2b70:	03c00b13          	li	s6,60
    2b74:	036c7b33          	remu	s6,s8,s6
    2b78:	120b0063          	beqz	s6,2c98 <game_step_events+0x4dc>
    2b7c:	05a00d93          	li	s11,90
    2b80:	03bc7db3          	remu	s11,s8,s11
    2b84:	060d9463          	bnez	s11,2bec <game_step_events+0x430>
    2b88:	00012737          	lui	a4,0x12
    2b8c:	00e40733          	add	a4,s0,a4
    2b90:	00472783          	lw	a5,4(a4) # 12004 <game+0x5aac>
    2b94:	004b9813          	slli	a6,s7,0x4
    2b98:	00d79693          	slli	a3,a5,0xd
    2b9c:	00d7c7b3          	xor	a5,a5,a3
    2ba0:	0117d693          	srli	a3,a5,0x11
    2ba4:	00d7c7b3          	xor	a5,a5,a3
    2ba8:	00579693          	slli	a3,a5,0x5
    2bac:	00d7c7b3          	xor	a5,a5,a3
    2bb0:	00f72223          	sw	a5,4(a4)
    2bb4:	0ff7fb13          	zext.b	s6,a5
    2bb8:	06400793          	li	a5,100
    2bbc:	02f85cb3          	divu	s9,a6,a5
    2bc0:	008d9613          	slli	a2,s11,0x8
    2bc4:	00200793          	li	a5,2
    2bc8:	0a000713          	li	a4,160
    2bcc:	1e000693          	li	a3,480
    2bd0:	00200593          	li	a1,2
    2bd4:	00040513          	mv	a0,s0
    2bd8:	001d8d93          	addi	s11,s11,1
    2bdc:	03965633          	divu	a2,a2,s9
    2be0:	01660633          	add	a2,a2,s6
    2be4:	839ff0ef          	jal	ra,241c <emit>
    2be8:	fdbc9ce3          	bne	s9,s11,2bc0 <game_step_events+0x404>
    2bec:	00600b13          	li	s6,6
    2bf0:	036c7b33          	remu	s6,s8,s6
    2bf4:	e20b10e3          	bnez	s6,2a14 <game_step_events+0x258>
    2bf8:	06400793          	li	a5,100
    2bfc:	02fbdbb3          	divu	s7,s7,a5
    2c00:	00500793          	li	a5,5
    2c04:	02fc0c33          	mul	s8,s8,a5
    2c08:	008b1613          	slli	a2,s6,0x8
    2c0c:	00300793          	li	a5,3
    2c10:	09000713          	li	a4,144
    2c14:	1e000693          	li	a3,480
    2c18:	00300593          	li	a1,3
    2c1c:	00040513          	mv	a0,s0
    2c20:	001b0b13          	addi	s6,s6,1
    2c24:	03765633          	divu	a2,a2,s7
    2c28:	01860633          	add	a2,a2,s8
    2c2c:	ff0ff0ef          	jal	ra,241c <emit>
    2c30:	fd7b1ce3          	bne	s6,s7,2c08 <game_step_events+0x44c>
    2c34:	de1ff06f          	j	2a14 <game_step_events+0x258>
    2c38:	06400813          	li	a6,100
    2c3c:	030bdcb3          	divu	s9,s7,a6
    2c40:	00012db7          	lui	s11,0x12
    2c44:	01b40db3          	add	s11,s0,s11
    2c48:	0f100d13          	li	s10,241
    2c4c:	004da683          	lw	a3,4(s11) # 12004 <game+0x5aac>
    2c50:	06000713          	li	a4,96
    2c54:	04000613          	li	a2,64
    2c58:	00d69793          	slli	a5,a3,0xd
    2c5c:	00f6c6b3          	xor	a3,a3,a5
    2c60:	0116d793          	srli	a5,a3,0x11
    2c64:	00f6c6b3          	xor	a3,a3,a5
    2c68:	00569793          	slli	a5,a3,0x5
    2c6c:	00f6c6b3          	xor	a3,a3,a5
    2c70:	00dda223          	sw	a3,4(s11)
    2c74:	00400793          	li	a5,4
    2c78:	00000593          	li	a1,0
    2c7c:	00040513          	mv	a0,s0
    2c80:	001b0b13          	addi	s6,s6,1
    2c84:	03a6f6b3          	remu	a3,a3,s10
    2c88:	16868693          	addi	a3,a3,360 # 1168 <engine_queue_space+0x4>
    2c8c:	f90ff0ef          	jal	ra,241c <emit>
    2c90:	fb9b1ee3          	bne	s6,s9,2c4c <game_step_events+0x490>
    2c94:	eddff06f          	j	2b70 <game_step_events+0x3b4>
    2c98:	00700d93          	li	s11,7
    2c9c:	03bb8db3          	mul	s11,s7,s11
    2ca0:	06400793          	li	a5,100
    2ca4:	03000d13          	li	s10,48
    2ca8:	02fdddb3          	divu	s11,s11,a5
    2cac:	fffd8c93          	addi	s9,s11,-1
    2cb0:	03ab0633          	mul	a2,s6,s10
    2cb4:	00300793          	li	a5,3
    2cb8:	07000713          	li	a4,112
    2cbc:	1e000693          	li	a3,480
    2cc0:	00100593          	li	a1,1
    2cc4:	00040513          	mv	a0,s0
    2cc8:	001b0b13          	addi	s6,s6,1
    2ccc:	03965633          	divu	a2,a2,s9
    2cd0:	02860613          	addi	a2,a2,40
    2cd4:	f48ff0ef          	jal	ra,241c <emit>
    2cd8:	fdbb1ce3          	bne	s6,s11,2cb0 <game_step_events+0x4f4>
    2cdc:	ea1ff06f          	j	2b7c <game_step_events+0x3c0>
    2ce0:	00000a13          	li	s4,0
    2ce4:	00012e23          	sw	zero,28(sp)
    2ce8:	da9ff06f          	j	2a90 <game_step_events+0x2d4>
    2cec:	000087b7          	lui	a5,0x8
    2cf0:	00fa87b3          	add	a5,s5,a5
    2cf4:	00179793          	slli	a5,a5,0x1
    2cf8:	00f407b3          	add	a5,s0,a5
    2cfc:	0007d303          	lhu	t1,0(a5) # 8000 <__global_pointer$+0x880>
    2d00:	00100693          	li	a3,1
    2d04:	00531b13          	slli	s6,t1,0x5
    2d08:	016407b3          	add	a5,s0,s6
    2d0c:	01c7c703          	lbu	a4,28(a5)
    2d10:	0007a503          	lw	a0,0(a5)
    2d14:	0047a583          	lw	a1,4(a5)
    2d18:	00e12a23          	sw	a4,20(sp)
    2d1c:	02d71463          	bne	a4,a3,2d44 <game_step_events+0x588>
    2d20:	0167d703          	lhu	a4,22(a5)
    2d24:	01e00693          	li	a3,30
    2d28:	00d71e63          	bne	a4,a3,2d44 <game_step_events+0x588>
    2d2c:	00c7a703          	lw	a4,12(a5)
    2d30:	0087a683          	lw	a3,8(a5)
    2d34:	40e00733          	neg	a4,a4
    2d38:	40d006b3          	neg	a3,a3
    2d3c:	00d7a423          	sw	a3,8(a5)
    2d40:	00e7a623          	sw	a4,12(a5)
    2d44:	0087ae03          	lw	t3,8(a5)
    2d48:	00c7a883          	lw	a7,12(a5)
    2d4c:	01c50db3          	add	s11,a0,t3
    2d50:	01158d33          	add	s10,a1,a7
    2d54:	01b7a023          	sw	s11,0(a5)
    2d58:	01a7a223          	sw	s10,4(a5)
    2d5c:	016407b3          	add	a5,s0,s6
    2d60:	0167d703          	lhu	a4,22(a5)
    2d64:	017d8f33          	add	t5,s11,s7
    2d68:	00170713          	addi	a4,a4,1
    2d6c:	00e79b23          	sh	a4,22(a5)
    2d70:	01a7c783          	lbu	a5,26(a5)
    2d74:	12079863          	bnez	a5,2ea4 <game_step_events+0x6e8>
    2d78:	02412803          	lw	a6,36(sp)
    2d7c:	030ca683          	lw	a3,48(s9)
    2d80:	02cca603          	lw	a2,44(s9)
    2d84:	410585b3          	sub	a1,a1,a6
    2d88:	02012803          	lw	a6,32(sp)
    2d8c:	800b8793          	addi	a5,s7,-2048 # 7800 <__global_pointer$+0x80>
    2d90:	70000713          	li	a4,1792
    2d94:	40dd06b3          	sub	a3,s10,a3
    2d98:	40cd8633          	sub	a2,s11,a2
    2d9c:	41050533          	sub	a0,a0,a6
    2da0:	03e12423          	sw	t5,40(sp)
    2da4:	f18ff0ef          	jal	ra,24bc <game_sweep>
    2da8:	00157793          	andi	a5,a0,1
    2dac:	02812f03          	lw	t5,40(sp)
    2db0:	04078a63          	beqz	a5,2e04 <game_step_events+0x648>
    2db4:	038cd783          	lhu	a5,56(s9)
    2db8:	04079663          	bnez	a5,2e04 <game_step_events+0x648>
    2dbc:	046cc783          	lbu	a5,70(s9)
    2dc0:	04079263          	bnez	a5,2e04 <game_step_events+0x648>
    2dc4:	024ca783          	lw	a5,36(s9)
    2dc8:	07800713          	li	a4,120
    2dcc:	02ec9c23          	sh	a4,56(s9)
    2dd0:	00178793          	addi	a5,a5,1
    2dd4:	02fca223          	sw	a5,36(s9)
    2dd8:	040cc783          	lbu	a5,64(s9)
    2ddc:	fff78793          	addi	a5,a5,-1
    2de0:	0ff7f793          	zext.b	a5,a5
    2de4:	04fc8023          	sb	a5,64(s9)
    2de8:	00079663          	bnez	a5,2df4 <game_step_events+0x638>
    2dec:	00100793          	li	a5,1
    2df0:	04fc81a3          	sb	a5,67(s9)
    2df4:	000a8593          	mv	a1,s5
    2df8:	00040513          	mv	a0,s0
    2dfc:	bd0ff0ef          	jal	ra,21cc <remove_at>
    2e00:	ca5ff06f          	j	2aa4 <game_step_events+0x2e8>
    2e04:	00357513          	andi	a0,a0,3
    2e08:	00200793          	li	a5,2
    2e0c:	02f50663          	beq	a0,a5,2e38 <game_step_events+0x67c>
    2e10:	03ec7e63          	bgeu	s8,t5,2e4c <game_step_events+0x690>
    2e14:	000107b7          	lui	a5,0x10
    2e18:	00fd8e33          	add	t3,s11,a5
    2e1c:	0005c7b7          	lui	a5,0x5c
    2e20:	0dc7fe63          	bgeu	a5,t3,2efc <game_step_events+0x740>
    2e24:	01640333          	add	t1,s0,s6
    2e28:	01435783          	lhu	a5,20(t1)
    2e2c:	fff78793          	addi	a5,a5,-1 # 5bfff <__freertos_irq_stack_top+0x3ca5f>
    2e30:	00f31a23          	sh	a5,20(t1)
    2e34:	fc1ff06f          	j	2df4 <game_step_events+0x638>
    2e38:	016407b3          	add	a5,s0,s6
    2e3c:	01d7c703          	lbu	a4,29(a5)
    2e40:	02070c63          	beqz	a4,2e78 <game_step_events+0x6bc>
    2e44:	000407b7          	lui	a5,0x40
    2e48:	0be7e263          	bltu	a5,t5,2eec <game_step_events+0x730>
    2e4c:	ffffe7b7          	lui	a5,0xffffe
    2e50:	12fd4463          	blt	s10,a5,2f78 <game_step_events+0x7bc>
    2e54:	0002f7b7          	lui	a5,0x2f
    2e58:	0ba7c663          	blt	a5,s10,2f04 <game_step_events+0x748>
    2e5c:	01640333          	add	t1,s0,s6
    2e60:	01435783          	lhu	a5,20(t1)
    2e64:	fff78793          	addi	a5,a5,-1 # 2efff <__freertos_irq_stack_top+0xfa5f>
    2e68:	01079793          	slli	a5,a5,0x10
    2e6c:	0107d793          	srli	a5,a5,0x10
    2e70:	00f31a23          	sh	a5,20(t1)
    2e74:	0b80006f          	j	2f2c <game_step_events+0x770>
    2e78:	00100713          	li	a4,1
    2e7c:	00e78ea3          	sb	a4,29(a5)
    2e80:	000127b7          	lui	a5,0x12
    2e84:	00f407b3          	add	a5,s0,a5
    2e88:	0187a703          	lw	a4,24(a5) # 12018 <game+0x5ac0>
    2e8c:	00170713          	addi	a4,a4,1
    2e90:	00e7ac23          	sw	a4,24(a5)
    2e94:	0147a703          	lw	a4,20(a5)
    2e98:	00a70713          	addi	a4,a4,10
    2e9c:	00e7aa23          	sw	a4,20(a5)
    2ea0:	fa5ff06f          	j	2e44 <game_step_events+0x688>
    2ea4:	03ccde83          	lhu	t4,60(s9)
    2ea8:	03d12623          	sw	t4,44(sp)
    2eac:	f60e82e3          	beqz	t4,2e10 <game_step_events+0x654>
    2eb0:	00002737          	lui	a4,0x2
    2eb4:	ffffa2b7          	lui	t0,0xffffa
    2eb8:	fffe2fb7          	lui	t6,0xfffe2
    2ebc:	f0070793          	addi	a5,a4,-256 # 1f00 <platform_snapshot+0x8>
    2ec0:	00078713          	mv	a4,a5
    2ec4:	005d06b3          	add	a3,s10,t0
    2ec8:	01fd8633          	add	a2,s11,t6
    2ecc:	005585b3          	add	a1,a1,t0
    2ed0:	01f50533          	add	a0,a0,t6
    2ed4:	03e12423          	sw	t5,40(sp)
    2ed8:	de4ff0ef          	jal	ra,24bc <game_sweep>
    2edc:	02c12e83          	lw	t4,44(sp)
    2ee0:	04051c63          	bnez	a0,2f38 <game_step_events+0x77c>
    2ee4:	02812f03          	lw	t5,40(sp)
    2ee8:	f7ec72e3          	bgeu	s8,t5,2e4c <game_step_events+0x690>
    2eec:	000107b7          	lui	a5,0x10
    2ef0:	00fd87b3          	add	a5,s11,a5
    2ef4:	0005c737          	lui	a4,0x5c
    2ef8:	f2f766e3          	bltu	a4,a5,2e24 <game_step_events+0x668>
    2efc:	ffff07b7          	lui	a5,0xffff0
    2f00:	f2fd42e3          	blt	s10,a5,2e24 <game_step_events+0x668>
    2f04:	0003d7b7          	lui	a5,0x3d
    2f08:	f1a7cee3          	blt	a5,s10,2e24 <game_step_events+0x668>
    2f0c:	01640333          	add	t1,s0,s6
    2f10:	01435783          	lhu	a5,20(t1)
    2f14:	fff78793          	addi	a5,a5,-1 # 3cfff <__freertos_irq_stack_top+0x1da5f>
    2f18:	01079793          	slli	a5,a5,0x10
    2f1c:	0107d793          	srli	a5,a5,0x10
    2f20:	00f31a23          	sh	a5,20(t1)
    2f24:	ec0788e3          	beqz	a5,2df4 <game_step_events+0x638>
    2f28:	01412783          	lw	a5,20(sp)
    2f2c:	ec0784e3          	beqz	a5,2df4 <game_step_events+0x638>
    2f30:	001a8a93          	addi	s5,s5,1
    2f34:	b71ff06f          	j	2aa4 <game_step_events+0x2e8>
    2f38:	014ca783          	lw	a5,20(s9)
    2f3c:	fffe8e93          	addi	t4,t4,-1
    2f40:	010e9e93          	slli	t4,t4,0x10
    2f44:	06478713          	addi	a4,a5,100
    2f48:	010ede93          	srli	t4,t4,0x10
    2f4c:	00ecaa23          	sw	a4,20(s9)
    2f50:	03dc9e23          	sh	t4,60(s9)
    2f54:	ea0e90e3          	bnez	t4,2df4 <game_step_events+0x638>
    2f58:	028ca703          	lw	a4,40(s9)
    2f5c:	44c78793          	addi	a5,a5,1100
    2f60:	00fcaa23          	sw	a5,20(s9)
    2f64:	00170713          	addi	a4,a4,1 # 5c001 <__freertos_irq_stack_top+0x3ca61>
    2f68:	0b400793          	li	a5,180
    2f6c:	02eca423          	sw	a4,40(s9)
    2f70:	02fc9f23          	sh	a5,62(s9)
    2f74:	e81ff06f          	j	2df4 <game_step_events+0x638>
    2f78:	ffff07b7          	lui	a5,0xffff0
    2f7c:	eafd44e3          	blt	s10,a5,2e24 <game_step_events+0x668>
    2f80:	f8dff06f          	j	2f0c <game_step_events+0x750>

00002f84 <game_timer_init>:
    2f84:	00000793          	li	a5,0
    2f88:	00000813          	li	a6,0
    2f8c:	00b52023          	sw	a1,0(a0)
    2f90:	00c52223          	sw	a2,4(a0)
    2f94:	00f52823          	sw	a5,16(a0)
    2f98:	01052a23          	sw	a6,20(a0)
    2f9c:	00052423          	sw	zero,8(a0)
    2fa0:	00008067          	ret

00002fa4 <game_timer_due>:
    2fa4:	fd010113          	addi	sp,sp,-48
    2fa8:	02812423          	sw	s0,40(sp)
    2fac:	02112623          	sw	ra,44(sp)
    2fb0:	02912223          	sw	s1,36(sp)
    2fb4:	03212023          	sw	s2,32(sp)
    2fb8:	01312e23          	sw	s3,28(sp)
    2fbc:	00052783          	lw	a5,0(a0)
    2fc0:	00b52023          	sw	a1,0(a0)
    2fc4:	00050413          	mv	s0,a0
    2fc8:	02060c63          	beqz	a2,3000 <game_timer_due+0x5c>
    2fcc:	00000793          	li	a5,0
    2fd0:	00000813          	li	a6,0
    2fd4:	00f52823          	sw	a5,16(a0)
    2fd8:	01052a23          	sw	a6,20(a0)
    2fdc:	00000913          	li	s2,0
    2fe0:	02c12083          	lw	ra,44(sp)
    2fe4:	02812403          	lw	s0,40(sp)
    2fe8:	02412483          	lw	s1,36(sp)
    2fec:	01c12983          	lw	s3,28(sp)
    2ff0:	00090513          	mv	a0,s2
    2ff4:	02012903          	lw	s2,32(sp)
    2ff8:	03010113          	addi	sp,sp,48
    2ffc:	00008067          	ret
    3000:	40f585b3          	sub	a1,a1,a5
    3004:	03c00793          	li	a5,60
    3008:	02f584b3          	mul	s1,a1,a5
    300c:	01052983          	lw	s3,16(a0)
    3010:	00452603          	lw	a2,4(a0)
    3014:	02f5b5b3          	mulhu	a1,a1,a5
    3018:	01452783          	lw	a5,20(a0)
    301c:	013489b3          	add	s3,s1,s3
    3020:	0099b4b3          	sltu	s1,s3,s1
    3024:	01352823          	sw	s3,16(a0)
    3028:	00f585b3          	add	a1,a1,a5
    302c:	00b484b3          	add	s1,s1,a1
    3030:	00952a23          	sw	s1,20(a0)
    3034:	fa0604e3          	beqz	a2,2fdc <game_timer_due+0x38>
    3038:	00000693          	li	a3,0
    303c:	00098513          	mv	a0,s3
    3040:	00048593          	mv	a1,s1
    3044:	00c12623          	sw	a2,12(sp)
    3048:	154030ef          	jal	ra,619c <__udivdi3>
    304c:	00c12603          	lw	a2,12(sp)
    3050:	00050913          	mv	s2,a0
    3054:	00000693          	li	a3,0
    3058:	00098513          	mv	a0,s3
    305c:	00048593          	mv	a1,s1
    3060:	5f4030ef          	jal	ra,6654 <__umoddi3>
    3064:	00a42823          	sw	a0,16(s0)
    3068:	00b42a23          	sw	a1,20(s0)
    306c:	00100793          	li	a5,1
    3070:	f727f8e3          	bgeu	a5,s2,2fe0 <game_timer_due+0x3c>
    3074:	00842783          	lw	a5,8(s0)
    3078:	fff78793          	addi	a5,a5,-1 # fffeffff <__freertos_irq_stack_top+0xfffd0a5f>
    307c:	012787b3          	add	a5,a5,s2
    3080:	00f42423          	sw	a5,8(s0)
    3084:	f5dff06f          	j	2fe0 <game_timer_due+0x3c>

00003088 <game_hud_assets>:
    3088:	fc010113          	addi	sp,sp,-64
    308c:	02812e23          	sw	s0,60(sp)
    3090:	02912c23          	sw	s1,56(sp)
    3094:	03212a23          	sw	s2,52(sp)
    3098:	03312823          	sw	s3,48(sp)
    309c:	03412623          	sw	s4,44(sp)
    30a0:	03512423          	sw	s5,40(sp)
    30a4:	03612223          	sw	s6,36(sp)
    30a8:	03712023          	sw	s7,32(sp)
    30ac:	01812e23          	sw	s8,28(sp)
    30b0:	01912c23          	sw	s9,24(sp)
    30b4:	01a12a23          	sw	s10,20(sp)
    30b8:	01b12823          	sw	s11,16(sp)
    30bc:	00d12423          	sw	a3,8(sp)
    30c0:	20050663          	beqz	a0,32cc <game_hud_assets+0x244>
    30c4:	00050813          	mv	a6,a0
    30c8:	ffe00513          	li	a0,-2
    30cc:	20058263          	beqz	a1,32d0 <game_hud_assets+0x248>
    30d0:	00100793          	li	a5,1
    30d4:	00f70663          	beq	a4,a5,30e0 <game_hud_assets+0x58>
    30d8:	00400793          	li	a5,4
    30dc:	1ef71a63          	bne	a4,a5,32d0 <game_hud_assets+0x248>
    30e0:	07f67793          	andi	a5,a2,127
    30e4:	ffe00513          	li	a0,-2
    30e8:	1e079463          	bnez	a5,32d0 <game_hud_assets+0x248>
    30ec:	01000293          	li	t0,16
    30f0:	02e2d2b3          	divu	t0,t0,a4
    30f4:	40080693          	addi	a3,a6,1024 # 12400 <game+0x5ea8>
    30f8:	00d12223          	sw	a3,4(sp)
    30fc:	00007fb7          	lui	t6,0x7
    3100:	00010eb7          	lui	t4,0x10
    3104:	00175c13          	srli	s8,a4,0x1
    3108:	c60f8f93          	addi	t6,t6,-928 # 6c60 <labels.2>
    310c:	34080793          	addi	a5,a6,832
    3110:	00000313          	li	t1,0
    3114:	00c00913          	li	s2,12
    3118:	81fe8e93          	addi	t4,t4,-2017 # f81f <game+0x32c7>
    311c:	01029693          	slli	a3,t0,0x10
    3120:	0106d693          	srli	a3,a3,0x10
    3124:	00d12023          	sw	a3,0(sp)
    3128:	000076b7          	lui	a3,0x7
    312c:	b6868693          	addi	a3,a3,-1176 # 6b68 <font.1>
    3130:	00d12623          	sw	a3,12(sp)
    3134:	000fab83          	lw	s7,0(t6)
    3138:	00000f13          	li	t5,0
    313c:	0080006f          	j	3144 <game_hud_assets+0xbc>
    3140:	001f0f13          	addi	t5,t5,1
    3144:	01eb86b3          	add	a3,s7,t5
    3148:	0006c683          	lbu	a3,0(a3)
    314c:	fe069ae3          	bnez	a3,3140 <game_hud_assets+0xb8>
    3150:	032f03b3          	mul	t2,t5,s2
    3154:	00812803          	lw	a6,8(sp)
    3158:	02e3d3b3          	divu	t2,t2,a4
    315c:	00139e13          	slli	t3,t2,0x1
    3160:	00fe0e13          	addi	t3,t3,15
    3164:	ff0e7e13          	andi	t3,t3,-16
    3168:	03c286b3          	mul	a3,t0,t3
    316c:	07f68693          	addi	a3,a3,127
    3170:	f806f693          	andi	a3,a3,-128
    3174:	00d30533          	add	a0,t1,a3
    3178:	18a86863          	bltu	a6,a0,3308 <game_hud_assets+0x280>
    317c:	00660833          	add	a6,a2,t1
    3180:	00d80433          	add	s0,a6,a3
    3184:	00c834b3          	sltu	s1,a6,a2
    3188:	010438b3          	sltu	a7,s0,a6
    318c:	009888b3          	add	a7,a7,s1
    3190:	16089c63          	bnez	a7,3308 <game_hud_assets+0x280>
    3194:	100008b7          	lui	a7,0x10000
    3198:	1688e863          	bltu	a7,s0,3308 <game_hud_assets+0x280>
    319c:	0107a023          	sw	a6,0(a5)
    31a0:	00012803          	lw	a6,0(sp)
    31a4:	fff00893          	li	a7,-1
    31a8:	01c7a223          	sw	t3,4(a5)
    31ac:	01079523          	sh	a6,10(a5)
    31b0:	81f00813          	li	a6,-2017
    31b4:	01079623          	sh	a6,12(a5)
    31b8:	00100813          	li	a6,1
    31bc:	01078723          	sb	a6,14(a5)
    31c0:	0107a823          	sw	a6,16(a5)
    31c4:	00779423          	sh	t2,8(a5)
    31c8:	011787a3          	sb	a7,15(a5)
    31cc:	0007aa23          	sw	zero,20(a5)
    31d0:	0007ac23          	sw	zero,24(a5)
    31d4:	0007ae23          	sw	zero,28(a5)
    31d8:	00658333          	add	t1,a1,t1
    31dc:	00000813          	li	a6,0
    31e0:	02d81463          	bne	a6,a3,3208 <game_hud_assets+0x180>
    31e4:	00000a13          	li	s4,0
    31e8:	000c0a93          	mv	s5,s8
    31ec:	00000b13          	li	s6,0
    31f0:	0c5b0263          	beq	s6,t0,32b4 <game_hud_assets+0x22c>
    31f4:	001adc93          	srli	s9,s5,0x1
    31f8:	014304b3          	add	s1,t1,s4
    31fc:	000c0413          	mv	s0,s8
    3200:	00000993          	li	s3,0
    3204:	09c0006f          	j	32a0 <game_hud_assets+0x218>
    3208:	010308b3          	add	a7,t1,a6
    320c:	00088023          	sb	zero,0(a7) # 10000000 <__freertos_irq_stack_top+0xffe0a60>
    3210:	00180813          	addi	a6,a6,1
    3214:	fcdff06f          	j	31e0 <game_hud_assets+0x158>
    3218:	03245833          	divu	a6,s0,s2
    321c:	000e8693          	mv	a3,t4
    3220:	07e87463          	bgeu	a6,t5,3288 <game_hud_assets+0x200>
    3224:	032478b3          	remu	a7,s0,s2
    3228:	00900d93          	li	s11,9
    322c:	051dee63          	bltu	s11,a7,3288 <game_hud_assets+0x200>
    3230:	010b8833          	add	a6,s7,a6
    3234:	00084803          	lbu	a6,0(a6)
    3238:	01900d13          	li	s10,25
    323c:	fbf80813          	addi	a6,a6,-65
    3240:	0ff87d93          	zext.b	s11,a6
    3244:	05bd6263          	bltu	s10,s11,3288 <game_hud_assets+0x200>
    3248:	00600d13          	li	s10,6
    324c:	039d6e63          	bltu	s10,s9,3288 <game_hud_assets+0x200>
    3250:	01000693          	li	a3,16
    3254:	0018d893          	srli	a7,a7,0x1
    3258:	0116d8b3          	srl	a7,a3,a7
    325c:	00700693          	li	a3,7
    3260:	02d80833          	mul	a6,a6,a3
    3264:	00c12683          	lw	a3,12(sp)
    3268:	01068833          	add	a6,a3,a6
    326c:	01980833          	add	a6,a6,s9
    3270:	00084683          	lbu	a3,0(a6)
    3274:	00d8f8b3          	and	a7,a7,a3
    3278:	7ff00693          	li	a3,2047
    327c:	00089663          	bnez	a7,3288 <game_hud_assets+0x200>
    3280:	000106b7          	lui	a3,0x10
    3284:	81f68693          	addi	a3,a3,-2017 # f81f <game+0x32c7>
    3288:	00d48023          	sb	a3,0(s1)
    328c:	0086d693          	srli	a3,a3,0x8
    3290:	00d480a3          	sb	a3,1(s1)
    3294:	00198993          	addi	s3,s3,1
    3298:	00248493          	addi	s1,s1,2
    329c:	00e40433          	add	s0,s0,a4
    32a0:	f6799ce3          	bne	s3,t2,3218 <game_hud_assets+0x190>
    32a4:	001b0b13          	addi	s6,s6,1
    32a8:	00ea8ab3          	add	s5,s5,a4
    32ac:	01ca0a33          	add	s4,s4,t3
    32b0:	f41ff06f          	j	31f0 <game_hud_assets+0x168>
    32b4:	00412683          	lw	a3,4(sp)
    32b8:	02078793          	addi	a5,a5,32
    32bc:	004f8f93          	addi	t6,t6,4
    32c0:	00d78863          	beq	a5,a3,32d0 <game_hud_assets+0x248>
    32c4:	00050313          	mv	t1,a0
    32c8:	e6dff06f          	j	3134 <game_hud_assets+0xac>
    32cc:	ffe00513          	li	a0,-2
    32d0:	03c12403          	lw	s0,60(sp)
    32d4:	03812483          	lw	s1,56(sp)
    32d8:	03412903          	lw	s2,52(sp)
    32dc:	03012983          	lw	s3,48(sp)
    32e0:	02c12a03          	lw	s4,44(sp)
    32e4:	02812a83          	lw	s5,40(sp)
    32e8:	02412b03          	lw	s6,36(sp)
    32ec:	02012b83          	lw	s7,32(sp)
    32f0:	01c12c03          	lw	s8,28(sp)
    32f4:	01812c83          	lw	s9,24(sp)
    32f8:	01412d03          	lw	s10,20(sp)
    32fc:	01012d83          	lw	s11,16(sp)
    3300:	04010113          	addi	sp,sp,64
    3304:	00008067          	ret
    3308:	ffc00513          	li	a0,-4
    330c:	fc5ff06f          	j	32d0 <game_hud_assets+0x248>

00003310 <game_hud_observe>:
    3310:	0005a703          	lw	a4,0(a1) # 1000 <_start>
    3314:	fe010113          	addi	sp,sp,-32
    3318:	00812c23          	sw	s0,24(sp)
    331c:	01412423          	sw	s4,8(sp)
    3320:	01512223          	sw	s5,4(sp)
    3324:	00112e23          	sw	ra,28(sp)
    3328:	00912a23          	sw	s1,20(sp)
    332c:	01212823          	sw	s2,16(sp)
    3330:	01312623          	sw	s3,12(sp)
    3334:	01612023          	sw	s6,0(sp)
    3338:	00e52423          	sw	a4,8(a0)
    333c:	0505a703          	lw	a4,80(a1)
    3340:	0e05aa03          	lw	s4,224(a1)
    3344:	0e45aa83          	lw	s5,228(a1)
    3348:	00e52823          	sw	a4,16(a0)
    334c:	0545a703          	lw	a4,84(a1)
    3350:	00050413          	mv	s0,a0
    3354:	00e52a23          	sw	a4,20(a0)
    3358:	01852703          	lw	a4,24(a0)
    335c:	02071e63          	bnez	a4,3398 <game_hud_observe+0x88>
    3360:	00100793          	li	a5,1
    3364:	00f52c23          	sw	a5,24(a0)
    3368:	03452023          	sw	s4,32(a0)
    336c:	03552223          	sw	s5,36(a0)
    3370:	01c12083          	lw	ra,28(sp)
    3374:	01812403          	lw	s0,24(sp)
    3378:	01412483          	lw	s1,20(sp)
    337c:	01012903          	lw	s2,16(sp)
    3380:	00c12983          	lw	s3,12(sp)
    3384:	00812a03          	lw	s4,8(sp)
    3388:	00412a83          	lw	s5,4(sp)
    338c:	00012b03          	lw	s6,0(sp)
    3390:	02010113          	addi	sp,sp,32
    3394:	00008067          	ret
    3398:	00060793          	mv	a5,a2
    339c:	00068493          	mv	s1,a3
    33a0:	02852603          	lw	a2,40(a0)
    33a4:	02c5a683          	lw	a3,44(a1)
    33a8:	02c52703          	lw	a4,44(a0)
    33ac:	01c52903          	lw	s2,28(a0)
    33b0:	00c68633          	add	a2,a3,a2
    33b4:	00d636b3          	sltu	a3,a2,a3
    33b8:	00e686b3          	add	a3,a3,a4
    33bc:	00190913          	addi	s2,s2,1
    33c0:	02c52423          	sw	a2,40(a0)
    33c4:	02d52623          	sw	a3,44(a0)
    33c8:	01252e23          	sw	s2,28(a0)
    33cc:	fa0482e3          	beqz	s1,3370 <game_hud_observe+0x60>
    33d0:	02052983          	lw	s3,32(a0)
    33d4:	02452703          	lw	a4,36(a0)
    33d8:	413a09b3          	sub	s3,s4,s3
    33dc:	013a35b3          	sltu	a1,s4,s3
    33e0:	40ea8733          	sub	a4,s5,a4
    33e4:	40b70b33          	sub	s6,a4,a1
    33e8:	00b71463          	bne	a4,a1,33f0 <game_hud_observe+0xe0>
    33ec:	f899e2e3          	bltu	s3,s1,3370 <game_hud_observe+0x60>
    33f0:	00d66733          	or	a4,a2,a3
    33f4:	f6070ee3          	beqz	a4,3370 <game_hud_observe+0x60>
    33f8:	02f905b3          	mul	a1,s2,a5
    33fc:	01f69713          	slli	a4,a3,0x1f
    3400:	00165513          	srli	a0,a2,0x1
    3404:	00a76533          	or	a0,a4,a0
    3408:	0016d713          	srli	a4,a3,0x1
    340c:	02f937b3          	mulhu	a5,s2,a5
    3410:	00a58533          	add	a0,a1,a0
    3414:	00b535b3          	sltu	a1,a0,a1
    3418:	00e787b3          	add	a5,a5,a4
    341c:	00f585b3          	add	a1,a1,a5
    3420:	57d020ef          	jal	ra,619c <__udivdi3>
    3424:	032485b3          	mul	a1,s1,s2
    3428:	00a42023          	sw	a0,0(s0)
    342c:	01fb1793          	slli	a5,s6,0x1f
    3430:	0019d513          	srli	a0,s3,0x1
    3434:	00a7e533          	or	a0,a5,a0
    3438:	001b5793          	srli	a5,s6,0x1
    343c:	00098613          	mv	a2,s3
    3440:	000b0693          	mv	a3,s6
    3444:	0324b4b3          	mulhu	s1,s1,s2
    3448:	00a58533          	add	a0,a1,a0
    344c:	00b535b3          	sltu	a1,a0,a1
    3450:	00f484b3          	add	s1,s1,a5
    3454:	009585b3          	add	a1,a1,s1
    3458:	545020ef          	jal	ra,619c <__udivdi3>
    345c:	00000793          	li	a5,0
    3460:	00000813          	li	a6,0
    3464:	00a42223          	sw	a0,4(s0)
    3468:	03442023          	sw	s4,32(s0)
    346c:	03542223          	sw	s5,36(s0)
    3470:	02f42423          	sw	a5,40(s0)
    3474:	03042623          	sw	a6,44(s0)
    3478:	00042e23          	sw	zero,28(s0)
    347c:	ef5ff06f          	j	3370 <game_hud_observe+0x60>

00003480 <game_hud_export>:
    3480:	1a050c63          	beqz	a0,3638 <game_hud_export+0x1b8>
    3484:	00050793          	mv	a5,a0
    3488:	ffe00513          	li	a0,-2
    348c:	1a058a63          	beqz	a1,3640 <game_hud_export+0x1c0>
    3490:	00100513          	li	a0,1
    3494:	00a70863          	beq	a4,a0,34a4 <game_hud_export+0x24>
    3498:	00400813          	li	a6,4
    349c:	ffe00513          	li	a0,-2
    34a0:	1b071063          	bne	a4,a6,3640 <game_hud_export+0x1c0>
    34a4:	ffc00513          	li	a0,-4
    34a8:	18c6ec63          	bltu	a3,a2,3640 <game_hud_export+0x1c0>
    34ac:	40c686b3          	sub	a3,a3,a2
    34b0:	04100813          	li	a6,65
    34b4:	18d87663          	bgeu	a6,a3,3640 <game_hud_export+0x1c0>
    34b8:	3e800e93          	li	t4,1000
    34bc:	02eedeb3          	divu	t4,t4,a4
    34c0:	0007a683          	lw	a3,0(a5)
    34c4:	fb010113          	addi	sp,sp,-80
    34c8:	00007837          	lui	a6,0x7
    34cc:	00d12c23          	sw	a3,24(sp)
    34d0:	0047a683          	lw	a3,4(a5)
    34d4:	04812623          	sw	s0,76(sp)
    34d8:	04912423          	sw	s1,72(sp)
    34dc:	00d12e23          	sw	a3,28(sp)
    34e0:	0087a683          	lw	a3,8(a5)
    34e4:	05212223          	sw	s2,68(sp)
    34e8:	05312023          	sw	s3,64(sp)
    34ec:	02d12023          	sw	a3,32(sp)
    34f0:	00c7a683          	lw	a3,12(a5)
    34f4:	03412e23          	sw	s4,60(sp)
    34f8:	03512c23          	sw	s5,56(sp)
    34fc:	02d12223          	sw	a3,36(sp)
    3500:	0107a683          	lw	a3,16(a5)
    3504:	0147a783          	lw	a5,20(a5)
    3508:	03612a23          	sw	s6,52(sp)
    350c:	02d12423          	sw	a3,40(sp)
    3510:	02f12623          	sw	a5,44(sp)
    3514:	b5080813          	addi	a6,a6,-1200 # 6b50 <ys.0>
    3518:	01810e13          	addi	t3,sp,24
    351c:	01a00513          	li	a0,26
    3520:	0ff00493          	li	s1,255
    3524:	fe0002b7          	lui	t0,0xfe000
    3528:	00a00393          	li	t2,10
    352c:	00900913          	li	s2,9
    3530:	fff00993          	li	s3,-1
    3534:	02000413          	li	s0,32
    3538:	00082683          	lw	a3,0(a6)
    353c:	00461793          	slli	a5,a2,0x4
    3540:	00f587b3          	add	a5,a1,a5
    3544:	02e6d8b3          	divu	a7,a3,a4
    3548:	000e2303          	lw	t1,0(t3)
    354c:	00c7a423          	sw	a2,8(a5)
    3550:	00160a13          	addi	s4,a2,1
    3554:	01d79023          	sh	t4,0(a5)
    3558:	00a79223          	sh	a0,4(a5)
    355c:	00979323          	sh	s1,6(a5)
    3560:	01179123          	sh	a7,2(a5)
    3564:	005608b3          	add	a7,a2,t0
    3568:	0117a623          	sw	a7,12(a5)
    356c:	00c10893          	addi	a7,sp,12
    3570:	00000613          	li	a2,0
    3574:	00088a93          	mv	s5,a7
    3578:	02737f33          	remu	t5,t1,t2
    357c:	00160613          	addi	a2,a2,1
    3580:	00188893          	addi	a7,a7,1
    3584:	ffe88fa3          	sb	t5,-1(a7)
    3588:	00030f13          	mv	t5,t1
    358c:	02735333          	divu	t1,t1,t2
    3590:	ffe964e3          	bltu	s2,t5,3578 <game_hud_export+0xf8>
    3594:	01668693          	addi	a3,a3,22
    3598:	00060893          	mv	a7,a2
    359c:	000a0313          	mv	t1,s4
    35a0:	3e800f13          	li	t5,1000
    35a4:	02e6d6b3          	divu	a3,a3,a4
    35a8:	01069693          	slli	a3,a3,0x10
    35ac:	4106d693          	srai	a3,a3,0x10
    35b0:	02ef5b33          	divu	s6,t5,a4
    35b4:	fff88893          	addi	a7,a7,-1
    35b8:	011a8fb3          	add	t6,s5,a7
    35bc:	000fcf83          	lbu	t6,0(t6)
    35c0:	0067ac23          	sw	t1,24(a5)
    35c4:	00d79923          	sh	a3,18(a5)
    35c8:	009f8f93          	addi	t6,t6,9
    35cc:	01f79a23          	sh	t6,20(a5)
    35d0:	00530fb3          	add	t6,t1,t0
    35d4:	01378b23          	sb	s3,22(a5)
    35d8:	00078ba3          	sb	zero,23(a5)
    35dc:	01f7ae23          	sw	t6,28(a5)
    35e0:	00130313          	addi	t1,t1,1
    35e4:	010f0f13          	addi	t5,t5,16
    35e8:	01078793          	addi	a5,a5,16
    35ec:	01679023          	sh	s6,0(a5)
    35f0:	fc0890e3          	bnez	a7,35b0 <game_hud_export+0x130>
    35f4:	00150513          	addi	a0,a0,1
    35f8:	01051513          	slli	a0,a0,0x10
    35fc:	01055513          	srli	a0,a0,0x10
    3600:	00ca0633          	add	a2,s4,a2
    3604:	00480813          	addi	a6,a6,4
    3608:	004e0e13          	addi	t3,t3,4
    360c:	f28516e3          	bne	a0,s0,3538 <game_hud_export+0xb8>
    3610:	04c12403          	lw	s0,76(sp)
    3614:	04812483          	lw	s1,72(sp)
    3618:	04412903          	lw	s2,68(sp)
    361c:	04012983          	lw	s3,64(sp)
    3620:	03c12a03          	lw	s4,60(sp)
    3624:	03812a83          	lw	s5,56(sp)
    3628:	03412b03          	lw	s6,52(sp)
    362c:	00060513          	mv	a0,a2
    3630:	05010113          	addi	sp,sp,80
    3634:	00008067          	ret
    3638:	ffe00513          	li	a0,-2
    363c:	00008067          	ret
    3640:	00008067          	ret

00003644 <game_demo_input>:
    3644:	1e000713          	li	a4,480
    3648:	02e57733          	remu	a4,a0,a4
    364c:	07700693          	li	a3,119
    3650:	00050793          	mv	a5,a0
    3654:	02200513          	li	a0,34
    3658:	02e6f063          	bgeu	a3,a4,3678 <game_demo_input+0x34>
    365c:	0ef00693          	li	a3,239
    3660:	03100513          	li	a0,49
    3664:	00e6fa63          	bgeu	a3,a4,3678 <game_demo_input+0x34>
    3668:	16700693          	li	a3,359
    366c:	03200513          	li	a0,50
    3670:	00e6e463          	bltu	a3,a4,3678 <game_demo_input+0x34>
    3674:	02100513          	li	a0,33
    3678:	25800713          	li	a4,600
    367c:	00e79663          	bne	a5,a4,3688 <game_demo_input+0x44>
    3680:	08056513          	ori	a0,a0,128
    3684:	00008067          	ret
    3688:	29400713          	li	a4,660
    368c:	fee78ae3          	beq	a5,a4,3680 <game_demo_input+0x3c>
    3690:	38400713          	li	a4,900
    3694:	00e78663          	beq	a5,a4,36a0 <game_demo_input+0x5c>
    3698:	4b000713          	li	a4,1200
    369c:	00e79463          	bne	a5,a4,36a4 <game_demo_input+0x60>
    36a0:	04056513          	ori	a0,a0,64
    36a4:	00008067          	ret

000036a8 <pixel>:
    36a8:	00859593          	slli	a1,a1,0x8
    36ac:	00054663          	bltz	a0,36b8 <pixel+0x10>
    36b0:	02b54533          	div	a0,a0,a1
    36b4:	00008067          	ret
    36b8:	40a58533          	sub	a0,a1,a0
    36bc:	fff50513          	addi	a0,a0,-1
    36c0:	02b54533          	div	a0,a0,a1
    36c4:	40a00533          	neg	a0,a0
    36c8:	00008067          	ret

000036cc <game_assets_init>:
    36cc:	f9010113          	addi	sp,sp,-112
    36d0:	06812623          	sw	s0,108(sp)
    36d4:	06912423          	sw	s1,104(sp)
    36d8:	07212223          	sw	s2,100(sp)
    36dc:	07312023          	sw	s3,96(sp)
    36e0:	05412e23          	sw	s4,92(sp)
    36e4:	05512c23          	sw	s5,88(sp)
    36e8:	05612a23          	sw	s6,84(sp)
    36ec:	05712823          	sw	s7,80(sp)
    36f0:	05812623          	sw	s8,76(sp)
    36f4:	05912423          	sw	s9,72(sp)
    36f8:	05a12223          	sw	s10,68(sp)
    36fc:	05b12023          	sw	s11,64(sp)
    3700:	00b12a23          	sw	a1,20(sp)
    3704:	02d12023          	sw	a3,32(sp)
    3708:	4c050e63          	beqz	a0,3be4 <game_assets_init+0x518>
    370c:	00050793          	mv	a5,a0
    3710:	ffe00513          	li	a0,-2
    3714:	4c058a63          	beqz	a1,3be8 <game_assets_init+0x51c>
    3718:	00100693          	li	a3,1
    371c:	00d70663          	beq	a4,a3,3728 <game_assets_init+0x5c>
    3720:	00400693          	li	a3,4
    3724:	4cd71263          	bne	a4,a3,3be8 <game_assets_init+0x51c>
    3728:	07f67693          	andi	a3,a2,127
    372c:	ffe00513          	li	a0,-2
    3730:	4a069c63          	bnez	a3,3be8 <game_assets_init+0x51c>
    3734:	00078593          	mv	a1,a5
    3738:	000077b7          	lui	a5,0x7
    373c:	d5478793          	addi	a5,a5,-684 # 6d54 <digits>
    3740:	02f12623          	sw	a5,44(sp)
    3744:	000077b7          	lui	a5,0x7
    3748:	d3078793          	addi	a5,a5,-720 # 6d30 <labels.2>
    374c:	02f12823          	sw	a5,48(sp)
    3750:	000047b7          	lui	a5,0x4
    3754:	9c978793          	addi	a5,a5,-1591 # 39c9 <game_assets_init+0x2fd>
    3758:	02f12a23          	sw	a5,52(sp)
    375c:	000077b7          	lui	a5,0x7
    3760:	00010f37          	lui	t5,0x10
    3764:	c7878793          	addi	a5,a5,-904 # 6c78 <font.1>
    3768:	00175a13          	srli	s4,a4,0x1
    376c:	81018413          	addi	s0,gp,-2032 # 6f90 <colors.0>
    3770:	00000513          	li	a0,0
    3774:	ff700293          	li	t0,-9
    3778:	02000893          	li	a7,32
    377c:	81ff0813          	addi	a6,t5,-2017 # f81f <game+0x32c7>
    3780:	02f12e23          	sw	a5,60(sp)
    3784:	01500793          	li	a5,21
    3788:	00088e13          	mv	t3,a7
    378c:	00d7f663          	bgeu	a5,a3,3798 <game_assets_init+0xcc>
    3790:	01000e13          	li	t3,16
    3794:	04000893          	li	a7,64
    3798:	0000d7b7          	lui	a5,0xd
    379c:	ffb78793          	addi	a5,a5,-5 # cffb <game+0xaa3>
    37a0:	02f12c23          	sw	a5,56(sp)
    37a4:	0600006f          	j	3804 <game_assets_init+0x138>
    37a8:	01400793          	li	a5,20
    37ac:	02f68e63          	beq	a3,a5,37e8 <game_assets_init+0x11c>
    37b0:	00100793          	li	a5,1
    37b4:	04f68263          	beq	a3,a5,37f8 <game_assets_init+0x12c>
    37b8:	00600793          	li	a5,6
    37bc:	16f68263          	beq	a3,a5,3920 <game_assets_init+0x254>
    37c0:	01012783          	lw	a5,16(sp)
    37c4:	ff878293          	addi	t0,a5,-8
    37c8:	00900793          	li	a5,9
    37cc:	1657f263          	bgeu	a5,t0,3930 <game_assets_init+0x264>
    37d0:	01500793          	li	a5,21
    37d4:	01000893          	li	a7,16
    37d8:	faf696e3          	bne	a3,a5,3784 <game_assets_init+0xb8>
    37dc:	2d000e13          	li	t3,720
    37e0:	00400893          	li	a7,4
    37e4:	0200006f          	j	3804 <game_assets_init+0x138>
    37e8:	00b00293          	li	t0,11
    37ec:	02000e13          	li	t3,32
    37f0:	02000893          	li	a7,32
    37f4:	0100006f          	j	3804 <game_assets_init+0x138>
    37f8:	ff800293          	li	t0,-8
    37fc:	04000e13          	li	t3,64
    3800:	04000893          	li	a7,64
    3804:	02e8d8b3          	divu	a7,a7,a4
    3808:	02012303          	lw	t1,32(sp)
    380c:	00050e93          	mv	t4,a0
    3810:	00d12823          	sw	a3,16(sp)
    3814:	02ee5e33          	divu	t3,t3,a4
    3818:	00189393          	slli	t2,a7,0x1
    381c:	00f38393          	addi	t2,t2,15 # 800f <__global_pointer$+0x88f>
    3820:	ff03f393          	andi	t2,t2,-16
    3824:	027e07b3          	mul	a5,t3,t2
    3828:	07f78793          	addi	a5,a5,127
    382c:	f807f793          	andi	a5,a5,-128
    3830:	00a78533          	add	a0,a5,a0
    3834:	3ea36663          	bltu	t1,a0,3c20 <game_assets_init+0x554>
    3838:	01d60333          	add	t1,a2,t4
    383c:	00f304b3          	add	s1,t1,a5
    3840:	00c33933          	sltu	s2,t1,a2
    3844:	0064bfb3          	sltu	t6,s1,t1
    3848:	012f8fb3          	add	t6,t6,s2
    384c:	3c0f9a63          	bnez	t6,3c20 <game_assets_init+0x554>
    3850:	10000fb7          	lui	t6,0x10000
    3854:	3c9fe663          	bltu	t6,s1,3c20 <game_assets_init+0x554>
    3858:	0065a023          	sw	t1,0(a1)
    385c:	81f00313          	li	t1,-2017
    3860:	00659623          	sh	t1,12(a1)
    3864:	00100313          	li	t1,1
    3868:	00658723          	sb	t1,14(a1)
    386c:	0065a823          	sw	t1,16(a1)
    3870:	01412303          	lw	t1,20(sp)
    3874:	fff00f93          	li	t6,-1
    3878:	0075a223          	sw	t2,4(a1)
    387c:	01d30333          	add	t1,t1,t4
    3880:	00612623          	sw	t1,12(sp)
    3884:	01159423          	sh	a7,8(a1)
    3888:	01c59523          	sh	t3,10(a1)
    388c:	01f587a3          	sb	t6,15(a1)
    3890:	0005aa23          	sw	zero,20(a1)
    3894:	0005ac23          	sw	zero,24(a1)
    3898:	0005ae23          	sw	zero,28(a1)
    389c:	00000313          	li	t1,0
    38a0:	08f31e63          	bne	t1,a5,393c <game_assets_init+0x270>
    38a4:	02c12303          	lw	t1,44(sp)
    38a8:	00129793          	slli	a5,t0,0x1
    38ac:	00000b13          	li	s6,0
    38b0:	00f307b3          	add	a5,t1,a5
    38b4:	02f12223          	sw	a5,36(sp)
    38b8:	00900313          	li	t1,9
    38bc:	fea68793          	addi	a5,a3,-22
    38c0:	026787b3          	mul	a5,a5,t1
    38c4:	03012303          	lw	t1,48(sp)
    38c8:	000a0f93          	mv	t6,s4
    38cc:	00000c13          	li	s8,0
    38d0:	00f307b3          	add	a5,t1,a5
    38d4:	02f12423          	sw	a5,40(sp)
    38d8:	2fcc0463          	beq	s8,t3,3bc0 <game_assets_init+0x4f4>
    38dc:	002fdb93          	srli	s7,t6,0x2
    38e0:	00300793          	li	a5,3
    38e4:	02fb87b3          	mul	a5,s7,a5
    38e8:	00e00313          	li	t1,14
    38ec:	01000493          	li	s1,16
    38f0:	414484b3          	sub	s1,s1,s4
    38f4:	00000a93          	li	s5,0
    38f8:	01500c93          	li	s9,21
    38fc:	00600913          	li	s2,6
    3900:	40f307b3          	sub	a5,t1,a5
    3904:	00f12e23          	sw	a5,28(sp)
    3908:	001fd793          	srli	a5,t6,0x1
    390c:	00f12c23          	sw	a5,24(sp)
    3910:	00c12783          	lw	a5,12(sp)
    3914:	000a0313          	mv	t1,s4
    3918:	016789b3          	add	s3,a5,s6
    391c:	0d00006f          	j	39ec <game_assets_init+0x320>
    3920:	ffd00293          	li	t0,-3
    3924:	01800e13          	li	t3,24
    3928:	00800893          	li	a7,8
    392c:	ed9ff06f          	j	3804 <game_assets_init+0x138>
    3930:	01400e13          	li	t3,20
    3934:	00c00893          	li	a7,12
    3938:	ecdff06f          	j	3804 <game_assets_init+0x138>
    393c:	00c12e83          	lw	t4,12(sp)
    3940:	006e8eb3          	add	t4,t4,t1
    3944:	000e8023          	sb	zero,0(t4)
    3948:	00130313          	addi	t1,t1,1
    394c:	f55ff06f          	j	38a0 <game_assets_init+0x1d4>
    3950:	0adcf863          	bgeu	s9,a3,3a00 <game_assets_init+0x334>
    3954:	02f00e93          	li	t4,47
    3958:	00080793          	mv	a5,a6
    395c:	066eea63          	bltu	t4,t1,39d0 <game_assets_init+0x304>
    3960:	032357b3          	divu	a5,t1,s2
    3964:	02812e83          	lw	t4,40(sp)
    3968:	00fe87b3          	add	a5,t4,a5
    396c:	0007ce83          	lbu	t4,0(a5)
    3970:	00080793          	mv	a5,a6
    3974:	040e8e63          	beqz	t4,39d0 <game_assets_init+0x304>
    3978:	00d00d13          	li	s10,13
    397c:	05fd6a63          	bltu	s10,t6,39d0 <game_assets_init+0x304>
    3980:	03237d33          	remu	s10,t1,s2
    3984:	00500d93          	li	s11,5
    3988:	05bd0463          	beq	s10,s11,39d0 <game_assets_init+0x304>
    398c:	00700793          	li	a5,7
    3990:	fbfe8e93          	addi	t4,t4,-65
    3994:	02fe8eb3          	mul	t4,t4,a5
    3998:	03c12783          	lw	a5,60(sp)
    399c:	01d78eb3          	add	t4,a5,t4
    39a0:	01812783          	lw	a5,24(sp)
    39a4:	00fe8eb3          	add	t4,t4,a5
    39a8:	000ece83          	lbu	t4,0(t4)
    39ac:	01000793          	li	a5,16
    39b0:	01a7d7b3          	srl	a5,a5,s10
    39b4:	00fefeb3          	and	t4,t4,a5
    39b8:	00080793          	mv	a5,a6
    39bc:	000e8a63          	beqz	t4,39d0 <game_assets_init+0x304>
    39c0:	01600e93          	li	t4,22
    39c4:	d20f0793          	addi	a5,t5,-736
    39c8:	01d69463          	bne	a3,t4,39d0 <game_assets_init+0x304>
    39cc:	7e000793          	li	a5,2016
    39d0:	00f98023          	sb	a5,0(s3)
    39d4:	0087d793          	srli	a5,a5,0x8
    39d8:	00f980a3          	sb	a5,1(s3)
    39dc:	001a8a93          	addi	s5,s5,1
    39e0:	00298993          	addi	s3,s3,2
    39e4:	00e30333          	add	t1,t1,a4
    39e8:	40e484b3          	sub	s1,s1,a4
    39ec:	f71a92e3          	bne	s5,a7,3950 <game_assets_init+0x284>
    39f0:	001c0c13          	addi	s8,s8,1 # 40001 <__freertos_irq_stack_top+0x20a61>
    39f4:	00ef8fb3          	add	t6,t6,a4
    39f8:	007b0b33          	add	s6,s6,t2
    39fc:	eddff06f          	j	38d8 <game_assets_init+0x20c>
    3a00:	03412783          	lw	a5,52(sp)
    3a04:	fd9686e3          	beq	a3,s9,39d0 <game_assets_init+0x304>
    3a08:	00900793          	li	a5,9
    3a0c:	0257e863          	bltu	a5,t0,3a3c <game_assets_init+0x370>
    3a10:	02412783          	lw	a5,36(sp)
    3a14:	01c12d03          	lw	s10,28(sp)
    3a18:	0007de83          	lhu	t4,0(a5)
    3a1c:	00235793          	srli	a5,t1,0x2
    3a20:	40fd07b3          	sub	a5,s10,a5
    3a24:	40fedeb3          	sra	t4,t4,a5
    3a28:	001efe93          	andi	t4,t4,1
    3a2c:	00080793          	mv	a5,a6
    3a30:	fa0e80e3          	beqz	t4,39d0 <game_assets_init+0x304>
    3a34:	03812783          	lw	a5,56(sp)
    3a38:	f99ff06f          	j	39d0 <game_assets_init+0x304>
    3a3c:	0f268063          	beq	a3,s2,3b1c <game_assets_init+0x450>
    3a40:	04d96263          	bltu	s2,a3,3a84 <game_assets_init+0x3b8>
    3a44:	0e068a63          	beqz	a3,3b38 <game_assets_init+0x46c>
    3a48:	00100793          	li	a5,1
    3a4c:	12f68463          	beq	a3,a5,3b74 <game_assets_init+0x4a8>
    3a50:	ff830e93          	addi	t4,t1,-8
    3a54:	ff8f8793          	addi	a5,t6,-8 # ffffff8 <__freertos_irq_stack_top+0xffe0a58>
    3a58:	02f787b3          	mul	a5,a5,a5
    3a5c:	03100d13          	li	s10,49
    3a60:	03de8eb3          	mul	t4,t4,t4
    3a64:	00fe8eb3          	add	t4,t4,a5
    3a68:	00080793          	mv	a5,a6
    3a6c:	f7dd42e3          	blt	s10,t4,39d0 <game_assets_init+0x304>
    3a70:	00800d13          	li	s10,8
    3a74:	ffff0793          	addi	a5,t5,-1
    3a78:	f5dd5ce3          	bge	s10,t4,39d0 <game_assets_init+0x304>
    3a7c:	ffc45783          	lhu	a5,-4(s0)
    3a80:	f51ff06f          	j	39d0 <game_assets_init+0x304>
    3a84:	01300793          	li	a5,19
    3a88:	04f68a63          	beq	a3,a5,3adc <game_assets_init+0x410>
    3a8c:	01400793          	li	a5,20
    3a90:	06f68463          	beq	a3,a5,3af8 <game_assets_init+0x42c>
    3a94:	ff830e93          	addi	t4,t1,-8
    3a98:	ff8f8793          	addi	a5,t6,-8
    3a9c:	02f78db3          	mul	s11,a5,a5
    3aa0:	03de8d33          	mul	s10,t4,t4
    3aa4:	01bd0d33          	add	s10,s10,s11
    3aa8:	00700d93          	li	s11,7
    3aac:	11b69063          	bne	a3,s11,3bac <game_assets_init+0x4e0>
    3ab0:	41fedd13          	srai	s10,t4,0x1f
    3ab4:	01dd4eb3          	xor	t4,s10,t4
    3ab8:	41ae8eb3          	sub	t4,t4,s10
    3abc:	41f7dd13          	srai	s10,a5,0x1f
    3ac0:	00fd47b3          	xor	a5,s10,a5
    3ac4:	41a787b3          	sub	a5,a5,s10
    3ac8:	00fe8eb3          	add	t4,t4,a5
    3acc:	00080793          	mv	a5,a6
    3ad0:	f1d6c0e3          	blt	a3,t4,39d0 <game_assets_init+0x304>
    3ad4:	67f00793          	li	a5,1663
    3ad8:	ef9ff06f          	j	39d0 <game_assets_init+0x304>
    3adc:	ff430e93          	addi	t4,t1,-12
    3ae0:	00700d13          	li	s10,7
    3ae4:	00080793          	mv	a5,a6
    3ae8:	efdd74e3          	bgeu	s10,t4,39d0 <game_assets_init+0x304>
    3aec:	000107b7          	lui	a5,0x10
    3af0:	fc078793          	addi	a5,a5,-64 # ffc0 <game+0x3a68>
    3af4:	eddff06f          	j	39d0 <game_assets_init+0x304>
    3af8:	00235e93          	srli	t4,t1,0x2
    3afc:	800f0793          	addi	a5,t5,-2048
    3b00:	eddb88e3          	beq	s7,t4,39d0 <game_assets_init+0x304>
    3b04:	01db8eb3          	add	t4,s7,t4
    3b08:	00700d13          	li	s10,7
    3b0c:	00080793          	mv	a5,a6
    3b10:	edae90e3          	bne	t4,s10,39d0 <game_assets_init+0x304>
    3b14:	800f0793          	addi	a5,t5,-2048
    3b18:	eb9ff06f          	j	39d0 <game_assets_init+0x304>
    3b1c:	ffe30e93          	addi	t4,t1,-2
    3b20:	00300d13          	li	s10,3
    3b24:	00080793          	mv	a5,a6
    3b28:	ebdd64e3          	bltu	s10,t4,39d0 <game_assets_init+0x304>
    3b2c:	000087b7          	lui	a5,0x8
    3b30:	fff78793          	addi	a5,a5,-1 # 7fff <__global_pointer$+0x87f>
    3b34:	e9dff06f          	j	39d0 <game_assets_init+0x304>
    3b38:	ff030d13          	addi	s10,t1,-16
    3b3c:	000d5463          	bgez	s10,3b44 <game_assets_init+0x478>
    3b40:	00048d13          	mv	s10,s1
    3b44:	ffcf8e93          	addi	t4,t6,-4
    3b48:	01800d93          	li	s11,24
    3b4c:	00080793          	mv	a5,a6
    3b50:	e9dde0e3          	bltu	s11,t4,39d0 <game_assets_init+0x304>
    3b54:	001ede93          	srli	t4,t4,0x1
    3b58:	001e8e93          	addi	t4,t4,1
    3b5c:	e7aeeae3          	bltu	t4,s10,39d0 <game_assets_init+0x304>
    3b60:	00200e93          	li	t4,2
    3b64:	67f00793          	li	a5,1663
    3b68:	e7aec4e3          	blt	t4,s10,39d0 <game_assets_init+0x304>
    3b6c:	ffff0793          	addi	a5,t5,-1
    3b70:	e61ff06f          	j	39d0 <game_assets_init+0x304>
    3b74:	fe030e93          	addi	t4,t1,-32
    3b78:	fe0f8793          	addi	a5,t6,-32
    3b7c:	02f787b3          	mul	a5,a5,a5
    3b80:	2a300d13          	li	s10,675
    3b84:	03de8eb3          	mul	t4,t4,t4
    3b88:	00fe8eb3          	add	t4,t4,a5
    3b8c:	00080793          	mv	a5,a6
    3b90:	e5dd40e3          	blt	s10,t4,39d0 <game_assets_init+0x304>
    3b94:	000087b7          	lui	a5,0x8
    3b98:	0ff00d13          	li	s10,255
    3b9c:	81f78793          	addi	a5,a5,-2017 # 781f <__global_pointer$+0x9f>
    3ba0:	e3dd48e3          	blt	s10,t4,39d0 <game_assets_init+0x304>
    3ba4:	d00f0793          	addi	a5,t5,-768
    3ba8:	e29ff06f          	j	39d0 <game_assets_init+0x304>
    3bac:	03000e93          	li	t4,48
    3bb0:	00080793          	mv	a5,a6
    3bb4:	e1aecee3          	blt	t4,s10,39d0 <game_assets_init+0x304>
    3bb8:	fe0f0793          	addi	a5,t5,-32
    3bbc:	e15ff06f          	j	39d0 <game_assets_init+0x304>
    3bc0:	00168693          	addi	a3,a3,1
    3bc4:	01a00793          	li	a5,26
    3bc8:	00240413          	addi	s0,s0,2
    3bcc:	02058593          	addi	a1,a1,32
    3bd0:	00f68c63          	beq	a3,a5,3be8 <game_assets_init+0x51c>
    3bd4:	01300793          	li	a5,19
    3bd8:	bcf698e3          	bne	a3,a5,37a8 <game_assets_init+0xdc>
    3bdc:	00a00293          	li	t0,10
    3be0:	c0dff06f          	j	37ec <game_assets_init+0x120>
    3be4:	ffe00513          	li	a0,-2
    3be8:	06c12403          	lw	s0,108(sp)
    3bec:	06812483          	lw	s1,104(sp)
    3bf0:	06412903          	lw	s2,100(sp)
    3bf4:	06012983          	lw	s3,96(sp)
    3bf8:	05c12a03          	lw	s4,92(sp)
    3bfc:	05812a83          	lw	s5,88(sp)
    3c00:	05412b03          	lw	s6,84(sp)
    3c04:	05012b83          	lw	s7,80(sp)
    3c08:	04c12c03          	lw	s8,76(sp)
    3c0c:	04812c83          	lw	s9,72(sp)
    3c10:	04412d03          	lw	s10,68(sp)
    3c14:	04012d83          	lw	s11,64(sp)
    3c18:	07010113          	addi	sp,sp,112
    3c1c:	00008067          	ret
    3c20:	ffc00513          	li	a0,-4
    3c24:	fc5ff06f          	j	3be8 <game_assets_init+0x51c>

00003c28 <game_export>:
    3c28:	50050c63          	beqz	a0,4140 <game_export+0x518>
    3c2c:	fa010113          	addi	sp,sp,-96
    3c30:	05212823          	sw	s2,80(sp)
    3c34:	05612023          	sw	s6,64(sp)
    3c38:	04112e23          	sw	ra,92(sp)
    3c3c:	04812c23          	sw	s0,88(sp)
    3c40:	04912a23          	sw	s1,84(sp)
    3c44:	05312623          	sw	s3,76(sp)
    3c48:	05412423          	sw	s4,72(sp)
    3c4c:	05512223          	sw	s5,68(sp)
    3c50:	03712e23          	sw	s7,60(sp)
    3c54:	03812c23          	sw	s8,56(sp)
    3c58:	03912a23          	sw	s9,52(sp)
    3c5c:	03a12823          	sw	s10,48(sp)
    3c60:	03b12623          	sw	s11,44(sp)
    3c64:	00050913          	mv	s2,a0
    3c68:	00058b13          	mv	s6,a1
    3c6c:	ffe00513          	li	a0,-2
    3c70:	30058463          	beqz	a1,3f78 <game_export+0x350>
    3c74:	00060493          	mv	s1,a2
    3c78:	30060063          	beqz	a2,3f78 <game_export+0x350>
    3c7c:	00100793          	li	a5,1
    3c80:	00070413          	mv	s0,a4
    3c84:	00f70663          	beq	a4,a5,3c90 <game_export+0x68>
    3c88:	00400793          	li	a5,4
    3c8c:	2ef71663          	bne	a4,a5,3f78 <game_export+0x350>
    3c90:	000127b7          	lui	a5,0x12
    3c94:	00f907b3          	add	a5,s2,a5
    3c98:	0347da83          	lhu	s5,52(a5) # 12034 <game+0x5adc>
    3c9c:	ffc00513          	li	a0,-4
    3ca0:	020a8713          	addi	a4,s5,32
    3ca4:	2ce6ea63          	bltu	a3,a4,3f78 <game_export+0x350>
    3ca8:	03c7da03          	lhu	s4,60(a5)
    3cac:	00000993          	li	s3,0
    3cb0:	020a0e63          	beqz	s4,3cec <game_export+0xc4>
    3cb4:	1c000793          	li	a5,448
    3cb8:	0287c7b3          	div	a5,a5,s0
    3cbc:	0004a423          	sw	zero,8(s1)
    3cc0:	00100993          	li	s3,1
    3cc4:	00f49023          	sh	a5,0(s1)
    3cc8:	04000793          	li	a5,64
    3ccc:	0287c7b3          	div	a5,a5,s0
    3cd0:	00f49123          	sh	a5,2(s1)
    3cd4:	00ff07b7          	lui	a5,0xff0
    3cd8:	00178793          	addi	a5,a5,1 # ff0001 <__freertos_irq_stack_top+0xfd0a61>
    3cdc:	00f4a223          	sw	a5,4(s1)
    3ce0:	ff0007b7          	lui	a5,0xff000
    3ce4:	00178793          	addi	a5,a5,1 # ff000001 <__freertos_irq_stack_top+0xfefe0a61>
    3ce8:	00f4a623          	sw	a5,12(s1)
    3cec:	00010737          	lui	a4,0x10
    3cf0:	00e90c33          	add	s8,s2,a4
    3cf4:	001a9a93          	slli	s5,s5,0x1
    3cf8:	015c0ab3          	add	s5,s8,s5
    3cfc:	0ff00d93          	li	s11,255
    3d00:	2b8a9a63          	bne	s5,s8,3fb4 <game_export+0x38c>
    3d04:	000127b7          	lui	a5,0x12
    3d08:	00f907b3          	add	a5,s2,a5
    3d0c:	0437cb83          	lbu	s7,67(a5) # 12043 <game+0x5aeb>
    3d10:	060b9e63          	bnez	s7,3d8c <game_export+0x164>
    3d14:	0467c703          	lbu	a4,70(a5)
    3d18:	00071c63          	bnez	a4,3d30 <game_export+0x108>
    3d1c:	0387d703          	lhu	a4,56(a5)
    3d20:	00070863          	beqz	a4,3d30 <game_export+0x108>
    3d24:	00c7a783          	lw	a5,12(a5)
    3d28:	0047f793          	andi	a5,a5,4
    3d2c:	06079063          	bnez	a5,3d8c <game_export+0x164>
    3d30:	ff000b13          	li	s6,-16
    3d34:	028b4b33          	div	s6,s6,s0
    3d38:	00012c37          	lui	s8,0x12
    3d3c:	01890c33          	add	s8,s2,s8
    3d40:	02cc2503          	lw	a0,44(s8) # 1202c <game+0x5ad4>
    3d44:	00040593          	mv	a1,s0
    3d48:	00499a93          	slli	s5,s3,0x4
    3d4c:	95dff0ef          	jal	ra,36a8 <pixel>
    3d50:	00040593          	mv	a1,s0
    3d54:	01548ab3          	add	s5,s1,s5
    3d58:	01650cb3          	add	s9,a0,s6
    3d5c:	030c2503          	lw	a0,48(s8)
    3d60:	949ff0ef          	jal	ra,36a8 <pixel>
    3d64:	00ff07b7          	lui	a5,0xff0
    3d68:	00faa223          	sw	a5,4(s5)
    3d6c:	ff0007b7          	lui	a5,0xff000
    3d70:	00ab0b33          	add	s6,s6,a0
    3d74:	00278793          	addi	a5,a5,2 # ff000002 <__freertos_irq_stack_top+0xfefe0a62>
    3d78:	013aa423          	sw	s3,8(s5)
    3d7c:	019a9023          	sh	s9,0(s5)
    3d80:	016a9123          	sh	s6,2(s5)
    3d84:	00faa623          	sw	a5,12(s5)
    3d88:	00198993          	addi	s3,s3,1
    3d8c:	3c000713          	li	a4,960
    3d90:	02874733          	div	a4,a4,s0
    3d94:	00499793          	slli	a5,s3,0x4
    3d98:	00f487b3          	add	a5,s1,a5
    3d9c:	ff000637          	lui	a2,0xff000
    3da0:	00079123          	sh	zero,2(a5)
    3da4:	0137a423          	sw	s3,8(a5)
    3da8:	00000693          	li	a3,0
    3dac:	00198813          	addi	a6,s3,1
    3db0:	01800893          	li	a7,24
    3db4:	02800313          	li	t1,40
    3db8:	00700e13          	li	t3,7
    3dbc:	fff00e93          	li	t4,-1
    3dc0:	01060593          	addi	a1,a2,16 # ff000010 <__freertos_irq_stack_top+0xfefe0a70>
    3dc4:	00e79023          	sh	a4,0(a5)
    3dc8:	00ff0737          	lui	a4,0xff0
    3dcc:	01570713          	addi	a4,a4,21 # ff0015 <__freertos_irq_stack_top+0xfd0a75>
    3dd0:	00e7a223          	sw	a4,4(a5)
    3dd4:	00360713          	addi	a4,a2,3
    3dd8:	00e7a623          	sw	a4,12(a5)
    3ddc:	00012737          	lui	a4,0x12
    3de0:	00e90733          	add	a4,s2,a4
    3de4:	04074703          	lbu	a4,64(a4) # 12040 <game+0x5ae8>
    3de8:	00d80533          	add	a0,a6,a3
    3dec:	01078793          	addi	a5,a5,16
    3df0:	28e6ea63          	bltu	a3,a4,4084 <game_export+0x45c>
    3df4:	00170713          	addi	a4,a4,1
    3df8:	000127b7          	lui	a5,0x12
    3dfc:	00f907b3          	add	a5,s2,a5
    3e00:	01370733          	add	a4,a4,s3
    3e04:	0417c803          	lbu	a6,65(a5) # 12041 <game+0x5ae9>
    3e08:	ff0005b7          	lui	a1,0xff000
    3e0c:	00471793          	slli	a5,a4,0x4
    3e10:	00f487b3          	add	a5,s1,a5
    3e14:	00000693          	li	a3,0
    3e18:	01800893          	li	a7,24
    3e1c:	05000313          	li	t1,80
    3e20:	00800e13          	li	t3,8
    3e24:	fff00e93          	li	t4,-1
    3e28:	02058593          	addi	a1,a1,32 # ff000020 <__freertos_irq_stack_top+0xfefe0a80>
    3e2c:	00e68533          	add	a0,a3,a4
    3e30:	2906e663          	bltu	a3,a6,40bc <game_export+0x494>
    3e34:	000127b7          	lui	a5,0x12
    3e38:	00f907b3          	add	a5,s2,a5
    3e3c:	00e80833          	add	a6,a6,a4
    3e40:	0147a703          	lw	a4,20(a5) # 12014 <game+0x5abc>
    3e44:	0187a783          	lw	a5,24(a5)
    3e48:	000f4eb7          	lui	t4,0xf4
    3e4c:	ff000f37          	lui	t5,0xff000
    3e50:	01412e23          	sw	s4,28(sp)
    3e54:	00e12a23          	sw	a4,20(sp)
    3e58:	00f12c23          	sw	a5,24(sp)
    3e5c:	01410e13          	addi	t3,sp,20
    3e60:	00080313          	mv	t1,a6
    3e64:	00000513          	li	a0,0
    3e68:	240e8e93          	addi	t4,t4,576 # f4240 <__freertos_irq_stack_top+0xd4ca0>
    3e6c:	00600f93          	li	t6,6
    3e70:	02800993          	li	s3,40
    3e74:	000183b7          	lui	t2,0x18
    3e78:	fff00a13          	li	s4,-1
    3e7c:	030f0f13          	addi	t5,t5,48 # ff000030 <__freertos_irq_stack_top+0xfefe0a90>
    3e80:	00a00a93          	li	s5,10
    3e84:	00300293          	li	t0,3
    3e88:	03350733          	mul	a4,a0,s3
    3e8c:	000e2883          	lw	a7,0(t3)
    3e90:	00431793          	slli	a5,t1,0x4
    3e94:	00f487b3          	add	a5,s1,a5
    3e98:	00000693          	li	a3,0
    3e9c:	6a038b13          	addi	s6,t2,1696 # 186a0 <game+0xc148>
    3ea0:	08870713          	addi	a4,a4,136
    3ea4:	02875733          	divu	a4,a4,s0
    3ea8:	03d8f8b3          	remu	a7,a7,t4
    3eac:	01071713          	slli	a4,a4,0x10
    3eb0:	41075713          	srai	a4,a4,0x10
    3eb4:	03f50633          	mul	a2,a0,t6
    3eb8:	01e60633          	add	a2,a2,t5
    3ebc:	00469593          	slli	a1,a3,0x4
    3ec0:	3e858593          	addi	a1,a1,1000
    3ec4:	0285d5b3          	divu	a1,a1,s0
    3ec8:	00e79123          	sh	a4,2(a5)
    3ecc:	01478323          	sb	s4,6(a5)
    3ed0:	000783a3          	sb	zero,7(a5)
    3ed4:	01078793          	addi	a5,a5,16
    3ed8:	feb79823          	sh	a1,-16(a5)
    3edc:	0368d5b3          	divu	a1,a7,s6
    3ee0:	00958593          	addi	a1,a1,9
    3ee4:	feb79a23          	sh	a1,-12(a5)
    3ee8:	00d305b3          	add	a1,t1,a3
    3eec:	feb7ac23          	sw	a1,-8(a5)
    3ef0:	00d605b3          	add	a1,a2,a3
    3ef4:	feb7ae23          	sw	a1,-4(a5)
    3ef8:	00168693          	addi	a3,a3,1
    3efc:	0368f8b3          	remu	a7,a7,s6
    3f00:	035b5b33          	divu	s6,s6,s5
    3f04:	fbf69ce3          	bne	a3,t6,3ebc <game_export+0x294>
    3f08:	00150513          	addi	a0,a0,1
    3f0c:	00630313          	addi	t1,t1,6
    3f10:	004e0e13          	addi	t3,t3,4
    3f14:	f6551ae3          	bne	a0,t0,3e88 <game_export+0x260>
    3f18:	000127b7          	lui	a5,0x12
    3f1c:	00f90933          	add	s2,s2,a5
    3f20:	04294783          	lbu	a5,66(s2)
    3f24:	01280513          	addi	a0,a6,18
    3f28:	1c079863          	bnez	a5,40f8 <game_export+0x4d0>
    3f2c:	00100793          	li	a5,1
    3f30:	01400693          	li	a3,20
    3f34:	1cfb8463          	beq	s7,a5,40fc <game_export+0x4d4>
    3f38:	00451793          	slli	a5,a0,0x4
    3f3c:	00f484b3          	add	s1,s1,a5
    3f40:	3e800793          	li	a5,1000
    3f44:	00a4a423          	sw	a0,8(s1)
    3f48:	00150513          	addi	a0,a0,1
    3f4c:	0287d7b3          	divu	a5,a5,s0
    3f50:	00f49023          	sh	a5,0(s1)
    3f54:	14000793          	li	a5,320
    3f58:	0287d7b3          	divu	a5,a5,s0
    3f5c:	00f49123          	sh	a5,2(s1)
    3f60:	00ff07b7          	lui	a5,0xff0
    3f64:	01678793          	addi	a5,a5,22 # ff0016 <__freertos_irq_stack_top+0xfd0a76>
    3f68:	00f4a223          	sw	a5,4(s1)
    3f6c:	ff0007b7          	lui	a5,0xff000
    3f70:	06178793          	addi	a5,a5,97 # ff000061 <__freertos_irq_stack_top+0xfefe0ac1>
    3f74:	00f4a623          	sw	a5,12(s1)
    3f78:	05c12083          	lw	ra,92(sp)
    3f7c:	05812403          	lw	s0,88(sp)
    3f80:	05412483          	lw	s1,84(sp)
    3f84:	05012903          	lw	s2,80(sp)
    3f88:	04c12983          	lw	s3,76(sp)
    3f8c:	04812a03          	lw	s4,72(sp)
    3f90:	04412a83          	lw	s5,68(sp)
    3f94:	04012b03          	lw	s6,64(sp)
    3f98:	03c12b83          	lw	s7,60(sp)
    3f9c:	03812c03          	lw	s8,56(sp)
    3fa0:	03412c83          	lw	s9,52(sp)
    3fa4:	03012d03          	lw	s10,48(sp)
    3fa8:	02c12d83          	lw	s11,44(sp)
    3fac:	06010113          	addi	sp,sp,96
    3fb0:	00008067          	ret
    3fb4:	000c5b83          	lhu	s7,0(s8)
    3fb8:	00100713          	li	a4,1
    3fbc:	00600c93          	li	s9,6
    3fc0:	005b9693          	slli	a3,s7,0x5
    3fc4:	00d907b3          	add	a5,s2,a3
    3fc8:	01a7c583          	lbu	a1,26(a5)
    3fcc:	00e58663          	beq	a1,a4,3fd8 <game_export+0x3b0>
    3fd0:	01b7c603          	lbu	a2,27(a5)
    3fd4:	00260c93          	addi	s9,a2,2
    3fd8:	00d90d33          	add	s10,s2,a3
    3fdc:	000d2503          	lw	a0,0(s10)
    3fe0:	00040593          	mv	a1,s0
    3fe4:	ec4ff0ef          	jal	ra,36a8 <pixel>
    3fe8:	005c9793          	slli	a5,s9,0x5
    3fec:	00fb07b3          	add	a5,s6,a5
    3ff0:	0087d583          	lhu	a1,8(a5)
    3ff4:	0015d893          	srli	a7,a1,0x1
    3ff8:	411508b3          	sub	a7,a0,a7
    3ffc:	011585b3          	add	a1,a1,a7
    4000:	01112623          	sw	a7,12(sp)
    4004:	06b05c63          	blez	a1,407c <game_export+0x454>
    4008:	00a7d783          	lhu	a5,10(a5)
    400c:	004d2503          	lw	a0,4(s10)
    4010:	00040593          	mv	a1,s0
    4014:	00f12423          	sw	a5,8(sp)
    4018:	e90ff0ef          	jal	ra,36a8 <pixel>
    401c:	00812783          	lw	a5,8(sp)
    4020:	0017d593          	srli	a1,a5,0x1
    4024:	40b50533          	sub	a0,a0,a1
    4028:	00a787b3          	add	a5,a5,a0
    402c:	04f05863          	blez	a5,407c <game_export+0x454>
    4030:	3c000793          	li	a5,960
    4034:	0287c7b3          	div	a5,a5,s0
    4038:	00c12883          	lw	a7,12(sp)
    403c:	04f8d063          	bge	a7,a5,407c <game_export+0x454>
    4040:	2d000793          	li	a5,720
    4044:	0287c7b3          	div	a5,a5,s0
    4048:	02f55a63          	bge	a0,a5,407c <game_export+0x454>
    404c:	010d2683          	lw	a3,16(s10)
    4050:	00499793          	slli	a5,s3,0x4
    4054:	00f487b3          	add	a5,s1,a5
    4058:	00b69693          	slli	a3,a3,0xb
    405c:	0176e6b3          	or	a3,a3,s7
    4060:	0137a423          	sw	s3,8(a5)
    4064:	01179023          	sh	a7,0(a5)
    4068:	00a79123          	sh	a0,2(a5)
    406c:	01979223          	sh	s9,4(a5)
    4070:	01b79323          	sh	s11,6(a5)
    4074:	00d7a623          	sw	a3,12(a5)
    4078:	00198993          	addi	s3,s3,1
    407c:	002c0c13          	addi	s8,s8,2
    4080:	c81ff06f          	j	3d00 <game_export+0xd8>
    4084:	03168633          	mul	a2,a3,a7
    4088:	01c79223          	sh	t3,4(a5)
    408c:	01d78323          	sb	t4,6(a5)
    4090:	000783a3          	sb	zero,7(a5)
    4094:	00a7a423          	sw	a0,8(a5)
    4098:	3e860613          	addi	a2,a2,1000
    409c:	02865633          	divu	a2,a2,s0
    40a0:	00c79023          	sh	a2,0(a5)
    40a4:	02835633          	divu	a2,t1,s0
    40a8:	00c79123          	sh	a2,2(a5)
    40ac:	00b68633          	add	a2,a3,a1
    40b0:	00c7a623          	sw	a2,12(a5)
    40b4:	00168693          	addi	a3,a3,1
    40b8:	d31ff06f          	j	3de8 <game_export+0x1c0>
    40bc:	03168633          	mul	a2,a3,a7
    40c0:	01c79223          	sh	t3,4(a5)
    40c4:	01d78323          	sb	t4,6(a5)
    40c8:	000783a3          	sb	zero,7(a5)
    40cc:	00a7a423          	sw	a0,8(a5)
    40d0:	01078793          	addi	a5,a5,16
    40d4:	3e860613          	addi	a2,a2,1000
    40d8:	02865633          	divu	a2,a2,s0
    40dc:	fec79823          	sh	a2,-16(a5)
    40e0:	02835633          	divu	a2,t1,s0
    40e4:	fec79923          	sh	a2,-14(a5)
    40e8:	00b68633          	add	a2,a3,a1
    40ec:	fec7ae23          	sw	a2,-4(a5)
    40f0:	00168693          	addi	a3,a3,1
    40f4:	d39ff06f          	j	3e2c <game_export+0x204>
    40f8:	01300693          	li	a3,19
    40fc:	44c00713          	li	a4,1100
    4100:	02875733          	divu	a4,a4,s0
    4104:	00451793          	slli	a5,a0,0x4
    4108:	00f487b3          	add	a5,s1,a5
    410c:	00a7a423          	sw	a0,8(a5)
    4110:	00d79223          	sh	a3,4(a5)
    4114:	01380513          	addi	a0,a6,19
    4118:	00e79023          	sh	a4,0(a5)
    411c:	02800713          	li	a4,40
    4120:	02875733          	divu	a4,a4,s0
    4124:	00e79123          	sh	a4,2(a5)
    4128:	0ff00713          	li	a4,255
    412c:	00e79323          	sh	a4,6(a5)
    4130:	ff000737          	lui	a4,0xff000
    4134:	06070713          	addi	a4,a4,96 # ff000060 <__freertos_irq_stack_top+0xfefe0ac0>
    4138:	00e7a623          	sw	a4,12(a5)
    413c:	dfdff06f          	j	3f38 <game_export+0x310>
    4140:	ffe00513          	li	a0,-2
    4144:	00008067          	ret

00004148 <game_visual_init>:
    4148:	00b52023          	sw	a1,0(a0)
    414c:	00c52223          	sw	a2,4(a0)
    4150:	00052423          	sw	zero,8(a0)
    4154:	00008067          	ret

00004158 <game_visual_capture>:
    4158:	00452703          	lw	a4,4(a0)
    415c:	00052783          	lw	a5,0(a0)
    4160:	00e52023          	sw	a4,0(a0)
    4164:	00012737          	lui	a4,0x12
    4168:	00e58733          	add	a4,a1,a4
    416c:	00872683          	lw	a3,8(a4) # 12008 <game+0x5ab0>
    4170:	00c72703          	lw	a4,12(a4)
    4174:	00f52223          	sw	a5,4(a0)
    4178:	00d7a023          	sw	a3,0(a5)
    417c:	00e7a223          	sw	a4,4(a5)
    4180:	00000693          	li	a3,0
    4184:	00878793          	addi	a5,a5,8
    4188:	0005a703          	lw	a4,0(a1)
    418c:	01c5c803          	lbu	a6,28(a1)
    4190:	00000613          	li	a2,0
    4194:	00e7a023          	sw	a4,0(a5)
    4198:	0045a703          	lw	a4,4(a1)
    419c:	00e7a223          	sw	a4,4(a5)
    41a0:	0085a703          	lw	a4,8(a1)
    41a4:	00e7a423          	sw	a4,8(a5)
    41a8:	00c5a703          	lw	a4,12(a1)
    41ac:	00e7a623          	sw	a4,12(a5)
    41b0:	0105a703          	lw	a4,16(a1)
    41b4:	00b71713          	slli	a4,a4,0xb
    41b8:	00d76733          	or	a4,a4,a3
    41bc:	00e7a823          	sw	a4,16(a5)
    41c0:	01e5c703          	lbu	a4,30(a1)
    41c4:	00e78a23          	sb	a4,20(a5)
    41c8:	01a5c703          	lbu	a4,26(a1)
    41cc:	00e78aa3          	sb	a4,21(a5)
    41d0:	00081663          	bnez	a6,41dc <game_visual_capture+0x84>
    41d4:	fff70713          	addi	a4,a4,-1
    41d8:	00173613          	seqz	a2,a4
    41dc:	00168693          	addi	a3,a3,1
    41e0:	00c78b23          	sb	a2,22(a5)
    41e4:	80068713          	addi	a4,a3,-2048
    41e8:	02058593          	addi	a1,a1,32
    41ec:	01878793          	addi	a5,a5,24
    41f0:	f8071ce3          	bnez	a4,4188 <game_visual_capture+0x30>
    41f4:	00852783          	lw	a5,8(a0)
    41f8:	00100713          	li	a4,1
    41fc:	00f76663          	bltu	a4,a5,4208 <game_visual_capture+0xb0>
    4200:	00178793          	addi	a5,a5,1
    4204:	00f52423          	sw	a5,8(a0)
    4208:	00008067          	ret

0000420c <game_visual_apply>:
    420c:	fa010113          	addi	sp,sp,-96
    4210:	03812c23          	sw	s8,56(sp)
    4214:	04112e23          	sw	ra,92(sp)
    4218:	04812c23          	sw	s0,88(sp)
    421c:	04912a23          	sw	s1,84(sp)
    4220:	05212823          	sw	s2,80(sp)
    4224:	05312623          	sw	s3,76(sp)
    4228:	05412423          	sw	s4,72(sp)
    422c:	05512223          	sw	s5,68(sp)
    4230:	05612023          	sw	s6,64(sp)
    4234:	03712e23          	sw	s7,60(sp)
    4238:	03912a23          	sw	s9,52(sp)
    423c:	03a12823          	sw	s10,48(sp)
    4240:	03b12623          	sw	s11,44(sp)
    4244:	00c12823          	sw	a2,16(sp)
    4248:	00e12a23          	sw	a4,20(sp)
    424c:	00f12023          	sw	a5,0(sp)
    4250:	01112223          	sw	a7,4(sp)
    4254:	06012c03          	lw	s8,96(sp)
    4258:	4c050863          	beqz	a0,4728 <game_visual_apply+0x51c>
    425c:	00050e13          	mv	t3,a0
    4260:	ffe00513          	li	a0,-2
    4264:	04058863          	beqz	a1,42b4 <game_visual_apply+0xa8>
    4268:	04060663          	beqz	a2,42b4 <game_visual_apply+0xa8>
    426c:	00068313          	mv	t1,a3
    4270:	04068263          	beqz	a3,42b4 <game_visual_apply+0xa8>
    4274:	040c0063          	beqz	s8,42b4 <game_visual_apply+0xa8>
    4278:	00100793          	li	a5,1
    427c:	00080b93          	mv	s7,a6
    4280:	00f88663          	beq	a7,a5,428c <game_visual_apply+0x80>
    4284:	00400793          	li	a5,4
    4288:	02f89663          	bne	a7,a5,42b4 <game_visual_apply+0xa8>
    428c:	00010737          	lui	a4,0x10
    4290:	ffe00513          	li	a0,-2
    4294:	03776063          	bltu	a4,s7,42b4 <game_visual_apply+0xa8>
    4298:	00012683          	lw	a3,0(sp)
    429c:	00200793          	li	a5,2
    42a0:	00d7ea63          	bltu	a5,a3,42b4 <game_visual_apply+0xa8>
    42a4:	000c2023          	sw	zero,0(s8)
    42a8:	000c2223          	sw	zero,4(s8)
    42ac:	04069263          	bnez	a3,42f0 <game_visual_apply+0xe4>
    42b0:	00000513          	li	a0,0
    42b4:	05c12083          	lw	ra,92(sp)
    42b8:	05812403          	lw	s0,88(sp)
    42bc:	05412483          	lw	s1,84(sp)
    42c0:	05012903          	lw	s2,80(sp)
    42c4:	04c12983          	lw	s3,76(sp)
    42c8:	04812a03          	lw	s4,72(sp)
    42cc:	04412a83          	lw	s5,68(sp)
    42d0:	04012b03          	lw	s6,64(sp)
    42d4:	03c12b83          	lw	s7,60(sp)
    42d8:	03812c03          	lw	s8,56(sp)
    42dc:	03412c83          	lw	s9,52(sp)
    42e0:	03012d03          	lw	s10,48(sp)
    42e4:	02c12d83          	lw	s11,44(sp)
    42e8:	06010113          	addi	sp,sp,96
    42ec:	00008067          	ret
    42f0:	008e2783          	lw	a5,8(t3)
    42f4:	00100693          	li	a3,1
    42f8:	fff00513          	li	a0,-1
    42fc:	faf6fce3          	bgeu	a3,a5,42b4 <game_visual_apply+0xa8>
    4300:	004e2783          	lw	a5,4(t3)
    4304:	000e2c83          	lw	s9,0(t3)
    4308:	00012637          	lui	a2,0x12
    430c:	00c585b3          	add	a1,a1,a2
    4310:	004cae83          	lw	t4,4(s9)
    4314:	00f12423          	sw	a5,8(sp)
    4318:	0405a603          	lw	a2,64(a1)
    431c:	0047a783          	lw	a5,4(a5)
    4320:	41d78d33          	sub	s10,a5,t4
    4324:	f8e678e3          	bgeu	a2,a4,42b4 <game_visual_apply+0xa8>
    4328:	00812703          	lw	a4,8(sp)
    432c:	0085a603          	lw	a2,8(a1)
    4330:	00072703          	lw	a4,0(a4) # 10000 <game+0x3aa8>
    4334:	f8c710e3          	bne	a4,a2,42b4 <game_visual_apply+0xa8>
    4338:	00c5a603          	lw	a2,12(a1)
    433c:	f6c79ce3          	bne	a5,a2,42b4 <game_visual_apply+0xa8>
    4340:	f60d0ae3          	beqz	s10,42b4 <game_visual_apply+0xa8>
    4344:	00012603          	lw	a2,0(sp)
    4348:	00200793          	li	a5,2
    434c:	00d60463          	beq	a2,a3,4354 <game_visual_apply+0x148>
    4350:	00100793          	li	a5,1
    4354:	fff00513          	li	a0,-1
    4358:	f5a7eee3          	bltu	a5,s10,42b4 <game_visual_apply+0xa8>
    435c:	000ca783          	lw	a5,0(s9)
    4360:	00fd07b3          	add	a5,s10,a5
    4364:	f4f718e3          	bne	a4,a5,42b4 <game_visual_apply+0xa8>
    4368:	00030a13          	mv	s4,t1
    436c:	00012623          	sw	zero,12(sp)
    4370:	00c12783          	lw	a5,12(sp)
    4374:	01412703          	lw	a4,20(sp)
    4378:	f2e78ce3          	beq	a5,a4,42b0 <game_visual_apply+0xa4>
    437c:	004a5783          	lhu	a5,4(s4)
    4380:	00600713          	li	a4,6
    4384:	38e79063          	bne	a5,a4,4704 <game_visual_apply+0x4f8>
    4388:	00ca2603          	lw	a2,12(s4)
    438c:	01800793          	li	a5,24
    4390:	7ff67713          	andi	a4,a2,2047
    4394:	02f70733          	mul	a4,a4,a5
    4398:	00ec86b3          	add	a3,s9,a4
    439c:	01c6c783          	lbu	a5,28(a3)
    43a0:	36078263          	beqz	a5,4704 <game_visual_apply+0x4f8>
    43a4:	00812783          	lw	a5,8(sp)
    43a8:	00e78733          	add	a4,a5,a4
    43ac:	01c74783          	lbu	a5,28(a4)
    43b0:	34078a63          	beqz	a5,4704 <game_visual_apply+0x4f8>
    43b4:	01872583          	lw	a1,24(a4)
    43b8:	0186a783          	lw	a5,24(a3)
    43bc:	34b79463          	bne	a5,a1,4704 <game_visual_apply+0x4f8>
    43c0:	34f61263          	bne	a2,a5,4704 <game_visual_apply+0x4f8>
    43c4:	01e6c783          	lbu	a5,30(a3)
    43c8:	32078e63          	beqz	a5,4704 <game_visual_apply+0x4f8>
    43cc:	01e74783          	lbu	a5,30(a4)
    43d0:	32078a63          	beqz	a5,4704 <game_visual_apply+0x4f8>
    43d4:	01072503          	lw	a0,16(a4)
    43d8:	0106a783          	lw	a5,16(a3)
    43dc:	32a79463          	bne	a5,a0,4704 <game_visual_apply+0x4f8>
    43e0:	01472583          	lw	a1,20(a4)
    43e4:	0146a783          	lw	a5,20(a3)
    43e8:	30b79e63          	bne	a5,a1,4704 <game_visual_apply+0x4f8>
    43ec:	00872b03          	lw	s6,8(a4)
    43f0:	03a52fb3          	mulhsu	t6,a0,s10
    43f4:	41fb5793          	srai	a5,s6,0x1f
    43f8:	00f12c23          	sw	a5,24(sp)
    43fc:	0086a783          	lw	a5,8(a3)
    4400:	41fb5613          	srai	a2,s6,0x1f
    4404:	41f7d413          	srai	s0,a5,0x1f
    4408:	40fb02b3          	sub	t0,s6,a5
    440c:	005b3e33          	sltu	t3,s6,t0
    4410:	40860633          	sub	a2,a2,s0
    4414:	41c60633          	sub	a2,a2,t3
    4418:	02ad0e33          	mul	t3,s10,a0
    441c:	2fc29463          	bne	t0,t3,4704 <game_visual_apply+0x4f8>
    4420:	2ff61263          	bne	a2,t6,4704 <game_visual_apply+0x4f8>
    4424:	00c72983          	lw	s3,12(a4)
    4428:	03a5a4b3          	mulhsu	s1,a1,s10
    442c:	41f9d713          	srai	a4,s3,0x1f
    4430:	00e12c23          	sw	a4,24(sp)
    4434:	00c6a703          	lw	a4,12(a3)
    4438:	41f9d693          	srai	a3,s3,0x1f
    443c:	41f75d93          	srai	s11,a4,0x1f
    4440:	40e98fb3          	sub	t6,s3,a4
    4444:	01f9b3b3          	sltu	t2,s3,t6
    4448:	41b686b3          	sub	a3,a3,s11
    444c:	407686b3          	sub	a3,a3,t2
    4450:	02bd03b3          	mul	t2,s10,a1
    4454:	2a7f9863          	bne	t6,t2,4704 <game_visual_apply+0x4f8>
    4458:	2a969663          	bne	a3,s1,4704 <game_visual_apply+0x4f8>
    445c:	00012803          	lw	a6,0(sp)
    4460:	00100393          	li	t2,1
    4464:	18781e63          	bne	a6,t2,4600 <game_visual_apply+0x3f4>
    4468:	037284b3          	mul	s1,t0,s7
    446c:	000105b7          	lui	a1,0x10
    4470:	fff58593          	addi	a1,a1,-1 # ffff <game+0x3aa7>
    4474:	03760633          	mul	a2,a2,s7
    4478:	0372b2b3          	mulhu	t0,t0,s7
    447c:	00560633          	add	a2,a2,t0
    4480:	41f65513          	srai	a0,a2,0x1f
    4484:	00b57533          	and	a0,a0,a1
    4488:	009504b3          	add	s1,a0,s1
    448c:	00a4b533          	sltu	a0,s1,a0
    4490:	00c50533          	add	a0,a0,a2
    4494:	01051613          	slli	a2,a0,0x10
    4498:	0104d493          	srli	s1,s1,0x10
    449c:	009664b3          	or	s1,a2,s1
    44a0:	037686b3          	mul	a3,a3,s7
    44a4:	41055513          	srai	a0,a0,0x10
    44a8:	00850533          	add	a0,a0,s0
    44ac:	00f487b3          	add	a5,s1,a5
    44b0:	0097b4b3          	sltu	s1,a5,s1
    44b4:	00078a93          	mv	s5,a5
    44b8:	00a484b3          	add	s1,s1,a0
    44bc:	037fb633          	mulhu	a2,t6,s7
    44c0:	037f8433          	mul	s0,t6,s7
    44c4:	00c68fb3          	add	t6,a3,a2
    44c8:	41ffd693          	srai	a3,t6,0x1f
    44cc:	00b6f6b3          	and	a3,a3,a1
    44d0:	00868433          	add	s0,a3,s0
    44d4:	00d436b3          	sltu	a3,s0,a3
    44d8:	01f686b3          	add	a3,a3,t6
    44dc:	01069613          	slli	a2,a3,0x10
    44e0:	01045413          	srli	s0,s0,0x10
    44e4:	00866433          	or	s0,a2,s0
    44e8:	00e40733          	add	a4,s0,a4
    44ec:	4106d693          	srai	a3,a3,0x10
    44f0:	00873433          	sltu	s0,a4,s0
    44f4:	01b686b3          	add	a3,a3,s11
    44f8:	00070913          	mv	s2,a4
    44fc:	00d40433          	add	s0,s0,a3
    4500:	800006b7          	lui	a3,0x80000
    4504:	00da8633          	add	a2,s5,a3
    4508:	01563633          	sltu	a2,a2,s5
    450c:	00960633          	add	a2,a2,s1
    4510:	1e061a63          	bnez	a2,4704 <game_visual_apply+0x4f8>
    4514:	00d906b3          	add	a3,s2,a3
    4518:	0126b6b3          	sltu	a3,a3,s2
    451c:	008686b3          	add	a3,a3,s0
    4520:	1e069263          	bnez	a3,4704 <game_visual_apply+0x4f8>
    4524:	00412783          	lw	a5,4(sp)
    4528:	0187d693          	srli	a3,a5,0x18
    452c:	00879613          	slli	a2,a5,0x8
    4530:	160ac263          	bltz	s5,4694 <game_visual_apply+0x488>
    4534:	000a8513          	mv	a0,s5
    4538:	00048593          	mv	a1,s1
    453c:	00c12e23          	sw	a2,28(sp)
    4540:	00d12c23          	sw	a3,24(sp)
    4544:	754010ef          	jal	ra,5c98 <__divdi3>
    4548:	01812683          	lw	a3,24(sp)
    454c:	01c12603          	lw	a2,28(sp)
    4550:	01012783          	lw	a5,16(sp)
    4554:	0c87d583          	lhu	a1,200(a5)
    4558:	0ca7dd83          	lhu	s11,202(a5)
    455c:	0015d593          	srli	a1,a1,0x1
    4560:	40b50fb3          	sub	t6,a0,a1
    4564:	01f12c23          	sw	t6,24(sp)
    4568:	000085b7          	lui	a1,0x8
    456c:	001ddd93          	srli	s11,s11,0x1
    4570:	00bf85b3          	add	a1,t6,a1
    4574:	00010537          	lui	a0,0x10
    4578:	14094a63          	bltz	s2,46cc <game_visual_apply+0x4c0>
    457c:	18a5f463          	bgeu	a1,a0,4704 <game_visual_apply+0x4f8>
    4580:	00090513          	mv	a0,s2
    4584:	00040593          	mv	a1,s0
    4588:	710010ef          	jal	ra,5c98 <__divdi3>
    458c:	01812f83          	lw	t6,24(sp)
    4590:	41b50533          	sub	a0,a0,s11
    4594:	000086b7          	lui	a3,0x8
    4598:	16d55663          	bge	a0,a3,4704 <game_visual_apply+0x4f8>
    459c:	41fb5793          	srai	a5,s6,0x1f
    45a0:	0097c663          	blt	a5,s1,45ac <game_visual_apply+0x3a0>
    45a4:	16f49a63          	bne	s1,a5,4718 <game_visual_apply+0x50c>
    45a8:	175b7863          	bgeu	s6,s5,4718 <game_visual_apply+0x50c>
    45ac:	416a88b3          	sub	a7,s5,s6
    45b0:	41f9d793          	srai	a5,s3,0x1f
    45b4:	0087c663          	blt	a5,s0,45c0 <game_visual_apply+0x3b4>
    45b8:	16f41463          	bne	s0,a5,4720 <game_visual_apply+0x514>
    45bc:	1729f263          	bgeu	s3,s2,4720 <game_visual_apply+0x514>
    45c0:	41390e33          	sub	t3,s2,s3
    45c4:	01c8f463          	bgeu	a7,t3,45cc <game_visual_apply+0x3c0>
    45c8:	000e0893          	mv	a7,t3
    45cc:	004c2783          	lw	a5,4(s8)
    45d0:	0117f463          	bgeu	a5,a7,45d8 <game_visual_apply+0x3cc>
    45d4:	011c2223          	sw	a7,4(s8)
    45d8:	000a1783          	lh	a5,0(s4)
    45dc:	01f79663          	bne	a5,t6,45e8 <game_visual_apply+0x3dc>
    45e0:	002a1783          	lh	a5,2(s4)
    45e4:	12f50063          	beq	a0,a5,4704 <game_visual_apply+0x4f8>
    45e8:	000c2783          	lw	a5,0(s8)
    45ec:	01fa1023          	sh	t6,0(s4)
    45f0:	00aa1123          	sh	a0,2(s4)
    45f4:	00178793          	addi	a5,a5,1
    45f8:	00fc2023          	sw	a5,0(s8)
    45fc:	1080006f          	j	4704 <game_visual_apply+0x4f8>
    4600:	02ab84b3          	mul	s1,s7,a0
    4604:	000106b7          	lui	a3,0x10
    4608:	fff68693          	addi	a3,a3,-1 # ffff <game+0x3aa7>
    460c:	41fb5713          	srai	a4,s6,0x1f
    4610:	03752533          	mulhsu	a0,a0,s7
    4614:	02bb8433          	mul	s0,s7,a1
    4618:	41f55793          	srai	a5,a0,0x1f
    461c:	00d7f7b3          	and	a5,a5,a3
    4620:	009784b3          	add	s1,a5,s1
    4624:	00f4b7b3          	sltu	a5,s1,a5
    4628:	00a78533          	add	a0,a5,a0
    462c:	01051793          	slli	a5,a0,0x10
    4630:	41055513          	srai	a0,a0,0x10
    4634:	00e50533          	add	a0,a0,a4
    4638:	0104d493          	srli	s1,s1,0x10
    463c:	0375a5b3          	mulhsu	a1,a1,s7
    4640:	0097e4b3          	or	s1,a5,s1
    4644:	016487b3          	add	a5,s1,s6
    4648:	0097b4b3          	sltu	s1,a5,s1
    464c:	00078a93          	mv	s5,a5
    4650:	41f9d793          	srai	a5,s3,0x1f
    4654:	00a484b3          	add	s1,s1,a0
    4658:	41f5d713          	srai	a4,a1,0x1f
    465c:	00d77733          	and	a4,a4,a3
    4660:	00870433          	add	s0,a4,s0
    4664:	00e43733          	sltu	a4,s0,a4
    4668:	00b705b3          	add	a1,a4,a1
    466c:	01059713          	slli	a4,a1,0x10
    4670:	01045413          	srli	s0,s0,0x10
    4674:	00876433          	or	s0,a4,s0
    4678:	01340733          	add	a4,s0,s3
    467c:	4105d593          	srai	a1,a1,0x10
    4680:	00873433          	sltu	s0,a4,s0
    4684:	00f585b3          	add	a1,a1,a5
    4688:	00070913          	mv	s2,a4
    468c:	00b40433          	add	s0,s0,a1
    4690:	e71ff06f          	j	4500 <game_visual_apply+0x2f4>
    4694:	41560533          	sub	a0,a2,s5
    4698:	00a63fb3          	sltu	t6,a2,a0
    469c:	409685b3          	sub	a1,a3,s1
    46a0:	41f585b3          	sub	a1,a1,t6
    46a4:	00153f93          	seqz	t6,a0
    46a8:	41f585b3          	sub	a1,a1,t6
    46ac:	fff50513          	addi	a0,a0,-1 # ffff <game+0x3aa7>
    46b0:	00c12e23          	sw	a2,28(sp)
    46b4:	00d12c23          	sw	a3,24(sp)
    46b8:	5e0010ef          	jal	ra,5c98 <__divdi3>
    46bc:	01c12603          	lw	a2,28(sp)
    46c0:	01812683          	lw	a3,24(sp)
    46c4:	40a00533          	neg	a0,a0
    46c8:	e89ff06f          	j	4550 <game_visual_apply+0x344>
    46cc:	02a5fc63          	bgeu	a1,a0,4704 <game_visual_apply+0x4f8>
    46d0:	41260533          	sub	a0,a2,s2
    46d4:	00a632b3          	sltu	t0,a2,a0
    46d8:	408685b3          	sub	a1,a3,s0
    46dc:	405585b3          	sub	a1,a1,t0
    46e0:	00153293          	seqz	t0,a0
    46e4:	405585b3          	sub	a1,a1,t0
    46e8:	fff50513          	addi	a0,a0,-1
    46ec:	5ac010ef          	jal	ra,5c98 <__divdi3>
    46f0:	40a00533          	neg	a0,a0
    46f4:	41b50533          	sub	a0,a0,s11
    46f8:	ffff86b7          	lui	a3,0xffff8
    46fc:	01812f83          	lw	t6,24(sp)
    4700:	e8d55ae3          	bge	a0,a3,4594 <game_visual_apply+0x388>
    4704:	00c12783          	lw	a5,12(sp)
    4708:	010a0a13          	addi	s4,s4,16
    470c:	00178793          	addi	a5,a5,1
    4710:	00f12623          	sw	a5,12(sp)
    4714:	c5dff06f          	j	4370 <game_visual_apply+0x164>
    4718:	415b08b3          	sub	a7,s6,s5
    471c:	e95ff06f          	j	45b0 <game_visual_apply+0x3a4>
    4720:	41298e33          	sub	t3,s3,s2
    4724:	ea1ff06f          	j	45c4 <game_visual_apply+0x3b8>
    4728:	ffe00513          	li	a0,-2
    472c:	b89ff06f          	j	42b4 <game_visual_apply+0xa8>

00004730 <now>:
    4730:	f8b0c7b7          	lui	a5,0xf8b0c
    4734:	ff87a503          	lw	a0,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8aeca58>
    4738:	00008067          	ret

0000473c <work_size>:
    473c:	00050e13          	mv	t3,a0
    4740:	00000313          	li	t1,0
    4744:	000e1537          	lui	a0,0xe1
    4748:	00000893          	li	a7,0
    474c:	50000f13          	li	t5,1280
    4750:	2d000f93          	li	t6,720
    4754:	00c31863          	bne	t1,a2,4764 <work_size+0x28>
    4758:	00088463          	beqz	a7,4760 <work_size+0x24>
    475c:	fff00513          	li	a0,-1
    4760:	00008067          	ret
    4764:	0045d703          	lhu	a4,4(a1) # 8004 <__global_pointer$+0x884>
    4768:	00059683          	lh	a3,0(a1)
    476c:	00571713          	slli	a4,a4,0x5
    4770:	00ee0733          	add	a4,t3,a4
    4774:	00068813          	mv	a6,a3
    4778:	0006d463          	bgez	a3,4780 <work_size+0x44>
    477c:	00000813          	li	a6,0
    4780:	00875783          	lhu	a5,8(a4)
    4784:	01081813          	slli	a6,a6,0x10
    4788:	41085813          	srai	a6,a6,0x10
    478c:	00d787b3          	add	a5,a5,a3
    4790:	00ff5463          	bge	t5,a5,4798 <work_size+0x5c>
    4794:	50000793          	li	a5,1280
    4798:	04f85a63          	bge	a6,a5,47ec <work_size+0xb0>
    479c:	00259e83          	lh	t4,2(a1)
    47a0:	000e8693          	mv	a3,t4
    47a4:	000ed463          	bgez	t4,47ac <work_size+0x70>
    47a8:	00000693          	li	a3,0
    47ac:	00a75703          	lhu	a4,10(a4)
    47b0:	01069693          	slli	a3,a3,0x10
    47b4:	4106d693          	srai	a3,a3,0x10
    47b8:	01d70733          	add	a4,a4,t4
    47bc:	00efd463          	bge	t6,a4,47c4 <work_size+0x88>
    47c0:	2d000713          	li	a4,720
    47c4:	02e6d463          	bge	a3,a4,47ec <work_size+0xb0>
    47c8:	40d70733          	sub	a4,a4,a3
    47cc:	410787b3          	sub	a5,a5,a6
    47d0:	02e786b3          	mul	a3,a5,a4
    47d4:	02e797b3          	mulh	a5,a5,a4
    47d8:	00d50733          	add	a4,a0,a3
    47dc:	00a736b3          	sltu	a3,a4,a0
    47e0:	00070513          	mv	a0,a4
    47e4:	00f887b3          	add	a5,a7,a5
    47e8:	00f688b3          	add	a7,a3,a5
    47ec:	00130313          	addi	t1,t1,1
    47f0:	01058593          	addi	a1,a1,16
    47f4:	f61ff06f          	j	4754 <work_size+0x18>

000047f8 <_putchar>:
    47f8:	f8010737          	lui	a4,0xf8010
    47fc:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff0a64>
    4800:	0107d793          	srli	a5,a5,0x10
    4804:	0ff7f793          	zext.b	a5,a5
    4808:	fe078ae3          	beqz	a5,47fc <_putchar+0x4>
    480c:	00a72023          	sw	a0,0(a4)
    4810:	00008067          	ret

00004814 <bsp_printf>:
    4814:	f8010113          	addi	sp,sp,-128
    4818:	06f12a23          	sw	a5,116(sp)
    481c:	06410793          	addi	a5,sp,100
    4820:	05212823          	sw	s2,80(sp)
    4824:	05312623          	sw	s3,76(sp)
    4828:	05412423          	sw	s4,72(sp)
    482c:	05512223          	sw	s5,68(sp)
    4830:	05612023          	sw	s6,64(sp)
    4834:	03712e23          	sw	s7,60(sp)
    4838:	04112e23          	sw	ra,92(sp)
    483c:	04812c23          	sw	s0,88(sp)
    4840:	04912a23          	sw	s1,84(sp)
    4844:	03812c23          	sw	s8,56(sp)
    4848:	03912a23          	sw	s9,52(sp)
    484c:	00050993          	mv	s3,a0
    4850:	06b12223          	sw	a1,100(sp)
    4854:	06c12423          	sw	a2,104(sp)
    4858:	06d12623          	sw	a3,108(sp)
    485c:	06e12823          	sw	a4,112(sp)
    4860:	07012c23          	sw	a6,120(sp)
    4864:	07112e23          	sw	a7,124(sp)
    4868:	00f12623          	sw	a5,12(sp)
    486c:	00000913          	li	s2,0
    4870:	06600a13          	li	s4,102
    4874:	07300a93          	li	s5,115
    4878:	07800b13          	li	s6,120
    487c:	06300b93          	li	s7,99
    4880:	012987b3          	add	a5,s3,s2
    4884:	0007c503          	lbu	a0,0(a5)
    4888:	02051c63          	bnez	a0,48c0 <bsp_printf+0xac>
    488c:	05c12083          	lw	ra,92(sp)
    4890:	05812403          	lw	s0,88(sp)
    4894:	05412483          	lw	s1,84(sp)
    4898:	05012903          	lw	s2,80(sp)
    489c:	04c12983          	lw	s3,76(sp)
    48a0:	04812a03          	lw	s4,72(sp)
    48a4:	04412a83          	lw	s5,68(sp)
    48a8:	04012b03          	lw	s6,64(sp)
    48ac:	03c12b83          	lw	s7,60(sp)
    48b0:	03812c03          	lw	s8,56(sp)
    48b4:	03412c83          	lw	s9,52(sp)
    48b8:	08010113          	addi	sp,sp,128
    48bc:	00008067          	ret
    48c0:	02500793          	li	a5,37
    48c4:	0cf51463          	bne	a0,a5,498c <bsp_printf+0x178>
    48c8:	06400713          	li	a4,100
    48cc:	05800693          	li	a3,88
    48d0:	00190913          	addi	s2,s2,1
    48d4:	012987b3          	add	a5,s3,s2
    48d8:	0007c783          	lbu	a5,0(a5)
    48dc:	0c078863          	beqz	a5,49ac <bsp_printf+0x198>
    48e0:	15478a63          	beq	a5,s4,4a34 <bsp_printf+0x220>
    48e4:	04fa6863          	bltu	s4,a5,4934 <bsp_printf+0x120>
    48e8:	09778a63          	beq	a5,s7,497c <bsp_printf+0x168>
    48ec:	0ce78a63          	beq	a5,a4,49c0 <bsp_printf+0x1ac>
    48f0:	fed790e3          	bne	a5,a3,48d0 <bsp_printf+0xbc>
    48f4:	00c12783          	lw	a5,12(sp)
    48f8:	000074b7          	lui	s1,0x7
    48fc:	01c00413          	li	s0,28
    4900:	0007ac83          	lw	s9,0(a5)
    4904:	00478713          	addi	a4,a5,4
    4908:	00e12623          	sw	a4,12(sp)
    490c:	db448493          	addi	s1,s1,-588 # 6db4 <digits+0x60>
    4910:	ffc00c13          	li	s8,-4
    4914:	008cd7b3          	srl	a5,s9,s0
    4918:	00f7f793          	andi	a5,a5,15
    491c:	00f487b3          	add	a5,s1,a5
    4920:	0007c503          	lbu	a0,0(a5)
    4924:	ffc40413          	addi	s0,s0,-4
    4928:	ed1ff0ef          	jal	ra,47f8 <_putchar>
    492c:	ff8414e3          	bne	s0,s8,4914 <bsp_printf+0x100>
    4930:	07c0006f          	j	49ac <bsp_printf+0x198>
    4934:	07578063          	beq	a5,s5,4994 <bsp_printf+0x180>
    4938:	f9679ce3          	bne	a5,s6,48d0 <bsp_printf+0xbc>
    493c:	00c12783          	lw	a5,12(sp)
    4940:	000074b7          	lui	s1,0x7
    4944:	01c00413          	li	s0,28
    4948:	0007ac83          	lw	s9,0(a5)
    494c:	00478713          	addi	a4,a5,4
    4950:	00e12623          	sw	a4,12(sp)
    4954:	dc848493          	addi	s1,s1,-568 # 6dc8 <digits+0x74>
    4958:	ffc00c13          	li	s8,-4
    495c:	008cd7b3          	srl	a5,s9,s0
    4960:	00f7f793          	andi	a5,a5,15
    4964:	00f487b3          	add	a5,s1,a5
    4968:	0007c503          	lbu	a0,0(a5)
    496c:	ffc40413          	addi	s0,s0,-4
    4970:	e89ff0ef          	jal	ra,47f8 <_putchar>
    4974:	ff8414e3          	bne	s0,s8,495c <bsp_printf+0x148>
    4978:	0340006f          	j	49ac <bsp_printf+0x198>
    497c:	00c12783          	lw	a5,12(sp)
    4980:	0007c503          	lbu	a0,0(a5)
    4984:	00478713          	addi	a4,a5,4
    4988:	00e12623          	sw	a4,12(sp)
    498c:	e6dff0ef          	jal	ra,47f8 <_putchar>
    4990:	01c0006f          	j	49ac <bsp_printf+0x198>
    4994:	00c12783          	lw	a5,12(sp)
    4998:	0007a403          	lw	s0,0(a5)
    499c:	00478713          	addi	a4,a5,4
    49a0:	00e12623          	sw	a4,12(sp)
    49a4:	00044503          	lbu	a0,0(s0)
    49a8:	00051663          	bnez	a0,49b4 <bsp_printf+0x1a0>
    49ac:	00190913          	addi	s2,s2,1
    49b0:	ed1ff06f          	j	4880 <bsp_printf+0x6c>
    49b4:	00140413          	addi	s0,s0,1
    49b8:	e41ff0ef          	jal	ra,47f8 <_putchar>
    49bc:	fe9ff06f          	j	49a4 <bsp_printf+0x190>
    49c0:	00c12783          	lw	a5,12(sp)
    49c4:	0007a483          	lw	s1,0(a5)
    49c8:	00478713          	addi	a4,a5,4
    49cc:	00e12623          	sw	a4,12(sp)
    49d0:	0004d863          	bgez	s1,49e0 <bsp_printf+0x1cc>
    49d4:	02d00513          	li	a0,45
    49d8:	e21ff0ef          	jal	ra,47f8 <_putchar>
    49dc:	409004b3          	neg	s1,s1
    49e0:	01010413          	addi	s0,sp,16
    49e4:	00040c13          	mv	s8,s0
    49e8:	00a00713          	li	a4,10
    49ec:	00049e63          	bnez	s1,4a08 <bsp_printf+0x1f4>
    49f0:	01840c63          	beq	s0,s8,4a08 <bsp_printf+0x1f4>
    49f4:	fff44503          	lbu	a0,-1(s0)
    49f8:	fff40413          	addi	s0,s0,-1
    49fc:	dfdff0ef          	jal	ra,47f8 <_putchar>
    4a00:	ff841ae3          	bne	s0,s8,49f4 <bsp_printf+0x1e0>
    4a04:	fa9ff06f          	j	49ac <bsp_printf+0x198>
    4a08:	02e4e7b3          	rem	a5,s1,a4
    4a0c:	00140413          	addi	s0,s0,1
    4a10:	03078793          	addi	a5,a5,48
    4a14:	02e4c4b3          	div	s1,s1,a4
    4a18:	fef40fa3          	sb	a5,-1(s0)
    4a1c:	fd1ff06f          	j	49ec <bsp_printf+0x1d8>
    4a20:	00140413          	addi	s0,s0,1
    4a24:	dd5ff0ef          	jal	ra,47f8 <_putchar>
    4a28:	00044503          	lbu	a0,0(s0)
    4a2c:	fe051ae3          	bnez	a0,4a20 <bsp_printf+0x20c>
    4a30:	f7dff06f          	j	49ac <bsp_printf+0x198>
    4a34:	00007437          	lui	s0,0x7
    4a38:	d6840413          	addi	s0,s0,-664 # 6d68 <digits+0x14>
    4a3c:	fedff06f          	j	4a28 <bsp_printf+0x214>

00004a40 <stop>:
    4a40:	00050593          	mv	a1,a0
    4a44:	00007537          	lui	a0,0x7
    4a48:	ff010113          	addi	sp,sp,-16
    4a4c:	ddc50513          	addi	a0,a0,-548 # 6ddc <digits+0x88>
    4a50:	00112623          	sw	ra,12(sp)
    4a54:	dc1ff0ef          	jal	ra,4814 <bsp_printf>
    4a58:	00000013          	nop
    4a5c:	ffdff06f          	j	4a58 <stop+0x18>

00004a60 <service_frame>:
    4a60:	01452783          	lw	a5,20(a0)
    4a64:	3a078863          	beqz	a5,4e14 <service_frame+0x3b4>
    4a68:	01852703          	lw	a4,24(a0)
    4a6c:	fc010113          	addi	sp,sp,-64
    4a70:	02812c23          	sw	s0,56(sp)
    4a74:	02112e23          	sw	ra,60(sp)
    4a78:	02912a23          	sw	s1,52(sp)
    4a7c:	03212823          	sw	s2,48(sp)
    4a80:	03312623          	sw	s3,44(sp)
    4a84:	01052783          	lw	a5,16(a0)
    4a88:	00050413          	mv	s0,a0
    4a8c:	1a071463          	bnez	a4,4c34 <service_frame+0x1d4>
    4a90:	02452703          	lw	a4,36(a0)
    4a94:	00012423          	sw	zero,8(sp)
    4a98:	02071e63          	bnez	a4,4ad4 <service_frame+0x74>
    4a9c:	0000c737          	lui	a4,0xc
    4aa0:	00379793          	slli	a5,a5,0x3
    4aa4:	54870713          	addi	a4,a4,1352 # c548 <slots>
    4aa8:	00f707b3          	add	a5,a4,a5
    4aac:	0007a583          	lw	a1,0(a5)
    4ab0:	00052503          	lw	a0,0(a0)
    4ab4:	00810613          	addi	a2,sp,8
    4ab8:	8d9fc0ef          	jal	ra,1390 <engine_poll>
    4abc:	00054863          	bltz	a0,4acc <service_frame+0x6c>
    4ac0:	14050c63          	beqz	a0,4c18 <service_frame+0x1b8>
    4ac4:	00812783          	lw	a5,8(sp)
    4ac8:	00078663          	beqz	a5,4ad4 <service_frame+0x74>
    4acc:	00900513          	li	a0,9
    4ad0:	f71ff0ef          	jal	ra,4a40 <stop>
    4ad4:	02442783          	lw	a5,36(s0)
    4ad8:	0000c4b7          	lui	s1,0xc
    4adc:	01042983          	lw	s3,16(s0)
    4ae0:	30848493          	addi	s1,s1,776 # c308 <records>
    4ae4:	0c079863          	bnez	a5,4bb4 <service_frame+0x154>
    4ae8:	f8b0c7b7          	lui	a5,0xf8b0c
    4aec:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8aeca58>
    4af0:	00842503          	lw	a0,8(s0)
    4af4:	00007937          	lui	s2,0x7
    4af8:	fd890593          	addi	a1,s2,-40 # 6fd8 <after>
    4afc:	02f42023          	sw	a5,32(s0)
    4b00:	bf8fd0ef          	jal	ra,1ef8 <platform_snapshot>
    4b04:	01c42783          	lw	a5,28(s0)
    4b08:	02042603          	lw	a2,32(s0)
    4b0c:	01000713          	li	a4,16
    4b10:	40f60633          	sub	a2,a2,a5
    4b14:	0f000793          	li	a5,240
    4b18:	02f987b3          	mul	a5,s3,a5
    4b1c:	fd890913          	addi	s2,s2,-40
    4b20:	8e818593          	addi	a1,gp,-1816 # 7068 <before>
    4b24:	09000513          	li	a0,144
    4b28:	00f487b3          	add	a5,s1,a5
    4b2c:	02c7a623          	sw	a2,44(a5)
    4b30:	012706b3          	add	a3,a4,s2
    4b34:	00b70833          	add	a6,a4,a1
    4b38:	0006a683          	lw	a3,0(a3) # ffff8000 <__freertos_irq_stack_top+0xfffd8a60>
    4b3c:	00082803          	lw	a6,0(a6)
    4b40:	00470713          	addi	a4,a4,4
    4b44:	00478793          	addi	a5,a5,4
    4b48:	410686b3          	sub	a3,a3,a6
    4b4c:	04d7aa23          	sw	a3,84(a5)
    4b50:	fea710e3          	bne	a4,a0,4b30 <service_frame+0xd0>
    4b54:	0f000913          	li	s2,240
    4b58:	03298933          	mul	s2,s3,s2
    4b5c:	97818513          	addi	a0,gp,-1672 # 70f8 <budget>
    4b60:	01248933          	add	s2,s1,s2
    4b64:	03492683          	lw	a3,52(s2)
    4b68:	01492583          	lw	a1,20(s2)
    4b6c:	ca4fd0ef          	jal	ra,2010 <frame_budget_observe>
    4b70:	01042783          	lw	a5,16(s0)
    4b74:	00042503          	lw	a0,0(s0)
    4b78:	0000c5b7          	lui	a1,0xc
    4b7c:	00379793          	slli	a5,a5,0x3
    4b80:	54858593          	addi	a1,a1,1352 # c548 <slots>
    4b84:	00f585b3          	add	a1,a1,a5
    4b88:	00810613          	addi	a2,sp,8
    4b8c:	e3dfc0ef          	jal	ra,19c8 <engine_scene_reclaim>
    4b90:	00100793          	li	a5,1
    4b94:	00f51663          	bne	a0,a5,4ba0 <service_frame+0x140>
    4b98:	00812783          	lw	a5,8(sp)
    4b9c:	00078663          	beqz	a5,4ba8 <service_frame+0x148>
    4ba0:	00a00513          	li	a0,10
    4ba4:	e9dff0ef          	jal	ra,4a40 <stop>
    4ba8:	01492783          	lw	a5,20(s2)
    4bac:	02a42223          	sw	a0,36(s0)
    4bb0:	02f42423          	sw	a5,40(s0)
    4bb4:	0f000793          	li	a5,240
    4bb8:	02f989b3          	mul	s3,s3,a5
    4bbc:	01042603          	lw	a2,16(s0)
    4bc0:	0000c7b7          	lui	a5,0xc
    4bc4:	54878793          	addi	a5,a5,1352 # c548 <slots>
    4bc8:	00361613          	slli	a2,a2,0x3
    4bcc:	00c787b3          	add	a5,a5,a2
    4bd0:	0007a603          	lw	a2,0(a5)
    4bd4:	00042583          	lw	a1,0(s0)
    4bd8:	00442503          	lw	a0,4(s0)
    4bdc:	013484b3          	add	s1,s1,s3
    4be0:	0004a703          	lw	a4,0(s1)
    4be4:	0084a683          	lw	a3,8(s1)
    4be8:	00271713          	slli	a4,a4,0x2
    4bec:	00275713          	srli	a4,a4,0x2
    4bf0:	01e69693          	slli	a3,a3,0x1e
    4bf4:	00e6e6b3          	or	a3,a3,a4
    4bf8:	9c5fc0ef          	jal	ra,15bc <display_publish>
    4bfc:	00150713          	addi	a4,a0,1
    4c00:	00100793          	li	a5,1
    4c04:	00e7f663          	bgeu	a5,a4,4c10 <service_frame+0x1b0>
    4c08:	00b00513          	li	a0,11
    4c0c:	e35ff0ef          	jal	ra,4a40 <stop>
    4c10:	00051463          	bnez	a0,4c18 <service_frame+0x1b8>
    4c14:	00f42c23          	sw	a5,24(s0)
    4c18:	03c12083          	lw	ra,60(sp)
    4c1c:	03812403          	lw	s0,56(sp)
    4c20:	03412483          	lw	s1,52(sp)
    4c24:	03012903          	lw	s2,48(sp)
    4c28:	02c12983          	lw	s3,44(sp)
    4c2c:	04010113          	addi	sp,sp,64
    4c30:	00008067          	ret
    4c34:	0000c737          	lui	a4,0xc
    4c38:	00379793          	slli	a5,a5,0x3
    4c3c:	54870713          	addi	a4,a4,1352 # c548 <slots>
    4c40:	00f707b3          	add	a5,a4,a5
    4c44:	0007a583          	lw	a1,0(a5)
    4c48:	00452503          	lw	a0,4(a0)
    4c4c:	00810613          	addi	a2,sp,8
    4c50:	a25fc0ef          	jal	ra,1674 <display_poll>
    4c54:	00055663          	bgez	a0,4c60 <service_frame+0x200>
    4c58:	00c00513          	li	a0,12
    4c5c:	de5ff0ef          	jal	ra,4a40 <stop>
    4c60:	fa050ce3          	beqz	a0,4c18 <service_frame+0x1b8>
    4c64:	01042903          	lw	s2,16(s0)
    4c68:	0f000493          	li	s1,240
    4c6c:	0000c9b7          	lui	s3,0xc
    4c70:	029904b3          	mul	s1,s2,s1
    4c74:	30898793          	addi	a5,s3,776 # c308 <records>
    4c78:	02042703          	lw	a4,32(s0)
    4c7c:	00c12683          	lw	a3,12(sp)
    4c80:	00c42603          	lw	a2,12(s0)
    4c84:	00007537          	lui	a0,0x7
    4c88:	fa850513          	addi	a0,a0,-88 # 6fa8 <hud>
    4c8c:	00f484b3          	add	s1,s1,a5
    4c90:	f8b0c7b7          	lui	a5,0xf8b0c
    4c94:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8aeca58>
    4c98:	00048593          	mv	a1,s1
    4c9c:	40e787b3          	sub	a5,a5,a4
    4ca0:	02f4a823          	sw	a5,48(s1)
    4ca4:	01412783          	lw	a5,20(sp)
    4ca8:	01012703          	lw	a4,16(sp)
    4cac:	0cf4ae23          	sw	a5,220(s1)
    4cb0:	01c12783          	lw	a5,28(sp)
    4cb4:	0ce4ac23          	sw	a4,216(s1)
    4cb8:	01812703          	lw	a4,24(sp)
    4cbc:	0ef4a223          	sw	a5,228(s1)
    4cc0:	00442783          	lw	a5,4(s0)
    4cc4:	0ee4a023          	sw	a4,224(s1)
    4cc8:	0587a703          	lw	a4,88(a5)
    4ccc:	04e4a623          	sw	a4,76(s1)
    4cd0:	05c7a703          	lw	a4,92(a5)
    4cd4:	04e4a823          	sw	a4,80(s1)
    4cd8:	0607a783          	lw	a5,96(a5)
    4cdc:	04f4aa23          	sw	a5,84(s1)
    4ce0:	e30fe0ef          	jal	ra,3310 <game_hud_observe>
    4ce4:	0184a683          	lw	a3,24(s1)
    4ce8:	0244a783          	lw	a5,36(s1)
    4cec:	02c4a503          	lw	a0,44(s1)
    4cf0:	0384a583          	lw	a1,56(s1)
    4cf4:	00f687b3          	add	a5,a3,a5
    4cf8:	00d7b633          	sltu	a2,a5,a3
    4cfc:	0284a683          	lw	a3,40(s1)
    4d00:	30898713          	addi	a4,s3,776
    4d04:	00d786b3          	add	a3,a5,a3
    4d08:	00f6b833          	sltu	a6,a3,a5
    4d0c:	00c80633          	add	a2,a6,a2
    4d10:	00a68833          	add	a6,a3,a0
    4d14:	00d836b3          	sltu	a3,a6,a3
    4d18:	00c686b3          	add	a3,a3,a2
    4d1c:	00100613          	li	a2,1
    4d20:	00069663          	bnez	a3,4d2c <service_frame+0x2cc>
    4d24:	0105e463          	bltu	a1,a6,4d2c <service_frame+0x2cc>
    4d28:	00000613          	li	a2,0
    4d2c:	0f000693          	li	a3,240
    4d30:	02d906b3          	mul	a3,s2,a3
    4d34:	02c4ae23          	sw	a2,60(s1)
    4d38:	00f5b7b3          	sltu	a5,a1,a5
    4d3c:	00d706b3          	add	a3,a4,a3
    4d40:	06c6a803          	lw	a6,108(a3)
    4d44:	0606a603          	lw	a2,96(a3)
    4d48:	04f6a023          	sw	a5,64(a3)
    4d4c:	01060633          	add	a2,a2,a6
    4d50:	0686a803          	lw	a6,104(a3)
    4d54:	01060633          	add	a2,a2,a6
    4d58:	0706a803          	lw	a6,112(a3)
    4d5c:	01060633          	add	a2,a2,a6
    4d60:	00155813          	srli	a6,a0,0x1
    4d64:	00c87663          	bgeu	a6,a2,4d70 <service_frame+0x310>
    4d68:	0027e793          	ori	a5,a5,2
    4d6c:	04f6a023          	sw	a5,64(a3)
    4d70:	00a5fe63          	bgeu	a1,a0,4d8c <service_frame+0x32c>
    4d74:	0f000793          	li	a5,240
    4d78:	02f907b3          	mul	a5,s2,a5
    4d7c:	00f707b3          	add	a5,a4,a5
    4d80:	0407a683          	lw	a3,64(a5)
    4d84:	0046e693          	ori	a3,a3,4
    4d88:	04d7a023          	sw	a3,64(a5)
    4d8c:	0f000793          	li	a5,240
    4d90:	02f907b3          	mul	a5,s2,a5
    4d94:	00f707b3          	add	a5,a4,a5
    4d98:	0307a683          	lw	a3,48(a5)
    4d9c:	00d5f863          	bgeu	a1,a3,4dac <service_frame+0x34c>
    4da0:	0407a683          	lw	a3,64(a5)
    4da4:	0086e693          	ori	a3,a3,8
    4da8:	04d7a023          	sw	a3,64(a5)
    4dac:	0f000693          	li	a3,240
    4db0:	02d907b3          	mul	a5,s2,a3
    4db4:	00a00637          	lui	a2,0xa00
    4db8:	04060593          	addi	a1,a2,64 # a00040 <__freertos_irq_stack_top+0x9e0aa0>
    4dbc:	00f707b3          	add	a5,a4,a5
    4dc0:	0007a783          	lw	a5,0(a5)
    4dc4:	fff78793          	addi	a5,a5,-1
    4dc8:	7ff7f793          	andi	a5,a5,2047
    4dcc:	02d787b3          	mul	a5,a5,a3
    4dd0:	00000693          	li	a3,0
    4dd4:	00b787b3          	add	a5,a5,a1
    4dd8:	0f000593          	li	a1,240
    4ddc:	00d48833          	add	a6,s1,a3
    4de0:	00082803          	lw	a6,0(a6)
    4de4:	00d78533          	add	a0,a5,a3
    4de8:	00468693          	addi	a3,a3,4
    4dec:	01052023          	sw	a6,0(a0)
    4df0:	feb696e3          	bne	a3,a1,4ddc <service_frame+0x37c>
    4df4:	0330000f          	fence	rw,rw
    4df8:	02d907b3          	mul	a5,s2,a3
    4dfc:	00f70733          	add	a4,a4,a5
    4e00:	00072783          	lw	a5,0(a4)
    4e04:	00f62623          	sw	a5,12(a2)
    4e08:	00042a23          	sw	zero,20(s0)
    4e0c:	00042c23          	sw	zero,24(s0)
    4e10:	e09ff06f          	j	4c18 <service_frame+0x1b8>
    4e14:	00008067          	ret

00004e18 <game_run>:
    4e18:	ec010113          	addi	sp,sp,-320
    4e1c:	f80107b7          	lui	a5,0xf8010
    4e20:	12112e23          	sw	ra,316(sp)
    4e24:	12812c23          	sw	s0,312(sp)
    4e28:	12912a23          	sw	s1,308(sp)
    4e2c:	13212823          	sw	s2,304(sp)
    4e30:	13312623          	sw	s3,300(sp)
    4e34:	13412423          	sw	s4,296(sp)
    4e38:	13512223          	sw	s5,292(sp)
    4e3c:	13612023          	sw	s6,288(sp)
    4e40:	11712e23          	sw	s7,284(sp)
    4e44:	11812c23          	sw	s8,280(sp)
    4e48:	11912a23          	sw	s9,276(sp)
    4e4c:	11a12823          	sw	s10,272(sp)
    4e50:	11b12623          	sw	s11,268(sp)
    4e54:	0ab00713          	li	a4,171
    4e58:	00e7a423          	sw	a4,8(a5) # f8010008 <__freertos_irq_stack_top+0xf7ff0a68>
    4e5c:	00700713          	li	a4,7
    4e60:	00e7a623          	sw	a4,12(a5)
    4e64:	00200793          	li	a5,2
    4e68:	00b7f663          	bgeu	a5,a1,4e74 <game_run+0x5c>
    4e6c:	00200513          	li	a0,2
    4e70:	bd1ff0ef          	jal	ra,4a40 <stop>
    4e74:	00050c93          	mv	s9,a0
    4e78:	f8102537          	lui	a0,0xf8102
    4e7c:	00058493          	mv	s1,a1
    4e80:	820fd0ef          	jal	ra,1ea0 <platform_init>
    4e84:	fe0514e3          	bnez	a0,4e6c <game_run+0x54>
    4e88:	f81027b7          	lui	a5,0xf8102
    4e8c:	0087a783          	lw	a5,8(a5) # f8102008 <__freertos_irq_stack_top+0xf80e2a68>
    4e90:	02f12823          	sw	a5,48(sp)
    4e94:	00079663          	bnez	a5,4ea0 <game_run+0x88>
    4e98:	00300513          	li	a0,3
    4e9c:	fd5ff06f          	j	4e70 <game_run+0x58>
    4ea0:	00007537          	lui	a0,0x7
    4ea4:	00300893          	li	a7,3
    4ea8:	00100813          	li	a6,1
    4eac:	20000693          	li	a3,512
    4eb0:	04000793          	li	a5,64
    4eb4:	00100713          	li	a4,1
    4eb8:	00048613          	mv	a2,s1
    4ebc:	000c8593          	mv	a1,s9
    4ec0:	df450513          	addi	a0,a0,-524 # 6df4 <digits+0xa0>
    4ec4:	00012223          	sw	zero,4(sp)
    4ec8:	00012023          	sw	zero,0(sp)
    4ecc:	949ff0ef          	jal	ra,4814 <bsp_printf>
    4ed0:	0000c437          	lui	s0,0xc
    4ed4:	013535b7          	lui	a1,0x1353
    4ed8:	83958593          	addi	a1,a1,-1991 # 1352839 <__freertos_irq_stack_top+0x1333299>
    4edc:	55840513          	addi	a0,s0,1368 # c558 <game>
    4ee0:	b74fd0ef          	jal	ra,2254 <game_init>
    4ee4:	00012737          	lui	a4,0x12
    4ee8:	55840793          	addi	a5,s0,1368
    4eec:	00e787b3          	add	a5,a5,a4
    4ef0:	00007537          	lui	a0,0x7
    4ef4:	3e800713          	li	a4,1000
    4ef8:	04e79223          	sh	a4,68(a5)
    4efc:	00100613          	li	a2,1
    4f00:	00100713          	li	a4,1
    4f04:	3e800593          	li	a1,1000
    4f08:	e5c50513          	addi	a0,a0,-420 # 6e5c <digits+0x108>
    4f0c:	04e78323          	sb	a4,70(a5)
    4f10:	905ff0ef          	jal	ra,4814 <bsp_printf>
    4f14:	00910637          	lui	a2,0x910
    4f18:	009005b7          	lui	a1,0x900
    4f1c:	98c18513          	addi	a0,gp,-1652 # 710c <history>
    4f20:	0001eb37          	lui	s6,0x1e
    4f24:	a24ff0ef          	jal	ra,4148 <game_visual_init>
    4f28:	558b0b13          	addi	s6,s6,1368 # 1e558 <game+0x12000>
    4f2c:	000c9a63          	bnez	s9,4f40 <game_run+0x128>
    4f30:	00048863          	beqz	s1,4f40 <game_run+0x128>
    4f34:	55840593          	addi	a1,s0,1368
    4f38:	98c18513          	addi	a0,gp,-1652 # 710c <history>
    4f3c:	a1cff0ef          	jal	ra,4158 <game_visual_capture>
    4f40:	0000c7b7          	lui	a5,0xc
    4f44:	4e878c13          	addi	s8,a5,1256 # c4e8 <scenes>
    4f48:	00001437          	lui	s0,0x1
    4f4c:	4e878793          	addi	a5,a5,1256
    4f50:	02012423          	sw	zero,40(sp)
    4f54:	00810bb7          	lui	s7,0x810
    4f58:	06f12a23          	sw	a5,116(sp)
    4f5c:	000109b7          	lui	s3,0x10
    4f60:	02000a13          	li	s4,32
    4f64:	00009ab7          	lui	s5,0x9
    4f68:	84140913          	addi	s2,s0,-1983 # 841 <CUSTOM2+0x7e6>
    4f6c:	00100713          	li	a4,1
    4f70:	0000c6b7          	lui	a3,0xc
    4f74:	00800637          	lui	a2,0x800
    4f78:	008005b7          	lui	a1,0x800
    4f7c:	000b8513          	mv	a0,s7
    4f80:	f4cfe0ef          	jal	ra,36cc <game_assets_init>
    4f84:	00055c63          	bgez	a0,4f9c <game_run+0x184>
    4f88:	00400513          	li	a0,4
    4f8c:	ee5ff06f          	j	4e70 <game_run+0x58>
    4f90:	00100793          	li	a5,1
    4f94:	02f12423          	sw	a5,40(sp)
    4f98:	fd5ff06f          	j	4f6c <game_run+0x154>
    4f9c:	00800637          	lui	a2,0x800
    4fa0:	00c50633          	add	a2,a0,a2
    4fa4:	40a986b3          	sub	a3,s3,a0
    4fa8:	00100713          	li	a4,1
    4fac:	00060593          	mv	a1,a2
    4fb0:	000b8513          	mv	a0,s7
    4fb4:	8d4fe0ef          	jal	ra,3088 <game_hud_assets>
    4fb8:	fc0548e3          	bltz	a0,4f88 <game_run+0x170>
    4fbc:	060c9463          	bnez	s9,5024 <game_run+0x20c>
    4fc0:	400b8793          	addi	a5,s7,1024 # 810400 <__freertos_irq_stack_top+0x7f0e60>
    4fc4:	00fc2c23          	sw	a5,24(s8)
    4fc8:	015b87b3          	add	a5,s7,s5
    4fcc:	02fc2023          	sw	a5,32(s8)
    4fd0:	0000c7b7          	lui	a5,0xc
    4fd4:	00fb87b3          	add	a5,s7,a5
    4fd8:	02fc2223          	sw	a5,36(s8)
    4fdc:	02812783          	lw	a5,40(sp)
    4fe0:	017c2823          	sw	s7,16(s8)
    4fe4:	014c2a23          	sw	s4,20(s8)
    4fe8:	032c1623          	sh	s2,44(s8)
    4fec:	020c07a3          	sb	zero,47(s8)
    4ff0:	00850bb7          	lui	s7,0x850
    4ff4:	030c0c13          	addi	s8,s8,48
    4ff8:	f8078ce3          	beqz	a5,4f90 <game_run+0x178>
    4ffc:	0ff0000f          	fence
    5000:	0000500f          	.word	0x0000500f
    5004:	0ff0000f          	fence
    5008:	003c2637          	lui	a2,0x3c2
    500c:	002005b7          	lui	a1,0x200
    5010:	f8100537          	lui	a0,0xf8100
    5014:	85cfc0ef          	jal	ra,1070 <engine_set_window>
    5018:	02050463          	beqz	a0,5040 <game_run+0x228>
    501c:	00500513          	li	a0,5
    5020:	e51ff06f          	j	4e70 <game_run+0x58>
    5024:	ffff87b7          	lui	a5,0xffff8
    5028:	00378793          	addi	a5,a5,3 # ffff8003 <__freertos_irq_stack_top+0xfffd8a63>
    502c:	04fb9723          	sh	a5,78(s7) # 85004e <__freertos_irq_stack_top+0x830aae>
    5030:	06fb9723          	sh	a5,110(s7)
    5034:	08fb9723          	sh	a5,142(s7)
    5038:	0afb9723          	sh	a5,174(s7)
    503c:	f85ff06f          	j	4fc0 <game_run+0x1a8>
    5040:	f8100537          	lui	a0,0xf8100
    5044:	8acfc0ef          	jal	ra,10f0 <engine_begin_frame>
    5048:	fc051ae3          	bnez	a0,501c <game_run+0x204>
    504c:	08410813          	addi	a6,sp,132
    5050:	00090793          	mv	a5,s2
    5054:	a0040713          	addi	a4,s0,-1536
    5058:	2d000693          	li	a3,720
    505c:	50000613          	li	a2,1280
    5060:	002005b7          	lui	a1,0x200
    5064:	f8100537          	lui	a0,0xf8100
    5068:	ac4fc0ef          	jal	ra,132c <engine_fill_submit>
    506c:	fa0518e3          	bnez	a0,501c <game_run+0x204>
    5070:	08412403          	lw	s0,132(sp)
    5074:	0d010613          	addi	a2,sp,208
    5078:	00040593          	mv	a1,s0
    507c:	f8100537          	lui	a0,0xf8100
    5080:	b10fc0ef          	jal	ra,1390 <engine_poll>
    5084:	00054863          	bltz	a0,5094 <game_run+0x27c>
    5088:	fe0506e3          	beqz	a0,5074 <game_run+0x25c>
    508c:	0d012783          	lw	a5,208(sp)
    5090:	00078663          	beqz	a5,509c <game_run+0x284>
    5094:	00100513          	li	a0,1
    5098:	dd9ff06f          	j	4e70 <game_run+0x58>
    509c:	000016b7          	lui	a3,0x1
    50a0:	00000713          	li	a4,0
    50a4:	a0068693          	addi	a3,a3,-1536 # a00 <CUSTOM2+0x9a5>
    50a8:	00400637          	lui	a2,0x400
    50ac:	002005b7          	lui	a1,0x200
    50b0:	f8101537          	lui	a0,0xf8101
    50b4:	b24fc0ef          	jal	ra,13d8 <display_configure>
    50b8:	f8101437          	lui	s0,0xf8101
    50bc:	00050663          	beqz	a0,50c8 <game_run+0x2b0>
    50c0:	00600513          	li	a0,6
    50c4:	dadff06f          	j	4e70 <game_run+0x58>
    50c8:	f8101537          	lui	a0,0xf8101
    50cc:	c00fc0ef          	jal	ra,14cc <display_config_poll>
    50d0:	00055663          	bgez	a0,50dc <game_run+0x2c4>
    50d4:	00700513          	li	a0,7
    50d8:	d99ff06f          	j	4e70 <game_run+0x58>
    50dc:	fe0506e3          	beqz	a0,50c8 <game_run+0x2b0>
    50e0:	00890637          	lui	a2,0x890
    50e4:	008005b7          	lui	a1,0x800
    50e8:	f8100537          	lui	a0,0xf8100
    50ec:	fc5fb0ef          	jal	ra,10b0 <engine_set_source_window>
    50f0:	00050663          	beqz	a0,50fc <game_run+0x2e4>
    50f4:	00800513          	li	a0,8
    50f8:	d79ff06f          	j	4e70 <game_run+0x58>
    50fc:	00100693          	li	a3,1
    5100:	00100613          	li	a2,1
    5104:	00100593          	li	a1,1
    5108:	f8100537          	lui	a0,0xf8100
    510c:	80cfc0ef          	jal	ra,1118 <engine_cache_configure>
    5110:	fe0512e3          	bnez	a0,50f4 <game_run+0x2dc>
    5114:	04000693          	li	a3,64
    5118:	00804637          	lui	a2,0x804
    511c:	008005b7          	lui	a1,0x800
    5120:	f8100537          	lui	a0,0xf8100
    5124:	850fc0ef          	jal	ra,1174 <engine_cache_policy>
    5128:	fc0516e3          	bnez	a0,50f4 <game_run+0x2dc>
    512c:	10000713          	li	a4,256
    5130:	00200693          	li	a3,2
    5134:	00400613          	li	a2,4
    5138:	00300593          	li	a1,3
    513c:	f8102537          	lui	a0,0xf8102
    5140:	e19fc0ef          	jal	ra,1f58 <platform_schedule>
    5144:	fa0518e3          	bnez	a0,50f4 <game_run+0x2dc>
    5148:	f8102537          	lui	a0,0xf8102
    514c:	dfdfc0ef          	jal	ra,1f48 <platform_perf_clear>
    5150:	f8b0c937          	lui	s2,0xf8b0c
    5154:	ff892583          	lw	a1,-8(s2) # f8b0bff8 <__freertos_irq_stack_top+0xf8aeca58>
    5158:	03012603          	lw	a2,48(sp)
    515c:	0a010513          	addi	a0,sp,160
    5160:	e25fd0ef          	jal	ra,2f84 <game_timer_init>
    5164:	03012603          	lw	a2,48(sp)
    5168:	ff892583          	lw	a1,-8(s2)
    516c:	0b810513          	addi	a0,sp,184
    5170:	e15fd0ef          	jal	ra,2f84 <game_timer_init>
    5174:	f81007b7          	lui	a5,0xf8100
    5178:	0cf12823          	sw	a5,208(sp)
    517c:	f81027b7          	lui	a5,0xf8102
    5180:	0cf12c23          	sw	a5,216(sp)
    5184:	03012783          	lw	a5,48(sp)
    5188:	0e012023          	sw	zero,224(sp)
    518c:	0e012223          	sw	zero,228(sp)
    5190:	0cf12e23          	sw	a5,220(sp)
    5194:	000e17b7          	lui	a5,0xe1
    5198:	0e012423          	sw	zero,232(sp)
    519c:	0e012623          	sw	zero,236(sp)
    51a0:	0e012823          	sw	zero,240(sp)
    51a4:	0e012a23          	sw	zero,244(sp)
    51a8:	0ef12c23          	sw	a5,248(sp)
    51ac:	0e012e23          	sw	zero,252(sp)
    51b0:	ff892783          	lw	a5,-8(s2)
    51b4:	46525737          	lui	a4,0x46525
    51b8:	0c812a23          	sw	s0,212(sp)
    51bc:	04f12223          	sw	a5,68(sp)
    51c0:	d3670713          	addi	a4,a4,-714 # 46524d36 <__freertos_irq_stack_top+0x46505796>
    51c4:	00a007b7          	lui	a5,0xa00
    51c8:	00e7a023          	sw	a4,0(a5) # a00000 <__freertos_irq_stack_top+0x9e0a60>
    51cc:	0f000713          	li	a4,240
    51d0:	00e7a223          	sw	a4,4(a5)
    51d4:	00001737          	lui	a4,0x1
    51d8:	80070713          	addi	a4,a4,-2048 # 800 <CUSTOM2+0x7a5>
    51dc:	00e7a423          	sw	a4,8(a5)
    51e0:	03012703          	lw	a4,48(sp)
    51e4:	0007a623          	sw	zero,12(a5)
    51e8:	00b00637          	lui	a2,0xb00
    51ec:	00e7a823          	sw	a4,16(a5)
    51f0:	50000713          	li	a4,1280
    51f4:	00e7aa23          	sw	a4,20(a5)
    51f8:	2d000713          	li	a4,720
    51fc:	00e7ac23          	sw	a4,24(a5)
    5200:	06842703          	lw	a4,104(s0) # f8101068 <__freertos_irq_stack_top+0xf80e1ac8>
    5204:	000046b7          	lui	a3,0x4
    5208:	00e7ae23          	sw	a4,28(a5)
    520c:	494e5737          	lui	a4,0x494e5
    5210:	00c007b7          	lui	a5,0xc00
    5214:	03570713          	addi	a4,a4,53 # 494e5035 <__freertos_irq_stack_top+0x494c5a95>
    5218:	00e7a023          	sw	a4,0(a5) # c00000 <__freertos_irq_stack_top+0xbe0a60>
    521c:	01353737          	lui	a4,0x1353
    5220:	83970713          	addi	a4,a4,-1991 # 1352839 <__freertos_irq_stack_top+0x1333299>
    5224:	00e7a223          	sw	a4,4(a5)
    5228:	00010737          	lui	a4,0x10
    522c:	00e7a423          	sw	a4,8(a5)
    5230:	0007a623          	sw	zero,12(a5)
    5234:	0007a823          	sw	zero,16(a5)
    5238:	03c00713          	li	a4,60
    523c:	00e7aa23          	sw	a4,20(a5)
    5240:	000077b7          	lui	a5,0x7
    5244:	fa878793          	addi	a5,a5,-88 # 6fa8 <hud>
    5248:	20000713          	li	a4,512
    524c:	00e7a623          	sw	a4,12(a5)
    5250:	00000793          	li	a5,0
    5254:	00279713          	slli	a4,a5,0x2
    5258:	00c70733          	add	a4,a4,a2
    525c:	00f72023          	sw	a5,0(a4) # 10000 <game+0x3aa8>
    5260:	00178793          	addi	a5,a5,1
    5264:	fed798e3          	bne	a5,a3,5254 <game_run+0x43c>
    5268:	06012823          	sw	zero,112(sp)
    526c:	000c8663          	beqz	s9,5278 <game_run+0x460>
    5270:	00300793          	li	a5,3
    5274:	06f12823          	sw	a5,112(sp)
    5278:	03012703          	lw	a4,48(sp)
    527c:	03c00793          	li	a5,60
    5280:	0001ea37          	lui	s4,0x1e
    5284:	02f757b3          	divu	a5,a4,a5
    5288:	02012c23          	sw	zero,56(sp)
    528c:	04012a23          	sw	zero,84(sp)
    5290:	04012823          	sw	zero,80(sp)
    5294:	04012623          	sw	zero,76(sp)
    5298:	04012023          	sw	zero,64(sp)
    529c:	02012623          	sw	zero,44(sp)
    52a0:	00000993          	li	s3,0
    52a4:	00000d13          	li	s10,0
    52a8:	00000913          	li	s2,0
    52ac:	00000d93          	li	s11,0
    52b0:	558a0a13          	addi	s4,s4,1368 # 1e558 <game+0x12000>
    52b4:	04f12423          	sw	a5,72(sp)
    52b8:	00179793          	slli	a5,a5,0x1
    52bc:	04f12c23          	sw	a5,88(sp)
    52c0:	fff00793          	li	a5,-1
    52c4:	02f12e23          	sw	a5,60(sp)
    52c8:	00200793          	li	a5,2
    52cc:	04f12e23          	sw	a5,92(sp)
    52d0:	06f12423          	sw	a5,104(sp)
    52d4:	fff00793          	li	a5,-1
    52d8:	06f12223          	sw	a5,100(sp)
    52dc:	06f12023          	sw	a5,96(sp)
    52e0:	0000c7b7          	lui	a5,0xc
    52e4:	54878793          	addi	a5,a5,1352 # c548 <slots>
    52e8:	06f12c23          	sw	a5,120(sp)
    52ec:	0d010513          	addi	a0,sp,208
    52f0:	f70ff0ef          	jal	ra,4a60 <service_frame>
    52f4:	f8b0c7b7          	lui	a5,0xf8b0c
    52f8:	08810593          	addi	a1,sp,136
    52fc:	f8102537          	lui	a0,0xf8102
    5300:	ff87a403          	lw	s0,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8aeca58>
    5304:	bcdfc0ef          	jal	ra,1ed0 <platform_input>
    5308:	02c12703          	lw	a4,44(sp)
    530c:	08c12783          	lw	a5,140(sp)
    5310:	00000613          	li	a2,0
    5314:	00040593          	mv	a1,s0
    5318:	00f767b3          	or	a5,a4,a5
    531c:	02f12623          	sw	a5,44(sp)
    5320:	04012703          	lw	a4,64(sp)
    5324:	09012783          	lw	a5,144(sp)
    5328:	0a010513          	addi	a0,sp,160
    532c:	08812a83          	lw	s5,136(sp)
    5330:	00f767b3          	or	a5,a4,a5
    5334:	04f12023          	sw	a5,64(sp)
    5338:	c6dfd0ef          	jal	ra,2fa4 <game_timer_due>
    533c:	00100793          	li	a5,1
    5340:	00a90933          	add	s2,s2,a0
    5344:	04f49663          	bne	s1,a5,5390 <game_run+0x578>
    5348:	00000613          	li	a2,0
    534c:	00040593          	mv	a1,s0
    5350:	0b810513          	addi	a0,sp,184
    5354:	c51fd0ef          	jal	ra,2fa4 <game_timer_due>
    5358:	02051863          	bnez	a0,5388 <game_run+0x570>
    535c:	0f24e863          	bltu	s1,s2,544c <game_run+0x634>
    5360:	040b2703          	lw	a4,64(s6)
    5364:	000107b7          	lui	a5,0x10
    5368:	02f77863          	bgeu	a4,a5,5398 <game_run+0x580>
    536c:	02c12783          	lw	a5,44(sp)
    5370:	1807f793          	andi	a5,a5,384
    5374:	02079263          	bnez	a5,5398 <game_run+0x580>
    5378:	01203933          	snez	s2,s2
    537c:	0200006f          	j	539c <game_run+0x584>
    5380:	00000d13          	li	s10,0
    5384:	f69ff06f          	j	52ec <game_run+0x4d4>
    5388:	00100d93          	li	s11,1
    538c:	fd1ff06f          	j	535c <game_run+0x544>
    5390:	00200793          	li	a5,2
    5394:	04f48c63          	beq	s1,a5,53ec <game_run+0x5d4>
    5398:	0a091a63          	bnez	s2,544c <game_run+0x634>
    539c:	00000c13          	li	s8,0
    53a0:	0d010513          	addi	a0,sp,208
    53a4:	ebcff0ef          	jal	ra,4a60 <service_frame>
    53a8:	240c8463          	beqz	s9,55f0 <game_run+0x7d8>
    53ac:	008b2403          	lw	s0,8(s6)
    53b0:	06012783          	lw	a5,96(sp)
    53b4:	40f40433          	sub	s0,s0,a5
    53b8:	00100793          	li	a5,1
    53bc:	00803433          	snez	s0,s0
    53c0:	58f49863          	bne	s1,a5,5950 <game_run+0xb38>
    53c4:	580d8263          	beqz	s11,5948 <game_run+0xb30>
    53c8:	98c18793          	addi	a5,gp,-1652 # 710c <history>
    53cc:	0087a703          	lw	a4,8(a5) # 10008 <game+0x3ab0>
    53d0:	00200793          	li	a5,2
    53d4:	2af71863          	bne	a4,a5,5684 <game_run+0x86c>
    53d8:	040b2703          	lw	a4,64(s6)
    53dc:	000107b7          	lui	a5,0x10
    53e0:	2af77263          	bgeu	a4,a5,5684 <game_run+0x86c>
    53e4:	00040d93          	mv	s11,s0
    53e8:	2200006f          	j	5608 <game_run+0x7f0>
    53ec:	fa0c96e3          	bnez	s9,5398 <game_run+0x580>
    53f0:	0e412783          	lw	a5,228(sp)
    53f4:	fa0792e3          	bnez	a5,5398 <game_run+0x580>
    53f8:	fa0d10e3          	bnez	s10,5398 <game_run+0x580>
    53fc:	00000c13          	li	s8,0
    5400:	fa0900e3          	beqz	s2,53a0 <game_run+0x588>
    5404:	9941a783          	lw	a5,-1644(gp) # 7114 <history+0x8>
    5408:	04979263          	bne	a5,s1,544c <game_run+0x634>
    540c:	040a2703          	lw	a4,64(s4)
    5410:	000107b7          	lui	a5,0x10
    5414:	02f77c63          	bgeu	a4,a5,544c <game_run+0x634>
    5418:	008a2783          	lw	a5,8(s4)
    541c:	03c12703          	lw	a4,60(sp)
    5420:	02e78663          	beq	a5,a4,544c <game_run+0x634>
    5424:	04412783          	lw	a5,68(sp)
    5428:	40f40433          	sub	s0,s0,a5
    542c:	05812783          	lw	a5,88(sp)
    5430:	0087ee63          	bltu	a5,s0,544c <game_run+0x634>
    5434:	04812603          	lw	a2,72(sp)
    5438:	0f812583          	lw	a1,248(sp)
    543c:	97818513          	addi	a0,gp,-1672 # 70f8 <budget>
    5440:	d19fc0ef          	jal	ra,2158 <frame_budget_fits>
    5444:	00100c13          	li	s8,1
    5448:	f4051ce3          	bnez	a0,53a0 <game_run+0x588>
    544c:	00010bb7          	lui	s7,0x10
    5450:	00c00437          	lui	s0,0xc00
    5454:	00100c13          	li	s8,1
    5458:	16c0006f          	j	55c4 <game_run+0x7ac>
    545c:	0d010513          	addi	a0,sp,208
    5460:	e00ff0ef          	jal	ra,4a60 <service_frame>
    5464:	000a8593          	mv	a1,s5
    5468:	020c8663          	beqz	s9,5494 <game_run+0x67c>
    546c:	008b2503          	lw	a0,8(s6)
    5470:	9d4fe0ef          	jal	ra,3644 <game_demo_input>
    5474:	010b2783          	lw	a5,16(s6)
    5478:	00050593          	mv	a1,a0
    547c:	fff7c713          	not	a4,a5
    5480:	00a77733          	and	a4,a4,a0
    5484:	02e12623          	sw	a4,44(sp)
    5488:	fff54713          	not	a4,a0
    548c:	00f777b3          	and	a5,a4,a5
    5490:	04f12023          	sw	a5,64(sp)
    5494:	03812783          	lw	a5,56(sp)
    5498:	1577f863          	bgeu	a5,s7,55e8 <game_run+0x7d0>
    549c:	03812683          	lw	a3,56(sp)
    54a0:	00478793          	addi	a5,a5,4 # 10004 <game+0x3aac>
    54a4:	00479713          	slli	a4,a5,0x4
    54a8:	00479793          	slli	a5,a5,0x4
    54ac:	00e40733          	add	a4,s0,a4
    54b0:	00478793          	addi	a5,a5,4
    54b4:	00d72023          	sw	a3,0(a4)
    54b8:	00f40733          	add	a4,s0,a5
    54bc:	02c12683          	lw	a3,44(sp)
    54c0:	00b72023          	sw	a1,0(a4)
    54c4:	00478713          	addi	a4,a5,4
    54c8:	00e40733          	add	a4,s0,a4
    54cc:	00d72023          	sw	a3,0(a4)
    54d0:	04012703          	lw	a4,64(sp)
    54d4:	00878793          	addi	a5,a5,8
    54d8:	00f407b3          	add	a5,s0,a5
    54dc:	00e7a023          	sw	a4,0(a5)
    54e0:	0330000f          	fence	rw,rw
    54e4:	03812783          	lw	a5,56(sp)
    54e8:	00178793          	addi	a5,a5,1
    54ec:	02f12c23          	sw	a5,56(sp)
    54f0:	00f42623          	sw	a5,12(s0) # c0000c <__freertos_irq_stack_top+0xbe0a6c>
    54f4:	042b4783          	lbu	a5,66(s6)
    54f8:	02c12603          	lw	a2,44(sp)
    54fc:	09410713          	addi	a4,sp,148
    5500:	02f12023          	sw	a5,32(sp)
    5504:	000047b7          	lui	a5,0x4
    5508:	73078693          	addi	a3,a5,1840 # 4730 <now>
    550c:	0000c7b7          	lui	a5,0xc
    5510:	55878513          	addi	a0,a5,1368 # c558 <game>
    5514:	aa8fd0ef          	jal	ra,27bc <game_step_events>
    5518:	04c12703          	lw	a4,76(sp)
    551c:	09412783          	lw	a5,148(sp)
    5520:	00f707b3          	add	a5,a4,a5
    5524:	04f12623          	sw	a5,76(sp)
    5528:	05012703          	lw	a4,80(sp)
    552c:	09812783          	lw	a5,152(sp)
    5530:	00f707b3          	add	a5,a4,a5
    5534:	04f12823          	sw	a5,80(sp)
    5538:	05412703          	lw	a4,84(sp)
    553c:	09c12783          	lw	a5,156(sp)
    5540:	00f707b3          	add	a5,a4,a5
    5544:	04f12a23          	sw	a5,84(sp)
    5548:	000c9e63          	bnez	s9,5564 <game_run+0x74c>
    554c:	00200793          	li	a5,2
    5550:	00f49a63          	bne	s1,a5,5564 <game_run+0x74c>
    5554:	0000c7b7          	lui	a5,0xc
    5558:	55878593          	addi	a1,a5,1368 # c558 <game>
    555c:	98c18513          	addi	a0,gp,-1652 # 710c <history>
    5560:	bf9fe0ef          	jal	ra,4158 <game_visual_capture>
    5564:	f8b0c7b7          	lui	a5,0xf8b0c
    5568:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8aeca58>
    556c:	02012703          	lw	a4,32(sp)
    5570:	04f12223          	sw	a5,68(sp)
    5574:	042a4783          	lbu	a5,66(s4)
    5578:	00e79a63          	bne	a5,a4,558c <game_run+0x774>
    557c:	02c12783          	lw	a5,44(sp)
    5580:	fff90913          	addi	s2,s2,-1
    5584:	1007f793          	andi	a5,a5,256
    5588:	02078a63          	beqz	a5,55bc <game_run+0x7a4>
    558c:	04412583          	lw	a1,68(sp)
    5590:	00100613          	li	a2,1
    5594:	0a010513          	addi	a0,sp,160
    5598:	a0dfd0ef          	jal	ra,2fa4 <game_timer_due>
    559c:	04412583          	lw	a1,68(sp)
    55a0:	00100613          	li	a2,1
    55a4:	0b810513          	addi	a0,sp,184
    55a8:	9fdfd0ef          	jal	ra,2fa4 <game_timer_due>
    55ac:	98c18793          	addi	a5,gp,-1652 # 710c <history>
    55b0:	0007a423          	sw	zero,8(a5)
    55b4:	00000913          	li	s2,0
    55b8:	00000d93          	li	s11,0
    55bc:	04012023          	sw	zero,64(sp)
    55c0:	02012623          	sw	zero,44(sp)
    55c4:	e8091ce3          	bnez	s2,545c <game_run+0x644>
    55c8:	dc0c9ae3          	bnez	s9,539c <game_run+0x584>
    55cc:	00100793          	li	a5,1
    55d0:	dcf496e3          	bne	s1,a5,539c <game_run+0x584>
    55d4:	0000c7b7          	lui	a5,0xc
    55d8:	55878593          	addi	a1,a5,1368 # c558 <game>
    55dc:	98c18513          	addi	a0,gp,-1652 # 710c <history>
    55e0:	b79fe0ef          	jal	ra,4158 <game_visual_capture>
    55e4:	db9ff06f          	j	539c <game_run+0x584>
    55e8:	01842823          	sw	s8,16(s0)
    55ec:	f09ff06f          	j	54f4 <game_run+0x6dc>
    55f0:	00cb2783          	lw	a5,12(s6)
    55f4:	06412703          	lw	a4,100(sp)
    55f8:	04e78863          	beq	a5,a4,5648 <game_run+0x830>
    55fc:	00100793          	li	a5,1
    5600:	06f49663          	bne	s1,a5,566c <game_run+0x854>
    5604:	040d8e63          	beqz	s11,5660 <game_run+0x848>
    5608:	360d0c63          	beqz	s10,5980 <game_run+0xb68>
    560c:	0e412a83          	lw	s5,228(sp)
    5610:	5e0a9a63          	bnez	s5,5c04 <game_run+0xdec>
    5614:	03000413          	li	s0,48
    5618:	02898433          	mul	s0,s3,s0
    561c:	07412783          	lw	a5,116(sp)
    5620:	f81005b7          	lui	a1,0xf8100
    5624:	f8101537          	lui	a0,0xf8101
    5628:	00100c13          	li	s8,1
    562c:	00878433          	add	s0,a5,s0
    5630:	00040613          	mv	a2,s0
    5634:	f15fb0ef          	jal	ra,1548 <display_acquire_back>
    5638:	00150793          	addi	a5,a0,1 # f8101001 <__freertos_irq_stack_top+0xf80e1a61>
    563c:	5cfc7263          	bgeu	s8,a5,5c00 <game_run+0xde8>
    5640:	00f00513          	li	a0,15
    5644:	82dff06f          	j	4e70 <game_run+0x58>
    5648:	042b4783          	lbu	a5,66(s6)
    564c:	06812703          	lw	a4,104(sp)
    5650:	02e78463          	beq	a5,a4,5678 <game_run+0x860>
    5654:	00100793          	li	a5,1
    5658:	00f49a63          	bne	s1,a5,566c <game_run+0x854>
    565c:	fa0d96e3          	bnez	s11,5608 <game_run+0x7f0>
    5660:	300d0863          	beqz	s10,5970 <game_run+0xb58>
    5664:	00000d13          	li	s10,0
    5668:	fa5ff06f          	j	560c <game_run+0x7f4>
    566c:	300d0663          	beqz	s10,5978 <game_run+0xb60>
    5670:	000d8d13          	mv	s10,s11
    5674:	f99ff06f          	j	560c <game_run+0x7f4>
    5678:	043b4403          	lbu	s0,67(s6)
    567c:	05c12783          	lw	a5,92(sp)
    5680:	d35ff06f          	j	53b4 <game_run+0x59c>
    5684:	f80d14e3          	bnez	s10,560c <game_run+0x7f4>
    5688:	2c040e63          	beqz	s0,5964 <game_run+0xb4c>
    568c:	0e412783          	lw	a5,228(sp)
    5690:	2e078c63          	beqz	a5,5988 <game_run+0xb70>
    5694:	0e012983          	lw	s3,224(sp)
    5698:	0019c993          	xori	s3,s3,1
    569c:	0f000793          	li	a5,240
    56a0:	02f987b3          	mul	a5,s3,a5
    56a4:	0000c737          	lui	a4,0xc
    56a8:	30870693          	addi	a3,a4,776 # c308 <records>
    56ac:	30870b93          	addi	s7,a4,776
    56b0:	00d787b3          	add	a5,a5,a3
    56b4:	0f078693          	addi	a3,a5,240
    56b8:	0007a023          	sw	zero,0(a5)
    56bc:	00478793          	addi	a5,a5,4
    56c0:	fef69ce3          	bne	a3,a5,56b8 <game_run+0x8a0>
    56c4:	03000793          	li	a5,48
    56c8:	02f987b3          	mul	a5,s3,a5
    56cc:	07412703          	lw	a4,116(sp)
    56d0:	00f707b3          	add	a5,a4,a5
    56d4:	0107a703          	lw	a4,16(a5)
    56d8:	0187a783          	lw	a5,24(a5)
    56dc:	02e12a23          	sw	a4,52(sp)
    56e0:	02f12023          	sw	a5,32(sp)
    56e4:	f8b0c7b7          	lui	a5,0xf8b0c
    56e8:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8aeca58>
    56ec:	06f12623          	sw	a5,108(sp)
    56f0:	2a0c8263          	beqz	s9,5994 <game_run+0xb7c>
    56f4:	008a2603          	lw	a2,8(s4)
    56f8:	00300593          	li	a1,3
    56fc:	00000793          	li	a5,0
    5700:	02b605b3          	mul	a1,a2,a1
    5704:	02500e93          	li	t4,37
    5708:	00161613          	slli	a2,a2,0x1
    570c:	3b000e13          	li	t3,944
    5710:	03d00313          	li	t1,61
    5714:	2c000893          	li	a7,704
    5718:	08000813          	li	a6,128
    571c:	20000513          	li	a0,512
    5720:	02012683          	lw	a3,32(sp)
    5724:	00479713          	slli	a4,a5,0x4
    5728:	00e68733          	add	a4,a3,a4
    572c:	03d786b3          	mul	a3,a5,t4
    5730:	00f72423          	sw	a5,8(a4)
    5734:	00f72623          	sw	a5,12(a4)
    5738:	01071323          	sh	a6,6(a4)
    573c:	00b686b3          	add	a3,a3,a1
    5740:	03c6f6b3          	remu	a3,a3,t3
    5744:	00d71023          	sh	a3,0(a4)
    5748:	026786b3          	mul	a3,a5,t1
    574c:	00c686b3          	add	a3,a3,a2
    5750:	0316f6b3          	remu	a3,a3,a7
    5754:	00d71123          	sh	a3,2(a4)
    5758:	0037f693          	andi	a3,a5,3
    575c:	00268693          	addi	a3,a3,2 # 4002 <game_export+0x3da>
    5760:	00d71223          	sh	a3,4(a4)
    5764:	00178793          	addi	a5,a5,1
    5768:	faa79ce3          	bne	a5,a0,5720 <game_run+0x908>
    576c:	02012683          	lw	a3,32(sp)
    5770:	00002737          	lui	a4,0x2
    5774:	20000d93          	li	s11,512
    5778:	00e68733          	add	a4,a3,a4
    577c:	014006b7          	lui	a3,0x1400
    5780:	3e868693          	addi	a3,a3,1000 # 14003e8 <__freertos_irq_stack_top+0x13e0e48>
    5784:	00d72023          	sw	a3,0(a4) # 2000 <frame_budget_predict+0x4c>
    5788:	00ff06b7          	lui	a3,0xff0
    578c:	01968693          	addi	a3,a3,25 # ff0019 <__freertos_irq_stack_top+0xfd0a79>
    5790:	00d72223          	sw	a3,4(a4)
    5794:	ff0006b7          	lui	a3,0xff000
    5798:	06168693          	addi	a3,a3,97 # ff000061 <__freertos_irq_stack_top+0xfefe0ac1>
    579c:	00f72423          	sw	a5,8(a4)
    57a0:	00d72623          	sw	a3,12(a4)
    57a4:	20100613          	li	a2,513
    57a8:	0f000a93          	li	s5,240
    57ac:	03598ab3          	mul	s5,s3,s5
    57b0:	00007537          	lui	a0,0x7
    57b4:	fa850713          	addi	a4,a0,-88 # 6fa8 <hud>
    57b8:	00f72623          	sw	a5,12(a4)
    57bc:	02012583          	lw	a1,32(sp)
    57c0:	000016b7          	lui	a3,0x1
    57c4:	00100713          	li	a4,1
    57c8:	87268693          	addi	a3,a3,-1934 # 872 <CUSTOM2+0x817>
    57cc:	fa850513          	addi	a0,a0,-88
    57d0:	015b8ab3          	add	s5,s7,s5
    57d4:	0efaa423          	sw	a5,232(s5) # 90e8 <__global_pointer$+0x1968>
    57d8:	044a5783          	lhu	a5,68(s4)
    57dc:	0efaa623          	sw	a5,236(s5)
    57e0:	ca1fd0ef          	jal	ra,3480 <game_hud_export>
    57e4:	02a12223          	sw	a0,36(sp)
    57e8:	1e054063          	bltz	a0,59c8 <game_run+0xbb0>
    57ec:	07012783          	lw	a5,112(sp)
    57f0:	04412703          	lw	a4,68(sp)
    57f4:	00faa423          	sw	a5,8(s5)
    57f8:	06c12783          	lw	a5,108(sp)
    57fc:	40e78d33          	sub	s10,a5,a4
    5800:	98c18793          	addi	a5,gp,-1652 # 710c <history>
    5804:	0087a703          	lw	a4,8(a5)
    5808:	00200793          	li	a5,2
    580c:	22f71a63          	bne	a4,a5,5a40 <game_run+0xc28>
    5810:	00100793          	li	a5,1
    5814:	1af48e63          	beq	s1,a5,59d0 <game_run+0xbb8>
    5818:	00050613          	mv	a2,a0
    581c:	02012583          	lw	a1,32(sp)
    5820:	03412503          	lw	a0,52(sp)
    5824:	f19fe0ef          	jal	ra,473c <work_size>
    5828:	00050a93          	mv	s5,a0
    582c:	00200793          	li	a5,2
    5830:	22f49863          	bne	s1,a5,5a60 <game_run+0xc48>
    5834:	22090663          	beqz	s2,5a60 <game_run+0xc48>
    5838:	05812783          	lw	a5,88(sp)
    583c:	23a7e263          	bltu	a5,s10,5a60 <game_run+0xc48>
    5840:	008a2783          	lw	a5,8(s4)
    5844:	03c12703          	lw	a4,60(sp)
    5848:	20e78c63          	beq	a5,a4,5a60 <game_run+0xc48>
    584c:	04812603          	lw	a2,72(sp)
    5850:	000a8593          	mv	a1,s5
    5854:	97818513          	addi	a0,gp,-1672 # 70f8 <budget>
    5858:	901fc0ef          	jal	ra,2158 <frame_budget_fits>
    585c:	02812783          	lw	a5,40(sp)
    5860:	00a03533          	snez	a0,a0
    5864:	00000713          	li	a4,0
    5868:	000c0663          	beqz	s8,5874 <game_run+0xa5c>
    586c:	008a2683          	lw	a3,8(s4)
    5870:	02d12e23          	sw	a3,60(sp)
    5874:	000c9e63          	bnez	s9,5890 <game_run+0xa78>
    5878:	98c18693          	addi	a3,gp,-1652 # 710c <history>
    587c:	0086a603          	lw	a2,8(a3)
    5880:	00200693          	li	a3,2
    5884:	00d61663          	bne	a2,a3,5890 <game_run+0xa78>
    5888:	1e071263          	bnez	a4,5a6c <game_run+0xc54>
    588c:	1e051263          	bnez	a0,5a70 <game_run+0xc58>
    5890:	00041c63          	bnez	s0,58a8 <game_run+0xa90>
    5894:	0f000793          	li	a5,240
    5898:	02f987b3          	mul	a5,s3,a5
    589c:	00fb87b3          	add	a5,s7,a5
    58a0:	0087ad83          	lw	s11,8(a5)
    58a4:	ac0d8ee3          	beqz	s11,5380 <game_run+0x568>
    58a8:	03000793          	li	a5,48
    58ac:	02f987b3          	mul	a5,s3,a5
    58b0:	02412703          	lw	a4,36(sp)
    58b4:	0000c437          	lui	s0,0xc
    58b8:	4e840693          	addi	a3,s0,1256 # c4e8 <scenes>
    58bc:	02012603          	lw	a2,32(sp)
    58c0:	03412503          	lw	a0,52(sp)
    58c4:	39800893          	li	a7,920
    58c8:	00f68c33          	add	s8,a3,a5
    58cc:	02878793          	addi	a5,a5,40
    58d0:	00ec2e23          	sw	a4,28(s8)
    58d4:	00d787b3          	add	a5,a5,a3
    58d8:	00f12823          	sw	a5,16(sp)
    58dc:	000017b7          	lui	a5,0x1
    58e0:	47c78793          	addi	a5,a5,1148 # 147c <display_configure+0xa4>
    58e4:	00f12623          	sw	a5,12(sp)
    58e8:	0d010713          	addi	a4,sp,208
    58ec:	000077b7          	lui	a5,0x7
    58f0:	00e12c23          	sw	a4,24(sp)
    58f4:	11878793          	addi	a5,a5,280 # 7118 <scratch>
    58f8:	00005737          	lui	a4,0x5
    58fc:	00f12423          	sw	a5,8(sp)
    5900:	a6070713          	addi	a4,a4,-1440 # 4a60 <service_frame>
    5904:	000087b7          	lui	a5,0x8
    5908:	00e12a23          	sw	a4,20(sp)
    590c:	00f12223          	sw	a5,4(sp)
    5910:	024c2783          	lw	a5,36(s8)
    5914:	02412683          	lw	a3,36(sp)
    5918:	50000713          	li	a4,1280
    591c:	00f12023          	sw	a5,0(sp)
    5920:	020c2803          	lw	a6,32(s8)
    5924:	014c2583          	lw	a1,20(s8)
    5928:	2d000793          	li	a5,720
    592c:	904fc0ef          	jal	ra,1a30 <engine_build_tiles>
    5930:	00450d13          	addi	s10,a0,4
    5934:	ffbd7d13          	andi	s10,s10,-5
    5938:	4e840793          	addi	a5,s0,1256
    593c:	1e0d0e63          	beqz	s10,5b38 <game_run+0xd20>
    5940:	00e00513          	li	a0,14
    5944:	d2cff06f          	j	4e70 <game_run+0x58>
    5948:	d00d1ee3          	bnez	s10,5664 <game_run+0x84c>
    594c:	d3dff06f          	j	5688 <game_run+0x870>
    5950:	d20d10e3          	bnez	s10,5670 <game_run+0x858>
    5954:	d2041ce3          	bnez	s0,568c <game_run+0x874>
    5958:	00200793          	li	a5,2
    595c:	00f49463          	bne	s1,a5,5964 <game_run+0xb4c>
    5960:	d20916e3          	bnez	s2,568c <game_run+0x874>
    5964:	000d8d13          	mv	s10,s11
    5968:	00000a93          	li	s5,0
    596c:	29c0006f          	j	5c08 <game_run+0xdf0>
    5970:	00100413          	li	s0,1
    5974:	d19ff06f          	j	568c <game_run+0x874>
    5978:	02812403          	lw	s0,40(sp)
    597c:	d11ff06f          	j	568c <game_run+0x874>
    5980:	000d8413          	mv	s0,s11
    5984:	d09ff06f          	j	568c <game_run+0x874>
    5988:	0fc12983          	lw	s3,252(sp)
    598c:	0019f993          	andi	s3,s3,1
    5990:	d0dff06f          	j	569c <game_run+0x884>
    5994:	02012603          	lw	a2,32(sp)
    5998:	03412583          	lw	a1,52(sp)
    599c:	0000c7b7          	lui	a5,0xc
    59a0:	000016b7          	lui	a3,0x1
    59a4:	00100713          	li	a4,1
    59a8:	83068693          	addi	a3,a3,-2000 # 830 <CUSTOM2+0x7d5>
    59ac:	55878513          	addi	a0,a5,1368 # c558 <game>
    59b0:	a78fe0ef          	jal	ra,3c28 <game_export>
    59b4:	00050613          	mv	a2,a0
    59b8:	00054863          	bltz	a0,59c8 <game_run+0xbb0>
    59bc:	034a5783          	lhu	a5,52(s4)
    59c0:	fff50d93          	addi	s11,a0,-1
    59c4:	de5ff06f          	j	57a8 <game_run+0x990>
    59c8:	00d00513          	li	a0,13
    59cc:	ca4ff06f          	j	4e70 <game_run+0x58>
    59d0:	98c18793          	addi	a5,gp,-1652 # 710c <history>
    59d4:	98c18693          	addi	a3,gp,-1652 # 710c <history>
    59d8:	0047a783          	lw	a5,4(a5)
    59dc:	0006a683          	lw	a3,0(a3)
    59e0:	0047a783          	lw	a5,4(a5)
    59e4:	0046a683          	lw	a3,4(a3)
    59e8:	40d787b3          	sub	a5,a5,a3
    59ec:	02e78a63          	beq	a5,a4,5a20 <game_run+0xc08>
    59f0:	02412603          	lw	a2,36(sp)
    59f4:	02012583          	lw	a1,32(sp)
    59f8:	03412503          	lw	a0,52(sp)
    59fc:	d41fe0ef          	jal	ra,473c <work_size>
    5a00:	00050a93          	mv	s5,a0
    5a04:	00100793          	li	a5,1
    5a08:	04812703          	lw	a4,72(sp)
    5a0c:	02f70733          	mul	a4,a4,a5
    5a10:	01a73733          	sltu	a4,a4,s10
    5a14:	00174713          	xori	a4,a4,1
    5a18:	00000513          	li	a0,0
    5a1c:	e4dff06f          	j	5868 <game_run+0xa50>
    5a20:	02412603          	lw	a2,36(sp)
    5a24:	02012583          	lw	a1,32(sp)
    5a28:	03412503          	lw	a0,52(sp)
    5a2c:	06f12e23          	sw	a5,124(sp)
    5a30:	d0dfe0ef          	jal	ra,473c <work_size>
    5a34:	07c12783          	lw	a5,124(sp)
    5a38:	00050a93          	mv	s5,a0
    5a3c:	fcdff06f          	j	5a08 <game_run+0xbf0>
    5a40:	02412603          	lw	a2,36(sp)
    5a44:	02012583          	lw	a1,32(sp)
    5a48:	03412503          	lw	a0,52(sp)
    5a4c:	cf1fe0ef          	jal	ra,473c <work_size>
    5a50:	00100793          	li	a5,1
    5a54:	00050a93          	mv	s5,a0
    5a58:	dcf49ae3          	bne	s1,a5,582c <game_run+0xa14>
    5a5c:	fadff06f          	j	5a08 <game_run+0xbf0>
    5a60:	02812783          	lw	a5,40(sp)
    5a64:	00000713          	li	a4,0
    5a68:	fb1ff06f          	j	5a18 <game_run+0xc00>
    5a6c:	00050663          	beqz	a0,5a78 <game_run+0xc60>
    5a70:	008a2703          	lw	a4,8(s4)
    5a74:	02e12e23          	sw	a4,60(sp)
    5a78:	03012703          	lw	a4,48(sp)
    5a7c:	003c0537          	lui	a0,0x3c0
    5a80:	02ad35b3          	mulhu	a1,s10,a0
    5a84:	02f736b3          	mulhu	a3,a4,a5
    5a88:	02f70633          	mul	a2,a4,a5
    5a8c:	02ad0533          	mul	a0,s10,a0
    5a90:	70c000ef          	jal	ra,619c <__udivdi3>
    5a94:	00050813          	mv	a6,a0
    5a98:	00059663          	bnez	a1,5aa4 <game_run+0xc8c>
    5a9c:	000107b7          	lui	a5,0x10
    5aa0:	00a7f463          	bgeu	a5,a0,5aa8 <game_run+0xc90>
    5aa4:	00010837          	lui	a6,0x10
    5aa8:	02412703          	lw	a4,36(sp)
    5aac:	02012683          	lw	a3,32(sp)
    5ab0:	03412603          	lw	a2,52(sp)
    5ab4:	09410793          	addi	a5,sp,148
    5ab8:	0000c5b7          	lui	a1,0xc
    5abc:	00f12023          	sw	a5,0(sp)
    5ac0:	00100893          	li	a7,1
    5ac4:	00048793          	mv	a5,s1
    5ac8:	55858593          	addi	a1,a1,1368 # c558 <game>
    5acc:	98c18513          	addi	a0,gp,-1652 # 710c <history>
    5ad0:	f3cfe0ef          	jal	ra,420c <game_visual_apply>
    5ad4:	da051ee3          	bnez	a0,5890 <game_run+0xa78>
    5ad8:	09412703          	lw	a4,148(sp)
    5adc:	da070ae3          	beqz	a4,5890 <game_run+0xa78>
    5ae0:	0f000793          	li	a5,240
    5ae4:	02f987b3          	mul	a5,s3,a5
    5ae8:	00fb87b3          	add	a5,s7,a5
    5aec:	04e7a223          	sw	a4,68(a5) # 10044 <game+0x3aec>
    5af0:	09812703          	lw	a4,152(sp)
    5af4:	0097a423          	sw	s1,8(a5)
    5af8:	04e7a423          	sw	a4,72(a5)
    5afc:	00200793          	li	a5,2
    5b00:	00f49663          	bne	s1,a5,5b0c <game_run+0xcf4>
    5b04:	008a2783          	lw	a5,8(s4)
    5b08:	02f12e23          	sw	a5,60(sp)
    5b0c:	02012703          	lw	a4,32(sp)
    5b10:	02412603          	lw	a2,36(sp)
    5b14:	02012583          	lw	a1,32(sp)
    5b18:	03412503          	lw	a0,52(sp)
    5b1c:	004d9793          	slli	a5,s11,0x4
    5b20:	00f707b3          	add	a5,a4,a5
    5b24:	01648713          	addi	a4,s1,22
    5b28:	00e79223          	sh	a4,4(a5)
    5b2c:	c11fe0ef          	jal	ra,473c <work_size>
    5b30:	00050a93          	mv	s5,a0
    5b34:	d5dff06f          	j	5890 <game_run+0xa78>
    5b38:	00153513          	seqz	a0,a0
    5b3c:	02ac0723          	sb	a0,46(s8)
    5b40:	0a0c8c63          	beqz	s9,5bf8 <game_run+0xde0>
    5b44:	008a2683          	lw	a3,8(s4)
    5b48:	0f000713          	li	a4,240
    5b4c:	02e98733          	mul	a4,s3,a4
    5b50:	000a8593          	mv	a1,s5
    5b54:	97818513          	addi	a0,gp,-1672 # 70f8 <budget>
    5b58:	00eb8433          	add	s0,s7,a4
    5b5c:	02412703          	lw	a4,36(sp)
    5b60:	00d42223          	sw	a3,4(s0)
    5b64:	01542a23          	sw	s5,20(s0)
    5b68:	00e42623          	sw	a4,12(s0)
    5b6c:	03000713          	li	a4,48
    5b70:	02e98733          	mul	a4,s3,a4
    5b74:	00e787b3          	add	a5,a5,a4
    5b78:	0287a783          	lw	a5,40(a5)
    5b7c:	06c12703          	lw	a4,108(sp)
    5b80:	00f42823          	sw	a5,16(s0)
    5b84:	04c12783          	lw	a5,76(sp)
    5b88:	00f42c23          	sw	a5,24(s0)
    5b8c:	05012783          	lw	a5,80(sp)
    5b90:	00f42e23          	sw	a5,28(s0)
    5b94:	05412783          	lw	a5,84(sp)
    5b98:	02f42023          	sw	a5,32(s0)
    5b9c:	f8b0c7b7          	lui	a5,0xf8b0c
    5ba0:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8aeca58>
    5ba4:	40e787b3          	sub	a5,a5,a4
    5ba8:	02f42223          	sw	a5,36(s0)
    5bac:	04812783          	lw	a5,72(sp)
    5bb0:	02f42c23          	sw	a5,56(s0)
    5bb4:	c00fc0ef          	jal	ra,1fb4 <frame_budget_predict>
    5bb8:	008a2783          	lw	a5,8(s4)
    5bbc:	02a42a23          	sw	a0,52(s0)
    5bc0:	06f12023          	sw	a5,96(sp)
    5bc4:	00ca2783          	lw	a5,12(s4)
    5bc8:	06f12223          	sw	a5,100(sp)
    5bcc:	042a4783          	lbu	a5,66(s4)
    5bd0:	06f12423          	sw	a5,104(sp)
    5bd4:	043a4783          	lbu	a5,67(s4)
    5bd8:	04f12e23          	sw	a5,92(sp)
    5bdc:	0ff0000f          	fence
    5be0:	0000500f          	.word	0x0000500f
    5be4:	0ff0000f          	fence
    5be8:	04012a23          	sw	zero,84(sp)
    5bec:	04012823          	sw	zero,80(sp)
    5bf0:	04012623          	sw	zero,76(sp)
    5bf4:	a19ff06f          	j	560c <game_run+0x7f4>
    5bf8:	00ca2683          	lw	a3,12(s4)
    5bfc:	f4dff06f          	j	5b48 <game_run+0xd30>
    5c00:	00050a63          	beqz	a0,5c14 <game_run+0xdfc>
    5c04:	02812a83          	lw	s5,40(sp)
    5c08:	000d0d93          	mv	s11,s10
    5c0c:	000a8d13          	mv	s10,s5
    5c10:	edcff06f          	j	52ec <game_run+0x4d4>
    5c14:	8e818593          	addi	a1,gp,-1816 # 7068 <before>
    5c18:	f8102537          	lui	a0,0xf8102
    5c1c:	f8b0cbb7          	lui	s7,0xf8b0c
    5c20:	ff8bad83          	lw	s11,-8(s7) # f8b0bff8 <__freertos_irq_stack_top+0xf8aeca58>
    5c24:	ad4fc0ef          	jal	ra,1ef8 <platform_snapshot>
    5c28:	07812783          	lw	a5,120(sp)
    5c2c:	00399613          	slli	a2,s3,0x3
    5c30:	08410693          	addi	a3,sp,132
    5c34:	00c78633          	add	a2,a5,a2
    5c38:	00040593          	mv	a1,s0
    5c3c:	f8100537          	lui	a0,0xf8100
    5c40:	cbdfb0ef          	jal	ra,18fc <engine_frame_submit>
    5c44:	00050663          	beqz	a0,5c50 <game_run+0xe38>
    5c48:	01000513          	li	a0,16
    5c4c:	a24ff06f          	j	4e70 <game_run+0x58>
    5c50:	0f000693          	li	a3,240
    5c54:	02d986b3          	mul	a3,s3,a3
    5c58:	ff8ba703          	lw	a4,-8(s7)
    5c5c:	0000c7b7          	lui	a5,0xc
    5c60:	30878793          	addi	a5,a5,776 # c308 <records>
    5c64:	41b70733          	sub	a4,a4,s11
    5c68:	0f312023          	sw	s3,224(sp)
    5c6c:	0f812223          	sw	s8,228(sp)
    5c70:	0e012a23          	sw	zero,244(sp)
    5c74:	00d787b3          	add	a5,a5,a3
    5c78:	02e7a423          	sw	a4,40(a5)
    5c7c:	0fc12703          	lw	a4,252(sp)
    5c80:	00170713          	addi	a4,a4,1
    5c84:	0ee12e23          	sw	a4,252(sp)
    5c88:	00e7a023          	sw	a4,0(a5)
    5c8c:	ff8ba783          	lw	a5,-8(s7)
    5c90:	0ef12623          	sw	a5,236(sp)
    5c94:	f75ff06f          	j	5c08 <game_run+0xdf0>

00005c98 <__divdi3>:
    5c98:	00000813          	li	a6,0
    5c9c:	1205c863          	bltz	a1,5dcc <__divdi3+0x134>
    5ca0:	0006dc63          	bgez	a3,5cb8 <__divdi3+0x20>
    5ca4:	00c037b3          	snez	a5,a2
    5ca8:	40d006b3          	neg	a3,a3
    5cac:	fff84813          	not	a6,a6
    5cb0:	40f686b3          	sub	a3,a3,a5
    5cb4:	40c00633          	neg	a2,a2
    5cb8:	00060893          	mv	a7,a2
    5cbc:	00050713          	mv	a4,a0
    5cc0:	00058313          	mv	t1,a1
    5cc4:	0e069c63          	bnez	a3,5dbc <__divdi3+0x124>
    5cc8:	16c5f863          	bgeu	a1,a2,5e38 <__divdi3+0x1a0>
    5ccc:	000107b7          	lui	a5,0x10
    5cd0:	22f66863          	bltu	a2,a5,5f00 <__divdi3+0x268>
    5cd4:	010007b7          	lui	a5,0x1000
    5cd8:	00f637b3          	sltu	a5,a2,a5
    5cdc:	40f007b3          	neg	a5,a5
    5ce0:	ff87f793          	andi	a5,a5,-8
    5ce4:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe0a78>
    5ce8:	00f65e33          	srl	t3,a2,a5
    5cec:	00001697          	auipc	a3,0x1
    5cf0:	1a068693          	addi	a3,a3,416 # 6e8c <__clz_tab>
    5cf4:	01c686b3          	add	a3,a3,t3
    5cf8:	0006c683          	lbu	a3,0(a3)
    5cfc:	02000e13          	li	t3,32
    5d00:	00f687b3          	add	a5,a3,a5
    5d04:	40fe06b3          	sub	a3,t3,a5
    5d08:	00fe0c63          	beq	t3,a5,5d20 <__divdi3+0x88>
    5d0c:	00d59333          	sll	t1,a1,a3
    5d10:	00f557b3          	srl	a5,a0,a5
    5d14:	00d618b3          	sll	a7,a2,a3
    5d18:	0067e333          	or	t1,a5,t1
    5d1c:	00d51733          	sll	a4,a0,a3
    5d20:	0108d613          	srli	a2,a7,0x10
    5d24:	02c35533          	divu	a0,t1,a2
    5d28:	01089693          	slli	a3,a7,0x10
    5d2c:	0106d693          	srli	a3,a3,0x10
    5d30:	01075793          	srli	a5,a4,0x10
    5d34:	02c37333          	remu	t1,t1,a2
    5d38:	02a685b3          	mul	a1,a3,a0
    5d3c:	01031313          	slli	t1,t1,0x10
    5d40:	0067e7b3          	or	a5,a5,t1
    5d44:	00b7fc63          	bgeu	a5,a1,5d5c <__divdi3+0xc4>
    5d48:	00f887b3          	add	a5,a7,a5
    5d4c:	fff50313          	addi	t1,a0,-1 # f80fffff <__freertos_irq_stack_top+0xf80e0a5f>
    5d50:	0117e463          	bltu	a5,a7,5d58 <__divdi3+0xc0>
    5d54:	42b7e863          	bltu	a5,a1,6184 <__divdi3+0x4ec>
    5d58:	00030513          	mv	a0,t1
    5d5c:	40b787b3          	sub	a5,a5,a1
    5d60:	02c7d5b3          	divu	a1,a5,a2
    5d64:	01071713          	slli	a4,a4,0x10
    5d68:	01075713          	srli	a4,a4,0x10
    5d6c:	02c7f7b3          	remu	a5,a5,a2
    5d70:	02b686b3          	mul	a3,a3,a1
    5d74:	01079793          	slli	a5,a5,0x10
    5d78:	00f76733          	or	a4,a4,a5
    5d7c:	00d77e63          	bgeu	a4,a3,5d98 <__divdi3+0x100>
    5d80:	00e88733          	add	a4,a7,a4
    5d84:	fff58793          	addi	a5,a1,-1
    5d88:	01176663          	bltu	a4,a7,5d94 <__divdi3+0xfc>
    5d8c:	ffe58593          	addi	a1,a1,-2
    5d90:	00d76463          	bltu	a4,a3,5d98 <__divdi3+0x100>
    5d94:	00078593          	mv	a1,a5
    5d98:	01051513          	slli	a0,a0,0x10
    5d9c:	00b56533          	or	a0,a0,a1
    5da0:	00000593          	li	a1,0
    5da4:	00080a63          	beqz	a6,5db8 <__divdi3+0x120>
    5da8:	00a037b3          	snez	a5,a0
    5dac:	40b005b3          	neg	a1,a1
    5db0:	40f585b3          	sub	a1,a1,a5
    5db4:	40a00533          	neg	a0,a0
    5db8:	00008067          	ret
    5dbc:	02d5f463          	bgeu	a1,a3,5de4 <__divdi3+0x14c>
    5dc0:	00000593          	li	a1,0
    5dc4:	00000513          	li	a0,0
    5dc8:	fddff06f          	j	5da4 <__divdi3+0x10c>
    5dcc:	00a037b3          	snez	a5,a0
    5dd0:	40b005b3          	neg	a1,a1
    5dd4:	40f585b3          	sub	a1,a1,a5
    5dd8:	40a00533          	neg	a0,a0
    5ddc:	fff00813          	li	a6,-1
    5de0:	ec1ff06f          	j	5ca0 <__divdi3+0x8>
    5de4:	000107b7          	lui	a5,0x10
    5de8:	1ef6ea63          	bltu	a3,a5,5fdc <__divdi3+0x344>
    5dec:	010007b7          	lui	a5,0x1000
    5df0:	00f6b7b3          	sltu	a5,a3,a5
    5df4:	40f007b3          	neg	a5,a5
    5df8:	ff87f793          	andi	a5,a5,-8
    5dfc:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe0a78>
    5e00:	00f6d8b3          	srl	a7,a3,a5
    5e04:	00001717          	auipc	a4,0x1
    5e08:	08870713          	addi	a4,a4,136 # 6e8c <__clz_tab>
    5e0c:	01170733          	add	a4,a4,a7
    5e10:	00074703          	lbu	a4,0(a4)
    5e14:	02000313          	li	t1,32
    5e18:	00f70733          	add	a4,a4,a5
    5e1c:	40e308b3          	sub	a7,t1,a4
    5e20:	1ee31663          	bne	t1,a4,600c <__divdi3+0x374>
    5e24:	32b6e463          	bltu	a3,a1,614c <__divdi3+0x4b4>
    5e28:	00c53533          	sltu	a0,a0,a2
    5e2c:	00154513          	xori	a0,a0,1
    5e30:	00000593          	li	a1,0
    5e34:	f71ff06f          	j	5da4 <__divdi3+0x10c>
    5e38:	0c060c63          	beqz	a2,5f10 <__divdi3+0x278>
    5e3c:	000107b7          	lui	a5,0x10
    5e40:	2ef67c63          	bgeu	a2,a5,6138 <__divdi3+0x4a0>
    5e44:	10063313          	sltiu	t1,a2,256
    5e48:	00134313          	xori	t1,t1,1
    5e4c:	00331313          	slli	t1,t1,0x3
    5e50:	006656b3          	srl	a3,a2,t1
    5e54:	00001797          	auipc	a5,0x1
    5e58:	03878793          	addi	a5,a5,56 # 6e8c <__clz_tab>
    5e5c:	00d787b3          	add	a5,a5,a3
    5e60:	0007c683          	lbu	a3,0(a5)
    5e64:	02000793          	li	a5,32
    5e68:	006686b3          	add	a3,a3,t1
    5e6c:	40d78eb3          	sub	t4,a5,a3
    5e70:	0cd79463          	bne	a5,a3,5f38 <__divdi3+0x2a0>
    5e74:	40c586b3          	sub	a3,a1,a2
    5e78:	01065313          	srli	t1,a2,0x10
    5e7c:	01061613          	slli	a2,a2,0x10
    5e80:	01065613          	srli	a2,a2,0x10
    5e84:	00100593          	li	a1,1
    5e88:	0266d533          	divu	a0,a3,t1
    5e8c:	01075793          	srli	a5,a4,0x10
    5e90:	0266f6b3          	remu	a3,a3,t1
    5e94:	02c50e33          	mul	t3,a0,a2
    5e98:	01069693          	slli	a3,a3,0x10
    5e9c:	00d7e7b3          	or	a5,a5,a3
    5ea0:	01c7fc63          	bgeu	a5,t3,5eb8 <__divdi3+0x220>
    5ea4:	00f887b3          	add	a5,a7,a5
    5ea8:	fff50693          	addi	a3,a0,-1
    5eac:	0117e463          	bltu	a5,a7,5eb4 <__divdi3+0x21c>
    5eb0:	2dc7e463          	bltu	a5,t3,6178 <__divdi3+0x4e0>
    5eb4:	00068513          	mv	a0,a3
    5eb8:	41c787b3          	sub	a5,a5,t3
    5ebc:	0267d6b3          	divu	a3,a5,t1
    5ec0:	01071713          	slli	a4,a4,0x10
    5ec4:	01075713          	srli	a4,a4,0x10
    5ec8:	0267f7b3          	remu	a5,a5,t1
    5ecc:	02c68633          	mul	a2,a3,a2
    5ed0:	01079793          	slli	a5,a5,0x10
    5ed4:	00f76733          	or	a4,a4,a5
    5ed8:	00c77e63          	bgeu	a4,a2,5ef4 <__divdi3+0x25c>
    5edc:	00e88733          	add	a4,a7,a4
    5ee0:	fff68793          	addi	a5,a3,-1
    5ee4:	01176663          	bltu	a4,a7,5ef0 <__divdi3+0x258>
    5ee8:	ffe68693          	addi	a3,a3,-2
    5eec:	00c76463          	bltu	a4,a2,5ef4 <__divdi3+0x25c>
    5ef0:	00078693          	mv	a3,a5
    5ef4:	01051513          	slli	a0,a0,0x10
    5ef8:	00d56533          	or	a0,a0,a3
    5efc:	ea9ff06f          	j	5da4 <__divdi3+0x10c>
    5f00:	10063793          	sltiu	a5,a2,256
    5f04:	0017c793          	xori	a5,a5,1
    5f08:	00379793          	slli	a5,a5,0x3
    5f0c:	dddff06f          	j	5ce8 <__divdi3+0x50>
    5f10:	00000693          	li	a3,0
    5f14:	00001797          	auipc	a5,0x1
    5f18:	f7878793          	addi	a5,a5,-136 # 6e8c <__clz_tab>
    5f1c:	00d787b3          	add	a5,a5,a3
    5f20:	0007c683          	lbu	a3,0(a5)
    5f24:	00000313          	li	t1,0
    5f28:	02000793          	li	a5,32
    5f2c:	006686b3          	add	a3,a3,t1
    5f30:	40d78eb3          	sub	t4,a5,a3
    5f34:	f4d780e3          	beq	a5,a3,5e74 <__divdi3+0x1dc>
    5f38:	01d618b3          	sll	a7,a2,t4
    5f3c:	00d5de33          	srl	t3,a1,a3
    5f40:	0108d313          	srli	t1,a7,0x10
    5f44:	026e57b3          	divu	a5,t3,t1
    5f48:	01089613          	slli	a2,a7,0x10
    5f4c:	01065613          	srli	a2,a2,0x10
    5f50:	00d556b3          	srl	a3,a0,a3
    5f54:	01d51733          	sll	a4,a0,t4
    5f58:	01d595b3          	sll	a1,a1,t4
    5f5c:	00b6e6b3          	or	a3,a3,a1
    5f60:	0106d593          	srli	a1,a3,0x10
    5f64:	026e7e33          	remu	t3,t3,t1
    5f68:	02f60533          	mul	a0,a2,a5
    5f6c:	010e1e13          	slli	t3,t3,0x10
    5f70:	01c5e5b3          	or	a1,a1,t3
    5f74:	00a5fe63          	bgeu	a1,a0,5f90 <__divdi3+0x2f8>
    5f78:	00b885b3          	add	a1,a7,a1
    5f7c:	fff78e13          	addi	t3,a5,-1
    5f80:	1f15e463          	bltu	a1,a7,6168 <__divdi3+0x4d0>
    5f84:	1ea5f263          	bgeu	a1,a0,6168 <__divdi3+0x4d0>
    5f88:	ffe78793          	addi	a5,a5,-2
    5f8c:	011585b3          	add	a1,a1,a7
    5f90:	40a585b3          	sub	a1,a1,a0
    5f94:	0265d533          	divu	a0,a1,t1
    5f98:	01069693          	slli	a3,a3,0x10
    5f9c:	0106d693          	srli	a3,a3,0x10
    5fa0:	0265f5b3          	remu	a1,a1,t1
    5fa4:	02a60e33          	mul	t3,a2,a0
    5fa8:	01059593          	slli	a1,a1,0x10
    5fac:	00b6e6b3          	or	a3,a3,a1
    5fb0:	01c6fe63          	bgeu	a3,t3,5fcc <__divdi3+0x334>
    5fb4:	00d886b3          	add	a3,a7,a3
    5fb8:	fff50593          	addi	a1,a0,-1
    5fbc:	1916ee63          	bltu	a3,a7,6158 <__divdi3+0x4c0>
    5fc0:	19c6fc63          	bgeu	a3,t3,6158 <__divdi3+0x4c0>
    5fc4:	ffe50513          	addi	a0,a0,-2
    5fc8:	011686b3          	add	a3,a3,a7
    5fcc:	01079593          	slli	a1,a5,0x10
    5fd0:	41c686b3          	sub	a3,a3,t3
    5fd4:	00a5e5b3          	or	a1,a1,a0
    5fd8:	eb1ff06f          	j	5e88 <__divdi3+0x1f0>
    5fdc:	1006b793          	sltiu	a5,a3,256
    5fe0:	0017c793          	xori	a5,a5,1
    5fe4:	00379793          	slli	a5,a5,0x3
    5fe8:	00f6d8b3          	srl	a7,a3,a5
    5fec:	00001717          	auipc	a4,0x1
    5ff0:	ea070713          	addi	a4,a4,-352 # 6e8c <__clz_tab>
    5ff4:	01170733          	add	a4,a4,a7
    5ff8:	00074703          	lbu	a4,0(a4)
    5ffc:	02000313          	li	t1,32
    6000:	00f70733          	add	a4,a4,a5
    6004:	40e308b3          	sub	a7,t1,a4
    6008:	e0e30ee3          	beq	t1,a4,5e24 <__divdi3+0x18c>
    600c:	00e65eb3          	srl	t4,a2,a4
    6010:	011696b3          	sll	a3,a3,a7
    6014:	00deeeb3          	or	t4,t4,a3
    6018:	00e5d333          	srl	t1,a1,a4
    601c:	010edf13          	srli	t5,t4,0x10
    6020:	03e357b3          	divu	a5,t1,t5
    6024:	010e9e13          	slli	t3,t4,0x10
    6028:	011595b3          	sll	a1,a1,a7
    602c:	010e5e13          	srli	t3,t3,0x10
    6030:	00e55733          	srl	a4,a0,a4
    6034:	00b76733          	or	a4,a4,a1
    6038:	01075693          	srli	a3,a4,0x10
    603c:	01161633          	sll	a2,a2,a7
    6040:	03e37333          	remu	t1,t1,t5
    6044:	02fe05b3          	mul	a1,t3,a5
    6048:	01031313          	slli	t1,t1,0x10
    604c:	0066e6b3          	or	a3,a3,t1
    6050:	00b6fe63          	bgeu	a3,a1,606c <__divdi3+0x3d4>
    6054:	00de86b3          	add	a3,t4,a3
    6058:	fff78313          	addi	t1,a5,-1
    605c:	11d6ea63          	bltu	a3,t4,6170 <__divdi3+0x4d8>
    6060:	10b6f863          	bgeu	a3,a1,6170 <__divdi3+0x4d8>
    6064:	ffe78793          	addi	a5,a5,-2
    6068:	01d686b3          	add	a3,a3,t4
    606c:	40b686b3          	sub	a3,a3,a1
    6070:	03e6d5b3          	divu	a1,a3,t5
    6074:	01071713          	slli	a4,a4,0x10
    6078:	01075713          	srli	a4,a4,0x10
    607c:	03e6f6b3          	remu	a3,a3,t5
    6080:	02be0333          	mul	t1,t3,a1
    6084:	01069693          	slli	a3,a3,0x10
    6088:	00d76733          	or	a4,a4,a3
    608c:	00677e63          	bgeu	a4,t1,60a8 <__divdi3+0x410>
    6090:	00ee8733          	add	a4,t4,a4
    6094:	fff58693          	addi	a3,a1,-1
    6098:	0dd76463          	bltu	a4,t4,6160 <__divdi3+0x4c8>
    609c:	0c677263          	bgeu	a4,t1,6160 <__divdi3+0x4c8>
    60a0:	ffe58593          	addi	a1,a1,-2
    60a4:	01d70733          	add	a4,a4,t4
    60a8:	01079793          	slli	a5,a5,0x10
    60ac:	00010f37          	lui	t5,0x10
    60b0:	00b7e7b3          	or	a5,a5,a1
    60b4:	ffff0693          	addi	a3,t5,-1 # ffff <game+0x3aa7>
    60b8:	00d7f5b3          	and	a1,a5,a3
    60bc:	0107de13          	srli	t3,a5,0x10
    60c0:	00d676b3          	and	a3,a2,a3
    60c4:	01065613          	srli	a2,a2,0x10
    60c8:	02d58eb3          	mul	t4,a1,a3
    60cc:	40670733          	sub	a4,a4,t1
    60d0:	02de06b3          	mul	a3,t3,a3
    60d4:	010ed313          	srli	t1,t4,0x10
    60d8:	02c585b3          	mul	a1,a1,a2
    60dc:	00d585b3          	add	a1,a1,a3
    60e0:	00b305b3          	add	a1,t1,a1
    60e4:	02ce0e33          	mul	t3,t3,a2
    60e8:	00d5f463          	bgeu	a1,a3,60f0 <__divdi3+0x458>
    60ec:	01ee0e33          	add	t3,t3,t5
    60f0:	0105d693          	srli	a3,a1,0x10
    60f4:	01c686b3          	add	a3,a3,t3
    60f8:	02d76a63          	bltu	a4,a3,612c <__divdi3+0x494>
    60fc:	00d70863          	beq	a4,a3,610c <__divdi3+0x474>
    6100:	00078513          	mv	a0,a5
    6104:	00000593          	li	a1,0
    6108:	c9dff06f          	j	5da4 <__divdi3+0x10c>
    610c:	000106b7          	lui	a3,0x10
    6110:	fff68693          	addi	a3,a3,-1 # ffff <game+0x3aa7>
    6114:	00d5f733          	and	a4,a1,a3
    6118:	01071713          	slli	a4,a4,0x10
    611c:	00defeb3          	and	t4,t4,a3
    6120:	01151533          	sll	a0,a0,a7
    6124:	01d70733          	add	a4,a4,t4
    6128:	fce57ce3          	bgeu	a0,a4,6100 <__divdi3+0x468>
    612c:	fff78513          	addi	a0,a5,-1
    6130:	00000593          	li	a1,0
    6134:	c71ff06f          	j	5da4 <__divdi3+0x10c>
    6138:	010007b7          	lui	a5,0x1000
    613c:	04f67a63          	bgeu	a2,a5,6190 <__divdi3+0x4f8>
    6140:	01065693          	srli	a3,a2,0x10
    6144:	01000313          	li	t1,16
    6148:	d0dff06f          	j	5e54 <__divdi3+0x1bc>
    614c:	00000593          	li	a1,0
    6150:	00100513          	li	a0,1
    6154:	c51ff06f          	j	5da4 <__divdi3+0x10c>
    6158:	00058513          	mv	a0,a1
    615c:	e71ff06f          	j	5fcc <__divdi3+0x334>
    6160:	00068593          	mv	a1,a3
    6164:	f45ff06f          	j	60a8 <__divdi3+0x410>
    6168:	000e0793          	mv	a5,t3
    616c:	e25ff06f          	j	5f90 <__divdi3+0x2f8>
    6170:	00030793          	mv	a5,t1
    6174:	ef9ff06f          	j	606c <__divdi3+0x3d4>
    6178:	ffe50513          	addi	a0,a0,-2
    617c:	011787b3          	add	a5,a5,a7
    6180:	d39ff06f          	j	5eb8 <__divdi3+0x220>
    6184:	ffe50513          	addi	a0,a0,-2
    6188:	011787b3          	add	a5,a5,a7
    618c:	bd1ff06f          	j	5d5c <__divdi3+0xc4>
    6190:	01865693          	srli	a3,a2,0x18
    6194:	01800313          	li	t1,24
    6198:	cbdff06f          	j	5e54 <__divdi3+0x1bc>

0000619c <__udivdi3>:
    619c:	00060813          	mv	a6,a2
    61a0:	00050893          	mv	a7,a0
    61a4:	00058713          	mv	a4,a1
    61a8:	0e069263          	bnez	a3,628c <__udivdi3+0xf0>
    61ac:	14c5f263          	bgeu	a1,a2,62f0 <__udivdi3+0x154>
    61b0:	000107b7          	lui	a5,0x10
    61b4:	20f66263          	bltu	a2,a5,63b8 <__udivdi3+0x21c>
    61b8:	010007b7          	lui	a5,0x1000
    61bc:	00f637b3          	sltu	a5,a2,a5
    61c0:	40f007b3          	neg	a5,a5
    61c4:	ff87f793          	andi	a5,a5,-8
    61c8:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe0a78>
    61cc:	00f65333          	srl	t1,a2,a5
    61d0:	00001697          	auipc	a3,0x1
    61d4:	cbc68693          	addi	a3,a3,-836 # 6e8c <__clz_tab>
    61d8:	006686b3          	add	a3,a3,t1
    61dc:	0006c683          	lbu	a3,0(a3)
    61e0:	02000313          	li	t1,32
    61e4:	00f687b3          	add	a5,a3,a5
    61e8:	40f306b3          	sub	a3,t1,a5
    61ec:	00f30c63          	beq	t1,a5,6204 <__udivdi3+0x68>
    61f0:	00d59733          	sll	a4,a1,a3
    61f4:	00f557b3          	srl	a5,a0,a5
    61f8:	00d61833          	sll	a6,a2,a3
    61fc:	00e7e733          	or	a4,a5,a4
    6200:	00d518b3          	sll	a7,a0,a3
    6204:	01085613          	srli	a2,a6,0x10
    6208:	02c75533          	divu	a0,a4,a2
    620c:	01081693          	slli	a3,a6,0x10
    6210:	0106d693          	srli	a3,a3,0x10
    6214:	0108d793          	srli	a5,a7,0x10
    6218:	02c77733          	remu	a4,a4,a2
    621c:	02a685b3          	mul	a1,a3,a0
    6220:	01071713          	slli	a4,a4,0x10
    6224:	00e7e7b3          	or	a5,a5,a4
    6228:	00b7fc63          	bgeu	a5,a1,6240 <__udivdi3+0xa4>
    622c:	00f807b3          	add	a5,a6,a5
    6230:	fff50713          	addi	a4,a0,-1
    6234:	0107e463          	bltu	a5,a6,623c <__udivdi3+0xa0>
    6238:	40b7e263          	bltu	a5,a1,663c <__udivdi3+0x4a0>
    623c:	00070513          	mv	a0,a4
    6240:	40b787b3          	sub	a5,a5,a1
    6244:	02c7d733          	divu	a4,a5,a2
    6248:	01089893          	slli	a7,a7,0x10
    624c:	0108d893          	srli	a7,a7,0x10
    6250:	02c7f7b3          	remu	a5,a5,a2
    6254:	02e686b3          	mul	a3,a3,a4
    6258:	01079793          	slli	a5,a5,0x10
    625c:	00f8e8b3          	or	a7,a7,a5
    6260:	00d8fe63          	bgeu	a7,a3,627c <__udivdi3+0xe0>
    6264:	011808b3          	add	a7,a6,a7
    6268:	fff70793          	addi	a5,a4,-1
    626c:	0108e663          	bltu	a7,a6,6278 <__udivdi3+0xdc>
    6270:	ffe70713          	addi	a4,a4,-2
    6274:	00d8e463          	bltu	a7,a3,627c <__udivdi3+0xe0>
    6278:	00078713          	mv	a4,a5
    627c:	01051513          	slli	a0,a0,0x10
    6280:	00e56533          	or	a0,a0,a4
    6284:	00000593          	li	a1,0
    6288:	00008067          	ret
    628c:	00d5f863          	bgeu	a1,a3,629c <__udivdi3+0x100>
    6290:	00000593          	li	a1,0
    6294:	00000513          	li	a0,0
    6298:	00008067          	ret
    629c:	000107b7          	lui	a5,0x10
    62a0:	1ef6ea63          	bltu	a3,a5,6494 <__udivdi3+0x2f8>
    62a4:	010007b7          	lui	a5,0x1000
    62a8:	00f6b7b3          	sltu	a5,a3,a5
    62ac:	40f007b3          	neg	a5,a5
    62b0:	ff87f793          	andi	a5,a5,-8
    62b4:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe0a78>
    62b8:	00f6d833          	srl	a6,a3,a5
    62bc:	00001717          	auipc	a4,0x1
    62c0:	bd070713          	addi	a4,a4,-1072 # 6e8c <__clz_tab>
    62c4:	01070733          	add	a4,a4,a6
    62c8:	00074703          	lbu	a4,0(a4)
    62cc:	02000893          	li	a7,32
    62d0:	00f70733          	add	a4,a4,a5
    62d4:	40e88833          	sub	a6,a7,a4
    62d8:	1ee89663          	bne	a7,a4,64c4 <__udivdi3+0x328>
    62dc:	32b6e463          	bltu	a3,a1,6604 <__udivdi3+0x468>
    62e0:	00c53533          	sltu	a0,a0,a2
    62e4:	00154513          	xori	a0,a0,1
    62e8:	00000593          	li	a1,0
    62ec:	00008067          	ret
    62f0:	0c060c63          	beqz	a2,63c8 <__udivdi3+0x22c>
    62f4:	000107b7          	lui	a5,0x10
    62f8:	2ef67c63          	bgeu	a2,a5,65f0 <__udivdi3+0x454>
    62fc:	10063713          	sltiu	a4,a2,256
    6300:	00174713          	xori	a4,a4,1
    6304:	00371713          	slli	a4,a4,0x3
    6308:	00e656b3          	srl	a3,a2,a4
    630c:	00001797          	auipc	a5,0x1
    6310:	b8078793          	addi	a5,a5,-1152 # 6e8c <__clz_tab>
    6314:	00d787b3          	add	a5,a5,a3
    6318:	0007c783          	lbu	a5,0(a5)
    631c:	02000693          	li	a3,32
    6320:	00e787b3          	add	a5,a5,a4
    6324:	40f68eb3          	sub	t4,a3,a5
    6328:	0cf69463          	bne	a3,a5,63f0 <__udivdi3+0x254>
    632c:	40c587b3          	sub	a5,a1,a2
    6330:	01065693          	srli	a3,a2,0x10
    6334:	01061613          	slli	a2,a2,0x10
    6338:	01065613          	srli	a2,a2,0x10
    633c:	00100593          	li	a1,1
    6340:	02d7d533          	divu	a0,a5,a3
    6344:	0108d713          	srli	a4,a7,0x10
    6348:	02d7f7b3          	remu	a5,a5,a3
    634c:	02c50333          	mul	t1,a0,a2
    6350:	01079793          	slli	a5,a5,0x10
    6354:	00f767b3          	or	a5,a4,a5
    6358:	0067fc63          	bgeu	a5,t1,6370 <__udivdi3+0x1d4>
    635c:	00f807b3          	add	a5,a6,a5
    6360:	fff50713          	addi	a4,a0,-1
    6364:	0107e463          	bltu	a5,a6,636c <__udivdi3+0x1d0>
    6368:	2c67e463          	bltu	a5,t1,6630 <__udivdi3+0x494>
    636c:	00070513          	mv	a0,a4
    6370:	406787b3          	sub	a5,a5,t1
    6374:	02d7d733          	divu	a4,a5,a3
    6378:	01089893          	slli	a7,a7,0x10
    637c:	0108d893          	srli	a7,a7,0x10
    6380:	02d7f7b3          	remu	a5,a5,a3
    6384:	02c70633          	mul	a2,a4,a2
    6388:	01079793          	slli	a5,a5,0x10
    638c:	00f8e8b3          	or	a7,a7,a5
    6390:	00c8fe63          	bgeu	a7,a2,63ac <__udivdi3+0x210>
    6394:	011808b3          	add	a7,a6,a7
    6398:	fff70793          	addi	a5,a4,-1
    639c:	0108e663          	bltu	a7,a6,63a8 <__udivdi3+0x20c>
    63a0:	ffe70713          	addi	a4,a4,-2
    63a4:	00c8e463          	bltu	a7,a2,63ac <__udivdi3+0x210>
    63a8:	00078713          	mv	a4,a5
    63ac:	01051513          	slli	a0,a0,0x10
    63b0:	00e56533          	or	a0,a0,a4
    63b4:	00008067          	ret
    63b8:	10063793          	sltiu	a5,a2,256
    63bc:	0017c793          	xori	a5,a5,1
    63c0:	00379793          	slli	a5,a5,0x3
    63c4:	e09ff06f          	j	61cc <__udivdi3+0x30>
    63c8:	00000693          	li	a3,0
    63cc:	00001797          	auipc	a5,0x1
    63d0:	ac078793          	addi	a5,a5,-1344 # 6e8c <__clz_tab>
    63d4:	00d787b3          	add	a5,a5,a3
    63d8:	0007c783          	lbu	a5,0(a5)
    63dc:	00000713          	li	a4,0
    63e0:	02000693          	li	a3,32
    63e4:	00e787b3          	add	a5,a5,a4
    63e8:	40f68eb3          	sub	t4,a3,a5
    63ec:	f4f680e3          	beq	a3,a5,632c <__udivdi3+0x190>
    63f0:	01d61833          	sll	a6,a2,t4
    63f4:	00f5d333          	srl	t1,a1,a5
    63f8:	01085693          	srli	a3,a6,0x10
    63fc:	02d35e33          	divu	t3,t1,a3
    6400:	01081613          	slli	a2,a6,0x10
    6404:	01d595b3          	sll	a1,a1,t4
    6408:	01065613          	srli	a2,a2,0x10
    640c:	00f557b3          	srl	a5,a0,a5
    6410:	00b7e7b3          	or	a5,a5,a1
    6414:	0107d713          	srli	a4,a5,0x10
    6418:	01d518b3          	sll	a7,a0,t4
    641c:	02d37333          	remu	t1,t1,a3
    6420:	03c605b3          	mul	a1,a2,t3
    6424:	01031313          	slli	t1,t1,0x10
    6428:	00676733          	or	a4,a4,t1
    642c:	00b77e63          	bgeu	a4,a1,6448 <__udivdi3+0x2ac>
    6430:	00e80733          	add	a4,a6,a4
    6434:	fffe0513          	addi	a0,t3,-1
    6438:	1f076463          	bltu	a4,a6,6620 <__udivdi3+0x484>
    643c:	1eb77263          	bgeu	a4,a1,6620 <__udivdi3+0x484>
    6440:	ffee0e13          	addi	t3,t3,-2
    6444:	01070733          	add	a4,a4,a6
    6448:	40b70733          	sub	a4,a4,a1
    644c:	02d75533          	divu	a0,a4,a3
    6450:	01079793          	slli	a5,a5,0x10
    6454:	0107d793          	srli	a5,a5,0x10
    6458:	02d77733          	remu	a4,a4,a3
    645c:	02a60333          	mul	t1,a2,a0
    6460:	01071713          	slli	a4,a4,0x10
    6464:	00e7e7b3          	or	a5,a5,a4
    6468:	0067fe63          	bgeu	a5,t1,6484 <__udivdi3+0x2e8>
    646c:	00f807b3          	add	a5,a6,a5
    6470:	fff50713          	addi	a4,a0,-1
    6474:	1907ee63          	bltu	a5,a6,6610 <__udivdi3+0x474>
    6478:	1867fc63          	bgeu	a5,t1,6610 <__udivdi3+0x474>
    647c:	ffe50513          	addi	a0,a0,-2
    6480:	010787b3          	add	a5,a5,a6
    6484:	010e1593          	slli	a1,t3,0x10
    6488:	406787b3          	sub	a5,a5,t1
    648c:	00a5e5b3          	or	a1,a1,a0
    6490:	eb1ff06f          	j	6340 <__udivdi3+0x1a4>
    6494:	1006b793          	sltiu	a5,a3,256
    6498:	0017c793          	xori	a5,a5,1
    649c:	00379793          	slli	a5,a5,0x3
    64a0:	00f6d833          	srl	a6,a3,a5
    64a4:	00001717          	auipc	a4,0x1
    64a8:	9e870713          	addi	a4,a4,-1560 # 6e8c <__clz_tab>
    64ac:	01070733          	add	a4,a4,a6
    64b0:	00074703          	lbu	a4,0(a4)
    64b4:	02000893          	li	a7,32
    64b8:	00f70733          	add	a4,a4,a5
    64bc:	40e88833          	sub	a6,a7,a4
    64c0:	e0e88ee3          	beq	a7,a4,62dc <__udivdi3+0x140>
    64c4:	00e65e33          	srl	t3,a2,a4
    64c8:	010696b3          	sll	a3,a3,a6
    64cc:	00de6e33          	or	t3,t3,a3
    64d0:	00e5d8b3          	srl	a7,a1,a4
    64d4:	010e5e93          	srli	t4,t3,0x10
    64d8:	03d8d7b3          	divu	a5,a7,t4
    64dc:	010e1313          	slli	t1,t3,0x10
    64e0:	010595b3          	sll	a1,a1,a6
    64e4:	01035313          	srli	t1,t1,0x10
    64e8:	00e55733          	srl	a4,a0,a4
    64ec:	00b76733          	or	a4,a4,a1
    64f0:	01075693          	srli	a3,a4,0x10
    64f4:	01061633          	sll	a2,a2,a6
    64f8:	03d8f8b3          	remu	a7,a7,t4
    64fc:	02f305b3          	mul	a1,t1,a5
    6500:	01089893          	slli	a7,a7,0x10
    6504:	0116e6b3          	or	a3,a3,a7
    6508:	00b6fe63          	bgeu	a3,a1,6524 <__udivdi3+0x388>
    650c:	00de06b3          	add	a3,t3,a3
    6510:	fff78893          	addi	a7,a5,-1
    6514:	11c6ea63          	bltu	a3,t3,6628 <__udivdi3+0x48c>
    6518:	10b6f863          	bgeu	a3,a1,6628 <__udivdi3+0x48c>
    651c:	ffe78793          	addi	a5,a5,-2
    6520:	01c686b3          	add	a3,a3,t3
    6524:	40b686b3          	sub	a3,a3,a1
    6528:	03d6d5b3          	divu	a1,a3,t4
    652c:	01071713          	slli	a4,a4,0x10
    6530:	01075713          	srli	a4,a4,0x10
    6534:	03d6f6b3          	remu	a3,a3,t4
    6538:	02b308b3          	mul	a7,t1,a1
    653c:	01069693          	slli	a3,a3,0x10
    6540:	00d76733          	or	a4,a4,a3
    6544:	01177e63          	bgeu	a4,a7,6560 <__udivdi3+0x3c4>
    6548:	00ee0733          	add	a4,t3,a4
    654c:	fff58693          	addi	a3,a1,-1
    6550:	0dc76463          	bltu	a4,t3,6618 <__udivdi3+0x47c>
    6554:	0d177263          	bgeu	a4,a7,6618 <__udivdi3+0x47c>
    6558:	ffe58593          	addi	a1,a1,-2
    655c:	01c70733          	add	a4,a4,t3
    6560:	01079793          	slli	a5,a5,0x10
    6564:	00010eb7          	lui	t4,0x10
    6568:	00b7e7b3          	or	a5,a5,a1
    656c:	fffe8693          	addi	a3,t4,-1 # ffff <game+0x3aa7>
    6570:	00d7f5b3          	and	a1,a5,a3
    6574:	0107d313          	srli	t1,a5,0x10
    6578:	00d676b3          	and	a3,a2,a3
    657c:	01065613          	srli	a2,a2,0x10
    6580:	02d58e33          	mul	t3,a1,a3
    6584:	41170733          	sub	a4,a4,a7
    6588:	02d306b3          	mul	a3,t1,a3
    658c:	010e5893          	srli	a7,t3,0x10
    6590:	02c585b3          	mul	a1,a1,a2
    6594:	00d585b3          	add	a1,a1,a3
    6598:	00b885b3          	add	a1,a7,a1
    659c:	02c30333          	mul	t1,t1,a2
    65a0:	00d5f463          	bgeu	a1,a3,65a8 <__udivdi3+0x40c>
    65a4:	01d30333          	add	t1,t1,t4
    65a8:	0105d693          	srli	a3,a1,0x10
    65ac:	006686b3          	add	a3,a3,t1
    65b0:	02d76a63          	bltu	a4,a3,65e4 <__udivdi3+0x448>
    65b4:	00d70863          	beq	a4,a3,65c4 <__udivdi3+0x428>
    65b8:	00078513          	mv	a0,a5
    65bc:	00000593          	li	a1,0
    65c0:	00008067          	ret
    65c4:	000106b7          	lui	a3,0x10
    65c8:	fff68693          	addi	a3,a3,-1 # ffff <game+0x3aa7>
    65cc:	00d5f733          	and	a4,a1,a3
    65d0:	01071713          	slli	a4,a4,0x10
    65d4:	00de7e33          	and	t3,t3,a3
    65d8:	01051533          	sll	a0,a0,a6
    65dc:	01c70733          	add	a4,a4,t3
    65e0:	fce57ce3          	bgeu	a0,a4,65b8 <__udivdi3+0x41c>
    65e4:	fff78513          	addi	a0,a5,-1
    65e8:	00000593          	li	a1,0
    65ec:	00008067          	ret
    65f0:	010007b7          	lui	a5,0x1000
    65f4:	04f67a63          	bgeu	a2,a5,6648 <__udivdi3+0x4ac>
    65f8:	01065693          	srli	a3,a2,0x10
    65fc:	01000713          	li	a4,16
    6600:	d0dff06f          	j	630c <__udivdi3+0x170>
    6604:	00000593          	li	a1,0
    6608:	00100513          	li	a0,1
    660c:	00008067          	ret
    6610:	00070513          	mv	a0,a4
    6614:	e71ff06f          	j	6484 <__udivdi3+0x2e8>
    6618:	00068593          	mv	a1,a3
    661c:	f45ff06f          	j	6560 <__udivdi3+0x3c4>
    6620:	00050e13          	mv	t3,a0
    6624:	e25ff06f          	j	6448 <__udivdi3+0x2ac>
    6628:	00088793          	mv	a5,a7
    662c:	ef9ff06f          	j	6524 <__udivdi3+0x388>
    6630:	ffe50513          	addi	a0,a0,-2
    6634:	010787b3          	add	a5,a5,a6
    6638:	d39ff06f          	j	6370 <__udivdi3+0x1d4>
    663c:	ffe50513          	addi	a0,a0,-2
    6640:	010787b3          	add	a5,a5,a6
    6644:	bfdff06f          	j	6240 <__udivdi3+0xa4>
    6648:	01865693          	srli	a3,a2,0x18
    664c:	01800713          	li	a4,24
    6650:	cbdff06f          	j	630c <__udivdi3+0x170>

00006654 <__umoddi3>:
    6654:	00060813          	mv	a6,a2
    6658:	00050893          	mv	a7,a0
    665c:	00058313          	mv	t1,a1
    6660:	00058713          	mv	a4,a1
    6664:	0c069a63          	bnez	a3,6738 <__umoddi3+0xe4>
    6668:	12c5fe63          	bgeu	a1,a2,67a4 <__umoddi3+0x150>
    666c:	000107b7          	lui	a5,0x10
    6670:	1ef66063          	bltu	a2,a5,6850 <__umoddi3+0x1fc>
    6674:	010007b7          	lui	a5,0x1000
    6678:	00f637b3          	sltu	a5,a2,a5
    667c:	40f007b3          	neg	a5,a5
    6680:	ff87f793          	andi	a5,a5,-8
    6684:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe0a78>
    6688:	00f65333          	srl	t1,a2,a5
    668c:	00001697          	auipc	a3,0x1
    6690:	80068693          	addi	a3,a3,-2048 # 6e8c <__clz_tab>
    6694:	006686b3          	add	a3,a3,t1
    6698:	0006c683          	lbu	a3,0(a3)
    669c:	02000313          	li	t1,32
    66a0:	00f687b3          	add	a5,a3,a5
    66a4:	40f306b3          	sub	a3,t1,a5
    66a8:	00f30c63          	beq	t1,a5,66c0 <__umoddi3+0x6c>
    66ac:	00d59733          	sll	a4,a1,a3
    66b0:	00f557b3          	srl	a5,a0,a5
    66b4:	00d61833          	sll	a6,a2,a3
    66b8:	00e7e733          	or	a4,a5,a4
    66bc:	00d518b3          	sll	a7,a0,a3
    66c0:	01085593          	srli	a1,a6,0x10
    66c4:	02b75633          	divu	a2,a4,a1
    66c8:	01081313          	slli	t1,a6,0x10
    66cc:	01035313          	srli	t1,t1,0x10
    66d0:	0108d793          	srli	a5,a7,0x10
    66d4:	02b77733          	remu	a4,a4,a1
    66d8:	02660633          	mul	a2,a2,t1
    66dc:	01071713          	slli	a4,a4,0x10
    66e0:	00e7e7b3          	or	a5,a5,a4
    66e4:	00c7f863          	bgeu	a5,a2,66f4 <__umoddi3+0xa0>
    66e8:	00f807b3          	add	a5,a6,a5
    66ec:	0107e463          	bltu	a5,a6,66f4 <__umoddi3+0xa0>
    66f0:	3cc7e463          	bltu	a5,a2,6ab8 <__umoddi3+0x464>
    66f4:	40c787b3          	sub	a5,a5,a2
    66f8:	02b7d733          	divu	a4,a5,a1
    66fc:	01089513          	slli	a0,a7,0x10
    6700:	01055513          	srli	a0,a0,0x10
    6704:	02b7f7b3          	remu	a5,a5,a1
    6708:	02670733          	mul	a4,a4,t1
    670c:	01079793          	slli	a5,a5,0x10
    6710:	00f56533          	or	a0,a0,a5
    6714:	00e57a63          	bgeu	a0,a4,6728 <__umoddi3+0xd4>
    6718:	00a80533          	add	a0,a6,a0
    671c:	01056663          	bltu	a0,a6,6728 <__umoddi3+0xd4>
    6720:	00e57463          	bgeu	a0,a4,6728 <__umoddi3+0xd4>
    6724:	01050533          	add	a0,a0,a6
    6728:	40e50533          	sub	a0,a0,a4
    672c:	00d55533          	srl	a0,a0,a3
    6730:	00000593          	li	a1,0
    6734:	00008067          	ret
    6738:	00d5f463          	bgeu	a1,a3,6740 <__umoddi3+0xec>
    673c:	00008067          	ret
    6740:	000107b7          	lui	a5,0x10
    6744:	1cf6e863          	bltu	a3,a5,6914 <__umoddi3+0x2c0>
    6748:	010007b7          	lui	a5,0x1000
    674c:	00f6b7b3          	sltu	a5,a3,a5
    6750:	40f007b3          	neg	a5,a5
    6754:	ff87f793          	andi	a5,a5,-8
    6758:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe0a78>
    675c:	00f6d833          	srl	a6,a3,a5
    6760:	00000717          	auipc	a4,0x0
    6764:	72c70713          	addi	a4,a4,1836 # 6e8c <__clz_tab>
    6768:	01070733          	add	a4,a4,a6
    676c:	00074703          	lbu	a4,0(a4)
    6770:	02000e13          	li	t3,32
    6774:	00f70733          	add	a4,a4,a5
    6778:	40ee0833          	sub	a6,t3,a4
    677c:	1cee1463          	bne	t3,a4,6944 <__umoddi3+0x2f0>
    6780:	00b6e463          	bltu	a3,a1,6788 <__umoddi3+0x134>
    6784:	00c56a63          	bltu	a0,a2,6798 <__umoddi3+0x144>
    6788:	40c508b3          	sub	a7,a0,a2
    678c:	40d586b3          	sub	a3,a1,a3
    6790:	01153333          	sltu	t1,a0,a7
    6794:	40668333          	sub	t1,a3,t1
    6798:	00088513          	mv	a0,a7
    679c:	00030593          	mv	a1,t1
    67a0:	00008067          	ret
    67a4:	0a060e63          	beqz	a2,6860 <__umoddi3+0x20c>
    67a8:	000107b7          	lui	a5,0x10
    67ac:	2ef67463          	bgeu	a2,a5,6a94 <__umoddi3+0x440>
    67b0:	10063713          	sltiu	a4,a2,256
    67b4:	00174713          	xori	a4,a4,1
    67b8:	00371713          	slli	a4,a4,0x3
    67bc:	00e656b3          	srl	a3,a2,a4
    67c0:	00000797          	auipc	a5,0x0
    67c4:	6cc78793          	addi	a5,a5,1740 # 6e8c <__clz_tab>
    67c8:	00d787b3          	add	a5,a5,a3
    67cc:	0007c783          	lbu	a5,0(a5)
    67d0:	02000313          	li	t1,32
    67d4:	00e787b3          	add	a5,a5,a4
    67d8:	40f306b3          	sub	a3,t1,a5
    67dc:	0af31663          	bne	t1,a5,6888 <__umoddi3+0x234>
    67e0:	40c58733          	sub	a4,a1,a2
    67e4:	01065313          	srli	t1,a2,0x10
    67e8:	01061613          	slli	a2,a2,0x10
    67ec:	01065613          	srli	a2,a2,0x10
    67f0:	026755b3          	divu	a1,a4,t1
    67f4:	0108d793          	srli	a5,a7,0x10
    67f8:	02677733          	remu	a4,a4,t1
    67fc:	02c585b3          	mul	a1,a1,a2
    6800:	01071713          	slli	a4,a4,0x10
    6804:	00e7e7b3          	or	a5,a5,a4
    6808:	00b7fa63          	bgeu	a5,a1,681c <__umoddi3+0x1c8>
    680c:	00f807b3          	add	a5,a6,a5
    6810:	0107e663          	bltu	a5,a6,681c <__umoddi3+0x1c8>
    6814:	00b7f463          	bgeu	a5,a1,681c <__umoddi3+0x1c8>
    6818:	010787b3          	add	a5,a5,a6
    681c:	40b787b3          	sub	a5,a5,a1
    6820:	0267d733          	divu	a4,a5,t1
    6824:	01089893          	slli	a7,a7,0x10
    6828:	0108d893          	srli	a7,a7,0x10
    682c:	0267f7b3          	remu	a5,a5,t1
    6830:	02c70733          	mul	a4,a4,a2
    6834:	01079513          	slli	a0,a5,0x10
    6838:	00a8e533          	or	a0,a7,a0
    683c:	ece56ee3          	bltu	a0,a4,6718 <__umoddi3+0xc4>
    6840:	40e50533          	sub	a0,a0,a4
    6844:	00d55533          	srl	a0,a0,a3
    6848:	00000593          	li	a1,0
    684c:	00008067          	ret
    6850:	10063793          	sltiu	a5,a2,256
    6854:	0017c793          	xori	a5,a5,1
    6858:	00379793          	slli	a5,a5,0x3
    685c:	e2dff06f          	j	6688 <__umoddi3+0x34>
    6860:	00000693          	li	a3,0
    6864:	00000797          	auipc	a5,0x0
    6868:	62878793          	addi	a5,a5,1576 # 6e8c <__clz_tab>
    686c:	00d787b3          	add	a5,a5,a3
    6870:	0007c783          	lbu	a5,0(a5)
    6874:	00000713          	li	a4,0
    6878:	02000313          	li	t1,32
    687c:	00e787b3          	add	a5,a5,a4
    6880:	40f306b3          	sub	a3,t1,a5
    6884:	f4f30ee3          	beq	t1,a5,67e0 <__umoddi3+0x18c>
    6888:	00d61833          	sll	a6,a2,a3
    688c:	00f5de33          	srl	t3,a1,a5
    6890:	01085313          	srli	t1,a6,0x10
    6894:	026e5eb3          	divu	t4,t3,t1
    6898:	01081613          	slli	a2,a6,0x10
    689c:	00d595b3          	sll	a1,a1,a3
    68a0:	00f55733          	srl	a4,a0,a5
    68a4:	01065613          	srli	a2,a2,0x10
    68a8:	00b76733          	or	a4,a4,a1
    68ac:	01075793          	srli	a5,a4,0x10
    68b0:	00d518b3          	sll	a7,a0,a3
    68b4:	026e7e33          	remu	t3,t3,t1
    68b8:	02ce85b3          	mul	a1,t4,a2
    68bc:	010e1e13          	slli	t3,t3,0x10
    68c0:	01c7e7b3          	or	a5,a5,t3
    68c4:	00b7fa63          	bgeu	a5,a1,68d8 <__umoddi3+0x284>
    68c8:	00f807b3          	add	a5,a6,a5
    68cc:	0107e663          	bltu	a5,a6,68d8 <__umoddi3+0x284>
    68d0:	00b7f463          	bgeu	a5,a1,68d8 <__umoddi3+0x284>
    68d4:	010787b3          	add	a5,a5,a6
    68d8:	40b787b3          	sub	a5,a5,a1
    68dc:	0267d5b3          	divu	a1,a5,t1
    68e0:	01071713          	slli	a4,a4,0x10
    68e4:	01075713          	srli	a4,a4,0x10
    68e8:	0267f7b3          	remu	a5,a5,t1
    68ec:	02c585b3          	mul	a1,a1,a2
    68f0:	01079793          	slli	a5,a5,0x10
    68f4:	00f76733          	or	a4,a4,a5
    68f8:	00b77a63          	bgeu	a4,a1,690c <__umoddi3+0x2b8>
    68fc:	00e80733          	add	a4,a6,a4
    6900:	01076663          	bltu	a4,a6,690c <__umoddi3+0x2b8>
    6904:	00b77463          	bgeu	a4,a1,690c <__umoddi3+0x2b8>
    6908:	01070733          	add	a4,a4,a6
    690c:	40b70733          	sub	a4,a4,a1
    6910:	ee1ff06f          	j	67f0 <__umoddi3+0x19c>
    6914:	1006b793          	sltiu	a5,a3,256
    6918:	0017c793          	xori	a5,a5,1
    691c:	00379793          	slli	a5,a5,0x3
    6920:	00f6d833          	srl	a6,a3,a5
    6924:	00000717          	auipc	a4,0x0
    6928:	56870713          	addi	a4,a4,1384 # 6e8c <__clz_tab>
    692c:	01070733          	add	a4,a4,a6
    6930:	00074703          	lbu	a4,0(a4)
    6934:	02000e13          	li	t3,32
    6938:	00f70733          	add	a4,a4,a5
    693c:	40ee0833          	sub	a6,t3,a4
    6940:	e4ee00e3          	beq	t3,a4,6780 <__umoddi3+0x12c>
    6944:	010696b3          	sll	a3,a3,a6
    6948:	00e658b3          	srl	a7,a2,a4
    694c:	00d8e8b3          	or	a7,a7,a3
    6950:	00e5de33          	srl	t3,a1,a4
    6954:	0108df13          	srli	t5,a7,0x10
    6958:	03ee57b3          	divu	a5,t3,t5
    695c:	01089e93          	slli	t4,a7,0x10
    6960:	010ede93          	srli	t4,t4,0x10
    6964:	00e556b3          	srl	a3,a0,a4
    6968:	01051333          	sll	t1,a0,a6
    696c:	010595b3          	sll	a1,a1,a6
    6970:	00b6e5b3          	or	a1,a3,a1
    6974:	0105d693          	srli	a3,a1,0x10
    6978:	01061633          	sll	a2,a2,a6
    697c:	03ee7e33          	remu	t3,t3,t5
    6980:	02fe8533          	mul	a0,t4,a5
    6984:	010e1e13          	slli	t3,t3,0x10
    6988:	01c6e6b3          	or	a3,a3,t3
    698c:	00a6fe63          	bgeu	a3,a0,69a8 <__umoddi3+0x354>
    6990:	00d886b3          	add	a3,a7,a3
    6994:	fff78e13          	addi	t3,a5,-1
    6998:	1116ec63          	bltu	a3,a7,6ab0 <__umoddi3+0x45c>
    699c:	10a6fa63          	bgeu	a3,a0,6ab0 <__umoddi3+0x45c>
    69a0:	ffe78793          	addi	a5,a5,-2
    69a4:	011686b3          	add	a3,a3,a7
    69a8:	40a686b3          	sub	a3,a3,a0
    69ac:	03e6d533          	divu	a0,a3,t5
    69b0:	01059593          	slli	a1,a1,0x10
    69b4:	0105d593          	srli	a1,a1,0x10
    69b8:	03e6f6b3          	remu	a3,a3,t5
    69bc:	02ae8eb3          	mul	t4,t4,a0
    69c0:	01069693          	slli	a3,a3,0x10
    69c4:	00d5e5b3          	or	a1,a1,a3
    69c8:	01d5fe63          	bgeu	a1,t4,69e4 <__umoddi3+0x390>
    69cc:	00b885b3          	add	a1,a7,a1
    69d0:	fff50693          	addi	a3,a0,-1
    69d4:	0d15ea63          	bltu	a1,a7,6aa8 <__umoddi3+0x454>
    69d8:	0dd5f863          	bgeu	a1,t4,6aa8 <__umoddi3+0x454>
    69dc:	ffe50513          	addi	a0,a0,-2
    69e0:	011585b3          	add	a1,a1,a7
    69e4:	01079693          	slli	a3,a5,0x10
    69e8:	000102b7          	lui	t0,0x10
    69ec:	00a6e6b3          	or	a3,a3,a0
    69f0:	fff28513          	addi	a0,t0,-1 # ffff <game+0x3aa7>
    69f4:	00a6fe33          	and	t3,a3,a0
    69f8:	01065f93          	srli	t6,a2,0x10
    69fc:	0106d693          	srli	a3,a3,0x10
    6a00:	00a67533          	and	a0,a2,a0
    6a04:	02ae0f33          	mul	t5,t3,a0
    6a08:	41d585b3          	sub	a1,a1,t4
    6a0c:	02a68533          	mul	a0,a3,a0
    6a10:	010f5793          	srli	a5,t5,0x10
    6a14:	03fe0e33          	mul	t3,t3,t6
    6a18:	00ae0e33          	add	t3,t3,a0
    6a1c:	01c787b3          	add	a5,a5,t3
    6a20:	03f686b3          	mul	a3,a3,t6
    6a24:	00a7f463          	bgeu	a5,a0,6a2c <__umoddi3+0x3d8>
    6a28:	005686b3          	add	a3,a3,t0
    6a2c:	00010eb7          	lui	t4,0x10
    6a30:	fffe8e93          	addi	t4,t4,-1 # ffff <game+0x3aa7>
    6a34:	01d7f533          	and	a0,a5,t4
    6a38:	0107de13          	srli	t3,a5,0x10
    6a3c:	01051513          	slli	a0,a0,0x10
    6a40:	01df7f33          	and	t5,t5,t4
    6a44:	00de07b3          	add	a5,t3,a3
    6a48:	01e50533          	add	a0,a0,t5
    6a4c:	02f5e863          	bltu	a1,a5,6a7c <__umoddi3+0x428>
    6a50:	02f58463          	beq	a1,a5,6a78 <__umoddi3+0x424>
    6a54:	40a30533          	sub	a0,t1,a0
    6a58:	00a33333          	sltu	t1,t1,a0
    6a5c:	40f585b3          	sub	a1,a1,a5
    6a60:	406585b3          	sub	a1,a1,t1
    6a64:	00e59733          	sll	a4,a1,a4
    6a68:	01055533          	srl	a0,a0,a6
    6a6c:	00a76533          	or	a0,a4,a0
    6a70:	0105d5b3          	srl	a1,a1,a6
    6a74:	00008067          	ret
    6a78:	fca37ee3          	bgeu	t1,a0,6a54 <__umoddi3+0x400>
    6a7c:	40c50633          	sub	a2,a0,a2
    6a80:	00c53533          	sltu	a0,a0,a2
    6a84:	011508b3          	add	a7,a0,a7
    6a88:	411787b3          	sub	a5,a5,a7
    6a8c:	00060513          	mv	a0,a2
    6a90:	fc5ff06f          	j	6a54 <__umoddi3+0x400>
    6a94:	010007b7          	lui	a5,0x1000
    6a98:	02f67463          	bgeu	a2,a5,6ac0 <__umoddi3+0x46c>
    6a9c:	01065693          	srli	a3,a2,0x10
    6aa0:	01000713          	li	a4,16
    6aa4:	d1dff06f          	j	67c0 <__umoddi3+0x16c>
    6aa8:	00068513          	mv	a0,a3
    6aac:	f39ff06f          	j	69e4 <__umoddi3+0x390>
    6ab0:	000e0793          	mv	a5,t3
    6ab4:	ef5ff06f          	j	69a8 <__umoddi3+0x354>
    6ab8:	010787b3          	add	a5,a5,a6
    6abc:	c39ff06f          	j	66f4 <__umoddi3+0xa0>
    6ac0:	01865693          	srli	a3,a2,0x18
    6ac4:	01800713          	li	a4,24
    6ac8:	cf9ff06f          	j	67c0 <__umoddi3+0x16c>
