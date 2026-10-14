
C:\Users\jinch\OneDrive\Competition\FPGA\Engine\build\platform_software\soc_game_live\soc_game_live.elf:     file format elf32-littleriscv


Disassembly of section .init:

00001000 <_start>:
    1000:	00007197          	auipc	gp,0x7
    1004:	ed018193          	addi	gp,gp,-304 # 7ed0 <__global_pointer$>

00001008 <init>:
    1008:	0001a117          	auipc	sp,0x1a
    100c:	b1810113          	addi	sp,sp,-1256 # 1ab20 <__freertos_irq_stack_top>
    1010:	00006517          	auipc	a0,0x6
    1014:	13450513          	addi	a0,a0,308 # 7144 <sine>
    1018:	00006597          	auipc	a1,0x6
    101c:	12c58593          	addi	a1,a1,300 # 7144 <sine>
    1020:	82418613          	addi	a2,gp,-2012 # 76f4 <__bss_start>
    1024:	00c5fc63          	bgeu	a1,a2,103c <init+0x34>
    1028:	00052283          	lw	t0,0(a0)
    102c:	0055a023          	sw	t0,0(a1)
    1030:	00450513          	addi	a0,a0,4
    1034:	00458593          	addi	a1,a1,4
    1038:	fec5e8e3          	bltu	a1,a2,1028 <init+0x20>
    103c:	82418513          	addi	a0,gp,-2012 # 76f4 <__bss_start>
    1040:	00019597          	auipc	a1,0x19
    1044:	ae058593          	addi	a1,a1,-1312 # 19b20 <_end>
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
    106c:	3980406f          	j	5404 <game_run>

00001070 <engine_set_window>:
    1070:	02c5f663          	bgeu	a1,a2,109c <engine_set_window+0x2c>
    1074:	100007b7          	lui	a5,0x10000
    1078:	02c7e263          	bltu	a5,a2,109c <engine_set_window+0x2c>
    107c:	00c52783          	lw	a5,12(a0)
    1080:	0017f793          	andi	a5,a5,1
    1084:	02079063          	bnez	a5,10a4 <engine_set_window+0x34>
    1088:	04b52023          	sw	a1,64(a0)
    108c:	04c52223          	sw	a2,68(a0)
    1090:	0ff0000f          	fence
    1094:	00000513          	li	a0,0
    1098:	00008067          	ret
    109c:	ffe00513          	li	a0,-2
    10a0:	00008067          	ret
    10a4:	fff00513          	li	a0,-1
    10a8:	00008067          	ret

000010ac <engine_set_source_window>:
    10ac:	02c5f663          	bgeu	a1,a2,10d8 <engine_set_source_window+0x2c>
    10b0:	100007b7          	lui	a5,0x10000
    10b4:	02c7e263          	bltu	a5,a2,10d8 <engine_set_source_window+0x2c>
    10b8:	00c52783          	lw	a5,12(a0)
    10bc:	0017f793          	andi	a5,a5,1
    10c0:	02079063          	bnez	a5,10e0 <engine_set_source_window+0x34>
    10c4:	04b52423          	sw	a1,72(a0)
    10c8:	04c52623          	sw	a2,76(a0)
    10cc:	0ff0000f          	fence
    10d0:	00000513          	li	a0,0
    10d4:	00008067          	ret
    10d8:	ffe00513          	li	a0,-2
    10dc:	00008067          	ret
    10e0:	fff00513          	li	a0,-1
    10e4:	00008067          	ret

000010e8 <engine_begin_frame>:
    10e8:	00c52783          	lw	a5,12(a0)
    10ec:	0017f793          	andi	a5,a5,1
    10f0:	00079c63          	bnez	a5,1108 <engine_begin_frame+0x20>
    10f4:	00100793          	li	a5,1
    10f8:	06f52e23          	sw	a5,124(a0)
    10fc:	0ff0000f          	fence
    1100:	00000513          	li	a0,0
    1104:	00008067          	ret
    1108:	fff00513          	li	a0,-1
    110c:	00008067          	ret

00001110 <engine_cache_configure>:
    1110:	00d667b3          	or	a5,a2,a3
    1114:	00b7e7b3          	or	a5,a5,a1
    1118:	00100713          	li	a4,1
    111c:	02f76863          	bltu	a4,a5,114c <engine_cache_configure+0x3c>
    1120:	00c52783          	lw	a5,12(a0)
    1124:	0017f793          	andi	a5,a5,1
    1128:	02079663          	bnez	a5,1154 <engine_cache_configure+0x44>
    112c:	00161613          	slli	a2,a2,0x1
    1130:	00b665b3          	or	a1,a2,a1
    1134:	00269693          	slli	a3,a3,0x2
    1138:	00d5e5b3          	or	a1,a1,a3
    113c:	0ab52423          	sw	a1,168(a0)
    1140:	0ff0000f          	fence
    1144:	00000513          	li	a0,0
    1148:	00008067          	ret
    114c:	ffe00513          	li	a0,-2
    1150:	00008067          	ret
    1154:	fff00513          	li	a0,-1
    1158:	00008067          	ret

0000115c <engine_queue_space>:
    115c:	08852783          	lw	a5,136(a0)
    1160:	00800513          	li	a0,8
    1164:	40f50533          	sub	a0,a0,a5
    1168:	00008067          	ret

0000116c <engine_cache_policy>:
    116c:	00c5e7b3          	or	a5,a1,a2
    1170:	07f7f793          	andi	a5,a5,127
    1174:	04079a63          	bnez	a5,11c8 <engine_cache_policy+0x5c>
    1178:	04b66863          	bltu	a2,a1,11c8 <engine_cache_policy+0x5c>
    117c:	100007b7          	lui	a5,0x10000
    1180:	04c7e463          	bltu	a5,a2,11c8 <engine_cache_policy+0x5c>
    1184:	40b607b3          	sub	a5,a2,a1
    1188:	00008737          	lui	a4,0x8
    118c:	02f76e63          	bltu	a4,a5,11c8 <engine_cache_policy+0x5c>
    1190:	000107b7          	lui	a5,0x10
    1194:	02f6fa63          	bgeu	a3,a5,11c8 <engine_cache_policy+0x5c>
    1198:	00452703          	lw	a4,4(a0)
    119c:	000507b7          	lui	a5,0x50
    11a0:	02f71863          	bne	a4,a5,11d0 <engine_cache_policy+0x64>
    11a4:	00c52783          	lw	a5,12(a0)
    11a8:	0017f793          	andi	a5,a5,1
    11ac:	02079663          	bnez	a5,11d8 <engine_cache_policy+0x6c>
    11b0:	0cb52823          	sw	a1,208(a0)
    11b4:	0cc52a23          	sw	a2,212(a0)
    11b8:	0cd52c23          	sw	a3,216(a0)
    11bc:	0ff0000f          	fence
    11c0:	00000513          	li	a0,0
    11c4:	00008067          	ret
    11c8:	ffe00513          	li	a0,-2
    11cc:	00008067          	ret
    11d0:	ffd00513          	li	a0,-3
    11d4:	00008067          	ret
    11d8:	fff00513          	li	a0,-1
    11dc:	00008067          	ret

000011e0 <engine_rect_submit>:
    11e0:	01812f03          	lw	t5,24(sp)
    11e4:	01412f83          	lw	t6,20(sp)
    11e8:	00050313          	mv	t1,a0
    11ec:	100f0a63          	beqz	t5,1300 <engine_rect_submit+0x120>
    11f0:	10060863          	beqz	a2,1300 <engine_rect_submit+0x120>
    11f4:	fff58e93          	addi	t4,a1,-1
    11f8:	00300513          	li	a0,3
    11fc:	11d56263          	bltu	a0,t4,1300 <engine_rect_submit+0x120>
    1200:	00100513          	li	a0,1
    1204:	10a58263          	beq	a1,a0,1308 <engine_rect_submit+0x128>
    1208:	0e078c63          	beqz	a5,1300 <engine_rect_submit+0x120>
    120c:	0ff56a63          	bltu	a0,t6,1300 <engine_rect_submit+0x120>
    1210:	0e0f9463          	bnez	t6,12f8 <engine_rect_submit+0x118>
    1214:	00032283          	lw	t0,0(t1)
    1218:	32474e37          	lui	t3,0x32474
    121c:	00100513          	li	a0,1
    1220:	345e0e13          	addi	t3,t3,837 # 32474345 <__freertos_irq_stack_top+0x32459825>
    1224:	01d51533          	sll	a0,a0,t4
    1228:	0fc29e63          	bne	t0,t3,1324 <engine_rect_submit+0x144>
    122c:	00432e83          	lw	t4,4(t1)
    1230:	00050e37          	lui	t3,0x50
    1234:	0fce9863          	bne	t4,t3,1324 <engine_rect_submit+0x144>
    1238:	00832e03          	lw	t3,8(t1)
    123c:	01056513          	ori	a0,a0,16
    1240:	01c57e33          	and	t3,a0,t3
    1244:	0fc51063          	bne	a0,t3,1324 <engine_rect_submit+0x144>
    1248:	00c32503          	lw	a0,12(t1)
    124c:	00257513          	andi	a0,a0,2
    1250:	0c051e63          	bnez	a0,132c <engine_rect_submit+0x14c>
    1254:	00b32823          	sw	a1,16(t1)
    1258:	0a078e63          	beqz	a5,1314 <engine_rect_submit+0x134>
    125c:	0007a583          	lw	a1,0(a5) # 50000 <__freertos_irq_stack_top+0x354e0>
    1260:	00b32a23          	sw	a1,20(t1)
    1264:	00c7a583          	lw	a1,12(a5)
    1268:	02b32223          	sw	a1,36(t1)
    126c:	0047a583          	lw	a1,4(a5)
    1270:	04b32c23          	sw	a1,88(t1)
    1274:	0087a503          	lw	a0,8(a5)
    1278:	04a32e23          	sw	a0,92(t1)
    127c:	07032423          	sw	a6,104(t1)
    1280:	07132623          	sw	a7,108(t1)
    1284:	00062783          	lw	a5,0(a2)
    1288:	00f32c23          	sw	a5,24(t1)
    128c:	00c62783          	lw	a5,12(a2)
    1290:	02f32423          	sw	a5,40(t1)
    1294:	00462783          	lw	a5,4(a2)
    1298:	04f32823          	sw	a5,80(t1)
    129c:	00862783          	lw	a5,8(a2)
    12a0:	04f32a23          	sw	a5,84(t1)
    12a4:	00012783          	lw	a5,0(sp)
    12a8:	06d32023          	sw	a3,96(t1)
    12ac:	06e32223          	sw	a4,100(t1)
    12b0:	00f32e23          	sw	a5,28(t1)
    12b4:	00412783          	lw	a5,4(sp)
    12b8:	02f32023          	sw	a5,32(t1)
    12bc:	00815783          	lhu	a5,8(sp)
    12c0:	02f32623          	sw	a5,44(t1)
    12c4:	00c15783          	lhu	a5,12(sp)
    12c8:	06f32823          	sw	a5,112(t1)
    12cc:	01014783          	lbu	a5,16(sp)
    12d0:	06f32a23          	sw	a5,116(t1)
    12d4:	07f32c23          	sw	t6,120(t1)
    12d8:	0ff0000f          	fence
    12dc:	00100793          	li	a5,1
    12e0:	02f32823          	sw	a5,48(t1)
    12e4:	0ff0000f          	fence
    12e8:	03432783          	lw	a5,52(t1)
    12ec:	00000513          	li	a0,0
    12f0:	00ff2023          	sw	a5,0(t5)
    12f4:	00008067          	ret
    12f8:	00400513          	li	a0,4
    12fc:	f0a58ce3          	beq	a1,a0,1214 <engine_rect_submit+0x34>
    1300:	ffe00513          	li	a0,-2
    1304:	00008067          	ret
    1308:	ffe00513          	li	a0,-2
    130c:	f00f84e3          	beqz	t6,1214 <engine_rect_submit+0x34>
    1310:	00008067          	ret
    1314:	00032a23          	sw	zero,20(t1)
    1318:	02032223          	sw	zero,36(t1)
    131c:	04032c23          	sw	zero,88(t1)
    1320:	f59ff06f          	j	1278 <engine_rect_submit+0x98>
    1324:	ffd00513          	li	a0,-3
    1328:	00008067          	ret
    132c:	fff00513          	li	a0,-1
    1330:	00008067          	ret

00001334 <engine_fill_submit>:
    1334:	fc010113          	addi	sp,sp,-64
    1338:	00070e93          	mv	t4,a4
    133c:	0ff00713          	li	a4,255
    1340:	00060e13          	mv	t3,a2
    1344:	00068313          	mv	t1,a3
    1348:	00058f13          	mv	t5,a1
    134c:	01012c23          	sw	a6,24(sp)
    1350:	00e12823          	sw	a4,16(sp)
    1354:	00f12423          	sw	a5,8(sp)
    1358:	00d12223          	sw	a3,4(sp)
    135c:	00c12023          	sw	a2,0(sp)
    1360:	00012a23          	sw	zero,20(sp)
    1364:	00012623          	sw	zero,12(sp)
    1368:	02010613          	addi	a2,sp,32
    136c:	00000893          	li	a7,0
    1370:	00000813          	li	a6,0
    1374:	00000793          	li	a5,0
    1378:	00000713          	li	a4,0
    137c:	00000693          	li	a3,0
    1380:	00100593          	li	a1,1
    1384:	02112e23          	sw	ra,60(sp)
    1388:	03e12023          	sw	t5,32(sp)
    138c:	03c12223          	sw	t3,36(sp)
    1390:	02612423          	sw	t1,40(sp)
    1394:	03d12623          	sw	t4,44(sp)
    1398:	e49ff0ef          	jal	ra,11e0 <engine_rect_submit>
    139c:	03c12083          	lw	ra,60(sp)
    13a0:	04010113          	addi	sp,sp,64
    13a4:	00008067          	ret

000013a8 <engine_poll>:
    13a8:	00050793          	mv	a5,a0
    13ac:	04060063          	beqz	a2,13ec <engine_poll+0x44>
    13b0:	03852703          	lw	a4,56(a0)
    13b4:	00000513          	li	a0,0
    13b8:	40b70733          	sub	a4,a4,a1
    13bc:	02074a63          	bltz	a4,13f0 <engine_poll+0x48>
    13c0:	0ff0000f          	fence
    13c4:	0847a703          	lw	a4,132(a5)
    13c8:	0807a783          	lw	a5,128(a5)
    13cc:	00070a63          	beqz	a4,13e0 <engine_poll+0x38>
    13d0:	40f585b3          	sub	a1,a1,a5
    13d4:	fff5c593          	not	a1,a1
    13d8:	41f5d593          	srai	a1,a1,0x1f
    13dc:	00b77733          	and	a4,a4,a1
    13e0:	00e62023          	sw	a4,0(a2)
    13e4:	00100513          	li	a0,1
    13e8:	00008067          	ret
    13ec:	ffe00513          	li	a0,-2
    13f0:	00008067          	ret

000013f4 <display_configure>:
    13f4:	00052803          	lw	a6,0(a0)
    13f8:	445357b7          	lui	a5,0x44535
    13fc:	03178793          	addi	a5,a5,49 # 44535031 <__freertos_irq_stack_top+0x4451a511>
    1400:	0cf81463          	bne	a6,a5,14c8 <display_configure+0xd4>
    1404:	00452803          	lw	a6,4(a0)
    1408:	000307b7          	lui	a5,0x30
    140c:	0af81e63          	bne	a6,a5,14c8 <display_configure+0xd4>
    1410:	00852783          	lw	a5,8(a0)
    1414:	0017f813          	andi	a6,a5,1
    1418:	0a081463          	bnez	a6,14c0 <display_configure+0xcc>
    141c:	0087f793          	andi	a5,a5,8
    1420:	0a079863          	bnez	a5,14d0 <display_configure+0xdc>
    1424:	00c52783          	lw	a5,12(a0)
    1428:	01052803          	lw	a6,16(a0)
    142c:	08078a63          	beqz	a5,14c0 <display_configure+0xcc>
    1430:	08080863          	beqz	a6,14c0 <display_configure+0xcc>
    1434:	00d668b3          	or	a7,a2,a3
    1438:	00b8e8b3          	or	a7,a7,a1
    143c:	00f8f893          	andi	a7,a7,15
    1440:	08089063          	bnez	a7,14c0 <display_configure+0xcc>
    1444:	00179793          	slli	a5,a5,0x1
    1448:	06f6ec63          	bltu	a3,a5,14c0 <display_configure+0xcc>
    144c:	fff80813          	addi	a6,a6,-1
    1450:	02d808b3          	mul	a7,a6,a3
    1454:	02d83833          	mulhu	a6,a6,a3
    1458:	00f887b3          	add	a5,a7,a5
    145c:	0117b8b3          	sltu	a7,a5,a7
    1460:	00f58eb3          	add	t4,a1,a5
    1464:	00beb333          	sltu	t1,t4,a1
    1468:	00f607b3          	add	a5,a2,a5
    146c:	00c7be33          	sltu	t3,a5,a2
    1470:	01088833          	add	a6,a7,a6
    1474:	010308b3          	add	a7,t1,a6
    1478:	010e0e33          	add	t3,t3,a6
    147c:	04089263          	bnez	a7,14c0 <display_configure+0xcc>
    1480:	10000837          	lui	a6,0x10000
    1484:	03d86e63          	bltu	a6,t4,14c0 <display_configure+0xcc>
    1488:	020e1c63          	bnez	t3,14c0 <display_configure+0xcc>
    148c:	02f86a63          	bltu	a6,a5,14c0 <display_configure+0xcc>
    1490:	01d67463          	bgeu	a2,t4,1498 <display_configure+0xa4>
    1494:	02f5e663          	bltu	a1,a5,14c0 <display_configure+0xcc>
    1498:	00b52a23          	sw	a1,20(a0)
    149c:	00c52c23          	sw	a2,24(a0)
    14a0:	00d52e23          	sw	a3,28(a0)
    14a4:	02e52023          	sw	a4,32(a0)
    14a8:	0ff0000f          	fence
    14ac:	00100793          	li	a5,1
    14b0:	02f52223          	sw	a5,36(a0)
    14b4:	0ff0000f          	fence
    14b8:	00000513          	li	a0,0
    14bc:	00008067          	ret
    14c0:	ffe00513          	li	a0,-2
    14c4:	00008067          	ret
    14c8:	ffd00513          	li	a0,-3
    14cc:	00008067          	ret
    14d0:	fff00513          	li	a0,-1
    14d4:	00008067          	ret

000014d8 <display_config_poll>:
    14d8:	00852503          	lw	a0,8(a0)
    14dc:	00857793          	andi	a5,a0,8
    14e0:	00079a63          	bnez	a5,14f4 <display_config_poll+0x1c>
    14e4:	01057793          	andi	a5,a0,16
    14e8:	00079a63          	bnez	a5,14fc <display_config_poll+0x24>
    14ec:	00157513          	andi	a0,a0,1
    14f0:	00008067          	ret
    14f4:	00000513          	li	a0,0
    14f8:	00008067          	ret
    14fc:	ffe00513          	li	a0,-2
    1500:	00008067          	ret

00001504 <display_acquire_back>:
    1504:	08060063          	beqz	a2,1584 <display_acquire_back+0x80>
    1508:	00852703          	lw	a4,8(a0)
    150c:	00050793          	mv	a5,a0
    1510:	00177693          	andi	a3,a4,1
    1514:	06068863          	beqz	a3,1584 <display_acquire_back+0x80>
    1518:	00277713          	andi	a4,a4,2
    151c:	06070863          	beqz	a4,158c <display_acquire_back+0x88>
    1520:	ff010113          	addi	sp,sp,-16
    1524:	00812423          	sw	s0,8(sp)
    1528:	00058413          	mv	s0,a1
    152c:	02852583          	lw	a1,40(a0)
    1530:	00112623          	sw	ra,12(sp)
    1534:	00040513          	mv	a0,s0
    1538:	00b62023          	sw	a1,0(a2)
    153c:	00c7a703          	lw	a4,12(a5) # 3000c <__freertos_irq_stack_top+0x154ec>
    1540:	00e62223          	sw	a4,4(a2)
    1544:	0107a703          	lw	a4,16(a5)
    1548:	00e62423          	sw	a4,8(a2)
    154c:	01c7a703          	lw	a4,28(a5)
    1550:	00e62623          	sw	a4,12(a2)
    1554:	02c7a603          	lw	a2,44(a5)
    1558:	b19ff0ef          	jal	ra,1070 <engine_set_window>
    155c:	00050a63          	beqz	a0,1570 <display_acquire_back+0x6c>
    1560:	00c12083          	lw	ra,12(sp)
    1564:	00812403          	lw	s0,8(sp)
    1568:	01010113          	addi	sp,sp,16
    156c:	00008067          	ret
    1570:	00040513          	mv	a0,s0
    1574:	00812403          	lw	s0,8(sp)
    1578:	00c12083          	lw	ra,12(sp)
    157c:	01010113          	addi	sp,sp,16
    1580:	b69ff06f          	j	10e8 <engine_begin_frame>
    1584:	ffe00513          	li	a0,-2
    1588:	00008067          	ret
    158c:	fff00513          	li	a0,-1
    1590:	00008067          	ret

00001594 <display_publish>:
    1594:	00c5a703          	lw	a4,12(a1)
    1598:	00177713          	andi	a4,a4,1
    159c:	0c071063          	bnez	a4,165c <display_publish+0xc8>
    15a0:	fe010113          	addi	sp,sp,-32
    15a4:	00912a23          	sw	s1,20(sp)
    15a8:	0385a483          	lw	s1,56(a1)
    15ac:	00112e23          	sw	ra,28(sp)
    15b0:	00812c23          	sw	s0,24(sp)
    15b4:	01212823          	sw	s2,16(sp)
    15b8:	00058793          	mv	a5,a1
    15bc:	08c49c63          	bne	s1,a2,1654 <display_publish+0xc0>
    15c0:	00050413          	mv	s0,a0
    15c4:	00c10613          	addi	a2,sp,12
    15c8:	00078513          	mv	a0,a5
    15cc:	00048593          	mv	a1,s1
    15d0:	00068913          	mv	s2,a3
    15d4:	dd5ff0ef          	jal	ra,13a8 <engine_poll>
    15d8:	00100793          	li	a5,1
    15dc:	04f51c63          	bne	a0,a5,1634 <display_publish+0xa0>
    15e0:	00c12783          	lw	a5,12(sp)
    15e4:	06079863          	bnez	a5,1654 <display_publish+0xc0>
    15e8:	06442783          	lw	a5,100(s0)
    15ec:	06f48463          	beq	s1,a5,1654 <display_publish+0xc0>
    15f0:	00842783          	lw	a5,8(s0)
    15f4:	0017f713          	andi	a4,a5,1
    15f8:	04070e63          	beqz	a4,1654 <display_publish+0xc0>
    15fc:	0027f793          	andi	a5,a5,2
    1600:	02078c63          	beqz	a5,1638 <display_publish+0xa4>
    1604:	02942823          	sw	s1,48(s0)
    1608:	03242a23          	sw	s2,52(s0)
    160c:	0ff0000f          	fence
    1610:	02a42c23          	sw	a0,56(s0)
    1614:	0ff0000f          	fence
    1618:	00000513          	li	a0,0
    161c:	01c12083          	lw	ra,28(sp)
    1620:	01812403          	lw	s0,24(sp)
    1624:	01412483          	lw	s1,20(sp)
    1628:	01012903          	lw	s2,16(sp)
    162c:	02010113          	addi	sp,sp,32
    1630:	00008067          	ret
    1634:	fe0514e3          	bnez	a0,161c <display_publish+0x88>
    1638:	01c12083          	lw	ra,28(sp)
    163c:	01812403          	lw	s0,24(sp)
    1640:	01412483          	lw	s1,20(sp)
    1644:	01012903          	lw	s2,16(sp)
    1648:	fff00513          	li	a0,-1
    164c:	02010113          	addi	sp,sp,32
    1650:	00008067          	ret
    1654:	ffe00513          	li	a0,-2
    1658:	fc5ff06f          	j	161c <display_publish+0x88>
    165c:	fff00513          	li	a0,-1
    1660:	00008067          	ret

00001664 <display_poll>:
    1664:	00050793          	mv	a5,a0
    1668:	06060663          	beqz	a2,16d4 <display_poll+0x70>
    166c:	05c52703          	lw	a4,92(a0)
    1670:	06071263          	bnez	a4,16d4 <display_poll+0x70>
    1674:	06052703          	lw	a4,96(a0)
    1678:	04071e63          	bnez	a4,16d4 <display_poll+0x70>
    167c:	00852703          	lw	a4,8(a0)
    1680:	00000513          	li	a0,0
    1684:	02077713          	andi	a4,a4,32
    1688:	00070663          	beqz	a4,1694 <display_poll+0x30>
    168c:	0447a703          	lw	a4,68(a5)
    1690:	00e58463          	beq	a1,a4,1698 <display_poll+0x34>
    1694:	00008067          	ret
    1698:	0ff0000f          	fence
    169c:	0407a703          	lw	a4,64(a5)
    16a0:	00100513          	li	a0,1
    16a4:	00e62023          	sw	a4,0(a2)
    16a8:	0687a703          	lw	a4,104(a5)
    16ac:	00e62223          	sw	a4,4(a2)
    16b0:	0487a583          	lw	a1,72(a5)
    16b4:	04c7a683          	lw	a3,76(a5)
    16b8:	0507a703          	lw	a4,80(a5)
    16bc:	0547a783          	lw	a5,84(a5)
    16c0:	00b62423          	sw	a1,8(a2)
    16c4:	00d62623          	sw	a3,12(a2)
    16c8:	00e62823          	sw	a4,16(a2)
    16cc:	00f62a23          	sw	a5,20(a2)
    16d0:	00008067          	ret
    16d4:	ffe00513          	li	a0,-2
    16d8:	00008067          	ret

000016dc <validate>:
    16dc:	0c058a63          	beqz	a1,17b0 <validate+0xd4>
    16e0:	0c060863          	beqz	a2,17b0 <validate+0xd4>
    16e4:	0c068663          	beqz	a3,17b0 <validate+0xd4>
    16e8:	02e5c783          	lbu	a5,46(a1)
    16ec:	00100713          	li	a4,1
    16f0:	0cf76063          	bltu	a4,a5,17b0 <validate+0xd4>
    16f4:	02f5c683          	lbu	a3,47(a1)
    16f8:	0ad76c63          	bltu	a4,a3,17b0 <validate+0xd4>
    16fc:	0a078863          	beqz	a5,17ac <validate+0xd0>
    1700:	0045a683          	lw	a3,4(a1)
    1704:	0a068663          	beqz	a3,17b0 <validate+0xd4>
    1708:	0085a703          	lw	a4,8(a1)
    170c:	00010837          	lui	a6,0x10
    1710:	ffe80893          	addi	a7,a6,-2 # fffe <__global_pointer$+0x812e>
    1714:	fff70713          	addi	a4,a4,-1 # 7fff <__global_pointer$+0x12f>
    1718:	08e8ec63          	bltu	a7,a4,17b0 <validate+0xd4>
    171c:	0906fa63          	bgeu	a3,a6,17b0 <validate+0xd4>
    1720:	00c5a883          	lw	a7,12(a1)
    1724:	0005a703          	lw	a4,0(a1)
    1728:	0105ae03          	lw	t3,16(a1)
    172c:	0185a303          	lw	t1,24(a1)
    1730:	00e8e733          	or	a4,a7,a4
    1734:	01c76733          	or	a4,a4,t3
    1738:	00676733          	or	a4,a4,t1
    173c:	00f77713          	andi	a4,a4,15
    1740:	06071863          	bnez	a4,17b0 <validate+0xd4>
    1744:	00169693          	slli	a3,a3,0x1
    1748:	06d8e463          	bltu	a7,a3,17b0 <validate+0xd4>
    174c:	0145a703          	lw	a4,20(a1)
    1750:	06e86063          	bltu	a6,a4,17b0 <validate+0xd4>
    1754:	06079263          	bnez	a5,17b8 <validate+0xdc>
    1758:	0dc52683          	lw	a3,220(a0)
    175c:	04000713          	li	a4,64
    1760:	06e69863          	bne	a3,a4,17d0 <validate+0xf4>
    1764:	00462703          	lw	a4,4(a2)
    1768:	06071863          	bnez	a4,17d8 <validate+0xfc>
    176c:	00052683          	lw	a3,0(a0)
    1770:	32474737          	lui	a4,0x32474
    1774:	34570713          	addi	a4,a4,837 # 32474345 <__freertos_irq_stack_top+0x32459825>
    1778:	04e69c63          	bne	a3,a4,17d0 <validate+0xf4>
    177c:	00452683          	lw	a3,4(a0)
    1780:	00050737          	lui	a4,0x50
    1784:	04e69663          	bne	a3,a4,17d0 <validate+0xf4>
    1788:	0017b793          	seqz	a5,a5
    178c:	00852703          	lw	a4,8(a0)
    1790:	40f007b3          	neg	a5,a5
    1794:	f807f793          	andi	a5,a5,-128
    1798:	0e078793          	addi	a5,a5,224
    179c:	00e7f733          	and	a4,a5,a4
    17a0:	00000513          	li	a0,0
    17a4:	02f71663          	bne	a4,a5,17d0 <validate+0xf4>
    17a8:	00008067          	ret
    17ac:	f4068ae3          	beqz	a3,1700 <validate+0x24>
    17b0:	ffe00513          	li	a0,-2
    17b4:	00008067          	ret
    17b8:	0205a703          	lw	a4,32(a1)
    17bc:	0245a683          	lw	a3,36(a1)
    17c0:	00d76733          	or	a4,a4,a3
    17c4:	00f77713          	andi	a4,a4,15
    17c8:	f80708e3          	beqz	a4,1758 <validate+0x7c>
    17cc:	fe5ff06f          	j	17b0 <validate+0xd4>
    17d0:	ffd00513          	li	a0,-3
    17d4:	00008067          	ret
    17d8:	fff00513          	li	a0,-1
    17dc:	00008067          	ret

000017e0 <engine_scene_submit>:
    17e0:	fe010113          	addi	sp,sp,-32
    17e4:	00812c23          	sw	s0,24(sp)
    17e8:	00912a23          	sw	s1,20(sp)
    17ec:	01212823          	sw	s2,16(sp)
    17f0:	01312623          	sw	s3,12(sp)
    17f4:	01412423          	sw	s4,8(sp)
    17f8:	00112e23          	sw	ra,28(sp)
    17fc:	00050413          	mv	s0,a0
    1800:	00058493          	mv	s1,a1
    1804:	00060993          	mv	s3,a2
    1808:	00068a13          	mv	s4,a3
    180c:	ed1ff0ef          	jal	ra,16dc <validate>
    1810:	00050913          	mv	s2,a0
    1814:	02050463          	beqz	a0,183c <engine_scene_submit+0x5c>
    1818:	01c12083          	lw	ra,28(sp)
    181c:	01812403          	lw	s0,24(sp)
    1820:	01412483          	lw	s1,20(sp)
    1824:	00c12983          	lw	s3,12(sp)
    1828:	00812a03          	lw	s4,8(sp)
    182c:	00090513          	mv	a0,s2
    1830:	01012903          	lw	s2,16(sp)
    1834:	02010113          	addi	sp,sp,32
    1838:	00008067          	ret
    183c:	00040513          	mv	a0,s0
    1840:	91dff0ef          	jal	ra,115c <engine_queue_space>
    1844:	0a050063          	beqz	a0,18e4 <engine_scene_submit+0x104>
    1848:	02e4c783          	lbu	a5,46(s1)
    184c:	02c4d703          	lhu	a4,44(s1)
    1850:	00f037b3          	snez	a5,a5
    1854:	00578793          	addi	a5,a5,5
    1858:	00f42823          	sw	a5,16(s0)
    185c:	0004a783          	lw	a5,0(s1)
    1860:	00f42c23          	sw	a5,24(s0)
    1864:	00c4a783          	lw	a5,12(s1)
    1868:	02f42423          	sw	a5,40(s0)
    186c:	0044a783          	lw	a5,4(s1)
    1870:	04f42823          	sw	a5,80(s0)
    1874:	0084a783          	lw	a5,8(s1)
    1878:	04f42a23          	sw	a5,84(s0)
    187c:	02e42623          	sw	a4,44(s0)
    1880:	0104a783          	lw	a5,16(s1)
    1884:	08f42623          	sw	a5,140(s0)
    1888:	0144a783          	lw	a5,20(s1)
    188c:	08f42823          	sw	a5,144(s0)
    1890:	0184a783          	lw	a5,24(s1)
    1894:	08f42a23          	sw	a5,148(s0)
    1898:	01c4a783          	lw	a5,28(s1)
    189c:	08f42c23          	sw	a5,152(s0)
    18a0:	0204a783          	lw	a5,32(s1)
    18a4:	08f42e23          	sw	a5,156(s0)
    18a8:	0244a783          	lw	a5,36(s1)
    18ac:	0af42023          	sw	a5,160(s0)
    18b0:	0284a783          	lw	a5,40(s1)
    18b4:	0af42223          	sw	a5,164(s0)
    18b8:	02f4c783          	lbu	a5,47(s1)
    18bc:	0cf42623          	sw	a5,204(s0)
    18c0:	0ff0000f          	fence
    18c4:	00100793          	li	a5,1
    18c8:	02f42823          	sw	a5,48(s0)
    18cc:	0ff0000f          	fence
    18d0:	03442703          	lw	a4,52(s0)
    18d4:	00ea2023          	sw	a4,0(s4)
    18d8:	00e9a023          	sw	a4,0(s3)
    18dc:	00f9a223          	sw	a5,4(s3)
    18e0:	f39ff06f          	j	1818 <engine_scene_submit+0x38>
    18e4:	fff00913          	li	s2,-1
    18e8:	f31ff06f          	j	1818 <engine_scene_submit+0x38>

000018ec <engine_frame_submit>:
    18ec:	fd010113          	addi	sp,sp,-48
    18f0:	02812423          	sw	s0,40(sp)
    18f4:	02912223          	sw	s1,36(sp)
    18f8:	03212023          	sw	s2,32(sp)
    18fc:	01312e23          	sw	s3,28(sp)
    1900:	02112623          	sw	ra,44(sp)
    1904:	00050493          	mv	s1,a0
    1908:	00058413          	mv	s0,a1
    190c:	00060993          	mv	s3,a2
    1910:	00068913          	mv	s2,a3
    1914:	dc9ff0ef          	jal	ra,16dc <validate>
    1918:	06051e63          	bnez	a0,1994 <engine_frame_submit+0xa8>
    191c:	02f44783          	lbu	a5,47(s0)
    1920:	08079863          	bnez	a5,19b0 <engine_frame_submit+0xc4>
    1924:	00048513          	mv	a0,s1
    1928:	835ff0ef          	jal	ra,115c <engine_queue_space>
    192c:	02e44783          	lbu	a5,46(s0)
    1930:	04079e63          	bnez	a5,198c <engine_frame_submit+0xa0>
    1934:	00100793          	li	a5,1
    1938:	04a7fc63          	bgeu	a5,a0,1990 <engine_frame_submit+0xa4>
    193c:	02c45783          	lhu	a5,44(s0)
    1940:	00c42703          	lw	a4,12(s0)
    1944:	00842683          	lw	a3,8(s0)
    1948:	00442603          	lw	a2,4(s0)
    194c:	00042583          	lw	a1,0(s0)
    1950:	00c10813          	addi	a6,sp,12
    1954:	00048513          	mv	a0,s1
    1958:	9ddff0ef          	jal	ra,1334 <engine_fill_submit>
    195c:	02051c63          	bnez	a0,1994 <engine_frame_submit+0xa8>
    1960:	00040593          	mv	a1,s0
    1964:	02812403          	lw	s0,40(sp)
    1968:	02c12083          	lw	ra,44(sp)
    196c:	00090693          	mv	a3,s2
    1970:	00098613          	mv	a2,s3
    1974:	02012903          	lw	s2,32(sp)
    1978:	01c12983          	lw	s3,28(sp)
    197c:	00048513          	mv	a0,s1
    1980:	02412483          	lw	s1,36(sp)
    1984:	03010113          	addi	sp,sp,48
    1988:	e59ff06f          	j	17e0 <engine_scene_submit>
    198c:	fc051ae3          	bnez	a0,1960 <engine_frame_submit+0x74>
    1990:	fff00513          	li	a0,-1
    1994:	02c12083          	lw	ra,44(sp)
    1998:	02812403          	lw	s0,40(sp)
    199c:	02412483          	lw	s1,36(sp)
    19a0:	02012903          	lw	s2,32(sp)
    19a4:	01c12983          	lw	s3,28(sp)
    19a8:	03010113          	addi	sp,sp,48
    19ac:	00008067          	ret
    19b0:	ffe00513          	li	a0,-2
    19b4:	fe1ff06f          	j	1994 <engine_frame_submit+0xa8>

000019b8 <engine_scene_reclaim>:
    19b8:	06058263          	beqz	a1,1a1c <engine_scene_reclaim+0x64>
    19bc:	06060063          	beqz	a2,1a1c <engine_scene_reclaim+0x64>
    19c0:	0045a703          	lw	a4,4(a1)
    19c4:	ff010113          	addi	sp,sp,-16
    19c8:	00812423          	sw	s0,8(sp)
    19cc:	00112623          	sw	ra,12(sp)
    19d0:	00058413          	mv	s0,a1
    19d4:	00071e63          	bnez	a4,19f0 <engine_scene_reclaim+0x38>
    19d8:	00062023          	sw	zero,0(a2)
    19dc:	00100513          	li	a0,1
    19e0:	00c12083          	lw	ra,12(sp)
    19e4:	00812403          	lw	s0,8(sp)
    19e8:	01010113          	addi	sp,sp,16
    19ec:	00008067          	ret
    19f0:	0005a583          	lw	a1,0(a1)
    19f4:	9b5ff0ef          	jal	ra,13a8 <engine_poll>
    19f8:	00100793          	li	a5,1
    19fc:	00f50a63          	beq	a0,a5,1a10 <engine_scene_reclaim+0x58>
    1a00:	00c12083          	lw	ra,12(sp)
    1a04:	00812403          	lw	s0,8(sp)
    1a08:	01010113          	addi	sp,sp,16
    1a0c:	00008067          	ret
    1a10:	00042223          	sw	zero,4(s0)
    1a14:	00100513          	li	a0,1
    1a18:	fc9ff06f          	j	19e0 <engine_scene_reclaim+0x28>
    1a1c:	ffe00513          	li	a0,-2
    1a20:	00008067          	ret

00001a24 <engine_build_tiles>:
    1a24:	fa010113          	addi	sp,sp,-96
    1a28:	03a12823          	sw	s10,48(sp)
    1a2c:	00070d13          	mv	s10,a4
    1a30:	07012703          	lw	a4,112(sp)
    1a34:	04812c23          	sw	s0,88(sp)
    1a38:	05612023          	sw	s6,64(sp)
    1a3c:	04112e23          	sw	ra,92(sp)
    1a40:	04912a23          	sw	s1,84(sp)
    1a44:	05212823          	sw	s2,80(sp)
    1a48:	05312623          	sw	s3,76(sp)
    1a4c:	05412423          	sw	s4,72(sp)
    1a50:	05512223          	sw	s5,68(sp)
    1a54:	03712e23          	sw	s7,60(sp)
    1a58:	03812c23          	sw	s8,56(sp)
    1a5c:	03912a23          	sw	s9,52(sp)
    1a60:	03b12623          	sw	s11,44(sp)
    1a64:	01012a23          	sw	a6,20(sp)
    1a68:	06012403          	lw	s0,96(sp)
    1a6c:	06812303          	lw	t1,104(sp)
    1a70:	06c12e03          	lw	t3,108(sp)
    1a74:	07412b03          	lw	s6,116(sp)
    1a78:	2e070c63          	beqz	a4,1d70 <engine_build_tiles+0x34c>
    1a7c:	07012703          	lw	a4,112(sp)
    1a80:	00068c93          	mv	s9,a3
    1a84:	fffd0693          	addi	a3,s10,-1
    1a88:	00072023          	sw	zero,0(a4) # 50000 <__freertos_irq_stack_top+0x354e0>
    1a8c:	00010737          	lui	a4,0x10
    1a90:	ffe70713          	addi	a4,a4,-2 # fffe <__global_pointer$+0x812e>
    1a94:	2cd76e63          	bltu	a4,a3,1d70 <engine_build_tiles+0x34c>
    1a98:	fff78693          	addi	a3,a5,-1
    1a9c:	2cd76a63          	bltu	a4,a3,1d70 <engine_build_tiles+0x34c>
    1aa0:	00050f93          	mv	t6,a0
    1aa4:	00060493          	mv	s1,a2
    1aa8:	440c9a63          	bnez	s9,1efc <engine_build_tiles+0x4d8>
    1aac:	01412703          	lw	a4,20(sp)
    1ab0:	2c070063          	beqz	a4,1d70 <engine_build_tiles+0x34c>
    1ab4:	2a030e63          	beqz	t1,1d70 <engine_build_tiles+0x34c>
    1ab8:	06412703          	lw	a4,100(sp)
    1abc:	42071c63          	bnez	a4,1ef4 <engine_build_tiles+0x4d0>
    1ac0:	03fd0693          	addi	a3,s10,63
    1ac4:	03f78b93          	addi	s7,a5,63
    1ac8:	0066d713          	srli	a4,a3,0x6
    1acc:	006bdb93          	srli	s7,s7,0x6
    1ad0:	02eb8bb3          	mul	s7,s7,a4
    1ad4:	00e12423          	sw	a4,8(sp)
    1ad8:	2978ec63          	bltu	a7,s7,1d70 <engine_build_tiles+0x34c>
    1adc:	297e6a63          	bltu	t3,s7,1d70 <engine_build_tiles+0x34c>
    1ae0:	417e0733          	sub	a4,t3,s7
    1ae4:	00175713          	srli	a4,a4,0x1
    1ae8:	29976463          	bltu	a4,s9,1d70 <engine_build_tiles+0x34c>
    1aec:	002b9713          	slli	a4,s7,0x2
    1af0:	00e30733          	add	a4,t1,a4
    1af4:	06812023          	sw	s0,96(sp)
    1af8:	00e12c23          	sw	a4,24(sp)
    1afc:	000b8413          	mv	s0,s7
    1b00:	00030993          	mv	s3,t1
    1b04:	000b0b93          	mv	s7,s6
    1b08:	00000913          	li	s2,0
    1b0c:	01f00a13          	li	s4,31
    1b10:	000f8a93          	mv	s5,t6
    1b14:	00058c13          	mv	s8,a1
    1b18:	00078d93          	mv	s11,a5
    1b1c:	00030b13          	mv	s6,t1
    1b20:	0009a023          	sw	zero,0(s3)
    1b24:	01f97793          	andi	a5,s2,31
    1b28:	00190913          	addi	s2,s2,1
    1b2c:	000b8863          	beqz	s7,1b3c <engine_build_tiles+0x118>
    1b30:	01479663          	bne	a5,s4,1b3c <engine_build_tiles+0x118>
    1b34:	07812503          	lw	a0,120(sp)
    1b38:	000b80e7          	jalr	s7
    1b3c:	00498993          	addi	s3,s3,4
    1b40:	ff2410e3          	bne	s0,s2,1b20 <engine_build_tiles+0xfc>
    1b44:	000b0313          	mv	t1,s6
    1b48:	000a8f93          	mv	t6,s5
    1b4c:	000b8b13          	mv	s6,s7
    1b50:	000c0593          	mv	a1,s8
    1b54:	00040b93          	mv	s7,s0
    1b58:	000d8793          	mv	a5,s11
    1b5c:	06012403          	lw	s0,96(sp)
    1b60:	2a0c8063          	beqz	s9,1e00 <engine_build_tiles+0x3dc>
    1b64:	00812703          	lw	a4,8(sp)
    1b68:	01812a83          	lw	s5,24(sp)
    1b6c:	01712e23          	sw	s7,28(sp)
    1b70:	00271a13          	slli	s4,a4,0x2
    1b74:	00430713          	addi	a4,t1,4
    1b78:	06812023          	sw	s0,96(sp)
    1b7c:	00000d93          	li	s11,0
    1b80:	000c8413          	mv	s0,s9
    1b84:	00000913          	li	s2,0
    1b88:	00000993          	li	s3,0
    1b8c:	00100c13          	li	s8,1
    1b90:	00300293          	li	t0,3
    1b94:	fff00693          	li	a3,-1
    1b98:	01f00393          	li	t2,31
    1b9c:	00e12623          	sw	a4,12(sp)
    1ba0:	000f8b93          	mv	s7,t6
    1ba4:	00058c93          	mv	s9,a1
    1ba8:	06612423          	sw	t1,104(sp)
    1bac:	0044d603          	lhu	a2,4(s1)
    1bb0:	1d967063          	bgeu	a2,s9,1d70 <engine_build_tiles+0x34c>
    1bb4:	0074ce83          	lbu	t4,7(s1)
    1bb8:	1bdc6c63          	bltu	s8,t4,1d70 <engine_build_tiles+0x34c>
    1bbc:	00561613          	slli	a2,a2,0x5
    1bc0:	00cb8633          	add	a2,s7,a2
    1bc4:	00865503          	lhu	a0,8(a2)
    1bc8:	1a050463          	beqz	a0,1d70 <engine_build_tiles+0x34c>
    1bcc:	00a65883          	lhu	a7,10(a2)
    1bd0:	1a088063          	beqz	a7,1d70 <engine_build_tiles+0x34c>
    1bd4:	00e64e03          	lbu	t3,14(a2)
    1bd8:	19c2ec63          	bltu	t0,t3,1d70 <engine_build_tiles+0x34c>
    1bdc:	00062703          	lw	a4,0(a2)
    1be0:	07f77713          	andi	a4,a4,127
    1be4:	18071663          	bnez	a4,1d70 <engine_build_tiles+0x34c>
    1be8:	00462703          	lw	a4,4(a2)
    1bec:	00f77813          	andi	a6,a4,15
    1bf0:	18081063          	bnez	a6,1d70 <engine_build_tiles+0x34c>
    1bf4:	00151813          	slli	a6,a0,0x1
    1bf8:	17076c63          	bltu	a4,a6,1d70 <engine_build_tiles+0x34c>
    1bfc:	01462703          	lw	a4,20(a2)
    1c00:	16071863          	bnez	a4,1d70 <engine_build_tiles+0x34c>
    1c04:	01862703          	lw	a4,24(a2)
    1c08:	16071463          	bnez	a4,1d70 <engine_build_tiles+0x34c>
    1c0c:	01c62703          	lw	a4,28(a2)
    1c10:	16071063          	bnez	a4,1d70 <engine_build_tiles+0x34c>
    1c14:	00049303          	lh	t1,0(s1)
    1c18:	00249703          	lh	a4,2(s1)
    1c1c:	fff34813          	not	a6,t1
    1c20:	41f85813          	srai	a6,a6,0x1f
    1c24:	00650533          	add	a0,a0,t1
    1c28:	01037833          	and	a6,t1,a6
    1c2c:	00ad5463          	bge	s10,a0,1c34 <engine_build_tiles+0x210>
    1c30:	000d0513          	mv	a0,s10
    1c34:	160e8e63          	beqz	t4,1db0 <engine_build_tiles+0x38c>
    1c38:	0064c303          	lbu	t1,6(s1)
    1c3c:	0ea85663          	bge	a6,a0,1d28 <engine_build_tiles+0x304>
    1c40:	fff74613          	not	a2,a4
    1c44:	41f65613          	srai	a2,a2,0x1f
    1c48:	00e888b3          	add	a7,a7,a4
    1c4c:	00c77733          	and	a4,a4,a2
    1c50:	0117d463          	bge	a5,a7,1c58 <engine_build_tiles+0x234>
    1c54:	00078893          	mv	a7,a5
    1c58:	0d175863          	bge	a4,a7,1d28 <engine_build_tiles+0x304>
    1c5c:	002e7e13          	andi	t3,t3,2
    1c60:	000e0463          	beqz	t3,1c68 <engine_build_tiles+0x244>
    1c64:	0c030263          	beqz	t1,1d28 <engine_build_tiles+0x304>
    1c68:	00685813          	srli	a6,a6,0x6
    1c6c:	00675713          	srli	a4,a4,0x6
    1c70:	fff50613          	addi	a2,a0,-1
    1c74:	fff88893          	addi	a7,a7,-1
    1c78:	0068d513          	srli	a0,a7,0x6
    1c7c:	00665613          	srli	a2,a2,0x6
    1c80:	410c0e33          	sub	t3,s8,a6
    1c84:	40ec08b3          	sub	a7,s8,a4
    1c88:	00ce0e33          	add	t3,t3,a2
    1c8c:	00a888b3          	add	a7,a7,a0
    1c90:	031e0333          	mul	t1,t3,a7
    1c94:	01061f13          	slli	t5,a2,0x10
    1c98:	01051e93          	slli	t4,a0,0x10
    1c9c:	010f6f33          	or	t5,t5,a6
    1ca0:	00eeeeb3          	or	t4,t4,a4
    1ca4:	01eaa023          	sw	t5,0(s5)
    1ca8:	01daa223          	sw	t4,4(s5)
    1cac:	031e38b3          	mulhu	a7,t3,a7
    1cb0:	006d8333          	add	t1,s11,t1
    1cb4:	01b33e33          	sltu	t3,t1,s11
    1cb8:	00030d93          	mv	s11,t1
    1cbc:	011908b3          	add	a7,s2,a7
    1cc0:	011e0933          	add	s2,t3,a7
    1cc4:	26091a63          	bnez	s2,1f38 <engine_build_tiles+0x514>
    1cc8:	06412583          	lw	a1,100(sp)
    1ccc:	2665e663          	bltu	a1,t1,1f38 <engine_build_tiles+0x514>
    1cd0:	0ee56463          	bltu	a0,a4,1db8 <engine_build_tiles+0x394>
    1cd4:	00812583          	lw	a1,8(sp)
    1cd8:	40c80eb3          	sub	t4,a6,a2
    1cdc:	002e9e93          	slli	t4,t4,0x2
    1ce0:	02e58e33          	mul	t3,a1,a4
    1ce4:	00c12583          	lw	a1,12(sp)
    1ce8:	ffce8e93          	addi	t4,t4,-4
    1cec:	00ce0e33          	add	t3,t3,a2
    1cf0:	002e1e13          	slli	t3,t3,0x2
    1cf4:	00be0e33          	add	t3,t3,a1
    1cf8:	01ce85b3          	add	a1,t4,t3
    1cfc:	01066c63          	bltu	a2,a6,1d14 <engine_build_tiles+0x2f0>
    1d00:	0005a883          	lw	a7,0(a1)
    1d04:	00458593          	addi	a1,a1,4
    1d08:	00188893          	addi	a7,a7,1
    1d0c:	ff15ae23          	sw	a7,-4(a1)
    1d10:	ffc598e3          	bne	a1,t3,1d00 <engine_build_tiles+0x2dc>
    1d14:	00170593          	addi	a1,a4,1
    1d18:	014e0e33          	add	t3,t3,s4
    1d1c:	08a70e63          	beq	a4,a0,1db8 <engine_build_tiles+0x394>
    1d20:	00058713          	mv	a4,a1
    1d24:	fd5ff06f          	j	1cf8 <engine_build_tiles+0x2d4>
    1d28:	00daa023          	sw	a3,0(s5)
    1d2c:	020b0463          	beqz	s6,1d54 <engine_build_tiles+0x330>
    1d30:	01f9f713          	andi	a4,s3,31
    1d34:	02771063          	bne	a4,t2,1d54 <engine_build_tiles+0x330>
    1d38:	07812503          	lw	a0,120(sp)
    1d3c:	00f12823          	sw	a5,16(sp)
    1d40:	000b00e7          	jalr	s6
    1d44:	01012783          	lw	a5,16(sp)
    1d48:	00300293          	li	t0,3
    1d4c:	fff00693          	li	a3,-1
    1d50:	01f00393          	li	t2,31
    1d54:	00198993          	addi	s3,s3,1
    1d58:	008a8a93          	addi	s5,s5,8
    1d5c:	01048493          	addi	s1,s1,16
    1d60:	09340863          	beq	s0,s3,1df0 <engine_build_tiles+0x3cc>
    1d64:	0084a603          	lw	a2,8(s1)
    1d68:	ff84a703          	lw	a4,-8(s1)
    1d6c:	e4e670e3          	bgeu	a2,a4,1bac <engine_build_tiles+0x188>
    1d70:	ffe00513          	li	a0,-2
    1d74:	05c12083          	lw	ra,92(sp)
    1d78:	05812403          	lw	s0,88(sp)
    1d7c:	05412483          	lw	s1,84(sp)
    1d80:	05012903          	lw	s2,80(sp)
    1d84:	04c12983          	lw	s3,76(sp)
    1d88:	04812a03          	lw	s4,72(sp)
    1d8c:	04412a83          	lw	s5,68(sp)
    1d90:	04012b03          	lw	s6,64(sp)
    1d94:	03c12b83          	lw	s7,60(sp)
    1d98:	03812c03          	lw	s8,56(sp)
    1d9c:	03412c83          	lw	s9,52(sp)
    1da0:	03012d03          	lw	s10,48(sp)
    1da4:	02c12d83          	lw	s11,44(sp)
    1da8:	06010113          	addi	sp,sp,96
    1dac:	00008067          	ret
    1db0:	00f64303          	lbu	t1,15(a2)
    1db4:	e89ff06f          	j	1c3c <engine_build_tiles+0x218>
    1db8:	f80b0ee3          	beqz	s6,1d54 <engine_build_tiles+0x330>
    1dbc:	01f9f713          	andi	a4,s3,31
    1dc0:	f8771ae3          	bne	a4,t2,1d54 <engine_build_tiles+0x330>
    1dc4:	07812503          	lw	a0,120(sp)
    1dc8:	00f12823          	sw	a5,16(sp)
    1dcc:	00198993          	addi	s3,s3,1
    1dd0:	000b00e7          	jalr	s6
    1dd4:	01012783          	lw	a5,16(sp)
    1dd8:	01f00393          	li	t2,31
    1ddc:	fff00693          	li	a3,-1
    1de0:	00300293          	li	t0,3
    1de4:	008a8a93          	addi	s5,s5,8
    1de8:	01048493          	addi	s1,s1,16
    1dec:	f7341ce3          	bne	s0,s3,1d64 <engine_build_tiles+0x340>
    1df0:	00040c93          	mv	s9,s0
    1df4:	01c12b83          	lw	s7,28(sp)
    1df8:	06012403          	lw	s0,96(sp)
    1dfc:	06812303          	lw	t1,104(sp)
    1e00:	01412a03          	lw	s4,20(sp)
    1e04:	00030913          	mv	s2,t1
    1e08:	00000493          	li	s1,0
    1e0c:	00000993          	li	s3,0
    1e10:	01f00a93          	li	s5,31
    1e14:	00030c13          	mv	s8,t1
    1e18:	013a2023          	sw	s3,0(s4)
    1e1c:	00092783          	lw	a5,0(s2)
    1e20:	01f4f713          	andi	a4,s1,31
    1e24:	00148493          	addi	s1,s1,1
    1e28:	00fa2223          	sw	a5,4(s4)
    1e2c:	01392023          	sw	s3,0(s2)
    1e30:	00f989b3          	add	s3,s3,a5
    1e34:	000b0863          	beqz	s6,1e44 <engine_build_tiles+0x420>
    1e38:	01571663          	bne	a4,s5,1e44 <engine_build_tiles+0x420>
    1e3c:	07812503          	lw	a0,120(sp)
    1e40:	000b00e7          	jalr	s6
    1e44:	008a0a13          	addi	s4,s4,8
    1e48:	00490913          	addi	s2,s2,4
    1e4c:	fc9b96e3          	bne	s7,s1,1e18 <engine_build_tiles+0x3f4>
    1e50:	00812d83          	lw	s11,8(sp)
    1e54:	01812a03          	lw	s4,24(sp)
    1e58:	000c0313          	mv	t1,s8
    1e5c:	002d9913          	slli	s2,s11,0x2
    1e60:	00000493          	li	s1,0
    1e64:	0c0c8263          	beqz	s9,1f28 <engine_build_tiles+0x504>
    1e68:	00010ab7          	lui	s5,0x10
    1e6c:	fff00b93          	li	s7,-1
    1e70:	fffa8a93          	addi	s5,s5,-1 # ffff <__global_pointer$+0x812f>
    1e74:	01f00c13          	li	s8,31
    1e78:	00430d13          	addi	s10,t1,4
    1e7c:	000a2503          	lw	a0,0(s4)
    1e80:	09750463          	beq	a0,s7,1f08 <engine_build_tiles+0x4e4>
    1e84:	004a2883          	lw	a7,4(s4)
    1e88:	01557333          	and	t1,a0,s5
    1e8c:	01055513          	srli	a0,a0,0x10
    1e90:	0158f5b3          	and	a1,a7,s5
    1e94:	0108d893          	srli	a7,a7,0x10
    1e98:	06b8e863          	bltu	a7,a1,1f08 <engine_build_tiles+0x4e4>
    1e9c:	02bd8633          	mul	a2,s11,a1
    1ea0:	40a30833          	sub	a6,t1,a0
    1ea4:	00281813          	slli	a6,a6,0x2
    1ea8:	ffc80813          	addi	a6,a6,-4
    1eac:	00a60633          	add	a2,a2,a0
    1eb0:	00261613          	slli	a2,a2,0x2
    1eb4:	01a60633          	add	a2,a2,s10
    1eb8:	00c80733          	add	a4,a6,a2
    1ebc:	02656263          	bltu	a0,t1,1ee0 <engine_build_tiles+0x4bc>
    1ec0:	00072783          	lw	a5,0(a4)
    1ec4:	00470713          	addi	a4,a4,4
    1ec8:	00178693          	addi	a3,a5,1
    1ecc:	00279793          	slli	a5,a5,0x2
    1ed0:	fed72e23          	sw	a3,-4(a4)
    1ed4:	00f407b3          	add	a5,s0,a5
    1ed8:	0097a023          	sw	s1,0(a5)
    1edc:	fec712e3          	bne	a4,a2,1ec0 <engine_build_tiles+0x49c>
    1ee0:	00158793          	addi	a5,a1,1
    1ee4:	01260633          	add	a2,a2,s2
    1ee8:	02b88063          	beq	a7,a1,1f08 <engine_build_tiles+0x4e4>
    1eec:	00078593          	mv	a1,a5
    1ef0:	fc9ff06f          	j	1eb8 <engine_build_tiles+0x494>
    1ef4:	bc0416e3          	bnez	s0,1ac0 <engine_build_tiles+0x9c>
    1ef8:	e79ff06f          	j	1d70 <engine_build_tiles+0x34c>
    1efc:	e6050ae3          	beqz	a0,1d70 <engine_build_tiles+0x34c>
    1f00:	ba0616e3          	bnez	a2,1aac <engine_build_tiles+0x88>
    1f04:	e6dff06f          	j	1d70 <engine_build_tiles+0x34c>
    1f08:	000b0a63          	beqz	s6,1f1c <engine_build_tiles+0x4f8>
    1f0c:	01f4f793          	andi	a5,s1,31
    1f10:	01879663          	bne	a5,s8,1f1c <engine_build_tiles+0x4f8>
    1f14:	07812503          	lw	a0,120(sp)
    1f18:	000b00e7          	jalr	s6
    1f1c:	00148493          	addi	s1,s1,1
    1f20:	008a0a13          	addi	s4,s4,8
    1f24:	f49c9ce3          	bne	s9,s1,1e7c <engine_build_tiles+0x458>
    1f28:	07012783          	lw	a5,112(sp)
    1f2c:	00000513          	li	a0,0
    1f30:	0137a023          	sw	s3,0(a5)
    1f34:	e41ff06f          	j	1d74 <engine_build_tiles+0x350>
    1f38:	ffc00513          	li	a0,-4
    1f3c:	e39ff06f          	j	1d74 <engine_build_tiles+0x350>

00001f40 <platform_init>:
    1f40:	00052703          	lw	a4,0(a0)
    1f44:	504c47b7          	lui	a5,0x504c4
    1f48:	15478793          	addi	a5,a5,340 # 504c4154 <__freertos_irq_stack_top+0x504a9634>
    1f4c:	00f71c63          	bne	a4,a5,1f64 <platform_init+0x24>
    1f50:	00452703          	lw	a4,4(a0)
    1f54:	000107b7          	lui	a5,0x10
    1f58:	00f71663          	bne	a4,a5,1f64 <platform_init+0x24>
    1f5c:	00000513          	li	a0,0
    1f60:	00008067          	ret
    1f64:	ffd00513          	li	a0,-3
    1f68:	00008067          	ret

00001f6c <platform_input>:
    1f6c:	00100793          	li	a5,1
    1f70:	00f52623          	sw	a5,12(a0)
    1f74:	0ff0000f          	fence
    1f78:	01052783          	lw	a5,16(a0)
    1f7c:	00f5a023          	sw	a5,0(a1)
    1f80:	01452783          	lw	a5,20(a0)
    1f84:	00f5a223          	sw	a5,4(a1)
    1f88:	01852783          	lw	a5,24(a0)
    1f8c:	00f5a423          	sw	a5,8(a1)
    1f90:	00008067          	ret

00001f94 <platform_snapshot>:
    1f94:	00100793          	li	a5,1
    1f98:	02f52823          	sw	a5,48(a0)
    1f9c:	0ff0000f          	fence
    1fa0:	03852703          	lw	a4,56(a0)
    1fa4:	0f050693          	addi	a3,a0,240
    1fa8:	01058793          	addi	a5,a1,16
    1fac:	00e5a423          	sw	a4,8(a1)
    1fb0:	03c52803          	lw	a6,60(a0)
    1fb4:	04052603          	lw	a2,64(a0)
    1fb8:	04452703          	lw	a4,68(a0)
    1fbc:	40b686b3          	sub	a3,a3,a1
    1fc0:	00c5a223          	sw	a2,4(a1)
    1fc4:	0105a023          	sw	a6,0(a1)
    1fc8:	00e5a623          	sw	a4,12(a1)
    1fcc:	09058613          	addi	a2,a1,144
    1fd0:	00f68733          	add	a4,a3,a5
    1fd4:	00072703          	lw	a4,0(a4)
    1fd8:	00478793          	addi	a5,a5,4 # 10004 <__global_pointer$+0x8134>
    1fdc:	fee7ae23          	sw	a4,-4(a5)
    1fe0:	fec798e3          	bne	a5,a2,1fd0 <platform_snapshot+0x3c>
    1fe4:	00008067          	ret

00001fe8 <platform_perf_clear>:
    1fe8:	00100793          	li	a5,1
    1fec:	02f52a23          	sw	a5,52(a0)
    1ff0:	0ff0000f          	fence
    1ff4:	00008067          	ret

00001ff8 <platform_schedule>:
    1ff8:	00300793          	li	a5,3
    1ffc:	04b7e463          	bltu	a5,a1,2044 <platform_schedule+0x4c>
    2000:	fff60793          	addi	a5,a2,-1
    2004:	0fe00813          	li	a6,254
    2008:	02f86e63          	bltu	a6,a5,2044 <platform_schedule+0x4c>
    200c:	fff68793          	addi	a5,a3,-1
    2010:	02f86a63          	bltu	a6,a5,2044 <platform_schedule+0x4c>
    2014:	000107b7          	lui	a5,0x10
    2018:	fff70813          	addi	a6,a4,-1
    201c:	ffe78793          	addi	a5,a5,-2 # fffe <__global_pointer$+0x812e>
    2020:	0307e263          	bltu	a5,a6,2044 <platform_schedule+0x4c>
    2024:	02c52223          	sw	a2,36(a0)
    2028:	02d52423          	sw	a3,40(a0)
    202c:	02e52623          	sw	a4,44(a0)
    2030:	0ff0000f          	fence
    2034:	02b52023          	sw	a1,32(a0)
    2038:	0ff0000f          	fence
    203c:	00000513          	li	a0,0
    2040:	00008067          	ret
    2044:	ffe00513          	li	a0,-2
    2048:	00008067          	ret

0000204c <frame_budget_predict>:
    204c:	00052783          	lw	a5,0(a0)
    2050:	04078863          	beqz	a5,20a0 <frame_budget_predict+0x54>
    2054:	00452603          	lw	a2,4(a0)
    2058:	00852783          	lw	a5,8(a0)
    205c:	00c52503          	lw	a0,12(a0)
    2060:	02c58733          	mul	a4,a1,a2
    2064:	00a78533          	add	a0,a5,a0
    2068:	00f536b3          	sltu	a3,a0,a5
    206c:	02c5b5b3          	mulhu	a1,a1,a2
    2070:	0ff70793          	addi	a5,a4,255
    2074:	00e7b733          	sltu	a4,a5,a4
    2078:	0087d793          	srli	a5,a5,0x8
    207c:	00b70733          	add	a4,a4,a1
    2080:	01871613          	slli	a2,a4,0x18
    2084:	00f667b3          	or	a5,a2,a5
    2088:	00a78533          	add	a0,a5,a0
    208c:	00875713          	srli	a4,a4,0x8
    2090:	00f537b3          	sltu	a5,a0,a5
    2094:	00d70733          	add	a4,a4,a3
    2098:	00e787b3          	add	a5,a5,a4
    209c:	00078463          	beqz	a5,20a4 <frame_budget_predict+0x58>
    20a0:	fff00513          	li	a0,-1
    20a4:	00008067          	ret

000020a8 <frame_budget_observe>:
    20a8:	ff010113          	addi	sp,sp,-16
    20ac:	00812423          	sw	s0,8(sp)
    20b0:	00912223          	sw	s1,4(sp)
    20b4:	01212023          	sw	s2,0(sp)
    20b8:	00112623          	sw	ra,12(sp)
    20bc:	00050413          	mv	s0,a0
    20c0:	00060913          	mv	s2,a2
    20c4:	00068493          	mv	s1,a3
    20c8:	00059463          	bnez	a1,20d0 <frame_budget_observe+0x28>
    20cc:	00100593          	li	a1,1
    20d0:	00891713          	slli	a4,s2,0x8
    20d4:	fff70793          	addi	a5,a4,-1
    20d8:	00b78533          	add	a0,a5,a1
    20dc:	01895693          	srli	a3,s2,0x18
    20e0:	00173713          	seqz	a4,a4
    20e4:	40e68733          	sub	a4,a3,a4
    20e8:	00f537b3          	sltu	a5,a0,a5
    20ec:	00058613          	mv	a2,a1
    20f0:	00000693          	li	a3,0
    20f4:	00e785b3          	add	a1,a5,a4
    20f8:	71c040ef          	jal	ra,6814 <__udivdi3>
    20fc:	00050793          	mv	a5,a0
    2100:	00058463          	beqz	a1,2108 <frame_budget_observe+0x60>
    2104:	fff00793          	li	a5,-1
    2108:	00042683          	lw	a3,0(s0)
    210c:	02069863          	bnez	a3,213c <frame_budget_observe+0x94>
    2110:	00f42223          	sw	a5,4(s0)
    2114:	00042423          	sw	zero,8(s0)
    2118:	00042623          	sw	zero,12(s0)
    211c:	00168693          	addi	a3,a3,1
    2120:	00c12083          	lw	ra,12(sp)
    2124:	00d42023          	sw	a3,0(s0)
    2128:	00812403          	lw	s0,8(sp)
    212c:	00412483          	lw	s1,4(sp)
    2130:	00012903          	lw	s2,0(sp)
    2134:	01010113          	addi	sp,sp,16
    2138:	00008067          	ret
    213c:	00442603          	lw	a2,4(s0)
    2140:	fff00513          	li	a0,-1
    2144:	00361593          	slli	a1,a2,0x3
    2148:	40c58733          	sub	a4,a1,a2
    214c:	00f707b3          	add	a5,a4,a5
    2150:	00e5b5b3          	sltu	a1,a1,a4
    2154:	01d65613          	srli	a2,a2,0x1d
    2158:	00e7b733          	sltu	a4,a5,a4
    215c:	40b60633          	sub	a2,a2,a1
    2160:	00c70733          	add	a4,a4,a2
    2164:	01d71713          	slli	a4,a4,0x1d
    2168:	0037d793          	srli	a5,a5,0x3
    216c:	00f767b3          	or	a5,a4,a5
    2170:	00f42223          	sw	a5,4(s0)
    2174:	04a48663          	beq	s1,a0,21c0 <frame_budget_observe+0x118>
    2178:	00c42703          	lw	a4,12(s0)
    217c:	00371613          	slli	a2,a4,0x3
    2180:	40e607b3          	sub	a5,a2,a4
    2184:	00f63633          	sltu	a2,a2,a5
    2188:	01d75713          	srli	a4,a4,0x1d
    218c:	40c70733          	sub	a4,a4,a2
    2190:	0524f863          	bgeu	s1,s2,21e0 <frame_budget_observe+0x138>
    2194:	409904b3          	sub	s1,s2,s1
    2198:	00f487b3          	add	a5,s1,a5
    219c:	01042603          	lw	a2,16(s0)
    21a0:	0097b4b3          	sltu	s1,a5,s1
    21a4:	00e484b3          	add	s1,s1,a4
    21a8:	01d49493          	slli	s1,s1,0x1d
    21ac:	0037d793          	srli	a5,a5,0x3
    21b0:	00f4e7b3          	or	a5,s1,a5
    21b4:	00160713          	addi	a4,a2,1
    21b8:	00f42623          	sw	a5,12(s0)
    21bc:	00e42823          	sw	a4,16(s0)
    21c0:	fff00793          	li	a5,-1
    21c4:	f4f69ce3          	bne	a3,a5,211c <frame_budget_observe+0x74>
    21c8:	00c12083          	lw	ra,12(sp)
    21cc:	00812403          	lw	s0,8(sp)
    21d0:	00412483          	lw	s1,4(sp)
    21d4:	00012903          	lw	s2,0(sp)
    21d8:	01010113          	addi	sp,sp,16
    21dc:	00008067          	ret
    21e0:	412484b3          	sub	s1,s1,s2
    21e4:	00f487b3          	add	a5,s1,a5
    21e8:	0097b4b3          	sltu	s1,a5,s1
    21ec:	00e484b3          	add	s1,s1,a4
    21f0:	01d49493          	slli	s1,s1,0x1d
    21f4:	0037d793          	srli	a5,a5,0x3
    21f8:	00f4e7b3          	or	a5,s1,a5
    21fc:	00f42623          	sw	a5,12(s0)
    2200:	fff00793          	li	a5,-1
    2204:	fcf682e3          	beq	a3,a5,21c8 <frame_budget_observe+0x120>
    2208:	f15ff06f          	j	211c <frame_budget_observe+0x74>

0000220c <frame_budget_fits>:
    220c:	00052783          	lw	a5,0(a0)
    2210:	04078e63          	beqz	a5,226c <frame_budget_fits+0x60>
    2214:	00452803          	lw	a6,4(a0)
    2218:	00852783          	lw	a5,8(a0)
    221c:	00c52683          	lw	a3,12(a0)
    2220:	03058733          	mul	a4,a1,a6
    2224:	00d786b3          	add	a3,a5,a3
    2228:	00f6b533          	sltu	a0,a3,a5
    222c:	0305b5b3          	mulhu	a1,a1,a6
    2230:	0ff70793          	addi	a5,a4,255
    2234:	00e7b733          	sltu	a4,a5,a4
    2238:	0087d793          	srli	a5,a5,0x8
    223c:	00b70733          	add	a4,a4,a1
    2240:	01871593          	slli	a1,a4,0x18
    2244:	00f5e7b3          	or	a5,a1,a5
    2248:	00d786b3          	add	a3,a5,a3
    224c:	00875713          	srli	a4,a4,0x8
    2250:	00f6b7b3          	sltu	a5,a3,a5
    2254:	00a70733          	add	a4,a4,a0
    2258:	00e787b3          	add	a5,a5,a4
    225c:	00078463          	beqz	a5,2264 <frame_budget_fits+0x58>
    2260:	fff00693          	li	a3,-1
    2264:	00c6b533          	sltu	a0,a3,a2
    2268:	00008067          	ret
    226c:	00000513          	li	a0,0
    2270:	00008067          	ret

00002274 <game_init>:
    2274:	00012737          	lui	a4,0x12
    2278:	04870713          	addi	a4,a4,72 # 12048 <__global_pointer$+0xa178>
    227c:	00050793          	mv	a5,a0
    2280:	00e50733          	add	a4,a0,a4
    2284:	00078023          	sb	zero,0(a5)
    2288:	00178793          	addi	a5,a5,1
    228c:	fee79ce3          	bne	a5,a4,2284 <game_init+0x10>
    2290:	000127b7          	lui	a5,0x12
    2294:	00f507b3          	add	a5,a0,a5
    2298:	00b7a023          	sw	a1,0(a5) # 12000 <__global_pointer$+0xa130>
    229c:	00059463          	bnez	a1,22a4 <game_init+0x30>
    22a0:	00100593          	li	a1,1
    22a4:	00b7a223          	sw	a1,4(a5)
    22a8:	00001737          	lui	a4,0x1
    22ac:	000127b7          	lui	a5,0x12
    22b0:	00f507b3          	add	a5,a0,a5
    22b4:	80070713          	addi	a4,a4,-2048 # 800 <CUSTOM2+0x7a5>
    22b8:	02e79b23          	sh	a4,54(a5) # 12036 <__global_pointer$+0xa166>
    22bc:	00010637          	lui	a2,0x10
    22c0:	00011737          	lui	a4,0x11
    22c4:	00e50733          	add	a4,a0,a4
    22c8:	7ff00793          	li	a5,2047
    22cc:	fff60613          	addi	a2,a2,-1 # ffff <__global_pointer$+0x812f>
    22d0:	fff78693          	addi	a3,a5,-1
    22d4:	00f71023          	sh	a5,0(a4) # 11000 <__global_pointer$+0x9130>
    22d8:	01069793          	slli	a5,a3,0x10
    22dc:	0107d793          	srli	a5,a5,0x10
    22e0:	00270713          	addi	a4,a4,2
    22e4:	fec796e3          	bne	a5,a2,22d0 <game_init+0x5c>
    22e8:	000127b7          	lui	a5,0x12
    22ec:	00f50533          	add	a0,a0,a5
    22f0:	0001e7b7          	lui	a5,0x1e
    22f4:	02f52623          	sw	a5,44(a0)
    22f8:	000247b7          	lui	a5,0x24
    22fc:	02f52823          	sw	a5,48(a0)
    2300:	30300793          	li	a5,771
    2304:	04f51023          	sh	a5,64(a0)
    2308:	02800793          	li	a5,40
    230c:	02f51e23          	sh	a5,60(a0)
    2310:	06400793          	li	a5,100
    2314:	04f51223          	sh	a5,68(a0)
    2318:	00008067          	ret

0000231c <game_spawn>:
    231c:	ff010113          	addi	sp,sp,-16
    2320:	00812623          	sw	s0,12(sp)
    2324:	00912423          	sw	s1,8(sp)
    2328:	01014e83          	lbu	t4,16(sp)
    232c:	10078e63          	beqz	a5,2448 <game_spawn+0x12c>
    2330:	00050e13          	mv	t3,a0
    2334:	01d86333          	or	t1,a6,t4
    2338:	00100513          	li	a0,1
    233c:	10656663          	bltu	a0,t1,2448 <game_spawn+0x12c>
    2340:	00300313          	li	t1,3
    2344:	11136263          	bltu	t1,a7,2448 <game_spawn+0x12c>
    2348:	00010337          	lui	t1,0x10
    234c:	00658fb3          	add	t6,a1,t1
    2350:	0005cf37          	lui	t5,0x5c
    2354:	0fff6a63          	bltu	t5,t6,2448 <game_spawn+0x12c>
    2358:	00660333          	add	t1,a2,t1
    235c:	0004df37          	lui	t5,0x4d
    2360:	0e6f6463          	bltu	t5,t1,2448 <game_spawn+0x12c>
    2364:	00004337          	lui	t1,0x4
    2368:	00668fb3          	add	t6,a3,t1
    236c:	00008f37          	lui	t5,0x8
    2370:	0dff6c63          	bltu	t5,t6,2448 <game_spawn+0x12c>
    2374:	00670333          	add	t1,a4,t1
    2378:	0c6f6863          	bltu	t5,t1,2448 <game_spawn+0x12c>
    237c:	000122b7          	lui	t0,0x12
    2380:	005e02b3          	add	t0,t3,t0
    2384:	0362d303          	lhu	t1,54(t0) # 12036 <__global_pointer$+0xa166>
    2388:	0a030a63          	beqz	t1,243c <game_spawn+0x120>
    238c:	fff30313          	addi	t1,t1,-1 # 3fff <game_export+0x53>
    2390:	01031f93          	slli	t6,t1,0x10
    2394:	00009337          	lui	t1,0x9
    2398:	010fdf93          	srli	t6,t6,0x10
    239c:	80030313          	addi	t1,t1,-2048 # 8800 <__global_pointer$+0x930>
    23a0:	006f8333          	add	t1,t6,t1
    23a4:	00131313          	slli	t1,t1,0x1
    23a8:	006e0333          	add	t1,t3,t1
    23ac:	00035383          	lhu	t2,0(t1)
    23b0:	03f29b23          	sh	t6,54(t0)
    23b4:	002004b7          	lui	s1,0x200
    23b8:	00539413          	slli	s0,t2,0x5
    23bc:	008e0fb3          	add	t6,t3,s0
    23c0:	010fa303          	lw	t1,16(t6)
    23c4:	fff48493          	addi	s1,s1,-1 # 1fffff <__freertos_irq_stack_top+0x1e54df>
    23c8:	00889893          	slli	a7,a7,0x8
    23cc:	00130313          	addi	t1,t1,1
    23d0:	02937333          	remu	t1,t1,s1
    23d4:	01186833          	or	a6,a6,a7
    23d8:	00af8f23          	sb	a0,30(t6)
    23dc:	00bfa023          	sw	a1,0(t6)
    23e0:	00cfa223          	sw	a2,4(t6)
    23e4:	00dfa423          	sw	a3,8(t6)
    23e8:	00efa623          	sw	a4,12(t6)
    23ec:	00ff9a23          	sh	a5,20(t6)
    23f0:	000f9b23          	sh	zero,22(t6)
    23f4:	010f9d23          	sh	a6,26(t6)
    23f8:	01df8e23          	sb	t4,28(t6)
    23fc:	000f8ea3          	sb	zero,29(t6)
    2400:	006fa823          	sw	t1,16(t6)
    2404:	0342d783          	lhu	a5,52(t0)
    2408:	00b31513          	slli	a0,t1,0xb
    240c:	00756533          	or	a0,a0,t2
    2410:	00ff9c23          	sh	a5,24(t6)
    2414:	01c2a703          	lw	a4,28(t0)
    2418:	01e78f33          	add	t5,a5,t5
    241c:	001f1f13          	slli	t5,t5,0x1
    2420:	00178793          	addi	a5,a5,1 # 24001 <__freertos_irq_stack_top+0x94e1>
    2424:	02f29a23          	sh	a5,52(t0)
    2428:	01ee0e33          	add	t3,t3,t5
    242c:	007e1023          	sh	t2,0(t3) # 50000 <__freertos_irq_stack_top+0x354e0>
    2430:	00170793          	addi	a5,a4,1
    2434:	00f2ae23          	sw	a5,28(t0)
    2438:	0140006f          	j	244c <game_spawn+0x130>
    243c:	0202a783          	lw	a5,32(t0)
    2440:	00178793          	addi	a5,a5,1
    2444:	02f2a023          	sw	a5,32(t0)
    2448:	fff00513          	li	a0,-1
    244c:	00c12403          	lw	s0,12(sp)
    2450:	00812483          	lw	s1,8(sp)
    2454:	01010113          	addi	sp,sp,16
    2458:	00008067          	ret

0000245c <emit>:
    245c:	04060e93          	addi	t4,a2,64
    2460:	fe010113          	addi	sp,sp,-32
    2464:	00060813          	mv	a6,a2
    2468:	00112e23          	sw	ra,28(sp)
    246c:	040ef313          	andi	t1,t4,64
    2470:	00058893          	mv	a7,a1
    2474:	00871613          	slli	a2,a4,0x8
    2478:	00869593          	slli	a1,a3,0x8
    247c:	03f87e13          	andi	t3,a6,63
    2480:	00030663          	beqz	t1,248c <emit+0x30>
    2484:	04000713          	li	a4,64
    2488:	41c70e33          	sub	t3,a4,t3
    248c:	00007337          	lui	t1,0x7
    2490:	14430313          	addi	t1,t1,324 # 7144 <sine>
    2494:	001e1e13          	slli	t3,t3,0x1
    2498:	01c30e33          	add	t3,t1,t3
    249c:	080efe93          	andi	t4,t4,128
    24a0:	000e1683          	lh	a3,0(t3)
    24a4:	000e8463          	beqz	t4,24ac <emit+0x50>
    24a8:	40d006b3          	neg	a3,a3
    24ac:	04087713          	andi	a4,a6,64
    24b0:	02f686b3          	mul	a3,a3,a5
    24b4:	03f87e13          	andi	t3,a6,63
    24b8:	00070663          	beqz	a4,24c4 <emit+0x68>
    24bc:	04000713          	li	a4,64
    24c0:	41c70e33          	sub	t3,a4,t3
    24c4:	001e1e13          	slli	t3,t3,0x1
    24c8:	01c30333          	add	t1,t1,t3
    24cc:	08087813          	andi	a6,a6,128
    24d0:	00031703          	lh	a4,0(t1)
    24d4:	00080463          	beqz	a6,24dc <emit+0x80>
    24d8:	40e00733          	neg	a4,a4
    24dc:	02f70733          	mul	a4,a4,a5
    24e0:	00012023          	sw	zero,0(sp)
    24e4:	0ff8f893          	zext.b	a7,a7
    24e8:	00000813          	li	a6,0
    24ec:	1e000793          	li	a5,480
    24f0:	e2dff0ef          	jal	ra,231c <game_spawn>
    24f4:	01c12083          	lw	ra,28(sp)
    24f8:	02010113          	addi	sp,sp,32
    24fc:	00008067          	ret

00002500 <game_sweep>:
    2500:	00050813          	mv	a6,a0
    2504:	00a7d663          	bge	a5,a0,2510 <game_sweep+0x10>
    2508:	00000513          	li	a0,0
    250c:	0ac7c063          	blt	a5,a2,25ac <game_sweep+0xac>
    2510:	40f008b3          	neg	a7,a5
    2514:	01185663          	bge	a6,a7,2520 <game_sweep+0x20>
    2518:	00000513          	li	a0,0
    251c:	09164863          	blt	a2,a7,25ac <game_sweep+0xac>
    2520:	00b7d663          	bge	a5,a1,252c <game_sweep+0x2c>
    2524:	00000513          	li	a0,0
    2528:	08d7c263          	blt	a5,a3,25ac <game_sweep+0xac>
    252c:	0915c263          	blt	a1,a7,25b0 <game_sweep+0xb0>
    2530:	41060333          	sub	t1,a2,a6
    2534:	40b68e33          	sub	t3,a3,a1
    2538:	026308b3          	mul	a7,t1,t1
    253c:	03ce0533          	mul	a0,t3,t3
    2540:	00a888b3          	add	a7,a7,a0
    2544:	02e70733          	mul	a4,a4,a4
    2548:	02f787b3          	mul	a5,a5,a5
    254c:	08088663          	beqz	a7,25d8 <game_sweep+0xd8>
    2550:	02680533          	mul	a0,a6,t1
    2554:	03c58eb3          	mul	t4,a1,t3
    2558:	01d50533          	add	a0,a0,t4
    255c:	06055e63          	bgez	a0,25d8 <game_sweep+0xd8>
    2560:	40a00533          	neg	a0,a0
    2564:	0b155c63          	bge	a0,a7,261c <game_sweep+0x11c>
    2568:	03c80833          	mul	a6,a6,t3
    256c:	00100513          	li	a0,1
    2570:	026585b3          	mul	a1,a1,t1
    2574:	40b80833          	sub	a6,a6,a1
    2578:	030816b3          	mulh	a3,a6,a6
    257c:	02f8a633          	mulhsu	a2,a7,a5
    2580:	03080833          	mul	a6,a6,a6
    2584:	031787b3          	mul	a5,a5,a7
    2588:	08d66663          	bltu	a2,a3,2614 <game_sweep+0x114>
    258c:	08c68263          	beq	a3,a2,2610 <game_sweep+0x110>
    2590:	00151513          	slli	a0,a0,0x1
    2594:	00100793          	li	a5,1
    2598:	02e8a633          	mulhsu	a2,a7,a4
    259c:	03170733          	mul	a4,a4,a7
    25a0:	06d66263          	bltu	a2,a3,2604 <game_sweep+0x104>
    25a4:	04c68e63          	beq	a3,a2,2600 <game_sweep+0x100>
    25a8:	00f56533          	or	a0,a0,a5
    25ac:	00008067          	ret
    25b0:	00000513          	li	a0,0
    25b4:	ff16cce3          	blt	a3,a7,25ac <game_sweep+0xac>
    25b8:	41060333          	sub	t1,a2,a6
    25bc:	40b68e33          	sub	t3,a3,a1
    25c0:	026308b3          	mul	a7,t1,t1
    25c4:	03ce0533          	mul	a0,t3,t3
    25c8:	00a888b3          	add	a7,a7,a0
    25cc:	02e70733          	mul	a4,a4,a4
    25d0:	02f787b3          	mul	a5,a5,a5
    25d4:	f6089ee3          	bnez	a7,2550 <game_sweep+0x50>
    25d8:	02b585b3          	mul	a1,a1,a1
    25dc:	03080833          	mul	a6,a6,a6
    25e0:	00b80833          	add	a6,a6,a1
    25e4:	0107b7b3          	sltu	a5,a5,a6
    25e8:	0017c793          	xori	a5,a5,1
    25ec:	01073833          	sltu	a6,a4,a6
    25f0:	00179793          	slli	a5,a5,0x1
    25f4:	00184813          	xori	a6,a6,1
    25f8:	0107e533          	or	a0,a5,a6
    25fc:	00008067          	ret
    2600:	fb0774e3          	bgeu	a4,a6,25a8 <game_sweep+0xa8>
    2604:	00000793          	li	a5,0
    2608:	00f56533          	or	a0,a0,a5
    260c:	fa1ff06f          	j	25ac <game_sweep+0xac>
    2610:	f907f0e3          	bgeu	a5,a6,2590 <game_sweep+0x90>
    2614:	00000513          	li	a0,0
    2618:	f79ff06f          	j	2590 <game_sweep+0x90>
    261c:	02d686b3          	mul	a3,a3,a3
    2620:	02c60633          	mul	a2,a2,a2
    2624:	00d60633          	add	a2,a2,a3
    2628:	00c7b7b3          	sltu	a5,a5,a2
    262c:	0017c793          	xori	a5,a5,1
    2630:	00c73633          	sltu	a2,a4,a2
    2634:	00179793          	slli	a5,a5,0x1
    2638:	00164613          	xori	a2,a2,1
    263c:	00c7e533          	or	a0,a5,a2
    2640:	00008067          	ret

00002644 <game_step_events>:
    2644:	f8010113          	addi	sp,sp,-128
    2648:	06812c23          	sw	s0,120(sp)
    264c:	06912a23          	sw	s1,116(sp)
    2650:	07212823          	sw	s2,112(sp)
    2654:	07412423          	sw	s4,104(sp)
    2658:	07612023          	sw	s6,96(sp)
    265c:	05812c23          	sw	s8,88(sp)
    2660:	06112e23          	sw	ra,124(sp)
    2664:	07312623          	sw	s3,108(sp)
    2668:	07512223          	sw	s5,100(sp)
    266c:	05712e23          	sw	s7,92(sp)
    2670:	05912a23          	sw	s9,84(sp)
    2674:	05a12823          	sw	s10,80(sp)
    2678:	05b12623          	sw	s11,76(sp)
    267c:	00068a13          	mv	s4,a3
    2680:	00050413          	mv	s0,a0
    2684:	00058c13          	mv	s8,a1
    2688:	00060913          	mv	s2,a2
    268c:	00070b13          	mv	s6,a4
    2690:	00000493          	li	s1,0
    2694:	00068663          	beqz	a3,26a0 <game_step_events+0x5c>
    2698:	000680e7          	jalr	a3
    269c:	00050493          	mv	s1,a0
    26a0:	000127b7          	lui	a5,0x12
    26a4:	00f40733          	add	a4,s0,a5
    26a8:	00872683          	lw	a3,8(a4)
    26ac:	01872823          	sw	s8,16(a4)
    26b0:	10097a93          	andi	s5,s2,256
    26b4:	00168693          	addi	a3,a3,1
    26b8:	00d72423          	sw	a3,8(a4)
    26bc:	7c0a9663          	bnez	s5,2e88 <game_step_events+0x844>
    26c0:	08097793          	andi	a5,s2,128
    26c4:	04274683          	lbu	a3,66(a4)
    26c8:	08078063          	beqz	a5,2748 <game_step_events+0x104>
    26cc:	04374783          	lbu	a5,67(a4)
    26d0:	06079c63          	bnez	a5,2748 <game_step_events+0x104>
    26d4:	0016c793          	xori	a5,a3,1
    26d8:	04f70123          	sb	a5,66(a4)
    26dc:	00100793          	li	a5,1
    26e0:	08f68063          	beq	a3,a5,2760 <game_step_events+0x11c>
    26e4:	00000a93          	li	s5,0
    26e8:	00000913          	li	s2,0
    26ec:	020b0063          	beqz	s6,270c <game_step_events+0xc8>
    26f0:	012b2223          	sw	s2,4(s6)
    26f4:	015b2423          	sw	s5,8(s6)
    26f8:	00000513          	li	a0,0
    26fc:	000a0663          	beqz	s4,2708 <game_step_events+0xc4>
    2700:	000a00e7          	jalr	s4
    2704:	40950533          	sub	a0,a0,s1
    2708:	00ab2023          	sw	a0,0(s6)
    270c:	07c12083          	lw	ra,124(sp)
    2710:	07812403          	lw	s0,120(sp)
    2714:	07412483          	lw	s1,116(sp)
    2718:	07012903          	lw	s2,112(sp)
    271c:	06c12983          	lw	s3,108(sp)
    2720:	06812a03          	lw	s4,104(sp)
    2724:	06412a83          	lw	s5,100(sp)
    2728:	06012b03          	lw	s6,96(sp)
    272c:	05c12b83          	lw	s7,92(sp)
    2730:	05812c03          	lw	s8,88(sp)
    2734:	05412c83          	lw	s9,84(sp)
    2738:	05012d03          	lw	s10,80(sp)
    273c:	04c12d83          	lw	s11,76(sp)
    2740:	08010113          	addi	sp,sp,128
    2744:	00008067          	ret
    2748:	f8069ee3          	bnez	a3,26e4 <game_step_events+0xa0>
    274c:	000127b7          	lui	a5,0x12
    2750:	00f407b3          	add	a5,s0,a5
    2754:	0437c703          	lbu	a4,67(a5) # 12043 <__global_pointer$+0xa173>
    2758:	00100793          	li	a5,1
    275c:	f8f704e3          	beq	a4,a5,26e4 <game_step_events+0xa0>
    2760:	00012737          	lui	a4,0x12
    2764:	00e40733          	add	a4,s0,a4
    2768:	02c72803          	lw	a6,44(a4) # 1202c <__global_pointer$+0xa15c>
    276c:	03072703          	lw	a4,48(a4)
    2770:	01bc1793          	slli	a5,s8,0x1b
    2774:	001c5613          	srli	a2,s8,0x1
    2778:	003c5693          	srli	a3,s8,0x3
    277c:	002c5593          	srli	a1,s8,0x2
    2780:	41f7d793          	srai	a5,a5,0x1f
    2784:	00167613          	andi	a2,a2,1
    2788:	001c7513          	andi	a0,s8,1
    278c:	0016f693          	andi	a3,a3,1
    2790:	0015f593          	andi	a1,a1,1
    2794:	c007f793          	andi	a5,a5,-1024
    2798:	02e12223          	sw	a4,36(sp)
    279c:	03012023          	sw	a6,32(sp)
    27a0:	40a60733          	sub	a4,a2,a0
    27a4:	40b686b3          	sub	a3,a3,a1
    27a8:	60078793          	addi	a5,a5,1536
    27ac:	00a60463          	beq	a2,a0,27b4 <game_step_events+0x170>
    27b0:	7c069263          	bnez	a3,2f74 <game_step_events+0x930>
    27b4:	02e78733          	mul	a4,a5,a4
    27b8:	02012503          	lw	a0,32(sp)
    27bc:	00012637          	lui	a2,0x12
    27c0:	0003b5b7          	lui	a1,0x3b
    27c4:	00c40633          	add	a2,s0,a2
    27c8:	00a70733          	add	a4,a4,a0
    27cc:	00e5d463          	bge	a1,a4,27d4 <game_step_events+0x190>
    27d0:	0003b737          	lui	a4,0x3b
    27d4:	000015b7          	lui	a1,0x1
    27d8:	00b75463          	bge	a4,a1,27e0 <game_step_events+0x19c>
    27dc:	00001737          	lui	a4,0x1
    27e0:	02d787b3          	mul	a5,a5,a3
    27e4:	02e62623          	sw	a4,44(a2) # 1202c <__global_pointer$+0xa15c>
    27e8:	02412603          	lw	a2,36(sp)
    27ec:	000126b7          	lui	a3,0x12
    27f0:	0002c737          	lui	a4,0x2c
    27f4:	00d406b3          	add	a3,s0,a3
    27f8:	00c787b3          	add	a5,a5,a2
    27fc:	00f75463          	bge	a4,a5,2804 <game_step_events+0x1c0>
    2800:	0002c7b7          	lui	a5,0x2c
    2804:	00001737          	lui	a4,0x1
    2808:	00e7d463          	bge	a5,a4,2810 <game_step_events+0x1cc>
    280c:	000017b7          	lui	a5,0x1
    2810:	00012737          	lui	a4,0x12
    2814:	00e40733          	add	a4,s0,a4
    2818:	03875603          	lhu	a2,56(a4) # 12038 <__global_pointer$+0xa168>
    281c:	02f6a823          	sw	a5,48(a3) # 12030 <__global_pointer$+0xa160>
    2820:	00060663          	beqz	a2,282c <game_step_events+0x1e8>
    2824:	fff60613          	addi	a2,a2,-1
    2828:	02c71c23          	sh	a2,56(a4)
    282c:	04097913          	andi	s2,s2,64
    2830:	06090663          	beqz	s2,289c <game_step_events+0x258>
    2834:	000125b7          	lui	a1,0x12
    2838:	00b405b3          	add	a1,s0,a1
    283c:	0415c783          	lbu	a5,65(a1) # 12041 <__global_pointer$+0xa171>
    2840:	04078e63          	beqz	a5,289c <game_step_events+0x258>
    2844:	fff78793          	addi	a5,a5,-1 # fff <CUSTOM2+0xfa4>
    2848:	0345d683          	lhu	a3,52(a1)
    284c:	04f580a3          	sb	a5,65(a1)
    2850:	07800793          	li	a5,120
    2854:	02f59c23          	sh	a5,56(a1)
    2858:	04068263          	beqz	a3,289c <game_step_events+0x258>
    285c:	00009337          	lui	t1,0x9
    2860:	00000613          	li	a2,0
    2864:	000108b7          	lui	a7,0x10
    2868:	00008e37          	lui	t3,0x8
    286c:	80030313          	addi	t1,t1,-2048 # 8800 <__global_pointer$+0x930>
    2870:	00161793          	slli	a5,a2,0x1
    2874:	00f407b3          	add	a5,s0,a5
    2878:	011787b3          	add	a5,a5,a7
    287c:	0007d503          	lhu	a0,0(a5)
    2880:	00551713          	slli	a4,a0,0x5
    2884:	00e40733          	add	a4,s0,a4
    2888:	01a74803          	lbu	a6,26(a4)
    288c:	70080063          	beqz	a6,2f8c <game_step_events+0x948>
    2890:	0345d683          	lhu	a3,52(a1)
    2894:	00160613          	addi	a2,a2,1
    2898:	fcd66ce3          	bltu	a2,a3,2870 <game_step_events+0x22c>
    289c:	740a0a63          	beqz	s4,2ff0 <game_step_events+0x9ac>
    28a0:	000a00e7          	jalr	s4
    28a4:	00a12c23          	sw	a0,24(sp)
    28a8:	000127b7          	lui	a5,0x12
    28ac:	00f407b3          	add	a5,s0,a5
    28b0:	03e7d703          	lhu	a4,62(a5) # 1203e <__global_pointer$+0xa16e>
    28b4:	00c7ad83          	lw	s11,12(a5)
    28b8:	0447dd03          	lhu	s10,68(a5)
    28bc:	44070063          	beqz	a4,2cfc <game_step_events+0x6b8>
    28c0:	fff70713          	addi	a4,a4,-1
    28c4:	01071713          	slli	a4,a4,0x10
    28c8:	01075713          	srli	a4,a4,0x10
    28cc:	02e79f23          	sh	a4,62(a5)
    28d0:	68070c63          	beqz	a4,2f68 <game_step_events+0x924>
    28d4:	00012737          	lui	a4,0x12
    28d8:	00e40733          	add	a4,s0,a4
    28dc:	03a75783          	lhu	a5,58(a4) # 1203a <__global_pointer$+0xa16a>
    28e0:	020c7c13          	andi	s8,s8,32
    28e4:	3a078a63          	beqz	a5,2c98 <game_step_events+0x654>
    28e8:	fff78793          	addi	a5,a5,-1
    28ec:	01079793          	slli	a5,a5,0x10
    28f0:	0107d793          	srli	a5,a5,0x10
    28f4:	02f71d23          	sh	a5,58(a4)
    28f8:	000c0463          	beqz	s8,2900 <game_step_events+0x2bc>
    28fc:	3a078063          	beqz	a5,2c9c <game_step_events+0x658>
    2900:	3e0a0063          	beqz	s4,2ce0 <game_step_events+0x69c>
    2904:	000a00e7          	jalr	s4
    2908:	01812783          	lw	a5,24(sp)
    290c:	40f50933          	sub	s2,a0,a5
    2910:	000a00e7          	jalr	s4
    2914:	000127b7          	lui	a5,0x12
    2918:	00f407b3          	add	a5,s0,a5
    291c:	0347d983          	lhu	s3,52(a5) # 12034 <__global_pointer$+0xa164>
    2920:	02a12e23          	sw	a0,60(sp)
    2924:	18098663          	beqz	s3,2ab0 <game_step_events+0x46c>
    2928:	00009c37          	lui	s8,0x9
    292c:	00000c93          	li	s9,0
    2930:	00012837          	lui	a6,0x12
    2934:	800c0793          	addi	a5,s8,-2048 # 8800 <__global_pointer$+0x930>
    2938:	02912623          	sw	s1,44(sp)
    293c:	00010d37          	lui	s10,0x10
    2940:	01040db3          	add	s11,s0,a6
    2944:	00f12c23          	sw	a5,24(sp)
    2948:	03512423          	sw	s5,40(sp)
    294c:	000c8493          	mv	s1,s9
    2950:	03212823          	sw	s2,48(sp)
    2954:	03412a23          	sw	s4,52(sp)
    2958:	03612c23          	sw	s6,56(sp)
    295c:	00149313          	slli	t1,s1,0x1
    2960:	00640a33          	add	s4,s0,t1
    2964:	01aa07b3          	add	a5,s4,s10
    2968:	0007d903          	lhu	s2,0(a5)
    296c:	00100713          	li	a4,1
    2970:	00591a93          	slli	s5,s2,0x5
    2974:	015407b3          	add	a5,s0,s5
    2978:	01c7cc03          	lbu	s8,28(a5)
    297c:	0007a503          	lw	a0,0(a5)
    2980:	0047a583          	lw	a1,4(a5)
    2984:	00c7ae83          	lw	t4,12(a5)
    2988:	2aec0263          	beq	s8,a4,2c2c <game_step_events+0x5e8>
    298c:	0087ab83          	lw	s7,8(a5)
    2990:	01750bb3          	add	s7,a0,s7
    2994:	01d58b33          	add	s6,a1,t4
    2998:	0177a023          	sw	s7,0(a5)
    299c:	0167a223          	sw	s6,4(a5)
    29a0:	015407b3          	add	a5,s0,s5
    29a4:	0167d703          	lhu	a4,22(a5)
    29a8:	01a7c683          	lbu	a3,26(a5)
    29ac:	00002837          	lui	a6,0x2
    29b0:	00170713          	addi	a4,a4,1
    29b4:	00e79b23          	sh	a4,22(a5)
    29b8:	010b8cb3          	add	s9,s7,a6
    29bc:	10069c63          	bnez	a3,2ad4 <game_step_events+0x490>
    29c0:	80080793          	addi	a5,a6,-2048 # 1800 <engine_scene_submit+0x20>
    29c4:	02412803          	lw	a6,36(sp)
    29c8:	030da683          	lw	a3,48(s11)
    29cc:	02cda603          	lw	a2,44(s11)
    29d0:	410585b3          	sub	a1,a1,a6
    29d4:	02012803          	lw	a6,32(sp)
    29d8:	70000713          	li	a4,1792
    29dc:	40db06b3          	sub	a3,s6,a3
    29e0:	40cb8633          	sub	a2,s7,a2
    29e4:	41050533          	sub	a0,a0,a6
    29e8:	b19ff0ef          	jal	ra,2500 <game_sweep>
    29ec:	00157793          	andi	a5,a0,1
    29f0:	18078463          	beqz	a5,2b78 <game_step_events+0x534>
    29f4:	038dd783          	lhu	a5,56(s11)
    29f8:	18079063          	bnez	a5,2b78 <game_step_events+0x534>
    29fc:	046dc783          	lbu	a5,70(s11)
    2a00:	16079c63          	bnez	a5,2b78 <game_step_events+0x534>
    2a04:	040dc783          	lbu	a5,64(s11)
    2a08:	024da703          	lw	a4,36(s11)
    2a0c:	fff78793          	addi	a5,a5,-1
    2a10:	00170713          	addi	a4,a4,1
    2a14:	0ff7f793          	zext.b	a5,a5
    2a18:	02eda223          	sw	a4,36(s11)
    2a1c:	07800713          	li	a4,120
    2a20:	04fd8023          	sb	a5,64(s11)
    2a24:	02ed9c23          	sh	a4,56(s11)
    2a28:	00079663          	bnez	a5,2a34 <game_step_events+0x3f0>
    2a2c:	00100793          	li	a5,1
    2a30:	04fd81a3          	sb	a5,67(s11)
    2a34:	fff98993          	addi	s3,s3,-1
    2a38:	01099993          	slli	s3,s3,0x10
    2a3c:	0109d993          	srli	s3,s3,0x10
    2a40:	000087b7          	lui	a5,0x8
    2a44:	00f987b3          	add	a5,s3,a5
    2a48:	00179793          	slli	a5,a5,0x1
    2a4c:	00f407b3          	add	a5,s0,a5
    2a50:	0007d703          	lhu	a4,0(a5) # 8000 <__global_pointer$+0x130>
    2a54:	01aa0333          	add	t1,s4,s10
    2a58:	033d9a23          	sh	s3,52(s11)
    2a5c:	00571793          	slli	a5,a4,0x5
    2a60:	00e31023          	sh	a4,0(t1)
    2a64:	00f407b3          	add	a5,s0,a5
    2a68:	00979c23          	sh	s1,24(a5)
    2a6c:	01540e33          	add	t3,s0,s5
    2a70:	000e0f23          	sb	zero,30(t3) # 801e <__global_pointer$+0x14e>
    2a74:	036dd703          	lhu	a4,54(s11)
    2a78:	01812783          	lw	a5,24(sp)
    2a7c:	00f707b3          	add	a5,a4,a5
    2a80:	00179793          	slli	a5,a5,0x1
    2a84:	00170713          	addi	a4,a4,1
    2a88:	02ed9b23          	sh	a4,54(s11)
    2a8c:	00f407b3          	add	a5,s0,a5
    2a90:	01279023          	sh	s2,0(a5)
    2a94:	ed34e4e3          	bltu	s1,s3,295c <game_step_events+0x318>
    2a98:	03412a03          	lw	s4,52(sp)
    2a9c:	02812a83          	lw	s5,40(sp)
    2aa0:	02c12483          	lw	s1,44(sp)
    2aa4:	03012903          	lw	s2,48(sp)
    2aa8:	03812b03          	lw	s6,56(sp)
    2aac:	000a0863          	beqz	s4,2abc <game_step_events+0x478>
    2ab0:	000a00e7          	jalr	s4
    2ab4:	03c12783          	lw	a5,60(sp)
    2ab8:	40f50ab3          	sub	s5,a0,a5
    2abc:	000127b7          	lui	a5,0x12
    2ac0:	00f407b3          	add	a5,s0,a5
    2ac4:	00c7a703          	lw	a4,12(a5) # 1200c <__global_pointer$+0xa13c>
    2ac8:	00170713          	addi	a4,a4,1
    2acc:	00e7a623          	sw	a4,12(a5)
    2ad0:	c1dff06f          	j	26ec <game_step_events+0xa8>
    2ad4:	03cdd283          	lhu	t0,60(s11)
    2ad8:	00512e23          	sw	t0,28(sp)
    2adc:	06028a63          	beqz	t0,2b50 <game_step_events+0x50c>
    2ae0:	00002737          	lui	a4,0x2
    2ae4:	ffffa837          	lui	a6,0xffffa
    2ae8:	fffe28b7          	lui	a7,0xfffe2
    2aec:	f0070793          	addi	a5,a4,-256 # 1f00 <engine_build_tiles+0x4dc>
    2af0:	00078713          	mv	a4,a5
    2af4:	010b06b3          	add	a3,s6,a6
    2af8:	011b8633          	add	a2,s7,a7
    2afc:	010585b3          	add	a1,a1,a6
    2b00:	01150533          	add	a0,a0,a7
    2b04:	9fdff0ef          	jal	ra,2500 <game_sweep>
    2b08:	01c12283          	lw	t0,28(sp)
    2b0c:	0e050e63          	beqz	a0,2c08 <game_step_events+0x5c4>
    2b10:	014da783          	lw	a5,20(s11)
    2b14:	fff28293          	addi	t0,t0,-1
    2b18:	01029293          	slli	t0,t0,0x10
    2b1c:	0102d293          	srli	t0,t0,0x10
    2b20:	06478713          	addi	a4,a5,100
    2b24:	00edaa23          	sw	a4,20(s11)
    2b28:	025d9e23          	sh	t0,60(s11)
    2b2c:	f00294e3          	bnez	t0,2a34 <game_step_events+0x3f0>
    2b30:	028da703          	lw	a4,40(s11)
    2b34:	44c78793          	addi	a5,a5,1100
    2b38:	00fdaa23          	sw	a5,20(s11)
    2b3c:	00170713          	addi	a4,a4,1
    2b40:	0b400793          	li	a5,180
    2b44:	02eda423          	sw	a4,40(s11)
    2b48:	02fd9f23          	sh	a5,62(s11)
    2b4c:	ee9ff06f          	j	2a34 <game_step_events+0x3f0>
    2b50:	000407b7          	lui	a5,0x40
    2b54:	0797f663          	bgeu	a5,s9,2bc0 <game_step_events+0x57c>
    2b58:	01ab8bb3          	add	s7,s7,s10
    2b5c:	0005c7b7          	lui	a5,0x5c
    2b60:	0d77f063          	bgeu	a5,s7,2c20 <game_step_events+0x5dc>
    2b64:	01540733          	add	a4,s0,s5
    2b68:	01475783          	lhu	a5,20(a4)
    2b6c:	fff78793          	addi	a5,a5,-1 # 5bfff <__freertos_irq_stack_top+0x414df>
    2b70:	00f71a23          	sh	a5,20(a4)
    2b74:	ec1ff06f          	j	2a34 <game_step_events+0x3f0>
    2b78:	00357513          	andi	a0,a0,3
    2b7c:	00200793          	li	a5,2
    2b80:	fcf518e3          	bne	a0,a5,2b50 <game_step_events+0x50c>
    2b84:	015407b3          	add	a5,s0,s5
    2b88:	01d7c703          	lbu	a4,29(a5)
    2b8c:	06071e63          	bnez	a4,2c08 <game_step_events+0x5c4>
    2b90:	00100713          	li	a4,1
    2b94:	00e78ea3          	sb	a4,29(a5)
    2b98:	000127b7          	lui	a5,0x12
    2b9c:	00f407b3          	add	a5,s0,a5
    2ba0:	0187a683          	lw	a3,24(a5) # 12018 <__global_pointer$+0xa148>
    2ba4:	0147a703          	lw	a4,20(a5)
    2ba8:	00040637          	lui	a2,0x40
    2bac:	00168693          	addi	a3,a3,1
    2bb0:	00a70713          	addi	a4,a4,10
    2bb4:	00d7ac23          	sw	a3,24(a5)
    2bb8:	00e7aa23          	sw	a4,20(a5)
    2bbc:	05966a63          	bltu	a2,s9,2c10 <game_step_events+0x5cc>
    2bc0:	ffffe7b7          	lui	a5,0xffffe
    2bc4:	08fb4663          	blt	s6,a5,2c50 <game_step_events+0x60c>
    2bc8:	0002f7b7          	lui	a5,0x2f
    2bcc:	0b67d663          	bge	a5,s6,2c78 <game_step_events+0x634>
    2bd0:	0003d7b7          	lui	a5,0x3d
    2bd4:	f967c8e3          	blt	a5,s6,2b64 <game_step_events+0x520>
    2bd8:	01540733          	add	a4,s0,s5
    2bdc:	01475783          	lhu	a5,20(a4)
    2be0:	fff78793          	addi	a5,a5,-1 # 3cfff <__freertos_irq_stack_top+0x224df>
    2be4:	01079793          	slli	a5,a5,0x10
    2be8:	0107d793          	srli	a5,a5,0x10
    2bec:	00f71a23          	sh	a5,20(a4)
    2bf0:	e40782e3          	beqz	a5,2a34 <game_step_events+0x3f0>
    2bf4:	e40c00e3          	beqz	s8,2a34 <game_step_events+0x3f0>
    2bf8:	034dd983          	lhu	s3,52(s11)
    2bfc:	00148493          	addi	s1,s1,1
    2c00:	d534eee3          	bltu	s1,s3,295c <game_step_events+0x318>
    2c04:	e95ff06f          	j	2a98 <game_step_events+0x454>
    2c08:	000407b7          	lui	a5,0x40
    2c0c:	fb97fae3          	bgeu	a5,s9,2bc0 <game_step_events+0x57c>
    2c10:	000107b7          	lui	a5,0x10
    2c14:	00fb87b3          	add	a5,s7,a5
    2c18:	0005c737          	lui	a4,0x5c
    2c1c:	f4f764e3          	bltu	a4,a5,2b64 <game_step_events+0x520>
    2c20:	ffff07b7          	lui	a5,0xffff0
    2c24:	f4fb40e3          	blt	s6,a5,2b64 <game_step_events+0x520>
    2c28:	fa9ff06f          	j	2bd0 <game_step_events+0x58c>
    2c2c:	0167d703          	lhu	a4,22(a5) # ffff0016 <__freertos_irq_stack_top+0xfffd54f6>
    2c30:	01e00693          	li	a3,30
    2c34:	0087ab83          	lw	s7,8(a5)
    2c38:	d4d71ce3          	bne	a4,a3,2990 <game_step_events+0x34c>
    2c3c:	41d00eb3          	neg	t4,t4
    2c40:	41700bb3          	neg	s7,s7
    2c44:	01d7a623          	sw	t4,12(a5)
    2c48:	0177a423          	sw	s7,8(a5)
    2c4c:	d45ff06f          	j	2990 <game_step_events+0x34c>
    2c50:	ffff07b7          	lui	a5,0xffff0
    2c54:	f0fb48e3          	blt	s6,a5,2b64 <game_step_events+0x520>
    2c58:	01540733          	add	a4,s0,s5
    2c5c:	01475783          	lhu	a5,20(a4) # 5c014 <__freertos_irq_stack_top+0x414f4>
    2c60:	fff78793          	addi	a5,a5,-1 # fffeffff <__freertos_irq_stack_top+0xfffd54df>
    2c64:	01079793          	slli	a5,a5,0x10
    2c68:	0107d793          	srli	a5,a5,0x10
    2c6c:	00f71a23          	sh	a5,20(a4)
    2c70:	dc0782e3          	beqz	a5,2a34 <game_step_events+0x3f0>
    2c74:	f81ff06f          	j	2bf4 <game_step_events+0x5b0>
    2c78:	01540733          	add	a4,s0,s5
    2c7c:	01475783          	lhu	a5,20(a4)
    2c80:	fff78793          	addi	a5,a5,-1
    2c84:	01079793          	slli	a5,a5,0x10
    2c88:	0107d793          	srli	a5,a5,0x10
    2c8c:	00f71a23          	sh	a5,20(a4)
    2c90:	f60794e3          	bnez	a5,2bf8 <game_step_events+0x5b4>
    2c94:	da1ff06f          	j	2a34 <game_step_events+0x3f0>
    2c98:	c60c04e3          	beqz	s8,2900 <game_step_events+0x2bc>
    2c9c:	000129b7          	lui	s3,0x12
    2ca0:	013409b3          	add	s3,s0,s3
    2ca4:	0309a503          	lw	a0,48(s3) # 12030 <__global_pointer$+0xa160>
    2ca8:	02c9a583          	lw	a1,44(s3)
    2cac:	fffff637          	lui	a2,0xfffff
    2cb0:	05a00793          	li	a5,90
    2cb4:	40060713          	addi	a4,a2,1024 # fffff400 <__freertos_irq_stack_top+0xfffe48e0>
    2cb8:	00012023          	sw	zero,0(sp)
    2cbc:	00a60633          	add	a2,a2,a0
    2cc0:	00000893          	li	a7,0
    2cc4:	00100813          	li	a6,1
    2cc8:	00000693          	li	a3,0
    2ccc:	00040513          	mv	a0,s0
    2cd0:	e4cff0ef          	jal	ra,231c <game_spawn>
    2cd4:	00600793          	li	a5,6
    2cd8:	02f99d23          	sh	a5,58(s3)
    2cdc:	c20a14e3          	bnez	s4,2904 <game_step_events+0x2c0>
    2ce0:	000127b7          	lui	a5,0x12
    2ce4:	00f407b3          	add	a5,s0,a5
    2ce8:	0347d983          	lhu	s3,52(a5) # 12034 <__global_pointer$+0xa164>
    2cec:	02012e23          	sw	zero,60(sp)
    2cf0:	00000913          	li	s2,0
    2cf4:	c2099ae3          	bnez	s3,2928 <game_step_events+0x2e4>
    2cf8:	dc5ff06f          	j	2abc <game_step_events+0x478>
    2cfc:	000027b7          	lui	a5,0x2
    2d00:	90078793          	addi	a5,a5,-1792 # 1900 <engine_frame_submit+0x14>
    2d04:	25a7ea63          	bltu	a5,s10,2f58 <game_step_events+0x914>
    2d08:	06400793          	li	a5,100
    2d0c:	22fd6c63          	bltu	s10,a5,2f44 <game_step_events+0x900>
    2d10:	01e00c93          	li	s9,30
    2d14:	039dfcb3          	remu	s9,s11,s9
    2d18:	060c9063          	bnez	s9,2d78 <game_step_events+0x734>
    2d1c:	06400993          	li	s3,100
    2d20:	033d59b3          	divu	s3,s10,s3
    2d24:	00012837          	lui	a6,0x12
    2d28:	01040933          	add	s2,s0,a6
    2d2c:	0f100b93          	li	s7,241
    2d30:	00492683          	lw	a3,4(s2)
    2d34:	001c8c93          	addi	s9,s9,1
    2d38:	00400793          	li	a5,4
    2d3c:	00d69613          	slli	a2,a3,0xd
    2d40:	00c6c6b3          	xor	a3,a3,a2
    2d44:	0116d613          	srli	a2,a3,0x11
    2d48:	00c6c6b3          	xor	a3,a3,a2
    2d4c:	00569613          	slli	a2,a3,0x5
    2d50:	00c6c6b3          	xor	a3,a3,a2
    2d54:	00d92223          	sw	a3,4(s2)
    2d58:	06000713          	li	a4,96
    2d5c:	04000613          	li	a2,64
    2d60:	00000593          	li	a1,0
    2d64:	00040513          	mv	a0,s0
    2d68:	0376f6b3          	remu	a3,a3,s7
    2d6c:	16868693          	addi	a3,a3,360
    2d70:	eecff0ef          	jal	ra,245c <emit>
    2d74:	fb3c9ee3          	bne	s9,s3,2d30 <game_step_events+0x6ec>
    2d78:	03c00993          	li	s3,60
    2d7c:	033df9b3          	remu	s3,s11,s3
    2d80:	04099663          	bnez	s3,2dcc <game_step_events+0x788>
    2d84:	003d1b93          	slli	s7,s10,0x3
    2d88:	41ab8bb3          	sub	s7,s7,s10
    2d8c:	06400793          	li	a5,100
    2d90:	02fbdbb3          	divu	s7,s7,a5
    2d94:	001b9c93          	slli	s9,s7,0x1
    2d98:	017c8cb3          	add	s9,s9,s7
    2d9c:	004c9c93          	slli	s9,s9,0x4
    2da0:	fffb8b93          	addi	s7,s7,-1
    2da4:	0379d633          	divu	a2,s3,s7
    2da8:	00300793          	li	a5,3
    2dac:	03098993          	addi	s3,s3,48
    2db0:	07000713          	li	a4,112
    2db4:	1e000693          	li	a3,480
    2db8:	00100593          	li	a1,1
    2dbc:	00040513          	mv	a0,s0
    2dc0:	02860613          	addi	a2,a2,40
    2dc4:	e98ff0ef          	jal	ra,245c <emit>
    2dc8:	fd999ee3          	bne	s3,s9,2da4 <game_step_events+0x760>
    2dcc:	05a00993          	li	s3,90
    2dd0:	033df9b3          	remu	s3,s11,s3
    2dd4:	06099463          	bnez	s3,2e3c <game_step_events+0x7f8>
    2dd8:	06400713          	li	a4,100
    2ddc:	004d1793          	slli	a5,s10,0x4
    2de0:	02e7d933          	divu	s2,a5,a4
    2de4:	00012737          	lui	a4,0x12
    2de8:	00e40733          	add	a4,s0,a4
    2dec:	00472b83          	lw	s7,4(a4) # 12004 <__global_pointer$+0xa134>
    2df0:	00db9693          	slli	a3,s7,0xd
    2df4:	00dbcbb3          	xor	s7,s7,a3
    2df8:	011bd693          	srli	a3,s7,0x11
    2dfc:	00dbcbb3          	xor	s7,s7,a3
    2e00:	005b9693          	slli	a3,s7,0x5
    2e04:	00dbcbb3          	xor	s7,s7,a3
    2e08:	01772223          	sw	s7,4(a4)
    2e0c:	0ffbfb93          	zext.b	s7,s7
    2e10:	00891c93          	slli	s9,s2,0x8
    2e14:	0329d633          	divu	a2,s3,s2
    2e18:	00200793          	li	a5,2
    2e1c:	10098993          	addi	s3,s3,256
    2e20:	0a000713          	li	a4,160
    2e24:	1e000693          	li	a3,480
    2e28:	00200593          	li	a1,2
    2e2c:	00040513          	mv	a0,s0
    2e30:	01760633          	add	a2,a2,s7
    2e34:	e28ff0ef          	jal	ra,245c <emit>
    2e38:	fd999ee3          	bne	s3,s9,2e14 <game_step_events+0x7d0>
    2e3c:	00600993          	li	s3,6
    2e40:	033df9b3          	remu	s3,s11,s3
    2e44:	a80998e3          	bnez	s3,28d4 <game_step_events+0x290>
    2e48:	06400793          	li	a5,100
    2e4c:	02fd5d33          	divu	s10,s10,a5
    2e50:	002d9b93          	slli	s7,s11,0x2
    2e54:	01bb8bb3          	add	s7,s7,s11
    2e58:	008d1c93          	slli	s9,s10,0x8
    2e5c:	03a9d633          	divu	a2,s3,s10
    2e60:	00300793          	li	a5,3
    2e64:	10098993          	addi	s3,s3,256
    2e68:	09000713          	li	a4,144
    2e6c:	1e000693          	li	a3,480
    2e70:	00300593          	li	a1,3
    2e74:	00040513          	mv	a0,s0
    2e78:	01760633          	add	a2,a2,s7
    2e7c:	de0ff0ef          	jal	ra,245c <emit>
    2e80:	fd999ee3          	bne	s3,s9,2e5c <game_step_events+0x818>
    2e84:	a51ff06f          	j	28d4 <game_step_events+0x290>
    2e88:	00072683          	lw	a3,0(a4)
    2e8c:	04475583          	lhu	a1,68(a4)
    2e90:	04674503          	lbu	a0,70(a4)
    2e94:	04878713          	addi	a4,a5,72
    2e98:	00e40733          	add	a4,s0,a4
    2e9c:	00040793          	mv	a5,s0
    2ea0:	00078023          	sb	zero,0(a5)
    2ea4:	00178793          	addi	a5,a5,1
    2ea8:	fee79ce3          	bne	a5,a4,2ea0 <game_step_events+0x85c>
    2eac:	00012737          	lui	a4,0x12
    2eb0:	00e40733          	add	a4,s0,a4
    2eb4:	00d72023          	sw	a3,0(a4) # 12000 <__global_pointer$+0xa130>
    2eb8:	00068793          	mv	a5,a3
    2ebc:	0c068463          	beqz	a3,2f84 <game_step_events+0x940>
    2ec0:	00f72223          	sw	a5,4(a4)
    2ec4:	000127b7          	lui	a5,0x12
    2ec8:	00001737          	lui	a4,0x1
    2ecc:	00f407b3          	add	a5,s0,a5
    2ed0:	80070713          	addi	a4,a4,-2048 # 800 <CUSTOM2+0x7a5>
    2ed4:	02e79b23          	sh	a4,54(a5) # 12036 <__global_pointer$+0xa166>
    2ed8:	00010637          	lui	a2,0x10
    2edc:	00011737          	lui	a4,0x11
    2ee0:	00e40733          	add	a4,s0,a4
    2ee4:	7ff00793          	li	a5,2047
    2ee8:	fff60613          	addi	a2,a2,-1 # ffff <__global_pointer$+0x812f>
    2eec:	fff78693          	addi	a3,a5,-1
    2ef0:	00f71023          	sh	a5,0(a4) # 11000 <__global_pointer$+0x9130>
    2ef4:	01069793          	slli	a5,a3,0x10
    2ef8:	0107d793          	srli	a5,a5,0x10
    2efc:	00270713          	addi	a4,a4,2
    2f00:	fec796e3          	bne	a5,a2,2eec <game_step_events+0x8a8>
    2f04:	000127b7          	lui	a5,0x12
    2f08:	00f407b3          	add	a5,s0,a5
    2f0c:	0001e737          	lui	a4,0x1e
    2f10:	02e7a623          	sw	a4,44(a5) # 1202c <__global_pointer$+0xa15c>
    2f14:	00024737          	lui	a4,0x24
    2f18:	02e7a823          	sw	a4,48(a5)
    2f1c:	30300713          	li	a4,771
    2f20:	04e79023          	sh	a4,64(a5)
    2f24:	02800713          	li	a4,40
    2f28:	02e79e23          	sh	a4,60(a5)
    2f2c:	0187a823          	sw	s8,16(a5)
    2f30:	04b79223          	sh	a1,68(a5)
    2f34:	04a78323          	sb	a0,70(a5)
    2f38:	00000a93          	li	s5,0
    2f3c:	00000913          	li	s2,0
    2f40:	facff06f          	j	26ec <game_step_events+0xa8>
    2f44:	01e00c93          	li	s9,30
    2f48:	039dfcb3          	remu	s9,s11,s9
    2f4c:	06400d13          	li	s10,100
    2f50:	dc0c86e3          	beqz	s9,2d1c <game_step_events+0x6d8>
    2f54:	e25ff06f          	j	2d78 <game_step_events+0x734>
    2f58:	00078d13          	mv	s10,a5
    2f5c:	06400793          	li	a5,100
    2f60:	dafd78e3          	bgeu	s10,a5,2d10 <game_step_events+0x6cc>
    2f64:	fe1ff06f          	j	2f44 <game_step_events+0x900>
    2f68:	02800713          	li	a4,40
    2f6c:	02e79e23          	sh	a4,60(a5)
    2f70:	965ff06f          	j	28d4 <game_step_events+0x290>
    2f74:	0b500613          	li	a2,181
    2f78:	02c787b3          	mul	a5,a5,a2
    2f7c:	4087d793          	srai	a5,a5,0x8
    2f80:	835ff06f          	j	27b4 <game_step_events+0x170>
    2f84:	00100793          	li	a5,1
    2f88:	f39ff06f          	j	2ec0 <game_step_events+0x87c>
    2f8c:	fff68693          	addi	a3,a3,-1
    2f90:	01069693          	slli	a3,a3,0x10
    2f94:	0106d693          	srli	a3,a3,0x10
    2f98:	01c68833          	add	a6,a3,t3
    2f9c:	00181813          	slli	a6,a6,0x1
    2fa0:	01040833          	add	a6,s0,a6
    2fa4:	00085e83          	lhu	t4,0(a6) # 12000 <__global_pointer$+0xa130>
    2fa8:	02d59a23          	sh	a3,52(a1)
    2fac:	005e9813          	slli	a6,t4,0x5
    2fb0:	01d79023          	sh	t4,0(a5)
    2fb4:	010407b3          	add	a5,s0,a6
    2fb8:	00c79c23          	sh	a2,24(a5)
    2fbc:	00070f23          	sb	zero,30(a4) # 2401e <__freertos_irq_stack_top+0x94fe>
    2fc0:	0365d703          	lhu	a4,54(a1)
    2fc4:	0145a803          	lw	a6,20(a1)
    2fc8:	006707b3          	add	a5,a4,t1
    2fcc:	00179793          	slli	a5,a5,0x1
    2fd0:	00170713          	addi	a4,a4,1
    2fd4:	00f407b3          	add	a5,s0,a5
    2fd8:	02e59b23          	sh	a4,54(a1)
    2fdc:	00a79023          	sh	a0,0(a5)
    2fe0:	00a80793          	addi	a5,a6,10
    2fe4:	00f5aa23          	sw	a5,20(a1)
    2fe8:	88d664e3          	bltu	a2,a3,2870 <game_step_events+0x22c>
    2fec:	8b1ff06f          	j	289c <game_step_events+0x258>
    2ff0:	00012c23          	sw	zero,24(sp)
    2ff4:	8b5ff06f          	j	28a8 <game_step_events+0x264>

00002ff8 <game_timer_init>:
    2ff8:	00000793          	li	a5,0
    2ffc:	00000813          	li	a6,0
    3000:	00b52023          	sw	a1,0(a0)
    3004:	00c52223          	sw	a2,4(a0)
    3008:	00f52823          	sw	a5,16(a0)
    300c:	01052a23          	sw	a6,20(a0)
    3010:	00052423          	sw	zero,8(a0)
    3014:	00008067          	ret

00003018 <game_timer_due>:
    3018:	fe010113          	addi	sp,sp,-32
    301c:	00812c23          	sw	s0,24(sp)
    3020:	00112e23          	sw	ra,28(sp)
    3024:	00912a23          	sw	s1,20(sp)
    3028:	01212823          	sw	s2,16(sp)
    302c:	01312623          	sw	s3,12(sp)
    3030:	00052783          	lw	a5,0(a0)
    3034:	00b52023          	sw	a1,0(a0)
    3038:	00050413          	mv	s0,a0
    303c:	0c061263          	bnez	a2,3100 <game_timer_due+0xe8>
    3040:	40f585b3          	sub	a1,a1,a5
    3044:	00459793          	slli	a5,a1,0x4
    3048:	40b78733          	sub	a4,a5,a1
    304c:	01052903          	lw	s2,16(a0)
    3050:	00e7b7b3          	sltu	a5,a5,a4
    3054:	01c5d593          	srli	a1,a1,0x1c
    3058:	01452683          	lw	a3,20(a0)
    305c:	40f587b3          	sub	a5,a1,a5
    3060:	00271493          	slli	s1,a4,0x2
    3064:	00279793          	slli	a5,a5,0x2
    3068:	01e75713          	srli	a4,a4,0x1e
    306c:	01248933          	add	s2,s1,s2
    3070:	00f767b3          	or	a5,a4,a5
    3074:	009934b3          	sltu	s1,s2,s1
    3078:	00d787b3          	add	a5,a5,a3
    307c:	00452983          	lw	s3,4(a0)
    3080:	00f484b3          	add	s1,s1,a5
    3084:	01252823          	sw	s2,16(a0)
    3088:	00952a23          	sw	s1,20(a0)
    308c:	08098263          	beqz	s3,3110 <game_timer_due+0xf8>
    3090:	00098613          	mv	a2,s3
    3094:	00000693          	li	a3,0
    3098:	00048593          	mv	a1,s1
    309c:	00090513          	mv	a0,s2
    30a0:	774030ef          	jal	ra,6814 <__udivdi3>
    30a4:	00050793          	mv	a5,a0
    30a8:	00048593          	mv	a1,s1
    30ac:	00098613          	mv	a2,s3
    30b0:	00000693          	li	a3,0
    30b4:	00090513          	mv	a0,s2
    30b8:	00078493          	mv	s1,a5
    30bc:	411030ef          	jal	ra,6ccc <__umoddi3>
    30c0:	00a42823          	sw	a0,16(s0)
    30c4:	00b42a23          	sw	a1,20(s0)
    30c8:	00100793          	li	a5,1
    30cc:	0497f463          	bgeu	a5,s1,3114 <game_timer_due+0xfc>
    30d0:	00842783          	lw	a5,8(s0)
    30d4:	01c12083          	lw	ra,28(sp)
    30d8:	01012903          	lw	s2,16(sp)
    30dc:	fff78793          	addi	a5,a5,-1
    30e0:	009787b3          	add	a5,a5,s1
    30e4:	00f42423          	sw	a5,8(s0)
    30e8:	01812403          	lw	s0,24(sp)
    30ec:	00c12983          	lw	s3,12(sp)
    30f0:	00048513          	mv	a0,s1
    30f4:	01412483          	lw	s1,20(sp)
    30f8:	02010113          	addi	sp,sp,32
    30fc:	00008067          	ret
    3100:	00000793          	li	a5,0
    3104:	00000813          	li	a6,0
    3108:	00f52823          	sw	a5,16(a0)
    310c:	01052a23          	sw	a6,20(a0)
    3110:	00000493          	li	s1,0
    3114:	01c12083          	lw	ra,28(sp)
    3118:	01812403          	lw	s0,24(sp)
    311c:	01012903          	lw	s2,16(sp)
    3120:	00c12983          	lw	s3,12(sp)
    3124:	00048513          	mv	a0,s1
    3128:	01412483          	lw	s1,20(sp)
    312c:	02010113          	addi	sp,sp,32
    3130:	00008067          	ret

00003134 <game_hud_assets>:
    3134:	32050063          	beqz	a0,3454 <game_hud_assets+0x320>
    3138:	00058813          	mv	a6,a1
    313c:	30058c63          	beqz	a1,3454 <game_hud_assets+0x320>
    3140:	fb010113          	addi	sp,sp,-80
    3144:	03912423          	sw	s9,40(sp)
    3148:	04812623          	sw	s0,76(sp)
    314c:	04912423          	sw	s1,72(sp)
    3150:	05212223          	sw	s2,68(sp)
    3154:	05312023          	sw	s3,64(sp)
    3158:	03412e23          	sw	s4,60(sp)
    315c:	03512c23          	sw	s5,56(sp)
    3160:	03612a23          	sw	s6,52(sp)
    3164:	03712823          	sw	s7,48(sp)
    3168:	03812623          	sw	s8,44(sp)
    316c:	03a12223          	sw	s10,36(sp)
    3170:	03b12023          	sw	s11,32(sp)
    3174:	00100793          	li	a5,1
    3178:	00060893          	mv	a7,a2
    317c:	00068c93          	mv	s9,a3
    3180:	00f70663          	beq	a4,a5,318c <game_hud_assets+0x58>
    3184:	00400793          	li	a5,4
    3188:	2cf71263          	bne	a4,a5,344c <game_hud_assets+0x318>
    318c:	07f8f793          	andi	a5,a7,127
    3190:	2a079e63          	bnez	a5,344c <game_hud_assets+0x318>
    3194:	01000a13          	li	s4,16
    3198:	02ea5a33          	divu	s4,s4,a4
    319c:	000076b7          	lui	a3,0x7
    31a0:	2d868693          	addi	a3,a3,728 # 72d8 <labels.2>
    31a4:	00d12423          	sw	a3,8(sp)
    31a8:	00812683          	lw	a3,8(sp)
    31ac:	000105b7          	lui	a1,0x10
    31b0:	fff58593          	addi	a1,a1,-1 # ffff <__global_pointer$+0x812f>
    31b4:	00b12e23          	sw	a1,28(sp)
    31b8:	00007c37          	lui	s8,0x7
    31bc:	05200613          	li	a2,82
    31c0:	00088593          	mv	a1,a7
    31c4:	0006a403          	lw	s0,0(a3)
    31c8:	00175b13          	srli	s6,a4,0x1
    31cc:	34050793          	addi	a5,a0,832
    31d0:	40050d13          	addi	s10,a0,1024
    31d4:	00000493          	li	s1,0
    31d8:	10000db7          	lui	s11,0x10000
    31dc:	00900e13          	li	t3,9
    31e0:	01900393          	li	t2,25
    31e4:	00d00a93          	li	s5,13
    31e8:	1e0c0c13          	addi	s8,s8,480 # 71e0 <font.1>
    31ec:	00080313          	mv	t1,a6
    31f0:	00000893          	li	a7,0
    31f4:	010a1e93          	slli	t4,s4,0x10
    31f8:	1e060c63          	beqz	a2,33f0 <game_hud_assets+0x2bc>
    31fc:	00188893          	addi	a7,a7,1 # fffe2001 <__freertos_irq_stack_top+0xfffc74e1>
    3200:	011406b3          	add	a3,s0,a7
    3204:	0006c683          	lbu	a3,0(a3)
    3208:	fe069ae3          	bnez	a3,31fc <game_hud_assets+0xc8>
    320c:	00189993          	slli	s3,a7,0x1
    3210:	011989b3          	add	s3,s3,a7
    3214:	00299993          	slli	s3,s3,0x2
    3218:	02e9df33          	divu	t5,s3,a4
    321c:	001f1913          	slli	s2,t5,0x1
    3220:	00f90913          	addi	s2,s2,15
    3224:	ff097913          	andi	s2,s2,-16
    3228:	032a0fb3          	mul	t6,s4,s2
    322c:	07ff8f93          	addi	t6,t6,127
    3230:	f80fff93          	andi	t6,t6,-128
    3234:	01f48633          	add	a2,s1,t6
    3238:	1ccce863          	bltu	s9,a2,3408 <game_hud_assets+0x2d4>
    323c:	00958833          	add	a6,a1,s1
    3240:	01f802b3          	add	t0,a6,t6
    3244:	00b83bb3          	sltu	s7,a6,a1
    3248:	0102b533          	sltu	a0,t0,a6
    324c:	01750533          	add	a0,a0,s7
    3250:	1a051c63          	bnez	a0,3408 <game_hud_assets+0x2d4>
    3254:	1a5dea63          	bltu	s11,t0,3408 <game_hud_assets+0x2d4>
    3258:	01c12683          	lw	a3,28(sp)
    325c:	010f1513          	slli	a0,t5,0x10
    3260:	01055513          	srli	a0,a0,0x10
    3264:	00d57533          	and	a0,a0,a3
    3268:	01d56533          	or	a0,a0,t4
    326c:	00a7a423          	sw	a0,8(a5)
    3270:	81f00513          	li	a0,-2017
    3274:	00a79623          	sh	a0,12(a5)
    3278:	f0100513          	li	a0,-255
    327c:	00a79723          	sh	a0,14(a5)
    3280:	00100513          	li	a0,1
    3284:	00930bb3          	add	s7,t1,s1
    3288:	0107a023          	sw	a6,0(a5)
    328c:	00a7a823          	sw	a0,16(a5)
    3290:	0127a223          	sw	s2,4(a5)
    3294:	0007aa23          	sw	zero,20(a5)
    3298:	0007ac23          	sw	zero,24(a5)
    329c:	0007ae23          	sw	zero,28(a5)
    32a0:	000b8513          	mv	a0,s7
    32a4:	01fb8833          	add	a6,s7,t6
    32a8:	000f8863          	beqz	t6,32b8 <game_hud_assets+0x184>
    32ac:	00050023          	sb	zero,0(a0)
    32b0:	00150513          	addi	a0,a0,1
    32b4:	ff051ce3          	bne	a0,a6,32ac <game_hud_assets+0x178>
    32b8:	01000513          	li	a0,16
    32bc:	000b0293          	mv	t0,s6
    32c0:	00000493          	li	s1,0
    32c4:	00000f93          	li	t6,0
    32c8:	00c00813          	li	a6,12
    32cc:	01000693          	li	a3,16
    32d0:	0ee56863          	bltu	a0,a4,33c0 <game_hud_assets+0x28c>
    32d4:	01612223          	sw	s6,4(sp)
    32d8:	01a12623          	sw	s10,12(sp)
    32dc:	00f12823          	sw	a5,16(sp)
    32e0:	00c12a23          	sw	a2,20(sp)
    32e4:	00612c23          	sw	t1,24(sp)
    32e8:	00058513          	mv	a0,a1
    32ec:	0ae9e663          	bltu	s3,a4,3398 <game_hud_assets+0x264>
    32f0:	0012dd13          	srli	s10,t0,0x1
    32f4:	00412603          	lw	a2,4(sp)
    32f8:	009b87b3          	add	a5,s7,s1
    32fc:	00000593          	li	a1,0
    3300:	01a12023          	sw	s10,0(sp)
    3304:	06c0006f          	j	3370 <game_hud_assets+0x23c>
    3308:	03067333          	remu	t1,a2,a6
    330c:	066e6663          	bltu	t3,t1,3378 <game_hud_assets+0x244>
    3310:	01640b33          	add	s6,s0,s6
    3314:	000b4b03          	lbu	s6,0(s6)
    3318:	fbfb0b13          	addi	s6,s6,-65
    331c:	0ffb7d13          	zext.b	s10,s6
    3320:	05a3ec63          	bltu	t2,s10,3378 <game_hud_assets+0x244>
    3324:	045aea63          	bltu	s5,t0,3378 <game_hud_assets+0x244>
    3328:	003b1d13          	slli	s10,s6,0x3
    332c:	416d0b33          	sub	s6,s10,s6
    3330:	00012d03          	lw	s10,0(sp)
    3334:	016c0b33          	add	s6,s8,s6
    3338:	00135313          	srli	t1,t1,0x1
    333c:	01ab0b33          	add	s6,s6,s10
    3340:	000b4b03          	lbu	s6,0(s6)
    3344:	0066d333          	srl	t1,a3,t1
    3348:	01637333          	and	t1,t1,s6
    334c:	02030663          	beqz	t1,3378 <game_hud_assets+0x244>
    3350:	00700313          	li	t1,7
    3354:	0ff00b13          	li	s6,255
    3358:	01678023          	sb	s6,0(a5)
    335c:	006780a3          	sb	t1,1(a5)
    3360:	00158593          	addi	a1,a1,1
    3364:	00e60633          	add	a2,a2,a4
    3368:	00278793          	addi	a5,a5,2
    336c:	03e5f663          	bgeu	a1,t5,3398 <game_hud_assets+0x264>
    3370:	03065b33          	divu	s6,a2,a6
    3374:	f91b6ae3          	bltu	s6,a7,3308 <game_hud_assets+0x1d4>
    3378:	0f800313          	li	t1,248
    337c:	01f00b13          	li	s6,31
    3380:	01678023          	sb	s6,0(a5)
    3384:	006780a3          	sb	t1,1(a5)
    3388:	00158593          	addi	a1,a1,1
    338c:	00e60633          	add	a2,a2,a4
    3390:	00278793          	addi	a5,a5,2
    3394:	fde5eee3          	bltu	a1,t5,3370 <game_hud_assets+0x23c>
    3398:	001f8f93          	addi	t6,t6,1
    339c:	012484b3          	add	s1,s1,s2
    33a0:	00e282b3          	add	t0,t0,a4
    33a4:	f54fe4e3          	bltu	t6,s4,32ec <game_hud_assets+0x1b8>
    33a8:	00412b03          	lw	s6,4(sp)
    33ac:	00c12d03          	lw	s10,12(sp)
    33b0:	01012783          	lw	a5,16(sp)
    33b4:	01412603          	lw	a2,20(sp)
    33b8:	01812303          	lw	t1,24(sp)
    33bc:	00050593          	mv	a1,a0
    33c0:	00812683          	lw	a3,8(sp)
    33c4:	02078793          	addi	a5,a5,32
    33c8:	00468693          	addi	a3,a3,4
    33cc:	00d12423          	sw	a3,8(sp)
    33d0:	04fd0063          	beq	s10,a5,3410 <game_hud_assets+0x2dc>
    33d4:	0006a503          	lw	a0,0(a3)
    33d8:	00060493          	mv	s1,a2
    33dc:	00812683          	lw	a3,8(sp)
    33e0:	00054603          	lbu	a2,0(a0)
    33e4:	00000893          	li	a7,0
    33e8:	0006a403          	lw	s0,0(a3)
    33ec:	e00618e3          	bnez	a2,31fc <game_hud_assets+0xc8>
    33f0:	00048613          	mv	a2,s1
    33f4:	00000f93          	li	t6,0
    33f8:	00000913          	li	s2,0
    33fc:	00000f13          	li	t5,0
    3400:	00000993          	li	s3,0
    3404:	e2ccfce3          	bgeu	s9,a2,323c <game_hud_assets+0x108>
    3408:	ffc00513          	li	a0,-4
    340c:	0080006f          	j	3414 <game_hud_assets+0x2e0>
    3410:	00060513          	mv	a0,a2
    3414:	04c12403          	lw	s0,76(sp)
    3418:	04812483          	lw	s1,72(sp)
    341c:	04412903          	lw	s2,68(sp)
    3420:	04012983          	lw	s3,64(sp)
    3424:	03c12a03          	lw	s4,60(sp)
    3428:	03812a83          	lw	s5,56(sp)
    342c:	03412b03          	lw	s6,52(sp)
    3430:	03012b83          	lw	s7,48(sp)
    3434:	02c12c03          	lw	s8,44(sp)
    3438:	02812c83          	lw	s9,40(sp)
    343c:	02412d03          	lw	s10,36(sp)
    3440:	02012d83          	lw	s11,32(sp)
    3444:	05010113          	addi	sp,sp,80
    3448:	00008067          	ret
    344c:	ffe00513          	li	a0,-2
    3450:	fc5ff06f          	j	3414 <game_hud_assets+0x2e0>
    3454:	ffe00513          	li	a0,-2
    3458:	00008067          	ret

0000345c <game_hud_observe>:
    345c:	0005a783          	lw	a5,0(a1)
    3460:	fe010113          	addi	sp,sp,-32
    3464:	00812c23          	sw	s0,24(sp)
    3468:	01412423          	sw	s4,8(sp)
    346c:	01512223          	sw	s5,4(sp)
    3470:	00112e23          	sw	ra,28(sp)
    3474:	00912a23          	sw	s1,20(sp)
    3478:	01212823          	sw	s2,16(sp)
    347c:	01312623          	sw	s3,12(sp)
    3480:	01612023          	sw	s6,0(sp)
    3484:	00f52423          	sw	a5,8(a0)
    3488:	00050413          	mv	s0,a0
    348c:	0545a783          	lw	a5,84(a1)
    3490:	0505a503          	lw	a0,80(a1)
    3494:	01842703          	lw	a4,24(s0)
    3498:	00f42a23          	sw	a5,20(s0)
    349c:	00a42823          	sw	a0,16(s0)
    34a0:	0e05aa03          	lw	s4,224(a1)
    34a4:	0e45aa83          	lw	s5,228(a1)
    34a8:	10070a63          	beqz	a4,35bc <game_hud_observe+0x160>
    34ac:	05c5a783          	lw	a5,92(a1)
    34b0:	02842703          	lw	a4,40(s0)
    34b4:	01c42903          	lw	s2,28(s0)
    34b8:	00068493          	mv	s1,a3
    34bc:	02c42683          	lw	a3,44(s0)
    34c0:	00e78733          	add	a4,a5,a4
    34c4:	00f737b3          	sltu	a5,a4,a5
    34c8:	00d787b3          	add	a5,a5,a3
    34cc:	00190913          	addi	s2,s2,1
    34d0:	02e42423          	sw	a4,40(s0)
    34d4:	02f42623          	sw	a5,44(s0)
    34d8:	01242e23          	sw	s2,28(s0)
    34dc:	0a048c63          	beqz	s1,3594 <game_hud_observe+0x138>
    34e0:	02042983          	lw	s3,32(s0)
    34e4:	02442683          	lw	a3,36(s0)
    34e8:	00060813          	mv	a6,a2
    34ec:	413a09b3          	sub	s3,s4,s3
    34f0:	013a3633          	sltu	a2,s4,s3
    34f4:	40da86b3          	sub	a3,s5,a3
    34f8:	40c68b33          	sub	s6,a3,a2
    34fc:	0cc68a63          	beq	a3,a2,35d0 <game_hud_observe+0x174>
    3500:	00f766b3          	or	a3,a4,a5
    3504:	08068863          	beqz	a3,3594 <game_hud_observe+0x138>
    3508:	030905b3          	mul	a1,s2,a6
    350c:	01f79693          	slli	a3,a5,0x1f
    3510:	00175513          	srli	a0,a4,0x1
    3514:	00a6e533          	or	a0,a3,a0
    3518:	0017d893          	srli	a7,a5,0x1
    351c:	00070613          	mv	a2,a4
    3520:	00078693          	mv	a3,a5
    3524:	03093833          	mulhu	a6,s2,a6
    3528:	00a58533          	add	a0,a1,a0
    352c:	00b535b3          	sltu	a1,a0,a1
    3530:	01180833          	add	a6,a6,a7
    3534:	010585b3          	add	a1,a1,a6
    3538:	2dc030ef          	jal	ra,6814 <__udivdi3>
    353c:	032485b3          	mul	a1,s1,s2
    3540:	01fb1793          	slli	a5,s6,0x1f
    3544:	0019d713          	srli	a4,s3,0x1
    3548:	00e7e733          	or	a4,a5,a4
    354c:	001b5813          	srli	a6,s6,0x1
    3550:	00a42023          	sw	a0,0(s0)
    3554:	00098613          	mv	a2,s3
    3558:	000b0693          	mv	a3,s6
    355c:	0324b7b3          	mulhu	a5,s1,s2
    3560:	00e58533          	add	a0,a1,a4
    3564:	00b535b3          	sltu	a1,a0,a1
    3568:	010787b3          	add	a5,a5,a6
    356c:	00f585b3          	add	a1,a1,a5
    3570:	2a4030ef          	jal	ra,6814 <__udivdi3>
    3574:	00000793          	li	a5,0
    3578:	00000813          	li	a6,0
    357c:	00a42223          	sw	a0,4(s0)
    3580:	03442023          	sw	s4,32(s0)
    3584:	03542223          	sw	s5,36(s0)
    3588:	02f42423          	sw	a5,40(s0)
    358c:	03042623          	sw	a6,44(s0)
    3590:	00042e23          	sw	zero,28(s0)
    3594:	01c12083          	lw	ra,28(sp)
    3598:	01812403          	lw	s0,24(sp)
    359c:	01412483          	lw	s1,20(sp)
    35a0:	01012903          	lw	s2,16(sp)
    35a4:	00c12983          	lw	s3,12(sp)
    35a8:	00812a03          	lw	s4,8(sp)
    35ac:	00412a83          	lw	s5,4(sp)
    35b0:	00012b03          	lw	s6,0(sp)
    35b4:	02010113          	addi	sp,sp,32
    35b8:	00008067          	ret
    35bc:	00100793          	li	a5,1
    35c0:	00f42c23          	sw	a5,24(s0)
    35c4:	03442023          	sw	s4,32(s0)
    35c8:	03542223          	sw	s5,36(s0)
    35cc:	fc9ff06f          	j	3594 <game_hud_observe+0x138>
    35d0:	fc99e2e3          	bltu	s3,s1,3594 <game_hud_observe+0x138>
    35d4:	f2dff06f          	j	3500 <game_hud_observe+0xa4>

000035d8 <game_hud_export>:
    35d8:	00050793          	mv	a5,a0
    35dc:	1c050a63          	beqz	a0,37b0 <game_hud_export+0x1d8>
    35e0:	fa010113          	addi	sp,sp,-96
    35e4:	05412623          	sw	s4,76(sp)
    35e8:	04812e23          	sw	s0,92(sp)
    35ec:	04912c23          	sw	s1,88(sp)
    35f0:	05212a23          	sw	s2,84(sp)
    35f4:	05312823          	sw	s3,80(sp)
    35f8:	05512423          	sw	s5,72(sp)
    35fc:	05612223          	sw	s6,68(sp)
    3600:	05712023          	sw	s7,64(sp)
    3604:	03812e23          	sw	s8,60(sp)
    3608:	00058a13          	mv	s4,a1
    360c:	18058a63          	beqz	a1,37a0 <game_hud_export+0x1c8>
    3610:	00060513          	mv	a0,a2
    3614:	00100613          	li	a2,1
    3618:	00c70663          	beq	a4,a2,3624 <game_hud_export+0x4c>
    361c:	00400613          	li	a2,4
    3620:	18c71063          	bne	a4,a2,37a0 <game_hud_export+0x1c8>
    3624:	18a6e263          	bltu	a3,a0,37a8 <game_hud_export+0x1d0>
    3628:	40a686b3          	sub	a3,a3,a0
    362c:	04100613          	li	a2,65
    3630:	16d67c63          	bgeu	a2,a3,37a8 <game_hud_export+0x1d0>
    3634:	3e800993          	li	s3,1000
    3638:	02e9d9b3          	divu	s3,s3,a4
    363c:	00c7a583          	lw	a1,12(a5)
    3640:	0047a883          	lw	a7,4(a5)
    3644:	0087a803          	lw	a6,8(a5)
    3648:	0107a603          	lw	a2,16(a5)
    364c:	0147a683          	lw	a3,20(a5)
    3650:	0007a783          	lw	a5,0(a5)
    3654:	000103b7          	lui	t2,0x10
    3658:	fff38393          	addi	t2,t2,-1 # ffff <__global_pointer$+0x812f>
    365c:	00007437          	lui	s0,0x7
    3660:	02b12223          	sw	a1,36(sp)
    3664:	00f12c23          	sw	a5,24(sp)
    3668:	01112e23          	sw	a7,28(sp)
    366c:	03012023          	sw	a6,32(sp)
    3670:	02c12423          	sw	a2,40(sp)
    3674:	02d12623          	sw	a3,44(sp)
    3678:	1c840413          	addi	s0,s0,456 # 71c8 <ys.0>
    367c:	01810493          	addi	s1,sp,24
    3680:	01a00593          	li	a1,26
    3684:	00c10e13          	addi	t3,sp,12
    3688:	0ff00293          	li	t0,255
    368c:	fe000fb7          	lui	t6,0xfe000
    3690:	00a00313          	li	t1,10
    3694:	00900f13          	li	t5,9
    3698:	3e800b13          	li	s6,1000
    369c:	02000a93          	li	s5,32
    36a0:	0079f9b3          	and	s3,s3,t2
    36a4:	00042e83          	lw	t4,0(s0)
    36a8:	00451693          	slli	a3,a0,0x4
    36ac:	0004a783          	lw	a5,0(s1)
    36b0:	02eed633          	divu	a2,t4,a4
    36b4:	00da06b3          	add	a3,s4,a3
    36b8:	01f50833          	add	a6,a0,t6
    36bc:	00a6a423          	sw	a0,8(a3)
    36c0:	00150913          	addi	s2,a0,1
    36c4:	00b69223          	sh	a1,4(a3)
    36c8:	00569323          	sh	t0,6(a3)
    36cc:	0106a623          	sw	a6,12(a3)
    36d0:	00000513          	li	a0,0
    36d4:	01061613          	slli	a2,a2,0x10
    36d8:	00c9e633          	or	a2,s3,a2
    36dc:	00c6a023          	sw	a2,0(a3)
    36e0:	0267f8b3          	remu	a7,a5,t1
    36e4:	00150513          	addi	a0,a0,1
    36e8:	00ae0633          	add	a2,t3,a0
    36ec:	00078813          	mv	a6,a5
    36f0:	ff160fa3          	sb	a7,-1(a2)
    36f4:	0267d7b3          	divu	a5,a5,t1
    36f8:	ff0f64e3          	bltu	t5,a6,36e0 <game_hud_export+0x108>
    36fc:	016e8e93          	addi	t4,t4,22
    3700:	00090813          	mv	a6,s2
    3704:	40db0bb3          	sub	s7,s6,a3
    3708:	02eedeb3          	divu	t4,t4,a4
    370c:	010e9e93          	slli	t4,t4,0x10
    3710:	00db87b3          	add	a5,s7,a3
    3714:	02e7d7b3          	divu	a5,a5,a4
    3718:	fff64883          	lbu	a7,-1(a2)
    371c:	01f80c33          	add	s8,a6,t6
    3720:	0106ac23          	sw	a6,24(a3)
    3724:	00988893          	addi	a7,a7,9
    3728:	01169a23          	sh	a7,20(a3)
    372c:	00569b23          	sh	t0,22(a3)
    3730:	0186ae23          	sw	s8,28(a3)
    3734:	01068693          	addi	a3,a3,16
    3738:	fff60613          	addi	a2,a2,-1
    373c:	00180813          	addi	a6,a6,1
    3740:	01079793          	slli	a5,a5,0x10
    3744:	0107d793          	srli	a5,a5,0x10
    3748:	0077f7b3          	and	a5,a5,t2
    374c:	01d7e7b3          	or	a5,a5,t4
    3750:	00f6a023          	sw	a5,0(a3)
    3754:	face1ee3          	bne	t3,a2,3710 <game_hud_export+0x138>
    3758:	00158593          	addi	a1,a1,1
    375c:	01059593          	slli	a1,a1,0x10
    3760:	0105d593          	srli	a1,a1,0x10
    3764:	00a90533          	add	a0,s2,a0
    3768:	00440413          	addi	s0,s0,4
    376c:	00448493          	addi	s1,s1,4
    3770:	f3559ae3          	bne	a1,s5,36a4 <game_hud_export+0xcc>
    3774:	05c12403          	lw	s0,92(sp)
    3778:	05812483          	lw	s1,88(sp)
    377c:	05412903          	lw	s2,84(sp)
    3780:	05012983          	lw	s3,80(sp)
    3784:	04c12a03          	lw	s4,76(sp)
    3788:	04812a83          	lw	s5,72(sp)
    378c:	04412b03          	lw	s6,68(sp)
    3790:	04012b83          	lw	s7,64(sp)
    3794:	03c12c03          	lw	s8,60(sp)
    3798:	06010113          	addi	sp,sp,96
    379c:	00008067          	ret
    37a0:	ffe00513          	li	a0,-2
    37a4:	fd1ff06f          	j	3774 <game_hud_export+0x19c>
    37a8:	ffc00513          	li	a0,-4
    37ac:	fc9ff06f          	j	3774 <game_hud_export+0x19c>
    37b0:	ffe00513          	li	a0,-2
    37b4:	00008067          	ret

000037b8 <game_demo_input>:
    37b8:	1e000713          	li	a4,480
    37bc:	02e57733          	remu	a4,a0,a4
    37c0:	07700693          	li	a3,119
    37c4:	00050793          	mv	a5,a0
    37c8:	02200513          	li	a0,34
    37cc:	00e6f863          	bgeu	a3,a4,37dc <game_demo_input+0x24>
    37d0:	0ef00693          	li	a3,239
    37d4:	03100513          	li	a0,49
    37d8:	02e6e663          	bltu	a3,a4,3804 <game_demo_input+0x4c>
    37dc:	25800713          	li	a4,600
    37e0:	00e78e63          	beq	a5,a4,37fc <game_demo_input+0x44>
    37e4:	29400713          	li	a4,660
    37e8:	00e78a63          	beq	a5,a4,37fc <game_demo_input+0x44>
    37ec:	38400713          	li	a4,900
    37f0:	02e79663          	bne	a5,a4,381c <game_demo_input+0x64>
    37f4:	04056513          	ori	a0,a0,64
    37f8:	00008067          	ret
    37fc:	08056513          	ori	a0,a0,128
    3800:	00008067          	ret
    3804:	16700693          	li	a3,359
    3808:	00e6b733          	sltu	a4,a3,a4
    380c:	40e00733          	neg	a4,a4
    3810:	01177513          	andi	a0,a4,17
    3814:	02150513          	addi	a0,a0,33
    3818:	fc5ff06f          	j	37dc <game_demo_input+0x24>
    381c:	4b000713          	li	a4,1200
    3820:	fce79ce3          	bne	a5,a4,37f8 <game_demo_input+0x40>
    3824:	04056513          	ori	a0,a0,64
    3828:	fd1ff06f          	j	37f8 <game_demo_input+0x40>

0000382c <game_assets_init>:
    382c:	00050793          	mv	a5,a0
    3830:	76050463          	beqz	a0,3f98 <game_assets_init+0x76c>
    3834:	00058e93          	mv	t4,a1
    3838:	76058063          	beqz	a1,3f98 <game_assets_init+0x76c>
    383c:	f8010113          	addi	sp,sp,-128
    3840:	07612223          	sw	s6,100(sp)
    3844:	06812e23          	sw	s0,124(sp)
    3848:	00070b13          	mv	s6,a4
    384c:	06912c23          	sw	s1,120(sp)
    3850:	07212a23          	sw	s2,116(sp)
    3854:	07312823          	sw	s3,112(sp)
    3858:	07412623          	sw	s4,108(sp)
    385c:	07512423          	sw	s5,104(sp)
    3860:	07712023          	sw	s7,96(sp)
    3864:	05812e23          	sw	s8,92(sp)
    3868:	05912c23          	sw	s9,88(sp)
    386c:	05a12a23          	sw	s10,84(sp)
    3870:	05b12823          	sw	s11,80(sp)
    3874:	00100713          	li	a4,1
    3878:	00060513          	mv	a0,a2
    387c:	00068893          	mv	a7,a3
    3880:	00eb0663          	beq	s6,a4,388c <game_assets_init+0x60>
    3884:	00400713          	li	a4,4
    3888:	6eeb1a63          	bne	s6,a4,3f7c <game_assets_init+0x750>
    388c:	07f57713          	andi	a4,a0,127
    3890:	6e071663          	bnez	a4,3f7c <game_assets_init+0x750>
    3894:	000106b7          	lui	a3,0x10
    3898:	fff68693          	addi	a3,a3,-1 # ffff <__global_pointer$+0x812f>
    389c:	04d12023          	sw	a3,64(sp)
    38a0:	000076b7          	lui	a3,0x7
    38a4:	2f068693          	addi	a3,a3,752 # 72f0 <labels.2+0x18>
    38a8:	04d12223          	sw	a3,68(sp)
    38ac:	000076b7          	lui	a3,0x7
    38b0:	42068693          	addi	a3,a3,1056 # 7420 <digits>
    38b4:	04d12423          	sw	a3,72(sp)
    38b8:	000076b7          	lui	a3,0x7
    38bc:	3fc68693          	addi	a3,a3,1020 # 73fc <labels.2>
    38c0:	04d12623          	sw	a3,76(sp)
    38c4:	000076b7          	lui	a3,0x7
    38c8:	81018713          	addi	a4,gp,-2032 # 76e0 <colors.0>
    38cc:	34468693          	addi	a3,a3,836 # 7344 <font.1>
    38d0:	00e12e23          	sw	a4,28(sp)
    38d4:	00000b93          	li	s7,0
    38d8:	02d12023          	sw	a3,32(sp)
    38dc:	001b5d13          	srli	s10,s6,0x1
    38e0:	00000413          	li	s0,0
    38e4:	ff700613          	li	a2,-9
    38e8:	fea00713          	li	a4,-22
    38ec:	01400c13          	li	s8,20
    38f0:	00900c93          	li	s9,9
    38f4:	000e8f13          	mv	t5,t4
    38f8:	00088313          	mv	t1,a7
    38fc:	280b8063          	beqz	s7,3b7c <game_assets_init+0x350>
    3900:	01300693          	li	a3,19
    3904:	54db8e63          	beq	s7,a3,3e60 <game_assets_init+0x634>
    3908:	5b8b8063          	beq	s7,s8,3ea8 <game_assets_init+0x67c>
    390c:	00100693          	li	a3,1
    3910:	52db9a63          	bne	s7,a3,3e44 <game_assets_init+0x618>
    3914:	04000693          	li	a3,64
    3918:	ff800e13          	li	t3,-8
    391c:	04000f93          	li	t6,64
    3920:	00068a13          	mv	s4,a3
    3924:	036a5833          	divu	a6,s4,s6
    3928:	036fd933          	divu	s2,t6,s6
    392c:	00181693          	slli	a3,a6,0x1
    3930:	00f68693          	addi	a3,a3,15
    3934:	ff06fd93          	andi	s11,a3,-16
    3938:	03b908b3          	mul	a7,s2,s11
    393c:	07f88893          	addi	a7,a7,127
    3940:	f808f893          	andi	a7,a7,-128
    3944:	008886b3          	add	a3,a7,s0
    3948:	56d36a63          	bltu	t1,a3,3ebc <game_assets_init+0x690>
    394c:	00850eb3          	add	t4,a0,s0
    3950:	011e82b3          	add	t0,t4,a7
    3954:	00aeb3b3          	sltu	t2,t4,a0
    3958:	01d2b5b3          	sltu	a1,t0,t4
    395c:	007585b3          	add	a1,a1,t2
    3960:	54059e63          	bnez	a1,3ebc <game_assets_init+0x690>
    3964:	100005b7          	lui	a1,0x10000
    3968:	5455ea63          	bltu	a1,t0,3ebc <game_assets_init+0x690>
    396c:	04012383          	lw	t2,64(sp)
    3970:	01081593          	slli	a1,a6,0x10
    3974:	0105d593          	srli	a1,a1,0x10
    3978:	01091293          	slli	t0,s2,0x10
    397c:	0075f5b3          	and	a1,a1,t2
    3980:	0055e5b3          	or	a1,a1,t0
    3984:	00b7a423          	sw	a1,8(a5)
    3988:	81f00593          	li	a1,-2017
    398c:	00b79623          	sh	a1,12(a5)
    3990:	f0100593          	li	a1,-255
    3994:	008f02b3          	add	t0,t5,s0
    3998:	00b79723          	sh	a1,14(a5)
    399c:	00100593          	li	a1,1
    39a0:	01d7a023          	sw	t4,0(a5)
    39a4:	00b7a823          	sw	a1,16(a5)
    39a8:	00512a23          	sw	t0,20(sp)
    39ac:	01b7a223          	sw	s11,4(a5)
    39b0:	0007aa23          	sw	zero,20(a5)
    39b4:	0007ac23          	sw	zero,24(a5)
    39b8:	0007ae23          	sw	zero,28(a5)
    39bc:	00028593          	mv	a1,t0
    39c0:	00588eb3          	add	t4,a7,t0
    39c4:	00088863          	beqz	a7,39d4 <game_assets_init+0x1a8>
    39c8:	00058023          	sb	zero,0(a1) # 10000000 <__freertos_irq_stack_top+0xffe54e0>
    39cc:	00158593          	addi	a1,a1,1
    39d0:	febe9ce3          	bne	t4,a1,39c8 <game_assets_init+0x19c>
    39d4:	176fee63          	bltu	t6,s6,3b50 <game_assets_init+0x324>
    39d8:	04412403          	lw	s0,68(sp)
    39dc:	002b9e93          	slli	t4,s7,0x2
    39e0:	001e1f93          	slli	t6,t3,0x1
    39e4:	008e8eb3          	add	t4,t4,s0
    39e8:	04812403          	lw	s0,72(sp)
    39ec:	00371593          	slli	a1,a4,0x3
    39f0:	00e585b3          	add	a1,a1,a4
    39f4:	01f404b3          	add	s1,s0,t6
    39f8:	04c12f83          	lw	t6,76(sp)
    39fc:	ffcd0993          	addi	s3,s10,-4 # fffc <__global_pointer$+0x812c>
    3a00:	000d0893          	mv	a7,s10
    3a04:	00bf85b3          	add	a1,t6,a1
    3a08:	00b12423          	sw	a1,8(sp)
    3a0c:	ffeb8593          	addi	a1,s7,-2
    3a10:	00000393          	li	t2,0
    3a14:	00000293          	li	t0,0
    3a18:	00b12c23          	sw	a1,24(sp)
    3a1c:	02d12223          	sw	a3,36(sp)
    3a20:	000a0a93          	mv	s5,s4
    3a24:	02c12423          	sw	a2,40(sp)
    3a28:	02f12623          	sw	a5,44(sp)
    3a2c:	02e12823          	sw	a4,48(sp)
    3a30:	03e12a23          	sw	t5,52(sp)
    3a34:	02a12c23          	sw	a0,56(sp)
    3a38:	02612e23          	sw	t1,60(sp)
    3a3c:	0f6ae263          	bltu	s5,s6,3b20 <game_assets_init+0x2f4>
    3a40:	0028df93          	srli	t6,a7,0x2
    3a44:	001f9793          	slli	a5,t6,0x1
    3a48:	01f787b3          	add	a5,a5,t6
    3a4c:	00e00313          	li	t1,14
    3a50:	40f307b3          	sub	a5,t1,a5
    3a54:	00f12223          	sw	a5,4(sp)
    3a58:	0018d793          	srli	a5,a7,0x1
    3a5c:	00f12823          	sw	a5,16(sp)
    3a60:	01412783          	lw	a5,20(sp)
    3a64:	01000613          	li	a2,16
    3a68:	01500513          	li	a0,21
    3a6c:	01f12623          	sw	t6,12(sp)
    3a70:	007787b3          	add	a5,a5,t2
    3a74:	ff0d0593          	addi	a1,s10,-16
    3a78:	41a60633          	sub	a2,a2,s10
    3a7c:	000d0693          	mv	a3,s10
    3a80:	00000713          	li	a4,0
    3a84:	02f00f13          	li	t5,47
    3a88:	19756663          	bltu	a0,s7,3c14 <game_assets_init+0x3e8>
    3a8c:	30ab8c63          	beq	s7,a0,3da4 <game_assets_init+0x578>
    3a90:	2fccf663          	bgeu	s9,t3,3d7c <game_assets_init+0x550>
    3a94:	017c6663          	bltu	s8,s7,3aa0 <game_assets_init+0x274>
    3a98:	000ea303          	lw	t1,0(t4)
    3a9c:	00030067          	jr	t1
    3aa0:	ff888613          	addi	a2,a7,-8
    3aa4:	02c60533          	mul	a0,a2,a2
    3aa8:	00300593          	li	a1,3
    3aac:	0340006f          	j	3ae0 <game_assets_init+0x2b4>
    3ab0:	00700f93          	li	t6,7
    3ab4:	33fb8263          	beq	s7,t6,3dd8 <game_assets_init+0x5ac>
    3ab8:	03000f13          	li	t5,48
    3abc:	2e6f4a63          	blt	t5,t1,3db0 <game_assets_init+0x584>
    3ac0:	fe000313          	li	t1,-32
    3ac4:	00678023          	sb	t1,0(a5)
    3ac8:	fff00313          	li	t1,-1
    3acc:	006780a3          	sb	t1,1(a5)
    3ad0:	00170713          	addi	a4,a4,1
    3ad4:	00278793          	addi	a5,a5,2
    3ad8:	016686b3          	add	a3,a3,s6
    3adc:	05077263          	bgeu	a4,a6,3b20 <game_assets_init+0x2f4>
    3ae0:	ff868f13          	addi	t5,a3,-8
    3ae4:	03ef0333          	mul	t1,t5,t5
    3ae8:	01812f83          	lw	t6,24(sp)
    3aec:	00a30333          	add	t1,t1,a0
    3af0:	fdf5e0e3          	bltu	a1,t6,3ab0 <game_assets_init+0x284>
    3af4:	03100f13          	li	t5,49
    3af8:	2a6f4c63          	blt	t5,t1,3db0 <game_assets_init+0x584>
    3afc:	00800f13          	li	t5,8
    3b00:	306f4463          	blt	t5,t1,3e08 <game_assets_init+0x5dc>
    3b04:	fff00313          	li	t1,-1
    3b08:	00678023          	sb	t1,0(a5)
    3b0c:	006780a3          	sb	t1,1(a5)
    3b10:	00170713          	addi	a4,a4,1
    3b14:	00278793          	addi	a5,a5,2
    3b18:	016686b3          	add	a3,a3,s6
    3b1c:	fd0762e3          	bltu	a4,a6,3ae0 <game_assets_init+0x2b4>
    3b20:	00128293          	addi	t0,t0,1
    3b24:	01b383b3          	add	t2,t2,s11
    3b28:	016888b3          	add	a7,a7,s6
    3b2c:	016989b3          	add	s3,s3,s6
    3b30:	f122e6e3          	bltu	t0,s2,3a3c <game_assets_init+0x210>
    3b34:	02412683          	lw	a3,36(sp)
    3b38:	02812603          	lw	a2,40(sp)
    3b3c:	02c12783          	lw	a5,44(sp)
    3b40:	03012703          	lw	a4,48(sp)
    3b44:	03412f03          	lw	t5,52(sp)
    3b48:	03812503          	lw	a0,56(sp)
    3b4c:	03c12303          	lw	t1,60(sp)
    3b50:	01c12803          	lw	a6,28(sp)
    3b54:	001b8b93          	addi	s7,s7,1
    3b58:	01a00593          	li	a1,26
    3b5c:	00280813          	addi	a6,a6,2
    3b60:	01012e23          	sw	a6,28(sp)
    3b64:	00170713          	addi	a4,a4,1
    3b68:	02078793          	addi	a5,a5,32
    3b6c:	00160613          	addi	a2,a2,1
    3b70:	40bb8263          	beq	s7,a1,3f74 <game_assets_init+0x748>
    3b74:	00068413          	mv	s0,a3
    3b78:	d80b94e3          	bnez	s7,3900 <game_assets_init+0xd4>
    3b7c:	02000693          	li	a3,32
    3b80:	00060e13          	mv	t3,a2
    3b84:	02000f93          	li	t6,32
    3b88:	00068a13          	mv	s4,a3
    3b8c:	d99ff06f          	j	3924 <game_assets_init+0xf8>
    3b90:	fe088f93          	addi	t6,a7,-32
    3b94:	fe068313          	addi	t1,a3,-32
    3b98:	03ff8fb3          	mul	t6,t6,t6
    3b9c:	2a300a13          	li	s4,675
    3ba0:	02630333          	mul	t1,t1,t1
    3ba4:	01f30333          	add	t1,t1,t6
    3ba8:	046a4063          	blt	s4,t1,3be8 <game_assets_init+0x3bc>
    3bac:	0ff00413          	li	s0,255
    3bb0:	20644863          	blt	s0,t1,3dc0 <game_assets_init+0x594>
    3bb4:	00078023          	sb	zero,0(a5)
    3bb8:	ffd00313          	li	t1,-3
    3bbc:	006780a3          	sb	t1,1(a5)
    3bc0:	00170713          	addi	a4,a4,1
    3bc4:	00278793          	addi	a5,a5,2
    3bc8:	016686b3          	add	a3,a3,s6
    3bcc:	016585b3          	add	a1,a1,s6
    3bd0:	41660633          	sub	a2,a2,s6
    3bd4:	f50776e3          	bgeu	a4,a6,3b20 <game_assets_init+0x2f4>
    3bd8:	fe068313          	addi	t1,a3,-32
    3bdc:	02630333          	mul	t1,t1,t1
    3be0:	01f30333          	add	t1,t1,t6
    3be4:	fc6a54e3          	bge	s4,t1,3bac <game_assets_init+0x380>
    3be8:	0f800313          	li	t1,248
    3bec:	01f00f93          	li	t6,31
    3bf0:	01f78023          	sb	t6,0(a5)
    3bf4:	006780a3          	sb	t1,1(a5)
    3bf8:	00170713          	addi	a4,a4,1
    3bfc:	00278793          	addi	a5,a5,2
    3c00:	016686b3          	add	a3,a3,s6
    3c04:	016585b3          	add	a1,a1,s6
    3c08:	41660633          	sub	a2,a2,s6
    3c0c:	f1077ae3          	bgeu	a4,a6,3b20 <game_assets_init+0x2f4>
    3c10:	e7757ee3          	bgeu	a0,s7,3a8c <game_assets_init+0x260>
    3c14:	fcdf6ae3          	bltu	t5,a3,3be8 <game_assets_init+0x3bc>
    3c18:	00600413          	li	s0,6
    3c1c:	0286d333          	divu	t1,a3,s0
    3c20:	00812f83          	lw	t6,8(sp)
    3c24:	006f8333          	add	t1,t6,t1
    3c28:	00034303          	lbu	t1,0(t1)
    3c2c:	fa030ee3          	beqz	t1,3be8 <game_assets_init+0x3bc>
    3c30:	00d00f93          	li	t6,13
    3c34:	fb1feae3          	bltu	t6,a7,3be8 <game_assets_init+0x3bc>
    3c38:	0286ffb3          	remu	t6,a3,s0
    3c3c:	00500a13          	li	s4,5
    3c40:	fb4f84e3          	beq	t6,s4,3be8 <game_assets_init+0x3bc>
    3c44:	02012403          	lw	s0,32(sp)
    3c48:	fbf30313          	addi	t1,t1,-65
    3c4c:	00331a13          	slli	s4,t1,0x3
    3c50:	406a0333          	sub	t1,s4,t1
    3c54:	00640333          	add	t1,s0,t1
    3c58:	01012403          	lw	s0,16(sp)
    3c5c:	01000a13          	li	s4,16
    3c60:	01fa5a33          	srl	s4,s4,t6
    3c64:	00830333          	add	t1,t1,s0
    3c68:	00034303          	lbu	t1,0(t1)
    3c6c:	01437333          	and	t1,t1,s4
    3c70:	f6030ce3          	beqz	t1,3be8 <game_assets_init+0x3bc>
    3c74:	01600a13          	li	s4,22
    3c78:	0fd00313          	li	t1,253
    3c7c:	02000f93          	li	t6,32
    3c80:	f74b98e3          	bne	s7,s4,3bf0 <game_assets_init+0x3c4>
    3c84:	00700313          	li	t1,7
    3c88:	0e000f93          	li	t6,224
    3c8c:	f65ff06f          	j	3bf0 <game_assets_init+0x3c4>
    3c90:	ff468313          	addi	t1,a3,-12
    3c94:	00700413          	li	s0,7
    3c98:	01f00a13          	li	s4,31
    3c9c:	ff800f93          	li	t6,-8
    3ca0:	02646863          	bltu	s0,t1,3cd0 <game_assets_init+0x4a4>
    3ca4:	01478023          	sb	s4,0(a5)
    3ca8:	01f780a3          	sb	t6,1(a5)
    3cac:	00170713          	addi	a4,a4,1
    3cb0:	00278793          	addi	a5,a5,2
    3cb4:	016686b3          	add	a3,a3,s6
    3cb8:	016585b3          	add	a1,a1,s6
    3cbc:	41660633          	sub	a2,a2,s6
    3cc0:	e70770e3          	bgeu	a4,a6,3b20 <game_assets_init+0x2f4>
    3cc4:	ff468313          	addi	t1,a3,-12
    3cc8:	00700413          	li	s0,7
    3ccc:	fc647ce3          	bgeu	s0,t1,3ca4 <game_assets_init+0x478>
    3cd0:	0ff00313          	li	t1,255
    3cd4:	0c000f93          	li	t6,192
    3cd8:	f19ff06f          	j	3bf0 <game_assets_init+0x3c4>
    3cdc:	00300f93          	li	t6,3
    3ce0:	ffe68313          	addi	t1,a3,-2
    3ce4:	01f00a13          	li	s4,31
    3ce8:	026ff863          	bgeu	t6,t1,3d18 <game_assets_init+0x4ec>
    3cec:	ff800313          	li	t1,-8
    3cf0:	01478023          	sb	s4,0(a5)
    3cf4:	006780a3          	sb	t1,1(a5)
    3cf8:	00170713          	addi	a4,a4,1
    3cfc:	00278793          	addi	a5,a5,2
    3d00:	016686b3          	add	a3,a3,s6
    3d04:	016585b3          	add	a1,a1,s6
    3d08:	41660633          	sub	a2,a2,s6
    3d0c:	e1077ae3          	bgeu	a4,a6,3b20 <game_assets_init+0x2f4>
    3d10:	ffe68313          	addi	t1,a3,-2
    3d14:	fc6fece3          	bltu	t6,t1,3cec <game_assets_init+0x4c0>
    3d18:	07f00313          	li	t1,127
    3d1c:	0ff00f93          	li	t6,255
    3d20:	ed1ff06f          	j	3bf0 <game_assets_init+0x3c4>
    3d24:	00c12403          	lw	s0,12(sp)
    3d28:	0026d313          	srli	t1,a3,0x2
    3d2c:	01f00a13          	li	s4,31
    3d30:	ff800f93          	li	t6,-8
    3d34:	02640e63          	beq	s0,t1,3d70 <game_assets_init+0x544>
    3d38:	00640333          	add	t1,s0,t1
    3d3c:	00700413          	li	s0,7
    3d40:	08830863          	beq	t1,s0,3dd0 <game_assets_init+0x5a4>
    3d44:	01478023          	sb	s4,0(a5)
    3d48:	01f780a3          	sb	t6,1(a5)
    3d4c:	00170713          	addi	a4,a4,1
    3d50:	00278793          	addi	a5,a5,2
    3d54:	016686b3          	add	a3,a3,s6
    3d58:	016585b3          	add	a1,a1,s6
    3d5c:	41660633          	sub	a2,a2,s6
    3d60:	dd0770e3          	bgeu	a4,a6,3b20 <game_assets_init+0x2f4>
    3d64:	00c12403          	lw	s0,12(sp)
    3d68:	0026d313          	srli	t1,a3,0x2
    3d6c:	fc6416e3          	bne	s0,t1,3d38 <game_assets_init+0x50c>
    3d70:	0f800313          	li	t1,248
    3d74:	00000f93          	li	t6,0
    3d78:	e79ff06f          	j	3bf0 <game_assets_init+0x3c4>
    3d7c:	00412a03          	lw	s4,4(sp)
    3d80:	0004d303          	lhu	t1,0(s1)
    3d84:	0026df93          	srli	t6,a3,0x2
    3d88:	41fa0fb3          	sub	t6,s4,t6
    3d8c:	41f35333          	sra	t1,t1,t6
    3d90:	00137313          	andi	t1,t1,1
    3d94:	e4030ae3          	beqz	t1,3be8 <game_assets_init+0x3bc>
    3d98:	0cf00313          	li	t1,207
    3d9c:	0fb00f93          	li	t6,251
    3da0:	e51ff06f          	j	3bf0 <game_assets_init+0x3c4>
    3da4:	03900313          	li	t1,57
    3da8:	0c900f93          	li	t6,201
    3dac:	e45ff06f          	j	3bf0 <game_assets_init+0x3c4>
    3db0:	01f00313          	li	t1,31
    3db4:	00678023          	sb	t1,0(a5)
    3db8:	ff800313          	li	t1,-8
    3dbc:	d11ff06f          	j	3acc <game_assets_init+0x2a0>
    3dc0:	01f00313          	li	t1,31
    3dc4:	00678023          	sb	t1,0(a5)
    3dc8:	07800313          	li	t1,120
    3dcc:	df1ff06f          	j	3bbc <game_assets_init+0x390>
    3dd0:	00078023          	sb	zero,0(a5)
    3dd4:	f75ff06f          	j	3d48 <game_assets_init+0x51c>
    3dd8:	41ff5413          	srai	s0,t5,0x1f
    3ddc:	41f65a13          	srai	s4,a2,0x1f
    3de0:	01e44333          	xor	t1,s0,t5
    3de4:	00ca4fb3          	xor	t6,s4,a2
    3de8:	414f8f33          	sub	t5,t6,s4
    3dec:	40830333          	sub	t1,t1,s0
    3df0:	006f0333          	add	t1,t5,t1
    3df4:	fa6bcee3          	blt	s7,t1,3db0 <game_assets_init+0x584>
    3df8:	07f00313          	li	t1,127
    3dfc:	00678023          	sb	t1,0(a5)
    3e00:	00600313          	li	t1,6
    3e04:	cc9ff06f          	j	3acc <game_assets_init+0x2a0>
    3e08:	01c12303          	lw	t1,28(sp)
    3e0c:	00278793          	addi	a5,a5,2
    3e10:	00170713          	addi	a4,a4,1
    3e14:	ffc35303          	lhu	t1,-4(t1)
    3e18:	016686b3          	add	a3,a3,s6
    3e1c:	00835f13          	srli	t5,t1,0x8
    3e20:	fe678f23          	sb	t1,-2(a5)
    3e24:	ffe78fa3          	sb	t5,-1(a5)
    3e28:	cb076ce3          	bltu	a4,a6,3ae0 <game_assets_init+0x2b4>
    3e2c:	00128293          	addi	t0,t0,1
    3e30:	01b383b3          	add	t2,t2,s11
    3e34:	016888b3          	add	a7,a7,s6
    3e38:	016989b3          	add	s3,s3,s6
    3e3c:	c122e0e3          	bltu	t0,s2,3a3c <game_assets_init+0x210>
    3e40:	cf5ff06f          	j	3b34 <game_assets_init+0x308>
    3e44:	00600693          	li	a3,6
    3e48:	02db9663          	bne	s7,a3,3e74 <game_assets_init+0x648>
    3e4c:	00800693          	li	a3,8
    3e50:	ffd00e13          	li	t3,-3
    3e54:	01800f93          	li	t6,24
    3e58:	00068a13          	mv	s4,a3
    3e5c:	ac9ff06f          	j	3924 <game_assets_init+0xf8>
    3e60:	02000693          	li	a3,32
    3e64:	00a00e13          	li	t3,10
    3e68:	02000f93          	li	t6,32
    3e6c:	00068a13          	mv	s4,a3
    3e70:	ab5ff06f          	j	3924 <game_assets_init+0xf8>
    3e74:	10ccf863          	bgeu	s9,a2,3f84 <game_assets_init+0x758>
    3e78:	01500693          	li	a3,21
    3e7c:	00060e13          	mv	t3,a2
    3e80:	00db9a63          	bne	s7,a3,3e94 <game_assets_init+0x668>
    3e84:	00400693          	li	a3,4
    3e88:	2d000f93          	li	t6,720
    3e8c:	00068a13          	mv	s4,a3
    3e90:	a95ff06f          	j	3924 <game_assets_init+0xf8>
    3e94:	01000f93          	li	t6,16
    3e98:	1176f463          	bgeu	a3,s7,3fa0 <game_assets_init+0x774>
    3e9c:	04000693          	li	a3,64
    3ea0:	00068a13          	mv	s4,a3
    3ea4:	a81ff06f          	j	3924 <game_assets_init+0xf8>
    3ea8:	02000693          	li	a3,32
    3eac:	00b00e13          	li	t3,11
    3eb0:	02000f93          	li	t6,32
    3eb4:	00068a13          	mv	s4,a3
    3eb8:	a6dff06f          	j	3924 <game_assets_init+0xf8>
    3ebc:	ffc00513          	li	a0,-4
    3ec0:	07c12403          	lw	s0,124(sp)
    3ec4:	07812483          	lw	s1,120(sp)
    3ec8:	07412903          	lw	s2,116(sp)
    3ecc:	07012983          	lw	s3,112(sp)
    3ed0:	06c12a03          	lw	s4,108(sp)
    3ed4:	06812a83          	lw	s5,104(sp)
    3ed8:	06412b03          	lw	s6,100(sp)
    3edc:	06012b83          	lw	s7,96(sp)
    3ee0:	05c12c03          	lw	s8,92(sp)
    3ee4:	05812c83          	lw	s9,88(sp)
    3ee8:	05412d03          	lw	s10,84(sp)
    3eec:	05012d83          	lw	s11,80(sp)
    3ef0:	08010113          	addi	sp,sp,128
    3ef4:	00008067          	ret
    3ef8:	0019d313          	srli	t1,s3,0x1
    3efc:	01800513          	li	a0,24
    3f00:	00130313          	addi	t1,t1,1
    3f04:	00200f93          	li	t6,2
    3f08:	fff00f13          	li	t5,-1
    3f0c:	01f00a13          	li	s4,31
    3f10:	ff800413          	li	s0,-8
    3f14:	00058693          	mv	a3,a1
    3f18:	0205ce63          	bltz	a1,3f54 <game_assets_init+0x728>
    3f1c:	05356063          	bltu	a0,s3,3f5c <game_assets_init+0x730>
    3f20:	02d36e63          	bltu	t1,a3,3f5c <game_assets_init+0x730>
    3f24:	04dfd263          	bge	t6,a3,3f68 <game_assets_init+0x73c>
    3f28:	07f00693          	li	a3,127
    3f2c:	00d78023          	sb	a3,0(a5)
    3f30:	00600693          	li	a3,6
    3f34:	00d780a3          	sb	a3,1(a5)
    3f38:	00170713          	addi	a4,a4,1
    3f3c:	00278793          	addi	a5,a5,2
    3f40:	016585b3          	add	a1,a1,s6
    3f44:	41660633          	sub	a2,a2,s6
    3f48:	bd077ce3          	bgeu	a4,a6,3b20 <game_assets_init+0x2f4>
    3f4c:	00058693          	mv	a3,a1
    3f50:	fc05d6e3          	bgez	a1,3f1c <game_assets_init+0x6f0>
    3f54:	00060693          	mv	a3,a2
    3f58:	fd3574e3          	bgeu	a0,s3,3f20 <game_assets_init+0x6f4>
    3f5c:	01478023          	sb	s4,0(a5)
    3f60:	008780a3          	sb	s0,1(a5)
    3f64:	fd5ff06f          	j	3f38 <game_assets_init+0x70c>
    3f68:	01e78023          	sb	t5,0(a5)
    3f6c:	01e780a3          	sb	t5,1(a5)
    3f70:	fc9ff06f          	j	3f38 <game_assets_init+0x70c>
    3f74:	00068513          	mv	a0,a3
    3f78:	f49ff06f          	j	3ec0 <game_assets_init+0x694>
    3f7c:	ffe00513          	li	a0,-2
    3f80:	f41ff06f          	j	3ec0 <game_assets_init+0x694>
    3f84:	00c00693          	li	a3,12
    3f88:	00060e13          	mv	t3,a2
    3f8c:	01400f93          	li	t6,20
    3f90:	00068a13          	mv	s4,a3
    3f94:	991ff06f          	j	3924 <game_assets_init+0xf8>
    3f98:	ffe00513          	li	a0,-2
    3f9c:	00008067          	ret
    3fa0:	01000693          	li	a3,16
    3fa4:	00068a13          	mv	s4,a3
    3fa8:	97dff06f          	j	3924 <game_assets_init+0xf8>

00003fac <game_export>:
    3fac:	5e050a63          	beqz	a0,45a0 <game_export+0x5f4>
    3fb0:	5e058863          	beqz	a1,45a0 <game_export+0x5f4>
    3fb4:	5e060663          	beqz	a2,45a0 <game_export+0x5f4>
    3fb8:	fc010113          	addi	sp,sp,-64
    3fbc:	02812e23          	sw	s0,60(sp)
    3fc0:	02912c23          	sw	s1,56(sp)
    3fc4:	03212a23          	sw	s2,52(sp)
    3fc8:	03312823          	sw	s3,48(sp)
    3fcc:	03412623          	sw	s4,44(sp)
    3fd0:	03512423          	sw	s5,40(sp)
    3fd4:	03612223          	sw	s6,36(sp)
    3fd8:	03712023          	sw	s7,32(sp)
    3fdc:	01812e23          	sw	s8,28(sp)
    3fe0:	01912c23          	sw	s9,24(sp)
    3fe4:	01a12a23          	sw	s10,20(sp)
    3fe8:	00100793          	li	a5,1
    3fec:	52f70c63          	beq	a4,a5,4524 <game_export+0x578>
    3ff0:	00400793          	li	a5,4
    3ff4:	5af71a63          	bne	a4,a5,45a8 <game_export+0x5fc>
    3ff8:	000127b7          	lui	a5,0x12
    3ffc:	00f507b3          	add	a5,a0,a5
    4000:	0347d783          	lhu	a5,52(a5) # 12034 <__global_pointer$+0xa164>
    4004:	02078793          	addi	a5,a5,32
    4008:	5af6e463          	bltu	a3,a5,45b0 <game_export+0x604>
    400c:	00500cb7          	lui	s9,0x500
    4010:	0fac8c93          	addi	s9,s9,250 # 5000fa <__freertos_irq_stack_top+0x4e55da>
    4014:	0f000a13          	li	s4,240
    4018:	0f000993          	li	s3,240
    401c:	00200e13          	li	t3,2
    4020:	000127b7          	lui	a5,0x12
    4024:	00f507b3          	add	a5,a0,a5
    4028:	03c7d783          	lhu	a5,60(a5) # 1203c <__global_pointer$+0xa16c>
    402c:	14079663          	bnez	a5,4178 <game_export+0x1cc>
    4030:	000126b7          	lui	a3,0x12
    4034:	00d506b3          	add	a3,a0,a3
    4038:	0346d683          	lhu	a3,52(a3) # 12034 <__global_pointer$+0xa164>
    403c:	00060793          	mv	a5,a2
    4040:	00100313          	li	t1,1
    4044:	00000293          	li	t0,0
    4048:	18068263          	beqz	a3,41cc <game_export+0x220>
    404c:	00100793          	li	a5,1
    4050:	00a00f93          	li	t6,10
    4054:	00f71463          	bne	a4,a5,405c <game_export+0xb0>
    4058:	00800f93          	li	t6,8
    405c:	00010937          	lui	s2,0x10
    4060:	2d000493          	li	s1,720
    4064:	000123b7          	lui	t2,0x12
    4068:	01250eb3          	add	t4,a0,s2
    406c:	41c4d4b3          	sra	s1,s1,t3
    4070:	00000313          	li	t1,0
    4074:	00100413          	li	s0,1
    4078:	fff90913          	addi	s2,s2,-1 # ffff <__global_pointer$+0x812f>
    407c:	00ff0ab7          	lui	s5,0xff0
    4080:	007503b3          	add	t2,a0,t2
    4084:	0940006f          	j	4118 <game_export+0x16c>
    4088:	01758bb3          	add	s7,a1,s7
    408c:	008bdb03          	lhu	s6,8(s7)
    4090:	0046a683          	lw	a3,4(a3)
    4094:	41f7d7b3          	sra	a5,a5,t6
    4098:	001b5c13          	srli	s8,s6,0x1
    409c:	418787b3          	sub	a5,a5,s8
    40a0:	0c06c463          	bltz	a3,4168 <game_export+0x1bc>
    40a4:	41f6d6b3          	sra	a3,a3,t6
    40a8:	00fb0b33          	add	s6,s6,a5
    40ac:	05605e63          	blez	s6,4108 <game_export+0x15c>
    40b0:	00abdb03          	lhu	s6,10(s7)
    40b4:	001b5b93          	srli	s7,s6,0x1
    40b8:	417686b3          	sub	a3,a3,s7
    40bc:	00db0b33          	add	s6,s6,a3
    40c0:	05605463          	blez	s6,4108 <game_export+0x15c>
    40c4:	0537d263          	bge	a5,s3,4108 <game_export+0x15c>
    40c8:	0496d063          	bge	a3,s1,4108 <game_export+0x15c>
    40cc:	01050833          	add	a6,a0,a6
    40d0:	01082b03          	lw	s6,16(a6)
    40d4:	0127f7b3          	and	a5,a5,s2
    40d8:	00429813          	slli	a6,t0,0x4
    40dc:	00bb1b13          	slli	s6,s6,0xb
    40e0:	01069693          	slli	a3,a3,0x10
    40e4:	01060833          	add	a6,a2,a6
    40e8:	01eb6f33          	or	t5,s6,t5
    40ec:	00d7e7b3          	or	a5,a5,a3
    40f0:	0158e8b3          	or	a7,a7,s5
    40f4:	00582423          	sw	t0,8(a6)
    40f8:	00f82023          	sw	a5,0(a6)
    40fc:	01182223          	sw	a7,4(a6)
    4100:	01e82623          	sw	t5,12(a6)
    4104:	00128293          	addi	t0,t0,1
    4108:	0343d783          	lhu	a5,52(t2) # 12034 <__global_pointer$+0xa164>
    410c:	00130313          	addi	t1,t1,1
    4110:	002e8e93          	addi	t4,t4,2
    4114:	3af37e63          	bgeu	t1,a5,44d0 <game_export+0x524>
    4118:	000edf03          	lhu	t5,0(t4)
    411c:	005f1813          	slli	a6,t5,0x5
    4120:	010507b3          	add	a5,a0,a6
    4124:	01a7c683          	lbu	a3,26(a5)
    4128:	38868e63          	beq	a3,s0,44c4 <game_export+0x518>
    412c:	01b7c883          	lbu	a7,27(a5)
    4130:	00288893          	addi	a7,a7,2
    4134:	00589b93          	slli	s7,a7,0x5
    4138:	010506b3          	add	a3,a0,a6
    413c:	0006a783          	lw	a5,0(a3)
    4140:	f407d4e3          	bgez	a5,4088 <game_export+0xdc>
    4144:	01758bb3          	add	s7,a1,s7
    4148:	008bdb03          	lhu	s6,8(s7)
    414c:	fff7c793          	not	a5,a5
    4150:	0046a683          	lw	a3,4(a3)
    4154:	01f7d7b3          	srl	a5,a5,t6
    4158:	fff7c793          	not	a5,a5
    415c:	001b5c13          	srli	s8,s6,0x1
    4160:	418787b3          	sub	a5,a5,s8
    4164:	f406d0e3          	bgez	a3,40a4 <game_export+0xf8>
    4168:	fff6c693          	not	a3,a3
    416c:	01f6d6b3          	srl	a3,a3,t6
    4170:	fff6c693          	not	a3,a3
    4174:	f35ff06f          	j	40a8 <game_export+0xfc>
    4178:	04000793          	li	a5,64
    417c:	41c7d7b3          	sra	a5,a5,t3
    4180:	1c000693          	li	a3,448
    4184:	41c6d6b3          	sra	a3,a3,t3
    4188:	01079793          	slli	a5,a5,0x10
    418c:	00d7e7b3          	or	a5,a5,a3
    4190:	00f62023          	sw	a5,0(a2)
    4194:	00ff07b7          	lui	a5,0xff0
    4198:	00178793          	addi	a5,a5,1 # ff0001 <__freertos_irq_stack_top+0xfd54e1>
    419c:	00f62223          	sw	a5,4(a2)
    41a0:	ff0007b7          	lui	a5,0xff000
    41a4:	00178793          	addi	a5,a5,1 # ff000001 <__freertos_irq_stack_top+0xfefe54e1>
    41a8:	000126b7          	lui	a3,0x12
    41ac:	00f62623          	sw	a5,12(a2)
    41b0:	00062423          	sw	zero,8(a2)
    41b4:	00d506b3          	add	a3,a0,a3
    41b8:	0346d683          	lhu	a3,52(a3) # 12034 <__global_pointer$+0xa164>
    41bc:	01060793          	addi	a5,a2,16
    41c0:	00200313          	li	t1,2
    41c4:	00100293          	li	t0,1
    41c8:	e80692e3          	bnez	a3,404c <game_export+0xa0>
    41cc:	000126b7          	lui	a3,0x12
    41d0:	00d506b3          	add	a3,a0,a3
    41d4:	0436c583          	lbu	a1,67(a3) # 12043 <__global_pointer$+0xa173>
    41d8:	08059a63          	bnez	a1,426c <game_export+0x2c0>
    41dc:	0466c583          	lbu	a1,70(a3)
    41e0:	00059663          	bnez	a1,41ec <game_export+0x240>
    41e4:	0386d583          	lhu	a1,56(a3)
    41e8:	3a059463          	bnez	a1,4590 <game_export+0x5e4>
    41ec:	000126b7          	lui	a3,0x12
    41f0:	00d506b3          	add	a3,a0,a3
    41f4:	00100593          	li	a1,1
    41f8:	02c6a683          	lw	a3,44(a3) # 1202c <__global_pointer$+0xa15c>
    41fc:	00a00813          	li	a6,10
    4200:	34b70863          	beq	a4,a1,4550 <game_export+0x5a4>
    4204:	3406ca63          	bltz	a3,4558 <game_export+0x5ac>
    4208:	00012737          	lui	a4,0x12
    420c:	00e50733          	add	a4,a0,a4
    4210:	03072703          	lw	a4,48(a4) # 12030 <__global_pointer$+0xa160>
    4214:	01000593          	li	a1,16
    4218:	4106d6b3          	sra	a3,a3,a6
    421c:	41c5d5b3          	sra	a1,a1,t3
    4220:	40b686b3          	sub	a3,a3,a1
    4224:	34074e63          	bltz	a4,4580 <game_export+0x5d4>
    4228:	41075733          	sra	a4,a4,a6
    422c:	40b70733          	sub	a4,a4,a1
    4230:	01069693          	slli	a3,a3,0x10
    4234:	01071713          	slli	a4,a4,0x10
    4238:	0106d693          	srli	a3,a3,0x10
    423c:	00d76733          	or	a4,a4,a3
    4240:	00e7a023          	sw	a4,0(a5)
    4244:	00ff0737          	lui	a4,0xff0
    4248:	00e7a223          	sw	a4,4(a5)
    424c:	ff000737          	lui	a4,0xff000
    4250:	00431593          	slli	a1,t1,0x4
    4254:	00270713          	addi	a4,a4,2 # ff000002 <__freertos_irq_stack_top+0xfefe54e2>
    4258:	0057a423          	sw	t0,8(a5)
    425c:	00e7a623          	sw	a4,12(a5)
    4260:	00030293          	mv	t0,t1
    4264:	00b607b3          	add	a5,a2,a1
    4268:	00130313          	addi	t1,t1,1
    426c:	00ff0fb7          	lui	t6,0xff0
    4270:	ff000f37          	lui	t5,0xff000
    4274:	015f8693          	addi	a3,t6,21 # ff0015 <__freertos_irq_stack_top+0xfd54f5>
    4278:	003f0713          	addi	a4,t5,3 # ff000003 <__freertos_irq_stack_top+0xfefe54e3>
    427c:	00012eb7          	lui	t4,0x12
    4280:	0147a023          	sw	s4,0(a5)
    4284:	00d7a223          	sw	a3,4(a5)
    4288:	0057a423          	sw	t0,8(a5)
    428c:	00e7a623          	sw	a4,12(a5)
    4290:	01d50eb3          	add	t4,a0,t4
    4294:	040ec783          	lbu	a5,64(t4) # 12040 <__global_pointer$+0xa170>
    4298:	04078e63          	beqz	a5,42f4 <game_export+0x348>
    429c:	02800893          	li	a7,40
    42a0:	41c8d8b3          	sra	a7,a7,t3
    42a4:	00431793          	slli	a5,t1,0x4
    42a8:	01089893          	slli	a7,a7,0x10
    42ac:	00f607b3          	add	a5,a2,a5
    42b0:	3e800593          	li	a1,1000
    42b4:	00000713          	li	a4,0
    42b8:	007f8f93          	addi	t6,t6,7
    42bc:	010f0f13          	addi	t5,t5,16
    42c0:	01c5d6b3          	srl	a3,a1,t3
    42c4:	01e70833          	add	a6,a4,t5
    42c8:	0116e6b3          	or	a3,a3,a7
    42cc:	0067a423          	sw	t1,8(a5)
    42d0:	00d7a023          	sw	a3,0(a5)
    42d4:	01f7a223          	sw	t6,4(a5)
    42d8:	0107a623          	sw	a6,12(a5)
    42dc:	040ec683          	lbu	a3,64(t4)
    42e0:	00170713          	addi	a4,a4,1
    42e4:	00130313          	addi	t1,t1,1
    42e8:	01858593          	addi	a1,a1,24
    42ec:	01078793          	addi	a5,a5,16
    42f0:	fcd768e3          	bltu	a4,a3,42c0 <game_export+0x314>
    42f4:	00012eb7          	lui	t4,0x12
    42f8:	01d50eb3          	add	t4,a0,t4
    42fc:	041ec783          	lbu	a5,65(t4) # 12041 <__global_pointer$+0xa171>
    4300:	06078263          	beqz	a5,4364 <game_export+0x3b8>
    4304:	05000893          	li	a7,80
    4308:	41c8d8b3          	sra	a7,a7,t3
    430c:	00431793          	slli	a5,t1,0x4
    4310:	00ff0fb7          	lui	t6,0xff0
    4314:	ff000f37          	lui	t5,0xff000
    4318:	01089893          	slli	a7,a7,0x10
    431c:	00f607b3          	add	a5,a2,a5
    4320:	3e800593          	li	a1,1000
    4324:	00000713          	li	a4,0
    4328:	008f8f93          	addi	t6,t6,8 # ff0008 <__freertos_irq_stack_top+0xfd54e8>
    432c:	020f0f13          	addi	t5,t5,32 # ff000020 <__freertos_irq_stack_top+0xfefe5500>
    4330:	01c5d6b3          	srl	a3,a1,t3
    4334:	01e70833          	add	a6,a4,t5
    4338:	0116e6b3          	or	a3,a3,a7
    433c:	0067a423          	sw	t1,8(a5)
    4340:	00d7a023          	sw	a3,0(a5)
    4344:	01f7a223          	sw	t6,4(a5)
    4348:	0107a623          	sw	a6,12(a5)
    434c:	041ec683          	lbu	a3,65(t4)
    4350:	00170713          	addi	a4,a4,1
    4354:	00130313          	addi	t1,t1,1
    4358:	01858593          	addi	a1,a1,24
    435c:	01078793          	addi	a5,a5,16
    4360:	fcd768e3          	bltu	a4,a3,4330 <game_export+0x384>
    4364:	000127b7          	lui	a5,0x12
    4368:	00f507b3          	add	a5,a0,a5
    436c:	0187a703          	lw	a4,24(a5) # 12018 <__global_pointer$+0xa148>
    4370:	0147a683          	lw	a3,20(a5)
    4374:	03c7d783          	lhu	a5,60(a5)
    4378:	ff000f37          	lui	t5,0xff000
    437c:	00431a93          	slli	s5,t1,0x4
    4380:	000f4b37          	lui	s6,0xf4
    4384:	00010fb7          	lui	t6,0x10
    4388:	030f0f13          	addi	t5,t5,48 # ff000030 <__freertos_irq_stack_top+0xfefe5510>
    438c:	00d12223          	sw	a3,4(sp)
    4390:	00e12423          	sw	a4,8(sp)
    4394:	00f12623          	sw	a5,12(sp)
    4398:	00410a13          	addi	s4,sp,4
    439c:	015609b3          	add	s3,a2,s5
    43a0:	08800493          	li	s1,136
    43a4:	00000913          	li	s2,0
    43a8:	240b0b13          	addi	s6,s6,576 # f4240 <__freertos_irq_stack_top+0xd9720>
    43ac:	00018c37          	lui	s8,0x18
    43b0:	ffff8f93          	addi	t6,t6,-1 # ffff <__global_pointer$+0x812f>
    43b4:	00ff02b7          	lui	t0,0xff0
    43b8:	406f0f33          	sub	t5,t5,t1
    43bc:	00a00413          	li	s0,10
    43c0:	44800393          	li	t2,1096
    43c4:	10000b93          	li	s7,256
    43c8:	000a2883          	lw	a7,0(s4)
    43cc:	01c4deb3          	srl	t4,s1,t3
    43d0:	01230833          	add	a6,t1,s2
    43d4:	0368f8b3          	remu	a7,a7,s6
    43d8:	010e9e93          	slli	t4,t4,0x10
    43dc:	00098713          	mv	a4,s3
    43e0:	3e800593          	li	a1,1000
    43e4:	6a0c0693          	addi	a3,s8,1696 # 186a0 <__global_pointer$+0x107d0>
    43e8:	01c5d7b3          	srl	a5,a1,t3
    43ec:	01d7e7b3          	or	a5,a5,t4
    43f0:	00f72023          	sw	a5,0(a4)
    43f4:	010f0d33          	add	s10,t5,a6
    43f8:	01072423          	sw	a6,8(a4)
    43fc:	01a72623          	sw	s10,12(a4)
    4400:	01070713          	addi	a4,a4,16
    4404:	01058593          	addi	a1,a1,16
    4408:	00180813          	addi	a6,a6,1
    440c:	02d8d7b3          	divu	a5,a7,a3
    4410:	00978793          	addi	a5,a5,9
    4414:	01f7f7b3          	and	a5,a5,t6
    4418:	0057e7b3          	or	a5,a5,t0
    441c:	fef72a23          	sw	a5,-12(a4)
    4420:	02d8f8b3          	remu	a7,a7,a3
    4424:	0286d6b3          	divu	a3,a3,s0
    4428:	fc7590e3          	bne	a1,t2,43e8 <game_export+0x43c>
    442c:	02848493          	addi	s1,s1,40
    4430:	00690913          	addi	s2,s2,6
    4434:	004a0a13          	addi	s4,s4,4
    4438:	06098993          	addi	s3,s3,96
    443c:	f97496e3          	bne	s1,s7,43c8 <game_export+0x41c>
    4440:	000127b7          	lui	a5,0x12
    4444:	00f50533          	add	a0,a0,a5
    4448:	04254703          	lbu	a4,66(a0)
    444c:	01230793          	addi	a5,t1,18
    4450:	08071863          	bnez	a4,44e0 <game_export+0x534>
    4454:	04354683          	lbu	a3,67(a0)
    4458:	00100713          	li	a4,1
    445c:	01428293          	addi	t0,t0,20 # ff0014 <__freertos_irq_stack_top+0xfd54f4>
    4460:	08e68263          	beq	a3,a4,44e4 <game_export+0x538>
    4464:	00479713          	slli	a4,a5,0x4
    4468:	00e60633          	add	a2,a2,a4
    446c:	00ff0737          	lui	a4,0xff0
    4470:	01670713          	addi	a4,a4,22 # ff0016 <__freertos_irq_stack_top+0xfd54f6>
    4474:	00e62223          	sw	a4,4(a2)
    4478:	ff000737          	lui	a4,0xff000
    447c:	06170713          	addi	a4,a4,97 # ff000061 <__freertos_irq_stack_top+0xfefe5541>
    4480:	01962023          	sw	s9,0(a2)
    4484:	00f62423          	sw	a5,8(a2)
    4488:	00e62623          	sw	a4,12(a2)
    448c:	00178513          	addi	a0,a5,1 # 12001 <__global_pointer$+0xa131>
    4490:	03c12403          	lw	s0,60(sp)
    4494:	03812483          	lw	s1,56(sp)
    4498:	03412903          	lw	s2,52(sp)
    449c:	03012983          	lw	s3,48(sp)
    44a0:	02c12a03          	lw	s4,44(sp)
    44a4:	02812a83          	lw	s5,40(sp)
    44a8:	02412b03          	lw	s6,36(sp)
    44ac:	02012b83          	lw	s7,32(sp)
    44b0:	01c12c03          	lw	s8,28(sp)
    44b4:	01812c83          	lw	s9,24(sp)
    44b8:	01412d03          	lw	s10,20(sp)
    44bc:	04010113          	addi	sp,sp,64
    44c0:	00008067          	ret
    44c4:	0c000b93          	li	s7,192
    44c8:	00600893          	li	a7,6
    44cc:	c6dff06f          	j	4138 <game_export+0x18c>
    44d0:	00429793          	slli	a5,t0,0x4
    44d4:	00f607b3          	add	a5,a2,a5
    44d8:	00128313          	addi	t1,t0,1
    44dc:	cf1ff06f          	j	41cc <game_export+0x220>
    44e0:	01328293          	addi	t0,t0,19
    44e4:	02800713          	li	a4,40
    44e8:	120a8a93          	addi	s5,s5,288 # ff0120 <__freertos_irq_stack_top+0xfd5600>
    44ec:	01560ab3          	add	s5,a2,s5
    44f0:	41c75733          	sra	a4,a4,t3
    44f4:	44c00693          	li	a3,1100
    44f8:	01071713          	slli	a4,a4,0x10
    44fc:	41c6d6b3          	sra	a3,a3,t3
    4500:	00faa423          	sw	a5,8(s5)
    4504:	ff0007b7          	lui	a5,0xff000
    4508:	06078793          	addi	a5,a5,96 # ff000060 <__freertos_irq_stack_top+0xfefe5540>
    450c:	00d76733          	or	a4,a4,a3
    4510:	00faa623          	sw	a5,12(s5)
    4514:	00eaa023          	sw	a4,0(s5)
    4518:	005aa223          	sw	t0,4(s5)
    451c:	01330793          	addi	a5,t1,19
    4520:	f45ff06f          	j	4464 <game_export+0x4b8>
    4524:	000127b7          	lui	a5,0x12
    4528:	00f507b3          	add	a5,a0,a5
    452c:	0347d783          	lhu	a5,52(a5) # 12034 <__global_pointer$+0xa164>
    4530:	02078793          	addi	a5,a5,32
    4534:	06f6ee63          	bltu	a3,a5,45b0 <game_export+0x604>
    4538:	01400cb7          	lui	s9,0x1400
    453c:	3e8c8c93          	addi	s9,s9,1000 # 14003e8 <__freertos_irq_stack_top+0x13e58c8>
    4540:	3c000a13          	li	s4,960
    4544:	3c000993          	li	s3,960
    4548:	00000e13          	li	t3,0
    454c:	ad5ff06f          	j	4020 <game_export+0x74>
    4550:	00800813          	li	a6,8
    4554:	ca06dae3          	bgez	a3,4208 <game_export+0x25c>
    4558:	00012737          	lui	a4,0x12
    455c:	00e50733          	add	a4,a0,a4
    4560:	fff6c693          	not	a3,a3
    4564:	03072703          	lw	a4,48(a4) # 12030 <__global_pointer$+0xa160>
    4568:	0106d6b3          	srl	a3,a3,a6
    456c:	01000593          	li	a1,16
    4570:	fff6c693          	not	a3,a3
    4574:	41c5d5b3          	sra	a1,a1,t3
    4578:	40b686b3          	sub	a3,a3,a1
    457c:	ca0756e3          	bgez	a4,4228 <game_export+0x27c>
    4580:	fff74713          	not	a4,a4
    4584:	01075733          	srl	a4,a4,a6
    4588:	fff74713          	not	a4,a4
    458c:	ca1ff06f          	j	422c <game_export+0x280>
    4590:	00c6a683          	lw	a3,12(a3)
    4594:	0046f693          	andi	a3,a3,4
    4598:	cc069ae3          	bnez	a3,426c <game_export+0x2c0>
    459c:	c51ff06f          	j	41ec <game_export+0x240>
    45a0:	ffe00513          	li	a0,-2
    45a4:	00008067          	ret
    45a8:	ffe00513          	li	a0,-2
    45ac:	ee5ff06f          	j	4490 <game_export+0x4e4>
    45b0:	ffc00513          	li	a0,-4
    45b4:	eddff06f          	j	4490 <game_export+0x4e4>

000045b8 <game_visual_init>:
    45b8:	00b52023          	sw	a1,0(a0)
    45bc:	00c52223          	sw	a2,4(a0)
    45c0:	00052423          	sw	zero,8(a0)
    45c4:	00008067          	ret

000045c8 <game_visual_capture>:
    45c8:	00012737          	lui	a4,0x12
    45cc:	00052783          	lw	a5,0(a0)
    45d0:	00452603          	lw	a2,4(a0)
    45d4:	00e58733          	add	a4,a1,a4
    45d8:	00872683          	lw	a3,8(a4) # 12008 <__global_pointer$+0xa138>
    45dc:	00c72703          	lw	a4,12(a4)
    45e0:	00c52023          	sw	a2,0(a0)
    45e4:	00f52223          	sw	a5,4(a0)
    45e8:	00d7a023          	sw	a3,0(a5)
    45ec:	00e7a223          	sw	a4,4(a5)
    45f0:	00000613          	li	a2,0
    45f4:	00878793          	addi	a5,a5,8
    45f8:	01a5c683          	lbu	a3,26(a1)
    45fc:	0105a703          	lw	a4,16(a1)
    4600:	01e5c803          	lbu	a6,30(a1)
    4604:	0045ae83          	lw	t4,4(a1)
    4608:	0085ae03          	lw	t3,8(a1)
    460c:	00c5a303          	lw	t1,12(a1)
    4610:	0005af03          	lw	t5,0(a1)
    4614:	01c5c883          	lbu	a7,28(a1)
    4618:	00869f93          	slli	t6,a3,0x8
    461c:	00b71713          	slli	a4,a4,0xb
    4620:	00c76733          	or	a4,a4,a2
    4624:	01f86833          	or	a6,a6,t6
    4628:	00160613          	addi	a2,a2,1
    462c:	00e7a823          	sw	a4,16(a5)
    4630:	01079a23          	sh	a6,20(a5)
    4634:	01e7a023          	sw	t5,0(a5)
    4638:	01d7a223          	sw	t4,4(a5)
    463c:	01c7a423          	sw	t3,8(a5)
    4640:	0067a623          	sw	t1,12(a5)
    4644:	80060813          	addi	a6,a2,-2048
    4648:	fff68693          	addi	a3,a3,-1
    464c:	00000713          	li	a4,0
    4650:	00089463          	bnez	a7,4658 <game_visual_capture+0x90>
    4654:	0016b713          	seqz	a4,a3
    4658:	00e78b23          	sb	a4,22(a5)
    465c:	02058593          	addi	a1,a1,32
    4660:	01878793          	addi	a5,a5,24
    4664:	f8081ae3          	bnez	a6,45f8 <game_visual_capture+0x30>
    4668:	00852783          	lw	a5,8(a0)
    466c:	00100713          	li	a4,1
    4670:	00f77463          	bgeu	a4,a5,4678 <game_visual_capture+0xb0>
    4674:	00008067          	ret
    4678:	00178793          	addi	a5,a5,1
    467c:	00f52423          	sw	a5,8(a0)
    4680:	00008067          	ret

00004684 <game_visual_apply>:
    4684:	f9010113          	addi	sp,sp,-112
    4688:	05412c23          	sw	s4,88(sp)
    468c:	06112623          	sw	ra,108(sp)
    4690:	06812423          	sw	s0,104(sp)
    4694:	06912223          	sw	s1,100(sp)
    4698:	07212023          	sw	s2,96(sp)
    469c:	05312e23          	sw	s3,92(sp)
    46a0:	05512a23          	sw	s5,84(sp)
    46a4:	05612823          	sw	s6,80(sp)
    46a8:	05712623          	sw	s7,76(sp)
    46ac:	05812423          	sw	s8,72(sp)
    46b0:	05912223          	sw	s9,68(sp)
    46b4:	05a12023          	sw	s10,64(sp)
    46b8:	03b12e23          	sw	s11,60(sp)
    46bc:	07012a03          	lw	s4,112(sp)
    46c0:	3c050863          	beqz	a0,4a90 <game_visual_apply+0x40c>
    46c4:	3c058663          	beqz	a1,4a90 <game_visual_apply+0x40c>
    46c8:	00060993          	mv	s3,a2
    46cc:	3c060263          	beqz	a2,4a90 <game_visual_apply+0x40c>
    46d0:	00068413          	mv	s0,a3
    46d4:	3a068e63          	beqz	a3,4a90 <game_visual_apply+0x40c>
    46d8:	3a0a0c63          	beqz	s4,4a90 <game_visual_apply+0x40c>
    46dc:	00100693          	li	a3,1
    46e0:	00d88663          	beq	a7,a3,46ec <game_visual_apply+0x68>
    46e4:	00400693          	li	a3,4
    46e8:	3ad89463          	bne	a7,a3,4a90 <game_visual_apply+0x40c>
    46ec:	00010637          	lui	a2,0x10
    46f0:	3b066063          	bltu	a2,a6,4a90 <game_visual_apply+0x40c>
    46f4:	00200693          	li	a3,2
    46f8:	38f6ec63          	bltu	a3,a5,4a90 <game_visual_apply+0x40c>
    46fc:	000a2023          	sw	zero,0(s4)
    4700:	000a2223          	sw	zero,4(s4)
    4704:	34078263          	beqz	a5,4a48 <game_visual_apply+0x3c4>
    4708:	00852303          	lw	t1,8(a0)
    470c:	00100693          	li	a3,1
    4710:	3666fc63          	bgeu	a3,t1,4a88 <game_visual_apply+0x404>
    4714:	00452a83          	lw	s5,4(a0)
    4718:	00052c83          	lw	s9,0(a0)
    471c:	000126b7          	lui	a3,0x12
    4720:	00d585b3          	add	a1,a1,a3
    4724:	004cad03          	lw	s10,4(s9)
    4728:	004aa683          	lw	a3,4(s5)
    472c:	0405a503          	lw	a0,64(a1)
    4730:	41a68d33          	sub	s10,a3,s10
    4734:	34c57a63          	bgeu	a0,a2,4a88 <game_visual_apply+0x404>
    4738:	000aa503          	lw	a0,0(s5)
    473c:	0085a603          	lw	a2,8(a1)
    4740:	34c51463          	bne	a0,a2,4a88 <game_visual_apply+0x404>
    4744:	00c5a603          	lw	a2,12(a1)
    4748:	34c69063          	bne	a3,a2,4a88 <game_visual_apply+0x404>
    474c:	320d0e63          	beqz	s10,4a88 <game_visual_apply+0x404>
    4750:	fff78613          	addi	a2,a5,-1
    4754:	00163613          	seqz	a2,a2
    4758:	00160613          	addi	a2,a2,1 # 10001 <__global_pointer$+0x8131>
    475c:	33a66663          	bltu	a2,s10,4a88 <game_visual_apply+0x404>
    4760:	000ca603          	lw	a2,0(s9)
    4764:	00cd0633          	add	a2,s10,a2
    4768:	32c51063          	bne	a0,a2,4a88 <game_visual_apply+0x404>
    476c:	2c070e63          	beqz	a4,4a48 <game_visual_apply+0x3c4>
    4770:	00471493          	slli	s1,a4,0x4
    4774:	009404b3          	add	s1,s0,s1
    4778:	00600913          	li	s2,6
    477c:	00445703          	lhu	a4,4(s0)
    4780:	2d271063          	bne	a4,s2,4a40 <game_visual_apply+0x3bc>
    4784:	00c42583          	lw	a1,12(s0)
    4788:	7ff5f713          	andi	a4,a1,2047
    478c:	00171693          	slli	a3,a4,0x1
    4790:	00e686b3          	add	a3,a3,a4
    4794:	00369693          	slli	a3,a3,0x3
    4798:	00dc8733          	add	a4,s9,a3
    479c:	01c74603          	lbu	a2,28(a4)
    47a0:	2a060063          	beqz	a2,4a40 <game_visual_apply+0x3bc>
    47a4:	00da86b3          	add	a3,s5,a3
    47a8:	01c6c603          	lbu	a2,28(a3) # 1201c <__global_pointer$+0xa14c>
    47ac:	28060a63          	beqz	a2,4a40 <game_visual_apply+0x3bc>
    47b0:	0186a503          	lw	a0,24(a3)
    47b4:	01872603          	lw	a2,24(a4)
    47b8:	28a61463          	bne	a2,a0,4a40 <game_visual_apply+0x3bc>
    47bc:	28c59263          	bne	a1,a2,4a40 <game_visual_apply+0x3bc>
    47c0:	01e74603          	lbu	a2,30(a4)
    47c4:	26060e63          	beqz	a2,4a40 <game_visual_apply+0x3bc>
    47c8:	01e6c603          	lbu	a2,30(a3)
    47cc:	26060a63          	beqz	a2,4a40 <game_visual_apply+0x3bc>
    47d0:	0106a603          	lw	a2,16(a3)
    47d4:	01072583          	lw	a1,16(a4)
    47d8:	26c59463          	bne	a1,a2,4a40 <game_visual_apply+0x3bc>
    47dc:	0146a583          	lw	a1,20(a3)
    47e0:	01472503          	lw	a0,20(a4)
    47e4:	24b51e63          	bne	a0,a1,4a40 <game_visual_apply+0x3bc>
    47e8:	02cd0e33          	mul	t3,s10,a2
    47ec:	0086ad83          	lw	s11,8(a3)
    47f0:	00872503          	lw	a0,8(a4)
    47f4:	41fdd313          	srai	t1,s11,0x1f
    47f8:	41f55293          	srai	t0,a0,0x1f
    47fc:	40ad8f33          	sub	t5,s11,a0
    4800:	01edbeb3          	sltu	t4,s11,t5
    4804:	40530fb3          	sub	t6,t1,t0
    4808:	41df8fb3          	sub	t6,t6,t4
    480c:	03a62eb3          	mulhsu	t4,a2,s10
    4810:	23cf1863          	bne	t5,t3,4a40 <game_visual_apply+0x3bc>
    4814:	23df9663          	bne	t6,t4,4a40 <game_visual_apply+0x3bc>
    4818:	00c6ae03          	lw	t3,12(a3)
    481c:	00c72b03          	lw	s6,12(a4)
    4820:	41fe5e93          	srai	t4,t3,0x1f
    4824:	41fb5393          	srai	t2,s6,0x1f
    4828:	416e0733          	sub	a4,t3,s6
    482c:	00ee3c33          	sltu	s8,t3,a4
    4830:	02bd06b3          	mul	a3,s10,a1
    4834:	407e8bb3          	sub	s7,t4,t2
    4838:	418b8bb3          	sub	s7,s7,s8
    483c:	03a5ac33          	mulhsu	s8,a1,s10
    4840:	20d71063          	bne	a4,a3,4a40 <game_visual_apply+0x3bc>
    4844:	1f8b9e63          	bne	s7,s8,4a40 <game_visual_apply+0x3bc>
    4848:	00100693          	li	a3,1
    484c:	24d78663          	beq	a5,a3,4a98 <game_visual_apply+0x414>
    4850:	000106b7          	lui	a3,0x10
    4854:	fff68693          	addi	a3,a3,-1 # ffff <__global_pointer$+0x812f>
    4858:	03062fb3          	mulhsu	t6,a2,a6
    485c:	0305af33          	mulhsu	t5,a1,a6
    4860:	41ffd513          	srai	a0,t6,0x1f
    4864:	00d57533          	and	a0,a0,a3
    4868:	02c80733          	mul	a4,a6,a2
    486c:	41ff5613          	srai	a2,t5,0x1f
    4870:	00d676b3          	and	a3,a2,a3
    4874:	02b80633          	mul	a2,a6,a1
    4878:	00e50733          	add	a4,a0,a4
    487c:	00a73533          	sltu	a0,a4,a0
    4880:	01f50533          	add	a0,a0,t6
    4884:	01051593          	slli	a1,a0,0x10
    4888:	01075713          	srli	a4,a4,0x10
    488c:	00e5e733          	or	a4,a1,a4
    4890:	41055593          	srai	a1,a0,0x10
    4894:	01b70fb3          	add	t6,a4,s11
    4898:	00efb733          	sltu	a4,t6,a4
    489c:	00c68633          	add	a2,a3,a2
    48a0:	00d636b3          	sltu	a3,a2,a3
    48a4:	01e686b3          	add	a3,a3,t5
    48a8:	01069513          	slli	a0,a3,0x10
    48ac:	01065613          	srli	a2,a2,0x10
    48b0:	00c56633          	or	a2,a0,a2
    48b4:	01c60533          	add	a0,a2,t3
    48b8:	4106d693          	srai	a3,a3,0x10
    48bc:	006585b3          	add	a1,a1,t1
    48c0:	00c53633          	sltu	a2,a0,a2
    48c4:	01d686b3          	add	a3,a3,t4
    48c8:	00b70733          	add	a4,a4,a1
    48cc:	000f8b13          	mv	s6,t6
    48d0:	00e12623          	sw	a4,12(sp)
    48d4:	00050c13          	mv	s8,a0
    48d8:	00d60bb3          	add	s7,a2,a3
    48dc:	00c12583          	lw	a1,12(sp)
    48e0:	800006b7          	lui	a3,0x80000
    48e4:	00db0633          	add	a2,s6,a3
    48e8:	01663633          	sltu	a2,a2,s6
    48ec:	00b60633          	add	a2,a2,a1
    48f0:	14061863          	bnez	a2,4a40 <game_visual_apply+0x3bc>
    48f4:	00dc06b3          	add	a3,s8,a3
    48f8:	0186b6b3          	sltu	a3,a3,s8
    48fc:	017686b3          	add	a3,a3,s7
    4900:	14069063          	bnez	a3,4a40 <game_visual_apply+0x3bc>
    4904:	03d12623          	sw	t4,44(sp)
    4908:	02612423          	sw	t1,40(sp)
    490c:	03112223          	sw	a7,36(sp)
    4910:	03012023          	sw	a6,32(sp)
    4914:	00f12e23          	sw	a5,28(sp)
    4918:	01c12c23          	sw	t3,24(sp)
    491c:	0188d693          	srli	a3,a7,0x18
    4920:	00889613          	slli	a2,a7,0x8
    4924:	260b4c63          	bltz	s6,4b9c <game_visual_apply+0x518>
    4928:	000b0513          	mv	a0,s6
    492c:	00c12a23          	sw	a2,20(sp)
    4930:	00d12823          	sw	a3,16(sp)
    4934:	1dd010ef          	jal	ra,6310 <__divdi3>
    4938:	01012683          	lw	a3,16(sp)
    493c:	01412603          	lw	a2,20(sp)
    4940:	01812e03          	lw	t3,24(sp)
    4944:	01c12783          	lw	a5,28(sp)
    4948:	02012803          	lw	a6,32(sp)
    494c:	02412883          	lw	a7,36(sp)
    4950:	02812303          	lw	t1,40(sp)
    4954:	02c12e83          	lw	t4,44(sp)
    4958:	00050f13          	mv	t5,a0
    495c:	0c89d583          	lhu	a1,200(s3)
    4960:	0ca9d703          	lhu	a4,202(s3)
    4964:	03d12623          	sw	t4,44(sp)
    4968:	0015d593          	srli	a1,a1,0x1
    496c:	40bf0f33          	sub	t5,t5,a1
    4970:	00175713          	srli	a4,a4,0x1
    4974:	000085b7          	lui	a1,0x8
    4978:	00e12823          	sw	a4,16(sp)
    497c:	02612423          	sw	t1,40(sp)
    4980:	03e12223          	sw	t5,36(sp)
    4984:	03c12023          	sw	t3,32(sp)
    4988:	00bf05b3          	add	a1,t5,a1
    498c:	00010537          	lui	a0,0x10
    4990:	1a0c4463          	bltz	s8,4b38 <game_visual_apply+0x4b4>
    4994:	0aa5f663          	bgeu	a1,a0,4a40 <game_visual_apply+0x3bc>
    4998:	000c0513          	mv	a0,s8
    499c:	000b8593          	mv	a1,s7
    49a0:	01112e23          	sw	a7,28(sp)
    49a4:	01012c23          	sw	a6,24(sp)
    49a8:	00f12a23          	sw	a5,20(sp)
    49ac:	165010ef          	jal	ra,6310 <__divdi3>
    49b0:	01012703          	lw	a4,16(sp)
    49b4:	01412783          	lw	a5,20(sp)
    49b8:	01812803          	lw	a6,24(sp)
    49bc:	01c12883          	lw	a7,28(sp)
    49c0:	02012e03          	lw	t3,32(sp)
    49c4:	02412f03          	lw	t5,36(sp)
    49c8:	02812303          	lw	t1,40(sp)
    49cc:	02c12e83          	lw	t4,44(sp)
    49d0:	40e506b3          	sub	a3,a0,a4
    49d4:	00008637          	lui	a2,0x8
    49d8:	06c6d463          	bge	a3,a2,4a40 <game_visual_apply+0x3bc>
    49dc:	00c12703          	lw	a4,12(sp)
    49e0:	00e34663          	blt	t1,a4,49ec <game_visual_apply+0x368>
    49e4:	20671663          	bne	a4,t1,4bf0 <game_visual_apply+0x56c>
    49e8:	216df463          	bgeu	s11,s6,4bf0 <game_visual_apply+0x56c>
    49ec:	41bb0db3          	sub	s11,s6,s11
    49f0:	217ec463          	blt	t4,s7,4bf8 <game_visual_apply+0x574>
    49f4:	01db9463          	bne	s7,t4,49fc <game_visual_apply+0x378>
    49f8:	218e6063          	bltu	t3,s8,4bf8 <game_visual_apply+0x574>
    49fc:	418e0e33          	sub	t3,t3,s8
    4a00:	000d8713          	mv	a4,s11
    4a04:	01cdf463          	bgeu	s11,t3,4a0c <game_visual_apply+0x388>
    4a08:	000e0713          	mv	a4,t3
    4a0c:	004a2603          	lw	a2,4(s4)
    4a10:	00e67463          	bgeu	a2,a4,4a18 <game_visual_apply+0x394>
    4a14:	00ea2223          	sw	a4,4(s4)
    4a18:	00041703          	lh	a4,0(s0)
    4a1c:	1fe70263          	beq	a4,t5,4c00 <game_visual_apply+0x57c>
    4a20:	000a2603          	lw	a2,0(s4)
    4a24:	010f1713          	slli	a4,t5,0x10
    4a28:	01069693          	slli	a3,a3,0x10
    4a2c:	01075713          	srli	a4,a4,0x10
    4a30:	00d76733          	or	a4,a4,a3
    4a34:	00e42023          	sw	a4,0(s0)
    4a38:	00160713          	addi	a4,a2,1 # 8001 <__global_pointer$+0x131>
    4a3c:	00ea2023          	sw	a4,0(s4)
    4a40:	01040413          	addi	s0,s0,16
    4a44:	d2849ce3          	bne	s1,s0,477c <game_visual_apply+0xf8>
    4a48:	00000513          	li	a0,0
    4a4c:	06c12083          	lw	ra,108(sp)
    4a50:	06812403          	lw	s0,104(sp)
    4a54:	06412483          	lw	s1,100(sp)
    4a58:	06012903          	lw	s2,96(sp)
    4a5c:	05c12983          	lw	s3,92(sp)
    4a60:	05812a03          	lw	s4,88(sp)
    4a64:	05412a83          	lw	s5,84(sp)
    4a68:	05012b03          	lw	s6,80(sp)
    4a6c:	04c12b83          	lw	s7,76(sp)
    4a70:	04812c03          	lw	s8,72(sp)
    4a74:	04412c83          	lw	s9,68(sp)
    4a78:	04012d03          	lw	s10,64(sp)
    4a7c:	03c12d83          	lw	s11,60(sp)
    4a80:	07010113          	addi	sp,sp,112
    4a84:	00008067          	ret
    4a88:	fff00513          	li	a0,-1
    4a8c:	fc1ff06f          	j	4a4c <game_visual_apply+0x3c8>
    4a90:	ffe00513          	li	a0,-2
    4a94:	fb9ff06f          	j	4a4c <game_visual_apply+0x3c8>
    4a98:	030f8633          	mul	a2,t6,a6
    4a9c:	000105b7          	lui	a1,0x10
    4aa0:	fff58593          	addi	a1,a1,-1 # ffff <__global_pointer$+0x812f>
    4aa4:	030f3fb3          	mulhu	t6,t5,a6
    4aa8:	030b86b3          	mul	a3,s7,a6
    4aac:	01f60633          	add	a2,a2,t6
    4ab0:	41f65c13          	srai	s8,a2,0x1f
    4ab4:	00bc7c33          	and	s8,s8,a1
    4ab8:	03073fb3          	mulhu	t6,a4,a6
    4abc:	030f0f33          	mul	t5,t5,a6
    4ac0:	01f686b3          	add	a3,a3,t6
    4ac4:	41f6df93          	srai	t6,a3,0x1f
    4ac8:	00bfffb3          	and	t6,t6,a1
    4acc:	03070733          	mul	a4,a4,a6
    4ad0:	01ec05b3          	add	a1,s8,t5
    4ad4:	0185bf33          	sltu	t5,a1,s8
    4ad8:	00cf0f33          	add	t5,t5,a2
    4adc:	010f1613          	slli	a2,t5,0x10
    4ae0:	0105d593          	srli	a1,a1,0x10
    4ae4:	00b665b3          	or	a1,a2,a1
    4ae8:	00a58533          	add	a0,a1,a0
    4aec:	410f5f13          	srai	t5,t5,0x10
    4af0:	00b535b3          	sltu	a1,a0,a1
    4af4:	00ef8633          	add	a2,t6,a4
    4af8:	01f63733          	sltu	a4,a2,t6
    4afc:	00d706b3          	add	a3,a4,a3
    4b00:	01069713          	slli	a4,a3,0x10
    4b04:	01065613          	srli	a2,a2,0x10
    4b08:	00c76633          	or	a2,a4,a2
    4b0c:	01660733          	add	a4,a2,s6
    4b10:	4106db93          	srai	s7,a3,0x10
    4b14:	005f0f33          	add	t5,t5,t0
    4b18:	00c73633          	sltu	a2,a4,a2
    4b1c:	007b8bb3          	add	s7,s7,t2
    4b20:	01e586b3          	add	a3,a1,t5
    4b24:	00050b13          	mv	s6,a0
    4b28:	00d12623          	sw	a3,12(sp)
    4b2c:	00070c13          	mv	s8,a4
    4b30:	01760bb3          	add	s7,a2,s7
    4b34:	da9ff06f          	j	48dc <game_visual_apply+0x258>
    4b38:	f0a5f4e3          	bgeu	a1,a0,4a40 <game_visual_apply+0x3bc>
    4b3c:	41860533          	sub	a0,a2,s8
    4b40:	00a632b3          	sltu	t0,a2,a0
    4b44:	417685b3          	sub	a1,a3,s7
    4b48:	405585b3          	sub	a1,a1,t0
    4b4c:	00153293          	seqz	t0,a0
    4b50:	405585b3          	sub	a1,a1,t0
    4b54:	fff50513          	addi	a0,a0,-1 # ffff <__global_pointer$+0x812f>
    4b58:	01112e23          	sw	a7,28(sp)
    4b5c:	01012c23          	sw	a6,24(sp)
    4b60:	00f12a23          	sw	a5,20(sp)
    4b64:	7ac010ef          	jal	ra,6310 <__divdi3>
    4b68:	01012783          	lw	a5,16(sp)
    4b6c:	40a006b3          	neg	a3,a0
    4b70:	ffff8637          	lui	a2,0xffff8
    4b74:	40f686b3          	sub	a3,a3,a5
    4b78:	01812803          	lw	a6,24(sp)
    4b7c:	01412783          	lw	a5,20(sp)
    4b80:	01c12883          	lw	a7,28(sp)
    4b84:	02012e03          	lw	t3,32(sp)
    4b88:	02412f03          	lw	t5,36(sp)
    4b8c:	02812303          	lw	t1,40(sp)
    4b90:	02c12e83          	lw	t4,44(sp)
    4b94:	eac6c6e3          	blt	a3,a2,4a40 <game_visual_apply+0x3bc>
    4b98:	e3dff06f          	j	49d4 <game_visual_apply+0x350>
    4b9c:	00c12783          	lw	a5,12(sp)
    4ba0:	41660533          	sub	a0,a2,s6
    4ba4:	00a63f33          	sltu	t5,a2,a0
    4ba8:	40f685b3          	sub	a1,a3,a5
    4bac:	41e585b3          	sub	a1,a1,t5
    4bb0:	00153f13          	seqz	t5,a0
    4bb4:	41e585b3          	sub	a1,a1,t5
    4bb8:	fff50513          	addi	a0,a0,-1
    4bbc:	00c12a23          	sw	a2,20(sp)
    4bc0:	00d12823          	sw	a3,16(sp)
    4bc4:	74c010ef          	jal	ra,6310 <__divdi3>
    4bc8:	02c12e83          	lw	t4,44(sp)
    4bcc:	02812303          	lw	t1,40(sp)
    4bd0:	02412883          	lw	a7,36(sp)
    4bd4:	02012803          	lw	a6,32(sp)
    4bd8:	01c12783          	lw	a5,28(sp)
    4bdc:	01812e03          	lw	t3,24(sp)
    4be0:	01412603          	lw	a2,20(sp)
    4be4:	01012683          	lw	a3,16(sp)
    4be8:	40a00f33          	neg	t5,a0
    4bec:	d71ff06f          	j	495c <game_visual_apply+0x2d8>
    4bf0:	416d8db3          	sub	s11,s11,s6
    4bf4:	dfdff06f          	j	49f0 <game_visual_apply+0x36c>
    4bf8:	41cc0e33          	sub	t3,s8,t3
    4bfc:	e05ff06f          	j	4a00 <game_visual_apply+0x37c>
    4c00:	00241703          	lh	a4,2(s0)
    4c04:	e0d71ee3          	bne	a4,a3,4a20 <game_visual_apply+0x39c>
    4c08:	e39ff06f          	j	4a40 <game_visual_apply+0x3bc>

00004c0c <_putchar_s>:
    4c0c:	00054683          	lbu	a3,0(a0)
    4c10:	02068463          	beqz	a3,4c38 <_putchar_s+0x2c>
    4c14:	f8010737          	lui	a4,0xf8010
    4c18:	00150513          	addi	a0,a0,1
    4c1c:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff54e4>
    4c20:	0107d793          	srli	a5,a5,0x10
    4c24:	0ff7f793          	zext.b	a5,a5
    4c28:	fe078ae3          	beqz	a5,4c1c <_putchar_s+0x10>
    4c2c:	00d72023          	sw	a3,0(a4)
    4c30:	00054683          	lbu	a3,0(a0)
    4c34:	fe0692e3          	bnez	a3,4c18 <_putchar_s+0xc>
    4c38:	00008067          	ret

00004c3c <now>:
    4c3c:	f8b0c7b7          	lui	a5,0xf8b0c
    4c40:	ff87a503          	lw	a0,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af14d8>
    4c44:	00008067          	ret

00004c48 <work_size>:
    4c48:	0a060663          	beqz	a2,4cf4 <work_size+0xac>
    4c4c:	00461613          	slli	a2,a2,0x4
    4c50:	00c58833          	add	a6,a1,a2
    4c54:	000e18b7          	lui	a7,0xe1
    4c58:	00000e13          	li	t3,0
    4c5c:	50000313          	li	t1,1280
    4c60:	2d000e93          	li	t4,720
    4c64:	0045d703          	lhu	a4,4(a1)
    4c68:	00059603          	lh	a2,0(a1)
    4c6c:	00571713          	slli	a4,a4,0x5
    4c70:	00e50733          	add	a4,a0,a4
    4c74:	00875783          	lhu	a5,8(a4)
    4c78:	fff64693          	not	a3,a2
    4c7c:	41f6d693          	srai	a3,a3,0x1f
    4c80:	00c787b3          	add	a5,a5,a2
    4c84:	00c6f6b3          	and	a3,a3,a2
    4c88:	00f35463          	bge	t1,a5,4c90 <work_size+0x48>
    4c8c:	50000793          	li	a5,1280
    4c90:	04f6d663          	bge	a3,a5,4cdc <work_size+0x94>
    4c94:	00259603          	lh	a2,2(a1)
    4c98:	40d787b3          	sub	a5,a5,a3
    4c9c:	00a75683          	lhu	a3,10(a4)
    4ca0:	fff64713          	not	a4,a2
    4ca4:	41f75713          	srai	a4,a4,0x1f
    4ca8:	00c686b3          	add	a3,a3,a2
    4cac:	00c77733          	and	a4,a4,a2
    4cb0:	00ded463          	bge	t4,a3,4cb8 <work_size+0x70>
    4cb4:	2d000693          	li	a3,720
    4cb8:	40e68633          	sub	a2,a3,a4
    4cbc:	02d75063          	bge	a4,a3,4cdc <work_size+0x94>
    4cc0:	02f60733          	mul	a4,a2,a5
    4cc4:	02f61633          	mulh	a2,a2,a5
    4cc8:	00e887b3          	add	a5,a7,a4
    4ccc:	0117b733          	sltu	a4,a5,a7
    4cd0:	00078893          	mv	a7,a5
    4cd4:	00ce0633          	add	a2,t3,a2
    4cd8:	00c70e33          	add	t3,a4,a2
    4cdc:	01058593          	addi	a1,a1,16
    4ce0:	f8b812e3          	bne	a6,a1,4c64 <work_size+0x1c>
    4ce4:	000e0463          	beqz	t3,4cec <work_size+0xa4>
    4ce8:	fff00893          	li	a7,-1
    4cec:	00088513          	mv	a0,a7
    4cf0:	00008067          	ret
    4cf4:	000e1537          	lui	a0,0xe1
    4cf8:	00008067          	ret

00004cfc <bsp_printf>:
    4cfc:	f9010113          	addi	sp,sp,-112
    4d00:	05212023          	sw	s2,64(sp)
    4d04:	04112623          	sw	ra,76(sp)
    4d08:	04812423          	sw	s0,72(sp)
    4d0c:	04912223          	sw	s1,68(sp)
    4d10:	03312e23          	sw	s3,60(sp)
    4d14:	03412c23          	sw	s4,56(sp)
    4d18:	03512a23          	sw	s5,52(sp)
    4d1c:	00050913          	mv	s2,a0
    4d20:	00054503          	lbu	a0,0(a0) # e1000 <__freertos_irq_stack_top+0xc64e0>
    4d24:	06f12223          	sw	a5,100(sp)
    4d28:	05410793          	addi	a5,sp,84
    4d2c:	04b12a23          	sw	a1,84(sp)
    4d30:	04c12c23          	sw	a2,88(sp)
    4d34:	04d12e23          	sw	a3,92(sp)
    4d38:	06e12023          	sw	a4,96(sp)
    4d3c:	07012423          	sw	a6,104(sp)
    4d40:	07112623          	sw	a7,108(sp)
    4d44:	00f12623          	sw	a5,12(sp)
    4d48:	04050263          	beqz	a0,4d8c <bsp_printf+0x90>
    4d4c:	00007a37          	lui	s4,0x7
    4d50:	00000493          	li	s1,0
    4d54:	02500993          	li	s3,37
    4d58:	02000a93          	li	s5,32
    4d5c:	4a8a0a13          	addi	s4,s4,1192 # 74a8 <digits+0x88>
    4d60:	f8010437          	lui	s0,0xf8010
    4d64:	05350663          	beq	a0,s3,4db0 <bsp_printf+0xb4>
    4d68:	00442783          	lw	a5,4(s0) # f8010004 <__freertos_irq_stack_top+0xf7ff54e4>
    4d6c:	0107d793          	srli	a5,a5,0x10
    4d70:	0ff7f793          	zext.b	a5,a5
    4d74:	fe078ae3          	beqz	a5,4d68 <bsp_printf+0x6c>
    4d78:	00a42023          	sw	a0,0(s0)
    4d7c:	00148493          	addi	s1,s1,1
    4d80:	009907b3          	add	a5,s2,s1
    4d84:	0007c503          	lbu	a0,0(a5)
    4d88:	fc051ee3          	bnez	a0,4d64 <bsp_printf+0x68>
    4d8c:	04c12083          	lw	ra,76(sp)
    4d90:	04812403          	lw	s0,72(sp)
    4d94:	04412483          	lw	s1,68(sp)
    4d98:	04012903          	lw	s2,64(sp)
    4d9c:	03c12983          	lw	s3,60(sp)
    4da0:	03812a03          	lw	s4,56(sp)
    4da4:	03412a83          	lw	s5,52(sp)
    4da8:	07010113          	addi	sp,sp,112
    4dac:	00008067          	ret
    4db0:	00148493          	addi	s1,s1,1
    4db4:	009907b3          	add	a5,s2,s1
    4db8:	0007c783          	lbu	a5,0(a5)
    4dbc:	fc0780e3          	beqz	a5,4d7c <bsp_printf+0x80>
    4dc0:	fa878793          	addi	a5,a5,-88
    4dc4:	0ff7f793          	zext.b	a5,a5
    4dc8:	fefae4e3          	bltu	s5,a5,4db0 <bsp_printf+0xb4>
    4dcc:	00279793          	slli	a5,a5,0x2
    4dd0:	014787b3          	add	a5,a5,s4
    4dd4:	0007a783          	lw	a5,0(a5)
    4dd8:	00078067          	jr	a5
    4ddc:	00c12783          	lw	a5,12(sp)
    4de0:	000075b7          	lui	a1,0x7
    4de4:	01c00693          	li	a3,28
    4de8:	0007a803          	lw	a6,0(a5)
    4dec:	00478793          	addi	a5,a5,4
    4df0:	00f12623          	sw	a5,12(sp)
    4df4:	48058593          	addi	a1,a1,1152 # 7480 <digits+0x60>
    4df8:	f8010737          	lui	a4,0xf8010
    4dfc:	ffc00513          	li	a0,-4
    4e00:	00d857b3          	srl	a5,a6,a3
    4e04:	00f7f793          	andi	a5,a5,15
    4e08:	00f587b3          	add	a5,a1,a5
    4e0c:	0007c603          	lbu	a2,0(a5)
    4e10:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff54e4>
    4e14:	0107d793          	srli	a5,a5,0x10
    4e18:	0ff7f793          	zext.b	a5,a5
    4e1c:	fe078ae3          	beqz	a5,4e10 <bsp_printf+0x114>
    4e20:	00c72023          	sw	a2,0(a4)
    4e24:	ffc68693          	addi	a3,a3,-4 # 7ffffffc <__freertos_irq_stack_top+0x7ffe54dc>
    4e28:	fca69ce3          	bne	a3,a0,4e00 <bsp_printf+0x104>
    4e2c:	f51ff06f          	j	4d7c <bsp_printf+0x80>
    4e30:	00c12783          	lw	a5,12(sp)
    4e34:	0007a503          	lw	a0,0(a5)
    4e38:	00478793          	addi	a5,a5,4
    4e3c:	00f12623          	sw	a5,12(sp)
    4e40:	dcdff0ef          	jal	ra,4c0c <_putchar_s>
    4e44:	f39ff06f          	j	4d7c <bsp_printf+0x80>
    4e48:	00007537          	lui	a0,0x7
    4e4c:	43450513          	addi	a0,a0,1076 # 7434 <digits+0x14>
    4e50:	dbdff0ef          	jal	ra,4c0c <_putchar_s>
    4e54:	f29ff06f          	j	4d7c <bsp_printf+0x80>
    4e58:	00c12703          	lw	a4,12(sp)
    4e5c:	00072783          	lw	a5,0(a4)
    4e60:	00470713          	addi	a4,a4,4
    4e64:	00e12623          	sw	a4,12(sp)
    4e68:	0c07ce63          	bltz	a5,4f44 <bsp_printf+0x248>
    4e6c:	01010593          	addi	a1,sp,16
    4e70:	00058713          	mv	a4,a1
    4e74:	00a00613          	li	a2,10
    4e78:	00079463          	bnez	a5,4e80 <bsp_printf+0x184>
    4e7c:	0ab71063          	bne	a4,a1,4f1c <bsp_printf+0x220>
    4e80:	02c7e6b3          	rem	a3,a5,a2
    4e84:	00170713          	addi	a4,a4,1
    4e88:	03068693          	addi	a3,a3,48
    4e8c:	02c7c7b3          	div	a5,a5,a2
    4e90:	fed70fa3          	sb	a3,-1(a4)
    4e94:	fe5ff06f          	j	4e78 <bsp_printf+0x17c>
    4e98:	00c12783          	lw	a5,12(sp)
    4e9c:	f8010737          	lui	a4,0xf8010
    4ea0:	0007a683          	lw	a3,0(a5)
    4ea4:	00478793          	addi	a5,a5,4
    4ea8:	00f12623          	sw	a5,12(sp)
    4eac:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff54e4>
    4eb0:	0107d793          	srli	a5,a5,0x10
    4eb4:	0ff7f793          	zext.b	a5,a5
    4eb8:	fe078ae3          	beqz	a5,4eac <bsp_printf+0x1b0>
    4ebc:	0ff6f793          	zext.b	a5,a3
    4ec0:	00f72023          	sw	a5,0(a4)
    4ec4:	eb9ff06f          	j	4d7c <bsp_printf+0x80>
    4ec8:	00c12783          	lw	a5,12(sp)
    4ecc:	000075b7          	lui	a1,0x7
    4ed0:	01c00693          	li	a3,28
    4ed4:	0007a803          	lw	a6,0(a5)
    4ed8:	00478793          	addi	a5,a5,4
    4edc:	00f12623          	sw	a5,12(sp)
    4ee0:	49458593          	addi	a1,a1,1172 # 7494 <digits+0x74>
    4ee4:	f8010737          	lui	a4,0xf8010
    4ee8:	ffc00513          	li	a0,-4
    4eec:	00d857b3          	srl	a5,a6,a3
    4ef0:	00f7f793          	andi	a5,a5,15
    4ef4:	00f587b3          	add	a5,a1,a5
    4ef8:	0007c603          	lbu	a2,0(a5)
    4efc:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff54e4>
    4f00:	0107d793          	srli	a5,a5,0x10
    4f04:	0ff7f793          	zext.b	a5,a5
    4f08:	fe078ae3          	beqz	a5,4efc <bsp_printf+0x200>
    4f0c:	00c72023          	sw	a2,0(a4)
    4f10:	ffc68693          	addi	a3,a3,-4
    4f14:	fca69ce3          	bne	a3,a0,4eec <bsp_printf+0x1f0>
    4f18:	e65ff06f          	j	4d7c <bsp_printf+0x80>
    4f1c:	f80106b7          	lui	a3,0xf8010
    4f20:	fff74603          	lbu	a2,-1(a4)
    4f24:	fff70713          	addi	a4,a4,-1
    4f28:	0046a783          	lw	a5,4(a3) # f8010004 <__freertos_irq_stack_top+0xf7ff54e4>
    4f2c:	0107d793          	srli	a5,a5,0x10
    4f30:	0ff7f793          	zext.b	a5,a5
    4f34:	fe078ae3          	beqz	a5,4f28 <bsp_printf+0x22c>
    4f38:	00c6a023          	sw	a2,0(a3)
    4f3c:	feb712e3          	bne	a4,a1,4f20 <bsp_printf+0x224>
    4f40:	e3dff06f          	j	4d7c <bsp_printf+0x80>
    4f44:	f80106b7          	lui	a3,0xf8010
    4f48:	0046a703          	lw	a4,4(a3) # f8010004 <__freertos_irq_stack_top+0xf7ff54e4>
    4f4c:	01075713          	srli	a4,a4,0x10
    4f50:	0ff77713          	zext.b	a4,a4
    4f54:	fe070ae3          	beqz	a4,4f48 <bsp_printf+0x24c>
    4f58:	02d00713          	li	a4,45
    4f5c:	00e6a023          	sw	a4,0(a3)
    4f60:	40f007b3          	neg	a5,a5
    4f64:	f09ff06f          	j	4e6c <bsp_printf+0x170>

00004f68 <stop>:
    4f68:	00050593          	mv	a1,a0
    4f6c:	00007537          	lui	a0,0x7
    4f70:	ff010113          	addi	sp,sp,-16
    4f74:	52c50513          	addi	a0,a0,1324 # 752c <digits+0x10c>
    4f78:	00112623          	sw	ra,12(sp)
    4f7c:	d81ff0ef          	jal	ra,4cfc <bsp_printf>
    4f80:	00000013          	nop
    4f84:	00000013          	nop
    4f88:	ff9ff06f          	j	4f80 <stop+0x18>

00004f8c <service_frame>:
    4f8c:	01452783          	lw	a5,20(a0)
    4f90:	fc010113          	addi	sp,sp,-64
    4f94:	02812c23          	sw	s0,56(sp)
    4f98:	02112e23          	sw	ra,60(sp)
    4f9c:	02912a23          	sw	s1,52(sp)
    4fa0:	03212823          	sw	s2,48(sp)
    4fa4:	03312623          	sw	s3,44(sp)
    4fa8:	03412423          	sw	s4,40(sp)
    4fac:	00050413          	mv	s0,a0
    4fb0:	0a078263          	beqz	a5,5054 <service_frame+0xc8>
    4fb4:	01852703          	lw	a4,24(a0)
    4fb8:	01052783          	lw	a5,16(a0)
    4fbc:	14071e63          	bnez	a4,5118 <service_frame+0x18c>
    4fc0:	02452703          	lw	a4,36(a0)
    4fc4:	00012423          	sw	zero,8(sp)
    4fc8:	bf818493          	addi	s1,gp,-1032 # 7ac8 <slots>
    4fcc:	2e070063          	beqz	a4,52ac <service_frame+0x320>
    4fd0:	00008937          	lui	s2,0x8
    4fd4:	86890913          	addi	s2,s2,-1944 # 7868 <records>
    4fd8:	00879a13          	slli	s4,a5,0x8
    4fdc:	01490733          	add	a4,s2,s4
    4fe0:	00072683          	lw	a3,0(a4)
    4fe4:	00379793          	slli	a5,a5,0x3
    4fe8:	00872703          	lw	a4,8(a4)
    4fec:	00f484b3          	add	s1,s1,a5
    4ff0:	0004a603          	lw	a2,0(s1)
    4ff4:	00269793          	slli	a5,a3,0x2
    4ff8:	00042583          	lw	a1,0(s0)
    4ffc:	00442503          	lw	a0,4(s0)
    5000:	01e71693          	slli	a3,a4,0x1e
    5004:	0027d793          	srli	a5,a5,0x2
    5008:	00f6e6b3          	or	a3,a3,a5
    500c:	d88fc0ef          	jal	ra,1594 <display_publish>
    5010:	00150713          	addi	a4,a0,1
    5014:	00100793          	li	a5,1
    5018:	3ce7ea63          	bltu	a5,a4,53ec <service_frame+0x460>
    501c:	00051463          	bnez	a0,5024 <service_frame+0x98>
    5020:	00f42c23          	sw	a5,24(s0)
    5024:	03442783          	lw	a5,52(s0)
    5028:	00078663          	beqz	a5,5034 <service_frame+0xa8>
    502c:	01442783          	lw	a5,20(s0)
    5030:	02078663          	beqz	a5,505c <service_frame+0xd0>
    5034:	03c12083          	lw	ra,60(sp)
    5038:	03812403          	lw	s0,56(sp)
    503c:	03412483          	lw	s1,52(sp)
    5040:	03012903          	lw	s2,48(sp)
    5044:	02c12983          	lw	s3,44(sp)
    5048:	02812a03          	lw	s4,40(sp)
    504c:	04010113          	addi	sp,sp,64
    5050:	00008067          	ret
    5054:	03452783          	lw	a5,52(a0)
    5058:	fc078ee3          	beqz	a5,5034 <service_frame+0xa8>
    505c:	03042783          	lw	a5,48(s0)
    5060:	00042583          	lw	a1,0(s0)
    5064:	00442503          	lw	a0,4(s0)
    5068:	00179493          	slli	s1,a5,0x1
    506c:	00f484b3          	add	s1,s1,a5
    5070:	b9818793          	addi	a5,gp,-1128 # 7a68 <scenes>
    5074:	00449493          	slli	s1,s1,0x4
    5078:	00f484b3          	add	s1,s1,a5
    507c:	00048613          	mv	a2,s1
    5080:	c84fc0ef          	jal	ra,1504 <display_acquire_back>
    5084:	00150793          	addi	a5,a0,1
    5088:	00100913          	li	s2,1
    508c:	36f96463          	bltu	s2,a5,53f4 <service_frame+0x468>
    5090:	fa0512e3          	bnez	a0,5034 <service_frame+0xa8>
    5094:	00842503          	lw	a0,8(s0)
    5098:	8e818593          	addi	a1,gp,-1816 # 77b8 <before>
    509c:	f8b0c9b7          	lui	s3,0xf8b0c
    50a0:	ff89aa03          	lw	s4,-8(s3) # f8b0bff8 <__freertos_irq_stack_top+0xf8af14d8>
    50a4:	ef1fc0ef          	jal	ra,1f94 <platform_snapshot>
    50a8:	03042783          	lw	a5,48(s0)
    50ac:	00042503          	lw	a0,0(s0)
    50b0:	00379793          	slli	a5,a5,0x3
    50b4:	bf818613          	addi	a2,gp,-1032 # 7ac8 <slots>
    50b8:	00810693          	addi	a3,sp,8
    50bc:	00f60633          	add	a2,a2,a5
    50c0:	00048593          	mv	a1,s1
    50c4:	829fc0ef          	jal	ra,18ec <engine_frame_submit>
    50c8:	30051a63          	bnez	a0,53dc <service_frame+0x450>
    50cc:	03042603          	lw	a2,48(s0)
    50d0:	ff89a683          	lw	a3,-8(s3)
    50d4:	02c42703          	lw	a4,44(s0)
    50d8:	000087b7          	lui	a5,0x8
    50dc:	00861593          	slli	a1,a2,0x8
    50e0:	86878793          	addi	a5,a5,-1944 # 7868 <records>
    50e4:	00b787b3          	add	a5,a5,a1
    50e8:	414686b3          	sub	a3,a3,s4
    50ec:	02d7a423          	sw	a3,40(a5)
    50f0:	00170713          	addi	a4,a4,1
    50f4:	02e42623          	sw	a4,44(s0)
    50f8:	00e7a023          	sw	a4,0(a5)
    50fc:	00c42823          	sw	a2,16(s0)
    5100:	01242a23          	sw	s2,20(s0)
    5104:	02042a23          	sw	zero,52(s0)
    5108:	02042223          	sw	zero,36(s0)
    510c:	ff89a783          	lw	a5,-8(s3)
    5110:	00f42e23          	sw	a5,28(s0)
    5114:	f21ff06f          	j	5034 <service_frame+0xa8>
    5118:	00379793          	slli	a5,a5,0x3
    511c:	bf818713          	addi	a4,gp,-1032 # 7ac8 <slots>
    5120:	00f707b3          	add	a5,a4,a5
    5124:	0007a583          	lw	a1,0(a5)
    5128:	00452503          	lw	a0,4(a0)
    512c:	00810613          	addi	a2,sp,8
    5130:	d34fc0ef          	jal	ra,1664 <display_poll>
    5134:	2a054863          	bltz	a0,53e4 <service_frame+0x458>
    5138:	ee0506e3          	beqz	a0,5024 <service_frame+0x98>
    513c:	f8b0c7b7          	lui	a5,0xf8b0c
    5140:	ff87a703          	lw	a4,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af14d8>
    5144:	02042683          	lw	a3,32(s0)
    5148:	01042983          	lw	s3,16(s0)
    514c:	01012603          	lw	a2,16(sp)
    5150:	40d70733          	sub	a4,a4,a3
    5154:	00008937          	lui	s2,0x8
    5158:	01412683          	lw	a3,20(sp)
    515c:	00899993          	slli	s3,s3,0x8
    5160:	86890913          	addi	s2,s2,-1944 # 7868 <records>
    5164:	013904b3          	add	s1,s2,s3
    5168:	00442783          	lw	a5,4(s0)
    516c:	0cc4ac23          	sw	a2,216(s1)
    5170:	0cd4ae23          	sw	a3,220(s1)
    5174:	01812603          	lw	a2,24(sp)
    5178:	01c12683          	lw	a3,28(sp)
    517c:	02e4a823          	sw	a4,48(s1)
    5180:	0ec4a023          	sw	a2,224(s1)
    5184:	0ed4a223          	sw	a3,228(s1)
    5188:	0587a703          	lw	a4,88(a5)
    518c:	00c42603          	lw	a2,12(s0)
    5190:	00c12683          	lw	a3,12(sp)
    5194:	04e4a623          	sw	a4,76(s1)
    5198:	05c7a703          	lw	a4,92(a5)
    519c:	00007537          	lui	a0,0x7
    51a0:	00048593          	mv	a1,s1
    51a4:	04e4a823          	sw	a4,80(s1)
    51a8:	0607a783          	lw	a5,96(a5)
    51ac:	6f850513          	addi	a0,a0,1784 # 76f8 <hud>
    51b0:	04f4aa23          	sw	a5,84(s1)
    51b4:	aa8fe0ef          	jal	ra,345c <game_hud_observe>
    51b8:	0184a683          	lw	a3,24(s1)
    51bc:	0244a783          	lw	a5,36(s1)
    51c0:	0284a703          	lw	a4,40(s1)
    51c4:	02c4a583          	lw	a1,44(s1)
    51c8:	00f687b3          	add	a5,a3,a5
    51cc:	00e78733          	add	a4,a5,a4
    51d0:	00f73633          	sltu	a2,a4,a5
    51d4:	00d7b6b3          	sltu	a3,a5,a3
    51d8:	00b70833          	add	a6,a4,a1
    51dc:	00d606b3          	add	a3,a2,a3
    51e0:	00e83733          	sltu	a4,a6,a4
    51e4:	00d70733          	add	a4,a4,a3
    51e8:	0384a603          	lw	a2,56(s1)
    51ec:	00100513          	li	a0,1
    51f0:	0e070e63          	beqz	a4,52ec <service_frame+0x360>
    51f4:	013906b3          	add	a3,s2,s3
    51f8:	0606a703          	lw	a4,96(a3)
    51fc:	06c6a303          	lw	t1,108(a3)
    5200:	0686a883          	lw	a7,104(a3)
    5204:	0706a803          	lw	a6,112(a3)
    5208:	00670733          	add	a4,a4,t1
    520c:	00f637b3          	sltu	a5,a2,a5
    5210:	01170733          	add	a4,a4,a7
    5214:	02a4ae23          	sw	a0,60(s1)
    5218:	04f6a023          	sw	a5,64(a3)
    521c:	01070733          	add	a4,a4,a6
    5220:	0015d513          	srli	a0,a1,0x1
    5224:	00e57663          	bgeu	a0,a4,5230 <service_frame+0x2a4>
    5228:	0027e793          	ori	a5,a5,2
    522c:	04f6a023          	sw	a5,64(a3)
    5230:	00b67a63          	bgeu	a2,a1,5244 <service_frame+0x2b8>
    5234:	01390733          	add	a4,s2,s3
    5238:	04072783          	lw	a5,64(a4)
    523c:	0047e793          	ori	a5,a5,4
    5240:	04f72023          	sw	a5,64(a4)
    5244:	013907b3          	add	a5,s2,s3
    5248:	0307a703          	lw	a4,48(a5)
    524c:	08e66863          	bltu	a2,a4,52dc <service_frame+0x350>
    5250:	013907b3          	add	a5,s2,s3
    5254:	0007a583          	lw	a1,0(a5)
    5258:	00a00537          	lui	a0,0xa00
    525c:	04050713          	addi	a4,a0,64 # a00040 <__freertos_irq_stack_top+0x9e5520>
    5260:	fff58593          	addi	a1,a1,-1
    5264:	7ff5f593          	andi	a1,a1,2047
    5268:	00859593          	slli	a1,a1,0x8
    526c:	409585b3          	sub	a1,a1,s1
    5270:	00048793          	mv	a5,s1
    5274:	10048613          	addi	a2,s1,256
    5278:	00e585b3          	add	a1,a1,a4
    527c:	0007a683          	lw	a3,0(a5)
    5280:	00f58733          	add	a4,a1,a5
    5284:	00478793          	addi	a5,a5,4
    5288:	00d72023          	sw	a3,0(a4)
    528c:	fef618e3          	bne	a2,a5,527c <service_frame+0x2f0>
    5290:	0330000f          	fence	rw,rw
    5294:	01390933          	add	s2,s2,s3
    5298:	00092783          	lw	a5,0(s2)
    529c:	00f52623          	sw	a5,12(a0)
    52a0:	00042a23          	sw	zero,20(s0)
    52a4:	00042c23          	sw	zero,24(s0)
    52a8:	d7dff06f          	j	5024 <service_frame+0x98>
    52ac:	00379793          	slli	a5,a5,0x3
    52b0:	00f487b3          	add	a5,s1,a5
    52b4:	0007a583          	lw	a1,0(a5)
    52b8:	00052503          	lw	a0,0(a0)
    52bc:	00810613          	addi	a2,sp,8
    52c0:	8e8fc0ef          	jal	ra,13a8 <engine_poll>
    52c4:	00054863          	bltz	a0,52d4 <service_frame+0x348>
    52c8:	d4050ee3          	beqz	a0,5024 <service_frame+0x98>
    52cc:	00812783          	lw	a5,8(sp)
    52d0:	02078263          	beqz	a5,52f4 <service_frame+0x368>
    52d4:	00900513          	li	a0,9
    52d8:	c91ff0ef          	jal	ra,4f68 <stop>
    52dc:	0407a703          	lw	a4,64(a5)
    52e0:	00876713          	ori	a4,a4,8
    52e4:	04e7a023          	sw	a4,64(a5)
    52e8:	f69ff06f          	j	5250 <service_frame+0x2c4>
    52ec:	01063533          	sltu	a0,a2,a6
    52f0:	f05ff06f          	j	51f4 <service_frame+0x268>
    52f4:	02442783          	lw	a5,36(s0)
    52f8:	01042a03          	lw	s4,16(s0)
    52fc:	00078c63          	beqz	a5,5314 <service_frame+0x388>
    5300:	00008937          	lui	s2,0x8
    5304:	000a0793          	mv	a5,s4
    5308:	86890913          	addi	s2,s2,-1944 # 7868 <records>
    530c:	008a1a13          	slli	s4,s4,0x8
    5310:	ccdff06f          	j	4fdc <service_frame+0x50>
    5314:	f8b0c7b7          	lui	a5,0xf8b0c
    5318:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af14d8>
    531c:	00842503          	lw	a0,8(s0)
    5320:	000079b7          	lui	s3,0x7
    5324:	02f42023          	sw	a5,32(s0)
    5328:	72898593          	addi	a1,s3,1832 # 7728 <after>
    532c:	c69fc0ef          	jal	ra,1f94 <platform_snapshot>
    5330:	01c42783          	lw	a5,28(s0)
    5334:	02042603          	lw	a2,32(s0)
    5338:	00008937          	lui	s2,0x8
    533c:	86890913          	addi	s2,s2,-1944 # 7868 <records>
    5340:	008a1a13          	slli	s4,s4,0x8
    5344:	40f60633          	sub	a2,a2,a5
    5348:	014907b3          	add	a5,s2,s4
    534c:	058a0693          	addi	a3,s4,88
    5350:	72898813          	addi	a6,s3,1832
    5354:	02c7a623          	sw	a2,44(a5)
    5358:	000077b7          	lui	a5,0x7
    535c:	73878793          	addi	a5,a5,1848 # 7738 <after+0x10>
    5360:	8f818593          	addi	a1,gp,-1800 # 77c8 <before+0x10>
    5364:	00d906b3          	add	a3,s2,a3
    5368:	09080813          	addi	a6,a6,144
    536c:	0007a703          	lw	a4,0(a5)
    5370:	0005a503          	lw	a0,0(a1)
    5374:	00478793          	addi	a5,a5,4
    5378:	00458593          	addi	a1,a1,4
    537c:	40a70733          	sub	a4,a4,a0
    5380:	00e6a023          	sw	a4,0(a3)
    5384:	00468693          	addi	a3,a3,4
    5388:	fef812e3          	bne	a6,a5,536c <service_frame+0x3e0>
    538c:	014909b3          	add	s3,s2,s4
    5390:	0349a683          	lw	a3,52(s3)
    5394:	0149a583          	lw	a1,20(s3)
    5398:	97818513          	addi	a0,gp,-1672 # 7848 <budget>
    539c:	d0dfc0ef          	jal	ra,20a8 <frame_budget_observe>
    53a0:	01042583          	lw	a1,16(s0)
    53a4:	00042503          	lw	a0,0(s0)
    53a8:	00810613          	addi	a2,sp,8
    53ac:	00359593          	slli	a1,a1,0x3
    53b0:	00b485b3          	add	a1,s1,a1
    53b4:	e04fc0ef          	jal	ra,19b8 <engine_scene_reclaim>
    53b8:	00100793          	li	a5,1
    53bc:	04f51063          	bne	a0,a5,53fc <service_frame+0x470>
    53c0:	00812783          	lw	a5,8(sp)
    53c4:	02079c63          	bnez	a5,53fc <service_frame+0x470>
    53c8:	0149a703          	lw	a4,20(s3)
    53cc:	01042783          	lw	a5,16(s0)
    53d0:	02a42223          	sw	a0,36(s0)
    53d4:	02e42423          	sw	a4,40(s0)
    53d8:	c05ff06f          	j	4fdc <service_frame+0x50>
    53dc:	01000513          	li	a0,16
    53e0:	b89ff0ef          	jal	ra,4f68 <stop>
    53e4:	00c00513          	li	a0,12
    53e8:	b81ff0ef          	jal	ra,4f68 <stop>
    53ec:	00b00513          	li	a0,11
    53f0:	b79ff0ef          	jal	ra,4f68 <stop>
    53f4:	00f00513          	li	a0,15
    53f8:	b71ff0ef          	jal	ra,4f68 <stop>
    53fc:	00a00513          	li	a0,10
    5400:	b69ff0ef          	jal	ra,4f68 <stop>

00005404 <game_run>:
    5404:	ea010113          	addi	sp,sp,-352
    5408:	f80107b7          	lui	a5,0xf8010
    540c:	14112e23          	sw	ra,348(sp)
    5410:	14812c23          	sw	s0,344(sp)
    5414:	14912a23          	sw	s1,340(sp)
    5418:	15212823          	sw	s2,336(sp)
    541c:	15312623          	sw	s3,332(sp)
    5420:	15412423          	sw	s4,328(sp)
    5424:	15512223          	sw	s5,324(sp)
    5428:	15612023          	sw	s6,320(sp)
    542c:	13712e23          	sw	s7,316(sp)
    5430:	13812c23          	sw	s8,312(sp)
    5434:	13912a23          	sw	s9,308(sp)
    5438:	13a12823          	sw	s10,304(sp)
    543c:	13b12623          	sw	s11,300(sp)
    5440:	0ab00713          	li	a4,171
    5444:	00e7a423          	sw	a4,8(a5) # f8010008 <__freertos_irq_stack_top+0xf7ff54e8>
    5448:	00700713          	li	a4,7
    544c:	00e7a623          	sw	a4,12(a5)
    5450:	00200793          	li	a5,2
    5454:	00b7ee63          	bltu	a5,a1,5470 <game_run+0x6c>
    5458:	00050d93          	mv	s11,a0
    545c:	f8102537          	lui	a0,0xf8102
    5460:	00058b93          	mv	s7,a1
    5464:	addfc0ef          	jal	ra,1f40 <platform_init>
    5468:	f8102437          	lui	s0,0xf8102
    546c:	00050663          	beqz	a0,5478 <game_run+0x74>
    5470:	00200513          	li	a0,2
    5474:	af5ff0ef          	jal	ra,4f68 <stop>
    5478:	00842c03          	lw	s8,8(s0) # f8102008 <__freertos_irq_stack_top+0xf80e74e8>
    547c:	120c0863          	beqz	s8,55ac <game_run+0x1a8>
    5480:	00007537          	lui	a0,0x7
    5484:	00300893          	li	a7,3
    5488:	00100813          	li	a6,1
    548c:	04000793          	li	a5,64
    5490:	00100713          	li	a4,1
    5494:	20000693          	li	a3,512
    5498:	000b8613          	mv	a2,s7
    549c:	000d8593          	mv	a1,s11
    54a0:	54450513          	addi	a0,a0,1348 # 7544 <digits+0x124>
    54a4:	00012223          	sw	zero,4(sp)
    54a8:	00012023          	sw	zero,0(sp)
    54ac:	851ff0ef          	jal	ra,4cfc <bsp_printf>
    54b0:	00008a37          	lui	s4,0x8
    54b4:	013535b7          	lui	a1,0x1353
    54b8:	83958593          	addi	a1,a1,-1991 # 1352839 <__freertos_irq_stack_top+0x1337d19>
    54bc:	ad8a0513          	addi	a0,s4,-1320 # 7ad8 <game>
    54c0:	db5fc0ef          	jal	ra,2274 <game_init>
    54c4:	ad8a0713          	addi	a4,s4,-1320
    54c8:	000127b7          	lui	a5,0x12
    54cc:	00f70cb3          	add	s9,a4,a5
    54d0:	00007537          	lui	a0,0x7
    54d4:	3e800793          	li	a5,1000
    54d8:	00100613          	li	a2,1
    54dc:	3e800593          	li	a1,1000
    54e0:	5ac50513          	addi	a0,a0,1452 # 75ac <digits+0x18c>
    54e4:	04fc9223          	sh	a5,68(s9)
    54e8:	00100793          	li	a5,1
    54ec:	04fc8323          	sb	a5,70(s9)
    54f0:	80dff0ef          	jal	ra,4cfc <bsp_printf>
    54f4:	00910637          	lui	a2,0x910
    54f8:	009005b7          	lui	a1,0x900
    54fc:	98c18513          	addi	a0,gp,-1652 # 785c <history>
    5500:	8b8ff0ef          	jal	ra,45b8 <game_visual_init>
    5504:	000d9463          	bnez	s11,550c <game_run+0x108>
    5508:	0e0b9e63          	bnez	s7,5604 <game_run+0x200>
    550c:	000017b7          	lui	a5,0x1
    5510:	b9818a93          	addi	s5,gp,-1128 # 7a68 <scenes>
    5514:	00000d13          	li	s10,0
    5518:	00810b37          	lui	s6,0x810
    551c:	000104b7          	lui	s1,0x10
    5520:	02000993          	li	s3,32
    5524:	00009937          	lui	s2,0x9
    5528:	84178413          	addi	s0,a5,-1983 # 841 <CUSTOM2+0x7e6>
    552c:	00100713          	li	a4,1
    5530:	0000c6b7          	lui	a3,0xc
    5534:	00800637          	lui	a2,0x800
    5538:	008005b7          	lui	a1,0x800
    553c:	000b0513          	mv	a0,s6
    5540:	aecfe0ef          	jal	ra,382c <game_assets_init>
    5544:	14054e63          	bltz	a0,56a0 <game_run+0x29c>
    5548:	00800637          	lui	a2,0x800
    554c:	00c50633          	add	a2,a0,a2
    5550:	40a486b3          	sub	a3,s1,a0
    5554:	00100713          	li	a4,1
    5558:	00060593          	mv	a1,a2
    555c:	000b0513          	mv	a0,s6
    5560:	bd5fd0ef          	jal	ra,3134 <game_hud_assets>
    5564:	12054e63          	bltz	a0,56a0 <game_run+0x29c>
    5568:	080d9063          	bnez	s11,55e8 <game_run+0x1e4>
    556c:	0000c7b7          	lui	a5,0xc
    5570:	400b0693          	addi	a3,s6,1024 # 810400 <__freertos_irq_stack_top+0x7f58e0>
    5574:	012b0733          	add	a4,s6,s2
    5578:	00fb07b3          	add	a5,s6,a5
    557c:	016aa823          	sw	s6,16(s5)
    5580:	013aaa23          	sw	s3,20(s5)
    5584:	00daac23          	sw	a3,24(s5)
    5588:	02eaa023          	sw	a4,32(s5)
    558c:	02faa223          	sw	a5,36(s5)
    5590:	028a9623          	sh	s0,44(s5)
    5594:	020a87a3          	sb	zero,47(s5)
    5598:	00850b37          	lui	s6,0x850
    559c:	030a8a93          	addi	s5,s5,48
    55a0:	000d1a63          	bnez	s10,55b4 <game_run+0x1b0>
    55a4:	00100d13          	li	s10,1
    55a8:	f85ff06f          	j	552c <game_run+0x128>
    55ac:	00300513          	li	a0,3
    55b0:	9b9ff0ef          	jal	ra,4f68 <stop>
    55b4:	0ff0000f          	fence
    55b8:	0000500f          	.word	0x0000500f
    55bc:	0ff0000f          	fence
    55c0:	003c2637          	lui	a2,0x3c2
    55c4:	002005b7          	lui	a1,0x200
    55c8:	f8100537          	lui	a0,0xf8100
    55cc:	aa5fb0ef          	jal	ra,1070 <engine_set_window>
    55d0:	00051863          	bnez	a0,55e0 <game_run+0x1dc>
    55d4:	f8100537          	lui	a0,0xf8100
    55d8:	b11fb0ef          	jal	ra,10e8 <engine_begin_frame>
    55dc:	02050c63          	beqz	a0,5614 <game_run+0x210>
    55e0:	00500513          	li	a0,5
    55e4:	985ff0ef          	jal	ra,4f68 <stop>
    55e8:	ffff87b7          	lui	a5,0xffff8
    55ec:	00378793          	addi	a5,a5,3 # ffff8003 <__freertos_irq_stack_top+0xfffdd4e3>
    55f0:	04fb1723          	sh	a5,78(s6) # 85004e <__freertos_irq_stack_top+0x83552e>
    55f4:	06fb1723          	sh	a5,110(s6)
    55f8:	08fb1723          	sh	a5,142(s6)
    55fc:	0afb1723          	sh	a5,174(s6)
    5600:	f6dff06f          	j	556c <game_run+0x168>
    5604:	ad8a0593          	addi	a1,s4,-1320
    5608:	98c18513          	addi	a0,gp,-1652 # 785c <history>
    560c:	fbdfe0ef          	jal	ra,45c8 <game_visual_capture>
    5610:	efdff06f          	j	550c <game_run+0x108>
    5614:	00001737          	lui	a4,0x1
    5618:	09c10813          	addi	a6,sp,156
    561c:	00040793          	mv	a5,s0
    5620:	a0070713          	addi	a4,a4,-1536 # a00 <CUSTOM2+0x9a5>
    5624:	2d000693          	li	a3,720
    5628:	50000613          	li	a2,1280
    562c:	002005b7          	lui	a1,0x200
    5630:	f8100537          	lui	a0,0xf8100
    5634:	d01fb0ef          	jal	ra,1334 <engine_fill_submit>
    5638:	fa0514e3          	bnez	a0,55e0 <game_run+0x1dc>
    563c:	09c12403          	lw	s0,156(sp)
    5640:	0e810613          	addi	a2,sp,232
    5644:	00040593          	mv	a1,s0
    5648:	f8100537          	lui	a0,0xf8100
    564c:	d5dfb0ef          	jal	ra,13a8 <engine_poll>
    5650:	3e054863          	bltz	a0,5a40 <game_run+0x63c>
    5654:	fe0506e3          	beqz	a0,5640 <game_run+0x23c>
    5658:	0e812783          	lw	a5,232(sp)
    565c:	3e079263          	bnez	a5,5a40 <game_run+0x63c>
    5660:	000016b7          	lui	a3,0x1
    5664:	00000713          	li	a4,0
    5668:	a0068693          	addi	a3,a3,-1536 # a00 <CUSTOM2+0x9a5>
    566c:	00400637          	lui	a2,0x400
    5670:	002005b7          	lui	a1,0x200
    5674:	f8101537          	lui	a0,0xf8101
    5678:	d7dfb0ef          	jal	ra,13f4 <display_configure>
    567c:	f81014b7          	lui	s1,0xf8101
    5680:	00050663          	beqz	a0,568c <game_run+0x288>
    5684:	0240006f          	j	56a8 <game_run+0x2a4>
    5688:	02051463          	bnez	a0,56b0 <game_run+0x2ac>
    568c:	f8101537          	lui	a0,0xf8101
    5690:	e49fb0ef          	jal	ra,14d8 <display_config_poll>
    5694:	fe055ae3          	bgez	a0,5688 <game_run+0x284>
    5698:	00700513          	li	a0,7
    569c:	8cdff0ef          	jal	ra,4f68 <stop>
    56a0:	00400513          	li	a0,4
    56a4:	8c5ff0ef          	jal	ra,4f68 <stop>
    56a8:	00600513          	li	a0,6
    56ac:	8bdff0ef          	jal	ra,4f68 <stop>
    56b0:	00890637          	lui	a2,0x890
    56b4:	008005b7          	lui	a1,0x800
    56b8:	f8100537          	lui	a0,0xf8100
    56bc:	9f1fb0ef          	jal	ra,10ac <engine_set_source_window>
    56c0:	00051e63          	bnez	a0,56dc <game_run+0x2d8>
    56c4:	00100693          	li	a3,1
    56c8:	00100613          	li	a2,1
    56cc:	00100593          	li	a1,1
    56d0:	f8100537          	lui	a0,0xf8100
    56d4:	a3dfb0ef          	jal	ra,1110 <engine_cache_configure>
    56d8:	00050663          	beqz	a0,56e4 <game_run+0x2e0>
    56dc:	00800513          	li	a0,8
    56e0:	889ff0ef          	jal	ra,4f68 <stop>
    56e4:	04000693          	li	a3,64
    56e8:	00804637          	lui	a2,0x804
    56ec:	008005b7          	lui	a1,0x800
    56f0:	f8100537          	lui	a0,0xf8100
    56f4:	a79fb0ef          	jal	ra,116c <engine_cache_policy>
    56f8:	fe0512e3          	bnez	a0,56dc <game_run+0x2d8>
    56fc:	10000713          	li	a4,256
    5700:	00200693          	li	a3,2
    5704:	00400613          	li	a2,4
    5708:	00300593          	li	a1,3
    570c:	f8102537          	lui	a0,0xf8102
    5710:	8e9fc0ef          	jal	ra,1ff8 <platform_schedule>
    5714:	f8102437          	lui	s0,0xf8102
    5718:	fc0512e3          	bnez	a0,56dc <game_run+0x2d8>
    571c:	f8102537          	lui	a0,0xf8102
    5720:	8c9fc0ef          	jal	ra,1fe8 <platform_perf_clear>
    5724:	f8b0c937          	lui	s2,0xf8b0c
    5728:	ff892583          	lw	a1,-8(s2) # f8b0bff8 <__freertos_irq_stack_top+0xf8af14d8>
    572c:	000c0613          	mv	a2,s8
    5730:	0b810513          	addi	a0,sp,184
    5734:	8c5fd0ef          	jal	ra,2ff8 <game_timer_init>
    5738:	ff892583          	lw	a1,-8(s2)
    573c:	000c0613          	mv	a2,s8
    5740:	0d010513          	addi	a0,sp,208
    5744:	8b5fd0ef          	jal	ra,2ff8 <game_timer_init>
    5748:	000e17b7          	lui	a5,0xe1
    574c:	10f12823          	sw	a5,272(sp)
    5750:	0f812a23          	sw	s8,244(sp)
    5754:	0e012c23          	sw	zero,248(sp)
    5758:	0e012e23          	sw	zero,252(sp)
    575c:	10012023          	sw	zero,256(sp)
    5760:	10012223          	sw	zero,260(sp)
    5764:	10012423          	sw	zero,264(sp)
    5768:	10012623          	sw	zero,268(sp)
    576c:	10012a23          	sw	zero,276(sp)
    5770:	10012c23          	sw	zero,280(sp)
    5774:	10012e23          	sw	zero,284(sp)
    5778:	ff892703          	lw	a4,-8(s2)
    577c:	f81007b7          	lui	a5,0xf8100
    5780:	0ef12423          	sw	a5,232(sp)
    5784:	04e12e23          	sw	a4,92(sp)
    5788:	46525737          	lui	a4,0x46525
    578c:	0e912623          	sw	s1,236(sp)
    5790:	0e812823          	sw	s0,240(sp)
    5794:	00a007b7          	lui	a5,0xa00
    5798:	d3770713          	addi	a4,a4,-713 # 46524d37 <__freertos_irq_stack_top+0x4650a217>
    579c:	00e7a023          	sw	a4,0(a5) # a00000 <__freertos_irq_stack_top+0x9e54e0>
    57a0:	10000713          	li	a4,256
    57a4:	00e7a223          	sw	a4,4(a5)
    57a8:	00001737          	lui	a4,0x1
    57ac:	80070713          	addi	a4,a4,-2048 # 800 <CUSTOM2+0x7a5>
    57b0:	00e7a423          	sw	a4,8(a5)
    57b4:	0007a623          	sw	zero,12(a5)
    57b8:	0187a823          	sw	s8,16(a5)
    57bc:	50000713          	li	a4,1280
    57c0:	00e7aa23          	sw	a4,20(a5)
    57c4:	2d000713          	li	a4,720
    57c8:	00e7ac23          	sw	a4,24(a5)
    57cc:	0684a683          	lw	a3,104(s1) # f8101068 <__freertos_irq_stack_top+0xf80e6548>
    57d0:	00c00737          	lui	a4,0xc00
    57d4:	00b00637          	lui	a2,0xb00
    57d8:	00d7ae23          	sw	a3,28(a5)
    57dc:	494e57b7          	lui	a5,0x494e5
    57e0:	03578793          	addi	a5,a5,53 # 494e5035 <__freertos_irq_stack_top+0x494ca515>
    57e4:	00f72023          	sw	a5,0(a4) # c00000 <__freertos_irq_stack_top+0xbe54e0>
    57e8:	013537b7          	lui	a5,0x1353
    57ec:	83978793          	addi	a5,a5,-1991 # 1352839 <__freertos_irq_stack_top+0x1337d19>
    57f0:	00f72223          	sw	a5,4(a4)
    57f4:	000107b7          	lui	a5,0x10
    57f8:	00f72423          	sw	a5,8(a4)
    57fc:	00072623          	sw	zero,12(a4)
    5800:	00072823          	sw	zero,16(a4)
    5804:	03c00793          	li	a5,60
    5808:	00f72a23          	sw	a5,20(a4)
    580c:	00007737          	lui	a4,0x7
    5810:	20000793          	li	a5,512
    5814:	6f870713          	addi	a4,a4,1784 # 76f8 <hud>
    5818:	00f72623          	sw	a5,12(a4)
    581c:	000046b7          	lui	a3,0x4
    5820:	00000793          	li	a5,0
    5824:	00279713          	slli	a4,a5,0x2
    5828:	00c70733          	add	a4,a4,a2
    582c:	00f72023          	sw	a5,0(a4)
    5830:	00178793          	addi	a5,a5,1 # 10001 <__global_pointer$+0x8131>
    5834:	fed798e3          	bne	a5,a3,5824 <game_run+0x420>
    5838:	03c00393          	li	t2,60
    583c:	027c53b3          	divu	t2,s8,t2
    5840:	fff00793          	li	a5,-1
    5844:	02f12e23          	sw	a5,60(sp)
    5848:	00200793          	li	a5,2
    584c:	06f12c23          	sw	a5,120(sp)
    5850:	06f12a23          	sw	a5,116(sp)
    5854:	fff00793          	li	a5,-1
    5858:	06f12823          	sw	a5,112(sp)
    585c:	06f12623          	sw	a5,108(sp)
    5860:	000087b7          	lui	a5,0x8
    5864:	86878793          	addi	a5,a5,-1944 # 7868 <records>
    5868:	02f12823          	sw	a5,48(sp)
    586c:	000057b7          	lui	a5,0x5
    5870:	f8c78793          	addi	a5,a5,-116 # 4f8c <service_frame>
    5874:	08f12423          	sw	a5,136(sp)
    5878:	08012223          	sw	zero,132(sp)
    587c:	04012623          	sw	zero,76(sp)
    5880:	04012423          	sw	zero,72(sp)
    5884:	04012223          	sw	zero,68(sp)
    5888:	04012a23          	sw	zero,84(sp)
    588c:	02012623          	sw	zero,44(sp)
    5890:	00000b13          	li	s6,0
    5894:	00000913          	li	s2,0
    5898:	07812023          	sw	s8,96(sp)
    589c:	00139793          	slli	a5,t2,0x1
    58a0:	06f12423          	sw	a5,104(sp)
    58a4:	06712223          	sw	t2,100(sp)
    58a8:	0e810513          	addi	a0,sp,232
    58ac:	ee0ff0ef          	jal	ra,4f8c <service_frame>
    58b0:	f8b0c7b7          	lui	a5,0xf8b0c
    58b4:	0a010593          	addi	a1,sp,160
    58b8:	f8102537          	lui	a0,0xf8102
    58bc:	ff87a403          	lw	s0,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af14d8>
    58c0:	eacfc0ef          	jal	ra,1f6c <platform_input>
    58c4:	02c12703          	lw	a4,44(sp)
    58c8:	0a412783          	lw	a5,164(sp)
    58cc:	00000613          	li	a2,0
    58d0:	00040593          	mv	a1,s0
    58d4:	00f767b3          	or	a5,a4,a5
    58d8:	02f12623          	sw	a5,44(sp)
    58dc:	05412703          	lw	a4,84(sp)
    58e0:	0a812783          	lw	a5,168(sp)
    58e4:	0b810513          	addi	a0,sp,184
    58e8:	0a012983          	lw	s3,160(sp)
    58ec:	00f767b3          	or	a5,a4,a5
    58f0:	04f12a23          	sw	a5,84(sp)
    58f4:	f24fd0ef          	jal	ra,3018 <game_timer_due>
    58f8:	00100793          	li	a5,1
    58fc:	00ab0b33          	add	s6,s6,a0
    5900:	66fb8e63          	beq	s7,a5,5f7c <game_run+0xb78>
    5904:	00200793          	li	a5,2
    5908:	14fb8063          	beq	s7,a5,5a48 <game_run+0x644>
    590c:	6a0b0463          	beqz	s6,5fb4 <game_run+0xbb0>
    5910:	03a12423          	sw	s10,40(sp)
    5914:	05412483          	lw	s1,84(sp)
    5918:	08412d03          	lw	s10,132(sp)
    591c:	00010ab7          	lui	s5,0x10
    5920:	00c00437          	lui	s0,0xc00
    5924:	00100c13          	li	s8,1
    5928:	0a0b08e3          	beqz	s6,61d8 <game_run+0xdd4>
    592c:	0e810513          	addi	a0,sp,232
    5930:	e5cff0ef          	jal	ra,4f8c <service_frame>
    5934:	00098593          	mv	a1,s3
    5938:	480d9663          	bnez	s11,5dc4 <game_run+0x9c0>
    593c:	6b5d7663          	bgeu	s10,s5,5fe8 <game_run+0xbe4>
    5940:	004d0793          	addi	a5,s10,4
    5944:	00479713          	slli	a4,a5,0x4
    5948:	00470793          	addi	a5,a4,4
    594c:	00e40733          	add	a4,s0,a4
    5950:	01a72023          	sw	s10,0(a4)
    5954:	00f406b3          	add	a3,s0,a5
    5958:	00b6a023          	sw	a1,0(a3) # 4000 <game_export+0x54>
    595c:	02c12683          	lw	a3,44(sp)
    5960:	00478713          	addi	a4,a5,4
    5964:	00e40733          	add	a4,s0,a4
    5968:	00878793          	addi	a5,a5,8
    596c:	00d72023          	sw	a3,0(a4)
    5970:	00f407b3          	add	a5,s0,a5
    5974:	0097a023          	sw	s1,0(a5)
    5978:	0330000f          	fence	rw,rw
    597c:	001d0d13          	addi	s10,s10,1
    5980:	01a42623          	sw	s10,12(s0) # c0000c <__freertos_irq_stack_top+0xbe54ec>
    5984:	02c12603          	lw	a2,44(sp)
    5988:	000057b7          	lui	a5,0x5
    598c:	0ac10713          	addi	a4,sp,172
    5990:	c3c78693          	addi	a3,a5,-964 # 4c3c <now>
    5994:	ad8a0513          	addi	a0,s4,-1320
    5998:	042cc483          	lbu	s1,66(s9)
    599c:	ca9fc0ef          	jal	ra,2644 <game_step_events>
    59a0:	04412703          	lw	a4,68(sp)
    59a4:	0ac12783          	lw	a5,172(sp)
    59a8:	00f707b3          	add	a5,a4,a5
    59ac:	04f12223          	sw	a5,68(sp)
    59b0:	04812703          	lw	a4,72(sp)
    59b4:	0b012783          	lw	a5,176(sp)
    59b8:	00f707b3          	add	a5,a4,a5
    59bc:	04f12423          	sw	a5,72(sp)
    59c0:	04c12703          	lw	a4,76(sp)
    59c4:	0b412783          	lw	a5,180(sp)
    59c8:	00f707b3          	add	a5,a4,a5
    59cc:	04f12623          	sw	a5,76(sp)
    59d0:	000d9663          	bnez	s11,59dc <game_run+0x5d8>
    59d4:	00200793          	li	a5,2
    59d8:	02fb82e3          	beq	s7,a5,61fc <game_run+0xdf8>
    59dc:	f8b0c737          	lui	a4,0xf8b0c
    59e0:	ff872703          	lw	a4,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af14d8>
    59e4:	042cc783          	lbu	a5,66(s9)
    59e8:	04e12e23          	sw	a4,92(sp)
    59ec:	00979a63          	bne	a5,s1,5a00 <game_run+0x5fc>
    59f0:	02c12783          	lw	a5,44(sp)
    59f4:	fffb0b13          	addi	s6,s6,-1
    59f8:	1007f793          	andi	a5,a5,256
    59fc:	02078c63          	beqz	a5,5a34 <game_run+0x630>
    5a00:	05c12483          	lw	s1,92(sp)
    5a04:	00100613          	li	a2,1
    5a08:	0b810513          	addi	a0,sp,184
    5a0c:	00048593          	mv	a1,s1
    5a10:	e08fd0ef          	jal	ra,3018 <game_timer_due>
    5a14:	00100613          	li	a2,1
    5a18:	00048593          	mv	a1,s1
    5a1c:	0d010513          	addi	a0,sp,208
    5a20:	df8fd0ef          	jal	ra,3018 <game_timer_due>
    5a24:	98c18793          	addi	a5,gp,-1652 # 785c <history>
    5a28:	0007a423          	sw	zero,8(a5)
    5a2c:	00000b13          	li	s6,0
    5a30:	00000913          	li	s2,0
    5a34:	00000493          	li	s1,0
    5a38:	02012623          	sw	zero,44(sp)
    5a3c:	eedff06f          	j	5928 <game_run+0x524>
    5a40:	00100513          	li	a0,1
    5a44:	d24ff0ef          	jal	ra,4f68 <stop>
    5a48:	680d8263          	beqz	s11,60cc <game_run+0xcc8>
    5a4c:	ec0b12e3          	bnez	s6,5910 <game_run+0x50c>
    5a50:	0e810513          	addi	a0,sp,232
    5a54:	d38ff0ef          	jal	ra,4f8c <service_frame>
    5a58:	00000b13          	li	s6,0
    5a5c:	008ca403          	lw	s0,8(s9)
    5a60:	06c12703          	lw	a4,108(sp)
    5a64:	11c12783          	lw	a5,284(sp)
    5a68:	02012a23          	sw	zero,52(sp)
    5a6c:	40e40433          	sub	s0,s0,a4
    5a70:	00803433          	snez	s0,s0
    5a74:	00100713          	li	a4,1
    5a78:	64eb8263          	beq	s7,a4,60bc <game_run+0xcb8>
    5a7c:	4e079a63          	bnez	a5,5f70 <game_run+0xb6c>
    5a80:	00041863          	bnez	s0,5a90 <game_run+0x68c>
    5a84:	00200793          	li	a5,2
    5a88:	4efb9463          	bne	s7,a5,5f70 <game_run+0xb6c>
    5a8c:	4e0b0263          	beqz	s6,5f70 <game_run+0xb6c>
    5a90:	0fc12783          	lw	a5,252(sp)
    5a94:	60078c63          	beqz	a5,60ac <game_run+0xca8>
    5a98:	0f812783          	lw	a5,248(sp)
    5a9c:	0017c793          	xori	a5,a5,1
    5aa0:	04f12023          	sw	a5,64(sp)
    5aa4:	04012703          	lw	a4,64(sp)
    5aa8:	03012783          	lw	a5,48(sp)
    5aac:	00871493          	slli	s1,a4,0x8
    5ab0:	009787b3          	add	a5,a5,s1
    5ab4:	10e12c23          	sw	a4,280(sp)
    5ab8:	10078713          	addi	a4,a5,256
    5abc:	0007a023          	sw	zero,0(a5)
    5ac0:	00478793          	addi	a5,a5,4
    5ac4:	fef71ce3          	bne	a4,a5,5abc <game_run+0x6b8>
    5ac8:	04012703          	lw	a4,64(sp)
    5acc:	03000793          	li	a5,48
    5ad0:	f8b0c937          	lui	s2,0xf8b0c
    5ad4:	02f707b3          	mul	a5,a4,a5
    5ad8:	ff892703          	lw	a4,-8(s2) # f8b0bff8 <__freertos_irq_stack_top+0xf8af14d8>
    5adc:	04e12c23          	sw	a4,88(sp)
    5ae0:	b9818713          	addi	a4,gp,-1128 # 7a68 <scenes>
    5ae4:	00f707b3          	add	a5,a4,a5
    5ae8:	0187aa83          	lw	s5,24(a5)
    5aec:	0107a783          	lw	a5,16(a5)
    5af0:	000a8713          	mv	a4,s5
    5af4:	02f12423          	sw	a5,40(sp)
    5af8:	4e0d8c63          	beqz	s11,5ff0 <game_run+0xbec>
    5afc:	008ca683          	lw	a3,8(s9)
    5b00:	00300593          	li	a1,3
    5b04:	00010637          	lui	a2,0x10
    5b08:	02b685b3          	mul	a1,a3,a1
    5b0c:	00000c13          	li	s8,0
    5b10:	00169693          	slli	a3,a3,0x1
    5b14:	02500f13          	li	t5,37
    5b18:	3b000e93          	li	t4,944
    5b1c:	03d00e13          	li	t3,61
    5b20:	2c000893          	li	a7,704
    5b24:	fff60613          	addi	a2,a2,-1 # ffff <__global_pointer$+0x812f>
    5b28:	08000813          	li	a6,128
    5b2c:	20000513          	li	a0,512
    5b30:	003c7313          	andi	t1,s8,3
    5b34:	00230313          	addi	t1,t1,2
    5b38:	00671223          	sh	t1,4(a4)
    5b3c:	03ec07b3          	mul	a5,s8,t5
    5b40:	01872423          	sw	s8,8(a4)
    5b44:	01872623          	sw	s8,12(a4)
    5b48:	01071323          	sh	a6,6(a4)
    5b4c:	01070713          	addi	a4,a4,16
    5b50:	03cc0333          	mul	t1,s8,t3
    5b54:	00b787b3          	add	a5,a5,a1
    5b58:	001c0c13          	addi	s8,s8,1
    5b5c:	00d30333          	add	t1,t1,a3
    5b60:	03d7f7b3          	remu	a5,a5,t4
    5b64:	03137333          	remu	t1,t1,a7
    5b68:	00c7f7b3          	and	a5,a5,a2
    5b6c:	01031313          	slli	t1,t1,0x10
    5b70:	0067e7b3          	or	a5,a5,t1
    5b74:	fef72823          	sw	a5,-16(a4)
    5b78:	faac1ce3          	bne	s8,a0,5b30 <game_run+0x72c>
    5b7c:	000027b7          	lui	a5,0x2
    5b80:	01400737          	lui	a4,0x1400
    5b84:	00fa87b3          	add	a5,s5,a5
    5b88:	3e870713          	addi	a4,a4,1000 # 14003e8 <__freertos_irq_stack_top+0x13e58c8>
    5b8c:	00e7a023          	sw	a4,0(a5) # 2000 <platform_schedule+0x8>
    5b90:	00ff0737          	lui	a4,0xff0
    5b94:	01970713          	addi	a4,a4,25 # ff0019 <__freertos_irq_stack_top+0xfd54f9>
    5b98:	00e7a223          	sw	a4,4(a5)
    5b9c:	03012703          	lw	a4,48(sp)
    5ba0:	044cd883          	lhu	a7,68(s9)
    5ba4:	0187a423          	sw	s8,8(a5)
    5ba8:	00970833          	add	a6,a4,s1
    5bac:	ff000737          	lui	a4,0xff000
    5bb0:	06170713          	addi	a4,a4,97 # ff000061 <__freertos_irq_stack_top+0xfefe5541>
    5bb4:	00e7a623          	sw	a4,12(a5)
    5bb8:	000017b7          	lui	a5,0x1
    5bbc:	87278693          	addi	a3,a5,-1934 # 872 <CUSTOM2+0x817>
    5bc0:	000077b7          	lui	a5,0x7
    5bc4:	6f878513          	addi	a0,a5,1784 # 76f8 <hud>
    5bc8:	00100713          	li	a4,1
    5bcc:	6f878793          	addi	a5,a5,1784
    5bd0:	20100613          	li	a2,513
    5bd4:	000a8593          	mv	a1,s5
    5bd8:	0187a623          	sw	s8,12(a5)
    5bdc:	0f882423          	sw	s8,232(a6)
    5be0:	0f182623          	sw	a7,236(a6)
    5be4:	9f5fd0ef          	jal	ra,35d8 <game_hud_export>
    5be8:	00050993          	mv	s3,a0
    5bec:	70054e63          	bltz	a0,6308 <game_run+0xf04>
    5bf0:	f8b0c7b7          	lui	a5,0xf8b0c
    5bf4:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af14d8>
    5bf8:	05812703          	lw	a4,88(sp)
    5bfc:	00300593          	li	a1,3
    5c00:	08f12023          	sw	a5,128(sp)
    5c04:	40e78633          	sub	a2,a5,a4
    5c08:	05812783          	lw	a5,88(sp)
    5c0c:	05c12703          	lw	a4,92(sp)
    5c10:	98c18913          	addi	s2,gp,-1652 # 785c <history>
    5c14:	40e78733          	sub	a4,a5,a4
    5c18:	00471793          	slli	a5,a4,0x4
    5c1c:	40e78833          	sub	a6,a5,a4
    5c20:	01c75693          	srli	a3,a4,0x1c
    5c24:	06e12e23          	sw	a4,124(sp)
    5c28:	0107b733          	sltu	a4,a5,a6
    5c2c:	03012783          	lw	a5,48(sp)
    5c30:	00892503          	lw	a0,8(s2)
    5c34:	40e68733          	sub	a4,a3,a4
    5c38:	009787b3          	add	a5,a5,s1
    5c3c:	00e85693          	srli	a3,a6,0xe
    5c40:	01271713          	slli	a4,a4,0x12
    5c44:	0ec7a823          	sw	a2,240(a5)
    5c48:	00b7a423          	sw	a1,8(a5)
    5c4c:	00200793          	li	a5,2
    5c50:	00e6e733          	or	a4,a3,a4
    5c54:	01281813          	slli	a6,a6,0x12
    5c58:	52f50a63          	beq	a0,a5,618c <game_run+0xd88>
    5c5c:	06012603          	lw	a2,96(sp)
    5c60:	00000693          	li	a3,0
    5c64:	00080513          	mv	a0,a6
    5c68:	00070593          	mv	a1,a4
    5c6c:	3a9000ef          	jal	ra,6814 <__udivdi3>
    5c70:	00050793          	mv	a5,a0
    5c74:	16059c63          	bnez	a1,5dec <game_run+0x9e8>
    5c78:	00010737          	lui	a4,0x10
    5c7c:	16a76863          	bltu	a4,a0,5dec <game_run+0x9e8>
    5c80:	02812503          	lw	a0,40(sp)
    5c84:	00098613          	mv	a2,s3
    5c88:	000a8593          	mv	a1,s5
    5c8c:	04f12823          	sw	a5,80(sp)
    5c90:	fb9fe0ef          	jal	ra,4c48 <work_size>
    5c94:	00100793          	li	a5,1
    5c98:	02a12c23          	sw	a0,56(sp)
    5c9c:	5efb8463          	beq	s7,a5,6284 <game_run+0xe80>
    5ca0:	00200793          	li	a5,2
    5ca4:	3efb9e63          	bne	s7,a5,60a0 <game_run+0xc9c>
    5ca8:	3e0b0c63          	beqz	s6,60a0 <game_run+0xc9c>
    5cac:	06812783          	lw	a5,104(sp)
    5cb0:	07c12703          	lw	a4,124(sp)
    5cb4:	3ee7e663          	bltu	a5,a4,60a0 <game_run+0xc9c>
    5cb8:	008ca783          	lw	a5,8(s9)
    5cbc:	03c12703          	lw	a4,60(sp)
    5cc0:	3ee78063          	beq	a5,a4,60a0 <game_run+0xc9c>
    5cc4:	06412603          	lw	a2,100(sp)
    5cc8:	03812583          	lw	a1,56(sp)
    5ccc:	97818513          	addi	a0,gp,-1672 # 7848 <budget>
    5cd0:	d3cfc0ef          	jal	ra,220c <frame_budget_fits>
    5cd4:	00a03733          	snez	a4,a0
    5cd8:	00000793          	li	a5,0
    5cdc:	03412683          	lw	a3,52(sp)
    5ce0:	00068663          	beqz	a3,5cec <game_run+0x8e8>
    5ce4:	008ca683          	lw	a3,8(s9)
    5ce8:	02d12e23          	sw	a3,60(sp)
    5cec:	000d9863          	bnez	s11,5cfc <game_run+0x8f8>
    5cf0:	00892603          	lw	a2,8(s2)
    5cf4:	00200693          	li	a3,2
    5cf8:	0ed60e63          	beq	a2,a3,5df4 <game_run+0x9f0>
    5cfc:	00041a63          	bnez	s0,5d10 <game_run+0x90c>
    5d00:	03012783          	lw	a5,48(sp)
    5d04:	009787b3          	add	a5,a5,s1
    5d08:	0087a903          	lw	s2,8(a5)
    5d0c:	b8090ee3          	beqz	s2,58a8 <game_run+0x4a4>
    5d10:	04012783          	lw	a5,64(sp)
    5d14:	03000593          	li	a1,48
    5d18:	02b785b3          	mul	a1,a5,a1
    5d1c:	b9818513          	addi	a0,gp,-1128 # 7a68 <scenes>
    5d20:	f8b0ce37          	lui	t3,0xf8b0c
    5d24:	b9818313          	addi	t1,gp,-1128 # 7a68 <scenes>
    5d28:	000a8613          	mv	a2,s5
    5d2c:	03012783          	lw	a5,48(sp)
    5d30:	0f000893          	li	a7,240
    5d34:	50000713          	li	a4,1280
    5d38:	00978c33          	add	s8,a5,s1
    5d3c:	00098693          	mv	a3,s3
    5d40:	00b50433          	add	s0,a0,a1
    5d44:	01342e23          	sw	s3,28(s0)
    5d48:	02858513          	addi	a0,a1,40 # 800028 <__freertos_irq_stack_top+0x7e5508>
    5d4c:	ff8e2a83          	lw	s5,-8(t3) # f8b0bff8 <__freertos_irq_stack_top+0xf8af14d8>
    5d50:	00a30533          	add	a0,t1,a0
    5d54:	08012303          	lw	t1,128(sp)
    5d58:	02442f03          	lw	t5,36(s0)
    5d5c:	02042803          	lw	a6,32(s0)
    5d60:	01442583          	lw	a1,20(s0)
    5d64:	00a12823          	sw	a0,16(sp)
    5d68:	00001537          	lui	a0,0x1
    5d6c:	406a8eb3          	sub	t4,s5,t1
    5d70:	1d450513          	addi	a0,a0,468 # 11d4 <engine_cache_policy+0x68>
    5d74:	0e810313          	addi	t1,sp,232
    5d78:	00612c23          	sw	t1,24(sp)
    5d7c:	00a12623          	sw	a0,12(sp)
    5d80:	08812303          	lw	t1,136(sp)
    5d84:	00d20537          	lui	a0,0xd20
    5d88:	00a12423          	sw	a0,8(sp)
    5d8c:	00008537          	lui	a0,0x8
    5d90:	00a12223          	sw	a0,4(sp)
    5d94:	02812503          	lw	a0,40(sp)
    5d98:	00612a23          	sw	t1,20(sp)
    5d9c:	01e12023          	sw	t5,0(sp)
    5da0:	2d000793          	li	a5,720
    5da4:	0fdc2a23          	sw	t4,244(s8)
    5da8:	c7dfb0ef          	jal	ra,1a24 <engine_build_tiles>
    5dac:	00450913          	addi	s2,a0,4 # 8004 <__global_pointer$+0x134>
    5db0:	ffb97913          	andi	s2,s2,-5
    5db4:	f8b0ce37          	lui	t3,0xf8b0c
    5db8:	0c090c63          	beqz	s2,5e90 <game_run+0xa8c>
    5dbc:	00e00513          	li	a0,14
    5dc0:	9a8ff0ef          	jal	ra,4f68 <stop>
    5dc4:	008ca503          	lw	a0,8(s9)
    5dc8:	9f1fd0ef          	jal	ra,37b8 <game_demo_input>
    5dcc:	010ca783          	lw	a5,16(s9)
    5dd0:	fff54713          	not	a4,a0
    5dd4:	00050593          	mv	a1,a0
    5dd8:	fff7c693          	not	a3,a5
    5ddc:	00a6f6b3          	and	a3,a3,a0
    5de0:	02d12623          	sw	a3,44(sp)
    5de4:	00f774b3          	and	s1,a4,a5
    5de8:	b55ff06f          	j	593c <game_run+0x538>
    5dec:	000107b7          	lui	a5,0x10
    5df0:	e91ff06f          	j	5c80 <game_run+0x87c>
    5df4:	00f767b3          	or	a5,a4,a5
    5df8:	f00782e3          	beqz	a5,5cfc <game_run+0x8f8>
    5dfc:	00070663          	beqz	a4,5e08 <game_run+0xa04>
    5e00:	008ca783          	lw	a5,8(s9)
    5e04:	02f12e23          	sw	a5,60(sp)
    5e08:	05012803          	lw	a6,80(sp)
    5e0c:	02812603          	lw	a2,40(sp)
    5e10:	0ac10793          	addi	a5,sp,172
    5e14:	00f12023          	sw	a5,0(sp)
    5e18:	00100893          	li	a7,1
    5e1c:	000b8793          	mv	a5,s7
    5e20:	00098713          	mv	a4,s3
    5e24:	000a8693          	mv	a3,s5
    5e28:	ad8a0593          	addi	a1,s4,-1320
    5e2c:	98c18513          	addi	a0,gp,-1652 # 785c <history>
    5e30:	855fe0ef          	jal	ra,4684 <game_visual_apply>
    5e34:	ec0514e3          	bnez	a0,5cfc <game_run+0x8f8>
    5e38:	0ac12703          	lw	a4,172(sp)
    5e3c:	ec0700e3          	beqz	a4,5cfc <game_run+0x8f8>
    5e40:	03012783          	lw	a5,48(sp)
    5e44:	009787b3          	add	a5,a5,s1
    5e48:	04e7a223          	sw	a4,68(a5) # 10044 <__global_pointer$+0x8174>
    5e4c:	0b012703          	lw	a4,176(sp)
    5e50:	0177a423          	sw	s7,8(a5)
    5e54:	04e7a423          	sw	a4,72(a5)
    5e58:	00200793          	li	a5,2
    5e5c:	00fb9663          	bne	s7,a5,5e68 <game_run+0xa64>
    5e60:	008ca783          	lw	a5,8(s9)
    5e64:	02f12e23          	sw	a5,60(sp)
    5e68:	02812503          	lw	a0,40(sp)
    5e6c:	004c1793          	slli	a5,s8,0x4
    5e70:	00fa87b3          	add	a5,s5,a5
    5e74:	016b8713          	addi	a4,s7,22
    5e78:	00e79223          	sh	a4,4(a5)
    5e7c:	00098613          	mv	a2,s3
    5e80:	000a8593          	mv	a1,s5
    5e84:	dc5fe0ef          	jal	ra,4c48 <work_size>
    5e88:	02a12c23          	sw	a0,56(sp)
    5e8c:	e71ff06f          	j	5cfc <game_run+0x8f8>
    5e90:	00153793          	seqz	a5,a0
    5e94:	02f40723          	sb	a5,46(s0)
    5e98:	ff8e2783          	lw	a5,-8(t3) # f8b0bff8 <__freertos_irq_stack_top+0xf8af14d8>
    5e9c:	415787b3          	sub	a5,a5,s5
    5ea0:	0efc2c23          	sw	a5,248(s8)
    5ea4:	2e0d8063          	beqz	s11,6184 <game_run+0xd80>
    5ea8:	008ca703          	lw	a4,8(s9)
    5eac:	04012683          	lw	a3,64(sp)
    5eb0:	03000793          	li	a5,48
    5eb4:	03812583          	lw	a1,56(sp)
    5eb8:	02f687b3          	mul	a5,a3,a5
    5ebc:	03012683          	lw	a3,48(sp)
    5ec0:	f8b0c437          	lui	s0,0xf8b0c
    5ec4:	009684b3          	add	s1,a3,s1
    5ec8:	00e4a223          	sw	a4,4(s1)
    5ecc:	04412703          	lw	a4,68(sp)
    5ed0:	0134a623          	sw	s3,12(s1)
    5ed4:	00b4aa23          	sw	a1,20(s1)
    5ed8:	00e4ac23          	sw	a4,24(s1)
    5edc:	04812703          	lw	a4,72(sp)
    5ee0:	00e4ae23          	sw	a4,28(s1)
    5ee4:	04c12703          	lw	a4,76(sp)
    5ee8:	02e4a023          	sw	a4,32(s1)
    5eec:	b9818713          	addi	a4,gp,-1128 # 7a68 <scenes>
    5ef0:	00f707b3          	add	a5,a4,a5
    5ef4:	0287a783          	lw	a5,40(a5)
    5ef8:	97818513          	addi	a0,gp,-1672 # 7848 <budget>
    5efc:	06412703          	lw	a4,100(sp)
    5f00:	00f4a823          	sw	a5,16(s1)
    5f04:	ff842783          	lw	a5,-8(s0) # f8b0bff8 <__freertos_irq_stack_top+0xf8af14d8>
    5f08:	02e4ac23          	sw	a4,56(s1)
    5f0c:	05812703          	lw	a4,88(sp)
    5f10:	40e787b3          	sub	a5,a5,a4
    5f14:	02f4a223          	sw	a5,36(s1)
    5f18:	934fc0ef          	jal	ra,204c <frame_budget_predict>
    5f1c:	008ca783          	lw	a5,8(s9)
    5f20:	02a4aa23          	sw	a0,52(s1)
    5f24:	ff842703          	lw	a4,-8(s0)
    5f28:	06f12623          	sw	a5,108(sp)
    5f2c:	00cca783          	lw	a5,12(s9)
    5f30:	06f12823          	sw	a5,112(sp)
    5f34:	042cc783          	lbu	a5,66(s9)
    5f38:	06f12a23          	sw	a5,116(sp)
    5f3c:	043cc783          	lbu	a5,67(s9)
    5f40:	06f12c23          	sw	a5,120(sp)
    5f44:	0ff0000f          	fence
    5f48:	0000500f          	.word	0x0000500f
    5f4c:	0ff0000f          	fence
    5f50:	ff842783          	lw	a5,-8(s0)
    5f54:	00100693          	li	a3,1
    5f58:	10d12e23          	sw	a3,284(sp)
    5f5c:	40e787b3          	sub	a5,a5,a4
    5f60:	0ef4ae23          	sw	a5,252(s1)
    5f64:	04012623          	sw	zero,76(sp)
    5f68:	04012423          	sw	zero,72(sp)
    5f6c:	04012223          	sw	zero,68(sp)
    5f70:	0e810513          	addi	a0,sp,232
    5f74:	818ff0ef          	jal	ra,4f8c <service_frame>
    5f78:	931ff06f          	j	58a8 <game_run+0x4a4>
    5f7c:	00000613          	li	a2,0
    5f80:	00040593          	mv	a1,s0
    5f84:	0d010513          	addi	a0,sp,208
    5f88:	890fd0ef          	jal	ra,3018 <game_timer_due>
    5f8c:	00050463          	beqz	a0,5f94 <game_run+0xb90>
    5f90:	00100913          	li	s2,1
    5f94:	976beee3          	bltu	s7,s6,5910 <game_run+0x50c>
    5f98:	040ca703          	lw	a4,64(s9)
    5f9c:	000107b7          	lui	a5,0x10
    5fa0:	96f776e3          	bgeu	a4,a5,590c <game_run+0x508>
    5fa4:	02c12783          	lw	a5,44(sp)
    5fa8:	1807f793          	andi	a5,a5,384
    5fac:	960790e3          	bnez	a5,590c <game_run+0x508>
    5fb0:	01603b33          	snez	s6,s6
    5fb4:	0e810513          	addi	a0,sp,232
    5fb8:	fd5fe0ef          	jal	ra,4f8c <service_frame>
    5fbc:	aa0d90e3          	bnez	s11,5a5c <game_run+0x658>
    5fc0:	02012a23          	sw	zero,52(sp)
    5fc4:	00cca703          	lw	a4,12(s9)
    5fc8:	07012683          	lw	a3,112(sp)
    5fcc:	11c12783          	lw	a5,284(sp)
    5fd0:	0ad70863          	beq	a4,a3,6080 <game_run+0xc7c>
    5fd4:	00100713          	li	a4,1
    5fd8:	08eb8c63          	beq	s7,a4,6070 <game_run+0xc6c>
    5fdc:	000d0413          	mv	s0,s10
    5fe0:	aa0788e3          	beqz	a5,5a90 <game_run+0x68c>
    5fe4:	f8dff06f          	j	5f70 <game_run+0xb6c>
    5fe8:	01842823          	sw	s8,16(s0)
    5fec:	999ff06f          	j	5984 <game_run+0x580>
    5ff0:	02812583          	lw	a1,40(sp)
    5ff4:	000019b7          	lui	s3,0x1
    5ff8:	000a8613          	mv	a2,s5
    5ffc:	00100713          	li	a4,1
    6000:	83098693          	addi	a3,s3,-2000 # 830 <CUSTOM2+0x7d5>
    6004:	ad8a0513          	addi	a0,s4,-1320
    6008:	fa5fd0ef          	jal	ra,3fac <game_export>
    600c:	00050613          	mv	a2,a0
    6010:	2e054c63          	bltz	a0,6308 <game_run+0xf04>
    6014:	03012783          	lw	a5,48(sp)
    6018:	034cd803          	lhu	a6,52(s9)
    601c:	044cd883          	lhu	a7,68(s9)
    6020:	00007337          	lui	t1,0x7
    6024:	009787b3          	add	a5,a5,s1
    6028:	87298693          	addi	a3,s3,-1934
    602c:	6f830513          	addi	a0,t1,1784 # 76f8 <hud>
    6030:	00100713          	li	a4,1
    6034:	6f830313          	addi	t1,t1,1784
    6038:	000a8593          	mv	a1,s5
    603c:	fff60c13          	addi	s8,a2,-1
    6040:	01032623          	sw	a6,12(t1)
    6044:	0f07a423          	sw	a6,232(a5) # 100e8 <__global_pointer$+0x8218>
    6048:	0f17a623          	sw	a7,236(a5)
    604c:	d8cfd0ef          	jal	ra,35d8 <game_hud_export>
    6050:	00050993          	mv	s3,a0
    6054:	2a054a63          	bltz	a0,6308 <game_run+0xf04>
    6058:	ff892783          	lw	a5,-8(s2)
    605c:	05812703          	lw	a4,88(sp)
    6060:	00000593          	li	a1,0
    6064:	08f12023          	sw	a5,128(sp)
    6068:	40e78633          	sub	a2,a5,a4
    606c:	b9dff06f          	j	5c08 <game_run+0x804>
    6070:	0c091663          	bnez	s2,613c <game_run+0xd38>
    6074:	00100413          	li	s0,1
    6078:	a0078ce3          	beqz	a5,5a90 <game_run+0x68c>
    607c:	ef5ff06f          	j	5f70 <game_run+0xb6c>
    6080:	042cc703          	lbu	a4,66(s9)
    6084:	07412683          	lw	a3,116(sp)
    6088:	f4d716e3          	bne	a4,a3,5fd4 <game_run+0xbd0>
    608c:	043cc403          	lbu	s0,67(s9)
    6090:	07812703          	lw	a4,120(sp)
    6094:	40e40433          	sub	s0,s0,a4
    6098:	00803433          	snez	s0,s0
    609c:	9d9ff06f          	j	5a74 <game_run+0x670>
    60a0:	00000793          	li	a5,0
    60a4:	00000713          	li	a4,0
    60a8:	c35ff06f          	j	5cdc <game_run+0x8d8>
    60ac:	11412783          	lw	a5,276(sp)
    60b0:	0017f793          	andi	a5,a5,1
    60b4:	04f12023          	sw	a5,64(sp)
    60b8:	9edff06f          	j	5aa4 <game_run+0x6a0>
    60bc:	08091263          	bnez	s2,6140 <game_run+0xd3c>
    60c0:	ea0798e3          	bnez	a5,5f70 <game_run+0xb6c>
    60c4:	ea0406e3          	beqz	s0,5f70 <game_run+0xb6c>
    60c8:	9c9ff06f          	j	5a90 <game_run+0x68c>
    60cc:	0fc12783          	lw	a5,252(sp)
    60d0:	0a079463          	bnez	a5,6178 <game_run+0xd74>
    60d4:	11c12783          	lw	a5,284(sp)
    60d8:	0a079063          	bnez	a5,6178 <game_run+0xd74>
    60dc:	200b0e63          	beqz	s6,62f8 <game_run+0xef4>
    60e0:	98c18793          	addi	a5,gp,-1652 # 785c <history>
    60e4:	0087a783          	lw	a5,8(a5)
    60e8:	837794e3          	bne	a5,s7,5910 <game_run+0x50c>
    60ec:	040ca703          	lw	a4,64(s9)
    60f0:	000107b7          	lui	a5,0x10
    60f4:	80f77ee3          	bgeu	a4,a5,5910 <game_run+0x50c>
    60f8:	008ca783          	lw	a5,8(s9)
    60fc:	03c12703          	lw	a4,60(sp)
    6100:	80e788e3          	beq	a5,a4,5910 <game_run+0x50c>
    6104:	05c12783          	lw	a5,92(sp)
    6108:	40f40433          	sub	s0,s0,a5
    610c:	06812783          	lw	a5,104(sp)
    6110:	8087e0e3          	bltu	a5,s0,5910 <game_run+0x50c>
    6114:	11012583          	lw	a1,272(sp)
    6118:	06412603          	lw	a2,100(sp)
    611c:	97818513          	addi	a0,gp,-1672 # 7848 <budget>
    6120:	8ecfc0ef          	jal	ra,220c <frame_budget_fits>
    6124:	fe050663          	beqz	a0,5910 <game_run+0x50c>
    6128:	00100793          	li	a5,1
    612c:	02f12a23          	sw	a5,52(sp)
    6130:	0e810513          	addi	a0,sp,232
    6134:	e59fe0ef          	jal	ra,4f8c <service_frame>
    6138:	e8dff06f          	j	5fc4 <game_run+0xbc0>
    613c:	00090413          	mv	s0,s2
    6140:	98c18713          	addi	a4,gp,-1652 # 785c <history>
    6144:	00872683          	lw	a3,8(a4) # 10008 <__global_pointer$+0x8138>
    6148:	00200713          	li	a4,2
    614c:	00e68a63          	beq	a3,a4,6160 <game_run+0xd5c>
    6150:	00079463          	bnez	a5,6158 <game_run+0xd54>
    6154:	92041ee3          	bnez	s0,5a90 <game_run+0x68c>
    6158:	000d0913          	mv	s2,s10
    615c:	e15ff06f          	j	5f70 <game_run+0xb6c>
    6160:	040ca683          	lw	a3,64(s9)
    6164:	00010737          	lui	a4,0x10
    6168:	fee6f4e3          	bgeu	a3,a4,6150 <game_run+0xd4c>
    616c:	920782e3          	beqz	a5,5a90 <game_run+0x68c>
    6170:	000d0913          	mv	s2,s10
    6174:	dfdff06f          	j	5f70 <game_run+0xb6c>
    6178:	f80b1c63          	bnez	s6,5910 <game_run+0x50c>
    617c:	02012a23          	sw	zero,52(sp)
    6180:	fb1ff06f          	j	6130 <game_run+0xd2c>
    6184:	00cca703          	lw	a4,12(s9)
    6188:	d25ff06f          	j	5eac <game_run+0xaa8>
    618c:	00100793          	li	a5,1
    6190:	06fb8e63          	beq	s7,a5,620c <game_run+0xe08>
    6194:	06012603          	lw	a2,96(sp)
    6198:	00000693          	li	a3,0
    619c:	00080513          	mv	a0,a6
    61a0:	00070593          	mv	a1,a4
    61a4:	670000ef          	jal	ra,6814 <__udivdi3>
    61a8:	00050793          	mv	a5,a0
    61ac:	00059663          	bnez	a1,61b8 <game_run+0xdb4>
    61b0:	00010737          	lui	a4,0x10
    61b4:	00a77463          	bgeu	a4,a0,61bc <game_run+0xdb8>
    61b8:	000107b7          	lui	a5,0x10
    61bc:	02812503          	lw	a0,40(sp)
    61c0:	00098613          	mv	a2,s3
    61c4:	000a8593          	mv	a1,s5
    61c8:	04f12823          	sw	a5,80(sp)
    61cc:	a7dfe0ef          	jal	ra,4c48 <work_size>
    61d0:	02a12c23          	sw	a0,56(sp)
    61d4:	acdff06f          	j	5ca0 <game_run+0x89c>
    61d8:	09a12223          	sw	s10,132(sp)
    61dc:	04912a23          	sw	s1,84(sp)
    61e0:	02812d03          	lw	s10,40(sp)
    61e4:	860d96e3          	bnez	s11,5a50 <game_run+0x64c>
    61e8:	00100793          	li	a5,1
    61ec:	0afb8a63          	beq	s7,a5,62a0 <game_run+0xe9c>
    61f0:	02012a23          	sw	zero,52(sp)
    61f4:	00000b13          	li	s6,0
    61f8:	f39ff06f          	j	6130 <game_run+0xd2c>
    61fc:	ad8a0593          	addi	a1,s4,-1320
    6200:	98c18513          	addi	a0,gp,-1652 # 785c <history>
    6204:	bc4fe0ef          	jal	ra,45c8 <game_visual_capture>
    6208:	fd4ff06f          	j	59dc <game_run+0x5d8>
    620c:	00492783          	lw	a5,4(s2)
    6210:	00092683          	lw	a3,0(s2)
    6214:	0047a783          	lw	a5,4(a5) # 10004 <__global_pointer$+0x8134>
    6218:	0046a683          	lw	a3,4(a3)
    621c:	40d787b3          	sub	a5,a5,a3
    6220:	08a79863          	bne	a5,a0,62b0 <game_run+0xeac>
    6224:	02812503          	lw	a0,40(sp)
    6228:	00098613          	mv	a2,s3
    622c:	000a8593          	mv	a1,s5
    6230:	08e12623          	sw	a4,140(sp)
    6234:	03012c23          	sw	a6,56(sp)
    6238:	04f12823          	sw	a5,80(sp)
    623c:	a0dfe0ef          	jal	ra,4c48 <work_size>
    6240:	06012783          	lw	a5,96(sp)
    6244:	03812803          	lw	a6,56(sp)
    6248:	08c12703          	lw	a4,140(sp)
    624c:	00050893          	mv	a7,a0
    6250:	00179613          	slli	a2,a5,0x1
    6254:	01f7d693          	srli	a3,a5,0x1f
    6258:	00070593          	mv	a1,a4
    625c:	00080513          	mv	a0,a6
    6260:	03112c23          	sw	a7,56(sp)
    6264:	5b0000ef          	jal	ra,6814 <__udivdi3>
    6268:	05012783          	lw	a5,80(sp)
    626c:	00050713          	mv	a4,a0
    6270:	00059663          	bnez	a1,627c <game_run+0xe78>
    6274:	000106b7          	lui	a3,0x10
    6278:	00a6f463          	bgeu	a3,a0,6280 <game_run+0xe7c>
    627c:	00010737          	lui	a4,0x10
    6280:	04e12823          	sw	a4,80(sp)
    6284:	06412703          	lw	a4,100(sp)
    6288:	07c12683          	lw	a3,124(sp)
    628c:	02f707b3          	mul	a5,a4,a5
    6290:	00000713          	li	a4,0
    6294:	00d7b7b3          	sltu	a5,a5,a3
    6298:	0017c793          	xori	a5,a5,1
    629c:	a41ff06f          	j	5cdc <game_run+0x8d8>
    62a0:	ad8a0593          	addi	a1,s4,-1320
    62a4:	98c18513          	addi	a0,gp,-1652 # 785c <history>
    62a8:	b20fe0ef          	jal	ra,45c8 <game_visual_capture>
    62ac:	f45ff06f          	j	61f0 <game_run+0xdec>
    62b0:	06012603          	lw	a2,96(sp)
    62b4:	00000693          	li	a3,0
    62b8:	00080513          	mv	a0,a6
    62bc:	00070593          	mv	a1,a4
    62c0:	554000ef          	jal	ra,6814 <__udivdi3>
    62c4:	00050793          	mv	a5,a0
    62c8:	00059663          	bnez	a1,62d4 <game_run+0xed0>
    62cc:	00010737          	lui	a4,0x10
    62d0:	00a77463          	bgeu	a4,a0,62d8 <game_run+0xed4>
    62d4:	000107b7          	lui	a5,0x10
    62d8:	02812503          	lw	a0,40(sp)
    62dc:	00098613          	mv	a2,s3
    62e0:	000a8593          	mv	a1,s5
    62e4:	04f12823          	sw	a5,80(sp)
    62e8:	961fe0ef          	jal	ra,4c48 <work_size>
    62ec:	02a12c23          	sw	a0,56(sp)
    62f0:	000b8793          	mv	a5,s7
    62f4:	f91ff06f          	j	6284 <game_run+0xe80>
    62f8:	0e810513          	addi	a0,sp,232
    62fc:	c91fe0ef          	jal	ra,4f8c <service_frame>
    6300:	02012a23          	sw	zero,52(sp)
    6304:	cc1ff06f          	j	5fc4 <game_run+0xbc0>
    6308:	00d00513          	li	a0,13
    630c:	c5dfe0ef          	jal	ra,4f68 <stop>

00006310 <__divdi3>:
    6310:	00000813          	li	a6,0
    6314:	1205c863          	bltz	a1,6444 <__divdi3+0x134>
    6318:	0006dc63          	bgez	a3,6330 <__divdi3+0x20>
    631c:	00c037b3          	snez	a5,a2
    6320:	40d006b3          	neg	a3,a3
    6324:	fff84813          	not	a6,a6
    6328:	40f686b3          	sub	a3,a3,a5
    632c:	40c00633          	neg	a2,a2
    6330:	00060893          	mv	a7,a2
    6334:	00050713          	mv	a4,a0
    6338:	00058313          	mv	t1,a1
    633c:	0e069c63          	bnez	a3,6434 <__divdi3+0x124>
    6340:	16c5f863          	bgeu	a1,a2,64b0 <__divdi3+0x1a0>
    6344:	000107b7          	lui	a5,0x10
    6348:	22f66863          	bltu	a2,a5,6578 <__divdi3+0x268>
    634c:	010007b7          	lui	a5,0x1000
    6350:	00f637b3          	sltu	a5,a2,a5
    6354:	40f007b3          	neg	a5,a5
    6358:	ff87f793          	andi	a5,a5,-8
    635c:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe54f8>
    6360:	00f65e33          	srl	t3,a2,a5
    6364:	00001697          	auipc	a3,0x1
    6368:	27868693          	addi	a3,a3,632 # 75dc <__clz_tab>
    636c:	01c686b3          	add	a3,a3,t3
    6370:	0006c683          	lbu	a3,0(a3)
    6374:	02000e13          	li	t3,32
    6378:	00f687b3          	add	a5,a3,a5
    637c:	40fe06b3          	sub	a3,t3,a5
    6380:	00fe0c63          	beq	t3,a5,6398 <__divdi3+0x88>
    6384:	00d59333          	sll	t1,a1,a3
    6388:	00f557b3          	srl	a5,a0,a5
    638c:	00d618b3          	sll	a7,a2,a3
    6390:	0067e333          	or	t1,a5,t1
    6394:	00d51733          	sll	a4,a0,a3
    6398:	0108d613          	srli	a2,a7,0x10
    639c:	02c35533          	divu	a0,t1,a2
    63a0:	01089693          	slli	a3,a7,0x10
    63a4:	0106d693          	srli	a3,a3,0x10
    63a8:	01075793          	srli	a5,a4,0x10
    63ac:	02c37333          	remu	t1,t1,a2
    63b0:	02a685b3          	mul	a1,a3,a0
    63b4:	01031313          	slli	t1,t1,0x10
    63b8:	0067e7b3          	or	a5,a5,t1
    63bc:	00b7fc63          	bgeu	a5,a1,63d4 <__divdi3+0xc4>
    63c0:	00f887b3          	add	a5,a7,a5
    63c4:	fff50313          	addi	t1,a0,-1
    63c8:	0117e463          	bltu	a5,a7,63d0 <__divdi3+0xc0>
    63cc:	42b7e863          	bltu	a5,a1,67fc <__divdi3+0x4ec>
    63d0:	00030513          	mv	a0,t1
    63d4:	40b787b3          	sub	a5,a5,a1
    63d8:	02c7d5b3          	divu	a1,a5,a2
    63dc:	01071713          	slli	a4,a4,0x10
    63e0:	01075713          	srli	a4,a4,0x10
    63e4:	02c7f7b3          	remu	a5,a5,a2
    63e8:	02b686b3          	mul	a3,a3,a1
    63ec:	01079793          	slli	a5,a5,0x10
    63f0:	00f76733          	or	a4,a4,a5
    63f4:	00d77e63          	bgeu	a4,a3,6410 <__divdi3+0x100>
    63f8:	00e88733          	add	a4,a7,a4
    63fc:	fff58793          	addi	a5,a1,-1
    6400:	01176663          	bltu	a4,a7,640c <__divdi3+0xfc>
    6404:	ffe58593          	addi	a1,a1,-2
    6408:	00d76463          	bltu	a4,a3,6410 <__divdi3+0x100>
    640c:	00078593          	mv	a1,a5
    6410:	01051513          	slli	a0,a0,0x10
    6414:	00b56533          	or	a0,a0,a1
    6418:	00000593          	li	a1,0
    641c:	00080a63          	beqz	a6,6430 <__divdi3+0x120>
    6420:	00a037b3          	snez	a5,a0
    6424:	40b005b3          	neg	a1,a1
    6428:	40f585b3          	sub	a1,a1,a5
    642c:	40a00533          	neg	a0,a0
    6430:	00008067          	ret
    6434:	02d5f463          	bgeu	a1,a3,645c <__divdi3+0x14c>
    6438:	00000593          	li	a1,0
    643c:	00000513          	li	a0,0
    6440:	fddff06f          	j	641c <__divdi3+0x10c>
    6444:	00a037b3          	snez	a5,a0
    6448:	40b005b3          	neg	a1,a1
    644c:	40f585b3          	sub	a1,a1,a5
    6450:	40a00533          	neg	a0,a0
    6454:	fff00813          	li	a6,-1
    6458:	ec1ff06f          	j	6318 <__divdi3+0x8>
    645c:	000107b7          	lui	a5,0x10
    6460:	1ef6ea63          	bltu	a3,a5,6654 <__divdi3+0x344>
    6464:	010007b7          	lui	a5,0x1000
    6468:	00f6b7b3          	sltu	a5,a3,a5
    646c:	40f007b3          	neg	a5,a5
    6470:	ff87f793          	andi	a5,a5,-8
    6474:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe54f8>
    6478:	00f6d8b3          	srl	a7,a3,a5
    647c:	00001717          	auipc	a4,0x1
    6480:	16070713          	addi	a4,a4,352 # 75dc <__clz_tab>
    6484:	01170733          	add	a4,a4,a7
    6488:	00074703          	lbu	a4,0(a4)
    648c:	02000313          	li	t1,32
    6490:	00f70733          	add	a4,a4,a5
    6494:	40e308b3          	sub	a7,t1,a4
    6498:	1ee31663          	bne	t1,a4,6684 <__divdi3+0x374>
    649c:	32b6e463          	bltu	a3,a1,67c4 <__divdi3+0x4b4>
    64a0:	00c53533          	sltu	a0,a0,a2
    64a4:	00154513          	xori	a0,a0,1
    64a8:	00000593          	li	a1,0
    64ac:	f71ff06f          	j	641c <__divdi3+0x10c>
    64b0:	0c060c63          	beqz	a2,6588 <__divdi3+0x278>
    64b4:	000107b7          	lui	a5,0x10
    64b8:	2ef67c63          	bgeu	a2,a5,67b0 <__divdi3+0x4a0>
    64bc:	10063313          	sltiu	t1,a2,256
    64c0:	00134313          	xori	t1,t1,1
    64c4:	00331313          	slli	t1,t1,0x3
    64c8:	006656b3          	srl	a3,a2,t1
    64cc:	00001797          	auipc	a5,0x1
    64d0:	11078793          	addi	a5,a5,272 # 75dc <__clz_tab>
    64d4:	00d787b3          	add	a5,a5,a3
    64d8:	0007c683          	lbu	a3,0(a5)
    64dc:	02000793          	li	a5,32
    64e0:	006686b3          	add	a3,a3,t1
    64e4:	40d78eb3          	sub	t4,a5,a3
    64e8:	0cd79463          	bne	a5,a3,65b0 <__divdi3+0x2a0>
    64ec:	40c586b3          	sub	a3,a1,a2
    64f0:	01065313          	srli	t1,a2,0x10
    64f4:	01061613          	slli	a2,a2,0x10
    64f8:	01065613          	srli	a2,a2,0x10
    64fc:	00100593          	li	a1,1
    6500:	0266d533          	divu	a0,a3,t1
    6504:	01075793          	srli	a5,a4,0x10
    6508:	0266f6b3          	remu	a3,a3,t1
    650c:	02c50e33          	mul	t3,a0,a2
    6510:	01069693          	slli	a3,a3,0x10
    6514:	00d7e7b3          	or	a5,a5,a3
    6518:	01c7fc63          	bgeu	a5,t3,6530 <__divdi3+0x220>
    651c:	00f887b3          	add	a5,a7,a5
    6520:	fff50693          	addi	a3,a0,-1
    6524:	0117e463          	bltu	a5,a7,652c <__divdi3+0x21c>
    6528:	2dc7e463          	bltu	a5,t3,67f0 <__divdi3+0x4e0>
    652c:	00068513          	mv	a0,a3
    6530:	41c787b3          	sub	a5,a5,t3
    6534:	0267d6b3          	divu	a3,a5,t1
    6538:	01071713          	slli	a4,a4,0x10
    653c:	01075713          	srli	a4,a4,0x10
    6540:	0267f7b3          	remu	a5,a5,t1
    6544:	02c68633          	mul	a2,a3,a2
    6548:	01079793          	slli	a5,a5,0x10
    654c:	00f76733          	or	a4,a4,a5
    6550:	00c77e63          	bgeu	a4,a2,656c <__divdi3+0x25c>
    6554:	00e88733          	add	a4,a7,a4
    6558:	fff68793          	addi	a5,a3,-1
    655c:	01176663          	bltu	a4,a7,6568 <__divdi3+0x258>
    6560:	ffe68693          	addi	a3,a3,-2
    6564:	00c76463          	bltu	a4,a2,656c <__divdi3+0x25c>
    6568:	00078693          	mv	a3,a5
    656c:	01051513          	slli	a0,a0,0x10
    6570:	00d56533          	or	a0,a0,a3
    6574:	ea9ff06f          	j	641c <__divdi3+0x10c>
    6578:	10063793          	sltiu	a5,a2,256
    657c:	0017c793          	xori	a5,a5,1
    6580:	00379793          	slli	a5,a5,0x3
    6584:	dddff06f          	j	6360 <__divdi3+0x50>
    6588:	00000693          	li	a3,0
    658c:	00001797          	auipc	a5,0x1
    6590:	05078793          	addi	a5,a5,80 # 75dc <__clz_tab>
    6594:	00d787b3          	add	a5,a5,a3
    6598:	0007c683          	lbu	a3,0(a5)
    659c:	00000313          	li	t1,0
    65a0:	02000793          	li	a5,32
    65a4:	006686b3          	add	a3,a3,t1
    65a8:	40d78eb3          	sub	t4,a5,a3
    65ac:	f4d780e3          	beq	a5,a3,64ec <__divdi3+0x1dc>
    65b0:	01d618b3          	sll	a7,a2,t4
    65b4:	00d5de33          	srl	t3,a1,a3
    65b8:	0108d313          	srli	t1,a7,0x10
    65bc:	026e57b3          	divu	a5,t3,t1
    65c0:	01089613          	slli	a2,a7,0x10
    65c4:	01065613          	srli	a2,a2,0x10
    65c8:	00d556b3          	srl	a3,a0,a3
    65cc:	01d51733          	sll	a4,a0,t4
    65d0:	01d595b3          	sll	a1,a1,t4
    65d4:	00b6e6b3          	or	a3,a3,a1
    65d8:	0106d593          	srli	a1,a3,0x10
    65dc:	026e7e33          	remu	t3,t3,t1
    65e0:	02f60533          	mul	a0,a2,a5
    65e4:	010e1e13          	slli	t3,t3,0x10
    65e8:	01c5e5b3          	or	a1,a1,t3
    65ec:	00a5fe63          	bgeu	a1,a0,6608 <__divdi3+0x2f8>
    65f0:	00b885b3          	add	a1,a7,a1
    65f4:	fff78e13          	addi	t3,a5,-1
    65f8:	1f15e463          	bltu	a1,a7,67e0 <__divdi3+0x4d0>
    65fc:	1ea5f263          	bgeu	a1,a0,67e0 <__divdi3+0x4d0>
    6600:	ffe78793          	addi	a5,a5,-2
    6604:	011585b3          	add	a1,a1,a7
    6608:	40a585b3          	sub	a1,a1,a0
    660c:	0265d533          	divu	a0,a1,t1
    6610:	01069693          	slli	a3,a3,0x10
    6614:	0106d693          	srli	a3,a3,0x10
    6618:	0265f5b3          	remu	a1,a1,t1
    661c:	02a60e33          	mul	t3,a2,a0
    6620:	01059593          	slli	a1,a1,0x10
    6624:	00b6e6b3          	or	a3,a3,a1
    6628:	01c6fe63          	bgeu	a3,t3,6644 <__divdi3+0x334>
    662c:	00d886b3          	add	a3,a7,a3
    6630:	fff50593          	addi	a1,a0,-1
    6634:	1916ee63          	bltu	a3,a7,67d0 <__divdi3+0x4c0>
    6638:	19c6fc63          	bgeu	a3,t3,67d0 <__divdi3+0x4c0>
    663c:	ffe50513          	addi	a0,a0,-2
    6640:	011686b3          	add	a3,a3,a7
    6644:	01079593          	slli	a1,a5,0x10
    6648:	41c686b3          	sub	a3,a3,t3
    664c:	00a5e5b3          	or	a1,a1,a0
    6650:	eb1ff06f          	j	6500 <__divdi3+0x1f0>
    6654:	1006b793          	sltiu	a5,a3,256
    6658:	0017c793          	xori	a5,a5,1
    665c:	00379793          	slli	a5,a5,0x3
    6660:	00f6d8b3          	srl	a7,a3,a5
    6664:	00001717          	auipc	a4,0x1
    6668:	f7870713          	addi	a4,a4,-136 # 75dc <__clz_tab>
    666c:	01170733          	add	a4,a4,a7
    6670:	00074703          	lbu	a4,0(a4)
    6674:	02000313          	li	t1,32
    6678:	00f70733          	add	a4,a4,a5
    667c:	40e308b3          	sub	a7,t1,a4
    6680:	e0e30ee3          	beq	t1,a4,649c <__divdi3+0x18c>
    6684:	00e65eb3          	srl	t4,a2,a4
    6688:	011696b3          	sll	a3,a3,a7
    668c:	00deeeb3          	or	t4,t4,a3
    6690:	00e5d333          	srl	t1,a1,a4
    6694:	010edf13          	srli	t5,t4,0x10
    6698:	03e357b3          	divu	a5,t1,t5
    669c:	010e9e13          	slli	t3,t4,0x10
    66a0:	011595b3          	sll	a1,a1,a7
    66a4:	010e5e13          	srli	t3,t3,0x10
    66a8:	00e55733          	srl	a4,a0,a4
    66ac:	00b76733          	or	a4,a4,a1
    66b0:	01075693          	srli	a3,a4,0x10
    66b4:	01161633          	sll	a2,a2,a7
    66b8:	03e37333          	remu	t1,t1,t5
    66bc:	02fe05b3          	mul	a1,t3,a5
    66c0:	01031313          	slli	t1,t1,0x10
    66c4:	0066e6b3          	or	a3,a3,t1
    66c8:	00b6fe63          	bgeu	a3,a1,66e4 <__divdi3+0x3d4>
    66cc:	00de86b3          	add	a3,t4,a3
    66d0:	fff78313          	addi	t1,a5,-1
    66d4:	11d6ea63          	bltu	a3,t4,67e8 <__divdi3+0x4d8>
    66d8:	10b6f863          	bgeu	a3,a1,67e8 <__divdi3+0x4d8>
    66dc:	ffe78793          	addi	a5,a5,-2
    66e0:	01d686b3          	add	a3,a3,t4
    66e4:	40b686b3          	sub	a3,a3,a1
    66e8:	03e6d5b3          	divu	a1,a3,t5
    66ec:	01071713          	slli	a4,a4,0x10
    66f0:	01075713          	srli	a4,a4,0x10
    66f4:	03e6f6b3          	remu	a3,a3,t5
    66f8:	02be0333          	mul	t1,t3,a1
    66fc:	01069693          	slli	a3,a3,0x10
    6700:	00d76733          	or	a4,a4,a3
    6704:	00677e63          	bgeu	a4,t1,6720 <__divdi3+0x410>
    6708:	00ee8733          	add	a4,t4,a4
    670c:	fff58693          	addi	a3,a1,-1
    6710:	0dd76463          	bltu	a4,t4,67d8 <__divdi3+0x4c8>
    6714:	0c677263          	bgeu	a4,t1,67d8 <__divdi3+0x4c8>
    6718:	ffe58593          	addi	a1,a1,-2
    671c:	01d70733          	add	a4,a4,t4
    6720:	01079793          	slli	a5,a5,0x10
    6724:	00010f37          	lui	t5,0x10
    6728:	00b7e7b3          	or	a5,a5,a1
    672c:	ffff0693          	addi	a3,t5,-1 # ffff <__global_pointer$+0x812f>
    6730:	00d7f5b3          	and	a1,a5,a3
    6734:	0107de13          	srli	t3,a5,0x10
    6738:	00d676b3          	and	a3,a2,a3
    673c:	01065613          	srli	a2,a2,0x10
    6740:	02d58eb3          	mul	t4,a1,a3
    6744:	40670733          	sub	a4,a4,t1
    6748:	02de06b3          	mul	a3,t3,a3
    674c:	010ed313          	srli	t1,t4,0x10
    6750:	02c585b3          	mul	a1,a1,a2
    6754:	00d585b3          	add	a1,a1,a3
    6758:	00b305b3          	add	a1,t1,a1
    675c:	02ce0e33          	mul	t3,t3,a2
    6760:	00d5f463          	bgeu	a1,a3,6768 <__divdi3+0x458>
    6764:	01ee0e33          	add	t3,t3,t5
    6768:	0105d693          	srli	a3,a1,0x10
    676c:	01c686b3          	add	a3,a3,t3
    6770:	02d76a63          	bltu	a4,a3,67a4 <__divdi3+0x494>
    6774:	00d70863          	beq	a4,a3,6784 <__divdi3+0x474>
    6778:	00078513          	mv	a0,a5
    677c:	00000593          	li	a1,0
    6780:	c9dff06f          	j	641c <__divdi3+0x10c>
    6784:	000106b7          	lui	a3,0x10
    6788:	fff68693          	addi	a3,a3,-1 # ffff <__global_pointer$+0x812f>
    678c:	00d5f733          	and	a4,a1,a3
    6790:	01071713          	slli	a4,a4,0x10
    6794:	00defeb3          	and	t4,t4,a3
    6798:	01151533          	sll	a0,a0,a7
    679c:	01d70733          	add	a4,a4,t4
    67a0:	fce57ce3          	bgeu	a0,a4,6778 <__divdi3+0x468>
    67a4:	fff78513          	addi	a0,a5,-1
    67a8:	00000593          	li	a1,0
    67ac:	c71ff06f          	j	641c <__divdi3+0x10c>
    67b0:	010007b7          	lui	a5,0x1000
    67b4:	04f67a63          	bgeu	a2,a5,6808 <__divdi3+0x4f8>
    67b8:	01065693          	srli	a3,a2,0x10
    67bc:	01000313          	li	t1,16
    67c0:	d0dff06f          	j	64cc <__divdi3+0x1bc>
    67c4:	00000593          	li	a1,0
    67c8:	00100513          	li	a0,1
    67cc:	c51ff06f          	j	641c <__divdi3+0x10c>
    67d0:	00058513          	mv	a0,a1
    67d4:	e71ff06f          	j	6644 <__divdi3+0x334>
    67d8:	00068593          	mv	a1,a3
    67dc:	f45ff06f          	j	6720 <__divdi3+0x410>
    67e0:	000e0793          	mv	a5,t3
    67e4:	e25ff06f          	j	6608 <__divdi3+0x2f8>
    67e8:	00030793          	mv	a5,t1
    67ec:	ef9ff06f          	j	66e4 <__divdi3+0x3d4>
    67f0:	ffe50513          	addi	a0,a0,-2
    67f4:	011787b3          	add	a5,a5,a7
    67f8:	d39ff06f          	j	6530 <__divdi3+0x220>
    67fc:	ffe50513          	addi	a0,a0,-2
    6800:	011787b3          	add	a5,a5,a7
    6804:	bd1ff06f          	j	63d4 <__divdi3+0xc4>
    6808:	01865693          	srli	a3,a2,0x18
    680c:	01800313          	li	t1,24
    6810:	cbdff06f          	j	64cc <__divdi3+0x1bc>

00006814 <__udivdi3>:
    6814:	00060813          	mv	a6,a2
    6818:	00050893          	mv	a7,a0
    681c:	00058713          	mv	a4,a1
    6820:	0e069263          	bnez	a3,6904 <__udivdi3+0xf0>
    6824:	14c5f263          	bgeu	a1,a2,6968 <__udivdi3+0x154>
    6828:	000107b7          	lui	a5,0x10
    682c:	20f66263          	bltu	a2,a5,6a30 <__udivdi3+0x21c>
    6830:	010007b7          	lui	a5,0x1000
    6834:	00f637b3          	sltu	a5,a2,a5
    6838:	40f007b3          	neg	a5,a5
    683c:	ff87f793          	andi	a5,a5,-8
    6840:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe54f8>
    6844:	00f65333          	srl	t1,a2,a5
    6848:	00001697          	auipc	a3,0x1
    684c:	d9468693          	addi	a3,a3,-620 # 75dc <__clz_tab>
    6850:	006686b3          	add	a3,a3,t1
    6854:	0006c683          	lbu	a3,0(a3)
    6858:	02000313          	li	t1,32
    685c:	00f687b3          	add	a5,a3,a5
    6860:	40f306b3          	sub	a3,t1,a5
    6864:	00f30c63          	beq	t1,a5,687c <__udivdi3+0x68>
    6868:	00d59733          	sll	a4,a1,a3
    686c:	00f557b3          	srl	a5,a0,a5
    6870:	00d61833          	sll	a6,a2,a3
    6874:	00e7e733          	or	a4,a5,a4
    6878:	00d518b3          	sll	a7,a0,a3
    687c:	01085613          	srli	a2,a6,0x10
    6880:	02c75533          	divu	a0,a4,a2
    6884:	01081693          	slli	a3,a6,0x10
    6888:	0106d693          	srli	a3,a3,0x10
    688c:	0108d793          	srli	a5,a7,0x10
    6890:	02c77733          	remu	a4,a4,a2
    6894:	02a685b3          	mul	a1,a3,a0
    6898:	01071713          	slli	a4,a4,0x10
    689c:	00e7e7b3          	or	a5,a5,a4
    68a0:	00b7fc63          	bgeu	a5,a1,68b8 <__udivdi3+0xa4>
    68a4:	00f807b3          	add	a5,a6,a5
    68a8:	fff50713          	addi	a4,a0,-1
    68ac:	0107e463          	bltu	a5,a6,68b4 <__udivdi3+0xa0>
    68b0:	40b7e263          	bltu	a5,a1,6cb4 <__udivdi3+0x4a0>
    68b4:	00070513          	mv	a0,a4
    68b8:	40b787b3          	sub	a5,a5,a1
    68bc:	02c7d733          	divu	a4,a5,a2
    68c0:	01089893          	slli	a7,a7,0x10
    68c4:	0108d893          	srli	a7,a7,0x10
    68c8:	02c7f7b3          	remu	a5,a5,a2
    68cc:	02e686b3          	mul	a3,a3,a4
    68d0:	01079793          	slli	a5,a5,0x10
    68d4:	00f8e8b3          	or	a7,a7,a5
    68d8:	00d8fe63          	bgeu	a7,a3,68f4 <__udivdi3+0xe0>
    68dc:	011808b3          	add	a7,a6,a7
    68e0:	fff70793          	addi	a5,a4,-1
    68e4:	0108e663          	bltu	a7,a6,68f0 <__udivdi3+0xdc>
    68e8:	ffe70713          	addi	a4,a4,-2
    68ec:	00d8e463          	bltu	a7,a3,68f4 <__udivdi3+0xe0>
    68f0:	00078713          	mv	a4,a5
    68f4:	01051513          	slli	a0,a0,0x10
    68f8:	00e56533          	or	a0,a0,a4
    68fc:	00000593          	li	a1,0
    6900:	00008067          	ret
    6904:	00d5f863          	bgeu	a1,a3,6914 <__udivdi3+0x100>
    6908:	00000593          	li	a1,0
    690c:	00000513          	li	a0,0
    6910:	00008067          	ret
    6914:	000107b7          	lui	a5,0x10
    6918:	1ef6ea63          	bltu	a3,a5,6b0c <__udivdi3+0x2f8>
    691c:	010007b7          	lui	a5,0x1000
    6920:	00f6b7b3          	sltu	a5,a3,a5
    6924:	40f007b3          	neg	a5,a5
    6928:	ff87f793          	andi	a5,a5,-8
    692c:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe54f8>
    6930:	00f6d833          	srl	a6,a3,a5
    6934:	00001717          	auipc	a4,0x1
    6938:	ca870713          	addi	a4,a4,-856 # 75dc <__clz_tab>
    693c:	01070733          	add	a4,a4,a6
    6940:	00074703          	lbu	a4,0(a4)
    6944:	02000893          	li	a7,32
    6948:	00f70733          	add	a4,a4,a5
    694c:	40e88833          	sub	a6,a7,a4
    6950:	1ee89663          	bne	a7,a4,6b3c <__udivdi3+0x328>
    6954:	32b6e463          	bltu	a3,a1,6c7c <__udivdi3+0x468>
    6958:	00c53533          	sltu	a0,a0,a2
    695c:	00154513          	xori	a0,a0,1
    6960:	00000593          	li	a1,0
    6964:	00008067          	ret
    6968:	0c060c63          	beqz	a2,6a40 <__udivdi3+0x22c>
    696c:	000107b7          	lui	a5,0x10
    6970:	2ef67c63          	bgeu	a2,a5,6c68 <__udivdi3+0x454>
    6974:	10063713          	sltiu	a4,a2,256
    6978:	00174713          	xori	a4,a4,1
    697c:	00371713          	slli	a4,a4,0x3
    6980:	00e656b3          	srl	a3,a2,a4
    6984:	00001797          	auipc	a5,0x1
    6988:	c5878793          	addi	a5,a5,-936 # 75dc <__clz_tab>
    698c:	00d787b3          	add	a5,a5,a3
    6990:	0007c783          	lbu	a5,0(a5)
    6994:	02000693          	li	a3,32
    6998:	00e787b3          	add	a5,a5,a4
    699c:	40f68eb3          	sub	t4,a3,a5
    69a0:	0cf69463          	bne	a3,a5,6a68 <__udivdi3+0x254>
    69a4:	40c587b3          	sub	a5,a1,a2
    69a8:	01065693          	srli	a3,a2,0x10
    69ac:	01061613          	slli	a2,a2,0x10
    69b0:	01065613          	srli	a2,a2,0x10
    69b4:	00100593          	li	a1,1
    69b8:	02d7d533          	divu	a0,a5,a3
    69bc:	0108d713          	srli	a4,a7,0x10
    69c0:	02d7f7b3          	remu	a5,a5,a3
    69c4:	02c50333          	mul	t1,a0,a2
    69c8:	01079793          	slli	a5,a5,0x10
    69cc:	00f767b3          	or	a5,a4,a5
    69d0:	0067fc63          	bgeu	a5,t1,69e8 <__udivdi3+0x1d4>
    69d4:	00f807b3          	add	a5,a6,a5
    69d8:	fff50713          	addi	a4,a0,-1
    69dc:	0107e463          	bltu	a5,a6,69e4 <__udivdi3+0x1d0>
    69e0:	2c67e463          	bltu	a5,t1,6ca8 <__udivdi3+0x494>
    69e4:	00070513          	mv	a0,a4
    69e8:	406787b3          	sub	a5,a5,t1
    69ec:	02d7d733          	divu	a4,a5,a3
    69f0:	01089893          	slli	a7,a7,0x10
    69f4:	0108d893          	srli	a7,a7,0x10
    69f8:	02d7f7b3          	remu	a5,a5,a3
    69fc:	02c70633          	mul	a2,a4,a2
    6a00:	01079793          	slli	a5,a5,0x10
    6a04:	00f8e8b3          	or	a7,a7,a5
    6a08:	00c8fe63          	bgeu	a7,a2,6a24 <__udivdi3+0x210>
    6a0c:	011808b3          	add	a7,a6,a7
    6a10:	fff70793          	addi	a5,a4,-1
    6a14:	0108e663          	bltu	a7,a6,6a20 <__udivdi3+0x20c>
    6a18:	ffe70713          	addi	a4,a4,-2
    6a1c:	00c8e463          	bltu	a7,a2,6a24 <__udivdi3+0x210>
    6a20:	00078713          	mv	a4,a5
    6a24:	01051513          	slli	a0,a0,0x10
    6a28:	00e56533          	or	a0,a0,a4
    6a2c:	00008067          	ret
    6a30:	10063793          	sltiu	a5,a2,256
    6a34:	0017c793          	xori	a5,a5,1
    6a38:	00379793          	slli	a5,a5,0x3
    6a3c:	e09ff06f          	j	6844 <__udivdi3+0x30>
    6a40:	00000693          	li	a3,0
    6a44:	00001797          	auipc	a5,0x1
    6a48:	b9878793          	addi	a5,a5,-1128 # 75dc <__clz_tab>
    6a4c:	00d787b3          	add	a5,a5,a3
    6a50:	0007c783          	lbu	a5,0(a5)
    6a54:	00000713          	li	a4,0
    6a58:	02000693          	li	a3,32
    6a5c:	00e787b3          	add	a5,a5,a4
    6a60:	40f68eb3          	sub	t4,a3,a5
    6a64:	f4f680e3          	beq	a3,a5,69a4 <__udivdi3+0x190>
    6a68:	01d61833          	sll	a6,a2,t4
    6a6c:	00f5d333          	srl	t1,a1,a5
    6a70:	01085693          	srli	a3,a6,0x10
    6a74:	02d35e33          	divu	t3,t1,a3
    6a78:	01081613          	slli	a2,a6,0x10
    6a7c:	01d595b3          	sll	a1,a1,t4
    6a80:	01065613          	srli	a2,a2,0x10
    6a84:	00f557b3          	srl	a5,a0,a5
    6a88:	00b7e7b3          	or	a5,a5,a1
    6a8c:	0107d713          	srli	a4,a5,0x10
    6a90:	01d518b3          	sll	a7,a0,t4
    6a94:	02d37333          	remu	t1,t1,a3
    6a98:	03c605b3          	mul	a1,a2,t3
    6a9c:	01031313          	slli	t1,t1,0x10
    6aa0:	00676733          	or	a4,a4,t1
    6aa4:	00b77e63          	bgeu	a4,a1,6ac0 <__udivdi3+0x2ac>
    6aa8:	00e80733          	add	a4,a6,a4
    6aac:	fffe0513          	addi	a0,t3,-1
    6ab0:	1f076463          	bltu	a4,a6,6c98 <__udivdi3+0x484>
    6ab4:	1eb77263          	bgeu	a4,a1,6c98 <__udivdi3+0x484>
    6ab8:	ffee0e13          	addi	t3,t3,-2
    6abc:	01070733          	add	a4,a4,a6
    6ac0:	40b70733          	sub	a4,a4,a1
    6ac4:	02d75533          	divu	a0,a4,a3
    6ac8:	01079793          	slli	a5,a5,0x10
    6acc:	0107d793          	srli	a5,a5,0x10
    6ad0:	02d77733          	remu	a4,a4,a3
    6ad4:	02a60333          	mul	t1,a2,a0
    6ad8:	01071713          	slli	a4,a4,0x10
    6adc:	00e7e7b3          	or	a5,a5,a4
    6ae0:	0067fe63          	bgeu	a5,t1,6afc <__udivdi3+0x2e8>
    6ae4:	00f807b3          	add	a5,a6,a5
    6ae8:	fff50713          	addi	a4,a0,-1
    6aec:	1907ee63          	bltu	a5,a6,6c88 <__udivdi3+0x474>
    6af0:	1867fc63          	bgeu	a5,t1,6c88 <__udivdi3+0x474>
    6af4:	ffe50513          	addi	a0,a0,-2
    6af8:	010787b3          	add	a5,a5,a6
    6afc:	010e1593          	slli	a1,t3,0x10
    6b00:	406787b3          	sub	a5,a5,t1
    6b04:	00a5e5b3          	or	a1,a1,a0
    6b08:	eb1ff06f          	j	69b8 <__udivdi3+0x1a4>
    6b0c:	1006b793          	sltiu	a5,a3,256
    6b10:	0017c793          	xori	a5,a5,1
    6b14:	00379793          	slli	a5,a5,0x3
    6b18:	00f6d833          	srl	a6,a3,a5
    6b1c:	00001717          	auipc	a4,0x1
    6b20:	ac070713          	addi	a4,a4,-1344 # 75dc <__clz_tab>
    6b24:	01070733          	add	a4,a4,a6
    6b28:	00074703          	lbu	a4,0(a4)
    6b2c:	02000893          	li	a7,32
    6b30:	00f70733          	add	a4,a4,a5
    6b34:	40e88833          	sub	a6,a7,a4
    6b38:	e0e88ee3          	beq	a7,a4,6954 <__udivdi3+0x140>
    6b3c:	00e65e33          	srl	t3,a2,a4
    6b40:	010696b3          	sll	a3,a3,a6
    6b44:	00de6e33          	or	t3,t3,a3
    6b48:	00e5d8b3          	srl	a7,a1,a4
    6b4c:	010e5e93          	srli	t4,t3,0x10
    6b50:	03d8d7b3          	divu	a5,a7,t4
    6b54:	010e1313          	slli	t1,t3,0x10
    6b58:	010595b3          	sll	a1,a1,a6
    6b5c:	01035313          	srli	t1,t1,0x10
    6b60:	00e55733          	srl	a4,a0,a4
    6b64:	00b76733          	or	a4,a4,a1
    6b68:	01075693          	srli	a3,a4,0x10
    6b6c:	01061633          	sll	a2,a2,a6
    6b70:	03d8f8b3          	remu	a7,a7,t4
    6b74:	02f305b3          	mul	a1,t1,a5
    6b78:	01089893          	slli	a7,a7,0x10
    6b7c:	0116e6b3          	or	a3,a3,a7
    6b80:	00b6fe63          	bgeu	a3,a1,6b9c <__udivdi3+0x388>
    6b84:	00de06b3          	add	a3,t3,a3
    6b88:	fff78893          	addi	a7,a5,-1
    6b8c:	11c6ea63          	bltu	a3,t3,6ca0 <__udivdi3+0x48c>
    6b90:	10b6f863          	bgeu	a3,a1,6ca0 <__udivdi3+0x48c>
    6b94:	ffe78793          	addi	a5,a5,-2
    6b98:	01c686b3          	add	a3,a3,t3
    6b9c:	40b686b3          	sub	a3,a3,a1
    6ba0:	03d6d5b3          	divu	a1,a3,t4
    6ba4:	01071713          	slli	a4,a4,0x10
    6ba8:	01075713          	srli	a4,a4,0x10
    6bac:	03d6f6b3          	remu	a3,a3,t4
    6bb0:	02b308b3          	mul	a7,t1,a1
    6bb4:	01069693          	slli	a3,a3,0x10
    6bb8:	00d76733          	or	a4,a4,a3
    6bbc:	01177e63          	bgeu	a4,a7,6bd8 <__udivdi3+0x3c4>
    6bc0:	00ee0733          	add	a4,t3,a4
    6bc4:	fff58693          	addi	a3,a1,-1
    6bc8:	0dc76463          	bltu	a4,t3,6c90 <__udivdi3+0x47c>
    6bcc:	0d177263          	bgeu	a4,a7,6c90 <__udivdi3+0x47c>
    6bd0:	ffe58593          	addi	a1,a1,-2
    6bd4:	01c70733          	add	a4,a4,t3
    6bd8:	01079793          	slli	a5,a5,0x10
    6bdc:	00010eb7          	lui	t4,0x10
    6be0:	00b7e7b3          	or	a5,a5,a1
    6be4:	fffe8693          	addi	a3,t4,-1 # ffff <__global_pointer$+0x812f>
    6be8:	00d7f5b3          	and	a1,a5,a3
    6bec:	0107d313          	srli	t1,a5,0x10
    6bf0:	00d676b3          	and	a3,a2,a3
    6bf4:	01065613          	srli	a2,a2,0x10
    6bf8:	02d58e33          	mul	t3,a1,a3
    6bfc:	41170733          	sub	a4,a4,a7
    6c00:	02d306b3          	mul	a3,t1,a3
    6c04:	010e5893          	srli	a7,t3,0x10
    6c08:	02c585b3          	mul	a1,a1,a2
    6c0c:	00d585b3          	add	a1,a1,a3
    6c10:	00b885b3          	add	a1,a7,a1
    6c14:	02c30333          	mul	t1,t1,a2
    6c18:	00d5f463          	bgeu	a1,a3,6c20 <__udivdi3+0x40c>
    6c1c:	01d30333          	add	t1,t1,t4
    6c20:	0105d693          	srli	a3,a1,0x10
    6c24:	006686b3          	add	a3,a3,t1
    6c28:	02d76a63          	bltu	a4,a3,6c5c <__udivdi3+0x448>
    6c2c:	00d70863          	beq	a4,a3,6c3c <__udivdi3+0x428>
    6c30:	00078513          	mv	a0,a5
    6c34:	00000593          	li	a1,0
    6c38:	00008067          	ret
    6c3c:	000106b7          	lui	a3,0x10
    6c40:	fff68693          	addi	a3,a3,-1 # ffff <__global_pointer$+0x812f>
    6c44:	00d5f733          	and	a4,a1,a3
    6c48:	01071713          	slli	a4,a4,0x10
    6c4c:	00de7e33          	and	t3,t3,a3
    6c50:	01051533          	sll	a0,a0,a6
    6c54:	01c70733          	add	a4,a4,t3
    6c58:	fce57ce3          	bgeu	a0,a4,6c30 <__udivdi3+0x41c>
    6c5c:	fff78513          	addi	a0,a5,-1
    6c60:	00000593          	li	a1,0
    6c64:	00008067          	ret
    6c68:	010007b7          	lui	a5,0x1000
    6c6c:	04f67a63          	bgeu	a2,a5,6cc0 <__udivdi3+0x4ac>
    6c70:	01065693          	srli	a3,a2,0x10
    6c74:	01000713          	li	a4,16
    6c78:	d0dff06f          	j	6984 <__udivdi3+0x170>
    6c7c:	00000593          	li	a1,0
    6c80:	00100513          	li	a0,1
    6c84:	00008067          	ret
    6c88:	00070513          	mv	a0,a4
    6c8c:	e71ff06f          	j	6afc <__udivdi3+0x2e8>
    6c90:	00068593          	mv	a1,a3
    6c94:	f45ff06f          	j	6bd8 <__udivdi3+0x3c4>
    6c98:	00050e13          	mv	t3,a0
    6c9c:	e25ff06f          	j	6ac0 <__udivdi3+0x2ac>
    6ca0:	00088793          	mv	a5,a7
    6ca4:	ef9ff06f          	j	6b9c <__udivdi3+0x388>
    6ca8:	ffe50513          	addi	a0,a0,-2
    6cac:	010787b3          	add	a5,a5,a6
    6cb0:	d39ff06f          	j	69e8 <__udivdi3+0x1d4>
    6cb4:	ffe50513          	addi	a0,a0,-2
    6cb8:	010787b3          	add	a5,a5,a6
    6cbc:	bfdff06f          	j	68b8 <__udivdi3+0xa4>
    6cc0:	01865693          	srli	a3,a2,0x18
    6cc4:	01800713          	li	a4,24
    6cc8:	cbdff06f          	j	6984 <__udivdi3+0x170>

00006ccc <__umoddi3>:
    6ccc:	00060813          	mv	a6,a2
    6cd0:	00050893          	mv	a7,a0
    6cd4:	00058313          	mv	t1,a1
    6cd8:	00058713          	mv	a4,a1
    6cdc:	0c069a63          	bnez	a3,6db0 <__umoddi3+0xe4>
    6ce0:	12c5fe63          	bgeu	a1,a2,6e1c <__umoddi3+0x150>
    6ce4:	000107b7          	lui	a5,0x10
    6ce8:	1ef66063          	bltu	a2,a5,6ec8 <__umoddi3+0x1fc>
    6cec:	010007b7          	lui	a5,0x1000
    6cf0:	00f637b3          	sltu	a5,a2,a5
    6cf4:	40f007b3          	neg	a5,a5
    6cf8:	ff87f793          	andi	a5,a5,-8
    6cfc:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe54f8>
    6d00:	00f65333          	srl	t1,a2,a5
    6d04:	00001697          	auipc	a3,0x1
    6d08:	8d868693          	addi	a3,a3,-1832 # 75dc <__clz_tab>
    6d0c:	006686b3          	add	a3,a3,t1
    6d10:	0006c683          	lbu	a3,0(a3)
    6d14:	02000313          	li	t1,32
    6d18:	00f687b3          	add	a5,a3,a5
    6d1c:	40f306b3          	sub	a3,t1,a5
    6d20:	00f30c63          	beq	t1,a5,6d38 <__umoddi3+0x6c>
    6d24:	00d59733          	sll	a4,a1,a3
    6d28:	00f557b3          	srl	a5,a0,a5
    6d2c:	00d61833          	sll	a6,a2,a3
    6d30:	00e7e733          	or	a4,a5,a4
    6d34:	00d518b3          	sll	a7,a0,a3
    6d38:	01085593          	srli	a1,a6,0x10
    6d3c:	02b75633          	divu	a2,a4,a1
    6d40:	01081313          	slli	t1,a6,0x10
    6d44:	01035313          	srli	t1,t1,0x10
    6d48:	0108d793          	srli	a5,a7,0x10
    6d4c:	02b77733          	remu	a4,a4,a1
    6d50:	02660633          	mul	a2,a2,t1
    6d54:	01071713          	slli	a4,a4,0x10
    6d58:	00e7e7b3          	or	a5,a5,a4
    6d5c:	00c7f863          	bgeu	a5,a2,6d6c <__umoddi3+0xa0>
    6d60:	00f807b3          	add	a5,a6,a5
    6d64:	0107e463          	bltu	a5,a6,6d6c <__umoddi3+0xa0>
    6d68:	3cc7e463          	bltu	a5,a2,7130 <__umoddi3+0x464>
    6d6c:	40c787b3          	sub	a5,a5,a2
    6d70:	02b7d733          	divu	a4,a5,a1
    6d74:	01089513          	slli	a0,a7,0x10
    6d78:	01055513          	srli	a0,a0,0x10
    6d7c:	02b7f7b3          	remu	a5,a5,a1
    6d80:	02670733          	mul	a4,a4,t1
    6d84:	01079793          	slli	a5,a5,0x10
    6d88:	00f56533          	or	a0,a0,a5
    6d8c:	00e57a63          	bgeu	a0,a4,6da0 <__umoddi3+0xd4>
    6d90:	00a80533          	add	a0,a6,a0
    6d94:	01056663          	bltu	a0,a6,6da0 <__umoddi3+0xd4>
    6d98:	00e57463          	bgeu	a0,a4,6da0 <__umoddi3+0xd4>
    6d9c:	01050533          	add	a0,a0,a6
    6da0:	40e50533          	sub	a0,a0,a4
    6da4:	00d55533          	srl	a0,a0,a3
    6da8:	00000593          	li	a1,0
    6dac:	00008067          	ret
    6db0:	00d5f463          	bgeu	a1,a3,6db8 <__umoddi3+0xec>
    6db4:	00008067          	ret
    6db8:	000107b7          	lui	a5,0x10
    6dbc:	1cf6e863          	bltu	a3,a5,6f8c <__umoddi3+0x2c0>
    6dc0:	010007b7          	lui	a5,0x1000
    6dc4:	00f6b7b3          	sltu	a5,a3,a5
    6dc8:	40f007b3          	neg	a5,a5
    6dcc:	ff87f793          	andi	a5,a5,-8
    6dd0:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe54f8>
    6dd4:	00f6d833          	srl	a6,a3,a5
    6dd8:	00001717          	auipc	a4,0x1
    6ddc:	80470713          	addi	a4,a4,-2044 # 75dc <__clz_tab>
    6de0:	01070733          	add	a4,a4,a6
    6de4:	00074703          	lbu	a4,0(a4)
    6de8:	02000e13          	li	t3,32
    6dec:	00f70733          	add	a4,a4,a5
    6df0:	40ee0833          	sub	a6,t3,a4
    6df4:	1cee1463          	bne	t3,a4,6fbc <__umoddi3+0x2f0>
    6df8:	00b6e463          	bltu	a3,a1,6e00 <__umoddi3+0x134>
    6dfc:	00c56a63          	bltu	a0,a2,6e10 <__umoddi3+0x144>
    6e00:	40c508b3          	sub	a7,a0,a2
    6e04:	40d586b3          	sub	a3,a1,a3
    6e08:	01153333          	sltu	t1,a0,a7
    6e0c:	40668333          	sub	t1,a3,t1
    6e10:	00088513          	mv	a0,a7
    6e14:	00030593          	mv	a1,t1
    6e18:	00008067          	ret
    6e1c:	0a060e63          	beqz	a2,6ed8 <__umoddi3+0x20c>
    6e20:	000107b7          	lui	a5,0x10
    6e24:	2ef67463          	bgeu	a2,a5,710c <__umoddi3+0x440>
    6e28:	10063713          	sltiu	a4,a2,256
    6e2c:	00174713          	xori	a4,a4,1
    6e30:	00371713          	slli	a4,a4,0x3
    6e34:	00e656b3          	srl	a3,a2,a4
    6e38:	00000797          	auipc	a5,0x0
    6e3c:	7a478793          	addi	a5,a5,1956 # 75dc <__clz_tab>
    6e40:	00d787b3          	add	a5,a5,a3
    6e44:	0007c783          	lbu	a5,0(a5)
    6e48:	02000313          	li	t1,32
    6e4c:	00e787b3          	add	a5,a5,a4
    6e50:	40f306b3          	sub	a3,t1,a5
    6e54:	0af31663          	bne	t1,a5,6f00 <__umoddi3+0x234>
    6e58:	40c58733          	sub	a4,a1,a2
    6e5c:	01065313          	srli	t1,a2,0x10
    6e60:	01061613          	slli	a2,a2,0x10
    6e64:	01065613          	srli	a2,a2,0x10
    6e68:	026755b3          	divu	a1,a4,t1
    6e6c:	0108d793          	srli	a5,a7,0x10
    6e70:	02677733          	remu	a4,a4,t1
    6e74:	02c585b3          	mul	a1,a1,a2
    6e78:	01071713          	slli	a4,a4,0x10
    6e7c:	00e7e7b3          	or	a5,a5,a4
    6e80:	00b7fa63          	bgeu	a5,a1,6e94 <__umoddi3+0x1c8>
    6e84:	00f807b3          	add	a5,a6,a5
    6e88:	0107e663          	bltu	a5,a6,6e94 <__umoddi3+0x1c8>
    6e8c:	00b7f463          	bgeu	a5,a1,6e94 <__umoddi3+0x1c8>
    6e90:	010787b3          	add	a5,a5,a6
    6e94:	40b787b3          	sub	a5,a5,a1
    6e98:	0267d733          	divu	a4,a5,t1
    6e9c:	01089893          	slli	a7,a7,0x10
    6ea0:	0108d893          	srli	a7,a7,0x10
    6ea4:	0267f7b3          	remu	a5,a5,t1
    6ea8:	02c70733          	mul	a4,a4,a2
    6eac:	01079513          	slli	a0,a5,0x10
    6eb0:	00a8e533          	or	a0,a7,a0
    6eb4:	ece56ee3          	bltu	a0,a4,6d90 <__umoddi3+0xc4>
    6eb8:	40e50533          	sub	a0,a0,a4
    6ebc:	00d55533          	srl	a0,a0,a3
    6ec0:	00000593          	li	a1,0
    6ec4:	00008067          	ret
    6ec8:	10063793          	sltiu	a5,a2,256
    6ecc:	0017c793          	xori	a5,a5,1
    6ed0:	00379793          	slli	a5,a5,0x3
    6ed4:	e2dff06f          	j	6d00 <__umoddi3+0x34>
    6ed8:	00000693          	li	a3,0
    6edc:	00000797          	auipc	a5,0x0
    6ee0:	70078793          	addi	a5,a5,1792 # 75dc <__clz_tab>
    6ee4:	00d787b3          	add	a5,a5,a3
    6ee8:	0007c783          	lbu	a5,0(a5)
    6eec:	00000713          	li	a4,0
    6ef0:	02000313          	li	t1,32
    6ef4:	00e787b3          	add	a5,a5,a4
    6ef8:	40f306b3          	sub	a3,t1,a5
    6efc:	f4f30ee3          	beq	t1,a5,6e58 <__umoddi3+0x18c>
    6f00:	00d61833          	sll	a6,a2,a3
    6f04:	00f5de33          	srl	t3,a1,a5
    6f08:	01085313          	srli	t1,a6,0x10
    6f0c:	026e5eb3          	divu	t4,t3,t1
    6f10:	01081613          	slli	a2,a6,0x10
    6f14:	00d595b3          	sll	a1,a1,a3
    6f18:	00f55733          	srl	a4,a0,a5
    6f1c:	01065613          	srli	a2,a2,0x10
    6f20:	00b76733          	or	a4,a4,a1
    6f24:	01075793          	srli	a5,a4,0x10
    6f28:	00d518b3          	sll	a7,a0,a3
    6f2c:	026e7e33          	remu	t3,t3,t1
    6f30:	02ce85b3          	mul	a1,t4,a2
    6f34:	010e1e13          	slli	t3,t3,0x10
    6f38:	01c7e7b3          	or	a5,a5,t3
    6f3c:	00b7fa63          	bgeu	a5,a1,6f50 <__umoddi3+0x284>
    6f40:	00f807b3          	add	a5,a6,a5
    6f44:	0107e663          	bltu	a5,a6,6f50 <__umoddi3+0x284>
    6f48:	00b7f463          	bgeu	a5,a1,6f50 <__umoddi3+0x284>
    6f4c:	010787b3          	add	a5,a5,a6
    6f50:	40b787b3          	sub	a5,a5,a1
    6f54:	0267d5b3          	divu	a1,a5,t1
    6f58:	01071713          	slli	a4,a4,0x10
    6f5c:	01075713          	srli	a4,a4,0x10
    6f60:	0267f7b3          	remu	a5,a5,t1
    6f64:	02c585b3          	mul	a1,a1,a2
    6f68:	01079793          	slli	a5,a5,0x10
    6f6c:	00f76733          	or	a4,a4,a5
    6f70:	00b77a63          	bgeu	a4,a1,6f84 <__umoddi3+0x2b8>
    6f74:	00e80733          	add	a4,a6,a4
    6f78:	01076663          	bltu	a4,a6,6f84 <__umoddi3+0x2b8>
    6f7c:	00b77463          	bgeu	a4,a1,6f84 <__umoddi3+0x2b8>
    6f80:	01070733          	add	a4,a4,a6
    6f84:	40b70733          	sub	a4,a4,a1
    6f88:	ee1ff06f          	j	6e68 <__umoddi3+0x19c>
    6f8c:	1006b793          	sltiu	a5,a3,256
    6f90:	0017c793          	xori	a5,a5,1
    6f94:	00379793          	slli	a5,a5,0x3
    6f98:	00f6d833          	srl	a6,a3,a5
    6f9c:	00000717          	auipc	a4,0x0
    6fa0:	64070713          	addi	a4,a4,1600 # 75dc <__clz_tab>
    6fa4:	01070733          	add	a4,a4,a6
    6fa8:	00074703          	lbu	a4,0(a4)
    6fac:	02000e13          	li	t3,32
    6fb0:	00f70733          	add	a4,a4,a5
    6fb4:	40ee0833          	sub	a6,t3,a4
    6fb8:	e4ee00e3          	beq	t3,a4,6df8 <__umoddi3+0x12c>
    6fbc:	010696b3          	sll	a3,a3,a6
    6fc0:	00e658b3          	srl	a7,a2,a4
    6fc4:	00d8e8b3          	or	a7,a7,a3
    6fc8:	00e5de33          	srl	t3,a1,a4
    6fcc:	0108df13          	srli	t5,a7,0x10
    6fd0:	03ee57b3          	divu	a5,t3,t5
    6fd4:	01089e93          	slli	t4,a7,0x10
    6fd8:	010ede93          	srli	t4,t4,0x10
    6fdc:	00e556b3          	srl	a3,a0,a4
    6fe0:	01051333          	sll	t1,a0,a6
    6fe4:	010595b3          	sll	a1,a1,a6
    6fe8:	00b6e5b3          	or	a1,a3,a1
    6fec:	0105d693          	srli	a3,a1,0x10
    6ff0:	01061633          	sll	a2,a2,a6
    6ff4:	03ee7e33          	remu	t3,t3,t5
    6ff8:	02fe8533          	mul	a0,t4,a5
    6ffc:	010e1e13          	slli	t3,t3,0x10
    7000:	01c6e6b3          	or	a3,a3,t3
    7004:	00a6fe63          	bgeu	a3,a0,7020 <__umoddi3+0x354>
    7008:	00d886b3          	add	a3,a7,a3
    700c:	fff78e13          	addi	t3,a5,-1
    7010:	1116ec63          	bltu	a3,a7,7128 <__umoddi3+0x45c>
    7014:	10a6fa63          	bgeu	a3,a0,7128 <__umoddi3+0x45c>
    7018:	ffe78793          	addi	a5,a5,-2
    701c:	011686b3          	add	a3,a3,a7
    7020:	40a686b3          	sub	a3,a3,a0
    7024:	03e6d533          	divu	a0,a3,t5
    7028:	01059593          	slli	a1,a1,0x10
    702c:	0105d593          	srli	a1,a1,0x10
    7030:	03e6f6b3          	remu	a3,a3,t5
    7034:	02ae8eb3          	mul	t4,t4,a0
    7038:	01069693          	slli	a3,a3,0x10
    703c:	00d5e5b3          	or	a1,a1,a3
    7040:	01d5fe63          	bgeu	a1,t4,705c <__umoddi3+0x390>
    7044:	00b885b3          	add	a1,a7,a1
    7048:	fff50693          	addi	a3,a0,-1
    704c:	0d15ea63          	bltu	a1,a7,7120 <__umoddi3+0x454>
    7050:	0dd5f863          	bgeu	a1,t4,7120 <__umoddi3+0x454>
    7054:	ffe50513          	addi	a0,a0,-2
    7058:	011585b3          	add	a1,a1,a7
    705c:	01079693          	slli	a3,a5,0x10
    7060:	000102b7          	lui	t0,0x10
    7064:	00a6e6b3          	or	a3,a3,a0
    7068:	fff28513          	addi	a0,t0,-1 # ffff <__global_pointer$+0x812f>
    706c:	00a6fe33          	and	t3,a3,a0
    7070:	01065f93          	srli	t6,a2,0x10
    7074:	0106d693          	srli	a3,a3,0x10
    7078:	00a67533          	and	a0,a2,a0
    707c:	02ae0f33          	mul	t5,t3,a0
    7080:	41d585b3          	sub	a1,a1,t4
    7084:	02a68533          	mul	a0,a3,a0
    7088:	010f5793          	srli	a5,t5,0x10
    708c:	03fe0e33          	mul	t3,t3,t6
    7090:	00ae0e33          	add	t3,t3,a0
    7094:	01c787b3          	add	a5,a5,t3
    7098:	03f686b3          	mul	a3,a3,t6
    709c:	00a7f463          	bgeu	a5,a0,70a4 <__umoddi3+0x3d8>
    70a0:	005686b3          	add	a3,a3,t0
    70a4:	00010eb7          	lui	t4,0x10
    70a8:	fffe8e93          	addi	t4,t4,-1 # ffff <__global_pointer$+0x812f>
    70ac:	01d7f533          	and	a0,a5,t4
    70b0:	0107de13          	srli	t3,a5,0x10
    70b4:	01051513          	slli	a0,a0,0x10
    70b8:	01df7f33          	and	t5,t5,t4
    70bc:	00de07b3          	add	a5,t3,a3
    70c0:	01e50533          	add	a0,a0,t5
    70c4:	02f5e863          	bltu	a1,a5,70f4 <__umoddi3+0x428>
    70c8:	02f58463          	beq	a1,a5,70f0 <__umoddi3+0x424>
    70cc:	40a30533          	sub	a0,t1,a0
    70d0:	00a33333          	sltu	t1,t1,a0
    70d4:	40f585b3          	sub	a1,a1,a5
    70d8:	406585b3          	sub	a1,a1,t1
    70dc:	00e59733          	sll	a4,a1,a4
    70e0:	01055533          	srl	a0,a0,a6
    70e4:	00a76533          	or	a0,a4,a0
    70e8:	0105d5b3          	srl	a1,a1,a6
    70ec:	00008067          	ret
    70f0:	fca37ee3          	bgeu	t1,a0,70cc <__umoddi3+0x400>
    70f4:	40c50633          	sub	a2,a0,a2
    70f8:	00c53533          	sltu	a0,a0,a2
    70fc:	011508b3          	add	a7,a0,a7
    7100:	411787b3          	sub	a5,a5,a7
    7104:	00060513          	mv	a0,a2
    7108:	fc5ff06f          	j	70cc <__umoddi3+0x400>
    710c:	010007b7          	lui	a5,0x1000
    7110:	02f67463          	bgeu	a2,a5,7138 <__umoddi3+0x46c>
    7114:	01065693          	srli	a3,a2,0x10
    7118:	01000713          	li	a4,16
    711c:	d1dff06f          	j	6e38 <__umoddi3+0x16c>
    7120:	00068513          	mv	a0,a3
    7124:	f39ff06f          	j	705c <__umoddi3+0x390>
    7128:	000e0793          	mv	a5,t3
    712c:	ef5ff06f          	j	7020 <__umoddi3+0x354>
    7130:	010787b3          	add	a5,a5,a6
    7134:	c39ff06f          	j	6d6c <__umoddi3+0xa0>
    7138:	01865693          	srli	a3,a2,0x18
    713c:	01800713          	li	a4,24
    7140:	cf9ff06f          	j	6e38 <__umoddi3+0x16c>
