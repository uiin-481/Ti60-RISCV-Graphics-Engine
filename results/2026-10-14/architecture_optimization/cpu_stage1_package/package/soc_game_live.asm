
C:\Users\jinch\OneDrive\Competition\FPGA\Engine\build\platform_software\soc_game_live\soc_game_live.elf:     file format elf32-littleriscv


Disassembly of section .init:

00001000 <_start>:
    1000:	00005197          	auipc	gp,0x5
    1004:	4a018193          	addi	gp,gp,1184 # 64a0 <__global_pointer$>

00001008 <init>:
    1008:	00018117          	auipc	sp,0x18
    100c:	0f810113          	addi	sp,sp,248 # 19100 <__freertos_irq_stack_top>
    1010:	00004517          	auipc	a0,0x4
    1014:	70850513          	addi	a0,a0,1800 # 5718 <_data>
    1018:	00004597          	auipc	a1,0x4
    101c:	70058593          	addi	a1,a1,1792 # 5718 <_data>
    1020:	82418613          	addi	a2,gp,-2012 # 5cc4 <__bss_start>
    1024:	00c5fc63          	bgeu	a1,a2,103c <init+0x34>
    1028:	00052283          	lw	t0,0(a0)
    102c:	0055a023          	sw	t0,0(a1)
    1030:	00450513          	addi	a0,a0,4
    1034:	00458593          	addi	a1,a1,4
    1038:	fec5e8e3          	bltu	a1,a2,1028 <init+0x20>
    103c:	82418513          	addi	a0,gp,-2012 # 5cc4 <__bss_start>
    1040:	00017597          	auipc	a1,0x17
    1044:	0b858593          	addi	a1,a1,184 # 180f8 <_end>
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
    106c:	644010ef          	jal	ra,26b0 <game_run.constprop.0>

00001070 <engine_fill_submit>:
    1070:	00052303          	lw	t1,0(a0)
    1074:	324748b7          	lui	a7,0x32474
    1078:	34588893          	addi	a7,a7,837 # 32474345 <__freertos_irq_stack_top+0x3245b245>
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
    1150:	ffe80893          	addi	a7,a6,-2 # fffe <game_runtime.c.8c6d4d05+0x733e>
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
    11b4:	34570713          	addi	a4,a4,837 # 32474345 <__freertos_irq_stack_top+0x3245b245>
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

00001220 <engine_tiles_add>:
    1220:	24050663          	beqz	a0,146c <engine_tiles_add+0x24c>
    1224:	24058463          	beqz	a1,146c <engine_tiles_add+0x24c>
    1228:	00050813          	mv	a6,a0
    122c:	04852503          	lw	a0,72(a0)
    1230:	24051663          	bnez	a0,147c <engine_tiles_add+0x25c>
    1234:	03082e83          	lw	t4,48(a6)
    1238:	02882783          	lw	a5,40(a6)
    123c:	22fef463          	bgeu	t4,a5,1464 <engine_tiles_add+0x244>
    1240:	000e8863          	beqz	t4,1250 <engine_tiles_add+0x30>
    1244:	0085a703          	lw	a4,8(a1)
    1248:	03482783          	lw	a5,52(a6)
    124c:	20f76c63          	bltu	a4,a5,1464 <engine_tiles_add+0x244>
    1250:	0045d703          	lhu	a4,4(a1)
    1254:	01482683          	lw	a3,20(a6)
    1258:	00082783          	lw	a5,0(a6)
    125c:	01882e03          	lw	t3,24(a6)
    1260:	01c82f03          	lw	t5,28(a6)
    1264:	20d77063          	bgeu	a4,a3,1464 <engine_tiles_add+0x244>
    1268:	0075cf83          	lbu	t6,7(a1)
    126c:	00100693          	li	a3,1
    1270:	1ff6ea63          	bltu	a3,t6,1464 <engine_tiles_add+0x244>
    1274:	00571713          	slli	a4,a4,0x5
    1278:	00e787b3          	add	a5,a5,a4
    127c:	0087d703          	lhu	a4,8(a5)
    1280:	1e070263          	beqz	a4,1464 <engine_tiles_add+0x244>
    1284:	00a7d303          	lhu	t1,10(a5)
    1288:	1c030e63          	beqz	t1,1464 <engine_tiles_add+0x244>
    128c:	00e7c283          	lbu	t0,14(a5)
    1290:	00300693          	li	a3,3
    1294:	1c56e863          	bltu	a3,t0,1464 <engine_tiles_add+0x244>
    1298:	0007a683          	lw	a3,0(a5)
    129c:	07f6f693          	andi	a3,a3,127
    12a0:	1c069263          	bnez	a3,1464 <engine_tiles_add+0x244>
    12a4:	0047a603          	lw	a2,4(a5)
    12a8:	00f67693          	andi	a3,a2,15
    12ac:	1a069c63          	bnez	a3,1464 <engine_tiles_add+0x244>
    12b0:	00171693          	slli	a3,a4,0x1
    12b4:	1ad66863          	bltu	a2,a3,1464 <engine_tiles_add+0x244>
    12b8:	0147a683          	lw	a3,20(a5)
    12bc:	1a069463          	bnez	a3,1464 <engine_tiles_add+0x244>
    12c0:	0187a683          	lw	a3,24(a5)
    12c4:	1a069063          	bnez	a3,1464 <engine_tiles_add+0x244>
    12c8:	01c7a683          	lw	a3,28(a5)
    12cc:	18069c63          	bnez	a3,1464 <engine_tiles_add+0x244>
    12d0:	00059603          	lh	a2,0(a1)
    12d4:	ff010113          	addi	sp,sp,-16
    12d8:	00812623          	sw	s0,12(sp)
    12dc:	fff64693          	not	a3,a2
    12e0:	41f6d693          	srai	a3,a3,0x1f
    12e4:	00c70733          	add	a4,a4,a2
    12e8:	00259883          	lh	a7,2(a1)
    12ec:	00d67633          	and	a2,a2,a3
    12f0:	16ee4463          	blt	t3,a4,1458 <engine_tiles_add+0x238>
    12f4:	12e65a63          	bge	a2,a4,1428 <engine_tiles_add+0x208>
    12f8:	fff8c693          	not	a3,a7
    12fc:	41f6d693          	srai	a3,a3,0x1f
    1300:	01130e33          	add	t3,t1,a7
    1304:	00d8f8b3          	and	a7,a7,a3
    1308:	01cf5463          	bge	t5,t3,1310 <engine_tiles_add+0xf0>
    130c:	000f0e13          	mv	t3,t5
    1310:	11c8dc63          	bge	a7,t3,1428 <engine_tiles_add+0x208>
    1314:	40c70f33          	sub	t5,a4,a2
    1318:	411e0433          	sub	s0,t3,a7
    131c:	028f06b3          	mul	a3,t5,s0
    1320:	04082303          	lw	t1,64(a6)
    1324:	04482383          	lw	t2,68(a6)
    1328:	028f1f33          	mulh	t5,t5,s0
    132c:	00d306b3          	add	a3,t1,a3
    1330:	0066b333          	sltu	t1,a3,t1
    1334:	04d82023          	sw	a3,64(a6)
    1338:	01e386b3          	add	a3,t2,t5
    133c:	00d30333          	add	t1,t1,a3
    1340:	04682223          	sw	t1,68(a6)
    1344:	120f8863          	beqz	t6,1474 <engine_tiles_add+0x254>
    1348:	0065c783          	lbu	a5,6(a1)
    134c:	0022f693          	andi	a3,t0,2
    1350:	00068463          	beqz	a3,1358 <engine_tiles_add+0x138>
    1354:	0c078a63          	beqz	a5,1428 <engine_tiles_add+0x208>
    1358:	00100693          	li	a3,1
    135c:	00665f13          	srli	t5,a2,0x6
    1360:	fff70713          	addi	a4,a4,-1 # 4ffff <__freertos_irq_stack_top+0x36eff>
    1364:	0068d893          	srli	a7,a7,0x6
    1368:	fffe0e13          	addi	t3,t3,-1
    136c:	00675313          	srli	t1,a4,0x6
    1370:	006e5e13          	srli	t3,t3,0x6
    1374:	41e68733          	sub	a4,a3,t5
    1378:	411686b3          	sub	a3,a3,a7
    137c:	01c686b3          	add	a3,a3,t3
    1380:	00670733          	add	a4,a4,t1
    1384:	02d70733          	mul	a4,a4,a3
    1388:	01082783          	lw	a5,16(a6)
    138c:	0085a683          	lw	a3,8(a1)
    1390:	001e8613          	addi	a2,t4,1
    1394:	003e9e93          	slli	t4,t4,0x3
    1398:	02c82823          	sw	a2,48(a6)
    139c:	02d82a23          	sw	a3,52(a6)
    13a0:	01d787b3          	add	a5,a5,t4
    13a4:	fff00693          	li	a3,-1
    13a8:	00d7a023          	sw	a3,0(a5)
    13ac:	03882683          	lw	a3,56(a6)
    13b0:	02c82603          	lw	a2,44(a6)
    13b4:	40d60633          	sub	a2,a2,a3
    13b8:	0ce66463          	bltu	a2,a4,1480 <engine_tiles_add+0x260>
    13bc:	00e68633          	add	a2,a3,a4
    13c0:	01031693          	slli	a3,t1,0x10
    13c4:	010e1713          	slli	a4,t3,0x10
    13c8:	02c82c23          	sw	a2,56(a6)
    13cc:	01e6e6b3          	or	a3,a3,t5
    13d0:	01176733          	or	a4,a4,a7
    13d4:	00d7a023          	sw	a3,0(a5)
    13d8:	00e7a223          	sw	a4,4(a5)
    13dc:	071e6863          	bltu	t3,a7,144c <engine_tiles_add+0x22c>
    13e0:	03e36c63          	bltu	t1,t5,1418 <engine_tiles_add+0x1f8>
    13e4:	00c82583          	lw	a1,12(a6)
    13e8:	000f0713          	mv	a4,t5
    13ec:	02082783          	lw	a5,32(a6)
    13f0:	00070613          	mv	a2,a4
    13f4:	02f887b3          	mul	a5,a7,a5
    13f8:	00e787b3          	add	a5,a5,a4
    13fc:	00279793          	slli	a5,a5,0x2
    1400:	00f587b3          	add	a5,a1,a5
    1404:	0007a683          	lw	a3,0(a5)
    1408:	00170713          	addi	a4,a4,1
    140c:	00168693          	addi	a3,a3,1
    1410:	00d7a023          	sw	a3,0(a5)
    1414:	fc661ce3          	bne	a2,t1,13ec <engine_tiles_add+0x1cc>
    1418:	00188793          	addi	a5,a7,1 # 50001 <__freertos_irq_stack_top+0x36f01>
    141c:	03c88863          	beq	a7,t3,144c <engine_tiles_add+0x22c>
    1420:	00078893          	mv	a7,a5
    1424:	fbdff06f          	j	13e0 <engine_tiles_add+0x1c0>
    1428:	0085a683          	lw	a3,8(a1)
    142c:	01082703          	lw	a4,16(a6)
    1430:	001e8613          	addi	a2,t4,1
    1434:	003e9793          	slli	a5,t4,0x3
    1438:	00f707b3          	add	a5,a4,a5
    143c:	02c82823          	sw	a2,48(a6)
    1440:	02d82a23          	sw	a3,52(a6)
    1444:	fff00713          	li	a4,-1
    1448:	00e7a023          	sw	a4,0(a5)
    144c:	00c12403          	lw	s0,12(sp)
    1450:	01010113          	addi	sp,sp,16
    1454:	00008067          	ret
    1458:	000e0713          	mv	a4,t3
    145c:	fce656e3          	bge	a2,a4,1428 <engine_tiles_add+0x208>
    1460:	e99ff06f          	j	12f8 <engine_tiles_add+0xd8>
    1464:	ffe00793          	li	a5,-2
    1468:	04f82423          	sw	a5,72(a6)
    146c:	ffe00513          	li	a0,-2
    1470:	00008067          	ret
    1474:	00f7c783          	lbu	a5,15(a5)
    1478:	ed5ff06f          	j	134c <engine_tiles_add+0x12c>
    147c:	00008067          	ret
    1480:	ffc00793          	li	a5,-4
    1484:	04f82423          	sw	a5,72(a6)
    1488:	ffc00513          	li	a0,-4
    148c:	fc1ff06f          	j	144c <engine_tiles_add+0x22c>

00001490 <platform_snapshot>:
    1490:	00100793          	li	a5,1
    1494:	02f52823          	sw	a5,48(a0)
    1498:	0ff0000f          	fence
    149c:	03852703          	lw	a4,56(a0)
    14a0:	0f050693          	addi	a3,a0,240
    14a4:	01058793          	addi	a5,a1,16
    14a8:	00e5a423          	sw	a4,8(a1)
    14ac:	03c52803          	lw	a6,60(a0)
    14b0:	04052603          	lw	a2,64(a0)
    14b4:	04452703          	lw	a4,68(a0)
    14b8:	40b686b3          	sub	a3,a3,a1
    14bc:	00c5a223          	sw	a2,4(a1)
    14c0:	0105a023          	sw	a6,0(a1)
    14c4:	00e5a623          	sw	a4,12(a1)
    14c8:	09058613          	addi	a2,a1,144
    14cc:	00f68733          	add	a4,a3,a5
    14d0:	00072703          	lw	a4,0(a4)
    14d4:	00478793          	addi	a5,a5,4
    14d8:	fee7ae23          	sw	a4,-4(a5)
    14dc:	fec798e3          	bne	a5,a2,14cc <platform_snapshot+0x3c>
    14e0:	00008067          	ret

000014e4 <game_sweep>:
    14e4:	00050813          	mv	a6,a0
    14e8:	08a7de63          	bge	a5,a0,1584 <game_sweep+0xa0>
    14ec:	00000513          	li	a0,0
    14f0:	40f008b3          	neg	a7,a5
    14f4:	08c7c663          	blt	a5,a2,1580 <game_sweep+0x9c>
    14f8:	0ab7d063          	bge	a5,a1,1598 <game_sweep+0xb4>
    14fc:	00000513          	li	a0,0
    1500:	0ed7c663          	blt	a5,a3,15ec <game_sweep+0x108>
    1504:	41060333          	sub	t1,a2,a6
    1508:	40b68e33          	sub	t3,a3,a1
    150c:	026308b3          	mul	a7,t1,t1
    1510:	03ce0533          	mul	a0,t3,t3
    1514:	00a888b3          	add	a7,a7,a0
    1518:	02e70733          	mul	a4,a4,a4
    151c:	02f787b3          	mul	a5,a5,a5
    1520:	0a088263          	beqz	a7,15c4 <game_sweep+0xe0>
    1524:	02680533          	mul	a0,a6,t1
    1528:	03c58eb3          	mul	t4,a1,t3
    152c:	01d50533          	add	a0,a0,t4
    1530:	08055a63          	bgez	a0,15c4 <game_sweep+0xe0>
    1534:	40a00533          	neg	a0,a0
    1538:	0d155a63          	bge	a0,a7,160c <game_sweep+0x128>
    153c:	03c80833          	mul	a6,a6,t3
    1540:	00100513          	li	a0,1
    1544:	026585b3          	mul	a1,a1,t1
    1548:	40b80833          	sub	a6,a6,a1
    154c:	030816b3          	mulh	a3,a6,a6
    1550:	02f8a633          	mulhsu	a2,a7,a5
    1554:	03080833          	mul	a6,a6,a6
    1558:	031787b3          	mul	a5,a5,a7
    155c:	0ad66463          	bltu	a2,a3,1604 <game_sweep+0x120>
    1560:	0ac68063          	beq	a3,a2,1600 <game_sweep+0x11c>
    1564:	00151513          	slli	a0,a0,0x1
    1568:	00100793          	li	a5,1
    156c:	02e8a633          	mulhsu	a2,a7,a4
    1570:	03170733          	mul	a4,a4,a7
    1574:	08d66063          	bltu	a2,a3,15f4 <game_sweep+0x110>
    1578:	06c68c63          	beq	a3,a2,15f0 <game_sweep+0x10c>
    157c:	00f56533          	or	a0,a0,a5
    1580:	00008067          	ret
    1584:	40f008b3          	neg	a7,a5
    1588:	f71558e3          	bge	a0,a7,14f8 <game_sweep+0x14>
    158c:	00000513          	li	a0,0
    1590:	ff1648e3          	blt	a2,a7,1580 <game_sweep+0x9c>
    1594:	f6b7c4e3          	blt	a5,a1,14fc <game_sweep+0x18>
    1598:	f715d6e3          	bge	a1,a7,1504 <game_sweep+0x20>
    159c:	00000513          	li	a0,0
    15a0:	ff16c0e3          	blt	a3,a7,1580 <game_sweep+0x9c>
    15a4:	41060333          	sub	t1,a2,a6
    15a8:	40b68e33          	sub	t3,a3,a1
    15ac:	026308b3          	mul	a7,t1,t1
    15b0:	03ce0533          	mul	a0,t3,t3
    15b4:	00a888b3          	add	a7,a7,a0
    15b8:	02e70733          	mul	a4,a4,a4
    15bc:	02f787b3          	mul	a5,a5,a5
    15c0:	f60892e3          	bnez	a7,1524 <game_sweep+0x40>
    15c4:	02b585b3          	mul	a1,a1,a1
    15c8:	03080833          	mul	a6,a6,a6
    15cc:	00b80833          	add	a6,a6,a1
    15d0:	0107b7b3          	sltu	a5,a5,a6
    15d4:	0017c793          	xori	a5,a5,1
    15d8:	01073833          	sltu	a6,a4,a6
    15dc:	00179793          	slli	a5,a5,0x1
    15e0:	00184813          	xori	a6,a6,1
    15e4:	0107e533          	or	a0,a5,a6
    15e8:	00008067          	ret
    15ec:	00008067          	ret
    15f0:	f90776e3          	bgeu	a4,a6,157c <game_sweep+0x98>
    15f4:	00000793          	li	a5,0
    15f8:	00f56533          	or	a0,a0,a5
    15fc:	f85ff06f          	j	1580 <game_sweep+0x9c>
    1600:	f707f2e3          	bgeu	a5,a6,1564 <game_sweep+0x80>
    1604:	00000513          	li	a0,0
    1608:	f5dff06f          	j	1564 <game_sweep+0x80>
    160c:	02d686b3          	mul	a3,a3,a3
    1610:	02c60633          	mul	a2,a2,a2
    1614:	00d60633          	add	a2,a2,a3
    1618:	00c7b7b3          	sltu	a5,a5,a2
    161c:	0017c793          	xori	a5,a5,1
    1620:	00c73633          	sltu	a2,a4,a2
    1624:	00179793          	slli	a5,a5,0x1
    1628:	00164613          	xori	a2,a2,1
    162c:	00c7e533          	or	a0,a5,a2
    1630:	00008067          	ret

00001634 <_putchar_s>:
    1634:	00054683          	lbu	a3,0(a0)
    1638:	02068463          	beqz	a3,1660 <_putchar_s+0x2c>
    163c:	f8010737          	lui	a4,0xf8010
    1640:	00150513          	addi	a0,a0,1
    1644:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff6f04>
    1648:	0107d793          	srli	a5,a5,0x10
    164c:	0ff7f793          	zext.b	a5,a5
    1650:	fe078ae3          	beqz	a5,1644 <_putchar_s+0x10>
    1654:	00d72023          	sw	a3,0(a4)
    1658:	00054683          	lbu	a3,0(a0)
    165c:	fe0692e3          	bnez	a3,1640 <_putchar_s+0xc>
    1660:	00008067          	ret

00001664 <now>:
    1664:	f8b0c7b7          	lui	a5,0xf8b0c
    1668:	ff87a503          	lw	a0,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af2ef8>
    166c:	00008067          	ret

00001670 <work_size>:
    1670:	0a060663          	beqz	a2,171c <work_size+0xac>
    1674:	00461613          	slli	a2,a2,0x4
    1678:	00c58833          	add	a6,a1,a2
    167c:	000e18b7          	lui	a7,0xe1
    1680:	00000e13          	li	t3,0
    1684:	50000313          	li	t1,1280
    1688:	2d000e93          	li	t4,720
    168c:	0045d703          	lhu	a4,4(a1)
    1690:	00059603          	lh	a2,0(a1)
    1694:	00571713          	slli	a4,a4,0x5
    1698:	00e50733          	add	a4,a0,a4
    169c:	00875783          	lhu	a5,8(a4)
    16a0:	fff64693          	not	a3,a2
    16a4:	41f6d693          	srai	a3,a3,0x1f
    16a8:	00c787b3          	add	a5,a5,a2
    16ac:	00c6f6b3          	and	a3,a3,a2
    16b0:	00f35463          	bge	t1,a5,16b8 <work_size+0x48>
    16b4:	50000793          	li	a5,1280
    16b8:	04f6d663          	bge	a3,a5,1704 <work_size+0x94>
    16bc:	00259603          	lh	a2,2(a1)
    16c0:	40d787b3          	sub	a5,a5,a3
    16c4:	00a75683          	lhu	a3,10(a4)
    16c8:	fff64713          	not	a4,a2
    16cc:	41f75713          	srai	a4,a4,0x1f
    16d0:	00c686b3          	add	a3,a3,a2
    16d4:	00c77733          	and	a4,a4,a2
    16d8:	00ded463          	bge	t4,a3,16e0 <work_size+0x70>
    16dc:	2d000693          	li	a3,720
    16e0:	40e68633          	sub	a2,a3,a4
    16e4:	02d75063          	bge	a4,a3,1704 <work_size+0x94>
    16e8:	02f60733          	mul	a4,a2,a5
    16ec:	02f61633          	mulh	a2,a2,a5
    16f0:	00e887b3          	add	a5,a7,a4
    16f4:	0117b733          	sltu	a4,a5,a7
    16f8:	00078893          	mv	a7,a5
    16fc:	00ce0633          	add	a2,t3,a2
    1700:	00c70e33          	add	t3,a4,a2
    1704:	01058593          	addi	a1,a1,16
    1708:	f8b812e3          	bne	a6,a1,168c <work_size+0x1c>
    170c:	000e0463          	beqz	t3,1714 <work_size+0xa4>
    1710:	fff00893          	li	a7,-1
    1714:	00088513          	mv	a0,a7
    1718:	00008067          	ret
    171c:	000e1537          	lui	a0,0xe1
    1720:	00008067          	ret

00001724 <engine_tiles_begin.constprop.0>:
    1724:	ffe00813          	li	a6,-2
    1728:	05052423          	sw	a6,72(a0) # e1048 <__freertos_irq_stack_top+0xc7f48>
    172c:	02052823          	sw	zero,48(a0)
    1730:	02052a23          	sw	zero,52(a0)
    1734:	02052c23          	sw	zero,56(a0)
    1738:	00070813          	mv	a6,a4
    173c:	08069263          	bnez	a3,17c0 <engine_tiles_begin.constprop.0+0x9c>
    1740:	08070c63          	beqz	a4,17d8 <engine_tiles_begin.constprop.0+0xb4>
    1744:	08078a63          	beqz	a5,17d8 <engine_tiles_begin.constprop.0+0xb4>
    1748:	02d52423          	sw	a3,40(a0)
    174c:	50000693          	li	a3,1280
    1750:	00d52c23          	sw	a3,24(a0)
    1754:	2d000693          	li	a3,720
    1758:	00d52e23          	sw	a3,28(a0)
    175c:	01400693          	li	a3,20
    1760:	f81088b7          	lui	a7,0xf8108
    1764:	02d52023          	sw	a3,32(a0)
    1768:	0f000693          	li	a3,240
    176c:	3c088713          	addi	a4,a7,960 # f81083c0 <__freertos_irq_stack_top+0xf80ef2c0>
    1770:	00c52a23          	sw	a2,20(a0)
    1774:	02d52223          	sw	a3,36(a0)
    1778:	00f52423          	sw	a5,8(a0)
    177c:	000e1637          	lui	a2,0xe1
    1780:	000087b7          	lui	a5,0x8
    1784:	00000693          	li	a3,0
    1788:	02f52623          	sw	a5,44(a0)
    178c:	00b52023          	sw	a1,0(a0)
    1790:	01052223          	sw	a6,4(a0)
    1794:	01152623          	sw	a7,12(a0)
    1798:	00e52823          	sw	a4,16(a0)
    179c:	04c52023          	sw	a2,64(a0)
    17a0:	04d52223          	sw	a3,68(a0)
    17a4:	04052423          	sw	zero,72(a0)
    17a8:	f81087b7          	lui	a5,0xf8108
    17ac:	0007a023          	sw	zero,0(a5) # f8108000 <__freertos_irq_stack_top+0xf80eef00>
    17b0:	00478793          	addi	a5,a5,4
    17b4:	fee79ce3          	bne	a5,a4,17ac <engine_tiles_begin.constprop.0+0x88>
    17b8:	00000513          	li	a0,0
    17bc:	00008067          	ret
    17c0:	00058c63          	beqz	a1,17d8 <engine_tiles_begin.constprop.0+0xb4>
    17c4:	00070a63          	beqz	a4,17d8 <engine_tiles_begin.constprop.0+0xb4>
    17c8:	00078863          	beqz	a5,17d8 <engine_tiles_begin.constprop.0+0xb4>
    17cc:	00001737          	lui	a4,0x1
    17d0:	87270713          	addi	a4,a4,-1934 # 872 <CUSTOM2+0x817>
    17d4:	f6d77ae3          	bgeu	a4,a3,1748 <engine_tiles_begin.constprop.0+0x24>
    17d8:	ffe00513          	li	a0,-2
    17dc:	00008067          	ret

000017e0 <game_spawn.constprop.0.isra.0>:
    17e0:	00300893          	li	a7,3
    17e4:	1308e263          	bltu	a7,a6,1908 <game_spawn.constprop.0.isra.0+0x128>
    17e8:	000108b7          	lui	a7,0x10
    17ec:	01150e33          	add	t3,a0,a7
    17f0:	0005c337          	lui	t1,0x5c
    17f4:	11c36a63          	bltu	t1,t3,1908 <game_spawn.constprop.0.isra.0+0x128>
    17f8:	011588b3          	add	a7,a1,a7
    17fc:	0004d337          	lui	t1,0x4d
    1800:	11136463          	bltu	t1,a7,1908 <game_spawn.constprop.0.isra.0+0x128>
    1804:	00004337          	lui	t1,0x4
    1808:	00660e33          	add	t3,a2,t1
    180c:	000088b7          	lui	a7,0x8
    1810:	0fc8ec63          	bltu	a7,t3,1908 <game_spawn.constprop.0.isra.0+0x128>
    1814:	00668333          	add	t1,a3,t1
    1818:	0e68e863          	bltu	a7,t1,1908 <game_spawn.constprop.0.isra.0+0x128>
    181c:	00006eb7          	lui	t4,0x6
    1820:	0ace8e93          	addi	t4,t4,172 # 60ac <game>
    1824:	00012e37          	lui	t3,0x12
    1828:	01ce8e33          	add	t3,t4,t3
    182c:	036e5303          	lhu	t1,54(t3) # 12036 <game_runtime.c.8c6d4d05+0x9376>
    1830:	0c030e63          	beqz	t1,190c <game_spawn.constprop.0.isra.0+0x12c>
    1834:	fff30313          	addi	t1,t1,-1 # 3fff <game_run.constprop.0+0x194f>
    1838:	01031f13          	slli	t5,t1,0x10
    183c:	00009337          	lui	t1,0x9
    1840:	010f5f13          	srli	t5,t5,0x10
    1844:	80030313          	addi	t1,t1,-2048 # 8800 <game_visual.c.75de00fc+0x37e>
    1848:	006f0333          	add	t1,t5,t1
    184c:	00131313          	slli	t1,t1,0x1
    1850:	006e8333          	add	t1,t4,t1
    1854:	00035383          	lhu	t2,0(t1)
    1858:	ff010113          	addi	sp,sp,-16
    185c:	00812623          	sw	s0,12(sp)
    1860:	00539f93          	slli	t6,t2,0x5
    1864:	01fe8333          	add	t1,t4,t6
    1868:	01032283          	lw	t0,16(t1)
    186c:	00200437          	lui	s0,0x200
    1870:	fff40413          	addi	s0,s0,-1 # 1fffff <__freertos_irq_stack_top+0x1e6eff>
    1874:	00128293          	addi	t0,t0,1
    1878:	0282f2b3          	remu	t0,t0,s0
    187c:	00e31a23          	sh	a4,20(t1)
    1880:	00006737          	lui	a4,0x6
    1884:	00d32623          	sw	a3,12(t1)
    1888:	010f8f93          	addi	t6,t6,16
    188c:	00881813          	slli	a6,a6,0x8
    1890:	0b670713          	addi	a4,a4,182 # 60b6 <platform.c.c65b650e+0x4>
    1894:	000066b7          	lui	a3,0x6
    1898:	03ee1b23          	sh	t5,54(t3)
    189c:	00a32023          	sw	a0,0(t1)
    18a0:	00b32223          	sw	a1,4(t1)
    18a4:	00c32423          	sw	a2,8(t1)
    18a8:	00031b23          	sh	zero,22(t1)
    18ac:	00ef8733          	add	a4,t6,a4
    18b0:	0107e7b3          	or	a5,a5,a6
    18b4:	0b868693          	addi	a3,a3,184 # 60b8 <platform.c.c65b650e+0x6>
    18b8:	00df8fb3          	add	t6,t6,a3
    18bc:	00c12403          	lw	s0,12(sp)
    18c0:	00100693          	li	a3,1
    18c4:	00532823          	sw	t0,16(t1)
    18c8:	00f71023          	sh	a5,0(a4)
    18cc:	000f9023          	sh	zero,0(t6)
    18d0:	034e5703          	lhu	a4,52(t3)
    18d4:	01ce2783          	lw	a5,28(t3)
    18d8:	00d30f23          	sb	a3,30(t1)
    18dc:	011708b3          	add	a7,a4,a7
    18e0:	00189893          	slli	a7,a7,0x1
    18e4:	00170693          	addi	a3,a4,1
    18e8:	011e8eb3          	add	t4,t4,a7
    18ec:	00178793          	addi	a5,a5,1
    18f0:	00e31c23          	sh	a4,24(t1)
    18f4:	02de1a23          	sh	a3,52(t3)
    18f8:	007e9023          	sh	t2,0(t4)
    18fc:	00fe2e23          	sw	a5,28(t3)
    1900:	01010113          	addi	sp,sp,16
    1904:	00008067          	ret
    1908:	00008067          	ret
    190c:	020e2783          	lw	a5,32(t3)
    1910:	00178793          	addi	a5,a5,1
    1914:	02fe2023          	sw	a5,32(t3)
    1918:	00008067          	ret

0000191c <emit.constprop.0>:
    191c:	04058e13          	addi	t3,a1,64
    1920:	00058793          	mv	a5,a1
    1924:	040e7893          	andi	a7,t3,64
    1928:	00050813          	mv	a6,a0
    192c:	00869593          	slli	a1,a3,0x8
    1930:	00861513          	slli	a0,a2,0x8
    1934:	03f7f313          	andi	t1,a5,63
    1938:	00088663          	beqz	a7,1944 <emit.constprop.0+0x28>
    193c:	04000693          	li	a3,64
    1940:	40668333          	sub	t1,a3,t1
    1944:	000068b7          	lui	a7,0x6
    1948:	95488893          	addi	a7,a7,-1708 # 5954 <sine>
    194c:	00131313          	slli	t1,t1,0x1
    1950:	00688333          	add	t1,a7,t1
    1954:	080e7e13          	andi	t3,t3,128
    1958:	00031603          	lh	a2,0(t1)
    195c:	000e0463          	beqz	t3,1964 <emit.constprop.0+0x48>
    1960:	40c00633          	neg	a2,a2
    1964:	0407f693          	andi	a3,a5,64
    1968:	02e60633          	mul	a2,a2,a4
    196c:	03f7f313          	andi	t1,a5,63
    1970:	00068663          	beqz	a3,197c <emit.constprop.0+0x60>
    1974:	04000693          	li	a3,64
    1978:	40668333          	sub	t1,a3,t1
    197c:	00131313          	slli	t1,t1,0x1
    1980:	006888b3          	add	a7,a7,t1
    1984:	0807f793          	andi	a5,a5,128
    1988:	00089683          	lh	a3,0(a7)
    198c:	00078463          	beqz	a5,1994 <emit.constprop.0+0x78>
    1990:	40d006b3          	neg	a3,a3
    1994:	02e686b3          	mul	a3,a3,a4
    1998:	0ff87813          	zext.b	a6,a6
    199c:	00000793          	li	a5,0
    19a0:	1e000713          	li	a4,480
    19a4:	e3dff06f          	j	17e0 <game_spawn.constprop.0.isra.0>

000019a8 <bsp_printf>:
    19a8:	f9010113          	addi	sp,sp,-112
    19ac:	05212023          	sw	s2,64(sp)
    19b0:	04112623          	sw	ra,76(sp)
    19b4:	04812423          	sw	s0,72(sp)
    19b8:	04912223          	sw	s1,68(sp)
    19bc:	03312e23          	sw	s3,60(sp)
    19c0:	03412c23          	sw	s4,56(sp)
    19c4:	03512a23          	sw	s5,52(sp)
    19c8:	00050913          	mv	s2,a0
    19cc:	00054503          	lbu	a0,0(a0)
    19d0:	06f12223          	sw	a5,100(sp)
    19d4:	05410793          	addi	a5,sp,84
    19d8:	04b12a23          	sw	a1,84(sp)
    19dc:	04c12c23          	sw	a2,88(sp)
    19e0:	04d12e23          	sw	a3,92(sp)
    19e4:	06e12023          	sw	a4,96(sp)
    19e8:	07012423          	sw	a6,104(sp)
    19ec:	07112623          	sw	a7,108(sp)
    19f0:	00f12623          	sw	a5,12(sp)
    19f4:	04050263          	beqz	a0,1a38 <bsp_printf+0x90>
    19f8:	00006a37          	lui	s4,0x6
    19fc:	00000493          	li	s1,0
    1a00:	02500993          	li	s3,37
    1a04:	02000a93          	li	s5,32
    1a08:	87ca0a13          	addi	s4,s4,-1924 # 587c <_data+0x164>
    1a0c:	f8010437          	lui	s0,0xf8010
    1a10:	05350663          	beq	a0,s3,1a5c <bsp_printf+0xb4>
    1a14:	00442783          	lw	a5,4(s0) # f8010004 <__freertos_irq_stack_top+0xf7ff6f04>
    1a18:	0107d793          	srli	a5,a5,0x10
    1a1c:	0ff7f793          	zext.b	a5,a5
    1a20:	fe078ae3          	beqz	a5,1a14 <bsp_printf+0x6c>
    1a24:	00a42023          	sw	a0,0(s0)
    1a28:	00148493          	addi	s1,s1,1
    1a2c:	009907b3          	add	a5,s2,s1
    1a30:	0007c503          	lbu	a0,0(a5)
    1a34:	fc051ee3          	bnez	a0,1a10 <bsp_printf+0x68>
    1a38:	04c12083          	lw	ra,76(sp)
    1a3c:	04812403          	lw	s0,72(sp)
    1a40:	04412483          	lw	s1,68(sp)
    1a44:	04012903          	lw	s2,64(sp)
    1a48:	03c12983          	lw	s3,60(sp)
    1a4c:	03812a03          	lw	s4,56(sp)
    1a50:	03412a83          	lw	s5,52(sp)
    1a54:	07010113          	addi	sp,sp,112
    1a58:	00008067          	ret
    1a5c:	00148493          	addi	s1,s1,1
    1a60:	009907b3          	add	a5,s2,s1
    1a64:	0007c783          	lbu	a5,0(a5)
    1a68:	fc0780e3          	beqz	a5,1a28 <bsp_printf+0x80>
    1a6c:	fa878793          	addi	a5,a5,-88
    1a70:	0ff7f793          	zext.b	a5,a5
    1a74:	fefae4e3          	bltu	s5,a5,1a5c <bsp_printf+0xb4>
    1a78:	00279793          	slli	a5,a5,0x2
    1a7c:	014787b3          	add	a5,a5,s4
    1a80:	0007a783          	lw	a5,0(a5)
    1a84:	00078067          	jr	a5
    1a88:	00c12783          	lw	a5,12(sp)
    1a8c:	000055b7          	lui	a1,0x5
    1a90:	01c00693          	li	a3,28
    1a94:	0007a803          	lw	a6,0(a5)
    1a98:	00478793          	addi	a5,a5,4
    1a9c:	00f12623          	sw	a5,12(sp)
    1aa0:	76458593          	addi	a1,a1,1892 # 5764 <_data+0x4c>
    1aa4:	f8010737          	lui	a4,0xf8010
    1aa8:	ffc00513          	li	a0,-4
    1aac:	00d857b3          	srl	a5,a6,a3
    1ab0:	00f7f793          	andi	a5,a5,15
    1ab4:	00f587b3          	add	a5,a1,a5
    1ab8:	0007c603          	lbu	a2,0(a5)
    1abc:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff6f04>
    1ac0:	0107d793          	srli	a5,a5,0x10
    1ac4:	0ff7f793          	zext.b	a5,a5
    1ac8:	fe078ae3          	beqz	a5,1abc <bsp_printf+0x114>
    1acc:	00c72023          	sw	a2,0(a4)
    1ad0:	ffc68693          	addi	a3,a3,-4
    1ad4:	fca69ce3          	bne	a3,a0,1aac <bsp_printf+0x104>
    1ad8:	f51ff06f          	j	1a28 <bsp_printf+0x80>
    1adc:	00c12783          	lw	a5,12(sp)
    1ae0:	0007a503          	lw	a0,0(a5)
    1ae4:	00478793          	addi	a5,a5,4
    1ae8:	00f12623          	sw	a5,12(sp)
    1aec:	b49ff0ef          	jal	ra,1634 <_putchar_s>
    1af0:	f39ff06f          	j	1a28 <bsp_printf+0x80>
    1af4:	00005537          	lui	a0,0x5
    1af8:	71850513          	addi	a0,a0,1816 # 5718 <_data>
    1afc:	b39ff0ef          	jal	ra,1634 <_putchar_s>
    1b00:	f29ff06f          	j	1a28 <bsp_printf+0x80>
    1b04:	00c12703          	lw	a4,12(sp)
    1b08:	00072783          	lw	a5,0(a4)
    1b0c:	00470713          	addi	a4,a4,4
    1b10:	00e12623          	sw	a4,12(sp)
    1b14:	0c07ce63          	bltz	a5,1bf0 <bsp_printf+0x248>
    1b18:	01010593          	addi	a1,sp,16
    1b1c:	00058713          	mv	a4,a1
    1b20:	00a00613          	li	a2,10
    1b24:	00079463          	bnez	a5,1b2c <bsp_printf+0x184>
    1b28:	0ab71063          	bne	a4,a1,1bc8 <bsp_printf+0x220>
    1b2c:	02c7e6b3          	rem	a3,a5,a2
    1b30:	00170713          	addi	a4,a4,1
    1b34:	03068693          	addi	a3,a3,48
    1b38:	02c7c7b3          	div	a5,a5,a2
    1b3c:	fed70fa3          	sb	a3,-1(a4)
    1b40:	fe5ff06f          	j	1b24 <bsp_printf+0x17c>
    1b44:	00c12783          	lw	a5,12(sp)
    1b48:	f8010737          	lui	a4,0xf8010
    1b4c:	0007a683          	lw	a3,0(a5)
    1b50:	00478793          	addi	a5,a5,4
    1b54:	00f12623          	sw	a5,12(sp)
    1b58:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff6f04>
    1b5c:	0107d793          	srli	a5,a5,0x10
    1b60:	0ff7f793          	zext.b	a5,a5
    1b64:	fe078ae3          	beqz	a5,1b58 <bsp_printf+0x1b0>
    1b68:	0ff6f793          	zext.b	a5,a3
    1b6c:	00f72023          	sw	a5,0(a4)
    1b70:	eb9ff06f          	j	1a28 <bsp_printf+0x80>
    1b74:	00c12783          	lw	a5,12(sp)
    1b78:	000055b7          	lui	a1,0x5
    1b7c:	01c00693          	li	a3,28
    1b80:	0007a803          	lw	a6,0(a5)
    1b84:	00478793          	addi	a5,a5,4
    1b88:	00f12623          	sw	a5,12(sp)
    1b8c:	77858593          	addi	a1,a1,1912 # 5778 <_data+0x60>
    1b90:	f8010737          	lui	a4,0xf8010
    1b94:	ffc00513          	li	a0,-4
    1b98:	00d857b3          	srl	a5,a6,a3
    1b9c:	00f7f793          	andi	a5,a5,15
    1ba0:	00f587b3          	add	a5,a1,a5
    1ba4:	0007c603          	lbu	a2,0(a5)
    1ba8:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf7ff6f04>
    1bac:	0107d793          	srli	a5,a5,0x10
    1bb0:	0ff7f793          	zext.b	a5,a5
    1bb4:	fe078ae3          	beqz	a5,1ba8 <bsp_printf+0x200>
    1bb8:	00c72023          	sw	a2,0(a4)
    1bbc:	ffc68693          	addi	a3,a3,-4
    1bc0:	fca69ce3          	bne	a3,a0,1b98 <bsp_printf+0x1f0>
    1bc4:	e65ff06f          	j	1a28 <bsp_printf+0x80>
    1bc8:	f80106b7          	lui	a3,0xf8010
    1bcc:	fff74603          	lbu	a2,-1(a4)
    1bd0:	fff70713          	addi	a4,a4,-1
    1bd4:	0046a783          	lw	a5,4(a3) # f8010004 <__freertos_irq_stack_top+0xf7ff6f04>
    1bd8:	0107d793          	srli	a5,a5,0x10
    1bdc:	0ff7f793          	zext.b	a5,a5
    1be0:	fe078ae3          	beqz	a5,1bd4 <bsp_printf+0x22c>
    1be4:	00c6a023          	sw	a2,0(a3)
    1be8:	feb712e3          	bne	a4,a1,1bcc <bsp_printf+0x224>
    1bec:	e3dff06f          	j	1a28 <bsp_printf+0x80>
    1bf0:	f80106b7          	lui	a3,0xf8010
    1bf4:	0046a703          	lw	a4,4(a3) # f8010004 <__freertos_irq_stack_top+0xf7ff6f04>
    1bf8:	01075713          	srli	a4,a4,0x10
    1bfc:	0ff77713          	zext.b	a4,a4
    1c00:	fe070ae3          	beqz	a4,1bf4 <bsp_printf+0x24c>
    1c04:	02d00713          	li	a4,45
    1c08:	00e6a023          	sw	a4,0(a3)
    1c0c:	40f007b3          	neg	a5,a5
    1c10:	f09ff06f          	j	1b18 <bsp_printf+0x170>

00001c14 <stop>:
    1c14:	00050593          	mv	a1,a0
    1c18:	00005537          	lui	a0,0x5
    1c1c:	ff010113          	addi	sp,sp,-16
    1c20:	78c50513          	addi	a0,a0,1932 # 578c <_data+0x74>
    1c24:	00112623          	sw	ra,12(sp)
    1c28:	d81ff0ef          	jal	ra,19a8 <bsp_printf>
    1c2c:	00000013          	nop
    1c30:	00000013          	nop
    1c34:	ff9ff06f          	j	1c2c <stop+0x18>

00001c38 <service_frame>:
    1c38:	01452783          	lw	a5,20(a0)
    1c3c:	fb010113          	addi	sp,sp,-80
    1c40:	04812423          	sw	s0,72(sp)
    1c44:	04112623          	sw	ra,76(sp)
    1c48:	04912223          	sw	s1,68(sp)
    1c4c:	05212023          	sw	s2,64(sp)
    1c50:	03312e23          	sw	s3,60(sp)
    1c54:	03412c23          	sw	s4,56(sp)
    1c58:	03512a23          	sw	s5,52(sp)
    1c5c:	03612823          	sw	s6,48(sp)
    1c60:	03712623          	sw	s7,44(sp)
    1c64:	03812423          	sw	s8,40(sp)
    1c68:	03912223          	sw	s9,36(sp)
    1c6c:	03a12023          	sw	s10,32(sp)
    1c70:	01b12e23          	sw	s11,28(sp)
    1c74:	00050413          	mv	s0,a0
    1c78:	08078463          	beqz	a5,1d00 <service_frame+0xc8>
    1c7c:	01052903          	lw	s2,16(a0)
    1c80:	01852703          	lw	a4,24(a0)
    1c84:	82818493          	addi	s1,gp,-2008 # 5cc8 <slots>
    1c88:	00391793          	slli	a5,s2,0x3
    1c8c:	00f486b3          	add	a3,s1,a5
    1c90:	0006a683          	lw	a3,0(a3)
    1c94:	24071863          	bnez	a4,1ee4 <service_frame+0x2ac>
    1c98:	02452603          	lw	a2,36(a0)
    1c9c:	00052703          	lw	a4,0(a0)
    1ca0:	00891993          	slli	s3,s2,0x8
    1ca4:	4c060663          	beqz	a2,2170 <service_frame+0x538>
    1ca8:	00c72683          	lw	a3,12(a4)
    1cac:	013489b3          	add	s3,s1,s3
    1cb0:	00f487b3          	add	a5,s1,a5
    1cb4:	0016f693          	andi	a3,a3,1
    1cb8:	0007a783          	lw	a5,0(a5)
    1cbc:	0a89a603          	lw	a2,168(s3)
    1cc0:	0a09a583          	lw	a1,160(s3)
    1cc4:	00442503          	lw	a0,4(s0)
    1cc8:	0c069263          	bnez	a3,1d8c <service_frame+0x154>
    1ccc:	03872683          	lw	a3,56(a4)
    1cd0:	02d79463          	bne	a5,a3,1cf8 <service_frame+0xc0>
    1cd4:	03872683          	lw	a3,56(a4)
    1cd8:	40f686b3          	sub	a3,a3,a5
    1cdc:	0a06c863          	bltz	a3,1d8c <service_frame+0x154>
    1ce0:	0ff0000f          	fence
    1ce4:	08472683          	lw	a3,132(a4)
    1ce8:	08072703          	lw	a4,128(a4)
    1cec:	04068c63          	beqz	a3,1d44 <service_frame+0x10c>
    1cf0:	40e78733          	sub	a4,a5,a4
    1cf4:	04074863          	bltz	a4,1d44 <service_frame+0x10c>
    1cf8:	00b00513          	li	a0,11
    1cfc:	f19ff0ef          	jal	ra,1c14 <stop>
    1d00:	03452783          	lw	a5,52(a0)
    1d04:	08079c63          	bnez	a5,1d9c <service_frame+0x164>
    1d08:	04c12083          	lw	ra,76(sp)
    1d0c:	04812403          	lw	s0,72(sp)
    1d10:	04412483          	lw	s1,68(sp)
    1d14:	04012903          	lw	s2,64(sp)
    1d18:	03c12983          	lw	s3,60(sp)
    1d1c:	03812a03          	lw	s4,56(sp)
    1d20:	03412a83          	lw	s5,52(sp)
    1d24:	03012b03          	lw	s6,48(sp)
    1d28:	02c12b83          	lw	s7,44(sp)
    1d2c:	02812c03          	lw	s8,40(sp)
    1d30:	02412c83          	lw	s9,36(sp)
    1d34:	02012d03          	lw	s10,32(sp)
    1d38:	01c12d83          	lw	s11,28(sp)
    1d3c:	05010113          	addi	sp,sp,80
    1d40:	00008067          	ret
    1d44:	06452703          	lw	a4,100(a0)
    1d48:	fae788e3          	beq	a5,a4,1cf8 <service_frame+0xc0>
    1d4c:	00852703          	lw	a4,8(a0)
    1d50:	00177693          	andi	a3,a4,1
    1d54:	fa0682e3          	beqz	a3,1cf8 <service_frame+0xc0>
    1d58:	00277713          	andi	a4,a4,2
    1d5c:	02070863          	beqz	a4,1d8c <service_frame+0x154>
    1d60:	00259593          	slli	a1,a1,0x2
    1d64:	0025d593          	srli	a1,a1,0x2
    1d68:	01e61613          	slli	a2,a2,0x1e
    1d6c:	02f52823          	sw	a5,48(a0)
    1d70:	00b66633          	or	a2,a2,a1
    1d74:	02c52a23          	sw	a2,52(a0)
    1d78:	0ff0000f          	fence
    1d7c:	00100793          	li	a5,1
    1d80:	02f52c23          	sw	a5,56(a0)
    1d84:	0ff0000f          	fence
    1d88:	00f42c23          	sw	a5,24(s0)
    1d8c:	03442783          	lw	a5,52(s0)
    1d90:	f6078ce3          	beqz	a5,1d08 <service_frame+0xd0>
    1d94:	01442783          	lw	a5,20(s0)
    1d98:	f60798e3          	bnez	a5,1d08 <service_frame+0xd0>
    1d9c:	00442783          	lw	a5,4(s0)
    1da0:	03042a03          	lw	s4,48(s0)
    1da4:	00042603          	lw	a2,0(s0)
    1da8:	0087a703          	lw	a4,8(a5)
    1dac:	00177693          	andi	a3,a4,1
    1db0:	70068663          	beqz	a3,24bc <service_frame+0x884>
    1db4:	00277713          	andi	a4,a4,2
    1db8:	f40708e3          	beqz	a4,1d08 <service_frame+0xd0>
    1dbc:	001a1993          	slli	s3,s4,0x1
    1dc0:	0287a683          	lw	a3,40(a5)
    1dc4:	01498733          	add	a4,s3,s4
    1dc8:	82818493          	addi	s1,gp,-2008 # 5cc8 <slots>
    1dcc:	00471713          	slli	a4,a4,0x4
    1dd0:	00e48933          	add	s2,s1,a4
    1dd4:	36d92c23          	sw	a3,888(s2)
    1dd8:	00c7a583          	lw	a1,12(a5)
    1ddc:	36b92e23          	sw	a1,892(s2)
    1de0:	0107a583          	lw	a1,16(a5)
    1de4:	38b92023          	sw	a1,896(s2)
    1de8:	01c7a583          	lw	a1,28(a5)
    1dec:	38b92223          	sw	a1,900(s2)
    1df0:	02c7a783          	lw	a5,44(a5)
    1df4:	6cf6f463          	bgeu	a3,a5,24bc <service_frame+0x884>
    1df8:	100005b7          	lui	a1,0x10000
    1dfc:	6cf5e063          	bltu	a1,a5,24bc <service_frame+0x884>
    1e00:	00c62583          	lw	a1,12(a2) # e100c <__freertos_irq_stack_top+0xc7f0c>
    1e04:	0015f593          	andi	a1,a1,1
    1e08:	f00590e3          	bnez	a1,1d08 <service_frame+0xd0>
    1e0c:	04d62023          	sw	a3,64(a2)
    1e10:	04f62223          	sw	a5,68(a2)
    1e14:	0ff0000f          	fence
    1e18:	00c62783          	lw	a5,12(a2)
    1e1c:	0017f793          	andi	a5,a5,1
    1e20:	ee0794e3          	bnez	a5,1d08 <service_frame+0xd0>
    1e24:	37848c13          	addi	s8,s1,888
    1e28:	00100d13          	li	s10,1
    1e2c:	00ec0c33          	add	s8,s8,a4
    1e30:	07a62e23          	sw	s10,124(a2)
    1e34:	0ff0000f          	fence
    1e38:	00842503          	lw	a0,8(s0)
    1e3c:	2a048593          	addi	a1,s1,672
    1e40:	f8b0c7b7          	lui	a5,0xf8b0c
    1e44:	ff87ab83          	lw	s7,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af2ef8>
    1e48:	e48ff0ef          	jal	ra,1490 <platform_snapshot>
    1e4c:	03042b03          	lw	s6,48(s0)
    1e50:	00042a83          	lw	s5,0(s0)
    1e54:	00810693          	addi	a3,sp,8
    1e58:	003b1b13          	slli	s6,s6,0x3
    1e5c:	01648cb3          	add	s9,s1,s6
    1e60:	000c8613          	mv	a2,s9
    1e64:	000c0593          	mv	a1,s8
    1e68:	000a8513          	mv	a0,s5
    1e6c:	abcff0ef          	jal	ra,1128 <validate>
    1e70:	06051663          	bnez	a0,1edc <service_frame+0x2a4>
    1e74:	3a794783          	lbu	a5,935(s2)
    1e78:	06079263          	bnez	a5,1edc <service_frame+0x2a4>
    1e7c:	088aa683          	lw	a3,136(s5)
    1e80:	3a694703          	lbu	a4,934(s2)
    1e84:	00800793          	li	a5,8
    1e88:	40d787b3          	sub	a5,a5,a3
    1e8c:	50071263          	bnez	a4,2390 <service_frame+0x758>
    1e90:	04fd7663          	bgeu	s10,a5,1edc <service_frame+0x2a4>
    1e94:	014985b3          	add	a1,s3,s4
    1e98:	00459593          	slli	a1,a1,0x4
    1e9c:	00b485b3          	add	a1,s1,a1
    1ea0:	3a45d783          	lhu	a5,932(a1) # 100003a4 <__freertos_irq_stack_top+0xffe72a4>
    1ea4:	3845a703          	lw	a4,900(a1)
    1ea8:	3805a683          	lw	a3,896(a1)
    1eac:	37c5a603          	lw	a2,892(a1)
    1eb0:	3785a583          	lw	a1,888(a1)
    1eb4:	00c10813          	addi	a6,sp,12
    1eb8:	000a8513          	mv	a0,s5
    1ebc:	9b4ff0ef          	jal	ra,1070 <engine_fill_submit>
    1ec0:	00051e63          	bnez	a0,1edc <service_frame+0x2a4>
    1ec4:	00810693          	addi	a3,sp,8
    1ec8:	000c8613          	mv	a2,s9
    1ecc:	000c0593          	mv	a1,s8
    1ed0:	000a8513          	mv	a0,s5
    1ed4:	a54ff0ef          	jal	ra,1128 <validate>
    1ed8:	4c050063          	beqz	a0,2398 <service_frame+0x760>
    1edc:	01000513          	li	a0,16
    1ee0:	d35ff0ef          	jal	ra,1c14 <stop>
    1ee4:	00452783          	lw	a5,4(a0)
    1ee8:	05c7a703          	lw	a4,92(a5)
    1eec:	5c071c63          	bnez	a4,24c4 <service_frame+0x88c>
    1ef0:	0607a703          	lw	a4,96(a5)
    1ef4:	5c071863          	bnez	a4,24c4 <service_frame+0x88c>
    1ef8:	0087a703          	lw	a4,8(a5)
    1efc:	02077713          	andi	a4,a4,32
    1f00:	e80706e3          	beqz	a4,1d8c <service_frame+0x154>
    1f04:	0447a703          	lw	a4,68(a5)
    1f08:	e8d712e3          	bne	a4,a3,1d8c <service_frame+0x154>
    1f0c:	0ff0000f          	fence
    1f10:	0407a703          	lw	a4,64(a5)
    1f14:	01052a03          	lw	s4,16(a0)
    1f18:	0687ac03          	lw	s8,104(a5)
    1f1c:	0487a603          	lw	a2,72(a5)
    1f20:	04c7a683          	lw	a3,76(a5)
    1f24:	0507ab03          	lw	s6,80(a5)
    1f28:	0547ab83          	lw	s7,84(a5)
    1f2c:	f8b0c7b7          	lui	a5,0xf8b0c
    1f30:	02052583          	lw	a1,32(a0)
    1f34:	ff87aa83          	lw	s5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af2ef8>
    1f38:	00452703          	lw	a4,4(a0)
    1f3c:	008a1a13          	slli	s4,s4,0x8
    1f40:	014487b3          	add	a5,s1,s4
    1f44:	40ba8ab3          	sub	s5,s5,a1
    1f48:	16c7ac23          	sw	a2,376(a5)
    1f4c:	0d57a823          	sw	s5,208(a5)
    1f50:	16d7ae23          	sw	a3,380(a5)
    1f54:	1967a023          	sw	s6,384(a5)
    1f58:	1977a223          	sw	s7,388(a5)
    1f5c:	05872683          	lw	a3,88(a4)
    1f60:	00c52503          	lw	a0,12(a0)
    1f64:	0a07a903          	lw	s2,160(a5)
    1f68:	0ed7a623          	sw	a3,236(a5)
    1f6c:	05c72683          	lw	a3,92(a4)
    1f70:	3604a603          	lw	a2,864(s1)
    1f74:	0a048593          	addi	a1,s1,160
    1f78:	0ed7a823          	sw	a3,240(a5)
    1f7c:	06072703          	lw	a4,96(a4)
    1f80:	3524a823          	sw	s2,848(s1)
    1f84:	34d4ac23          	sw	a3,856(s1)
    1f88:	0ee7aa23          	sw	a4,244(a5)
    1f8c:	34e4ae23          	sw	a4,860(s1)
    1f90:	014589b3          	add	s3,a1,s4
    1f94:	3a060e63          	beqz	a2,2350 <service_frame+0x718>
    1f98:	0fc7a783          	lw	a5,252(a5)
    1f9c:	3704a603          	lw	a2,880(s1)
    1fa0:	3744a683          	lw	a3,884(s1)
    1fa4:	3644a703          	lw	a4,868(s1)
    1fa8:	00c78633          	add	a2,a5,a2
    1fac:	00f637b3          	sltu	a5,a2,a5
    1fb0:	00d786b3          	add	a3,a5,a3
    1fb4:	00170c93          	addi	s9,a4,1
    1fb8:	36c4a823          	sw	a2,880(s1)
    1fbc:	36d4aa23          	sw	a3,884(s1)
    1fc0:	3794a223          	sw	s9,868(s1)
    1fc4:	0a0c0863          	beqz	s8,2074 <service_frame+0x43c>
    1fc8:	3684ad03          	lw	s10,872(s1)
    1fcc:	36c4a783          	lw	a5,876(s1)
    1fd0:	41ab0d33          	sub	s10,s6,s10
    1fd4:	01ab3733          	sltu	a4,s6,s10
    1fd8:	40fb87b3          	sub	a5,s7,a5
    1fdc:	40e78db3          	sub	s11,a5,a4
    1fe0:	00e79463          	bne	a5,a4,1fe8 <service_frame+0x3b0>
    1fe4:	098d6863          	bltu	s10,s8,2074 <service_frame+0x43c>
    1fe8:	00d667b3          	or	a5,a2,a3
    1fec:	08078463          	beqz	a5,2074 <service_frame+0x43c>
    1ff0:	01f69793          	slli	a5,a3,0x1f
    1ff4:	00165713          	srli	a4,a2,0x1
    1ff8:	02ac85b3          	mul	a1,s9,a0
    1ffc:	00e7e733          	or	a4,a5,a4
    2000:	0016d813          	srli	a6,a3,0x1
    2004:	02acb7b3          	mulhu	a5,s9,a0
    2008:	00e58533          	add	a0,a1,a4
    200c:	00b535b3          	sltu	a1,a0,a1
    2010:	010787b3          	add	a5,a5,a6
    2014:	00f585b3          	add	a1,a1,a5
    2018:	5d1020ef          	jal	ra,4de8 <__udivdi3>
    201c:	039c0733          	mul	a4,s8,s9
    2020:	01fd9693          	slli	a3,s11,0x1f
    2024:	001d5793          	srli	a5,s10,0x1
    2028:	00f6e7b3          	or	a5,a3,a5
    202c:	34a4a423          	sw	a0,840(s1)
    2030:	001dd593          	srli	a1,s11,0x1
    2034:	000d0613          	mv	a2,s10
    2038:	000d8693          	mv	a3,s11
    203c:	039c3c33          	mulhu	s8,s8,s9
    2040:	00f70533          	add	a0,a4,a5
    2044:	00e53733          	sltu	a4,a0,a4
    2048:	00bc05b3          	add	a1,s8,a1
    204c:	00b705b3          	add	a1,a4,a1
    2050:	599020ef          	jal	ra,4de8 <__udivdi3>
    2054:	00000793          	li	a5,0
    2058:	00000813          	li	a6,0
    205c:	34a4a623          	sw	a0,844(s1)
    2060:	3764a423          	sw	s6,872(s1)
    2064:	3774a623          	sw	s7,876(s1)
    2068:	36f4a823          	sw	a5,880(s1)
    206c:	3704aa23          	sw	a6,884(s1)
    2070:	3604a223          	sw	zero,868(s1)
    2074:	014486b3          	add	a3,s1,s4
    2078:	0b86a603          	lw	a2,184(a3)
    207c:	0c46a783          	lw	a5,196(a3)
    2080:	0c86a703          	lw	a4,200(a3)
    2084:	0cc6a503          	lw	a0,204(a3)
    2088:	00f607b3          	add	a5,a2,a5
    208c:	00e78733          	add	a4,a5,a4
    2090:	00f735b3          	sltu	a1,a4,a5
    2094:	00c7b633          	sltu	a2,a5,a2
    2098:	00a708b3          	add	a7,a4,a0
    209c:	00c58633          	add	a2,a1,a2
    20a0:	00e8b733          	sltu	a4,a7,a4
    20a4:	00c70733          	add	a4,a4,a2
    20a8:	0d86a583          	lw	a1,216(a3)
    20ac:	00100813          	li	a6,1
    20b0:	00071463          	bnez	a4,20b8 <service_frame+0x480>
    20b4:	0115b833          	sltu	a6,a1,a7
    20b8:	01448633          	add	a2,s1,s4
    20bc:	10062703          	lw	a4,256(a2)
    20c0:	10c62e03          	lw	t3,268(a2)
    20c4:	10862303          	lw	t1,264(a2)
    20c8:	11062883          	lw	a7,272(a2)
    20cc:	01c70733          	add	a4,a4,t3
    20d0:	00f5b7b3          	sltu	a5,a1,a5
    20d4:	00670733          	add	a4,a4,t1
    20d8:	0d06ae23          	sw	a6,220(a3)
    20dc:	0ef62023          	sw	a5,224(a2)
    20e0:	01170733          	add	a4,a4,a7
    20e4:	00155693          	srli	a3,a0,0x1
    20e8:	00e6f663          	bgeu	a3,a4,20f4 <service_frame+0x4bc>
    20ec:	0027e793          	ori	a5,a5,2
    20f0:	0ef62023          	sw	a5,224(a2)
    20f4:	00a5fa63          	bgeu	a1,a0,2108 <service_frame+0x4d0>
    20f8:	01448733          	add	a4,s1,s4
    20fc:	0e072783          	lw	a5,224(a4)
    2100:	0047e793          	ori	a5,a5,4
    2104:	0ef72023          	sw	a5,224(a4)
    2108:	0155fa63          	bgeu	a1,s5,211c <service_frame+0x4e4>
    210c:	01448733          	add	a4,s1,s4
    2110:	0e072783          	lw	a5,224(a4)
    2114:	0087e793          	ori	a5,a5,8
    2118:	0ef72023          	sw	a5,224(a4)
    211c:	fff90613          	addi	a2,s2,-1
    2120:	7ff67613          	andi	a2,a2,2047
    2124:	00861613          	slli	a2,a2,0x8
    2128:	00a00537          	lui	a0,0xa00
    212c:	41360633          	sub	a2,a2,s3
    2130:	04050713          	addi	a4,a0,64 # a00040 <__freertos_irq_stack_top+0x9e6f40>
    2134:	00098793          	mv	a5,s3
    2138:	10098593          	addi	a1,s3,256
    213c:	00e60633          	add	a2,a2,a4
    2140:	0007a683          	lw	a3,0(a5)
    2144:	00f60733          	add	a4,a2,a5
    2148:	00478793          	addi	a5,a5,4
    214c:	00d72023          	sw	a3,0(a4)
    2150:	fef598e3          	bne	a1,a5,2140 <service_frame+0x508>
    2154:	0330000f          	fence	rw,rw
    2158:	01448a33          	add	s4,s1,s4
    215c:	0a0a2783          	lw	a5,160(s4)
    2160:	00f52623          	sw	a5,12(a0)
    2164:	00042a23          	sw	zero,20(s0)
    2168:	00042c23          	sw	zero,24(s0)
    216c:	c21ff06f          	j	1d8c <service_frame+0x154>
    2170:	03872783          	lw	a5,56(a4)
    2174:	40d787b3          	sub	a5,a5,a3
    2178:	b807c8e3          	bltz	a5,1d08 <service_frame+0xd0>
    217c:	0ff0000f          	fence
    2180:	08472783          	lw	a5,132(a4)
    2184:	08072703          	lw	a4,128(a4)
    2188:	1a079c63          	bnez	a5,2340 <service_frame+0x708>
    218c:	02442783          	lw	a5,36(s0)
    2190:	01042903          	lw	s2,16(s0)
    2194:	32079c63          	bnez	a5,24cc <service_frame+0x894>
    2198:	f8b0c7b7          	lui	a5,0xf8b0c
    219c:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af2ef8>
    21a0:	00842503          	lw	a0,8(s0)
    21a4:	01048593          	addi	a1,s1,16
    21a8:	02f42023          	sw	a5,32(s0)
    21ac:	ae4ff0ef          	jal	ra,1490 <platform_snapshot>
    21b0:	02042a83          	lw	s5,32(s0)
    21b4:	01c42a03          	lw	s4,28(s0)
    21b8:	00891993          	slli	s3,s2,0x8
    21bc:	013487b3          	add	a5,s1,s3
    21c0:	414a8933          	sub	s2,s5,s4
    21c4:	0a048513          	addi	a0,s1,160
    21c8:	05898693          	addi	a3,s3,88
    21cc:	0d27a623          	sw	s2,204(a5)
    21d0:	2b048613          	addi	a2,s1,688
    21d4:	02048793          	addi	a5,s1,32
    21d8:	00d506b3          	add	a3,a0,a3
    21dc:	0007a703          	lw	a4,0(a5)
    21e0:	00062583          	lw	a1,0(a2)
    21e4:	00478793          	addi	a5,a5,4
    21e8:	00460613          	addi	a2,a2,4
    21ec:	40b70733          	sub	a4,a4,a1
    21f0:	00e6a023          	sw	a4,0(a3)
    21f4:	00468693          	addi	a3,a3,4
    21f8:	fef512e3          	bne	a0,a5,21dc <service_frame+0x5a4>
    21fc:	013487b3          	add	a5,s1,s3
    2200:	0b47ab03          	lw	s6,180(a5)
    2204:	0d47ab83          	lw	s7,212(a5)
    2208:	000b0613          	mv	a2,s6
    220c:	120b0663          	beqz	s6,2338 <service_frame+0x700>
    2210:	00891793          	slli	a5,s2,0x8
    2214:	00c78533          	add	a0,a5,a2
    2218:	00f537b3          	sltu	a5,a0,a5
    221c:	01895713          	srli	a4,s2,0x18
    2220:	00153593          	seqz	a1,a0
    2224:	00e787b3          	add	a5,a5,a4
    2228:	00000693          	li	a3,0
    222c:	fff50513          	addi	a0,a0,-1
    2230:	40b785b3          	sub	a1,a5,a1
    2234:	3b5020ef          	jal	ra,4de8 <__udivdi3>
    2238:	00058463          	beqz	a1,2240 <service_frame+0x608>
    223c:	fff00513          	li	a0,-1
    2240:	3304a683          	lw	a3,816(s1)
    2244:	0c068e63          	beqz	a3,2320 <service_frame+0x6e8>
    2248:	3344a603          	lw	a2,820(s1)
    224c:	fff00813          	li	a6,-1
    2250:	00361593          	slli	a1,a2,0x3
    2254:	40c58733          	sub	a4,a1,a2
    2258:	00a707b3          	add	a5,a4,a0
    225c:	00e5b5b3          	sltu	a1,a1,a4
    2260:	01d65613          	srli	a2,a2,0x1d
    2264:	00e7b733          	sltu	a4,a5,a4
    2268:	40b60633          	sub	a2,a2,a1
    226c:	00c70733          	add	a4,a4,a2
    2270:	01d71713          	slli	a4,a4,0x1d
    2274:	0037d793          	srli	a5,a5,0x3
    2278:	00f767b3          	or	a5,a4,a5
    227c:	32f4aa23          	sw	a5,820(s1)
    2280:	050b8663          	beq	s7,a6,22cc <service_frame+0x694>
    2284:	33c4a783          	lw	a5,828(s1)
    2288:	00379613          	slli	a2,a5,0x3
    228c:	40f60733          	sub	a4,a2,a5
    2290:	00e63633          	sltu	a2,a2,a4
    2294:	01d7d793          	srli	a5,a5,0x1d
    2298:	40c78633          	sub	a2,a5,a2
    229c:	1f2bfc63          	bgeu	s7,s2,2494 <service_frame+0x85c>
    22a0:	41790933          	sub	s2,s2,s7
    22a4:	00e90733          	add	a4,s2,a4
    22a8:	3404a583          	lw	a1,832(s1)
    22ac:	012737b3          	sltu	a5,a4,s2
    22b0:	00c787b3          	add	a5,a5,a2
    22b4:	01d79793          	slli	a5,a5,0x1d
    22b8:	00375713          	srli	a4,a4,0x3
    22bc:	00e7e733          	or	a4,a5,a4
    22c0:	00158793          	addi	a5,a1,1
    22c4:	32e4ae23          	sw	a4,828(s1)
    22c8:	34f4a023          	sw	a5,832(s1)
    22cc:	fff00793          	li	a5,-1
    22d0:	04f69e63          	bne	a3,a5,232c <service_frame+0x6f4>
    22d4:	01042683          	lw	a3,16(s0)
    22d8:	00042703          	lw	a4,0(s0)
    22dc:	00369793          	slli	a5,a3,0x3
    22e0:	00f486b3          	add	a3,s1,a5
    22e4:	0046a583          	lw	a1,4(a3)
    22e8:	0006a603          	lw	a2,0(a3)
    22ec:	08058a63          	beqz	a1,2380 <service_frame+0x748>
    22f0:	03872583          	lw	a1,56(a4)
    22f4:	40c585b3          	sub	a1,a1,a2
    22f8:	0205c063          	bltz	a1,2318 <service_frame+0x6e0>
    22fc:	0ff0000f          	fence
    2300:	08472583          	lw	a1,132(a4)
    2304:	08072703          	lw	a4,128(a4)
    2308:	04058e63          	beqz	a1,2364 <service_frame+0x72c>
    230c:	40e60633          	sub	a2,a2,a4
    2310:	04064a63          	bltz	a2,2364 <service_frame+0x72c>
    2314:	0006a223          	sw	zero,4(a3)
    2318:	00a00513          	li	a0,10
    231c:	8f9ff0ef          	jal	ra,1c14 <stop>
    2320:	32a4aa23          	sw	a0,820(s1)
    2324:	3204ac23          	sw	zero,824(s1)
    2328:	3204ae23          	sw	zero,828(s1)
    232c:	00168693          	addi	a3,a3,1
    2330:	32d4a823          	sw	a3,816(s1)
    2334:	fa1ff06f          	j	22d4 <service_frame+0x69c>
    2338:	00100613          	li	a2,1
    233c:	ed5ff06f          	j	2210 <service_frame+0x5d8>
    2340:	40e686b3          	sub	a3,a3,a4
    2344:	e406c4e3          	bltz	a3,218c <service_frame+0x554>
    2348:	00900513          	li	a0,9
    234c:	8c9ff0ef          	jal	ra,1c14 <stop>
    2350:	00100793          	li	a5,1
    2354:	36f4a023          	sw	a5,864(s1)
    2358:	3764a423          	sw	s6,872(s1)
    235c:	3774a623          	sw	s7,876(s1)
    2360:	d15ff06f          	j	2074 <service_frame+0x43c>
    2364:	01042683          	lw	a3,16(s0)
    2368:	00f487b3          	add	a5,s1,a5
    236c:	01348733          	add	a4,s1,s3
    2370:	0b472b03          	lw	s6,180(a4)
    2374:	00042703          	lw	a4,0(s0)
    2378:	0007a223          	sw	zero,4(a5)
    237c:	00369793          	slli	a5,a3,0x3
    2380:	00100693          	li	a3,1
    2384:	02d42223          	sw	a3,36(s0)
    2388:	03642423          	sw	s6,40(s0)
    238c:	91dff06f          	j	1ca8 <service_frame+0x70>
    2390:	b2079ae3          	bnez	a5,1ec4 <service_frame+0x28c>
    2394:	b49ff06f          	j	1edc <service_frame+0x2a4>
    2398:	088aa703          	lw	a4,136(s5)
    239c:	00800793          	li	a5,8
    23a0:	b2f70ee3          	beq	a4,a5,1edc <service_frame+0x2a4>
    23a4:	014987b3          	add	a5,s3,s4
    23a8:	00479793          	slli	a5,a5,0x4
    23ac:	00f487b3          	add	a5,s1,a5
    23b0:	3a67c703          	lbu	a4,934(a5)
    23b4:	00e03733          	snez	a4,a4
    23b8:	00570713          	addi	a4,a4,5
    23bc:	00eaa823          	sw	a4,16(s5)
    23c0:	3787a703          	lw	a4,888(a5)
    23c4:	00eaac23          	sw	a4,24(s5)
    23c8:	3847a703          	lw	a4,900(a5)
    23cc:	02eaa423          	sw	a4,40(s5)
    23d0:	37c7a703          	lw	a4,892(a5)
    23d4:	04eaa823          	sw	a4,80(s5)
    23d8:	3807a703          	lw	a4,896(a5)
    23dc:	04eaaa23          	sw	a4,84(s5)
    23e0:	3a47d703          	lhu	a4,932(a5)
    23e4:	02eaa623          	sw	a4,44(s5)
    23e8:	3887a703          	lw	a4,904(a5)
    23ec:	08eaa623          	sw	a4,140(s5)
    23f0:	38c7a703          	lw	a4,908(a5)
    23f4:	08eaa823          	sw	a4,144(s5)
    23f8:	3907a703          	lw	a4,912(a5)
    23fc:	08eaaa23          	sw	a4,148(s5)
    2400:	3947a703          	lw	a4,916(a5)
    2404:	08eaac23          	sw	a4,152(s5)
    2408:	3987a703          	lw	a4,920(a5)
    240c:	08eaae23          	sw	a4,156(s5)
    2410:	39c7a703          	lw	a4,924(a5)
    2414:	0aeaa023          	sw	a4,160(s5)
    2418:	3a07a703          	lw	a4,928(a5)
    241c:	0aeaa223          	sw	a4,164(s5)
    2420:	3a77c783          	lbu	a5,935(a5)
    2424:	0cfaa623          	sw	a5,204(s5)
    2428:	0ff0000f          	fence
    242c:	00100713          	li	a4,1
    2430:	02eaa823          	sw	a4,48(s5)
    2434:	0ff0000f          	fence
    2438:	034aa783          	lw	a5,52(s5)
    243c:	01648b33          	add	s6,s1,s6
    2440:	03042583          	lw	a1,48(s0)
    2444:	00f12423          	sw	a5,8(sp)
    2448:	00fb2023          	sw	a5,0(s6)
    244c:	00eb2223          	sw	a4,4(s6)
    2450:	f8b0c637          	lui	a2,0xf8b0c
    2454:	ff862683          	lw	a3,-8(a2) # f8b0bff8 <__freertos_irq_stack_top+0xf8af2ef8>
    2458:	02c42783          	lw	a5,44(s0)
    245c:	00859513          	slli	a0,a1,0x8
    2460:	00a484b3          	add	s1,s1,a0
    2464:	417686b3          	sub	a3,a3,s7
    2468:	0cd4a423          	sw	a3,200(s1)
    246c:	00178793          	addi	a5,a5,1
    2470:	02f42623          	sw	a5,44(s0)
    2474:	0af4a023          	sw	a5,160(s1)
    2478:	00b42823          	sw	a1,16(s0)
    247c:	00e42a23          	sw	a4,20(s0)
    2480:	02042a23          	sw	zero,52(s0)
    2484:	02042223          	sw	zero,36(s0)
    2488:	ff862783          	lw	a5,-8(a2)
    248c:	00f42e23          	sw	a5,28(s0)
    2490:	879ff06f          	j	1d08 <service_frame+0xd0>
    2494:	415b87b3          	sub	a5,s7,s5
    2498:	014787b3          	add	a5,a5,s4
    249c:	00e78733          	add	a4,a5,a4
    24a0:	00f737b3          	sltu	a5,a4,a5
    24a4:	00c787b3          	add	a5,a5,a2
    24a8:	01d79793          	slli	a5,a5,0x1d
    24ac:	00375713          	srli	a4,a4,0x3
    24b0:	00e7e733          	or	a4,a5,a4
    24b4:	32e4ae23          	sw	a4,828(s1)
    24b8:	e15ff06f          	j	22cc <service_frame+0x694>
    24bc:	00f00513          	li	a0,15
    24c0:	f54ff0ef          	jal	ra,1c14 <stop>
    24c4:	00c00513          	li	a0,12
    24c8:	f4cff0ef          	jal	ra,1c14 <stop>
    24cc:	00042703          	lw	a4,0(s0)
    24d0:	00891993          	slli	s3,s2,0x8
    24d4:	00391793          	slli	a5,s2,0x3
    24d8:	fd0ff06f          	j	1ca8 <service_frame+0x70>

000024dc <engine_tiles_finish.constprop.0>:
    24dc:	fd010113          	addi	sp,sp,-48
    24e0:	02112623          	sw	ra,44(sp)
    24e4:	02812423          	sw	s0,40(sp)
    24e8:	02912223          	sw	s1,36(sp)
    24ec:	03212023          	sw	s2,32(sp)
    24f0:	01312e23          	sw	s3,28(sp)
    24f4:	01412c23          	sw	s4,24(sp)
    24f8:	01512a23          	sw	s5,20(sp)
    24fc:	01612823          	sw	s6,16(sp)
    2500:	01712623          	sw	s7,12(sp)
    2504:	01812423          	sw	s8,8(sp)
    2508:	01912223          	sw	s9,4(sp)
    250c:	01a12023          	sw	s10,0(sp)
    2510:	0005a023          	sw	zero,0(a1)
    2514:	00062023          	sw	zero,0(a2)
    2518:	18050863          	beqz	a0,26a8 <engine_tiles_finish.constprop.0+0x1cc>
    251c:	04852983          	lw	s3,72(a0)
    2520:	00050a13          	mv	s4,a0
    2524:	14099463          	bnez	s3,266c <engine_tiles_finish.constprop.0+0x190>
    2528:	02452b03          	lw	s6,36(a0)
    252c:	00058913          	mv	s2,a1
    2530:	00060493          	mv	s1,a2
    2534:	00068413          	mv	s0,a3
    2538:	040b0c63          	beqz	s6,2590 <engine_tiles_finish.constprop.0+0xb4>
    253c:	00000b13          	li	s6,0
    2540:	00000a93          	li	s5,0
    2544:	01f00b93          	li	s7,31
    2548:	00ca2783          	lw	a5,12(s4)
    254c:	002a9693          	slli	a3,s5,0x2
    2550:	004a2703          	lw	a4,4(s4)
    2554:	00d787b3          	add	a5,a5,a3
    2558:	0007a683          	lw	a3,0(a5)
    255c:	003a9613          	slli	a2,s5,0x3
    2560:	00c70733          	add	a4,a4,a2
    2564:	01672023          	sw	s6,0(a4)
    2568:	00d72223          	sw	a3,4(a4)
    256c:	0167a023          	sw	s6,0(a5)
    2570:	01faf793          	andi	a5,s5,31
    2574:	00db0b33          	add	s6,s6,a3
    2578:	001a8a93          	addi	s5,s5,1
    257c:	01779663          	bne	a5,s7,2588 <engine_tiles_finish.constprop.0+0xac>
    2580:	00040513          	mv	a0,s0
    2584:	eb4ff0ef          	jal	ra,1c38 <service_frame>
    2588:	024a2783          	lw	a5,36(s4)
    258c:	fafaeee3          	bltu	s5,a5,2548 <engine_tiles_finish.constprop.0+0x6c>
    2590:	030a2783          	lw	a5,48(s4)
    2594:	0c078063          	beqz	a5,2654 <engine_tiles_finish.constprop.0+0x178>
    2598:	00010cb7          	lui	s9,0x10
    259c:	00000b93          	li	s7,0
    25a0:	00000a93          	li	s5,0
    25a4:	fff00d13          	li	s10,-1
    25a8:	fffc8c93          	addi	s9,s9,-1 # ffff <game_runtime.c.8c6d4d05+0x733f>
    25ac:	01f00c13          	li	s8,31
    25b0:	0240006f          	j	25d4 <engine_tiles_finish.constprop.0+0xf8>
    25b4:	01faf793          	andi	a5,s5,31
    25b8:	01879663          	bne	a5,s8,25c4 <engine_tiles_finish.constprop.0+0xe8>
    25bc:	00040513          	mv	a0,s0
    25c0:	e78ff0ef          	jal	ra,1c38 <service_frame>
    25c4:	030a2783          	lw	a5,48(s4)
    25c8:	001a8a93          	addi	s5,s5,1
    25cc:	008b8b93          	addi	s7,s7,8
    25d0:	08faf263          	bgeu	s5,a5,2654 <engine_tiles_finish.constprop.0+0x178>
    25d4:	010a2783          	lw	a5,16(s4)
    25d8:	017787b3          	add	a5,a5,s7
    25dc:	0007a503          	lw	a0,0(a5)
    25e0:	fda50ae3          	beq	a0,s10,25b4 <engine_tiles_finish.constprop.0+0xd8>
    25e4:	0047ae03          	lw	t3,4(a5)
    25e8:	01957333          	and	t1,a0,s9
    25ec:	01055513          	srli	a0,a0,0x10
    25f0:	019e75b3          	and	a1,t3,s9
    25f4:	010e5e13          	srli	t3,t3,0x10
    25f8:	fabe6ee3          	bltu	t3,a1,25b4 <engine_tiles_finish.constprop.0+0xd8>
    25fc:	04656463          	bltu	a0,t1,2644 <engine_tiles_finish.constprop.0+0x168>
    2600:	008a2883          	lw	a7,8(s4)
    2604:	00ca2803          	lw	a6,12(s4)
    2608:	00030693          	mv	a3,t1
    260c:	020a2783          	lw	a5,32(s4)
    2610:	00068613          	mv	a2,a3
    2614:	02f587b3          	mul	a5,a1,a5
    2618:	00d787b3          	add	a5,a5,a3
    261c:	00279793          	slli	a5,a5,0x2
    2620:	00f807b3          	add	a5,a6,a5
    2624:	0007a703          	lw	a4,0(a5)
    2628:	00168693          	addi	a3,a3,1
    262c:	00170e93          	addi	t4,a4,1
    2630:	00271713          	slli	a4,a4,0x2
    2634:	01d7a023          	sw	t4,0(a5)
    2638:	00e88733          	add	a4,a7,a4
    263c:	01572023          	sw	s5,0(a4)
    2640:	fcc516e3          	bne	a0,a2,260c <engine_tiles_finish.constprop.0+0x130>
    2644:	00158793          	addi	a5,a1,1
    2648:	f7c586e3          	beq	a1,t3,25b4 <engine_tiles_finish.constprop.0+0xd8>
    264c:	00078593          	mv	a1,a5
    2650:	fadff06f          	j	25fc <engine_tiles_finish.constprop.0+0x120>
    2654:	044a2703          	lw	a4,68(s4)
    2658:	01692023          	sw	s6,0(s2)
    265c:	040a2783          	lw	a5,64(s4)
    2660:	00070463          	beqz	a4,2668 <engine_tiles_finish.constprop.0+0x18c>
    2664:	fff00793          	li	a5,-1
    2668:	00f4a023          	sw	a5,0(s1)
    266c:	02c12083          	lw	ra,44(sp)
    2670:	02812403          	lw	s0,40(sp)
    2674:	02412483          	lw	s1,36(sp)
    2678:	02012903          	lw	s2,32(sp)
    267c:	01812a03          	lw	s4,24(sp)
    2680:	01412a83          	lw	s5,20(sp)
    2684:	01012b03          	lw	s6,16(sp)
    2688:	00c12b83          	lw	s7,12(sp)
    268c:	00812c03          	lw	s8,8(sp)
    2690:	00412c83          	lw	s9,4(sp)
    2694:	00012d03          	lw	s10,0(sp)
    2698:	00098513          	mv	a0,s3
    269c:	01c12983          	lw	s3,28(sp)
    26a0:	03010113          	addi	sp,sp,48
    26a4:	00008067          	ret
    26a8:	ffe00993          	li	s3,-2
    26ac:	fc1ff06f          	j	266c <engine_tiles_finish.constprop.0+0x190>

000026b0 <game_run.constprop.0>:
    26b0:	e5010113          	addi	sp,sp,-432
    26b4:	f80107b7          	lui	a5,0xf8010
    26b8:	1a112623          	sw	ra,428(sp)
    26bc:	1a812423          	sw	s0,424(sp)
    26c0:	1a912223          	sw	s1,420(sp)
    26c4:	1b212023          	sw	s2,416(sp)
    26c8:	19312e23          	sw	s3,412(sp)
    26cc:	19412c23          	sw	s4,408(sp)
    26d0:	19512a23          	sw	s5,404(sp)
    26d4:	19612823          	sw	s6,400(sp)
    26d8:	19712623          	sw	s7,396(sp)
    26dc:	19812423          	sw	s8,392(sp)
    26e0:	19912223          	sw	s9,388(sp)
    26e4:	19a12023          	sw	s10,384(sp)
    26e8:	17b12e23          	sw	s11,380(sp)
    26ec:	0ab00713          	li	a4,171
    26f0:	00e7a423          	sw	a4,8(a5) # f8010008 <__freertos_irq_stack_top+0xf7ff6f08>
    26f4:	00700713          	li	a4,7
    26f8:	00e7a623          	sw	a4,12(a5)
    26fc:	f81027b7          	lui	a5,0xf8102
    2700:	0007a683          	lw	a3,0(a5) # f8102000 <__freertos_irq_stack_top+0xf80e8f00>
    2704:	504c4737          	lui	a4,0x504c4
    2708:	15470713          	addi	a4,a4,340 # 504c4154 <__freertos_irq_stack_top+0x504ab054>
    270c:	30e69c63          	bne	a3,a4,2a24 <game_run.constprop.0+0x374>
    2710:	0047a683          	lw	a3,4(a5)
    2714:	00010737          	lui	a4,0x10
    2718:	00170713          	addi	a4,a4,1 # 10001 <game_runtime.c.8c6d4d05+0x7341>
    271c:	30e69463          	bne	a3,a4,2a24 <game_run.constprop.0+0x374>
    2720:	0487a683          	lw	a3,72(a5)
    2724:	00005737          	lui	a4,0x5
    2728:	2ee69e63          	bne	a3,a4,2a24 <game_run.constprop.0+0x374>
    272c:	0087a383          	lw	t2,8(a5)
    2730:	2e038e63          	beqz	t2,2a2c <game_run.constprop.0+0x37c>
    2734:	00005537          	lui	a0,0x5
    2738:	04000793          	li	a5,64
    273c:	00100713          	li	a4,1
    2740:	20000693          	li	a3,512
    2744:	00012223          	sw	zero,4(sp)
    2748:	00012023          	sw	zero,0(sp)
    274c:	00300893          	li	a7,3
    2750:	00100813          	li	a6,1
    2754:	00000613          	li	a2,0
    2758:	00000593          	li	a1,0
    275c:	7a450513          	addi	a0,a0,1956 # 57a4 <_data+0x8c>
    2760:	00712a23          	sw	t2,20(sp)
    2764:	a44ff0ef          	jal	ra,19a8 <bsp_printf>
    2768:	000067b7          	lui	a5,0x6
    276c:	00012737          	lui	a4,0x12
    2770:	01412383          	lw	t2,20(sp)
    2774:	0ac78693          	addi	a3,a5,172 # 60ac <game>
    2778:	04870713          	addi	a4,a4,72 # 12048 <game_runtime.c.8c6d4d05+0x9388>
    277c:	00e68733          	add	a4,a3,a4
    2780:	0ac78793          	addi	a5,a5,172
    2784:	0007a023          	sw	zero,0(a5)
    2788:	00478793          	addi	a5,a5,4
    278c:	fef71ce3          	bne	a4,a5,2784 <game_run.constprop.0+0xd4>
    2790:	000067b7          	lui	a5,0x6
    2794:	00012637          	lui	a2,0x12
    2798:	0ac78793          	addi	a5,a5,172 # 60ac <game>
    279c:	01353737          	lui	a4,0x1353
    27a0:	00c785b3          	add	a1,a5,a2
    27a4:	83970713          	addi	a4,a4,-1991 # 1352839 <__freertos_irq_stack_top+0x1339739>
    27a8:	00e5a023          	sw	a4,0(a1)
    27ac:	00e5a223          	sw	a4,4(a1)
    27b0:	00001737          	lui	a4,0x1
    27b4:	80070713          	addi	a4,a4,-2048 # 800 <CUSTOM2+0x7a5>
    27b8:	000177b7          	lui	a5,0x17
    27bc:	02e59b23          	sh	a4,54(a1)
    27c0:	02b12423          	sw	a1,40(sp)
    27c4:	00c686b3          	add	a3,a3,a2
    27c8:	0ac78793          	addi	a5,a5,172 # 170ac <game_runtime.c.8c6d4d05+0xe3ec>
    27cc:	7ff00713          	li	a4,2047
    27d0:	00e79023          	sh	a4,0(a5)
    27d4:	00278793          	addi	a5,a5,2
    27d8:	fff70713          	addi	a4,a4,-1
    27dc:	fef69ae3          	bne	a3,a5,27d0 <game_run.constprop.0+0x120>
    27e0:	02812703          	lw	a4,40(sp)
    27e4:	0001e7b7          	lui	a5,0x1e
    27e8:	00006537          	lui	a0,0x6
    27ec:	02f72623          	sw	a5,44(a4)
    27f0:	000247b7          	lui	a5,0x24
    27f4:	02f72823          	sw	a5,48(a4)
    27f8:	30300793          	li	a5,771
    27fc:	04f71023          	sh	a5,64(a4)
    2800:	02800793          	li	a5,40
    2804:	02f71e23          	sh	a5,60(a4)
    2808:	3e800793          	li	a5,1000
    280c:	04f71223          	sh	a5,68(a4)
    2810:	00100613          	li	a2,1
    2814:	00100793          	li	a5,1
    2818:	3e800593          	li	a1,1000
    281c:	80c50513          	addi	a0,a0,-2036 # 580c <_data+0xf4>
    2820:	04f70323          	sb	a5,70(a4)
    2824:	00712a23          	sw	t2,20(sp)
    2828:	980ff0ef          	jal	ra,19a8 <bsp_printf>
    282c:	82818713          	addi	a4,gp,-2008 # 5cc8 <slots>
    2830:	009007b7          	lui	a5,0x900
    2834:	3cf72c23          	sw	a5,984(a4)
    2838:	009107b7          	lui	a5,0x910
    283c:	3cf72e23          	sw	a5,988(a4)
    2840:	ba018893          	addi	a7,gp,-1120 # 6040 <scenes>
    2844:	81018793          	addi	a5,gp,-2032 # 5cb0 <colors.0>
    2848:	04f12823          	sw	a5,80(sp)
    284c:	000037b7          	lui	a5,0x3
    2850:	d0078793          	addi	a5,a5,-768 # 2d00 <game_run.constprop.0+0x650>
    2854:	04f12a23          	sw	a5,84(sp)
    2858:	000067b7          	lui	a5,0x6
    285c:	90078793          	addi	a5,a5,-1792 # 5900 <_data+0x1e8>
    2860:	01412383          	lw	t2,20(sp)
    2864:	04f12423          	sw	a5,72(sp)
    2868:	000067b7          	lui	a5,0x6
    286c:	95478793          	addi	a5,a5,-1708 # 5954 <sine>
    2870:	04e12623          	sw	a4,76(sp)
    2874:	3e072023          	sw	zero,992(a4)
    2878:	00000513          	li	a0,0
    287c:	00810e37          	lui	t3,0x810
    2880:	01400c13          	li	s8,20
    2884:	00900d13          	li	s10,9
    2888:	02f12223          	sw	a5,36(sp)
    288c:	00038593          	mv	a1,t2
    2890:	00088613          	mv	a2,a7
    2894:	05012783          	lw	a5,80(sp)
    2898:	ffe00693          	li	a3,-2
    289c:	02d12023          	sw	a3,32(sp)
    28a0:	02f12623          	sw	a5,44(sp)
    28a4:	00000d93          	li	s11,0
    28a8:	000e0793          	mv	a5,t3
    28ac:	000e0493          	mv	s1,t3
    28b0:	ff700893          	li	a7,-9
    28b4:	00050e13          	mv	t3,a0
    28b8:	fea00713          	li	a4,-22
    28bc:	00000293          	li	t0,0
    28c0:	02f00c93          	li	s9,47
    28c4:	00058913          	mv	s2,a1
    28c8:	00060513          	mv	a0,a2
    28cc:	240d8263          	beqz	s11,2b10 <game_run.constprop.0+0x460>
    28d0:	01300693          	li	a3,19
    28d4:	46dd8063          	beq	s11,a3,2d34 <game_run.constprop.0+0x684>
    28d8:	6d8d8a63          	beq	s11,s8,2fac <game_run.constprop.0+0x8fc>
    28dc:	00100693          	li	a3,1
    28e0:	72dd8663          	beq	s11,a3,300c <game_run.constprop.0+0x95c>
    28e4:	00600693          	li	a3,6
    28e8:	44dd9e63          	bne	s11,a3,2d44 <game_run.constprop.0+0x694>
    28ec:	ffd00813          	li	a6,-3
    28f0:	01800b93          	li	s7,24
    28f4:	00800313          	li	t1,8
    28f8:	00131693          	slli	a3,t1,0x1
    28fc:	00f68693          	addi	a3,a3,15
    2900:	ff06fa93          	andi	s5,a3,-16
    2904:	035b85b3          	mul	a1,s7,s5
    2908:	07f58593          	addi	a1,a1,127
    290c:	f805f593          	andi	a1,a1,-128
    2910:	00b286b3          	add	a3,t0,a1
    2914:	0000c637          	lui	a2,0xc
    2918:	46d66e63          	bltu	a2,a3,2d94 <game_run.constprop.0+0x6e4>
    291c:	00010637          	lui	a2,0x10
    2920:	fff60613          	addi	a2,a2,-1 # ffff <game_runtime.c.8c6d4d05+0x733f>
    2924:	010b9e93          	slli	t4,s7,0x10
    2928:	00c37633          	and	a2,t1,a2
    292c:	01d66633          	or	a2,a2,t4
    2930:	00c7a423          	sw	a2,8(a5)
    2934:	81f00613          	li	a2,-2017
    2938:	00800f37          	lui	t5,0x800
    293c:	00c79623          	sh	a2,12(a5)
    2940:	f0100613          	li	a2,-255
    2944:	01e280b3          	add	ra,t0,t5
    2948:	00c79723          	sh	a2,14(a5)
    294c:	00100613          	li	a2,1
    2950:	00c7a823          	sw	a2,16(a5)
    2954:	0017a023          	sw	ra,0(a5)
    2958:	0157a223          	sw	s5,4(a5)
    295c:	0007aa23          	sw	zero,20(a5)
    2960:	0007ac23          	sw	zero,24(a5)
    2964:	0007ae23          	sw	zero,28(a5)
    2968:	00b085b3          	add	a1,ra,a1
    296c:	00008613          	mv	a2,ra
    2970:	00060023          	sb	zero,0(a2)
    2974:	00160613          	addi	a2,a2,1
    2978:	fec59ce3          	bne	a1,a2,2970 <game_run.constprop.0+0x2c0>
    297c:	04812e83          	lw	t4,72(sp)
    2980:	002d9393          	slli	t2,s11,0x2
    2984:	00371593          	slli	a1,a4,0x3
    2988:	01d383b3          	add	t2,t2,t4
    298c:	02412e83          	lw	t4,36(sp)
    2990:	00181293          	slli	t0,a6,0x1
    2994:	00e585b3          	add	a1,a1,a4
    2998:	005e82b3          	add	t0,t4,t0
    299c:	00090a13          	mv	s4,s2
    29a0:	ffc00f93          	li	t6,-4
    29a4:	00000f13          	li	t5,0
    29a8:	00000613          	li	a2,0
    29ac:	00600b13          	li	s6,6
    29b0:	00be8eb3          	add	t4,t4,a1
    29b4:	00048993          	mv	s3,s1
    29b8:	02d12823          	sw	a3,48(sp)
    29bc:	02a12a23          	sw	a0,52(sp)
    29c0:	03112c23          	sw	a7,56(sp)
    29c4:	02f12e23          	sw	a5,60(sp)
    29c8:	04e12023          	sw	a4,64(sp)
    29cc:	05c12223          	sw	t3,68(sp)
    29d0:	00008913          	mv	s2,ra
    29d4:	00265e13          	srli	t3,a2,0x2
    29d8:	001e1793          	slli	a5,t3,0x1
    29dc:	01c787b3          	add	a5,a5,t3
    29e0:	00e00513          	li	a0,14
    29e4:	40f50533          	sub	a0,a0,a5
    29e8:	00165093          	srli	ra,a2,0x1
    29ec:	01e90733          	add	a4,s2,t5
    29f0:	ff000693          	li	a3,-16
    29f4:	00000793          	li	a5,0
    29f8:	01500893          	li	a7,21
    29fc:	ff860593          	addi	a1,a2,-8
    2a00:	00050493          	mv	s1,a0
    2a04:	00112a23          	sw	ra,20(sp)
    2a08:	01c12c23          	sw	t3,24(sp)
    2a0c:	1db8ec63          	bltu	a7,s11,2be4 <game_run.constprop.0+0x534>
    2a10:	271d8863          	beq	s11,a7,2c80 <game_run.constprop.0+0x5d0>
    2a14:	250d7463          	bgeu	s10,a6,2c5c <game_run.constprop.0+0x5ac>
    2a18:	01bc6e63          	bltu	s8,s11,2a34 <game_run.constprop.0+0x384>
    2a1c:	0003a503          	lw	a0,0(t2)
    2a20:	00050067          	jr	a0
    2a24:	00200513          	li	a0,2
    2a28:	9ecff0ef          	jal	ra,1c14 <stop>
    2a2c:	00300513          	li	a0,3
    2a30:	9e4ff0ef          	jal	ra,1c14 <stop>
    2a34:	02b58533          	mul	a0,a1,a1
    2a38:	00070e13          	mv	t3,a4
    2a3c:	ff878713          	addi	a4,a5,-8
    2a40:	02012403          	lw	s0,32(sp)
    2a44:	02e700b3          	mul	ra,a4,a4
    2a48:	00a080b3          	add	ra,ra,a0
    2a4c:	00112e23          	sw	ra,28(sp)
    2a50:	00300093          	li	ra,3
    2a54:	2280fc63          	bgeu	ra,s0,2c8c <game_run.constprop.0+0x5dc>
    2a58:	00700093          	li	ra,7
    2a5c:	261d8a63          	beq	s11,ra,2cd0 <game_run.constprop.0+0x620>
    2a60:	01c12083          	lw	ra,28(sp)
    2a64:	03000513          	li	a0,48
    2a68:	000e0713          	mv	a4,t3
    2a6c:	24155663          	bge	a0,ra,2cb8 <game_run.constprop.0+0x608>
    2a70:	0f800513          	li	a0,248
    2a74:	01f00e13          	li	t3,31
    2a78:	0180006f          	j	2a90 <game_run.constprop.0+0x3e0>
    2a7c:	ff478513          	addi	a0,a5,-12
    2a80:	00700e13          	li	t3,7
    2a84:	feae76e3          	bgeu	t3,a0,2a70 <game_run.constprop.0+0x3c0>
    2a88:	0ff00513          	li	a0,255
    2a8c:	0c000e13          	li	t3,192
    2a90:	01c70023          	sb	t3,0(a4)
    2a94:	00a700a3          	sb	a0,1(a4)
    2a98:	00178793          	addi	a5,a5,1
    2a9c:	00270713          	addi	a4,a4,2
    2aa0:	00168693          	addi	a3,a3,1
    2aa4:	f6f314e3          	bne	t1,a5,2a0c <game_run.constprop.0+0x35c>
    2aa8:	00160613          	addi	a2,a2,1
    2aac:	015f0f33          	add	t5,t5,s5
    2ab0:	001f8f93          	addi	t6,t6,1
    2ab4:	f2cb90e3          	bne	s7,a2,29d4 <game_run.constprop.0+0x324>
    2ab8:	02c12583          	lw	a1,44(sp)
    2abc:	03812883          	lw	a7,56(sp)
    2ac0:	03c12783          	lw	a5,60(sp)
    2ac4:	00258593          	addi	a1,a1,2
    2ac8:	02b12623          	sw	a1,44(sp)
    2acc:	02012583          	lw	a1,32(sp)
    2ad0:	04012703          	lw	a4,64(sp)
    2ad4:	001d8d93          	addi	s11,s11,1
    2ad8:	00158593          	addi	a1,a1,1
    2adc:	01a00613          	li	a2,26
    2ae0:	02b12023          	sw	a1,32(sp)
    2ae4:	03012683          	lw	a3,48(sp)
    2ae8:	03412503          	lw	a0,52(sp)
    2aec:	04412e03          	lw	t3,68(sp)
    2af0:	000a0913          	mv	s2,s4
    2af4:	00098493          	mv	s1,s3
    2af8:	00170713          	addi	a4,a4,1
    2afc:	02078793          	addi	a5,a5,32
    2b00:	00188893          	addi	a7,a7,1
    2b04:	28cd8c63          	beq	s11,a2,2d9c <game_run.constprop.0+0x6ec>
    2b08:	00068293          	mv	t0,a3
    2b0c:	dc0d92e3          	bnez	s11,28d0 <game_run.constprop.0+0x220>
    2b10:	ff700813          	li	a6,-9
    2b14:	02000b93          	li	s7,32
    2b18:	02000313          	li	t1,32
    2b1c:	dddff06f          	j	28f8 <game_run.constprop.0+0x248>
    2b20:	ffe78513          	addi	a0,a5,-2
    2b24:	00300e13          	li	t3,3
    2b28:	f4ae64e3          	bltu	t3,a0,2a70 <game_run.constprop.0+0x3c0>
    2b2c:	07f00513          	li	a0,127
    2b30:	0ff00e13          	li	t3,255
    2b34:	f5dff06f          	j	2a90 <game_run.constprop.0+0x3e0>
    2b38:	fe060e13          	addi	t3,a2,-32
    2b3c:	03ce0e33          	mul	t3,t3,t3
    2b40:	2a300093          	li	ra,675
    2b44:	fe078513          	addi	a0,a5,-32
    2b48:	02a50533          	mul	a0,a0,a0
    2b4c:	01c50533          	add	a0,a0,t3
    2b50:	f2a0c0e3          	blt	ra,a0,2a70 <game_run.constprop.0+0x3c0>
    2b54:	0ff00413          	li	s0,255
    2b58:	16a45663          	bge	s0,a0,2cc4 <game_run.constprop.0+0x614>
    2b5c:	01f00513          	li	a0,31
    2b60:	00a70023          	sb	a0,0(a4)
    2b64:	07800513          	li	a0,120
    2b68:	00a700a3          	sb	a0,1(a4)
    2b6c:	00178793          	addi	a5,a5,1
    2b70:	00270713          	addi	a4,a4,2
    2b74:	00168693          	addi	a3,a3,1
    2b78:	fc6796e3          	bne	a5,t1,2b44 <game_run.constprop.0+0x494>
    2b7c:	00160613          	addi	a2,a2,1
    2b80:	015f0f33          	add	t5,t5,s5
    2b84:	001f8f93          	addi	t6,t6,1
    2b88:	e4cb96e3          	bne	s7,a2,29d4 <game_run.constprop.0+0x324>
    2b8c:	f2dff06f          	j	2ab8 <game_run.constprop.0+0x408>
    2b90:	01812e03          	lw	t3,24(sp)
    2b94:	ff800513          	li	a0,-8
    2b98:	00700593          	li	a1,7
    2b9c:	01f00893          	li	a7,31
    2ba0:	0027d693          	srli	a3,a5,0x2
    2ba4:	02de0463          	beq	t3,a3,2bcc <game_run.constprop.0+0x51c>
    2ba8:	00de06b3          	add	a3,t3,a3
    2bac:	02b68063          	beq	a3,a1,2bcc <game_run.constprop.0+0x51c>
    2bb0:	01170023          	sb	a7,0(a4)
    2bb4:	00a700a3          	sb	a0,1(a4)
    2bb8:	00178793          	addi	a5,a5,1
    2bbc:	00270713          	addi	a4,a4,2
    2bc0:	eef304e3          	beq	t1,a5,2aa8 <game_run.constprop.0+0x3f8>
    2bc4:	0027d693          	srli	a3,a5,0x2
    2bc8:	fede10e3          	bne	t3,a3,2ba8 <game_run.constprop.0+0x4f8>
    2bcc:	00070023          	sb	zero,0(a4)
    2bd0:	00a700a3          	sb	a0,1(a4)
    2bd4:	00178793          	addi	a5,a5,1
    2bd8:	00270713          	addi	a4,a4,2
    2bdc:	fcf312e3          	bne	t1,a5,2ba0 <game_run.constprop.0+0x4f0>
    2be0:	ec9ff06f          	j	2aa8 <game_run.constprop.0+0x3f8>
    2be4:	e8fce6e3          	bltu	s9,a5,2a70 <game_run.constprop.0+0x3c0>
    2be8:	0367d533          	divu	a0,a5,s6
    2bec:	00ae8533          	add	a0,t4,a0
    2bf0:	08454503          	lbu	a0,132(a0)
    2bf4:	e6050ee3          	beqz	a0,2a70 <game_run.constprop.0+0x3c0>
    2bf8:	00d00e13          	li	t3,13
    2bfc:	e6ce6ae3          	bltu	t3,a2,2a70 <game_run.constprop.0+0x3c0>
    2c00:	00600e13          	li	t3,6
    2c04:	03c7fe33          	remu	t3,a5,t3
    2c08:	00500093          	li	ra,5
    2c0c:	e61e02e3          	beq	t3,ra,2a70 <game_run.constprop.0+0x3c0>
    2c10:	fbf50513          	addi	a0,a0,-65
    2c14:	00351093          	slli	ra,a0,0x3
    2c18:	40a08533          	sub	a0,ra,a0
    2c1c:	02412083          	lw	ra,36(sp)
    2c20:	00a08533          	add	a0,ra,a0
    2c24:	01412083          	lw	ra,20(sp)
    2c28:	00150533          	add	a0,a0,ra
    2c2c:	0a854503          	lbu	a0,168(a0)
    2c30:	01000093          	li	ra,16
    2c34:	01c0d0b3          	srl	ra,ra,t3
    2c38:	00157533          	and	a0,a0,ra
    2c3c:	e2050ae3          	beqz	a0,2a70 <game_run.constprop.0+0x3c0>
    2c40:	01600093          	li	ra,22
    2c44:	0fd00513          	li	a0,253
    2c48:	02000e13          	li	t3,32
    2c4c:	e41d92e3          	bne	s11,ra,2a90 <game_run.constprop.0+0x3e0>
    2c50:	00700513          	li	a0,7
    2c54:	0e000e13          	li	t3,224
    2c58:	e39ff06f          	j	2a90 <game_run.constprop.0+0x3e0>
    2c5c:	1602d503          	lhu	a0,352(t0)
    2c60:	0027de13          	srli	t3,a5,0x2
    2c64:	41c48e33          	sub	t3,s1,t3
    2c68:	41c55533          	sra	a0,a0,t3
    2c6c:	00157513          	andi	a0,a0,1
    2c70:	e00500e3          	beqz	a0,2a70 <game_run.constprop.0+0x3c0>
    2c74:	0cf00513          	li	a0,207
    2c78:	0fb00e13          	li	t3,251
    2c7c:	e15ff06f          	j	2a90 <game_run.constprop.0+0x3e0>
    2c80:	03900513          	li	a0,57
    2c84:	0c900e13          	li	t3,201
    2c88:	e09ff06f          	j	2a90 <game_run.constprop.0+0x3e0>
    2c8c:	01c12083          	lw	ra,28(sp)
    2c90:	03100513          	li	a0,49
    2c94:	000e0713          	mv	a4,t3
    2c98:	dc154ce3          	blt	a0,ra,2a70 <game_run.constprop.0+0x3c0>
    2c9c:	00800513          	li	a0,8
    2ca0:	06155c63          	bge	a0,ra,2d18 <game_run.constprop.0+0x668>
    2ca4:	02c12503          	lw	a0,44(sp)
    2ca8:	ffc55503          	lhu	a0,-4(a0)
    2cac:	0ff57e13          	zext.b	t3,a0
    2cb0:	00855513          	srli	a0,a0,0x8
    2cb4:	dddff06f          	j	2a90 <game_run.constprop.0+0x3e0>
    2cb8:	0ff00513          	li	a0,255
    2cbc:	0e000e13          	li	t3,224
    2cc0:	dd1ff06f          	j	2a90 <game_run.constprop.0+0x3e0>
    2cc4:	00070023          	sb	zero,0(a4)
    2cc8:	ffd00513          	li	a0,-3
    2ccc:	e9dff06f          	j	2b68 <game_run.constprop.0+0x4b8>
    2cd0:	41f75093          	srai	ra,a4,0x1f
    2cd4:	00e0c433          	xor	s0,ra,a4
    2cd8:	41f5d713          	srai	a4,a1,0x1f
    2cdc:	401400b3          	sub	ra,s0,ra
    2ce0:	00812e23          	sw	s0,28(sp)
    2ce4:	00b74433          	xor	s0,a4,a1
    2ce8:	40e40733          	sub	a4,s0,a4
    2cec:	00e080b3          	add	ra,ra,a4
    2cf0:	021dca63          	blt	s11,ra,2d24 <game_run.constprop.0+0x674>
    2cf4:	07f00713          	li	a4,127
    2cf8:	00ee0023          	sb	a4,0(t3) # 810000 <__freertos_irq_stack_top+0x7f6f00>
    2cfc:	00600713          	li	a4,6
    2d00:	00ee00a3          	sb	a4,1(t3)
    2d04:	00178793          	addi	a5,a5,1
    2d08:	002e0e13          	addi	t3,t3,2
    2d0c:	00168693          	addi	a3,a3,1
    2d10:	d2f316e3          	bne	t1,a5,2a3c <game_run.constprop.0+0x38c>
    2d14:	d95ff06f          	j	2aa8 <game_run.constprop.0+0x3f8>
    2d18:	0ff00513          	li	a0,255
    2d1c:	0ff00e13          	li	t3,255
    2d20:	d71ff06f          	j	2a90 <game_run.constprop.0+0x3e0>
    2d24:	01f00713          	li	a4,31
    2d28:	00ee0023          	sb	a4,0(t3)
    2d2c:	ff800713          	li	a4,-8
    2d30:	fd1ff06f          	j	2d00 <game_run.constprop.0+0x650>
    2d34:	00088813          	mv	a6,a7
    2d38:	02000b93          	li	s7,32
    2d3c:	02000313          	li	t1,32
    2d40:	bb9ff06f          	j	28f8 <game_run.constprop.0+0x248>
    2d44:	211d7ce3          	bgeu	s10,a7,375c <game_run.constprop.0+0x10ac>
    2d48:	01500693          	li	a3,21
    2d4c:	00088813          	mv	a6,a7
    2d50:	00dd9c63          	bne	s11,a3,2d68 <game_run.constprop.0+0x6b8>
    2d54:	05412583          	lw	a1,84(sp)
    2d58:	01000a93          	li	s5,16
    2d5c:	2d000b93          	li	s7,720
    2d60:	00400313          	li	t1,4
    2d64:	badff06f          	j	2910 <game_run.constprop.0+0x260>
    2d68:	01000b93          	li	s7,16
    2d6c:	01000313          	li	t1,16
    2d70:	b9b6f4e3          	bgeu	a3,s11,28f8 <game_run.constprop.0+0x248>
    2d74:	000016b7          	lui	a3,0x1
    2d78:	80068593          	addi	a1,a3,-2048 # 800 <CUSTOM2+0x7a5>
    2d7c:	00b286b3          	add	a3,t0,a1
    2d80:	0000c637          	lui	a2,0xc
    2d84:	08000a93          	li	s5,128
    2d88:	01000b93          	li	s7,16
    2d8c:	04000313          	li	t1,64
    2d90:	b8d676e3          	bgeu	a2,a3,291c <game_run.constprop.0+0x26c>
    2d94:	00400513          	li	a0,4
    2d98:	e7dfe0ef          	jal	ra,1c14 <stop>
    2d9c:	000107b7          	lui	a5,0x10
    2da0:	40d78b33          	sub	s6,a5,a3
    2da4:	02412783          	lw	a5,36(sp)
    2da8:	00050613          	mv	a2,a0
    2dac:	000e0513          	mv	a0,t3
    2db0:	1747ae83          	lw	t4,372(a5) # 10174 <game_runtime.c.8c6d4d05+0x74b4>
    2db4:	17478493          	addi	s1,a5,372
    2db8:	00098e13          	mv	t3,s3
    2dbc:	000ec783          	lbu	a5,0(t4)
    2dc0:	008009b7          	lui	s3,0x800
    2dc4:	00050b93          	mv	s7,a0
    2dc8:	013689b3          	add	s3,a3,s3
    2dcc:	340e0713          	addi	a4,t3,832
    2dd0:	400e0a93          	addi	s5,t3,1024
    2dd4:	00000293          	li	t0,0
    2dd8:	10000db7          	lui	s11,0x10000
    2ddc:	01000093          	li	ra,16
    2de0:	81f00c93          	li	s9,-2017
    2de4:	01900f93          	li	t6,25
    2de8:	00d00913          	li	s2,13
    2dec:	000e0813          	mv	a6,t3
    2df0:	00060513          	mv	a0,a2
    2df4:	00000593          	li	a1,0
    2df8:	18078e63          	beqz	a5,2f94 <game_run.constprop.0+0x8e4>
    2dfc:	00158593          	addi	a1,a1,1
    2e00:	00be87b3          	add	a5,t4,a1
    2e04:	0007c783          	lbu	a5,0(a5)
    2e08:	fe079ae3          	bnez	a5,2dfc <game_run.constprop.0+0x74c>
    2e0c:	00159893          	slli	a7,a1,0x1
    2e10:	00b888b3          	add	a7,a7,a1
    2e14:	00389393          	slli	t2,a7,0x3
    2e18:	00f38393          	addi	t2,t2,15
    2e1c:	ff03f393          	andi	t2,t2,-16
    2e20:	00439313          	slli	t1,t2,0x4
    2e24:	006286b3          	add	a3,t0,t1
    2e28:	00289893          	slli	a7,a7,0x2
    2e2c:	f6db64e3          	bltu	s6,a3,2d94 <game_run.constprop.0+0x6e4>
    2e30:	006987b3          	add	a5,s3,t1
    2e34:	00578633          	add	a2,a5,t0
    2e38:	0137be33          	sltu	t3,a5,s3
    2e3c:	00f637b3          	sltu	a5,a2,a5
    2e40:	01c787b3          	add	a5,a5,t3
    2e44:	f40798e3          	bnez	a5,2d94 <game_run.constprop.0+0x6e4>
    2e48:	f4cde6e3          	bltu	s11,a2,2d94 <game_run.constprop.0+0x6e4>
    2e4c:	f0100793          	li	a5,-255
    2e50:	01328f33          	add	t5,t0,s3
    2e54:	00f71723          	sh	a5,14(a4)
    2e58:	00100793          	li	a5,1
    2e5c:	00f72823          	sw	a5,16(a4)
    2e60:	01e72023          	sw	t5,0(a4)
    2e64:	00772223          	sw	t2,4(a4)
    2e68:	01171423          	sh	a7,8(a4)
    2e6c:	00171523          	sh	ra,10(a4)
    2e70:	01971623          	sh	s9,12(a4)
    2e74:	00072a23          	sw	zero,20(a4)
    2e78:	00072c23          	sw	zero,24(a4)
    2e7c:	00072e23          	sw	zero,28(a4)
    2e80:	000f0793          	mv	a5,t5
    2e84:	01e30633          	add	a2,t1,t5
    2e88:	00030863          	beqz	t1,2e98 <game_run.constprop.0+0x7e8>
    2e8c:	00078023          	sb	zero,0(a5)
    2e90:	00178793          	addi	a5,a5,1
    2e94:	fef61ce3          	bne	a2,a5,2e8c <game_run.constprop.0+0x7dc>
    2e98:	00000e13          	li	t3,0
    2e9c:	00000313          	li	t1,0
    2ea0:	00c00613          	li	a2,12
    2ea4:	0c088863          	beqz	a7,2f74 <game_run.constprop.0+0x8c4>
    2ea8:	03012023          	sw	a6,32(sp)
    2eac:	01412e23          	sw	s4,28(sp)
    2eb0:	00050813          	mv	a6,a0
    2eb4:	00135a13          	srli	s4,t1,0x1
    2eb8:	01cf0533          	add	a0,t5,t3
    2ebc:	00000793          	li	a5,0
    2ec0:	01c12a23          	sw	t3,20(sp)
    2ec4:	01412c23          	sw	s4,24(sp)
    2ec8:	06c0006f          	j	2f34 <game_run.constprop.0+0x884>
    2ecc:	02c7fe33          	remu	t3,a5,a2
    2ed0:	07cd6663          	bltu	s10,t3,2f3c <game_run.constprop.0+0x88c>
    2ed4:	005e82b3          	add	t0,t4,t0
    2ed8:	0002c283          	lbu	t0,0(t0)
    2edc:	fbf28293          	addi	t0,t0,-65
    2ee0:	0ff2fa13          	zext.b	s4,t0
    2ee4:	054fec63          	bltu	t6,s4,2f3c <game_run.constprop.0+0x88c>
    2ee8:	04696a63          	bltu	s2,t1,2f3c <game_run.constprop.0+0x88c>
    2eec:	02412403          	lw	s0,36(sp)
    2ef0:	00329a13          	slli	s4,t0,0x3
    2ef4:	405a02b3          	sub	t0,s4,t0
    2ef8:	005402b3          	add	t0,s0,t0
    2efc:	01812403          	lw	s0,24(sp)
    2f00:	001e5e13          	srli	t3,t3,0x1
    2f04:	01c0de33          	srl	t3,ra,t3
    2f08:	008282b3          	add	t0,t0,s0
    2f0c:	18c2c283          	lbu	t0,396(t0)
    2f10:	01c2f2b3          	and	t0,t0,t3
    2f14:	02028463          	beqz	t0,2f3c <game_run.constprop.0+0x88c>
    2f18:	00700e13          	li	t3,7
    2f1c:	0ff00293          	li	t0,255
    2f20:	00550023          	sb	t0,0(a0)
    2f24:	01c500a3          	sb	t3,1(a0)
    2f28:	00178793          	addi	a5,a5,1
    2f2c:	00250513          	addi	a0,a0,2
    2f30:	02f88463          	beq	a7,a5,2f58 <game_run.constprop.0+0x8a8>
    2f34:	02c7d2b3          	divu	t0,a5,a2
    2f38:	f8b2eae3          	bltu	t0,a1,2ecc <game_run.constprop.0+0x81c>
    2f3c:	0f800e13          	li	t3,248
    2f40:	01f00293          	li	t0,31
    2f44:	00550023          	sb	t0,0(a0)
    2f48:	01c500a3          	sb	t3,1(a0)
    2f4c:	00178793          	addi	a5,a5,1
    2f50:	00250513          	addi	a0,a0,2
    2f54:	fef890e3          	bne	a7,a5,2f34 <game_run.constprop.0+0x884>
    2f58:	01412e03          	lw	t3,20(sp)
    2f5c:	00130313          	addi	t1,t1,1
    2f60:	007e0e33          	add	t3,t3,t2
    2f64:	f41318e3          	bne	t1,ra,2eb4 <game_run.constprop.0+0x804>
    2f68:	00080513          	mv	a0,a6
    2f6c:	01c12a03          	lw	s4,28(sp)
    2f70:	02012803          	lw	a6,32(sp)
    2f74:	02070713          	addi	a4,a4,32
    2f78:	00448493          	addi	s1,s1,4
    2f7c:	04ea8063          	beq	s5,a4,2fbc <game_run.constprop.0+0x90c>
    2f80:	0004ae83          	lw	t4,0(s1)
    2f84:	00068293          	mv	t0,a3
    2f88:	00000593          	li	a1,0
    2f8c:	000ec783          	lbu	a5,0(t4)
    2f90:	e60796e3          	bnez	a5,2dfc <game_run.constprop.0+0x74c>
    2f94:	e05b60e3          	bltu	s6,t0,2d94 <game_run.constprop.0+0x6e4>
    2f98:	00028693          	mv	a3,t0
    2f9c:	00000313          	li	t1,0
    2fa0:	00000393          	li	t2,0
    2fa4:	00000893          	li	a7,0
    2fa8:	ea5ff06f          	j	2e4c <game_run.constprop.0+0x79c>
    2fac:	00b00813          	li	a6,11
    2fb0:	02000b93          	li	s7,32
    2fb4:	02000313          	li	t1,32
    2fb8:	941ff06f          	j	28f8 <game_run.constprop.0+0x248>
    2fbc:	000096b7          	lui	a3,0x9
    2fc0:	0000c737          	lui	a4,0xc
    2fc4:	000017b7          	lui	a5,0x1
    2fc8:	00d806b3          	add	a3,a6,a3
    2fcc:	00e80733          	add	a4,a6,a4
    2fd0:	84178793          	addi	a5,a5,-1983 # 841 <CUSTOM2+0x7e6>
    2fd4:	01052823          	sw	a6,16(a0)
    2fd8:	02000813          	li	a6,32
    2fdc:	01052a23          	sw	a6,20(a0)
    2fe0:	01552c23          	sw	s5,24(a0)
    2fe4:	02d52023          	sw	a3,32(a0)
    2fe8:	02e52223          	sw	a4,36(a0)
    2fec:	02f51623          	sh	a5,44(a0)
    2ff0:	020507a3          	sb	zero,47(a0)
    2ff4:	000a0593          	mv	a1,s4
    2ff8:	00850e37          	lui	t3,0x850
    2ffc:	03050613          	addi	a2,a0,48
    3000:	000b9e63          	bnez	s7,301c <game_run.constprop.0+0x96c>
    3004:	00100513          	li	a0,1
    3008:	88dff06f          	j	2894 <game_run.constprop.0+0x1e4>
    300c:	ff800813          	li	a6,-8
    3010:	04000b93          	li	s7,64
    3014:	04000313          	li	t1,64
    3018:	8e1ff06f          	j	28f8 <game_run.constprop.0+0x248>
    301c:	0ff0000f          	fence
    3020:	0000500f          	.word	0x0000500f
    3024:	0ff0000f          	fence
    3028:	f8100737          	lui	a4,0xf8100
    302c:	00c72683          	lw	a3,12(a4) # f810000c <__freertos_irq_stack_top+0xf80e6f0c>
    3030:	0016f693          	andi	a3,a3,1
    3034:	04069c63          	bnez	a3,308c <game_run.constprop.0+0x9dc>
    3038:	01412a23          	sw	s4,20(sp)
    303c:	002006b7          	lui	a3,0x200
    3040:	04d72023          	sw	a3,64(a4)
    3044:	003c26b7          	lui	a3,0x3c2
    3048:	04d72223          	sw	a3,68(a4)
    304c:	0ff0000f          	fence
    3050:	00c72683          	lw	a3,12(a4)
    3054:	0016f693          	andi	a3,a3,1
    3058:	02069a63          	bnez	a3,308c <game_run.constprop.0+0x9dc>
    305c:	07772e23          	sw	s7,124(a4)
    3060:	0ff0000f          	fence
    3064:	00001737          	lui	a4,0x1
    3068:	2d000693          	li	a3,720
    306c:	0b010813          	addi	a6,sp,176
    3070:	a0070713          	addi	a4,a4,-1536 # a00 <CUSTOM2+0x9a5>
    3074:	50000613          	li	a2,1280
    3078:	002005b7          	lui	a1,0x200
    307c:	f8100537          	lui	a0,0xf8100
    3080:	ff1fd0ef          	jal	ra,1070 <engine_fill_submit>
    3084:	01412383          	lw	t2,20(sp)
    3088:	0a050c63          	beqz	a0,3140 <game_run.constprop.0+0xa90>
    308c:	00500513          	li	a0,5
    3090:	b85fe0ef          	jal	ra,1c14 <stop>
    3094:	001fd893          	srli	a7,t6,0x1
    3098:	01800513          	li	a0,24
    309c:	00188893          	addi	a7,a7,1
    30a0:	00200093          	li	ra,2
    30a4:	fff00e13          	li	t3,-1
    30a8:	ff800493          	li	s1,-8
    30ac:	00068593          	mv	a1,a3
    30b0:	0206cc63          	bltz	a3,30e8 <game_run.constprop.0+0xa38>
    30b4:	05f56063          	bltu	a0,t6,30f4 <game_run.constprop.0+0xa44>
    30b8:	02b8ee63          	bltu	a7,a1,30f4 <game_run.constprop.0+0xa44>
    30bc:	06b0d463          	bge	ra,a1,3124 <game_run.constprop.0+0xa74>
    30c0:	07f00593          	li	a1,127
    30c4:	00b70023          	sb	a1,0(a4)
    30c8:	00600593          	li	a1,6
    30cc:	00b700a3          	sb	a1,1(a4)
    30d0:	00178793          	addi	a5,a5,1
    30d4:	00270713          	addi	a4,a4,2
    30d8:	00168693          	addi	a3,a3,1 # 3c2001 <__freertos_irq_stack_top+0x3a8f01>
    30dc:	9cf306e3          	beq	t1,a5,2aa8 <game_run.constprop.0+0x3f8>
    30e0:	00068593          	mv	a1,a3
    30e4:	fc06d8e3          	bgez	a3,30b4 <game_run.constprop.0+0xa04>
    30e8:	01000593          	li	a1,16
    30ec:	40f585b3          	sub	a1,a1,a5
    30f0:	fdf574e3          	bgeu	a0,t6,30b8 <game_run.constprop.0+0xa08>
    30f4:	01f00593          	li	a1,31
    30f8:	00b70023          	sb	a1,0(a4)
    30fc:	009700a3          	sb	s1,1(a4)
    3100:	00178793          	addi	a5,a5,1
    3104:	00270713          	addi	a4,a4,2
    3108:	00168693          	addi	a3,a3,1
    310c:	fa6790e3          	bne	a5,t1,30ac <game_run.constprop.0+0x9fc>
    3110:	00160613          	addi	a2,a2,1 # c001 <game_runtime.c.8c6d4d05+0x3341>
    3114:	015f0f33          	add	t5,t5,s5
    3118:	001f8f93          	addi	t6,t6,1
    311c:	8acb9ce3          	bne	s7,a2,29d4 <game_run.constprop.0+0x324>
    3120:	999ff06f          	j	2ab8 <game_run.constprop.0+0x408>
    3124:	01c70023          	sb	t3,0(a4)
    3128:	01c700a3          	sb	t3,1(a4)
    312c:	00178793          	addi	a5,a5,1
    3130:	00270713          	addi	a4,a4,2
    3134:	00168693          	addi	a3,a3,1
    3138:	f6679ae3          	bne	a5,t1,30ac <game_run.constprop.0+0x9fc>
    313c:	96dff06f          	j	2aa8 <game_run.constprop.0+0x3f8>
    3140:	0b012783          	lw	a5,176(sp)
    3144:	f8100737          	lui	a4,0xf8100
    3148:	03872683          	lw	a3,56(a4) # f8100038 <__freertos_irq_stack_top+0xf80e6f38>
    314c:	40f686b3          	sub	a3,a3,a5
    3150:	fe06cce3          	bltz	a3,3148 <game_run.constprop.0+0xa98>
    3154:	0ff0000f          	fence
    3158:	08472683          	lw	a3,132(a4)
    315c:	08072703          	lw	a4,128(a4)
    3160:	5e069663          	bnez	a3,374c <game_run.constprop.0+0x109c>
    3164:	f8101537          	lui	a0,0xf8101
    3168:	00052703          	lw	a4,0(a0) # f8101000 <__freertos_irq_stack_top+0xf80e7f00>
    316c:	445357b7          	lui	a5,0x44535
    3170:	03178793          	addi	a5,a5,49 # 44535031 <__freertos_irq_stack_top+0x4451bf31>
    3174:	00f70463          	beq	a4,a5,317c <game_run.constprop.0+0xacc>
    3178:	3fd0106f          	j	4d74 <game_run.constprop.0+0x26c4>
    317c:	00452703          	lw	a4,4(a0)
    3180:	000307b7          	lui	a5,0x30
    3184:	00f70463          	beq	a4,a5,318c <game_run.constprop.0+0xadc>
    3188:	3ed0106f          	j	4d74 <game_run.constprop.0+0x26c4>
    318c:	00852783          	lw	a5,8(a0)
    3190:	0097f793          	andi	a5,a5,9
    3194:	00078463          	beqz	a5,319c <game_run.constprop.0+0xaec>
    3198:	3dd0106f          	j	4d74 <game_run.constprop.0+0x26c4>
    319c:	00c52783          	lw	a5,12(a0)
    31a0:	01052683          	lw	a3,16(a0)
    31a4:	00079463          	bnez	a5,31ac <game_run.constprop.0+0xafc>
    31a8:	3cd0106f          	j	4d74 <game_run.constprop.0+0x26c4>
    31ac:	00069463          	bnez	a3,31b4 <game_run.constprop.0+0xb04>
    31b0:	3c50106f          	j	4d74 <game_run.constprop.0+0x26c4>
    31b4:	00001837          	lui	a6,0x1
    31b8:	00179793          	slli	a5,a5,0x1
    31bc:	a0080813          	addi	a6,a6,-1536 # a00 <CUSTOM2+0x9a5>
    31c0:	00f87463          	bgeu	a6,a5,31c8 <game_run.constprop.0+0xb18>
    31c4:	3b10106f          	j	4d74 <game_run.constprop.0+0x26c4>
    31c8:	fff68693          	addi	a3,a3,-1
    31cc:	00269713          	slli	a4,a3,0x2
    31d0:	00d705b3          	add	a1,a4,a3
    31d4:	01e6d613          	srli	a2,a3,0x1e
    31d8:	ffe006b7          	lui	a3,0xffe00
    31dc:	00e5b733          	sltu	a4,a1,a4
    31e0:	fff68693          	addi	a3,a3,-1 # ffdfffff <__freertos_irq_stack_top+0xffde6eff>
    31e4:	00d786b3          	add	a3,a5,a3
    31e8:	00c70733          	add	a4,a4,a2
    31ec:	00f6b7b3          	sltu	a5,a3,a5
    31f0:	00959613          	slli	a2,a1,0x9
    31f4:	00971713          	slli	a4,a4,0x9
    31f8:	0175d593          	srli	a1,a1,0x17
    31fc:	00e5e733          	or	a4,a1,a4
    3200:	00d606b3          	add	a3,a2,a3
    3204:	40f007b3          	neg	a5,a5
    3208:	00c6b633          	sltu	a2,a3,a2
    320c:	40e787b3          	sub	a5,a5,a4
    3210:	00c78463          	beq	a5,a2,3218 <game_run.constprop.0+0xb68>
    3214:	3610106f          	j	4d74 <game_run.constprop.0+0x26c4>
    3218:	ffc007b7          	lui	a5,0xffc00
    321c:	ffe78793          	addi	a5,a5,-2 # ffbffffe <__freertos_irq_stack_top+0xffbe6efe>
    3220:	00d7e463          	bltu	a5,a3,3228 <game_run.constprop.0+0xb78>
    3224:	3510106f          	j	4d74 <game_run.constprop.0+0x26c4>
    3228:	002007b7          	lui	a5,0x200
    322c:	00f52a23          	sw	a5,20(a0)
    3230:	004007b7          	lui	a5,0x400
    3234:	00f52c23          	sw	a5,24(a0)
    3238:	01052e23          	sw	a6,28(a0)
    323c:	02052023          	sw	zero,32(a0)
    3240:	0ff0000f          	fence
    3244:	00100793          	li	a5,1
    3248:	02f52223          	sw	a5,36(a0)
    324c:	0ff0000f          	fence
    3250:	f8101637          	lui	a2,0xf8101
    3254:	00862783          	lw	a5,8(a2) # f8101008 <__freertos_irq_stack_top+0xf80e7f08>
    3258:	0087f713          	andi	a4,a5,8
    325c:	fe071ce3          	bnez	a4,3254 <game_run.constprop.0+0xba4>
    3260:	0107f713          	andi	a4,a5,16
    3264:	00070463          	beqz	a4,326c <game_run.constprop.0+0xbbc>
    3268:	2fd0106f          	j	4d64 <game_run.constprop.0+0x26b4>
    326c:	0017f093          	andi	ra,a5,1
    3270:	fe0082e3          	beqz	ra,3254 <game_run.constprop.0+0xba4>
    3274:	f81006b7          	lui	a3,0xf8100
    3278:	00c6a783          	lw	a5,12(a3) # f810000c <__freertos_irq_stack_top+0xf80e6f0c>
    327c:	0017f793          	andi	a5,a5,1
    3280:	00078463          	beqz	a5,3288 <game_run.constprop.0+0xbd8>
    3284:	2e90106f          	j	4d6c <game_run.constprop.0+0x26bc>
    3288:	00800737          	lui	a4,0x800
    328c:	04e6a423          	sw	a4,72(a3)
    3290:	008907b7          	lui	a5,0x890
    3294:	04f6a623          	sw	a5,76(a3)
    3298:	0ff0000f          	fence
    329c:	00c6a783          	lw	a5,12(a3)
    32a0:	0017f793          	andi	a5,a5,1
    32a4:	00078463          	beqz	a5,32ac <game_run.constprop.0+0xbfc>
    32a8:	2c50106f          	j	4d6c <game_run.constprop.0+0x26bc>
    32ac:	00700793          	li	a5,7
    32b0:	0af6a423          	sw	a5,168(a3)
    32b4:	0ff0000f          	fence
    32b8:	0046a583          	lw	a1,4(a3)
    32bc:	000507b7          	lui	a5,0x50
    32c0:	00f58463          	beq	a1,a5,32c8 <game_run.constprop.0+0xc18>
    32c4:	2a90106f          	j	4d6c <game_run.constprop.0+0x26bc>
    32c8:	00c6a783          	lw	a5,12(a3)
    32cc:	0017f793          	andi	a5,a5,1
    32d0:	00078463          	beqz	a5,32d8 <game_run.constprop.0+0xc28>
    32d4:	2990106f          	j	4d6c <game_run.constprop.0+0x26bc>
    32d8:	0ce6a823          	sw	a4,208(a3)
    32dc:	008047b7          	lui	a5,0x804
    32e0:	0cf6aa23          	sw	a5,212(a3)
    32e4:	04000793          	li	a5,64
    32e8:	0cf6ac23          	sw	a5,216(a3)
    32ec:	0ff0000f          	fence
    32f0:	f8102737          	lui	a4,0xf8102
    32f4:	00400793          	li	a5,4
    32f8:	02f72223          	sw	a5,36(a4) # f8102024 <__freertos_irq_stack_top+0xf80e8f24>
    32fc:	00200793          	li	a5,2
    3300:	02f72423          	sw	a5,40(a4)
    3304:	10000513          	li	a0,256
    3308:	02a72623          	sw	a0,44(a4)
    330c:	0ff0000f          	fence
    3310:	00300793          	li	a5,3
    3314:	02f72023          	sw	a5,32(a4)
    3318:	0ff0000f          	fence
    331c:	00100793          	li	a5,1
    3320:	02f72a23          	sw	a5,52(a4)
    3324:	0ff0000f          	fence
    3328:	f8b0c5b7          	lui	a1,0xf8b0c
    332c:	ff85a983          	lw	s3,-8(a1) # f8b0bff8 <__freertos_irq_stack_top+0xf8af2ef8>
    3330:	ff85a803          	lw	a6,-8(a1)
    3334:	0ee12823          	sw	a4,240(sp)
    3338:	000e1737          	lui	a4,0xe1
    333c:	0ec12623          	sw	a2,236(sp)
    3340:	0ed12423          	sw	a3,232(sp)
    3344:	0e712a23          	sw	t2,244(sp)
    3348:	0e012c23          	sw	zero,248(sp)
    334c:	0e012e23          	sw	zero,252(sp)
    3350:	10012023          	sw	zero,256(sp)
    3354:	10012223          	sw	zero,260(sp)
    3358:	10012423          	sw	zero,264(sp)
    335c:	10012623          	sw	zero,268(sp)
    3360:	10e12823          	sw	a4,272(sp)
    3364:	10012a23          	sw	zero,276(sp)
    3368:	10012c23          	sw	zero,280(sp)
    336c:	10012e23          	sw	zero,284(sp)
    3370:	ff85a703          	lw	a4,-8(a1)
    3374:	00a007b7          	lui	a5,0xa00
    3378:	46525737          	lui	a4,0x46525
    337c:	d3770713          	addi	a4,a4,-713 # 46524d37 <__freertos_irq_stack_top+0x4650bc37>
    3380:	00e7a023          	sw	a4,0(a5) # a00000 <__freertos_irq_stack_top+0x9e6f00>
    3384:	00001737          	lui	a4,0x1
    3388:	00a7a223          	sw	a0,4(a5)
    338c:	80070713          	addi	a4,a4,-2048 # 800 <CUSTOM2+0x7a5>
    3390:	00e7a423          	sw	a4,8(a5)
    3394:	0007a623          	sw	zero,12(a5)
    3398:	0077a823          	sw	t2,16(a5)
    339c:	50000713          	li	a4,1280
    33a0:	00e7aa23          	sw	a4,20(a5)
    33a4:	2d000713          	li	a4,720
    33a8:	00e7ac23          	sw	a4,24(a5)
    33ac:	06862683          	lw	a3,104(a2)
    33b0:	00c00737          	lui	a4,0xc00
    33b4:	00b00637          	lui	a2,0xb00
    33b8:	00d7ae23          	sw	a3,28(a5)
    33bc:	494e57b7          	lui	a5,0x494e5
    33c0:	03578793          	addi	a5,a5,53 # 494e5035 <__freertos_irq_stack_top+0x494cbf35>
    33c4:	00f72023          	sw	a5,0(a4) # c00000 <__freertos_irq_stack_top+0xbe6f00>
    33c8:	013537b7          	lui	a5,0x1353
    33cc:	83978793          	addi	a5,a5,-1991 # 1352839 <__freertos_irq_stack_top+0x1339739>
    33d0:	00f72223          	sw	a5,4(a4)
    33d4:	000107b7          	lui	a5,0x10
    33d8:	00f72423          	sw	a5,8(a4)
    33dc:	00072623          	sw	zero,12(a4)
    33e0:	00072823          	sw	zero,16(a4)
    33e4:	03c00793          	li	a5,60
    33e8:	00f72a23          	sw	a5,20(a4)
    33ec:	04c12703          	lw	a4,76(sp)
    33f0:	20000793          	li	a5,512
    33f4:	000046b7          	lui	a3,0x4
    33f8:	34f72a23          	sw	a5,852(a4)
    33fc:	00000793          	li	a5,0
    3400:	00279713          	slli	a4,a5,0x2
    3404:	00c70733          	add	a4,a4,a2
    3408:	00f72023          	sw	a5,0(a4)
    340c:	00178793          	addi	a5,a5,1 # 10001 <game_runtime.c.8c6d4d05+0x7341>
    3410:	fed798e3          	bne	a5,a3,3400 <game_run.constprop.0+0xd50>
    3414:	03c00793          	li	a5,60
    3418:	02f3d7b3          	divu	a5,t2,a5
    341c:	02012c23          	sw	zero,56(sp)
    3420:	02012023          	sw	zero,32(sp)
    3424:	00012e23          	sw	zero,28(sp)
    3428:	00012a23          	sw	zero,20(sp)
    342c:	00012c23          	sw	zero,24(sp)
    3430:	00000d13          	li	s10,0
    3434:	00000413          	li	s0,0
    3438:	02012623          	sw	zero,44(sp)
    343c:	00200493          	li	s1,2
    3440:	00200a13          	li	s4,2
    3444:	fff00913          	li	s2,-1
    3448:	08712023          	sw	t2,128(sp)
    344c:	00008a93          	mv	s5,ra
    3450:	04f12c23          	sw	a5,88(sp)
    3454:	8c818793          	addi	a5,gp,-1848 # 5d68 <records>
    3458:	06f12823          	sw	a5,112(sp)
    345c:	000097b7          	lui	a5,0x9
    3460:	80078793          	addi	a5,a5,-2048 # 8800 <game_visual.c.75de00fc+0x37e>
    3464:	04f12423          	sw	a5,72(sp)
    3468:	000127b7          	lui	a5,0x12
    346c:	04878793          	addi	a5,a5,72 # 12048 <game_runtime.c.8c6d4d05+0x9388>
    3470:	06f12e23          	sw	a5,124(sp)
    3474:	0e810513          	addi	a0,sp,232
    3478:	fc0fe0ef          	jal	ra,1c38 <service_frame>
    347c:	00100c93          	li	s9,1
    3480:	f8102637          	lui	a2,0xf8102
    3484:	f8b0c7b7          	lui	a5,0xf8b0c
    3488:	ff87ab83          	lw	s7,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af2ef8>
    348c:	01962623          	sw	s9,12(a2) # f810200c <__freertos_irq_stack_top+0xf80e8f0c>
    3490:	0ff0000f          	fence
    3494:	413b87b3          	sub	a5,s7,s3
    3498:	00479713          	slli	a4,a5,0x4
    349c:	40f706b3          	sub	a3,a4,a5
    34a0:	00d73733          	sltu	a4,a4,a3
    34a4:	01c7d793          	srli	a5,a5,0x1c
    34a8:	40e787b3          	sub	a5,a5,a4
    34ac:	00279793          	slli	a5,a5,0x2
    34b0:	00269713          	slli	a4,a3,0x2
    34b4:	01e6d693          	srli	a3,a3,0x1e
    34b8:	00f6e7b3          	or	a5,a3,a5
    34bc:	02c12683          	lw	a3,44(sp)
    34c0:	00870c33          	add	s8,a4,s0
    34c4:	00ec3733          	sltu	a4,s8,a4
    34c8:	00d787b3          	add	a5,a5,a3
    34cc:	01062d83          	lw	s11,16(a2)
    34d0:	00f709b3          	add	s3,a4,a5
    34d4:	01462883          	lw	a7,20(a2)
    34d8:	08012403          	lw	s0,128(sp)
    34dc:	01862803          	lw	a6,24(a2)
    34e0:	01812783          	lw	a5,24(sp)
    34e4:	00040613          	mv	a2,s0
    34e8:	00000693          	li	a3,0
    34ec:	0107e7b3          	or	a5,a5,a6
    34f0:	000c0513          	mv	a0,s8
    34f4:	00098593          	mv	a1,s3
    34f8:	011d6d33          	or	s10,s10,a7
    34fc:	00f12c23          	sw	a5,24(sp)
    3500:	0e9010ef          	jal	ra,4de8 <__udivdi3>
    3504:	00050793          	mv	a5,a0
    3508:	00040613          	mv	a2,s0
    350c:	000c0513          	mv	a0,s8
    3510:	00000693          	li	a3,0
    3514:	00098593          	mv	a1,s3
    3518:	00078c13          	mv	s8,a5
    351c:	585010ef          	jal	ra,52a0 <__umoddi3>
    3520:	02b12623          	sw	a1,44(sp)
    3524:	00050413          	mv	s0,a0
    3528:	018ce463          	bltu	s9,s8,3530 <game_run.constprop.0+0xe80>
    352c:	7440106f          	j	4c70 <game_run.constprop.0+0x25c0>
    3530:	010df793          	andi	a5,s11,16
    3534:	60000093          	li	ra,1536
    3538:	00078463          	beqz	a5,3540 <game_run.constprop.0+0xe90>
    353c:	20000093          	li	ra,512
    3540:	003dd713          	srli	a4,s11,0x3
    3544:	002dd793          	srli	a5,s11,0x2
    3548:	001dd693          	srli	a3,s11,0x1
    354c:	0016f693          	andi	a3,a3,1
    3550:	00177713          	andi	a4,a4,1
    3554:	0017f793          	andi	a5,a5,1
    3558:	06d12a23          	sw	a3,116(sp)
    355c:	40f707b3          	sub	a5,a4,a5
    3560:	001df693          	andi	a3,s11,1
    3564:	000d0993          	mv	s3,s10
    3568:	06d12c23          	sw	a3,120(sp)
    356c:	000c0d13          	mv	s10,s8
    3570:	04f12223          	sw	a5,68(sp)
    3574:	000b8c13          	mv	s8,s7
    3578:	03212823          	sw	s2,48(sp)
    357c:	000a0c93          	mv	s9,s4
    3580:	02912a23          	sw	s1,52(sp)
    3584:	04112823          	sw	ra,80(sp)
    3588:	0e810513          	addi	a0,sp,232
    358c:	eacfe0ef          	jal	ra,1c38 <service_frame>
    3590:	03812583          	lw	a1,56(sp)
    3594:	000107b7          	lui	a5,0x10
    3598:	00f5e463          	bltu	a1,a5,35a0 <game_run.constprop.0+0xef0>
    359c:	7b00106f          	j	4d4c <game_run.constprop.0+0x269c>
    35a0:	00458793          	addi	a5,a1,4
    35a4:	00c00737          	lui	a4,0xc00
    35a8:	00479693          	slli	a3,a5,0x4
    35ac:	00468793          	addi	a5,a3,4 # 4004 <game_run.constprop.0+0x1954>
    35b0:	00d706b3          	add	a3,a4,a3
    35b4:	00b6a023          	sw	a1,0(a3)
    35b8:	00f70633          	add	a2,a4,a5
    35bc:	00478693          	addi	a3,a5,4 # 10004 <game_runtime.c.8c6d4d05+0x7344>
    35c0:	01b62023          	sw	s11,0(a2)
    35c4:	00d706b3          	add	a3,a4,a3
    35c8:	0136a023          	sw	s3,0(a3)
    35cc:	01812683          	lw	a3,24(sp)
    35d0:	00878793          	addi	a5,a5,8
    35d4:	00f707b3          	add	a5,a4,a5
    35d8:	00d7a023          	sw	a3,0(a5)
    35dc:	0330000f          	fence	rw,rw
    35e0:	00158793          	addi	a5,a1,1
    35e4:	02f12c23          	sw	a5,56(sp)
    35e8:	00f72623          	sw	a5,12(a4) # c0000c <__freertos_irq_stack_top+0xbe6f0c>
    35ec:	02812683          	lw	a3,40(sp)
    35f0:	f8b0c737          	lui	a4,0xf8b0c
    35f4:	ff872b03          	lw	s6,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af2ef8>
    35f8:	0086a783          	lw	a5,8(a3)
    35fc:	01b6a823          	sw	s11,16(a3)
    3600:	0426ca03          	lbu	s4,66(a3)
    3604:	00178793          	addi	a5,a5,1
    3608:	00f6a423          	sw	a5,8(a3)
    360c:	1009f793          	andi	a5,s3,256
    3610:	00f12c23          	sw	a5,24(sp)
    3614:	00078463          	beqz	a5,361c <game_run.constprop.0+0xf6c>
    3618:	6680106f          	j	4c80 <game_run.constprop.0+0x25d0>
    361c:	0809f793          	andi	a5,s3,128
    3620:	040786e3          	beqz	a5,3e6c <game_run.constprop.0+0x17bc>
    3624:	02812703          	lw	a4,40(sp)
    3628:	04374783          	lbu	a5,67(a4)
    362c:	040790e3          	bnez	a5,3e6c <game_run.constprop.0+0x17bc>
    3630:	001a4793          	xori	a5,s4,1
    3634:	04f70123          	sb	a5,66(a4)
    3638:	00100793          	li	a5,1
    363c:	56fa1e63          	bne	s4,a5,3bb8 <game_run.constprop.0+0x1508>
    3640:	02812703          	lw	a4,40(sp)
    3644:	07812683          	lw	a3,120(sp)
    3648:	02c72783          	lw	a5,44(a4)
    364c:	02f12e23          	sw	a5,60(sp)
    3650:	03072783          	lw	a5,48(a4)
    3654:	04f12023          	sw	a5,64(sp)
    3658:	07412783          	lw	a5,116(sp)
    365c:	40d78733          	sub	a4,a5,a3
    3660:	10d79a63          	bne	a5,a3,3774 <game_run.constprop.0+0x10c4>
    3664:	05012783          	lw	a5,80(sp)
    3668:	02f70733          	mul	a4,a4,a5
    366c:	03c12603          	lw	a2,60(sp)
    3670:	0003b6b7          	lui	a3,0x3b
    3674:	00c70733          	add	a4,a4,a2
    3678:	00e6d463          	bge	a3,a4,3680 <game_run.constprop.0+0xfd0>
    367c:	0003b737          	lui	a4,0x3b
    3680:	000016b7          	lui	a3,0x1
    3684:	00d75463          	bge	a4,a3,368c <game_run.constprop.0+0xfdc>
    3688:	00001737          	lui	a4,0x1
    368c:	04412683          	lw	a3,68(sp)
    3690:	02f687b3          	mul	a5,a3,a5
    3694:	02812683          	lw	a3,40(sp)
    3698:	02e6a623          	sw	a4,44(a3) # 102c <init+0x24>
    369c:	04012683          	lw	a3,64(sp)
    36a0:	0002c737          	lui	a4,0x2c
    36a4:	00d787b3          	add	a5,a5,a3
    36a8:	00f75463          	bge	a4,a5,36b0 <game_run.constprop.0+0x1000>
    36ac:	0002c7b7          	lui	a5,0x2c
    36b0:	00001737          	lui	a4,0x1
    36b4:	00e7d463          	bge	a5,a4,36bc <game_run.constprop.0+0x100c>
    36b8:	000017b7          	lui	a5,0x1
    36bc:	02812683          	lw	a3,40(sp)
    36c0:	0386d703          	lhu	a4,56(a3)
    36c4:	02f6a823          	sw	a5,48(a3)
    36c8:	00070663          	beqz	a4,36d4 <game_run.constprop.0+0x1024>
    36cc:	fff70713          	addi	a4,a4,-1 # fff <CUSTOM2+0xfa4>
    36d0:	02e69c23          	sh	a4,56(a3)
    36d4:	0409f993          	andi	s3,s3,64
    36d8:	0c098863          	beqz	s3,37a8 <game_run.constprop.0+0x10f8>
    36dc:	02812603          	lw	a2,40(sp)
    36e0:	04164783          	lbu	a5,65(a2)
    36e4:	0c078263          	beqz	a5,37a8 <game_run.constprop.0+0x10f8>
    36e8:	fff78693          	addi	a3,a5,-1 # fff <CUSTOM2+0xfa4>
    36ec:	04d600a3          	sb	a3,65(a2)
    36f0:	07800693          	li	a3,120
    36f4:	03465783          	lhu	a5,52(a2)
    36f8:	03665703          	lhu	a4,54(a2)
    36fc:	01462883          	lw	a7,20(a2)
    3700:	02d61c23          	sh	a3,56(a2)
    3704:	00000813          	li	a6,0
    3708:	00000613          	li	a2,0
    370c:	00008337          	lui	t1,0x8
    3710:	08f87263          	bgeu	a6,a5,3794 <game_run.constprop.0+0x10e4>
    3714:	000065b7          	lui	a1,0x6
    3718:	006806b3          	add	a3,a6,t1
    371c:	0ac58513          	addi	a0,a1,172 # 60ac <game>
    3720:	00169693          	slli	a3,a3,0x1
    3724:	00d506b3          	add	a3,a0,a3
    3728:	0006df03          	lhu	t5,0(a3)
    372c:	0ac58593          	addi	a1,a1,172
    3730:	005f1e93          	slli	t4,t5,0x5
    3734:	01d58eb3          	add	t4,a1,t4
    3738:	01aec583          	lbu	a1,26(t4)
    373c:	00059463          	bnez	a1,3744 <game_run.constprop.0+0x1094>
    3740:	1040106f          	j	4844 <game_run.constprop.0+0x2194>
    3744:	00180813          	addi	a6,a6,1
    3748:	fc9ff06f          	j	3710 <game_run.constprop.0+0x1060>
    374c:	40e787b3          	sub	a5,a5,a4
    3750:	a007cae3          	bltz	a5,3164 <game_run.constprop.0+0xab4>
    3754:	00100513          	li	a0,1
    3758:	cbcfe0ef          	jal	ra,1c14 <stop>
    375c:	00088813          	mv	a6,a7
    3760:	28000593          	li	a1,640
    3764:	02000a93          	li	s5,32
    3768:	01400b93          	li	s7,20
    376c:	00c00313          	li	t1,12
    3770:	9a0ff06f          	j	2910 <game_run.constprop.0+0x260>
    3774:	05012683          	lw	a3,80(sp)
    3778:	04412603          	lw	a2,68(sp)
    377c:	00068793          	mv	a5,a3
    3780:	ee0604e3          	beqz	a2,3668 <game_run.constprop.0+0xfb8>
    3784:	0b500793          	li	a5,181
    3788:	02f687b3          	mul	a5,a3,a5
    378c:	4087d793          	srai	a5,a5,0x8
    3790:	ed9ff06f          	j	3668 <game_run.constprop.0+0xfb8>
    3794:	00060a63          	beqz	a2,37a8 <game_run.constprop.0+0x10f8>
    3798:	02812683          	lw	a3,40(sp)
    379c:	02e69b23          	sh	a4,54(a3)
    37a0:	0116aa23          	sw	a7,20(a3)
    37a4:	02f69a23          	sh	a5,52(a3)
    37a8:	02812683          	lw	a3,40(sp)
    37ac:	f8b0c7b7          	lui	a5,0xf8b0c
    37b0:	ff87a483          	lw	s1,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af2ef8>
    37b4:	03e6d703          	lhu	a4,62(a3)
    37b8:	00c6a903          	lw	s2,12(a3)
    37bc:	0446d783          	lhu	a5,68(a3)
    37c0:	00071463          	bnez	a4,37c8 <game_run.constprop.0+0x1118>
    37c4:	0f00106f          	j	48b4 <game_run.constprop.0+0x2204>
    37c8:	fff70793          	addi	a5,a4,-1
    37cc:	01079793          	slli	a5,a5,0x10
    37d0:	0107d793          	srli	a5,a5,0x10
    37d4:	02f69f23          	sh	a5,62(a3)
    37d8:	00079663          	bnez	a5,37e4 <game_run.constprop.0+0x1134>
    37dc:	02800793          	li	a5,40
    37e0:	02f69e23          	sh	a5,60(a3)
    37e4:	02812683          	lw	a3,40(sp)
    37e8:	020df713          	andi	a4,s11,32
    37ec:	03a6d783          	lhu	a5,58(a3)
    37f0:	24078863          	beqz	a5,3a40 <game_run.constprop.0+0x1390>
    37f4:	fff78793          	addi	a5,a5,-1
    37f8:	01079793          	slli	a5,a5,0x10
    37fc:	0107d793          	srli	a5,a5,0x10
    3800:	02f69d23          	sh	a5,58(a3)
    3804:	00070463          	beqz	a4,380c <game_run.constprop.0+0x115c>
    3808:	22078e63          	beqz	a5,3a44 <game_run.constprop.0+0x1394>
    380c:	02812603          	lw	a2,40(sp)
    3810:	f8b0c7b7          	lui	a5,0xf8b0c
    3814:	ff87a683          	lw	a3,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af2ef8>
    3818:	ff87a703          	lw	a4,-8(a5)
    381c:	02c62783          	lw	a5,44(a2)
    3820:	03c65883          	lhu	a7,60(a2)
    3824:	03865383          	lhu	t2,56(a2)
    3828:	06f12223          	sw	a5,100(sp)
    382c:	03062783          	lw	a5,48(a2)
    3830:	03465303          	lhu	t1,52(a2)
    3834:	03665283          	lhu	t0,54(a2)
    3838:	06f12423          	sw	a5,104(sp)
    383c:	04664783          	lbu	a5,70(a2)
    3840:	01462803          	lw	a6,20(a2)
    3844:	409685b3          	sub	a1,a3,s1
    3848:	00000e93          	li	t4,0
    384c:	00000e13          	li	t3,0
    3850:	00000613          	li	a2,0
    3854:	09812223          	sw	s8,132(sp)
    3858:	09912623          	sw	s9,140(sp)
    385c:	09a12823          	sw	s10,144(sp)
    3860:	09b12e23          	sw	s11,156(sp)
    3864:	0b612023          	sw	s6,160(sp)
    3868:	06f12623          	sw	a5,108(sp)
    386c:	00000993          	li	s3,0
    3870:	00000f13          	li	t5,0
    3874:	00008fb7          	lui	t6,0x8
    3878:	09412423          	sw	s4,136(sp)
    387c:	00030b93          	mv	s7,t1
    3880:	04c12a23          	sw	a2,84(sp)
    3884:	000e8c93          	mv	s9,t4
    3888:	000e0d13          	mv	s10,t3
    388c:	09512a23          	sw	s5,148(sp)
    3890:	00028c13          	mv	s8,t0
    3894:	08b12c23          	sw	a1,152(sp)
    3898:	00088d93          	mv	s11,a7
    389c:	00038b13          	mv	s6,t2
    38a0:	0ae12223          	sw	a4,164(sp)
    38a4:	017ce463          	bltu	s9,s7,38ac <game_run.constprop.0+0x11fc>
    38a8:	2a80106f          	j	4b50 <game_run.constprop.0+0x24a0>
    38ac:	00006737          	lui	a4,0x6
    38b0:	01fc87b3          	add	a5,s9,t6
    38b4:	0ac70693          	addi	a3,a4,172 # 60ac <game>
    38b8:	00179793          	slli	a5,a5,0x1
    38bc:	00f687b3          	add	a5,a3,a5
    38c0:	0007d783          	lhu	a5,0(a5)
    38c4:	00100693          	li	a3,1
    38c8:	00579a13          	slli	s4,a5,0x5
    38cc:	04f12e23          	sw	a5,92(sp)
    38d0:	0ac70793          	addi	a5,a4,172
    38d4:	014787b3          	add	a5,a5,s4
    38d8:	01c7c703          	lbu	a4,28(a5)
    38dc:	0007a503          	lw	a0,0(a5)
    38e0:	0047a583          	lw	a1,4(a5)
    38e4:	06e12023          	sw	a4,96(sp)
    38e8:	00d71463          	bne	a4,a3,38f0 <game_run.constprop.0+0x1240>
    38ec:	1cc0106f          	j	4ab8 <game_run.constprop.0+0x2408>
    38f0:	000067b7          	lui	a5,0x6
    38f4:	0ac78793          	addi	a5,a5,172 # 60ac <game>
    38f8:	014787b3          	add	a5,a5,s4
    38fc:	0167d703          	lhu	a4,22(a5)
    3900:	0087a903          	lw	s2,8(a5)
    3904:	00c7a483          	lw	s1,12(a5)
    3908:	01a7c683          	lbu	a3,26(a5)
    390c:	01250933          	add	s2,a0,s2
    3910:	009584b3          	add	s1,a1,s1
    3914:	00170713          	addi	a4,a4,1
    3918:	0127a023          	sw	s2,0(a5)
    391c:	0097a223          	sw	s1,4(a5)
    3920:	00e79b23          	sh	a4,22(a5)
    3924:	000027b7          	lui	a5,0x2
    3928:	00f90ab3          	add	s5,s2,a5
    392c:	00068463          	beqz	a3,3934 <game_run.constprop.0+0x1284>
    3930:	1b40106f          	j	4ae4 <game_run.constprop.0+0x2434>
    3934:	0b012623          	sw	a6,172(sp)
    3938:	04012803          	lw	a6,64(sp)
    393c:	06812683          	lw	a3,104(sp)
    3940:	06412603          	lw	a2,100(sp)
    3944:	410585b3          	sub	a1,a1,a6
    3948:	03c12803          	lw	a6,60(sp)
    394c:	80078793          	addi	a5,a5,-2048 # 1800 <game_spawn.constprop.0.isra.0+0x20>
    3950:	70000713          	li	a4,1792
    3954:	41050533          	sub	a0,a0,a6
    3958:	40d486b3          	sub	a3,s1,a3
    395c:	40c90633          	sub	a2,s2,a2
    3960:	0be12423          	sw	t5,168(sp)
    3964:	b81fd0ef          	jal	ra,14e4 <game_sweep>
    3968:	00157713          	andi	a4,a0,1
    396c:	0a812f03          	lw	t5,168(sp)
    3970:	0ac12803          	lw	a6,172(sp)
    3974:	00050793          	mv	a5,a0
    3978:	00008fb7          	lui	t6,0x8
    397c:	10070263          	beqz	a4,3a80 <game_run.constprop.0+0x13d0>
    3980:	100b1063          	bnez	s6,3a80 <game_run.constprop.0+0x13d0>
    3984:	06c12703          	lw	a4,108(sp)
    3988:	0e071c63          	bnez	a4,3a80 <game_run.constprop.0+0x13d0>
    398c:	02812683          	lw	a3,40(sp)
    3990:	0406c783          	lbu	a5,64(a3)
    3994:	0246a703          	lw	a4,36(a3)
    3998:	fff78793          	addi	a5,a5,-1
    399c:	00170713          	addi	a4,a4,1
    39a0:	0ff7f793          	zext.b	a5,a5
    39a4:	02e6a223          	sw	a4,36(a3)
    39a8:	04f68023          	sb	a5,64(a3)
    39ac:	0c079863          	bnez	a5,3a7c <game_run.constprop.0+0x13cc>
    39b0:	00100793          	li	a5,1
    39b4:	04f681a3          	sb	a5,67(a3)
    39b8:	00100f13          	li	t5,1
    39bc:	07800b13          	li	s6,120
    39c0:	fffb8313          	addi	t1,s7,-1
    39c4:	01031b93          	slli	s7,t1,0x10
    39c8:	010bdb93          	srli	s7,s7,0x10
    39cc:	000065b7          	lui	a1,0x6
    39d0:	01fb87b3          	add	a5,s7,t6
    39d4:	0ac58713          	addi	a4,a1,172 # 60ac <game>
    39d8:	00179793          	slli	a5,a5,0x1
    39dc:	00f707b3          	add	a5,a4,a5
    39e0:	0007d603          	lhu	a2,0(a5)
    39e4:	04812783          	lw	a5,72(sp)
    39e8:	0ac58513          	addi	a0,a1,172
    39ec:	0ac58593          	addi	a1,a1,172
    39f0:	00fc0733          	add	a4,s8,a5
    39f4:	01fc87b3          	add	a5,s9,t6
    39f8:	00179793          	slli	a5,a5,0x1
    39fc:	00f507b3          	add	a5,a0,a5
    3a00:	00c79023          	sh	a2,0(a5)
    3a04:	05c12783          	lw	a5,92(sp)
    3a08:	00171713          	slli	a4,a4,0x1
    3a0c:	00561693          	slli	a3,a2,0x5
    3a10:	001c0293          	addi	t0,s8,1
    3a14:	00e58733          	add	a4,a1,a4
    3a18:	00d506b3          	add	a3,a0,a3
    3a1c:	01450a33          	add	s4,a0,s4
    3a20:	00f71023          	sh	a5,0(a4)
    3a24:	01029c13          	slli	s8,t0,0x10
    3a28:	00100793          	li	a5,1
    3a2c:	01969c23          	sh	s9,24(a3)
    3a30:	000a0f23          	sb	zero,30(s4)
    3a34:	010c5c13          	srli	s8,s8,0x10
    3a38:	04f12a23          	sw	a5,84(sp)
    3a3c:	e69ff06f          	j	38a4 <game_run.constprop.0+0x11f4>
    3a40:	dc0706e3          	beqz	a4,380c <game_run.constprop.0+0x115c>
    3a44:	02812903          	lw	s2,40(sp)
    3a48:	fffff5b7          	lui	a1,0xfffff
    3a4c:	00100793          	li	a5,1
    3a50:	03092883          	lw	a7,48(s2)
    3a54:	02c92503          	lw	a0,44(s2)
    3a58:	40058693          	addi	a3,a1,1024 # fffff400 <__freertos_irq_stack_top+0xfffe6300>
    3a5c:	00000813          	li	a6,0
    3a60:	05a00713          	li	a4,90
    3a64:	00000613          	li	a2,0
    3a68:	011585b3          	add	a1,a1,a7
    3a6c:	d75fd0ef          	jal	ra,17e0 <game_spawn.constprop.0.isra.0>
    3a70:	00600793          	li	a5,6
    3a74:	02f91d23          	sh	a5,58(s2)
    3a78:	d95ff06f          	j	380c <game_run.constprop.0+0x115c>
    3a7c:	f3dff06f          	j	39b8 <game_run.constprop.0+0x1308>
    3a80:	0037f793          	andi	a5,a5,3
    3a84:	00200713          	li	a4,2
    3a88:	08e78263          	beq	a5,a4,3b0c <game_run.constprop.0+0x145c>
    3a8c:	000407b7          	lui	a5,0x40
    3a90:	0357fc63          	bgeu	a5,s5,3ac8 <game_run.constprop.0+0x1418>
    3a94:	000107b7          	lui	a5,0x10
    3a98:	00f90933          	add	s2,s2,a5
    3a9c:	0005c7b7          	lui	a5,0x5c
    3aa0:	0127e663          	bltu	a5,s2,3aac <game_run.constprop.0+0x13fc>
    3aa4:	ffff07b7          	lui	a5,0xffff0
    3aa8:	0cf4d063          	bge	s1,a5,3b68 <game_run.constprop.0+0x14b8>
    3aac:	000067b7          	lui	a5,0x6
    3ab0:	0ac78793          	addi	a5,a5,172 # 60ac <game>
    3ab4:	01478733          	add	a4,a5,s4
    3ab8:	01475783          	lhu	a5,20(a4)
    3abc:	fff78793          	addi	a5,a5,-1
    3ac0:	00f71a23          	sh	a5,20(a4)
    3ac4:	efdff06f          	j	39c0 <game_run.constprop.0+0x1310>
    3ac8:	ffffe7b7          	lui	a5,0xffffe
    3acc:	08f4da63          	bge	s1,a5,3b60 <game_run.constprop.0+0x14b0>
    3ad0:	ffff07b7          	lui	a5,0xffff0
    3ad4:	fcf4cce3          	blt	s1,a5,3aac <game_run.constprop.0+0x13fc>
    3ad8:	000067b7          	lui	a5,0x6
    3adc:	0ac78793          	addi	a5,a5,172 # 60ac <game>
    3ae0:	01478733          	add	a4,a5,s4
    3ae4:	01475783          	lhu	a5,20(a4)
    3ae8:	fff78793          	addi	a5,a5,-1
    3aec:	01079793          	slli	a5,a5,0x10
    3af0:	0107d793          	srli	a5,a5,0x10
    3af4:	00f71a23          	sh	a5,20(a4)
    3af8:	ec0784e3          	beqz	a5,39c0 <game_run.constprop.0+0x1310>
    3afc:	06012783          	lw	a5,96(sp)
    3b00:	ec0780e3          	beqz	a5,39c0 <game_run.constprop.0+0x1310>
    3b04:	001c8c93          	addi	s9,s9,1
    3b08:	d9dff06f          	j	38a4 <game_run.constprop.0+0x11f4>
    3b0c:	000067b7          	lui	a5,0x6
    3b10:	0ac78793          	addi	a5,a5,172 # 60ac <game>
    3b14:	01478733          	add	a4,a5,s4
    3b18:	01d74783          	lbu	a5,29(a4)
    3b1c:	f60798e3          	bnez	a5,3a8c <game_run.constprop.0+0x13dc>
    3b20:	02812603          	lw	a2,40(sp)
    3b24:	00100693          	li	a3,1
    3b28:	00d70ea3          	sb	a3,29(a4)
    3b2c:	01862783          	lw	a5,24(a2)
    3b30:	00a80813          	addi	a6,a6,10
    3b34:	00178793          	addi	a5,a5,1
    3b38:	00f62c23          	sw	a5,24(a2)
    3b3c:	000407b7          	lui	a5,0x40
    3b40:	0757e063          	bltu	a5,s5,3ba0 <game_run.constprop.0+0x14f0>
    3b44:	ffffe7b7          	lui	a5,0xffffe
    3b48:	00f4da63          	bge	s1,a5,3b5c <game_run.constprop.0+0x14ac>
    3b4c:	ffff07b7          	lui	a5,0xffff0
    3b50:	00100993          	li	s3,1
    3b54:	f4f4cce3          	blt	s1,a5,3aac <game_run.constprop.0+0x13fc>
    3b58:	f81ff06f          	j	3ad8 <game_run.constprop.0+0x1428>
    3b5c:	00100993          	li	s3,1
    3b60:	0002f7b7          	lui	a5,0x2f
    3b64:	0097d863          	bge	a5,s1,3b74 <game_run.constprop.0+0x14c4>
    3b68:	0003d7b7          	lui	a5,0x3d
    3b6c:	f497c0e3          	blt	a5,s1,3aac <game_run.constprop.0+0x13fc>
    3b70:	f69ff06f          	j	3ad8 <game_run.constprop.0+0x1428>
    3b74:	000067b7          	lui	a5,0x6
    3b78:	0ac78793          	addi	a5,a5,172 # 60ac <game>
    3b7c:	01478733          	add	a4,a5,s4
    3b80:	01475783          	lhu	a5,20(a4)
    3b84:	fff78793          	addi	a5,a5,-1
    3b88:	01079793          	slli	a5,a5,0x10
    3b8c:	0107d793          	srli	a5,a5,0x10
    3b90:	00f71a23          	sh	a5,20(a4)
    3b94:	e20786e3          	beqz	a5,39c0 <game_run.constprop.0+0x1310>
    3b98:	001c8c93          	addi	s9,s9,1
    3b9c:	d09ff06f          	j	38a4 <game_run.constprop.0+0x11f4>
    3ba0:	000107b7          	lui	a5,0x10
    3ba4:	00f907b3          	add	a5,s2,a5
    3ba8:	0005c737          	lui	a4,0x5c
    3bac:	00100993          	li	s3,1
    3bb0:	eef76ee3          	bltu	a4,a5,3aac <game_run.constprop.0+0x13fc>
    3bb4:	ef1ff06f          	j	3aa4 <game_run.constprop.0+0x13f4>
    3bb8:	00000793          	li	a5,0
    3bbc:	00000593          	li	a1,0
    3bc0:	f8b0c6b7          	lui	a3,0xf8b0c
    3bc4:	ff86a703          	lw	a4,-8(a3) # f8b0bff8 <__freertos_irq_stack_top+0xf8af2ef8>
    3bc8:	01412503          	lw	a0,20(sp)
    3bcc:	ff86a683          	lw	a3,-8(a3)
    3bd0:	41670733          	sub	a4,a4,s6
    3bd4:	00e50733          	add	a4,a0,a4
    3bd8:	00e12a23          	sw	a4,20(sp)
    3bdc:	01c12703          	lw	a4,28(sp)
    3be0:	02812603          	lw	a2,40(sp)
    3be4:	00b70733          	add	a4,a4,a1
    3be8:	00e12e23          	sw	a4,28(sp)
    3bec:	02012703          	lw	a4,32(sp)
    3bf0:	04264603          	lbu	a2,66(a2)
    3bf4:	00f707b3          	add	a5,a4,a5
    3bf8:	02f12023          	sw	a5,32(sp)
    3bfc:	01461463          	bne	a2,s4,3c04 <game_run.constprop.0+0x1554>
    3c00:	15c0106f          	j	4d5c <game_run.constprop.0+0x26ac>
    3c04:	03012903          	lw	s2,48(sp)
    3c08:	03412483          	lw	s1,52(sp)
    3c0c:	000c8a13          	mv	s4,s9
    3c10:	04c12783          	lw	a5,76(sp)
    3c14:	00068b93          	mv	s7,a3
    3c18:	00012c23          	sw	zero,24(sp)
    3c1c:	3e07a023          	sw	zero,992(a5) # 103e0 <game_runtime.c.8c6d4d05+0x7720>
    3c20:	00000d13          	li	s10,0
    3c24:	00000413          	li	s0,0
    3c28:	02012623          	sw	zero,44(sp)
    3c2c:	0e810513          	addi	a0,sp,232
    3c30:	808fe0ef          	jal	ra,1c38 <service_frame>
    3c34:	02812783          	lw	a5,40(sp)
    3c38:	00c7a783          	lw	a5,12(a5)
    3c3c:	3f2786e3          	beq	a5,s2,4828 <game_run.constprop.0+0x2178>
    3c40:	11c12783          	lw	a5,284(sp)
    3c44:	320798e3          	bnez	a5,4774 <game_run.constprop.0+0x20c4>
    3c48:	0fc12783          	lw	a5,252(sp)
    3c4c:	340788e3          	beqz	a5,479c <game_run.constprop.0+0x20ec>
    3c50:	0f812983          	lw	s3,248(sp)
    3c54:	0019c993          	xori	s3,s3,1
    3c58:	07012783          	lw	a5,112(sp)
    3c5c:	00899c13          	slli	s8,s3,0x8
    3c60:	11312c23          	sw	s3,280(sp)
    3c64:	018787b3          	add	a5,a5,s8
    3c68:	10078713          	addi	a4,a5,256
    3c6c:	0007a023          	sw	zero,0(a5)
    3c70:	00478793          	addi	a5,a5,4
    3c74:	fee79ce3          	bne	a5,a4,3c6c <game_run.constprop.0+0x15bc>
    3c78:	03000813          	li	a6,48
    3c7c:	03098833          	mul	a6,s3,a6
    3c80:	f8b0c7b7          	lui	a5,0xf8b0c
    3c84:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af2ef8>
    3c88:	000014b7          	lui	s1,0x1
    3c8c:	87248693          	addi	a3,s1,-1934 # 872 <CUSTOM2+0x817>
    3c90:	02f12823          	sw	a5,48(sp)
    3c94:	04c12783          	lw	a5,76(sp)
    3c98:	12010513          	addi	a0,sp,288
    3c9c:	01078833          	add	a6,a5,a6
    3ca0:	38882c83          	lw	s9,904(a6)
    3ca4:	39c82783          	lw	a5,924(a6)
    3ca8:	39882703          	lw	a4,920(a6)
    3cac:	38c82603          	lw	a2,908(a6)
    3cb0:	000c8593          	mv	a1,s9
    3cb4:	39082903          	lw	s2,912(a6)
    3cb8:	a6dfd0ef          	jal	ra,1724 <engine_tiles_begin.constprop.0>
    3cbc:	2c051ce3          	bnez	a0,4794 <game_run.constprop.0+0x20e4>
    3cc0:	340c88e3          	beqz	s9,4810 <game_run.constprop.0+0x2160>
    3cc4:	340906e3          	beqz	s2,4810 <game_run.constprop.0+0x2160>
    3cc8:	02812703          	lw	a4,40(sp)
    3ccc:	83048493          	addi	s1,s1,-2000
    3cd0:	03475783          	lhu	a5,52(a4) # 5c034 <__freertos_irq_stack_top+0x42f34>
    3cd4:	02078793          	addi	a5,a5,32
    3cd8:	32f4ece3          	bltu	s1,a5,4810 <game_run.constprop.0+0x2160>
    3cdc:	03c75783          	lhu	a5,60(a4)
    3ce0:	2e0790e3          	bnez	a5,47c0 <game_run.constprop.0+0x2110>
    3ce4:	00000493          	li	s1,0
    3ce8:	0d010a13          	addi	s4,sp,208
    3cec:	00016db7          	lui	s11,0x16
    3cf0:	00000893          	li	a7,0
    3cf4:	00010837          	lui	a6,0x10
    3cf8:	000a0593          	mv	a1,s4
    3cfc:	0acd8d93          	addi	s11,s11,172 # 160ac <game_runtime.c.8c6d4d05+0xd3ec>
    3d00:	00098a13          	mv	s4,s3
    3d04:	00100f13          	li	t5,1
    3d08:	00090993          	mv	s3,s2
    3d0c:	3bf00e93          	li	t4,959
    3d10:	2cf00e13          	li	t3,719
    3d14:	fff80813          	addi	a6,a6,-1 # ffff <game_runtime.c.8c6d4d05+0x733f>
    3d18:	00ff0337          	lui	t1,0xff0
    3d1c:	0ff00b13          	li	s6,255
    3d20:	00088913          	mv	s2,a7
    3d24:	0f40006f          	j	3e18 <game_run.constprop.0+0x1768>
    3d28:	4087d793          	srai	a5,a5,0x8
    3d2c:	00569893          	slli	a7,a3,0x5
    3d30:	00006737          	lui	a4,0x6
    3d34:	011c88b3          	add	a7,s9,a7
    3d38:	0ac70713          	addi	a4,a4,172 # 60ac <game>
    3d3c:	0088df83          	lhu	t6,8(a7)
    3d40:	00c70733          	add	a4,a4,a2
    3d44:	00472703          	lw	a4,4(a4)
    3d48:	001fd293          	srli	t0,t6,0x1
    3d4c:	405787b3          	sub	a5,a5,t0
    3d50:	14074e63          	bltz	a4,3eac <game_run.constprop.0+0x17fc>
    3d54:	40875713          	srai	a4,a4,0x8
    3d58:	00ff8fb3          	add	t6,t6,a5
    3d5c:	0bf05a63          	blez	t6,3e10 <game_run.constprop.0+0x1760>
    3d60:	00a8d883          	lhu	a7,10(a7)
    3d64:	0018df93          	srli	t6,a7,0x1
    3d68:	41f70733          	sub	a4,a4,t6
    3d6c:	00e888b3          	add	a7,a7,a4
    3d70:	0b105063          	blez	a7,3e10 <game_run.constprop.0+0x1760>
    3d74:	08fece63          	blt	t4,a5,3e10 <game_run.constprop.0+0x1760>
    3d78:	08ee4c63          	blt	t3,a4,3e10 <game_run.constprop.0+0x1760>
    3d7c:	000068b7          	lui	a7,0x6
    3d80:	0ac88893          	addi	a7,a7,172 # 60ac <game>
    3d84:	00c88633          	add	a2,a7,a2
    3d88:	01062603          	lw	a2,16(a2)
    3d8c:	0107ffb3          	and	t6,a5,a6
    3d90:	01079793          	slli	a5,a5,0x10
    3d94:	01071293          	slli	t0,a4,0x10
    3d98:	00449893          	slli	a7,s1,0x4
    3d9c:	00b61613          	slli	a2,a2,0xb
    3da0:	0107d793          	srli	a5,a5,0x10
    3da4:	011988b3          	add	a7,s3,a7
    3da8:	00a66633          	or	a2,a2,a0
    3dac:	0107f7b3          	and	a5,a5,a6
    3db0:	005fe533          	or	a0,t6,t0
    3db4:	0066efb3          	or	t6,a3,t1
    3db8:	0057e7b3          	or	a5,a5,t0
    3dbc:	0098a423          	sw	s1,8(a7)
    3dc0:	00148713          	addi	a4,s1,1
    3dc4:	00a8a023          	sw	a0,0(a7)
    3dc8:	01f8a223          	sw	t6,4(a7)
    3dcc:	00c8a623          	sw	a2,12(a7)
    3dd0:	12010513          	addi	a0,sp,288
    3dd4:	02b12a23          	sw	a1,52(sp)
    3dd8:	0c912c23          	sw	s1,216(sp)
    3ddc:	0cf12823          	sw	a5,208(sp)
    3de0:	0cd11a23          	sh	a3,212(sp)
    3de4:	0d611b23          	sh	s6,214(sp)
    3de8:	0cc12e23          	sw	a2,220(sp)
    3dec:	00070493          	mv	s1,a4
    3df0:	c30fd0ef          	jal	ra,1220 <engine_tiles_add>
    3df4:	03412583          	lw	a1,52(sp)
    3df8:	000107b7          	lui	a5,0x10
    3dfc:	2cf00e13          	li	t3,719
    3e00:	3bf00e93          	li	t4,959
    3e04:	00100f13          	li	t5,1
    3e08:	00ff0337          	lui	t1,0xff0
    3e0c:	fff78813          	addi	a6,a5,-1 # ffff <game_runtime.c.8c6d4d05+0x733f>
    3e10:	00190913          	addi	s2,s2,1
    3e14:	002d8d93          	addi	s11,s11,2
    3e18:	02812783          	lw	a5,40(sp)
    3e1c:	0347d783          	lhu	a5,52(a5)
    3e20:	0af97263          	bgeu	s2,a5,3ec4 <game_run.constprop.0+0x1814>
    3e24:	000dd503          	lhu	a0,0(s11)
    3e28:	000067b7          	lui	a5,0x6
    3e2c:	0ac78793          	addi	a5,a5,172 # 60ac <game>
    3e30:	00551613          	slli	a2,a0,0x5
    3e34:	00c787b3          	add	a5,a5,a2
    3e38:	01a7c703          	lbu	a4,26(a5)
    3e3c:	09e70063          	beq	a4,t5,3ebc <game_run.constprop.0+0x180c>
    3e40:	01b7c683          	lbu	a3,27(a5)
    3e44:	00268693          	addi	a3,a3,2
    3e48:	000067b7          	lui	a5,0x6
    3e4c:	0ac78793          	addi	a5,a5,172 # 60ac <game>
    3e50:	00c787b3          	add	a5,a5,a2
    3e54:	0007a783          	lw	a5,0(a5)
    3e58:	ec07d8e3          	bgez	a5,3d28 <game_run.constprop.0+0x1678>
    3e5c:	fff7c793          	not	a5,a5
    3e60:	0087d793          	srli	a5,a5,0x8
    3e64:	fff7c793          	not	a5,a5
    3e68:	ec5ff06f          	j	3d2c <game_run.constprop.0+0x167c>
    3e6c:	000a1a63          	bnez	s4,3e80 <game_run.constprop.0+0x17d0>
    3e70:	02812783          	lw	a5,40(sp)
    3e74:	0437c703          	lbu	a4,67(a5)
    3e78:	00100793          	li	a5,1
    3e7c:	fcf71263          	bne	a4,a5,3640 <game_run.constprop.0+0xf90>
    3e80:	f8b0c737          	lui	a4,0xf8b0c
    3e84:	ff872783          	lw	a5,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af2ef8>
    3e88:	ff872703          	lw	a4,-8(a4)
    3e8c:	01412703          	lw	a4,20(sp)
    3e90:	416787b3          	sub	a5,a5,s6
    3e94:	fffd0d13          	addi	s10,s10,-1
    3e98:	00f707b3          	add	a5,a4,a5
    3e9c:	00f12a23          	sw	a5,20(sp)
    3ea0:	100d04e3          	beqz	s10,47a8 <game_run.constprop.0+0x20f8>
    3ea4:	00000993          	li	s3,0
    3ea8:	ee0ff06f          	j	3588 <game_run.constprop.0+0xed8>
    3eac:	fff74713          	not	a4,a4
    3eb0:	00875713          	srli	a4,a4,0x8
    3eb4:	fff74713          	not	a4,a4
    3eb8:	ea1ff06f          	j	3d58 <game_run.constprop.0+0x16a8>
    3ebc:	00600693          	li	a3,6
    3ec0:	f89ff06f          	j	3e48 <game_run.constprop.0+0x1798>
    3ec4:	02812703          	lw	a4,40(sp)
    3ec8:	00098913          	mv	s2,s3
    3ecc:	000a0993          	mv	s3,s4
    3ed0:	04374783          	lbu	a5,67(a4)
    3ed4:	00058a13          	mv	s4,a1
    3ed8:	0a079a63          	bnez	a5,3f8c <game_run.constprop.0+0x18dc>
    3edc:	04674783          	lbu	a5,70(a4)
    3ee0:	00079c63          	bnez	a5,3ef8 <game_run.constprop.0+0x1848>
    3ee4:	03875783          	lhu	a5,56(a4)
    3ee8:	00078863          	beqz	a5,3ef8 <game_run.constprop.0+0x1848>
    3eec:	00c72783          	lw	a5,12(a4)
    3ef0:	0047f793          	andi	a5,a5,4
    3ef4:	08079c63          	bnez	a5,3f8c <game_run.constprop.0+0x18dc>
    3ef8:	02812783          	lw	a5,40(sp)
    3efc:	00449693          	slli	a3,s1,0x4
    3f00:	00d906b3          	add	a3,s2,a3
    3f04:	02c7a783          	lw	a5,44(a5)
    3f08:	1007c8e3          	bltz	a5,4818 <game_run.constprop.0+0x2168>
    3f0c:	4087d793          	srai	a5,a5,0x8
    3f10:	02812703          	lw	a4,40(sp)
    3f14:	ff078793          	addi	a5,a5,-16
    3f18:	03072703          	lw	a4,48(a4)
    3f1c:	060744e3          	bltz	a4,4784 <game_run.constprop.0+0x20d4>
    3f20:	40875713          	srai	a4,a4,0x8
    3f24:	000105b7          	lui	a1,0x10
    3f28:	fff58593          	addi	a1,a1,-1 # ffff <game_runtime.c.8c6d4d05+0x733f>
    3f2c:	00b7f533          	and	a0,a5,a1
    3f30:	ff070713          	addi	a4,a4,-16
    3f34:	01079793          	slli	a5,a5,0x10
    3f38:	01071813          	slli	a6,a4,0x10
    3f3c:	0107d793          	srli	a5,a5,0x10
    3f40:	ff000637          	lui	a2,0xff000
    3f44:	01056533          	or	a0,a0,a6
    3f48:	00260613          	addi	a2,a2,2 # ff000002 <__freertos_irq_stack_top+0xfefe6f02>
    3f4c:	00ff0837          	lui	a6,0xff0
    3f50:	00b7f7b3          	and	a5,a5,a1
    3f54:	01071713          	slli	a4,a4,0x10
    3f58:	0096a423          	sw	s1,8(a3)
    3f5c:	00e7e7b3          	or	a5,a5,a4
    3f60:	00a6a023          	sw	a0,0(a3)
    3f64:	0106a223          	sw	a6,4(a3)
    3f68:	00c6a623          	sw	a2,12(a3)
    3f6c:	000a0593          	mv	a1,s4
    3f70:	12010513          	addi	a0,sp,288
    3f74:	0c912c23          	sw	s1,216(sp)
    3f78:	0cf12823          	sw	a5,208(sp)
    3f7c:	0d012a23          	sw	a6,212(sp)
    3f80:	0cc12e23          	sw	a2,220(sp)
    3f84:	00148493          	addi	s1,s1,1
    3f88:	a98fd0ef          	jal	ra,1220 <engine_tiles_add>
    3f8c:	00ff0db7          	lui	s11,0xff0
    3f90:	ff000b37          	lui	s6,0xff000
    3f94:	00449793          	slli	a5,s1,0x4
    3f98:	00f907b3          	add	a5,s2,a5
    3f9c:	3c000813          	li	a6,960
    3fa0:	015d8613          	addi	a2,s11,21 # ff0015 <__freertos_irq_stack_top+0xfd6f15>
    3fa4:	003b0693          	addi	a3,s6,3 # ff000003 <__freertos_irq_stack_top+0xfefe6f03>
    3fa8:	0107a023          	sw	a6,0(a5)
    3fac:	00c7a223          	sw	a2,4(a5)
    3fb0:	0097a423          	sw	s1,8(a5)
    3fb4:	000a0593          	mv	a1,s4
    3fb8:	00d7a623          	sw	a3,12(a5)
    3fbc:	12010513          	addi	a0,sp,288
    3fc0:	0d012823          	sw	a6,208(sp)
    3fc4:	0cc12a23          	sw	a2,212(sp)
    3fc8:	0c912c23          	sw	s1,216(sp)
    3fcc:	0cd12e23          	sw	a3,220(sp)
    3fd0:	a50fd0ef          	jal	ra,1220 <engine_tiles_add>
    3fd4:	00000893          	li	a7,0
    3fd8:	3e800813          	li	a6,1000
    3fdc:	03512a23          	sw	s5,52(sp)
    3fe0:	03812e23          	sw	s8,60(sp)
    3fe4:	000a0a93          	mv	s5,s4
    3fe8:	00098c13          	mv	s8,s3
    3fec:	00090a13          	mv	s4,s2
    3ff0:	00148493          	addi	s1,s1,1
    3ff4:	010b0613          	addi	a2,s6,16
    3ff8:	00280eb7          	lui	t4,0x280
    3ffc:	007d8713          	addi	a4,s11,7
    4000:	02800e13          	li	t3,40
    4004:	00088913          	mv	s2,a7
    4008:	00080993          	mv	s3,a6
    400c:	0600006f          	j	406c <game_run.constprop.0+0x19bc>
    4010:	00c906b3          	add	a3,s2,a2
    4014:	01d9e533          	or	a0,s3,t4
    4018:	0097a423          	sw	s1,8(a5)
    401c:	00a7a023          	sw	a0,0(a5)
    4020:	00e7a223          	sw	a4,4(a5)
    4024:	00d7a623          	sw	a3,12(a5)
    4028:	000a8593          	mv	a1,s5
    402c:	12010513          	addi	a0,sp,288
    4030:	0d311823          	sh	s3,208(sp)
    4034:	0c912c23          	sw	s1,216(sp)
    4038:	0dc11923          	sh	t3,210(sp)
    403c:	0ce12a23          	sw	a4,212(sp)
    4040:	0cd12e23          	sw	a3,220(sp)
    4044:	9dcfd0ef          	jal	ra,1220 <engine_tiles_add>
    4048:	ff0007b7          	lui	a5,0xff000
    404c:	01078613          	addi	a2,a5,16 # ff000010 <__freertos_irq_stack_top+0xfefe6f10>
    4050:	00ff07b7          	lui	a5,0xff0
    4054:	00190913          	addi	s2,s2,1
    4058:	01898993          	addi	s3,s3,24 # 800018 <__freertos_irq_stack_top+0x7e6f18>
    405c:	000b0493          	mv	s1,s6
    4060:	00280eb7          	lui	t4,0x280
    4064:	02800e13          	li	t3,40
    4068:	00778713          	addi	a4,a5,7 # ff0007 <__freertos_irq_stack_top+0xfd6f07>
    406c:	02812783          	lw	a5,40(sp)
    4070:	00449d93          	slli	s11,s1,0x4
    4074:	00148b13          	addi	s6,s1,1
    4078:	0407c683          	lbu	a3,64(a5)
    407c:	014d87b3          	add	a5,s11,s4
    4080:	f8d968e3          	bltu	s2,a3,4010 <game_run.constprop.0+0x1960>
    4084:	000a0913          	mv	s2,s4
    4088:	00000613          	li	a2,0
    408c:	3e800693          	li	a3,1000
    4090:	ff000837          	lui	a6,0xff000
    4094:	00ff0737          	lui	a4,0xff0
    4098:	00090a13          	mv	s4,s2
    409c:	00048993          	mv	s3,s1
    40a0:	02080813          	addi	a6,a6,32 # ff000020 <__freertos_irq_stack_top+0xfefe6f20>
    40a4:	00500e37          	lui	t3,0x500
    40a8:	00870713          	addi	a4,a4,8 # ff0008 <__freertos_irq_stack_top+0xfd6f08>
    40ac:	05000793          	li	a5,80
    40b0:	00068913          	mv	s2,a3
    40b4:	00060493          	mv	s1,a2
    40b8:	0680006f          	j	4120 <game_run.constprop.0+0x1a70>
    40bc:	010486b3          	add	a3,s1,a6
    40c0:	01c96633          	or	a2,s2,t3
    40c4:	01352423          	sw	s3,8(a0)
    40c8:	00e52223          	sw	a4,4(a0)
    40cc:	00c52023          	sw	a2,0(a0)
    40d0:	00d52623          	sw	a3,12(a0)
    40d4:	000a8593          	mv	a1,s5
    40d8:	12010513          	addi	a0,sp,288
    40dc:	0d211823          	sh	s2,208(sp)
    40e0:	0d312c23          	sw	s3,216(sp)
    40e4:	0cf11923          	sh	a5,210(sp)
    40e8:	0ce12a23          	sw	a4,212(sp)
    40ec:	0cd12e23          	sw	a3,220(sp)
    40f0:	930fd0ef          	jal	ra,1220 <engine_tiles_add>
    40f4:	ff0007b7          	lui	a5,0xff000
    40f8:	00ff0737          	lui	a4,0xff0
    40fc:	000b0993          	mv	s3,s6
    4100:	004b1d93          	slli	s11,s6,0x4
    4104:	02078813          	addi	a6,a5,32 # ff000020 <__freertos_irq_stack_top+0xfefe6f20>
    4108:	00148493          	addi	s1,s1,1
    410c:	01890913          	addi	s2,s2,24
    4110:	001b0b13          	addi	s6,s6,1
    4114:	00500e37          	lui	t3,0x500
    4118:	05000793          	li	a5,80
    411c:	00870713          	addi	a4,a4,8 # ff0008 <__freertos_irq_stack_top+0xfd6f08>
    4120:	02812683          	lw	a3,40(sp)
    4124:	01ba0533          	add	a0,s4,s11
    4128:	0416c683          	lbu	a3,65(a3)
    412c:	f8d4e8e3          	bltu	s1,a3,40bc <game_run.constprop.0+0x1a0c>
    4130:	02812783          	lw	a5,40(sp)
    4134:	00098493          	mv	s1,s3
    4138:	000a0913          	mv	s2,s4
    413c:	0187a703          	lw	a4,24(a5)
    4140:	0147a683          	lw	a3,20(a5)
    4144:	03c7d783          	lhu	a5,60(a5)
    4148:	000a8a13          	mv	s4,s5
    414c:	000c0993          	mv	s3,s8
    4150:	03412a83          	lw	s5,52(sp)
    4154:	03c12c03          	lw	s8,60(sp)
    4158:	000f4537          	lui	a0,0xf4
    415c:	ff000637          	lui	a2,0xff000
    4160:	24050513          	addi	a0,a0,576 # f4240 <__freertos_irq_stack_top+0xdb140>
    4164:	0cf12423          	sw	a5,200(sp)
    4168:	010007b7          	lui	a5,0x1000
    416c:	0c010593          	addi	a1,sp,192
    4170:	00880f37          	lui	t5,0x880
    4174:	0cd12023          	sw	a3,192(sp)
    4178:	0ce12223          	sw	a4,196(sp)
    417c:	08800693          	li	a3,136
    4180:	03060713          	addi	a4,a2,48 # ff000030 <__freertos_irq_stack_top+0xfefe6f30>
    4184:	fd078793          	addi	a5,a5,-48 # ffffd0 <__freertos_irq_stack_top+0xfe6ed0>
    4188:	02a12a23          	sw	a0,52(sp)
    418c:	00010537          	lui	a0,0x10
    4190:	fff50f93          	addi	t6,a0,-1 # ffff <game_runtime.c.8c6d4d05+0x733f>
    4194:	000c8313          	mv	t1,s9
    4198:	000d0e13          	mv	t3,s10
    419c:	000a8e93          	mv	t4,s5
    41a0:	00058c93          	mv	s9,a1
    41a4:	000f0d13          	mv	s10,t5
    41a8:	000a0593          	mv	a1,s4
    41ac:	00f487b3          	add	a5,s1,a5
    41b0:	04260b13          	addi	s6,a2,66
    41b4:	000b8513          	mv	a0,s7
    41b8:	00098893          	mv	a7,s3
    41bc:	00090813          	mv	a6,s2
    41c0:	00048f13          	mv	t5,s1
    41c4:	00070a93          	mv	s5,a4
    41c8:	00068a13          	mv	s4,a3
    41cc:	000c0293          	mv	t0,s8
    41d0:	000d8393          	mv	t2,s11
    41d4:	000ca903          	lw	s2,0(s9)
    41d8:	03412703          	lw	a4,52(sp)
    41dc:	00fa89b3          	add	s3,s5,a5
    41e0:	000a8c13          	mv	s8,s5
    41e4:	02e97933          	remu	s2,s2,a4
    41e8:	00018737          	lui	a4,0x18
    41ec:	010a1d93          	slli	s11,s4,0x10
    41f0:	03912e23          	sw	s9,60(sp)
    41f4:	05412023          	sw	s4,64(sp)
    41f8:	05512223          	sw	s5,68(sp)
    41fc:	3e800493          	li	s1,1000
    4200:	6a070b93          	addi	s7,a4,1696 # 186a0 <_end+0x5a8>
    4204:	00088c93          	mv	s9,a7
    4208:	00080a13          	mv	s4,a6
    420c:	00050a93          	mv	s5,a0
    4210:	01049693          	slli	a3,s1,0x10
    4214:	0106d693          	srli	a3,a3,0x10
    4218:	01f6f6b3          	and	a3,a3,t6
    421c:	01b6e6b3          	or	a3,a3,s11
    4220:	0cd12823          	sw	a3,208(sp)
    4224:	06f12423          	sw	a5,104(sp)
    4228:	0ff00793          	li	a5,255
    422c:	00499713          	slli	a4,s3,0x4
    4230:	0cf11b23          	sh	a5,214(sp)
    4234:	00ff07b7          	lui	a5,0xff0
    4238:	01470733          	add	a4,a4,s4
    423c:	01a4e533          	or	a0,s1,s10
    4240:	01372423          	sw	s3,8(a4)
    4244:	01872623          	sw	s8,12(a4)
    4248:	00a72023          	sw	a0,0(a4)
    424c:	12010513          	addi	a0,sp,288
    4250:	06712a23          	sw	t2,116(sp)
    4254:	06512623          	sw	t0,108(sp)
    4258:	07e12223          	sw	t5,100(sp)
    425c:	07d12023          	sw	t4,96(sp)
    4260:	05c12e23          	sw	t3,92(sp)
    4264:	04612a23          	sw	t1,84(sp)
    4268:	04b12823          	sw	a1,80(sp)
    426c:	037956b3          	divu	a3,s2,s7
    4270:	0d312c23          	sw	s3,216(sp)
    4274:	0d812e23          	sw	s8,220(sp)
    4278:	01048493          	addi	s1,s1,16
    427c:	00198993          	addi	s3,s3,1
    4280:	001c0c13          	addi	s8,s8,1
    4284:	00968693          	addi	a3,a3,9
    4288:	01f6f0b3          	and	ra,a3,t6
    428c:	00f0e0b3          	or	ra,ra,a5
    4290:	00172223          	sw	ra,4(a4)
    4294:	0cd11a23          	sh	a3,212(sp)
    4298:	f89fc0ef          	jal	ra,1220 <engine_tiles_add>
    429c:	00a00793          	li	a5,10
    42a0:	03797933          	remu	s2,s2,s7
    42a4:	44800713          	li	a4,1096
    42a8:	05012583          	lw	a1,80(sp)
    42ac:	05412303          	lw	t1,84(sp)
    42b0:	05c12e03          	lw	t3,92(sp)
    42b4:	06012e83          	lw	t4,96(sp)
    42b8:	06412f03          	lw	t5,100(sp)
    42bc:	06c12283          	lw	t0,108(sp)
    42c0:	07412383          	lw	t2,116(sp)
    42c4:	02fbdbb3          	divu	s7,s7,a5
    42c8:	000107b7          	lui	a5,0x10
    42cc:	fff78f93          	addi	t6,a5,-1 # ffff <game_runtime.c.8c6d4d05+0x733f>
    42d0:	06812783          	lw	a5,104(sp)
    42d4:	f2e49ee3          	bne	s1,a4,4210 <game_run.constprop.0+0x1b60>
    42d8:	000a0813          	mv	a6,s4
    42dc:	04012a03          	lw	s4,64(sp)
    42e0:	000a8513          	mv	a0,s5
    42e4:	04412a83          	lw	s5,68(sp)
    42e8:	000c8893          	mv	a7,s9
    42ec:	03c12c83          	lw	s9,60(sp)
    42f0:	028a0a13          	addi	s4,s4,40
    42f4:	00280737          	lui	a4,0x280
    42f8:	010a1a13          	slli	s4,s4,0x10
    42fc:	006a8a93          	addi	s5,s5,6
    4300:	004c8c93          	addi	s9,s9,4
    4304:	00ed0d33          	add	s10,s10,a4
    4308:	010a5a13          	srli	s4,s4,0x10
    430c:	ed6a94e3          	bne	s5,s6,41d4 <game_run.constprop.0+0x1b24>
    4310:	02812703          	lw	a4,40(sp)
    4314:	00050b93          	mv	s7,a0
    4318:	00088993          	mv	s3,a7
    431c:	04274783          	lbu	a5,66(a4) # 280042 <__freertos_irq_stack_top+0x266f42>
    4320:	00030c93          	mv	s9,t1
    4324:	00080913          	mv	s2,a6
    4328:	000e0d13          	mv	s10,t3
    432c:	000e8a93          	mv	s5,t4
    4330:	000f0493          	mv	s1,t5
    4334:	00058a13          	mv	s4,a1
    4338:	00028c13          	mv	s8,t0
    433c:	00038d93          	mv	s11,t2
    4340:	012f0b13          	addi	s6,t5,18 # 880012 <__freertos_irq_stack_top+0x866f12>
    4344:	22079ce3          	bnez	a5,4d7c <game_run.constprop.0+0x26cc>
    4348:	04374683          	lbu	a3,67(a4)
    434c:	00100793          	li	a5,1
    4350:	01400813          	li	a6,20
    4354:	22f686e3          	beq	a3,a5,4d80 <game_run.constprop.0+0x26d0>
    4358:	004b1793          	slli	a5,s6,0x4
    435c:	01400837          	lui	a6,0x1400
    4360:	00ff0637          	lui	a2,0xff0
    4364:	ff0006b7          	lui	a3,0xff000
    4368:	00f907b3          	add	a5,s2,a5
    436c:	3e880813          	addi	a6,a6,1000 # 14003e8 <__freertos_irq_stack_top+0x13e72e8>
    4370:	01660613          	addi	a2,a2,22 # ff0016 <__freertos_irq_stack_top+0xfd6f16>
    4374:	06168693          	addi	a3,a3,97 # ff000061 <__freertos_irq_stack_top+0xfefe6f61>
    4378:	001b0d93          	addi	s11,s6,1
    437c:	0107a023          	sw	a6,0(a5)
    4380:	00c7a223          	sw	a2,4(a5)
    4384:	0167a423          	sw	s6,8(a5)
    4388:	00d7a623          	sw	a3,12(a5)
    438c:	000a0593          	mv	a1,s4
    4390:	12010513          	addi	a0,sp,288
    4394:	0d012823          	sw	a6,208(sp)
    4398:	0cc12a23          	sw	a2,212(sp)
    439c:	0d612c23          	sw	s6,216(sp)
    43a0:	0cd12e23          	sw	a3,220(sp)
    43a4:	e7dfc0ef          	jal	ra,1220 <engine_tiles_add>
    43a8:	460dc463          	bltz	s11,4810 <game_run.constprop.0+0x2160>
    43ac:	02812783          	lw	a5,40(sp)
    43b0:	0347d683          	lhu	a3,52(a5)
    43b4:	0447d603          	lhu	a2,68(a5)
    43b8:	04c12783          	lw	a5,76(sp)
    43bc:	01878733          	add	a4,a5,s8
    43c0:	18d72423          	sw	a3,392(a4)
    43c4:	18c72623          	sw	a2,396(a4)
    43c8:	00001737          	lui	a4,0x1
    43cc:	34d7aa23          	sw	a3,852(a5)
    43d0:	87270713          	addi	a4,a4,-1934 # 872 <CUSTOM2+0x817>
    43d4:	43b74e63          	blt	a4,s11,4810 <game_run.constprop.0+0x2160>
    43d8:	41b70733          	sub	a4,a4,s11
    43dc:	04100613          	li	a2,65
    43e0:	42e67863          	bgeu	a2,a4,4810 <game_run.constprop.0+0x2160>
    43e4:	34c7a503          	lw	a0,844(a5)
    43e8:	3507a583          	lw	a1,848(a5)
    43ec:	3487a803          	lw	a6,840(a5)
    43f0:	3587a603          	lw	a2,856(a5)
    43f4:	35c7a703          	lw	a4,860(a5)
    43f8:	02412783          	lw	a5,36(sp)
    43fc:	0cd12e23          	sw	a3,220(sp)
    4400:	000106b7          	lui	a3,0x10
    4404:	24478e13          	addi	t3,a5,580
    4408:	01a00493          	li	s1,26
    440c:	fff68793          	addi	a5,a3,-1 # ffff <game_runtime.c.8c6d4d05+0x733f>
    4410:	03312e23          	sw	s3,60(sp)
    4414:	05512023          	sw	s5,64(sp)
    4418:	05412223          	sw	s4,68(sp)
    441c:	000a0a93          	mv	s5,s4
    4420:	0d012823          	sw	a6,208(sp)
    4424:	0ca12a23          	sw	a0,212(sp)
    4428:	0cb12c23          	sw	a1,216(sp)
    442c:	0ec12023          	sw	a2,224(sp)
    4430:	0ee12223          	sw	a4,228(sp)
    4434:	02f12a23          	sw	a5,52(sp)
    4438:	00090993          	mv	s3,s2
    443c:	00048b13          	mv	s6,s1
    4440:	000e0a13          	mv	s4,t3
    4444:	000a2483          	lw	s1,0(s4)
    4448:	3e800793          	li	a5,1000
    444c:	0cf11023          	sh	a5,192(sp)
    4450:	0c911123          	sh	s1,194(sp)
    4454:	0c012683          	lw	a3,192(sp)
    4458:	0ff00793          	li	a5,255
    445c:	0cf11323          	sh	a5,198(sp)
    4460:	004d9793          	slli	a5,s11,0x4
    4464:	00f987b3          	add	a5,s3,a5
    4468:	0d611223          	sh	s6,196(sp)
    446c:	00d7a023          	sw	a3,0(a5)
    4470:	0c412683          	lw	a3,196(sp)
    4474:	fe000737          	lui	a4,0xfe000
    4478:	00ed8733          	add	a4,s11,a4
    447c:	00d7a223          	sw	a3,4(a5)
    4480:	01b7a423          	sw	s11,8(a5)
    4484:	00e7a623          	sw	a4,12(a5)
    4488:	0c010593          	addi	a1,sp,192
    448c:	12010513          	addi	a0,sp,288
    4490:	0db12423          	sw	s11,200(sp)
    4494:	0ce12623          	sw	a4,204(sp)
    4498:	d89fc0ef          	jal	ra,1220 <engine_tiles_add>
    449c:	000aa783          	lw	a5,0(s5)
    44a0:	001d8d93          	addi	s11,s11,1
    44a4:	0b410713          	addi	a4,sp,180
    44a8:	00000693          	li	a3,0
    44ac:	00a00513          	li	a0,10
    44b0:	02a7f5b3          	remu	a1,a5,a0
    44b4:	00078613          	mv	a2,a5
    44b8:	00170713          	addi	a4,a4,1 # fe000001 <__freertos_irq_stack_top+0xfdfe6f01>
    44bc:	00168693          	addi	a3,a3,1
    44c0:	feb70fa3          	sb	a1,-1(a4)
    44c4:	00900593          	li	a1,9
    44c8:	02a7d7b3          	divu	a5,a5,a0
    44cc:	fec5e0e3          	bltu	a1,a2,44ac <game_run.constprop.0+0x1dfc>
    44d0:	01648793          	addi	a5,s1,22
    44d4:	01079493          	slli	s1,a5,0x10
    44d8:	3e800713          	li	a4,1000
    44dc:	000d8913          	mv	s2,s11
    44e0:	05b12823          	sw	s11,80(sp)
    44e4:	05812a23          	sw	s8,84(sp)
    44e8:	000a8d93          	mv	s11,s5
    44ec:	000b0c13          	mv	s8,s6
    44f0:	00048a93          	mv	s5,s1
    44f4:	000a0b13          	mv	s6,s4
    44f8:	00070493          	mv	s1,a4
    44fc:	00098a13          	mv	s4,s3
    4500:	00068993          	mv	s3,a3
    4504:	fff98993          	addi	s3,s3,-1
    4508:	0b410793          	addi	a5,sp,180
    450c:	013787b3          	add	a5,a5,s3
    4510:	0007c783          	lbu	a5,0(a5)
    4514:	0ff00713          	li	a4,255
    4518:	0ce11323          	sh	a4,198(sp)
    451c:	00978793          	addi	a5,a5,9
    4520:	03412703          	lw	a4,52(sp)
    4524:	0cf11223          	sh	a5,196(sp)
    4528:	0c412583          	lw	a1,196(sp)
    452c:	04d12e23          	sw	a3,92(sp)
    4530:	00e4f733          	and	a4,s1,a4
    4534:	fe0006b7          	lui	a3,0xfe000
    4538:	00491793          	slli	a5,s2,0x4
    453c:	014787b3          	add	a5,a5,s4
    4540:	00d90633          	add	a2,s2,a3
    4544:	01576733          	or	a4,a4,s5
    4548:	0127a423          	sw	s2,8(a5)
    454c:	00b7a223          	sw	a1,4(a5)
    4550:	00e7a023          	sw	a4,0(a5)
    4554:	00c7a623          	sw	a2,12(a5)
    4558:	0c010593          	addi	a1,sp,192
    455c:	12010513          	addi	a0,sp,288
    4560:	0d212423          	sw	s2,200(sp)
    4564:	0ce12023          	sw	a4,192(sp)
    4568:	0cc12623          	sw	a2,204(sp)
    456c:	cb5fc0ef          	jal	ra,1220 <engine_tiles_add>
    4570:	01048793          	addi	a5,s1,16
    4574:	01079493          	slli	s1,a5,0x10
    4578:	05c12683          	lw	a3,92(sp)
    457c:	00190913          	addi	s2,s2,1
    4580:	0104d493          	srli	s1,s1,0x10
    4584:	f80990e3          	bnez	s3,4504 <game_run.constprop.0+0x1e54>
    4588:	000a0993          	mv	s3,s4
    458c:	000b0a13          	mv	s4,s6
    4590:	000c0b13          	mv	s6,s8
    4594:	000d8a93          	mv	s5,s11
    4598:	001b0b13          	addi	s6,s6,1
    459c:	05012d83          	lw	s11,80(sp)
    45a0:	010b1b13          	slli	s6,s6,0x10
    45a4:	010b5b13          	srli	s6,s6,0x10
    45a8:	02000793          	li	a5,32
    45ac:	05412c03          	lw	s8,84(sp)
    45b0:	00dd8db3          	add	s11,s11,a3
    45b4:	004a0a13          	addi	s4,s4,4
    45b8:	004a8a93          	addi	s5,s5,4
    45bc:	e8fb14e3          	bne	s6,a5,4444 <game_run.constprop.0+0x1d94>
    45c0:	00098913          	mv	s2,s3
    45c4:	04012a83          	lw	s5,64(sp)
    45c8:	03c12983          	lw	s3,60(sp)
    45cc:	04412a03          	lw	s4,68(sp)
    45d0:	240dc063          	bltz	s11,4810 <game_run.constprop.0+0x2160>
    45d4:	03000713          	li	a4,48
    45d8:	02e98733          	mul	a4,s3,a4
    45dc:	f8b0c5b7          	lui	a1,0xf8b0c
    45e0:	ff85a503          	lw	a0,-8(a1) # f8b0bff8 <__freertos_irq_stack_top+0xf8af2ef8>
    45e4:	04c12783          	lw	a5,76(sp)
    45e8:	03012683          	lw	a3,48(sp)
    45ec:	000a0613          	mv	a2,s4
    45f0:	01878833          	add	a6,a5,s8
    45f4:	40d506b3          	sub	a3,a0,a3
    45f8:	18d82823          	sw	a3,400(a6)
    45fc:	0a082423          	sw	zero,168(a6)
    4600:	00e78a33          	add	s4,a5,a4
    4604:	0c012823          	sw	zero,208(sp)
    4608:	39ba2a23          	sw	s11,916(s4)
    460c:	ff85a483          	lw	s1,-8(a1)
    4610:	02870713          	addi	a4,a4,40
    4614:	ba018793          	addi	a5,gp,-1120 # 6040 <scenes>
    4618:	00e785b3          	add	a1,a5,a4
    461c:	0e810693          	addi	a3,sp,232
    4620:	40a48733          	sub	a4,s1,a0
    4624:	12010513          	addi	a0,sp,288
    4628:	18e82a23          	sw	a4,404(a6)
    462c:	eb1fd0ef          	jal	ra,24dc <engine_tiles_finish.constprop.0>
    4630:	7a050663          	beqz	a0,4ddc <game_run.constprop.0+0x272c>
    4634:	ffc00693          	li	a3,-4
    4638:	14d51e63          	bne	a0,a3,4794 <game_run.constprop.0+0x20e4>
    463c:	000d8613          	mv	a2,s11
    4640:	00090593          	mv	a1,s2
    4644:	000c8513          	mv	a0,s9
    4648:	3a0a0323          	sb	zero,934(s4)
    464c:	824fd0ef          	jal	ra,1670 <work_size>
    4650:	0ca12823          	sw	a0,208(sp)
    4654:	03000713          	li	a4,48
    4658:	02e989b3          	mul	s3,s3,a4
    465c:	02812783          	lw	a5,40(sp)
    4660:	f8b0c5b7          	lui	a1,0xf8b0c
    4664:	ff85a683          	lw	a3,-8(a1) # f8b0bff8 <__freertos_irq_stack_top+0xf8af2ef8>
    4668:	00c7a903          	lw	s2,12(a5)
    466c:	04c12783          	lw	a5,76(sp)
    4670:	409686b3          	sub	a3,a3,s1
    4674:	01412503          	lw	a0,20(sp)
    4678:	01878733          	add	a4,a5,s8
    467c:	18d72c23          	sw	a3,408(a4)
    4680:	00078693          	mv	a3,a5
    4684:	013787b3          	add	a5,a5,s3
    4688:	3a07a783          	lw	a5,928(a5)
    468c:	0d012603          	lw	a2,208(sp)
    4690:	0aa72c23          	sw	a0,184(a4)
    4694:	0af72823          	sw	a5,176(a4)
    4698:	01c12783          	lw	a5,28(sp)
    469c:	05812503          	lw	a0,88(sp)
    46a0:	0b272223          	sw	s2,164(a4)
    46a4:	0af72e23          	sw	a5,188(a4)
    46a8:	02012783          	lw	a5,32(sp)
    46ac:	0bb72623          	sw	s11,172(a4)
    46b0:	0ac72a23          	sw	a2,180(a4)
    46b4:	0cf72023          	sw	a5,192(a4)
    46b8:	ff85a783          	lw	a5,-8(a1)
    46bc:	0ca72c23          	sw	a0,216(a4)
    46c0:	03012503          	lw	a0,48(sp)
    46c4:	00068593          	mv	a1,a3
    46c8:	3306a683          	lw	a3,816(a3) # fe000330 <__freertos_irq_stack_top+0xfdfe7230>
    46cc:	40a787b3          	sub	a5,a5,a0
    46d0:	0cf72223          	sw	a5,196(a4)
    46d4:	04068863          	beqz	a3,4724 <game_run.constprop.0+0x2074>
    46d8:	3345a503          	lw	a0,820(a1)
    46dc:	3385a703          	lw	a4,824(a1)
    46e0:	33c5a783          	lw	a5,828(a1)
    46e4:	02a606b3          	mul	a3,a2,a0
    46e8:	00f707b3          	add	a5,a4,a5
    46ec:	00e7b5b3          	sltu	a1,a5,a4
    46f0:	02a63633          	mulhu	a2,a2,a0
    46f4:	0ff68713          	addi	a4,a3,255
    46f8:	00d736b3          	sltu	a3,a4,a3
    46fc:	00875713          	srli	a4,a4,0x8
    4700:	00c686b3          	add	a3,a3,a2
    4704:	01869613          	slli	a2,a3,0x18
    4708:	00e66733          	or	a4,a2,a4
    470c:	00f707b3          	add	a5,a4,a5
    4710:	0086d693          	srli	a3,a3,0x8
    4714:	00e7b733          	sltu	a4,a5,a4
    4718:	00b686b3          	add	a3,a3,a1
    471c:	00d70733          	add	a4,a4,a3
    4720:	00070463          	beqz	a4,4728 <game_run.constprop.0+0x2078>
    4724:	fff00793          	li	a5,-1
    4728:	04c12703          	lw	a4,76(sp)
    472c:	01870c33          	add	s8,a4,s8
    4730:	02812703          	lw	a4,40(sp)
    4734:	0cfc2a23          	sw	a5,212(s8)
    4738:	f8b0c7b7          	lui	a5,0xf8b0c
    473c:	04274a03          	lbu	s4,66(a4)
    4740:	04374483          	lbu	s1,67(a4)
    4744:	ff87a703          	lw	a4,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af2ef8>
    4748:	0ff0000f          	fence
    474c:	0000500f          	.word	0x0000500f
    4750:	0ff0000f          	fence
    4754:	ff87a783          	lw	a5,-8(a5)
    4758:	00100693          	li	a3,1
    475c:	10d12e23          	sw	a3,284(sp)
    4760:	40e787b3          	sub	a5,a5,a4
    4764:	18fc2e23          	sw	a5,412(s8)
    4768:	02012023          	sw	zero,32(sp)
    476c:	00012e23          	sw	zero,28(sp)
    4770:	00012a23          	sw	zero,20(sp)
    4774:	0e810513          	addi	a0,sp,232
    4778:	cc0fd0ef          	jal	ra,1c38 <service_frame>
    477c:	000b8993          	mv	s3,s7
    4780:	cf5fe06f          	j	3474 <game_run.constprop.0+0xdc4>
    4784:	fff74713          	not	a4,a4
    4788:	00875713          	srli	a4,a4,0x8
    478c:	fff74713          	not	a4,a4
    4790:	f94ff06f          	j	3f24 <game_run.constprop.0+0x1874>
    4794:	00e00513          	li	a0,14
    4798:	c7cfd0ef          	jal	ra,1c14 <stop>
    479c:	11412983          	lw	s3,276(sp)
    47a0:	0019f993          	andi	s3,s3,1
    47a4:	cb4ff06f          	j	3c58 <game_run.constprop.0+0x15a8>
    47a8:	03012903          	lw	s2,48(sp)
    47ac:	03412483          	lw	s1,52(sp)
    47b0:	000c0b93          	mv	s7,s8
    47b4:	000c8a13          	mv	s4,s9
    47b8:	00012c23          	sw	zero,24(sp)
    47bc:	c70ff06f          	j	3c2c <game_run.constprop.0+0x157c>
    47c0:	004006b7          	lui	a3,0x400
    47c4:	00ff0737          	lui	a4,0xff0
    47c8:	ff0007b7          	lui	a5,0xff000
    47cc:	1c068693          	addi	a3,a3,448 # 4001c0 <__freertos_irq_stack_top+0x3e70c0>
    47d0:	00170713          	addi	a4,a4,1 # ff0001 <__freertos_irq_stack_top+0xfd6f01>
    47d4:	00178793          	addi	a5,a5,1 # ff000001 <__freertos_irq_stack_top+0xfefe6f01>
    47d8:	0d010a13          	addi	s4,sp,208
    47dc:	00d92023          	sw	a3,0(s2)
    47e0:	00e92223          	sw	a4,4(s2)
    47e4:	00092423          	sw	zero,8(s2)
    47e8:	00f92623          	sw	a5,12(s2)
    47ec:	000a0593          	mv	a1,s4
    47f0:	12010513          	addi	a0,sp,288
    47f4:	0cd12823          	sw	a3,208(sp)
    47f8:	0ce12a23          	sw	a4,212(sp)
    47fc:	0c012c23          	sw	zero,216(sp)
    4800:	0cf12e23          	sw	a5,220(sp)
    4804:	000a8493          	mv	s1,s5
    4808:	a19fc0ef          	jal	ra,1220 <engine_tiles_add>
    480c:	ce0ff06f          	j	3cec <game_run.constprop.0+0x163c>
    4810:	00d00513          	li	a0,13
    4814:	c00fd0ef          	jal	ra,1c14 <stop>
    4818:	fff7c793          	not	a5,a5
    481c:	0087d793          	srli	a5,a5,0x8
    4820:	fff7c793          	not	a5,a5
    4824:	eecff06f          	j	3f10 <game_run.constprop.0+0x1860>
    4828:	02812783          	lw	a5,40(sp)
    482c:	0427c783          	lbu	a5,66(a5)
    4830:	c1479863          	bne	a5,s4,3c40 <game_run.constprop.0+0x1590>
    4834:	02812783          	lw	a5,40(sp)
    4838:	0437c783          	lbu	a5,67(a5)
    483c:	c0979263          	bne	a5,s1,3c40 <game_run.constprop.0+0x1590>
    4840:	f35ff06f          	j	4774 <game_run.constprop.0+0x20c4>
    4844:	fff78793          	addi	a5,a5,-1
    4848:	01079793          	slli	a5,a5,0x10
    484c:	0107d793          	srli	a5,a5,0x10
    4850:	00006e37          	lui	t3,0x6
    4854:	00678633          	add	a2,a5,t1
    4858:	0ace0593          	addi	a1,t3,172 # 60ac <game>
    485c:	00161613          	slli	a2,a2,0x1
    4860:	00c58633          	add	a2,a1,a2
    4864:	00065503          	lhu	a0,0(a2)
    4868:	04812603          	lw	a2,72(sp)
    486c:	000e0f93          	mv	t6,t3
    4870:	00551593          	slli	a1,a0,0x5
    4874:	00c70633          	add	a2,a4,a2
    4878:	0ace0e13          	addi	t3,t3,172
    487c:	00161613          	slli	a2,a2,0x1
    4880:	00be05b3          	add	a1,t3,a1
    4884:	00170e13          	addi	t3,a4,1
    4888:	0acf8713          	addi	a4,t6,172 # 80ac <game_scene.c.364060dc+0x698>
    488c:	00c70733          	add	a4,a4,a2
    4890:	01e71023          	sh	t5,0(a4)
    4894:	010e1713          	slli	a4,t3,0x10
    4898:	00a69023          	sh	a0,0(a3)
    489c:	01059c23          	sh	a6,24(a1)
    48a0:	000e8f23          	sb	zero,30(t4) # 28001e <__freertos_irq_stack_top+0x266f1e>
    48a4:	00a88893          	addi	a7,a7,10
    48a8:	01075713          	srli	a4,a4,0x10
    48ac:	00100613          	li	a2,1
    48b0:	e61fe06f          	j	3710 <game_run.constprop.0+0x1060>
    48b4:	00078993          	mv	s3,a5
    48b8:	000027b7          	lui	a5,0x2
    48bc:	90078713          	addi	a4,a5,-1792 # 1900 <game_spawn.constprop.0.isra.0+0x120>
    48c0:	01377463          	bgeu	a4,s3,48c8 <game_run.constprop.0+0x2218>
    48c4:	00070993          	mv	s3,a4
    48c8:	06400713          	li	a4,100
    48cc:	00e9f463          	bgeu	s3,a4,48d4 <game_run.constprop.0+0x2224>
    48d0:	06400993          	li	s3,100
    48d4:	01e00813          	li	a6,30
    48d8:	03097833          	remu	a6,s2,a6
    48dc:	06081e63          	bnez	a6,4958 <game_run.constprop.0+0x22a8>
    48e0:	06400893          	li	a7,100
    48e4:	0319d8b3          	divu	a7,s3,a7
    48e8:	00090b93          	mv	s7,s2
    48ec:	05312a23          	sw	s3,84(sp)
    48f0:	0f100313          	li	t1,241
    48f4:	00048993          	mv	s3,s1
    48f8:	00080493          	mv	s1,a6
    48fc:	00088913          	mv	s2,a7
    4900:	02812803          	lw	a6,40(sp)
    4904:	00400713          	li	a4,4
    4908:	06000693          	li	a3,96
    490c:	00482783          	lw	a5,4(a6)
    4910:	04000593          	li	a1,64
    4914:	00000513          	li	a0,0
    4918:	00d79613          	slli	a2,a5,0xd
    491c:	00c7c7b3          	xor	a5,a5,a2
    4920:	0117d613          	srli	a2,a5,0x11
    4924:	00c7c7b3          	xor	a5,a5,a2
    4928:	00579613          	slli	a2,a5,0x5
    492c:	00c7c7b3          	xor	a5,a5,a2
    4930:	00f82223          	sw	a5,4(a6)
    4934:	0267f7b3          	remu	a5,a5,t1
    4938:	00148493          	addi	s1,s1,1
    493c:	16878613          	addi	a2,a5,360
    4940:	fddfc0ef          	jal	ra,191c <emit.constprop.0>
    4944:	0f100313          	li	t1,241
    4948:	fa991ce3          	bne	s2,s1,4900 <game_run.constprop.0+0x2250>
    494c:	00098493          	mv	s1,s3
    4950:	05412983          	lw	s3,84(sp)
    4954:	000b8913          	mv	s2,s7
    4958:	03c00813          	li	a6,60
    495c:	03097833          	remu	a6,s2,a6
    4960:	06081663          	bnez	a6,49cc <game_run.constprop.0+0x231c>
    4964:	00700893          	li	a7,7
    4968:	031988b3          	mul	a7,s3,a7
    496c:	06400713          	li	a4,100
    4970:	00048b93          	mv	s7,s1
    4974:	05212a23          	sw	s2,84(sp)
    4978:	05312e23          	sw	s3,92(sp)
    497c:	03000e13          	li	t3,48
    4980:	00080493          	mv	s1,a6
    4984:	02e8d8b3          	divu	a7,a7,a4
    4988:	fff88313          	addi	t1,a7,-1
    498c:	00088913          	mv	s2,a7
    4990:	00030993          	mv	s3,t1
    4994:	03c485b3          	mul	a1,s1,t3
    4998:	00300713          	li	a4,3
    499c:	07000693          	li	a3,112
    49a0:	1e000613          	li	a2,480
    49a4:	00100513          	li	a0,1
    49a8:	00148493          	addi	s1,s1,1
    49ac:	0335d5b3          	divu	a1,a1,s3
    49b0:	02858593          	addi	a1,a1,40
    49b4:	f69fc0ef          	jal	ra,191c <emit.constprop.0>
    49b8:	03000e13          	li	t3,48
    49bc:	fd249ce3          	bne	s1,s2,4994 <game_run.constprop.0+0x22e4>
    49c0:	05412903          	lw	s2,84(sp)
    49c4:	05c12983          	lw	s3,92(sp)
    49c8:	000b8493          	mv	s1,s7
    49cc:	05a00893          	li	a7,90
    49d0:	031978b3          	remu	a7,s2,a7
    49d4:	08089263          	bnez	a7,4a58 <game_run.constprop.0+0x23a8>
    49d8:	00499313          	slli	t1,s3,0x4
    49dc:	06400713          	li	a4,100
    49e0:	02e35333          	divu	t1,t1,a4
    49e4:	02812783          	lw	a5,40(sp)
    49e8:	00048b93          	mv	s7,s1
    49ec:	05212a23          	sw	s2,84(sp)
    49f0:	0047a703          	lw	a4,4(a5)
    49f4:	05312e23          	sw	s3,92(sp)
    49f8:	00088493          	mv	s1,a7
    49fc:	00d71613          	slli	a2,a4,0xd
    4a00:	00c74733          	xor	a4,a4,a2
    4a04:	01175613          	srli	a2,a4,0x11
    4a08:	00c74733          	xor	a4,a4,a2
    4a0c:	00571613          	slli	a2,a4,0x5
    4a10:	00c74733          	xor	a4,a4,a2
    4a14:	0ff77813          	zext.b	a6,a4
    4a18:	00e7a223          	sw	a4,4(a5)
    4a1c:	00080993          	mv	s3,a6
    4a20:	00030913          	mv	s2,t1
    4a24:	00849593          	slli	a1,s1,0x8
    4a28:	0325d5b3          	divu	a1,a1,s2
    4a2c:	00148493          	addi	s1,s1,1
    4a30:	00200713          	li	a4,2
    4a34:	0a000693          	li	a3,160
    4a38:	1e000613          	li	a2,480
    4a3c:	00200513          	li	a0,2
    4a40:	013585b3          	add	a1,a1,s3
    4a44:	ed9fc0ef          	jal	ra,191c <emit.constprop.0>
    4a48:	fc991ee3          	bne	s2,s1,4a24 <game_run.constprop.0+0x2374>
    4a4c:	05412903          	lw	s2,84(sp)
    4a50:	05c12983          	lw	s3,92(sp)
    4a54:	000b8493          	mv	s1,s7
    4a58:	00600893          	li	a7,6
    4a5c:	031978b3          	remu	a7,s2,a7
    4a60:	00088463          	beqz	a7,4a68 <game_run.constprop.0+0x23b8>
    4a64:	d81fe06f          	j	37e4 <game_run.constprop.0+0x1134>
    4a68:	06400713          	li	a4,100
    4a6c:	02e9d7b3          	divu	a5,s3,a4
    4a70:	00500713          	li	a4,5
    4a74:	00048b93          	mv	s7,s1
    4a78:	02e90833          	mul	a6,s2,a4
    4a7c:	00078993          	mv	s3,a5
    4a80:	00088913          	mv	s2,a7
    4a84:	00080493          	mv	s1,a6
    4a88:	00891593          	slli	a1,s2,0x8
    4a8c:	0335d5b3          	divu	a1,a1,s3
    4a90:	00190913          	addi	s2,s2,1
    4a94:	00300713          	li	a4,3
    4a98:	09000693          	li	a3,144
    4a9c:	1e000613          	li	a2,480
    4aa0:	00300513          	li	a0,3
    4aa4:	009585b3          	add	a1,a1,s1
    4aa8:	e75fc0ef          	jal	ra,191c <emit.constprop.0>
    4aac:	fd391ee3          	bne	s2,s3,4a88 <game_run.constprop.0+0x23d8>
    4ab0:	000b8493          	mv	s1,s7
    4ab4:	d31fe06f          	j	37e4 <game_run.constprop.0+0x1134>
    4ab8:	0167d703          	lhu	a4,22(a5)
    4abc:	01e00693          	li	a3,30
    4ac0:	00d70463          	beq	a4,a3,4ac8 <game_run.constprop.0+0x2418>
    4ac4:	e2dfe06f          	j	38f0 <game_run.constprop.0+0x1240>
    4ac8:	00c7a703          	lw	a4,12(a5)
    4acc:	0087a683          	lw	a3,8(a5)
    4ad0:	40e00733          	neg	a4,a4
    4ad4:	40d006b3          	neg	a3,a3
    4ad8:	00d7a423          	sw	a3,8(a5)
    4adc:	00e7a623          	sw	a4,12(a5)
    4ae0:	e11fe06f          	j	38f0 <game_run.constprop.0+0x1240>
    4ae4:	000d9463          	bnez	s11,4aec <game_run.constprop.0+0x243c>
    4ae8:	fa5fe06f          	j	3a8c <game_run.constprop.0+0x13dc>
    4aec:	00002737          	lui	a4,0x2
    4af0:	fffe28b7          	lui	a7,0xfffe2
    4af4:	0b012623          	sw	a6,172(sp)
    4af8:	f0070793          	addi	a5,a4,-256 # 1f00 <service_frame+0x2c8>
    4afc:	ffffa837          	lui	a6,0xffffa
    4b00:	010486b3          	add	a3,s1,a6
    4b04:	010585b3          	add	a1,a1,a6
    4b08:	00078713          	mv	a4,a5
    4b0c:	01190633          	add	a2,s2,a7
    4b10:	01150533          	add	a0,a0,a7
    4b14:	0be12423          	sw	t5,168(sp)
    4b18:	9cdfc0ef          	jal	ra,14e4 <game_sweep>
    4b1c:	0a812f03          	lw	t5,168(sp)
    4b20:	0ac12803          	lw	a6,172(sp)
    4b24:	00008fb7          	lui	t6,0x8
    4b28:	0a051a63          	bnez	a0,4bdc <game_run.constprop.0+0x252c>
    4b2c:	000407b7          	lui	a5,0x40
    4b30:	0157e463          	bltu	a5,s5,4b38 <game_run.constprop.0+0x2488>
    4b34:	f95fe06f          	j	3ac8 <game_run.constprop.0+0x1418>
    4b38:	000107b7          	lui	a5,0x10
    4b3c:	00f907b3          	add	a5,s2,a5
    4b40:	0005c737          	lui	a4,0x5c
    4b44:	00f77463          	bgeu	a4,a5,4b4c <game_run.constprop.0+0x249c>
    4b48:	f65fe06f          	j	3aac <game_run.constprop.0+0x13fc>
    4b4c:	f59fe06f          	j	3aa4 <game_run.constprop.0+0x13f4>
    4b50:	05412603          	lw	a2,84(sp)
    4b54:	000b0393          	mv	t2,s6
    4b58:	000d0e13          	mv	t3,s10
    4b5c:	000d8893          	mv	a7,s11
    4b60:	000c0293          	mv	t0,s8
    4b64:	08812a03          	lw	s4,136(sp)
    4b68:	08c12c83          	lw	s9,140(sp)
    4b6c:	09012d03          	lw	s10,144(sp)
    4b70:	09412a83          	lw	s5,148(sp)
    4b74:	08412c03          	lw	s8,132(sp)
    4b78:	09812583          	lw	a1,152(sp)
    4b7c:	09c12d83          	lw	s11,156(sp)
    4b80:	0a012b03          	lw	s6,160(sp)
    4b84:	0a412703          	lw	a4,164(sp)
    4b88:	000b8313          	mv	t1,s7
    4b8c:	08060063          	beqz	a2,4c0c <game_run.constprop.0+0x255c>
    4b90:	02812783          	lw	a5,40(sp)
    4b94:	02579b23          	sh	t0,54(a5) # 10036 <game_runtime.c.8c6d4d05+0x7376>
    4b98:	000e0663          	beqz	t3,4ba4 <game_run.constprop.0+0x24f4>
    4b9c:	02812783          	lw	a5,40(sp)
    4ba0:	03179e23          	sh	a7,60(a5)
    4ba4:	04098c63          	beqz	s3,4bfc <game_run.constprop.0+0x254c>
    4ba8:	0107aa23          	sw	a6,20(a5)
    4bac:	000f0463          	beqz	t5,4bb4 <game_run.constprop.0+0x2504>
    4bb0:	02779c23          	sh	t2,56(a5)
    4bb4:	02812783          	lw	a5,40(sp)
    4bb8:	02679a23          	sh	t1,52(a5)
    4bbc:	02812603          	lw	a2,40(sp)
    4bc0:	f8b0c7b7          	lui	a5,0xf8b0c
    4bc4:	ff87a783          	lw	a5,-8(a5) # f8b0bff8 <__freertos_irq_stack_top+0xf8af2ef8>
    4bc8:	00c62683          	lw	a3,12(a2)
    4bcc:	40e787b3          	sub	a5,a5,a4
    4bd0:	00168693          	addi	a3,a3,1
    4bd4:	00d62623          	sw	a3,12(a2)
    4bd8:	fe9fe06f          	j	3bc0 <game_run.constprop.0+0x1510>
    4bdc:	fffd8893          	addi	a7,s11,-1
    4be0:	01089d93          	slli	s11,a7,0x10
    4be4:	010ddd93          	srli	s11,s11,0x10
    4be8:	040d8263          	beqz	s11,4c2c <game_run.constprop.0+0x257c>
    4bec:	06480813          	addi	a6,a6,100 # ffffa064 <__freertos_irq_stack_top+0xfffe0f64>
    4bf0:	00100d13          	li	s10,1
    4bf4:	00100993          	li	s3,1
    4bf8:	dc9fe06f          	j	39c0 <game_run.constprop.0+0x1310>
    4bfc:	fa0f0ce3          	beqz	t5,4bb4 <game_run.constprop.0+0x2504>
    4c00:	02812783          	lw	a5,40(sp)
    4c04:	02779c23          	sh	t2,56(a5)
    4c08:	fadff06f          	j	4bb4 <game_run.constprop.0+0x2504>
    4c0c:	040e0c63          	beqz	t3,4c64 <game_run.constprop.0+0x25b4>
    4c10:	02812783          	lw	a5,40(sp)
    4c14:	03179e23          	sh	a7,60(a5)
    4c18:	02098e63          	beqz	s3,4c54 <game_run.constprop.0+0x25a4>
    4c1c:	0107aa23          	sw	a6,20(a5)
    4c20:	f80f0ee3          	beqz	t5,4bbc <game_run.constprop.0+0x250c>
    4c24:	02779c23          	sh	t2,56(a5)
    4c28:	f95ff06f          	j	4bbc <game_run.constprop.0+0x250c>
    4c2c:	02812683          	lw	a3,40(sp)
    4c30:	0b400713          	li	a4,180
    4c34:	44c80813          	addi	a6,a6,1100
    4c38:	0286a783          	lw	a5,40(a3)
    4c3c:	02e69f23          	sh	a4,62(a3)
    4c40:	00100d13          	li	s10,1
    4c44:	00178793          	addi	a5,a5,1
    4c48:	02f6a423          	sw	a5,40(a3)
    4c4c:	00100993          	li	s3,1
    4c50:	d71fe06f          	j	39c0 <game_run.constprop.0+0x1310>
    4c54:	f60f04e3          	beqz	t5,4bbc <game_run.constprop.0+0x250c>
    4c58:	02812783          	lw	a5,40(sp)
    4c5c:	02779c23          	sh	t2,56(a5)
    4c60:	f5dff06f          	j	4bbc <game_run.constprop.0+0x250c>
    4c64:	fe0988e3          	beqz	s3,4c54 <game_run.constprop.0+0x25a4>
    4c68:	02812783          	lw	a5,40(sp)
    4c6c:	fb1ff06f          	j	4c1c <game_run.constprop.0+0x256c>
    4c70:	000c1463          	bnez	s8,4c78 <game_run.constprop.0+0x25c8>
    4c74:	fb9fe06f          	j	3c2c <game_run.constprop.0+0x157c>
    4c78:	000a8c13          	mv	s8,s5
    4c7c:	8b5fe06f          	j	3530 <game_run.constprop.0+0xe80>
    4c80:	03012903          	lw	s2,48(sp)
    4c84:	03412483          	lw	s1,52(sp)
    4c88:	0006a783          	lw	a5,0(a3)
    4c8c:	0446d583          	lhu	a1,68(a3)
    4c90:	0466c603          	lbu	a2,70(a3)
    4c94:	000c8a13          	mv	s4,s9
    4c98:	00000713          	li	a4,0
    4c9c:	000066b7          	lui	a3,0x6
    4ca0:	0ac68693          	addi	a3,a3,172 # 60ac <game>
    4ca4:	00e686b3          	add	a3,a3,a4
    4ca8:	00068023          	sb	zero,0(a3)
    4cac:	07c12683          	lw	a3,124(sp)
    4cb0:	00170713          	addi	a4,a4,1 # 5c001 <__freertos_irq_stack_top+0x42f01>
    4cb4:	fed714e3          	bne	a4,a3,4c9c <game_run.constprop.0+0x25ec>
    4cb8:	02812703          	lw	a4,40(sp)
    4cbc:	00f72023          	sw	a5,0(a4)
    4cc0:	00079463          	bnez	a5,4cc8 <game_run.constprop.0+0x2618>
    4cc4:	00100793          	li	a5,1
    4cc8:	02812703          	lw	a4,40(sp)
    4ccc:	fff00693          	li	a3,-1
    4cd0:	00f72223          	sw	a5,4(a4)
    4cd4:	000017b7          	lui	a5,0x1
    4cd8:	80078793          	addi	a5,a5,-2048 # 800 <CUSTOM2+0x7a5>
    4cdc:	02f71b23          	sh	a5,54(a4)
    4ce0:	000177b7          	lui	a5,0x17
    4ce4:	0ac78713          	addi	a4,a5,172 # 170ac <game_runtime.c.8c6d4d05+0xe3ec>
    4ce8:	7ff00793          	li	a5,2047
    4cec:	00f71023          	sh	a5,0(a4)
    4cf0:	fff78793          	addi	a5,a5,-1
    4cf4:	00270713          	addi	a4,a4,2
    4cf8:	fed79ae3          	bne	a5,a3,4cec <game_run.constprop.0+0x263c>
    4cfc:	02812503          	lw	a0,40(sp)
    4d00:	f8b0c737          	lui	a4,0xf8b0c
    4d04:	ff872783          	lw	a5,-8(a4) # f8b0bff8 <__freertos_irq_stack_top+0xf8af2ef8>
    4d08:	ff872683          	lw	a3,-8(a4)
    4d0c:	0001e737          	lui	a4,0x1e
    4d10:	02e52623          	sw	a4,44(a0)
    4d14:	00024737          	lui	a4,0x24
    4d18:	02e52823          	sw	a4,48(a0)
    4d1c:	30300713          	li	a4,771
    4d20:	04e51023          	sh	a4,64(a0)
    4d24:	02800713          	li	a4,40
    4d28:	02e51e23          	sh	a4,60(a0)
    4d2c:	01412703          	lw	a4,20(sp)
    4d30:	416787b3          	sub	a5,a5,s6
    4d34:	01b52823          	sw	s11,16(a0)
    4d38:	00f707b3          	add	a5,a4,a5
    4d3c:	04b51223          	sh	a1,68(a0)
    4d40:	04c50323          	sb	a2,70(a0)
    4d44:	00f12a23          	sw	a5,20(sp)
    4d48:	ec9fe06f          	j	3c10 <game_run.constprop.0+0x1560>
    4d4c:	00c007b7          	lui	a5,0xc00
    4d50:	00100713          	li	a4,1
    4d54:	00e7a823          	sw	a4,16(a5) # c00010 <__freertos_irq_stack_top+0xbe6f10>
    4d58:	895fe06f          	j	35ec <game_run.constprop.0+0xf3c>
    4d5c:	fffd0d13          	addi	s10,s10,-1
    4d60:	940ff06f          	j	3ea0 <game_run.constprop.0+0x17f0>
    4d64:	00700513          	li	a0,7
    4d68:	eadfc0ef          	jal	ra,1c14 <stop>
    4d6c:	00800513          	li	a0,8
    4d70:	ea5fc0ef          	jal	ra,1c14 <stop>
    4d74:	00600513          	li	a0,6
    4d78:	e9dfc0ef          	jal	ra,1c14 <stop>
    4d7c:	01300813          	li	a6,19
    4d80:	120d8793          	addi	a5,s11,288
    4d84:	00280637          	lui	a2,0x280
    4d88:	ff0006b7          	lui	a3,0xff000
    4d8c:	00ff05b7          	lui	a1,0xff0
    4d90:	00f907b3          	add	a5,s2,a5
    4d94:	44c60613          	addi	a2,a2,1100 # 28044c <__freertos_irq_stack_top+0x26734c>
    4d98:	06068693          	addi	a3,a3,96 # ff000060 <__freertos_irq_stack_top+0xfefe6f60>
    4d9c:	00b865b3          	or	a1,a6,a1
    4da0:	0167a423          	sw	s6,8(a5)
    4da4:	00c7a023          	sw	a2,0(a5)
    4da8:	00b7a223          	sw	a1,4(a5)
    4dac:	00d7a623          	sw	a3,12(a5)
    4db0:	000a0593          	mv	a1,s4
    4db4:	0ff00793          	li	a5,255
    4db8:	12010513          	addi	a0,sp,288
    4dbc:	0d612c23          	sw	s6,216(sp)
    4dc0:	0cc12823          	sw	a2,208(sp)
    4dc4:	0d011a23          	sh	a6,212(sp)
    4dc8:	0cf11b23          	sh	a5,214(sp)
    4dcc:	0cd12e23          	sw	a3,220(sp)
    4dd0:	01348b13          	addi	s6,s1,19
    4dd4:	c4cfc0ef          	jal	ra,1220 <engine_tiles_add>
    4dd8:	d80ff06f          	j	4358 <game_run.constprop.0+0x1ca8>
    4ddc:	00100713          	li	a4,1
    4de0:	3aea0323          	sb	a4,934(s4)
    4de4:	871ff06f          	j	4654 <game_run.constprop.0+0x1fa4>

00004de8 <__udivdi3>:
    4de8:	00060813          	mv	a6,a2
    4dec:	00050893          	mv	a7,a0
    4df0:	00058713          	mv	a4,a1
    4df4:	0e069263          	bnez	a3,4ed8 <engine.c.abacf3a2+0x4e>
    4df8:	14c5f263          	bgeu	a1,a2,4f3c <engine.c.abacf3a2+0xb2>
    4dfc:	000107b7          	lui	a5,0x10
    4e00:	20f66263          	bltu	a2,a5,5004 <engine.c.abacf3a2+0x17a>
    4e04:	010007b7          	lui	a5,0x1000
    4e08:	00f637b3          	sltu	a5,a2,a5
    4e0c:	40f007b3          	neg	a5,a5
    4e10:	ff87f793          	andi	a5,a5,-8
    4e14:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe6f18>
    4e18:	00f65333          	srl	t1,a2,a5
    4e1c:	00001697          	auipc	a3,0x1
    4e20:	d9468693          	addi	a3,a3,-620 # 5bb0 <__clz_tab>
    4e24:	006686b3          	add	a3,a3,t1
    4e28:	0006c683          	lbu	a3,0(a3)
    4e2c:	02000313          	li	t1,32
    4e30:	00f687b3          	add	a5,a3,a5
    4e34:	40f306b3          	sub	a3,t1,a5
    4e38:	00f30c63          	beq	t1,a5,4e50 <main.c.f9ff5064+0x1a>
    4e3c:	00d59733          	sll	a4,a1,a3
    4e40:	00f557b3          	srl	a5,a0,a5
    4e44:	00d61833          	sll	a6,a2,a3
    4e48:	00e7e733          	or	a4,a5,a4
    4e4c:	00d518b3          	sll	a7,a0,a3
    4e50:	01085613          	srli	a2,a6,0x10
    4e54:	02c75533          	divu	a0,a4,a2
    4e58:	01081693          	slli	a3,a6,0x10
    4e5c:	0106d693          	srli	a3,a3,0x10
    4e60:	0108d793          	srli	a5,a7,0x10
    4e64:	02c77733          	remu	a4,a4,a2
    4e68:	02a685b3          	mul	a1,a3,a0
    4e6c:	01071713          	slli	a4,a4,0x10
    4e70:	00e7e7b3          	or	a5,a5,a4
    4e74:	00b7fc63          	bgeu	a5,a1,4e8c <engine.c.abacf3a2+0x2>
    4e78:	00f807b3          	add	a5,a6,a5
    4e7c:	fff50713          	addi	a4,a0,-1
    4e80:	0107e463          	bltu	a5,a6,4e88 <main.c.f9ff5064+0x52>
    4e84:	40b7e263          	bltu	a5,a1,5288 <display.c.d42167d6+0x2f>
    4e88:	00070513          	mv	a0,a4
    4e8c:	40b787b3          	sub	a5,a5,a1
    4e90:	02c7d733          	divu	a4,a5,a2
    4e94:	01089893          	slli	a7,a7,0x10
    4e98:	0108d893          	srli	a7,a7,0x10
    4e9c:	02c7f7b3          	remu	a5,a5,a2
    4ea0:	02e686b3          	mul	a3,a3,a4
    4ea4:	01079793          	slli	a5,a5,0x10
    4ea8:	00f8e8b3          	or	a7,a7,a5
    4eac:	00d8fe63          	bgeu	a7,a3,4ec8 <engine.c.abacf3a2+0x3e>
    4eb0:	011808b3          	add	a7,a6,a7
    4eb4:	fff70793          	addi	a5,a4,-1 # 23fff <__freertos_irq_stack_top+0xaeff>
    4eb8:	0108e663          	bltu	a7,a6,4ec4 <engine.c.abacf3a2+0x3a>
    4ebc:	ffe70713          	addi	a4,a4,-2
    4ec0:	00d8e463          	bltu	a7,a3,4ec8 <engine.c.abacf3a2+0x3e>
    4ec4:	00078713          	mv	a4,a5
    4ec8:	01051513          	slli	a0,a0,0x10
    4ecc:	00e56533          	or	a0,a0,a4
    4ed0:	00000593          	li	a1,0
    4ed4:	00008067          	ret
    4ed8:	00d5f863          	bgeu	a1,a3,4ee8 <engine.c.abacf3a2+0x5e>
    4edc:	00000593          	li	a1,0
    4ee0:	00000513          	li	a0,0
    4ee4:	00008067          	ret
    4ee8:	000107b7          	lui	a5,0x10
    4eec:	1ef6ea63          	bltu	a3,a5,50e0 <engine.c.abacf3a2+0x256>
    4ef0:	010007b7          	lui	a5,0x1000
    4ef4:	00f6b7b3          	sltu	a5,a3,a5
    4ef8:	40f007b3          	neg	a5,a5
    4efc:	ff87f793          	andi	a5,a5,-8
    4f00:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe6f18>
    4f04:	00f6d833          	srl	a6,a3,a5
    4f08:	00001717          	auipc	a4,0x1
    4f0c:	ca870713          	addi	a4,a4,-856 # 5bb0 <__clz_tab>
    4f10:	01070733          	add	a4,a4,a6
    4f14:	00074703          	lbu	a4,0(a4)
    4f18:	02000893          	li	a7,32
    4f1c:	00f70733          	add	a4,a4,a5
    4f20:	40e88833          	sub	a6,a7,a4
    4f24:	1ee89663          	bne	a7,a4,5110 <engine.c.abacf3a2+0x286>
    4f28:	32b6e463          	bltu	a3,a1,5250 <engine.c.abacf3a2+0x3c6>
    4f2c:	00c53533          	sltu	a0,a0,a2
    4f30:	00154513          	xori	a0,a0,1
    4f34:	00000593          	li	a1,0
    4f38:	00008067          	ret
    4f3c:	0c060c63          	beqz	a2,5014 <engine.c.abacf3a2+0x18a>
    4f40:	000107b7          	lui	a5,0x10
    4f44:	2ef67c63          	bgeu	a2,a5,523c <engine.c.abacf3a2+0x3b2>
    4f48:	10063713          	sltiu	a4,a2,256
    4f4c:	00174713          	xori	a4,a4,1
    4f50:	00371713          	slli	a4,a4,0x3
    4f54:	00e656b3          	srl	a3,a2,a4
    4f58:	00001797          	auipc	a5,0x1
    4f5c:	c5878793          	addi	a5,a5,-936 # 5bb0 <__clz_tab>
    4f60:	00d787b3          	add	a5,a5,a3
    4f64:	0007c783          	lbu	a5,0(a5)
    4f68:	02000693          	li	a3,32
    4f6c:	00e787b3          	add	a5,a5,a4
    4f70:	40f68eb3          	sub	t4,a3,a5
    4f74:	0cf69463          	bne	a3,a5,503c <engine.c.abacf3a2+0x1b2>
    4f78:	40c587b3          	sub	a5,a1,a2
    4f7c:	01065693          	srli	a3,a2,0x10
    4f80:	01061613          	slli	a2,a2,0x10
    4f84:	01065613          	srli	a2,a2,0x10
    4f88:	00100593          	li	a1,1
    4f8c:	02d7d533          	divu	a0,a5,a3
    4f90:	0108d713          	srli	a4,a7,0x10
    4f94:	02d7f7b3          	remu	a5,a5,a3
    4f98:	02c50333          	mul	t1,a0,a2
    4f9c:	01079793          	slli	a5,a5,0x10
    4fa0:	00f767b3          	or	a5,a4,a5
    4fa4:	0067fc63          	bgeu	a5,t1,4fbc <engine.c.abacf3a2+0x132>
    4fa8:	00f807b3          	add	a5,a6,a5
    4fac:	fff50713          	addi	a4,a0,-1
    4fb0:	0107e463          	bltu	a5,a6,4fb8 <engine.c.abacf3a2+0x12e>
    4fb4:	2c67e463          	bltu	a5,t1,527c <display.c.d42167d6+0x23>
    4fb8:	00070513          	mv	a0,a4
    4fbc:	406787b3          	sub	a5,a5,t1
    4fc0:	02d7d733          	divu	a4,a5,a3
    4fc4:	01089893          	slli	a7,a7,0x10
    4fc8:	0108d893          	srli	a7,a7,0x10
    4fcc:	02d7f7b3          	remu	a5,a5,a3
    4fd0:	02c70633          	mul	a2,a4,a2
    4fd4:	01079793          	slli	a5,a5,0x10
    4fd8:	00f8e8b3          	or	a7,a7,a5
    4fdc:	00c8fe63          	bgeu	a7,a2,4ff8 <engine.c.abacf3a2+0x16e>
    4fe0:	011808b3          	add	a7,a6,a7
    4fe4:	fff70793          	addi	a5,a4,-1
    4fe8:	0108e663          	bltu	a7,a6,4ff4 <engine.c.abacf3a2+0x16a>
    4fec:	ffe70713          	addi	a4,a4,-2
    4ff0:	00c8e463          	bltu	a7,a2,4ff8 <engine.c.abacf3a2+0x16e>
    4ff4:	00078713          	mv	a4,a5
    4ff8:	01051513          	slli	a0,a0,0x10
    4ffc:	00e56533          	or	a0,a0,a4
    5000:	00008067          	ret
    5004:	10063793          	sltiu	a5,a2,256
    5008:	0017c793          	xori	a5,a5,1
    500c:	00379793          	slli	a5,a5,0x3
    5010:	e09ff06f          	j	4e18 <__udivdi3+0x30>
    5014:	00000693          	li	a3,0
    5018:	00001797          	auipc	a5,0x1
    501c:	b9878793          	addi	a5,a5,-1128 # 5bb0 <__clz_tab>
    5020:	00d787b3          	add	a5,a5,a3
    5024:	0007c783          	lbu	a5,0(a5)
    5028:	00000713          	li	a4,0
    502c:	02000693          	li	a3,32
    5030:	00e787b3          	add	a5,a5,a4
    5034:	40f68eb3          	sub	t4,a3,a5
    5038:	f4f680e3          	beq	a3,a5,4f78 <engine.c.abacf3a2+0xee>
    503c:	01d61833          	sll	a6,a2,t4
    5040:	00f5d333          	srl	t1,a1,a5
    5044:	01085693          	srli	a3,a6,0x10
    5048:	02d35e33          	divu	t3,t1,a3
    504c:	01081613          	slli	a2,a6,0x10
    5050:	01d595b3          	sll	a1,a1,t4
    5054:	01065613          	srli	a2,a2,0x10
    5058:	00f557b3          	srl	a5,a0,a5
    505c:	00b7e7b3          	or	a5,a5,a1
    5060:	0107d713          	srli	a4,a5,0x10
    5064:	01d518b3          	sll	a7,a0,t4
    5068:	02d37333          	remu	t1,t1,a3
    506c:	03c605b3          	mul	a1,a2,t3
    5070:	01031313          	slli	t1,t1,0x10
    5074:	00676733          	or	a4,a4,t1
    5078:	00b77e63          	bgeu	a4,a1,5094 <engine.c.abacf3a2+0x20a>
    507c:	00e80733          	add	a4,a6,a4
    5080:	fffe0513          	addi	a0,t3,-1
    5084:	1f076463          	bltu	a4,a6,526c <display.c.d42167d6+0x13>
    5088:	1eb77263          	bgeu	a4,a1,526c <display.c.d42167d6+0x13>
    508c:	ffee0e13          	addi	t3,t3,-2
    5090:	01070733          	add	a4,a4,a6
    5094:	40b70733          	sub	a4,a4,a1
    5098:	02d75533          	divu	a0,a4,a3
    509c:	01079793          	slli	a5,a5,0x10
    50a0:	0107d793          	srli	a5,a5,0x10
    50a4:	02d77733          	remu	a4,a4,a3
    50a8:	02a60333          	mul	t1,a2,a0
    50ac:	01071713          	slli	a4,a4,0x10
    50b0:	00e7e7b3          	or	a5,a5,a4
    50b4:	0067fe63          	bgeu	a5,t1,50d0 <engine.c.abacf3a2+0x246>
    50b8:	00f807b3          	add	a5,a6,a5
    50bc:	fff50713          	addi	a4,a0,-1
    50c0:	1907ee63          	bltu	a5,a6,525c <display.c.d42167d6+0x3>
    50c4:	1867fc63          	bgeu	a5,t1,525c <display.c.d42167d6+0x3>
    50c8:	ffe50513          	addi	a0,a0,-2
    50cc:	010787b3          	add	a5,a5,a6
    50d0:	010e1593          	slli	a1,t3,0x10
    50d4:	406787b3          	sub	a5,a5,t1
    50d8:	00a5e5b3          	or	a1,a1,a0
    50dc:	eb1ff06f          	j	4f8c <engine.c.abacf3a2+0x102>
    50e0:	1006b793          	sltiu	a5,a3,256
    50e4:	0017c793          	xori	a5,a5,1
    50e8:	00379793          	slli	a5,a5,0x3
    50ec:	00f6d833          	srl	a6,a3,a5
    50f0:	00001717          	auipc	a4,0x1
    50f4:	ac070713          	addi	a4,a4,-1344 # 5bb0 <__clz_tab>
    50f8:	01070733          	add	a4,a4,a6
    50fc:	00074703          	lbu	a4,0(a4)
    5100:	02000893          	li	a7,32
    5104:	00f70733          	add	a4,a4,a5
    5108:	40e88833          	sub	a6,a7,a4
    510c:	e0e88ee3          	beq	a7,a4,4f28 <engine.c.abacf3a2+0x9e>
    5110:	00e65e33          	srl	t3,a2,a4
    5114:	010696b3          	sll	a3,a3,a6
    5118:	00de6e33          	or	t3,t3,a3
    511c:	00e5d8b3          	srl	a7,a1,a4
    5120:	010e5e93          	srli	t4,t3,0x10
    5124:	03d8d7b3          	divu	a5,a7,t4
    5128:	010e1313          	slli	t1,t3,0x10
    512c:	010595b3          	sll	a1,a1,a6
    5130:	01035313          	srli	t1,t1,0x10
    5134:	00e55733          	srl	a4,a0,a4
    5138:	00b76733          	or	a4,a4,a1
    513c:	01075693          	srli	a3,a4,0x10
    5140:	01061633          	sll	a2,a2,a6
    5144:	03d8f8b3          	remu	a7,a7,t4
    5148:	02f305b3          	mul	a1,t1,a5
    514c:	01089893          	slli	a7,a7,0x10
    5150:	0116e6b3          	or	a3,a3,a7
    5154:	00b6fe63          	bgeu	a3,a1,5170 <engine.c.abacf3a2+0x2e6>
    5158:	00de06b3          	add	a3,t3,a3
    515c:	fff78893          	addi	a7,a5,-1
    5160:	11c6ea63          	bltu	a3,t3,5274 <display.c.d42167d6+0x1b>
    5164:	10b6f863          	bgeu	a3,a1,5274 <display.c.d42167d6+0x1b>
    5168:	ffe78793          	addi	a5,a5,-2
    516c:	01c686b3          	add	a3,a3,t3
    5170:	40b686b3          	sub	a3,a3,a1
    5174:	03d6d5b3          	divu	a1,a3,t4
    5178:	01071713          	slli	a4,a4,0x10
    517c:	01075713          	srli	a4,a4,0x10
    5180:	03d6f6b3          	remu	a3,a3,t4
    5184:	02b308b3          	mul	a7,t1,a1
    5188:	01069693          	slli	a3,a3,0x10
    518c:	00d76733          	or	a4,a4,a3
    5190:	01177e63          	bgeu	a4,a7,51ac <engine.c.abacf3a2+0x322>
    5194:	00ee0733          	add	a4,t3,a4
    5198:	fff58693          	addi	a3,a1,-1 # feffff <__freertos_irq_stack_top+0xfd6eff>
    519c:	0dc76463          	bltu	a4,t3,5264 <display.c.d42167d6+0xb>
    51a0:	0d177263          	bgeu	a4,a7,5264 <display.c.d42167d6+0xb>
    51a4:	ffe58593          	addi	a1,a1,-2
    51a8:	01c70733          	add	a4,a4,t3
    51ac:	01079793          	slli	a5,a5,0x10
    51b0:	00010eb7          	lui	t4,0x10
    51b4:	00b7e7b3          	or	a5,a5,a1
    51b8:	fffe8693          	addi	a3,t4,-1 # ffff <game_runtime.c.8c6d4d05+0x733f>
    51bc:	00d7f5b3          	and	a1,a5,a3
    51c0:	0107d313          	srli	t1,a5,0x10
    51c4:	00d676b3          	and	a3,a2,a3
    51c8:	01065613          	srli	a2,a2,0x10
    51cc:	02d58e33          	mul	t3,a1,a3
    51d0:	41170733          	sub	a4,a4,a7
    51d4:	02d306b3          	mul	a3,t1,a3
    51d8:	010e5893          	srli	a7,t3,0x10
    51dc:	02c585b3          	mul	a1,a1,a2
    51e0:	00d585b3          	add	a1,a1,a3
    51e4:	00b885b3          	add	a1,a7,a1
    51e8:	02c30333          	mul	t1,t1,a2
    51ec:	00d5f463          	bgeu	a1,a3,51f4 <engine.c.abacf3a2+0x36a>
    51f0:	01d30333          	add	t1,t1,t4
    51f4:	0105d693          	srli	a3,a1,0x10
    51f8:	006686b3          	add	a3,a3,t1
    51fc:	02d76a63          	bltu	a4,a3,5230 <engine.c.abacf3a2+0x3a6>
    5200:	00d70863          	beq	a4,a3,5210 <engine.c.abacf3a2+0x386>
    5204:	00078513          	mv	a0,a5
    5208:	00000593          	li	a1,0
    520c:	00008067          	ret
    5210:	000106b7          	lui	a3,0x10
    5214:	fff68693          	addi	a3,a3,-1 # ffff <game_runtime.c.8c6d4d05+0x733f>
    5218:	00d5f733          	and	a4,a1,a3
    521c:	01071713          	slli	a4,a4,0x10
    5220:	00de7e33          	and	t3,t3,a3
    5224:	01051533          	sll	a0,a0,a6
    5228:	01c70733          	add	a4,a4,t3
    522c:	fce57ce3          	bgeu	a0,a4,5204 <engine.c.abacf3a2+0x37a>
    5230:	fff78513          	addi	a0,a5,-1
    5234:	00000593          	li	a1,0
    5238:	00008067          	ret
    523c:	010007b7          	lui	a5,0x1000
    5240:	04f67a63          	bgeu	a2,a5,5294 <display.c.d42167d6+0x3b>
    5244:	01065693          	srli	a3,a2,0x10
    5248:	01000713          	li	a4,16
    524c:	d0dff06f          	j	4f58 <engine.c.abacf3a2+0xce>
    5250:	00000593          	li	a1,0
    5254:	00100513          	li	a0,1
    5258:	00008067          	ret
    525c:	00070513          	mv	a0,a4
    5260:	e71ff06f          	j	50d0 <engine.c.abacf3a2+0x246>
    5264:	00068593          	mv	a1,a3
    5268:	f45ff06f          	j	51ac <engine.c.abacf3a2+0x322>
    526c:	00050e13          	mv	t3,a0
    5270:	e25ff06f          	j	5094 <engine.c.abacf3a2+0x20a>
    5274:	00088793          	mv	a5,a7
    5278:	ef9ff06f          	j	5170 <engine.c.abacf3a2+0x2e6>
    527c:	ffe50513          	addi	a0,a0,-2
    5280:	010787b3          	add	a5,a5,a6
    5284:	d39ff06f          	j	4fbc <engine.c.abacf3a2+0x132>
    5288:	ffe50513          	addi	a0,a0,-2
    528c:	010787b3          	add	a5,a5,a6
    5290:	bfdff06f          	j	4e8c <engine.c.abacf3a2+0x2>
    5294:	01865693          	srli	a3,a2,0x18
    5298:	01800713          	li	a4,24
    529c:	cbdff06f          	j	4f58 <engine.c.abacf3a2+0xce>

000052a0 <__umoddi3>:
    52a0:	00060813          	mv	a6,a2
    52a4:	00050893          	mv	a7,a0
    52a8:	00058313          	mv	t1,a1
    52ac:	00058713          	mv	a4,a1
    52b0:	0c069a63          	bnez	a3,5384 <__umoddi3+0xe4>
    52b4:	12c5fe63          	bgeu	a1,a2,53f0 <__umoddi3+0x150>
    52b8:	000107b7          	lui	a5,0x10
    52bc:	1ef66063          	bltu	a2,a5,549c <__umoddi3+0x1fc>
    52c0:	010007b7          	lui	a5,0x1000
    52c4:	00f637b3          	sltu	a5,a2,a5
    52c8:	40f007b3          	neg	a5,a5
    52cc:	ff87f793          	andi	a5,a5,-8
    52d0:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe6f18>
    52d4:	00f65333          	srl	t1,a2,a5
    52d8:	00001697          	auipc	a3,0x1
    52dc:	8d868693          	addi	a3,a3,-1832 # 5bb0 <__clz_tab>
    52e0:	006686b3          	add	a3,a3,t1
    52e4:	0006c683          	lbu	a3,0(a3)
    52e8:	02000313          	li	t1,32
    52ec:	00f687b3          	add	a5,a3,a5
    52f0:	40f306b3          	sub	a3,t1,a5
    52f4:	00f30c63          	beq	t1,a5,530c <__umoddi3+0x6c>
    52f8:	00d59733          	sll	a4,a1,a3
    52fc:	00f557b3          	srl	a5,a0,a5
    5300:	00d61833          	sll	a6,a2,a3
    5304:	00e7e733          	or	a4,a5,a4
    5308:	00d518b3          	sll	a7,a0,a3
    530c:	01085593          	srli	a1,a6,0x10
    5310:	02b75633          	divu	a2,a4,a1
    5314:	01081313          	slli	t1,a6,0x10
    5318:	01035313          	srli	t1,t1,0x10
    531c:	0108d793          	srli	a5,a7,0x10
    5320:	02b77733          	remu	a4,a4,a1
    5324:	02660633          	mul	a2,a2,t1
    5328:	01071713          	slli	a4,a4,0x10
    532c:	00e7e7b3          	or	a5,a5,a4
    5330:	00c7f863          	bgeu	a5,a2,5340 <__umoddi3+0xa0>
    5334:	00f807b3          	add	a5,a6,a5
    5338:	0107e463          	bltu	a5,a6,5340 <__umoddi3+0xa0>
    533c:	3cc7e463          	bltu	a5,a2,5704 <scene.c.9a8aed09+0xab>
    5340:	40c787b3          	sub	a5,a5,a2
    5344:	02b7d733          	divu	a4,a5,a1
    5348:	01089513          	slli	a0,a7,0x10
    534c:	01055513          	srli	a0,a0,0x10
    5350:	02b7f7b3          	remu	a5,a5,a1
    5354:	02670733          	mul	a4,a4,t1
    5358:	01079793          	slli	a5,a5,0x10
    535c:	00f56533          	or	a0,a0,a5
    5360:	00e57a63          	bgeu	a0,a4,5374 <__umoddi3+0xd4>
    5364:	00a80533          	add	a0,a6,a0
    5368:	01056663          	bltu	a0,a6,5374 <__umoddi3+0xd4>
    536c:	00e57463          	bgeu	a0,a4,5374 <__umoddi3+0xd4>
    5370:	01050533          	add	a0,a0,a6
    5374:	40e50533          	sub	a0,a0,a4
    5378:	00d55533          	srl	a0,a0,a3
    537c:	00000593          	li	a1,0
    5380:	00008067          	ret
    5384:	00d5f463          	bgeu	a1,a3,538c <__umoddi3+0xec>
    5388:	00008067          	ret
    538c:	000107b7          	lui	a5,0x10
    5390:	1cf6e863          	bltu	a3,a5,5560 <__umoddi3+0x2c0>
    5394:	010007b7          	lui	a5,0x1000
    5398:	00f6b7b3          	sltu	a5,a3,a5
    539c:	40f007b3          	neg	a5,a5
    53a0:	ff87f793          	andi	a5,a5,-8
    53a4:	01878793          	addi	a5,a5,24 # 1000018 <__freertos_irq_stack_top+0xfe6f18>
    53a8:	00f6d833          	srl	a6,a3,a5
    53ac:	00001717          	auipc	a4,0x1
    53b0:	80470713          	addi	a4,a4,-2044 # 5bb0 <__clz_tab>
    53b4:	01070733          	add	a4,a4,a6
    53b8:	00074703          	lbu	a4,0(a4)
    53bc:	02000e13          	li	t3,32
    53c0:	00f70733          	add	a4,a4,a5
    53c4:	40ee0833          	sub	a6,t3,a4
    53c8:	1cee1463          	bne	t3,a4,5590 <__umoddi3+0x2f0>
    53cc:	00b6e463          	bltu	a3,a1,53d4 <__umoddi3+0x134>
    53d0:	00c56a63          	bltu	a0,a2,53e4 <__umoddi3+0x144>
    53d4:	40c508b3          	sub	a7,a0,a2
    53d8:	40d586b3          	sub	a3,a1,a3
    53dc:	01153333          	sltu	t1,a0,a7
    53e0:	40668333          	sub	t1,a3,t1
    53e4:	00088513          	mv	a0,a7
    53e8:	00030593          	mv	a1,t1
    53ec:	00008067          	ret
    53f0:	0a060e63          	beqz	a2,54ac <__umoddi3+0x20c>
    53f4:	000107b7          	lui	a5,0x10
    53f8:	2ef67463          	bgeu	a2,a5,56e0 <scene.c.9a8aed09+0x87>
    53fc:	10063713          	sltiu	a4,a2,256
    5400:	00174713          	xori	a4,a4,1
    5404:	00371713          	slli	a4,a4,0x3
    5408:	00e656b3          	srl	a3,a2,a4
    540c:	00000797          	auipc	a5,0x0
    5410:	7a478793          	addi	a5,a5,1956 # 5bb0 <__clz_tab>
    5414:	00d787b3          	add	a5,a5,a3
    5418:	0007c783          	lbu	a5,0(a5)
    541c:	02000313          	li	t1,32
    5420:	00e787b3          	add	a5,a5,a4
    5424:	40f306b3          	sub	a3,t1,a5
    5428:	0af31663          	bne	t1,a5,54d4 <__umoddi3+0x234>
    542c:	40c58733          	sub	a4,a1,a2
    5430:	01065313          	srli	t1,a2,0x10
    5434:	01061613          	slli	a2,a2,0x10
    5438:	01065613          	srli	a2,a2,0x10
    543c:	026755b3          	divu	a1,a4,t1
    5440:	0108d793          	srli	a5,a7,0x10
    5444:	02677733          	remu	a4,a4,t1
    5448:	02c585b3          	mul	a1,a1,a2
    544c:	01071713          	slli	a4,a4,0x10
    5450:	00e7e7b3          	or	a5,a5,a4
    5454:	00b7fa63          	bgeu	a5,a1,5468 <__umoddi3+0x1c8>
    5458:	00f807b3          	add	a5,a6,a5
    545c:	0107e663          	bltu	a5,a6,5468 <__umoddi3+0x1c8>
    5460:	00b7f463          	bgeu	a5,a1,5468 <__umoddi3+0x1c8>
    5464:	010787b3          	add	a5,a5,a6
    5468:	40b787b3          	sub	a5,a5,a1
    546c:	0267d733          	divu	a4,a5,t1
    5470:	01089893          	slli	a7,a7,0x10
    5474:	0108d893          	srli	a7,a7,0x10
    5478:	0267f7b3          	remu	a5,a5,t1
    547c:	02c70733          	mul	a4,a4,a2
    5480:	01079513          	slli	a0,a5,0x10
    5484:	00a8e533          	or	a0,a7,a0
    5488:	ece56ee3          	bltu	a0,a4,5364 <__umoddi3+0xc4>
    548c:	40e50533          	sub	a0,a0,a4
    5490:	00d55533          	srl	a0,a0,a3
    5494:	00000593          	li	a1,0
    5498:	00008067          	ret
    549c:	10063793          	sltiu	a5,a2,256
    54a0:	0017c793          	xori	a5,a5,1
    54a4:	00379793          	slli	a5,a5,0x3
    54a8:	e2dff06f          	j	52d4 <__umoddi3+0x34>
    54ac:	00000693          	li	a3,0
    54b0:	00000797          	auipc	a5,0x0
    54b4:	70078793          	addi	a5,a5,1792 # 5bb0 <__clz_tab>
    54b8:	00d787b3          	add	a5,a5,a3
    54bc:	0007c783          	lbu	a5,0(a5)
    54c0:	00000713          	li	a4,0
    54c4:	02000313          	li	t1,32
    54c8:	00e787b3          	add	a5,a5,a4
    54cc:	40f306b3          	sub	a3,t1,a5
    54d0:	f4f30ee3          	beq	t1,a5,542c <__umoddi3+0x18c>
    54d4:	00d61833          	sll	a6,a2,a3
    54d8:	00f5de33          	srl	t3,a1,a5
    54dc:	01085313          	srli	t1,a6,0x10
    54e0:	026e5eb3          	divu	t4,t3,t1
    54e4:	01081613          	slli	a2,a6,0x10
    54e8:	00d595b3          	sll	a1,a1,a3
    54ec:	00f55733          	srl	a4,a0,a5
    54f0:	01065613          	srli	a2,a2,0x10
    54f4:	00b76733          	or	a4,a4,a1
    54f8:	01075793          	srli	a5,a4,0x10
    54fc:	00d518b3          	sll	a7,a0,a3
    5500:	026e7e33          	remu	t3,t3,t1
    5504:	02ce85b3          	mul	a1,t4,a2
    5508:	010e1e13          	slli	t3,t3,0x10
    550c:	01c7e7b3          	or	a5,a5,t3
    5510:	00b7fa63          	bgeu	a5,a1,5524 <__umoddi3+0x284>
    5514:	00f807b3          	add	a5,a6,a5
    5518:	0107e663          	bltu	a5,a6,5524 <__umoddi3+0x284>
    551c:	00b7f463          	bgeu	a5,a1,5524 <__umoddi3+0x284>
    5520:	010787b3          	add	a5,a5,a6
    5524:	40b787b3          	sub	a5,a5,a1
    5528:	0267d5b3          	divu	a1,a5,t1
    552c:	01071713          	slli	a4,a4,0x10
    5530:	01075713          	srli	a4,a4,0x10
    5534:	0267f7b3          	remu	a5,a5,t1
    5538:	02c585b3          	mul	a1,a1,a2
    553c:	01079793          	slli	a5,a5,0x10
    5540:	00f76733          	or	a4,a4,a5
    5544:	00b77a63          	bgeu	a4,a1,5558 <__umoddi3+0x2b8>
    5548:	00e80733          	add	a4,a6,a4
    554c:	01076663          	bltu	a4,a6,5558 <__umoddi3+0x2b8>
    5550:	00b77463          	bgeu	a4,a1,5558 <__umoddi3+0x2b8>
    5554:	01070733          	add	a4,a4,a6
    5558:	40b70733          	sub	a4,a4,a1
    555c:	ee1ff06f          	j	543c <__umoddi3+0x19c>
    5560:	1006b793          	sltiu	a5,a3,256
    5564:	0017c793          	xori	a5,a5,1
    5568:	00379793          	slli	a5,a5,0x3
    556c:	00f6d833          	srl	a6,a3,a5
    5570:	00000717          	auipc	a4,0x0
    5574:	64070713          	addi	a4,a4,1600 # 5bb0 <__clz_tab>
    5578:	01070733          	add	a4,a4,a6
    557c:	00074703          	lbu	a4,0(a4)
    5580:	02000e13          	li	t3,32
    5584:	00f70733          	add	a4,a4,a5
    5588:	40ee0833          	sub	a6,t3,a4
    558c:	e4ee00e3          	beq	t3,a4,53cc <__umoddi3+0x12c>
    5590:	010696b3          	sll	a3,a3,a6
    5594:	00e658b3          	srl	a7,a2,a4
    5598:	00d8e8b3          	or	a7,a7,a3
    559c:	00e5de33          	srl	t3,a1,a4
    55a0:	0108df13          	srli	t5,a7,0x10
    55a4:	03ee57b3          	divu	a5,t3,t5
    55a8:	01089e93          	slli	t4,a7,0x10
    55ac:	010ede93          	srli	t4,t4,0x10
    55b0:	00e556b3          	srl	a3,a0,a4
    55b4:	01051333          	sll	t1,a0,a6
    55b8:	010595b3          	sll	a1,a1,a6
    55bc:	00b6e5b3          	or	a1,a3,a1
    55c0:	0105d693          	srli	a3,a1,0x10
    55c4:	01061633          	sll	a2,a2,a6
    55c8:	03ee7e33          	remu	t3,t3,t5
    55cc:	02fe8533          	mul	a0,t4,a5
    55d0:	010e1e13          	slli	t3,t3,0x10
    55d4:	01c6e6b3          	or	a3,a3,t3
    55d8:	00a6fe63          	bgeu	a3,a0,55f4 <__umoddi3+0x354>
    55dc:	00d886b3          	add	a3,a7,a3
    55e0:	fff78e13          	addi	t3,a5,-1
    55e4:	1116ec63          	bltu	a3,a7,56fc <scene.c.9a8aed09+0xa3>
    55e8:	10a6fa63          	bgeu	a3,a0,56fc <scene.c.9a8aed09+0xa3>
    55ec:	ffe78793          	addi	a5,a5,-2
    55f0:	011686b3          	add	a3,a3,a7
    55f4:	40a686b3          	sub	a3,a3,a0
    55f8:	03e6d533          	divu	a0,a3,t5
    55fc:	01059593          	slli	a1,a1,0x10
    5600:	0105d593          	srli	a1,a1,0x10
    5604:	03e6f6b3          	remu	a3,a3,t5
    5608:	02ae8eb3          	mul	t4,t4,a0
    560c:	01069693          	slli	a3,a3,0x10
    5610:	00d5e5b3          	or	a1,a1,a3
    5614:	01d5fe63          	bgeu	a1,t4,5630 <__umoddi3+0x390>
    5618:	00b885b3          	add	a1,a7,a1
    561c:	fff50693          	addi	a3,a0,-1
    5620:	0d15ea63          	bltu	a1,a7,56f4 <scene.c.9a8aed09+0x9b>
    5624:	0dd5f863          	bgeu	a1,t4,56f4 <scene.c.9a8aed09+0x9b>
    5628:	ffe50513          	addi	a0,a0,-2
    562c:	011585b3          	add	a1,a1,a7
    5630:	01079693          	slli	a3,a5,0x10
    5634:	000102b7          	lui	t0,0x10
    5638:	00a6e6b3          	or	a3,a3,a0
    563c:	fff28513          	addi	a0,t0,-1 # ffff <game_runtime.c.8c6d4d05+0x733f>
    5640:	00a6fe33          	and	t3,a3,a0
    5644:	01065f93          	srli	t6,a2,0x10
    5648:	0106d693          	srli	a3,a3,0x10
    564c:	00a67533          	and	a0,a2,a0
    5650:	02ae0f33          	mul	t5,t3,a0
    5654:	41d585b3          	sub	a1,a1,t4
    5658:	02a68533          	mul	a0,a3,a0
    565c:	010f5793          	srli	a5,t5,0x10
    5660:	03fe0e33          	mul	t3,t3,t6
    5664:	00ae0e33          	add	t3,t3,a0
    5668:	01c787b3          	add	a5,a5,t3
    566c:	03f686b3          	mul	a3,a3,t6
    5670:	00a7f463          	bgeu	a5,a0,5678 <scene.c.9a8aed09+0x1f>
    5674:	005686b3          	add	a3,a3,t0
    5678:	00010eb7          	lui	t4,0x10
    567c:	fffe8e93          	addi	t4,t4,-1 # ffff <game_runtime.c.8c6d4d05+0x733f>
    5680:	01d7f533          	and	a0,a5,t4
    5684:	0107de13          	srli	t3,a5,0x10
    5688:	01051513          	slli	a0,a0,0x10
    568c:	01df7f33          	and	t5,t5,t4
    5690:	00de07b3          	add	a5,t3,a3
    5694:	01e50533          	add	a0,a0,t5
    5698:	02f5e863          	bltu	a1,a5,56c8 <scene.c.9a8aed09+0x6f>
    569c:	02f58463          	beq	a1,a5,56c4 <scene.c.9a8aed09+0x6b>
    56a0:	40a30533          	sub	a0,t1,a0
    56a4:	00a33333          	sltu	t1,t1,a0
    56a8:	40f585b3          	sub	a1,a1,a5
    56ac:	406585b3          	sub	a1,a1,t1
    56b0:	00e59733          	sll	a4,a1,a4
    56b4:	01055533          	srl	a0,a0,a6
    56b8:	00a76533          	or	a0,a4,a0
    56bc:	0105d5b3          	srl	a1,a1,a6
    56c0:	00008067          	ret
    56c4:	fca37ee3          	bgeu	t1,a0,56a0 <scene.c.9a8aed09+0x47>
    56c8:	40c50633          	sub	a2,a0,a2
    56cc:	00c53533          	sltu	a0,a0,a2
    56d0:	011508b3          	add	a7,a0,a7
    56d4:	411787b3          	sub	a5,a5,a7
    56d8:	00060513          	mv	a0,a2
    56dc:	fc5ff06f          	j	56a0 <scene.c.9a8aed09+0x47>
    56e0:	010007b7          	lui	a5,0x1000
    56e4:	02f67463          	bgeu	a2,a5,570c <scene.c.9a8aed09+0xb3>
    56e8:	01065693          	srli	a3,a2,0x10
    56ec:	01000713          	li	a4,16
    56f0:	d1dff06f          	j	540c <__umoddi3+0x16c>
    56f4:	00068513          	mv	a0,a3
    56f8:	f39ff06f          	j	5630 <__umoddi3+0x390>
    56fc:	000e0793          	mv	a5,t3
    5700:	ef5ff06f          	j	55f4 <__umoddi3+0x354>
    5704:	010787b3          	add	a5,a5,a6
    5708:	c39ff06f          	j	5340 <__umoddi3+0xa0>
    570c:	01865693          	srli	a3,a2,0x18
    5710:	01800713          	li	a4,24
    5714:	cf9ff06f          	j	540c <__umoddi3+0x16c>
