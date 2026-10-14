
C:\Users\jinch\OneDrive\Competition\FPGA\Engine\build\platform_software\soc_game_live\soc_game_live.elf:     file format elf32-littleriscv


Disassembly of section .init:

00001000 <_start>:
    1000:	00006197          	auipc	gp,0x6
    1004:	6f018193          	addi	gp,gp,1776 # 76f0 <__global_pointer$>

00001008 <init>:
    1008:	0001a117          	auipc	sp,0x1a
    100c:	17810113          	addi	sp,sp,376 # 1b180 <__freertos_irq_stack_top>
    1010:	00006517          	auipc	a0,0x6
    1014:	a3050513          	addi	a0,a0,-1488 # 6a40 <sine>
    1018:	00006597          	auipc	a1,0x6
    101c:	a2858593          	addi	a1,a1,-1496 # 6a40 <sine>
    1020:	82418613          	addi	a2,gp,-2012 # 6f14 <__bss_start>
    1024:	00c5fc63          	bgeu	a1,a2,103c <init+0x34>
    1028:	00052283          	lw	t0,0(a0)
    102c:	0055a023          	sw	t0,0(a1)
    1030:	00450513          	addi	a0,a0,4
    1034:	00458593          	addi	a1,a1,4
    1038:	fec5e8e3          	bltu	a1,a2,1028 <init+0x20>
    103c:	82418513          	addi	a0,gp,-2012 # 6f14 <__bss_start>
    1040:	00019597          	auipc	a1,0x19
    1044:	14058593          	addi	a1,a1,320 # 1a180 <_end>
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
    106c:	1ad0306f          	j	4a18 <game_run>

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
    1224:	345f0f13          	addi	t5,t5,837 # 32474345 <__freertos_irq_stack_top+0x324591c5>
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
    13e4:	03178793          	addi	a5,a5,49 # 44535031 <__freertos_irq_stack_top+0x44519eb1>
    13e8:	0cf51a63          	bne	a0,a5,14bc <display_configure+0xe4>
    13ec:	00482883          	lw	a7,4(a6) # 8004 <records+0x11c>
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
    1518:	0287a703          	lw	a4,40(a5) # 30028 <__freertos_irq_stack_top+0x14ea8>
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
    1730:	ffe88313          	addi	t1,a7,-2 # fffe <game+0x7ec6>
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
    1790:	0dc72683          	lw	a3,220(a4) # 500dc <__freertos_irq_stack_top+0x34f5c>
    1794:	02000793          	li	a5,32
    1798:	ffd00513          	li	a0,-3
    179c:	04f69a63          	bne	a3,a5,17f0 <validate+0x104>
    17a0:	00462783          	lw	a5,4(a2)
    17a4:	fff00513          	li	a0,-1
    17a8:	04079463          	bnez	a5,17f0 <validate+0x104>
    17ac:	00072683          	lw	a3,0(a4)
    17b0:	324747b7          	lui	a5,0x32474
    17b4:	34578793          	addi	a5,a5,837 # 32474345 <__freertos_irq_stack_top+0x324591c5>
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
    1840:	00578793          	addi	a5,a5,5 # 50005 <__freertos_irq_stack_top+0x34e85>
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
    1b14:	fff30313          	addi	t1,t1,-1 # fffffff <__freertos_irq_stack_top+0xffe4e7f>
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
    1bac:	ffe78793          	addi	a5,a5,-2 # fffe <game+0x7ec6>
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
    1d54:	001f0f13          	addi	t5,t5,1 # 50001 <__freertos_irq_stack_top+0x34e81>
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
    1e60:	15478793          	addi	a5,a5,340 # 504c4154 <__freertos_irq_stack_top+0x504a8fd4>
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
    1ee8:	0007a703          	lw	a4,0(a5) # 10000 <game+0x7ec8>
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
    1f3c:	ffe80813          	addi	a6,a6,-2 # fffe <game+0x7ec6>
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
    2018:	0f8040ef          	jal	ra,6110 <__udivdi3>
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
    2160:	00007737          	lui	a4,0x7
    2164:	00169693          	slli	a3,a3,0x1
    2168:	a4070713          	addi	a4,a4,-1472 # 6a40 <sine>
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
    219c:	03475783          	lhu	a5,52(a4) # 12034 <game+0x9efc>
    21a0:	00008837          	lui	a6,0x8
    21a4:	0006d603          	lhu	a2,0(a3)
    21a8:	fff78793          	addi	a5,a5,-1 # ffff <game+0x7ec7>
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
    21f4:	80070713          	addi	a4,a4,-2048 # 8800 <game+0x6c8>
    21f8:	00e787b3          	add	a5,a5,a4
    21fc:	00179793          	slli	a5,a5,0x1
    2200:	00f50533          	add	a0,a0,a5
    2204:	00c51023          	sh	a2,0(a0)
    2208:	00008067          	ret

0000220c <game_init>:
    220c:	000127b7          	lui	a5,0x12
    2210:	00000713          	li	a4,0
    2214:	04878693          	addi	a3,a5,72 # 12048 <game+0x9f10>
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
    224c:	02e79b23          	sh	a4,54(a5) # 12036 <game+0x9efe>
    2250:	000117b7          	lui	a5,0x11
    2254:	00f507b3          	add	a5,a0,a5
    2258:	7ff00713          	li	a4,2047
    225c:	fff00693          	li	a3,-1
    2260:	00e79023          	sh	a4,0(a5) # 11000 <game+0x8ec8>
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
    2298:	06400793          	li	a5,100
    229c:	04f51223          	sh	a5,68(a0)
    22a0:	00008067          	ret

000022a4 <game_spawn>:
    22a4:	ff010113          	addi	sp,sp,-16
    22a8:	00812623          	sw	s0,12(sp)
    22ac:	01014283          	lbu	t0,16(sp)
    22b0:	06078463          	beqz	a5,2318 <game_spawn+0x74>
    22b4:	00586333          	or	t1,a6,t0
    22b8:	00100f93          	li	t6,1
    22bc:	046fee63          	bltu	t6,t1,2318 <game_spawn+0x74>
    22c0:	00300313          	li	t1,3
    22c4:	05136a63          	bltu	t1,a7,2318 <game_spawn+0x74>
    22c8:	00010337          	lui	t1,0x10
    22cc:	00658eb3          	add	t4,a1,t1
    22d0:	0005ce37          	lui	t3,0x5c
    22d4:	05de6263          	bltu	t3,t4,2318 <game_spawn+0x74>
    22d8:	00660333          	add	t1,a2,t1
    22dc:	0004de37          	lui	t3,0x4d
    22e0:	026e6c63          	bltu	t3,t1,2318 <game_spawn+0x74>
    22e4:	00004337          	lui	t1,0x4
    22e8:	00668e33          	add	t3,a3,t1
    22ec:	000083b7          	lui	t2,0x8
    22f0:	03c3e463          	bltu	t2,t3,2318 <game_spawn+0x74>
    22f4:	00670333          	add	t1,a4,t1
    22f8:	0263e063          	bltu	t2,t1,2318 <game_spawn+0x74>
    22fc:	00012eb7          	lui	t4,0x12
    2300:	01d50eb3          	add	t4,a0,t4
    2304:	036ed303          	lhu	t1,54(t4) # 12036 <game+0x9efe>
    2308:	02031063          	bnez	t1,2328 <game_spawn+0x84>
    230c:	020ea783          	lw	a5,32(t4)
    2310:	00178793          	addi	a5,a5,1 # 24001 <__freertos_irq_stack_top+0x8e81>
    2314:	02fea023          	sw	a5,32(t4)
    2318:	fff00513          	li	a0,-1
    231c:	00c12403          	lw	s0,12(sp)
    2320:	01010113          	addi	sp,sp,16
    2324:	00008067          	ret
    2328:	fff30313          	addi	t1,t1,-1 # 3fff <game_export+0x41f>
    232c:	01031313          	slli	t1,t1,0x10
    2330:	00009e37          	lui	t3,0x9
    2334:	01035313          	srli	t1,t1,0x10
    2338:	800e0e13          	addi	t3,t3,-2048 # 8800 <game+0x6c8>
    233c:	026e9b23          	sh	t1,54(t4)
    2340:	01c30333          	add	t1,t1,t3
    2344:	00131313          	slli	t1,t1,0x1
    2348:	00650333          	add	t1,a0,t1
    234c:	00035f03          	lhu	t5,0(t1)
    2350:	00200437          	lui	s0,0x200
    2354:	fff40413          	addi	s0,s0,-1 # 1fffff <__freertos_irq_stack_top+0x1e4e7f>
    2358:	005f1313          	slli	t1,t5,0x5
    235c:	00650333          	add	t1,a0,t1
    2360:	01032e03          	lw	t3,16(t1)
    2364:	00e32623          	sw	a4,12(t1)
    2368:	00b32023          	sw	a1,0(t1)
    236c:	001e0e13          	addi	t3,t3,1
    2370:	028e7e33          	remu	t3,t3,s0
    2374:	00c32223          	sw	a2,4(t1)
    2378:	00d32423          	sw	a3,8(t1)
    237c:	00f31a23          	sh	a5,20(t1)
    2380:	00031b23          	sh	zero,22(t1)
    2384:	01030d23          	sb	a6,26(t1)
    2388:	01130da3          	sb	a7,27(t1)
    238c:	00530e23          	sb	t0,28(t1)
    2390:	00030ea3          	sb	zero,29(t1)
    2394:	01f30f23          	sb	t6,30(t1)
    2398:	01c32823          	sw	t3,16(t1)
    239c:	034ed783          	lhu	a5,52(t4)
    23a0:	00f31c23          	sh	a5,24(t1)
    23a4:	00178713          	addi	a4,a5,1
    23a8:	007787b3          	add	a5,a5,t2
    23ac:	00179793          	slli	a5,a5,0x1
    23b0:	00f50533          	add	a0,a0,a5
    23b4:	01cea783          	lw	a5,28(t4)
    23b8:	02ee9a23          	sh	a4,52(t4)
    23bc:	01e51023          	sh	t5,0(a0)
    23c0:	00178793          	addi	a5,a5,1
    23c4:	00be1513          	slli	a0,t3,0xb
    23c8:	00feae23          	sw	a5,28(t4)
    23cc:	01e56533          	or	a0,a0,t5
    23d0:	f4dff06f          	j	231c <game_spawn+0x78>

000023d4 <emit>:
    23d4:	fd010113          	addi	sp,sp,-48
    23d8:	03212023          	sw	s2,32(sp)
    23dc:	00050913          	mv	s2,a0
    23e0:	04060513          	addi	a0,a2,64
    23e4:	02112623          	sw	ra,44(sp)
    23e8:	02812423          	sw	s0,40(sp)
    23ec:	02912223          	sw	s1,36(sp)
    23f0:	01312e23          	sw	s3,28(sp)
    23f4:	01412c23          	sw	s4,24(sp)
    23f8:	01512a23          	sw	s5,20(sp)
    23fc:	01612823          	sw	s6,16(sp)
    2400:	00078413          	mv	s0,a5
    2404:	00058b13          	mv	s6,a1
    2408:	00060493          	mv	s1,a2
    240c:	00068993          	mv	s3,a3
    2410:	00070a13          	mv	s4,a4
    2414:	d35ff0ef          	jal	ra,2148 <sin8>
    2418:	00050a93          	mv	s5,a0
    241c:	00048513          	mv	a0,s1
    2420:	d29ff0ef          	jal	ra,2148 <sin8>
    2424:	02850733          	mul	a4,a0,s0
    2428:	00012023          	sw	zero,0(sp)
    242c:	0ffb7893          	zext.b	a7,s6
    2430:	008a1613          	slli	a2,s4,0x8
    2434:	00899593          	slli	a1,s3,0x8
    2438:	00090513          	mv	a0,s2
    243c:	00000813          	li	a6,0
    2440:	1e000793          	li	a5,480
    2444:	028a86b3          	mul	a3,s5,s0
    2448:	e5dff0ef          	jal	ra,22a4 <game_spawn>
    244c:	02c12083          	lw	ra,44(sp)
    2450:	02812403          	lw	s0,40(sp)
    2454:	02412483          	lw	s1,36(sp)
    2458:	02012903          	lw	s2,32(sp)
    245c:	01c12983          	lw	s3,28(sp)
    2460:	01812a03          	lw	s4,24(sp)
    2464:	01412a83          	lw	s5,20(sp)
    2468:	01012b03          	lw	s6,16(sp)
    246c:	03010113          	addi	sp,sp,48
    2470:	00008067          	ret

00002474 <game_sweep>:
    2474:	00050813          	mv	a6,a0
    2478:	00a7d663          	bge	a5,a0,2484 <game_sweep+0x10>
    247c:	00000513          	li	a0,0
    2480:	2ec7c863          	blt	a5,a2,2770 <game_sweep+0x2fc>
    2484:	40f008b3          	neg	a7,a5
    2488:	01185663          	bge	a6,a7,2494 <game_sweep+0x20>
    248c:	00000513          	li	a0,0
    2490:	2f164063          	blt	a2,a7,2770 <game_sweep+0x2fc>
    2494:	00b7d663          	bge	a5,a1,24a0 <game_sweep+0x2c>
    2498:	00000513          	li	a0,0
    249c:	2cd7ca63          	blt	a5,a3,2770 <game_sweep+0x2fc>
    24a0:	0115d663          	bge	a1,a7,24ac <game_sweep+0x38>
    24a4:	00000513          	li	a0,0
    24a8:	2d16c463          	blt	a3,a7,2770 <game_sweep+0x2fc>
    24ac:	fe010113          	addi	sp,sp,-32
    24b0:	41060e33          	sub	t3,a2,a6
    24b4:	01212a23          	sw	s2,20(sp)
    24b8:	41f65293          	srai	t0,a2,0x1f
    24bc:	41f85913          	srai	s2,a6,0x1f
    24c0:	01c63533          	sltu	a0,a2,t3
    24c4:	412282b3          	sub	t0,t0,s2
    24c8:	40a282b3          	sub	t0,t0,a0
    24cc:	03c28333          	mul	t1,t0,t3
    24d0:	40b688b3          	sub	a7,a3,a1
    24d4:	00812e23          	sw	s0,28(sp)
    24d8:	41f6d393          	srai	t2,a3,0x1f
    24dc:	41f5d413          	srai	s0,a1,0x1f
    24e0:	0116b533          	sltu	a0,a3,a7
    24e4:	408383b3          	sub	t2,t2,s0
    24e8:	40a383b3          	sub	t2,t2,a0
    24ec:	00912c23          	sw	s1,24(sp)
    24f0:	01312823          	sw	s3,16(sp)
    24f4:	03ce3eb3          	mulhu	t4,t3,t3
    24f8:	00131313          	slli	t1,t1,0x1
    24fc:	01412623          	sw	s4,12(sp)
    2500:	01512423          	sw	s5,8(sp)
    2504:	03138f33          	mul	t5,t2,a7
    2508:	01d30333          	add	t1,t1,t4
    250c:	03ce0533          	mul	a0,t3,t3
    2510:	001f1f13          	slli	t5,t5,0x1
    2514:	0318bfb3          	mulhu	t6,a7,a7
    2518:	03188eb3          	mul	t4,a7,a7
    251c:	01ff0f33          	add	t5,t5,t6
    2520:	01e30333          	add	t1,t1,t5
    2524:	01d50eb3          	add	t4,a0,t4
    2528:	00aeb533          	sltu	a0,t4,a0
    252c:	00650533          	add	a0,a0,t1
    2530:	00aeef33          	or	t5,t4,a0
    2534:	02e70fb3          	mul	t6,a4,a4
    2538:	02f78333          	mul	t1,a5,a5
    253c:	02e73733          	mulhu	a4,a4,a4
    2540:	02f7b7b3          	mulhu	a5,a5,a5
    2544:	060f1663          	bnez	t5,25b0 <game_sweep+0x13c>
    2548:	02b586b3          	mul	a3,a1,a1
    254c:	03080633          	mul	a2,a6,a6
    2550:	030818b3          	mulh	a7,a6,a6
    2554:	00c68633          	add	a2,a3,a2
    2558:	00d636b3          	sltu	a3,a2,a3
    255c:	02b59533          	mulh	a0,a1,a1
    2560:	01150533          	add	a0,a0,a7
    2564:	00a686b3          	add	a3,a3,a0
    2568:	00100893          	li	a7,1
    256c:	00d74663          	blt	a4,a3,2578 <game_sweep+0x104>
    2570:	00e69663          	bne	a3,a4,257c <game_sweep+0x108>
    2574:	00cff463          	bgeu	t6,a2,257c <game_sweep+0x108>
    2578:	00000893          	li	a7,0
    257c:	03080733          	mul	a4,a6,a6
    2580:	00100513          	li	a0,1
    2584:	02b586b3          	mul	a3,a1,a1
    2588:	03081833          	mulh	a6,a6,a6
    258c:	00d706b3          	add	a3,a4,a3
    2590:	00e6b733          	sltu	a4,a3,a4
    2594:	02b595b3          	mulh	a1,a1,a1
    2598:	00b80833          	add	a6,a6,a1
    259c:	01070733          	add	a4,a4,a6
    25a0:	0ce7c263          	blt	a5,a4,2664 <game_sweep+0x1f0>
    25a4:	1af71263          	bne	a4,a5,2748 <game_sweep+0x2d4>
    25a8:	1ad37063          	bgeu	t1,a3,2748 <game_sweep+0x2d4>
    25ac:	0b80006f          	j	2664 <game_sweep+0x1f0>
    25b0:	03028f33          	mul	t5,t0,a6
    25b4:	03c904b3          	mul	s1,s2,t3
    25b8:	03c839b3          	mulhu	s3,a6,t3
    25bc:	01e484b3          	add	s1,s1,t5
    25c0:	01348a33          	add	s4,s1,s3
    25c4:	02b384b3          	mul	s1,t2,a1
    25c8:	031409b3          	mul	s3,s0,a7
    25cc:	03c80f33          	mul	t5,a6,t3
    25d0:	009989b3          	add	s3,s3,s1
    25d4:	0315bab3          	mulhu	s5,a1,a7
    25d8:	031584b3          	mul	s1,a1,a7
    25dc:	015989b3          	add	s3,s3,s5
    25e0:	013a09b3          	add	s3,s4,s3
    25e4:	009f04b3          	add	s1,t5,s1
    25e8:	01e4bf33          	sltu	t5,s1,t5
    25ec:	013f0f33          	add	t5,t5,s3
    25f0:	f40f5ce3          	bgez	t5,2548 <game_sweep+0xd4>
    25f4:	409009b3          	neg	s3,s1
    25f8:	41e00f33          	neg	t5,t5
    25fc:	009034b3          	snez	s1,s1
    2600:	409f0f33          	sub	t5,t5,s1
    2604:	06af4463          	blt	t5,a0,266c <game_sweep+0x1f8>
    2608:	01e51463          	bne	a0,t5,2610 <game_sweep+0x19c>
    260c:	07d9e063          	bltu	s3,t4,266c <game_sweep+0x1f8>
    2610:	02c605b3          	mul	a1,a2,a2
    2614:	02d68533          	mul	a0,a3,a3
    2618:	02c61633          	mulh	a2,a2,a2
    261c:	00a58e33          	add	t3,a1,a0
    2620:	00be3833          	sltu	a6,t3,a1
    2624:	02d696b3          	mulh	a3,a3,a3
    2628:	00d608b3          	add	a7,a2,a3
    262c:	01180833          	add	a6,a6,a7
    2630:	00100893          	li	a7,1
    2634:	01074663          	blt	a4,a6,2640 <game_sweep+0x1cc>
    2638:	00e81663          	bne	a6,a4,2644 <game_sweep+0x1d0>
    263c:	01cff463          	bgeu	t6,t3,2644 <game_sweep+0x1d0>
    2640:	00000893          	li	a7,0
    2644:	00a58733          	add	a4,a1,a0
    2648:	00b735b3          	sltu	a1,a4,a1
    264c:	00d60633          	add	a2,a2,a3
    2650:	00c585b3          	add	a1,a1,a2
    2654:	00100513          	li	a0,1
    2658:	00b7c663          	blt	a5,a1,2664 <game_sweep+0x1f0>
    265c:	0ef59663          	bne	a1,a5,2748 <game_sweep+0x2d4>
    2660:	0ee37463          	bgeu	t1,a4,2748 <game_sweep+0x2d4>
    2664:	00000513          	li	a0,0
    2668:	0e00006f          	j	2748 <game_sweep+0x2d4>
    266c:	031906b3          	mul	a3,s2,a7
    2670:	030383b3          	mul	t2,t2,a6
    2674:	03c40433          	mul	s0,s0,t3
    2678:	00768633          	add	a2,a3,t2
    267c:	02b282b3          	mul	t0,t0,a1
    2680:	03180f33          	mul	t5,a6,a7
    2684:	031834b3          	mulhu	s1,a6,a7
    2688:	005408b3          	add	a7,s0,t0
    268c:	03c58833          	mul	a6,a1,t3
    2690:	00960633          	add	a2,a2,s1
    2694:	03c5be33          	mulhu	t3,a1,t3
    2698:	410f05b3          	sub	a1,t5,a6
    269c:	00bf3933          	sltu	s2,t5,a1
    26a0:	01c888b3          	add	a7,a7,t3
    26a4:	41160633          	sub	a2,a2,a7
    26a8:	41260633          	sub	a2,a2,s2
    26ac:	02b60633          	mul	a2,a2,a1
    26b0:	00100893          	li	a7,1
    26b4:	02b58933          	mul	s2,a1,a1
    26b8:	00161613          	slli	a2,a2,0x1
    26bc:	02b5b5b3          	mulhu	a1,a1,a1
    26c0:	03d70733          	mul	a4,a4,t4
    26c4:	00b60633          	add	a2,a2,a1
    26c8:	03f505b3          	mul	a1,a0,t6
    26cc:	00e58733          	add	a4,a1,a4
    26d0:	03fe85b3          	mul	a1,t4,t6
    26d4:	03febfb3          	mulhu	t6,t4,t6
    26d8:	01f70733          	add	a4,a4,t6
    26dc:	00c74663          	blt	a4,a2,26e8 <game_sweep+0x274>
    26e0:	00e61663          	bne	a2,a4,26ec <game_sweep+0x278>
    26e4:	0125f463          	bgeu	a1,s2,26ec <game_sweep+0x278>
    26e8:	00000893          	li	a7,0
    26ec:	03d787b3          	mul	a5,a5,t4
    26f0:	00768733          	add	a4,a3,t2
    26f4:	00540433          	add	s0,s0,t0
    26f8:	410f06b3          	sub	a3,t5,a6
    26fc:	00970733          	add	a4,a4,s1
    2700:	01c40433          	add	s0,s0,t3
    2704:	00df3f33          	sltu	t5,t5,a3
    2708:	40870733          	sub	a4,a4,s0
    270c:	41e70733          	sub	a4,a4,t5
    2710:	02650533          	mul	a0,a0,t1
    2714:	02d70733          	mul	a4,a4,a3
    2718:	00f50533          	add	a0,a0,a5
    271c:	02d68633          	mul	a2,a3,a3
    2720:	00171713          	slli	a4,a4,0x1
    2724:	02d6b6b3          	mulhu	a3,a3,a3
    2728:	026e87b3          	mul	a5,t4,t1
    272c:	00d70733          	add	a4,a4,a3
    2730:	026ebeb3          	mulhu	t4,t4,t1
    2734:	01d50eb3          	add	t4,a0,t4
    2738:	00100513          	li	a0,1
    273c:	f2eec4e3          	blt	t4,a4,2664 <game_sweep+0x1f0>
    2740:	01d71463          	bne	a4,t4,2748 <game_sweep+0x2d4>
    2744:	f2c7e0e3          	bltu	a5,a2,2664 <game_sweep+0x1f0>
    2748:	01c12403          	lw	s0,28(sp)
    274c:	00151513          	slli	a0,a0,0x1
    2750:	01812483          	lw	s1,24(sp)
    2754:	01412903          	lw	s2,20(sp)
    2758:	01012983          	lw	s3,16(sp)
    275c:	00c12a03          	lw	s4,12(sp)
    2760:	00812a83          	lw	s5,8(sp)
    2764:	01156533          	or	a0,a0,a7
    2768:	02010113          	addi	sp,sp,32
    276c:	00008067          	ret
    2770:	00008067          	ret

00002774 <game_step_events>:
    2774:	f9010113          	addi	sp,sp,-112
    2778:	06812423          	sw	s0,104(sp)
    277c:	06912223          	sw	s1,100(sp)
    2780:	05312e23          	sw	s3,92(sp)
    2784:	05412c23          	sw	s4,88(sp)
    2788:	05612823          	sw	s6,80(sp)
    278c:	06112623          	sw	ra,108(sp)
    2790:	07212023          	sw	s2,96(sp)
    2794:	05512a23          	sw	s5,84(sp)
    2798:	05712623          	sw	s7,76(sp)
    279c:	05812423          	sw	s8,72(sp)
    27a0:	05912223          	sw	s9,68(sp)
    27a4:	05a12023          	sw	s10,64(sp)
    27a8:	03b12e23          	sw	s11,60(sp)
    27ac:	00012c23          	sw	zero,24(sp)
    27b0:	00050413          	mv	s0,a0
    27b4:	00058a13          	mv	s4,a1
    27b8:	00060b13          	mv	s6,a2
    27bc:	00068493          	mv	s1,a3
    27c0:	00070993          	mv	s3,a4
    27c4:	00068663          	beqz	a3,27d0 <game_step_events+0x5c>
    27c8:	000680e7          	jalr	a3
    27cc:	00a12c23          	sw	a0,24(sp)
    27d0:	00012ab7          	lui	s5,0x12
    27d4:	01540ab3          	add	s5,s0,s5
    27d8:	008aa783          	lw	a5,8(s5) # 12008 <game+0x9ed0>
    27dc:	014aa823          	sw	s4,16(s5)
    27e0:	100b7913          	andi	s2,s6,256
    27e4:	00178793          	addi	a5,a5,1
    27e8:	00faa423          	sw	a5,8(s5)
    27ec:	08090663          	beqz	s2,2878 <game_step_events+0x104>
    27f0:	044adb03          	lhu	s6,68(s5)
    27f4:	046ac903          	lbu	s2,70(s5)
    27f8:	000aa583          	lw	a1,0(s5)
    27fc:	00040513          	mv	a0,s0
    2800:	a0dff0ef          	jal	ra,220c <game_init>
    2804:	014aa823          	sw	s4,16(s5)
    2808:	056a9223          	sh	s6,68(s5)
    280c:	052a8323          	sb	s2,70(s5)
    2810:	00000913          	li	s2,0
    2814:	00000a13          	li	s4,0
    2818:	02098263          	beqz	s3,283c <game_step_events+0xc8>
    281c:	0149a223          	sw	s4,4(s3)
    2820:	0129a423          	sw	s2,8(s3)
    2824:	00000513          	li	a0,0
    2828:	00048863          	beqz	s1,2838 <game_step_events+0xc4>
    282c:	000480e7          	jalr	s1
    2830:	01812783          	lw	a5,24(sp)
    2834:	40f50533          	sub	a0,a0,a5
    2838:	00a9a023          	sw	a0,0(s3)
    283c:	06c12083          	lw	ra,108(sp)
    2840:	06812403          	lw	s0,104(sp)
    2844:	06412483          	lw	s1,100(sp)
    2848:	06012903          	lw	s2,96(sp)
    284c:	05c12983          	lw	s3,92(sp)
    2850:	05812a03          	lw	s4,88(sp)
    2854:	05412a83          	lw	s5,84(sp)
    2858:	05012b03          	lw	s6,80(sp)
    285c:	04c12b83          	lw	s7,76(sp)
    2860:	04812c03          	lw	s8,72(sp)
    2864:	04412c83          	lw	s9,68(sp)
    2868:	04012d03          	lw	s10,64(sp)
    286c:	03c12d83          	lw	s11,60(sp)
    2870:	07010113          	addi	sp,sp,112
    2874:	00008067          	ret
    2878:	080b7793          	andi	a5,s6,128
    287c:	00078c63          	beqz	a5,2894 <game_step_events+0x120>
    2880:	043ac783          	lbu	a5,67(s5)
    2884:	00079863          	bnez	a5,2894 <game_step_events+0x120>
    2888:	042ac783          	lbu	a5,66(s5)
    288c:	0017c793          	xori	a5,a5,1
    2890:	04fa8123          	sb	a5,66(s5)
    2894:	000127b7          	lui	a5,0x12
    2898:	00f407b3          	add	a5,s0,a5
    289c:	0427c703          	lbu	a4,66(a5) # 12042 <game+0x9f0a>
    28a0:	f60718e3          	bnez	a4,2810 <game_step_events+0x9c>
    28a4:	0437c683          	lbu	a3,67(a5)
    28a8:	00100713          	li	a4,1
    28ac:	f6e682e3          	beq	a3,a4,2810 <game_step_events+0x9c>
    28b0:	02c7a703          	lw	a4,44(a5)
    28b4:	0307a783          	lw	a5,48(a5)
    28b8:	003a5693          	srli	a3,s4,0x3
    28bc:	02e12023          	sw	a4,32(sp)
    28c0:	001a5713          	srli	a4,s4,0x1
    28c4:	02f12223          	sw	a5,36(sp)
    28c8:	00177713          	andi	a4,a4,1
    28cc:	001a7793          	andi	a5,s4,1
    28d0:	40f70733          	sub	a4,a4,a5
    28d4:	002a5793          	srli	a5,s4,0x2
    28d8:	0017f793          	andi	a5,a5,1
    28dc:	0016f693          	andi	a3,a3,1
    28e0:	010a7613          	andi	a2,s4,16
    28e4:	40f686b3          	sub	a3,a3,a5
    28e8:	20000793          	li	a5,512
    28ec:	00061463          	bnez	a2,28f4 <game_step_events+0x180>
    28f0:	60000793          	li	a5,1536
    28f4:	00070a63          	beqz	a4,2908 <game_step_events+0x194>
    28f8:	00068863          	beqz	a3,2908 <game_step_events+0x194>
    28fc:	0b500613          	li	a2,181
    2900:	02c787b3          	mul	a5,a5,a2
    2904:	4087d793          	srai	a5,a5,0x8
    2908:	02e78733          	mul	a4,a5,a4
    290c:	02012583          	lw	a1,32(sp)
    2910:	00012637          	lui	a2,0x12
    2914:	00c40633          	add	a2,s0,a2
    2918:	00b70733          	add	a4,a4,a1
    291c:	0003b5b7          	lui	a1,0x3b
    2920:	00e5d463          	bge	a1,a4,2928 <game_step_events+0x1b4>
    2924:	0003b737          	lui	a4,0x3b
    2928:	000015b7          	lui	a1,0x1
    292c:	00b75463          	bge	a4,a1,2934 <game_step_events+0x1c0>
    2930:	00001737          	lui	a4,0x1
    2934:	02d787b3          	mul	a5,a5,a3
    2938:	02412683          	lw	a3,36(sp)
    293c:	02e62623          	sw	a4,44(a2) # 1202c <game+0x9ef4>
    2940:	00012737          	lui	a4,0x12
    2944:	00e40733          	add	a4,s0,a4
    2948:	00d787b3          	add	a5,a5,a3
    294c:	0002c6b7          	lui	a3,0x2c
    2950:	00f6d463          	bge	a3,a5,2958 <game_step_events+0x1e4>
    2954:	0002c7b7          	lui	a5,0x2c
    2958:	000016b7          	lui	a3,0x1
    295c:	00d7d463          	bge	a5,a3,2964 <game_step_events+0x1f0>
    2960:	000017b7          	lui	a5,0x1
    2964:	02f72823          	sw	a5,48(a4) # 12030 <game+0x9ef8>
    2968:	000127b7          	lui	a5,0x12
    296c:	00f407b3          	add	a5,s0,a5
    2970:	0387d703          	lhu	a4,56(a5) # 12038 <game+0x9f00>
    2974:	00070663          	beqz	a4,2980 <game_step_events+0x20c>
    2978:	fff70713          	addi	a4,a4,-1
    297c:	02e79c23          	sh	a4,56(a5)
    2980:	040b7b13          	andi	s6,s6,64
    2984:	100b1463          	bnez	s6,2a8c <game_step_events+0x318>
    2988:	00000a93          	li	s5,0
    298c:	00048663          	beqz	s1,2998 <game_step_events+0x224>
    2990:	000480e7          	jalr	s1
    2994:	00050a93          	mv	s5,a0
    2998:	000127b7          	lui	a5,0x12
    299c:	00f407b3          	add	a5,s0,a5
    29a0:	03e7d703          	lhu	a4,62(a5) # 1203e <game+0x9f06>
    29a4:	00c7ac03          	lw	s8,12(a5)
    29a8:	0447db83          	lhu	s7,68(a5)
    29ac:	14070a63          	beqz	a4,2b00 <game_step_events+0x38c>
    29b0:	fff70713          	addi	a4,a4,-1
    29b4:	01071713          	slli	a4,a4,0x10
    29b8:	01075713          	srli	a4,a4,0x10
    29bc:	02e79f23          	sh	a4,62(a5)
    29c0:	00071663          	bnez	a4,29cc <game_step_events+0x258>
    29c4:	02800713          	li	a4,40
    29c8:	02e79e23          	sh	a4,60(a5)
    29cc:	000127b7          	lui	a5,0x12
    29d0:	00f407b3          	add	a5,s0,a5
    29d4:	03a7d703          	lhu	a4,58(a5) # 1203a <game+0x9f02>
    29d8:	00070663          	beqz	a4,29e4 <game_step_events+0x270>
    29dc:	fff70713          	addi	a4,a4,-1
    29e0:	02e79d23          	sh	a4,58(a5)
    29e4:	020a7a13          	andi	s4,s4,32
    29e8:	040a0663          	beqz	s4,2a34 <game_step_events+0x2c0>
    29ec:	00012a37          	lui	s4,0x12
    29f0:	01440a33          	add	s4,s0,s4
    29f4:	03aa5783          	lhu	a5,58(s4) # 1203a <game+0x9f02>
    29f8:	02079e63          	bnez	a5,2a34 <game_step_events+0x2c0>
    29fc:	030a2583          	lw	a1,48(s4)
    2a00:	fffff637          	lui	a2,0xfffff
    2a04:	00012023          	sw	zero,0(sp)
    2a08:	40060713          	addi	a4,a2,1024 # fffff400 <__freertos_irq_stack_top+0xfffe4280>
    2a0c:	00b60633          	add	a2,a2,a1
    2a10:	02ca2583          	lw	a1,44(s4)
    2a14:	05a00793          	li	a5,90
    2a18:	00000893          	li	a7,0
    2a1c:	00100813          	li	a6,1
    2a20:	00000693          	li	a3,0
    2a24:	00040513          	mv	a0,s0
    2a28:	87dff0ef          	jal	ra,22a4 <game_spawn>
    2a2c:	00600793          	li	a5,6
    2a30:	02fa1d23          	sh	a5,58(s4)
    2a34:	26048263          	beqz	s1,2c98 <game_step_events+0x524>
    2a38:	000480e7          	jalr	s1
    2a3c:	41550a33          	sub	s4,a0,s5
    2a40:	000480e7          	jalr	s1
    2a44:	00a12e23          	sw	a0,28(sp)
    2a48:	00012837          	lui	a6,0x12
    2a4c:	00000a93          	li	s5,0
    2a50:	01040cb3          	add	s9,s0,a6
    2a54:	00002bb7          	lui	s7,0x2
    2a58:	00040c37          	lui	s8,0x40
    2a5c:	034cd783          	lhu	a5,52(s9)
    2a60:	24fae263          	bltu	s5,a5,2ca4 <game_step_events+0x530>
    2a64:	00048863          	beqz	s1,2a74 <game_step_events+0x300>
    2a68:	000480e7          	jalr	s1
    2a6c:	01c12783          	lw	a5,28(sp)
    2a70:	40f50933          	sub	s2,a0,a5
    2a74:	000127b7          	lui	a5,0x12
    2a78:	00f407b3          	add	a5,s0,a5
    2a7c:	00c7a703          	lw	a4,12(a5) # 1200c <game+0x9ed4>
    2a80:	00170713          	addi	a4,a4,1
    2a84:	00e7a623          	sw	a4,12(a5)
    2a88:	d91ff06f          	j	2818 <game_step_events+0xa4>
    2a8c:	00012ab7          	lui	s5,0x12
    2a90:	01540ab3          	add	s5,s0,s5
    2a94:	041ac783          	lbu	a5,65(s5) # 12041 <game+0x9f09>
    2a98:	ee0788e3          	beqz	a5,2988 <game_step_events+0x214>
    2a9c:	fff78793          	addi	a5,a5,-1
    2aa0:	04fa80a3          	sb	a5,65(s5)
    2aa4:	07800793          	li	a5,120
    2aa8:	02fa9c23          	sh	a5,56(s5)
    2aac:	00000b13          	li	s6,0
    2ab0:	00008bb7          	lui	s7,0x8
    2ab4:	034ad783          	lhu	a5,52(s5)
    2ab8:	ecfb78e3          	bgeu	s6,a5,2988 <game_step_events+0x214>
    2abc:	017b07b3          	add	a5,s6,s7
    2ac0:	00179793          	slli	a5,a5,0x1
    2ac4:	00f407b3          	add	a5,s0,a5
    2ac8:	0007d783          	lhu	a5,0(a5)
    2acc:	00579793          	slli	a5,a5,0x5
    2ad0:	00f407b3          	add	a5,s0,a5
    2ad4:	01a7c783          	lbu	a5,26(a5)
    2ad8:	02079063          	bnez	a5,2af8 <game_step_events+0x384>
    2adc:	000b0593          	mv	a1,s6
    2ae0:	00040513          	mv	a0,s0
    2ae4:	ea0ff0ef          	jal	ra,2184 <remove_at>
    2ae8:	014aa783          	lw	a5,20(s5)
    2aec:	00a78793          	addi	a5,a5,10
    2af0:	00faaa23          	sw	a5,20(s5)
    2af4:	fc1ff06f          	j	2ab4 <game_step_events+0x340>
    2af8:	001b0b13          	addi	s6,s6,1
    2afc:	fb9ff06f          	j	2ab4 <game_step_events+0x340>
    2b00:	000027b7          	lui	a5,0x2
    2b04:	90078793          	addi	a5,a5,-1792 # 1900 <engine_frame_submit+0x4>
    2b08:	0177f463          	bgeu	a5,s7,2b10 <game_step_events+0x39c>
    2b0c:	00078b93          	mv	s7,a5
    2b10:	06400793          	li	a5,100
    2b14:	00fbf463          	bgeu	s7,a5,2b1c <game_step_events+0x3a8>
    2b18:	06400b93          	li	s7,100
    2b1c:	01e00b13          	li	s6,30
    2b20:	036c7b33          	remu	s6,s8,s6
    2b24:	0c0b0663          	beqz	s6,2bf0 <game_step_events+0x47c>
    2b28:	03c00b13          	li	s6,60
    2b2c:	036c7b33          	remu	s6,s8,s6
    2b30:	120b0063          	beqz	s6,2c50 <game_step_events+0x4dc>
    2b34:	05a00d93          	li	s11,90
    2b38:	03bc7db3          	remu	s11,s8,s11
    2b3c:	060d9463          	bnez	s11,2ba4 <game_step_events+0x430>
    2b40:	00012737          	lui	a4,0x12
    2b44:	00e40733          	add	a4,s0,a4
    2b48:	00472783          	lw	a5,4(a4) # 12004 <game+0x9ecc>
    2b4c:	004b9813          	slli	a6,s7,0x4
    2b50:	00d79693          	slli	a3,a5,0xd
    2b54:	00d7c7b3          	xor	a5,a5,a3
    2b58:	0117d693          	srli	a3,a5,0x11
    2b5c:	00d7c7b3          	xor	a5,a5,a3
    2b60:	00579693          	slli	a3,a5,0x5
    2b64:	00d7c7b3          	xor	a5,a5,a3
    2b68:	00f72223          	sw	a5,4(a4)
    2b6c:	0ff7fb13          	zext.b	s6,a5
    2b70:	06400793          	li	a5,100
    2b74:	02f85cb3          	divu	s9,a6,a5
    2b78:	008d9613          	slli	a2,s11,0x8
    2b7c:	00200793          	li	a5,2
    2b80:	0a000713          	li	a4,160
    2b84:	1e000693          	li	a3,480
    2b88:	00200593          	li	a1,2
    2b8c:	00040513          	mv	a0,s0
    2b90:	001d8d93          	addi	s11,s11,1
    2b94:	03965633          	divu	a2,a2,s9
    2b98:	01660633          	add	a2,a2,s6
    2b9c:	839ff0ef          	jal	ra,23d4 <emit>
    2ba0:	fdbc9ce3          	bne	s9,s11,2b78 <game_step_events+0x404>
    2ba4:	00600b13          	li	s6,6
    2ba8:	036c7b33          	remu	s6,s8,s6
    2bac:	e20b10e3          	bnez	s6,29cc <game_step_events+0x258>
    2bb0:	06400793          	li	a5,100
    2bb4:	02fbdbb3          	divu	s7,s7,a5
    2bb8:	00500793          	li	a5,5
    2bbc:	02fc0c33          	mul	s8,s8,a5
    2bc0:	008b1613          	slli	a2,s6,0x8
    2bc4:	00300793          	li	a5,3
    2bc8:	09000713          	li	a4,144
    2bcc:	1e000693          	li	a3,480
    2bd0:	00300593          	li	a1,3
    2bd4:	00040513          	mv	a0,s0
    2bd8:	001b0b13          	addi	s6,s6,1
    2bdc:	03765633          	divu	a2,a2,s7
    2be0:	01860633          	add	a2,a2,s8
    2be4:	ff0ff0ef          	jal	ra,23d4 <emit>
    2be8:	fd7b1ce3          	bne	s6,s7,2bc0 <game_step_events+0x44c>
    2bec:	de1ff06f          	j	29cc <game_step_events+0x258>
    2bf0:	06400813          	li	a6,100
    2bf4:	030bdcb3          	divu	s9,s7,a6
    2bf8:	00012db7          	lui	s11,0x12
    2bfc:	01b40db3          	add	s11,s0,s11
    2c00:	0f100d13          	li	s10,241
    2c04:	004da683          	lw	a3,4(s11) # 12004 <game+0x9ecc>
    2c08:	06000713          	li	a4,96
    2c0c:	04000613          	li	a2,64
    2c10:	00d69793          	slli	a5,a3,0xd
    2c14:	00f6c6b3          	xor	a3,a3,a5
    2c18:	0116d793          	srli	a5,a3,0x11
    2c1c:	00f6c6b3          	xor	a3,a3,a5
    2c20:	00569793          	slli	a5,a3,0x5
    2c24:	00f6c6b3          	xor	a3,a3,a5
    2c28:	00dda223          	sw	a3,4(s11)
    2c2c:	00400793          	li	a5,4
    2c30:	00000593          	li	a1,0
    2c34:	00040513          	mv	a0,s0
    2c38:	001b0b13          	addi	s6,s6,1
    2c3c:	03a6f6b3          	remu	a3,a3,s10
    2c40:	16868693          	addi	a3,a3,360 # 1168 <engine_queue_space+0x4>
    2c44:	f90ff0ef          	jal	ra,23d4 <emit>
    2c48:	fb9b1ee3          	bne	s6,s9,2c04 <game_step_events+0x490>
    2c4c:	eddff06f          	j	2b28 <game_step_events+0x3b4>
    2c50:	00700d93          	li	s11,7
    2c54:	03bb8db3          	mul	s11,s7,s11
    2c58:	06400793          	li	a5,100
    2c5c:	03000d13          	li	s10,48
    2c60:	02fdddb3          	divu	s11,s11,a5
    2c64:	fffd8c93          	addi	s9,s11,-1
    2c68:	03ab0633          	mul	a2,s6,s10
    2c6c:	00300793          	li	a5,3
    2c70:	07000713          	li	a4,112
    2c74:	1e000693          	li	a3,480
    2c78:	00100593          	li	a1,1
    2c7c:	00040513          	mv	a0,s0
    2c80:	001b0b13          	addi	s6,s6,1
    2c84:	03965633          	divu	a2,a2,s9
    2c88:	02860613          	addi	a2,a2,40
    2c8c:	f48ff0ef          	jal	ra,23d4 <emit>
    2c90:	fdbb1ce3          	bne	s6,s11,2c68 <game_step_events+0x4f4>
    2c94:	ea1ff06f          	j	2b34 <game_step_events+0x3c0>
    2c98:	00000a13          	li	s4,0
    2c9c:	00012e23          	sw	zero,28(sp)
    2ca0:	da9ff06f          	j	2a48 <game_step_events+0x2d4>
    2ca4:	000087b7          	lui	a5,0x8
    2ca8:	00fa87b3          	add	a5,s5,a5
    2cac:	00179793          	slli	a5,a5,0x1
    2cb0:	00f407b3          	add	a5,s0,a5
    2cb4:	0007d303          	lhu	t1,0(a5) # 8000 <records+0x118>
    2cb8:	00100693          	li	a3,1
    2cbc:	00531b13          	slli	s6,t1,0x5
    2cc0:	016407b3          	add	a5,s0,s6
    2cc4:	01c7c703          	lbu	a4,28(a5)
    2cc8:	0007a503          	lw	a0,0(a5)
    2ccc:	0047a583          	lw	a1,4(a5)
    2cd0:	00e12a23          	sw	a4,20(sp)
    2cd4:	02d71463          	bne	a4,a3,2cfc <game_step_events+0x588>
    2cd8:	0167d703          	lhu	a4,22(a5)
    2cdc:	01e00693          	li	a3,30
    2ce0:	00d71e63          	bne	a4,a3,2cfc <game_step_events+0x588>
    2ce4:	00c7a703          	lw	a4,12(a5)
    2ce8:	0087a683          	lw	a3,8(a5)
    2cec:	40e00733          	neg	a4,a4
    2cf0:	40d006b3          	neg	a3,a3
    2cf4:	00d7a423          	sw	a3,8(a5)
    2cf8:	00e7a623          	sw	a4,12(a5)
    2cfc:	0087ae03          	lw	t3,8(a5)
    2d00:	00c7a883          	lw	a7,12(a5)
    2d04:	01c50db3          	add	s11,a0,t3
    2d08:	01158d33          	add	s10,a1,a7
    2d0c:	01b7a023          	sw	s11,0(a5)
    2d10:	01a7a223          	sw	s10,4(a5)
    2d14:	016407b3          	add	a5,s0,s6
    2d18:	0167d703          	lhu	a4,22(a5)
    2d1c:	017d8f33          	add	t5,s11,s7
    2d20:	00170713          	addi	a4,a4,1
    2d24:	00e79b23          	sh	a4,22(a5)
    2d28:	01a7c783          	lbu	a5,26(a5)
    2d2c:	12079863          	bnez	a5,2e5c <game_step_events+0x6e8>
    2d30:	02412803          	lw	a6,36(sp)
    2d34:	030ca683          	lw	a3,48(s9)
    2d38:	02cca603          	lw	a2,44(s9)
    2d3c:	410585b3          	sub	a1,a1,a6
    2d40:	02012803          	lw	a6,32(sp)
    2d44:	800b8793          	addi	a5,s7,-2048 # 7800 <__global_pointer$+0x110>
    2d48:	70000713          	li	a4,1792
    2d4c:	40dd06b3          	sub	a3,s10,a3
    2d50:	40cd8633          	sub	a2,s11,a2
    2d54:	41050533          	sub	a0,a0,a6
    2d58:	03e12423          	sw	t5,40(sp)
    2d5c:	f18ff0ef          	jal	ra,2474 <game_sweep>
    2d60:	00157793          	andi	a5,a0,1
    2d64:	02812f03          	lw	t5,40(sp)
    2d68:	04078a63          	beqz	a5,2dbc <game_step_events+0x648>
    2d6c:	038cd783          	lhu	a5,56(s9)
    2d70:	04079663          	bnez	a5,2dbc <game_step_events+0x648>
    2d74:	046cc783          	lbu	a5,70(s9)
    2d78:	04079263          	bnez	a5,2dbc <game_step_events+0x648>
    2d7c:	024ca783          	lw	a5,36(s9)
    2d80:	07800713          	li	a4,120
    2d84:	02ec9c23          	sh	a4,56(s9)
    2d88:	00178793          	addi	a5,a5,1
    2d8c:	02fca223          	sw	a5,36(s9)
    2d90:	040cc783          	lbu	a5,64(s9)
    2d94:	fff78793          	addi	a5,a5,-1
    2d98:	0ff7f793          	zext.b	a5,a5
    2d9c:	04fc8023          	sb	a5,64(s9)
    2da0:	00079663          	bnez	a5,2dac <game_step_events+0x638>
    2da4:	00100793          	li	a5,1
    2da8:	04fc81a3          	sb	a5,67(s9)
    2dac:	000a8593          	mv	a1,s5
    2db0:	00040513          	mv	a0,s0
    2db4:	bd0ff0ef          	jal	ra,2184 <remove_at>
    2db8:	ca5ff06f          	j	2a5c <game_step_events+0x2e8>
    2dbc:	00357513          	andi	a0,a0,3
    2dc0:	00200793          	li	a5,2
    2dc4:	02f50663          	beq	a0,a5,2df0 <game_step_events+0x67c>
    2dc8:	03ec7e63          	bgeu	s8,t5,2e04 <game_step_events+0x690>
    2dcc:	000107b7          	lui	a5,0x10
    2dd0:	00fd8e33          	add	t3,s11,a5
    2dd4:	0005c7b7          	lui	a5,0x5c
    2dd8:	0dc7fe63          	bgeu	a5,t3,2eb4 <game_step_events+0x740>
    2ddc:	01640333          	add	t1,s0,s6
    2de0:	01435783          	lhu	a5,20(t1)
    2de4:	fff78793          	addi	a5,a5,-1 # 5bfff <__freertos_irq_stack_top+0x40e7f>
    2de8:	00f31a23          	sh	a5,20(t1)
    2dec:	fc1ff06f          	j	2dac <game_step_events+0x638>
    2df0:	016407b3          	add	a5,s0,s6
    2df4:	01d7c703          	lbu	a4,29(a5)
    2df8:	02070c63          	beqz	a4,2e30 <game_step_events+0x6bc>
    2dfc:	000407b7          	lui	a5,0x40
    2e00:	0be7e263          	bltu	a5,t5,2ea4 <game_step_events+0x730>
    2e04:	ffffe7b7          	lui	a5,0xffffe
    2e08:	12fd4463          	blt	s10,a5,2f30 <game_step_events+0x7bc>
    2e0c:	0002f7b7          	lui	a5,0x2f
    2e10:	0ba7c663          	blt	a5,s10,2ebc <game_step_events+0x748>
    2e14:	01640333          	add	t1,s0,s6
    2e18:	01435783          	lhu	a5,20(t1)
    2e1c:	fff78793          	addi	a5,a5,-1 # 2efff <__freertos_irq_stack_top+0x13e7f>
    2e20:	01079793          	slli	a5,a5,0x10
    2e24:	0107d793          	srli	a5,a5,0x10
    2e28:	00f31a23          	sh	a5,20(t1)
    2e2c:	0b80006f          	j	2ee4 <game_step_events+0x770>
    2e30:	00100713          	li	a4,1
    2e34:	00e78ea3          	sb	a4,29(a5)
    2e38:	000127b7          	lui	a5,0x12
    2e3c:	00f407b3          	add	a5,s0,a5
    2e40:	0187a703          	lw	a4,24(a5) # 12018 <game+0x9ee0>
    2e44:	00170713          	addi	a4,a4,1
    2e48:	00e7ac23          	sw	a4,24(a5)
    2e4c:	0147a703          	lw	a4,20(a5)
    2e50:	00a70713          	addi	a4,a4,10
    2e54:	00e7aa23          	sw	a4,20(a5)
    2e58:	fa5ff06f          	j	2dfc <game_step_events+0x688>
    2e5c:	03ccde83          	lhu	t4,60(s9)
    2e60:	03d12623          	sw	t4,44(sp)
    2e64:	f60e82e3          	beqz	t4,2dc8 <game_step_events+0x654>
    2e68:	00002737          	lui	a4,0x2
    2e6c:	ffffa2b7          	lui	t0,0xffffa
    2e70:	fffe2fb7          	lui	t6,0xfffe2
    2e74:	f0070793          	addi	a5,a4,-256 # 1f00 <platform_perf_clear>
    2e78:	00078713          	mv	a4,a5
    2e7c:	005d06b3          	add	a3,s10,t0
    2e80:	01fd8633          	add	a2,s11,t6
    2e84:	005585b3          	add	a1,a1,t0
    2e88:	01f50533          	add	a0,a0,t6
    2e8c:	03e12423          	sw	t5,40(sp)
    2e90:	de4ff0ef          	jal	ra,2474 <game_sweep>
    2e94:	02c12e83          	lw	t4,44(sp)
    2e98:	04051c63          	bnez	a0,2ef0 <game_step_events+0x77c>
    2e9c:	02812f03          	lw	t5,40(sp)
    2ea0:	f7ec72e3          	bgeu	s8,t5,2e04 <game_step_events+0x690>
    2ea4:	000107b7          	lui	a5,0x10
    2ea8:	00fd87b3          	add	a5,s11,a5
    2eac:	0005c737          	lui	a4,0x5c
    2eb0:	f2f766e3          	bltu	a4,a5,2ddc <game_step_events+0x668>
    2eb4:	ffff07b7          	lui	a5,0xffff0
    2eb8:	f2fd42e3          	blt	s10,a5,2ddc <game_step_events+0x668>
    2ebc:	0003d7b7          	lui	a5,0x3d
    2ec0:	f1a7cee3          	blt	a5,s10,2ddc <game_step_events+0x668>
    2ec4:	01640333          	add	t1,s0,s6
    2ec8:	01435783          	lhu	a5,20(t1)
    2ecc:	fff78793          	addi	a5,a5,-1 # 3cfff <__freertos_irq_stack_top+0x21e7f>
    2ed0:	01079793          	slli	a5,a5,0x10
    2ed4:	0107d793          	srli	a5,a5,0x10
    2ed8:	00f31a23          	sh	a5,20(t1)
    2edc:	ec0788e3          	beqz	a5,2dac <game_step_events+0x638>
    2ee0:	01412783          	lw	a5,20(sp)
    2ee4:	ec0784e3          	beqz	a5,2dac <game_step_events+0x638>
    2ee8:	001a8a93          	addi	s5,s5,1
    2eec:	b71ff06f          	j	2a5c <game_step_events+0x2e8>
    2ef0:	014ca783          	lw	a5,20(s9)
    2ef4:	fffe8e93          	addi	t4,t4,-1
    2ef8:	010e9e93          	slli	t4,t4,0x10
    2efc:	06478713          	addi	a4,a5,100
    2f00:	010ede93          	srli	t4,t4,0x10
    2f04:	00ecaa23          	sw	a4,20(s9)
    2f08:	03dc9e23          	sh	t4,60(s9)
    2f0c:	ea0e90e3          	bnez	t4,2dac <game_step_events+0x638>
    2f10:	028ca703          	lw	a4,40(s9)
    2f14:	44c78793          	addi	a5,a5,1100
    2f18:	00fcaa23          	sw	a5,20(s9)
    2f1c:	00170713          	addi	a4,a4,1 # 5c001 <__freertos_irq_stack_top+0x40e81>
    2f20:	0b400793          	li	a5,180
    2f24:	02eca423          	sw	a4,40(s9)
    2f28:	02fc9f23          	sh	a5,62(s9)
    2f2c:	e81ff06f          	j	2dac <game_step_events+0x638>
    2f30:	ffff07b7          	lui	a5,0xffff0
    2f34:	eafd44e3          	blt	s10,a5,2ddc <game_step_events+0x668>
    2f38:	f8dff06f          	j	2ec4 <game_step_events+0x750>

00002f3c <game_timer_init>:
    2f3c:	00000793          	li	a5,0
    2f40:	00000813          	li	a6,0
    2f44:	00b52023          	sw	a1,0(a0)
    2f48:	00c52223          	sw	a2,4(a0)
    2f4c:	00f52823          	sw	a5,16(a0)
    2f50:	01052a23          	sw	a6,20(a0)
    2f54:	00052423          	sw	zero,8(a0)
    2f58:	00008067          	ret

00002f5c <game_timer_due>:
    2f5c:	fd010113          	addi	sp,sp,-48
    2f60:	02812423          	sw	s0,40(sp)
    2f64:	02112623          	sw	ra,44(sp)
    2f68:	02912223          	sw	s1,36(sp)
    2f6c:	03212023          	sw	s2,32(sp)
    2f70:	01312e23          	sw	s3,28(sp)
    2f74:	00052783          	lw	a5,0(a0)
    2f78:	00b52023          	sw	a1,0(a0)
    2f7c:	00050413          	mv	s0,a0
    2f80:	02060c63          	beqz	a2,2fb8 <game_timer_due+0x5c>
    2f84:	00000793          	li	a5,0
    2f88:	00000813          	li	a6,0
    2f8c:	00f52823          	sw	a5,16(a0)
    2f90:	01052a23          	sw	a6,20(a0)
    2f94:	00000913          	li	s2,0
    2f98:	02c12083          	lw	ra,44(sp)
    2f9c:	02812403          	lw	s0,40(sp)
    2fa0:	02412483          	lw	s1,36(sp)
    2fa4:	01c12983          	lw	s3,28(sp)
    2fa8:	00090513          	mv	a0,s2
    2fac:	02012903          	lw	s2,32(sp)
    2fb0:	03010113          	addi	sp,sp,48
    2fb4:	00008067          	ret
    2fb8:	40f585b3          	sub	a1,a1,a5
    2fbc:	03c00793          	li	a5,60
    2fc0:	02f584b3          	mul	s1,a1,a5
    2fc4:	01052983          	lw	s3,16(a0)
    2fc8:	00452603          	lw	a2,4(a0)
    2fcc:	02f5b5b3          	mulhu	a1,a1,a5
    2fd0:	01452783          	lw	a5,20(a0)
    2fd4:	013489b3          	add	s3,s1,s3
    2fd8:	0099b4b3          	sltu	s1,s3,s1
    2fdc:	01352823          	sw	s3,16(a0)
    2fe0:	00f585b3          	add	a1,a1,a5
    2fe4:	00b484b3          	add	s1,s1,a1
    2fe8:	00952a23          	sw	s1,20(a0)
    2fec:	fa0604e3          	beqz	a2,2f94 <game_timer_due+0x38>
    2ff0:	00000693          	li	a3,0
    2ff4:	00098513          	mv	a0,s3
    2ff8:	00048593          	mv	a1,s1
    2ffc:	00c12623          	sw	a2,12(sp)
    3000:	110030ef          	jal	ra,6110 <__udivdi3>
    3004:	00c12603          	lw	a2,12(sp)
    3008:	00050913          	mv	s2,a0
    300c:	00000693          	li	a3,0
    3010:	00098513          	mv	a0,s3
    3014:	00048593          	mv	a1,s1
    3018:	5b0030ef          	jal	ra,65c8 <__umoddi3>
    301c:	00a42823          	sw	a0,16(s0)
    3020:	00b42a23          	sw	a1,20(s0)
    3024:	00100793          	li	a5,1
    3028:	f727f8e3          	bgeu	a5,s2,2f98 <game_timer_due+0x3c>
    302c:	00842783          	lw	a5,8(s0)
    3030:	fff78793          	addi	a5,a5,-1 # fffeffff <__freertos_irq_stack_top+0xfffd4e7f>
    3034:	012787b3          	add	a5,a5,s2
    3038:	00f42423          	sw	a5,8(s0)
    303c:	f5dff06f          	j	2f98 <game_timer_due+0x3c>

00003040 <game_hud_assets>:
    3040:	fc010113          	addi	sp,sp,-64
    3044:	02812e23          	sw	s0,60(sp)
    3048:	02912c23          	sw	s1,56(sp)
    304c:	03212a23          	sw	s2,52(sp)
    3050:	03312823          	sw	s3,48(sp)
    3054:	03412623          	sw	s4,44(sp)
    3058:	03512423          	sw	s5,40(sp)
    305c:	03612223          	sw	s6,36(sp)
    3060:	03712023          	sw	s7,32(sp)
    3064:	01812e23          	sw	s8,28(sp)
    3068:	01912c23          	sw	s9,24(sp)
    306c:	01a12a23          	sw	s10,20(sp)
    3070:	01b12823          	sw	s11,16(sp)
    3074:	00d12423          	sw	a3,8(sp)
    3078:	20050663          	beqz	a0,3284 <game_hud_assets+0x244>
    307c:	00050813          	mv	a6,a0
    3080:	ffe00513          	li	a0,-2
    3084:	20058263          	beqz	a1,3288 <game_hud_assets+0x248>
    3088:	00100793          	li	a5,1
    308c:	00f70663          	beq	a4,a5,3098 <game_hud_assets+0x58>
    3090:	00400793          	li	a5,4
    3094:	1ef71a63          	bne	a4,a5,3288 <game_hud_assets+0x248>
    3098:	07f67793          	andi	a5,a2,127
    309c:	ffe00513          	li	a0,-2
    30a0:	1e079463          	bnez	a5,3288 <game_hud_assets+0x248>
    30a4:	01000293          	li	t0,16
    30a8:	02e2d2b3          	divu	t0,t0,a4
    30ac:	40080693          	addi	a3,a6,1024 # 12400 <game+0xa2c8>
    30b0:	00d12223          	sw	a3,4(sp)
    30b4:	00007fb7          	lui	t6,0x7
    30b8:	00010eb7          	lui	t4,0x10
    30bc:	00175c13          	srli	s8,a4,0x1
    30c0:	bd4f8f93          	addi	t6,t6,-1068 # 6bd4 <labels.2>
    30c4:	34080793          	addi	a5,a6,832
    30c8:	00000313          	li	t1,0
    30cc:	00c00913          	li	s2,12
    30d0:	81fe8e93          	addi	t4,t4,-2017 # f81f <game+0x76e7>
    30d4:	01029693          	slli	a3,t0,0x10
    30d8:	0106d693          	srli	a3,a3,0x10
    30dc:	00d12023          	sw	a3,0(sp)
    30e0:	000076b7          	lui	a3,0x7
    30e4:	adc68693          	addi	a3,a3,-1316 # 6adc <font.1>
    30e8:	00d12623          	sw	a3,12(sp)
    30ec:	000fab83          	lw	s7,0(t6)
    30f0:	00000f13          	li	t5,0
    30f4:	0080006f          	j	30fc <game_hud_assets+0xbc>
    30f8:	001f0f13          	addi	t5,t5,1
    30fc:	01eb86b3          	add	a3,s7,t5
    3100:	0006c683          	lbu	a3,0(a3)
    3104:	fe069ae3          	bnez	a3,30f8 <game_hud_assets+0xb8>
    3108:	032f03b3          	mul	t2,t5,s2
    310c:	00812803          	lw	a6,8(sp)
    3110:	02e3d3b3          	divu	t2,t2,a4
    3114:	00139e13          	slli	t3,t2,0x1
    3118:	00fe0e13          	addi	t3,t3,15
    311c:	ff0e7e13          	andi	t3,t3,-16
    3120:	03c286b3          	mul	a3,t0,t3
    3124:	07f68693          	addi	a3,a3,127
    3128:	f806f693          	andi	a3,a3,-128
    312c:	00d30533          	add	a0,t1,a3
    3130:	18a86863          	bltu	a6,a0,32c0 <game_hud_assets+0x280>
    3134:	00660833          	add	a6,a2,t1
    3138:	00d80433          	add	s0,a6,a3
    313c:	00c834b3          	sltu	s1,a6,a2
    3140:	010438b3          	sltu	a7,s0,a6
    3144:	009888b3          	add	a7,a7,s1
    3148:	16089c63          	bnez	a7,32c0 <game_hud_assets+0x280>
    314c:	100008b7          	lui	a7,0x10000
    3150:	1688e863          	bltu	a7,s0,32c0 <game_hud_assets+0x280>
    3154:	0107a023          	sw	a6,0(a5)
    3158:	00012803          	lw	a6,0(sp)
    315c:	fff00893          	li	a7,-1
    3160:	01c7a223          	sw	t3,4(a5)
    3164:	01079523          	sh	a6,10(a5)
    3168:	81f00813          	li	a6,-2017
    316c:	01079623          	sh	a6,12(a5)
    3170:	00100813          	li	a6,1
    3174:	01078723          	sb	a6,14(a5)
    3178:	0107a823          	sw	a6,16(a5)
    317c:	00779423          	sh	t2,8(a5)
    3180:	011787a3          	sb	a7,15(a5)
    3184:	0007aa23          	sw	zero,20(a5)
    3188:	0007ac23          	sw	zero,24(a5)
    318c:	0007ae23          	sw	zero,28(a5)
    3190:	00658333          	add	t1,a1,t1
    3194:	00000813          	li	a6,0
    3198:	02d81463          	bne	a6,a3,31c0 <game_hud_assets+0x180>
    319c:	00000a13          	li	s4,0
    31a0:	000c0a93          	mv	s5,s8
    31a4:	00000b13          	li	s6,0
    31a8:	0c5b0263          	beq	s6,t0,326c <game_hud_assets+0x22c>
    31ac:	001adc93          	srli	s9,s5,0x1
    31b0:	014304b3          	add	s1,t1,s4
    31b4:	000c0413          	mv	s0,s8
    31b8:	00000993          	li	s3,0
    31bc:	09c0006f          	j	3258 <game_hud_assets+0x218>
    31c0:	010308b3          	add	a7,t1,a6
    31c4:	00088023          	sb	zero,0(a7) # 10000000 <__freertos_irq_stack_top+0xffe4e80>
    31c8:	00180813          	addi	a6,a6,1
    31cc:	fcdff06f          	j	3198 <game_hud_assets+0x158>
    31d0:	03245833          	divu	a6,s0,s2
    31d4:	000e8693          	mv	a3,t4
    31d8:	07e87463          	bgeu	a6,t5,3240 <game_hud_assets+0x200>
    31dc:	032478b3          	remu	a7,s0,s2
    31e0:	00900d93          	li	s11,9
    31e4:	051dee63          	bltu	s11,a7,3240 <game_hud_assets+0x200>
    31e8:	010b8833          	add	a6,s7,a6
    31ec:	00084803          	lbu	a6,0(a6)
    31f0:	01900d13          	li	s10,25
    31f4:	fbf80813          	addi	a6,a6,-65
    31f8:	0ff87d93          	zext.b	s11,a6
    31fc:	05bd6263          	bltu	s10,s11,3240 <game_hud_assets+0x200>
    3200:	00600d13          	li	s10,6
    3204:	039d6e63          	bltu	s10,s9,3240 <game_hud_assets+0x200>
    3208:	01000693          	li	a3,16
    320c:	0018d893          	srli	a7,a7,0x1
    3210:	0116d8b3          	srl	a7,a3,a7
    3214:	00700693          	li	a3,7
    3218:	02d80833          	mul	a6,a6,a3
    321c:	00c12683          	lw	a3,12(sp)
    3220:	01068833          	add	a6,a3,a6
    3224:	01980833          	add	a6,a6,s9
    3228:	00084683          	lbu	a3,0(a6)
    322c:	00d8f8b3          	and	a7,a7,a3
    3230:	7ff00693          	li	a3,2047
    3234:	00089663          	bnez	a7,3240 <game_hud_assets+0x200>
    3238:	000106b7          	lui	a3,0x10
    323c:	81f68693          	addi	a3,a3,-2017 # f81f <game+0x76e7>
    3240:	00d48023          	sb	a3,0(s1)
    3244:	0086d693          	srli	a3,a3,0x8
    3248:	00d480a3          	sb	a3,1(s1)
    324c:	00198993          	addi	s3,s3,1
    3250:	00248493          	addi	s1,s1,2
    3254:	00e40433          	add	s0,s0,a4
    3258:	f6799ce3          	bne	s3,t2,31d0 <game_hud_assets+0x190>
    325c:	001b0b13          	addi	s6,s6,1
    3260:	00ea8ab3          	add	s5,s5,a4
    3264:	01ca0a33          	add	s4,s4,t3
    3268:	f41ff06f          	j	31a8 <game_hud_assets+0x168>
    326c:	00412683          	lw	a3,4(sp)
    3270:	02078793          	addi	a5,a5,32
    3274:	004f8f93          	addi	t6,t6,4
    3278:	00d78863          	beq	a5,a3,3288 <game_hud_assets+0x248>
    327c:	00050313          	mv	t1,a0
    3280:	e6dff06f          	j	30ec <game_hud_assets+0xac>
    3284:	ffe00513          	li	a0,-2
    3288:	03c12403          	lw	s0,60(sp)
    328c:	03812483          	lw	s1,56(sp)
    3290:	03412903          	lw	s2,52(sp)
    3294:	03012983          	lw	s3,48(sp)
    3298:	02c12a03          	lw	s4,44(sp)
    329c:	02812a83          	lw	s5,40(sp)
    32a0:	02412b03          	lw	s6,36(sp)
    32a4:	02012b83          	lw	s7,32(sp)
    32a8:	01c12c03          	lw	s8,28(sp)
    32ac:	01812c83          	lw	s9,24(sp)
    32b0:	01412d03          	lw	s10,20(sp)
    32b4:	01012d83          	lw	s11,16(sp)
    32b8:	04010113          	addi	sp,sp,64
    32bc:	00008067          	ret
    32c0:	ffc00513          	li	a0,-4
    32c4:	fc5ff06f          	j	3288 <game_hud_assets+0x248>

000032c8 <game_hud_observe>:
    32c8:	0005a703          	lw	a4,0(a1) # 1000 <_start>
    32cc:	fe010113          	addi	sp,sp,-32
    32d0:	00812c23          	sw	s0,24(sp)
    32d4:	01412423          	sw	s4,8(sp)
    32d8:	01512223          	sw	s5,4(sp)
    32dc:	00112e23          	sw	ra,28(sp)
    32e0:	00912a23          	sw	s1,20(sp)
    32e4:	01212823          	sw	s2,16(sp)
    32e8:	01312623          	sw	s3,12(sp)
    32ec:	01612023          	sw	s6,0(sp)
    32f0:	00e52423          	sw	a4,8(a0)
    32f4:	0505a703          	lw	a4,80(a1)
    32f8:	0e05aa03          	lw	s4,224(a1)
    32fc:	0e45aa83          	lw	s5,228(a1)
    3300:	00e52823          	sw	a4,16(a0)
    3304:	0545a703          	lw	a4,84(a1)
    3308:	00050413          	mv	s0,a0
    330c:	00e52a23          	sw	a4,20(a0)
    3310:	01852703          	lw	a4,24(a0)
    3314:	02071e63          	bnez	a4,3350 <game_hud_observe+0x88>
    3318:	00100793          	li	a5,1
    331c:	00f52c23          	sw	a5,24(a0)
    3320:	03452023          	sw	s4,32(a0)
    3324:	03552223          	sw	s5,36(a0)
    3328:	01c12083          	lw	ra,28(sp)
    332c:	01812403          	lw	s0,24(sp)
    3330:	01412483          	lw	s1,20(sp)
    3334:	01012903          	lw	s2,16(sp)
    3338:	00c12983          	lw	s3,12(sp)
    333c:	00812a03          	lw	s4,8(sp)
    3340:	00412a83          	lw	s5,4(sp)
    3344:	00012b03          	lw	s6,0(sp)
    3348:	02010113          	addi	sp,sp,32
    334c:	00008067          	ret
    3350:	00060793          	mv	a5,a2
    3354:	00068493          	mv	s1,a3
    3358:	02852603          	lw	a2,40(a0)
    335c:	02c5a683          	lw	a3,44(a1)
    3360:	02c52703          	lw	a4,44(a0)
    3364:	01c52903          	lw	s2,28(a0)
    3368:	00c68633          	add	a2,a3,a2
    336c:	00d636b3          	sltu	a3,a2,a3
    3370:	00e686b3          	add	a3,a3,a4
    3374:	00190913          	addi	s2,s2,1
    3378:	02c52423          	sw	a2,40(a0)
    337c:	02d52623          	sw	a3,44(a0)
    3380:	01252e23          	sw	s2,28(a0)
    3384:	fa0482e3          	beqz	s1,3328 <game_hud_observe+0x60>
    3388:	02052983          	lw	s3,32(a0)
    338c:	02452703          	lw	a4,36(a0)
    3390:	413a09b3          	sub	s3,s4,s3
    3394:	013a35b3          	sltu	a1,s4,s3
    3398:	40ea8733          	sub	a4,s5,a4
    339c:	40b70b33          	sub	s6,a4,a1
    33a0:	00b71463          	bne	a4,a1,33a8 <game_hud_observe+0xe0>
    33a4:	f899e2e3          	bltu	s3,s1,3328 <game_hud_observe+0x60>
    33a8:	00d66733          	or	a4,a2,a3
    33ac:	f6070ee3          	beqz	a4,3328 <game_hud_observe+0x60>
    33b0:	02f905b3          	mul	a1,s2,a5
    33b4:	01f69713          	slli	a4,a3,0x1f
    33b8:	00165513          	srli	a0,a2,0x1
    33bc:	00a76533          	or	a0,a4,a0
    33c0:	0016d713          	srli	a4,a3,0x1
    33c4:	02f937b3          	mulhu	a5,s2,a5
    33c8:	00a58533          	add	a0,a1,a0
    33cc:	00b535b3          	sltu	a1,a0,a1
    33d0:	00e787b3          	add	a5,a5,a4
    33d4:	00f585b3          	add	a1,a1,a5
    33d8:	539020ef          	jal	ra,6110 <__udivdi3>
    33dc:	032485b3          	mul	a1,s1,s2
    33e0:	00a42023          	sw	a0,0(s0)
    33e4:	01fb1793          	slli	a5,s6,0x1f
    33e8:	0019d513          	srli	a0,s3,0x1
    33ec:	00a7e533          	or	a0,a5,a0
    33f0:	001b5793          	srli	a5,s6,0x1
    33f4:	00098613          	mv	a2,s3
    33f8:	000b0693          	mv	a3,s6
    33fc:	0324b4b3          	mulhu	s1,s1,s2
    3400:	00a58533          	add	a0,a1,a0
    3404:	00b535b3          	sltu	a1,a0,a1
    3408:	00f484b3          	add	s1,s1,a5
    340c:	009585b3          	add	a1,a1,s1
    3410:	501020ef          	jal	ra,6110 <__udivdi3>
    3414:	00000793          	li	a5,0
    3418:	00000813          	li	a6,0
    341c:	00a42223          	sw	a0,4(s0)
    3420:	03442023          	sw	s4,32(s0)
    3424:	03542223          	sw	s5,36(s0)
    3428:	02f42423          	sw	a5,40(s0)
    342c:	03042623          	sw	a6,44(s0)
    3430:	00042e23          	sw	zero,28(s0)
    3434:	ef5ff06f          	j	3328 <game_hud_observe+0x60>

00003438 <game_hud_export>:
    3438:	1a050c63          	beqz	a0,35f0 <game_hud_export+0x1b8>
    343c:	00050793          	mv	a5,a0
    3440:	ffe00513          	li	a0,-2
    3444:	1a058a63          	beqz	a1,35f8 <game_hud_export+0x1c0>
    3448:	00100513          	li	a0,1
    344c:	00a70863          	beq	a4,a0,345c <game_hud_export+0x24>
    3450:	00400813          	li	a6,4
    3454:	ffe00513          	li	a0,-2
    3458:	1b071063          	bne	a4,a6,35f8 <game_hud_export+0x1c0>
    345c:	ffc00513          	li	a0,-4
    3460:	18c6ec63          	bltu	a3,a2,35f8 <game_hud_export+0x1c0>
    3464:	40c686b3          	sub	a3,a3,a2
    3468:	04100813          	li	a6,65
    346c:	18d87663          	bgeu	a6,a3,35f8 <game_hud_export+0x1c0>
    3470:	3e800e93          	li	t4,1000
    3474:	02eedeb3          	divu	t4,t4,a4
    3478:	0007a683          	lw	a3,0(a5)
    347c:	fb010113          	addi	sp,sp,-80
    3480:	00007837          	lui	a6,0x7
    3484:	00d12c23          	sw	a3,24(sp)
    3488:	0047a683          	lw	a3,4(a5)
    348c:	04812623          	sw	s0,76(sp)
    3490:	04912423          	sw	s1,72(sp)
    3494:	00d12e23          	sw	a3,28(sp)
    3498:	0087a683          	lw	a3,8(a5)
    349c:	05212223          	sw	s2,68(sp)
    34a0:	05312023          	sw	s3,64(sp)
    34a4:	02d12023          	sw	a3,32(sp)
    34a8:	00c7a683          	lw	a3,12(a5)
    34ac:	03412e23          	sw	s4,60(sp)
    34b0:	03512c23          	sw	s5,56(sp)
    34b4:	02d12223          	sw	a3,36(sp)
    34b8:	0107a683          	lw	a3,16(a5)
    34bc:	0147a783          	lw	a5,20(a5)
    34c0:	03612a23          	sw	s6,52(sp)
    34c4:	02d12423          	sw	a3,40(sp)
    34c8:	02f12623          	sw	a5,44(sp)
    34cc:	ac480813          	addi	a6,a6,-1340 # 6ac4 <ys.0>
    34d0:	01810e13          	addi	t3,sp,24
    34d4:	01a00513          	li	a0,26
    34d8:	0ff00493          	li	s1,255
    34dc:	fe0002b7          	lui	t0,0xfe000
    34e0:	00a00393          	li	t2,10
    34e4:	00900913          	li	s2,9
    34e8:	fff00993          	li	s3,-1
    34ec:	02000413          	li	s0,32
    34f0:	00082683          	lw	a3,0(a6)
    34f4:	00461793          	slli	a5,a2,0x4
    34f8:	00f587b3          	add	a5,a1,a5
    34fc:	02e6d8b3          	divu	a7,a3,a4
    3500:	000e2303          	lw	t1,0(t3)
    3504:	00c7a423          	sw	a2,8(a5)
    3508:	00160a13          	addi	s4,a2,1
    350c:	01d79023          	sh	t4,0(a5)
    3510:	00a79223          	sh	a0,4(a5)
    3514:	00979323          	sh	s1,6(a5)
    3518:	01179123          	sh	a7,2(a5)
    351c:	005608b3          	add	a7,a2,t0
    3520:	0117a623          	sw	a7,12(a5)
    3524:	00c10893          	addi	a7,sp,12
    3528:	00000613          	li	a2,0
    352c:	00088a93          	mv	s5,a7
    3530:	02737f33          	remu	t5,t1,t2
    3534:	00160613          	addi	a2,a2,1
    3538:	00188893          	addi	a7,a7,1
    353c:	ffe88fa3          	sb	t5,-1(a7)
    3540:	00030f13          	mv	t5,t1
    3544:	02735333          	divu	t1,t1,t2
    3548:	ffe964e3          	bltu	s2,t5,3530 <game_hud_export+0xf8>
    354c:	01668693          	addi	a3,a3,22
    3550:	00060893          	mv	a7,a2
    3554:	000a0313          	mv	t1,s4
    3558:	3e800f13          	li	t5,1000
    355c:	02e6d6b3          	divu	a3,a3,a4
    3560:	01069693          	slli	a3,a3,0x10
    3564:	4106d693          	srai	a3,a3,0x10
    3568:	02ef5b33          	divu	s6,t5,a4
    356c:	fff88893          	addi	a7,a7,-1
    3570:	011a8fb3          	add	t6,s5,a7
    3574:	000fcf83          	lbu	t6,0(t6)
    3578:	0067ac23          	sw	t1,24(a5)
    357c:	00d79923          	sh	a3,18(a5)
    3580:	009f8f93          	addi	t6,t6,9
    3584:	01f79a23          	sh	t6,20(a5)
    3588:	00530fb3          	add	t6,t1,t0
    358c:	01378b23          	sb	s3,22(a5)
    3590:	00078ba3          	sb	zero,23(a5)
    3594:	01f7ae23          	sw	t6,28(a5)
    3598:	00130313          	addi	t1,t1,1
    359c:	010f0f13          	addi	t5,t5,16
    35a0:	01078793          	addi	a5,a5,16
    35a4:	01679023          	sh	s6,0(a5)
    35a8:	fc0890e3          	bnez	a7,3568 <game_hud_export+0x130>
    35ac:	00150513          	addi	a0,a0,1
    35b0:	01051513          	slli	a0,a0,0x10
    35b4:	01055513          	srli	a0,a0,0x10
    35b8:	00ca0633          	add	a2,s4,a2
    35bc:	00480813          	addi	a6,a6,4
    35c0:	004e0e13          	addi	t3,t3,4
    35c4:	f28516e3          	bne	a0,s0,34f0 <game_hud_export+0xb8>
    35c8:	04c12403          	lw	s0,76(sp)
    35cc:	04812483          	lw	s1,72(sp)
    35d0:	04412903          	lw	s2,68(sp)
    35d4:	04012983          	lw	s3,64(sp)
    35d8:	03c12a03          	lw	s4,60(sp)
    35dc:	03812a83          	lw	s5,56(sp)
    35e0:	03412b03          	lw	s6,52(sp)
    35e4:	00060513          	mv	a0,a2
    35e8:	05010113          	addi	sp,sp,80
    35ec:	00008067          	ret
    35f0:	ffe00513          	li	a0,-2
    35f4:	00008067          	ret
    35f8:	00008067          	ret

000035fc <game_demo_input>:
    35fc:	1e000713          	li	a4,480
    3600:	02e57733          	remu	a4,a0,a4
    3604:	07700693          	li	a3,119
    3608:	00050793          	mv	a5,a0
    360c:	02200513          	li	a0,34
    3610:	02e6f063          	bgeu	a3,a4,3630 <game_demo_input+0x34>
    3614:	0ef00693          	li	a3,239
    3618:	03100513          	li	a0,49
    361c:	00e6fa63          	bgeu	a3,a4,3630 <game_demo_input+0x34>
    3620:	16700693          	li	a3,359
    3624:	03200513          	li	a0,50
    3628:	00e6e463          	bltu	a3,a4,3630 <game_demo_input+0x34>
    362c:	02100513          	li	a0,33
    3630:	25800713          	li	a4,600
    3634:	00e79663          	bne	a5,a4,3640 <game_demo_input+0x44>
    3638:	08056513          	ori	a0,a0,128
    363c:	00008067          	ret
    3640:	29400713          	li	a4,660
    3644:	fee78ae3          	beq	a5,a4,3638 <game_demo_input+0x3c>
    3648:	38400713          	li	a4,900
    364c:	00e78663          	beq	a5,a4,3658 <game_demo_input+0x5c>
    3650:	4b000713          	li	a4,1200
    3654:	00e79463          	bne	a5,a4,365c <game_demo_input+0x60>
    3658:	04056513          	ori	a0,a0,64
    365c:	00008067          	ret

00003660 <pixel>:
    3660:	00859593          	slli	a1,a1,0x8
    3664:	00054663          	bltz	a0,3670 <pixel+0x10>
    3668:	02b54533          	div	a0,a0,a1
    366c:	00008067          	ret
    3670:	40a58533          	sub	a0,a1,a0
    3674:	fff50513          	addi	a0,a0,-1
    3678:	02b54533          	div	a0,a0,a1
    367c:	40a00533          	neg	a0,a0
    3680:	00008067          	ret

00003684 <game_assets_init>:
    3684:	f9010113          	addi	sp,sp,-112
    3688:	06812623          	sw	s0,108(sp)
    368c:	06912423          	sw	s1,104(sp)
    3690:	07212223          	sw	s2,100(sp)
    3694:	07312023          	sw	s3,96(sp)
    3698:	05412e23          	sw	s4,92(sp)
    369c:	05512c23          	sw	s5,88(sp)
    36a0:	05612a23          	sw	s6,84(sp)
    36a4:	05712823          	sw	s7,80(sp)
    36a8:	05812623          	sw	s8,76(sp)
    36ac:	05912423          	sw	s9,72(sp)
    36b0:	05a12223          	sw	s10,68(sp)
    36b4:	05b12023          	sw	s11,64(sp)
    36b8:	00b12a23          	sw	a1,20(sp)
    36bc:	02d12023          	sw	a3,32(sp)
    36c0:	4c050e63          	beqz	a0,3b9c <game_assets_init+0x518>
    36c4:	00050793          	mv	a5,a0
    36c8:	ffe00513          	li	a0,-2
    36cc:	4c058a63          	beqz	a1,3ba0 <game_assets_init+0x51c>
    36d0:	00100693          	li	a3,1
    36d4:	00d70663          	beq	a4,a3,36e0 <game_assets_init+0x5c>
    36d8:	00400693          	li	a3,4
    36dc:	4cd71263          	bne	a4,a3,3ba0 <game_assets_init+0x51c>
    36e0:	07f67693          	andi	a3,a2,127
    36e4:	ffe00513          	li	a0,-2
    36e8:	4a069c63          	bnez	a3,3ba0 <game_assets_init+0x51c>
    36ec:	00078593          	mv	a1,a5
    36f0:	000077b7          	lui	a5,0x7
    36f4:	cc878793          	addi	a5,a5,-824 # 6cc8 <digits>
    36f8:	02f12623          	sw	a5,44(sp)
    36fc:	000077b7          	lui	a5,0x7
    3700:	ca478793          	addi	a5,a5,-860 # 6ca4 <labels.2>
    3704:	02f12823          	sw	a5,48(sp)
    3708:	000047b7          	lui	a5,0x4
    370c:	9c978793          	addi	a5,a5,-1591 # 39c9 <game_assets_init+0x345>
    3710:	02f12a23          	sw	a5,52(sp)
    3714:	000077b7          	lui	a5,0x7
    3718:	00010f37          	lui	t5,0x10
    371c:	bec78793          	addi	a5,a5,-1044 # 6bec <font.1>
    3720:	00175a13          	srli	s4,a4,0x1
    3724:	81018413          	addi	s0,gp,-2032 # 6f00 <colors.0>
    3728:	00000513          	li	a0,0
    372c:	ff700293          	li	t0,-9
    3730:	02000893          	li	a7,32
    3734:	81ff0813          	addi	a6,t5,-2017 # f81f <game+0x76e7>
    3738:	02f12e23          	sw	a5,60(sp)
    373c:	01500793          	li	a5,21
    3740:	00088e13          	mv	t3,a7
    3744:	00d7f663          	bgeu	a5,a3,3750 <game_assets_init+0xcc>
    3748:	01000e13          	li	t3,16
    374c:	04000893          	li	a7,64
    3750:	0000d7b7          	lui	a5,0xd
    3754:	ffb78793          	addi	a5,a5,-5 # cffb <game+0x4ec3>
    3758:	02f12c23          	sw	a5,56(sp)
    375c:	0600006f          	j	37bc <game_assets_init+0x138>
    3760:	01400793          	li	a5,20
    3764:	02f68e63          	beq	a3,a5,37a0 <game_assets_init+0x11c>
    3768:	00100793          	li	a5,1
    376c:	04f68263          	beq	a3,a5,37b0 <game_assets_init+0x12c>
    3770:	00600793          	li	a5,6
    3774:	16f68263          	beq	a3,a5,38d8 <game_assets_init+0x254>
    3778:	01012783          	lw	a5,16(sp)
    377c:	ff878293          	addi	t0,a5,-8
    3780:	00900793          	li	a5,9
    3784:	1657f263          	bgeu	a5,t0,38e8 <game_assets_init+0x264>
    3788:	01500793          	li	a5,21
    378c:	01000893          	li	a7,16
    3790:	faf696e3          	bne	a3,a5,373c <game_assets_init+0xb8>
    3794:	2d000e13          	li	t3,720
    3798:	00400893          	li	a7,4
    379c:	0200006f          	j	37bc <game_assets_init+0x138>
    37a0:	00b00293          	li	t0,11
    37a4:	02000e13          	li	t3,32
    37a8:	02000893          	li	a7,32
    37ac:	0100006f          	j	37bc <game_assets_init+0x138>
    37b0:	ff800293          	li	t0,-8
    37b4:	04000e13          	li	t3,64
    37b8:	04000893          	li	a7,64
    37bc:	02e8d8b3          	divu	a7,a7,a4
    37c0:	02012303          	lw	t1,32(sp)
    37c4:	00050e93          	mv	t4,a0
    37c8:	00d12823          	sw	a3,16(sp)
    37cc:	02ee5e33          	divu	t3,t3,a4
    37d0:	00189393          	slli	t2,a7,0x1
    37d4:	00f38393          	addi	t2,t2,15 # 800f <records+0x127>
    37d8:	ff03f393          	andi	t2,t2,-16
    37dc:	027e07b3          	mul	a5,t3,t2
    37e0:	07f78793          	addi	a5,a5,127
    37e4:	f807f793          	andi	a5,a5,-128
    37e8:	00a78533          	add	a0,a5,a0
    37ec:	3ea36663          	bltu	t1,a0,3bd8 <game_assets_init+0x554>
    37f0:	01d60333          	add	t1,a2,t4
    37f4:	00f304b3          	add	s1,t1,a5
    37f8:	00c33933          	sltu	s2,t1,a2
    37fc:	0064bfb3          	sltu	t6,s1,t1
    3800:	012f8fb3          	add	t6,t6,s2
    3804:	3c0f9a63          	bnez	t6,3bd8 <game_assets_init+0x554>
    3808:	10000fb7          	lui	t6,0x10000
    380c:	3c9fe663          	bltu	t6,s1,3bd8 <game_assets_init+0x554>
    3810:	0065a023          	sw	t1,0(a1)
    3814:	81f00313          	li	t1,-2017
    3818:	00659623          	sh	t1,12(a1)
    381c:	00100313          	li	t1,1
    3820:	00658723          	sb	t1,14(a1)
    3824:	0065a823          	sw	t1,16(a1)
    3828:	01412303          	lw	t1,20(sp)
    382c:	fff00f93          	li	t6,-1
    3830:	0075a223          	sw	t2,4(a1)
    3834:	01d30333          	add	t1,t1,t4
    3838:	00612623          	sw	t1,12(sp)
    383c:	01159423          	sh	a7,8(a1)
    3840:	01c59523          	sh	t3,10(a1)
    3844:	01f587a3          	sb	t6,15(a1)
    3848:	0005aa23          	sw	zero,20(a1)
    384c:	0005ac23          	sw	zero,24(a1)
    3850:	0005ae23          	sw	zero,28(a1)
    3854:	00000313          	li	t1,0
    3858:	08f31e63          	bne	t1,a5,38f4 <game_assets_init+0x270>
    385c:	02c12303          	lw	t1,44(sp)
    3860:	00129793          	slli	a5,t0,0x1
    3864:	00000b13          	li	s6,0
    3868:	00f307b3          	add	a5,t1,a5
    386c:	02f12223          	sw	a5,36(sp)
    3870:	00900313          	li	t1,9
    3874:	fea68793          	addi	a5,a3,-22
    3878:	026787b3          	mul	a5,a5,t1
    387c:	03012303          	lw	t1,48(sp)
    3880:	000a0f93          	mv	t6,s4
    3884:	00000c13          	li	s8,0
    3888:	00f307b3          	add	a5,t1,a5
    388c:	02f12423          	sw	a5,40(sp)
    3890:	2fcc0463          	beq	s8,t3,3b78 <game_assets_init+0x4f4>
    3894:	002fdb93          	srli	s7,t6,0x2
    3898:	00300793          	li	a5,3
    389c:	02fb87b3          	mul	a5,s7,a5
    38a0:	00e00313          	li	t1,14
    38a4:	01000493          	li	s1,16
    38a8:	414484b3          	sub	s1,s1,s4
    38ac:	00000a93          	li	s5,0
    38b0:	01500c93          	li	s9,21
    38b4:	00600913          	li	s2,6
    38b8:	40f307b3          	sub	a5,t1,a5
    38bc:	00f12e23          	sw	a5,28(sp)
    38c0:	001fd793          	srli	a5,t6,0x1
    38c4:	00f12c23          	sw	a5,24(sp)
    38c8:	00c12783          	lw	a5,12(sp)
    38cc:	000a0313          	mv	t1,s4
    38d0:	016789b3          	add	s3,a5,s6
    38d4:	0d00006f          	j	39a4 <game_assets_init+0x320>
    38d8:	ffd00293          	li	t0,-3
    38dc:	01800e13          	li	t3,24
    38e0:	00800893          	li	a7,8
    38e4:	ed9ff06f          	j	37bc <game_assets_init+0x138>
    38e8:	01400e13          	li	t3,20
    38ec:	00c00893          	li	a7,12
    38f0:	ecdff06f          	j	37bc <game_assets_init+0x138>
    38f4:	00c12e83          	lw	t4,12(sp)
    38f8:	006e8eb3          	add	t4,t4,t1
    38fc:	000e8023          	sb	zero,0(t4)
    3900:	00130313          	addi	t1,t1,1
    3904:	f55ff06f          	j	3858 <game_assets_init+0x1d4>
    3908:	0adcf863          	bgeu	s9,a3,39b8 <game_assets_init+0x334>
    390c:	02f00e93          	li	t4,47
    3910:	00080793          	mv	a5,a6
    3914:	066eea63          	bltu	t4,t1,3988 <game_assets_init+0x304>
    3918:	032357b3          	divu	a5,t1,s2
    391c:	02812e83          	lw	t4,40(sp)
    3920:	00fe87b3          	add	a5,t4,a5
    3924:	0007ce83          	lbu	t4,0(a5)
    3928:	00080793          	mv	a5,a6
    392c:	040e8e63          	beqz	t4,3988 <game_assets_init+0x304>
    3930:	00d00d13          	li	s10,13
    3934:	05fd6a63          	bltu	s10,t6,3988 <game_assets_init+0x304>
    3938:	03237d33          	remu	s10,t1,s2
    393c:	00500d93          	li	s11,5
    3940:	05bd0463          	beq	s10,s11,3988 <game_assets_init+0x304>
    3944:	00700793          	li	a5,7
    3948:	fbfe8e93          	addi	t4,t4,-65
    394c:	02fe8eb3          	mul	t4,t4,a5
    3950:	03c12783          	lw	a5,60(sp)
    3954:	01d78eb3          	add	t4,a5,t4
    3958:	01812783          	lw	a5,24(sp)
    395c:	00fe8eb3          	add	t4,t4,a5
    3960:	000ece83          	lbu	t4,0(t4)
    3964:	01000793          	li	a5,16
    3968:	01a7d7b3          	srl	a5,a5,s10
    396c:	00fefeb3          	and	t4,t4,a5
    3970:	00080793          	mv	a5,a6
    3974:	000e8a63          	beqz	t4,3988 <game_assets_init+0x304>
    3978:	01600e93          	li	t4,22
    397c:	d20f0793          	addi	a5,t5,-736
    3980:	01d69463          	bne	a3,t4,3988 <game_assets_init+0x304>
    3984:	7e000793          	li	a5,2016
    3988:	00f98023          	sb	a5,0(s3)
    398c:	0087d793          	srli	a5,a5,0x8
    3990:	00f980a3          	sb	a5,1(s3)
    3994:	001a8a93          	addi	s5,s5,1
    3998:	00298993          	addi	s3,s3,2
    399c:	00e30333          	add	t1,t1,a4
    39a0:	40e484b3          	sub	s1,s1,a4
    39a4:	f71a92e3          	bne	s5,a7,3908 <game_assets_init+0x284>
    39a8:	001c0c13          	addi	s8,s8,1 # 40001 <__freertos_irq_stack_top+0x24e81>
    39ac:	00ef8fb3          	add	t6,t6,a4
    39b0:	007b0b33          	add	s6,s6,t2
    39b4:	eddff06f          	j	3890 <game_assets_init+0x20c>
    39b8:	03412783          	lw	a5,52(sp)
    39bc:	fd9686e3          	beq	a3,s9,3988 <game_assets_init+0x304>
    39c0:	00900793          	li	a5,9
    39c4:	0257e863          	bltu	a5,t0,39f4 <game_assets_init+0x370>
    39c8:	02412783          	lw	a5,36(sp)
    39cc:	01c12d03          	lw	s10,28(sp)
    39d0:	0007de83          	lhu	t4,0(a5)
    39d4:	00235793          	srli	a5,t1,0x2
    39d8:	40fd07b3          	sub	a5,s10,a5
    39dc:	40fedeb3          	sra	t4,t4,a5
    39e0:	001efe93          	andi	t4,t4,1
    39e4:	00080793          	mv	a5,a6
    39e8:	fa0e80e3          	beqz	t4,3988 <game_assets_init+0x304>
    39ec:	03812783          	lw	a5,56(sp)
    39f0:	f99ff06f          	j	3988 <game_assets_init+0x304>
    39f4:	0f268063          	beq	a3,s2,3ad4 <game_assets_init+0x450>
    39f8:	04d96263          	bltu	s2,a3,3a3c <game_assets_init+0x3b8>
    39fc:	0e068a63          	beqz	a3,3af0 <game_assets_init+0x46c>
    3a00:	00100793          	li	a5,1
    3a04:	12f68463          	beq	a3,a5,3b2c <game_assets_init+0x4a8>
    3a08:	ff830e93          	addi	t4,t1,-8
    3a0c:	ff8f8793          	addi	a5,t6,-8 # ffffff8 <__freertos_irq_stack_top+0xffe4e78>
    3a10:	02f787b3          	mul	a5,a5,a5
    3a14:	03100d13          	li	s10,49
    3a18:	03de8eb3          	mul	t4,t4,t4
    3a1c:	00fe8eb3          	add	t4,t4,a5
    3a20:	00080793          	mv	a5,a6
    3a24:	f7dd42e3          	blt	s10,t4,3988 <game_assets_init+0x304>
    3a28:	00800d13          	li	s10,8
    3a2c:	ffff0793          	addi	a5,t5,-1
    3a30:	f5dd5ce3          	bge	s10,t4,3988 <game_assets_init+0x304>
    3a34:	ffc45783          	lhu	a5,-4(s0)
    3a38:	f51ff06f          	j	3988 <game_assets_init+0x304>
    3a3c:	01300793          	li	a5,19
    3a40:	04f68a63          	beq	a3,a5,3a94 <game_assets_init+0x410>
    3a44:	01400793          	li	a5,20
    3a48:	06f68463          	beq	a3,a5,3ab0 <game_assets_init+0x42c>
    3a4c:	ff830e93          	addi	t4,t1,-8
    3a50:	ff8f8793          	addi	a5,t6,-8
    3a54:	02f78db3          	mul	s11,a5,a5
    3a58:	03de8d33          	mul	s10,t4,t4
    3a5c:	01bd0d33          	add	s10,s10,s11
    3a60:	00700d93          	li	s11,7
    3a64:	11b69063          	bne	a3,s11,3b64 <game_assets_init+0x4e0>
    3a68:	41fedd13          	srai	s10,t4,0x1f
    3a6c:	01dd4eb3          	xor	t4,s10,t4
    3a70:	41ae8eb3          	sub	t4,t4,s10
    3a74:	41f7dd13          	srai	s10,a5,0x1f
    3a78:	00fd47b3          	xor	a5,s10,a5
    3a7c:	41a787b3          	sub	a5,a5,s10
    3a80:	00fe8eb3          	add	t4,t4,a5
    3a84:	00080793          	mv	a5,a6
    3a88:	f1d6c0e3          	blt	a3,t4,3988 <game_assets_init+0x304>
    3a8c:	67f00793          	li	a5,1663
    3a90:	ef9ff06f          	j	3988 <game_assets_init+0x304>
    3a94:	ff430e93          	addi	t4,t1,-12
    3a98:	00700d13          	li	s10,7
    3a9c:	00080793          	mv	a5,a6
    3aa0:	efdd74e3          	bgeu	s10,t4,3988 <game_assets_init+0x304>
    3aa4:	000107b7          	lui	a5,0x10
    3aa8:	fc078793          	addi	a5,a5,-64 # ffc0 <game+0x7e88>
    3aac:	eddff06f          	j	3988 <game_assets_init+0x304>
    3ab0:	00235e93          	srli	t4,t1,0x2
    3ab4:	800f0793          	addi	a5,t5,-2048
    3ab8:	eddb88e3          	beq	s7,t4,3988 <game_assets_init+0x304>
    3abc:	01db8eb3          	add	t4,s7,t4
    3ac0:	00700d13          	li	s10,7
    3ac4:	00080793          	mv	a5,a6
    3ac8:	edae90e3          	bne	t4,s10,3988 <game_assets_init+0x304>
    3acc:	800f0793          	addi	a5,t5,-2048
    3ad0:	eb9ff06f          	j	3988 <game_assets_init+0x304>
    3ad4:	ffe30e93          	addi	t4,t1,-2
    3ad8:	00300d13          	li	s10,3
    3adc:	00080793          	mv	a5,a6
    3ae0:	ebdd64e3          	bltu	s10,t4,3988 <game_assets_init+0x304>
    3ae4:	000087b7          	lui	a5,0x8
    3ae8:	fff78793          	addi	a5,a5,-1 # 7fff <records+0x117>
    3aec:	e9dff06f          	j	3988 <game_assets_init+0x304>
    3af0:	ff030d13          	addi	s10,t1,-16
    3af4:	000d5463          	bgez	s10,3afc <game_assets_init+0x478>
    3af8:	00048d13          	mv	s10,s1
    3afc:	ffcf8e93          	addi	t4,t6,-4
    3b00:	01800d93          	li	s11,24
    3b04:	00080793          	mv	a5,a6
    3b08:	e9dde0e3          	bltu	s11,t4,3988 <game_assets_init+0x304>
    3b0c:	001ede93          	srli	t4,t4,0x1
    3b10:	001e8e93          	addi	t4,t4,1
    3b14:	e7aeeae3          	bltu	t4,s10,3988 <game_assets_init+0x304>
    3b18:	00200e93          	li	t4,2
    3b1c:	67f00793          	li	a5,1663
    3b20:	e7aec4e3          	blt	t4,s10,3988 <game_assets_init+0x304>
    3b24:	ffff0793          	addi	a5,t5,-1
    3b28:	e61ff06f          	j	3988 <game_assets_init+0x304>
    3b2c:	fe030e93          	addi	t4,t1,-32
    3b30:	fe0f8793          	addi	a5,t6,-32
    3b34:	02f787b3          	mul	a5,a5,a5
    3b38:	2a300d13          	li	s10,675
    3b3c:	03de8eb3          	mul	t4,t4,t4
    3b40:	00fe8eb3          	add	t4,t4,a5
    3b44:	00080793          	mv	a5,a6
    3b48:	e5dd40e3          	blt	s10,t4,3988 <game_assets_init+0x304>
    3b4c:	000087b7          	lui	a5,0x8
    3b50:	0ff00d13          	li	s10,255
    3b54:	81f78793          	addi	a5,a5,-2017 # 781f <__global_pointer$+0x12f>
    3b58:	e3dd48e3          	blt	s10,t4,3988 <game_assets_init+0x304>
    3b5c:	d00f0793          	addi	a5,t5,-768
    3b60:	e29ff06f          	j	3988 <game_assets_init+0x304>
    3b64:	03000e93          	li	t4,48
    3b68:	00080793          	mv	a5,a6
    3b6c:	e1aecee3          	blt	t4,s10,3988 <game_assets_init+0x304>
    3b70:	fe0f0793          	addi	a5,t5,-32
    3b74:	e15ff06f          	j	3988 <game_assets_init+0x304>
    3b78:	00168693          	addi	a3,a3,1
    3b7c:	01a00793          	li	a5,26
    3b80:	00240413          	addi	s0,s0,2
    3b84:	02058593          	addi	a1,a1,32
    3b88:	00f68c63          	beq	a3,a5,3ba0 <game_assets_init+0x51c>
    3b8c:	01300793          	li	a5,19
    3b90:	bcf698e3          	bne	a3,a5,3760 <game_assets_init+0xdc>
    3b94:	00a00293          	li	t0,10
    3b98:	c0dff06f          	j	37a4 <game_assets_init+0x120>
    3b9c:	ffe00513          	li	a0,-2
    3ba0:	06c12403          	lw	s0,108(sp)
    3ba4:	06812483          	lw	s1,104(sp)
    3ba8:	06412903          	lw	s2,100(sp)
    3bac:	06012983          	lw	s3,96(sp)
    3bb0:	05c12a03          	lw	s4,92(sp)
    3bb4:	05812a83          	lw	s5,88(sp)
    3bb8:	05412b03          	lw	s6,84(sp)
    3bbc:	05012b83          	lw	s7,80(sp)
    3bc0:	04c12c03          	lw	s8,76(sp)
    3bc4:	04812c83          	lw	s9,72(sp)
    3bc8:	04412d03          	lw	s10,68(sp)
    3bcc:	04012d83          	lw	s11,64(sp)
    3bd0:	07010113          	addi	sp,sp,112
    3bd4:	00008067          	ret
    3bd8:	ffc00513          	li	a0,-4
    3bdc:	fc5ff06f          	j	3ba0 <game_assets_init+0x51c>

00003be0 <game_export>:
    3be0:	50050c63          	beqz	a0,40f8 <game_export+0x518>
    3be4:	fa010113          	addi	sp,sp,-96
    3be8:	05212823          	sw	s2,80(sp)
    3bec:	05612023          	sw	s6,64(sp)
    3bf0:	04112e23          	sw	ra,92(sp)
    3bf4:	04812c23          	sw	s0,88(sp)
    3bf8:	04912a23          	sw	s1,84(sp)
    3bfc:	05312623          	sw	s3,76(sp)
    3c00:	05412423          	sw	s4,72(sp)
    3c04:	05512223          	sw	s5,68(sp)
    3c08:	03712e23          	sw	s7,60(sp)
    3c0c:	03812c23          	sw	s8,56(sp)
    3c10:	03912a23          	sw	s9,52(sp)
    3c14:	03a12823          	sw	s10,48(sp)
    3c18:	03b12623          	sw	s11,44(sp)
    3c1c:	00050913          	mv	s2,a0
    3c20:	00058b13          	mv	s6,a1
    3c24:	ffe00513          	li	a0,-2
    3c28:	30058463          	beqz	a1,3f30 <game_export+0x350>
    3c2c:	00060493          	mv	s1,a2
    3c30:	30060063          	beqz	a2,3f30 <game_export+0x350>
    3c34:	00100793          	li	a5,1
    3c38:	00070413          	mv	s0,a4
    3c3c:	00f70663          	beq	a4,a5,3c48 <game_export+0x68>
    3c40:	00400793          	li	a5,4
    3c44:	2ef71663          	bne	a4,a5,3f30 <game_export+0x350>
    3c48:	000127b7          	lui	a5,0x12
    3c4c:	00f907b3          	add	a5,s2,a5
    3c50:	0347da83          	lhu	s5,52(a5) # 12034 <game+0x9efc>
    3c54:	ffc00513          	li	a0,-4
    3c58:	020a8713          	addi	a4,s5,32
    3c5c:	2ce6ea63          	bltu	a3,a4,3f30 <game_export+0x350>
    3c60:	03c7da03          	lhu	s4,60(a5)
    3c64:	00000993          	li	s3,0
    3c68:	020a0e63          	beqz	s4,3ca4 <game_export+0xc4>
    3c6c:	1c000793          	li	a5,448
    3c70:	0287c7b3          	div	a5,a5,s0
    3c74:	0004a423          	sw	zero,8(s1)
    3c78:	00100993          	li	s3,1
    3c7c:	00f49023          	sh	a5,0(s1)
    3c80:	04000793          	li	a5,64
    3c84:	0287c7b3          	div	a5,a5,s0
    3c88:	00f49123          	sh	a5,2(s1)
    3c8c:	00ff07b7          	lui	a5,0xff0
    3c90:	00178793          	addi	a5,a5,1 # ff0001 <__freertos_irq_stack_top+0xfd4e81>
    3c94:	00f4a223          	sw	a5,4(s1)
    3c98:	ff0007b7          	lui	a5,0xff000
    3c9c:	00178793          	addi	a5,a5,1 # ff000001 <__freertos_irq_stack_top+0xfefe4e81>
    3ca0:	00f4a623          	sw	a5,12(s1)
    3ca4:	00010737          	lui	a4,0x10
    3ca8:	00e90c33          	add	s8,s2,a4
    3cac:	001a9a93          	slli	s5,s5,0x1
    3cb0:	015c0ab3          	add	s5,s8,s5
    3cb4:	0ff00d93          	li	s11,255
    3cb8:	2b8a9a63          	bne	s5,s8,3f6c <game_export+0x38c>
    3cbc:	000127b7          	lui	a5,0x12
    3cc0:	00f907b3          	add	a5,s2,a5
    3cc4:	0437cb83          	lbu	s7,67(a5) # 12043 <game+0x9f0b>
    3cc8:	060b9e63          	bnez	s7,3d44 <game_export+0x164>
    3ccc:	0467c703          	lbu	a4,70(a5)
    3cd0:	00071c63          	bnez	a4,3ce8 <game_export+0x108>
    3cd4:	0387d703          	lhu	a4,56(a5)
    3cd8:	00070863          	beqz	a4,3ce8 <game_export+0x108>
    3cdc:	00c7a783          	lw	a5,12(a5)
    3ce0:	0047f793          	andi	a5,a5,4
    3ce4:	06079063          	bnez	a5,3d44 <game_export+0x164>
    3ce8:	ff000b13          	li	s6,-16
    3cec:	028b4b33          	div	s6,s6,s0
    3cf0:	00012c37          	lui	s8,0x12
    3cf4:	01890c33          	add	s8,s2,s8
    3cf8:	02cc2503          	lw	a0,44(s8) # 1202c <game+0x9ef4>
    3cfc:	00040593          	mv	a1,s0
    3d00:	00499a93          	slli	s5,s3,0x4
    3d04:	95dff0ef          	jal	ra,3660 <pixel>
    3d08:	00040593          	mv	a1,s0
    3d0c:	01548ab3          	add	s5,s1,s5
    3d10:	01650cb3          	add	s9,a0,s6
    3d14:	030c2503          	lw	a0,48(s8)
    3d18:	949ff0ef          	jal	ra,3660 <pixel>
    3d1c:	00ff07b7          	lui	a5,0xff0
    3d20:	00faa223          	sw	a5,4(s5)
    3d24:	ff0007b7          	lui	a5,0xff000
    3d28:	00ab0b33          	add	s6,s6,a0
    3d2c:	00278793          	addi	a5,a5,2 # ff000002 <__freertos_irq_stack_top+0xfefe4e82>
    3d30:	013aa423          	sw	s3,8(s5)
    3d34:	019a9023          	sh	s9,0(s5)
    3d38:	016a9123          	sh	s6,2(s5)
    3d3c:	00faa623          	sw	a5,12(s5)
    3d40:	00198993          	addi	s3,s3,1
    3d44:	3c000713          	li	a4,960
    3d48:	02874733          	div	a4,a4,s0
    3d4c:	00499793          	slli	a5,s3,0x4
    3d50:	00f487b3          	add	a5,s1,a5
    3d54:	ff000637          	lui	a2,0xff000
    3d58:	00079123          	sh	zero,2(a5)
    3d5c:	0137a423          	sw	s3,8(a5)
    3d60:	00000693          	li	a3,0
    3d64:	00198813          	addi	a6,s3,1
    3d68:	01800893          	li	a7,24
    3d6c:	02800313          	li	t1,40
    3d70:	00700e13          	li	t3,7
    3d74:	fff00e93          	li	t4,-1
    3d78:	01060593          	addi	a1,a2,16 # ff000010 <__freertos_irq_stack_top+0xfefe4e90>
    3d7c:	00e79023          	sh	a4,0(a5)
    3d80:	00ff0737          	lui	a4,0xff0
    3d84:	01570713          	addi	a4,a4,21 # ff0015 <__freertos_irq_stack_top+0xfd4e95>
    3d88:	00e7a223          	sw	a4,4(a5)
    3d8c:	00360713          	addi	a4,a2,3
    3d90:	00e7a623          	sw	a4,12(a5)
    3d94:	00012737          	lui	a4,0x12
    3d98:	00e90733          	add	a4,s2,a4
    3d9c:	04074703          	lbu	a4,64(a4) # 12040 <game+0x9f08>
    3da0:	00d80533          	add	a0,a6,a3
    3da4:	01078793          	addi	a5,a5,16
    3da8:	28e6ea63          	bltu	a3,a4,403c <game_export+0x45c>
    3dac:	00170713          	addi	a4,a4,1
    3db0:	000127b7          	lui	a5,0x12
    3db4:	00f907b3          	add	a5,s2,a5
    3db8:	01370733          	add	a4,a4,s3
    3dbc:	0417c803          	lbu	a6,65(a5) # 12041 <game+0x9f09>
    3dc0:	ff0005b7          	lui	a1,0xff000
    3dc4:	00471793          	slli	a5,a4,0x4
    3dc8:	00f487b3          	add	a5,s1,a5
    3dcc:	00000693          	li	a3,0
    3dd0:	01800893          	li	a7,24
    3dd4:	05000313          	li	t1,80
    3dd8:	00800e13          	li	t3,8
    3ddc:	fff00e93          	li	t4,-1
    3de0:	02058593          	addi	a1,a1,32 # ff000020 <__freertos_irq_stack_top+0xfefe4ea0>
    3de4:	00e68533          	add	a0,a3,a4
    3de8:	2906e663          	bltu	a3,a6,4074 <game_export+0x494>
    3dec:	000127b7          	lui	a5,0x12
    3df0:	00f907b3          	add	a5,s2,a5
    3df4:	00e80833          	add	a6,a6,a4
    3df8:	0147a703          	lw	a4,20(a5) # 12014 <game+0x9edc>
    3dfc:	0187a783          	lw	a5,24(a5)
    3e00:	000f4eb7          	lui	t4,0xf4
    3e04:	ff000f37          	lui	t5,0xff000
    3e08:	01412e23          	sw	s4,28(sp)
    3e0c:	00e12a23          	sw	a4,20(sp)
    3e10:	00f12c23          	sw	a5,24(sp)
    3e14:	01410e13          	addi	t3,sp,20
    3e18:	00080313          	mv	t1,a6
    3e1c:	00000513          	li	a0,0
    3e20:	240e8e93          	addi	t4,t4,576 # f4240 <__freertos_irq_stack_top+0xd90c0>
    3e24:	00600f93          	li	t6,6
    3e28:	02800993          	li	s3,40
    3e2c:	000183b7          	lui	t2,0x18
    3e30:	fff00a13          	li	s4,-1
    3e34:	030f0f13          	addi	t5,t5,48 # ff000030 <__freertos_irq_stack_top+0xfefe4eb0>
    3e38:	00a00a93          	li	s5,10
    3e3c:	00300293          	li	t0,3
    3e40:	03350733          	mul	a4,a0,s3
    3e44:	000e2883          	lw	a7,0(t3)
    3e48:	00431793          	slli	a5,t1,0x4
    3e4c:	00f487b3          	add	a5,s1,a5
    3e50:	00000693          	li	a3,0
    3e54:	6a038b13          	addi	s6,t2,1696 # 186a0 <game+0x10568>
    3e58:	08870713          	addi	a4,a4,136
    3e5c:	02875733          	divu	a4,a4,s0
    3e60:	03d8f8b3          	remu	a7,a7,t4
    3e64:	01071713          	slli	a4,a4,0x10
    3e68:	41075713          	srai	a4,a4,0x10
    3e6c:	03f50633          	mul	a2,a0,t6
    3e70:	01e60633          	add	a2,a2,t5
    3e74:	00469593          	slli	a1,a3,0x4
    3e78:	3e858593          	addi	a1,a1,1000
    3e7c:	0285d5b3          	divu	a1,a1,s0
    3e80:	00e79123          	sh	a4,2(a5)
    3e84:	01478323          	sb	s4,6(a5)
    3e88:	000783a3          	sb	zero,7(a5)
    3e8c:	01078793          	addi	a5,a5,16
    3e90:	feb79823          	sh	a1,-16(a5)
    3e94:	0368d5b3          	divu	a1,a7,s6
    3e98:	00958593          	addi	a1,a1,9
    3e9c:	feb79a23          	sh	a1,-12(a5)
    3ea0:	00d305b3          	add	a1,t1,a3
    3ea4:	feb7ac23          	sw	a1,-8(a5)
    3ea8:	00d605b3          	add	a1,a2,a3
    3eac:	feb7ae23          	sw	a1,-4(a5)
    3eb0:	00168693          	addi	a3,a3,1
    3eb4:	0368f8b3          	remu	a7,a7,s6
    3eb8:	035b5b33          	divu	s6,s6,s5
    3ebc:	fbf69ce3          	bne	a3,t6,3e74 <game_export+0x294>
    3ec0:	00150513          	addi	a0,a0,1
    3ec4:	00630313          	addi	t1,t1,6
    3ec8:	004e0e13          	addi	t3,t3,4
    3ecc:	f6551ae3          	bne	a0,t0,3e40 <game_export+0x260>
    3ed0:	000127b7          	lui	a5,0x12
    3ed4:	00f90933          	add	s2,s2,a5
    3ed8:	04294783          	lbu	a5,66(s2)
    3edc:	01280513          	addi	a0,a6,18
    3ee0:	1c079863          	bnez	a5,40b0 <game_export+0x4d0>
    3ee4:	00100793          	li	a5,1
    3ee8:	01400693          	li	a3,20
    3eec:	1cfb8463          	beq	s7,a5,40b4 <game_export+0x4d4>
    3ef0:	00451793          	slli	a5,a0,0x4
    3ef4:	00f484b3          	add	s1,s1,a5
    3ef8:	3e800793          	li	a5,1000
    3efc:	00a4a423          	sw	a0,8(s1)
    3f00:	00150513          	addi	a0,a0,1
    3f04:	0287d7b3          	divu	a5,a5,s0
    3f08:	00f49023          	sh	a5,0(s1)
    3f0c:	14000793          	li	a5,320
    3f10:	0287d7b3          	divu	a5,a5,s0
    3f14:	00f49123          	sh	a5,2(s1)
    3f18:	00ff07b7          	lui	a5,0xff0
    3f1c:	01678793          	addi	a5,a5,22 # ff0016 <__freertos_irq_stack_top+0xfd4e96>
    3f20:	00f4a223          	sw	a5,4(s1)
    3f24:	ff0007b7          	lui	a5,0xff000
    3f28:	06178793          	addi	a5,a5,97 # ff000061 <__freertos_irq_stack_top+0xfefe4ee1>
    3f2c:	00f4a623          	sw	a5,12(s1)
    3f30:	05c12083          	lw	ra,92(sp)
    3f34:	05812403          	lw	s0,88(sp)
    3f38:	05412483          	lw	s1,84(sp)
    3f3c:	05012903          	lw	s2,80(sp)
    3f40:	04c12983          	lw	s3,76(sp)
    3f44:	04812a03          	lw	s4,72(sp)
    3f48:	04412a83          	lw	s5,68(sp)
    3f4c:	04012b03          	lw	s6,64(sp)
    3f50:	03c12b83          	lw	s7,60(sp)
    3f54:	03812c03          	lw	s8,56(sp)
    3f58:	03412c83          	lw	s9,52(sp)
    3f5c:	03012d03          	lw	s10,48(sp)
    3f60:	02c12d83          	lw	s11,44(sp)
    3f64:	06010113          	addi	sp,sp,96
    3f68:	00008067          	ret
    3f6c:	000c5b83          	lhu	s7,0(s8)
    3f70:	00100713          	li	a4,1
    3f74:	00600c93          	li	s9,6
    3f78:	005b9693          	slli	a3,s7,0x5
    3f7c:	00d907b3          	add	a5,s2,a3
    3f80:	01a7c583          	lbu	a1,26(a5)
    3f84:	00e58663          	beq	a1,a4,3f90 <game_export+0x3b0>
    3f88:	01b7c603          	lbu	a2,27(a5)
    3f8c:	00260c93          	addi	s9,a2,2
    3f90:	00d90d33          	add	s10,s2,a3
    3f94:	000d2503          	lw	a0,0(s10)
    3f98:	00040593          	mv	a1,s0
    3f9c:	ec4ff0ef          	jal	ra,3660 <pixel>
    3fa0:	005c9793          	slli	a5,s9,0x5
    3fa4:	00fb07b3          	add	a5,s6,a5
    3fa8:	0087d583          	lhu	a1,8(a5)
    3fac:	0015d893          	srli	a7,a1,0x1
    3fb0:	411508b3          	sub	a7,a0,a7
    3fb4:	011585b3          	add	a1,a1,a7
    3fb8:	01112623          	sw	a7,12(sp)
    3fbc:	06b05c63          	blez	a1,4034 <game_export+0x454>
    3fc0:	00a7d783          	lhu	a5,10(a5)
    3fc4:	004d2503          	lw	a0,4(s10)
    3fc8:	00040593          	mv	a1,s0
    3fcc:	00f12423          	sw	a5,8(sp)
    3fd0:	e90ff0ef          	jal	ra,3660 <pixel>
    3fd4:	00812783          	lw	a5,8(sp)
    3fd8:	0017d593          	srli	a1,a5,0x1
    3fdc:	40b50533          	sub	a0,a0,a1
    3fe0:	00a787b3          	add	a5,a5,a0
    3fe4:	04f05863          	blez	a5,4034 <game_export+0x454>
    3fe8:	3c000793          	li	a5,960
    3fec:	0287c7b3          	div	a5,a5,s0
    3ff0:	00c12883          	lw	a7,12(sp)
    3ff4:	04f8d063          	bge	a7,a5,4034 <game_export+0x454>
    3ff8:	2d000793          	li	a5,720
    3ffc:	0287c7b3          	div	a5,a5,s0
    4000:	02f55a63          	bge	a0,a5,4034 <game_export+0x454>
    4004:	010d2683          	lw	a3,16(s10)
    4008:	00499793          	slli	a5,s3,0x4
    400c:	00f487b3          	add	a5,s1,a5
    4010:	00b69693          	slli	a3,a3,0xb
    4014:	0176e6b3          	or	a3,a3,s7
    4018:	0137a423          	sw	s3,8(a5)
    401c:	01179023          	sh	a7,0(a5)
    4020:	00a79123          	sh	a0,2(a5)
    4024:	01979223          	sh	s9,4(a5)
    4028:	01b79323          	sh	s11,6(a5)
    402c:	00d7a623          	sw	a3,12(a5)
    4030:	00198993          	addi	s3,s3,1
    4034:	002c0c13          	addi	s8,s8,2
    4038:	c81ff06f          	j	3cb8 <game_export+0xd8>
    403c:	03168633          	mul	a2,a3,a7
    4040:	01c79223          	sh	t3,4(a5)
    4044:	01d78323          	sb	t4,6(a5)
    4048:	000783a3          	sb	zero,7(a5)
    404c:	00a7a423          	sw	a0,8(a5)
    4050:	3e860613          	addi	a2,a2,1000
    4054:	02865633          	divu	a2,a2,s0
    4058:	00c79023          	sh	a2,0(a5)
    405c:	02835633          	divu	a2,t1,s0
    4060:	00c79123          	sh	a2,2(a5)
    4064:	00b68633          	add	a2,a3,a1
    4068:	00c7a623          	sw	a2,12(a5)
    406c:	00168693          	addi	a3,a3,1
    4070:	d31ff06f          	j	3da0 <game_export+0x1c0>
    4074:	03168633          	mul	a2,a3,a7
    4078:	01c79223          	sh	t3,4(a5)
    407c:	01d78323          	sb	t4,6(a5)
    4080:	000783a3          	sb	zero,7(a5)
    4084:	00a7a423          	sw	a0,8(a5)
    4088:	01078793          	addi	a5,a5,16
    408c:	3e860613          	addi	a2,a2,1000
    4090:	02865633          	divu	a2,a2,s0
    4094:	fec79823          	sh	a2,-16(a5)
    4098:	02835633          	divu	a2,t1,s0
    409c:	fec79923          	sh	a2,-14(a5)
    40a0:	00b68633          	add	a2,a3,a1
    40a4:	fec7ae23          	sw	a2,-4(a5)
    40a8:	00168693          	addi	a3,a3,1
    40ac:	d39ff06f          	j	3de4 <game_export+0x204>
    40b0:	01300693          	li	a3,19
    40b4:	44c00713          	li	a4,1100
    40b8:	02875733          	divu	a4,a4,s0
    40bc:	00451793          	slli	a5,a0,0x4
    40c0:	00f487b3          	add	a5,s1,a5
    40c4:	00a7a423          	sw	a0,8(a5)
    40c8:	00d79223          	sh	a3,4(a5)
    40cc:	01380513          	addi	a0,a6,19
    40d0:	00e79023          	sh	a4,0(a5)
    40d4:	02800713          	li	a4,40
    40d8:	02875733          	divu	a4,a4,s0
    40dc:	00e79123          	sh	a4,2(a5)
    40e0:	0ff00713          	li	a4,255
    40e4:	00e79323          	sh	a4,6(a5)
    40e8:	ff000737          	lui	a4,0xff000
    40ec:	06070713          	addi	a4,a4,96 # ff000060 <__freertos_irq_stack_top+0xfefe4ee0>
    40f0:	00e7a623          	sw	a4,12(a5)
    40f4:	dfdff06f          	j	3ef0 <game_export+0x310>
    40f8:	ffe00513          	li	a0,-2
    40fc:	00008067          	ret

00004100 <game_visual_init>:
    4100:	00b52023          	sw	a1,0(a0)
    4104:	00c52223          	sw	a2,4(a0)
    4108:	00052423          	sw	zero,8(a0)
    410c:	00008067          	ret

00004110 <game_visual_capture>:
    4110:	00452703          	lw	a4,4(a0)
    4114:	00052783          	lw	a5,0(a0)
    4118:	00e52023          	sw	a4,0(a0)
    411c:	00012737          	lui	a4,0x12
    4120:	00e58733          	add	a4,a1,a4
    4124:	00872683          	lw	a3,8(a4) # 12008 <game+0x9ed0>
    4128:	00c72703          	lw	a4,12(a4)
    412c:	00f52223          	sw	a5,4(a0)
    4130:	00d7a023          	sw	a3,0(a5)
    4134:	00e7a223          	sw	a4,4(a5)
    4138:	00000693          	li	a3,0
    413c:	00878793          	addi	a5,a5,8
    4140:	0005a703          	lw	a4,0(a1)
    4144:	01c5c803          	lbu	a6,28(a1)
    4148:	00000613          	li	a2,0
    414c:	00e7a023          	sw	a4,0(a5)
    4150:	0045a703          	lw	a4,4(a1)
    4154:	00e7a223          	sw	a4,4(a5)
    4158:	0085a703          	lw	a4,8(a1)
    415c:	00e7a423          	sw	a4,8(a5)
    4160:	00c5a703          	lw	a4,12(a1)
    4164:	00e7a623          	sw	a4,12(a5)
    4168:	0105a703          	lw	a4,16(a1)
    416c:	00b71713          	slli	a4,a4,0xb
    4170:	00d76733          	or	a4,a4,a3
    4174:	00e7a823          	sw	a4,16(a5)
    4178:	01e5c703          	lbu	a4,30(a1)
    417c:	00e78a23          	sb	a4,20(a5)
    4180:	01a5c703          	lbu	a4,26(a1)
    4184:	00e78aa3          	sb	a4,21(a5)
    4188:	00081663          	bnez	a6,4194 <game_visual_capture+0x84>
    418c:	fff70713          	addi	a4,a4,-1
    4190:	00173613          	seqz	a2,a4
    4194:	00168693          	addi	a3,a3,1
    4198:	00c78b23          	sb	a2,22(a5)
    419c:	80068713          	addi	a4,a3,-2048
    41a0:	02058593          	addi	a1,a1,32
    41a4:	01878793          	addi	a5,a5,24
    41a8:	f8071ce3          	bnez	a4,4140 <game_visual_capture+0x30>
    41ac:	00852783          	lw	a5,8(a0)
    41b0:	00100713          	li	a4,1
    41b4:	00f76663          	bltu	a4,a5,41c0 <game_visual_capture+0xb0>
    41b8:	00178793          	addi	a5,a5,1
    41bc:	00f52423          	sw	a5,8(a0)
    41c0:	00008067          	ret

000041c4 <game_visual_apply>:
    41c4:	fa010113          	addi	sp,sp,-96
    41c8:	03812c23          	sw	s8,56(sp)
    41cc:	04112e23          	sw	ra,92(sp)
    41d0:	04812c23          	sw	s0,88(sp)
    41d4:	04912a23          	sw	s1,84(sp)
    41d8:	05212823          	sw	s2,80(sp)
    41dc:	05312623          	sw	s3,76(sp)
    41e0:	05412423          	sw	s4,72(sp)
    41e4:	05512223          	sw	s5,68(sp)
    41e8:	05612023          	sw	s6,64(sp)
    41ec:	03712e23          	sw	s7,60(sp)
    41f0:	03912a23          	sw	s9,52(sp)
    41f4:	03a12823          	sw	s10,48(sp)
    41f8:	03b12623          	sw	s11,44(sp)
    41fc:	00c12823          	sw	a2,16(sp)
    4200:	00e12a23          	sw	a4,20(sp)
    4204:	00f12023          	sw	a5,0(sp)
    4208:	01112223          	sw	a7,4(sp)
    420c:	06012c03          	lw	s8,96(sp)
    4210:	4c050863          	beqz	a0,46e0 <game_visual_apply+0x51c>
    4214:	00050e13          	mv	t3,a0
    4218:	ffe00513          	li	a0,-2
    421c:	04058863          	beqz	a1,426c <game_visual_apply+0xa8>
    4220:	04060663          	beqz	a2,426c <game_visual_apply+0xa8>
    4224:	00068313          	mv	t1,a3
    4228:	04068263          	beqz	a3,426c <game_visual_apply+0xa8>
    422c:	040c0063          	beqz	s8,426c <game_visual_apply+0xa8>
    4230:	00100793          	li	a5,1
    4234:	00080b93          	mv	s7,a6
    4238:	00f88663          	beq	a7,a5,4244 <game_visual_apply+0x80>
    423c:	00400793          	li	a5,4
    4240:	02f89663          	bne	a7,a5,426c <game_visual_apply+0xa8>
    4244:	00010737          	lui	a4,0x10
    4248:	ffe00513          	li	a0,-2
    424c:	03776063          	bltu	a4,s7,426c <game_visual_apply+0xa8>
    4250:	00012683          	lw	a3,0(sp)
    4254:	00200793          	li	a5,2
    4258:	00d7ea63          	bltu	a5,a3,426c <game_visual_apply+0xa8>
    425c:	000c2023          	sw	zero,0(s8)
    4260:	000c2223          	sw	zero,4(s8)
    4264:	04069263          	bnez	a3,42a8 <game_visual_apply+0xe4>
    4268:	00000513          	li	a0,0
    426c:	05c12083          	lw	ra,92(sp)
    4270:	05812403          	lw	s0,88(sp)
    4274:	05412483          	lw	s1,84(sp)
    4278:	05012903          	lw	s2,80(sp)
    427c:	04c12983          	lw	s3,76(sp)
    4280:	04812a03          	lw	s4,72(sp)
    4284:	04412a83          	lw	s5,68(sp)
    4288:	04012b03          	lw	s6,64(sp)
    428c:	03c12b83          	lw	s7,60(sp)
    4290:	03812c03          	lw	s8,56(sp)
    4294:	03412c83          	lw	s9,52(sp)
    4298:	03012d03          	lw	s10,48(sp)
    429c:	02c12d83          	lw	s11,44(sp)
    42a0:	06010113          	addi	sp,sp,96
    42a4:	00008067          	ret
    42a8:	008e2783          	lw	a5,8(t3)
    42ac:	00100693          	li	a3,1
    42b0:	fff00513          	li	a0,-1
    42b4:	faf6fce3          	bgeu	a3,a5,426c <game_visual_apply+0xa8>
    42b8:	004e2783          	lw	a5,4(t3)
    42bc:	000e2c83          	lw	s9,0(t3)
    42c0:	00012637          	lui	a2,0x12
    42c4:	00c585b3          	add	a1,a1,a2
    42c8:	004cae83          	lw	t4,4(s9)
    42cc:	00f12423          	sw	a5,8(sp)
    42d0:	0405a603          	lw	a2,64(a1)
    42d4:	0047a783          	lw	a5,4(a5)
    42d8:	41d78d33          	sub	s10,a5,t4
    42dc:	f8e678e3          	bgeu	a2,a4,426c <game_visual_apply+0xa8>
    42e0:	00812703          	lw	a4,8(sp)
    42e4:	0085a603          	lw	a2,8(a1)
    42e8:	00072703          	lw	a4,0(a4) # 10000 <game+0x7ec8>
    42ec:	f8c710e3          	bne	a4,a2,426c <game_visual_apply+0xa8>
    42f0:	00c5a603          	lw	a2,12(a1)
    42f4:	f6c79ce3          	bne	a5,a2,426c <game_visual_apply+0xa8>
    42f8:	f60d0ae3          	beqz	s10,426c <game_visual_apply+0xa8>
    42fc:	00012603          	lw	a2,0(sp)
    4300:	00200793          	li	a5,2
    4304:	00d60463          	beq	a2,a3,430c <game_visual_apply+0x148>
    4308:	00100793          	li	a5,1
    430c:	fff00513          	li	a0,-1
    4310:	f5a7eee3          	bltu	a5,s10,426c <game_visual_apply+0xa8>
    4314:	000ca783          	lw	a5,0(s9)
    4318:	00fd07b3          	add	a5,s10,a5
    431c:	f4f718e3          	bne	a4,a5,426c <game_visual_apply+0xa8>
    4320:	00030a13          	mv	s4,t1
    4324:	00012623          	sw	zero,12(sp)
    4328:	00c12783          	lw	a5,12(sp)
    432c:	01412703          	lw	a4,20(sp)
    4330:	f2e78ce3          	beq	a5,a4,4268 <game_visual_apply+0xa4>
    4334:	004a5783          	lhu	a5,4(s4)
    4338:	00600713          	li	a4,6
    433c:	38e79063          	bne	a5,a4,46bc <game_visual_apply+0x4f8>
    4340:	00ca2603          	lw	a2,12(s4)
    4344:	01800793          	li	a5,24
    4348:	7ff67713          	andi	a4,a2,2047
    434c:	02f70733          	mul	a4,a4,a5
    4350:	00ec86b3          	add	a3,s9,a4
    4354:	01c6c783          	lbu	a5,28(a3)
    4358:	36078263          	beqz	a5,46bc <game_visual_apply+0x4f8>
    435c:	00812783          	lw	a5,8(sp)
    4360:	00e78733          	add	a4,a5,a4
    4364:	01c74783          	lbu	a5,28(a4)
    4368:	34078a63          	beqz	a5,46bc <game_visual_apply+0x4f8>
    436c:	01872583          	lw	a1,24(a4)
    4370:	0186a783          	lw	a5,24(a3)
    4374:	34b79463          	bne	a5,a1,46bc <game_visual_apply+0x4f8>
    4378:	34f61263          	bne	a2,a5,46bc <game_visual_apply+0x4f8>
    437c:	01e6c783          	lbu	a5,30(a3)
    4380:	32078e63          	beqz	a5,46bc <game_visual_apply+0x4f8>
    4384:	01e74783          	lbu	a5,30(a4)
    4388:	32078a63          	beqz	a5,46bc <game_visual_apply+0x4f8>
    438c:	01072503          	lw	a0,16(a4)
    4390:	0106a783          	lw	a5,16(a3)
    4394:	32a79463          	bne	a5,a0,46bc <game_visual_apply+0x4f8>
    4398:	01472583          	lw	a1,20(a4)
    439c:	0146a783          	lw	a5,20(a3)
    43a0:	30b79e63          	bne	a5,a1,46bc <game_visual_apply+0x4f8>
    43a4:	00872b03          	lw	s6,8(a4)
    43a8:	03a52fb3          	mulhsu	t6,a0,s10
    43ac:	41fb5793          	srai	a5,s6,0x1f
    43b0:	00f12c23          	sw	a5,24(sp)
    43b4:	0086a783          	lw	a5,8(a3)
    43b8:	41fb5613          	srai	a2,s6,0x1f
    43bc:	41f7d413          	srai	s0,a5,0x1f
    43c0:	40fb02b3          	sub	t0,s6,a5
    43c4:	005b3e33          	sltu	t3,s6,t0
    43c8:	40860633          	sub	a2,a2,s0
    43cc:	41c60633          	sub	a2,a2,t3
    43d0:	02ad0e33          	mul	t3,s10,a0
    43d4:	2fc29463          	bne	t0,t3,46bc <game_visual_apply+0x4f8>
    43d8:	2ff61263          	bne	a2,t6,46bc <game_visual_apply+0x4f8>
    43dc:	00c72983          	lw	s3,12(a4)
    43e0:	03a5a4b3          	mulhsu	s1,a1,s10
    43e4:	41f9d713          	srai	a4,s3,0x1f
    43e8:	00e12c23          	sw	a4,24(sp)
    43ec:	00c6a703          	lw	a4,12(a3)
    43f0:	41f9d693          	srai	a3,s3,0x1f
    43f4:	41f75d93          	srai	s11,a4,0x1f
    43f8:	40e98fb3          	sub	t6,s3,a4
    43fc:	01f9b3b3          	sltu	t2,s3,t6
    4400:	41b686b3          	sub	a3,a3,s11
    4404:	407686b3          	sub	a3,a3,t2
    4408:	02bd03b3          	mul	t2,s10,a1
    440c:	2a7f9863          	bne	t6,t2,46bc <game_visual_apply+0x4f8>
    4410:	2a969663          	bne	a3,s1,46bc <game_visual_apply+0x4f8>
    4414:	00012803          	lw	a6,0(sp)
    4418:	00100393          	li	t2,1
    441c:	18781e63          	bne	a6,t2,45b8 <game_visual_apply+0x3f4>
    4420:	037284b3          	mul	s1,t0,s7
    4424:	000105b7          	lui	a1,0x10
    4428:	fff58593          	addi	a1,a1,-1 # ffff <game+0x7ec7>
    442c:	03760633          	mul	a2,a2,s7
    4430:	0372b2b3          	mulhu	t0,t0,s7
    4434:	00560633          	add	a2,a2,t0
    4438:	41f65513          	srai	a0,a2,0x1f
    443c:	00b57533          	and	a0,a0,a1
    4440:	009504b3          	add	s1,a0,s1
    4444:	00a4b533          	sltu	a0,s1,a0
    4448:	00c50533          	add	a0,a0,a2
    444c:	01051613          	slli	a2,a0,0x10
    4450:	0104d493          	srli	s1,s1,0x10
    4454:	009664b3          	or	s1,a2,s1
    4458:	037686b3          	mul	a3,a3,s7
    445c:	41055513          	srai	a0,a0,0x10
    4460:	00850533          	add	a0,a0,s0
    4464:	00f487b3          	add	a5,s1,a5
    4468:	0097b4b3          	sltu	s1,a5,s1
    446c:	00078a93          	mv	s5,a5
    4470:	00a484b3          	add	s1,s1,a0
    4474:	037fb633          	mulhu	a2,t6,s7
    4478:	037f8433          	mul	s0,t6,s7
    447c:	00c68fb3          	add	t6,a3,a2
    4480:	41ffd693          	srai	a3,t6,0x1f
    4484:	00b6f6b3          	and	a3,a3,a1
    4488:	00868433          	add	s0,a3,s0
    448c:	00d436b3          	sltu	a3,s0,a3
    4490:	01f686b3          	add	a3,a3,t6
    4494:	01069613          	slli	a2,a3,0x10
    4498:	01045413          	srli	s0,s0,0x10
    449c:	00866433          	or	s0,a2,s0
    44a0:	00e40733          	add	a4,s0,a4
    44a4:	4106d693          	srai	a3,a3,0x10
    44a8:	00873433          	sltu	s0,a4,s0
    44ac:	01b686b3          	add	a3,a3,s11
    44b0:	00070913          	mv	s2,a4
    44b4:	00d40433          	add	s0,s0,a3
    44b8:	800006b7          	lui	a3,0x80000
    44bc:	00da8633          	add	a2,s5,a3
    44c0:	01563633          	sltu	a2,a2,s5
    44c4:	00960633          	add	a2,a2,s1
    44c8:	1e061a63          	bnez	a2,46bc <game_visual_apply+0x4f8>
    44cc:	00d906b3          	add	a3,s2,a3
    44d0:	0126b6b3          	sltu	a3,a3,s2
    44d4:	008686b3          	add	a3,a3,s0
    44d8:	1e069263          	bnez	a3,46bc <game_visual_apply+0x4f8>
    44dc:	00412783          	lw	a5,4(sp)
    44e0:	0187d693          	srli	a3,a5,0x18
    44e4:	00879613          	slli	a2,a5,0x8
    44e8:	160ac263          	bltz	s5,464c <game_visual_apply+0x488>
    44ec:	000a8513          	mv	a0,s5
    44f0:	00048593          	mv	a1,s1
    44f4:	00c12e23          	sw	a2,28(sp)
    44f8:	00d12c23          	sw	a3,24(sp)
    44fc:	710010ef          	jal	ra,5c0c <__divdi3>
    4500:	01812683          	lw	a3,24(sp)
    4504:	01c12603          	lw	a2,28(sp)
    4508:	01012783          	lw	a5,16(sp)
    450c:	0c87d583          	lhu	a1,200(a5)
    4510:	0ca7dd83          	lhu	s11,202(a5)
    4514:	0015d593          	srli	a1,a1,0x1
    4518:	40b50fb3          	sub	t6,a0,a1
    451c:	01f12c23          	sw	t6,24(sp)
    4520:	000085b7          	lui	a1,0x8
    4524:	001ddd93          	srli	s11,s11,0x1
    4528:	00bf85b3          	add	a1,t6,a1
    452c:	00010537          	lui	a0,0x10
    4530:	14094a63          	bltz	s2,4684 <game_visual_apply+0x4c0>
    4534:	18a5f463          	bgeu	a1,a0,46bc <game_visual_apply+0x4f8>
    4538:	00090513          	mv	a0,s2
    453c:	00040593          	mv	a1,s0
    4540:	6cc010ef          	jal	ra,5c0c <__divdi3>
    4544:	01812f83          	lw	t6,24(sp)
    4548:	41b50533          	sub	a0,a0,s11
    454c:	000086b7          	lui	a3,0x8
    4550:	16d55663          	bge	a0,a3,46bc <game_visual_apply+0x4f8>
    4554:	41fb5793          	srai	a5,s6,0x1f
    4558:	0097c663          	blt	a5,s1,4564 <game_visual_apply+0x3a0>
    455c:	16f49a63          	bne	s1,a5,46d0 <game_visual_apply+0x50c>
    4560:	175b7863          	bgeu	s6,s5,46d0 <game_visual_apply+0x50c>
    4564:	416a88b3          	sub	a7,s5,s6
    4568:	41f9d793          	srai	a5,s3,0x1f
    456c:	0087c663          	blt	a5,s0,4578 <game_visual_apply+0x3b4>
    4570:	16f41463          	bne	s0,a5,46d8 <game_visual_apply+0x514>
    4574:	1729f263          	bgeu	s3,s2,46d8 <game_visual_apply+0x514>
    4578:	41390e33          	sub	t3,s2,s3
    457c:	01c8f463          	bgeu	a7,t3,4584 <game_visual_apply+0x3c0>
    4580:	000e0893          	mv	a7,t3
    4584:	004c2783          	lw	a5,4(s8)
    4588:	0117f463          	bgeu	a5,a7,4590 <game_visual_apply+0x3cc>
    458c:	011c2223          	sw	a7,4(s8)
    4590:	000a1783          	lh	a5,0(s4)
    4594:	01f79663          	bne	a5,t6,45a0 <game_visual_apply+0x3dc>
    4598:	002a1783          	lh	a5,2(s4)
    459c:	12f50063          	beq	a0,a5,46bc <game_visual_apply+0x4f8>
    45a0:	000c2783          	lw	a5,0(s8)
    45a4:	01fa1023          	sh	t6,0(s4)
    45a8:	00aa1123          	sh	a0,2(s4)
    45ac:	00178793          	addi	a5,a5,1
    45b0:	00fc2023          	sw	a5,0(s8)
    45b4:	1080006f          	j	46bc <game_visual_apply+0x4f8>
    45b8:	02ab84b3          	mul	s1,s7,a0
    45bc:	000106b7          	lui	a3,0x10
    45c0:	fff68693          	addi	a3,a3,-1 # ffff <game+0x7ec7>
    45c4:	41fb5713          	srai	a4,s6,0x1f
    45c8:	03752533          	mulhsu	a0,a0,s7
    45cc:	02bb8433          	mul	s0,s7,a1
    45d0:	41f55793          	srai	a5,a0,0x1f
    45d4:	00d7f7b3          	and	a5,a5,a3
    45d8:	009784b3          	add	s1,a5,s1
    45dc:	00f4b7b3          	sltu	a5,s1,a5
    45e0:	00a78533          	add	a0,a5,a0
    45e4:	01051793          	slli	a5,a0,0x10
    45e8:	41055513          	srai	a0,a0,0x10
    45ec:	00e50533          	add	a0,a0,a4
    45f0:	0104d493          	srli	s1,s1,0x10
    45f4:	0375a5b3          	mulhsu	a1,a1,s7
    45f8:	0097e4b3          	or	s1,a5,s1
    45fc:	016487b3          	add	a5,s1,s6
    4600:	0097b4b3          	sltu	s1,a5,s1
    4604:	00078a93          	mv	s5,a5
    4608:	41f9d793          	srai	a5,s3,0x1f
    460c:	00a484b3          	add	s1,s1,a0
    4610:	41f5d713          	srai	a4,a1,0x1f
    4614:	00d77733          	and	a4,a4,a3
    4618:	00870433          	add	s0,a4,s0
    461c:	00e43733          	sltu	a4,s0,a4
    4620:	00b705b3          	add	a1,a4,a1
    4624:	01059713          	slli	a4,a1,0x10
    4628:	01045413          	srli	s0,s0,0x10
    462c:	00876433          	or	s0,a4,s0
    4630:	01340733          	add	a4,s0,s3
    4634:	4105d593          	srai	a1,a1,0x10
    4638:	00873433          	sltu	s0,a4,s0
    463c:	00f585b3          	add	a1,a1,a5
    4640:	00070913          	mv	s2,a4
    4644:	00b40433          	add	s0,s0,a1
    4648:	e71ff06f          	j	44b8 <game_visual_apply+0x2f4>
    464c:	41560533          	sub	a0,a2,s5
    4650:	00a63fb3          	sltu	t6,a2,a0
    4654:	409685b3          	sub	a1,a3,s1
    4658:	41f585b3          	sub	a1,a1,t6
    465c:	00153f93          	seqz	t6,a0
    4660:	41f585b3          	sub	a1,a1,t6
    4664:	fff50513          	addi	a0,a0,-1 # ffff <game+0x7ec7>
    4668:	00c12e23          	sw	a2,28(sp)
    466c:	00d12c23          	sw	a3,24(sp)
    4670:	59c010ef          	jal	ra,5c0c <__divdi3>
    4674:	01c12603          	lw	a2,28(sp)
    4678:	01812683          	lw	a3,24(sp)
    467c:	40a00533          	neg	a0,a0
    4680:	e89ff06f          	j	4508 <game_visual_apply+0x344>
    4684:	02a5fc63          	bgeu	a1,a0,46bc <game_visual_apply+0x4f8>
    4688:	41260533          	sub	a0,a2,s2
    468c:	00a632b3          	sltu	t0,a2,a0
    4690:	408685b3          	sub	a1,a3,s0
    4694:	405585b3          	sub	a1,a1,t0
    4698:	00153293          	seqz	t0,a0
    469c:	405585b3          	sub	a1,a1,t0
    46a0:	fff50513          	addi	a0,a0,-1
    46a4:	568010ef          	jal	ra,5c0c <__divdi3>
    46a8:	40a00533          	neg	a0,a0
    46ac:	41b50533          	sub	a0,a0,s11
    46b0:	ffff86b7          	lui	a3,0xffff8
    46b4:	01812f83          	lw	t6,24(sp)
    46b8:	e8d55ae3          	bge	a0,a3,454c <game_visual_apply+0x388>
    46bc:	00c12783          	lw	a5,12(sp)
    46c0:	010a0a13          	addi	s4,s4,16
    46c4:	00178793          	addi	a5,a5,1
    46c8:	00f12623          	sw	a5,12(sp)
    46cc:	c5dff06f          	j	4328 <game_visual_apply+0x164>
    46d0:	415b08b3          	sub	a7,s6,s5
    46d4:	e95ff06f          	j	4568 <game_visual_apply+0x3a4>
    46d8:	41298e33          	sub	t3,s3,s2
    46dc:	ea1ff06f          	j	457c <game_visual_apply+0x3b8>
    46e0:	ffe00513          	li	a0,-2
    46e4:	b89ff06f          	j	426c <game_visual_apply+0xa8>

000046e8 <now>:
    46e8:	f8b0c7b7          	lui	a5,0xf8b0c
    46ec:	ff87a503          	lw	a0,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af0e78>
    46f0:	00008067          	ret

000046f4 <work_size>:
    46f4:	00050e13          	mv	t3,a0
    46f8:	00000313          	li	t1,0
    46fc:	000e1537          	lui	a0,0xe1
    4700:	00000893          	li	a7,0
    4704:	50000f13          	li	t5,1280
    4708:	2d000f93          	li	t6,720
    470c:	00c31863          	bne	t1,a2,471c <work_size+0x28>
    4710:	00088463          	beqz	a7,4718 <work_size+0x24>
    4714:	fff00513          	li	a0,-1
    4718:	00008067          	ret
    471c:	0045d703          	lhu	a4,4(a1) # 8004 <records+0x11c>
    4720:	00059683          	lh	a3,0(a1)
    4724:	00571713          	slli	a4,a4,0x5
    4728:	00ee0733          	add	a4,t3,a4
    472c:	00068813          	mv	a6,a3
    4730:	0006d463          	bgez	a3,4738 <work_size+0x44>
    4734:	00000813          	li	a6,0
    4738:	00875783          	lhu	a5,8(a4)
    473c:	01081813          	slli	a6,a6,0x10
    4740:	41085813          	srai	a6,a6,0x10
    4744:	00d787b3          	add	a5,a5,a3
    4748:	00ff5463          	bge	t5,a5,4750 <work_size+0x5c>
    474c:	50000793          	li	a5,1280
    4750:	04f85a63          	bge	a6,a5,47a4 <work_size+0xb0>
    4754:	00259e83          	lh	t4,2(a1)
    4758:	000e8693          	mv	a3,t4
    475c:	000ed463          	bgez	t4,4764 <work_size+0x70>
    4760:	00000693          	li	a3,0
    4764:	00a75703          	lhu	a4,10(a4)
    4768:	01069693          	slli	a3,a3,0x10
    476c:	4106d693          	srai	a3,a3,0x10
    4770:	01d70733          	add	a4,a4,t4
    4774:	00efd463          	bge	t6,a4,477c <work_size+0x88>
    4778:	2d000713          	li	a4,720
    477c:	02e6d463          	bge	a3,a4,47a4 <work_size+0xb0>
    4780:	40d70733          	sub	a4,a4,a3
    4784:	410787b3          	sub	a5,a5,a6
    4788:	02e786b3          	mul	a3,a5,a4
    478c:	02e797b3          	mulh	a5,a5,a4
    4790:	00d50733          	add	a4,a0,a3
    4794:	00a736b3          	sltu	a3,a4,a0
    4798:	00070513          	mv	a0,a4
    479c:	00f887b3          	add	a5,a7,a5
    47a0:	00f688b3          	add	a7,a3,a5
    47a4:	00130313          	addi	t1,t1,1
    47a8:	01058593          	addi	a1,a1,16
    47ac:	f61ff06f          	j	470c <work_size+0x18>

000047b0 <_putchar>:
    47b0:	f8010737          	lui	a4,0xf8010
    47b4:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff4e84>
    47b8:	0107d793          	srli	a5,a5,0x10
    47bc:	0ff7f793          	zext.b	a5,a5
    47c0:	fe078ae3          	beqz	a5,47b4 <_putchar+0x4>
    47c4:	00a72023          	sw	a0,0(a4)
    47c8:	00008067          	ret

000047cc <bsp_printf>:
    47cc:	f8010113          	addi	sp,sp,-128
    47d0:	06f12a23          	sw	a5,116(sp)
    47d4:	06410793          	addi	a5,sp,100
    47d8:	05212823          	sw	s2,80(sp)
    47dc:	05312623          	sw	s3,76(sp)
    47e0:	05412423          	sw	s4,72(sp)
    47e4:	05512223          	sw	s5,68(sp)
    47e8:	05612023          	sw	s6,64(sp)
    47ec:	03712e23          	sw	s7,60(sp)
    47f0:	04112e23          	sw	ra,92(sp)
    47f4:	04812c23          	sw	s0,88(sp)
    47f8:	04912a23          	sw	s1,84(sp)
    47fc:	03812c23          	sw	s8,56(sp)
    4800:	03912a23          	sw	s9,52(sp)
    4804:	00050993          	mv	s3,a0
    4808:	06b12223          	sw	a1,100(sp)
    480c:	06c12423          	sw	a2,104(sp)
    4810:	06d12623          	sw	a3,108(sp)
    4814:	06e12823          	sw	a4,112(sp)
    4818:	07012c23          	sw	a6,120(sp)
    481c:	07112e23          	sw	a7,124(sp)
    4820:	00f12623          	sw	a5,12(sp)
    4824:	00000913          	li	s2,0
    4828:	06600a13          	li	s4,102
    482c:	07300a93          	li	s5,115
    4830:	07800b13          	li	s6,120
    4834:	06300b93          	li	s7,99
    4838:	012987b3          	add	a5,s3,s2
    483c:	0007c503          	lbu	a0,0(a5)
    4840:	02051c63          	bnez	a0,4878 <bsp_printf+0xac>
    4844:	05c12083          	lw	ra,92(sp)
    4848:	05812403          	lw	s0,88(sp)
    484c:	05412483          	lw	s1,84(sp)
    4850:	05012903          	lw	s2,80(sp)
    4854:	04c12983          	lw	s3,76(sp)
    4858:	04812a03          	lw	s4,72(sp)
    485c:	04412a83          	lw	s5,68(sp)
    4860:	04012b03          	lw	s6,64(sp)
    4864:	03c12b83          	lw	s7,60(sp)
    4868:	03812c03          	lw	s8,56(sp)
    486c:	03412c83          	lw	s9,52(sp)
    4870:	08010113          	addi	sp,sp,128
    4874:	00008067          	ret
    4878:	02500793          	li	a5,37
    487c:	0cf51463          	bne	a0,a5,4944 <bsp_printf+0x178>
    4880:	06400713          	li	a4,100
    4884:	05800693          	li	a3,88
    4888:	00190913          	addi	s2,s2,1
    488c:	012987b3          	add	a5,s3,s2
    4890:	0007c783          	lbu	a5,0(a5)
    4894:	0c078863          	beqz	a5,4964 <bsp_printf+0x198>
    4898:	15478a63          	beq	a5,s4,49ec <bsp_printf+0x220>
    489c:	04fa6863          	bltu	s4,a5,48ec <bsp_printf+0x120>
    48a0:	09778a63          	beq	a5,s7,4934 <bsp_printf+0x168>
    48a4:	0ce78a63          	beq	a5,a4,4978 <bsp_printf+0x1ac>
    48a8:	fed790e3          	bne	a5,a3,4888 <bsp_printf+0xbc>
    48ac:	00c12783          	lw	a5,12(sp)
    48b0:	000074b7          	lui	s1,0x7
    48b4:	01c00413          	li	s0,28
    48b8:	0007ac83          	lw	s9,0(a5)
    48bc:	00478713          	addi	a4,a5,4
    48c0:	00e12623          	sw	a4,12(sp)
    48c4:	d2848493          	addi	s1,s1,-728 # 6d28 <digits+0x60>
    48c8:	ffc00c13          	li	s8,-4
    48cc:	008cd7b3          	srl	a5,s9,s0
    48d0:	00f7f793          	andi	a5,a5,15
    48d4:	00f487b3          	add	a5,s1,a5
    48d8:	0007c503          	lbu	a0,0(a5)
    48dc:	ffc40413          	addi	s0,s0,-4
    48e0:	ed1ff0ef          	jal	ra,47b0 <_putchar>
    48e4:	ff8414e3          	bne	s0,s8,48cc <bsp_printf+0x100>
    48e8:	07c0006f          	j	4964 <bsp_printf+0x198>
    48ec:	07578063          	beq	a5,s5,494c <bsp_printf+0x180>
    48f0:	f9679ce3          	bne	a5,s6,4888 <bsp_printf+0xbc>
    48f4:	00c12783          	lw	a5,12(sp)
    48f8:	000074b7          	lui	s1,0x7
    48fc:	01c00413          	li	s0,28
    4900:	0007ac83          	lw	s9,0(a5)
    4904:	00478713          	addi	a4,a5,4
    4908:	00e12623          	sw	a4,12(sp)
    490c:	d3c48493          	addi	s1,s1,-708 # 6d3c <digits+0x74>
    4910:	ffc00c13          	li	s8,-4
    4914:	008cd7b3          	srl	a5,s9,s0
    4918:	00f7f793          	andi	a5,a5,15
    491c:	00f487b3          	add	a5,s1,a5
    4920:	0007c503          	lbu	a0,0(a5)
    4924:	ffc40413          	addi	s0,s0,-4
    4928:	e89ff0ef          	jal	ra,47b0 <_putchar>
    492c:	ff8414e3          	bne	s0,s8,4914 <bsp_printf+0x148>
    4930:	0340006f          	j	4964 <bsp_printf+0x198>
    4934:	00c12783          	lw	a5,12(sp)
    4938:	0007c503          	lbu	a0,0(a5)
    493c:	00478713          	addi	a4,a5,4
    4940:	00e12623          	sw	a4,12(sp)
    4944:	e6dff0ef          	jal	ra,47b0 <_putchar>
    4948:	01c0006f          	j	4964 <bsp_printf+0x198>
    494c:	00c12783          	lw	a5,12(sp)
    4950:	0007a403          	lw	s0,0(a5)
    4954:	00478713          	addi	a4,a5,4
    4958:	00e12623          	sw	a4,12(sp)
    495c:	00044503          	lbu	a0,0(s0)
    4960:	00051663          	bnez	a0,496c <bsp_printf+0x1a0>
    4964:	00190913          	addi	s2,s2,1
    4968:	ed1ff06f          	j	4838 <bsp_printf+0x6c>
    496c:	00140413          	addi	s0,s0,1
    4970:	e41ff0ef          	jal	ra,47b0 <_putchar>
    4974:	fe9ff06f          	j	495c <bsp_printf+0x190>
    4978:	00c12783          	lw	a5,12(sp)
    497c:	0007a483          	lw	s1,0(a5)
    4980:	00478713          	addi	a4,a5,4
    4984:	00e12623          	sw	a4,12(sp)
    4988:	0004d863          	bgez	s1,4998 <bsp_printf+0x1cc>
    498c:	02d00513          	li	a0,45
    4990:	e21ff0ef          	jal	ra,47b0 <_putchar>
    4994:	409004b3          	neg	s1,s1
    4998:	01010413          	addi	s0,sp,16
    499c:	00040c13          	mv	s8,s0
    49a0:	00a00713          	li	a4,10
    49a4:	00049e63          	bnez	s1,49c0 <bsp_printf+0x1f4>
    49a8:	01840c63          	beq	s0,s8,49c0 <bsp_printf+0x1f4>
    49ac:	fff44503          	lbu	a0,-1(s0)
    49b0:	fff40413          	addi	s0,s0,-1
    49b4:	dfdff0ef          	jal	ra,47b0 <_putchar>
    49b8:	ff841ae3          	bne	s0,s8,49ac <bsp_printf+0x1e0>
    49bc:	fa9ff06f          	j	4964 <bsp_printf+0x198>
    49c0:	02e4e7b3          	rem	a5,s1,a4
    49c4:	00140413          	addi	s0,s0,1
    49c8:	03078793          	addi	a5,a5,48
    49cc:	02e4c4b3          	div	s1,s1,a4
    49d0:	fef40fa3          	sb	a5,-1(s0)
    49d4:	fd1ff06f          	j	49a4 <bsp_printf+0x1d8>
    49d8:	00140413          	addi	s0,s0,1
    49dc:	dd5ff0ef          	jal	ra,47b0 <_putchar>
    49e0:	00044503          	lbu	a0,0(s0)
    49e4:	fe051ae3          	bnez	a0,49d8 <bsp_printf+0x20c>
    49e8:	f7dff06f          	j	4964 <bsp_printf+0x198>
    49ec:	00007437          	lui	s0,0x7
    49f0:	cdc40413          	addi	s0,s0,-804 # 6cdc <digits+0x14>
    49f4:	fedff06f          	j	49e0 <bsp_printf+0x214>

000049f8 <stop>:
    49f8:	00050593          	mv	a1,a0
    49fc:	00007537          	lui	a0,0x7
    4a00:	ff010113          	addi	sp,sp,-16
    4a04:	d5050513          	addi	a0,a0,-688 # 6d50 <digits+0x88>
    4a08:	00112623          	sw	ra,12(sp)
    4a0c:	dc1ff0ef          	jal	ra,47cc <bsp_printf>
    4a10:	00000013          	nop
    4a14:	ffdff06f          	j	4a10 <stop+0x18>

00004a18 <game_run>:
    4a18:	ed010113          	addi	sp,sp,-304
    4a1c:	f80107b7          	lui	a5,0xf8010
    4a20:	12112623          	sw	ra,300(sp)
    4a24:	12812423          	sw	s0,296(sp)
    4a28:	12912223          	sw	s1,292(sp)
    4a2c:	13212023          	sw	s2,288(sp)
    4a30:	11312e23          	sw	s3,284(sp)
    4a34:	11412c23          	sw	s4,280(sp)
    4a38:	11512a23          	sw	s5,276(sp)
    4a3c:	11612823          	sw	s6,272(sp)
    4a40:	11712623          	sw	s7,268(sp)
    4a44:	11812423          	sw	s8,264(sp)
    4a48:	11912223          	sw	s9,260(sp)
    4a4c:	11a12023          	sw	s10,256(sp)
    4a50:	0fb12e23          	sw	s11,252(sp)
    4a54:	00a12a23          	sw	a0,20(sp)
    4a58:	0ab00713          	li	a4,171
    4a5c:	00e7a423          	sw	a4,8(a5) # f8010008 <__freertos_irq_stack_top+0xf7ff4e88>
    4a60:	00700713          	li	a4,7
    4a64:	00e7a623          	sw	a4,12(a5)
    4a68:	00200793          	li	a5,2
    4a6c:	00b7f663          	bgeu	a5,a1,4a78 <game_run+0x60>
    4a70:	00200513          	li	a0,2
    4a74:	f85ff0ef          	jal	ra,49f8 <stop>
    4a78:	f8102537          	lui	a0,0xf8102
    4a7c:	00058413          	mv	s0,a1
    4a80:	bd8fd0ef          	jal	ra,1e58 <platform_init>
    4a84:	fe0516e3          	bnez	a0,4a70 <game_run+0x58>
    4a88:	f81027b7          	lui	a5,0xf8102
    4a8c:	0087a783          	lw	a5,8(a5) # f8102008 <__freertos_irq_stack_top+0xf80e6e88>
    4a90:	00f12e23          	sw	a5,28(sp)
    4a94:	00079663          	bnez	a5,4aa0 <game_run+0x88>
    4a98:	00300513          	li	a0,3
    4a9c:	fd9ff06f          	j	4a74 <game_run+0x5c>
    4aa0:	01412583          	lw	a1,20(sp)
    4aa4:	00007537          	lui	a0,0x7
    4aa8:	00300893          	li	a7,3
    4aac:	00100813          	li	a6,1
    4ab0:	20000693          	li	a3,512
    4ab4:	04000793          	li	a5,64
    4ab8:	00100713          	li	a4,1
    4abc:	00040613          	mv	a2,s0
    4ac0:	d6850513          	addi	a0,a0,-664 # 6d68 <digits+0xa0>
    4ac4:	00012223          	sw	zero,4(sp)
    4ac8:	00012023          	sw	zero,0(sp)
    4acc:	d01ff0ef          	jal	ra,47cc <bsp_printf>
    4ad0:	000084b7          	lui	s1,0x8
    4ad4:	013535b7          	lui	a1,0x1353
    4ad8:	83958593          	addi	a1,a1,-1991 # 1352839 <__freertos_irq_stack_top+0x13376b9>
    4adc:	13848513          	addi	a0,s1,312 # 8138 <game>
    4ae0:	f2cfd0ef          	jal	ra,220c <game_init>
    4ae4:	00012737          	lui	a4,0x12
    4ae8:	13848793          	addi	a5,s1,312
    4aec:	00e787b3          	add	a5,a5,a4
    4af0:	00007537          	lui	a0,0x7
    4af4:	3e800713          	li	a4,1000
    4af8:	04e79223          	sh	a4,68(a5)
    4afc:	00100613          	li	a2,1
    4b00:	00100713          	li	a4,1
    4b04:	3e800593          	li	a1,1000
    4b08:	dd050513          	addi	a0,a0,-560 # 6dd0 <digits+0x108>
    4b0c:	04e78323          	sb	a4,70(a5)
    4b10:	cbdff0ef          	jal	ra,47cc <bsp_printf>
    4b14:	98c18513          	addi	a0,gp,-1652 # 707c <history>
    4b18:	00910637          	lui	a2,0x910
    4b1c:	009005b7          	lui	a1,0x900
    4b20:	de0ff0ef          	jal	ra,4100 <game_visual_init>
    4b24:	01412783          	lw	a5,20(sp)
    4b28:	0001aa37          	lui	s4,0x1a
    4b2c:	138a0a13          	addi	s4,s4,312 # 1a138 <game+0x12000>
    4b30:	00079a63          	bnez	a5,4b44 <game_run+0x12c>
    4b34:	00040863          	beqz	s0,4b44 <game_run+0x12c>
    4b38:	13848593          	addi	a1,s1,312
    4b3c:	98c18513          	addi	a0,gp,-1652 # 707c <history>
    4b40:	dd0ff0ef          	jal	ra,4110 <game_visual_capture>
    4b44:	000087b7          	lui	a5,0x8
    4b48:	0c878c13          	addi	s8,a5,200 # 80c8 <scenes>
    4b4c:	000014b7          	lui	s1,0x1
    4b50:	0c878793          	addi	a5,a5,200
    4b54:	00000d13          	li	s10,0
    4b58:	00810bb7          	lui	s7,0x810
    4b5c:	08f12223          	sw	a5,132(sp)
    4b60:	000109b7          	lui	s3,0x10
    4b64:	02000a93          	li	s5,32
    4b68:	00009b37          	lui	s6,0x9
    4b6c:	84148913          	addi	s2,s1,-1983 # 841 <CUSTOM2+0x7e6>
    4b70:	00100713          	li	a4,1
    4b74:	0000c6b7          	lui	a3,0xc
    4b78:	00800637          	lui	a2,0x800
    4b7c:	008005b7          	lui	a1,0x800
    4b80:	000b8513          	mv	a0,s7
    4b84:	b01fe0ef          	jal	ra,3684 <game_assets_init>
    4b88:	00055a63          	bgez	a0,4b9c <game_run+0x184>
    4b8c:	00400513          	li	a0,4
    4b90:	ee5ff06f          	j	4a74 <game_run+0x5c>
    4b94:	00100d13          	li	s10,1
    4b98:	fd9ff06f          	j	4b70 <game_run+0x158>
    4b9c:	00800637          	lui	a2,0x800
    4ba0:	00c50633          	add	a2,a0,a2
    4ba4:	40a986b3          	sub	a3,s3,a0
    4ba8:	00100713          	li	a4,1
    4bac:	00060593          	mv	a1,a2
    4bb0:	000b8513          	mv	a0,s7
    4bb4:	c8cfe0ef          	jal	ra,3040 <game_hud_assets>
    4bb8:	fc054ae3          	bltz	a0,4b8c <game_run+0x174>
    4bbc:	01412783          	lw	a5,20(sp)
    4bc0:	06079263          	bnez	a5,4c24 <game_run+0x20c>
    4bc4:	400b8793          	addi	a5,s7,1024 # 810400 <__freertos_irq_stack_top+0x7f5280>
    4bc8:	00fc2c23          	sw	a5,24(s8)
    4bcc:	016b87b3          	add	a5,s7,s6
    4bd0:	02fc2023          	sw	a5,32(s8)
    4bd4:	0000c7b7          	lui	a5,0xc
    4bd8:	00fb87b3          	add	a5,s7,a5
    4bdc:	017c2823          	sw	s7,16(s8)
    4be0:	015c2a23          	sw	s5,20(s8)
    4be4:	02fc2223          	sw	a5,36(s8)
    4be8:	032c1623          	sh	s2,44(s8)
    4bec:	020c07a3          	sb	zero,47(s8)
    4bf0:	00850bb7          	lui	s7,0x850
    4bf4:	030c0c13          	addi	s8,s8,48
    4bf8:	f80d0ee3          	beqz	s10,4b94 <game_run+0x17c>
    4bfc:	0ff0000f          	fence
    4c00:	0000500f          	.word	0x0000500f
    4c04:	0ff0000f          	fence
    4c08:	003c2637          	lui	a2,0x3c2
    4c0c:	002005b7          	lui	a1,0x200
    4c10:	f8100537          	lui	a0,0xf8100
    4c14:	c5cfc0ef          	jal	ra,1070 <engine_set_window>
    4c18:	02050463          	beqz	a0,4c40 <game_run+0x228>
    4c1c:	00500513          	li	a0,5
    4c20:	e55ff06f          	j	4a74 <game_run+0x5c>
    4c24:	ffff87b7          	lui	a5,0xffff8
    4c28:	00378793          	addi	a5,a5,3 # ffff8003 <__freertos_irq_stack_top+0xfffdce83>
    4c2c:	04fb9723          	sh	a5,78(s7) # 85004e <__freertos_irq_stack_top+0x834ece>
    4c30:	06fb9723          	sh	a5,110(s7)
    4c34:	08fb9723          	sh	a5,142(s7)
    4c38:	0afb9723          	sh	a5,174(s7)
    4c3c:	f89ff06f          	j	4bc4 <game_run+0x1ac>
    4c40:	f8100537          	lui	a0,0xf8100
    4c44:	cacfc0ef          	jal	ra,10f0 <engine_begin_frame>
    4c48:	fc051ae3          	bnez	a0,4c1c <game_run+0x204>
    4c4c:	09810813          	addi	a6,sp,152
    4c50:	00090793          	mv	a5,s2
    4c54:	a0048713          	addi	a4,s1,-1536
    4c58:	2d000693          	li	a3,720
    4c5c:	50000613          	li	a2,1280
    4c60:	002005b7          	lui	a1,0x200
    4c64:	f8100537          	lui	a0,0xf8100
    4c68:	ec4fc0ef          	jal	ra,132c <engine_fill_submit>
    4c6c:	fa0518e3          	bnez	a0,4c1c <game_run+0x204>
    4c70:	09812483          	lw	s1,152(sp)
    4c74:	0d810613          	addi	a2,sp,216
    4c78:	00048593          	mv	a1,s1
    4c7c:	f8100537          	lui	a0,0xf8100
    4c80:	f10fc0ef          	jal	ra,1390 <engine_poll>
    4c84:	00054863          	bltz	a0,4c94 <game_run+0x27c>
    4c88:	fe0506e3          	beqz	a0,4c74 <game_run+0x25c>
    4c8c:	0d812783          	lw	a5,216(sp)
    4c90:	00078663          	beqz	a5,4c9c <game_run+0x284>
    4c94:	00100513          	li	a0,1
    4c98:	dddff06f          	j	4a74 <game_run+0x5c>
    4c9c:	000016b7          	lui	a3,0x1
    4ca0:	00000713          	li	a4,0
    4ca4:	a0068693          	addi	a3,a3,-1536 # a00 <CUSTOM2+0x9a5>
    4ca8:	00400637          	lui	a2,0x400
    4cac:	002005b7          	lui	a1,0x200
    4cb0:	f8101537          	lui	a0,0xf8101
    4cb4:	f24fc0ef          	jal	ra,13d8 <display_configure>
    4cb8:	00050663          	beqz	a0,4cc4 <game_run+0x2ac>
    4cbc:	00600513          	li	a0,6
    4cc0:	db5ff06f          	j	4a74 <game_run+0x5c>
    4cc4:	f8101537          	lui	a0,0xf8101
    4cc8:	805fc0ef          	jal	ra,14cc <display_config_poll>
    4ccc:	00055663          	bgez	a0,4cd8 <game_run+0x2c0>
    4cd0:	00700513          	li	a0,7
    4cd4:	da1ff06f          	j	4a74 <game_run+0x5c>
    4cd8:	fe0506e3          	beqz	a0,4cc4 <game_run+0x2ac>
    4cdc:	00890637          	lui	a2,0x890
    4ce0:	008005b7          	lui	a1,0x800
    4ce4:	f8100537          	lui	a0,0xf8100
    4ce8:	bc8fc0ef          	jal	ra,10b0 <engine_set_source_window>
    4cec:	00050663          	beqz	a0,4cf8 <game_run+0x2e0>
    4cf0:	00800513          	li	a0,8
    4cf4:	d81ff06f          	j	4a74 <game_run+0x5c>
    4cf8:	00100693          	li	a3,1
    4cfc:	00100613          	li	a2,1
    4d00:	00100593          	li	a1,1
    4d04:	f8100537          	lui	a0,0xf8100
    4d08:	c10fc0ef          	jal	ra,1118 <engine_cache_configure>
    4d0c:	fe0512e3          	bnez	a0,4cf0 <game_run+0x2d8>
    4d10:	04000693          	li	a3,64
    4d14:	00804637          	lui	a2,0x804
    4d18:	008005b7          	lui	a1,0x800
    4d1c:	f8100537          	lui	a0,0xf8100
    4d20:	c54fc0ef          	jal	ra,1174 <engine_cache_policy>
    4d24:	fc0516e3          	bnez	a0,4cf0 <game_run+0x2d8>
    4d28:	10000713          	li	a4,256
    4d2c:	00200693          	li	a3,2
    4d30:	00400613          	li	a2,4
    4d34:	00300593          	li	a1,3
    4d38:	f8102537          	lui	a0,0xf8102
    4d3c:	9d4fd0ef          	jal	ra,1f10 <platform_schedule>
    4d40:	fa0518e3          	bnez	a0,4cf0 <game_run+0x2d8>
    4d44:	f8102537          	lui	a0,0xf8102
    4d48:	9b8fd0ef          	jal	ra,1f00 <platform_perf_clear>
    4d4c:	f8b0c4b7          	lui	s1,0xf8b0c
    4d50:	ff84a583          	lw	a1,-8(s1) # f8b0bff8 <__freertos_irq_stack_top+0xf8af0e78>
    4d54:	01c12603          	lw	a2,28(sp)
    4d58:	0a810513          	addi	a0,sp,168
    4d5c:	9e0fe0ef          	jal	ra,2f3c <game_timer_init>
    4d60:	01c12603          	lw	a2,28(sp)
    4d64:	ff84a583          	lw	a1,-8(s1)
    4d68:	0c010513          	addi	a0,sp,192
    4d6c:	9d0fe0ef          	jal	ra,2f3c <game_timer_init>
    4d70:	ff84a783          	lw	a5,-8(s1)
    4d74:	46525737          	lui	a4,0x46525
    4d78:	d3670713          	addi	a4,a4,-714 # 46524d36 <__freertos_irq_stack_top+0x46509bb6>
    4d7c:	02f12a23          	sw	a5,52(sp)
    4d80:	00a007b7          	lui	a5,0xa00
    4d84:	00e7a023          	sw	a4,0(a5) # a00000 <__freertos_irq_stack_top+0x9e4e80>
    4d88:	0f000713          	li	a4,240
    4d8c:	00e7a223          	sw	a4,4(a5)
    4d90:	00001737          	lui	a4,0x1
    4d94:	80070713          	addi	a4,a4,-2048 # 800 <CUSTOM2+0x7a5>
    4d98:	00e7a423          	sw	a4,8(a5)
    4d9c:	01c12703          	lw	a4,28(sp)
    4da0:	0007a623          	sw	zero,12(a5)
    4da4:	00b00637          	lui	a2,0xb00
    4da8:	00e7a823          	sw	a4,16(a5)
    4dac:	50000713          	li	a4,1280
    4db0:	00e7aa23          	sw	a4,20(a5)
    4db4:	2d000713          	li	a4,720
    4db8:	00e7ac23          	sw	a4,24(a5)
    4dbc:	f8101737          	lui	a4,0xf8101
    4dc0:	06872703          	lw	a4,104(a4) # f8101068 <__freertos_irq_stack_top+0xf80e5ee8>
    4dc4:	000046b7          	lui	a3,0x4
    4dc8:	00e7ae23          	sw	a4,28(a5)
    4dcc:	494e5737          	lui	a4,0x494e5
    4dd0:	00c007b7          	lui	a5,0xc00
    4dd4:	03570713          	addi	a4,a4,53 # 494e5035 <__freertos_irq_stack_top+0x494c9eb5>
    4dd8:	00e7a023          	sw	a4,0(a5) # c00000 <__freertos_irq_stack_top+0xbe4e80>
    4ddc:	01353737          	lui	a4,0x1353
    4de0:	83970713          	addi	a4,a4,-1991 # 1352839 <__freertos_irq_stack_top+0x13376b9>
    4de4:	00e7a223          	sw	a4,4(a5)
    4de8:	00010737          	lui	a4,0x10
    4dec:	00e7a423          	sw	a4,8(a5)
    4df0:	0007a623          	sw	zero,12(a5)
    4df4:	0007a823          	sw	zero,16(a5)
    4df8:	03c00713          	li	a4,60
    4dfc:	00e7aa23          	sw	a4,20(a5)
    4e00:	000077b7          	lui	a5,0x7
    4e04:	f1878793          	addi	a5,a5,-232 # 6f18 <hud>
    4e08:	20000713          	li	a4,512
    4e0c:	00e7a623          	sw	a4,12(a5)
    4e10:	00000793          	li	a5,0
    4e14:	00279713          	slli	a4,a5,0x2
    4e18:	00c70733          	add	a4,a4,a2
    4e1c:	00f72023          	sw	a5,0(a4) # 10000 <game+0x7ec8>
    4e20:	00178793          	addi	a5,a5,1
    4e24:	fed798e3          	bne	a5,a3,4e14 <game_run+0x3fc>
    4e28:	01412783          	lw	a5,20(sp)
    4e2c:	08012023          	sw	zero,128(sp)
    4e30:	00078663          	beqz	a5,4e3c <game_run+0x424>
    4e34:	00300793          	li	a5,3
    4e38:	08f12023          	sw	a5,128(sp)
    4e3c:	01c12703          	lw	a4,28(sp)
    4e40:	03c00793          	li	a5,60
    4e44:	02012423          	sw	zero,40(sp)
    4e48:	02f757b3          	divu	a5,a4,a5
    4e4c:	00008737          	lui	a4,0x8
    4e50:	13870713          	addi	a4,a4,312 # 8138 <game>
    4e54:	04012423          	sw	zero,72(sp)
    4e58:	04012a23          	sw	zero,84(sp)
    4e5c:	04012623          	sw	zero,76(sp)
    4e60:	02012e23          	sw	zero,60(sp)
    4e64:	02012223          	sw	zero,36(sp)
    4e68:	00000d93          	li	s11,0
    4e6c:	02012623          	sw	zero,44(sp)
    4e70:	04012c23          	sw	zero,88(sp)
    4e74:	06012823          	sw	zero,112(sp)
    4e78:	04012223          	sw	zero,68(sp)
    4e7c:	00000c13          	li	s8,0
    4e80:	00000b93          	li	s7,0
    4e84:	00012823          	sw	zero,16(sp)
    4e88:	00000913          	li	s2,0
    4e8c:	04012023          	sw	zero,64(sp)
    4e90:	00000493          	li	s1,0
    4e94:	02f12c23          	sw	a5,56(sp)
    4e98:	00179793          	slli	a5,a5,0x1
    4e9c:	06f12223          	sw	a5,100(sp)
    4ea0:	000e17b7          	lui	a5,0xe1
    4ea4:	06f12a23          	sw	a5,116(sp)
    4ea8:	fff00793          	li	a5,-1
    4eac:	02f12823          	sw	a5,48(sp)
    4eb0:	00200793          	li	a5,2
    4eb4:	06f12623          	sw	a5,108(sp)
    4eb8:	04f12e23          	sw	a5,92(sp)
    4ebc:	fff00793          	li	a5,-1
    4ec0:	06f12423          	sw	a5,104(sp)
    4ec4:	06f12023          	sw	a5,96(sp)
    4ec8:	000127b7          	lui	a5,0x12
    4ecc:	00f707b3          	add	a5,a4,a5
    4ed0:	08f12423          	sw	a5,136(sp)
    4ed4:	f8b0c7b7          	lui	a5,0xf8b0c
    4ed8:	09c10593          	addi	a1,sp,156
    4edc:	f8102537          	lui	a0,0xf8102
    4ee0:	ff87a983          	lw	s3,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af0e78>
    4ee4:	fa5fc0ef          	jal	ra,1e88 <platform_input>
    4ee8:	02412703          	lw	a4,36(sp)
    4eec:	0a012783          	lw	a5,160(sp)
    4ef0:	00000613          	li	a2,0
    4ef4:	00098593          	mv	a1,s3
    4ef8:	00f767b3          	or	a5,a4,a5
    4efc:	02f12223          	sw	a5,36(sp)
    4f00:	03c12703          	lw	a4,60(sp)
    4f04:	0a412783          	lw	a5,164(sp)
    4f08:	0a810513          	addi	a0,sp,168
    4f0c:	09c12c83          	lw	s9,156(sp)
    4f10:	00f767b3          	or	a5,a4,a5
    4f14:	02f12e23          	sw	a5,60(sp)
    4f18:	844fe0ef          	jal	ra,2f5c <game_timer_due>
    4f1c:	00100793          	li	a5,1
    4f20:	00a90933          	add	s2,s2,a0
    4f24:	04f41663          	bne	s0,a5,4f70 <game_run+0x558>
    4f28:	00000613          	li	a2,0
    4f2c:	00098593          	mv	a1,s3
    4f30:	0c010513          	addi	a0,sp,192
    4f34:	828fe0ef          	jal	ra,2f5c <game_timer_due>
    4f38:	02051863          	bnez	a0,4f68 <game_run+0x550>
    4f3c:	5f246063          	bltu	s0,s2,551c <game_run+0xb04>
    4f40:	040a2703          	lw	a4,64(s4)
    4f44:	000107b7          	lui	a5,0x10
    4f48:	02f77863          	bgeu	a4,a5,4f78 <game_run+0x560>
    4f4c:	02412783          	lw	a5,36(sp)
    4f50:	1807f793          	andi	a5,a5,384
    4f54:	02079263          	bnez	a5,4f78 <game_run+0x560>
    4f58:	01203933          	snez	s2,s2
    4f5c:	0200006f          	j	4f7c <game_run+0x564>
    4f60:	00000b93          	li	s7,0
    4f64:	f71ff06f          	j	4ed4 <game_run+0x4bc>
    4f68:	00100493          	li	s1,1
    4f6c:	fd1ff06f          	j	4f3c <game_run+0x524>
    4f70:	00200793          	li	a5,2
    4f74:	06f40663          	beq	s0,a5,4fe0 <game_run+0x5c8>
    4f78:	5a091263          	bnez	s2,551c <game_run+0xb04>
    4f7c:	060c1a63          	bnez	s8,4ff0 <game_run+0x5d8>
    4f80:	01412783          	lw	a5,20(sp)
    4f84:	0c078463          	beqz	a5,504c <game_run+0x634>
    4f88:	008a2703          	lw	a4,8(s4)
    4f8c:	06012783          	lw	a5,96(sp)
    4f90:	04012823          	sw	zero,80(sp)
    4f94:	40f70733          	sub	a4,a4,a5
    4f98:	00048793          	mv	a5,s1
    4f9c:	00e034b3          	snez	s1,a4
    4fa0:	00100713          	li	a4,1
    4fa4:	12e418e3          	bne	s0,a4,58d4 <game_run+0xebc>
    4fa8:	120782e3          	beqz	a5,58cc <game_run+0xeb4>
    4fac:	98c18713          	addi	a4,gp,-1652 # 707c <history>
    4fb0:	00872683          	lw	a3,8(a4)
    4fb4:	00200713          	li	a4,2
    4fb8:	10e694e3          	bne	a3,a4,58c0 <game_run+0xea8>
    4fbc:	040a2703          	lw	a4,64(s4)
    4fc0:	000107b7          	lui	a5,0x10
    4fc4:	10f76863          	bltu	a4,a5,50d4 <game_run+0x6bc>
    4fc8:	0a0b9ee3          	bnez	s7,5884 <game_run+0xe6c>
    4fcc:	000d0793          	mv	a5,s10
    4fd0:	10049463          	bnez	s1,50d8 <game_run+0x6c0>
    4fd4:	00078b93          	mv	s7,a5
    4fd8:	00000793          	li	a5,0
    4fdc:	41d0006f          	j	5bf8 <game_run+0x11e0>
    4fe0:	01412783          	lw	a5,20(sp)
    4fe4:	f8079ae3          	bnez	a5,4f78 <game_run+0x560>
    4fe8:	040c0e63          	beqz	s8,5044 <game_run+0x62c>
    4fec:	52091863          	bnez	s2,551c <game_run+0xb04>
    4ff0:	01012703          	lw	a4,16(sp)
    4ff4:	000089b7          	lui	s3,0x8
    4ff8:	12898793          	addi	a5,s3,296 # 8128 <slots>
    4ffc:	00371a93          	slli	s5,a4,0x3
    5000:	015787b3          	add	a5,a5,s5
    5004:	0007a583          	lw	a1,0(a5) # 10000 <game+0x7ec8>
    5008:	04412783          	lw	a5,68(sp)
    500c:	12898993          	addi	s3,s3,296
    5010:	66079263          	bnez	a5,5674 <game_run+0xc5c>
    5014:	02c12783          	lw	a5,44(sp)
    5018:	0c012c23          	sw	zero,216(sp)
    501c:	5c079c63          	bnez	a5,55f4 <game_run+0xbdc>
    5020:	0d810613          	addi	a2,sp,216
    5024:	f8100537          	lui	a0,0xf8100
    5028:	b68fc0ef          	jal	ra,1390 <engine_poll>
    502c:	00054863          	bltz	a0,503c <game_run+0x624>
    5030:	62050e63          	beqz	a0,566c <game_run+0xc54>
    5034:	0d812783          	lw	a5,216(sp)
    5038:	4e078863          	beqz	a5,5528 <game_run+0xb10>
    503c:	00900513          	li	a0,9
    5040:	a35ff06f          	j	4a74 <game_run+0x5c>
    5044:	000b8863          	beqz	s7,5054 <game_run+0x63c>
    5048:	4c091a63          	bnez	s2,551c <game_run+0xb04>
    504c:	04012823          	sw	zero,80(sp)
    5050:	05c0006f          	j	50ac <game_run+0x694>
    5054:	fe090ce3          	beqz	s2,504c <game_run+0x634>
    5058:	9941a783          	lw	a5,-1644(gp) # 7084 <history+0x8>
    505c:	4c879063          	bne	a5,s0,551c <game_run+0xb04>
    5060:	0001a7b7          	lui	a5,0x1a
    5064:	13878793          	addi	a5,a5,312 # 1a138 <game+0x12000>
    5068:	0407a683          	lw	a3,64(a5)
    506c:	00010737          	lui	a4,0x10
    5070:	4ae6f663          	bgeu	a3,a4,551c <game_run+0xb04>
    5074:	0087a783          	lw	a5,8(a5)
    5078:	03012703          	lw	a4,48(sp)
    507c:	4ae78063          	beq	a5,a4,551c <game_run+0xb04>
    5080:	03412783          	lw	a5,52(sp)
    5084:	40f989b3          	sub	s3,s3,a5
    5088:	06412783          	lw	a5,100(sp)
    508c:	4937e863          	bltu	a5,s3,551c <game_run+0xb04>
    5090:	03812603          	lw	a2,56(sp)
    5094:	07412583          	lw	a1,116(sp)
    5098:	97818513          	addi	a0,gp,-1672 # 7068 <budget>
    509c:	874fd0ef          	jal	ra,2110 <frame_budget_fits>
    50a0:	46050e63          	beqz	a0,551c <game_run+0xb04>
    50a4:	00100793          	li	a5,1
    50a8:	04f12823          	sw	a5,80(sp)
    50ac:	00ca2783          	lw	a5,12(s4)
    50b0:	06812703          	lw	a4,104(sp)
    50b4:	7ae78063          	beq	a5,a4,5854 <game_run+0xe3c>
    50b8:	00100793          	li	a5,1
    50bc:	7cf41063          	bne	s0,a5,587c <game_run+0xe64>
    50c0:	7a048863          	beqz	s1,5870 <game_run+0xe58>
    50c4:	98c18793          	addi	a5,gp,-1652 # 707c <history>
    50c8:	0087a703          	lw	a4,8(a5)
    50cc:	00200793          	li	a5,2
    50d0:	eef706e3          	beq	a4,a5,4fbc <game_run+0x5a4>
    50d4:	7a0b9863          	bnez	s7,5884 <game_run+0xe6c>
    50d8:	04012783          	lw	a5,64(sp)
    50dc:	0017fd93          	andi	s11,a5,1
    50e0:	000c0663          	beqz	s8,50ec <game_run+0x6d4>
    50e4:	01012783          	lw	a5,16(sp)
    50e8:	0017cd93          	xori	s11,a5,1
    50ec:	0f000793          	li	a5,240
    50f0:	02fd87b3          	mul	a5,s11,a5
    50f4:	00008737          	lui	a4,0x8
    50f8:	ee870693          	addi	a3,a4,-280 # 7ee8 <records>
    50fc:	ee870b13          	addi	s6,a4,-280
    5100:	00d787b3          	add	a5,a5,a3
    5104:	0f078693          	addi	a3,a5,240
    5108:	0007a023          	sw	zero,0(a5)
    510c:	00478793          	addi	a5,a5,4
    5110:	fef69ce3          	bne	a3,a5,5108 <game_run+0x6f0>
    5114:	03000793          	li	a5,48
    5118:	02fd87b3          	mul	a5,s11,a5
    511c:	08412703          	lw	a4,132(sp)
    5120:	0001aab7          	lui	s5,0x1a
    5124:	138a8a93          	addi	s5,s5,312 # 1a138 <game+0x12000>
    5128:	00f707b3          	add	a5,a4,a5
    512c:	0107a703          	lw	a4,16(a5)
    5130:	0187ab83          	lw	s7,24(a5)
    5134:	f8b0c7b7          	lui	a5,0xf8b0c
    5138:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af0e78>
    513c:	02e12023          	sw	a4,32(sp)
    5140:	06f12c23          	sw	a5,120(sp)
    5144:	01412783          	lw	a5,20(sp)
    5148:	7a078a63          	beqz	a5,58fc <game_run+0xee4>
    514c:	008a2603          	lw	a2,8(s4)
    5150:	00300593          	li	a1,3
    5154:	00000793          	li	a5,0
    5158:	02b605b3          	mul	a1,a2,a1
    515c:	02500e93          	li	t4,37
    5160:	00161613          	slli	a2,a2,0x1
    5164:	3b000e13          	li	t3,944
    5168:	03d00313          	li	t1,61
    516c:	2c000893          	li	a7,704
    5170:	08000813          	li	a6,128
    5174:	20000513          	li	a0,512
    5178:	00479713          	slli	a4,a5,0x4
    517c:	00eb8733          	add	a4,s7,a4
    5180:	03d786b3          	mul	a3,a5,t4
    5184:	00f72423          	sw	a5,8(a4)
    5188:	00f72623          	sw	a5,12(a4)
    518c:	01071323          	sh	a6,6(a4)
    5190:	00b686b3          	add	a3,a3,a1
    5194:	03c6f6b3          	remu	a3,a3,t3
    5198:	00d71023          	sh	a3,0(a4)
    519c:	026786b3          	mul	a3,a5,t1
    51a0:	00c686b3          	add	a3,a3,a2
    51a4:	0316f6b3          	remu	a3,a3,a7
    51a8:	00d71123          	sh	a3,2(a4)
    51ac:	0037f693          	andi	a3,a5,3
    51b0:	00268693          	addi	a3,a3,2 # 4002 <game_export+0x422>
    51b4:	00d71223          	sh	a3,4(a4)
    51b8:	00178793          	addi	a5,a5,1
    51bc:	faa79ee3          	bne	a5,a0,5178 <game_run+0x760>
    51c0:	00002737          	lui	a4,0x2
    51c4:	014006b7          	lui	a3,0x1400
    51c8:	00eb8733          	add	a4,s7,a4
    51cc:	3e868693          	addi	a3,a3,1000 # 14003e8 <__freertos_irq_stack_top+0x13e5268>
    51d0:	00d72023          	sw	a3,0(a4) # 2000 <frame_budget_observe+0x38>
    51d4:	00ff06b7          	lui	a3,0xff0
    51d8:	01968693          	addi	a3,a3,25 # ff0019 <__freertos_irq_stack_top+0xfd4e99>
    51dc:	00d72223          	sw	a3,4(a4)
    51e0:	ff0006b7          	lui	a3,0xff000
    51e4:	06168693          	addi	a3,a3,97 # ff000061 <__freertos_irq_stack_top+0xfefe4ee1>
    51e8:	00f72423          	sw	a5,8(a4)
    51ec:	00d72623          	sw	a3,12(a4)
    51f0:	20000713          	li	a4,512
    51f4:	06e12e23          	sw	a4,124(sp)
    51f8:	20100613          	li	a2,513
    51fc:	0f000993          	li	s3,240
    5200:	033d89b3          	mul	s3,s11,s3
    5204:	00007537          	lui	a0,0x7
    5208:	f1850713          	addi	a4,a0,-232 # 6f18 <hud>
    520c:	00f72623          	sw	a5,12(a4)
    5210:	000016b7          	lui	a3,0x1
    5214:	00100713          	li	a4,1
    5218:	87268693          	addi	a3,a3,-1934 # 872 <CUSTOM2+0x817>
    521c:	000b8593          	mv	a1,s7
    5220:	f1850513          	addi	a0,a0,-232
    5224:	013b09b3          	add	s3,s6,s3
    5228:	0ef9a423          	sw	a5,232(s3)
    522c:	044a5783          	lhu	a5,68(s4)
    5230:	0ef9a623          	sw	a5,236(s3)
    5234:	a04fe0ef          	jal	ra,3438 <game_hud_export>
    5238:	00a12c23          	sw	a0,24(sp)
    523c:	6e054c63          	bltz	a0,5934 <game_run+0xf1c>
    5240:	08012783          	lw	a5,128(sp)
    5244:	03412703          	lw	a4,52(sp)
    5248:	00200693          	li	a3,2
    524c:	00f9a423          	sw	a5,8(s3)
    5250:	07812783          	lw	a5,120(sp)
    5254:	40e78cb3          	sub	s9,a5,a4
    5258:	98c18793          	addi	a5,gp,-1652 # 707c <history>
    525c:	0087a703          	lw	a4,8(a5)
    5260:	74d71263          	bne	a4,a3,59a4 <game_run+0xf8c>
    5264:	00100693          	li	a3,1
    5268:	6cd40a63          	beq	s0,a3,593c <game_run+0xf24>
    526c:	00050613          	mv	a2,a0
    5270:	02012503          	lw	a0,32(sp)
    5274:	000b8593          	mv	a1,s7
    5278:	c7cff0ef          	jal	ra,46f4 <work_size>
    527c:	00050993          	mv	s3,a0
    5280:	00200793          	li	a5,2
    5284:	74f41063          	bne	s0,a5,59c4 <game_run+0xfac>
    5288:	72090e63          	beqz	s2,59c4 <game_run+0xfac>
    528c:	06412783          	lw	a5,100(sp)
    5290:	7397ea63          	bltu	a5,s9,59c4 <game_run+0xfac>
    5294:	008aa783          	lw	a5,8(s5)
    5298:	03012703          	lw	a4,48(sp)
    529c:	72e78463          	beq	a5,a4,59c4 <game_run+0xfac>
    52a0:	03812603          	lw	a2,56(sp)
    52a4:	00098593          	mv	a1,s3
    52a8:	97818513          	addi	a0,gp,-1672 # 7068 <budget>
    52ac:	e65fc0ef          	jal	ra,2110 <frame_budget_fits>
    52b0:	00a03533          	snez	a0,a0
    52b4:	000d0793          	mv	a5,s10
    52b8:	00000713          	li	a4,0
    52bc:	05012683          	lw	a3,80(sp)
    52c0:	00068663          	beqz	a3,52cc <game_run+0x8b4>
    52c4:	008aa683          	lw	a3,8(s5)
    52c8:	02d12823          	sw	a3,48(sp)
    52cc:	01412683          	lw	a3,20(sp)
    52d0:	00069e63          	bnez	a3,52ec <game_run+0x8d4>
    52d4:	98c18693          	addi	a3,gp,-1652 # 707c <history>
    52d8:	0086a603          	lw	a2,8(a3)
    52dc:	00200693          	li	a3,2
    52e0:	00d61663          	bne	a2,a3,52ec <game_run+0x8d4>
    52e4:	6e071663          	bnez	a4,59d0 <game_run+0xfb8>
    52e8:	6e051663          	bnez	a0,59d4 <game_run+0xfbc>
    52ec:	00049c63          	bnez	s1,5304 <game_run+0x8ec>
    52f0:	0f000793          	li	a5,240
    52f4:	02fd87b3          	mul	a5,s11,a5
    52f8:	00fb07b3          	add	a5,s6,a5
    52fc:	0087a483          	lw	s1,8(a5)
    5300:	c60480e3          	beqz	s1,4f60 <game_run+0x548>
    5304:	03000793          	li	a5,48
    5308:	02fd87b3          	mul	a5,s11,a5
    530c:	01812683          	lw	a3,24(sp)
    5310:	000084b7          	lui	s1,0x8
    5314:	0c848713          	addi	a4,s1,200 # 80c8 <scenes>
    5318:	02012503          	lw	a0,32(sp)
    531c:	000b8613          	mv	a2,s7
    5320:	39800893          	li	a7,920
    5324:	00f70cb3          	add	s9,a4,a5
    5328:	02878793          	addi	a5,a5,40
    532c:	00dcae23          	sw	a3,28(s9)
    5330:	00e787b3          	add	a5,a5,a4
    5334:	00f12623          	sw	a5,12(sp)
    5338:	000077b7          	lui	a5,0x7
    533c:	08878793          	addi	a5,a5,136 # 7088 <scratch>
    5340:	00f12423          	sw	a5,8(sp)
    5344:	000087b7          	lui	a5,0x8
    5348:	00f12223          	sw	a5,4(sp)
    534c:	024ca783          	lw	a5,36(s9)
    5350:	50000713          	li	a4,1280
    5354:	00f12023          	sw	a5,0(sp)
    5358:	020ca803          	lw	a6,32(s9)
    535c:	014ca583          	lw	a1,20(s9)
    5360:	2d000793          	li	a5,720
    5364:	fe4fc0ef          	jal	ra,1b48 <engine_build_tiles>
    5368:	00450b93          	addi	s7,a0,4
    536c:	ffbbfb93          	andi	s7,s7,-5
    5370:	0c848793          	addi	a5,s1,200
    5374:	720b8463          	beqz	s7,5a9c <game_run+0x1084>
    5378:	00e00513          	li	a0,14
    537c:	ef8ff06f          	j	4a74 <game_run+0x5c>
    5380:	01412783          	lw	a5,20(sp)
    5384:	000c8593          	mv	a1,s9
    5388:	02078663          	beqz	a5,53b4 <game_run+0x99c>
    538c:	008a2503          	lw	a0,8(s4)
    5390:	a6cfe0ef          	jal	ra,35fc <game_demo_input>
    5394:	010a2783          	lw	a5,16(s4)
    5398:	00050593          	mv	a1,a0
    539c:	fff7c713          	not	a4,a5
    53a0:	00a77733          	and	a4,a4,a0
    53a4:	02e12223          	sw	a4,36(sp)
    53a8:	fff54713          	not	a4,a0
    53ac:	00f777b3          	and	a5,a4,a5
    53b0:	02f12e23          	sw	a5,60(sp)
    53b4:	02812703          	lw	a4,40(sp)
    53b8:	000107b7          	lui	a5,0x10
    53bc:	14f77863          	bgeu	a4,a5,550c <game_run+0xaf4>
    53c0:	02812603          	lw	a2,40(sp)
    53c4:	00470793          	addi	a5,a4,4
    53c8:	00479693          	slli	a3,a5,0x4
    53cc:	00c00737          	lui	a4,0xc00
    53d0:	00479793          	slli	a5,a5,0x4
    53d4:	00d706b3          	add	a3,a4,a3
    53d8:	00478793          	addi	a5,a5,4 # 10004 <game+0x7ecc>
    53dc:	00c6a023          	sw	a2,0(a3)
    53e0:	00f706b3          	add	a3,a4,a5
    53e4:	02412603          	lw	a2,36(sp)
    53e8:	00b6a023          	sw	a1,0(a3)
    53ec:	00478693          	addi	a3,a5,4
    53f0:	00d706b3          	add	a3,a4,a3
    53f4:	00c6a023          	sw	a2,0(a3)
    53f8:	03c12683          	lw	a3,60(sp)
    53fc:	00878793          	addi	a5,a5,8
    5400:	00f707b3          	add	a5,a4,a5
    5404:	00d7a023          	sw	a3,0(a5)
    5408:	0330000f          	fence	rw,rw
    540c:	02812783          	lw	a5,40(sp)
    5410:	00178793          	addi	a5,a5,1
    5414:	02f12423          	sw	a5,40(sp)
    5418:	00f72623          	sw	a5,12(a4) # c0000c <__freertos_irq_stack_top+0xbe4e8c>
    541c:	02412603          	lw	a2,36(sp)
    5420:	000087b7          	lui	a5,0x8
    5424:	0d810713          	addi	a4,sp,216
    5428:	13878513          	addi	a0,a5,312 # 8138 <game>
    542c:	6e898693          	addi	a3,s3,1768
    5430:	042a4b03          	lbu	s6,66(s4)
    5434:	b40fd0ef          	jal	ra,2774 <game_step_events>
    5438:	04c12703          	lw	a4,76(sp)
    543c:	0d812783          	lw	a5,216(sp)
    5440:	00f707b3          	add	a5,a4,a5
    5444:	04f12623          	sw	a5,76(sp)
    5448:	05412703          	lw	a4,84(sp)
    544c:	0dc12783          	lw	a5,220(sp)
    5450:	00f707b3          	add	a5,a4,a5
    5454:	04f12a23          	sw	a5,84(sp)
    5458:	04812703          	lw	a4,72(sp)
    545c:	0e012783          	lw	a5,224(sp)
    5460:	00f707b3          	add	a5,a4,a5
    5464:	04f12423          	sw	a5,72(sp)
    5468:	01412783          	lw	a5,20(sp)
    546c:	00079e63          	bnez	a5,5488 <game_run+0xa70>
    5470:	00200793          	li	a5,2
    5474:	00f41a63          	bne	s0,a5,5488 <game_run+0xa70>
    5478:	000087b7          	lui	a5,0x8
    547c:	13878593          	addi	a1,a5,312 # 8138 <game>
    5480:	98c18513          	addi	a0,gp,-1652 # 707c <history>
    5484:	c8dfe0ef          	jal	ra,4110 <game_visual_capture>
    5488:	f8b0c7b7          	lui	a5,0xf8b0c
    548c:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af0e78>
    5490:	02f12a23          	sw	a5,52(sp)
    5494:	08812783          	lw	a5,136(sp)
    5498:	0427c783          	lbu	a5,66(a5)
    549c:	01679a63          	bne	a5,s6,54b0 <game_run+0xa98>
    54a0:	02412783          	lw	a5,36(sp)
    54a4:	fff90913          	addi	s2,s2,-1
    54a8:	1007f793          	andi	a5,a5,256
    54ac:	02078863          	beqz	a5,54dc <game_run+0xac4>
    54b0:	03412583          	lw	a1,52(sp)
    54b4:	00100613          	li	a2,1
    54b8:	0a810513          	addi	a0,sp,168
    54bc:	aa1fd0ef          	jal	ra,2f5c <game_timer_due>
    54c0:	03412583          	lw	a1,52(sp)
    54c4:	00100613          	li	a2,1
    54c8:	0c010513          	addi	a0,sp,192
    54cc:	a91fd0ef          	jal	ra,2f5c <game_timer_due>
    54d0:	00000913          	li	s2,0
    54d4:	000aa423          	sw	zero,8(s5)
    54d8:	00000493          	li	s1,0
    54dc:	02012e23          	sw	zero,60(sp)
    54e0:	02012223          	sw	zero,36(sp)
    54e4:	e8091ee3          	bnez	s2,5380 <game_run+0x968>
    54e8:	01412783          	lw	a5,20(sp)
    54ec:	a80798e3          	bnez	a5,4f7c <game_run+0x564>
    54f0:	00100793          	li	a5,1
    54f4:	a8f414e3          	bne	s0,a5,4f7c <game_run+0x564>
    54f8:	000085b7          	lui	a1,0x8
    54fc:	13858593          	addi	a1,a1,312 # 8138 <game>
    5500:	98c18513          	addi	a0,gp,-1652 # 707c <history>
    5504:	c0dfe0ef          	jal	ra,4110 <game_visual_capture>
    5508:	a75ff06f          	j	4f7c <game_run+0x564>
    550c:	00c007b7          	lui	a5,0xc00
    5510:	00100713          	li	a4,1
    5514:	00e7a823          	sw	a4,16(a5) # c00010 <__freertos_irq_stack_top+0xbe4e90>
    5518:	f05ff06f          	j	541c <game_run+0xa04>
    551c:	000049b7          	lui	s3,0x4
    5520:	98c18a93          	addi	s5,gp,-1652 # 707c <history>
    5524:	fc1ff06f          	j	54e4 <game_run+0xacc>
    5528:	f8b0c7b7          	lui	a5,0xf8b0c
    552c:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af0e78>
    5530:	00007c37          	lui	s8,0x7
    5534:	f48c0593          	addi	a1,s8,-184 # 6f48 <after>
    5538:	f8102537          	lui	a0,0xf8102
    553c:	04f12c23          	sw	a5,88(sp)
    5540:	971fc0ef          	jal	ra,1eb0 <platform_snapshot>
    5544:	05812783          	lw	a5,88(sp)
    5548:	07012703          	lw	a4,112(sp)
    554c:	01012683          	lw	a3,16(sp)
    5550:	00008b37          	lui	s6,0x8
    5554:	40e78633          	sub	a2,a5,a4
    5558:	0f000713          	li	a4,240
    555c:	02e68733          	mul	a4,a3,a4
    5560:	ee8b0793          	addi	a5,s6,-280 # 7ee8 <records>
    5564:	ee8b0b13          	addi	s6,s6,-280
    5568:	f48c0c13          	addi	s8,s8,-184
    556c:	8e818593          	addi	a1,gp,-1816 # 6fd8 <before>
    5570:	09000513          	li	a0,144
    5574:	00e787b3          	add	a5,a5,a4
    5578:	02c7a623          	sw	a2,44(a5)
    557c:	01000713          	li	a4,16
    5580:	018706b3          	add	a3,a4,s8
    5584:	00b70833          	add	a6,a4,a1
    5588:	0006a683          	lw	a3,0(a3)
    558c:	00082803          	lw	a6,0(a6)
    5590:	00470713          	addi	a4,a4,4
    5594:	00478793          	addi	a5,a5,4
    5598:	410686b3          	sub	a3,a3,a6
    559c:	04d7aa23          	sw	a3,84(a5)
    55a0:	fea710e3          	bne	a4,a0,5580 <game_run+0xb68>
    55a4:	01012703          	lw	a4,16(sp)
    55a8:	0f000793          	li	a5,240
    55ac:	02f707b3          	mul	a5,a4,a5
    55b0:	97818513          	addi	a0,gp,-1672 # 7068 <budget>
    55b4:	00fb0b33          	add	s6,s6,a5
    55b8:	034b2683          	lw	a3,52(s6)
    55bc:	014b2583          	lw	a1,20(s6)
    55c0:	a09fc0ef          	jal	ra,1fc8 <frame_budget_observe>
    55c4:	0d810613          	addi	a2,sp,216
    55c8:	015985b3          	add	a1,s3,s5
    55cc:	f8100537          	lui	a0,0xf8100
    55d0:	bf8fc0ef          	jal	ra,19c8 <engine_scene_reclaim>
    55d4:	00100793          	li	a5,1
    55d8:	00f51663          	bne	a0,a5,55e4 <game_run+0xbcc>
    55dc:	0d812783          	lw	a5,216(sp)
    55e0:	00078663          	beqz	a5,55ec <game_run+0xbd4>
    55e4:	00a00513          	li	a0,10
    55e8:	c8cff06f          	j	4a74 <game_run+0x5c>
    55ec:	014b2783          	lw	a5,20(s6)
    55f0:	06f12a23          	sw	a5,116(sp)
    55f4:	01012683          	lw	a3,16(sp)
    55f8:	0f000713          	li	a4,240
    55fc:	000087b7          	lui	a5,0x8
    5600:	02e68733          	mul	a4,a3,a4
    5604:	ee878793          	addi	a5,a5,-280 # 7ee8 <records>
    5608:	015989b3          	add	s3,s3,s5
    560c:	0009a603          	lw	a2,0(s3) # 4000 <game_export+0x420>
    5610:	f81005b7          	lui	a1,0xf8100
    5614:	f8101537          	lui	a0,0xf8101
    5618:	00e787b3          	add	a5,a5,a4
    561c:	0087a683          	lw	a3,8(a5)
    5620:	0007a783          	lw	a5,0(a5)
    5624:	01e69693          	slli	a3,a3,0x1e
    5628:	00279793          	slli	a5,a5,0x2
    562c:	0027d793          	srli	a5,a5,0x2
    5630:	00f6e6b3          	or	a3,a3,a5
    5634:	f89fb0ef          	jal	ra,15bc <display_publish>
    5638:	00150713          	addi	a4,a0,1 # f8101001 <__freertos_irq_stack_top+0xf80e5e81>
    563c:	00100793          	li	a5,1
    5640:	00e7f663          	bgeu	a5,a4,564c <game_run+0xc34>
    5644:	00b00513          	li	a0,11
    5648:	c2cff06f          	j	4a74 <game_run+0x5c>
    564c:	00153793          	seqz	a5,a0
    5650:	02f12623          	sw	a5,44(sp)
    5654:	000d0793          	mv	a5,s10
    5658:	02c12703          	lw	a4,44(sp)
    565c:	000d0c13          	mv	s8,s10
    5660:	02f12623          	sw	a5,44(sp)
    5664:	04e12223          	sw	a4,68(sp)
    5668:	919ff06f          	j	4f80 <game_run+0x568>
    566c:	00000793          	li	a5,0
    5670:	fe9ff06f          	j	5658 <game_run+0xc40>
    5674:	0d810613          	addi	a2,sp,216
    5678:	f8101537          	lui	a0,0xf8101
    567c:	f8101b37          	lui	s6,0xf8101
    5680:	ff5fb0ef          	jal	ra,1674 <display_poll>
    5684:	00055663          	bgez	a0,5690 <game_run+0xc78>
    5688:	00c00513          	li	a0,12
    568c:	be8ff06f          	j	4a74 <game_run+0x5c>
    5690:	1a050e63          	beqz	a0,584c <game_run+0xe34>
    5694:	01012783          	lw	a5,16(sp)
    5698:	0f000993          	li	s3,240
    569c:	00008ab7          	lui	s5,0x8
    56a0:	033789b3          	mul	s3,a5,s3
    56a4:	ee8a8793          	addi	a5,s5,-280 # 7ee8 <records>
    56a8:	05812703          	lw	a4,88(sp)
    56ac:	0dc12683          	lw	a3,220(sp)
    56b0:	01c12603          	lw	a2,28(sp)
    56b4:	00f989b3          	add	s3,s3,a5
    56b8:	f8b0c7b7          	lui	a5,0xf8b0c
    56bc:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af0e78>
    56c0:	00098593          	mv	a1,s3
    56c4:	40e787b3          	sub	a5,a5,a4
    56c8:	02f9a823          	sw	a5,48(s3)
    56cc:	0e012703          	lw	a4,224(sp)
    56d0:	0e412783          	lw	a5,228(sp)
    56d4:	0ce9ac23          	sw	a4,216(s3)
    56d8:	0cf9ae23          	sw	a5,220(s3)
    56dc:	0e812703          	lw	a4,232(sp)
    56e0:	0ec12783          	lw	a5,236(sp)
    56e4:	0ee9a023          	sw	a4,224(s3)
    56e8:	0ef9a223          	sw	a5,228(s3)
    56ec:	058b2783          	lw	a5,88(s6) # f8101058 <__freertos_irq_stack_top+0xf80e5ed8>
    56f0:	04f9a623          	sw	a5,76(s3)
    56f4:	05cb2783          	lw	a5,92(s6)
    56f8:	04f9a823          	sw	a5,80(s3)
    56fc:	060b2783          	lw	a5,96(s6)
    5700:	04f9aa23          	sw	a5,84(s3)
    5704:	000077b7          	lui	a5,0x7
    5708:	f1878513          	addi	a0,a5,-232 # 6f18 <hud>
    570c:	bbdfd0ef          	jal	ra,32c8 <game_hud_observe>
    5710:	0189a683          	lw	a3,24(s3)
    5714:	0249a783          	lw	a5,36(s3)
    5718:	02c9a503          	lw	a0,44(s3)
    571c:	0389a603          	lw	a2,56(s3)
    5720:	00f687b3          	add	a5,a3,a5
    5724:	00d7b733          	sltu	a4,a5,a3
    5728:	0289a683          	lw	a3,40(s3)
    572c:	00d786b3          	add	a3,a5,a3
    5730:	00f6b5b3          	sltu	a1,a3,a5
    5734:	00a68833          	add	a6,a3,a0
    5738:	00e58733          	add	a4,a1,a4
    573c:	00d836b3          	sltu	a3,a6,a3
    5740:	00e686b3          	add	a3,a3,a4
    5744:	00100593          	li	a1,1
    5748:	ee8a8713          	addi	a4,s5,-280
    574c:	00069663          	bnez	a3,5758 <game_run+0xd40>
    5750:	01066463          	bltu	a2,a6,5758 <game_run+0xd40>
    5754:	00000593          	li	a1,0
    5758:	02b9ae23          	sw	a1,60(s3)
    575c:	01012583          	lw	a1,16(sp)
    5760:	0f000693          	li	a3,240
    5764:	00f637b3          	sltu	a5,a2,a5
    5768:	02d586b3          	mul	a3,a1,a3
    576c:	00d706b3          	add	a3,a4,a3
    5770:	06c6a803          	lw	a6,108(a3)
    5774:	0606a583          	lw	a1,96(a3)
    5778:	04f6a023          	sw	a5,64(a3)
    577c:	010585b3          	add	a1,a1,a6
    5780:	0686a803          	lw	a6,104(a3)
    5784:	010585b3          	add	a1,a1,a6
    5788:	0706a803          	lw	a6,112(a3)
    578c:	010585b3          	add	a1,a1,a6
    5790:	00155813          	srli	a6,a0,0x1
    5794:	00b87663          	bgeu	a6,a1,57a0 <game_run+0xd88>
    5798:	0027e793          	ori	a5,a5,2
    579c:	04f6a023          	sw	a5,64(a3)
    57a0:	02a67063          	bgeu	a2,a0,57c0 <game_run+0xda8>
    57a4:	01012683          	lw	a3,16(sp)
    57a8:	0f000793          	li	a5,240
    57ac:	02f687b3          	mul	a5,a3,a5
    57b0:	00f707b3          	add	a5,a4,a5
    57b4:	0407a683          	lw	a3,64(a5)
    57b8:	0046e693          	ori	a3,a3,4
    57bc:	04d7a023          	sw	a3,64(a5)
    57c0:	01012683          	lw	a3,16(sp)
    57c4:	0f000793          	li	a5,240
    57c8:	02f687b3          	mul	a5,a3,a5
    57cc:	00f707b3          	add	a5,a4,a5
    57d0:	0307a683          	lw	a3,48(a5)
    57d4:	00d67863          	bgeu	a2,a3,57e4 <game_run+0xdcc>
    57d8:	0407a683          	lw	a3,64(a5)
    57dc:	0086e693          	ori	a3,a3,8
    57e0:	04d7a023          	sw	a3,64(a5)
    57e4:	01012783          	lw	a5,16(sp)
    57e8:	0f000693          	li	a3,240
    57ec:	00a00637          	lui	a2,0xa00
    57f0:	02d787b3          	mul	a5,a5,a3
    57f4:	04060593          	addi	a1,a2,64 # a00040 <__freertos_irq_stack_top+0x9e4ec0>
    57f8:	00f707b3          	add	a5,a4,a5
    57fc:	0007a783          	lw	a5,0(a5)
    5800:	fff78793          	addi	a5,a5,-1
    5804:	7ff7f793          	andi	a5,a5,2047
    5808:	02d787b3          	mul	a5,a5,a3
    580c:	00000693          	li	a3,0
    5810:	00b787b3          	add	a5,a5,a1
    5814:	0f000593          	li	a1,240
    5818:	00d98833          	add	a6,s3,a3
    581c:	00082803          	lw	a6,0(a6)
    5820:	00d78533          	add	a0,a5,a3
    5824:	00468693          	addi	a3,a3,4
    5828:	01052023          	sw	a6,0(a0) # f8101000 <__freertos_irq_stack_top+0xf80e5e80>
    582c:	feb696e3          	bne	a3,a1,5818 <game_run+0xe00>
    5830:	0330000f          	fence	rw,rw
    5834:	01012783          	lw	a5,16(sp)
    5838:	02d786b3          	mul	a3,a5,a3
    583c:	00d70733          	add	a4,a4,a3
    5840:	00072783          	lw	a5,0(a4)
    5844:	00f62623          	sw	a5,12(a2)
    5848:	04012223          	sw	zero,68(sp)
    584c:	04412c03          	lw	s8,68(sp)
    5850:	f30ff06f          	j	4f80 <game_run+0x568>
    5854:	042a4783          	lbu	a5,66(s4)
    5858:	05c12703          	lw	a4,92(sp)
    585c:	84e79ee3          	bne	a5,a4,50b8 <game_run+0x6a0>
    5860:	043a4703          	lbu	a4,67(s4)
    5864:	06c12783          	lw	a5,108(sp)
    5868:	40f70733          	sub	a4,a4,a5
    586c:	f2cff06f          	j	4f98 <game_run+0x580>
    5870:	060b8e63          	beqz	s7,58ec <game_run+0xed4>
    5874:	00000b93          	li	s7,0
    5878:	00c0006f          	j	5884 <game_run+0xe6c>
    587c:	060b8c63          	beqz	s7,58f4 <game_run+0xedc>
    5880:	00048b93          	mv	s7,s1
    5884:	000c0793          	mv	a5,s8
    5888:	360c1863          	bnez	s8,5bf8 <game_run+0x11e0>
    588c:	03000493          	li	s1,48
    5890:	029d84b3          	mul	s1,s11,s1
    5894:	08412783          	lw	a5,132(sp)
    5898:	f81005b7          	lui	a1,0xf8100
    589c:	f8101537          	lui	a0,0xf8101
    58a0:	009784b3          	add	s1,a5,s1
    58a4:	00048613          	mv	a2,s1
    58a8:	ca1fb0ef          	jal	ra,1548 <display_acquire_back>
    58ac:	00150713          	addi	a4,a0,1 # f8101001 <__freertos_irq_stack_top+0xf80e5e81>
    58b0:	00100793          	li	a5,1
    58b4:	2ae7fa63          	bgeu	a5,a4,5b68 <game_run+0x1150>
    58b8:	00f00513          	li	a0,15
    58bc:	9b8ff06f          	j	4a74 <game_run+0x5c>
    58c0:	fc0b92e3          	bnez	s7,5884 <game_run+0xe6c>
    58c4:	f0048863          	beqz	s1,4fd4 <game_run+0x5bc>
    58c8:	811ff06f          	j	50d8 <game_run+0x6c0>
    58cc:	fa0b94e3          	bnez	s7,5874 <game_run+0xe5c>
    58d0:	ff5ff06f          	j	58c4 <game_run+0xeac>
    58d4:	320b9863          	bnez	s7,5c04 <game_run+0x11ec>
    58d8:	800490e3          	bnez	s1,50d8 <game_run+0x6c0>
    58dc:	00200713          	li	a4,2
    58e0:	eee41a63          	bne	s0,a4,4fd4 <game_run+0x5bc>
    58e4:	ee090863          	beqz	s2,4fd4 <game_run+0x5bc>
    58e8:	ff0ff06f          	j	50d8 <game_run+0x6c0>
    58ec:	00100493          	li	s1,1
    58f0:	fe8ff06f          	j	50d8 <game_run+0x6c0>
    58f4:	000d0493          	mv	s1,s10
    58f8:	fe0ff06f          	j	50d8 <game_run+0x6c0>
    58fc:	02012583          	lw	a1,32(sp)
    5900:	000087b7          	lui	a5,0x8
    5904:	000016b7          	lui	a3,0x1
    5908:	000b8613          	mv	a2,s7
    590c:	00100713          	li	a4,1
    5910:	83068693          	addi	a3,a3,-2000 # 830 <CUSTOM2+0x7d5>
    5914:	13878513          	addi	a0,a5,312 # 8138 <game>
    5918:	ac8fe0ef          	jal	ra,3be0 <game_export>
    591c:	00050613          	mv	a2,a0
    5920:	00054a63          	bltz	a0,5934 <game_run+0xf1c>
    5924:	fff50793          	addi	a5,a0,-1
    5928:	06f12e23          	sw	a5,124(sp)
    592c:	034ad783          	lhu	a5,52(s5)
    5930:	8cdff06f          	j	51fc <game_run+0x7e4>
    5934:	00d00513          	li	a0,13
    5938:	93cff06f          	j	4a74 <game_run+0x5c>
    593c:	0007a683          	lw	a3,0(a5)
    5940:	0047a603          	lw	a2,4(a5)
    5944:	0046a683          	lw	a3,4(a3)
    5948:	00462783          	lw	a5,4(a2)
    594c:	40d787b3          	sub	a5,a5,a3
    5950:	02e78a63          	beq	a5,a4,5984 <game_run+0xf6c>
    5954:	01812603          	lw	a2,24(sp)
    5958:	02012503          	lw	a0,32(sp)
    595c:	000b8593          	mv	a1,s7
    5960:	d95fe0ef          	jal	ra,46f4 <work_size>
    5964:	00050993          	mv	s3,a0
    5968:	00100793          	li	a5,1
    596c:	03812703          	lw	a4,56(sp)
    5970:	02e78733          	mul	a4,a5,a4
    5974:	01973733          	sltu	a4,a4,s9
    5978:	00174713          	xori	a4,a4,1
    597c:	00000513          	li	a0,0
    5980:	93dff06f          	j	52bc <game_run+0x8a4>
    5984:	01812603          	lw	a2,24(sp)
    5988:	02012503          	lw	a0,32(sp)
    598c:	000b8593          	mv	a1,s7
    5990:	08f12623          	sw	a5,140(sp)
    5994:	d61fe0ef          	jal	ra,46f4 <work_size>
    5998:	08c12783          	lw	a5,140(sp)
    599c:	00050993          	mv	s3,a0
    59a0:	fcdff06f          	j	596c <game_run+0xf54>
    59a4:	01812603          	lw	a2,24(sp)
    59a8:	02012503          	lw	a0,32(sp)
    59ac:	000b8593          	mv	a1,s7
    59b0:	d45fe0ef          	jal	ra,46f4 <work_size>
    59b4:	00100793          	li	a5,1
    59b8:	00050993          	mv	s3,a0
    59bc:	8cf412e3          	bne	s0,a5,5280 <game_run+0x868>
    59c0:	fadff06f          	j	596c <game_run+0xf54>
    59c4:	000d0793          	mv	a5,s10
    59c8:	00000713          	li	a4,0
    59cc:	fb1ff06f          	j	597c <game_run+0xf64>
    59d0:	00050663          	beqz	a0,59dc <game_run+0xfc4>
    59d4:	008aa703          	lw	a4,8(s5)
    59d8:	02e12823          	sw	a4,48(sp)
    59dc:	01c12703          	lw	a4,28(sp)
    59e0:	003c0537          	lui	a0,0x3c0
    59e4:	02acb5b3          	mulhu	a1,s9,a0
    59e8:	02f736b3          	mulhu	a3,a4,a5
    59ec:	02f70633          	mul	a2,a4,a5
    59f0:	02ac8533          	mul	a0,s9,a0
    59f4:	71c000ef          	jal	ra,6110 <__udivdi3>
    59f8:	00050813          	mv	a6,a0
    59fc:	00059663          	bnez	a1,5a08 <game_run+0xff0>
    5a00:	000107b7          	lui	a5,0x10
    5a04:	00a7f463          	bgeu	a5,a0,5a0c <game_run+0xff4>
    5a08:	00010837          	lui	a6,0x10
    5a0c:	01812703          	lw	a4,24(sp)
    5a10:	02012603          	lw	a2,32(sp)
    5a14:	0d810793          	addi	a5,sp,216
    5a18:	000085b7          	lui	a1,0x8
    5a1c:	00f12023          	sw	a5,0(sp)
    5a20:	00100893          	li	a7,1
    5a24:	00040793          	mv	a5,s0
    5a28:	000b8693          	mv	a3,s7
    5a2c:	13858593          	addi	a1,a1,312 # 8138 <game>
    5a30:	98c18513          	addi	a0,gp,-1652 # 707c <history>
    5a34:	f90fe0ef          	jal	ra,41c4 <game_visual_apply>
    5a38:	8a051ae3          	bnez	a0,52ec <game_run+0x8d4>
    5a3c:	0d812703          	lw	a4,216(sp)
    5a40:	8a0706e3          	beqz	a4,52ec <game_run+0x8d4>
    5a44:	0f000793          	li	a5,240
    5a48:	02fd87b3          	mul	a5,s11,a5
    5a4c:	00fb07b3          	add	a5,s6,a5
    5a50:	04e7a223          	sw	a4,68(a5) # 10044 <game+0x7f0c>
    5a54:	0dc12703          	lw	a4,220(sp)
    5a58:	0087a423          	sw	s0,8(a5)
    5a5c:	04e7a423          	sw	a4,72(a5)
    5a60:	00200793          	li	a5,2
    5a64:	00f41663          	bne	s0,a5,5a70 <game_run+0x1058>
    5a68:	008aa783          	lw	a5,8(s5)
    5a6c:	02f12823          	sw	a5,48(sp)
    5a70:	07c12783          	lw	a5,124(sp)
    5a74:	01812603          	lw	a2,24(sp)
    5a78:	02012503          	lw	a0,32(sp)
    5a7c:	00479c93          	slli	s9,a5,0x4
    5a80:	019b8cb3          	add	s9,s7,s9
    5a84:	01640793          	addi	a5,s0,22
    5a88:	00fc9223          	sh	a5,4(s9)
    5a8c:	000b8593          	mv	a1,s7
    5a90:	c65fe0ef          	jal	ra,46f4 <work_size>
    5a94:	00050993          	mv	s3,a0
    5a98:	855ff06f          	j	52ec <game_run+0x8d4>
    5a9c:	01412703          	lw	a4,20(sp)
    5aa0:	00153513          	seqz	a0,a0
    5aa4:	02ac8723          	sb	a0,46(s9)
    5aa8:	0a070c63          	beqz	a4,5b60 <game_run+0x1148>
    5aac:	008aa683          	lw	a3,8(s5)
    5ab0:	0f000713          	li	a4,240
    5ab4:	02ed8733          	mul	a4,s11,a4
    5ab8:	00098593          	mv	a1,s3
    5abc:	97818513          	addi	a0,gp,-1672 # 7068 <budget>
    5ac0:	00eb04b3          	add	s1,s6,a4
    5ac4:	01812703          	lw	a4,24(sp)
    5ac8:	00d4a223          	sw	a3,4(s1)
    5acc:	0134aa23          	sw	s3,20(s1)
    5ad0:	00e4a623          	sw	a4,12(s1)
    5ad4:	03000713          	li	a4,48
    5ad8:	02ed8733          	mul	a4,s11,a4
    5adc:	00e787b3          	add	a5,a5,a4
    5ae0:	0287a783          	lw	a5,40(a5)
    5ae4:	07812703          	lw	a4,120(sp)
    5ae8:	00f4a823          	sw	a5,16(s1)
    5aec:	04c12783          	lw	a5,76(sp)
    5af0:	00f4ac23          	sw	a5,24(s1)
    5af4:	05412783          	lw	a5,84(sp)
    5af8:	00f4ae23          	sw	a5,28(s1)
    5afc:	04812783          	lw	a5,72(sp)
    5b00:	02f4a023          	sw	a5,32(s1)
    5b04:	f8b0c7b7          	lui	a5,0xf8b0c
    5b08:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af0e78>
    5b0c:	40e787b3          	sub	a5,a5,a4
    5b10:	02f4a223          	sw	a5,36(s1)
    5b14:	03812783          	lw	a5,56(sp)
    5b18:	02f4ac23          	sw	a5,56(s1)
    5b1c:	c50fc0ef          	jal	ra,1f6c <frame_budget_predict>
    5b20:	008aa783          	lw	a5,8(s5)
    5b24:	02a4aa23          	sw	a0,52(s1)
    5b28:	06f12023          	sw	a5,96(sp)
    5b2c:	00caa783          	lw	a5,12(s5)
    5b30:	06f12423          	sw	a5,104(sp)
    5b34:	042ac783          	lbu	a5,66(s5)
    5b38:	04f12e23          	sw	a5,92(sp)
    5b3c:	043ac783          	lbu	a5,67(s5)
    5b40:	06f12623          	sw	a5,108(sp)
    5b44:	0ff0000f          	fence
    5b48:	0000500f          	.word	0x0000500f
    5b4c:	0ff0000f          	fence
    5b50:	04012423          	sw	zero,72(sp)
    5b54:	04012a23          	sw	zero,84(sp)
    5b58:	04012623          	sw	zero,76(sp)
    5b5c:	d29ff06f          	j	5884 <game_run+0xe6c>
    5b60:	00caa683          	lw	a3,12(s5)
    5b64:	f4dff06f          	j	5ab0 <game_run+0x1098>
    5b68:	000d0793          	mv	a5,s10
    5b6c:	08051663          	bnez	a0,5bf8 <game_run+0x11e0>
    5b70:	8e818593          	addi	a1,gp,-1816 # 6fd8 <before>
    5b74:	f8102537          	lui	a0,0xf8102
    5b78:	f8b0c9b7          	lui	s3,0xf8b0c
    5b7c:	ff89aa83          	lw	s5,-8(s3) # f8b0bff8 <__freertos_irq_stack_top+0xf8af0e78>
    5b80:	b30fc0ef          	jal	ra,1eb0 <platform_snapshot>
    5b84:	000087b7          	lui	a5,0x8
    5b88:	003d9613          	slli	a2,s11,0x3
    5b8c:	12878793          	addi	a5,a5,296 # 8128 <slots>
    5b90:	09810693          	addi	a3,sp,152
    5b94:	00c78633          	add	a2,a5,a2
    5b98:	00048593          	mv	a1,s1
    5b9c:	f8100537          	lui	a0,0xf8100
    5ba0:	d5dfb0ef          	jal	ra,18fc <engine_frame_submit>
    5ba4:	00050663          	beqz	a0,5bb0 <game_run+0x1198>
    5ba8:	01000513          	li	a0,16
    5bac:	ec9fe06f          	j	4a74 <game_run+0x5c>
    5bb0:	0f000693          	li	a3,240
    5bb4:	02dd86b3          	mul	a3,s11,a3
    5bb8:	ff89a703          	lw	a4,-8(s3)
    5bbc:	000087b7          	lui	a5,0x8
    5bc0:	ee878793          	addi	a5,a5,-280 # 7ee8 <records>
    5bc4:	41570733          	sub	a4,a4,s5
    5bc8:	000d0c13          	mv	s8,s10
    5bcc:	00d787b3          	add	a5,a5,a3
    5bd0:	02e7a423          	sw	a4,40(a5)
    5bd4:	04012703          	lw	a4,64(sp)
    5bd8:	00170713          	addi	a4,a4,1
    5bdc:	00e7a023          	sw	a4,0(a5)
    5be0:	ff89a783          	lw	a5,-8(s3)
    5be4:	04e12023          	sw	a4,64(sp)
    5be8:	02012623          	sw	zero,44(sp)
    5bec:	06f12823          	sw	a5,112(sp)
    5bf0:	01b12823          	sw	s11,16(sp)
    5bf4:	00000793          	li	a5,0
    5bf8:	000b8493          	mv	s1,s7
    5bfc:	00078b93          	mv	s7,a5
    5c00:	ad4ff06f          	j	4ed4 <game_run+0x4bc>
    5c04:	00078b93          	mv	s7,a5
    5c08:	c7dff06f          	j	5884 <game_run+0xe6c>

00005c0c <__divdi3>:
    5c0c:	00000813          	li	a6,0
    5c10:	1205c863          	bltz	a1,5d40 <__divdi3+0x134>
    5c14:	0006dc63          	bgez	a3,5c2c <__divdi3+0x20>
    5c18:	00c037b3          	snez	a5,a2
    5c1c:	40d006b3          	neg	a3,a3
    5c20:	fff84813          	not	a6,a6
    5c24:	40f686b3          	sub	a3,a3,a5
    5c28:	40c00633          	neg	a2,a2
    5c2c:	00060893          	mv	a7,a2
    5c30:	00050713          	mv	a4,a0
    5c34:	00058313          	mv	t1,a1
    5c38:	0e069c63          	bnez	a3,5d30 <__divdi3+0x124>
    5c3c:	16c5f863          	bgeu	a1,a2,5dac <__divdi3+0x1a0>
    5c40:	000107b7          	lui	a5,0x10
    5c44:	22f66863          	bltu	a2,a5,5e74 <__divdi3+0x268>
    5c48:	010007b7          	lui	a5,0x1000
    5c4c:	00f637b3          	sltu	a5,a2,a5
    5c50:	40f007b3          	neg	a5,a5
    5c54:	ff87f793          	andi	a5,a5,-8
    5c58:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe4e98>
    5c5c:	00f65e33          	srl	t3,a2,a5
    5c60:	00001697          	auipc	a3,0x1
    5c64:	1a068693          	addi	a3,a3,416 # 6e00 <__clz_tab>
    5c68:	01c686b3          	add	a3,a3,t3
    5c6c:	0006c683          	lbu	a3,0(a3)
    5c70:	02000e13          	li	t3,32
    5c74:	00f687b3          	add	a5,a3,a5
    5c78:	40fe06b3          	sub	a3,t3,a5
    5c7c:	00fe0c63          	beq	t3,a5,5c94 <__divdi3+0x88>
    5c80:	00d59333          	sll	t1,a1,a3
    5c84:	00f557b3          	srl	a5,a0,a5
    5c88:	00d618b3          	sll	a7,a2,a3
    5c8c:	0067e333          	or	t1,a5,t1
    5c90:	00d51733          	sll	a4,a0,a3
    5c94:	0108d613          	srli	a2,a7,0x10
    5c98:	02c35533          	divu	a0,t1,a2
    5c9c:	01089693          	slli	a3,a7,0x10
    5ca0:	0106d693          	srli	a3,a3,0x10
    5ca4:	01075793          	srli	a5,a4,0x10
    5ca8:	02c37333          	remu	t1,t1,a2
    5cac:	02a685b3          	mul	a1,a3,a0
    5cb0:	01031313          	slli	t1,t1,0x10
    5cb4:	0067e7b3          	or	a5,a5,t1
    5cb8:	00b7fc63          	bgeu	a5,a1,5cd0 <__divdi3+0xc4>
    5cbc:	00f887b3          	add	a5,a7,a5
    5cc0:	fff50313          	addi	t1,a0,-1 # f80fffff <__freertos_irq_stack_top+0xf80e4e7f>
    5cc4:	0117e463          	bltu	a5,a7,5ccc <__divdi3+0xc0>
    5cc8:	42b7e863          	bltu	a5,a1,60f8 <__divdi3+0x4ec>
    5ccc:	00030513          	mv	a0,t1
    5cd0:	40b787b3          	sub	a5,a5,a1
    5cd4:	02c7d5b3          	divu	a1,a5,a2
    5cd8:	01071713          	slli	a4,a4,0x10
    5cdc:	01075713          	srli	a4,a4,0x10
    5ce0:	02c7f7b3          	remu	a5,a5,a2
    5ce4:	02b686b3          	mul	a3,a3,a1
    5ce8:	01079793          	slli	a5,a5,0x10
    5cec:	00f76733          	or	a4,a4,a5
    5cf0:	00d77e63          	bgeu	a4,a3,5d0c <__divdi3+0x100>
    5cf4:	00e88733          	add	a4,a7,a4
    5cf8:	fff58793          	addi	a5,a1,-1
    5cfc:	01176663          	bltu	a4,a7,5d08 <__divdi3+0xfc>
    5d00:	ffe58593          	addi	a1,a1,-2
    5d04:	00d76463          	bltu	a4,a3,5d0c <__divdi3+0x100>
    5d08:	00078593          	mv	a1,a5
    5d0c:	01051513          	slli	a0,a0,0x10
    5d10:	00b56533          	or	a0,a0,a1
    5d14:	00000593          	li	a1,0
    5d18:	00080a63          	beqz	a6,5d2c <__divdi3+0x120>
    5d1c:	00a037b3          	snez	a5,a0
    5d20:	40b005b3          	neg	a1,a1
    5d24:	40f585b3          	sub	a1,a1,a5
    5d28:	40a00533          	neg	a0,a0
    5d2c:	00008067          	ret
    5d30:	02d5f463          	bgeu	a1,a3,5d58 <__divdi3+0x14c>
    5d34:	00000593          	li	a1,0
    5d38:	00000513          	li	a0,0
    5d3c:	fddff06f          	j	5d18 <__divdi3+0x10c>
    5d40:	00a037b3          	snez	a5,a0
    5d44:	40b005b3          	neg	a1,a1
    5d48:	40f585b3          	sub	a1,a1,a5
    5d4c:	40a00533          	neg	a0,a0
    5d50:	fff00813          	li	a6,-1
    5d54:	ec1ff06f          	j	5c14 <__divdi3+0x8>
    5d58:	000107b7          	lui	a5,0x10
    5d5c:	1ef6ea63          	bltu	a3,a5,5f50 <__divdi3+0x344>
    5d60:	010007b7          	lui	a5,0x1000
    5d64:	00f6b7b3          	sltu	a5,a3,a5
    5d68:	40f007b3          	neg	a5,a5
    5d6c:	ff87f793          	andi	a5,a5,-8
    5d70:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe4e98>
    5d74:	00f6d8b3          	srl	a7,a3,a5
    5d78:	00001717          	auipc	a4,0x1
    5d7c:	08870713          	addi	a4,a4,136 # 6e00 <__clz_tab>
    5d80:	01170733          	add	a4,a4,a7
    5d84:	00074703          	lbu	a4,0(a4)
    5d88:	02000313          	li	t1,32
    5d8c:	00f70733          	add	a4,a4,a5
    5d90:	40e308b3          	sub	a7,t1,a4
    5d94:	1ee31663          	bne	t1,a4,5f80 <__divdi3+0x374>
    5d98:	32b6e463          	bltu	a3,a1,60c0 <__divdi3+0x4b4>
    5d9c:	00c53533          	sltu	a0,a0,a2
    5da0:	00154513          	xori	a0,a0,1
    5da4:	00000593          	li	a1,0
    5da8:	f71ff06f          	j	5d18 <__divdi3+0x10c>
    5dac:	0c060c63          	beqz	a2,5e84 <__divdi3+0x278>
    5db0:	000107b7          	lui	a5,0x10
    5db4:	2ef67c63          	bgeu	a2,a5,60ac <__divdi3+0x4a0>
    5db8:	10063313          	sltiu	t1,a2,256
    5dbc:	00134313          	xori	t1,t1,1
    5dc0:	00331313          	slli	t1,t1,0x3
    5dc4:	006656b3          	srl	a3,a2,t1
    5dc8:	00001797          	auipc	a5,0x1
    5dcc:	03878793          	addi	a5,a5,56 # 6e00 <__clz_tab>
    5dd0:	00d787b3          	add	a5,a5,a3
    5dd4:	0007c683          	lbu	a3,0(a5)
    5dd8:	02000793          	li	a5,32
    5ddc:	006686b3          	add	a3,a3,t1
    5de0:	40d78eb3          	sub	t4,a5,a3
    5de4:	0cd79463          	bne	a5,a3,5eac <__divdi3+0x2a0>
    5de8:	40c586b3          	sub	a3,a1,a2
    5dec:	01065313          	srli	t1,a2,0x10
    5df0:	01061613          	slli	a2,a2,0x10
    5df4:	01065613          	srli	a2,a2,0x10
    5df8:	00100593          	li	a1,1
    5dfc:	0266d533          	divu	a0,a3,t1
    5e00:	01075793          	srli	a5,a4,0x10
    5e04:	0266f6b3          	remu	a3,a3,t1
    5e08:	02c50e33          	mul	t3,a0,a2
    5e0c:	01069693          	slli	a3,a3,0x10
    5e10:	00d7e7b3          	or	a5,a5,a3
    5e14:	01c7fc63          	bgeu	a5,t3,5e2c <__divdi3+0x220>
    5e18:	00f887b3          	add	a5,a7,a5
    5e1c:	fff50693          	addi	a3,a0,-1
    5e20:	0117e463          	bltu	a5,a7,5e28 <__divdi3+0x21c>
    5e24:	2dc7e463          	bltu	a5,t3,60ec <__divdi3+0x4e0>
    5e28:	00068513          	mv	a0,a3
    5e2c:	41c787b3          	sub	a5,a5,t3
    5e30:	0267d6b3          	divu	a3,a5,t1
    5e34:	01071713          	slli	a4,a4,0x10
    5e38:	01075713          	srli	a4,a4,0x10
    5e3c:	0267f7b3          	remu	a5,a5,t1
    5e40:	02c68633          	mul	a2,a3,a2
    5e44:	01079793          	slli	a5,a5,0x10
    5e48:	00f76733          	or	a4,a4,a5
    5e4c:	00c77e63          	bgeu	a4,a2,5e68 <__divdi3+0x25c>
    5e50:	00e88733          	add	a4,a7,a4
    5e54:	fff68793          	addi	a5,a3,-1
    5e58:	01176663          	bltu	a4,a7,5e64 <__divdi3+0x258>
    5e5c:	ffe68693          	addi	a3,a3,-2
    5e60:	00c76463          	bltu	a4,a2,5e68 <__divdi3+0x25c>
    5e64:	00078693          	mv	a3,a5
    5e68:	01051513          	slli	a0,a0,0x10
    5e6c:	00d56533          	or	a0,a0,a3
    5e70:	ea9ff06f          	j	5d18 <__divdi3+0x10c>
    5e74:	10063793          	sltiu	a5,a2,256
    5e78:	0017c793          	xori	a5,a5,1
    5e7c:	00379793          	slli	a5,a5,0x3
    5e80:	dddff06f          	j	5c5c <__divdi3+0x50>
    5e84:	00000693          	li	a3,0
    5e88:	00001797          	auipc	a5,0x1
    5e8c:	f7878793          	addi	a5,a5,-136 # 6e00 <__clz_tab>
    5e90:	00d787b3          	add	a5,a5,a3
    5e94:	0007c683          	lbu	a3,0(a5)
    5e98:	00000313          	li	t1,0
    5e9c:	02000793          	li	a5,32
    5ea0:	006686b3          	add	a3,a3,t1
    5ea4:	40d78eb3          	sub	t4,a5,a3
    5ea8:	f4d780e3          	beq	a5,a3,5de8 <__divdi3+0x1dc>
    5eac:	01d618b3          	sll	a7,a2,t4
    5eb0:	00d5de33          	srl	t3,a1,a3
    5eb4:	0108d313          	srli	t1,a7,0x10
    5eb8:	026e57b3          	divu	a5,t3,t1
    5ebc:	01089613          	slli	a2,a7,0x10
    5ec0:	01065613          	srli	a2,a2,0x10
    5ec4:	00d556b3          	srl	a3,a0,a3
    5ec8:	01d51733          	sll	a4,a0,t4
    5ecc:	01d595b3          	sll	a1,a1,t4
    5ed0:	00b6e6b3          	or	a3,a3,a1
    5ed4:	0106d593          	srli	a1,a3,0x10
    5ed8:	026e7e33          	remu	t3,t3,t1
    5edc:	02f60533          	mul	a0,a2,a5
    5ee0:	010e1e13          	slli	t3,t3,0x10
    5ee4:	01c5e5b3          	or	a1,a1,t3
    5ee8:	00a5fe63          	bgeu	a1,a0,5f04 <__divdi3+0x2f8>
    5eec:	00b885b3          	add	a1,a7,a1
    5ef0:	fff78e13          	addi	t3,a5,-1
    5ef4:	1f15e463          	bltu	a1,a7,60dc <__divdi3+0x4d0>
    5ef8:	1ea5f263          	bgeu	a1,a0,60dc <__divdi3+0x4d0>
    5efc:	ffe78793          	addi	a5,a5,-2
    5f00:	011585b3          	add	a1,a1,a7
    5f04:	40a585b3          	sub	a1,a1,a0
    5f08:	0265d533          	divu	a0,a1,t1
    5f0c:	01069693          	slli	a3,a3,0x10
    5f10:	0106d693          	srli	a3,a3,0x10
    5f14:	0265f5b3          	remu	a1,a1,t1
    5f18:	02a60e33          	mul	t3,a2,a0
    5f1c:	01059593          	slli	a1,a1,0x10
    5f20:	00b6e6b3          	or	a3,a3,a1
    5f24:	01c6fe63          	bgeu	a3,t3,5f40 <__divdi3+0x334>
    5f28:	00d886b3          	add	a3,a7,a3
    5f2c:	fff50593          	addi	a1,a0,-1
    5f30:	1916ee63          	bltu	a3,a7,60cc <__divdi3+0x4c0>
    5f34:	19c6fc63          	bgeu	a3,t3,60cc <__divdi3+0x4c0>
    5f38:	ffe50513          	addi	a0,a0,-2
    5f3c:	011686b3          	add	a3,a3,a7
    5f40:	01079593          	slli	a1,a5,0x10
    5f44:	41c686b3          	sub	a3,a3,t3
    5f48:	00a5e5b3          	or	a1,a1,a0
    5f4c:	eb1ff06f          	j	5dfc <__divdi3+0x1f0>
    5f50:	1006b793          	sltiu	a5,a3,256
    5f54:	0017c793          	xori	a5,a5,1
    5f58:	00379793          	slli	a5,a5,0x3
    5f5c:	00f6d8b3          	srl	a7,a3,a5
    5f60:	00001717          	auipc	a4,0x1
    5f64:	ea070713          	addi	a4,a4,-352 # 6e00 <__clz_tab>
    5f68:	01170733          	add	a4,a4,a7
    5f6c:	00074703          	lbu	a4,0(a4)
    5f70:	02000313          	li	t1,32
    5f74:	00f70733          	add	a4,a4,a5
    5f78:	40e308b3          	sub	a7,t1,a4
    5f7c:	e0e30ee3          	beq	t1,a4,5d98 <__divdi3+0x18c>
    5f80:	00e65eb3          	srl	t4,a2,a4
    5f84:	011696b3          	sll	a3,a3,a7
    5f88:	00deeeb3          	or	t4,t4,a3
    5f8c:	00e5d333          	srl	t1,a1,a4
    5f90:	010edf13          	srli	t5,t4,0x10
    5f94:	03e357b3          	divu	a5,t1,t5
    5f98:	010e9e13          	slli	t3,t4,0x10
    5f9c:	011595b3          	sll	a1,a1,a7
    5fa0:	010e5e13          	srli	t3,t3,0x10
    5fa4:	00e55733          	srl	a4,a0,a4
    5fa8:	00b76733          	or	a4,a4,a1
    5fac:	01075693          	srli	a3,a4,0x10
    5fb0:	01161633          	sll	a2,a2,a7
    5fb4:	03e37333          	remu	t1,t1,t5
    5fb8:	02fe05b3          	mul	a1,t3,a5
    5fbc:	01031313          	slli	t1,t1,0x10
    5fc0:	0066e6b3          	or	a3,a3,t1
    5fc4:	00b6fe63          	bgeu	a3,a1,5fe0 <__divdi3+0x3d4>
    5fc8:	00de86b3          	add	a3,t4,a3
    5fcc:	fff78313          	addi	t1,a5,-1
    5fd0:	11d6ea63          	bltu	a3,t4,60e4 <__divdi3+0x4d8>
    5fd4:	10b6f863          	bgeu	a3,a1,60e4 <__divdi3+0x4d8>
    5fd8:	ffe78793          	addi	a5,a5,-2
    5fdc:	01d686b3          	add	a3,a3,t4
    5fe0:	40b686b3          	sub	a3,a3,a1
    5fe4:	03e6d5b3          	divu	a1,a3,t5
    5fe8:	01071713          	slli	a4,a4,0x10
    5fec:	01075713          	srli	a4,a4,0x10
    5ff0:	03e6f6b3          	remu	a3,a3,t5
    5ff4:	02be0333          	mul	t1,t3,a1
    5ff8:	01069693          	slli	a3,a3,0x10
    5ffc:	00d76733          	or	a4,a4,a3
    6000:	00677e63          	bgeu	a4,t1,601c <__divdi3+0x410>
    6004:	00ee8733          	add	a4,t4,a4
    6008:	fff58693          	addi	a3,a1,-1
    600c:	0dd76463          	bltu	a4,t4,60d4 <__divdi3+0x4c8>
    6010:	0c677263          	bgeu	a4,t1,60d4 <__divdi3+0x4c8>
    6014:	ffe58593          	addi	a1,a1,-2
    6018:	01d70733          	add	a4,a4,t4
    601c:	01079793          	slli	a5,a5,0x10
    6020:	00010f37          	lui	t5,0x10
    6024:	00b7e7b3          	or	a5,a5,a1
    6028:	ffff0693          	addi	a3,t5,-1 # ffff <game+0x7ec7>
    602c:	00d7f5b3          	and	a1,a5,a3
    6030:	0107de13          	srli	t3,a5,0x10
    6034:	00d676b3          	and	a3,a2,a3
    6038:	01065613          	srli	a2,a2,0x10
    603c:	02d58eb3          	mul	t4,a1,a3
    6040:	40670733          	sub	a4,a4,t1
    6044:	02de06b3          	mul	a3,t3,a3
    6048:	010ed313          	srli	t1,t4,0x10
    604c:	02c585b3          	mul	a1,a1,a2
    6050:	00d585b3          	add	a1,a1,a3
    6054:	00b305b3          	add	a1,t1,a1
    6058:	02ce0e33          	mul	t3,t3,a2
    605c:	00d5f463          	bgeu	a1,a3,6064 <__divdi3+0x458>
    6060:	01ee0e33          	add	t3,t3,t5
    6064:	0105d693          	srli	a3,a1,0x10
    6068:	01c686b3          	add	a3,a3,t3
    606c:	02d76a63          	bltu	a4,a3,60a0 <__divdi3+0x494>
    6070:	00d70863          	beq	a4,a3,6080 <__divdi3+0x474>
    6074:	00078513          	mv	a0,a5
    6078:	00000593          	li	a1,0
    607c:	c9dff06f          	j	5d18 <__divdi3+0x10c>
    6080:	000106b7          	lui	a3,0x10
    6084:	fff68693          	addi	a3,a3,-1 # ffff <game+0x7ec7>
    6088:	00d5f733          	and	a4,a1,a3
    608c:	01071713          	slli	a4,a4,0x10
    6090:	00defeb3          	and	t4,t4,a3
    6094:	01151533          	sll	a0,a0,a7
    6098:	01d70733          	add	a4,a4,t4
    609c:	fce57ce3          	bgeu	a0,a4,6074 <__divdi3+0x468>
    60a0:	fff78513          	addi	a0,a5,-1
    60a4:	00000593          	li	a1,0
    60a8:	c71ff06f          	j	5d18 <__divdi3+0x10c>
    60ac:	010007b7          	lui	a5,0x1000
    60b0:	04f67a63          	bgeu	a2,a5,6104 <__divdi3+0x4f8>
    60b4:	01065693          	srli	a3,a2,0x10
    60b8:	01000313          	li	t1,16
    60bc:	d0dff06f          	j	5dc8 <__divdi3+0x1bc>
    60c0:	00000593          	li	a1,0
    60c4:	00100513          	li	a0,1
    60c8:	c51ff06f          	j	5d18 <__divdi3+0x10c>
    60cc:	00058513          	mv	a0,a1
    60d0:	e71ff06f          	j	5f40 <__divdi3+0x334>
    60d4:	00068593          	mv	a1,a3
    60d8:	f45ff06f          	j	601c <__divdi3+0x410>
    60dc:	000e0793          	mv	a5,t3
    60e0:	e25ff06f          	j	5f04 <__divdi3+0x2f8>
    60e4:	00030793          	mv	a5,t1
    60e8:	ef9ff06f          	j	5fe0 <__divdi3+0x3d4>
    60ec:	ffe50513          	addi	a0,a0,-2
    60f0:	011787b3          	add	a5,a5,a7
    60f4:	d39ff06f          	j	5e2c <__divdi3+0x220>
    60f8:	ffe50513          	addi	a0,a0,-2
    60fc:	011787b3          	add	a5,a5,a7
    6100:	bd1ff06f          	j	5cd0 <__divdi3+0xc4>
    6104:	01865693          	srli	a3,a2,0x18
    6108:	01800313          	li	t1,24
    610c:	cbdff06f          	j	5dc8 <__divdi3+0x1bc>

00006110 <__udivdi3>:
    6110:	00060813          	mv	a6,a2
    6114:	00050893          	mv	a7,a0
    6118:	00058713          	mv	a4,a1
    611c:	0e069263          	bnez	a3,6200 <__udivdi3+0xf0>
    6120:	14c5f263          	bgeu	a1,a2,6264 <__udivdi3+0x154>
    6124:	000107b7          	lui	a5,0x10
    6128:	20f66263          	bltu	a2,a5,632c <__udivdi3+0x21c>
    612c:	010007b7          	lui	a5,0x1000
    6130:	00f637b3          	sltu	a5,a2,a5
    6134:	40f007b3          	neg	a5,a5
    6138:	ff87f793          	andi	a5,a5,-8
    613c:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe4e98>
    6140:	00f65333          	srl	t1,a2,a5
    6144:	00001697          	auipc	a3,0x1
    6148:	cbc68693          	addi	a3,a3,-836 # 6e00 <__clz_tab>
    614c:	006686b3          	add	a3,a3,t1
    6150:	0006c683          	lbu	a3,0(a3)
    6154:	02000313          	li	t1,32
    6158:	00f687b3          	add	a5,a3,a5
    615c:	40f306b3          	sub	a3,t1,a5
    6160:	00f30c63          	beq	t1,a5,6178 <__udivdi3+0x68>
    6164:	00d59733          	sll	a4,a1,a3
    6168:	00f557b3          	srl	a5,a0,a5
    616c:	00d61833          	sll	a6,a2,a3
    6170:	00e7e733          	or	a4,a5,a4
    6174:	00d518b3          	sll	a7,a0,a3
    6178:	01085613          	srli	a2,a6,0x10
    617c:	02c75533          	divu	a0,a4,a2
    6180:	01081693          	slli	a3,a6,0x10
    6184:	0106d693          	srli	a3,a3,0x10
    6188:	0108d793          	srli	a5,a7,0x10
    618c:	02c77733          	remu	a4,a4,a2
    6190:	02a685b3          	mul	a1,a3,a0
    6194:	01071713          	slli	a4,a4,0x10
    6198:	00e7e7b3          	or	a5,a5,a4
    619c:	00b7fc63          	bgeu	a5,a1,61b4 <__udivdi3+0xa4>
    61a0:	00f807b3          	add	a5,a6,a5
    61a4:	fff50713          	addi	a4,a0,-1
    61a8:	0107e463          	bltu	a5,a6,61b0 <__udivdi3+0xa0>
    61ac:	40b7e263          	bltu	a5,a1,65b0 <__udivdi3+0x4a0>
    61b0:	00070513          	mv	a0,a4
    61b4:	40b787b3          	sub	a5,a5,a1
    61b8:	02c7d733          	divu	a4,a5,a2
    61bc:	01089893          	slli	a7,a7,0x10
    61c0:	0108d893          	srli	a7,a7,0x10
    61c4:	02c7f7b3          	remu	a5,a5,a2
    61c8:	02e686b3          	mul	a3,a3,a4
    61cc:	01079793          	slli	a5,a5,0x10
    61d0:	00f8e8b3          	or	a7,a7,a5
    61d4:	00d8fe63          	bgeu	a7,a3,61f0 <__udivdi3+0xe0>
    61d8:	011808b3          	add	a7,a6,a7
    61dc:	fff70793          	addi	a5,a4,-1
    61e0:	0108e663          	bltu	a7,a6,61ec <__udivdi3+0xdc>
    61e4:	ffe70713          	addi	a4,a4,-2
    61e8:	00d8e463          	bltu	a7,a3,61f0 <__udivdi3+0xe0>
    61ec:	00078713          	mv	a4,a5
    61f0:	01051513          	slli	a0,a0,0x10
    61f4:	00e56533          	or	a0,a0,a4
    61f8:	00000593          	li	a1,0
    61fc:	00008067          	ret
    6200:	00d5f863          	bgeu	a1,a3,6210 <__udivdi3+0x100>
    6204:	00000593          	li	a1,0
    6208:	00000513          	li	a0,0
    620c:	00008067          	ret
    6210:	000107b7          	lui	a5,0x10
    6214:	1ef6ea63          	bltu	a3,a5,6408 <__udivdi3+0x2f8>
    6218:	010007b7          	lui	a5,0x1000
    621c:	00f6b7b3          	sltu	a5,a3,a5
    6220:	40f007b3          	neg	a5,a5
    6224:	ff87f793          	andi	a5,a5,-8
    6228:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe4e98>
    622c:	00f6d833          	srl	a6,a3,a5
    6230:	00001717          	auipc	a4,0x1
    6234:	bd070713          	addi	a4,a4,-1072 # 6e00 <__clz_tab>
    6238:	01070733          	add	a4,a4,a6
    623c:	00074703          	lbu	a4,0(a4)
    6240:	02000893          	li	a7,32
    6244:	00f70733          	add	a4,a4,a5
    6248:	40e88833          	sub	a6,a7,a4
    624c:	1ee89663          	bne	a7,a4,6438 <__udivdi3+0x328>
    6250:	32b6e463          	bltu	a3,a1,6578 <__udivdi3+0x468>
    6254:	00c53533          	sltu	a0,a0,a2
    6258:	00154513          	xori	a0,a0,1
    625c:	00000593          	li	a1,0
    6260:	00008067          	ret
    6264:	0c060c63          	beqz	a2,633c <__udivdi3+0x22c>
    6268:	000107b7          	lui	a5,0x10
    626c:	2ef67c63          	bgeu	a2,a5,6564 <__udivdi3+0x454>
    6270:	10063713          	sltiu	a4,a2,256
    6274:	00174713          	xori	a4,a4,1
    6278:	00371713          	slli	a4,a4,0x3
    627c:	00e656b3          	srl	a3,a2,a4
    6280:	00001797          	auipc	a5,0x1
    6284:	b8078793          	addi	a5,a5,-1152 # 6e00 <__clz_tab>
    6288:	00d787b3          	add	a5,a5,a3
    628c:	0007c783          	lbu	a5,0(a5)
    6290:	02000693          	li	a3,32
    6294:	00e787b3          	add	a5,a5,a4
    6298:	40f68eb3          	sub	t4,a3,a5
    629c:	0cf69463          	bne	a3,a5,6364 <__udivdi3+0x254>
    62a0:	40c587b3          	sub	a5,a1,a2
    62a4:	01065693          	srli	a3,a2,0x10
    62a8:	01061613          	slli	a2,a2,0x10
    62ac:	01065613          	srli	a2,a2,0x10
    62b0:	00100593          	li	a1,1
    62b4:	02d7d533          	divu	a0,a5,a3
    62b8:	0108d713          	srli	a4,a7,0x10
    62bc:	02d7f7b3          	remu	a5,a5,a3
    62c0:	02c50333          	mul	t1,a0,a2
    62c4:	01079793          	slli	a5,a5,0x10
    62c8:	00f767b3          	or	a5,a4,a5
    62cc:	0067fc63          	bgeu	a5,t1,62e4 <__udivdi3+0x1d4>
    62d0:	00f807b3          	add	a5,a6,a5
    62d4:	fff50713          	addi	a4,a0,-1
    62d8:	0107e463          	bltu	a5,a6,62e0 <__udivdi3+0x1d0>
    62dc:	2c67e463          	bltu	a5,t1,65a4 <__udivdi3+0x494>
    62e0:	00070513          	mv	a0,a4
    62e4:	406787b3          	sub	a5,a5,t1
    62e8:	02d7d733          	divu	a4,a5,a3
    62ec:	01089893          	slli	a7,a7,0x10
    62f0:	0108d893          	srli	a7,a7,0x10
    62f4:	02d7f7b3          	remu	a5,a5,a3
    62f8:	02c70633          	mul	a2,a4,a2
    62fc:	01079793          	slli	a5,a5,0x10
    6300:	00f8e8b3          	or	a7,a7,a5
    6304:	00c8fe63          	bgeu	a7,a2,6320 <__udivdi3+0x210>
    6308:	011808b3          	add	a7,a6,a7
    630c:	fff70793          	addi	a5,a4,-1
    6310:	0108e663          	bltu	a7,a6,631c <__udivdi3+0x20c>
    6314:	ffe70713          	addi	a4,a4,-2
    6318:	00c8e463          	bltu	a7,a2,6320 <__udivdi3+0x210>
    631c:	00078713          	mv	a4,a5
    6320:	01051513          	slli	a0,a0,0x10
    6324:	00e56533          	or	a0,a0,a4
    6328:	00008067          	ret
    632c:	10063793          	sltiu	a5,a2,256
    6330:	0017c793          	xori	a5,a5,1
    6334:	00379793          	slli	a5,a5,0x3
    6338:	e09ff06f          	j	6140 <__udivdi3+0x30>
    633c:	00000693          	li	a3,0
    6340:	00001797          	auipc	a5,0x1
    6344:	ac078793          	addi	a5,a5,-1344 # 6e00 <__clz_tab>
    6348:	00d787b3          	add	a5,a5,a3
    634c:	0007c783          	lbu	a5,0(a5)
    6350:	00000713          	li	a4,0
    6354:	02000693          	li	a3,32
    6358:	00e787b3          	add	a5,a5,a4
    635c:	40f68eb3          	sub	t4,a3,a5
    6360:	f4f680e3          	beq	a3,a5,62a0 <__udivdi3+0x190>
    6364:	01d61833          	sll	a6,a2,t4
    6368:	00f5d333          	srl	t1,a1,a5
    636c:	01085693          	srli	a3,a6,0x10
    6370:	02d35e33          	divu	t3,t1,a3
    6374:	01081613          	slli	a2,a6,0x10
    6378:	01d595b3          	sll	a1,a1,t4
    637c:	01065613          	srli	a2,a2,0x10
    6380:	00f557b3          	srl	a5,a0,a5
    6384:	00b7e7b3          	or	a5,a5,a1
    6388:	0107d713          	srli	a4,a5,0x10
    638c:	01d518b3          	sll	a7,a0,t4
    6390:	02d37333          	remu	t1,t1,a3
    6394:	03c605b3          	mul	a1,a2,t3
    6398:	01031313          	slli	t1,t1,0x10
    639c:	00676733          	or	a4,a4,t1
    63a0:	00b77e63          	bgeu	a4,a1,63bc <__udivdi3+0x2ac>
    63a4:	00e80733          	add	a4,a6,a4
    63a8:	fffe0513          	addi	a0,t3,-1
    63ac:	1f076463          	bltu	a4,a6,6594 <__udivdi3+0x484>
    63b0:	1eb77263          	bgeu	a4,a1,6594 <__udivdi3+0x484>
    63b4:	ffee0e13          	addi	t3,t3,-2
    63b8:	01070733          	add	a4,a4,a6
    63bc:	40b70733          	sub	a4,a4,a1
    63c0:	02d75533          	divu	a0,a4,a3
    63c4:	01079793          	slli	a5,a5,0x10
    63c8:	0107d793          	srli	a5,a5,0x10
    63cc:	02d77733          	remu	a4,a4,a3
    63d0:	02a60333          	mul	t1,a2,a0
    63d4:	01071713          	slli	a4,a4,0x10
    63d8:	00e7e7b3          	or	a5,a5,a4
    63dc:	0067fe63          	bgeu	a5,t1,63f8 <__udivdi3+0x2e8>
    63e0:	00f807b3          	add	a5,a6,a5
    63e4:	fff50713          	addi	a4,a0,-1
    63e8:	1907ee63          	bltu	a5,a6,6584 <__udivdi3+0x474>
    63ec:	1867fc63          	bgeu	a5,t1,6584 <__udivdi3+0x474>
    63f0:	ffe50513          	addi	a0,a0,-2
    63f4:	010787b3          	add	a5,a5,a6
    63f8:	010e1593          	slli	a1,t3,0x10
    63fc:	406787b3          	sub	a5,a5,t1
    6400:	00a5e5b3          	or	a1,a1,a0
    6404:	eb1ff06f          	j	62b4 <__udivdi3+0x1a4>
    6408:	1006b793          	sltiu	a5,a3,256
    640c:	0017c793          	xori	a5,a5,1
    6410:	00379793          	slli	a5,a5,0x3
    6414:	00f6d833          	srl	a6,a3,a5
    6418:	00001717          	auipc	a4,0x1
    641c:	9e870713          	addi	a4,a4,-1560 # 6e00 <__clz_tab>
    6420:	01070733          	add	a4,a4,a6
    6424:	00074703          	lbu	a4,0(a4)
    6428:	02000893          	li	a7,32
    642c:	00f70733          	add	a4,a4,a5
    6430:	40e88833          	sub	a6,a7,a4
    6434:	e0e88ee3          	beq	a7,a4,6250 <__udivdi3+0x140>
    6438:	00e65e33          	srl	t3,a2,a4
    643c:	010696b3          	sll	a3,a3,a6
    6440:	00de6e33          	or	t3,t3,a3
    6444:	00e5d8b3          	srl	a7,a1,a4
    6448:	010e5e93          	srli	t4,t3,0x10
    644c:	03d8d7b3          	divu	a5,a7,t4
    6450:	010e1313          	slli	t1,t3,0x10
    6454:	010595b3          	sll	a1,a1,a6
    6458:	01035313          	srli	t1,t1,0x10
    645c:	00e55733          	srl	a4,a0,a4
    6460:	00b76733          	or	a4,a4,a1
    6464:	01075693          	srli	a3,a4,0x10
    6468:	01061633          	sll	a2,a2,a6
    646c:	03d8f8b3          	remu	a7,a7,t4
    6470:	02f305b3          	mul	a1,t1,a5
    6474:	01089893          	slli	a7,a7,0x10
    6478:	0116e6b3          	or	a3,a3,a7
    647c:	00b6fe63          	bgeu	a3,a1,6498 <__udivdi3+0x388>
    6480:	00de06b3          	add	a3,t3,a3
    6484:	fff78893          	addi	a7,a5,-1
    6488:	11c6ea63          	bltu	a3,t3,659c <__udivdi3+0x48c>
    648c:	10b6f863          	bgeu	a3,a1,659c <__udivdi3+0x48c>
    6490:	ffe78793          	addi	a5,a5,-2
    6494:	01c686b3          	add	a3,a3,t3
    6498:	40b686b3          	sub	a3,a3,a1
    649c:	03d6d5b3          	divu	a1,a3,t4
    64a0:	01071713          	slli	a4,a4,0x10
    64a4:	01075713          	srli	a4,a4,0x10
    64a8:	03d6f6b3          	remu	a3,a3,t4
    64ac:	02b308b3          	mul	a7,t1,a1
    64b0:	01069693          	slli	a3,a3,0x10
    64b4:	00d76733          	or	a4,a4,a3
    64b8:	01177e63          	bgeu	a4,a7,64d4 <__udivdi3+0x3c4>
    64bc:	00ee0733          	add	a4,t3,a4
    64c0:	fff58693          	addi	a3,a1,-1
    64c4:	0dc76463          	bltu	a4,t3,658c <__udivdi3+0x47c>
    64c8:	0d177263          	bgeu	a4,a7,658c <__udivdi3+0x47c>
    64cc:	ffe58593          	addi	a1,a1,-2
    64d0:	01c70733          	add	a4,a4,t3
    64d4:	01079793          	slli	a5,a5,0x10
    64d8:	00010eb7          	lui	t4,0x10
    64dc:	00b7e7b3          	or	a5,a5,a1
    64e0:	fffe8693          	addi	a3,t4,-1 # ffff <game+0x7ec7>
    64e4:	00d7f5b3          	and	a1,a5,a3
    64e8:	0107d313          	srli	t1,a5,0x10
    64ec:	00d676b3          	and	a3,a2,a3
    64f0:	01065613          	srli	a2,a2,0x10
    64f4:	02d58e33          	mul	t3,a1,a3
    64f8:	41170733          	sub	a4,a4,a7
    64fc:	02d306b3          	mul	a3,t1,a3
    6500:	010e5893          	srli	a7,t3,0x10
    6504:	02c585b3          	mul	a1,a1,a2
    6508:	00d585b3          	add	a1,a1,a3
    650c:	00b885b3          	add	a1,a7,a1
    6510:	02c30333          	mul	t1,t1,a2
    6514:	00d5f463          	bgeu	a1,a3,651c <__udivdi3+0x40c>
    6518:	01d30333          	add	t1,t1,t4
    651c:	0105d693          	srli	a3,a1,0x10
    6520:	006686b3          	add	a3,a3,t1
    6524:	02d76a63          	bltu	a4,a3,6558 <__udivdi3+0x448>
    6528:	00d70863          	beq	a4,a3,6538 <__udivdi3+0x428>
    652c:	00078513          	mv	a0,a5
    6530:	00000593          	li	a1,0
    6534:	00008067          	ret
    6538:	000106b7          	lui	a3,0x10
    653c:	fff68693          	addi	a3,a3,-1 # ffff <game+0x7ec7>
    6540:	00d5f733          	and	a4,a1,a3
    6544:	01071713          	slli	a4,a4,0x10
    6548:	00de7e33          	and	t3,t3,a3
    654c:	01051533          	sll	a0,a0,a6
    6550:	01c70733          	add	a4,a4,t3
    6554:	fce57ce3          	bgeu	a0,a4,652c <__udivdi3+0x41c>
    6558:	fff78513          	addi	a0,a5,-1
    655c:	00000593          	li	a1,0
    6560:	00008067          	ret
    6564:	010007b7          	lui	a5,0x1000
    6568:	04f67a63          	bgeu	a2,a5,65bc <__udivdi3+0x4ac>
    656c:	01065693          	srli	a3,a2,0x10
    6570:	01000713          	li	a4,16
    6574:	d0dff06f          	j	6280 <__udivdi3+0x170>
    6578:	00000593          	li	a1,0
    657c:	00100513          	li	a0,1
    6580:	00008067          	ret
    6584:	00070513          	mv	a0,a4
    6588:	e71ff06f          	j	63f8 <__udivdi3+0x2e8>
    658c:	00068593          	mv	a1,a3
    6590:	f45ff06f          	j	64d4 <__udivdi3+0x3c4>
    6594:	00050e13          	mv	t3,a0
    6598:	e25ff06f          	j	63bc <__udivdi3+0x2ac>
    659c:	00088793          	mv	a5,a7
    65a0:	ef9ff06f          	j	6498 <__udivdi3+0x388>
    65a4:	ffe50513          	addi	a0,a0,-2
    65a8:	010787b3          	add	a5,a5,a6
    65ac:	d39ff06f          	j	62e4 <__udivdi3+0x1d4>
    65b0:	ffe50513          	addi	a0,a0,-2
    65b4:	010787b3          	add	a5,a5,a6
    65b8:	bfdff06f          	j	61b4 <__udivdi3+0xa4>
    65bc:	01865693          	srli	a3,a2,0x18
    65c0:	01800713          	li	a4,24
    65c4:	cbdff06f          	j	6280 <__udivdi3+0x170>

000065c8 <__umoddi3>:
    65c8:	00060813          	mv	a6,a2
    65cc:	00050893          	mv	a7,a0
    65d0:	00058313          	mv	t1,a1
    65d4:	00058713          	mv	a4,a1
    65d8:	0c069a63          	bnez	a3,66ac <__umoddi3+0xe4>
    65dc:	12c5fe63          	bgeu	a1,a2,6718 <__umoddi3+0x150>
    65e0:	000107b7          	lui	a5,0x10
    65e4:	1ef66063          	bltu	a2,a5,67c4 <__umoddi3+0x1fc>
    65e8:	010007b7          	lui	a5,0x1000
    65ec:	00f637b3          	sltu	a5,a2,a5
    65f0:	40f007b3          	neg	a5,a5
    65f4:	ff87f793          	andi	a5,a5,-8
    65f8:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe4e98>
    65fc:	00f65333          	srl	t1,a2,a5
    6600:	00001697          	auipc	a3,0x1
    6604:	80068693          	addi	a3,a3,-2048 # 6e00 <__clz_tab>
    6608:	006686b3          	add	a3,a3,t1
    660c:	0006c683          	lbu	a3,0(a3)
    6610:	02000313          	li	t1,32
    6614:	00f687b3          	add	a5,a3,a5
    6618:	40f306b3          	sub	a3,t1,a5
    661c:	00f30c63          	beq	t1,a5,6634 <__umoddi3+0x6c>
    6620:	00d59733          	sll	a4,a1,a3
    6624:	00f557b3          	srl	a5,a0,a5
    6628:	00d61833          	sll	a6,a2,a3
    662c:	00e7e733          	or	a4,a5,a4
    6630:	00d518b3          	sll	a7,a0,a3
    6634:	01085593          	srli	a1,a6,0x10
    6638:	02b75633          	divu	a2,a4,a1
    663c:	01081313          	slli	t1,a6,0x10
    6640:	01035313          	srli	t1,t1,0x10
    6644:	0108d793          	srli	a5,a7,0x10
    6648:	02b77733          	remu	a4,a4,a1
    664c:	02660633          	mul	a2,a2,t1
    6650:	01071713          	slli	a4,a4,0x10
    6654:	00e7e7b3          	or	a5,a5,a4
    6658:	00c7f863          	bgeu	a5,a2,6668 <__umoddi3+0xa0>
    665c:	00f807b3          	add	a5,a6,a5
    6660:	0107e463          	bltu	a5,a6,6668 <__umoddi3+0xa0>
    6664:	3cc7e463          	bltu	a5,a2,6a2c <__umoddi3+0x464>
    6668:	40c787b3          	sub	a5,a5,a2
    666c:	02b7d733          	divu	a4,a5,a1
    6670:	01089513          	slli	a0,a7,0x10
    6674:	01055513          	srli	a0,a0,0x10
    6678:	02b7f7b3          	remu	a5,a5,a1
    667c:	02670733          	mul	a4,a4,t1
    6680:	01079793          	slli	a5,a5,0x10
    6684:	00f56533          	or	a0,a0,a5
    6688:	00e57a63          	bgeu	a0,a4,669c <__umoddi3+0xd4>
    668c:	00a80533          	add	a0,a6,a0
    6690:	01056663          	bltu	a0,a6,669c <__umoddi3+0xd4>
    6694:	00e57463          	bgeu	a0,a4,669c <__umoddi3+0xd4>
    6698:	01050533          	add	a0,a0,a6
    669c:	40e50533          	sub	a0,a0,a4
    66a0:	00d55533          	srl	a0,a0,a3
    66a4:	00000593          	li	a1,0
    66a8:	00008067          	ret
    66ac:	00d5f463          	bgeu	a1,a3,66b4 <__umoddi3+0xec>
    66b0:	00008067          	ret
    66b4:	000107b7          	lui	a5,0x10
    66b8:	1cf6e863          	bltu	a3,a5,6888 <__umoddi3+0x2c0>
    66bc:	010007b7          	lui	a5,0x1000
    66c0:	00f6b7b3          	sltu	a5,a3,a5
    66c4:	40f007b3          	neg	a5,a5
    66c8:	ff87f793          	andi	a5,a5,-8
    66cc:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe4e98>
    66d0:	00f6d833          	srl	a6,a3,a5
    66d4:	00000717          	auipc	a4,0x0
    66d8:	72c70713          	addi	a4,a4,1836 # 6e00 <__clz_tab>
    66dc:	01070733          	add	a4,a4,a6
    66e0:	00074703          	lbu	a4,0(a4)
    66e4:	02000e13          	li	t3,32
    66e8:	00f70733          	add	a4,a4,a5
    66ec:	40ee0833          	sub	a6,t3,a4
    66f0:	1cee1463          	bne	t3,a4,68b8 <__umoddi3+0x2f0>
    66f4:	00b6e463          	bltu	a3,a1,66fc <__umoddi3+0x134>
    66f8:	00c56a63          	bltu	a0,a2,670c <__umoddi3+0x144>
    66fc:	40c508b3          	sub	a7,a0,a2
    6700:	40d586b3          	sub	a3,a1,a3
    6704:	01153333          	sltu	t1,a0,a7
    6708:	40668333          	sub	t1,a3,t1
    670c:	00088513          	mv	a0,a7
    6710:	00030593          	mv	a1,t1
    6714:	00008067          	ret
    6718:	0a060e63          	beqz	a2,67d4 <__umoddi3+0x20c>
    671c:	000107b7          	lui	a5,0x10
    6720:	2ef67463          	bgeu	a2,a5,6a08 <__umoddi3+0x440>
    6724:	10063713          	sltiu	a4,a2,256
    6728:	00174713          	xori	a4,a4,1
    672c:	00371713          	slli	a4,a4,0x3
    6730:	00e656b3          	srl	a3,a2,a4
    6734:	00000797          	auipc	a5,0x0
    6738:	6cc78793          	addi	a5,a5,1740 # 6e00 <__clz_tab>
    673c:	00d787b3          	add	a5,a5,a3
    6740:	0007c783          	lbu	a5,0(a5)
    6744:	02000313          	li	t1,32
    6748:	00e787b3          	add	a5,a5,a4
    674c:	40f306b3          	sub	a3,t1,a5
    6750:	0af31663          	bne	t1,a5,67fc <__umoddi3+0x234>
    6754:	40c58733          	sub	a4,a1,a2
    6758:	01065313          	srli	t1,a2,0x10
    675c:	01061613          	slli	a2,a2,0x10
    6760:	01065613          	srli	a2,a2,0x10
    6764:	026755b3          	divu	a1,a4,t1
    6768:	0108d793          	srli	a5,a7,0x10
    676c:	02677733          	remu	a4,a4,t1
    6770:	02c585b3          	mul	a1,a1,a2
    6774:	01071713          	slli	a4,a4,0x10
    6778:	00e7e7b3          	or	a5,a5,a4
    677c:	00b7fa63          	bgeu	a5,a1,6790 <__umoddi3+0x1c8>
    6780:	00f807b3          	add	a5,a6,a5
    6784:	0107e663          	bltu	a5,a6,6790 <__umoddi3+0x1c8>
    6788:	00b7f463          	bgeu	a5,a1,6790 <__umoddi3+0x1c8>
    678c:	010787b3          	add	a5,a5,a6
    6790:	40b787b3          	sub	a5,a5,a1
    6794:	0267d733          	divu	a4,a5,t1
    6798:	01089893          	slli	a7,a7,0x10
    679c:	0108d893          	srli	a7,a7,0x10
    67a0:	0267f7b3          	remu	a5,a5,t1
    67a4:	02c70733          	mul	a4,a4,a2
    67a8:	01079513          	slli	a0,a5,0x10
    67ac:	00a8e533          	or	a0,a7,a0
    67b0:	ece56ee3          	bltu	a0,a4,668c <__umoddi3+0xc4>
    67b4:	40e50533          	sub	a0,a0,a4
    67b8:	00d55533          	srl	a0,a0,a3
    67bc:	00000593          	li	a1,0
    67c0:	00008067          	ret
    67c4:	10063793          	sltiu	a5,a2,256
    67c8:	0017c793          	xori	a5,a5,1
    67cc:	00379793          	slli	a5,a5,0x3
    67d0:	e2dff06f          	j	65fc <__umoddi3+0x34>
    67d4:	00000693          	li	a3,0
    67d8:	00000797          	auipc	a5,0x0
    67dc:	62878793          	addi	a5,a5,1576 # 6e00 <__clz_tab>
    67e0:	00d787b3          	add	a5,a5,a3
    67e4:	0007c783          	lbu	a5,0(a5)
    67e8:	00000713          	li	a4,0
    67ec:	02000313          	li	t1,32
    67f0:	00e787b3          	add	a5,a5,a4
    67f4:	40f306b3          	sub	a3,t1,a5
    67f8:	f4f30ee3          	beq	t1,a5,6754 <__umoddi3+0x18c>
    67fc:	00d61833          	sll	a6,a2,a3
    6800:	00f5de33          	srl	t3,a1,a5
    6804:	01085313          	srli	t1,a6,0x10
    6808:	026e5eb3          	divu	t4,t3,t1
    680c:	01081613          	slli	a2,a6,0x10
    6810:	00d595b3          	sll	a1,a1,a3
    6814:	00f55733          	srl	a4,a0,a5
    6818:	01065613          	srli	a2,a2,0x10
    681c:	00b76733          	or	a4,a4,a1
    6820:	01075793          	srli	a5,a4,0x10
    6824:	00d518b3          	sll	a7,a0,a3
    6828:	026e7e33          	remu	t3,t3,t1
    682c:	02ce85b3          	mul	a1,t4,a2
    6830:	010e1e13          	slli	t3,t3,0x10
    6834:	01c7e7b3          	or	a5,a5,t3
    6838:	00b7fa63          	bgeu	a5,a1,684c <__umoddi3+0x284>
    683c:	00f807b3          	add	a5,a6,a5
    6840:	0107e663          	bltu	a5,a6,684c <__umoddi3+0x284>
    6844:	00b7f463          	bgeu	a5,a1,684c <__umoddi3+0x284>
    6848:	010787b3          	add	a5,a5,a6
    684c:	40b787b3          	sub	a5,a5,a1
    6850:	0267d5b3          	divu	a1,a5,t1
    6854:	01071713          	slli	a4,a4,0x10
    6858:	01075713          	srli	a4,a4,0x10
    685c:	0267f7b3          	remu	a5,a5,t1
    6860:	02c585b3          	mul	a1,a1,a2
    6864:	01079793          	slli	a5,a5,0x10
    6868:	00f76733          	or	a4,a4,a5
    686c:	00b77a63          	bgeu	a4,a1,6880 <__umoddi3+0x2b8>
    6870:	00e80733          	add	a4,a6,a4
    6874:	01076663          	bltu	a4,a6,6880 <__umoddi3+0x2b8>
    6878:	00b77463          	bgeu	a4,a1,6880 <__umoddi3+0x2b8>
    687c:	01070733          	add	a4,a4,a6
    6880:	40b70733          	sub	a4,a4,a1
    6884:	ee1ff06f          	j	6764 <__umoddi3+0x19c>
    6888:	1006b793          	sltiu	a5,a3,256
    688c:	0017c793          	xori	a5,a5,1
    6890:	00379793          	slli	a5,a5,0x3
    6894:	00f6d833          	srl	a6,a3,a5
    6898:	00000717          	auipc	a4,0x0
    689c:	56870713          	addi	a4,a4,1384 # 6e00 <__clz_tab>
    68a0:	01070733          	add	a4,a4,a6
    68a4:	00074703          	lbu	a4,0(a4)
    68a8:	02000e13          	li	t3,32
    68ac:	00f70733          	add	a4,a4,a5
    68b0:	40ee0833          	sub	a6,t3,a4
    68b4:	e4ee00e3          	beq	t3,a4,66f4 <__umoddi3+0x12c>
    68b8:	010696b3          	sll	a3,a3,a6
    68bc:	00e658b3          	srl	a7,a2,a4
    68c0:	00d8e8b3          	or	a7,a7,a3
    68c4:	00e5de33          	srl	t3,a1,a4
    68c8:	0108df13          	srli	t5,a7,0x10
    68cc:	03ee57b3          	divu	a5,t3,t5
    68d0:	01089e93          	slli	t4,a7,0x10
    68d4:	010ede93          	srli	t4,t4,0x10
    68d8:	00e556b3          	srl	a3,a0,a4
    68dc:	01051333          	sll	t1,a0,a6
    68e0:	010595b3          	sll	a1,a1,a6
    68e4:	00b6e5b3          	or	a1,a3,a1
    68e8:	0105d693          	srli	a3,a1,0x10
    68ec:	01061633          	sll	a2,a2,a6
    68f0:	03ee7e33          	remu	t3,t3,t5
    68f4:	02fe8533          	mul	a0,t4,a5
    68f8:	010e1e13          	slli	t3,t3,0x10
    68fc:	01c6e6b3          	or	a3,a3,t3
    6900:	00a6fe63          	bgeu	a3,a0,691c <__umoddi3+0x354>
    6904:	00d886b3          	add	a3,a7,a3
    6908:	fff78e13          	addi	t3,a5,-1
    690c:	1116ec63          	bltu	a3,a7,6a24 <__umoddi3+0x45c>
    6910:	10a6fa63          	bgeu	a3,a0,6a24 <__umoddi3+0x45c>
    6914:	ffe78793          	addi	a5,a5,-2
    6918:	011686b3          	add	a3,a3,a7
    691c:	40a686b3          	sub	a3,a3,a0
    6920:	03e6d533          	divu	a0,a3,t5
    6924:	01059593          	slli	a1,a1,0x10
    6928:	0105d593          	srli	a1,a1,0x10
    692c:	03e6f6b3          	remu	a3,a3,t5
    6930:	02ae8eb3          	mul	t4,t4,a0
    6934:	01069693          	slli	a3,a3,0x10
    6938:	00d5e5b3          	or	a1,a1,a3
    693c:	01d5fe63          	bgeu	a1,t4,6958 <__umoddi3+0x390>
    6940:	00b885b3          	add	a1,a7,a1
    6944:	fff50693          	addi	a3,a0,-1
    6948:	0d15ea63          	bltu	a1,a7,6a1c <__umoddi3+0x454>
    694c:	0dd5f863          	bgeu	a1,t4,6a1c <__umoddi3+0x454>
    6950:	ffe50513          	addi	a0,a0,-2
    6954:	011585b3          	add	a1,a1,a7
    6958:	01079693          	slli	a3,a5,0x10
    695c:	000102b7          	lui	t0,0x10
    6960:	00a6e6b3          	or	a3,a3,a0
    6964:	fff28513          	addi	a0,t0,-1 # ffff <game+0x7ec7>
    6968:	00a6fe33          	and	t3,a3,a0
    696c:	01065f93          	srli	t6,a2,0x10
    6970:	0106d693          	srli	a3,a3,0x10
    6974:	00a67533          	and	a0,a2,a0
    6978:	02ae0f33          	mul	t5,t3,a0
    697c:	41d585b3          	sub	a1,a1,t4
    6980:	02a68533          	mul	a0,a3,a0
    6984:	010f5793          	srli	a5,t5,0x10
    6988:	03fe0e33          	mul	t3,t3,t6
    698c:	00ae0e33          	add	t3,t3,a0
    6990:	01c787b3          	add	a5,a5,t3
    6994:	03f686b3          	mul	a3,a3,t6
    6998:	00a7f463          	bgeu	a5,a0,69a0 <__umoddi3+0x3d8>
    699c:	005686b3          	add	a3,a3,t0
    69a0:	00010eb7          	lui	t4,0x10
    69a4:	fffe8e93          	addi	t4,t4,-1 # ffff <game+0x7ec7>
    69a8:	01d7f533          	and	a0,a5,t4
    69ac:	0107de13          	srli	t3,a5,0x10
    69b0:	01051513          	slli	a0,a0,0x10
    69b4:	01df7f33          	and	t5,t5,t4
    69b8:	00de07b3          	add	a5,t3,a3
    69bc:	01e50533          	add	a0,a0,t5
    69c0:	02f5e863          	bltu	a1,a5,69f0 <__umoddi3+0x428>
    69c4:	02f58463          	beq	a1,a5,69ec <__umoddi3+0x424>
    69c8:	40a30533          	sub	a0,t1,a0
    69cc:	00a33333          	sltu	t1,t1,a0
    69d0:	40f585b3          	sub	a1,a1,a5
    69d4:	406585b3          	sub	a1,a1,t1
    69d8:	00e59733          	sll	a4,a1,a4
    69dc:	01055533          	srl	a0,a0,a6
    69e0:	00a76533          	or	a0,a4,a0
    69e4:	0105d5b3          	srl	a1,a1,a6
    69e8:	00008067          	ret
    69ec:	fca37ee3          	bgeu	t1,a0,69c8 <__umoddi3+0x400>
    69f0:	40c50633          	sub	a2,a0,a2
    69f4:	00c53533          	sltu	a0,a0,a2
    69f8:	011508b3          	add	a7,a0,a7
    69fc:	411787b3          	sub	a5,a5,a7
    6a00:	00060513          	mv	a0,a2
    6a04:	fc5ff06f          	j	69c8 <__umoddi3+0x400>
    6a08:	010007b7          	lui	a5,0x1000
    6a0c:	02f67463          	bgeu	a2,a5,6a34 <__umoddi3+0x46c>
    6a10:	01065693          	srli	a3,a2,0x10
    6a14:	01000713          	li	a4,16
    6a18:	d1dff06f          	j	6734 <__umoddi3+0x16c>
    6a1c:	00068513          	mv	a0,a3
    6a20:	f39ff06f          	j	6958 <__umoddi3+0x390>
    6a24:	000e0793          	mv	a5,t3
    6a28:	ef5ff06f          	j	691c <__umoddi3+0x354>
    6a2c:	010787b3          	add	a5,a5,a6
    6a30:	c39ff06f          	j	6668 <__umoddi3+0xa0>
    6a34:	01865693          	srli	a3,a2,0x18
    6a38:	01800713          	li	a4,24
    6a3c:	cf9ff06f          	j	6734 <__umoddi3+0x16c>
