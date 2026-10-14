
C:\Users\jinch\OneDrive\Competition\FPGA\Engine\build\platform_software\soc_game_live\soc_game_live.elf:     file format elf32-littleriscv


Disassembly of section .init:

00001000 <_start>:
    1000:	00007197          	auipc	gp,0x7
    1004:	0c818193          	addi	gp,gp,200 # 80c8 <__global_pointer$>

00001008 <init>:
    1008:	0001a117          	auipc	sp,0x1a
    100c:	cf810113          	addi	sp,sp,-776 # 1ad00 <__freertos_irq_stack_top>
    1010:	00006517          	auipc	a0,0x6
    1014:	32c50513          	addi	a0,a0,812 # 733c <sine>
    1018:	00006597          	auipc	a1,0x6
    101c:	32458593          	addi	a1,a1,804 # 733c <sine>
    1020:	82418613          	addi	a2,gp,-2012 # 78ec <__bss_start>
    1024:	00c5fc63          	bgeu	a1,a2,103c <init+0x34>
    1028:	00052283          	lw	t0,0(a0)
    102c:	0055a023          	sw	t0,0(a1)
    1030:	00450513          	addi	a0,a0,4
    1034:	00458593          	addi	a1,a1,4
    1038:	fec5e8e3          	bltu	a1,a2,1028 <init+0x20>
    103c:	82418513          	addi	a0,gp,-2012 # 78ec <__bss_start>
    1040:	00019597          	auipc	a1,0x19
    1044:	cb858593          	addi	a1,a1,-840 # 19cf8 <_end>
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
    106c:	5d00406f          	j	563c <game_run>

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
    1220:	345e0e13          	addi	t3,t3,837 # 32474345 <__freertos_irq_stack_top+0x32459645>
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
    125c:	0007a583          	lw	a1,0(a5) # 50000 <__freertos_irq_stack_top+0x35300>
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
    13fc:	03178793          	addi	a5,a5,49 # 44535031 <__freertos_irq_stack_top+0x4451a331>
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
    153c:	00c7a703          	lw	a4,12(a5) # 3000c <__freertos_irq_stack_top+0x1530c>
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
    1710:	ffe80893          	addi	a7,a6,-2 # fffe <__global_pointer$+0x7f36>
    1714:	fff70713          	addi	a4,a4,-1 # 7fff <game+0x34f>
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
    175c:	02000713          	li	a4,32
    1760:	06e69863          	bne	a3,a4,17d0 <validate+0xf4>
    1764:	00462703          	lw	a4,4(a2)
    1768:	06071863          	bnez	a4,17d8 <validate+0xfc>
    176c:	00052683          	lw	a3,0(a0)
    1770:	32474737          	lui	a4,0x32474
    1774:	34570713          	addi	a4,a4,837 # 32474345 <__freertos_irq_stack_top+0x32459645>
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
    1a88:	00072023          	sw	zero,0(a4) # 50000 <__freertos_irq_stack_top+0x35300>
    1a8c:	00010737          	lui	a4,0x10
    1a90:	ffe70713          	addi	a4,a4,-2 # fffe <__global_pointer$+0x7f36>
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
    1ac0:	01fd0693          	addi	a3,s10,31
    1ac4:	01f78b93          	addi	s7,a5,31
    1ac8:	0056d713          	srli	a4,a3,0x5
    1acc:	005bdb93          	srli	s7,s7,0x5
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
    1c68:	00585813          	srli	a6,a6,0x5
    1c6c:	00575713          	srli	a4,a4,0x5
    1c70:	fff50613          	addi	a2,a0,-1
    1c74:	fff88893          	addi	a7,a7,-1
    1c78:	0058d513          	srli	a0,a7,0x5
    1c7c:	00565613          	srli	a2,a2,0x5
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
    1e70:	fffa8a93          	addi	s5,s5,-1 # ffff <__global_pointer$+0x7f37>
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
    1f48:	15478793          	addi	a5,a5,340 # 504c4154 <__freertos_irq_stack_top+0x504a9454>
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
    1fd8:	00478793          	addi	a5,a5,4 # 10004 <__global_pointer$+0x7f3c>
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
    201c:	ffe78793          	addi	a5,a5,-2 # fffe <__global_pointer$+0x7f36>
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
    20f8:	115040ef          	jal	ra,6a0c <__udivdi3>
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
    2278:	04870713          	addi	a4,a4,72 # 12048 <__global_pointer$+0x9f80>
    227c:	00050793          	mv	a5,a0
    2280:	00e50733          	add	a4,a0,a4
    2284:	00078023          	sb	zero,0(a5)
    2288:	00178793          	addi	a5,a5,1
    228c:	fee79ce3          	bne	a5,a4,2284 <game_init+0x10>
    2290:	000127b7          	lui	a5,0x12
    2294:	00f507b3          	add	a5,a0,a5
    2298:	00b7a023          	sw	a1,0(a5) # 12000 <__global_pointer$+0x9f38>
    229c:	00059463          	bnez	a1,22a4 <game_init+0x30>
    22a0:	00100593          	li	a1,1
    22a4:	00b7a223          	sw	a1,4(a5)
    22a8:	00001737          	lui	a4,0x1
    22ac:	000127b7          	lui	a5,0x12
    22b0:	00f507b3          	add	a5,a0,a5
    22b4:	80070713          	addi	a4,a4,-2048 # 800 <CUSTOM2+0x7a5>
    22b8:	02e79b23          	sh	a4,54(a5) # 12036 <__global_pointer$+0x9f6e>
    22bc:	00010637          	lui	a2,0x10
    22c0:	00011737          	lui	a4,0x11
    22c4:	00e50733          	add	a4,a0,a4
    22c8:	7ff00793          	li	a5,2047
    22cc:	fff60613          	addi	a2,a2,-1 # ffff <__global_pointer$+0x7f37>
    22d0:	fff78693          	addi	a3,a5,-1
    22d4:	00f71023          	sh	a5,0(a4) # 11000 <__global_pointer$+0x8f38>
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
    2384:	0362d303          	lhu	t1,54(t0) # 12036 <__global_pointer$+0x9f6e>
    2388:	0a030a63          	beqz	t1,243c <game_spawn+0x120>
    238c:	fff30313          	addi	t1,t1,-1 # 3fff <game_assets_init+0x603>
    2390:	01031f93          	slli	t6,t1,0x10
    2394:	00009337          	lui	t1,0x9
    2398:	010fdf93          	srli	t6,t6,0x10
    239c:	80030313          	addi	t1,t1,-2048 # 8800 <__global_pointer$+0x738>
    23a0:	006f8333          	add	t1,t6,t1
    23a4:	00131313          	slli	t1,t1,0x1
    23a8:	006e0333          	add	t1,t3,t1
    23ac:	00035383          	lhu	t2,0(t1)
    23b0:	03f29b23          	sh	t6,54(t0)
    23b4:	002004b7          	lui	s1,0x200
    23b8:	00539413          	slli	s0,t2,0x5
    23bc:	008e0fb3          	add	t6,t3,s0
    23c0:	010fa303          	lw	t1,16(t6)
    23c4:	fff48493          	addi	s1,s1,-1 # 1fffff <__freertos_irq_stack_top+0x1e52ff>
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
    2420:	00178793          	addi	a5,a5,1 # 24001 <__freertos_irq_stack_top+0x9301>
    2424:	02f29a23          	sh	a5,52(t0)
    2428:	01ee0e33          	add	t3,t3,t5
    242c:	007e1023          	sh	t2,0(t3) # 50000 <__freertos_irq_stack_top+0x35300>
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
    2490:	33c30313          	addi	t1,t1,828 # 733c <sine>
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
    250c:	20c7c063          	blt	a5,a2,270c <game_sweep+0x20c>
    2510:	40f008b3          	neg	a7,a5
    2514:	01185663          	bge	a6,a7,2520 <game_sweep+0x20>
    2518:	00000513          	li	a0,0
    251c:	1f164863          	blt	a2,a7,270c <game_sweep+0x20c>
    2520:	00b7d663          	bge	a5,a1,252c <game_sweep+0x2c>
    2524:	00000513          	li	a0,0
    2528:	1ed7c263          	blt	a5,a3,270c <game_sweep+0x20c>
    252c:	1d15cc63          	blt	a1,a7,2704 <game_sweep+0x204>
    2530:	41060533          	sub	a0,a2,a6
    2534:	41f85f93          	srai	t6,a6,0x1f
    2538:	41f65313          	srai	t1,a2,0x1f
    253c:	00a63f33          	sltu	t5,a2,a0
    2540:	41f30333          	sub	t1,t1,t6
    2544:	41e30333          	sub	t1,t1,t5
    2548:	fe010113          	addi	sp,sp,-32
    254c:	02a30f33          	mul	t5,t1,a0
    2550:	00912c23          	sw	s1,24(sp)
    2554:	40b688b3          	sub	a7,a3,a1
    2558:	00812e23          	sw	s0,28(sp)
    255c:	41f6de13          	srai	t3,a3,0x1f
    2560:	41f5d413          	srai	s0,a1,0x1f
    2564:	0116beb3          	sltu	t4,a3,a7
    2568:	408e0e33          	sub	t3,t3,s0
    256c:	41de0e33          	sub	t3,t3,t4
    2570:	01212a23          	sw	s2,20(sp)
    2574:	02a534b3          	mulhu	s1,a0,a0
    2578:	001f1f13          	slli	t5,t5,0x1
    257c:	01312823          	sw	s3,16(sp)
    2580:	01412623          	sw	s4,12(sp)
    2584:	01512423          	sw	s5,8(sp)
    2588:	031e03b3          	mul	t2,t3,a7
    258c:	009f0f33          	add	t5,t5,s1
    2590:	02a50eb3          	mul	t4,a0,a0
    2594:	00139393          	slli	t2,t2,0x1
    2598:	031882b3          	mul	t0,a7,a7
    259c:	0318b4b3          	mulhu	s1,a7,a7
    25a0:	005e82b3          	add	t0,t4,t0
    25a4:	01d2beb3          	sltu	t4,t0,t4
    25a8:	009383b3          	add	t2,t2,s1
    25ac:	007f0f33          	add	t5,t5,t2
    25b0:	01ee8eb3          	add	t4,t4,t5
    25b4:	01d2ef33          	or	t5,t0,t4
    25b8:	02e70933          	mul	s2,a4,a4
    25bc:	02f783b3          	mul	t2,a5,a5
    25c0:	02e73733          	mulhu	a4,a4,a4
    25c4:	02f7b7b3          	mulhu	a5,a5,a5
    25c8:	1a0f0e63          	beqz	t5,2784 <game_sweep+0x284>
    25cc:	03030f33          	mul	t5,t1,a6
    25d0:	02af84b3          	mul	s1,t6,a0
    25d4:	02be0a33          	mul	s4,t3,a1
    25d8:	01e484b3          	add	s1,s1,t5
    25dc:	02a83ab3          	mulhu	s5,a6,a0
    25e0:	031409b3          	mul	s3,s0,a7
    25e4:	015484b3          	add	s1,s1,s5
    25e8:	02a80f33          	mul	t5,a6,a0
    25ec:	014989b3          	add	s3,s3,s4
    25f0:	0315bab3          	mulhu	s5,a1,a7
    25f4:	03158a33          	mul	s4,a1,a7
    25f8:	015989b3          	add	s3,s3,s5
    25fc:	013484b3          	add	s1,s1,s3
    2600:	014f0a33          	add	s4,t5,s4
    2604:	01ea3f33          	sltu	t5,s4,t5
    2608:	009f0f33          	add	t5,t5,s1
    260c:	100f5263          	bgez	t5,2710 <game_sweep+0x210>
    2610:	014034b3          	snez	s1,s4
    2614:	41e00f33          	neg	t5,t5
    2618:	409f0f33          	sub	t5,t5,s1
    261c:	41400a33          	neg	s4,s4
    2620:	17df5e63          	bge	t5,t4,279c <game_sweep+0x29c>
    2624:	031f8fb3          	mul	t6,t6,a7
    2628:	00100693          	li	a3,1
    262c:	030e0e33          	mul	t3,t3,a6
    2630:	02a40433          	mul	s0,s0,a0
    2634:	01cf8633          	add	a2,t6,t3
    2638:	02b30333          	mul	t1,t1,a1
    263c:	03180f33          	mul	t5,a6,a7
    2640:	006404b3          	add	s1,s0,t1
    2644:	031838b3          	mulhu	a7,a6,a7
    2648:	02a58833          	mul	a6,a1,a0
    264c:	01160633          	add	a2,a2,a7
    2650:	02a5b533          	mulhu	a0,a1,a0
    2654:	410f05b3          	sub	a1,t5,a6
    2658:	00bf39b3          	sltu	s3,t5,a1
    265c:	00a484b3          	add	s1,s1,a0
    2660:	40960633          	sub	a2,a2,s1
    2664:	41360633          	sub	a2,a2,s3
    2668:	02b60633          	mul	a2,a2,a1
    266c:	032e84b3          	mul	s1,t4,s2
    2670:	00161613          	slli	a2,a2,0x1
    2674:	02570733          	mul	a4,a4,t0
    2678:	02b5ba33          	mulhu	s4,a1,a1
    267c:	00e484b3          	add	s1,s1,a4
    2680:	0322b9b3          	mulhu	s3,t0,s2
    2684:	01460733          	add	a4,a2,s4
    2688:	01348633          	add	a2,s1,s3
    268c:	02b585b3          	mul	a1,a1,a1
    2690:	03228933          	mul	s2,t0,s2
    2694:	10e64063          	blt	a2,a4,2794 <game_sweep+0x294>
    2698:	0ec70c63          	beq	a4,a2,2790 <game_sweep+0x290>
    269c:	01cf8633          	add	a2,t6,t3
    26a0:	00640433          	add	s0,s0,t1
    26a4:	410f05b3          	sub	a1,t5,a6
    26a8:	00a40433          	add	s0,s0,a0
    26ac:	01160633          	add	a2,a2,a7
    26b0:	00bf3f33          	sltu	t5,t5,a1
    26b4:	40860633          	sub	a2,a2,s0
    26b8:	41e60633          	sub	a2,a2,t5
    26bc:	02b60633          	mul	a2,a2,a1
    26c0:	00068713          	mv	a4,a3
    26c4:	00100513          	li	a0,1
    26c8:	025787b3          	mul	a5,a5,t0
    26cc:	00161693          	slli	a3,a2,0x1
    26d0:	027e8eb3          	mul	t4,t4,t2
    26d4:	02b5b833          	mulhu	a6,a1,a1
    26d8:	00fe8eb3          	add	t4,t4,a5
    26dc:	0272b633          	mulhu	a2,t0,t2
    26e0:	010687b3          	add	a5,a3,a6
    26e4:	00ce8eb3          	add	t4,t4,a2
    26e8:	02b585b3          	mul	a1,a1,a1
    26ec:	027282b3          	mul	t0,t0,t2
    26f0:	00fec663          	blt	t4,a5,26fc <game_sweep+0x1fc>
    26f4:	05d79e63          	bne	a5,t4,2750 <game_sweep+0x250>
    26f8:	04b2fc63          	bgeu	t0,a1,2750 <game_sweep+0x250>
    26fc:	00000513          	li	a0,0
    2700:	0500006f          	j	2750 <game_sweep+0x250>
    2704:	00000513          	li	a0,0
    2708:	e316d4e3          	bge	a3,a7,2530 <game_sweep+0x30>
    270c:	00008067          	ret
    2710:	02b586b3          	mul	a3,a1,a1
    2714:	00100613          	li	a2,1
    2718:	03080533          	mul	a0,a6,a6
    271c:	02b595b3          	mulh	a1,a1,a1
    2720:	00a68533          	add	a0,a3,a0
    2724:	00d536b3          	sltu	a3,a0,a3
    2728:	00050893          	mv	a7,a0
    272c:	03081833          	mulh	a6,a6,a6
    2730:	010585b3          	add	a1,a1,a6
    2734:	00b686b3          	add	a3,a3,a1
    2738:	04d74263          	blt	a4,a3,277c <game_sweep+0x27c>
    273c:	02e68e63          	beq	a3,a4,2778 <game_sweep+0x278>
    2740:	00060713          	mv	a4,a2
    2744:	00100513          	li	a0,1
    2748:	fad7cae3          	blt	a5,a3,26fc <game_sweep+0x1fc>
    274c:	0af68863          	beq	a3,a5,27fc <game_sweep+0x2fc>
    2750:	01c12403          	lw	s0,28(sp)
    2754:	00151513          	slli	a0,a0,0x1
    2758:	01812483          	lw	s1,24(sp)
    275c:	01412903          	lw	s2,20(sp)
    2760:	01012983          	lw	s3,16(sp)
    2764:	00c12a03          	lw	s4,12(sp)
    2768:	00812a83          	lw	s5,8(sp)
    276c:	00e56533          	or	a0,a0,a4
    2770:	02010113          	addi	sp,sp,32
    2774:	00008067          	ret
    2778:	fca974e3          	bgeu	s2,a0,2740 <game_sweep+0x240>
    277c:	00000613          	li	a2,0
    2780:	fc1ff06f          	j	2740 <game_sweep+0x240>
    2784:	02b586b3          	mul	a3,a1,a1
    2788:	00100613          	li	a2,1
    278c:	f8dff06f          	j	2718 <game_sweep+0x218>
    2790:	f0b976e3          	bgeu	s2,a1,269c <game_sweep+0x19c>
    2794:	00000693          	li	a3,0
    2798:	f05ff06f          	j	269c <game_sweep+0x19c>
    279c:	01ee9463          	bne	t4,t5,27a4 <game_sweep+0x2a4>
    27a0:	e85a62e3          	bltu	s4,t0,2624 <game_sweep+0x124>
    27a4:	02c60533          	mul	a0,a2,a2
    27a8:	00100593          	li	a1,1
    27ac:	02d68833          	mul	a6,a3,a3
    27b0:	02c61633          	mulh	a2,a2,a2
    27b4:	01050333          	add	t1,a0,a6
    27b8:	00a338b3          	sltu	a7,t1,a0
    27bc:	02d696b3          	mulh	a3,a3,a3
    27c0:	00d60e33          	add	t3,a2,a3
    27c4:	01c888b3          	add	a7,a7,t3
    27c8:	05175063          	bge	a4,a7,2808 <game_sweep+0x308>
    27cc:	00000593          	li	a1,0
    27d0:	01050833          	add	a6,a0,a6
    27d4:	00a83533          	sltu	a0,a6,a0
    27d8:	00d606b3          	add	a3,a2,a3
    27dc:	00d506b3          	add	a3,a0,a3
    27e0:	00058713          	mv	a4,a1
    27e4:	00100513          	li	a0,1
    27e8:	f0d7cae3          	blt	a5,a3,26fc <game_sweep+0x1fc>
    27ec:	f6f692e3          	bne	a3,a5,2750 <game_sweep+0x250>
    27f0:	f703f0e3          	bgeu	t2,a6,2750 <game_sweep+0x250>
    27f4:	00000513          	li	a0,0
    27f8:	f59ff06f          	j	2750 <game_sweep+0x250>
    27fc:	f513fae3          	bgeu	t2,a7,2750 <game_sweep+0x250>
    2800:	00000513          	li	a0,0
    2804:	f4dff06f          	j	2750 <game_sweep+0x250>
    2808:	fce894e3          	bne	a7,a4,27d0 <game_sweep+0x2d0>
    280c:	fc6972e3          	bgeu	s2,t1,27d0 <game_sweep+0x2d0>
    2810:	fbdff06f          	j	27cc <game_sweep+0x2cc>

00002814 <game_step_events>:
    2814:	f8010113          	addi	sp,sp,-128
    2818:	06812c23          	sw	s0,120(sp)
    281c:	06912a23          	sw	s1,116(sp)
    2820:	07212823          	sw	s2,112(sp)
    2824:	07412423          	sw	s4,104(sp)
    2828:	07612023          	sw	s6,96(sp)
    282c:	05812c23          	sw	s8,88(sp)
    2830:	06112e23          	sw	ra,124(sp)
    2834:	07312623          	sw	s3,108(sp)
    2838:	07512223          	sw	s5,100(sp)
    283c:	05712e23          	sw	s7,92(sp)
    2840:	05912a23          	sw	s9,84(sp)
    2844:	05a12823          	sw	s10,80(sp)
    2848:	05b12623          	sw	s11,76(sp)
    284c:	00068a13          	mv	s4,a3
    2850:	00050413          	mv	s0,a0
    2854:	00058c13          	mv	s8,a1
    2858:	00060913          	mv	s2,a2
    285c:	00070b13          	mv	s6,a4
    2860:	00000493          	li	s1,0
    2864:	00068663          	beqz	a3,2870 <game_step_events+0x5c>
    2868:	000680e7          	jalr	a3
    286c:	00050493          	mv	s1,a0
    2870:	000127b7          	lui	a5,0x12
    2874:	00f40733          	add	a4,s0,a5
    2878:	00872683          	lw	a3,8(a4)
    287c:	01872823          	sw	s8,16(a4)
    2880:	10097a93          	andi	s5,s2,256
    2884:	00168693          	addi	a3,a3,1
    2888:	00d72423          	sw	a3,8(a4)
    288c:	7c0a9663          	bnez	s5,3058 <game_step_events+0x844>
    2890:	08097793          	andi	a5,s2,128
    2894:	04274683          	lbu	a3,66(a4)
    2898:	08078063          	beqz	a5,2918 <game_step_events+0x104>
    289c:	04374783          	lbu	a5,67(a4)
    28a0:	06079c63          	bnez	a5,2918 <game_step_events+0x104>
    28a4:	0016c793          	xori	a5,a3,1
    28a8:	04f70123          	sb	a5,66(a4)
    28ac:	00100793          	li	a5,1
    28b0:	08f68063          	beq	a3,a5,2930 <game_step_events+0x11c>
    28b4:	00000a93          	li	s5,0
    28b8:	00000913          	li	s2,0
    28bc:	020b0063          	beqz	s6,28dc <game_step_events+0xc8>
    28c0:	012b2223          	sw	s2,4(s6)
    28c4:	015b2423          	sw	s5,8(s6)
    28c8:	00000513          	li	a0,0
    28cc:	000a0663          	beqz	s4,28d8 <game_step_events+0xc4>
    28d0:	000a00e7          	jalr	s4
    28d4:	40950533          	sub	a0,a0,s1
    28d8:	00ab2023          	sw	a0,0(s6)
    28dc:	07c12083          	lw	ra,124(sp)
    28e0:	07812403          	lw	s0,120(sp)
    28e4:	07412483          	lw	s1,116(sp)
    28e8:	07012903          	lw	s2,112(sp)
    28ec:	06c12983          	lw	s3,108(sp)
    28f0:	06812a03          	lw	s4,104(sp)
    28f4:	06412a83          	lw	s5,100(sp)
    28f8:	06012b03          	lw	s6,96(sp)
    28fc:	05c12b83          	lw	s7,92(sp)
    2900:	05812c03          	lw	s8,88(sp)
    2904:	05412c83          	lw	s9,84(sp)
    2908:	05012d03          	lw	s10,80(sp)
    290c:	04c12d83          	lw	s11,76(sp)
    2910:	08010113          	addi	sp,sp,128
    2914:	00008067          	ret
    2918:	f8069ee3          	bnez	a3,28b4 <game_step_events+0xa0>
    291c:	000127b7          	lui	a5,0x12
    2920:	00f407b3          	add	a5,s0,a5
    2924:	0437c703          	lbu	a4,67(a5) # 12043 <__global_pointer$+0x9f7b>
    2928:	00100793          	li	a5,1
    292c:	f8f704e3          	beq	a4,a5,28b4 <game_step_events+0xa0>
    2930:	00012737          	lui	a4,0x12
    2934:	00e40733          	add	a4,s0,a4
    2938:	02c72803          	lw	a6,44(a4) # 1202c <__global_pointer$+0x9f64>
    293c:	03072703          	lw	a4,48(a4)
    2940:	01bc1793          	slli	a5,s8,0x1b
    2944:	001c5613          	srli	a2,s8,0x1
    2948:	003c5693          	srli	a3,s8,0x3
    294c:	002c5593          	srli	a1,s8,0x2
    2950:	41f7d793          	srai	a5,a5,0x1f
    2954:	00167613          	andi	a2,a2,1
    2958:	001c7513          	andi	a0,s8,1
    295c:	0016f693          	andi	a3,a3,1
    2960:	0015f593          	andi	a1,a1,1
    2964:	c007f793          	andi	a5,a5,-1024
    2968:	02e12223          	sw	a4,36(sp)
    296c:	03012023          	sw	a6,32(sp)
    2970:	40a60733          	sub	a4,a2,a0
    2974:	40b686b3          	sub	a3,a3,a1
    2978:	60078793          	addi	a5,a5,1536
    297c:	00a60463          	beq	a2,a0,2984 <game_step_events+0x170>
    2980:	7c069263          	bnez	a3,3144 <game_step_events+0x930>
    2984:	02e78733          	mul	a4,a5,a4
    2988:	02012503          	lw	a0,32(sp)
    298c:	00012637          	lui	a2,0x12
    2990:	0003b5b7          	lui	a1,0x3b
    2994:	00c40633          	add	a2,s0,a2
    2998:	00a70733          	add	a4,a4,a0
    299c:	00e5d463          	bge	a1,a4,29a4 <game_step_events+0x190>
    29a0:	0003b737          	lui	a4,0x3b
    29a4:	000015b7          	lui	a1,0x1
    29a8:	00b75463          	bge	a4,a1,29b0 <game_step_events+0x19c>
    29ac:	00001737          	lui	a4,0x1
    29b0:	02d787b3          	mul	a5,a5,a3
    29b4:	02e62623          	sw	a4,44(a2) # 1202c <__global_pointer$+0x9f64>
    29b8:	02412603          	lw	a2,36(sp)
    29bc:	000126b7          	lui	a3,0x12
    29c0:	0002c737          	lui	a4,0x2c
    29c4:	00d406b3          	add	a3,s0,a3
    29c8:	00c787b3          	add	a5,a5,a2
    29cc:	00f75463          	bge	a4,a5,29d4 <game_step_events+0x1c0>
    29d0:	0002c7b7          	lui	a5,0x2c
    29d4:	00001737          	lui	a4,0x1
    29d8:	00e7d463          	bge	a5,a4,29e0 <game_step_events+0x1cc>
    29dc:	000017b7          	lui	a5,0x1
    29e0:	00012737          	lui	a4,0x12
    29e4:	00e40733          	add	a4,s0,a4
    29e8:	03875603          	lhu	a2,56(a4) # 12038 <__global_pointer$+0x9f70>
    29ec:	02f6a823          	sw	a5,48(a3) # 12030 <__global_pointer$+0x9f68>
    29f0:	00060663          	beqz	a2,29fc <game_step_events+0x1e8>
    29f4:	fff60613          	addi	a2,a2,-1
    29f8:	02c71c23          	sh	a2,56(a4)
    29fc:	04097913          	andi	s2,s2,64
    2a00:	06090663          	beqz	s2,2a6c <game_step_events+0x258>
    2a04:	000125b7          	lui	a1,0x12
    2a08:	00b405b3          	add	a1,s0,a1
    2a0c:	0415c783          	lbu	a5,65(a1) # 12041 <__global_pointer$+0x9f79>
    2a10:	04078e63          	beqz	a5,2a6c <game_step_events+0x258>
    2a14:	fff78793          	addi	a5,a5,-1 # fff <CUSTOM2+0xfa4>
    2a18:	0345d683          	lhu	a3,52(a1)
    2a1c:	04f580a3          	sb	a5,65(a1)
    2a20:	07800793          	li	a5,120
    2a24:	02f59c23          	sh	a5,56(a1)
    2a28:	04068263          	beqz	a3,2a6c <game_step_events+0x258>
    2a2c:	00009337          	lui	t1,0x9
    2a30:	00000613          	li	a2,0
    2a34:	000108b7          	lui	a7,0x10
    2a38:	00008e37          	lui	t3,0x8
    2a3c:	80030313          	addi	t1,t1,-2048 # 8800 <__global_pointer$+0x738>
    2a40:	00161793          	slli	a5,a2,0x1
    2a44:	00f407b3          	add	a5,s0,a5
    2a48:	011787b3          	add	a5,a5,a7
    2a4c:	0007d503          	lhu	a0,0(a5)
    2a50:	00551713          	slli	a4,a0,0x5
    2a54:	00e40733          	add	a4,s0,a4
    2a58:	01a74803          	lbu	a6,26(a4)
    2a5c:	70080063          	beqz	a6,315c <game_step_events+0x948>
    2a60:	0345d683          	lhu	a3,52(a1)
    2a64:	00160613          	addi	a2,a2,1
    2a68:	fcd66ce3          	bltu	a2,a3,2a40 <game_step_events+0x22c>
    2a6c:	740a0a63          	beqz	s4,31c0 <game_step_events+0x9ac>
    2a70:	000a00e7          	jalr	s4
    2a74:	00a12c23          	sw	a0,24(sp)
    2a78:	000127b7          	lui	a5,0x12
    2a7c:	00f407b3          	add	a5,s0,a5
    2a80:	03e7d703          	lhu	a4,62(a5) # 1203e <__global_pointer$+0x9f76>
    2a84:	00c7ad83          	lw	s11,12(a5)
    2a88:	0447dd03          	lhu	s10,68(a5)
    2a8c:	44070063          	beqz	a4,2ecc <game_step_events+0x6b8>
    2a90:	fff70713          	addi	a4,a4,-1
    2a94:	01071713          	slli	a4,a4,0x10
    2a98:	01075713          	srli	a4,a4,0x10
    2a9c:	02e79f23          	sh	a4,62(a5)
    2aa0:	68070c63          	beqz	a4,3138 <game_step_events+0x924>
    2aa4:	00012737          	lui	a4,0x12
    2aa8:	00e40733          	add	a4,s0,a4
    2aac:	03a75783          	lhu	a5,58(a4) # 1203a <__global_pointer$+0x9f72>
    2ab0:	020c7c13          	andi	s8,s8,32
    2ab4:	3a078a63          	beqz	a5,2e68 <game_step_events+0x654>
    2ab8:	fff78793          	addi	a5,a5,-1
    2abc:	01079793          	slli	a5,a5,0x10
    2ac0:	0107d793          	srli	a5,a5,0x10
    2ac4:	02f71d23          	sh	a5,58(a4)
    2ac8:	000c0463          	beqz	s8,2ad0 <game_step_events+0x2bc>
    2acc:	3a078063          	beqz	a5,2e6c <game_step_events+0x658>
    2ad0:	3e0a0063          	beqz	s4,2eb0 <game_step_events+0x69c>
    2ad4:	000a00e7          	jalr	s4
    2ad8:	01812783          	lw	a5,24(sp)
    2adc:	40f50933          	sub	s2,a0,a5
    2ae0:	000a00e7          	jalr	s4
    2ae4:	000127b7          	lui	a5,0x12
    2ae8:	00f407b3          	add	a5,s0,a5
    2aec:	0347d983          	lhu	s3,52(a5) # 12034 <__global_pointer$+0x9f6c>
    2af0:	02a12e23          	sw	a0,60(sp)
    2af4:	18098663          	beqz	s3,2c80 <game_step_events+0x46c>
    2af8:	00009c37          	lui	s8,0x9
    2afc:	00000c93          	li	s9,0
    2b00:	00012837          	lui	a6,0x12
    2b04:	800c0793          	addi	a5,s8,-2048 # 8800 <__global_pointer$+0x738>
    2b08:	02912623          	sw	s1,44(sp)
    2b0c:	00010d37          	lui	s10,0x10
    2b10:	01040db3          	add	s11,s0,a6
    2b14:	00f12c23          	sw	a5,24(sp)
    2b18:	03512423          	sw	s5,40(sp)
    2b1c:	000c8493          	mv	s1,s9
    2b20:	03212823          	sw	s2,48(sp)
    2b24:	03412a23          	sw	s4,52(sp)
    2b28:	03612c23          	sw	s6,56(sp)
    2b2c:	00149313          	slli	t1,s1,0x1
    2b30:	00640a33          	add	s4,s0,t1
    2b34:	01aa07b3          	add	a5,s4,s10
    2b38:	0007d903          	lhu	s2,0(a5)
    2b3c:	00100713          	li	a4,1
    2b40:	00591a93          	slli	s5,s2,0x5
    2b44:	015407b3          	add	a5,s0,s5
    2b48:	01c7cc03          	lbu	s8,28(a5)
    2b4c:	0007a503          	lw	a0,0(a5)
    2b50:	0047a583          	lw	a1,4(a5)
    2b54:	00c7ae83          	lw	t4,12(a5)
    2b58:	2aec0263          	beq	s8,a4,2dfc <game_step_events+0x5e8>
    2b5c:	0087ab83          	lw	s7,8(a5)
    2b60:	01750bb3          	add	s7,a0,s7
    2b64:	01d58b33          	add	s6,a1,t4
    2b68:	0177a023          	sw	s7,0(a5)
    2b6c:	0167a223          	sw	s6,4(a5)
    2b70:	015407b3          	add	a5,s0,s5
    2b74:	0167d703          	lhu	a4,22(a5)
    2b78:	01a7c683          	lbu	a3,26(a5)
    2b7c:	00002837          	lui	a6,0x2
    2b80:	00170713          	addi	a4,a4,1
    2b84:	00e79b23          	sh	a4,22(a5)
    2b88:	010b8cb3          	add	s9,s7,a6
    2b8c:	10069c63          	bnez	a3,2ca4 <game_step_events+0x490>
    2b90:	80080793          	addi	a5,a6,-2048 # 1800 <engine_scene_submit+0x20>
    2b94:	02412803          	lw	a6,36(sp)
    2b98:	030da683          	lw	a3,48(s11)
    2b9c:	02cda603          	lw	a2,44(s11)
    2ba0:	410585b3          	sub	a1,a1,a6
    2ba4:	02012803          	lw	a6,32(sp)
    2ba8:	70000713          	li	a4,1792
    2bac:	40db06b3          	sub	a3,s6,a3
    2bb0:	40cb8633          	sub	a2,s7,a2
    2bb4:	41050533          	sub	a0,a0,a6
    2bb8:	949ff0ef          	jal	ra,2500 <game_sweep>
    2bbc:	00157793          	andi	a5,a0,1
    2bc0:	18078463          	beqz	a5,2d48 <game_step_events+0x534>
    2bc4:	038dd783          	lhu	a5,56(s11)
    2bc8:	18079063          	bnez	a5,2d48 <game_step_events+0x534>
    2bcc:	046dc783          	lbu	a5,70(s11)
    2bd0:	16079c63          	bnez	a5,2d48 <game_step_events+0x534>
    2bd4:	040dc783          	lbu	a5,64(s11)
    2bd8:	024da703          	lw	a4,36(s11)
    2bdc:	fff78793          	addi	a5,a5,-1
    2be0:	00170713          	addi	a4,a4,1
    2be4:	0ff7f793          	zext.b	a5,a5
    2be8:	02eda223          	sw	a4,36(s11)
    2bec:	07800713          	li	a4,120
    2bf0:	04fd8023          	sb	a5,64(s11)
    2bf4:	02ed9c23          	sh	a4,56(s11)
    2bf8:	00079663          	bnez	a5,2c04 <game_step_events+0x3f0>
    2bfc:	00100793          	li	a5,1
    2c00:	04fd81a3          	sb	a5,67(s11)
    2c04:	fff98993          	addi	s3,s3,-1
    2c08:	01099993          	slli	s3,s3,0x10
    2c0c:	0109d993          	srli	s3,s3,0x10
    2c10:	000087b7          	lui	a5,0x8
    2c14:	00f987b3          	add	a5,s3,a5
    2c18:	00179793          	slli	a5,a5,0x1
    2c1c:	00f407b3          	add	a5,s0,a5
    2c20:	0007d703          	lhu	a4,0(a5) # 8000 <game+0x350>
    2c24:	01aa0333          	add	t1,s4,s10
    2c28:	033d9a23          	sh	s3,52(s11)
    2c2c:	00571793          	slli	a5,a4,0x5
    2c30:	00e31023          	sh	a4,0(t1)
    2c34:	00f407b3          	add	a5,s0,a5
    2c38:	00979c23          	sh	s1,24(a5)
    2c3c:	01540e33          	add	t3,s0,s5
    2c40:	000e0f23          	sb	zero,30(t3) # 801e <game+0x36e>
    2c44:	036dd703          	lhu	a4,54(s11)
    2c48:	01812783          	lw	a5,24(sp)
    2c4c:	00f707b3          	add	a5,a4,a5
    2c50:	00179793          	slli	a5,a5,0x1
    2c54:	00170713          	addi	a4,a4,1
    2c58:	02ed9b23          	sh	a4,54(s11)
    2c5c:	00f407b3          	add	a5,s0,a5
    2c60:	01279023          	sh	s2,0(a5)
    2c64:	ed34e4e3          	bltu	s1,s3,2b2c <game_step_events+0x318>
    2c68:	03412a03          	lw	s4,52(sp)
    2c6c:	02812a83          	lw	s5,40(sp)
    2c70:	02c12483          	lw	s1,44(sp)
    2c74:	03012903          	lw	s2,48(sp)
    2c78:	03812b03          	lw	s6,56(sp)
    2c7c:	000a0863          	beqz	s4,2c8c <game_step_events+0x478>
    2c80:	000a00e7          	jalr	s4
    2c84:	03c12783          	lw	a5,60(sp)
    2c88:	40f50ab3          	sub	s5,a0,a5
    2c8c:	000127b7          	lui	a5,0x12
    2c90:	00f407b3          	add	a5,s0,a5
    2c94:	00c7a703          	lw	a4,12(a5) # 1200c <__global_pointer$+0x9f44>
    2c98:	00170713          	addi	a4,a4,1
    2c9c:	00e7a623          	sw	a4,12(a5)
    2ca0:	c1dff06f          	j	28bc <game_step_events+0xa8>
    2ca4:	03cdd283          	lhu	t0,60(s11)
    2ca8:	00512e23          	sw	t0,28(sp)
    2cac:	06028a63          	beqz	t0,2d20 <game_step_events+0x50c>
    2cb0:	00002737          	lui	a4,0x2
    2cb4:	ffffa837          	lui	a6,0xffffa
    2cb8:	fffe28b7          	lui	a7,0xfffe2
    2cbc:	f0070793          	addi	a5,a4,-256 # 1f00 <engine_build_tiles+0x4dc>
    2cc0:	00078713          	mv	a4,a5
    2cc4:	010b06b3          	add	a3,s6,a6
    2cc8:	011b8633          	add	a2,s7,a7
    2ccc:	010585b3          	add	a1,a1,a6
    2cd0:	01150533          	add	a0,a0,a7
    2cd4:	82dff0ef          	jal	ra,2500 <game_sweep>
    2cd8:	01c12283          	lw	t0,28(sp)
    2cdc:	0e050e63          	beqz	a0,2dd8 <game_step_events+0x5c4>
    2ce0:	014da783          	lw	a5,20(s11)
    2ce4:	fff28293          	addi	t0,t0,-1
    2ce8:	01029293          	slli	t0,t0,0x10
    2cec:	0102d293          	srli	t0,t0,0x10
    2cf0:	06478713          	addi	a4,a5,100
    2cf4:	00edaa23          	sw	a4,20(s11)
    2cf8:	025d9e23          	sh	t0,60(s11)
    2cfc:	f00294e3          	bnez	t0,2c04 <game_step_events+0x3f0>
    2d00:	028da703          	lw	a4,40(s11)
    2d04:	44c78793          	addi	a5,a5,1100
    2d08:	00fdaa23          	sw	a5,20(s11)
    2d0c:	00170713          	addi	a4,a4,1
    2d10:	0b400793          	li	a5,180
    2d14:	02eda423          	sw	a4,40(s11)
    2d18:	02fd9f23          	sh	a5,62(s11)
    2d1c:	ee9ff06f          	j	2c04 <game_step_events+0x3f0>
    2d20:	000407b7          	lui	a5,0x40
    2d24:	0797f663          	bgeu	a5,s9,2d90 <game_step_events+0x57c>
    2d28:	01ab8bb3          	add	s7,s7,s10
    2d2c:	0005c7b7          	lui	a5,0x5c
    2d30:	0d77f063          	bgeu	a5,s7,2df0 <game_step_events+0x5dc>
    2d34:	01540733          	add	a4,s0,s5
    2d38:	01475783          	lhu	a5,20(a4)
    2d3c:	fff78793          	addi	a5,a5,-1 # 5bfff <__freertos_irq_stack_top+0x412ff>
    2d40:	00f71a23          	sh	a5,20(a4)
    2d44:	ec1ff06f          	j	2c04 <game_step_events+0x3f0>
    2d48:	00357513          	andi	a0,a0,3
    2d4c:	00200793          	li	a5,2
    2d50:	fcf518e3          	bne	a0,a5,2d20 <game_step_events+0x50c>
    2d54:	015407b3          	add	a5,s0,s5
    2d58:	01d7c703          	lbu	a4,29(a5)
    2d5c:	06071e63          	bnez	a4,2dd8 <game_step_events+0x5c4>
    2d60:	00100713          	li	a4,1
    2d64:	00e78ea3          	sb	a4,29(a5)
    2d68:	000127b7          	lui	a5,0x12
    2d6c:	00f407b3          	add	a5,s0,a5
    2d70:	0187a683          	lw	a3,24(a5) # 12018 <__global_pointer$+0x9f50>
    2d74:	0147a703          	lw	a4,20(a5)
    2d78:	00040637          	lui	a2,0x40
    2d7c:	00168693          	addi	a3,a3,1
    2d80:	00a70713          	addi	a4,a4,10
    2d84:	00d7ac23          	sw	a3,24(a5)
    2d88:	00e7aa23          	sw	a4,20(a5)
    2d8c:	05966a63          	bltu	a2,s9,2de0 <game_step_events+0x5cc>
    2d90:	ffffe7b7          	lui	a5,0xffffe
    2d94:	08fb4663          	blt	s6,a5,2e20 <game_step_events+0x60c>
    2d98:	0002f7b7          	lui	a5,0x2f
    2d9c:	0b67d663          	bge	a5,s6,2e48 <game_step_events+0x634>
    2da0:	0003d7b7          	lui	a5,0x3d
    2da4:	f967c8e3          	blt	a5,s6,2d34 <game_step_events+0x520>
    2da8:	01540733          	add	a4,s0,s5
    2dac:	01475783          	lhu	a5,20(a4)
    2db0:	fff78793          	addi	a5,a5,-1 # 3cfff <__freertos_irq_stack_top+0x222ff>
    2db4:	01079793          	slli	a5,a5,0x10
    2db8:	0107d793          	srli	a5,a5,0x10
    2dbc:	00f71a23          	sh	a5,20(a4)
    2dc0:	e40782e3          	beqz	a5,2c04 <game_step_events+0x3f0>
    2dc4:	e40c00e3          	beqz	s8,2c04 <game_step_events+0x3f0>
    2dc8:	034dd983          	lhu	s3,52(s11)
    2dcc:	00148493          	addi	s1,s1,1
    2dd0:	d534eee3          	bltu	s1,s3,2b2c <game_step_events+0x318>
    2dd4:	e95ff06f          	j	2c68 <game_step_events+0x454>
    2dd8:	000407b7          	lui	a5,0x40
    2ddc:	fb97fae3          	bgeu	a5,s9,2d90 <game_step_events+0x57c>
    2de0:	000107b7          	lui	a5,0x10
    2de4:	00fb87b3          	add	a5,s7,a5
    2de8:	0005c737          	lui	a4,0x5c
    2dec:	f4f764e3          	bltu	a4,a5,2d34 <game_step_events+0x520>
    2df0:	ffff07b7          	lui	a5,0xffff0
    2df4:	f4fb40e3          	blt	s6,a5,2d34 <game_step_events+0x520>
    2df8:	fa9ff06f          	j	2da0 <game_step_events+0x58c>
    2dfc:	0167d703          	lhu	a4,22(a5) # ffff0016 <__freertos_irq_stack_top+0xfffd5316>
    2e00:	01e00693          	li	a3,30
    2e04:	0087ab83          	lw	s7,8(a5)
    2e08:	d4d71ce3          	bne	a4,a3,2b60 <game_step_events+0x34c>
    2e0c:	41d00eb3          	neg	t4,t4
    2e10:	41700bb3          	neg	s7,s7
    2e14:	01d7a623          	sw	t4,12(a5)
    2e18:	0177a423          	sw	s7,8(a5)
    2e1c:	d45ff06f          	j	2b60 <game_step_events+0x34c>
    2e20:	ffff07b7          	lui	a5,0xffff0
    2e24:	f0fb48e3          	blt	s6,a5,2d34 <game_step_events+0x520>
    2e28:	01540733          	add	a4,s0,s5
    2e2c:	01475783          	lhu	a5,20(a4) # 5c014 <__freertos_irq_stack_top+0x41314>
    2e30:	fff78793          	addi	a5,a5,-1 # fffeffff <__freertos_irq_stack_top+0xfffd52ff>
    2e34:	01079793          	slli	a5,a5,0x10
    2e38:	0107d793          	srli	a5,a5,0x10
    2e3c:	00f71a23          	sh	a5,20(a4)
    2e40:	dc0782e3          	beqz	a5,2c04 <game_step_events+0x3f0>
    2e44:	f81ff06f          	j	2dc4 <game_step_events+0x5b0>
    2e48:	01540733          	add	a4,s0,s5
    2e4c:	01475783          	lhu	a5,20(a4)
    2e50:	fff78793          	addi	a5,a5,-1
    2e54:	01079793          	slli	a5,a5,0x10
    2e58:	0107d793          	srli	a5,a5,0x10
    2e5c:	00f71a23          	sh	a5,20(a4)
    2e60:	f60794e3          	bnez	a5,2dc8 <game_step_events+0x5b4>
    2e64:	da1ff06f          	j	2c04 <game_step_events+0x3f0>
    2e68:	c60c04e3          	beqz	s8,2ad0 <game_step_events+0x2bc>
    2e6c:	000129b7          	lui	s3,0x12
    2e70:	013409b3          	add	s3,s0,s3
    2e74:	0309a503          	lw	a0,48(s3) # 12030 <__global_pointer$+0x9f68>
    2e78:	02c9a583          	lw	a1,44(s3)
    2e7c:	fffff637          	lui	a2,0xfffff
    2e80:	05a00793          	li	a5,90
    2e84:	40060713          	addi	a4,a2,1024 # fffff400 <__freertos_irq_stack_top+0xfffe4700>
    2e88:	00012023          	sw	zero,0(sp)
    2e8c:	00a60633          	add	a2,a2,a0
    2e90:	00000893          	li	a7,0
    2e94:	00100813          	li	a6,1
    2e98:	00000693          	li	a3,0
    2e9c:	00040513          	mv	a0,s0
    2ea0:	c7cff0ef          	jal	ra,231c <game_spawn>
    2ea4:	00600793          	li	a5,6
    2ea8:	02f99d23          	sh	a5,58(s3)
    2eac:	c20a14e3          	bnez	s4,2ad4 <game_step_events+0x2c0>
    2eb0:	000127b7          	lui	a5,0x12
    2eb4:	00f407b3          	add	a5,s0,a5
    2eb8:	0347d983          	lhu	s3,52(a5) # 12034 <__global_pointer$+0x9f6c>
    2ebc:	02012e23          	sw	zero,60(sp)
    2ec0:	00000913          	li	s2,0
    2ec4:	c2099ae3          	bnez	s3,2af8 <game_step_events+0x2e4>
    2ec8:	dc5ff06f          	j	2c8c <game_step_events+0x478>
    2ecc:	000027b7          	lui	a5,0x2
    2ed0:	90078793          	addi	a5,a5,-1792 # 1900 <engine_frame_submit+0x14>
    2ed4:	25a7ea63          	bltu	a5,s10,3128 <game_step_events+0x914>
    2ed8:	06400793          	li	a5,100
    2edc:	22fd6c63          	bltu	s10,a5,3114 <game_step_events+0x900>
    2ee0:	01e00c93          	li	s9,30
    2ee4:	039dfcb3          	remu	s9,s11,s9
    2ee8:	060c9063          	bnez	s9,2f48 <game_step_events+0x734>
    2eec:	06400993          	li	s3,100
    2ef0:	033d59b3          	divu	s3,s10,s3
    2ef4:	00012837          	lui	a6,0x12
    2ef8:	01040933          	add	s2,s0,a6
    2efc:	0f100b93          	li	s7,241
    2f00:	00492683          	lw	a3,4(s2)
    2f04:	001c8c93          	addi	s9,s9,1
    2f08:	00400793          	li	a5,4
    2f0c:	00d69613          	slli	a2,a3,0xd
    2f10:	00c6c6b3          	xor	a3,a3,a2
    2f14:	0116d613          	srli	a2,a3,0x11
    2f18:	00c6c6b3          	xor	a3,a3,a2
    2f1c:	00569613          	slli	a2,a3,0x5
    2f20:	00c6c6b3          	xor	a3,a3,a2
    2f24:	00d92223          	sw	a3,4(s2)
    2f28:	06000713          	li	a4,96
    2f2c:	04000613          	li	a2,64
    2f30:	00000593          	li	a1,0
    2f34:	00040513          	mv	a0,s0
    2f38:	0376f6b3          	remu	a3,a3,s7
    2f3c:	16868693          	addi	a3,a3,360
    2f40:	d1cff0ef          	jal	ra,245c <emit>
    2f44:	fb3c9ee3          	bne	s9,s3,2f00 <game_step_events+0x6ec>
    2f48:	03c00993          	li	s3,60
    2f4c:	033df9b3          	remu	s3,s11,s3
    2f50:	04099663          	bnez	s3,2f9c <game_step_events+0x788>
    2f54:	003d1b93          	slli	s7,s10,0x3
    2f58:	41ab8bb3          	sub	s7,s7,s10
    2f5c:	06400793          	li	a5,100
    2f60:	02fbdbb3          	divu	s7,s7,a5
    2f64:	001b9c93          	slli	s9,s7,0x1
    2f68:	017c8cb3          	add	s9,s9,s7
    2f6c:	004c9c93          	slli	s9,s9,0x4
    2f70:	fffb8b93          	addi	s7,s7,-1
    2f74:	0379d633          	divu	a2,s3,s7
    2f78:	00300793          	li	a5,3
    2f7c:	03098993          	addi	s3,s3,48
    2f80:	07000713          	li	a4,112
    2f84:	1e000693          	li	a3,480
    2f88:	00100593          	li	a1,1
    2f8c:	00040513          	mv	a0,s0
    2f90:	02860613          	addi	a2,a2,40
    2f94:	cc8ff0ef          	jal	ra,245c <emit>
    2f98:	fd999ee3          	bne	s3,s9,2f74 <game_step_events+0x760>
    2f9c:	05a00993          	li	s3,90
    2fa0:	033df9b3          	remu	s3,s11,s3
    2fa4:	06099463          	bnez	s3,300c <game_step_events+0x7f8>
    2fa8:	06400713          	li	a4,100
    2fac:	004d1793          	slli	a5,s10,0x4
    2fb0:	02e7d933          	divu	s2,a5,a4
    2fb4:	00012737          	lui	a4,0x12
    2fb8:	00e40733          	add	a4,s0,a4
    2fbc:	00472b83          	lw	s7,4(a4) # 12004 <__global_pointer$+0x9f3c>
    2fc0:	00db9693          	slli	a3,s7,0xd
    2fc4:	00dbcbb3          	xor	s7,s7,a3
    2fc8:	011bd693          	srli	a3,s7,0x11
    2fcc:	00dbcbb3          	xor	s7,s7,a3
    2fd0:	005b9693          	slli	a3,s7,0x5
    2fd4:	00dbcbb3          	xor	s7,s7,a3
    2fd8:	01772223          	sw	s7,4(a4)
    2fdc:	0ffbfb93          	zext.b	s7,s7
    2fe0:	00891c93          	slli	s9,s2,0x8
    2fe4:	0329d633          	divu	a2,s3,s2
    2fe8:	00200793          	li	a5,2
    2fec:	10098993          	addi	s3,s3,256
    2ff0:	0a000713          	li	a4,160
    2ff4:	1e000693          	li	a3,480
    2ff8:	00200593          	li	a1,2
    2ffc:	00040513          	mv	a0,s0
    3000:	01760633          	add	a2,a2,s7
    3004:	c58ff0ef          	jal	ra,245c <emit>
    3008:	fd999ee3          	bne	s3,s9,2fe4 <game_step_events+0x7d0>
    300c:	00600993          	li	s3,6
    3010:	033df9b3          	remu	s3,s11,s3
    3014:	a80998e3          	bnez	s3,2aa4 <game_step_events+0x290>
    3018:	06400793          	li	a5,100
    301c:	02fd5d33          	divu	s10,s10,a5
    3020:	002d9b93          	slli	s7,s11,0x2
    3024:	01bb8bb3          	add	s7,s7,s11
    3028:	008d1c93          	slli	s9,s10,0x8
    302c:	03a9d633          	divu	a2,s3,s10
    3030:	00300793          	li	a5,3
    3034:	10098993          	addi	s3,s3,256
    3038:	09000713          	li	a4,144
    303c:	1e000693          	li	a3,480
    3040:	00300593          	li	a1,3
    3044:	00040513          	mv	a0,s0
    3048:	01760633          	add	a2,a2,s7
    304c:	c10ff0ef          	jal	ra,245c <emit>
    3050:	fd999ee3          	bne	s3,s9,302c <game_step_events+0x818>
    3054:	a51ff06f          	j	2aa4 <game_step_events+0x290>
    3058:	00072683          	lw	a3,0(a4)
    305c:	04475583          	lhu	a1,68(a4)
    3060:	04674503          	lbu	a0,70(a4)
    3064:	04878713          	addi	a4,a5,72
    3068:	00e40733          	add	a4,s0,a4
    306c:	00040793          	mv	a5,s0
    3070:	00078023          	sb	zero,0(a5)
    3074:	00178793          	addi	a5,a5,1
    3078:	fee79ce3          	bne	a5,a4,3070 <game_step_events+0x85c>
    307c:	00012737          	lui	a4,0x12
    3080:	00e40733          	add	a4,s0,a4
    3084:	00d72023          	sw	a3,0(a4) # 12000 <__global_pointer$+0x9f38>
    3088:	00068793          	mv	a5,a3
    308c:	0c068463          	beqz	a3,3154 <game_step_events+0x940>
    3090:	00f72223          	sw	a5,4(a4)
    3094:	000127b7          	lui	a5,0x12
    3098:	00001737          	lui	a4,0x1
    309c:	00f407b3          	add	a5,s0,a5
    30a0:	80070713          	addi	a4,a4,-2048 # 800 <CUSTOM2+0x7a5>
    30a4:	02e79b23          	sh	a4,54(a5) # 12036 <__global_pointer$+0x9f6e>
    30a8:	00010637          	lui	a2,0x10
    30ac:	00011737          	lui	a4,0x11
    30b0:	00e40733          	add	a4,s0,a4
    30b4:	7ff00793          	li	a5,2047
    30b8:	fff60613          	addi	a2,a2,-1 # ffff <__global_pointer$+0x7f37>
    30bc:	fff78693          	addi	a3,a5,-1
    30c0:	00f71023          	sh	a5,0(a4) # 11000 <__global_pointer$+0x8f38>
    30c4:	01069793          	slli	a5,a3,0x10
    30c8:	0107d793          	srli	a5,a5,0x10
    30cc:	00270713          	addi	a4,a4,2
    30d0:	fec796e3          	bne	a5,a2,30bc <game_step_events+0x8a8>
    30d4:	000127b7          	lui	a5,0x12
    30d8:	00f407b3          	add	a5,s0,a5
    30dc:	0001e737          	lui	a4,0x1e
    30e0:	02e7a623          	sw	a4,44(a5) # 1202c <__global_pointer$+0x9f64>
    30e4:	00024737          	lui	a4,0x24
    30e8:	02e7a823          	sw	a4,48(a5)
    30ec:	30300713          	li	a4,771
    30f0:	04e79023          	sh	a4,64(a5)
    30f4:	02800713          	li	a4,40
    30f8:	02e79e23          	sh	a4,60(a5)
    30fc:	0187a823          	sw	s8,16(a5)
    3100:	04b79223          	sh	a1,68(a5)
    3104:	04a78323          	sb	a0,70(a5)
    3108:	00000a93          	li	s5,0
    310c:	00000913          	li	s2,0
    3110:	facff06f          	j	28bc <game_step_events+0xa8>
    3114:	01e00c93          	li	s9,30
    3118:	039dfcb3          	remu	s9,s11,s9
    311c:	06400d13          	li	s10,100
    3120:	dc0c86e3          	beqz	s9,2eec <game_step_events+0x6d8>
    3124:	e25ff06f          	j	2f48 <game_step_events+0x734>
    3128:	00078d13          	mv	s10,a5
    312c:	06400793          	li	a5,100
    3130:	dafd78e3          	bgeu	s10,a5,2ee0 <game_step_events+0x6cc>
    3134:	fe1ff06f          	j	3114 <game_step_events+0x900>
    3138:	02800713          	li	a4,40
    313c:	02e79e23          	sh	a4,60(a5)
    3140:	965ff06f          	j	2aa4 <game_step_events+0x290>
    3144:	0b500613          	li	a2,181
    3148:	02c787b3          	mul	a5,a5,a2
    314c:	4087d793          	srai	a5,a5,0x8
    3150:	835ff06f          	j	2984 <game_step_events+0x170>
    3154:	00100793          	li	a5,1
    3158:	f39ff06f          	j	3090 <game_step_events+0x87c>
    315c:	fff68693          	addi	a3,a3,-1
    3160:	01069693          	slli	a3,a3,0x10
    3164:	0106d693          	srli	a3,a3,0x10
    3168:	01c68833          	add	a6,a3,t3
    316c:	00181813          	slli	a6,a6,0x1
    3170:	01040833          	add	a6,s0,a6
    3174:	00085e83          	lhu	t4,0(a6) # 12000 <__global_pointer$+0x9f38>
    3178:	02d59a23          	sh	a3,52(a1)
    317c:	005e9813          	slli	a6,t4,0x5
    3180:	01d79023          	sh	t4,0(a5)
    3184:	010407b3          	add	a5,s0,a6
    3188:	00c79c23          	sh	a2,24(a5)
    318c:	00070f23          	sb	zero,30(a4) # 2401e <__freertos_irq_stack_top+0x931e>
    3190:	0365d703          	lhu	a4,54(a1)
    3194:	0145a803          	lw	a6,20(a1)
    3198:	006707b3          	add	a5,a4,t1
    319c:	00179793          	slli	a5,a5,0x1
    31a0:	00170713          	addi	a4,a4,1
    31a4:	00f407b3          	add	a5,s0,a5
    31a8:	02e59b23          	sh	a4,54(a1)
    31ac:	00a79023          	sh	a0,0(a5)
    31b0:	00a80793          	addi	a5,a6,10
    31b4:	00f5aa23          	sw	a5,20(a1)
    31b8:	88d664e3          	bltu	a2,a3,2a40 <game_step_events+0x22c>
    31bc:	8b1ff06f          	j	2a6c <game_step_events+0x258>
    31c0:	00012c23          	sw	zero,24(sp)
    31c4:	8b5ff06f          	j	2a78 <game_step_events+0x264>

000031c8 <game_timer_init>:
    31c8:	00000793          	li	a5,0
    31cc:	00000813          	li	a6,0
    31d0:	00b52023          	sw	a1,0(a0)
    31d4:	00c52223          	sw	a2,4(a0)
    31d8:	00f52823          	sw	a5,16(a0)
    31dc:	01052a23          	sw	a6,20(a0)
    31e0:	00052423          	sw	zero,8(a0)
    31e4:	00008067          	ret

000031e8 <game_timer_due>:
    31e8:	fe010113          	addi	sp,sp,-32
    31ec:	00812c23          	sw	s0,24(sp)
    31f0:	00112e23          	sw	ra,28(sp)
    31f4:	00912a23          	sw	s1,20(sp)
    31f8:	01212823          	sw	s2,16(sp)
    31fc:	01312623          	sw	s3,12(sp)
    3200:	00052783          	lw	a5,0(a0)
    3204:	00b52023          	sw	a1,0(a0)
    3208:	00050413          	mv	s0,a0
    320c:	0c061263          	bnez	a2,32d0 <game_timer_due+0xe8>
    3210:	40f585b3          	sub	a1,a1,a5
    3214:	00459793          	slli	a5,a1,0x4
    3218:	40b78733          	sub	a4,a5,a1
    321c:	01052903          	lw	s2,16(a0)
    3220:	00e7b7b3          	sltu	a5,a5,a4
    3224:	01c5d593          	srli	a1,a1,0x1c
    3228:	01452683          	lw	a3,20(a0)
    322c:	40f587b3          	sub	a5,a1,a5
    3230:	00271493          	slli	s1,a4,0x2
    3234:	00279793          	slli	a5,a5,0x2
    3238:	01e75713          	srli	a4,a4,0x1e
    323c:	01248933          	add	s2,s1,s2
    3240:	00f767b3          	or	a5,a4,a5
    3244:	009934b3          	sltu	s1,s2,s1
    3248:	00d787b3          	add	a5,a5,a3
    324c:	00452983          	lw	s3,4(a0)
    3250:	00f484b3          	add	s1,s1,a5
    3254:	01252823          	sw	s2,16(a0)
    3258:	00952a23          	sw	s1,20(a0)
    325c:	08098263          	beqz	s3,32e0 <game_timer_due+0xf8>
    3260:	00098613          	mv	a2,s3
    3264:	00000693          	li	a3,0
    3268:	00048593          	mv	a1,s1
    326c:	00090513          	mv	a0,s2
    3270:	79c030ef          	jal	ra,6a0c <__udivdi3>
    3274:	00050793          	mv	a5,a0
    3278:	00048593          	mv	a1,s1
    327c:	00098613          	mv	a2,s3
    3280:	00000693          	li	a3,0
    3284:	00090513          	mv	a0,s2
    3288:	00078493          	mv	s1,a5
    328c:	439030ef          	jal	ra,6ec4 <__umoddi3>
    3290:	00a42823          	sw	a0,16(s0)
    3294:	00b42a23          	sw	a1,20(s0)
    3298:	00100793          	li	a5,1
    329c:	0497f463          	bgeu	a5,s1,32e4 <game_timer_due+0xfc>
    32a0:	00842783          	lw	a5,8(s0)
    32a4:	01c12083          	lw	ra,28(sp)
    32a8:	01012903          	lw	s2,16(sp)
    32ac:	fff78793          	addi	a5,a5,-1
    32b0:	009787b3          	add	a5,a5,s1
    32b4:	00f42423          	sw	a5,8(s0)
    32b8:	01812403          	lw	s0,24(sp)
    32bc:	00c12983          	lw	s3,12(sp)
    32c0:	00048513          	mv	a0,s1
    32c4:	01412483          	lw	s1,20(sp)
    32c8:	02010113          	addi	sp,sp,32
    32cc:	00008067          	ret
    32d0:	00000793          	li	a5,0
    32d4:	00000813          	li	a6,0
    32d8:	00f52823          	sw	a5,16(a0)
    32dc:	01052a23          	sw	a6,20(a0)
    32e0:	00000493          	li	s1,0
    32e4:	01c12083          	lw	ra,28(sp)
    32e8:	01812403          	lw	s0,24(sp)
    32ec:	01012903          	lw	s2,16(sp)
    32f0:	00c12983          	lw	s3,12(sp)
    32f4:	00048513          	mv	a0,s1
    32f8:	01412483          	lw	s1,20(sp)
    32fc:	02010113          	addi	sp,sp,32
    3300:	00008067          	ret

00003304 <game_hud_assets>:
    3304:	32050063          	beqz	a0,3624 <game_hud_assets+0x320>
    3308:	00058813          	mv	a6,a1
    330c:	30058c63          	beqz	a1,3624 <game_hud_assets+0x320>
    3310:	fb010113          	addi	sp,sp,-80
    3314:	03912423          	sw	s9,40(sp)
    3318:	04812623          	sw	s0,76(sp)
    331c:	04912423          	sw	s1,72(sp)
    3320:	05212223          	sw	s2,68(sp)
    3324:	05312023          	sw	s3,64(sp)
    3328:	03412e23          	sw	s4,60(sp)
    332c:	03512c23          	sw	s5,56(sp)
    3330:	03612a23          	sw	s6,52(sp)
    3334:	03712823          	sw	s7,48(sp)
    3338:	03812623          	sw	s8,44(sp)
    333c:	03a12223          	sw	s10,36(sp)
    3340:	03b12023          	sw	s11,32(sp)
    3344:	00100793          	li	a5,1
    3348:	00060893          	mv	a7,a2
    334c:	00068c93          	mv	s9,a3
    3350:	00f70663          	beq	a4,a5,335c <game_hud_assets+0x58>
    3354:	00400793          	li	a5,4
    3358:	2cf71263          	bne	a4,a5,361c <game_hud_assets+0x318>
    335c:	07f8f793          	andi	a5,a7,127
    3360:	2a079e63          	bnez	a5,361c <game_hud_assets+0x318>
    3364:	01000a13          	li	s4,16
    3368:	02ea5a33          	divu	s4,s4,a4
    336c:	000076b7          	lui	a3,0x7
    3370:	4d068693          	addi	a3,a3,1232 # 74d0 <labels.2>
    3374:	00d12423          	sw	a3,8(sp)
    3378:	00812683          	lw	a3,8(sp)
    337c:	000105b7          	lui	a1,0x10
    3380:	fff58593          	addi	a1,a1,-1 # ffff <__global_pointer$+0x7f37>
    3384:	00b12e23          	sw	a1,28(sp)
    3388:	00007c37          	lui	s8,0x7
    338c:	05200613          	li	a2,82
    3390:	00088593          	mv	a1,a7
    3394:	0006a403          	lw	s0,0(a3)
    3398:	00175b13          	srli	s6,a4,0x1
    339c:	34050793          	addi	a5,a0,832
    33a0:	40050d13          	addi	s10,a0,1024
    33a4:	00000493          	li	s1,0
    33a8:	10000db7          	lui	s11,0x10000
    33ac:	00900e13          	li	t3,9
    33b0:	01900393          	li	t2,25
    33b4:	00d00a93          	li	s5,13
    33b8:	3d8c0c13          	addi	s8,s8,984 # 73d8 <font.1>
    33bc:	00080313          	mv	t1,a6
    33c0:	00000893          	li	a7,0
    33c4:	010a1e93          	slli	t4,s4,0x10
    33c8:	1e060c63          	beqz	a2,35c0 <game_hud_assets+0x2bc>
    33cc:	00188893          	addi	a7,a7,1 # fffe2001 <__freertos_irq_stack_top+0xfffc7301>
    33d0:	011406b3          	add	a3,s0,a7
    33d4:	0006c683          	lbu	a3,0(a3)
    33d8:	fe069ae3          	bnez	a3,33cc <game_hud_assets+0xc8>
    33dc:	00189993          	slli	s3,a7,0x1
    33e0:	011989b3          	add	s3,s3,a7
    33e4:	00299993          	slli	s3,s3,0x2
    33e8:	02e9df33          	divu	t5,s3,a4
    33ec:	001f1913          	slli	s2,t5,0x1
    33f0:	00f90913          	addi	s2,s2,15
    33f4:	ff097913          	andi	s2,s2,-16
    33f8:	032a0fb3          	mul	t6,s4,s2
    33fc:	07ff8f93          	addi	t6,t6,127
    3400:	f80fff93          	andi	t6,t6,-128
    3404:	01f48633          	add	a2,s1,t6
    3408:	1ccce863          	bltu	s9,a2,35d8 <game_hud_assets+0x2d4>
    340c:	00958833          	add	a6,a1,s1
    3410:	01f802b3          	add	t0,a6,t6
    3414:	00b83bb3          	sltu	s7,a6,a1
    3418:	0102b533          	sltu	a0,t0,a6
    341c:	01750533          	add	a0,a0,s7
    3420:	1a051c63          	bnez	a0,35d8 <game_hud_assets+0x2d4>
    3424:	1a5dea63          	bltu	s11,t0,35d8 <game_hud_assets+0x2d4>
    3428:	01c12683          	lw	a3,28(sp)
    342c:	010f1513          	slli	a0,t5,0x10
    3430:	01055513          	srli	a0,a0,0x10
    3434:	00d57533          	and	a0,a0,a3
    3438:	01d56533          	or	a0,a0,t4
    343c:	00a7a423          	sw	a0,8(a5)
    3440:	81f00513          	li	a0,-2017
    3444:	00a79623          	sh	a0,12(a5)
    3448:	f0100513          	li	a0,-255
    344c:	00a79723          	sh	a0,14(a5)
    3450:	00100513          	li	a0,1
    3454:	00930bb3          	add	s7,t1,s1
    3458:	0107a023          	sw	a6,0(a5)
    345c:	00a7a823          	sw	a0,16(a5)
    3460:	0127a223          	sw	s2,4(a5)
    3464:	0007aa23          	sw	zero,20(a5)
    3468:	0007ac23          	sw	zero,24(a5)
    346c:	0007ae23          	sw	zero,28(a5)
    3470:	000b8513          	mv	a0,s7
    3474:	01fb8833          	add	a6,s7,t6
    3478:	000f8863          	beqz	t6,3488 <game_hud_assets+0x184>
    347c:	00050023          	sb	zero,0(a0)
    3480:	00150513          	addi	a0,a0,1
    3484:	ff051ce3          	bne	a0,a6,347c <game_hud_assets+0x178>
    3488:	01000513          	li	a0,16
    348c:	000b0293          	mv	t0,s6
    3490:	00000493          	li	s1,0
    3494:	00000f93          	li	t6,0
    3498:	00c00813          	li	a6,12
    349c:	01000693          	li	a3,16
    34a0:	0ee56863          	bltu	a0,a4,3590 <game_hud_assets+0x28c>
    34a4:	01612223          	sw	s6,4(sp)
    34a8:	01a12623          	sw	s10,12(sp)
    34ac:	00f12823          	sw	a5,16(sp)
    34b0:	00c12a23          	sw	a2,20(sp)
    34b4:	00612c23          	sw	t1,24(sp)
    34b8:	00058513          	mv	a0,a1
    34bc:	0ae9e663          	bltu	s3,a4,3568 <game_hud_assets+0x264>
    34c0:	0012dd13          	srli	s10,t0,0x1
    34c4:	00412603          	lw	a2,4(sp)
    34c8:	009b87b3          	add	a5,s7,s1
    34cc:	00000593          	li	a1,0
    34d0:	01a12023          	sw	s10,0(sp)
    34d4:	06c0006f          	j	3540 <game_hud_assets+0x23c>
    34d8:	03067333          	remu	t1,a2,a6
    34dc:	066e6663          	bltu	t3,t1,3548 <game_hud_assets+0x244>
    34e0:	01640b33          	add	s6,s0,s6
    34e4:	000b4b03          	lbu	s6,0(s6)
    34e8:	fbfb0b13          	addi	s6,s6,-65
    34ec:	0ffb7d13          	zext.b	s10,s6
    34f0:	05a3ec63          	bltu	t2,s10,3548 <game_hud_assets+0x244>
    34f4:	045aea63          	bltu	s5,t0,3548 <game_hud_assets+0x244>
    34f8:	003b1d13          	slli	s10,s6,0x3
    34fc:	416d0b33          	sub	s6,s10,s6
    3500:	00012d03          	lw	s10,0(sp)
    3504:	016c0b33          	add	s6,s8,s6
    3508:	00135313          	srli	t1,t1,0x1
    350c:	01ab0b33          	add	s6,s6,s10
    3510:	000b4b03          	lbu	s6,0(s6)
    3514:	0066d333          	srl	t1,a3,t1
    3518:	01637333          	and	t1,t1,s6
    351c:	02030663          	beqz	t1,3548 <game_hud_assets+0x244>
    3520:	00700313          	li	t1,7
    3524:	0ff00b13          	li	s6,255
    3528:	01678023          	sb	s6,0(a5)
    352c:	006780a3          	sb	t1,1(a5)
    3530:	00158593          	addi	a1,a1,1
    3534:	00e60633          	add	a2,a2,a4
    3538:	00278793          	addi	a5,a5,2
    353c:	03e5f663          	bgeu	a1,t5,3568 <game_hud_assets+0x264>
    3540:	03065b33          	divu	s6,a2,a6
    3544:	f91b6ae3          	bltu	s6,a7,34d8 <game_hud_assets+0x1d4>
    3548:	0f800313          	li	t1,248
    354c:	01f00b13          	li	s6,31
    3550:	01678023          	sb	s6,0(a5)
    3554:	006780a3          	sb	t1,1(a5)
    3558:	00158593          	addi	a1,a1,1
    355c:	00e60633          	add	a2,a2,a4
    3560:	00278793          	addi	a5,a5,2
    3564:	fde5eee3          	bltu	a1,t5,3540 <game_hud_assets+0x23c>
    3568:	001f8f93          	addi	t6,t6,1
    356c:	012484b3          	add	s1,s1,s2
    3570:	00e282b3          	add	t0,t0,a4
    3574:	f54fe4e3          	bltu	t6,s4,34bc <game_hud_assets+0x1b8>
    3578:	00412b03          	lw	s6,4(sp)
    357c:	00c12d03          	lw	s10,12(sp)
    3580:	01012783          	lw	a5,16(sp)
    3584:	01412603          	lw	a2,20(sp)
    3588:	01812303          	lw	t1,24(sp)
    358c:	00050593          	mv	a1,a0
    3590:	00812683          	lw	a3,8(sp)
    3594:	02078793          	addi	a5,a5,32
    3598:	00468693          	addi	a3,a3,4
    359c:	00d12423          	sw	a3,8(sp)
    35a0:	04fd0063          	beq	s10,a5,35e0 <game_hud_assets+0x2dc>
    35a4:	0006a503          	lw	a0,0(a3)
    35a8:	00060493          	mv	s1,a2
    35ac:	00812683          	lw	a3,8(sp)
    35b0:	00054603          	lbu	a2,0(a0)
    35b4:	00000893          	li	a7,0
    35b8:	0006a403          	lw	s0,0(a3)
    35bc:	e00618e3          	bnez	a2,33cc <game_hud_assets+0xc8>
    35c0:	00048613          	mv	a2,s1
    35c4:	00000f93          	li	t6,0
    35c8:	00000913          	li	s2,0
    35cc:	00000f13          	li	t5,0
    35d0:	00000993          	li	s3,0
    35d4:	e2ccfce3          	bgeu	s9,a2,340c <game_hud_assets+0x108>
    35d8:	ffc00513          	li	a0,-4
    35dc:	0080006f          	j	35e4 <game_hud_assets+0x2e0>
    35e0:	00060513          	mv	a0,a2
    35e4:	04c12403          	lw	s0,76(sp)
    35e8:	04812483          	lw	s1,72(sp)
    35ec:	04412903          	lw	s2,68(sp)
    35f0:	04012983          	lw	s3,64(sp)
    35f4:	03c12a03          	lw	s4,60(sp)
    35f8:	03812a83          	lw	s5,56(sp)
    35fc:	03412b03          	lw	s6,52(sp)
    3600:	03012b83          	lw	s7,48(sp)
    3604:	02c12c03          	lw	s8,44(sp)
    3608:	02812c83          	lw	s9,40(sp)
    360c:	02412d03          	lw	s10,36(sp)
    3610:	02012d83          	lw	s11,32(sp)
    3614:	05010113          	addi	sp,sp,80
    3618:	00008067          	ret
    361c:	ffe00513          	li	a0,-2
    3620:	fc5ff06f          	j	35e4 <game_hud_assets+0x2e0>
    3624:	ffe00513          	li	a0,-2
    3628:	00008067          	ret

0000362c <game_hud_observe>:
    362c:	0005a783          	lw	a5,0(a1)
    3630:	fe010113          	addi	sp,sp,-32
    3634:	00812c23          	sw	s0,24(sp)
    3638:	01412423          	sw	s4,8(sp)
    363c:	01512223          	sw	s5,4(sp)
    3640:	00112e23          	sw	ra,28(sp)
    3644:	00912a23          	sw	s1,20(sp)
    3648:	01212823          	sw	s2,16(sp)
    364c:	01312623          	sw	s3,12(sp)
    3650:	01612023          	sw	s6,0(sp)
    3654:	00f52423          	sw	a5,8(a0)
    3658:	00050413          	mv	s0,a0
    365c:	0545a783          	lw	a5,84(a1)
    3660:	0505a503          	lw	a0,80(a1)
    3664:	01842703          	lw	a4,24(s0)
    3668:	00f42a23          	sw	a5,20(s0)
    366c:	00a42823          	sw	a0,16(s0)
    3670:	0e05aa03          	lw	s4,224(a1)
    3674:	0e45aa83          	lw	s5,228(a1)
    3678:	10070a63          	beqz	a4,378c <game_hud_observe+0x160>
    367c:	05c5a783          	lw	a5,92(a1)
    3680:	02842703          	lw	a4,40(s0)
    3684:	01c42903          	lw	s2,28(s0)
    3688:	00068493          	mv	s1,a3
    368c:	02c42683          	lw	a3,44(s0)
    3690:	00e78733          	add	a4,a5,a4
    3694:	00f737b3          	sltu	a5,a4,a5
    3698:	00d787b3          	add	a5,a5,a3
    369c:	00190913          	addi	s2,s2,1
    36a0:	02e42423          	sw	a4,40(s0)
    36a4:	02f42623          	sw	a5,44(s0)
    36a8:	01242e23          	sw	s2,28(s0)
    36ac:	0a048c63          	beqz	s1,3764 <game_hud_observe+0x138>
    36b0:	02042983          	lw	s3,32(s0)
    36b4:	02442683          	lw	a3,36(s0)
    36b8:	00060813          	mv	a6,a2
    36bc:	413a09b3          	sub	s3,s4,s3
    36c0:	013a3633          	sltu	a2,s4,s3
    36c4:	40da86b3          	sub	a3,s5,a3
    36c8:	40c68b33          	sub	s6,a3,a2
    36cc:	0cc68a63          	beq	a3,a2,37a0 <game_hud_observe+0x174>
    36d0:	00f766b3          	or	a3,a4,a5
    36d4:	08068863          	beqz	a3,3764 <game_hud_observe+0x138>
    36d8:	030905b3          	mul	a1,s2,a6
    36dc:	01f79693          	slli	a3,a5,0x1f
    36e0:	00175513          	srli	a0,a4,0x1
    36e4:	00a6e533          	or	a0,a3,a0
    36e8:	0017d893          	srli	a7,a5,0x1
    36ec:	00070613          	mv	a2,a4
    36f0:	00078693          	mv	a3,a5
    36f4:	03093833          	mulhu	a6,s2,a6
    36f8:	00a58533          	add	a0,a1,a0
    36fc:	00b535b3          	sltu	a1,a0,a1
    3700:	01180833          	add	a6,a6,a7
    3704:	010585b3          	add	a1,a1,a6
    3708:	304030ef          	jal	ra,6a0c <__udivdi3>
    370c:	032485b3          	mul	a1,s1,s2
    3710:	01fb1793          	slli	a5,s6,0x1f
    3714:	0019d713          	srli	a4,s3,0x1
    3718:	00e7e733          	or	a4,a5,a4
    371c:	001b5813          	srli	a6,s6,0x1
    3720:	00a42023          	sw	a0,0(s0)
    3724:	00098613          	mv	a2,s3
    3728:	000b0693          	mv	a3,s6
    372c:	0324b7b3          	mulhu	a5,s1,s2
    3730:	00e58533          	add	a0,a1,a4
    3734:	00b535b3          	sltu	a1,a0,a1
    3738:	010787b3          	add	a5,a5,a6
    373c:	00f585b3          	add	a1,a1,a5
    3740:	2cc030ef          	jal	ra,6a0c <__udivdi3>
    3744:	00000793          	li	a5,0
    3748:	00000813          	li	a6,0
    374c:	00a42223          	sw	a0,4(s0)
    3750:	03442023          	sw	s4,32(s0)
    3754:	03542223          	sw	s5,36(s0)
    3758:	02f42423          	sw	a5,40(s0)
    375c:	03042623          	sw	a6,44(s0)
    3760:	00042e23          	sw	zero,28(s0)
    3764:	01c12083          	lw	ra,28(sp)
    3768:	01812403          	lw	s0,24(sp)
    376c:	01412483          	lw	s1,20(sp)
    3770:	01012903          	lw	s2,16(sp)
    3774:	00c12983          	lw	s3,12(sp)
    3778:	00812a03          	lw	s4,8(sp)
    377c:	00412a83          	lw	s5,4(sp)
    3780:	00012b03          	lw	s6,0(sp)
    3784:	02010113          	addi	sp,sp,32
    3788:	00008067          	ret
    378c:	00100793          	li	a5,1
    3790:	00f42c23          	sw	a5,24(s0)
    3794:	03442023          	sw	s4,32(s0)
    3798:	03542223          	sw	s5,36(s0)
    379c:	fc9ff06f          	j	3764 <game_hud_observe+0x138>
    37a0:	fc99e2e3          	bltu	s3,s1,3764 <game_hud_observe+0x138>
    37a4:	f2dff06f          	j	36d0 <game_hud_observe+0xa4>

000037a8 <game_hud_export>:
    37a8:	00050793          	mv	a5,a0
    37ac:	1c050a63          	beqz	a0,3980 <game_hud_export+0x1d8>
    37b0:	fa010113          	addi	sp,sp,-96
    37b4:	05412623          	sw	s4,76(sp)
    37b8:	04812e23          	sw	s0,92(sp)
    37bc:	04912c23          	sw	s1,88(sp)
    37c0:	05212a23          	sw	s2,84(sp)
    37c4:	05312823          	sw	s3,80(sp)
    37c8:	05512423          	sw	s5,72(sp)
    37cc:	05612223          	sw	s6,68(sp)
    37d0:	05712023          	sw	s7,64(sp)
    37d4:	03812e23          	sw	s8,60(sp)
    37d8:	00058a13          	mv	s4,a1
    37dc:	18058a63          	beqz	a1,3970 <game_hud_export+0x1c8>
    37e0:	00060513          	mv	a0,a2
    37e4:	00100613          	li	a2,1
    37e8:	00c70663          	beq	a4,a2,37f4 <game_hud_export+0x4c>
    37ec:	00400613          	li	a2,4
    37f0:	18c71063          	bne	a4,a2,3970 <game_hud_export+0x1c8>
    37f4:	18a6e263          	bltu	a3,a0,3978 <game_hud_export+0x1d0>
    37f8:	40a686b3          	sub	a3,a3,a0
    37fc:	04100613          	li	a2,65
    3800:	16d67c63          	bgeu	a2,a3,3978 <game_hud_export+0x1d0>
    3804:	3e800993          	li	s3,1000
    3808:	02e9d9b3          	divu	s3,s3,a4
    380c:	00c7a583          	lw	a1,12(a5)
    3810:	0047a883          	lw	a7,4(a5)
    3814:	0087a803          	lw	a6,8(a5)
    3818:	0107a603          	lw	a2,16(a5)
    381c:	0147a683          	lw	a3,20(a5)
    3820:	0007a783          	lw	a5,0(a5)
    3824:	000103b7          	lui	t2,0x10
    3828:	fff38393          	addi	t2,t2,-1 # ffff <__global_pointer$+0x7f37>
    382c:	00007437          	lui	s0,0x7
    3830:	02b12223          	sw	a1,36(sp)
    3834:	00f12c23          	sw	a5,24(sp)
    3838:	01112e23          	sw	a7,28(sp)
    383c:	03012023          	sw	a6,32(sp)
    3840:	02c12423          	sw	a2,40(sp)
    3844:	02d12623          	sw	a3,44(sp)
    3848:	3c040413          	addi	s0,s0,960 # 73c0 <ys.0>
    384c:	01810493          	addi	s1,sp,24
    3850:	01a00593          	li	a1,26
    3854:	00c10e13          	addi	t3,sp,12
    3858:	0ff00293          	li	t0,255
    385c:	fe000fb7          	lui	t6,0xfe000
    3860:	00a00313          	li	t1,10
    3864:	00900f13          	li	t5,9
    3868:	3e800b13          	li	s6,1000
    386c:	02000a93          	li	s5,32
    3870:	0079f9b3          	and	s3,s3,t2
    3874:	00042e83          	lw	t4,0(s0)
    3878:	00451693          	slli	a3,a0,0x4
    387c:	0004a783          	lw	a5,0(s1)
    3880:	02eed633          	divu	a2,t4,a4
    3884:	00da06b3          	add	a3,s4,a3
    3888:	01f50833          	add	a6,a0,t6
    388c:	00a6a423          	sw	a0,8(a3)
    3890:	00150913          	addi	s2,a0,1
    3894:	00b69223          	sh	a1,4(a3)
    3898:	00569323          	sh	t0,6(a3)
    389c:	0106a623          	sw	a6,12(a3)
    38a0:	00000513          	li	a0,0
    38a4:	01061613          	slli	a2,a2,0x10
    38a8:	00c9e633          	or	a2,s3,a2
    38ac:	00c6a023          	sw	a2,0(a3)
    38b0:	0267f8b3          	remu	a7,a5,t1
    38b4:	00150513          	addi	a0,a0,1
    38b8:	00ae0633          	add	a2,t3,a0
    38bc:	00078813          	mv	a6,a5
    38c0:	ff160fa3          	sb	a7,-1(a2)
    38c4:	0267d7b3          	divu	a5,a5,t1
    38c8:	ff0f64e3          	bltu	t5,a6,38b0 <game_hud_export+0x108>
    38cc:	016e8e93          	addi	t4,t4,22
    38d0:	00090813          	mv	a6,s2
    38d4:	40db0bb3          	sub	s7,s6,a3
    38d8:	02eedeb3          	divu	t4,t4,a4
    38dc:	010e9e93          	slli	t4,t4,0x10
    38e0:	00db87b3          	add	a5,s7,a3
    38e4:	02e7d7b3          	divu	a5,a5,a4
    38e8:	fff64883          	lbu	a7,-1(a2)
    38ec:	01f80c33          	add	s8,a6,t6
    38f0:	0106ac23          	sw	a6,24(a3)
    38f4:	00988893          	addi	a7,a7,9
    38f8:	01169a23          	sh	a7,20(a3)
    38fc:	00569b23          	sh	t0,22(a3)
    3900:	0186ae23          	sw	s8,28(a3)
    3904:	01068693          	addi	a3,a3,16
    3908:	fff60613          	addi	a2,a2,-1
    390c:	00180813          	addi	a6,a6,1
    3910:	01079793          	slli	a5,a5,0x10
    3914:	0107d793          	srli	a5,a5,0x10
    3918:	0077f7b3          	and	a5,a5,t2
    391c:	01d7e7b3          	or	a5,a5,t4
    3920:	00f6a023          	sw	a5,0(a3)
    3924:	face1ee3          	bne	t3,a2,38e0 <game_hud_export+0x138>
    3928:	00158593          	addi	a1,a1,1
    392c:	01059593          	slli	a1,a1,0x10
    3930:	0105d593          	srli	a1,a1,0x10
    3934:	00a90533          	add	a0,s2,a0
    3938:	00440413          	addi	s0,s0,4
    393c:	00448493          	addi	s1,s1,4
    3940:	f3559ae3          	bne	a1,s5,3874 <game_hud_export+0xcc>
    3944:	05c12403          	lw	s0,92(sp)
    3948:	05812483          	lw	s1,88(sp)
    394c:	05412903          	lw	s2,84(sp)
    3950:	05012983          	lw	s3,80(sp)
    3954:	04c12a03          	lw	s4,76(sp)
    3958:	04812a83          	lw	s5,72(sp)
    395c:	04412b03          	lw	s6,68(sp)
    3960:	04012b83          	lw	s7,64(sp)
    3964:	03c12c03          	lw	s8,60(sp)
    3968:	06010113          	addi	sp,sp,96
    396c:	00008067          	ret
    3970:	ffe00513          	li	a0,-2
    3974:	fd1ff06f          	j	3944 <game_hud_export+0x19c>
    3978:	ffc00513          	li	a0,-4
    397c:	fc9ff06f          	j	3944 <game_hud_export+0x19c>
    3980:	ffe00513          	li	a0,-2
    3984:	00008067          	ret

00003988 <game_demo_input>:
    3988:	1e000713          	li	a4,480
    398c:	02e57733          	remu	a4,a0,a4
    3990:	07700693          	li	a3,119
    3994:	00050793          	mv	a5,a0
    3998:	02200513          	li	a0,34
    399c:	00e6f863          	bgeu	a3,a4,39ac <game_demo_input+0x24>
    39a0:	0ef00693          	li	a3,239
    39a4:	03100513          	li	a0,49
    39a8:	02e6e663          	bltu	a3,a4,39d4 <game_demo_input+0x4c>
    39ac:	25800713          	li	a4,600
    39b0:	00e78e63          	beq	a5,a4,39cc <game_demo_input+0x44>
    39b4:	29400713          	li	a4,660
    39b8:	00e78a63          	beq	a5,a4,39cc <game_demo_input+0x44>
    39bc:	38400713          	li	a4,900
    39c0:	02e79663          	bne	a5,a4,39ec <game_demo_input+0x64>
    39c4:	04056513          	ori	a0,a0,64
    39c8:	00008067          	ret
    39cc:	08056513          	ori	a0,a0,128
    39d0:	00008067          	ret
    39d4:	16700693          	li	a3,359
    39d8:	00e6b733          	sltu	a4,a3,a4
    39dc:	40e00733          	neg	a4,a4
    39e0:	01177513          	andi	a0,a4,17
    39e4:	02150513          	addi	a0,a0,33
    39e8:	fc5ff06f          	j	39ac <game_demo_input+0x24>
    39ec:	4b000713          	li	a4,1200
    39f0:	fce79ce3          	bne	a5,a4,39c8 <game_demo_input+0x40>
    39f4:	04056513          	ori	a0,a0,64
    39f8:	fd1ff06f          	j	39c8 <game_demo_input+0x40>

000039fc <game_assets_init>:
    39fc:	00050793          	mv	a5,a0
    3a00:	76050463          	beqz	a0,4168 <game_assets_init+0x76c>
    3a04:	00058e93          	mv	t4,a1
    3a08:	76058063          	beqz	a1,4168 <game_assets_init+0x76c>
    3a0c:	f8010113          	addi	sp,sp,-128
    3a10:	07612223          	sw	s6,100(sp)
    3a14:	06812e23          	sw	s0,124(sp)
    3a18:	00070b13          	mv	s6,a4
    3a1c:	06912c23          	sw	s1,120(sp)
    3a20:	07212a23          	sw	s2,116(sp)
    3a24:	07312823          	sw	s3,112(sp)
    3a28:	07412623          	sw	s4,108(sp)
    3a2c:	07512423          	sw	s5,104(sp)
    3a30:	07712023          	sw	s7,96(sp)
    3a34:	05812e23          	sw	s8,92(sp)
    3a38:	05912c23          	sw	s9,88(sp)
    3a3c:	05a12a23          	sw	s10,84(sp)
    3a40:	05b12823          	sw	s11,80(sp)
    3a44:	00100713          	li	a4,1
    3a48:	00060513          	mv	a0,a2
    3a4c:	00068893          	mv	a7,a3
    3a50:	00eb0663          	beq	s6,a4,3a5c <game_assets_init+0x60>
    3a54:	00400713          	li	a4,4
    3a58:	6eeb1a63          	bne	s6,a4,414c <game_assets_init+0x750>
    3a5c:	07f57713          	andi	a4,a0,127
    3a60:	6e071663          	bnez	a4,414c <game_assets_init+0x750>
    3a64:	000106b7          	lui	a3,0x10
    3a68:	fff68693          	addi	a3,a3,-1 # ffff <__global_pointer$+0x7f37>
    3a6c:	04d12023          	sw	a3,64(sp)
    3a70:	000076b7          	lui	a3,0x7
    3a74:	4e868693          	addi	a3,a3,1256 # 74e8 <labels.2+0x18>
    3a78:	04d12223          	sw	a3,68(sp)
    3a7c:	000076b7          	lui	a3,0x7
    3a80:	61868693          	addi	a3,a3,1560 # 7618 <digits>
    3a84:	04d12423          	sw	a3,72(sp)
    3a88:	000076b7          	lui	a3,0x7
    3a8c:	5f468693          	addi	a3,a3,1524 # 75f4 <labels.2>
    3a90:	04d12623          	sw	a3,76(sp)
    3a94:	000076b7          	lui	a3,0x7
    3a98:	81018713          	addi	a4,gp,-2032 # 78d8 <colors.0>
    3a9c:	53c68693          	addi	a3,a3,1340 # 753c <font.1>
    3aa0:	00e12e23          	sw	a4,28(sp)
    3aa4:	00000b93          	li	s7,0
    3aa8:	02d12023          	sw	a3,32(sp)
    3aac:	001b5d13          	srli	s10,s6,0x1
    3ab0:	00000413          	li	s0,0
    3ab4:	ff700613          	li	a2,-9
    3ab8:	fea00713          	li	a4,-22
    3abc:	01400c13          	li	s8,20
    3ac0:	00900c93          	li	s9,9
    3ac4:	000e8f13          	mv	t5,t4
    3ac8:	00088313          	mv	t1,a7
    3acc:	280b8063          	beqz	s7,3d4c <game_assets_init+0x350>
    3ad0:	01300693          	li	a3,19
    3ad4:	54db8e63          	beq	s7,a3,4030 <game_assets_init+0x634>
    3ad8:	5b8b8063          	beq	s7,s8,4078 <game_assets_init+0x67c>
    3adc:	00100693          	li	a3,1
    3ae0:	52db9a63          	bne	s7,a3,4014 <game_assets_init+0x618>
    3ae4:	04000693          	li	a3,64
    3ae8:	ff800e13          	li	t3,-8
    3aec:	04000f93          	li	t6,64
    3af0:	00068a13          	mv	s4,a3
    3af4:	036a5833          	divu	a6,s4,s6
    3af8:	036fd933          	divu	s2,t6,s6
    3afc:	00181693          	slli	a3,a6,0x1
    3b00:	00f68693          	addi	a3,a3,15
    3b04:	ff06fd93          	andi	s11,a3,-16
    3b08:	03b908b3          	mul	a7,s2,s11
    3b0c:	07f88893          	addi	a7,a7,127
    3b10:	f808f893          	andi	a7,a7,-128
    3b14:	008886b3          	add	a3,a7,s0
    3b18:	56d36a63          	bltu	t1,a3,408c <game_assets_init+0x690>
    3b1c:	00850eb3          	add	t4,a0,s0
    3b20:	011e82b3          	add	t0,t4,a7
    3b24:	00aeb3b3          	sltu	t2,t4,a0
    3b28:	01d2b5b3          	sltu	a1,t0,t4
    3b2c:	007585b3          	add	a1,a1,t2
    3b30:	54059e63          	bnez	a1,408c <game_assets_init+0x690>
    3b34:	100005b7          	lui	a1,0x10000
    3b38:	5455ea63          	bltu	a1,t0,408c <game_assets_init+0x690>
    3b3c:	04012383          	lw	t2,64(sp)
    3b40:	01081593          	slli	a1,a6,0x10
    3b44:	0105d593          	srli	a1,a1,0x10
    3b48:	01091293          	slli	t0,s2,0x10
    3b4c:	0075f5b3          	and	a1,a1,t2
    3b50:	0055e5b3          	or	a1,a1,t0
    3b54:	00b7a423          	sw	a1,8(a5)
    3b58:	81f00593          	li	a1,-2017
    3b5c:	00b79623          	sh	a1,12(a5)
    3b60:	f0100593          	li	a1,-255
    3b64:	008f02b3          	add	t0,t5,s0
    3b68:	00b79723          	sh	a1,14(a5)
    3b6c:	00100593          	li	a1,1
    3b70:	01d7a023          	sw	t4,0(a5)
    3b74:	00b7a823          	sw	a1,16(a5)
    3b78:	00512a23          	sw	t0,20(sp)
    3b7c:	01b7a223          	sw	s11,4(a5)
    3b80:	0007aa23          	sw	zero,20(a5)
    3b84:	0007ac23          	sw	zero,24(a5)
    3b88:	0007ae23          	sw	zero,28(a5)
    3b8c:	00028593          	mv	a1,t0
    3b90:	00588eb3          	add	t4,a7,t0
    3b94:	00088863          	beqz	a7,3ba4 <game_assets_init+0x1a8>
    3b98:	00058023          	sb	zero,0(a1) # 10000000 <__freertos_irq_stack_top+0xffe5300>
    3b9c:	00158593          	addi	a1,a1,1
    3ba0:	febe9ce3          	bne	t4,a1,3b98 <game_assets_init+0x19c>
    3ba4:	176fee63          	bltu	t6,s6,3d20 <game_assets_init+0x324>
    3ba8:	04412403          	lw	s0,68(sp)
    3bac:	002b9e93          	slli	t4,s7,0x2
    3bb0:	001e1f93          	slli	t6,t3,0x1
    3bb4:	008e8eb3          	add	t4,t4,s0
    3bb8:	04812403          	lw	s0,72(sp)
    3bbc:	00371593          	slli	a1,a4,0x3
    3bc0:	00e585b3          	add	a1,a1,a4
    3bc4:	01f404b3          	add	s1,s0,t6
    3bc8:	04c12f83          	lw	t6,76(sp)
    3bcc:	ffcd0993          	addi	s3,s10,-4 # fffc <__global_pointer$+0x7f34>
    3bd0:	000d0893          	mv	a7,s10
    3bd4:	00bf85b3          	add	a1,t6,a1
    3bd8:	00b12423          	sw	a1,8(sp)
    3bdc:	ffeb8593          	addi	a1,s7,-2
    3be0:	00000393          	li	t2,0
    3be4:	00000293          	li	t0,0
    3be8:	00b12c23          	sw	a1,24(sp)
    3bec:	02d12223          	sw	a3,36(sp)
    3bf0:	000a0a93          	mv	s5,s4
    3bf4:	02c12423          	sw	a2,40(sp)
    3bf8:	02f12623          	sw	a5,44(sp)
    3bfc:	02e12823          	sw	a4,48(sp)
    3c00:	03e12a23          	sw	t5,52(sp)
    3c04:	02a12c23          	sw	a0,56(sp)
    3c08:	02612e23          	sw	t1,60(sp)
    3c0c:	0f6ae263          	bltu	s5,s6,3cf0 <game_assets_init+0x2f4>
    3c10:	0028df93          	srli	t6,a7,0x2
    3c14:	001f9793          	slli	a5,t6,0x1
    3c18:	01f787b3          	add	a5,a5,t6
    3c1c:	00e00313          	li	t1,14
    3c20:	40f307b3          	sub	a5,t1,a5
    3c24:	00f12223          	sw	a5,4(sp)
    3c28:	0018d793          	srli	a5,a7,0x1
    3c2c:	00f12823          	sw	a5,16(sp)
    3c30:	01412783          	lw	a5,20(sp)
    3c34:	01000613          	li	a2,16
    3c38:	01500513          	li	a0,21
    3c3c:	01f12623          	sw	t6,12(sp)
    3c40:	007787b3          	add	a5,a5,t2
    3c44:	ff0d0593          	addi	a1,s10,-16
    3c48:	41a60633          	sub	a2,a2,s10
    3c4c:	000d0693          	mv	a3,s10
    3c50:	00000713          	li	a4,0
    3c54:	02f00f13          	li	t5,47
    3c58:	19756663          	bltu	a0,s7,3de4 <game_assets_init+0x3e8>
    3c5c:	30ab8c63          	beq	s7,a0,3f74 <game_assets_init+0x578>
    3c60:	2fccf663          	bgeu	s9,t3,3f4c <game_assets_init+0x550>
    3c64:	017c6663          	bltu	s8,s7,3c70 <game_assets_init+0x274>
    3c68:	000ea303          	lw	t1,0(t4)
    3c6c:	00030067          	jr	t1
    3c70:	ff888613          	addi	a2,a7,-8
    3c74:	02c60533          	mul	a0,a2,a2
    3c78:	00300593          	li	a1,3
    3c7c:	0340006f          	j	3cb0 <game_assets_init+0x2b4>
    3c80:	00700f93          	li	t6,7
    3c84:	33fb8263          	beq	s7,t6,3fa8 <game_assets_init+0x5ac>
    3c88:	03000f13          	li	t5,48
    3c8c:	2e6f4a63          	blt	t5,t1,3f80 <game_assets_init+0x584>
    3c90:	fe000313          	li	t1,-32
    3c94:	00678023          	sb	t1,0(a5)
    3c98:	fff00313          	li	t1,-1
    3c9c:	006780a3          	sb	t1,1(a5)
    3ca0:	00170713          	addi	a4,a4,1
    3ca4:	00278793          	addi	a5,a5,2
    3ca8:	016686b3          	add	a3,a3,s6
    3cac:	05077263          	bgeu	a4,a6,3cf0 <game_assets_init+0x2f4>
    3cb0:	ff868f13          	addi	t5,a3,-8
    3cb4:	03ef0333          	mul	t1,t5,t5
    3cb8:	01812f83          	lw	t6,24(sp)
    3cbc:	00a30333          	add	t1,t1,a0
    3cc0:	fdf5e0e3          	bltu	a1,t6,3c80 <game_assets_init+0x284>
    3cc4:	03100f13          	li	t5,49
    3cc8:	2a6f4c63          	blt	t5,t1,3f80 <game_assets_init+0x584>
    3ccc:	00800f13          	li	t5,8
    3cd0:	306f4463          	blt	t5,t1,3fd8 <game_assets_init+0x5dc>
    3cd4:	fff00313          	li	t1,-1
    3cd8:	00678023          	sb	t1,0(a5)
    3cdc:	006780a3          	sb	t1,1(a5)
    3ce0:	00170713          	addi	a4,a4,1
    3ce4:	00278793          	addi	a5,a5,2
    3ce8:	016686b3          	add	a3,a3,s6
    3cec:	fd0762e3          	bltu	a4,a6,3cb0 <game_assets_init+0x2b4>
    3cf0:	00128293          	addi	t0,t0,1
    3cf4:	01b383b3          	add	t2,t2,s11
    3cf8:	016888b3          	add	a7,a7,s6
    3cfc:	016989b3          	add	s3,s3,s6
    3d00:	f122e6e3          	bltu	t0,s2,3c0c <game_assets_init+0x210>
    3d04:	02412683          	lw	a3,36(sp)
    3d08:	02812603          	lw	a2,40(sp)
    3d0c:	02c12783          	lw	a5,44(sp)
    3d10:	03012703          	lw	a4,48(sp)
    3d14:	03412f03          	lw	t5,52(sp)
    3d18:	03812503          	lw	a0,56(sp)
    3d1c:	03c12303          	lw	t1,60(sp)
    3d20:	01c12803          	lw	a6,28(sp)
    3d24:	001b8b93          	addi	s7,s7,1
    3d28:	01a00593          	li	a1,26
    3d2c:	00280813          	addi	a6,a6,2
    3d30:	01012e23          	sw	a6,28(sp)
    3d34:	00170713          	addi	a4,a4,1
    3d38:	02078793          	addi	a5,a5,32
    3d3c:	00160613          	addi	a2,a2,1
    3d40:	40bb8263          	beq	s7,a1,4144 <game_assets_init+0x748>
    3d44:	00068413          	mv	s0,a3
    3d48:	d80b94e3          	bnez	s7,3ad0 <game_assets_init+0xd4>
    3d4c:	02000693          	li	a3,32
    3d50:	00060e13          	mv	t3,a2
    3d54:	02000f93          	li	t6,32
    3d58:	00068a13          	mv	s4,a3
    3d5c:	d99ff06f          	j	3af4 <game_assets_init+0xf8>
    3d60:	fe088f93          	addi	t6,a7,-32
    3d64:	fe068313          	addi	t1,a3,-32
    3d68:	03ff8fb3          	mul	t6,t6,t6
    3d6c:	2a300a13          	li	s4,675
    3d70:	02630333          	mul	t1,t1,t1
    3d74:	01f30333          	add	t1,t1,t6
    3d78:	046a4063          	blt	s4,t1,3db8 <game_assets_init+0x3bc>
    3d7c:	0ff00413          	li	s0,255
    3d80:	20644863          	blt	s0,t1,3f90 <game_assets_init+0x594>
    3d84:	00078023          	sb	zero,0(a5)
    3d88:	ffd00313          	li	t1,-3
    3d8c:	006780a3          	sb	t1,1(a5)
    3d90:	00170713          	addi	a4,a4,1
    3d94:	00278793          	addi	a5,a5,2
    3d98:	016686b3          	add	a3,a3,s6
    3d9c:	016585b3          	add	a1,a1,s6
    3da0:	41660633          	sub	a2,a2,s6
    3da4:	f50776e3          	bgeu	a4,a6,3cf0 <game_assets_init+0x2f4>
    3da8:	fe068313          	addi	t1,a3,-32
    3dac:	02630333          	mul	t1,t1,t1
    3db0:	01f30333          	add	t1,t1,t6
    3db4:	fc6a54e3          	bge	s4,t1,3d7c <game_assets_init+0x380>
    3db8:	0f800313          	li	t1,248
    3dbc:	01f00f93          	li	t6,31
    3dc0:	01f78023          	sb	t6,0(a5)
    3dc4:	006780a3          	sb	t1,1(a5)
    3dc8:	00170713          	addi	a4,a4,1
    3dcc:	00278793          	addi	a5,a5,2
    3dd0:	016686b3          	add	a3,a3,s6
    3dd4:	016585b3          	add	a1,a1,s6
    3dd8:	41660633          	sub	a2,a2,s6
    3ddc:	f1077ae3          	bgeu	a4,a6,3cf0 <game_assets_init+0x2f4>
    3de0:	e7757ee3          	bgeu	a0,s7,3c5c <game_assets_init+0x260>
    3de4:	fcdf6ae3          	bltu	t5,a3,3db8 <game_assets_init+0x3bc>
    3de8:	00600413          	li	s0,6
    3dec:	0286d333          	divu	t1,a3,s0
    3df0:	00812f83          	lw	t6,8(sp)
    3df4:	006f8333          	add	t1,t6,t1
    3df8:	00034303          	lbu	t1,0(t1)
    3dfc:	fa030ee3          	beqz	t1,3db8 <game_assets_init+0x3bc>
    3e00:	00d00f93          	li	t6,13
    3e04:	fb1feae3          	bltu	t6,a7,3db8 <game_assets_init+0x3bc>
    3e08:	0286ffb3          	remu	t6,a3,s0
    3e0c:	00500a13          	li	s4,5
    3e10:	fb4f84e3          	beq	t6,s4,3db8 <game_assets_init+0x3bc>
    3e14:	02012403          	lw	s0,32(sp)
    3e18:	fbf30313          	addi	t1,t1,-65
    3e1c:	00331a13          	slli	s4,t1,0x3
    3e20:	406a0333          	sub	t1,s4,t1
    3e24:	00640333          	add	t1,s0,t1
    3e28:	01012403          	lw	s0,16(sp)
    3e2c:	01000a13          	li	s4,16
    3e30:	01fa5a33          	srl	s4,s4,t6
    3e34:	00830333          	add	t1,t1,s0
    3e38:	00034303          	lbu	t1,0(t1)
    3e3c:	01437333          	and	t1,t1,s4
    3e40:	f6030ce3          	beqz	t1,3db8 <game_assets_init+0x3bc>
    3e44:	01600a13          	li	s4,22
    3e48:	0fd00313          	li	t1,253
    3e4c:	02000f93          	li	t6,32
    3e50:	f74b98e3          	bne	s7,s4,3dc0 <game_assets_init+0x3c4>
    3e54:	00700313          	li	t1,7
    3e58:	0e000f93          	li	t6,224
    3e5c:	f65ff06f          	j	3dc0 <game_assets_init+0x3c4>
    3e60:	ff468313          	addi	t1,a3,-12
    3e64:	00700413          	li	s0,7
    3e68:	01f00a13          	li	s4,31
    3e6c:	ff800f93          	li	t6,-8
    3e70:	02646863          	bltu	s0,t1,3ea0 <game_assets_init+0x4a4>
    3e74:	01478023          	sb	s4,0(a5)
    3e78:	01f780a3          	sb	t6,1(a5)
    3e7c:	00170713          	addi	a4,a4,1
    3e80:	00278793          	addi	a5,a5,2
    3e84:	016686b3          	add	a3,a3,s6
    3e88:	016585b3          	add	a1,a1,s6
    3e8c:	41660633          	sub	a2,a2,s6
    3e90:	e70770e3          	bgeu	a4,a6,3cf0 <game_assets_init+0x2f4>
    3e94:	ff468313          	addi	t1,a3,-12
    3e98:	00700413          	li	s0,7
    3e9c:	fc647ce3          	bgeu	s0,t1,3e74 <game_assets_init+0x478>
    3ea0:	0ff00313          	li	t1,255
    3ea4:	0c000f93          	li	t6,192
    3ea8:	f19ff06f          	j	3dc0 <game_assets_init+0x3c4>
    3eac:	00300f93          	li	t6,3
    3eb0:	ffe68313          	addi	t1,a3,-2
    3eb4:	01f00a13          	li	s4,31
    3eb8:	026ff863          	bgeu	t6,t1,3ee8 <game_assets_init+0x4ec>
    3ebc:	ff800313          	li	t1,-8
    3ec0:	01478023          	sb	s4,0(a5)
    3ec4:	006780a3          	sb	t1,1(a5)
    3ec8:	00170713          	addi	a4,a4,1
    3ecc:	00278793          	addi	a5,a5,2
    3ed0:	016686b3          	add	a3,a3,s6
    3ed4:	016585b3          	add	a1,a1,s6
    3ed8:	41660633          	sub	a2,a2,s6
    3edc:	e1077ae3          	bgeu	a4,a6,3cf0 <game_assets_init+0x2f4>
    3ee0:	ffe68313          	addi	t1,a3,-2
    3ee4:	fc6fece3          	bltu	t6,t1,3ebc <game_assets_init+0x4c0>
    3ee8:	07f00313          	li	t1,127
    3eec:	0ff00f93          	li	t6,255
    3ef0:	ed1ff06f          	j	3dc0 <game_assets_init+0x3c4>
    3ef4:	00c12403          	lw	s0,12(sp)
    3ef8:	0026d313          	srli	t1,a3,0x2
    3efc:	01f00a13          	li	s4,31
    3f00:	ff800f93          	li	t6,-8
    3f04:	02640e63          	beq	s0,t1,3f40 <game_assets_init+0x544>
    3f08:	00640333          	add	t1,s0,t1
    3f0c:	00700413          	li	s0,7
    3f10:	08830863          	beq	t1,s0,3fa0 <game_assets_init+0x5a4>
    3f14:	01478023          	sb	s4,0(a5)
    3f18:	01f780a3          	sb	t6,1(a5)
    3f1c:	00170713          	addi	a4,a4,1
    3f20:	00278793          	addi	a5,a5,2
    3f24:	016686b3          	add	a3,a3,s6
    3f28:	016585b3          	add	a1,a1,s6
    3f2c:	41660633          	sub	a2,a2,s6
    3f30:	dd0770e3          	bgeu	a4,a6,3cf0 <game_assets_init+0x2f4>
    3f34:	00c12403          	lw	s0,12(sp)
    3f38:	0026d313          	srli	t1,a3,0x2
    3f3c:	fc6416e3          	bne	s0,t1,3f08 <game_assets_init+0x50c>
    3f40:	0f800313          	li	t1,248
    3f44:	00000f93          	li	t6,0
    3f48:	e79ff06f          	j	3dc0 <game_assets_init+0x3c4>
    3f4c:	00412a03          	lw	s4,4(sp)
    3f50:	0004d303          	lhu	t1,0(s1)
    3f54:	0026df93          	srli	t6,a3,0x2
    3f58:	41fa0fb3          	sub	t6,s4,t6
    3f5c:	41f35333          	sra	t1,t1,t6
    3f60:	00137313          	andi	t1,t1,1
    3f64:	e4030ae3          	beqz	t1,3db8 <game_assets_init+0x3bc>
    3f68:	0cf00313          	li	t1,207
    3f6c:	0fb00f93          	li	t6,251
    3f70:	e51ff06f          	j	3dc0 <game_assets_init+0x3c4>
    3f74:	03900313          	li	t1,57
    3f78:	0c900f93          	li	t6,201
    3f7c:	e45ff06f          	j	3dc0 <game_assets_init+0x3c4>
    3f80:	01f00313          	li	t1,31
    3f84:	00678023          	sb	t1,0(a5)
    3f88:	ff800313          	li	t1,-8
    3f8c:	d11ff06f          	j	3c9c <game_assets_init+0x2a0>
    3f90:	01f00313          	li	t1,31
    3f94:	00678023          	sb	t1,0(a5)
    3f98:	07800313          	li	t1,120
    3f9c:	df1ff06f          	j	3d8c <game_assets_init+0x390>
    3fa0:	00078023          	sb	zero,0(a5)
    3fa4:	f75ff06f          	j	3f18 <game_assets_init+0x51c>
    3fa8:	41ff5413          	srai	s0,t5,0x1f
    3fac:	41f65a13          	srai	s4,a2,0x1f
    3fb0:	01e44333          	xor	t1,s0,t5
    3fb4:	00ca4fb3          	xor	t6,s4,a2
    3fb8:	414f8f33          	sub	t5,t6,s4
    3fbc:	40830333          	sub	t1,t1,s0
    3fc0:	006f0333          	add	t1,t5,t1
    3fc4:	fa6bcee3          	blt	s7,t1,3f80 <game_assets_init+0x584>
    3fc8:	07f00313          	li	t1,127
    3fcc:	00678023          	sb	t1,0(a5)
    3fd0:	00600313          	li	t1,6
    3fd4:	cc9ff06f          	j	3c9c <game_assets_init+0x2a0>
    3fd8:	01c12303          	lw	t1,28(sp)
    3fdc:	00278793          	addi	a5,a5,2
    3fe0:	00170713          	addi	a4,a4,1
    3fe4:	ffc35303          	lhu	t1,-4(t1)
    3fe8:	016686b3          	add	a3,a3,s6
    3fec:	00835f13          	srli	t5,t1,0x8
    3ff0:	fe678f23          	sb	t1,-2(a5)
    3ff4:	ffe78fa3          	sb	t5,-1(a5)
    3ff8:	cb076ce3          	bltu	a4,a6,3cb0 <game_assets_init+0x2b4>
    3ffc:	00128293          	addi	t0,t0,1
    4000:	01b383b3          	add	t2,t2,s11
    4004:	016888b3          	add	a7,a7,s6
    4008:	016989b3          	add	s3,s3,s6
    400c:	c122e0e3          	bltu	t0,s2,3c0c <game_assets_init+0x210>
    4010:	cf5ff06f          	j	3d04 <game_assets_init+0x308>
    4014:	00600693          	li	a3,6
    4018:	02db9663          	bne	s7,a3,4044 <game_assets_init+0x648>
    401c:	00800693          	li	a3,8
    4020:	ffd00e13          	li	t3,-3
    4024:	01800f93          	li	t6,24
    4028:	00068a13          	mv	s4,a3
    402c:	ac9ff06f          	j	3af4 <game_assets_init+0xf8>
    4030:	02000693          	li	a3,32
    4034:	00a00e13          	li	t3,10
    4038:	02000f93          	li	t6,32
    403c:	00068a13          	mv	s4,a3
    4040:	ab5ff06f          	j	3af4 <game_assets_init+0xf8>
    4044:	10ccf863          	bgeu	s9,a2,4154 <game_assets_init+0x758>
    4048:	01500693          	li	a3,21
    404c:	00060e13          	mv	t3,a2
    4050:	00db9a63          	bne	s7,a3,4064 <game_assets_init+0x668>
    4054:	00400693          	li	a3,4
    4058:	2d000f93          	li	t6,720
    405c:	00068a13          	mv	s4,a3
    4060:	a95ff06f          	j	3af4 <game_assets_init+0xf8>
    4064:	01000f93          	li	t6,16
    4068:	1176f463          	bgeu	a3,s7,4170 <game_assets_init+0x774>
    406c:	04000693          	li	a3,64
    4070:	00068a13          	mv	s4,a3
    4074:	a81ff06f          	j	3af4 <game_assets_init+0xf8>
    4078:	02000693          	li	a3,32
    407c:	00b00e13          	li	t3,11
    4080:	02000f93          	li	t6,32
    4084:	00068a13          	mv	s4,a3
    4088:	a6dff06f          	j	3af4 <game_assets_init+0xf8>
    408c:	ffc00513          	li	a0,-4
    4090:	07c12403          	lw	s0,124(sp)
    4094:	07812483          	lw	s1,120(sp)
    4098:	07412903          	lw	s2,116(sp)
    409c:	07012983          	lw	s3,112(sp)
    40a0:	06c12a03          	lw	s4,108(sp)
    40a4:	06812a83          	lw	s5,104(sp)
    40a8:	06412b03          	lw	s6,100(sp)
    40ac:	06012b83          	lw	s7,96(sp)
    40b0:	05c12c03          	lw	s8,92(sp)
    40b4:	05812c83          	lw	s9,88(sp)
    40b8:	05412d03          	lw	s10,84(sp)
    40bc:	05012d83          	lw	s11,80(sp)
    40c0:	08010113          	addi	sp,sp,128
    40c4:	00008067          	ret
    40c8:	0019d313          	srli	t1,s3,0x1
    40cc:	01800513          	li	a0,24
    40d0:	00130313          	addi	t1,t1,1
    40d4:	00200f93          	li	t6,2
    40d8:	fff00f13          	li	t5,-1
    40dc:	01f00a13          	li	s4,31
    40e0:	ff800413          	li	s0,-8
    40e4:	00058693          	mv	a3,a1
    40e8:	0205ce63          	bltz	a1,4124 <game_assets_init+0x728>
    40ec:	05356063          	bltu	a0,s3,412c <game_assets_init+0x730>
    40f0:	02d36e63          	bltu	t1,a3,412c <game_assets_init+0x730>
    40f4:	04dfd263          	bge	t6,a3,4138 <game_assets_init+0x73c>
    40f8:	07f00693          	li	a3,127
    40fc:	00d78023          	sb	a3,0(a5)
    4100:	00600693          	li	a3,6
    4104:	00d780a3          	sb	a3,1(a5)
    4108:	00170713          	addi	a4,a4,1
    410c:	00278793          	addi	a5,a5,2
    4110:	016585b3          	add	a1,a1,s6
    4114:	41660633          	sub	a2,a2,s6
    4118:	bd077ce3          	bgeu	a4,a6,3cf0 <game_assets_init+0x2f4>
    411c:	00058693          	mv	a3,a1
    4120:	fc05d6e3          	bgez	a1,40ec <game_assets_init+0x6f0>
    4124:	00060693          	mv	a3,a2
    4128:	fd3574e3          	bgeu	a0,s3,40f0 <game_assets_init+0x6f4>
    412c:	01478023          	sb	s4,0(a5)
    4130:	008780a3          	sb	s0,1(a5)
    4134:	fd5ff06f          	j	4108 <game_assets_init+0x70c>
    4138:	01e78023          	sb	t5,0(a5)
    413c:	01e780a3          	sb	t5,1(a5)
    4140:	fc9ff06f          	j	4108 <game_assets_init+0x70c>
    4144:	00068513          	mv	a0,a3
    4148:	f49ff06f          	j	4090 <game_assets_init+0x694>
    414c:	ffe00513          	li	a0,-2
    4150:	f41ff06f          	j	4090 <game_assets_init+0x694>
    4154:	00c00693          	li	a3,12
    4158:	00060e13          	mv	t3,a2
    415c:	01400f93          	li	t6,20
    4160:	00068a13          	mv	s4,a3
    4164:	991ff06f          	j	3af4 <game_assets_init+0xf8>
    4168:	ffe00513          	li	a0,-2
    416c:	00008067          	ret
    4170:	01000693          	li	a3,16
    4174:	00068a13          	mv	s4,a3
    4178:	97dff06f          	j	3af4 <game_assets_init+0xf8>

0000417c <game_export>:
    417c:	5e050a63          	beqz	a0,4770 <game_export+0x5f4>
    4180:	5e058863          	beqz	a1,4770 <game_export+0x5f4>
    4184:	5e060663          	beqz	a2,4770 <game_export+0x5f4>
    4188:	fc010113          	addi	sp,sp,-64
    418c:	02812e23          	sw	s0,60(sp)
    4190:	02912c23          	sw	s1,56(sp)
    4194:	03212a23          	sw	s2,52(sp)
    4198:	03312823          	sw	s3,48(sp)
    419c:	03412623          	sw	s4,44(sp)
    41a0:	03512423          	sw	s5,40(sp)
    41a4:	03612223          	sw	s6,36(sp)
    41a8:	03712023          	sw	s7,32(sp)
    41ac:	01812e23          	sw	s8,28(sp)
    41b0:	01912c23          	sw	s9,24(sp)
    41b4:	01a12a23          	sw	s10,20(sp)
    41b8:	00100793          	li	a5,1
    41bc:	52f70c63          	beq	a4,a5,46f4 <game_export+0x578>
    41c0:	00400793          	li	a5,4
    41c4:	5af71a63          	bne	a4,a5,4778 <game_export+0x5fc>
    41c8:	000127b7          	lui	a5,0x12
    41cc:	00f507b3          	add	a5,a0,a5
    41d0:	0347d783          	lhu	a5,52(a5) # 12034 <__global_pointer$+0x9f6c>
    41d4:	02078793          	addi	a5,a5,32
    41d8:	5af6e463          	bltu	a3,a5,4780 <game_export+0x604>
    41dc:	00500cb7          	lui	s9,0x500
    41e0:	0fac8c93          	addi	s9,s9,250 # 5000fa <__freertos_irq_stack_top+0x4e53fa>
    41e4:	0f000a13          	li	s4,240
    41e8:	0f000993          	li	s3,240
    41ec:	00200e13          	li	t3,2
    41f0:	000127b7          	lui	a5,0x12
    41f4:	00f507b3          	add	a5,a0,a5
    41f8:	03c7d783          	lhu	a5,60(a5) # 1203c <__global_pointer$+0x9f74>
    41fc:	14079663          	bnez	a5,4348 <game_export+0x1cc>
    4200:	000126b7          	lui	a3,0x12
    4204:	00d506b3          	add	a3,a0,a3
    4208:	0346d683          	lhu	a3,52(a3) # 12034 <__global_pointer$+0x9f6c>
    420c:	00060793          	mv	a5,a2
    4210:	00100313          	li	t1,1
    4214:	00000293          	li	t0,0
    4218:	18068263          	beqz	a3,439c <game_export+0x220>
    421c:	00100793          	li	a5,1
    4220:	00a00f93          	li	t6,10
    4224:	00f71463          	bne	a4,a5,422c <game_export+0xb0>
    4228:	00800f93          	li	t6,8
    422c:	00010937          	lui	s2,0x10
    4230:	2d000493          	li	s1,720
    4234:	000123b7          	lui	t2,0x12
    4238:	01250eb3          	add	t4,a0,s2
    423c:	41c4d4b3          	sra	s1,s1,t3
    4240:	00000313          	li	t1,0
    4244:	00100413          	li	s0,1
    4248:	fff90913          	addi	s2,s2,-1 # ffff <__global_pointer$+0x7f37>
    424c:	00ff0ab7          	lui	s5,0xff0
    4250:	007503b3          	add	t2,a0,t2
    4254:	0940006f          	j	42e8 <game_export+0x16c>
    4258:	01758bb3          	add	s7,a1,s7
    425c:	008bdb03          	lhu	s6,8(s7)
    4260:	0046a683          	lw	a3,4(a3)
    4264:	41f7d7b3          	sra	a5,a5,t6
    4268:	001b5c13          	srli	s8,s6,0x1
    426c:	418787b3          	sub	a5,a5,s8
    4270:	0c06c463          	bltz	a3,4338 <game_export+0x1bc>
    4274:	41f6d6b3          	sra	a3,a3,t6
    4278:	00fb0b33          	add	s6,s6,a5
    427c:	05605e63          	blez	s6,42d8 <game_export+0x15c>
    4280:	00abdb03          	lhu	s6,10(s7)
    4284:	001b5b93          	srli	s7,s6,0x1
    4288:	417686b3          	sub	a3,a3,s7
    428c:	00db0b33          	add	s6,s6,a3
    4290:	05605463          	blez	s6,42d8 <game_export+0x15c>
    4294:	0537d263          	bge	a5,s3,42d8 <game_export+0x15c>
    4298:	0496d063          	bge	a3,s1,42d8 <game_export+0x15c>
    429c:	01050833          	add	a6,a0,a6
    42a0:	01082b03          	lw	s6,16(a6)
    42a4:	0127f7b3          	and	a5,a5,s2
    42a8:	00429813          	slli	a6,t0,0x4
    42ac:	00bb1b13          	slli	s6,s6,0xb
    42b0:	01069693          	slli	a3,a3,0x10
    42b4:	01060833          	add	a6,a2,a6
    42b8:	01eb6f33          	or	t5,s6,t5
    42bc:	00d7e7b3          	or	a5,a5,a3
    42c0:	0158e8b3          	or	a7,a7,s5
    42c4:	00582423          	sw	t0,8(a6)
    42c8:	00f82023          	sw	a5,0(a6)
    42cc:	01182223          	sw	a7,4(a6)
    42d0:	01e82623          	sw	t5,12(a6)
    42d4:	00128293          	addi	t0,t0,1
    42d8:	0343d783          	lhu	a5,52(t2) # 12034 <__global_pointer$+0x9f6c>
    42dc:	00130313          	addi	t1,t1,1
    42e0:	002e8e93          	addi	t4,t4,2
    42e4:	3af37e63          	bgeu	t1,a5,46a0 <game_export+0x524>
    42e8:	000edf03          	lhu	t5,0(t4)
    42ec:	005f1813          	slli	a6,t5,0x5
    42f0:	010507b3          	add	a5,a0,a6
    42f4:	01a7c683          	lbu	a3,26(a5)
    42f8:	38868e63          	beq	a3,s0,4694 <game_export+0x518>
    42fc:	01b7c883          	lbu	a7,27(a5)
    4300:	00288893          	addi	a7,a7,2
    4304:	00589b93          	slli	s7,a7,0x5
    4308:	010506b3          	add	a3,a0,a6
    430c:	0006a783          	lw	a5,0(a3)
    4310:	f407d4e3          	bgez	a5,4258 <game_export+0xdc>
    4314:	01758bb3          	add	s7,a1,s7
    4318:	008bdb03          	lhu	s6,8(s7)
    431c:	fff7c793          	not	a5,a5
    4320:	0046a683          	lw	a3,4(a3)
    4324:	01f7d7b3          	srl	a5,a5,t6
    4328:	fff7c793          	not	a5,a5
    432c:	001b5c13          	srli	s8,s6,0x1
    4330:	418787b3          	sub	a5,a5,s8
    4334:	f406d0e3          	bgez	a3,4274 <game_export+0xf8>
    4338:	fff6c693          	not	a3,a3
    433c:	01f6d6b3          	srl	a3,a3,t6
    4340:	fff6c693          	not	a3,a3
    4344:	f35ff06f          	j	4278 <game_export+0xfc>
    4348:	04000793          	li	a5,64
    434c:	41c7d7b3          	sra	a5,a5,t3
    4350:	1c000693          	li	a3,448
    4354:	41c6d6b3          	sra	a3,a3,t3
    4358:	01079793          	slli	a5,a5,0x10
    435c:	00d7e7b3          	or	a5,a5,a3
    4360:	00f62023          	sw	a5,0(a2)
    4364:	00ff07b7          	lui	a5,0xff0
    4368:	00178793          	addi	a5,a5,1 # ff0001 <__freertos_irq_stack_top+0xfd5301>
    436c:	00f62223          	sw	a5,4(a2)
    4370:	ff0007b7          	lui	a5,0xff000
    4374:	00178793          	addi	a5,a5,1 # ff000001 <__freertos_irq_stack_top+0xfefe5301>
    4378:	000126b7          	lui	a3,0x12
    437c:	00f62623          	sw	a5,12(a2)
    4380:	00062423          	sw	zero,8(a2)
    4384:	00d506b3          	add	a3,a0,a3
    4388:	0346d683          	lhu	a3,52(a3) # 12034 <__global_pointer$+0x9f6c>
    438c:	01060793          	addi	a5,a2,16
    4390:	00200313          	li	t1,2
    4394:	00100293          	li	t0,1
    4398:	e80692e3          	bnez	a3,421c <game_export+0xa0>
    439c:	000126b7          	lui	a3,0x12
    43a0:	00d506b3          	add	a3,a0,a3
    43a4:	0436c583          	lbu	a1,67(a3) # 12043 <__global_pointer$+0x9f7b>
    43a8:	08059a63          	bnez	a1,443c <game_export+0x2c0>
    43ac:	0466c583          	lbu	a1,70(a3)
    43b0:	00059663          	bnez	a1,43bc <game_export+0x240>
    43b4:	0386d583          	lhu	a1,56(a3)
    43b8:	3a059463          	bnez	a1,4760 <game_export+0x5e4>
    43bc:	000126b7          	lui	a3,0x12
    43c0:	00d506b3          	add	a3,a0,a3
    43c4:	00100593          	li	a1,1
    43c8:	02c6a683          	lw	a3,44(a3) # 1202c <__global_pointer$+0x9f64>
    43cc:	00a00813          	li	a6,10
    43d0:	34b70863          	beq	a4,a1,4720 <game_export+0x5a4>
    43d4:	3406ca63          	bltz	a3,4728 <game_export+0x5ac>
    43d8:	00012737          	lui	a4,0x12
    43dc:	00e50733          	add	a4,a0,a4
    43e0:	03072703          	lw	a4,48(a4) # 12030 <__global_pointer$+0x9f68>
    43e4:	01000593          	li	a1,16
    43e8:	4106d6b3          	sra	a3,a3,a6
    43ec:	41c5d5b3          	sra	a1,a1,t3
    43f0:	40b686b3          	sub	a3,a3,a1
    43f4:	34074e63          	bltz	a4,4750 <game_export+0x5d4>
    43f8:	41075733          	sra	a4,a4,a6
    43fc:	40b70733          	sub	a4,a4,a1
    4400:	01069693          	slli	a3,a3,0x10
    4404:	01071713          	slli	a4,a4,0x10
    4408:	0106d693          	srli	a3,a3,0x10
    440c:	00d76733          	or	a4,a4,a3
    4410:	00e7a023          	sw	a4,0(a5)
    4414:	00ff0737          	lui	a4,0xff0
    4418:	00e7a223          	sw	a4,4(a5)
    441c:	ff000737          	lui	a4,0xff000
    4420:	00431593          	slli	a1,t1,0x4
    4424:	00270713          	addi	a4,a4,2 # ff000002 <__freertos_irq_stack_top+0xfefe5302>
    4428:	0057a423          	sw	t0,8(a5)
    442c:	00e7a623          	sw	a4,12(a5)
    4430:	00030293          	mv	t0,t1
    4434:	00b607b3          	add	a5,a2,a1
    4438:	00130313          	addi	t1,t1,1
    443c:	00ff0fb7          	lui	t6,0xff0
    4440:	ff000f37          	lui	t5,0xff000
    4444:	015f8693          	addi	a3,t6,21 # ff0015 <__freertos_irq_stack_top+0xfd5315>
    4448:	003f0713          	addi	a4,t5,3 # ff000003 <__freertos_irq_stack_top+0xfefe5303>
    444c:	00012eb7          	lui	t4,0x12
    4450:	0147a023          	sw	s4,0(a5)
    4454:	00d7a223          	sw	a3,4(a5)
    4458:	0057a423          	sw	t0,8(a5)
    445c:	00e7a623          	sw	a4,12(a5)
    4460:	01d50eb3          	add	t4,a0,t4
    4464:	040ec783          	lbu	a5,64(t4) # 12040 <__global_pointer$+0x9f78>
    4468:	04078e63          	beqz	a5,44c4 <game_export+0x348>
    446c:	02800893          	li	a7,40
    4470:	41c8d8b3          	sra	a7,a7,t3
    4474:	00431793          	slli	a5,t1,0x4
    4478:	01089893          	slli	a7,a7,0x10
    447c:	00f607b3          	add	a5,a2,a5
    4480:	3e800593          	li	a1,1000
    4484:	00000713          	li	a4,0
    4488:	007f8f93          	addi	t6,t6,7
    448c:	010f0f13          	addi	t5,t5,16
    4490:	01c5d6b3          	srl	a3,a1,t3
    4494:	01e70833          	add	a6,a4,t5
    4498:	0116e6b3          	or	a3,a3,a7
    449c:	0067a423          	sw	t1,8(a5)
    44a0:	00d7a023          	sw	a3,0(a5)
    44a4:	01f7a223          	sw	t6,4(a5)
    44a8:	0107a623          	sw	a6,12(a5)
    44ac:	040ec683          	lbu	a3,64(t4)
    44b0:	00170713          	addi	a4,a4,1
    44b4:	00130313          	addi	t1,t1,1
    44b8:	01858593          	addi	a1,a1,24
    44bc:	01078793          	addi	a5,a5,16
    44c0:	fcd768e3          	bltu	a4,a3,4490 <game_export+0x314>
    44c4:	00012eb7          	lui	t4,0x12
    44c8:	01d50eb3          	add	t4,a0,t4
    44cc:	041ec783          	lbu	a5,65(t4) # 12041 <__global_pointer$+0x9f79>
    44d0:	06078263          	beqz	a5,4534 <game_export+0x3b8>
    44d4:	05000893          	li	a7,80
    44d8:	41c8d8b3          	sra	a7,a7,t3
    44dc:	00431793          	slli	a5,t1,0x4
    44e0:	00ff0fb7          	lui	t6,0xff0
    44e4:	ff000f37          	lui	t5,0xff000
    44e8:	01089893          	slli	a7,a7,0x10
    44ec:	00f607b3          	add	a5,a2,a5
    44f0:	3e800593          	li	a1,1000
    44f4:	00000713          	li	a4,0
    44f8:	008f8f93          	addi	t6,t6,8 # ff0008 <__freertos_irq_stack_top+0xfd5308>
    44fc:	020f0f13          	addi	t5,t5,32 # ff000020 <__freertos_irq_stack_top+0xfefe5320>
    4500:	01c5d6b3          	srl	a3,a1,t3
    4504:	01e70833          	add	a6,a4,t5
    4508:	0116e6b3          	or	a3,a3,a7
    450c:	0067a423          	sw	t1,8(a5)
    4510:	00d7a023          	sw	a3,0(a5)
    4514:	01f7a223          	sw	t6,4(a5)
    4518:	0107a623          	sw	a6,12(a5)
    451c:	041ec683          	lbu	a3,65(t4)
    4520:	00170713          	addi	a4,a4,1
    4524:	00130313          	addi	t1,t1,1
    4528:	01858593          	addi	a1,a1,24
    452c:	01078793          	addi	a5,a5,16
    4530:	fcd768e3          	bltu	a4,a3,4500 <game_export+0x384>
    4534:	000127b7          	lui	a5,0x12
    4538:	00f507b3          	add	a5,a0,a5
    453c:	0187a703          	lw	a4,24(a5) # 12018 <__global_pointer$+0x9f50>
    4540:	0147a683          	lw	a3,20(a5)
    4544:	03c7d783          	lhu	a5,60(a5)
    4548:	ff000f37          	lui	t5,0xff000
    454c:	00431a93          	slli	s5,t1,0x4
    4550:	000f4b37          	lui	s6,0xf4
    4554:	00010fb7          	lui	t6,0x10
    4558:	030f0f13          	addi	t5,t5,48 # ff000030 <__freertos_irq_stack_top+0xfefe5330>
    455c:	00d12223          	sw	a3,4(sp)
    4560:	00e12423          	sw	a4,8(sp)
    4564:	00f12623          	sw	a5,12(sp)
    4568:	00410a13          	addi	s4,sp,4
    456c:	015609b3          	add	s3,a2,s5
    4570:	08800493          	li	s1,136
    4574:	00000913          	li	s2,0
    4578:	240b0b13          	addi	s6,s6,576 # f4240 <__freertos_irq_stack_top+0xd9540>
    457c:	00018c37          	lui	s8,0x18
    4580:	ffff8f93          	addi	t6,t6,-1 # ffff <__global_pointer$+0x7f37>
    4584:	00ff02b7          	lui	t0,0xff0
    4588:	406f0f33          	sub	t5,t5,t1
    458c:	00a00413          	li	s0,10
    4590:	44800393          	li	t2,1096
    4594:	10000b93          	li	s7,256
    4598:	000a2883          	lw	a7,0(s4)
    459c:	01c4deb3          	srl	t4,s1,t3
    45a0:	01230833          	add	a6,t1,s2
    45a4:	0368f8b3          	remu	a7,a7,s6
    45a8:	010e9e93          	slli	t4,t4,0x10
    45ac:	00098713          	mv	a4,s3
    45b0:	3e800593          	li	a1,1000
    45b4:	6a0c0693          	addi	a3,s8,1696 # 186a0 <__global_pointer$+0x105d8>
    45b8:	01c5d7b3          	srl	a5,a1,t3
    45bc:	01d7e7b3          	or	a5,a5,t4
    45c0:	00f72023          	sw	a5,0(a4)
    45c4:	010f0d33          	add	s10,t5,a6
    45c8:	01072423          	sw	a6,8(a4)
    45cc:	01a72623          	sw	s10,12(a4)
    45d0:	01070713          	addi	a4,a4,16
    45d4:	01058593          	addi	a1,a1,16
    45d8:	00180813          	addi	a6,a6,1
    45dc:	02d8d7b3          	divu	a5,a7,a3
    45e0:	00978793          	addi	a5,a5,9
    45e4:	01f7f7b3          	and	a5,a5,t6
    45e8:	0057e7b3          	or	a5,a5,t0
    45ec:	fef72a23          	sw	a5,-12(a4)
    45f0:	02d8f8b3          	remu	a7,a7,a3
    45f4:	0286d6b3          	divu	a3,a3,s0
    45f8:	fc7590e3          	bne	a1,t2,45b8 <game_export+0x43c>
    45fc:	02848493          	addi	s1,s1,40
    4600:	00690913          	addi	s2,s2,6
    4604:	004a0a13          	addi	s4,s4,4
    4608:	06098993          	addi	s3,s3,96
    460c:	f97496e3          	bne	s1,s7,4598 <game_export+0x41c>
    4610:	000127b7          	lui	a5,0x12
    4614:	00f50533          	add	a0,a0,a5
    4618:	04254703          	lbu	a4,66(a0)
    461c:	01230793          	addi	a5,t1,18
    4620:	08071863          	bnez	a4,46b0 <game_export+0x534>
    4624:	04354683          	lbu	a3,67(a0)
    4628:	00100713          	li	a4,1
    462c:	01428293          	addi	t0,t0,20 # ff0014 <__freertos_irq_stack_top+0xfd5314>
    4630:	08e68263          	beq	a3,a4,46b4 <game_export+0x538>
    4634:	00479713          	slli	a4,a5,0x4
    4638:	00e60633          	add	a2,a2,a4
    463c:	00ff0737          	lui	a4,0xff0
    4640:	01670713          	addi	a4,a4,22 # ff0016 <__freertos_irq_stack_top+0xfd5316>
    4644:	00e62223          	sw	a4,4(a2)
    4648:	ff000737          	lui	a4,0xff000
    464c:	06170713          	addi	a4,a4,97 # ff000061 <__freertos_irq_stack_top+0xfefe5361>
    4650:	01962023          	sw	s9,0(a2)
    4654:	00f62423          	sw	a5,8(a2)
    4658:	00e62623          	sw	a4,12(a2)
    465c:	00178513          	addi	a0,a5,1 # 12001 <__global_pointer$+0x9f39>
    4660:	03c12403          	lw	s0,60(sp)
    4664:	03812483          	lw	s1,56(sp)
    4668:	03412903          	lw	s2,52(sp)
    466c:	03012983          	lw	s3,48(sp)
    4670:	02c12a03          	lw	s4,44(sp)
    4674:	02812a83          	lw	s5,40(sp)
    4678:	02412b03          	lw	s6,36(sp)
    467c:	02012b83          	lw	s7,32(sp)
    4680:	01c12c03          	lw	s8,28(sp)
    4684:	01812c83          	lw	s9,24(sp)
    4688:	01412d03          	lw	s10,20(sp)
    468c:	04010113          	addi	sp,sp,64
    4690:	00008067          	ret
    4694:	0c000b93          	li	s7,192
    4698:	00600893          	li	a7,6
    469c:	c6dff06f          	j	4308 <game_export+0x18c>
    46a0:	00429793          	slli	a5,t0,0x4
    46a4:	00f607b3          	add	a5,a2,a5
    46a8:	00128313          	addi	t1,t0,1
    46ac:	cf1ff06f          	j	439c <game_export+0x220>
    46b0:	01328293          	addi	t0,t0,19
    46b4:	02800713          	li	a4,40
    46b8:	120a8a93          	addi	s5,s5,288 # ff0120 <__freertos_irq_stack_top+0xfd5420>
    46bc:	01560ab3          	add	s5,a2,s5
    46c0:	41c75733          	sra	a4,a4,t3
    46c4:	44c00693          	li	a3,1100
    46c8:	01071713          	slli	a4,a4,0x10
    46cc:	41c6d6b3          	sra	a3,a3,t3
    46d0:	00faa423          	sw	a5,8(s5)
    46d4:	ff0007b7          	lui	a5,0xff000
    46d8:	06078793          	addi	a5,a5,96 # ff000060 <__freertos_irq_stack_top+0xfefe5360>
    46dc:	00d76733          	or	a4,a4,a3
    46e0:	00faa623          	sw	a5,12(s5)
    46e4:	00eaa023          	sw	a4,0(s5)
    46e8:	005aa223          	sw	t0,4(s5)
    46ec:	01330793          	addi	a5,t1,19
    46f0:	f45ff06f          	j	4634 <game_export+0x4b8>
    46f4:	000127b7          	lui	a5,0x12
    46f8:	00f507b3          	add	a5,a0,a5
    46fc:	0347d783          	lhu	a5,52(a5) # 12034 <__global_pointer$+0x9f6c>
    4700:	02078793          	addi	a5,a5,32
    4704:	06f6ee63          	bltu	a3,a5,4780 <game_export+0x604>
    4708:	01400cb7          	lui	s9,0x1400
    470c:	3e8c8c93          	addi	s9,s9,1000 # 14003e8 <__freertos_irq_stack_top+0x13e56e8>
    4710:	3c000a13          	li	s4,960
    4714:	3c000993          	li	s3,960
    4718:	00000e13          	li	t3,0
    471c:	ad5ff06f          	j	41f0 <game_export+0x74>
    4720:	00800813          	li	a6,8
    4724:	ca06dae3          	bgez	a3,43d8 <game_export+0x25c>
    4728:	00012737          	lui	a4,0x12
    472c:	00e50733          	add	a4,a0,a4
    4730:	fff6c693          	not	a3,a3
    4734:	03072703          	lw	a4,48(a4) # 12030 <__global_pointer$+0x9f68>
    4738:	0106d6b3          	srl	a3,a3,a6
    473c:	01000593          	li	a1,16
    4740:	fff6c693          	not	a3,a3
    4744:	41c5d5b3          	sra	a1,a1,t3
    4748:	40b686b3          	sub	a3,a3,a1
    474c:	ca0756e3          	bgez	a4,43f8 <game_export+0x27c>
    4750:	fff74713          	not	a4,a4
    4754:	01075733          	srl	a4,a4,a6
    4758:	fff74713          	not	a4,a4
    475c:	ca1ff06f          	j	43fc <game_export+0x280>
    4760:	00c6a683          	lw	a3,12(a3)
    4764:	0046f693          	andi	a3,a3,4
    4768:	cc069ae3          	bnez	a3,443c <game_export+0x2c0>
    476c:	c51ff06f          	j	43bc <game_export+0x240>
    4770:	ffe00513          	li	a0,-2
    4774:	00008067          	ret
    4778:	ffe00513          	li	a0,-2
    477c:	ee5ff06f          	j	4660 <game_export+0x4e4>
    4780:	ffc00513          	li	a0,-4
    4784:	eddff06f          	j	4660 <game_export+0x4e4>

00004788 <game_visual_init>:
    4788:	00b52023          	sw	a1,0(a0)
    478c:	00c52223          	sw	a2,4(a0)
    4790:	00052423          	sw	zero,8(a0)
    4794:	00008067          	ret

00004798 <game_visual_capture>:
    4798:	00012737          	lui	a4,0x12
    479c:	00052783          	lw	a5,0(a0)
    47a0:	00452603          	lw	a2,4(a0)
    47a4:	00e58733          	add	a4,a1,a4
    47a8:	00872683          	lw	a3,8(a4) # 12008 <__global_pointer$+0x9f40>
    47ac:	00c72703          	lw	a4,12(a4)
    47b0:	00c52023          	sw	a2,0(a0)
    47b4:	00f52223          	sw	a5,4(a0)
    47b8:	00d7a023          	sw	a3,0(a5)
    47bc:	00e7a223          	sw	a4,4(a5)
    47c0:	00000613          	li	a2,0
    47c4:	00878793          	addi	a5,a5,8
    47c8:	01a5c683          	lbu	a3,26(a1)
    47cc:	0105a703          	lw	a4,16(a1)
    47d0:	01e5c803          	lbu	a6,30(a1)
    47d4:	0045ae83          	lw	t4,4(a1)
    47d8:	0085ae03          	lw	t3,8(a1)
    47dc:	00c5a303          	lw	t1,12(a1)
    47e0:	0005af03          	lw	t5,0(a1)
    47e4:	01c5c883          	lbu	a7,28(a1)
    47e8:	00869f93          	slli	t6,a3,0x8
    47ec:	00b71713          	slli	a4,a4,0xb
    47f0:	00c76733          	or	a4,a4,a2
    47f4:	01f86833          	or	a6,a6,t6
    47f8:	00160613          	addi	a2,a2,1
    47fc:	00e7a823          	sw	a4,16(a5)
    4800:	01079a23          	sh	a6,20(a5)
    4804:	01e7a023          	sw	t5,0(a5)
    4808:	01d7a223          	sw	t4,4(a5)
    480c:	01c7a423          	sw	t3,8(a5)
    4810:	0067a623          	sw	t1,12(a5)
    4814:	80060813          	addi	a6,a2,-2048
    4818:	fff68693          	addi	a3,a3,-1
    481c:	00000713          	li	a4,0
    4820:	00089463          	bnez	a7,4828 <game_visual_capture+0x90>
    4824:	0016b713          	seqz	a4,a3
    4828:	00e78b23          	sb	a4,22(a5)
    482c:	02058593          	addi	a1,a1,32
    4830:	01878793          	addi	a5,a5,24
    4834:	f8081ae3          	bnez	a6,47c8 <game_visual_capture+0x30>
    4838:	00852783          	lw	a5,8(a0)
    483c:	00100713          	li	a4,1
    4840:	00f77463          	bgeu	a4,a5,4848 <game_visual_capture+0xb0>
    4844:	00008067          	ret
    4848:	00178793          	addi	a5,a5,1
    484c:	00f52423          	sw	a5,8(a0)
    4850:	00008067          	ret

00004854 <game_visual_apply>:
    4854:	f9010113          	addi	sp,sp,-112
    4858:	05412c23          	sw	s4,88(sp)
    485c:	06112623          	sw	ra,108(sp)
    4860:	06812423          	sw	s0,104(sp)
    4864:	06912223          	sw	s1,100(sp)
    4868:	07212023          	sw	s2,96(sp)
    486c:	05312e23          	sw	s3,92(sp)
    4870:	05512a23          	sw	s5,84(sp)
    4874:	05612823          	sw	s6,80(sp)
    4878:	05712623          	sw	s7,76(sp)
    487c:	05812423          	sw	s8,72(sp)
    4880:	05912223          	sw	s9,68(sp)
    4884:	05a12023          	sw	s10,64(sp)
    4888:	03b12e23          	sw	s11,60(sp)
    488c:	07012a03          	lw	s4,112(sp)
    4890:	3c050863          	beqz	a0,4c60 <game_visual_apply+0x40c>
    4894:	3c058663          	beqz	a1,4c60 <game_visual_apply+0x40c>
    4898:	00060993          	mv	s3,a2
    489c:	3c060263          	beqz	a2,4c60 <game_visual_apply+0x40c>
    48a0:	00068413          	mv	s0,a3
    48a4:	3a068e63          	beqz	a3,4c60 <game_visual_apply+0x40c>
    48a8:	3a0a0c63          	beqz	s4,4c60 <game_visual_apply+0x40c>
    48ac:	00100693          	li	a3,1
    48b0:	00d88663          	beq	a7,a3,48bc <game_visual_apply+0x68>
    48b4:	00400693          	li	a3,4
    48b8:	3ad89463          	bne	a7,a3,4c60 <game_visual_apply+0x40c>
    48bc:	00010637          	lui	a2,0x10
    48c0:	3b066063          	bltu	a2,a6,4c60 <game_visual_apply+0x40c>
    48c4:	00200693          	li	a3,2
    48c8:	38f6ec63          	bltu	a3,a5,4c60 <game_visual_apply+0x40c>
    48cc:	000a2023          	sw	zero,0(s4)
    48d0:	000a2223          	sw	zero,4(s4)
    48d4:	34078263          	beqz	a5,4c18 <game_visual_apply+0x3c4>
    48d8:	00852303          	lw	t1,8(a0)
    48dc:	00100693          	li	a3,1
    48e0:	3666fc63          	bgeu	a3,t1,4c58 <game_visual_apply+0x404>
    48e4:	00452a83          	lw	s5,4(a0)
    48e8:	00052c83          	lw	s9,0(a0)
    48ec:	000126b7          	lui	a3,0x12
    48f0:	00d585b3          	add	a1,a1,a3
    48f4:	004cad03          	lw	s10,4(s9)
    48f8:	004aa683          	lw	a3,4(s5)
    48fc:	0405a503          	lw	a0,64(a1)
    4900:	41a68d33          	sub	s10,a3,s10
    4904:	34c57a63          	bgeu	a0,a2,4c58 <game_visual_apply+0x404>
    4908:	000aa503          	lw	a0,0(s5)
    490c:	0085a603          	lw	a2,8(a1)
    4910:	34c51463          	bne	a0,a2,4c58 <game_visual_apply+0x404>
    4914:	00c5a603          	lw	a2,12(a1)
    4918:	34c69063          	bne	a3,a2,4c58 <game_visual_apply+0x404>
    491c:	320d0e63          	beqz	s10,4c58 <game_visual_apply+0x404>
    4920:	fff78613          	addi	a2,a5,-1
    4924:	00163613          	seqz	a2,a2
    4928:	00160613          	addi	a2,a2,1 # 10001 <__global_pointer$+0x7f39>
    492c:	33a66663          	bltu	a2,s10,4c58 <game_visual_apply+0x404>
    4930:	000ca603          	lw	a2,0(s9)
    4934:	00cd0633          	add	a2,s10,a2
    4938:	32c51063          	bne	a0,a2,4c58 <game_visual_apply+0x404>
    493c:	2c070e63          	beqz	a4,4c18 <game_visual_apply+0x3c4>
    4940:	00471493          	slli	s1,a4,0x4
    4944:	009404b3          	add	s1,s0,s1
    4948:	00600913          	li	s2,6
    494c:	00445703          	lhu	a4,4(s0)
    4950:	2d271063          	bne	a4,s2,4c10 <game_visual_apply+0x3bc>
    4954:	00c42583          	lw	a1,12(s0)
    4958:	7ff5f713          	andi	a4,a1,2047
    495c:	00171693          	slli	a3,a4,0x1
    4960:	00e686b3          	add	a3,a3,a4
    4964:	00369693          	slli	a3,a3,0x3
    4968:	00dc8733          	add	a4,s9,a3
    496c:	01c74603          	lbu	a2,28(a4)
    4970:	2a060063          	beqz	a2,4c10 <game_visual_apply+0x3bc>
    4974:	00da86b3          	add	a3,s5,a3
    4978:	01c6c603          	lbu	a2,28(a3) # 1201c <__global_pointer$+0x9f54>
    497c:	28060a63          	beqz	a2,4c10 <game_visual_apply+0x3bc>
    4980:	0186a503          	lw	a0,24(a3)
    4984:	01872603          	lw	a2,24(a4)
    4988:	28a61463          	bne	a2,a0,4c10 <game_visual_apply+0x3bc>
    498c:	28c59263          	bne	a1,a2,4c10 <game_visual_apply+0x3bc>
    4990:	01e74603          	lbu	a2,30(a4)
    4994:	26060e63          	beqz	a2,4c10 <game_visual_apply+0x3bc>
    4998:	01e6c603          	lbu	a2,30(a3)
    499c:	26060a63          	beqz	a2,4c10 <game_visual_apply+0x3bc>
    49a0:	0106a603          	lw	a2,16(a3)
    49a4:	01072583          	lw	a1,16(a4)
    49a8:	26c59463          	bne	a1,a2,4c10 <game_visual_apply+0x3bc>
    49ac:	0146a583          	lw	a1,20(a3)
    49b0:	01472503          	lw	a0,20(a4)
    49b4:	24b51e63          	bne	a0,a1,4c10 <game_visual_apply+0x3bc>
    49b8:	02cd0e33          	mul	t3,s10,a2
    49bc:	0086ad83          	lw	s11,8(a3)
    49c0:	00872503          	lw	a0,8(a4)
    49c4:	41fdd313          	srai	t1,s11,0x1f
    49c8:	41f55293          	srai	t0,a0,0x1f
    49cc:	40ad8f33          	sub	t5,s11,a0
    49d0:	01edbeb3          	sltu	t4,s11,t5
    49d4:	40530fb3          	sub	t6,t1,t0
    49d8:	41df8fb3          	sub	t6,t6,t4
    49dc:	03a62eb3          	mulhsu	t4,a2,s10
    49e0:	23cf1863          	bne	t5,t3,4c10 <game_visual_apply+0x3bc>
    49e4:	23df9663          	bne	t6,t4,4c10 <game_visual_apply+0x3bc>
    49e8:	00c6ae03          	lw	t3,12(a3)
    49ec:	00c72b03          	lw	s6,12(a4)
    49f0:	41fe5e93          	srai	t4,t3,0x1f
    49f4:	41fb5393          	srai	t2,s6,0x1f
    49f8:	416e0733          	sub	a4,t3,s6
    49fc:	00ee3c33          	sltu	s8,t3,a4
    4a00:	02bd06b3          	mul	a3,s10,a1
    4a04:	407e8bb3          	sub	s7,t4,t2
    4a08:	418b8bb3          	sub	s7,s7,s8
    4a0c:	03a5ac33          	mulhsu	s8,a1,s10
    4a10:	20d71063          	bne	a4,a3,4c10 <game_visual_apply+0x3bc>
    4a14:	1f8b9e63          	bne	s7,s8,4c10 <game_visual_apply+0x3bc>
    4a18:	00100693          	li	a3,1
    4a1c:	24d78663          	beq	a5,a3,4c68 <game_visual_apply+0x414>
    4a20:	000106b7          	lui	a3,0x10
    4a24:	fff68693          	addi	a3,a3,-1 # ffff <__global_pointer$+0x7f37>
    4a28:	03062fb3          	mulhsu	t6,a2,a6
    4a2c:	0305af33          	mulhsu	t5,a1,a6
    4a30:	41ffd513          	srai	a0,t6,0x1f
    4a34:	00d57533          	and	a0,a0,a3
    4a38:	02c80733          	mul	a4,a6,a2
    4a3c:	41ff5613          	srai	a2,t5,0x1f
    4a40:	00d676b3          	and	a3,a2,a3
    4a44:	02b80633          	mul	a2,a6,a1
    4a48:	00e50733          	add	a4,a0,a4
    4a4c:	00a73533          	sltu	a0,a4,a0
    4a50:	01f50533          	add	a0,a0,t6
    4a54:	01051593          	slli	a1,a0,0x10
    4a58:	01075713          	srli	a4,a4,0x10
    4a5c:	00e5e733          	or	a4,a1,a4
    4a60:	41055593          	srai	a1,a0,0x10
    4a64:	01b70fb3          	add	t6,a4,s11
    4a68:	00efb733          	sltu	a4,t6,a4
    4a6c:	00c68633          	add	a2,a3,a2
    4a70:	00d636b3          	sltu	a3,a2,a3
    4a74:	01e686b3          	add	a3,a3,t5
    4a78:	01069513          	slli	a0,a3,0x10
    4a7c:	01065613          	srli	a2,a2,0x10
    4a80:	00c56633          	or	a2,a0,a2
    4a84:	01c60533          	add	a0,a2,t3
    4a88:	4106d693          	srai	a3,a3,0x10
    4a8c:	006585b3          	add	a1,a1,t1
    4a90:	00c53633          	sltu	a2,a0,a2
    4a94:	01d686b3          	add	a3,a3,t4
    4a98:	00b70733          	add	a4,a4,a1
    4a9c:	000f8b13          	mv	s6,t6
    4aa0:	00e12623          	sw	a4,12(sp)
    4aa4:	00050c13          	mv	s8,a0
    4aa8:	00d60bb3          	add	s7,a2,a3
    4aac:	00c12583          	lw	a1,12(sp)
    4ab0:	800006b7          	lui	a3,0x80000
    4ab4:	00db0633          	add	a2,s6,a3
    4ab8:	01663633          	sltu	a2,a2,s6
    4abc:	00b60633          	add	a2,a2,a1
    4ac0:	14061863          	bnez	a2,4c10 <game_visual_apply+0x3bc>
    4ac4:	00dc06b3          	add	a3,s8,a3
    4ac8:	0186b6b3          	sltu	a3,a3,s8
    4acc:	017686b3          	add	a3,a3,s7
    4ad0:	14069063          	bnez	a3,4c10 <game_visual_apply+0x3bc>
    4ad4:	03d12623          	sw	t4,44(sp)
    4ad8:	02612423          	sw	t1,40(sp)
    4adc:	03112223          	sw	a7,36(sp)
    4ae0:	03012023          	sw	a6,32(sp)
    4ae4:	00f12e23          	sw	a5,28(sp)
    4ae8:	01c12c23          	sw	t3,24(sp)
    4aec:	0188d693          	srli	a3,a7,0x18
    4af0:	00889613          	slli	a2,a7,0x8
    4af4:	260b4c63          	bltz	s6,4d6c <game_visual_apply+0x518>
    4af8:	000b0513          	mv	a0,s6
    4afc:	00c12a23          	sw	a2,20(sp)
    4b00:	00d12823          	sw	a3,16(sp)
    4b04:	205010ef          	jal	ra,6508 <__divdi3>
    4b08:	01012683          	lw	a3,16(sp)
    4b0c:	01412603          	lw	a2,20(sp)
    4b10:	01812e03          	lw	t3,24(sp)
    4b14:	01c12783          	lw	a5,28(sp)
    4b18:	02012803          	lw	a6,32(sp)
    4b1c:	02412883          	lw	a7,36(sp)
    4b20:	02812303          	lw	t1,40(sp)
    4b24:	02c12e83          	lw	t4,44(sp)
    4b28:	00050f13          	mv	t5,a0
    4b2c:	0c89d583          	lhu	a1,200(s3)
    4b30:	0ca9d703          	lhu	a4,202(s3)
    4b34:	03d12623          	sw	t4,44(sp)
    4b38:	0015d593          	srli	a1,a1,0x1
    4b3c:	40bf0f33          	sub	t5,t5,a1
    4b40:	00175713          	srli	a4,a4,0x1
    4b44:	000085b7          	lui	a1,0x8
    4b48:	00e12823          	sw	a4,16(sp)
    4b4c:	02612423          	sw	t1,40(sp)
    4b50:	03e12223          	sw	t5,36(sp)
    4b54:	03c12023          	sw	t3,32(sp)
    4b58:	00bf05b3          	add	a1,t5,a1
    4b5c:	00010537          	lui	a0,0x10
    4b60:	1a0c4463          	bltz	s8,4d08 <game_visual_apply+0x4b4>
    4b64:	0aa5f663          	bgeu	a1,a0,4c10 <game_visual_apply+0x3bc>
    4b68:	000c0513          	mv	a0,s8
    4b6c:	000b8593          	mv	a1,s7
    4b70:	01112e23          	sw	a7,28(sp)
    4b74:	01012c23          	sw	a6,24(sp)
    4b78:	00f12a23          	sw	a5,20(sp)
    4b7c:	18d010ef          	jal	ra,6508 <__divdi3>
    4b80:	01012703          	lw	a4,16(sp)
    4b84:	01412783          	lw	a5,20(sp)
    4b88:	01812803          	lw	a6,24(sp)
    4b8c:	01c12883          	lw	a7,28(sp)
    4b90:	02012e03          	lw	t3,32(sp)
    4b94:	02412f03          	lw	t5,36(sp)
    4b98:	02812303          	lw	t1,40(sp)
    4b9c:	02c12e83          	lw	t4,44(sp)
    4ba0:	40e506b3          	sub	a3,a0,a4
    4ba4:	00008637          	lui	a2,0x8
    4ba8:	06c6d463          	bge	a3,a2,4c10 <game_visual_apply+0x3bc>
    4bac:	00c12703          	lw	a4,12(sp)
    4bb0:	00e34663          	blt	t1,a4,4bbc <game_visual_apply+0x368>
    4bb4:	20671663          	bne	a4,t1,4dc0 <game_visual_apply+0x56c>
    4bb8:	216df463          	bgeu	s11,s6,4dc0 <game_visual_apply+0x56c>
    4bbc:	41bb0db3          	sub	s11,s6,s11
    4bc0:	217ec463          	blt	t4,s7,4dc8 <game_visual_apply+0x574>
    4bc4:	01db9463          	bne	s7,t4,4bcc <game_visual_apply+0x378>
    4bc8:	218e6063          	bltu	t3,s8,4dc8 <game_visual_apply+0x574>
    4bcc:	418e0e33          	sub	t3,t3,s8
    4bd0:	000d8713          	mv	a4,s11
    4bd4:	01cdf463          	bgeu	s11,t3,4bdc <game_visual_apply+0x388>
    4bd8:	000e0713          	mv	a4,t3
    4bdc:	004a2603          	lw	a2,4(s4)
    4be0:	00e67463          	bgeu	a2,a4,4be8 <game_visual_apply+0x394>
    4be4:	00ea2223          	sw	a4,4(s4)
    4be8:	00041703          	lh	a4,0(s0)
    4bec:	1fe70263          	beq	a4,t5,4dd0 <game_visual_apply+0x57c>
    4bf0:	000a2603          	lw	a2,0(s4)
    4bf4:	010f1713          	slli	a4,t5,0x10
    4bf8:	01069693          	slli	a3,a3,0x10
    4bfc:	01075713          	srli	a4,a4,0x10
    4c00:	00d76733          	or	a4,a4,a3
    4c04:	00e42023          	sw	a4,0(s0)
    4c08:	00160713          	addi	a4,a2,1 # 8001 <game+0x351>
    4c0c:	00ea2023          	sw	a4,0(s4)
    4c10:	01040413          	addi	s0,s0,16
    4c14:	d2849ce3          	bne	s1,s0,494c <game_visual_apply+0xf8>
    4c18:	00000513          	li	a0,0
    4c1c:	06c12083          	lw	ra,108(sp)
    4c20:	06812403          	lw	s0,104(sp)
    4c24:	06412483          	lw	s1,100(sp)
    4c28:	06012903          	lw	s2,96(sp)
    4c2c:	05c12983          	lw	s3,92(sp)
    4c30:	05812a03          	lw	s4,88(sp)
    4c34:	05412a83          	lw	s5,84(sp)
    4c38:	05012b03          	lw	s6,80(sp)
    4c3c:	04c12b83          	lw	s7,76(sp)
    4c40:	04812c03          	lw	s8,72(sp)
    4c44:	04412c83          	lw	s9,68(sp)
    4c48:	04012d03          	lw	s10,64(sp)
    4c4c:	03c12d83          	lw	s11,60(sp)
    4c50:	07010113          	addi	sp,sp,112
    4c54:	00008067          	ret
    4c58:	fff00513          	li	a0,-1
    4c5c:	fc1ff06f          	j	4c1c <game_visual_apply+0x3c8>
    4c60:	ffe00513          	li	a0,-2
    4c64:	fb9ff06f          	j	4c1c <game_visual_apply+0x3c8>
    4c68:	030f8633          	mul	a2,t6,a6
    4c6c:	000105b7          	lui	a1,0x10
    4c70:	fff58593          	addi	a1,a1,-1 # ffff <__global_pointer$+0x7f37>
    4c74:	030f3fb3          	mulhu	t6,t5,a6
    4c78:	030b86b3          	mul	a3,s7,a6
    4c7c:	01f60633          	add	a2,a2,t6
    4c80:	41f65c13          	srai	s8,a2,0x1f
    4c84:	00bc7c33          	and	s8,s8,a1
    4c88:	03073fb3          	mulhu	t6,a4,a6
    4c8c:	030f0f33          	mul	t5,t5,a6
    4c90:	01f686b3          	add	a3,a3,t6
    4c94:	41f6df93          	srai	t6,a3,0x1f
    4c98:	00bfffb3          	and	t6,t6,a1
    4c9c:	03070733          	mul	a4,a4,a6
    4ca0:	01ec05b3          	add	a1,s8,t5
    4ca4:	0185bf33          	sltu	t5,a1,s8
    4ca8:	00cf0f33          	add	t5,t5,a2
    4cac:	010f1613          	slli	a2,t5,0x10
    4cb0:	0105d593          	srli	a1,a1,0x10
    4cb4:	00b665b3          	or	a1,a2,a1
    4cb8:	00a58533          	add	a0,a1,a0
    4cbc:	410f5f13          	srai	t5,t5,0x10
    4cc0:	00b535b3          	sltu	a1,a0,a1
    4cc4:	00ef8633          	add	a2,t6,a4
    4cc8:	01f63733          	sltu	a4,a2,t6
    4ccc:	00d706b3          	add	a3,a4,a3
    4cd0:	01069713          	slli	a4,a3,0x10
    4cd4:	01065613          	srli	a2,a2,0x10
    4cd8:	00c76633          	or	a2,a4,a2
    4cdc:	01660733          	add	a4,a2,s6
    4ce0:	4106db93          	srai	s7,a3,0x10
    4ce4:	005f0f33          	add	t5,t5,t0
    4ce8:	00c73633          	sltu	a2,a4,a2
    4cec:	007b8bb3          	add	s7,s7,t2
    4cf0:	01e586b3          	add	a3,a1,t5
    4cf4:	00050b13          	mv	s6,a0
    4cf8:	00d12623          	sw	a3,12(sp)
    4cfc:	00070c13          	mv	s8,a4
    4d00:	01760bb3          	add	s7,a2,s7
    4d04:	da9ff06f          	j	4aac <game_visual_apply+0x258>
    4d08:	f0a5f4e3          	bgeu	a1,a0,4c10 <game_visual_apply+0x3bc>
    4d0c:	41860533          	sub	a0,a2,s8
    4d10:	00a632b3          	sltu	t0,a2,a0
    4d14:	417685b3          	sub	a1,a3,s7
    4d18:	405585b3          	sub	a1,a1,t0
    4d1c:	00153293          	seqz	t0,a0
    4d20:	405585b3          	sub	a1,a1,t0
    4d24:	fff50513          	addi	a0,a0,-1 # ffff <__global_pointer$+0x7f37>
    4d28:	01112e23          	sw	a7,28(sp)
    4d2c:	01012c23          	sw	a6,24(sp)
    4d30:	00f12a23          	sw	a5,20(sp)
    4d34:	7d4010ef          	jal	ra,6508 <__divdi3>
    4d38:	01012783          	lw	a5,16(sp)
    4d3c:	40a006b3          	neg	a3,a0
    4d40:	ffff8637          	lui	a2,0xffff8
    4d44:	40f686b3          	sub	a3,a3,a5
    4d48:	01812803          	lw	a6,24(sp)
    4d4c:	01412783          	lw	a5,20(sp)
    4d50:	01c12883          	lw	a7,28(sp)
    4d54:	02012e03          	lw	t3,32(sp)
    4d58:	02412f03          	lw	t5,36(sp)
    4d5c:	02812303          	lw	t1,40(sp)
    4d60:	02c12e83          	lw	t4,44(sp)
    4d64:	eac6c6e3          	blt	a3,a2,4c10 <game_visual_apply+0x3bc>
    4d68:	e3dff06f          	j	4ba4 <game_visual_apply+0x350>
    4d6c:	00c12783          	lw	a5,12(sp)
    4d70:	41660533          	sub	a0,a2,s6
    4d74:	00a63f33          	sltu	t5,a2,a0
    4d78:	40f685b3          	sub	a1,a3,a5
    4d7c:	41e585b3          	sub	a1,a1,t5
    4d80:	00153f13          	seqz	t5,a0
    4d84:	41e585b3          	sub	a1,a1,t5
    4d88:	fff50513          	addi	a0,a0,-1
    4d8c:	00c12a23          	sw	a2,20(sp)
    4d90:	00d12823          	sw	a3,16(sp)
    4d94:	774010ef          	jal	ra,6508 <__divdi3>
    4d98:	02c12e83          	lw	t4,44(sp)
    4d9c:	02812303          	lw	t1,40(sp)
    4da0:	02412883          	lw	a7,36(sp)
    4da4:	02012803          	lw	a6,32(sp)
    4da8:	01c12783          	lw	a5,28(sp)
    4dac:	01812e03          	lw	t3,24(sp)
    4db0:	01412603          	lw	a2,20(sp)
    4db4:	01012683          	lw	a3,16(sp)
    4db8:	40a00f33          	neg	t5,a0
    4dbc:	d71ff06f          	j	4b2c <game_visual_apply+0x2d8>
    4dc0:	416d8db3          	sub	s11,s11,s6
    4dc4:	dfdff06f          	j	4bc0 <game_visual_apply+0x36c>
    4dc8:	41cc0e33          	sub	t3,s8,t3
    4dcc:	e05ff06f          	j	4bd0 <game_visual_apply+0x37c>
    4dd0:	00241703          	lh	a4,2(s0)
    4dd4:	e0d71ee3          	bne	a4,a3,4bf0 <game_visual_apply+0x39c>
    4dd8:	e39ff06f          	j	4c10 <game_visual_apply+0x3bc>

00004ddc <_putchar_s>:
    4ddc:	00054683          	lbu	a3,0(a0)
    4de0:	02068463          	beqz	a3,4e08 <_putchar_s+0x2c>
    4de4:	f8010737          	lui	a4,0xf8010
    4de8:	00150513          	addi	a0,a0,1
    4dec:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff5304>
    4df0:	0107d793          	srli	a5,a5,0x10
    4df4:	0ff7f793          	zext.b	a5,a5
    4df8:	fe078ae3          	beqz	a5,4dec <_putchar_s+0x10>
    4dfc:	00d72023          	sw	a3,0(a4)
    4e00:	00054683          	lbu	a3,0(a0)
    4e04:	fe0692e3          	bnez	a3,4de8 <_putchar_s+0xc>
    4e08:	00008067          	ret

00004e0c <now>:
    4e0c:	f8b0c7b7          	lui	a5,0xf8b0c
    4e10:	ff87a503          	lw	a0,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af12f8>
    4e14:	00008067          	ret

00004e18 <work_size>:
    4e18:	0a060663          	beqz	a2,4ec4 <work_size+0xac>
    4e1c:	00461613          	slli	a2,a2,0x4
    4e20:	00c58833          	add	a6,a1,a2
    4e24:	000e18b7          	lui	a7,0xe1
    4e28:	00000e13          	li	t3,0
    4e2c:	50000313          	li	t1,1280
    4e30:	2d000e93          	li	t4,720
    4e34:	0045d703          	lhu	a4,4(a1)
    4e38:	00059603          	lh	a2,0(a1)
    4e3c:	00571713          	slli	a4,a4,0x5
    4e40:	00e50733          	add	a4,a0,a4
    4e44:	00875783          	lhu	a5,8(a4)
    4e48:	fff64693          	not	a3,a2
    4e4c:	41f6d693          	srai	a3,a3,0x1f
    4e50:	00c787b3          	add	a5,a5,a2
    4e54:	00c6f6b3          	and	a3,a3,a2
    4e58:	00f35463          	bge	t1,a5,4e60 <work_size+0x48>
    4e5c:	50000793          	li	a5,1280
    4e60:	04f6d663          	bge	a3,a5,4eac <work_size+0x94>
    4e64:	00259603          	lh	a2,2(a1)
    4e68:	40d787b3          	sub	a5,a5,a3
    4e6c:	00a75683          	lhu	a3,10(a4)
    4e70:	fff64713          	not	a4,a2
    4e74:	41f75713          	srai	a4,a4,0x1f
    4e78:	00c686b3          	add	a3,a3,a2
    4e7c:	00c77733          	and	a4,a4,a2
    4e80:	00ded463          	bge	t4,a3,4e88 <work_size+0x70>
    4e84:	2d000693          	li	a3,720
    4e88:	40e68633          	sub	a2,a3,a4
    4e8c:	02d75063          	bge	a4,a3,4eac <work_size+0x94>
    4e90:	02f60733          	mul	a4,a2,a5
    4e94:	02f61633          	mulh	a2,a2,a5
    4e98:	00e887b3          	add	a5,a7,a4
    4e9c:	0117b733          	sltu	a4,a5,a7
    4ea0:	00078893          	mv	a7,a5
    4ea4:	00ce0633          	add	a2,t3,a2
    4ea8:	00c70e33          	add	t3,a4,a2
    4eac:	01058593          	addi	a1,a1,16
    4eb0:	f8b812e3          	bne	a6,a1,4e34 <work_size+0x1c>
    4eb4:	000e0463          	beqz	t3,4ebc <work_size+0xa4>
    4eb8:	fff00893          	li	a7,-1
    4ebc:	00088513          	mv	a0,a7
    4ec0:	00008067          	ret
    4ec4:	000e1537          	lui	a0,0xe1
    4ec8:	00008067          	ret

00004ecc <bsp_printf>:
    4ecc:	f9010113          	addi	sp,sp,-112
    4ed0:	05212023          	sw	s2,64(sp)
    4ed4:	04112623          	sw	ra,76(sp)
    4ed8:	04812423          	sw	s0,72(sp)
    4edc:	04912223          	sw	s1,68(sp)
    4ee0:	03312e23          	sw	s3,60(sp)
    4ee4:	03412c23          	sw	s4,56(sp)
    4ee8:	03512a23          	sw	s5,52(sp)
    4eec:	00050913          	mv	s2,a0
    4ef0:	00054503          	lbu	a0,0(a0) # e1000 <__freertos_irq_stack_top+0xc6300>
    4ef4:	06f12223          	sw	a5,100(sp)
    4ef8:	05410793          	addi	a5,sp,84
    4efc:	04b12a23          	sw	a1,84(sp)
    4f00:	04c12c23          	sw	a2,88(sp)
    4f04:	04d12e23          	sw	a3,92(sp)
    4f08:	06e12023          	sw	a4,96(sp)
    4f0c:	07012423          	sw	a6,104(sp)
    4f10:	07112623          	sw	a7,108(sp)
    4f14:	00f12623          	sw	a5,12(sp)
    4f18:	04050263          	beqz	a0,4f5c <bsp_printf+0x90>
    4f1c:	00007a37          	lui	s4,0x7
    4f20:	00000493          	li	s1,0
    4f24:	02500993          	li	s3,37
    4f28:	02000a93          	li	s5,32
    4f2c:	6a0a0a13          	addi	s4,s4,1696 # 76a0 <digits+0x88>
    4f30:	f8010437          	lui	s0,0xf8010
    4f34:	05350663          	beq	a0,s3,4f80 <bsp_printf+0xb4>
    4f38:	00442783          	lw	a5,4(s0) # f8010004 <__freertos_irq_stack_top+0xf7ff5304>
    4f3c:	0107d793          	srli	a5,a5,0x10
    4f40:	0ff7f793          	zext.b	a5,a5
    4f44:	fe078ae3          	beqz	a5,4f38 <bsp_printf+0x6c>
    4f48:	00a42023          	sw	a0,0(s0)
    4f4c:	00148493          	addi	s1,s1,1
    4f50:	009907b3          	add	a5,s2,s1
    4f54:	0007c503          	lbu	a0,0(a5)
    4f58:	fc051ee3          	bnez	a0,4f34 <bsp_printf+0x68>
    4f5c:	04c12083          	lw	ra,76(sp)
    4f60:	04812403          	lw	s0,72(sp)
    4f64:	04412483          	lw	s1,68(sp)
    4f68:	04012903          	lw	s2,64(sp)
    4f6c:	03c12983          	lw	s3,60(sp)
    4f70:	03812a03          	lw	s4,56(sp)
    4f74:	03412a83          	lw	s5,52(sp)
    4f78:	07010113          	addi	sp,sp,112
    4f7c:	00008067          	ret
    4f80:	00148493          	addi	s1,s1,1
    4f84:	009907b3          	add	a5,s2,s1
    4f88:	0007c783          	lbu	a5,0(a5)
    4f8c:	fc0780e3          	beqz	a5,4f4c <bsp_printf+0x80>
    4f90:	fa878793          	addi	a5,a5,-88
    4f94:	0ff7f793          	zext.b	a5,a5
    4f98:	fefae4e3          	bltu	s5,a5,4f80 <bsp_printf+0xb4>
    4f9c:	00279793          	slli	a5,a5,0x2
    4fa0:	014787b3          	add	a5,a5,s4
    4fa4:	0007a783          	lw	a5,0(a5)
    4fa8:	00078067          	jr	a5
    4fac:	00c12783          	lw	a5,12(sp)
    4fb0:	000075b7          	lui	a1,0x7
    4fb4:	01c00693          	li	a3,28
    4fb8:	0007a803          	lw	a6,0(a5)
    4fbc:	00478793          	addi	a5,a5,4
    4fc0:	00f12623          	sw	a5,12(sp)
    4fc4:	67858593          	addi	a1,a1,1656 # 7678 <digits+0x60>
    4fc8:	f8010737          	lui	a4,0xf8010
    4fcc:	ffc00513          	li	a0,-4
    4fd0:	00d857b3          	srl	a5,a6,a3
    4fd4:	00f7f793          	andi	a5,a5,15
    4fd8:	00f587b3          	add	a5,a1,a5
    4fdc:	0007c603          	lbu	a2,0(a5)
    4fe0:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff5304>
    4fe4:	0107d793          	srli	a5,a5,0x10
    4fe8:	0ff7f793          	zext.b	a5,a5
    4fec:	fe078ae3          	beqz	a5,4fe0 <bsp_printf+0x114>
    4ff0:	00c72023          	sw	a2,0(a4)
    4ff4:	ffc68693          	addi	a3,a3,-4 # 7ffffffc <__freertos_irq_stack_top+0x7ffe52fc>
    4ff8:	fca69ce3          	bne	a3,a0,4fd0 <bsp_printf+0x104>
    4ffc:	f51ff06f          	j	4f4c <bsp_printf+0x80>
    5000:	00c12783          	lw	a5,12(sp)
    5004:	0007a503          	lw	a0,0(a5)
    5008:	00478793          	addi	a5,a5,4
    500c:	00f12623          	sw	a5,12(sp)
    5010:	dcdff0ef          	jal	ra,4ddc <_putchar_s>
    5014:	f39ff06f          	j	4f4c <bsp_printf+0x80>
    5018:	00007537          	lui	a0,0x7
    501c:	62c50513          	addi	a0,a0,1580 # 762c <digits+0x14>
    5020:	dbdff0ef          	jal	ra,4ddc <_putchar_s>
    5024:	f29ff06f          	j	4f4c <bsp_printf+0x80>
    5028:	00c12703          	lw	a4,12(sp)
    502c:	00072783          	lw	a5,0(a4)
    5030:	00470713          	addi	a4,a4,4
    5034:	00e12623          	sw	a4,12(sp)
    5038:	0c07ce63          	bltz	a5,5114 <bsp_printf+0x248>
    503c:	01010593          	addi	a1,sp,16
    5040:	00058713          	mv	a4,a1
    5044:	00a00613          	li	a2,10
    5048:	00079463          	bnez	a5,5050 <bsp_printf+0x184>
    504c:	0ab71063          	bne	a4,a1,50ec <bsp_printf+0x220>
    5050:	02c7e6b3          	rem	a3,a5,a2
    5054:	00170713          	addi	a4,a4,1
    5058:	03068693          	addi	a3,a3,48
    505c:	02c7c7b3          	div	a5,a5,a2
    5060:	fed70fa3          	sb	a3,-1(a4)
    5064:	fe5ff06f          	j	5048 <bsp_printf+0x17c>
    5068:	00c12783          	lw	a5,12(sp)
    506c:	f8010737          	lui	a4,0xf8010
    5070:	0007a683          	lw	a3,0(a5)
    5074:	00478793          	addi	a5,a5,4
    5078:	00f12623          	sw	a5,12(sp)
    507c:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff5304>
    5080:	0107d793          	srli	a5,a5,0x10
    5084:	0ff7f793          	zext.b	a5,a5
    5088:	fe078ae3          	beqz	a5,507c <bsp_printf+0x1b0>
    508c:	0ff6f793          	zext.b	a5,a3
    5090:	00f72023          	sw	a5,0(a4)
    5094:	eb9ff06f          	j	4f4c <bsp_printf+0x80>
    5098:	00c12783          	lw	a5,12(sp)
    509c:	000075b7          	lui	a1,0x7
    50a0:	01c00693          	li	a3,28
    50a4:	0007a803          	lw	a6,0(a5)
    50a8:	00478793          	addi	a5,a5,4
    50ac:	00f12623          	sw	a5,12(sp)
    50b0:	68c58593          	addi	a1,a1,1676 # 768c <digits+0x74>
    50b4:	f8010737          	lui	a4,0xf8010
    50b8:	ffc00513          	li	a0,-4
    50bc:	00d857b3          	srl	a5,a6,a3
    50c0:	00f7f793          	andi	a5,a5,15
    50c4:	00f587b3          	add	a5,a1,a5
    50c8:	0007c603          	lbu	a2,0(a5)
    50cc:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff5304>
    50d0:	0107d793          	srli	a5,a5,0x10
    50d4:	0ff7f793          	zext.b	a5,a5
    50d8:	fe078ae3          	beqz	a5,50cc <bsp_printf+0x200>
    50dc:	00c72023          	sw	a2,0(a4)
    50e0:	ffc68693          	addi	a3,a3,-4
    50e4:	fca69ce3          	bne	a3,a0,50bc <bsp_printf+0x1f0>
    50e8:	e65ff06f          	j	4f4c <bsp_printf+0x80>
    50ec:	f80106b7          	lui	a3,0xf8010
    50f0:	fff74603          	lbu	a2,-1(a4)
    50f4:	fff70713          	addi	a4,a4,-1
    50f8:	0046a783          	lw	a5,4(a3) # f8010004 <__freertos_irq_stack_top+0xf7ff5304>
    50fc:	0107d793          	srli	a5,a5,0x10
    5100:	0ff7f793          	zext.b	a5,a5
    5104:	fe078ae3          	beqz	a5,50f8 <bsp_printf+0x22c>
    5108:	00c6a023          	sw	a2,0(a3)
    510c:	feb712e3          	bne	a4,a1,50f0 <bsp_printf+0x224>
    5110:	e3dff06f          	j	4f4c <bsp_printf+0x80>
    5114:	f80106b7          	lui	a3,0xf8010
    5118:	0046a703          	lw	a4,4(a3) # f8010004 <__freertos_irq_stack_top+0xf7ff5304>
    511c:	01075713          	srli	a4,a4,0x10
    5120:	0ff77713          	zext.b	a4,a4
    5124:	fe070ae3          	beqz	a4,5118 <bsp_printf+0x24c>
    5128:	02d00713          	li	a4,45
    512c:	00e6a023          	sw	a4,0(a3)
    5130:	40f007b3          	neg	a5,a5
    5134:	f09ff06f          	j	503c <bsp_printf+0x170>

00005138 <stop>:
    5138:	00050593          	mv	a1,a0
    513c:	00007537          	lui	a0,0x7
    5140:	ff010113          	addi	sp,sp,-16
    5144:	72450513          	addi	a0,a0,1828 # 7724 <digits+0x10c>
    5148:	00112623          	sw	ra,12(sp)
    514c:	d81ff0ef          	jal	ra,4ecc <bsp_printf>
    5150:	00000013          	nop
    5154:	00000013          	nop
    5158:	ff9ff06f          	j	5150 <stop+0x18>

0000515c <service_frame>:
    515c:	01452783          	lw	a5,20(a0)
    5160:	fc010113          	addi	sp,sp,-64
    5164:	02812c23          	sw	s0,56(sp)
    5168:	02112e23          	sw	ra,60(sp)
    516c:	02912a23          	sw	s1,52(sp)
    5170:	03212823          	sw	s2,48(sp)
    5174:	03312623          	sw	s3,44(sp)
    5178:	03412423          	sw	s4,40(sp)
    517c:	03512223          	sw	s5,36(sp)
    5180:	00050413          	mv	s0,a0
    5184:	0a078a63          	beqz	a5,5238 <service_frame+0xdc>
    5188:	01852703          	lw	a4,24(a0)
    518c:	01052783          	lw	a5,16(a0)
    5190:	16071a63          	bnez	a4,5304 <service_frame+0x1a8>
    5194:	02452703          	lw	a4,36(a0)
    5198:	00012423          	sw	zero,8(sp)
    519c:	32070a63          	beqz	a4,54d0 <service_frame+0x374>
    51a0:	00008937          	lui	s2,0x8
    51a4:	00078a93          	mv	s5,a5
    51a8:	bd818493          	addi	s1,gp,-1064 # 7ca0 <slots>
    51ac:	a6090913          	addi	s2,s2,-1440 # 7a60 <records>
    51b0:	00479a13          	slli	s4,a5,0x4
    51b4:	415a0733          	sub	a4,s4,s5
    51b8:	00471713          	slli	a4,a4,0x4
    51bc:	00e90733          	add	a4,s2,a4
    51c0:	00072683          	lw	a3,0(a4)
    51c4:	00379793          	slli	a5,a5,0x3
    51c8:	00872703          	lw	a4,8(a4)
    51cc:	00f484b3          	add	s1,s1,a5
    51d0:	0004a603          	lw	a2,0(s1)
    51d4:	00269793          	slli	a5,a3,0x2
    51d8:	00042583          	lw	a1,0(s0)
    51dc:	00442503          	lw	a0,4(s0)
    51e0:	01e71693          	slli	a3,a4,0x1e
    51e4:	0027d793          	srli	a5,a5,0x2
    51e8:	00f6e6b3          	or	a3,a3,a5
    51ec:	ba8fc0ef          	jal	ra,1594 <display_publish>
    51f0:	00150713          	addi	a4,a0,1
    51f4:	00100793          	li	a5,1
    51f8:	42e7e663          	bltu	a5,a4,5624 <service_frame+0x4c8>
    51fc:	00051463          	bnez	a0,5204 <service_frame+0xa8>
    5200:	00f42c23          	sw	a5,24(s0)
    5204:	03442783          	lw	a5,52(s0)
    5208:	00078663          	beqz	a5,5214 <service_frame+0xb8>
    520c:	01442783          	lw	a5,20(s0)
    5210:	02078863          	beqz	a5,5240 <service_frame+0xe4>
    5214:	03c12083          	lw	ra,60(sp)
    5218:	03812403          	lw	s0,56(sp)
    521c:	03412483          	lw	s1,52(sp)
    5220:	03012903          	lw	s2,48(sp)
    5224:	02c12983          	lw	s3,44(sp)
    5228:	02812a03          	lw	s4,40(sp)
    522c:	02412a83          	lw	s5,36(sp)
    5230:	04010113          	addi	sp,sp,64
    5234:	00008067          	ret
    5238:	03452783          	lw	a5,52(a0)
    523c:	fc078ce3          	beqz	a5,5214 <service_frame+0xb8>
    5240:	03042783          	lw	a5,48(s0)
    5244:	00042583          	lw	a1,0(s0)
    5248:	00442503          	lw	a0,4(s0)
    524c:	00179493          	slli	s1,a5,0x1
    5250:	00f484b3          	add	s1,s1,a5
    5254:	b7818793          	addi	a5,gp,-1160 # 7c40 <scenes>
    5258:	00449493          	slli	s1,s1,0x4
    525c:	00f484b3          	add	s1,s1,a5
    5260:	00048613          	mv	a2,s1
    5264:	aa0fc0ef          	jal	ra,1504 <display_acquire_back>
    5268:	00150793          	addi	a5,a0,1
    526c:	00100913          	li	s2,1
    5270:	3af96e63          	bltu	s2,a5,562c <service_frame+0x4d0>
    5274:	fa0510e3          	bnez	a0,5214 <service_frame+0xb8>
    5278:	00842503          	lw	a0,8(s0)
    527c:	8e818593          	addi	a1,gp,-1816 # 79b0 <before>
    5280:	f8b0c9b7          	lui	s3,0xf8b0c
    5284:	ff89aa03          	lw	s4,-8(s3) # f8b0bff8 <__freertos_irq_stack_top+0xf8af12f8>
    5288:	d0dfc0ef          	jal	ra,1f94 <platform_snapshot>
    528c:	03042783          	lw	a5,48(s0)
    5290:	00042503          	lw	a0,0(s0)
    5294:	00379793          	slli	a5,a5,0x3
    5298:	bd818613          	addi	a2,gp,-1064 # 7ca0 <slots>
    529c:	00810693          	addi	a3,sp,8
    52a0:	00f60633          	add	a2,a2,a5
    52a4:	00048593          	mv	a1,s1
    52a8:	e44fc0ef          	jal	ra,18ec <engine_frame_submit>
    52ac:	36051463          	bnez	a0,5614 <service_frame+0x4b8>
    52b0:	03042603          	lw	a2,48(s0)
    52b4:	ff89a583          	lw	a1,-8(s3)
    52b8:	02c42683          	lw	a3,44(s0)
    52bc:	00461713          	slli	a4,a2,0x4
    52c0:	40c70733          	sub	a4,a4,a2
    52c4:	000087b7          	lui	a5,0x8
    52c8:	00471713          	slli	a4,a4,0x4
    52cc:	a6078793          	addi	a5,a5,-1440 # 7a60 <records>
    52d0:	00e787b3          	add	a5,a5,a4
    52d4:	41458733          	sub	a4,a1,s4
    52d8:	02e7a423          	sw	a4,40(a5)
    52dc:	00168713          	addi	a4,a3,1
    52e0:	02e42623          	sw	a4,44(s0)
    52e4:	00e7a023          	sw	a4,0(a5)
    52e8:	00c42823          	sw	a2,16(s0)
    52ec:	01242a23          	sw	s2,20(s0)
    52f0:	02042a23          	sw	zero,52(s0)
    52f4:	02042223          	sw	zero,36(s0)
    52f8:	ff89a783          	lw	a5,-8(s3)
    52fc:	00f42e23          	sw	a5,28(s0)
    5300:	f15ff06f          	j	5214 <service_frame+0xb8>
    5304:	00379793          	slli	a5,a5,0x3
    5308:	bd818713          	addi	a4,gp,-1064 # 7ca0 <slots>
    530c:	00f707b3          	add	a5,a4,a5
    5310:	0007a583          	lw	a1,0(a5)
    5314:	00452503          	lw	a0,4(a0)
    5318:	00810613          	addi	a2,sp,8
    531c:	b48fc0ef          	jal	ra,1664 <display_poll>
    5320:	2e054e63          	bltz	a0,561c <service_frame+0x4c0>
    5324:	ee0500e3          	beqz	a0,5204 <service_frame+0xa8>
    5328:	01042a03          	lw	s4,16(s0)
    532c:	f8b0c7b7          	lui	a5,0xf8b0c
    5330:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af12f8>
    5334:	02042703          	lw	a4,32(s0)
    5338:	004a1993          	slli	s3,s4,0x4
    533c:	41498633          	sub	a2,s3,s4
    5340:	00008937          	lui	s2,0x8
    5344:	00461613          	slli	a2,a2,0x4
    5348:	a6090913          	addi	s2,s2,-1440 # 7a60 <records>
    534c:	00c904b3          	add	s1,s2,a2
    5350:	40e787b3          	sub	a5,a5,a4
    5354:	00442503          	lw	a0,4(s0)
    5358:	01012703          	lw	a4,16(sp)
    535c:	02f4a823          	sw	a5,48(s1)
    5360:	01412783          	lw	a5,20(sp)
    5364:	0ce4ac23          	sw	a4,216(s1)
    5368:	01812703          	lw	a4,24(sp)
    536c:	0cf4ae23          	sw	a5,220(s1)
    5370:	01c12783          	lw	a5,28(sp)
    5374:	0ee4a023          	sw	a4,224(s1)
    5378:	00c42603          	lw	a2,12(s0)
    537c:	0ef4a223          	sw	a5,228(s1)
    5380:	05852783          	lw	a5,88(a0)
    5384:	00c12683          	lw	a3,12(sp)
    5388:	00048593          	mv	a1,s1
    538c:	04f4a623          	sw	a5,76(s1)
    5390:	05c52783          	lw	a5,92(a0)
    5394:	04f4a823          	sw	a5,80(s1)
    5398:	06052783          	lw	a5,96(a0)
    539c:	00008537          	lui	a0,0x8
    53a0:	8f050513          	addi	a0,a0,-1808 # 78f0 <hud>
    53a4:	04f4aa23          	sw	a5,84(s1)
    53a8:	a84fe0ef          	jal	ra,362c <game_hud_observe>
    53ac:	0184a683          	lw	a3,24(s1)
    53b0:	0244a703          	lw	a4,36(s1)
    53b4:	0284a783          	lw	a5,40(s1)
    53b8:	02c4a583          	lw	a1,44(s1)
    53bc:	00e68733          	add	a4,a3,a4
    53c0:	00f707b3          	add	a5,a4,a5
    53c4:	00e7b633          	sltu	a2,a5,a4
    53c8:	00d736b3          	sltu	a3,a4,a3
    53cc:	00b78833          	add	a6,a5,a1
    53d0:	00d606b3          	add	a3,a2,a3
    53d4:	00f837b3          	sltu	a5,a6,a5
    53d8:	00d787b3          	add	a5,a5,a3
    53dc:	0384a603          	lw	a2,56(s1)
    53e0:	00100513          	li	a0,1
    53e4:	12078863          	beqz	a5,5514 <service_frame+0x3b8>
    53e8:	414987b3          	sub	a5,s3,s4
    53ec:	00479793          	slli	a5,a5,0x4
    53f0:	00f907b3          	add	a5,s2,a5
    53f4:	0607a683          	lw	a3,96(a5)
    53f8:	06c7a303          	lw	t1,108(a5)
    53fc:	0687a883          	lw	a7,104(a5)
    5400:	0707a803          	lw	a6,112(a5)
    5404:	006686b3          	add	a3,a3,t1
    5408:	00e63733          	sltu	a4,a2,a4
    540c:	011686b3          	add	a3,a3,a7
    5410:	02a4ae23          	sw	a0,60(s1)
    5414:	04e7a023          	sw	a4,64(a5)
    5418:	010686b3          	add	a3,a3,a6
    541c:	0015d513          	srli	a0,a1,0x1
    5420:	00d57663          	bgeu	a0,a3,542c <service_frame+0x2d0>
    5424:	00276713          	ori	a4,a4,2
    5428:	04e7a023          	sw	a4,64(a5)
    542c:	00b67e63          	bgeu	a2,a1,5448 <service_frame+0x2ec>
    5430:	414987b3          	sub	a5,s3,s4
    5434:	00479793          	slli	a5,a5,0x4
    5438:	00f907b3          	add	a5,s2,a5
    543c:	0407a703          	lw	a4,64(a5)
    5440:	00476713          	ori	a4,a4,4
    5444:	04e7a023          	sw	a4,64(a5)
    5448:	414987b3          	sub	a5,s3,s4
    544c:	00479793          	slli	a5,a5,0x4
    5450:	00f907b3          	add	a5,s2,a5
    5454:	0307a703          	lw	a4,48(a5)
    5458:	0ae66663          	bltu	a2,a4,5504 <service_frame+0x3a8>
    545c:	414987b3          	sub	a5,s3,s4
    5460:	00479793          	slli	a5,a5,0x4
    5464:	00f907b3          	add	a5,s2,a5
    5468:	0007a703          	lw	a4,0(a5)
    546c:	00a00537          	lui	a0,0xa00
    5470:	00048793          	mv	a5,s1
    5474:	fff70713          	addi	a4,a4,-1
    5478:	7ff77713          	andi	a4,a4,2047
    547c:	00471593          	slli	a1,a4,0x4
    5480:	40e585b3          	sub	a1,a1,a4
    5484:	00459593          	slli	a1,a1,0x4
    5488:	409585b3          	sub	a1,a1,s1
    548c:	04050713          	addi	a4,a0,64 # a00040 <__freertos_irq_stack_top+0x9e5340>
    5490:	0f048613          	addi	a2,s1,240
    5494:	00e585b3          	add	a1,a1,a4
    5498:	0007a683          	lw	a3,0(a5)
    549c:	00f58733          	add	a4,a1,a5
    54a0:	00478793          	addi	a5,a5,4
    54a4:	00d72023          	sw	a3,0(a4)
    54a8:	fef618e3          	bne	a2,a5,5498 <service_frame+0x33c>
    54ac:	0330000f          	fence	rw,rw
    54b0:	414989b3          	sub	s3,s3,s4
    54b4:	00499993          	slli	s3,s3,0x4
    54b8:	01390933          	add	s2,s2,s3
    54bc:	00092783          	lw	a5,0(s2)
    54c0:	00f52623          	sw	a5,12(a0)
    54c4:	00042a23          	sw	zero,20(s0)
    54c8:	00042c23          	sw	zero,24(s0)
    54cc:	d39ff06f          	j	5204 <service_frame+0xa8>
    54d0:	bd818493          	addi	s1,gp,-1064 # 7ca0 <slots>
    54d4:	00379793          	slli	a5,a5,0x3
    54d8:	00f487b3          	add	a5,s1,a5
    54dc:	0007a583          	lw	a1,0(a5)
    54e0:	00052503          	lw	a0,0(a0)
    54e4:	00810613          	addi	a2,sp,8
    54e8:	ec1fb0ef          	jal	ra,13a8 <engine_poll>
    54ec:	00054863          	bltz	a0,54fc <service_frame+0x3a0>
    54f0:	d0050ae3          	beqz	a0,5204 <service_frame+0xa8>
    54f4:	00812783          	lw	a5,8(sp)
    54f8:	02078263          	beqz	a5,551c <service_frame+0x3c0>
    54fc:	00900513          	li	a0,9
    5500:	c39ff0ef          	jal	ra,5138 <stop>
    5504:	0407a703          	lw	a4,64(a5)
    5508:	00876713          	ori	a4,a4,8
    550c:	04e7a023          	sw	a4,64(a5)
    5510:	f4dff06f          	j	545c <service_frame+0x300>
    5514:	01063533          	sltu	a0,a2,a6
    5518:	ed1ff06f          	j	53e8 <service_frame+0x28c>
    551c:	02442783          	lw	a5,36(s0)
    5520:	01042a83          	lw	s5,16(s0)
    5524:	00078c63          	beqz	a5,553c <service_frame+0x3e0>
    5528:	00008937          	lui	s2,0x8
    552c:	000a8793          	mv	a5,s5
    5530:	a6090913          	addi	s2,s2,-1440 # 7a60 <records>
    5534:	004a9a13          	slli	s4,s5,0x4
    5538:	c7dff06f          	j	51b4 <service_frame+0x58>
    553c:	f8b0c7b7          	lui	a5,0xf8b0c
    5540:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af12f8>
    5544:	00842503          	lw	a0,8(s0)
    5548:	000089b7          	lui	s3,0x8
    554c:	02f42023          	sw	a5,32(s0)
    5550:	92098593          	addi	a1,s3,-1760 # 7920 <after>
    5554:	a41fc0ef          	jal	ra,1f94 <platform_snapshot>
    5558:	01c42783          	lw	a5,28(s0)
    555c:	02042603          	lw	a2,32(s0)
    5560:	004a9a13          	slli	s4,s5,0x4
    5564:	00008937          	lui	s2,0x8
    5568:	415a06b3          	sub	a3,s4,s5
    556c:	a6090913          	addi	s2,s2,-1440 # 7a60 <records>
    5570:	00469693          	slli	a3,a3,0x4
    5574:	40f60633          	sub	a2,a2,a5
    5578:	00d907b3          	add	a5,s2,a3
    557c:	92098813          	addi	a6,s3,-1760
    5580:	05868693          	addi	a3,a3,88
    5584:	02c7a623          	sw	a2,44(a5)
    5588:	000087b7          	lui	a5,0x8
    558c:	93078793          	addi	a5,a5,-1744 # 7930 <after+0x10>
    5590:	8f818593          	addi	a1,gp,-1800 # 79c0 <before+0x10>
    5594:	00d906b3          	add	a3,s2,a3
    5598:	09080813          	addi	a6,a6,144
    559c:	0007a703          	lw	a4,0(a5)
    55a0:	0005a503          	lw	a0,0(a1)
    55a4:	00478793          	addi	a5,a5,4
    55a8:	00458593          	addi	a1,a1,4
    55ac:	40a70733          	sub	a4,a4,a0
    55b0:	00e6a023          	sw	a4,0(a3)
    55b4:	00468693          	addi	a3,a3,4
    55b8:	fef812e3          	bne	a6,a5,559c <service_frame+0x440>
    55bc:	415a09b3          	sub	s3,s4,s5
    55c0:	00499993          	slli	s3,s3,0x4
    55c4:	013909b3          	add	s3,s2,s3
    55c8:	0349a683          	lw	a3,52(s3)
    55cc:	0149a583          	lw	a1,20(s3)
    55d0:	97818513          	addi	a0,gp,-1672 # 7a40 <budget>
    55d4:	ad5fc0ef          	jal	ra,20a8 <frame_budget_observe>
    55d8:	01042583          	lw	a1,16(s0)
    55dc:	00042503          	lw	a0,0(s0)
    55e0:	00810613          	addi	a2,sp,8
    55e4:	00359593          	slli	a1,a1,0x3
    55e8:	00b485b3          	add	a1,s1,a1
    55ec:	bccfc0ef          	jal	ra,19b8 <engine_scene_reclaim>
    55f0:	00100793          	li	a5,1
    55f4:	04f51063          	bne	a0,a5,5634 <service_frame+0x4d8>
    55f8:	00812783          	lw	a5,8(sp)
    55fc:	02079c63          	bnez	a5,5634 <service_frame+0x4d8>
    5600:	0149a703          	lw	a4,20(s3)
    5604:	01042783          	lw	a5,16(s0)
    5608:	02a42223          	sw	a0,36(s0)
    560c:	02e42423          	sw	a4,40(s0)
    5610:	ba5ff06f          	j	51b4 <service_frame+0x58>
    5614:	01000513          	li	a0,16
    5618:	b21ff0ef          	jal	ra,5138 <stop>
    561c:	00c00513          	li	a0,12
    5620:	b19ff0ef          	jal	ra,5138 <stop>
    5624:	00b00513          	li	a0,11
    5628:	b11ff0ef          	jal	ra,5138 <stop>
    562c:	00f00513          	li	a0,15
    5630:	b09ff0ef          	jal	ra,5138 <stop>
    5634:	00a00513          	li	a0,10
    5638:	b01ff0ef          	jal	ra,5138 <stop>

0000563c <game_run>:
    563c:	eb010113          	addi	sp,sp,-336
    5640:	f80107b7          	lui	a5,0xf8010
    5644:	14112623          	sw	ra,332(sp)
    5648:	14812423          	sw	s0,328(sp)
    564c:	14912223          	sw	s1,324(sp)
    5650:	15212023          	sw	s2,320(sp)
    5654:	13312e23          	sw	s3,316(sp)
    5658:	13412c23          	sw	s4,312(sp)
    565c:	13512a23          	sw	s5,308(sp)
    5660:	13612823          	sw	s6,304(sp)
    5664:	13712623          	sw	s7,300(sp)
    5668:	13812423          	sw	s8,296(sp)
    566c:	13912223          	sw	s9,292(sp)
    5670:	13a12023          	sw	s10,288(sp)
    5674:	11b12e23          	sw	s11,284(sp)
    5678:	0ab00713          	li	a4,171
    567c:	00e7a423          	sw	a4,8(a5) # f8010008 <__freertos_irq_stack_top+0xf7ff5308>
    5680:	00700713          	li	a4,7
    5684:	00e7a623          	sw	a4,12(a5)
    5688:	00200793          	li	a5,2
    568c:	00b7ee63          	bltu	a5,a1,56a8 <game_run+0x6c>
    5690:	00050413          	mv	s0,a0
    5694:	f8102537          	lui	a0,0xf8102
    5698:	00058d13          	mv	s10,a1
    569c:	8a5fc0ef          	jal	ra,1f40 <platform_init>
    56a0:	f81024b7          	lui	s1,0xf8102
    56a4:	00050663          	beqz	a0,56b0 <game_run+0x74>
    56a8:	00200513          	li	a0,2
    56ac:	a8dff0ef          	jal	ra,5138 <stop>
    56b0:	0084ac03          	lw	s8,8(s1) # f8102008 <__freertos_irq_stack_top+0xf80e7308>
    56b4:	120c0863          	beqz	s8,57e4 <game_run+0x1a8>
    56b8:	00007537          	lui	a0,0x7
    56bc:	00300893          	li	a7,3
    56c0:	00100813          	li	a6,1
    56c4:	04000793          	li	a5,64
    56c8:	00100713          	li	a4,1
    56cc:	20000693          	li	a3,512
    56d0:	000d0613          	mv	a2,s10
    56d4:	00040593          	mv	a1,s0
    56d8:	73c50513          	addi	a0,a0,1852 # 773c <digits+0x124>
    56dc:	00012223          	sw	zero,4(sp)
    56e0:	00012023          	sw	zero,0(sp)
    56e4:	fe8ff0ef          	jal	ra,4ecc <bsp_printf>
    56e8:	00008cb7          	lui	s9,0x8
    56ec:	013535b7          	lui	a1,0x1353
    56f0:	83958593          	addi	a1,a1,-1991 # 1352839 <__freertos_irq_stack_top+0x1337b39>
    56f4:	cb0c8513          	addi	a0,s9,-848 # 7cb0 <game>
    56f8:	b7dfc0ef          	jal	ra,2274 <game_init>
    56fc:	cb0c8713          	addi	a4,s9,-848
    5700:	000127b7          	lui	a5,0x12
    5704:	00f70ab3          	add	s5,a4,a5
    5708:	00007537          	lui	a0,0x7
    570c:	3e800793          	li	a5,1000
    5710:	00100613          	li	a2,1
    5714:	3e800593          	li	a1,1000
    5718:	7a450513          	addi	a0,a0,1956 # 77a4 <digits+0x18c>
    571c:	04fa9223          	sh	a5,68(s5)
    5720:	00100793          	li	a5,1
    5724:	04fa8323          	sb	a5,70(s5)
    5728:	fa4ff0ef          	jal	ra,4ecc <bsp_printf>
    572c:	00910637          	lui	a2,0x910
    5730:	009005b7          	lui	a1,0x900
    5734:	98c18513          	addi	a0,gp,-1652 # 7a54 <history>
    5738:	850ff0ef          	jal	ra,4788 <game_visual_init>
    573c:	00041463          	bnez	s0,5744 <game_run+0x108>
    5740:	0e0d1e63          	bnez	s10,583c <game_run+0x200>
    5744:	000017b7          	lui	a5,0x1
    5748:	b7818b13          	addi	s6,gp,-1160 # 7c40 <scenes>
    574c:	00000d93          	li	s11,0
    5750:	00810bb7          	lui	s7,0x810
    5754:	00010937          	lui	s2,0x10
    5758:	02000a13          	li	s4,32
    575c:	000099b7          	lui	s3,0x9
    5760:	84178493          	addi	s1,a5,-1983 # 841 <CUSTOM2+0x7e6>
    5764:	00100713          	li	a4,1
    5768:	0000c6b7          	lui	a3,0xc
    576c:	00800637          	lui	a2,0x800
    5770:	008005b7          	lui	a1,0x800
    5774:	000b8513          	mv	a0,s7
    5778:	a84fe0ef          	jal	ra,39fc <game_assets_init>
    577c:	14054e63          	bltz	a0,58d8 <game_run+0x29c>
    5780:	00800637          	lui	a2,0x800
    5784:	00c50633          	add	a2,a0,a2
    5788:	40a906b3          	sub	a3,s2,a0
    578c:	00100713          	li	a4,1
    5790:	00060593          	mv	a1,a2
    5794:	000b8513          	mv	a0,s7
    5798:	b6dfd0ef          	jal	ra,3304 <game_hud_assets>
    579c:	12054e63          	bltz	a0,58d8 <game_run+0x29c>
    57a0:	08041063          	bnez	s0,5820 <game_run+0x1e4>
    57a4:	0000c7b7          	lui	a5,0xc
    57a8:	400b8693          	addi	a3,s7,1024 # 810400 <__freertos_irq_stack_top+0x7f5700>
    57ac:	013b8733          	add	a4,s7,s3
    57b0:	00fb87b3          	add	a5,s7,a5
    57b4:	017b2823          	sw	s7,16(s6)
    57b8:	014b2a23          	sw	s4,20(s6)
    57bc:	00db2c23          	sw	a3,24(s6)
    57c0:	02eb2023          	sw	a4,32(s6)
    57c4:	02fb2223          	sw	a5,36(s6)
    57c8:	029b1623          	sh	s1,44(s6)
    57cc:	020b07a3          	sb	zero,47(s6)
    57d0:	00850bb7          	lui	s7,0x850
    57d4:	030b0b13          	addi	s6,s6,48
    57d8:	000d9a63          	bnez	s11,57ec <game_run+0x1b0>
    57dc:	00100d93          	li	s11,1
    57e0:	f85ff06f          	j	5764 <game_run+0x128>
    57e4:	00300513          	li	a0,3
    57e8:	951ff0ef          	jal	ra,5138 <stop>
    57ec:	0ff0000f          	fence
    57f0:	0000500f          	.word	0x0000500f
    57f4:	0ff0000f          	fence
    57f8:	003c2637          	lui	a2,0x3c2
    57fc:	002005b7          	lui	a1,0x200
    5800:	f8100537          	lui	a0,0xf8100
    5804:	86dfb0ef          	jal	ra,1070 <engine_set_window>
    5808:	00051863          	bnez	a0,5818 <game_run+0x1dc>
    580c:	f8100537          	lui	a0,0xf8100
    5810:	8d9fb0ef          	jal	ra,10e8 <engine_begin_frame>
    5814:	02050c63          	beqz	a0,584c <game_run+0x210>
    5818:	00500513          	li	a0,5
    581c:	91dff0ef          	jal	ra,5138 <stop>
    5820:	ffff87b7          	lui	a5,0xffff8
    5824:	00378793          	addi	a5,a5,3 # ffff8003 <__freertos_irq_stack_top+0xfffdd303>
    5828:	04fb9723          	sh	a5,78(s7) # 85004e <__freertos_irq_stack_top+0x83534e>
    582c:	06fb9723          	sh	a5,110(s7)
    5830:	08fb9723          	sh	a5,142(s7)
    5834:	0afb9723          	sh	a5,174(s7)
    5838:	f6dff06f          	j	57a4 <game_run+0x168>
    583c:	cb0c8593          	addi	a1,s9,-848
    5840:	98c18513          	addi	a0,gp,-1652 # 7a54 <history>
    5844:	f55fe0ef          	jal	ra,4798 <game_visual_capture>
    5848:	efdff06f          	j	5744 <game_run+0x108>
    584c:	00001737          	lui	a4,0x1
    5850:	08c10813          	addi	a6,sp,140
    5854:	00048793          	mv	a5,s1
    5858:	a0070713          	addi	a4,a4,-1536 # a00 <CUSTOM2+0x9a5>
    585c:	2d000693          	li	a3,720
    5860:	50000613          	li	a2,1280
    5864:	002005b7          	lui	a1,0x200
    5868:	f8100537          	lui	a0,0xf8100
    586c:	ac9fb0ef          	jal	ra,1334 <engine_fill_submit>
    5870:	fa0514e3          	bnez	a0,5818 <game_run+0x1dc>
    5874:	08c12483          	lw	s1,140(sp)
    5878:	0d810613          	addi	a2,sp,216
    587c:	00048593          	mv	a1,s1
    5880:	f8100537          	lui	a0,0xf8100
    5884:	b25fb0ef          	jal	ra,13a8 <engine_poll>
    5888:	3e054863          	bltz	a0,5c78 <game_run+0x63c>
    588c:	fe0506e3          	beqz	a0,5878 <game_run+0x23c>
    5890:	0d812783          	lw	a5,216(sp)
    5894:	3e079263          	bnez	a5,5c78 <game_run+0x63c>
    5898:	000016b7          	lui	a3,0x1
    589c:	00000713          	li	a4,0
    58a0:	a0068693          	addi	a3,a3,-1536 # a00 <CUSTOM2+0x9a5>
    58a4:	00400637          	lui	a2,0x400
    58a8:	002005b7          	lui	a1,0x200
    58ac:	f8101537          	lui	a0,0xf8101
    58b0:	b45fb0ef          	jal	ra,13f4 <display_configure>
    58b4:	f8101937          	lui	s2,0xf8101
    58b8:	00050663          	beqz	a0,58c4 <game_run+0x288>
    58bc:	0240006f          	j	58e0 <game_run+0x2a4>
    58c0:	02051463          	bnez	a0,58e8 <game_run+0x2ac>
    58c4:	f8101537          	lui	a0,0xf8101
    58c8:	c11fb0ef          	jal	ra,14d8 <display_config_poll>
    58cc:	fe055ae3          	bgez	a0,58c0 <game_run+0x284>
    58d0:	00700513          	li	a0,7
    58d4:	865ff0ef          	jal	ra,5138 <stop>
    58d8:	00400513          	li	a0,4
    58dc:	85dff0ef          	jal	ra,5138 <stop>
    58e0:	00600513          	li	a0,6
    58e4:	855ff0ef          	jal	ra,5138 <stop>
    58e8:	00890637          	lui	a2,0x890
    58ec:	008005b7          	lui	a1,0x800
    58f0:	f8100537          	lui	a0,0xf8100
    58f4:	fb8fb0ef          	jal	ra,10ac <engine_set_source_window>
    58f8:	00051e63          	bnez	a0,5914 <game_run+0x2d8>
    58fc:	00100693          	li	a3,1
    5900:	00100613          	li	a2,1
    5904:	00100593          	li	a1,1
    5908:	f8100537          	lui	a0,0xf8100
    590c:	805fb0ef          	jal	ra,1110 <engine_cache_configure>
    5910:	00050663          	beqz	a0,591c <game_run+0x2e0>
    5914:	00800513          	li	a0,8
    5918:	821ff0ef          	jal	ra,5138 <stop>
    591c:	04000693          	li	a3,64
    5920:	00804637          	lui	a2,0x804
    5924:	008005b7          	lui	a1,0x800
    5928:	f8100537          	lui	a0,0xf8100
    592c:	841fb0ef          	jal	ra,116c <engine_cache_policy>
    5930:	fe0512e3          	bnez	a0,5914 <game_run+0x2d8>
    5934:	10000713          	li	a4,256
    5938:	00200693          	li	a3,2
    593c:	00400613          	li	a2,4
    5940:	00300593          	li	a1,3
    5944:	f8102537          	lui	a0,0xf8102
    5948:	eb0fc0ef          	jal	ra,1ff8 <platform_schedule>
    594c:	f81024b7          	lui	s1,0xf8102
    5950:	fc0512e3          	bnez	a0,5914 <game_run+0x2d8>
    5954:	f8102537          	lui	a0,0xf8102
    5958:	e90fc0ef          	jal	ra,1fe8 <platform_perf_clear>
    595c:	f8b0c9b7          	lui	s3,0xf8b0c
    5960:	ff89a583          	lw	a1,-8(s3) # f8b0bff8 <__freertos_irq_stack_top+0xf8af12f8>
    5964:	000c0613          	mv	a2,s8
    5968:	0a810513          	addi	a0,sp,168
    596c:	85dfd0ef          	jal	ra,31c8 <game_timer_init>
    5970:	ff89a583          	lw	a1,-8(s3)
    5974:	000c0613          	mv	a2,s8
    5978:	0c010513          	addi	a0,sp,192
    597c:	84dfd0ef          	jal	ra,31c8 <game_timer_init>
    5980:	000e17b7          	lui	a5,0xe1
    5984:	10f12023          	sw	a5,256(sp)
    5988:	0f812223          	sw	s8,228(sp)
    598c:	0e012423          	sw	zero,232(sp)
    5990:	0e012623          	sw	zero,236(sp)
    5994:	0e012823          	sw	zero,240(sp)
    5998:	0e012a23          	sw	zero,244(sp)
    599c:	0e012c23          	sw	zero,248(sp)
    59a0:	0e012e23          	sw	zero,252(sp)
    59a4:	10012223          	sw	zero,260(sp)
    59a8:	10012423          	sw	zero,264(sp)
    59ac:	10012623          	sw	zero,268(sp)
    59b0:	ff89a703          	lw	a4,-8(s3)
    59b4:	f81007b7          	lui	a5,0xf8100
    59b8:	0cf12c23          	sw	a5,216(sp)
    59bc:	04e12623          	sw	a4,76(sp)
    59c0:	46525737          	lui	a4,0x46525
    59c4:	0d212e23          	sw	s2,220(sp)
    59c8:	0e912023          	sw	s1,224(sp)
    59cc:	00a007b7          	lui	a5,0xa00
    59d0:	d3670713          	addi	a4,a4,-714 # 46524d36 <__freertos_irq_stack_top+0x4650a036>
    59d4:	00e7a023          	sw	a4,0(a5) # a00000 <__freertos_irq_stack_top+0x9e5300>
    59d8:	0f000713          	li	a4,240
    59dc:	00e7a223          	sw	a4,4(a5)
    59e0:	00001737          	lui	a4,0x1
    59e4:	80070713          	addi	a4,a4,-2048 # 800 <CUSTOM2+0x7a5>
    59e8:	00e7a423          	sw	a4,8(a5)
    59ec:	0007a623          	sw	zero,12(a5)
    59f0:	0187a823          	sw	s8,16(a5)
    59f4:	50000713          	li	a4,1280
    59f8:	00e7aa23          	sw	a4,20(a5)
    59fc:	2d000713          	li	a4,720
    5a00:	00e7ac23          	sw	a4,24(a5)
    5a04:	06892683          	lw	a3,104(s2) # f8101068 <__freertos_irq_stack_top+0xf80e6368>
    5a08:	00c00737          	lui	a4,0xc00
    5a0c:	00b00637          	lui	a2,0xb00
    5a10:	00d7ae23          	sw	a3,28(a5)
    5a14:	494e57b7          	lui	a5,0x494e5
    5a18:	03578793          	addi	a5,a5,53 # 494e5035 <__freertos_irq_stack_top+0x494ca335>
    5a1c:	00f72023          	sw	a5,0(a4) # c00000 <__freertos_irq_stack_top+0xbe5300>
    5a20:	013537b7          	lui	a5,0x1353
    5a24:	83978793          	addi	a5,a5,-1991 # 1352839 <__freertos_irq_stack_top+0x1337b39>
    5a28:	00f72223          	sw	a5,4(a4)
    5a2c:	000107b7          	lui	a5,0x10
    5a30:	00f72423          	sw	a5,8(a4)
    5a34:	00072623          	sw	zero,12(a4)
    5a38:	00072823          	sw	zero,16(a4)
    5a3c:	03c00793          	li	a5,60
    5a40:	00f72a23          	sw	a5,20(a4)
    5a44:	00008737          	lui	a4,0x8
    5a48:	20000793          	li	a5,512
    5a4c:	8f070713          	addi	a4,a4,-1808 # 78f0 <hud>
    5a50:	00f72623          	sw	a5,12(a4)
    5a54:	000046b7          	lui	a3,0x4
    5a58:	00000793          	li	a5,0
    5a5c:	00279713          	slli	a4,a5,0x2
    5a60:	00c70733          	add	a4,a4,a2
    5a64:	00f72023          	sw	a5,0(a4)
    5a68:	00178793          	addi	a5,a5,1 # 10001 <__global_pointer$+0x7f39>
    5a6c:	fed798e3          	bne	a5,a3,5a5c <game_run+0x420>
    5a70:	03c00393          	li	t2,60
    5a74:	027c5333          	divu	t1,s8,t2
    5a78:	fff00793          	li	a5,-1
    5a7c:	02f12a23          	sw	a5,52(sp)
    5a80:	00200793          	li	a5,2
    5a84:	06f12423          	sw	a5,104(sp)
    5a88:	06f12223          	sw	a5,100(sp)
    5a8c:	fff00793          	li	a5,-1
    5a90:	06f12023          	sw	a5,96(sp)
    5a94:	04f12e23          	sw	a5,92(sp)
    5a98:	000087b7          	lui	a5,0x8
    5a9c:	a6078793          	addi	a5,a5,-1440 # 7a60 <records>
    5aa0:	02f12623          	sw	a5,44(sp)
    5aa4:	000057b7          	lui	a5,0x5
    5aa8:	15c78793          	addi	a5,a5,348 # 515c <service_frame>
    5aac:	06f12c23          	sw	a5,120(sp)
    5ab0:	06012a23          	sw	zero,116(sp)
    5ab4:	04012223          	sw	zero,68(sp)
    5ab8:	04012023          	sw	zero,64(sp)
    5abc:	02012e23          	sw	zero,60(sp)
    5ac0:	02012c23          	sw	zero,56(sp)
    5ac4:	02012223          	sw	zero,36(sp)
    5ac8:	00000b93          	li	s7,0
    5acc:	00000913          	li	s2,0
    5ad0:	05812823          	sw	s8,80(sp)
    5ad4:	00131793          	slli	a5,t1,0x1
    5ad8:	04f12c23          	sw	a5,88(sp)
    5adc:	04612a23          	sw	t1,84(sp)
    5ae0:	0d810513          	addi	a0,sp,216
    5ae4:	e78ff0ef          	jal	ra,515c <service_frame>
    5ae8:	f8b0c7b7          	lui	a5,0xf8b0c
    5aec:	09010593          	addi	a1,sp,144
    5af0:	f8102537          	lui	a0,0xf8102
    5af4:	ff87a483          	lw	s1,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af12f8>
    5af8:	c74fc0ef          	jal	ra,1f6c <platform_input>
    5afc:	02412703          	lw	a4,36(sp)
    5b00:	09412783          	lw	a5,148(sp)
    5b04:	00000613          	li	a2,0
    5b08:	00048593          	mv	a1,s1
    5b0c:	00f767b3          	or	a5,a4,a5
    5b10:	02f12223          	sw	a5,36(sp)
    5b14:	03812703          	lw	a4,56(sp)
    5b18:	09812783          	lw	a5,152(sp)
    5b1c:	0a810513          	addi	a0,sp,168
    5b20:	09012a03          	lw	s4,144(sp)
    5b24:	00f767b3          	or	a5,a4,a5
    5b28:	02f12c23          	sw	a5,56(sp)
    5b2c:	ebcfd0ef          	jal	ra,31e8 <game_timer_due>
    5b30:	00100793          	li	a5,1
    5b34:	00ab8bb3          	add	s7,s7,a0
    5b38:	5afd0063          	beq	s10,a5,60d8 <game_run+0xa9c>
    5b3c:	00200793          	li	a5,2
    5b40:	14fd0063          	beq	s10,a5,5c80 <game_run+0x644>
    5b44:	5c0b8663          	beqz	s7,6110 <game_run+0xad4>
    5b48:	03b12423          	sw	s11,40(sp)
    5b4c:	03812983          	lw	s3,56(sp)
    5b50:	07412d83          	lw	s11,116(sp)
    5b54:	00010b37          	lui	s6,0x10
    5b58:	00c004b7          	lui	s1,0xc00
    5b5c:	00100c13          	li	s8,1
    5b60:	000b8ee3          	beqz	s7,637c <game_run+0xd40>
    5b64:	0d810513          	addi	a0,sp,216
    5b68:	df4ff0ef          	jal	ra,515c <service_frame>
    5b6c:	000a0593          	mv	a1,s4
    5b70:	46041263          	bnez	s0,5fd4 <game_run+0x998>
    5b74:	676dfa63          	bgeu	s11,s6,61e8 <game_run+0xbac>
    5b78:	004d8793          	addi	a5,s11,4 # 10000004 <__freertos_irq_stack_top+0xffe5304>
    5b7c:	00479713          	slli	a4,a5,0x4
    5b80:	00470793          	addi	a5,a4,4
    5b84:	00e48733          	add	a4,s1,a4
    5b88:	01b72023          	sw	s11,0(a4)
    5b8c:	00f486b3          	add	a3,s1,a5
    5b90:	00b6a023          	sw	a1,0(a3) # 4000 <game_assets_init+0x604>
    5b94:	02412683          	lw	a3,36(sp)
    5b98:	00478713          	addi	a4,a5,4
    5b9c:	00e48733          	add	a4,s1,a4
    5ba0:	00878793          	addi	a5,a5,8
    5ba4:	00d72023          	sw	a3,0(a4)
    5ba8:	00f487b3          	add	a5,s1,a5
    5bac:	0137a023          	sw	s3,0(a5)
    5bb0:	0330000f          	fence	rw,rw
    5bb4:	001d8d93          	addi	s11,s11,1
    5bb8:	01b4a623          	sw	s11,12(s1) # c0000c <__freertos_irq_stack_top+0xbe530c>
    5bbc:	02412603          	lw	a2,36(sp)
    5bc0:	000057b7          	lui	a5,0x5
    5bc4:	09c10713          	addi	a4,sp,156
    5bc8:	e0c78693          	addi	a3,a5,-500 # 4e0c <now>
    5bcc:	cb0c8513          	addi	a0,s9,-848
    5bd0:	042ac983          	lbu	s3,66(s5)
    5bd4:	c41fc0ef          	jal	ra,2814 <game_step_events>
    5bd8:	03c12703          	lw	a4,60(sp)
    5bdc:	09c12783          	lw	a5,156(sp)
    5be0:	00f707b3          	add	a5,a4,a5
    5be4:	02f12e23          	sw	a5,60(sp)
    5be8:	04012703          	lw	a4,64(sp)
    5bec:	0a012783          	lw	a5,160(sp)
    5bf0:	00f707b3          	add	a5,a4,a5
    5bf4:	04f12023          	sw	a5,64(sp)
    5bf8:	04412703          	lw	a4,68(sp)
    5bfc:	0a412783          	lw	a5,164(sp)
    5c00:	00f707b3          	add	a5,a4,a5
    5c04:	04f12223          	sw	a5,68(sp)
    5c08:	00041663          	bnez	s0,5c14 <game_run+0x5d8>
    5c0c:	00200793          	li	a5,2
    5c10:	06fd0ce3          	beq	s10,a5,6488 <game_run+0xe4c>
    5c14:	f8b0c737          	lui	a4,0xf8b0c
    5c18:	ff872703          	lw	a4,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af12f8>
    5c1c:	042ac783          	lbu	a5,66(s5)
    5c20:	04e12623          	sw	a4,76(sp)
    5c24:	01379a63          	bne	a5,s3,5c38 <game_run+0x5fc>
    5c28:	02412783          	lw	a5,36(sp)
    5c2c:	fffb8b93          	addi	s7,s7,-1
    5c30:	1007f793          	andi	a5,a5,256
    5c34:	02078c63          	beqz	a5,5c6c <game_run+0x630>
    5c38:	04c12903          	lw	s2,76(sp)
    5c3c:	00100613          	li	a2,1
    5c40:	0a810513          	addi	a0,sp,168
    5c44:	00090593          	mv	a1,s2
    5c48:	da0fd0ef          	jal	ra,31e8 <game_timer_due>
    5c4c:	00090593          	mv	a1,s2
    5c50:	00100613          	li	a2,1
    5c54:	0c010513          	addi	a0,sp,192
    5c58:	d90fd0ef          	jal	ra,31e8 <game_timer_due>
    5c5c:	98c18793          	addi	a5,gp,-1652 # 7a54 <history>
    5c60:	0007a423          	sw	zero,8(a5)
    5c64:	00000b93          	li	s7,0
    5c68:	00000913          	li	s2,0
    5c6c:	00000993          	li	s3,0
    5c70:	02012223          	sw	zero,36(sp)
    5c74:	eedff06f          	j	5b60 <game_run+0x524>
    5c78:	00100513          	li	a0,1
    5c7c:	cbcff0ef          	jal	ra,5138 <stop>
    5c80:	64040063          	beqz	s0,62c0 <game_run+0xc84>
    5c84:	ec0b92e3          	bnez	s7,5b48 <game_run+0x50c>
    5c88:	0d810513          	addi	a0,sp,216
    5c8c:	cd0ff0ef          	jal	ra,515c <service_frame>
    5c90:	00000b93          	li	s7,0
    5c94:	008aa483          	lw	s1,8(s5)
    5c98:	05c12703          	lw	a4,92(sp)
    5c9c:	10c12783          	lw	a5,268(sp)
    5ca0:	00000c13          	li	s8,0
    5ca4:	40e484b3          	sub	s1,s1,a4
    5ca8:	009034b3          	snez	s1,s1
    5cac:	00100713          	li	a4,1
    5cb0:	60ed0063          	beq	s10,a4,62b0 <game_run+0xc74>
    5cb4:	40079c63          	bnez	a5,60cc <game_run+0xa90>
    5cb8:	00049863          	bnez	s1,5cc8 <game_run+0x68c>
    5cbc:	00200793          	li	a5,2
    5cc0:	40fd1663          	bne	s10,a5,60cc <game_run+0xa90>
    5cc4:	400b8463          	beqz	s7,60cc <game_run+0xa90>
    5cc8:	0ec12783          	lw	a5,236(sp)
    5ccc:	52078263          	beqz	a5,61f0 <game_run+0xbb4>
    5cd0:	0e812a03          	lw	s4,232(sp)
    5cd4:	001a4a13          	xori	s4,s4,1
    5cd8:	0f000793          	li	a5,240
    5cdc:	02fa07b3          	mul	a5,s4,a5
    5ce0:	02c12703          	lw	a4,44(sp)
    5ce4:	11412423          	sw	s4,264(sp)
    5ce8:	00f707b3          	add	a5,a4,a5
    5cec:	0f078713          	addi	a4,a5,240
    5cf0:	0007a023          	sw	zero,0(a5)
    5cf4:	00478793          	addi	a5,a5,4
    5cf8:	fef71ce3          	bne	a4,a5,5cf0 <game_run+0x6b4>
    5cfc:	03000793          	li	a5,48
    5d00:	02fa07b3          	mul	a5,s4,a5
    5d04:	f8b0c737          	lui	a4,0xf8b0c
    5d08:	ff872703          	lw	a4,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af12f8>
    5d0c:	06e12823          	sw	a4,112(sp)
    5d10:	b7818713          	addi	a4,gp,-1160 # 7c40 <scenes>
    5d14:	00f707b3          	add	a5,a4,a5
    5d18:	0187ab03          	lw	s6,24(a5)
    5d1c:	0107a783          	lw	a5,16(a5)
    5d20:	000b0713          	mv	a4,s6
    5d24:	02f12423          	sw	a5,40(sp)
    5d28:	4e040063          	beqz	s0,6208 <game_run+0xbcc>
    5d2c:	008aa683          	lw	a3,8(s5)
    5d30:	00300593          	li	a1,3
    5d34:	00010637          	lui	a2,0x10
    5d38:	02b685b3          	mul	a1,a3,a1
    5d3c:	00000913          	li	s2,0
    5d40:	00169693          	slli	a3,a3,0x1
    5d44:	02500f13          	li	t5,37
    5d48:	3b000e93          	li	t4,944
    5d4c:	03d00e13          	li	t3,61
    5d50:	2c000893          	li	a7,704
    5d54:	fff60613          	addi	a2,a2,-1 # ffff <__global_pointer$+0x7f37>
    5d58:	08000813          	li	a6,128
    5d5c:	20000513          	li	a0,512
    5d60:	00397313          	andi	t1,s2,3
    5d64:	00230313          	addi	t1,t1,2
    5d68:	00671223          	sh	t1,4(a4)
    5d6c:	03e907b3          	mul	a5,s2,t5
    5d70:	01272423          	sw	s2,8(a4)
    5d74:	01272623          	sw	s2,12(a4)
    5d78:	01071323          	sh	a6,6(a4)
    5d7c:	01070713          	addi	a4,a4,16
    5d80:	03c90333          	mul	t1,s2,t3
    5d84:	00b787b3          	add	a5,a5,a1
    5d88:	00190913          	addi	s2,s2,1
    5d8c:	00d30333          	add	t1,t1,a3
    5d90:	03d7f7b3          	remu	a5,a5,t4
    5d94:	03137333          	remu	t1,t1,a7
    5d98:	00c7f7b3          	and	a5,a5,a2
    5d9c:	01031313          	slli	t1,t1,0x10
    5da0:	0067e7b3          	or	a5,a5,t1
    5da4:	fef72823          	sw	a5,-16(a4)
    5da8:	faa91ce3          	bne	s2,a0,5d60 <game_run+0x724>
    5dac:	0f000793          	li	a5,240
    5db0:	02fa07b3          	mul	a5,s4,a5
    5db4:	00002737          	lui	a4,0x2
    5db8:	014006b7          	lui	a3,0x1400
    5dbc:	00eb0733          	add	a4,s6,a4
    5dc0:	3e868693          	addi	a3,a3,1000 # 14003e8 <__freertos_irq_stack_top+0x13e56e8>
    5dc4:	00d72023          	sw	a3,0(a4) # 2000 <platform_schedule+0x8>
    5dc8:	00ff06b7          	lui	a3,0xff0
    5dcc:	01968693          	addi	a3,a3,25 # ff0019 <__freertos_irq_stack_top+0xfd5319>
    5dd0:	00d72223          	sw	a3,4(a4)
    5dd4:	02c12683          	lw	a3,44(sp)
    5dd8:	044ad803          	lhu	a6,68(s5)
    5ddc:	00008537          	lui	a0,0x8
    5de0:	00f687b3          	add	a5,a3,a5
    5de4:	ff0006b7          	lui	a3,0xff000
    5de8:	06168693          	addi	a3,a3,97 # ff000061 <__freertos_irq_stack_top+0xfefe5361>
    5dec:	00d72623          	sw	a3,12(a4)
    5df0:	00050893          	mv	a7,a0
    5df4:	000016b7          	lui	a3,0x1
    5df8:	01272423          	sw	s2,8(a4)
    5dfc:	8f088893          	addi	a7,a7,-1808 # e08f0 <__freertos_irq_stack_top+0xc5bf0>
    5e00:	00100713          	li	a4,1
    5e04:	87268693          	addi	a3,a3,-1934 # 872 <CUSTOM2+0x817>
    5e08:	20100613          	li	a2,513
    5e0c:	000b0593          	mv	a1,s6
    5e10:	8f050513          	addi	a0,a0,-1808 # 78f0 <hud>
    5e14:	0128a623          	sw	s2,12(a7)
    5e18:	0f27a423          	sw	s2,232(a5)
    5e1c:	0f07a623          	sw	a6,236(a5)
    5e20:	989fd0ef          	jal	ra,37a8 <game_hud_export>
    5e24:	00050993          	mv	s3,a0
    5e28:	66054863          	bltz	a0,6498 <game_run+0xe5c>
    5e2c:	00300593          	li	a1,3
    5e30:	0f000793          	li	a5,240
    5e34:	02fa07b3          	mul	a5,s4,a5
    5e38:	07012703          	lw	a4,112(sp)
    5e3c:	04c12683          	lw	a3,76(sp)
    5e40:	02c12503          	lw	a0,44(sp)
    5e44:	40d706b3          	sub	a3,a4,a3
    5e48:	00469713          	slli	a4,a3,0x4
    5e4c:	40d70833          	sub	a6,a4,a3
    5e50:	98c18613          	addi	a2,gp,-1652 # 7a54 <history>
    5e54:	01073733          	sltu	a4,a4,a6
    5e58:	06d12623          	sw	a3,108(sp)
    5e5c:	00862603          	lw	a2,8(a2)
    5e60:	01c6d693          	srli	a3,a3,0x1c
    5e64:	40e68733          	sub	a4,a3,a4
    5e68:	00f507b3          	add	a5,a0,a5
    5e6c:	00e85693          	srli	a3,a6,0xe
    5e70:	01271713          	slli	a4,a4,0x12
    5e74:	00b7a423          	sw	a1,8(a5)
    5e78:	00200793          	li	a5,2
    5e7c:	00e6e733          	or	a4,a3,a4
    5e80:	01281813          	slli	a6,a6,0x12
    5e84:	5af60c63          	beq	a2,a5,643c <game_run+0xe00>
    5e88:	05012603          	lw	a2,80(sp)
    5e8c:	00000693          	li	a3,0
    5e90:	00080513          	mv	a0,a6
    5e94:	00070593          	mv	a1,a4
    5e98:	375000ef          	jal	ra,6a0c <__udivdi3>
    5e9c:	00050793          	mv	a5,a0
    5ea0:	14059e63          	bnez	a1,5ffc <game_run+0x9c0>
    5ea4:	00010737          	lui	a4,0x10
    5ea8:	14a76a63          	bltu	a4,a0,5ffc <game_run+0x9c0>
    5eac:	02812503          	lw	a0,40(sp)
    5eb0:	00098613          	mv	a2,s3
    5eb4:	000b0593          	mv	a1,s6
    5eb8:	04f12423          	sw	a5,72(sp)
    5ebc:	f5dfe0ef          	jal	ra,4e18 <work_size>
    5ec0:	00100793          	li	a5,1
    5ec4:	02a12823          	sw	a0,48(sp)
    5ec8:	54fd0c63          	beq	s10,a5,6420 <game_run+0xde4>
    5ecc:	00200793          	li	a5,2
    5ed0:	32fd1663          	bne	s10,a5,61fc <game_run+0xbc0>
    5ed4:	320b8463          	beqz	s7,61fc <game_run+0xbc0>
    5ed8:	05812783          	lw	a5,88(sp)
    5edc:	06c12703          	lw	a4,108(sp)
    5ee0:	30e7ee63          	bltu	a5,a4,61fc <game_run+0xbc0>
    5ee4:	008aa783          	lw	a5,8(s5)
    5ee8:	03412703          	lw	a4,52(sp)
    5eec:	30e78863          	beq	a5,a4,61fc <game_run+0xbc0>
    5ef0:	05412603          	lw	a2,84(sp)
    5ef4:	03012583          	lw	a1,48(sp)
    5ef8:	97818513          	addi	a0,gp,-1672 # 7a40 <budget>
    5efc:	b10fc0ef          	jal	ra,220c <frame_budget_fits>
    5f00:	00a03733          	snez	a4,a0
    5f04:	00000793          	li	a5,0
    5f08:	000c0663          	beqz	s8,5f14 <game_run+0x8d8>
    5f0c:	008aa683          	lw	a3,8(s5)
    5f10:	02d12a23          	sw	a3,52(sp)
    5f14:	00041a63          	bnez	s0,5f28 <game_run+0x8ec>
    5f18:	98c18693          	addi	a3,gp,-1652 # 7a54 <history>
    5f1c:	0086a603          	lw	a2,8(a3)
    5f20:	00200693          	li	a3,2
    5f24:	22d60063          	beq	a2,a3,6144 <game_run+0xb08>
    5f28:	00049e63          	bnez	s1,5f44 <game_run+0x908>
    5f2c:	0f000793          	li	a5,240
    5f30:	02fa07b3          	mul	a5,s4,a5
    5f34:	02c12703          	lw	a4,44(sp)
    5f38:	00f707b3          	add	a5,a4,a5
    5f3c:	0087a903          	lw	s2,8(a5)
    5f40:	ba0900e3          	beqz	s2,5ae0 <game_run+0x4a4>
    5f44:	03000713          	li	a4,48
    5f48:	02ea0733          	mul	a4,s4,a4
    5f4c:	0d810793          	addi	a5,sp,216
    5f50:	00f12c23          	sw	a5,24(sp)
    5f54:	07812783          	lw	a5,120(sp)
    5f58:	b7818693          	addi	a3,gp,-1160 # 7c40 <scenes>
    5f5c:	00f12a23          	sw	a5,20(sp)
    5f60:	000017b7          	lui	a5,0x1
    5f64:	47c78793          	addi	a5,a5,1148 # 147c <display_configure+0x88>
    5f68:	00f12623          	sw	a5,12(sp)
    5f6c:	00d207b7          	lui	a5,0xd20
    5f70:	00f12423          	sw	a5,8(sp)
    5f74:	000087b7          	lui	a5,0x8
    5f78:	00f12223          	sw	a5,4(sp)
    5f7c:	00e684b3          	add	s1,a3,a4
    5f80:	0244a683          	lw	a3,36(s1)
    5f84:	b7818613          	addi	a2,gp,-1160 # 7c40 <scenes>
    5f88:	02870713          	addi	a4,a4,40 # 10028 <__global_pointer$+0x7f60>
    5f8c:	0204a803          	lw	a6,32(s1)
    5f90:	0144a583          	lw	a1,20(s1)
    5f94:	00e60733          	add	a4,a2,a4
    5f98:	02812503          	lw	a0,40(sp)
    5f9c:	00e12823          	sw	a4,16(sp)
    5fa0:	00d12023          	sw	a3,0(sp)
    5fa4:	39800893          	li	a7,920
    5fa8:	2d000793          	li	a5,720
    5fac:	50000713          	li	a4,1280
    5fb0:	00098693          	mv	a3,s3
    5fb4:	000b0613          	mv	a2,s6
    5fb8:	0134ae23          	sw	s3,28(s1)
    5fbc:	a69fb0ef          	jal	ra,1a24 <engine_build_tiles>
    5fc0:	00450913          	addi	s2,a0,4
    5fc4:	ffb97913          	andi	s2,s2,-5
    5fc8:	02090e63          	beqz	s2,6004 <game_run+0x9c8>
    5fcc:	00e00513          	li	a0,14
    5fd0:	968ff0ef          	jal	ra,5138 <stop>
    5fd4:	008aa503          	lw	a0,8(s5)
    5fd8:	9b1fd0ef          	jal	ra,3988 <game_demo_input>
    5fdc:	010aa783          	lw	a5,16(s5)
    5fe0:	fff54713          	not	a4,a0
    5fe4:	00050593          	mv	a1,a0
    5fe8:	fff7c693          	not	a3,a5
    5fec:	00a6f6b3          	and	a3,a3,a0
    5ff0:	02d12223          	sw	a3,36(sp)
    5ff4:	00f779b3          	and	s3,a4,a5
    5ff8:	b7dff06f          	j	5b74 <game_run+0x538>
    5ffc:	000107b7          	lui	a5,0x10
    6000:	eadff06f          	j	5eac <game_run+0x870>
    6004:	00153793          	seqz	a5,a0
    6008:	02f48723          	sb	a5,46(s1)
    600c:	36040463          	beqz	s0,6374 <game_run+0xd38>
    6010:	008aa703          	lw	a4,8(s5)
    6014:	03000793          	li	a5,48
    6018:	02fa07b3          	mul	a5,s4,a5
    601c:	0f000493          	li	s1,240
    6020:	97818513          	addi	a0,gp,-1672 # 7a40 <budget>
    6024:	b7818693          	addi	a3,gp,-1160 # 7c40 <scenes>
    6028:	03012583          	lw	a1,48(sp)
    602c:	029a04b3          	mul	s1,s4,s1
    6030:	00f687b3          	add	a5,a3,a5
    6034:	02c12683          	lw	a3,44(sp)
    6038:	0287a783          	lw	a5,40(a5) # 10028 <__global_pointer$+0x7f60>
    603c:	009684b3          	add	s1,a3,s1
    6040:	00f4a823          	sw	a5,16(s1)
    6044:	03c12783          	lw	a5,60(sp)
    6048:	00e4a223          	sw	a4,4(s1)
    604c:	05412703          	lw	a4,84(sp)
    6050:	00f4ac23          	sw	a5,24(s1)
    6054:	04012783          	lw	a5,64(sp)
    6058:	0134a623          	sw	s3,12(s1)
    605c:	00b4aa23          	sw	a1,20(s1)
    6060:	00f4ae23          	sw	a5,28(s1)
    6064:	04412783          	lw	a5,68(sp)
    6068:	02f4a023          	sw	a5,32(s1)
    606c:	f8b0c7b7          	lui	a5,0xf8b0c
    6070:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af12f8>
    6074:	02e4ac23          	sw	a4,56(s1)
    6078:	07012703          	lw	a4,112(sp)
    607c:	40e787b3          	sub	a5,a5,a4
    6080:	02f4a223          	sw	a5,36(s1)
    6084:	fc9fb0ef          	jal	ra,204c <frame_budget_predict>
    6088:	008aa783          	lw	a5,8(s5)
    608c:	02a4aa23          	sw	a0,52(s1)
    6090:	04f12e23          	sw	a5,92(sp)
    6094:	00caa783          	lw	a5,12(s5)
    6098:	06f12023          	sw	a5,96(sp)
    609c:	042ac783          	lbu	a5,66(s5)
    60a0:	06f12223          	sw	a5,100(sp)
    60a4:	043ac783          	lbu	a5,67(s5)
    60a8:	06f12423          	sw	a5,104(sp)
    60ac:	00100793          	li	a5,1
    60b0:	10f12623          	sw	a5,268(sp)
    60b4:	0ff0000f          	fence
    60b8:	0000500f          	.word	0x0000500f
    60bc:	0ff0000f          	fence
    60c0:	04012223          	sw	zero,68(sp)
    60c4:	04012023          	sw	zero,64(sp)
    60c8:	02012e23          	sw	zero,60(sp)
    60cc:	0d810513          	addi	a0,sp,216
    60d0:	88cff0ef          	jal	ra,515c <service_frame>
    60d4:	a0dff06f          	j	5ae0 <game_run+0x4a4>
    60d8:	00000613          	li	a2,0
    60dc:	00048593          	mv	a1,s1
    60e0:	0c010513          	addi	a0,sp,192
    60e4:	904fd0ef          	jal	ra,31e8 <game_timer_due>
    60e8:	00050463          	beqz	a0,60f0 <game_run+0xab4>
    60ec:	00100913          	li	s2,1
    60f0:	a57d6ce3          	bltu	s10,s7,5b48 <game_run+0x50c>
    60f4:	040aa703          	lw	a4,64(s5)
    60f8:	000107b7          	lui	a5,0x10
    60fc:	a4f774e3          	bgeu	a4,a5,5b44 <game_run+0x508>
    6100:	02412783          	lw	a5,36(sp)
    6104:	1807f793          	andi	a5,a5,384
    6108:	a2079ee3          	bnez	a5,5b44 <game_run+0x508>
    610c:	01703bb3          	snez	s7,s7
    6110:	0d810513          	addi	a0,sp,216
    6114:	848ff0ef          	jal	ra,515c <service_frame>
    6118:	b6041ee3          	bnez	s0,5c94 <game_run+0x658>
    611c:	00000c13          	li	s8,0
    6120:	00caa703          	lw	a4,12(s5)
    6124:	06012683          	lw	a3,96(sp)
    6128:	10c12783          	lw	a5,268(sp)
    612c:	16d70263          	beq	a4,a3,6290 <game_run+0xc54>
    6130:	00100713          	li	a4,1
    6134:	14ed0663          	beq	s10,a4,6280 <game_run+0xc44>
    6138:	000d8493          	mv	s1,s11
    613c:	b80786e3          	beqz	a5,5cc8 <game_run+0x68c>
    6140:	f8dff06f          	j	60cc <game_run+0xa90>
    6144:	00f767b3          	or	a5,a4,a5
    6148:	de0780e3          	beqz	a5,5f28 <game_run+0x8ec>
    614c:	00070663          	beqz	a4,6158 <game_run+0xb1c>
    6150:	008aa783          	lw	a5,8(s5)
    6154:	02f12a23          	sw	a5,52(sp)
    6158:	04812803          	lw	a6,72(sp)
    615c:	02812603          	lw	a2,40(sp)
    6160:	09c10793          	addi	a5,sp,156
    6164:	00f12023          	sw	a5,0(sp)
    6168:	00100893          	li	a7,1
    616c:	000d0793          	mv	a5,s10
    6170:	00098713          	mv	a4,s3
    6174:	000b0693          	mv	a3,s6
    6178:	cb0c8593          	addi	a1,s9,-848
    617c:	98c18513          	addi	a0,gp,-1652 # 7a54 <history>
    6180:	ed4fe0ef          	jal	ra,4854 <game_visual_apply>
    6184:	da0512e3          	bnez	a0,5f28 <game_run+0x8ec>
    6188:	09c12703          	lw	a4,156(sp)
    618c:	d8070ee3          	beqz	a4,5f28 <game_run+0x8ec>
    6190:	0f000793          	li	a5,240
    6194:	02fa07b3          	mul	a5,s4,a5
    6198:	02c12603          	lw	a2,44(sp)
    619c:	00200693          	li	a3,2
    61a0:	00f607b3          	add	a5,a2,a5
    61a4:	04e7a223          	sw	a4,68(a5) # 10044 <__global_pointer$+0x7f7c>
    61a8:	0a012703          	lw	a4,160(sp)
    61ac:	01a7a423          	sw	s10,8(a5)
    61b0:	04e7a423          	sw	a4,72(a5)
    61b4:	00dd1663          	bne	s10,a3,61c0 <game_run+0xb84>
    61b8:	008aa783          	lw	a5,8(s5)
    61bc:	02f12a23          	sw	a5,52(sp)
    61c0:	02812503          	lw	a0,40(sp)
    61c4:	00491793          	slli	a5,s2,0x4
    61c8:	00fb07b3          	add	a5,s6,a5
    61cc:	016d0713          	addi	a4,s10,22
    61d0:	00e79223          	sh	a4,4(a5)
    61d4:	00098613          	mv	a2,s3
    61d8:	000b0593          	mv	a1,s6
    61dc:	c3dfe0ef          	jal	ra,4e18 <work_size>
    61e0:	02a12823          	sw	a0,48(sp)
    61e4:	d45ff06f          	j	5f28 <game_run+0x8ec>
    61e8:	0184a823          	sw	s8,16(s1)
    61ec:	9d1ff06f          	j	5bbc <game_run+0x580>
    61f0:	10412a03          	lw	s4,260(sp)
    61f4:	001a7a13          	andi	s4,s4,1
    61f8:	ae1ff06f          	j	5cd8 <game_run+0x69c>
    61fc:	00000793          	li	a5,0
    6200:	00000713          	li	a4,0
    6204:	d05ff06f          	j	5f08 <game_run+0x8cc>
    6208:	02812583          	lw	a1,40(sp)
    620c:	00001937          	lui	s2,0x1
    6210:	000b0613          	mv	a2,s6
    6214:	00100713          	li	a4,1
    6218:	83090693          	addi	a3,s2,-2000 # 830 <CUSTOM2+0x7d5>
    621c:	cb0c8513          	addi	a0,s9,-848
    6220:	f5dfd0ef          	jal	ra,417c <game_export>
    6224:	00050613          	mv	a2,a0
    6228:	26054863          	bltz	a0,6498 <game_run+0xe5c>
    622c:	0f000793          	li	a5,240
    6230:	02fa07b3          	mul	a5,s4,a5
    6234:	034ad803          	lhu	a6,52(s5)
    6238:	00008337          	lui	t1,0x8
    623c:	8f030513          	addi	a0,t1,-1808 # 78f0 <hud>
    6240:	8f030313          	addi	t1,t1,-1808
    6244:	01032623          	sw	a6,12(t1)
    6248:	02c12303          	lw	t1,44(sp)
    624c:	044ad883          	lhu	a7,68(s5)
    6250:	87290693          	addi	a3,s2,-1934
    6254:	00100713          	li	a4,1
    6258:	00f307b3          	add	a5,t1,a5
    625c:	000b0593          	mv	a1,s6
    6260:	fff60913          	addi	s2,a2,-1
    6264:	0f07a423          	sw	a6,232(a5)
    6268:	0f17a623          	sw	a7,236(a5)
    626c:	d3cfd0ef          	jal	ra,37a8 <game_hud_export>
    6270:	00050993          	mv	s3,a0
    6274:	22054263          	bltz	a0,6498 <game_run+0xe5c>
    6278:	00000593          	li	a1,0
    627c:	bb5ff06f          	j	5e30 <game_run+0x7f4>
    6280:	0a091663          	bnez	s2,632c <game_run+0xcf0>
    6284:	00100493          	li	s1,1
    6288:	a40780e3          	beqz	a5,5cc8 <game_run+0x68c>
    628c:	e41ff06f          	j	60cc <game_run+0xa90>
    6290:	042ac703          	lbu	a4,66(s5)
    6294:	06412683          	lw	a3,100(sp)
    6298:	e8d71ce3          	bne	a4,a3,6130 <game_run+0xaf4>
    629c:	043ac483          	lbu	s1,67(s5)
    62a0:	06812703          	lw	a4,104(sp)
    62a4:	40e484b3          	sub	s1,s1,a4
    62a8:	009034b3          	snez	s1,s1
    62ac:	a01ff06f          	j	5cac <game_run+0x670>
    62b0:	08091063          	bnez	s2,6330 <game_run+0xcf4>
    62b4:	e0079ce3          	bnez	a5,60cc <game_run+0xa90>
    62b8:	e0048ae3          	beqz	s1,60cc <game_run+0xa90>
    62bc:	a0dff06f          	j	5cc8 <game_run+0x68c>
    62c0:	0ec12783          	lw	a5,236(sp)
    62c4:	0a079263          	bnez	a5,6368 <game_run+0xd2c>
    62c8:	10c12783          	lw	a5,268(sp)
    62cc:	08079e63          	bnez	a5,6368 <game_run+0xd2c>
    62d0:	1c0b8863          	beqz	s7,64a0 <game_run+0xe64>
    62d4:	98c18793          	addi	a5,gp,-1652 # 7a54 <history>
    62d8:	0087a783          	lw	a5,8(a5)
    62dc:	87a796e3          	bne	a5,s10,5b48 <game_run+0x50c>
    62e0:	040aa703          	lw	a4,64(s5)
    62e4:	000107b7          	lui	a5,0x10
    62e8:	86f770e3          	bgeu	a4,a5,5b48 <game_run+0x50c>
    62ec:	008aa783          	lw	a5,8(s5)
    62f0:	03412703          	lw	a4,52(sp)
    62f4:	84e78ae3          	beq	a5,a4,5b48 <game_run+0x50c>
    62f8:	04c12783          	lw	a5,76(sp)
    62fc:	40f484b3          	sub	s1,s1,a5
    6300:	05812783          	lw	a5,88(sp)
    6304:	8497e2e3          	bltu	a5,s1,5b48 <game_run+0x50c>
    6308:	10012583          	lw	a1,256(sp)
    630c:	05412603          	lw	a2,84(sp)
    6310:	97818513          	addi	a0,gp,-1672 # 7a40 <budget>
    6314:	ef9fb0ef          	jal	ra,220c <frame_budget_fits>
    6318:	820508e3          	beqz	a0,5b48 <game_run+0x50c>
    631c:	00100c13          	li	s8,1
    6320:	0d810513          	addi	a0,sp,216
    6324:	e39fe0ef          	jal	ra,515c <service_frame>
    6328:	df9ff06f          	j	6120 <game_run+0xae4>
    632c:	00090493          	mv	s1,s2
    6330:	98c18713          	addi	a4,gp,-1652 # 7a54 <history>
    6334:	00872683          	lw	a3,8(a4)
    6338:	00200713          	li	a4,2
    633c:	00e68a63          	beq	a3,a4,6350 <game_run+0xd14>
    6340:	00079463          	bnez	a5,6348 <game_run+0xd0c>
    6344:	980492e3          	bnez	s1,5cc8 <game_run+0x68c>
    6348:	000d8913          	mv	s2,s11
    634c:	d81ff06f          	j	60cc <game_run+0xa90>
    6350:	040aa683          	lw	a3,64(s5)
    6354:	00010737          	lui	a4,0x10
    6358:	fee6f4e3          	bgeu	a3,a4,6340 <game_run+0xd04>
    635c:	960786e3          	beqz	a5,5cc8 <game_run+0x68c>
    6360:	000d8913          	mv	s2,s11
    6364:	d69ff06f          	j	60cc <game_run+0xa90>
    6368:	00000c13          	li	s8,0
    636c:	fa0b8ae3          	beqz	s7,6320 <game_run+0xce4>
    6370:	fd8ff06f          	j	5b48 <game_run+0x50c>
    6374:	00caa703          	lw	a4,12(s5)
    6378:	c9dff06f          	j	6014 <game_run+0x9d8>
    637c:	07b12a23          	sw	s11,116(sp)
    6380:	03312c23          	sw	s3,56(sp)
    6384:	02812d83          	lw	s11,40(sp)
    6388:	900410e3          	bnez	s0,5c88 <game_run+0x64c>
    638c:	00100793          	li	a5,1
    6390:	12fd0063          	beq	s10,a5,64b0 <game_run+0xe74>
    6394:	00000c13          	li	s8,0
    6398:	00000b93          	li	s7,0
    639c:	f85ff06f          	j	6320 <game_run+0xce4>
    63a0:	98c18793          	addi	a5,gp,-1652 # 7a54 <history>
    63a4:	98c18693          	addi	a3,gp,-1652 # 7a54 <history>
    63a8:	0047a783          	lw	a5,4(a5) # 10004 <__global_pointer$+0x7f3c>
    63ac:	0006a683          	lw	a3,0(a3)
    63b0:	0047a783          	lw	a5,4(a5)
    63b4:	0046a683          	lw	a3,4(a3)
    63b8:	40d787b3          	sub	a5,a5,a3
    63bc:	10c79263          	bne	a5,a2,64c0 <game_run+0xe84>
    63c0:	02812503          	lw	a0,40(sp)
    63c4:	00098613          	mv	a2,s3
    63c8:	000b0593          	mv	a1,s6
    63cc:	06e12e23          	sw	a4,124(sp)
    63d0:	03012823          	sw	a6,48(sp)
    63d4:	04f12423          	sw	a5,72(sp)
    63d8:	a41fe0ef          	jal	ra,4e18 <work_size>
    63dc:	05012783          	lw	a5,80(sp)
    63e0:	03012803          	lw	a6,48(sp)
    63e4:	07c12703          	lw	a4,124(sp)
    63e8:	00050893          	mv	a7,a0
    63ec:	00179613          	slli	a2,a5,0x1
    63f0:	01f7d693          	srli	a3,a5,0x1f
    63f4:	00070593          	mv	a1,a4
    63f8:	00080513          	mv	a0,a6
    63fc:	03112823          	sw	a7,48(sp)
    6400:	60c000ef          	jal	ra,6a0c <__udivdi3>
    6404:	04812783          	lw	a5,72(sp)
    6408:	00050713          	mv	a4,a0
    640c:	00059663          	bnez	a1,6418 <game_run+0xddc>
    6410:	000106b7          	lui	a3,0x10
    6414:	00a6f463          	bgeu	a3,a0,641c <game_run+0xde0>
    6418:	00010737          	lui	a4,0x10
    641c:	04e12423          	sw	a4,72(sp)
    6420:	05412703          	lw	a4,84(sp)
    6424:	06c12683          	lw	a3,108(sp)
    6428:	02f707b3          	mul	a5,a4,a5
    642c:	00000713          	li	a4,0
    6430:	00d7b7b3          	sltu	a5,a5,a3
    6434:	0017c793          	xori	a5,a5,1
    6438:	ad1ff06f          	j	5f08 <game_run+0x8cc>
    643c:	00100793          	li	a5,1
    6440:	f6fd00e3          	beq	s10,a5,63a0 <game_run+0xd64>
    6444:	05012603          	lw	a2,80(sp)
    6448:	00000693          	li	a3,0
    644c:	00080513          	mv	a0,a6
    6450:	00070593          	mv	a1,a4
    6454:	5b8000ef          	jal	ra,6a0c <__udivdi3>
    6458:	00050793          	mv	a5,a0
    645c:	00059663          	bnez	a1,6468 <game_run+0xe2c>
    6460:	00010737          	lui	a4,0x10
    6464:	00a77463          	bgeu	a4,a0,646c <game_run+0xe30>
    6468:	000107b7          	lui	a5,0x10
    646c:	02812503          	lw	a0,40(sp)
    6470:	00098613          	mv	a2,s3
    6474:	000b0593          	mv	a1,s6
    6478:	04f12423          	sw	a5,72(sp)
    647c:	99dfe0ef          	jal	ra,4e18 <work_size>
    6480:	02a12823          	sw	a0,48(sp)
    6484:	a49ff06f          	j	5ecc <game_run+0x890>
    6488:	cb0c8593          	addi	a1,s9,-848
    648c:	98c18513          	addi	a0,gp,-1652 # 7a54 <history>
    6490:	b08fe0ef          	jal	ra,4798 <game_visual_capture>
    6494:	f80ff06f          	j	5c14 <game_run+0x5d8>
    6498:	00d00513          	li	a0,13
    649c:	c9dfe0ef          	jal	ra,5138 <stop>
    64a0:	0d810513          	addi	a0,sp,216
    64a4:	cb9fe0ef          	jal	ra,515c <service_frame>
    64a8:	00000c13          	li	s8,0
    64ac:	c75ff06f          	j	6120 <game_run+0xae4>
    64b0:	cb0c8593          	addi	a1,s9,-848
    64b4:	98c18513          	addi	a0,gp,-1652 # 7a54 <history>
    64b8:	ae0fe0ef          	jal	ra,4798 <game_visual_capture>
    64bc:	ed9ff06f          	j	6394 <game_run+0xd58>
    64c0:	05012603          	lw	a2,80(sp)
    64c4:	00000693          	li	a3,0
    64c8:	00080513          	mv	a0,a6
    64cc:	00070593          	mv	a1,a4
    64d0:	53c000ef          	jal	ra,6a0c <__udivdi3>
    64d4:	00050793          	mv	a5,a0
    64d8:	00059663          	bnez	a1,64e4 <game_run+0xea8>
    64dc:	00010737          	lui	a4,0x10
    64e0:	00a77463          	bgeu	a4,a0,64e8 <game_run+0xeac>
    64e4:	000107b7          	lui	a5,0x10
    64e8:	02812503          	lw	a0,40(sp)
    64ec:	00098613          	mv	a2,s3
    64f0:	000b0593          	mv	a1,s6
    64f4:	04f12423          	sw	a5,72(sp)
    64f8:	921fe0ef          	jal	ra,4e18 <work_size>
    64fc:	02a12823          	sw	a0,48(sp)
    6500:	000d0793          	mv	a5,s10
    6504:	f1dff06f          	j	6420 <game_run+0xde4>

00006508 <__divdi3>:
    6508:	00000813          	li	a6,0
    650c:	1205c863          	bltz	a1,663c <__divdi3+0x134>
    6510:	0006dc63          	bgez	a3,6528 <__divdi3+0x20>
    6514:	00c037b3          	snez	a5,a2
    6518:	40d006b3          	neg	a3,a3
    651c:	fff84813          	not	a6,a6
    6520:	40f686b3          	sub	a3,a3,a5
    6524:	40c00633          	neg	a2,a2
    6528:	00060893          	mv	a7,a2
    652c:	00050713          	mv	a4,a0
    6530:	00058313          	mv	t1,a1
    6534:	0e069c63          	bnez	a3,662c <__divdi3+0x124>
    6538:	16c5f863          	bgeu	a1,a2,66a8 <__divdi3+0x1a0>
    653c:	000107b7          	lui	a5,0x10
    6540:	22f66863          	bltu	a2,a5,6770 <__divdi3+0x268>
    6544:	010007b7          	lui	a5,0x1000
    6548:	00f637b3          	sltu	a5,a2,a5
    654c:	40f007b3          	neg	a5,a5
    6550:	ff87f793          	andi	a5,a5,-8
    6554:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe5318>
    6558:	00f65e33          	srl	t3,a2,a5
    655c:	00001697          	auipc	a3,0x1
    6560:	27868693          	addi	a3,a3,632 # 77d4 <__clz_tab>
    6564:	01c686b3          	add	a3,a3,t3
    6568:	0006c683          	lbu	a3,0(a3)
    656c:	02000e13          	li	t3,32
    6570:	00f687b3          	add	a5,a3,a5
    6574:	40fe06b3          	sub	a3,t3,a5
    6578:	00fe0c63          	beq	t3,a5,6590 <__divdi3+0x88>
    657c:	00d59333          	sll	t1,a1,a3
    6580:	00f557b3          	srl	a5,a0,a5
    6584:	00d618b3          	sll	a7,a2,a3
    6588:	0067e333          	or	t1,a5,t1
    658c:	00d51733          	sll	a4,a0,a3
    6590:	0108d613          	srli	a2,a7,0x10
    6594:	02c35533          	divu	a0,t1,a2
    6598:	01089693          	slli	a3,a7,0x10
    659c:	0106d693          	srli	a3,a3,0x10
    65a0:	01075793          	srli	a5,a4,0x10
    65a4:	02c37333          	remu	t1,t1,a2
    65a8:	02a685b3          	mul	a1,a3,a0
    65ac:	01031313          	slli	t1,t1,0x10
    65b0:	0067e7b3          	or	a5,a5,t1
    65b4:	00b7fc63          	bgeu	a5,a1,65cc <__divdi3+0xc4>
    65b8:	00f887b3          	add	a5,a7,a5
    65bc:	fff50313          	addi	t1,a0,-1
    65c0:	0117e463          	bltu	a5,a7,65c8 <__divdi3+0xc0>
    65c4:	42b7e863          	bltu	a5,a1,69f4 <__divdi3+0x4ec>
    65c8:	00030513          	mv	a0,t1
    65cc:	40b787b3          	sub	a5,a5,a1
    65d0:	02c7d5b3          	divu	a1,a5,a2
    65d4:	01071713          	slli	a4,a4,0x10
    65d8:	01075713          	srli	a4,a4,0x10
    65dc:	02c7f7b3          	remu	a5,a5,a2
    65e0:	02b686b3          	mul	a3,a3,a1
    65e4:	01079793          	slli	a5,a5,0x10
    65e8:	00f76733          	or	a4,a4,a5
    65ec:	00d77e63          	bgeu	a4,a3,6608 <__divdi3+0x100>
    65f0:	00e88733          	add	a4,a7,a4
    65f4:	fff58793          	addi	a5,a1,-1 # 7fffff <__freertos_irq_stack_top+0x7e52ff>
    65f8:	01176663          	bltu	a4,a7,6604 <__divdi3+0xfc>
    65fc:	ffe58593          	addi	a1,a1,-2
    6600:	00d76463          	bltu	a4,a3,6608 <__divdi3+0x100>
    6604:	00078593          	mv	a1,a5
    6608:	01051513          	slli	a0,a0,0x10
    660c:	00b56533          	or	a0,a0,a1
    6610:	00000593          	li	a1,0
    6614:	00080a63          	beqz	a6,6628 <__divdi3+0x120>
    6618:	00a037b3          	snez	a5,a0
    661c:	40b005b3          	neg	a1,a1
    6620:	40f585b3          	sub	a1,a1,a5
    6624:	40a00533          	neg	a0,a0
    6628:	00008067          	ret
    662c:	02d5f463          	bgeu	a1,a3,6654 <__divdi3+0x14c>
    6630:	00000593          	li	a1,0
    6634:	00000513          	li	a0,0
    6638:	fddff06f          	j	6614 <__divdi3+0x10c>
    663c:	00a037b3          	snez	a5,a0
    6640:	40b005b3          	neg	a1,a1
    6644:	40f585b3          	sub	a1,a1,a5
    6648:	40a00533          	neg	a0,a0
    664c:	fff00813          	li	a6,-1
    6650:	ec1ff06f          	j	6510 <__divdi3+0x8>
    6654:	000107b7          	lui	a5,0x10
    6658:	1ef6ea63          	bltu	a3,a5,684c <__divdi3+0x344>
    665c:	010007b7          	lui	a5,0x1000
    6660:	00f6b7b3          	sltu	a5,a3,a5
    6664:	40f007b3          	neg	a5,a5
    6668:	ff87f793          	andi	a5,a5,-8
    666c:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe5318>
    6670:	00f6d8b3          	srl	a7,a3,a5
    6674:	00001717          	auipc	a4,0x1
    6678:	16070713          	addi	a4,a4,352 # 77d4 <__clz_tab>
    667c:	01170733          	add	a4,a4,a7
    6680:	00074703          	lbu	a4,0(a4)
    6684:	02000313          	li	t1,32
    6688:	00f70733          	add	a4,a4,a5
    668c:	40e308b3          	sub	a7,t1,a4
    6690:	1ee31663          	bne	t1,a4,687c <__divdi3+0x374>
    6694:	32b6e463          	bltu	a3,a1,69bc <__divdi3+0x4b4>
    6698:	00c53533          	sltu	a0,a0,a2
    669c:	00154513          	xori	a0,a0,1
    66a0:	00000593          	li	a1,0
    66a4:	f71ff06f          	j	6614 <__divdi3+0x10c>
    66a8:	0c060c63          	beqz	a2,6780 <__divdi3+0x278>
    66ac:	000107b7          	lui	a5,0x10
    66b0:	2ef67c63          	bgeu	a2,a5,69a8 <__divdi3+0x4a0>
    66b4:	10063313          	sltiu	t1,a2,256
    66b8:	00134313          	xori	t1,t1,1
    66bc:	00331313          	slli	t1,t1,0x3
    66c0:	006656b3          	srl	a3,a2,t1
    66c4:	00001797          	auipc	a5,0x1
    66c8:	11078793          	addi	a5,a5,272 # 77d4 <__clz_tab>
    66cc:	00d787b3          	add	a5,a5,a3
    66d0:	0007c683          	lbu	a3,0(a5)
    66d4:	02000793          	li	a5,32
    66d8:	006686b3          	add	a3,a3,t1
    66dc:	40d78eb3          	sub	t4,a5,a3
    66e0:	0cd79463          	bne	a5,a3,67a8 <__divdi3+0x2a0>
    66e4:	40c586b3          	sub	a3,a1,a2
    66e8:	01065313          	srli	t1,a2,0x10
    66ec:	01061613          	slli	a2,a2,0x10
    66f0:	01065613          	srli	a2,a2,0x10
    66f4:	00100593          	li	a1,1
    66f8:	0266d533          	divu	a0,a3,t1
    66fc:	01075793          	srli	a5,a4,0x10
    6700:	0266f6b3          	remu	a3,a3,t1
    6704:	02c50e33          	mul	t3,a0,a2
    6708:	01069693          	slli	a3,a3,0x10
    670c:	00d7e7b3          	or	a5,a5,a3
    6710:	01c7fc63          	bgeu	a5,t3,6728 <__divdi3+0x220>
    6714:	00f887b3          	add	a5,a7,a5
    6718:	fff50693          	addi	a3,a0,-1
    671c:	0117e463          	bltu	a5,a7,6724 <__divdi3+0x21c>
    6720:	2dc7e463          	bltu	a5,t3,69e8 <__divdi3+0x4e0>
    6724:	00068513          	mv	a0,a3
    6728:	41c787b3          	sub	a5,a5,t3
    672c:	0267d6b3          	divu	a3,a5,t1
    6730:	01071713          	slli	a4,a4,0x10
    6734:	01075713          	srli	a4,a4,0x10
    6738:	0267f7b3          	remu	a5,a5,t1
    673c:	02c68633          	mul	a2,a3,a2
    6740:	01079793          	slli	a5,a5,0x10
    6744:	00f76733          	or	a4,a4,a5
    6748:	00c77e63          	bgeu	a4,a2,6764 <__divdi3+0x25c>
    674c:	00e88733          	add	a4,a7,a4
    6750:	fff68793          	addi	a5,a3,-1
    6754:	01176663          	bltu	a4,a7,6760 <__divdi3+0x258>
    6758:	ffe68693          	addi	a3,a3,-2
    675c:	00c76463          	bltu	a4,a2,6764 <__divdi3+0x25c>
    6760:	00078693          	mv	a3,a5
    6764:	01051513          	slli	a0,a0,0x10
    6768:	00d56533          	or	a0,a0,a3
    676c:	ea9ff06f          	j	6614 <__divdi3+0x10c>
    6770:	10063793          	sltiu	a5,a2,256
    6774:	0017c793          	xori	a5,a5,1
    6778:	00379793          	slli	a5,a5,0x3
    677c:	dddff06f          	j	6558 <__divdi3+0x50>
    6780:	00000693          	li	a3,0
    6784:	00001797          	auipc	a5,0x1
    6788:	05078793          	addi	a5,a5,80 # 77d4 <__clz_tab>
    678c:	00d787b3          	add	a5,a5,a3
    6790:	0007c683          	lbu	a3,0(a5)
    6794:	00000313          	li	t1,0
    6798:	02000793          	li	a5,32
    679c:	006686b3          	add	a3,a3,t1
    67a0:	40d78eb3          	sub	t4,a5,a3
    67a4:	f4d780e3          	beq	a5,a3,66e4 <__divdi3+0x1dc>
    67a8:	01d618b3          	sll	a7,a2,t4
    67ac:	00d5de33          	srl	t3,a1,a3
    67b0:	0108d313          	srli	t1,a7,0x10
    67b4:	026e57b3          	divu	a5,t3,t1
    67b8:	01089613          	slli	a2,a7,0x10
    67bc:	01065613          	srli	a2,a2,0x10
    67c0:	00d556b3          	srl	a3,a0,a3
    67c4:	01d51733          	sll	a4,a0,t4
    67c8:	01d595b3          	sll	a1,a1,t4
    67cc:	00b6e6b3          	or	a3,a3,a1
    67d0:	0106d593          	srli	a1,a3,0x10
    67d4:	026e7e33          	remu	t3,t3,t1
    67d8:	02f60533          	mul	a0,a2,a5
    67dc:	010e1e13          	slli	t3,t3,0x10
    67e0:	01c5e5b3          	or	a1,a1,t3
    67e4:	00a5fe63          	bgeu	a1,a0,6800 <__divdi3+0x2f8>
    67e8:	00b885b3          	add	a1,a7,a1
    67ec:	fff78e13          	addi	t3,a5,-1
    67f0:	1f15e463          	bltu	a1,a7,69d8 <__divdi3+0x4d0>
    67f4:	1ea5f263          	bgeu	a1,a0,69d8 <__divdi3+0x4d0>
    67f8:	ffe78793          	addi	a5,a5,-2
    67fc:	011585b3          	add	a1,a1,a7
    6800:	40a585b3          	sub	a1,a1,a0
    6804:	0265d533          	divu	a0,a1,t1
    6808:	01069693          	slli	a3,a3,0x10
    680c:	0106d693          	srli	a3,a3,0x10
    6810:	0265f5b3          	remu	a1,a1,t1
    6814:	02a60e33          	mul	t3,a2,a0
    6818:	01059593          	slli	a1,a1,0x10
    681c:	00b6e6b3          	or	a3,a3,a1
    6820:	01c6fe63          	bgeu	a3,t3,683c <__divdi3+0x334>
    6824:	00d886b3          	add	a3,a7,a3
    6828:	fff50593          	addi	a1,a0,-1
    682c:	1916ee63          	bltu	a3,a7,69c8 <__divdi3+0x4c0>
    6830:	19c6fc63          	bgeu	a3,t3,69c8 <__divdi3+0x4c0>
    6834:	ffe50513          	addi	a0,a0,-2
    6838:	011686b3          	add	a3,a3,a7
    683c:	01079593          	slli	a1,a5,0x10
    6840:	41c686b3          	sub	a3,a3,t3
    6844:	00a5e5b3          	or	a1,a1,a0
    6848:	eb1ff06f          	j	66f8 <__divdi3+0x1f0>
    684c:	1006b793          	sltiu	a5,a3,256
    6850:	0017c793          	xori	a5,a5,1
    6854:	00379793          	slli	a5,a5,0x3
    6858:	00f6d8b3          	srl	a7,a3,a5
    685c:	00001717          	auipc	a4,0x1
    6860:	f7870713          	addi	a4,a4,-136 # 77d4 <__clz_tab>
    6864:	01170733          	add	a4,a4,a7
    6868:	00074703          	lbu	a4,0(a4)
    686c:	02000313          	li	t1,32
    6870:	00f70733          	add	a4,a4,a5
    6874:	40e308b3          	sub	a7,t1,a4
    6878:	e0e30ee3          	beq	t1,a4,6694 <__divdi3+0x18c>
    687c:	00e65eb3          	srl	t4,a2,a4
    6880:	011696b3          	sll	a3,a3,a7
    6884:	00deeeb3          	or	t4,t4,a3
    6888:	00e5d333          	srl	t1,a1,a4
    688c:	010edf13          	srli	t5,t4,0x10
    6890:	03e357b3          	divu	a5,t1,t5
    6894:	010e9e13          	slli	t3,t4,0x10
    6898:	011595b3          	sll	a1,a1,a7
    689c:	010e5e13          	srli	t3,t3,0x10
    68a0:	00e55733          	srl	a4,a0,a4
    68a4:	00b76733          	or	a4,a4,a1
    68a8:	01075693          	srli	a3,a4,0x10
    68ac:	01161633          	sll	a2,a2,a7
    68b0:	03e37333          	remu	t1,t1,t5
    68b4:	02fe05b3          	mul	a1,t3,a5
    68b8:	01031313          	slli	t1,t1,0x10
    68bc:	0066e6b3          	or	a3,a3,t1
    68c0:	00b6fe63          	bgeu	a3,a1,68dc <__divdi3+0x3d4>
    68c4:	00de86b3          	add	a3,t4,a3
    68c8:	fff78313          	addi	t1,a5,-1
    68cc:	11d6ea63          	bltu	a3,t4,69e0 <__divdi3+0x4d8>
    68d0:	10b6f863          	bgeu	a3,a1,69e0 <__divdi3+0x4d8>
    68d4:	ffe78793          	addi	a5,a5,-2
    68d8:	01d686b3          	add	a3,a3,t4
    68dc:	40b686b3          	sub	a3,a3,a1
    68e0:	03e6d5b3          	divu	a1,a3,t5
    68e4:	01071713          	slli	a4,a4,0x10
    68e8:	01075713          	srli	a4,a4,0x10
    68ec:	03e6f6b3          	remu	a3,a3,t5
    68f0:	02be0333          	mul	t1,t3,a1
    68f4:	01069693          	slli	a3,a3,0x10
    68f8:	00d76733          	or	a4,a4,a3
    68fc:	00677e63          	bgeu	a4,t1,6918 <__divdi3+0x410>
    6900:	00ee8733          	add	a4,t4,a4
    6904:	fff58693          	addi	a3,a1,-1
    6908:	0dd76463          	bltu	a4,t4,69d0 <__divdi3+0x4c8>
    690c:	0c677263          	bgeu	a4,t1,69d0 <__divdi3+0x4c8>
    6910:	ffe58593          	addi	a1,a1,-2
    6914:	01d70733          	add	a4,a4,t4
    6918:	01079793          	slli	a5,a5,0x10
    691c:	00010f37          	lui	t5,0x10
    6920:	00b7e7b3          	or	a5,a5,a1
    6924:	ffff0693          	addi	a3,t5,-1 # ffff <__global_pointer$+0x7f37>
    6928:	00d7f5b3          	and	a1,a5,a3
    692c:	0107de13          	srli	t3,a5,0x10
    6930:	00d676b3          	and	a3,a2,a3
    6934:	01065613          	srli	a2,a2,0x10
    6938:	02d58eb3          	mul	t4,a1,a3
    693c:	40670733          	sub	a4,a4,t1
    6940:	02de06b3          	mul	a3,t3,a3
    6944:	010ed313          	srli	t1,t4,0x10
    6948:	02c585b3          	mul	a1,a1,a2
    694c:	00d585b3          	add	a1,a1,a3
    6950:	00b305b3          	add	a1,t1,a1
    6954:	02ce0e33          	mul	t3,t3,a2
    6958:	00d5f463          	bgeu	a1,a3,6960 <__divdi3+0x458>
    695c:	01ee0e33          	add	t3,t3,t5
    6960:	0105d693          	srli	a3,a1,0x10
    6964:	01c686b3          	add	a3,a3,t3
    6968:	02d76a63          	bltu	a4,a3,699c <__divdi3+0x494>
    696c:	00d70863          	beq	a4,a3,697c <__divdi3+0x474>
    6970:	00078513          	mv	a0,a5
    6974:	00000593          	li	a1,0
    6978:	c9dff06f          	j	6614 <__divdi3+0x10c>
    697c:	000106b7          	lui	a3,0x10
    6980:	fff68693          	addi	a3,a3,-1 # ffff <__global_pointer$+0x7f37>
    6984:	00d5f733          	and	a4,a1,a3
    6988:	01071713          	slli	a4,a4,0x10
    698c:	00defeb3          	and	t4,t4,a3
    6990:	01151533          	sll	a0,a0,a7
    6994:	01d70733          	add	a4,a4,t4
    6998:	fce57ce3          	bgeu	a0,a4,6970 <__divdi3+0x468>
    699c:	fff78513          	addi	a0,a5,-1
    69a0:	00000593          	li	a1,0
    69a4:	c71ff06f          	j	6614 <__divdi3+0x10c>
    69a8:	010007b7          	lui	a5,0x1000
    69ac:	04f67a63          	bgeu	a2,a5,6a00 <__divdi3+0x4f8>
    69b0:	01065693          	srli	a3,a2,0x10
    69b4:	01000313          	li	t1,16
    69b8:	d0dff06f          	j	66c4 <__divdi3+0x1bc>
    69bc:	00000593          	li	a1,0
    69c0:	00100513          	li	a0,1
    69c4:	c51ff06f          	j	6614 <__divdi3+0x10c>
    69c8:	00058513          	mv	a0,a1
    69cc:	e71ff06f          	j	683c <__divdi3+0x334>
    69d0:	00068593          	mv	a1,a3
    69d4:	f45ff06f          	j	6918 <__divdi3+0x410>
    69d8:	000e0793          	mv	a5,t3
    69dc:	e25ff06f          	j	6800 <__divdi3+0x2f8>
    69e0:	00030793          	mv	a5,t1
    69e4:	ef9ff06f          	j	68dc <__divdi3+0x3d4>
    69e8:	ffe50513          	addi	a0,a0,-2
    69ec:	011787b3          	add	a5,a5,a7
    69f0:	d39ff06f          	j	6728 <__divdi3+0x220>
    69f4:	ffe50513          	addi	a0,a0,-2
    69f8:	011787b3          	add	a5,a5,a7
    69fc:	bd1ff06f          	j	65cc <__divdi3+0xc4>
    6a00:	01865693          	srli	a3,a2,0x18
    6a04:	01800313          	li	t1,24
    6a08:	cbdff06f          	j	66c4 <__divdi3+0x1bc>

00006a0c <__udivdi3>:
    6a0c:	00060813          	mv	a6,a2
    6a10:	00050893          	mv	a7,a0
    6a14:	00058713          	mv	a4,a1
    6a18:	0e069263          	bnez	a3,6afc <__udivdi3+0xf0>
    6a1c:	14c5f263          	bgeu	a1,a2,6b60 <__udivdi3+0x154>
    6a20:	000107b7          	lui	a5,0x10
    6a24:	20f66263          	bltu	a2,a5,6c28 <__udivdi3+0x21c>
    6a28:	010007b7          	lui	a5,0x1000
    6a2c:	00f637b3          	sltu	a5,a2,a5
    6a30:	40f007b3          	neg	a5,a5
    6a34:	ff87f793          	andi	a5,a5,-8
    6a38:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe5318>
    6a3c:	00f65333          	srl	t1,a2,a5
    6a40:	00001697          	auipc	a3,0x1
    6a44:	d9468693          	addi	a3,a3,-620 # 77d4 <__clz_tab>
    6a48:	006686b3          	add	a3,a3,t1
    6a4c:	0006c683          	lbu	a3,0(a3)
    6a50:	02000313          	li	t1,32
    6a54:	00f687b3          	add	a5,a3,a5
    6a58:	40f306b3          	sub	a3,t1,a5
    6a5c:	00f30c63          	beq	t1,a5,6a74 <__udivdi3+0x68>
    6a60:	00d59733          	sll	a4,a1,a3
    6a64:	00f557b3          	srl	a5,a0,a5
    6a68:	00d61833          	sll	a6,a2,a3
    6a6c:	00e7e733          	or	a4,a5,a4
    6a70:	00d518b3          	sll	a7,a0,a3
    6a74:	01085613          	srli	a2,a6,0x10
    6a78:	02c75533          	divu	a0,a4,a2
    6a7c:	01081693          	slli	a3,a6,0x10
    6a80:	0106d693          	srli	a3,a3,0x10
    6a84:	0108d793          	srli	a5,a7,0x10
    6a88:	02c77733          	remu	a4,a4,a2
    6a8c:	02a685b3          	mul	a1,a3,a0
    6a90:	01071713          	slli	a4,a4,0x10
    6a94:	00e7e7b3          	or	a5,a5,a4
    6a98:	00b7fc63          	bgeu	a5,a1,6ab0 <__udivdi3+0xa4>
    6a9c:	00f807b3          	add	a5,a6,a5
    6aa0:	fff50713          	addi	a4,a0,-1
    6aa4:	0107e463          	bltu	a5,a6,6aac <__udivdi3+0xa0>
    6aa8:	40b7e263          	bltu	a5,a1,6eac <__udivdi3+0x4a0>
    6aac:	00070513          	mv	a0,a4
    6ab0:	40b787b3          	sub	a5,a5,a1
    6ab4:	02c7d733          	divu	a4,a5,a2
    6ab8:	01089893          	slli	a7,a7,0x10
    6abc:	0108d893          	srli	a7,a7,0x10
    6ac0:	02c7f7b3          	remu	a5,a5,a2
    6ac4:	02e686b3          	mul	a3,a3,a4
    6ac8:	01079793          	slli	a5,a5,0x10
    6acc:	00f8e8b3          	or	a7,a7,a5
    6ad0:	00d8fe63          	bgeu	a7,a3,6aec <__udivdi3+0xe0>
    6ad4:	011808b3          	add	a7,a6,a7
    6ad8:	fff70793          	addi	a5,a4,-1
    6adc:	0108e663          	bltu	a7,a6,6ae8 <__udivdi3+0xdc>
    6ae0:	ffe70713          	addi	a4,a4,-2
    6ae4:	00d8e463          	bltu	a7,a3,6aec <__udivdi3+0xe0>
    6ae8:	00078713          	mv	a4,a5
    6aec:	01051513          	slli	a0,a0,0x10
    6af0:	00e56533          	or	a0,a0,a4
    6af4:	00000593          	li	a1,0
    6af8:	00008067          	ret
    6afc:	00d5f863          	bgeu	a1,a3,6b0c <__udivdi3+0x100>
    6b00:	00000593          	li	a1,0
    6b04:	00000513          	li	a0,0
    6b08:	00008067          	ret
    6b0c:	000107b7          	lui	a5,0x10
    6b10:	1ef6ea63          	bltu	a3,a5,6d04 <__udivdi3+0x2f8>
    6b14:	010007b7          	lui	a5,0x1000
    6b18:	00f6b7b3          	sltu	a5,a3,a5
    6b1c:	40f007b3          	neg	a5,a5
    6b20:	ff87f793          	andi	a5,a5,-8
    6b24:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe5318>
    6b28:	00f6d833          	srl	a6,a3,a5
    6b2c:	00001717          	auipc	a4,0x1
    6b30:	ca870713          	addi	a4,a4,-856 # 77d4 <__clz_tab>
    6b34:	01070733          	add	a4,a4,a6
    6b38:	00074703          	lbu	a4,0(a4)
    6b3c:	02000893          	li	a7,32
    6b40:	00f70733          	add	a4,a4,a5
    6b44:	40e88833          	sub	a6,a7,a4
    6b48:	1ee89663          	bne	a7,a4,6d34 <__udivdi3+0x328>
    6b4c:	32b6e463          	bltu	a3,a1,6e74 <__udivdi3+0x468>
    6b50:	00c53533          	sltu	a0,a0,a2
    6b54:	00154513          	xori	a0,a0,1
    6b58:	00000593          	li	a1,0
    6b5c:	00008067          	ret
    6b60:	0c060c63          	beqz	a2,6c38 <__udivdi3+0x22c>
    6b64:	000107b7          	lui	a5,0x10
    6b68:	2ef67c63          	bgeu	a2,a5,6e60 <__udivdi3+0x454>
    6b6c:	10063713          	sltiu	a4,a2,256
    6b70:	00174713          	xori	a4,a4,1
    6b74:	00371713          	slli	a4,a4,0x3
    6b78:	00e656b3          	srl	a3,a2,a4
    6b7c:	00001797          	auipc	a5,0x1
    6b80:	c5878793          	addi	a5,a5,-936 # 77d4 <__clz_tab>
    6b84:	00d787b3          	add	a5,a5,a3
    6b88:	0007c783          	lbu	a5,0(a5)
    6b8c:	02000693          	li	a3,32
    6b90:	00e787b3          	add	a5,a5,a4
    6b94:	40f68eb3          	sub	t4,a3,a5
    6b98:	0cf69463          	bne	a3,a5,6c60 <__udivdi3+0x254>
    6b9c:	40c587b3          	sub	a5,a1,a2
    6ba0:	01065693          	srli	a3,a2,0x10
    6ba4:	01061613          	slli	a2,a2,0x10
    6ba8:	01065613          	srli	a2,a2,0x10
    6bac:	00100593          	li	a1,1
    6bb0:	02d7d533          	divu	a0,a5,a3
    6bb4:	0108d713          	srli	a4,a7,0x10
    6bb8:	02d7f7b3          	remu	a5,a5,a3
    6bbc:	02c50333          	mul	t1,a0,a2
    6bc0:	01079793          	slli	a5,a5,0x10
    6bc4:	00f767b3          	or	a5,a4,a5
    6bc8:	0067fc63          	bgeu	a5,t1,6be0 <__udivdi3+0x1d4>
    6bcc:	00f807b3          	add	a5,a6,a5
    6bd0:	fff50713          	addi	a4,a0,-1
    6bd4:	0107e463          	bltu	a5,a6,6bdc <__udivdi3+0x1d0>
    6bd8:	2c67e463          	bltu	a5,t1,6ea0 <__udivdi3+0x494>
    6bdc:	00070513          	mv	a0,a4
    6be0:	406787b3          	sub	a5,a5,t1
    6be4:	02d7d733          	divu	a4,a5,a3
    6be8:	01089893          	slli	a7,a7,0x10
    6bec:	0108d893          	srli	a7,a7,0x10
    6bf0:	02d7f7b3          	remu	a5,a5,a3
    6bf4:	02c70633          	mul	a2,a4,a2
    6bf8:	01079793          	slli	a5,a5,0x10
    6bfc:	00f8e8b3          	or	a7,a7,a5
    6c00:	00c8fe63          	bgeu	a7,a2,6c1c <__udivdi3+0x210>
    6c04:	011808b3          	add	a7,a6,a7
    6c08:	fff70793          	addi	a5,a4,-1
    6c0c:	0108e663          	bltu	a7,a6,6c18 <__udivdi3+0x20c>
    6c10:	ffe70713          	addi	a4,a4,-2
    6c14:	00c8e463          	bltu	a7,a2,6c1c <__udivdi3+0x210>
    6c18:	00078713          	mv	a4,a5
    6c1c:	01051513          	slli	a0,a0,0x10
    6c20:	00e56533          	or	a0,a0,a4
    6c24:	00008067          	ret
    6c28:	10063793          	sltiu	a5,a2,256
    6c2c:	0017c793          	xori	a5,a5,1
    6c30:	00379793          	slli	a5,a5,0x3
    6c34:	e09ff06f          	j	6a3c <__udivdi3+0x30>
    6c38:	00000693          	li	a3,0
    6c3c:	00001797          	auipc	a5,0x1
    6c40:	b9878793          	addi	a5,a5,-1128 # 77d4 <__clz_tab>
    6c44:	00d787b3          	add	a5,a5,a3
    6c48:	0007c783          	lbu	a5,0(a5)
    6c4c:	00000713          	li	a4,0
    6c50:	02000693          	li	a3,32
    6c54:	00e787b3          	add	a5,a5,a4
    6c58:	40f68eb3          	sub	t4,a3,a5
    6c5c:	f4f680e3          	beq	a3,a5,6b9c <__udivdi3+0x190>
    6c60:	01d61833          	sll	a6,a2,t4
    6c64:	00f5d333          	srl	t1,a1,a5
    6c68:	01085693          	srli	a3,a6,0x10
    6c6c:	02d35e33          	divu	t3,t1,a3
    6c70:	01081613          	slli	a2,a6,0x10
    6c74:	01d595b3          	sll	a1,a1,t4
    6c78:	01065613          	srli	a2,a2,0x10
    6c7c:	00f557b3          	srl	a5,a0,a5
    6c80:	00b7e7b3          	or	a5,a5,a1
    6c84:	0107d713          	srli	a4,a5,0x10
    6c88:	01d518b3          	sll	a7,a0,t4
    6c8c:	02d37333          	remu	t1,t1,a3
    6c90:	03c605b3          	mul	a1,a2,t3
    6c94:	01031313          	slli	t1,t1,0x10
    6c98:	00676733          	or	a4,a4,t1
    6c9c:	00b77e63          	bgeu	a4,a1,6cb8 <__udivdi3+0x2ac>
    6ca0:	00e80733          	add	a4,a6,a4
    6ca4:	fffe0513          	addi	a0,t3,-1
    6ca8:	1f076463          	bltu	a4,a6,6e90 <__udivdi3+0x484>
    6cac:	1eb77263          	bgeu	a4,a1,6e90 <__udivdi3+0x484>
    6cb0:	ffee0e13          	addi	t3,t3,-2
    6cb4:	01070733          	add	a4,a4,a6
    6cb8:	40b70733          	sub	a4,a4,a1
    6cbc:	02d75533          	divu	a0,a4,a3
    6cc0:	01079793          	slli	a5,a5,0x10
    6cc4:	0107d793          	srli	a5,a5,0x10
    6cc8:	02d77733          	remu	a4,a4,a3
    6ccc:	02a60333          	mul	t1,a2,a0
    6cd0:	01071713          	slli	a4,a4,0x10
    6cd4:	00e7e7b3          	or	a5,a5,a4
    6cd8:	0067fe63          	bgeu	a5,t1,6cf4 <__udivdi3+0x2e8>
    6cdc:	00f807b3          	add	a5,a6,a5
    6ce0:	fff50713          	addi	a4,a0,-1
    6ce4:	1907ee63          	bltu	a5,a6,6e80 <__udivdi3+0x474>
    6ce8:	1867fc63          	bgeu	a5,t1,6e80 <__udivdi3+0x474>
    6cec:	ffe50513          	addi	a0,a0,-2
    6cf0:	010787b3          	add	a5,a5,a6
    6cf4:	010e1593          	slli	a1,t3,0x10
    6cf8:	406787b3          	sub	a5,a5,t1
    6cfc:	00a5e5b3          	or	a1,a1,a0
    6d00:	eb1ff06f          	j	6bb0 <__udivdi3+0x1a4>
    6d04:	1006b793          	sltiu	a5,a3,256
    6d08:	0017c793          	xori	a5,a5,1
    6d0c:	00379793          	slli	a5,a5,0x3
    6d10:	00f6d833          	srl	a6,a3,a5
    6d14:	00001717          	auipc	a4,0x1
    6d18:	ac070713          	addi	a4,a4,-1344 # 77d4 <__clz_tab>
    6d1c:	01070733          	add	a4,a4,a6
    6d20:	00074703          	lbu	a4,0(a4)
    6d24:	02000893          	li	a7,32
    6d28:	00f70733          	add	a4,a4,a5
    6d2c:	40e88833          	sub	a6,a7,a4
    6d30:	e0e88ee3          	beq	a7,a4,6b4c <__udivdi3+0x140>
    6d34:	00e65e33          	srl	t3,a2,a4
    6d38:	010696b3          	sll	a3,a3,a6
    6d3c:	00de6e33          	or	t3,t3,a3
    6d40:	00e5d8b3          	srl	a7,a1,a4
    6d44:	010e5e93          	srli	t4,t3,0x10
    6d48:	03d8d7b3          	divu	a5,a7,t4
    6d4c:	010e1313          	slli	t1,t3,0x10
    6d50:	010595b3          	sll	a1,a1,a6
    6d54:	01035313          	srli	t1,t1,0x10
    6d58:	00e55733          	srl	a4,a0,a4
    6d5c:	00b76733          	or	a4,a4,a1
    6d60:	01075693          	srli	a3,a4,0x10
    6d64:	01061633          	sll	a2,a2,a6
    6d68:	03d8f8b3          	remu	a7,a7,t4
    6d6c:	02f305b3          	mul	a1,t1,a5
    6d70:	01089893          	slli	a7,a7,0x10
    6d74:	0116e6b3          	or	a3,a3,a7
    6d78:	00b6fe63          	bgeu	a3,a1,6d94 <__udivdi3+0x388>
    6d7c:	00de06b3          	add	a3,t3,a3
    6d80:	fff78893          	addi	a7,a5,-1
    6d84:	11c6ea63          	bltu	a3,t3,6e98 <__udivdi3+0x48c>
    6d88:	10b6f863          	bgeu	a3,a1,6e98 <__udivdi3+0x48c>
    6d8c:	ffe78793          	addi	a5,a5,-2
    6d90:	01c686b3          	add	a3,a3,t3
    6d94:	40b686b3          	sub	a3,a3,a1
    6d98:	03d6d5b3          	divu	a1,a3,t4
    6d9c:	01071713          	slli	a4,a4,0x10
    6da0:	01075713          	srli	a4,a4,0x10
    6da4:	03d6f6b3          	remu	a3,a3,t4
    6da8:	02b308b3          	mul	a7,t1,a1
    6dac:	01069693          	slli	a3,a3,0x10
    6db0:	00d76733          	or	a4,a4,a3
    6db4:	01177e63          	bgeu	a4,a7,6dd0 <__udivdi3+0x3c4>
    6db8:	00ee0733          	add	a4,t3,a4
    6dbc:	fff58693          	addi	a3,a1,-1
    6dc0:	0dc76463          	bltu	a4,t3,6e88 <__udivdi3+0x47c>
    6dc4:	0d177263          	bgeu	a4,a7,6e88 <__udivdi3+0x47c>
    6dc8:	ffe58593          	addi	a1,a1,-2
    6dcc:	01c70733          	add	a4,a4,t3
    6dd0:	01079793          	slli	a5,a5,0x10
    6dd4:	00010eb7          	lui	t4,0x10
    6dd8:	00b7e7b3          	or	a5,a5,a1
    6ddc:	fffe8693          	addi	a3,t4,-1 # ffff <__global_pointer$+0x7f37>
    6de0:	00d7f5b3          	and	a1,a5,a3
    6de4:	0107d313          	srli	t1,a5,0x10
    6de8:	00d676b3          	and	a3,a2,a3
    6dec:	01065613          	srli	a2,a2,0x10
    6df0:	02d58e33          	mul	t3,a1,a3
    6df4:	41170733          	sub	a4,a4,a7
    6df8:	02d306b3          	mul	a3,t1,a3
    6dfc:	010e5893          	srli	a7,t3,0x10
    6e00:	02c585b3          	mul	a1,a1,a2
    6e04:	00d585b3          	add	a1,a1,a3
    6e08:	00b885b3          	add	a1,a7,a1
    6e0c:	02c30333          	mul	t1,t1,a2
    6e10:	00d5f463          	bgeu	a1,a3,6e18 <__udivdi3+0x40c>
    6e14:	01d30333          	add	t1,t1,t4
    6e18:	0105d693          	srli	a3,a1,0x10
    6e1c:	006686b3          	add	a3,a3,t1
    6e20:	02d76a63          	bltu	a4,a3,6e54 <__udivdi3+0x448>
    6e24:	00d70863          	beq	a4,a3,6e34 <__udivdi3+0x428>
    6e28:	00078513          	mv	a0,a5
    6e2c:	00000593          	li	a1,0
    6e30:	00008067          	ret
    6e34:	000106b7          	lui	a3,0x10
    6e38:	fff68693          	addi	a3,a3,-1 # ffff <__global_pointer$+0x7f37>
    6e3c:	00d5f733          	and	a4,a1,a3
    6e40:	01071713          	slli	a4,a4,0x10
    6e44:	00de7e33          	and	t3,t3,a3
    6e48:	01051533          	sll	a0,a0,a6
    6e4c:	01c70733          	add	a4,a4,t3
    6e50:	fce57ce3          	bgeu	a0,a4,6e28 <__udivdi3+0x41c>
    6e54:	fff78513          	addi	a0,a5,-1
    6e58:	00000593          	li	a1,0
    6e5c:	00008067          	ret
    6e60:	010007b7          	lui	a5,0x1000
    6e64:	04f67a63          	bgeu	a2,a5,6eb8 <__udivdi3+0x4ac>
    6e68:	01065693          	srli	a3,a2,0x10
    6e6c:	01000713          	li	a4,16
    6e70:	d0dff06f          	j	6b7c <__udivdi3+0x170>
    6e74:	00000593          	li	a1,0
    6e78:	00100513          	li	a0,1
    6e7c:	00008067          	ret
    6e80:	00070513          	mv	a0,a4
    6e84:	e71ff06f          	j	6cf4 <__udivdi3+0x2e8>
    6e88:	00068593          	mv	a1,a3
    6e8c:	f45ff06f          	j	6dd0 <__udivdi3+0x3c4>
    6e90:	00050e13          	mv	t3,a0
    6e94:	e25ff06f          	j	6cb8 <__udivdi3+0x2ac>
    6e98:	00088793          	mv	a5,a7
    6e9c:	ef9ff06f          	j	6d94 <__udivdi3+0x388>
    6ea0:	ffe50513          	addi	a0,a0,-2
    6ea4:	010787b3          	add	a5,a5,a6
    6ea8:	d39ff06f          	j	6be0 <__udivdi3+0x1d4>
    6eac:	ffe50513          	addi	a0,a0,-2
    6eb0:	010787b3          	add	a5,a5,a6
    6eb4:	bfdff06f          	j	6ab0 <__udivdi3+0xa4>
    6eb8:	01865693          	srli	a3,a2,0x18
    6ebc:	01800713          	li	a4,24
    6ec0:	cbdff06f          	j	6b7c <__udivdi3+0x170>

00006ec4 <__umoddi3>:
    6ec4:	00060813          	mv	a6,a2
    6ec8:	00050893          	mv	a7,a0
    6ecc:	00058313          	mv	t1,a1
    6ed0:	00058713          	mv	a4,a1
    6ed4:	0c069a63          	bnez	a3,6fa8 <__umoddi3+0xe4>
    6ed8:	12c5fe63          	bgeu	a1,a2,7014 <__umoddi3+0x150>
    6edc:	000107b7          	lui	a5,0x10
    6ee0:	1ef66063          	bltu	a2,a5,70c0 <__umoddi3+0x1fc>
    6ee4:	010007b7          	lui	a5,0x1000
    6ee8:	00f637b3          	sltu	a5,a2,a5
    6eec:	40f007b3          	neg	a5,a5
    6ef0:	ff87f793          	andi	a5,a5,-8
    6ef4:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe5318>
    6ef8:	00f65333          	srl	t1,a2,a5
    6efc:	00001697          	auipc	a3,0x1
    6f00:	8d868693          	addi	a3,a3,-1832 # 77d4 <__clz_tab>
    6f04:	006686b3          	add	a3,a3,t1
    6f08:	0006c683          	lbu	a3,0(a3)
    6f0c:	02000313          	li	t1,32
    6f10:	00f687b3          	add	a5,a3,a5
    6f14:	40f306b3          	sub	a3,t1,a5
    6f18:	00f30c63          	beq	t1,a5,6f30 <__umoddi3+0x6c>
    6f1c:	00d59733          	sll	a4,a1,a3
    6f20:	00f557b3          	srl	a5,a0,a5
    6f24:	00d61833          	sll	a6,a2,a3
    6f28:	00e7e733          	or	a4,a5,a4
    6f2c:	00d518b3          	sll	a7,a0,a3
    6f30:	01085593          	srli	a1,a6,0x10
    6f34:	02b75633          	divu	a2,a4,a1
    6f38:	01081313          	slli	t1,a6,0x10
    6f3c:	01035313          	srli	t1,t1,0x10
    6f40:	0108d793          	srli	a5,a7,0x10
    6f44:	02b77733          	remu	a4,a4,a1
    6f48:	02660633          	mul	a2,a2,t1
    6f4c:	01071713          	slli	a4,a4,0x10
    6f50:	00e7e7b3          	or	a5,a5,a4
    6f54:	00c7f863          	bgeu	a5,a2,6f64 <__umoddi3+0xa0>
    6f58:	00f807b3          	add	a5,a6,a5
    6f5c:	0107e463          	bltu	a5,a6,6f64 <__umoddi3+0xa0>
    6f60:	3cc7e463          	bltu	a5,a2,7328 <__umoddi3+0x464>
    6f64:	40c787b3          	sub	a5,a5,a2
    6f68:	02b7d733          	divu	a4,a5,a1
    6f6c:	01089513          	slli	a0,a7,0x10
    6f70:	01055513          	srli	a0,a0,0x10
    6f74:	02b7f7b3          	remu	a5,a5,a1
    6f78:	02670733          	mul	a4,a4,t1
    6f7c:	01079793          	slli	a5,a5,0x10
    6f80:	00f56533          	or	a0,a0,a5
    6f84:	00e57a63          	bgeu	a0,a4,6f98 <__umoddi3+0xd4>
    6f88:	00a80533          	add	a0,a6,a0
    6f8c:	01056663          	bltu	a0,a6,6f98 <__umoddi3+0xd4>
    6f90:	00e57463          	bgeu	a0,a4,6f98 <__umoddi3+0xd4>
    6f94:	01050533          	add	a0,a0,a6
    6f98:	40e50533          	sub	a0,a0,a4
    6f9c:	00d55533          	srl	a0,a0,a3
    6fa0:	00000593          	li	a1,0
    6fa4:	00008067          	ret
    6fa8:	00d5f463          	bgeu	a1,a3,6fb0 <__umoddi3+0xec>
    6fac:	00008067          	ret
    6fb0:	000107b7          	lui	a5,0x10
    6fb4:	1cf6e863          	bltu	a3,a5,7184 <__umoddi3+0x2c0>
    6fb8:	010007b7          	lui	a5,0x1000
    6fbc:	00f6b7b3          	sltu	a5,a3,a5
    6fc0:	40f007b3          	neg	a5,a5
    6fc4:	ff87f793          	andi	a5,a5,-8
    6fc8:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe5318>
    6fcc:	00f6d833          	srl	a6,a3,a5
    6fd0:	00001717          	auipc	a4,0x1
    6fd4:	80470713          	addi	a4,a4,-2044 # 77d4 <__clz_tab>
    6fd8:	01070733          	add	a4,a4,a6
    6fdc:	00074703          	lbu	a4,0(a4)
    6fe0:	02000e13          	li	t3,32
    6fe4:	00f70733          	add	a4,a4,a5
    6fe8:	40ee0833          	sub	a6,t3,a4
    6fec:	1cee1463          	bne	t3,a4,71b4 <__umoddi3+0x2f0>
    6ff0:	00b6e463          	bltu	a3,a1,6ff8 <__umoddi3+0x134>
    6ff4:	00c56a63          	bltu	a0,a2,7008 <__umoddi3+0x144>
    6ff8:	40c508b3          	sub	a7,a0,a2
    6ffc:	40d586b3          	sub	a3,a1,a3
    7000:	01153333          	sltu	t1,a0,a7
    7004:	40668333          	sub	t1,a3,t1
    7008:	00088513          	mv	a0,a7
    700c:	00030593          	mv	a1,t1
    7010:	00008067          	ret
    7014:	0a060e63          	beqz	a2,70d0 <__umoddi3+0x20c>
    7018:	000107b7          	lui	a5,0x10
    701c:	2ef67463          	bgeu	a2,a5,7304 <__umoddi3+0x440>
    7020:	10063713          	sltiu	a4,a2,256
    7024:	00174713          	xori	a4,a4,1
    7028:	00371713          	slli	a4,a4,0x3
    702c:	00e656b3          	srl	a3,a2,a4
    7030:	00000797          	auipc	a5,0x0
    7034:	7a478793          	addi	a5,a5,1956 # 77d4 <__clz_tab>
    7038:	00d787b3          	add	a5,a5,a3
    703c:	0007c783          	lbu	a5,0(a5)
    7040:	02000313          	li	t1,32
    7044:	00e787b3          	add	a5,a5,a4
    7048:	40f306b3          	sub	a3,t1,a5
    704c:	0af31663          	bne	t1,a5,70f8 <__umoddi3+0x234>
    7050:	40c58733          	sub	a4,a1,a2
    7054:	01065313          	srli	t1,a2,0x10
    7058:	01061613          	slli	a2,a2,0x10
    705c:	01065613          	srli	a2,a2,0x10
    7060:	026755b3          	divu	a1,a4,t1
    7064:	0108d793          	srli	a5,a7,0x10
    7068:	02677733          	remu	a4,a4,t1
    706c:	02c585b3          	mul	a1,a1,a2
    7070:	01071713          	slli	a4,a4,0x10
    7074:	00e7e7b3          	or	a5,a5,a4
    7078:	00b7fa63          	bgeu	a5,a1,708c <__umoddi3+0x1c8>
    707c:	00f807b3          	add	a5,a6,a5
    7080:	0107e663          	bltu	a5,a6,708c <__umoddi3+0x1c8>
    7084:	00b7f463          	bgeu	a5,a1,708c <__umoddi3+0x1c8>
    7088:	010787b3          	add	a5,a5,a6
    708c:	40b787b3          	sub	a5,a5,a1
    7090:	0267d733          	divu	a4,a5,t1
    7094:	01089893          	slli	a7,a7,0x10
    7098:	0108d893          	srli	a7,a7,0x10
    709c:	0267f7b3          	remu	a5,a5,t1
    70a0:	02c70733          	mul	a4,a4,a2
    70a4:	01079513          	slli	a0,a5,0x10
    70a8:	00a8e533          	or	a0,a7,a0
    70ac:	ece56ee3          	bltu	a0,a4,6f88 <__umoddi3+0xc4>
    70b0:	40e50533          	sub	a0,a0,a4
    70b4:	00d55533          	srl	a0,a0,a3
    70b8:	00000593          	li	a1,0
    70bc:	00008067          	ret
    70c0:	10063793          	sltiu	a5,a2,256
    70c4:	0017c793          	xori	a5,a5,1
    70c8:	00379793          	slli	a5,a5,0x3
    70cc:	e2dff06f          	j	6ef8 <__umoddi3+0x34>
    70d0:	00000693          	li	a3,0
    70d4:	00000797          	auipc	a5,0x0
    70d8:	70078793          	addi	a5,a5,1792 # 77d4 <__clz_tab>
    70dc:	00d787b3          	add	a5,a5,a3
    70e0:	0007c783          	lbu	a5,0(a5)
    70e4:	00000713          	li	a4,0
    70e8:	02000313          	li	t1,32
    70ec:	00e787b3          	add	a5,a5,a4
    70f0:	40f306b3          	sub	a3,t1,a5
    70f4:	f4f30ee3          	beq	t1,a5,7050 <__umoddi3+0x18c>
    70f8:	00d61833          	sll	a6,a2,a3
    70fc:	00f5de33          	srl	t3,a1,a5
    7100:	01085313          	srli	t1,a6,0x10
    7104:	026e5eb3          	divu	t4,t3,t1
    7108:	01081613          	slli	a2,a6,0x10
    710c:	00d595b3          	sll	a1,a1,a3
    7110:	00f55733          	srl	a4,a0,a5
    7114:	01065613          	srli	a2,a2,0x10
    7118:	00b76733          	or	a4,a4,a1
    711c:	01075793          	srli	a5,a4,0x10
    7120:	00d518b3          	sll	a7,a0,a3
    7124:	026e7e33          	remu	t3,t3,t1
    7128:	02ce85b3          	mul	a1,t4,a2
    712c:	010e1e13          	slli	t3,t3,0x10
    7130:	01c7e7b3          	or	a5,a5,t3
    7134:	00b7fa63          	bgeu	a5,a1,7148 <__umoddi3+0x284>
    7138:	00f807b3          	add	a5,a6,a5
    713c:	0107e663          	bltu	a5,a6,7148 <__umoddi3+0x284>
    7140:	00b7f463          	bgeu	a5,a1,7148 <__umoddi3+0x284>
    7144:	010787b3          	add	a5,a5,a6
    7148:	40b787b3          	sub	a5,a5,a1
    714c:	0267d5b3          	divu	a1,a5,t1
    7150:	01071713          	slli	a4,a4,0x10
    7154:	01075713          	srli	a4,a4,0x10
    7158:	0267f7b3          	remu	a5,a5,t1
    715c:	02c585b3          	mul	a1,a1,a2
    7160:	01079793          	slli	a5,a5,0x10
    7164:	00f76733          	or	a4,a4,a5
    7168:	00b77a63          	bgeu	a4,a1,717c <__umoddi3+0x2b8>
    716c:	00e80733          	add	a4,a6,a4
    7170:	01076663          	bltu	a4,a6,717c <__umoddi3+0x2b8>
    7174:	00b77463          	bgeu	a4,a1,717c <__umoddi3+0x2b8>
    7178:	01070733          	add	a4,a4,a6
    717c:	40b70733          	sub	a4,a4,a1
    7180:	ee1ff06f          	j	7060 <__umoddi3+0x19c>
    7184:	1006b793          	sltiu	a5,a3,256
    7188:	0017c793          	xori	a5,a5,1
    718c:	00379793          	slli	a5,a5,0x3
    7190:	00f6d833          	srl	a6,a3,a5
    7194:	00000717          	auipc	a4,0x0
    7198:	64070713          	addi	a4,a4,1600 # 77d4 <__clz_tab>
    719c:	01070733          	add	a4,a4,a6
    71a0:	00074703          	lbu	a4,0(a4)
    71a4:	02000e13          	li	t3,32
    71a8:	00f70733          	add	a4,a4,a5
    71ac:	40ee0833          	sub	a6,t3,a4
    71b0:	e4ee00e3          	beq	t3,a4,6ff0 <__umoddi3+0x12c>
    71b4:	010696b3          	sll	a3,a3,a6
    71b8:	00e658b3          	srl	a7,a2,a4
    71bc:	00d8e8b3          	or	a7,a7,a3
    71c0:	00e5de33          	srl	t3,a1,a4
    71c4:	0108df13          	srli	t5,a7,0x10
    71c8:	03ee57b3          	divu	a5,t3,t5
    71cc:	01089e93          	slli	t4,a7,0x10
    71d0:	010ede93          	srli	t4,t4,0x10
    71d4:	00e556b3          	srl	a3,a0,a4
    71d8:	01051333          	sll	t1,a0,a6
    71dc:	010595b3          	sll	a1,a1,a6
    71e0:	00b6e5b3          	or	a1,a3,a1
    71e4:	0105d693          	srli	a3,a1,0x10
    71e8:	01061633          	sll	a2,a2,a6
    71ec:	03ee7e33          	remu	t3,t3,t5
    71f0:	02fe8533          	mul	a0,t4,a5
    71f4:	010e1e13          	slli	t3,t3,0x10
    71f8:	01c6e6b3          	or	a3,a3,t3
    71fc:	00a6fe63          	bgeu	a3,a0,7218 <__umoddi3+0x354>
    7200:	00d886b3          	add	a3,a7,a3
    7204:	fff78e13          	addi	t3,a5,-1
    7208:	1116ec63          	bltu	a3,a7,7320 <__umoddi3+0x45c>
    720c:	10a6fa63          	bgeu	a3,a0,7320 <__umoddi3+0x45c>
    7210:	ffe78793          	addi	a5,a5,-2
    7214:	011686b3          	add	a3,a3,a7
    7218:	40a686b3          	sub	a3,a3,a0
    721c:	03e6d533          	divu	a0,a3,t5
    7220:	01059593          	slli	a1,a1,0x10
    7224:	0105d593          	srli	a1,a1,0x10
    7228:	03e6f6b3          	remu	a3,a3,t5
    722c:	02ae8eb3          	mul	t4,t4,a0
    7230:	01069693          	slli	a3,a3,0x10
    7234:	00d5e5b3          	or	a1,a1,a3
    7238:	01d5fe63          	bgeu	a1,t4,7254 <__umoddi3+0x390>
    723c:	00b885b3          	add	a1,a7,a1
    7240:	fff50693          	addi	a3,a0,-1
    7244:	0d15ea63          	bltu	a1,a7,7318 <__umoddi3+0x454>
    7248:	0dd5f863          	bgeu	a1,t4,7318 <__umoddi3+0x454>
    724c:	ffe50513          	addi	a0,a0,-2
    7250:	011585b3          	add	a1,a1,a7
    7254:	01079693          	slli	a3,a5,0x10
    7258:	000102b7          	lui	t0,0x10
    725c:	00a6e6b3          	or	a3,a3,a0
    7260:	fff28513          	addi	a0,t0,-1 # ffff <__global_pointer$+0x7f37>
    7264:	00a6fe33          	and	t3,a3,a0
    7268:	01065f93          	srli	t6,a2,0x10
    726c:	0106d693          	srli	a3,a3,0x10
    7270:	00a67533          	and	a0,a2,a0
    7274:	02ae0f33          	mul	t5,t3,a0
    7278:	41d585b3          	sub	a1,a1,t4
    727c:	02a68533          	mul	a0,a3,a0
    7280:	010f5793          	srli	a5,t5,0x10
    7284:	03fe0e33          	mul	t3,t3,t6
    7288:	00ae0e33          	add	t3,t3,a0
    728c:	01c787b3          	add	a5,a5,t3
    7290:	03f686b3          	mul	a3,a3,t6
    7294:	00a7f463          	bgeu	a5,a0,729c <__umoddi3+0x3d8>
    7298:	005686b3          	add	a3,a3,t0
    729c:	00010eb7          	lui	t4,0x10
    72a0:	fffe8e93          	addi	t4,t4,-1 # ffff <__global_pointer$+0x7f37>
    72a4:	01d7f533          	and	a0,a5,t4
    72a8:	0107de13          	srli	t3,a5,0x10
    72ac:	01051513          	slli	a0,a0,0x10
    72b0:	01df7f33          	and	t5,t5,t4
    72b4:	00de07b3          	add	a5,t3,a3
    72b8:	01e50533          	add	a0,a0,t5
    72bc:	02f5e863          	bltu	a1,a5,72ec <__umoddi3+0x428>
    72c0:	02f58463          	beq	a1,a5,72e8 <__umoddi3+0x424>
    72c4:	40a30533          	sub	a0,t1,a0
    72c8:	00a33333          	sltu	t1,t1,a0
    72cc:	40f585b3          	sub	a1,a1,a5
    72d0:	406585b3          	sub	a1,a1,t1
    72d4:	00e59733          	sll	a4,a1,a4
    72d8:	01055533          	srl	a0,a0,a6
    72dc:	00a76533          	or	a0,a4,a0
    72e0:	0105d5b3          	srl	a1,a1,a6
    72e4:	00008067          	ret
    72e8:	fca37ee3          	bgeu	t1,a0,72c4 <__umoddi3+0x400>
    72ec:	40c50633          	sub	a2,a0,a2
    72f0:	00c53533          	sltu	a0,a0,a2
    72f4:	011508b3          	add	a7,a0,a7
    72f8:	411787b3          	sub	a5,a5,a7
    72fc:	00060513          	mv	a0,a2
    7300:	fc5ff06f          	j	72c4 <__umoddi3+0x400>
    7304:	010007b7          	lui	a5,0x1000
    7308:	02f67463          	bgeu	a2,a5,7330 <__umoddi3+0x46c>
    730c:	01065693          	srli	a3,a2,0x10
    7310:	01000713          	li	a4,16
    7314:	d1dff06f          	j	7030 <__umoddi3+0x16c>
    7318:	00068513          	mv	a0,a3
    731c:	f39ff06f          	j	7254 <__umoddi3+0x390>
    7320:	000e0793          	mv	a5,t3
    7324:	ef5ff06f          	j	7218 <__umoddi3+0x354>
    7328:	010787b3          	add	a5,a5,a6
    732c:	c39ff06f          	j	6f64 <__umoddi3+0xa0>
    7330:	01865693          	srli	a3,a2,0x18
    7334:	01800713          	li	a4,24
    7338:	cf9ff06f          	j	7030 <__umoddi3+0x16c>
