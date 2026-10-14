
C:\Users\jinch\OneDrive\Competition\FPGA\Engine\build\platform_software\soc_game_live\soc_game_live.elf:     file format elf32-littleriscv


Disassembly of section .init:

00001000 <_start>:
    1000:	00006197          	auipc	gp,0x6
    1004:	74018193          	addi	gp,gp,1856 # 7740 <__global_pointer$>

00001008 <init>:
    1008:	00019117          	auipc	sp,0x19
    100c:	39810113          	addi	sp,sp,920 # 1a3a0 <__freertos_irq_stack_top>
    1010:	00006517          	auipc	a0,0x6
    1014:	9a450513          	addi	a0,a0,-1628 # 69b4 <_data>
    1018:	00006597          	auipc	a1,0x6
    101c:	99c58593          	addi	a1,a1,-1636 # 69b4 <_data>
    1020:	82418613          	addi	a2,gp,-2012 # 6f64 <__bss_start>
    1024:	00c5fc63          	bgeu	a1,a2,103c <init+0x34>
    1028:	00052283          	lw	t0,0(a0)
    102c:	0055a023          	sw	t0,0(a1)
    1030:	00450513          	addi	a0,a0,4
    1034:	00458593          	addi	a1,a1,4
    1038:	fec5e8e3          	bltu	a1,a2,1028 <init+0x20>
    103c:	82418513          	addi	a0,gp,-2012 # 6f64 <__bss_start>
    1040:	00018597          	auipc	a1,0x18
    1044:	35858593          	addi	a1,a1,856 # 19398 <_end>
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
    106c:	335020ef          	jal	ra,3ba0 <game_run.constprop.0>

00001070 <engine_fill_submit>:
    1070:	00052303          	lw	t1,0(a0)
    1074:	324748b7          	lui	a7,0x32474
    1078:	34588893          	addi	a7,a7,837 # 32474345 <__freertos_irq_stack_top+0x32459fa5>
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
    1150:	ffe80893          	addi	a7,a6,-2 # fffe <game_runtime.c.2bdd49bd+0x63d3>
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
    11b4:	34570713          	addi	a4,a4,837 # 32474345 <__freertos_irq_stack_top+0x32459fa5>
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
    1260:	00072703          	lw	a4,0(a4) # 50000 <__freertos_irq_stack_top+0x35c60>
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
    13d4:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff5c64>
    13d8:	0107d793          	srli	a5,a5,0x10
    13dc:	0ff7f793          	zext.b	a5,a5
    13e0:	fe078ae3          	beqz	a5,13d4 <_putchar_s+0x10>
    13e4:	00d72023          	sw	a3,0(a4)
    13e8:	00054683          	lbu	a3,0(a0)
    13ec:	fe0692e3          	bnez	a3,13d0 <_putchar_s+0xc>
    13f0:	00008067          	ret

000013f4 <now>:
    13f4:	f8b0c7b7          	lui	a5,0xf8b0c
    13f8:	ff87a503          	lw	a0,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1c58>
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

000014b4 <game_export.constprop.0>:
    14b4:	00051463          	bnez	a0,14bc <game_export.constprop.0+0x8>
    14b8:	6f40106f          	j	2bac <game_export.constprop.0+0x16f8>
    14bc:	00059463          	bnez	a1,14c4 <game_export.constprop.0+0x10>
    14c0:	6ec0106f          	j	2bac <game_export.constprop.0+0x16f8>
    14c4:	00007337          	lui	t1,0x7
    14c8:	000127b7          	lui	a5,0x12
    14cc:	34c30313          	addi	t1,t1,844 # 734c <game>
    14d0:	00f306b3          	add	a3,t1,a5
    14d4:	0346de83          	lhu	t4,52(a3)
    14d8:	f9010113          	addi	sp,sp,-112
    14dc:	000017b7          	lui	a5,0x1
    14e0:	06812623          	sw	s0,108(sp)
    14e4:	06912423          	sw	s1,104(sp)
    14e8:	07212223          	sw	s2,100(sp)
    14ec:	07312023          	sw	s3,96(sp)
    14f0:	05412e23          	sw	s4,92(sp)
    14f4:	05512c23          	sw	s5,88(sp)
    14f8:	05612a23          	sw	s6,84(sp)
    14fc:	05712823          	sw	s7,80(sp)
    1500:	05812623          	sw	s8,76(sp)
    1504:	05912423          	sw	s9,72(sp)
    1508:	05a12223          	sw	s10,68(sp)
    150c:	05b12023          	sw	s11,64(sp)
    1510:	00d12823          	sw	a3,16(sp)
    1514:	83078793          	addi	a5,a5,-2000 # 830 <CUSTOM2+0x7d5>
    1518:	020e8713          	addi	a4,t4,32
    151c:	00e7f463          	bgeu	a5,a4,1524 <game_export.constprop.0+0x70>
    1520:	6a00106f          	j	2bc0 <game_export.constprop.0+0x170c>
    1524:	03c6db83          	lhu	s7,60(a3)
    1528:	1e0b8463          	beqz	s7,1710 <game_export.constprop.0+0x25c>
    152c:	00061463          	bnez	a2,1534 <game_export.constprop.0+0x80>
    1530:	4580106f          	j	2988 <game_export.constprop.0+0x14d4>
    1534:	04062783          	lw	a5,64(a2)
    1538:	00078463          	beqz	a5,1540 <game_export.constprop.0+0x8c>
    153c:	44c0106f          	j	2988 <game_export.constprop.0+0x14d4>
    1540:	03062f03          	lw	t5,48(a2)
    1544:	02862783          	lw	a5,40(a2)
    1548:	00ff6463          	bltu	t5,a5,1550 <game_export.constprop.0+0x9c>
    154c:	5cc0106f          	j	2b18 <game_export.constprop.0+0x1664>
    1550:	000f0463          	beqz	t5,1558 <game_export.constprop.0+0xa4>
    1554:	5b80106f          	j	2b0c <game_export.constprop.0+0x1658>
    1558:	01462703          	lw	a4,20(a2)
    155c:	00100793          	li	a5,1
    1560:	00062803          	lw	a6,0(a2)
    1564:	01862f83          	lw	t6,24(a2)
    1568:	01c62e03          	lw	t3,28(a2)
    156c:	00e7e463          	bltu	a5,a4,1574 <game_export.constprop.0+0xc0>
    1570:	5a80106f          	j	2b18 <game_export.constprop.0+0x1664>
    1574:	02885783          	lhu	a5,40(a6)
    1578:	00079463          	bnez	a5,1580 <game_export.constprop.0+0xcc>
    157c:	59c0106f          	j	2b18 <game_export.constprop.0+0x1664>
    1580:	02a85683          	lhu	a3,42(a6)
    1584:	00069463          	bnez	a3,158c <game_export.constprop.0+0xd8>
    1588:	5900106f          	j	2b18 <game_export.constprop.0+0x1664>
    158c:	02e84883          	lbu	a7,46(a6)
    1590:	00300713          	li	a4,3
    1594:	01177463          	bgeu	a4,a7,159c <game_export.constprop.0+0xe8>
    1598:	5800106f          	j	2b18 <game_export.constprop.0+0x1664>
    159c:	02082703          	lw	a4,32(a6)
    15a0:	07f77713          	andi	a4,a4,127
    15a4:	00070463          	beqz	a4,15ac <game_export.constprop.0+0xf8>
    15a8:	5700106f          	j	2b18 <game_export.constprop.0+0x1664>
    15ac:	02482703          	lw	a4,36(a6)
    15b0:	00f77293          	andi	t0,a4,15
    15b4:	00028463          	beqz	t0,15bc <game_export.constprop.0+0x108>
    15b8:	5600106f          	j	2b18 <game_export.constprop.0+0x1664>
    15bc:	00179293          	slli	t0,a5,0x1
    15c0:	00577463          	bgeu	a4,t0,15c8 <game_export.constprop.0+0x114>
    15c4:	5540106f          	j	2b18 <game_export.constprop.0+0x1664>
    15c8:	03482703          	lw	a4,52(a6)
    15cc:	00070463          	beqz	a4,15d4 <game_export.constprop.0+0x120>
    15d0:	5480106f          	j	2b18 <game_export.constprop.0+0x1664>
    15d4:	03882703          	lw	a4,56(a6)
    15d8:	00070463          	beqz	a4,15e0 <game_export.constprop.0+0x12c>
    15dc:	53c0106f          	j	2b18 <game_export.constprop.0+0x1664>
    15e0:	03c82703          	lw	a4,60(a6)
    15e4:	00070463          	beqz	a4,15ec <game_export.constprop.0+0x138>
    15e8:	5300106f          	j	2b18 <game_export.constprop.0+0x1664>
    15ec:	1c078793          	addi	a5,a5,448
    15f0:	00ffd463          	bge	t6,a5,15f8 <game_export.constprop.0+0x144>
    15f4:	000f8793          	mv	a5,t6
    15f8:	1c000713          	li	a4,448
    15fc:	00f74463          	blt	a4,a5,1604 <game_export.constprop.0+0x150>
    1600:	3680106f          	j	2968 <game_export.constprop.0+0x14b4>
    1604:	04068693          	addi	a3,a3,64
    1608:	00de5463          	bge	t3,a3,1610 <game_export.constprop.0+0x15c>
    160c:	5740106f          	j	2b80 <game_export.constprop.0+0x16cc>
    1610:	04000713          	li	a4,64
    1614:	00d74463          	blt	a4,a3,161c <game_export.constprop.0+0x168>
    1618:	3500106f          	j	2968 <game_export.constprop.0+0x14b4>
    161c:	fc068e13          	addi	t3,a3,-64
    1620:	e4078713          	addi	a4,a5,-448
    1624:	03c70733          	mul	a4,a4,t3
    1628:	03c62e03          	lw	t3,60(a2)
    162c:	00ee0733          	add	a4,t3,a4
    1630:	01c77463          	bgeu	a4,t3,1638 <game_export.constprop.0+0x184>
    1634:	fff00713          	li	a4,-1
    1638:	02e62e23          	sw	a4,60(a2)
    163c:	0028f893          	andi	a7,a7,2
    1640:	02f84703          	lbu	a4,47(a6)
    1644:	00088663          	beqz	a7,1650 <game_export.constprop.0+0x19c>
    1648:	00071463          	bnez	a4,1650 <game_export.constprop.0+0x19c>
    164c:	31c0106f          	j	2968 <game_export.constprop.0+0x14b4>
    1650:	fff78793          	addi	a5,a5,-1
    1654:	0067d893          	srli	a7,a5,0x6
    1658:	fff68693          	addi	a3,a3,-1
    165c:	0066de13          	srli	t3,a3,0x6
    1660:	ffa88713          	addi	a4,a7,-6 # e0ffa <__freertos_irq_stack_top+0xc6c5a>
    1664:	03c70733          	mul	a4,a4,t3
    1668:	01062683          	lw	a3,16(a2)
    166c:	03862f83          	lw	t6,56(a2)
    1670:	02c62783          	lw	a5,44(a2)
    1674:	003f1813          	slli	a6,t5,0x3
    1678:	010686b3          	add	a3,a3,a6
    167c:	001f0f13          	addi	t5,t5,1
    1680:	fff00813          	li	a6,-1
    1684:	03e62823          	sw	t5,48(a2)
    1688:	02062a23          	sw	zero,52(a2)
    168c:	0106a023          	sw	a6,0(a3)
    1690:	41f787b3          	sub	a5,a5,t6
    1694:	00e7f463          	bgeu	a5,a4,169c <game_export.constprop.0+0x1e8>
    1698:	5600106f          	j	2bf8 <game_export.constprop.0+0x1744>
    169c:	00c62283          	lw	t0,12(a2)
    16a0:	02062383          	lw	t2,32(a2)
    16a4:	01089813          	slli	a6,a7,0x10
    16a8:	010e1793          	slli	a5,t3,0x10
    16ac:	01f70733          	add	a4,a4,t6
    16b0:	00786813          	ori	a6,a6,7
    16b4:	0017e793          	ori	a5,a5,1
    16b8:	02e62c23          	sw	a4,56(a2)
    16bc:	0106a023          	sw	a6,0(a3)
    16c0:	00f6a223          	sw	a5,4(a3)
    16c4:	00038f13          	mv	t5,t2
    16c8:	00100f93          	li	t6,1
    16cc:	01c28293          	addi	t0,t0,28
    16d0:	002f1793          	slli	a5,t5,0x2
    16d4:	00f287b3          	add	a5,t0,a5
    16d8:	00700693          	li	a3,7
    16dc:	0007a703          	lw	a4,0(a5)
    16e0:	00478793          	addi	a5,a5,4
    16e4:	00068813          	mv	a6,a3
    16e8:	00170713          	addi	a4,a4,1
    16ec:	fee7ae23          	sw	a4,-4(a5)
    16f0:	00168693          	addi	a3,a3,1
    16f4:	ff0894e3          	bne	a7,a6,16dc <game_export.constprop.0+0x228>
    16f8:	001f8793          	addi	a5,t6,1
    16fc:	007f0f33          	add	t5,t5,t2
    1700:	01fe1463          	bne	t3,t6,1708 <game_export.constprop.0+0x254>
    1704:	2840106f          	j	2988 <game_export.constprop.0+0x14d4>
    1708:	00078f93          	mv	t6,a5
    170c:	fc5ff06f          	j	16d0 <game_export.constprop.0+0x21c>
    1710:	00058713          	mv	a4,a1
    1714:	00100f93          	li	t6,1
    1718:	00000f13          	li	t5,0
    171c:	320e8663          	beqz	t4,1a48 <game_export.constprop.0+0x594>
    1720:	00017837          	lui	a6,0x17
    1724:	34c80813          	addi	a6,a6,844 # 1734c <game_runtime.c.2bdd49bd+0xd721>
    1728:	001e9e93          	slli	t4,t4,0x1
    172c:	000109b7          	lui	s3,0x10
    1730:	01d80fb3          	add	t6,a6,t4
    1734:	00100413          	li	s0,1
    1738:	3bf00913          	li	s2,959
    173c:	2cf00a13          	li	s4,719
    1740:	fff98993          	addi	s3,s3,-1 # ffff <game_runtime.c.2bdd49bd+0x63d4>
    1744:	00ff0ab7          	lui	s5,0xff0
    1748:	00085e83          	lhu	t4,0(a6)
    174c:	005e9e13          	slli	t3,t4,0x5
    1750:	01c307b3          	add	a5,t1,t3
    1754:	01a7c703          	lbu	a4,26(a5)
    1758:	00871463          	bne	a4,s0,1760 <game_export.constprop.0+0x2ac>
    175c:	0140106f          	j	2770 <game_export.constprop.0+0x12bc>
    1760:	01b7c683          	lbu	a3,27(a5)
    1764:	00268693          	addi	a3,a3,2
    1768:	00569293          	slli	t0,a3,0x5
    176c:	01c307b3          	add	a5,t1,t3
    1770:	0007a783          	lw	a5,0(a5)
    1774:	4087d713          	srai	a4,a5,0x8
    1778:	0007d863          	bgez	a5,1788 <game_export.constprop.0+0x2d4>
    177c:	fff7c713          	not	a4,a5
    1780:	00875713          	srli	a4,a4,0x8
    1784:	fff74713          	not	a4,a4
    1788:	005503b3          	add	t2,a0,t0
    178c:	0083d883          	lhu	a7,8(t2)
    1790:	01c307b3          	add	a5,t1,t3
    1794:	0047a783          	lw	a5,4(a5)
    1798:	0018d493          	srli	s1,a7,0x1
    179c:	40970733          	sub	a4,a4,s1
    17a0:	7c07c0e3          	bltz	a5,2760 <game_export.constprop.0+0x12ac>
    17a4:	4087d793          	srai	a5,a5,0x8
    17a8:	00e888b3          	add	a7,a7,a4
    17ac:	29105463          	blez	a7,1a34 <game_export.constprop.0+0x580>
    17b0:	00a3d383          	lhu	t2,10(t2)
    17b4:	0013d893          	srli	a7,t2,0x1
    17b8:	411788b3          	sub	a7,a5,a7
    17bc:	011383b3          	add	t2,t2,a7
    17c0:	26705a63          	blez	t2,1a34 <game_export.constprop.0+0x580>
    17c4:	26e94863          	blt	s2,a4,1a34 <game_export.constprop.0+0x580>
    17c8:	271a4663          	blt	s4,a7,1a34 <game_export.constprop.0+0x580>
    17cc:	01c30e33          	add	t3,t1,t3
    17d0:	010e2383          	lw	t2,16(t3)
    17d4:	00b39393          	slli	t2,t2,0xb
    17d8:	01d3e3b3          	or	t2,t2,t4
    17dc:	22060663          	beqz	a2,1a08 <game_export.constprop.0+0x554>
    17e0:	04062783          	lw	a5,64(a2)
    17e4:	22079263          	bnez	a5,1a08 <game_export.constprop.0+0x554>
    17e8:	03062b03          	lw	s6,48(a2)
    17ec:	02862783          	lw	a5,40(a2)
    17f0:	00fb6463          	bltu	s6,a5,17f8 <game_export.constprop.0+0x344>
    17f4:	3940106f          	j	2b88 <game_export.constprop.0+0x16d4>
    17f8:	000b0863          	beqz	s6,1808 <game_export.constprop.0+0x354>
    17fc:	03462783          	lw	a5,52(a2)
    1800:	00ff7463          	bgeu	t5,a5,1808 <game_export.constprop.0+0x354>
    1804:	3840106f          	j	2b88 <game_export.constprop.0+0x16d4>
    1808:	01462e03          	lw	t3,20(a2)
    180c:	00062783          	lw	a5,0(a2)
    1810:	01862d03          	lw	s10,24(a2)
    1814:	01c62c03          	lw	s8,28(a2)
    1818:	01c6e463          	bltu	a3,t3,1820 <game_export.constprop.0+0x36c>
    181c:	36c0106f          	j	2b88 <game_export.constprop.0+0x16d4>
    1820:	005787b3          	add	a5,a5,t0
    1824:	0087de03          	lhu	t3,8(a5)
    1828:	000e1463          	bnez	t3,1830 <game_export.constprop.0+0x37c>
    182c:	35c0106f          	j	2b88 <game_export.constprop.0+0x16d4>
    1830:	00a7d483          	lhu	s1,10(a5)
    1834:	00049463          	bnez	s1,183c <game_export.constprop.0+0x388>
    1838:	3500106f          	j	2b88 <game_export.constprop.0+0x16d4>
    183c:	00e7cc83          	lbu	s9,14(a5)
    1840:	00300e93          	li	t4,3
    1844:	019ef463          	bgeu	t4,s9,184c <game_export.constprop.0+0x398>
    1848:	3400106f          	j	2b88 <game_export.constprop.0+0x16d4>
    184c:	0007ae83          	lw	t4,0(a5)
    1850:	07fefe93          	andi	t4,t4,127
    1854:	000e8463          	beqz	t4,185c <game_export.constprop.0+0x3a8>
    1858:	3300106f          	j	2b88 <game_export.constprop.0+0x16d4>
    185c:	0047ae83          	lw	t4,4(a5)
    1860:	00fef293          	andi	t0,t4,15
    1864:	00028463          	beqz	t0,186c <game_export.constprop.0+0x3b8>
    1868:	3200106f          	j	2b88 <game_export.constprop.0+0x16d4>
    186c:	001e1293          	slli	t0,t3,0x1
    1870:	005ef463          	bgeu	t4,t0,1878 <game_export.constprop.0+0x3c4>
    1874:	3140106f          	j	2b88 <game_export.constprop.0+0x16d4>
    1878:	0147ae83          	lw	t4,20(a5)
    187c:	000e8463          	beqz	t4,1884 <game_export.constprop.0+0x3d0>
    1880:	3080106f          	j	2b88 <game_export.constprop.0+0x16d4>
    1884:	0187ae83          	lw	t4,24(a5)
    1888:	000e8463          	beqz	t4,1890 <game_export.constprop.0+0x3dc>
    188c:	2fc0106f          	j	2b88 <game_export.constprop.0+0x16d4>
    1890:	01c7ae83          	lw	t4,28(a5)
    1894:	000e8463          	beqz	t4,189c <game_export.constprop.0+0x3e8>
    1898:	2f00106f          	j	2b88 <game_export.constprop.0+0x16d4>
    189c:	01071293          	slli	t0,a4,0x10
    18a0:	4102d293          	srai	t0,t0,0x10
    18a4:	fff2ce93          	not	t4,t0
    18a8:	41fede93          	srai	t4,t4,0x1f
    18ac:	005e0e33          	add	t3,t3,t0
    18b0:	01d2f2b3          	and	t0,t0,t4
    18b4:	01cd5463          	bge	s10,t3,18bc <game_export.constprop.0+0x408>
    18b8:	000d0e13          	mv	t3,s10
    18bc:	13c2d663          	bge	t0,t3,19e8 <game_export.constprop.0+0x534>
    18c0:	01089e93          	slli	t4,a7,0x10
    18c4:	410ede93          	srai	t4,t4,0x10
    18c8:	fffecd13          	not	s10,t4
    18cc:	41fd5d13          	srai	s10,s10,0x1f
    18d0:	01d484b3          	add	s1,s1,t4
    18d4:	01aefeb3          	and	t4,t4,s10
    18d8:	009c5463          	bge	s8,s1,18e0 <game_export.constprop.0+0x42c>
    18dc:	1ec0106f          	j	2ac8 <game_export.constprop.0+0x1614>
    18e0:	109ed463          	bge	t4,s1,19e8 <game_export.constprop.0+0x534>
    18e4:	41d48d33          	sub	s10,s1,t4
    18e8:	405e0c33          	sub	s8,t3,t0
    18ec:	03ac0c33          	mul	s8,s8,s10
    18f0:	03c62d03          	lw	s10,60(a2)
    18f4:	018d0c33          	add	s8,s10,s8
    18f8:	01ac7463          	bgeu	s8,s10,1900 <game_export.constprop.0+0x44c>
    18fc:	fff00c13          	li	s8,-1
    1900:	03862e23          	sw	s8,60(a2)
    1904:	002cfc93          	andi	s9,s9,2
    1908:	00f7c783          	lbu	a5,15(a5)
    190c:	000c8463          	beqz	s9,1914 <game_export.constprop.0+0x460>
    1910:	0c078c63          	beqz	a5,19e8 <game_export.constprop.0+0x534>
    1914:	00100793          	li	a5,1
    1918:	0062d293          	srli	t0,t0,0x6
    191c:	006ede93          	srli	t4,t4,0x6
    1920:	fffe0e13          	addi	t3,t3,-1
    1924:	fff48493          	addi	s1,s1,-1
    1928:	40578cb3          	sub	s9,a5,t0
    192c:	41d78c33          	sub	s8,a5,t4
    1930:	006e5e13          	srli	t3,t3,0x6
    1934:	0064d493          	srli	s1,s1,0x6
    1938:	01cc87b3          	add	a5,s9,t3
    193c:	009c0c33          	add	s8,s8,s1
    1940:	038787b3          	mul	a5,a5,s8
    1944:	01062d83          	lw	s11,16(a2)
    1948:	03862c83          	lw	s9,56(a2)
    194c:	02c62d03          	lw	s10,44(a2)
    1950:	003b1c13          	slli	s8,s6,0x3
    1954:	001b0b13          	addi	s6,s6,1
    1958:	018d8c33          	add	s8,s11,s8
    195c:	03662823          	sw	s6,48(a2)
    1960:	fff00b13          	li	s6,-1
    1964:	03e62a23          	sw	t5,52(a2)
    1968:	016c2023          	sw	s6,0(s8)
    196c:	419d0d33          	sub	s10,s10,s9
    1970:	00fd7463          	bgeu	s10,a5,1978 <game_export.constprop.0+0x4c4>
    1974:	2600106f          	j	2bd4 <game_export.constprop.0+0x1720>
    1978:	010e1d13          	slli	s10,t3,0x10
    197c:	01049b13          	slli	s6,s1,0x10
    1980:	01978cb3          	add	s9,a5,s9
    1984:	005d6d33          	or	s10,s10,t0
    1988:	01db67b3          	or	a5,s6,t4
    198c:	03962c23          	sw	s9,56(a2)
    1990:	01ac2023          	sw	s10,0(s8)
    1994:	00fc2223          	sw	a5,4(s8)
    1998:	07d4e863          	bltu	s1,t4,1a08 <game_export.constprop.0+0x554>
    199c:	025e6e63          	bltu	t3,t0,19d8 <game_export.constprop.0+0x524>
    19a0:	02062b03          	lw	s6,32(a2)
    19a4:	00c62783          	lw	a5,12(a2)
    19a8:	00028c13          	mv	s8,t0
    19ac:	036e8b33          	mul	s6,t4,s6
    19b0:	005b0b33          	add	s6,s6,t0
    19b4:	002b1b13          	slli	s6,s6,0x2
    19b8:	016787b3          	add	a5,a5,s6
    19bc:	0007ab03          	lw	s6,0(a5)
    19c0:	00478793          	addi	a5,a5,4
    19c4:	000c0c93          	mv	s9,s8
    19c8:	001b0b13          	addi	s6,s6,1
    19cc:	ff67ae23          	sw	s6,-4(a5)
    19d0:	001c0c13          	addi	s8,s8,1
    19d4:	ff9e14e3          	bne	t3,s9,19bc <game_export.constprop.0+0x508>
    19d8:	001e8793          	addi	a5,t4,1
    19dc:	03d48663          	beq	s1,t4,1a08 <game_export.constprop.0+0x554>
    19e0:	00078e93          	mv	t4,a5
    19e4:	fb9ff06f          	j	199c <game_export.constprop.0+0x4e8>
    19e8:	01062783          	lw	a5,16(a2)
    19ec:	003b1e13          	slli	t3,s6,0x3
    19f0:	001b0b13          	addi	s6,s6,1
    19f4:	01c787b3          	add	a5,a5,t3
    19f8:	fff00e13          	li	t3,-1
    19fc:	03662823          	sw	s6,48(a2)
    1a00:	03e62a23          	sw	t5,52(a2)
    1a04:	01c7a023          	sw	t3,0(a5)
    1a08:	004f1793          	slli	a5,t5,0x4
    1a0c:	01377733          	and	a4,a4,s3
    1a10:	01089893          	slli	a7,a7,0x10
    1a14:	00f587b3          	add	a5,a1,a5
    1a18:	01176733          	or	a4,a4,a7
    1a1c:	0156e6b3          	or	a3,a3,s5
    1a20:	01e7a423          	sw	t5,8(a5)
    1a24:	00e7a023          	sw	a4,0(a5)
    1a28:	00d7a223          	sw	a3,4(a5)
    1a2c:	0077a623          	sw	t2,12(a5)
    1a30:	001f0f13          	addi	t5,t5,1
    1a34:	00280813          	addi	a6,a6,2
    1a38:	d10f98e3          	bne	t6,a6,1748 <game_export.constprop.0+0x294>
    1a3c:	004f1713          	slli	a4,t5,0x4
    1a40:	00e58733          	add	a4,a1,a4
    1a44:	001f0f93          	addi	t6,t5,1
    1a48:	01012683          	lw	a3,16(sp)
    1a4c:	0436c503          	lbu	a0,67(a3)
    1a50:	2a051663          	bnez	a0,1cfc <game_export.constprop.0+0x848>
    1a54:	0466c783          	lbu	a5,70(a3)
    1a58:	00079863          	bnez	a5,1a68 <game_export.constprop.0+0x5b4>
    1a5c:	0386d783          	lhu	a5,56(a3)
    1a60:	00078463          	beqz	a5,1a68 <game_export.constprop.0+0x5b4>
    1a64:	0980106f          	j	2afc <game_export.constprop.0+0x1648>
    1a68:	01012783          	lw	a5,16(sp)
    1a6c:	02c7a783          	lw	a5,44(a5)
    1a70:	4087d813          	srai	a6,a5,0x8
    1a74:	0007d863          	bgez	a5,1a84 <game_export.constprop.0+0x5d0>
    1a78:	fff7c813          	not	a6,a5
    1a7c:	00885813          	srli	a6,a6,0x8
    1a80:	fff84813          	not	a6,a6
    1a84:	01012783          	lw	a5,16(sp)
    1a88:	ff080813          	addi	a6,a6,-16
    1a8c:	0307a783          	lw	a5,48(a5)
    1a90:	0007d463          	bgez	a5,1a98 <game_export.constprop.0+0x5e4>
    1a94:	09c0106f          	j	2b30 <game_export.constprop.0+0x167c>
    1a98:	4087d793          	srai	a5,a5,0x8
    1a9c:	ff078313          	addi	t1,a5,-16
    1aa0:	22060063          	beqz	a2,1cc0 <game_export.constprop.0+0x80c>
    1aa4:	04062783          	lw	a5,64(a2)
    1aa8:	20079c63          	bnez	a5,1cc0 <game_export.constprop.0+0x80c>
    1aac:	03062283          	lw	t0,48(a2)
    1ab0:	02862783          	lw	a5,40(a2)
    1ab4:	00f2e463          	bltu	t0,a5,1abc <game_export.constprop.0+0x608>
    1ab8:	1280106f          	j	2be0 <game_export.constprop.0+0x172c>
    1abc:	00028863          	beqz	t0,1acc <game_export.constprop.0+0x618>
    1ac0:	03462783          	lw	a5,52(a2)
    1ac4:	00ff7463          	bgeu	t5,a5,1acc <game_export.constprop.0+0x618>
    1ac8:	1180106f          	j	2be0 <game_export.constprop.0+0x172c>
    1acc:	01462783          	lw	a5,20(a2)
    1ad0:	00062883          	lw	a7,0(a2)
    1ad4:	01862e03          	lw	t3,24(a2)
    1ad8:	01c62903          	lw	s2,28(a2)
    1adc:	00079463          	bnez	a5,1ae4 <game_export.constprop.0+0x630>
    1ae0:	1000106f          	j	2be0 <game_export.constprop.0+0x172c>
    1ae4:	0088d783          	lhu	a5,8(a7)
    1ae8:	00079463          	bnez	a5,1af0 <game_export.constprop.0+0x63c>
    1aec:	0f40106f          	j	2be0 <game_export.constprop.0+0x172c>
    1af0:	00a8de83          	lhu	t4,10(a7)
    1af4:	000e9463          	bnez	t4,1afc <game_export.constprop.0+0x648>
    1af8:	0e80106f          	j	2be0 <game_export.constprop.0+0x172c>
    1afc:	00e8c483          	lbu	s1,14(a7)
    1b00:	00300693          	li	a3,3
    1b04:	0096f463          	bgeu	a3,s1,1b0c <game_export.constprop.0+0x658>
    1b08:	0d80106f          	j	2be0 <game_export.constprop.0+0x172c>
    1b0c:	0008a683          	lw	a3,0(a7)
    1b10:	07f6f693          	andi	a3,a3,127
    1b14:	00068463          	beqz	a3,1b1c <game_export.constprop.0+0x668>
    1b18:	0c80106f          	j	2be0 <game_export.constprop.0+0x172c>
    1b1c:	0048a683          	lw	a3,4(a7)
    1b20:	00f6f393          	andi	t2,a3,15
    1b24:	00038463          	beqz	t2,1b2c <game_export.constprop.0+0x678>
    1b28:	0b80106f          	j	2be0 <game_export.constprop.0+0x172c>
    1b2c:	00179393          	slli	t2,a5,0x1
    1b30:	0076f463          	bgeu	a3,t2,1b38 <game_export.constprop.0+0x684>
    1b34:	0ac0106f          	j	2be0 <game_export.constprop.0+0x172c>
    1b38:	0148a683          	lw	a3,20(a7)
    1b3c:	00068463          	beqz	a3,1b44 <game_export.constprop.0+0x690>
    1b40:	0a00106f          	j	2be0 <game_export.constprop.0+0x172c>
    1b44:	0188a683          	lw	a3,24(a7)
    1b48:	00068463          	beqz	a3,1b50 <game_export.constprop.0+0x69c>
    1b4c:	0940106f          	j	2be0 <game_export.constprop.0+0x172c>
    1b50:	01c8a683          	lw	a3,28(a7)
    1b54:	00068463          	beqz	a3,1b5c <game_export.constprop.0+0x6a8>
    1b58:	0880106f          	j	2be0 <game_export.constprop.0+0x172c>
    1b5c:	01081393          	slli	t2,a6,0x10
    1b60:	4103d393          	srai	t2,t2,0x10
    1b64:	fff3c693          	not	a3,t2
    1b68:	41f6d693          	srai	a3,a3,0x1f
    1b6c:	007787b3          	add	a5,a5,t2
    1b70:	00d3f3b3          	and	t2,t2,a3
    1b74:	00fe5463          	bge	t3,a5,1b7c <game_export.constprop.0+0x6c8>
    1b78:	000e0793          	mv	a5,t3
    1b7c:	12f3d263          	bge	t2,a5,1ca0 <game_export.constprop.0+0x7ec>
    1b80:	01031e13          	slli	t3,t1,0x10
    1b84:	410e5e13          	srai	t3,t3,0x10
    1b88:	fffe4413          	not	s0,t3
    1b8c:	41f45413          	srai	s0,s0,0x1f
    1b90:	01ce8eb3          	add	t4,t4,t3
    1b94:	008e7e33          	and	t3,t3,s0
    1b98:	7dd94ee3          	blt	s2,t4,2b74 <game_export.constprop.0+0x16c0>
    1b9c:	11de5263          	bge	t3,t4,1ca0 <game_export.constprop.0+0x7ec>
    1ba0:	41ce8433          	sub	s0,t4,t3
    1ba4:	407786b3          	sub	a3,a5,t2
    1ba8:	028686b3          	mul	a3,a3,s0
    1bac:	03c62403          	lw	s0,60(a2)
    1bb0:	00d406b3          	add	a3,s0,a3
    1bb4:	0086f463          	bgeu	a3,s0,1bbc <game_export.constprop.0+0x708>
    1bb8:	fff00693          	li	a3,-1
    1bbc:	02d62e23          	sw	a3,60(a2)
    1bc0:	0024f693          	andi	a3,s1,2
    1bc4:	00f8c883          	lbu	a7,15(a7)
    1bc8:	00068463          	beqz	a3,1bd0 <game_export.constprop.0+0x71c>
    1bcc:	0c088a63          	beqz	a7,1ca0 <game_export.constprop.0+0x7ec>
    1bd0:	00100693          	li	a3,1
    1bd4:	fff78793          	addi	a5,a5,-1
    1bd8:	0063d393          	srli	t2,t2,0x6
    1bdc:	006e5e13          	srli	t3,t3,0x6
    1be0:	fffe8e93          	addi	t4,t4,-1
    1be4:	0067d893          	srli	a7,a5,0x6
    1be8:	006ede93          	srli	t4,t4,0x6
    1bec:	407687b3          	sub	a5,a3,t2
    1bf0:	41c686b3          	sub	a3,a3,t3
    1bf4:	01d686b3          	add	a3,a3,t4
    1bf8:	011787b3          	add	a5,a5,a7
    1bfc:	02d787b3          	mul	a5,a5,a3
    1c00:	01062403          	lw	s0,16(a2)
    1c04:	03862483          	lw	s1,56(a2)
    1c08:	02c62683          	lw	a3,44(a2)
    1c0c:	00329913          	slli	s2,t0,0x3
    1c10:	00128293          	addi	t0,t0,1
    1c14:	01240433          	add	s0,s0,s2
    1c18:	02562823          	sw	t0,48(a2)
    1c1c:	fff00293          	li	t0,-1
    1c20:	03e62a23          	sw	t5,52(a2)
    1c24:	00542023          	sw	t0,0(s0)
    1c28:	409686b3          	sub	a3,a3,s1
    1c2c:	7ef6e2e3          	bltu	a3,a5,2c10 <game_export.constprop.0+0x175c>
    1c30:	01089293          	slli	t0,a7,0x10
    1c34:	010e9693          	slli	a3,t4,0x10
    1c38:	009787b3          	add	a5,a5,s1
    1c3c:	0072e2b3          	or	t0,t0,t2
    1c40:	01c6e6b3          	or	a3,a3,t3
    1c44:	02f62c23          	sw	a5,56(a2)
    1c48:	00542023          	sw	t0,0(s0)
    1c4c:	00d42223          	sw	a3,4(s0)
    1c50:	07cee863          	bltu	t4,t3,1cc0 <game_export.constprop.0+0x80c>
    1c54:	0278ee63          	bltu	a7,t2,1c90 <game_export.constprop.0+0x7dc>
    1c58:	02062683          	lw	a3,32(a2)
    1c5c:	00c62783          	lw	a5,12(a2)
    1c60:	00038293          	mv	t0,t2
    1c64:	02de06b3          	mul	a3,t3,a3
    1c68:	007686b3          	add	a3,a3,t2
    1c6c:	00269693          	slli	a3,a3,0x2
    1c70:	00d787b3          	add	a5,a5,a3
    1c74:	0007a683          	lw	a3,0(a5)
    1c78:	00478793          	addi	a5,a5,4
    1c7c:	00028413          	mv	s0,t0
    1c80:	00168693          	addi	a3,a3,1
    1c84:	fed7ae23          	sw	a3,-4(a5)
    1c88:	00128293          	addi	t0,t0,1
    1c8c:	fe8894e3          	bne	a7,s0,1c74 <game_export.constprop.0+0x7c0>
    1c90:	001e0793          	addi	a5,t3,1
    1c94:	03ce8663          	beq	t4,t3,1cc0 <game_export.constprop.0+0x80c>
    1c98:	00078e13          	mv	t3,a5
    1c9c:	fb9ff06f          	j	1c54 <game_export.constprop.0+0x7a0>
    1ca0:	01062783          	lw	a5,16(a2)
    1ca4:	00329693          	slli	a3,t0,0x3
    1ca8:	00128293          	addi	t0,t0,1
    1cac:	00d787b3          	add	a5,a5,a3
    1cb0:	fff00693          	li	a3,-1
    1cb4:	02562823          	sw	t0,48(a2)
    1cb8:	03e62a23          	sw	t5,52(a2)
    1cbc:	00d7a023          	sw	a3,0(a5)
    1cc0:	01081793          	slli	a5,a6,0x10
    1cc4:	0107d793          	srli	a5,a5,0x10
    1cc8:	01031313          	slli	t1,t1,0x10
    1ccc:	0067e7b3          	or	a5,a5,t1
    1cd0:	00f72023          	sw	a5,0(a4)
    1cd4:	00ff07b7          	lui	a5,0xff0
    1cd8:	00f72223          	sw	a5,4(a4)
    1cdc:	ff0007b7          	lui	a5,0xff000
    1ce0:	004f9693          	slli	a3,t6,0x4
    1ce4:	00278793          	addi	a5,a5,2 # ff000002 <__freertos_irq_stack_top+0xfefe5c62>
    1ce8:	01e72423          	sw	t5,8(a4)
    1cec:	00f72623          	sw	a5,12(a4)
    1cf0:	000f8f13          	mv	t5,t6
    1cf4:	00d58733          	add	a4,a1,a3
    1cf8:	001f8f93          	addi	t6,t6,1
    1cfc:	0c060063          	beqz	a2,1dbc <game_export.constprop.0+0x908>
    1d00:	04062783          	lw	a5,64(a2)
    1d04:	0a079c63          	bnez	a5,1dbc <game_export.constprop.0+0x908>
    1d08:	03062303          	lw	t1,48(a2)
    1d0c:	02862783          	lw	a5,40(a2)
    1d10:	6af372e3          	bgeu	t1,a5,2bb4 <game_export.constprop.0+0x1700>
    1d14:	00030663          	beqz	t1,1d20 <game_export.constprop.0+0x86c>
    1d18:	03462783          	lw	a5,52(a2)
    1d1c:	68ff6ce3          	bltu	t5,a5,2bb4 <game_export.constprop.0+0x1700>
    1d20:	01462683          	lw	a3,20(a2)
    1d24:	01500793          	li	a5,21
    1d28:	00062803          	lw	a6,0(a2)
    1d2c:	01862383          	lw	t2,24(a2)
    1d30:	01c62883          	lw	a7,28(a2)
    1d34:	68d7f0e3          	bgeu	a5,a3,2bb4 <game_export.constprop.0+0x1700>
    1d38:	2a885783          	lhu	a5,680(a6)
    1d3c:	66078ce3          	beqz	a5,2bb4 <game_export.constprop.0+0x1700>
    1d40:	2aa85683          	lhu	a3,682(a6)
    1d44:	660688e3          	beqz	a3,2bb4 <game_export.constprop.0+0x1700>
    1d48:	2ae84283          	lbu	t0,686(a6)
    1d4c:	00300e13          	li	t3,3
    1d50:	665e62e3          	bltu	t3,t0,2bb4 <game_export.constprop.0+0x1700>
    1d54:	2a082e03          	lw	t3,672(a6)
    1d58:	07fe7e13          	andi	t3,t3,127
    1d5c:	640e1ce3          	bnez	t3,2bb4 <game_export.constprop.0+0x1700>
    1d60:	2a482e03          	lw	t3,676(a6)
    1d64:	00fe7e93          	andi	t4,t3,15
    1d68:	640e96e3          	bnez	t4,2bb4 <game_export.constprop.0+0x1700>
    1d6c:	00179e93          	slli	t4,a5,0x1
    1d70:	65de62e3          	bltu	t3,t4,2bb4 <game_export.constprop.0+0x1700>
    1d74:	2b482e03          	lw	t3,692(a6)
    1d78:	620e1ee3          	bnez	t3,2bb4 <game_export.constprop.0+0x1700>
    1d7c:	2b882e03          	lw	t3,696(a6)
    1d80:	620e1ae3          	bnez	t3,2bb4 <game_export.constprop.0+0x1700>
    1d84:	2bc82e83          	lw	t4,700(a6)
    1d88:	620e96e3          	bnez	t4,2bb4 <game_export.constprop.0+0x1700>
    1d8c:	3c078793          	addi	a5,a5,960
    1d90:	52f3c4e3          	blt	t2,a5,2ab8 <game_export.constprop.0+0x1604>
    1d94:	3c000e13          	li	t3,960
    1d98:	42fe4ce3          	blt	t3,a5,29d0 <game_export.constprop.0+0x151c>
    1d9c:	01062683          	lw	a3,16(a2)
    1da0:	00130793          	addi	a5,t1,1
    1da4:	00331813          	slli	a6,t1,0x3
    1da8:	010686b3          	add	a3,a3,a6
    1dac:	02f62823          	sw	a5,48(a2)
    1db0:	fff00793          	li	a5,-1
    1db4:	03e62a23          	sw	t5,52(a2)
    1db8:	00f6a023          	sw	a5,0(a3)
    1dbc:	01012683          	lw	a3,16(sp)
    1dc0:	00ff0937          	lui	s2,0xff0
    1dc4:	ff0007b7          	lui	a5,0xff000
    1dc8:	0406c683          	lbu	a3,64(a3)
    1dcc:	01590893          	addi	a7,s2,21 # ff0015 <__freertos_irq_stack_top+0xfd5c75>
    1dd0:	00378813          	addi	a6,a5,3 # ff000003 <__freertos_irq_stack_top+0xfefe5c63>
    1dd4:	3c000313          	li	t1,960
    1dd8:	00672023          	sw	t1,0(a4)
    1ddc:	01172223          	sw	a7,4(a4)
    1de0:	01e72423          	sw	t5,8(a4)
    1de4:	01072623          	sw	a6,12(a4)
    1de8:	20068863          	beqz	a3,1ff8 <game_export.constprop.0+0xb44>
    1dec:	004f9813          	slli	a6,t6,0x4
    1df0:	000f8313          	mv	t1,t6
    1df4:	01078793          	addi	a5,a5,16
    1df8:	01058833          	add	a6,a1,a6
    1dfc:	01f68fb3          	add	t6,a3,t6
    1e00:	3e800e13          	li	t3,1000
    1e04:	40678433          	sub	s0,a5,t1
    1e08:	00700c13          	li	s8,7
    1e0c:	00300b13          	li	s6,3
    1e10:	fff00a13          	li	s4,-1
    1e14:	02800d13          	li	s10,40
    1e18:	00100c93          	li	s9,1
    1e1c:	002809b7          	lui	s3,0x280
    1e20:	00790913          	addi	s2,s2,7
    1e24:	00640733          	add	a4,s0,t1
    1e28:	1a060663          	beqz	a2,1fd4 <game_export.constprop.0+0xb20>
    1e2c:	04062783          	lw	a5,64(a2)
    1e30:	1a079263          	bnez	a5,1fd4 <game_export.constprop.0+0xb20>
    1e34:	03062883          	lw	a7,48(a2)
    1e38:	02862783          	lw	a5,40(a2)
    1e3c:	52f8f0e3          	bgeu	a7,a5,2b5c <game_export.constprop.0+0x16a8>
    1e40:	00088663          	beqz	a7,1e4c <game_export.constprop.0+0x998>
    1e44:	03462783          	lw	a5,52(a2)
    1e48:	50f36ae3          	bltu	t1,a5,2b5c <game_export.constprop.0+0x16a8>
    1e4c:	01462783          	lw	a5,20(a2)
    1e50:	00062683          	lw	a3,0(a2)
    1e54:	01862a83          	lw	s5,24(a2)
    1e58:	01c62483          	lw	s1,28(a2)
    1e5c:	50fc70e3          	bgeu	s8,a5,2b5c <game_export.constprop.0+0x16a8>
    1e60:	0e86d783          	lhu	a5,232(a3)
    1e64:	4e078ce3          	beqz	a5,2b5c <game_export.constprop.0+0x16a8>
    1e68:	0ea6d383          	lhu	t2,234(a3)
    1e6c:	4e0388e3          	beqz	t2,2b5c <game_export.constprop.0+0x16a8>
    1e70:	0ee6c283          	lbu	t0,238(a3)
    1e74:	4e5b64e3          	bltu	s6,t0,2b5c <game_export.constprop.0+0x16a8>
    1e78:	0e06ae83          	lw	t4,224(a3)
    1e7c:	07fefe93          	andi	t4,t4,127
    1e80:	4c0e9ee3          	bnez	t4,2b5c <game_export.constprop.0+0x16a8>
    1e84:	0e46ae83          	lw	t4,228(a3)
    1e88:	00feff13          	andi	t5,t4,15
    1e8c:	4c0f18e3          	bnez	t5,2b5c <game_export.constprop.0+0x16a8>
    1e90:	00179f13          	slli	t5,a5,0x1
    1e94:	4deee4e3          	bltu	t4,t5,2b5c <game_export.constprop.0+0x16a8>
    1e98:	0f46ae83          	lw	t4,244(a3)
    1e9c:	4c0e90e3          	bnez	t4,2b5c <game_export.constprop.0+0x16a8>
    1ea0:	0f86ae83          	lw	t4,248(a3)
    1ea4:	4a0e9ce3          	bnez	t4,2b5c <game_export.constprop.0+0x16a8>
    1ea8:	0fc6af03          	lw	t5,252(a3)
    1eac:	4a0f18e3          	bnez	t5,2b5c <game_export.constprop.0+0x16a8>
    1eb0:	01c787b3          	add	a5,a5,t3
    1eb4:	00fad463          	bge	s5,a5,1ebc <game_export.constprop.0+0xa08>
    1eb8:	000a8793          	mv	a5,s5
    1ebc:	0efe5e63          	bge	t3,a5,1fb8 <game_export.constprop.0+0xb04>
    1ec0:	02838393          	addi	t2,t2,40
    1ec4:	0074d463          	bge	s1,t2,1ecc <game_export.constprop.0+0xa18>
    1ec8:	00048393          	mv	t2,s1
    1ecc:	0e7d5663          	bge	s10,t2,1fb8 <game_export.constprop.0+0xb04>
    1ed0:	fd838493          	addi	s1,t2,-40
    1ed4:	41c78eb3          	sub	t4,a5,t3
    1ed8:	029e8eb3          	mul	t4,t4,s1
    1edc:	03c62483          	lw	s1,60(a2)
    1ee0:	01d48eb3          	add	t4,s1,t4
    1ee4:	009ef463          	bgeu	t4,s1,1eec <game_export.constprop.0+0xa38>
    1ee8:	fff00e93          	li	t4,-1
    1eec:	03d62e23          	sw	t4,60(a2)
    1ef0:	0022f293          	andi	t0,t0,2
    1ef4:	0ef6c683          	lbu	a3,239(a3)
    1ef8:	00028463          	beqz	t0,1f00 <game_export.constprop.0+0xa4c>
    1efc:	0a068e63          	beqz	a3,1fb8 <game_export.constprop.0+0xb04>
    1f00:	fff78e93          	addi	t4,a5,-1
    1f04:	006e5293          	srli	t0,t3,0x6
    1f08:	fff38393          	addi	t2,t2,-1
    1f0c:	006ede93          	srli	t4,t4,0x6
    1f10:	0063d393          	srli	t2,t2,0x6
    1f14:	405c86b3          	sub	a3,s9,t0
    1f18:	00138793          	addi	a5,t2,1
    1f1c:	01d686b3          	add	a3,a3,t4
    1f20:	02f686b3          	mul	a3,a3,a5
    1f24:	00389493          	slli	s1,a7,0x3
    1f28:	00188793          	addi	a5,a7,1
    1f2c:	01062883          	lw	a7,16(a2)
    1f30:	03862d83          	lw	s11,56(a2)
    1f34:	02c62a83          	lw	s5,44(a2)
    1f38:	009884b3          	add	s1,a7,s1
    1f3c:	02f62823          	sw	a5,48(a2)
    1f40:	02662a23          	sw	t1,52(a2)
    1f44:	0144a023          	sw	s4,0(s1)
    1f48:	41ba8ab3          	sub	s5,s5,s11
    1f4c:	44dae4e3          	bltu	s5,a3,2b94 <game_export.constprop.0+0x16e0>
    1f50:	010e9793          	slli	a5,t4,0x10
    1f54:	01b686b3          	add	a3,a3,s11
    1f58:	0057e7b3          	or	a5,a5,t0
    1f5c:	01039893          	slli	a7,t2,0x10
    1f60:	02d62c23          	sw	a3,56(a2)
    1f64:	00f4a023          	sw	a5,0(s1)
    1f68:	0114a223          	sw	a7,4(s1)
    1f6c:	025eee63          	bltu	t4,t0,1fa8 <game_export.constprop.0+0xaf4>
    1f70:	02062683          	lw	a3,32(a2)
    1f74:	00c62783          	lw	a5,12(a2)
    1f78:	00028893          	mv	a7,t0
    1f7c:	02df06b3          	mul	a3,t5,a3
    1f80:	005686b3          	add	a3,a3,t0
    1f84:	00269693          	slli	a3,a3,0x2
    1f88:	00d787b3          	add	a5,a5,a3
    1f8c:	0007a683          	lw	a3,0(a5)
    1f90:	00478793          	addi	a5,a5,4
    1f94:	00088493          	mv	s1,a7
    1f98:	00168693          	addi	a3,a3,1
    1f9c:	fed7ae23          	sw	a3,-4(a5)
    1fa0:	00188893          	addi	a7,a7,1
    1fa4:	fe9e94e3          	bne	t4,s1,1f8c <game_export.constprop.0+0xad8>
    1fa8:	001f0793          	addi	a5,t5,1
    1fac:	03e38463          	beq	t2,t5,1fd4 <game_export.constprop.0+0xb20>
    1fb0:	00078f13          	mv	t5,a5
    1fb4:	fb9ff06f          	j	1f6c <game_export.constprop.0+0xab8>
    1fb8:	01062683          	lw	a3,16(a2)
    1fbc:	00389e93          	slli	t4,a7,0x3
    1fc0:	00188793          	addi	a5,a7,1
    1fc4:	01d686b3          	add	a3,a3,t4
    1fc8:	02f62823          	sw	a5,48(a2)
    1fcc:	02662a23          	sw	t1,52(a2)
    1fd0:	0146a023          	sw	s4,0(a3)
    1fd4:	013e67b3          	or	a5,t3,s3
    1fd8:	00682423          	sw	t1,8(a6)
    1fdc:	00f82023          	sw	a5,0(a6)
    1fe0:	01282223          	sw	s2,4(a6)
    1fe4:	00e82623          	sw	a4,12(a6)
    1fe8:	00130313          	addi	t1,t1,1
    1fec:	018e0e13          	addi	t3,t3,24
    1ff0:	01080813          	addi	a6,a6,16
    1ff4:	e3f318e3          	bne	t1,t6,1e24 <game_export.constprop.0+0x970>
    1ff8:	01012783          	lw	a5,16(sp)
    1ffc:	0417c783          	lbu	a5,65(a5)
    2000:	20078e63          	beqz	a5,221c <game_export.constprop.0+0xd68>
    2004:	ff000437          	lui	s0,0xff000
    2008:	004f9e13          	slli	t3,t6,0x4
    200c:	000f8f13          	mv	t5,t6
    2010:	02040413          	addi	s0,s0,32 # ff000020 <__freertos_irq_stack_top+0xfefe5c80>
    2014:	00ff04b7          	lui	s1,0xff0
    2018:	01c58e33          	add	t3,a1,t3
    201c:	01f78fb3          	add	t6,a5,t6
    2020:	3e800293          	li	t0,1000
    2024:	41e40433          	sub	s0,s0,t5
    2028:	00800a93          	li	s5,8
    202c:	00300a13          	li	s4,3
    2030:	fff00993          	li	s3,-1
    2034:	05000c13          	li	s8,80
    2038:	00100b13          	li	s6,1
    203c:	00500937          	lui	s2,0x500
    2040:	00848493          	addi	s1,s1,8 # ff0008 <__freertos_irq_stack_top+0xfd5c68>
    2044:	01e40cb3          	add	s9,s0,t5
    2048:	1a060863          	beqz	a2,21f8 <game_export.constprop.0+0xd44>
    204c:	04062783          	lw	a5,64(a2)
    2050:	1a079463          	bnez	a5,21f8 <game_export.constprop.0+0xd44>
    2054:	03062703          	lw	a4,48(a2)
    2058:	02862783          	lw	a5,40(a2)
    205c:	2ef77ae3          	bgeu	a4,a5,2b50 <game_export.constprop.0+0x169c>
    2060:	00070663          	beqz	a4,206c <game_export.constprop.0+0xbb8>
    2064:	03462783          	lw	a5,52(a2)
    2068:	2eff64e3          	bltu	t5,a5,2b50 <game_export.constprop.0+0x169c>
    206c:	01462783          	lw	a5,20(a2)
    2070:	00062803          	lw	a6,0(a2)
    2074:	01862383          	lw	t2,24(a2)
    2078:	01c62e83          	lw	t4,28(a2)
    207c:	2cfafae3          	bgeu	s5,a5,2b50 <game_export.constprop.0+0x169c>
    2080:	10885783          	lhu	a5,264(a6)
    2084:	2c0786e3          	beqz	a5,2b50 <game_export.constprop.0+0x169c>
    2088:	10a85883          	lhu	a7,266(a6)
    208c:	2c0882e3          	beqz	a7,2b50 <game_export.constprop.0+0x169c>
    2090:	10e84303          	lbu	t1,270(a6)
    2094:	2a6a6ee3          	bltu	s4,t1,2b50 <game_export.constprop.0+0x169c>
    2098:	10082683          	lw	a3,256(a6)
    209c:	07f6f693          	andi	a3,a3,127
    20a0:	2a0698e3          	bnez	a3,2b50 <game_export.constprop.0+0x169c>
    20a4:	10482683          	lw	a3,260(a6)
    20a8:	00f6fd13          	andi	s10,a3,15
    20ac:	2a0d12e3          	bnez	s10,2b50 <game_export.constprop.0+0x169c>
    20b0:	00179d13          	slli	s10,a5,0x1
    20b4:	29a6eee3          	bltu	a3,s10,2b50 <game_export.constprop.0+0x169c>
    20b8:	11482683          	lw	a3,276(a6)
    20bc:	28069ae3          	bnez	a3,2b50 <game_export.constprop.0+0x169c>
    20c0:	11882683          	lw	a3,280(a6)
    20c4:	280696e3          	bnez	a3,2b50 <game_export.constprop.0+0x169c>
    20c8:	11c82683          	lw	a3,284(a6)
    20cc:	280692e3          	bnez	a3,2b50 <game_export.constprop.0+0x169c>
    20d0:	005787b3          	add	a5,a5,t0
    20d4:	00f3d463          	bge	t2,a5,20dc <game_export.constprop.0+0xc28>
    20d8:	00038793          	mv	a5,t2
    20dc:	10f2d063          	bge	t0,a5,21dc <game_export.constprop.0+0xd28>
    20e0:	05088693          	addi	a3,a7,80
    20e4:	00ded463          	bge	t4,a3,20ec <game_export.constprop.0+0xc38>
    20e8:	000e8693          	mv	a3,t4
    20ec:	0edc5863          	bge	s8,a3,21dc <game_export.constprop.0+0xd28>
    20f0:	fb068e93          	addi	t4,a3,-80
    20f4:	405788b3          	sub	a7,a5,t0
    20f8:	03d888b3          	mul	a7,a7,t4
    20fc:	03c62e83          	lw	t4,60(a2)
    2100:	011e88b3          	add	a7,t4,a7
    2104:	01d8f463          	bgeu	a7,t4,210c <game_export.constprop.0+0xc58>
    2108:	fff00893          	li	a7,-1
    210c:	03162e23          	sw	a7,60(a2)
    2110:	00237313          	andi	t1,t1,2
    2114:	10f84803          	lbu	a6,271(a6)
    2118:	00030463          	beqz	t1,2120 <game_export.constprop.0+0xc6c>
    211c:	0c080063          	beqz	a6,21dc <game_export.constprop.0+0xd28>
    2120:	fff78893          	addi	a7,a5,-1
    2124:	0062de93          	srli	t4,t0,0x6
    2128:	fff68693          	addi	a3,a3,-1
    212c:	41db07b3          	sub	a5,s6,t4
    2130:	0068d893          	srli	a7,a7,0x6
    2134:	0066d393          	srli	t2,a3,0x6
    2138:	011786b3          	add	a3,a5,a7
    213c:	027686b3          	mul	a3,a3,t2
    2140:	01062803          	lw	a6,16(a2)
    2144:	03862303          	lw	t1,56(a2)
    2148:	02c62783          	lw	a5,44(a2)
    214c:	00371d13          	slli	s10,a4,0x3
    2150:	01a80833          	add	a6,a6,s10
    2154:	00170713          	addi	a4,a4,1
    2158:	02e62823          	sw	a4,48(a2)
    215c:	03e62a23          	sw	t5,52(a2)
    2160:	01382023          	sw	s3,0(a6)
    2164:	406787b3          	sub	a5,a5,t1
    2168:	22d7ece3          	bltu	a5,a3,2ba0 <game_export.constprop.0+0x16ec>
    216c:	01089713          	slli	a4,a7,0x10
    2170:	01039793          	slli	a5,t2,0x10
    2174:	006686b3          	add	a3,a3,t1
    2178:	01d76733          	or	a4,a4,t4
    217c:	0017e793          	ori	a5,a5,1
    2180:	02d62c23          	sw	a3,56(a2)
    2184:	00e82023          	sw	a4,0(a6)
    2188:	00f82223          	sw	a5,4(a6)
    218c:	00100313          	li	t1,1
    2190:	03d8ee63          	bltu	a7,t4,21cc <game_export.constprop.0+0xd18>
    2194:	02062703          	lw	a4,32(a2)
    2198:	00c62783          	lw	a5,12(a2)
    219c:	000e8693          	mv	a3,t4
    21a0:	02e30733          	mul	a4,t1,a4
    21a4:	01d70733          	add	a4,a4,t4
    21a8:	00271713          	slli	a4,a4,0x2
    21ac:	00e787b3          	add	a5,a5,a4
    21b0:	0007a703          	lw	a4,0(a5)
    21b4:	00478793          	addi	a5,a5,4
    21b8:	00068813          	mv	a6,a3
    21bc:	00170713          	addi	a4,a4,1
    21c0:	fee7ae23          	sw	a4,-4(a5)
    21c4:	00168693          	addi	a3,a3,1
    21c8:	ff0894e3          	bne	a7,a6,21b0 <game_export.constprop.0+0xcfc>
    21cc:	00130793          	addi	a5,t1,1
    21d0:	02638463          	beq	t2,t1,21f8 <game_export.constprop.0+0xd44>
    21d4:	00078313          	mv	t1,a5
    21d8:	fb9ff06f          	j	2190 <game_export.constprop.0+0xcdc>
    21dc:	01062683          	lw	a3,16(a2)
    21e0:	00371813          	slli	a6,a4,0x3
    21e4:	00170793          	addi	a5,a4,1
    21e8:	01068733          	add	a4,a3,a6
    21ec:	02f62823          	sw	a5,48(a2)
    21f0:	03e62a23          	sw	t5,52(a2)
    21f4:	01372023          	sw	s3,0(a4)
    21f8:	0122e7b3          	or	a5,t0,s2
    21fc:	01ee2423          	sw	t5,8(t3)
    2200:	00fe2023          	sw	a5,0(t3)
    2204:	009e2223          	sw	s1,4(t3)
    2208:	019e2623          	sw	s9,12(t3)
    220c:	001f0f13          	addi	t5,t5,1
    2210:	01828293          	addi	t0,t0,24
    2214:	010e0e13          	addi	t3,t3,16
    2218:	e3ff16e3          	bne	t5,t6,2044 <game_export.constprop.0+0xb90>
    221c:	01012703          	lw	a4,16(sp)
    2220:	000f4837          	lui	a6,0xf4
    2224:	ff0004b7          	lui	s1,0xff000
    2228:	01872783          	lw	a5,24(a4)
    222c:	01472683          	lw	a3,20(a4)
    2230:	004f9713          	slli	a4,t6,0x4
    2234:	02f12c23          	sw	a5,56(sp)
    2238:	24080813          	addi	a6,a6,576 # f4240 <__freertos_irq_stack_top+0xd9ea0>
    223c:	00e587b3          	add	a5,a1,a4
    2240:	03048493          	addi	s1,s1,48 # ff000030 <__freertos_irq_stack_top+0xfefe5c90>
    2244:	00010a37          	lui	s4,0x10
    2248:	02d12a23          	sw	a3,52(sp)
    224c:	03712e23          	sw	s7,60(sp)
    2250:	41f484b3          	sub	s1,s1,t6
    2254:	03f12023          	sw	t6,32(sp)
    2258:	03410413          	addi	s0,sp,52
    225c:	00078f93          	mv	t6,a5
    2260:	08800393          	li	t2,136
    2264:	00000693          	li	a3,0
    2268:	03012223          	sw	a6,36(sp)
    226c:	fffa0a13          	addi	s4,s4,-1 # ffff <game_runtime.c.2bdd49bd+0x63d4>
    2270:	fff00d93          	li	s11,-1
    2274:	00ff0bb7          	lui	s7,0xff0
    2278:	00a00b13          	li	s6,10
    227c:	44800a93          	li	s5,1096
    2280:	02a12423          	sw	a0,40(sp)
    2284:	02e12623          	sw	a4,44(sp)
    2288:	00058793          	mv	a5,a1
    228c:	02012703          	lw	a4,32(sp)
    2290:	00042e83          	lw	t4,0(s0)
    2294:	0063d993          	srli	s3,t2,0x6
    2298:	00d70833          	add	a6,a4,a3
    229c:	02412703          	lw	a4,36(sp)
    22a0:	01039913          	slli	s2,t2,0x10
    22a4:	000f8593          	mv	a1,t6
    22a8:	02eefeb3          	remu	t4,t4,a4
    22ac:	00100713          	li	a4,1
    22b0:	41370733          	sub	a4,a4,s3
    22b4:	00e12623          	sw	a4,12(sp)
    22b8:	00018737          	lui	a4,0x18
    22bc:	3e800513          	li	a0,1000
    22c0:	6a070313          	addi	t1,a4,1696 # 186a0 <game_runtime.c.2bdd49bd+0xea75>
    22c4:	01f12a23          	sw	t6,20(sp)
    22c8:	00812c23          	sw	s0,24(sp)
    22cc:	00d12e23          	sw	a3,28(sp)
    22d0:	01048fb3          	add	t6,s1,a6
    22d4:	026ed6b3          	divu	a3,t4,t1
    22d8:	00968693          	addi	a3,a3,9
    22dc:	0146f6b3          	and	a3,a3,s4
    22e0:	1c060663          	beqz	a2,24ac <game_export.constprop.0+0xff8>
    22e4:	04062703          	lw	a4,64(a2)
    22e8:	1c071263          	bnez	a4,24ac <game_export.constprop.0+0xff8>
    22ec:	03062f03          	lw	t5,48(a2)
    22f0:	02862703          	lw	a4,40(a2)
    22f4:	02ef78e3          	bgeu	t5,a4,2b24 <game_export.constprop.0+0x1670>
    22f8:	000f0663          	beqz	t5,2304 <game_export.constprop.0+0xe50>
    22fc:	03462703          	lw	a4,52(a2)
    2300:	02e862e3          	bltu	a6,a4,2b24 <game_export.constprop.0+0x1670>
    2304:	01462703          	lw	a4,20(a2)
    2308:	00062e03          	lw	t3,0(a2)
    230c:	01862c03          	lw	s8,24(a2)
    2310:	01c62d03          	lw	s10,28(a2)
    2314:	00e6f8e3          	bgeu	a3,a4,2b24 <game_export.constprop.0+0x1670>
    2318:	00569713          	slli	a4,a3,0x5
    231c:	00ee0e33          	add	t3,t3,a4
    2320:	008e5703          	lhu	a4,8(t3)
    2324:	000700e3          	beqz	a4,2b24 <game_export.constprop.0+0x1670>
    2328:	00ae5883          	lhu	a7,10(t3)
    232c:	7e088c63          	beqz	a7,2b24 <game_export.constprop.0+0x1670>
    2330:	00ee4283          	lbu	t0,14(t3)
    2334:	00300413          	li	s0,3
    2338:	7e546663          	bltu	s0,t0,2b24 <game_export.constprop.0+0x1670>
    233c:	000e2403          	lw	s0,0(t3)
    2340:	07f47413          	andi	s0,s0,127
    2344:	7e041063          	bnez	s0,2b24 <game_export.constprop.0+0x1670>
    2348:	004e2403          	lw	s0,4(t3)
    234c:	00f47c93          	andi	s9,s0,15
    2350:	7c0c9a63          	bnez	s9,2b24 <game_export.constprop.0+0x1670>
    2354:	00171c93          	slli	s9,a4,0x1
    2358:	7d946663          	bltu	s0,s9,2b24 <game_export.constprop.0+0x1670>
    235c:	014e2403          	lw	s0,20(t3)
    2360:	7c041263          	bnez	s0,2b24 <game_export.constprop.0+0x1670>
    2364:	018e2403          	lw	s0,24(t3)
    2368:	7a041e63          	bnez	s0,2b24 <game_export.constprop.0+0x1670>
    236c:	01ce2403          	lw	s0,28(t3)
    2370:	7a041a63          	bnez	s0,2b24 <game_export.constprop.0+0x1670>
    2374:	00a70733          	add	a4,a4,a0
    2378:	00ec5463          	bge	s8,a4,2380 <game_export.constprop.0+0xecc>
    237c:	000c0713          	mv	a4,s8
    2380:	10e55863          	bge	a0,a4,2490 <game_export.constprop.0+0xfdc>
    2384:	007888b3          	add	a7,a7,t2
    2388:	011d5463          	bge	s10,a7,2390 <game_export.constprop.0+0xedc>
    238c:	000d0893          	mv	a7,s10
    2390:	1113d063          	bge	t2,a7,2490 <game_export.constprop.0+0xfdc>
    2394:	40788c33          	sub	s8,a7,t2
    2398:	40a70433          	sub	s0,a4,a0
    239c:	03840433          	mul	s0,s0,s8
    23a0:	03c62c03          	lw	s8,60(a2)
    23a4:	008c0433          	add	s0,s8,s0
    23a8:	01847463          	bgeu	s0,s8,23b0 <game_export.constprop.0+0xefc>
    23ac:	fff00413          	li	s0,-1
    23b0:	02862e23          	sw	s0,60(a2)
    23b4:	0022f293          	andi	t0,t0,2
    23b8:	00fe4e03          	lbu	t3,15(t3)
    23bc:	00028463          	beqz	t0,23c4 <game_export.constprop.0+0xf10>
    23c0:	0c0e0863          	beqz	t3,2490 <game_export.constprop.0+0xfdc>
    23c4:	fff88893          	addi	a7,a7,-1
    23c8:	fff70713          	addi	a4,a4,-1
    23cc:	0068dc13          	srli	s8,a7,0x6
    23d0:	00c12883          	lw	a7,12(sp)
    23d4:	00675293          	srli	t0,a4,0x6
    23d8:	00655413          	srli	s0,a0,0x6
    23dc:	00100713          	li	a4,1
    23e0:	40870733          	sub	a4,a4,s0
    23e4:	011c08b3          	add	a7,s8,a7
    23e8:	00570733          	add	a4,a4,t0
    23ec:	03170733          	mul	a4,a4,a7
    23f0:	01062e03          	lw	t3,16(a2)
    23f4:	03862c83          	lw	s9,56(a2)
    23f8:	02c62d03          	lw	s10,44(a2)
    23fc:	003f1893          	slli	a7,t5,0x3
    2400:	011e08b3          	add	a7,t3,a7
    2404:	001f0f13          	addi	t5,t5,1
    2408:	03e62823          	sw	t5,48(a2)
    240c:	03062a23          	sw	a6,52(a2)
    2410:	01b8a023          	sw	s11,0(a7)
    2414:	419d0e33          	sub	t3,s10,s9
    2418:	74ee6863          	bltu	t3,a4,2b68 <game_export.constprop.0+0x16b4>
    241c:	01029f13          	slli	t5,t0,0x10
    2420:	010c1e13          	slli	t3,s8,0x10
    2424:	01970cb3          	add	s9,a4,s9
    2428:	013e6e33          	or	t3,t3,s3
    242c:	008f6733          	or	a4,t5,s0
    2430:	03962c23          	sw	s9,56(a2)
    2434:	00e8a023          	sw	a4,0(a7)
    2438:	01c8a223          	sw	t3,4(a7)
    243c:	00098f13          	mv	t5,s3
    2440:	073c6663          	bltu	s8,s3,24ac <game_export.constprop.0+0xff8>
    2444:	0282ee63          	bltu	t0,s0,2480 <game_export.constprop.0+0xfcc>
    2448:	02062883          	lw	a7,32(a2)
    244c:	00c62703          	lw	a4,12(a2)
    2450:	00040e13          	mv	t3,s0
    2454:	031f08b3          	mul	a7,t5,a7
    2458:	008888b3          	add	a7,a7,s0
    245c:	00289893          	slli	a7,a7,0x2
    2460:	01170733          	add	a4,a4,a7
    2464:	00072883          	lw	a7,0(a4)
    2468:	00470713          	addi	a4,a4,4
    246c:	000e0c93          	mv	s9,t3
    2470:	00188893          	addi	a7,a7,1
    2474:	ff172e23          	sw	a7,-4(a4)
    2478:	001e0e13          	addi	t3,t3,1
    247c:	ff9294e3          	bne	t0,s9,2464 <game_export.constprop.0+0xfb0>
    2480:	001f0713          	addi	a4,t5,1
    2484:	03ec0463          	beq	s8,t5,24ac <game_export.constprop.0+0xff8>
    2488:	00070f13          	mv	t5,a4
    248c:	fb9ff06f          	j	2444 <game_export.constprop.0+0xf90>
    2490:	01062703          	lw	a4,16(a2)
    2494:	003f1893          	slli	a7,t5,0x3
    2498:	001f0f13          	addi	t5,t5,1
    249c:	01170733          	add	a4,a4,a7
    24a0:	03e62823          	sw	t5,48(a2)
    24a4:	03062a23          	sw	a6,52(a2)
    24a8:	01b72023          	sw	s11,0(a4)
    24ac:	00a96733          	or	a4,s2,a0
    24b0:	0176e6b3          	or	a3,a3,s7
    24b4:	0105a423          	sw	a6,8(a1)
    24b8:	00e5a023          	sw	a4,0(a1)
    24bc:	00d5a223          	sw	a3,4(a1)
    24c0:	01f5a623          	sw	t6,12(a1)
    24c4:	01050513          	addi	a0,a0,16 # e1010 <__freertos_irq_stack_top+0xc6c70>
    24c8:	026efeb3          	remu	t4,t4,t1
    24cc:	00180813          	addi	a6,a6,1
    24d0:	01058593          	addi	a1,a1,16
    24d4:	03635333          	divu	t1,t1,s6
    24d8:	df551ce3          	bne	a0,s5,22d0 <game_export.constprop.0+0xe1c>
    24dc:	01412f83          	lw	t6,20(sp)
    24e0:	01812403          	lw	s0,24(sp)
    24e4:	01c12683          	lw	a3,28(sp)
    24e8:	02838393          	addi	t2,t2,40
    24ec:	10000713          	li	a4,256
    24f0:	00668693          	addi	a3,a3,6
    24f4:	00440413          	addi	s0,s0,4
    24f8:	060f8f93          	addi	t6,t6,96
    24fc:	d8e398e3          	bne	t2,a4,228c <game_export.constprop.0+0xdd8>
    2500:	00078593          	mv	a1,a5
    2504:	01012783          	lw	a5,16(sp)
    2508:	02012f83          	lw	t6,32(sp)
    250c:	02812503          	lw	a0,40(sp)
    2510:	0427c783          	lbu	a5,66(a5)
    2514:	02c12703          	lw	a4,44(sp)
    2518:	012f8813          	addi	a6,t6,18
    251c:	26079063          	bnez	a5,277c <game_export.constprop.0+0x12c8>
    2520:	00100793          	li	a5,1
    2524:	60f50e63          	beq	a0,a5,2b40 <game_export.constprop.0+0x168c>
    2528:	00481893          	slli	a7,a6,0x4
    252c:	011588b3          	add	a7,a1,a7
    2530:	1c060663          	beqz	a2,26fc <game_export.constprop.0+0x1248>
    2534:	04062783          	lw	a5,64(a2)
    2538:	1c079263          	bnez	a5,26fc <game_export.constprop.0+0x1248>
    253c:	03062683          	lw	a3,48(a2)
    2540:	02862783          	lw	a5,40(a2)
    2544:	6af6f463          	bgeu	a3,a5,2bec <game_export.constprop.0+0x1738>
    2548:	00068663          	beqz	a3,2554 <game_export.constprop.0+0x10a0>
    254c:	03462783          	lw	a5,52(a2)
    2550:	68f86e63          	bltu	a6,a5,2bec <game_export.constprop.0+0x1738>
    2554:	01462583          	lw	a1,20(a2)
    2558:	01600793          	li	a5,22
    255c:	00062503          	lw	a0,0(a2)
    2560:	01862e83          	lw	t4,24(a2)
    2564:	01c62703          	lw	a4,28(a2)
    2568:	68b7f263          	bgeu	a5,a1,2bec <game_export.constprop.0+0x1738>
    256c:	2c855783          	lhu	a5,712(a0)
    2570:	66078e63          	beqz	a5,2bec <game_export.constprop.0+0x1738>
    2574:	2ca55583          	lhu	a1,714(a0)
    2578:	66058a63          	beqz	a1,2bec <game_export.constprop.0+0x1738>
    257c:	2ce54e03          	lbu	t3,718(a0)
    2580:	00300313          	li	t1,3
    2584:	67c36463          	bltu	t1,t3,2bec <game_export.constprop.0+0x1738>
    2588:	2c052303          	lw	t1,704(a0)
    258c:	07f37313          	andi	t1,t1,127
    2590:	64031e63          	bnez	t1,2bec <game_export.constprop.0+0x1738>
    2594:	2c452303          	lw	t1,708(a0)
    2598:	00f37f13          	andi	t5,t1,15
    259c:	640f1863          	bnez	t5,2bec <game_export.constprop.0+0x1738>
    25a0:	00179f13          	slli	t5,a5,0x1
    25a4:	65e36463          	bltu	t1,t5,2bec <game_export.constprop.0+0x1738>
    25a8:	2d452303          	lw	t1,724(a0)
    25ac:	64031063          	bnez	t1,2bec <game_export.constprop.0+0x1738>
    25b0:	2d852303          	lw	t1,728(a0)
    25b4:	62031c63          	bnez	t1,2bec <game_export.constprop.0+0x1738>
    25b8:	2dc52303          	lw	t1,732(a0)
    25bc:	62031863          	bnez	t1,2bec <game_export.constprop.0+0x1738>
    25c0:	3e878793          	addi	a5,a5,1000
    25c4:	3efece63          	blt	t4,a5,29c0 <game_export.constprop.0+0x150c>
    25c8:	3e800313          	li	t1,1000
    25cc:	10f35863          	bge	t1,a5,26dc <game_export.constprop.0+0x1228>
    25d0:	14058593          	addi	a1,a1,320
    25d4:	00b75463          	bge	a4,a1,25dc <game_export.constprop.0+0x1128>
    25d8:	00070593          	mv	a1,a4
    25dc:	14000713          	li	a4,320
    25e0:	0eb75e63          	bge	a4,a1,26dc <game_export.constprop.0+0x1228>
    25e4:	ec058313          	addi	t1,a1,-320
    25e8:	c1878713          	addi	a4,a5,-1000
    25ec:	02670733          	mul	a4,a4,t1
    25f0:	03c62303          	lw	t1,60(a2)
    25f4:	00e30733          	add	a4,t1,a4
    25f8:	00677463          	bgeu	a4,t1,2600 <game_export.constprop.0+0x114c>
    25fc:	fff00713          	li	a4,-1
    2600:	02e62e23          	sw	a4,60(a2)
    2604:	002e7713          	andi	a4,t3,2
    2608:	2cf54503          	lbu	a0,719(a0)
    260c:	00070463          	beqz	a4,2614 <game_export.constprop.0+0x1160>
    2610:	0c050663          	beqz	a0,26dc <game_export.constprop.0+0x1228>
    2614:	fff78793          	addi	a5,a5,-1
    2618:	fff58593          	addi	a1,a1,-1
    261c:	0067d713          	srli	a4,a5,0x6
    2620:	0065d513          	srli	a0,a1,0x6
    2624:	ffc50793          	addi	a5,a0,-4
    2628:	ff270593          	addi	a1,a4,-14
    262c:	02f585b3          	mul	a1,a1,a5
    2630:	01062e03          	lw	t3,16(a2)
    2634:	03862283          	lw	t0,56(a2)
    2638:	02c62783          	lw	a5,44(a2)
    263c:	00369313          	slli	t1,a3,0x3
    2640:	00168693          	addi	a3,a3,1
    2644:	006e0e33          	add	t3,t3,t1
    2648:	02d62823          	sw	a3,48(a2)
    264c:	fff00693          	li	a3,-1
    2650:	03062a23          	sw	a6,52(a2)
    2654:	00de2023          	sw	a3,0(t3)
    2658:	405787b3          	sub	a5,a5,t0
    265c:	5ab7e463          	bltu	a5,a1,2c04 <game_export.constprop.0+0x1750>
    2660:	02062783          	lw	a5,32(a2)
    2664:	00c62f03          	lw	t5,12(a2)
    2668:	01071f93          	slli	t6,a4,0x10
    266c:	00279313          	slli	t1,a5,0x2
    2670:	00f306b3          	add	a3,t1,a5
    2674:	01051e93          	slli	t4,a0,0x10
    2678:	00e686b3          	add	a3,a3,a4
    267c:	40e007b3          	neg	a5,a4
    2680:	005585b3          	add	a1,a1,t0
    2684:	005ee713          	ori	a4,t4,5
    2688:	00ffef93          	ori	t6,t6,15
    268c:	00269693          	slli	a3,a3,0x2
    2690:	fc8f0e93          	addi	t4,t5,-56
    2694:	00279793          	slli	a5,a5,0x2
    2698:	02b62c23          	sw	a1,56(a2)
    269c:	01fe2023          	sw	t6,0(t3)
    26a0:	00ee2223          	sw	a4,4(t3)
    26a4:	01d686b3          	add	a3,a3,t4
    26a8:	00500593          	li	a1,5
    26ac:	03878613          	addi	a2,a5,56
    26b0:	00d607b3          	add	a5,a2,a3
    26b4:	03c7a703          	lw	a4,60(a5)
    26b8:	00478793          	addi	a5,a5,4
    26bc:	00170713          	addi	a4,a4,1
    26c0:	02e7ac23          	sw	a4,56(a5)
    26c4:	fef698e3          	bne	a3,a5,26b4 <game_export.constprop.0+0x1200>
    26c8:	00158793          	addi	a5,a1,1
    26cc:	006686b3          	add	a3,a3,t1
    26d0:	02b50663          	beq	a0,a1,26fc <game_export.constprop.0+0x1248>
    26d4:	00078593          	mv	a1,a5
    26d8:	fd9ff06f          	j	26b0 <game_export.constprop.0+0x11fc>
    26dc:	01062783          	lw	a5,16(a2)
    26e0:	00369713          	slli	a4,a3,0x3
    26e4:	00168693          	addi	a3,a3,1
    26e8:	00e787b3          	add	a5,a5,a4
    26ec:	fff00713          	li	a4,-1
    26f0:	02d62823          	sw	a3,48(a2)
    26f4:	03062a23          	sw	a6,52(a2)
    26f8:	00e7a023          	sw	a4,0(a5)
    26fc:	014007b7          	lui	a5,0x1400
    2700:	3e878793          	addi	a5,a5,1000 # 14003e8 <__freertos_irq_stack_top+0x13e6048>
    2704:	00f8a023          	sw	a5,0(a7)
    2708:	00ff07b7          	lui	a5,0xff0
    270c:	01678793          	addi	a5,a5,22 # ff0016 <__freertos_irq_stack_top+0xfd5c76>
    2710:	00f8a223          	sw	a5,4(a7)
    2714:	ff0007b7          	lui	a5,0xff000
    2718:	06178793          	addi	a5,a5,97 # ff000061 <__freertos_irq_stack_top+0xfefe5cc1>
    271c:	0108a423          	sw	a6,8(a7)
    2720:	00f8a623          	sw	a5,12(a7)
    2724:	00180513          	addi	a0,a6,1
    2728:	06c12403          	lw	s0,108(sp)
    272c:	06812483          	lw	s1,104(sp)
    2730:	06412903          	lw	s2,100(sp)
    2734:	06012983          	lw	s3,96(sp)
    2738:	05c12a03          	lw	s4,92(sp)
    273c:	05812a83          	lw	s5,88(sp)
    2740:	05412b03          	lw	s6,84(sp)
    2744:	05012b83          	lw	s7,80(sp)
    2748:	04c12c03          	lw	s8,76(sp)
    274c:	04812c83          	lw	s9,72(sp)
    2750:	04412d03          	lw	s10,68(sp)
    2754:	04012d83          	lw	s11,64(sp)
    2758:	07010113          	addi	sp,sp,112
    275c:	00008067          	ret
    2760:	fff7c793          	not	a5,a5
    2764:	0087d793          	srli	a5,a5,0x8
    2768:	fff7c793          	not	a5,a5
    276c:	83cff06f          	j	17a8 <game_export.constprop.0+0x2f4>
    2770:	0c000293          	li	t0,192
    2774:	00600693          	li	a3,6
    2778:	ff5fe06f          	j	176c <game_export.constprop.0+0x2b8>
    277c:	00ff07b7          	lui	a5,0xff0
    2780:	01378e93          	addi	t4,a5,19 # ff0013 <__freertos_irq_stack_top+0xfd5c73>
    2784:	01300793          	li	a5,19
    2788:	1a060863          	beqz	a2,2938 <game_export.constprop.0+0x1484>
    278c:	04062683          	lw	a3,64(a2)
    2790:	1a069463          	bnez	a3,2938 <game_export.constprop.0+0x1484>
    2794:	03062283          	lw	t0,48(a2)
    2798:	02862683          	lw	a3,40(a2)
    279c:	34d2f263          	bgeu	t0,a3,2ae0 <game_export.constprop.0+0x162c>
    27a0:	32029c63          	bnez	t0,2ad8 <game_export.constprop.0+0x1624>
    27a4:	01462883          	lw	a7,20(a2)
    27a8:	00062683          	lw	a3,0(a2)
    27ac:	01862383          	lw	t2,24(a2)
    27b0:	01c62503          	lw	a0,28(a2)
    27b4:	3317f663          	bgeu	a5,a7,2ae0 <game_export.constprop.0+0x162c>
    27b8:	00579793          	slli	a5,a5,0x5
    27bc:	00f686b3          	add	a3,a3,a5
    27c0:	0086d783          	lhu	a5,8(a3)
    27c4:	30078e63          	beqz	a5,2ae0 <game_export.constprop.0+0x162c>
    27c8:	00a6d883          	lhu	a7,10(a3)
    27cc:	30088a63          	beqz	a7,2ae0 <game_export.constprop.0+0x162c>
    27d0:	00e6cf03          	lbu	t5,14(a3)
    27d4:	00300313          	li	t1,3
    27d8:	31e36463          	bltu	t1,t5,2ae0 <game_export.constprop.0+0x162c>
    27dc:	0006a303          	lw	t1,0(a3)
    27e0:	07f37313          	andi	t1,t1,127
    27e4:	2e031e63          	bnez	t1,2ae0 <game_export.constprop.0+0x162c>
    27e8:	0046a303          	lw	t1,4(a3)
    27ec:	00f37e13          	andi	t3,t1,15
    27f0:	2e0e1863          	bnez	t3,2ae0 <game_export.constprop.0+0x162c>
    27f4:	00179e13          	slli	t3,a5,0x1
    27f8:	2fc36463          	bltu	t1,t3,2ae0 <game_export.constprop.0+0x162c>
    27fc:	0146a303          	lw	t1,20(a3)
    2800:	2e031063          	bnez	t1,2ae0 <game_export.constprop.0+0x162c>
    2804:	0186a303          	lw	t1,24(a3)
    2808:	2c031c63          	bnez	t1,2ae0 <game_export.constprop.0+0x162c>
    280c:	01c6ae03          	lw	t3,28(a3)
    2810:	2c0e1863          	bnez	t3,2ae0 <game_export.constprop.0+0x162c>
    2814:	44c78793          	addi	a5,a5,1100
    2818:	2cf3ca63          	blt	t2,a5,2aec <game_export.constprop.0+0x1638>
    281c:	44c00313          	li	t1,1100
    2820:	0ef35c63          	bge	t1,a5,2918 <game_export.constprop.0+0x1464>
    2824:	02888893          	addi	a7,a7,40
    2828:	01155463          	bge	a0,a7,2830 <game_export.constprop.0+0x137c>
    282c:	00050893          	mv	a7,a0
    2830:	02800513          	li	a0,40
    2834:	0f155263          	bge	a0,a7,2918 <game_export.constprop.0+0x1464>
    2838:	fd888313          	addi	t1,a7,-40
    283c:	bb478513          	addi	a0,a5,-1100
    2840:	02650533          	mul	a0,a0,t1
    2844:	03c62303          	lw	t1,60(a2)
    2848:	00a30533          	add	a0,t1,a0
    284c:	00657463          	bgeu	a0,t1,2854 <game_export.constprop.0+0x13a0>
    2850:	fff00513          	li	a0,-1
    2854:	02a62e23          	sw	a0,60(a2)
    2858:	002f7513          	andi	a0,t5,2
    285c:	00f6c683          	lbu	a3,15(a3)
    2860:	00050463          	beqz	a0,2868 <game_export.constprop.0+0x13b4>
    2864:	0a068a63          	beqz	a3,2918 <game_export.constprop.0+0x1464>
    2868:	fff78793          	addi	a5,a5,-1
    286c:	fff88893          	addi	a7,a7,-1
    2870:	0067d313          	srli	t1,a5,0x6
    2874:	0068df13          	srli	t5,a7,0x6
    2878:	001f0793          	addi	a5,t5,1
    287c:	ff030693          	addi	a3,t1,-16
    2880:	02f686b3          	mul	a3,a3,a5
    2884:	01062503          	lw	a0,16(a2)
    2888:	03862383          	lw	t2,56(a2)
    288c:	02c62783          	lw	a5,44(a2)
    2890:	00329893          	slli	a7,t0,0x3
    2894:	01150533          	add	a0,a0,a7
    2898:	00128293          	addi	t0,t0,1
    289c:	fff00893          	li	a7,-1
    28a0:	02562823          	sw	t0,48(a2)
    28a4:	03062a23          	sw	a6,52(a2)
    28a8:	01152023          	sw	a7,0(a0)
    28ac:	407787b3          	sub	a5,a5,t2
    28b0:	36d7e663          	bltu	a5,a3,2c1c <game_export.constprop.0+0x1768>
    28b4:	02062283          	lw	t0,32(a2)
    28b8:	00c62883          	lw	a7,12(a2)
    28bc:	01031793          	slli	a5,t1,0x10
    28c0:	007686b3          	add	a3,a3,t2
    28c4:	0117e793          	ori	a5,a5,17
    28c8:	010f1393          	slli	t2,t5,0x10
    28cc:	02d62c23          	sw	a3,56(a2)
    28d0:	00f52023          	sw	a5,0(a0)
    28d4:	00752223          	sw	t2,4(a0)
    28d8:	00229293          	slli	t0,t0,0x2
    28dc:	04488893          	addi	a7,a7,68
    28e0:	00088793          	mv	a5,a7
    28e4:	01100513          	li	a0,17
    28e8:	0007a683          	lw	a3,0(a5)
    28ec:	00478793          	addi	a5,a5,4
    28f0:	00050393          	mv	t2,a0
    28f4:	00168693          	addi	a3,a3,1
    28f8:	fed7ae23          	sw	a3,-4(a5)
    28fc:	00150513          	addi	a0,a0,1
    2900:	fe7314e3          	bne	t1,t2,28e8 <game_export.constprop.0+0x1434>
    2904:	001e0793          	addi	a5,t3,1
    2908:	005888b3          	add	a7,a7,t0
    290c:	03cf0663          	beq	t5,t3,2938 <game_export.constprop.0+0x1484>
    2910:	00078e13          	mv	t3,a5
    2914:	fcdff06f          	j	28e0 <game_export.constprop.0+0x142c>
    2918:	01062683          	lw	a3,16(a2)
    291c:	00128793          	addi	a5,t0,1
    2920:	00329513          	slli	a0,t0,0x3
    2924:	00a686b3          	add	a3,a3,a0
    2928:	02f62823          	sw	a5,48(a2)
    292c:	fff00793          	li	a5,-1
    2930:	03062a23          	sw	a6,52(a2)
    2934:	00f6a023          	sw	a5,0(a3)
    2938:	12070793          	addi	a5,a4,288
    293c:	00280737          	lui	a4,0x280
    2940:	00f587b3          	add	a5,a1,a5
    2944:	44c70713          	addi	a4,a4,1100 # 28044c <__freertos_irq_stack_top+0x2660ac>
    2948:	00e7a023          	sw	a4,0(a5)
    294c:	ff000737          	lui	a4,0xff000
    2950:	06070713          	addi	a4,a4,96 # ff000060 <__freertos_irq_stack_top+0xfefe5cc0>
    2954:	0107a423          	sw	a6,8(a5)
    2958:	01d7a223          	sw	t4,4(a5)
    295c:	00e7a623          	sw	a4,12(a5)
    2960:	013f8813          	addi	a6,t6,19
    2964:	bc5ff06f          	j	2528 <game_export.constprop.0+0x1074>
    2968:	01062703          	lw	a4,16(a2)
    296c:	001f0793          	addi	a5,t5,1
    2970:	003f1693          	slli	a3,t5,0x3
    2974:	00d70733          	add	a4,a4,a3
    2978:	02f62823          	sw	a5,48(a2)
    297c:	fff00793          	li	a5,-1
    2980:	02062a23          	sw	zero,52(a2)
    2984:	00f72023          	sw	a5,0(a4)
    2988:	004007b7          	lui	a5,0x400
    298c:	1c078793          	addi	a5,a5,448 # 4001c0 <__freertos_irq_stack_top+0x3e5e20>
    2990:	00f5a023          	sw	a5,0(a1)
    2994:	00ff07b7          	lui	a5,0xff0
    2998:	00178793          	addi	a5,a5,1 # ff0001 <__freertos_irq_stack_top+0xfd5c61>
    299c:	00f5a223          	sw	a5,4(a1)
    29a0:	ff0007b7          	lui	a5,0xff000
    29a4:	00178793          	addi	a5,a5,1 # ff000001 <__freertos_irq_stack_top+0xfefe5c61>
    29a8:	0005a423          	sw	zero,8(a1)
    29ac:	00f5a623          	sw	a5,12(a1)
    29b0:	01058713          	addi	a4,a1,16
    29b4:	00200f93          	li	t6,2
    29b8:	00100f13          	li	t5,1
    29bc:	d61fe06f          	j	171c <game_export.constprop.0+0x268>
    29c0:	000e8793          	mv	a5,t4
    29c4:	3e800313          	li	t1,1000
    29c8:	d0f35ae3          	bge	t1,a5,26dc <game_export.constprop.0+0x1228>
    29cc:	c05ff06f          	j	25d0 <game_export.constprop.0+0x111c>
    29d0:	00d8d463          	bge	a7,a3,29d8 <game_export.constprop.0+0x1524>
    29d4:	00088693          	mv	a3,a7
    29d8:	bcd05263          	blez	a3,1d9c <game_export.constprop.0+0x8e8>
    29dc:	c4078893          	addi	a7,a5,-960
    29e0:	02d888b3          	mul	a7,a7,a3
    29e4:	03c62e03          	lw	t3,60(a2)
    29e8:	011e08b3          	add	a7,t3,a7
    29ec:	01c8f463          	bgeu	a7,t3,29f4 <game_export.constprop.0+0x1540>
    29f0:	fff00893          	li	a7,-1
    29f4:	03162e23          	sw	a7,60(a2)
    29f8:	0022f893          	andi	a7,t0,2
    29fc:	2af84803          	lbu	a6,687(a6)
    2a00:	00088463          	beqz	a7,2a08 <game_export.constprop.0+0x1554>
    2a04:	b8080c63          	beqz	a6,1d9c <game_export.constprop.0+0x8e8>
    2a08:	fff78793          	addi	a5,a5,-1
    2a0c:	fff68693          	addi	a3,a3,-1
    2a10:	0067d893          	srli	a7,a5,0x6
    2a14:	0066de13          	srli	t3,a3,0x6
    2a18:	001e0793          	addi	a5,t3,1
    2a1c:	ff288693          	addi	a3,a7,-14
    2a20:	02f686b3          	mul	a3,a3,a5
    2a24:	01062803          	lw	a6,16(a2)
    2a28:	03862383          	lw	t2,56(a2)
    2a2c:	02c62783          	lw	a5,44(a2)
    2a30:	00331293          	slli	t0,t1,0x3
    2a34:	00130313          	addi	t1,t1,1
    2a38:	00580833          	add	a6,a6,t0
    2a3c:	02662823          	sw	t1,48(a2)
    2a40:	fff00313          	li	t1,-1
    2a44:	03e62a23          	sw	t5,52(a2)
    2a48:	00682023          	sw	t1,0(a6)
    2a4c:	407787b3          	sub	a5,a5,t2
    2a50:	16d7ec63          	bltu	a5,a3,2bc8 <game_export.constprop.0+0x1714>
    2a54:	02062283          	lw	t0,32(a2)
    2a58:	00c62303          	lw	t1,12(a2)
    2a5c:	01089793          	slli	a5,a7,0x10
    2a60:	007686b3          	add	a3,a3,t2
    2a64:	00f7e793          	ori	a5,a5,15
    2a68:	010e1393          	slli	t2,t3,0x10
    2a6c:	02d62c23          	sw	a3,56(a2)
    2a70:	00f82023          	sw	a5,0(a6)
    2a74:	00782223          	sw	t2,4(a6)
    2a78:	00229293          	slli	t0,t0,0x2
    2a7c:	03c30313          	addi	t1,t1,60
    2a80:	00030793          	mv	a5,t1
    2a84:	00f00813          	li	a6,15
    2a88:	0007a683          	lw	a3,0(a5)
    2a8c:	00478793          	addi	a5,a5,4
    2a90:	00080393          	mv	t2,a6
    2a94:	00168693          	addi	a3,a3,1
    2a98:	fed7ae23          	sw	a3,-4(a5)
    2a9c:	00180813          	addi	a6,a6,1
    2aa0:	fe7894e3          	bne	a7,t2,2a88 <game_export.constprop.0+0x15d4>
    2aa4:	001e8793          	addi	a5,t4,1
    2aa8:	00530333          	add	t1,t1,t0
    2aac:	b1de0863          	beq	t3,t4,1dbc <game_export.constprop.0+0x908>
    2ab0:	00078e93          	mv	t4,a5
    2ab4:	fcdff06f          	j	2a80 <game_export.constprop.0+0x15cc>
    2ab8:	00038793          	mv	a5,t2
    2abc:	3c000e13          	li	t3,960
    2ac0:	acfe5e63          	bge	t3,a5,1d9c <game_export.constprop.0+0x8e8>
    2ac4:	f0dff06f          	j	29d0 <game_export.constprop.0+0x151c>
    2ac8:	000c0493          	mv	s1,s8
    2acc:	009ec463          	blt	t4,s1,2ad4 <game_export.constprop.0+0x1620>
    2ad0:	f19fe06f          	j	19e8 <game_export.constprop.0+0x534>
    2ad4:	e11fe06f          	j	18e4 <game_export.constprop.0+0x430>
    2ad8:	03462683          	lw	a3,52(a2)
    2adc:	ccd874e3          	bgeu	a6,a3,27a4 <game_export.constprop.0+0x12f0>
    2ae0:	ffe00793          	li	a5,-2
    2ae4:	04f62023          	sw	a5,64(a2)
    2ae8:	e51ff06f          	j	2938 <game_export.constprop.0+0x1484>
    2aec:	00038793          	mv	a5,t2
    2af0:	44c00313          	li	t1,1100
    2af4:	e2f352e3          	bge	t1,a5,2918 <game_export.constprop.0+0x1464>
    2af8:	d2dff06f          	j	2824 <game_export.constprop.0+0x1370>
    2afc:	00c6a783          	lw	a5,12(a3)
    2b00:	0047f793          	andi	a5,a5,4
    2b04:	9e079c63          	bnez	a5,1cfc <game_export.constprop.0+0x848>
    2b08:	f61fe06f          	j	1a68 <game_export.constprop.0+0x5b4>
    2b0c:	03462783          	lw	a5,52(a2)
    2b10:	00079463          	bnez	a5,2b18 <game_export.constprop.0+0x1664>
    2b14:	a45fe06f          	j	1558 <game_export.constprop.0+0xa4>
    2b18:	ffe00793          	li	a5,-2
    2b1c:	04f62023          	sw	a5,64(a2)
    2b20:	e69ff06f          	j	2988 <game_export.constprop.0+0x14d4>
    2b24:	ffe00713          	li	a4,-2
    2b28:	04e62023          	sw	a4,64(a2)
    2b2c:	981ff06f          	j	24ac <game_export.constprop.0+0xff8>
    2b30:	fff7c793          	not	a5,a5
    2b34:	0087d793          	srli	a5,a5,0x8
    2b38:	fff7c793          	not	a5,a5
    2b3c:	f61fe06f          	j	1a9c <game_export.constprop.0+0x5e8>
    2b40:	00ff07b7          	lui	a5,0xff0
    2b44:	01478e93          	addi	t4,a5,20 # ff0014 <__freertos_irq_stack_top+0xfd5c74>
    2b48:	01400793          	li	a5,20
    2b4c:	c3dff06f          	j	2788 <game_export.constprop.0+0x12d4>
    2b50:	ffe00793          	li	a5,-2
    2b54:	04f62023          	sw	a5,64(a2)
    2b58:	ea0ff06f          	j	21f8 <game_export.constprop.0+0xd44>
    2b5c:	ffe00793          	li	a5,-2
    2b60:	04f62023          	sw	a5,64(a2)
    2b64:	c70ff06f          	j	1fd4 <game_export.constprop.0+0xb20>
    2b68:	ffc00713          	li	a4,-4
    2b6c:	04e62023          	sw	a4,64(a2)
    2b70:	93dff06f          	j	24ac <game_export.constprop.0+0xff8>
    2b74:	00090e93          	mv	t4,s2
    2b78:	93de5463          	bge	t3,t4,1ca0 <game_export.constprop.0+0x7ec>
    2b7c:	824ff06f          	j	1ba0 <game_export.constprop.0+0x6ec>
    2b80:	000e0693          	mv	a3,t3
    2b84:	a8dfe06f          	j	1610 <game_export.constprop.0+0x15c>
    2b88:	ffe00793          	li	a5,-2
    2b8c:	04f62023          	sw	a5,64(a2)
    2b90:	e79fe06f          	j	1a08 <game_export.constprop.0+0x554>
    2b94:	ffc00793          	li	a5,-4
    2b98:	04f62023          	sw	a5,64(a2)
    2b9c:	c38ff06f          	j	1fd4 <game_export.constprop.0+0xb20>
    2ba0:	ffc00793          	li	a5,-4
    2ba4:	04f62023          	sw	a5,64(a2)
    2ba8:	e50ff06f          	j	21f8 <game_export.constprop.0+0xd44>
    2bac:	ffe00513          	li	a0,-2
    2bb0:	00008067          	ret
    2bb4:	ffe00793          	li	a5,-2
    2bb8:	04f62023          	sw	a5,64(a2)
    2bbc:	a00ff06f          	j	1dbc <game_export.constprop.0+0x908>
    2bc0:	ffc00513          	li	a0,-4
    2bc4:	b65ff06f          	j	2728 <game_export.constprop.0+0x1274>
    2bc8:	ffc00793          	li	a5,-4
    2bcc:	04f62023          	sw	a5,64(a2)
    2bd0:	9ecff06f          	j	1dbc <game_export.constprop.0+0x908>
    2bd4:	ffc00793          	li	a5,-4
    2bd8:	04f62023          	sw	a5,64(a2)
    2bdc:	e2dfe06f          	j	1a08 <game_export.constprop.0+0x554>
    2be0:	ffe00793          	li	a5,-2
    2be4:	04f62023          	sw	a5,64(a2)
    2be8:	8d8ff06f          	j	1cc0 <game_export.constprop.0+0x80c>
    2bec:	ffe00793          	li	a5,-2
    2bf0:	04f62023          	sw	a5,64(a2)
    2bf4:	b09ff06f          	j	26fc <game_export.constprop.0+0x1248>
    2bf8:	ffc00793          	li	a5,-4
    2bfc:	04f62023          	sw	a5,64(a2)
    2c00:	d89ff06f          	j	2988 <game_export.constprop.0+0x14d4>
    2c04:	ffc00793          	li	a5,-4
    2c08:	04f62023          	sw	a5,64(a2)
    2c0c:	af1ff06f          	j	26fc <game_export.constprop.0+0x1248>
    2c10:	ffc00793          	li	a5,-4
    2c14:	04f62023          	sw	a5,64(a2)
    2c18:	8a8ff06f          	j	1cc0 <game_export.constprop.0+0x80c>
    2c1c:	ffc00793          	li	a5,-4
    2c20:	04f62023          	sw	a5,64(a2)
    2c24:	d15ff06f          	j	2938 <game_export.constprop.0+0x1484>

00002c28 <engine_tiles_begin.constprop.0>:
    2c28:	ffe00813          	li	a6,-2
    2c2c:	05052023          	sw	a6,64(a0)
    2c30:	02052823          	sw	zero,48(a0)
    2c34:	02052a23          	sw	zero,52(a0)
    2c38:	02052c23          	sw	zero,56(a0)
    2c3c:	00070813          	mv	a6,a4
    2c40:	06069e63          	bnez	a3,2cbc <engine_tiles_begin.constprop.0+0x94>
    2c44:	08070863          	beqz	a4,2cd4 <engine_tiles_begin.constprop.0+0xac>
    2c48:	08078663          	beqz	a5,2cd4 <engine_tiles_begin.constprop.0+0xac>
    2c4c:	02d52423          	sw	a3,40(a0)
    2c50:	50000693          	li	a3,1280
    2c54:	00d52c23          	sw	a3,24(a0)
    2c58:	2d000693          	li	a3,720
    2c5c:	f81088b7          	lui	a7,0xf8108
    2c60:	00d52e23          	sw	a3,28(a0)
    2c64:	00f52423          	sw	a5,8(a0)
    2c68:	01400693          	li	a3,20
    2c6c:	000087b7          	lui	a5,0x8
    2c70:	3c088713          	addi	a4,a7,960 # f81083c0 <__freertos_irq_stack_top+0xf80ee020>
    2c74:	02d52023          	sw	a3,32(a0)
    2c78:	02f52623          	sw	a5,44(a0)
    2c7c:	0f000693          	li	a3,240
    2c80:	000e17b7          	lui	a5,0xe1
    2c84:	02f52e23          	sw	a5,60(a0)
    2c88:	00b52023          	sw	a1,0(a0)
    2c8c:	00c52a23          	sw	a2,20(a0)
    2c90:	02d52223          	sw	a3,36(a0)
    2c94:	01052223          	sw	a6,4(a0)
    2c98:	01152623          	sw	a7,12(a0)
    2c9c:	00e52823          	sw	a4,16(a0)
    2ca0:	04052023          	sw	zero,64(a0)
    2ca4:	f81087b7          	lui	a5,0xf8108
    2ca8:	0007a023          	sw	zero,0(a5) # f8108000 <__freertos_irq_stack_top+0xf80edc60>
    2cac:	00478793          	addi	a5,a5,4
    2cb0:	fee79ce3          	bne	a5,a4,2ca8 <engine_tiles_begin.constprop.0+0x80>
    2cb4:	00000513          	li	a0,0
    2cb8:	00008067          	ret
    2cbc:	00058c63          	beqz	a1,2cd4 <engine_tiles_begin.constprop.0+0xac>
    2cc0:	00070a63          	beqz	a4,2cd4 <engine_tiles_begin.constprop.0+0xac>
    2cc4:	00078863          	beqz	a5,2cd4 <engine_tiles_begin.constprop.0+0xac>
    2cc8:	00001737          	lui	a4,0x1
    2ccc:	87270713          	addi	a4,a4,-1934 # 872 <CUSTOM2+0x817>
    2cd0:	f6d77ee3          	bgeu	a4,a3,2c4c <engine_tiles_begin.constprop.0+0x24>
    2cd4:	ffe00513          	li	a0,-2
    2cd8:	00008067          	ret

00002cdc <game_spawn.constprop.0.isra.0>:
    2cdc:	00300893          	li	a7,3
    2ce0:	1308e263          	bltu	a7,a6,2e04 <game_spawn.constprop.0.isra.0+0x128>
    2ce4:	000108b7          	lui	a7,0x10
    2ce8:	01150e33          	add	t3,a0,a7
    2cec:	0005c337          	lui	t1,0x5c
    2cf0:	11c36a63          	bltu	t1,t3,2e04 <game_spawn.constprop.0.isra.0+0x128>
    2cf4:	011588b3          	add	a7,a1,a7
    2cf8:	0004d337          	lui	t1,0x4d
    2cfc:	11136463          	bltu	t1,a7,2e04 <game_spawn.constprop.0.isra.0+0x128>
    2d00:	00004337          	lui	t1,0x4
    2d04:	00660e33          	add	t3,a2,t1
    2d08:	000088b7          	lui	a7,0x8
    2d0c:	0fc8ec63          	bltu	a7,t3,2e04 <game_spawn.constprop.0.isra.0+0x128>
    2d10:	00668333          	add	t1,a3,t1
    2d14:	0e68e863          	bltu	a7,t1,2e04 <game_spawn.constprop.0.isra.0+0x128>
    2d18:	00007eb7          	lui	t4,0x7
    2d1c:	34ce8e93          	addi	t4,t4,844 # 734c <game>
    2d20:	00012e37          	lui	t3,0x12
    2d24:	01ce8e33          	add	t3,t4,t3
    2d28:	036e5303          	lhu	t1,54(t3) # 12036 <game_runtime.c.2bdd49bd+0x840b>
    2d2c:	0c030e63          	beqz	t1,2e08 <game_spawn.constprop.0.isra.0+0x12c>
    2d30:	fff30313          	addi	t1,t1,-1 # 3fff <game_run.constprop.0+0x45f>
    2d34:	01031f13          	slli	t5,t1,0x10
    2d38:	00009337          	lui	t1,0x9
    2d3c:	010f5f13          	srli	t5,t5,0x10
    2d40:	80030313          	addi	t1,t1,-2048 # 8800 <game_scene.c.c3aa5d54+0x23>
    2d44:	006f0333          	add	t1,t5,t1
    2d48:	00131313          	slli	t1,t1,0x1
    2d4c:	006e8333          	add	t1,t4,t1
    2d50:	00035383          	lhu	t2,0(t1)
    2d54:	ff010113          	addi	sp,sp,-16
    2d58:	00812623          	sw	s0,12(sp)
    2d5c:	00539f93          	slli	t6,t2,0x5
    2d60:	01fe8333          	add	t1,t4,t6
    2d64:	01032283          	lw	t0,16(t1)
    2d68:	00200437          	lui	s0,0x200
    2d6c:	fff40413          	addi	s0,s0,-1 # 1fffff <__freertos_irq_stack_top+0x1e5c5f>
    2d70:	00128293          	addi	t0,t0,1
    2d74:	0282f2b3          	remu	t0,t0,s0
    2d78:	00e31a23          	sh	a4,20(t1)
    2d7c:	00007737          	lui	a4,0x7
    2d80:	00d32623          	sw	a3,12(t1)
    2d84:	010f8f93          	addi	t6,t6,16
    2d88:	00881813          	slli	a6,a6,0x8
    2d8c:	35670713          	addi	a4,a4,854 # 7356 <game+0xa>
    2d90:	000076b7          	lui	a3,0x7
    2d94:	03ee1b23          	sh	t5,54(t3)
    2d98:	00a32023          	sw	a0,0(t1)
    2d9c:	00b32223          	sw	a1,4(t1)
    2da0:	00c32423          	sw	a2,8(t1)
    2da4:	00031b23          	sh	zero,22(t1)
    2da8:	00ef8733          	add	a4,t6,a4
    2dac:	0107e7b3          	or	a5,a5,a6
    2db0:	35868693          	addi	a3,a3,856 # 7358 <game+0xc>
    2db4:	00df8fb3          	add	t6,t6,a3
    2db8:	00c12403          	lw	s0,12(sp)
    2dbc:	00100693          	li	a3,1
    2dc0:	00532823          	sw	t0,16(t1)
    2dc4:	00f71023          	sh	a5,0(a4)
    2dc8:	000f9023          	sh	zero,0(t6)
    2dcc:	034e5703          	lhu	a4,52(t3)
    2dd0:	01ce2783          	lw	a5,28(t3)
    2dd4:	00d30f23          	sb	a3,30(t1)
    2dd8:	011708b3          	add	a7,a4,a7
    2ddc:	00189893          	slli	a7,a7,0x1
    2de0:	00170693          	addi	a3,a4,1
    2de4:	011e8eb3          	add	t4,t4,a7
    2de8:	00178793          	addi	a5,a5,1
    2dec:	00e31c23          	sh	a4,24(t1)
    2df0:	02de1a23          	sh	a3,52(t3)
    2df4:	007e9023          	sh	t2,0(t4)
    2df8:	00fe2e23          	sw	a5,28(t3)
    2dfc:	01010113          	addi	sp,sp,16
    2e00:	00008067          	ret
    2e04:	00008067          	ret
    2e08:	020e2783          	lw	a5,32(t3)
    2e0c:	00178793          	addi	a5,a5,1
    2e10:	02fe2023          	sw	a5,32(t3)
    2e14:	00008067          	ret

00002e18 <emit.constprop.0>:
    2e18:	04058e13          	addi	t3,a1,64
    2e1c:	00058793          	mv	a5,a1
    2e20:	040e7893          	andi	a7,t3,64
    2e24:	00050813          	mv	a6,a0
    2e28:	00869593          	slli	a1,a3,0x8
    2e2c:	00861513          	slli	a0,a2,0x8
    2e30:	03f7f313          	andi	t1,a5,63
    2e34:	00088663          	beqz	a7,2e40 <emit.constprop.0+0x28>
    2e38:	04000693          	li	a3,64
    2e3c:	40668333          	sub	t1,a3,t1
    2e40:	000078b7          	lui	a7,0x7
    2e44:	bf088893          	addi	a7,a7,-1040 # 6bf0 <sine>
    2e48:	00131313          	slli	t1,t1,0x1
    2e4c:	00688333          	add	t1,a7,t1
    2e50:	080e7e13          	andi	t3,t3,128
    2e54:	00031603          	lh	a2,0(t1)
    2e58:	000e0463          	beqz	t3,2e60 <emit.constprop.0+0x48>
    2e5c:	40c00633          	neg	a2,a2
    2e60:	0407f693          	andi	a3,a5,64
    2e64:	02e60633          	mul	a2,a2,a4
    2e68:	03f7f313          	andi	t1,a5,63
    2e6c:	00068663          	beqz	a3,2e78 <emit.constprop.0+0x60>
    2e70:	04000693          	li	a3,64
    2e74:	40668333          	sub	t1,a3,t1
    2e78:	00131313          	slli	t1,t1,0x1
    2e7c:	006888b3          	add	a7,a7,t1
    2e80:	0807f793          	andi	a5,a5,128
    2e84:	00089683          	lh	a3,0(a7)
    2e88:	00078463          	beqz	a5,2e90 <emit.constprop.0+0x78>
    2e8c:	40d006b3          	neg	a3,a3
    2e90:	02e686b3          	mul	a3,a3,a4
    2e94:	0ff87813          	zext.b	a6,a6
    2e98:	00000793          	li	a5,0
    2e9c:	1e000713          	li	a4,480
    2ea0:	e3dff06f          	j	2cdc <game_spawn.constprop.0.isra.0>

00002ea4 <bsp_printf>:
    2ea4:	f9010113          	addi	sp,sp,-112
    2ea8:	05212023          	sw	s2,64(sp)
    2eac:	04112623          	sw	ra,76(sp)
    2eb0:	04812423          	sw	s0,72(sp)
    2eb4:	04912223          	sw	s1,68(sp)
    2eb8:	03312e23          	sw	s3,60(sp)
    2ebc:	03412c23          	sw	s4,56(sp)
    2ec0:	03512a23          	sw	s5,52(sp)
    2ec4:	00050913          	mv	s2,a0
    2ec8:	00054503          	lbu	a0,0(a0)
    2ecc:	06f12223          	sw	a5,100(sp)
    2ed0:	05410793          	addi	a5,sp,84
    2ed4:	04b12a23          	sw	a1,84(sp)
    2ed8:	04c12c23          	sw	a2,88(sp)
    2edc:	04d12e23          	sw	a3,92(sp)
    2ee0:	06e12023          	sw	a4,96(sp)
    2ee4:	07012423          	sw	a6,104(sp)
    2ee8:	07112623          	sw	a7,108(sp)
    2eec:	00f12623          	sw	a5,12(sp)
    2ef0:	04050263          	beqz	a0,2f34 <bsp_printf+0x90>
    2ef4:	00007a37          	lui	s4,0x7
    2ef8:	00000493          	li	s1,0
    2efc:	02500993          	li	s3,37
    2f00:	02000a93          	li	s5,32
    2f04:	b18a0a13          	addi	s4,s4,-1256 # 6b18 <_data+0x164>
    2f08:	f8010437          	lui	s0,0xf8010
    2f0c:	05350663          	beq	a0,s3,2f58 <bsp_printf+0xb4>
    2f10:	00442783          	lw	a5,4(s0) # f8010004 <__freertos_irq_stack_top+0xf7ff5c64>
    2f14:	0107d793          	srli	a5,a5,0x10
    2f18:	0ff7f793          	zext.b	a5,a5
    2f1c:	fe078ae3          	beqz	a5,2f10 <bsp_printf+0x6c>
    2f20:	00a42023          	sw	a0,0(s0)
    2f24:	00148493          	addi	s1,s1,1
    2f28:	009907b3          	add	a5,s2,s1
    2f2c:	0007c503          	lbu	a0,0(a5)
    2f30:	fc051ee3          	bnez	a0,2f0c <bsp_printf+0x68>
    2f34:	04c12083          	lw	ra,76(sp)
    2f38:	04812403          	lw	s0,72(sp)
    2f3c:	04412483          	lw	s1,68(sp)
    2f40:	04012903          	lw	s2,64(sp)
    2f44:	03c12983          	lw	s3,60(sp)
    2f48:	03812a03          	lw	s4,56(sp)
    2f4c:	03412a83          	lw	s5,52(sp)
    2f50:	07010113          	addi	sp,sp,112
    2f54:	00008067          	ret
    2f58:	00148493          	addi	s1,s1,1
    2f5c:	009907b3          	add	a5,s2,s1
    2f60:	0007c783          	lbu	a5,0(a5)
    2f64:	fc0780e3          	beqz	a5,2f24 <bsp_printf+0x80>
    2f68:	fa878793          	addi	a5,a5,-88
    2f6c:	0ff7f793          	zext.b	a5,a5
    2f70:	fefae4e3          	bltu	s5,a5,2f58 <bsp_printf+0xb4>
    2f74:	00279793          	slli	a5,a5,0x2
    2f78:	014787b3          	add	a5,a5,s4
    2f7c:	0007a783          	lw	a5,0(a5)
    2f80:	00078067          	jr	a5
    2f84:	00c12783          	lw	a5,12(sp)
    2f88:	000075b7          	lui	a1,0x7
    2f8c:	01c00693          	li	a3,28
    2f90:	0007a803          	lw	a6,0(a5)
    2f94:	00478793          	addi	a5,a5,4
    2f98:	00f12623          	sw	a5,12(sp)
    2f9c:	a0058593          	addi	a1,a1,-1536 # 6a00 <_data+0x4c>
    2fa0:	f8010737          	lui	a4,0xf8010
    2fa4:	ffc00513          	li	a0,-4
    2fa8:	00d857b3          	srl	a5,a6,a3
    2fac:	00f7f793          	andi	a5,a5,15
    2fb0:	00f587b3          	add	a5,a1,a5
    2fb4:	0007c603          	lbu	a2,0(a5)
    2fb8:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff5c64>
    2fbc:	0107d793          	srli	a5,a5,0x10
    2fc0:	0ff7f793          	zext.b	a5,a5
    2fc4:	fe078ae3          	beqz	a5,2fb8 <bsp_printf+0x114>
    2fc8:	00c72023          	sw	a2,0(a4)
    2fcc:	ffc68693          	addi	a3,a3,-4
    2fd0:	fca69ce3          	bne	a3,a0,2fa8 <bsp_printf+0x104>
    2fd4:	f51ff06f          	j	2f24 <bsp_printf+0x80>
    2fd8:	00c12783          	lw	a5,12(sp)
    2fdc:	0007a503          	lw	a0,0(a5)
    2fe0:	00478793          	addi	a5,a5,4
    2fe4:	00f12623          	sw	a5,12(sp)
    2fe8:	bdcfe0ef          	jal	ra,13c4 <_putchar_s>
    2fec:	f39ff06f          	j	2f24 <bsp_printf+0x80>
    2ff0:	00007537          	lui	a0,0x7
    2ff4:	9b450513          	addi	a0,a0,-1612 # 69b4 <_data>
    2ff8:	bccfe0ef          	jal	ra,13c4 <_putchar_s>
    2ffc:	f29ff06f          	j	2f24 <bsp_printf+0x80>
    3000:	00c12703          	lw	a4,12(sp)
    3004:	00072783          	lw	a5,0(a4)
    3008:	00470713          	addi	a4,a4,4
    300c:	00e12623          	sw	a4,12(sp)
    3010:	0c07ce63          	bltz	a5,30ec <bsp_printf+0x248>
    3014:	01010593          	addi	a1,sp,16
    3018:	00058713          	mv	a4,a1
    301c:	00a00613          	li	a2,10
    3020:	00079463          	bnez	a5,3028 <bsp_printf+0x184>
    3024:	0ab71063          	bne	a4,a1,30c4 <bsp_printf+0x220>
    3028:	02c7e6b3          	rem	a3,a5,a2
    302c:	00170713          	addi	a4,a4,1
    3030:	03068693          	addi	a3,a3,48
    3034:	02c7c7b3          	div	a5,a5,a2
    3038:	fed70fa3          	sb	a3,-1(a4)
    303c:	fe5ff06f          	j	3020 <bsp_printf+0x17c>
    3040:	00c12783          	lw	a5,12(sp)
    3044:	f8010737          	lui	a4,0xf8010
    3048:	0007a683          	lw	a3,0(a5)
    304c:	00478793          	addi	a5,a5,4
    3050:	00f12623          	sw	a5,12(sp)
    3054:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff5c64>
    3058:	0107d793          	srli	a5,a5,0x10
    305c:	0ff7f793          	zext.b	a5,a5
    3060:	fe078ae3          	beqz	a5,3054 <bsp_printf+0x1b0>
    3064:	0ff6f793          	zext.b	a5,a3
    3068:	00f72023          	sw	a5,0(a4)
    306c:	eb9ff06f          	j	2f24 <bsp_printf+0x80>
    3070:	00c12783          	lw	a5,12(sp)
    3074:	000075b7          	lui	a1,0x7
    3078:	01c00693          	li	a3,28
    307c:	0007a803          	lw	a6,0(a5)
    3080:	00478793          	addi	a5,a5,4
    3084:	00f12623          	sw	a5,12(sp)
    3088:	a1458593          	addi	a1,a1,-1516 # 6a14 <_data+0x60>
    308c:	f8010737          	lui	a4,0xf8010
    3090:	ffc00513          	li	a0,-4
    3094:	00d857b3          	srl	a5,a6,a3
    3098:	00f7f793          	andi	a5,a5,15
    309c:	00f587b3          	add	a5,a1,a5
    30a0:	0007c603          	lbu	a2,0(a5)
    30a4:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff5c64>
    30a8:	0107d793          	srli	a5,a5,0x10
    30ac:	0ff7f793          	zext.b	a5,a5
    30b0:	fe078ae3          	beqz	a5,30a4 <bsp_printf+0x200>
    30b4:	00c72023          	sw	a2,0(a4)
    30b8:	ffc68693          	addi	a3,a3,-4
    30bc:	fca69ce3          	bne	a3,a0,3094 <bsp_printf+0x1f0>
    30c0:	e65ff06f          	j	2f24 <bsp_printf+0x80>
    30c4:	f80106b7          	lui	a3,0xf8010
    30c8:	fff74603          	lbu	a2,-1(a4)
    30cc:	fff70713          	addi	a4,a4,-1
    30d0:	0046a783          	lw	a5,4(a3) # f8010004 <__freertos_irq_stack_top+0xf7ff5c64>
    30d4:	0107d793          	srli	a5,a5,0x10
    30d8:	0ff7f793          	zext.b	a5,a5
    30dc:	fe078ae3          	beqz	a5,30d0 <bsp_printf+0x22c>
    30e0:	00c6a023          	sw	a2,0(a3)
    30e4:	feb712e3          	bne	a4,a1,30c8 <bsp_printf+0x224>
    30e8:	e3dff06f          	j	2f24 <bsp_printf+0x80>
    30ec:	f80106b7          	lui	a3,0xf8010
    30f0:	0046a703          	lw	a4,4(a3) # f8010004 <__freertos_irq_stack_top+0xf7ff5c64>
    30f4:	01075713          	srli	a4,a4,0x10
    30f8:	0ff77713          	zext.b	a4,a4
    30fc:	fe070ae3          	beqz	a4,30f0 <bsp_printf+0x24c>
    3100:	02d00713          	li	a4,45
    3104:	00e6a023          	sw	a4,0(a3)
    3108:	40f007b3          	neg	a5,a5
    310c:	f09ff06f          	j	3014 <bsp_printf+0x170>

00003110 <stop>:
    3110:	00050593          	mv	a1,a0
    3114:	00007537          	lui	a0,0x7
    3118:	ff010113          	addi	sp,sp,-16
    311c:	a2850513          	addi	a0,a0,-1496 # 6a28 <_data+0x74>
    3120:	00112623          	sw	ra,12(sp)
    3124:	d81ff0ef          	jal	ra,2ea4 <bsp_printf>
    3128:	00000013          	nop
    312c:	00000013          	nop
    3130:	ff9ff06f          	j	3128 <stop+0x18>

00003134 <service_frame>:
    3134:	01452783          	lw	a5,20(a0)
    3138:	fb010113          	addi	sp,sp,-80
    313c:	04812423          	sw	s0,72(sp)
    3140:	04112623          	sw	ra,76(sp)
    3144:	04912223          	sw	s1,68(sp)
    3148:	05212023          	sw	s2,64(sp)
    314c:	03312e23          	sw	s3,60(sp)
    3150:	03412c23          	sw	s4,56(sp)
    3154:	03512a23          	sw	s5,52(sp)
    3158:	03612823          	sw	s6,48(sp)
    315c:	03712623          	sw	s7,44(sp)
    3160:	03812423          	sw	s8,40(sp)
    3164:	03912223          	sw	s9,36(sp)
    3168:	03a12023          	sw	s10,32(sp)
    316c:	01b12e23          	sw	s11,28(sp)
    3170:	00050413          	mv	s0,a0
    3174:	08078463          	beqz	a5,31fc <service_frame+0xc8>
    3178:	01052903          	lw	s2,16(a0)
    317c:	01852703          	lw	a4,24(a0)
    3180:	82818493          	addi	s1,gp,-2008 # 6f68 <slots>
    3184:	00391793          	slli	a5,s2,0x3
    3188:	00f486b3          	add	a3,s1,a5
    318c:	0006a683          	lw	a3,0(a3)
    3190:	24071863          	bnez	a4,33e0 <service_frame+0x2ac>
    3194:	02452603          	lw	a2,36(a0)
    3198:	00052703          	lw	a4,0(a0)
    319c:	00891993          	slli	s3,s2,0x8
    31a0:	4c060663          	beqz	a2,366c <service_frame+0x538>
    31a4:	00c72683          	lw	a3,12(a4)
    31a8:	013489b3          	add	s3,s1,s3
    31ac:	00f487b3          	add	a5,s1,a5
    31b0:	0016f693          	andi	a3,a3,1
    31b4:	0007a783          	lw	a5,0(a5)
    31b8:	0a89a603          	lw	a2,168(s3) # 2800a8 <__freertos_irq_stack_top+0x265d08>
    31bc:	0a09a583          	lw	a1,160(s3)
    31c0:	00442503          	lw	a0,4(s0)
    31c4:	0c069263          	bnez	a3,3288 <service_frame+0x154>
    31c8:	03872683          	lw	a3,56(a4)
    31cc:	02d79463          	bne	a5,a3,31f4 <service_frame+0xc0>
    31d0:	03872683          	lw	a3,56(a4)
    31d4:	40f686b3          	sub	a3,a3,a5
    31d8:	0a06c863          	bltz	a3,3288 <service_frame+0x154>
    31dc:	0ff0000f          	fence
    31e0:	08472683          	lw	a3,132(a4)
    31e4:	08072703          	lw	a4,128(a4)
    31e8:	04068c63          	beqz	a3,3240 <service_frame+0x10c>
    31ec:	40e78733          	sub	a4,a5,a4
    31f0:	04074863          	bltz	a4,3240 <service_frame+0x10c>
    31f4:	00b00513          	li	a0,11
    31f8:	f19ff0ef          	jal	ra,3110 <stop>
    31fc:	03452783          	lw	a5,52(a0)
    3200:	08079c63          	bnez	a5,3298 <service_frame+0x164>
    3204:	04c12083          	lw	ra,76(sp)
    3208:	04812403          	lw	s0,72(sp)
    320c:	04412483          	lw	s1,68(sp)
    3210:	04012903          	lw	s2,64(sp)
    3214:	03c12983          	lw	s3,60(sp)
    3218:	03812a03          	lw	s4,56(sp)
    321c:	03412a83          	lw	s5,52(sp)
    3220:	03012b03          	lw	s6,48(sp)
    3224:	02c12b83          	lw	s7,44(sp)
    3228:	02812c03          	lw	s8,40(sp)
    322c:	02412c83          	lw	s9,36(sp)
    3230:	02012d03          	lw	s10,32(sp)
    3234:	01c12d83          	lw	s11,28(sp)
    3238:	05010113          	addi	sp,sp,80
    323c:	00008067          	ret
    3240:	06452703          	lw	a4,100(a0)
    3244:	fae788e3          	beq	a5,a4,31f4 <service_frame+0xc0>
    3248:	00852703          	lw	a4,8(a0)
    324c:	00177693          	andi	a3,a4,1
    3250:	fa0682e3          	beqz	a3,31f4 <service_frame+0xc0>
    3254:	00277713          	andi	a4,a4,2
    3258:	02070863          	beqz	a4,3288 <service_frame+0x154>
    325c:	00259593          	slli	a1,a1,0x2
    3260:	0025d593          	srli	a1,a1,0x2
    3264:	01e61613          	slli	a2,a2,0x1e
    3268:	02f52823          	sw	a5,48(a0)
    326c:	00b66633          	or	a2,a2,a1
    3270:	02c52a23          	sw	a2,52(a0)
    3274:	0ff0000f          	fence
    3278:	00100793          	li	a5,1
    327c:	02f52c23          	sw	a5,56(a0)
    3280:	0ff0000f          	fence
    3284:	00f42c23          	sw	a5,24(s0)
    3288:	03442783          	lw	a5,52(s0)
    328c:	f6078ce3          	beqz	a5,3204 <service_frame+0xd0>
    3290:	01442783          	lw	a5,20(s0)
    3294:	f60798e3          	bnez	a5,3204 <service_frame+0xd0>
    3298:	00442783          	lw	a5,4(s0)
    329c:	03042a03          	lw	s4,48(s0)
    32a0:	00042603          	lw	a2,0(s0)
    32a4:	0087a703          	lw	a4,8(a5)
    32a8:	00177693          	andi	a3,a4,1
    32ac:	70068663          	beqz	a3,39b8 <service_frame+0x884>
    32b0:	00277713          	andi	a4,a4,2
    32b4:	f40708e3          	beqz	a4,3204 <service_frame+0xd0>
    32b8:	001a1993          	slli	s3,s4,0x1
    32bc:	0287a683          	lw	a3,40(a5)
    32c0:	01498733          	add	a4,s3,s4
    32c4:	82818493          	addi	s1,gp,-2008 # 6f68 <slots>
    32c8:	00471713          	slli	a4,a4,0x4
    32cc:	00e48933          	add	s2,s1,a4
    32d0:	36d92c23          	sw	a3,888(s2) # 500378 <__freertos_irq_stack_top+0x4e5fd8>
    32d4:	00c7a583          	lw	a1,12(a5)
    32d8:	36b92e23          	sw	a1,892(s2)
    32dc:	0107a583          	lw	a1,16(a5)
    32e0:	38b92023          	sw	a1,896(s2)
    32e4:	01c7a583          	lw	a1,28(a5)
    32e8:	38b92223          	sw	a1,900(s2)
    32ec:	02c7a783          	lw	a5,44(a5)
    32f0:	6cf6f463          	bgeu	a3,a5,39b8 <service_frame+0x884>
    32f4:	100005b7          	lui	a1,0x10000
    32f8:	6cf5e063          	bltu	a1,a5,39b8 <service_frame+0x884>
    32fc:	00c62583          	lw	a1,12(a2)
    3300:	0015f593          	andi	a1,a1,1
    3304:	f00590e3          	bnez	a1,3204 <service_frame+0xd0>
    3308:	04d62023          	sw	a3,64(a2)
    330c:	04f62223          	sw	a5,68(a2)
    3310:	0ff0000f          	fence
    3314:	00c62783          	lw	a5,12(a2)
    3318:	0017f793          	andi	a5,a5,1
    331c:	ee0794e3          	bnez	a5,3204 <service_frame+0xd0>
    3320:	37848c13          	addi	s8,s1,888
    3324:	00100d13          	li	s10,1
    3328:	00ec0c33          	add	s8,s8,a4
    332c:	07a62e23          	sw	s10,124(a2)
    3330:	0ff0000f          	fence
    3334:	00842503          	lw	a0,8(s0)
    3338:	2a048593          	addi	a1,s1,672
    333c:	f8b0c7b7          	lui	a5,0xf8b0c
    3340:	ff87ab83          	lw	s7,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1c58>
    3344:	eddfd0ef          	jal	ra,1220 <platform_snapshot>
    3348:	03042b03          	lw	s6,48(s0)
    334c:	00042a83          	lw	s5,0(s0)
    3350:	00810693          	addi	a3,sp,8
    3354:	003b1b13          	slli	s6,s6,0x3
    3358:	01648cb3          	add	s9,s1,s6
    335c:	000c8613          	mv	a2,s9
    3360:	000c0593          	mv	a1,s8
    3364:	000a8513          	mv	a0,s5
    3368:	dc1fd0ef          	jal	ra,1128 <validate>
    336c:	06051663          	bnez	a0,33d8 <service_frame+0x2a4>
    3370:	3a794783          	lbu	a5,935(s2)
    3374:	06079263          	bnez	a5,33d8 <service_frame+0x2a4>
    3378:	088aa683          	lw	a3,136(s5) # ff0088 <__freertos_irq_stack_top+0xfd5ce8>
    337c:	3a694703          	lbu	a4,934(s2)
    3380:	00800793          	li	a5,8
    3384:	40d787b3          	sub	a5,a5,a3
    3388:	50071263          	bnez	a4,388c <service_frame+0x758>
    338c:	04fd7663          	bgeu	s10,a5,33d8 <service_frame+0x2a4>
    3390:	014985b3          	add	a1,s3,s4
    3394:	00459593          	slli	a1,a1,0x4
    3398:	00b485b3          	add	a1,s1,a1
    339c:	3a45d783          	lhu	a5,932(a1) # 100003a4 <__freertos_irq_stack_top+0xffe6004>
    33a0:	3845a703          	lw	a4,900(a1)
    33a4:	3805a683          	lw	a3,896(a1)
    33a8:	37c5a603          	lw	a2,892(a1)
    33ac:	3785a583          	lw	a1,888(a1)
    33b0:	00c10813          	addi	a6,sp,12
    33b4:	000a8513          	mv	a0,s5
    33b8:	cb9fd0ef          	jal	ra,1070 <engine_fill_submit>
    33bc:	00051e63          	bnez	a0,33d8 <service_frame+0x2a4>
    33c0:	00810693          	addi	a3,sp,8
    33c4:	000c8613          	mv	a2,s9
    33c8:	000c0593          	mv	a1,s8
    33cc:	000a8513          	mv	a0,s5
    33d0:	d59fd0ef          	jal	ra,1128 <validate>
    33d4:	4c050063          	beqz	a0,3894 <service_frame+0x760>
    33d8:	01000513          	li	a0,16
    33dc:	d35ff0ef          	jal	ra,3110 <stop>
    33e0:	00452783          	lw	a5,4(a0)
    33e4:	05c7a703          	lw	a4,92(a5)
    33e8:	5c071c63          	bnez	a4,39c0 <service_frame+0x88c>
    33ec:	0607a703          	lw	a4,96(a5)
    33f0:	5c071863          	bnez	a4,39c0 <service_frame+0x88c>
    33f4:	0087a703          	lw	a4,8(a5)
    33f8:	02077713          	andi	a4,a4,32
    33fc:	e80706e3          	beqz	a4,3288 <service_frame+0x154>
    3400:	0447a703          	lw	a4,68(a5)
    3404:	e8d712e3          	bne	a4,a3,3288 <service_frame+0x154>
    3408:	0ff0000f          	fence
    340c:	0407a703          	lw	a4,64(a5)
    3410:	01052a03          	lw	s4,16(a0)
    3414:	0687ac03          	lw	s8,104(a5)
    3418:	0487a603          	lw	a2,72(a5)
    341c:	04c7a683          	lw	a3,76(a5)
    3420:	0507ab03          	lw	s6,80(a5)
    3424:	0547ab83          	lw	s7,84(a5)
    3428:	f8b0c7b7          	lui	a5,0xf8b0c
    342c:	02052583          	lw	a1,32(a0)
    3430:	ff87aa83          	lw	s5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1c58>
    3434:	00452703          	lw	a4,4(a0)
    3438:	008a1a13          	slli	s4,s4,0x8
    343c:	014487b3          	add	a5,s1,s4
    3440:	40ba8ab3          	sub	s5,s5,a1
    3444:	16c7ac23          	sw	a2,376(a5)
    3448:	0d57a823          	sw	s5,208(a5)
    344c:	16d7ae23          	sw	a3,380(a5)
    3450:	1967a023          	sw	s6,384(a5)
    3454:	1977a223          	sw	s7,388(a5)
    3458:	05872683          	lw	a3,88(a4)
    345c:	00c52503          	lw	a0,12(a0)
    3460:	0a07a903          	lw	s2,160(a5)
    3464:	0ed7a623          	sw	a3,236(a5)
    3468:	05c72683          	lw	a3,92(a4)
    346c:	3604a603          	lw	a2,864(s1)
    3470:	0a048593          	addi	a1,s1,160
    3474:	0ed7a823          	sw	a3,240(a5)
    3478:	06072703          	lw	a4,96(a4)
    347c:	3524a823          	sw	s2,848(s1)
    3480:	34d4ac23          	sw	a3,856(s1)
    3484:	0ee7aa23          	sw	a4,244(a5)
    3488:	34e4ae23          	sw	a4,860(s1)
    348c:	014589b3          	add	s3,a1,s4
    3490:	3a060e63          	beqz	a2,384c <service_frame+0x718>
    3494:	0fc7a783          	lw	a5,252(a5)
    3498:	3704a603          	lw	a2,880(s1)
    349c:	3744a683          	lw	a3,884(s1)
    34a0:	3644a703          	lw	a4,868(s1)
    34a4:	00c78633          	add	a2,a5,a2
    34a8:	00f637b3          	sltu	a5,a2,a5
    34ac:	00d786b3          	add	a3,a5,a3
    34b0:	00170c93          	addi	s9,a4,1
    34b4:	36c4a823          	sw	a2,880(s1)
    34b8:	36d4aa23          	sw	a3,884(s1)
    34bc:	3794a223          	sw	s9,868(s1)
    34c0:	0a0c0863          	beqz	s8,3570 <service_frame+0x43c>
    34c4:	3684ad03          	lw	s10,872(s1)
    34c8:	36c4a783          	lw	a5,876(s1)
    34cc:	41ab0d33          	sub	s10,s6,s10
    34d0:	01ab3733          	sltu	a4,s6,s10
    34d4:	40fb87b3          	sub	a5,s7,a5
    34d8:	40e78db3          	sub	s11,a5,a4
    34dc:	00e79463          	bne	a5,a4,34e4 <service_frame+0x3b0>
    34e0:	098d6863          	bltu	s10,s8,3570 <service_frame+0x43c>
    34e4:	00d667b3          	or	a5,a2,a3
    34e8:	08078463          	beqz	a5,3570 <service_frame+0x43c>
    34ec:	01f69793          	slli	a5,a3,0x1f
    34f0:	00165713          	srli	a4,a2,0x1
    34f4:	02ac85b3          	mul	a1,s9,a0
    34f8:	00e7e733          	or	a4,a5,a4
    34fc:	0016d813          	srli	a6,a3,0x1
    3500:	02acb7b3          	mulhu	a5,s9,a0
    3504:	00e58533          	add	a0,a1,a4
    3508:	00b535b3          	sltu	a1,a0,a1
    350c:	010787b3          	add	a5,a5,a6
    3510:	00f585b3          	add	a1,a1,a5
    3514:	371020ef          	jal	ra,6084 <__udivdi3>
    3518:	039c0733          	mul	a4,s8,s9
    351c:	01fd9693          	slli	a3,s11,0x1f
    3520:	001d5793          	srli	a5,s10,0x1
    3524:	00f6e7b3          	or	a5,a3,a5
    3528:	34a4a423          	sw	a0,840(s1)
    352c:	001dd593          	srli	a1,s11,0x1
    3530:	000d0613          	mv	a2,s10
    3534:	000d8693          	mv	a3,s11
    3538:	039c3c33          	mulhu	s8,s8,s9
    353c:	00f70533          	add	a0,a4,a5
    3540:	00e53733          	sltu	a4,a0,a4
    3544:	00bc05b3          	add	a1,s8,a1
    3548:	00b705b3          	add	a1,a4,a1
    354c:	339020ef          	jal	ra,6084 <__udivdi3>
    3550:	00000793          	li	a5,0
    3554:	00000813          	li	a6,0
    3558:	34a4a623          	sw	a0,844(s1)
    355c:	3764a423          	sw	s6,872(s1)
    3560:	3774a623          	sw	s7,876(s1)
    3564:	36f4a823          	sw	a5,880(s1)
    3568:	3704aa23          	sw	a6,884(s1)
    356c:	3604a223          	sw	zero,868(s1)
    3570:	014486b3          	add	a3,s1,s4
    3574:	0b86a603          	lw	a2,184(a3)
    3578:	0c46a783          	lw	a5,196(a3)
    357c:	0c86a703          	lw	a4,200(a3)
    3580:	0cc6a503          	lw	a0,204(a3)
    3584:	00f607b3          	add	a5,a2,a5
    3588:	00e78733          	add	a4,a5,a4
    358c:	00f735b3          	sltu	a1,a4,a5
    3590:	00c7b633          	sltu	a2,a5,a2
    3594:	00a708b3          	add	a7,a4,a0
    3598:	00c58633          	add	a2,a1,a2
    359c:	00e8b733          	sltu	a4,a7,a4
    35a0:	00c70733          	add	a4,a4,a2
    35a4:	0d86a583          	lw	a1,216(a3)
    35a8:	00100813          	li	a6,1
    35ac:	00071463          	bnez	a4,35b4 <service_frame+0x480>
    35b0:	0115b833          	sltu	a6,a1,a7
    35b4:	01448633          	add	a2,s1,s4
    35b8:	10062703          	lw	a4,256(a2)
    35bc:	10c62e03          	lw	t3,268(a2)
    35c0:	10862303          	lw	t1,264(a2)
    35c4:	11062883          	lw	a7,272(a2)
    35c8:	01c70733          	add	a4,a4,t3
    35cc:	00f5b7b3          	sltu	a5,a1,a5
    35d0:	00670733          	add	a4,a4,t1
    35d4:	0d06ae23          	sw	a6,220(a3)
    35d8:	0ef62023          	sw	a5,224(a2)
    35dc:	01170733          	add	a4,a4,a7
    35e0:	00155693          	srli	a3,a0,0x1
    35e4:	00e6f663          	bgeu	a3,a4,35f0 <service_frame+0x4bc>
    35e8:	0027e793          	ori	a5,a5,2
    35ec:	0ef62023          	sw	a5,224(a2)
    35f0:	00a5fa63          	bgeu	a1,a0,3604 <service_frame+0x4d0>
    35f4:	01448733          	add	a4,s1,s4
    35f8:	0e072783          	lw	a5,224(a4)
    35fc:	0047e793          	ori	a5,a5,4
    3600:	0ef72023          	sw	a5,224(a4)
    3604:	0155fa63          	bgeu	a1,s5,3618 <service_frame+0x4e4>
    3608:	01448733          	add	a4,s1,s4
    360c:	0e072783          	lw	a5,224(a4)
    3610:	0087e793          	ori	a5,a5,8
    3614:	0ef72023          	sw	a5,224(a4)
    3618:	fff90613          	addi	a2,s2,-1
    361c:	7ff67613          	andi	a2,a2,2047
    3620:	00861613          	slli	a2,a2,0x8
    3624:	00a00537          	lui	a0,0xa00
    3628:	41360633          	sub	a2,a2,s3
    362c:	04050713          	addi	a4,a0,64 # a00040 <__freertos_irq_stack_top+0x9e5ca0>
    3630:	00098793          	mv	a5,s3
    3634:	10098593          	addi	a1,s3,256
    3638:	00e60633          	add	a2,a2,a4
    363c:	0007a683          	lw	a3,0(a5)
    3640:	00f60733          	add	a4,a2,a5
    3644:	00478793          	addi	a5,a5,4
    3648:	00d72023          	sw	a3,0(a4)
    364c:	fef598e3          	bne	a1,a5,363c <service_frame+0x508>
    3650:	0330000f          	fence	rw,rw
    3654:	01448a33          	add	s4,s1,s4
    3658:	0a0a2783          	lw	a5,160(s4)
    365c:	00f52623          	sw	a5,12(a0)
    3660:	00042a23          	sw	zero,20(s0)
    3664:	00042c23          	sw	zero,24(s0)
    3668:	c21ff06f          	j	3288 <service_frame+0x154>
    366c:	03872783          	lw	a5,56(a4)
    3670:	40d787b3          	sub	a5,a5,a3
    3674:	b807c8e3          	bltz	a5,3204 <service_frame+0xd0>
    3678:	0ff0000f          	fence
    367c:	08472783          	lw	a5,132(a4)
    3680:	08072703          	lw	a4,128(a4)
    3684:	1a079c63          	bnez	a5,383c <service_frame+0x708>
    3688:	02442783          	lw	a5,36(s0)
    368c:	01042903          	lw	s2,16(s0)
    3690:	32079c63          	bnez	a5,39c8 <service_frame+0x894>
    3694:	f8b0c7b7          	lui	a5,0xf8b0c
    3698:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1c58>
    369c:	00842503          	lw	a0,8(s0)
    36a0:	01048593          	addi	a1,s1,16
    36a4:	02f42023          	sw	a5,32(s0)
    36a8:	b79fd0ef          	jal	ra,1220 <platform_snapshot>
    36ac:	02042a83          	lw	s5,32(s0)
    36b0:	01c42a03          	lw	s4,28(s0)
    36b4:	00891993          	slli	s3,s2,0x8
    36b8:	013487b3          	add	a5,s1,s3
    36bc:	414a8933          	sub	s2,s5,s4
    36c0:	0a048513          	addi	a0,s1,160
    36c4:	05898693          	addi	a3,s3,88
    36c8:	0d27a623          	sw	s2,204(a5)
    36cc:	2b048613          	addi	a2,s1,688
    36d0:	02048793          	addi	a5,s1,32
    36d4:	00d506b3          	add	a3,a0,a3
    36d8:	0007a703          	lw	a4,0(a5)
    36dc:	00062583          	lw	a1,0(a2)
    36e0:	00478793          	addi	a5,a5,4
    36e4:	00460613          	addi	a2,a2,4
    36e8:	40b70733          	sub	a4,a4,a1
    36ec:	00e6a023          	sw	a4,0(a3)
    36f0:	00468693          	addi	a3,a3,4
    36f4:	fef512e3          	bne	a0,a5,36d8 <service_frame+0x5a4>
    36f8:	013487b3          	add	a5,s1,s3
    36fc:	0b47ab03          	lw	s6,180(a5)
    3700:	0d47ab83          	lw	s7,212(a5)
    3704:	000b0613          	mv	a2,s6
    3708:	120b0663          	beqz	s6,3834 <service_frame+0x700>
    370c:	00891793          	slli	a5,s2,0x8
    3710:	00c78533          	add	a0,a5,a2
    3714:	00f537b3          	sltu	a5,a0,a5
    3718:	01895713          	srli	a4,s2,0x18
    371c:	00153593          	seqz	a1,a0
    3720:	00e787b3          	add	a5,a5,a4
    3724:	00000693          	li	a3,0
    3728:	fff50513          	addi	a0,a0,-1
    372c:	40b785b3          	sub	a1,a5,a1
    3730:	155020ef          	jal	ra,6084 <__udivdi3>
    3734:	00058463          	beqz	a1,373c <service_frame+0x608>
    3738:	fff00513          	li	a0,-1
    373c:	3304a683          	lw	a3,816(s1)
    3740:	0c068e63          	beqz	a3,381c <service_frame+0x6e8>
    3744:	3344a603          	lw	a2,820(s1)
    3748:	fff00813          	li	a6,-1
    374c:	00361593          	slli	a1,a2,0x3
    3750:	40c58733          	sub	a4,a1,a2
    3754:	00a707b3          	add	a5,a4,a0
    3758:	00e5b5b3          	sltu	a1,a1,a4
    375c:	01d65613          	srli	a2,a2,0x1d
    3760:	00e7b733          	sltu	a4,a5,a4
    3764:	40b60633          	sub	a2,a2,a1
    3768:	00c70733          	add	a4,a4,a2
    376c:	01d71713          	slli	a4,a4,0x1d
    3770:	0037d793          	srli	a5,a5,0x3
    3774:	00f767b3          	or	a5,a4,a5
    3778:	32f4aa23          	sw	a5,820(s1)
    377c:	050b8663          	beq	s7,a6,37c8 <service_frame+0x694>
    3780:	33c4a783          	lw	a5,828(s1)
    3784:	00379613          	slli	a2,a5,0x3
    3788:	40f60733          	sub	a4,a2,a5
    378c:	00e63633          	sltu	a2,a2,a4
    3790:	01d7d793          	srli	a5,a5,0x1d
    3794:	40c78633          	sub	a2,a5,a2
    3798:	1f2bfc63          	bgeu	s7,s2,3990 <service_frame+0x85c>
    379c:	41790933          	sub	s2,s2,s7
    37a0:	00e90733          	add	a4,s2,a4
    37a4:	3404a583          	lw	a1,832(s1)
    37a8:	012737b3          	sltu	a5,a4,s2
    37ac:	00c787b3          	add	a5,a5,a2
    37b0:	01d79793          	slli	a5,a5,0x1d
    37b4:	00375713          	srli	a4,a4,0x3
    37b8:	00e7e733          	or	a4,a5,a4
    37bc:	00158793          	addi	a5,a1,1
    37c0:	32e4ae23          	sw	a4,828(s1)
    37c4:	34f4a023          	sw	a5,832(s1)
    37c8:	fff00793          	li	a5,-1
    37cc:	04f69e63          	bne	a3,a5,3828 <service_frame+0x6f4>
    37d0:	01042683          	lw	a3,16(s0)
    37d4:	00042703          	lw	a4,0(s0)
    37d8:	00369793          	slli	a5,a3,0x3
    37dc:	00f486b3          	add	a3,s1,a5
    37e0:	0046a583          	lw	a1,4(a3)
    37e4:	0006a603          	lw	a2,0(a3)
    37e8:	08058a63          	beqz	a1,387c <service_frame+0x748>
    37ec:	03872583          	lw	a1,56(a4)
    37f0:	40c585b3          	sub	a1,a1,a2
    37f4:	0205c063          	bltz	a1,3814 <service_frame+0x6e0>
    37f8:	0ff0000f          	fence
    37fc:	08472583          	lw	a1,132(a4)
    3800:	08072703          	lw	a4,128(a4)
    3804:	04058e63          	beqz	a1,3860 <service_frame+0x72c>
    3808:	40e60633          	sub	a2,a2,a4
    380c:	04064a63          	bltz	a2,3860 <service_frame+0x72c>
    3810:	0006a223          	sw	zero,4(a3)
    3814:	00a00513          	li	a0,10
    3818:	8f9ff0ef          	jal	ra,3110 <stop>
    381c:	32a4aa23          	sw	a0,820(s1)
    3820:	3204ac23          	sw	zero,824(s1)
    3824:	3204ae23          	sw	zero,828(s1)
    3828:	00168693          	addi	a3,a3,1
    382c:	32d4a823          	sw	a3,816(s1)
    3830:	fa1ff06f          	j	37d0 <service_frame+0x69c>
    3834:	00100613          	li	a2,1
    3838:	ed5ff06f          	j	370c <service_frame+0x5d8>
    383c:	40e686b3          	sub	a3,a3,a4
    3840:	e406c4e3          	bltz	a3,3688 <service_frame+0x554>
    3844:	00900513          	li	a0,9
    3848:	8c9ff0ef          	jal	ra,3110 <stop>
    384c:	00100793          	li	a5,1
    3850:	36f4a023          	sw	a5,864(s1)
    3854:	3764a423          	sw	s6,872(s1)
    3858:	3774a623          	sw	s7,876(s1)
    385c:	d15ff06f          	j	3570 <service_frame+0x43c>
    3860:	01042683          	lw	a3,16(s0)
    3864:	00f487b3          	add	a5,s1,a5
    3868:	01348733          	add	a4,s1,s3
    386c:	0b472b03          	lw	s6,180(a4)
    3870:	00042703          	lw	a4,0(s0)
    3874:	0007a223          	sw	zero,4(a5)
    3878:	00369793          	slli	a5,a3,0x3
    387c:	00100693          	li	a3,1
    3880:	02d42223          	sw	a3,36(s0)
    3884:	03642423          	sw	s6,40(s0)
    3888:	91dff06f          	j	31a4 <service_frame+0x70>
    388c:	b2079ae3          	bnez	a5,33c0 <service_frame+0x28c>
    3890:	b49ff06f          	j	33d8 <service_frame+0x2a4>
    3894:	088aa703          	lw	a4,136(s5)
    3898:	00800793          	li	a5,8
    389c:	b2f70ee3          	beq	a4,a5,33d8 <service_frame+0x2a4>
    38a0:	014987b3          	add	a5,s3,s4
    38a4:	00479793          	slli	a5,a5,0x4
    38a8:	00f487b3          	add	a5,s1,a5
    38ac:	3a67c703          	lbu	a4,934(a5)
    38b0:	00e03733          	snez	a4,a4
    38b4:	00570713          	addi	a4,a4,5
    38b8:	00eaa823          	sw	a4,16(s5)
    38bc:	3787a703          	lw	a4,888(a5)
    38c0:	00eaac23          	sw	a4,24(s5)
    38c4:	3847a703          	lw	a4,900(a5)
    38c8:	02eaa423          	sw	a4,40(s5)
    38cc:	37c7a703          	lw	a4,892(a5)
    38d0:	04eaa823          	sw	a4,80(s5)
    38d4:	3807a703          	lw	a4,896(a5)
    38d8:	04eaaa23          	sw	a4,84(s5)
    38dc:	3a47d703          	lhu	a4,932(a5)
    38e0:	02eaa623          	sw	a4,44(s5)
    38e4:	3887a703          	lw	a4,904(a5)
    38e8:	08eaa623          	sw	a4,140(s5)
    38ec:	38c7a703          	lw	a4,908(a5)
    38f0:	08eaa823          	sw	a4,144(s5)
    38f4:	3907a703          	lw	a4,912(a5)
    38f8:	08eaaa23          	sw	a4,148(s5)
    38fc:	3947a703          	lw	a4,916(a5)
    3900:	08eaac23          	sw	a4,152(s5)
    3904:	3987a703          	lw	a4,920(a5)
    3908:	08eaae23          	sw	a4,156(s5)
    390c:	39c7a703          	lw	a4,924(a5)
    3910:	0aeaa023          	sw	a4,160(s5)
    3914:	3a07a703          	lw	a4,928(a5)
    3918:	0aeaa223          	sw	a4,164(s5)
    391c:	3a77c783          	lbu	a5,935(a5)
    3920:	0cfaa623          	sw	a5,204(s5)
    3924:	0ff0000f          	fence
    3928:	00100713          	li	a4,1
    392c:	02eaa823          	sw	a4,48(s5)
    3930:	0ff0000f          	fence
    3934:	034aa783          	lw	a5,52(s5)
    3938:	01648b33          	add	s6,s1,s6
    393c:	03042583          	lw	a1,48(s0)
    3940:	00f12423          	sw	a5,8(sp)
    3944:	00fb2023          	sw	a5,0(s6)
    3948:	00eb2223          	sw	a4,4(s6)
    394c:	f8b0c637          	lui	a2,0xf8b0c
    3950:	ff862683          	lw	a3,-8(a2) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1c58>
    3954:	02c42783          	lw	a5,44(s0)
    3958:	00859513          	slli	a0,a1,0x8
    395c:	00a484b3          	add	s1,s1,a0
    3960:	417686b3          	sub	a3,a3,s7
    3964:	0cd4a423          	sw	a3,200(s1)
    3968:	00178793          	addi	a5,a5,1
    396c:	02f42623          	sw	a5,44(s0)
    3970:	0af4a023          	sw	a5,160(s1)
    3974:	00b42823          	sw	a1,16(s0)
    3978:	00e42a23          	sw	a4,20(s0)
    397c:	02042a23          	sw	zero,52(s0)
    3980:	02042223          	sw	zero,36(s0)
    3984:	ff862783          	lw	a5,-8(a2)
    3988:	00f42e23          	sw	a5,28(s0)
    398c:	879ff06f          	j	3204 <service_frame+0xd0>
    3990:	415b87b3          	sub	a5,s7,s5
    3994:	014787b3          	add	a5,a5,s4
    3998:	00e78733          	add	a4,a5,a4
    399c:	00f737b3          	sltu	a5,a4,a5
    39a0:	00c787b3          	add	a5,a5,a2
    39a4:	01d79793          	slli	a5,a5,0x1d
    39a8:	00375713          	srli	a4,a4,0x3
    39ac:	00e7e733          	or	a4,a5,a4
    39b0:	32e4ae23          	sw	a4,828(s1)
    39b4:	e15ff06f          	j	37c8 <service_frame+0x694>
    39b8:	00f00513          	li	a0,15
    39bc:	f54ff0ef          	jal	ra,3110 <stop>
    39c0:	00c00513          	li	a0,12
    39c4:	f4cff0ef          	jal	ra,3110 <stop>
    39c8:	00042703          	lw	a4,0(s0)
    39cc:	00891993          	slli	s3,s2,0x8
    39d0:	00391793          	slli	a5,s2,0x3
    39d4:	fd0ff06f          	j	31a4 <service_frame+0x70>

000039d8 <engine_tiles_finish.constprop.0>:
    39d8:	fd010113          	addi	sp,sp,-48
    39dc:	02112623          	sw	ra,44(sp)
    39e0:	02812423          	sw	s0,40(sp)
    39e4:	02912223          	sw	s1,36(sp)
    39e8:	03212023          	sw	s2,32(sp)
    39ec:	01312e23          	sw	s3,28(sp)
    39f0:	01412c23          	sw	s4,24(sp)
    39f4:	01512a23          	sw	s5,20(sp)
    39f8:	01612823          	sw	s6,16(sp)
    39fc:	01712623          	sw	s7,12(sp)
    3a00:	01812423          	sw	s8,8(sp)
    3a04:	01912223          	sw	s9,4(sp)
    3a08:	01a12023          	sw	s10,0(sp)
    3a0c:	0005a023          	sw	zero,0(a1)
    3a10:	00062023          	sw	zero,0(a2)
    3a14:	18050263          	beqz	a0,3b98 <engine_tiles_finish.constprop.0+0x1c0>
    3a18:	04052983          	lw	s3,64(a0)
    3a1c:	00050a13          	mv	s4,a0
    3a20:	12099e63          	bnez	s3,3b5c <engine_tiles_finish.constprop.0+0x184>
    3a24:	02452b03          	lw	s6,36(a0)
    3a28:	00058913          	mv	s2,a1
    3a2c:	00060493          	mv	s1,a2
    3a30:	00068413          	mv	s0,a3
    3a34:	040b0c63          	beqz	s6,3a8c <engine_tiles_finish.constprop.0+0xb4>
    3a38:	00000b13          	li	s6,0
    3a3c:	00000a93          	li	s5,0
    3a40:	01f00b93          	li	s7,31
    3a44:	00ca2783          	lw	a5,12(s4)
    3a48:	002a9693          	slli	a3,s5,0x2
    3a4c:	004a2703          	lw	a4,4(s4)
    3a50:	00d787b3          	add	a5,a5,a3
    3a54:	0007a683          	lw	a3,0(a5)
    3a58:	003a9613          	slli	a2,s5,0x3
    3a5c:	00c70733          	add	a4,a4,a2
    3a60:	01672023          	sw	s6,0(a4)
    3a64:	00d72223          	sw	a3,4(a4)
    3a68:	0167a023          	sw	s6,0(a5)
    3a6c:	01faf793          	andi	a5,s5,31
    3a70:	00db0b33          	add	s6,s6,a3
    3a74:	001a8a93          	addi	s5,s5,1
    3a78:	01779663          	bne	a5,s7,3a84 <engine_tiles_finish.constprop.0+0xac>
    3a7c:	00040513          	mv	a0,s0
    3a80:	eb4ff0ef          	jal	ra,3134 <service_frame>
    3a84:	024a2783          	lw	a5,36(s4)
    3a88:	fafaeee3          	bltu	s5,a5,3a44 <engine_tiles_finish.constprop.0+0x6c>
    3a8c:	030a2783          	lw	a5,48(s4)
    3a90:	0c078063          	beqz	a5,3b50 <engine_tiles_finish.constprop.0+0x178>
    3a94:	00010cb7          	lui	s9,0x10
    3a98:	00000b93          	li	s7,0
    3a9c:	00000a93          	li	s5,0
    3aa0:	fff00d13          	li	s10,-1
    3aa4:	fffc8c93          	addi	s9,s9,-1 # ffff <game_runtime.c.2bdd49bd+0x63d4>
    3aa8:	01f00c13          	li	s8,31
    3aac:	0240006f          	j	3ad0 <engine_tiles_finish.constprop.0+0xf8>
    3ab0:	01faf793          	andi	a5,s5,31
    3ab4:	01879663          	bne	a5,s8,3ac0 <engine_tiles_finish.constprop.0+0xe8>
    3ab8:	00040513          	mv	a0,s0
    3abc:	e78ff0ef          	jal	ra,3134 <service_frame>
    3ac0:	030a2783          	lw	a5,48(s4)
    3ac4:	001a8a93          	addi	s5,s5,1
    3ac8:	008b8b93          	addi	s7,s7,8 # ff0008 <__freertos_irq_stack_top+0xfd5c68>
    3acc:	08faf263          	bgeu	s5,a5,3b50 <engine_tiles_finish.constprop.0+0x178>
    3ad0:	010a2783          	lw	a5,16(s4)
    3ad4:	017787b3          	add	a5,a5,s7
    3ad8:	0007a503          	lw	a0,0(a5)
    3adc:	fda50ae3          	beq	a0,s10,3ab0 <engine_tiles_finish.constprop.0+0xd8>
    3ae0:	0047ae03          	lw	t3,4(a5)
    3ae4:	01957333          	and	t1,a0,s9
    3ae8:	01055513          	srli	a0,a0,0x10
    3aec:	019e75b3          	and	a1,t3,s9
    3af0:	010e5e13          	srli	t3,t3,0x10
    3af4:	fabe6ee3          	bltu	t3,a1,3ab0 <engine_tiles_finish.constprop.0+0xd8>
    3af8:	04656463          	bltu	a0,t1,3b40 <engine_tiles_finish.constprop.0+0x168>
    3afc:	008a2883          	lw	a7,8(s4)
    3b00:	00ca2803          	lw	a6,12(s4)
    3b04:	00030693          	mv	a3,t1
    3b08:	020a2783          	lw	a5,32(s4)
    3b0c:	00068613          	mv	a2,a3
    3b10:	02f587b3          	mul	a5,a1,a5
    3b14:	00d787b3          	add	a5,a5,a3
    3b18:	00279793          	slli	a5,a5,0x2
    3b1c:	00f807b3          	add	a5,a6,a5
    3b20:	0007a703          	lw	a4,0(a5)
    3b24:	00168693          	addi	a3,a3,1
    3b28:	00170e93          	addi	t4,a4,1
    3b2c:	00271713          	slli	a4,a4,0x2
    3b30:	01d7a023          	sw	t4,0(a5)
    3b34:	00e88733          	add	a4,a7,a4
    3b38:	01572023          	sw	s5,0(a4)
    3b3c:	fcc516e3          	bne	a0,a2,3b08 <engine_tiles_finish.constprop.0+0x130>
    3b40:	00158793          	addi	a5,a1,1
    3b44:	f7c586e3          	beq	a1,t3,3ab0 <engine_tiles_finish.constprop.0+0xd8>
    3b48:	00078593          	mv	a1,a5
    3b4c:	fadff06f          	j	3af8 <engine_tiles_finish.constprop.0+0x120>
    3b50:	01692023          	sw	s6,0(s2)
    3b54:	03ca2783          	lw	a5,60(s4)
    3b58:	00f4a023          	sw	a5,0(s1)
    3b5c:	02c12083          	lw	ra,44(sp)
    3b60:	02812403          	lw	s0,40(sp)
    3b64:	02412483          	lw	s1,36(sp)
    3b68:	02012903          	lw	s2,32(sp)
    3b6c:	01812a03          	lw	s4,24(sp)
    3b70:	01412a83          	lw	s5,20(sp)
    3b74:	01012b03          	lw	s6,16(sp)
    3b78:	00c12b83          	lw	s7,12(sp)
    3b7c:	00812c03          	lw	s8,8(sp)
    3b80:	00412c83          	lw	s9,4(sp)
    3b84:	00012d03          	lw	s10,0(sp)
    3b88:	00098513          	mv	a0,s3
    3b8c:	01c12983          	lw	s3,28(sp)
    3b90:	03010113          	addi	sp,sp,48
    3b94:	00008067          	ret
    3b98:	ffe00993          	li	s3,-2
    3b9c:	fc1ff06f          	j	3b5c <engine_tiles_finish.constprop.0+0x184>

00003ba0 <game_run.constprop.0>:
    3ba0:	e6010113          	addi	sp,sp,-416
    3ba4:	f80107b7          	lui	a5,0xf8010
    3ba8:	18112e23          	sw	ra,412(sp)
    3bac:	18812c23          	sw	s0,408(sp)
    3bb0:	18912a23          	sw	s1,404(sp)
    3bb4:	19212823          	sw	s2,400(sp)
    3bb8:	19312623          	sw	s3,396(sp)
    3bbc:	19412423          	sw	s4,392(sp)
    3bc0:	19512223          	sw	s5,388(sp)
    3bc4:	19612023          	sw	s6,384(sp)
    3bc8:	17712e23          	sw	s7,380(sp)
    3bcc:	17812c23          	sw	s8,376(sp)
    3bd0:	17912a23          	sw	s9,372(sp)
    3bd4:	17a12823          	sw	s10,368(sp)
    3bd8:	17b12623          	sw	s11,364(sp)
    3bdc:	0ab00713          	li	a4,171
    3be0:	00e7a423          	sw	a4,8(a5) # f8010008 <__freertos_irq_stack_top+0xf7ff5c68>
    3be4:	00700713          	li	a4,7
    3be8:	00e7a623          	sw	a4,12(a5)
    3bec:	f81027b7          	lui	a5,0xf8102
    3bf0:	0007a683          	lw	a3,0(a5) # f8102000 <__freertos_irq_stack_top+0xf80e7c60>
    3bf4:	504c4737          	lui	a4,0x504c4
    3bf8:	15470713          	addi	a4,a4,340 # 504c4154 <__freertos_irq_stack_top+0x504a9db4>
    3bfc:	30e69463          	bne	a3,a4,3f04 <game_run.constprop.0+0x364>
    3c00:	0047a683          	lw	a3,4(a5)
    3c04:	00010737          	lui	a4,0x10
    3c08:	00170713          	addi	a4,a4,1 # 10001 <game_runtime.c.2bdd49bd+0x63d6>
    3c0c:	2ee69c63          	bne	a3,a4,3f04 <game_run.constprop.0+0x364>
    3c10:	0487a683          	lw	a3,72(a5)
    3c14:	00005737          	lui	a4,0x5
    3c18:	2ee69663          	bne	a3,a4,3f04 <game_run.constprop.0+0x364>
    3c1c:	0087ad83          	lw	s11,8(a5)
    3c20:	2e0d8663          	beqz	s11,3f0c <game_run.constprop.0+0x36c>
    3c24:	00007537          	lui	a0,0x7
    3c28:	04000793          	li	a5,64
    3c2c:	00100713          	li	a4,1
    3c30:	20000693          	li	a3,512
    3c34:	00012223          	sw	zero,4(sp)
    3c38:	00012023          	sw	zero,0(sp)
    3c3c:	00300893          	li	a7,3
    3c40:	00100813          	li	a6,1
    3c44:	00000613          	li	a2,0
    3c48:	00000593          	li	a1,0
    3c4c:	a4050513          	addi	a0,a0,-1472 # 6a40 <_data+0x8c>
    3c50:	a54ff0ef          	jal	ra,2ea4 <bsp_printf>
    3c54:	000077b7          	lui	a5,0x7
    3c58:	00012737          	lui	a4,0x12
    3c5c:	34c78693          	addi	a3,a5,844 # 734c <game>
    3c60:	04870713          	addi	a4,a4,72 # 12048 <game_runtime.c.2bdd49bd+0x841d>
    3c64:	00e68733          	add	a4,a3,a4
    3c68:	34c78793          	addi	a5,a5,844
    3c6c:	0007a023          	sw	zero,0(a5)
    3c70:	00478793          	addi	a5,a5,4
    3c74:	fef71ce3          	bne	a4,a5,3c6c <game_run.constprop.0+0xcc>
    3c78:	000195b7          	lui	a1,0x19
    3c7c:	01353737          	lui	a4,0x1353
    3c80:	83970713          	addi	a4,a4,-1991 # 1352839 <__freertos_irq_stack_top+0x1338499>
    3c84:	34c58513          	addi	a0,a1,844 # 1934c <game_runtime.c.2bdd49bd+0xf721>
    3c88:	00e52023          	sw	a4,0(a0)
    3c8c:	00e52223          	sw	a4,4(a0)
    3c90:	00001737          	lui	a4,0x1
    3c94:	80070713          	addi	a4,a4,-2048 # 800 <CUSTOM2+0x7a5>
    3c98:	00012637          	lui	a2,0x12
    3c9c:	000187b7          	lui	a5,0x18
    3ca0:	34c58593          	addi	a1,a1,844
    3ca4:	02e59b23          	sh	a4,54(a1)
    3ca8:	00c686b3          	add	a3,a3,a2
    3cac:	34c78793          	addi	a5,a5,844 # 1834c <game_runtime.c.2bdd49bd+0xe721>
    3cb0:	7ff00713          	li	a4,2047
    3cb4:	00e79023          	sh	a4,0(a5)
    3cb8:	00278793          	addi	a5,a5,2
    3cbc:	fff70713          	addi	a4,a4,-1
    3cc0:	fed79ae3          	bne	a5,a3,3cb4 <game_run.constprop.0+0x114>
    3cc4:	00019737          	lui	a4,0x19
    3cc8:	34c70693          	addi	a3,a4,844 # 1934c <game_runtime.c.2bdd49bd+0xf721>
    3ccc:	0001e7b7          	lui	a5,0x1e
    3cd0:	02f6a623          	sw	a5,44(a3)
    3cd4:	000247b7          	lui	a5,0x24
    3cd8:	02f6a823          	sw	a5,48(a3)
    3cdc:	30300793          	li	a5,771
    3ce0:	04f69023          	sh	a5,64(a3)
    3ce4:	02800793          	li	a5,40
    3ce8:	02f69e23          	sh	a5,60(a3)
    3cec:	00007537          	lui	a0,0x7
    3cf0:	3e800793          	li	a5,1000
    3cf4:	34c70713          	addi	a4,a4,844
    3cf8:	00100613          	li	a2,1
    3cfc:	3e800593          	li	a1,1000
    3d00:	aa850513          	addi	a0,a0,-1368 # 6aa8 <_data+0xf4>
    3d04:	04f69223          	sh	a5,68(a3)
    3d08:	00100793          	li	a5,1
    3d0c:	04f70323          	sb	a5,70(a4)
    3d10:	994ff0ef          	jal	ra,2ea4 <bsp_printf>
    3d14:	82818713          	addi	a4,gp,-2008 # 6f68 <slots>
    3d18:	009007b7          	lui	a5,0x900
    3d1c:	3cf72c23          	sw	a5,984(a4)
    3d20:	009107b7          	lui	a5,0x910
    3d24:	3cf72e23          	sw	a5,988(a4)
    3d28:	ba018893          	addi	a7,gp,-1120 # 72e0 <scenes>
    3d2c:	81018793          	addi	a5,gp,-2032 # 6f50 <colors.0>
    3d30:	04f12823          	sw	a5,80(sp)
    3d34:	000037b7          	lui	a5,0x3
    3d38:	d0078793          	addi	a5,a5,-768 # 2d00 <game_spawn.constprop.0.isra.0+0x24>
    3d3c:	04f12a23          	sw	a5,84(sp)
    3d40:	000077b7          	lui	a5,0x7
    3d44:	b9c78793          	addi	a5,a5,-1124 # 6b9c <_data+0x1e8>
    3d48:	04f12423          	sw	a5,72(sp)
    3d4c:	000077b7          	lui	a5,0x7
    3d50:	00810e37          	lui	t3,0x810
    3d54:	bf078793          	addi	a5,a5,-1040 # 6bf0 <sine>
    3d58:	04e12623          	sw	a4,76(sp)
    3d5c:	3e072023          	sw	zero,992(a4)
    3d60:	00000513          	li	a0,0
    3d64:	01400c13          	li	s8,20
    3d68:	00900d13          	li	s10,9
    3d6c:	02f12423          	sw	a5,40(sp)
    3d70:	000d8593          	mv	a1,s11
    3d74:	000e0613          	mv	a2,t3
    3d78:	05012783          	lw	a5,80(sp)
    3d7c:	00000d93          	li	s11,0
    3d80:	00088493          	mv	s1,a7
    3d84:	02f12623          	sw	a5,44(sp)
    3d88:	00050893          	mv	a7,a0
    3d8c:	00060793          	mv	a5,a2
    3d90:	ff700e13          	li	t3,-9
    3d94:	fea00713          	li	a4,-22
    3d98:	ffe00b13          	li	s6,-2
    3d9c:	00000f93          	li	t6,0
    3da0:	02f00b93          	li	s7,47
    3da4:	00058913          	mv	s2,a1
    3da8:	00060513          	mv	a0,a2
    3dac:	240d8063          	beqz	s11,3fec <game_run.constprop.0+0x44c>
    3db0:	01300693          	li	a3,19
    3db4:	44dd8c63          	beq	s11,a3,420c <game_run.constprop.0+0x66c>
    3db8:	6d8d8463          	beq	s11,s8,4480 <game_run.constprop.0+0x8e0>
    3dbc:	00100693          	li	a3,1
    3dc0:	72dd8063          	beq	s11,a3,44e0 <game_run.constprop.0+0x940>
    3dc4:	00600693          	li	a3,6
    3dc8:	44dd9a63          	bne	s11,a3,421c <game_run.constprop.0+0x67c>
    3dcc:	ffd00813          	li	a6,-3
    3dd0:	01800c93          	li	s9,24
    3dd4:	00800313          	li	t1,8
    3dd8:	00131693          	slli	a3,t1,0x1
    3ddc:	00f68693          	addi	a3,a3,15
    3de0:	ff06fa93          	andi	s5,a3,-16
    3de4:	039a85b3          	mul	a1,s5,s9
    3de8:	07f58593          	addi	a1,a1,127
    3dec:	f805f593          	andi	a1,a1,-128
    3df0:	01f586b3          	add	a3,a1,t6
    3df4:	0000c637          	lui	a2,0xc
    3df8:	46d66a63          	bltu	a2,a3,426c <game_run.constprop.0+0x6cc>
    3dfc:	00010637          	lui	a2,0x10
    3e00:	fff60613          	addi	a2,a2,-1 # ffff <game_runtime.c.2bdd49bd+0x63d4>
    3e04:	010c9e93          	slli	t4,s9,0x10
    3e08:	00c37633          	and	a2,t1,a2
    3e0c:	01d66633          	or	a2,a2,t4
    3e10:	00c7a423          	sw	a2,8(a5)
    3e14:	81f00613          	li	a2,-2017
    3e18:	00800f37          	lui	t5,0x800
    3e1c:	00c79623          	sh	a2,12(a5)
    3e20:	f0100613          	li	a2,-255
    3e24:	01ef80b3          	add	ra,t6,t5
    3e28:	00c79723          	sh	a2,14(a5)
    3e2c:	00100613          	li	a2,1
    3e30:	00c7a823          	sw	a2,16(a5)
    3e34:	0017a023          	sw	ra,0(a5)
    3e38:	0157a223          	sw	s5,4(a5)
    3e3c:	0007aa23          	sw	zero,20(a5)
    3e40:	0007ac23          	sw	zero,24(a5)
    3e44:	0007ae23          	sw	zero,28(a5)
    3e48:	00b085b3          	add	a1,ra,a1
    3e4c:	00008613          	mv	a2,ra
    3e50:	00060023          	sb	zero,0(a2)
    3e54:	00160613          	addi	a2,a2,1
    3e58:	feb61ce3          	bne	a2,a1,3e50 <game_run.constprop.0+0x2b0>
    3e5c:	04812e83          	lw	t4,72(sp)
    3e60:	002d9393          	slli	t2,s11,0x2
    3e64:	00371593          	slli	a1,a4,0x3
    3e68:	01d383b3          	add	t2,t2,t4
    3e6c:	02812e83          	lw	t4,40(sp)
    3e70:	00181293          	slli	t0,a6,0x1
    3e74:	00e585b3          	add	a1,a1,a4
    3e78:	005e82b3          	add	t0,t4,t0
    3e7c:	03612223          	sw	s6,36(sp)
    3e80:	000a8993          	mv	s3,s5
    3e84:	ffc00f93          	li	t6,-4
    3e88:	00000f13          	li	t5,0
    3e8c:	00000613          	li	a2,0
    3e90:	00be8eb3          	add	t4,t4,a1
    3e94:	02a12823          	sw	a0,48(sp)
    3e98:	02e12a23          	sw	a4,52(sp)
    3e9c:	02d12c23          	sw	a3,56(sp)
    3ea0:	02f12e23          	sw	a5,60(sp)
    3ea4:	04912023          	sw	s1,64(sp)
    3ea8:	00090a93          	mv	s5,s2
    3eac:	05c12223          	sw	t3,68(sp)
    3eb0:	00088b13          	mv	s6,a7
    3eb4:	00265e13          	srli	t3,a2,0x2
    3eb8:	001e1793          	slli	a5,t3,0x1
    3ebc:	01c787b3          	add	a5,a5,t3
    3ec0:	00e00513          	li	a0,14
    3ec4:	40f50533          	sub	a0,a0,a5
    3ec8:	00165493          	srli	s1,a2,0x1
    3ecc:	01e08733          	add	a4,ra,t5
    3ed0:	ff000693          	li	a3,-16
    3ed4:	00000793          	li	a5,0
    3ed8:	01500893          	li	a7,21
    3edc:	ff860593          	addi	a1,a2,-8
    3ee0:	00048913          	mv	s2,s1
    3ee4:	01c12e23          	sw	t3,28(sp)
    3ee8:	00050a13          	mv	s4,a0
    3eec:	1db8ea63          	bltu	a7,s11,40c0 <game_run.constprop.0+0x520>
    3ef0:	271d8463          	beq	s11,a7,4158 <game_run.constprop.0+0x5b8>
    3ef4:	250d7063          	bgeu	s10,a6,4134 <game_run.constprop.0+0x594>
    3ef8:	01bc6e63          	bltu	s8,s11,3f14 <game_run.constprop.0+0x374>
    3efc:	0003a503          	lw	a0,0(t2)
    3f00:	00050067          	jr	a0
    3f04:	00200513          	li	a0,2
    3f08:	a08ff0ef          	jal	ra,3110 <stop>
    3f0c:	00300513          	li	a0,3
    3f10:	a00ff0ef          	jal	ra,3110 <stop>
    3f14:	02b58533          	mul	a0,a1,a1
    3f18:	00070e13          	mv	t3,a4
    3f1c:	ff878713          	addi	a4,a5,-8
    3f20:	02e704b3          	mul	s1,a4,a4
    3f24:	00a48433          	add	s0,s1,a0
    3f28:	02812023          	sw	s0,32(sp)
    3f2c:	02412403          	lw	s0,36(sp)
    3f30:	00300493          	li	s1,3
    3f34:	2284f863          	bgeu	s1,s0,4164 <game_run.constprop.0+0x5c4>
    3f38:	00700413          	li	s0,7
    3f3c:	268d8663          	beq	s11,s0,41a8 <game_run.constprop.0+0x608>
    3f40:	02012483          	lw	s1,32(sp)
    3f44:	03000513          	li	a0,48
    3f48:	000e0713          	mv	a4,t3
    3f4c:	24955263          	bge	a0,s1,4190 <game_run.constprop.0+0x5f0>
    3f50:	0f800513          	li	a0,248
    3f54:	01f00e13          	li	t3,31
    3f58:	0180006f          	j	3f70 <game_run.constprop.0+0x3d0>
    3f5c:	ff478513          	addi	a0,a5,-12
    3f60:	00700e13          	li	t3,7
    3f64:	feae76e3          	bgeu	t3,a0,3f50 <game_run.constprop.0+0x3b0>
    3f68:	0ff00513          	li	a0,255
    3f6c:	0c000e13          	li	t3,192
    3f70:	01c70023          	sb	t3,0(a4)
    3f74:	00a700a3          	sb	a0,1(a4)
    3f78:	00178793          	addi	a5,a5,1
    3f7c:	00270713          	addi	a4,a4,2
    3f80:	00168693          	addi	a3,a3,1
    3f84:	f6f314e3          	bne	t1,a5,3eec <game_run.constprop.0+0x34c>
    3f88:	00160613          	addi	a2,a2,1
    3f8c:	013f0f33          	add	t5,t5,s3
    3f90:	001f8f93          	addi	t6,t6,1
    3f94:	f2cc90e3          	bne	s9,a2,3eb4 <game_run.constprop.0+0x314>
    3f98:	02c12583          	lw	a1,44(sp)
    3f9c:	03412703          	lw	a4,52(sp)
    3fa0:	03c12783          	lw	a5,60(sp)
    3fa4:	04412e03          	lw	t3,68(sp)
    3fa8:	000b0893          	mv	a7,s6
    3fac:	02412b03          	lw	s6,36(sp)
    3fb0:	00258593          	addi	a1,a1,2
    3fb4:	001d8d93          	addi	s11,s11,1
    3fb8:	01a00613          	li	a2,26
    3fbc:	02b12623          	sw	a1,44(sp)
    3fc0:	03012503          	lw	a0,48(sp)
    3fc4:	03812683          	lw	a3,56(sp)
    3fc8:	04012483          	lw	s1,64(sp)
    3fcc:	000a8913          	mv	s2,s5
    3fd0:	001b0b13          	addi	s6,s6,1
    3fd4:	00170713          	addi	a4,a4,1
    3fd8:	02078793          	addi	a5,a5,32
    3fdc:	001e0e13          	addi	t3,t3,1 # 810001 <__freertos_irq_stack_top+0x7f5c61>
    3fe0:	28cd8a63          	beq	s11,a2,4274 <game_run.constprop.0+0x6d4>
    3fe4:	00068f93          	mv	t6,a3
    3fe8:	dc0d94e3          	bnez	s11,3db0 <game_run.constprop.0+0x210>
    3fec:	ff700813          	li	a6,-9
    3ff0:	02000c93          	li	s9,32
    3ff4:	02000313          	li	t1,32
    3ff8:	de1ff06f          	j	3dd8 <game_run.constprop.0+0x238>
    3ffc:	ffe78513          	addi	a0,a5,-2
    4000:	00300e13          	li	t3,3
    4004:	f4ae66e3          	bltu	t3,a0,3f50 <game_run.constprop.0+0x3b0>
    4008:	07f00513          	li	a0,127
    400c:	0ff00e13          	li	t3,255
    4010:	f61ff06f          	j	3f70 <game_run.constprop.0+0x3d0>
    4014:	fe060e13          	addi	t3,a2,-32
    4018:	03ce0e33          	mul	t3,t3,t3
    401c:	2a300493          	li	s1,675
    4020:	fe078513          	addi	a0,a5,-32
    4024:	02a50533          	mul	a0,a0,a0
    4028:	01c50533          	add	a0,a0,t3
    402c:	f2a4c2e3          	blt	s1,a0,3f50 <game_run.constprop.0+0x3b0>
    4030:	0ff00413          	li	s0,255
    4034:	16a45463          	bge	s0,a0,419c <game_run.constprop.0+0x5fc>
    4038:	01f00513          	li	a0,31
    403c:	00a70023          	sb	a0,0(a4)
    4040:	07800513          	li	a0,120
    4044:	00a700a3          	sb	a0,1(a4)
    4048:	00178793          	addi	a5,a5,1
    404c:	00270713          	addi	a4,a4,2
    4050:	00168693          	addi	a3,a3,1
    4054:	fcf316e3          	bne	t1,a5,4020 <game_run.constprop.0+0x480>
    4058:	00160613          	addi	a2,a2,1
    405c:	013f0f33          	add	t5,t5,s3
    4060:	001f8f93          	addi	t6,t6,1
    4064:	e4cc98e3          	bne	s9,a2,3eb4 <game_run.constprop.0+0x314>
    4068:	f31ff06f          	j	3f98 <game_run.constprop.0+0x3f8>
    406c:	01c12e03          	lw	t3,28(sp)
    4070:	ff800513          	li	a0,-8
    4074:	00700593          	li	a1,7
    4078:	01f00893          	li	a7,31
    407c:	0027d693          	srli	a3,a5,0x2
    4080:	02de0463          	beq	t3,a3,40a8 <game_run.constprop.0+0x508>
    4084:	00de06b3          	add	a3,t3,a3
    4088:	02b68063          	beq	a3,a1,40a8 <game_run.constprop.0+0x508>
    408c:	01170023          	sb	a7,0(a4)
    4090:	00a700a3          	sb	a0,1(a4)
    4094:	00178793          	addi	a5,a5,1
    4098:	00270713          	addi	a4,a4,2
    409c:	eef306e3          	beq	t1,a5,3f88 <game_run.constprop.0+0x3e8>
    40a0:	0027d693          	srli	a3,a5,0x2
    40a4:	fede10e3          	bne	t3,a3,4084 <game_run.constprop.0+0x4e4>
    40a8:	00070023          	sb	zero,0(a4)
    40ac:	00a700a3          	sb	a0,1(a4)
    40b0:	00178793          	addi	a5,a5,1
    40b4:	00270713          	addi	a4,a4,2
    40b8:	fcf312e3          	bne	t1,a5,407c <game_run.constprop.0+0x4dc>
    40bc:	ecdff06f          	j	3f88 <game_run.constprop.0+0x3e8>
    40c0:	e8fbe8e3          	bltu	s7,a5,3f50 <game_run.constprop.0+0x3b0>
    40c4:	00600413          	li	s0,6
    40c8:	0287d533          	divu	a0,a5,s0
    40cc:	00ae8533          	add	a0,t4,a0
    40d0:	08454503          	lbu	a0,132(a0)
    40d4:	e6050ee3          	beqz	a0,3f50 <game_run.constprop.0+0x3b0>
    40d8:	00d00e13          	li	t3,13
    40dc:	e6ce6ae3          	bltu	t3,a2,3f50 <game_run.constprop.0+0x3b0>
    40e0:	0287fe33          	remu	t3,a5,s0
    40e4:	00500493          	li	s1,5
    40e8:	e69e04e3          	beq	t3,s1,3f50 <game_run.constprop.0+0x3b0>
    40ec:	fbf50513          	addi	a0,a0,-65
    40f0:	02812403          	lw	s0,40(sp)
    40f4:	00351493          	slli	s1,a0,0x3
    40f8:	40a48533          	sub	a0,s1,a0
    40fc:	00a40533          	add	a0,s0,a0
    4100:	01250533          	add	a0,a0,s2
    4104:	0a854503          	lbu	a0,168(a0)
    4108:	01000493          	li	s1,16
    410c:	01c4d4b3          	srl	s1,s1,t3
    4110:	00957533          	and	a0,a0,s1
    4114:	e2050ee3          	beqz	a0,3f50 <game_run.constprop.0+0x3b0>
    4118:	01600493          	li	s1,22
    411c:	0fd00513          	li	a0,253
    4120:	02000e13          	li	t3,32
    4124:	e49d96e3          	bne	s11,s1,3f70 <game_run.constprop.0+0x3d0>
    4128:	00700513          	li	a0,7
    412c:	0e000e13          	li	t3,224
    4130:	e41ff06f          	j	3f70 <game_run.constprop.0+0x3d0>
    4134:	1602d503          	lhu	a0,352(t0)
    4138:	0027de13          	srli	t3,a5,0x2
    413c:	41ca0e33          	sub	t3,s4,t3
    4140:	41c55533          	sra	a0,a0,t3
    4144:	00157513          	andi	a0,a0,1
    4148:	e00504e3          	beqz	a0,3f50 <game_run.constprop.0+0x3b0>
    414c:	0cf00513          	li	a0,207
    4150:	0fb00e13          	li	t3,251
    4154:	e1dff06f          	j	3f70 <game_run.constprop.0+0x3d0>
    4158:	03900513          	li	a0,57
    415c:	0c900e13          	li	t3,201
    4160:	e11ff06f          	j	3f70 <game_run.constprop.0+0x3d0>
    4164:	02012483          	lw	s1,32(sp)
    4168:	03100513          	li	a0,49
    416c:	000e0713          	mv	a4,t3
    4170:	de9540e3          	blt	a0,s1,3f50 <game_run.constprop.0+0x3b0>
    4174:	00800513          	li	a0,8
    4178:	06955c63          	bge	a0,s1,41f0 <game_run.constprop.0+0x650>
    417c:	02c12503          	lw	a0,44(sp)
    4180:	ffc55503          	lhu	a0,-4(a0)
    4184:	0ff57e13          	zext.b	t3,a0
    4188:	00855513          	srli	a0,a0,0x8
    418c:	de5ff06f          	j	3f70 <game_run.constprop.0+0x3d0>
    4190:	0ff00513          	li	a0,255
    4194:	0e000e13          	li	t3,224
    4198:	dd9ff06f          	j	3f70 <game_run.constprop.0+0x3d0>
    419c:	00070023          	sb	zero,0(a4)
    41a0:	ffd00513          	li	a0,-3
    41a4:	ea1ff06f          	j	4044 <game_run.constprop.0+0x4a4>
    41a8:	41f75493          	srai	s1,a4,0x1f
    41ac:	00e4c433          	xor	s0,s1,a4
    41b0:	41f5d713          	srai	a4,a1,0x1f
    41b4:	409404b3          	sub	s1,s0,s1
    41b8:	02812023          	sw	s0,32(sp)
    41bc:	00b74433          	xor	s0,a4,a1
    41c0:	40e40733          	sub	a4,s0,a4
    41c4:	00e484b3          	add	s1,s1,a4
    41c8:	029dca63          	blt	s11,s1,41fc <game_run.constprop.0+0x65c>
    41cc:	07f00713          	li	a4,127
    41d0:	00ee0023          	sb	a4,0(t3)
    41d4:	00600713          	li	a4,6
    41d8:	00ee00a3          	sb	a4,1(t3)
    41dc:	00178793          	addi	a5,a5,1
    41e0:	002e0e13          	addi	t3,t3,2
    41e4:	00168693          	addi	a3,a3,1
    41e8:	d2f31ae3          	bne	t1,a5,3f1c <game_run.constprop.0+0x37c>
    41ec:	d9dff06f          	j	3f88 <game_run.constprop.0+0x3e8>
    41f0:	0ff00513          	li	a0,255
    41f4:	0ff00e13          	li	t3,255
    41f8:	d79ff06f          	j	3f70 <game_run.constprop.0+0x3d0>
    41fc:	01f00713          	li	a4,31
    4200:	00ee0023          	sb	a4,0(t3)
    4204:	ff800713          	li	a4,-8
    4208:	fd1ff06f          	j	41d8 <game_run.constprop.0+0x638>
    420c:	000e0813          	mv	a6,t3
    4210:	02000c93          	li	s9,32
    4214:	02000313          	li	t1,32
    4218:	bc1ff06f          	j	3dd8 <game_run.constprop.0+0x238>
    421c:	25cd7ee3          	bgeu	s10,t3,4c78 <game_run.constprop.0+0x10d8>
    4220:	01500693          	li	a3,21
    4224:	000e0813          	mv	a6,t3
    4228:	00dd9c63          	bne	s11,a3,4240 <game_run.constprop.0+0x6a0>
    422c:	05412583          	lw	a1,84(sp)
    4230:	01000a93          	li	s5,16
    4234:	2d000c93          	li	s9,720
    4238:	00400313          	li	t1,4
    423c:	bb5ff06f          	j	3df0 <game_run.constprop.0+0x250>
    4240:	01000c93          	li	s9,16
    4244:	01000313          	li	t1,16
    4248:	b9b6f8e3          	bgeu	a3,s11,3dd8 <game_run.constprop.0+0x238>
    424c:	000016b7          	lui	a3,0x1
    4250:	80068593          	addi	a1,a3,-2048 # 800 <CUSTOM2+0x7a5>
    4254:	01f586b3          	add	a3,a1,t6
    4258:	0000c637          	lui	a2,0xc
    425c:	08000a93          	li	s5,128
    4260:	01000c93          	li	s9,16
    4264:	04000313          	li	t1,64
    4268:	b8d67ae3          	bgeu	a2,a3,3dfc <game_run.constprop.0+0x25c>
    426c:	00400513          	li	a0,4
    4270:	ea1fe0ef          	jal	ra,3110 <stop>
    4274:	000107b7          	lui	a5,0x10
    4278:	40d78b33          	sub	s6,a5,a3
    427c:	02812783          	lw	a5,40(sp)
    4280:	00050613          	mv	a2,a0
    4284:	000a8593          	mv	a1,s5
    4288:	1747af03          	lw	t5,372(a5) # 10174 <game_runtime.c.2bdd49bd+0x6549>
    428c:	17478413          	addi	s0,a5,372
    4290:	00088513          	mv	a0,a7
    4294:	000f4783          	lbu	a5,0(t5) # 800000 <__freertos_irq_stack_top+0x7e5c60>
    4298:	00048893          	mv	a7,s1
    429c:	00800937          	lui	s2,0x800
    42a0:	00088993          	mv	s3,a7
    42a4:	01268933          	add	s2,a3,s2
    42a8:	00058893          	mv	a7,a1
    42ac:	34060713          	addi	a4,a2,832 # c340 <game_runtime.c.2bdd49bd+0x2715>
    42b0:	40060a13          	addi	s4,a2,1024
    42b4:	00000293          	li	t0,0
    42b8:	10000cb7          	lui	s9,0x10000
    42bc:	01000093          	li	ra,16
    42c0:	81f00a93          	li	s5,-2017
    42c4:	01900f93          	li	t6,25
    42c8:	00d00493          	li	s1,13
    42cc:	00060813          	mv	a6,a2
    42d0:	00000593          	li	a1,0
    42d4:	18078a63          	beqz	a5,4468 <game_run.constprop.0+0x8c8>
    42d8:	00158593          	addi	a1,a1,1
    42dc:	00bf07b3          	add	a5,t5,a1
    42e0:	0007c783          	lbu	a5,0(a5)
    42e4:	fe079ae3          	bnez	a5,42d8 <game_run.constprop.0+0x738>
    42e8:	00159313          	slli	t1,a1,0x1
    42ec:	00b30333          	add	t1,t1,a1
    42f0:	00331393          	slli	t2,t1,0x3
    42f4:	00f38393          	addi	t2,t2,15
    42f8:	ff03f393          	andi	t2,t2,-16
    42fc:	00439e13          	slli	t3,t2,0x4
    4300:	005e06b3          	add	a3,t3,t0
    4304:	00231313          	slli	t1,t1,0x2
    4308:	f6db62e3          	bltu	s6,a3,426c <game_run.constprop.0+0x6cc>
    430c:	01c907b3          	add	a5,s2,t3
    4310:	00578633          	add	a2,a5,t0
    4314:	0127beb3          	sltu	t4,a5,s2
    4318:	00f637b3          	sltu	a5,a2,a5
    431c:	01d787b3          	add	a5,a5,t4
    4320:	f40796e3          	bnez	a5,426c <game_run.constprop.0+0x6cc>
    4324:	f4cce4e3          	bltu	s9,a2,426c <game_run.constprop.0+0x6cc>
    4328:	f0100793          	li	a5,-255
    432c:	005902b3          	add	t0,s2,t0
    4330:	00f71723          	sh	a5,14(a4)
    4334:	00100793          	li	a5,1
    4338:	00f72823          	sw	a5,16(a4)
    433c:	00572023          	sw	t0,0(a4)
    4340:	00772223          	sw	t2,4(a4)
    4344:	00671423          	sh	t1,8(a4)
    4348:	00171523          	sh	ra,10(a4)
    434c:	01571623          	sh	s5,12(a4)
    4350:	00072a23          	sw	zero,20(a4)
    4354:	00072c23          	sw	zero,24(a4)
    4358:	00072e23          	sw	zero,28(a4)
    435c:	00028793          	mv	a5,t0
    4360:	005e0633          	add	a2,t3,t0
    4364:	000e0863          	beqz	t3,4374 <game_run.constprop.0+0x7d4>
    4368:	00078023          	sb	zero,0(a5)
    436c:	00178793          	addi	a5,a5,1
    4370:	fef61ce3          	bne	a2,a5,4368 <game_run.constprop.0+0x7c8>
    4374:	00000e13          	li	t3,0
    4378:	00000e93          	li	t4,0
    437c:	00c00613          	li	a2,12
    4380:	0c030463          	beqz	t1,4448 <game_run.constprop.0+0x8a8>
    4384:	03112023          	sw	a7,32(sp)
    4388:	03012223          	sw	a6,36(sp)
    438c:	00068b93          	mv	s7,a3
    4390:	001e5d93          	srli	s11,t3,0x1
    4394:	01d286b3          	add	a3,t0,t4
    4398:	00000793          	li	a5,0
    439c:	01b12e23          	sw	s11,28(sp)
    43a0:	06c0006f          	j	440c <game_run.constprop.0+0x86c>
    43a4:	02c7f833          	remu	a6,a5,a2
    43a8:	070d6663          	bltu	s10,a6,4414 <game_run.constprop.0+0x874>
    43ac:	011f08b3          	add	a7,t5,a7
    43b0:	0008c883          	lbu	a7,0(a7)
    43b4:	fbf88893          	addi	a7,a7,-65
    43b8:	0ff8fd93          	zext.b	s11,a7
    43bc:	05bfec63          	bltu	t6,s11,4414 <game_run.constprop.0+0x874>
    43c0:	05c4ea63          	bltu	s1,t3,4414 <game_run.constprop.0+0x874>
    43c4:	00389d93          	slli	s11,a7,0x3
    43c8:	411d88b3          	sub	a7,s11,a7
    43cc:	02812d83          	lw	s11,40(sp)
    43d0:	00185813          	srli	a6,a6,0x1
    43d4:	0100d833          	srl	a6,ra,a6
    43d8:	011d88b3          	add	a7,s11,a7
    43dc:	01c12d83          	lw	s11,28(sp)
    43e0:	01b888b3          	add	a7,a7,s11
    43e4:	18c8c883          	lbu	a7,396(a7)
    43e8:	0108f8b3          	and	a7,a7,a6
    43ec:	02088463          	beqz	a7,4414 <game_run.constprop.0+0x874>
    43f0:	00700813          	li	a6,7
    43f4:	0ff00893          	li	a7,255
    43f8:	01168023          	sb	a7,0(a3)
    43fc:	010680a3          	sb	a6,1(a3)
    4400:	00178793          	addi	a5,a5,1
    4404:	00268693          	addi	a3,a3,2
    4408:	02678463          	beq	a5,t1,4430 <game_run.constprop.0+0x890>
    440c:	02c7d8b3          	divu	a7,a5,a2
    4410:	f8b8eae3          	bltu	a7,a1,43a4 <game_run.constprop.0+0x804>
    4414:	0f800813          	li	a6,248
    4418:	01f00893          	li	a7,31
    441c:	01168023          	sb	a7,0(a3)
    4420:	010680a3          	sb	a6,1(a3)
    4424:	00178793          	addi	a5,a5,1
    4428:	00268693          	addi	a3,a3,2
    442c:	fe6790e3          	bne	a5,t1,440c <game_run.constprop.0+0x86c>
    4430:	001e0e13          	addi	t3,t3,1
    4434:	007e8eb3          	add	t4,t4,t2
    4438:	f41e1ce3          	bne	t3,ra,4390 <game_run.constprop.0+0x7f0>
    443c:	02012883          	lw	a7,32(sp)
    4440:	02412803          	lw	a6,36(sp)
    4444:	000b8693          	mv	a3,s7
    4448:	02070713          	addi	a4,a4,32
    444c:	00440413          	addi	s0,s0,4
    4450:	04ea0063          	beq	s4,a4,4490 <game_run.constprop.0+0x8f0>
    4454:	00042f03          	lw	t5,0(s0)
    4458:	00068293          	mv	t0,a3
    445c:	00000593          	li	a1,0
    4460:	000f4783          	lbu	a5,0(t5)
    4464:	e6079ae3          	bnez	a5,42d8 <game_run.constprop.0+0x738>
    4468:	e05b62e3          	bltu	s6,t0,426c <game_run.constprop.0+0x6cc>
    446c:	00028693          	mv	a3,t0
    4470:	00000e13          	li	t3,0
    4474:	00000393          	li	t2,0
    4478:	00000313          	li	t1,0
    447c:	eadff06f          	j	4328 <game_run.constprop.0+0x788>
    4480:	00b00813          	li	a6,11
    4484:	02000c93          	li	s9,32
    4488:	02000313          	li	t1,32
    448c:	94dff06f          	j	3dd8 <game_run.constprop.0+0x238>
    4490:	000096b7          	lui	a3,0x9
    4494:	0000c737          	lui	a4,0xc
    4498:	000017b7          	lui	a5,0x1
    449c:	02000613          	li	a2,32
    44a0:	00d806b3          	add	a3,a6,a3
    44a4:	00e80733          	add	a4,a6,a4
    44a8:	84178793          	addi	a5,a5,-1983 # 841 <CUSTOM2+0x7e6>
    44ac:	00c9aa23          	sw	a2,20(s3)
    44b0:	0109a823          	sw	a6,16(s3)
    44b4:	0149ac23          	sw	s4,24(s3)
    44b8:	02d9a023          	sw	a3,32(s3)
    44bc:	02e9a223          	sw	a4,36(s3)
    44c0:	02f99623          	sh	a5,44(s3)
    44c4:	020987a3          	sb	zero,47(s3)
    44c8:	00088593          	mv	a1,a7
    44cc:	00850637          	lui	a2,0x850
    44d0:	03098893          	addi	a7,s3,48
    44d4:	00051e63          	bnez	a0,44f0 <game_run.constprop.0+0x950>
    44d8:	00100513          	li	a0,1
    44dc:	89dff06f          	j	3d78 <game_run.constprop.0+0x1d8>
    44e0:	ff800813          	li	a6,-8
    44e4:	04000c93          	li	s9,64
    44e8:	04000313          	li	t1,64
    44ec:	8edff06f          	j	3dd8 <game_run.constprop.0+0x238>
    44f0:	00058d93          	mv	s11,a1
    44f4:	0ff0000f          	fence
    44f8:	0000500f          	.word	0x0000500f
    44fc:	0ff0000f          	fence
    4500:	f8100737          	lui	a4,0xf8100
    4504:	00c72683          	lw	a3,12(a4) # f810000c <__freertos_irq_stack_top+0xf80e5c6c>
    4508:	0016f693          	andi	a3,a3,1
    450c:	04069863          	bnez	a3,455c <game_run.constprop.0+0x9bc>
    4510:	002006b7          	lui	a3,0x200
    4514:	04d72023          	sw	a3,64(a4)
    4518:	003c26b7          	lui	a3,0x3c2
    451c:	04d72223          	sw	a3,68(a4)
    4520:	0ff0000f          	fence
    4524:	00c72683          	lw	a3,12(a4)
    4528:	0016f693          	andi	a3,a3,1
    452c:	02069863          	bnez	a3,455c <game_run.constprop.0+0x9bc>
    4530:	06a72e23          	sw	a0,124(a4)
    4534:	0ff0000f          	fence
    4538:	00001737          	lui	a4,0x1
    453c:	2d000693          	li	a3,720
    4540:	0bc10813          	addi	a6,sp,188
    4544:	a0070713          	addi	a4,a4,-1536 # a00 <CUSTOM2+0x9a5>
    4548:	50000613          	li	a2,1280
    454c:	002005b7          	lui	a1,0x200
    4550:	f8100537          	lui	a0,0xf8100
    4554:	b1dfc0ef          	jal	ra,1070 <engine_fill_submit>
    4558:	0a050c63          	beqz	a0,4610 <game_run.constprop.0+0xa70>
    455c:	00500513          	li	a0,5
    4560:	bb1fe0ef          	jal	ra,3110 <stop>
    4564:	001fd893          	srli	a7,t6,0x1
    4568:	01000a13          	li	s4,16
    456c:	01800513          	li	a0,24
    4570:	00188893          	addi	a7,a7,1
    4574:	00200493          	li	s1,2
    4578:	fff00e13          	li	t3,-1
    457c:	ff800913          	li	s2,-8
    4580:	00068593          	mv	a1,a3
    4584:	0206cc63          	bltz	a3,45bc <game_run.constprop.0+0xa1c>
    4588:	03f56e63          	bltu	a0,t6,45c4 <game_run.constprop.0+0xa24>
    458c:	02b8ec63          	bltu	a7,a1,45c4 <game_run.constprop.0+0xa24>
    4590:	06b4d263          	bge	s1,a1,45f4 <game_run.constprop.0+0xa54>
    4594:	07f00593          	li	a1,127
    4598:	00b70023          	sb	a1,0(a4)
    459c:	00600593          	li	a1,6
    45a0:	00b700a3          	sb	a1,1(a4)
    45a4:	00178793          	addi	a5,a5,1
    45a8:	00270713          	addi	a4,a4,2
    45ac:	00168693          	addi	a3,a3,1 # 3c2001 <__freertos_irq_stack_top+0x3a7c61>
    45b0:	9c678ce3          	beq	a5,t1,3f88 <game_run.constprop.0+0x3e8>
    45b4:	00068593          	mv	a1,a3
    45b8:	fc06d8e3          	bgez	a3,4588 <game_run.constprop.0+0x9e8>
    45bc:	40fa05b3          	sub	a1,s4,a5
    45c0:	fdf576e3          	bgeu	a0,t6,458c <game_run.constprop.0+0x9ec>
    45c4:	01f00593          	li	a1,31
    45c8:	00b70023          	sb	a1,0(a4)
    45cc:	012700a3          	sb	s2,1(a4)
    45d0:	00178793          	addi	a5,a5,1
    45d4:	00270713          	addi	a4,a4,2
    45d8:	00168693          	addi	a3,a3,1
    45dc:	faf312e3          	bne	t1,a5,4580 <game_run.constprop.0+0x9e0>
    45e0:	00160613          	addi	a2,a2,1 # 850001 <__freertos_irq_stack_top+0x835c61>
    45e4:	013f0f33          	add	t5,t5,s3
    45e8:	001f8f93          	addi	t6,t6,1
    45ec:	8ccc94e3          	bne	s9,a2,3eb4 <game_run.constprop.0+0x314>
    45f0:	9a9ff06f          	j	3f98 <game_run.constprop.0+0x3f8>
    45f4:	01c70023          	sb	t3,0(a4)
    45f8:	01c700a3          	sb	t3,1(a4)
    45fc:	00178793          	addi	a5,a5,1
    4600:	00270713          	addi	a4,a4,2
    4604:	00168693          	addi	a3,a3,1
    4608:	f6679ce3          	bne	a5,t1,4580 <game_run.constprop.0+0x9e0>
    460c:	97dff06f          	j	3f88 <game_run.constprop.0+0x3e8>
    4610:	0bc12783          	lw	a5,188(sp)
    4614:	f8100737          	lui	a4,0xf8100
    4618:	03872683          	lw	a3,56(a4) # f8100038 <__freertos_irq_stack_top+0xf80e5c98>
    461c:	40f686b3          	sub	a3,a3,a5
    4620:	fe06cce3          	bltz	a3,4618 <game_run.constprop.0+0xa78>
    4624:	0ff0000f          	fence
    4628:	08472683          	lw	a3,132(a4)
    462c:	08072703          	lw	a4,128(a4)
    4630:	62069c63          	bnez	a3,4c68 <game_run.constprop.0+0x10c8>
    4634:	f8101737          	lui	a4,0xf8101
    4638:	00072683          	lw	a3,0(a4) # f8101000 <__freertos_irq_stack_top+0xf80e6c60>
    463c:	445357b7          	lui	a5,0x44535
    4640:	03178793          	addi	a5,a5,49 # 44535031 <__freertos_irq_stack_top+0x4451ac91>
    4644:	00f68463          	beq	a3,a5,464c <game_run.constprop.0+0xaac>
    4648:	1e90106f          	j	6030 <display.c.d42167d6+0x1dd>
    464c:	00472683          	lw	a3,4(a4)
    4650:	000307b7          	lui	a5,0x30
    4654:	00f68463          	beq	a3,a5,465c <game_run.constprop.0+0xabc>
    4658:	1d90106f          	j	6030 <display.c.d42167d6+0x1dd>
    465c:	00872783          	lw	a5,8(a4)
    4660:	0097f793          	andi	a5,a5,9
    4664:	00078463          	beqz	a5,466c <game_run.constprop.0+0xacc>
    4668:	1c90106f          	j	6030 <display.c.d42167d6+0x1dd>
    466c:	00c72783          	lw	a5,12(a4)
    4670:	01072603          	lw	a2,16(a4)
    4674:	00079463          	bnez	a5,467c <game_run.constprop.0+0xadc>
    4678:	1b90106f          	j	6030 <display.c.d42167d6+0x1dd>
    467c:	00061463          	bnez	a2,4684 <game_run.constprop.0+0xae4>
    4680:	1b10106f          	j	6030 <display.c.d42167d6+0x1dd>
    4684:	00001837          	lui	a6,0x1
    4688:	00179793          	slli	a5,a5,0x1
    468c:	a0080813          	addi	a6,a6,-1536 # a00 <CUSTOM2+0x9a5>
    4690:	00f87463          	bgeu	a6,a5,4698 <game_run.constprop.0+0xaf8>
    4694:	19d0106f          	j	6030 <display.c.d42167d6+0x1dd>
    4698:	fff60613          	addi	a2,a2,-1
    469c:	00261693          	slli	a3,a2,0x2
    46a0:	00c68533          	add	a0,a3,a2
    46a4:	01e65593          	srli	a1,a2,0x1e
    46a8:	ffe00637          	lui	a2,0xffe00
    46ac:	00d536b3          	sltu	a3,a0,a3
    46b0:	fff60613          	addi	a2,a2,-1 # ffdfffff <__freertos_irq_stack_top+0xffde5c5f>
    46b4:	00c78633          	add	a2,a5,a2
    46b8:	00b686b3          	add	a3,a3,a1
    46bc:	00f637b3          	sltu	a5,a2,a5
    46c0:	00951593          	slli	a1,a0,0x9
    46c4:	00969693          	slli	a3,a3,0x9
    46c8:	01755513          	srli	a0,a0,0x17
    46cc:	00d566b3          	or	a3,a0,a3
    46d0:	00c58633          	add	a2,a1,a2
    46d4:	40f007b3          	neg	a5,a5
    46d8:	00b635b3          	sltu	a1,a2,a1
    46dc:	40d787b3          	sub	a5,a5,a3
    46e0:	00b78463          	beq	a5,a1,46e8 <game_run.constprop.0+0xb48>
    46e4:	14d0106f          	j	6030 <display.c.d42167d6+0x1dd>
    46e8:	ffc007b7          	lui	a5,0xffc00
    46ec:	ffe78793          	addi	a5,a5,-2 # ffbffffe <__freertos_irq_stack_top+0xffbe5c5e>
    46f0:	00c7e463          	bltu	a5,a2,46f8 <game_run.constprop.0+0xb58>
    46f4:	13d0106f          	j	6030 <display.c.d42167d6+0x1dd>
    46f8:	002007b7          	lui	a5,0x200
    46fc:	00f72a23          	sw	a5,20(a4)
    4700:	004007b7          	lui	a5,0x400
    4704:	00f72c23          	sw	a5,24(a4)
    4708:	01072e23          	sw	a6,28(a4)
    470c:	02072023          	sw	zero,32(a4)
    4710:	0ff0000f          	fence
    4714:	00100793          	li	a5,1
    4718:	02f72223          	sw	a5,36(a4)
    471c:	0ff0000f          	fence
    4720:	f8101637          	lui	a2,0xf8101
    4724:	00862783          	lw	a5,8(a2) # f8101008 <__freertos_irq_stack_top+0xf80e6c68>
    4728:	0087f713          	andi	a4,a5,8
    472c:	fe071ce3          	bnez	a4,4724 <game_run.constprop.0+0xb84>
    4730:	0107f713          	andi	a4,a5,16
    4734:	00070463          	beqz	a4,473c <game_run.constprop.0+0xb9c>
    4738:	0f10106f          	j	6028 <display.c.d42167d6+0x1d5>
    473c:	0017f893          	andi	a7,a5,1
    4740:	fe0882e3          	beqz	a7,4724 <game_run.constprop.0+0xb84>
    4744:	f81007b7          	lui	a5,0xf8100
    4748:	00c7a703          	lw	a4,12(a5) # f810000c <__freertos_irq_stack_top+0xf80e5c6c>
    474c:	00177713          	andi	a4,a4,1
    4750:	00070463          	beqz	a4,4758 <game_run.constprop.0+0xbb8>
    4754:	0cd0106f          	j	6020 <display.c.d42167d6+0x1cd>
    4758:	008006b7          	lui	a3,0x800
    475c:	04d7a423          	sw	a3,72(a5)
    4760:	00890737          	lui	a4,0x890
    4764:	04e7a623          	sw	a4,76(a5)
    4768:	0ff0000f          	fence
    476c:	00c7a703          	lw	a4,12(a5)
    4770:	00177713          	andi	a4,a4,1
    4774:	00070463          	beqz	a4,477c <game_run.constprop.0+0xbdc>
    4778:	0a90106f          	j	6020 <display.c.d42167d6+0x1cd>
    477c:	00700713          	li	a4,7
    4780:	0ae7a423          	sw	a4,168(a5)
    4784:	0ff0000f          	fence
    4788:	0047a583          	lw	a1,4(a5)
    478c:	00050737          	lui	a4,0x50
    4790:	00e58463          	beq	a1,a4,4798 <game_run.constprop.0+0xbf8>
    4794:	08d0106f          	j	6020 <display.c.d42167d6+0x1cd>
    4798:	00c7a703          	lw	a4,12(a5)
    479c:	00177713          	andi	a4,a4,1
    47a0:	00070463          	beqz	a4,47a8 <game_run.constprop.0+0xc08>
    47a4:	07d0106f          	j	6020 <display.c.d42167d6+0x1cd>
    47a8:	0cd7a823          	sw	a3,208(a5)
    47ac:	00804737          	lui	a4,0x804
    47b0:	0ce7aa23          	sw	a4,212(a5)
    47b4:	04000713          	li	a4,64
    47b8:	0ce7ac23          	sw	a4,216(a5)
    47bc:	0ff0000f          	fence
    47c0:	f81026b7          	lui	a3,0xf8102
    47c4:	00400713          	li	a4,4
    47c8:	02e6a223          	sw	a4,36(a3) # f8102024 <__freertos_irq_stack_top+0xf80e7c84>
    47cc:	00200713          	li	a4,2
    47d0:	02e6a423          	sw	a4,40(a3)
    47d4:	10000513          	li	a0,256
    47d8:	02a6a623          	sw	a0,44(a3)
    47dc:	0ff0000f          	fence
    47e0:	00300713          	li	a4,3
    47e4:	02e6a023          	sw	a4,32(a3)
    47e8:	0ff0000f          	fence
    47ec:	00100713          	li	a4,1
    47f0:	02e6aa23          	sw	a4,52(a3)
    47f4:	0ff0000f          	fence
    47f8:	f8b0c5b7          	lui	a1,0xf8b0c
    47fc:	ff85a403          	lw	s0,-8(a1) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1c58>
    4800:	ff85a803          	lw	a6,-8(a1)
    4804:	0ef12223          	sw	a5,228(sp)
    4808:	000e17b7          	lui	a5,0xe1
    480c:	0ec12423          	sw	a2,232(sp)
    4810:	0ed12623          	sw	a3,236(sp)
    4814:	0fb12823          	sw	s11,240(sp)
    4818:	0e012a23          	sw	zero,244(sp)
    481c:	0e012c23          	sw	zero,248(sp)
    4820:	0e012e23          	sw	zero,252(sp)
    4824:	10012023          	sw	zero,256(sp)
    4828:	10012223          	sw	zero,260(sp)
    482c:	10012423          	sw	zero,264(sp)
    4830:	10f12623          	sw	a5,268(sp)
    4834:	10012823          	sw	zero,272(sp)
    4838:	10012a23          	sw	zero,276(sp)
    483c:	10012c23          	sw	zero,280(sp)
    4840:	ff85a783          	lw	a5,-8(a1)
    4844:	00a00737          	lui	a4,0xa00
    4848:	465257b7          	lui	a5,0x46525
    484c:	d3778793          	addi	a5,a5,-713 # 46524d37 <__freertos_irq_stack_top+0x4650a997>
    4850:	00f72023          	sw	a5,0(a4) # a00000 <__freertos_irq_stack_top+0x9e5c60>
    4854:	000017b7          	lui	a5,0x1
    4858:	00a72223          	sw	a0,4(a4)
    485c:	80078793          	addi	a5,a5,-2048 # 800 <CUSTOM2+0x7a5>
    4860:	00f72423          	sw	a5,8(a4)
    4864:	00072623          	sw	zero,12(a4)
    4868:	01b72823          	sw	s11,16(a4)
    486c:	50000793          	li	a5,1280
    4870:	00f72a23          	sw	a5,20(a4)
    4874:	2d000793          	li	a5,720
    4878:	00f72c23          	sw	a5,24(a4)
    487c:	06862683          	lw	a3,104(a2)
    4880:	00c007b7          	lui	a5,0xc00
    4884:	00b00637          	lui	a2,0xb00
    4888:	00d72e23          	sw	a3,28(a4)
    488c:	494e5737          	lui	a4,0x494e5
    4890:	03570713          	addi	a4,a4,53 # 494e5035 <__freertos_irq_stack_top+0x494cac95>
    4894:	00e7a023          	sw	a4,0(a5) # c00000 <__freertos_irq_stack_top+0xbe5c60>
    4898:	01353737          	lui	a4,0x1353
    489c:	83970713          	addi	a4,a4,-1991 # 1352839 <__freertos_irq_stack_top+0x1338499>
    48a0:	00e7a223          	sw	a4,4(a5)
    48a4:	00010737          	lui	a4,0x10
    48a8:	00e7a423          	sw	a4,8(a5)
    48ac:	0007a623          	sw	zero,12(a5)
    48b0:	0007a823          	sw	zero,16(a5)
    48b4:	03c00713          	li	a4,60
    48b8:	00e7aa23          	sw	a4,20(a5)
    48bc:	04c12703          	lw	a4,76(sp)
    48c0:	20000793          	li	a5,512
    48c4:	000046b7          	lui	a3,0x4
    48c8:	34f72a23          	sw	a5,852(a4) # 10354 <game_runtime.c.2bdd49bd+0x6729>
    48cc:	00000793          	li	a5,0
    48d0:	00279713          	slli	a4,a5,0x2
    48d4:	00c70733          	add	a4,a4,a2
    48d8:	00f72023          	sw	a5,0(a4)
    48dc:	00178793          	addi	a5,a5,1
    48e0:	fed798e3          	bne	a5,a3,48d0 <game_run.constprop.0+0xd30>
    48e4:	03c00793          	li	a5,60
    48e8:	02fdd7b3          	divu	a5,s11,a5
    48ec:	00200a13          	li	s4,2
    48f0:	02012623          	sw	zero,44(sp)
    48f4:	02012423          	sw	zero,40(sp)
    48f8:	02012223          	sw	zero,36(sp)
    48fc:	00012e23          	sw	zero,28(sp)
    4900:	02012023          	sw	zero,32(sp)
    4904:	00000c93          	li	s9,0
    4908:	02012a23          	sw	zero,52(sp)
    490c:	02012c23          	sw	zero,56(sp)
    4910:	00200b93          	li	s7,2
    4914:	fff00a93          	li	s5,-1
    4918:	09b12223          	sw	s11,132(sp)
    491c:	000a0993          	mv	s3,s4
    4920:	00088b13          	mv	s6,a7
    4924:	06f12023          	sw	a5,96(sp)
    4928:	8c818793          	addi	a5,gp,-1848 # 7008 <records>
    492c:	06f12a23          	sw	a5,116(sp)
    4930:	000097b7          	lui	a5,0x9
    4934:	80078793          	addi	a5,a5,-2048 # 8800 <game_scene.c.c3aa5d54+0x23>
    4938:	04f12e23          	sw	a5,92(sp)
    493c:	000077b7          	lui	a5,0x7
    4940:	e3478793          	addi	a5,a5,-460 # 6e34 <ys.0>
    4944:	08f12023          	sw	a5,128(sp)
    4948:	0e410513          	addi	a0,sp,228
    494c:	fe8fe0ef          	jal	ra,3134 <service_frame>
    4950:	f8b0c7b7          	lui	a5,0xf8b0c
    4954:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1c58>
    4958:	00100493          	li	s1,1
    495c:	f8102637          	lui	a2,0xf8102
    4960:	04f12023          	sw	a5,64(sp)
    4964:	00962623          	sw	s1,12(a2) # f810200c <__freertos_irq_stack_top+0xf80e7c6c>
    4968:	0ff0000f          	fence
    496c:	408787b3          	sub	a5,a5,s0
    4970:	00479713          	slli	a4,a5,0x4
    4974:	40f706b3          	sub	a3,a4,a5
    4978:	00d73733          	sltu	a4,a4,a3
    497c:	01c7d793          	srli	a5,a5,0x1c
    4980:	40e787b3          	sub	a5,a5,a4
    4984:	03412583          	lw	a1,52(sp)
    4988:	00269713          	slli	a4,a3,0x2
    498c:	00279793          	slli	a5,a5,0x2
    4990:	01e6d693          	srli	a3,a3,0x1e
    4994:	00f6e7b3          	or	a5,a3,a5
    4998:	03812683          	lw	a3,56(sp)
    499c:	00b70933          	add	s2,a4,a1
    49a0:	00e93733          	sltu	a4,s2,a4
    49a4:	00d787b3          	add	a5,a5,a3
    49a8:	01062d03          	lw	s10,16(a2)
    49ac:	00f70433          	add	s0,a4,a5
    49b0:	01462883          	lw	a7,20(a2)
    49b4:	08412a03          	lw	s4,132(sp)
    49b8:	01862803          	lw	a6,24(a2)
    49bc:	02012783          	lw	a5,32(sp)
    49c0:	000a0613          	mv	a2,s4
    49c4:	00000693          	li	a3,0
    49c8:	0107e7b3          	or	a5,a5,a6
    49cc:	00040593          	mv	a1,s0
    49d0:	00090513          	mv	a0,s2
    49d4:	011cecb3          	or	s9,s9,a7
    49d8:	02f12023          	sw	a5,32(sp)
    49dc:	6a8010ef          	jal	ra,6084 <__udivdi3>
    49e0:	00050793          	mv	a5,a0
    49e4:	00040593          	mv	a1,s0
    49e8:	000a0613          	mv	a2,s4
    49ec:	00000693          	li	a3,0
    49f0:	00090513          	mv	a0,s2
    49f4:	00078413          	mv	s0,a5
    49f8:	345010ef          	jal	ra,653c <__umoddi3>
    49fc:	02a12a23          	sw	a0,52(sp)
    4a00:	02b12c23          	sw	a1,56(sp)
    4a04:	0084e463          	bltu	s1,s0,4a0c <game_run.constprop.0+0xe6c>
    4a08:	60c0106f          	j	6014 <display.c.d42167d6+0x1c1>
    4a0c:	010d7793          	andi	a5,s10,16
    4a10:	60000c13          	li	s8,1536
    4a14:	00078463          	beqz	a5,4a1c <game_run.constprop.0+0xe7c>
    4a18:	20000c13          	li	s8,512
    4a1c:	003d5713          	srli	a4,s10,0x3
    4a20:	002d5793          	srli	a5,s10,0x2
    4a24:	001d5693          	srli	a3,s10,0x1
    4a28:	0016f693          	andi	a3,a3,1
    4a2c:	00177713          	andi	a4,a4,1
    4a30:	0017f793          	andi	a5,a5,1
    4a34:	000a8913          	mv	s2,s5
    4a38:	02c12a83          	lw	s5,44(sp)
    4a3c:	06d12823          	sw	a3,112(sp)
    4a40:	40f707b3          	sub	a5,a4,a5
    4a44:	001d7693          	andi	a3,s10,1
    4a48:	000c8493          	mv	s1,s9
    4a4c:	06d12c23          	sw	a3,120(sp)
    4a50:	00040c93          	mv	s9,s0
    4a54:	04f12423          	sw	a5,72(sp)
    4a58:	00098a13          	mv	s4,s3
    4a5c:	03612e23          	sw	s6,60(sp)
    4a60:	0e410513          	addi	a0,sp,228
    4a64:	ed0fe0ef          	jal	ra,3134 <service_frame>
    4a68:	000107b7          	lui	a5,0x10
    4a6c:	00fae463          	bltu	s5,a5,4a74 <game_run.constprop.0+0xed4>
    4a70:	57c0106f          	j	5fec <display.c.d42167d6+0x199>
    4a74:	004a8793          	addi	a5,s5,4
    4a78:	00c00737          	lui	a4,0xc00
    4a7c:	00479693          	slli	a3,a5,0x4
    4a80:	00468793          	addi	a5,a3,4 # 4004 <game_run.constprop.0+0x464>
    4a84:	00d706b3          	add	a3,a4,a3
    4a88:	0156a023          	sw	s5,0(a3)
    4a8c:	00f70633          	add	a2,a4,a5
    4a90:	00478693          	addi	a3,a5,4 # 10004 <game_runtime.c.2bdd49bd+0x63d9>
    4a94:	01a62023          	sw	s10,0(a2)
    4a98:	00d706b3          	add	a3,a4,a3
    4a9c:	0096a023          	sw	s1,0(a3)
    4aa0:	02012683          	lw	a3,32(sp)
    4aa4:	00878793          	addi	a5,a5,8
    4aa8:	00f707b3          	add	a5,a4,a5
    4aac:	00d7a023          	sw	a3,0(a5)
    4ab0:	0330000f          	fence	rw,rw
    4ab4:	001a8a93          	addi	s5,s5,1
    4ab8:	01572623          	sw	s5,12(a4) # c0000c <__freertos_irq_stack_top+0xbe5c6c>
    4abc:	000196b7          	lui	a3,0x19
    4ac0:	34c68793          	addi	a5,a3,844 # 1934c <game_runtime.c.2bdd49bd+0xf721>
    4ac4:	f8b0c737          	lui	a4,0xf8b0c
    4ac8:	ff872703          	lw	a4,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1c58>
    4acc:	0087a783          	lw	a5,8(a5)
    4ad0:	02e12823          	sw	a4,48(sp)
    4ad4:	00178793          	addi	a5,a5,1
    4ad8:	34c68713          	addi	a4,a3,844
    4adc:	00f72423          	sw	a5,8(a4)
    4ae0:	1004f793          	andi	a5,s1,256
    4ae4:	01a72823          	sw	s10,16(a4)
    4ae8:	02f12023          	sw	a5,32(sp)
    4aec:	04274403          	lbu	s0,66(a4)
    4af0:	00078463          	beqz	a5,4af8 <game_run.constprop.0+0xf58>
    4af4:	3fc0106f          	j	5ef0 <display.c.d42167d6+0x9d>
    4af8:	0804f793          	andi	a5,s1,128
    4afc:	00079463          	bnez	a5,4b04 <game_run.constprop.0+0xf64>
    4b00:	3a40106f          	j	5ea4 <display.c.d42167d6+0x51>
    4b04:	00019737          	lui	a4,0x19
    4b08:	34c70793          	addi	a5,a4,844 # 1934c <game_runtime.c.2bdd49bd+0xf721>
    4b0c:	0437c783          	lbu	a5,67(a5)
    4b10:	00078463          	beqz	a5,4b18 <game_run.constprop.0+0xf78>
    4b14:	3900106f          	j	5ea4 <display.c.d42167d6+0x51>
    4b18:	00144793          	xori	a5,s0,1
    4b1c:	34c70713          	addi	a4,a4,844
    4b20:	04f70123          	sb	a5,66(a4)
    4b24:	00100793          	li	a5,1
    4b28:	00f40463          	beq	s0,a5,4b30 <game_run.constprop.0+0xf90>
    4b2c:	36c0106f          	j	5e98 <display.c.d42167d6+0x45>
    4b30:	000197b7          	lui	a5,0x19
    4b34:	34c78713          	addi	a4,a5,844 # 1934c <game_runtime.c.2bdd49bd+0xf721>
    4b38:	34c78793          	addi	a5,a5,844
    4b3c:	0307a783          	lw	a5,48(a5)
    4b40:	02c72703          	lw	a4,44(a4)
    4b44:	07812683          	lw	a3,120(sp)
    4b48:	04f12223          	sw	a5,68(sp)
    4b4c:	07012783          	lw	a5,112(sp)
    4b50:	02e12623          	sw	a4,44(sp)
    4b54:	40d78733          	sub	a4,a5,a3
    4b58:	12d79c63          	bne	a5,a3,4c90 <game_run.constprop.0+0x10f0>
    4b5c:	000c0793          	mv	a5,s8
    4b60:	02f70733          	mul	a4,a4,a5
    4b64:	02c12603          	lw	a2,44(sp)
    4b68:	0003b6b7          	lui	a3,0x3b
    4b6c:	00c70733          	add	a4,a4,a2
    4b70:	00e6d463          	bge	a3,a4,4b78 <game_run.constprop.0+0xfd8>
    4b74:	0003b737          	lui	a4,0x3b
    4b78:	000016b7          	lui	a3,0x1
    4b7c:	00d75463          	bge	a4,a3,4b84 <game_run.constprop.0+0xfe4>
    4b80:	00001737          	lui	a4,0x1
    4b84:	04812683          	lw	a3,72(sp)
    4b88:	02f687b3          	mul	a5,a3,a5
    4b8c:	000196b7          	lui	a3,0x19
    4b90:	34c68693          	addi	a3,a3,844 # 1934c <game_runtime.c.2bdd49bd+0xf721>
    4b94:	02e6a623          	sw	a4,44(a3)
    4b98:	04412683          	lw	a3,68(sp)
    4b9c:	0002c737          	lui	a4,0x2c
    4ba0:	00d787b3          	add	a5,a5,a3
    4ba4:	00f75463          	bge	a4,a5,4bac <game_run.constprop.0+0x100c>
    4ba8:	0002c7b7          	lui	a5,0x2c
    4bac:	00001737          	lui	a4,0x1
    4bb0:	00e7d463          	bge	a5,a4,4bb8 <game_run.constprop.0+0x1018>
    4bb4:	000017b7          	lui	a5,0x1
    4bb8:	000196b7          	lui	a3,0x19
    4bbc:	34c68713          	addi	a4,a3,844 # 1934c <game_runtime.c.2bdd49bd+0xf721>
    4bc0:	03875703          	lhu	a4,56(a4) # 1038 <init+0x30>
    4bc4:	34c68613          	addi	a2,a3,844
    4bc8:	02f62823          	sw	a5,48(a2)
    4bcc:	00070863          	beqz	a4,4bdc <game_run.constprop.0+0x103c>
    4bd0:	fff70713          	addi	a4,a4,-1
    4bd4:	34c68793          	addi	a5,a3,844
    4bd8:	02e79c23          	sh	a4,56(a5) # 1038 <init+0x30>
    4bdc:	0404f493          	andi	s1,s1,64
    4be0:	0e048863          	beqz	s1,4cd0 <game_run.constprop.0+0x1130>
    4be4:	00019737          	lui	a4,0x19
    4be8:	34c70793          	addi	a5,a4,844 # 1934c <game_runtime.c.2bdd49bd+0xf721>
    4bec:	0417c783          	lbu	a5,65(a5)
    4bf0:	0e078063          	beqz	a5,4cd0 <game_run.constprop.0+0x1130>
    4bf4:	00070613          	mv	a2,a4
    4bf8:	fff78693          	addi	a3,a5,-1
    4bfc:	34c60593          	addi	a1,a2,844
    4c00:	34c70793          	addi	a5,a4,844
    4c04:	34c70713          	addi	a4,a4,844
    4c08:	0347d783          	lhu	a5,52(a5)
    4c0c:	03675703          	lhu	a4,54(a4)
    4c10:	0145a883          	lw	a7,20(a1)
    4c14:	34c60613          	addi	a2,a2,844
    4c18:	04d580a3          	sb	a3,65(a1)
    4c1c:	07800693          	li	a3,120
    4c20:	02d61c23          	sh	a3,56(a2)
    4c24:	00000813          	li	a6,0
    4c28:	00000613          	li	a2,0
    4c2c:	00008337          	lui	t1,0x8
    4c30:	06f87e63          	bgeu	a6,a5,4cac <game_run.constprop.0+0x110c>
    4c34:	00007537          	lui	a0,0x7
    4c38:	006806b3          	add	a3,a6,t1
    4c3c:	34c50593          	addi	a1,a0,844 # 734c <game>
    4c40:	00169693          	slli	a3,a3,0x1
    4c44:	00d586b3          	add	a3,a1,a3
    4c48:	0006df03          	lhu	t5,0(a3)
    4c4c:	34c50513          	addi	a0,a0,844
    4c50:	005f1593          	slli	a1,t5,0x5
    4c54:	00b505b3          	add	a1,a0,a1
    4c58:	01a5c503          	lbu	a0,26(a1)
    4c5c:	50050ee3          	beqz	a0,5978 <game_run.constprop.0+0x1dd8>
    4c60:	00180813          	addi	a6,a6,1
    4c64:	fcdff06f          	j	4c30 <game_run.constprop.0+0x1090>
    4c68:	40e787b3          	sub	a5,a5,a4
    4c6c:	9c07c4e3          	bltz	a5,4634 <game_run.constprop.0+0xa94>
    4c70:	00100513          	li	a0,1
    4c74:	c9cfe0ef          	jal	ra,3110 <stop>
    4c78:	000e0813          	mv	a6,t3
    4c7c:	28000593          	li	a1,640
    4c80:	02000a93          	li	s5,32
    4c84:	01400c93          	li	s9,20
    4c88:	00c00313          	li	t1,12
    4c8c:	964ff06f          	j	3df0 <game_run.constprop.0+0x250>
    4c90:	04812683          	lw	a3,72(sp)
    4c94:	000c0793          	mv	a5,s8
    4c98:	ec0684e3          	beqz	a3,4b60 <game_run.constprop.0+0xfc0>
    4c9c:	0b500793          	li	a5,181
    4ca0:	02fc07b3          	mul	a5,s8,a5
    4ca4:	4087d793          	srai	a5,a5,0x8
    4ca8:	eb9ff06f          	j	4b60 <game_run.constprop.0+0xfc0>
    4cac:	02060263          	beqz	a2,4cd0 <game_run.constprop.0+0x1130>
    4cb0:	000196b7          	lui	a3,0x19
    4cb4:	34c68613          	addi	a2,a3,844 # 1934c <game_runtime.c.2bdd49bd+0xf721>
    4cb8:	02e61b23          	sh	a4,54(a2)
    4cbc:	00068713          	mv	a4,a3
    4cc0:	34c68693          	addi	a3,a3,844
    4cc4:	02f69a23          	sh	a5,52(a3)
    4cc8:	34c70793          	addi	a5,a4,844
    4ccc:	0117aa23          	sw	a7,20(a5)
    4cd0:	00019737          	lui	a4,0x19
    4cd4:	34c70793          	addi	a5,a4,844 # 1934c <game_runtime.c.2bdd49bd+0xf721>
    4cd8:	00070693          	mv	a3,a4
    4cdc:	03e7d783          	lhu	a5,62(a5)
    4ce0:	f8b0c737          	lui	a4,0xf8b0c
    4ce4:	ff872483          	lw	s1,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1c58>
    4ce8:	00068713          	mv	a4,a3
    4cec:	34c68693          	addi	a3,a3,844
    4cf0:	00c6ab03          	lw	s6,12(a3)
    4cf4:	0446d983          	lhu	s3,68(a3)
    4cf8:	4e0788e3          	beqz	a5,59e8 <game_run.constprop.0+0x1e48>
    4cfc:	fff78793          	addi	a5,a5,-1
    4d00:	01079793          	slli	a5,a5,0x10
    4d04:	0107d793          	srli	a5,a5,0x10
    4d08:	02f69f23          	sh	a5,62(a3)
    4d0c:	00079863          	bnez	a5,4d1c <game_run.constprop.0+0x117c>
    4d10:	02800793          	li	a5,40
    4d14:	34c70713          	addi	a4,a4,844
    4d18:	02f71e23          	sh	a5,60(a4)
    4d1c:	000196b7          	lui	a3,0x19
    4d20:	34c68793          	addi	a5,a3,844 # 1934c <game_runtime.c.2bdd49bd+0xf721>
    4d24:	03a7d783          	lhu	a5,58(a5)
    4d28:	020d7713          	andi	a4,s10,32
    4d2c:	26078c63          	beqz	a5,4fa4 <game_run.constprop.0+0x1404>
    4d30:	fff78793          	addi	a5,a5,-1
    4d34:	01079793          	slli	a5,a5,0x10
    4d38:	0107d793          	srli	a5,a5,0x10
    4d3c:	34c68693          	addi	a3,a3,844
    4d40:	02f69d23          	sh	a5,58(a3)
    4d44:	00070463          	beqz	a4,4d4c <game_run.constprop.0+0x11ac>
    4d48:	26078063          	beqz	a5,4fa8 <game_run.constprop.0+0x1408>
    4d4c:	f8b0c7b7          	lui	a5,0xf8b0c
    4d50:	000196b7          	lui	a3,0x19
    4d54:	ff87a703          	lw	a4,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1c58>
    4d58:	34c68613          	addi	a2,a3,844 # 1934c <game_runtime.c.2bdd49bd+0xf721>
    4d5c:	ff87a583          	lw	a1,-8(a5)
    4d60:	00068793          	mv	a5,a3
    4d64:	34c68693          	addi	a3,a3,844
    4d68:	0146ad83          	lw	s11,20(a3)
    4d6c:	02c6a683          	lw	a3,44(a3)
    4d70:	03c65803          	lhu	a6,60(a2)
    4d74:	409704b3          	sub	s1,a4,s1
    4d78:	06d12223          	sw	a3,100(sp)
    4d7c:	34c78693          	addi	a3,a5,844
    4d80:	0306a683          	lw	a3,48(a3)
    4d84:	00000e93          	li	t4,0
    4d88:	00000613          	li	a2,0
    4d8c:	06d12423          	sw	a3,104(sp)
    4d90:	34c78693          	addi	a3,a5,844
    4d94:	0386db03          	lhu	s6,56(a3)
    4d98:	0466c683          	lbu	a3,70(a3)
    4d9c:	00000f13          	li	t5,0
    4da0:	09912a23          	sw	s9,148(sp)
    4da4:	06d12623          	sw	a3,108(sp)
    4da8:	34c78693          	addi	a3,a5,844
    4dac:	34c78793          	addi	a5,a5,844
    4db0:	0346d883          	lhu	a7,52(a3)
    4db4:	0367de03          	lhu	t3,54(a5)
    4db8:	09512c23          	sw	s5,152(sp)
    4dbc:	08912e23          	sw	s1,156(sp)
    4dc0:	0ba12023          	sw	s10,160(sp)
    4dc4:	0b812423          	sw	s8,168(sp)
    4dc8:	000b0d13          	mv	s10,s6
    4dcc:	00000393          	li	t2,0
    4dd0:	00000993          	li	s3,0
    4dd4:	000082b7          	lui	t0,0x8
    4dd8:	00040fb7          	lui	t6,0x40
    4ddc:	06812e23          	sw	s0,124(sp)
    4de0:	09212423          	sw	s2,136(sp)
    4de4:	09712623          	sw	s7,140(sp)
    4de8:	09412823          	sw	s4,144(sp)
    4dec:	00080c93          	mv	s9,a6
    4df0:	000e0a93          	mv	s5,t3
    4df4:	04c12823          	sw	a2,80(sp)
    4df8:	00088493          	mv	s1,a7
    4dfc:	000e8b13          	mv	s6,t4
    4e00:	0ab12223          	sw	a1,164(sp)
    4e04:	000f0c13          	mv	s8,t5
    4e08:	3e9b7063          	bgeu	s6,s1,51e8 <game_run.constprop.0+0x1648>
    4e0c:	00007737          	lui	a4,0x7
    4e10:	005b07b3          	add	a5,s6,t0
    4e14:	34c70693          	addi	a3,a4,844 # 734c <game>
    4e18:	00179793          	slli	a5,a5,0x1
    4e1c:	00f687b3          	add	a5,a3,a5
    4e20:	0007d783          	lhu	a5,0(a5)
    4e24:	00100693          	li	a3,1
    4e28:	00579a13          	slli	s4,a5,0x5
    4e2c:	04f12a23          	sw	a5,84(sp)
    4e30:	34c70793          	addi	a5,a4,844
    4e34:	014787b3          	add	a5,a5,s4
    4e38:	01c7c703          	lbu	a4,28(a5)
    4e3c:	0007a503          	lw	a0,0(a5)
    4e40:	0047a583          	lw	a1,4(a5)
    4e44:	04e12c23          	sw	a4,88(sp)
    4e48:	36d70c63          	beq	a4,a3,51c0 <game_run.constprop.0+0x1620>
    4e4c:	000077b7          	lui	a5,0x7
    4e50:	34c78793          	addi	a5,a5,844 # 734c <game>
    4e54:	014787b3          	add	a5,a5,s4
    4e58:	0167d703          	lhu	a4,22(a5)
    4e5c:	0087a903          	lw	s2,8(a5)
    4e60:	00c7a403          	lw	s0,12(a5)
    4e64:	01a7c683          	lbu	a3,26(a5)
    4e68:	01250933          	add	s2,a0,s2
    4e6c:	00858433          	add	s0,a1,s0
    4e70:	00170713          	addi	a4,a4,1
    4e74:	0127a023          	sw	s2,0(a5)
    4e78:	0087a223          	sw	s0,4(a5)
    4e7c:	00e79b23          	sh	a4,22(a5)
    4e80:	000027b7          	lui	a5,0x2
    4e84:	00f90bb3          	add	s7,s2,a5
    4e88:	18069463          	bnez	a3,5010 <game_run.constprop.0+0x1470>
    4e8c:	04412803          	lw	a6,68(sp)
    4e90:	06812683          	lw	a3,104(sp)
    4e94:	06412603          	lw	a2,100(sp)
    4e98:	410585b3          	sub	a1,a1,a6
    4e9c:	02c12803          	lw	a6,44(sp)
    4ea0:	80078793          	addi	a5,a5,-2048 # 1800 <game_export.constprop.0+0x34c>
    4ea4:	70000713          	li	a4,1792
    4ea8:	40d406b3          	sub	a3,s0,a3
    4eac:	40c90633          	sub	a2,s2,a2
    4eb0:	41050533          	sub	a0,a0,a6
    4eb4:	0a712623          	sw	t2,172(sp)
    4eb8:	bbcfc0ef          	jal	ra,1274 <game_sweep>
    4ebc:	00157713          	andi	a4,a0,1
    4ec0:	0ac12383          	lw	t2,172(sp)
    4ec4:	00050793          	mv	a5,a0
    4ec8:	000082b7          	lui	t0,0x8
    4ecc:	00040fb7          	lui	t6,0x40
    4ed0:	10070e63          	beqz	a4,4fec <game_run.constprop.0+0x144c>
    4ed4:	100d1c63          	bnez	s10,4fec <game_run.constprop.0+0x144c>
    4ed8:	06c12703          	lw	a4,108(sp)
    4edc:	10071863          	bnez	a4,4fec <game_run.constprop.0+0x144c>
    4ee0:	000196b7          	lui	a3,0x19
    4ee4:	34c68793          	addi	a5,a3,844 # 1934c <game_runtime.c.2bdd49bd+0xf721>
    4ee8:	34c68713          	addi	a4,a3,844
    4eec:	0407c783          	lbu	a5,64(a5)
    4ef0:	02472703          	lw	a4,36(a4)
    4ef4:	34c68613          	addi	a2,a3,844
    4ef8:	fff78793          	addi	a5,a5,-1
    4efc:	00170713          	addi	a4,a4,1
    4f00:	0ff7f793          	zext.b	a5,a5
    4f04:	02e62223          	sw	a4,36(a2)
    4f08:	34c68713          	addi	a4,a3,844
    4f0c:	04f70023          	sb	a5,64(a4)
    4f10:	0c079c63          	bnez	a5,4fe8 <game_run.constprop.0+0x1448>
    4f14:	00100793          	li	a5,1
    4f18:	04f701a3          	sb	a5,67(a4)
    4f1c:	00100c13          	li	s8,1
    4f20:	07800d13          	li	s10,120
    4f24:	fff48893          	addi	a7,s1,-1
    4f28:	01089493          	slli	s1,a7,0x10
    4f2c:	0104d493          	srli	s1,s1,0x10
    4f30:	000075b7          	lui	a1,0x7
    4f34:	005487b3          	add	a5,s1,t0
    4f38:	34c58713          	addi	a4,a1,844 # 734c <game>
    4f3c:	00179793          	slli	a5,a5,0x1
    4f40:	00f707b3          	add	a5,a4,a5
    4f44:	0007d603          	lhu	a2,0(a5)
    4f48:	05c12783          	lw	a5,92(sp)
    4f4c:	34c58513          	addi	a0,a1,844
    4f50:	34c58593          	addi	a1,a1,844
    4f54:	00fa8733          	add	a4,s5,a5
    4f58:	005b07b3          	add	a5,s6,t0
    4f5c:	00179793          	slli	a5,a5,0x1
    4f60:	00f507b3          	add	a5,a0,a5
    4f64:	00c79023          	sh	a2,0(a5)
    4f68:	05412783          	lw	a5,84(sp)
    4f6c:	00171713          	slli	a4,a4,0x1
    4f70:	00561693          	slli	a3,a2,0x5
    4f74:	001a8e13          	addi	t3,s5,1
    4f78:	00e58733          	add	a4,a1,a4
    4f7c:	00d506b3          	add	a3,a0,a3
    4f80:	01450a33          	add	s4,a0,s4
    4f84:	00f71023          	sh	a5,0(a4)
    4f88:	010e1a93          	slli	s5,t3,0x10
    4f8c:	00100793          	li	a5,1
    4f90:	01669c23          	sh	s6,24(a3)
    4f94:	000a0f23          	sb	zero,30(s4)
    4f98:	010ada93          	srli	s5,s5,0x10
    4f9c:	04f12823          	sw	a5,80(sp)
    4fa0:	e69ff06f          	j	4e08 <game_run.constprop.0+0x1268>
    4fa4:	da0704e3          	beqz	a4,4d4c <game_run.constprop.0+0x11ac>
    4fa8:	000199b7          	lui	s3,0x19
    4fac:	34c98793          	addi	a5,s3,844 # 1934c <game_runtime.c.2bdd49bd+0xf721>
    4fb0:	0307a883          	lw	a7,48(a5)
    4fb4:	02c7a503          	lw	a0,44(a5)
    4fb8:	fffff5b7          	lui	a1,0xfffff
    4fbc:	00100793          	li	a5,1
    4fc0:	05a00713          	li	a4,90
    4fc4:	40058693          	addi	a3,a1,1024 # fffff400 <__freertos_irq_stack_top+0xfffe5060>
    4fc8:	00000813          	li	a6,0
    4fcc:	00000613          	li	a2,0
    4fd0:	011585b3          	add	a1,a1,a7
    4fd4:	d09fd0ef          	jal	ra,2cdc <game_spawn.constprop.0.isra.0>
    4fd8:	00600793          	li	a5,6
    4fdc:	34c98713          	addi	a4,s3,844
    4fe0:	02f71d23          	sh	a5,58(a4)
    4fe4:	d69ff06f          	j	4d4c <game_run.constprop.0+0x11ac>
    4fe8:	f35ff06f          	j	4f1c <game_run.constprop.0+0x137c>
    4fec:	0037f793          	andi	a5,a5,3
    4ff0:	00200713          	li	a4,2
    4ff4:	16e78a63          	beq	a5,a4,5168 <game_run.constprop.0+0x15c8>
    4ff8:	0b7ff063          	bgeu	t6,s7,5098 <game_run.constprop.0+0x14f8>
    4ffc:	000107b7          	lui	a5,0x10
    5000:	00f90933          	add	s2,s2,a5
    5004:	0005c7b7          	lui	a5,0x5c
    5008:	0727e663          	bltu	a5,s2,5074 <game_run.constprop.0+0x14d4>
    500c:	0580006f          	j	5064 <game_run.constprop.0+0x14c4>
    5010:	fe0c84e3          	beqz	s9,4ff8 <game_run.constprop.0+0x1458>
    5014:	00002737          	lui	a4,0x2
    5018:	ffffa837          	lui	a6,0xffffa
    501c:	fffe28b7          	lui	a7,0xfffe2
    5020:	f0070793          	addi	a5,a4,-256 # 1f00 <game_export.constprop.0+0xa4c>
    5024:	00078713          	mv	a4,a5
    5028:	010406b3          	add	a3,s0,a6
    502c:	01190633          	add	a2,s2,a7
    5030:	010585b3          	add	a1,a1,a6
    5034:	01150533          	add	a0,a0,a7
    5038:	0a712623          	sw	t2,172(sp)
    503c:	a38fc0ef          	jal	ra,1274 <game_sweep>
    5040:	000082b7          	lui	t0,0x8
    5044:	00040fb7          	lui	t6,0x40
    5048:	0c051663          	bnez	a0,5114 <game_run.constprop.0+0x1574>
    504c:	0ac12383          	lw	t2,172(sp)
    5050:	057ff463          	bgeu	t6,s7,5098 <game_run.constprop.0+0x14f8>
    5054:	000107b7          	lui	a5,0x10
    5058:	00f907b3          	add	a5,s2,a5
    505c:	0005c737          	lui	a4,0x5c
    5060:	00f76a63          	bltu	a4,a5,5074 <game_run.constprop.0+0x14d4>
    5064:	ffff07b7          	lui	a5,0xffff0
    5068:	00f44663          	blt	s0,a5,5074 <game_run.constprop.0+0x14d4>
    506c:	0003d7b7          	lui	a5,0x3d
    5070:	0287dc63          	bge	a5,s0,50a8 <game_run.constprop.0+0x1508>
    5074:	000077b7          	lui	a5,0x7
    5078:	34c78793          	addi	a5,a5,844 # 734c <game>
    507c:	01478733          	add	a4,a5,s4
    5080:	01475783          	lhu	a5,20(a4) # 5c014 <__freertos_irq_stack_top+0x41c74>
    5084:	fff78793          	addi	a5,a5,-1
    5088:	00f71a23          	sh	a5,20(a4)
    508c:	e99ff06f          	j	4f24 <game_run.constprop.0+0x1384>
    5090:	000407b7          	lui	a5,0x40
    5094:	f777e4e3          	bltu	a5,s7,4ffc <game_run.constprop.0+0x145c>
    5098:	ffffe7b7          	lui	a5,0xffffe
    509c:	04f45263          	bge	s0,a5,50e0 <game_run.constprop.0+0x1540>
    50a0:	ffff07b7          	lui	a5,0xffff0
    50a4:	fcf448e3          	blt	s0,a5,5074 <game_run.constprop.0+0x14d4>
    50a8:	000077b7          	lui	a5,0x7
    50ac:	34c78793          	addi	a5,a5,844 # 734c <game>
    50b0:	01478733          	add	a4,a5,s4
    50b4:	01475783          	lhu	a5,20(a4)
    50b8:	fff78793          	addi	a5,a5,-1
    50bc:	01079793          	slli	a5,a5,0x10
    50c0:	0107d793          	srli	a5,a5,0x10
    50c4:	00f71a23          	sh	a5,20(a4)
    50c8:	e4078ee3          	beqz	a5,4f24 <game_run.constprop.0+0x1384>
    50cc:	05812783          	lw	a5,88(sp)
    50d0:	e4078ae3          	beqz	a5,4f24 <game_run.constprop.0+0x1384>
    50d4:	001b0b13          	addi	s6,s6,1
    50d8:	d31ff06f          	j	4e08 <game_run.constprop.0+0x1268>
    50dc:	00100993          	li	s3,1
    50e0:	0002f7b7          	lui	a5,0x2f
    50e4:	f887c4e3          	blt	a5,s0,506c <game_run.constprop.0+0x14cc>
    50e8:	000077b7          	lui	a5,0x7
    50ec:	34c78793          	addi	a5,a5,844 # 734c <game>
    50f0:	01478733          	add	a4,a5,s4
    50f4:	01475783          	lhu	a5,20(a4)
    50f8:	fff78793          	addi	a5,a5,-1
    50fc:	01079793          	slli	a5,a5,0x10
    5100:	0107d793          	srli	a5,a5,0x10
    5104:	00f71a23          	sh	a5,20(a4)
    5108:	e0078ee3          	beqz	a5,4f24 <game_run.constprop.0+0x1384>
    510c:	001b0b13          	addi	s6,s6,1
    5110:	cf9ff06f          	j	4e08 <game_run.constprop.0+0x1268>
    5114:	fffc8c93          	addi	s9,s9,-1 # fffffff <__freertos_irq_stack_top+0xffe5c5f>
    5118:	010c9c93          	slli	s9,s9,0x10
    511c:	010cdc93          	srli	s9,s9,0x10
    5120:	000c8a63          	beqz	s9,5134 <game_run.constprop.0+0x1594>
    5124:	064d8d93          	addi	s11,s11,100
    5128:	00100393          	li	t2,1
    512c:	00100993          	li	s3,1
    5130:	df5ff06f          	j	4f24 <game_run.constprop.0+0x1384>
    5134:	000196b7          	lui	a3,0x19
    5138:	34c68793          	addi	a5,a3,844 # 1934c <game_runtime.c.2bdd49bd+0xf721>
    513c:	0287a783          	lw	a5,40(a5)
    5140:	0b400713          	li	a4,180
    5144:	34c68613          	addi	a2,a3,844
    5148:	02e61f23          	sh	a4,62(a2)
    514c:	00178793          	addi	a5,a5,1
    5150:	34c68713          	addi	a4,a3,844
    5154:	02f72423          	sw	a5,40(a4)
    5158:	44cd8d93          	addi	s11,s11,1100
    515c:	00100393          	li	t2,1
    5160:	00100993          	li	s3,1
    5164:	dc1ff06f          	j	4f24 <game_run.constprop.0+0x1384>
    5168:	000077b7          	lui	a5,0x7
    516c:	34c78793          	addi	a5,a5,844 # 734c <game>
    5170:	01478733          	add	a4,a5,s4
    5174:	01d74783          	lbu	a5,29(a4)
    5178:	f0079ce3          	bnez	a5,5090 <game_run.constprop.0+0x14f0>
    517c:	00019637          	lui	a2,0x19
    5180:	34c60793          	addi	a5,a2,844 # 1934c <game_runtime.c.2bdd49bd+0xf721>
    5184:	0187a783          	lw	a5,24(a5)
    5188:	00100693          	li	a3,1
    518c:	00d70ea3          	sb	a3,29(a4)
    5190:	00178793          	addi	a5,a5,1
    5194:	34c60713          	addi	a4,a2,844
    5198:	00f72c23          	sw	a5,24(a4)
    519c:	000407b7          	lui	a5,0x40
    51a0:	00ad8d93          	addi	s11,s11,10
    51a4:	7b77ee63          	bltu	a5,s7,5960 <game_run.constprop.0+0x1dc0>
    51a8:	ffffe7b7          	lui	a5,0xffffe
    51ac:	f2f458e3          	bge	s0,a5,50dc <game_run.constprop.0+0x153c>
    51b0:	ffff07b7          	lui	a5,0xffff0
    51b4:	00100993          	li	s3,1
    51b8:	eaf44ee3          	blt	s0,a5,5074 <game_run.constprop.0+0x14d4>
    51bc:	eedff06f          	j	50a8 <game_run.constprop.0+0x1508>
    51c0:	0167d703          	lhu	a4,22(a5) # ffff0016 <__freertos_irq_stack_top+0xfffd5c76>
    51c4:	01e00693          	li	a3,30
    51c8:	c8d712e3          	bne	a4,a3,4e4c <game_run.constprop.0+0x12ac>
    51cc:	00c7a703          	lw	a4,12(a5)
    51d0:	0087a683          	lw	a3,8(a5)
    51d4:	40e00733          	neg	a4,a4
    51d8:	40d006b3          	neg	a3,a3
    51dc:	00d7a423          	sw	a3,8(a5)
    51e0:	00e7a623          	sw	a4,12(a5)
    51e4:	c69ff06f          	j	4e4c <game_run.constprop.0+0x12ac>
    51e8:	05012603          	lw	a2,80(sp)
    51ec:	000c8813          	mv	a6,s9
    51f0:	000a8e13          	mv	t3,s5
    51f4:	000c0f13          	mv	t5,s8
    51f8:	000d0b13          	mv	s6,s10
    51fc:	00048893          	mv	a7,s1
    5200:	07c12403          	lw	s0,124(sp)
    5204:	08812903          	lw	s2,136(sp)
    5208:	08c12b83          	lw	s7,140(sp)
    520c:	09012a03          	lw	s4,144(sp)
    5210:	09412c83          	lw	s9,148(sp)
    5214:	09812a83          	lw	s5,152(sp)
    5218:	09c12483          	lw	s1,156(sp)
    521c:	0a012d03          	lw	s10,160(sp)
    5220:	0a412583          	lw	a1,164(sp)
    5224:	0a812c03          	lw	s8,168(sp)
    5228:	00060c63          	beqz	a2,5240 <game_run.constprop.0+0x16a0>
    522c:	000197b7          	lui	a5,0x19
    5230:	34c78713          	addi	a4,a5,844 # 1934c <game_runtime.c.2bdd49bd+0xf721>
    5234:	34c78793          	addi	a5,a5,844
    5238:	03c71b23          	sh	t3,54(a4)
    523c:	03179a23          	sh	a7,52(a5)
    5240:	00038863          	beqz	t2,5250 <game_run.constprop.0+0x16b0>
    5244:	000197b7          	lui	a5,0x19
    5248:	34c78793          	addi	a5,a5,844 # 1934c <game_runtime.c.2bdd49bd+0xf721>
    524c:	03079e23          	sh	a6,60(a5)
    5250:	00098863          	beqz	s3,5260 <game_run.constprop.0+0x16c0>
    5254:	000197b7          	lui	a5,0x19
    5258:	34c78793          	addi	a5,a5,844 # 1934c <game_runtime.c.2bdd49bd+0xf721>
    525c:	01b7aa23          	sw	s11,20(a5)
    5260:	000f0863          	beqz	t5,5270 <game_run.constprop.0+0x16d0>
    5264:	000197b7          	lui	a5,0x19
    5268:	34c78793          	addi	a5,a5,844 # 1934c <game_runtime.c.2bdd49bd+0xf721>
    526c:	03679c23          	sh	s6,56(a5)
    5270:	000196b7          	lui	a3,0x19
    5274:	34c68793          	addi	a5,a3,844 # 1934c <game_runtime.c.2bdd49bd+0xf721>
    5278:	00c7a703          	lw	a4,12(a5)
    527c:	f8b0c7b7          	lui	a5,0xf8b0c
    5280:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1c58>
    5284:	00170713          	addi	a4,a4,1
    5288:	34c68693          	addi	a3,a3,844
    528c:	00e6a623          	sw	a4,12(a3)
    5290:	40b787b3          	sub	a5,a5,a1
    5294:	f8b0c6b7          	lui	a3,0xf8b0c
    5298:	ff86a703          	lw	a4,-8(a3) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1c58>
    529c:	03012583          	lw	a1,48(sp)
    52a0:	ff86a683          	lw	a3,-8(a3)
    52a4:	00019637          	lui	a2,0x19
    52a8:	40b70733          	sub	a4,a4,a1
    52ac:	01c12583          	lw	a1,28(sp)
    52b0:	34c60613          	addi	a2,a2,844 # 1934c <game_runtime.c.2bdd49bd+0xf721>
    52b4:	04264603          	lbu	a2,66(a2)
    52b8:	00e58733          	add	a4,a1,a4
    52bc:	00e12e23          	sw	a4,28(sp)
    52c0:	02412703          	lw	a4,36(sp)
    52c4:	00970733          	add	a4,a4,s1
    52c8:	02e12223          	sw	a4,36(sp)
    52cc:	02812703          	lw	a4,40(sp)
    52d0:	00f707b3          	add	a5,a4,a5
    52d4:	02f12423          	sw	a5,40(sp)
    52d8:	588608e3          	beq	a2,s0,6068 <display.c.d42167d6+0x215>
    52dc:	03c12b03          	lw	s6,60(sp)
    52e0:	03512623          	sw	s5,44(sp)
    52e4:	000a0993          	mv	s3,s4
    52e8:	00090a93          	mv	s5,s2
    52ec:	04c12783          	lw	a5,76(sp)
    52f0:	04d12023          	sw	a3,64(sp)
    52f4:	02012023          	sw	zero,32(sp)
    52f8:	3e07a023          	sw	zero,992(a5)
    52fc:	00000c93          	li	s9,0
    5300:	02012a23          	sw	zero,52(sp)
    5304:	02012c23          	sw	zero,56(sp)
    5308:	0e410513          	addi	a0,sp,228
    530c:	e29fd0ef          	jal	ra,3134 <service_frame>
    5310:	000197b7          	lui	a5,0x19
    5314:	34c78793          	addi	a5,a5,844 # 1934c <game_runtime.c.2bdd49bd+0xf721>
    5318:	00c7a783          	lw	a5,12(a5)
    531c:	535784e3          	beq	a5,s5,6044 <display.c.d42167d6+0x1f1>
    5320:	11812783          	lw	a5,280(sp)
    5324:	62079663          	bnez	a5,5950 <game_run.constprop.0+0x1db0>
    5328:	0f812783          	lw	a5,248(sp)
    532c:	500786e3          	beqz	a5,6038 <display.c.d42167d6+0x1e5>
    5330:	0f412403          	lw	s0,244(sp)
    5334:	00144413          	xori	s0,s0,1
    5338:	07412783          	lw	a5,116(sp)
    533c:	00841913          	slli	s2,s0,0x8
    5340:	10812a23          	sw	s0,276(sp)
    5344:	012787b3          	add	a5,a5,s2
    5348:	10078713          	addi	a4,a5,256
    534c:	0007a023          	sw	zero,0(a5)
    5350:	00478793          	addi	a5,a5,4
    5354:	fef71ce3          	bne	a4,a5,534c <game_run.constprop.0+0x17ac>
    5358:	03000813          	li	a6,48
    535c:	03040833          	mul	a6,s0,a6
    5360:	f8b0c7b7          	lui	a5,0xf8b0c
    5364:	ff87ab83          	lw	s7,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1c58>
    5368:	04c12783          	lw	a5,76(sp)
    536c:	000014b7          	lui	s1,0x1
    5370:	87248693          	addi	a3,s1,-1934 # 872 <CUSTOM2+0x817>
    5374:	11c10513          	addi	a0,sp,284
    5378:	01078833          	add	a6,a5,a6
    537c:	38882a03          	lw	s4,904(a6) # ffffa388 <__freertos_irq_stack_top+0xfffdffe8>
    5380:	39c82783          	lw	a5,924(a6)
    5384:	39882703          	lw	a4,920(a6)
    5388:	38c82603          	lw	a2,908(a6)
    538c:	000a0593          	mv	a1,s4
    5390:	39082d03          	lw	s10,912(a6)
    5394:	895fd0ef          	jal	ra,2c28 <engine_tiles_begin.constprop.0>
    5398:	4c051ce3          	bnez	a0,6070 <display.c.d42167d6+0x21d>
    539c:	11c10613          	addi	a2,sp,284
    53a0:	000d0593          	mv	a1,s10
    53a4:	000a0513          	mv	a0,s4
    53a8:	90cfc0ef          	jal	ra,14b4 <game_export.constprop.0>
    53ac:	2e0542e3          	bltz	a0,5e90 <display.c.d42167d6+0x3d>
    53b0:	000197b7          	lui	a5,0x19
    53b4:	04c12583          	lw	a1,76(sp)
    53b8:	34c78713          	addi	a4,a5,844 # 1934c <game_runtime.c.2bdd49bd+0xf721>
    53bc:	34c78793          	addi	a5,a5,844
    53c0:	03475703          	lhu	a4,52(a4)
    53c4:	0447d603          	lhu	a2,68(a5)
    53c8:	012587b3          	add	a5,a1,s2
    53cc:	34e5aa23          	sw	a4,852(a1)
    53d0:	18e7a423          	sw	a4,392(a5)
    53d4:	18c7a623          	sw	a2,396(a5)
    53d8:	00050993          	mv	s3,a0
    53dc:	2a0d0ae3          	beqz	s10,5e90 <display.c.d42167d6+0x3d>
    53e0:	87248493          	addi	s1,s1,-1934
    53e4:	2aa4c6e3          	blt	s1,a0,5e90 <display.c.d42167d6+0x3d>
    53e8:	40a484b3          	sub	s1,s1,a0
    53ec:	04100793          	li	a5,65
    53f0:	2a97f0e3          	bgeu	a5,s1,5e90 <display.c.d42167d6+0x3d>
    53f4:	00058793          	mv	a5,a1
    53f8:	3507a503          	lw	a0,848(a5)
    53fc:	3487a683          	lw	a3,840(a5)
    5400:	35c7a883          	lw	a7,860(a5)
    5404:	3587a803          	lw	a6,856(a5)
    5408:	14412783          	lw	a5,324(sp)
    540c:	11c12303          	lw	t1,284(sp)
    5410:	12812f03          	lw	t5,296(sp)
    5414:	02f12e23          	sw	a5,60(sp)
    5418:	13012783          	lw	a5,304(sp)
    541c:	34c5a583          	lw	a1,844(a1)
    5420:	0cd12623          	sw	a3,204(sp)
    5424:	04f12223          	sw	a5,68(sp)
    5428:	13412783          	lw	a5,308(sp)
    542c:	000106b7          	lui	a3,0x10
    5430:	06612423          	sw	t1,104(sp)
    5434:	04f12423          	sw	a5,72(sp)
    5438:	13812783          	lw	a5,312(sp)
    543c:	0ca12a23          	sw	a0,212(sp)
    5440:	0ce12c23          	sw	a4,216(sp)
    5444:	04f12823          	sw	a5,80(sp)
    5448:	14812783          	lw	a5,328(sp)
    544c:	0f112023          	sw	a7,224(sp)
    5450:	fff68693          	addi	a3,a3,-1 # ffff <game_runtime.c.2bdd49bd+0x63d4>
    5454:	04f12a23          	sw	a5,84(sp)
    5458:	05e12c23          	sw	t5,88(sp)
    545c:	0cb12823          	sw	a1,208(sp)
    5460:	0d012e23          	sw	a6,220(sp)
    5464:	12c12c03          	lw	s8,300(sp)
    5468:	13c12a83          	lw	s5,316(sp)
    546c:	15812e83          	lw	t4,344(sp)
    5470:	15412383          	lw	t2,340(sp)
    5474:	15c12783          	lw	a5,348(sp)
    5478:	14c12603          	lw	a2,332(sp)
    547c:	15012e03          	lw	t3,336(sp)
    5480:	02012823          	sw	zero,48(sp)
    5484:	06d12c23          	sw	a3,120(sp)
    5488:	004f0693          	addi	a3,t5,4
    548c:	000b8893          	mv	a7,s7
    5490:	34030313          	addi	t1,t1,832 # 8340 <game_hud.c.b69fec6e+0x6b9>
    5494:	00000d93          	li	s11,0
    5498:	00000493          	li	s1,0
    549c:	00000f93          	li	t6,0
    54a0:	00000713          	li	a4,0
    54a4:	06d12e23          	sw	a3,124(sp)
    54a8:	08812423          	sw	s0,136(sp)
    54ac:	000a0513          	mv	a0,s4
    54b0:	000b0b93          	mv	s7,s6
    54b4:	08012683          	lw	a3,128(sp)
    54b8:	002d9813          	slli	a6,s11,0x2
    54bc:	00499293          	slli	t0,s3,0x4
    54c0:	010686b3          	add	a3,a3,a6
    54c4:	0006a583          	lw	a1,0(a3)
    54c8:	3e800a13          	li	s4,1000
    54cc:	005d06b3          	add	a3,s10,t0
    54d0:	01059413          	slli	s0,a1,0x10
    54d4:	fe0000b7          	lui	ra,0xfe000
    54d8:	41045413          	srai	s0,s0,0x10
    54dc:	01ad8f13          	addi	t5,s11,26
    54e0:	001980b3          	add	ra,s3,ra
    54e4:	01469023          	sh	s4,0(a3)
    54e8:	0ff00a13          	li	s4,255
    54ec:	00869123          	sh	s0,2(a3)
    54f0:	01e69223          	sh	t5,4(a3)
    54f4:	01469323          	sh	s4,6(a3)
    54f8:	0136a423          	sw	s3,8(a3)
    54fc:	0016a623          	sw	ra,12(a3)
    5500:	0a079263          	bnez	a5,55a4 <game_run.constprop.0+0x1a04>
    5504:	03c12683          	lw	a3,60(sp)
    5508:	7ed67463          	bgeu	a2,a3,5cf0 <engine.c.abacf3a2+0x26c>
    550c:	00060463          	beqz	a2,5514 <game_run.constprop.0+0x1974>
    5510:	7fc9e063          	bltu	s3,t3,5cf0 <engine.c.abacf3a2+0x26c>
    5514:	04412683          	lw	a3,68(sp)
    5518:	7cdf7c63          	bgeu	t5,a3,5cf0 <engine.c.abacf3a2+0x26c>
    551c:	00835683          	lhu	a3,8(t1)
    5520:	7c068863          	beqz	a3,5cf0 <engine.c.abacf3a2+0x26c>
    5524:	00a35f03          	lhu	t5,10(t1)
    5528:	7c0f0463          	beqz	t5,5cf0 <engine.c.abacf3a2+0x26c>
    552c:	00e34083          	lbu	ra,14(t1)
    5530:	00300a13          	li	s4,3
    5534:	7a1a6e63          	bltu	s4,ra,5cf0 <engine.c.abacf3a2+0x26c>
    5538:	00032a03          	lw	s4,0(t1)
    553c:	07fa7a13          	andi	s4,s4,127
    5540:	7a0a1863          	bnez	s4,5cf0 <engine.c.abacf3a2+0x26c>
    5544:	00432a03          	lw	s4,4(t1)
    5548:	00fa7b13          	andi	s6,s4,15
    554c:	7a0b1263          	bnez	s6,5cf0 <engine.c.abacf3a2+0x26c>
    5550:	00169b13          	slli	s6,a3,0x1
    5554:	796a6e63          	bltu	s4,s6,5cf0 <engine.c.abacf3a2+0x26c>
    5558:	01432a03          	lw	s4,20(t1)
    555c:	780a1a63          	bnez	s4,5cf0 <engine.c.abacf3a2+0x26c>
    5560:	01832a03          	lw	s4,24(t1)
    5564:	780a1663          	bnez	s4,5cf0 <engine.c.abacf3a2+0x26c>
    5568:	01c32a03          	lw	s4,28(t1)
    556c:	780a1263          	bnez	s4,5cf0 <engine.c.abacf3a2+0x26c>
    5570:	04812e03          	lw	t3,72(sp)
    5574:	3e868693          	addi	a3,a3,1000
    5578:	00de5463          	bge	t3,a3,5580 <game_run.constprop.0+0x19e0>
    557c:	000e0693          	mv	a3,t3
    5580:	3e800e13          	li	t3,1000
    5584:	68de4663          	blt	t3,a3,5c10 <engine.c.abacf3a2+0x18c>
    5588:	00361693          	slli	a3,a2,0x3
    558c:	fff00e13          	li	t3,-1
    5590:	00dc06b3          	add	a3,s8,a3
    5594:	01c6a023          	sw	t3,0(a3)
    5598:	00160613          	addi	a2,a2,1
    559c:	00098e13          	mv	t3,s3
    55a0:	00100f93          	li	t6,1
    55a4:	0cc10693          	addi	a3,sp,204
    55a8:	01068833          	add	a6,a3,a6
    55ac:	00082f03          	lw	t5,0(a6)
    55b0:	00198693          	addi	a3,s3,1
    55b4:	0c010093          	addi	ra,sp,192
    55b8:	00000813          	li	a6,0
    55bc:	00a00a13          	li	s4,10
    55c0:	034f79b3          	remu	s3,t5,s4
    55c4:	000f0413          	mv	s0,t5
    55c8:	00108093          	addi	ra,ra,1 # fe000001 <__freertos_irq_stack_top+0xfdfe5c61>
    55cc:	00180813          	addi	a6,a6,1
    55d0:	ff308fa3          	sb	s3,-1(ra)
    55d4:	00900993          	li	s3,9
    55d8:	034f5f33          	divu	t5,t5,s4
    55dc:	fe89e0e3          	bltu	s3,s0,55bc <game_run.constprop.0+0x1a1c>
    55e0:	01658f13          	addi	t5,a1,22
    55e4:	010f1f13          	slli	t5,t5,0x10
    55e8:	410f5f13          	srai	t5,t5,0x10
    55ec:	000f0b13          	mv	s6,t5
    55f0:	000f5463          	bgez	t5,55f8 <game_run.constprop.0+0x1a58>
    55f4:	00000b13          	li	s6,0
    55f8:	006b5993          	srli	s3,s6,0x6
    55fc:	00100593          	li	a1,1
    5600:	413585b3          	sub	a1,a1,s3
    5604:	06b12623          	sw	a1,108(sp)
    5608:	010f1593          	slli	a1,t5,0x10
    560c:	06b12823          	sw	a1,112(sp)
    5610:	01028293          	addi	t0,t0,16 # 8010 <game_hud.c.b69fec6e+0x389>
    5614:	01a282b3          	add	t0,t0,s10
    5618:	00080a13          	mv	s4,a6
    561c:	00068093          	mv	ra,a3
    5620:	3e800413          	li	s0,1000
    5624:	08a12623          	sw	a0,140(sp)
    5628:	09a12823          	sw	s10,144(sp)
    562c:	09112a23          	sw	a7,148(sp)
    5630:	08d12c23          	sw	a3,152(sp)
    5634:	09012e23          	sw	a6,156(sp)
    5638:	033a85b3          	mul	a1,s5,s3
    563c:	06b12223          	sw	a1,100(sp)
    5640:	0c010693          	addi	a3,sp,192
    5644:	fffa0a13          	addi	s4,s4,-1
    5648:	014685b3          	add	a1,a3,s4
    564c:	07812683          	lw	a3,120(sp)
    5650:	01041513          	slli	a0,s0,0x10
    5654:	01055513          	srli	a0,a0,0x10
    5658:	00d57533          	and	a0,a0,a3
    565c:	07012683          	lw	a3,112(sp)
    5660:	0005c583          	lbu	a1,0(a1)
    5664:	0012a423          	sw	ra,8(t0)
    5668:	00d56533          	or	a0,a0,a3
    566c:	fe0006b7          	lui	a3,0xfe000
    5670:	00d088b3          	add	a7,ra,a3
    5674:	00958593          	addi	a1,a1,9
    5678:	0ff00693          	li	a3,255
    567c:	00a2a023          	sw	a0,0(t0)
    5680:	00b29223          	sh	a1,4(t0)
    5684:	00d29323          	sh	a3,6(t0)
    5688:	0112a623          	sw	a7,12(t0)
    568c:	0a079663          	bnez	a5,5738 <game_run.constprop.0+0x1b98>
    5690:	03c12683          	lw	a3,60(sp)
    5694:	66d67463          	bgeu	a2,a3,5cfc <engine.c.abacf3a2+0x278>
    5698:	00060463          	beqz	a2,56a0 <game_run.constprop.0+0x1b00>
    569c:	67c0e063          	bltu	ra,t3,5cfc <engine.c.abacf3a2+0x278>
    56a0:	04412683          	lw	a3,68(sp)
    56a4:	64d5fc63          	bgeu	a1,a3,5cfc <engine.c.abacf3a2+0x278>
    56a8:	06812683          	lw	a3,104(sp)
    56ac:	00559593          	slli	a1,a1,0x5
    56b0:	00b685b3          	add	a1,a3,a1
    56b4:	0085d503          	lhu	a0,8(a1)
    56b8:	64050263          	beqz	a0,5cfc <engine.c.abacf3a2+0x278>
    56bc:	00a5d803          	lhu	a6,10(a1)
    56c0:	62080e63          	beqz	a6,5cfc <engine.c.abacf3a2+0x278>
    56c4:	00e5c683          	lbu	a3,14(a1)
    56c8:	00300893          	li	a7,3
    56cc:	62d8e863          	bltu	a7,a3,5cfc <engine.c.abacf3a2+0x278>
    56d0:	0005a883          	lw	a7,0(a1)
    56d4:	07f8f893          	andi	a7,a7,127
    56d8:	62089263          	bnez	a7,5cfc <engine.c.abacf3a2+0x278>
    56dc:	0045a883          	lw	a7,4(a1)
    56e0:	00f8fd13          	andi	s10,a7,15
    56e4:	600d1c63          	bnez	s10,5cfc <engine.c.abacf3a2+0x278>
    56e8:	00151d13          	slli	s10,a0,0x1
    56ec:	61a8e863          	bltu	a7,s10,5cfc <engine.c.abacf3a2+0x278>
    56f0:	0145a883          	lw	a7,20(a1)
    56f4:	60089463          	bnez	a7,5cfc <engine.c.abacf3a2+0x278>
    56f8:	0185a883          	lw	a7,24(a1)
    56fc:	60089063          	bnez	a7,5cfc <engine.c.abacf3a2+0x278>
    5700:	01c5a883          	lw	a7,28(a1)
    5704:	5e089c63          	bnez	a7,5cfc <engine.c.abacf3a2+0x278>
    5708:	04812883          	lw	a7,72(sp)
    570c:	00850533          	add	a0,a0,s0
    5710:	00a8d463          	bge	a7,a0,5718 <game_run.constprop.0+0x1b78>
    5714:	00088513          	mv	a0,a7
    5718:	5ea44863          	blt	s0,a0,5d08 <engine.c.abacf3a2+0x284>
    571c:	00361593          	slli	a1,a2,0x3
    5720:	00bc05b3          	add	a1,s8,a1
    5724:	fff00693          	li	a3,-1
    5728:	00d5a023          	sw	a3,0(a1)
    572c:	00008e13          	mv	t3,ra
    5730:	00160613          	addi	a2,a2,1
    5734:	00100f93          	li	t6,1
    5738:	00108093          	addi	ra,ra,1
    573c:	01028293          	addi	t0,t0,16
    5740:	01040413          	addi	s0,s0,16
    5744:	ee0a1ee3          	bnez	s4,5640 <game_run.constprop.0+0x1aa0>
    5748:	09812683          	lw	a3,152(sp)
    574c:	09c12803          	lw	a6,156(sp)
    5750:	001d8d93          	addi	s11,s11,1
    5754:	08c12503          	lw	a0,140(sp)
    5758:	010689b3          	add	s3,a3,a6
    575c:	00600693          	li	a3,6
    5760:	09012d03          	lw	s10,144(sp)
    5764:	09412883          	lw	a7,148(sp)
    5768:	02030313          	addi	t1,t1,32
    576c:	d4dd94e3          	bne	s11,a3,54b4 <game_run.constprop.0+0x1914>
    5770:	03012683          	lw	a3,48(sp)
    5774:	000b8b13          	mv	s6,s7
    5778:	08812403          	lw	s0,136(sp)
    577c:	00050a13          	mv	s4,a0
    5780:	00088b93          	mv	s7,a7
    5784:	00068463          	beqz	a3,578c <game_run.constprop.0+0x1bec>
    5788:	14712a23          	sw	t2,340(sp)
    578c:	00048463          	beqz	s1,5794 <game_run.constprop.0+0x1bf4>
    5790:	15d12c23          	sw	t4,344(sp)
    5794:	000f8663          	beqz	t6,57a0 <game_run.constprop.0+0x1c00>
    5798:	15c12823          	sw	t3,336(sp)
    579c:	14c12623          	sw	a2,332(sp)
    57a0:	00070463          	beqz	a4,57a8 <game_run.constprop.0+0x1c08>
    57a4:	14f12e23          	sw	a5,348(sp)
    57a8:	6e09c463          	bltz	s3,5e90 <display.c.d42167d6+0x3d>
    57ac:	03000793          	li	a5,48
    57b0:	02f407b3          	mul	a5,s0,a5
    57b4:	f8b0c5b7          	lui	a1,0xf8b0c
    57b8:	ff85a703          	lw	a4,-8(a1) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1c58>
    57bc:	04c12503          	lw	a0,76(sp)
    57c0:	0c012623          	sw	zero,204(sp)
    57c4:	417706b3          	sub	a3,a4,s7
    57c8:	01250833          	add	a6,a0,s2
    57cc:	18d82823          	sw	a3,400(a6)
    57d0:	0a082423          	sw	zero,168(a6)
    57d4:	0e410693          	addi	a3,sp,228
    57d8:	00f50ab3          	add	s5,a0,a5
    57dc:	393aaa23          	sw	s3,916(s5)
    57e0:	ff85a483          	lw	s1,-8(a1)
    57e4:	02878793          	addi	a5,a5,40
    57e8:	ba018593          	addi	a1,gp,-1120 # 72e0 <scenes>
    57ec:	40e48733          	sub	a4,s1,a4
    57f0:	0cc10613          	addi	a2,sp,204
    57f4:	00f585b3          	add	a1,a1,a5
    57f8:	11c10513          	addi	a0,sp,284
    57fc:	18e82a23          	sw	a4,404(a6)
    5800:	9d8fe0ef          	jal	ra,39d8 <engine_tiles_finish.constprop.0>
    5804:	06050ae3          	beqz	a0,6078 <display.c.d42167d6+0x225>
    5808:	ffc00713          	li	a4,-4
    580c:	06e512e3          	bne	a0,a4,6070 <display.c.d42167d6+0x21d>
    5810:	00098613          	mv	a2,s3
    5814:	000d0593          	mv	a1,s10
    5818:	000a0513          	mv	a0,s4
    581c:	3a0a8323          	sb	zero,934(s5)
    5820:	be1fb0ef          	jal	ra,1400 <work_size>
    5824:	0ca12623          	sw	a0,204(sp)
    5828:	03000793          	li	a5,48
    582c:	02f40733          	mul	a4,s0,a5
    5830:	04c12503          	lw	a0,76(sp)
    5834:	000197b7          	lui	a5,0x19
    5838:	f8b0c5b7          	lui	a1,0xf8b0c
    583c:	34c78793          	addi	a5,a5,844 # 1934c <game_runtime.c.2bdd49bd+0xf721>
    5840:	ff85a683          	lw	a3,-8(a1) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1c58>
    5844:	00c7aa83          	lw	s5,12(a5)
    5848:	012507b3          	add	a5,a0,s2
    584c:	409686b3          	sub	a3,a3,s1
    5850:	18d7ac23          	sw	a3,408(a5)
    5854:	00e50733          	add	a4,a0,a4
    5858:	3a072703          	lw	a4,928(a4)
    585c:	00050693          	mv	a3,a0
    5860:	0cc12603          	lw	a2,204(sp)
    5864:	0ae7a823          	sw	a4,176(a5)
    5868:	02412703          	lw	a4,36(sp)
    586c:	01c12503          	lw	a0,28(sp)
    5870:	0b57a223          	sw	s5,164(a5)
    5874:	0ae7ae23          	sw	a4,188(a5)
    5878:	02812703          	lw	a4,40(sp)
    587c:	0aa7ac23          	sw	a0,184(a5)
    5880:	0b37a623          	sw	s3,172(a5)
    5884:	0ac7aa23          	sw	a2,180(a5)
    5888:	0ce7a023          	sw	a4,192(a5)
    588c:	ff85a703          	lw	a4,-8(a1)
    5890:	06012503          	lw	a0,96(sp)
    5894:	00068593          	mv	a1,a3
    5898:	3306a683          	lw	a3,816(a3) # fe000330 <__freertos_irq_stack_top+0xfdfe5f90>
    589c:	41770733          	sub	a4,a4,s7
    58a0:	0ca7ac23          	sw	a0,216(a5)
    58a4:	0ce7a223          	sw	a4,196(a5)
    58a8:	04068863          	beqz	a3,58f8 <game_run.constprop.0+0x1d58>
    58ac:	3345a503          	lw	a0,820(a1)
    58b0:	3385a703          	lw	a4,824(a1)
    58b4:	33c5a783          	lw	a5,828(a1)
    58b8:	02a606b3          	mul	a3,a2,a0
    58bc:	00f707b3          	add	a5,a4,a5
    58c0:	00e7b5b3          	sltu	a1,a5,a4
    58c4:	02a63633          	mulhu	a2,a2,a0
    58c8:	0ff68713          	addi	a4,a3,255
    58cc:	00d736b3          	sltu	a3,a4,a3
    58d0:	00875713          	srli	a4,a4,0x8
    58d4:	00c686b3          	add	a3,a3,a2
    58d8:	01869613          	slli	a2,a3,0x18
    58dc:	00e66733          	or	a4,a2,a4
    58e0:	00f707b3          	add	a5,a4,a5
    58e4:	0086d693          	srli	a3,a3,0x8
    58e8:	00e7b733          	sltu	a4,a5,a4
    58ec:	00b686b3          	add	a3,a3,a1
    58f0:	00d70733          	add	a4,a4,a3
    58f4:	00070463          	beqz	a4,58fc <game_run.constprop.0+0x1d5c>
    58f8:	fff00793          	li	a5,-1
    58fc:	04c12703          	lw	a4,76(sp)
    5900:	01270933          	add	s2,a4,s2
    5904:	00019737          	lui	a4,0x19
    5908:	0cf92a23          	sw	a5,212(s2) # 8000d4 <__freertos_irq_stack_top+0x7e5d34>
    590c:	34c70693          	addi	a3,a4,844 # 1934c <game_runtime.c.2bdd49bd+0xf721>
    5910:	f8b0c7b7          	lui	a5,0xf8b0c
    5914:	34c70713          	addi	a4,a4,844
    5918:	04374983          	lbu	s3,67(a4)
    591c:	0426cb83          	lbu	s7,66(a3)
    5920:	ff87a703          	lw	a4,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1c58>
    5924:	0ff0000f          	fence
    5928:	0000500f          	.word	0x0000500f
    592c:	0ff0000f          	fence
    5930:	ff87a783          	lw	a5,-8(a5)
    5934:	00100693          	li	a3,1
    5938:	10d12c23          	sw	a3,280(sp)
    593c:	40e787b3          	sub	a5,a5,a4
    5940:	18f92e23          	sw	a5,412(s2)
    5944:	02012423          	sw	zero,40(sp)
    5948:	02012223          	sw	zero,36(sp)
    594c:	00012e23          	sw	zero,28(sp)
    5950:	0e410513          	addi	a0,sp,228
    5954:	fe0fd0ef          	jal	ra,3134 <service_frame>
    5958:	04012403          	lw	s0,64(sp)
    595c:	fedfe06f          	j	4948 <game_run.constprop.0+0xda8>
    5960:	000107b7          	lui	a5,0x10
    5964:	00f907b3          	add	a5,s2,a5
    5968:	0005c737          	lui	a4,0x5c
    596c:	00100993          	li	s3,1
    5970:	f0f76263          	bltu	a4,a5,5074 <game_run.constprop.0+0x14d4>
    5974:	ef0ff06f          	j	5064 <game_run.constprop.0+0x14c4>
    5978:	fff78793          	addi	a5,a5,-1 # ffff <game_runtime.c.2bdd49bd+0x63d4>
    597c:	01079793          	slli	a5,a5,0x10
    5980:	0107d793          	srli	a5,a5,0x10
    5984:	00007eb7          	lui	t4,0x7
    5988:	00678633          	add	a2,a5,t1
    598c:	34ce8513          	addi	a0,t4,844 # 734c <game>
    5990:	00161613          	slli	a2,a2,0x1
    5994:	00c50633          	add	a2,a0,a2
    5998:	00065e03          	lhu	t3,0(a2)
    599c:	05c12603          	lw	a2,92(sp)
    59a0:	000e8f93          	mv	t6,t4
    59a4:	005e1513          	slli	a0,t3,0x5
    59a8:	00c70633          	add	a2,a4,a2
    59ac:	34ce8e93          	addi	t4,t4,844
    59b0:	00161613          	slli	a2,a2,0x1
    59b4:	00ae8533          	add	a0,t4,a0
    59b8:	00170e93          	addi	t4,a4,1 # 5c001 <__freertos_irq_stack_top+0x41c61>
    59bc:	34cf8713          	addi	a4,t6,844 # 4034c <__freertos_irq_stack_top+0x25fac>
    59c0:	00c70733          	add	a4,a4,a2
    59c4:	01e71023          	sh	t5,0(a4)
    59c8:	010e9713          	slli	a4,t4,0x10
    59cc:	01c69023          	sh	t3,0(a3)
    59d0:	01051c23          	sh	a6,24(a0)
    59d4:	00058f23          	sb	zero,30(a1)
    59d8:	00a88893          	addi	a7,a7,10 # fffe200a <__freertos_irq_stack_top+0xfffc7c6a>
    59dc:	01075713          	srli	a4,a4,0x10
    59e0:	00100613          	li	a2,1
    59e4:	a4cff06f          	j	4c30 <game_run.constprop.0+0x1090>
    59e8:	000027b7          	lui	a5,0x2
    59ec:	90078713          	addi	a4,a5,-1792 # 1900 <game_export.constprop.0+0x44c>
    59f0:	01377463          	bgeu	a4,s3,59f8 <game_run.constprop.0+0x1e58>
    59f4:	00070993          	mv	s3,a4
    59f8:	06400793          	li	a5,100
    59fc:	00f9f463          	bgeu	s3,a5,5a04 <game_run.constprop.0+0x1e64>
    5a00:	06400993          	li	s3,100
    5a04:	01e00d93          	li	s11,30
    5a08:	03bb7db3          	remu	s11,s6,s11
    5a0c:	080d9463          	bnez	s11,5a94 <engine.c.abacf3a2+0x10>
    5a10:	06400813          	li	a6,100
    5a14:	0309d833          	divu	a6,s3,a6
    5a18:	05812823          	sw	s8,80(sp)
    5a1c:	0f100893          	li	a7,241
    5a20:	00098c13          	mv	s8,s3
    5a24:	00048993          	mv	s3,s1
    5a28:	00040493          	mv	s1,s0
    5a2c:	00080413          	mv	s0,a6
    5a30:	00019837          	lui	a6,0x19
    5a34:	34c80793          	addi	a5,a6,844 # 1934c <game_runtime.c.2bdd49bd+0xf721>
    5a38:	0047a783          	lw	a5,4(a5)
    5a3c:	00400713          	li	a4,4
    5a40:	06000693          	li	a3,96
    5a44:	00d79613          	slli	a2,a5,0xd
    5a48:	00c7c7b3          	xor	a5,a5,a2
    5a4c:	0117d613          	srli	a2,a5,0x11
    5a50:	00c7c7b3          	xor	a5,a5,a2
    5a54:	00579613          	slli	a2,a5,0x5
    5a58:	00c7c7b3          	xor	a5,a5,a2
    5a5c:	34c80613          	addi	a2,a6,844
    5a60:	00f62223          	sw	a5,4(a2)
    5a64:	0317f7b3          	remu	a5,a5,a7
    5a68:	04000593          	li	a1,64
    5a6c:	00000513          	li	a0,0
    5a70:	001d8d93          	addi	s11,s11,1
    5a74:	16878613          	addi	a2,a5,360
    5a78:	ba0fd0ef          	jal	ra,2e18 <emit.constprop.0>
    5a7c:	0f100893          	li	a7,241
    5a80:	fbb418e3          	bne	s0,s11,5a30 <main.c.f9ff5064>
    5a84:	00048413          	mv	s0,s1
    5a88:	00098493          	mv	s1,s3
    5a8c:	000c0993          	mv	s3,s8
    5a90:	05012c03          	lw	s8,80(sp)
    5a94:	03c00d93          	li	s11,60
    5a98:	03bb7db3          	remu	s11,s6,s11
    5a9c:	080d9063          	bnez	s11,5b1c <engine.c.abacf3a2+0x98>
    5aa0:	00700793          	li	a5,7
    5aa4:	02f987b3          	mul	a5,s3,a5
    5aa8:	06400693          	li	a3,100
    5aac:	05312823          	sw	s3,80(sp)
    5ab0:	05812a23          	sw	s8,84(sp)
    5ab4:	00090993          	mv	s3,s2
    5ab8:	000b0c13          	mv	s8,s6
    5abc:	00040913          	mv	s2,s0
    5ac0:	00048b13          	mv	s6,s1
    5ac4:	03000893          	li	a7,48
    5ac8:	02d7d7b3          	divu	a5,a5,a3
    5acc:	fff78813          	addi	a6,a5,-1
    5ad0:	00078413          	mv	s0,a5
    5ad4:	00080493          	mv	s1,a6
    5ad8:	031d85b3          	mul	a1,s11,a7
    5adc:	00300713          	li	a4,3
    5ae0:	07000693          	li	a3,112
    5ae4:	1e000613          	li	a2,480
    5ae8:	00100513          	li	a0,1
    5aec:	001d8d93          	addi	s11,s11,1
    5af0:	0295d5b3          	divu	a1,a1,s1
    5af4:	02858593          	addi	a1,a1,40
    5af8:	b20fd0ef          	jal	ra,2e18 <emit.constprop.0>
    5afc:	03000893          	li	a7,48
    5b00:	fdb41ce3          	bne	s0,s11,5ad8 <engine.c.abacf3a2+0x54>
    5b04:	00090413          	mv	s0,s2
    5b08:	000b0493          	mv	s1,s6
    5b0c:	00098913          	mv	s2,s3
    5b10:	000c0b13          	mv	s6,s8
    5b14:	05012983          	lw	s3,80(sp)
    5b18:	05412c03          	lw	s8,84(sp)
    5b1c:	05a00813          	li	a6,90
    5b20:	030b7833          	remu	a6,s6,a6
    5b24:	0a081063          	bnez	a6,5bc4 <engine.c.abacf3a2+0x140>
    5b28:	00499893          	slli	a7,s3,0x4
    5b2c:	06400793          	li	a5,100
    5b30:	02f8d8b3          	divu	a7,a7,a5
    5b34:	00019737          	lui	a4,0x19
    5b38:	34c70793          	addi	a5,a4,844 # 1934c <game_runtime.c.2bdd49bd+0xf721>
    5b3c:	0047a783          	lw	a5,4(a5)
    5b40:	34c70713          	addi	a4,a4,844
    5b44:	05312823          	sw	s3,80(sp)
    5b48:	00d79693          	slli	a3,a5,0xd
    5b4c:	00d7c7b3          	xor	a5,a5,a3
    5b50:	0117d693          	srli	a3,a5,0x11
    5b54:	00d7c7b3          	xor	a5,a5,a3
    5b58:	00579693          	slli	a3,a5,0x5
    5b5c:	00d7c7b3          	xor	a5,a5,a3
    5b60:	00090993          	mv	s3,s2
    5b64:	05812a23          	sw	s8,84(sp)
    5b68:	00040913          	mv	s2,s0
    5b6c:	000b0c13          	mv	s8,s6
    5b70:	00f72223          	sw	a5,4(a4)
    5b74:	00048b13          	mv	s6,s1
    5b78:	0ff7fd93          	zext.b	s11,a5
    5b7c:	00080413          	mv	s0,a6
    5b80:	00088493          	mv	s1,a7
    5b84:	00841593          	slli	a1,s0,0x8
    5b88:	0295d5b3          	divu	a1,a1,s1
    5b8c:	00140413          	addi	s0,s0,1
    5b90:	00200713          	li	a4,2
    5b94:	0a000693          	li	a3,160
    5b98:	1e000613          	li	a2,480
    5b9c:	00200513          	li	a0,2
    5ba0:	01b585b3          	add	a1,a1,s11
    5ba4:	a74fd0ef          	jal	ra,2e18 <emit.constprop.0>
    5ba8:	fc849ee3          	bne	s1,s0,5b84 <engine.c.abacf3a2+0x100>
    5bac:	00090413          	mv	s0,s2
    5bb0:	000b0493          	mv	s1,s6
    5bb4:	00098913          	mv	s2,s3
    5bb8:	000c0b13          	mv	s6,s8
    5bbc:	05012983          	lw	s3,80(sp)
    5bc0:	05412c03          	lw	s8,84(sp)
    5bc4:	00600793          	li	a5,6
    5bc8:	02fb77b3          	remu	a5,s6,a5
    5bcc:	94079863          	bnez	a5,4d1c <game_run.constprop.0+0x117c>
    5bd0:	06400693          	li	a3,100
    5bd4:	02d9d9b3          	divu	s3,s3,a3
    5bd8:	00500693          	li	a3,5
    5bdc:	02db0db3          	mul	s11,s6,a3
    5be0:	00078b13          	mv	s6,a5
    5be4:	008b1593          	slli	a1,s6,0x8
    5be8:	00300713          	li	a4,3
    5bec:	001b0b13          	addi	s6,s6,1
    5bf0:	09000693          	li	a3,144
    5bf4:	1e000613          	li	a2,480
    5bf8:	00300513          	li	a0,3
    5bfc:	0335d5b3          	divu	a1,a1,s3
    5c00:	01b585b3          	add	a1,a1,s11
    5c04:	a14fd0ef          	jal	ra,2e18 <emit.constprop.0>
    5c08:	fd3b1ee3          	bne	s6,s3,5be4 <engine.c.abacf3a2+0x160>
    5c0c:	910ff06f          	j	4d1c <game_run.constprop.0+0x117c>
    5c10:	00040e13          	mv	t3,s0
    5c14:	00045463          	bgez	s0,5c1c <engine.c.abacf3a2+0x198>
    5c18:	00000e13          	li	t3,0
    5c1c:	05012f83          	lw	t6,80(sp)
    5c20:	008f0f33          	add	t5,t5,s0
    5c24:	01efd463          	bge	t6,t5,5c2c <engine.c.abacf3a2+0x1a8>
    5c28:	000f8f13          	mv	t5,t6
    5c2c:	95ee5ee3          	bge	t3,t5,5588 <game_run.constprop.0+0x19e8>
    5c30:	c1868f93          	addi	t6,a3,-1000
    5c34:	41cf0433          	sub	s0,t5,t3
    5c38:	028f8fb3          	mul	t6,t6,s0
    5c3c:	01fe8fb3          	add	t6,t4,t6
    5c40:	1fdfe863          	bltu	t6,t4,5e30 <engine.c.abacf3a2+0x3ac>
    5c44:	000f8e93          	mv	t4,t6
    5c48:	0020f093          	andi	ra,ra,2
    5c4c:	00f34f83          	lbu	t6,15(t1)
    5c50:	00008463          	beqz	ra,5c58 <engine.c.abacf3a2+0x1d4>
    5c54:	1e0f8263          	beqz	t6,5e38 <engine.c.abacf3a2+0x3b4>
    5c58:	ffff0f93          	addi	t6,t5,-1
    5c5c:	fff68693          	addi	a3,a3,-1
    5c60:	0066df13          	srli	t5,a3,0x6
    5c64:	006e5e13          	srli	t3,t3,0x6
    5c68:	006fd693          	srli	a3,t6,0x6
    5c6c:	00100f93          	li	t6,1
    5c70:	41cf8fb3          	sub	t6,t6,t3
    5c74:	ff2f0093          	addi	ra,t5,-14
    5c78:	00df8fb3          	add	t6,t6,a3
    5c7c:	021f8fb3          	mul	t6,t6,ra
    5c80:	05412403          	lw	s0,84(sp)
    5c84:	00361093          	slli	ra,a2,0x3
    5c88:	001c00b3          	add	ra,s8,ra
    5c8c:	40740433          	sub	s0,s0,t2
    5c90:	00160613          	addi	a2,a2,1
    5c94:	17f46263          	bltu	s0,t6,5df8 <engine.c.abacf3a2+0x374>
    5c98:	035e0a33          	mul	s4,t3,s5
    5c9c:	010f1493          	slli	s1,t5,0x10
    5ca0:	01069413          	slli	s0,a3,0x10
    5ca4:	00f4e493          	ori	s1,s1,15
    5ca8:	01c46433          	or	s0,s0,t3
    5cac:	01f383b3          	add	t2,t2,t6
    5cb0:	0090a023          	sw	s1,0(ra)
    5cb4:	0080a223          	sw	s0,4(ra)
    5cb8:	17c6e063          	bltu	a3,t3,5e18 <engine.c.abacf3a2+0x394>
    5cbc:	05812083          	lw	ra,88(sp)
    5cc0:	002a1f93          	slli	t6,s4,0x2
    5cc4:	01f08fb3          	add	t6,ra,t6
    5cc8:	00f00093          	li	ra,15
    5ccc:	03cfa403          	lw	s0,60(t6)
    5cd0:	004f8f93          	addi	t6,t6,4
    5cd4:	00108093          	addi	ra,ra,1
    5cd8:	00140413          	addi	s0,s0,1
    5cdc:	028fac23          	sw	s0,56(t6)
    5ce0:	fe1f76e3          	bgeu	t5,ra,5ccc <engine.c.abacf3a2+0x248>
    5ce4:	001e0e13          	addi	t3,t3,1
    5ce8:	015a0a33          	add	s4,s4,s5
    5cec:	fcdff06f          	j	5cb8 <engine.c.abacf3a2+0x234>
    5cf0:	00100713          	li	a4,1
    5cf4:	ffe00793          	li	a5,-2
    5cf8:	8adff06f          	j	55a4 <game_run.constprop.0+0x1a04>
    5cfc:	00100713          	li	a4,1
    5d00:	ffe00793          	li	a5,-2
    5d04:	a35ff06f          	j	5738 <game_run.constprop.0+0x1b98>
    5d08:	01e808b3          	add	a7,a6,t5
    5d0c:	05012803          	lw	a6,80(sp)
    5d10:	01185463          	bge	a6,a7,5d18 <engine.c.abacf3a2+0x294>
    5d14:	00080893          	mv	a7,a6
    5d18:	a11b52e3          	bge	s6,a7,571c <game_run.constprop.0+0x1b7c>
    5d1c:	40850e33          	sub	t3,a0,s0
    5d20:	41688fb3          	sub	t6,a7,s6
    5d24:	03fe0e33          	mul	t3,t3,t6
    5d28:	01ce8e33          	add	t3,t4,t3
    5d2c:	15de6a63          	bltu	t3,t4,5e80 <display.c.d42167d6+0x2d>
    5d30:	000e0e93          	mv	t4,t3
    5d34:	0026fe13          	andi	t3,a3,2
    5d38:	00f5c583          	lbu	a1,15(a1)
    5d3c:	000e0463          	beqz	t3,5d44 <engine.c.abacf3a2+0x2c0>
    5d40:	14058463          	beqz	a1,5e88 <display.c.d42167d6+0x35>
    5d44:	fff50513          	addi	a0,a0,-1
    5d48:	fff88893          	addi	a7,a7,-1
    5d4c:	00100693          	li	a3,1
    5d50:	00645493          	srli	s1,s0,0x6
    5d54:	00655593          	srli	a1,a0,0x6
    5d58:	0068d513          	srli	a0,a7,0x6
    5d5c:	409688b3          	sub	a7,a3,s1
    5d60:	06c12683          	lw	a3,108(sp)
    5d64:	00b888b3          	add	a7,a7,a1
    5d68:	00d50e33          	add	t3,a0,a3
    5d6c:	03c88fb3          	mul	t6,a7,t3
    5d70:	05412683          	lw	a3,84(sp)
    5d74:	00361e13          	slli	t3,a2,0x3
    5d78:	407688b3          	sub	a7,a3,t2
    5d7c:	00160693          	addi	a3,a2,1
    5d80:	01cc0633          	add	a2,s8,t3
    5d84:	0df8ec63          	bltu	a7,t6,5e5c <display.c.d42167d6+0x9>
    5d88:	01059e13          	slli	t3,a1,0x10
    5d8c:	01051893          	slli	a7,a0,0x10
    5d90:	009e6d33          	or	s10,t3,s1
    5d94:	0138e8b3          	or	a7,a7,s3
    5d98:	01a62023          	sw	s10,0(a2)
    5d9c:	01162223          	sw	a7,4(a2)
    5da0:	05812603          	lw	a2,88(sp)
    5da4:	01f383b3          	add	t2,t2,t6
    5da8:	06412f83          	lw	t6,100(sp)
    5dac:	00249e13          	slli	t3,s1,0x2
    5db0:	00ce08b3          	add	a7,t3,a2
    5db4:	00098d13          	mv	s10,s3
    5db8:	09a56463          	bltu	a0,s10,5e40 <engine.c.abacf3a2+0x3bc>
    5dbc:	0295e863          	bltu	a1,s1,5dec <engine.c.abacf3a2+0x368>
    5dc0:	07c12803          	lw	a6,124(sp)
    5dc4:	00bf8e33          	add	t3,t6,a1
    5dc8:	002f9613          	slli	a2,t6,0x2
    5dcc:	002e1e13          	slli	t3,t3,0x2
    5dd0:	01160633          	add	a2,a2,a7
    5dd4:	010e0e33          	add	t3,t3,a6
    5dd8:	00062803          	lw	a6,0(a2)
    5ddc:	00460613          	addi	a2,a2,4
    5de0:	00180813          	addi	a6,a6,1
    5de4:	ff062e23          	sw	a6,-4(a2)
    5de8:	ffc618e3          	bne	a2,t3,5dd8 <engine.c.abacf3a2+0x354>
    5dec:	001d0d13          	addi	s10,s10,1
    5df0:	015f8fb3          	add	t6,t6,s5
    5df4:	fc5ff06f          	j	5db8 <engine.c.abacf3a2+0x334>
    5df8:	fff00793          	li	a5,-1
    5dfc:	00f0a023          	sw	a5,0(ra)
    5e00:	00098e13          	mv	t3,s3
    5e04:	00100493          	li	s1,1
    5e08:	00100f93          	li	t6,1
    5e0c:	00100713          	li	a4,1
    5e10:	ffc00793          	li	a5,-4
    5e14:	f90ff06f          	j	55a4 <game_run.constprop.0+0x1a04>
    5e18:	00100693          	li	a3,1
    5e1c:	00098e13          	mv	t3,s3
    5e20:	02d12823          	sw	a3,48(sp)
    5e24:	00100493          	li	s1,1
    5e28:	00100f93          	li	t6,1
    5e2c:	f78ff06f          	j	55a4 <game_run.constprop.0+0x1a04>
    5e30:	fff00e93          	li	t4,-1
    5e34:	e15ff06f          	j	5c48 <engine.c.abacf3a2+0x1c4>
    5e38:	00100493          	li	s1,1
    5e3c:	f4cff06f          	j	5588 <game_run.constprop.0+0x19e8>
    5e40:	00068613          	mv	a2,a3
    5e44:	00100693          	li	a3,1
    5e48:	00008e13          	mv	t3,ra
    5e4c:	02d12823          	sw	a3,48(sp)
    5e50:	00100493          	li	s1,1
    5e54:	00100f93          	li	t6,1
    5e58:	8e1ff06f          	j	5738 <game_run.constprop.0+0x1b98>
    5e5c:	fff00793          	li	a5,-1
    5e60:	00f62023          	sw	a5,0(a2)
    5e64:	00008e13          	mv	t3,ra
    5e68:	00068613          	mv	a2,a3
    5e6c:	00100493          	li	s1,1
    5e70:	00100f93          	li	t6,1
    5e74:	00100713          	li	a4,1
    5e78:	ffc00793          	li	a5,-4
    5e7c:	8bdff06f          	j	5738 <game_run.constprop.0+0x1b98>
    5e80:	fff00e93          	li	t4,-1
    5e84:	eb1ff06f          	j	5d34 <engine.c.abacf3a2+0x2b0>
    5e88:	00100493          	li	s1,1
    5e8c:	891ff06f          	j	571c <game_run.constprop.0+0x1b7c>
    5e90:	00d00513          	li	a0,13
    5e94:	a7cfd0ef          	jal	ra,3110 <stop>
    5e98:	00000793          	li	a5,0
    5e9c:	00000493          	li	s1,0
    5ea0:	bf4ff06f          	j	5294 <game_run.constprop.0+0x16f4>
    5ea4:	00041e63          	bnez	s0,5ec0 <display.c.d42167d6+0x6d>
    5ea8:	000197b7          	lui	a5,0x19
    5eac:	34c78793          	addi	a5,a5,844 # 1934c <game_runtime.c.2bdd49bd+0xf721>
    5eb0:	0437c703          	lbu	a4,67(a5)
    5eb4:	00100793          	li	a5,1
    5eb8:	00f70463          	beq	a4,a5,5ec0 <display.c.d42167d6+0x6d>
    5ebc:	c75fe06f          	j	4b30 <game_run.constprop.0+0xf90>
    5ec0:	f8b0c737          	lui	a4,0xf8b0c
    5ec4:	ff872783          	lw	a5,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1c58>
    5ec8:	ff872703          	lw	a4,-8(a4)
    5ecc:	03012703          	lw	a4,48(sp)
    5ed0:	fffc8c93          	addi	s9,s9,-1
    5ed4:	40e787b3          	sub	a5,a5,a4
    5ed8:	01c12703          	lw	a4,28(sp)
    5edc:	00f707b3          	add	a5,a4,a5
    5ee0:	00f12e23          	sw	a5,28(sp)
    5ee4:	100c8c63          	beqz	s9,5ffc <display.c.d42167d6+0x1a9>
    5ee8:	00000493          	li	s1,0
    5eec:	b75fe06f          	j	4a60 <game_run.constprop.0+0xec0>
    5ef0:	34c68793          	addi	a5,a3,844
    5ef4:	00068713          	mv	a4,a3
    5ef8:	03c12b03          	lw	s6,60(sp)
    5efc:	34c68693          	addi	a3,a3,844
    5f00:	0007a783          	lw	a5,0(a5)
    5f04:	34c70713          	addi	a4,a4,844
    5f08:	0446d583          	lhu	a1,68(a3)
    5f0c:	000126b7          	lui	a3,0x12
    5f10:	04674603          	lbu	a2,70(a4)
    5f14:	03512623          	sw	s5,44(sp)
    5f18:	000a0993          	mv	s3,s4
    5f1c:	00090a93          	mv	s5,s2
    5f20:	00000713          	li	a4,0
    5f24:	04868693          	addi	a3,a3,72 # 12048 <game_runtime.c.2bdd49bd+0x841d>
    5f28:	00007537          	lui	a0,0x7
    5f2c:	34c50513          	addi	a0,a0,844 # 734c <game>
    5f30:	00e50533          	add	a0,a0,a4
    5f34:	00050023          	sb	zero,0(a0)
    5f38:	00170713          	addi	a4,a4,1
    5f3c:	fed716e3          	bne	a4,a3,5f28 <display.c.d42167d6+0xd5>
    5f40:	00019737          	lui	a4,0x19
    5f44:	34c70713          	addi	a4,a4,844 # 1934c <game_runtime.c.2bdd49bd+0xf721>
    5f48:	00f72023          	sw	a5,0(a4)
    5f4c:	00079463          	bnez	a5,5f54 <display.c.d42167d6+0x101>
    5f50:	00100793          	li	a5,1
    5f54:	00019737          	lui	a4,0x19
    5f58:	34c70693          	addi	a3,a4,844 # 1934c <game_runtime.c.2bdd49bd+0xf721>
    5f5c:	00f6a223          	sw	a5,4(a3)
    5f60:	000017b7          	lui	a5,0x1
    5f64:	80078793          	addi	a5,a5,-2048 # 800 <CUSTOM2+0x7a5>
    5f68:	34c70713          	addi	a4,a4,844
    5f6c:	02f71b23          	sh	a5,54(a4)
    5f70:	000187b7          	lui	a5,0x18
    5f74:	34c78713          	addi	a4,a5,844 # 1834c <game_runtime.c.2bdd49bd+0xe721>
    5f78:	fff00693          	li	a3,-1
    5f7c:	7ff00793          	li	a5,2047
    5f80:	00f71023          	sh	a5,0(a4)
    5f84:	fff78793          	addi	a5,a5,-1
    5f88:	00270713          	addi	a4,a4,2
    5f8c:	fed79ae3          	bne	a5,a3,5f80 <display.c.d42167d6+0x12d>
    5f90:	f8b0c737          	lui	a4,0xf8b0c
    5f94:	ff872783          	lw	a5,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af1c58>
    5f98:	03012683          	lw	a3,48(sp)
    5f9c:	00019537          	lui	a0,0x19
    5fa0:	34c50813          	addi	a6,a0,844 # 1934c <game_runtime.c.2bdd49bd+0xf721>
    5fa4:	40d787b3          	sub	a5,a5,a3
    5fa8:	ff872683          	lw	a3,-8(a4)
    5fac:	0001e737          	lui	a4,0x1e
    5fb0:	02e82623          	sw	a4,44(a6)
    5fb4:	00024737          	lui	a4,0x24
    5fb8:	02e82823          	sw	a4,48(a6)
    5fbc:	30300713          	li	a4,771
    5fc0:	04e81023          	sh	a4,64(a6)
    5fc4:	02800713          	li	a4,40
    5fc8:	02e81e23          	sh	a4,60(a6)
    5fcc:	34c50713          	addi	a4,a0,844
    5fd0:	01a72823          	sw	s10,16(a4) # 24010 <__freertos_irq_stack_top+0x9c70>
    5fd4:	04b71223          	sh	a1,68(a4)
    5fd8:	04c70323          	sb	a2,70(a4)
    5fdc:	01c12703          	lw	a4,28(sp)
    5fe0:	00f707b3          	add	a5,a4,a5
    5fe4:	00f12e23          	sw	a5,28(sp)
    5fe8:	b04ff06f          	j	52ec <game_run.constprop.0+0x174c>
    5fec:	00c007b7          	lui	a5,0xc00
    5ff0:	00100713          	li	a4,1
    5ff4:	00e7a823          	sw	a4,16(a5) # c00010 <__freertos_irq_stack_top+0xbe5c70>
    5ff8:	ac5fe06f          	j	4abc <game_run.constprop.0+0xf1c>
    5ffc:	03512623          	sw	s5,44(sp)
    6000:	03c12b03          	lw	s6,60(sp)
    6004:	000a0993          	mv	s3,s4
    6008:	00090a93          	mv	s5,s2
    600c:	02012023          	sw	zero,32(sp)
    6010:	af8ff06f          	j	5308 <game_run.constprop.0+0x1768>
    6014:	ae040a63          	beqz	s0,5308 <game_run.constprop.0+0x1768>
    6018:	000b0413          	mv	s0,s6
    601c:	9f1fe06f          	j	4a0c <game_run.constprop.0+0xe6c>
    6020:	00800513          	li	a0,8
    6024:	8ecfd0ef          	jal	ra,3110 <stop>
    6028:	00700513          	li	a0,7
    602c:	8e4fd0ef          	jal	ra,3110 <stop>
    6030:	00600513          	li	a0,6
    6034:	8dcfd0ef          	jal	ra,3110 <stop>
    6038:	11012403          	lw	s0,272(sp)
    603c:	00147413          	andi	s0,s0,1
    6040:	af8ff06f          	j	5338 <game_run.constprop.0+0x1798>
    6044:	000197b7          	lui	a5,0x19
    6048:	34c78793          	addi	a5,a5,844 # 1934c <game_runtime.c.2bdd49bd+0xf721>
    604c:	0427c783          	lbu	a5,66(a5)
    6050:	ad779863          	bne	a5,s7,5320 <game_run.constprop.0+0x1780>
    6054:	000197b7          	lui	a5,0x19
    6058:	34c78793          	addi	a5,a5,844 # 1934c <game_runtime.c.2bdd49bd+0xf721>
    605c:	0437c783          	lbu	a5,67(a5)
    6060:	ad379063          	bne	a5,s3,5320 <game_run.constprop.0+0x1780>
    6064:	8edff06f          	j	5950 <game_run.constprop.0+0x1db0>
    6068:	fffc8c93          	addi	s9,s9,-1
    606c:	e79ff06f          	j	5ee4 <display.c.d42167d6+0x91>
    6070:	00e00513          	li	a0,14
    6074:	89cfd0ef          	jal	ra,3110 <stop>
    6078:	00100793          	li	a5,1
    607c:	3afa8323          	sb	a5,934(s5)
    6080:	fa8ff06f          	j	5828 <game_run.constprop.0+0x1c88>

00006084 <__udivdi3>:
    6084:	00060813          	mv	a6,a2
    6088:	00050893          	mv	a7,a0
    608c:	00058713          	mv	a4,a1
    6090:	0e069263          	bnez	a3,6174 <__udivdi3+0xf0>
    6094:	14c5f263          	bgeu	a1,a2,61d8 <__udivdi3+0x154>
    6098:	000107b7          	lui	a5,0x10
    609c:	20f66263          	bltu	a2,a5,62a0 <scene.c.9a8aed09+0x4d>
    60a0:	010007b7          	lui	a5,0x1000
    60a4:	00f637b3          	sltu	a5,a2,a5
    60a8:	40f007b3          	neg	a5,a5
    60ac:	ff87f793          	andi	a5,a5,-8
    60b0:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe5c78>
    60b4:	00f65333          	srl	t1,a2,a5
    60b8:	00001697          	auipc	a3,0x1
    60bc:	d9468693          	addi	a3,a3,-620 # 6e4c <__clz_tab>
    60c0:	006686b3          	add	a3,a3,t1
    60c4:	0006c683          	lbu	a3,0(a3)
    60c8:	02000313          	li	t1,32
    60cc:	00f687b3          	add	a5,a3,a5
    60d0:	40f306b3          	sub	a3,t1,a5
    60d4:	00f30c63          	beq	t1,a5,60ec <__udivdi3+0x68>
    60d8:	00d59733          	sll	a4,a1,a3
    60dc:	00f557b3          	srl	a5,a0,a5
    60e0:	00d61833          	sll	a6,a2,a3
    60e4:	00e7e733          	or	a4,a5,a4
    60e8:	00d518b3          	sll	a7,a0,a3
    60ec:	01085613          	srli	a2,a6,0x10
    60f0:	02c75533          	divu	a0,a4,a2
    60f4:	01081693          	slli	a3,a6,0x10
    60f8:	0106d693          	srli	a3,a3,0x10
    60fc:	0108d793          	srli	a5,a7,0x10
    6100:	02c77733          	remu	a4,a4,a2
    6104:	02a685b3          	mul	a1,a3,a0
    6108:	01071713          	slli	a4,a4,0x10
    610c:	00e7e7b3          	or	a5,a5,a4
    6110:	00b7fc63          	bgeu	a5,a1,6128 <__udivdi3+0xa4>
    6114:	00f807b3          	add	a5,a6,a5
    6118:	fff50713          	addi	a4,a0,-1
    611c:	0107e463          	bltu	a5,a6,6124 <__udivdi3+0xa0>
    6120:	40b7e263          	bltu	a5,a1,6524 <scene.c.9a8aed09+0x2d1>
    6124:	00070513          	mv	a0,a4
    6128:	40b787b3          	sub	a5,a5,a1
    612c:	02c7d733          	divu	a4,a5,a2
    6130:	01089893          	slli	a7,a7,0x10
    6134:	0108d893          	srli	a7,a7,0x10
    6138:	02c7f7b3          	remu	a5,a5,a2
    613c:	02e686b3          	mul	a3,a3,a4
    6140:	01079793          	slli	a5,a5,0x10
    6144:	00f8e8b3          	or	a7,a7,a5
    6148:	00d8fe63          	bgeu	a7,a3,6164 <__udivdi3+0xe0>
    614c:	011808b3          	add	a7,a6,a7
    6150:	fff70793          	addi	a5,a4,-1
    6154:	0108e663          	bltu	a7,a6,6160 <__udivdi3+0xdc>
    6158:	ffe70713          	addi	a4,a4,-2
    615c:	00d8e463          	bltu	a7,a3,6164 <__udivdi3+0xe0>
    6160:	00078713          	mv	a4,a5
    6164:	01051513          	slli	a0,a0,0x10
    6168:	00e56533          	or	a0,a0,a4
    616c:	00000593          	li	a1,0
    6170:	00008067          	ret
    6174:	00d5f863          	bgeu	a1,a3,6184 <__udivdi3+0x100>
    6178:	00000593          	li	a1,0
    617c:	00000513          	li	a0,0
    6180:	00008067          	ret
    6184:	000107b7          	lui	a5,0x10
    6188:	1ef6ea63          	bltu	a3,a5,637c <scene.c.9a8aed09+0x129>
    618c:	010007b7          	lui	a5,0x1000
    6190:	00f6b7b3          	sltu	a5,a3,a5
    6194:	40f007b3          	neg	a5,a5
    6198:	ff87f793          	andi	a5,a5,-8
    619c:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe5c78>
    61a0:	00f6d833          	srl	a6,a3,a5
    61a4:	00001717          	auipc	a4,0x1
    61a8:	ca870713          	addi	a4,a4,-856 # 6e4c <__clz_tab>
    61ac:	01070733          	add	a4,a4,a6
    61b0:	00074703          	lbu	a4,0(a4)
    61b4:	02000893          	li	a7,32
    61b8:	00f70733          	add	a4,a4,a5
    61bc:	40e88833          	sub	a6,a7,a4
    61c0:	1ee89663          	bne	a7,a4,63ac <scene.c.9a8aed09+0x159>
    61c4:	32b6e463          	bltu	a3,a1,64ec <scene.c.9a8aed09+0x299>
    61c8:	00c53533          	sltu	a0,a0,a2
    61cc:	00154513          	xori	a0,a0,1
    61d0:	00000593          	li	a1,0
    61d4:	00008067          	ret
    61d8:	0c060c63          	beqz	a2,62b0 <scene.c.9a8aed09+0x5d>
    61dc:	000107b7          	lui	a5,0x10
    61e0:	2ef67c63          	bgeu	a2,a5,64d8 <scene.c.9a8aed09+0x285>
    61e4:	10063713          	sltiu	a4,a2,256
    61e8:	00174713          	xori	a4,a4,1
    61ec:	00371713          	slli	a4,a4,0x3
    61f0:	00e656b3          	srl	a3,a2,a4
    61f4:	00001797          	auipc	a5,0x1
    61f8:	c5878793          	addi	a5,a5,-936 # 6e4c <__clz_tab>
    61fc:	00d787b3          	add	a5,a5,a3
    6200:	0007c783          	lbu	a5,0(a5)
    6204:	02000693          	li	a3,32
    6208:	00e787b3          	add	a5,a5,a4
    620c:	40f68eb3          	sub	t4,a3,a5
    6210:	0cf69463          	bne	a3,a5,62d8 <scene.c.9a8aed09+0x85>
    6214:	40c587b3          	sub	a5,a1,a2
    6218:	01065693          	srli	a3,a2,0x10
    621c:	01061613          	slli	a2,a2,0x10
    6220:	01065613          	srli	a2,a2,0x10
    6224:	00100593          	li	a1,1
    6228:	02d7d533          	divu	a0,a5,a3
    622c:	0108d713          	srli	a4,a7,0x10
    6230:	02d7f7b3          	remu	a5,a5,a3
    6234:	02c50333          	mul	t1,a0,a2
    6238:	01079793          	slli	a5,a5,0x10
    623c:	00f767b3          	or	a5,a4,a5
    6240:	0067fc63          	bgeu	a5,t1,6258 <scene.c.9a8aed09+0x5>
    6244:	00f807b3          	add	a5,a6,a5
    6248:	fff50713          	addi	a4,a0,-1
    624c:	0107e463          	bltu	a5,a6,6254 <scene.c.9a8aed09+0x1>
    6250:	2c67e463          	bltu	a5,t1,6518 <scene.c.9a8aed09+0x2c5>
    6254:	00070513          	mv	a0,a4
    6258:	406787b3          	sub	a5,a5,t1
    625c:	02d7d733          	divu	a4,a5,a3
    6260:	01089893          	slli	a7,a7,0x10
    6264:	0108d893          	srli	a7,a7,0x10
    6268:	02d7f7b3          	remu	a5,a5,a3
    626c:	02c70633          	mul	a2,a4,a2
    6270:	01079793          	slli	a5,a5,0x10
    6274:	00f8e8b3          	or	a7,a7,a5
    6278:	00c8fe63          	bgeu	a7,a2,6294 <scene.c.9a8aed09+0x41>
    627c:	011808b3          	add	a7,a6,a7
    6280:	fff70793          	addi	a5,a4,-1
    6284:	0108e663          	bltu	a7,a6,6290 <scene.c.9a8aed09+0x3d>
    6288:	ffe70713          	addi	a4,a4,-2
    628c:	00c8e463          	bltu	a7,a2,6294 <scene.c.9a8aed09+0x41>
    6290:	00078713          	mv	a4,a5
    6294:	01051513          	slli	a0,a0,0x10
    6298:	00e56533          	or	a0,a0,a4
    629c:	00008067          	ret
    62a0:	10063793          	sltiu	a5,a2,256
    62a4:	0017c793          	xori	a5,a5,1
    62a8:	00379793          	slli	a5,a5,0x3
    62ac:	e09ff06f          	j	60b4 <__udivdi3+0x30>
    62b0:	00000693          	li	a3,0
    62b4:	00001797          	auipc	a5,0x1
    62b8:	b9878793          	addi	a5,a5,-1128 # 6e4c <__clz_tab>
    62bc:	00d787b3          	add	a5,a5,a3
    62c0:	0007c783          	lbu	a5,0(a5)
    62c4:	00000713          	li	a4,0
    62c8:	02000693          	li	a3,32
    62cc:	00e787b3          	add	a5,a5,a4
    62d0:	40f68eb3          	sub	t4,a3,a5
    62d4:	f4f680e3          	beq	a3,a5,6214 <__udivdi3+0x190>
    62d8:	01d61833          	sll	a6,a2,t4
    62dc:	00f5d333          	srl	t1,a1,a5
    62e0:	01085693          	srli	a3,a6,0x10
    62e4:	02d35e33          	divu	t3,t1,a3
    62e8:	01081613          	slli	a2,a6,0x10
    62ec:	01d595b3          	sll	a1,a1,t4
    62f0:	01065613          	srli	a2,a2,0x10
    62f4:	00f557b3          	srl	a5,a0,a5
    62f8:	00b7e7b3          	or	a5,a5,a1
    62fc:	0107d713          	srli	a4,a5,0x10
    6300:	01d518b3          	sll	a7,a0,t4
    6304:	02d37333          	remu	t1,t1,a3
    6308:	03c605b3          	mul	a1,a2,t3
    630c:	01031313          	slli	t1,t1,0x10
    6310:	00676733          	or	a4,a4,t1
    6314:	00b77e63          	bgeu	a4,a1,6330 <scene.c.9a8aed09+0xdd>
    6318:	00e80733          	add	a4,a6,a4
    631c:	fffe0513          	addi	a0,t3,-1
    6320:	1f076463          	bltu	a4,a6,6508 <scene.c.9a8aed09+0x2b5>
    6324:	1eb77263          	bgeu	a4,a1,6508 <scene.c.9a8aed09+0x2b5>
    6328:	ffee0e13          	addi	t3,t3,-2
    632c:	01070733          	add	a4,a4,a6
    6330:	40b70733          	sub	a4,a4,a1
    6334:	02d75533          	divu	a0,a4,a3
    6338:	01079793          	slli	a5,a5,0x10
    633c:	0107d793          	srli	a5,a5,0x10
    6340:	02d77733          	remu	a4,a4,a3
    6344:	02a60333          	mul	t1,a2,a0
    6348:	01071713          	slli	a4,a4,0x10
    634c:	00e7e7b3          	or	a5,a5,a4
    6350:	0067fe63          	bgeu	a5,t1,636c <scene.c.9a8aed09+0x119>
    6354:	00f807b3          	add	a5,a6,a5
    6358:	fff50713          	addi	a4,a0,-1
    635c:	1907ee63          	bltu	a5,a6,64f8 <scene.c.9a8aed09+0x2a5>
    6360:	1867fc63          	bgeu	a5,t1,64f8 <scene.c.9a8aed09+0x2a5>
    6364:	ffe50513          	addi	a0,a0,-2
    6368:	010787b3          	add	a5,a5,a6
    636c:	010e1593          	slli	a1,t3,0x10
    6370:	406787b3          	sub	a5,a5,t1
    6374:	00a5e5b3          	or	a1,a1,a0
    6378:	eb1ff06f          	j	6228 <__udivdi3+0x1a4>
    637c:	1006b793          	sltiu	a5,a3,256
    6380:	0017c793          	xori	a5,a5,1
    6384:	00379793          	slli	a5,a5,0x3
    6388:	00f6d833          	srl	a6,a3,a5
    638c:	00001717          	auipc	a4,0x1
    6390:	ac070713          	addi	a4,a4,-1344 # 6e4c <__clz_tab>
    6394:	01070733          	add	a4,a4,a6
    6398:	00074703          	lbu	a4,0(a4)
    639c:	02000893          	li	a7,32
    63a0:	00f70733          	add	a4,a4,a5
    63a4:	40e88833          	sub	a6,a7,a4
    63a8:	e0e88ee3          	beq	a7,a4,61c4 <__udivdi3+0x140>
    63ac:	00e65e33          	srl	t3,a2,a4
    63b0:	010696b3          	sll	a3,a3,a6
    63b4:	00de6e33          	or	t3,t3,a3
    63b8:	00e5d8b3          	srl	a7,a1,a4
    63bc:	010e5e93          	srli	t4,t3,0x10
    63c0:	03d8d7b3          	divu	a5,a7,t4
    63c4:	010e1313          	slli	t1,t3,0x10
    63c8:	010595b3          	sll	a1,a1,a6
    63cc:	01035313          	srli	t1,t1,0x10
    63d0:	00e55733          	srl	a4,a0,a4
    63d4:	00b76733          	or	a4,a4,a1
    63d8:	01075693          	srli	a3,a4,0x10
    63dc:	01061633          	sll	a2,a2,a6
    63e0:	03d8f8b3          	remu	a7,a7,t4
    63e4:	02f305b3          	mul	a1,t1,a5
    63e8:	01089893          	slli	a7,a7,0x10
    63ec:	0116e6b3          	or	a3,a3,a7
    63f0:	00b6fe63          	bgeu	a3,a1,640c <scene.c.9a8aed09+0x1b9>
    63f4:	00de06b3          	add	a3,t3,a3
    63f8:	fff78893          	addi	a7,a5,-1
    63fc:	11c6ea63          	bltu	a3,t3,6510 <scene.c.9a8aed09+0x2bd>
    6400:	10b6f863          	bgeu	a3,a1,6510 <scene.c.9a8aed09+0x2bd>
    6404:	ffe78793          	addi	a5,a5,-2
    6408:	01c686b3          	add	a3,a3,t3
    640c:	40b686b3          	sub	a3,a3,a1
    6410:	03d6d5b3          	divu	a1,a3,t4
    6414:	01071713          	slli	a4,a4,0x10
    6418:	01075713          	srli	a4,a4,0x10
    641c:	03d6f6b3          	remu	a3,a3,t4
    6420:	02b308b3          	mul	a7,t1,a1
    6424:	01069693          	slli	a3,a3,0x10
    6428:	00d76733          	or	a4,a4,a3
    642c:	01177e63          	bgeu	a4,a7,6448 <scene.c.9a8aed09+0x1f5>
    6430:	00ee0733          	add	a4,t3,a4
    6434:	fff58693          	addi	a3,a1,-1
    6438:	0dc76463          	bltu	a4,t3,6500 <scene.c.9a8aed09+0x2ad>
    643c:	0d177263          	bgeu	a4,a7,6500 <scene.c.9a8aed09+0x2ad>
    6440:	ffe58593          	addi	a1,a1,-2
    6444:	01c70733          	add	a4,a4,t3
    6448:	01079793          	slli	a5,a5,0x10
    644c:	00010eb7          	lui	t4,0x10
    6450:	00b7e7b3          	or	a5,a5,a1
    6454:	fffe8693          	addi	a3,t4,-1 # ffff <game_runtime.c.2bdd49bd+0x63d4>
    6458:	00d7f5b3          	and	a1,a5,a3
    645c:	0107d313          	srli	t1,a5,0x10
    6460:	00d676b3          	and	a3,a2,a3
    6464:	01065613          	srli	a2,a2,0x10
    6468:	02d58e33          	mul	t3,a1,a3
    646c:	41170733          	sub	a4,a4,a7
    6470:	02d306b3          	mul	a3,t1,a3
    6474:	010e5893          	srli	a7,t3,0x10
    6478:	02c585b3          	mul	a1,a1,a2
    647c:	00d585b3          	add	a1,a1,a3
    6480:	00b885b3          	add	a1,a7,a1
    6484:	02c30333          	mul	t1,t1,a2
    6488:	00d5f463          	bgeu	a1,a3,6490 <scene.c.9a8aed09+0x23d>
    648c:	01d30333          	add	t1,t1,t4
    6490:	0105d693          	srli	a3,a1,0x10
    6494:	006686b3          	add	a3,a3,t1
    6498:	02d76a63          	bltu	a4,a3,64cc <scene.c.9a8aed09+0x279>
    649c:	00d70863          	beq	a4,a3,64ac <scene.c.9a8aed09+0x259>
    64a0:	00078513          	mv	a0,a5
    64a4:	00000593          	li	a1,0
    64a8:	00008067          	ret
    64ac:	000106b7          	lui	a3,0x10
    64b0:	fff68693          	addi	a3,a3,-1 # ffff <game_runtime.c.2bdd49bd+0x63d4>
    64b4:	00d5f733          	and	a4,a1,a3
    64b8:	01071713          	slli	a4,a4,0x10
    64bc:	00de7e33          	and	t3,t3,a3
    64c0:	01051533          	sll	a0,a0,a6
    64c4:	01c70733          	add	a4,a4,t3
    64c8:	fce57ce3          	bgeu	a0,a4,64a0 <scene.c.9a8aed09+0x24d>
    64cc:	fff78513          	addi	a0,a5,-1
    64d0:	00000593          	li	a1,0
    64d4:	00008067          	ret
    64d8:	010007b7          	lui	a5,0x1000
    64dc:	04f67a63          	bgeu	a2,a5,6530 <scene.c.9a8aed09+0x2dd>
    64e0:	01065693          	srli	a3,a2,0x10
    64e4:	01000713          	li	a4,16
    64e8:	d0dff06f          	j	61f4 <__udivdi3+0x170>
    64ec:	00000593          	li	a1,0
    64f0:	00100513          	li	a0,1
    64f4:	00008067          	ret
    64f8:	00070513          	mv	a0,a4
    64fc:	e71ff06f          	j	636c <scene.c.9a8aed09+0x119>
    6500:	00068593          	mv	a1,a3
    6504:	f45ff06f          	j	6448 <scene.c.9a8aed09+0x1f5>
    6508:	00050e13          	mv	t3,a0
    650c:	e25ff06f          	j	6330 <scene.c.9a8aed09+0xdd>
    6510:	00088793          	mv	a5,a7
    6514:	ef9ff06f          	j	640c <scene.c.9a8aed09+0x1b9>
    6518:	ffe50513          	addi	a0,a0,-2
    651c:	010787b3          	add	a5,a5,a6
    6520:	d39ff06f          	j	6258 <scene.c.9a8aed09+0x5>
    6524:	ffe50513          	addi	a0,a0,-2
    6528:	010787b3          	add	a5,a5,a6
    652c:	bfdff06f          	j	6128 <__udivdi3+0xa4>
    6530:	01865693          	srli	a3,a2,0x18
    6534:	01800713          	li	a4,24
    6538:	cbdff06f          	j	61f4 <__udivdi3+0x170>

0000653c <__umoddi3>:
    653c:	00060813          	mv	a6,a2
    6540:	00050893          	mv	a7,a0
    6544:	00058313          	mv	t1,a1
    6548:	00058713          	mv	a4,a1
    654c:	0c069a63          	bnez	a3,6620 <scene_bins.c.842c3950+0x3>
    6550:	12c5fe63          	bgeu	a1,a2,668c <scene_bins.c.842c3950+0x6f>
    6554:	000107b7          	lui	a5,0x10
    6558:	1ef66063          	bltu	a2,a5,6738 <scene_bins.c.842c3950+0x11b>
    655c:	010007b7          	lui	a5,0x1000
    6560:	00f637b3          	sltu	a5,a2,a5
    6564:	40f007b3          	neg	a5,a5
    6568:	ff87f793          	andi	a5,a5,-8
    656c:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe5c78>
    6570:	00f65333          	srl	t1,a2,a5
    6574:	00001697          	auipc	a3,0x1
    6578:	8d868693          	addi	a3,a3,-1832 # 6e4c <__clz_tab>
    657c:	006686b3          	add	a3,a3,t1
    6580:	0006c683          	lbu	a3,0(a3)
    6584:	02000313          	li	t1,32
    6588:	00f687b3          	add	a5,a3,a5
    658c:	40f306b3          	sub	a3,t1,a5
    6590:	00f30c63          	beq	t1,a5,65a8 <__umoddi3+0x6c>
    6594:	00d59733          	sll	a4,a1,a3
    6598:	00f557b3          	srl	a5,a0,a5
    659c:	00d61833          	sll	a6,a2,a3
    65a0:	00e7e733          	or	a4,a5,a4
    65a4:	00d518b3          	sll	a7,a0,a3
    65a8:	01085593          	srli	a1,a6,0x10
    65ac:	02b75633          	divu	a2,a4,a1
    65b0:	01081313          	slli	t1,a6,0x10
    65b4:	01035313          	srli	t1,t1,0x10
    65b8:	0108d793          	srli	a5,a7,0x10
    65bc:	02b77733          	remu	a4,a4,a1
    65c0:	02660633          	mul	a2,a2,t1
    65c4:	01071713          	slli	a4,a4,0x10
    65c8:	00e7e7b3          	or	a5,a5,a4
    65cc:	00c7f863          	bgeu	a5,a2,65dc <__umoddi3+0xa0>
    65d0:	00f807b3          	add	a5,a6,a5
    65d4:	0107e463          	bltu	a5,a6,65dc <__umoddi3+0xa0>
    65d8:	3cc7e463          	bltu	a5,a2,69a0 <scene_bins.c.842c3950+0x383>
    65dc:	40c787b3          	sub	a5,a5,a2
    65e0:	02b7d733          	divu	a4,a5,a1
    65e4:	01089513          	slli	a0,a7,0x10
    65e8:	01055513          	srli	a0,a0,0x10
    65ec:	02b7f7b3          	remu	a5,a5,a1
    65f0:	02670733          	mul	a4,a4,t1
    65f4:	01079793          	slli	a5,a5,0x10
    65f8:	00f56533          	or	a0,a0,a5
    65fc:	00e57a63          	bgeu	a0,a4,6610 <__umoddi3+0xd4>
    6600:	00a80533          	add	a0,a6,a0
    6604:	01056663          	bltu	a0,a6,6610 <__umoddi3+0xd4>
    6608:	00e57463          	bgeu	a0,a4,6610 <__umoddi3+0xd4>
    660c:	01050533          	add	a0,a0,a6
    6610:	40e50533          	sub	a0,a0,a4
    6614:	00d55533          	srl	a0,a0,a3
    6618:	00000593          	li	a1,0
    661c:	00008067          	ret
    6620:	00d5f463          	bgeu	a1,a3,6628 <scene_bins.c.842c3950+0xb>
    6624:	00008067          	ret
    6628:	000107b7          	lui	a5,0x10
    662c:	1cf6e863          	bltu	a3,a5,67fc <scene_bins.c.842c3950+0x1df>
    6630:	010007b7          	lui	a5,0x1000
    6634:	00f6b7b3          	sltu	a5,a3,a5
    6638:	40f007b3          	neg	a5,a5
    663c:	ff87f793          	andi	a5,a5,-8
    6640:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe5c78>
    6644:	00f6d833          	srl	a6,a3,a5
    6648:	00001717          	auipc	a4,0x1
    664c:	80470713          	addi	a4,a4,-2044 # 6e4c <__clz_tab>
    6650:	01070733          	add	a4,a4,a6
    6654:	00074703          	lbu	a4,0(a4)
    6658:	02000e13          	li	t3,32
    665c:	00f70733          	add	a4,a4,a5
    6660:	40ee0833          	sub	a6,t3,a4
    6664:	1cee1463          	bne	t3,a4,682c <scene_bins.c.842c3950+0x20f>
    6668:	00b6e463          	bltu	a3,a1,6670 <scene_bins.c.842c3950+0x53>
    666c:	00c56a63          	bltu	a0,a2,6680 <scene_bins.c.842c3950+0x63>
    6670:	40c508b3          	sub	a7,a0,a2
    6674:	40d586b3          	sub	a3,a1,a3
    6678:	01153333          	sltu	t1,a0,a7
    667c:	40668333          	sub	t1,a3,t1
    6680:	00088513          	mv	a0,a7
    6684:	00030593          	mv	a1,t1
    6688:	00008067          	ret
    668c:	0a060e63          	beqz	a2,6748 <scene_bins.c.842c3950+0x12b>
    6690:	000107b7          	lui	a5,0x10
    6694:	2ef67463          	bgeu	a2,a5,697c <scene_bins.c.842c3950+0x35f>
    6698:	10063713          	sltiu	a4,a2,256
    669c:	00174713          	xori	a4,a4,1
    66a0:	00371713          	slli	a4,a4,0x3
    66a4:	00e656b3          	srl	a3,a2,a4
    66a8:	00000797          	auipc	a5,0x0
    66ac:	7a478793          	addi	a5,a5,1956 # 6e4c <__clz_tab>
    66b0:	00d787b3          	add	a5,a5,a3
    66b4:	0007c783          	lbu	a5,0(a5)
    66b8:	02000313          	li	t1,32
    66bc:	00e787b3          	add	a5,a5,a4
    66c0:	40f306b3          	sub	a3,t1,a5
    66c4:	0af31663          	bne	t1,a5,6770 <scene_bins.c.842c3950+0x153>
    66c8:	40c58733          	sub	a4,a1,a2
    66cc:	01065313          	srli	t1,a2,0x10
    66d0:	01061613          	slli	a2,a2,0x10
    66d4:	01065613          	srli	a2,a2,0x10
    66d8:	026755b3          	divu	a1,a4,t1
    66dc:	0108d793          	srli	a5,a7,0x10
    66e0:	02677733          	remu	a4,a4,t1
    66e4:	02c585b3          	mul	a1,a1,a2
    66e8:	01071713          	slli	a4,a4,0x10
    66ec:	00e7e7b3          	or	a5,a5,a4
    66f0:	00b7fa63          	bgeu	a5,a1,6704 <scene_bins.c.842c3950+0xe7>
    66f4:	00f807b3          	add	a5,a6,a5
    66f8:	0107e663          	bltu	a5,a6,6704 <scene_bins.c.842c3950+0xe7>
    66fc:	00b7f463          	bgeu	a5,a1,6704 <scene_bins.c.842c3950+0xe7>
    6700:	010787b3          	add	a5,a5,a6
    6704:	40b787b3          	sub	a5,a5,a1
    6708:	0267d733          	divu	a4,a5,t1
    670c:	01089893          	slli	a7,a7,0x10
    6710:	0108d893          	srli	a7,a7,0x10
    6714:	0267f7b3          	remu	a5,a5,t1
    6718:	02c70733          	mul	a4,a4,a2
    671c:	01079513          	slli	a0,a5,0x10
    6720:	00a8e533          	or	a0,a7,a0
    6724:	ece56ee3          	bltu	a0,a4,6600 <__umoddi3+0xc4>
    6728:	40e50533          	sub	a0,a0,a4
    672c:	00d55533          	srl	a0,a0,a3
    6730:	00000593          	li	a1,0
    6734:	00008067          	ret
    6738:	10063793          	sltiu	a5,a2,256
    673c:	0017c793          	xori	a5,a5,1
    6740:	00379793          	slli	a5,a5,0x3
    6744:	e2dff06f          	j	6570 <__umoddi3+0x34>
    6748:	00000693          	li	a3,0
    674c:	00000797          	auipc	a5,0x0
    6750:	70078793          	addi	a5,a5,1792 # 6e4c <__clz_tab>
    6754:	00d787b3          	add	a5,a5,a3
    6758:	0007c783          	lbu	a5,0(a5)
    675c:	00000713          	li	a4,0
    6760:	02000313          	li	t1,32
    6764:	00e787b3          	add	a5,a5,a4
    6768:	40f306b3          	sub	a3,t1,a5
    676c:	f4f30ee3          	beq	t1,a5,66c8 <scene_bins.c.842c3950+0xab>
    6770:	00d61833          	sll	a6,a2,a3
    6774:	00f5de33          	srl	t3,a1,a5
    6778:	01085313          	srli	t1,a6,0x10
    677c:	026e5eb3          	divu	t4,t3,t1
    6780:	01081613          	slli	a2,a6,0x10
    6784:	00d595b3          	sll	a1,a1,a3
    6788:	00f55733          	srl	a4,a0,a5
    678c:	01065613          	srli	a2,a2,0x10
    6790:	00b76733          	or	a4,a4,a1
    6794:	01075793          	srli	a5,a4,0x10
    6798:	00d518b3          	sll	a7,a0,a3
    679c:	026e7e33          	remu	t3,t3,t1
    67a0:	02ce85b3          	mul	a1,t4,a2
    67a4:	010e1e13          	slli	t3,t3,0x10
    67a8:	01c7e7b3          	or	a5,a5,t3
    67ac:	00b7fa63          	bgeu	a5,a1,67c0 <scene_bins.c.842c3950+0x1a3>
    67b0:	00f807b3          	add	a5,a6,a5
    67b4:	0107e663          	bltu	a5,a6,67c0 <scene_bins.c.842c3950+0x1a3>
    67b8:	00b7f463          	bgeu	a5,a1,67c0 <scene_bins.c.842c3950+0x1a3>
    67bc:	010787b3          	add	a5,a5,a6
    67c0:	40b787b3          	sub	a5,a5,a1
    67c4:	0267d5b3          	divu	a1,a5,t1
    67c8:	01071713          	slli	a4,a4,0x10
    67cc:	01075713          	srli	a4,a4,0x10
    67d0:	0267f7b3          	remu	a5,a5,t1
    67d4:	02c585b3          	mul	a1,a1,a2
    67d8:	01079793          	slli	a5,a5,0x10
    67dc:	00f76733          	or	a4,a4,a5
    67e0:	00b77a63          	bgeu	a4,a1,67f4 <scene_bins.c.842c3950+0x1d7>
    67e4:	00e80733          	add	a4,a6,a4
    67e8:	01076663          	bltu	a4,a6,67f4 <scene_bins.c.842c3950+0x1d7>
    67ec:	00b77463          	bgeu	a4,a1,67f4 <scene_bins.c.842c3950+0x1d7>
    67f0:	01070733          	add	a4,a4,a6
    67f4:	40b70733          	sub	a4,a4,a1
    67f8:	ee1ff06f          	j	66d8 <scene_bins.c.842c3950+0xbb>
    67fc:	1006b793          	sltiu	a5,a3,256
    6800:	0017c793          	xori	a5,a5,1
    6804:	00379793          	slli	a5,a5,0x3
    6808:	00f6d833          	srl	a6,a3,a5
    680c:	00000717          	auipc	a4,0x0
    6810:	64070713          	addi	a4,a4,1600 # 6e4c <__clz_tab>
    6814:	01070733          	add	a4,a4,a6
    6818:	00074703          	lbu	a4,0(a4)
    681c:	02000e13          	li	t3,32
    6820:	00f70733          	add	a4,a4,a5
    6824:	40ee0833          	sub	a6,t3,a4
    6828:	e4ee00e3          	beq	t3,a4,6668 <scene_bins.c.842c3950+0x4b>
    682c:	010696b3          	sll	a3,a3,a6
    6830:	00e658b3          	srl	a7,a2,a4
    6834:	00d8e8b3          	or	a7,a7,a3
    6838:	00e5de33          	srl	t3,a1,a4
    683c:	0108df13          	srli	t5,a7,0x10
    6840:	03ee57b3          	divu	a5,t3,t5
    6844:	01089e93          	slli	t4,a7,0x10
    6848:	010ede93          	srli	t4,t4,0x10
    684c:	00e556b3          	srl	a3,a0,a4
    6850:	01051333          	sll	t1,a0,a6
    6854:	010595b3          	sll	a1,a1,a6
    6858:	00b6e5b3          	or	a1,a3,a1
    685c:	0105d693          	srli	a3,a1,0x10
    6860:	01061633          	sll	a2,a2,a6
    6864:	03ee7e33          	remu	t3,t3,t5
    6868:	02fe8533          	mul	a0,t4,a5
    686c:	010e1e13          	slli	t3,t3,0x10
    6870:	01c6e6b3          	or	a3,a3,t3
    6874:	00a6fe63          	bgeu	a3,a0,6890 <scene_bins.c.842c3950+0x273>
    6878:	00d886b3          	add	a3,a7,a3
    687c:	fff78e13          	addi	t3,a5,-1
    6880:	1116ec63          	bltu	a3,a7,6998 <scene_bins.c.842c3950+0x37b>
    6884:	10a6fa63          	bgeu	a3,a0,6998 <scene_bins.c.842c3950+0x37b>
    6888:	ffe78793          	addi	a5,a5,-2
    688c:	011686b3          	add	a3,a3,a7
    6890:	40a686b3          	sub	a3,a3,a0
    6894:	03e6d533          	divu	a0,a3,t5
    6898:	01059593          	slli	a1,a1,0x10
    689c:	0105d593          	srli	a1,a1,0x10
    68a0:	03e6f6b3          	remu	a3,a3,t5
    68a4:	02ae8eb3          	mul	t4,t4,a0
    68a8:	01069693          	slli	a3,a3,0x10
    68ac:	00d5e5b3          	or	a1,a1,a3
    68b0:	01d5fe63          	bgeu	a1,t4,68cc <scene_bins.c.842c3950+0x2af>
    68b4:	00b885b3          	add	a1,a7,a1
    68b8:	fff50693          	addi	a3,a0,-1
    68bc:	0d15ea63          	bltu	a1,a7,6990 <scene_bins.c.842c3950+0x373>
    68c0:	0dd5f863          	bgeu	a1,t4,6990 <scene_bins.c.842c3950+0x373>
    68c4:	ffe50513          	addi	a0,a0,-2
    68c8:	011585b3          	add	a1,a1,a7
    68cc:	01079693          	slli	a3,a5,0x10
    68d0:	000102b7          	lui	t0,0x10
    68d4:	00a6e6b3          	or	a3,a3,a0
    68d8:	fff28513          	addi	a0,t0,-1 # ffff <game_runtime.c.2bdd49bd+0x63d4>
    68dc:	00a6fe33          	and	t3,a3,a0
    68e0:	01065f93          	srli	t6,a2,0x10
    68e4:	0106d693          	srli	a3,a3,0x10
    68e8:	00a67533          	and	a0,a2,a0
    68ec:	02ae0f33          	mul	t5,t3,a0
    68f0:	41d585b3          	sub	a1,a1,t4
    68f4:	02a68533          	mul	a0,a3,a0
    68f8:	010f5793          	srli	a5,t5,0x10
    68fc:	03fe0e33          	mul	t3,t3,t6
    6900:	00ae0e33          	add	t3,t3,a0
    6904:	01c787b3          	add	a5,a5,t3
    6908:	03f686b3          	mul	a3,a3,t6
    690c:	00a7f463          	bgeu	a5,a0,6914 <scene_bins.c.842c3950+0x2f7>
    6910:	005686b3          	add	a3,a3,t0
    6914:	00010eb7          	lui	t4,0x10
    6918:	fffe8e93          	addi	t4,t4,-1 # ffff <game_runtime.c.2bdd49bd+0x63d4>
    691c:	01d7f533          	and	a0,a5,t4
    6920:	0107de13          	srli	t3,a5,0x10
    6924:	01051513          	slli	a0,a0,0x10
    6928:	01df7f33          	and	t5,t5,t4
    692c:	00de07b3          	add	a5,t3,a3
    6930:	01e50533          	add	a0,a0,t5
    6934:	02f5e863          	bltu	a1,a5,6964 <scene_bins.c.842c3950+0x347>
    6938:	02f58463          	beq	a1,a5,6960 <scene_bins.c.842c3950+0x343>
    693c:	40a30533          	sub	a0,t1,a0
    6940:	00a33333          	sltu	t1,t1,a0
    6944:	40f585b3          	sub	a1,a1,a5
    6948:	406585b3          	sub	a1,a1,t1
    694c:	00e59733          	sll	a4,a1,a4
    6950:	01055533          	srl	a0,a0,a6
    6954:	00a76533          	or	a0,a4,a0
    6958:	0105d5b3          	srl	a1,a1,a6
    695c:	00008067          	ret
    6960:	fca37ee3          	bgeu	t1,a0,693c <scene_bins.c.842c3950+0x31f>
    6964:	40c50633          	sub	a2,a0,a2
    6968:	00c53533          	sltu	a0,a0,a2
    696c:	011508b3          	add	a7,a0,a7
    6970:	411787b3          	sub	a5,a5,a7
    6974:	00060513          	mv	a0,a2
    6978:	fc5ff06f          	j	693c <scene_bins.c.842c3950+0x31f>
    697c:	010007b7          	lui	a5,0x1000
    6980:	02f67463          	bgeu	a2,a5,69a8 <scene_bins.c.842c3950+0x38b>
    6984:	01065693          	srli	a3,a2,0x10
    6988:	01000713          	li	a4,16
    698c:	d1dff06f          	j	66a8 <scene_bins.c.842c3950+0x8b>
    6990:	00068513          	mv	a0,a3
    6994:	f39ff06f          	j	68cc <scene_bins.c.842c3950+0x2af>
    6998:	000e0793          	mv	a5,t3
    699c:	ef5ff06f          	j	6890 <scene_bins.c.842c3950+0x273>
    69a0:	010787b3          	add	a5,a5,a6
    69a4:	c39ff06f          	j	65dc <__umoddi3+0xa0>
    69a8:	01865693          	srli	a3,a2,0x18
    69ac:	01800713          	li	a4,24
    69b0:	cf9ff06f          	j	66a8 <scene_bins.c.842c3950+0x8b>
