
C:\Users\jinch\OneDrive\Competition\FPGA\Engine\build\platform_software\platform_probe\platform_probe.elf:     file format elf32-littleriscv


Disassembly of section .init:

00001000 <_start>:
    1000:	00001197          	auipc	gp,0x1
    1004:	cc818193          	addi	gp,gp,-824 # 1cc8 <__global_pointer$>

00001008 <init>:
    1008:	00001117          	auipc	sp,0x1
    100c:	4e810113          	addi	sp,sp,1256 # 24f0 <__freertos_irq_stack_top>
    1010:	00000517          	auipc	a0,0x0
    1014:	38c50513          	addi	a0,a0,908 # 139c <_data>
    1018:	00000597          	auipc	a1,0x0
    101c:	38458593          	addi	a1,a1,900 # 139c <_data>
    1020:	81c18613          	addi	a2,gp,-2020 # 14e4 <__bss_start>
    1024:	00c5fc63          	bgeu	a1,a2,103c <init+0x34>
    1028:	00052283          	lw	t0,0(a0)
    102c:	0055a023          	sw	t0,0(a1)
    1030:	00450513          	addi	a0,a0,4
    1034:	00458593          	addi	a1,a1,4
    1038:	fec5e8e3          	bltu	a1,a2,1028 <init+0x20>
    103c:	81c18513          	addi	a0,gp,-2020 # 14e4 <__bss_start>
    1040:	82018593          	addi	a1,gp,-2016 # 14e8 <_end>
    1044:	00b57863          	bgeu	a0,a1,1054 <init+0x4c>
    1048:	00052023          	sw	zero,0(a0)
    104c:	00450513          	addi	a0,a0,4
    1050:	feb56ce3          	bltu	a0,a1,1048 <init+0x40>
    1054:	00c000ef          	jal	ra,1060 <main>

00001058 <mainDone>:
    1058:	0000006f          	j	1058 <mainDone>

0000105c <_init>:
    105c:	00008067          	ret

Disassembly of section .text:

00001060 <main>:
    1060:	fd010113          	addi	sp,sp,-48
    1064:	02112623          	sw	ra,44(sp)
    1068:	02812423          	sw	s0,40(sp)
    106c:	02912223          	sw	s1,36(sp)
    1070:	03212023          	sw	s2,32(sp)
    1074:	01312e23          	sw	s3,28(sp)
    1078:	01412c23          	sw	s4,24(sp)
    107c:	f80107b7          	lui	a5,0xf8010
    1080:	06b00713          	li	a4,107
    1084:	00e7a423          	sw	a4,8(a5) # f8010008 <__freertos_irq_stack_top+0xf800db18>
    1088:	00001537          	lui	a0,0x1
    108c:	00700713          	li	a4,7
    1090:	00e7a623          	sw	a4,12(a5)
    1094:	41050513          	addi	a0,a0,1040 # 1410 <_data+0x74>
    1098:	0d8000ef          	jal	ra,1170 <bsp_printf>
    109c:	05f5e5b7          	lui	a1,0x5f5e
    10a0:	00001537          	lui	a0,0x1
    10a4:	000016b7          	lui	a3,0x1
    10a8:	f8010637          	lui	a2,0xf8010
    10ac:	10058593          	addi	a1,a1,256 # 5f5e100 <__freertos_irq_stack_top+0x5f5bc10>
    10b0:	42850513          	addi	a0,a0,1064 # 1428 <_data+0x8c>
    10b4:	00002937          	lui	s2,0x2
    10b8:	0b8000ef          	jal	ra,1170 <bsp_printf>
    10bc:	00000493          	li	s1,0
    10c0:	f8b0c437          	lui	s0,0xf8b0c
    10c4:	70f90913          	addi	s2,s2,1807 # 270f <__freertos_irq_stack_top+0x21f>
    10c8:	00001a37          	lui	s4,0x1
    10cc:	00400993          	li	s3,4
    10d0:	ffc42583          	lw	a1,-4(s0) # f8b0bffc <__freertos_irq_stack_top+0xf8b09b0c>
    10d4:	ff842683          	lw	a3,-8(s0)
    10d8:	ffc42783          	lw	a5,-4(s0)
    10dc:	fef59ae3          	bne	a1,a5,10d0 <main+0x70>
    10e0:	c0002673          	rdcycle	a2
    10e4:	00012623          	sw	zero,12(sp)
    10e8:	00c12783          	lw	a5,12(sp)
    10ec:	04f97a63          	bgeu	s2,a5,1140 <main+0xe0>
    10f0:	c0002773          	rdcycle	a4
    10f4:	40c70733          	sub	a4,a4,a2
    10f8:	ffc42603          	lw	a2,-4(s0)
    10fc:	ff842783          	lw	a5,-8(s0)
    1100:	ffc42503          	lw	a0,-4(s0)
    1104:	fea61ae3          	bne	a2,a0,10f8 <main+0x98>
    1108:	40d786b3          	sub	a3,a5,a3
    110c:	00d7b7b3          	sltu	a5,a5,a3
    1110:	40b60633          	sub	a2,a2,a1
    1114:	40f60633          	sub	a2,a2,a5
    1118:	00048593          	mv	a1,s1
    111c:	45ca0513          	addi	a0,s4,1116 # 145c <_data+0xc0>
    1120:	00148493          	addi	s1,s1,1
    1124:	04c000ef          	jal	ra,1170 <bsp_printf>
    1128:	fb3494e3          	bne	s1,s3,10d0 <main+0x70>
    112c:	00001537          	lui	a0,0x1
    1130:	49850513          	addi	a0,a0,1176 # 1498 <_data+0xfc>
    1134:	03c000ef          	jal	ra,1170 <bsp_printf>
    1138:	00000013          	nop
    113c:	ffdff06f          	j	1138 <main+0xd8>
    1140:	00000013          	nop
    1144:	00c12783          	lw	a5,12(sp)
    1148:	00178793          	addi	a5,a5,1
    114c:	00f12623          	sw	a5,12(sp)
    1150:	f99ff06f          	j	10e8 <main+0x88>

00001154 <_putchar>:
    1154:	f8010737          	lui	a4,0xf8010
    1158:	00472783          	lw	a5,4(a4) # f8010004 <__freertos_irq_stack_top+0xf800db14>
    115c:	0107d793          	srli	a5,a5,0x10
    1160:	0ff7f793          	zext.b	a5,a5
    1164:	fe078ae3          	beqz	a5,1158 <_putchar+0x4>
    1168:	00a72023          	sw	a0,0(a4)
    116c:	00008067          	ret

00001170 <bsp_printf>:
    1170:	f8010113          	addi	sp,sp,-128
    1174:	06f12a23          	sw	a5,116(sp)
    1178:	06410793          	addi	a5,sp,100
    117c:	05212823          	sw	s2,80(sp)
    1180:	05312623          	sw	s3,76(sp)
    1184:	05412423          	sw	s4,72(sp)
    1188:	05512223          	sw	s5,68(sp)
    118c:	05612023          	sw	s6,64(sp)
    1190:	03712e23          	sw	s7,60(sp)
    1194:	04112e23          	sw	ra,92(sp)
    1198:	04812c23          	sw	s0,88(sp)
    119c:	04912a23          	sw	s1,84(sp)
    11a0:	03812c23          	sw	s8,56(sp)
    11a4:	03912a23          	sw	s9,52(sp)
    11a8:	00050993          	mv	s3,a0
    11ac:	06b12223          	sw	a1,100(sp)
    11b0:	06c12423          	sw	a2,104(sp)
    11b4:	06d12623          	sw	a3,108(sp)
    11b8:	06e12823          	sw	a4,112(sp)
    11bc:	07012c23          	sw	a6,120(sp)
    11c0:	07112e23          	sw	a7,124(sp)
    11c4:	00f12623          	sw	a5,12(sp)
    11c8:	00000913          	li	s2,0
    11cc:	06600a13          	li	s4,102
    11d0:	07300a93          	li	s5,115
    11d4:	07800b13          	li	s6,120
    11d8:	06300b93          	li	s7,99
    11dc:	012987b3          	add	a5,s3,s2
    11e0:	0007c503          	lbu	a0,0(a5)
    11e4:	02051c63          	bnez	a0,121c <bsp_printf+0xac>
    11e8:	05c12083          	lw	ra,92(sp)
    11ec:	05812403          	lw	s0,88(sp)
    11f0:	05412483          	lw	s1,84(sp)
    11f4:	05012903          	lw	s2,80(sp)
    11f8:	04c12983          	lw	s3,76(sp)
    11fc:	04812a03          	lw	s4,72(sp)
    1200:	04412a83          	lw	s5,68(sp)
    1204:	04012b03          	lw	s6,64(sp)
    1208:	03c12b83          	lw	s7,60(sp)
    120c:	03812c03          	lw	s8,56(sp)
    1210:	03412c83          	lw	s9,52(sp)
    1214:	08010113          	addi	sp,sp,128
    1218:	00008067          	ret
    121c:	02500793          	li	a5,37
    1220:	0cf51463          	bne	a0,a5,12e8 <bsp_printf+0x178>
    1224:	06400713          	li	a4,100
    1228:	05800693          	li	a3,88
    122c:	00190913          	addi	s2,s2,1
    1230:	012987b3          	add	a5,s3,s2
    1234:	0007c783          	lbu	a5,0(a5)
    1238:	0c078863          	beqz	a5,1308 <bsp_printf+0x198>
    123c:	15478a63          	beq	a5,s4,1390 <bsp_printf+0x220>
    1240:	04fa6863          	bltu	s4,a5,1290 <bsp_printf+0x120>
    1244:	09778a63          	beq	a5,s7,12d8 <bsp_printf+0x168>
    1248:	0ce78a63          	beq	a5,a4,131c <bsp_printf+0x1ac>
    124c:	fed790e3          	bne	a5,a3,122c <bsp_printf+0xbc>
    1250:	00c12783          	lw	a5,12(sp)
    1254:	000014b7          	lui	s1,0x1
    1258:	01c00413          	li	s0,28
    125c:	0007ac83          	lw	s9,0(a5)
    1260:	00478713          	addi	a4,a5,4
    1264:	00e12623          	sw	a4,12(sp)
    1268:	3e848493          	addi	s1,s1,1000 # 13e8 <_data+0x4c>
    126c:	ffc00c13          	li	s8,-4
    1270:	008cd7b3          	srl	a5,s9,s0
    1274:	00f7f793          	andi	a5,a5,15
    1278:	00f487b3          	add	a5,s1,a5
    127c:	0007c503          	lbu	a0,0(a5)
    1280:	ffc40413          	addi	s0,s0,-4
    1284:	ed1ff0ef          	jal	ra,1154 <_putchar>
    1288:	ff8414e3          	bne	s0,s8,1270 <bsp_printf+0x100>
    128c:	07c0006f          	j	1308 <bsp_printf+0x198>
    1290:	07578063          	beq	a5,s5,12f0 <bsp_printf+0x180>
    1294:	f9679ce3          	bne	a5,s6,122c <bsp_printf+0xbc>
    1298:	00c12783          	lw	a5,12(sp)
    129c:	000014b7          	lui	s1,0x1
    12a0:	01c00413          	li	s0,28
    12a4:	0007ac83          	lw	s9,0(a5)
    12a8:	00478713          	addi	a4,a5,4
    12ac:	00e12623          	sw	a4,12(sp)
    12b0:	3fc48493          	addi	s1,s1,1020 # 13fc <_data+0x60>
    12b4:	ffc00c13          	li	s8,-4
    12b8:	008cd7b3          	srl	a5,s9,s0
    12bc:	00f7f793          	andi	a5,a5,15
    12c0:	00f487b3          	add	a5,s1,a5
    12c4:	0007c503          	lbu	a0,0(a5)
    12c8:	ffc40413          	addi	s0,s0,-4
    12cc:	e89ff0ef          	jal	ra,1154 <_putchar>
    12d0:	ff8414e3          	bne	s0,s8,12b8 <bsp_printf+0x148>
    12d4:	0340006f          	j	1308 <bsp_printf+0x198>
    12d8:	00c12783          	lw	a5,12(sp)
    12dc:	0007c503          	lbu	a0,0(a5)
    12e0:	00478713          	addi	a4,a5,4
    12e4:	00e12623          	sw	a4,12(sp)
    12e8:	e6dff0ef          	jal	ra,1154 <_putchar>
    12ec:	01c0006f          	j	1308 <bsp_printf+0x198>
    12f0:	00c12783          	lw	a5,12(sp)
    12f4:	0007a403          	lw	s0,0(a5)
    12f8:	00478713          	addi	a4,a5,4
    12fc:	00e12623          	sw	a4,12(sp)
    1300:	00044503          	lbu	a0,0(s0)
    1304:	00051663          	bnez	a0,1310 <bsp_printf+0x1a0>
    1308:	00190913          	addi	s2,s2,1
    130c:	ed1ff06f          	j	11dc <bsp_printf+0x6c>
    1310:	00140413          	addi	s0,s0,1
    1314:	e41ff0ef          	jal	ra,1154 <_putchar>
    1318:	fe9ff06f          	j	1300 <bsp_printf+0x190>
    131c:	00c12783          	lw	a5,12(sp)
    1320:	0007a483          	lw	s1,0(a5)
    1324:	00478713          	addi	a4,a5,4
    1328:	00e12623          	sw	a4,12(sp)
    132c:	0004d863          	bgez	s1,133c <bsp_printf+0x1cc>
    1330:	02d00513          	li	a0,45
    1334:	e21ff0ef          	jal	ra,1154 <_putchar>
    1338:	409004b3          	neg	s1,s1
    133c:	01010413          	addi	s0,sp,16
    1340:	00040c13          	mv	s8,s0
    1344:	00a00713          	li	a4,10
    1348:	00049e63          	bnez	s1,1364 <bsp_printf+0x1f4>
    134c:	01840c63          	beq	s0,s8,1364 <bsp_printf+0x1f4>
    1350:	fff44503          	lbu	a0,-1(s0)
    1354:	fff40413          	addi	s0,s0,-1
    1358:	dfdff0ef          	jal	ra,1154 <_putchar>
    135c:	ff841ae3          	bne	s0,s8,1350 <bsp_printf+0x1e0>
    1360:	fa9ff06f          	j	1308 <bsp_printf+0x198>
    1364:	02e4e7b3          	rem	a5,s1,a4
    1368:	00140413          	addi	s0,s0,1
    136c:	03078793          	addi	a5,a5,48
    1370:	02e4c4b3          	div	s1,s1,a4
    1374:	fef40fa3          	sb	a5,-1(s0)
    1378:	fd1ff06f          	j	1348 <bsp_printf+0x1d8>
    137c:	00140413          	addi	s0,s0,1
    1380:	dd5ff0ef          	jal	ra,1154 <_putchar>
    1384:	00044503          	lbu	a0,0(s0)
    1388:	fe051ae3          	bnez	a0,137c <bsp_printf+0x20c>
    138c:	f7dff06f          	j	1308 <bsp_printf+0x198>
    1390:	00001437          	lui	s0,0x1
    1394:	39c40413          	addi	s0,s0,924 # 139c <_data>
    1398:	fedff06f          	j	1384 <bsp_printf+0x214>
