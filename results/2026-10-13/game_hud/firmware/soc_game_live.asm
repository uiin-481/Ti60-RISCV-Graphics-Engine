
C:\Users\jinch\OneDrive\Competition\FPGA\Engine\build\platform_software\soc_game_live\soc_game_live.elf:     file format elf32-littleriscv


Disassembly of section .init:

00001000 <_start>:
    1000:	00006197          	auipc	gp,0x6
    1004:	54818193          	addi	gp,gp,1352 # 7548 <__global_pointer$>

00001008 <init>:
    1008:	0001a117          	auipc	sp,0x1a
    100c:	fc810113          	addi	sp,sp,-56 # 1afd0 <__freertos_irq_stack_top>
    1010:	00006517          	auipc	a0,0x6
    1014:	8b850513          	addi	a0,a0,-1864 # 68c8 <sine>
    1018:	00006597          	auipc	a1,0x6
    101c:	8b058593          	addi	a1,a1,-1872 # 68c8 <sine>
    1020:	82418613          	addi	a2,gp,-2012 # 6d6c <__bss_start>
    1024:	00c5fc63          	bgeu	a1,a2,103c <init+0x34>
    1028:	00052283          	lw	t0,0(a0)
    102c:	0055a023          	sw	t0,0(a1)
    1030:	00450513          	addi	a0,a0,4
    1034:	00458593          	addi	a1,a1,4
    1038:	fec5e8e3          	bltu	a1,a2,1028 <init+0x20>
    103c:	82418513          	addi	a0,gp,-2012 # 6d6c <__bss_start>
    1040:	00019597          	auipc	a1,0x19
    1044:	f8858593          	addi	a1,a1,-120 # 19fc8 <_end>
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
    106c:	0f10306f          	j	495c <game_run>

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
    1224:	345f0f13          	addi	t5,t5,837 # 32474345 <__freertos_irq_stack_top+0x32459375>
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
    13e4:	03178793          	addi	a5,a5,49 # 44535031 <__freertos_irq_stack_top+0x4451a061>
    13e8:	0cf51a63          	bne	a0,a5,14bc <display_configure+0xe4>
    13ec:	00482883          	lw	a7,4(a6) # 8004 <game+0x84>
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
    1518:	0287a703          	lw	a4,40(a5) # 30028 <__freertos_irq_stack_top+0x15058>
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
    1730:	ffe88313          	addi	t1,a7,-2 # fffe <game+0x807e>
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
    1790:	0dc72683          	lw	a3,220(a4) # 500dc <__freertos_irq_stack_top+0x3510c>
    1794:	02000793          	li	a5,32
    1798:	ffd00513          	li	a0,-3
    179c:	04f69a63          	bne	a3,a5,17f0 <validate+0x104>
    17a0:	00462783          	lw	a5,4(a2)
    17a4:	fff00513          	li	a0,-1
    17a8:	04079463          	bnez	a5,17f0 <validate+0x104>
    17ac:	00072683          	lw	a3,0(a4)
    17b0:	324747b7          	lui	a5,0x32474
    17b4:	34578793          	addi	a5,a5,837 # 32474345 <__freertos_irq_stack_top+0x32459375>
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
    1840:	00578793          	addi	a5,a5,5 # 50005 <__freertos_irq_stack_top+0x35035>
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
    1b14:	fff30313          	addi	t1,t1,-1 # fffffff <__freertos_irq_stack_top+0xffe502f>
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
    1bac:	ffe78793          	addi	a5,a5,-2 # fffe <game+0x807e>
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
    1d54:	001f0f13          	addi	t5,t5,1 # 50001 <__freertos_irq_stack_top+0x35031>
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
    1e60:	15478793          	addi	a5,a5,340 # 504c4154 <__freertos_irq_stack_top+0x504a9184>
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
    1ee8:	0007a703          	lw	a4,0(a5) # 10000 <game+0x8080>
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
    1f3c:	ffe80813          	addi	a6,a6,-2 # fffe <game+0x807e>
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
    2018:	781030ef          	jal	ra,5f98 <__udivdi3>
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
    2168:	8c870713          	addi	a4,a4,-1848 # 68c8 <sine>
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
    219c:	03475783          	lhu	a5,52(a4) # 12034 <game+0xa0b4>
    21a0:	00008837          	lui	a6,0x8
    21a4:	0006d603          	lhu	a2,0(a3)
    21a8:	fff78793          	addi	a5,a5,-1 # ffff <game+0x807f>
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
    21f4:	80070713          	addi	a4,a4,-2048 # 8800 <game+0x880>
    21f8:	00e787b3          	add	a5,a5,a4
    21fc:	00179793          	slli	a5,a5,0x1
    2200:	00f50533          	add	a0,a0,a5
    2204:	00c51023          	sh	a2,0(a0)
    2208:	00008067          	ret

0000220c <game_init>:
    220c:	000127b7          	lui	a5,0x12
    2210:	00000713          	li	a4,0
    2214:	04478693          	addi	a3,a5,68 # 12044 <game+0xa0c4>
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
    224c:	02e79b23          	sh	a4,54(a5) # 12036 <game+0xa0b6>
    2250:	000117b7          	lui	a5,0x11
    2254:	00f507b3          	add	a5,a0,a5
    2258:	7ff00713          	li	a4,2047
    225c:	fff00693          	li	a3,-1
    2260:	00e79023          	sh	a4,0(a5) # 11000 <game+0x9080>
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
    22fc:	036ed303          	lhu	t1,54(t4) # 12036 <game+0xa0b6>
    2300:	02031063          	bnez	t1,2320 <game_spawn+0x84>
    2304:	020ea783          	lw	a5,32(t4)
    2308:	00178793          	addi	a5,a5,1 # 24001 <__freertos_irq_stack_top+0x9031>
    230c:	02fea023          	sw	a5,32(t4)
    2310:	fff00513          	li	a0,-1
    2314:	00c12403          	lw	s0,12(sp)
    2318:	01010113          	addi	sp,sp,16
    231c:	00008067          	ret
    2320:	fff30313          	addi	t1,t1,-1 # 3fff <game_export+0x4d3>
    2324:	01031313          	slli	t1,t1,0x10
    2328:	00009e37          	lui	t3,0x9
    232c:	01035313          	srli	t1,t1,0x10
    2330:	800e0e13          	addi	t3,t3,-2048 # 8800 <game+0x880>
    2334:	026e9b23          	sh	t1,54(t4)
    2338:	01c30333          	add	t1,t1,t3
    233c:	00131313          	slli	t1,t1,0x1
    2340:	00650333          	add	t1,a0,t1
    2344:	00035f03          	lhu	t5,0(t1)
    2348:	00200437          	lui	s0,0x200
    234c:	fff40413          	addi	s0,s0,-1 # 1fffff <__freertos_irq_stack_top+0x1e502f>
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
    27d0:	008a2783          	lw	a5,8(s4) # 12008 <game+0xa088>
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
    2884:	0427c703          	lbu	a4,66(a5) # 12042 <game+0xa0c2>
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
    2924:	02e62623          	sw	a4,44(a2) # 1202c <game+0xa0ac>
    2928:	00012737          	lui	a4,0x12
    292c:	00e40733          	add	a4,s0,a4
    2930:	00d787b3          	add	a5,a5,a3
    2934:	0002c6b7          	lui	a3,0x2c
    2938:	00f6d463          	bge	a3,a5,2940 <game_step_events+0x1d4>
    293c:	0002c7b7          	lui	a5,0x2c
    2940:	000016b7          	lui	a3,0x1
    2944:	00d7d463          	bge	a5,a3,294c <game_step_events+0x1e0>
    2948:	000017b7          	lui	a5,0x1
    294c:	02f72823          	sw	a5,48(a4) # 12030 <game+0xa0b0>
    2950:	000127b7          	lui	a5,0x12
    2954:	00f407b3          	add	a5,s0,a5
    2958:	0387d703          	lhu	a4,56(a5) # 12038 <game+0xa0b8>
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
    2988:	03e7d703          	lhu	a4,62(a5) # 1203e <game+0xa0be>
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
    29b8:	03a7d703          	lhu	a4,58(a5) # 1203a <game+0xa0ba>
    29bc:	00070663          	beqz	a4,29c8 <game_step_events+0x25c>
    29c0:	fff70713          	addi	a4,a4,-1
    29c4:	02e79d23          	sh	a4,58(a5)
    29c8:	020afa93          	andi	s5,s5,32
    29cc:	040a8663          	beqz	s5,2a18 <game_step_events+0x2ac>
    29d0:	00012a37          	lui	s4,0x12
    29d4:	01440a33          	add	s4,s0,s4
    29d8:	03aa5783          	lhu	a5,58(s4) # 1203a <game+0xa0ba>
    29dc:	02079e63          	bnez	a5,2a18 <game_step_events+0x2ac>
    29e0:	030a2583          	lw	a1,48(s4)
    29e4:	fffff637          	lui	a2,0xfffff
    29e8:	00012023          	sw	zero,0(sp)
    29ec:	40060713          	addi	a4,a2,1024 # fffff400 <__freertos_irq_stack_top+0xfffe4430>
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
    2a5c:	00c7a703          	lw	a4,12(a5) # 1200c <game+0xa08c>
    2a60:	00170713          	addi	a4,a4,1
    2a64:	00e7a623          	sw	a4,12(a5)
    2a68:	d99ff06f          	j	2800 <game_step_events+0x94>
    2a6c:	00012a37          	lui	s4,0x12
    2a70:	01440a33          	add	s4,s0,s4
    2a74:	041a4783          	lbu	a5,65(s4) # 12041 <game+0xa0c1>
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
    2b50:	0047aa03          	lw	s4,4(a5) # 12004 <game+0xa084>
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
    2c18:	0007d303          	lhu	t1,0(a5) # 8000 <game+0x80>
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
    2d3c:	fff78793          	addi	a5,a5,-1 # ffff <game+0x807f>
    2d40:	00f31a23          	sh	a5,20(t1)
    2d44:	fbdff06f          	j	2d00 <game_step_events+0x594>
    2d48:	017407b3          	add	a5,s0,s7
    2d4c:	01d7c703          	lbu	a4,29(a5)
    2d50:	fc0716e3          	bnez	a4,2d1c <game_step_events+0x5b0>
    2d54:	00100713          	li	a4,1
    2d58:	00e78ea3          	sb	a4,29(a5)
    2d5c:	000127b7          	lui	a5,0x12
    2d60:	00f407b3          	add	a5,s0,a5
    2d64:	0187a703          	lw	a4,24(a5) # 12018 <game+0xa098>
    2d68:	00170713          	addi	a4,a4,1 # 5c001 <__freertos_irq_stack_top+0x41031>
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
    2da8:	fff78793          	addi	a5,a5,-1 # 2efff <__freertos_irq_stack_top+0x1402f>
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
    2e58:	fff78793          	addi	a5,a5,-1 # 3cfff <__freertos_irq_stack_top+0x2202f>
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
    2f4c:	04c030ef          	jal	ra,5f98 <__udivdi3>
    2f50:	00c12603          	lw	a2,12(sp)
    2f54:	00050913          	mv	s2,a0
    2f58:	00000693          	li	a3,0
    2f5c:	00098513          	mv	a0,s3
    2f60:	00048593          	mv	a1,s1
    2f64:	4ec030ef          	jal	ra,6450 <__umoddi3>
    2f68:	00a42823          	sw	a0,16(s0)
    2f6c:	00b42a23          	sw	a1,20(s0)
    2f70:	00100793          	li	a5,1
    2f74:	f727f8e3          	bgeu	a5,s2,2ee4 <game_timer_due+0x3c>
    2f78:	00842783          	lw	a5,8(s0)
    2f7c:	fff78793          	addi	a5,a5,-1 # fffeffff <__freertos_irq_stack_top+0xfffd502f>
    2f80:	012787b3          	add	a5,a5,s2
    2f84:	00f42423          	sw	a5,8(s0)
    2f88:	f5dff06f          	j	2ee4 <game_timer_due+0x3c>

00002f8c <game_hud_assets>:
    2f8c:	fc010113          	addi	sp,sp,-64
    2f90:	02812e23          	sw	s0,60(sp)
    2f94:	02912c23          	sw	s1,56(sp)
    2f98:	03212a23          	sw	s2,52(sp)
    2f9c:	03312823          	sw	s3,48(sp)
    2fa0:	03412623          	sw	s4,44(sp)
    2fa4:	03512423          	sw	s5,40(sp)
    2fa8:	03612223          	sw	s6,36(sp)
    2fac:	03712023          	sw	s7,32(sp)
    2fb0:	01812e23          	sw	s8,28(sp)
    2fb4:	01912c23          	sw	s9,24(sp)
    2fb8:	01a12a23          	sw	s10,20(sp)
    2fbc:	01b12823          	sw	s11,16(sp)
    2fc0:	00d12423          	sw	a3,8(sp)
    2fc4:	20050663          	beqz	a0,31d0 <game_hud_assets+0x244>
    2fc8:	00050813          	mv	a6,a0
    2fcc:	ffe00513          	li	a0,-2
    2fd0:	20058263          	beqz	a1,31d4 <game_hud_assets+0x248>
    2fd4:	00100793          	li	a5,1
    2fd8:	00f70663          	beq	a4,a5,2fe4 <game_hud_assets+0x58>
    2fdc:	00400793          	li	a5,4
    2fe0:	1ef71a63          	bne	a4,a5,31d4 <game_hud_assets+0x248>
    2fe4:	07f67793          	andi	a5,a2,127
    2fe8:	ffe00513          	li	a0,-2
    2fec:	1e079463          	bnez	a5,31d4 <game_hud_assets+0x248>
    2ff0:	01000293          	li	t0,16
    2ff4:	02e2d2b3          	divu	t0,t0,a4
    2ff8:	40080693          	addi	a3,a6,1024 # ffffa400 <__freertos_irq_stack_top+0xfffdf430>
    2ffc:	00d12223          	sw	a3,4(sp)
    3000:	00007fb7          	lui	t6,0x7
    3004:	00010eb7          	lui	t4,0x10
    3008:	00175c13          	srli	s8,a4,0x1
    300c:	a5cf8f93          	addi	t6,t6,-1444 # 6a5c <labels.2>
    3010:	34080793          	addi	a5,a6,832
    3014:	00000313          	li	t1,0
    3018:	00c00913          	li	s2,12
    301c:	81fe8e93          	addi	t4,t4,-2017 # f81f <game+0x789f>
    3020:	01029693          	slli	a3,t0,0x10
    3024:	0106d693          	srli	a3,a3,0x10
    3028:	00d12023          	sw	a3,0(sp)
    302c:	000076b7          	lui	a3,0x7
    3030:	96468693          	addi	a3,a3,-1692 # 6964 <font.1>
    3034:	00d12623          	sw	a3,12(sp)
    3038:	000fab83          	lw	s7,0(t6)
    303c:	00000f13          	li	t5,0
    3040:	0080006f          	j	3048 <game_hud_assets+0xbc>
    3044:	001f0f13          	addi	t5,t5,1
    3048:	01eb86b3          	add	a3,s7,t5
    304c:	0006c683          	lbu	a3,0(a3)
    3050:	fe069ae3          	bnez	a3,3044 <game_hud_assets+0xb8>
    3054:	032f03b3          	mul	t2,t5,s2
    3058:	00812803          	lw	a6,8(sp)
    305c:	02e3d3b3          	divu	t2,t2,a4
    3060:	00139e13          	slli	t3,t2,0x1
    3064:	00fe0e13          	addi	t3,t3,15
    3068:	ff0e7e13          	andi	t3,t3,-16
    306c:	03c286b3          	mul	a3,t0,t3
    3070:	07f68693          	addi	a3,a3,127
    3074:	f806f693          	andi	a3,a3,-128
    3078:	00d30533          	add	a0,t1,a3
    307c:	18a86863          	bltu	a6,a0,320c <game_hud_assets+0x280>
    3080:	00660833          	add	a6,a2,t1
    3084:	00d80433          	add	s0,a6,a3
    3088:	00c834b3          	sltu	s1,a6,a2
    308c:	010438b3          	sltu	a7,s0,a6
    3090:	009888b3          	add	a7,a7,s1
    3094:	16089c63          	bnez	a7,320c <game_hud_assets+0x280>
    3098:	100008b7          	lui	a7,0x10000
    309c:	1688e863          	bltu	a7,s0,320c <game_hud_assets+0x280>
    30a0:	0107a023          	sw	a6,0(a5)
    30a4:	00012803          	lw	a6,0(sp)
    30a8:	fff00893          	li	a7,-1
    30ac:	01c7a223          	sw	t3,4(a5)
    30b0:	01079523          	sh	a6,10(a5)
    30b4:	81f00813          	li	a6,-2017
    30b8:	01079623          	sh	a6,12(a5)
    30bc:	00100813          	li	a6,1
    30c0:	01078723          	sb	a6,14(a5)
    30c4:	0107a823          	sw	a6,16(a5)
    30c8:	00779423          	sh	t2,8(a5)
    30cc:	011787a3          	sb	a7,15(a5)
    30d0:	0007aa23          	sw	zero,20(a5)
    30d4:	0007ac23          	sw	zero,24(a5)
    30d8:	0007ae23          	sw	zero,28(a5)
    30dc:	00658333          	add	t1,a1,t1
    30e0:	00000813          	li	a6,0
    30e4:	02d81463          	bne	a6,a3,310c <game_hud_assets+0x180>
    30e8:	00000a13          	li	s4,0
    30ec:	000c0a93          	mv	s5,s8
    30f0:	00000b13          	li	s6,0
    30f4:	0c5b0263          	beq	s6,t0,31b8 <game_hud_assets+0x22c>
    30f8:	001adc93          	srli	s9,s5,0x1
    30fc:	014304b3          	add	s1,t1,s4
    3100:	000c0413          	mv	s0,s8
    3104:	00000993          	li	s3,0
    3108:	09c0006f          	j	31a4 <game_hud_assets+0x218>
    310c:	010308b3          	add	a7,t1,a6
    3110:	00088023          	sb	zero,0(a7) # 10000000 <__freertos_irq_stack_top+0xffe5030>
    3114:	00180813          	addi	a6,a6,1
    3118:	fcdff06f          	j	30e4 <game_hud_assets+0x158>
    311c:	03245833          	divu	a6,s0,s2
    3120:	000e8693          	mv	a3,t4
    3124:	07e87463          	bgeu	a6,t5,318c <game_hud_assets+0x200>
    3128:	032478b3          	remu	a7,s0,s2
    312c:	00900d93          	li	s11,9
    3130:	051dee63          	bltu	s11,a7,318c <game_hud_assets+0x200>
    3134:	010b8833          	add	a6,s7,a6
    3138:	00084803          	lbu	a6,0(a6)
    313c:	01900d13          	li	s10,25
    3140:	fbf80813          	addi	a6,a6,-65
    3144:	0ff87d93          	zext.b	s11,a6
    3148:	05bd6263          	bltu	s10,s11,318c <game_hud_assets+0x200>
    314c:	00600d13          	li	s10,6
    3150:	039d6e63          	bltu	s10,s9,318c <game_hud_assets+0x200>
    3154:	01000693          	li	a3,16
    3158:	0018d893          	srli	a7,a7,0x1
    315c:	0116d8b3          	srl	a7,a3,a7
    3160:	00700693          	li	a3,7
    3164:	02d80833          	mul	a6,a6,a3
    3168:	00c12683          	lw	a3,12(sp)
    316c:	01068833          	add	a6,a3,a6
    3170:	01980833          	add	a6,a6,s9
    3174:	00084683          	lbu	a3,0(a6)
    3178:	00d8f8b3          	and	a7,a7,a3
    317c:	7ff00693          	li	a3,2047
    3180:	00089663          	bnez	a7,318c <game_hud_assets+0x200>
    3184:	000106b7          	lui	a3,0x10
    3188:	81f68693          	addi	a3,a3,-2017 # f81f <game+0x789f>
    318c:	00d48023          	sb	a3,0(s1)
    3190:	0086d693          	srli	a3,a3,0x8
    3194:	00d480a3          	sb	a3,1(s1)
    3198:	00198993          	addi	s3,s3,1
    319c:	00248493          	addi	s1,s1,2
    31a0:	00e40433          	add	s0,s0,a4
    31a4:	f6799ce3          	bne	s3,t2,311c <game_hud_assets+0x190>
    31a8:	001b0b13          	addi	s6,s6,1
    31ac:	00ea8ab3          	add	s5,s5,a4
    31b0:	01ca0a33          	add	s4,s4,t3
    31b4:	f41ff06f          	j	30f4 <game_hud_assets+0x168>
    31b8:	00412683          	lw	a3,4(sp)
    31bc:	02078793          	addi	a5,a5,32
    31c0:	004f8f93          	addi	t6,t6,4
    31c4:	00d78863          	beq	a5,a3,31d4 <game_hud_assets+0x248>
    31c8:	00050313          	mv	t1,a0
    31cc:	e6dff06f          	j	3038 <game_hud_assets+0xac>
    31d0:	ffe00513          	li	a0,-2
    31d4:	03c12403          	lw	s0,60(sp)
    31d8:	03812483          	lw	s1,56(sp)
    31dc:	03412903          	lw	s2,52(sp)
    31e0:	03012983          	lw	s3,48(sp)
    31e4:	02c12a03          	lw	s4,44(sp)
    31e8:	02812a83          	lw	s5,40(sp)
    31ec:	02412b03          	lw	s6,36(sp)
    31f0:	02012b83          	lw	s7,32(sp)
    31f4:	01c12c03          	lw	s8,28(sp)
    31f8:	01812c83          	lw	s9,24(sp)
    31fc:	01412d03          	lw	s10,20(sp)
    3200:	01012d83          	lw	s11,16(sp)
    3204:	04010113          	addi	sp,sp,64
    3208:	00008067          	ret
    320c:	ffc00513          	li	a0,-4
    3210:	fc5ff06f          	j	31d4 <game_hud_assets+0x248>

00003214 <game_hud_observe>:
    3214:	0005a703          	lw	a4,0(a1) # 1000 <_start>
    3218:	fe010113          	addi	sp,sp,-32
    321c:	00812c23          	sw	s0,24(sp)
    3220:	01412423          	sw	s4,8(sp)
    3224:	01512223          	sw	s5,4(sp)
    3228:	00112e23          	sw	ra,28(sp)
    322c:	00912a23          	sw	s1,20(sp)
    3230:	01212823          	sw	s2,16(sp)
    3234:	01312623          	sw	s3,12(sp)
    3238:	01612023          	sw	s6,0(sp)
    323c:	00e52423          	sw	a4,8(a0)
    3240:	0505a703          	lw	a4,80(a1)
    3244:	0e05aa03          	lw	s4,224(a1)
    3248:	0e45aa83          	lw	s5,228(a1)
    324c:	00e52823          	sw	a4,16(a0)
    3250:	0545a703          	lw	a4,84(a1)
    3254:	00050413          	mv	s0,a0
    3258:	00e52a23          	sw	a4,20(a0)
    325c:	01852703          	lw	a4,24(a0)
    3260:	02071e63          	bnez	a4,329c <game_hud_observe+0x88>
    3264:	00100793          	li	a5,1
    3268:	00f52c23          	sw	a5,24(a0)
    326c:	03452023          	sw	s4,32(a0)
    3270:	03552223          	sw	s5,36(a0)
    3274:	01c12083          	lw	ra,28(sp)
    3278:	01812403          	lw	s0,24(sp)
    327c:	01412483          	lw	s1,20(sp)
    3280:	01012903          	lw	s2,16(sp)
    3284:	00c12983          	lw	s3,12(sp)
    3288:	00812a03          	lw	s4,8(sp)
    328c:	00412a83          	lw	s5,4(sp)
    3290:	00012b03          	lw	s6,0(sp)
    3294:	02010113          	addi	sp,sp,32
    3298:	00008067          	ret
    329c:	00060793          	mv	a5,a2
    32a0:	00068493          	mv	s1,a3
    32a4:	02852603          	lw	a2,40(a0)
    32a8:	02c5a683          	lw	a3,44(a1)
    32ac:	02c52703          	lw	a4,44(a0)
    32b0:	01c52903          	lw	s2,28(a0)
    32b4:	00c68633          	add	a2,a3,a2
    32b8:	00d636b3          	sltu	a3,a2,a3
    32bc:	00e686b3          	add	a3,a3,a4
    32c0:	00190913          	addi	s2,s2,1
    32c4:	02c52423          	sw	a2,40(a0)
    32c8:	02d52623          	sw	a3,44(a0)
    32cc:	01252e23          	sw	s2,28(a0)
    32d0:	fa0482e3          	beqz	s1,3274 <game_hud_observe+0x60>
    32d4:	02052983          	lw	s3,32(a0)
    32d8:	02452703          	lw	a4,36(a0)
    32dc:	413a09b3          	sub	s3,s4,s3
    32e0:	013a35b3          	sltu	a1,s4,s3
    32e4:	40ea8733          	sub	a4,s5,a4
    32e8:	40b70b33          	sub	s6,a4,a1
    32ec:	00b71463          	bne	a4,a1,32f4 <game_hud_observe+0xe0>
    32f0:	f899e2e3          	bltu	s3,s1,3274 <game_hud_observe+0x60>
    32f4:	00d66733          	or	a4,a2,a3
    32f8:	f6070ee3          	beqz	a4,3274 <game_hud_observe+0x60>
    32fc:	02f905b3          	mul	a1,s2,a5
    3300:	01f69713          	slli	a4,a3,0x1f
    3304:	00165513          	srli	a0,a2,0x1
    3308:	00a76533          	or	a0,a4,a0
    330c:	0016d713          	srli	a4,a3,0x1
    3310:	02f937b3          	mulhu	a5,s2,a5
    3314:	00a58533          	add	a0,a1,a0
    3318:	00b535b3          	sltu	a1,a0,a1
    331c:	00e787b3          	add	a5,a5,a4
    3320:	00f585b3          	add	a1,a1,a5
    3324:	475020ef          	jal	ra,5f98 <__udivdi3>
    3328:	032485b3          	mul	a1,s1,s2
    332c:	00a42023          	sw	a0,0(s0)
    3330:	01fb1793          	slli	a5,s6,0x1f
    3334:	0019d513          	srli	a0,s3,0x1
    3338:	00a7e533          	or	a0,a5,a0
    333c:	001b5793          	srli	a5,s6,0x1
    3340:	00098613          	mv	a2,s3
    3344:	000b0693          	mv	a3,s6
    3348:	0324b4b3          	mulhu	s1,s1,s2
    334c:	00a58533          	add	a0,a1,a0
    3350:	00b535b3          	sltu	a1,a0,a1
    3354:	00f484b3          	add	s1,s1,a5
    3358:	009585b3          	add	a1,a1,s1
    335c:	43d020ef          	jal	ra,5f98 <__udivdi3>
    3360:	00000793          	li	a5,0
    3364:	00000813          	li	a6,0
    3368:	00a42223          	sw	a0,4(s0)
    336c:	03442023          	sw	s4,32(s0)
    3370:	03542223          	sw	s5,36(s0)
    3374:	02f42423          	sw	a5,40(s0)
    3378:	03042623          	sw	a6,44(s0)
    337c:	00042e23          	sw	zero,28(s0)
    3380:	ef5ff06f          	j	3274 <game_hud_observe+0x60>

00003384 <game_hud_export>:
    3384:	1a050c63          	beqz	a0,353c <game_hud_export+0x1b8>
    3388:	00050793          	mv	a5,a0
    338c:	ffe00513          	li	a0,-2
    3390:	1a058a63          	beqz	a1,3544 <game_hud_export+0x1c0>
    3394:	00100513          	li	a0,1
    3398:	00a70863          	beq	a4,a0,33a8 <game_hud_export+0x24>
    339c:	00400813          	li	a6,4
    33a0:	ffe00513          	li	a0,-2
    33a4:	1b071063          	bne	a4,a6,3544 <game_hud_export+0x1c0>
    33a8:	ffc00513          	li	a0,-4
    33ac:	18c6ec63          	bltu	a3,a2,3544 <game_hud_export+0x1c0>
    33b0:	40c686b3          	sub	a3,a3,a2
    33b4:	04100813          	li	a6,65
    33b8:	18d87663          	bgeu	a6,a3,3544 <game_hud_export+0x1c0>
    33bc:	3e800e93          	li	t4,1000
    33c0:	02eedeb3          	divu	t4,t4,a4
    33c4:	0007a683          	lw	a3,0(a5)
    33c8:	fb010113          	addi	sp,sp,-80
    33cc:	00007837          	lui	a6,0x7
    33d0:	00d12c23          	sw	a3,24(sp)
    33d4:	0047a683          	lw	a3,4(a5)
    33d8:	04812623          	sw	s0,76(sp)
    33dc:	04912423          	sw	s1,72(sp)
    33e0:	00d12e23          	sw	a3,28(sp)
    33e4:	0087a683          	lw	a3,8(a5)
    33e8:	05212223          	sw	s2,68(sp)
    33ec:	05312023          	sw	s3,64(sp)
    33f0:	02d12023          	sw	a3,32(sp)
    33f4:	00c7a683          	lw	a3,12(a5)
    33f8:	03412e23          	sw	s4,60(sp)
    33fc:	03512c23          	sw	s5,56(sp)
    3400:	02d12223          	sw	a3,36(sp)
    3404:	0107a683          	lw	a3,16(a5)
    3408:	0147a783          	lw	a5,20(a5)
    340c:	03612a23          	sw	s6,52(sp)
    3410:	02d12423          	sw	a3,40(sp)
    3414:	02f12623          	sw	a5,44(sp)
    3418:	94c80813          	addi	a6,a6,-1716 # 694c <ys.0>
    341c:	01810e13          	addi	t3,sp,24
    3420:	01a00513          	li	a0,26
    3424:	0ff00493          	li	s1,255
    3428:	fe0002b7          	lui	t0,0xfe000
    342c:	00a00393          	li	t2,10
    3430:	00900913          	li	s2,9
    3434:	fff00993          	li	s3,-1
    3438:	02000413          	li	s0,32
    343c:	00082683          	lw	a3,0(a6)
    3440:	00461793          	slli	a5,a2,0x4
    3444:	00f587b3          	add	a5,a1,a5
    3448:	02e6d8b3          	divu	a7,a3,a4
    344c:	000e2303          	lw	t1,0(t3)
    3450:	00c7a423          	sw	a2,8(a5)
    3454:	00160a13          	addi	s4,a2,1
    3458:	01d79023          	sh	t4,0(a5)
    345c:	00a79223          	sh	a0,4(a5)
    3460:	00979323          	sh	s1,6(a5)
    3464:	01179123          	sh	a7,2(a5)
    3468:	005608b3          	add	a7,a2,t0
    346c:	0117a623          	sw	a7,12(a5)
    3470:	00c10893          	addi	a7,sp,12
    3474:	00000613          	li	a2,0
    3478:	00088a93          	mv	s5,a7
    347c:	02737f33          	remu	t5,t1,t2
    3480:	00160613          	addi	a2,a2,1
    3484:	00188893          	addi	a7,a7,1
    3488:	ffe88fa3          	sb	t5,-1(a7)
    348c:	00030f13          	mv	t5,t1
    3490:	02735333          	divu	t1,t1,t2
    3494:	ffe964e3          	bltu	s2,t5,347c <game_hud_export+0xf8>
    3498:	01668693          	addi	a3,a3,22
    349c:	00060893          	mv	a7,a2
    34a0:	000a0313          	mv	t1,s4
    34a4:	3e800f13          	li	t5,1000
    34a8:	02e6d6b3          	divu	a3,a3,a4
    34ac:	01069693          	slli	a3,a3,0x10
    34b0:	4106d693          	srai	a3,a3,0x10
    34b4:	02ef5b33          	divu	s6,t5,a4
    34b8:	fff88893          	addi	a7,a7,-1
    34bc:	011a8fb3          	add	t6,s5,a7
    34c0:	000fcf83          	lbu	t6,0(t6)
    34c4:	0067ac23          	sw	t1,24(a5)
    34c8:	00d79923          	sh	a3,18(a5)
    34cc:	009f8f93          	addi	t6,t6,9
    34d0:	01f79a23          	sh	t6,20(a5)
    34d4:	00530fb3          	add	t6,t1,t0
    34d8:	01378b23          	sb	s3,22(a5)
    34dc:	00078ba3          	sb	zero,23(a5)
    34e0:	01f7ae23          	sw	t6,28(a5)
    34e4:	00130313          	addi	t1,t1,1
    34e8:	010f0f13          	addi	t5,t5,16
    34ec:	01078793          	addi	a5,a5,16
    34f0:	01679023          	sh	s6,0(a5)
    34f4:	fc0890e3          	bnez	a7,34b4 <game_hud_export+0x130>
    34f8:	00150513          	addi	a0,a0,1
    34fc:	01051513          	slli	a0,a0,0x10
    3500:	01055513          	srli	a0,a0,0x10
    3504:	00ca0633          	add	a2,s4,a2
    3508:	00480813          	addi	a6,a6,4
    350c:	004e0e13          	addi	t3,t3,4
    3510:	f28516e3          	bne	a0,s0,343c <game_hud_export+0xb8>
    3514:	04c12403          	lw	s0,76(sp)
    3518:	04812483          	lw	s1,72(sp)
    351c:	04412903          	lw	s2,68(sp)
    3520:	04012983          	lw	s3,64(sp)
    3524:	03c12a03          	lw	s4,60(sp)
    3528:	03812a83          	lw	s5,56(sp)
    352c:	03412b03          	lw	s6,52(sp)
    3530:	00060513          	mv	a0,a2
    3534:	05010113          	addi	sp,sp,80
    3538:	00008067          	ret
    353c:	ffe00513          	li	a0,-2
    3540:	00008067          	ret
    3544:	00008067          	ret

00003548 <game_demo_input>:
    3548:	1e000713          	li	a4,480
    354c:	02e57733          	remu	a4,a0,a4
    3550:	07700693          	li	a3,119
    3554:	00050793          	mv	a5,a0
    3558:	02200513          	li	a0,34
    355c:	02e6f063          	bgeu	a3,a4,357c <game_demo_input+0x34>
    3560:	0ef00693          	li	a3,239
    3564:	03100513          	li	a0,49
    3568:	00e6fa63          	bgeu	a3,a4,357c <game_demo_input+0x34>
    356c:	16700693          	li	a3,359
    3570:	03200513          	li	a0,50
    3574:	00e6e463          	bltu	a3,a4,357c <game_demo_input+0x34>
    3578:	02100513          	li	a0,33
    357c:	25800713          	li	a4,600
    3580:	00e79663          	bne	a5,a4,358c <game_demo_input+0x44>
    3584:	08056513          	ori	a0,a0,128
    3588:	00008067          	ret
    358c:	29400713          	li	a4,660
    3590:	fee78ae3          	beq	a5,a4,3584 <game_demo_input+0x3c>
    3594:	38400713          	li	a4,900
    3598:	00e78663          	beq	a5,a4,35a4 <game_demo_input+0x5c>
    359c:	4b000713          	li	a4,1200
    35a0:	00e79463          	bne	a5,a4,35a8 <game_demo_input+0x60>
    35a4:	04056513          	ori	a0,a0,64
    35a8:	00008067          	ret

000035ac <pixel>:
    35ac:	00859593          	slli	a1,a1,0x8
    35b0:	00054663          	bltz	a0,35bc <pixel+0x10>
    35b4:	02b54533          	div	a0,a0,a1
    35b8:	00008067          	ret
    35bc:	40a58533          	sub	a0,a1,a0
    35c0:	fff50513          	addi	a0,a0,-1
    35c4:	02b54533          	div	a0,a0,a1
    35c8:	40a00533          	neg	a0,a0
    35cc:	00008067          	ret

000035d0 <game_assets_init>:
    35d0:	f9010113          	addi	sp,sp,-112
    35d4:	06812623          	sw	s0,108(sp)
    35d8:	06912423          	sw	s1,104(sp)
    35dc:	07212223          	sw	s2,100(sp)
    35e0:	07312023          	sw	s3,96(sp)
    35e4:	05412e23          	sw	s4,92(sp)
    35e8:	05512c23          	sw	s5,88(sp)
    35ec:	05612a23          	sw	s6,84(sp)
    35f0:	05712823          	sw	s7,80(sp)
    35f4:	05812623          	sw	s8,76(sp)
    35f8:	05912423          	sw	s9,72(sp)
    35fc:	05a12223          	sw	s10,68(sp)
    3600:	05b12023          	sw	s11,64(sp)
    3604:	00b12a23          	sw	a1,20(sp)
    3608:	02d12023          	sw	a3,32(sp)
    360c:	4c050e63          	beqz	a0,3ae8 <game_assets_init+0x518>
    3610:	00050793          	mv	a5,a0
    3614:	ffe00513          	li	a0,-2
    3618:	4c058a63          	beqz	a1,3aec <game_assets_init+0x51c>
    361c:	00100693          	li	a3,1
    3620:	00d70663          	beq	a4,a3,362c <game_assets_init+0x5c>
    3624:	00400693          	li	a3,4
    3628:	4cd71263          	bne	a4,a3,3aec <game_assets_init+0x51c>
    362c:	07f67693          	andi	a3,a2,127
    3630:	ffe00513          	li	a0,-2
    3634:	4a069c63          	bnez	a3,3aec <game_assets_init+0x51c>
    3638:	00078593          	mv	a1,a5
    363c:	000077b7          	lui	a5,0x7
    3640:	b5078793          	addi	a5,a5,-1200 # 6b50 <digits>
    3644:	02f12623          	sw	a5,44(sp)
    3648:	000077b7          	lui	a5,0x7
    364c:	b2c78793          	addi	a5,a5,-1236 # 6b2c <labels.2>
    3650:	02f12823          	sw	a5,48(sp)
    3654:	000047b7          	lui	a5,0x4
    3658:	9c978793          	addi	a5,a5,-1591 # 39c9 <game_assets_init+0x3f9>
    365c:	02f12a23          	sw	a5,52(sp)
    3660:	000077b7          	lui	a5,0x7
    3664:	00010f37          	lui	t5,0x10
    3668:	a7478793          	addi	a5,a5,-1420 # 6a74 <font.1>
    366c:	00175a13          	srli	s4,a4,0x1
    3670:	81018413          	addi	s0,gp,-2032 # 6d58 <colors.0>
    3674:	00000513          	li	a0,0
    3678:	ff700293          	li	t0,-9
    367c:	02000893          	li	a7,32
    3680:	81ff0813          	addi	a6,t5,-2017 # f81f <game+0x789f>
    3684:	02f12e23          	sw	a5,60(sp)
    3688:	01500793          	li	a5,21
    368c:	00088e13          	mv	t3,a7
    3690:	00d7f663          	bgeu	a5,a3,369c <game_assets_init+0xcc>
    3694:	01000e13          	li	t3,16
    3698:	04000893          	li	a7,64
    369c:	0000d7b7          	lui	a5,0xd
    36a0:	ffb78793          	addi	a5,a5,-5 # cffb <game+0x507b>
    36a4:	02f12c23          	sw	a5,56(sp)
    36a8:	0600006f          	j	3708 <game_assets_init+0x138>
    36ac:	01400793          	li	a5,20
    36b0:	02f68e63          	beq	a3,a5,36ec <game_assets_init+0x11c>
    36b4:	00100793          	li	a5,1
    36b8:	04f68263          	beq	a3,a5,36fc <game_assets_init+0x12c>
    36bc:	00600793          	li	a5,6
    36c0:	16f68263          	beq	a3,a5,3824 <game_assets_init+0x254>
    36c4:	01012783          	lw	a5,16(sp)
    36c8:	ff878293          	addi	t0,a5,-8
    36cc:	00900793          	li	a5,9
    36d0:	1657f263          	bgeu	a5,t0,3834 <game_assets_init+0x264>
    36d4:	01500793          	li	a5,21
    36d8:	01000893          	li	a7,16
    36dc:	faf696e3          	bne	a3,a5,3688 <game_assets_init+0xb8>
    36e0:	2d000e13          	li	t3,720
    36e4:	00400893          	li	a7,4
    36e8:	0200006f          	j	3708 <game_assets_init+0x138>
    36ec:	00b00293          	li	t0,11
    36f0:	02000e13          	li	t3,32
    36f4:	02000893          	li	a7,32
    36f8:	0100006f          	j	3708 <game_assets_init+0x138>
    36fc:	ff800293          	li	t0,-8
    3700:	04000e13          	li	t3,64
    3704:	04000893          	li	a7,64
    3708:	02e8d8b3          	divu	a7,a7,a4
    370c:	02012303          	lw	t1,32(sp)
    3710:	00050e93          	mv	t4,a0
    3714:	00d12823          	sw	a3,16(sp)
    3718:	02ee5e33          	divu	t3,t3,a4
    371c:	00189393          	slli	t2,a7,0x1
    3720:	00f38393          	addi	t2,t2,15 # 800f <game+0x8f>
    3724:	ff03f393          	andi	t2,t2,-16
    3728:	027e07b3          	mul	a5,t3,t2
    372c:	07f78793          	addi	a5,a5,127
    3730:	f807f793          	andi	a5,a5,-128
    3734:	00a78533          	add	a0,a5,a0
    3738:	3ea36663          	bltu	t1,a0,3b24 <game_assets_init+0x554>
    373c:	01d60333          	add	t1,a2,t4
    3740:	00f304b3          	add	s1,t1,a5
    3744:	00c33933          	sltu	s2,t1,a2
    3748:	0064bfb3          	sltu	t6,s1,t1
    374c:	012f8fb3          	add	t6,t6,s2
    3750:	3c0f9a63          	bnez	t6,3b24 <game_assets_init+0x554>
    3754:	10000fb7          	lui	t6,0x10000
    3758:	3c9fe663          	bltu	t6,s1,3b24 <game_assets_init+0x554>
    375c:	0065a023          	sw	t1,0(a1)
    3760:	81f00313          	li	t1,-2017
    3764:	00659623          	sh	t1,12(a1)
    3768:	00100313          	li	t1,1
    376c:	00658723          	sb	t1,14(a1)
    3770:	0065a823          	sw	t1,16(a1)
    3774:	01412303          	lw	t1,20(sp)
    3778:	fff00f93          	li	t6,-1
    377c:	0075a223          	sw	t2,4(a1)
    3780:	01d30333          	add	t1,t1,t4
    3784:	00612623          	sw	t1,12(sp)
    3788:	01159423          	sh	a7,8(a1)
    378c:	01c59523          	sh	t3,10(a1)
    3790:	01f587a3          	sb	t6,15(a1)
    3794:	0005aa23          	sw	zero,20(a1)
    3798:	0005ac23          	sw	zero,24(a1)
    379c:	0005ae23          	sw	zero,28(a1)
    37a0:	00000313          	li	t1,0
    37a4:	08f31e63          	bne	t1,a5,3840 <game_assets_init+0x270>
    37a8:	02c12303          	lw	t1,44(sp)
    37ac:	00129793          	slli	a5,t0,0x1
    37b0:	00000b13          	li	s6,0
    37b4:	00f307b3          	add	a5,t1,a5
    37b8:	02f12223          	sw	a5,36(sp)
    37bc:	00900313          	li	t1,9
    37c0:	fea68793          	addi	a5,a3,-22
    37c4:	026787b3          	mul	a5,a5,t1
    37c8:	03012303          	lw	t1,48(sp)
    37cc:	000a0f93          	mv	t6,s4
    37d0:	00000c13          	li	s8,0
    37d4:	00f307b3          	add	a5,t1,a5
    37d8:	02f12423          	sw	a5,40(sp)
    37dc:	2fcc0463          	beq	s8,t3,3ac4 <game_assets_init+0x4f4>
    37e0:	002fdb93          	srli	s7,t6,0x2
    37e4:	00300793          	li	a5,3
    37e8:	02fb87b3          	mul	a5,s7,a5
    37ec:	00e00313          	li	t1,14
    37f0:	01000493          	li	s1,16
    37f4:	414484b3          	sub	s1,s1,s4
    37f8:	00000a93          	li	s5,0
    37fc:	01500c93          	li	s9,21
    3800:	00600913          	li	s2,6
    3804:	40f307b3          	sub	a5,t1,a5
    3808:	00f12e23          	sw	a5,28(sp)
    380c:	001fd793          	srli	a5,t6,0x1
    3810:	00f12c23          	sw	a5,24(sp)
    3814:	00c12783          	lw	a5,12(sp)
    3818:	000a0313          	mv	t1,s4
    381c:	016789b3          	add	s3,a5,s6
    3820:	0d00006f          	j	38f0 <game_assets_init+0x320>
    3824:	ffd00293          	li	t0,-3
    3828:	01800e13          	li	t3,24
    382c:	00800893          	li	a7,8
    3830:	ed9ff06f          	j	3708 <game_assets_init+0x138>
    3834:	01400e13          	li	t3,20
    3838:	00c00893          	li	a7,12
    383c:	ecdff06f          	j	3708 <game_assets_init+0x138>
    3840:	00c12e83          	lw	t4,12(sp)
    3844:	006e8eb3          	add	t4,t4,t1
    3848:	000e8023          	sb	zero,0(t4)
    384c:	00130313          	addi	t1,t1,1
    3850:	f55ff06f          	j	37a4 <game_assets_init+0x1d4>
    3854:	0adcf863          	bgeu	s9,a3,3904 <game_assets_init+0x334>
    3858:	02f00e93          	li	t4,47
    385c:	00080793          	mv	a5,a6
    3860:	066eea63          	bltu	t4,t1,38d4 <game_assets_init+0x304>
    3864:	032357b3          	divu	a5,t1,s2
    3868:	02812e83          	lw	t4,40(sp)
    386c:	00fe87b3          	add	a5,t4,a5
    3870:	0007ce83          	lbu	t4,0(a5)
    3874:	00080793          	mv	a5,a6
    3878:	040e8e63          	beqz	t4,38d4 <game_assets_init+0x304>
    387c:	00d00d13          	li	s10,13
    3880:	05fd6a63          	bltu	s10,t6,38d4 <game_assets_init+0x304>
    3884:	03237d33          	remu	s10,t1,s2
    3888:	00500d93          	li	s11,5
    388c:	05bd0463          	beq	s10,s11,38d4 <game_assets_init+0x304>
    3890:	00700793          	li	a5,7
    3894:	fbfe8e93          	addi	t4,t4,-65
    3898:	02fe8eb3          	mul	t4,t4,a5
    389c:	03c12783          	lw	a5,60(sp)
    38a0:	01d78eb3          	add	t4,a5,t4
    38a4:	01812783          	lw	a5,24(sp)
    38a8:	00fe8eb3          	add	t4,t4,a5
    38ac:	000ece83          	lbu	t4,0(t4)
    38b0:	01000793          	li	a5,16
    38b4:	01a7d7b3          	srl	a5,a5,s10
    38b8:	00fefeb3          	and	t4,t4,a5
    38bc:	00080793          	mv	a5,a6
    38c0:	000e8a63          	beqz	t4,38d4 <game_assets_init+0x304>
    38c4:	01600e93          	li	t4,22
    38c8:	d20f0793          	addi	a5,t5,-736
    38cc:	01d69463          	bne	a3,t4,38d4 <game_assets_init+0x304>
    38d0:	7e000793          	li	a5,2016
    38d4:	00f98023          	sb	a5,0(s3)
    38d8:	0087d793          	srli	a5,a5,0x8
    38dc:	00f980a3          	sb	a5,1(s3)
    38e0:	001a8a93          	addi	s5,s5,1
    38e4:	00298993          	addi	s3,s3,2
    38e8:	00e30333          	add	t1,t1,a4
    38ec:	40e484b3          	sub	s1,s1,a4
    38f0:	f71a92e3          	bne	s5,a7,3854 <game_assets_init+0x284>
    38f4:	001c0c13          	addi	s8,s8,1
    38f8:	00ef8fb3          	add	t6,t6,a4
    38fc:	007b0b33          	add	s6,s6,t2
    3900:	eddff06f          	j	37dc <game_assets_init+0x20c>
    3904:	03412783          	lw	a5,52(sp)
    3908:	fd9686e3          	beq	a3,s9,38d4 <game_assets_init+0x304>
    390c:	00900793          	li	a5,9
    3910:	0257e863          	bltu	a5,t0,3940 <game_assets_init+0x370>
    3914:	02412783          	lw	a5,36(sp)
    3918:	01c12d03          	lw	s10,28(sp)
    391c:	0007de83          	lhu	t4,0(a5)
    3920:	00235793          	srli	a5,t1,0x2
    3924:	40fd07b3          	sub	a5,s10,a5
    3928:	40fedeb3          	sra	t4,t4,a5
    392c:	001efe93          	andi	t4,t4,1
    3930:	00080793          	mv	a5,a6
    3934:	fa0e80e3          	beqz	t4,38d4 <game_assets_init+0x304>
    3938:	03812783          	lw	a5,56(sp)
    393c:	f99ff06f          	j	38d4 <game_assets_init+0x304>
    3940:	0f268063          	beq	a3,s2,3a20 <game_assets_init+0x450>
    3944:	04d96263          	bltu	s2,a3,3988 <game_assets_init+0x3b8>
    3948:	0e068a63          	beqz	a3,3a3c <game_assets_init+0x46c>
    394c:	00100793          	li	a5,1
    3950:	12f68463          	beq	a3,a5,3a78 <game_assets_init+0x4a8>
    3954:	ff830e93          	addi	t4,t1,-8
    3958:	ff8f8793          	addi	a5,t6,-8 # ffffff8 <__freertos_irq_stack_top+0xffe5028>
    395c:	02f787b3          	mul	a5,a5,a5
    3960:	03100d13          	li	s10,49
    3964:	03de8eb3          	mul	t4,t4,t4
    3968:	00fe8eb3          	add	t4,t4,a5
    396c:	00080793          	mv	a5,a6
    3970:	f7dd42e3          	blt	s10,t4,38d4 <game_assets_init+0x304>
    3974:	00800d13          	li	s10,8
    3978:	ffff0793          	addi	a5,t5,-1
    397c:	f5dd5ce3          	bge	s10,t4,38d4 <game_assets_init+0x304>
    3980:	ffc45783          	lhu	a5,-4(s0)
    3984:	f51ff06f          	j	38d4 <game_assets_init+0x304>
    3988:	01300793          	li	a5,19
    398c:	04f68a63          	beq	a3,a5,39e0 <game_assets_init+0x410>
    3990:	01400793          	li	a5,20
    3994:	06f68463          	beq	a3,a5,39fc <game_assets_init+0x42c>
    3998:	ff830e93          	addi	t4,t1,-8
    399c:	ff8f8793          	addi	a5,t6,-8
    39a0:	02f78db3          	mul	s11,a5,a5
    39a4:	03de8d33          	mul	s10,t4,t4
    39a8:	01bd0d33          	add	s10,s10,s11
    39ac:	00700d93          	li	s11,7
    39b0:	11b69063          	bne	a3,s11,3ab0 <game_assets_init+0x4e0>
    39b4:	41fedd13          	srai	s10,t4,0x1f
    39b8:	01dd4eb3          	xor	t4,s10,t4
    39bc:	41ae8eb3          	sub	t4,t4,s10
    39c0:	41f7dd13          	srai	s10,a5,0x1f
    39c4:	00fd47b3          	xor	a5,s10,a5
    39c8:	41a787b3          	sub	a5,a5,s10
    39cc:	00fe8eb3          	add	t4,t4,a5
    39d0:	00080793          	mv	a5,a6
    39d4:	f1d6c0e3          	blt	a3,t4,38d4 <game_assets_init+0x304>
    39d8:	67f00793          	li	a5,1663
    39dc:	ef9ff06f          	j	38d4 <game_assets_init+0x304>
    39e0:	ff430e93          	addi	t4,t1,-12
    39e4:	00700d13          	li	s10,7
    39e8:	00080793          	mv	a5,a6
    39ec:	efdd74e3          	bgeu	s10,t4,38d4 <game_assets_init+0x304>
    39f0:	000107b7          	lui	a5,0x10
    39f4:	fc078793          	addi	a5,a5,-64 # ffc0 <game+0x8040>
    39f8:	eddff06f          	j	38d4 <game_assets_init+0x304>
    39fc:	00235e93          	srli	t4,t1,0x2
    3a00:	800f0793          	addi	a5,t5,-2048
    3a04:	eddb88e3          	beq	s7,t4,38d4 <game_assets_init+0x304>
    3a08:	01db8eb3          	add	t4,s7,t4
    3a0c:	00700d13          	li	s10,7
    3a10:	00080793          	mv	a5,a6
    3a14:	edae90e3          	bne	t4,s10,38d4 <game_assets_init+0x304>
    3a18:	800f0793          	addi	a5,t5,-2048
    3a1c:	eb9ff06f          	j	38d4 <game_assets_init+0x304>
    3a20:	ffe30e93          	addi	t4,t1,-2
    3a24:	00300d13          	li	s10,3
    3a28:	00080793          	mv	a5,a6
    3a2c:	ebdd64e3          	bltu	s10,t4,38d4 <game_assets_init+0x304>
    3a30:	000087b7          	lui	a5,0x8
    3a34:	fff78793          	addi	a5,a5,-1 # 7fff <game+0x7f>
    3a38:	e9dff06f          	j	38d4 <game_assets_init+0x304>
    3a3c:	ff030d13          	addi	s10,t1,-16
    3a40:	000d5463          	bgez	s10,3a48 <game_assets_init+0x478>
    3a44:	00048d13          	mv	s10,s1
    3a48:	ffcf8e93          	addi	t4,t6,-4
    3a4c:	01800d93          	li	s11,24
    3a50:	00080793          	mv	a5,a6
    3a54:	e9dde0e3          	bltu	s11,t4,38d4 <game_assets_init+0x304>
    3a58:	001ede93          	srli	t4,t4,0x1
    3a5c:	001e8e93          	addi	t4,t4,1
    3a60:	e7aeeae3          	bltu	t4,s10,38d4 <game_assets_init+0x304>
    3a64:	00200e93          	li	t4,2
    3a68:	67f00793          	li	a5,1663
    3a6c:	e7aec4e3          	blt	t4,s10,38d4 <game_assets_init+0x304>
    3a70:	ffff0793          	addi	a5,t5,-1
    3a74:	e61ff06f          	j	38d4 <game_assets_init+0x304>
    3a78:	fe030e93          	addi	t4,t1,-32
    3a7c:	fe0f8793          	addi	a5,t6,-32
    3a80:	02f787b3          	mul	a5,a5,a5
    3a84:	2a300d13          	li	s10,675
    3a88:	03de8eb3          	mul	t4,t4,t4
    3a8c:	00fe8eb3          	add	t4,t4,a5
    3a90:	00080793          	mv	a5,a6
    3a94:	e5dd40e3          	blt	s10,t4,38d4 <game_assets_init+0x304>
    3a98:	000087b7          	lui	a5,0x8
    3a9c:	0ff00d13          	li	s10,255
    3aa0:	81f78793          	addi	a5,a5,-2017 # 781f <__global_pointer$+0x2d7>
    3aa4:	e3dd48e3          	blt	s10,t4,38d4 <game_assets_init+0x304>
    3aa8:	d00f0793          	addi	a5,t5,-768
    3aac:	e29ff06f          	j	38d4 <game_assets_init+0x304>
    3ab0:	03000e93          	li	t4,48
    3ab4:	00080793          	mv	a5,a6
    3ab8:	e1aecee3          	blt	t4,s10,38d4 <game_assets_init+0x304>
    3abc:	fe0f0793          	addi	a5,t5,-32
    3ac0:	e15ff06f          	j	38d4 <game_assets_init+0x304>
    3ac4:	00168693          	addi	a3,a3,1
    3ac8:	01a00793          	li	a5,26
    3acc:	00240413          	addi	s0,s0,2
    3ad0:	02058593          	addi	a1,a1,32
    3ad4:	00f68c63          	beq	a3,a5,3aec <game_assets_init+0x51c>
    3ad8:	01300793          	li	a5,19
    3adc:	bcf698e3          	bne	a3,a5,36ac <game_assets_init+0xdc>
    3ae0:	00a00293          	li	t0,10
    3ae4:	c0dff06f          	j	36f0 <game_assets_init+0x120>
    3ae8:	ffe00513          	li	a0,-2
    3aec:	06c12403          	lw	s0,108(sp)
    3af0:	06812483          	lw	s1,104(sp)
    3af4:	06412903          	lw	s2,100(sp)
    3af8:	06012983          	lw	s3,96(sp)
    3afc:	05c12a03          	lw	s4,92(sp)
    3b00:	05812a83          	lw	s5,88(sp)
    3b04:	05412b03          	lw	s6,84(sp)
    3b08:	05012b83          	lw	s7,80(sp)
    3b0c:	04c12c03          	lw	s8,76(sp)
    3b10:	04812c83          	lw	s9,72(sp)
    3b14:	04412d03          	lw	s10,68(sp)
    3b18:	04012d83          	lw	s11,64(sp)
    3b1c:	07010113          	addi	sp,sp,112
    3b20:	00008067          	ret
    3b24:	ffc00513          	li	a0,-4
    3b28:	fc5ff06f          	j	3aec <game_assets_init+0x51c>

00003b2c <game_export>:
    3b2c:	50050863          	beqz	a0,403c <game_export+0x510>
    3b30:	fa010113          	addi	sp,sp,-96
    3b34:	05212823          	sw	s2,80(sp)
    3b38:	05612023          	sw	s6,64(sp)
    3b3c:	04112e23          	sw	ra,92(sp)
    3b40:	04812c23          	sw	s0,88(sp)
    3b44:	04912a23          	sw	s1,84(sp)
    3b48:	05312623          	sw	s3,76(sp)
    3b4c:	05412423          	sw	s4,72(sp)
    3b50:	05512223          	sw	s5,68(sp)
    3b54:	03712e23          	sw	s7,60(sp)
    3b58:	03812c23          	sw	s8,56(sp)
    3b5c:	03912a23          	sw	s9,52(sp)
    3b60:	03a12823          	sw	s10,48(sp)
    3b64:	03b12623          	sw	s11,44(sp)
    3b68:	00050913          	mv	s2,a0
    3b6c:	00058b13          	mv	s6,a1
    3b70:	ffe00513          	li	a0,-2
    3b74:	30058063          	beqz	a1,3e74 <game_export+0x348>
    3b78:	00060493          	mv	s1,a2
    3b7c:	2e060c63          	beqz	a2,3e74 <game_export+0x348>
    3b80:	00100793          	li	a5,1
    3b84:	00070413          	mv	s0,a4
    3b88:	00f70663          	beq	a4,a5,3b94 <game_export+0x68>
    3b8c:	00400793          	li	a5,4
    3b90:	2ef71263          	bne	a4,a5,3e74 <game_export+0x348>
    3b94:	000127b7          	lui	a5,0x12
    3b98:	00f907b3          	add	a5,s2,a5
    3b9c:	0347da83          	lhu	s5,52(a5) # 12034 <game+0xa0b4>
    3ba0:	ffc00513          	li	a0,-4
    3ba4:	020a8713          	addi	a4,s5,32
    3ba8:	2ce6e663          	bltu	a3,a4,3e74 <game_export+0x348>
    3bac:	03c7da03          	lhu	s4,60(a5)
    3bb0:	00000993          	li	s3,0
    3bb4:	020a0e63          	beqz	s4,3bf0 <game_export+0xc4>
    3bb8:	1c000793          	li	a5,448
    3bbc:	0287c7b3          	div	a5,a5,s0
    3bc0:	0004a423          	sw	zero,8(s1)
    3bc4:	00100993          	li	s3,1
    3bc8:	00f49023          	sh	a5,0(s1)
    3bcc:	04000793          	li	a5,64
    3bd0:	0287c7b3          	div	a5,a5,s0
    3bd4:	00f49123          	sh	a5,2(s1)
    3bd8:	00ff07b7          	lui	a5,0xff0
    3bdc:	00178793          	addi	a5,a5,1 # ff0001 <__freertos_irq_stack_top+0xfd5031>
    3be0:	00f4a223          	sw	a5,4(s1)
    3be4:	ff0007b7          	lui	a5,0xff000
    3be8:	00178793          	addi	a5,a5,1 # ff000001 <__freertos_irq_stack_top+0xfefe5031>
    3bec:	00f4a623          	sw	a5,12(s1)
    3bf0:	00010737          	lui	a4,0x10
    3bf4:	00e90c33          	add	s8,s2,a4
    3bf8:	001a9a93          	slli	s5,s5,0x1
    3bfc:	015c0ab3          	add	s5,s8,s5
    3c00:	0ff00d93          	li	s11,255
    3c04:	2b8a9663          	bne	s5,s8,3eb0 <game_export+0x384>
    3c08:	000127b7          	lui	a5,0x12
    3c0c:	00f907b3          	add	a5,s2,a5
    3c10:	0437cb83          	lbu	s7,67(a5) # 12043 <game+0xa0c3>
    3c14:	060b9a63          	bnez	s7,3c88 <game_export+0x15c>
    3c18:	0387d703          	lhu	a4,56(a5)
    3c1c:	00070863          	beqz	a4,3c2c <game_export+0x100>
    3c20:	00c7a783          	lw	a5,12(a5)
    3c24:	0047f793          	andi	a5,a5,4
    3c28:	06079063          	bnez	a5,3c88 <game_export+0x15c>
    3c2c:	ff000b13          	li	s6,-16
    3c30:	028b4b33          	div	s6,s6,s0
    3c34:	00012c37          	lui	s8,0x12
    3c38:	01890c33          	add	s8,s2,s8
    3c3c:	02cc2503          	lw	a0,44(s8) # 1202c <game+0xa0ac>
    3c40:	00040593          	mv	a1,s0
    3c44:	00499a93          	slli	s5,s3,0x4
    3c48:	965ff0ef          	jal	ra,35ac <pixel>
    3c4c:	00040593          	mv	a1,s0
    3c50:	01548ab3          	add	s5,s1,s5
    3c54:	01650cb3          	add	s9,a0,s6
    3c58:	030c2503          	lw	a0,48(s8)
    3c5c:	951ff0ef          	jal	ra,35ac <pixel>
    3c60:	00ff07b7          	lui	a5,0xff0
    3c64:	00faa223          	sw	a5,4(s5)
    3c68:	ff0007b7          	lui	a5,0xff000
    3c6c:	00ab0b33          	add	s6,s6,a0
    3c70:	00278793          	addi	a5,a5,2 # ff000002 <__freertos_irq_stack_top+0xfefe5032>
    3c74:	013aa423          	sw	s3,8(s5)
    3c78:	019a9023          	sh	s9,0(s5)
    3c7c:	016a9123          	sh	s6,2(s5)
    3c80:	00faa623          	sw	a5,12(s5)
    3c84:	00198993          	addi	s3,s3,1
    3c88:	3c000713          	li	a4,960
    3c8c:	02874733          	div	a4,a4,s0
    3c90:	00499793          	slli	a5,s3,0x4
    3c94:	00f487b3          	add	a5,s1,a5
    3c98:	ff000637          	lui	a2,0xff000
    3c9c:	00079123          	sh	zero,2(a5)
    3ca0:	0137a423          	sw	s3,8(a5)
    3ca4:	00000693          	li	a3,0
    3ca8:	00198813          	addi	a6,s3,1
    3cac:	01800893          	li	a7,24
    3cb0:	02800313          	li	t1,40
    3cb4:	00700e13          	li	t3,7
    3cb8:	fff00e93          	li	t4,-1
    3cbc:	01060593          	addi	a1,a2,16 # ff000010 <__freertos_irq_stack_top+0xfefe5040>
    3cc0:	00e79023          	sh	a4,0(a5)
    3cc4:	00ff0737          	lui	a4,0xff0
    3cc8:	01570713          	addi	a4,a4,21 # ff0015 <__freertos_irq_stack_top+0xfd5045>
    3ccc:	00e7a223          	sw	a4,4(a5)
    3cd0:	00360713          	addi	a4,a2,3
    3cd4:	00e7a623          	sw	a4,12(a5)
    3cd8:	00012737          	lui	a4,0x12
    3cdc:	00e90733          	add	a4,s2,a4
    3ce0:	04074703          	lbu	a4,64(a4) # 12040 <game+0xa0c0>
    3ce4:	00d80533          	add	a0,a6,a3
    3ce8:	01078793          	addi	a5,a5,16
    3cec:	28e6ea63          	bltu	a3,a4,3f80 <game_export+0x454>
    3cf0:	00170713          	addi	a4,a4,1
    3cf4:	000127b7          	lui	a5,0x12
    3cf8:	00f907b3          	add	a5,s2,a5
    3cfc:	01370733          	add	a4,a4,s3
    3d00:	0417c803          	lbu	a6,65(a5) # 12041 <game+0xa0c1>
    3d04:	ff0005b7          	lui	a1,0xff000
    3d08:	00471793          	slli	a5,a4,0x4
    3d0c:	00f487b3          	add	a5,s1,a5
    3d10:	00000693          	li	a3,0
    3d14:	01800893          	li	a7,24
    3d18:	05000313          	li	t1,80
    3d1c:	00800e13          	li	t3,8
    3d20:	fff00e93          	li	t4,-1
    3d24:	02058593          	addi	a1,a1,32 # ff000020 <__freertos_irq_stack_top+0xfefe5050>
    3d28:	00e68533          	add	a0,a3,a4
    3d2c:	2906e663          	bltu	a3,a6,3fb8 <game_export+0x48c>
    3d30:	000127b7          	lui	a5,0x12
    3d34:	00f907b3          	add	a5,s2,a5
    3d38:	00e80833          	add	a6,a6,a4
    3d3c:	0147a703          	lw	a4,20(a5) # 12014 <game+0xa094>
    3d40:	0187a783          	lw	a5,24(a5)
    3d44:	000f4eb7          	lui	t4,0xf4
    3d48:	ff000f37          	lui	t5,0xff000
    3d4c:	01412e23          	sw	s4,28(sp)
    3d50:	00e12a23          	sw	a4,20(sp)
    3d54:	00f12c23          	sw	a5,24(sp)
    3d58:	01410e13          	addi	t3,sp,20
    3d5c:	00080313          	mv	t1,a6
    3d60:	00000513          	li	a0,0
    3d64:	240e8e93          	addi	t4,t4,576 # f4240 <__freertos_irq_stack_top+0xd9270>
    3d68:	00600f93          	li	t6,6
    3d6c:	02800993          	li	s3,40
    3d70:	000183b7          	lui	t2,0x18
    3d74:	fff00a13          	li	s4,-1
    3d78:	030f0f13          	addi	t5,t5,48 # ff000030 <__freertos_irq_stack_top+0xfefe5060>
    3d7c:	00a00a93          	li	s5,10
    3d80:	00300293          	li	t0,3
    3d84:	03350733          	mul	a4,a0,s3
    3d88:	000e2883          	lw	a7,0(t3)
    3d8c:	00431793          	slli	a5,t1,0x4
    3d90:	00f487b3          	add	a5,s1,a5
    3d94:	00000693          	li	a3,0
    3d98:	6a038b13          	addi	s6,t2,1696 # 186a0 <game+0x10720>
    3d9c:	08870713          	addi	a4,a4,136
    3da0:	02875733          	divu	a4,a4,s0
    3da4:	03d8f8b3          	remu	a7,a7,t4
    3da8:	01071713          	slli	a4,a4,0x10
    3dac:	41075713          	srai	a4,a4,0x10
    3db0:	03f50633          	mul	a2,a0,t6
    3db4:	01e60633          	add	a2,a2,t5
    3db8:	00469593          	slli	a1,a3,0x4
    3dbc:	3e858593          	addi	a1,a1,1000
    3dc0:	0285d5b3          	divu	a1,a1,s0
    3dc4:	00e79123          	sh	a4,2(a5)
    3dc8:	01478323          	sb	s4,6(a5)
    3dcc:	000783a3          	sb	zero,7(a5)
    3dd0:	01078793          	addi	a5,a5,16
    3dd4:	feb79823          	sh	a1,-16(a5)
    3dd8:	0368d5b3          	divu	a1,a7,s6
    3ddc:	00958593          	addi	a1,a1,9
    3de0:	feb79a23          	sh	a1,-12(a5)
    3de4:	00d305b3          	add	a1,t1,a3
    3de8:	feb7ac23          	sw	a1,-8(a5)
    3dec:	00d605b3          	add	a1,a2,a3
    3df0:	feb7ae23          	sw	a1,-4(a5)
    3df4:	00168693          	addi	a3,a3,1
    3df8:	0368f8b3          	remu	a7,a7,s6
    3dfc:	035b5b33          	divu	s6,s6,s5
    3e00:	fbf69ce3          	bne	a3,t6,3db8 <game_export+0x28c>
    3e04:	00150513          	addi	a0,a0,1
    3e08:	00630313          	addi	t1,t1,6
    3e0c:	004e0e13          	addi	t3,t3,4
    3e10:	f6551ae3          	bne	a0,t0,3d84 <game_export+0x258>
    3e14:	000127b7          	lui	a5,0x12
    3e18:	00f90933          	add	s2,s2,a5
    3e1c:	04294783          	lbu	a5,66(s2)
    3e20:	01280513          	addi	a0,a6,18
    3e24:	1c079863          	bnez	a5,3ff4 <game_export+0x4c8>
    3e28:	00100793          	li	a5,1
    3e2c:	01400693          	li	a3,20
    3e30:	1cfb8463          	beq	s7,a5,3ff8 <game_export+0x4cc>
    3e34:	00451793          	slli	a5,a0,0x4
    3e38:	00f484b3          	add	s1,s1,a5
    3e3c:	3e800793          	li	a5,1000
    3e40:	00a4a423          	sw	a0,8(s1)
    3e44:	00150513          	addi	a0,a0,1
    3e48:	0287d7b3          	divu	a5,a5,s0
    3e4c:	00f49023          	sh	a5,0(s1)
    3e50:	14000793          	li	a5,320
    3e54:	0287d7b3          	divu	a5,a5,s0
    3e58:	00f49123          	sh	a5,2(s1)
    3e5c:	00ff07b7          	lui	a5,0xff0
    3e60:	01678793          	addi	a5,a5,22 # ff0016 <__freertos_irq_stack_top+0xfd5046>
    3e64:	00f4a223          	sw	a5,4(s1)
    3e68:	ff0007b7          	lui	a5,0xff000
    3e6c:	06178793          	addi	a5,a5,97 # ff000061 <__freertos_irq_stack_top+0xfefe5091>
    3e70:	00f4a623          	sw	a5,12(s1)
    3e74:	05c12083          	lw	ra,92(sp)
    3e78:	05812403          	lw	s0,88(sp)
    3e7c:	05412483          	lw	s1,84(sp)
    3e80:	05012903          	lw	s2,80(sp)
    3e84:	04c12983          	lw	s3,76(sp)
    3e88:	04812a03          	lw	s4,72(sp)
    3e8c:	04412a83          	lw	s5,68(sp)
    3e90:	04012b03          	lw	s6,64(sp)
    3e94:	03c12b83          	lw	s7,60(sp)
    3e98:	03812c03          	lw	s8,56(sp)
    3e9c:	03412c83          	lw	s9,52(sp)
    3ea0:	03012d03          	lw	s10,48(sp)
    3ea4:	02c12d83          	lw	s11,44(sp)
    3ea8:	06010113          	addi	sp,sp,96
    3eac:	00008067          	ret
    3eb0:	000c5b83          	lhu	s7,0(s8)
    3eb4:	00100713          	li	a4,1
    3eb8:	00600c93          	li	s9,6
    3ebc:	005b9693          	slli	a3,s7,0x5
    3ec0:	00d907b3          	add	a5,s2,a3
    3ec4:	01a7c583          	lbu	a1,26(a5)
    3ec8:	00e58663          	beq	a1,a4,3ed4 <game_export+0x3a8>
    3ecc:	01b7c603          	lbu	a2,27(a5)
    3ed0:	00260c93          	addi	s9,a2,2
    3ed4:	00d90d33          	add	s10,s2,a3
    3ed8:	000d2503          	lw	a0,0(s10)
    3edc:	00040593          	mv	a1,s0
    3ee0:	eccff0ef          	jal	ra,35ac <pixel>
    3ee4:	005c9793          	slli	a5,s9,0x5
    3ee8:	00fb07b3          	add	a5,s6,a5
    3eec:	0087d583          	lhu	a1,8(a5)
    3ef0:	0015d893          	srli	a7,a1,0x1
    3ef4:	411508b3          	sub	a7,a0,a7
    3ef8:	011585b3          	add	a1,a1,a7
    3efc:	01112623          	sw	a7,12(sp)
    3f00:	06b05c63          	blez	a1,3f78 <game_export+0x44c>
    3f04:	00a7d783          	lhu	a5,10(a5)
    3f08:	004d2503          	lw	a0,4(s10)
    3f0c:	00040593          	mv	a1,s0
    3f10:	00f12423          	sw	a5,8(sp)
    3f14:	e98ff0ef          	jal	ra,35ac <pixel>
    3f18:	00812783          	lw	a5,8(sp)
    3f1c:	0017d593          	srli	a1,a5,0x1
    3f20:	40b50533          	sub	a0,a0,a1
    3f24:	00a787b3          	add	a5,a5,a0
    3f28:	04f05863          	blez	a5,3f78 <game_export+0x44c>
    3f2c:	3c000793          	li	a5,960
    3f30:	0287c7b3          	div	a5,a5,s0
    3f34:	00c12883          	lw	a7,12(sp)
    3f38:	04f8d063          	bge	a7,a5,3f78 <game_export+0x44c>
    3f3c:	2d000793          	li	a5,720
    3f40:	0287c7b3          	div	a5,a5,s0
    3f44:	02f55a63          	bge	a0,a5,3f78 <game_export+0x44c>
    3f48:	010d2683          	lw	a3,16(s10)
    3f4c:	00499793          	slli	a5,s3,0x4
    3f50:	00f487b3          	add	a5,s1,a5
    3f54:	00b69693          	slli	a3,a3,0xb
    3f58:	0176e6b3          	or	a3,a3,s7
    3f5c:	0137a423          	sw	s3,8(a5)
    3f60:	01179023          	sh	a7,0(a5)
    3f64:	00a79123          	sh	a0,2(a5)
    3f68:	01979223          	sh	s9,4(a5)
    3f6c:	01b79323          	sh	s11,6(a5)
    3f70:	00d7a623          	sw	a3,12(a5)
    3f74:	00198993          	addi	s3,s3,1
    3f78:	002c0c13          	addi	s8,s8,2
    3f7c:	c89ff06f          	j	3c04 <game_export+0xd8>
    3f80:	03168633          	mul	a2,a3,a7
    3f84:	01c79223          	sh	t3,4(a5)
    3f88:	01d78323          	sb	t4,6(a5)
    3f8c:	000783a3          	sb	zero,7(a5)
    3f90:	00a7a423          	sw	a0,8(a5)
    3f94:	3e860613          	addi	a2,a2,1000
    3f98:	02865633          	divu	a2,a2,s0
    3f9c:	00c79023          	sh	a2,0(a5)
    3fa0:	02835633          	divu	a2,t1,s0
    3fa4:	00c79123          	sh	a2,2(a5)
    3fa8:	00b68633          	add	a2,a3,a1
    3fac:	00c7a623          	sw	a2,12(a5)
    3fb0:	00168693          	addi	a3,a3,1
    3fb4:	d31ff06f          	j	3ce4 <game_export+0x1b8>
    3fb8:	03168633          	mul	a2,a3,a7
    3fbc:	01c79223          	sh	t3,4(a5)
    3fc0:	01d78323          	sb	t4,6(a5)
    3fc4:	000783a3          	sb	zero,7(a5)
    3fc8:	00a7a423          	sw	a0,8(a5)
    3fcc:	01078793          	addi	a5,a5,16
    3fd0:	3e860613          	addi	a2,a2,1000
    3fd4:	02865633          	divu	a2,a2,s0
    3fd8:	fec79823          	sh	a2,-16(a5)
    3fdc:	02835633          	divu	a2,t1,s0
    3fe0:	fec79923          	sh	a2,-14(a5)
    3fe4:	00b68633          	add	a2,a3,a1
    3fe8:	fec7ae23          	sw	a2,-4(a5)
    3fec:	00168693          	addi	a3,a3,1
    3ff0:	d39ff06f          	j	3d28 <game_export+0x1fc>
    3ff4:	01300693          	li	a3,19
    3ff8:	44c00713          	li	a4,1100
    3ffc:	02875733          	divu	a4,a4,s0
    4000:	00451793          	slli	a5,a0,0x4
    4004:	00f487b3          	add	a5,s1,a5
    4008:	00a7a423          	sw	a0,8(a5)
    400c:	00d79223          	sh	a3,4(a5)
    4010:	01380513          	addi	a0,a6,19
    4014:	00e79023          	sh	a4,0(a5)
    4018:	02800713          	li	a4,40
    401c:	02875733          	divu	a4,a4,s0
    4020:	00e79123          	sh	a4,2(a5)
    4024:	0ff00713          	li	a4,255
    4028:	00e79323          	sh	a4,6(a5)
    402c:	ff000737          	lui	a4,0xff000
    4030:	06070713          	addi	a4,a4,96 # ff000060 <__freertos_irq_stack_top+0xfefe5090>
    4034:	00e7a623          	sw	a4,12(a5)
    4038:	dfdff06f          	j	3e34 <game_export+0x308>
    403c:	ffe00513          	li	a0,-2
    4040:	00008067          	ret

00004044 <game_visual_init>:
    4044:	00b52023          	sw	a1,0(a0)
    4048:	00c52223          	sw	a2,4(a0)
    404c:	00052423          	sw	zero,8(a0)
    4050:	00008067          	ret

00004054 <game_visual_capture>:
    4054:	00452703          	lw	a4,4(a0)
    4058:	00052783          	lw	a5,0(a0)
    405c:	00e52023          	sw	a4,0(a0)
    4060:	00012737          	lui	a4,0x12
    4064:	00e58733          	add	a4,a1,a4
    4068:	00872683          	lw	a3,8(a4) # 12008 <game+0xa088>
    406c:	00c72703          	lw	a4,12(a4)
    4070:	00f52223          	sw	a5,4(a0)
    4074:	00d7a023          	sw	a3,0(a5)
    4078:	00e7a223          	sw	a4,4(a5)
    407c:	00000693          	li	a3,0
    4080:	00878793          	addi	a5,a5,8
    4084:	0005a703          	lw	a4,0(a1)
    4088:	01c5c803          	lbu	a6,28(a1)
    408c:	00000613          	li	a2,0
    4090:	00e7a023          	sw	a4,0(a5)
    4094:	0045a703          	lw	a4,4(a1)
    4098:	00e7a223          	sw	a4,4(a5)
    409c:	0085a703          	lw	a4,8(a1)
    40a0:	00e7a423          	sw	a4,8(a5)
    40a4:	00c5a703          	lw	a4,12(a1)
    40a8:	00e7a623          	sw	a4,12(a5)
    40ac:	0105a703          	lw	a4,16(a1)
    40b0:	00b71713          	slli	a4,a4,0xb
    40b4:	00d76733          	or	a4,a4,a3
    40b8:	00e7a823          	sw	a4,16(a5)
    40bc:	01e5c703          	lbu	a4,30(a1)
    40c0:	00e78a23          	sb	a4,20(a5)
    40c4:	01a5c703          	lbu	a4,26(a1)
    40c8:	00e78aa3          	sb	a4,21(a5)
    40cc:	00081663          	bnez	a6,40d8 <game_visual_capture+0x84>
    40d0:	fff70713          	addi	a4,a4,-1
    40d4:	00173613          	seqz	a2,a4
    40d8:	00168693          	addi	a3,a3,1
    40dc:	00c78b23          	sb	a2,22(a5)
    40e0:	80068713          	addi	a4,a3,-2048
    40e4:	02058593          	addi	a1,a1,32
    40e8:	01878793          	addi	a5,a5,24
    40ec:	f8071ce3          	bnez	a4,4084 <game_visual_capture+0x30>
    40f0:	00852783          	lw	a5,8(a0)
    40f4:	00100713          	li	a4,1
    40f8:	00f76663          	bltu	a4,a5,4104 <game_visual_capture+0xb0>
    40fc:	00178793          	addi	a5,a5,1
    4100:	00f52423          	sw	a5,8(a0)
    4104:	00008067          	ret

00004108 <game_visual_apply>:
    4108:	fa010113          	addi	sp,sp,-96
    410c:	03812c23          	sw	s8,56(sp)
    4110:	04112e23          	sw	ra,92(sp)
    4114:	04812c23          	sw	s0,88(sp)
    4118:	04912a23          	sw	s1,84(sp)
    411c:	05212823          	sw	s2,80(sp)
    4120:	05312623          	sw	s3,76(sp)
    4124:	05412423          	sw	s4,72(sp)
    4128:	05512223          	sw	s5,68(sp)
    412c:	05612023          	sw	s6,64(sp)
    4130:	03712e23          	sw	s7,60(sp)
    4134:	03912a23          	sw	s9,52(sp)
    4138:	03a12823          	sw	s10,48(sp)
    413c:	03b12623          	sw	s11,44(sp)
    4140:	00c12823          	sw	a2,16(sp)
    4144:	00e12a23          	sw	a4,20(sp)
    4148:	00f12023          	sw	a5,0(sp)
    414c:	01112223          	sw	a7,4(sp)
    4150:	06012c03          	lw	s8,96(sp)
    4154:	4c050863          	beqz	a0,4624 <game_visual_apply+0x51c>
    4158:	00050e13          	mv	t3,a0
    415c:	ffe00513          	li	a0,-2
    4160:	04058863          	beqz	a1,41b0 <game_visual_apply+0xa8>
    4164:	04060663          	beqz	a2,41b0 <game_visual_apply+0xa8>
    4168:	00068313          	mv	t1,a3
    416c:	04068263          	beqz	a3,41b0 <game_visual_apply+0xa8>
    4170:	040c0063          	beqz	s8,41b0 <game_visual_apply+0xa8>
    4174:	00100793          	li	a5,1
    4178:	00080b93          	mv	s7,a6
    417c:	00f88663          	beq	a7,a5,4188 <game_visual_apply+0x80>
    4180:	00400793          	li	a5,4
    4184:	02f89663          	bne	a7,a5,41b0 <game_visual_apply+0xa8>
    4188:	00010737          	lui	a4,0x10
    418c:	ffe00513          	li	a0,-2
    4190:	03776063          	bltu	a4,s7,41b0 <game_visual_apply+0xa8>
    4194:	00012683          	lw	a3,0(sp)
    4198:	00200793          	li	a5,2
    419c:	00d7ea63          	bltu	a5,a3,41b0 <game_visual_apply+0xa8>
    41a0:	000c2023          	sw	zero,0(s8)
    41a4:	000c2223          	sw	zero,4(s8)
    41a8:	04069263          	bnez	a3,41ec <game_visual_apply+0xe4>
    41ac:	00000513          	li	a0,0
    41b0:	05c12083          	lw	ra,92(sp)
    41b4:	05812403          	lw	s0,88(sp)
    41b8:	05412483          	lw	s1,84(sp)
    41bc:	05012903          	lw	s2,80(sp)
    41c0:	04c12983          	lw	s3,76(sp)
    41c4:	04812a03          	lw	s4,72(sp)
    41c8:	04412a83          	lw	s5,68(sp)
    41cc:	04012b03          	lw	s6,64(sp)
    41d0:	03c12b83          	lw	s7,60(sp)
    41d4:	03812c03          	lw	s8,56(sp)
    41d8:	03412c83          	lw	s9,52(sp)
    41dc:	03012d03          	lw	s10,48(sp)
    41e0:	02c12d83          	lw	s11,44(sp)
    41e4:	06010113          	addi	sp,sp,96
    41e8:	00008067          	ret
    41ec:	008e2783          	lw	a5,8(t3)
    41f0:	00100693          	li	a3,1
    41f4:	fff00513          	li	a0,-1
    41f8:	faf6fce3          	bgeu	a3,a5,41b0 <game_visual_apply+0xa8>
    41fc:	004e2783          	lw	a5,4(t3)
    4200:	000e2c83          	lw	s9,0(t3)
    4204:	00012637          	lui	a2,0x12
    4208:	00c585b3          	add	a1,a1,a2
    420c:	004cae83          	lw	t4,4(s9) # 8004 <game+0x84>
    4210:	00f12423          	sw	a5,8(sp)
    4214:	0405a603          	lw	a2,64(a1)
    4218:	0047a783          	lw	a5,4(a5)
    421c:	41d78d33          	sub	s10,a5,t4
    4220:	f8e678e3          	bgeu	a2,a4,41b0 <game_visual_apply+0xa8>
    4224:	00812703          	lw	a4,8(sp)
    4228:	0085a603          	lw	a2,8(a1)
    422c:	00072703          	lw	a4,0(a4) # 10000 <game+0x8080>
    4230:	f8c710e3          	bne	a4,a2,41b0 <game_visual_apply+0xa8>
    4234:	00c5a603          	lw	a2,12(a1)
    4238:	f6c79ce3          	bne	a5,a2,41b0 <game_visual_apply+0xa8>
    423c:	f60d0ae3          	beqz	s10,41b0 <game_visual_apply+0xa8>
    4240:	00012603          	lw	a2,0(sp)
    4244:	00200793          	li	a5,2
    4248:	00d60463          	beq	a2,a3,4250 <game_visual_apply+0x148>
    424c:	00100793          	li	a5,1
    4250:	fff00513          	li	a0,-1
    4254:	f5a7eee3          	bltu	a5,s10,41b0 <game_visual_apply+0xa8>
    4258:	000ca783          	lw	a5,0(s9)
    425c:	00fd07b3          	add	a5,s10,a5
    4260:	f4f718e3          	bne	a4,a5,41b0 <game_visual_apply+0xa8>
    4264:	00030a13          	mv	s4,t1
    4268:	00012623          	sw	zero,12(sp)
    426c:	00c12783          	lw	a5,12(sp)
    4270:	01412703          	lw	a4,20(sp)
    4274:	f2e78ce3          	beq	a5,a4,41ac <game_visual_apply+0xa4>
    4278:	004a5783          	lhu	a5,4(s4)
    427c:	00600713          	li	a4,6
    4280:	38e79063          	bne	a5,a4,4600 <game_visual_apply+0x4f8>
    4284:	00ca2603          	lw	a2,12(s4)
    4288:	01800793          	li	a5,24
    428c:	7ff67713          	andi	a4,a2,2047
    4290:	02f70733          	mul	a4,a4,a5
    4294:	00ec86b3          	add	a3,s9,a4
    4298:	01c6c783          	lbu	a5,28(a3)
    429c:	36078263          	beqz	a5,4600 <game_visual_apply+0x4f8>
    42a0:	00812783          	lw	a5,8(sp)
    42a4:	00e78733          	add	a4,a5,a4
    42a8:	01c74783          	lbu	a5,28(a4)
    42ac:	34078a63          	beqz	a5,4600 <game_visual_apply+0x4f8>
    42b0:	01872583          	lw	a1,24(a4)
    42b4:	0186a783          	lw	a5,24(a3)
    42b8:	34b79463          	bne	a5,a1,4600 <game_visual_apply+0x4f8>
    42bc:	34f61263          	bne	a2,a5,4600 <game_visual_apply+0x4f8>
    42c0:	01e6c783          	lbu	a5,30(a3)
    42c4:	32078e63          	beqz	a5,4600 <game_visual_apply+0x4f8>
    42c8:	01e74783          	lbu	a5,30(a4)
    42cc:	32078a63          	beqz	a5,4600 <game_visual_apply+0x4f8>
    42d0:	01072503          	lw	a0,16(a4)
    42d4:	0106a783          	lw	a5,16(a3)
    42d8:	32a79463          	bne	a5,a0,4600 <game_visual_apply+0x4f8>
    42dc:	01472583          	lw	a1,20(a4)
    42e0:	0146a783          	lw	a5,20(a3)
    42e4:	30b79e63          	bne	a5,a1,4600 <game_visual_apply+0x4f8>
    42e8:	00872b03          	lw	s6,8(a4)
    42ec:	03a52fb3          	mulhsu	t6,a0,s10
    42f0:	41fb5793          	srai	a5,s6,0x1f
    42f4:	00f12c23          	sw	a5,24(sp)
    42f8:	0086a783          	lw	a5,8(a3)
    42fc:	41fb5613          	srai	a2,s6,0x1f
    4300:	41f7d413          	srai	s0,a5,0x1f
    4304:	40fb02b3          	sub	t0,s6,a5
    4308:	005b3e33          	sltu	t3,s6,t0
    430c:	40860633          	sub	a2,a2,s0
    4310:	41c60633          	sub	a2,a2,t3
    4314:	02ad0e33          	mul	t3,s10,a0
    4318:	2fc29463          	bne	t0,t3,4600 <game_visual_apply+0x4f8>
    431c:	2ff61263          	bne	a2,t6,4600 <game_visual_apply+0x4f8>
    4320:	00c72983          	lw	s3,12(a4)
    4324:	03a5a4b3          	mulhsu	s1,a1,s10
    4328:	41f9d713          	srai	a4,s3,0x1f
    432c:	00e12c23          	sw	a4,24(sp)
    4330:	00c6a703          	lw	a4,12(a3)
    4334:	41f9d693          	srai	a3,s3,0x1f
    4338:	41f75d93          	srai	s11,a4,0x1f
    433c:	40e98fb3          	sub	t6,s3,a4
    4340:	01f9b3b3          	sltu	t2,s3,t6
    4344:	41b686b3          	sub	a3,a3,s11
    4348:	407686b3          	sub	a3,a3,t2
    434c:	02bd03b3          	mul	t2,s10,a1
    4350:	2a7f9863          	bne	t6,t2,4600 <game_visual_apply+0x4f8>
    4354:	2a969663          	bne	a3,s1,4600 <game_visual_apply+0x4f8>
    4358:	00012803          	lw	a6,0(sp)
    435c:	00100393          	li	t2,1
    4360:	18781e63          	bne	a6,t2,44fc <game_visual_apply+0x3f4>
    4364:	037284b3          	mul	s1,t0,s7
    4368:	000105b7          	lui	a1,0x10
    436c:	fff58593          	addi	a1,a1,-1 # ffff <game+0x807f>
    4370:	03760633          	mul	a2,a2,s7
    4374:	0372b2b3          	mulhu	t0,t0,s7
    4378:	00560633          	add	a2,a2,t0
    437c:	41f65513          	srai	a0,a2,0x1f
    4380:	00b57533          	and	a0,a0,a1
    4384:	009504b3          	add	s1,a0,s1
    4388:	00a4b533          	sltu	a0,s1,a0
    438c:	00c50533          	add	a0,a0,a2
    4390:	01051613          	slli	a2,a0,0x10
    4394:	0104d493          	srli	s1,s1,0x10
    4398:	009664b3          	or	s1,a2,s1
    439c:	037686b3          	mul	a3,a3,s7
    43a0:	41055513          	srai	a0,a0,0x10
    43a4:	00850533          	add	a0,a0,s0
    43a8:	00f487b3          	add	a5,s1,a5
    43ac:	0097b4b3          	sltu	s1,a5,s1
    43b0:	00078a93          	mv	s5,a5
    43b4:	00a484b3          	add	s1,s1,a0
    43b8:	037fb633          	mulhu	a2,t6,s7
    43bc:	037f8433          	mul	s0,t6,s7
    43c0:	00c68fb3          	add	t6,a3,a2
    43c4:	41ffd693          	srai	a3,t6,0x1f
    43c8:	00b6f6b3          	and	a3,a3,a1
    43cc:	00868433          	add	s0,a3,s0
    43d0:	00d436b3          	sltu	a3,s0,a3
    43d4:	01f686b3          	add	a3,a3,t6
    43d8:	01069613          	slli	a2,a3,0x10
    43dc:	01045413          	srli	s0,s0,0x10
    43e0:	00866433          	or	s0,a2,s0
    43e4:	00e40733          	add	a4,s0,a4
    43e8:	4106d693          	srai	a3,a3,0x10
    43ec:	00873433          	sltu	s0,a4,s0
    43f0:	01b686b3          	add	a3,a3,s11
    43f4:	00070913          	mv	s2,a4
    43f8:	00d40433          	add	s0,s0,a3
    43fc:	800006b7          	lui	a3,0x80000
    4400:	00da8633          	add	a2,s5,a3
    4404:	01563633          	sltu	a2,a2,s5
    4408:	00960633          	add	a2,a2,s1
    440c:	1e061a63          	bnez	a2,4600 <game_visual_apply+0x4f8>
    4410:	00d906b3          	add	a3,s2,a3
    4414:	0126b6b3          	sltu	a3,a3,s2
    4418:	008686b3          	add	a3,a3,s0
    441c:	1e069263          	bnez	a3,4600 <game_visual_apply+0x4f8>
    4420:	00412783          	lw	a5,4(sp)
    4424:	0187d693          	srli	a3,a5,0x18
    4428:	00879613          	slli	a2,a5,0x8
    442c:	160ac263          	bltz	s5,4590 <game_visual_apply+0x488>
    4430:	000a8513          	mv	a0,s5
    4434:	00048593          	mv	a1,s1
    4438:	00c12e23          	sw	a2,28(sp)
    443c:	00d12c23          	sw	a3,24(sp)
    4440:	654010ef          	jal	ra,5a94 <__divdi3>
    4444:	01812683          	lw	a3,24(sp)
    4448:	01c12603          	lw	a2,28(sp)
    444c:	01012783          	lw	a5,16(sp)
    4450:	0c87d583          	lhu	a1,200(a5)
    4454:	0ca7dd83          	lhu	s11,202(a5)
    4458:	0015d593          	srli	a1,a1,0x1
    445c:	40b50fb3          	sub	t6,a0,a1
    4460:	01f12c23          	sw	t6,24(sp)
    4464:	000085b7          	lui	a1,0x8
    4468:	001ddd93          	srli	s11,s11,0x1
    446c:	00bf85b3          	add	a1,t6,a1
    4470:	00010537          	lui	a0,0x10
    4474:	14094a63          	bltz	s2,45c8 <game_visual_apply+0x4c0>
    4478:	18a5f463          	bgeu	a1,a0,4600 <game_visual_apply+0x4f8>
    447c:	00090513          	mv	a0,s2
    4480:	00040593          	mv	a1,s0
    4484:	610010ef          	jal	ra,5a94 <__divdi3>
    4488:	01812f83          	lw	t6,24(sp)
    448c:	41b50533          	sub	a0,a0,s11
    4490:	000086b7          	lui	a3,0x8
    4494:	16d55663          	bge	a0,a3,4600 <game_visual_apply+0x4f8>
    4498:	41fb5793          	srai	a5,s6,0x1f
    449c:	0097c663          	blt	a5,s1,44a8 <game_visual_apply+0x3a0>
    44a0:	16f49a63          	bne	s1,a5,4614 <game_visual_apply+0x50c>
    44a4:	175b7863          	bgeu	s6,s5,4614 <game_visual_apply+0x50c>
    44a8:	416a88b3          	sub	a7,s5,s6
    44ac:	41f9d793          	srai	a5,s3,0x1f
    44b0:	0087c663          	blt	a5,s0,44bc <game_visual_apply+0x3b4>
    44b4:	16f41463          	bne	s0,a5,461c <game_visual_apply+0x514>
    44b8:	1729f263          	bgeu	s3,s2,461c <game_visual_apply+0x514>
    44bc:	41390e33          	sub	t3,s2,s3
    44c0:	01c8f463          	bgeu	a7,t3,44c8 <game_visual_apply+0x3c0>
    44c4:	000e0893          	mv	a7,t3
    44c8:	004c2783          	lw	a5,4(s8)
    44cc:	0117f463          	bgeu	a5,a7,44d4 <game_visual_apply+0x3cc>
    44d0:	011c2223          	sw	a7,4(s8)
    44d4:	000a1783          	lh	a5,0(s4)
    44d8:	01f79663          	bne	a5,t6,44e4 <game_visual_apply+0x3dc>
    44dc:	002a1783          	lh	a5,2(s4)
    44e0:	12f50063          	beq	a0,a5,4600 <game_visual_apply+0x4f8>
    44e4:	000c2783          	lw	a5,0(s8)
    44e8:	01fa1023          	sh	t6,0(s4)
    44ec:	00aa1123          	sh	a0,2(s4)
    44f0:	00178793          	addi	a5,a5,1
    44f4:	00fc2023          	sw	a5,0(s8)
    44f8:	1080006f          	j	4600 <game_visual_apply+0x4f8>
    44fc:	02ab84b3          	mul	s1,s7,a0
    4500:	000106b7          	lui	a3,0x10
    4504:	fff68693          	addi	a3,a3,-1 # ffff <game+0x807f>
    4508:	41fb5713          	srai	a4,s6,0x1f
    450c:	03752533          	mulhsu	a0,a0,s7
    4510:	02bb8433          	mul	s0,s7,a1
    4514:	41f55793          	srai	a5,a0,0x1f
    4518:	00d7f7b3          	and	a5,a5,a3
    451c:	009784b3          	add	s1,a5,s1
    4520:	00f4b7b3          	sltu	a5,s1,a5
    4524:	00a78533          	add	a0,a5,a0
    4528:	01051793          	slli	a5,a0,0x10
    452c:	41055513          	srai	a0,a0,0x10
    4530:	00e50533          	add	a0,a0,a4
    4534:	0104d493          	srli	s1,s1,0x10
    4538:	0375a5b3          	mulhsu	a1,a1,s7
    453c:	0097e4b3          	or	s1,a5,s1
    4540:	016487b3          	add	a5,s1,s6
    4544:	0097b4b3          	sltu	s1,a5,s1
    4548:	00078a93          	mv	s5,a5
    454c:	41f9d793          	srai	a5,s3,0x1f
    4550:	00a484b3          	add	s1,s1,a0
    4554:	41f5d713          	srai	a4,a1,0x1f
    4558:	00d77733          	and	a4,a4,a3
    455c:	00870433          	add	s0,a4,s0
    4560:	00e43733          	sltu	a4,s0,a4
    4564:	00b705b3          	add	a1,a4,a1
    4568:	01059713          	slli	a4,a1,0x10
    456c:	01045413          	srli	s0,s0,0x10
    4570:	00876433          	or	s0,a4,s0
    4574:	01340733          	add	a4,s0,s3
    4578:	4105d593          	srai	a1,a1,0x10
    457c:	00873433          	sltu	s0,a4,s0
    4580:	00f585b3          	add	a1,a1,a5
    4584:	00070913          	mv	s2,a4
    4588:	00b40433          	add	s0,s0,a1
    458c:	e71ff06f          	j	43fc <game_visual_apply+0x2f4>
    4590:	41560533          	sub	a0,a2,s5
    4594:	00a63fb3          	sltu	t6,a2,a0
    4598:	409685b3          	sub	a1,a3,s1
    459c:	41f585b3          	sub	a1,a1,t6
    45a0:	00153f93          	seqz	t6,a0
    45a4:	41f585b3          	sub	a1,a1,t6
    45a8:	fff50513          	addi	a0,a0,-1 # ffff <game+0x807f>
    45ac:	00c12e23          	sw	a2,28(sp)
    45b0:	00d12c23          	sw	a3,24(sp)
    45b4:	4e0010ef          	jal	ra,5a94 <__divdi3>
    45b8:	01c12603          	lw	a2,28(sp)
    45bc:	01812683          	lw	a3,24(sp)
    45c0:	40a00533          	neg	a0,a0
    45c4:	e89ff06f          	j	444c <game_visual_apply+0x344>
    45c8:	02a5fc63          	bgeu	a1,a0,4600 <game_visual_apply+0x4f8>
    45cc:	41260533          	sub	a0,a2,s2
    45d0:	00a632b3          	sltu	t0,a2,a0
    45d4:	408685b3          	sub	a1,a3,s0
    45d8:	405585b3          	sub	a1,a1,t0
    45dc:	00153293          	seqz	t0,a0
    45e0:	405585b3          	sub	a1,a1,t0
    45e4:	fff50513          	addi	a0,a0,-1
    45e8:	4ac010ef          	jal	ra,5a94 <__divdi3>
    45ec:	40a00533          	neg	a0,a0
    45f0:	41b50533          	sub	a0,a0,s11
    45f4:	ffff86b7          	lui	a3,0xffff8
    45f8:	01812f83          	lw	t6,24(sp)
    45fc:	e8d55ae3          	bge	a0,a3,4490 <game_visual_apply+0x388>
    4600:	00c12783          	lw	a5,12(sp)
    4604:	010a0a13          	addi	s4,s4,16
    4608:	00178793          	addi	a5,a5,1
    460c:	00f12623          	sw	a5,12(sp)
    4610:	c5dff06f          	j	426c <game_visual_apply+0x164>
    4614:	415b08b3          	sub	a7,s6,s5
    4618:	e95ff06f          	j	44ac <game_visual_apply+0x3a4>
    461c:	41298e33          	sub	t3,s3,s2
    4620:	ea1ff06f          	j	44c0 <game_visual_apply+0x3b8>
    4624:	ffe00513          	li	a0,-2
    4628:	b89ff06f          	j	41b0 <game_visual_apply+0xa8>

0000462c <now>:
    462c:	f8b0c7b7          	lui	a5,0xf8b0c
    4630:	ff87a503          	lw	a0,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1028>
    4634:	00008067          	ret

00004638 <work_size>:
    4638:	00050e13          	mv	t3,a0
    463c:	00000313          	li	t1,0
    4640:	000e1537          	lui	a0,0xe1
    4644:	00000893          	li	a7,0
    4648:	50000f13          	li	t5,1280
    464c:	2d000f93          	li	t6,720
    4650:	00c31863          	bne	t1,a2,4660 <work_size+0x28>
    4654:	00088463          	beqz	a7,465c <work_size+0x24>
    4658:	fff00513          	li	a0,-1
    465c:	00008067          	ret
    4660:	0045d703          	lhu	a4,4(a1) # 8004 <game+0x84>
    4664:	00059683          	lh	a3,0(a1)
    4668:	00571713          	slli	a4,a4,0x5
    466c:	00ee0733          	add	a4,t3,a4
    4670:	00068813          	mv	a6,a3
    4674:	0006d463          	bgez	a3,467c <work_size+0x44>
    4678:	00000813          	li	a6,0
    467c:	00875783          	lhu	a5,8(a4)
    4680:	01081813          	slli	a6,a6,0x10
    4684:	41085813          	srai	a6,a6,0x10
    4688:	00d787b3          	add	a5,a5,a3
    468c:	00ff5463          	bge	t5,a5,4694 <work_size+0x5c>
    4690:	50000793          	li	a5,1280
    4694:	04f85a63          	bge	a6,a5,46e8 <work_size+0xb0>
    4698:	00259e83          	lh	t4,2(a1)
    469c:	000e8693          	mv	a3,t4
    46a0:	000ed463          	bgez	t4,46a8 <work_size+0x70>
    46a4:	00000693          	li	a3,0
    46a8:	00a75703          	lhu	a4,10(a4)
    46ac:	01069693          	slli	a3,a3,0x10
    46b0:	4106d693          	srai	a3,a3,0x10
    46b4:	01d70733          	add	a4,a4,t4
    46b8:	00efd463          	bge	t6,a4,46c0 <work_size+0x88>
    46bc:	2d000713          	li	a4,720
    46c0:	02e6d463          	bge	a3,a4,46e8 <work_size+0xb0>
    46c4:	40d70733          	sub	a4,a4,a3
    46c8:	410787b3          	sub	a5,a5,a6
    46cc:	02e786b3          	mul	a3,a5,a4
    46d0:	02e797b3          	mulh	a5,a5,a4
    46d4:	00d50733          	add	a4,a0,a3
    46d8:	00a736b3          	sltu	a3,a4,a0
    46dc:	00070513          	mv	a0,a4
    46e0:	00f887b3          	add	a5,a7,a5
    46e4:	00f688b3          	add	a7,a3,a5
    46e8:	00130313          	addi	t1,t1,1
    46ec:	01058593          	addi	a1,a1,16
    46f0:	f61ff06f          	j	4650 <work_size+0x18>

000046f4 <_putchar>:
    46f4:	f8010737          	lui	a4,0xf8010
    46f8:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff5034>
    46fc:	0107d793          	srli	a5,a5,0x10
    4700:	0ff7f793          	zext.b	a5,a5
    4704:	fe078ae3          	beqz	a5,46f8 <_putchar+0x4>
    4708:	00a72023          	sw	a0,0(a4)
    470c:	00008067          	ret

00004710 <bsp_printf>:
    4710:	f8010113          	addi	sp,sp,-128
    4714:	06f12a23          	sw	a5,116(sp)
    4718:	06410793          	addi	a5,sp,100
    471c:	05212823          	sw	s2,80(sp)
    4720:	05312623          	sw	s3,76(sp)
    4724:	05412423          	sw	s4,72(sp)
    4728:	05512223          	sw	s5,68(sp)
    472c:	05612023          	sw	s6,64(sp)
    4730:	03712e23          	sw	s7,60(sp)
    4734:	04112e23          	sw	ra,92(sp)
    4738:	04812c23          	sw	s0,88(sp)
    473c:	04912a23          	sw	s1,84(sp)
    4740:	03812c23          	sw	s8,56(sp)
    4744:	03912a23          	sw	s9,52(sp)
    4748:	00050993          	mv	s3,a0
    474c:	06b12223          	sw	a1,100(sp)
    4750:	06c12423          	sw	a2,104(sp)
    4754:	06d12623          	sw	a3,108(sp)
    4758:	06e12823          	sw	a4,112(sp)
    475c:	07012c23          	sw	a6,120(sp)
    4760:	07112e23          	sw	a7,124(sp)
    4764:	00f12623          	sw	a5,12(sp)
    4768:	00000913          	li	s2,0
    476c:	06600a13          	li	s4,102
    4770:	07300a93          	li	s5,115
    4774:	07800b13          	li	s6,120
    4778:	06300b93          	li	s7,99
    477c:	012987b3          	add	a5,s3,s2
    4780:	0007c503          	lbu	a0,0(a5)
    4784:	02051c63          	bnez	a0,47bc <bsp_printf+0xac>
    4788:	05c12083          	lw	ra,92(sp)
    478c:	05812403          	lw	s0,88(sp)
    4790:	05412483          	lw	s1,84(sp)
    4794:	05012903          	lw	s2,80(sp)
    4798:	04c12983          	lw	s3,76(sp)
    479c:	04812a03          	lw	s4,72(sp)
    47a0:	04412a83          	lw	s5,68(sp)
    47a4:	04012b03          	lw	s6,64(sp)
    47a8:	03c12b83          	lw	s7,60(sp)
    47ac:	03812c03          	lw	s8,56(sp)
    47b0:	03412c83          	lw	s9,52(sp)
    47b4:	08010113          	addi	sp,sp,128
    47b8:	00008067          	ret
    47bc:	02500793          	li	a5,37
    47c0:	0cf51463          	bne	a0,a5,4888 <bsp_printf+0x178>
    47c4:	06400713          	li	a4,100
    47c8:	05800693          	li	a3,88
    47cc:	00190913          	addi	s2,s2,1
    47d0:	012987b3          	add	a5,s3,s2
    47d4:	0007c783          	lbu	a5,0(a5)
    47d8:	0c078863          	beqz	a5,48a8 <bsp_printf+0x198>
    47dc:	15478a63          	beq	a5,s4,4930 <bsp_printf+0x220>
    47e0:	04fa6863          	bltu	s4,a5,4830 <bsp_printf+0x120>
    47e4:	09778a63          	beq	a5,s7,4878 <bsp_printf+0x168>
    47e8:	0ce78a63          	beq	a5,a4,48bc <bsp_printf+0x1ac>
    47ec:	fed790e3          	bne	a5,a3,47cc <bsp_printf+0xbc>
    47f0:	00c12783          	lw	a5,12(sp)
    47f4:	000074b7          	lui	s1,0x7
    47f8:	01c00413          	li	s0,28
    47fc:	0007ac83          	lw	s9,0(a5)
    4800:	00478713          	addi	a4,a5,4
    4804:	00e12623          	sw	a4,12(sp)
    4808:	bb048493          	addi	s1,s1,-1104 # 6bb0 <digits+0x60>
    480c:	ffc00c13          	li	s8,-4
    4810:	008cd7b3          	srl	a5,s9,s0
    4814:	00f7f793          	andi	a5,a5,15
    4818:	00f487b3          	add	a5,s1,a5
    481c:	0007c503          	lbu	a0,0(a5)
    4820:	ffc40413          	addi	s0,s0,-4
    4824:	ed1ff0ef          	jal	ra,46f4 <_putchar>
    4828:	ff8414e3          	bne	s0,s8,4810 <bsp_printf+0x100>
    482c:	07c0006f          	j	48a8 <bsp_printf+0x198>
    4830:	07578063          	beq	a5,s5,4890 <bsp_printf+0x180>
    4834:	f9679ce3          	bne	a5,s6,47cc <bsp_printf+0xbc>
    4838:	00c12783          	lw	a5,12(sp)
    483c:	000074b7          	lui	s1,0x7
    4840:	01c00413          	li	s0,28
    4844:	0007ac83          	lw	s9,0(a5)
    4848:	00478713          	addi	a4,a5,4
    484c:	00e12623          	sw	a4,12(sp)
    4850:	bc448493          	addi	s1,s1,-1084 # 6bc4 <digits+0x74>
    4854:	ffc00c13          	li	s8,-4
    4858:	008cd7b3          	srl	a5,s9,s0
    485c:	00f7f793          	andi	a5,a5,15
    4860:	00f487b3          	add	a5,s1,a5
    4864:	0007c503          	lbu	a0,0(a5)
    4868:	ffc40413          	addi	s0,s0,-4
    486c:	e89ff0ef          	jal	ra,46f4 <_putchar>
    4870:	ff8414e3          	bne	s0,s8,4858 <bsp_printf+0x148>
    4874:	0340006f          	j	48a8 <bsp_printf+0x198>
    4878:	00c12783          	lw	a5,12(sp)
    487c:	0007c503          	lbu	a0,0(a5)
    4880:	00478713          	addi	a4,a5,4
    4884:	00e12623          	sw	a4,12(sp)
    4888:	e6dff0ef          	jal	ra,46f4 <_putchar>
    488c:	01c0006f          	j	48a8 <bsp_printf+0x198>
    4890:	00c12783          	lw	a5,12(sp)
    4894:	0007a403          	lw	s0,0(a5)
    4898:	00478713          	addi	a4,a5,4
    489c:	00e12623          	sw	a4,12(sp)
    48a0:	00044503          	lbu	a0,0(s0)
    48a4:	00051663          	bnez	a0,48b0 <bsp_printf+0x1a0>
    48a8:	00190913          	addi	s2,s2,1
    48ac:	ed1ff06f          	j	477c <bsp_printf+0x6c>
    48b0:	00140413          	addi	s0,s0,1
    48b4:	e41ff0ef          	jal	ra,46f4 <_putchar>
    48b8:	fe9ff06f          	j	48a0 <bsp_printf+0x190>
    48bc:	00c12783          	lw	a5,12(sp)
    48c0:	0007a483          	lw	s1,0(a5)
    48c4:	00478713          	addi	a4,a5,4
    48c8:	00e12623          	sw	a4,12(sp)
    48cc:	0004d863          	bgez	s1,48dc <bsp_printf+0x1cc>
    48d0:	02d00513          	li	a0,45
    48d4:	e21ff0ef          	jal	ra,46f4 <_putchar>
    48d8:	409004b3          	neg	s1,s1
    48dc:	01010413          	addi	s0,sp,16
    48e0:	00040c13          	mv	s8,s0
    48e4:	00a00713          	li	a4,10
    48e8:	00049e63          	bnez	s1,4904 <bsp_printf+0x1f4>
    48ec:	01840c63          	beq	s0,s8,4904 <bsp_printf+0x1f4>
    48f0:	fff44503          	lbu	a0,-1(s0)
    48f4:	fff40413          	addi	s0,s0,-1
    48f8:	dfdff0ef          	jal	ra,46f4 <_putchar>
    48fc:	ff841ae3          	bne	s0,s8,48f0 <bsp_printf+0x1e0>
    4900:	fa9ff06f          	j	48a8 <bsp_printf+0x198>
    4904:	02e4e7b3          	rem	a5,s1,a4
    4908:	00140413          	addi	s0,s0,1
    490c:	03078793          	addi	a5,a5,48
    4910:	02e4c4b3          	div	s1,s1,a4
    4914:	fef40fa3          	sb	a5,-1(s0)
    4918:	fd1ff06f          	j	48e8 <bsp_printf+0x1d8>
    491c:	00140413          	addi	s0,s0,1
    4920:	dd5ff0ef          	jal	ra,46f4 <_putchar>
    4924:	00044503          	lbu	a0,0(s0)
    4928:	fe051ae3          	bnez	a0,491c <bsp_printf+0x20c>
    492c:	f7dff06f          	j	48a8 <bsp_printf+0x198>
    4930:	00007437          	lui	s0,0x7
    4934:	b6440413          	addi	s0,s0,-1180 # 6b64 <digits+0x14>
    4938:	fedff06f          	j	4924 <bsp_printf+0x214>

0000493c <stop>:
    493c:	00050593          	mv	a1,a0
    4940:	00007537          	lui	a0,0x7
    4944:	ff010113          	addi	sp,sp,-16
    4948:	bd850513          	addi	a0,a0,-1064 # 6bd8 <digits+0x88>
    494c:	00112623          	sw	ra,12(sp)
    4950:	dc1ff0ef          	jal	ra,4710 <bsp_printf>
    4954:	00000013          	nop
    4958:	ffdff06f          	j	4954 <stop+0x18>

0000495c <game_run>:
    495c:	ed010113          	addi	sp,sp,-304
    4960:	f80107b7          	lui	a5,0xf8010
    4964:	12112623          	sw	ra,300(sp)
    4968:	12812423          	sw	s0,296(sp)
    496c:	12912223          	sw	s1,292(sp)
    4970:	13212023          	sw	s2,288(sp)
    4974:	11312e23          	sw	s3,284(sp)
    4978:	11412c23          	sw	s4,280(sp)
    497c:	11512a23          	sw	s5,276(sp)
    4980:	11612823          	sw	s6,272(sp)
    4984:	11712623          	sw	s7,268(sp)
    4988:	11812423          	sw	s8,264(sp)
    498c:	11912223          	sw	s9,260(sp)
    4990:	11a12023          	sw	s10,256(sp)
    4994:	0fb12e23          	sw	s11,252(sp)
    4998:	00a12c23          	sw	a0,24(sp)
    499c:	0ab00713          	li	a4,171
    49a0:	00e7a423          	sw	a4,8(a5) # f8010008 <__freertos_irq_stack_top+0xf7ff5038>
    49a4:	00700713          	li	a4,7
    49a8:	00e7a623          	sw	a4,12(a5)
    49ac:	00200793          	li	a5,2
    49b0:	00b7f663          	bgeu	a5,a1,49bc <game_run+0x60>
    49b4:	00200513          	li	a0,2
    49b8:	f85ff0ef          	jal	ra,493c <stop>
    49bc:	f8102537          	lui	a0,0xf8102
    49c0:	00058993          	mv	s3,a1
    49c4:	c94fd0ef          	jal	ra,1e58 <platform_init>
    49c8:	fe0516e3          	bnez	a0,49b4 <game_run+0x58>
    49cc:	f81027b7          	lui	a5,0xf8102
    49d0:	0087a783          	lw	a5,8(a5) # f8102008 <__freertos_irq_stack_top+0xf80e7038>
    49d4:	00f12e23          	sw	a5,28(sp)
    49d8:	00079663          	bnez	a5,49e4 <game_run+0x88>
    49dc:	00300513          	li	a0,3
    49e0:	fd9ff06f          	j	49b8 <game_run+0x5c>
    49e4:	01812583          	lw	a1,24(sp)
    49e8:	00007537          	lui	a0,0x7
    49ec:	04000793          	li	a5,64
    49f0:	00300893          	li	a7,3
    49f4:	00100813          	li	a6,1
    49f8:	00100713          	li	a4,1
    49fc:	20000693          	li	a3,512
    4a00:	00098613          	mv	a2,s3
    4a04:	bf050513          	addi	a0,a0,-1040 # 6bf0 <digits+0xa0>
    4a08:	00012223          	sw	zero,4(sp)
    4a0c:	00012023          	sw	zero,0(sp)
    4a10:	d01ff0ef          	jal	ra,4710 <bsp_printf>
    4a14:	000084b7          	lui	s1,0x8
    4a18:	013535b7          	lui	a1,0x1353
    4a1c:	f8048513          	addi	a0,s1,-128 # 7f80 <game>
    4a20:	83958593          	addi	a1,a1,-1991 # 1352839 <__freertos_irq_stack_top+0x1337869>
    4a24:	fe8fd0ef          	jal	ra,220c <game_init>
    4a28:	98c18513          	addi	a0,gp,-1652 # 6ed4 <history>
    4a2c:	00910637          	lui	a2,0x910
    4a30:	009005b7          	lui	a1,0x900
    4a34:	e10ff0ef          	jal	ra,4044 <game_visual_init>
    4a38:	f8048593          	addi	a1,s1,-128
    4a3c:	98c18513          	addi	a0,gp,-1652 # 6ed4 <history>
    4a40:	e14ff0ef          	jal	ra,4054 <game_visual_capture>
    4a44:	000087b7          	lui	a5,0x8
    4a48:	f1078493          	addi	s1,a5,-240 # 7f10 <scenes>
    4a4c:	00001937          	lui	s2,0x1
    4a50:	f1078793          	addi	a5,a5,-240
    4a54:	00000a93          	li	s5,0
    4a58:	00810437          	lui	s0,0x810
    4a5c:	08f12423          	sw	a5,136(sp)
    4a60:	00010b37          	lui	s6,0x10
    4a64:	02000b93          	li	s7,32
    4a68:	00009c37          	lui	s8,0x9
    4a6c:	84190a13          	addi	s4,s2,-1983 # 841 <CUSTOM2+0x7e6>
    4a70:	00100713          	li	a4,1
    4a74:	0000c6b7          	lui	a3,0xc
    4a78:	00800637          	lui	a2,0x800
    4a7c:	008005b7          	lui	a1,0x800
    4a80:	00040513          	mv	a0,s0
    4a84:	b4dfe0ef          	jal	ra,35d0 <game_assets_init>
    4a88:	00055a63          	bgez	a0,4a9c <game_run+0x140>
    4a8c:	00400513          	li	a0,4
    4a90:	f29ff06f          	j	49b8 <game_run+0x5c>
    4a94:	00100a93          	li	s5,1
    4a98:	fd9ff06f          	j	4a70 <game_run+0x114>
    4a9c:	00800637          	lui	a2,0x800
    4aa0:	00c50633          	add	a2,a0,a2
    4aa4:	40ab06b3          	sub	a3,s6,a0
    4aa8:	00100713          	li	a4,1
    4aac:	00060593          	mv	a1,a2
    4ab0:	00040513          	mv	a0,s0
    4ab4:	cd8fe0ef          	jal	ra,2f8c <game_hud_assets>
    4ab8:	fc054ae3          	bltz	a0,4a8c <game_run+0x130>
    4abc:	01812783          	lw	a5,24(sp)
    4ac0:	06079263          	bnez	a5,4b24 <game_run+0x1c8>
    4ac4:	40040793          	addi	a5,s0,1024 # 810400 <__freertos_irq_stack_top+0x7f5430>
    4ac8:	00f4ac23          	sw	a5,24(s1)
    4acc:	018407b3          	add	a5,s0,s8
    4ad0:	02f4a023          	sw	a5,32(s1)
    4ad4:	0000c7b7          	lui	a5,0xc
    4ad8:	00f407b3          	add	a5,s0,a5
    4adc:	0084a823          	sw	s0,16(s1)
    4ae0:	0174aa23          	sw	s7,20(s1)
    4ae4:	02f4a223          	sw	a5,36(s1)
    4ae8:	03449623          	sh	s4,44(s1)
    4aec:	020487a3          	sb	zero,47(s1)
    4af0:	00850437          	lui	s0,0x850
    4af4:	03048493          	addi	s1,s1,48
    4af8:	f80a8ee3          	beqz	s5,4a94 <game_run+0x138>
    4afc:	0ff0000f          	fence
    4b00:	0000500f          	.word	0x0000500f
    4b04:	0ff0000f          	fence
    4b08:	003c2637          	lui	a2,0x3c2
    4b0c:	002005b7          	lui	a1,0x200
    4b10:	f8100537          	lui	a0,0xf8100
    4b14:	d5cfc0ef          	jal	ra,1070 <engine_set_window>
    4b18:	02050463          	beqz	a0,4b40 <game_run+0x1e4>
    4b1c:	00500513          	li	a0,5
    4b20:	e99ff06f          	j	49b8 <game_run+0x5c>
    4b24:	ffff87b7          	lui	a5,0xffff8
    4b28:	00378793          	addi	a5,a5,3 # ffff8003 <__freertos_irq_stack_top+0xfffdd033>
    4b2c:	04f41723          	sh	a5,78(s0) # 85004e <__freertos_irq_stack_top+0x83507e>
    4b30:	06f41723          	sh	a5,110(s0)
    4b34:	08f41723          	sh	a5,142(s0)
    4b38:	0af41723          	sh	a5,174(s0)
    4b3c:	f89ff06f          	j	4ac4 <game_run+0x168>
    4b40:	f8100537          	lui	a0,0xf8100
    4b44:	dacfc0ef          	jal	ra,10f0 <engine_begin_frame>
    4b48:	fc051ae3          	bnez	a0,4b1c <game_run+0x1c0>
    4b4c:	09810813          	addi	a6,sp,152
    4b50:	000a0793          	mv	a5,s4
    4b54:	a0090713          	addi	a4,s2,-1536
    4b58:	2d000693          	li	a3,720
    4b5c:	50000613          	li	a2,1280
    4b60:	002005b7          	lui	a1,0x200
    4b64:	f8100537          	lui	a0,0xf8100
    4b68:	fc4fc0ef          	jal	ra,132c <engine_fill_submit>
    4b6c:	fa0518e3          	bnez	a0,4b1c <game_run+0x1c0>
    4b70:	09812403          	lw	s0,152(sp)
    4b74:	0d810613          	addi	a2,sp,216
    4b78:	00040593          	mv	a1,s0
    4b7c:	f8100537          	lui	a0,0xf8100
    4b80:	811fc0ef          	jal	ra,1390 <engine_poll>
    4b84:	00054863          	bltz	a0,4b94 <game_run+0x238>
    4b88:	fe0506e3          	beqz	a0,4b74 <game_run+0x218>
    4b8c:	0d812783          	lw	a5,216(sp)
    4b90:	00078663          	beqz	a5,4b9c <game_run+0x240>
    4b94:	00100513          	li	a0,1
    4b98:	e21ff06f          	j	49b8 <game_run+0x5c>
    4b9c:	000016b7          	lui	a3,0x1
    4ba0:	00000713          	li	a4,0
    4ba4:	a0068693          	addi	a3,a3,-1536 # a00 <CUSTOM2+0x9a5>
    4ba8:	00400637          	lui	a2,0x400
    4bac:	002005b7          	lui	a1,0x200
    4bb0:	f8101537          	lui	a0,0xf8101
    4bb4:	825fc0ef          	jal	ra,13d8 <display_configure>
    4bb8:	00050663          	beqz	a0,4bc4 <game_run+0x268>
    4bbc:	00600513          	li	a0,6
    4bc0:	df9ff06f          	j	49b8 <game_run+0x5c>
    4bc4:	f8101537          	lui	a0,0xf8101
    4bc8:	905fc0ef          	jal	ra,14cc <display_config_poll>
    4bcc:	00055663          	bgez	a0,4bd8 <game_run+0x27c>
    4bd0:	00700513          	li	a0,7
    4bd4:	de5ff06f          	j	49b8 <game_run+0x5c>
    4bd8:	fe0506e3          	beqz	a0,4bc4 <game_run+0x268>
    4bdc:	00890637          	lui	a2,0x890
    4be0:	008005b7          	lui	a1,0x800
    4be4:	f8100537          	lui	a0,0xf8100
    4be8:	cc8fc0ef          	jal	ra,10b0 <engine_set_source_window>
    4bec:	00050663          	beqz	a0,4bf8 <game_run+0x29c>
    4bf0:	00800513          	li	a0,8
    4bf4:	dc5ff06f          	j	49b8 <game_run+0x5c>
    4bf8:	00100693          	li	a3,1
    4bfc:	00100613          	li	a2,1
    4c00:	00100593          	li	a1,1
    4c04:	f8100537          	lui	a0,0xf8100
    4c08:	d10fc0ef          	jal	ra,1118 <engine_cache_configure>
    4c0c:	fe0512e3          	bnez	a0,4bf0 <game_run+0x294>
    4c10:	04000693          	li	a3,64
    4c14:	00804637          	lui	a2,0x804
    4c18:	008005b7          	lui	a1,0x800
    4c1c:	f8100537          	lui	a0,0xf8100
    4c20:	d54fc0ef          	jal	ra,1174 <engine_cache_policy>
    4c24:	fc0516e3          	bnez	a0,4bf0 <game_run+0x294>
    4c28:	10000713          	li	a4,256
    4c2c:	00200693          	li	a3,2
    4c30:	00400613          	li	a2,4
    4c34:	00300593          	li	a1,3
    4c38:	f8102537          	lui	a0,0xf8102
    4c3c:	ad4fd0ef          	jal	ra,1f10 <platform_schedule>
    4c40:	fa0518e3          	bnez	a0,4bf0 <game_run+0x294>
    4c44:	f8102537          	lui	a0,0xf8102
    4c48:	ab8fd0ef          	jal	ra,1f00 <platform_perf_clear>
    4c4c:	f8b0c437          	lui	s0,0xf8b0c
    4c50:	ff842583          	lw	a1,-8(s0) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1028>
    4c54:	01c12603          	lw	a2,28(sp)
    4c58:	0a810513          	addi	a0,sp,168
    4c5c:	a2cfe0ef          	jal	ra,2e88 <game_timer_init>
    4c60:	01c12603          	lw	a2,28(sp)
    4c64:	ff842583          	lw	a1,-8(s0)
    4c68:	0c010513          	addi	a0,sp,192
    4c6c:	a1cfe0ef          	jal	ra,2e88 <game_timer_init>
    4c70:	ff842783          	lw	a5,-8(s0)
    4c74:	46525737          	lui	a4,0x46525
    4c78:	d3570713          	addi	a4,a4,-715 # 46524d35 <__freertos_irq_stack_top+0x46509d65>
    4c7c:	02f12a23          	sw	a5,52(sp)
    4c80:	00a007b7          	lui	a5,0xa00
    4c84:	00e7a023          	sw	a4,0(a5) # a00000 <__freertos_irq_stack_top+0x9e5030>
    4c88:	0e800713          	li	a4,232
    4c8c:	00e7a223          	sw	a4,4(a5)
    4c90:	00001737          	lui	a4,0x1
    4c94:	80070713          	addi	a4,a4,-2048 # 800 <CUSTOM2+0x7a5>
    4c98:	00e7a423          	sw	a4,8(a5)
    4c9c:	01c12703          	lw	a4,28(sp)
    4ca0:	0007a623          	sw	zero,12(a5)
    4ca4:	00b00637          	lui	a2,0xb00
    4ca8:	00e7a823          	sw	a4,16(a5)
    4cac:	50000713          	li	a4,1280
    4cb0:	00e7aa23          	sw	a4,20(a5)
    4cb4:	2d000713          	li	a4,720
    4cb8:	00e7ac23          	sw	a4,24(a5)
    4cbc:	f8101737          	lui	a4,0xf8101
    4cc0:	06872703          	lw	a4,104(a4) # f8101068 <__freertos_irq_stack_top+0xf80e6098>
    4cc4:	000046b7          	lui	a3,0x4
    4cc8:	00e7ae23          	sw	a4,28(a5)
    4ccc:	494e5737          	lui	a4,0x494e5
    4cd0:	00c007b7          	lui	a5,0xc00
    4cd4:	03570713          	addi	a4,a4,53 # 494e5035 <__freertos_irq_stack_top+0x494ca065>
    4cd8:	00e7a023          	sw	a4,0(a5) # c00000 <__freertos_irq_stack_top+0xbe5030>
    4cdc:	01353737          	lui	a4,0x1353
    4ce0:	83970713          	addi	a4,a4,-1991 # 1352839 <__freertos_irq_stack_top+0x1337869>
    4ce4:	00e7a223          	sw	a4,4(a5)
    4ce8:	00010737          	lui	a4,0x10
    4cec:	00e7a423          	sw	a4,8(a5)
    4cf0:	0007a623          	sw	zero,12(a5)
    4cf4:	0007a823          	sw	zero,16(a5)
    4cf8:	03c00713          	li	a4,60
    4cfc:	00e7aa23          	sw	a4,20(a5)
    4d00:	20000713          	li	a4,512
    4d04:	82e1aa23          	sw	a4,-1996(gp) # 6d7c <hud+0xc>
    4d08:	00000793          	li	a5,0
    4d0c:	00279713          	slli	a4,a5,0x2
    4d10:	00c70733          	add	a4,a4,a2
    4d14:	00f72023          	sw	a5,0(a4) # 10000 <game+0x8080>
    4d18:	00178793          	addi	a5,a5,1
    4d1c:	fed798e3          	bne	a5,a3,4d0c <game_run+0x3b0>
    4d20:	01812783          	lw	a5,24(sp)
    4d24:	08012223          	sw	zero,132(sp)
    4d28:	00078663          	beqz	a5,4d34 <game_run+0x3d8>
    4d2c:	00300793          	li	a5,3
    4d30:	08f12223          	sw	a5,132(sp)
    4d34:	01c12703          	lw	a4,28(sp)
    4d38:	03c00793          	li	a5,60
    4d3c:	02012423          	sw	zero,40(sp)
    4d40:	02f757b3          	divu	a5,a4,a5
    4d44:	00008737          	lui	a4,0x8
    4d48:	f8070713          	addi	a4,a4,-128 # 7f80 <game>
    4d4c:	04012823          	sw	zero,80(sp)
    4d50:	04012a23          	sw	zero,84(sp)
    4d54:	04012c23          	sw	zero,88(sp)
    4d58:	04012223          	sw	zero,68(sp)
    4d5c:	02012023          	sw	zero,32(sp)
    4d60:	00000b93          	li	s7,0
    4d64:	02012823          	sw	zero,48(sp)
    4d68:	06012023          	sw	zero,96(sp)
    4d6c:	06012c23          	sw	zero,120(sp)
    4d70:	04012423          	sw	zero,72(sp)
    4d74:	00000c13          	li	s8,0
    4d78:	00000493          	li	s1,0
    4d7c:	00000b13          	li	s6,0
    4d80:	02012623          	sw	zero,44(sp)
    4d84:	04012623          	sw	zero,76(sp)
    4d88:	00000913          	li	s2,0
    4d8c:	04e12e23          	sw	a4,92(sp)
    4d90:	04f12023          	sw	a5,64(sp)
    4d94:	00179793          	slli	a5,a5,0x1
    4d98:	06f12423          	sw	a5,104(sp)
    4d9c:	000e17b7          	lui	a5,0xe1
    4da0:	06f12e23          	sw	a5,124(sp)
    4da4:	fff00793          	li	a5,-1
    4da8:	02f12c23          	sw	a5,56(sp)
    4dac:	00200793          	li	a5,2
    4db0:	06f12a23          	sw	a5,116(sp)
    4db4:	06f12823          	sw	a5,112(sp)
    4db8:	fff00793          	li	a5,-1
    4dbc:	06f12623          	sw	a5,108(sp)
    4dc0:	06f12223          	sw	a5,100(sp)
    4dc4:	0001a7b7          	lui	a5,0x1a
    4dc8:	f8078a13          	addi	s4,a5,-128 # 19f80 <game+0x12000>
    4dcc:	f8078d93          	addi	s11,a5,-128
    4dd0:	f8b0c7b7          	lui	a5,0xf8b0c
    4dd4:	09c10593          	addi	a1,sp,156
    4dd8:	f8102537          	lui	a0,0xf8102
    4ddc:	ff87ac83          	lw	s9,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1028>
    4de0:	8a8fd0ef          	jal	ra,1e88 <platform_input>
    4de4:	09c12783          	lw	a5,156(sp)
    4de8:	02012703          	lw	a4,32(sp)
    4dec:	00000613          	li	a2,0
    4df0:	02f12e23          	sw	a5,60(sp)
    4df4:	0a012783          	lw	a5,160(sp)
    4df8:	000c8593          	mv	a1,s9
    4dfc:	0a810513          	addi	a0,sp,168
    4e00:	00f767b3          	or	a5,a4,a5
    4e04:	02f12023          	sw	a5,32(sp)
    4e08:	04412703          	lw	a4,68(sp)
    4e0c:	0a412783          	lw	a5,164(sp)
    4e10:	00f767b3          	or	a5,a4,a5
    4e14:	04f12223          	sw	a5,68(sp)
    4e18:	890fe0ef          	jal	ra,2ea8 <game_timer_due>
    4e1c:	02c12783          	lw	a5,44(sp)
    4e20:	00a78433          	add	s0,a5,a0
    4e24:	00100793          	li	a5,1
    4e28:	04f99c63          	bne	s3,a5,4e80 <game_run+0x524>
    4e2c:	00000613          	li	a2,0
    4e30:	000c8593          	mv	a1,s9
    4e34:	0c010513          	addi	a0,sp,192
    4e38:	870fe0ef          	jal	ra,2ea8 <game_timer_due>
    4e3c:	02051e63          	bnez	a0,4e78 <game_run+0x51c>
    4e40:	2e89ea63          	bltu	s3,s0,5134 <game_run+0x7d8>
    4e44:	040da703          	lw	a4,64(s11)
    4e48:	000107b7          	lui	a5,0x10
    4e4c:	04f77263          	bgeu	a4,a5,4e90 <game_run+0x534>
    4e50:	02012783          	lw	a5,32(sp)
    4e54:	1807f793          	andi	a5,a5,384
    4e58:	02079c63          	bnez	a5,4e90 <game_run+0x534>
    4e5c:	00803433          	snez	s0,s0
    4e60:	040c1063          	bnez	s8,4ea0 <game_run+0x544>
    4e64:	00000c93          	li	s9,0
    4e68:	5a00006f          	j	5408 <game_run+0xaac>
    4e6c:	00000493          	li	s1,0
    4e70:	00040c13          	mv	s8,s0
    4e74:	f5dff06f          	j	4dd0 <game_run+0x474>
    4e78:	00100913          	li	s2,1
    4e7c:	fc5ff06f          	j	4e40 <game_run+0x4e4>
    4e80:	00200793          	li	a5,2
    4e84:	00f99663          	bne	s3,a5,4e90 <game_run+0x534>
    4e88:	01812783          	lw	a5,24(sp)
    4e8c:	00078663          	beqz	a5,4e98 <game_run+0x53c>
    4e90:	fc0408e3          	beqz	s0,4e60 <game_run+0x504>
    4e94:	2a00006f          	j	5134 <game_run+0x7d8>
    4e98:	040c0c63          	beqz	s8,4ef0 <game_run+0x594>
    4e9c:	28041c63          	bnez	s0,5134 <game_run+0x7d8>
    4ea0:	00008c37          	lui	s8,0x8
    4ea4:	f70c0793          	addi	a5,s8,-144 # 7f70 <slots>
    4ea8:	003b1713          	slli	a4,s6,0x3
    4eac:	00e787b3          	add	a5,a5,a4
    4eb0:	0007a583          	lw	a1,0(a5) # 10000 <game+0x8080>
    4eb4:	04812783          	lw	a5,72(sp)
    4eb8:	f70c0c13          	addi	s8,s8,-144
    4ebc:	5a079a63          	bnez	a5,5470 <game_run+0xb14>
    4ec0:	03012783          	lw	a5,48(sp)
    4ec4:	0c012c23          	sw	zero,216(sp)
    4ec8:	4c079463          	bnez	a5,5390 <game_run+0xa34>
    4ecc:	0d810613          	addi	a2,sp,216
    4ed0:	f8100537          	lui	a0,0xf8100
    4ed4:	cbcfc0ef          	jal	ra,1390 <engine_poll>
    4ed8:	00054863          	bltz	a0,4ee8 <game_run+0x58c>
    4edc:	58050663          	beqz	a0,5468 <game_run+0xb0c>
    4ee0:	0d812783          	lw	a5,216(sp)
    4ee4:	3e078263          	beqz	a5,52c8 <game_run+0x96c>
    4ee8:	00900513          	li	a0,9
    4eec:	acdff06f          	j	49b8 <game_run+0x5c>
    4ef0:	1e048863          	beqz	s1,50e0 <game_run+0x784>
    4ef4:	24041063          	bnez	s0,5134 <game_run+0x7d8>
    4ef8:	02012623          	sw	zero,44(sp)
    4efc:	00000c93          	li	s9,0
    4f00:	00cda783          	lw	a5,12(s11)
    4f04:	06c12703          	lw	a4,108(sp)
    4f08:	72e78a63          	beq	a5,a4,563c <game_run+0xce0>
    4f0c:	00100793          	li	a5,1
    4f10:	74f99c63          	bne	s3,a5,5668 <game_run+0xd0c>
    4f14:	74090463          	beqz	s2,565c <game_run+0xd00>
    4f18:	9941a703          	lw	a4,-1644(gp) # 6edc <history+0x8>
    4f1c:	00200793          	li	a5,2
    4f20:	52f70263          	beq	a4,a5,5444 <game_run+0xae8>
    4f24:	74049663          	bnez	s1,5670 <game_run+0xd14>
    4f28:	04c12783          	lw	a5,76(sp)
    4f2c:	0017fb93          	andi	s7,a5,1
    4f30:	00040463          	beqz	s0,4f38 <game_run+0x5dc>
    4f34:	001b4b93          	xori	s7,s6,1
    4f38:	0e800793          	li	a5,232
    4f3c:	02fb87b3          	mul	a5,s7,a5
    4f40:	00008d37          	lui	s10,0x8
    4f44:	d40d0713          	addi	a4,s10,-704 # 7d40 <records>
    4f48:	0e800693          	li	a3,232
    4f4c:	d40d0d13          	addi	s10,s10,-704
    4f50:	00e787b3          	add	a5,a5,a4
    4f54:	00000713          	li	a4,0
    4f58:	00e78633          	add	a2,a5,a4
    4f5c:	00060023          	sb	zero,0(a2) # b00000 <__freertos_irq_stack_top+0xae5030>
    4f60:	00170713          	addi	a4,a4,1
    4f64:	fed71ae3          	bne	a4,a3,4f58 <game_run+0x5fc>
    4f68:	03000793          	li	a5,48
    4f6c:	02fb87b3          	mul	a5,s7,a5
    4f70:	08812703          	lw	a4,136(sp)
    4f74:	00f707b3          	add	a5,a4,a5
    4f78:	0107a703          	lw	a4,16(a5)
    4f7c:	0187ac03          	lw	s8,24(a5)
    4f80:	f8b0c7b7          	lui	a5,0xf8b0c
    4f84:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1028>
    4f88:	02e12e23          	sw	a4,60(sp)
    4f8c:	08f12023          	sw	a5,128(sp)
    4f90:	01812783          	lw	a5,24(sp)
    4f94:	74078c63          	beqz	a5,56ec <game_run+0xd90>
    4f98:	008a2603          	lw	a2,8(s4)
    4f9c:	00300593          	li	a1,3
    4fa0:	00000793          	li	a5,0
    4fa4:	02b605b3          	mul	a1,a2,a1
    4fa8:	02500f13          	li	t5,37
    4fac:	00161613          	slli	a2,a2,0x1
    4fb0:	3b000e93          	li	t4,944
    4fb4:	03d00e13          	li	t3,61
    4fb8:	2c000313          	li	t1,704
    4fbc:	08000893          	li	a7,128
    4fc0:	20000513          	li	a0,512
    4fc4:	00479713          	slli	a4,a5,0x4
    4fc8:	00ec0733          	add	a4,s8,a4
    4fcc:	03e786b3          	mul	a3,a5,t5
    4fd0:	00f72423          	sw	a5,8(a4)
    4fd4:	00f72623          	sw	a5,12(a4)
    4fd8:	01171323          	sh	a7,6(a4)
    4fdc:	00b686b3          	add	a3,a3,a1
    4fe0:	03d6f6b3          	remu	a3,a3,t4
    4fe4:	00d71023          	sh	a3,0(a4)
    4fe8:	03c786b3          	mul	a3,a5,t3
    4fec:	00c686b3          	add	a3,a3,a2
    4ff0:	0266f6b3          	remu	a3,a3,t1
    4ff4:	00d71123          	sh	a3,2(a4)
    4ff8:	0037f693          	andi	a3,a5,3
    4ffc:	00268693          	addi	a3,a3,2 # 4002 <game_export+0x4d6>
    5000:	00d71223          	sh	a3,4(a4)
    5004:	00178793          	addi	a5,a5,1
    5008:	faa79ee3          	bne	a5,a0,4fc4 <game_run+0x668>
    500c:	00002737          	lui	a4,0x2
    5010:	014006b7          	lui	a3,0x1400
    5014:	00ec0733          	add	a4,s8,a4
    5018:	3e868693          	addi	a3,a3,1000 # 14003e8 <__freertos_irq_stack_top+0x13e5418>
    501c:	00d72023          	sw	a3,0(a4) # 2000 <frame_budget_observe+0x38>
    5020:	00ff06b7          	lui	a3,0xff0
    5024:	01968693          	addi	a3,a3,25 # ff0019 <__freertos_irq_stack_top+0xfd5049>
    5028:	00d72223          	sw	a3,4(a4)
    502c:	ff0006b7          	lui	a3,0xff000
    5030:	06168693          	addi	a3,a3,97 # ff000061 <__freertos_irq_stack_top+0xfefe5091>
    5034:	00f72423          	sw	a5,8(a4)
    5038:	00d72623          	sw	a3,12(a4)
    503c:	20000493          	li	s1,512
    5040:	20100613          	li	a2,513
    5044:	00007537          	lui	a0,0x7
    5048:	d7050713          	addi	a4,a0,-656 # 6d70 <hud>
    504c:	000016b7          	lui	a3,0x1
    5050:	00f72623          	sw	a5,12(a4)
    5054:	87268693          	addi	a3,a3,-1934 # 872 <CUSTOM2+0x817>
    5058:	00100713          	li	a4,1
    505c:	000c0593          	mv	a1,s8
    5060:	d7050513          	addi	a0,a0,-656
    5064:	b20fe0ef          	jal	ra,3384 <game_hud_export>
    5068:	02a12223          	sw	a0,36(sp)
    506c:	6a054863          	bltz	a0,571c <game_run+0xdc0>
    5070:	0e800793          	li	a5,232
    5074:	02fb87b3          	mul	a5,s7,a5
    5078:	08412703          	lw	a4,132(sp)
    507c:	00200693          	li	a3,2
    5080:	00fd07b3          	add	a5,s10,a5
    5084:	00e7a423          	sw	a4,8(a5)
    5088:	08012783          	lw	a5,128(sp)
    508c:	03412703          	lw	a4,52(sp)
    5090:	40e788b3          	sub	a7,a5,a4
    5094:	98c18793          	addi	a5,gp,-1652 # 6ed4 <history>
    5098:	0087a783          	lw	a5,8(a5)
    509c:	98c18713          	addi	a4,gp,-1652 # 6ed4 <history>
    50a0:	68d79263          	bne	a5,a3,5724 <game_run+0xdc8>
    50a4:	00100693          	li	a3,1
    50a8:	68d99263          	bne	s3,a3,572c <game_run+0xdd0>
    50ac:	00472603          	lw	a2,4(a4)
    50b0:	00072683          	lw	a3,0(a4)
    50b4:	00462603          	lw	a2,4(a2)
    50b8:	0046a683          	lw	a3,4(a3)
    50bc:	40d60633          	sub	a2,a2,a3
    50c0:	00f60463          	beq	a2,a5,50c8 <game_run+0x76c>
    50c4:	00100613          	li	a2,1
    50c8:	04012783          	lw	a5,64(sp)
    50cc:	02f607b3          	mul	a5,a2,a5
    50d0:	0117b7b3          	sltu	a5,a5,a7
    50d4:	0017c793          	xori	a5,a5,1
    50d8:	00000513          	li	a0,0
    50dc:	6ac0006f          	j	5788 <game_run+0xe2c>
    50e0:	1a0400e3          	beqz	s0,5a80 <game_run+0x1124>
    50e4:	9941a783          	lw	a5,-1644(gp) # 6edc <history+0x8>
    50e8:	05379663          	bne	a5,s3,5134 <game_run+0x7d8>
    50ec:	0001a7b7          	lui	a5,0x1a
    50f0:	f8078793          	addi	a5,a5,-128 # 19f80 <game+0x12000>
    50f4:	0407a683          	lw	a3,64(a5)
    50f8:	00010737          	lui	a4,0x10
    50fc:	02e6fc63          	bgeu	a3,a4,5134 <game_run+0x7d8>
    5100:	0087a783          	lw	a5,8(a5)
    5104:	03812703          	lw	a4,56(sp)
    5108:	02e78663          	beq	a5,a4,5134 <game_run+0x7d8>
    510c:	03412783          	lw	a5,52(sp)
    5110:	40fc8cb3          	sub	s9,s9,a5
    5114:	06812783          	lw	a5,104(sp)
    5118:	0197ee63          	bltu	a5,s9,5134 <game_run+0x7d8>
    511c:	04012603          	lw	a2,64(sp)
    5120:	07c12583          	lw	a1,124(sp)
    5124:	97818513          	addi	a0,gp,-1672 # 6ec0 <budget>
    5128:	fe9fc0ef          	jal	ra,2110 <frame_budget_fits>
    512c:	00100c93          	li	s9,1
    5130:	14051ae3          	bnez	a0,5a84 <game_run+0x1128>
    5134:	00004d37          	lui	s10,0x4
    5138:	1600006f          	j	5298 <game_run+0x93c>
    513c:	01812783          	lw	a5,24(sp)
    5140:	03c12583          	lw	a1,60(sp)
    5144:	02078663          	beqz	a5,5170 <game_run+0x814>
    5148:	008a2503          	lw	a0,8(s4)
    514c:	bfcfe0ef          	jal	ra,3548 <game_demo_input>
    5150:	010a2783          	lw	a5,16(s4)
    5154:	00050593          	mv	a1,a0
    5158:	fff7c713          	not	a4,a5
    515c:	00a77733          	and	a4,a4,a0
    5160:	02e12023          	sw	a4,32(sp)
    5164:	fff54713          	not	a4,a0
    5168:	00f777b3          	and	a5,a4,a5
    516c:	04f12223          	sw	a5,68(sp)
    5170:	02812703          	lw	a4,40(sp)
    5174:	000107b7          	lui	a5,0x10
    5178:	14f77063          	bgeu	a4,a5,52b8 <game_run+0x95c>
    517c:	02812603          	lw	a2,40(sp)
    5180:	00470793          	addi	a5,a4,4 # 10004 <game+0x8084>
    5184:	00479693          	slli	a3,a5,0x4
    5188:	00c00737          	lui	a4,0xc00
    518c:	00479793          	slli	a5,a5,0x4
    5190:	00d706b3          	add	a3,a4,a3
    5194:	00478793          	addi	a5,a5,4 # 10004 <game+0x8084>
    5198:	00c6a023          	sw	a2,0(a3)
    519c:	00f706b3          	add	a3,a4,a5
    51a0:	02012603          	lw	a2,32(sp)
    51a4:	00b6a023          	sw	a1,0(a3)
    51a8:	00478693          	addi	a3,a5,4
    51ac:	00d706b3          	add	a3,a4,a3
    51b0:	00c6a023          	sw	a2,0(a3)
    51b4:	04412683          	lw	a3,68(sp)
    51b8:	00878793          	addi	a5,a5,8
    51bc:	00f707b3          	add	a5,a4,a5
    51c0:	00d7a023          	sw	a3,0(a5)
    51c4:	0330000f          	fence	rw,rw
    51c8:	02812783          	lw	a5,40(sp)
    51cc:	00178793          	addi	a5,a5,1
    51d0:	02f12423          	sw	a5,40(sp)
    51d4:	00f72623          	sw	a5,12(a4) # c0000c <__freertos_irq_stack_top+0xbe503c>
    51d8:	042a4783          	lbu	a5,66(s4)
    51dc:	02012603          	lw	a2,32(sp)
    51e0:	05c12503          	lw	a0,92(sp)
    51e4:	0d810713          	addi	a4,sp,216
    51e8:	62cd0693          	addi	a3,s10,1580 # 462c <now>
    51ec:	02f12223          	sw	a5,36(sp)
    51f0:	d7cfd0ef          	jal	ra,276c <game_step_events>
    51f4:	05812703          	lw	a4,88(sp)
    51f8:	0d812783          	lw	a5,216(sp)
    51fc:	00f707b3          	add	a5,a4,a5
    5200:	04f12c23          	sw	a5,88(sp)
    5204:	05412703          	lw	a4,84(sp)
    5208:	0dc12783          	lw	a5,220(sp)
    520c:	00f707b3          	add	a5,a4,a5
    5210:	04f12a23          	sw	a5,84(sp)
    5214:	05012703          	lw	a4,80(sp)
    5218:	0e012783          	lw	a5,224(sp)
    521c:	00f707b3          	add	a5,a4,a5
    5220:	04f12823          	sw	a5,80(sp)
    5224:	00100793          	li	a5,1
    5228:	00f98863          	beq	s3,a5,5238 <game_run+0x8dc>
    522c:	05c12583          	lw	a1,92(sp)
    5230:	98c18513          	addi	a0,gp,-1652 # 6ed4 <history>
    5234:	e21fe0ef          	jal	ra,4054 <game_visual_capture>
    5238:	f8b0c7b7          	lui	a5,0xf8b0c
    523c:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1028>
    5240:	02412703          	lw	a4,36(sp)
    5244:	02f12a23          	sw	a5,52(sp)
    5248:	042a4783          	lbu	a5,66(s4)
    524c:	00e79a63          	bne	a5,a4,5260 <game_run+0x904>
    5250:	02012783          	lw	a5,32(sp)
    5254:	fff40413          	addi	s0,s0,-1
    5258:	1007f793          	andi	a5,a5,256
    525c:	02078a63          	beqz	a5,5290 <game_run+0x934>
    5260:	03412583          	lw	a1,52(sp)
    5264:	00100613          	li	a2,1
    5268:	0a810513          	addi	a0,sp,168
    526c:	c3dfd0ef          	jal	ra,2ea8 <game_timer_due>
    5270:	03412583          	lw	a1,52(sp)
    5274:	00100613          	li	a2,1
    5278:	0c010513          	addi	a0,sp,192
    527c:	c2dfd0ef          	jal	ra,2ea8 <game_timer_due>
    5280:	98c18793          	addi	a5,gp,-1652 # 6ed4 <history>
    5284:	0007a423          	sw	zero,8(a5)
    5288:	00000413          	li	s0,0
    528c:	00000913          	li	s2,0
    5290:	04012223          	sw	zero,68(sp)
    5294:	02012023          	sw	zero,32(sp)
    5298:	ea0412e3          	bnez	s0,513c <game_run+0x7e0>
    529c:	00100793          	li	a5,1
    52a0:	bcf990e3          	bne	s3,a5,4e60 <game_run+0x504>
    52a4:	000085b7          	lui	a1,0x8
    52a8:	f8058593          	addi	a1,a1,-128 # 7f80 <game>
    52ac:	98c18513          	addi	a0,gp,-1652 # 6ed4 <history>
    52b0:	da5fe0ef          	jal	ra,4054 <game_visual_capture>
    52b4:	badff06f          	j	4e60 <game_run+0x504>
    52b8:	00c007b7          	lui	a5,0xc00
    52bc:	00100713          	li	a4,1
    52c0:	00e7a823          	sw	a4,16(a5) # c00010 <__freertos_irq_stack_top+0xbe5040>
    52c4:	f15ff06f          	j	51d8 <game_run+0x87c>
    52c8:	f8b0c7b7          	lui	a5,0xf8b0c
    52cc:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1028>
    52d0:	00007d37          	lui	s10,0x7
    52d4:	da0d0593          	addi	a1,s10,-608 # 6da0 <after>
    52d8:	f8102537          	lui	a0,0xf8102
    52dc:	06f12023          	sw	a5,96(sp)
    52e0:	bd1fc0ef          	jal	ra,1eb0 <platform_snapshot>
    52e4:	06012783          	lw	a5,96(sp)
    52e8:	07812703          	lw	a4,120(sp)
    52ec:	00008cb7          	lui	s9,0x8
    52f0:	40e78633          	sub	a2,a5,a4
    52f4:	0e800713          	li	a4,232
    52f8:	02eb0733          	mul	a4,s6,a4
    52fc:	d40c8793          	addi	a5,s9,-704 # 7d40 <records>
    5300:	da0d0d13          	addi	s10,s10,-608
    5304:	d40c8c93          	addi	s9,s9,-704
    5308:	8e818813          	addi	a6,gp,-1816 # 6e30 <before>
    530c:	09000593          	li	a1,144
    5310:	00e787b3          	add	a5,a5,a4
    5314:	02c7a623          	sw	a2,44(a5)
    5318:	01000713          	li	a4,16
    531c:	01a706b3          	add	a3,a4,s10
    5320:	01070533          	add	a0,a4,a6
    5324:	0006a683          	lw	a3,0(a3)
    5328:	00052503          	lw	a0,0(a0) # f8102000 <__freertos_irq_stack_top+0xf80e7030>
    532c:	00470713          	addi	a4,a4,4
    5330:	00478793          	addi	a5,a5,4
    5334:	40a686b3          	sub	a3,a3,a0
    5338:	04d7aa23          	sw	a3,84(a5)
    533c:	feb710e3          	bne	a4,a1,531c <game_run+0x9c0>
    5340:	0e800793          	li	a5,232
    5344:	02fb07b3          	mul	a5,s6,a5
    5348:	97818513          	addi	a0,gp,-1672 # 6ec0 <budget>
    534c:	00fc8cb3          	add	s9,s9,a5
    5350:	034ca683          	lw	a3,52(s9)
    5354:	014ca583          	lw	a1,20(s9)
    5358:	c71fc0ef          	jal	ra,1fc8 <frame_budget_observe>
    535c:	003b1593          	slli	a1,s6,0x3
    5360:	0d810613          	addi	a2,sp,216
    5364:	00bc05b3          	add	a1,s8,a1
    5368:	f8100537          	lui	a0,0xf8100
    536c:	e5cfc0ef          	jal	ra,19c8 <engine_scene_reclaim>
    5370:	00100793          	li	a5,1
    5374:	00f51663          	bne	a0,a5,5380 <game_run+0xa24>
    5378:	0d812783          	lw	a5,216(sp)
    537c:	00078663          	beqz	a5,5388 <game_run+0xa2c>
    5380:	00a00513          	li	a0,10
    5384:	e34ff06f          	j	49b8 <game_run+0x5c>
    5388:	014ca783          	lw	a5,20(s9)
    538c:	06f12e23          	sw	a5,124(sp)
    5390:	0e800713          	li	a4,232
    5394:	02eb0733          	mul	a4,s6,a4
    5398:	003b1793          	slli	a5,s6,0x3
    539c:	00fc0c33          	add	s8,s8,a5
    53a0:	000087b7          	lui	a5,0x8
    53a4:	d4078793          	addi	a5,a5,-704 # 7d40 <records>
    53a8:	000c2603          	lw	a2,0(s8)
    53ac:	f81005b7          	lui	a1,0xf8100
    53b0:	f8101537          	lui	a0,0xf8101
    53b4:	00e787b3          	add	a5,a5,a4
    53b8:	0087a683          	lw	a3,8(a5)
    53bc:	0007a783          	lw	a5,0(a5)
    53c0:	01e69693          	slli	a3,a3,0x1e
    53c4:	00279793          	slli	a5,a5,0x2
    53c8:	0027d793          	srli	a5,a5,0x2
    53cc:	00f6e6b3          	or	a3,a3,a5
    53d0:	9ecfc0ef          	jal	ra,15bc <display_publish>
    53d4:	00150713          	addi	a4,a0,1 # f8101001 <__freertos_irq_stack_top+0xf80e6031>
    53d8:	00100793          	li	a5,1
    53dc:	00e7f663          	bgeu	a5,a4,53e8 <game_run+0xa8c>
    53e0:	00b00513          	li	a0,11
    53e4:	dd4ff06f          	j	49b8 <game_run+0x5c>
    53e8:	00153793          	seqz	a5,a0
    53ec:	02f12823          	sw	a5,48(sp)
    53f0:	000a8793          	mv	a5,s5
    53f4:	03012703          	lw	a4,48(sp)
    53f8:	00000c93          	li	s9,0
    53fc:	02f12823          	sw	a5,48(sp)
    5400:	04e12423          	sw	a4,72(sp)
    5404:	000a8c13          	mv	s8,s5
    5408:	01812783          	lw	a5,24(sp)
    540c:	66078e63          	beqz	a5,5a88 <game_run+0x112c>
    5410:	06412783          	lw	a5,100(sp)
    5414:	008da703          	lw	a4,8(s11)
    5418:	02812623          	sw	s0,44(sp)
    541c:	000c0413          	mv	s0,s8
    5420:	40f70733          	sub	a4,a4,a5
    5424:	00090793          	mv	a5,s2
    5428:	00e03933          	snez	s2,a4
    542c:	00100713          	li	a4,1
    5430:	28e99863          	bne	s3,a4,56c0 <game_run+0xd64>
    5434:	28078263          	beqz	a5,56b8 <game_run+0xd5c>
    5438:	9941a683          	lw	a3,-1644(gp) # 6edc <history+0x8>
    543c:	00200713          	li	a4,2
    5440:	26e69663          	bne	a3,a4,56ac <game_run+0xd50>
    5444:	040da703          	lw	a4,64(s11)
    5448:	000107b7          	lui	a5,0x10
    544c:	acf76ce3          	bltu	a4,a5,4f24 <game_run+0x5c8>
    5450:	22049063          	bnez	s1,5670 <game_run+0xd14>
    5454:	000a8793          	mv	a5,s5
    5458:	ac0918e3          	bnez	s2,4f28 <game_run+0x5cc>
    545c:	00078493          	mv	s1,a5
    5460:	00000793          	li	a5,0
    5464:	6080006f          	j	5a6c <game_run+0x1110>
    5468:	00000793          	li	a5,0
    546c:	f89ff06f          	j	53f4 <game_run+0xa98>
    5470:	0d810613          	addi	a2,sp,216
    5474:	f8101537          	lui	a0,0xf8101
    5478:	f8101d37          	lui	s10,0xf8101
    547c:	9f8fc0ef          	jal	ra,1674 <display_poll>
    5480:	00055663          	bgez	a0,548c <game_run+0xb30>
    5484:	00c00513          	li	a0,12
    5488:	d30ff06f          	j	49b8 <game_run+0x5c>
    548c:	1a050263          	beqz	a0,5630 <game_run+0xcd4>
    5490:	0e800c13          	li	s8,232
    5494:	038b0c33          	mul	s8,s6,s8
    5498:	00008cb7          	lui	s9,0x8
    549c:	d40c8793          	addi	a5,s9,-704 # 7d40 <records>
    54a0:	06012703          	lw	a4,96(sp)
    54a4:	0dc12683          	lw	a3,220(sp)
    54a8:	01c12603          	lw	a2,28(sp)
    54ac:	00007537          	lui	a0,0x7
    54b0:	d7050513          	addi	a0,a0,-656 # 6d70 <hud>
    54b4:	00fc0c33          	add	s8,s8,a5
    54b8:	f8b0c7b7          	lui	a5,0xf8b0c
    54bc:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1028>
    54c0:	000c0593          	mv	a1,s8
    54c4:	40e787b3          	sub	a5,a5,a4
    54c8:	02fc2823          	sw	a5,48(s8)
    54cc:	0e012703          	lw	a4,224(sp)
    54d0:	0e412783          	lw	a5,228(sp)
    54d4:	0cec2c23          	sw	a4,216(s8)
    54d8:	0cfc2e23          	sw	a5,220(s8)
    54dc:	0e812703          	lw	a4,232(sp)
    54e0:	0ec12783          	lw	a5,236(sp)
    54e4:	0eec2023          	sw	a4,224(s8)
    54e8:	0efc2223          	sw	a5,228(s8)
    54ec:	058d2783          	lw	a5,88(s10) # f8101058 <__freertos_irq_stack_top+0xf80e6088>
    54f0:	04fc2623          	sw	a5,76(s8)
    54f4:	05cd2783          	lw	a5,92(s10)
    54f8:	04fc2823          	sw	a5,80(s8)
    54fc:	060d2783          	lw	a5,96(s10)
    5500:	04fc2a23          	sw	a5,84(s8)
    5504:	d11fd0ef          	jal	ra,3214 <game_hud_observe>
    5508:	018c2683          	lw	a3,24(s8)
    550c:	024c2783          	lw	a5,36(s8)
    5510:	02cc2503          	lw	a0,44(s8)
    5514:	038c2603          	lw	a2,56(s8)
    5518:	00f687b3          	add	a5,a3,a5
    551c:	00d7b733          	sltu	a4,a5,a3
    5520:	028c2683          	lw	a3,40(s8)
    5524:	00d786b3          	add	a3,a5,a3
    5528:	00f6b5b3          	sltu	a1,a3,a5
    552c:	00a68833          	add	a6,a3,a0
    5530:	00e58733          	add	a4,a1,a4
    5534:	00d836b3          	sltu	a3,a6,a3
    5538:	00e686b3          	add	a3,a3,a4
    553c:	00100593          	li	a1,1
    5540:	d40c8713          	addi	a4,s9,-704
    5544:	00069663          	bnez	a3,5550 <game_run+0xbf4>
    5548:	01066463          	bltu	a2,a6,5550 <game_run+0xbf4>
    554c:	00000593          	li	a1,0
    5550:	0e800693          	li	a3,232
    5554:	02db06b3          	mul	a3,s6,a3
    5558:	02bc2e23          	sw	a1,60(s8)
    555c:	00f637b3          	sltu	a5,a2,a5
    5560:	00d706b3          	add	a3,a4,a3
    5564:	06c6a803          	lw	a6,108(a3)
    5568:	0606a583          	lw	a1,96(a3)
    556c:	04f6a023          	sw	a5,64(a3)
    5570:	010585b3          	add	a1,a1,a6
    5574:	0686a803          	lw	a6,104(a3)
    5578:	010585b3          	add	a1,a1,a6
    557c:	0706a803          	lw	a6,112(a3)
    5580:	010585b3          	add	a1,a1,a6
    5584:	00155813          	srli	a6,a0,0x1
    5588:	00b87663          	bgeu	a6,a1,5594 <game_run+0xc38>
    558c:	0027e793          	ori	a5,a5,2
    5590:	04f6a023          	sw	a5,64(a3)
    5594:	00a67e63          	bgeu	a2,a0,55b0 <game_run+0xc54>
    5598:	0e800793          	li	a5,232
    559c:	02fb07b3          	mul	a5,s6,a5
    55a0:	00f707b3          	add	a5,a4,a5
    55a4:	0407a683          	lw	a3,64(a5)
    55a8:	0046e693          	ori	a3,a3,4
    55ac:	04d7a023          	sw	a3,64(a5)
    55b0:	0e800793          	li	a5,232
    55b4:	02fb07b3          	mul	a5,s6,a5
    55b8:	00f707b3          	add	a5,a4,a5
    55bc:	0307a683          	lw	a3,48(a5)
    55c0:	00d67863          	bgeu	a2,a3,55d0 <game_run+0xc74>
    55c4:	0407a683          	lw	a3,64(a5)
    55c8:	0086e693          	ori	a3,a3,8
    55cc:	04d7a023          	sw	a3,64(a5)
    55d0:	0e800693          	li	a3,232
    55d4:	02db07b3          	mul	a5,s6,a3
    55d8:	00a00637          	lui	a2,0xa00
    55dc:	04060593          	addi	a1,a2,64 # a00040 <__freertos_irq_stack_top+0x9e5070>
    55e0:	00f707b3          	add	a5,a4,a5
    55e4:	0007a783          	lw	a5,0(a5)
    55e8:	fff78793          	addi	a5,a5,-1
    55ec:	7ff7f793          	andi	a5,a5,2047
    55f0:	02d787b3          	mul	a5,a5,a3
    55f4:	00000693          	li	a3,0
    55f8:	00b787b3          	add	a5,a5,a1
    55fc:	0e800593          	li	a1,232
    5600:	00dc0833          	add	a6,s8,a3
    5604:	00084803          	lbu	a6,0(a6)
    5608:	00d78533          	add	a0,a5,a3
    560c:	00168693          	addi	a3,a3,1
    5610:	01050023          	sb	a6,0(a0)
    5614:	feb696e3          	bne	a3,a1,5600 <game_run+0xca4>
    5618:	0330000f          	fence	rw,rw
    561c:	02db06b3          	mul	a3,s6,a3
    5620:	00d70733          	add	a4,a4,a3
    5624:	00072783          	lw	a5,0(a4)
    5628:	00f62623          	sw	a5,12(a2)
    562c:	04012423          	sw	zero,72(sp)
    5630:	04812c03          	lw	s8,72(sp)
    5634:	00000c93          	li	s9,0
    5638:	dd1ff06f          	j	5408 <game_run+0xaac>
    563c:	042dc783          	lbu	a5,66(s11)
    5640:	07012703          	lw	a4,112(sp)
    5644:	8ce794e3          	bne	a5,a4,4f0c <game_run+0x5b0>
    5648:	07412783          	lw	a5,116(sp)
    564c:	043dc703          	lbu	a4,67(s11)
    5650:	40f70733          	sub	a4,a4,a5
    5654:	00090793          	mv	a5,s2
    5658:	dd1ff06f          	j	5428 <game_run+0xacc>
    565c:	08048063          	beqz	s1,56dc <game_run+0xd80>
    5660:	00000493          	li	s1,0
    5664:	00c0006f          	j	5670 <game_run+0xd14>
    5668:	06048e63          	beqz	s1,56e4 <game_run+0xd88>
    566c:	00090493          	mv	s1,s2
    5670:	00040793          	mv	a5,s0
    5674:	3e041c63          	bnez	s0,5a6c <game_run+0x1110>
    5678:	03000913          	li	s2,48
    567c:	032b8933          	mul	s2,s7,s2
    5680:	08812783          	lw	a5,136(sp)
    5684:	f81005b7          	lui	a1,0xf8100
    5688:	f8101537          	lui	a0,0xf8101
    568c:	01278933          	add	s2,a5,s2
    5690:	00090613          	mv	a2,s2
    5694:	eb5fb0ef          	jal	ra,1548 <display_acquire_back>
    5698:	00150713          	addi	a4,a0,1 # f8101001 <__freertos_irq_stack_top+0xf80e6031>
    569c:	00100793          	li	a5,1
    56a0:	32e7fe63          	bgeu	a5,a4,59dc <game_run+0x1080>
    56a4:	00f00513          	li	a0,15
    56a8:	b10ff06f          	j	49b8 <game_run+0x5c>
    56ac:	fc0492e3          	bnez	s1,5670 <game_run+0xd14>
    56b0:	da0906e3          	beqz	s2,545c <game_run+0xb00>
    56b4:	875ff06f          	j	4f28 <game_run+0x5cc>
    56b8:	fa0494e3          	bnez	s1,5660 <game_run+0xd04>
    56bc:	ff5ff06f          	j	56b0 <game_run+0xd54>
    56c0:	3a049c63          	bnez	s1,5a78 <game_run+0x111c>
    56c4:	860912e3          	bnez	s2,4f28 <game_run+0x5cc>
    56c8:	00200713          	li	a4,2
    56cc:	d8e998e3          	bne	s3,a4,545c <game_run+0xb00>
    56d0:	02c12703          	lw	a4,44(sp)
    56d4:	d80704e3          	beqz	a4,545c <game_run+0xb00>
    56d8:	851ff06f          	j	4f28 <game_run+0x5cc>
    56dc:	00100913          	li	s2,1
    56e0:	849ff06f          	j	4f28 <game_run+0x5cc>
    56e4:	000a8913          	mv	s2,s5
    56e8:	841ff06f          	j	4f28 <game_run+0x5cc>
    56ec:	03c12583          	lw	a1,60(sp)
    56f0:	05c12503          	lw	a0,92(sp)
    56f4:	000016b7          	lui	a3,0x1
    56f8:	000c0613          	mv	a2,s8
    56fc:	00100713          	li	a4,1
    5700:	83068693          	addi	a3,a3,-2000 # 830 <CUSTOM2+0x7d5>
    5704:	c28fe0ef          	jal	ra,3b2c <game_export>
    5708:	00050613          	mv	a2,a0
    570c:	00054863          	bltz	a0,571c <game_run+0xdc0>
    5710:	034a5783          	lhu	a5,52(s4)
    5714:	fff50493          	addi	s1,a0,-1
    5718:	92dff06f          	j	5044 <game_run+0x6e8>
    571c:	00d00513          	li	a0,13
    5720:	a98ff06f          	j	49b8 <game_run+0x5c>
    5724:	00100793          	li	a5,1
    5728:	98f98ee3          	beq	s3,a5,50c4 <game_run+0x768>
    572c:	00200793          	li	a5,2
    5730:	10f99a63          	bne	s3,a5,5844 <game_run+0xee8>
    5734:	02c12783          	lw	a5,44(sp)
    5738:	10078663          	beqz	a5,5844 <game_run+0xee8>
    573c:	06812783          	lw	a5,104(sp)
    5740:	1117e263          	bltu	a5,a7,5844 <game_run+0xee8>
    5744:	008a2783          	lw	a5,8(s4)
    5748:	03812683          	lw	a3,56(sp)
    574c:	0ed78c63          	beq	a5,a3,5844 <game_run+0xee8>
    5750:	02412603          	lw	a2,36(sp)
    5754:	03c12503          	lw	a0,60(sp)
    5758:	000c0593          	mv	a1,s8
    575c:	09112623          	sw	a7,140(sp)
    5760:	ed9fe0ef          	jal	ra,4638 <work_size>
    5764:	04012603          	lw	a2,64(sp)
    5768:	00050593          	mv	a1,a0
    576c:	97818513          	addi	a0,gp,-1672 # 6ec0 <budget>
    5770:	9a1fc0ef          	jal	ra,2110 <frame_budget_fits>
    5774:	08c12883          	lw	a7,140(sp)
    5778:	00a03533          	snez	a0,a0
    577c:	000a8613          	mv	a2,s5
    5780:	00000793          	li	a5,0
    5784:	98c18713          	addi	a4,gp,-1652 # 6ed4 <history>
    5788:	000c8663          	beqz	s9,5794 <game_run+0xe38>
    578c:	008a2683          	lw	a3,8(s4)
    5790:	02d12c23          	sw	a3,56(sp)
    5794:	01812683          	lw	a3,24(sp)
    5798:	00069c63          	bnez	a3,57b0 <game_run+0xe54>
    579c:	00872683          	lw	a3,8(a4)
    57a0:	00200713          	li	a4,2
    57a4:	00e69663          	bne	a3,a4,57b0 <game_run+0xe54>
    57a8:	0a079463          	bnez	a5,5850 <game_run+0xef4>
    57ac:	0a051463          	bnez	a0,5854 <game_run+0xef8>
    57b0:	00091c63          	bnez	s2,57c8 <game_run+0xe6c>
    57b4:	0e800793          	li	a5,232
    57b8:	02fb87b3          	mul	a5,s7,a5
    57bc:	00fd07b3          	add	a5,s10,a5
    57c0:	0087a903          	lw	s2,8(a5)
    57c4:	ea090463          	beqz	s2,4e6c <game_run+0x510>
    57c8:	03000793          	li	a5,48
    57cc:	02fb87b3          	mul	a5,s7,a5
    57d0:	02412683          	lw	a3,36(sp)
    57d4:	00008937          	lui	s2,0x8
    57d8:	f1090713          	addi	a4,s2,-240 # 7f10 <scenes>
    57dc:	03c12503          	lw	a0,60(sp)
    57e0:	39800893          	li	a7,920
    57e4:	000c0613          	mv	a2,s8
    57e8:	00f70cb3          	add	s9,a4,a5
    57ec:	02878793          	addi	a5,a5,40
    57f0:	00dcae23          	sw	a3,28(s9)
    57f4:	00e787b3          	add	a5,a5,a4
    57f8:	00f12623          	sw	a5,12(sp)
    57fc:	000077b7          	lui	a5,0x7
    5800:	ee078793          	addi	a5,a5,-288 # 6ee0 <scratch>
    5804:	00f12423          	sw	a5,8(sp)
    5808:	000087b7          	lui	a5,0x8
    580c:	00f12223          	sw	a5,4(sp)
    5810:	024ca783          	lw	a5,36(s9)
    5814:	50000713          	li	a4,1280
    5818:	00f12023          	sw	a5,0(sp)
    581c:	020ca803          	lw	a6,32(s9)
    5820:	014ca583          	lw	a1,20(s9)
    5824:	2d000793          	li	a5,720
    5828:	b20fc0ef          	jal	ra,1b48 <engine_build_tiles>
    582c:	00450493          	addi	s1,a0,4
    5830:	ffb4f493          	andi	s1,s1,-5
    5834:	f1090793          	addi	a5,s2,-240
    5838:	0c048463          	beqz	s1,5900 <game_run+0xfa4>
    583c:	00e00513          	li	a0,14
    5840:	978ff06f          	j	49b8 <game_run+0x5c>
    5844:	000a8613          	mv	a2,s5
    5848:	00000793          	li	a5,0
    584c:	88dff06f          	j	50d8 <game_run+0x77c>
    5850:	00050663          	beqz	a0,585c <game_run+0xf00>
    5854:	008a2783          	lw	a5,8(s4)
    5858:	02f12c23          	sw	a5,56(sp)
    585c:	01c12783          	lw	a5,28(sp)
    5860:	003c0537          	lui	a0,0x3c0
    5864:	02a8b5b3          	mulhu	a1,a7,a0
    5868:	02c7b6b3          	mulhu	a3,a5,a2
    586c:	02a88533          	mul	a0,a7,a0
    5870:	02c78633          	mul	a2,a5,a2
    5874:	724000ef          	jal	ra,5f98 <__udivdi3>
    5878:	00050813          	mv	a6,a0
    587c:	00059663          	bnez	a1,5888 <game_run+0xf2c>
    5880:	000107b7          	lui	a5,0x10
    5884:	00a7f463          	bgeu	a5,a0,588c <game_run+0xf30>
    5888:	00010837          	lui	a6,0x10
    588c:	02412703          	lw	a4,36(sp)
    5890:	03c12603          	lw	a2,60(sp)
    5894:	05c12583          	lw	a1,92(sp)
    5898:	0d810793          	addi	a5,sp,216
    589c:	00f12023          	sw	a5,0(sp)
    58a0:	00100893          	li	a7,1
    58a4:	00098793          	mv	a5,s3
    58a8:	000c0693          	mv	a3,s8
    58ac:	98c18513          	addi	a0,gp,-1652 # 6ed4 <history>
    58b0:	859fe0ef          	jal	ra,4108 <game_visual_apply>
    58b4:	ee051ee3          	bnez	a0,57b0 <game_run+0xe54>
    58b8:	0d812703          	lw	a4,216(sp)
    58bc:	ee070ae3          	beqz	a4,57b0 <game_run+0xe54>
    58c0:	0e800793          	li	a5,232
    58c4:	02fb87b3          	mul	a5,s7,a5
    58c8:	00fd07b3          	add	a5,s10,a5
    58cc:	04e7a223          	sw	a4,68(a5) # 10044 <game+0x80c4>
    58d0:	0dc12703          	lw	a4,220(sp)
    58d4:	0137a423          	sw	s3,8(a5)
    58d8:	04e7a423          	sw	a4,72(a5)
    58dc:	00200793          	li	a5,2
    58e0:	00f99663          	bne	s3,a5,58ec <game_run+0xf90>
    58e4:	008a2783          	lw	a5,8(s4)
    58e8:	02f12c23          	sw	a5,56(sp)
    58ec:	00449493          	slli	s1,s1,0x4
    58f0:	009c04b3          	add	s1,s8,s1
    58f4:	01698793          	addi	a5,s3,22
    58f8:	00f49223          	sh	a5,4(s1)
    58fc:	eb5ff06f          	j	57b0 <game_run+0xe54>
    5900:	01812703          	lw	a4,24(sp)
    5904:	00153513          	seqz	a0,a0
    5908:	02ac8723          	sb	a0,46(s9)
    590c:	0c070463          	beqz	a4,59d4 <game_run+0x1078>
    5910:	008a2703          	lw	a4,8(s4)
    5914:	0e800913          	li	s2,232
    5918:	032b8933          	mul	s2,s7,s2
    591c:	02412603          	lw	a2,36(sp)
    5920:	03c12503          	lw	a0,60(sp)
    5924:	000c0593          	mv	a1,s8
    5928:	012d0933          	add	s2,s10,s2
    592c:	00e92223          	sw	a4,4(s2)
    5930:	02412703          	lw	a4,36(sp)
    5934:	00e92623          	sw	a4,12(s2)
    5938:	03000713          	li	a4,48
    593c:	02eb8733          	mul	a4,s7,a4
    5940:	00e787b3          	add	a5,a5,a4
    5944:	0287a783          	lw	a5,40(a5)
    5948:	00f92823          	sw	a5,16(s2)
    594c:	cedfe0ef          	jal	ra,4638 <work_size>
    5950:	05812783          	lw	a5,88(sp)
    5954:	00a92a23          	sw	a0,20(s2)
    5958:	08012703          	lw	a4,128(sp)
    595c:	00f92c23          	sw	a5,24(s2)
    5960:	05412783          	lw	a5,84(sp)
    5964:	00050593          	mv	a1,a0
    5968:	00f92e23          	sw	a5,28(s2)
    596c:	05012783          	lw	a5,80(sp)
    5970:	97818513          	addi	a0,gp,-1672 # 6ec0 <budget>
    5974:	02f92023          	sw	a5,32(s2)
    5978:	f8b0c7b7          	lui	a5,0xf8b0c
    597c:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1028>
    5980:	40e787b3          	sub	a5,a5,a4
    5984:	02f92223          	sw	a5,36(s2)
    5988:	04012783          	lw	a5,64(sp)
    598c:	02f92c23          	sw	a5,56(s2)
    5990:	ddcfc0ef          	jal	ra,1f6c <frame_budget_predict>
    5994:	008a2783          	lw	a5,8(s4)
    5998:	02a92a23          	sw	a0,52(s2)
    599c:	06f12223          	sw	a5,100(sp)
    59a0:	00ca2783          	lw	a5,12(s4)
    59a4:	06f12623          	sw	a5,108(sp)
    59a8:	042a4783          	lbu	a5,66(s4)
    59ac:	06f12823          	sw	a5,112(sp)
    59b0:	043a4783          	lbu	a5,67(s4)
    59b4:	06f12a23          	sw	a5,116(sp)
    59b8:	0ff0000f          	fence
    59bc:	0000500f          	.word	0x0000500f
    59c0:	0ff0000f          	fence
    59c4:	04012823          	sw	zero,80(sp)
    59c8:	04012a23          	sw	zero,84(sp)
    59cc:	04012c23          	sw	zero,88(sp)
    59d0:	ca1ff06f          	j	5670 <game_run+0xd14>
    59d4:	00ca2703          	lw	a4,12(s4)
    59d8:	f3dff06f          	j	5914 <game_run+0xfb8>
    59dc:	000a8793          	mv	a5,s5
    59e0:	08051663          	bnez	a0,5a6c <game_run+0x1110>
    59e4:	8e818593          	addi	a1,gp,-1816 # 6e30 <before>
    59e8:	f8102537          	lui	a0,0xf8102
    59ec:	f8b0c437          	lui	s0,0xf8b0c
    59f0:	ff842b03          	lw	s6,-8(s0) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1028>
    59f4:	cbcfc0ef          	jal	ra,1eb0 <platform_snapshot>
    59f8:	000087b7          	lui	a5,0x8
    59fc:	003b9613          	slli	a2,s7,0x3
    5a00:	f7078793          	addi	a5,a5,-144 # 7f70 <slots>
    5a04:	09810693          	addi	a3,sp,152
    5a08:	00c78633          	add	a2,a5,a2
    5a0c:	00090593          	mv	a1,s2
    5a10:	f8100537          	lui	a0,0xf8100
    5a14:	ee9fb0ef          	jal	ra,18fc <engine_frame_submit>
    5a18:	00050663          	beqz	a0,5a24 <game_run+0x10c8>
    5a1c:	01000513          	li	a0,16
    5a20:	f99fe06f          	j	49b8 <game_run+0x5c>
    5a24:	0e800693          	li	a3,232
    5a28:	02db86b3          	mul	a3,s7,a3
    5a2c:	ff842703          	lw	a4,-8(s0)
    5a30:	000087b7          	lui	a5,0x8
    5a34:	d4078793          	addi	a5,a5,-704 # 7d40 <records>
    5a38:	41670733          	sub	a4,a4,s6
    5a3c:	000b8b13          	mv	s6,s7
    5a40:	00d787b3          	add	a5,a5,a3
    5a44:	02e7a423          	sw	a4,40(a5)
    5a48:	04c12703          	lw	a4,76(sp)
    5a4c:	00170713          	addi	a4,a4,1
    5a50:	00e7a023          	sw	a4,0(a5)
    5a54:	ff842783          	lw	a5,-8(s0)
    5a58:	04e12623          	sw	a4,76(sp)
    5a5c:	02012823          	sw	zero,48(sp)
    5a60:	06f12c23          	sw	a5,120(sp)
    5a64:	000a8413          	mv	s0,s5
    5a68:	00000793          	li	a5,0
    5a6c:	00048913          	mv	s2,s1
    5a70:	00078493          	mv	s1,a5
    5a74:	bfcff06f          	j	4e70 <game_run+0x514>
    5a78:	00078493          	mv	s1,a5
    5a7c:	bf5ff06f          	j	5670 <game_run+0xd14>
    5a80:	00000c93          	li	s9,0
    5a84:	00000c13          	li	s8,0
    5a88:	02812623          	sw	s0,44(sp)
    5a8c:	000c0413          	mv	s0,s8
    5a90:	c70ff06f          	j	4f00 <game_run+0x5a4>

00005a94 <__divdi3>:
    5a94:	00000813          	li	a6,0
    5a98:	1205c863          	bltz	a1,5bc8 <__divdi3+0x134>
    5a9c:	0006dc63          	bgez	a3,5ab4 <__divdi3+0x20>
    5aa0:	00c037b3          	snez	a5,a2
    5aa4:	40d006b3          	neg	a3,a3
    5aa8:	fff84813          	not	a6,a6
    5aac:	40f686b3          	sub	a3,a3,a5
    5ab0:	40c00633          	neg	a2,a2
    5ab4:	00060893          	mv	a7,a2
    5ab8:	00050713          	mv	a4,a0
    5abc:	00058313          	mv	t1,a1
    5ac0:	0e069c63          	bnez	a3,5bb8 <__divdi3+0x124>
    5ac4:	16c5f863          	bgeu	a1,a2,5c34 <__divdi3+0x1a0>
    5ac8:	000107b7          	lui	a5,0x10
    5acc:	22f66863          	bltu	a2,a5,5cfc <__divdi3+0x268>
    5ad0:	010007b7          	lui	a5,0x1000
    5ad4:	00f637b3          	sltu	a5,a2,a5
    5ad8:	40f007b3          	neg	a5,a5
    5adc:	ff87f793          	andi	a5,a5,-8
    5ae0:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe5048>
    5ae4:	00f65e33          	srl	t3,a2,a5
    5ae8:	00001697          	auipc	a3,0x1
    5aec:	17068693          	addi	a3,a3,368 # 6c58 <__clz_tab>
    5af0:	01c686b3          	add	a3,a3,t3
    5af4:	0006c683          	lbu	a3,0(a3)
    5af8:	02000e13          	li	t3,32
    5afc:	00f687b3          	add	a5,a3,a5
    5b00:	40fe06b3          	sub	a3,t3,a5
    5b04:	00fe0c63          	beq	t3,a5,5b1c <__divdi3+0x88>
    5b08:	00d59333          	sll	t1,a1,a3
    5b0c:	00f557b3          	srl	a5,a0,a5
    5b10:	00d618b3          	sll	a7,a2,a3
    5b14:	0067e333          	or	t1,a5,t1
    5b18:	00d51733          	sll	a4,a0,a3
    5b1c:	0108d613          	srli	a2,a7,0x10
    5b20:	02c35533          	divu	a0,t1,a2
    5b24:	01089693          	slli	a3,a7,0x10
    5b28:	0106d693          	srli	a3,a3,0x10
    5b2c:	01075793          	srli	a5,a4,0x10
    5b30:	02c37333          	remu	t1,t1,a2
    5b34:	02a685b3          	mul	a1,a3,a0
    5b38:	01031313          	slli	t1,t1,0x10
    5b3c:	0067e7b3          	or	a5,a5,t1
    5b40:	00b7fc63          	bgeu	a5,a1,5b58 <__divdi3+0xc4>
    5b44:	00f887b3          	add	a5,a7,a5
    5b48:	fff50313          	addi	t1,a0,-1 # f80fffff <__freertos_irq_stack_top+0xf80e502f>
    5b4c:	0117e463          	bltu	a5,a7,5b54 <__divdi3+0xc0>
    5b50:	42b7e863          	bltu	a5,a1,5f80 <__divdi3+0x4ec>
    5b54:	00030513          	mv	a0,t1
    5b58:	40b787b3          	sub	a5,a5,a1
    5b5c:	02c7d5b3          	divu	a1,a5,a2
    5b60:	01071713          	slli	a4,a4,0x10
    5b64:	01075713          	srli	a4,a4,0x10
    5b68:	02c7f7b3          	remu	a5,a5,a2
    5b6c:	02b686b3          	mul	a3,a3,a1
    5b70:	01079793          	slli	a5,a5,0x10
    5b74:	00f76733          	or	a4,a4,a5
    5b78:	00d77e63          	bgeu	a4,a3,5b94 <__divdi3+0x100>
    5b7c:	00e88733          	add	a4,a7,a4
    5b80:	fff58793          	addi	a5,a1,-1 # f80fffff <__freertos_irq_stack_top+0xf80e502f>
    5b84:	01176663          	bltu	a4,a7,5b90 <__divdi3+0xfc>
    5b88:	ffe58593          	addi	a1,a1,-2
    5b8c:	00d76463          	bltu	a4,a3,5b94 <__divdi3+0x100>
    5b90:	00078593          	mv	a1,a5
    5b94:	01051513          	slli	a0,a0,0x10
    5b98:	00b56533          	or	a0,a0,a1
    5b9c:	00000593          	li	a1,0
    5ba0:	00080a63          	beqz	a6,5bb4 <__divdi3+0x120>
    5ba4:	00a037b3          	snez	a5,a0
    5ba8:	40b005b3          	neg	a1,a1
    5bac:	40f585b3          	sub	a1,a1,a5
    5bb0:	40a00533          	neg	a0,a0
    5bb4:	00008067          	ret
    5bb8:	02d5f463          	bgeu	a1,a3,5be0 <__divdi3+0x14c>
    5bbc:	00000593          	li	a1,0
    5bc0:	00000513          	li	a0,0
    5bc4:	fddff06f          	j	5ba0 <__divdi3+0x10c>
    5bc8:	00a037b3          	snez	a5,a0
    5bcc:	40b005b3          	neg	a1,a1
    5bd0:	40f585b3          	sub	a1,a1,a5
    5bd4:	40a00533          	neg	a0,a0
    5bd8:	fff00813          	li	a6,-1
    5bdc:	ec1ff06f          	j	5a9c <__divdi3+0x8>
    5be0:	000107b7          	lui	a5,0x10
    5be4:	1ef6ea63          	bltu	a3,a5,5dd8 <__divdi3+0x344>
    5be8:	010007b7          	lui	a5,0x1000
    5bec:	00f6b7b3          	sltu	a5,a3,a5
    5bf0:	40f007b3          	neg	a5,a5
    5bf4:	ff87f793          	andi	a5,a5,-8
    5bf8:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe5048>
    5bfc:	00f6d8b3          	srl	a7,a3,a5
    5c00:	00001717          	auipc	a4,0x1
    5c04:	05870713          	addi	a4,a4,88 # 6c58 <__clz_tab>
    5c08:	01170733          	add	a4,a4,a7
    5c0c:	00074703          	lbu	a4,0(a4)
    5c10:	02000313          	li	t1,32
    5c14:	00f70733          	add	a4,a4,a5
    5c18:	40e308b3          	sub	a7,t1,a4
    5c1c:	1ee31663          	bne	t1,a4,5e08 <__divdi3+0x374>
    5c20:	32b6e463          	bltu	a3,a1,5f48 <__divdi3+0x4b4>
    5c24:	00c53533          	sltu	a0,a0,a2
    5c28:	00154513          	xori	a0,a0,1
    5c2c:	00000593          	li	a1,0
    5c30:	f71ff06f          	j	5ba0 <__divdi3+0x10c>
    5c34:	0c060c63          	beqz	a2,5d0c <__divdi3+0x278>
    5c38:	000107b7          	lui	a5,0x10
    5c3c:	2ef67c63          	bgeu	a2,a5,5f34 <__divdi3+0x4a0>
    5c40:	10063313          	sltiu	t1,a2,256
    5c44:	00134313          	xori	t1,t1,1
    5c48:	00331313          	slli	t1,t1,0x3
    5c4c:	006656b3          	srl	a3,a2,t1
    5c50:	00001797          	auipc	a5,0x1
    5c54:	00878793          	addi	a5,a5,8 # 6c58 <__clz_tab>
    5c58:	00d787b3          	add	a5,a5,a3
    5c5c:	0007c683          	lbu	a3,0(a5)
    5c60:	02000793          	li	a5,32
    5c64:	006686b3          	add	a3,a3,t1
    5c68:	40d78eb3          	sub	t4,a5,a3
    5c6c:	0cd79463          	bne	a5,a3,5d34 <__divdi3+0x2a0>
    5c70:	40c586b3          	sub	a3,a1,a2
    5c74:	01065313          	srli	t1,a2,0x10
    5c78:	01061613          	slli	a2,a2,0x10
    5c7c:	01065613          	srli	a2,a2,0x10
    5c80:	00100593          	li	a1,1
    5c84:	0266d533          	divu	a0,a3,t1
    5c88:	01075793          	srli	a5,a4,0x10
    5c8c:	0266f6b3          	remu	a3,a3,t1
    5c90:	02c50e33          	mul	t3,a0,a2
    5c94:	01069693          	slli	a3,a3,0x10
    5c98:	00d7e7b3          	or	a5,a5,a3
    5c9c:	01c7fc63          	bgeu	a5,t3,5cb4 <__divdi3+0x220>
    5ca0:	00f887b3          	add	a5,a7,a5
    5ca4:	fff50693          	addi	a3,a0,-1
    5ca8:	0117e463          	bltu	a5,a7,5cb0 <__divdi3+0x21c>
    5cac:	2dc7e463          	bltu	a5,t3,5f74 <__divdi3+0x4e0>
    5cb0:	00068513          	mv	a0,a3
    5cb4:	41c787b3          	sub	a5,a5,t3
    5cb8:	0267d6b3          	divu	a3,a5,t1
    5cbc:	01071713          	slli	a4,a4,0x10
    5cc0:	01075713          	srli	a4,a4,0x10
    5cc4:	0267f7b3          	remu	a5,a5,t1
    5cc8:	02c68633          	mul	a2,a3,a2
    5ccc:	01079793          	slli	a5,a5,0x10
    5cd0:	00f76733          	or	a4,a4,a5
    5cd4:	00c77e63          	bgeu	a4,a2,5cf0 <__divdi3+0x25c>
    5cd8:	00e88733          	add	a4,a7,a4
    5cdc:	fff68793          	addi	a5,a3,-1
    5ce0:	01176663          	bltu	a4,a7,5cec <__divdi3+0x258>
    5ce4:	ffe68693          	addi	a3,a3,-2
    5ce8:	00c76463          	bltu	a4,a2,5cf0 <__divdi3+0x25c>
    5cec:	00078693          	mv	a3,a5
    5cf0:	01051513          	slli	a0,a0,0x10
    5cf4:	00d56533          	or	a0,a0,a3
    5cf8:	ea9ff06f          	j	5ba0 <__divdi3+0x10c>
    5cfc:	10063793          	sltiu	a5,a2,256
    5d00:	0017c793          	xori	a5,a5,1
    5d04:	00379793          	slli	a5,a5,0x3
    5d08:	dddff06f          	j	5ae4 <__divdi3+0x50>
    5d0c:	00000693          	li	a3,0
    5d10:	00001797          	auipc	a5,0x1
    5d14:	f4878793          	addi	a5,a5,-184 # 6c58 <__clz_tab>
    5d18:	00d787b3          	add	a5,a5,a3
    5d1c:	0007c683          	lbu	a3,0(a5)
    5d20:	00000313          	li	t1,0
    5d24:	02000793          	li	a5,32
    5d28:	006686b3          	add	a3,a3,t1
    5d2c:	40d78eb3          	sub	t4,a5,a3
    5d30:	f4d780e3          	beq	a5,a3,5c70 <__divdi3+0x1dc>
    5d34:	01d618b3          	sll	a7,a2,t4
    5d38:	00d5de33          	srl	t3,a1,a3
    5d3c:	0108d313          	srli	t1,a7,0x10
    5d40:	026e57b3          	divu	a5,t3,t1
    5d44:	01089613          	slli	a2,a7,0x10
    5d48:	01065613          	srli	a2,a2,0x10
    5d4c:	00d556b3          	srl	a3,a0,a3
    5d50:	01d51733          	sll	a4,a0,t4
    5d54:	01d595b3          	sll	a1,a1,t4
    5d58:	00b6e6b3          	or	a3,a3,a1
    5d5c:	0106d593          	srli	a1,a3,0x10
    5d60:	026e7e33          	remu	t3,t3,t1
    5d64:	02f60533          	mul	a0,a2,a5
    5d68:	010e1e13          	slli	t3,t3,0x10
    5d6c:	01c5e5b3          	or	a1,a1,t3
    5d70:	00a5fe63          	bgeu	a1,a0,5d8c <__divdi3+0x2f8>
    5d74:	00b885b3          	add	a1,a7,a1
    5d78:	fff78e13          	addi	t3,a5,-1
    5d7c:	1f15e463          	bltu	a1,a7,5f64 <__divdi3+0x4d0>
    5d80:	1ea5f263          	bgeu	a1,a0,5f64 <__divdi3+0x4d0>
    5d84:	ffe78793          	addi	a5,a5,-2
    5d88:	011585b3          	add	a1,a1,a7
    5d8c:	40a585b3          	sub	a1,a1,a0
    5d90:	0265d533          	divu	a0,a1,t1
    5d94:	01069693          	slli	a3,a3,0x10
    5d98:	0106d693          	srli	a3,a3,0x10
    5d9c:	0265f5b3          	remu	a1,a1,t1
    5da0:	02a60e33          	mul	t3,a2,a0
    5da4:	01059593          	slli	a1,a1,0x10
    5da8:	00b6e6b3          	or	a3,a3,a1
    5dac:	01c6fe63          	bgeu	a3,t3,5dc8 <__divdi3+0x334>
    5db0:	00d886b3          	add	a3,a7,a3
    5db4:	fff50593          	addi	a1,a0,-1
    5db8:	1916ee63          	bltu	a3,a7,5f54 <__divdi3+0x4c0>
    5dbc:	19c6fc63          	bgeu	a3,t3,5f54 <__divdi3+0x4c0>
    5dc0:	ffe50513          	addi	a0,a0,-2
    5dc4:	011686b3          	add	a3,a3,a7
    5dc8:	01079593          	slli	a1,a5,0x10
    5dcc:	41c686b3          	sub	a3,a3,t3
    5dd0:	00a5e5b3          	or	a1,a1,a0
    5dd4:	eb1ff06f          	j	5c84 <__divdi3+0x1f0>
    5dd8:	1006b793          	sltiu	a5,a3,256
    5ddc:	0017c793          	xori	a5,a5,1
    5de0:	00379793          	slli	a5,a5,0x3
    5de4:	00f6d8b3          	srl	a7,a3,a5
    5de8:	00001717          	auipc	a4,0x1
    5dec:	e7070713          	addi	a4,a4,-400 # 6c58 <__clz_tab>
    5df0:	01170733          	add	a4,a4,a7
    5df4:	00074703          	lbu	a4,0(a4)
    5df8:	02000313          	li	t1,32
    5dfc:	00f70733          	add	a4,a4,a5
    5e00:	40e308b3          	sub	a7,t1,a4
    5e04:	e0e30ee3          	beq	t1,a4,5c20 <__divdi3+0x18c>
    5e08:	00e65eb3          	srl	t4,a2,a4
    5e0c:	011696b3          	sll	a3,a3,a7
    5e10:	00deeeb3          	or	t4,t4,a3
    5e14:	00e5d333          	srl	t1,a1,a4
    5e18:	010edf13          	srli	t5,t4,0x10
    5e1c:	03e357b3          	divu	a5,t1,t5
    5e20:	010e9e13          	slli	t3,t4,0x10
    5e24:	011595b3          	sll	a1,a1,a7
    5e28:	010e5e13          	srli	t3,t3,0x10
    5e2c:	00e55733          	srl	a4,a0,a4
    5e30:	00b76733          	or	a4,a4,a1
    5e34:	01075693          	srli	a3,a4,0x10
    5e38:	01161633          	sll	a2,a2,a7
    5e3c:	03e37333          	remu	t1,t1,t5
    5e40:	02fe05b3          	mul	a1,t3,a5
    5e44:	01031313          	slli	t1,t1,0x10
    5e48:	0066e6b3          	or	a3,a3,t1
    5e4c:	00b6fe63          	bgeu	a3,a1,5e68 <__divdi3+0x3d4>
    5e50:	00de86b3          	add	a3,t4,a3
    5e54:	fff78313          	addi	t1,a5,-1
    5e58:	11d6ea63          	bltu	a3,t4,5f6c <__divdi3+0x4d8>
    5e5c:	10b6f863          	bgeu	a3,a1,5f6c <__divdi3+0x4d8>
    5e60:	ffe78793          	addi	a5,a5,-2
    5e64:	01d686b3          	add	a3,a3,t4
    5e68:	40b686b3          	sub	a3,a3,a1
    5e6c:	03e6d5b3          	divu	a1,a3,t5
    5e70:	01071713          	slli	a4,a4,0x10
    5e74:	01075713          	srli	a4,a4,0x10
    5e78:	03e6f6b3          	remu	a3,a3,t5
    5e7c:	02be0333          	mul	t1,t3,a1
    5e80:	01069693          	slli	a3,a3,0x10
    5e84:	00d76733          	or	a4,a4,a3
    5e88:	00677e63          	bgeu	a4,t1,5ea4 <__divdi3+0x410>
    5e8c:	00ee8733          	add	a4,t4,a4
    5e90:	fff58693          	addi	a3,a1,-1
    5e94:	0dd76463          	bltu	a4,t4,5f5c <__divdi3+0x4c8>
    5e98:	0c677263          	bgeu	a4,t1,5f5c <__divdi3+0x4c8>
    5e9c:	ffe58593          	addi	a1,a1,-2
    5ea0:	01d70733          	add	a4,a4,t4
    5ea4:	01079793          	slli	a5,a5,0x10
    5ea8:	00010f37          	lui	t5,0x10
    5eac:	00b7e7b3          	or	a5,a5,a1
    5eb0:	ffff0693          	addi	a3,t5,-1 # ffff <game+0x807f>
    5eb4:	00d7f5b3          	and	a1,a5,a3
    5eb8:	0107de13          	srli	t3,a5,0x10
    5ebc:	00d676b3          	and	a3,a2,a3
    5ec0:	01065613          	srli	a2,a2,0x10
    5ec4:	02d58eb3          	mul	t4,a1,a3
    5ec8:	40670733          	sub	a4,a4,t1
    5ecc:	02de06b3          	mul	a3,t3,a3
    5ed0:	010ed313          	srli	t1,t4,0x10
    5ed4:	02c585b3          	mul	a1,a1,a2
    5ed8:	00d585b3          	add	a1,a1,a3
    5edc:	00b305b3          	add	a1,t1,a1
    5ee0:	02ce0e33          	mul	t3,t3,a2
    5ee4:	00d5f463          	bgeu	a1,a3,5eec <__divdi3+0x458>
    5ee8:	01ee0e33          	add	t3,t3,t5
    5eec:	0105d693          	srli	a3,a1,0x10
    5ef0:	01c686b3          	add	a3,a3,t3
    5ef4:	02d76a63          	bltu	a4,a3,5f28 <__divdi3+0x494>
    5ef8:	00d70863          	beq	a4,a3,5f08 <__divdi3+0x474>
    5efc:	00078513          	mv	a0,a5
    5f00:	00000593          	li	a1,0
    5f04:	c9dff06f          	j	5ba0 <__divdi3+0x10c>
    5f08:	000106b7          	lui	a3,0x10
    5f0c:	fff68693          	addi	a3,a3,-1 # ffff <game+0x807f>
    5f10:	00d5f733          	and	a4,a1,a3
    5f14:	01071713          	slli	a4,a4,0x10
    5f18:	00defeb3          	and	t4,t4,a3
    5f1c:	01151533          	sll	a0,a0,a7
    5f20:	01d70733          	add	a4,a4,t4
    5f24:	fce57ce3          	bgeu	a0,a4,5efc <__divdi3+0x468>
    5f28:	fff78513          	addi	a0,a5,-1
    5f2c:	00000593          	li	a1,0
    5f30:	c71ff06f          	j	5ba0 <__divdi3+0x10c>
    5f34:	010007b7          	lui	a5,0x1000
    5f38:	04f67a63          	bgeu	a2,a5,5f8c <__divdi3+0x4f8>
    5f3c:	01065693          	srli	a3,a2,0x10
    5f40:	01000313          	li	t1,16
    5f44:	d0dff06f          	j	5c50 <__divdi3+0x1bc>
    5f48:	00000593          	li	a1,0
    5f4c:	00100513          	li	a0,1
    5f50:	c51ff06f          	j	5ba0 <__divdi3+0x10c>
    5f54:	00058513          	mv	a0,a1
    5f58:	e71ff06f          	j	5dc8 <__divdi3+0x334>
    5f5c:	00068593          	mv	a1,a3
    5f60:	f45ff06f          	j	5ea4 <__divdi3+0x410>
    5f64:	000e0793          	mv	a5,t3
    5f68:	e25ff06f          	j	5d8c <__divdi3+0x2f8>
    5f6c:	00030793          	mv	a5,t1
    5f70:	ef9ff06f          	j	5e68 <__divdi3+0x3d4>
    5f74:	ffe50513          	addi	a0,a0,-2
    5f78:	011787b3          	add	a5,a5,a7
    5f7c:	d39ff06f          	j	5cb4 <__divdi3+0x220>
    5f80:	ffe50513          	addi	a0,a0,-2
    5f84:	011787b3          	add	a5,a5,a7
    5f88:	bd1ff06f          	j	5b58 <__divdi3+0xc4>
    5f8c:	01865693          	srli	a3,a2,0x18
    5f90:	01800313          	li	t1,24
    5f94:	cbdff06f          	j	5c50 <__divdi3+0x1bc>

00005f98 <__udivdi3>:
    5f98:	00060813          	mv	a6,a2
    5f9c:	00050893          	mv	a7,a0
    5fa0:	00058713          	mv	a4,a1
    5fa4:	0e069263          	bnez	a3,6088 <__udivdi3+0xf0>
    5fa8:	14c5f263          	bgeu	a1,a2,60ec <__udivdi3+0x154>
    5fac:	000107b7          	lui	a5,0x10
    5fb0:	20f66263          	bltu	a2,a5,61b4 <__udivdi3+0x21c>
    5fb4:	010007b7          	lui	a5,0x1000
    5fb8:	00f637b3          	sltu	a5,a2,a5
    5fbc:	40f007b3          	neg	a5,a5
    5fc0:	ff87f793          	andi	a5,a5,-8
    5fc4:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe5048>
    5fc8:	00f65333          	srl	t1,a2,a5
    5fcc:	00001697          	auipc	a3,0x1
    5fd0:	c8c68693          	addi	a3,a3,-884 # 6c58 <__clz_tab>
    5fd4:	006686b3          	add	a3,a3,t1
    5fd8:	0006c683          	lbu	a3,0(a3)
    5fdc:	02000313          	li	t1,32
    5fe0:	00f687b3          	add	a5,a3,a5
    5fe4:	40f306b3          	sub	a3,t1,a5
    5fe8:	00f30c63          	beq	t1,a5,6000 <__udivdi3+0x68>
    5fec:	00d59733          	sll	a4,a1,a3
    5ff0:	00f557b3          	srl	a5,a0,a5
    5ff4:	00d61833          	sll	a6,a2,a3
    5ff8:	00e7e733          	or	a4,a5,a4
    5ffc:	00d518b3          	sll	a7,a0,a3
    6000:	01085613          	srli	a2,a6,0x10
    6004:	02c75533          	divu	a0,a4,a2
    6008:	01081693          	slli	a3,a6,0x10
    600c:	0106d693          	srli	a3,a3,0x10
    6010:	0108d793          	srli	a5,a7,0x10
    6014:	02c77733          	remu	a4,a4,a2
    6018:	02a685b3          	mul	a1,a3,a0
    601c:	01071713          	slli	a4,a4,0x10
    6020:	00e7e7b3          	or	a5,a5,a4
    6024:	00b7fc63          	bgeu	a5,a1,603c <__udivdi3+0xa4>
    6028:	00f807b3          	add	a5,a6,a5
    602c:	fff50713          	addi	a4,a0,-1
    6030:	0107e463          	bltu	a5,a6,6038 <__udivdi3+0xa0>
    6034:	40b7e263          	bltu	a5,a1,6438 <__udivdi3+0x4a0>
    6038:	00070513          	mv	a0,a4
    603c:	40b787b3          	sub	a5,a5,a1
    6040:	02c7d733          	divu	a4,a5,a2
    6044:	01089893          	slli	a7,a7,0x10
    6048:	0108d893          	srli	a7,a7,0x10
    604c:	02c7f7b3          	remu	a5,a5,a2
    6050:	02e686b3          	mul	a3,a3,a4
    6054:	01079793          	slli	a5,a5,0x10
    6058:	00f8e8b3          	or	a7,a7,a5
    605c:	00d8fe63          	bgeu	a7,a3,6078 <__udivdi3+0xe0>
    6060:	011808b3          	add	a7,a6,a7
    6064:	fff70793          	addi	a5,a4,-1
    6068:	0108e663          	bltu	a7,a6,6074 <__udivdi3+0xdc>
    606c:	ffe70713          	addi	a4,a4,-2
    6070:	00d8e463          	bltu	a7,a3,6078 <__udivdi3+0xe0>
    6074:	00078713          	mv	a4,a5
    6078:	01051513          	slli	a0,a0,0x10
    607c:	00e56533          	or	a0,a0,a4
    6080:	00000593          	li	a1,0
    6084:	00008067          	ret
    6088:	00d5f863          	bgeu	a1,a3,6098 <__udivdi3+0x100>
    608c:	00000593          	li	a1,0
    6090:	00000513          	li	a0,0
    6094:	00008067          	ret
    6098:	000107b7          	lui	a5,0x10
    609c:	1ef6ea63          	bltu	a3,a5,6290 <__udivdi3+0x2f8>
    60a0:	010007b7          	lui	a5,0x1000
    60a4:	00f6b7b3          	sltu	a5,a3,a5
    60a8:	40f007b3          	neg	a5,a5
    60ac:	ff87f793          	andi	a5,a5,-8
    60b0:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe5048>
    60b4:	00f6d833          	srl	a6,a3,a5
    60b8:	00001717          	auipc	a4,0x1
    60bc:	ba070713          	addi	a4,a4,-1120 # 6c58 <__clz_tab>
    60c0:	01070733          	add	a4,a4,a6
    60c4:	00074703          	lbu	a4,0(a4)
    60c8:	02000893          	li	a7,32
    60cc:	00f70733          	add	a4,a4,a5
    60d0:	40e88833          	sub	a6,a7,a4
    60d4:	1ee89663          	bne	a7,a4,62c0 <__udivdi3+0x328>
    60d8:	32b6e463          	bltu	a3,a1,6400 <__udivdi3+0x468>
    60dc:	00c53533          	sltu	a0,a0,a2
    60e0:	00154513          	xori	a0,a0,1
    60e4:	00000593          	li	a1,0
    60e8:	00008067          	ret
    60ec:	0c060c63          	beqz	a2,61c4 <__udivdi3+0x22c>
    60f0:	000107b7          	lui	a5,0x10
    60f4:	2ef67c63          	bgeu	a2,a5,63ec <__udivdi3+0x454>
    60f8:	10063713          	sltiu	a4,a2,256
    60fc:	00174713          	xori	a4,a4,1
    6100:	00371713          	slli	a4,a4,0x3
    6104:	00e656b3          	srl	a3,a2,a4
    6108:	00001797          	auipc	a5,0x1
    610c:	b5078793          	addi	a5,a5,-1200 # 6c58 <__clz_tab>
    6110:	00d787b3          	add	a5,a5,a3
    6114:	0007c783          	lbu	a5,0(a5)
    6118:	02000693          	li	a3,32
    611c:	00e787b3          	add	a5,a5,a4
    6120:	40f68eb3          	sub	t4,a3,a5
    6124:	0cf69463          	bne	a3,a5,61ec <__udivdi3+0x254>
    6128:	40c587b3          	sub	a5,a1,a2
    612c:	01065693          	srli	a3,a2,0x10
    6130:	01061613          	slli	a2,a2,0x10
    6134:	01065613          	srli	a2,a2,0x10
    6138:	00100593          	li	a1,1
    613c:	02d7d533          	divu	a0,a5,a3
    6140:	0108d713          	srli	a4,a7,0x10
    6144:	02d7f7b3          	remu	a5,a5,a3
    6148:	02c50333          	mul	t1,a0,a2
    614c:	01079793          	slli	a5,a5,0x10
    6150:	00f767b3          	or	a5,a4,a5
    6154:	0067fc63          	bgeu	a5,t1,616c <__udivdi3+0x1d4>
    6158:	00f807b3          	add	a5,a6,a5
    615c:	fff50713          	addi	a4,a0,-1
    6160:	0107e463          	bltu	a5,a6,6168 <__udivdi3+0x1d0>
    6164:	2c67e463          	bltu	a5,t1,642c <__udivdi3+0x494>
    6168:	00070513          	mv	a0,a4
    616c:	406787b3          	sub	a5,a5,t1
    6170:	02d7d733          	divu	a4,a5,a3
    6174:	01089893          	slli	a7,a7,0x10
    6178:	0108d893          	srli	a7,a7,0x10
    617c:	02d7f7b3          	remu	a5,a5,a3
    6180:	02c70633          	mul	a2,a4,a2
    6184:	01079793          	slli	a5,a5,0x10
    6188:	00f8e8b3          	or	a7,a7,a5
    618c:	00c8fe63          	bgeu	a7,a2,61a8 <__udivdi3+0x210>
    6190:	011808b3          	add	a7,a6,a7
    6194:	fff70793          	addi	a5,a4,-1
    6198:	0108e663          	bltu	a7,a6,61a4 <__udivdi3+0x20c>
    619c:	ffe70713          	addi	a4,a4,-2
    61a0:	00c8e463          	bltu	a7,a2,61a8 <__udivdi3+0x210>
    61a4:	00078713          	mv	a4,a5
    61a8:	01051513          	slli	a0,a0,0x10
    61ac:	00e56533          	or	a0,a0,a4
    61b0:	00008067          	ret
    61b4:	10063793          	sltiu	a5,a2,256
    61b8:	0017c793          	xori	a5,a5,1
    61bc:	00379793          	slli	a5,a5,0x3
    61c0:	e09ff06f          	j	5fc8 <__udivdi3+0x30>
    61c4:	00000693          	li	a3,0
    61c8:	00001797          	auipc	a5,0x1
    61cc:	a9078793          	addi	a5,a5,-1392 # 6c58 <__clz_tab>
    61d0:	00d787b3          	add	a5,a5,a3
    61d4:	0007c783          	lbu	a5,0(a5)
    61d8:	00000713          	li	a4,0
    61dc:	02000693          	li	a3,32
    61e0:	00e787b3          	add	a5,a5,a4
    61e4:	40f68eb3          	sub	t4,a3,a5
    61e8:	f4f680e3          	beq	a3,a5,6128 <__udivdi3+0x190>
    61ec:	01d61833          	sll	a6,a2,t4
    61f0:	00f5d333          	srl	t1,a1,a5
    61f4:	01085693          	srli	a3,a6,0x10
    61f8:	02d35e33          	divu	t3,t1,a3
    61fc:	01081613          	slli	a2,a6,0x10
    6200:	01d595b3          	sll	a1,a1,t4
    6204:	01065613          	srli	a2,a2,0x10
    6208:	00f557b3          	srl	a5,a0,a5
    620c:	00b7e7b3          	or	a5,a5,a1
    6210:	0107d713          	srli	a4,a5,0x10
    6214:	01d518b3          	sll	a7,a0,t4
    6218:	02d37333          	remu	t1,t1,a3
    621c:	03c605b3          	mul	a1,a2,t3
    6220:	01031313          	slli	t1,t1,0x10
    6224:	00676733          	or	a4,a4,t1
    6228:	00b77e63          	bgeu	a4,a1,6244 <__udivdi3+0x2ac>
    622c:	00e80733          	add	a4,a6,a4
    6230:	fffe0513          	addi	a0,t3,-1
    6234:	1f076463          	bltu	a4,a6,641c <__udivdi3+0x484>
    6238:	1eb77263          	bgeu	a4,a1,641c <__udivdi3+0x484>
    623c:	ffee0e13          	addi	t3,t3,-2
    6240:	01070733          	add	a4,a4,a6
    6244:	40b70733          	sub	a4,a4,a1
    6248:	02d75533          	divu	a0,a4,a3
    624c:	01079793          	slli	a5,a5,0x10
    6250:	0107d793          	srli	a5,a5,0x10
    6254:	02d77733          	remu	a4,a4,a3
    6258:	02a60333          	mul	t1,a2,a0
    625c:	01071713          	slli	a4,a4,0x10
    6260:	00e7e7b3          	or	a5,a5,a4
    6264:	0067fe63          	bgeu	a5,t1,6280 <__udivdi3+0x2e8>
    6268:	00f807b3          	add	a5,a6,a5
    626c:	fff50713          	addi	a4,a0,-1
    6270:	1907ee63          	bltu	a5,a6,640c <__udivdi3+0x474>
    6274:	1867fc63          	bgeu	a5,t1,640c <__udivdi3+0x474>
    6278:	ffe50513          	addi	a0,a0,-2
    627c:	010787b3          	add	a5,a5,a6
    6280:	010e1593          	slli	a1,t3,0x10
    6284:	406787b3          	sub	a5,a5,t1
    6288:	00a5e5b3          	or	a1,a1,a0
    628c:	eb1ff06f          	j	613c <__udivdi3+0x1a4>
    6290:	1006b793          	sltiu	a5,a3,256
    6294:	0017c793          	xori	a5,a5,1
    6298:	00379793          	slli	a5,a5,0x3
    629c:	00f6d833          	srl	a6,a3,a5
    62a0:	00001717          	auipc	a4,0x1
    62a4:	9b870713          	addi	a4,a4,-1608 # 6c58 <__clz_tab>
    62a8:	01070733          	add	a4,a4,a6
    62ac:	00074703          	lbu	a4,0(a4)
    62b0:	02000893          	li	a7,32
    62b4:	00f70733          	add	a4,a4,a5
    62b8:	40e88833          	sub	a6,a7,a4
    62bc:	e0e88ee3          	beq	a7,a4,60d8 <__udivdi3+0x140>
    62c0:	00e65e33          	srl	t3,a2,a4
    62c4:	010696b3          	sll	a3,a3,a6
    62c8:	00de6e33          	or	t3,t3,a3
    62cc:	00e5d8b3          	srl	a7,a1,a4
    62d0:	010e5e93          	srli	t4,t3,0x10
    62d4:	03d8d7b3          	divu	a5,a7,t4
    62d8:	010e1313          	slli	t1,t3,0x10
    62dc:	010595b3          	sll	a1,a1,a6
    62e0:	01035313          	srli	t1,t1,0x10
    62e4:	00e55733          	srl	a4,a0,a4
    62e8:	00b76733          	or	a4,a4,a1
    62ec:	01075693          	srli	a3,a4,0x10
    62f0:	01061633          	sll	a2,a2,a6
    62f4:	03d8f8b3          	remu	a7,a7,t4
    62f8:	02f305b3          	mul	a1,t1,a5
    62fc:	01089893          	slli	a7,a7,0x10
    6300:	0116e6b3          	or	a3,a3,a7
    6304:	00b6fe63          	bgeu	a3,a1,6320 <__udivdi3+0x388>
    6308:	00de06b3          	add	a3,t3,a3
    630c:	fff78893          	addi	a7,a5,-1
    6310:	11c6ea63          	bltu	a3,t3,6424 <__udivdi3+0x48c>
    6314:	10b6f863          	bgeu	a3,a1,6424 <__udivdi3+0x48c>
    6318:	ffe78793          	addi	a5,a5,-2
    631c:	01c686b3          	add	a3,a3,t3
    6320:	40b686b3          	sub	a3,a3,a1
    6324:	03d6d5b3          	divu	a1,a3,t4
    6328:	01071713          	slli	a4,a4,0x10
    632c:	01075713          	srli	a4,a4,0x10
    6330:	03d6f6b3          	remu	a3,a3,t4
    6334:	02b308b3          	mul	a7,t1,a1
    6338:	01069693          	slli	a3,a3,0x10
    633c:	00d76733          	or	a4,a4,a3
    6340:	01177e63          	bgeu	a4,a7,635c <__udivdi3+0x3c4>
    6344:	00ee0733          	add	a4,t3,a4
    6348:	fff58693          	addi	a3,a1,-1
    634c:	0dc76463          	bltu	a4,t3,6414 <__udivdi3+0x47c>
    6350:	0d177263          	bgeu	a4,a7,6414 <__udivdi3+0x47c>
    6354:	ffe58593          	addi	a1,a1,-2
    6358:	01c70733          	add	a4,a4,t3
    635c:	01079793          	slli	a5,a5,0x10
    6360:	00010eb7          	lui	t4,0x10
    6364:	00b7e7b3          	or	a5,a5,a1
    6368:	fffe8693          	addi	a3,t4,-1 # ffff <game+0x807f>
    636c:	00d7f5b3          	and	a1,a5,a3
    6370:	0107d313          	srli	t1,a5,0x10
    6374:	00d676b3          	and	a3,a2,a3
    6378:	01065613          	srli	a2,a2,0x10
    637c:	02d58e33          	mul	t3,a1,a3
    6380:	41170733          	sub	a4,a4,a7
    6384:	02d306b3          	mul	a3,t1,a3
    6388:	010e5893          	srli	a7,t3,0x10
    638c:	02c585b3          	mul	a1,a1,a2
    6390:	00d585b3          	add	a1,a1,a3
    6394:	00b885b3          	add	a1,a7,a1
    6398:	02c30333          	mul	t1,t1,a2
    639c:	00d5f463          	bgeu	a1,a3,63a4 <__udivdi3+0x40c>
    63a0:	01d30333          	add	t1,t1,t4
    63a4:	0105d693          	srli	a3,a1,0x10
    63a8:	006686b3          	add	a3,a3,t1
    63ac:	02d76a63          	bltu	a4,a3,63e0 <__udivdi3+0x448>
    63b0:	00d70863          	beq	a4,a3,63c0 <__udivdi3+0x428>
    63b4:	00078513          	mv	a0,a5
    63b8:	00000593          	li	a1,0
    63bc:	00008067          	ret
    63c0:	000106b7          	lui	a3,0x10
    63c4:	fff68693          	addi	a3,a3,-1 # ffff <game+0x807f>
    63c8:	00d5f733          	and	a4,a1,a3
    63cc:	01071713          	slli	a4,a4,0x10
    63d0:	00de7e33          	and	t3,t3,a3
    63d4:	01051533          	sll	a0,a0,a6
    63d8:	01c70733          	add	a4,a4,t3
    63dc:	fce57ce3          	bgeu	a0,a4,63b4 <__udivdi3+0x41c>
    63e0:	fff78513          	addi	a0,a5,-1
    63e4:	00000593          	li	a1,0
    63e8:	00008067          	ret
    63ec:	010007b7          	lui	a5,0x1000
    63f0:	04f67a63          	bgeu	a2,a5,6444 <__udivdi3+0x4ac>
    63f4:	01065693          	srli	a3,a2,0x10
    63f8:	01000713          	li	a4,16
    63fc:	d0dff06f          	j	6108 <__udivdi3+0x170>
    6400:	00000593          	li	a1,0
    6404:	00100513          	li	a0,1
    6408:	00008067          	ret
    640c:	00070513          	mv	a0,a4
    6410:	e71ff06f          	j	6280 <__udivdi3+0x2e8>
    6414:	00068593          	mv	a1,a3
    6418:	f45ff06f          	j	635c <__udivdi3+0x3c4>
    641c:	00050e13          	mv	t3,a0
    6420:	e25ff06f          	j	6244 <__udivdi3+0x2ac>
    6424:	00088793          	mv	a5,a7
    6428:	ef9ff06f          	j	6320 <__udivdi3+0x388>
    642c:	ffe50513          	addi	a0,a0,-2
    6430:	010787b3          	add	a5,a5,a6
    6434:	d39ff06f          	j	616c <__udivdi3+0x1d4>
    6438:	ffe50513          	addi	a0,a0,-2
    643c:	010787b3          	add	a5,a5,a6
    6440:	bfdff06f          	j	603c <__udivdi3+0xa4>
    6444:	01865693          	srli	a3,a2,0x18
    6448:	01800713          	li	a4,24
    644c:	cbdff06f          	j	6108 <__udivdi3+0x170>

00006450 <__umoddi3>:
    6450:	00060813          	mv	a6,a2
    6454:	00050893          	mv	a7,a0
    6458:	00058313          	mv	t1,a1
    645c:	00058713          	mv	a4,a1
    6460:	0c069a63          	bnez	a3,6534 <__umoddi3+0xe4>
    6464:	12c5fe63          	bgeu	a1,a2,65a0 <__umoddi3+0x150>
    6468:	000107b7          	lui	a5,0x10
    646c:	1ef66063          	bltu	a2,a5,664c <__umoddi3+0x1fc>
    6470:	010007b7          	lui	a5,0x1000
    6474:	00f637b3          	sltu	a5,a2,a5
    6478:	40f007b3          	neg	a5,a5
    647c:	ff87f793          	andi	a5,a5,-8
    6480:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe5048>
    6484:	00f65333          	srl	t1,a2,a5
    6488:	00000697          	auipc	a3,0x0
    648c:	7d068693          	addi	a3,a3,2000 # 6c58 <__clz_tab>
    6490:	006686b3          	add	a3,a3,t1
    6494:	0006c683          	lbu	a3,0(a3)
    6498:	02000313          	li	t1,32
    649c:	00f687b3          	add	a5,a3,a5
    64a0:	40f306b3          	sub	a3,t1,a5
    64a4:	00f30c63          	beq	t1,a5,64bc <__umoddi3+0x6c>
    64a8:	00d59733          	sll	a4,a1,a3
    64ac:	00f557b3          	srl	a5,a0,a5
    64b0:	00d61833          	sll	a6,a2,a3
    64b4:	00e7e733          	or	a4,a5,a4
    64b8:	00d518b3          	sll	a7,a0,a3
    64bc:	01085593          	srli	a1,a6,0x10
    64c0:	02b75633          	divu	a2,a4,a1
    64c4:	01081313          	slli	t1,a6,0x10
    64c8:	01035313          	srli	t1,t1,0x10
    64cc:	0108d793          	srli	a5,a7,0x10
    64d0:	02b77733          	remu	a4,a4,a1
    64d4:	02660633          	mul	a2,a2,t1
    64d8:	01071713          	slli	a4,a4,0x10
    64dc:	00e7e7b3          	or	a5,a5,a4
    64e0:	00c7f863          	bgeu	a5,a2,64f0 <__umoddi3+0xa0>
    64e4:	00f807b3          	add	a5,a6,a5
    64e8:	0107e463          	bltu	a5,a6,64f0 <__umoddi3+0xa0>
    64ec:	3cc7e463          	bltu	a5,a2,68b4 <__umoddi3+0x464>
    64f0:	40c787b3          	sub	a5,a5,a2
    64f4:	02b7d733          	divu	a4,a5,a1
    64f8:	01089513          	slli	a0,a7,0x10
    64fc:	01055513          	srli	a0,a0,0x10
    6500:	02b7f7b3          	remu	a5,a5,a1
    6504:	02670733          	mul	a4,a4,t1
    6508:	01079793          	slli	a5,a5,0x10
    650c:	00f56533          	or	a0,a0,a5
    6510:	00e57a63          	bgeu	a0,a4,6524 <__umoddi3+0xd4>
    6514:	00a80533          	add	a0,a6,a0
    6518:	01056663          	bltu	a0,a6,6524 <__umoddi3+0xd4>
    651c:	00e57463          	bgeu	a0,a4,6524 <__umoddi3+0xd4>
    6520:	01050533          	add	a0,a0,a6
    6524:	40e50533          	sub	a0,a0,a4
    6528:	00d55533          	srl	a0,a0,a3
    652c:	00000593          	li	a1,0
    6530:	00008067          	ret
    6534:	00d5f463          	bgeu	a1,a3,653c <__umoddi3+0xec>
    6538:	00008067          	ret
    653c:	000107b7          	lui	a5,0x10
    6540:	1cf6e863          	bltu	a3,a5,6710 <__umoddi3+0x2c0>
    6544:	010007b7          	lui	a5,0x1000
    6548:	00f6b7b3          	sltu	a5,a3,a5
    654c:	40f007b3          	neg	a5,a5
    6550:	ff87f793          	andi	a5,a5,-8
    6554:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe5048>
    6558:	00f6d833          	srl	a6,a3,a5
    655c:	00000717          	auipc	a4,0x0
    6560:	6fc70713          	addi	a4,a4,1788 # 6c58 <__clz_tab>
    6564:	01070733          	add	a4,a4,a6
    6568:	00074703          	lbu	a4,0(a4)
    656c:	02000e13          	li	t3,32
    6570:	00f70733          	add	a4,a4,a5
    6574:	40ee0833          	sub	a6,t3,a4
    6578:	1cee1463          	bne	t3,a4,6740 <__umoddi3+0x2f0>
    657c:	00b6e463          	bltu	a3,a1,6584 <__umoddi3+0x134>
    6580:	00c56a63          	bltu	a0,a2,6594 <__umoddi3+0x144>
    6584:	40c508b3          	sub	a7,a0,a2
    6588:	40d586b3          	sub	a3,a1,a3
    658c:	01153333          	sltu	t1,a0,a7
    6590:	40668333          	sub	t1,a3,t1
    6594:	00088513          	mv	a0,a7
    6598:	00030593          	mv	a1,t1
    659c:	00008067          	ret
    65a0:	0a060e63          	beqz	a2,665c <__umoddi3+0x20c>
    65a4:	000107b7          	lui	a5,0x10
    65a8:	2ef67463          	bgeu	a2,a5,6890 <__umoddi3+0x440>
    65ac:	10063713          	sltiu	a4,a2,256
    65b0:	00174713          	xori	a4,a4,1
    65b4:	00371713          	slli	a4,a4,0x3
    65b8:	00e656b3          	srl	a3,a2,a4
    65bc:	00000797          	auipc	a5,0x0
    65c0:	69c78793          	addi	a5,a5,1692 # 6c58 <__clz_tab>
    65c4:	00d787b3          	add	a5,a5,a3
    65c8:	0007c783          	lbu	a5,0(a5)
    65cc:	02000313          	li	t1,32
    65d0:	00e787b3          	add	a5,a5,a4
    65d4:	40f306b3          	sub	a3,t1,a5
    65d8:	0af31663          	bne	t1,a5,6684 <__umoddi3+0x234>
    65dc:	40c58733          	sub	a4,a1,a2
    65e0:	01065313          	srli	t1,a2,0x10
    65e4:	01061613          	slli	a2,a2,0x10
    65e8:	01065613          	srli	a2,a2,0x10
    65ec:	026755b3          	divu	a1,a4,t1
    65f0:	0108d793          	srli	a5,a7,0x10
    65f4:	02677733          	remu	a4,a4,t1
    65f8:	02c585b3          	mul	a1,a1,a2
    65fc:	01071713          	slli	a4,a4,0x10
    6600:	00e7e7b3          	or	a5,a5,a4
    6604:	00b7fa63          	bgeu	a5,a1,6618 <__umoddi3+0x1c8>
    6608:	00f807b3          	add	a5,a6,a5
    660c:	0107e663          	bltu	a5,a6,6618 <__umoddi3+0x1c8>
    6610:	00b7f463          	bgeu	a5,a1,6618 <__umoddi3+0x1c8>
    6614:	010787b3          	add	a5,a5,a6
    6618:	40b787b3          	sub	a5,a5,a1
    661c:	0267d733          	divu	a4,a5,t1
    6620:	01089893          	slli	a7,a7,0x10
    6624:	0108d893          	srli	a7,a7,0x10
    6628:	0267f7b3          	remu	a5,a5,t1
    662c:	02c70733          	mul	a4,a4,a2
    6630:	01079513          	slli	a0,a5,0x10
    6634:	00a8e533          	or	a0,a7,a0
    6638:	ece56ee3          	bltu	a0,a4,6514 <__umoddi3+0xc4>
    663c:	40e50533          	sub	a0,a0,a4
    6640:	00d55533          	srl	a0,a0,a3
    6644:	00000593          	li	a1,0
    6648:	00008067          	ret
    664c:	10063793          	sltiu	a5,a2,256
    6650:	0017c793          	xori	a5,a5,1
    6654:	00379793          	slli	a5,a5,0x3
    6658:	e2dff06f          	j	6484 <__umoddi3+0x34>
    665c:	00000693          	li	a3,0
    6660:	00000797          	auipc	a5,0x0
    6664:	5f878793          	addi	a5,a5,1528 # 6c58 <__clz_tab>
    6668:	00d787b3          	add	a5,a5,a3
    666c:	0007c783          	lbu	a5,0(a5)
    6670:	00000713          	li	a4,0
    6674:	02000313          	li	t1,32
    6678:	00e787b3          	add	a5,a5,a4
    667c:	40f306b3          	sub	a3,t1,a5
    6680:	f4f30ee3          	beq	t1,a5,65dc <__umoddi3+0x18c>
    6684:	00d61833          	sll	a6,a2,a3
    6688:	00f5de33          	srl	t3,a1,a5
    668c:	01085313          	srli	t1,a6,0x10
    6690:	026e5eb3          	divu	t4,t3,t1
    6694:	01081613          	slli	a2,a6,0x10
    6698:	00d595b3          	sll	a1,a1,a3
    669c:	00f55733          	srl	a4,a0,a5
    66a0:	01065613          	srli	a2,a2,0x10
    66a4:	00b76733          	or	a4,a4,a1
    66a8:	01075793          	srli	a5,a4,0x10
    66ac:	00d518b3          	sll	a7,a0,a3
    66b0:	026e7e33          	remu	t3,t3,t1
    66b4:	02ce85b3          	mul	a1,t4,a2
    66b8:	010e1e13          	slli	t3,t3,0x10
    66bc:	01c7e7b3          	or	a5,a5,t3
    66c0:	00b7fa63          	bgeu	a5,a1,66d4 <__umoddi3+0x284>
    66c4:	00f807b3          	add	a5,a6,a5
    66c8:	0107e663          	bltu	a5,a6,66d4 <__umoddi3+0x284>
    66cc:	00b7f463          	bgeu	a5,a1,66d4 <__umoddi3+0x284>
    66d0:	010787b3          	add	a5,a5,a6
    66d4:	40b787b3          	sub	a5,a5,a1
    66d8:	0267d5b3          	divu	a1,a5,t1
    66dc:	01071713          	slli	a4,a4,0x10
    66e0:	01075713          	srli	a4,a4,0x10
    66e4:	0267f7b3          	remu	a5,a5,t1
    66e8:	02c585b3          	mul	a1,a1,a2
    66ec:	01079793          	slli	a5,a5,0x10
    66f0:	00f76733          	or	a4,a4,a5
    66f4:	00b77a63          	bgeu	a4,a1,6708 <__umoddi3+0x2b8>
    66f8:	00e80733          	add	a4,a6,a4
    66fc:	01076663          	bltu	a4,a6,6708 <__umoddi3+0x2b8>
    6700:	00b77463          	bgeu	a4,a1,6708 <__umoddi3+0x2b8>
    6704:	01070733          	add	a4,a4,a6
    6708:	40b70733          	sub	a4,a4,a1
    670c:	ee1ff06f          	j	65ec <__umoddi3+0x19c>
    6710:	1006b793          	sltiu	a5,a3,256
    6714:	0017c793          	xori	a5,a5,1
    6718:	00379793          	slli	a5,a5,0x3
    671c:	00f6d833          	srl	a6,a3,a5
    6720:	00000717          	auipc	a4,0x0
    6724:	53870713          	addi	a4,a4,1336 # 6c58 <__clz_tab>
    6728:	01070733          	add	a4,a4,a6
    672c:	00074703          	lbu	a4,0(a4)
    6730:	02000e13          	li	t3,32
    6734:	00f70733          	add	a4,a4,a5
    6738:	40ee0833          	sub	a6,t3,a4
    673c:	e4ee00e3          	beq	t3,a4,657c <__umoddi3+0x12c>
    6740:	010696b3          	sll	a3,a3,a6
    6744:	00e658b3          	srl	a7,a2,a4
    6748:	00d8e8b3          	or	a7,a7,a3
    674c:	00e5de33          	srl	t3,a1,a4
    6750:	0108df13          	srli	t5,a7,0x10
    6754:	03ee57b3          	divu	a5,t3,t5
    6758:	01089e93          	slli	t4,a7,0x10
    675c:	010ede93          	srli	t4,t4,0x10
    6760:	00e556b3          	srl	a3,a0,a4
    6764:	01051333          	sll	t1,a0,a6
    6768:	010595b3          	sll	a1,a1,a6
    676c:	00b6e5b3          	or	a1,a3,a1
    6770:	0105d693          	srli	a3,a1,0x10
    6774:	01061633          	sll	a2,a2,a6
    6778:	03ee7e33          	remu	t3,t3,t5
    677c:	02fe8533          	mul	a0,t4,a5
    6780:	010e1e13          	slli	t3,t3,0x10
    6784:	01c6e6b3          	or	a3,a3,t3
    6788:	00a6fe63          	bgeu	a3,a0,67a4 <__umoddi3+0x354>
    678c:	00d886b3          	add	a3,a7,a3
    6790:	fff78e13          	addi	t3,a5,-1
    6794:	1116ec63          	bltu	a3,a7,68ac <__umoddi3+0x45c>
    6798:	10a6fa63          	bgeu	a3,a0,68ac <__umoddi3+0x45c>
    679c:	ffe78793          	addi	a5,a5,-2
    67a0:	011686b3          	add	a3,a3,a7
    67a4:	40a686b3          	sub	a3,a3,a0
    67a8:	03e6d533          	divu	a0,a3,t5
    67ac:	01059593          	slli	a1,a1,0x10
    67b0:	0105d593          	srli	a1,a1,0x10
    67b4:	03e6f6b3          	remu	a3,a3,t5
    67b8:	02ae8eb3          	mul	t4,t4,a0
    67bc:	01069693          	slli	a3,a3,0x10
    67c0:	00d5e5b3          	or	a1,a1,a3
    67c4:	01d5fe63          	bgeu	a1,t4,67e0 <__umoddi3+0x390>
    67c8:	00b885b3          	add	a1,a7,a1
    67cc:	fff50693          	addi	a3,a0,-1
    67d0:	0d15ea63          	bltu	a1,a7,68a4 <__umoddi3+0x454>
    67d4:	0dd5f863          	bgeu	a1,t4,68a4 <__umoddi3+0x454>
    67d8:	ffe50513          	addi	a0,a0,-2
    67dc:	011585b3          	add	a1,a1,a7
    67e0:	01079693          	slli	a3,a5,0x10
    67e4:	000102b7          	lui	t0,0x10
    67e8:	00a6e6b3          	or	a3,a3,a0
    67ec:	fff28513          	addi	a0,t0,-1 # ffff <game+0x807f>
    67f0:	00a6fe33          	and	t3,a3,a0
    67f4:	01065f93          	srli	t6,a2,0x10
    67f8:	0106d693          	srli	a3,a3,0x10
    67fc:	00a67533          	and	a0,a2,a0
    6800:	02ae0f33          	mul	t5,t3,a0
    6804:	41d585b3          	sub	a1,a1,t4
    6808:	02a68533          	mul	a0,a3,a0
    680c:	010f5793          	srli	a5,t5,0x10
    6810:	03fe0e33          	mul	t3,t3,t6
    6814:	00ae0e33          	add	t3,t3,a0
    6818:	01c787b3          	add	a5,a5,t3
    681c:	03f686b3          	mul	a3,a3,t6
    6820:	00a7f463          	bgeu	a5,a0,6828 <__umoddi3+0x3d8>
    6824:	005686b3          	add	a3,a3,t0
    6828:	00010eb7          	lui	t4,0x10
    682c:	fffe8e93          	addi	t4,t4,-1 # ffff <game+0x807f>
    6830:	01d7f533          	and	a0,a5,t4
    6834:	0107de13          	srli	t3,a5,0x10
    6838:	01051513          	slli	a0,a0,0x10
    683c:	01df7f33          	and	t5,t5,t4
    6840:	00de07b3          	add	a5,t3,a3
    6844:	01e50533          	add	a0,a0,t5
    6848:	02f5e863          	bltu	a1,a5,6878 <__umoddi3+0x428>
    684c:	02f58463          	beq	a1,a5,6874 <__umoddi3+0x424>
    6850:	40a30533          	sub	a0,t1,a0
    6854:	00a33333          	sltu	t1,t1,a0
    6858:	40f585b3          	sub	a1,a1,a5
    685c:	406585b3          	sub	a1,a1,t1
    6860:	00e59733          	sll	a4,a1,a4
    6864:	01055533          	srl	a0,a0,a6
    6868:	00a76533          	or	a0,a4,a0
    686c:	0105d5b3          	srl	a1,a1,a6
    6870:	00008067          	ret
    6874:	fca37ee3          	bgeu	t1,a0,6850 <__umoddi3+0x400>
    6878:	40c50633          	sub	a2,a0,a2
    687c:	00c53533          	sltu	a0,a0,a2
    6880:	011508b3          	add	a7,a0,a7
    6884:	411787b3          	sub	a5,a5,a7
    6888:	00060513          	mv	a0,a2
    688c:	fc5ff06f          	j	6850 <__umoddi3+0x400>
    6890:	010007b7          	lui	a5,0x1000
    6894:	02f67463          	bgeu	a2,a5,68bc <__umoddi3+0x46c>
    6898:	01065693          	srli	a3,a2,0x10
    689c:	01000713          	li	a4,16
    68a0:	d1dff06f          	j	65bc <__umoddi3+0x16c>
    68a4:	00068513          	mv	a0,a3
    68a8:	f39ff06f          	j	67e0 <__umoddi3+0x390>
    68ac:	000e0793          	mv	a5,t3
    68b0:	ef5ff06f          	j	67a4 <__umoddi3+0x354>
    68b4:	010787b3          	add	a5,a5,a6
    68b8:	c39ff06f          	j	64f0 <__umoddi3+0xa0>
    68bc:	01865693          	srli	a3,a2,0x18
    68c0:	01800713          	li	a4,24
    68c4:	cf9ff06f          	j	65bc <__umoddi3+0x16c>
