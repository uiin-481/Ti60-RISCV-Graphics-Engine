
C:\Users\jinch\OneDrive\Competition\FPGA\Engine\build\platform_software\soc_game_live\soc_game_live.elf:     file format elf32-littleriscv


Disassembly of section .init:

00001000 <_start>:
    1000:	00006197          	auipc	gp,0x6
    1004:	47018193          	addi	gp,gp,1136 # 7470 <__global_pointer$>

00001008 <init>:
    1008:	00019117          	auipc	sp,0x19
    100c:	0c810113          	addi	sp,sp,200 # 1a0d0 <__freertos_irq_stack_top>
    1010:	00005517          	auipc	a0,0x5
    1014:	6d850513          	addi	a0,a0,1752 # 66e8 <_data>
    1018:	00005597          	auipc	a1,0x5
    101c:	6d058593          	addi	a1,a1,1744 # 66e8 <_data>
    1020:	82418613          	addi	a2,gp,-2012 # 6c94 <__bss_start>
    1024:	00c5fc63          	bgeu	a1,a2,103c <init+0x34>
    1028:	00052283          	lw	t0,0(a0)
    102c:	0055a023          	sw	t0,0(a1)
    1030:	00450513          	addi	a0,a0,4
    1034:	00458593          	addi	a1,a1,4
    1038:	fec5e8e3          	bltu	a1,a2,1028 <init+0x20>
    103c:	82418513          	addi	a0,gp,-2012 # 6c94 <__bss_start>
    1040:	00018597          	auipc	a1,0x18
    1044:	08858593          	addi	a1,a1,136 # 190c8 <_end>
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
    1064:	ff010113          	addi	sp,sp,-16
    1068:	00112623          	sw	ra,12(sp)
    106c:	5f9010ef          	jal	ra,2e64 <game_run.constprop.0>

00001070 <engine_fill_submit>:
    1070:	00052303          	lw	t1,0(a0)
    1074:	324748b7          	lui	a7,0x32474
    1078:	34588893          	addi	a7,a7,837 # 32474345 <__freertos_irq_stack_top+0x3245a275>
    107c:	09131e63          	bne	t1,a7,1118 <engine_fill_submit+0xa8>
    1080:	00452303          	lw	t1,4(a0)
    1084:	000508b7          	lui	a7,0x50
    1088:	09131863          	bne	t1,a7,1118 <engine_fill_submit+0xa8>
    108c:	00852883          	lw	a7,8(a0)
    1090:	01100313          	li	t1,17
    1094:	0118f893          	andi	a7,a7,17
    1098:	08689063          	bne	a7,t1,1118 <engine_fill_submit+0xa8>
    109c:	00c52883          	lw	a7,12(a0)
    10a0:	0028f893          	andi	a7,a7,2
    10a4:	06089e63          	bnez	a7,1120 <engine_fill_submit+0xb0>
    10a8:	00100893          	li	a7,1
    10ac:	01152823          	sw	a7,16(a0)
    10b0:	00052a23          	sw	zero,20(a0)
    10b4:	02052223          	sw	zero,36(a0)
    10b8:	04052c23          	sw	zero,88(a0)
    10bc:	04052e23          	sw	zero,92(a0)
    10c0:	06052423          	sw	zero,104(a0)
    10c4:	06052623          	sw	zero,108(a0)
    10c8:	00b52c23          	sw	a1,24(a0)
    10cc:	02e52423          	sw	a4,40(a0)
    10d0:	04c52823          	sw	a2,80(a0)
    10d4:	04d52a23          	sw	a3,84(a0)
    10d8:	06052023          	sw	zero,96(a0)
    10dc:	06052223          	sw	zero,100(a0)
    10e0:	00c52e23          	sw	a2,28(a0)
    10e4:	02d52023          	sw	a3,32(a0)
    10e8:	02f52623          	sw	a5,44(a0)
    10ec:	06052823          	sw	zero,112(a0)
    10f0:	0ff00793          	li	a5,255
    10f4:	06f52a23          	sw	a5,116(a0)
    10f8:	06052c23          	sw	zero,120(a0)
    10fc:	0ff0000f          	fence
    1100:	03152823          	sw	a7,48(a0)
    1104:	0ff0000f          	fence
    1108:	03452783          	lw	a5,52(a0)
    110c:	00000513          	li	a0,0
    1110:	00f82023          	sw	a5,0(a6)
    1114:	00008067          	ret
    1118:	ffd00513          	li	a0,-3
    111c:	00008067          	ret
    1120:	fff00513          	li	a0,-1
    1124:	00008067          	ret

00001128 <validate>:
    1128:	02e5c783          	lbu	a5,46(a1)
    112c:	00100713          	li	a4,1
    1130:	0cf76063          	bltu	a4,a5,11f0 <validate+0xc8>
    1134:	02f5c683          	lbu	a3,47(a1)
    1138:	0ad76c63          	bltu	a4,a3,11f0 <validate+0xc8>
    113c:	0a078863          	beqz	a5,11ec <validate+0xc4>
    1140:	0045a683          	lw	a3,4(a1)
    1144:	0a068663          	beqz	a3,11f0 <validate+0xc8>
    1148:	0085a703          	lw	a4,8(a1)
    114c:	00010837          	lui	a6,0x10
    1150:	ffe80893          	addi	a7,a6,-2 # fffe <game_runtime.c.454fdb9f+0x6385>
    1154:	fff70713          	addi	a4,a4,-1
    1158:	08e8ec63          	bltu	a7,a4,11f0 <validate+0xc8>
    115c:	0906fa63          	bgeu	a3,a6,11f0 <validate+0xc8>
    1160:	00c5a883          	lw	a7,12(a1)
    1164:	0005a703          	lw	a4,0(a1)
    1168:	0105ae03          	lw	t3,16(a1)
    116c:	0185a303          	lw	t1,24(a1)
    1170:	00e8e733          	or	a4,a7,a4
    1174:	01c76733          	or	a4,a4,t3
    1178:	00676733          	or	a4,a4,t1
    117c:	00f77713          	andi	a4,a4,15
    1180:	06071863          	bnez	a4,11f0 <validate+0xc8>
    1184:	00169693          	slli	a3,a3,0x1
    1188:	06d8e463          	bltu	a7,a3,11f0 <validate+0xc8>
    118c:	0145a703          	lw	a4,20(a1)
    1190:	06e86063          	bltu	a6,a4,11f0 <validate+0xc8>
    1194:	06079263          	bnez	a5,11f8 <validate+0xd0>
    1198:	0dc52683          	lw	a3,220(a0)
    119c:	04000713          	li	a4,64
    11a0:	06e69863          	bne	a3,a4,1210 <validate+0xe8>
    11a4:	00462703          	lw	a4,4(a2)
    11a8:	06071863          	bnez	a4,1218 <validate+0xf0>
    11ac:	00052683          	lw	a3,0(a0)
    11b0:	32474737          	lui	a4,0x32474
    11b4:	34570713          	addi	a4,a4,837 # 32474345 <__freertos_irq_stack_top+0x3245a275>
    11b8:	04e69c63          	bne	a3,a4,1210 <validate+0xe8>
    11bc:	00452683          	lw	a3,4(a0)
    11c0:	00050737          	lui	a4,0x50
    11c4:	04e69663          	bne	a3,a4,1210 <validate+0xe8>
    11c8:	0017b793          	seqz	a5,a5
    11cc:	00852703          	lw	a4,8(a0)
    11d0:	40f007b3          	neg	a5,a5
    11d4:	f807f793          	andi	a5,a5,-128
    11d8:	0e078793          	addi	a5,a5,224
    11dc:	00e7f733          	and	a4,a5,a4
    11e0:	00000513          	li	a0,0
    11e4:	02f71663          	bne	a4,a5,1210 <validate+0xe8>
    11e8:	00008067          	ret
    11ec:	f4068ae3          	beqz	a3,1140 <validate+0x18>
    11f0:	ffe00513          	li	a0,-2
    11f4:	00008067          	ret
    11f8:	0205a703          	lw	a4,32(a1)
    11fc:	0245a683          	lw	a3,36(a1)
    1200:	00d76733          	or	a4,a4,a3
    1204:	00f77713          	andi	a4,a4,15
    1208:	f80708e3          	beqz	a4,1198 <validate+0x70>
    120c:	fe5ff06f          	j	11f0 <validate+0xc8>
    1210:	ffd00513          	li	a0,-3
    1214:	00008067          	ret
    1218:	fff00513          	li	a0,-1
    121c:	00008067          	ret

00001220 <platform_snapshot>:
    1220:	00100793          	li	a5,1
    1224:	02f52823          	sw	a5,48(a0)
    1228:	0ff0000f          	fence
    122c:	03852703          	lw	a4,56(a0)
    1230:	0f050693          	addi	a3,a0,240
    1234:	01058793          	addi	a5,a1,16
    1238:	00e5a423          	sw	a4,8(a1)
    123c:	03c52803          	lw	a6,60(a0)
    1240:	04052603          	lw	a2,64(a0)
    1244:	04452703          	lw	a4,68(a0)
    1248:	40b686b3          	sub	a3,a3,a1
    124c:	00c5a223          	sw	a2,4(a1)
    1250:	0105a023          	sw	a6,0(a1)
    1254:	00e5a623          	sw	a4,12(a1)
    1258:	09058613          	addi	a2,a1,144
    125c:	00f68733          	add	a4,a3,a5
    1260:	00072703          	lw	a4,0(a4) # 50000 <__freertos_irq_stack_top+0x35f30>
    1264:	00478793          	addi	a5,a5,4
    1268:	fee7ae23          	sw	a4,-4(a5)
    126c:	fec798e3          	bne	a5,a2,125c <platform_snapshot+0x3c>
    1270:	00008067          	ret

00001274 <game_sweep>:
    1274:	00050813          	mv	a6,a0
    1278:	08a7de63          	bge	a5,a0,1314 <game_sweep+0xa0>
    127c:	00000513          	li	a0,0
    1280:	40f008b3          	neg	a7,a5
    1284:	08c7c663          	blt	a5,a2,1310 <game_sweep+0x9c>
    1288:	0ab7d063          	bge	a5,a1,1328 <game_sweep+0xb4>
    128c:	00000513          	li	a0,0
    1290:	0ed7c663          	blt	a5,a3,137c <game_sweep+0x108>
    1294:	41060333          	sub	t1,a2,a6
    1298:	40b68e33          	sub	t3,a3,a1
    129c:	026308b3          	mul	a7,t1,t1
    12a0:	03ce0533          	mul	a0,t3,t3
    12a4:	00a888b3          	add	a7,a7,a0
    12a8:	02e70733          	mul	a4,a4,a4
    12ac:	02f787b3          	mul	a5,a5,a5
    12b0:	0a088263          	beqz	a7,1354 <game_sweep+0xe0>
    12b4:	02680533          	mul	a0,a6,t1
    12b8:	03c58eb3          	mul	t4,a1,t3
    12bc:	01d50533          	add	a0,a0,t4
    12c0:	08055a63          	bgez	a0,1354 <game_sweep+0xe0>
    12c4:	40a00533          	neg	a0,a0
    12c8:	0d155a63          	bge	a0,a7,139c <game_sweep+0x128>
    12cc:	03c80833          	mul	a6,a6,t3
    12d0:	00100513          	li	a0,1
    12d4:	026585b3          	mul	a1,a1,t1
    12d8:	40b80833          	sub	a6,a6,a1
    12dc:	030816b3          	mulh	a3,a6,a6
    12e0:	02f8a633          	mulhsu	a2,a7,a5
    12e4:	03080833          	mul	a6,a6,a6
    12e8:	031787b3          	mul	a5,a5,a7
    12ec:	0ad66463          	bltu	a2,a3,1394 <game_sweep+0x120>
    12f0:	0ac68063          	beq	a3,a2,1390 <game_sweep+0x11c>
    12f4:	00151513          	slli	a0,a0,0x1
    12f8:	00100793          	li	a5,1
    12fc:	02e8a633          	mulhsu	a2,a7,a4
    1300:	03170733          	mul	a4,a4,a7
    1304:	08d66063          	bltu	a2,a3,1384 <game_sweep+0x110>
    1308:	06c68c63          	beq	a3,a2,1380 <game_sweep+0x10c>
    130c:	00f56533          	or	a0,a0,a5
    1310:	00008067          	ret
    1314:	40f008b3          	neg	a7,a5
    1318:	f71558e3          	bge	a0,a7,1288 <game_sweep+0x14>
    131c:	00000513          	li	a0,0
    1320:	ff1648e3          	blt	a2,a7,1310 <game_sweep+0x9c>
    1324:	f6b7c4e3          	blt	a5,a1,128c <game_sweep+0x18>
    1328:	f715d6e3          	bge	a1,a7,1294 <game_sweep+0x20>
    132c:	00000513          	li	a0,0
    1330:	ff16c0e3          	blt	a3,a7,1310 <game_sweep+0x9c>
    1334:	41060333          	sub	t1,a2,a6
    1338:	40b68e33          	sub	t3,a3,a1
    133c:	026308b3          	mul	a7,t1,t1
    1340:	03ce0533          	mul	a0,t3,t3
    1344:	00a888b3          	add	a7,a7,a0
    1348:	02e70733          	mul	a4,a4,a4
    134c:	02f787b3          	mul	a5,a5,a5
    1350:	f60892e3          	bnez	a7,12b4 <game_sweep+0x40>
    1354:	02b585b3          	mul	a1,a1,a1
    1358:	03080833          	mul	a6,a6,a6
    135c:	00b80833          	add	a6,a6,a1
    1360:	0107b7b3          	sltu	a5,a5,a6
    1364:	0017c793          	xori	a5,a5,1
    1368:	01073833          	sltu	a6,a4,a6
    136c:	00179793          	slli	a5,a5,0x1
    1370:	00184813          	xori	a6,a6,1
    1374:	0107e533          	or	a0,a5,a6
    1378:	00008067          	ret
    137c:	00008067          	ret
    1380:	f90776e3          	bgeu	a4,a6,130c <game_sweep+0x98>
    1384:	00000793          	li	a5,0
    1388:	00f56533          	or	a0,a0,a5
    138c:	f85ff06f          	j	1310 <game_sweep+0x9c>
    1390:	f707f2e3          	bgeu	a5,a6,12f4 <game_sweep+0x80>
    1394:	00000513          	li	a0,0
    1398:	f5dff06f          	j	12f4 <game_sweep+0x80>
    139c:	02d686b3          	mul	a3,a3,a3
    13a0:	02c60633          	mul	a2,a2,a2
    13a4:	00d60633          	add	a2,a2,a3
    13a8:	00c7b7b3          	sltu	a5,a5,a2
    13ac:	0017c793          	xori	a5,a5,1
    13b0:	00c73633          	sltu	a2,a4,a2
    13b4:	00179793          	slli	a5,a5,0x1
    13b8:	00164613          	xori	a2,a2,1
    13bc:	00c7e533          	or	a0,a5,a2
    13c0:	00008067          	ret

000013c4 <_putchar_s>:
    13c4:	00054683          	lbu	a3,0(a0)
    13c8:	02068463          	beqz	a3,13f0 <_putchar_s+0x2c>
    13cc:	f8010737          	lui	a4,0xf8010
    13d0:	00150513          	addi	a0,a0,1
    13d4:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff5f34>
    13d8:	0107d793          	srli	a5,a5,0x10
    13dc:	0ff7f793          	zext.b	a5,a5
    13e0:	fe078ae3          	beqz	a5,13d4 <_putchar_s+0x10>
    13e4:	00d72023          	sw	a3,0(a4)
    13e8:	00054683          	lbu	a3,0(a0)
    13ec:	fe0692e3          	bnez	a3,13d0 <_putchar_s+0xc>
    13f0:	00008067          	ret

000013f4 <now>:
    13f4:	f8b0c7b7          	lui	a5,0xf8b0c
    13f8:	ff87a503          	lw	a0,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1f28>
    13fc:	00008067          	ret

00001400 <work_size>:
    1400:	0a060663          	beqz	a2,14ac <work_size+0xac>
    1404:	00461613          	slli	a2,a2,0x4
    1408:	00c58833          	add	a6,a1,a2
    140c:	000e18b7          	lui	a7,0xe1
    1410:	00000e13          	li	t3,0
    1414:	50000313          	li	t1,1280
    1418:	2d000e93          	li	t4,720
    141c:	0045d703          	lhu	a4,4(a1)
    1420:	00059603          	lh	a2,0(a1)
    1424:	00571713          	slli	a4,a4,0x5
    1428:	00e50733          	add	a4,a0,a4
    142c:	00875783          	lhu	a5,8(a4)
    1430:	fff64693          	not	a3,a2
    1434:	41f6d693          	srai	a3,a3,0x1f
    1438:	00c787b3          	add	a5,a5,a2
    143c:	00c6f6b3          	and	a3,a3,a2
    1440:	00f35463          	bge	t1,a5,1448 <work_size+0x48>
    1444:	50000793          	li	a5,1280
    1448:	04f6d663          	bge	a3,a5,1494 <work_size+0x94>
    144c:	00259603          	lh	a2,2(a1)
    1450:	40d787b3          	sub	a5,a5,a3
    1454:	00a75683          	lhu	a3,10(a4)
    1458:	fff64713          	not	a4,a2
    145c:	41f75713          	srai	a4,a4,0x1f
    1460:	00c686b3          	add	a3,a3,a2
    1464:	00c77733          	and	a4,a4,a2
    1468:	00ded463          	bge	t4,a3,1470 <work_size+0x70>
    146c:	2d000693          	li	a3,720
    1470:	40e68633          	sub	a2,a3,a4
    1474:	02d75063          	bge	a4,a3,1494 <work_size+0x94>
    1478:	02f60733          	mul	a4,a2,a5
    147c:	02f61633          	mulh	a2,a2,a5
    1480:	00e887b3          	add	a5,a7,a4
    1484:	0117b733          	sltu	a4,a5,a7
    1488:	00078893          	mv	a7,a5
    148c:	00ce0633          	add	a2,t3,a2
    1490:	00c70e33          	add	t3,a4,a2
    1494:	01058593          	addi	a1,a1,16
    1498:	f8b812e3          	bne	a6,a1,141c <work_size+0x1c>
    149c:	000e0463          	beqz	t3,14a4 <work_size+0xa4>
    14a0:	fff00893          	li	a7,-1
    14a4:	00088513          	mv	a0,a7
    14a8:	00008067          	ret
    14ac:	000e1537          	lui	a0,0xe1
    14b0:	00008067          	ret

000014b4 <game_init.constprop.0>:
    14b4:	000077b7          	lui	a5,0x7
    14b8:	00012737          	lui	a4,0x12
    14bc:	07c78693          	addi	a3,a5,124 # 707c <game>
    14c0:	04870713          	addi	a4,a4,72 # 12048 <game_runtime.c.454fdb9f+0x83cf>
    14c4:	07c78613          	addi	a2,a5,124
    14c8:	00e68733          	add	a4,a3,a4
    14cc:	07c78793          	addi	a5,a5,124
    14d0:	0007a023          	sw	zero,0(a5)
    14d4:	00478793          	addi	a5,a5,4
    14d8:	fee79ce3          	bne	a5,a4,14d0 <game_init.constprop.0+0x1c>
    14dc:	000127b7          	lui	a5,0x12
    14e0:	00f60633          	add	a2,a2,a5
    14e4:	00a62023          	sw	a0,0(a2)
    14e8:	00051463          	bnez	a0,14f0 <game_init.constprop.0+0x3c>
    14ec:	00100513          	li	a0,1
    14f0:	000017b7          	lui	a5,0x1
    14f4:	80078793          	addi	a5,a5,-2048 # 800 <CUSTOM2+0x7a5>
    14f8:	00012737          	lui	a4,0x12
    14fc:	02f61b23          	sh	a5,54(a2)
    1500:	000187b7          	lui	a5,0x18
    1504:	00e686b3          	add	a3,a3,a4
    1508:	00a62223          	sw	a0,4(a2)
    150c:	07c78793          	addi	a5,a5,124 # 1807c <game_runtime.c.454fdb9f+0xe403>
    1510:	7ff00713          	li	a4,2047
    1514:	00e79023          	sh	a4,0(a5)
    1518:	00278793          	addi	a5,a5,2
    151c:	fff70713          	addi	a4,a4,-1 # 11fff <game_runtime.c.454fdb9f+0x8386>
    1520:	fed79ae3          	bne	a5,a3,1514 <game_init.constprop.0+0x60>
    1524:	0001e7b7          	lui	a5,0x1e
    1528:	02f62623          	sw	a5,44(a2)
    152c:	000247b7          	lui	a5,0x24
    1530:	02f62823          	sw	a5,48(a2)
    1534:	30300793          	li	a5,771
    1538:	04f61023          	sh	a5,64(a2)
    153c:	02800793          	li	a5,40
    1540:	02f61e23          	sh	a5,60(a2)
    1544:	06400793          	li	a5,100
    1548:	04f61223          	sh	a5,68(a2)
    154c:	00008067          	ret

00001550 <engine_tiles_begin.constprop.0>:
    1550:	ffe00813          	li	a6,-2
    1554:	05052023          	sw	a6,64(a0) # e1040 <__freertos_irq_stack_top+0xc6f70>
    1558:	02052823          	sw	zero,48(a0)
    155c:	02052a23          	sw	zero,52(a0)
    1560:	02052c23          	sw	zero,56(a0)
    1564:	00070813          	mv	a6,a4
    1568:	06069e63          	bnez	a3,15e4 <engine_tiles_begin.constprop.0+0x94>
    156c:	08070863          	beqz	a4,15fc <engine_tiles_begin.constprop.0+0xac>
    1570:	08078663          	beqz	a5,15fc <engine_tiles_begin.constprop.0+0xac>
    1574:	02d52423          	sw	a3,40(a0)
    1578:	50000693          	li	a3,1280
    157c:	00d52c23          	sw	a3,24(a0)
    1580:	2d000693          	li	a3,720
    1584:	f81088b7          	lui	a7,0xf8108
    1588:	00d52e23          	sw	a3,28(a0)
    158c:	00f52423          	sw	a5,8(a0)
    1590:	01400693          	li	a3,20
    1594:	000087b7          	lui	a5,0x8
    1598:	3c088713          	addi	a4,a7,960 # f81083c0 <__freertos_irq_stack_top+0xf80ee2f0>
    159c:	02d52023          	sw	a3,32(a0)
    15a0:	02f52623          	sw	a5,44(a0)
    15a4:	0f000693          	li	a3,240
    15a8:	000e17b7          	lui	a5,0xe1
    15ac:	02f52e23          	sw	a5,60(a0)
    15b0:	00b52023          	sw	a1,0(a0)
    15b4:	00c52a23          	sw	a2,20(a0)
    15b8:	02d52223          	sw	a3,36(a0)
    15bc:	01052223          	sw	a6,4(a0)
    15c0:	01152623          	sw	a7,12(a0)
    15c4:	00e52823          	sw	a4,16(a0)
    15c8:	04052023          	sw	zero,64(a0)
    15cc:	f81087b7          	lui	a5,0xf8108
    15d0:	0007a023          	sw	zero,0(a5) # f8108000 <__freertos_irq_stack_top+0xf80edf30>
    15d4:	00478793          	addi	a5,a5,4
    15d8:	fee79ce3          	bne	a5,a4,15d0 <engine_tiles_begin.constprop.0+0x80>
    15dc:	00000513          	li	a0,0
    15e0:	00008067          	ret
    15e4:	00058c63          	beqz	a1,15fc <engine_tiles_begin.constprop.0+0xac>
    15e8:	00070a63          	beqz	a4,15fc <engine_tiles_begin.constprop.0+0xac>
    15ec:	00078863          	beqz	a5,15fc <engine_tiles_begin.constprop.0+0xac>
    15f0:	00001737          	lui	a4,0x1
    15f4:	87270713          	addi	a4,a4,-1934 # 872 <CUSTOM2+0x817>
    15f8:	f6d77ee3          	bgeu	a4,a3,1574 <engine_tiles_begin.constprop.0+0x24>
    15fc:	ffe00513          	li	a0,-2
    1600:	00008067          	ret

00001604 <game_spawn.constprop.0.isra.0>:
    1604:	00300893          	li	a7,3
    1608:	1308e263          	bltu	a7,a6,172c <game_spawn.constprop.0.isra.0+0x128>
    160c:	000108b7          	lui	a7,0x10
    1610:	01150e33          	add	t3,a0,a7
    1614:	0005c337          	lui	t1,0x5c
    1618:	11c36a63          	bltu	t1,t3,172c <game_spawn.constprop.0.isra.0+0x128>
    161c:	011588b3          	add	a7,a1,a7
    1620:	0004d337          	lui	t1,0x4d
    1624:	11136463          	bltu	t1,a7,172c <game_spawn.constprop.0.isra.0+0x128>
    1628:	00004337          	lui	t1,0x4
    162c:	00660e33          	add	t3,a2,t1
    1630:	000088b7          	lui	a7,0x8
    1634:	0fc8ec63          	bltu	a7,t3,172c <game_spawn.constprop.0.isra.0+0x128>
    1638:	00668333          	add	t1,a3,t1
    163c:	0e68e863          	bltu	a7,t1,172c <game_spawn.constprop.0.isra.0+0x128>
    1640:	00007eb7          	lui	t4,0x7
    1644:	07ce8e93          	addi	t4,t4,124 # 707c <game>
    1648:	00012e37          	lui	t3,0x12
    164c:	01ce8e33          	add	t3,t4,t3
    1650:	036e5303          	lhu	t1,54(t3) # 12036 <game_runtime.c.454fdb9f+0x83bd>
    1654:	0c030e63          	beqz	t1,1730 <game_spawn.constprop.0.isra.0+0x12c>
    1658:	fff30313          	addi	t1,t1,-1 # 3fff <game_run.constprop.0+0x119b>
    165c:	01031f13          	slli	t5,t1,0x10
    1660:	00009337          	lui	t1,0x9
    1664:	010f5f13          	srli	t5,t5,0x10
    1668:	80030313          	addi	t1,t1,-2048 # 8800 <game_hud.c.b69fec6e+0xb17>
    166c:	006f0333          	add	t1,t5,t1
    1670:	00131313          	slli	t1,t1,0x1
    1674:	006e8333          	add	t1,t4,t1
    1678:	00035383          	lhu	t2,0(t1)
    167c:	ff010113          	addi	sp,sp,-16
    1680:	00812623          	sw	s0,12(sp)
    1684:	00539f93          	slli	t6,t2,0x5
    1688:	01fe8333          	add	t1,t4,t6
    168c:	01032283          	lw	t0,16(t1)
    1690:	00200437          	lui	s0,0x200
    1694:	fff40413          	addi	s0,s0,-1 # 1fffff <__freertos_irq_stack_top+0x1e5f2f>
    1698:	00128293          	addi	t0,t0,1
    169c:	0282f2b3          	remu	t0,t0,s0
    16a0:	00e31a23          	sh	a4,20(t1)
    16a4:	00007737          	lui	a4,0x7
    16a8:	00d32623          	sw	a3,12(t1)
    16ac:	010f8f93          	addi	t6,t6,16
    16b0:	00881813          	slli	a6,a6,0x8
    16b4:	08670713          	addi	a4,a4,134 # 7086 <game+0xa>
    16b8:	000076b7          	lui	a3,0x7
    16bc:	03ee1b23          	sh	t5,54(t3)
    16c0:	00a32023          	sw	a0,0(t1)
    16c4:	00b32223          	sw	a1,4(t1)
    16c8:	00c32423          	sw	a2,8(t1)
    16cc:	00031b23          	sh	zero,22(t1)
    16d0:	00ef8733          	add	a4,t6,a4
    16d4:	0107e7b3          	or	a5,a5,a6
    16d8:	08868693          	addi	a3,a3,136 # 7088 <game+0xc>
    16dc:	00df8fb3          	add	t6,t6,a3
    16e0:	00c12403          	lw	s0,12(sp)
    16e4:	00100693          	li	a3,1
    16e8:	00532823          	sw	t0,16(t1)
    16ec:	00f71023          	sh	a5,0(a4)
    16f0:	000f9023          	sh	zero,0(t6)
    16f4:	034e5703          	lhu	a4,52(t3)
    16f8:	01ce2783          	lw	a5,28(t3)
    16fc:	00d30f23          	sb	a3,30(t1)
    1700:	011708b3          	add	a7,a4,a7
    1704:	00189893          	slli	a7,a7,0x1
    1708:	00170693          	addi	a3,a4,1
    170c:	011e8eb3          	add	t4,t4,a7
    1710:	00178793          	addi	a5,a5,1
    1714:	00e31c23          	sh	a4,24(t1)
    1718:	02de1a23          	sh	a3,52(t3)
    171c:	007e9023          	sh	t2,0(t4)
    1720:	00fe2e23          	sw	a5,28(t3)
    1724:	01010113          	addi	sp,sp,16
    1728:	00008067          	ret
    172c:	00008067          	ret
    1730:	020e2783          	lw	a5,32(t3)
    1734:	00178793          	addi	a5,a5,1
    1738:	02fe2023          	sw	a5,32(t3)
    173c:	00008067          	ret

00001740 <emit.constprop.0>:
    1740:	04058e13          	addi	t3,a1,64
    1744:	00058793          	mv	a5,a1
    1748:	040e7893          	andi	a7,t3,64
    174c:	00050813          	mv	a6,a0
    1750:	00869593          	slli	a1,a3,0x8
    1754:	00861513          	slli	a0,a2,0x8
    1758:	03f7f313          	andi	t1,a5,63
    175c:	00088663          	beqz	a7,1768 <emit.constprop.0+0x28>
    1760:	04000693          	li	a3,64
    1764:	40668333          	sub	t1,a3,t1
    1768:	000078b7          	lui	a7,0x7
    176c:	92488893          	addi	a7,a7,-1756 # 6924 <sine>
    1770:	00131313          	slli	t1,t1,0x1
    1774:	00688333          	add	t1,a7,t1
    1778:	080e7e13          	andi	t3,t3,128
    177c:	00031603          	lh	a2,0(t1)
    1780:	000e0463          	beqz	t3,1788 <emit.constprop.0+0x48>
    1784:	40c00633          	neg	a2,a2
    1788:	0407f693          	andi	a3,a5,64
    178c:	02e60633          	mul	a2,a2,a4
    1790:	03f7f313          	andi	t1,a5,63
    1794:	00068663          	beqz	a3,17a0 <emit.constprop.0+0x60>
    1798:	04000693          	li	a3,64
    179c:	40668333          	sub	t1,a3,t1
    17a0:	00131313          	slli	t1,t1,0x1
    17a4:	006888b3          	add	a7,a7,t1
    17a8:	0807f793          	andi	a5,a5,128
    17ac:	00089683          	lh	a3,0(a7)
    17b0:	00078463          	beqz	a5,17b8 <emit.constprop.0+0x78>
    17b4:	40d006b3          	neg	a3,a3
    17b8:	02e686b3          	mul	a3,a3,a4
    17bc:	0ff87813          	zext.b	a6,a6
    17c0:	00000793          	li	a5,0
    17c4:	1e000713          	li	a4,480
    17c8:	e3dff06f          	j	1604 <game_spawn.constprop.0.isra.0>

000017cc <game_step_events.constprop.0>:
    17cc:	f7010113          	addi	sp,sp,-144
    17d0:	000077b7          	lui	a5,0x7
    17d4:	08812423          	sw	s0,136(sp)
    17d8:	00012737          	lui	a4,0x12
    17dc:	07c78413          	addi	s0,a5,124 # 707c <game>
    17e0:	09212023          	sw	s2,128(sp)
    17e4:	00e40933          	add	s2,s0,a4
    17e8:	00892683          	lw	a3,8(s2)
    17ec:	07712623          	sw	s7,108(sp)
    17f0:	00050b93          	mv	s7,a0
    17f4:	f8b0c537          	lui	a0,0xf8b0c
    17f8:	08912223          	sw	s1,132(sp)
    17fc:	07312e23          	sw	s3,124(sp)
    1800:	07912223          	sw	s9,100(sp)
    1804:	ff852983          	lw	s3,-8(a0) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1f28>
    1808:	08112623          	sw	ra,140(sp)
    180c:	07412c23          	sw	s4,120(sp)
    1810:	07512a23          	sw	s5,116(sp)
    1814:	07612823          	sw	s6,112(sp)
    1818:	07812423          	sw	s8,104(sp)
    181c:	07a12023          	sw	s10,96(sp)
    1820:	05b12e23          	sw	s11,92(sp)
    1824:	00168693          	addi	a3,a3,1
    1828:	01792823          	sw	s7,16(s2)
    182c:	00d92423          	sw	a3,8(s2)
    1830:	1005fc93          	andi	s9,a1,256
    1834:	00060493          	mv	s1,a2
    1838:	7c0c9a63          	bnez	s9,200c <game_step_events.constprop.0+0x840>
    183c:	0805f793          	andi	a5,a1,128
    1840:	04294703          	lbu	a4,66(s2)
    1844:	06078c63          	beqz	a5,18bc <game_step_events.constprop.0+0xf0>
    1848:	04394783          	lbu	a5,67(s2)
    184c:	06079863          	bnez	a5,18bc <game_step_events.constprop.0+0xf0>
    1850:	00174793          	xori	a5,a4,1
    1854:	04f90123          	sb	a5,66(s2)
    1858:	00100793          	li	a5,1
    185c:	06f70863          	beq	a4,a5,18cc <game_step_events.constprop.0+0x100>
    1860:	00000713          	li	a4,0
    1864:	00000793          	li	a5,0
    1868:	00f4a223          	sw	a5,4(s1)
    186c:	00e4a423          	sw	a4,8(s1)
    1870:	f8b0c7b7          	lui	a5,0xf8b0c
    1874:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1f28>
    1878:	08c12083          	lw	ra,140(sp)
    187c:	08812403          	lw	s0,136(sp)
    1880:	413787b3          	sub	a5,a5,s3
    1884:	00f4a023          	sw	a5,0(s1)
    1888:	08012903          	lw	s2,128(sp)
    188c:	08412483          	lw	s1,132(sp)
    1890:	07c12983          	lw	s3,124(sp)
    1894:	07812a03          	lw	s4,120(sp)
    1898:	07412a83          	lw	s5,116(sp)
    189c:	07012b03          	lw	s6,112(sp)
    18a0:	06c12b83          	lw	s7,108(sp)
    18a4:	06812c03          	lw	s8,104(sp)
    18a8:	06412c83          	lw	s9,100(sp)
    18ac:	06012d03          	lw	s10,96(sp)
    18b0:	05c12d83          	lw	s11,92(sp)
    18b4:	09010113          	addi	sp,sp,144
    18b8:	00008067          	ret
    18bc:	fa0712e3          	bnez	a4,1860 <game_step_events.constprop.0+0x94>
    18c0:	04394703          	lbu	a4,67(s2)
    18c4:	00100793          	li	a5,1
    18c8:	f8f70ce3          	beq	a4,a5,1860 <game_step_events.constprop.0+0x94>
    18cc:	02c92683          	lw	a3,44(s2)
    18d0:	01bb9713          	slli	a4,s7,0x1b
    18d4:	001bd613          	srli	a2,s7,0x1
    18d8:	00d12c23          	sw	a3,24(sp)
    18dc:	03092683          	lw	a3,48(s2)
    18e0:	003bd793          	srli	a5,s7,0x3
    18e4:	002bd513          	srli	a0,s7,0x2
    18e8:	41f75713          	srai	a4,a4,0x1f
    18ec:	00167613          	andi	a2,a2,1
    18f0:	001bf813          	andi	a6,s7,1
    18f4:	0017f793          	andi	a5,a5,1
    18f8:	00157513          	andi	a0,a0,1
    18fc:	c0077713          	andi	a4,a4,-1024
    1900:	00d12e23          	sw	a3,28(sp)
    1904:	40a787b3          	sub	a5,a5,a0
    1908:	410606b3          	sub	a3,a2,a6
    190c:	60070713          	addi	a4,a4,1536 # 12600 <game_runtime.c.454fdb9f+0x8987>
    1910:	01060463          	beq	a2,a6,1918 <game_step_events.constprop.0+0x14c>
    1914:	7a079a63          	bnez	a5,20c8 <game_step_events.constprop.0+0x8fc>
    1918:	02e686b3          	mul	a3,a3,a4
    191c:	01812503          	lw	a0,24(sp)
    1920:	0003b637          	lui	a2,0x3b
    1924:	00a686b3          	add	a3,a3,a0
    1928:	00d65463          	bge	a2,a3,1930 <game_step_events.constprop.0+0x164>
    192c:	0003b6b7          	lui	a3,0x3b
    1930:	00001637          	lui	a2,0x1
    1934:	00c6d463          	bge	a3,a2,193c <game_step_events.constprop.0+0x170>
    1938:	000016b7          	lui	a3,0x1
    193c:	02e787b3          	mul	a5,a5,a4
    1940:	02d92623          	sw	a3,44(s2)
    1944:	01c12683          	lw	a3,28(sp)
    1948:	0002c737          	lui	a4,0x2c
    194c:	00d787b3          	add	a5,a5,a3
    1950:	00f75463          	bge	a4,a5,1958 <game_step_events.constprop.0+0x18c>
    1954:	0002c7b7          	lui	a5,0x2c
    1958:	00001737          	lui	a4,0x1
    195c:	00e7d463          	bge	a5,a4,1964 <game_step_events.constprop.0+0x198>
    1960:	000017b7          	lui	a5,0x1
    1964:	03895703          	lhu	a4,56(s2)
    1968:	02f92823          	sw	a5,48(s2)
    196c:	00070663          	beqz	a4,1978 <game_step_events.constprop.0+0x1ac>
    1970:	fff70713          	addi	a4,a4,-1 # fff <CUSTOM2+0xfa4>
    1974:	02e91c23          	sh	a4,56(s2)
    1978:	0405f593          	andi	a1,a1,64
    197c:	06058c63          	beqz	a1,19f4 <game_step_events.constprop.0+0x228>
    1980:	04194783          	lbu	a5,65(s2)
    1984:	06078863          	beqz	a5,19f4 <game_step_events.constprop.0+0x228>
    1988:	fff78793          	addi	a5,a5,-1 # fff <CUSTOM2+0xfa4>
    198c:	03495583          	lhu	a1,52(s2)
    1990:	04f900a3          	sb	a5,65(s2)
    1994:	07800793          	li	a5,120
    1998:	02f91c23          	sh	a5,56(s2)
    199c:	04058c63          	beqz	a1,19f4 <game_step_events.constprop.0+0x228>
    19a0:	03695803          	lhu	a6,54(s2)
    19a4:	01492e03          	lw	t3,20(s2)
    19a8:	00009eb7          	lui	t4,0x9
    19ac:	00000613          	li	a2,0
    19b0:	00000f13          	li	t5,0
    19b4:	000088b7          	lui	a7,0x8
    19b8:	800e8e93          	addi	t4,t4,-2048 # 8800 <game_hud.c.b69fec6e+0xb17>
    19bc:	011607b3          	add	a5,a2,a7
    19c0:	00179793          	slli	a5,a5,0x1
    19c4:	00f407b3          	add	a5,s0,a5
    19c8:	0007d503          	lhu	a0,0(a5)
    19cc:	00551713          	slli	a4,a0,0x5
    19d0:	00e40733          	add	a4,s0,a4
    19d4:	01a74683          	lbu	a3,26(a4)
    19d8:	72068c63          	beqz	a3,2110 <game_step_events.constprop.0+0x944>
    19dc:	00160613          	addi	a2,a2,1 # 1001 <_start+0x1>
    19e0:	fcb66ee3          	bltu	a2,a1,19bc <game_step_events.constprop.0+0x1f0>
    19e4:	000f0863          	beqz	t5,19f4 <game_step_events.constprop.0+0x228>
    19e8:	02b91a23          	sh	a1,52(s2)
    19ec:	03091b23          	sh	a6,54(s2)
    19f0:	01c92a23          	sw	t3,20(s2)
    19f4:	f8b0c7b7          	lui	a5,0xf8b0c
    19f8:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1f28>
    19fc:	03e95703          	lhu	a4,62(s2)
    1a00:	00c92d03          	lw	s10,12(s2)
    1a04:	00f12623          	sw	a5,12(sp)
    1a08:	04495d83          	lhu	s11,68(s2)
    1a0c:	48070a63          	beqz	a4,1ea0 <game_step_events.constprop.0+0x6d4>
    1a10:	fff70793          	addi	a5,a4,-1
    1a14:	01079793          	slli	a5,a5,0x10
    1a18:	0107d793          	srli	a5,a5,0x10
    1a1c:	02f91f23          	sh	a5,62(s2)
    1a20:	6a078c63          	beqz	a5,20d8 <game_step_events.constprop.0+0x90c>
    1a24:	03a95783          	lhu	a5,58(s2)
    1a28:	020bfb93          	andi	s7,s7,32
    1a2c:	42078e63          	beqz	a5,1e68 <game_step_events.constprop.0+0x69c>
    1a30:	fff78793          	addi	a5,a5,-1
    1a34:	01079793          	slli	a5,a5,0x10
    1a38:	0107d793          	srli	a5,a5,0x10
    1a3c:	02f91d23          	sh	a5,58(s2)
    1a40:	000b8463          	beqz	s7,1a48 <game_step_events.constprop.0+0x27c>
    1a44:	42078463          	beqz	a5,1e6c <game_step_events.constprop.0+0x6a0>
    1a48:	f8b0c7b7          	lui	a5,0xf8b0c
    1a4c:	ff87a703          	lw	a4,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1f28>
    1a50:	03495d83          	lhu	s11,52(s2)
    1a54:	ff87a583          	lw	a1,-8(a5)
    1a58:	00c12783          	lw	a5,12(sp)
    1a5c:	40f707b3          	sub	a5,a4,a5
    1a60:	260d8c63          	beqz	s11,1cd8 <game_step_events.constprop.0+0x50c>
    1a64:	03c95703          	lhu	a4,60(s2)
    1a68:	03695d03          	lhu	s10,54(s2)
    1a6c:	00009b37          	lui	s6,0x9
    1a70:	00e12a23          	sw	a4,20(sp)
    1a74:	01492703          	lw	a4,20(s2)
    1a78:	00000613          	li	a2,0
    1a7c:	02f12e23          	sw	a5,60(sp)
    1a80:	02e12423          	sw	a4,40(sp)
    1a84:	02c92703          	lw	a4,44(s2)
    1a88:	000d0793          	mv	a5,s10
    1a8c:	05312023          	sw	s3,64(sp)
    1a90:	02e12023          	sw	a4,32(sp)
    1a94:	03092703          	lw	a4,48(s2)
    1a98:	000d8d13          	mv	s10,s11
    1a9c:	02012a23          	sw	zero,52(sp)
    1aa0:	02e12223          	sw	a4,36(sp)
    1aa4:	03895703          	lhu	a4,56(s2)
    1aa8:	02012823          	sw	zero,48(sp)
    1aac:	04012623          	sw	zero,76(sp)
    1ab0:	02e12623          	sw	a4,44(sp)
    1ab4:	04694703          	lbu	a4,70(s2)
    1ab8:	00008c37          	lui	s8,0x8
    1abc:	000c8993          	mv	s3,s9
    1ac0:	02e12c23          	sw	a4,56(sp)
    1ac4:	800b0713          	addi	a4,s6,-2048 # 8800 <game_hud.c.b69fec6e+0xb17>
    1ac8:	00e12823          	sw	a4,16(sp)
    1acc:	04b12223          	sw	a1,68(sp)
    1ad0:	00c12623          	sw	a2,12(sp)
    1ad4:	04912423          	sw	s1,72(sp)
    1ad8:	00078d93          	mv	s11,a5
    1adc:	018987b3          	add	a5,s3,s8
    1ae0:	00179793          	slli	a5,a5,0x1
    1ae4:	00f407b3          	add	a5,s0,a5
    1ae8:	0007d483          	lhu	s1,0(a5)
    1aec:	00100713          	li	a4,1
    1af0:	00549b93          	slli	s7,s1,0x5
    1af4:	017407b3          	add	a5,s0,s7
    1af8:	01c7cb03          	lbu	s6,28(a5)
    1afc:	0007a503          	lw	a0,0(a5)
    1b00:	0047a583          	lw	a1,4(a5)
    1b04:	00c7a303          	lw	t1,12(a5)
    1b08:	2aeb0863          	beq	s6,a4,1db8 <game_step_events.constprop.0+0x5ec>
    1b0c:	017407b3          	add	a5,s0,s7
    1b10:	0167d703          	lhu	a4,22(a5)
    1b14:	0087a803          	lw	a6,8(a5)
    1b18:	01a7c683          	lbu	a3,26(a5)
    1b1c:	00658cb3          	add	s9,a1,t1
    1b20:	01050a33          	add	s4,a0,a6
    1b24:	00170713          	addi	a4,a4,1
    1b28:	0147a023          	sw	s4,0(a5)
    1b2c:	0197a223          	sw	s9,4(a5)
    1b30:	00e79b23          	sh	a4,22(a5)
    1b34:	000027b7          	lui	a5,0x2
    1b38:	00fa0ab3          	add	s5,s4,a5
    1b3c:	06069e63          	bnez	a3,1bb8 <game_step_events.constprop.0+0x3ec>
    1b40:	01c12803          	lw	a6,28(sp)
    1b44:	02412683          	lw	a3,36(sp)
    1b48:	02012603          	lw	a2,32(sp)
    1b4c:	410585b3          	sub	a1,a1,a6
    1b50:	01812803          	lw	a6,24(sp)
    1b54:	80078793          	addi	a5,a5,-2048 # 1800 <game_step_events.constprop.0+0x34>
    1b58:	70000713          	li	a4,1792
    1b5c:	40dc86b3          	sub	a3,s9,a3
    1b60:	40ca0633          	sub	a2,s4,a2
    1b64:	41050533          	sub	a0,a0,a6
    1b68:	f0cff0ef          	jal	ra,1274 <game_sweep>
    1b6c:	00157793          	andi	a5,a0,1
    1b70:	1a078863          	beqz	a5,1d20 <game_step_events.constprop.0+0x554>
    1b74:	02c12783          	lw	a5,44(sp)
    1b78:	1a079463          	bnez	a5,1d20 <game_step_events.constprop.0+0x554>
    1b7c:	03812783          	lw	a5,56(sp)
    1b80:	1a079063          	bnez	a5,1d20 <game_step_events.constprop.0+0x554>
    1b84:	04094783          	lbu	a5,64(s2)
    1b88:	02492703          	lw	a4,36(s2)
    1b8c:	fff78793          	addi	a5,a5,-1
    1b90:	00170713          	addi	a4,a4,1
    1b94:	0ff7f793          	zext.b	a5,a5
    1b98:	02e92223          	sw	a4,36(s2)
    1b9c:	04f90023          	sb	a5,64(s2)
    1ba0:	50078e63          	beqz	a5,20bc <game_step_events.constprop.0+0x8f0>
    1ba4:	00100793          	li	a5,1
    1ba8:	04f12623          	sw	a5,76(sp)
    1bac:	07800793          	li	a5,120
    1bb0:	02f12623          	sw	a5,44(sp)
    1bb4:	0600006f          	j	1c14 <game_step_events.constprop.0+0x448>
    1bb8:	01412783          	lw	a5,20(sp)
    1bbc:	12078c63          	beqz	a5,1cf4 <game_step_events.constprop.0+0x528>
    1bc0:	00002737          	lui	a4,0x2
    1bc4:	ffffa837          	lui	a6,0xffffa
    1bc8:	fffe28b7          	lui	a7,0xfffe2
    1bcc:	f0070793          	addi	a5,a4,-256 # 1f00 <game_step_events.constprop.0+0x734>
    1bd0:	00078713          	mv	a4,a5
    1bd4:	010c86b3          	add	a3,s9,a6
    1bd8:	011a0633          	add	a2,s4,a7
    1bdc:	010585b3          	add	a1,a1,a6
    1be0:	01150533          	add	a0,a0,a7
    1be4:	e90ff0ef          	jal	ra,1274 <game_sweep>
    1be8:	22051463          	bnez	a0,1e10 <game_step_events.constprop.0+0x644>
    1bec:	000407b7          	lui	a5,0x40
    1bf0:	1957f663          	bgeu	a5,s5,1d7c <game_step_events.constprop.0+0x5b0>
    1bf4:	000107b7          	lui	a5,0x10
    1bf8:	00fa07b3          	add	a5,s4,a5
    1bfc:	0005c737          	lui	a4,0x5c
    1c00:	10f77663          	bgeu	a4,a5,1d0c <game_step_events.constprop.0+0x540>
    1c04:	01740733          	add	a4,s0,s7
    1c08:	01475783          	lhu	a5,20(a4) # 5c014 <__freertos_irq_stack_top+0x41f44>
    1c0c:	fff78793          	addi	a5,a5,-1 # ffff <game_runtime.c.454fdb9f+0x6386>
    1c10:	00f71a23          	sh	a5,20(a4)
    1c14:	fffd0e13          	addi	t3,s10,-1
    1c18:	010e1d13          	slli	s10,t3,0x10
    1c1c:	010d5d13          	srli	s10,s10,0x10
    1c20:	018d07b3          	add	a5,s10,s8
    1c24:	00179793          	slli	a5,a5,0x1
    1c28:	00f407b3          	add	a5,s0,a5
    1c2c:	0007d603          	lhu	a2,0(a5)
    1c30:	01012783          	lw	a5,16(sp)
    1c34:	01898733          	add	a4,s3,s8
    1c38:	00171713          	slli	a4,a4,0x1
    1c3c:	00fd87b3          	add	a5,s11,a5
    1c40:	00179793          	slli	a5,a5,0x1
    1c44:	00f407b3          	add	a5,s0,a5
    1c48:	00561693          	slli	a3,a2,0x5
    1c4c:	00e40733          	add	a4,s0,a4
    1c50:	00d406b3          	add	a3,s0,a3
    1c54:	017408b3          	add	a7,s0,s7
    1c58:	001d8e93          	addi	t4,s11,1
    1c5c:	00979023          	sh	s1,0(a5)
    1c60:	00100793          	li	a5,1
    1c64:	010e9d93          	slli	s11,t4,0x10
    1c68:	00c71023          	sh	a2,0(a4)
    1c6c:	01369c23          	sh	s3,24(a3) # 1018 <init+0x10>
    1c70:	00088f23          	sb	zero,30(a7) # fffe201e <__freertos_irq_stack_top+0xfffc7f4e>
    1c74:	00f12623          	sw	a5,12(sp)
    1c78:	010ddd93          	srli	s11,s11,0x10
    1c7c:	e7a9e0e3          	bltu	s3,s10,1adc <game_step_events.constprop.0+0x310>
    1c80:	00c12603          	lw	a2,12(sp)
    1c84:	000d8713          	mv	a4,s11
    1c88:	03c12783          	lw	a5,60(sp)
    1c8c:	04012983          	lw	s3,64(sp)
    1c90:	04412583          	lw	a1,68(sp)
    1c94:	04812483          	lw	s1,72(sp)
    1c98:	000d0d93          	mv	s11,s10
    1c9c:	00060663          	beqz	a2,1ca8 <game_step_events.constprop.0+0x4dc>
    1ca0:	02e91b23          	sh	a4,54(s2)
    1ca4:	03b91a23          	sh	s11,52(s2)
    1ca8:	03412703          	lw	a4,52(sp)
    1cac:	00070663          	beqz	a4,1cb8 <game_step_events.constprop.0+0x4ec>
    1cb0:	01412703          	lw	a4,20(sp)
    1cb4:	02e91e23          	sh	a4,60(s2)
    1cb8:	03012703          	lw	a4,48(sp)
    1cbc:	00070663          	beqz	a4,1cc8 <game_step_events.constprop.0+0x4fc>
    1cc0:	02812703          	lw	a4,40(sp)
    1cc4:	00e92a23          	sw	a4,20(s2)
    1cc8:	04c12703          	lw	a4,76(sp)
    1ccc:	00070663          	beqz	a4,1cd8 <game_step_events.constprop.0+0x50c>
    1cd0:	02c12703          	lw	a4,44(sp)
    1cd4:	02e91c23          	sh	a4,56(s2)
    1cd8:	00c92683          	lw	a3,12(s2)
    1cdc:	f8b0c737          	lui	a4,0xf8b0c
    1ce0:	ff872703          	lw	a4,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1f28>
    1ce4:	00168693          	addi	a3,a3,1
    1ce8:	00d92623          	sw	a3,12(s2)
    1cec:	40b70733          	sub	a4,a4,a1
    1cf0:	b79ff06f          	j	1868 <game_step_events.constprop.0+0x9c>
    1cf4:	000407b7          	lui	a5,0x40
    1cf8:	0957f263          	bgeu	a5,s5,1d7c <game_step_events.constprop.0+0x5b0>
    1cfc:	000107b7          	lui	a5,0x10
    1d00:	00fa0833          	add	a6,s4,a5
    1d04:	0005c7b7          	lui	a5,0x5c
    1d08:	ef07eee3          	bltu	a5,a6,1c04 <game_step_events.constprop.0+0x438>
    1d0c:	ffff07b7          	lui	a5,0xffff0
    1d10:	eefccae3          	blt	s9,a5,1c04 <game_step_events.constprop.0+0x438>
    1d14:	0003d7b7          	lui	a5,0x3d
    1d18:	ef97c6e3          	blt	a5,s9,1c04 <game_step_events.constprop.0+0x438>
    1d1c:	0700006f          	j	1d8c <game_step_events.constprop.0+0x5c0>
    1d20:	00357513          	andi	a0,a0,3
    1d24:	00200793          	li	a5,2
    1d28:	fcf516e3          	bne	a0,a5,1cf4 <game_step_events.constprop.0+0x528>
    1d2c:	017407b3          	add	a5,s0,s7
    1d30:	01d7c703          	lbu	a4,29(a5) # 3d01d <__freertos_irq_stack_top+0x22f4d>
    1d34:	fc0710e3          	bnez	a4,1cf4 <game_step_events.constprop.0+0x528>
    1d38:	01892703          	lw	a4,24(s2)
    1d3c:	00100693          	li	a3,1
    1d40:	00d78ea3          	sb	a3,29(a5)
    1d44:	00170793          	addi	a5,a4,1
    1d48:	02812703          	lw	a4,40(sp)
    1d4c:	00f92c23          	sw	a5,24(s2)
    1d50:	000407b7          	lui	a5,0x40
    1d54:	00a70713          	addi	a4,a4,10
    1d58:	02e12423          	sw	a4,40(sp)
    1d5c:	3557e263          	bltu	a5,s5,20a0 <game_step_events.constprop.0+0x8d4>
    1d60:	ffffe7b7          	lui	a5,0xffffe
    1d64:	06fcdc63          	bge	s9,a5,1ddc <game_step_events.constprop.0+0x610>
    1d68:	00100713          	li	a4,1
    1d6c:	ffff07b7          	lui	a5,0xffff0
    1d70:	02e12823          	sw	a4,48(sp)
    1d74:	e8fcc8e3          	blt	s9,a5,1c04 <game_step_events.constprop.0+0x438>
    1d78:	0140006f          	j	1d8c <game_step_events.constprop.0+0x5c0>
    1d7c:	ffffe7b7          	lui	a5,0xffffe
    1d80:	06fcd263          	bge	s9,a5,1de4 <game_step_events.constprop.0+0x618>
    1d84:	ffff07b7          	lui	a5,0xffff0
    1d88:	e6fccee3          	blt	s9,a5,1c04 <game_step_events.constprop.0+0x438>
    1d8c:	01740733          	add	a4,s0,s7
    1d90:	01475783          	lhu	a5,20(a4)
    1d94:	fff78793          	addi	a5,a5,-1 # fffeffff <__freertos_irq_stack_top+0xfffd5f2f>
    1d98:	01079793          	slli	a5,a5,0x10
    1d9c:	0107d793          	srli	a5,a5,0x10
    1da0:	00f71a23          	sh	a5,20(a4)
    1da4:	e60788e3          	beqz	a5,1c14 <game_step_events.constprop.0+0x448>
    1da8:	e60b06e3          	beqz	s6,1c14 <game_step_events.constprop.0+0x448>
    1dac:	00198993          	addi	s3,s3,1
    1db0:	d3a9e6e3          	bltu	s3,s10,1adc <game_step_events.constprop.0+0x310>
    1db4:	ecdff06f          	j	1c80 <game_step_events.constprop.0+0x4b4>
    1db8:	0167d703          	lhu	a4,22(a5)
    1dbc:	01e00693          	li	a3,30
    1dc0:	d4d716e3          	bne	a4,a3,1b0c <game_step_events.constprop.0+0x340>
    1dc4:	0087a703          	lw	a4,8(a5)
    1dc8:	40600333          	neg	t1,t1
    1dcc:	0067a623          	sw	t1,12(a5)
    1dd0:	40e00733          	neg	a4,a4
    1dd4:	00e7a423          	sw	a4,8(a5)
    1dd8:	d35ff06f          	j	1b0c <game_step_events.constprop.0+0x340>
    1ddc:	00100793          	li	a5,1
    1de0:	02f12823          	sw	a5,48(sp)
    1de4:	0002f7b7          	lui	a5,0x2f
    1de8:	f397c6e3          	blt	a5,s9,1d14 <game_step_events.constprop.0+0x548>
    1dec:	01740733          	add	a4,s0,s7
    1df0:	01475783          	lhu	a5,20(a4)
    1df4:	fff78793          	addi	a5,a5,-1 # 2efff <__freertos_irq_stack_top+0x14f2f>
    1df8:	01079793          	slli	a5,a5,0x10
    1dfc:	0107d793          	srli	a5,a5,0x10
    1e00:	00f71a23          	sh	a5,20(a4)
    1e04:	e00788e3          	beqz	a5,1c14 <game_step_events.constprop.0+0x448>
    1e08:	00198993          	addi	s3,s3,1
    1e0c:	fa5ff06f          	j	1db0 <game_step_events.constprop.0+0x5e4>
    1e10:	01412783          	lw	a5,20(sp)
    1e14:	fff78a13          	addi	s4,a5,-1
    1e18:	010a1793          	slli	a5,s4,0x10
    1e1c:	0107d793          	srli	a5,a5,0x10
    1e20:	00f12a23          	sw	a5,20(sp)
    1e24:	02078063          	beqz	a5,1e44 <game_step_events.constprop.0+0x678>
    1e28:	02812703          	lw	a4,40(sp)
    1e2c:	06470713          	addi	a4,a4,100
    1e30:	02e12423          	sw	a4,40(sp)
    1e34:	00100793          	li	a5,1
    1e38:	02f12a23          	sw	a5,52(sp)
    1e3c:	02f12823          	sw	a5,48(sp)
    1e40:	dd5ff06f          	j	1c14 <game_step_events.constprop.0+0x448>
    1e44:	0b400713          	li	a4,180
    1e48:	02892783          	lw	a5,40(s2)
    1e4c:	02e91f23          	sh	a4,62(s2)
    1e50:	02812703          	lw	a4,40(sp)
    1e54:	00178793          	addi	a5,a5,1
    1e58:	02f92423          	sw	a5,40(s2)
    1e5c:	44c70713          	addi	a4,a4,1100
    1e60:	02e12423          	sw	a4,40(sp)
    1e64:	fd1ff06f          	j	1e34 <game_step_events.constprop.0+0x668>
    1e68:	be0b80e3          	beqz	s7,1a48 <game_step_events.constprop.0+0x27c>
    1e6c:	03092883          	lw	a7,48(s2)
    1e70:	02c92503          	lw	a0,44(s2)
    1e74:	fffff5b7          	lui	a1,0xfffff
    1e78:	00100793          	li	a5,1
    1e7c:	40058693          	addi	a3,a1,1024 # fffff400 <__freertos_irq_stack_top+0xfffe5330>
    1e80:	00000813          	li	a6,0
    1e84:	05a00713          	li	a4,90
    1e88:	00000613          	li	a2,0
    1e8c:	011585b3          	add	a1,a1,a7
    1e90:	f74ff0ef          	jal	ra,1604 <game_spawn.constprop.0.isra.0>
    1e94:	00600793          	li	a5,6
    1e98:	02f91d23          	sh	a5,58(s2)
    1e9c:	badff06f          	j	1a48 <game_step_events.constprop.0+0x27c>
    1ea0:	00002737          	lui	a4,0x2
    1ea4:	90070713          	addi	a4,a4,-1792 # 1900 <game_step_events.constprop.0+0x134>
    1ea8:	25b76863          	bltu	a4,s11,20f8 <game_step_events.constprop.0+0x92c>
    1eac:	06400713          	li	a4,100
    1eb0:	22edea63          	bltu	s11,a4,20e4 <game_step_events.constprop.0+0x918>
    1eb4:	01e00c13          	li	s8,30
    1eb8:	038d7c33          	remu	s8,s10,s8
    1ebc:	040c1a63          	bnez	s8,1f10 <game_step_events.constprop.0+0x744>
    1ec0:	06400a93          	li	s5,100
    1ec4:	035ddab3          	divu	s5,s11,s5
    1ec8:	0f100b13          	li	s6,241
    1ecc:	00492603          	lw	a2,4(s2)
    1ed0:	001c0c13          	addi	s8,s8,1 # 8001 <game_hud.c.b69fec6e+0x318>
    1ed4:	00400713          	li	a4,4
    1ed8:	00d61793          	slli	a5,a2,0xd
    1edc:	00f64633          	xor	a2,a2,a5
    1ee0:	01165793          	srli	a5,a2,0x11
    1ee4:	00f64633          	xor	a2,a2,a5
    1ee8:	00561793          	slli	a5,a2,0x5
    1eec:	00f64633          	xor	a2,a2,a5
    1ef0:	00c92223          	sw	a2,4(s2)
    1ef4:	06000693          	li	a3,96
    1ef8:	04000593          	li	a1,64
    1efc:	00000513          	li	a0,0
    1f00:	03667633          	remu	a2,a2,s6
    1f04:	16860613          	addi	a2,a2,360
    1f08:	839ff0ef          	jal	ra,1740 <emit.constprop.0>
    1f0c:	fd5c10e3          	bne	s8,s5,1ecc <game_step_events.constprop.0+0x700>
    1f10:	03c00a93          	li	s5,60
    1f14:	035d7ab3          	remu	s5,s10,s5
    1f18:	040a9463          	bnez	s5,1f60 <game_step_events.constprop.0+0x794>
    1f1c:	003d9b13          	slli	s6,s11,0x3
    1f20:	41bb0b33          	sub	s6,s6,s11
    1f24:	06400713          	li	a4,100
    1f28:	02eb5b33          	divu	s6,s6,a4
    1f2c:	001b1c13          	slli	s8,s6,0x1
    1f30:	016c0c33          	add	s8,s8,s6
    1f34:	004c1c13          	slli	s8,s8,0x4
    1f38:	fffb0b13          	addi	s6,s6,-1
    1f3c:	036ad5b3          	divu	a1,s5,s6
    1f40:	00300713          	li	a4,3
    1f44:	030a8a93          	addi	s5,s5,48
    1f48:	07000693          	li	a3,112
    1f4c:	1e000613          	li	a2,480
    1f50:	00100513          	li	a0,1
    1f54:	02858593          	addi	a1,a1,40
    1f58:	fe8ff0ef          	jal	ra,1740 <emit.constprop.0>
    1f5c:	ff8a90e3          	bne	s5,s8,1f3c <game_step_events.constprop.0+0x770>
    1f60:	05a00a93          	li	s5,90
    1f64:	035d7ab3          	remu	s5,s10,s5
    1f68:	040a9e63          	bnez	s5,1fc4 <game_step_events.constprop.0+0x7f8>
    1f6c:	06400693          	li	a3,100
    1f70:	004d9713          	slli	a4,s11,0x4
    1f74:	02d75a33          	divu	s4,a4,a3
    1f78:	00492b03          	lw	s6,4(s2)
    1f7c:	00db1693          	slli	a3,s6,0xd
    1f80:	00db4b33          	xor	s6,s6,a3
    1f84:	011b5693          	srli	a3,s6,0x11
    1f88:	00db4b33          	xor	s6,s6,a3
    1f8c:	005b1693          	slli	a3,s6,0x5
    1f90:	00db4b33          	xor	s6,s6,a3
    1f94:	01692223          	sw	s6,4(s2)
    1f98:	0ffb7b13          	zext.b	s6,s6
    1f9c:	008a1c13          	slli	s8,s4,0x8
    1fa0:	034ad5b3          	divu	a1,s5,s4
    1fa4:	00200713          	li	a4,2
    1fa8:	100a8a93          	addi	s5,s5,256
    1fac:	0a000693          	li	a3,160
    1fb0:	1e000613          	li	a2,480
    1fb4:	00200513          	li	a0,2
    1fb8:	016585b3          	add	a1,a1,s6
    1fbc:	f84ff0ef          	jal	ra,1740 <emit.constprop.0>
    1fc0:	ff8a90e3          	bne	s5,s8,1fa0 <game_step_events.constprop.0+0x7d4>
    1fc4:	00600a93          	li	s5,6
    1fc8:	035d7ab3          	remu	s5,s10,s5
    1fcc:	a40a9ce3          	bnez	s5,1a24 <game_step_events.constprop.0+0x258>
    1fd0:	06400713          	li	a4,100
    1fd4:	02edddb3          	divu	s11,s11,a4
    1fd8:	002d1b13          	slli	s6,s10,0x2
    1fdc:	01ab0b33          	add	s6,s6,s10
    1fe0:	008d9c13          	slli	s8,s11,0x8
    1fe4:	03bad5b3          	divu	a1,s5,s11
    1fe8:	00300713          	li	a4,3
    1fec:	100a8a93          	addi	s5,s5,256
    1ff0:	09000693          	li	a3,144
    1ff4:	1e000613          	li	a2,480
    1ff8:	00300513          	li	a0,3
    1ffc:	016585b3          	add	a1,a1,s6
    2000:	f40ff0ef          	jal	ra,1740 <emit.constprop.0>
    2004:	ff8a90e3          	bne	s5,s8,1fe4 <game_step_events.constprop.0+0x818>
    2008:	a1dff06f          	j	1a24 <game_step_events.constprop.0+0x258>
    200c:	00092683          	lw	a3,0(s2)
    2010:	04495583          	lhu	a1,68(s2)
    2014:	04694603          	lbu	a2,70(s2)
    2018:	04870713          	addi	a4,a4,72
    201c:	00e40733          	add	a4,s0,a4
    2020:	07c78793          	addi	a5,a5,124
    2024:	0007a023          	sw	zero,0(a5)
    2028:	00478793          	addi	a5,a5,4
    202c:	fee79ce3          	bne	a5,a4,2024 <game_step_events.constprop.0+0x858>
    2030:	00d92023          	sw	a3,0(s2)
    2034:	00068793          	mv	a5,a3
    2038:	0c068863          	beqz	a3,2108 <game_step_events.constprop.0+0x93c>
    203c:	00f92223          	sw	a5,4(s2)
    2040:	000017b7          	lui	a5,0x1
    2044:	80078793          	addi	a5,a5,-2048 # 800 <CUSTOM2+0x7a5>
    2048:	02f91b23          	sh	a5,54(s2)
    204c:	000126b7          	lui	a3,0x12
    2050:	000187b7          	lui	a5,0x18
    2054:	07c78793          	addi	a5,a5,124 # 1807c <game_runtime.c.454fdb9f+0xe403>
    2058:	00d406b3          	add	a3,s0,a3
    205c:	7ff00713          	li	a4,2047
    2060:	00e79023          	sh	a4,0(a5)
    2064:	00278793          	addi	a5,a5,2
    2068:	fff70713          	addi	a4,a4,-1
    206c:	fed79ae3          	bne	a5,a3,2060 <game_step_events.constprop.0+0x894>
    2070:	0001e7b7          	lui	a5,0x1e
    2074:	02f92623          	sw	a5,44(s2)
    2078:	000247b7          	lui	a5,0x24
    207c:	02f92823          	sw	a5,48(s2)
    2080:	30300793          	li	a5,771
    2084:	04f91023          	sh	a5,64(s2)
    2088:	02800793          	li	a5,40
    208c:	02f91e23          	sh	a5,60(s2)
    2090:	01792823          	sw	s7,16(s2)
    2094:	04b91223          	sh	a1,68(s2)
    2098:	04c90323          	sb	a2,70(s2)
    209c:	fc4ff06f          	j	1860 <game_step_events.constprop.0+0x94>
    20a0:	000107b7          	lui	a5,0x10
    20a4:	00100693          	li	a3,1
    20a8:	00fa07b3          	add	a5,s4,a5
    20ac:	0005c737          	lui	a4,0x5c
    20b0:	02d12823          	sw	a3,48(sp)
    20b4:	b4f768e3          	bltu	a4,a5,1c04 <game_step_events.constprop.0+0x438>
    20b8:	c55ff06f          	j	1d0c <game_step_events.constprop.0+0x540>
    20bc:	00100793          	li	a5,1
    20c0:	04f901a3          	sb	a5,67(s2)
    20c4:	ae1ff06f          	j	1ba4 <game_step_events.constprop.0+0x3d8>
    20c8:	0b500613          	li	a2,181
    20cc:	02c70733          	mul	a4,a4,a2
    20d0:	40875713          	srai	a4,a4,0x8
    20d4:	845ff06f          	j	1918 <game_step_events.constprop.0+0x14c>
    20d8:	02800793          	li	a5,40
    20dc:	02f91e23          	sh	a5,60(s2)
    20e0:	945ff06f          	j	1a24 <game_step_events.constprop.0+0x258>
    20e4:	01e00c13          	li	s8,30
    20e8:	038d7c33          	remu	s8,s10,s8
    20ec:	06400d93          	li	s11,100
    20f0:	dc0c08e3          	beqz	s8,1ec0 <game_step_events.constprop.0+0x6f4>
    20f4:	e1dff06f          	j	1f10 <game_step_events.constprop.0+0x744>
    20f8:	00070d93          	mv	s11,a4
    20fc:	06400713          	li	a4,100
    2100:	daedfae3          	bgeu	s11,a4,1eb4 <game_step_events.constprop.0+0x6e8>
    2104:	fe1ff06f          	j	20e4 <game_step_events.constprop.0+0x918>
    2108:	00100793          	li	a5,1
    210c:	f31ff06f          	j	203c <game_step_events.constprop.0+0x870>
    2110:	fff58593          	addi	a1,a1,-1
    2114:	01059593          	slli	a1,a1,0x10
    2118:	0105d593          	srli	a1,a1,0x10
    211c:	011586b3          	add	a3,a1,a7
    2120:	00169693          	slli	a3,a3,0x1
    2124:	00d406b3          	add	a3,s0,a3
    2128:	0006df03          	lhu	t5,0(a3) # 12000 <game_runtime.c.454fdb9f+0x8387>
    212c:	01d806b3          	add	a3,a6,t4
    2130:	00169693          	slli	a3,a3,0x1
    2134:	005f1313          	slli	t1,t5,0x5
    2138:	00180813          	addi	a6,a6,1 # ffffa001 <__freertos_irq_stack_top+0xfffdff31>
    213c:	00640333          	add	t1,s0,t1
    2140:	00d406b3          	add	a3,s0,a3
    2144:	01081813          	slli	a6,a6,0x10
    2148:	01e79023          	sh	t5,0(a5) # 10000 <game_runtime.c.454fdb9f+0x6387>
    214c:	00c31c23          	sh	a2,24(t1)
    2150:	00070f23          	sb	zero,30(a4) # 5c01e <__freertos_irq_stack_top+0x41f4e>
    2154:	00a69023          	sh	a0,0(a3)
    2158:	00ae0e13          	addi	t3,t3,10
    215c:	01085813          	srli	a6,a6,0x10
    2160:	00100f13          	li	t5,1
    2164:	87dff06f          	j	19e0 <game_step_events.constprop.0+0x214>

00002168 <bsp_printf>:
    2168:	f9010113          	addi	sp,sp,-112
    216c:	05212023          	sw	s2,64(sp)
    2170:	04112623          	sw	ra,76(sp)
    2174:	04812423          	sw	s0,72(sp)
    2178:	04912223          	sw	s1,68(sp)
    217c:	03312e23          	sw	s3,60(sp)
    2180:	03412c23          	sw	s4,56(sp)
    2184:	03512a23          	sw	s5,52(sp)
    2188:	00050913          	mv	s2,a0
    218c:	00054503          	lbu	a0,0(a0)
    2190:	06f12223          	sw	a5,100(sp)
    2194:	05410793          	addi	a5,sp,84
    2198:	04b12a23          	sw	a1,84(sp)
    219c:	04c12c23          	sw	a2,88(sp)
    21a0:	04d12e23          	sw	a3,92(sp)
    21a4:	06e12023          	sw	a4,96(sp)
    21a8:	07012423          	sw	a6,104(sp)
    21ac:	07112623          	sw	a7,108(sp)
    21b0:	00f12623          	sw	a5,12(sp)
    21b4:	04050263          	beqz	a0,21f8 <bsp_printf+0x90>
    21b8:	00007a37          	lui	s4,0x7
    21bc:	00000493          	li	s1,0
    21c0:	02500993          	li	s3,37
    21c4:	02000a93          	li	s5,32
    21c8:	84ca0a13          	addi	s4,s4,-1972 # 684c <_data+0x164>
    21cc:	f8010437          	lui	s0,0xf8010
    21d0:	05350663          	beq	a0,s3,221c <bsp_printf+0xb4>
    21d4:	00442783          	lw	a5,4(s0) # f8010004 <__freertos_irq_stack_top+0xf7ff5f34>
    21d8:	0107d793          	srli	a5,a5,0x10
    21dc:	0ff7f793          	zext.b	a5,a5
    21e0:	fe078ae3          	beqz	a5,21d4 <bsp_printf+0x6c>
    21e4:	00a42023          	sw	a0,0(s0)
    21e8:	00148493          	addi	s1,s1,1
    21ec:	009907b3          	add	a5,s2,s1
    21f0:	0007c503          	lbu	a0,0(a5)
    21f4:	fc051ee3          	bnez	a0,21d0 <bsp_printf+0x68>
    21f8:	04c12083          	lw	ra,76(sp)
    21fc:	04812403          	lw	s0,72(sp)
    2200:	04412483          	lw	s1,68(sp)
    2204:	04012903          	lw	s2,64(sp)
    2208:	03c12983          	lw	s3,60(sp)
    220c:	03812a03          	lw	s4,56(sp)
    2210:	03412a83          	lw	s5,52(sp)
    2214:	07010113          	addi	sp,sp,112
    2218:	00008067          	ret
    221c:	00148493          	addi	s1,s1,1
    2220:	009907b3          	add	a5,s2,s1
    2224:	0007c783          	lbu	a5,0(a5)
    2228:	fc0780e3          	beqz	a5,21e8 <bsp_printf+0x80>
    222c:	fa878793          	addi	a5,a5,-88
    2230:	0ff7f793          	zext.b	a5,a5
    2234:	fefae4e3          	bltu	s5,a5,221c <bsp_printf+0xb4>
    2238:	00279793          	slli	a5,a5,0x2
    223c:	014787b3          	add	a5,a5,s4
    2240:	0007a783          	lw	a5,0(a5)
    2244:	00078067          	jr	a5
    2248:	00c12783          	lw	a5,12(sp)
    224c:	000065b7          	lui	a1,0x6
    2250:	01c00693          	li	a3,28
    2254:	0007a803          	lw	a6,0(a5)
    2258:	00478793          	addi	a5,a5,4
    225c:	00f12623          	sw	a5,12(sp)
    2260:	73458593          	addi	a1,a1,1844 # 6734 <_data+0x4c>
    2264:	f8010737          	lui	a4,0xf8010
    2268:	ffc00513          	li	a0,-4
    226c:	00d857b3          	srl	a5,a6,a3
    2270:	00f7f793          	andi	a5,a5,15
    2274:	00f587b3          	add	a5,a1,a5
    2278:	0007c603          	lbu	a2,0(a5)
    227c:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff5f34>
    2280:	0107d793          	srli	a5,a5,0x10
    2284:	0ff7f793          	zext.b	a5,a5
    2288:	fe078ae3          	beqz	a5,227c <bsp_printf+0x114>
    228c:	00c72023          	sw	a2,0(a4)
    2290:	ffc68693          	addi	a3,a3,-4
    2294:	fca69ce3          	bne	a3,a0,226c <bsp_printf+0x104>
    2298:	f51ff06f          	j	21e8 <bsp_printf+0x80>
    229c:	00c12783          	lw	a5,12(sp)
    22a0:	0007a503          	lw	a0,0(a5)
    22a4:	00478793          	addi	a5,a5,4
    22a8:	00f12623          	sw	a5,12(sp)
    22ac:	918ff0ef          	jal	ra,13c4 <_putchar_s>
    22b0:	f39ff06f          	j	21e8 <bsp_printf+0x80>
    22b4:	00006537          	lui	a0,0x6
    22b8:	6e850513          	addi	a0,a0,1768 # 66e8 <_data>
    22bc:	908ff0ef          	jal	ra,13c4 <_putchar_s>
    22c0:	f29ff06f          	j	21e8 <bsp_printf+0x80>
    22c4:	00c12703          	lw	a4,12(sp)
    22c8:	00072783          	lw	a5,0(a4)
    22cc:	00470713          	addi	a4,a4,4
    22d0:	00e12623          	sw	a4,12(sp)
    22d4:	0c07ce63          	bltz	a5,23b0 <bsp_printf+0x248>
    22d8:	01010593          	addi	a1,sp,16
    22dc:	00058713          	mv	a4,a1
    22e0:	00a00613          	li	a2,10
    22e4:	00079463          	bnez	a5,22ec <bsp_printf+0x184>
    22e8:	0ab71063          	bne	a4,a1,2388 <bsp_printf+0x220>
    22ec:	02c7e6b3          	rem	a3,a5,a2
    22f0:	00170713          	addi	a4,a4,1
    22f4:	03068693          	addi	a3,a3,48
    22f8:	02c7c7b3          	div	a5,a5,a2
    22fc:	fed70fa3          	sb	a3,-1(a4)
    2300:	fe5ff06f          	j	22e4 <bsp_printf+0x17c>
    2304:	00c12783          	lw	a5,12(sp)
    2308:	f8010737          	lui	a4,0xf8010
    230c:	0007a683          	lw	a3,0(a5)
    2310:	00478793          	addi	a5,a5,4
    2314:	00f12623          	sw	a5,12(sp)
    2318:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff5f34>
    231c:	0107d793          	srli	a5,a5,0x10
    2320:	0ff7f793          	zext.b	a5,a5
    2324:	fe078ae3          	beqz	a5,2318 <bsp_printf+0x1b0>
    2328:	0ff6f793          	zext.b	a5,a3
    232c:	00f72023          	sw	a5,0(a4)
    2330:	eb9ff06f          	j	21e8 <bsp_printf+0x80>
    2334:	00c12783          	lw	a5,12(sp)
    2338:	000065b7          	lui	a1,0x6
    233c:	01c00693          	li	a3,28
    2340:	0007a803          	lw	a6,0(a5)
    2344:	00478793          	addi	a5,a5,4
    2348:	00f12623          	sw	a5,12(sp)
    234c:	74858593          	addi	a1,a1,1864 # 6748 <_data+0x60>
    2350:	f8010737          	lui	a4,0xf8010
    2354:	ffc00513          	li	a0,-4
    2358:	00d857b3          	srl	a5,a6,a3
    235c:	00f7f793          	andi	a5,a5,15
    2360:	00f587b3          	add	a5,a1,a5
    2364:	0007c603          	lbu	a2,0(a5)
    2368:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff5f34>
    236c:	0107d793          	srli	a5,a5,0x10
    2370:	0ff7f793          	zext.b	a5,a5
    2374:	fe078ae3          	beqz	a5,2368 <bsp_printf+0x200>
    2378:	00c72023          	sw	a2,0(a4)
    237c:	ffc68693          	addi	a3,a3,-4
    2380:	fca69ce3          	bne	a3,a0,2358 <bsp_printf+0x1f0>
    2384:	e65ff06f          	j	21e8 <bsp_printf+0x80>
    2388:	f80106b7          	lui	a3,0xf8010
    238c:	fff74603          	lbu	a2,-1(a4)
    2390:	fff70713          	addi	a4,a4,-1
    2394:	0046a783          	lw	a5,4(a3) # f8010004 <__freertos_irq_stack_top+0xf7ff5f34>
    2398:	0107d793          	srli	a5,a5,0x10
    239c:	0ff7f793          	zext.b	a5,a5
    23a0:	fe078ae3          	beqz	a5,2394 <bsp_printf+0x22c>
    23a4:	00c6a023          	sw	a2,0(a3)
    23a8:	feb712e3          	bne	a4,a1,238c <bsp_printf+0x224>
    23ac:	e3dff06f          	j	21e8 <bsp_printf+0x80>
    23b0:	f80106b7          	lui	a3,0xf8010
    23b4:	0046a703          	lw	a4,4(a3) # f8010004 <__freertos_irq_stack_top+0xf7ff5f34>
    23b8:	01075713          	srli	a4,a4,0x10
    23bc:	0ff77713          	zext.b	a4,a4
    23c0:	fe070ae3          	beqz	a4,23b4 <bsp_printf+0x24c>
    23c4:	02d00713          	li	a4,45
    23c8:	00e6a023          	sw	a4,0(a3)
    23cc:	40f007b3          	neg	a5,a5
    23d0:	f09ff06f          	j	22d8 <bsp_printf+0x170>

000023d4 <stop>:
    23d4:	00050593          	mv	a1,a0
    23d8:	00006537          	lui	a0,0x6
    23dc:	ff010113          	addi	sp,sp,-16
    23e0:	75c50513          	addi	a0,a0,1884 # 675c <_data+0x74>
    23e4:	00112623          	sw	ra,12(sp)
    23e8:	d81ff0ef          	jal	ra,2168 <bsp_printf>
    23ec:	00000013          	nop
    23f0:	00000013          	nop
    23f4:	ff9ff06f          	j	23ec <stop+0x18>

000023f8 <service_frame>:
    23f8:	01452783          	lw	a5,20(a0)
    23fc:	fb010113          	addi	sp,sp,-80
    2400:	04812423          	sw	s0,72(sp)
    2404:	04112623          	sw	ra,76(sp)
    2408:	04912223          	sw	s1,68(sp)
    240c:	05212023          	sw	s2,64(sp)
    2410:	03312e23          	sw	s3,60(sp)
    2414:	03412c23          	sw	s4,56(sp)
    2418:	03512a23          	sw	s5,52(sp)
    241c:	03612823          	sw	s6,48(sp)
    2420:	03712623          	sw	s7,44(sp)
    2424:	03812423          	sw	s8,40(sp)
    2428:	03912223          	sw	s9,36(sp)
    242c:	03a12023          	sw	s10,32(sp)
    2430:	01b12e23          	sw	s11,28(sp)
    2434:	00050413          	mv	s0,a0
    2438:	08078463          	beqz	a5,24c0 <service_frame+0xc8>
    243c:	01052903          	lw	s2,16(a0)
    2440:	01852703          	lw	a4,24(a0)
    2444:	82818493          	addi	s1,gp,-2008 # 6c98 <slots>
    2448:	00391793          	slli	a5,s2,0x3
    244c:	00f486b3          	add	a3,s1,a5
    2450:	0006a683          	lw	a3,0(a3)
    2454:	24071863          	bnez	a4,26a4 <service_frame+0x2ac>
    2458:	02452603          	lw	a2,36(a0)
    245c:	00052703          	lw	a4,0(a0)
    2460:	00891993          	slli	s3,s2,0x8
    2464:	4c060663          	beqz	a2,2930 <service_frame+0x538>
    2468:	00c72683          	lw	a3,12(a4)
    246c:	013489b3          	add	s3,s1,s3
    2470:	00f487b3          	add	a5,s1,a5
    2474:	0016f693          	andi	a3,a3,1
    2478:	0007a783          	lw	a5,0(a5)
    247c:	0a89a603          	lw	a2,168(s3)
    2480:	0a09a583          	lw	a1,160(s3)
    2484:	00442503          	lw	a0,4(s0)
    2488:	0c069263          	bnez	a3,254c <service_frame+0x154>
    248c:	03872683          	lw	a3,56(a4)
    2490:	02d79463          	bne	a5,a3,24b8 <service_frame+0xc0>
    2494:	03872683          	lw	a3,56(a4)
    2498:	40f686b3          	sub	a3,a3,a5
    249c:	0a06c863          	bltz	a3,254c <service_frame+0x154>
    24a0:	0ff0000f          	fence
    24a4:	08472683          	lw	a3,132(a4)
    24a8:	08072703          	lw	a4,128(a4)
    24ac:	04068c63          	beqz	a3,2504 <service_frame+0x10c>
    24b0:	40e78733          	sub	a4,a5,a4
    24b4:	04074863          	bltz	a4,2504 <service_frame+0x10c>
    24b8:	00b00513          	li	a0,11
    24bc:	f19ff0ef          	jal	ra,23d4 <stop>
    24c0:	03452783          	lw	a5,52(a0)
    24c4:	08079c63          	bnez	a5,255c <service_frame+0x164>
    24c8:	04c12083          	lw	ra,76(sp)
    24cc:	04812403          	lw	s0,72(sp)
    24d0:	04412483          	lw	s1,68(sp)
    24d4:	04012903          	lw	s2,64(sp)
    24d8:	03c12983          	lw	s3,60(sp)
    24dc:	03812a03          	lw	s4,56(sp)
    24e0:	03412a83          	lw	s5,52(sp)
    24e4:	03012b03          	lw	s6,48(sp)
    24e8:	02c12b83          	lw	s7,44(sp)
    24ec:	02812c03          	lw	s8,40(sp)
    24f0:	02412c83          	lw	s9,36(sp)
    24f4:	02012d03          	lw	s10,32(sp)
    24f8:	01c12d83          	lw	s11,28(sp)
    24fc:	05010113          	addi	sp,sp,80
    2500:	00008067          	ret
    2504:	06452703          	lw	a4,100(a0)
    2508:	fae788e3          	beq	a5,a4,24b8 <service_frame+0xc0>
    250c:	00852703          	lw	a4,8(a0)
    2510:	00177693          	andi	a3,a4,1
    2514:	fa0682e3          	beqz	a3,24b8 <service_frame+0xc0>
    2518:	00277713          	andi	a4,a4,2
    251c:	02070863          	beqz	a4,254c <service_frame+0x154>
    2520:	00259593          	slli	a1,a1,0x2
    2524:	0025d593          	srli	a1,a1,0x2
    2528:	01e61613          	slli	a2,a2,0x1e
    252c:	02f52823          	sw	a5,48(a0)
    2530:	00b66633          	or	a2,a2,a1
    2534:	02c52a23          	sw	a2,52(a0)
    2538:	0ff0000f          	fence
    253c:	00100793          	li	a5,1
    2540:	02f52c23          	sw	a5,56(a0)
    2544:	0ff0000f          	fence
    2548:	00f42c23          	sw	a5,24(s0)
    254c:	03442783          	lw	a5,52(s0)
    2550:	f6078ce3          	beqz	a5,24c8 <service_frame+0xd0>
    2554:	01442783          	lw	a5,20(s0)
    2558:	f60798e3          	bnez	a5,24c8 <service_frame+0xd0>
    255c:	00442783          	lw	a5,4(s0)
    2560:	03042a03          	lw	s4,48(s0)
    2564:	00042603          	lw	a2,0(s0)
    2568:	0087a703          	lw	a4,8(a5)
    256c:	00177693          	andi	a3,a4,1
    2570:	70068663          	beqz	a3,2c7c <service_frame+0x884>
    2574:	00277713          	andi	a4,a4,2
    2578:	f40708e3          	beqz	a4,24c8 <service_frame+0xd0>
    257c:	001a1993          	slli	s3,s4,0x1
    2580:	0287a683          	lw	a3,40(a5)
    2584:	01498733          	add	a4,s3,s4
    2588:	82818493          	addi	s1,gp,-2008 # 6c98 <slots>
    258c:	00471713          	slli	a4,a4,0x4
    2590:	00e48933          	add	s2,s1,a4
    2594:	36d92c23          	sw	a3,888(s2)
    2598:	00c7a583          	lw	a1,12(a5)
    259c:	36b92e23          	sw	a1,892(s2)
    25a0:	0107a583          	lw	a1,16(a5)
    25a4:	38b92023          	sw	a1,896(s2)
    25a8:	01c7a583          	lw	a1,28(a5)
    25ac:	38b92223          	sw	a1,900(s2)
    25b0:	02c7a783          	lw	a5,44(a5)
    25b4:	6cf6f463          	bgeu	a3,a5,2c7c <service_frame+0x884>
    25b8:	100005b7          	lui	a1,0x10000
    25bc:	6cf5e063          	bltu	a1,a5,2c7c <service_frame+0x884>
    25c0:	00c62583          	lw	a1,12(a2)
    25c4:	0015f593          	andi	a1,a1,1
    25c8:	f00590e3          	bnez	a1,24c8 <service_frame+0xd0>
    25cc:	04d62023          	sw	a3,64(a2)
    25d0:	04f62223          	sw	a5,68(a2)
    25d4:	0ff0000f          	fence
    25d8:	00c62783          	lw	a5,12(a2)
    25dc:	0017f793          	andi	a5,a5,1
    25e0:	ee0794e3          	bnez	a5,24c8 <service_frame+0xd0>
    25e4:	37848c13          	addi	s8,s1,888
    25e8:	00100d13          	li	s10,1
    25ec:	00ec0c33          	add	s8,s8,a4
    25f0:	07a62e23          	sw	s10,124(a2)
    25f4:	0ff0000f          	fence
    25f8:	00842503          	lw	a0,8(s0)
    25fc:	2a048593          	addi	a1,s1,672
    2600:	f8b0c7b7          	lui	a5,0xf8b0c
    2604:	ff87ab83          	lw	s7,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1f28>
    2608:	c19fe0ef          	jal	ra,1220 <platform_snapshot>
    260c:	03042b03          	lw	s6,48(s0)
    2610:	00042a83          	lw	s5,0(s0)
    2614:	00810693          	addi	a3,sp,8
    2618:	003b1b13          	slli	s6,s6,0x3
    261c:	01648cb3          	add	s9,s1,s6
    2620:	000c8613          	mv	a2,s9
    2624:	000c0593          	mv	a1,s8
    2628:	000a8513          	mv	a0,s5
    262c:	afdfe0ef          	jal	ra,1128 <validate>
    2630:	06051663          	bnez	a0,269c <service_frame+0x2a4>
    2634:	3a794783          	lbu	a5,935(s2)
    2638:	06079263          	bnez	a5,269c <service_frame+0x2a4>
    263c:	088aa683          	lw	a3,136(s5)
    2640:	3a694703          	lbu	a4,934(s2)
    2644:	00800793          	li	a5,8
    2648:	40d787b3          	sub	a5,a5,a3
    264c:	50071263          	bnez	a4,2b50 <service_frame+0x758>
    2650:	04fd7663          	bgeu	s10,a5,269c <service_frame+0x2a4>
    2654:	014985b3          	add	a1,s3,s4
    2658:	00459593          	slli	a1,a1,0x4
    265c:	00b485b3          	add	a1,s1,a1
    2660:	3a45d783          	lhu	a5,932(a1) # 100003a4 <__freertos_irq_stack_top+0xffe62d4>
    2664:	3845a703          	lw	a4,900(a1)
    2668:	3805a683          	lw	a3,896(a1)
    266c:	37c5a603          	lw	a2,892(a1)
    2670:	3785a583          	lw	a1,888(a1)
    2674:	00c10813          	addi	a6,sp,12
    2678:	000a8513          	mv	a0,s5
    267c:	9f5fe0ef          	jal	ra,1070 <engine_fill_submit>
    2680:	00051e63          	bnez	a0,269c <service_frame+0x2a4>
    2684:	00810693          	addi	a3,sp,8
    2688:	000c8613          	mv	a2,s9
    268c:	000c0593          	mv	a1,s8
    2690:	000a8513          	mv	a0,s5
    2694:	a95fe0ef          	jal	ra,1128 <validate>
    2698:	4c050063          	beqz	a0,2b58 <service_frame+0x760>
    269c:	01000513          	li	a0,16
    26a0:	d35ff0ef          	jal	ra,23d4 <stop>
    26a4:	00452783          	lw	a5,4(a0)
    26a8:	05c7a703          	lw	a4,92(a5)
    26ac:	5c071c63          	bnez	a4,2c84 <service_frame+0x88c>
    26b0:	0607a703          	lw	a4,96(a5)
    26b4:	5c071863          	bnez	a4,2c84 <service_frame+0x88c>
    26b8:	0087a703          	lw	a4,8(a5)
    26bc:	02077713          	andi	a4,a4,32
    26c0:	e80706e3          	beqz	a4,254c <service_frame+0x154>
    26c4:	0447a703          	lw	a4,68(a5)
    26c8:	e8d712e3          	bne	a4,a3,254c <service_frame+0x154>
    26cc:	0ff0000f          	fence
    26d0:	0407a703          	lw	a4,64(a5)
    26d4:	01052a03          	lw	s4,16(a0)
    26d8:	0687ac03          	lw	s8,104(a5)
    26dc:	0487a603          	lw	a2,72(a5)
    26e0:	04c7a683          	lw	a3,76(a5)
    26e4:	0507ab03          	lw	s6,80(a5)
    26e8:	0547ab83          	lw	s7,84(a5)
    26ec:	f8b0c7b7          	lui	a5,0xf8b0c
    26f0:	02052583          	lw	a1,32(a0)
    26f4:	ff87aa83          	lw	s5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1f28>
    26f8:	00452703          	lw	a4,4(a0)
    26fc:	008a1a13          	slli	s4,s4,0x8
    2700:	014487b3          	add	a5,s1,s4
    2704:	40ba8ab3          	sub	s5,s5,a1
    2708:	16c7ac23          	sw	a2,376(a5)
    270c:	0d57a823          	sw	s5,208(a5)
    2710:	16d7ae23          	sw	a3,380(a5)
    2714:	1967a023          	sw	s6,384(a5)
    2718:	1977a223          	sw	s7,388(a5)
    271c:	05872683          	lw	a3,88(a4)
    2720:	00c52503          	lw	a0,12(a0)
    2724:	0a07a903          	lw	s2,160(a5)
    2728:	0ed7a623          	sw	a3,236(a5)
    272c:	05c72683          	lw	a3,92(a4)
    2730:	3604a603          	lw	a2,864(s1)
    2734:	0a048593          	addi	a1,s1,160
    2738:	0ed7a823          	sw	a3,240(a5)
    273c:	06072703          	lw	a4,96(a4)
    2740:	3524a823          	sw	s2,848(s1)
    2744:	34d4ac23          	sw	a3,856(s1)
    2748:	0ee7aa23          	sw	a4,244(a5)
    274c:	34e4ae23          	sw	a4,860(s1)
    2750:	014589b3          	add	s3,a1,s4
    2754:	3a060e63          	beqz	a2,2b10 <service_frame+0x718>
    2758:	0fc7a783          	lw	a5,252(a5)
    275c:	3704a603          	lw	a2,880(s1)
    2760:	3744a683          	lw	a3,884(s1)
    2764:	3644a703          	lw	a4,868(s1)
    2768:	00c78633          	add	a2,a5,a2
    276c:	00f637b3          	sltu	a5,a2,a5
    2770:	00d786b3          	add	a3,a5,a3
    2774:	00170c93          	addi	s9,a4,1
    2778:	36c4a823          	sw	a2,880(s1)
    277c:	36d4aa23          	sw	a3,884(s1)
    2780:	3794a223          	sw	s9,868(s1)
    2784:	0a0c0863          	beqz	s8,2834 <service_frame+0x43c>
    2788:	3684ad03          	lw	s10,872(s1)
    278c:	36c4a783          	lw	a5,876(s1)
    2790:	41ab0d33          	sub	s10,s6,s10
    2794:	01ab3733          	sltu	a4,s6,s10
    2798:	40fb87b3          	sub	a5,s7,a5
    279c:	40e78db3          	sub	s11,a5,a4
    27a0:	00e79463          	bne	a5,a4,27a8 <service_frame+0x3b0>
    27a4:	098d6863          	bltu	s10,s8,2834 <service_frame+0x43c>
    27a8:	00d667b3          	or	a5,a2,a3
    27ac:	08078463          	beqz	a5,2834 <service_frame+0x43c>
    27b0:	01f69793          	slli	a5,a3,0x1f
    27b4:	00165713          	srli	a4,a2,0x1
    27b8:	02ac85b3          	mul	a1,s9,a0
    27bc:	00e7e733          	or	a4,a5,a4
    27c0:	0016d813          	srli	a6,a3,0x1
    27c4:	02acb7b3          	mulhu	a5,s9,a0
    27c8:	00e58533          	add	a0,a1,a4
    27cc:	00b535b3          	sltu	a1,a0,a1
    27d0:	010787b3          	add	a5,a5,a6
    27d4:	00f585b3          	add	a1,a1,a5
    27d8:	5e0030ef          	jal	ra,5db8 <__udivdi3>
    27dc:	039c0733          	mul	a4,s8,s9
    27e0:	01fd9693          	slli	a3,s11,0x1f
    27e4:	001d5793          	srli	a5,s10,0x1
    27e8:	00f6e7b3          	or	a5,a3,a5
    27ec:	34a4a423          	sw	a0,840(s1)
    27f0:	001dd593          	srli	a1,s11,0x1
    27f4:	000d0613          	mv	a2,s10
    27f8:	000d8693          	mv	a3,s11
    27fc:	039c3c33          	mulhu	s8,s8,s9
    2800:	00f70533          	add	a0,a4,a5
    2804:	00e53733          	sltu	a4,a0,a4
    2808:	00bc05b3          	add	a1,s8,a1
    280c:	00b705b3          	add	a1,a4,a1
    2810:	5a8030ef          	jal	ra,5db8 <__udivdi3>
    2814:	00000793          	li	a5,0
    2818:	00000813          	li	a6,0
    281c:	34a4a623          	sw	a0,844(s1)
    2820:	3764a423          	sw	s6,872(s1)
    2824:	3774a623          	sw	s7,876(s1)
    2828:	36f4a823          	sw	a5,880(s1)
    282c:	3704aa23          	sw	a6,884(s1)
    2830:	3604a223          	sw	zero,868(s1)
    2834:	014486b3          	add	a3,s1,s4
    2838:	0b86a603          	lw	a2,184(a3)
    283c:	0c46a783          	lw	a5,196(a3)
    2840:	0c86a703          	lw	a4,200(a3)
    2844:	0cc6a503          	lw	a0,204(a3)
    2848:	00f607b3          	add	a5,a2,a5
    284c:	00e78733          	add	a4,a5,a4
    2850:	00f735b3          	sltu	a1,a4,a5
    2854:	00c7b633          	sltu	a2,a5,a2
    2858:	00a708b3          	add	a7,a4,a0
    285c:	00c58633          	add	a2,a1,a2
    2860:	00e8b733          	sltu	a4,a7,a4
    2864:	00c70733          	add	a4,a4,a2
    2868:	0d86a583          	lw	a1,216(a3)
    286c:	00100813          	li	a6,1
    2870:	00071463          	bnez	a4,2878 <service_frame+0x480>
    2874:	0115b833          	sltu	a6,a1,a7
    2878:	01448633          	add	a2,s1,s4
    287c:	10062703          	lw	a4,256(a2)
    2880:	10c62e03          	lw	t3,268(a2)
    2884:	10862303          	lw	t1,264(a2)
    2888:	11062883          	lw	a7,272(a2)
    288c:	01c70733          	add	a4,a4,t3
    2890:	00f5b7b3          	sltu	a5,a1,a5
    2894:	00670733          	add	a4,a4,t1
    2898:	0d06ae23          	sw	a6,220(a3)
    289c:	0ef62023          	sw	a5,224(a2)
    28a0:	01170733          	add	a4,a4,a7
    28a4:	00155693          	srli	a3,a0,0x1
    28a8:	00e6f663          	bgeu	a3,a4,28b4 <service_frame+0x4bc>
    28ac:	0027e793          	ori	a5,a5,2
    28b0:	0ef62023          	sw	a5,224(a2)
    28b4:	00a5fa63          	bgeu	a1,a0,28c8 <service_frame+0x4d0>
    28b8:	01448733          	add	a4,s1,s4
    28bc:	0e072783          	lw	a5,224(a4)
    28c0:	0047e793          	ori	a5,a5,4
    28c4:	0ef72023          	sw	a5,224(a4)
    28c8:	0155fa63          	bgeu	a1,s5,28dc <service_frame+0x4e4>
    28cc:	01448733          	add	a4,s1,s4
    28d0:	0e072783          	lw	a5,224(a4)
    28d4:	0087e793          	ori	a5,a5,8
    28d8:	0ef72023          	sw	a5,224(a4)
    28dc:	fff90613          	addi	a2,s2,-1
    28e0:	7ff67613          	andi	a2,a2,2047
    28e4:	00861613          	slli	a2,a2,0x8
    28e8:	00a00537          	lui	a0,0xa00
    28ec:	41360633          	sub	a2,a2,s3
    28f0:	04050713          	addi	a4,a0,64 # a00040 <__freertos_irq_stack_top+0x9e5f70>
    28f4:	00098793          	mv	a5,s3
    28f8:	10098593          	addi	a1,s3,256
    28fc:	00e60633          	add	a2,a2,a4
    2900:	0007a683          	lw	a3,0(a5)
    2904:	00f60733          	add	a4,a2,a5
    2908:	00478793          	addi	a5,a5,4
    290c:	00d72023          	sw	a3,0(a4)
    2910:	fef598e3          	bne	a1,a5,2900 <service_frame+0x508>
    2914:	0330000f          	fence	rw,rw
    2918:	01448a33          	add	s4,s1,s4
    291c:	0a0a2783          	lw	a5,160(s4)
    2920:	00f52623          	sw	a5,12(a0)
    2924:	00042a23          	sw	zero,20(s0)
    2928:	00042c23          	sw	zero,24(s0)
    292c:	c21ff06f          	j	254c <service_frame+0x154>
    2930:	03872783          	lw	a5,56(a4)
    2934:	40d787b3          	sub	a5,a5,a3
    2938:	b807c8e3          	bltz	a5,24c8 <service_frame+0xd0>
    293c:	0ff0000f          	fence
    2940:	08472783          	lw	a5,132(a4)
    2944:	08072703          	lw	a4,128(a4)
    2948:	1a079c63          	bnez	a5,2b00 <service_frame+0x708>
    294c:	02442783          	lw	a5,36(s0)
    2950:	01042903          	lw	s2,16(s0)
    2954:	32079c63          	bnez	a5,2c8c <service_frame+0x894>
    2958:	f8b0c7b7          	lui	a5,0xf8b0c
    295c:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1f28>
    2960:	00842503          	lw	a0,8(s0)
    2964:	01048593          	addi	a1,s1,16
    2968:	02f42023          	sw	a5,32(s0)
    296c:	8b5fe0ef          	jal	ra,1220 <platform_snapshot>
    2970:	02042a83          	lw	s5,32(s0)
    2974:	01c42a03          	lw	s4,28(s0)
    2978:	00891993          	slli	s3,s2,0x8
    297c:	013487b3          	add	a5,s1,s3
    2980:	414a8933          	sub	s2,s5,s4
    2984:	0a048513          	addi	a0,s1,160
    2988:	05898693          	addi	a3,s3,88
    298c:	0d27a623          	sw	s2,204(a5)
    2990:	2b048613          	addi	a2,s1,688
    2994:	02048793          	addi	a5,s1,32
    2998:	00d506b3          	add	a3,a0,a3
    299c:	0007a703          	lw	a4,0(a5)
    29a0:	00062583          	lw	a1,0(a2)
    29a4:	00478793          	addi	a5,a5,4
    29a8:	00460613          	addi	a2,a2,4
    29ac:	40b70733          	sub	a4,a4,a1
    29b0:	00e6a023          	sw	a4,0(a3)
    29b4:	00468693          	addi	a3,a3,4
    29b8:	fef512e3          	bne	a0,a5,299c <service_frame+0x5a4>
    29bc:	013487b3          	add	a5,s1,s3
    29c0:	0b47ab03          	lw	s6,180(a5)
    29c4:	0d47ab83          	lw	s7,212(a5)
    29c8:	000b0613          	mv	a2,s6
    29cc:	120b0663          	beqz	s6,2af8 <service_frame+0x700>
    29d0:	00891793          	slli	a5,s2,0x8
    29d4:	00c78533          	add	a0,a5,a2
    29d8:	00f537b3          	sltu	a5,a0,a5
    29dc:	01895713          	srli	a4,s2,0x18
    29e0:	00153593          	seqz	a1,a0
    29e4:	00e787b3          	add	a5,a5,a4
    29e8:	00000693          	li	a3,0
    29ec:	fff50513          	addi	a0,a0,-1
    29f0:	40b785b3          	sub	a1,a5,a1
    29f4:	3c4030ef          	jal	ra,5db8 <__udivdi3>
    29f8:	00058463          	beqz	a1,2a00 <service_frame+0x608>
    29fc:	fff00513          	li	a0,-1
    2a00:	3304a683          	lw	a3,816(s1)
    2a04:	0c068e63          	beqz	a3,2ae0 <service_frame+0x6e8>
    2a08:	3344a603          	lw	a2,820(s1)
    2a0c:	fff00813          	li	a6,-1
    2a10:	00361593          	slli	a1,a2,0x3
    2a14:	40c58733          	sub	a4,a1,a2
    2a18:	00a707b3          	add	a5,a4,a0
    2a1c:	00e5b5b3          	sltu	a1,a1,a4
    2a20:	01d65613          	srli	a2,a2,0x1d
    2a24:	00e7b733          	sltu	a4,a5,a4
    2a28:	40b60633          	sub	a2,a2,a1
    2a2c:	00c70733          	add	a4,a4,a2
    2a30:	01d71713          	slli	a4,a4,0x1d
    2a34:	0037d793          	srli	a5,a5,0x3
    2a38:	00f767b3          	or	a5,a4,a5
    2a3c:	32f4aa23          	sw	a5,820(s1)
    2a40:	050b8663          	beq	s7,a6,2a8c <service_frame+0x694>
    2a44:	33c4a783          	lw	a5,828(s1)
    2a48:	00379613          	slli	a2,a5,0x3
    2a4c:	40f60733          	sub	a4,a2,a5
    2a50:	00e63633          	sltu	a2,a2,a4
    2a54:	01d7d793          	srli	a5,a5,0x1d
    2a58:	40c78633          	sub	a2,a5,a2
    2a5c:	1f2bfc63          	bgeu	s7,s2,2c54 <service_frame+0x85c>
    2a60:	41790933          	sub	s2,s2,s7
    2a64:	00e90733          	add	a4,s2,a4
    2a68:	3404a583          	lw	a1,832(s1)
    2a6c:	012737b3          	sltu	a5,a4,s2
    2a70:	00c787b3          	add	a5,a5,a2
    2a74:	01d79793          	slli	a5,a5,0x1d
    2a78:	00375713          	srli	a4,a4,0x3
    2a7c:	00e7e733          	or	a4,a5,a4
    2a80:	00158793          	addi	a5,a1,1
    2a84:	32e4ae23          	sw	a4,828(s1)
    2a88:	34f4a023          	sw	a5,832(s1)
    2a8c:	fff00793          	li	a5,-1
    2a90:	04f69e63          	bne	a3,a5,2aec <service_frame+0x6f4>
    2a94:	01042683          	lw	a3,16(s0)
    2a98:	00042703          	lw	a4,0(s0)
    2a9c:	00369793          	slli	a5,a3,0x3
    2aa0:	00f486b3          	add	a3,s1,a5
    2aa4:	0046a583          	lw	a1,4(a3)
    2aa8:	0006a603          	lw	a2,0(a3)
    2aac:	08058a63          	beqz	a1,2b40 <service_frame+0x748>
    2ab0:	03872583          	lw	a1,56(a4)
    2ab4:	40c585b3          	sub	a1,a1,a2
    2ab8:	0205c063          	bltz	a1,2ad8 <service_frame+0x6e0>
    2abc:	0ff0000f          	fence
    2ac0:	08472583          	lw	a1,132(a4)
    2ac4:	08072703          	lw	a4,128(a4)
    2ac8:	04058e63          	beqz	a1,2b24 <service_frame+0x72c>
    2acc:	40e60633          	sub	a2,a2,a4
    2ad0:	04064a63          	bltz	a2,2b24 <service_frame+0x72c>
    2ad4:	0006a223          	sw	zero,4(a3)
    2ad8:	00a00513          	li	a0,10
    2adc:	8f9ff0ef          	jal	ra,23d4 <stop>
    2ae0:	32a4aa23          	sw	a0,820(s1)
    2ae4:	3204ac23          	sw	zero,824(s1)
    2ae8:	3204ae23          	sw	zero,828(s1)
    2aec:	00168693          	addi	a3,a3,1
    2af0:	32d4a823          	sw	a3,816(s1)
    2af4:	fa1ff06f          	j	2a94 <service_frame+0x69c>
    2af8:	00100613          	li	a2,1
    2afc:	ed5ff06f          	j	29d0 <service_frame+0x5d8>
    2b00:	40e686b3          	sub	a3,a3,a4
    2b04:	e406c4e3          	bltz	a3,294c <service_frame+0x554>
    2b08:	00900513          	li	a0,9
    2b0c:	8c9ff0ef          	jal	ra,23d4 <stop>
    2b10:	00100793          	li	a5,1
    2b14:	36f4a023          	sw	a5,864(s1)
    2b18:	3764a423          	sw	s6,872(s1)
    2b1c:	3774a623          	sw	s7,876(s1)
    2b20:	d15ff06f          	j	2834 <service_frame+0x43c>
    2b24:	01042683          	lw	a3,16(s0)
    2b28:	00f487b3          	add	a5,s1,a5
    2b2c:	01348733          	add	a4,s1,s3
    2b30:	0b472b03          	lw	s6,180(a4)
    2b34:	00042703          	lw	a4,0(s0)
    2b38:	0007a223          	sw	zero,4(a5)
    2b3c:	00369793          	slli	a5,a3,0x3
    2b40:	00100693          	li	a3,1
    2b44:	02d42223          	sw	a3,36(s0)
    2b48:	03642423          	sw	s6,40(s0)
    2b4c:	91dff06f          	j	2468 <service_frame+0x70>
    2b50:	b2079ae3          	bnez	a5,2684 <service_frame+0x28c>
    2b54:	b49ff06f          	j	269c <service_frame+0x2a4>
    2b58:	088aa703          	lw	a4,136(s5)
    2b5c:	00800793          	li	a5,8
    2b60:	b2f70ee3          	beq	a4,a5,269c <service_frame+0x2a4>
    2b64:	014987b3          	add	a5,s3,s4
    2b68:	00479793          	slli	a5,a5,0x4
    2b6c:	00f487b3          	add	a5,s1,a5
    2b70:	3a67c703          	lbu	a4,934(a5)
    2b74:	00e03733          	snez	a4,a4
    2b78:	00570713          	addi	a4,a4,5
    2b7c:	00eaa823          	sw	a4,16(s5)
    2b80:	3787a703          	lw	a4,888(a5)
    2b84:	00eaac23          	sw	a4,24(s5)
    2b88:	3847a703          	lw	a4,900(a5)
    2b8c:	02eaa423          	sw	a4,40(s5)
    2b90:	37c7a703          	lw	a4,892(a5)
    2b94:	04eaa823          	sw	a4,80(s5)
    2b98:	3807a703          	lw	a4,896(a5)
    2b9c:	04eaaa23          	sw	a4,84(s5)
    2ba0:	3a47d703          	lhu	a4,932(a5)
    2ba4:	02eaa623          	sw	a4,44(s5)
    2ba8:	3887a703          	lw	a4,904(a5)
    2bac:	08eaa623          	sw	a4,140(s5)
    2bb0:	38c7a703          	lw	a4,908(a5)
    2bb4:	08eaa823          	sw	a4,144(s5)
    2bb8:	3907a703          	lw	a4,912(a5)
    2bbc:	08eaaa23          	sw	a4,148(s5)
    2bc0:	3947a703          	lw	a4,916(a5)
    2bc4:	08eaac23          	sw	a4,152(s5)
    2bc8:	3987a703          	lw	a4,920(a5)
    2bcc:	08eaae23          	sw	a4,156(s5)
    2bd0:	39c7a703          	lw	a4,924(a5)
    2bd4:	0aeaa023          	sw	a4,160(s5)
    2bd8:	3a07a703          	lw	a4,928(a5)
    2bdc:	0aeaa223          	sw	a4,164(s5)
    2be0:	3a77c783          	lbu	a5,935(a5)
    2be4:	0cfaa623          	sw	a5,204(s5)
    2be8:	0ff0000f          	fence
    2bec:	00100713          	li	a4,1
    2bf0:	02eaa823          	sw	a4,48(s5)
    2bf4:	0ff0000f          	fence
    2bf8:	034aa783          	lw	a5,52(s5)
    2bfc:	01648b33          	add	s6,s1,s6
    2c00:	03042583          	lw	a1,48(s0)
    2c04:	00f12423          	sw	a5,8(sp)
    2c08:	00fb2023          	sw	a5,0(s6)
    2c0c:	00eb2223          	sw	a4,4(s6)
    2c10:	f8b0c637          	lui	a2,0xf8b0c
    2c14:	ff862683          	lw	a3,-8(a2) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1f28>
    2c18:	02c42783          	lw	a5,44(s0)
    2c1c:	00859513          	slli	a0,a1,0x8
    2c20:	00a484b3          	add	s1,s1,a0
    2c24:	417686b3          	sub	a3,a3,s7
    2c28:	0cd4a423          	sw	a3,200(s1)
    2c2c:	00178793          	addi	a5,a5,1
    2c30:	02f42623          	sw	a5,44(s0)
    2c34:	0af4a023          	sw	a5,160(s1)
    2c38:	00b42823          	sw	a1,16(s0)
    2c3c:	00e42a23          	sw	a4,20(s0)
    2c40:	02042a23          	sw	zero,52(s0)
    2c44:	02042223          	sw	zero,36(s0)
    2c48:	ff862783          	lw	a5,-8(a2)
    2c4c:	00f42e23          	sw	a5,28(s0)
    2c50:	879ff06f          	j	24c8 <service_frame+0xd0>
    2c54:	415b87b3          	sub	a5,s7,s5
    2c58:	014787b3          	add	a5,a5,s4
    2c5c:	00e78733          	add	a4,a5,a4
    2c60:	00f737b3          	sltu	a5,a4,a5
    2c64:	00c787b3          	add	a5,a5,a2
    2c68:	01d79793          	slli	a5,a5,0x1d
    2c6c:	00375713          	srli	a4,a4,0x3
    2c70:	00e7e733          	or	a4,a5,a4
    2c74:	32e4ae23          	sw	a4,828(s1)
    2c78:	e15ff06f          	j	2a8c <service_frame+0x694>
    2c7c:	00f00513          	li	a0,15
    2c80:	f54ff0ef          	jal	ra,23d4 <stop>
    2c84:	00c00513          	li	a0,12
    2c88:	f4cff0ef          	jal	ra,23d4 <stop>
    2c8c:	00042703          	lw	a4,0(s0)
    2c90:	00891993          	slli	s3,s2,0x8
    2c94:	00391793          	slli	a5,s2,0x3
    2c98:	fd0ff06f          	j	2468 <service_frame+0x70>

00002c9c <engine_tiles_finish.constprop.0>:
    2c9c:	fd010113          	addi	sp,sp,-48
    2ca0:	02112623          	sw	ra,44(sp)
    2ca4:	02812423          	sw	s0,40(sp)
    2ca8:	02912223          	sw	s1,36(sp)
    2cac:	03212023          	sw	s2,32(sp)
    2cb0:	01312e23          	sw	s3,28(sp)
    2cb4:	01412c23          	sw	s4,24(sp)
    2cb8:	01512a23          	sw	s5,20(sp)
    2cbc:	01612823          	sw	s6,16(sp)
    2cc0:	01712623          	sw	s7,12(sp)
    2cc4:	01812423          	sw	s8,8(sp)
    2cc8:	01912223          	sw	s9,4(sp)
    2ccc:	01a12023          	sw	s10,0(sp)
    2cd0:	0005a023          	sw	zero,0(a1)
    2cd4:	00062023          	sw	zero,0(a2)
    2cd8:	18050263          	beqz	a0,2e5c <engine_tiles_finish.constprop.0+0x1c0>
    2cdc:	04052983          	lw	s3,64(a0)
    2ce0:	00050a13          	mv	s4,a0
    2ce4:	12099e63          	bnez	s3,2e20 <engine_tiles_finish.constprop.0+0x184>
    2ce8:	02452b03          	lw	s6,36(a0)
    2cec:	00058913          	mv	s2,a1
    2cf0:	00060493          	mv	s1,a2
    2cf4:	00068413          	mv	s0,a3
    2cf8:	040b0c63          	beqz	s6,2d50 <engine_tiles_finish.constprop.0+0xb4>
    2cfc:	00000b13          	li	s6,0
    2d00:	00000a93          	li	s5,0
    2d04:	01f00b93          	li	s7,31
    2d08:	00ca2783          	lw	a5,12(s4)
    2d0c:	002a9693          	slli	a3,s5,0x2
    2d10:	004a2703          	lw	a4,4(s4)
    2d14:	00d787b3          	add	a5,a5,a3
    2d18:	0007a683          	lw	a3,0(a5)
    2d1c:	003a9613          	slli	a2,s5,0x3
    2d20:	00c70733          	add	a4,a4,a2
    2d24:	01672023          	sw	s6,0(a4)
    2d28:	00d72223          	sw	a3,4(a4)
    2d2c:	0167a023          	sw	s6,0(a5)
    2d30:	01faf793          	andi	a5,s5,31
    2d34:	00db0b33          	add	s6,s6,a3
    2d38:	001a8a93          	addi	s5,s5,1
    2d3c:	01779663          	bne	a5,s7,2d48 <engine_tiles_finish.constprop.0+0xac>
    2d40:	00040513          	mv	a0,s0
    2d44:	eb4ff0ef          	jal	ra,23f8 <service_frame>
    2d48:	024a2783          	lw	a5,36(s4)
    2d4c:	fafaeee3          	bltu	s5,a5,2d08 <engine_tiles_finish.constprop.0+0x6c>
    2d50:	030a2783          	lw	a5,48(s4)
    2d54:	0c078063          	beqz	a5,2e14 <engine_tiles_finish.constprop.0+0x178>
    2d58:	00010cb7          	lui	s9,0x10
    2d5c:	00000b93          	li	s7,0
    2d60:	00000a93          	li	s5,0
    2d64:	fff00d13          	li	s10,-1
    2d68:	fffc8c93          	addi	s9,s9,-1 # ffff <game_runtime.c.454fdb9f+0x6386>
    2d6c:	01f00c13          	li	s8,31
    2d70:	0240006f          	j	2d94 <engine_tiles_finish.constprop.0+0xf8>
    2d74:	01faf793          	andi	a5,s5,31
    2d78:	01879663          	bne	a5,s8,2d84 <engine_tiles_finish.constprop.0+0xe8>
    2d7c:	00040513          	mv	a0,s0
    2d80:	e78ff0ef          	jal	ra,23f8 <service_frame>
    2d84:	030a2783          	lw	a5,48(s4)
    2d88:	001a8a93          	addi	s5,s5,1
    2d8c:	008b8b93          	addi	s7,s7,8
    2d90:	08faf263          	bgeu	s5,a5,2e14 <engine_tiles_finish.constprop.0+0x178>
    2d94:	010a2783          	lw	a5,16(s4)
    2d98:	017787b3          	add	a5,a5,s7
    2d9c:	0007a503          	lw	a0,0(a5)
    2da0:	fda50ae3          	beq	a0,s10,2d74 <engine_tiles_finish.constprop.0+0xd8>
    2da4:	0047ae03          	lw	t3,4(a5)
    2da8:	01957333          	and	t1,a0,s9
    2dac:	01055513          	srli	a0,a0,0x10
    2db0:	019e75b3          	and	a1,t3,s9
    2db4:	010e5e13          	srli	t3,t3,0x10
    2db8:	fabe6ee3          	bltu	t3,a1,2d74 <engine_tiles_finish.constprop.0+0xd8>
    2dbc:	04656463          	bltu	a0,t1,2e04 <engine_tiles_finish.constprop.0+0x168>
    2dc0:	008a2883          	lw	a7,8(s4)
    2dc4:	00ca2803          	lw	a6,12(s4)
    2dc8:	00030693          	mv	a3,t1
    2dcc:	020a2783          	lw	a5,32(s4)
    2dd0:	00068613          	mv	a2,a3
    2dd4:	02f587b3          	mul	a5,a1,a5
    2dd8:	00d787b3          	add	a5,a5,a3
    2ddc:	00279793          	slli	a5,a5,0x2
    2de0:	00f807b3          	add	a5,a6,a5
    2de4:	0007a703          	lw	a4,0(a5)
    2de8:	00168693          	addi	a3,a3,1
    2dec:	00170e93          	addi	t4,a4,1
    2df0:	00271713          	slli	a4,a4,0x2
    2df4:	01d7a023          	sw	t4,0(a5)
    2df8:	00e88733          	add	a4,a7,a4
    2dfc:	01572023          	sw	s5,0(a4)
    2e00:	fcc516e3          	bne	a0,a2,2dcc <engine_tiles_finish.constprop.0+0x130>
    2e04:	00158793          	addi	a5,a1,1
    2e08:	f7c586e3          	beq	a1,t3,2d74 <engine_tiles_finish.constprop.0+0xd8>
    2e0c:	00078593          	mv	a1,a5
    2e10:	fadff06f          	j	2dbc <engine_tiles_finish.constprop.0+0x120>
    2e14:	01692023          	sw	s6,0(s2)
    2e18:	03ca2783          	lw	a5,60(s4)
    2e1c:	00f4a023          	sw	a5,0(s1)
    2e20:	02c12083          	lw	ra,44(sp)
    2e24:	02812403          	lw	s0,40(sp)
    2e28:	02412483          	lw	s1,36(sp)
    2e2c:	02012903          	lw	s2,32(sp)
    2e30:	01812a03          	lw	s4,24(sp)
    2e34:	01412a83          	lw	s5,20(sp)
    2e38:	01012b03          	lw	s6,16(sp)
    2e3c:	00c12b83          	lw	s7,12(sp)
    2e40:	00812c03          	lw	s8,8(sp)
    2e44:	00412c83          	lw	s9,4(sp)
    2e48:	00012d03          	lw	s10,0(sp)
    2e4c:	00098513          	mv	a0,s3
    2e50:	01c12983          	lw	s3,28(sp)
    2e54:	03010113          	addi	sp,sp,48
    2e58:	00008067          	ret
    2e5c:	ffe00993          	li	s3,-2
    2e60:	fc1ff06f          	j	2e20 <engine_tiles_finish.constprop.0+0x184>

00002e64 <game_run.constprop.0>:
    2e64:	e7010113          	addi	sp,sp,-400
    2e68:	f80107b7          	lui	a5,0xf8010
    2e6c:	18112623          	sw	ra,396(sp)
    2e70:	18812423          	sw	s0,392(sp)
    2e74:	18912223          	sw	s1,388(sp)
    2e78:	19212023          	sw	s2,384(sp)
    2e7c:	17312e23          	sw	s3,380(sp)
    2e80:	17412c23          	sw	s4,376(sp)
    2e84:	17512a23          	sw	s5,372(sp)
    2e88:	17612823          	sw	s6,368(sp)
    2e8c:	17712623          	sw	s7,364(sp)
    2e90:	17812423          	sw	s8,360(sp)
    2e94:	17912223          	sw	s9,356(sp)
    2e98:	17a12023          	sw	s10,352(sp)
    2e9c:	15b12e23          	sw	s11,348(sp)
    2ea0:	0ab00713          	li	a4,171
    2ea4:	00e7a423          	sw	a4,8(a5) # f8010008 <__freertos_irq_stack_top+0xf7ff5f38>
    2ea8:	00700713          	li	a4,7
    2eac:	00e7a623          	sw	a4,12(a5)
    2eb0:	f81027b7          	lui	a5,0xf8102
    2eb4:	0007a683          	lw	a3,0(a5) # f8102000 <__freertos_irq_stack_top+0xf80e7f30>
    2eb8:	504c4737          	lui	a4,0x504c4
    2ebc:	15470713          	addi	a4,a4,340 # 504c4154 <__freertos_irq_stack_top+0x504aa084>
    2ec0:	28e69463          	bne	a3,a4,3148 <game_run.constprop.0+0x2e4>
    2ec4:	0047a683          	lw	a3,4(a5)
    2ec8:	00010737          	lui	a4,0x10
    2ecc:	00170713          	addi	a4,a4,1 # 10001 <game_runtime.c.454fdb9f+0x6388>
    2ed0:	26e69c63          	bne	a3,a4,3148 <game_run.constprop.0+0x2e4>
    2ed4:	0487a683          	lw	a3,72(a5)
    2ed8:	00005737          	lui	a4,0x5
    2edc:	26e69663          	bne	a3,a4,3148 <game_run.constprop.0+0x2e4>
    2ee0:	0087a783          	lw	a5,8(a5)
    2ee4:	04f12623          	sw	a5,76(sp)
    2ee8:	40078463          	beqz	a5,32f0 <game_run.constprop.0+0x48c>
    2eec:	00006537          	lui	a0,0x6
    2ef0:	00300893          	li	a7,3
    2ef4:	00100813          	li	a6,1
    2ef8:	04000793          	li	a5,64
    2efc:	00100713          	li	a4,1
    2f00:	20000693          	li	a3,512
    2f04:	00000613          	li	a2,0
    2f08:	00000593          	li	a1,0
    2f0c:	77450513          	addi	a0,a0,1908 # 6774 <_data+0x8c>
    2f10:	00012223          	sw	zero,4(sp)
    2f14:	00012023          	sw	zero,0(sp)
    2f18:	a50ff0ef          	jal	ra,2168 <bsp_printf>
    2f1c:	01353537          	lui	a0,0x1353
    2f20:	83950513          	addi	a0,a0,-1991 # 1352839 <__freertos_irq_stack_top+0x1338769>
    2f24:	d90fe0ef          	jal	ra,14b4 <game_init.constprop.0>
    2f28:	000077b7          	lui	a5,0x7
    2f2c:	07c78793          	addi	a5,a5,124 # 707c <game>
    2f30:	00078713          	mv	a4,a5
    2f34:	04f12823          	sw	a5,80(sp)
    2f38:	000127b7          	lui	a5,0x12
    2f3c:	00f70733          	add	a4,a4,a5
    2f40:	00006537          	lui	a0,0x6
    2f44:	3e800793          	li	a5,1000
    2f48:	04f71223          	sh	a5,68(a4) # 5044 <game_run.constprop.0+0x21e0>
    2f4c:	3e800593          	li	a1,1000
    2f50:	00100793          	li	a5,1
    2f54:	00100613          	li	a2,1
    2f58:	7dc50513          	addi	a0,a0,2012 # 67dc <_data+0xf4>
    2f5c:	04f70323          	sb	a5,70(a4)
    2f60:	02e12e23          	sw	a4,60(sp)
    2f64:	a04ff0ef          	jal	ra,2168 <bsp_printf>
    2f68:	82818713          	addi	a4,gp,-2008 # 6c98 <slots>
    2f6c:	009007b7          	lui	a5,0x900
    2f70:	3cf72c23          	sw	a5,984(a4)
    2f74:	009107b7          	lui	a5,0x910
    2f78:	3cf72e23          	sw	a5,988(a4)
    2f7c:	ba018593          	addi	a1,gp,-1120 # 7010 <scenes>
    2f80:	81018793          	addi	a5,gp,-2032 # 6c80 <colors.0>
    2f84:	04f12a23          	sw	a5,84(sp)
    2f88:	000037b7          	lui	a5,0x3
    2f8c:	d0078793          	addi	a5,a5,-768 # 2d00 <engine_tiles_finish.constprop.0+0x64>
    2f90:	04f12c23          	sw	a5,88(sp)
    2f94:	000077b7          	lui	a5,0x7
    2f98:	8d078793          	addi	a5,a5,-1840 # 68d0 <_data+0x1e8>
    2f9c:	04f12223          	sw	a5,68(sp)
    2fa0:	000077b7          	lui	a5,0x7
    2fa4:	92478793          	addi	a5,a5,-1756 # 6924 <sine>
    2fa8:	04e12423          	sw	a4,72(sp)
    2fac:	3e072023          	sw	zero,992(a4)
    2fb0:	00000813          	li	a6,0
    2fb4:	008108b7          	lui	a7,0x810
    2fb8:	01400d13          	li	s10,20
    2fbc:	00900d93          	li	s11,9
    2fc0:	02f12023          	sw	a5,32(sp)
    2fc4:	05412783          	lw	a5,84(sp)
    2fc8:	00000c93          	li	s9,0
    2fcc:	00088513          	mv	a0,a7
    2fd0:	02f12223          	sw	a5,36(sp)
    2fd4:	ff700e13          	li	t3,-9
    2fd8:	00088793          	mv	a5,a7
    2fdc:	fea00713          	li	a4,-22
    2fe0:	ffe00b13          	li	s6,-2
    2fe4:	00000f13          	li	t5,0
    2fe8:	02f00b93          	li	s7,47
    2fec:	00058493          	mv	s1,a1
    2ff0:	00080893          	mv	a7,a6
    2ff4:	220c8463          	beqz	s9,321c <game_run.constprop.0+0x3b8>
    2ff8:	01300693          	li	a3,19
    2ffc:	44dc8863          	beq	s9,a3,344c <game_run.constprop.0+0x5e8>
    3000:	69ac8c63          	beq	s9,s10,3698 <game_run.constprop.0+0x834>
    3004:	00100693          	li	a3,1
    3008:	6edc8863          	beq	s9,a3,36f8 <game_run.constprop.0+0x894>
    300c:	00600693          	li	a3,6
    3010:	44dc9663          	bne	s9,a3,345c <game_run.constprop.0+0x5f8>
    3014:	ffd00813          	li	a6,-3
    3018:	01800c13          	li	s8,24
    301c:	00800313          	li	t1,8
    3020:	00131693          	slli	a3,t1,0x1
    3024:	00f68693          	addi	a3,a3,15
    3028:	ff06fa93          	andi	s5,a3,-16
    302c:	035c05b3          	mul	a1,s8,s5
    3030:	07f58593          	addi	a1,a1,127
    3034:	f805f593          	andi	a1,a1,-128
    3038:	01e586b3          	add	a3,a1,t5
    303c:	0000c637          	lui	a2,0xc
    3040:	46d66663          	bltu	a2,a3,34ac <game_run.constprop.0+0x648>
    3044:	00010637          	lui	a2,0x10
    3048:	fff60613          	addi	a2,a2,-1 # ffff <game_runtime.c.454fdb9f+0x6386>
    304c:	010c1e93          	slli	t4,s8,0x10
    3050:	00c37633          	and	a2,t1,a2
    3054:	01d66633          	or	a2,a2,t4
    3058:	00c7a423          	sw	a2,8(a5)
    305c:	81f00613          	li	a2,-2017
    3060:	00800fb7          	lui	t6,0x800
    3064:	00c79623          	sh	a2,12(a5)
    3068:	f0100613          	li	a2,-255
    306c:	01ff00b3          	add	ra,t5,t6
    3070:	00c79723          	sh	a2,14(a5)
    3074:	00100613          	li	a2,1
    3078:	00c7a823          	sw	a2,16(a5)
    307c:	0017a023          	sw	ra,0(a5)
    3080:	0157a223          	sw	s5,4(a5)
    3084:	0007aa23          	sw	zero,20(a5)
    3088:	0007ac23          	sw	zero,24(a5)
    308c:	0007ae23          	sw	zero,28(a5)
    3090:	00b085b3          	add	a1,ra,a1
    3094:	00008613          	mv	a2,ra
    3098:	00060023          	sb	zero,0(a2)
    309c:	00160613          	addi	a2,a2,1
    30a0:	fec59ce3          	bne	a1,a2,3098 <game_run.constprop.0+0x234>
    30a4:	04412e83          	lw	t4,68(sp)
    30a8:	002c9393          	slli	t2,s9,0x2
    30ac:	00371593          	slli	a1,a4,0x3
    30b0:	01d383b3          	add	t2,t2,t4
    30b4:	02012e83          	lw	t4,32(sp)
    30b8:	00181293          	slli	t0,a6,0x1
    30bc:	00e585b3          	add	a1,a1,a4
    30c0:	005e82b3          	add	t0,t4,t0
    30c4:	01612e23          	sw	s6,28(sp)
    30c8:	000a8993          	mv	s3,s5
    30cc:	ffc00f93          	li	t6,-4
    30d0:	00000f13          	li	t5,0
    30d4:	00000613          	li	a2,0
    30d8:	00be8eb3          	add	t4,t4,a1
    30dc:	02912423          	sw	s1,40(sp)
    30e0:	03c12623          	sw	t3,44(sp)
    30e4:	02f12823          	sw	a5,48(sp)
    30e8:	02e12a23          	sw	a4,52(sp)
    30ec:	02d12c23          	sw	a3,56(sp)
    30f0:	00088b13          	mv	s6,a7
    30f4:	00050a93          	mv	s5,a0
    30f8:	00265e13          	srli	t3,a2,0x2
    30fc:	001e1793          	slli	a5,t3,0x1
    3100:	01c787b3          	add	a5,a5,t3
    3104:	00e00513          	li	a0,14
    3108:	40f50533          	sub	a0,a0,a5
    310c:	00165493          	srli	s1,a2,0x1
    3110:	01e08733          	add	a4,ra,t5
    3114:	ff000693          	li	a3,-16
    3118:	00000793          	li	a5,0
    311c:	01500893          	li	a7,21
    3120:	ff860593          	addi	a1,a2,-8
    3124:	00048913          	mv	s2,s1
    3128:	01c12a23          	sw	t3,20(sp)
    312c:	00050a13          	mv	s4,a0
    3130:	1d98e463          	bltu	a7,s9,32f8 <game_run.constprop.0+0x494>
    3134:	251c8e63          	beq	s9,a7,3390 <game_run.constprop.0+0x52c>
    3138:	230dfa63          	bgeu	s11,a6,336c <game_run.constprop.0+0x508>
    313c:	019d6a63          	bltu	s10,s9,3150 <game_run.constprop.0+0x2ec>
    3140:	0003a503          	lw	a0,0(t2)
    3144:	00050067          	jr	a0
    3148:	00200513          	li	a0,2
    314c:	a88ff0ef          	jal	ra,23d4 <stop>
    3150:	02b58533          	mul	a0,a1,a1
    3154:	ff878e13          	addi	t3,a5,-8
    3158:	03ce04b3          	mul	s1,t3,t3
    315c:	00a48433          	add	s0,s1,a0
    3160:	00812c23          	sw	s0,24(sp)
    3164:	01c12403          	lw	s0,28(sp)
    3168:	00300493          	li	s1,3
    316c:	2284f863          	bgeu	s1,s0,339c <game_run.constprop.0+0x538>
    3170:	00700413          	li	s0,7
    3174:	268c8463          	beq	s9,s0,33dc <game_run.constprop.0+0x578>
    3178:	01812483          	lw	s1,24(sp)
    317c:	03000513          	li	a0,48
    3180:	24955263          	bge	a0,s1,33c4 <game_run.constprop.0+0x560>
    3184:	0f800513          	li	a0,248
    3188:	01f00e13          	li	t3,31
    318c:	0180006f          	j	31a4 <game_run.constprop.0+0x340>
    3190:	ff478513          	addi	a0,a5,-12
    3194:	00700e13          	li	t3,7
    3198:	feae76e3          	bgeu	t3,a0,3184 <game_run.constprop.0+0x320>
    319c:	0ff00513          	li	a0,255
    31a0:	0c000e13          	li	t3,192
    31a4:	01c70023          	sb	t3,0(a4)
    31a8:	00a700a3          	sb	a0,1(a4)
    31ac:	00178793          	addi	a5,a5,1
    31b0:	00270713          	addi	a4,a4,2
    31b4:	00168693          	addi	a3,a3,1
    31b8:	f6f31ce3          	bne	t1,a5,3130 <game_run.constprop.0+0x2cc>
    31bc:	00160613          	addi	a2,a2,1
    31c0:	013f0f33          	add	t5,t5,s3
    31c4:	001f8f93          	addi	t6,t6,1 # 800001 <__freertos_irq_stack_top+0x7e5f31>
    31c8:	f2cc18e3          	bne	s8,a2,30f8 <game_run.constprop.0+0x294>
    31cc:	02412583          	lw	a1,36(sp)
    31d0:	02c12e03          	lw	t3,44(sp)
    31d4:	03012783          	lw	a5,48(sp)
    31d8:	03412703          	lw	a4,52(sp)
    31dc:	000b0893          	mv	a7,s6
    31e0:	01c12b03          	lw	s6,28(sp)
    31e4:	00258593          	addi	a1,a1,2
    31e8:	001c8c93          	addi	s9,s9,1
    31ec:	01a00613          	li	a2,26
    31f0:	02b12223          	sw	a1,36(sp)
    31f4:	02812483          	lw	s1,40(sp)
    31f8:	03812683          	lw	a3,56(sp)
    31fc:	000a8513          	mv	a0,s5
    3200:	001b0b13          	addi	s6,s6,1
    3204:	00170713          	addi	a4,a4,1
    3208:	02078793          	addi	a5,a5,32
    320c:	001e0e13          	addi	t3,t3,1
    3210:	2acc8263          	beq	s9,a2,34b4 <game_run.constprop.0+0x650>
    3214:	00068f13          	mv	t5,a3
    3218:	de0c90e3          	bnez	s9,2ff8 <game_run.constprop.0+0x194>
    321c:	ff700813          	li	a6,-9
    3220:	02000c13          	li	s8,32
    3224:	02000313          	li	t1,32
    3228:	df9ff06f          	j	3020 <game_run.constprop.0+0x1bc>
    322c:	ffe78513          	addi	a0,a5,-2
    3230:	00300e13          	li	t3,3
    3234:	f4ae68e3          	bltu	t3,a0,3184 <game_run.constprop.0+0x320>
    3238:	07f00513          	li	a0,127
    323c:	0ff00e13          	li	t3,255
    3240:	f65ff06f          	j	31a4 <game_run.constprop.0+0x340>
    3244:	fe060e13          	addi	t3,a2,-32
    3248:	03ce0e33          	mul	t3,t3,t3
    324c:	2a300493          	li	s1,675
    3250:	fe078513          	addi	a0,a5,-32
    3254:	02a50533          	mul	a0,a0,a0
    3258:	01c50533          	add	a0,a0,t3
    325c:	f2a4c4e3          	blt	s1,a0,3184 <game_run.constprop.0+0x320>
    3260:	0ff00413          	li	s0,255
    3264:	16a45663          	bge	s0,a0,33d0 <game_run.constprop.0+0x56c>
    3268:	01f00513          	li	a0,31
    326c:	00a70023          	sb	a0,0(a4)
    3270:	07800513          	li	a0,120
    3274:	00a700a3          	sb	a0,1(a4)
    3278:	00178793          	addi	a5,a5,1
    327c:	00270713          	addi	a4,a4,2
    3280:	00168693          	addi	a3,a3,1
    3284:	fcf316e3          	bne	t1,a5,3250 <game_run.constprop.0+0x3ec>
    3288:	00160613          	addi	a2,a2,1
    328c:	013f0f33          	add	t5,t5,s3
    3290:	001f8f93          	addi	t6,t6,1
    3294:	e6cc12e3          	bne	s8,a2,30f8 <game_run.constprop.0+0x294>
    3298:	f35ff06f          	j	31cc <game_run.constprop.0+0x368>
    329c:	01412e03          	lw	t3,20(sp)
    32a0:	ff800513          	li	a0,-8
    32a4:	00700593          	li	a1,7
    32a8:	01f00893          	li	a7,31
    32ac:	0027d693          	srli	a3,a5,0x2
    32b0:	02de0463          	beq	t3,a3,32d8 <game_run.constprop.0+0x474>
    32b4:	00de06b3          	add	a3,t3,a3
    32b8:	02b68063          	beq	a3,a1,32d8 <game_run.constprop.0+0x474>
    32bc:	01170023          	sb	a7,0(a4)
    32c0:	00a700a3          	sb	a0,1(a4)
    32c4:	00178793          	addi	a5,a5,1
    32c8:	00270713          	addi	a4,a4,2
    32cc:	ee6788e3          	beq	a5,t1,31bc <game_run.constprop.0+0x358>
    32d0:	0027d693          	srli	a3,a5,0x2
    32d4:	fede10e3          	bne	t3,a3,32b4 <game_run.constprop.0+0x450>
    32d8:	00070023          	sb	zero,0(a4)
    32dc:	00a700a3          	sb	a0,1(a4)
    32e0:	00178793          	addi	a5,a5,1
    32e4:	00270713          	addi	a4,a4,2
    32e8:	fcf312e3          	bne	t1,a5,32ac <game_run.constprop.0+0x448>
    32ec:	ed1ff06f          	j	31bc <game_run.constprop.0+0x358>
    32f0:	00300513          	li	a0,3
    32f4:	8e0ff0ef          	jal	ra,23d4 <stop>
    32f8:	e8fbe6e3          	bltu	s7,a5,3184 <game_run.constprop.0+0x320>
    32fc:	00600413          	li	s0,6
    3300:	0287d533          	divu	a0,a5,s0
    3304:	00ae8533          	add	a0,t4,a0
    3308:	08454503          	lbu	a0,132(a0)
    330c:	e6050ce3          	beqz	a0,3184 <game_run.constprop.0+0x320>
    3310:	00d00e13          	li	t3,13
    3314:	e6ce68e3          	bltu	t3,a2,3184 <game_run.constprop.0+0x320>
    3318:	0287fe33          	remu	t3,a5,s0
    331c:	00500493          	li	s1,5
    3320:	e69e02e3          	beq	t3,s1,3184 <game_run.constprop.0+0x320>
    3324:	fbf50513          	addi	a0,a0,-65
    3328:	02012403          	lw	s0,32(sp)
    332c:	00351493          	slli	s1,a0,0x3
    3330:	40a48533          	sub	a0,s1,a0
    3334:	00a40533          	add	a0,s0,a0
    3338:	01250533          	add	a0,a0,s2
    333c:	0a854503          	lbu	a0,168(a0)
    3340:	01000493          	li	s1,16
    3344:	01c4d4b3          	srl	s1,s1,t3
    3348:	00957533          	and	a0,a0,s1
    334c:	e2050ce3          	beqz	a0,3184 <game_run.constprop.0+0x320>
    3350:	01600493          	li	s1,22
    3354:	0fd00513          	li	a0,253
    3358:	02000e13          	li	t3,32
    335c:	e49c94e3          	bne	s9,s1,31a4 <game_run.constprop.0+0x340>
    3360:	00700513          	li	a0,7
    3364:	0e000e13          	li	t3,224
    3368:	e3dff06f          	j	31a4 <game_run.constprop.0+0x340>
    336c:	1602d503          	lhu	a0,352(t0)
    3370:	0027de13          	srli	t3,a5,0x2
    3374:	41ca0e33          	sub	t3,s4,t3
    3378:	41c55533          	sra	a0,a0,t3
    337c:	00157513          	andi	a0,a0,1
    3380:	e00502e3          	beqz	a0,3184 <game_run.constprop.0+0x320>
    3384:	0cf00513          	li	a0,207
    3388:	0fb00e13          	li	t3,251
    338c:	e19ff06f          	j	31a4 <game_run.constprop.0+0x340>
    3390:	03900513          	li	a0,57
    3394:	0c900e13          	li	t3,201
    3398:	e0dff06f          	j	31a4 <game_run.constprop.0+0x340>
    339c:	01812483          	lw	s1,24(sp)
    33a0:	03100513          	li	a0,49
    33a4:	de9540e3          	blt	a0,s1,3184 <game_run.constprop.0+0x320>
    33a8:	00800513          	li	a0,8
    33ac:	08955263          	bge	a0,s1,3430 <game_run.constprop.0+0x5cc>
    33b0:	02412503          	lw	a0,36(sp)
    33b4:	ffc55503          	lhu	a0,-4(a0)
    33b8:	0ff57e13          	zext.b	t3,a0
    33bc:	00855513          	srli	a0,a0,0x8
    33c0:	de5ff06f          	j	31a4 <game_run.constprop.0+0x340>
    33c4:	0ff00513          	li	a0,255
    33c8:	0e000e13          	li	t3,224
    33cc:	dd9ff06f          	j	31a4 <game_run.constprop.0+0x340>
    33d0:	00070023          	sb	zero,0(a4)
    33d4:	ffd00513          	li	a0,-3
    33d8:	e9dff06f          	j	3274 <game_run.constprop.0+0x410>
    33dc:	41f5d493          	srai	s1,a1,0x1f
    33e0:	41fe5413          	srai	s0,t3,0x1f
    33e4:	00912c23          	sw	s1,24(sp)
    33e8:	01c44e33          	xor	t3,s0,t3
    33ec:	05c12023          	sw	t3,64(sp)
    33f0:	01812e03          	lw	t3,24(sp)
    33f4:	00b4c4b3          	xor	s1,s1,a1
    33f8:	41c484b3          	sub	s1,s1,t3
    33fc:	04012e03          	lw	t3,64(sp)
    3400:	408e0e33          	sub	t3,t3,s0
    3404:	01c484b3          	add	s1,s1,t3
    3408:	029cca63          	blt	s9,s1,343c <game_run.constprop.0+0x5d8>
    340c:	07f00e13          	li	t3,127
    3410:	01c70023          	sb	t3,0(a4)
    3414:	00600e13          	li	t3,6
    3418:	01c700a3          	sb	t3,1(a4)
    341c:	00178793          	addi	a5,a5,1
    3420:	00270713          	addi	a4,a4,2
    3424:	00168693          	addi	a3,a3,1
    3428:	d2f316e3          	bne	t1,a5,3154 <game_run.constprop.0+0x2f0>
    342c:	d91ff06f          	j	31bc <game_run.constprop.0+0x358>
    3430:	0ff00513          	li	a0,255
    3434:	0ff00e13          	li	t3,255
    3438:	d6dff06f          	j	31a4 <game_run.constprop.0+0x340>
    343c:	01f00e13          	li	t3,31
    3440:	01c70023          	sb	t3,0(a4)
    3444:	ff800e13          	li	t3,-8
    3448:	fd1ff06f          	j	3418 <game_run.constprop.0+0x5b4>
    344c:	000e0813          	mv	a6,t3
    3450:	02000c13          	li	s8,32
    3454:	02000313          	li	t1,32
    3458:	bc9ff06f          	j	3020 <game_run.constprop.0+0x1bc>
    345c:	07cdfae3          	bgeu	s11,t3,3cd0 <game_run.constprop.0+0xe6c>
    3460:	01500693          	li	a3,21
    3464:	000e0813          	mv	a6,t3
    3468:	00dc9c63          	bne	s9,a3,3480 <game_run.constprop.0+0x61c>
    346c:	05812583          	lw	a1,88(sp)
    3470:	01000a93          	li	s5,16
    3474:	2d000c13          	li	s8,720
    3478:	00400313          	li	t1,4
    347c:	bbdff06f          	j	3038 <game_run.constprop.0+0x1d4>
    3480:	01000c13          	li	s8,16
    3484:	01000313          	li	t1,16
    3488:	b996fce3          	bgeu	a3,s9,3020 <game_run.constprop.0+0x1bc>
    348c:	000016b7          	lui	a3,0x1
    3490:	80068593          	addi	a1,a3,-2048 # 800 <CUSTOM2+0x7a5>
    3494:	01e586b3          	add	a3,a1,t5
    3498:	0000c637          	lui	a2,0xc
    349c:	08000a93          	li	s5,128
    34a0:	01000c13          	li	s8,16
    34a4:	04000313          	li	t1,64
    34a8:	b8d67ee3          	bgeu	a2,a3,3044 <game_run.constprop.0+0x1e0>
    34ac:	00400513          	li	a0,4
    34b0:	f25fe0ef          	jal	ra,23d4 <stop>
    34b4:	000107b7          	lui	a5,0x10
    34b8:	40d78ab3          	sub	s5,a5,a3
    34bc:	02012783          	lw	a5,32(sp)
    34c0:	00048593          	mv	a1,s1
    34c4:	008004b7          	lui	s1,0x800
    34c8:	009684b3          	add	s1,a3,s1
    34cc:	1747af83          	lw	t6,372(a5) # 10174 <game_runtime.c.454fdb9f+0x64fb>
    34d0:	17478693          	addi	a3,a5,372
    34d4:	40050a13          	addi	s4,a0,1024
    34d8:	000fc783          	lbu	a5,0(t6)
    34dc:	34050713          	addi	a4,a0,832
    34e0:	00050993          	mv	s3,a0
    34e4:	00000393          	li	t2,0
    34e8:	01000413          	li	s0,16
    34ec:	81f00b93          	li	s7,-2017
    34f0:	f0100c13          	li	s8,-255
    34f4:	00100c93          	li	s9,1
    34f8:	00c00613          	li	a2,12
    34fc:	01900293          	li	t0,25
    3500:	00d00913          	li	s2,13
    3504:	00058313          	mv	t1,a1
    3508:	000a0513          	mv	a0,s4
    350c:	00000813          	li	a6,0
    3510:	16078863          	beqz	a5,3680 <game_run.constprop.0+0x81c>
    3514:	00180813          	addi	a6,a6,1
    3518:	010f87b3          	add	a5,t6,a6
    351c:	0007c783          	lbu	a5,0(a5)
    3520:	fe079ae3          	bnez	a5,3514 <game_run.constprop.0+0x6b0>
    3524:	00181e13          	slli	t3,a6,0x1
    3528:	010e0e33          	add	t3,t3,a6
    352c:	003e1093          	slli	ra,t3,0x3
    3530:	00f08093          	addi	ra,ra,15
    3534:	ff00f093          	andi	ra,ra,-16
    3538:	00409f13          	slli	t5,ra,0x4
    353c:	007f05b3          	add	a1,t5,t2
    3540:	002e1e13          	slli	t3,t3,0x2
    3544:	f6bae4e3          	bltu	s5,a1,34ac <game_run.constprop.0+0x648>
    3548:	01e487b3          	add	a5,s1,t5
    354c:	00778eb3          	add	t4,a5,t2
    3550:	0097ba33          	sltu	s4,a5,s1
    3554:	00feb7b3          	sltu	a5,t4,a5
    3558:	014787b3          	add	a5,a5,s4
    355c:	f40798e3          	bnez	a5,34ac <game_run.constprop.0+0x648>
    3560:	100007b7          	lui	a5,0x10000
    3564:	f5d7e4e3          	bltu	a5,t4,34ac <game_run.constprop.0+0x648>
    3568:	009383b3          	add	t2,t2,s1
    356c:	00772023          	sw	t2,0(a4)
    3570:	00172223          	sw	ra,4(a4)
    3574:	01c71423          	sh	t3,8(a4)
    3578:	00871523          	sh	s0,10(a4)
    357c:	01771623          	sh	s7,12(a4)
    3580:	01871723          	sh	s8,14(a4)
    3584:	01972823          	sw	s9,16(a4)
    3588:	00072a23          	sw	zero,20(a4)
    358c:	00072c23          	sw	zero,24(a4)
    3590:	00072e23          	sw	zero,28(a4)
    3594:	00038793          	mv	a5,t2
    3598:	01e38eb3          	add	t4,t2,t5
    359c:	000f0863          	beqz	t5,35ac <game_run.constprop.0+0x748>
    35a0:	00078023          	sb	zero,0(a5) # 10000000 <__freertos_irq_stack_top+0xffe5f30>
    35a4:	00178793          	addi	a5,a5,1
    35a8:	fefe9ce3          	bne	t4,a5,35a0 <game_run.constprop.0+0x73c>
    35ac:	00000e93          	li	t4,0
    35b0:	00000f13          	li	t5,0
    35b4:	0a0e0663          	beqz	t3,3660 <game_run.constprop.0+0x7fc>
    35b8:	00612e23          	sw	t1,28(sp)
    35bc:	01312c23          	sw	s3,24(sp)
    35c0:	02a12223          	sw	a0,36(sp)
    35c4:	00070313          	mv	t1,a4
    35c8:	001edb13          	srli	s6,t4,0x1
    35cc:	01e38733          	add	a4,t2,t5
    35d0:	00000793          	li	a5,0
    35d4:	01612a23          	sw	s6,20(sp)
    35d8:	02c7da33          	divu	s4,a5,a2
    35dc:	81f00513          	li	a0,-2017
    35e0:	050a7a63          	bgeu	s4,a6,3634 <game_run.constprop.0+0x7d0>
    35e4:	02c7f9b3          	remu	s3,a5,a2
    35e8:	053de663          	bltu	s11,s3,3634 <game_run.constprop.0+0x7d0>
    35ec:	014f8a33          	add	s4,t6,s4
    35f0:	000a4a03          	lbu	s4,0(s4)
    35f4:	fbfa0a13          	addi	s4,s4,-65
    35f8:	0ffa7b13          	zext.b	s6,s4
    35fc:	0362ec63          	bltu	t0,s6,3634 <game_run.constprop.0+0x7d0>
    3600:	03d96a63          	bltu	s2,t4,3634 <game_run.constprop.0+0x7d0>
    3604:	003a1b13          	slli	s6,s4,0x3
    3608:	414b0a33          	sub	s4,s6,s4
    360c:	02012b03          	lw	s6,32(sp)
    3610:	0019d993          	srli	s3,s3,0x1
    3614:	013459b3          	srl	s3,s0,s3
    3618:	014b0a33          	add	s4,s6,s4
    361c:	01412b03          	lw	s6,20(sp)
    3620:	016a0a33          	add	s4,s4,s6
    3624:	18ca4a03          	lbu	s4,396(s4)
    3628:	013a7a33          	and	s4,s4,s3
    362c:	000a0463          	beqz	s4,3634 <game_run.constprop.0+0x7d0>
    3630:	7ff00513          	li	a0,2047
    3634:	00a71023          	sh	a0,0(a4)
    3638:	00178793          	addi	a5,a5,1
    363c:	00270713          	addi	a4,a4,2
    3640:	f9c79ce3          	bne	a5,t3,35d8 <game_run.constprop.0+0x774>
    3644:	001e8e93          	addi	t4,t4,1
    3648:	001f0f33          	add	t5,t5,ra
    364c:	f68e9ee3          	bne	t4,s0,35c8 <game_run.constprop.0+0x764>
    3650:	00030713          	mv	a4,t1
    3654:	01812983          	lw	s3,24(sp)
    3658:	02412503          	lw	a0,36(sp)
    365c:	01c12303          	lw	t1,28(sp)
    3660:	02070713          	addi	a4,a4,32
    3664:	00468693          	addi	a3,a3,4
    3668:	04e50063          	beq	a0,a4,36a8 <game_run.constprop.0+0x844>
    366c:	0006af83          	lw	t6,0(a3)
    3670:	00058393          	mv	t2,a1
    3674:	00000813          	li	a6,0
    3678:	000fc783          	lbu	a5,0(t6)
    367c:	e8079ce3          	bnez	a5,3514 <game_run.constprop.0+0x6b0>
    3680:	e27ae6e3          	bltu	s5,t2,34ac <game_run.constprop.0+0x648>
    3684:	00038593          	mv	a1,t2
    3688:	00000f13          	li	t5,0
    368c:	00000093          	li	ra,0
    3690:	00000e13          	li	t3,0
    3694:	ed5ff06f          	j	3568 <game_run.constprop.0+0x704>
    3698:	00b00813          	li	a6,11
    369c:	02000c13          	li	s8,32
    36a0:	02000313          	li	t1,32
    36a4:	97dff06f          	j	3020 <game_run.constprop.0+0x1bc>
    36a8:	000096b7          	lui	a3,0x9
    36ac:	0000c737          	lui	a4,0xc
    36b0:	000017b7          	lui	a5,0x1
    36b4:	00d986b3          	add	a3,s3,a3
    36b8:	00e98733          	add	a4,s3,a4
    36bc:	84178793          	addi	a5,a5,-1983 # 841 <CUSTOM2+0x7e6>
    36c0:	02000613          	li	a2,32
    36c4:	00088813          	mv	a6,a7
    36c8:	01332823          	sw	s3,16(t1)
    36cc:	00c32a23          	sw	a2,20(t1)
    36d0:	00a32c23          	sw	a0,24(t1)
    36d4:	02d32023          	sw	a3,32(t1)
    36d8:	02e32223          	sw	a4,36(t1)
    36dc:	02f31623          	sh	a5,44(t1)
    36e0:	020307a3          	sb	zero,47(t1)
    36e4:	008508b7          	lui	a7,0x850
    36e8:	03030593          	addi	a1,t1,48
    36ec:	00081e63          	bnez	a6,3708 <game_run.constprop.0+0x8a4>
    36f0:	00100813          	li	a6,1
    36f4:	8d1ff06f          	j	2fc4 <game_run.constprop.0+0x160>
    36f8:	ff800813          	li	a6,-8
    36fc:	04000c13          	li	s8,64
    3700:	04000313          	li	t1,64
    3704:	91dff06f          	j	3020 <game_run.constprop.0+0x1bc>
    3708:	0ff0000f          	fence
    370c:	0000500f          	.word	0x0000500f
    3710:	0ff0000f          	fence
    3714:	f8100737          	lui	a4,0xf8100
    3718:	00c72683          	lw	a3,12(a4) # f810000c <__freertos_irq_stack_top+0xf80e5f3c>
    371c:	0016f693          	andi	a3,a3,1
    3720:	04069863          	bnez	a3,3770 <game_run.constprop.0+0x90c>
    3724:	002006b7          	lui	a3,0x200
    3728:	04d72023          	sw	a3,64(a4)
    372c:	003c26b7          	lui	a3,0x3c2
    3730:	04d72223          	sw	a3,68(a4)
    3734:	0ff0000f          	fence
    3738:	00c72683          	lw	a3,12(a4)
    373c:	0016f693          	andi	a3,a3,1
    3740:	02069863          	bnez	a3,3770 <game_run.constprop.0+0x90c>
    3744:	07072e23          	sw	a6,124(a4)
    3748:	0ff0000f          	fence
    374c:	00001737          	lui	a4,0x1
    3750:	2d000693          	li	a3,720
    3754:	0ac10813          	addi	a6,sp,172
    3758:	a0070713          	addi	a4,a4,-1536 # a00 <CUSTOM2+0x9a5>
    375c:	50000613          	li	a2,1280
    3760:	002005b7          	lui	a1,0x200
    3764:	f8100537          	lui	a0,0xf8100
    3768:	909fd0ef          	jal	ra,1070 <engine_fill_submit>
    376c:	0a050c63          	beqz	a0,3824 <game_run.constprop.0+0x9c0>
    3770:	00500513          	li	a0,5
    3774:	c61fe0ef          	jal	ra,23d4 <stop>
    3778:	001fd893          	srli	a7,t6,0x1
    377c:	01000a13          	li	s4,16
    3780:	01800513          	li	a0,24
    3784:	00188893          	addi	a7,a7,1 # 850001 <__freertos_irq_stack_top+0x835f31>
    3788:	00200493          	li	s1,2
    378c:	fff00e13          	li	t3,-1
    3790:	ff800913          	li	s2,-8
    3794:	00068593          	mv	a1,a3
    3798:	0206cc63          	bltz	a3,37d0 <game_run.constprop.0+0x96c>
    379c:	03f56e63          	bltu	a0,t6,37d8 <game_run.constprop.0+0x974>
    37a0:	02b8ec63          	bltu	a7,a1,37d8 <game_run.constprop.0+0x974>
    37a4:	06b4d263          	bge	s1,a1,3808 <game_run.constprop.0+0x9a4>
    37a8:	07f00593          	li	a1,127
    37ac:	00b70023          	sb	a1,0(a4)
    37b0:	00600593          	li	a1,6
    37b4:	00b700a3          	sb	a1,1(a4)
    37b8:	00178793          	addi	a5,a5,1
    37bc:	00270713          	addi	a4,a4,2
    37c0:	00168693          	addi	a3,a3,1 # 3c2001 <__freertos_irq_stack_top+0x3a7f31>
    37c4:	9ef30ce3          	beq	t1,a5,31bc <game_run.constprop.0+0x358>
    37c8:	00068593          	mv	a1,a3
    37cc:	fc06d8e3          	bgez	a3,379c <game_run.constprop.0+0x938>
    37d0:	40fa05b3          	sub	a1,s4,a5
    37d4:	fdf576e3          	bgeu	a0,t6,37a0 <game_run.constprop.0+0x93c>
    37d8:	01f00593          	li	a1,31
    37dc:	00b70023          	sb	a1,0(a4)
    37e0:	012700a3          	sb	s2,1(a4)
    37e4:	00178793          	addi	a5,a5,1
    37e8:	00270713          	addi	a4,a4,2
    37ec:	00168693          	addi	a3,a3,1
    37f0:	faf312e3          	bne	t1,a5,3794 <game_run.constprop.0+0x930>
    37f4:	00160613          	addi	a2,a2,1 # c001 <game_runtime.c.454fdb9f+0x2388>
    37f8:	013f0f33          	add	t5,t5,s3
    37fc:	001f8f93          	addi	t6,t6,1
    3800:	8ecc1ce3          	bne	s8,a2,30f8 <game_run.constprop.0+0x294>
    3804:	9c9ff06f          	j	31cc <game_run.constprop.0+0x368>
    3808:	01c70023          	sb	t3,0(a4)
    380c:	01c700a3          	sb	t3,1(a4)
    3810:	00178793          	addi	a5,a5,1
    3814:	00270713          	addi	a4,a4,2
    3818:	00168693          	addi	a3,a3,1
    381c:	f6f31ce3          	bne	t1,a5,3794 <game_run.constprop.0+0x930>
    3820:	99dff06f          	j	31bc <game_run.constprop.0+0x358>
    3824:	0ac12783          	lw	a5,172(sp)
    3828:	f8100737          	lui	a4,0xf8100
    382c:	03872683          	lw	a3,56(a4) # f8100038 <__freertos_irq_stack_top+0xf80e5f68>
    3830:	40f686b3          	sub	a3,a3,a5
    3834:	fe06cce3          	bltz	a3,382c <game_run.constprop.0+0x9c8>
    3838:	0ff0000f          	fence
    383c:	08472683          	lw	a3,132(a4)
    3840:	08072703          	lw	a4,128(a4)
    3844:	46069e63          	bnez	a3,3cc0 <game_run.constprop.0+0xe5c>
    3848:	f8101737          	lui	a4,0xf8101
    384c:	00072683          	lw	a3,0(a4) # f8101000 <__freertos_irq_stack_top+0xf80e6f30>
    3850:	445357b7          	lui	a5,0x44535
    3854:	03178793          	addi	a5,a5,49 # 44535031 <__freertos_irq_stack_top+0x4451af61>
    3858:	58f694e3          	bne	a3,a5,45e0 <game_run.constprop.0+0x177c>
    385c:	00472683          	lw	a3,4(a4)
    3860:	000307b7          	lui	a5,0x30
    3864:	56f69ee3          	bne	a3,a5,45e0 <game_run.constprop.0+0x177c>
    3868:	00872783          	lw	a5,8(a4)
    386c:	0097f793          	andi	a5,a5,9
    3870:	560798e3          	bnez	a5,45e0 <game_run.constprop.0+0x177c>
    3874:	00c72783          	lw	a5,12(a4)
    3878:	01072603          	lw	a2,16(a4)
    387c:	560782e3          	beqz	a5,45e0 <game_run.constprop.0+0x177c>
    3880:	560600e3          	beqz	a2,45e0 <game_run.constprop.0+0x177c>
    3884:	00001837          	lui	a6,0x1
    3888:	00179793          	slli	a5,a5,0x1
    388c:	a0080813          	addi	a6,a6,-1536 # a00 <CUSTOM2+0x9a5>
    3890:	54f868e3          	bltu	a6,a5,45e0 <game_run.constprop.0+0x177c>
    3894:	fff60613          	addi	a2,a2,-1
    3898:	00261693          	slli	a3,a2,0x2
    389c:	00c68533          	add	a0,a3,a2
    38a0:	01e65593          	srli	a1,a2,0x1e
    38a4:	ffe00637          	lui	a2,0xffe00
    38a8:	00d536b3          	sltu	a3,a0,a3
    38ac:	fff60613          	addi	a2,a2,-1 # ffdfffff <__freertos_irq_stack_top+0xffde5f2f>
    38b0:	00c78633          	add	a2,a5,a2
    38b4:	00b686b3          	add	a3,a3,a1
    38b8:	00f637b3          	sltu	a5,a2,a5
    38bc:	00951593          	slli	a1,a0,0x9
    38c0:	00969693          	slli	a3,a3,0x9
    38c4:	01755513          	srli	a0,a0,0x17
    38c8:	00d566b3          	or	a3,a0,a3
    38cc:	00c58633          	add	a2,a1,a2
    38d0:	40f007b3          	neg	a5,a5
    38d4:	00b635b3          	sltu	a1,a2,a1
    38d8:	40d787b3          	sub	a5,a5,a3
    38dc:	50b792e3          	bne	a5,a1,45e0 <game_run.constprop.0+0x177c>
    38e0:	ffc007b7          	lui	a5,0xffc00
    38e4:	ffe78793          	addi	a5,a5,-2 # ffbffffe <__freertos_irq_stack_top+0xffbe5f2e>
    38e8:	4ec7fce3          	bgeu	a5,a2,45e0 <game_run.constprop.0+0x177c>
    38ec:	002007b7          	lui	a5,0x200
    38f0:	00f72a23          	sw	a5,20(a4)
    38f4:	004007b7          	lui	a5,0x400
    38f8:	00f72c23          	sw	a5,24(a4)
    38fc:	01072e23          	sw	a6,28(a4)
    3900:	02072023          	sw	zero,32(a4)
    3904:	0ff0000f          	fence
    3908:	00100793          	li	a5,1
    390c:	02f72223          	sw	a5,36(a4)
    3910:	0ff0000f          	fence
    3914:	f8101637          	lui	a2,0xf8101
    3918:	00862783          	lw	a5,8(a2) # f8101008 <__freertos_irq_stack_top+0xf80e6f38>
    391c:	0087f713          	andi	a4,a5,8
    3920:	fe071ce3          	bnez	a4,3918 <game_run.constprop.0+0xab4>
    3924:	0107f713          	andi	a4,a5,16
    3928:	4a0718e3          	bnez	a4,45d8 <game_run.constprop.0+0x1774>
    392c:	0017f793          	andi	a5,a5,1
    3930:	fe0784e3          	beqz	a5,3918 <game_run.constprop.0+0xab4>
    3934:	02f12a23          	sw	a5,52(sp)
    3938:	f81007b7          	lui	a5,0xf8100
    393c:	00c7a703          	lw	a4,12(a5) # f810000c <__freertos_irq_stack_top+0xf80e5f3c>
    3940:	00177713          	andi	a4,a4,1
    3944:	3a071263          	bnez	a4,3ce8 <game_run.constprop.0+0xe84>
    3948:	008006b7          	lui	a3,0x800
    394c:	04d7a423          	sw	a3,72(a5)
    3950:	00890737          	lui	a4,0x890
    3954:	04e7a623          	sw	a4,76(a5)
    3958:	0ff0000f          	fence
    395c:	00c7a703          	lw	a4,12(a5)
    3960:	00177713          	andi	a4,a4,1
    3964:	38071263          	bnez	a4,3ce8 <game_run.constprop.0+0xe84>
    3968:	00700713          	li	a4,7
    396c:	0ae7a423          	sw	a4,168(a5)
    3970:	0ff0000f          	fence
    3974:	0047a583          	lw	a1,4(a5)
    3978:	00050737          	lui	a4,0x50
    397c:	36e59663          	bne	a1,a4,3ce8 <game_run.constprop.0+0xe84>
    3980:	00c7a703          	lw	a4,12(a5)
    3984:	00177713          	andi	a4,a4,1
    3988:	36071063          	bnez	a4,3ce8 <game_run.constprop.0+0xe84>
    398c:	0cd7a823          	sw	a3,208(a5)
    3990:	00804737          	lui	a4,0x804
    3994:	0ce7aa23          	sw	a4,212(a5)
    3998:	04000713          	li	a4,64
    399c:	0ce7ac23          	sw	a4,216(a5)
    39a0:	0ff0000f          	fence
    39a4:	f81026b7          	lui	a3,0xf8102
    39a8:	00400713          	li	a4,4
    39ac:	02e6a223          	sw	a4,36(a3) # f8102024 <__freertos_irq_stack_top+0xf80e7f54>
    39b0:	00200713          	li	a4,2
    39b4:	02e6a423          	sw	a4,40(a3)
    39b8:	10000513          	li	a0,256
    39bc:	02a6a623          	sw	a0,44(a3)
    39c0:	0ff0000f          	fence
    39c4:	00300713          	li	a4,3
    39c8:	02e6a023          	sw	a4,32(a3)
    39cc:	0ff0000f          	fence
    39d0:	00100713          	li	a4,1
    39d4:	02e6aa23          	sw	a4,52(a3)
    39d8:	0ff0000f          	fence
    39dc:	f8b0c5b7          	lui	a1,0xf8b0c
    39e0:	ff85a403          	lw	s0,-8(a1) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1f28>
    39e4:	ff85a803          	lw	a6,-8(a1)
    39e8:	0cd12e23          	sw	a3,220(sp)
    39ec:	04c12683          	lw	a3,76(sp)
    39f0:	0cf12a23          	sw	a5,212(sp)
    39f4:	000e17b7          	lui	a5,0xe1
    39f8:	0cc12c23          	sw	a2,216(sp)
    39fc:	0ed12023          	sw	a3,224(sp)
    3a00:	0e012223          	sw	zero,228(sp)
    3a04:	0e012423          	sw	zero,232(sp)
    3a08:	0e012623          	sw	zero,236(sp)
    3a0c:	0e012823          	sw	zero,240(sp)
    3a10:	0e012a23          	sw	zero,244(sp)
    3a14:	0e012c23          	sw	zero,248(sp)
    3a18:	0ef12e23          	sw	a5,252(sp)
    3a1c:	10012023          	sw	zero,256(sp)
    3a20:	10012223          	sw	zero,260(sp)
    3a24:	10012423          	sw	zero,264(sp)
    3a28:	ff85a783          	lw	a5,-8(a1)
    3a2c:	00a00737          	lui	a4,0xa00
    3a30:	465257b7          	lui	a5,0x46525
    3a34:	d3778793          	addi	a5,a5,-713 # 46524d37 <__freertos_irq_stack_top+0x4650ac67>
    3a38:	00f72023          	sw	a5,0(a4) # a00000 <__freertos_irq_stack_top+0x9e5f30>
    3a3c:	000017b7          	lui	a5,0x1
    3a40:	00a72223          	sw	a0,4(a4)
    3a44:	80078793          	addi	a5,a5,-2048 # 800 <CUSTOM2+0x7a5>
    3a48:	00f72423          	sw	a5,8(a4)
    3a4c:	00072623          	sw	zero,12(a4)
    3a50:	00d72823          	sw	a3,16(a4)
    3a54:	50000793          	li	a5,1280
    3a58:	00f72a23          	sw	a5,20(a4)
    3a5c:	2d000793          	li	a5,720
    3a60:	00f72c23          	sw	a5,24(a4)
    3a64:	06862683          	lw	a3,104(a2)
    3a68:	00c007b7          	lui	a5,0xc00
    3a6c:	00b00637          	lui	a2,0xb00
    3a70:	00d72e23          	sw	a3,28(a4)
    3a74:	494e5737          	lui	a4,0x494e5
    3a78:	03570713          	addi	a4,a4,53 # 494e5035 <__freertos_irq_stack_top+0x494caf65>
    3a7c:	00e7a023          	sw	a4,0(a5) # c00000 <__freertos_irq_stack_top+0xbe5f30>
    3a80:	01353737          	lui	a4,0x1353
    3a84:	83970713          	addi	a4,a4,-1991 # 1352839 <__freertos_irq_stack_top+0x1338769>
    3a88:	00e7a223          	sw	a4,4(a5)
    3a8c:	00010737          	lui	a4,0x10
    3a90:	00e7a423          	sw	a4,8(a5)
    3a94:	0007a623          	sw	zero,12(a5)
    3a98:	0007a823          	sw	zero,16(a5)
    3a9c:	03c00713          	li	a4,60
    3aa0:	00e7aa23          	sw	a4,20(a5)
    3aa4:	04812703          	lw	a4,72(sp)
    3aa8:	20000793          	li	a5,512
    3aac:	000046b7          	lui	a3,0x4
    3ab0:	34f72a23          	sw	a5,852(a4) # 10354 <game_runtime.c.454fdb9f+0x66db>
    3ab4:	00000793          	li	a5,0
    3ab8:	00279713          	slli	a4,a5,0x2
    3abc:	00c70733          	add	a4,a4,a2
    3ac0:	00f72023          	sw	a5,0(a4)
    3ac4:	00178793          	addi	a5,a5,1
    3ac8:	fed798e3          	bne	a5,a3,3ab8 <game_run.constprop.0+0xc54>
    3acc:	04c12703          	lw	a4,76(sp)
    3ad0:	03c00793          	li	a5,60
    3ad4:	04012a23          	sw	zero,84(sp)
    3ad8:	02f757b3          	divu	a5,a4,a5
    3adc:	02012823          	sw	zero,48(sp)
    3ae0:	02012223          	sw	zero,36(sp)
    3ae4:	02012623          	sw	zero,44(sp)
    3ae8:	00012c23          	sw	zero,24(sp)
    3aec:	00012e23          	sw	zero,28(sp)
    3af0:	04012c23          	sw	zero,88(sp)
    3af4:	04012e23          	sw	zero,92(sp)
    3af8:	00200a93          	li	s5,2
    3afc:	00200b13          	li	s6,2
    3b00:	fff00993          	li	s3,-1
    3b04:	06f12c23          	sw	a5,120(sp)
    3b08:	8c818793          	addi	a5,gp,-1848 # 6d38 <records>
    3b0c:	08f12623          	sw	a5,140(sp)
    3b10:	000077b7          	lui	a5,0x7
    3b14:	b6878793          	addi	a5,a5,-1176 # 6b68 <ys.0>
    3b18:	08f12823          	sw	a5,144(sp)
    3b1c:	0d410513          	addi	a0,sp,212
    3b20:	8d9fe0ef          	jal	ra,23f8 <service_frame>
    3b24:	f8b0c7b7          	lui	a5,0xf8b0c
    3b28:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1f28>
    3b2c:	00100a13          	li	s4,1
    3b30:	f8102637          	lui	a2,0xf8102
    3b34:	06f12023          	sw	a5,96(sp)
    3b38:	01462623          	sw	s4,12(a2) # f810200c <__freertos_irq_stack_top+0xf80e7f3c>
    3b3c:	0ff0000f          	fence
    3b40:	408787b3          	sub	a5,a5,s0
    3b44:	00479713          	slli	a4,a5,0x4
    3b48:	40f706b3          	sub	a3,a4,a5
    3b4c:	00d73733          	sltu	a4,a4,a3
    3b50:	01c7d793          	srli	a5,a5,0x1c
    3b54:	40e787b3          	sub	a5,a5,a4
    3b58:	05812583          	lw	a1,88(sp)
    3b5c:	00269713          	slli	a4,a3,0x2
    3b60:	00279793          	slli	a5,a5,0x2
    3b64:	01e6d693          	srli	a3,a3,0x1e
    3b68:	00f6e7b3          	or	a5,a3,a5
    3b6c:	05c12683          	lw	a3,92(sp)
    3b70:	00b70bb3          	add	s7,a4,a1
    3b74:	00ebb733          	sltu	a4,s7,a4
    3b78:	00d787b3          	add	a5,a5,a3
    3b7c:	01062403          	lw	s0,16(a2)
    3b80:	00f70933          	add	s2,a4,a5
    3b84:	01462883          	lw	a7,20(a2)
    3b88:	01c12783          	lw	a5,28(sp)
    3b8c:	01862803          	lw	a6,24(a2)
    3b90:	04c12483          	lw	s1,76(sp)
    3b94:	0117e7b3          	or	a5,a5,a7
    3b98:	00f12e23          	sw	a5,28(sp)
    3b9c:	01812783          	lw	a5,24(sp)
    3ba0:	00048613          	mv	a2,s1
    3ba4:	00000693          	li	a3,0
    3ba8:	0107e7b3          	or	a5,a5,a6
    3bac:	00090593          	mv	a1,s2
    3bb0:	000b8513          	mv	a0,s7
    3bb4:	00f12c23          	sw	a5,24(sp)
    3bb8:	200020ef          	jal	ra,5db8 <__udivdi3>
    3bbc:	00050793          	mv	a5,a0
    3bc0:	00090593          	mv	a1,s2
    3bc4:	00048613          	mv	a2,s1
    3bc8:	00000693          	li	a3,0
    3bcc:	000b8513          	mv	a0,s7
    3bd0:	00078913          	mv	s2,a5
    3bd4:	69c020ef          	jal	ra,6270 <__umoddi3>
    3bd8:	04a12c23          	sw	a0,88(sp)
    3bdc:	04b12e23          	sw	a1,92(sp)
    3be0:	1f2a76e3          	bgeu	s4,s2,45cc <game_run.constprop.0+0x1768>
    3be4:	01c12c03          	lw	s8,28(sp)
    3be8:	01812483          	lw	s1,24(sp)
    3bec:	02412d83          	lw	s11,36(sp)
    3bf0:	000c0d13          	mv	s10,s8
    3bf4:	05412c03          	lw	s8,84(sp)
    3bf8:	00090c93          	mv	s9,s2
    3bfc:	00c00bb7          	lui	s7,0xc00
    3c00:	00100a13          	li	s4,1
    3c04:	f8b0c937          	lui	s2,0xf8b0c
    3c08:	0d410513          	addi	a0,sp,212
    3c0c:	fecfe0ef          	jal	ra,23f8 <service_frame>
    3c10:	000107b7          	lui	a5,0x10
    3c14:	1afc78e3          	bgeu	s8,a5,45c4 <game_run.constprop.0+0x1760>
    3c18:	004c0793          	addi	a5,s8,4
    3c1c:	00479713          	slli	a4,a5,0x4
    3c20:	00470793          	addi	a5,a4,4
    3c24:	00eb8733          	add	a4,s7,a4
    3c28:	01872023          	sw	s8,0(a4)
    3c2c:	00fb86b3          	add	a3,s7,a5
    3c30:	00478713          	addi	a4,a5,4 # 10004 <game_runtime.c.454fdb9f+0x638b>
    3c34:	0086a023          	sw	s0,0(a3) # 4000 <game_run.constprop.0+0x119c>
    3c38:	00eb8733          	add	a4,s7,a4
    3c3c:	00878793          	addi	a5,a5,8
    3c40:	01a72023          	sw	s10,0(a4)
    3c44:	00fb87b3          	add	a5,s7,a5
    3c48:	0097a023          	sw	s1,0(a5)
    3c4c:	0330000f          	fence	rw,rw
    3c50:	001c0c13          	addi	s8,s8,1
    3c54:	018ba623          	sw	s8,12(s7) # c0000c <__freertos_irq_stack_top+0xbe5f3c>
    3c58:	03c12783          	lw	a5,60(sp)
    3c5c:	10c10613          	addi	a2,sp,268
    3c60:	000d0593          	mv	a1,s10
    3c64:	00040513          	mv	a0,s0
    3c68:	0427c483          	lbu	s1,66(a5)
    3c6c:	b61fd0ef          	jal	ra,17cc <game_step_events.constprop.0>
    3c70:	02c12603          	lw	a2,44(sp)
    3c74:	10c12683          	lw	a3,268(sp)
    3c78:	03c12783          	lw	a5,60(sp)
    3c7c:	00d606b3          	add	a3,a2,a3
    3c80:	0427c703          	lbu	a4,66(a5)
    3c84:	ff892783          	lw	a5,-8(s2) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1f28>
    3c88:	02d12623          	sw	a3,44(sp)
    3c8c:	11012683          	lw	a3,272(sp)
    3c90:	03012603          	lw	a2,48(sp)
    3c94:	00dd8db3          	add	s11,s11,a3
    3c98:	11412683          	lw	a3,276(sp)
    3c9c:	00d606b3          	add	a3,a2,a3
    3ca0:	02d12823          	sw	a3,48(sp)
    3ca4:	58971c63          	bne	a4,s1,423c <game_run.constprop.0+0x13d8>
    3ca8:	100d7493          	andi	s1,s10,256
    3cac:	58049863          	bnez	s1,423c <game_run.constprop.0+0x13d8>
    3cb0:	fffc8c93          	addi	s9,s9,-1
    3cb4:	020c8e63          	beqz	s9,3cf0 <game_run.constprop.0+0xe8c>
    3cb8:	00000d13          	li	s10,0
    3cbc:	f4dff06f          	j	3c08 <game_run.constprop.0+0xda4>
    3cc0:	40e787b3          	sub	a5,a5,a4
    3cc4:	b807c2e3          	bltz	a5,3848 <game_run.constprop.0+0x9e4>
    3cc8:	00100513          	li	a0,1
    3ccc:	f08fe0ef          	jal	ra,23d4 <stop>
    3cd0:	000e0813          	mv	a6,t3
    3cd4:	28000593          	li	a1,640
    3cd8:	02000a93          	li	s5,32
    3cdc:	01400c13          	li	s8,20
    3ce0:	00c00313          	li	t1,12
    3ce4:	b54ff06f          	j	3038 <game_run.constprop.0+0x1d4>
    3ce8:	00800513          	li	a0,8
    3cec:	ee8fe0ef          	jal	ra,23d4 <stop>
    3cf0:	00912c23          	sw	s1,24(sp)
    3cf4:	01912e23          	sw	s9,28(sp)
    3cf8:	05812a23          	sw	s8,84(sp)
    3cfc:	03b12223          	sw	s11,36(sp)
    3d00:	0d410513          	addi	a0,sp,212
    3d04:	ef4fe0ef          	jal	ra,23f8 <service_frame>
    3d08:	03c12783          	lw	a5,60(sp)
    3d0c:	00c7a783          	lw	a5,12(a5)
    3d10:	09378ce3          	beq	a5,s3,45a8 <game_run.constprop.0+0x1744>
    3d14:	10812783          	lw	a5,264(sp)
    3d18:	080790e3          	bnez	a5,4598 <game_run.constprop.0+0x1734>
    3d1c:	0e812783          	lw	a5,232(sp)
    3d20:	62078c63          	beqz	a5,4358 <game_run.constprop.0+0x14f4>
    3d24:	0e412783          	lw	a5,228(sp)
    3d28:	0017c793          	xori	a5,a5,1
    3d2c:	02f12023          	sw	a5,32(sp)
    3d30:	02012703          	lw	a4,32(sp)
    3d34:	08c12683          	lw	a3,140(sp)
    3d38:	00871793          	slli	a5,a4,0x8
    3d3c:	04f12023          	sw	a5,64(sp)
    3d40:	00f687b3          	add	a5,a3,a5
    3d44:	10e12223          	sw	a4,260(sp)
    3d48:	10078713          	addi	a4,a5,256
    3d4c:	0007a023          	sw	zero,0(a5)
    3d50:	00478793          	addi	a5,a5,4
    3d54:	fef71ce3          	bne	a4,a5,3d4c <game_run.constprop.0+0xee8>
    3d58:	02012783          	lw	a5,32(sp)
    3d5c:	03000813          	li	a6,48
    3d60:	00001437          	lui	s0,0x1
    3d64:	03078833          	mul	a6,a5,a6
    3d68:	f8b0c7b7          	lui	a5,0xf8b0c
    3d6c:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1f28>
    3d70:	87240693          	addi	a3,s0,-1934 # 872 <CUSTOM2+0x817>
    3d74:	10c10513          	addi	a0,sp,268
    3d78:	06f12223          	sw	a5,100(sp)
    3d7c:	04812783          	lw	a5,72(sp)
    3d80:	01078833          	add	a6,a5,a6
    3d84:	38882783          	lw	a5,904(a6)
    3d88:	39882703          	lw	a4,920(a6)
    3d8c:	38c82603          	lw	a2,908(a6)
    3d90:	00078593          	mv	a1,a5
    3d94:	04f12223          	sw	a5,68(sp)
    3d98:	39c82783          	lw	a5,924(a6)
    3d9c:	39082b03          	lw	s6,912(a6)
    3da0:	fb0fd0ef          	jal	ra,1550 <engine_tiles_begin.constprop.0>
    3da4:	5a051663          	bnez	a0,4350 <game_run.constprop.0+0x14ec>
    3da8:	04412783          	lw	a5,68(sp)
    3dac:	58078e63          	beqz	a5,4348 <game_run.constprop.0+0x14e4>
    3db0:	580b0c63          	beqz	s6,4348 <game_run.constprop.0+0x14e4>
    3db4:	03c12703          	lw	a4,60(sp)
    3db8:	83040413          	addi	s0,s0,-2000
    3dbc:	03475783          	lhu	a5,52(a4)
    3dc0:	02078793          	addi	a5,a5,32
    3dc4:	58f46263          	bltu	s0,a5,4348 <game_run.constprop.0+0x14e4>
    3dc8:	03c75783          	lhu	a5,60(a4)
    3dcc:	13412703          	lw	a4,308(sp)
    3dd0:	14c12683          	lw	a3,332(sp)
    3dd4:	00e12a23          	sw	a4,20(sp)
    3dd8:	52078e63          	beqz	a5,4314 <game_run.constprop.0+0x14b0>
    3ddc:	00ff07b7          	lui	a5,0xff0
    3de0:	00178713          	addi	a4,a5,1 # ff0001 <__freertos_irq_stack_top+0xfd5f31>
    3de4:	004007b7          	lui	a5,0x400
    3de8:	1c078793          	addi	a5,a5,448 # 4001c0 <__freertos_irq_stack_top+0x3e60f0>
    3dec:	00fb2023          	sw	a5,0(s6)
    3df0:	ff0007b7          	lui	a5,0xff000
    3df4:	00178793          	addi	a5,a5,1 # ff000001 <__freertos_irq_stack_top+0xfefe5f31>
    3df8:	00eb2223          	sw	a4,4(s6)
    3dfc:	000b2423          	sw	zero,8(s6)
    3e00:	00fb2623          	sw	a5,12(s6)
    3e04:	13c12983          	lw	s3,316(sp)
    3e08:	4e069063          	bnez	a3,42e8 <game_run.constprop.0+0x1484>
    3e0c:	01412783          	lw	a5,20(sp)
    3e10:	48f9f663          	bgeu	s3,a5,429c <game_run.constprop.0+0x1438>
    3e14:	00098663          	beqz	s3,3e20 <game_run.constprop.0+0xfbc>
    3e18:	14012303          	lw	t1,320(sp)
    3e1c:	48031063          	bnez	t1,429c <game_run.constprop.0+0x1438>
    3e20:	12012903          	lw	s2,288(sp)
    3e24:	00100713          	li	a4,1
    3e28:	10c12783          	lw	a5,268(sp)
    3e2c:	12812803          	lw	a6,296(sp)
    3e30:	12412503          	lw	a0,292(sp)
    3e34:	14812603          	lw	a2,328(sp)
    3e38:	47277c63          	bgeu	a4,s2,42b0 <game_run.constprop.0+0x144c>
    3e3c:	0287d583          	lhu	a1,40(a5)
    3e40:	46058863          	beqz	a1,42b0 <game_run.constprop.0+0x144c>
    3e44:	02a7d883          	lhu	a7,42(a5)
    3e48:	46088463          	beqz	a7,42b0 <game_run.constprop.0+0x144c>
    3e4c:	02e7c303          	lbu	t1,46(a5)
    3e50:	00300713          	li	a4,3
    3e54:	44676e63          	bltu	a4,t1,42b0 <game_run.constprop.0+0x144c>
    3e58:	0207a703          	lw	a4,32(a5)
    3e5c:	07f77713          	andi	a4,a4,127
    3e60:	44071863          	bnez	a4,42b0 <game_run.constprop.0+0x144c>
    3e64:	0247a703          	lw	a4,36(a5)
    3e68:	00f77e13          	andi	t3,a4,15
    3e6c:	440e1263          	bnez	t3,42b0 <game_run.constprop.0+0x144c>
    3e70:	00159e13          	slli	t3,a1,0x1
    3e74:	43c76e63          	bltu	a4,t3,42b0 <game_run.constprop.0+0x144c>
    3e78:	0347a703          	lw	a4,52(a5)
    3e7c:	42071a63          	bnez	a4,42b0 <game_run.constprop.0+0x144c>
    3e80:	0387a703          	lw	a4,56(a5)
    3e84:	42071663          	bnez	a4,42b0 <game_run.constprop.0+0x144c>
    3e88:	03c7a703          	lw	a4,60(a5)
    3e8c:	42071263          	bnez	a4,42b0 <game_run.constprop.0+0x144c>
    3e90:	1c058593          	addi	a1,a1,448
    3e94:	00b55463          	bge	a0,a1,3e9c <game_run.constprop.0+0x1038>
    3e98:	00050593          	mv	a1,a0
    3e9c:	1c000713          	li	a4,448
    3ea0:	3cb75463          	bge	a4,a1,4268 <game_run.constprop.0+0x1404>
    3ea4:	04088893          	addi	a7,a7,64
    3ea8:	01185463          	bge	a6,a7,3eb0 <game_run.constprop.0+0x104c>
    3eac:	00080893          	mv	a7,a6
    3eb0:	04000713          	li	a4,64
    3eb4:	3b175a63          	bge	a4,a7,4268 <game_run.constprop.0+0x1404>
    3eb8:	e4058713          	addi	a4,a1,-448
    3ebc:	fc088e13          	addi	t3,a7,-64
    3ec0:	03c70733          	mul	a4,a4,t3
    3ec4:	00e60733          	add	a4,a2,a4
    3ec8:	00c77463          	bgeu	a4,a2,3ed0 <game_run.constprop.0+0x106c>
    3ecc:	fff00713          	li	a4,-1
    3ed0:	14e12423          	sw	a4,328(sp)
    3ed4:	00237313          	andi	t1,t1,2
    3ed8:	02f7c603          	lbu	a2,47(a5)
    3edc:	00030463          	beqz	t1,3ee4 <game_run.constprop.0+0x1080>
    3ee0:	38060263          	beqz	a2,4264 <game_run.constprop.0+0x1400>
    3ee4:	fff58713          	addi	a4,a1,-1
    3ee8:	fff88613          	addi	a2,a7,-1
    3eec:	00675713          	srli	a4,a4,0x6
    3ef0:	00665613          	srli	a2,a2,0x6
    3ef4:	ffa70313          	addi	t1,a4,-6
    3ef8:	02c30333          	mul	t1,t1,a2
    3efc:	11c12583          	lw	a1,284(sp)
    3f00:	14412883          	lw	a7,324(sp)
    3f04:	13812483          	lw	s1,312(sp)
    3f08:	00399e13          	slli	t3,s3,0x3
    3f0c:	fff00e93          	li	t4,-1
    3f10:	00198993          	addi	s3,s3,1
    3f14:	01c58e33          	add	t3,a1,t3
    3f18:	01de2023          	sw	t4,0(t3)
    3f1c:	13312e23          	sw	s3,316(sp)
    3f20:	14012023          	sw	zero,320(sp)
    3f24:	41148eb3          	sub	t4,s1,a7
    3f28:	11812c83          	lw	s9,280(sp)
    3f2c:	12c12d83          	lw	s11,300(sp)
    3f30:	3a6ee263          	bltu	t4,t1,42d4 <game_run.constprop.0+0x1470>
    3f34:	01130333          	add	t1,t1,a7
    3f38:	01071f13          	slli	t5,a4,0x10
    3f3c:	01061e93          	slli	t4,a2,0x10
    3f40:	14612223          	sw	t1,324(sp)
    3f44:	03412303          	lw	t1,52(sp)
    3f48:	007f6893          	ori	a7,t5,7
    3f4c:	001eee93          	ori	t4,t4,1
    3f50:	011e2023          	sw	a7,0(t3)
    3f54:	01de2223          	sw	t4,4(t3)
    3f58:	000d8e13          	mv	t3,s11
    3f5c:	002e1893          	slli	a7,t3,0x2
    3f60:	011c88b3          	add	a7,s9,a7
    3f64:	00700e93          	li	t4,7
    3f68:	01c8af03          	lw	t5,28(a7)
    3f6c:	00488893          	addi	a7,a7,4
    3f70:	001e8e93          	addi	t4,t4,1
    3f74:	001f0f13          	addi	t5,t5,1
    3f78:	01e8ac23          	sw	t5,24(a7)
    3f7c:	ffd776e3          	bgeu	a4,t4,3f68 <game_run.constprop.0+0x1104>
    3f80:	00130313          	addi	t1,t1,1
    3f84:	01be0e33          	add	t3,t3,s11
    3f88:	fc667ae3          	bgeu	a2,t1,3f5c <game_run.constprop.0+0x10f8>
    3f8c:	13c12983          	lw	s3,316(sp)
    3f90:	14812603          	lw	a2,328(sp)
    3f94:	14412883          	lw	a7,324(sp)
    3f98:	03412703          	lw	a4,52(sp)
    3f9c:	00017337          	lui	t1,0x17
    3fa0:	00098293          	mv	t0,s3
    3fa4:	00068f13          	mv	t5,a3
    3fa8:	07c30d13          	addi	s10,t1,124 # 1707c <game_runtime.c.454fdb9f+0xd403>
    3fac:	00060093          	mv	ra,a2
    3fb0:	02012423          	sw	zero,40(sp)
    3fb4:	00000b93          	li	s7,0
    3fb8:	00000c13          	li	s8,0
    3fbc:	00000f93          	li	t6,0
    3fc0:	02c12c23          	sw	a2,56(sp)
    3fc4:	06d12423          	sw	a3,104(sp)
    3fc8:	03c12683          	lw	a3,60(sp)
    3fcc:	0346d303          	lhu	t1,52(a3)
    3fd0:	02812683          	lw	a3,40(sp)
    3fd4:	6866f463          	bgeu	a3,t1,465c <game_run.constprop.0+0x17f8>
    3fd8:	000d5603          	lhu	a2,0(s10)
    3fdc:	05012683          	lw	a3,80(sp)
    3fe0:	00561413          	slli	s0,a2,0x5
    3fe4:	00868333          	add	t1,a3,s0
    3fe8:	01a34e03          	lbu	t3,26(t1)
    3fec:	00100693          	li	a3,1
    3ff0:	66de0263          	beq	t3,a3,4654 <game_run.constprop.0+0x17f0>
    3ff4:	01b34383          	lbu	t2,27(t1)
    3ff8:	00238393          	addi	t2,t2,2
    3ffc:	05012683          	lw	a3,80(sp)
    4000:	00868333          	add	t1,a3,s0
    4004:	00032e83          	lw	t4,0(t1)
    4008:	620ece63          	bltz	t4,4644 <game_run.constprop.0+0x17e0>
    400c:	408ede93          	srai	t4,t4,0x8
    4010:	04412303          	lw	t1,68(sp)
    4014:	00539693          	slli	a3,t2,0x5
    4018:	00d30ab3          	add	s5,t1,a3
    401c:	05012303          	lw	t1,80(sp)
    4020:	008ada03          	lhu	s4,8(s5)
    4024:	00830333          	add	t1,t1,s0
    4028:	00432e03          	lw	t3,4(t1)
    402c:	001a5313          	srli	t1,s4,0x1
    4030:	406e8333          	sub	t1,t4,t1
    4034:	600e4063          	bltz	t3,4634 <game_run.constprop.0+0x17d0>
    4038:	408e5e13          	srai	t3,t3,0x8
    403c:	006a0a33          	add	s4,s4,t1
    4040:	5b405a63          	blez	s4,45f4 <game_run.constprop.0+0x1790>
    4044:	00aada03          	lhu	s4,10(s5)
    4048:	001a5e93          	srli	t4,s4,0x1
    404c:	41de0eb3          	sub	t4,t3,t4
    4050:	01da0a33          	add	s4,s4,t4
    4054:	5b405063          	blez	s4,45f4 <game_run.constprop.0+0x1790>
    4058:	3bf00e13          	li	t3,959
    405c:	586e4c63          	blt	t3,t1,45f4 <game_run.constprop.0+0x1790>
    4060:	2cf00e13          	li	t3,719
    4064:	59de4863          	blt	t3,t4,45f4 <game_run.constprop.0+0x1790>
    4068:	05012e03          	lw	t3,80(sp)
    406c:	00010a37          	lui	s4,0x10
    4070:	fffa0a13          	addi	s4,s4,-1 # ffff <game_runtime.c.454fdb9f+0x6386>
    4074:	008e0433          	add	s0,t3,s0
    4078:	01042403          	lw	s0,16(s0)
    407c:	00471e13          	slli	t3,a4,0x4
    4080:	01cb0e33          	add	t3,s6,t3
    4084:	00b41413          	slli	s0,s0,0xb
    4088:	00c46633          	or	a2,s0,a2
    408c:	01437a33          	and	s4,t1,s4
    4090:	010e9a93          	slli	s5,t4,0x10
    4094:	00ce2623          	sw	a2,12(t3)
    4098:	00ff0637          	lui	a2,0xff0
    409c:	015a6433          	or	s0,s4,s5
    40a0:	00c3ea33          	or	s4,t2,a2
    40a4:	008e2023          	sw	s0,0(t3)
    40a8:	014e2223          	sw	s4,4(t3)
    40ac:	00ee2423          	sw	a4,8(t3)
    40b0:	540f1063          	bnez	t5,45f0 <game_run.constprop.0+0x178c>
    40b4:	01412603          	lw	a2,20(sp)
    40b8:	52c2f863          	bgeu	t0,a2,45e8 <game_run.constprop.0+0x1784>
    40bc:	00028663          	beqz	t0,40c8 <game_run.constprop.0+0x1264>
    40c0:	14012e03          	lw	t3,320(sp)
    40c4:	53c76263          	bltu	a4,t3,45e8 <game_run.constprop.0+0x1784>
    40c8:	5323f063          	bgeu	t2,s2,45e8 <game_run.constprop.0+0x1784>
    40cc:	00d78e33          	add	t3,a5,a3
    40d0:	008e5383          	lhu	t2,8(t3)
    40d4:	50038a63          	beqz	t2,45e8 <game_run.constprop.0+0x1784>
    40d8:	00ae5403          	lhu	s0,10(t3)
    40dc:	50040663          	beqz	s0,45e8 <game_run.constprop.0+0x1784>
    40e0:	00ee4683          	lbu	a3,14(t3)
    40e4:	00300a13          	li	s4,3
    40e8:	50da6063          	bltu	s4,a3,45e8 <game_run.constprop.0+0x1784>
    40ec:	000e2a03          	lw	s4,0(t3)
    40f0:	07fa7a13          	andi	s4,s4,127
    40f4:	4e0a1a63          	bnez	s4,45e8 <game_run.constprop.0+0x1784>
    40f8:	004e2a03          	lw	s4,4(t3)
    40fc:	00fa7a93          	andi	s5,s4,15
    4100:	4e0a9463          	bnez	s5,45e8 <game_run.constprop.0+0x1784>
    4104:	00139a93          	slli	s5,t2,0x1
    4108:	4f5a6063          	bltu	s4,s5,45e8 <game_run.constprop.0+0x1784>
    410c:	014e2a03          	lw	s4,20(t3)
    4110:	4c0a1c63          	bnez	s4,45e8 <game_run.constprop.0+0x1784>
    4114:	018e2a03          	lw	s4,24(t3)
    4118:	4c0a1863          	bnez	s4,45e8 <game_run.constprop.0+0x1784>
    411c:	01ce2a03          	lw	s4,28(t3)
    4120:	4c0a1463          	bnez	s4,45e8 <game_run.constprop.0+0x1784>
    4124:	01031313          	slli	t1,t1,0x10
    4128:	41035313          	srai	t1,t1,0x10
    412c:	00030a13          	mv	s4,t1
    4130:	00035463          	bgez	t1,4138 <game_run.constprop.0+0x12d4>
    4134:	00000a13          	li	s4,0
    4138:	00638333          	add	t1,t2,t1
    413c:	00655463          	bge	a0,t1,4144 <game_run.constprop.0+0x12e0>
    4140:	00050313          	mv	t1,a0
    4144:	4c6a5463          	bge	s4,t1,460c <game_run.constprop.0+0x17a8>
    4148:	010e9e93          	slli	t4,t4,0x10
    414c:	410ede93          	srai	t4,t4,0x10
    4150:	000e8393          	mv	t2,t4
    4154:	000ed463          	bgez	t4,415c <game_run.constprop.0+0x12f8>
    4158:	00000393          	li	t2,0
    415c:	01d40eb3          	add	t4,s0,t4
    4160:	01d85463          	bge	a6,t4,4168 <game_run.constprop.0+0x1304>
    4164:	00080e93          	mv	t4,a6
    4168:	4bd3d263          	bge	t2,t4,460c <game_run.constprop.0+0x17a8>
    416c:	41430433          	sub	s0,t1,s4
    4170:	407e8ab3          	sub	s5,t4,t2
    4174:	03540433          	mul	s0,s0,s5
    4178:	00808433          	add	s0,ra,s0
    417c:	4a146863          	bltu	s0,ra,462c <game_run.constprop.0+0x17c8>
    4180:	00040093          	mv	ra,s0
    4184:	0026f413          	andi	s0,a3,2
    4188:	00fe4e03          	lbu	t3,15(t3)
    418c:	00040463          	beqz	s0,4194 <game_run.constprop.0+0x1330>
    4190:	460e0c63          	beqz	t3,4608 <game_run.constprop.0+0x17a4>
    4194:	00100413          	li	s0,1
    4198:	0063de13          	srli	t3,t2,0x6
    419c:	fff30313          	addi	t1,t1,-1
    41a0:	fffe8e93          	addi	t4,t4,-1
    41a4:	006a5a13          	srli	s4,s4,0x6
    41a8:	00635a93          	srli	s5,t1,0x6
    41ac:	006ed393          	srli	t2,t4,0x6
    41b0:	41440333          	sub	t1,s0,s4
    41b4:	41c40eb3          	sub	t4,s0,t3
    41b8:	007e8eb3          	add	t4,t4,t2
    41bc:	01530333          	add	t1,t1,s5
    41c0:	03d30333          	mul	t1,t1,t4
    41c4:	00329e93          	slli	t4,t0,0x3
    41c8:	fff00413          	li	s0,-1
    41cc:	01d58eb3          	add	t4,a1,t4
    41d0:	008ea023          	sw	s0,0(t4)
    41d4:	14e12023          	sw	a4,320(sp)
    41d8:	41148433          	sub	s0,s1,a7
    41dc:	00128293          	addi	t0,t0,1
    41e0:	6c646663          	bltu	s0,t1,48ac <game_run.constprop.0+0x1a48>
    41e4:	03be0c33          	mul	s8,t3,s11
    41e8:	010a9b93          	slli	s7,s5,0x10
    41ec:	01039413          	slli	s0,t2,0x10
    41f0:	01130333          	add	t1,t1,a7
    41f4:	014bebb3          	or	s7,s7,s4
    41f8:	01c46433          	or	s0,s0,t3
    41fc:	002a1893          	slli	a7,s4,0x2
    4200:	14612223          	sw	t1,324(sp)
    4204:	017ea023          	sw	s7,0(t4)
    4208:	008ea223          	sw	s0,4(t4)
    420c:	011c8333          	add	t1,s9,a7
    4210:	69c3e063          	bltu	t2,t3,4890 <game_run.constprop.0+0x1a2c>
    4214:	002c1693          	slli	a3,s8,0x2
    4218:	006686b3          	add	a3,a3,t1
    421c:	000a0613          	mv	a2,s4
    4220:	6acae063          	bltu	s5,a2,48c0 <game_run.constprop.0+0x1a5c>
    4224:	0006a883          	lw	a7,0(a3)
    4228:	00468693          	addi	a3,a3,4
    422c:	00160613          	addi	a2,a2,1 # ff0001 <__freertos_irq_stack_top+0xfd5f31>
    4230:	00188893          	addi	a7,a7,1
    4234:	ff16ae23          	sw	a7,-4(a3)
    4238:	fe9ff06f          	j	4220 <game_run.constprop.0+0x13bc>
    423c:	04812703          	lw	a4,72(sp)
    4240:	05812a23          	sw	s8,84(sp)
    4244:	03b12223          	sw	s11,36(sp)
    4248:	3e072023          	sw	zero,992(a4)
    424c:	06f12023          	sw	a5,96(sp)
    4250:	00012c23          	sw	zero,24(sp)
    4254:	00012e23          	sw	zero,28(sp)
    4258:	04012c23          	sw	zero,88(sp)
    425c:	04012e23          	sw	zero,92(sp)
    4260:	aa1ff06f          	j	3d00 <game_run.constprop.0+0xe9c>
    4264:	00070613          	mv	a2,a4
    4268:	11c12583          	lw	a1,284(sp)
    426c:	00399713          	slli	a4,s3,0x3
    4270:	fff00313          	li	t1,-1
    4274:	00198993          	addi	s3,s3,1
    4278:	00e58733          	add	a4,a1,a4
    427c:	14412883          	lw	a7,324(sp)
    4280:	11812c83          	lw	s9,280(sp)
    4284:	12c12d83          	lw	s11,300(sp)
    4288:	13812483          	lw	s1,312(sp)
    428c:	13312e23          	sw	s3,316(sp)
    4290:	14012023          	sw	zero,320(sp)
    4294:	00672023          	sw	t1,0(a4)
    4298:	d01ff06f          	j	3f98 <game_run.constprop.0+0x1134>
    429c:	10c12783          	lw	a5,268(sp)
    42a0:	12812803          	lw	a6,296(sp)
    42a4:	12412503          	lw	a0,292(sp)
    42a8:	14812603          	lw	a2,328(sp)
    42ac:	12012903          	lw	s2,288(sp)
    42b0:	ffe00713          	li	a4,-2
    42b4:	11c12583          	lw	a1,284(sp)
    42b8:	14412883          	lw	a7,324(sp)
    42bc:	11812c83          	lw	s9,280(sp)
    42c0:	12c12d83          	lw	s11,300(sp)
    42c4:	13812483          	lw	s1,312(sp)
    42c8:	14e12623          	sw	a4,332(sp)
    42cc:	ffe00693          	li	a3,-2
    42d0:	cc9ff06f          	j	3f98 <game_run.constprop.0+0x1134>
    42d4:	ffc00713          	li	a4,-4
    42d8:	14812603          	lw	a2,328(sp)
    42dc:	14e12623          	sw	a4,332(sp)
    42e0:	ffc00693          	li	a3,-4
    42e4:	cb5ff06f          	j	3f98 <game_run.constprop.0+0x1134>
    42e8:	10c12783          	lw	a5,268(sp)
    42ec:	12812803          	lw	a6,296(sp)
    42f0:	12412503          	lw	a0,292(sp)
    42f4:	14812603          	lw	a2,328(sp)
    42f8:	12012903          	lw	s2,288(sp)
    42fc:	11c12583          	lw	a1,284(sp)
    4300:	14412883          	lw	a7,324(sp)
    4304:	11812c83          	lw	s9,280(sp)
    4308:	12c12d83          	lw	s11,300(sp)
    430c:	13812483          	lw	s1,312(sp)
    4310:	c89ff06f          	j	3f98 <game_run.constprop.0+0x1134>
    4314:	13c12983          	lw	s3,316(sp)
    4318:	10c12783          	lw	a5,268(sp)
    431c:	12812803          	lw	a6,296(sp)
    4320:	12412503          	lw	a0,292(sp)
    4324:	14812603          	lw	a2,328(sp)
    4328:	12012903          	lw	s2,288(sp)
    432c:	11c12583          	lw	a1,284(sp)
    4330:	14412883          	lw	a7,324(sp)
    4334:	11812c83          	lw	s9,280(sp)
    4338:	12c12d83          	lw	s11,300(sp)
    433c:	13812483          	lw	s1,312(sp)
    4340:	00000713          	li	a4,0
    4344:	c59ff06f          	j	3f9c <game_run.constprop.0+0x1138>
    4348:	00d00513          	li	a0,13
    434c:	888fe0ef          	jal	ra,23d4 <stop>
    4350:	00e00513          	li	a0,14
    4354:	880fe0ef          	jal	ra,23d4 <stop>
    4358:	10012783          	lw	a5,256(sp)
    435c:	0017f793          	andi	a5,a5,1
    4360:	02f12023          	sw	a5,32(sp)
    4364:	9cdff06f          	j	3d30 <game_run.constprop.0+0xecc>
    4368:	00100793          	li	a5,1
    436c:	00038b93          	mv	s7,t2
    4370:	02f12423          	sw	a5,40(sp)
    4374:	00100993          	li	s3,1
    4378:	00100c13          	li	s8,1
    437c:	00138393          	addi	t2,t2,1
    4380:	010f0f13          	addi	t5,t5,16
    4384:	01008093          	addi	ra,ra,16
    4388:	000b0463          	beqz	s6,4390 <game_run.constprop.0+0x152c>
    438c:	37c0106f          	j	5708 <game_run.constprop.0+0x28a4>
    4390:	08812783          	lw	a5,136(sp)
    4394:	09412e03          	lw	t3,148(sp)
    4398:	020f8f93          	addi	t6,t6,32
    439c:	01d78ab3          	add	s5,a5,t4
    43a0:	001e0e13          	addi	t3,t3,1
    43a4:	00600793          	li	a5,6
    43a8:	00fe0463          	beq	t3,a5,43b0 <game_run.constprop.0+0x154c>
    43ac:	1d80106f          	j	5584 <game_run.constprop.0+0x2720>
    43b0:	02812783          	lw	a5,40(sp)
    43b4:	03812b03          	lw	s6,56(sp)
    43b8:	00078463          	beqz	a5,43c0 <game_run.constprop.0+0x155c>
    43bc:	15412223          	sw	s4,324(sp)
    43c0:	00098463          	beqz	s3,43c8 <game_run.constprop.0+0x1564>
    43c4:	15a12423          	sw	s10,328(sp)
    43c8:	000c0663          	beqz	s8,43d4 <game_run.constprop.0+0x1570>
    43cc:	15712023          	sw	s7,320(sp)
    43d0:	13112e23          	sw	a7,316(sp)
    43d4:	00060463          	beqz	a2,43dc <game_run.constprop.0+0x1578>
    43d8:	14d12623          	sw	a3,332(sp)
    43dc:	f60ac6e3          	bltz	s5,4348 <game_run.constprop.0+0x14e4>
    43e0:	02012703          	lw	a4,32(sp)
    43e4:	03000793          	li	a5,48
    43e8:	04812503          	lw	a0,72(sp)
    43ec:	02f707b3          	mul	a5,a4,a5
    43f0:	04012683          	lw	a3,64(sp)
    43f4:	f8b0c5b7          	lui	a1,0xf8b0c
    43f8:	ff85a703          	lw	a4,-8(a1) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1f28>
    43fc:	00d50833          	add	a6,a0,a3
    4400:	06412683          	lw	a3,100(sp)
    4404:	0a082423          	sw	zero,168(a6)
    4408:	0a012e23          	sw	zero,188(sp)
    440c:	40d706b3          	sub	a3,a4,a3
    4410:	18d82823          	sw	a3,400(a6)
    4414:	00f509b3          	add	s3,a0,a5
    4418:	3959aa23          	sw	s5,916(s3)
    441c:	ff85aa03          	lw	s4,-8(a1)
    4420:	02878793          	addi	a5,a5,40
    4424:	ba018593          	addi	a1,gp,-1120 # 7010 <scenes>
    4428:	40ea0733          	sub	a4,s4,a4
    442c:	0d410693          	addi	a3,sp,212
    4430:	0bc10613          	addi	a2,sp,188
    4434:	00f585b3          	add	a1,a1,a5
    4438:	10c10513          	addi	a0,sp,268
    443c:	18e82a23          	sw	a4,404(a6)
    4440:	85dfe0ef          	jal	ra,2c9c <engine_tiles_finish.constprop.0>
    4444:	00051463          	bnez	a0,444c <game_run.constprop.0+0x15e8>
    4448:	1590106f          	j	5da0 <engine.c.abacf3a2+0x2ba>
    444c:	ffc00713          	li	a4,-4
    4450:	f0e510e3          	bne	a0,a4,4350 <game_run.constprop.0+0x14ec>
    4454:	04412503          	lw	a0,68(sp)
    4458:	000a8613          	mv	a2,s5
    445c:	000b0593          	mv	a1,s6
    4460:	3a098323          	sb	zero,934(s3)
    4464:	f9dfc0ef          	jal	ra,1400 <work_size>
    4468:	0aa12e23          	sw	a0,188(sp)
    446c:	02012783          	lw	a5,32(sp)
    4470:	03000693          	li	a3,48
    4474:	04812503          	lw	a0,72(sp)
    4478:	02d786b3          	mul	a3,a5,a3
    447c:	03c12783          	lw	a5,60(sp)
    4480:	f8b0c5b7          	lui	a1,0xf8b0c
    4484:	ff85a603          	lw	a2,-8(a1) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1f28>
    4488:	00c7a983          	lw	s3,12(a5)
    448c:	04012783          	lw	a5,64(sp)
    4490:	41460633          	sub	a2,a2,s4
    4494:	0bc12703          	lw	a4,188(sp)
    4498:	00f507b3          	add	a5,a0,a5
    449c:	18c7ac23          	sw	a2,408(a5)
    44a0:	00d506b3          	add	a3,a0,a3
    44a4:	3a06a683          	lw	a3,928(a3)
    44a8:	00050613          	mv	a2,a0
    44ac:	02c12503          	lw	a0,44(sp)
    44b0:	0ad7a823          	sw	a3,176(a5)
    44b4:	02412683          	lw	a3,36(sp)
    44b8:	0aa7ac23          	sw	a0,184(a5)
    44bc:	07812503          	lw	a0,120(sp)
    44c0:	0ad7ae23          	sw	a3,188(a5)
    44c4:	03012683          	lw	a3,48(sp)
    44c8:	0b37a223          	sw	s3,164(a5)
    44cc:	0b57a623          	sw	s5,172(a5)
    44d0:	0ae7aa23          	sw	a4,180(a5)
    44d4:	0cd7a023          	sw	a3,192(a5)
    44d8:	ff85a683          	lw	a3,-8(a1)
    44dc:	0ca7ac23          	sw	a0,216(a5)
    44e0:	06412503          	lw	a0,100(sp)
    44e4:	00060593          	mv	a1,a2
    44e8:	33062603          	lw	a2,816(a2)
    44ec:	40a686b3          	sub	a3,a3,a0
    44f0:	0cd7a223          	sw	a3,196(a5)
    44f4:	04060863          	beqz	a2,4544 <game_run.constprop.0+0x16e0>
    44f8:	3345a503          	lw	a0,820(a1)
    44fc:	3385a603          	lw	a2,824(a1)
    4500:	33c5a783          	lw	a5,828(a1)
    4504:	02a706b3          	mul	a3,a4,a0
    4508:	00f607b3          	add	a5,a2,a5
    450c:	00c7b5b3          	sltu	a1,a5,a2
    4510:	02a73633          	mulhu	a2,a4,a0
    4514:	0ff68713          	addi	a4,a3,255
    4518:	00d736b3          	sltu	a3,a4,a3
    451c:	00875713          	srli	a4,a4,0x8
    4520:	00c686b3          	add	a3,a3,a2
    4524:	01869613          	slli	a2,a3,0x18
    4528:	00e66733          	or	a4,a2,a4
    452c:	00f707b3          	add	a5,a4,a5
    4530:	0086d693          	srli	a3,a3,0x8
    4534:	00e7b733          	sltu	a4,a5,a4
    4538:	00b686b3          	add	a3,a3,a1
    453c:	00d70733          	add	a4,a4,a3
    4540:	00070463          	beqz	a4,4548 <game_run.constprop.0+0x16e4>
    4544:	fff00793          	li	a5,-1
    4548:	04012683          	lw	a3,64(sp)
    454c:	04812703          	lw	a4,72(sp)
    4550:	00d70733          	add	a4,a4,a3
    4554:	03c12683          	lw	a3,60(sp)
    4558:	0cf72a23          	sw	a5,212(a4)
    455c:	f8b0c7b7          	lui	a5,0xf8b0c
    4560:	0426cb03          	lbu	s6,66(a3)
    4564:	0436ca83          	lbu	s5,67(a3)
    4568:	ff87a683          	lw	a3,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1f28>
    456c:	0ff0000f          	fence
    4570:	0000500f          	.word	0x0000500f
    4574:	0ff0000f          	fence
    4578:	ff87a783          	lw	a5,-8(a5)
    457c:	00100613          	li	a2,1
    4580:	10c12423          	sw	a2,264(sp)
    4584:	40d787b3          	sub	a5,a5,a3
    4588:	18f72e23          	sw	a5,412(a4)
    458c:	02012823          	sw	zero,48(sp)
    4590:	02012223          	sw	zero,36(sp)
    4594:	02012623          	sw	zero,44(sp)
    4598:	0d410513          	addi	a0,sp,212
    459c:	e5dfd0ef          	jal	ra,23f8 <service_frame>
    45a0:	06012403          	lw	s0,96(sp)
    45a4:	d78ff06f          	j	3b1c <game_run.constprop.0+0xcb8>
    45a8:	03c12783          	lw	a5,60(sp)
    45ac:	0427c783          	lbu	a5,66(a5)
    45b0:	f7679263          	bne	a5,s6,3d14 <game_run.constprop.0+0xeb0>
    45b4:	03c12783          	lw	a5,60(sp)
    45b8:	0437c783          	lbu	a5,67(a5)
    45bc:	f5579c63          	bne	a5,s5,3d14 <game_run.constprop.0+0xeb0>
    45c0:	fd9ff06f          	j	4598 <game_run.constprop.0+0x1734>
    45c4:	014ba823          	sw	s4,16(s7)
    45c8:	e90ff06f          	j	3c58 <game_run.constprop.0+0xdf4>
    45cc:	f2090a63          	beqz	s2,3d00 <game_run.constprop.0+0xe9c>
    45d0:	03412903          	lw	s2,52(sp)
    45d4:	e10ff06f          	j	3be4 <game_run.constprop.0+0xd80>
    45d8:	00700513          	li	a0,7
    45dc:	df9fd0ef          	jal	ra,23d4 <stop>
    45e0:	00600513          	li	a0,6
    45e4:	df1fd0ef          	jal	ra,23d4 <stop>
    45e8:	00100f93          	li	t6,1
    45ec:	ffe00f13          	li	t5,-2
    45f0:	00170713          	addi	a4,a4,1
    45f4:	02812683          	lw	a3,40(sp)
    45f8:	002d0d13          	addi	s10,s10,2
    45fc:	00168693          	addi	a3,a3,1
    4600:	02d12423          	sw	a3,40(sp)
    4604:	9c5ff06f          	j	3fc8 <game_run.constprop.0+0x1164>
    4608:	00100b93          	li	s7,1
    460c:	00329313          	slli	t1,t0,0x3
    4610:	00658333          	add	t1,a1,t1
    4614:	fff00e13          	li	t3,-1
    4618:	14e12023          	sw	a4,320(sp)
    461c:	01c32023          	sw	t3,0(t1)
    4620:	00128293          	addi	t0,t0,1
    4624:	00100c13          	li	s8,1
    4628:	fc9ff06f          	j	45f0 <game_run.constprop.0+0x178c>
    462c:	fff00093          	li	ra,-1
    4630:	b55ff06f          	j	4184 <game_run.constprop.0+0x1320>
    4634:	fffe4e13          	not	t3,t3
    4638:	008e5e13          	srli	t3,t3,0x8
    463c:	fffe4e13          	not	t3,t3
    4640:	9fdff06f          	j	403c <game_run.constprop.0+0x11d8>
    4644:	fffece93          	not	t4,t4
    4648:	008ede93          	srli	t4,t4,0x8
    464c:	fffece93          	not	t4,t4
    4650:	9c1ff06f          	j	4010 <game_run.constprop.0+0x11ac>
    4654:	00600393          	li	t2,6
    4658:	9a5ff06f          	j	3ffc <game_run.constprop.0+0x1198>
    465c:	03812603          	lw	a2,56(sp)
    4660:	06812683          	lw	a3,104(sp)
    4664:	220b9e63          	bnez	s7,48a0 <game_run.constprop.0+0x1a3c>
    4668:	000c0663          	beqz	s8,4674 <game_run.constprop.0+0x1810>
    466c:	12512e23          	sw	t0,316(sp)
    4670:	00028993          	mv	s3,t0
    4674:	7c0f9a63          	bnez	t6,4e48 <game_run.constprop.0+0x1fe4>
    4678:	03c12e03          	lw	t3,60(sp)
    467c:	043e4303          	lbu	t1,67(t3)
    4680:	26031663          	bnez	t1,48ec <game_run.constprop.0+0x1a88>
    4684:	046e4303          	lbu	t1,70(t3)
    4688:	00031c63          	bnez	t1,46a0 <game_run.constprop.0+0x183c>
    468c:	038e5303          	lhu	t1,56(t3)
    4690:	00030863          	beqz	t1,46a0 <game_run.constprop.0+0x183c>
    4694:	00ce2303          	lw	t1,12(t3)
    4698:	00437313          	andi	t1,t1,4
    469c:	24031863          	bnez	t1,48ec <game_run.constprop.0+0x1a88>
    46a0:	03c12303          	lw	t1,60(sp)
    46a4:	02c32e83          	lw	t4,44(t1)
    46a8:	00471313          	slli	t1,a4,0x4
    46ac:	006b0333          	add	t1,s6,t1
    46b0:	7e0ec063          	bltz	t4,4e90 <game_run.constprop.0+0x202c>
    46b4:	408ede93          	srai	t4,t4,0x8
    46b8:	03c12e03          	lw	t3,60(sp)
    46bc:	ff0e8e93          	addi	t4,t4,-16
    46c0:	030e2e03          	lw	t3,48(t3)
    46c4:	7a0e4e63          	bltz	t3,4e80 <game_run.constprop.0+0x201c>
    46c8:	408e5e13          	srai	t3,t3,0x8
    46cc:	00010f37          	lui	t5,0x10
    46d0:	ff0e0e13          	addi	t3,t3,-16
    46d4:	ffff0f13          	addi	t5,t5,-1 # ffff <game_runtime.c.454fdb9f+0x6386>
    46d8:	01eeff33          	and	t5,t4,t5
    46dc:	010e1f93          	slli	t6,t3,0x10
    46e0:	01ff6f33          	or	t5,t5,t6
    46e4:	01e32023          	sw	t5,0(t1)
    46e8:	00ff0f37          	lui	t5,0xff0
    46ec:	01e32223          	sw	t5,4(t1)
    46f0:	ff000f37          	lui	t5,0xff000
    46f4:	002f0f13          	addi	t5,t5,2 # ff000002 <__freertos_irq_stack_top+0xfefe5f32>
    46f8:	00e32423          	sw	a4,8(t1)
    46fc:	01e32623          	sw	t5,12(t1)
    4700:	1e069463          	bnez	a3,48e8 <game_run.constprop.0+0x1a84>
    4704:	01412303          	lw	t1,20(sp)
    4708:	7669f463          	bgeu	s3,t1,4e70 <game_run.constprop.0+0x200c>
    470c:	00098663          	beqz	s3,4718 <game_run.constprop.0+0x18b4>
    4710:	14012303          	lw	t1,320(sp)
    4714:	74676e63          	bltu	a4,t1,4e70 <game_run.constprop.0+0x200c>
    4718:	74090c63          	beqz	s2,4e70 <game_run.constprop.0+0x200c>
    471c:	0087d303          	lhu	t1,8(a5)
    4720:	74030863          	beqz	t1,4e70 <game_run.constprop.0+0x200c>
    4724:	00a7d383          	lhu	t2,10(a5)
    4728:	74038463          	beqz	t2,4e70 <game_run.constprop.0+0x200c>
    472c:	00e7cf83          	lbu	t6,14(a5)
    4730:	00300f13          	li	t5,3
    4734:	73ff6e63          	bltu	t5,t6,4e70 <game_run.constprop.0+0x200c>
    4738:	0007af03          	lw	t5,0(a5)
    473c:	07ff7f13          	andi	t5,t5,127
    4740:	720f1863          	bnez	t5,4e70 <game_run.constprop.0+0x200c>
    4744:	0047af03          	lw	t5,4(a5)
    4748:	00ff7293          	andi	t0,t5,15
    474c:	72029263          	bnez	t0,4e70 <game_run.constprop.0+0x200c>
    4750:	00131293          	slli	t0,t1,0x1
    4754:	705f6e63          	bltu	t5,t0,4e70 <game_run.constprop.0+0x200c>
    4758:	0147af03          	lw	t5,20(a5)
    475c:	700f1a63          	bnez	t5,4e70 <game_run.constprop.0+0x200c>
    4760:	0187af03          	lw	t5,24(a5)
    4764:	700f1663          	bnez	t5,4e70 <game_run.constprop.0+0x200c>
    4768:	01c7af03          	lw	t5,28(a5)
    476c:	700f1263          	bnez	t5,4e70 <game_run.constprop.0+0x200c>
    4770:	010e9e93          	slli	t4,t4,0x10
    4774:	410ede93          	srai	t4,t4,0x10
    4778:	000e8293          	mv	t0,t4
    477c:	000ed463          	bgez	t4,4784 <game_run.constprop.0+0x1920>
    4780:	00000293          	li	t0,0
    4784:	01d30333          	add	t1,t1,t4
    4788:	00655463          	bge	a0,t1,4790 <game_run.constprop.0+0x192c>
    478c:	00050313          	mv	t1,a0
    4790:	1262de63          	bge	t0,t1,48cc <game_run.constprop.0+0x1a68>
    4794:	010e1e13          	slli	t3,t3,0x10
    4798:	410e5e13          	srai	t3,t3,0x10
    479c:	000e0f13          	mv	t5,t3
    47a0:	000e5463          	bgez	t3,47a8 <game_run.constprop.0+0x1944>
    47a4:	00000f13          	li	t5,0
    47a8:	01c38e33          	add	t3,t2,t3
    47ac:	01c85463          	bge	a6,t3,47b4 <game_run.constprop.0+0x1950>
    47b0:	00080e13          	mv	t3,a6
    47b4:	11cf5c63          	bge	t5,t3,48cc <game_run.constprop.0+0x1a68>
    47b8:	40530eb3          	sub	t4,t1,t0
    47bc:	41ee03b3          	sub	t2,t3,t5
    47c0:	027e8eb3          	mul	t4,t4,t2
    47c4:	01d60eb3          	add	t4,a2,t4
    47c8:	48cee2e3          	bltu	t4,a2,544c <game_run.constprop.0+0x25e8>
    47cc:	000e8613          	mv	a2,t4
    47d0:	14c12423          	sw	a2,328(sp)
    47d4:	002fff93          	andi	t6,t6,2
    47d8:	00f7ce83          	lbu	t4,15(a5)
    47dc:	000f8463          	beqz	t6,47e4 <game_run.constprop.0+0x1980>
    47e0:	0e0e8663          	beqz	t4,48cc <game_run.constprop.0+0x1a68>
    47e4:	00100613          	li	a2,1
    47e8:	fff30313          	addi	t1,t1,-1
    47ec:	fffe0e13          	addi	t3,t3,-1
    47f0:	0062d293          	srli	t0,t0,0x6
    47f4:	006f5f13          	srli	t5,t5,0x6
    47f8:	00635e93          	srli	t4,t1,0x6
    47fc:	006e5313          	srli	t1,t3,0x6
    4800:	40560e33          	sub	t3,a2,t0
    4804:	41e60633          	sub	a2,a2,t5
    4808:	01de0e33          	add	t3,t3,t4
    480c:	00660633          	add	a2,a2,t1
    4810:	02ce0633          	mul	a2,t3,a2
    4814:	00399e13          	slli	t3,s3,0x3
    4818:	fff00f93          	li	t6,-1
    481c:	00198993          	addi	s3,s3,1
    4820:	01c58e33          	add	t3,a1,t3
    4824:	01fe2023          	sw	t6,0(t3)
    4828:	13312e23          	sw	s3,316(sp)
    482c:	14e12023          	sw	a4,320(sp)
    4830:	41148fb3          	sub	t6,s1,a7
    4834:	42cfe0e3          	bltu	t6,a2,5454 <game_run.constprop.0+0x25f0>
    4838:	03ed80b3          	mul	ra,s11,t5
    483c:	010e9393          	slli	t2,t4,0x10
    4840:	01031f93          	slli	t6,t1,0x10
    4844:	01160633          	add	a2,a2,a7
    4848:	0053e3b3          	or	t2,t2,t0
    484c:	01efefb3          	or	t6,t6,t5
    4850:	00229893          	slli	a7,t0,0x2
    4854:	14c12223          	sw	a2,324(sp)
    4858:	007e2023          	sw	t2,0(t3)
    485c:	01fe2223          	sw	t6,4(t3)
    4860:	011c88b3          	add	a7,s9,a7
    4864:	41e362e3          	bltu	t1,t5,5468 <game_run.constprop.0+0x2604>
    4868:	00209613          	slli	a2,ra,0x2
    486c:	01160633          	add	a2,a2,a7
    4870:	00028e13          	mv	t3,t0
    4874:	41cee4e3          	bltu	t4,t3,547c <game_run.constprop.0+0x2618>
    4878:	00062f83          	lw	t6,0(a2)
    487c:	00460613          	addi	a2,a2,4
    4880:	001e0e13          	addi	t3,t3,1
    4884:	001f8f93          	addi	t6,t6,1
    4888:	fff62e23          	sw	t6,-4(a2)
    488c:	fe9ff06f          	j	4874 <game_run.constprop.0+0x1a10>
    4890:	14412883          	lw	a7,324(sp)
    4894:	00100b93          	li	s7,1
    4898:	00100c13          	li	s8,1
    489c:	d55ff06f          	j	45f0 <game_run.constprop.0+0x178c>
    48a0:	14112423          	sw	ra,328(sp)
    48a4:	00008613          	mv	a2,ra
    48a8:	dc1ff06f          	j	4668 <game_run.constprop.0+0x1804>
    48ac:	00100b93          	li	s7,1
    48b0:	00100c13          	li	s8,1
    48b4:	00100f93          	li	t6,1
    48b8:	ffc00f13          	li	t5,-4
    48bc:	d35ff06f          	j	45f0 <game_run.constprop.0+0x178c>
    48c0:	001e0e13          	addi	t3,t3,1
    48c4:	01bc0c33          	add	s8,s8,s11
    48c8:	949ff06f          	j	4210 <game_run.constprop.0+0x13ac>
    48cc:	00399313          	slli	t1,s3,0x3
    48d0:	00658333          	add	t1,a1,t1
    48d4:	00198993          	addi	s3,s3,1
    48d8:	fff00e13          	li	t3,-1
    48dc:	13312e23          	sw	s3,316(sp)
    48e0:	14e12023          	sw	a4,320(sp)
    48e4:	01c32023          	sw	t3,0(t1)
    48e8:	00170713          	addi	a4,a4,1
    48ec:	00471313          	slli	t1,a4,0x4
    48f0:	00ff0e37          	lui	t3,0xff0
    48f4:	006b0333          	add	t1,s6,t1
    48f8:	015e0e13          	addi	t3,t3,21 # ff0015 <__freertos_irq_stack_top+0xfd5f45>
    48fc:	01c32223          	sw	t3,4(t1)
    4900:	ff000e37          	lui	t3,0xff000
    4904:	3c000e93          	li	t4,960
    4908:	003e0e13          	addi	t3,t3,3 # ff000003 <__freertos_irq_stack_top+0xfefe5f33>
    490c:	01d32023          	sw	t4,0(t1)
    4910:	00e32423          	sw	a4,8(t1)
    4914:	01c32623          	sw	t3,12(t1)
    4918:	52069463          	bnez	a3,4e40 <game_run.constprop.0+0x1fdc>
    491c:	01412303          	lw	t1,20(sp)
    4920:	1469fc63          	bgeu	s3,t1,4a78 <game_run.constprop.0+0x1c14>
    4924:	00098663          	beqz	s3,4930 <game_run.constprop.0+0x1acc>
    4928:	14012303          	lw	t1,320(sp)
    492c:	14676863          	bltu	a4,t1,4a7c <game_run.constprop.0+0x1c18>
    4930:	01500313          	li	t1,21
    4934:	15237263          	bgeu	t1,s2,4a78 <game_run.constprop.0+0x1c14>
    4938:	2a87d303          	lhu	t1,680(a5)
    493c:	12030e63          	beqz	t1,4a78 <game_run.constprop.0+0x1c14>
    4940:	2aa7de03          	lhu	t3,682(a5)
    4944:	120e0a63          	beqz	t3,4a78 <game_run.constprop.0+0x1c14>
    4948:	2ae7cf03          	lbu	t5,686(a5)
    494c:	00300e93          	li	t4,3
    4950:	13eee463          	bltu	t4,t5,4a78 <game_run.constprop.0+0x1c14>
    4954:	2a07ae83          	lw	t4,672(a5)
    4958:	07fefe93          	andi	t4,t4,127
    495c:	100e9e63          	bnez	t4,4a78 <game_run.constprop.0+0x1c14>
    4960:	2a47ae83          	lw	t4,676(a5)
    4964:	00feff93          	andi	t6,t4,15
    4968:	100f9863          	bnez	t6,4a78 <game_run.constprop.0+0x1c14>
    496c:	00131f93          	slli	t6,t1,0x1
    4970:	11fee463          	bltu	t4,t6,4a78 <game_run.constprop.0+0x1c14>
    4974:	2b47ae83          	lw	t4,692(a5)
    4978:	100e9063          	bnez	t4,4a78 <game_run.constprop.0+0x1c14>
    497c:	2b87ae83          	lw	t4,696(a5)
    4980:	0e0e9c63          	bnez	t4,4a78 <game_run.constprop.0+0x1c14>
    4984:	2bc7ae83          	lw	t4,700(a5)
    4988:	0e0e9863          	bnez	t4,4a78 <game_run.constprop.0+0x1c14>
    498c:	3c030313          	addi	t1,t1,960
    4990:	00655463          	bge	a0,t1,4998 <game_run.constprop.0+0x1b34>
    4994:	00050313          	mv	t1,a0
    4998:	3c000f93          	li	t6,960
    499c:	506fd663          	bge	t6,t1,4ea8 <game_run.constprop.0+0x2044>
    49a0:	01c85463          	bge	a6,t3,49a8 <game_run.constprop.0+0x1b44>
    49a4:	00080e13          	mv	t3,a6
    49a8:	51c05063          	blez	t3,4ea8 <game_run.constprop.0+0x2044>
    49ac:	c4030f93          	addi	t6,t1,-960
    49b0:	03cf8fb3          	mul	t6,t6,t3
    49b4:	01f60fb3          	add	t6,a2,t6
    49b8:	48cfee63          	bltu	t6,a2,4e54 <game_run.constprop.0+0x1ff0>
    49bc:	000f8613          	mv	a2,t6
    49c0:	14c12423          	sw	a2,328(sp)
    49c4:	002f7f13          	andi	t5,t5,2
    49c8:	2af7cf83          	lbu	t6,687(a5)
    49cc:	000f0463          	beqz	t5,49d4 <game_run.constprop.0+0x1b70>
    49d0:	4c0f8c63          	beqz	t6,4ea8 <game_run.constprop.0+0x2044>
    49d4:	fffe0613          	addi	a2,t3,-1
    49d8:	fff30313          	addi	t1,t1,-1
    49dc:	00635313          	srli	t1,t1,0x6
    49e0:	00665613          	srli	a2,a2,0x6
    49e4:	00160f13          	addi	t5,a2,1
    49e8:	ff230e13          	addi	t3,t1,-14
    49ec:	03ee0e33          	mul	t3,t3,t5
    49f0:	00399f13          	slli	t5,s3,0x3
    49f4:	fff00f93          	li	t6,-1
    49f8:	00198993          	addi	s3,s3,1
    49fc:	01e58f33          	add	t5,a1,t5
    4a00:	01ff2023          	sw	t6,0(t5)
    4a04:	13312e23          	sw	s3,316(sp)
    4a08:	14e12023          	sw	a4,320(sp)
    4a0c:	41148fb3          	sub	t6,s1,a7
    4a10:	45cfe663          	bltu	t6,t3,4e5c <game_run.constprop.0+0x1ff8>
    4a14:	01031f93          	slli	t6,t1,0x10
    4a18:	011e0e33          	add	t3,t3,a7
    4a1c:	00ffe893          	ori	a7,t6,15
    4a20:	01061f93          	slli	t6,a2,0x10
    4a24:	15c12223          	sw	t3,324(sp)
    4a28:	011f2023          	sw	a7,0(t5)
    4a2c:	01ff2223          	sw	t6,4(t5)
    4a30:	00000e13          	li	t3,0
    4a34:	002e1893          	slli	a7,t3,0x2
    4a38:	011c88b3          	add	a7,s9,a7
    4a3c:	00f00f13          	li	t5,15
    4a40:	03c8af83          	lw	t6,60(a7)
    4a44:	00488893          	addi	a7,a7,4
    4a48:	001f0f13          	addi	t5,t5,1
    4a4c:	001f8f93          	addi	t6,t6,1
    4a50:	03f8ac23          	sw	t6,56(a7)
    4a54:	ffe376e3          	bgeu	t1,t5,4a40 <game_run.constprop.0+0x1bdc>
    4a58:	001e8e93          	addi	t4,t4,1
    4a5c:	01be0e33          	add	t3,t3,s11
    4a60:	fdd67ae3          	bgeu	a2,t4,4a34 <game_run.constprop.0+0x1bd0>
    4a64:	13c12983          	lw	s3,316(sp)
    4a68:	14012303          	lw	t1,320(sp)
    4a6c:	14812603          	lw	a2,328(sp)
    4a70:	14412883          	lw	a7,324(sp)
    4a74:	0100006f          	j	4a84 <game_run.constprop.0+0x1c20>
    4a78:	14012303          	lw	t1,320(sp)
    4a7c:	ffe00693          	li	a3,-2
    4a80:	14d12623          	sw	a3,332(sp)
    4a84:	00170293          	addi	t0,a4,1
    4a88:	ff000eb7          	lui	t4,0xff000
    4a8c:	002d9713          	slli	a4,s11,0x2
    4a90:	06e12423          	sw	a4,104(sp)
    4a94:	010e8713          	addi	a4,t4,16 # ff000010 <__freertos_irq_stack_top+0xfefe5f40>
    4a98:	00068e13          	mv	t3,a3
    4a9c:	00098f93          	mv	t6,s3
    4aa0:	00030393          	mv	t2,t1
    4aa4:	00060c13          	mv	s8,a2
    4aa8:	00088d13          	mv	s10,a7
    4aac:	02012423          	sw	zero,40(sp)
    4ab0:	3e800b93          	li	s7,1000
    4ab4:	02012c23          	sw	zero,56(sp)
    4ab8:	00000a13          	li	s4,0
    4abc:	00000a93          	li	s5,0
    4ac0:	00000f13          	li	t5,0
    4ac4:	06e12623          	sw	a4,108(sp)
    4ac8:	06d12823          	sw	a3,112(sp)
    4acc:	03c12703          	lw	a4,60(sp)
    4ad0:	02812683          	lw	a3,40(sp)
    4ad4:	00429093          	slli	ra,t0,0x4
    4ad8:	04074e83          	lbu	t4,64(a4)
    4adc:	01608733          	add	a4,ra,s6
    4ae0:	0fd6f863          	bgeu	a3,t4,4bd0 <game_run.constprop.0+0x1d6c>
    4ae4:	002806b7          	lui	a3,0x280
    4ae8:	00dbe0b3          	or	ra,s7,a3
    4aec:	06c12e83          	lw	t4,108(sp)
    4af0:	02812683          	lw	a3,40(sp)
    4af4:	00172023          	sw	ra,0(a4)
    4af8:	00572423          	sw	t0,8(a4)
    4afc:	01d68eb3          	add	t4,a3,t4
    4b00:	00ff06b7          	lui	a3,0xff0
    4b04:	00768693          	addi	a3,a3,7 # ff0007 <__freertos_irq_stack_top+0xfd5f37>
    4b08:	00d72223          	sw	a3,4(a4)
    4b0c:	01d72623          	sw	t4,12(a4)
    4b10:	0a0e1463          	bnez	t3,4bb8 <game_run.constprop.0+0x1d54>
    4b14:	01412703          	lw	a4,20(sp)
    4b18:	08effc63          	bgeu	t6,a4,4bb0 <game_run.constprop.0+0x1d4c>
    4b1c:	000f8463          	beqz	t6,4b24 <game_run.constprop.0+0x1cc0>
    4b20:	0872e863          	bltu	t0,t2,4bb0 <game_run.constprop.0+0x1d4c>
    4b24:	00700713          	li	a4,7
    4b28:	09277463          	bgeu	a4,s2,4bb0 <game_run.constprop.0+0x1d4c>
    4b2c:	0e87d703          	lhu	a4,232(a5)
    4b30:	08070063          	beqz	a4,4bb0 <game_run.constprop.0+0x1d4c>
    4b34:	0ea7de83          	lhu	t4,234(a5)
    4b38:	060e8c63          	beqz	t4,4bb0 <game_run.constprop.0+0x1d4c>
    4b3c:	0ee7c683          	lbu	a3,238(a5)
    4b40:	00300093          	li	ra,3
    4b44:	06d0e663          	bltu	ra,a3,4bb0 <game_run.constprop.0+0x1d4c>
    4b48:	0e07a083          	lw	ra,224(a5)
    4b4c:	07f0f093          	andi	ra,ra,127
    4b50:	06009063          	bnez	ra,4bb0 <game_run.constprop.0+0x1d4c>
    4b54:	0e47a083          	lw	ra,228(a5)
    4b58:	00f0f413          	andi	s0,ra,15
    4b5c:	04041a63          	bnez	s0,4bb0 <game_run.constprop.0+0x1d4c>
    4b60:	00171413          	slli	s0,a4,0x1
    4b64:	0480e663          	bltu	ra,s0,4bb0 <game_run.constprop.0+0x1d4c>
    4b68:	0f47a083          	lw	ra,244(a5)
    4b6c:	04009263          	bnez	ra,4bb0 <game_run.constprop.0+0x1d4c>
    4b70:	0f87a083          	lw	ra,248(a5)
    4b74:	02009e63          	bnez	ra,4bb0 <game_run.constprop.0+0x1d4c>
    4b78:	0fc7a083          	lw	ra,252(a5)
    4b7c:	02009a63          	bnez	ra,4bb0 <game_run.constprop.0+0x1d4c>
    4b80:	01770733          	add	a4,a4,s7
    4b84:	00e55463          	bge	a0,a4,4b8c <game_run.constprop.0+0x1d28>
    4b88:	00050713          	mv	a4,a0
    4b8c:	1aebc063          	blt	s7,a4,4d2c <game_run.constprop.0+0x1ec8>
    4b90:	003f9713          	slli	a4,t6,0x3
    4b94:	00e58733          	add	a4,a1,a4
    4b98:	fff00693          	li	a3,-1
    4b9c:	00d72023          	sw	a3,0(a4)
    4ba0:	00028393          	mv	t2,t0
    4ba4:	001f8f93          	addi	t6,t6,1
    4ba8:	00100a93          	li	s5,1
    4bac:	00c0006f          	j	4bb8 <game_run.constprop.0+0x1d54>
    4bb0:	00100f13          	li	t5,1
    4bb4:	ffe00e13          	li	t3,-2
    4bb8:	02812703          	lw	a4,40(sp)
    4bbc:	00128293          	addi	t0,t0,1
    4bc0:	018b8b93          	addi	s7,s7,24
    4bc4:	00170713          	addi	a4,a4,1
    4bc8:	02e12423          	sw	a4,40(sp)
    4bcc:	f01ff06f          	j	4acc <game_run.constprop.0+0x1c68>
    4bd0:	03812703          	lw	a4,56(sp)
    4bd4:	02512423          	sw	t0,40(sp)
    4bd8:	07012683          	lw	a3,112(sp)
    4bdc:	00070663          	beqz	a4,4be8 <game_run.constprop.0+0x1d84>
    4be0:	15a12223          	sw	s10,324(sp)
    4be4:	000d0893          	mv	a7,s10
    4be8:	000a0663          	beqz	s4,4bf4 <game_run.constprop.0+0x1d90>
    4bec:	15812423          	sw	s8,328(sp)
    4bf0:	000c0613          	mv	a2,s8
    4bf4:	000a8a63          	beqz	s5,4c08 <game_run.constprop.0+0x1da4>
    4bf8:	14712023          	sw	t2,320(sp)
    4bfc:	13f12e23          	sw	t6,316(sp)
    4c00:	000f8993          	mv	s3,t6
    4c04:	00038313          	mv	t1,t2
    4c08:	020f1ce3          	bnez	t5,5440 <game_run.constprop.0+0x25dc>
    4c0c:	00000a13          	li	s4,0
    4c10:	ff000eb7          	lui	t4,0xff000
    4c14:	000a0293          	mv	t0,s4
    4c18:	02812a03          	lw	s4,40(sp)
    4c1c:	020e8713          	addi	a4,t4,32 # ff000020 <__freertos_irq_stack_top+0xfefe5f50>
    4c20:	00098f93          	mv	t6,s3
    4c24:	00030393          	mv	t2,t1
    4c28:	00060b93          	mv	s7,a2
    4c2c:	00088c13          	mv	s8,a7
    4c30:	00068e13          	mv	t3,a3
    4c34:	00000d13          	li	s10,0
    4c38:	3e800a93          	li	s5,1000
    4c3c:	06012423          	sw	zero,104(sp)
    4c40:	02012c23          	sw	zero,56(sp)
    4c44:	00000f13          	li	t5,0
    4c48:	06e12623          	sw	a4,108(sp)
    4c4c:	06d12823          	sw	a3,112(sp)
    4c50:	03c12703          	lw	a4,60(sp)
    4c54:	04174e83          	lbu	t4,65(a4)
    4c58:	001b0733          	add	a4,s6,ra
    4c5c:	29dd7663          	bgeu	s10,t4,4ee8 <game_run.constprop.0+0x2084>
    4c60:	005006b7          	lui	a3,0x500
    4c64:	00dae0b3          	or	ra,s5,a3
    4c68:	06c12683          	lw	a3,108(sp)
    4c6c:	00172023          	sw	ra,0(a4)
    4c70:	01472423          	sw	s4,8(a4)
    4c74:	00dd0eb3          	add	t4,s10,a3
    4c78:	00ff06b7          	lui	a3,0xff0
    4c7c:	00868693          	addi	a3,a3,8 # ff0008 <__freertos_irq_stack_top+0xfd5f38>
    4c80:	00d72223          	sw	a3,4(a4)
    4c84:	01d72623          	sw	t4,12(a4)
    4c88:	240e1663          	bnez	t3,4ed4 <game_run.constprop.0+0x2070>
    4c8c:	01412703          	lw	a4,20(sp)
    4c90:	22effe63          	bgeu	t6,a4,4ecc <game_run.constprop.0+0x2068>
    4c94:	000f8463          	beqz	t6,4c9c <game_run.constprop.0+0x1e38>
    4c98:	227a6a63          	bltu	s4,t2,4ecc <game_run.constprop.0+0x2068>
    4c9c:	00800713          	li	a4,8
    4ca0:	23277663          	bgeu	a4,s2,4ecc <game_run.constprop.0+0x2068>
    4ca4:	1087d703          	lhu	a4,264(a5)
    4ca8:	22070263          	beqz	a4,4ecc <game_run.constprop.0+0x2068>
    4cac:	10a7de83          	lhu	t4,266(a5)
    4cb0:	200e8e63          	beqz	t4,4ecc <game_run.constprop.0+0x2068>
    4cb4:	10e7c683          	lbu	a3,270(a5)
    4cb8:	00300093          	li	ra,3
    4cbc:	20d0e863          	bltu	ra,a3,4ecc <game_run.constprop.0+0x2068>
    4cc0:	1007a083          	lw	ra,256(a5)
    4cc4:	07f0f093          	andi	ra,ra,127
    4cc8:	20009263          	bnez	ra,4ecc <game_run.constprop.0+0x2068>
    4ccc:	1047a083          	lw	ra,260(a5)
    4cd0:	00f0f413          	andi	s0,ra,15
    4cd4:	1e041c63          	bnez	s0,4ecc <game_run.constprop.0+0x2068>
    4cd8:	00171413          	slli	s0,a4,0x1
    4cdc:	1e80e863          	bltu	ra,s0,4ecc <game_run.constprop.0+0x2068>
    4ce0:	1147a083          	lw	ra,276(a5)
    4ce4:	1e009463          	bnez	ra,4ecc <game_run.constprop.0+0x2068>
    4ce8:	1187a083          	lw	ra,280(a5)
    4cec:	1e009063          	bnez	ra,4ecc <game_run.constprop.0+0x2068>
    4cf0:	11c7a083          	lw	ra,284(a5)
    4cf4:	1c009c63          	bnez	ra,4ecc <game_run.constprop.0+0x2068>
    4cf8:	01570733          	add	a4,a4,s5
    4cfc:	00e55463          	bge	a0,a4,4d04 <game_run.constprop.0+0x1ea0>
    4d00:	00050713          	mv	a4,a0
    4d04:	60eac663          	blt	s5,a4,5310 <game_run.constprop.0+0x24ac>
    4d08:	003f9713          	slli	a4,t6,0x3
    4d0c:	00e58733          	add	a4,a1,a4
    4d10:	fff00693          	li	a3,-1
    4d14:	00d72023          	sw	a3,0(a4)
    4d18:	00100713          	li	a4,1
    4d1c:	000a0393          	mv	t2,s4
    4d20:	001f8f93          	addi	t6,t6,1
    4d24:	02e12c23          	sw	a4,56(sp)
    4d28:	1ac0006f          	j	4ed4 <game_run.constprop.0+0x2070>
    4d2c:	028e8e93          	addi	t4,t4,40
    4d30:	01d85463          	bge	a6,t4,4d38 <game_run.constprop.0+0x1ed4>
    4d34:	00080e93          	mv	t4,a6
    4d38:	02800393          	li	t2,40
    4d3c:	e5d3dae3          	bge	t2,t4,4b90 <game_run.constprop.0+0x1d2c>
    4d40:	417703b3          	sub	t2,a4,s7
    4d44:	fd8e8413          	addi	s0,t4,-40
    4d48:	028383b3          	mul	t2,t2,s0
    4d4c:	007c03b3          	add	t2,s8,t2
    4d50:	0f83e463          	bltu	t2,s8,4e38 <game_run.constprop.0+0x1fd4>
    4d54:	00038c13          	mv	s8,t2
    4d58:	0026f393          	andi	t2,a3,2
    4d5c:	0ef7c403          	lbu	s0,239(a5)
    4d60:	00038463          	beqz	t2,4d68 <game_run.constprop.0+0x1f04>
    4d64:	12040e63          	beqz	s0,4ea0 <game_run.constprop.0+0x203c>
    4d68:	fffe8393          	addi	t2,t4,-1
    4d6c:	fff70713          	addi	a4,a4,-1
    4d70:	00100693          	li	a3,1
    4d74:	006bd413          	srli	s0,s7,0x6
    4d78:	00675e93          	srli	t4,a4,0x6
    4d7c:	0063d713          	srli	a4,t2,0x6
    4d80:	408683b3          	sub	t2,a3,s0
    4d84:	01d383b3          	add	t2,t2,t4
    4d88:	00170a13          	addi	s4,a4,1
    4d8c:	034386b3          	mul	a3,t2,s4
    4d90:	003f9393          	slli	t2,t6,0x3
    4d94:	41a48a33          	sub	s4,s1,s10
    4d98:	001f8a93          	addi	s5,t6,1
    4d9c:	007583b3          	add	t2,a1,t2
    4da0:	06da6a63          	bltu	s4,a3,4e14 <game_run.constprop.0+0x1fb0>
    4da4:	01071f93          	slli	t6,a4,0x10
    4da8:	010e9a13          	slli	s4,t4,0x10
    4dac:	008a6a33          	or	s4,s4,s0
    4db0:	01f3a223          	sw	t6,4(t2)
    4db4:	00241f93          	slli	t6,s0,0x2
    4db8:	00dd0d33          	add	s10,s10,a3
    4dbc:	0143a023          	sw	s4,0(t2)
    4dc0:	01fc8fb3          	add	t6,s9,t6
    4dc4:	000f8693          	mv	a3,t6
    4dc8:	00040393          	mv	t2,s0
    4dcc:	007eee63          	bltu	t4,t2,4de8 <game_run.constprop.0+0x1f84>
    4dd0:	0006aa03          	lw	s4,0(a3)
    4dd4:	00468693          	addi	a3,a3,4
    4dd8:	00138393          	addi	t2,t2,1
    4ddc:	001a0a13          	addi	s4,s4,1
    4de0:	ff46ae23          	sw	s4,-4(a3)
    4de4:	fe9ff06f          	j	4dcc <game_run.constprop.0+0x1f68>
    4de8:	06812683          	lw	a3,104(sp)
    4dec:	00108093          	addi	ra,ra,1
    4df0:	00df8fb3          	add	t6,t6,a3
    4df4:	fc1778e3          	bgeu	a4,ra,4dc4 <game_run.constprop.0+0x1f60>
    4df8:	00100713          	li	a4,1
    4dfc:	000a8f93          	mv	t6,s5
    4e00:	00028393          	mv	t2,t0
    4e04:	02e12c23          	sw	a4,56(sp)
    4e08:	00100a13          	li	s4,1
    4e0c:	00100a93          	li	s5,1
    4e10:	da9ff06f          	j	4bb8 <game_run.constprop.0+0x1d54>
    4e14:	fff00713          	li	a4,-1
    4e18:	00e3a023          	sw	a4,0(t2)
    4e1c:	000a8f93          	mv	t6,s5
    4e20:	00028393          	mv	t2,t0
    4e24:	00100a13          	li	s4,1
    4e28:	00100a93          	li	s5,1
    4e2c:	00100f13          	li	t5,1
    4e30:	ffc00e13          	li	t3,-4
    4e34:	d85ff06f          	j	4bb8 <game_run.constprop.0+0x1d54>
    4e38:	fff00c13          	li	s8,-1
    4e3c:	f1dff06f          	j	4d58 <game_run.constprop.0+0x1ef4>
    4e40:	14012303          	lw	t1,320(sp)
    4e44:	c41ff06f          	j	4a84 <game_run.constprop.0+0x1c20>
    4e48:	15e12623          	sw	t5,332(sp)
    4e4c:	000f0693          	mv	a3,t5
    4e50:	829ff06f          	j	4678 <game_run.constprop.0+0x1814>
    4e54:	fff00613          	li	a2,-1
    4e58:	b69ff06f          	j	49c0 <game_run.constprop.0+0x1b5c>
    4e5c:	ffc00693          	li	a3,-4
    4e60:	14812603          	lw	a2,328(sp)
    4e64:	14d12623          	sw	a3,332(sp)
    4e68:	00070313          	mv	t1,a4
    4e6c:	c19ff06f          	j	4a84 <game_run.constprop.0+0x1c20>
    4e70:	ffe00693          	li	a3,-2
    4e74:	14d12623          	sw	a3,332(sp)
    4e78:	00170713          	addi	a4,a4,1
    4e7c:	a71ff06f          	j	48ec <game_run.constprop.0+0x1a88>
    4e80:	fffe4e13          	not	t3,t3
    4e84:	008e5e13          	srli	t3,t3,0x8
    4e88:	fffe4e13          	not	t3,t3
    4e8c:	841ff06f          	j	46cc <game_run.constprop.0+0x1868>
    4e90:	fffece93          	not	t4,t4
    4e94:	008ede93          	srli	t4,t4,0x8
    4e98:	fffece93          	not	t4,t4
    4e9c:	81dff06f          	j	46b8 <game_run.constprop.0+0x1854>
    4ea0:	00100a13          	li	s4,1
    4ea4:	cedff06f          	j	4b90 <game_run.constprop.0+0x1d2c>
    4ea8:	00399313          	slli	t1,s3,0x3
    4eac:	00658333          	add	t1,a1,t1
    4eb0:	00198993          	addi	s3,s3,1
    4eb4:	fff00e13          	li	t3,-1
    4eb8:	01c32023          	sw	t3,0(t1)
    4ebc:	13312e23          	sw	s3,316(sp)
    4ec0:	14e12023          	sw	a4,320(sp)
    4ec4:	00070313          	mv	t1,a4
    4ec8:	bbdff06f          	j	4a84 <game_run.constprop.0+0x1c20>
    4ecc:	00100f13          	li	t5,1
    4ed0:	ffe00e13          	li	t3,-2
    4ed4:	001a0a13          	addi	s4,s4,1
    4ed8:	001d0d13          	addi	s10,s10,1
    4edc:	018a8a93          	addi	s5,s5,24
    4ee0:	004a1093          	slli	ra,s4,0x4
    4ee4:	d6dff06f          	j	4c50 <game_run.constprop.0+0x1dec>
    4ee8:	06812703          	lw	a4,104(sp)
    4eec:	03412423          	sw	s4,40(sp)
    4ef0:	07012683          	lw	a3,112(sp)
    4ef4:	00028a13          	mv	s4,t0
    4ef8:	00070663          	beqz	a4,4f04 <game_run.constprop.0+0x20a0>
    4efc:	15812223          	sw	s8,324(sp)
    4f00:	000c0893          	mv	a7,s8
    4f04:	000a0663          	beqz	s4,4f10 <game_run.constprop.0+0x20ac>
    4f08:	15712423          	sw	s7,328(sp)
    4f0c:	000b8613          	mv	a2,s7
    4f10:	03812703          	lw	a4,56(sp)
    4f14:	00070a63          	beqz	a4,4f28 <game_run.constprop.0+0x20c4>
    4f18:	14712023          	sw	t2,320(sp)
    4f1c:	13f12e23          	sw	t6,316(sp)
    4f20:	000f8993          	mv	s3,t6
    4f24:	00038313          	mv	t1,t2
    4f28:	560f1463          	bnez	t5,5490 <game_run.constprop.0+0x262c>
    4f2c:	03c12703          	lw	a4,60(sp)
    4f30:	00060d13          	mv	s10,a2
    4f34:	00030a13          	mv	s4,t1
    4f38:	03c75e03          	lhu	t3,60(a4)
    4f3c:	01472f03          	lw	t5,20(a4)
    4f40:	01872e83          	lw	t4,24(a4)
    4f44:	0dc12223          	sw	t3,196(sp)
    4f48:	000f4e37          	lui	t3,0xf4
    4f4c:	02812703          	lw	a4,40(sp)
    4f50:	240e0e13          	addi	t3,t3,576 # f4240 <__freertos_irq_stack_top+0xda170>
    4f54:	09c12423          	sw	t3,136(sp)
    4f58:	ff000e37          	lui	t3,0xff000
    4f5c:	030e0e13          	addi	t3,t3,48 # ff000030 <__freertos_irq_stack_top+0xfefe5f60>
    4f60:	0be12e23          	sw	t5,188(sp)
    4f64:	40ee0f33          	sub	t5,t3,a4
    4f68:	03112c23          	sw	a7,56(sp)
    4f6c:	07612623          	sw	s6,108(sp)
    4f70:	0dd12023          	sw	t4,192(sp)
    4f74:	00068613          	mv	a2,a3
    4f78:	0bc10893          	addi	a7,sp,188
    4f7c:	00070313          	mv	t1,a4
    4f80:	08800f93          	li	t6,136
    4f84:	06012423          	sw	zero,104(sp)
    4f88:	00000b93          	li	s7,0
    4f8c:	00000c13          	li	s8,0
    4f90:	00000a93          	li	s5,0
    4f94:	000f0413          	mv	s0,t5
    4f98:	06f12823          	sw	a5,112(sp)
    4f9c:	06912a23          	sw	s1,116(sp)
    4fa0:	00008b13          	mv	s6,ra
    4fa4:	006fd093          	srli	ra,t6,0x6
    4fa8:	021d87b3          	mul	a5,s11,ra
    4fac:	0008a703          	lw	a4,0(a7)
    4fb0:	006404b3          	add	s1,s0,t1
    4fb4:	00030f13          	mv	t5,t1
    4fb8:	3e800e93          	li	t4,1000
    4fbc:	09112a23          	sw	a7,148(sp)
    4fc0:	08612c23          	sw	t1,152(sp)
    4fc4:	08d12e23          	sw	a3,156(sp)
    4fc8:	08f12023          	sw	a5,128(sp)
    4fcc:	010f9793          	slli	a5,t6,0x10
    4fd0:	06f12e23          	sw	a5,124(sp)
    4fd4:	00100793          	li	a5,1
    4fd8:	401787b3          	sub	a5,a5,ra
    4fdc:	08f12223          	sw	a5,132(sp)
    4fe0:	000187b7          	lui	a5,0x18
    4fe4:	6a078393          	addi	t2,a5,1696 # 186a0 <game_runtime.c.454fdb9f+0xea27>
    4fe8:	08812783          	lw	a5,136(sp)
    4fec:	02f777b3          	remu	a5,a4,a5
    4ff0:	06c12703          	lw	a4,108(sp)
    4ff4:	004f1893          	slli	a7,t5,0x4
    4ff8:	000106b7          	lui	a3,0x10
    4ffc:	00e888b3          	add	a7,a7,a4
    5000:	07c12703          	lw	a4,124(sp)
    5004:	fff68693          	addi	a3,a3,-1 # ffff <game_runtime.c.454fdb9f+0x6386>
    5008:	01e8a423          	sw	t5,8(a7)
    500c:	01d76733          	or	a4,a4,t4
    5010:	00e8a023          	sw	a4,0(a7)
    5014:	0098a623          	sw	s1,12(a7)
    5018:	0277d733          	divu	a4,a5,t2
    501c:	00970713          	addi	a4,a4,9
    5020:	00d77733          	and	a4,a4,a3
    5024:	00ff06b7          	lui	a3,0xff0
    5028:	00d76e33          	or	t3,a4,a3
    502c:	01c8a223          	sw	t3,4(a7)
    5030:	0a061263          	bnez	a2,50d4 <game_run.constprop.0+0x2270>
    5034:	01412683          	lw	a3,20(sp)
    5038:	46d9f263          	bgeu	s3,a3,549c <game_run.constprop.0+0x2638>
    503c:	00098463          	beqz	s3,5044 <game_run.constprop.0+0x21e0>
    5040:	454f6e63          	bltu	t5,s4,549c <game_run.constprop.0+0x2638>
    5044:	45277c63          	bgeu	a4,s2,549c <game_run.constprop.0+0x2638>
    5048:	07012683          	lw	a3,112(sp)
    504c:	00571713          	slli	a4,a4,0x5
    5050:	00e68733          	add	a4,a3,a4
    5054:	00875883          	lhu	a7,8(a4)
    5058:	44088263          	beqz	a7,549c <game_run.constprop.0+0x2638>
    505c:	00a75303          	lhu	t1,10(a4)
    5060:	42030e63          	beqz	t1,549c <game_run.constprop.0+0x2638>
    5064:	00e74683          	lbu	a3,14(a4)
    5068:	00300e13          	li	t3,3
    506c:	42de6863          	bltu	t3,a3,549c <game_run.constprop.0+0x2638>
    5070:	00072e03          	lw	t3,0(a4)
    5074:	07fe7e13          	andi	t3,t3,127
    5078:	420e1263          	bnez	t3,549c <game_run.constprop.0+0x2638>
    507c:	00472e03          	lw	t3,4(a4)
    5080:	00fe7293          	andi	t0,t3,15
    5084:	40029c63          	bnez	t0,549c <game_run.constprop.0+0x2638>
    5088:	00189293          	slli	t0,a7,0x1
    508c:	405e6863          	bltu	t3,t0,549c <game_run.constprop.0+0x2638>
    5090:	01472e03          	lw	t3,20(a4)
    5094:	400e1463          	bnez	t3,549c <game_run.constprop.0+0x2638>
    5098:	01872e03          	lw	t3,24(a4)
    509c:	400e1063          	bnez	t3,549c <game_run.constprop.0+0x2638>
    50a0:	01c72e03          	lw	t3,28(a4)
    50a4:	3e0e1c63          	bnez	t3,549c <game_run.constprop.0+0x2638>
    50a8:	01d888b3          	add	a7,a7,t4
    50ac:	01155463          	bge	a0,a7,50b4 <game_run.constprop.0+0x2250>
    50b0:	00050893          	mv	a7,a0
    50b4:	371ec8e3          	blt	t4,a7,5c24 <engine.c.abacf3a2+0x13e>
    50b8:	00399713          	slli	a4,s3,0x3
    50bc:	00e58733          	add	a4,a1,a4
    50c0:	fff00693          	li	a3,-1
    50c4:	00d72023          	sw	a3,0(a4)
    50c8:	000f0a13          	mv	s4,t5
    50cc:	00198993          	addi	s3,s3,1
    50d0:	00100c13          	li	s8,1
    50d4:	00a00713          	li	a4,10
    50d8:	0277f7b3          	remu	a5,a5,t2
    50dc:	010e8e93          	addi	t4,t4,16
    50e0:	001f0f13          	addi	t5,t5,1
    50e4:	00148493          	addi	s1,s1,1 # 800001 <__freertos_irq_stack_top+0x7e5f31>
    50e8:	02e3d3b3          	divu	t2,t2,a4
    50ec:	44800713          	li	a4,1096
    50f0:	f0ee90e3          	bne	t4,a4,4ff0 <game_run.constprop.0+0x218c>
    50f4:	09412883          	lw	a7,148(sp)
    50f8:	09812303          	lw	t1,152(sp)
    50fc:	028f8f93          	addi	t6,t6,40
    5100:	10000793          	li	a5,256
    5104:	09c12683          	lw	a3,156(sp)
    5108:	00630313          	addi	t1,t1,6
    510c:	00488893          	addi	a7,a7,4
    5110:	e8ff9ae3          	bne	t6,a5,4fa4 <game_run.constprop.0+0x2140>
    5114:	02812703          	lw	a4,40(sp)
    5118:	000b0093          	mv	ra,s6
    511c:	07012783          	lw	a5,112(sp)
    5120:	01270413          	addi	s0,a4,18
    5124:	06812703          	lw	a4,104(sp)
    5128:	07412483          	lw	s1,116(sp)
    512c:	06c12b03          	lw	s6,108(sp)
    5130:	00070663          	beqz	a4,513c <game_run.constprop.0+0x22d8>
    5134:	03812703          	lw	a4,56(sp)
    5138:	14e12223          	sw	a4,324(sp)
    513c:	000b8463          	beqz	s7,5144 <game_run.constprop.0+0x22e0>
    5140:	15a12423          	sw	s10,328(sp)
    5144:	000c0663          	beqz	s8,5150 <game_run.constprop.0+0x22ec>
    5148:	15412023          	sw	s4,320(sp)
    514c:	13312e23          	sw	s3,316(sp)
    5150:	2c0a94e3          	bnez	s5,5c18 <engine.c.abacf3a2+0x132>
    5154:	03c12703          	lw	a4,60(sp)
    5158:	04274603          	lbu	a2,66(a4)
    515c:	420618e3          	bnez	a2,5d8c <engine.c.abacf3a2+0x2a6>
    5160:	04374883          	lbu	a7,67(a4)
    5164:	00100613          	li	a2,1
    5168:	10c888e3          	beq	a7,a2,5a78 <game_run.constprop.0+0x2c14>
    516c:	00ff0637          	lui	a2,0xff0
    5170:	01660893          	addi	a7,a2,22 # ff0016 <__freertos_irq_stack_top+0xfd5f46>
    5174:	00441713          	slli	a4,s0,0x4
    5178:	01400637          	lui	a2,0x1400
    517c:	00eb0733          	add	a4,s6,a4
    5180:	3e860613          	addi	a2,a2,1000 # 14003e8 <__freertos_irq_stack_top+0x13e6318>
    5184:	00c72023          	sw	a2,0(a4)
    5188:	ff000637          	lui	a2,0xff000
    518c:	06160613          	addi	a2,a2,97 # ff000061 <__freertos_irq_stack_top+0xfefe5f91>
    5190:	01172223          	sw	a7,4(a4)
    5194:	00872423          	sw	s0,8(a4)
    5198:	00c72623          	sw	a2,12(a4)
    519c:	32069463          	bnez	a3,54c4 <game_run.constprop.0+0x2660>
    51a0:	13c12303          	lw	t1,316(sp)
    51a4:	01412703          	lw	a4,20(sp)
    51a8:	0ae37ce3          	bgeu	t1,a4,5a60 <game_run.constprop.0+0x2bfc>
    51ac:	00030663          	beqz	t1,51b8 <game_run.constprop.0+0x2354>
    51b0:	14012703          	lw	a4,320(sp)
    51b4:	0ae466e3          	bltu	s0,a4,5a60 <game_run.constprop.0+0x2bfc>
    51b8:	01600713          	li	a4,22
    51bc:	0b2772e3          	bgeu	a4,s2,5a60 <game_run.constprop.0+0x2bfc>
    51c0:	2c87d703          	lhu	a4,712(a5)
    51c4:	08070ee3          	beqz	a4,5a60 <game_run.constprop.0+0x2bfc>
    51c8:	2ca7d603          	lhu	a2,714(a5)
    51cc:	08060ae3          	beqz	a2,5a60 <game_run.constprop.0+0x2bfc>
    51d0:	2ce7c883          	lbu	a7,718(a5)
    51d4:	00300693          	li	a3,3
    51d8:	0916e4e3          	bltu	a3,a7,5a60 <game_run.constprop.0+0x2bfc>
    51dc:	2c07a683          	lw	a3,704(a5)
    51e0:	07f6f693          	andi	a3,a3,127
    51e4:	06069ee3          	bnez	a3,5a60 <game_run.constprop.0+0x2bfc>
    51e8:	2c47a683          	lw	a3,708(a5)
    51ec:	00f6fe13          	andi	t3,a3,15
    51f0:	060e18e3          	bnez	t3,5a60 <game_run.constprop.0+0x2bfc>
    51f4:	00171e13          	slli	t3,a4,0x1
    51f8:	07c6e4e3          	bltu	a3,t3,5a60 <game_run.constprop.0+0x2bfc>
    51fc:	2d47a683          	lw	a3,724(a5)
    5200:	060690e3          	bnez	a3,5a60 <game_run.constprop.0+0x2bfc>
    5204:	2d87a683          	lw	a3,728(a5)
    5208:	04069ce3          	bnez	a3,5a60 <game_run.constprop.0+0x2bfc>
    520c:	2dc7a683          	lw	a3,732(a5)
    5210:	040698e3          	bnez	a3,5a60 <game_run.constprop.0+0x2bfc>
    5214:	3e870713          	addi	a4,a4,1000
    5218:	00e55463          	bge	a0,a4,5220 <game_run.constprop.0+0x23bc>
    521c:	00050713          	mv	a4,a0
    5220:	3e800693          	li	a3,1000
    5224:	28e6d263          	bge	a3,a4,54a8 <game_run.constprop.0+0x2644>
    5228:	14060613          	addi	a2,a2,320
    522c:	00c85463          	bge	a6,a2,5234 <game_run.constprop.0+0x23d0>
    5230:	00080613          	mv	a2,a6
    5234:	14000693          	li	a3,320
    5238:	26c6d863          	bge	a3,a2,54a8 <game_run.constprop.0+0x2644>
    523c:	ec060e13          	addi	t3,a2,-320
    5240:	c1870693          	addi	a3,a4,-1000
    5244:	03c686b3          	mul	a3,a3,t3
    5248:	14812e03          	lw	t3,328(sp)
    524c:	00de06b3          	add	a3,t3,a3
    5250:	01c6f463          	bgeu	a3,t3,5258 <game_run.constprop.0+0x23f4>
    5254:	fff00693          	li	a3,-1
    5258:	14d12423          	sw	a3,328(sp)
    525c:	0028f893          	andi	a7,a7,2
    5260:	2cf7c683          	lbu	a3,719(a5)
    5264:	00088463          	beqz	a7,526c <game_run.constprop.0+0x2408>
    5268:	24068063          	beqz	a3,54a8 <game_run.constprop.0+0x2644>
    526c:	fff60693          	addi	a3,a2,-1
    5270:	fff70713          	addi	a4,a4,-1
    5274:	00675713          	srli	a4,a4,0x6
    5278:	0066d693          	srli	a3,a3,0x6
    527c:	ffc68893          	addi	a7,a3,-4 # fefffc <__freertos_irq_stack_top+0xfd5f2c>
    5280:	ff270613          	addi	a2,a4,-14
    5284:	03160633          	mul	a2,a2,a7
    5288:	14412e83          	lw	t4,324(sp)
    528c:	00331893          	slli	a7,t1,0x3
    5290:	00130313          	addi	t1,t1,1
    5294:	011588b3          	add	a7,a1,a7
    5298:	12612e23          	sw	t1,316(sp)
    529c:	fff00313          	li	t1,-1
    52a0:	0068a023          	sw	t1,0(a7)
    52a4:	14812023          	sw	s0,320(sp)
    52a8:	41d48333          	sub	t1,s1,t4
    52ac:	7cc36063          	bltu	t1,a2,5a6c <game_run.constprop.0+0x2c08>
    52b0:	01071e13          	slli	t3,a4,0x10
    52b4:	01d60633          	add	a2,a2,t4
    52b8:	00fe6e93          	ori	t4,t3,15
    52bc:	00500e13          	li	t3,5
    52c0:	03cd8e33          	mul	t3,s11,t3
    52c4:	01069313          	slli	t1,a3,0x10
    52c8:	00536313          	ori	t1,t1,5
    52cc:	01d8a023          	sw	t4,0(a7)
    52d0:	0068a223          	sw	t1,4(a7)
    52d4:	14c12223          	sw	a2,324(sp)
    52d8:	00500893          	li	a7,5
    52dc:	002e1613          	slli	a2,t3,0x2
    52e0:	00cc8633          	add	a2,s9,a2
    52e4:	00f00313          	li	t1,15
    52e8:	03c62e83          	lw	t4,60(a2)
    52ec:	00460613          	addi	a2,a2,4
    52f0:	00130313          	addi	t1,t1,1
    52f4:	001e8e93          	addi	t4,t4,1
    52f8:	03d62c23          	sw	t4,56(a2)
    52fc:	fe6776e3          	bgeu	a4,t1,52e8 <game_run.constprop.0+0x2484>
    5300:	00188893          	addi	a7,a7,1
    5304:	01be0e33          	add	t3,t3,s11
    5308:	fd16fae3          	bgeu	a3,a7,52dc <game_run.constprop.0+0x2478>
    530c:	1b80006f          	j	54c4 <game_run.constprop.0+0x2660>
    5310:	050e8e93          	addi	t4,t4,80
    5314:	01d85463          	bge	a6,t4,531c <game_run.constprop.0+0x24b8>
    5318:	00080e93          	mv	t4,a6
    531c:	05000393          	li	t2,80
    5320:	9fd3d4e3          	bge	t2,t4,4d08 <game_run.constprop.0+0x1ea4>
    5324:	415702b3          	sub	t0,a4,s5
    5328:	fb0e8393          	addi	t2,t4,-80
    532c:	027282b3          	mul	t0,t0,t2
    5330:	005b82b3          	add	t0,s7,t0
    5334:	1172e263          	bltu	t0,s7,5438 <game_run.constprop.0+0x25d4>
    5338:	00028b93          	mv	s7,t0
    533c:	0026f293          	andi	t0,a3,2
    5340:	10f7c383          	lbu	t2,271(a5)
    5344:	00028463          	beqz	t0,534c <game_run.constprop.0+0x24e8>
    5348:	14038063          	beqz	t2,5488 <game_run.constprop.0+0x2624>
    534c:	00100693          	li	a3,1
    5350:	006ad293          	srli	t0,s5,0x6
    5354:	fff70713          	addi	a4,a4,-1
    5358:	405683b3          	sub	t2,a3,t0
    535c:	00675713          	srli	a4,a4,0x6
    5360:	fffe8e93          	addi	t4,t4,-1
    5364:	006ede93          	srli	t4,t4,0x6
    5368:	00e383b3          	add	t2,t2,a4
    536c:	03d383b3          	mul	t2,t2,t4
    5370:	003f9413          	slli	s0,t6,0x3
    5374:	418480b3          	sub	ra,s1,s8
    5378:	001f8693          	addi	a3,t6,1
    537c:	00858fb3          	add	t6,a1,s0
    5380:	0870e863          	bltu	ra,t2,5410 <game_run.constprop.0+0x25ac>
    5384:	01071413          	slli	s0,a4,0x10
    5388:	00546433          	or	s0,s0,t0
    538c:	010e9093          	slli	ra,t4,0x10
    5390:	008fa023          	sw	s0,0(t6)
    5394:	0010e093          	ori	ra,ra,1
    5398:	00229413          	slli	s0,t0,0x2
    539c:	007c0c33          	add	s8,s8,t2
    53a0:	03412383          	lw	t2,52(sp)
    53a4:	001fa223          	sw	ra,4(t6)
    53a8:	008c8fb3          	add	t6,s9,s0
    53ac:	03f12423          	sw	t6,40(sp)
    53b0:	000d8093          	mv	ra,s11
    53b4:	02812403          	lw	s0,40(sp)
    53b8:	00209f93          	slli	t6,ra,0x2
    53bc:	03612c23          	sw	s6,56(sp)
    53c0:	008f8fb3          	add	t6,t6,s0
    53c4:	00028413          	mv	s0,t0
    53c8:	00876e63          	bltu	a4,s0,53e4 <game_run.constprop.0+0x2580>
    53cc:	000fab03          	lw	s6,0(t6)
    53d0:	004f8f93          	addi	t6,t6,4
    53d4:	00140413          	addi	s0,s0,1
    53d8:	001b0b13          	addi	s6,s6,1
    53dc:	ff6fae23          	sw	s6,-4(t6)
    53e0:	fe9ff06f          	j	53c8 <game_run.constprop.0+0x2564>
    53e4:	00138393          	addi	t2,t2,1
    53e8:	03812b03          	lw	s6,56(sp)
    53ec:	01b080b3          	add	ra,ra,s11
    53f0:	fc7ef2e3          	bgeu	t4,t2,53b4 <game_run.constprop.0+0x2550>
    53f4:	00100713          	li	a4,1
    53f8:	000a0393          	mv	t2,s4
    53fc:	00068f93          	mv	t6,a3
    5400:	06e12423          	sw	a4,104(sp)
    5404:	00100293          	li	t0,1
    5408:	02e12c23          	sw	a4,56(sp)
    540c:	ac9ff06f          	j	4ed4 <game_run.constprop.0+0x2070>
    5410:	fff00713          	li	a4,-1
    5414:	00efa023          	sw	a4,0(t6)
    5418:	00100713          	li	a4,1
    541c:	000a0393          	mv	t2,s4
    5420:	00068f93          	mv	t6,a3
    5424:	00100293          	li	t0,1
    5428:	02e12c23          	sw	a4,56(sp)
    542c:	00100f13          	li	t5,1
    5430:	ffc00e13          	li	t3,-4
    5434:	aa1ff06f          	j	4ed4 <game_run.constprop.0+0x2070>
    5438:	fff00b93          	li	s7,-1
    543c:	f01ff06f          	j	533c <game_run.constprop.0+0x24d8>
    5440:	15c12623          	sw	t3,332(sp)
    5444:	000e0693          	mv	a3,t3
    5448:	fc4ff06f          	j	4c0c <game_run.constprop.0+0x1da8>
    544c:	fff00613          	li	a2,-1
    5450:	b80ff06f          	j	47d0 <game_run.constprop.0+0x196c>
    5454:	ffc00693          	li	a3,-4
    5458:	14812603          	lw	a2,328(sp)
    545c:	14d12623          	sw	a3,332(sp)
    5460:	00170713          	addi	a4,a4,1
    5464:	c88ff06f          	j	48ec <game_run.constprop.0+0x1a88>
    5468:	13c12983          	lw	s3,316(sp)
    546c:	14812603          	lw	a2,328(sp)
    5470:	14412883          	lw	a7,324(sp)
    5474:	00170713          	addi	a4,a4,1
    5478:	c74ff06f          	j	48ec <game_run.constprop.0+0x1a88>
    547c:	001f0f13          	addi	t5,t5,1
    5480:	01b080b3          	add	ra,ra,s11
    5484:	be0ff06f          	j	4864 <game_run.constprop.0+0x1a00>
    5488:	00100293          	li	t0,1
    548c:	87dff06f          	j	4d08 <game_run.constprop.0+0x1ea4>
    5490:	15c12623          	sw	t3,332(sp)
    5494:	000e0693          	mv	a3,t3
    5498:	a95ff06f          	j	4f2c <game_run.constprop.0+0x20c8>
    549c:	00100a93          	li	s5,1
    54a0:	ffe00613          	li	a2,-2
    54a4:	c31ff06f          	j	50d4 <game_run.constprop.0+0x2270>
    54a8:	00331713          	slli	a4,t1,0x3
    54ac:	00e58733          	add	a4,a1,a4
    54b0:	00130313          	addi	t1,t1,1
    54b4:	fff00693          	li	a3,-1
    54b8:	12612e23          	sw	t1,316(sp)
    54bc:	14812023          	sw	s0,320(sp)
    54c0:	00d72023          	sw	a3,0(a4)
    54c4:	00140a93          	addi	s5,s0,1
    54c8:	000ad463          	bgez	s5,54d0 <game_run.constprop.0+0x266c>
    54cc:	e7dfe06f          	j	4348 <game_run.constprop.0+0x14e4>
    54d0:	03c12683          	lw	a3,60(sp)
    54d4:	04812883          	lw	a7,72(sp)
    54d8:	0346d703          	lhu	a4,52(a3)
    54dc:	0446d603          	lhu	a2,68(a3)
    54e0:	04012683          	lw	a3,64(sp)
    54e4:	34e8aa23          	sw	a4,852(a7)
    54e8:	00d886b3          	add	a3,a7,a3
    54ec:	18e6a423          	sw	a4,392(a3)
    54f0:	18c6a623          	sw	a2,396(a3)
    54f4:	000016b7          	lui	a3,0x1
    54f8:	87268693          	addi	a3,a3,-1934 # 872 <CUSTOM2+0x817>
    54fc:	0156d463          	bge	a3,s5,5504 <game_run.constprop.0+0x26a0>
    5500:	e49fe06f          	j	4348 <game_run.constprop.0+0x14e4>
    5504:	415686b3          	sub	a3,a3,s5
    5508:	04100613          	li	a2,65
    550c:	00d66463          	bltu	a2,a3,5514 <game_run.constprop.0+0x26b0>
    5510:	e39fe06f          	j	4348 <game_run.constprop.0+0x14e4>
    5514:	3508a603          	lw	a2,848(a7)
    5518:	3488ae03          	lw	t3,840(a7)
    551c:	34c8a303          	lw	t1,844(a7)
    5520:	3588ae83          	lw	t4,856(a7)
    5524:	35c8af03          	lw	t5,860(a7)
    5528:	14c12683          	lw	a3,332(sp)
    552c:	13c12883          	lw	a7,316(sp)
    5530:	14012b83          	lw	s7,320(sp)
    5534:	14812d03          	lw	s10,328(sp)
    5538:	14412a03          	lw	s4,324(sp)
    553c:	0ce12423          	sw	a4,200(sp)
    5540:	004c8713          	addi	a4,s9,4
    5544:	0bc12e23          	sw	t3,188(sp)
    5548:	0cc12223          	sw	a2,196(sp)
    554c:	0c612023          	sw	t1,192(sp)
    5550:	0dd12623          	sw	t4,204(sp)
    5554:	0de12823          	sw	t5,208(sp)
    5558:	34078f93          	addi	t6,a5,832
    555c:	00000e13          	li	t3,0
    5560:	02012423          	sw	zero,40(sp)
    5564:	00000993          	li	s3,0
    5568:	00000c13          	li	s8,0
    556c:	00000613          	li	a2,0
    5570:	08e12023          	sw	a4,128(sp)
    5574:	03612c23          	sw	s6,56(sp)
    5578:	08f12223          	sw	a5,132(sp)
    557c:	07212423          	sw	s2,104(sp)
    5580:	06912623          	sw	s1,108(sp)
    5584:	09012783          	lw	a5,144(sp)
    5588:	002e1e93          	slli	t4,t3,0x2
    558c:	004a9413          	slli	s0,s5,0x4
    5590:	01d787b3          	add	a5,a5,t4
    5594:	0007a303          	lw	t1,0(a5)
    5598:	03812783          	lw	a5,56(sp)
    559c:	3e800393          	li	t2,1000
    55a0:	01031293          	slli	t0,t1,0x10
    55a4:	008787b3          	add	a5,a5,s0
    55a8:	fe000f37          	lui	t5,0xfe000
    55ac:	4102d293          	srai	t0,t0,0x10
    55b0:	01ae0713          	addi	a4,t3,26
    55b4:	01ea8f33          	add	t5,s5,t5
    55b8:	00779023          	sh	t2,0(a5)
    55bc:	0ff00393          	li	t2,255
    55c0:	00579123          	sh	t0,2(a5)
    55c4:	00e79223          	sh	a4,4(a5)
    55c8:	00779323          	sh	t2,6(a5)
    55cc:	0157a423          	sw	s5,8(a5)
    55d0:	01e7a623          	sw	t5,12(a5)
    55d4:	0a069063          	bnez	a3,5674 <game_run.constprop.0+0x2810>
    55d8:	01412783          	lw	a5,20(sp)
    55dc:	30f8f263          	bgeu	a7,a5,58e0 <game_run.constprop.0+0x2a7c>
    55e0:	00088463          	beqz	a7,55e8 <game_run.constprop.0+0x2784>
    55e4:	2f7aee63          	bltu	s5,s7,58e0 <game_run.constprop.0+0x2a7c>
    55e8:	06812783          	lw	a5,104(sp)
    55ec:	2ef77a63          	bgeu	a4,a5,58e0 <game_run.constprop.0+0x2a7c>
    55f0:	008fd783          	lhu	a5,8(t6)
    55f4:	2e078663          	beqz	a5,58e0 <game_run.constprop.0+0x2a7c>
    55f8:	00afd703          	lhu	a4,10(t6)
    55fc:	2e070263          	beqz	a4,58e0 <game_run.constprop.0+0x2a7c>
    5600:	00efcf03          	lbu	t5,14(t6)
    5604:	00300393          	li	t2,3
    5608:	2de3ec63          	bltu	t2,t5,58e0 <game_run.constprop.0+0x2a7c>
    560c:	000fa383          	lw	t2,0(t6)
    5610:	07f3f393          	andi	t2,t2,127
    5614:	2c039663          	bnez	t2,58e0 <game_run.constprop.0+0x2a7c>
    5618:	004fa383          	lw	t2,4(t6)
    561c:	00f3f093          	andi	ra,t2,15
    5620:	2c009063          	bnez	ra,58e0 <game_run.constprop.0+0x2a7c>
    5624:	00179093          	slli	ra,a5,0x1
    5628:	2a13ec63          	bltu	t2,ra,58e0 <game_run.constprop.0+0x2a7c>
    562c:	014fa383          	lw	t2,20(t6)
    5630:	2a039863          	bnez	t2,58e0 <game_run.constprop.0+0x2a7c>
    5634:	018fa383          	lw	t2,24(t6)
    5638:	2a039463          	bnez	t2,58e0 <game_run.constprop.0+0x2a7c>
    563c:	01cfa383          	lw	t2,28(t6)
    5640:	2a039063          	bnez	t2,58e0 <game_run.constprop.0+0x2a7c>
    5644:	3e878793          	addi	a5,a5,1000
    5648:	00f55463          	bge	a0,a5,5650 <game_run.constprop.0+0x27ec>
    564c:	00050793          	mv	a5,a0
    5650:	3e800393          	li	t2,1000
    5654:	1af3ca63          	blt	t2,a5,5808 <game_run.constprop.0+0x29a4>
    5658:	00389793          	slli	a5,a7,0x3
    565c:	00f587b3          	add	a5,a1,a5
    5660:	fff00713          	li	a4,-1
    5664:	00e7a023          	sw	a4,0(a5)
    5668:	000a8b93          	mv	s7,s5
    566c:	00188893          	addi	a7,a7,1
    5670:	00100c13          	li	s8,1
    5674:	0bc10793          	addi	a5,sp,188
    5678:	01d78eb3          	add	t4,a5,t4
    567c:	000ea703          	lw	a4,0(t4)
    5680:	001a8793          	addi	a5,s5,1
    5684:	0b010f13          	addi	t5,sp,176
    5688:	00000e93          	li	t4,0
    568c:	00a00093          	li	ra,10
    5690:	021773b3          	remu	t2,a4,ra
    5694:	00070293          	mv	t0,a4
    5698:	001f0f13          	addi	t5,t5,1 # fe000001 <__freertos_irq_stack_top+0xfdfe5f31>
    569c:	001e8e93          	addi	t4,t4,1
    56a0:	fe7f0fa3          	sb	t2,-1(t5)
    56a4:	00900393          	li	t2,9
    56a8:	02175733          	divu	a4,a4,ra
    56ac:	fe53e0e3          	bltu	t2,t0,568c <game_run.constprop.0+0x2828>
    56b0:	01630313          	addi	t1,t1,22
    56b4:	01031913          	slli	s2,t1,0x10
    56b8:	41095913          	srai	s2,s2,0x10
    56bc:	00090a93          	mv	s5,s2
    56c0:	00095463          	bgez	s2,56c8 <game_run.constprop.0+0x2864>
    56c4:	00000a93          	li	s5,0
    56c8:	006ad493          	srli	s1,s5,0x6
    56cc:	00100713          	li	a4,1
    56d0:	40970733          	sub	a4,a4,s1
    56d4:	06e12a23          	sw	a4,116(sp)
    56d8:	03812703          	lw	a4,56(sp)
    56dc:	01040f13          	addi	t5,s0,16
    56e0:	000e8b13          	mv	s6,t4
    56e4:	00ef0f33          	add	t5,t5,a4
    56e8:	01091713          	slli	a4,s2,0x10
    56ec:	06e12e23          	sw	a4,124(sp)
    56f0:	00078393          	mv	t2,a5
    56f4:	3e800093          	li	ra,1000
    56f8:	08f12423          	sw	a5,136(sp)
    56fc:	09c12a23          	sw	t3,148(sp)
    5700:	029d8733          	mul	a4,s11,s1
    5704:	06e12823          	sw	a4,112(sp)
    5708:	0b010793          	addi	a5,sp,176
    570c:	fffb0b13          	addi	s6,s6,-1
    5710:	01678733          	add	a4,a5,s6
    5714:	01009313          	slli	t1,ra,0x10
    5718:	000107b7          	lui	a5,0x10
    571c:	fff78793          	addi	a5,a5,-1 # ffff <game_runtime.c.454fdb9f+0x6386>
    5720:	01035313          	srli	t1,t1,0x10
    5724:	00f37333          	and	t1,t1,a5
    5728:	07c12783          	lw	a5,124(sp)
    572c:	00074703          	lbu	a4,0(a4)
    5730:	007f2423          	sw	t2,8(t5)
    5734:	00f36333          	or	t1,t1,a5
    5738:	fe0007b7          	lui	a5,0xfe000
    573c:	00f382b3          	add	t0,t2,a5
    5740:	00970713          	addi	a4,a4,9
    5744:	0ff00793          	li	a5,255
    5748:	006f2023          	sw	t1,0(t5)
    574c:	00ef1223          	sh	a4,4(t5)
    5750:	00ff1323          	sh	a5,6(t5)
    5754:	005f2623          	sw	t0,12(t5)
    5758:	00068463          	beqz	a3,5760 <game_run.constprop.0+0x28fc>
    575c:	c21fe06f          	j	437c <game_run.constprop.0+0x1518>
    5760:	01412783          	lw	a5,20(sp)
    5764:	18f8f463          	bgeu	a7,a5,58ec <game_run.constprop.0+0x2a88>
    5768:	00088463          	beqz	a7,5770 <game_run.constprop.0+0x290c>
    576c:	1973e063          	bltu	t2,s7,58ec <game_run.constprop.0+0x2a88>
    5770:	06812783          	lw	a5,104(sp)
    5774:	16f77c63          	bgeu	a4,a5,58ec <game_run.constprop.0+0x2a88>
    5778:	08412783          	lw	a5,132(sp)
    577c:	00571713          	slli	a4,a4,0x5
    5780:	00e78733          	add	a4,a5,a4
    5784:	00875303          	lhu	t1,8(a4)
    5788:	16030263          	beqz	t1,58ec <game_run.constprop.0+0x2a88>
    578c:	00a75e03          	lhu	t3,10(a4)
    5790:	140e0e63          	beqz	t3,58ec <game_run.constprop.0+0x2a88>
    5794:	00e74783          	lbu	a5,14(a4)
    5798:	00300293          	li	t0,3
    579c:	14f2e863          	bltu	t0,a5,58ec <game_run.constprop.0+0x2a88>
    57a0:	00072283          	lw	t0,0(a4)
    57a4:	07f2f293          	andi	t0,t0,127
    57a8:	14029263          	bnez	t0,58ec <game_run.constprop.0+0x2a88>
    57ac:	00472283          	lw	t0,4(a4)
    57b0:	00f2f413          	andi	s0,t0,15
    57b4:	12041c63          	bnez	s0,58ec <game_run.constprop.0+0x2a88>
    57b8:	00131413          	slli	s0,t1,0x1
    57bc:	1282e863          	bltu	t0,s0,58ec <game_run.constprop.0+0x2a88>
    57c0:	01472283          	lw	t0,20(a4)
    57c4:	12029463          	bnez	t0,58ec <game_run.constprop.0+0x2a88>
    57c8:	01872283          	lw	t0,24(a4)
    57cc:	12029063          	bnez	t0,58ec <game_run.constprop.0+0x2a88>
    57d0:	01c72283          	lw	t0,28(a4)
    57d4:	10029c63          	bnez	t0,58ec <game_run.constprop.0+0x2a88>
    57d8:	00130333          	add	t1,t1,ra
    57dc:	00655463          	bge	a0,t1,57e4 <game_run.constprop.0+0x2980>
    57e0:	00050313          	mv	t1,a0
    57e4:	1060ca63          	blt	ra,t1,58f8 <game_run.constprop.0+0x2a94>
    57e8:	00389713          	slli	a4,a7,0x3
    57ec:	00e58733          	add	a4,a1,a4
    57f0:	fff00793          	li	a5,-1
    57f4:	00f72023          	sw	a5,0(a4)
    57f8:	00038b93          	mv	s7,t2
    57fc:	00188893          	addi	a7,a7,1
    5800:	00100c13          	li	s8,1
    5804:	b79fe06f          	j	437c <game_run.constprop.0+0x1518>
    5808:	00028393          	mv	t2,t0
    580c:	0002d463          	bgez	t0,5814 <game_run.constprop.0+0x29b0>
    5810:	00000393          	li	t2,0
    5814:	00570733          	add	a4,a4,t0
    5818:	00e85463          	bge	a6,a4,5820 <game_run.constprop.0+0x29bc>
    581c:	00080713          	mv	a4,a6
    5820:	e2e3dce3          	bge	t2,a4,5658 <game_run.constprop.0+0x27f4>
    5824:	c1878293          	addi	t0,a5,-1000 # fdfffc18 <__freertos_irq_stack_top+0xfdfe5b48>
    5828:	407700b3          	sub	ra,a4,t2
    582c:	021282b3          	mul	t0,t0,ra
    5830:	005d02b3          	add	t0,s10,t0
    5834:	1fa2e663          	bltu	t0,s10,5a20 <game_run.constprop.0+0x2bbc>
    5838:	00028d13          	mv	s10,t0
    583c:	002f7f13          	andi	t5,t5,2
    5840:	00ffc283          	lbu	t0,15(t6)
    5844:	000f0463          	beqz	t5,584c <game_run.constprop.0+0x29e8>
    5848:	1e028063          	beqz	t0,5a28 <game_run.constprop.0+0x2bc4>
    584c:	fff70293          	addi	t0,a4,-1
    5850:	fff78793          	addi	a5,a5,-1
    5854:	0063df13          	srli	t5,t2,0x6
    5858:	0067d713          	srli	a4,a5,0x6
    585c:	0062d793          	srli	a5,t0,0x6
    5860:	00100293          	li	t0,1
    5864:	41e282b3          	sub	t0,t0,t5
    5868:	ff270393          	addi	t2,a4,-14
    586c:	00f282b3          	add	t0,t0,a5
    5870:	027282b3          	mul	t0,t0,t2
    5874:	06c12083          	lw	ra,108(sp)
    5878:	00389393          	slli	t2,a7,0x3
    587c:	007583b3          	add	t2,a1,t2
    5880:	414080b3          	sub	ra,ra,s4
    5884:	00188893          	addi	a7,a7,1
    5888:	1650e063          	bltu	ra,t0,59e8 <game_run.constprop.0+0x2b84>
    588c:	03ed8bb3          	mul	s7,s11,t5
    5890:	01071993          	slli	s3,a4,0x10
    5894:	01079093          	slli	ra,a5,0x10
    5898:	00f9e993          	ori	s3,s3,15
    589c:	01e0e0b3          	or	ra,ra,t5
    58a0:	005a0a33          	add	s4,s4,t0
    58a4:	0133a023          	sw	s3,0(t2)
    58a8:	0013a223          	sw	ra,4(t2)
    58ac:	15e7ee63          	bltu	a5,t5,5a08 <game_run.constprop.0+0x2ba4>
    58b0:	002b9293          	slli	t0,s7,0x2
    58b4:	005c82b3          	add	t0,s9,t0
    58b8:	00f00393          	li	t2,15
    58bc:	03c2a083          	lw	ra,60(t0)
    58c0:	00428293          	addi	t0,t0,4
    58c4:	00138393          	addi	t2,t2,1
    58c8:	00108093          	addi	ra,ra,1
    58cc:	0212ac23          	sw	ra,56(t0)
    58d0:	fe7776e3          	bgeu	a4,t2,58bc <game_run.constprop.0+0x2a58>
    58d4:	001f0f13          	addi	t5,t5,1
    58d8:	01bb8bb3          	add	s7,s7,s11
    58dc:	fd1ff06f          	j	58ac <game_run.constprop.0+0x2a48>
    58e0:	00100613          	li	a2,1
    58e4:	ffe00693          	li	a3,-2
    58e8:	d8dff06f          	j	5674 <game_run.constprop.0+0x2810>
    58ec:	00100613          	li	a2,1
    58f0:	ffe00693          	li	a3,-2
    58f4:	a89fe06f          	j	437c <game_run.constprop.0+0x1518>
    58f8:	012e0433          	add	s0,t3,s2
    58fc:	00885463          	bge	a6,s0,5904 <game_run.constprop.0+0x2aa0>
    5900:	00080413          	mv	s0,a6
    5904:	ee8ad2e3          	bge	s5,s0,57e8 <game_run.constprop.0+0x2984>
    5908:	401302b3          	sub	t0,t1,ra
    590c:	415409b3          	sub	s3,s0,s5
    5910:	033282b3          	mul	t0,t0,s3
    5914:	005d02b3          	add	t0,s10,t0
    5918:	13a2ec63          	bltu	t0,s10,5a50 <game_run.constprop.0+0x2bec>
    591c:	00028d13          	mv	s10,t0
    5920:	0027f293          	andi	t0,a5,2
    5924:	00f74703          	lbu	a4,15(a4)
    5928:	00028463          	beqz	t0,5930 <game_run.constprop.0+0x2acc>
    592c:	12070663          	beqz	a4,5a58 <game_run.constprop.0+0x2bf4>
    5930:	00100793          	li	a5,1
    5934:	0060db93          	srli	s7,ra,0x6
    5938:	41778733          	sub	a4,a5,s7
    593c:	07412783          	lw	a5,116(sp)
    5940:	fff40293          	addi	t0,s0,-1
    5944:	fff30313          	addi	t1,t1,-1
    5948:	00635313          	srli	t1,t1,0x6
    594c:	0062d293          	srli	t0,t0,0x6
    5950:	00f28433          	add	s0,t0,a5
    5954:	00670733          	add	a4,a4,t1
    5958:	02870733          	mul	a4,a4,s0
    595c:	06c12783          	lw	a5,108(sp)
    5960:	00389413          	slli	s0,a7,0x3
    5964:	00858433          	add	s0,a1,s0
    5968:	414789b3          	sub	s3,a5,s4
    596c:	00188893          	addi	a7,a7,1
    5970:	0ce9e063          	bltu	s3,a4,5a30 <game_run.constprop.0+0x2bcc>
    5974:	01029993          	slli	s3,t0,0x10
    5978:	01031c13          	slli	s8,t1,0x10
    597c:	0099e9b3          	or	s3,s3,s1
    5980:	017c67b3          	or	a5,s8,s7
    5984:	01342223          	sw	s3,4(s0)
    5988:	002b9c13          	slli	s8,s7,0x2
    598c:	07012983          	lw	s3,112(sp)
    5990:	00f42023          	sw	a5,0(s0)
    5994:	018c87b3          	add	a5,s9,s8
    5998:	00ea0a33          	add	s4,s4,a4
    599c:	00078413          	mv	s0,a5
    59a0:	00048c13          	mv	s8,s1
    59a4:	0182f463          	bgeu	t0,s8,59ac <game_run.constprop.0+0x2b48>
    59a8:	9c1fe06f          	j	4368 <game_run.constprop.0+0x1504>
    59ac:	03736863          	bltu	t1,s7,59dc <game_run.constprop.0+0x2b78>
    59b0:	08012703          	lw	a4,128(sp)
    59b4:	01330e33          	add	t3,t1,s3
    59b8:	00299793          	slli	a5,s3,0x2
    59bc:	002e1e13          	slli	t3,t3,0x2
    59c0:	008787b3          	add	a5,a5,s0
    59c4:	00ee0e33          	add	t3,t3,a4
    59c8:	0007a703          	lw	a4,0(a5)
    59cc:	00478793          	addi	a5,a5,4
    59d0:	00170713          	addi	a4,a4,1
    59d4:	fee7ae23          	sw	a4,-4(a5)
    59d8:	fefe18e3          	bne	t3,a5,59c8 <game_run.constprop.0+0x2b64>
    59dc:	001c0c13          	addi	s8,s8,1
    59e0:	01b989b3          	add	s3,s3,s11
    59e4:	fc1ff06f          	j	59a4 <game_run.constprop.0+0x2b40>
    59e8:	fff00793          	li	a5,-1
    59ec:	00f3a023          	sw	a5,0(t2)
    59f0:	000a8b93          	mv	s7,s5
    59f4:	00100993          	li	s3,1
    59f8:	00100c13          	li	s8,1
    59fc:	00100613          	li	a2,1
    5a00:	ffc00693          	li	a3,-4
    5a04:	c71ff06f          	j	5674 <game_run.constprop.0+0x2810>
    5a08:	00100793          	li	a5,1
    5a0c:	000a8b93          	mv	s7,s5
    5a10:	02f12423          	sw	a5,40(sp)
    5a14:	00100993          	li	s3,1
    5a18:	00100c13          	li	s8,1
    5a1c:	c59ff06f          	j	5674 <game_run.constprop.0+0x2810>
    5a20:	fff00d13          	li	s10,-1
    5a24:	e19ff06f          	j	583c <game_run.constprop.0+0x29d8>
    5a28:	00100993          	li	s3,1
    5a2c:	c2dff06f          	j	5658 <game_run.constprop.0+0x27f4>
    5a30:	fff00713          	li	a4,-1
    5a34:	00e42023          	sw	a4,0(s0)
    5a38:	00038b93          	mv	s7,t2
    5a3c:	00100993          	li	s3,1
    5a40:	00100c13          	li	s8,1
    5a44:	00100613          	li	a2,1
    5a48:	ffc00693          	li	a3,-4
    5a4c:	931fe06f          	j	437c <game_run.constprop.0+0x1518>
    5a50:	fff00d13          	li	s10,-1
    5a54:	ecdff06f          	j	5920 <game_run.constprop.0+0x2abc>
    5a58:	00100993          	li	s3,1
    5a5c:	d8dff06f          	j	57e8 <game_run.constprop.0+0x2984>
    5a60:	ffe00713          	li	a4,-2
    5a64:	14e12623          	sw	a4,332(sp)
    5a68:	a5dff06f          	j	54c4 <game_run.constprop.0+0x2660>
    5a6c:	ffc00713          	li	a4,-4
    5a70:	14e12623          	sw	a4,332(sp)
    5a74:	a51ff06f          	j	54c4 <game_run.constprop.0+0x2660>
    5a78:	01400893          	li	a7,20
    5a7c:	12008613          	addi	a2,ra,288
    5a80:	00280337          	lui	t1,0x280
    5a84:	00cb0633          	add	a2,s6,a2
    5a88:	44c30313          	addi	t1,t1,1100 # 28044c <__freertos_irq_stack_top+0x26637c>
    5a8c:	00ff0737          	lui	a4,0xff0
    5a90:	00662023          	sw	t1,0(a2)
    5a94:	ff000337          	lui	t1,0xff000
    5a98:	00e8ee33          	or	t3,a7,a4
    5a9c:	06030313          	addi	t1,t1,96 # ff000060 <__freertos_irq_stack_top+0xfefe5f90>
    5aa0:	01c62223          	sw	t3,4(a2)
    5aa4:	00862423          	sw	s0,8(a2)
    5aa8:	00662623          	sw	t1,12(a2)
    5aac:	26069c63          	bnez	a3,5d24 <engine.c.abacf3a2+0x23e>
    5ab0:	13c12e83          	lw	t4,316(sp)
    5ab4:	01412703          	lw	a4,20(sp)
    5ab8:	2ceefe63          	bgeu	t4,a4,5d94 <engine.c.abacf3a2+0x2ae>
    5abc:	000e8663          	beqz	t4,5ac8 <main.c.f9ff5064+0x36>
    5ac0:	14012603          	lw	a2,320(sp)
    5ac4:	2cc46863          	bltu	s0,a2,5d94 <engine.c.abacf3a2+0x2ae>
    5ac8:	2d28f663          	bgeu	a7,s2,5d94 <engine.c.abacf3a2+0x2ae>
    5acc:	00589613          	slli	a2,a7,0x5
    5ad0:	00c78633          	add	a2,a5,a2
    5ad4:	00865883          	lhu	a7,8(a2)
    5ad8:	2a088e63          	beqz	a7,5d94 <engine.c.abacf3a2+0x2ae>
    5adc:	00a65303          	lhu	t1,10(a2)
    5ae0:	2a030a63          	beqz	t1,5d94 <engine.c.abacf3a2+0x2ae>
    5ae4:	00e64f83          	lbu	t6,14(a2)
    5ae8:	00300e13          	li	t3,3
    5aec:	2bfe6463          	bltu	t3,t6,5d94 <engine.c.abacf3a2+0x2ae>
    5af0:	00062e03          	lw	t3,0(a2)
    5af4:	07fe7e13          	andi	t3,t3,127
    5af8:	280e1e63          	bnez	t3,5d94 <engine.c.abacf3a2+0x2ae>
    5afc:	00462e03          	lw	t3,4(a2)
    5b00:	00fe7f13          	andi	t5,t3,15
    5b04:	280f1863          	bnez	t5,5d94 <engine.c.abacf3a2+0x2ae>
    5b08:	00189f13          	slli	t5,a7,0x1
    5b0c:	29ee6463          	bltu	t3,t5,5d94 <engine.c.abacf3a2+0x2ae>
    5b10:	01462e03          	lw	t3,20(a2)
    5b14:	280e1063          	bnez	t3,5d94 <engine.c.abacf3a2+0x2ae>
    5b18:	01862e03          	lw	t3,24(a2)
    5b1c:	260e1c63          	bnez	t3,5d94 <engine.c.abacf3a2+0x2ae>
    5b20:	01c62f03          	lw	t5,28(a2)
    5b24:	260f1863          	bnez	t5,5d94 <engine.c.abacf3a2+0x2ae>
    5b28:	44c88893          	addi	a7,a7,1100
    5b2c:	01155463          	bge	a0,a7,5b34 <engine.c.abacf3a2+0x4e>
    5b30:	00050893          	mv	a7,a0
    5b34:	44c00e13          	li	t3,1100
    5b38:	1d1e5863          	bge	t3,a7,5d08 <engine.c.abacf3a2+0x222>
    5b3c:	02830313          	addi	t1,t1,40
    5b40:	00685463          	bge	a6,t1,5b48 <engine.c.abacf3a2+0x62>
    5b44:	00080313          	mv	t1,a6
    5b48:	02800e13          	li	t3,40
    5b4c:	1a6e5e63          	bge	t3,t1,5d08 <engine.c.abacf3a2+0x222>
    5b50:	fd830293          	addi	t0,t1,-40
    5b54:	bb488e13          	addi	t3,a7,-1100
    5b58:	025e0e33          	mul	t3,t3,t0
    5b5c:	14812283          	lw	t0,328(sp)
    5b60:	01c28e33          	add	t3,t0,t3
    5b64:	005e7463          	bgeu	t3,t0,5b6c <engine.c.abacf3a2+0x86>
    5b68:	fff00e13          	li	t3,-1
    5b6c:	15c12423          	sw	t3,328(sp)
    5b70:	002fff93          	andi	t6,t6,2
    5b74:	00f64603          	lbu	a2,15(a2)
    5b78:	000f8463          	beqz	t6,5b80 <engine.c.abacf3a2+0x9a>
    5b7c:	18060663          	beqz	a2,5d08 <engine.c.abacf3a2+0x222>
    5b80:	fff30613          	addi	a2,t1,-1
    5b84:	fff88893          	addi	a7,a7,-1
    5b88:	0068d893          	srli	a7,a7,0x6
    5b8c:	00665613          	srli	a2,a2,0x6
    5b90:	00160313          	addi	t1,a2,1
    5b94:	ff088f93          	addi	t6,a7,-16
    5b98:	026f8fb3          	mul	t6,t6,t1
    5b9c:	14412e03          	lw	t3,324(sp)
    5ba0:	003e9313          	slli	t1,t4,0x3
    5ba4:	001e8e93          	addi	t4,t4,1
    5ba8:	00658333          	add	t1,a1,t1
    5bac:	13d12e23          	sw	t4,316(sp)
    5bb0:	fff00e93          	li	t4,-1
    5bb4:	01d32023          	sw	t4,0(t1)
    5bb8:	14812023          	sw	s0,320(sp)
    5bbc:	41c48eb3          	sub	t4,s1,t3
    5bc0:	1ffee663          	bltu	t4,t6,5dac <engine.c.abacf3a2+0x2c6>
    5bc4:	01089e93          	slli	t4,a7,0x10
    5bc8:	01cf8e33          	add	t3,t6,t3
    5bcc:	011eee93          	ori	t4,t4,17
    5bd0:	01061f93          	slli	t6,a2,0x10
    5bd4:	15c12223          	sw	t3,324(sp)
    5bd8:	01d32023          	sw	t4,0(t1)
    5bdc:	01f32223          	sw	t6,4(t1)
    5be0:	00000e13          	li	t3,0
    5be4:	002e1713          	slli	a4,t3,0x2
    5be8:	00ec8733          	add	a4,s9,a4
    5bec:	01100313          	li	t1,17
    5bf0:	04472e83          	lw	t4,68(a4) # ff0044 <__freertos_irq_stack_top+0xfd5f74>
    5bf4:	00470713          	addi	a4,a4,4
    5bf8:	00130313          	addi	t1,t1,1
    5bfc:	001e8e93          	addi	t4,t4,1
    5c00:	05d72023          	sw	t4,64(a4)
    5c04:	fe68f6e3          	bgeu	a7,t1,5bf0 <engine.c.abacf3a2+0x10a>
    5c08:	001f0f13          	addi	t5,t5,1
    5c0c:	01be0e33          	add	t3,t3,s11
    5c10:	fde67ae3          	bgeu	a2,t5,5be4 <engine.c.abacf3a2+0xfe>
    5c14:	1100006f          	j	5d24 <engine.c.abacf3a2+0x23e>
    5c18:	14c12623          	sw	a2,332(sp)
    5c1c:	00060693          	mv	a3,a2
    5c20:	d34ff06f          	j	5154 <game_run.constprop.0+0x22f0>
    5c24:	01f30e33          	add	t3,t1,t6
    5c28:	01c85463          	bge	a6,t3,5c30 <engine.c.abacf3a2+0x14a>
    5c2c:	00080e13          	mv	t3,a6
    5c30:	c9cfd463          	bge	t6,t3,50b8 <game_run.constprop.0+0x2254>
    5c34:	41d882b3          	sub	t0,a7,t4
    5c38:	41fe0a33          	sub	s4,t3,t6
    5c3c:	034282b3          	mul	t0,t0,s4
    5c40:	005d02b3          	add	t0,s10,t0
    5c44:	13a2ec63          	bltu	t0,s10,5d7c <engine.c.abacf3a2+0x296>
    5c48:	00028d13          	mv	s10,t0
    5c4c:	0026f293          	andi	t0,a3,2
    5c50:	00f74703          	lbu	a4,15(a4)
    5c54:	00028463          	beqz	t0,5c5c <engine.c.abacf3a2+0x176>
    5c58:	12070663          	beqz	a4,5d84 <engine.c.abacf3a2+0x29e>
    5c5c:	fff88893          	addi	a7,a7,-1
    5c60:	fffe0e13          	addi	t3,t3,-1
    5c64:	00100693          	li	a3,1
    5c68:	006ed293          	srli	t0,t4,0x6
    5c6c:	0068d713          	srli	a4,a7,0x6
    5c70:	006e5893          	srli	a7,t3,0x6
    5c74:	40568e33          	sub	t3,a3,t0
    5c78:	08412683          	lw	a3,132(sp)
    5c7c:	00ee0e33          	add	t3,t3,a4
    5c80:	03812303          	lw	t1,56(sp)
    5c84:	00d88a33          	add	s4,a7,a3
    5c88:	034e0e33          	mul	t3,t3,s4
    5c8c:	07412683          	lw	a3,116(sp)
    5c90:	00399b93          	slli	s7,s3,0x3
    5c94:	00198c13          	addi	s8,s3,1
    5c98:	40668a33          	sub	s4,a3,t1
    5c9c:	017589b3          	add	s3,a1,s7
    5ca0:	0bca6c63          	bltu	s4,t3,5d58 <engine.c.abacf3a2+0x272>
    5ca4:	01071b93          	slli	s7,a4,0x10
    5ca8:	005be6b3          	or	a3,s7,t0
    5cac:	00d9a023          	sw	a3,0(s3)
    5cb0:	03812683          	lw	a3,56(sp)
    5cb4:	01089a13          	slli	s4,a7,0x10
    5cb8:	001a6a33          	or	s4,s4,ra
    5cbc:	00229b93          	slli	s7,t0,0x2
    5cc0:	01c686b3          	add	a3,a3,t3
    5cc4:	0149a223          	sw	s4,4(s3)
    5cc8:	08012a03          	lw	s4,128(sp)
    5ccc:	02d12c23          	sw	a3,56(sp)
    5cd0:	017c86b3          	add	a3,s9,s7
    5cd4:	00068b93          	mv	s7,a3
    5cd8:	00008993          	mv	s3,ra
    5cdc:	0738e063          	bltu	a7,s3,5d3c <engine.c.abacf3a2+0x256>
    5ce0:	002a1693          	slli	a3,s4,0x2
    5ce4:	017686b3          	add	a3,a3,s7
    5ce8:	00028313          	mv	t1,t0
    5cec:	04676263          	bltu	a4,t1,5d30 <engine.c.abacf3a2+0x24a>
    5cf0:	0006ae03          	lw	t3,0(a3)
    5cf4:	00468693          	addi	a3,a3,4
    5cf8:	00130313          	addi	t1,t1,1
    5cfc:	001e0e13          	addi	t3,t3,1
    5d00:	ffc6ae23          	sw	t3,-4(a3)
    5d04:	fe9ff06f          	j	5cec <engine.c.abacf3a2+0x206>
    5d08:	003e9613          	slli	a2,t4,0x3
    5d0c:	00c58633          	add	a2,a1,a2
    5d10:	001e8e93          	addi	t4,t4,1
    5d14:	fff00893          	li	a7,-1
    5d18:	13d12e23          	sw	t4,316(sp)
    5d1c:	14812023          	sw	s0,320(sp)
    5d20:	01162023          	sw	a7,0(a2)
    5d24:	02812703          	lw	a4,40(sp)
    5d28:	01370413          	addi	s0,a4,19
    5d2c:	c40ff06f          	j	516c <game_run.constprop.0+0x2308>
    5d30:	00198993          	addi	s3,s3,1
    5d34:	01ba0a33          	add	s4,s4,s11
    5d38:	fa5ff06f          	j	5cdc <engine.c.abacf3a2+0x1f6>
    5d3c:	00100713          	li	a4,1
    5d40:	000c0993          	mv	s3,s8
    5d44:	000f0a13          	mv	s4,t5
    5d48:	06e12423          	sw	a4,104(sp)
    5d4c:	00100b93          	li	s7,1
    5d50:	00100c13          	li	s8,1
    5d54:	b80ff06f          	j	50d4 <game_run.constprop.0+0x2270>
    5d58:	fff00713          	li	a4,-1
    5d5c:	00e9a023          	sw	a4,0(s3)
    5d60:	000f0a13          	mv	s4,t5
    5d64:	000c0993          	mv	s3,s8
    5d68:	00100b93          	li	s7,1
    5d6c:	00100c13          	li	s8,1
    5d70:	00100a93          	li	s5,1
    5d74:	ffc00613          	li	a2,-4
    5d78:	b5cff06f          	j	50d4 <game_run.constprop.0+0x2270>
    5d7c:	fff00d13          	li	s10,-1
    5d80:	ecdff06f          	j	5c4c <engine.c.abacf3a2+0x166>
    5d84:	00100b93          	li	s7,1
    5d88:	b30ff06f          	j	50b8 <game_run.constprop.0+0x2254>
    5d8c:	01300893          	li	a7,19
    5d90:	cedff06f          	j	5a7c <game_run.constprop.0+0x2c18>
    5d94:	ffe00693          	li	a3,-2
    5d98:	14d12623          	sw	a3,332(sp)
    5d9c:	f89ff06f          	j	5d24 <engine.c.abacf3a2+0x23e>
    5da0:	00100793          	li	a5,1
    5da4:	3af98323          	sb	a5,934(s3)
    5da8:	ec4fe06f          	j	446c <game_run.constprop.0+0x1608>
    5dac:	ffc00693          	li	a3,-4
    5db0:	14d12623          	sw	a3,332(sp)
    5db4:	f71ff06f          	j	5d24 <engine.c.abacf3a2+0x23e>

00005db8 <__udivdi3>:
    5db8:	00060813          	mv	a6,a2
    5dbc:	00050893          	mv	a7,a0
    5dc0:	00058713          	mv	a4,a1
    5dc4:	0e069263          	bnez	a3,5ea8 <__udivdi3+0xf0>
    5dc8:	14c5f263          	bgeu	a1,a2,5f0c <display.c.d42167d6+0x57>
    5dcc:	000107b7          	lui	a5,0x10
    5dd0:	20f66263          	bltu	a2,a5,5fd4 <display.c.d42167d6+0x11f>
    5dd4:	010007b7          	lui	a5,0x1000
    5dd8:	00f637b3          	sltu	a5,a2,a5
    5ddc:	40f007b3          	neg	a5,a5
    5de0:	ff87f793          	andi	a5,a5,-8
    5de4:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe5f48>
    5de8:	00f65333          	srl	t1,a2,a5
    5dec:	00001697          	auipc	a3,0x1
    5df0:	d9468693          	addi	a3,a3,-620 # 6b80 <__clz_tab>
    5df4:	006686b3          	add	a3,a3,t1
    5df8:	0006c683          	lbu	a3,0(a3)
    5dfc:	02000313          	li	t1,32
    5e00:	00f687b3          	add	a5,a3,a5
    5e04:	40f306b3          	sub	a3,t1,a5
    5e08:	00f30c63          	beq	t1,a5,5e20 <__udivdi3+0x68>
    5e0c:	00d59733          	sll	a4,a1,a3
    5e10:	00f557b3          	srl	a5,a0,a5
    5e14:	00d61833          	sll	a6,a2,a3
    5e18:	00e7e733          	or	a4,a5,a4
    5e1c:	00d518b3          	sll	a7,a0,a3
    5e20:	01085613          	srli	a2,a6,0x10
    5e24:	02c75533          	divu	a0,a4,a2
    5e28:	01081693          	slli	a3,a6,0x10
    5e2c:	0106d693          	srli	a3,a3,0x10
    5e30:	0108d793          	srli	a5,a7,0x10
    5e34:	02c77733          	remu	a4,a4,a2
    5e38:	02a685b3          	mul	a1,a3,a0
    5e3c:	01071713          	slli	a4,a4,0x10
    5e40:	00e7e7b3          	or	a5,a5,a4
    5e44:	00b7fc63          	bgeu	a5,a1,5e5c <__udivdi3+0xa4>
    5e48:	00f807b3          	add	a5,a6,a5
    5e4c:	fff50713          	addi	a4,a0,-1 # f80fffff <__freertos_irq_stack_top+0xf80e5f2f>
    5e50:	0107e463          	bltu	a5,a6,5e58 <__udivdi3+0xa0>
    5e54:	40b7e263          	bltu	a5,a1,6258 <display.c.d42167d6+0x3a3>
    5e58:	00070513          	mv	a0,a4
    5e5c:	40b787b3          	sub	a5,a5,a1
    5e60:	02c7d733          	divu	a4,a5,a2
    5e64:	01089893          	slli	a7,a7,0x10
    5e68:	0108d893          	srli	a7,a7,0x10
    5e6c:	02c7f7b3          	remu	a5,a5,a2
    5e70:	02e686b3          	mul	a3,a3,a4
    5e74:	01079793          	slli	a5,a5,0x10
    5e78:	00f8e8b3          	or	a7,a7,a5
    5e7c:	00d8fe63          	bgeu	a7,a3,5e98 <__udivdi3+0xe0>
    5e80:	011808b3          	add	a7,a6,a7
    5e84:	fff70793          	addi	a5,a4,-1
    5e88:	0108e663          	bltu	a7,a6,5e94 <__udivdi3+0xdc>
    5e8c:	ffe70713          	addi	a4,a4,-2
    5e90:	00d8e463          	bltu	a7,a3,5e98 <__udivdi3+0xe0>
    5e94:	00078713          	mv	a4,a5
    5e98:	01051513          	slli	a0,a0,0x10
    5e9c:	00e56533          	or	a0,a0,a4
    5ea0:	00000593          	li	a1,0
    5ea4:	00008067          	ret
    5ea8:	00d5f863          	bgeu	a1,a3,5eb8 <display.c.d42167d6+0x3>
    5eac:	00000593          	li	a1,0
    5eb0:	00000513          	li	a0,0
    5eb4:	00008067          	ret
    5eb8:	000107b7          	lui	a5,0x10
    5ebc:	1ef6ea63          	bltu	a3,a5,60b0 <display.c.d42167d6+0x1fb>
    5ec0:	010007b7          	lui	a5,0x1000
    5ec4:	00f6b7b3          	sltu	a5,a3,a5
    5ec8:	40f007b3          	neg	a5,a5
    5ecc:	ff87f793          	andi	a5,a5,-8
    5ed0:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe5f48>
    5ed4:	00f6d833          	srl	a6,a3,a5
    5ed8:	00001717          	auipc	a4,0x1
    5edc:	ca870713          	addi	a4,a4,-856 # 6b80 <__clz_tab>
    5ee0:	01070733          	add	a4,a4,a6
    5ee4:	00074703          	lbu	a4,0(a4)
    5ee8:	02000893          	li	a7,32
    5eec:	00f70733          	add	a4,a4,a5
    5ef0:	40e88833          	sub	a6,a7,a4
    5ef4:	1ee89663          	bne	a7,a4,60e0 <display.c.d42167d6+0x22b>
    5ef8:	32b6e463          	bltu	a3,a1,6220 <display.c.d42167d6+0x36b>
    5efc:	00c53533          	sltu	a0,a0,a2
    5f00:	00154513          	xori	a0,a0,1
    5f04:	00000593          	li	a1,0
    5f08:	00008067          	ret
    5f0c:	0c060c63          	beqz	a2,5fe4 <display.c.d42167d6+0x12f>
    5f10:	000107b7          	lui	a5,0x10
    5f14:	2ef67c63          	bgeu	a2,a5,620c <display.c.d42167d6+0x357>
    5f18:	10063713          	sltiu	a4,a2,256
    5f1c:	00174713          	xori	a4,a4,1
    5f20:	00371713          	slli	a4,a4,0x3
    5f24:	00e656b3          	srl	a3,a2,a4
    5f28:	00001797          	auipc	a5,0x1
    5f2c:	c5878793          	addi	a5,a5,-936 # 6b80 <__clz_tab>
    5f30:	00d787b3          	add	a5,a5,a3
    5f34:	0007c783          	lbu	a5,0(a5)
    5f38:	02000693          	li	a3,32
    5f3c:	00e787b3          	add	a5,a5,a4
    5f40:	40f68eb3          	sub	t4,a3,a5
    5f44:	0cf69463          	bne	a3,a5,600c <display.c.d42167d6+0x157>
    5f48:	40c587b3          	sub	a5,a1,a2
    5f4c:	01065693          	srli	a3,a2,0x10
    5f50:	01061613          	slli	a2,a2,0x10
    5f54:	01065613          	srli	a2,a2,0x10
    5f58:	00100593          	li	a1,1
    5f5c:	02d7d533          	divu	a0,a5,a3
    5f60:	0108d713          	srli	a4,a7,0x10
    5f64:	02d7f7b3          	remu	a5,a5,a3
    5f68:	02c50333          	mul	t1,a0,a2
    5f6c:	01079793          	slli	a5,a5,0x10
    5f70:	00f767b3          	or	a5,a4,a5
    5f74:	0067fc63          	bgeu	a5,t1,5f8c <display.c.d42167d6+0xd7>
    5f78:	00f807b3          	add	a5,a6,a5
    5f7c:	fff50713          	addi	a4,a0,-1
    5f80:	0107e463          	bltu	a5,a6,5f88 <display.c.d42167d6+0xd3>
    5f84:	2c67e463          	bltu	a5,t1,624c <display.c.d42167d6+0x397>
    5f88:	00070513          	mv	a0,a4
    5f8c:	406787b3          	sub	a5,a5,t1
    5f90:	02d7d733          	divu	a4,a5,a3
    5f94:	01089893          	slli	a7,a7,0x10
    5f98:	0108d893          	srli	a7,a7,0x10
    5f9c:	02d7f7b3          	remu	a5,a5,a3
    5fa0:	02c70633          	mul	a2,a4,a2
    5fa4:	01079793          	slli	a5,a5,0x10
    5fa8:	00f8e8b3          	or	a7,a7,a5
    5fac:	00c8fe63          	bgeu	a7,a2,5fc8 <display.c.d42167d6+0x113>
    5fb0:	011808b3          	add	a7,a6,a7
    5fb4:	fff70793          	addi	a5,a4,-1
    5fb8:	0108e663          	bltu	a7,a6,5fc4 <display.c.d42167d6+0x10f>
    5fbc:	ffe70713          	addi	a4,a4,-2
    5fc0:	00c8e463          	bltu	a7,a2,5fc8 <display.c.d42167d6+0x113>
    5fc4:	00078713          	mv	a4,a5
    5fc8:	01051513          	slli	a0,a0,0x10
    5fcc:	00e56533          	or	a0,a0,a4
    5fd0:	00008067          	ret
    5fd4:	10063793          	sltiu	a5,a2,256
    5fd8:	0017c793          	xori	a5,a5,1
    5fdc:	00379793          	slli	a5,a5,0x3
    5fe0:	e09ff06f          	j	5de8 <__udivdi3+0x30>
    5fe4:	00000693          	li	a3,0
    5fe8:	00001797          	auipc	a5,0x1
    5fec:	b9878793          	addi	a5,a5,-1128 # 6b80 <__clz_tab>
    5ff0:	00d787b3          	add	a5,a5,a3
    5ff4:	0007c783          	lbu	a5,0(a5)
    5ff8:	00000713          	li	a4,0
    5ffc:	02000693          	li	a3,32
    6000:	00e787b3          	add	a5,a5,a4
    6004:	40f68eb3          	sub	t4,a3,a5
    6008:	f4f680e3          	beq	a3,a5,5f48 <display.c.d42167d6+0x93>
    600c:	01d61833          	sll	a6,a2,t4
    6010:	00f5d333          	srl	t1,a1,a5
    6014:	01085693          	srli	a3,a6,0x10
    6018:	02d35e33          	divu	t3,t1,a3
    601c:	01081613          	slli	a2,a6,0x10
    6020:	01d595b3          	sll	a1,a1,t4
    6024:	01065613          	srli	a2,a2,0x10
    6028:	00f557b3          	srl	a5,a0,a5
    602c:	00b7e7b3          	or	a5,a5,a1
    6030:	0107d713          	srli	a4,a5,0x10
    6034:	01d518b3          	sll	a7,a0,t4
    6038:	02d37333          	remu	t1,t1,a3
    603c:	03c605b3          	mul	a1,a2,t3
    6040:	01031313          	slli	t1,t1,0x10
    6044:	00676733          	or	a4,a4,t1
    6048:	00b77e63          	bgeu	a4,a1,6064 <display.c.d42167d6+0x1af>
    604c:	00e80733          	add	a4,a6,a4
    6050:	fffe0513          	addi	a0,t3,-1
    6054:	1f076463          	bltu	a4,a6,623c <display.c.d42167d6+0x387>
    6058:	1eb77263          	bgeu	a4,a1,623c <display.c.d42167d6+0x387>
    605c:	ffee0e13          	addi	t3,t3,-2
    6060:	01070733          	add	a4,a4,a6
    6064:	40b70733          	sub	a4,a4,a1
    6068:	02d75533          	divu	a0,a4,a3
    606c:	01079793          	slli	a5,a5,0x10
    6070:	0107d793          	srli	a5,a5,0x10
    6074:	02d77733          	remu	a4,a4,a3
    6078:	02a60333          	mul	t1,a2,a0
    607c:	01071713          	slli	a4,a4,0x10
    6080:	00e7e7b3          	or	a5,a5,a4
    6084:	0067fe63          	bgeu	a5,t1,60a0 <display.c.d42167d6+0x1eb>
    6088:	00f807b3          	add	a5,a6,a5
    608c:	fff50713          	addi	a4,a0,-1
    6090:	1907ee63          	bltu	a5,a6,622c <display.c.d42167d6+0x377>
    6094:	1867fc63          	bgeu	a5,t1,622c <display.c.d42167d6+0x377>
    6098:	ffe50513          	addi	a0,a0,-2
    609c:	010787b3          	add	a5,a5,a6
    60a0:	010e1593          	slli	a1,t3,0x10
    60a4:	406787b3          	sub	a5,a5,t1
    60a8:	00a5e5b3          	or	a1,a1,a0
    60ac:	eb1ff06f          	j	5f5c <display.c.d42167d6+0xa7>
    60b0:	1006b793          	sltiu	a5,a3,256
    60b4:	0017c793          	xori	a5,a5,1
    60b8:	00379793          	slli	a5,a5,0x3
    60bc:	00f6d833          	srl	a6,a3,a5
    60c0:	00001717          	auipc	a4,0x1
    60c4:	ac070713          	addi	a4,a4,-1344 # 6b80 <__clz_tab>
    60c8:	01070733          	add	a4,a4,a6
    60cc:	00074703          	lbu	a4,0(a4)
    60d0:	02000893          	li	a7,32
    60d4:	00f70733          	add	a4,a4,a5
    60d8:	40e88833          	sub	a6,a7,a4
    60dc:	e0e88ee3          	beq	a7,a4,5ef8 <display.c.d42167d6+0x43>
    60e0:	00e65e33          	srl	t3,a2,a4
    60e4:	010696b3          	sll	a3,a3,a6
    60e8:	00de6e33          	or	t3,t3,a3
    60ec:	00e5d8b3          	srl	a7,a1,a4
    60f0:	010e5e93          	srli	t4,t3,0x10
    60f4:	03d8d7b3          	divu	a5,a7,t4
    60f8:	010e1313          	slli	t1,t3,0x10
    60fc:	010595b3          	sll	a1,a1,a6
    6100:	01035313          	srli	t1,t1,0x10
    6104:	00e55733          	srl	a4,a0,a4
    6108:	00b76733          	or	a4,a4,a1
    610c:	01075693          	srli	a3,a4,0x10
    6110:	01061633          	sll	a2,a2,a6
    6114:	03d8f8b3          	remu	a7,a7,t4
    6118:	02f305b3          	mul	a1,t1,a5
    611c:	01089893          	slli	a7,a7,0x10
    6120:	0116e6b3          	or	a3,a3,a7
    6124:	00b6fe63          	bgeu	a3,a1,6140 <display.c.d42167d6+0x28b>
    6128:	00de06b3          	add	a3,t3,a3
    612c:	fff78893          	addi	a7,a5,-1
    6130:	11c6ea63          	bltu	a3,t3,6244 <display.c.d42167d6+0x38f>
    6134:	10b6f863          	bgeu	a3,a1,6244 <display.c.d42167d6+0x38f>
    6138:	ffe78793          	addi	a5,a5,-2
    613c:	01c686b3          	add	a3,a3,t3
    6140:	40b686b3          	sub	a3,a3,a1
    6144:	03d6d5b3          	divu	a1,a3,t4
    6148:	01071713          	slli	a4,a4,0x10
    614c:	01075713          	srli	a4,a4,0x10
    6150:	03d6f6b3          	remu	a3,a3,t4
    6154:	02b308b3          	mul	a7,t1,a1
    6158:	01069693          	slli	a3,a3,0x10
    615c:	00d76733          	or	a4,a4,a3
    6160:	01177e63          	bgeu	a4,a7,617c <display.c.d42167d6+0x2c7>
    6164:	00ee0733          	add	a4,t3,a4
    6168:	fff58693          	addi	a3,a1,-1
    616c:	0dc76463          	bltu	a4,t3,6234 <display.c.d42167d6+0x37f>
    6170:	0d177263          	bgeu	a4,a7,6234 <display.c.d42167d6+0x37f>
    6174:	ffe58593          	addi	a1,a1,-2
    6178:	01c70733          	add	a4,a4,t3
    617c:	01079793          	slli	a5,a5,0x10
    6180:	00010eb7          	lui	t4,0x10
    6184:	00b7e7b3          	or	a5,a5,a1
    6188:	fffe8693          	addi	a3,t4,-1 # ffff <game_runtime.c.454fdb9f+0x6386>
    618c:	00d7f5b3          	and	a1,a5,a3
    6190:	0107d313          	srli	t1,a5,0x10
    6194:	00d676b3          	and	a3,a2,a3
    6198:	01065613          	srli	a2,a2,0x10
    619c:	02d58e33          	mul	t3,a1,a3
    61a0:	41170733          	sub	a4,a4,a7
    61a4:	02d306b3          	mul	a3,t1,a3
    61a8:	010e5893          	srli	a7,t3,0x10
    61ac:	02c585b3          	mul	a1,a1,a2
    61b0:	00d585b3          	add	a1,a1,a3
    61b4:	00b885b3          	add	a1,a7,a1
    61b8:	02c30333          	mul	t1,t1,a2
    61bc:	00d5f463          	bgeu	a1,a3,61c4 <display.c.d42167d6+0x30f>
    61c0:	01d30333          	add	t1,t1,t4
    61c4:	0105d693          	srli	a3,a1,0x10
    61c8:	006686b3          	add	a3,a3,t1
    61cc:	02d76a63          	bltu	a4,a3,6200 <display.c.d42167d6+0x34b>
    61d0:	00d70863          	beq	a4,a3,61e0 <display.c.d42167d6+0x32b>
    61d4:	00078513          	mv	a0,a5
    61d8:	00000593          	li	a1,0
    61dc:	00008067          	ret
    61e0:	000106b7          	lui	a3,0x10
    61e4:	fff68693          	addi	a3,a3,-1 # ffff <game_runtime.c.454fdb9f+0x6386>
    61e8:	00d5f733          	and	a4,a1,a3
    61ec:	01071713          	slli	a4,a4,0x10
    61f0:	00de7e33          	and	t3,t3,a3
    61f4:	01051533          	sll	a0,a0,a6
    61f8:	01c70733          	add	a4,a4,t3
    61fc:	fce57ce3          	bgeu	a0,a4,61d4 <display.c.d42167d6+0x31f>
    6200:	fff78513          	addi	a0,a5,-1
    6204:	00000593          	li	a1,0
    6208:	00008067          	ret
    620c:	010007b7          	lui	a5,0x1000
    6210:	04f67a63          	bgeu	a2,a5,6264 <display.c.d42167d6+0x3af>
    6214:	01065693          	srli	a3,a2,0x10
    6218:	01000713          	li	a4,16
    621c:	d0dff06f          	j	5f28 <display.c.d42167d6+0x73>
    6220:	00000593          	li	a1,0
    6224:	00100513          	li	a0,1
    6228:	00008067          	ret
    622c:	00070513          	mv	a0,a4
    6230:	e71ff06f          	j	60a0 <display.c.d42167d6+0x1eb>
    6234:	00068593          	mv	a1,a3
    6238:	f45ff06f          	j	617c <display.c.d42167d6+0x2c7>
    623c:	00050e13          	mv	t3,a0
    6240:	e25ff06f          	j	6064 <display.c.d42167d6+0x1af>
    6244:	00088793          	mv	a5,a7
    6248:	ef9ff06f          	j	6140 <display.c.d42167d6+0x28b>
    624c:	ffe50513          	addi	a0,a0,-2
    6250:	010787b3          	add	a5,a5,a6
    6254:	d39ff06f          	j	5f8c <display.c.d42167d6+0xd7>
    6258:	ffe50513          	addi	a0,a0,-2
    625c:	010787b3          	add	a5,a5,a6
    6260:	bfdff06f          	j	5e5c <__udivdi3+0xa4>
    6264:	01865693          	srli	a3,a2,0x18
    6268:	01800713          	li	a4,24
    626c:	cbdff06f          	j	5f28 <display.c.d42167d6+0x73>

00006270 <__umoddi3>:
    6270:	00060813          	mv	a6,a2
    6274:	00050893          	mv	a7,a0
    6278:	00058313          	mv	t1,a1
    627c:	00058713          	mv	a4,a1
    6280:	0c069a63          	bnez	a3,6354 <scene.c.9a8aed09+0x9f>
    6284:	12c5fe63          	bgeu	a1,a2,63c0 <scene.c.9a8aed09+0x10b>
    6288:	000107b7          	lui	a5,0x10
    628c:	1ef66063          	bltu	a2,a5,646c <scene.c.9a8aed09+0x1b7>
    6290:	010007b7          	lui	a5,0x1000
    6294:	00f637b3          	sltu	a5,a2,a5
    6298:	40f007b3          	neg	a5,a5
    629c:	ff87f793          	andi	a5,a5,-8
    62a0:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe5f48>
    62a4:	00f65333          	srl	t1,a2,a5
    62a8:	00001697          	auipc	a3,0x1
    62ac:	8d868693          	addi	a3,a3,-1832 # 6b80 <__clz_tab>
    62b0:	006686b3          	add	a3,a3,t1
    62b4:	0006c683          	lbu	a3,0(a3)
    62b8:	02000313          	li	t1,32
    62bc:	00f687b3          	add	a5,a3,a5
    62c0:	40f306b3          	sub	a3,t1,a5
    62c4:	00f30c63          	beq	t1,a5,62dc <scene.c.9a8aed09+0x27>
    62c8:	00d59733          	sll	a4,a1,a3
    62cc:	00f557b3          	srl	a5,a0,a5
    62d0:	00d61833          	sll	a6,a2,a3
    62d4:	00e7e733          	or	a4,a5,a4
    62d8:	00d518b3          	sll	a7,a0,a3
    62dc:	01085593          	srli	a1,a6,0x10
    62e0:	02b75633          	divu	a2,a4,a1
    62e4:	01081313          	slli	t1,a6,0x10
    62e8:	01035313          	srli	t1,t1,0x10
    62ec:	0108d793          	srli	a5,a7,0x10
    62f0:	02b77733          	remu	a4,a4,a1
    62f4:	02660633          	mul	a2,a2,t1
    62f8:	01071713          	slli	a4,a4,0x10
    62fc:	00e7e7b3          	or	a5,a5,a4
    6300:	00c7f863          	bgeu	a5,a2,6310 <scene.c.9a8aed09+0x5b>
    6304:	00f807b3          	add	a5,a6,a5
    6308:	0107e463          	bltu	a5,a6,6310 <scene.c.9a8aed09+0x5b>
    630c:	3cc7e463          	bltu	a5,a2,66d4 <scene_bins.c.842c3950+0x55>
    6310:	40c787b3          	sub	a5,a5,a2
    6314:	02b7d733          	divu	a4,a5,a1
    6318:	01089513          	slli	a0,a7,0x10
    631c:	01055513          	srli	a0,a0,0x10
    6320:	02b7f7b3          	remu	a5,a5,a1
    6324:	02670733          	mul	a4,a4,t1
    6328:	01079793          	slli	a5,a5,0x10
    632c:	00f56533          	or	a0,a0,a5
    6330:	00e57a63          	bgeu	a0,a4,6344 <scene.c.9a8aed09+0x8f>
    6334:	00a80533          	add	a0,a6,a0
    6338:	01056663          	bltu	a0,a6,6344 <scene.c.9a8aed09+0x8f>
    633c:	00e57463          	bgeu	a0,a4,6344 <scene.c.9a8aed09+0x8f>
    6340:	01050533          	add	a0,a0,a6
    6344:	40e50533          	sub	a0,a0,a4
    6348:	00d55533          	srl	a0,a0,a3
    634c:	00000593          	li	a1,0
    6350:	00008067          	ret
    6354:	00d5f463          	bgeu	a1,a3,635c <scene.c.9a8aed09+0xa7>
    6358:	00008067          	ret
    635c:	000107b7          	lui	a5,0x10
    6360:	1cf6e863          	bltu	a3,a5,6530 <scene.c.9a8aed09+0x27b>
    6364:	010007b7          	lui	a5,0x1000
    6368:	00f6b7b3          	sltu	a5,a3,a5
    636c:	40f007b3          	neg	a5,a5
    6370:	ff87f793          	andi	a5,a5,-8
    6374:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe5f48>
    6378:	00f6d833          	srl	a6,a3,a5
    637c:	00001717          	auipc	a4,0x1
    6380:	80470713          	addi	a4,a4,-2044 # 6b80 <__clz_tab>
    6384:	01070733          	add	a4,a4,a6
    6388:	00074703          	lbu	a4,0(a4)
    638c:	02000e13          	li	t3,32
    6390:	00f70733          	add	a4,a4,a5
    6394:	40ee0833          	sub	a6,t3,a4
    6398:	1cee1463          	bne	t3,a4,6560 <scene.c.9a8aed09+0x2ab>
    639c:	00b6e463          	bltu	a3,a1,63a4 <scene.c.9a8aed09+0xef>
    63a0:	00c56a63          	bltu	a0,a2,63b4 <scene.c.9a8aed09+0xff>
    63a4:	40c508b3          	sub	a7,a0,a2
    63a8:	40d586b3          	sub	a3,a1,a3
    63ac:	01153333          	sltu	t1,a0,a7
    63b0:	40668333          	sub	t1,a3,t1
    63b4:	00088513          	mv	a0,a7
    63b8:	00030593          	mv	a1,t1
    63bc:	00008067          	ret
    63c0:	0a060e63          	beqz	a2,647c <scene.c.9a8aed09+0x1c7>
    63c4:	000107b7          	lui	a5,0x10
    63c8:	2ef67463          	bgeu	a2,a5,66b0 <scene_bins.c.842c3950+0x31>
    63cc:	10063713          	sltiu	a4,a2,256
    63d0:	00174713          	xori	a4,a4,1
    63d4:	00371713          	slli	a4,a4,0x3
    63d8:	00e656b3          	srl	a3,a2,a4
    63dc:	00000797          	auipc	a5,0x0
    63e0:	7a478793          	addi	a5,a5,1956 # 6b80 <__clz_tab>
    63e4:	00d787b3          	add	a5,a5,a3
    63e8:	0007c783          	lbu	a5,0(a5)
    63ec:	02000313          	li	t1,32
    63f0:	00e787b3          	add	a5,a5,a4
    63f4:	40f306b3          	sub	a3,t1,a5
    63f8:	0af31663          	bne	t1,a5,64a4 <scene.c.9a8aed09+0x1ef>
    63fc:	40c58733          	sub	a4,a1,a2
    6400:	01065313          	srli	t1,a2,0x10
    6404:	01061613          	slli	a2,a2,0x10
    6408:	01065613          	srli	a2,a2,0x10
    640c:	026755b3          	divu	a1,a4,t1
    6410:	0108d793          	srli	a5,a7,0x10
    6414:	02677733          	remu	a4,a4,t1
    6418:	02c585b3          	mul	a1,a1,a2
    641c:	01071713          	slli	a4,a4,0x10
    6420:	00e7e7b3          	or	a5,a5,a4
    6424:	00b7fa63          	bgeu	a5,a1,6438 <scene.c.9a8aed09+0x183>
    6428:	00f807b3          	add	a5,a6,a5
    642c:	0107e663          	bltu	a5,a6,6438 <scene.c.9a8aed09+0x183>
    6430:	00b7f463          	bgeu	a5,a1,6438 <scene.c.9a8aed09+0x183>
    6434:	010787b3          	add	a5,a5,a6
    6438:	40b787b3          	sub	a5,a5,a1
    643c:	0267d733          	divu	a4,a5,t1
    6440:	01089893          	slli	a7,a7,0x10
    6444:	0108d893          	srli	a7,a7,0x10
    6448:	0267f7b3          	remu	a5,a5,t1
    644c:	02c70733          	mul	a4,a4,a2
    6450:	01079513          	slli	a0,a5,0x10
    6454:	00a8e533          	or	a0,a7,a0
    6458:	ece56ee3          	bltu	a0,a4,6334 <scene.c.9a8aed09+0x7f>
    645c:	40e50533          	sub	a0,a0,a4
    6460:	00d55533          	srl	a0,a0,a3
    6464:	00000593          	li	a1,0
    6468:	00008067          	ret
    646c:	10063793          	sltiu	a5,a2,256
    6470:	0017c793          	xori	a5,a5,1
    6474:	00379793          	slli	a5,a5,0x3
    6478:	e2dff06f          	j	62a4 <__umoddi3+0x34>
    647c:	00000693          	li	a3,0
    6480:	00000797          	auipc	a5,0x0
    6484:	70078793          	addi	a5,a5,1792 # 6b80 <__clz_tab>
    6488:	00d787b3          	add	a5,a5,a3
    648c:	0007c783          	lbu	a5,0(a5)
    6490:	00000713          	li	a4,0
    6494:	02000313          	li	t1,32
    6498:	00e787b3          	add	a5,a5,a4
    649c:	40f306b3          	sub	a3,t1,a5
    64a0:	f4f30ee3          	beq	t1,a5,63fc <scene.c.9a8aed09+0x147>
    64a4:	00d61833          	sll	a6,a2,a3
    64a8:	00f5de33          	srl	t3,a1,a5
    64ac:	01085313          	srli	t1,a6,0x10
    64b0:	026e5eb3          	divu	t4,t3,t1
    64b4:	01081613          	slli	a2,a6,0x10
    64b8:	00d595b3          	sll	a1,a1,a3
    64bc:	00f55733          	srl	a4,a0,a5
    64c0:	01065613          	srli	a2,a2,0x10
    64c4:	00b76733          	or	a4,a4,a1
    64c8:	01075793          	srli	a5,a4,0x10
    64cc:	00d518b3          	sll	a7,a0,a3
    64d0:	026e7e33          	remu	t3,t3,t1
    64d4:	02ce85b3          	mul	a1,t4,a2
    64d8:	010e1e13          	slli	t3,t3,0x10
    64dc:	01c7e7b3          	or	a5,a5,t3
    64e0:	00b7fa63          	bgeu	a5,a1,64f4 <scene.c.9a8aed09+0x23f>
    64e4:	00f807b3          	add	a5,a6,a5
    64e8:	0107e663          	bltu	a5,a6,64f4 <scene.c.9a8aed09+0x23f>
    64ec:	00b7f463          	bgeu	a5,a1,64f4 <scene.c.9a8aed09+0x23f>
    64f0:	010787b3          	add	a5,a5,a6
    64f4:	40b787b3          	sub	a5,a5,a1
    64f8:	0267d5b3          	divu	a1,a5,t1
    64fc:	01071713          	slli	a4,a4,0x10
    6500:	01075713          	srli	a4,a4,0x10
    6504:	0267f7b3          	remu	a5,a5,t1
    6508:	02c585b3          	mul	a1,a1,a2
    650c:	01079793          	slli	a5,a5,0x10
    6510:	00f76733          	or	a4,a4,a5
    6514:	00b77a63          	bgeu	a4,a1,6528 <scene.c.9a8aed09+0x273>
    6518:	00e80733          	add	a4,a6,a4
    651c:	01076663          	bltu	a4,a6,6528 <scene.c.9a8aed09+0x273>
    6520:	00b77463          	bgeu	a4,a1,6528 <scene.c.9a8aed09+0x273>
    6524:	01070733          	add	a4,a4,a6
    6528:	40b70733          	sub	a4,a4,a1
    652c:	ee1ff06f          	j	640c <scene.c.9a8aed09+0x157>
    6530:	1006b793          	sltiu	a5,a3,256
    6534:	0017c793          	xori	a5,a5,1
    6538:	00379793          	slli	a5,a5,0x3
    653c:	00f6d833          	srl	a6,a3,a5
    6540:	00000717          	auipc	a4,0x0
    6544:	64070713          	addi	a4,a4,1600 # 6b80 <__clz_tab>
    6548:	01070733          	add	a4,a4,a6
    654c:	00074703          	lbu	a4,0(a4)
    6550:	02000e13          	li	t3,32
    6554:	00f70733          	add	a4,a4,a5
    6558:	40ee0833          	sub	a6,t3,a4
    655c:	e4ee00e3          	beq	t3,a4,639c <scene.c.9a8aed09+0xe7>
    6560:	010696b3          	sll	a3,a3,a6
    6564:	00e658b3          	srl	a7,a2,a4
    6568:	00d8e8b3          	or	a7,a7,a3
    656c:	00e5de33          	srl	t3,a1,a4
    6570:	0108df13          	srli	t5,a7,0x10
    6574:	03ee57b3          	divu	a5,t3,t5
    6578:	01089e93          	slli	t4,a7,0x10
    657c:	010ede93          	srli	t4,t4,0x10
    6580:	00e556b3          	srl	a3,a0,a4
    6584:	01051333          	sll	t1,a0,a6
    6588:	010595b3          	sll	a1,a1,a6
    658c:	00b6e5b3          	or	a1,a3,a1
    6590:	0105d693          	srli	a3,a1,0x10
    6594:	01061633          	sll	a2,a2,a6
    6598:	03ee7e33          	remu	t3,t3,t5
    659c:	02fe8533          	mul	a0,t4,a5
    65a0:	010e1e13          	slli	t3,t3,0x10
    65a4:	01c6e6b3          	or	a3,a3,t3
    65a8:	00a6fe63          	bgeu	a3,a0,65c4 <scene.c.9a8aed09+0x30f>
    65ac:	00d886b3          	add	a3,a7,a3
    65b0:	fff78e13          	addi	t3,a5,-1
    65b4:	1116ec63          	bltu	a3,a7,66cc <scene_bins.c.842c3950+0x4d>
    65b8:	10a6fa63          	bgeu	a3,a0,66cc <scene_bins.c.842c3950+0x4d>
    65bc:	ffe78793          	addi	a5,a5,-2
    65c0:	011686b3          	add	a3,a3,a7
    65c4:	40a686b3          	sub	a3,a3,a0
    65c8:	03e6d533          	divu	a0,a3,t5
    65cc:	01059593          	slli	a1,a1,0x10
    65d0:	0105d593          	srli	a1,a1,0x10
    65d4:	03e6f6b3          	remu	a3,a3,t5
    65d8:	02ae8eb3          	mul	t4,t4,a0
    65dc:	01069693          	slli	a3,a3,0x10
    65e0:	00d5e5b3          	or	a1,a1,a3
    65e4:	01d5fe63          	bgeu	a1,t4,6600 <scene.c.9a8aed09+0x34b>
    65e8:	00b885b3          	add	a1,a7,a1
    65ec:	fff50693          	addi	a3,a0,-1
    65f0:	0d15ea63          	bltu	a1,a7,66c4 <scene_bins.c.842c3950+0x45>
    65f4:	0dd5f863          	bgeu	a1,t4,66c4 <scene_bins.c.842c3950+0x45>
    65f8:	ffe50513          	addi	a0,a0,-2
    65fc:	011585b3          	add	a1,a1,a7
    6600:	01079693          	slli	a3,a5,0x10
    6604:	000102b7          	lui	t0,0x10
    6608:	00a6e6b3          	or	a3,a3,a0
    660c:	fff28513          	addi	a0,t0,-1 # ffff <game_runtime.c.454fdb9f+0x6386>
    6610:	00a6fe33          	and	t3,a3,a0
    6614:	01065f93          	srli	t6,a2,0x10
    6618:	0106d693          	srli	a3,a3,0x10
    661c:	00a67533          	and	a0,a2,a0
    6620:	02ae0f33          	mul	t5,t3,a0
    6624:	41d585b3          	sub	a1,a1,t4
    6628:	02a68533          	mul	a0,a3,a0
    662c:	010f5793          	srli	a5,t5,0x10
    6630:	03fe0e33          	mul	t3,t3,t6
    6634:	00ae0e33          	add	t3,t3,a0
    6638:	01c787b3          	add	a5,a5,t3
    663c:	03f686b3          	mul	a3,a3,t6
    6640:	00a7f463          	bgeu	a5,a0,6648 <scene.c.9a8aed09+0x393>
    6644:	005686b3          	add	a3,a3,t0
    6648:	00010eb7          	lui	t4,0x10
    664c:	fffe8e93          	addi	t4,t4,-1 # ffff <game_runtime.c.454fdb9f+0x6386>
    6650:	01d7f533          	and	a0,a5,t4
    6654:	0107de13          	srli	t3,a5,0x10
    6658:	01051513          	slli	a0,a0,0x10
    665c:	01df7f33          	and	t5,t5,t4
    6660:	00de07b3          	add	a5,t3,a3
    6664:	01e50533          	add	a0,a0,t5
    6668:	02f5e863          	bltu	a1,a5,6698 <scene_bins.c.842c3950+0x19>
    666c:	02f58463          	beq	a1,a5,6694 <scene_bins.c.842c3950+0x15>
    6670:	40a30533          	sub	a0,t1,a0
    6674:	00a33333          	sltu	t1,t1,a0
    6678:	40f585b3          	sub	a1,a1,a5
    667c:	406585b3          	sub	a1,a1,t1
    6680:	00e59733          	sll	a4,a1,a4
    6684:	01055533          	srl	a0,a0,a6
    6688:	00a76533          	or	a0,a4,a0
    668c:	0105d5b3          	srl	a1,a1,a6
    6690:	00008067          	ret
    6694:	fca37ee3          	bgeu	t1,a0,6670 <scene.c.9a8aed09+0x3bb>
    6698:	40c50633          	sub	a2,a0,a2
    669c:	00c53533          	sltu	a0,a0,a2
    66a0:	011508b3          	add	a7,a0,a7
    66a4:	411787b3          	sub	a5,a5,a7
    66a8:	00060513          	mv	a0,a2
    66ac:	fc5ff06f          	j	6670 <scene.c.9a8aed09+0x3bb>
    66b0:	010007b7          	lui	a5,0x1000
    66b4:	02f67463          	bgeu	a2,a5,66dc <scene_bins.c.842c3950+0x5d>
    66b8:	01065693          	srli	a3,a2,0x10
    66bc:	01000713          	li	a4,16
    66c0:	d1dff06f          	j	63dc <scene.c.9a8aed09+0x127>
    66c4:	00068513          	mv	a0,a3
    66c8:	f39ff06f          	j	6600 <scene.c.9a8aed09+0x34b>
    66cc:	000e0793          	mv	a5,t3
    66d0:	ef5ff06f          	j	65c4 <scene.c.9a8aed09+0x30f>
    66d4:	010787b3          	add	a5,a5,a6
    66d8:	c39ff06f          	j	6310 <scene.c.9a8aed09+0x5b>
    66dc:	01865693          	srli	a3,a2,0x18
    66e0:	01800713          	li	a4,24
    66e4:	cf9ff06f          	j	63dc <scene.c.9a8aed09+0x127>
