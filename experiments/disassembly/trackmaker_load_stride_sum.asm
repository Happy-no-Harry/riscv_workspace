
riscv_workspace/experiments/programs/trackmaker_load_stride_sum:     file format elf64-littleriscv


Disassembly of section .text:

0000000000010120 <exit>:
   10120:	1101                	addi	sp,sp,-32
   10122:	e42a                	sd	a0,8(sp)
   10124:	ec06                	sd	ra,24(sp)
   10126:	35c000ef          	jal	ra,10482 <__funcs_on_exit>
   1012a:	35a000ef          	jal	ra,10484 <__libc_exit_fini>
   1012e:	00008317          	auipc	t1,0x8
   10132:	01a33303          	ld	t1,26(t1) # 18148 <_GLOBAL_OFFSET_TABLE_+0x40>
   10136:	9302                	jalr	t1
   10138:	6522                	ld	a0,8(sp)
   1013a:	5fa030ef          	jal	ra,13734 <_Exit>
	...

0000000000010140 <main>:
#include <stdlib.h>

enum { ARRAY_SIZE = 1 << 22, STRIDE = 16, ROUNDS = 256 };

int main(void)
{
   10140:	ff010113          	addi	sp,sp,-16
  uint32_t* data = (uint32_t*)malloc(sizeof(*data) * ARRAY_SIZE);
   10144:	01000537          	lui	a0,0x1000
{
   10148:	00113423          	sd	ra,8(sp)
   1014c:	00813023          	sd	s0,0(sp)
  uint32_t* data = (uint32_t*)malloc(sizeof(*data) * ARRAY_SIZE);
   10150:	5b6000ef          	jal	ra,10706 <malloc>
  if (data == NULL) {
   10154:	08050263          	beqz	a0,101d8 <main+0x98>
    return 1;
  }

  for (size_t i = 0; i < ARRAY_SIZE; ++i) {
    data[i] = (uint32_t)(i ^ 0x5a5a5a5aU);
   10158:	5a5a65b7          	lui	a1,0x5a5a6
   1015c:	00050413          	mv	s0,a0
   10160:	00050693          	mv	a3,a0
  if (data == NULL) {
   10164:	00050713          	mv	a4,a0
  for (size_t i = 0; i < ARRAY_SIZE; ++i) {
   10168:	00000793          	li	a5,0
    data[i] = (uint32_t)(i ^ 0x5a5a5a5aU);
   1016c:	a5a58593          	addi	a1,a1,-1446 # 5a5a5a5a <__BSS_END__+0x5a58cea2>
  for (size_t i = 0; i < ARRAY_SIZE; ++i) {
   10170:	00400537          	lui	a0,0x400
    data[i] = (uint32_t)(i ^ 0x5a5a5a5aU);
   10174:	00b7c633          	xor	a2,a5,a1
   10178:	00c72023          	sw	a2,0(a4)
  for (size_t i = 0; i < ARRAY_SIZE; ++i) {
   1017c:	00178793          	addi	a5,a5,1
   10180:	00470713          	addi	a4,a4,4
   10184:	fea798e3          	bne	a5,a0,10174 <main+0x34>
   10188:	01000637          	lui	a2,0x1000
   1018c:	00c40633          	add	a2,s0,a2
  }

  uint64_t sum = 0;
   10190:	00000593          	li	a1,0
  for (size_t round = 0; round < ROUNDS; ++round) {
    for (size_t i = 0; i < ARRAY_SIZE; i += STRIDE) {
      sum += data[i];
   10194:	0006e703          	lwu	a4,0(a3)
   10198:	10000793          	li	a5,256
    for (size_t i = 0; i < ARRAY_SIZE; i += STRIDE) {
   1019c:	fff78793          	addi	a5,a5,-1
      sum += data[i];
   101a0:	00e585b3          	add	a1,a1,a4
    for (size_t i = 0; i < ARRAY_SIZE; i += STRIDE) {
   101a4:	fe079ce3          	bnez	a5,1019c <main+0x5c>
  for (size_t round = 0; round < ROUNDS; ++round) {
   101a8:	04068693          	addi	a3,a3,64
   101ac:	fed614e3          	bne	a2,a3,10194 <main+0x54>
    }
  }

  printf("load_stride_sum=%llu\n", (unsigned long long)sum);
   101b0:	00016537          	lui	a0,0x16
   101b4:	c8050513          	addi	a0,a0,-896 # 15c80 <__clzdi2+0x4c>
   101b8:	766010ef          	jal	ra,1191e <printf>
  free(data);
   101bc:	00040513          	mv	a0,s0
   101c0:	2fc000ef          	jal	ra,104bc <free>
  return 0;
   101c4:	00000513          	li	a0,0
}
   101c8:	00813083          	ld	ra,8(sp)
   101cc:	00013403          	ld	s0,0(sp)
   101d0:	01010113          	addi	sp,sp,16
   101d4:	00008067          	ret
    return 1;
   101d8:	00100513          	li	a0,1
   101dc:	fedff06f          	j	101c8 <main+0x88>

00000000000101e0 <_start>:
   101e0:	00008197          	auipc	gp,0x8
   101e4:	62018193          	addi	gp,gp,1568 # 18800 <__global_pointer$>
   101e8:	850a                	mv	a0,sp
   101ea:	00000593          	li	a1,0
   101ee:	ff017113          	andi	sp,sp,-16
   101f2:	a009                	j	101f4 <_start_c>

00000000000101f4 <_start_c>:
   101f4:	410c                	lw	a1,0(a0)
   101f6:	00850613          	addi	a2,a0,8
   101fa:	4781                	li	a5,0
   101fc:	00008717          	auipc	a4,0x8
   10200:	f5c73703          	ld	a4,-164(a4) # 18158 <_GLOBAL_OFFSET_TABLE_+0x50>
   10204:	00008697          	auipc	a3,0x8
   10208:	f246b683          	ld	a3,-220(a3) # 18128 <_GLOBAL_OFFSET_TABLE_+0x20>
   1020c:	00008517          	auipc	a0,0x8
   10210:	f3453503          	ld	a0,-204(a0) # 18140 <_GLOBAL_OFFSET_TABLE_+0x38>
   10214:	ac2d                	j	1044e <__libc_start_main>

0000000000010216 <deregister_tm_clones>:
   10216:	8f818793          	addi	a5,gp,-1800 # 180f8 <__TMC_END__>
   1021a:	8f818713          	addi	a4,gp,-1800 # 180f8 <__TMC_END__>
   1021e:	00f70863          	beq	a4,a5,1022e <deregister_tm_clones+0x18>
   10222:	00000793          	li	a5,0
   10226:	c781                	beqz	a5,1022e <deregister_tm_clones+0x18>
   10228:	8f818513          	addi	a0,gp,-1800 # 180f8 <__TMC_END__>
   1022c:	8782                	jr	a5
   1022e:	8082                	ret

0000000000010230 <register_tm_clones>:
   10230:	8f818793          	addi	a5,gp,-1800 # 180f8 <__TMC_END__>
   10234:	8f818593          	addi	a1,gp,-1800 # 180f8 <__TMC_END__>
   10238:	8d9d                	sub	a1,a1,a5
   1023a:	4035d793          	srai	a5,a1,0x3
   1023e:	91fd                	srli	a1,a1,0x3f
   10240:	95be                	add	a1,a1,a5
   10242:	8585                	srai	a1,a1,0x1
   10244:	c599                	beqz	a1,10252 <register_tm_clones+0x22>
   10246:	00000793          	li	a5,0
   1024a:	c781                	beqz	a5,10252 <register_tm_clones+0x22>
   1024c:	8f818513          	addi	a0,gp,-1800 # 180f8 <__TMC_END__>
   10250:	8782                	jr	a5
   10252:	8082                	ret

0000000000010254 <__do_global_dtors_aux>:
   10254:	1141                	addi	sp,sp,-16
   10256:	e022                	sd	s0,0(sp)
   10258:	9801c783          	lbu	a5,-1664(gp) # 18180 <completed.1>
   1025c:	e406                	sd	ra,8(sp)
   1025e:	e385                	bnez	a5,1027e <__do_global_dtors_aux+0x2a>
   10260:	fb7ff0ef          	jal	ra,10216 <deregister_tm_clones>
   10264:	00000793          	li	a5,0
   10268:	cb81                	beqz	a5,10278 <__do_global_dtors_aux+0x24>
   1026a:	655d                	lui	a0,0x17
   1026c:	ab850513          	addi	a0,a0,-1352 # 16ab8 <__FRAME_END__>
   10270:	00000097          	auipc	ra,0x0
   10274:	000000e7          	jalr	zero # 0 <exit-0x10120>
   10278:	4785                	li	a5,1
   1027a:	98f18023          	sb	a5,-1664(gp) # 18180 <completed.1>
   1027e:	60a2                	ld	ra,8(sp)
   10280:	6402                	ld	s0,0(sp)
   10282:	0141                	addi	sp,sp,16
   10284:	8082                	ret

0000000000010286 <frame_dummy>:
   10286:	00000793          	li	a5,0
   1028a:	cf99                	beqz	a5,102a8 <frame_dummy+0x22>
   1028c:	655d                	lui	a0,0x17
   1028e:	1141                	addi	sp,sp,-16
   10290:	98818593          	addi	a1,gp,-1656 # 18188 <object.0>
   10294:	ab850513          	addi	a0,a0,-1352 # 16ab8 <__FRAME_END__>
   10298:	e406                	sd	ra,8(sp)
   1029a:	00000097          	auipc	ra,0x0
   1029e:	000000e7          	jalr	zero # 0 <exit-0x10120>
   102a2:	60a2                	ld	ra,8(sp)
   102a4:	0141                	addi	sp,sp,16
   102a6:	b769                	j	10230 <register_tm_clones>
   102a8:	b761                	j	10230 <register_tm_clones>
	...

00000000000102ac <_init>:
   102ac:	8082                	ret

00000000000102ae <__init_ssp>:
   102ae:	8082                	ret

00000000000102b0 <__init_libc>:
   102b0:	7109                	addi	sp,sp,-384
   102b2:	f2ca                	sd	s2,352(sp)
   102b4:	03010913          	addi	s2,sp,48
   102b8:	faa2                	sd	s0,368(sp)
   102ba:	f6a6                	sd	s1,360(sp)
   102bc:	842e                	mv	s0,a1
   102be:	84aa                	mv	s1,a0
   102c0:	13000613          	li	a2,304
   102c4:	4581                	li	a1,0
   102c6:	854a                	mv	a0,s2
   102c8:	fe86                	sd	ra,376(sp)
   102ca:	006030ef          	jal	ra,132d0 <memset>
   102ce:	00008797          	auipc	a5,0x8
   102d2:	e527b783          	ld	a5,-430(a5) # 18120 <_GLOBAL_OFFSET_TABLE_+0x18>
   102d6:	e384                	sd	s1,0(a5)
   102d8:	4701                	li	a4,0
   102da:	00371793          	slli	a5,a4,0x3
   102de:	00f486b3          	add	a3,s1,a5
   102e2:	6294                	ld	a3,0(a3)
   102e4:	0705                	addi	a4,a4,1
   102e6:	faf5                	bnez	a3,102da <__init_libc+0x2a>
   102e8:	07a1                	addi	a5,a5,8
   102ea:	00f48533          	add	a0,s1,a5
   102ee:	9c818493          	addi	s1,gp,-1592 # 181c8 <__libc>
   102f2:	e488                	sd	a0,8(s1)
   102f4:	02500713          	li	a4,37
   102f8:	611c                	ld	a5,0(a0)
   102fa:	efd5                	bnez	a5,103b6 <__init_libc+0x106>
   102fc:	77ca                	ld	a5,176(sp)
   102fe:	9cf1b023          	sd	a5,-1600(gp) # 181c0 <__hwcap>
   10302:	77d2                	ld	a5,304(sp)
   10304:	c399                	beqz	a5,1030a <__init_libc+0x5a>
   10306:	9af1bc23          	sd	a5,-1608(gp) # 181b8 <__sysinfo>
   1030a:	7786                	ld	a5,96(sp)
   1030c:	f89c                	sd	a5,48(s1)
   1030e:	e801                	bnez	s0,1031e <__init_libc+0x6e>
   10310:	77b2                	ld	a5,296(sp)
   10312:	00006417          	auipc	s0,0x6
   10316:	98640413          	addi	s0,s0,-1658 # 15c98 <__clzdi2+0x64>
   1031a:	c391                	beqz	a5,1031e <__init_libc+0x6e>
   1031c:	843e                	mv	s0,a5
   1031e:	00008797          	auipc	a5,0x8
   10322:	e527b783          	ld	a5,-430(a5) # 18170 <_GLOBAL_OFFSET_TABLE_+0x68>
   10326:	00008717          	auipc	a4,0x8
   1032a:	e0a73703          	ld	a4,-502(a4) # 18130 <_GLOBAL_OFFSET_TABLE_+0x28>
   1032e:	e380                	sd	s0,0(a5)
   10330:	e300                	sd	s0,0(a4)
   10332:	02f00693          	li	a3,47
   10336:	0405                	addi	s0,s0,1
   10338:	fff44783          	lbu	a5,-1(s0)
   1033c:	ebc1                	bnez	a5,103cc <__init_libc+0x11c>
   1033e:	854a                	mv	a0,s2
   10340:	298030ef          	jal	ra,135d8 <__init_tls>
   10344:	756e                	ld	a0,248(sp)
   10346:	f69ff0ef          	jal	ra,102ae <__init_ssp>
   1034a:	672a                	ld	a4,136(sp)
   1034c:	67ca                	ld	a5,144(sp)
   1034e:	00f71863          	bne	a4,a5,1035e <__init_libc+0xae>
   10352:	676a                	ld	a4,152(sp)
   10354:	778a                	ld	a5,160(sp)
   10356:	00f71463          	bne	a4,a5,1035e <__init_libc+0xae>
   1035a:	77ae                	ld	a5,232(sp)
   1035c:	c3d9                	beqz	a5,103e2 <__init_libc+0x132>
   1035e:	f002                	sd	zero,32(sp)
   10360:	4785                	li	a5,1
   10362:	f402                	sd	zero,40(sp)
   10364:	d03e                	sw	a5,32(sp)
   10366:	4789                	li	a5,2
   10368:	d43e                	sw	a5,40(sp)
   1036a:	083c                	addi	a5,sp,24
   1036c:	ec02                	sd	zero,24(sp)
   1036e:	e402                	sd	zero,8(sp)
   10370:	e802                	sd	zero,16(sp)
   10372:	04900893          	li	a7,73
   10376:	853e                	mv	a0,a5
   10378:	458d                	li	a1,3
   1037a:	0030                	addi	a2,sp,8
   1037c:	4681                	li	a3,0
   1037e:	4721                	li	a4,8
   10380:	00000073          	ecall
   10384:	2501                	sext.w	a0,a0
   10386:	02054563          	bltz	a0,103b0 <__init_libc+0x100>
   1038a:	6621                	lui	a2,0x8
   1038c:	00006597          	auipc	a1,0x6
   10390:	91458593          	addi	a1,a1,-1772 # 15ca0 <__clzdi2+0x6c>
   10394:	0609                	addi	a2,a2,2
   10396:	0067d703          	lhu	a4,6(a5)
   1039a:	02077713          	andi	a4,a4,32
   1039e:	cf05                	beqz	a4,103d6 <__init_libc+0x126>
   103a0:	03800893          	li	a7,56
   103a4:	f9c00513          	li	a0,-100
   103a8:	00000073          	ecall
   103ac:	02055563          	bgez	a0,103d6 <__init_libc+0x126>
   103b0:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   103b4:	9002                	ebreak
   103b6:	00f76963          	bltu	a4,a5,103c8 <__init_libc+0x118>
   103ba:	6514                	ld	a3,8(a0)
   103bc:	078e                	slli	a5,a5,0x3
   103be:	16078793          	addi	a5,a5,352
   103c2:	978a                	add	a5,a5,sp
   103c4:	ecd7b823          	sd	a3,-304(a5)
   103c8:	0541                	addi	a0,a0,16
   103ca:	b73d                	j	102f8 <__init_libc+0x48>
   103cc:	00d79363          	bne	a5,a3,103d2 <__init_libc+0x122>
   103d0:	e300                	sd	s0,0(a4)
   103d2:	0405                	addi	s0,s0,1
   103d4:	b795                	j	10338 <__init_libc+0x88>
   103d6:	07a1                	addi	a5,a5,8
   103d8:	faf91fe3          	bne	s2,a5,10396 <__init_libc+0xe6>
   103dc:	4785                	li	a5,1
   103de:	00f48123          	sb	a5,2(s1)
   103e2:	70f6                	ld	ra,376(sp)
   103e4:	7456                	ld	s0,368(sp)
   103e6:	74b6                	ld	s1,360(sp)
   103e8:	7916                	ld	s2,352(sp)
   103ea:	6119                	addi	sp,sp,384
   103ec:	8082                	ret

00000000000103ee <__libc_start_init>:
   103ee:	1101                	addi	sp,sp,-32
   103f0:	00008317          	auipc	t1,0x8
   103f4:	d3833303          	ld	t1,-712(t1) # 18128 <_GLOBAL_OFFSET_TABLE_+0x20>
   103f8:	e822                	sd	s0,16(sp)
   103fa:	e426                	sd	s1,8(sp)
   103fc:	ec06                	sd	ra,24(sp)
   103fe:	00008417          	auipc	s0,0x8
   10402:	d6a43403          	ld	s0,-662(s0) # 18168 <_GLOBAL_OFFSET_TABLE_+0x60>
   10406:	9302                	jalr	t1
   10408:	00008497          	auipc	s1,0x8
   1040c:	d484b483          	ld	s1,-696(s1) # 18150 <_GLOBAL_OFFSET_TABLE_+0x48>
   10410:	00946763          	bltu	s0,s1,1041e <__libc_start_init+0x30>
   10414:	60e2                	ld	ra,24(sp)
   10416:	6442                	ld	s0,16(sp)
   10418:	64a2                	ld	s1,8(sp)
   1041a:	6105                	addi	sp,sp,32
   1041c:	8082                	ret
   1041e:	601c                	ld	a5,0(s0)
   10420:	0421                	addi	s0,s0,8
   10422:	9782                	jalr	a5
   10424:	b7f5                	j	10410 <__libc_start_init+0x22>

0000000000010426 <libc_start_main_stage2>:
   10426:	7179                	addi	sp,sp,-48
   10428:	f022                	sd	s0,32(sp)
   1042a:	00158413          	addi	s0,a1,1
   1042e:	040e                	slli	s0,s0,0x3
   10430:	f406                	sd	ra,40(sp)
   10432:	ec26                	sd	s1,24(sp)
   10434:	e84a                	sd	s2,16(sp)
   10436:	84ae                	mv	s1,a1
   10438:	892a                	mv	s2,a0
   1043a:	9432                	add	s0,s0,a2
   1043c:	e432                	sd	a2,8(sp)
   1043e:	fb1ff0ef          	jal	ra,103ee <__libc_start_init>
   10442:	65a2                	ld	a1,8(sp)
   10444:	8622                	mv	a2,s0
   10446:	8526                	mv	a0,s1
   10448:	9902                	jalr	s2
   1044a:	cd7ff0ef          	jal	ra,10120 <exit>

000000000001044e <__libc_start_main>:
   1044e:	7179                	addi	sp,sp,-48
   10450:	f022                	sd	s0,32(sp)
   10452:	ec26                	sd	s1,24(sp)
   10454:	842e                	mv	s0,a1
   10456:	84aa                	mv	s1,a0
   10458:	00158513          	addi	a0,a1,1
   1045c:	620c                	ld	a1,0(a2)
   1045e:	050e                	slli	a0,a0,0x3
   10460:	9532                	add	a0,a0,a2
   10462:	f406                	sd	ra,40(sp)
   10464:	e432                	sd	a2,8(sp)
   10466:	e4bff0ef          	jal	ra,102b0 <__init_libc>
   1046a:	00000797          	auipc	a5,0x0
   1046e:	fbc78793          	addi	a5,a5,-68 # 10426 <libc_start_main_stage2>
   10472:	85a2                	mv	a1,s0
   10474:	7402                	ld	s0,32(sp)
   10476:	6622                	ld	a2,8(sp)
   10478:	70a2                	ld	ra,40(sp)
   1047a:	8526                	mv	a0,s1
   1047c:	64e2                	ld	s1,24(sp)
   1047e:	6145                	addi	sp,sp,48
   10480:	8782                	jr	a5

0000000000010482 <__funcs_on_exit>:
   10482:	8082                	ret

0000000000010484 <__libc_exit_fini>:
   10484:	1101                	addi	sp,sp,-32
   10486:	e822                	sd	s0,16(sp)
   10488:	e426                	sd	s1,8(sp)
   1048a:	ec06                	sd	ra,24(sp)
   1048c:	00008417          	auipc	s0,0x8
   10490:	c8c43403          	ld	s0,-884(s0) # 18118 <_GLOBAL_OFFSET_TABLE_+0x10>
   10494:	00008497          	auipc	s1,0x8
   10498:	ca44b483          	ld	s1,-860(s1) # 18138 <_GLOBAL_OFFSET_TABLE_+0x30>
   1049c:	0084eb63          	bltu	s1,s0,104b2 <__libc_exit_fini+0x2e>
   104a0:	6442                	ld	s0,16(sp)
   104a2:	60e2                	ld	ra,24(sp)
   104a4:	64a2                	ld	s1,8(sp)
   104a6:	00008317          	auipc	t1,0x8
   104aa:	cb233303          	ld	t1,-846(t1) # 18158 <_GLOBAL_OFFSET_TABLE_+0x50>
   104ae:	6105                	addi	sp,sp,32
   104b0:	8302                	jr	t1
   104b2:	ff843783          	ld	a5,-8(s0)
   104b6:	1461                	addi	s0,s0,-8
   104b8:	9782                	jalr	a5
   104ba:	b7cd                	j	1049c <__libc_exit_fini+0x18>

00000000000104bc <free>:
   104bc:	a521                	j	10ac4 <__libc_free>

00000000000104be <__simple_malloc>:
   104be:	715d                	addi	sp,sp,-80
   104c0:	e486                	sd	ra,72(sp)
   104c2:	e0a2                	sd	s0,64(sp)
   104c4:	fc26                	sd	s1,56(sp)
   104c6:	f84a                	sd	s2,48(sp)
   104c8:	f44e                	sd	s3,40(sp)
   104ca:	1e054063          	bltz	a0,106aa <__simple_malloc+0x1ec>
   104ce:	842a                	mv	s0,a0
   104d0:	c961                	beqz	a0,105a0 <__simple_malloc+0xe2>
   104d2:	4785                	li	a5,1
   104d4:	20a7f763          	bgeu	a5,a0,106e2 <__simple_malloc+0x224>
   104d8:	4789                	li	a5,2
   104da:	20a7f663          	bgeu	a5,a0,106e6 <__simple_malloc+0x228>
   104de:	4791                	li	a5,4
   104e0:	20a7f663          	bgeu	a5,a0,106ec <__simple_malloc+0x22e>
   104e4:	47a1                	li	a5,8
   104e6:	20a7f663          	bgeu	a5,a0,106f2 <__simple_malloc+0x234>
   104ea:	47c1                	li	a5,16
   104ec:	44bd                	li	s1,15
   104ee:	20a7f563          	bgeu	a5,a0,106f8 <__simple_malloc+0x23a>
   104f2:	a5818513          	addi	a0,gp,-1448 # 18258 <lock>
   104f6:	6d9020ef          	jal	ra,133ce <__lock>
   104fa:	a4818913          	addi	s2,gp,-1464 # 18248 <cur.0>
   104fe:	00093703          	ld	a4,0(s2)
   10502:	a5018993          	addi	s3,gp,-1456 # 18250 <end.1>
   10506:	0009b803          	ld	a6,0(s3)
   1050a:	40e007b3          	neg	a5,a4
   1050e:	8fe5                	and	a5,a5,s1
   10510:	97ba                	add	a5,a5,a4
   10512:	00f93023          	sd	a5,0(s2)
   10516:	40f80733          	sub	a4,a6,a5
   1051a:	12877b63          	bgeu	a4,s0,10650 <__simple_malloc+0x192>
   1051e:	9c818313          	addi	t1,gp,-1592 # 181c8 <__libc>
   10522:	03033683          	ld	a3,48(t1)
   10526:	fff68593          	addi	a1,a3,-1
   1052a:	40d00e33          	neg	t3,a3
   1052e:	cbbd                	beqz	a5,105a4 <__simple_malloc+0xe6>
   10530:	a4018e93          	addi	t4,gp,-1472 # 18240 <brk.2>
   10534:	000eb603          	ld	a2,0(t4)
   10538:	1cc80363          	beq	a6,a2,106fe <__simple_malloc+0x240>
   1053c:	95a2                	add	a1,a1,s0
   1053e:	01c5f5b3          	and	a1,a1,t3
   10542:	40858733          	sub	a4,a1,s0
   10546:	0035d793          	srli	a5,a1,0x3
   1054a:	02e7f363          	bgeu	a5,a4,10570 <__simple_malloc+0xb2>
   1054e:	a5c18613          	addi	a2,gp,-1444 # 1825c <mmap_step.3>
   10552:	4218                	lw	a4,0(a2)
   10554:	0009b783          	ld	a5,0(s3)
   10558:	00093803          	ld	a6,0(s2)
   1055c:	0017551b          	srliw	a0,a4,0x1
   10560:	00a696b3          	sll	a3,a3,a0
   10564:	40868533          	sub	a0,a3,s0
   10568:	410787b3          	sub	a5,a5,a6
   1056c:	10a7e263          	bltu	a5,a0,10670 <__simple_malloc+0x1b2>
   10570:	4781                	li	a5,0
   10572:	577d                	li	a4,-1
   10574:	02200693          	li	a3,34
   10578:	460d                	li	a2,3
   1057a:	4501                	li	a0,0
   1057c:	2ce010ef          	jal	ra,1184a <__mmap>
   10580:	57fd                	li	a5,-1
   10582:	84aa                	mv	s1,a0
   10584:	14f50063          	beq	a0,a5,106c4 <__simple_malloc+0x206>
   10588:	a5818513          	addi	a0,gp,-1448 # 18258 <lock>
   1058c:	70d020ef          	jal	ra,13498 <__unlock>
   10590:	60a6                	ld	ra,72(sp)
   10592:	6406                	ld	s0,64(sp)
   10594:	7942                	ld	s2,48(sp)
   10596:	79a2                	ld	s3,40(sp)
   10598:	8526                	mv	a0,s1
   1059a:	74e2                	ld	s1,56(sp)
   1059c:	6161                	addi	sp,sp,80
   1059e:	8082                	ret
   105a0:	4405                	li	s0,1
   105a2:	bf05                	j	104d2 <__simple_malloc+0x14>
   105a4:	0d600893          	li	a7,214
   105a8:	4501                	li	a0,0
   105aa:	00000073          	ecall
   105ae:	03033683          	ld	a3,48(t1)
   105b2:	40a00633          	neg	a2,a0
   105b6:	a4018e93          	addi	t4,gp,-1472 # 18240 <brk.2>
   105ba:	fff68893          	addi	a7,a3,-1
   105be:	01167633          	and	a2,a2,a7
   105c2:	962a                	add	a2,a2,a0
   105c4:	00ceb023          	sd	a2,0(t4)
   105c8:	00c9b023          	sd	a2,0(s3)
   105cc:	00c93023          	sd	a2,0(s2)
   105d0:	41058733          	sub	a4,a1,a6
   105d4:	9722                	add	a4,a4,s0
   105d6:	973e                	add	a4,a4,a5
   105d8:	01c77733          	and	a4,a4,t3
   105dc:	fff64793          	not	a5,a2
   105e0:	0cf77163          	bgeu	a4,a5,106a2 <__simple_malloc+0x1e4>
   105e4:	00833683          	ld	a3,8(t1)
   105e8:	008005b7          	lui	a1,0x800
   105ec:	00c70533          	add	a0,a4,a2
   105f0:	87b6                	mv	a5,a3
   105f2:	0cb6ef63          	bltu	a3,a1,106d0 <__simple_malloc+0x212>
   105f6:	ff8005b7          	lui	a1,0xff800
   105fa:	97ae                	add	a5,a5,a1
   105fc:	00a7f463          	bgeu	a5,a0,10604 <__simple_malloc+0x146>
   10600:	02d66863          	bltu	a2,a3,10630 <__simple_malloc+0x172>
   10604:	0834                	addi	a3,sp,24
   10606:	008005b7          	lui	a1,0x800
   1060a:	87b6                	mv	a5,a3
   1060c:	0cb6e563          	bltu	a3,a1,106d6 <__simple_malloc+0x218>
   10610:	ff8005b7          	lui	a1,0xff800
   10614:	97ae                	add	a5,a5,a1
   10616:	00a7f463          	bgeu	a5,a0,1061e <__simple_malloc+0x160>
   1061a:	00d66b63          	bltu	a2,a3,10630 <__simple_malloc+0x172>
   1061e:	0d600893          	li	a7,214
   10622:	00000073          	ecall
   10626:	000eb783          	ld	a5,0(t4)
   1062a:	97ba                	add	a5,a5,a4
   1062c:	00f50963          	beq	a0,a5,1063e <__simple_malloc+0x180>
   10630:	03033683          	ld	a3,48(t1)
   10634:	fff68593          	addi	a1,a3,-1
   10638:	40d00e33          	neg	t3,a3
   1063c:	b701                	j	1053c <__simple_malloc+0x7e>
   1063e:	0009b683          	ld	a3,0(s3)
   10642:	00093783          	ld	a5,0(s2)
   10646:	9736                	add	a4,a4,a3
   10648:	00e9b023          	sd	a4,0(s3)
   1064c:	00eeb023          	sd	a4,0(t4)
   10650:	84be                	mv	s1,a5
   10652:	97a2                	add	a5,a5,s0
   10654:	a5818513          	addi	a0,gp,-1448 # 18258 <lock>
   10658:	00f93023          	sd	a5,0(s2)
   1065c:	63d020ef          	jal	ra,13498 <__unlock>
   10660:	60a6                	ld	ra,72(sp)
   10662:	6406                	ld	s0,64(sp)
   10664:	7942                	ld	s2,48(sp)
   10666:	79a2                	ld	s3,40(sp)
   10668:	8526                	mv	a0,s1
   1066a:	74e2                	ld	s1,56(sp)
   1066c:	6161                	addi	sp,sp,80
   1066e:	8082                	ret
   10670:	00d5f663          	bgeu	a1,a3,1067c <__simple_malloc+0x1be>
   10674:	47ad                	li	a5,11
   10676:	85b6                	mv	a1,a3
   10678:	06e7f263          	bgeu	a5,a4,106dc <__simple_malloc+0x21e>
   1067c:	4781                	li	a5,0
   1067e:	577d                	li	a4,-1
   10680:	02200693          	li	a3,34
   10684:	460d                	li	a2,3
   10686:	4501                	li	a0,0
   10688:	e42e                	sd	a1,8(sp)
   1068a:	1c0010ef          	jal	ra,1184a <__mmap>
   1068e:	57fd                	li	a5,-1
   10690:	65a2                	ld	a1,8(sp)
   10692:	84aa                	mv	s1,a0
   10694:	02f50863          	beq	a0,a5,106c4 <__simple_malloc+0x206>
   10698:	95a6                	add	a1,a1,s1
   1069a:	87a6                	mv	a5,s1
   1069c:	00b9b023          	sd	a1,0(s3)
   106a0:	bf4d                	j	10652 <__simple_malloc+0x194>
   106a2:	40d00e33          	neg	t3,a3
   106a6:	85c6                	mv	a1,a7
   106a8:	bd51                	j	1053c <__simple_malloc+0x7e>
   106aa:	052030ef          	jal	ra,136fc <__errno_location>
   106ae:	60a6                	ld	ra,72(sp)
   106b0:	6406                	ld	s0,64(sp)
   106b2:	47b1                	li	a5,12
   106b4:	c11c                	sw	a5,0(a0)
   106b6:	4481                	li	s1,0
   106b8:	7942                	ld	s2,48(sp)
   106ba:	79a2                	ld	s3,40(sp)
   106bc:	8526                	mv	a0,s1
   106be:	74e2                	ld	s1,56(sp)
   106c0:	6161                	addi	sp,sp,80
   106c2:	8082                	ret
   106c4:	a5818513          	addi	a0,gp,-1448 # 18258 <lock>
   106c8:	5d1020ef          	jal	ra,13498 <__unlock>
   106cc:	4481                	li	s1,0
   106ce:	b5c9                	j	10590 <__simple_malloc+0xd2>
   106d0:	008007b7          	lui	a5,0x800
   106d4:	b70d                	j	105f6 <__simple_malloc+0x138>
   106d6:	008007b7          	lui	a5,0x800
   106da:	bf1d                	j	10610 <__simple_malloc+0x152>
   106dc:	2705                	addiw	a4,a4,1
   106de:	c218                	sw	a4,0(a2)
   106e0:	bf71                	j	1067c <__simple_malloc+0x1be>
   106e2:	4481                	li	s1,0
   106e4:	b539                	j	104f2 <__simple_malloc+0x34>
   106e6:	4489                	li	s1,2
   106e8:	14fd                	addi	s1,s1,-1
   106ea:	b521                	j	104f2 <__simple_malloc+0x34>
   106ec:	4491                	li	s1,4
   106ee:	14fd                	addi	s1,s1,-1
   106f0:	b509                	j	104f2 <__simple_malloc+0x34>
   106f2:	44a1                	li	s1,8
   106f4:	14fd                	addi	s1,s1,-1
   106f6:	bbf5                	j	104f2 <__simple_malloc+0x34>
   106f8:	44c1                	li	s1,16
   106fa:	14fd                	addi	s1,s1,-1
   106fc:	bbdd                	j	104f2 <__simple_malloc+0x34>
   106fe:	88ae                	mv	a7,a1
   10700:	bdc1                	j	105d0 <__simple_malloc+0x112>

0000000000010702 <__libc_malloc>:
   10702:	65b0006f          	j	1155c <__libc_malloc_impl>

0000000000010706 <malloc>:
   10706:	6570006f          	j	1155c <__libc_malloc_impl>

000000000001070a <queue>:
   1070a:	659c                	ld	a5,8(a1)
   1070c:	c781                	beqz	a5,10714 <queue+0xa>
   1070e:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10712:	9002                	ebreak
   10714:	619c                	ld	a5,0(a1)
   10716:	ffe5                	bnez	a5,1070e <queue+0x4>
   10718:	611c                	ld	a5,0(a0)
   1071a:	cb81                	beqz	a5,1072a <queue+0x20>
   1071c:	e59c                	sd	a5,8(a1)
   1071e:	639c                	ld	a5,0(a5)
   10720:	e19c                	sd	a5,0(a1)
   10722:	e78c                	sd	a1,8(a5)
   10724:	659c                	ld	a5,8(a1)
   10726:	e38c                	sd	a1,0(a5)
   10728:	8082                	ret
   1072a:	e58c                	sd	a1,8(a1)
   1072c:	e18c                	sd	a1,0(a1)
   1072e:	e10c                	sd	a1,0(a0)
   10730:	8082                	ret

0000000000010732 <get_meta>:
   10732:	00f57793          	andi	a5,a0,15
   10736:	c781                	beqz	a5,1073e <get_meta+0xc>
   10738:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   1073c:	9002                	ebreak
   1073e:	ffd54683          	lbu	a3,-3(a0)
   10742:	ffc54783          	lbu	a5,-4(a0)
   10746:	ffe55703          	lhu	a4,-2(a0)
   1074a:	01f6f593          	andi	a1,a3,31
   1074e:	8afd                	andi	a3,a3,31
   10750:	c799                	beqz	a5,1075e <get_meta+0x2c>
   10752:	f37d                	bnez	a4,10738 <get_meta+0x6>
   10754:	ff852703          	lw	a4,-8(a0)
   10758:	67c1                	lui	a5,0x10
   1075a:	fcf74fe3          	blt	a4,a5,10738 <get_meta+0x6>
   1075e:	0047179b          	slliw	a5,a4,0x4
   10762:	8d1d                	sub	a0,a0,a5
   10764:	ff050793          	addi	a5,a0,-16
   10768:	6388                	ld	a0,0(a5)
   1076a:	6910                	ld	a2,16(a0)
   1076c:	fcf616e3          	bne	a2,a5,10738 <get_meta+0x6>
   10770:	711c                	ld	a5,32(a0)
   10772:	01f7f613          	andi	a2,a5,31
   10776:	fcd641e3          	blt	a2,a3,10738 <get_meta+0x6>
   1077a:	4d10                	lw	a2,24(a0)
   1077c:	00d6563b          	srlw	a2,a2,a3
   10780:	8a05                	andi	a2,a2,1
   10782:	fa5d                	bnez	a2,10738 <get_meta+0x6>
   10784:	4d50                	lw	a2,28(a0)
   10786:	00d656bb          	srlw	a3,a2,a3
   1078a:	8a85                	andi	a3,a3,1
   1078c:	f6d5                	bnez	a3,10738 <get_meta+0x6>
   1078e:	76fd                	lui	a3,0xfffff
   10790:	8ee9                	and	a3,a3,a0
   10792:	6290                	ld	a2,0(a3)
   10794:	00008697          	auipc	a3,0x8
   10798:	acc6b683          	ld	a3,-1332(a3) # 18260 <__malloc_context>
   1079c:	f8d61ee3          	bne	a2,a3,10738 <get_meta+0x6>
   107a0:	0067d693          	srli	a3,a5,0x6
   107a4:	03f6f693          	andi	a3,a3,63
   107a8:	02f00613          	li	a2,47
   107ac:	02d66a63          	bltu	a2,a3,107e0 <get_meta+0xae>
   107b0:	0686                	slli	a3,a3,0x1
   107b2:	00005617          	auipc	a2,0x5
   107b6:	4fe60613          	addi	a2,a2,1278 # 15cb0 <__malloc_size_classes>
   107ba:	96b2                	add	a3,a3,a2
   107bc:	0006d683          	lhu	a3,0(a3)
   107c0:	02b685bb          	mulw	a1,a3,a1
   107c4:	f6b74ae3          	blt	a4,a1,10738 <get_meta+0x6>
   107c8:	9ead                	addw	a3,a3,a1
   107ca:	f6d757e3          	bge	a4,a3,10738 <get_meta+0x6>
   107ce:	76fd                	lui	a3,0xfffff
   107d0:	8efd                	and	a3,a3,a5
   107d2:	c691                	beqz	a3,107de <get_meta+0xac>
   107d4:	83b1                	srli	a5,a5,0xc
   107d6:	07a2                	slli	a5,a5,0x8
   107d8:	17fd                	addi	a5,a5,-1
   107da:	f4e7efe3          	bltu	a5,a4,10738 <get_meta+0x6>
   107de:	8082                	ret
   107e0:	6685                	lui	a3,0x1
   107e2:	fc068693          	addi	a3,a3,-64 # fc0 <exit-0xf160>
   107e6:	00d7f633          	and	a2,a5,a3
   107ea:	f4d617e3          	bne	a2,a3,10738 <get_meta+0x6>
   107ee:	b7c5                	j	107ce <get_meta+0x9c>

00000000000107f0 <get_stride>:
   107f0:	7108                	ld	a0,32(a0)
   107f2:	01f57793          	andi	a5,a0,31
   107f6:	eb81                	bnez	a5,10806 <get_stride+0x16>
   107f8:	77fd                	lui	a5,0xfffff
   107fa:	8fe9                	and	a5,a5,a0
   107fc:	c789                	beqz	a5,10806 <get_stride+0x16>
   107fe:	8131                	srli	a0,a0,0xc
   10800:	0532                	slli	a0,a0,0xc
   10802:	1541                	addi	a0,a0,-16
   10804:	8082                	ret
   10806:	8115                	srli	a0,a0,0x5
   10808:	07e57513          	andi	a0,a0,126
   1080c:	00005797          	auipc	a5,0x5
   10810:	4a478793          	addi	a5,a5,1188 # 15cb0 <__malloc_size_classes>
   10814:	97aa                	add	a5,a5,a0
   10816:	0007d503          	lhu	a0,0(a5)
   1081a:	0045151b          	slliw	a0,a0,0x4
   1081e:	8082                	ret

0000000000010820 <nontrivial_free>:
   10820:	7159                	addi	sp,sp,-112
   10822:	fc56                	sd	s5,56(sp)
   10824:	01c52a83          	lw	s5,28(a0)
   10828:	4d1c                	lw	a5,24(a0)
   1082a:	e8ca                	sd	s2,80(sp)
   1082c:	02053903          	ld	s2,32(a0)
   10830:	00faeab3          	or	s5,s5,a5
   10834:	e4ce                	sd	s3,72(sp)
   10836:	4789                	li	a5,2
   10838:	4985                	li	s3,1
   1083a:	eca6                	sd	s1,88(sp)
   1083c:	00b999bb          	sllw	s3,s3,a1
   10840:	00695493          	srli	s1,s2,0x6
   10844:	012797bb          	sllw	a5,a5,s2
   10848:	f0a2                	sd	s0,96(sp)
   1084a:	f45e                	sd	s7,40(sp)
   1084c:	f486                	sd	ra,104(sp)
   1084e:	03f4fb93          	andi	s7,s1,63
   10852:	e0d2                	sd	s4,64(sp)
   10854:	f85a                	sd	s6,48(sp)
   10856:	0159873b          	addw	a4,s3,s5
   1085a:	37fd                	addiw	a5,a5,-1
   1085c:	842a                	mv	s0,a0
   1085e:	84de                	mv	s1,s7
   10860:	20f71363          	bne	a4,a5,10a66 <nontrivial_free+0x246>
   10864:	02097793          	andi	a5,s2,32
   10868:	1e078f63          	beqz	a5,10a66 <nontrivial_free+0x246>
   1086c:	02f00793          	li	a5,47
   10870:	00853a03          	ld	s4,8(a0)
   10874:	1b77cc63          	blt	a5,s7,10a2c <nontrivial_free+0x20c>
   10878:	f79ff0ef          	jal	ra,107f0 <get_stride>
   1087c:	001b9713          	slli	a4,s7,0x1
   10880:	00005797          	auipc	a5,0x5
   10884:	43078793          	addi	a5,a5,1072 # 15cb0 <__malloc_size_classes>
   10888:	97ba                	add	a5,a5,a4
   1088a:	0007d783          	lhu	a5,0(a5)
   1088e:	0047979b          	slliw	a5,a5,0x4
   10892:	18f56d63          	bltu	a0,a5,10a2c <nontrivial_free+0x20c>
   10896:	77fd                	lui	a5,0xfffff
   10898:	01f97b13          	andi	s6,s2,31
   1089c:	00f97933          	and	s2,s2,a5
   108a0:	18090663          	beqz	s2,10a2c <nontrivial_free+0x20c>
   108a4:	19441463          	bne	s0,s4,10a2c <nontrivial_free+0x20c>
   108a8:	3be5                	addiw	s7,s7,-7
   108aa:	47fd                	li	a5,31
   108ac:	0377ee63          	bltu	a5,s7,108e8 <nontrivial_free+0xc8>
   108b0:	00008717          	auipc	a4,0x8
   108b4:	9b070713          	addi	a4,a4,-1616 # 18260 <__malloc_context>
   108b8:	ff94879b          	addiw	a5,s1,-7
   108bc:	97ba                	add	a5,a5,a4
   108be:	3707c683          	lbu	a3,880(a5) # fffffffffffff370 <__BSS_END__+0xfffffffffffe67b8>
   108c2:	06300793          	li	a5,99
   108c6:	02d7f163          	bgeu	a5,a3,108e8 <nontrivial_free+0xc8>
   108ca:	03a48693          	addi	a3,s1,58
   108ce:	068e                	slli	a3,a3,0x3
   108d0:	9736                	add	a4,a4,a3
   108d2:	001b079b          	addiw	a5,s6,1
   108d6:	46a5                	li	a3,9
   108d8:	02d786b3          	mul	a3,a5,a3
   108dc:	6318                	ld	a4,0(a4)
   108de:	1ed76063          	bltu	a4,a3,10abe <nontrivial_free+0x29e>
   108e2:	474d                	li	a4,19
   108e4:	1cf74d63          	blt	a4,a5,10abe <nontrivial_free+0x29e>
   108e8:	04a9                	addi	s1,s1,10
   108ea:	00008717          	auipc	a4,0x8
   108ee:	97670713          	addi	a4,a4,-1674 # 18260 <__malloc_context>
   108f2:	00349793          	slli	a5,s1,0x3
   108f6:	97ba                	add	a5,a5,a4
   108f8:	6390                	ld	a2,0(a5)
   108fa:	15440263          	beq	s0,s4,10a3e <nontrivial_free+0x21e>
   108fe:	6014                	ld	a3,0(s0)
   10900:	0146b423          	sd	s4,8(a3)
   10904:	00da3023          	sd	a3,0(s4)
   10908:	6394                	ld	a3,0(a5)
   1090a:	00d41463          	bne	s0,a3,10912 <nontrivial_free+0xf2>
   1090e:	0147b023          	sd	s4,0(a5)
   10912:	00043423          	sd	zero,8(s0)
   10916:	00043023          	sd	zero,0(s0)
   1091a:	04861a63          	bne	a2,s0,1096e <nontrivial_free+0x14e>
   1091e:	048e                	slli	s1,s1,0x3
   10920:	9726                	add	a4,a4,s1
   10922:	6318                	ld	a4,0(a4)
   10924:	c729                	beqz	a4,1096e <nontrivial_free+0x14e>
   10926:	4f1c                	lw	a5,24(a4)
   10928:	10079863          	bnez	a5,10a38 <nontrivial_free+0x218>
   1092c:	6b1c                	ld	a5,16(a4)
   1092e:	01c70813          	addi	a6,a4,28
   10932:	6794                	ld	a3,8(a5)
   10934:	4789                	li	a5,2
   10936:	00d797bb          	sllw	a5,a5,a3
   1093a:	fff7861b          	addiw	a2,a5,-1
   1093e:	40f006bb          	negw	a3,a5
   10942:	4f5c                	lw	a5,28(a4)
   10944:	0007851b          	sext.w	a0,a5
   10948:	88be                	mv	a7,a5
   1094a:	8ff5                	and	a5,a5,a3
   1094c:	2781                	sext.w	a5,a5
   1094e:	160825af          	lr.w.aqrl	a1,(a6)
   10952:	00a59663          	bne	a1,a0,1095e <nontrivial_free+0x13e>
   10956:	1ef8232f          	sc.w.aqrl	t1,a5,(a6)
   1095a:	fe031ae3          	bnez	t1,1094e <nontrivial_free+0x12e>
   1095e:	0005879b          	sext.w	a5,a1
   10962:	fef510e3          	bne	a0,a5,10942 <nontrivial_free+0x122>
   10966:	011677b3          	and	a5,a2,a7
   1096a:	2781                	sext.w	a5,a5
   1096c:	cf1c                	sw	a5,24(a4)
   1096e:	7014                	ld	a3,32(s0)
   10970:	02f00793          	li	a5,47
   10974:	0066d713          	srli	a4,a3,0x6
   10978:	03f77613          	andi	a2,a4,63
   1097c:	8732                	mv	a4,a2
   1097e:	02c7c063          	blt	a5,a2,1099e <nontrivial_free+0x17e>
   10982:	03a60593          	addi	a1,a2,58
   10986:	058e                	slli	a1,a1,0x3
   10988:	00008797          	auipc	a5,0x8
   1098c:	8d878793          	addi	a5,a5,-1832 # 18260 <__malloc_context>
   10990:	97ae                	add	a5,a5,a1
   10992:	638c                	ld	a1,0(a5)
   10994:	01f6f513          	andi	a0,a3,31
   10998:	2505                	addiw	a0,a0,1
   1099a:	8d89                	sub	a1,a1,a0
   1099c:	e38c                	sd	a1,0(a5)
   1099e:	77fd                	lui	a5,0xfffff
   109a0:	8ff5                	and	a5,a5,a3
   109a2:	01043903          	ld	s2,16(s0)
   109a6:	c3dd                	beqz	a5,10a4c <nontrivial_free+0x22c>
   109a8:	00008697          	auipc	a3,0x8
   109ac:	8b868693          	addi	a3,a3,-1864 # 18260 <__malloc_context>
   109b0:	3906c783          	lbu	a5,912(a3)
   109b4:	0ff00593          	li	a1,255
   109b8:	08b79663          	bne	a5,a1,10a44 <nontrivial_free+0x224>
   109bc:	87b6                	mv	a5,a3
   109be:	00008597          	auipc	a1,0x8
   109c2:	8c258593          	addi	a1,a1,-1854 # 18280 <__malloc_context+0x20>
   109c6:	34078823          	sb	zero,848(a5) # fffffffffffff350 <__BSS_END__+0xfffffffffffe6798>
   109ca:	0785                	addi	a5,a5,1
   109cc:	feb79de3          	bne	a5,a1,109c6 <nontrivial_free+0x1a6>
   109d0:	4785                	li	a5,1
   109d2:	38f68823          	sb	a5,912(a3)
   109d6:	3665                	addiw	a2,a2,-7
   109d8:	45fd                	li	a1,31
   109da:	00c5e663          	bltu	a1,a2,109e6 <nontrivial_free+0x1c6>
   109de:	3765                	addiw	a4,a4,-7
   109e0:	96ba                	add	a3,a3,a4
   109e2:	34f68823          	sb	a5,848(a3)
   109e6:	7004                	ld	s1,32(s0)
   109e8:	80b1                	srli	s1,s1,0xc
   109ea:	04b2                	slli	s1,s1,0xc
   109ec:	00043023          	sd	zero,0(s0)
   109f0:	00043423          	sd	zero,8(s0)
   109f4:	00043823          	sd	zero,16(s0)
   109f8:	00043c23          	sd	zero,24(s0)
   109fc:	02043023          	sd	zero,32(s0)
   10a00:	85a2                	mv	a1,s0
   10a02:	00008517          	auipc	a0,0x8
   10a06:	86e50513          	addi	a0,a0,-1938 # 18270 <__malloc_context+0x10>
   10a0a:	d01ff0ef          	jal	ra,1070a <queue>
   10a0e:	e04a                	sd	s2,0(sp)
   10a10:	e426                	sd	s1,8(sp)
   10a12:	70a6                	ld	ra,104(sp)
   10a14:	7406                	ld	s0,96(sp)
   10a16:	6502                	ld	a0,0(sp)
   10a18:	65a2                	ld	a1,8(sp)
   10a1a:	64e6                	ld	s1,88(sp)
   10a1c:	6946                	ld	s2,80(sp)
   10a1e:	69a6                	ld	s3,72(sp)
   10a20:	6a06                	ld	s4,64(sp)
   10a22:	7ae2                	ld	s5,56(sp)
   10a24:	7b42                	ld	s6,48(sp)
   10a26:	7ba2                	ld	s7,40(sp)
   10a28:	6165                	addi	sp,sp,112
   10a2a:	8082                	ret
   10a2c:	f40a01e3          	beqz	s4,1096e <nontrivial_free+0x14e>
   10a30:	02f00793          	li	a5,47
   10a34:	ea97dae3          	bge	a5,s1,108e8 <nontrivial_free+0xc8>
   10a38:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10a3c:	9002                	ebreak
   10a3e:	0007b023          	sd	zero,0(a5)
   10a42:	bdc1                	j	10912 <nontrivial_free+0xf2>
   10a44:	2785                	addiw	a5,a5,1
   10a46:	0ff7f793          	zext.b	a5,a5
   10a4a:	b761                	j	109d2 <nontrivial_free+0x1b2>
   10a4c:	854a                	mv	a0,s2
   10a4e:	ce5ff0ef          	jal	ra,10732 <get_meta>
   10a52:	ffd94583          	lbu	a1,-3(s2)
   10a56:	00093023          	sd	zero,0(s2)
   10a5a:	89fd                	andi	a1,a1,31
   10a5c:	dc5ff0ef          	jal	ra,10820 <nontrivial_free>
   10a60:	892a                	mv	s2,a0
   10a62:	84ae                	mv	s1,a1
   10a64:	b761                	j	109ec <nontrivial_free+0x1cc>
   10a66:	020a9763          	bnez	s5,10a94 <nontrivial_free+0x274>
   10a6a:	02f00793          	li	a5,47
   10a6e:	fc97c5e3          	blt	a5,s1,10a38 <nontrivial_free+0x218>
   10a72:	00a48793          	addi	a5,s1,10
   10a76:	00007517          	auipc	a0,0x7
   10a7a:	7ea50513          	addi	a0,a0,2026 # 18260 <__malloc_context>
   10a7e:	078e                	slli	a5,a5,0x3
   10a80:	97aa                	add	a5,a5,a0
   10a82:	639c                	ld	a5,0(a5)
   10a84:	00878863          	beq	a5,s0,10a94 <nontrivial_free+0x274>
   10a88:	04a9                	addi	s1,s1,10
   10a8a:	048e                	slli	s1,s1,0x3
   10a8c:	85a2                	mv	a1,s0
   10a8e:	9526                	add	a0,a0,s1
   10a90:	c7bff0ef          	jal	ra,1070a <queue>
   10a94:	01c40613          	addi	a2,s0,28
   10a98:	4c5c                	lw	a5,28(s0)
   10a9a:	0007869b          	sext.w	a3,a5
   10a9e:	00f9e7b3          	or	a5,s3,a5
   10aa2:	1606272f          	lr.w.aqrl	a4,(a2)
   10aa6:	00d71563          	bne	a4,a3,10ab0 <nontrivial_free+0x290>
   10aaa:	1ef625af          	sc.w.aqrl	a1,a5,(a2)
   10aae:	f9f5                	bnez	a1,10aa2 <nontrivial_free+0x282>
   10ab0:	0007079b          	sext.w	a5,a4
   10ab4:	fef692e3          	bne	a3,a5,10a98 <nontrivial_free+0x278>
   10ab8:	e002                	sd	zero,0(sp)
   10aba:	e402                	sd	zero,8(sp)
   10abc:	bf99                	j	10a12 <nontrivial_free+0x1f2>
   10abe:	fa0a8ae3          	beqz	s5,10a72 <nontrivial_free+0x252>
   10ac2:	bfc9                	j	10a94 <nontrivial_free+0x274>

0000000000010ac4 <__libc_free>:
   10ac4:	1a050263          	beqz	a0,10c68 <__libc_free+0x1a4>
   10ac8:	7159                	addi	sp,sp,-112
   10aca:	eca6                	sd	s1,88(sp)
   10acc:	84aa                	mv	s1,a0
   10ace:	f486                	sd	ra,104(sp)
   10ad0:	f0a2                	sd	s0,96(sp)
   10ad2:	e8ca                	sd	s2,80(sp)
   10ad4:	e4ce                	sd	s3,72(sp)
   10ad6:	e0d2                	sd	s4,64(sp)
   10ad8:	fc56                	sd	s5,56(sp)
   10ada:	f85a                	sd	s6,48(sp)
   10adc:	f45e                	sd	s7,40(sp)
   10ade:	f062                	sd	s8,32(sp)
   10ae0:	c53ff0ef          	jal	ra,10732 <get_meta>
   10ae4:	ffd4c903          	lbu	s2,-3(s1)
   10ae8:	842a                	mv	s0,a0
   10aea:	d07ff0ef          	jal	ra,107f0 <get_stride>
   10aee:	01f97a93          	andi	s5,s2,31
   10af2:	89d6                	mv	s3,s5
   10af4:	02aa8ab3          	mul	s5,s5,a0
   10af8:	01043a03          	ld	s4,16(s0)
   10afc:	ffc50593          	addi	a1,a0,-4
   10b00:	00595913          	srli	s2,s2,0x5
   10b04:	0a41                	addi	s4,s4,16
   10b06:	4691                	li	a3,4
   10b08:	874a                	mv	a4,s2
   10b0a:	9a56                	add	s4,s4,s5
   10b0c:	00ba07b3          	add	a5,s4,a1
   10b10:	0326f563          	bgeu	a3,s2,10b3a <__libc_free+0x76>
   10b14:	4715                	li	a4,5
   10b16:	00e90563          	beq	s2,a4,10b20 <__libc_free+0x5c>
   10b1a:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10b1e:	9002                	ebreak
   10b20:	ffc7e703          	lwu	a4,-4(a5)
   10b24:	00e6e563          	bltu	a3,a4,10b2e <__libc_free+0x6a>
   10b28:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10b2c:	9002                	ebreak
   10b2e:	ffb7c683          	lbu	a3,-5(a5)
   10b32:	c681                	beqz	a3,10b3a <__libc_free+0x76>
   10b34:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10b38:	9002                	ebreak
   10b3a:	409786b3          	sub	a3,a5,s1
   10b3e:	00e6f563          	bgeu	a3,a4,10b48 <__libc_free+0x84>
   10b42:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10b46:	9002                	ebreak
   10b48:	40e78733          	sub	a4,a5,a4
   10b4c:	00074703          	lbu	a4,0(a4)
   10b50:	c701                	beqz	a4,10b58 <__libc_free+0x94>
   10b52:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10b56:	9002                	ebreak
   10b58:	0007c703          	lbu	a4,0(a5)
   10b5c:	c701                	beqz	a4,10b64 <__libc_free+0xa0>
   10b5e:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10b62:	9002                	ebreak
   10b64:	7018                	ld	a4,32(s0)
   10b66:	4b09                	li	s6,2
   10b68:	9c818b93          	addi	s7,gp,-1592 # 181c8 <__libc>
   10b6c:	00eb1b3b          	sllw	s6,s6,a4
   10b70:	577d                	li	a4,-1
   10b72:	fee48ea3          	sb	a4,-3(s1)
   10b76:	030bb703          	ld	a4,48(s7)
   10b7a:	fffa0693          	addi	a3,s4,-1
   10b7e:	4a85                	li	s5,1
   10b80:	8fb5                	xor	a5,a5,a3
   10b82:	fe049f23          	sh	zero,-2(s1)
   10b86:	00171693          	slli	a3,a4,0x1
   10b8a:	013a9abb          	sllw	s5,s5,s3
   10b8e:	3b7d                	addiw	s6,s6,-1
   10b90:	02d7ed63          	bltu	a5,a3,10bca <__libc_free+0x106>
   10b94:	701c                	ld	a5,32(s0)
   10b96:	8bfd                	andi	a5,a5,31
   10b98:	cb8d                	beqz	a5,10bca <__libc_free+0x106>
   10b9a:	fff70793          	addi	a5,a4,-1
   10b9e:	414004b3          	neg	s1,s4
   10ba2:	8cfd                	and	s1,s1,a5
   10ba4:	8d85                	sub	a1,a1,s1
   10ba6:	40e00733          	neg	a4,a4
   10baa:	8df9                	and	a1,a1,a4
   10bac:	cd99                	beqz	a1,10bca <__libc_free+0x106>
   10bae:	e42e                	sd	a1,8(sp)
   10bb0:	34d020ef          	jal	ra,136fc <__errno_location>
   10bb4:	00052c03          	lw	s8,0(a0)
   10bb8:	65a2                	ld	a1,8(sp)
   10bba:	892a                	mv	s2,a0
   10bbc:	4621                	li	a2,8
   10bbe:	009a0533          	add	a0,s4,s1
   10bc2:	46f000ef          	jal	ra,11830 <__madvise>
   10bc6:	01892023          	sw	s8,0(s2)
   10bca:	01c40613          	addi	a2,s0,28
   10bce:	4c5c                	lw	a5,28(s0)
   10bd0:	4c18                	lw	a4,24(s0)
   10bd2:	0007869b          	sext.w	a3,a5
   10bd6:	8f5d                	or	a4,a4,a5
   10bd8:	00eaf5b3          	and	a1,s5,a4
   10bdc:	c581                	beqz	a1,10be4 <__libc_free+0x120>
   10bde:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10be2:	9002                	ebreak
   10be4:	c3b9                	beqz	a5,10c2a <__libc_free+0x166>
   10be6:	00ea873b          	addw	a4,s5,a4
   10bea:	05670063          	beq	a4,s6,10c2a <__libc_free+0x166>
   10bee:	003bc703          	lbu	a4,3(s7)
   10bf2:	00fa87bb          	addw	a5,s5,a5
   10bf6:	ef11                	bnez	a4,10c12 <__libc_free+0x14e>
   10bf8:	cc5c                	sw	a5,28(s0)
   10bfa:	70a6                	ld	ra,104(sp)
   10bfc:	7406                	ld	s0,96(sp)
   10bfe:	64e6                	ld	s1,88(sp)
   10c00:	6946                	ld	s2,80(sp)
   10c02:	69a6                	ld	s3,72(sp)
   10c04:	6a06                	ld	s4,64(sp)
   10c06:	7ae2                	ld	s5,56(sp)
   10c08:	7b42                	ld	s6,48(sp)
   10c0a:	7ba2                	ld	s7,40(sp)
   10c0c:	7c02                	ld	s8,32(sp)
   10c0e:	6165                	addi	sp,sp,112
   10c10:	8082                	ret
   10c12:	1606272f          	lr.w.aqrl	a4,(a2)
   10c16:	00d71563          	bne	a4,a3,10c20 <__libc_free+0x15c>
   10c1a:	1ef625af          	sc.w.aqrl	a1,a5,(a2)
   10c1e:	f9f5                	bnez	a1,10c12 <__libc_free+0x14e>
   10c20:	0007079b          	sext.w	a5,a4
   10c24:	fcf68be3          	beq	a3,a5,10bfa <__libc_free+0x136>
   10c28:	b75d                	j	10bce <__libc_free+0x10a>
   10c2a:	003bc783          	lbu	a5,3(s7)
   10c2e:	c789                	beqz	a5,10c38 <__libc_free+0x174>
   10c30:	e0018513          	addi	a0,gp,-512 # 18600 <__malloc_lock>
   10c34:	79a020ef          	jal	ra,133ce <__lock>
   10c38:	8522                	mv	a0,s0
   10c3a:	85ce                	mv	a1,s3
   10c3c:	be5ff0ef          	jal	ra,10820 <nontrivial_free>
   10c40:	842e                	mv	s0,a1
   10c42:	e82a                	sd	a0,16(sp)
   10c44:	e0018513          	addi	a0,gp,-512 # 18600 <__malloc_lock>
   10c48:	ec2e                	sd	a1,24(sp)
   10c4a:	04f020ef          	jal	ra,13498 <__unlock>
   10c4e:	d455                	beqz	s0,10bfa <__libc_free+0x136>
   10c50:	2ad020ef          	jal	ra,136fc <__errno_location>
   10c54:	00052903          	lw	s2,0(a0)
   10c58:	84aa                	mv	s1,a0
   10c5a:	6542                	ld	a0,16(sp)
   10c5c:	85a2                	mv	a1,s0
   10c5e:	49d000ef          	jal	ra,118fa <__munmap>
   10c62:	0124a023          	sw	s2,0(s1)
   10c66:	bf51                	j	10bfa <__libc_free+0x136>
   10c68:	8082                	ret

0000000000010c6a <queue>:
   10c6a:	659c                	ld	a5,8(a1)
   10c6c:	c781                	beqz	a5,10c74 <queue+0xa>
   10c6e:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10c72:	9002                	ebreak
   10c74:	619c                	ld	a5,0(a1)
   10c76:	ffe5                	bnez	a5,10c6e <queue+0x4>
   10c78:	611c                	ld	a5,0(a0)
   10c7a:	cb81                	beqz	a5,10c8a <queue+0x20>
   10c7c:	e59c                	sd	a5,8(a1)
   10c7e:	639c                	ld	a5,0(a5)
   10c80:	e19c                	sd	a5,0(a1)
   10c82:	e78c                	sd	a1,8(a5)
   10c84:	659c                	ld	a5,8(a1)
   10c86:	e38c                	sd	a1,0(a5)
   10c88:	8082                	ret
   10c8a:	e58c                	sd	a1,8(a1)
   10c8c:	e18c                	sd	a1,0(a1)
   10c8e:	e10c                	sd	a1,0(a0)
   10c90:	8082                	ret

0000000000010c92 <get_stride>:
   10c92:	7108                	ld	a0,32(a0)
   10c94:	01f57793          	andi	a5,a0,31
   10c98:	eb81                	bnez	a5,10ca8 <get_stride+0x16>
   10c9a:	77fd                	lui	a5,0xfffff
   10c9c:	8fe9                	and	a5,a5,a0
   10c9e:	c789                	beqz	a5,10ca8 <get_stride+0x16>
   10ca0:	8131                	srli	a0,a0,0xc
   10ca2:	0532                	slli	a0,a0,0xc
   10ca4:	1541                	addi	a0,a0,-16
   10ca6:	8082                	ret
   10ca8:	8115                	srli	a0,a0,0x5
   10caa:	07e57513          	andi	a0,a0,126
   10cae:	00005797          	auipc	a5,0x5
   10cb2:	00278793          	addi	a5,a5,2 # 15cb0 <__malloc_size_classes>
   10cb6:	97aa                	add	a5,a5,a0
   10cb8:	0007d503          	lhu	a0,0(a5)
   10cbc:	0045151b          	slliw	a0,a0,0x4
   10cc0:	8082                	ret

0000000000010cc2 <enframe>:
   10cc2:	7179                	addi	sp,sp,-48
   10cc4:	f022                	sd	s0,32(sp)
   10cc6:	ec26                	sd	s1,24(sp)
   10cc8:	8436                	mv	s0,a3
   10cca:	84b2                	mv	s1,a2
   10ccc:	e84a                	sd	s2,16(sp)
   10cce:	e44e                	sd	s3,8(sp)
   10cd0:	892e                	mv	s2,a1
   10cd2:	89aa                	mv	s3,a0
   10cd4:	f406                	sd	ra,40(sp)
   10cd6:	fbdff0ef          	jal	ra,10c92 <get_stride>
   10cda:	87aa                	mv	a5,a0
   10cdc:	02f906b3          	mul	a3,s2,a5
   10ce0:	40950733          	sub	a4,a0,s1
   10ce4:	0109b503          	ld	a0,16(s3)
   10ce8:	1771                	addi	a4,a4,-4
   10cea:	17f1                	addi	a5,a5,-4
   10cec:	0541                	addi	a0,a0,16
   10cee:	00475613          	srli	a2,a4,0x4
   10cf2:	9536                	add	a0,a0,a3
   10cf4:	ffd54583          	lbu	a1,-3(a0)
   10cf8:	97aa                	add	a5,a5,a0
   10cfa:	0ff47693          	zext.b	a3,s0
   10cfe:	c591                	beqz	a1,10d0a <enframe+0x48>
   10d00:	ffe55683          	lhu	a3,-2(a0)
   10d04:	2685                	addiw	a3,a3,1
   10d06:	0ff6f693          	zext.b	a3,a3
   10d0a:	ffc54583          	lbu	a1,-4(a0)
   10d0e:	c581                	beqz	a1,10d16 <enframe+0x54>
   10d10:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10d14:	9002                	ebreak
   10d16:	02d67263          	bgeu	a2,a3,10d3a <enframe+0x78>
   10d1a:	8315                	srli	a4,a4,0x5
   10d1c:	8f51                	or	a4,a4,a2
   10d1e:	00275593          	srli	a1,a4,0x2
   10d22:	8f4d                	or	a4,a4,a1
   10d24:	00475593          	srli	a1,a4,0x4
   10d28:	8f4d                	or	a4,a4,a1
   10d2a:	8ef9                	and	a3,a3,a4
   10d2c:	2681                	sext.w	a3,a3
   10d2e:	00d67663          	bgeu	a2,a3,10d3a <enframe+0x78>
   10d32:	9e91                	subw	a3,a3,a2
   10d34:	36fd                	addiw	a3,a3,-1
   10d36:	fcd66de3          	bltu	a2,a3,10d10 <enframe+0x4e>
   10d3a:	ca99                	beqz	a3,10d50 <enframe+0x8e>
   10d3c:	fed51f23          	sh	a3,-2(a0)
   10d40:	5701                	li	a4,-32
   10d42:	0046969b          	slliw	a3,a3,0x4
   10d46:	fee50ea3          	sb	a4,-3(a0)
   10d4a:	9536                	add	a0,a0,a3
   10d4c:	fe050e23          	sb	zero,-4(a0)
   10d50:	0109b703          	ld	a4,16(s3)
   10d54:	ff250ea3          	sb	s2,-3(a0)
   10d58:	0741                	addi	a4,a4,16
   10d5a:	40e50733          	sub	a4,a0,a4
   10d5e:	8311                	srli	a4,a4,0x4
   10d60:	fee51f23          	sh	a4,-2(a0)
   10d64:	40a78733          	sub	a4,a5,a0
   10d68:	9f05                	subw	a4,a4,s1
   10d6a:	cf11                	beqz	a4,10d86 <enframe+0xc4>
   10d6c:	40e006bb          	negw	a3,a4
   10d70:	96be                	add	a3,a3,a5
   10d72:	00068023          	sb	zero,0(a3)
   10d76:	4691                	li	a3,4
   10d78:	00e6d763          	bge	a3,a4,10d86 <enframe+0xc4>
   10d7c:	fee7ae23          	sw	a4,-4(a5)
   10d80:	fe078da3          	sb	zero,-5(a5)
   10d84:	4715                	li	a4,5
   10d86:	ffd54783          	lbu	a5,-3(a0)
   10d8a:	0057171b          	slliw	a4,a4,0x5
   10d8e:	8bfd                	andi	a5,a5,31
   10d90:	9f3d                	addw	a4,a4,a5
   10d92:	fee50ea3          	sb	a4,-3(a0)
   10d96:	70a2                	ld	ra,40(sp)
   10d98:	7402                	ld	s0,32(sp)
   10d9a:	64e2                	ld	s1,24(sp)
   10d9c:	6942                	ld	s2,16(sp)
   10d9e:	69a2                	ld	s3,8(sp)
   10da0:	6145                	addi	sp,sp,48
   10da2:	8082                	ret

0000000000010da4 <size_to_class>:
   10da4:	050d                	addi	a0,a0,3
   10da6:	8111                	srli	a0,a0,0x4
   10da8:	47a5                	li	a5,9
   10daa:	00a7e463          	bltu	a5,a0,10db2 <size_to_class+0xe>
   10dae:	2501                	sext.w	a0,a0
   10db0:	8082                	ret
   10db2:	00150693          	addi	a3,a0,1
   10db6:	0016d79b          	srliw	a5,a3,0x1
   10dba:	0026d71b          	srliw	a4,a3,0x2
   10dbe:	8f5d                	or	a4,a4,a5
   10dc0:	0007079b          	sext.w	a5,a4
   10dc4:	0027571b          	srliw	a4,a4,0x2
   10dc8:	8fd9                	or	a5,a5,a4
   10dca:	0007871b          	sext.w	a4,a5
   10dce:	0047d79b          	srliw	a5,a5,0x4
   10dd2:	8f5d                	or	a4,a4,a5
   10dd4:	0007079b          	sext.w	a5,a4
   10dd8:	0087571b          	srliw	a4,a4,0x8
   10ddc:	8fd9                	or	a5,a5,a4
   10dde:	0007871b          	sext.w	a4,a5
   10de2:	0107d79b          	srliw	a5,a5,0x10
   10de6:	8f5d                	or	a4,a4,a5
   10de8:	0007079b          	sext.w	a5,a4
   10dec:	fff7c793          	not	a5,a5
   10df0:	2705                	addiw	a4,a4,1
   10df2:	8ff9                	and	a5,a5,a4
   10df4:	076be737          	lui	a4,0x76be
   10df8:	6297071b          	addiw	a4,a4,1577
   10dfc:	02e787bb          	mulw	a5,a5,a4
   10e00:	00005717          	auipc	a4,0x5
   10e04:	f1070713          	addi	a4,a4,-240 # 15d10 <debruijn32.0>
   10e08:	00005617          	auipc	a2,0x5
   10e0c:	ea860613          	addi	a2,a2,-344 # 15cb0 <__malloc_size_classes>
   10e10:	01b7d79b          	srliw	a5,a5,0x1b
   10e14:	97ba                	add	a5,a5,a4
   10e16:	0007c783          	lbu	a5,0(a5)
   10e1a:	37fd                	addiw	a5,a5,-1
   10e1c:	0027951b          	slliw	a0,a5,0x2
   10e20:	0015071b          	addiw	a4,a0,1
   10e24:	0706                	slli	a4,a4,0x1
   10e26:	9732                	add	a4,a4,a2
   10e28:	00075703          	lhu	a4,0(a4)
   10e2c:	00d77363          	bgeu	a4,a3,10e32 <size_to_class+0x8e>
   10e30:	2509                	addiw	a0,a0,2
   10e32:	00151793          	slli	a5,a0,0x1
   10e36:	963e                	add	a2,a2,a5
   10e38:	00065783          	lhu	a5,0(a2)
   10e3c:	00d7f363          	bgeu	a5,a3,10e42 <size_to_class+0x9e>
   10e40:	2505                	addiw	a0,a0,1
   10e42:	8082                	ret

0000000000010e44 <rdlock>:
   10e44:	9cb18783          	lb	a5,-1589(gp) # 181cb <__libc+0x3>
   10e48:	c789                	beqz	a5,10e52 <rdlock+0xe>
   10e4a:	e0018513          	addi	a0,gp,-512 # 18600 <__malloc_lock>
   10e4e:	5800206f          	j	133ce <__lock>
   10e52:	8082                	ret

0000000000010e54 <step_seq>:
   10e54:	a6018713          	addi	a4,gp,-1440 # 18260 <__malloc_context>
   10e58:	39074783          	lbu	a5,912(a4)
   10e5c:	0ff00693          	li	a3,255
   10e60:	00d79e63          	bne	a5,a3,10e7c <step_seq+0x28>
   10e64:	87ba                	mv	a5,a4
   10e66:	a8018693          	addi	a3,gp,-1408 # 18280 <__malloc_context+0x20>
   10e6a:	34078823          	sb	zero,848(a5)
   10e6e:	0785                	addi	a5,a5,1
   10e70:	fed79de3          	bne	a5,a3,10e6a <step_seq+0x16>
   10e74:	4785                	li	a5,1
   10e76:	38f70823          	sb	a5,912(a4)
   10e7a:	8082                	ret
   10e7c:	2785                	addiw	a5,a5,1
   10e7e:	0ff7f793          	zext.b	a5,a5
   10e82:	bfd5                	j	10e76 <step_seq+0x22>

0000000000010e84 <__malloc_atfork>:
   10e84:	00055363          	bgez	a0,10e8a <__malloc_atfork+0x6>
   10e88:	bf75                	j	10e44 <rdlock>
   10e8a:	c501                	beqz	a0,10e92 <__malloc_atfork+0xe>
   10e8c:	e001a023          	sw	zero,-512(gp) # 18600 <__malloc_lock>
   10e90:	8082                	ret
   10e92:	e0018513          	addi	a0,gp,-512 # 18600 <__malloc_lock>
   10e96:	6020206f          	j	13498 <__unlock>

0000000000010e9a <__malloc_alloc_meta>:
   10e9a:	7139                	addi	sp,sp,-64
   10e9c:	f822                	sd	s0,48(sp)
   10e9e:	a6018413          	addi	s0,gp,-1440 # 18260 <__malloc_context>
   10ea2:	441c                	lw	a5,8(s0)
   10ea4:	f04a                	sd	s2,32(sp)
   10ea6:	fc06                	sd	ra,56(sp)
   10ea8:	f426                	sd	s1,40(sp)
   10eaa:	ec4e                	sd	s3,24(sp)
   10eac:	e852                	sd	s4,16(sp)
   10eae:	9c818913          	addi	s2,gp,-1592 # 181c8 <__libc>
   10eb2:	e78d                	bnez	a5,10edc <__malloc_alloc_meta+0x42>
   10eb4:	41c657b7          	lui	a5,0x41c65
   10eb8:	00810993          	addi	s3,sp,8
   10ebc:	e6d78793          	addi	a5,a5,-403 # 41c64e6d <__BSS_END__+0x41c4c2b5>
   10ec0:	02f987b3          	mul	a5,s3,a5
   10ec4:	4481                	li	s1,0
   10ec6:	4a65                	li	s4,25
   10ec8:	e43e                	sd	a5,8(sp)
   10eca:	00893783          	ld	a5,8(s2)
   10ece:	97a6                	add	a5,a5,s1
   10ed0:	6398                	ld	a4,0(a5)
   10ed2:	ef05                	bnez	a4,10f0a <__malloc_alloc_meta+0x70>
   10ed4:	67a2                	ld	a5,8(sp)
   10ed6:	e01c                	sd	a5,0(s0)
   10ed8:	4785                	li	a5,1
   10eda:	c41c                	sw	a5,8(s0)
   10edc:	01043983          	ld	s3,16(s0)
   10ee0:	03093483          	ld	s1,48(s2)
   10ee4:	0e098863          	beqz	s3,10fd4 <__malloc_alloc_meta+0x13a>
   10ee8:	0089b783          	ld	a5,8(s3)
   10eec:	02f98963          	beq	s3,a5,10f1e <__malloc_alloc_meta+0x84>
   10ef0:	0009b703          	ld	a4,0(s3)
   10ef4:	e71c                	sd	a5,8(a4)
   10ef6:	e398                	sd	a4,0(a5)
   10ef8:	6818                	ld	a4,16(s0)
   10efa:	00e99363          	bne	s3,a4,10f00 <__malloc_alloc_meta+0x66>
   10efe:	e81c                	sd	a5,16(s0)
   10f00:	0009b423          	sd	zero,8(s3)
   10f04:	0009b023          	sd	zero,0(s3)
   10f08:	a069                	j	10f92 <__malloc_alloc_meta+0xf8>
   10f0a:	01471863          	bne	a4,s4,10f1a <__malloc_alloc_meta+0x80>
   10f0e:	678c                	ld	a1,8(a5)
   10f10:	4621                	li	a2,8
   10f12:	854e                	mv	a0,s3
   10f14:	05a1                	addi	a1,a1,8
   10f16:	76b010ef          	jal	ra,12e80 <memcpy>
   10f1a:	04c1                	addi	s1,s1,16
   10f1c:	b77d                	j	10eca <__malloc_alloc_meta+0x30>
   10f1e:	a601b823          	sd	zero,-1424(gp) # 18270 <__malloc_context+0x10>
   10f22:	bff9                	j	10f00 <__malloc_alloc_meta+0x66>
   10f24:	0d600893          	li	a7,214
   10f28:	4501                	li	a0,0
   10f2a:	00000073          	ecall
   10f2e:	40a007b3          	neg	a5,a0
   10f32:	fff48713          	addi	a4,s1,-1
   10f36:	8ff9                	and	a5,a5,a4
   10f38:	953e                	add	a0,a0,a5
   10f3a:	00149913          	slli	s2,s1,0x1
   10f3e:	38a43c23          	sd	a0,920(s0)
   10f42:	992a                	add	s2,s2,a0
   10f44:	4785                	li	a5,1
   10f46:	a84d                	j	10ff8 <__malloc_alloc_meta+0x15e>
   10f48:	cb99                	beqz	a5,10f5e <__malloc_alloc_meta+0xc4>
   10f4a:	39843503          	ld	a0,920(s0)
   10f4e:	4781                	li	a5,0
   10f50:	577d                	li	a4,-1
   10f52:	03200693          	li	a3,50
   10f56:	4601                	li	a2,0
   10f58:	85a6                	mv	a1,s1
   10f5a:	0f1000ef          	jal	ra,1184a <__mmap>
   10f5e:	39243c23          	sd	s2,920(s0)
   10f62:	00c4d793          	srli	a5,s1,0xc
   10f66:	40990933          	sub	s2,s2,s1
   10f6a:	05243423          	sd	s2,72(s0)
   10f6e:	f41c                	sd	a5,40(s0)
   10f70:	4a01                	li	s4,0
   10f72:	a871                	j	1100e <__malloc_alloc_meta+0x174>
   10f74:	0e0a0363          	beqz	s4,1105a <__malloc_alloc_meta+0x1c0>
   10f78:	460d                	li	a2,3
   10f7a:	85a6                	mv	a1,s1
   10f7c:	854a                	mv	a0,s2
   10f7e:	14b000ef          	jal	ra,118c8 <__mprotect>
   10f82:	cd61                	beqz	a0,1105a <__malloc_alloc_meta+0x1c0>
   10f84:	778020ef          	jal	ra,136fc <__errno_location>
   10f88:	4118                	lw	a4,0(a0)
   10f8a:	02600793          	li	a5,38
   10f8e:	0cf70663          	beq	a4,a5,1105a <__malloc_alloc_meta+0x1c0>
   10f92:	70e2                	ld	ra,56(sp)
   10f94:	7442                	ld	s0,48(sp)
   10f96:	74a2                	ld	s1,40(sp)
   10f98:	7902                	ld	s2,32(sp)
   10f9a:	6a42                	ld	s4,16(sp)
   10f9c:	854e                	mv	a0,s3
   10f9e:	69e2                	ld	s3,24(sp)
   10fa0:	6121                	addi	sp,sp,64
   10fa2:	8082                	ret
   10fa4:	0127b423          	sd	s2,8(a5)
   10fa8:	601c                	ld	a5,0(s0)
   10faa:	05243023          	sd	s2,64(s0)
   10fae:	0961                	addi	s2,s2,24
   10fb0:	fef93423          	sd	a5,-24(s2)
   10fb4:	06500793          	li	a5,101
   10fb8:	fef92c23          	sw	a5,-8(s2)
   10fbc:	f01c                	sd	a5,32(s0)
   10fbe:	01243c23          	sd	s2,24(s0)
   10fc2:	701c                	ld	a5,32(s0)
   10fc4:	01843983          	ld	s3,24(s0)
   10fc8:	17fd                	addi	a5,a5,-1
   10fca:	f01c                	sd	a5,32(s0)
   10fcc:	02898793          	addi	a5,s3,40
   10fd0:	ec1c                	sd	a5,24(s0)
   10fd2:	b73d                	j	10f00 <__malloc_alloc_meta+0x66>
   10fd4:	701c                	ld	a5,32(s0)
   10fd6:	f7f5                	bnez	a5,10fc2 <__malloc_alloc_meta+0x128>
   10fd8:	6785                	lui	a5,0x1
   10fda:	00f4f363          	bgeu	s1,a5,10fe0 <__malloc_alloc_meta+0x146>
   10fde:	6485                	lui	s1,0x1
   10fe0:	741c                	ld	a5,40(s0)
   10fe2:	4a05                	li	s4,1
   10fe4:	e78d                	bnez	a5,1100e <__malloc_alloc_meta+0x174>
   10fe6:	39843903          	ld	s2,920(s0)
   10fea:	57fd                	li	a5,-1
   10fec:	02f90163          	beq	s2,a5,1100e <__malloc_alloc_meta+0x174>
   10ff0:	f2090ae3          	beqz	s2,10f24 <__malloc_alloc_meta+0x8a>
   10ff4:	9926                	add	s2,s2,s1
   10ff6:	4781                	li	a5,0
   10ff8:	0d600893          	li	a7,214
   10ffc:	854a                	mv	a0,s2
   10ffe:	00000073          	ecall
   11002:	f4a903e3          	beq	s2,a0,10f48 <__malloc_alloc_meta+0xae>
   11006:	57fd                	li	a5,-1
   11008:	38f43c23          	sd	a5,920(s0)
   1100c:	4a05                	li	s4,1
   1100e:	741c                	ld	a5,40(s0)
   11010:	ef95                	bnez	a5,1104c <__malloc_alloc_meta+0x1b2>
   11012:	781c                	ld	a5,48(s0)
   11014:	4909                	li	s2,2
   11016:	577d                	li	a4,-1
   11018:	00f91933          	sll	s2,s2,a5
   1101c:	032485b3          	mul	a1,s1,s2
   11020:	4781                	li	a5,0
   11022:	02200693          	li	a3,34
   11026:	4601                	li	a2,0
   11028:	4501                	li	a0,0
   1102a:	021000ef          	jal	ra,1184a <__mmap>
   1102e:	57fd                	li	a5,-1
   11030:	f6f501e3          	beq	a0,a5,10f92 <__malloc_alloc_meta+0xf8>
   11034:	00c4d793          	srli	a5,s1,0xc
   11038:	197d                	addi	s2,s2,-1
   1103a:	02f90933          	mul	s2,s2,a5
   1103e:	781c                	ld	a5,48(s0)
   11040:	9526                	add	a0,a0,s1
   11042:	e428                	sd	a0,72(s0)
   11044:	0785                	addi	a5,a5,1
   11046:	f81c                	sd	a5,48(s0)
   11048:	03243423          	sd	s2,40(s0)
   1104c:	04843903          	ld	s2,72(s0)
   11050:	fff48793          	addi	a5,s1,-1 # fff <exit-0xf121>
   11054:	00f977b3          	and	a5,s2,a5
   11058:	df91                	beqz	a5,10f74 <__malloc_alloc_meta+0xda>
   1105a:	741c                	ld	a5,40(s0)
   1105c:	17fd                	addi	a5,a5,-1
   1105e:	f41c                	sd	a5,40(s0)
   11060:	6785                	lui	a5,0x1
   11062:	97ca                	add	a5,a5,s2
   11064:	e43c                	sd	a5,72(s0)
   11066:	603c                	ld	a5,64(s0)
   11068:	ff95                	bnez	a5,10fa4 <__malloc_alloc_meta+0x10a>
   1106a:	03243c23          	sd	s2,56(s0)
   1106e:	bf2d                	j	10fa8 <__malloc_alloc_meta+0x10e>

0000000000011070 <alloc_slot>:
   11070:	7119                	addi	sp,sp,-128
   11072:	ecce                	sd	s3,88(sp)
   11074:	00a50993          	addi	s3,a0,10
   11078:	e8d2                	sd	s4,80(sp)
   1107a:	00399713          	slli	a4,s3,0x3
   1107e:	a6018a13          	addi	s4,gp,-1440 # 18260 <__malloc_context>
   11082:	9752                	add	a4,a4,s4
   11084:	631c                	ld	a5,0(a4)
   11086:	f0ca                	sd	s2,96(sp)
   11088:	e0da                	sd	s6,64(sp)
   1108a:	fc86                	sd	ra,120(sp)
   1108c:	f8a2                	sd	s0,112(sp)
   1108e:	f4a6                	sd	s1,104(sp)
   11090:	e4d6                	sd	s5,72(sp)
   11092:	fc5e                	sd	s7,56(sp)
   11094:	f862                	sd	s8,48(sp)
   11096:	f466                	sd	s9,40(sp)
   11098:	f06a                	sd	s10,32(sp)
   1109a:	ec6e                	sd	s11,24(sp)
   1109c:	892a                	mv	s2,a0
   1109e:	8b2e                	mv	s6,a1
   110a0:	cb9d                	beqz	a5,110d6 <alloc_slot+0x66>
   110a2:	4f94                	lw	a3,24(a5)
   110a4:	2e069363          	bnez	a3,1138a <alloc_slot+0x31a>
   110a8:	4fd0                	lw	a2,28(a5)
   110aa:	6794                	ld	a3,8(a5)
   110ac:	1c061263          	bnez	a2,11270 <alloc_slot+0x200>
   110b0:	1ad78d63          	beq	a5,a3,1126a <alloc_slot+0x1fa>
   110b4:	6390                	ld	a2,0(a5)
   110b6:	e614                	sd	a3,8(a2)
   110b8:	e290                	sd	a2,0(a3)
   110ba:	6310                	ld	a2,0(a4)
   110bc:	00c79363          	bne	a5,a2,110c2 <alloc_slot+0x52>
   110c0:	e314                	sd	a3,0(a4)
   110c2:	0007b023          	sd	zero,0(a5) # 1000 <exit-0xf120>
   110c6:	0007b423          	sd	zero,8(a5)
   110ca:	00399793          	slli	a5,s3,0x3
   110ce:	97d2                	add	a5,a5,s4
   110d0:	639c                	ld	a5,0(a5)
   110d2:	1a079163          	bnez	a5,11274 <alloc_slot+0x204>
   110d6:	00005c97          	auipc	s9,0x5
   110da:	bdac8c93          	addi	s9,s9,-1062 # 15cb0 <__malloc_size_classes>
   110de:	00191793          	slli	a5,s2,0x1
   110e2:	97e6                	add	a5,a5,s9
   110e4:	0007dc03          	lhu	s8,0(a5)
   110e8:	db3ff0ef          	jal	ra,10e9a <__malloc_alloc_meta>
   110ec:	84aa                	mv	s1,a0
   110ee:	004c1c1b          	slliw	s8,s8,0x4
   110f2:	557d                	li	a0,-1
   110f4:	2c048663          	beqz	s1,113c0 <alloc_slot+0x350>
   110f8:	03a90b93          	addi	s7,s2,58
   110fc:	003b9793          	slli	a5,s7,0x3
   11100:	97d2                	add	a5,a5,s4
   11102:	0007bd83          	ld	s11,0(a5)
   11106:	47a1                	li	a5,8
   11108:	9f81bd03          	ld	s10,-1544(gp) # 181f8 <__libc+0x30>
   1110c:	2d27c963          	blt	a5,s2,113de <alloc_slot+0x36e>
   11110:	468d                	li	a3,3
   11112:	02d906b3          	mul	a3,s2,a3
   11116:	00005717          	auipc	a4,0x5
   1111a:	c2270713          	addi	a4,a4,-990 # 15d38 <small_cnt_tab>
   1111e:	4781                	li	a5,0
   11120:	96ba                	add	a3,a3,a4
   11122:	0006c603          	lbu	a2,0(a3)
   11126:	0026161b          	slliw	a2,a2,0x2
   1112a:	00cdf963          	bgeu	s11,a2,1113c <alloc_slot+0xcc>
   1112e:	0016c783          	lbu	a5,1(a3)
   11132:	0027979b          	slliw	a5,a5,0x2
   11136:	00fdb7b3          	sltu	a5,s11,a5
   1113a:	0785                	addi	a5,a5,1
   1113c:	468d                	li	a3,3
   1113e:	02d906b3          	mul	a3,s2,a3
   11142:	9736                	add	a4,a4,a3
   11144:	973e                	add	a4,a4,a5
   11146:	00074403          	lbu	s0,0(a4)
   1114a:	4705                	li	a4,1
   1114c:	001d5793          	srli	a5,s10,0x1
   11150:	00e41763          	bne	s0,a4,1115e <alloc_slot+0xee>
   11154:	010c0713          	addi	a4,s8,16
   11158:	00e7e363          	bltu	a5,a4,1115e <alloc_slot+0xee>
   1115c:	4409                	li	s0,2
   1115e:	03840ab3          	mul	s5,s0,s8
   11162:	010a8713          	addi	a4,s5,16
   11166:	38e7f663          	bgeu	a5,a4,114f2 <alloc_slot+0x482>
   1116a:	ff99079b          	addiw	a5,s2,-7
   1116e:	477d                	li	a4,31
   11170:	4c81                	li	s9,0
   11172:	02f76a63          	bltu	a4,a5,111a6 <alloc_slot+0x136>
   11176:	97d2                	add	a5,a5,s4
   11178:	3707c703          	lbu	a4,880(a5)
   1117c:	3507c683          	lbu	a3,848(a5)
   11180:	06300c93          	li	s9,99
   11184:	00ecbcb3          	sltu	s9,s9,a4
   11188:	8636                	mv	a2,a3
   1118a:	ce91                	beqz	a3,111a6 <alloc_slot+0x136>
   1118c:	390a4683          	lbu	a3,912(s4)
   11190:	9e91                	subw	a3,a3,a2
   11192:	4625                	li	a2,9
   11194:	00d64963          	blt	a2,a3,111a6 <alloc_slot+0x136>
   11198:	06200693          	li	a3,98
   1119c:	26e6ec63          	bltu	a3,a4,11414 <alloc_slot+0x3a4>
   111a0:	2705                	addiw	a4,a4,1
   111a2:	36e78823          	sb	a4,880(a5)
   111a6:	cafff0ef          	jal	ra,10e54 <step_seq>
   111aa:	00197793          	andi	a5,s2,1
   111ae:	ef81                	bnez	a5,111c6 <alloc_slot+0x156>
   111b0:	47fd                	li	a5,31
   111b2:	0127ca63          	blt	a5,s2,111c6 <alloc_slot+0x156>
   111b6:	0019079b          	addiw	a5,s2,1
   111ba:	03a78793          	addi	a5,a5,58
   111be:	078e                	slli	a5,a5,0x3
   111c0:	97d2                	add	a5,a5,s4
   111c2:	639c                	ld	a5,0(a5)
   111c4:	9dbe                	add	s11,s11,a5
   111c6:	0024179b          	slliw	a5,s0,0x2
   111ca:	00fdfd63          	bgeu	s11,a5,111e4 <alloc_slot+0x174>
   111ce:	000c9b63          	bnez	s9,111e4 <alloc_slot+0x174>
   111d2:	00397793          	andi	a5,s2,3
   111d6:	4705                	li	a4,1
   111d8:	24e79163          	bne	a5,a4,1141a <alloc_slot+0x3aa>
   111dc:	003d1793          	slli	a5,s10,0x3
   111e0:	2757e263          	bltu	a5,s5,11444 <alloc_slot+0x3d4>
   111e4:	038407b3          	mul	a5,s0,s8
   111e8:	5ac1                	li	s5,-16
   111ea:	fffd0713          	addi	a4,s10,-1
   111ee:	40fa8ab3          	sub	s5,s5,a5
   111f2:	01078693          	addi	a3,a5,16
   111f6:	00eafab3          	and	s5,s5,a4
   111fa:	9ab6                	add	s5,s5,a3
   111fc:	020c9a63          	bnez	s9,11230 <alloc_slot+0x1c0>
   11200:	479d                	li	a5,7
   11202:	0287c763          	blt	a5,s0,11230 <alloc_slot+0x1c0>
   11206:	57b1                	li	a5,-20
   11208:	416787b3          	sub	a5,a5,s6
   1120c:	8ff9                	and	a5,a5,a4
   1120e:	014b0693          	addi	a3,s6,20
   11212:	97b6                	add	a5,a5,a3
   11214:	010c0713          	addi	a4,s8,16
   11218:	00e7ea63          	bltu	a5,a4,1122c <alloc_slot+0x1bc>
   1121c:	002d1713          	slli	a4,s10,0x2
   11220:	00e7e863          	bltu	a5,a4,11230 <alloc_slot+0x1c0>
   11224:	00141713          	slli	a4,s0,0x1
   11228:	00edf463          	bgeu	s11,a4,11230 <alloc_slot+0x1c0>
   1122c:	8abe                	mv	s5,a5
   1122e:	4405                	li	s0,1
   11230:	4781                	li	a5,0
   11232:	577d                	li	a4,-1
   11234:	02200693          	li	a3,34
   11238:	460d                	li	a2,3
   1123a:	85d6                	mv	a1,s5
   1123c:	4501                	li	a0,0
   1123e:	60c000ef          	jal	ra,1184a <__mmap>
   11242:	57fd                	li	a5,-1
   11244:	20f51263          	bne	a0,a5,11448 <alloc_slot+0x3d8>
   11248:	a7018513          	addi	a0,gp,-1424 # 18270 <__malloc_context+0x10>
   1124c:	0004b023          	sd	zero,0(s1)
   11250:	0004b423          	sd	zero,8(s1)
   11254:	0004b823          	sd	zero,16(s1)
   11258:	0004bc23          	sd	zero,24(s1)
   1125c:	0204b023          	sd	zero,32(s1)
   11260:	85a6                	mv	a1,s1
   11262:	a09ff0ef          	jal	ra,10c6a <queue>
   11266:	557d                	li	a0,-1
   11268:	aaa1                	j	113c0 <alloc_slot+0x350>
   1126a:	00073023          	sd	zero,0(a4)
   1126e:	bd91                	j	110c2 <alloc_slot+0x52>
   11270:	e314                	sd	a3,0(a4)
   11272:	87b6                	mv	a5,a3
   11274:	7390                	ld	a2,32(a5)
   11276:	4709                	li	a4,2
   11278:	4fd4                	lw	a3,28(a5)
   1127a:	00c7173b          	sllw	a4,a4,a2
   1127e:	377d                	addiw	a4,a4,-1
   11280:	00d71b63          	bne	a4,a3,11296 <alloc_slot+0x226>
   11284:	02067613          	andi	a2,a2,32
   11288:	c619                	beqz	a2,11296 <alloc_slot+0x226>
   1128a:	679c                	ld	a5,8(a5)
   1128c:	00399713          	slli	a4,s3,0x3
   11290:	9752                	add	a4,a4,s4
   11292:	4fd4                	lw	a3,28(a5)
   11294:	e31c                	sd	a5,0(a4)
   11296:	6b8c                	ld	a1,16(a5)
   11298:	4609                	li	a2,2
   1129a:	6588                	ld	a0,8(a1)
   1129c:	00a6163b          	sllw	a2,a2,a0
   112a0:	367d                	addiw	a2,a2,-1
   112a2:	8ef1                	and	a3,a3,a2
   112a4:	2681                	sext.w	a3,a3
   112a6:	01f57713          	andi	a4,a0,31
   112aa:	ea89                	bnez	a3,112bc <alloc_slot+0x24c>
   112ac:	6794                	ld	a3,8(a5)
   112ae:	00d78c63          	beq	a5,a3,112c6 <alloc_slot+0x256>
   112b2:	00399793          	slli	a5,s3,0x3
   112b6:	97d2                	add	a5,a5,s4
   112b8:	e394                	sd	a3,0(a5)
   112ba:	87b6                	mv	a5,a3
   112bc:	4f98                	lw	a4,24(a5)
   112be:	c725                	beqz	a4,11326 <alloc_slot+0x2b6>
   112c0:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   112c4:	9002                	ebreak
   112c6:	0027061b          	addiw	a2,a4,2
   112ca:	7298                	ld	a4,32(a3)
   112cc:	00005517          	auipc	a0,0x5
   112d0:	9e450513          	addi	a0,a0,-1564 # 15cb0 <__malloc_size_classes>
   112d4:	00575813          	srli	a6,a4,0x5
   112d8:	07e87813          	andi	a6,a6,126
   112dc:	9542                	add	a0,a0,a6
   112de:	00055503          	lhu	a0,0(a0)
   112e2:	6805                	lui	a6,0x1
   112e4:	0045131b          	slliw	t1,a0,0x4
   112e8:	026607bb          	mulw	a5,a2,t1
   112ec:	27c1                	addiw	a5,a5,16
   112ee:	00f308bb          	addw	a7,t1,a5
   112f2:	fff8851b          	addiw	a0,a7,-1
   112f6:	8fa9                	xor	a5,a5,a0
   112f8:	2781                	sext.w	a5,a5
   112fa:	0307c363          	blt	a5,a6,11320 <alloc_slot+0x2b0>
   112fe:	01f77793          	andi	a5,a4,31
   11302:	0017871b          	addiw	a4,a5,1
   11306:	87ba                	mv	a5,a4
   11308:	00e65363          	bge	a2,a4,1130e <alloc_slot+0x29e>
   1130c:	87b2                	mv	a5,a2
   1130e:	0085c703          	lbu	a4,8(a1)
   11312:	37fd                	addiw	a5,a5,-1
   11314:	8bfd                	andi	a5,a5,31
   11316:	9b01                	andi	a4,a4,-32
   11318:	8fd9                	or	a5,a5,a4
   1131a:	00f58423          	sb	a5,8(a1)
   1131e:	bf71                	j	112ba <alloc_slot+0x24a>
   11320:	2605                	addiw	a2,a2,1
   11322:	87c6                	mv	a5,a7
   11324:	b7e9                	j	112ee <alloc_slot+0x27e>
   11326:	6b98                	ld	a4,16(a5)
   11328:	01c78813          	addi	a6,a5,28
   1132c:	6714                	ld	a3,8(a4)
   1132e:	4709                	li	a4,2
   11330:	00d7173b          	sllw	a4,a4,a3
   11334:	fff7069b          	addiw	a3,a4,-1
   11338:	40e0063b          	negw	a2,a4
   1133c:	4fd8                	lw	a4,28(a5)
   1133e:	0007051b          	sext.w	a0,a4
   11342:	88ba                	mv	a7,a4
   11344:	8f71                	and	a4,a4,a2
   11346:	2701                	sext.w	a4,a4
   11348:	160825af          	lr.w.aqrl	a1,(a6)
   1134c:	00a59663          	bne	a1,a0,11358 <alloc_slot+0x2e8>
   11350:	1ee8232f          	sc.w.aqrl	t1,a4,(a6)
   11354:	fe031ae3          	bnez	t1,11348 <alloc_slot+0x2d8>
   11358:	0005871b          	sext.w	a4,a1
   1135c:	fee510e3          	bne	a0,a4,1133c <alloc_slot+0x2cc>
   11360:	0116f733          	and	a4,a3,a7
   11364:	0007069b          	sext.w	a3,a4
   11368:	cf94                	sw	a3,24(a5)
   1136a:	dab9                	beqz	a3,112c0 <alloc_slot+0x250>
   1136c:	7398                	ld	a4,32(a5)
   1136e:	467d                	li	a2,31
   11370:	8319                	srli	a4,a4,0x6
   11372:	03f77713          	andi	a4,a4,63
   11376:	3765                	addiw	a4,a4,-7
   11378:	00e66963          	bltu	a2,a4,1138a <alloc_slot+0x31a>
   1137c:	9752                	add	a4,a4,s4
   1137e:	37074603          	lbu	a2,880(a4)
   11382:	c601                	beqz	a2,1138a <alloc_slot+0x31a>
   11384:	367d                	addiw	a2,a2,-1
   11386:	36c70823          	sb	a2,880(a4)
   1138a:	40d0063b          	negw	a2,a3
   1138e:	8e75                	and	a2,a2,a3
   11390:	9e91                	subw	a3,a3,a2
   11392:	0006071b          	sext.w	a4,a2
   11396:	cf94                	sw	a3,24(a5)
   11398:	d2070fe3          	beqz	a4,110d6 <alloc_slot+0x66>
   1139c:	40e007bb          	negw	a5,a4
   113a0:	8f7d                	and	a4,a4,a5
   113a2:	076be7b7          	lui	a5,0x76be
   113a6:	6297879b          	addiw	a5,a5,1577
   113aa:	02f7073b          	mulw	a4,a4,a5
   113ae:	00005797          	auipc	a5,0x5
   113b2:	96278793          	addi	a5,a5,-1694 # 15d10 <debruijn32.0>
   113b6:	01b7571b          	srliw	a4,a4,0x1b
   113ba:	97ba                	add	a5,a5,a4
   113bc:	0007c503          	lbu	a0,0(a5)
   113c0:	70e6                	ld	ra,120(sp)
   113c2:	7446                	ld	s0,112(sp)
   113c4:	74a6                	ld	s1,104(sp)
   113c6:	7906                	ld	s2,96(sp)
   113c8:	69e6                	ld	s3,88(sp)
   113ca:	6a46                	ld	s4,80(sp)
   113cc:	6aa6                	ld	s5,72(sp)
   113ce:	6b06                	ld	s6,64(sp)
   113d0:	7be2                	ld	s7,56(sp)
   113d2:	7c42                	ld	s8,48(sp)
   113d4:	7ca2                	ld	s9,40(sp)
   113d6:	7d02                	ld	s10,32(sp)
   113d8:	6de2                	ld	s11,24(sp)
   113da:	6109                	addi	sp,sp,128
   113dc:	8082                	ret
   113de:	00397713          	andi	a4,s2,3
   113e2:	00005797          	auipc	a5,0x5
   113e6:	94e78793          	addi	a5,a5,-1714 # 15d30 <med_cnt_tab>
   113ea:	97ba                	add	a5,a5,a4
   113ec:	0007c403          	lbu	s0,0(a5)
   113f0:	00147793          	andi	a5,s0,1
   113f4:	e789                	bnez	a5,113fe <alloc_slot+0x38e>
   113f6:	0024179b          	slliw	a5,s0,0x2
   113fa:	00fde563          	bltu	s11,a5,11404 <alloc_slot+0x394>
   113fe:	001007b7          	lui	a5,0x100
   11402:	a021                	j	1140a <alloc_slot+0x39a>
   11404:	8405                	srai	s0,s0,0x1
   11406:	b7ed                	j	113f0 <alloc_slot+0x380>
   11408:	8405                	srai	s0,s0,0x1
   1140a:	03840733          	mul	a4,s0,s8
   1140e:	fef77de3          	bgeu	a4,a5,11408 <alloc_slot+0x398>
   11412:	bb25                	j	1114a <alloc_slot+0xda>
   11414:	f9600713          	li	a4,-106
   11418:	b369                	j	111a2 <alloc_slot+0x132>
   1141a:	4709                	li	a4,2
   1141c:	00e79863          	bne	a5,a4,1142c <alloc_slot+0x3bc>
   11420:	002d1793          	slli	a5,s10,0x2
   11424:	dd57f0e3          	bgeu	a5,s5,111e4 <alloc_slot+0x174>
   11428:	440d                	li	s0,3
   1142a:	bb6d                	j	111e4 <alloc_slot+0x174>
   1142c:	da079ce3          	bnez	a5,111e4 <alloc_slot+0x174>
   11430:	003d1793          	slli	a5,s10,0x3
   11434:	ff57eae3          	bltu	a5,s5,11428 <alloc_slot+0x3b8>
   11438:	001d1793          	slli	a5,s10,0x1
   1143c:	db57f4e3          	bgeu	a5,s5,111e4 <alloc_slot+0x174>
   11440:	4415                	li	s0,5
   11442:	b34d                	j	111e4 <alloc_slot+0x174>
   11444:	4409                	li	s0,2
   11446:	bb79                	j	111e4 <alloc_slot+0x174>
   11448:	6785                	lui	a5,0x1
   1144a:	fff78693          	addi	a3,a5,-1 # fff <exit-0xf121>
   1144e:	17c1                	addi	a5,a5,-16
   11450:	0387d7b3          	divu	a5,a5,s8
   11454:	7098                	ld	a4,32(s1)
   11456:	00cada93          	srli	s5,s5,0xc
   1145a:	0ab2                	slli	s5,s5,0xc
   1145c:	8f75                	and	a4,a4,a3
   1145e:	01576733          	or	a4,a4,s5
   11462:	f098                	sd	a4,32(s1)
   11464:	00ca2703          	lw	a4,12(s4)
   11468:	2705                	addiw	a4,a4,1
   1146a:	00ea2623          	sw	a4,12(s4)
   1146e:	37fd                	addiw	a5,a5,-1
   11470:	0087c463          	blt	a5,s0,11478 <alloc_slot+0x408>
   11474:	fff4079b          	addiw	a5,s0,-1
   11478:	873e                	mv	a4,a5
   1147a:	0007d363          	bgez	a5,11480 <alloc_slot+0x410>
   1147e:	4701                	li	a4,0
   11480:	0007079b          	sext.w	a5,a4
   11484:	0b8e                	slli	s7,s7,0x3
   11486:	9bd2                	add	s7,s7,s4
   11488:	000bb703          	ld	a4,0(s7)
   1148c:	03f97913          	andi	s2,s2,63
   11490:	091a                	slli	s2,s2,0x6
   11492:	9722                	add	a4,a4,s0
   11494:	00ebb023          	sd	a4,0(s7)
   11498:	4709                	li	a4,2
   1149a:	00f716bb          	sllw	a3,a4,a5
   1149e:	36fd                	addiw	a3,a3,-1
   114a0:	cc94                	sw	a3,24(s1)
   114a2:	4c94                	lw	a3,24(s1)
   114a4:	347d                	addiw	s0,s0,-1
   114a6:	0087173b          	sllw	a4,a4,s0
   114aa:	9f15                	subw	a4,a4,a3
   114ac:	377d                	addiw	a4,a4,-1
   114ae:	ccd8                	sw	a4,28(s1)
   114b0:	00854703          	lbu	a4,8(a0)
   114b4:	8bfd                	andi	a5,a5,31
   114b6:	e888                	sd	a0,16(s1)
   114b8:	9b01                	andi	a4,a4,-32
   114ba:	8fd9                	or	a5,a5,a4
   114bc:	00f50423          	sb	a5,8(a0)
   114c0:	0204d783          	lhu	a5,32(s1)
   114c4:	887d                	andi	s0,s0,31
   114c6:	777d                	lui	a4,0xfffff
   114c8:	02046413          	ori	s0,s0,32
   114cc:	8ff9                	and	a5,a5,a4
   114ce:	00896933          	or	s2,s2,s0
   114d2:	00f96933          	or	s2,s2,a5
   114d6:	4c9c                	lw	a5,24(s1)
   114d8:	e104                	sd	s1,0(a0)
   114da:	00399513          	slli	a0,s3,0x3
   114de:	37fd                	addiw	a5,a5,-1
   114e0:	9552                	add	a0,a0,s4
   114e2:	03249023          	sh	s2,32(s1)
   114e6:	cc9c                	sw	a5,24(s1)
   114e8:	85a6                	mv	a1,s1
   114ea:	f80ff0ef          	jal	ra,10c6a <queue>
   114ee:	4501                	li	a0,0
   114f0:	bdc1                	j	113c0 <alloc_slot+0x350>
   114f2:	00ca8593          	addi	a1,s5,12
   114f6:	852e                	mv	a0,a1
   114f8:	e42e                	sd	a1,8(sp)
   114fa:	8abff0ef          	jal	ra,10da4 <size_to_class>
   114fe:	65a2                	ld	a1,8(sp)
   11500:	8aaa                	mv	s5,a0
   11502:	b6fff0ef          	jal	ra,11070 <alloc_slot>
   11506:	85aa                	mv	a1,a0
   11508:	d40540e3          	bltz	a0,11248 <alloc_slot+0x1d8>
   1150c:	001a9793          	slli	a5,s5,0x1
   11510:	9cbe                	add	s9,s9,a5
   11512:	0aa9                	addi	s5,s5,10
   11514:	000cd603          	lhu	a2,0(s9)
   11518:	0a8e                	slli	s5,s5,0x3
   1151a:	9ad2                	add	s5,s5,s4
   1151c:	00ca2683          	lw	a3,12(s4)
   11520:	000ab503          	ld	a0,0(s5)
   11524:	0046161b          	slliw	a2,a2,0x4
   11528:	3671                	addiw	a2,a2,-4
   1152a:	f98ff0ef          	jal	ra,10cc2 <enframe>
   1152e:	709c                	ld	a5,32(s1)
   11530:	00c50713          	addi	a4,a0,12
   11534:	17d2                	slli	a5,a5,0x34
   11536:	93d1                	srli	a5,a5,0x34
   11538:	f09c                	sd	a5,32(s1)
   1153a:	ffd54783          	lbu	a5,-3(a0)
   1153e:	8bfd                	andi	a5,a5,31
   11540:	fc07e793          	ori	a5,a5,-64
   11544:	fef50ea3          	sb	a5,-3(a0)
   11548:	4781                	li	a5,0
   1154a:	00070023          	sb	zero,0(a4) # fffffffffffff000 <__BSS_END__+0xfffffffffffe6448>
   1154e:	2785                	addiw	a5,a5,1
   11550:	9762                	add	a4,a4,s8
   11552:	fef45ce3          	bge	s0,a5,1154a <alloc_slot+0x4da>
   11556:	fff4079b          	addiw	a5,s0,-1
   1155a:	b72d                	j	11484 <alloc_slot+0x414>

000000000001155c <__libc_malloc_impl>:
   1155c:	77f9                	lui	a5,0xffffe
   1155e:	7139                	addi	sp,sp,-64
   11560:	17f5                	addi	a5,a5,-3
   11562:	fc06                	sd	ra,56(sp)
   11564:	f822                	sd	s0,48(sp)
   11566:	f426                	sd	s1,40(sp)
   11568:	f04a                	sd	s2,32(sp)
   1156a:	ec4e                	sd	s3,24(sp)
   1156c:	8385                	srli	a5,a5,0x1
   1156e:	0ca7e163          	bltu	a5,a0,11630 <__libc_malloc_impl+0xd4>
   11572:	000207b7          	lui	a5,0x20
   11576:	17ad                	addi	a5,a5,-21
   11578:	892a                	mv	s2,a0
   1157a:	0ca7e763          	bltu	a5,a0,11648 <__libc_malloc_impl+0xec>
   1157e:	827ff0ef          	jal	ra,10da4 <size_to_class>
   11582:	84aa                	mv	s1,a0
   11584:	8c1ff0ef          	jal	ra,10e44 <rdlock>
   11588:	00a48793          	addi	a5,s1,10
   1158c:	a6018993          	addi	s3,gp,-1440 # 18260 <__malloc_context>
   11590:	078e                	slli	a5,a5,0x3
   11592:	97ce                	add	a5,a5,s3
   11594:	6380                	ld	s0,0(a5)
   11596:	e02d                	bnez	s0,115f8 <__libc_malloc_impl+0x9c>
   11598:	ffc4879b          	addiw	a5,s1,-4
   1159c:	46ed                	li	a3,27
   1159e:	4701                	li	a4,0
   115a0:	04f6ed63          	bltu	a3,a5,115fa <__libc_malloc_impl+0x9e>
   115a4:	4799                	li	a5,6
   115a6:	04f48a63          	beq	s1,a5,115fa <__libc_malloc_impl+0x9e>
   115aa:	0014f793          	andi	a5,s1,1
   115ae:	e7b1                	bnez	a5,115fa <__libc_malloc_impl+0x9e>
   115b0:	03a48793          	addi	a5,s1,58
   115b4:	078e                	slli	a5,a5,0x3
   115b6:	97ce                	add	a5,a5,s3
   115b8:	639c                	ld	a5,0(a5)
   115ba:	e3a1                	bnez	a5,115fa <__libc_malloc_impl+0x9e>
   115bc:	0014e793          	ori	a5,s1,1
   115c0:	2781                	sext.w	a5,a5
   115c2:	03a78713          	addi	a4,a5,58 # 2003a <__BSS_END__+0x7482>
   115c6:	070e                	slli	a4,a4,0x3
   115c8:	974e                	add	a4,a4,s3
   115ca:	6314                	ld	a3,0(a4)
   115cc:	00a78713          	addi	a4,a5,10
   115d0:	070e                	slli	a4,a4,0x3
   115d2:	974e                	add	a4,a4,s3
   115d4:	6318                	ld	a4,0(a4)
   115d6:	c709                	beqz	a4,115e0 <__libc_malloc_impl+0x84>
   115d8:	4f10                	lw	a2,24(a4)
   115da:	e601                	bnez	a2,115e2 <__libc_malloc_impl+0x86>
   115dc:	4f58                	lw	a4,28(a4)
   115de:	e311                	bnez	a4,115e2 <__libc_malloc_impl+0x86>
   115e0:	068d                	addi	a3,a3,3
   115e2:	4731                	li	a4,12
   115e4:	00d76363          	bltu	a4,a3,115ea <__libc_malloc_impl+0x8e>
   115e8:	84be                	mv	s1,a5
   115ea:	00a48793          	addi	a5,s1,10
   115ee:	078e                	slli	a5,a5,0x3
   115f0:	97ce                	add	a5,a5,s3
   115f2:	6380                	ld	s0,0(a5)
   115f4:	4701                	li	a4,0
   115f6:	c011                	beqz	s0,115fa <__libc_malloc_impl+0x9e>
   115f8:	4c18                	lw	a4,24(s0)
   115fa:	40e007bb          	negw	a5,a4
   115fe:	8ff9                	and	a5,a5,a4
   11600:	2781                	sext.w	a5,a5
   11602:	0c078c63          	beqz	a5,116da <__libc_malloc_impl+0x17e>
   11606:	9f1d                	subw	a4,a4,a5
   11608:	cc18                	sw	a4,24(s0)
   1160a:	40f0073b          	negw	a4,a5
   1160e:	8ff9                	and	a5,a5,a4
   11610:	076be737          	lui	a4,0x76be
   11614:	6297071b          	addiw	a4,a4,1577
   11618:	02e787bb          	mulw	a5,a5,a4
   1161c:	00004717          	auipc	a4,0x4
   11620:	6f470713          	addi	a4,a4,1780 # 15d10 <debruijn32.0>
   11624:	01b7d79b          	srliw	a5,a5,0x1b
   11628:	97ba                	add	a5,a5,a4
   1162a:	0007c583          	lbu	a1,0(a5)
   1162e:	a051                	j	116b2 <__libc_malloc_impl+0x156>
   11630:	0cc020ef          	jal	ra,136fc <__errno_location>
   11634:	47b1                	li	a5,12
   11636:	c11c                	sw	a5,0(a0)
   11638:	70e2                	ld	ra,56(sp)
   1163a:	7442                	ld	s0,48(sp)
   1163c:	74a2                	ld	s1,40(sp)
   1163e:	7902                	ld	s2,32(sp)
   11640:	69e2                	ld	s3,24(sp)
   11642:	4501                	li	a0,0
   11644:	6121                	addi	sp,sp,64
   11646:	8082                	ret
   11648:	01450993          	addi	s3,a0,20
   1164c:	4781                	li	a5,0
   1164e:	577d                	li	a4,-1
   11650:	02200693          	li	a3,34
   11654:	460d                	li	a2,3
   11656:	85ce                	mv	a1,s3
   11658:	4501                	li	a0,0
   1165a:	1f0000ef          	jal	ra,1184a <__mmap>
   1165e:	57fd                	li	a5,-1
   11660:	84aa                	mv	s1,a0
   11662:	fcf50be3          	beq	a0,a5,11638 <__libc_malloc_impl+0xdc>
   11666:	fdeff0ef          	jal	ra,10e44 <rdlock>
   1166a:	feaff0ef          	jal	ra,10e54 <step_seq>
   1166e:	82dff0ef          	jal	ra,10e9a <__malloc_alloc_meta>
   11672:	842a                	mv	s0,a0
   11674:	e911                	bnez	a0,11688 <__libc_malloc_impl+0x12c>
   11676:	e0018513          	addi	a0,gp,-512 # 18600 <__malloc_lock>
   1167a:	61f010ef          	jal	ra,13498 <__unlock>
   1167e:	85ce                	mv	a1,s3
   11680:	8526                	mv	a0,s1
   11682:	278000ef          	jal	ra,118fa <__munmap>
   11686:	bf4d                	j	11638 <__libc_malloc_impl+0xdc>
   11688:	6705                	lui	a4,0x1
   1168a:	01370793          	addi	a5,a4,19 # 1013 <exit-0xf10d>
   1168e:	97ca                	add	a5,a5,s2
   11690:	83b1                	srli	a5,a5,0xc
   11692:	1701                	addi	a4,a4,-32
   11694:	e904                	sd	s1,16(a0)
   11696:	07b2                	slli	a5,a5,0xc
   11698:	e088                	sd	a0,0(s1)
   1169a:	8fd9                	or	a5,a5,a4
   1169c:	a6018713          	addi	a4,gp,-1440 # 18260 <__malloc_context>
   116a0:	f11c                	sd	a5,32(a0)
   116a2:	475c                	lw	a5,12(a4)
   116a4:	00052e23          	sw	zero,28(a0)
   116a8:	00052c23          	sw	zero,24(a0)
   116ac:	2785                	addiw	a5,a5,1
   116ae:	c75c                	sw	a5,12(a4)
   116b0:	4581                	li	a1,0
   116b2:	a6c1a683          	lw	a3,-1428(gp) # 1826c <__malloc_context+0xc>
   116b6:	e0018513          	addi	a0,gp,-512 # 18600 <__malloc_lock>
   116ba:	e42e                	sd	a1,8(sp)
   116bc:	e036                	sd	a3,0(sp)
   116be:	5db010ef          	jal	ra,13498 <__unlock>
   116c2:	8522                	mv	a0,s0
   116c4:	7442                	ld	s0,48(sp)
   116c6:	6682                	ld	a3,0(sp)
   116c8:	65a2                	ld	a1,8(sp)
   116ca:	70e2                	ld	ra,56(sp)
   116cc:	74a2                	ld	s1,40(sp)
   116ce:	69e2                	ld	s3,24(sp)
   116d0:	864a                	mv	a2,s2
   116d2:	7902                	ld	s2,32(sp)
   116d4:	6121                	addi	sp,sp,64
   116d6:	decff06f          	j	10cc2 <enframe>
   116da:	85ca                	mv	a1,s2
   116dc:	8526                	mv	a0,s1
   116de:	993ff0ef          	jal	ra,11070 <alloc_slot>
   116e2:	85aa                	mv	a1,a0
   116e4:	00055763          	bgez	a0,116f2 <__libc_malloc_impl+0x196>
   116e8:	e0018513          	addi	a0,gp,-512 # 18600 <__malloc_lock>
   116ec:	5ad010ef          	jal	ra,13498 <__unlock>
   116f0:	b7a1                	j	11638 <__libc_malloc_impl+0xdc>
   116f2:	04a9                	addi	s1,s1,10
   116f4:	048e                	slli	s1,s1,0x3
   116f6:	99a6                	add	s3,s3,s1
   116f8:	0009b403          	ld	s0,0(s3)
   116fc:	bf5d                	j	116b2 <__libc_malloc_impl+0x156>

00000000000116fe <__malloc_allzerop>:
   116fe:	00f57793          	andi	a5,a0,15
   11702:	c781                	beqz	a5,1170a <__malloc_allzerop+0xc>
   11704:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11708:	9002                	ebreak
   1170a:	ffd54603          	lbu	a2,-3(a0)
   1170e:	ffc54783          	lbu	a5,-4(a0)
   11712:	ffe55703          	lhu	a4,-2(a0)
   11716:	01f67813          	andi	a6,a2,31
   1171a:	8a7d                	andi	a2,a2,31
   1171c:	cf89                	beqz	a5,11736 <__malloc_allzerop+0x38>
   1171e:	c701                	beqz	a4,11726 <__malloc_allzerop+0x28>
   11720:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11724:	9002                	ebreak
   11726:	ff852703          	lw	a4,-8(a0)
   1172a:	67c1                	lui	a5,0x10
   1172c:	00f75563          	bge	a4,a5,11736 <__malloc_allzerop+0x38>
   11730:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11734:	9002                	ebreak
   11736:	0047179b          	slliw	a5,a4,0x4
   1173a:	8d1d                	sub	a0,a0,a5
   1173c:	ff053683          	ld	a3,-16(a0)
   11740:	ff050793          	addi	a5,a0,-16
   11744:	6a8c                	ld	a1,16(a3)
   11746:	00b78563          	beq	a5,a1,11750 <__malloc_allzerop+0x52>
   1174a:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   1174e:	9002                	ebreak
   11750:	729c                	ld	a5,32(a3)
   11752:	01f7f593          	andi	a1,a5,31
   11756:	00c5d563          	bge	a1,a2,11760 <__malloc_allzerop+0x62>
   1175a:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   1175e:	9002                	ebreak
   11760:	4e8c                	lw	a1,24(a3)
   11762:	00c5d5bb          	srlw	a1,a1,a2
   11766:	8985                	andi	a1,a1,1
   11768:	c581                	beqz	a1,11770 <__malloc_allzerop+0x72>
   1176a:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   1176e:	9002                	ebreak
   11770:	4ecc                	lw	a1,28(a3)
   11772:	00c5d63b          	srlw	a2,a1,a2
   11776:	8a05                	andi	a2,a2,1
   11778:	c601                	beqz	a2,11780 <__malloc_allzerop+0x82>
   1177a:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   1177e:	9002                	ebreak
   11780:	767d                	lui	a2,0xfffff
   11782:	8e75                	and	a2,a2,a3
   11784:	620c                	ld	a1,0(a2)
   11786:	a601b603          	ld	a2,-1440(gp) # 18260 <__malloc_context>
   1178a:	00c58563          	beq	a1,a2,11794 <__malloc_allzerop+0x96>
   1178e:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11792:	9002                	ebreak
   11794:	1141                	addi	sp,sp,-16
   11796:	e022                	sd	s0,0(sp)
   11798:	0067d413          	srli	s0,a5,0x6
   1179c:	e406                	sd	ra,8(sp)
   1179e:	03f47413          	andi	s0,s0,63
   117a2:	02f00613          	li	a2,47
   117a6:	02866863          	bltu	a2,s0,117d6 <__malloc_allzerop+0xd8>
   117aa:	00141593          	slli	a1,s0,0x1
   117ae:	00004617          	auipc	a2,0x4
   117b2:	50260613          	addi	a2,a2,1282 # 15cb0 <__malloc_size_classes>
   117b6:	962e                	add	a2,a2,a1
   117b8:	00065603          	lhu	a2,0(a2)
   117bc:	02c8053b          	mulw	a0,a6,a2
   117c0:	00a75563          	bge	a4,a0,117ca <__malloc_allzerop+0xcc>
   117c4:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   117c8:	9002                	ebreak
   117ca:	9e29                	addw	a2,a2,a0
   117cc:	00c74f63          	blt	a4,a2,117ea <__malloc_allzerop+0xec>
   117d0:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   117d4:	9002                	ebreak
   117d6:	6605                	lui	a2,0x1
   117d8:	fc060613          	addi	a2,a2,-64 # fc0 <exit-0xf160>
   117dc:	00c7f5b3          	and	a1,a5,a2
   117e0:	00c58563          	beq	a1,a2,117ea <__malloc_allzerop+0xec>
   117e4:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   117e8:	9002                	ebreak
   117ea:	767d                	lui	a2,0xfffff
   117ec:	8e7d                	and	a2,a2,a5
   117ee:	ca09                	beqz	a2,11800 <__malloc_allzerop+0x102>
   117f0:	83b1                	srli	a5,a5,0xc
   117f2:	07a2                	slli	a5,a5,0x8
   117f4:	17fd                	addi	a5,a5,-1
   117f6:	00e7f563          	bgeu	a5,a4,11800 <__malloc_allzerop+0x102>
   117fa:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   117fe:	9002                	ebreak
   11800:	02f00793          	li	a5,47
   11804:	4505                	li	a0,1
   11806:	0287e163          	bltu	a5,s0,11828 <__malloc_allzerop+0x12a>
   1180a:	8536                	mv	a0,a3
   1180c:	c86ff0ef          	jal	ra,10c92 <get_stride>
   11810:	0406                	slli	s0,s0,0x1
   11812:	00004797          	auipc	a5,0x4
   11816:	49e78793          	addi	a5,a5,1182 # 15cb0 <__malloc_size_classes>
   1181a:	97a2                	add	a5,a5,s0
   1181c:	0007d783          	lhu	a5,0(a5)
   11820:	0047979b          	slliw	a5,a5,0x4
   11824:	00f53533          	sltu	a0,a0,a5
   11828:	60a2                	ld	ra,8(sp)
   1182a:	6402                	ld	s0,0(sp)
   1182c:	0141                	addi	sp,sp,16
   1182e:	8082                	ret

0000000000011830 <__madvise>:
   11830:	1141                	addi	sp,sp,-16
   11832:	e406                	sd	ra,8(sp)
   11834:	0e900893          	li	a7,233
   11838:	00000073          	ecall
   1183c:	70b010ef          	jal	ra,13746 <__syscall_ret>
   11840:	60a2                	ld	ra,8(sp)
   11842:	2501                	sext.w	a0,a0
   11844:	0141                	addi	sp,sp,16
   11846:	8082                	ret

0000000000011848 <__vm_wait>:
   11848:	8082                	ret

000000000001184a <__mmap>:
   1184a:	7139                	addi	sp,sp,-64
   1184c:	f822                	sd	s0,48(sp)
   1184e:	fc06                	sd	ra,56(sp)
   11850:	8436                	mv	s0,a3
   11852:	f426                	sd	s1,40(sp)
   11854:	03479693          	slli	a3,a5,0x34
   11858:	ca99                	beqz	a3,1186e <__mmap+0x24>
   1185a:	6a3010ef          	jal	ra,136fc <__errno_location>
   1185e:	47d9                	li	a5,22
   11860:	70e2                	ld	ra,56(sp)
   11862:	7442                	ld	s0,48(sp)
   11864:	c11c                	sw	a5,0(a0)
   11866:	74a2                	ld	s1,40(sp)
   11868:	557d                	li	a0,-1
   1186a:	6121                	addi	sp,sp,64
   1186c:	8082                	ret
   1186e:	56f5                	li	a3,-3
   11870:	8285                	srli	a3,a3,0x1
   11872:	00b6f663          	bgeu	a3,a1,1187e <__mmap+0x34>
   11876:	687010ef          	jal	ra,136fc <__errno_location>
   1187a:	47b1                	li	a5,12
   1187c:	b7d5                	j	11860 <__mmap+0x16>
   1187e:	01047693          	andi	a3,s0,16
   11882:	84aa                	mv	s1,a0
   11884:	ca99                	beqz	a3,1189a <__mmap+0x50>
   11886:	ec3e                	sd	a5,24(sp)
   11888:	e83a                	sd	a4,16(sp)
   1188a:	e432                	sd	a2,8(sp)
   1188c:	e02e                	sd	a1,0(sp)
   1188e:	fbbff0ef          	jal	ra,11848 <__vm_wait>
   11892:	67e2                	ld	a5,24(sp)
   11894:	6742                	ld	a4,16(sp)
   11896:	6622                	ld	a2,8(sp)
   11898:	6582                	ld	a1,0(sp)
   1189a:	0de00893          	li	a7,222
   1189e:	8526                	mv	a0,s1
   118a0:	86a2                	mv	a3,s0
   118a2:	00000073          	ecall
   118a6:	57fd                	li	a5,-1
   118a8:	00f51a63          	bne	a0,a5,118bc <__mmap+0x72>
   118ac:	e881                	bnez	s1,118bc <__mmap+0x72>
   118ae:	03047413          	andi	s0,s0,48
   118b2:	02000793          	li	a5,32
   118b6:	00f41363          	bne	s0,a5,118bc <__mmap+0x72>
   118ba:	5551                	li	a0,-12
   118bc:	7442                	ld	s0,48(sp)
   118be:	70e2                	ld	ra,56(sp)
   118c0:	74a2                	ld	s1,40(sp)
   118c2:	6121                	addi	sp,sp,64
   118c4:	6830106f          	j	13746 <__syscall_ret>

00000000000118c8 <__mprotect>:
   118c8:	9f81b703          	ld	a4,-1544(gp) # 181f8 <__libc+0x30>
   118cc:	40e006b3          	neg	a3,a4
   118d0:	177d                	addi	a4,a4,-1
   118d2:	87aa                	mv	a5,a0
   118d4:	972e                	add	a4,a4,a1
   118d6:	00e785b3          	add	a1,a5,a4
   118da:	1141                	addi	sp,sp,-16
   118dc:	8d75                	and	a0,a0,a3
   118de:	8df5                	and	a1,a1,a3
   118e0:	e406                	sd	ra,8(sp)
   118e2:	0e200893          	li	a7,226
   118e6:	8d89                	sub	a1,a1,a0
   118e8:	00000073          	ecall
   118ec:	65b010ef          	jal	ra,13746 <__syscall_ret>
   118f0:	60a2                	ld	ra,8(sp)
   118f2:	2501                	sext.w	a0,a0
   118f4:	0141                	addi	sp,sp,16
   118f6:	8082                	ret

00000000000118f8 <dummy>:
   118f8:	8082                	ret

00000000000118fa <__munmap>:
   118fa:	1101                	addi	sp,sp,-32
   118fc:	ec06                	sd	ra,24(sp)
   118fe:	e42a                	sd	a0,8(sp)
   11900:	e02e                	sd	a1,0(sp)
   11902:	f47ff0ef          	jal	ra,11848 <__vm_wait>
   11906:	6522                	ld	a0,8(sp)
   11908:	6582                	ld	a1,0(sp)
   1190a:	0d700893          	li	a7,215
   1190e:	00000073          	ecall
   11912:	635010ef          	jal	ra,13746 <__syscall_ret>
   11916:	60e2                	ld	ra,24(sp)
   11918:	2501                	sext.w	a0,a0
   1191a:	6105                	addi	sp,sp,32
   1191c:	8082                	ret

000000000001191e <printf>:
   1191e:	711d                	addi	sp,sp,-96
   11920:	f42e                	sd	a1,40(sp)
   11922:	f832                	sd	a2,48(sp)
   11924:	85aa                	mv	a1,a0
   11926:	1030                	addi	a2,sp,40
   11928:	00006517          	auipc	a0,0x6
   1192c:	6d850513          	addi	a0,a0,1752 # 18000 <__stdout_FILE>
   11930:	ec06                	sd	ra,24(sp)
   11932:	fc36                	sd	a3,56(sp)
   11934:	e0ba                	sd	a4,64(sp)
   11936:	e4be                	sd	a5,72(sp)
   11938:	e8c2                	sd	a6,80(sp)
   1193a:	ecc6                	sd	a7,88(sp)
   1193c:	e432                	sd	a2,8(sp)
   1193e:	438010ef          	jal	ra,12d76 <vfprintf>
   11942:	60e2                	ld	ra,24(sp)
   11944:	6125                	addi	sp,sp,96
   11946:	8082                	ret

0000000000011948 <pop_arg>:
   11948:	35dd                	addiw	a1,a1,-9
   1194a:	0005871b          	sext.w	a4,a1
   1194e:	47c5                	li	a5,17
   11950:	0ae7e263          	bltu	a5,a4,119f4 <pop_arg+0xac>
   11954:	02059793          	slli	a5,a1,0x20
   11958:	01e7d593          	srli	a1,a5,0x1e
   1195c:	00004797          	auipc	a5,0x4
   11960:	3f878793          	addi	a5,a5,1016 # 15d54 <small_cnt_tab+0x1c>
   11964:	95be                	add	a1,a1,a5
   11966:	4198                	lw	a4,0(a1)
   11968:	1141                	addi	sp,sp,-16
   1196a:	e022                	sd	s0,0(sp)
   1196c:	973e                	add	a4,a4,a5
   1196e:	e406                	sd	ra,8(sp)
   11970:	621c                	ld	a5,0(a2)
   11972:	842a                	mv	s0,a0
   11974:	8702                	jr	a4
   11976:	00878713          	addi	a4,a5,8
   1197a:	439c                	lw	a5,0(a5)
   1197c:	e218                	sd	a4,0(a2)
   1197e:	e01c                	sd	a5,0(s0)
   11980:	60a2                	ld	ra,8(sp)
   11982:	6402                	ld	s0,0(sp)
   11984:	0141                	addi	sp,sp,16
   11986:	8082                	ret
   11988:	00878713          	addi	a4,a5,8
   1198c:	e218                	sd	a4,0(a2)
   1198e:	0007e783          	lwu	a5,0(a5)
   11992:	b7f5                	j	1197e <pop_arg+0x36>
   11994:	00878713          	addi	a4,a5,8
   11998:	e218                	sd	a4,0(a2)
   1199a:	00079783          	lh	a5,0(a5)
   1199e:	b7c5                	j	1197e <pop_arg+0x36>
   119a0:	00878713          	addi	a4,a5,8
   119a4:	e218                	sd	a4,0(a2)
   119a6:	0007d783          	lhu	a5,0(a5)
   119aa:	bfd1                	j	1197e <pop_arg+0x36>
   119ac:	00878713          	addi	a4,a5,8
   119b0:	e218                	sd	a4,0(a2)
   119b2:	00078783          	lb	a5,0(a5)
   119b6:	b7e1                	j	1197e <pop_arg+0x36>
   119b8:	00878713          	addi	a4,a5,8
   119bc:	e218                	sd	a4,0(a2)
   119be:	0007c783          	lbu	a5,0(a5)
   119c2:	bf75                	j	1197e <pop_arg+0x36>
   119c4:	00878713          	addi	a4,a5,8
   119c8:	e218                	sd	a4,0(a2)
   119ca:	639c                	ld	a5,0(a5)
   119cc:	bf4d                	j	1197e <pop_arg+0x36>
   119ce:	2388                	fld	fa0,0(a5)
   119d0:	00878713          	addi	a4,a5,8
   119d4:	e218                	sd	a4,0(a2)
   119d6:	174040ef          	jal	ra,15b4a <__extenddftf2>
   119da:	e008                	sd	a0,0(s0)
   119dc:	e40c                	sd	a1,8(s0)
   119de:	b74d                	j	11980 <pop_arg+0x38>
   119e0:	07bd                	addi	a5,a5,15
   119e2:	9bc1                	andi	a5,a5,-16
   119e4:	01078713          	addi	a4,a5,16
   119e8:	e218                	sd	a4,0(a2)
   119ea:	6398                	ld	a4,0(a5)
   119ec:	679c                	ld	a5,8(a5)
   119ee:	e118                	sd	a4,0(a0)
   119f0:	e51c                	sd	a5,8(a0)
   119f2:	b779                	j	11980 <pop_arg+0x38>
   119f4:	8082                	ret

00000000000119f6 <fmt_u>:
   119f6:	87aa                	mv	a5,a0
   119f8:	46a9                	li	a3,10
   119fa:	852e                	mv	a0,a1
   119fc:	e391                	bnez	a5,11a00 <fmt_u+0xa>
   119fe:	8082                	ret
   11a00:	02d7f733          	remu	a4,a5,a3
   11a04:	157d                	addi	a0,a0,-1
   11a06:	0307071b          	addiw	a4,a4,48
   11a0a:	02d7d7b3          	divu	a5,a5,a3
   11a0e:	00e50023          	sb	a4,0(a0)
   11a12:	b7ed                	j	119fc <fmt_u+0x6>

0000000000011a14 <getint>:
   11a14:	0cccd637          	lui	a2,0xcccd
   11a18:	800005b7          	lui	a1,0x80000
   11a1c:	86aa                	mv	a3,a0
   11a1e:	4325                	li	t1,9
   11a20:	4501                	li	a0,0
   11a22:	ccc60613          	addi	a2,a2,-820 # ccccccc <__BSS_END__+0xccb4114>
   11a26:	5e59                	li	t3,-10
   11a28:	fff5c593          	not	a1,a1
   11a2c:	6298                	ld	a4,0(a3)
   11a2e:	00074783          	lbu	a5,0(a4)
   11a32:	fd07881b          	addiw	a6,a5,-48
   11a36:	87c2                	mv	a5,a6
   11a38:	01037363          	bgeu	t1,a6,11a3e <getint+0x2a>
   11a3c:	8082                	ret
   11a3e:	00a66e63          	bltu	a2,a0,11a5a <getint+0x46>
   11a42:	02ae08bb          	mulw	a7,t3,a0
   11a46:	557d                	li	a0,-1
   11a48:	00b88ebb          	addw	t4,a7,a1
   11a4c:	010ec463          	blt	t4,a6,11a54 <getint+0x40>
   11a50:	4117853b          	subw	a0,a5,a7
   11a54:	0705                	addi	a4,a4,1
   11a56:	e298                	sd	a4,0(a3)
   11a58:	bfd1                	j	11a2c <getint+0x18>
   11a5a:	557d                	li	a0,-1
   11a5c:	bfe5                	j	11a54 <getint+0x40>

0000000000011a5e <out>:
   11a5e:	87aa                	mv	a5,a0
   11a60:	4398                	lw	a4,0(a5)
   11a62:	852e                	mv	a0,a1
   11a64:	85b2                	mv	a1,a2
   11a66:	02077713          	andi	a4,a4,32
   11a6a:	e701                	bnez	a4,11a72 <out+0x14>
   11a6c:	863e                	mv	a2,a5
   11a6e:	7670106f          	j	139d4 <__fwritex>
   11a72:	8082                	ret

0000000000011a74 <pad>:
   11a74:	67c9                	lui	a5,0x12
   11a76:	8f7d                	and	a4,a4,a5
   11a78:	eb35                	bnez	a4,11aec <pad+0x78>
   11a7a:	06c6d963          	bge	a3,a2,11aec <pad+0x78>
   11a7e:	7169                	addi	sp,sp,-304
   11a80:	f222                	sd	s0,288(sp)
   11a82:	ee26                	sd	s1,280(sp)
   11a84:	ea4a                	sd	s2,272(sp)
   11a86:	40d604bb          	subw	s1,a2,a3
   11a8a:	f606                	sd	ra,296(sp)
   11a8c:	e64e                	sd	s3,264(sp)
   11a8e:	e252                	sd	s4,256(sp)
   11a90:	10000793          	li	a5,256
   11a94:	892a                	mv	s2,a0
   11a96:	8426                	mv	s0,s1
   11a98:	0004861b          	sext.w	a2,s1
   11a9c:	0097d463          	bge	a5,s1,11aa4 <pad+0x30>
   11aa0:	10000613          	li	a2,256
   11aa4:	898a                	mv	s3,sp
   11aa6:	854e                	mv	a0,s3
   11aa8:	029010ef          	jal	ra,132d0 <memset>
   11aac:	0ff00a13          	li	s4,255
   11ab0:	029a4563          	blt	s4,s1,11ada <pad+0x66>
   11ab4:	0084561b          	srliw	a2,s0,0x8
   11ab8:	f0000793          	li	a5,-256
   11abc:	02f6063b          	mulw	a2,a2,a5
   11ac0:	85ce                	mv	a1,s3
   11ac2:	854a                	mv	a0,s2
   11ac4:	9e21                	addw	a2,a2,s0
   11ac6:	f99ff0ef          	jal	ra,11a5e <out>
   11aca:	70b2                	ld	ra,296(sp)
   11acc:	7412                	ld	s0,288(sp)
   11ace:	64f2                	ld	s1,280(sp)
   11ad0:	6952                	ld	s2,272(sp)
   11ad2:	69b2                	ld	s3,264(sp)
   11ad4:	6a12                	ld	s4,256(sp)
   11ad6:	6155                	addi	sp,sp,304
   11ad8:	8082                	ret
   11ada:	10000613          	li	a2,256
   11ade:	85ce                	mv	a1,s3
   11ae0:	854a                	mv	a0,s2
   11ae2:	f7dff0ef          	jal	ra,11a5e <out>
   11ae6:	f004849b          	addiw	s1,s1,-256
   11aea:	b7d9                	j	11ab0 <pad+0x3c>
   11aec:	8082                	ret

0000000000011aee <fmt_fp>:
   11aee:	7119                	addi	sp,sp,-128
   11af0:	72f9                	lui	t0,0xffffe
   11af2:	f8a2                	sd	s0,112(sp)
   11af4:	2c028293          	addi	t0,t0,704 # ffffffffffffe2c0 <__BSS_END__+0xfffffffffffe5708>
   11af8:	843a                	mv	s0,a4
   11afa:	6709                	lui	a4,0x2
   11afc:	f4a6                	sd	s1,104(sp)
   11afe:	f0ca                	sd	s2,96(sp)
   11b00:	ecce                	sd	s3,88(sp)
   11b02:	e0da                	sd	s6,64(sp)
   11b04:	f862                	sd	s8,48(sp)
   11b06:	f466                	sd	s9,40(sp)
   11b08:	fc86                	sd	ra,120(sp)
   11b0a:	e8d2                	sd	s4,80(sp)
   11b0c:	e4d6                	sd	s5,72(sp)
   11b0e:	fc5e                	sd	s7,56(sp)
   11b10:	f06a                	sd	s10,32(sp)
   11b12:	ec6e                	sd	s11,24(sp)
   11b14:	89be                	mv	s3,a5
   11b16:	9116                	add	sp,sp,t0
   11b18:	77f9                	lui	a5,0xffffe
   11b1a:	d1070713          	addi	a4,a4,-752 # 1d10 <exit-0xe410>
   11b1e:	973e                	add	a4,a4,a5
   11b20:	009c                	addi	a5,sp,64
   11b22:	84aa                	mv	s1,a0
   11b24:	8cae                	mv	s9,a1
   11b26:	97ba                	add	a5,a5,a4
   11b28:	852e                	mv	a0,a1
   11b2a:	85b2                	mv	a1,a2
   11b2c:	8c32                	mv	s8,a2
   11b2e:	8936                	mv	s2,a3
   11b30:	8b42                	mv	s6,a6
   11b32:	2e07ae23          	sw	zero,764(a5) # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe5744>
   11b36:	46d010ef          	jal	ra,137a2 <__signbitl>
   11b3a:	c961                	beqz	a0,11c0a <fmt_fp+0x11c>
   11b3c:	57fd                	li	a5,-1
   11b3e:	17fe                	slli	a5,a5,0x3f
   11b40:	00fc4c33          	xor	s8,s8,a5
   11b44:	4a05                	li	s4,1
   11b46:	00004a97          	auipc	s5,0x4
   11b4a:	25aa8a93          	addi	s5,s5,602 # 15da0 <small_cnt_tab+0x68>
   11b4e:	8566                	mv	a0,s9
   11b50:	85e2                	mv	a1,s8
   11b52:	427010ef          	jal	ra,13778 <__fpclassifyl>
   11b56:	4785                	li	a5,1
   11b58:	0ea7c363          	blt	a5,a0,11c3e <fmt_fp+0x150>
   11b5c:	020b7b13          	andi	s6,s6,32
   11b60:	00004b97          	auipc	s7,0x4
   11b64:	258b8b93          	addi	s7,s7,600 # 15db8 <small_cnt_tab+0x80>
   11b68:	000b1663          	bnez	s6,11b74 <fmt_fp+0x86>
   11b6c:	00004b97          	auipc	s7,0x4
   11b70:	254b8b93          	addi	s7,s7,596 # 15dc0 <small_cnt_tab+0x88>
   11b74:	8666                	mv	a2,s9
   11b76:	86e2                	mv	a3,s8
   11b78:	8566                	mv	a0,s9
   11b7a:	85e2                	mv	a1,s8
   11b7c:	44b020ef          	jal	ra,147c6 <__eqtf2>
   11b80:	c919                	beqz	a0,11b96 <fmt_fp+0xa8>
   11b82:	00004b97          	auipc	s7,0x4
   11b86:	24eb8b93          	addi	s7,s7,590 # 15dd0 <small_cnt_tab+0x98>
   11b8a:	000b1663          	bnez	s6,11b96 <fmt_fp+0xa8>
   11b8e:	00004b97          	auipc	s7,0x4
   11b92:	23ab8b93          	addi	s7,s7,570 # 15dc8 <small_cnt_tab+0x90>
   11b96:	7741                	lui	a4,0xffff0
   11b98:	003a0b1b          	addiw	s6,s4,3
   11b9c:	177d                	addi	a4,a4,-1
   11b9e:	00e9f733          	and	a4,s3,a4
   11ba2:	86da                	mv	a3,s6
   11ba4:	864a                	mv	a2,s2
   11ba6:	02000593          	li	a1,32
   11baa:	8526                	mv	a0,s1
   11bac:	ec9ff0ef          	jal	ra,11a74 <pad>
   11bb0:	8652                	mv	a2,s4
   11bb2:	85d6                	mv	a1,s5
   11bb4:	8526                	mv	a0,s1
   11bb6:	ea9ff0ef          	jal	ra,11a5e <out>
   11bba:	460d                	li	a2,3
   11bbc:	85de                	mv	a1,s7
   11bbe:	8526                	mv	a0,s1
   11bc0:	e9fff0ef          	jal	ra,11a5e <out>
   11bc4:	6709                	lui	a4,0x2
   11bc6:	00e9c733          	xor	a4,s3,a4
   11bca:	86da                	mv	a3,s6
   11bcc:	864a                	mv	a2,s2
   11bce:	02000593          	li	a1,32
   11bd2:	8526                	mv	a0,s1
   11bd4:	845a                	mv	s0,s6
   11bd6:	e9fff0ef          	jal	ra,11a74 <pad>
   11bda:	012b5363          	bge	s6,s2,11be0 <fmt_fp+0xf2>
   11bde:	844a                	mv	s0,s2
   11be0:	0004051b          	sext.w	a0,s0
   11be4:	6289                	lui	t0,0x2
   11be6:	d4028293          	addi	t0,t0,-704 # 1d40 <exit-0xe3e0>
   11bea:	9116                	add	sp,sp,t0
   11bec:	70e6                	ld	ra,120(sp)
   11bee:	7446                	ld	s0,112(sp)
   11bf0:	74a6                	ld	s1,104(sp)
   11bf2:	7906                	ld	s2,96(sp)
   11bf4:	69e6                	ld	s3,88(sp)
   11bf6:	6a46                	ld	s4,80(sp)
   11bf8:	6aa6                	ld	s5,72(sp)
   11bfa:	6b06                	ld	s6,64(sp)
   11bfc:	7be2                	ld	s7,56(sp)
   11bfe:	7c42                	ld	s8,48(sp)
   11c00:	7ca2                	ld	s9,40(sp)
   11c02:	7d02                	ld	s10,32(sp)
   11c04:	6de2                	ld	s11,24(sp)
   11c06:	6109                	addi	sp,sp,128
   11c08:	8082                	ret
   11c0a:	00b9d713          	srli	a4,s3,0xb
   11c0e:	8b05                	andi	a4,a4,1
   11c10:	0009879b          	sext.w	a5,s3
   11c14:	eb09                	bnez	a4,11c26 <fmt_fp+0x138>
   11c16:	8b85                	andi	a5,a5,1
   11c18:	ef89                	bnez	a5,11c32 <fmt_fp+0x144>
   11c1a:	8a2a                	mv	s4,a0
   11c1c:	00004a97          	auipc	s5,0x4
   11c20:	185a8a93          	addi	s5,s5,389 # 15da1 <small_cnt_tab+0x69>
   11c24:	b72d                	j	11b4e <fmt_fp+0x60>
   11c26:	4a05                	li	s4,1
   11c28:	00004a97          	auipc	s5,0x4
   11c2c:	17ba8a93          	addi	s5,s5,379 # 15da3 <small_cnt_tab+0x6b>
   11c30:	bf39                	j	11b4e <fmt_fp+0x60>
   11c32:	4a05                	li	s4,1
   11c34:	00004a97          	auipc	s5,0x4
   11c38:	172a8a93          	addi	s5,s5,370 # 15da6 <small_cnt_tab+0x6e>
   11c3c:	bf09                	j	11b4e <fmt_fp+0x60>
   11c3e:	7d79                	lui	s10,0xffffe
   11c40:	6b89                	lui	s7,0x2
   11c42:	2fcd0613          	addi	a2,s10,764 # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe5744>
   11c46:	d10b8793          	addi	a5,s7,-752 # 1d10 <exit-0xe410>
   11c4a:	97b2                	add	a5,a5,a2
   11c4c:	0098                	addi	a4,sp,64
   11c4e:	00e78633          	add	a2,a5,a4
   11c52:	8566                	mv	a0,s9
   11c54:	85e2                	mv	a1,s8
   11c56:	353010ef          	jal	ra,137a8 <frexpl>
   11c5a:	862a                	mv	a2,a0
   11c5c:	86ae                	mv	a3,a1
   11c5e:	14c020ef          	jal	ra,13daa <__addtf3>
   11c62:	4601                	li	a2,0
   11c64:	4681                	li	a3,0
   11c66:	8caa                	mv	s9,a0
   11c68:	8c2e                	mv	s8,a1
   11c6a:	e82a                	sd	a0,16(sp)
   11c6c:	e02e                	sd	a1,0(sp)
   11c6e:	359020ef          	jal	ra,147c6 <__eqtf2>
   11c72:	87e2                	mv	a5,s8
   11c74:	8766                	mv	a4,s9
   11c76:	cd01                	beqz	a0,11c8e <fmt_fp+0x1a0>
   11c78:	d10b8693          	addi	a3,s7,-752
   11c7c:	96ea                	add	a3,a3,s10
   11c7e:	0090                	addi	a2,sp,64
   11c80:	00c68d33          	add	s10,a3,a2
   11c84:	2fcd2683          	lw	a3,764(s10)
   11c88:	36fd                	addiw	a3,a3,-1
   11c8a:	2edd2e23          	sw	a3,764(s10)
   11c8e:	020b6693          	ori	a3,s6,32
   11c92:	e036                	sd	a3,0(sp)
   11c94:	020b6613          	ori	a2,s6,32
   11c98:	06100693          	li	a3,97
   11c9c:	2cd61263          	bne	a2,a3,11f60 <fmt_fp+0x472>
   11ca0:	020b7693          	andi	a3,s6,32
   11ca4:	e836                	sd	a3,16(sp)
   11ca6:	c291                	beqz	a3,11caa <fmt_fp+0x1bc>
   11ca8:	0aa5                	addi	s5,s5,9
   11caa:	0004069b          	sext.w	a3,s0
   11cae:	002a0d1b          	addiw	s10,s4,2
   11cb2:	e436                	sd	a3,8(sp)
   11cb4:	46e9                	li	a3,26
   11cb6:	8a6a                	mv	s4,s10
   11cb8:	00004d97          	auipc	s11,0x4
   11cbc:	248d8d93          	addi	s11,s11,584 # 15f00 <small_cnt_tab+0x1c8>
   11cc0:	0486e463          	bltu	a3,s0,11d08 <fmt_fp+0x21a>
   11cc4:	000dbc83          	ld	s9,0(s11)
   11cc8:	008dbc03          	ld	s8,8(s11)
   11ccc:	4bed                	li	s7,27
   11cce:	408b8bbb          	subw	s7,s7,s0
   11cd2:	587d                	li	a6,-1
   11cd4:	3bfd                	addiw	s7,s7,-1
   11cd6:	190b9563          	bne	s7,a6,11e60 <fmt_fp+0x372>
   11cda:	000ac603          	lbu	a2,0(s5)
   11cde:	02d00693          	li	a3,45
   11ce2:	18d61e63          	bne	a2,a3,11e7e <fmt_fp+0x390>
   11ce6:	1bfe                	slli	s7,s7,0x3f
   11ce8:	8666                	mv	a2,s9
   11cea:	86e2                	mv	a3,s8
   11cec:	853a                	mv	a0,a4
   11cee:	0177c5b3          	xor	a1,a5,s7
   11cf2:	294030ef          	jal	ra,14f86 <__subtf3>
   11cf6:	862a                	mv	a2,a0
   11cf8:	86ae                	mv	a3,a1
   11cfa:	8566                	mv	a0,s9
   11cfc:	85e2                	mv	a1,s8
   11cfe:	0ac020ef          	jal	ra,13daa <__addtf3>
   11d02:	8caa                	mv	s9,a0
   11d04:	0175cc33          	xor	s8,a1,s7
   11d08:	7bf9                	lui	s7,0xffffe
   11d0a:	6689                	lui	a3,0x2
   11d0c:	300b8793          	addi	a5,s7,768 # ffffffffffffe300 <__BSS_END__+0xfffffffffffe5748>
   11d10:	d1068713          	addi	a4,a3,-752 # 1d10 <exit-0xe410>
   11d14:	973e                	add	a4,a4,a5
   11d16:	009c                	addi	a5,sp,64
   11d18:	97ba                	add	a5,a5,a4
   11d1a:	00c78593          	addi	a1,a5,12
   11d1e:	ec3e                	sd	a5,24(sp)
   11d20:	d1068793          	addi	a5,a3,-752
   11d24:	97de                	add	a5,a5,s7
   11d26:	0098                	addi	a4,sp,64
   11d28:	00e78bb3          	add	s7,a5,a4
   11d2c:	2fcba703          	lw	a4,764(s7)
   11d30:	e02e                	sd	a1,0(sp)
   11d32:	41f7551b          	sraiw	a0,a4,0x1f
   11d36:	8f29                	xor	a4,a4,a0
   11d38:	40a7053b          	subw	a0,a4,a0
   11d3c:	cbbff0ef          	jal	ra,119f6 <fmt_u>
   11d40:	6582                	ld	a1,0(sp)
   11d42:	67e2                	ld	a5,24(sp)
   11d44:	00b51863          	bne	a0,a1,11d54 <fmt_fp+0x266>
   11d48:	03000713          	li	a4,48
   11d4c:	30eb85a3          	sb	a4,779(s7)
   11d50:	00b78513          	addi	a0,a5,11
   11d54:	6709                	lui	a4,0x2
   11d56:	77f9                	lui	a5,0xffffe
   11d58:	d1070713          	addi	a4,a4,-752 # 1d10 <exit-0xe410>
   11d5c:	973e                	add	a4,a4,a5
   11d5e:	009c                	addi	a5,sp,64
   11d60:	97ba                	add	a5,a5,a4
   11d62:	2fc7a703          	lw	a4,764(a5) # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe5744>
   11d66:	02d00793          	li	a5,45
   11d6a:	00074463          	bltz	a4,11d72 <fmt_fp+0x284>
   11d6e:	02b00793          	li	a5,43
   11d72:	fef50fa3          	sb	a5,-1(a0)
   11d76:	ffe50793          	addi	a5,a0,-2
   11d7a:	e03e                	sd	a5,0(sp)
   11d7c:	6709                	lui	a4,0x2
   11d7e:	77f9                	lui	a5,0xffffe
   11d80:	31078793          	addi	a5,a5,784 # ffffffffffffe310 <__BSS_END__+0xfffffffffffe5758>
   11d84:	d1070713          	addi	a4,a4,-752 # 1d10 <exit-0xe410>
   11d88:	973e                	add	a4,a4,a5
   11d8a:	009c                	addi	a5,sp,64
   11d8c:	00f70bb3          	add	s7,a4,a5
   11d90:	000db783          	ld	a5,0(s11)
   11d94:	2b3d                	addiw	s6,s6,15
   11d96:	ff650f23          	sb	s6,-2(a0)
   11d9a:	f03e                	sd	a5,32(sp)
   11d9c:	008db783          	ld	a5,8(s11)
   11da0:	ec5e                	sd	s7,24(sp)
   11da2:	0089fd93          	andi	s11,s3,8
   11da6:	f43e                	sd	a5,40(sp)
   11da8:	85e2                	mv	a1,s8
   11daa:	8566                	mv	a0,s9
   11dac:	3d9030ef          	jal	ra,15984 <__fixtfsi>
   11db0:	2501                	sext.w	a0,a0
   11db2:	00004797          	auipc	a5,0x4
   11db6:	39e78793          	addi	a5,a5,926 # 16150 <xdigits>
   11dba:	00a78733          	add	a4,a5,a0
   11dbe:	00074703          	lbu	a4,0(a4)
   11dc2:	67c2                	ld	a5,16(sp)
   11dc4:	001b8b13          	addi	s6,s7,1
   11dc8:	8f5d                	or	a4,a4,a5
   11dca:	00eb8023          	sb	a4,0(s7)
   11dce:	4cd030ef          	jal	ra,15a9a <__floatsitf>
   11dd2:	862a                	mv	a2,a0
   11dd4:	86ae                	mv	a3,a1
   11dd6:	8566                	mv	a0,s9
   11dd8:	85e2                	mv	a1,s8
   11dda:	1ac030ef          	jal	ra,14f86 <__subtf3>
   11dde:	76a2                	ld	a3,40(sp)
   11de0:	7602                	ld	a2,32(sp)
   11de2:	273020ef          	jal	ra,14854 <__multf3>
   11de6:	67e2                	ld	a5,24(sp)
   11de8:	882a                	mv	a6,a0
   11dea:	872e                	mv	a4,a1
   11dec:	40fb06b3          	sub	a3,s6,a5
   11df0:	4785                	li	a5,1
   11df2:	8caa                	mv	s9,a0
   11df4:	8c2e                	mv	s8,a1
   11df6:	02f69563          	bne	a3,a5,11e20 <fmt_fp+0x332>
   11dfa:	4601                	li	a2,0
   11dfc:	4681                	li	a3,0
   11dfe:	fc2e                	sd	a1,56(sp)
   11e00:	f82a                	sd	a0,48(sp)
   11e02:	1c5020ef          	jal	ra,147c6 <__eqtf2>
   11e06:	8866                	mv	a6,s9
   11e08:	8762                	mv	a4,s8
   11e0a:	e509                	bnez	a0,11e14 <fmt_fp+0x326>
   11e0c:	00804463          	bgtz	s0,11e14 <fmt_fp+0x326>
   11e10:	000d8f63          	beqz	s11,11e2e <fmt_fp+0x340>
   11e14:	02e00793          	li	a5,46
   11e18:	002b8b13          	addi	s6,s7,2
   11e1c:	00fb80a3          	sb	a5,1(s7)
   11e20:	4601                	li	a2,0
   11e22:	4681                	li	a3,0
   11e24:	8542                	mv	a0,a6
   11e26:	85ba                	mv	a1,a4
   11e28:	19f020ef          	jal	ra,147c6 <__eqtf2>
   11e2c:	e535                	bnez	a0,11e98 <fmt_fp+0x3aa>
   11e2e:	6789                	lui	a5,0x2
   11e30:	7779                	lui	a4,0xffffe
   11e32:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   11e36:	97ba                	add	a5,a5,a4
   11e38:	0094                	addi	a3,sp,64
   11e3a:	00d78c33          	add	s8,a5,a3
   11e3e:	6782                	ld	a5,0(sp)
   11e40:	30cc0c13          	addi	s8,s8,780
   11e44:	40fc0c33          	sub	s8,s8,a5
   11e48:	800007b7          	lui	a5,0x80000
   11e4c:	ffd7c793          	xori	a5,a5,-3
   11e50:	418787b3          	sub	a5,a5,s8
   11e54:	41a787b3          	sub	a5,a5,s10
   11e58:	0487d263          	bge	a5,s0,11e9c <fmt_fp+0x3ae>
   11e5c:	557d                	li	a0,-1
   11e5e:	b359                	j	11be4 <fmt_fp+0xf6>
   11e60:	000db603          	ld	a2,0(s11)
   11e64:	008db683          	ld	a3,8(s11)
   11e68:	8566                	mv	a0,s9
   11e6a:	85e2                	mv	a1,s8
   11e6c:	ec3e                	sd	a5,24(sp)
   11e6e:	e03a                	sd	a4,0(sp)
   11e70:	1e5020ef          	jal	ra,14854 <__multf3>
   11e74:	67e2                	ld	a5,24(sp)
   11e76:	6702                	ld	a4,0(sp)
   11e78:	8caa                	mv	s9,a0
   11e7a:	8c2e                	mv	s8,a1
   11e7c:	bd99                	j	11cd2 <fmt_fp+0x1e4>
   11e7e:	863a                	mv	a2,a4
   11e80:	86be                	mv	a3,a5
   11e82:	8566                	mv	a0,s9
   11e84:	85e2                	mv	a1,s8
   11e86:	725010ef          	jal	ra,13daa <__addtf3>
   11e8a:	8666                	mv	a2,s9
   11e8c:	86e2                	mv	a3,s8
   11e8e:	0f8030ef          	jal	ra,14f86 <__subtf3>
   11e92:	8caa                	mv	s9,a0
   11e94:	8c2e                	mv	s8,a1
   11e96:	bd8d                	j	11d08 <fmt_fp+0x21a>
   11e98:	8bda                	mv	s7,s6
   11e9a:	b739                	j	11da8 <fmt_fp+0x2ba>
   11e9c:	6789                	lui	a5,0x2
   11e9e:	31070713          	addi	a4,a4,784 # ffffffffffffe310 <__BSS_END__+0xfffffffffffe5758>
   11ea2:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   11ea6:	97ba                	add	a5,a5,a4
   11ea8:	0098                	addi	a4,sp,64
   11eaa:	973e                	add	a4,a4,a5
   11eac:	40eb0b33          	sub	s6,s6,a4
   11eb0:	000c079b          	sext.w	a5,s8
   11eb4:	016c0dbb          	addw	s11,s8,s6
   11eb8:	c04d                	beqz	s0,11f5a <fmt_fp+0x46c>
   11eba:	fffb0713          	addi	a4,s6,-1
   11ebe:	08e44e63          	blt	s0,a4,11f5a <fmt_fp+0x46c>
   11ec2:	6722                	ld	a4,8(sp)
   11ec4:	0027041b          	addiw	s0,a4,2
   11ec8:	9c3d                	addw	s0,s0,a5
   11eca:	01440cbb          	addw	s9,s0,s4
   11ece:	874e                	mv	a4,s3
   11ed0:	86e6                	mv	a3,s9
   11ed2:	864a                	mv	a2,s2
   11ed4:	02000593          	li	a1,32
   11ed8:	8526                	mv	a0,s1
   11eda:	b9bff0ef          	jal	ra,11a74 <pad>
   11ede:	85d6                	mv	a1,s5
   11ee0:	866a                	mv	a2,s10
   11ee2:	8526                	mv	a0,s1
   11ee4:	b7bff0ef          	jal	ra,11a5e <out>
   11ee8:	6741                	lui	a4,0x10
   11eea:	86e6                	mv	a3,s9
   11eec:	00e9c733          	xor	a4,s3,a4
   11ef0:	864a                	mv	a2,s2
   11ef2:	03000593          	li	a1,48
   11ef6:	8526                	mv	a0,s1
   11ef8:	b7dff0ef          	jal	ra,11a74 <pad>
   11efc:	75f9                	lui	a1,0xffffe
   11efe:	6789                	lui	a5,0x2
   11f00:	31058593          	addi	a1,a1,784 # ffffffffffffe310 <__BSS_END__+0xfffffffffffe5758>
   11f04:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   11f08:	97ae                	add	a5,a5,a1
   11f0a:	0098                	addi	a4,sp,64
   11f0c:	00e785b3          	add	a1,a5,a4
   11f10:	865a                	mv	a2,s6
   11f12:	8526                	mv	a0,s1
   11f14:	b4bff0ef          	jal	ra,11a5e <out>
   11f18:	4701                	li	a4,0
   11f1a:	4681                	li	a3,0
   11f1c:	41b4063b          	subw	a2,s0,s11
   11f20:	03000593          	li	a1,48
   11f24:	8526                	mv	a0,s1
   11f26:	b4fff0ef          	jal	ra,11a74 <pad>
   11f2a:	6582                	ld	a1,0(sp)
   11f2c:	8662                	mv	a2,s8
   11f2e:	8526                	mv	a0,s1
   11f30:	b2fff0ef          	jal	ra,11a5e <out>
   11f34:	00098a9b          	sext.w	s5,s3
   11f38:	6709                	lui	a4,0x2
   11f3a:	00eac733          	xor	a4,s5,a4
   11f3e:	86e6                	mv	a3,s9
   11f40:	864a                	mv	a2,s2
   11f42:	02000593          	li	a1,32
   11f46:	8526                	mv	a0,s1
   11f48:	8a66                	mv	s4,s9
   11f4a:	b2bff0ef          	jal	ra,11a74 <pad>
   11f4e:	012cd363          	bge	s9,s2,11f54 <fmt_fp+0x466>
   11f52:	8a4a                	mv	s4,s2
   11f54:	000a051b          	sext.w	a0,s4
   11f58:	b171                	j	11be4 <fmt_fp+0xf6>
   11f5a:	000d841b          	sext.w	s0,s11
   11f5e:	b7b5                	j	11eca <fmt_fp+0x3dc>
   11f60:	00045363          	bgez	s0,11f66 <fmt_fp+0x478>
   11f64:	4419                	li	s0,6
   11f66:	4601                	li	a2,0
   11f68:	4681                	li	a3,0
   11f6a:	853a                	mv	a0,a4
   11f6c:	85be                	mv	a1,a5
   11f6e:	ec3a                	sd	a4,24(sp)
   11f70:	e83e                	sd	a5,16(sp)
   11f72:	055020ef          	jal	ra,147c6 <__eqtf2>
   11f76:	c91d                	beqz	a0,11fac <fmt_fp+0x4be>
   11f78:	6762                	ld	a4,24(sp)
   11f7a:	67c2                	ld	a5,16(sp)
   11f7c:	00004697          	auipc	a3,0x4
   11f80:	fe468693          	addi	a3,a3,-28 # 15f60 <small_cnt_tab+0x228>
   11f84:	6290                	ld	a2,0(a3)
   11f86:	6694                	ld	a3,8(a3)
   11f88:	853a                	mv	a0,a4
   11f8a:	85be                	mv	a1,a5
   11f8c:	0c9020ef          	jal	ra,14854 <__multf3>
   11f90:	6709                	lui	a4,0x2
   11f92:	77f9                	lui	a5,0xffffe
   11f94:	d1070713          	addi	a4,a4,-752 # 1d10 <exit-0xe410>
   11f98:	973e                	add	a4,a4,a5
   11f9a:	009c                	addi	a5,sp,64
   11f9c:	97ba                	add	a5,a5,a4
   11f9e:	2fc7a703          	lw	a4,764(a5) # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe5744>
   11fa2:	8caa                	mv	s9,a0
   11fa4:	8c2e                	mv	s8,a1
   11fa6:	3711                	addiw	a4,a4,-28
   11fa8:	2ee7ae23          	sw	a4,764(a5)
   11fac:	6689                	lui	a3,0x2
   11fae:	d1068713          	addi	a4,a3,-752 # 1d10 <exit-0xe410>
   11fb2:	77f9                	lui	a5,0xffffe
   11fb4:	973e                	add	a4,a4,a5
   11fb6:	0090                	addi	a2,sp,64
   11fb8:	9732                	add	a4,a4,a2
   11fba:	2fc72303          	lw	t1,764(a4)
   11fbe:	8736                	mv	a4,a3
   11fc0:	b8868693          	addi	a3,a3,-1144
   11fc4:	002688b3          	add	a7,a3,sp
   11fc8:	00035963          	bgez	t1,11fda <fmt_fp+0x4ec>
   11fcc:	33878793          	addi	a5,a5,824 # ffffffffffffe338 <__BSS_END__+0xfffffffffffe5780>
   11fd0:	d1070713          	addi	a4,a4,-752
   11fd4:	973e                	add	a4,a4,a5
   11fd6:	00c708b3          	add	a7,a4,a2
   11fda:	00004717          	auipc	a4,0x4
   11fde:	f9670713          	addi	a4,a4,-106 # 15f70 <small_cnt_tab+0x238>
   11fe2:	00073d83          	ld	s11,0(a4)
   11fe6:	00873b83          	ld	s7,8(a4)
   11fea:	8d46                	mv	s10,a7
   11fec:	85e2                	mv	a1,s8
   11fee:	8566                	mv	a0,s9
   11ff0:	ec46                	sd	a7,24(sp)
   11ff2:	e81a                	sd	t1,16(sp)
   11ff4:	22f030ef          	jal	ra,15a22 <__fixunstfsi>
   11ff8:	00ad2023          	sw	a0,0(s10)
   11ffc:	2501                	sext.w	a0,a0
   11ffe:	2ff030ef          	jal	ra,15afc <__floatunsitf>
   12002:	862a                	mv	a2,a0
   12004:	86ae                	mv	a3,a1
   12006:	8566                	mv	a0,s9
   12008:	85e2                	mv	a1,s8
   1200a:	77d020ef          	jal	ra,14f86 <__subtf3>
   1200e:	866e                	mv	a2,s11
   12010:	86de                	mv	a3,s7
   12012:	043020ef          	jal	ra,14854 <__multf3>
   12016:	4601                	li	a2,0
   12018:	4681                	li	a3,0
   1201a:	8caa                	mv	s9,a0
   1201c:	8c2e                	mv	s8,a1
   1201e:	7a8020ef          	jal	ra,147c6 <__eqtf2>
   12022:	6342                	ld	t1,16(sp)
   12024:	68e2                	ld	a7,24(sp)
   12026:	0d11                	addi	s10,s10,4
   12028:	f171                	bnez	a0,11fec <fmt_fp+0x4fe>
   1202a:	3b9ad537          	lui	a0,0x3b9ad
   1202e:	8bc6                	mv	s7,a7
   12030:	4701                	li	a4,0
   12032:	4e75                	li	t3,29
   12034:	a0050513          	addi	a0,a0,-1536 # 3b9aca00 <__BSS_END__+0x3b993e48>
   12038:	14604263          	bgtz	t1,1217c <fmt_fp+0x68e>
   1203c:	cb11                	beqz	a4,12050 <fmt_fp+0x562>
   1203e:	6789                	lui	a5,0x2
   12040:	7779                	lui	a4,0xffffe
   12042:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   12046:	97ba                	add	a5,a5,a4
   12048:	0098                	addi	a4,sp,64
   1204a:	973e                	add	a4,a4,a5
   1204c:	2e672e23          	sw	t1,764(a4) # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe5744>
   12050:	46a5                	li	a3,9
   12052:	02d4071b          	addiw	a4,s0,45
   12056:	02d7573b          	divuw	a4,a4,a3
   1205a:	6789                	lui	a5,0x2
   1205c:	76f9                	lui	a3,0xffffe
   1205e:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   12062:	97b6                	add	a5,a5,a3
   12064:	0094                	addi	a3,sp,64
   12066:	96be                	add	a3,a3,a5
   12068:	3b9ade37          	lui	t3,0x3b9ad
   1206c:	2fc6a603          	lw	a2,764(a3) # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe5744>
   12070:	5f5d                	li	t5,-9
   12072:	4681                	li	a3,0
   12074:	4f85                	li	t6,1
   12076:	a00e0e1b          	addiw	t3,t3,-1536
   1207a:	06600293          	li	t0,102
   1207e:	2705                	addiw	a4,a4,1
   12080:	1702                	slli	a4,a4,0x20
   12082:	9301                	srli	a4,a4,0x20
   12084:	00271e93          	slli	t4,a4,0x2
   12088:	14064363          	bltz	a2,121ce <fmt_fp+0x6e0>
   1208c:	ca91                	beqz	a3,120a0 <fmt_fp+0x5b2>
   1208e:	6789                	lui	a5,0x2
   12090:	7779                	lui	a4,0xffffe
   12092:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   12096:	97ba                	add	a5,a5,a4
   12098:	0098                	addi	a4,sp,64
   1209a:	973e                	add	a4,a4,a5
   1209c:	2ec72e23          	sw	a2,764(a4) # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe5744>
   120a0:	4301                	li	t1,0
   120a2:	01abfe63          	bgeu	s7,s10,120be <fmt_fp+0x5d0>
   120a6:	41788733          	sub	a4,a7,s7
   120aa:	000ba683          	lw	a3,0(s7)
   120ae:	8709                	srai	a4,a4,0x2
   120b0:	4325                	li	t1,9
   120b2:	02e3033b          	mulw	t1,t1,a4
   120b6:	4629                	li	a2,10
   120b8:	4729                	li	a4,10
   120ba:	16e6fc63          	bgeu	a3,a4,12232 <fmt_fp+0x744>
   120be:	6782                	ld	a5,0(sp)
   120c0:	06700613          	li	a2,103
   120c4:	4701                	li	a4,0
   120c6:	f9a78693          	addi	a3,a5,-102
   120ca:	00d036b3          	snez	a3,a3
   120ce:	026686bb          	mulw	a3,a3,t1
   120d2:	40d406bb          	subw	a3,s0,a3
   120d6:	00c79463          	bne	a5,a2,120de <fmt_fp+0x5f0>
   120da:	00803733          	snez	a4,s0
   120de:	40e6863b          	subw	a2,a3,a4
   120e2:	411d0733          	sub	a4,s10,a7
   120e6:	8709                	srai	a4,a4,0x2
   120e8:	177d                	addi	a4,a4,-1
   120ea:	45a5                	li	a1,9
   120ec:	02b70733          	mul	a4,a4,a1
   120f0:	1ae65b63          	bge	a2,a4,122a6 <fmt_fp+0x7b8>
   120f4:	00024737          	lui	a4,0x24
   120f8:	9f31                	addw	a4,a4,a2
   120fa:	4625                	li	a2,9
   120fc:	02c74c3b          	divw	s8,a4,a2
   12100:	76c1                	lui	a3,0xffff0
   12102:	0691                	addi	a3,a3,4
   12104:	45a9                	li	a1,10
   12106:	02c7673b          	remw	a4,a4,a2
   1210a:	0c0a                	slli	s8,s8,0x2
   1210c:	9c36                	add	s8,s8,a3
   1210e:	9c46                	add	s8,s8,a7
   12110:	46a9                	li	a3,10
   12112:	4625                	li	a2,9
   12114:	2705                	addiw	a4,a4,1
   12116:	12c71263          	bne	a4,a2,1223a <fmt_fp+0x74c>
   1211a:	000c2d83          	lw	s11,0(s8)
   1211e:	00068e1b          	sext.w	t3,a3
   12122:	02ddf63b          	remuw	a2,s11,a3
   12126:	8532                	mv	a0,a2
   12128:	e609                	bnez	a2,12132 <fmt_fp+0x644>
   1212a:	004c0713          	addi	a4,s8,4
   1212e:	16ed0863          	beq	s10,a4,1229e <fmt_fp+0x7b0>
   12132:	03cdd73b          	divuw	a4,s11,t3
   12136:	8b05                	andi	a4,a4,1
   12138:	ef09                	bnez	a4,12152 <fmt_fp+0x664>
   1213a:	3b9ad737          	lui	a4,0x3b9ad
   1213e:	a0070713          	addi	a4,a4,-1536 # 3b9aca00 <__BSS_END__+0x3b993e48>
   12142:	10e69063          	bne	a3,a4,12242 <fmt_fp+0x754>
   12146:	0f8bfe63          	bgeu	s7,s8,12242 <fmt_fp+0x754>
   1214a:	ffcc2703          	lw	a4,-4(s8)
   1214e:	8b05                	andi	a4,a4,1
   12150:	cb6d                	beqz	a4,12242 <fmt_fp+0x754>
   12152:	00004597          	auipc	a1,0x4
   12156:	dbe58593          	addi	a1,a1,-578 # 15f10 <small_cnt_tab+0x1d8>
   1215a:	8685                	srai	a3,a3,0x1
   1215c:	6198                	ld	a4,0(a1)
   1215e:	0085bc83          	ld	s9,8(a1)
   12162:	0ed66563          	bltu	a2,a3,1224c <fmt_fp+0x75e>
   12166:	00c69663          	bne	a3,a2,12172 <fmt_fp+0x684>
   1216a:	004c0693          	addi	a3,s8,4
   1216e:	2add0f63          	beq	s10,a3,1242c <fmt_fp+0x93e>
   12172:	00004697          	auipc	a3,0x4
   12176:	dde68693          	addi	a3,a3,-546 # 15f50 <small_cnt_tab+0x218>
   1217a:	a8e9                	j	12254 <fmt_fp+0x766>
   1217c:	0003061b          	sext.w	a2,t1
   12180:	006e5363          	bge	t3,t1,12186 <fmt_fp+0x698>
   12184:	4675                	li	a2,29
   12186:	ffcd0593          	addi	a1,s10,-4
   1218a:	4681                	li	a3,0
   1218c:	0175ff63          	bgeu	a1,s7,121aa <fmt_fp+0x6bc>
   12190:	c681                	beqz	a3,12198 <fmt_fp+0x6aa>
   12192:	fedbae23          	sw	a3,-4(s7)
   12196:	1bf1                	addi	s7,s7,-4
   12198:	01abf563          	bgeu	s7,s10,121a2 <fmt_fp+0x6b4>
   1219c:	ffcd2703          	lw	a4,-4(s10)
   121a0:	c70d                	beqz	a4,121ca <fmt_fp+0x6dc>
   121a2:	40c3033b          	subw	t1,t1,a2
   121a6:	4705                	li	a4,1
   121a8:	bd41                	j	12038 <fmt_fp+0x54a>
   121aa:	0005e703          	lwu	a4,0(a1)
   121ae:	1682                	slli	a3,a3,0x20
   121b0:	9281                	srli	a3,a3,0x20
   121b2:	00c71733          	sll	a4,a4,a2
   121b6:	9736                	add	a4,a4,a3
   121b8:	02a776b3          	remu	a3,a4,a0
   121bc:	15f1                	addi	a1,a1,-4
   121be:	02a75733          	divu	a4,a4,a0
   121c2:	c1d4                	sw	a3,4(a1)
   121c4:	0007069b          	sext.w	a3,a4
   121c8:	b7d1                	j	1218c <fmt_fp+0x69e>
   121ca:	1d71                	addi	s10,s10,-4
   121cc:	b7f1                	j	12198 <fmt_fp+0x6aa>
   121ce:	45a5                	li	a1,9
   121d0:	01e64463          	blt	a2,t5,121d8 <fmt_fp+0x6ea>
   121d4:	40c005bb          	negw	a1,a2
   121d8:	00bf93bb          	sllw	t2,t6,a1
   121dc:	33fd                	addiw	t2,t2,-1
   121de:	40be5c3b          	sraw	s8,t3,a1
   121e2:	86de                	mv	a3,s7
   121e4:	4501                	li	a0,0
   121e6:	03a6e963          	bltu	a3,s10,12218 <fmt_fp+0x72a>
   121ea:	000ba683          	lw	a3,0(s7)
   121ee:	e291                	bnez	a3,121f2 <fmt_fp+0x704>
   121f0:	0b91                	addi	s7,s7,4
   121f2:	c501                	beqz	a0,121fa <fmt_fp+0x70c>
   121f4:	00ad2023          	sw	a0,0(s10)
   121f8:	0d11                	addi	s10,s10,4
   121fa:	6782                	ld	a5,0(sp)
   121fc:	86c6                	mv	a3,a7
   121fe:	00578363          	beq	a5,t0,12204 <fmt_fp+0x716>
   12202:	86de                	mv	a3,s7
   12204:	40dd0533          	sub	a0,s10,a3
   12208:	8509                	srai	a0,a0,0x2
   1220a:	00a75463          	bge	a4,a0,12212 <fmt_fp+0x724>
   1220e:	01d68d33          	add	s10,a3,t4
   12212:	9e2d                	addw	a2,a2,a1
   12214:	4685                	li	a3,1
   12216:	bd8d                	j	12088 <fmt_fp+0x59a>
   12218:	0006a303          	lw	t1,0(a3)
   1221c:	00b35cbb          	srlw	s9,t1,a1
   12220:	00ac853b          	addw	a0,s9,a0
   12224:	00737333          	and	t1,t1,t2
   12228:	c288                	sw	a0,0(a3)
   1222a:	0383053b          	mulw	a0,t1,s8
   1222e:	0691                	addi	a3,a3,4
   12230:	bf5d                	j	121e6 <fmt_fp+0x6f8>
   12232:	02e6073b          	mulw	a4,a2,a4
   12236:	2305                	addiw	t1,t1,1
   12238:	b549                	j	120ba <fmt_fp+0x5cc>
   1223a:	02d586bb          	mulw	a3,a1,a3
   1223e:	2705                	addiw	a4,a4,1
   12240:	bdd9                	j	12116 <fmt_fp+0x628>
   12242:	00004597          	auipc	a1,0x4
   12246:	cde58593          	addi	a1,a1,-802 # 15f20 <small_cnt_tab+0x1e8>
   1224a:	bf01                	j	1215a <fmt_fp+0x66c>
   1224c:	00004697          	auipc	a3,0x4
   12250:	ce468693          	addi	a3,a3,-796 # 15f30 <small_cnt_tab+0x1f8>
   12254:	6290                	ld	a2,0(a3)
   12256:	6694                	ld	a3,8(a3)
   12258:	000a0d63          	beqz	s4,12272 <fmt_fp+0x784>
   1225c:	000ace83          	lbu	t4,0(s5)
   12260:	02d00593          	li	a1,45
   12264:	00be9763          	bne	t4,a1,12272 <fmt_fp+0x784>
   12268:	55fd                	li	a1,-1
   1226a:	15fe                	slli	a1,a1,0x3f
   1226c:	00bcccb3          	xor	s9,s9,a1
   12270:	8ead                	xor	a3,a3,a1
   12272:	40ad8dbb          	subw	s11,s11,a0
   12276:	85e6                	mv	a1,s9
   12278:	853a                	mv	a0,a4
   1227a:	f446                	sd	a7,40(sp)
   1227c:	ec72                	sd	t3,24(sp)
   1227e:	f01a                	sd	t1,32(sp)
   12280:	e83a                	sd	a4,16(sp)
   12282:	329010ef          	jal	ra,13daa <__addtf3>
   12286:	6742                	ld	a4,16(sp)
   12288:	86e6                	mv	a3,s9
   1228a:	863a                	mv	a2,a4
   1228c:	53a020ef          	jal	ra,147c6 <__eqtf2>
   12290:	6e62                	ld	t3,24(sp)
   12292:	78a2                	ld	a7,40(sp)
   12294:	1a051163          	bnez	a0,12436 <fmt_fp+0x948>
   12298:	7302                	ld	t1,32(sp)
   1229a:	01bc2023          	sw	s11,0(s8)
   1229e:	0c11                	addi	s8,s8,4
   122a0:	01ac7363          	bgeu	s8,s10,122a6 <fmt_fp+0x7b8>
   122a4:	8d62                	mv	s10,s8
   122a6:	01abf663          	bgeu	s7,s10,122b2 <fmt_fp+0x7c4>
   122aa:	ffcd2703          	lw	a4,-4(s10)
   122ae:	1c070e63          	beqz	a4,1248a <fmt_fp+0x99c>
   122b2:	6782                	ld	a5,0(sp)
   122b4:	06700713          	li	a4,103
   122b8:	04e79d63          	bne	a5,a4,12312 <fmt_fp+0x824>
   122bc:	e011                	bnez	s0,122c0 <fmt_fp+0x7d2>
   122be:	4405                	li	s0,1
   122c0:	1c835763          	bge	t1,s0,1248e <fmt_fp+0x9a0>
   122c4:	5771                	li	a4,-4
   122c6:	1ce34463          	blt	t1,a4,1248e <fmt_fp+0x9a0>
   122ca:	0013071b          	addiw	a4,t1,1
   122ce:	3b7d                	addiw	s6,s6,-1
   122d0:	9c19                	subw	s0,s0,a4
   122d2:	0089f713          	andi	a4,s3,8
   122d6:	ef15                	bnez	a4,12312 <fmt_fp+0x824>
   122d8:	46a5                	li	a3,9
   122da:	01abf663          	bgeu	s7,s10,122e6 <fmt_fp+0x7f8>
   122de:	ffcd2603          	lw	a2,-4(s10)
   122e2:	1c061063          	bnez	a2,124a2 <fmt_fp+0x9b4>
   122e6:	411d0733          	sub	a4,s10,a7
   122ea:	8709                	srai	a4,a4,0x2
   122ec:	4625                	li	a2,9
   122ee:	177d                	addi	a4,a4,-1
   122f0:	02c70733          	mul	a4,a4,a2
   122f4:	06600593          	li	a1,102
   122f8:	020b6613          	ori	a2,s6,32
   122fc:	1ab61763          	bne	a2,a1,124aa <fmt_fp+0x9bc>
   12300:	8f15                	sub	a4,a4,a3
   12302:	00075363          	bgez	a4,12308 <fmt_fp+0x81a>
   12306:	4701                	li	a4,0
   12308:	00e45363          	bge	s0,a4,1230e <fmt_fp+0x820>
   1230c:	8722                	mv	a4,s0
   1230e:	0007041b          	sext.w	s0,a4
   12312:	80000737          	lui	a4,0x80000
   12316:	ffd74713          	xori	a4,a4,-3
   1231a:	b48741e3          	blt	a4,s0,11e5c <fmt_fp+0x36e>
   1231e:	0089fc93          	andi	s9,s3,8
   12322:	01946c33          	or	s8,s0,s9
   12326:	0009879b          	sext.w	a5,s3
   1232a:	018036b3          	snez	a3,s8
   1232e:	0014071b          	addiw	a4,s0,1
   12332:	80000637          	lui	a2,0x80000
   12336:	9f35                	addw	a4,a4,a3
   12338:	fff64613          	not	a2,a2
   1233c:	e03e                	sd	a5,0(sp)
   1233e:	020b6d93          	ori	s11,s6,32
   12342:	06600593          	li	a1,102
   12346:	9e19                	subw	a2,a2,a4
   12348:	16bd9363          	bne	s11,a1,124ae <fmt_fp+0x9c0>
   1234c:	b06648e3          	blt	a2,t1,11e5c <fmt_fp+0x36e>
   12350:	00605463          	blez	t1,12358 <fmt_fp+0x86a>
   12354:	0067073b          	addw	a4,a4,t1
   12358:	800006b7          	lui	a3,0x80000
   1235c:	1c0a1b63          	bnez	s4,12532 <fmt_fp+0xa44>
   12360:	fff6c693          	not	a3,a3
   12364:	ec46                	sd	a7,24(sp)
   12366:	2681                	sext.w	a3,a3
   12368:	aee6cae3          	blt	a3,a4,11e5c <fmt_fp+0x36e>
   1236c:	01470b3b          	addw	s6,a4,s4
   12370:	86da                	mv	a3,s6
   12372:	874e                	mv	a4,s3
   12374:	864a                	mv	a2,s2
   12376:	02000593          	li	a1,32
   1237a:	8526                	mv	a0,s1
   1237c:	c85a                	sw	s6,16(sp)
   1237e:	ef6ff0ef          	jal	ra,11a74 <pad>
   12382:	8652                	mv	a2,s4
   12384:	85d6                	mv	a1,s5
   12386:	8526                	mv	a0,s1
   12388:	ed6ff0ef          	jal	ra,11a5e <out>
   1238c:	6782                	ld	a5,0(sp)
   1238e:	6741                	lui	a4,0x10
   12390:	86da                	mv	a3,s6
   12392:	8f3d                	xor	a4,a4,a5
   12394:	864a                	mv	a2,s2
   12396:	03000593          	li	a1,48
   1239a:	8526                	mv	a0,s1
   1239c:	ed8ff0ef          	jal	ra,11a74 <pad>
   123a0:	06600713          	li	a4,102
   123a4:	68e2                	ld	a7,24(sp)
   123a6:	24ed9b63          	bne	s11,a4,125fc <fmt_fp+0xb0e>
   123aa:	89c6                	mv	s3,a7
   123ac:	011bf363          	bgeu	s7,a7,123b2 <fmt_fp+0x8c4>
   123b0:	89de                	mv	s3,s7
   123b2:	7a79                	lui	s4,0xffffe
   123b4:	6709                	lui	a4,0x2
   123b6:	310a0b93          	addi	s7,s4,784 # ffffffffffffe310 <__BSS_END__+0xfffffffffffe5758>
   123ba:	d1070793          	addi	a5,a4,-752 # 1d10 <exit-0xe410>
   123be:	97de                	add	a5,a5,s7
   123c0:	0094                	addi	a3,sp,64
   123c2:	00d78bb3          	add	s7,a5,a3
   123c6:	d1070793          	addi	a5,a4,-752
   123ca:	97d2                	add	a5,a5,s4
   123cc:	8cce                	mv	s9,s3
   123ce:	009b8d93          	addi	s11,s7,9
   123d2:	03000a93          	li	s5,48
   123d6:	00d78a33          	add	s4,a5,a3
   123da:	1598ff63          	bgeu	a7,s9,12538 <fmt_fp+0xa4a>
   123de:	00188693          	addi	a3,a7,1
   123e2:	ffd98713          	addi	a4,s3,-3
   123e6:	4601                	li	a2,0
   123e8:	00e6e763          	bltu	a3,a4,123f6 <fmt_fp+0x908>
   123ec:	0891                	addi	a7,a7,4
   123ee:	413888b3          	sub	a7,a7,s3
   123f2:	ffc8f613          	andi	a2,a7,-4
   123f6:	99b2                	add	s3,s3,a2
   123f8:	200c0063          	beqz	s8,125f8 <fmt_fp+0xb0a>
   123fc:	4605                	li	a2,1
   123fe:	00004597          	auipc	a1,0x4
   12402:	9da58593          	addi	a1,a1,-1574 # 15dd8 <small_cnt_tab+0xa0>
   12406:	8526                	mv	a0,s1
   12408:	e56ff0ef          	jal	ra,11a5e <out>
   1240c:	7a79                	lui	s4,0xffffe
   1240e:	6789                	lui	a5,0x2
   12410:	310a0a13          	addi	s4,s4,784 # ffffffffffffe310 <__BSS_END__+0xfffffffffffe5758>
   12414:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   12418:	97d2                	add	a5,a5,s4
   1241a:	0098                	addi	a4,sp,64
   1241c:	00e78a33          	add	s4,a5,a4
   12420:	009a0a93          	addi	s5,s4,9
   12424:	03000b93          	li	s7,48
   12428:	4ca5                	li	s9,9
   1242a:	a269                	j	125b4 <fmt_fp+0xac6>
   1242c:	00004697          	auipc	a3,0x4
   12430:	b1468693          	addi	a3,a3,-1260 # 15f40 <small_cnt_tab+0x208>
   12434:	b505                	j	12254 <fmt_fp+0x766>
   12436:	01be0e3b          	addw	t3,t3,s11
   1243a:	3b9ad737          	lui	a4,0x3b9ad
   1243e:	01cc2023          	sw	t3,0(s8)
   12442:	9ff70713          	addi	a4,a4,-1537 # 3b9ac9ff <__BSS_END__+0x3b993e47>
   12446:	000c2683          	lw	a3,0(s8)
   1244a:	02d76263          	bltu	a4,a3,1246e <fmt_fp+0x980>
   1244e:	41788733          	sub	a4,a7,s7
   12452:	000ba683          	lw	a3,0(s7)
   12456:	8709                	srai	a4,a4,0x2
   12458:	4325                	li	t1,9
   1245a:	02e3033b          	mulw	t1,t1,a4
   1245e:	4629                	li	a2,10
   12460:	4729                	li	a4,10
   12462:	e2e6eee3          	bltu	a3,a4,1229e <fmt_fp+0x7b0>
   12466:	2305                	addiw	t1,t1,1
   12468:	02e6073b          	mulw	a4,a2,a4
   1246c:	bfdd                	j	12462 <fmt_fp+0x974>
   1246e:	1c71                	addi	s8,s8,-4
   12470:	000c2223          	sw	zero,4(s8)
   12474:	017c7563          	bgeu	s8,s7,1247e <fmt_fp+0x990>
   12478:	fe0bae23          	sw	zero,-4(s7)
   1247c:	1bf1                	addi	s7,s7,-4
   1247e:	000c2683          	lw	a3,0(s8)
   12482:	2685                	addiw	a3,a3,1
   12484:	00dc2023          	sw	a3,0(s8)
   12488:	bf7d                	j	12446 <fmt_fp+0x958>
   1248a:	1d71                	addi	s10,s10,-4
   1248c:	bd29                	j	122a6 <fmt_fp+0x7b8>
   1248e:	3b79                	addiw	s6,s6,-2
   12490:	347d                	addiw	s0,s0,-1
   12492:	b581                	j	122d2 <fmt_fp+0x7e4>
   12494:	02e5073b          	mulw	a4,a0,a4
   12498:	2685                	addiw	a3,a3,1
   1249a:	02e675bb          	remuw	a1,a2,a4
   1249e:	d9fd                	beqz	a1,12494 <fmt_fp+0x9a6>
   124a0:	b599                	j	122e6 <fmt_fp+0x7f8>
   124a2:	4681                	li	a3,0
   124a4:	4729                	li	a4,10
   124a6:	4529                	li	a0,10
   124a8:	bfcd                	j	1249a <fmt_fp+0x9ac>
   124aa:	971a                	add	a4,a4,t1
   124ac:	bd91                	j	12300 <fmt_fp+0x812>
   124ae:	d43a                	sw	a4,40(sp)
   124b0:	6709                	lui	a4,0x2
   124b2:	77f9                	lui	a5,0xffffe
   124b4:	d1070713          	addi	a4,a4,-752 # 1d10 <exit-0xe410>
   124b8:	973e                	add	a4,a4,a5
   124ba:	009c                	addi	a5,sp,64
   124bc:	97ba                	add	a5,a5,a4
   124be:	41f3571b          	sraiw	a4,t1,0x1f
   124c2:	30c78793          	addi	a5,a5,780 # ffffffffffffe30c <__BSS_END__+0xfffffffffffe5754>
   124c6:	00e34533          	xor	a0,t1,a4
   124ca:	85be                	mv	a1,a5
   124cc:	9d19                	subw	a0,a0,a4
   124ce:	f032                	sd	a2,32(sp)
   124d0:	ec46                	sd	a7,24(sp)
   124d2:	e81a                	sd	t1,16(sp)
   124d4:	e43e                	sd	a5,8(sp)
   124d6:	d20ff0ef          	jal	ra,119f6 <fmt_u>
   124da:	67a2                	ld	a5,8(sp)
   124dc:	6342                	ld	t1,16(sp)
   124de:	68e2                	ld	a7,24(sp)
   124e0:	7602                	ld	a2,32(sp)
   124e2:	56a2                	lw	a3,40(sp)
   124e4:	4705                	li	a4,1
   124e6:	03000e13          	li	t3,48
   124ea:	40a785b3          	sub	a1,a5,a0
   124ee:	02b75e63          	bge	a4,a1,1252a <fmt_fp+0xa3c>
   124f2:	02d00713          	li	a4,45
   124f6:	00034463          	bltz	t1,124fe <fmt_fp+0xa10>
   124fa:	02b00713          	li	a4,43
   124fe:	ffe50793          	addi	a5,a0,-2
   12502:	e43e                	sd	a5,8(sp)
   12504:	6789                	lui	a5,0x2
   12506:	fee50fa3          	sb	a4,-1(a0)
   1250a:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   1250e:	7779                	lui	a4,0xffffe
   12510:	97ba                	add	a5,a5,a4
   12512:	0098                	addi	a4,sp,64
   12514:	973e                	add	a4,a4,a5
   12516:	67a2                	ld	a5,8(sp)
   12518:	30c70713          	addi	a4,a4,780 # ffffffffffffe30c <__BSS_END__+0xfffffffffffe5754>
   1251c:	ff650f23          	sb	s6,-2(a0)
   12520:	8f1d                	sub	a4,a4,a5
   12522:	92e64de3          	blt	a2,a4,11e5c <fmt_fp+0x36e>
   12526:	9f35                	addw	a4,a4,a3
   12528:	bd05                	j	12358 <fmt_fp+0x86a>
   1252a:	157d                	addi	a0,a0,-1
   1252c:	01c50023          	sb	t3,0(a0)
   12530:	bf6d                	j	124ea <fmt_fp+0x9fc>
   12532:	ffe6c693          	xori	a3,a3,-2
   12536:	b53d                	j	12364 <fmt_fp+0x876>
   12538:	000ce503          	lwu	a0,0(s9)
   1253c:	85ee                	mv	a1,s11
   1253e:	e446                	sd	a7,8(sp)
   12540:	cb6ff0ef          	jal	ra,119f6 <fmt_u>
   12544:	68a2                	ld	a7,8(sp)
   12546:	85aa                	mv	a1,a0
   12548:	872a                	mv	a4,a0
   1254a:	013c9c63          	bne	s9,s3,12562 <fmt_fp+0xa74>
   1254e:	03b51263          	bne	a0,s11,12572 <fmt_fp+0xa84>
   12552:	315a0c23          	sb	s5,792(s4)
   12556:	008b8593          	addi	a1,s7,8
   1255a:	a821                	j	12572 <fmt_fp+0xa84>
   1255c:	177d                	addi	a4,a4,-1
   1255e:	01570023          	sb	s5,0(a4)
   12562:	feebede3          	bltu	s7,a4,1255c <fmt_fp+0xa6e>
   12566:	4701                	li	a4,0
   12568:	0175e463          	bltu	a1,s7,12570 <fmt_fp+0xa82>
   1256c:	40bb8733          	sub	a4,s7,a1
   12570:	95ba                	add	a1,a1,a4
   12572:	40bd8633          	sub	a2,s11,a1
   12576:	8526                	mv	a0,s1
   12578:	e446                	sd	a7,8(sp)
   1257a:	ce4ff0ef          	jal	ra,11a5e <out>
   1257e:	68a2                	ld	a7,8(sp)
   12580:	0c91                	addi	s9,s9,4
   12582:	bda1                	j	123da <fmt_fp+0x8ec>
   12584:	0009e503          	lwu	a0,0(s3)
   12588:	85d6                	mv	a1,s5
   1258a:	c6cff0ef          	jal	ra,119f6 <fmt_u>
   1258e:	872a                	mv	a4,a0
   12590:	06ea6063          	bltu	s4,a4,125f0 <fmt_fp+0xb02>
   12594:	4581                	li	a1,0
   12596:	01456463          	bltu	a0,s4,1259e <fmt_fp+0xab0>
   1259a:	40aa05b3          	sub	a1,s4,a0
   1259e:	0004061b          	sext.w	a2,s0
   125a2:	008cd363          	bge	s9,s0,125a8 <fmt_fp+0xaba>
   125a6:	4625                	li	a2,9
   125a8:	95aa                	add	a1,a1,a0
   125aa:	8526                	mv	a0,s1
   125ac:	cb2ff0ef          	jal	ra,11a5e <out>
   125b0:	0991                	addi	s3,s3,4
   125b2:	345d                	addiw	s0,s0,-9
   125b4:	01a9f463          	bgeu	s3,s10,125bc <fmt_fp+0xace>
   125b8:	fc8046e3          	bgtz	s0,12584 <fmt_fp+0xa96>
   125bc:	4701                	li	a4,0
   125be:	46a5                	li	a3,9
   125c0:	0094061b          	addiw	a2,s0,9
   125c4:	03000593          	li	a1,48
   125c8:	8526                	mv	a0,s1
   125ca:	caaff0ef          	jal	ra,11a74 <pad>
   125ce:	6782                	ld	a5,0(sp)
   125d0:	6709                	lui	a4,0x2
   125d2:	8526                	mv	a0,s1
   125d4:	8f3d                	xor	a4,a4,a5
   125d6:	86da                	mv	a3,s6
   125d8:	864a                	mv	a2,s2
   125da:	02000593          	li	a1,32
   125de:	c96ff0ef          	jal	ra,11a74 <pad>
   125e2:	4542                	lw	a0,16(sp)
   125e4:	012b5363          	bge	s6,s2,125ea <fmt_fp+0xafc>
   125e8:	854a                	mv	a0,s2
   125ea:	2501                	sext.w	a0,a0
   125ec:	df8ff06f          	j	11be4 <fmt_fp+0xf6>
   125f0:	177d                	addi	a4,a4,-1
   125f2:	01770023          	sb	s7,0(a4) # 2000 <exit-0xe120>
   125f6:	bf69                	j	12590 <fmt_fp+0xaa2>
   125f8:	4401                	li	s0,0
   125fa:	bd09                	j	1240c <fmt_fp+0x91e>
   125fc:	01abe463          	bltu	s7,s10,12604 <fmt_fp+0xb16>
   12600:	004b8d13          	addi	s10,s7,4
   12604:	7779                	lui	a4,0xffffe
   12606:	6689                	lui	a3,0x2
   12608:	31070993          	addi	s3,a4,784 # ffffffffffffe310 <__BSS_END__+0xfffffffffffe5758>
   1260c:	d1068793          	addi	a5,a3,-752 # 1d10 <exit-0xe410>
   12610:	97ce                	add	a5,a5,s3
   12612:	0090                	addi	a2,sp,64
   12614:	00c789b3          	add	s3,a5,a2
   12618:	d1068793          	addi	a5,a3,-752
   1261c:	97ba                	add	a5,a5,a4
   1261e:	97b2                	add	a5,a5,a2
   12620:	ec3e                	sd	a5,24(sp)
   12622:	00898793          	addi	a5,s3,8
   12626:	8a5e                	mv	s4,s7
   12628:	00998a93          	addi	s5,s3,9
   1262c:	f03e                	sd	a5,32(sp)
   1262e:	01aa7463          	bgeu	s4,s10,12636 <fmt_fp+0xb48>
   12632:	02045c63          	bgez	s0,1266a <fmt_fp+0xb7c>
   12636:	0124061b          	addiw	a2,s0,18
   1263a:	8526                	mv	a0,s1
   1263c:	4701                	li	a4,0
   1263e:	46c9                	li	a3,18
   12640:	03000593          	li	a1,48
   12644:	c30ff0ef          	jal	ra,11a74 <pad>
   12648:	6789                	lui	a5,0x2
   1264a:	7679                	lui	a2,0xffffe
   1264c:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   12650:	97b2                	add	a5,a5,a2
   12652:	0098                	addi	a4,sp,64
   12654:	00e78633          	add	a2,a5,a4
   12658:	67a2                	ld	a5,8(sp)
   1265a:	30c60613          	addi	a2,a2,780 # ffffffffffffe30c <__BSS_END__+0xfffffffffffe5754>
   1265e:	8526                	mv	a0,s1
   12660:	8e1d                	sub	a2,a2,a5
   12662:	85be                	mv	a1,a5
   12664:	bfaff0ef          	jal	ra,11a5e <out>
   12668:	b79d                	j	125ce <fmt_fp+0xae0>
   1266a:	000a6503          	lwu	a0,0(s4)
   1266e:	85d6                	mv	a1,s5
   12670:	b86ff0ef          	jal	ra,119f6 <fmt_u>
   12674:	85aa                	mv	a1,a0
   12676:	01551863          	bne	a0,s5,12686 <fmt_fp+0xb98>
   1267a:	67e2                	ld	a5,24(sp)
   1267c:	7582                	ld	a1,32(sp)
   1267e:	03000713          	li	a4,48
   12682:	30e78c23          	sb	a4,792(a5)
   12686:	00040d9b          	sext.w	s11,s0
   1268a:	872e                	mv	a4,a1
   1268c:	037a1963          	bne	s4,s7,126be <fmt_fp+0xbd0>
   12690:	4605                	li	a2,1
   12692:	8526                	mv	a0,s1
   12694:	00158c13          	addi	s8,a1,1
   12698:	bc6ff0ef          	jal	ra,11a5e <out>
   1269c:	01bce6b3          	or	a3,s9,s11
   126a0:	ca85                	beqz	a3,126d0 <fmt_fp+0xbe2>
   126a2:	4605                	li	a2,1
   126a4:	00003597          	auipc	a1,0x3
   126a8:	73458593          	addi	a1,a1,1844 # 15dd8 <small_cnt_tab+0xa0>
   126ac:	8526                	mv	a0,s1
   126ae:	bb0ff0ef          	jal	ra,11a5e <out>
   126b2:	a839                	j	126d0 <fmt_fp+0xbe2>
   126b4:	177d                	addi	a4,a4,-1
   126b6:	03000793          	li	a5,48
   126ba:	00f70023          	sb	a5,0(a4)
   126be:	fee9ebe3          	bltu	s3,a4,126b4 <fmt_fp+0xbc6>
   126c2:	4701                	li	a4,0
   126c4:	0135e463          	bltu	a1,s3,126cc <fmt_fp+0xbde>
   126c8:	40b98733          	sub	a4,s3,a1
   126cc:	00e58c33          	add	s8,a1,a4
   126d0:	418a86b3          	sub	a3,s5,s8
   126d4:	8622                	mv	a2,s0
   126d6:	0086d363          	bge	a3,s0,126dc <fmt_fp+0xbee>
   126da:	8636                	mv	a2,a3
   126dc:	85e2                	mv	a1,s8
   126de:	8526                	mv	a0,s1
   126e0:	f436                	sd	a3,40(sp)
   126e2:	b7cff0ef          	jal	ra,11a5e <out>
   126e6:	76a2                	ld	a3,40(sp)
   126e8:	0a11                	addi	s4,s4,4
   126ea:	40dd843b          	subw	s0,s11,a3
   126ee:	b781                	j	1262e <fmt_fp+0xb40>

00000000000126f0 <printf_core>:
   126f0:	800007b7          	lui	a5,0x80000
   126f4:	716d                	addi	sp,sp,-272
   126f6:	fff7c793          	not	a5,a5
   126fa:	cc3e                	sw	a5,24(sp)
   126fc:	67cd                	lui	a5,0x13
   126fe:	8897879b          	addiw	a5,a5,-1911
   12702:	e222                	sd	s0,256(sp)
   12704:	f9ca                	sd	s2,240(sp)
   12706:	f5ce                	sd	s3,232(sp)
   12708:	f1d2                	sd	s4,224(sp)
   1270a:	edd6                	sd	s5,216(sp)
   1270c:	e5de                	sd	s7,200(sp)
   1270e:	f56e                	sd	s11,168(sp)
   12710:	e606                	sd	ra,264(sp)
   12712:	fda6                	sd	s1,248(sp)
   12714:	e9da                	sd	s6,208(sp)
   12716:	e1e2                	sd	s8,192(sp)
   12718:	fd66                	sd	s9,184(sp)
   1271a:	f96a                	sd	s10,176(sp)
   1271c:	842a                	mv	s0,a0
   1271e:	8a32                	mv	s4,a2
   12720:	e036                	sd	a3,0(sp)
   12722:	8aba                	mv	s5,a4
   12724:	e0ae                	sd	a1,64(sp)
   12726:	4d81                	li	s11,0
   12728:	4901                	li	s2,0
   1272a:	4b81                	li	s7,0
   1272c:	ce3e                	sw	a5,28(sp)
   1272e:	00003997          	auipc	s3,0x3
   12732:	6b298993          	addi	s3,s3,1714 # 15de0 <small_cnt_tab+0xa8>
   12736:	6d06                	ld	s10,64(sp)
   12738:	012d893b          	addw	s2,s11,s2
   1273c:	8c4a                	mv	s8,s2
   1273e:	000d4783          	lbu	a5,0(s10)
   12742:	5e078863          	beqz	a5,12d32 <printf_core+0x642>
   12746:	02500713          	li	a4,37
   1274a:	6d86                	ld	s11,64(sp)
   1274c:	000dc783          	lbu	a5,0(s11)
   12750:	c399                	beqz	a5,12756 <printf_core+0x66>
   12752:	00e79563          	bne	a5,a4,1275c <printf_core+0x6c>
   12756:	02500713          	li	a4,37
   1275a:	a039                	j	12768 <printf_core+0x78>
   1275c:	0d85                	addi	s11,s11,1
   1275e:	e0ee                	sd	s11,64(sp)
   12760:	b7ed                	j	1274a <printf_core+0x5a>
   12762:	0789                	addi	a5,a5,2
   12764:	0d85                	addi	s11,s11,1
   12766:	e0be                	sd	a5,64(sp)
   12768:	6786                	ld	a5,64(sp)
   1276a:	0007c683          	lbu	a3,0(a5) # 13000 <memcpy+0x180>
   1276e:	00e69663          	bne	a3,a4,1277a <printf_core+0x8a>
   12772:	0017c683          	lbu	a3,1(a5)
   12776:	fee686e3          	beq	a3,a4,12762 <printf_core+0x72>
   1277a:	47e2                	lw	a5,24(sp)
   1277c:	41ad8db3          	sub	s11,s11,s10
   12780:	418787bb          	subw	a5,a5,s8
   12784:	e43e                	sd	a5,8(sp)
   12786:	55b7c963          	blt	a5,s11,12cd8 <printf_core+0x5e8>
   1278a:	2d81                	sext.w	s11,s11
   1278c:	c411                	beqz	s0,12798 <printf_core+0xa8>
   1278e:	866e                	mv	a2,s11
   12790:	85ea                	mv	a1,s10
   12792:	8522                	mv	a0,s0
   12794:	acaff0ef          	jal	ra,11a5e <out>
   12798:	520d9d63          	bnez	s11,12cd2 <printf_core+0x5e2>
   1279c:	6706                	ld	a4,64(sp)
   1279e:	47a5                	li	a5,9
   127a0:	00174683          	lbu	a3,1(a4)
   127a4:	fd06869b          	addiw	a3,a3,-48
   127a8:	12d7ed63          	bltu	a5,a3,128e2 <printf_core+0x1f2>
   127ac:	00274603          	lbu	a2,2(a4)
   127b0:	02400793          	li	a5,36
   127b4:	12f61763          	bne	a2,a5,128e2 <printf_core+0x1f2>
   127b8:	070d                	addi	a4,a4,3
   127ba:	4b85                	li	s7,1
   127bc:	4b01                	li	s6,0
   127be:	487d                	li	a6,31
   127c0:	4305                	li	t1,1
   127c2:	e0ba                	sd	a4,64(sp)
   127c4:	00074503          	lbu	a0,0(a4)
   127c8:	fe05061b          	addiw	a2,a0,-32
   127cc:	00c86863          	bltu	a6,a2,127dc <printf_core+0xec>
   127d0:	47f2                	lw	a5,28(sp)
   127d2:	00c7d5bb          	srlw	a1,a5,a2
   127d6:	8985                	andi	a1,a1,1
   127d8:	10059863          	bnez	a1,128e8 <printf_core+0x1f8>
   127dc:	02a00613          	li	a2,42
   127e0:	12c51f63          	bne	a0,a2,1291e <printf_core+0x22e>
   127e4:	00174603          	lbu	a2,1(a4)
   127e8:	45a5                	li	a1,9
   127ea:	fd06051b          	addiw	a0,a2,-48
   127ee:	10a5e563          	bltu	a1,a0,128f8 <printf_core+0x208>
   127f2:	00274503          	lbu	a0,2(a4)
   127f6:	02400593          	li	a1,36
   127fa:	0eb51f63          	bne	a0,a1,128f8 <printf_core+0x208>
   127fe:	060a                	slli	a2,a2,0x2
   12800:	9656                	add	a2,a2,s5
   12802:	45a9                	li	a1,10
   12804:	f4b62023          	sw	a1,-192(a2)
   12808:	00174603          	lbu	a2,1(a4)
   1280c:	6782                	ld	a5,0(sp)
   1280e:	070d                	addi	a4,a4,3
   12810:	0612                	slli	a2,a2,0x4
   12812:	963e                	add	a2,a2,a5
   12814:	d0062483          	lw	s1,-768(a2)
   12818:	4b85                	li	s7,1
   1281a:	e0ba                	sd	a4,64(sp)
   1281c:	0004d763          	bgez	s1,1282a <printf_core+0x13a>
   12820:	6709                	lui	a4,0x2
   12822:	00eb6b33          	or	s6,s6,a4
   12826:	409004bb          	negw	s1,s1
   1282a:	6706                	ld	a4,64(sp)
   1282c:	02e00613          	li	a2,46
   12830:	00074583          	lbu	a1,0(a4) # 2000 <exit-0xe120>
   12834:	12c59663          	bne	a1,a2,12960 <printf_core+0x270>
   12838:	00174583          	lbu	a1,1(a4)
   1283c:	02a00613          	li	a2,42
   12840:	10c59663          	bne	a1,a2,1294c <printf_core+0x25c>
   12844:	00274603          	lbu	a2,2(a4)
   12848:	45a5                	li	a1,9
   1284a:	fd06051b          	addiw	a0,a2,-48
   1284e:	0ea5e163          	bltu	a1,a0,12930 <printf_core+0x240>
   12852:	00374503          	lbu	a0,3(a4)
   12856:	02400593          	li	a1,36
   1285a:	0cb51b63          	bne	a0,a1,12930 <printf_core+0x240>
   1285e:	060a                	slli	a2,a2,0x2
   12860:	9656                	add	a2,a2,s5
   12862:	45a9                	li	a1,10
   12864:	f4b62023          	sw	a1,-192(a2)
   12868:	00274603          	lbu	a2,2(a4)
   1286c:	6782                	ld	a5,0(sp)
   1286e:	0711                	addi	a4,a4,4
   12870:	0612                	slli	a2,a2,0x4
   12872:	963e                	add	a2,a2,a5
   12874:	d0062c83          	lw	s9,-768(a2)
   12878:	fffcce13          	not	t3,s9
   1287c:	e0ba                	sd	a4,64(sp)
   1287e:	01fe5e1b          	srliw	t3,t3,0x1f
   12882:	4701                	li	a4,0
   12884:	03900e93          	li	t4,57
   12888:	03a00313          	li	t1,58
   1288c:	451d                	li	a0,7
   1288e:	6806                	ld	a6,64(sp)
   12890:	00084603          	lbu	a2,0(a6) # 1000 <exit-0xf120>
   12894:	fbf6061b          	addiw	a2,a2,-65
   12898:	06cee263          	bltu	t4,a2,128fc <printf_core+0x20c>
   1289c:	00180613          	addi	a2,a6,1
   128a0:	e0b2                	sd	a2,64(sp)
   128a2:	02071613          	slli	a2,a4,0x20
   128a6:	9201                	srli	a2,a2,0x20
   128a8:	02660633          	mul	a2,a2,t1
   128ac:	00084583          	lbu	a1,0(a6)
   128b0:	00003797          	auipc	a5,0x3
   128b4:	6d078793          	addi	a5,a5,1744 # 15f80 <states>
   128b8:	fbf5859b          	addiw	a1,a1,-65
   128bc:	963e                	add	a2,a2,a5
   128be:	962e                	add	a2,a2,a1
   128c0:	00064f03          	lbu	t5,0(a2)
   128c4:	ffff061b          	addiw	a2,t5,-1
   128c8:	000f059b          	sext.w	a1,t5
   128cc:	08c57d63          	bgeu	a0,a2,12966 <printf_core+0x276>
   128d0:	c595                	beqz	a1,128fc <printf_core+0x20c>
   128d2:	466d                	li	a2,27
   128d4:	08c59b63          	bne	a1,a2,1296a <printf_core+0x27a>
   128d8:	567d                	li	a2,-1
   128da:	02c69163          	bne	a3,a2,128fc <printf_core+0x20c>
   128de:	e075                	bnez	s0,129c2 <printf_core+0x2d2>
   128e0:	bd99                	j	12736 <printf_core+0x46>
   128e2:	0705                	addi	a4,a4,1
   128e4:	56fd                	li	a3,-1
   128e6:	bdd9                	j	127bc <printf_core+0xcc>
   128e8:	00c3163b          	sllw	a2,t1,a2
   128ec:	00cb6633          	or	a2,s6,a2
   128f0:	00060b1b          	sext.w	s6,a2
   128f4:	0705                	addi	a4,a4,1
   128f6:	b5f1                	j	127c2 <printf_core+0xd2>
   128f8:	000b8863          	beqz	s7,12908 <printf_core+0x218>
   128fc:	601000ef          	jal	ra,136fc <__errno_location>
   12900:	47d9                	li	a5,22
   12902:	c11c                	sw	a5,0(a0)
   12904:	597d                	li	s2,-1
   12906:	a061                	j	1298e <printf_core+0x29e>
   12908:	4481                	li	s1,0
   1290a:	c801                	beqz	s0,1291a <printf_core+0x22a>
   1290c:	000a3603          	ld	a2,0(s4)
   12910:	4204                	lw	s1,0(a2)
   12912:	00860593          	addi	a1,a2,8
   12916:	00ba3023          	sd	a1,0(s4)
   1291a:	0705                	addi	a4,a4,1
   1291c:	bdfd                	j	1281a <printf_core+0x12a>
   1291e:	0088                	addi	a0,sp,64
   12920:	e836                	sd	a3,16(sp)
   12922:	8f2ff0ef          	jal	ra,11a14 <getint>
   12926:	66c2                	ld	a3,16(sp)
   12928:	84aa                	mv	s1,a0
   1292a:	f00550e3          	bgez	a0,1282a <printf_core+0x13a>
   1292e:	a66d                	j	12cd8 <printf_core+0x5e8>
   12930:	fc0b96e3          	bnez	s7,128fc <printf_core+0x20c>
   12934:	4c81                	li	s9,0
   12936:	c809                	beqz	s0,12948 <printf_core+0x258>
   12938:	000a3603          	ld	a2,0(s4)
   1293c:	00062c83          	lw	s9,0(a2)
   12940:	00860593          	addi	a1,a2,8
   12944:	00ba3023          	sd	a1,0(s4)
   12948:	0709                	addi	a4,a4,2
   1294a:	b73d                	j	12878 <printf_core+0x188>
   1294c:	0705                	addi	a4,a4,1
   1294e:	0088                	addi	a0,sp,64
   12950:	e836                	sd	a3,16(sp)
   12952:	e0ba                	sd	a4,64(sp)
   12954:	8c0ff0ef          	jal	ra,11a14 <getint>
   12958:	66c2                	ld	a3,16(sp)
   1295a:	8caa                	mv	s9,a0
   1295c:	4e05                	li	t3,1
   1295e:	b715                	j	12882 <printf_core+0x192>
   12960:	4e01                	li	t3,0
   12962:	5cfd                	li	s9,-1
   12964:	bf39                	j	12882 <printf_core+0x192>
   12966:	872e                	mv	a4,a1
   12968:	b71d                	j	1288e <printf_core+0x19e>
   1296a:	567d                	li	a2,-1
   1296c:	00c68f63          	beq	a3,a2,1298a <printf_core+0x29a>
   12970:	6782                	ld	a5,0(sp)
   12972:	00269613          	slli	a2,a3,0x2
   12976:	0692                	slli	a3,a3,0x4
   12978:	9656                	add	a2,a2,s5
   1297a:	96be                	add	a3,a3,a5
   1297c:	01e62023          	sw	t5,0(a2)
   12980:	6290                	ld	a2,0(a3)
   12982:	6694                	ld	a3,8(a3)
   12984:	e8b2                	sd	a2,80(sp)
   12986:	ecb6                	sd	a3,88(sp)
   12988:	bf99                	j	128de <printf_core+0x1ee>
   1298a:	e015                	bnez	s0,129ae <printf_core+0x2be>
   1298c:	4901                	li	s2,0
   1298e:	60b2                	ld	ra,264(sp)
   12990:	6412                	ld	s0,256(sp)
   12992:	74ee                	ld	s1,248(sp)
   12994:	79ae                	ld	s3,232(sp)
   12996:	7a0e                	ld	s4,224(sp)
   12998:	6aee                	ld	s5,216(sp)
   1299a:	6b4e                	ld	s6,208(sp)
   1299c:	6bae                	ld	s7,200(sp)
   1299e:	6c0e                	ld	s8,192(sp)
   129a0:	7cea                	ld	s9,184(sp)
   129a2:	7d4a                	ld	s10,176(sp)
   129a4:	7daa                	ld	s11,168(sp)
   129a6:	854a                	mv	a0,s2
   129a8:	794e                	ld	s2,240(sp)
   129aa:	6151                	addi	sp,sp,272
   129ac:	8082                	ret
   129ae:	8652                	mv	a2,s4
   129b0:	0888                	addi	a0,sp,80
   129b2:	f43a                	sd	a4,40(sp)
   129b4:	f072                	sd	t3,32(sp)
   129b6:	e842                	sd	a6,16(sp)
   129b8:	f91fe0ef          	jal	ra,11948 <pop_arg>
   129bc:	6842                	ld	a6,16(sp)
   129be:	7e02                	ld	t3,32(sp)
   129c0:	7722                	ld	a4,40(sp)
   129c2:	00084683          	lbu	a3,0(a6)
   129c6:	0006881b          	sext.w	a6,a3
   129ca:	c719                	beqz	a4,129d8 <printf_core+0x2e8>
   129cc:	8abd                	andi	a3,a3,15
   129ce:	460d                	li	a2,3
   129d0:	00c69463          	bne	a3,a2,129d8 <printf_core+0x2e8>
   129d4:	0df87813          	andi	a6,a6,223
   129d8:	00db5693          	srli	a3,s6,0xd
   129dc:	8a85                	andi	a3,a3,1
   129de:	c689                	beqz	a3,129e8 <printf_core+0x2f8>
   129e0:	76c1                	lui	a3,0xffff0
   129e2:	16fd                	addi	a3,a3,-1
   129e4:	00db7b33          	and	s6,s6,a3
   129e8:	fbf8069b          	addiw	a3,a6,-65
   129ec:	0006859b          	sext.w	a1,a3
   129f0:	03700613          	li	a2,55
   129f4:	32b66963          	bltu	a2,a1,12d26 <printf_core+0x636>
   129f8:	02069613          	slli	a2,a3,0x20
   129fc:	01e65693          	srli	a3,a2,0x1e
   12a00:	00003617          	auipc	a2,0x3
   12a04:	3f860613          	addi	a2,a2,1016 # 15df8 <small_cnt_tab+0xc0>
   12a08:	96b2                	add	a3,a3,a2
   12a0a:	4294                	lw	a3,0(a3)
   12a0c:	96b2                	add	a3,a3,a2
   12a0e:	8682                	jr	a3
   12a10:	479d                	li	a5,7
   12a12:	2ce7e063          	bltu	a5,a4,12cd2 <printf_core+0x5e2>
   12a16:	00003697          	auipc	a3,0x3
   12a1a:	4c268693          	addi	a3,a3,1218 # 15ed8 <small_cnt_tab+0x1a0>
   12a1e:	070a                	slli	a4,a4,0x2
   12a20:	9736                	add	a4,a4,a3
   12a22:	431c                	lw	a5,0(a4)
   12a24:	97b6                	add	a5,a5,a3
   12a26:	8782                	jr	a5
   12a28:	67c6                	ld	a5,80(sp)
   12a2a:	0187a023          	sw	s8,0(a5)
   12a2e:	b321                	j	12736 <printf_core+0x46>
   12a30:	67c6                	ld	a5,80(sp)
   12a32:	01279023          	sh	s2,0(a5)
   12a36:	b301                	j	12736 <printf_core+0x46>
   12a38:	67c6                	ld	a5,80(sp)
   12a3a:	01278023          	sb	s2,0(a5)
   12a3e:	b9e5                	j	12736 <printf_core+0x46>
   12a40:	67c6                	ld	a5,80(sp)
   12a42:	0127b023          	sd	s2,0(a5)
   12a46:	b9c5                	j	12736 <printf_core+0x46>
   12a48:	8766                	mv	a4,s9
   12a4a:	46c1                	li	a3,16
   12a4c:	2c81                	sext.w	s9,s9
   12a4e:	00dcf363          	bgeu	s9,a3,12a54 <printf_core+0x364>
   12a52:	4741                	li	a4,16
   12a54:	00070c9b          	sext.w	s9,a4
   12a58:	008b6b13          	ori	s6,s6,8
   12a5c:	07800813          	li	a6,120
   12a60:	6646                	ld	a2,80(sp)
   12a62:	02087593          	andi	a1,a6,32
   12a66:	09f10d13          	addi	s10,sp,159
   12a6a:	8732                	mv	a4,a2
   12a6c:	00003517          	auipc	a0,0x3
   12a70:	6e450513          	addi	a0,a0,1764 # 16150 <xdigits>
   12a74:	ef79                	bnez	a4,12b52 <printf_core+0x462>
   12a76:	834e                	mv	t1,s3
   12a78:	ca09                	beqz	a2,12a8a <printf_core+0x39a>
   12a7a:	008b7713          	andi	a4,s6,8
   12a7e:	c711                	beqz	a4,12a8a <printf_core+0x39a>
   12a80:	00485813          	srli	a6,a6,0x4
   12a84:	01098333          	add	t1,s3,a6
   12a88:	4d89                	li	s11,2
   12a8a:	000e0863          	beqz	t3,12a9a <printf_core+0x3aa>
   12a8e:	240cc563          	bltz	s9,12cd8 <printf_core+0x5e8>
   12a92:	7741                	lui	a4,0xffff0
   12a94:	177d                	addi	a4,a4,-1
   12a96:	00eb7b33          	and	s6,s6,a4
   12a9a:	66c6                	ld	a3,80(sp)
   12a9c:	09f10613          	addi	a2,sp,159
   12aa0:	e299                	bnez	a3,12aa6 <printf_core+0x3b6>
   12aa2:	280c8663          	beqz	s9,12d2e <printf_core+0x63e>
   12aa6:	41a60733          	sub	a4,a2,s10
   12aaa:	0016b693          	seqz	a3,a3
   12aae:	9736                	add	a4,a4,a3
   12ab0:	01975363          	bge	a4,s9,12ab6 <printf_core+0x3c6>
   12ab4:	8766                	mv	a4,s9
   12ab6:	00070c9b          	sext.w	s9,a4
   12aba:	41a60c33          	sub	s8,a2,s10
   12abe:	018cd463          	bge	s9,s8,12ac6 <printf_core+0x3d6>
   12ac2:	000c0c9b          	sext.w	s9,s8
   12ac6:	47e2                	lw	a5,24(sp)
   12ac8:	41b7873b          	subw	a4,a5,s11
   12acc:	21974663          	blt	a4,s9,12cd8 <printf_core+0x5e8>
   12ad0:	01bc87bb          	addw	a5,s9,s11
   12ad4:	873e                	mv	a4,a5
   12ad6:	0097d363          	bge	a5,s1,12adc <printf_core+0x3ec>
   12ada:	8726                	mv	a4,s1
   12adc:	0007049b          	sext.w	s1,a4
   12ae0:	6722                	ld	a4,8(sp)
   12ae2:	e81a                	sd	t1,16(sp)
   12ae4:	1e974a63          	blt	a4,s1,12cd8 <printf_core+0x5e8>
   12ae8:	86be                	mv	a3,a5
   12aea:	875a                	mv	a4,s6
   12aec:	8626                	mv	a2,s1
   12aee:	02000593          	li	a1,32
   12af2:	8522                	mv	a0,s0
   12af4:	e43e                	sd	a5,8(sp)
   12af6:	f7ffe0ef          	jal	ra,11a74 <pad>
   12afa:	6342                	ld	t1,16(sp)
   12afc:	866e                	mv	a2,s11
   12afe:	8522                	mv	a0,s0
   12b00:	859a                	mv	a1,t1
   12b02:	f5dfe0ef          	jal	ra,11a5e <out>
   12b06:	67a2                	ld	a5,8(sp)
   12b08:	6741                	lui	a4,0x10
   12b0a:	00eb4733          	xor	a4,s6,a4
   12b0e:	86be                	mv	a3,a5
   12b10:	8626                	mv	a2,s1
   12b12:	03000593          	li	a1,48
   12b16:	8522                	mv	a0,s0
   12b18:	f5dfe0ef          	jal	ra,11a74 <pad>
   12b1c:	4701                	li	a4,0
   12b1e:	000c069b          	sext.w	a3,s8
   12b22:	8666                	mv	a2,s9
   12b24:	03000593          	li	a1,48
   12b28:	8522                	mv	a0,s0
   12b2a:	f4bfe0ef          	jal	ra,11a74 <pad>
   12b2e:	8662                	mv	a2,s8
   12b30:	85ea                	mv	a1,s10
   12b32:	8522                	mv	a0,s0
   12b34:	f2bfe0ef          	jal	ra,11a5e <out>
   12b38:	67a2                	ld	a5,8(sp)
   12b3a:	6709                	lui	a4,0x2
   12b3c:	00eb4733          	xor	a4,s6,a4
   12b40:	86be                	mv	a3,a5
   12b42:	8626                	mv	a2,s1
   12b44:	02000593          	li	a1,32
   12b48:	8522                	mv	a0,s0
   12b4a:	f2bfe0ef          	jal	ra,11a74 <pad>
   12b4e:	8da6                	mv	s11,s1
   12b50:	b6dd                	j	12736 <printf_core+0x46>
   12b52:	00f77693          	andi	a3,a4,15
   12b56:	96aa                	add	a3,a3,a0
   12b58:	0006c683          	lbu	a3,0(a3)
   12b5c:	1d7d                	addi	s10,s10,-1
   12b5e:	8311                	srli	a4,a4,0x4
   12b60:	8ecd                	or	a3,a3,a1
   12b62:	00dd0023          	sb	a3,0(s10)
   12b66:	b739                	j	12a74 <printf_core+0x384>
   12b68:	66c6                	ld	a3,80(sp)
   12b6a:	09f10d13          	addi	s10,sp,159
   12b6e:	876a                	mv	a4,s10
   12b70:	ee89                	bnez	a3,12b8a <printf_core+0x49a>
   12b72:	008b7693          	andi	a3,s6,8
   12b76:	834e                	mv	t1,s3
   12b78:	f00689e3          	beqz	a3,12a8a <printf_core+0x39a>
   12b7c:	41a70733          	sub	a4,a4,s10
   12b80:	f19745e3          	blt	a4,s9,12a8a <printf_core+0x39a>
   12b84:	00170c9b          	addiw	s9,a4,1
   12b88:	b709                	j	12a8a <printf_core+0x39a>
   12b8a:	0076f613          	andi	a2,a3,7
   12b8e:	1d7d                	addi	s10,s10,-1
   12b90:	0306061b          	addiw	a2,a2,48
   12b94:	00cd0023          	sb	a2,0(s10)
   12b98:	828d                	srli	a3,a3,0x3
   12b9a:	bfd9                	j	12b70 <printf_core+0x480>
   12b9c:	6746                	ld	a4,80(sp)
   12b9e:	02075263          	bgez	a4,12bc2 <printf_core+0x4d2>
   12ba2:	40e00733          	neg	a4,a4
   12ba6:	e8ba                	sd	a4,80(sp)
   12ba8:	4d85                	li	s11,1
   12baa:	834e                	mv	t1,s3
   12bac:	6546                	ld	a0,80(sp)
   12bae:	09f10593          	addi	a1,sp,159
   12bb2:	f01a                	sd	t1,32(sp)
   12bb4:	e872                	sd	t3,16(sp)
   12bb6:	e41fe0ef          	jal	ra,119f6 <fmt_u>
   12bba:	7302                	ld	t1,32(sp)
   12bbc:	6e42                	ld	t3,16(sp)
   12bbe:	8d2a                	mv	s10,a0
   12bc0:	b5e9                	j	12a8a <printf_core+0x39a>
   12bc2:	00bb5713          	srli	a4,s6,0xb
   12bc6:	8b05                	andi	a4,a4,1
   12bc8:	eb11                	bnez	a4,12bdc <printf_core+0x4ec>
   12bca:	001b7713          	andi	a4,s6,1
   12bce:	df71                	beqz	a4,12baa <printf_core+0x4ba>
   12bd0:	4d85                	li	s11,1
   12bd2:	00003317          	auipc	t1,0x3
   12bd6:	21030313          	addi	t1,t1,528 # 15de2 <small_cnt_tab+0xaa>
   12bda:	bfc9                	j	12bac <printf_core+0x4bc>
   12bdc:	4d85                	li	s11,1
   12bde:	00003317          	auipc	t1,0x3
   12be2:	20330313          	addi	t1,t1,515 # 15de1 <small_cnt_tab+0xa9>
   12be6:	b7d9                	j	12bac <printf_core+0x4bc>
   12be8:	6746                	ld	a4,80(sp)
   12bea:	834e                	mv	t1,s3
   12bec:	4c85                	li	s9,1
   12bee:	08e10f23          	sb	a4,158(sp)
   12bf2:	7741                	lui	a4,0xffff0
   12bf4:	177d                	addi	a4,a4,-1
   12bf6:	00eb7b33          	and	s6,s6,a4
   12bfa:	09f10613          	addi	a2,sp,159
   12bfe:	09e10d13          	addi	s10,sp,158
   12c02:	bd65                	j	12aba <printf_core+0x3ca>
   12c04:	2f9000ef          	jal	ra,136fc <__errno_location>
   12c08:	4108                	lw	a0,0(a0)
   12c0a:	323000ef          	jal	ra,1372c <strerror>
   12c0e:	8d2a                	mv	s10,a0
   12c10:	85e6                	mv	a1,s9
   12c12:	000cd663          	bgez	s9,12c1e <printf_core+0x52e>
   12c16:	800005b7          	lui	a1,0x80000
   12c1a:	fff5c593          	not	a1,a1
   12c1e:	856a                	mv	a0,s10
   12c20:	780000ef          	jal	ra,133a0 <strnlen>
   12c24:	00ad0633          	add	a2,s10,a0
   12c28:	000cd563          	bgez	s9,12c32 <printf_core+0x542>
   12c2c:	00064703          	lbu	a4,0(a2)
   12c30:	e745                	bnez	a4,12cd8 <printf_core+0x5e8>
   12c32:	7741                	lui	a4,0xffff0
   12c34:	177d                	addi	a4,a4,-1
   12c36:	00050c9b          	sext.w	s9,a0
   12c3a:	00eb7b33          	and	s6,s6,a4
   12c3e:	834e                	mv	t1,s3
   12c40:	bdad                	j	12aba <printf_core+0x3ca>
   12c42:	6d46                	ld	s10,80(sp)
   12c44:	fc0d16e3          	bnez	s10,12c10 <printf_core+0x520>
   12c48:	00003d17          	auipc	s10,0x3
   12c4c:	1a8d0d13          	addi	s10,s10,424 # 15df0 <small_cnt_tab+0xb8>
   12c50:	b7c1                	j	12c10 <printf_core+0x520>
   12c52:	6746                	ld	a4,80(sp)
   12c54:	c682                	sw	zero,76(sp)
   12c56:	5cfd                	li	s9,-1
   12c58:	c4ba                	sw	a4,72(sp)
   12c5a:	00b8                	addi	a4,sp,72
   12c5c:	e8ba                	sd	a4,80(sp)
   12c5e:	6c46                	ld	s8,80(sp)
   12c60:	4d01                	li	s10,0
   12c62:	1834                	addi	a3,sp,56
   12c64:	8de2                	mv	s11,s8
   12c66:	039d7163          	bgeu	s10,s9,12c88 <printf_core+0x598>
   12c6a:	000da583          	lw	a1,0(s11)
   12c6e:	cd89                	beqz	a1,12c88 <printf_core+0x598>
   12c70:	8536                	mv	a0,a3
   12c72:	0d91                	addi	s11,s11,4
   12c74:	e836                	sd	a3,16(sp)
   12c76:	3c1000ef          	jal	ra,13836 <wctomb>
   12c7a:	c80545e3          	bltz	a0,12904 <printf_core+0x214>
   12c7e:	41ac8733          	sub	a4,s9,s10
   12c82:	66c2                	ld	a3,16(sp)
   12c84:	04a77f63          	bgeu	a4,a0,12ce2 <printf_core+0x5f2>
   12c88:	80000737          	lui	a4,0x80000
   12c8c:	fff74713          	not	a4,a4
   12c90:	05a76463          	bltu	a4,s10,12cd8 <printf_core+0x5e8>
   12c94:	000d0c9b          	sext.w	s9,s10
   12c98:	875a                	mv	a4,s6
   12c9a:	86e6                	mv	a3,s9
   12c9c:	8626                	mv	a2,s1
   12c9e:	02000593          	li	a1,32
   12ca2:	8522                	mv	a0,s0
   12ca4:	dd1fe0ef          	jal	ra,11a74 <pad>
   12ca8:	183c                	addi	a5,sp,56
   12caa:	4d81                	li	s11,0
   12cac:	e83e                	sd	a5,16(sp)
   12cae:	03adec63          	bltu	s11,s10,12ce6 <printf_core+0x5f6>
   12cb2:	6709                	lui	a4,0x2
   12cb4:	00eb4733          	xor	a4,s6,a4
   12cb8:	86e6                	mv	a3,s9
   12cba:	8626                	mv	a2,s1
   12cbc:	02000593          	li	a1,32
   12cc0:	8522                	mv	a0,s0
   12cc2:	db3fe0ef          	jal	ra,11a74 <pad>
   12cc6:	00048d9b          	sext.w	s11,s1
   12cca:	0194d463          	bge	s1,s9,12cd2 <printf_core+0x5e2>
   12cce:	000c8d9b          	sext.w	s11,s9
   12cd2:	67a2                	ld	a5,8(sp)
   12cd4:	a7b7d1e3          	bge	a5,s11,12736 <printf_core+0x46>
   12cd8:	225000ef          	jal	ra,136fc <__errno_location>
   12cdc:	04b00793          	li	a5,75
   12ce0:	b10d                	j	12902 <printf_core+0x212>
   12ce2:	9d2a                	add	s10,s10,a0
   12ce4:	b749                	j	12c66 <printf_core+0x576>
   12ce6:	000c2583          	lw	a1,0(s8)
   12cea:	d5e1                	beqz	a1,12cb2 <printf_core+0x5c2>
   12cec:	6542                	ld	a0,16(sp)
   12cee:	0c11                	addi	s8,s8,4
   12cf0:	347000ef          	jal	ra,13836 <wctomb>
   12cf4:	9daa                	add	s11,s11,a0
   12cf6:	862a                	mv	a2,a0
   12cf8:	fbbd6de3          	bltu	s10,s11,12cb2 <printf_core+0x5c2>
   12cfc:	65c2                	ld	a1,16(sp)
   12cfe:	8522                	mv	a0,s0
   12d00:	d5ffe0ef          	jal	ra,11a5e <out>
   12d04:	b76d                	j	12cae <printf_core+0x5be>
   12d06:	000e0463          	beqz	t3,12d0e <printf_core+0x61e>
   12d0a:	fc0cc7e3          	bltz	s9,12cd8 <printf_core+0x5e8>
   12d0e:	65c6                	ld	a1,80(sp)
   12d10:	6666                	ld	a2,88(sp)
   12d12:	87da                	mv	a5,s6
   12d14:	8766                	mv	a4,s9
   12d16:	86a6                	mv	a3,s1
   12d18:	8522                	mv	a0,s0
   12d1a:	dd5fe0ef          	jal	ra,11aee <fmt_fp>
   12d1e:	8daa                	mv	s11,a0
   12d20:	fa0559e3          	bgez	a0,12cd2 <printf_core+0x5e2>
   12d24:	bf55                	j	12cd8 <printf_core+0x5e8>
   12d26:	834e                	mv	t1,s3
   12d28:	09f10613          	addi	a2,sp,159
   12d2c:	b379                	j	12aba <printf_core+0x3ca>
   12d2e:	8d32                	mv	s10,a2
   12d30:	b369                	j	12aba <printf_core+0x3ca>
   12d32:	c4041ee3          	bnez	s0,1298e <printf_core+0x29e>
   12d36:	c40b8be3          	beqz	s7,1298c <printf_core+0x29c>
   12d3a:	4405                	li	s0,1
   12d3c:	44a9                	li	s1,10
   12d3e:	00241793          	slli	a5,s0,0x2
   12d42:	97d6                	add	a5,a5,s5
   12d44:	438c                	lw	a1,0(a5)
   12d46:	ed81                	bnez	a1,12d5e <printf_core+0x66e>
   12d48:	4729                	li	a4,10
   12d4a:	00241793          	slli	a5,s0,0x2
   12d4e:	97d6                	add	a5,a5,s5
   12d50:	439c                	lw	a5,0(a5)
   12d52:	ba0795e3          	bnez	a5,128fc <printf_core+0x20c>
   12d56:	0405                	addi	s0,s0,1
   12d58:	fee419e3          	bne	s0,a4,12d4a <printf_core+0x65a>
   12d5c:	a819                	j	12d72 <printf_core+0x682>
   12d5e:	6782                	ld	a5,0(sp)
   12d60:	00441513          	slli	a0,s0,0x4
   12d64:	8652                	mv	a2,s4
   12d66:	953e                	add	a0,a0,a5
   12d68:	0405                	addi	s0,s0,1
   12d6a:	bdffe0ef          	jal	ra,11948 <pop_arg>
   12d6e:	fc9418e3          	bne	s0,s1,12d3e <printf_core+0x64e>
   12d72:	4905                	li	s2,1
   12d74:	b929                	j	1298e <printf_core+0x29e>

0000000000012d76 <vfprintf>:
   12d76:	7149                	addi	sp,sp,-368
   12d78:	fa5a                	sd	s6,304(sp)
   12d7a:	f65e                	sd	s7,296(sp)
   12d7c:	f262                	sd	s8,288(sp)
   12d7e:	08010b93          	addi	s7,sp,128
   12d82:	00810c13          	addi	s8,sp,8
   12d86:	8b0a                	mv	s6,sp
   12d88:	f2a2                	sd	s0,352(sp)
   12d8a:	e032                	sd	a2,0(sp)
   12d8c:	842a                	mv	s0,a0
   12d8e:	8762                	mv	a4,s8
   12d90:	86de                	mv	a3,s7
   12d92:	865a                	mv	a2,s6
   12d94:	4501                	li	a0,0
   12d96:	eea6                	sd	s1,344(sp)
   12d98:	fe56                	sd	s5,312(sp)
   12d9a:	f686                	sd	ra,360(sp)
   12d9c:	eaca                	sd	s2,336(sp)
   12d9e:	e6ce                	sd	s3,328(sp)
   12da0:	e2d2                	sd	s4,320(sp)
   12da2:	8aae                	mv	s5,a1
   12da4:	e402                	sd	zero,8(sp)
   12da6:	e802                	sd	zero,16(sp)
   12da8:	ec02                	sd	zero,24(sp)
   12daa:	f002                	sd	zero,32(sp)
   12dac:	f402                	sd	zero,40(sp)
   12dae:	943ff0ef          	jal	ra,126f0 <printf_core>
   12db2:	54fd                	li	s1,-1
   12db4:	0a054363          	bltz	a0,12e5a <vfprintf+0xe4>
   12db8:	08c42783          	lw	a5,140(s0)
   12dbc:	4981                	li	s3,0
   12dbe:	0007c663          	bltz	a5,12dca <vfprintf+0x54>
   12dc2:	8522                	mv	a0,s0
   12dc4:	28b000ef          	jal	ra,1384e <__lockfile>
   12dc8:	89aa                	mv	s3,a0
   12dca:	401c                	lw	a5,0(s0)
   12dcc:	08842703          	lw	a4,136(s0)
   12dd0:	0207fa13          	andi	s4,a5,32
   12dd4:	00e04563          	bgtz	a4,12dde <vfprintf+0x68>
   12dd8:	fdf7f793          	andi	a5,a5,-33
   12ddc:	c01c                	sw	a5,0(s0)
   12dde:	703c                	ld	a5,96(s0)
   12de0:	ebd1                	bnez	a5,12e74 <vfprintf+0xfe>
   12de2:	181c                	addi	a5,sp,48
   12de4:	05843903          	ld	s2,88(s0)
   12de8:	ec3c                	sd	a5,88(s0)
   12dea:	05000793          	li	a5,80
   12dee:	f03c                	sd	a5,96(s0)
   12df0:	02043023          	sd	zero,32(s0)
   12df4:	02043c23          	sd	zero,56(s0)
   12df8:	02043423          	sd	zero,40(s0)
   12dfc:	8522                	mv	a0,s0
   12dfe:	39d000ef          	jal	ra,1399a <__towrite>
   12e02:	54fd                	li	s1,-1
   12e04:	e909                	bnez	a0,12e16 <vfprintf+0xa0>
   12e06:	8762                	mv	a4,s8
   12e08:	86de                	mv	a3,s7
   12e0a:	865a                	mv	a2,s6
   12e0c:	85d6                	mv	a1,s5
   12e0e:	8522                	mv	a0,s0
   12e10:	8e1ff0ef          	jal	ra,126f0 <printf_core>
   12e14:	84aa                	mv	s1,a0
   12e16:	02090463          	beqz	s2,12e3e <vfprintf+0xc8>
   12e1a:	643c                	ld	a5,72(s0)
   12e1c:	4601                	li	a2,0
   12e1e:	4581                	li	a1,0
   12e20:	8522                	mv	a0,s0
   12e22:	9782                	jalr	a5
   12e24:	741c                	ld	a5,40(s0)
   12e26:	e391                	bnez	a5,12e2a <vfprintf+0xb4>
   12e28:	54fd                	li	s1,-1
   12e2a:	05243c23          	sd	s2,88(s0)
   12e2e:	06043023          	sd	zero,96(s0)
   12e32:	02043023          	sd	zero,32(s0)
   12e36:	02043c23          	sd	zero,56(s0)
   12e3a:	02043423          	sd	zero,40(s0)
   12e3e:	401c                	lw	a5,0(s0)
   12e40:	0207f713          	andi	a4,a5,32
   12e44:	c311                	beqz	a4,12e48 <vfprintf+0xd2>
   12e46:	54fd                	li	s1,-1
   12e48:	00fa6a33          	or	s4,s4,a5
   12e4c:	01442023          	sw	s4,0(s0)
   12e50:	00098563          	beqz	s3,12e5a <vfprintf+0xe4>
   12e54:	8522                	mv	a0,s0
   12e56:	295000ef          	jal	ra,138ea <__unlockfile>
   12e5a:	70b6                	ld	ra,360(sp)
   12e5c:	7416                	ld	s0,352(sp)
   12e5e:	6956                	ld	s2,336(sp)
   12e60:	69b6                	ld	s3,328(sp)
   12e62:	6a16                	ld	s4,320(sp)
   12e64:	7af2                	ld	s5,312(sp)
   12e66:	7b52                	ld	s6,304(sp)
   12e68:	7bb2                	ld	s7,296(sp)
   12e6a:	7c12                	ld	s8,288(sp)
   12e6c:	8526                	mv	a0,s1
   12e6e:	64f6                	ld	s1,344(sp)
   12e70:	6175                	addi	sp,sp,368
   12e72:	8082                	ret
   12e74:	02043903          	ld	s2,32(s0)
   12e78:	f80902e3          	beqz	s2,12dfc <vfprintf+0x86>
   12e7c:	4901                	li	s2,0
   12e7e:	b761                	j	12e06 <vfprintf+0x90>

0000000000012e80 <memcpy>:
   12e80:	0035f793          	andi	a5,a1,3
   12e84:	40078363          	beqz	a5,1328a <memcpy+0x40a>
   12e88:	22060b63          	beqz	a2,130be <memcpy+0x23e>
   12e8c:	8e2a                	mv	t3,a0
   12e8e:	a019                	j	12e94 <memcpy+0x14>
   12e90:	22060663          	beqz	a2,130bc <memcpy+0x23c>
   12e94:	0005c703          	lbu	a4,0(a1) # ffffffff80000000 <__BSS_END__+0xffffffff7ffe7448>
   12e98:	0585                	addi	a1,a1,1
   12e9a:	0035f793          	andi	a5,a1,3
   12e9e:	00ee0023          	sb	a4,0(t3) # 3b9ad000 <__BSS_END__+0x3b994448>
   12ea2:	167d                	addi	a2,a2,-1
   12ea4:	0e05                	addi	t3,t3,1
   12ea6:	f7ed                	bnez	a5,12e90 <memcpy+0x10>
   12ea8:	003e7693          	andi	a3,t3,3
   12eac:	87f2                	mv	a5,t3
   12eae:	20068963          	beqz	a3,130c0 <memcpy+0x240>
   12eb2:	7139                	addi	sp,sp,-64
   12eb4:	fc22                	sd	s0,56(sp)
   12eb6:	f826                	sd	s1,48(sp)
   12eb8:	f44a                	sd	s2,40(sp)
   12eba:	f04e                	sd	s3,32(sp)
   12ebc:	ec52                	sd	s4,24(sp)
   12ebe:	e856                	sd	s5,16(sp)
   12ec0:	e45a                	sd	s6,8(sp)
   12ec2:	e05e                	sd	s7,0(sp)
   12ec4:	47fd                	li	a5,31
   12ec6:	0ac7f763          	bgeu	a5,a2,12f74 <memcpy+0xf4>
   12eca:	4709                	li	a4,2
   12ecc:	0005c803          	lbu	a6,0(a1)
   12ed0:	419c                	lw	a5,0(a1)
   12ed2:	30e68f63          	beq	a3,a4,131f0 <memcpy+0x370>
   12ed6:	470d                	li	a4,3
   12ed8:	28e68863          	beq	a3,a4,13168 <memcpy+0x2e8>
   12edc:	0015c883          	lbu	a7,1(a1)
   12ee0:	0025c683          	lbu	a3,2(a1)
   12ee4:	fec60713          	addi	a4,a2,-20
   12ee8:	ff077393          	andi	t2,a4,-16
   12eec:	058d                	addi	a1,a1,3
   12eee:	003e0413          	addi	s0,t3,3
   12ef2:	01338913          	addi	s2,t2,19
   12ef6:	00475493          	srli	s1,a4,0x4
   12efa:	010e0023          	sb	a6,0(t3)
   12efe:	011e00a3          	sb	a7,1(t3)
   12f02:	00de0123          	sb	a3,2(t3)
   12f06:	9972                	add	s2,s2,t3
   12f08:	832e                	mv	t1,a1
   12f0a:	8722                	mv	a4,s0
   12f0c:	00132883          	lw	a7,1(t1)
   12f10:	00532803          	lw	a6,5(t1)
   12f14:	00932683          	lw	a3,9(t1)
   12f18:	0187de1b          	srliw	t3,a5,0x18
   12f1c:	00d32783          	lw	a5,13(t1)
   12f20:	0088929b          	slliw	t0,a7,0x8
   12f24:	00881f9b          	slliw	t6,a6,0x8
   12f28:	00869f1b          	slliw	t5,a3,0x8
   12f2c:	0188d89b          	srliw	a7,a7,0x18
   12f30:	0188581b          	srliw	a6,a6,0x18
   12f34:	0186d69b          	srliw	a3,a3,0x18
   12f38:	00879e9b          	slliw	t4,a5,0x8
   12f3c:	005e6e33          	or	t3,t3,t0
   12f40:	01f8e8b3          	or	a7,a7,t6
   12f44:	01e86833          	or	a6,a6,t5
   12f48:	01d6e6b3          	or	a3,a3,t4
   12f4c:	01c72023          	sw	t3,0(a4) # 2000 <exit-0xe120>
   12f50:	01172223          	sw	a7,4(a4)
   12f54:	01072423          	sw	a6,8(a4)
   12f58:	c754                	sw	a3,12(a4)
   12f5a:	0741                	addi	a4,a4,16
   12f5c:	0341                	addi	t1,t1,16
   12f5e:	fb2717e3          	bne	a4,s2,12f0c <memcpy+0x8c>
   12f62:	00148793          	addi	a5,s1,1
   12f66:	0792                	slli	a5,a5,0x4
   12f68:	1635                	addi	a2,a2,-19
   12f6a:	40760633          	sub	a2,a2,t2
   12f6e:	00f40e33          	add	t3,s0,a5
   12f72:	95be                	add	a1,a1,a5
   12f74:	01067793          	andi	a5,a2,16
   12f78:	00867713          	andi	a4,a2,8
   12f7c:	00467813          	andi	a6,a2,4
   12f80:	00267693          	andi	a3,a2,2
   12f84:	8a05                	andi	a2,a2,1
   12f86:	34078163          	beqz	a5,132c8 <memcpy+0x448>
   12f8a:	00e5c783          	lbu	a5,14(a1)
   12f8e:	0005cb83          	lbu	s7,0(a1)
   12f92:	0015cb03          	lbu	s6,1(a1)
   12f96:	0025ca83          	lbu	s5,2(a1)
   12f9a:	0035ca03          	lbu	s4,3(a1)
   12f9e:	0045c983          	lbu	s3,4(a1)
   12fa2:	0055c903          	lbu	s2,5(a1)
   12fa6:	0065c483          	lbu	s1,6(a1)
   12faa:	0075c403          	lbu	s0,7(a1)
   12fae:	0085c383          	lbu	t2,8(a1)
   12fb2:	0095c283          	lbu	t0,9(a1)
   12fb6:	00a5cf83          	lbu	t6,10(a1)
   12fba:	00b5cf03          	lbu	t5,11(a1)
   12fbe:	00c5ce83          	lbu	t4,12(a1)
   12fc2:	00d5c303          	lbu	t1,13(a1)
   12fc6:	00f5c883          	lbu	a7,15(a1)
   12fca:	00fe0723          	sb	a5,14(t3)
   12fce:	017e0023          	sb	s7,0(t3)
   12fd2:	016e00a3          	sb	s6,1(t3)
   12fd6:	015e0123          	sb	s5,2(t3)
   12fda:	014e01a3          	sb	s4,3(t3)
   12fde:	013e0223          	sb	s3,4(t3)
   12fe2:	012e02a3          	sb	s2,5(t3)
   12fe6:	009e0323          	sb	s1,6(t3)
   12fea:	008e03a3          	sb	s0,7(t3)
   12fee:	007e0423          	sb	t2,8(t3)
   12ff2:	005e04a3          	sb	t0,9(t3)
   12ff6:	01fe0523          	sb	t6,10(t3)
   12ffa:	01ee05a3          	sb	t5,11(t3)
   12ffe:	01de0623          	sb	t4,12(t3)
   13002:	006e06a3          	sb	t1,13(t3)
   13006:	05c1                	addi	a1,a1,16
   13008:	010e0793          	addi	a5,t3,16
   1300c:	011e07a3          	sb	a7,15(t3)
   13010:	26070b63          	beqz	a4,13286 <memcpy+0x406>
   13014:	0065c703          	lbu	a4,6(a1)
   13018:	0005c283          	lbu	t0,0(a1)
   1301c:	0015cf83          	lbu	t6,1(a1)
   13020:	0025cf03          	lbu	t5,2(a1)
   13024:	0035ce83          	lbu	t4,3(a1)
   13028:	0045ce03          	lbu	t3,4(a1)
   1302c:	0055c303          	lbu	t1,5(a1)
   13030:	0075c883          	lbu	a7,7(a1)
   13034:	00e78323          	sb	a4,6(a5)
   13038:	00578023          	sb	t0,0(a5)
   1303c:	01f780a3          	sb	t6,1(a5)
   13040:	01e78123          	sb	t5,2(a5)
   13044:	01d781a3          	sb	t4,3(a5)
   13048:	01c78223          	sb	t3,4(a5)
   1304c:	006782a3          	sb	t1,5(a5)
   13050:	05a1                	addi	a1,a1,8
   13052:	00878713          	addi	a4,a5,8
   13056:	011783a3          	sb	a7,7(a5)
   1305a:	26080563          	beqz	a6,132c4 <memcpy+0x444>
   1305e:	0025c783          	lbu	a5,2(a1)
   13062:	0005c303          	lbu	t1,0(a1)
   13066:	0015c883          	lbu	a7,1(a1)
   1306a:	0035c803          	lbu	a6,3(a1)
   1306e:	00f70123          	sb	a5,2(a4)
   13072:	00670023          	sb	t1,0(a4)
   13076:	011700a3          	sb	a7,1(a4)
   1307a:	0591                	addi	a1,a1,4
   1307c:	00470793          	addi	a5,a4,4
   13080:	010701a3          	sb	a6,3(a4)
   13084:	1e068f63          	beqz	a3,13282 <memcpy+0x402>
   13088:	0005c703          	lbu	a4,0(a1)
   1308c:	0015c683          	lbu	a3,1(a1)
   13090:	0589                	addi	a1,a1,2
   13092:	00e78023          	sb	a4,0(a5)
   13096:	00d780a3          	sb	a3,1(a5)
   1309a:	00278713          	addi	a4,a5,2
   1309e:	c609                	beqz	a2,130a8 <memcpy+0x228>
   130a0:	0005c783          	lbu	a5,0(a1)
   130a4:	00f70023          	sb	a5,0(a4)
   130a8:	7462                	ld	s0,56(sp)
   130aa:	74c2                	ld	s1,48(sp)
   130ac:	7922                	ld	s2,40(sp)
   130ae:	7982                	ld	s3,32(sp)
   130b0:	6a62                	ld	s4,24(sp)
   130b2:	6ac2                	ld	s5,16(sp)
   130b4:	6b22                	ld	s6,8(sp)
   130b6:	6b82                	ld	s7,0(sp)
   130b8:	6121                	addi	sp,sp,64
   130ba:	8082                	ret
   130bc:	8082                	ret
   130be:	8082                	ret
   130c0:	473d                	li	a4,15
   130c2:	04c77963          	bgeu	a4,a2,13114 <memcpy+0x294>
   130c6:	01c5e733          	or	a4,a1,t3
   130ca:	8b1d                	andi	a4,a4,7
   130cc:	ff060e93          	addi	t4,a2,-16
   130d0:	1a071f63          	bnez	a4,1328e <memcpy+0x40e>
   130d4:	010eb713          	sltiu	a4,t4,16
   130d8:	00174713          	xori	a4,a4,1
   130dc:	0ff77713          	zext.b	a4,a4
   130e0:	1a070763          	beqz	a4,1328e <memcpy+0x40e>
   130e4:	004ede93          	srli	t4,t4,0x4
   130e8:	001e8313          	addi	t1,t4,1
   130ec:	872e                	mv	a4,a1
   130ee:	00873883          	ld	a7,8(a4)
   130f2:	00073803          	ld	a6,0(a4)
   130f6:	0685                	addi	a3,a3,1
   130f8:	0117b423          	sd	a7,8(a5)
   130fc:	0107b023          	sd	a6,0(a5)
   13100:	0741                	addi	a4,a4,16
   13102:	07c1                	addi	a5,a5,16
   13104:	fe66e5e3          	bltu	a3,t1,130ee <memcpy+0x26e>
   13108:	001e8793          	addi	a5,t4,1
   1310c:	0792                	slli	a5,a5,0x4
   1310e:	8a3d                	andi	a2,a2,15
   13110:	9e3e                	add	t3,t3,a5
   13112:	95be                	add	a1,a1,a5
   13114:	00867693          	andi	a3,a2,8
   13118:	00467713          	andi	a4,a2,4
   1311c:	00267793          	andi	a5,a2,2
   13120:	8a05                	andi	a2,a2,1
   13122:	ca91                	beqz	a3,13136 <memcpy+0x2b6>
   13124:	0005a803          	lw	a6,0(a1)
   13128:	41d4                	lw	a3,4(a1)
   1312a:	0e21                	addi	t3,t3,8
   1312c:	05a1                	addi	a1,a1,8
   1312e:	ff0e2c23          	sw	a6,-8(t3)
   13132:	fede2e23          	sw	a3,-4(t3)
   13136:	c711                	beqz	a4,13142 <memcpy+0x2c2>
   13138:	4198                	lw	a4,0(a1)
   1313a:	0e11                	addi	t3,t3,4
   1313c:	0591                	addi	a1,a1,4
   1313e:	feee2e23          	sw	a4,-4(t3)
   13142:	18078563          	beqz	a5,132cc <memcpy+0x44c>
   13146:	0005c783          	lbu	a5,0(a1)
   1314a:	0015c703          	lbu	a4,1(a1)
   1314e:	0589                	addi	a1,a1,2
   13150:	00fe0023          	sb	a5,0(t3)
   13154:	00ee00a3          	sb	a4,1(t3)
   13158:	002e0793          	addi	a5,t3,2
   1315c:	d22d                	beqz	a2,130be <memcpy+0x23e>
   1315e:	0005c703          	lbu	a4,0(a1)
   13162:	00e78023          	sb	a4,0(a5)
   13166:	8082                	ret
   13168:	fec60713          	addi	a4,a2,-20
   1316c:	ff077413          	andi	s0,a4,-16
   13170:	0585                	addi	a1,a1,1
   13172:	001e0493          	addi	s1,t3,1
   13176:	01140393          	addi	t2,s0,17
   1317a:	00475913          	srli	s2,a4,0x4
   1317e:	010e0023          	sb	a6,0(t3)
   13182:	93f2                	add	t2,t2,t3
   13184:	832e                	mv	t1,a1
   13186:	8726                	mv	a4,s1
   13188:	00332883          	lw	a7,3(t1)
   1318c:	00732803          	lw	a6,7(t1)
   13190:	00b32683          	lw	a3,11(t1)
   13194:	0087de1b          	srliw	t3,a5,0x8
   13198:	00f32783          	lw	a5,15(t1)
   1319c:	0188929b          	slliw	t0,a7,0x18
   131a0:	01881f9b          	slliw	t6,a6,0x18
   131a4:	01869f1b          	slliw	t5,a3,0x18
   131a8:	0088d89b          	srliw	a7,a7,0x8
   131ac:	0088581b          	srliw	a6,a6,0x8
   131b0:	0086d69b          	srliw	a3,a3,0x8
   131b4:	01879e9b          	slliw	t4,a5,0x18
   131b8:	005e6e33          	or	t3,t3,t0
   131bc:	01f8e8b3          	or	a7,a7,t6
   131c0:	01e86833          	or	a6,a6,t5
   131c4:	01d6e6b3          	or	a3,a3,t4
   131c8:	01c72023          	sw	t3,0(a4)
   131cc:	01172223          	sw	a7,4(a4)
   131d0:	01072423          	sw	a6,8(a4)
   131d4:	c754                	sw	a3,12(a4)
   131d6:	0741                	addi	a4,a4,16
   131d8:	0341                	addi	t1,t1,16
   131da:	fa7717e3          	bne	a4,t2,13188 <memcpy+0x308>
   131de:	00190793          	addi	a5,s2,1
   131e2:	0792                	slli	a5,a5,0x4
   131e4:	163d                	addi	a2,a2,-17
   131e6:	8e01                	sub	a2,a2,s0
   131e8:	00f48e33          	add	t3,s1,a5
   131ec:	95be                	add	a1,a1,a5
   131ee:	b359                	j	12f74 <memcpy+0xf4>
   131f0:	0015c683          	lbu	a3,1(a1)
   131f4:	fec60713          	addi	a4,a2,-20
   131f8:	ff077393          	andi	t2,a4,-16
   131fc:	0589                	addi	a1,a1,2
   131fe:	002e0413          	addi	s0,t3,2
   13202:	01238913          	addi	s2,t2,18
   13206:	00475493          	srli	s1,a4,0x4
   1320a:	010e0023          	sb	a6,0(t3)
   1320e:	00de00a3          	sb	a3,1(t3)
   13212:	9972                	add	s2,s2,t3
   13214:	832e                	mv	t1,a1
   13216:	8722                	mv	a4,s0
   13218:	00232883          	lw	a7,2(t1)
   1321c:	00632803          	lw	a6,6(t1)
   13220:	00a32683          	lw	a3,10(t1)
   13224:	0107de1b          	srliw	t3,a5,0x10
   13228:	00e32783          	lw	a5,14(t1)
   1322c:	0108929b          	slliw	t0,a7,0x10
   13230:	01081f9b          	slliw	t6,a6,0x10
   13234:	01069f1b          	slliw	t5,a3,0x10
   13238:	0108d89b          	srliw	a7,a7,0x10
   1323c:	0108581b          	srliw	a6,a6,0x10
   13240:	0106d69b          	srliw	a3,a3,0x10
   13244:	01079e9b          	slliw	t4,a5,0x10
   13248:	005e6e33          	or	t3,t3,t0
   1324c:	01f8e8b3          	or	a7,a7,t6
   13250:	01e86833          	or	a6,a6,t5
   13254:	01d6e6b3          	or	a3,a3,t4
   13258:	01c72023          	sw	t3,0(a4)
   1325c:	01172223          	sw	a7,4(a4)
   13260:	01072423          	sw	a6,8(a4)
   13264:	c754                	sw	a3,12(a4)
   13266:	0741                	addi	a4,a4,16
   13268:	0341                	addi	t1,t1,16
   1326a:	fb2717e3          	bne	a4,s2,13218 <memcpy+0x398>
   1326e:	00148793          	addi	a5,s1,1
   13272:	0792                	slli	a5,a5,0x4
   13274:	1639                	addi	a2,a2,-18
   13276:	40760633          	sub	a2,a2,t2
   1327a:	00f40e33          	add	t3,s0,a5
   1327e:	95be                	add	a1,a1,a5
   13280:	b9d5                	j	12f74 <memcpy+0xf4>
   13282:	873e                	mv	a4,a5
   13284:	bd29                	j	1309e <memcpy+0x21e>
   13286:	873e                	mv	a4,a5
   13288:	bbc9                	j	1305a <memcpy+0x1da>
   1328a:	8e2a                	mv	t3,a0
   1328c:	b931                	j	12ea8 <memcpy+0x28>
   1328e:	004ede93          	srli	t4,t4,0x4
   13292:	001e8f13          	addi	t5,t4,1
   13296:	0f12                	slli	t5,t5,0x4
   13298:	9f2e                	add	t5,t5,a1
   1329a:	87ae                	mv	a5,a1
   1329c:	8772                	mv	a4,t3
   1329e:	0007a303          	lw	t1,0(a5)
   132a2:	0047a883          	lw	a7,4(a5)
   132a6:	0087a803          	lw	a6,8(a5)
   132aa:	47d4                	lw	a3,12(a5)
   132ac:	00672023          	sw	t1,0(a4)
   132b0:	01172223          	sw	a7,4(a4)
   132b4:	01072423          	sw	a6,8(a4)
   132b8:	c754                	sw	a3,12(a4)
   132ba:	07c1                	addi	a5,a5,16
   132bc:	0741                	addi	a4,a4,16
   132be:	feff10e3          	bne	t5,a5,1329e <memcpy+0x41e>
   132c2:	b599                	j	13108 <memcpy+0x288>
   132c4:	87ba                	mv	a5,a4
   132c6:	bb7d                	j	13084 <memcpy+0x204>
   132c8:	87f2                	mv	a5,t3
   132ca:	b399                	j	13010 <memcpy+0x190>
   132cc:	87f2                	mv	a5,t3
   132ce:	b579                	j	1315c <memcpy+0x2dc>

00000000000132d0 <memset>:
   132d0:	c679                	beqz	a2,1339e <memset+0xce>
   132d2:	0ff5f793          	zext.b	a5,a1
   132d6:	00f50023          	sb	a5,0(a0)
   132da:	00c50733          	add	a4,a0,a2
   132de:	fef70fa3          	sb	a5,-1(a4)
   132e2:	4689                	li	a3,2
   132e4:	0ac6fd63          	bgeu	a3,a2,1339e <memset+0xce>
   132e8:	00f500a3          	sb	a5,1(a0)
   132ec:	00f50123          	sb	a5,2(a0)
   132f0:	fef70f23          	sb	a5,-2(a4)
   132f4:	fef70ea3          	sb	a5,-3(a4)
   132f8:	4699                	li	a3,6
   132fa:	0ac6f263          	bgeu	a3,a2,1339e <memset+0xce>
   132fe:	00f501a3          	sb	a5,3(a0)
   13302:	fef70e23          	sb	a5,-4(a4)
   13306:	46a1                	li	a3,8
   13308:	08c6fb63          	bgeu	a3,a2,1339e <memset+0xce>
   1330c:	0ff5f593          	zext.b	a1,a1
   13310:	0085979b          	slliw	a5,a1,0x8
   13314:	40a00733          	neg	a4,a0
   13318:	8b0d                	andi	a4,a4,3
   1331a:	9fad                	addw	a5,a5,a1
   1331c:	8e19                	sub	a2,a2,a4
   1331e:	0107959b          	slliw	a1,a5,0x10
   13322:	9fad                	addw	a5,a5,a1
   13324:	972a                	add	a4,a4,a0
   13326:	9a71                	andi	a2,a2,-4
   13328:	c31c                	sw	a5,0(a4)
   1332a:	00c705b3          	add	a1,a4,a2
   1332e:	fef5ae23          	sw	a5,-4(a1)
   13332:	06c6f663          	bgeu	a3,a2,1339e <memset+0xce>
   13336:	c35c                	sw	a5,4(a4)
   13338:	c71c                	sw	a5,8(a4)
   1333a:	fef5aa23          	sw	a5,-12(a1)
   1333e:	fef5ac23          	sw	a5,-8(a1)
   13342:	46e1                	li	a3,24
   13344:	04c6fd63          	bgeu	a3,a2,1339e <memset+0xce>
   13348:	00477813          	andi	a6,a4,4
   1334c:	c75c                	sw	a5,12(a4)
   1334e:	cb1c                	sw	a5,16(a4)
   13350:	cb5c                	sw	a5,20(a4)
   13352:	cf1c                	sw	a5,24(a4)
   13354:	0861                	addi	a6,a6,24
   13356:	02079893          	slli	a7,a5,0x20
   1335a:	02079693          	slli	a3,a5,0x20
   1335e:	0208d893          	srli	a7,a7,0x20
   13362:	fef5a223          	sw	a5,-28(a1)
   13366:	fef5a423          	sw	a5,-24(a1)
   1336a:	fef5a623          	sw	a5,-20(a1)
   1336e:	fef5a823          	sw	a5,-16(a1)
   13372:	41060633          	sub	a2,a2,a6
   13376:	47fd                	li	a5,31
   13378:	9742                	add	a4,a4,a6
   1337a:	0116e6b3          	or	a3,a3,a7
   1337e:	02c7f063          	bgeu	a5,a2,1339e <memset+0xce>
   13382:	1601                	addi	a2,a2,-32
   13384:	fe067793          	andi	a5,a2,-32
   13388:	02078793          	addi	a5,a5,32
   1338c:	97ba                	add	a5,a5,a4
   1338e:	e314                	sd	a3,0(a4)
   13390:	e714                	sd	a3,8(a4)
   13392:	eb14                	sd	a3,16(a4)
   13394:	ef14                	sd	a3,24(a4)
   13396:	02070713          	addi	a4,a4,32
   1339a:	fef71ae3          	bne	a4,a5,1338e <memset+0xbe>
   1339e:	8082                	ret

00000000000133a0 <strnlen>:
   133a0:	1101                	addi	sp,sp,-32
   133a2:	e822                	sd	s0,16(sp)
   133a4:	862e                	mv	a2,a1
   133a6:	842e                	mv	s0,a1
   133a8:	4581                	li	a1,0
   133aa:	e426                	sd	s1,8(sp)
   133ac:	ec06                	sd	ra,24(sp)
   133ae:	84aa                	mv	s1,a0
   133b0:	724000ef          	jal	ra,13ad4 <memchr>
   133b4:	c519                	beqz	a0,133c2 <strnlen+0x22>
   133b6:	60e2                	ld	ra,24(sp)
   133b8:	6442                	ld	s0,16(sp)
   133ba:	8d05                	sub	a0,a0,s1
   133bc:	64a2                	ld	s1,8(sp)
   133be:	6105                	addi	sp,sp,32
   133c0:	8082                	ret
   133c2:	60e2                	ld	ra,24(sp)
   133c4:	8522                	mv	a0,s0
   133c6:	6442                	ld	s0,16(sp)
   133c8:	64a2                	ld	s1,8(sp)
   133ca:	6105                	addi	sp,sp,32
   133cc:	8082                	ret

00000000000133ce <__lock>:
   133ce:	9cb18603          	lb	a2,-1589(gp) # 181cb <__libc+0x3>
   133d2:	872a                	mv	a4,a0
   133d4:	c269                	beqz	a2,13496 <__lock+0xc8>
   133d6:	800006b7          	lui	a3,0x80000
   133da:	4581                	li	a1,0
   133dc:	0685                	addi	a3,a3,1
   133de:	160727af          	lr.w.aqrl	a5,(a4)
   133e2:	00b79563          	bne	a5,a1,133ec <__lock+0x1e>
   133e6:	1ed7252f          	sc.w.aqrl	a0,a3,(a4)
   133ea:	f975                	bnez	a0,133de <__lock+0x10>
   133ec:	2781                	sext.w	a5,a5
   133ee:	00065463          	bgez	a2,133f6 <__lock+0x28>
   133f2:	9c0185a3          	sb	zero,-1589(gp) # 181cb <__libc+0x3>
   133f6:	c3c5                	beqz	a5,13496 <__lock+0xc8>
   133f8:	800006b7          	lui	a3,0x80000
   133fc:	45a9                	li	a1,10
   133fe:	fff6c813          	not	a6,a3
   13402:	0016861b          	addiw	a2,a3,1
   13406:	86be                	mv	a3,a5
   13408:	0007d463          	bgez	a5,13410 <__lock+0x42>
   1340c:	00f806bb          	addw	a3,a6,a5
   13410:	00d6053b          	addw	a0,a2,a3
   13414:	160727af          	lr.w.aqrl	a5,(a4)
   13418:	00d79663          	bne	a5,a3,13424 <__lock+0x56>
   1341c:	1ea728af          	sc.w.aqrl	a7,a0,(a4)
   13420:	fe089ae3          	bnez	a7,13414 <__lock+0x46>
   13424:	2781                	sext.w	a5,a5
   13426:	06f68863          	beq	a3,a5,13496 <__lock+0xc8>
   1342a:	35fd                	addiw	a1,a1,-1
   1342c:	fde9                	bnez	a1,13406 <__lock+0x38>
   1342e:	431c                	lw	a5,0(a4)
   13430:	0007861b          	sext.w	a2,a5
   13434:	2785                	addiw	a5,a5,1
   13436:	160726af          	lr.w.aqrl	a3,(a4)
   1343a:	00c69563          	bne	a3,a2,13444 <__lock+0x76>
   1343e:	1ef725af          	sc.w.aqrl	a1,a5,(a4)
   13442:	f9f5                	bnez	a1,13436 <__lock+0x68>
   13444:	2681                	sext.w	a3,a3
   13446:	fed614e3          	bne	a2,a3,1342e <__lock+0x60>
   1344a:	80000837          	lui	a6,0x80000
   1344e:	fda00313          	li	t1,-38
   13452:	fff84e13          	not	t3,a6
   13456:	86be                	mv	a3,a5
   13458:	0207d363          	bgez	a5,1347e <__lock+0xb0>
   1345c:	06200893          	li	a7,98
   13460:	853a                	mv	a0,a4
   13462:	08000593          	li	a1,128
   13466:	863e                	mv	a2,a5
   13468:	4681                	li	a3,0
   1346a:	00000073          	ecall
   1346e:	00651663          	bne	a0,t1,1347a <__lock+0xac>
   13472:	853a                	mv	a0,a4
   13474:	4581                	li	a1,0
   13476:	00000073          	ecall
   1347a:	00fe06bb          	addw	a3,t3,a5
   1347e:	00d8063b          	addw	a2,a6,a3
   13482:	160727af          	lr.w.aqrl	a5,(a4)
   13486:	00d79563          	bne	a5,a3,13490 <__lock+0xc2>
   1348a:	1ec725af          	sc.w.aqrl	a1,a2,(a4)
   1348e:	f9f5                	bnez	a1,13482 <__lock+0xb4>
   13490:	2781                	sext.w	a5,a5
   13492:	fcf692e3          	bne	a3,a5,13456 <__lock+0x88>
   13496:	8082                	ret

0000000000013498 <__unlock>:
   13498:	4118                	lw	a4,0(a0)
   1349a:	87aa                	mv	a5,a0
   1349c:	04075a63          	bgez	a4,134f0 <__unlock+0x58>
   134a0:	800005b7          	lui	a1,0x80000
   134a4:	fff5c593          	not	a1,a1
   134a8:	4398                	lw	a4,0(a5)
   134aa:	0007069b          	sext.w	a3,a4
   134ae:	9f2d                	addw	a4,a4,a1
   134b0:	1607a62f          	lr.w.aqrl	a2,(a5)
   134b4:	00d61563          	bne	a2,a3,134be <__unlock+0x26>
   134b8:	1ee7a52f          	sc.w.aqrl	a0,a4,(a5)
   134bc:	f975                	bnez	a0,134b0 <__unlock+0x18>
   134be:	0006071b          	sext.w	a4,a2
   134c2:	fee693e3          	bne	a3,a4,134a8 <__unlock+0x10>
   134c6:	80000737          	lui	a4,0x80000
   134ca:	0705                	addi	a4,a4,1
   134cc:	02e68263          	beq	a3,a4,134f0 <__unlock+0x58>
   134d0:	06200893          	li	a7,98
   134d4:	853e                	mv	a0,a5
   134d6:	08100593          	li	a1,129
   134da:	4605                	li	a2,1
   134dc:	00000073          	ecall
   134e0:	fda00713          	li	a4,-38
   134e4:	00e51663          	bne	a0,a4,134f0 <__unlock+0x58>
   134e8:	853e                	mv	a0,a5
   134ea:	4585                	li	a1,1
   134ec:	00000073          	ecall
   134f0:	8082                	ret

00000000000134f2 <__init_tp>:
   134f2:	1141                	addi	sp,sp,-16
   134f4:	e022                	sd	s0,0(sp)
   134f6:	e406                	sd	ra,8(sp)
   134f8:	842a                	mv	s0,a0
   134fa:	e108                	sd	a0,0(a0)
   134fc:	0c850513          	addi	a0,a0,200
   13500:	662000ef          	jal	ra,13b62 <__set_thread_area>
   13504:	02054f63          	bltz	a0,13542 <__init_tp+0x50>
   13508:	e501                	bnez	a0,13510 <__init_tp+0x1e>
   1350a:	4785                	li	a5,1
   1350c:	9cf18423          	sb	a5,-1592(gp) # 181c8 <__libc>
   13510:	4789                	li	a5,2
   13512:	d41c                	sw	a5,40(s0)
   13514:	06000893          	li	a7,96
   13518:	21818513          	addi	a0,gp,536 # 18a18 <__thread_list_lock>
   1351c:	00000073          	ecall
   13520:	a0018793          	addi	a5,gp,-1536 # 18200 <__libc+0x38>
   13524:	ec5c                	sd	a5,152(s0)
   13526:	07840793          	addi	a5,s0,120
   1352a:	fc3c                	sd	a5,120(s0)
   1352c:	9b81b783          	ld	a5,-1608(gp) # 181b8 <__sysinfo>
   13530:	d008                	sw	a0,32(s0)
   13532:	ec1c                	sd	a5,24(s0)
   13534:	e400                	sd	s0,8(s0)
   13536:	e800                	sd	s0,16(s0)
   13538:	4501                	li	a0,0
   1353a:	60a2                	ld	ra,8(sp)
   1353c:	6402                	ld	s0,0(sp)
   1353e:	0141                	addi	sp,sp,16
   13540:	8082                	ret
   13542:	557d                	li	a0,-1
   13544:	bfdd                	j	1353a <__init_tp+0x48>

0000000000013546 <__copy_tls>:
   13546:	7139                	addi	sp,sp,-64
   13548:	ec4e                	sd	s3,24(sp)
   1354a:	9c818993          	addi	s3,gp,-1592 # 181c8 <__libc>
   1354e:	0289b783          	ld	a5,40(s3)
   13552:	f426                	sd	s1,40(sp)
   13554:	0189b483          	ld	s1,24(s3)
   13558:	078e                	slli	a5,a5,0x3
   1355a:	f3800713          	li	a4,-200
   1355e:	14e1                	addi	s1,s1,-8
   13560:	8c9d                	sub	s1,s1,a5
   13562:	0209b783          	ld	a5,32(s3)
   13566:	8f09                	sub	a4,a4,a0
   13568:	f04a                	sd	s2,32(sp)
   1356a:	17fd                	addi	a5,a5,-1
   1356c:	8ff9                	and	a5,a5,a4
   1356e:	0109b903          	ld	s2,16(s3)
   13572:	f822                	sd	s0,48(sp)
   13574:	e456                	sd	s5,8(sp)
   13576:	94aa                	add	s1,s1,a0
   13578:	00f50433          	add	s0,a0,a5
   1357c:	6a85                	lui	s5,0x1
   1357e:	e852                	sd	s4,16(sp)
   13580:	e05a                	sd	s6,0(sp)
   13582:	fc06                	sd	ra,56(sp)
   13584:	0c840b13          	addi	s6,s0,200
   13588:	00848a13          	addi	s4,s1,8
   1358c:	800a8a93          	addi	s5,s5,-2048 # 800 <exit-0xf920>
   13590:	02091163          	bnez	s2,135b2 <__copy_tls+0x6c>
   13594:	0289b783          	ld	a5,40(s3)
   13598:	70e2                	ld	ra,56(sp)
   1359a:	8522                	mv	a0,s0
   1359c:	e09c                	sd	a5,0(s1)
   1359e:	e064                	sd	s1,192(s0)
   135a0:	7442                	ld	s0,48(sp)
   135a2:	74a2                	ld	s1,40(sp)
   135a4:	7902                	ld	s2,32(sp)
   135a6:	69e2                	ld	s3,24(sp)
   135a8:	6a42                	ld	s4,16(sp)
   135aa:	6aa2                	ld	s5,8(sp)
   135ac:	6b02                	ld	s6,0(sp)
   135ae:	6121                	addi	sp,sp,64
   135b0:	8082                	ret
   135b2:	02893783          	ld	a5,40(s2)
   135b6:	00893583          	ld	a1,8(s2)
   135ba:	0a21                	addi	s4,s4,8
   135bc:	97da                	add	a5,a5,s6
   135be:	97d6                	add	a5,a5,s5
   135c0:	fefa3c23          	sd	a5,-8(s4)
   135c4:	02893503          	ld	a0,40(s2)
   135c8:	01093603          	ld	a2,16(s2)
   135cc:	955a                	add	a0,a0,s6
   135ce:	8b3ff0ef          	jal	ra,12e80 <memcpy>
   135d2:	00093903          	ld	s2,0(s2)
   135d6:	bf6d                	j	13590 <__copy_tls+0x4a>

00000000000135d8 <__init_tls>:
   135d8:	01853e83          	ld	t4,24(a0)
   135dc:	8f418313          	addi	t1,gp,-1804 # 180f4 <__default_stacksize>
   135e0:	02853803          	ld	a6,40(a0)
   135e4:	00032583          	lw	a1,0(t1)
   135e8:	1141                	addi	sp,sp,-16
   135ea:	6474e8b7          	lui	a7,0x6474e
   135ee:	e406                	sd	ra,8(sp)
   135f0:	e022                	sd	s0,0(sp)
   135f2:	87f6                	mv	a5,t4
   135f4:	4e01                	li	t3,0
   135f6:	4701                	li	a4,0
   135f8:	4681                	li	a3,0
   135fa:	4f99                	li	t6,6
   135fc:	4289                	li	t0,2
   135fe:	00005f17          	auipc	t5,0x5
   13602:	b12f3f03          	ld	t5,-1262(t5) # 18110 <_GLOBAL_OFFSET_TABLE_+0x8>
   13606:	439d                	li	t2,7
   13608:	55188893          	addi	a7,a7,1361 # 6474e551 <__BSS_END__+0x64735999>
   1360c:	008000b7          	lui	ra,0x800
   13610:	08081c63          	bnez	a6,136a8 <__init_tls+0xd0>
   13614:	000e0463          	beqz	t3,1361c <__init_tls+0x44>
   13618:	00b32023          	sw	a1,0(t1)
   1361c:	37018793          	addi	a5,gp,880 # 18b70 <main_tls>
   13620:	9c818613          	addi	a2,gp,-1592 # 181c8 <__libc>
   13624:	ce89                	beqz	a3,1363e <__init_tls+0x66>
   13626:	6a8c                	ld	a1,16(a3)
   13628:	ea1c                	sd	a5,16(a2)
   1362a:	972e                	add	a4,a4,a1
   1362c:	e798                	sd	a4,8(a5)
   1362e:	7298                	ld	a4,32(a3)
   13630:	eb98                	sd	a4,16(a5)
   13632:	7698                	ld	a4,40(a3)
   13634:	ef98                	sd	a4,24(a5)
   13636:	7a98                	ld	a4,48(a3)
   13638:	f398                	sd	a4,32(a5)
   1363a:	4705                	li	a4,1
   1363c:	f618                	sd	a4,40(a2)
   1363e:	0187b803          	ld	a6,24(a5)
   13642:	6794                	ld	a3,8(a5)
   13644:	738c                	ld	a1,32(a5)
   13646:	00d80733          	add	a4,a6,a3
   1364a:	fff58513          	addi	a0,a1,-1 # ffffffff7fffffff <__BSS_END__+0xffffffff7ffe7447>
   1364e:	40e00733          	neg	a4,a4
   13652:	8f69                	and	a4,a4,a0
   13654:	8ee9                	and	a3,a3,a0
   13656:	9742                	add	a4,a4,a6
   13658:	ef98                	sd	a4,24(a5)
   1365a:	f794                	sd	a3,40(a5)
   1365c:	451d                	li	a0,7
   1365e:	00b56463          	bltu	a0,a1,13666 <__init_tls+0x8e>
   13662:	45a1                	li	a1,8
   13664:	f38c                	sd	a1,32(a5)
   13666:	739c                	ld	a5,32(a5)
   13668:	22018513          	addi	a0,gp,544 # 18a20 <builtin_tls>
   1366c:	0df78593          	addi	a1,a5,223
   13670:	95b6                	add	a1,a1,a3
   13672:	95ba                	add	a1,a1,a4
   13674:	99e1                	andi	a1,a1,-8
   13676:	f21c                	sd	a5,32(a2)
   13678:	ee0c                	sd	a1,24(a2)
   1367a:	15000793          	li	a5,336
   1367e:	00b7fc63          	bgeu	a5,a1,13696 <__init_tls+0xbe>
   13682:	0de00893          	li	a7,222
   13686:	4501                	li	a0,0
   13688:	460d                	li	a2,3
   1368a:	02200693          	li	a3,34
   1368e:	577d                	li	a4,-1
   13690:	4781                	li	a5,0
   13692:	00000073          	ecall
   13696:	eb1ff0ef          	jal	ra,13546 <__copy_tls>
   1369a:	e59ff0ef          	jal	ra,134f2 <__init_tp>
   1369e:	04055b63          	bgez	a0,136f4 <__init_tls+0x11c>
   136a2:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   136a6:	9002                	ebreak
   136a8:	4390                	lw	a2,0(a5)
   136aa:	01f61963          	bne	a2,t6,136bc <__init_tls+0xe4>
   136ae:	6b98                	ld	a4,16(a5)
   136b0:	40ee8733          	sub	a4,t4,a4
   136b4:	7110                	ld	a2,32(a0)
   136b6:	187d                	addi	a6,a6,-1
   136b8:	97b2                	add	a5,a5,a2
   136ba:	bf99                	j	13610 <__init_tls+0x38>
   136bc:	02560463          	beq	a2,t0,136e4 <__init_tls+0x10c>
   136c0:	02760863          	beq	a2,t2,136f0 <__init_tls+0x118>
   136c4:	ff1618e3          	bne	a2,a7,136b4 <__init_tls+0xdc>
   136c8:	7790                	ld	a2,40(a5)
   136ca:	02059413          	slli	s0,a1,0x20
   136ce:	9001                	srli	s0,s0,0x20
   136d0:	fec472e3          	bgeu	s0,a2,136b4 <__init_tls+0xdc>
   136d4:	00c0f463          	bgeu	ra,a2,136dc <__init_tls+0x104>
   136d8:	00800637          	lui	a2,0x800
   136dc:	0006059b          	sext.w	a1,a2
   136e0:	4e05                	li	t3,1
   136e2:	bfc9                	j	136b4 <__init_tls+0xdc>
   136e4:	fc0f08e3          	beqz	t5,136b4 <__init_tls+0xdc>
   136e8:	6b98                	ld	a4,16(a5)
   136ea:	40ef0733          	sub	a4,t5,a4
   136ee:	b7d9                	j	136b4 <__init_tls+0xdc>
   136f0:	86be                	mv	a3,a5
   136f2:	b7c9                	j	136b4 <__init_tls+0xdc>
   136f4:	60a2                	ld	ra,8(sp)
   136f6:	6402                	ld	s0,0(sp)
   136f8:	0141                	addi	sp,sp,16
   136fa:	8082                	ret

00000000000136fc <__errno_location>:
   136fc:	8512                	mv	a0,tp
   136fe:	f5c50513          	addi	a0,a0,-164
   13702:	8082                	ret

0000000000013704 <__strerror_l>:
   13704:	08300793          	li	a5,131
   13708:	00a7f363          	bgeu	a5,a0,1370e <__strerror_l+0xa>
   1370c:	4501                	li	a0,0
   1370e:	0506                	slli	a0,a0,0x1
   13710:	00003797          	auipc	a5,0x3
   13714:	a5078793          	addi	a5,a5,-1456 # 16160 <errmsgidx>
   13718:	97aa                	add	a5,a5,a0
   1371a:	0007d783          	lhu	a5,0(a5)
   1371e:	758c                	ld	a1,40(a1)
   13720:	00003517          	auipc	a0,0x3
   13724:	b4850513          	addi	a0,a0,-1208 # 16268 <errmsgstr>
   13728:	953e                	add	a0,a0,a5
   1372a:	a089                	j	1376c <__lctrans>

000000000001372c <strerror>:
   1372c:	8792                	mv	a5,tp
   1372e:	fd07b583          	ld	a1,-48(a5)
   13732:	bfc9                	j	13704 <__strerror_l>

0000000000013734 <_Exit>:
   13734:	87aa                	mv	a5,a0
   13736:	05e00893          	li	a7,94
   1373a:	00000073          	ecall
   1373e:	05d00893          	li	a7,93
   13742:	853e                	mv	a0,a5
   13744:	bfdd                	j	1373a <_Exit+0x6>

0000000000013746 <__syscall_ret>:
   13746:	1141                	addi	sp,sp,-16
   13748:	e022                	sd	s0,0(sp)
   1374a:	e406                	sd	ra,8(sp)
   1374c:	77fd                	lui	a5,0xfffff
   1374e:	842a                	mv	s0,a0
   13750:	00a7e663          	bltu	a5,a0,1375c <__syscall_ret+0x16>
   13754:	60a2                	ld	ra,8(sp)
   13756:	6402                	ld	s0,0(sp)
   13758:	0141                	addi	sp,sp,16
   1375a:	8082                	ret
   1375c:	fa1ff0ef          	jal	ra,136fc <__errno_location>
   13760:	4080043b          	negw	s0,s0
   13764:	c100                	sw	s0,0(a0)
   13766:	557d                	li	a0,-1
   13768:	b7f5                	j	13754 <__syscall_ret+0xe>

000000000001376a <__lctrans_impl>:
   1376a:	8082                	ret

000000000001376c <__lctrans>:
   1376c:	bffd                	j	1376a <__lctrans_impl>

000000000001376e <__lctrans_cur>:
   1376e:	8792                	mv	a5,tp
   13770:	fd07b783          	ld	a5,-48(a5) # ffffffffffffefd0 <__BSS_END__+0xfffffffffffe6418>
   13774:	778c                	ld	a1,40(a5)
   13776:	bfd5                	j	1376a <__lctrans_impl>

0000000000013778 <__fpclassifyl>:
   13778:	6721                	lui	a4,0x8
   1377a:	0305d693          	srli	a3,a1,0x30
   1377e:	177d                	addi	a4,a4,-1
   13780:	05c2                	slli	a1,a1,0x10
   13782:	8ef9                	and	a3,a3,a4
   13784:	87aa                	mv	a5,a0
   13786:	81c1                	srli	a1,a1,0x10
   13788:	e691                	bnez	a3,13794 <__fpclassifyl+0x1c>
   1378a:	8dc9                	or	a1,a1,a0
   1378c:	00b03533          	snez	a0,a1
   13790:	0509                	addi	a0,a0,2
   13792:	8082                	ret
   13794:	4511                	li	a0,4
   13796:	00e69563          	bne	a3,a4,137a0 <__fpclassifyl+0x28>
   1379a:	8ddd                	or	a1,a1,a5
   1379c:	0015b513          	seqz	a0,a1
   137a0:	8082                	ret

00000000000137a2 <__signbitl>:
   137a2:	03f5d513          	srli	a0,a1,0x3f
   137a6:	8082                	ret

00000000000137a8 <frexpl>:
   137a8:	6721                	lui	a4,0x8
   137aa:	1101                	addi	sp,sp,-32
   137ac:	0305d793          	srli	a5,a1,0x30
   137b0:	177d                	addi	a4,a4,-1
   137b2:	e822                	sd	s0,16(sp)
   137b4:	e426                	sd	s1,8(sp)
   137b6:	e04a                	sd	s2,0(sp)
   137b8:	ec06                	sd	ra,24(sp)
   137ba:	8932                	mv	s2,a2
   137bc:	00e7f633          	and	a2,a5,a4
   137c0:	84aa                	mv	s1,a0
   137c2:	842e                	mv	s0,a1
   137c4:	e629                	bnez	a2,1380e <frexpl+0x66>
   137c6:	4681                	li	a3,0
   137c8:	7ff000ef          	jal	ra,147c6 <__eqtf2>
   137cc:	cd15                	beqz	a0,13808 <frexpl+0x60>
   137ce:	00003797          	auipc	a5,0x3
   137d2:	1c278793          	addi	a5,a5,450 # 16990 <errmsgstr+0x728>
   137d6:	6390                	ld	a2,0(a5)
   137d8:	6794                	ld	a3,8(a5)
   137da:	8526                	mv	a0,s1
   137dc:	85a2                	mv	a1,s0
   137de:	076010ef          	jal	ra,14854 <__multf3>
   137e2:	864a                	mv	a2,s2
   137e4:	fc5ff0ef          	jal	ra,137a8 <frexpl>
   137e8:	00092783          	lw	a5,0(s2)
   137ec:	84aa                	mv	s1,a0
   137ee:	842e                	mv	s0,a1
   137f0:	f887879b          	addiw	a5,a5,-120
   137f4:	00f92023          	sw	a5,0(s2)
   137f8:	60e2                	ld	ra,24(sp)
   137fa:	85a2                	mv	a1,s0
   137fc:	6442                	ld	s0,16(sp)
   137fe:	6902                	ld	s2,0(sp)
   13800:	8526                	mv	a0,s1
   13802:	64a2                	ld	s1,8(sp)
   13804:	6105                	addi	sp,sp,32
   13806:	8082                	ret
   13808:	00092023          	sw	zero,0(s2)
   1380c:	b7f5                	j	137f8 <frexpl+0x50>
   1380e:	0006069b          	sext.w	a3,a2
   13812:	fee603e3          	beq	a2,a4,137f8 <frexpl+0x50>
   13816:	7771                	lui	a4,0xffffc
   13818:	2709                	addiw	a4,a4,2
   1381a:	9f35                	addw	a4,a4,a3
   1381c:	00e92023          	sw	a4,0(s2)
   13820:	7761                	lui	a4,0xffff8
   13822:	8ff9                	and	a5,a5,a4
   13824:	6711                	lui	a4,0x4
   13826:	1779                	addi	a4,a4,-2
   13828:	8fd9                	or	a5,a5,a4
   1382a:	01059413          	slli	s0,a1,0x10
   1382e:	17c2                	slli	a5,a5,0x30
   13830:	8041                	srli	s0,s0,0x10
   13832:	8c5d                	or	s0,s0,a5
   13834:	b7d1                	j	137f8 <frexpl+0x50>

0000000000013836 <wctomb>:
   13836:	c911                	beqz	a0,1384a <wctomb+0x14>
   13838:	1141                	addi	sp,sp,-16
   1383a:	4601                	li	a2,0
   1383c:	e406                	sd	ra,8(sp)
   1383e:	334000ef          	jal	ra,13b72 <wcrtomb>
   13842:	60a2                	ld	ra,8(sp)
   13844:	2501                	sext.w	a0,a0
   13846:	0141                	addi	sp,sp,16
   13848:	8082                	ret
   1384a:	4501                	li	a0,0
   1384c:	8082                	ret

000000000001384e <__lockfile>:
   1384e:	08c52783          	lw	a5,140(a0)
   13852:	2781                	sext.w	a5,a5
   13854:	8712                	mv	a4,tp
   13856:	c00006b7          	lui	a3,0xc0000
   1385a:	f5872703          	lw	a4,-168(a4) # 3f58 <exit-0xc1c8>
   1385e:	16fd                	addi	a3,a3,-1
   13860:	8ff5                	and	a5,a5,a3
   13862:	08e78263          	beq	a5,a4,138e6 <__lockfile+0x98>
   13866:	08c50793          	addi	a5,a0,140
   1386a:	4601                	li	a2,0
   1386c:	1607a6af          	lr.w.aqrl	a3,(a5)
   13870:	00c69563          	bne	a3,a2,1387a <__lockfile+0x2c>
   13874:	1ee7a5af          	sc.w.aqrl	a1,a4,(a5)
   13878:	f9f5                	bnez	a1,1386c <__lockfile+0x1e>
   1387a:	2681                	sext.w	a3,a3
   1387c:	c295                	beqz	a3,138a0 <__lockfile+0x52>
   1387e:	40000837          	lui	a6,0x40000
   13882:	01076733          	or	a4,a4,a6
   13886:	4301                	li	t1,0
   13888:	2701                	sext.w	a4,a4
   1388a:	fda00e13          	li	t3,-38
   1388e:	1607a6af          	lr.w.aqrl	a3,(a5)
   13892:	00669563          	bne	a3,t1,1389c <__lockfile+0x4e>
   13896:	1ee7a62f          	sc.w.aqrl	a2,a4,(a5)
   1389a:	fa75                	bnez	a2,1388e <__lockfile+0x40>
   1389c:	2681                	sext.w	a3,a3
   1389e:	e299                	bnez	a3,138a4 <__lockfile+0x56>
   138a0:	4505                	li	a0,1
   138a2:	8082                	ret
   138a4:	0106f5b3          	and	a1,a3,a6
   138a8:	0106e633          	or	a2,a3,a6
   138ac:	2581                	sext.w	a1,a1
   138ae:	2601                	sext.w	a2,a2
   138b0:	c185                	beqz	a1,138d0 <__lockfile+0x82>
   138b2:	06200893          	li	a7,98
   138b6:	853e                	mv	a0,a5
   138b8:	08000593          	li	a1,128
   138bc:	4681                	li	a3,0
   138be:	00000073          	ecall
   138c2:	fdc516e3          	bne	a0,t3,1388e <__lockfile+0x40>
   138c6:	853e                	mv	a0,a5
   138c8:	4581                	li	a1,0
   138ca:	00000073          	ecall
   138ce:	b7c1                	j	1388e <__lockfile+0x40>
   138d0:	1607a5af          	lr.w.aqrl	a1,(a5)
   138d4:	00d59563          	bne	a1,a3,138de <__lockfile+0x90>
   138d8:	1ec7a52f          	sc.w.aqrl	a0,a2,(a5)
   138dc:	f975                	bnez	a0,138d0 <__lockfile+0x82>
   138de:	2581                	sext.w	a1,a1
   138e0:	fad597e3          	bne	a1,a3,1388e <__lockfile+0x40>
   138e4:	b7f9                	j	138b2 <__lockfile+0x64>
   138e6:	4501                	li	a0,0
   138e8:	8082                	ret

00000000000138ea <__unlockfile>:
   138ea:	08c50713          	addi	a4,a0,140
   138ee:	4601                	li	a2,0
   138f0:	08c52783          	lw	a5,140(a0)
   138f4:	2781                	sext.w	a5,a5
   138f6:	160726af          	lr.w.aqrl	a3,(a4)
   138fa:	00f69563          	bne	a3,a5,13904 <__unlockfile+0x1a>
   138fe:	1ec725af          	sc.w.aqrl	a1,a2,(a4)
   13902:	f9f5                	bnez	a1,138f6 <__unlockfile+0xc>
   13904:	2681                	sext.w	a3,a3
   13906:	fed795e3          	bne	a5,a3,138f0 <__unlockfile+0x6>
   1390a:	83f9                	srli	a5,a5,0x1e
   1390c:	8b85                	andi	a5,a5,1
   1390e:	c38d                	beqz	a5,13930 <__unlockfile+0x46>
   13910:	06200893          	li	a7,98
   13914:	853a                	mv	a0,a4
   13916:	08100593          	li	a1,129
   1391a:	4605                	li	a2,1
   1391c:	00000073          	ecall
   13920:	fda00793          	li	a5,-38
   13924:	00f51663          	bne	a0,a5,13930 <__unlockfile+0x46>
   13928:	853a                	mv	a0,a4
   1392a:	4585                	li	a1,1
   1392c:	00000073          	ecall
   13930:	8082                	ret

0000000000013932 <__aio_close>:
   13932:	8082                	ret

0000000000013934 <__stdio_close>:
   13934:	5d28                	lw	a0,120(a0)
   13936:	1141                	addi	sp,sp,-16
   13938:	e406                	sd	ra,8(sp)
   1393a:	ff9ff0ef          	jal	ra,13932 <__aio_close>
   1393e:	03900893          	li	a7,57
   13942:	00000073          	ecall
   13946:	e01ff0ef          	jal	ra,13746 <__syscall_ret>
   1394a:	60a2                	ld	ra,8(sp)
   1394c:	2501                	sext.w	a0,a0
   1394e:	0141                	addi	sp,sp,16
   13950:	8082                	ret

0000000000013952 <__stdio_seek>:
   13952:	5d28                	lw	a0,120(a0)
   13954:	ac11                	j	13b68 <__lseek>

0000000000013956 <__stdout_write>:
   13956:	1101                	addi	sp,sp,-32
   13958:	ec06                	sd	ra,24(sp)
   1395a:	86b2                	mv	a3,a2
   1395c:	00000617          	auipc	a2,0x0
   13960:	38a60613          	addi	a2,a2,906 # 13ce6 <__stdio_write>
   13964:	e530                	sd	a2,72(a0)
   13966:	4110                	lw	a2,0(a0)
   13968:	87aa                	mv	a5,a0
   1396a:	872e                	mv	a4,a1
   1396c:	04067613          	andi	a2,a2,64
   13970:	ee09                	bnez	a2,1398a <__stdout_write+0x34>
   13972:	6595                	lui	a1,0x5
   13974:	5d28                	lw	a0,120(a0)
   13976:	48f5                	li	a7,29
   13978:	41358593          	addi	a1,a1,1043 # 5413 <exit-0xad0d>
   1397c:	0030                	addi	a2,sp,8
   1397e:	00000073          	ecall
   13982:	c501                	beqz	a0,1398a <__stdout_write+0x34>
   13984:	567d                	li	a2,-1
   13986:	08c7a823          	sw	a2,144(a5)
   1398a:	8636                	mv	a2,a3
   1398c:	85ba                	mv	a1,a4
   1398e:	853e                	mv	a0,a5
   13990:	356000ef          	jal	ra,13ce6 <__stdio_write>
   13994:	60e2                	ld	ra,24(sp)
   13996:	6105                	addi	sp,sp,32
   13998:	8082                	ret

000000000001399a <__towrite>:
   1399a:	08852783          	lw	a5,136(a0)
   1399e:	fff7871b          	addiw	a4,a5,-1
   139a2:	8fd9                	or	a5,a5,a4
   139a4:	08f52423          	sw	a5,136(a0)
   139a8:	411c                	lw	a5,0(a0)
   139aa:	0087f713          	andi	a4,a5,8
   139ae:	c711                	beqz	a4,139ba <__towrite+0x20>
   139b0:	0207e793          	ori	a5,a5,32
   139b4:	c11c                	sw	a5,0(a0)
   139b6:	557d                	li	a0,-1
   139b8:	8082                	ret
   139ba:	6d3c                	ld	a5,88(a0)
   139bc:	7138                	ld	a4,96(a0)
   139be:	00053823          	sd	zero,16(a0)
   139c2:	fd1c                	sd	a5,56(a0)
   139c4:	f51c                	sd	a5,40(a0)
   139c6:	97ba                	add	a5,a5,a4
   139c8:	00053423          	sd	zero,8(a0)
   139cc:	f11c                	sd	a5,32(a0)
   139ce:	4501                	li	a0,0
   139d0:	8082                	ret

00000000000139d2 <__towrite_needs_stdio_exit>:
   139d2:	a4c5                	j	13cb2 <__stdio_exit_needed>

00000000000139d4 <__fwritex>:
   139d4:	721c                	ld	a5,32(a2)
   139d6:	7179                	addi	sp,sp,-48
   139d8:	f022                	sd	s0,32(sp)
   139da:	e84a                	sd	s2,16(sp)
   139dc:	e44e                	sd	s3,8(sp)
   139de:	f406                	sd	ra,40(sp)
   139e0:	ec26                	sd	s1,24(sp)
   139e2:	89aa                	mv	s3,a0
   139e4:	892e                	mv	s2,a1
   139e6:	8432                	mv	s0,a2
   139e8:	c38d                	beqz	a5,13a0a <__fwritex+0x36>
   139ea:	701c                	ld	a5,32(s0)
   139ec:	7418                	ld	a4,40(s0)
   139ee:	8f99                	sub	a5,a5,a4
   139f0:	0327f363          	bgeu	a5,s2,13a16 <__fwritex+0x42>
   139f4:	643c                	ld	a5,72(s0)
   139f6:	8522                	mv	a0,s0
   139f8:	7402                	ld	s0,32(sp)
   139fa:	70a2                	ld	ra,40(sp)
   139fc:	64e2                	ld	s1,24(sp)
   139fe:	864a                	mv	a2,s2
   13a00:	85ce                	mv	a1,s3
   13a02:	6942                	ld	s2,16(sp)
   13a04:	69a2                	ld	s3,8(sp)
   13a06:	6145                	addi	sp,sp,48
   13a08:	8782                	jr	a5
   13a0a:	8532                	mv	a0,a2
   13a0c:	f8fff0ef          	jal	ra,1399a <__towrite>
   13a10:	dd69                	beqz	a0,139ea <__fwritex+0x16>
   13a12:	4501                	li	a0,0
   13a14:	a005                	j	13a34 <__fwritex+0x60>
   13a16:	09042783          	lw	a5,144(s0)
   13a1a:	84ca                	mv	s1,s2
   13a1c:	4729                	li	a4,10
   13a1e:	0207d363          	bgez	a5,13a44 <__fwritex+0x70>
   13a22:	7408                	ld	a0,40(s0)
   13a24:	8626                	mv	a2,s1
   13a26:	85ce                	mv	a1,s3
   13a28:	c58ff0ef          	jal	ra,12e80 <memcpy>
   13a2c:	741c                	ld	a5,40(s0)
   13a2e:	854a                	mv	a0,s2
   13a30:	97a6                	add	a5,a5,s1
   13a32:	f41c                	sd	a5,40(s0)
   13a34:	70a2                	ld	ra,40(sp)
   13a36:	7402                	ld	s0,32(sp)
   13a38:	64e2                	ld	s1,24(sp)
   13a3a:	6942                	ld	s2,16(sp)
   13a3c:	69a2                	ld	s3,8(sp)
   13a3e:	6145                	addi	sp,sp,48
   13a40:	8082                	ret
   13a42:	84be                	mv	s1,a5
   13a44:	c485                	beqz	s1,13a6c <__fwritex+0x98>
   13a46:	fff48793          	addi	a5,s1,-1
   13a4a:	00f986b3          	add	a3,s3,a5
   13a4e:	0006c683          	lbu	a3,0(a3) # ffffffffc0000000 <__BSS_END__+0xffffffffbffe7448>
   13a52:	fee698e3          	bne	a3,a4,13a42 <__fwritex+0x6e>
   13a56:	643c                	ld	a5,72(s0)
   13a58:	8626                	mv	a2,s1
   13a5a:	85ce                	mv	a1,s3
   13a5c:	8522                	mv	a0,s0
   13a5e:	9782                	jalr	a5
   13a60:	fc956ae3          	bltu	a0,s1,13a34 <__fwritex+0x60>
   13a64:	99a6                	add	s3,s3,s1
   13a66:	409904b3          	sub	s1,s2,s1
   13a6a:	bf65                	j	13a22 <__fwritex+0x4e>
   13a6c:	84ca                	mv	s1,s2
   13a6e:	bf55                	j	13a22 <__fwritex+0x4e>

0000000000013a70 <fwrite>:
   13a70:	7139                	addi	sp,sp,-64
   13a72:	f822                	sd	s0,48(sp)
   13a74:	f426                	sd	s1,40(sp)
   13a76:	f04a                	sd	s2,32(sp)
   13a78:	ec4e                	sd	s3,24(sp)
   13a7a:	e456                	sd	s5,8(sp)
   13a7c:	fc06                	sd	ra,56(sp)
   13a7e:	e852                	sd	s4,16(sp)
   13a80:	02c58ab3          	mul	s5,a1,a2
   13a84:	89aa                	mv	s3,a0
   13a86:	892e                	mv	s2,a1
   13a88:	84b6                	mv	s1,a3
   13a8a:	4401                	li	s0,0
   13a8c:	c191                	beqz	a1,13a90 <fwrite+0x20>
   13a8e:	8432                	mv	s0,a2
   13a90:	08c4a783          	lw	a5,140(s1)
   13a94:	4a01                	li	s4,0
   13a96:	0007c663          	bltz	a5,13aa2 <fwrite+0x32>
   13a9a:	8526                	mv	a0,s1
   13a9c:	db3ff0ef          	jal	ra,1384e <__lockfile>
   13aa0:	8a2a                	mv	s4,a0
   13aa2:	854e                	mv	a0,s3
   13aa4:	8626                	mv	a2,s1
   13aa6:	85d6                	mv	a1,s5
   13aa8:	f2dff0ef          	jal	ra,139d4 <__fwritex>
   13aac:	89aa                	mv	s3,a0
   13aae:	000a0563          	beqz	s4,13ab8 <fwrite+0x48>
   13ab2:	8526                	mv	a0,s1
   13ab4:	e37ff0ef          	jal	ra,138ea <__unlockfile>
   13ab8:	013a8463          	beq	s5,s3,13ac0 <fwrite+0x50>
   13abc:	0329d433          	divu	s0,s3,s2
   13ac0:	70e2                	ld	ra,56(sp)
   13ac2:	8522                	mv	a0,s0
   13ac4:	7442                	ld	s0,48(sp)
   13ac6:	74a2                	ld	s1,40(sp)
   13ac8:	7902                	ld	s2,32(sp)
   13aca:	69e2                	ld	s3,24(sp)
   13acc:	6a42                	ld	s4,16(sp)
   13ace:	6aa2                	ld	s5,8(sp)
   13ad0:	6121                	addi	sp,sp,64
   13ad2:	8082                	ret

0000000000013ad4 <memchr>:
   13ad4:	00757713          	andi	a4,a0,7
   13ad8:	87aa                	mv	a5,a0
   13ada:	0ff5f593          	zext.b	a1,a1
   13ade:	cb19                	beqz	a4,13af4 <memchr+0x20>
   13ae0:	ce25                	beqz	a2,13b58 <memchr+0x84>
   13ae2:	0007c703          	lbu	a4,0(a5)
   13ae6:	04b70e63          	beq	a4,a1,13b42 <memchr+0x6e>
   13aea:	0785                	addi	a5,a5,1
   13aec:	0077f713          	andi	a4,a5,7
   13af0:	167d                	addi	a2,a2,-1
   13af2:	f77d                	bnez	a4,13ae0 <memchr+0xc>
   13af4:	4501                	li	a0,0
   13af6:	c235                	beqz	a2,13b5a <memchr+0x86>
   13af8:	0007c703          	lbu	a4,0(a5)
   13afc:	04b70363          	beq	a4,a1,13b42 <memchr+0x6e>
   13b00:	00003517          	auipc	a0,0x3
   13b04:	ea053503          	ld	a0,-352(a0) # 169a0 <errmsgstr+0x738>
   13b08:	471d                	li	a4,7
   13b0a:	02a58533          	mul	a0,a1,a0
   13b0e:	02c77a63          	bgeu	a4,a2,13b42 <memchr+0x6e>
   13b12:	00003897          	auipc	a7,0x3
   13b16:	e968b883          	ld	a7,-362(a7) # 169a8 <errmsgstr+0x740>
   13b1a:	00003817          	auipc	a6,0x3
   13b1e:	e9683803          	ld	a6,-362(a6) # 169b0 <errmsgstr+0x748>
   13b22:	431d                	li	t1,7
   13b24:	a029                	j	13b2e <memchr+0x5a>
   13b26:	1661                	addi	a2,a2,-8
   13b28:	07a1                	addi	a5,a5,8
   13b2a:	02c37963          	bgeu	t1,a2,13b5c <memchr+0x88>
   13b2e:	6398                	ld	a4,0(a5)
   13b30:	8f29                	xor	a4,a4,a0
   13b32:	011706b3          	add	a3,a4,a7
   13b36:	fff74713          	not	a4,a4
   13b3a:	8f75                	and	a4,a4,a3
   13b3c:	01077733          	and	a4,a4,a6
   13b40:	d37d                	beqz	a4,13b26 <memchr+0x52>
   13b42:	853e                	mv	a0,a5
   13b44:	97b2                	add	a5,a5,a2
   13b46:	a021                	j	13b4e <memchr+0x7a>
   13b48:	0505                	addi	a0,a0,1
   13b4a:	00f50763          	beq	a0,a5,13b58 <memchr+0x84>
   13b4e:	00054703          	lbu	a4,0(a0)
   13b52:	feb71be3          	bne	a4,a1,13b48 <memchr+0x74>
   13b56:	8082                	ret
   13b58:	4501                	li	a0,0
   13b5a:	8082                	ret
   13b5c:	4501                	li	a0,0
   13b5e:	f275                	bnez	a2,13b42 <memchr+0x6e>
   13b60:	8082                	ret

0000000000013b62 <__set_thread_area>:
   13b62:	822a                	mv	tp,a0
   13b64:	4501                	li	a0,0
   13b66:	8082                	ret

0000000000013b68 <__lseek>:
   13b68:	03e00893          	li	a7,62
   13b6c:	00000073          	ecall
   13b70:	bed9                	j	13746 <__syscall_ret>

0000000000013b72 <wcrtomb>:
   13b72:	c909                	beqz	a0,13b84 <wcrtomb+0x12>
   13b74:	07f00693          	li	a3,127
   13b78:	0005879b          	sext.w	a5,a1
   13b7c:	00b6ec63          	bltu	a3,a1,13b94 <wcrtomb+0x22>
   13b80:	00b50023          	sb	a1,0(a0)
   13b84:	4505                	li	a0,1
   13b86:	8082                	ret
   13b88:	00b50023          	sb	a1,0(a0)
   13b8c:	4505                	li	a0,1
   13b8e:	60a2                	ld	ra,8(sp)
   13b90:	0141                	addi	sp,sp,16
   13b92:	8082                	ret
   13b94:	1141                	addi	sp,sp,-16
   13b96:	e406                	sd	ra,8(sp)
   13b98:	8712                	mv	a4,tp
   13b9a:	fd073703          	ld	a4,-48(a4)
   13b9e:	6318                	ld	a4,0(a4)
   13ba0:	ef11                	bnez	a4,13bbc <wcrtomb+0x4a>
   13ba2:	7749                	lui	a4,0xffff2
   13ba4:	0807071b          	addiw	a4,a4,128
   13ba8:	9fb9                	addw	a5,a5,a4
   13baa:	fcf6ffe3          	bgeu	a3,a5,13b88 <wcrtomb+0x16>
   13bae:	b4fff0ef          	jal	ra,136fc <__errno_location>
   13bb2:	05400793          	li	a5,84
   13bb6:	c11c                	sw	a5,0(a0)
   13bb8:	557d                	li	a0,-1
   13bba:	bfd1                	j	13b8e <wcrtomb+0x1c>
   13bbc:	7ff00713          	li	a4,2047
   13bc0:	02f76063          	bltu	a4,a5,13be0 <wcrtomb+0x6e>
   13bc4:	4065d79b          	sraiw	a5,a1,0x6
   13bc8:	03f5f593          	andi	a1,a1,63
   13bcc:	fc07e793          	ori	a5,a5,-64
   13bd0:	f805e593          	ori	a1,a1,-128
   13bd4:	00f50023          	sb	a5,0(a0)
   13bd8:	00b500a3          	sb	a1,1(a0)
   13bdc:	4509                	li	a0,2
   13bde:	bf45                	j	13b8e <wcrtomb+0x1c>
   13be0:	6735                	lui	a4,0xd
   13be2:	7ff70713          	addi	a4,a4,2047 # d7ff <exit-0x2921>
   13be6:	00f77763          	bgeu	a4,a5,13bf4 <wcrtomb+0x82>
   13bea:	7749                	lui	a4,0xffff2
   13bec:	9f3d                	addw	a4,a4,a5
   13bee:	6689                	lui	a3,0x2
   13bf0:	02d77863          	bgeu	a4,a3,13c20 <wcrtomb+0xae>
   13bf4:	40c5d79b          	sraiw	a5,a1,0xc
   13bf8:	fe07e793          	ori	a5,a5,-32
   13bfc:	00f50023          	sb	a5,0(a0)
   13c00:	4065d79b          	sraiw	a5,a1,0x6
   13c04:	03f7f793          	andi	a5,a5,63
   13c08:	03f5f593          	andi	a1,a1,63
   13c0c:	f807e793          	ori	a5,a5,-128
   13c10:	f805e593          	ori	a1,a1,-128
   13c14:	00f500a3          	sb	a5,1(a0)
   13c18:	00b50123          	sb	a1,2(a0)
   13c1c:	450d                	li	a0,3
   13c1e:	bf85                	j	13b8e <wcrtomb+0x1c>
   13c20:	7741                	lui	a4,0xffff0
   13c22:	9fb9                	addw	a5,a5,a4
   13c24:	00100737          	lui	a4,0x100
   13c28:	f8e7f3e3          	bgeu	a5,a4,13bae <wcrtomb+0x3c>
   13c2c:	4125d79b          	sraiw	a5,a1,0x12
   13c30:	ff07e793          	ori	a5,a5,-16
   13c34:	00f50023          	sb	a5,0(a0)
   13c38:	40c5d79b          	sraiw	a5,a1,0xc
   13c3c:	03f7f793          	andi	a5,a5,63
   13c40:	f807e793          	ori	a5,a5,-128
   13c44:	00f500a3          	sb	a5,1(a0)
   13c48:	4065d79b          	sraiw	a5,a1,0x6
   13c4c:	03f7f793          	andi	a5,a5,63
   13c50:	03f5f593          	andi	a1,a1,63
   13c54:	f807e793          	ori	a5,a5,-128
   13c58:	f805e593          	ori	a1,a1,-128
   13c5c:	00f50123          	sb	a5,2(a0)
   13c60:	00b501a3          	sb	a1,3(a0)
   13c64:	4511                	li	a0,4
   13c66:	b725                	j	13b8e <wcrtomb+0x1c>

0000000000013c68 <close_file>:
   13c68:	c521                	beqz	a0,13cb0 <close_file+0x48>
   13c6a:	08c52783          	lw	a5,140(a0)
   13c6e:	1141                	addi	sp,sp,-16
   13c70:	e022                	sd	s0,0(sp)
   13c72:	e406                	sd	ra,8(sp)
   13c74:	842a                	mv	s0,a0
   13c76:	0007c463          	bltz	a5,13c7e <close_file+0x16>
   13c7a:	bd5ff0ef          	jal	ra,1384e <__lockfile>
   13c7e:	7418                	ld	a4,40(s0)
   13c80:	7c1c                	ld	a5,56(s0)
   13c82:	00f70763          	beq	a4,a5,13c90 <close_file+0x28>
   13c86:	643c                	ld	a5,72(s0)
   13c88:	4601                	li	a2,0
   13c8a:	4581                	li	a1,0
   13c8c:	8522                	mv	a0,s0
   13c8e:	9782                	jalr	a5
   13c90:	640c                	ld	a1,8(s0)
   13c92:	681c                	ld	a5,16(s0)
   13c94:	00f58a63          	beq	a1,a5,13ca8 <close_file+0x40>
   13c98:	6838                	ld	a4,80(s0)
   13c9a:	8522                	mv	a0,s0
   13c9c:	6402                	ld	s0,0(sp)
   13c9e:	60a2                	ld	ra,8(sp)
   13ca0:	4605                	li	a2,1
   13ca2:	8d9d                	sub	a1,a1,a5
   13ca4:	0141                	addi	sp,sp,16
   13ca6:	8702                	jr	a4
   13ca8:	60a2                	ld	ra,8(sp)
   13caa:	6402                	ld	s0,0(sp)
   13cac:	0141                	addi	sp,sp,16
   13cae:	8082                	ret
   13cb0:	8082                	ret

0000000000013cb2 <__stdio_exit_needed>:
   13cb2:	1141                	addi	sp,sp,-16
   13cb4:	e022                	sd	s0,0(sp)
   13cb6:	e406                	sd	ra,8(sp)
   13cb8:	0d4000ef          	jal	ra,13d8c <__ofl_lock>
   13cbc:	6100                	ld	s0,0(a0)
   13cbe:	ec19                	bnez	s0,13cdc <__stdio_exit_needed+0x2a>
   13cc0:	3a01b503          	ld	a0,928(gp) # 18ba0 <__stderr_used>
   13cc4:	fa5ff0ef          	jal	ra,13c68 <close_file>
   13cc8:	8e81b503          	ld	a0,-1816(gp) # 180e8 <__stdout_used>
   13ccc:	f9dff0ef          	jal	ra,13c68 <close_file>
   13cd0:	6402                	ld	s0,0(sp)
   13cd2:	60a2                	ld	ra,8(sp)
   13cd4:	3a01b503          	ld	a0,928(gp) # 18ba0 <__stderr_used>
   13cd8:	0141                	addi	sp,sp,16
   13cda:	b779                	j	13c68 <close_file>
   13cdc:	8522                	mv	a0,s0
   13cde:	f8bff0ef          	jal	ra,13c68 <close_file>
   13ce2:	7820                	ld	s0,112(s0)
   13ce4:	bfe9                	j	13cbe <__stdio_exit_needed+0xc>

0000000000013ce6 <__stdio_write>:
   13ce6:	715d                	addi	sp,sp,-80
   13ce8:	7d1c                	ld	a5,56(a0)
   13cea:	f44e                	sd	s3,40(sp)
   13cec:	02853983          	ld	s3,40(a0)
   13cf0:	e0a2                	sd	s0,64(sp)
   13cf2:	fc26                	sd	s1,56(sp)
   13cf4:	40f989b3          	sub	s3,s3,a5
   13cf8:	f84a                	sd	s2,48(sp)
   13cfa:	f052                	sd	s4,32(sp)
   13cfc:	e44e                	sd	s3,8(sp)
   13cfe:	e486                	sd	ra,72(sp)
   13d00:	842a                	mv	s0,a0
   13d02:	8932                	mv	s2,a2
   13d04:	e03e                	sd	a5,0(sp)
   13d06:	e82e                	sd	a1,16(sp)
   13d08:	ec32                	sd	a2,24(sp)
   13d0a:	99b2                	add	s3,s3,a2
   13d0c:	4a09                	li	s4,2
   13d0e:	848a                	mv	s1,sp
   13d10:	5c28                	lw	a0,120(s0)
   13d12:	04200893          	li	a7,66
   13d16:	85a6                	mv	a1,s1
   13d18:	8652                	mv	a2,s4
   13d1a:	00000073          	ecall
   13d1e:	a29ff0ef          	jal	ra,13746 <__syscall_ret>
   13d22:	02a99163          	bne	s3,a0,13d44 <__stdio_write+0x5e>
   13d26:	6c3c                	ld	a5,88(s0)
   13d28:	7038                	ld	a4,96(s0)
   13d2a:	fc1c                	sd	a5,56(s0)
   13d2c:	973e                	add	a4,a4,a5
   13d2e:	f018                	sd	a4,32(s0)
   13d30:	f41c                	sd	a5,40(s0)
   13d32:	60a6                	ld	ra,72(sp)
   13d34:	6406                	ld	s0,64(sp)
   13d36:	74e2                	ld	s1,56(sp)
   13d38:	79a2                	ld	s3,40(sp)
   13d3a:	7a02                	ld	s4,32(sp)
   13d3c:	854a                	mv	a0,s2
   13d3e:	7942                	ld	s2,48(sp)
   13d40:	6161                	addi	sp,sp,80
   13d42:	8082                	ret
   13d44:	02055363          	bgez	a0,13d6a <__stdio_write+0x84>
   13d48:	401c                	lw	a5,0(s0)
   13d4a:	02043023          	sd	zero,32(s0)
   13d4e:	02043c23          	sd	zero,56(s0)
   13d52:	0207e793          	ori	a5,a5,32
   13d56:	c01c                	sw	a5,0(s0)
   13d58:	02043423          	sd	zero,40(s0)
   13d5c:	4789                	li	a5,2
   13d5e:	02fa0563          	beq	s4,a5,13d88 <__stdio_write+0xa2>
   13d62:	649c                	ld	a5,8(s1)
   13d64:	40f90933          	sub	s2,s2,a5
   13d68:	b7e9                	j	13d32 <__stdio_write+0x4c>
   13d6a:	649c                	ld	a5,8(s1)
   13d6c:	40a989b3          	sub	s3,s3,a0
   13d70:	00a7f563          	bgeu	a5,a0,13d7a <__stdio_write+0x94>
   13d74:	8d1d                	sub	a0,a0,a5
   13d76:	04c1                	addi	s1,s1,16
   13d78:	3a7d                	addiw	s4,s4,-1
   13d7a:	609c                	ld	a5,0(s1)
   13d7c:	97aa                	add	a5,a5,a0
   13d7e:	e09c                	sd	a5,0(s1)
   13d80:	649c                	ld	a5,8(s1)
   13d82:	8f89                	sub	a5,a5,a0
   13d84:	e49c                	sd	a5,8(s1)
   13d86:	b769                	j	13d10 <__stdio_write+0x2a>
   13d88:	4901                	li	s2,0
   13d8a:	b765                	j	13d32 <__stdio_write+0x4c>

0000000000013d8c <__ofl_lock>:
   13d8c:	1141                	addi	sp,sp,-16
   13d8e:	3b018513          	addi	a0,gp,944 # 18bb0 <ofl_lock>
   13d92:	e406                	sd	ra,8(sp)
   13d94:	e3aff0ef          	jal	ra,133ce <__lock>
   13d98:	60a2                	ld	ra,8(sp)
   13d9a:	3a818513          	addi	a0,gp,936 # 18ba8 <ofl_head>
   13d9e:	0141                	addi	sp,sp,16
   13da0:	8082                	ret

0000000000013da2 <__ofl_unlock>:
   13da2:	3b018513          	addi	a0,gp,944 # 18bb0 <ofl_lock>
   13da6:	ef2ff06f          	j	13498 <__unlock>

0000000000013daa <__addtf3>:
   13daa:	7179                	addi	sp,sp,-48
   13dac:	f406                	sd	ra,40(sp)
   13dae:	f022                	sd	s0,32(sp)
   13db0:	ec26                	sd	s1,24(sp)
   13db2:	e84a                	sd	s2,16(sp)
   13db4:	e44e                	sd	s3,8(sp)
   13db6:	e052                	sd	s4,0(sp)
   13db8:	002029f3          	frrm	s3
   13dbc:	58fd                	li	a7,-1
   13dbe:	0108d793          	srli	a5,a7,0x10
   13dc2:	00f5f833          	and	a6,a1,a5
   13dc6:	62a1                	lui	t0,0x8
   13dc8:	8ff5                	and	a5,a5,a3
   13dca:	fff28f13          	addi	t5,t0,-1 # 7fff <exit-0x8121>
   13dce:	0305d713          	srli	a4,a1,0x30
   13dd2:	0306d313          	srli	t1,a3,0x30
   13dd6:	03d65e13          	srli	t3,a2,0x3d
   13dda:	080e                	slli	a6,a6,0x3
   13ddc:	03d55e93          	srli	t4,a0,0x3d
   13de0:	078e                	slli	a5,a5,0x3
   13de2:	03f5d413          	srli	s0,a1,0x3f
   13de6:	92fd                	srli	a3,a3,0x3f
   13de8:	01e774b3          	and	s1,a4,t5
   13dec:	2981                	sext.w	s3,s3
   13dee:	00fe6733          	or	a4,t3,a5
   13df2:	010ee833          	or	a6,t4,a6
   13df6:	00351f93          	slli	t6,a0,0x3
   13dfa:	01e37333          	and	t1,t1,t5
   13dfe:	00361e13          	slli	t3,a2,0x3
   13e02:	1cd40e63          	beq	s0,a3,13fde <__addtf3+0x234>
   13e06:	40648ebb          	subw	t4,s1,t1
   13e0a:	000e879b          	sext.w	a5,t4
   13e0e:	16f05d63          	blez	a5,13f88 <__addtf3+0x1de>
   13e12:	22030063          	beqz	t1,14032 <__addtf3+0x288>
   13e16:	23e48863          	beq	s1,t5,14046 <__addtf3+0x29c>
   13e1a:	4685                	li	a3,1
   13e1c:	16ce                	slli	a3,a3,0x33
   13e1e:	8f55                	or	a4,a4,a3
   13e20:	07400693          	li	a3,116
   13e24:	3ef6c763          	blt	a3,a5,14212 <__addtf3+0x468>
   13e28:	03f00693          	li	a3,63
   13e2c:	56f6ca63          	blt	a3,a5,143a0 <__addtf3+0x5f6>
   13e30:	04000693          	li	a3,64
   13e34:	9e9d                	subw	a3,a3,a5
   13e36:	00d71933          	sll	s2,a4,a3
   13e3a:	00fe5633          	srl	a2,t3,a5
   13e3e:	00de16b3          	sll	a3,t3,a3
   13e42:	00c96933          	or	s2,s2,a2
   13e46:	00d036b3          	snez	a3,a3
   13e4a:	00f75733          	srl	a4,a4,a5
   13e4e:	00d96933          	or	s2,s2,a3
   13e52:	40e80833          	sub	a6,a6,a4
   13e56:	412f8933          	sub	s2,t6,s2
   13e5a:	012fbfb3          	sltu	t6,t6,s2
   13e5e:	41f80833          	sub	a6,a6,t6
   13e62:	03385793          	srli	a5,a6,0x33
   13e66:	8b85                	andi	a5,a5,1
   13e68:	2c078563          	beqz	a5,14132 <__addtf3+0x388>
   13e6c:	00d81a13          	slli	s4,a6,0xd
   13e70:	00da5a13          	srli	s4,s4,0xd
   13e74:	2e0a0f63          	beqz	s4,14172 <__addtf3+0x3c8>
   13e78:	8552                	mv	a0,s4
   13e7a:	5bb010ef          	jal	ra,15c34 <__clzdi2>
   13e7e:	3551                	addiw	a0,a0,-12
   13e80:	04000813          	li	a6,64
   13e84:	40a8083b          	subw	a6,a6,a0
   13e88:	00aa1a33          	sll	s4,s4,a0
   13e8c:	01095833          	srl	a6,s2,a6
   13e90:	01486833          	or	a6,a6,s4
   13e94:	00a91a33          	sll	s4,s2,a0
   13e98:	28954663          	blt	a0,s1,14124 <__addtf3+0x37a>
   13e9c:	9d05                	subw	a0,a0,s1
   13e9e:	0015071b          	addiw	a4,a0,1
   13ea2:	03f00793          	li	a5,63
   13ea6:	4ce7c763          	blt	a5,a4,14374 <__addtf3+0x5ca>
   13eaa:	04000793          	li	a5,64
   13eae:	9f99                	subw	a5,a5,a4
   13eb0:	00f81933          	sll	s2,a6,a5
   13eb4:	00ea56b3          	srl	a3,s4,a4
   13eb8:	00fa17b3          	sll	a5,s4,a5
   13ebc:	00d96933          	or	s2,s2,a3
   13ec0:	00f037b3          	snez	a5,a5
   13ec4:	00f96933          	or	s2,s2,a5
   13ec8:	00e85833          	srl	a6,a6,a4
   13ecc:	010965b3          	or	a1,s2,a6
   13ed0:	1e058063          	beqz	a1,140b0 <__addtf3+0x306>
   13ed4:	00797593          	andi	a1,s2,7
   13ed8:	00191693          	slli	a3,s2,0x1
   13edc:	03f95793          	srli	a5,s2,0x3f
   13ee0:	00181713          	slli	a4,a6,0x1
   13ee4:	0076f613          	andi	a2,a3,7
   13ee8:	973e                	add	a4,a4,a5
   13eea:	4781                	li	a5,0
   13eec:	ca11                	beqz	a2,13f00 <__addtf3+0x156>
   13eee:	4789                	li	a5,2
   13ef0:	6af98063          	beq	s3,a5,14590 <__addtf3+0x7e6>
   13ef4:	478d                	li	a5,3
   13ef6:	68f98263          	beq	s3,a5,1457a <__addtf3+0x7d0>
   13efa:	4785                	li	a5,1
   13efc:	66098263          	beqz	s3,14560 <__addtf3+0x7b6>
   13f00:	4685                	li	a3,1
   13f02:	03469613          	slli	a2,a3,0x34
   13f06:	8f71                	and	a4,a4,a2
   13f08:	00173613          	seqz	a2,a4
   13f0c:	4481                	li	s1,0
   13f0e:	6a058563          	beqz	a1,145b8 <__addtf3+0x80e>
   13f12:	4789                	li	a5,2
   13f14:	2cf98963          	beq	s3,a5,141e6 <__addtf3+0x43c>
   13f18:	478d                	li	a5,3
   13f1a:	2ef98263          	beq	s3,a5,141fe <__addtf3+0x454>
   13f1e:	4785                	li	a5,1
   13f20:	1e098463          	beqz	s3,14108 <__addtf3+0x35e>
   13f24:	c219                	beqz	a2,13f2a <__addtf3+0x180>
   13f26:	0027e793          	ori	a5,a5,2
   13f2a:	4685                	li	a3,1
   13f2c:	16ce                	slli	a3,a3,0x33
   13f2e:	00d876b3          	and	a3,a6,a3
   13f32:	1a068f63          	beqz	a3,140f0 <__addtf3+0x346>
   13f36:	66a1                	lui	a3,0x8
   13f38:	00148713          	addi	a4,s1,1
   13f3c:	fff68613          	addi	a2,a3,-1 # 7fff <exit-0x8121>
   13f40:	20c70863          	beq	a4,a2,14150 <__addtf3+0x3a6>
   13f44:	56fd                	li	a3,-1
   13f46:	03369593          	slli	a1,a3,0x33
   13f4a:	15fd                	addi	a1,a1,-1
   13f4c:	00b875b3          	and	a1,a6,a1
   13f50:	8f71                	and	a4,a4,a2
   13f52:	03d59513          	slli	a0,a1,0x3d
   13f56:	00395913          	srli	s2,s2,0x3
   13f5a:	818d                	srli	a1,a1,0x3
   13f5c:	82c1                	srli	a3,a3,0x10
   13f5e:	1742                	slli	a4,a4,0x30
   13f60:	01256533          	or	a0,a0,s2
   13f64:	8df5                	and	a1,a1,a3
   13f66:	9341                	srli	a4,a4,0x30
   13f68:	043e                	slli	s0,s0,0xf
   13f6a:	05c2                	slli	a1,a1,0x10
   13f6c:	8c59                	or	s0,s0,a4
   13f6e:	1442                	slli	s0,s0,0x30
   13f70:	81c1                	srli	a1,a1,0x10
   13f72:	8dc1                	or	a1,a1,s0
   13f74:	2c079163          	bnez	a5,14236 <__addtf3+0x48c>
   13f78:	70a2                	ld	ra,40(sp)
   13f7a:	7402                	ld	s0,32(sp)
   13f7c:	64e2                	ld	s1,24(sp)
   13f7e:	6942                	ld	s2,16(sp)
   13f80:	69a2                	ld	s3,8(sp)
   13f82:	6a02                	ld	s4,0(sp)
   13f84:	6145                	addi	sp,sp,48
   13f86:	8082                	ret
   13f88:	cbe9                	beqz	a5,1405a <__addtf3+0x2b0>
   13f8a:	32049f63          	bnez	s1,142c8 <__addtf3+0x51e>
   13f8e:	01f867b3          	or	a5,a6,t6
   13f92:	50078563          	beqz	a5,1449c <__addtf3+0x6f2>
   13f96:	fffece93          	not	t4,t4
   13f9a:	2e81                	sext.w	t4,t4
   13f9c:	6a0e8763          	beqz	t4,1464a <__addtf3+0x8a0>
   13fa0:	33e31c63          	bne	t1,t5,142d8 <__addtf3+0x52e>
   13fa4:	01c76e33          	or	t3,a4,t3
   13fa8:	6a0e0d63          	beqz	t3,14662 <__addtf3+0x8b8>
   13fac:	03275793          	srli	a5,a4,0x32
   13fb0:	0038d513          	srli	a0,a7,0x3
   13fb4:	0017c793          	xori	a5,a5,1
   13fb8:	03d71593          	slli	a1,a4,0x3d
   13fbc:	8b85                	andi	a5,a5,1
   13fbe:	8e69                	and	a2,a2,a0
   13fc0:	00b66533          	or	a0,a2,a1
   13fc4:	0792                	slli	a5,a5,0x4
   13fc6:	00375593          	srli	a1,a4,0x3
   13fca:	8436                	mv	s0,a3
   13fcc:	8d4d                	or	a0,a0,a1
   13fce:	c149                	beqz	a0,14050 <__addtf3+0x2a6>
   13fd0:	6721                	lui	a4,0x8
   13fd2:	4585                	li	a1,1
   13fd4:	4401                	li	s0,0
   13fd6:	177d                	addi	a4,a4,-1
   13fd8:	15be                	slli	a1,a1,0x2f
   13fda:	4501                	li	a0,0
   13fdc:	b771                	j	13f68 <__addtf3+0x1be>
   13fde:	406486bb          	subw	a3,s1,t1
   13fe2:	0006879b          	sext.w	a5,a3
   13fe6:	1af05463          	blez	a5,1418e <__addtf3+0x3e4>
   13fea:	0c030c63          	beqz	t1,140c2 <__addtf3+0x318>
   13fee:	5de48f63          	beq	s1,t5,145cc <__addtf3+0x822>
   13ff2:	4685                	li	a3,1
   13ff4:	16ce                	slli	a3,a3,0x33
   13ff6:	8f55                	or	a4,a4,a3
   13ff8:	07400693          	li	a3,116
   13ffc:	32f6c663          	blt	a3,a5,14328 <__addtf3+0x57e>
   14000:	03f00693          	li	a3,63
   14004:	44f6d763          	bge	a3,a5,14452 <__addtf3+0x6a8>
   14008:	fc07869b          	addiw	a3,a5,-64
   1400c:	04000613          	li	a2,64
   14010:	00d756b3          	srl	a3,a4,a3
   14014:	00c78a63          	beq	a5,a2,14028 <__addtf3+0x27e>
   14018:	08000613          	li	a2,128
   1401c:	40f607bb          	subw	a5,a2,a5
   14020:	00f717b3          	sll	a5,a4,a5
   14024:	00fe6e33          	or	t3,t3,a5
   14028:	01c03933          	snez	s2,t3
   1402c:	00d96933          	or	s2,s2,a3
   14030:	a601                	j	14330 <__addtf3+0x586>
   14032:	01c767b3          	or	a5,a4,t3
   14036:	2c078e63          	beqz	a5,14312 <__addtf3+0x568>
   1403a:	fffe879b          	addiw	a5,t4,-1
   1403e:	4e078363          	beqz	a5,14524 <__addtf3+0x77a>
   14042:	dde49fe3          	bne	s1,t5,13e20 <__addtf3+0x76>
   14046:	01f86fb3          	or	t6,a6,t6
   1404a:	3c0f9b63          	bnez	t6,14420 <__addtf3+0x676>
   1404e:	4781                	li	a5,0
   14050:	6721                	lui	a4,0x8
   14052:	177d                	addi	a4,a4,-1
   14054:	4581                	li	a1,0
   14056:	4501                	li	a0,0
   14058:	bf01                	j	13f68 <__addtf3+0x1be>
   1405a:	00148893          	addi	a7,s1,1
   1405e:	ffe28593          	addi	a1,t0,-2
   14062:	00b8f5b3          	and	a1,a7,a1
   14066:	22059a63          	bnez	a1,1429a <__addtf3+0x4f0>
   1406a:	01f868b3          	or	a7,a6,t6
   1406e:	01c765b3          	or	a1,a4,t3
   14072:	1a049563          	bnez	s1,1421c <__addtf3+0x472>
   14076:	4c088063          	beqz	a7,14536 <__addtf3+0x78c>
   1407a:	4c058463          	beqz	a1,14542 <__addtf3+0x798>
   1407e:	41cf8533          	sub	a0,t6,t3
   14082:	00afb5b3          	sltu	a1,t6,a0
   14086:	40e80633          	sub	a2,a6,a4
   1408a:	8e0d                	sub	a2,a2,a1
   1408c:	03365593          	srli	a1,a2,0x33
   14090:	8985                	andi	a1,a1,1
   14092:	68058f63          	beqz	a1,14730 <__addtf3+0x986>
   14096:	41fe0933          	sub	s2,t3,t6
   1409a:	41070733          	sub	a4,a4,a6
   1409e:	012e3e33          	sltu	t3,t3,s2
   140a2:	41c70833          	sub	a6,a4,t3
   140a6:	010965b3          	or	a1,s2,a6
   140aa:	8436                	mv	s0,a3
   140ac:	e20594e3          	bnez	a1,13ed4 <__addtf3+0x12a>
   140b0:	4501                	li	a0,0
   140b2:	4481                	li	s1,0
   140b4:	4781                	li	a5,0
   140b6:	05c2                	slli	a1,a1,0x10
   140b8:	03149713          	slli	a4,s1,0x31
   140bc:	81c1                	srli	a1,a1,0x10
   140be:	9345                	srli	a4,a4,0x31
   140c0:	b565                	j	13f68 <__addtf3+0x1be>
   140c2:	01c767b3          	or	a5,a4,t3
   140c6:	48078063          	beqz	a5,14546 <__addtf3+0x79c>
   140ca:	fff6879b          	addiw	a5,a3,-1
   140ce:	3e078863          	beqz	a5,144be <__addtf3+0x714>
   140d2:	f3e493e3          	bne	s1,t5,13ff8 <__addtf3+0x24e>
   140d6:	01f867b3          	or	a5,a6,t6
   140da:	dbb5                	beqz	a5,1404e <__addtf3+0x2a4>
   140dc:	03285793          	srli	a5,a6,0x32
   140e0:	0017c793          	xori	a5,a5,1
   140e4:	8b85                	andi	a5,a5,1
   140e6:	0792                	slli	a5,a5,0x4
   140e8:	6721                	lui	a4,0x8
   140ea:	897e                	mv	s2,t6
   140ec:	fff70493          	addi	s1,a4,-1 # 7fff <exit-0x8121>
   140f0:	6721                	lui	a4,0x8
   140f2:	00395513          	srli	a0,s2,0x3
   140f6:	03d81693          	slli	a3,a6,0x3d
   140fa:	177d                	addi	a4,a4,-1
   140fc:	8d55                	or	a0,a0,a3
   140fe:	00385593          	srli	a1,a6,0x3
   14102:	ece485e3          	beq	s1,a4,13fcc <__addtf3+0x222>
   14106:	bf45                	j	140b6 <__addtf3+0x30c>
   14108:	00f97713          	andi	a4,s2,15
   1410c:	4691                	li	a3,4
   1410e:	e0d70be3          	beq	a4,a3,13f24 <__addtf3+0x17a>
   14112:	00490713          	addi	a4,s2,4
   14116:	01273933          	sltu	s2,a4,s2
   1411a:	984a                	add	a6,a6,s2
   1411c:	893a                	mv	s2,a4
   1411e:	e00614e3          	bnez	a2,13f26 <__addtf3+0x17c>
   14122:	b521                	j	13f2a <__addtf3+0x180>
   14124:	57fd                	li	a5,-1
   14126:	17ce                	slli	a5,a5,0x33
   14128:	17fd                	addi	a5,a5,-1
   1412a:	8c89                	sub	s1,s1,a0
   1412c:	00f87833          	and	a6,a6,a5
   14130:	8952                	mv	s2,s4
   14132:	010965b3          	or	a1,s2,a6
   14136:	00797793          	andi	a5,s2,7
   1413a:	d8048be3          	beqz	s1,13ed0 <__addtf3+0x126>
   1413e:	4601                	li	a2,0
   14140:	dc0799e3          	bnez	a5,13f12 <__addtf3+0x168>
   14144:	4685                	li	a3,1
   14146:	16ce                	slli	a3,a3,0x33
   14148:	00d876b3          	and	a3,a6,a3
   1414c:	4781                	li	a5,0
   1414e:	b3d5                	j	13f32 <__addtf3+0x188>
   14150:	0a098e63          	beqz	s3,1420c <__addtf3+0x462>
   14154:	470d                	li	a4,3
   14156:	2ee98463          	beq	s3,a4,1443e <__addtf3+0x694>
   1415a:	4709                	li	a4,2
   1415c:	0ae98663          	beq	s3,a4,14208 <__addtf3+0x45e>
   14160:	557d                	li	a0,-1
   14162:	6721                	lui	a4,0x8
   14164:	0057e793          	ori	a5,a5,5
   14168:	00355593          	srli	a1,a0,0x3
   1416c:	ffe70493          	addi	s1,a4,-2 # 7ffe <exit-0x8122>
   14170:	b799                	j	140b6 <__addtf3+0x30c>
   14172:	854a                	mv	a0,s2
   14174:	2c1010ef          	jal	ra,15c34 <__clzdi2>
   14178:	ff45081b          	addiw	a6,a0,-12
   1417c:	03f00793          	li	a5,63
   14180:	0345051b          	addiw	a0,a0,52
   14184:	01091833          	sll	a6,s2,a6
   14188:	d0a7c8e3          	blt	a5,a0,13e98 <__addtf3+0xee>
   1418c:	b9d5                	j	13e80 <__addtf3+0xd6>
   1418e:	cfd5                	beqz	a5,1424a <__addtf3+0x4a0>
   14190:	24048a63          	beqz	s1,143e4 <__addtf3+0x63a>
   14194:	5be30863          	beq	t1,t5,14744 <__addtf3+0x99a>
   14198:	4785                	li	a5,1
   1419a:	17ce                	slli	a5,a5,0x33
   1419c:	40d006bb          	negw	a3,a3
   141a0:	00f86833          	or	a6,a6,a5
   141a4:	07400793          	li	a5,116
   141a8:	44d7c663          	blt	a5,a3,145f4 <__addtf3+0x84a>
   141ac:	03f00793          	li	a5,63
   141b0:	4cd7c963          	blt	a5,a3,14682 <__addtf3+0x8d8>
   141b4:	04000793          	li	a5,64
   141b8:	9f95                	subw	a5,a5,a3
   141ba:	00f81933          	sll	s2,a6,a5
   141be:	00dfd633          	srl	a2,t6,a3
   141c2:	00ff97b3          	sll	a5,t6,a5
   141c6:	00c96933          	or	s2,s2,a2
   141ca:	00f037b3          	snez	a5,a5
   141ce:	00d856b3          	srl	a3,a6,a3
   141d2:	00f96933          	or	s2,s2,a5
   141d6:	9736                	add	a4,a4,a3
   141d8:	9972                	add	s2,s2,t3
   141da:	01c93e33          	sltu	t3,s2,t3
   141de:	00ee0833          	add	a6,t3,a4
   141e2:	849a                	mv	s1,t1
   141e4:	aa91                	j	14338 <__addtf3+0x58e>
   141e6:	4785                	li	a5,1
   141e8:	d2040ee3          	beqz	s0,13f24 <__addtf3+0x17a>
   141ec:	00890713          	addi	a4,s2,8
   141f0:	01273933          	sltu	s2,a4,s2
   141f4:	984a                	add	a6,a6,s2
   141f6:	893a                	mv	s2,a4
   141f8:	d20617e3          	bnez	a2,13f26 <__addtf3+0x17c>
   141fc:	b33d                	j	13f2a <__addtf3+0x180>
   141fe:	4785                	li	a5,1
   14200:	d475                	beqz	s0,141ec <__addtf3+0x442>
   14202:	d20612e3          	bnez	a2,13f26 <__addtf3+0x17c>
   14206:	b315                	j	13f2a <__addtf3+0x180>
   14208:	22040d63          	beqz	s0,14442 <__addtf3+0x698>
   1420c:	0057e793          	ori	a5,a5,5
   14210:	b581                	j	14050 <__addtf3+0x2a6>
   14212:	01c76933          	or	s2,a4,t3
   14216:	01203933          	snez	s2,s2
   1421a:	b935                	j	13e56 <__addtf3+0xac>
   1421c:	2be48963          	beq	s1,t5,144ce <__addtf3+0x724>
   14220:	2de30f63          	beq	t1,t5,144fe <__addtf3+0x754>
   14224:	2a089f63          	bnez	a7,144e2 <__addtf3+0x738>
   14228:	2e059463          	bnez	a1,14510 <__addtf3+0x766>
   1422c:	0ffff5b7          	lui	a1,0xffff
   14230:	4501                	li	a0,0
   14232:	158e                	slli	a1,a1,0x23
   14234:	47c1                	li	a5,16
   14236:	0017a073          	csrs	fflags,a5
   1423a:	70a2                	ld	ra,40(sp)
   1423c:	7402                	ld	s0,32(sp)
   1423e:	64e2                	ld	s1,24(sp)
   14240:	6942                	ld	s2,16(sp)
   14242:	69a2                	ld	s3,8(sp)
   14244:	6a02                	ld	s4,0(sp)
   14246:	6145                	addi	sp,sp,48
   14248:	8082                	ret
   1424a:	00148693          	addi	a3,s1,1
   1424e:	ffe28593          	addi	a1,t0,-2
   14252:	00b6feb3          	and	t4,a3,a1
   14256:	220e9163          	bnez	t4,14478 <__addtf3+0x6ce>
   1425a:	01f866b3          	or	a3,a6,t6
   1425e:	3c049563          	bnez	s1,14628 <__addtf3+0x87e>
   14262:	01c765b3          	or	a1,a4,t3
   14266:	40068b63          	beqz	a3,1467c <__addtf3+0x8d2>
   1426a:	2c058c63          	beqz	a1,14542 <__addtf3+0x798>
   1426e:	01cf8933          	add	s2,t6,t3
   14272:	9742                	add	a4,a4,a6
   14274:	01f93fb3          	sltu	t6,s2,t6
   14278:	01f70833          	add	a6,a4,t6
   1427c:	03385793          	srli	a5,a6,0x33
   14280:	8b85                	andi	a5,a5,1
   14282:	c40785e3          	beqz	a5,13ecc <__addtf3+0x122>
   14286:	03389513          	slli	a0,a7,0x33
   1428a:	fff50793          	addi	a5,a0,-1
   1428e:	00f87833          	and	a6,a6,a5
   14292:	4485                	li	s1,1
   14294:	00797793          	andi	a5,s2,7
   14298:	b55d                	j	1413e <__addtf3+0x394>
   1429a:	41cf8933          	sub	s2,t6,t3
   1429e:	012fb633          	sltu	a2,t6,s2
   142a2:	40e80a33          	sub	s4,a6,a4
   142a6:	40ca0a33          	sub	s4,s4,a2
   142aa:	033a5613          	srli	a2,s4,0x33
   142ae:	8a05                	andi	a2,a2,1
   142b0:	1e061d63          	bnez	a2,144aa <__addtf3+0x700>
   142b4:	014965b3          	or	a1,s2,s4
   142b8:	ba059ee3          	bnez	a1,13e74 <__addtf3+0xca>
   142bc:	19f9                	addi	s3,s3,-2
   142be:	0019b413          	seqz	s0,s3
   142c2:	4501                	li	a0,0
   142c4:	4481                	li	s1,0
   142c6:	bbc5                	j	140b6 <__addtf3+0x30c>
   142c8:	cde30ee3          	beq	t1,t5,13fa4 <__addtf3+0x1fa>
   142cc:	4785                	li	a5,1
   142ce:	17ce                	slli	a5,a5,0x33
   142d0:	41d00ebb          	negw	t4,t4
   142d4:	00f86833          	or	a6,a6,a5
   142d8:	07400793          	li	a5,116
   142dc:	0fd7c763          	blt	a5,t4,143ca <__addtf3+0x620>
   142e0:	03f00793          	li	a5,63
   142e4:	31d7cd63          	blt	a5,t4,145fe <__addtf3+0x854>
   142e8:	04000793          	li	a5,64
   142ec:	41d787bb          	subw	a5,a5,t4
   142f0:	00f81933          	sll	s2,a6,a5
   142f4:	01dfd633          	srl	a2,t6,t4
   142f8:	00ff97b3          	sll	a5,t6,a5
   142fc:	00c96933          	or	s2,s2,a2
   14300:	00f037b3          	snez	a5,a5
   14304:	01d85eb3          	srl	t4,a6,t4
   14308:	00f96933          	or	s2,s2,a5
   1430c:	41d70733          	sub	a4,a4,t4
   14310:	a0c9                	j	143d2 <__addtf3+0x628>
   14312:	897e                	mv	s2,t6
   14314:	e1e49fe3          	bne	s1,t5,14132 <__addtf3+0x388>
   14318:	01f867b3          	or	a5,a6,t6
   1431c:	dc0790e3          	bnez	a5,140dc <__addtf3+0x332>
   14320:	4501                	li	a0,0
   14322:	4581                	li	a1,0
   14324:	4781                	li	a5,0
   14326:	b15d                	j	13fcc <__addtf3+0x222>
   14328:	01c76933          	or	s2,a4,t3
   1432c:	01203933          	snez	s2,s2
   14330:	997e                	add	s2,s2,t6
   14332:	01f93fb3          	sltu	t6,s2,t6
   14336:	987e                	add	a6,a6,t6
   14338:	03385793          	srli	a5,a6,0x33
   1433c:	8b85                	andi	a5,a5,1
   1433e:	de078ae3          	beqz	a5,14132 <__addtf3+0x388>
   14342:	6721                	lui	a4,0x8
   14344:	0485                	addi	s1,s1,1
   14346:	fff70793          	addi	a5,a4,-1 # 7fff <exit-0x8121>
   1434a:	24f48763          	beq	s1,a5,14598 <__addtf3+0x7ee>
   1434e:	577d                	li	a4,-1
   14350:	174e                	slli	a4,a4,0x33
   14352:	177d                	addi	a4,a4,-1
   14354:	00e87733          	and	a4,a6,a4
   14358:	00195793          	srli	a5,s2,0x1
   1435c:	00197913          	andi	s2,s2,1
   14360:	0127e7b3          	or	a5,a5,s2
   14364:	03f71913          	slli	s2,a4,0x3f
   14368:	00f96933          	or	s2,s2,a5
   1436c:	00175813          	srli	a6,a4,0x1
   14370:	8b9d                	andi	a5,a5,7
   14372:	b3f1                	j	1413e <__addtf3+0x394>
   14374:	fc15051b          	addiw	a0,a0,-63
   14378:	04000793          	li	a5,64
   1437c:	00a855b3          	srl	a1,a6,a0
   14380:	00f70963          	beq	a4,a5,14392 <__addtf3+0x5e8>
   14384:	08000793          	li	a5,128
   14388:	9f99                	subw	a5,a5,a4
   1438a:	00f81833          	sll	a6,a6,a5
   1438e:	010a6a33          	or	s4,s4,a6
   14392:	01403a33          	snez	s4,s4
   14396:	00ba65b3          	or	a1,s4,a1
   1439a:	892e                	mv	s2,a1
   1439c:	4801                	li	a6,0
   1439e:	be0d                	j	13ed0 <__addtf3+0x126>
   143a0:	fc07869b          	addiw	a3,a5,-64
   143a4:	04000613          	li	a2,64
   143a8:	00d756b3          	srl	a3,a4,a3
   143ac:	00c78a63          	beq	a5,a2,143c0 <__addtf3+0x616>
   143b0:	08000613          	li	a2,128
   143b4:	40f607bb          	subw	a5,a2,a5
   143b8:	00f717b3          	sll	a5,a4,a5
   143bc:	00fe6e33          	or	t3,t3,a5
   143c0:	01c03933          	snez	s2,t3
   143c4:	00d96933          	or	s2,s2,a3
   143c8:	b479                	j	13e56 <__addtf3+0xac>
   143ca:	01f86933          	or	s2,a6,t6
   143ce:	01203933          	snez	s2,s2
   143d2:	412e0933          	sub	s2,t3,s2
   143d6:	012e3e33          	sltu	t3,t3,s2
   143da:	41c70833          	sub	a6,a4,t3
   143de:	849a                	mv	s1,t1
   143e0:	8436                	mv	s0,a3
   143e2:	b441                	j	13e62 <__addtf3+0xb8>
   143e4:	01f867b3          	or	a5,a6,t6
   143e8:	26078f63          	beqz	a5,14666 <__addtf3+0x8bc>
   143ec:	fff6c693          	not	a3,a3
   143f0:	2681                	sext.w	a3,a3
   143f2:	2e068963          	beqz	a3,146e4 <__addtf3+0x93a>
   143f6:	dbe317e3          	bne	t1,t5,141a4 <__addtf3+0x3fa>
   143fa:	01c76e33          	or	t3,a4,t3
   143fe:	c40e08e3          	beqz	t3,1404e <__addtf3+0x2a4>
   14402:	03275793          	srli	a5,a4,0x32
   14406:	0017c793          	xori	a5,a5,1
   1440a:	0038d693          	srli	a3,a7,0x3
   1440e:	8b85                	andi	a5,a5,1
   14410:	03d71513          	slli	a0,a4,0x3d
   14414:	8ef1                	and	a3,a3,a2
   14416:	0792                	slli	a5,a5,0x4
   14418:	8d55                	or	a0,a0,a3
   1441a:	00375593          	srli	a1,a4,0x3
   1441e:	b67d                	j	13fcc <__addtf3+0x222>
   14420:	03285793          	srli	a5,a6,0x32
   14424:	0038d713          	srli	a4,a7,0x3
   14428:	0017c793          	xori	a5,a5,1
   1442c:	8d79                	and	a0,a0,a4
   1442e:	8b85                	andi	a5,a5,1
   14430:	03d81713          	slli	a4,a6,0x3d
   14434:	0792                	slli	a5,a5,0x4
   14436:	8d59                	or	a0,a0,a4
   14438:	00385593          	srli	a1,a6,0x3
   1443c:	be41                	j	13fcc <__addtf3+0x222>
   1443e:	dc0407e3          	beqz	s0,1420c <__addtf3+0x462>
   14442:	557d                	li	a0,-1
   14444:	0057e793          	ori	a5,a5,5
   14448:	00355593          	srli	a1,a0,0x3
   1444c:	ffe68493          	addi	s1,a3,-2
   14450:	b19d                	j	140b6 <__addtf3+0x30c>
   14452:	04000693          	li	a3,64
   14456:	9e9d                	subw	a3,a3,a5
   14458:	00d71933          	sll	s2,a4,a3
   1445c:	00fe5633          	srl	a2,t3,a5
   14460:	00de16b3          	sll	a3,t3,a3
   14464:	00c96933          	or	s2,s2,a2
   14468:	00d036b3          	snez	a3,a3
   1446c:	00f75733          	srl	a4,a4,a5
   14470:	00d96933          	or	s2,s2,a3
   14474:	983a                	add	a6,a6,a4
   14476:	bd6d                	j	14330 <__addtf3+0x586>
   14478:	23e68a63          	beq	a3,t5,146ac <__addtf3+0x902>
   1447c:	01cf87b3          	add	a5,t6,t3
   14480:	9742                	add	a4,a4,a6
   14482:	01f7bfb3          	sltu	t6,a5,t6
   14486:	977e                	add	a4,a4,t6
   14488:	8385                	srli	a5,a5,0x1
   1448a:	03f71913          	slli	s2,a4,0x3f
   1448e:	00f96933          	or	s2,s2,a5
   14492:	00175813          	srli	a6,a4,0x1
   14496:	8b9d                	andi	a5,a5,7
   14498:	84b6                	mv	s1,a3
   1449a:	b155                	j	1413e <__addtf3+0x394>
   1449c:	23e30763          	beq	t1,t5,146ca <__addtf3+0x920>
   144a0:	883a                	mv	a6,a4
   144a2:	8972                	mv	s2,t3
   144a4:	849a                	mv	s1,t1
   144a6:	8436                	mv	s0,a3
   144a8:	b169                	j	14132 <__addtf3+0x388>
   144aa:	41fe0933          	sub	s2,t3,t6
   144ae:	41070a33          	sub	s4,a4,a6
   144b2:	012e3e33          	sltu	t3,t3,s2
   144b6:	41ca0a33          	sub	s4,s4,t3
   144ba:	8436                	mv	s0,a3
   144bc:	ba65                	j	13e74 <__addtf3+0xca>
   144be:	01cf8933          	add	s2,t6,t3
   144c2:	9742                	add	a4,a4,a6
   144c4:	01f93fb3          	sltu	t6,s2,t6
   144c8:	01f70833          	add	a6,a4,t6
   144cc:	b5b5                	j	14338 <__addtf3+0x58e>
   144ce:	02088663          	beqz	a7,144fa <__addtf3+0x750>
   144d2:	03285793          	srli	a5,a6,0x32
   144d6:	0017c793          	xori	a5,a5,1
   144da:	8b85                	andi	a5,a5,1
   144dc:	0792                	slli	a5,a5,0x4
   144de:	02930063          	beq	t1,s1,144fe <__addtf3+0x754>
   144e2:	ae0597e3          	bnez	a1,13fd0 <__addtf3+0x226>
   144e6:	00351693          	slli	a3,a0,0x3
   144ea:	03d81713          	slli	a4,a6,0x3d
   144ee:	828d                	srli	a3,a3,0x3
   144f0:	00d76533          	or	a0,a4,a3
   144f4:	00385593          	srli	a1,a6,0x3
   144f8:	bcd1                	j	13fcc <__addtf3+0x222>
   144fa:	d29317e3          	bne	t1,s1,14228 <__addtf3+0x47e>
   144fe:	d20583e3          	beqz	a1,14224 <__addtf3+0x47a>
   14502:	03275593          	srli	a1,a4,0x32
   14506:	8985                	andi	a1,a1,1
   14508:	e191                	bnez	a1,1450c <__addtf3+0x762>
   1450a:	47c1                	li	a5,16
   1450c:	ac0892e3          	bnez	a7,13fd0 <__addtf3+0x226>
   14510:	060e                	slli	a2,a2,0x3
   14512:	03d71593          	slli	a1,a4,0x3d
   14516:	820d                	srli	a2,a2,0x3
   14518:	00b66533          	or	a0,a2,a1
   1451c:	8436                	mv	s0,a3
   1451e:	00375593          	srli	a1,a4,0x3
   14522:	b46d                	j	13fcc <__addtf3+0x222>
   14524:	41cf8933          	sub	s2,t6,t3
   14528:	40e80733          	sub	a4,a6,a4
   1452c:	012fbfb3          	sltu	t6,t6,s2
   14530:	41f70833          	sub	a6,a4,t6
   14534:	b23d                	j	13e62 <__addtf3+0xb8>
   14536:	12058e63          	beqz	a1,14672 <__addtf3+0x8c8>
   1453a:	4581                	li	a1,0
   1453c:	883a                	mv	a6,a4
   1453e:	8ff2                	mv	t6,t3
   14540:	8436                	mv	s0,a3
   14542:	897e                	mv	s2,t6
   14544:	ba51                	j	13ed8 <__addtf3+0x12e>
   14546:	897e                	mv	s2,t6
   14548:	bfe495e3          	bne	s1,t5,14132 <__addtf3+0x388>
   1454c:	01f867b3          	or	a5,a6,t6
   14550:	dc0788e3          	beqz	a5,14320 <__addtf3+0x576>
   14554:	03285793          	srli	a5,a6,0x32
   14558:	0017c793          	xori	a5,a5,1
   1455c:	0792                	slli	a5,a5,0x4
   1455e:	b669                	j	140e8 <__addtf3+0x33e>
   14560:	00f6f613          	andi	a2,a3,15
   14564:	4511                	li	a0,4
   14566:	98a60de3          	beq	a2,a0,13f00 <__addtf3+0x156>
   1456a:	ffc6b693          	sltiu	a3,a3,-4
   1456e:	0016c693          	xori	a3,a3,1
   14572:	1682                	slli	a3,a3,0x20
   14574:	9281                	srli	a3,a3,0x20
   14576:	9736                	add	a4,a4,a3
   14578:	b261                	j	13f00 <__addtf3+0x156>
   1457a:	4785                	li	a5,1
   1457c:	980412e3          	bnez	s0,13f00 <__addtf3+0x156>
   14580:	ff86b693          	sltiu	a3,a3,-8
   14584:	0016c693          	xori	a3,a3,1
   14588:	1682                	slli	a3,a3,0x20
   1458a:	9281                	srli	a3,a3,0x20
   1458c:	9736                	add	a4,a4,a3
   1458e:	ba8d                	j	13f00 <__addtf3+0x156>
   14590:	4785                	li	a5,1
   14592:	960407e3          	beqz	s0,13f00 <__addtf3+0x156>
   14596:	b7ed                	j	14580 <__addtf3+0x7d6>
   14598:	02098863          	beqz	s3,145c8 <__addtf3+0x81e>
   1459c:	478d                	li	a5,3
   1459e:	1cf98763          	beq	s3,a5,1476c <__addtf3+0x9c2>
   145a2:	4689                	li	a3,2
   145a4:	4795                	li	a5,5
   145a6:	bad99de3          	bne	s3,a3,14160 <__addtf3+0x3b6>
   145aa:	aa0413e3          	bnez	s0,14050 <__addtf3+0x2a6>
   145ae:	587d                	li	a6,-1
   145b0:	597d                	li	s2,-1
   145b2:	ffe70493          	addi	s1,a4,-2
   145b6:	ba95                	j	13f2a <__addtf3+0x180>
   145b8:	16ce                	slli	a3,a3,0x33
   145ba:	00d876b3          	and	a3,a6,a3
   145be:	96071ae3          	bnez	a4,13f32 <__addtf3+0x188>
   145c2:	960788e3          	beqz	a5,13f32 <__addtf3+0x188>
   145c6:	b285                	j	13f26 <__addtf3+0x17c>
   145c8:	4795                	li	a5,5
   145ca:	b459                	j	14050 <__addtf3+0x2a6>
   145cc:	01f86fb3          	or	t6,a6,t6
   145d0:	a60f8fe3          	beqz	t6,1404e <__addtf3+0x2a4>
   145d4:	03285793          	srli	a5,a6,0x32
   145d8:	0017c793          	xori	a5,a5,1
   145dc:	0038d693          	srli	a3,a7,0x3
   145e0:	8b85                	andi	a5,a5,1
   145e2:	03d81713          	slli	a4,a6,0x3d
   145e6:	8ee9                	and	a3,a3,a0
   145e8:	0792                	slli	a5,a5,0x4
   145ea:	00d76533          	or	a0,a4,a3
   145ee:	00385593          	srli	a1,a6,0x3
   145f2:	bae9                	j	13fcc <__addtf3+0x222>
   145f4:	01f86933          	or	s2,a6,t6
   145f8:	01203933          	snez	s2,s2
   145fc:	bef1                	j	141d8 <__addtf3+0x42e>
   145fe:	fc0e879b          	addiw	a5,t4,-64
   14602:	04000613          	li	a2,64
   14606:	00f857b3          	srl	a5,a6,a5
   1460a:	00ce8a63          	beq	t4,a2,1461e <__addtf3+0x874>
   1460e:	08000613          	li	a2,128
   14612:	41d6063b          	subw	a2,a2,t4
   14616:	00c81633          	sll	a2,a6,a2
   1461a:	00cfefb3          	or	t6,t6,a2
   1461e:	01f03933          	snez	s2,t6
   14622:	00f96933          	or	s2,s2,a5
   14626:	b375                	j	143d2 <__addtf3+0x628>
   14628:	0de48763          	beq	s1,t5,146f6 <__addtf3+0x94c>
   1462c:	17e30863          	beq	t1,t5,1479c <__addtf3+0x9f2>
   14630:	c6fd                	beqz	a3,1471e <__addtf3+0x974>
   14632:	01c76e33          	or	t3,a4,t3
   14636:	980e1de3          	bnez	t3,13fd0 <__addtf3+0x226>
   1463a:	050e                	slli	a0,a0,0x3
   1463c:	810d                	srli	a0,a0,0x3
   1463e:	03d81713          	slli	a4,a6,0x3d
   14642:	8d59                	or	a0,a0,a4
   14644:	00385593          	srli	a1,a6,0x3
   14648:	b251                	j	13fcc <__addtf3+0x222>
   1464a:	41fe0933          	sub	s2,t3,t6
   1464e:	41070733          	sub	a4,a4,a6
   14652:	012e3e33          	sltu	t3,t3,s2
   14656:	41c70833          	sub	a6,a4,t3
   1465a:	849a                	mv	s1,t1
   1465c:	8436                	mv	s0,a3
   1465e:	805ff06f          	j	13e62 <__addtf3+0xb8>
   14662:	8436                	mv	s0,a3
   14664:	b2ed                	j	1404e <__addtf3+0x2a4>
   14666:	11e30c63          	beq	t1,t5,1477e <__addtf3+0x9d4>
   1466a:	883a                	mv	a6,a4
   1466c:	8972                	mv	s2,t3
   1466e:	849a                	mv	s1,t1
   14670:	b4c9                	j	14132 <__addtf3+0x388>
   14672:	19f9                	addi	s3,s3,-2
   14674:	0019b413          	seqz	s0,s3
   14678:	4501                	li	a0,0
   1467a:	bc35                	j	140b6 <__addtf3+0x30c>
   1467c:	883a                	mv	a6,a4
   1467e:	8972                	mv	s2,t3
   14680:	b881                	j	13ed0 <__addtf3+0x126>
   14682:	fc06879b          	addiw	a5,a3,-64
   14686:	04000613          	li	a2,64
   1468a:	00f857b3          	srl	a5,a6,a5
   1468e:	00c68a63          	beq	a3,a2,146a2 <__addtf3+0x8f8>
   14692:	08000613          	li	a2,128
   14696:	40d606bb          	subw	a3,a2,a3
   1469a:	00d816b3          	sll	a3,a6,a3
   1469e:	00dfefb3          	or	t6,t6,a3
   146a2:	01f03933          	snez	s2,t6
   146a6:	00f96933          	or	s2,s2,a5
   146aa:	b63d                	j	141d8 <__addtf3+0x42e>
   146ac:	f0098ee3          	beqz	s3,145c8 <__addtf3+0x81e>
   146b0:	478d                	li	a5,3
   146b2:	10f98263          	beq	s3,a5,147b6 <__addtf3+0xa0c>
   146b6:	4709                	li	a4,2
   146b8:	4795                	li	a5,5
   146ba:	aae993e3          	bne	s3,a4,14160 <__addtf3+0x3b6>
   146be:	980419e3          	bnez	s0,14050 <__addtf3+0x2a6>
   146c2:	587d                	li	a6,-1
   146c4:	597d                	li	s2,-1
   146c6:	84ae                	mv	s1,a1
   146c8:	b08d                	j	13f2a <__addtf3+0x180>
   146ca:	01c767b3          	or	a5,a4,t3
   146ce:	c7e9                	beqz	a5,14798 <__addtf3+0x9ee>
   146d0:	03275793          	srli	a5,a4,0x32
   146d4:	0017c793          	xori	a5,a5,1
   146d8:	8b85                	andi	a5,a5,1
   146da:	0792                	slli	a5,a5,0x4
   146dc:	883a                	mv	a6,a4
   146de:	8ff2                	mv	t6,t3
   146e0:	8436                	mv	s0,a3
   146e2:	b419                	j	140e8 <__addtf3+0x33e>
   146e4:	01cf8933          	add	s2,t6,t3
   146e8:	9742                	add	a4,a4,a6
   146ea:	01c93e33          	sltu	t3,s2,t3
   146ee:	01c70833          	add	a6,a4,t3
   146f2:	849a                	mv	s1,t1
   146f4:	b191                	j	14338 <__addtf3+0x58e>
   146f6:	cacd                	beqz	a3,147a8 <__addtf3+0x9fe>
   146f8:	03285793          	srli	a5,a6,0x32
   146fc:	0017c793          	xori	a5,a5,1
   14700:	8b85                	andi	a5,a5,1
   14702:	0792                	slli	a5,a5,0x4
   14704:	f29317e3          	bne	t1,s1,14632 <__addtf3+0x888>
   14708:	01c76e33          	or	t3,a4,t3
   1470c:	f20e07e3          	beqz	t3,1463a <__addtf3+0x890>
   14710:	03275593          	srli	a1,a4,0x32
   14714:	8985                	andi	a1,a1,1
   14716:	e191                	bnez	a1,1471a <__addtf3+0x970>
   14718:	47c1                	li	a5,16
   1471a:	8a069be3          	bnez	a3,13fd0 <__addtf3+0x226>
   1471e:	060e                	slli	a2,a2,0x3
   14720:	820d                	srli	a2,a2,0x3
   14722:	03d71693          	slli	a3,a4,0x3d
   14726:	00d66533          	or	a0,a2,a3
   1472a:	00375593          	srli	a1,a4,0x3
   1472e:	b879                	j	13fcc <__addtf3+0x222>
   14730:	00c565b3          	or	a1,a0,a2
   14734:	dd9d                	beqz	a1,14672 <__addtf3+0x8c8>
   14736:	8faa                	mv	t6,a0
   14738:	00757593          	andi	a1,a0,7
   1473c:	8832                	mv	a6,a2
   1473e:	897e                	mv	s2,t6
   14740:	f98ff06f          	j	13ed8 <__addtf3+0x12e>
   14744:	01c76e33          	or	t3,a4,t3
   14748:	900e03e3          	beqz	t3,1404e <__addtf3+0x2a4>
   1474c:	03275793          	srli	a5,a4,0x32
   14750:	0038d513          	srli	a0,a7,0x3
   14754:	0017c793          	xori	a5,a5,1
   14758:	8b85                	andi	a5,a5,1
   1475a:	8e69                	and	a2,a2,a0
   1475c:	03d71693          	slli	a3,a4,0x3d
   14760:	0792                	slli	a5,a5,0x4
   14762:	00d66533          	or	a0,a2,a3
   14766:	00375593          	srli	a1,a4,0x3
   1476a:	b08d                	j	13fcc <__addtf3+0x222>
   1476c:	e4040ee3          	beqz	s0,145c8 <__addtf3+0x81e>
   14770:	ffe70493          	addi	s1,a4,-2
   14774:	4795                	li	a5,5
   14776:	587d                	li	a6,-1
   14778:	597d                	li	s2,-1
   1477a:	fb0ff06f          	j	13f2a <__addtf3+0x180>
   1477e:	01c767b3          	or	a5,a4,t3
   14782:	b8078fe3          	beqz	a5,14320 <__addtf3+0x576>
   14786:	03275793          	srli	a5,a4,0x32
   1478a:	0017c793          	xori	a5,a5,1
   1478e:	8b85                	andi	a5,a5,1
   14790:	0792                	slli	a5,a5,0x4
   14792:	883a                	mv	a6,a4
   14794:	8ff2                	mv	t6,t3
   14796:	ba89                	j	140e8 <__addtf3+0x33e>
   14798:	8436                	mv	s0,a3
   1479a:	b659                	j	14320 <__addtf3+0x576>
   1479c:	01c76e33          	or	t3,a4,t3
   147a0:	f60e18e3          	bnez	t3,14710 <__addtf3+0x966>
   147a4:	dead                	beqz	a3,1471e <__addtf3+0x974>
   147a6:	bd51                	j	1463a <__addtf3+0x890>
   147a8:	f6931be3          	bne	t1,s1,1471e <__addtf3+0x974>
   147ac:	01c76e33          	or	t3,a4,t3
   147b0:	f60e10e3          	bnez	t3,14710 <__addtf3+0x966>
   147b4:	b7ad                	j	1471e <__addtf3+0x974>
   147b6:	e00409e3          	beqz	s0,145c8 <__addtf3+0x81e>
   147ba:	84ae                	mv	s1,a1
   147bc:	4795                	li	a5,5
   147be:	587d                	li	a6,-1
   147c0:	597d                	li	s2,-1
   147c2:	f68ff06f          	j	13f2a <__addtf3+0x180>

00000000000147c6 <__eqtf2>:
   147c6:	832a                	mv	t1,a0
   147c8:	002027f3          	frrm	a5
   147cc:	6721                	lui	a4,0x8
   147ce:	177d                	addi	a4,a4,-1
   147d0:	0305d813          	srli	a6,a1,0x30
   147d4:	57fd                	li	a5,-1
   147d6:	83c1                	srli	a5,a5,0x10
   147d8:	0306d893          	srli	a7,a3,0x30
   147dc:	00e87833          	and	a6,a6,a4
   147e0:	00f5fe33          	and	t3,a1,a5
   147e4:	00e8f8b3          	and	a7,a7,a4
   147e8:	8ff5                	and	a5,a5,a3
   147ea:	91fd                	srli	a1,a1,0x3f
   147ec:	92fd                	srli	a3,a3,0x3f
   147ee:	02e80063          	beq	a6,a4,1480e <__eqtf2+0x48>
   147f2:	00e88663          	beq	a7,a4,147fe <__eqtf2+0x38>
   147f6:	4505                	li	a0,1
   147f8:	03180463          	beq	a6,a7,14820 <__eqtf2+0x5a>
   147fc:	8082                	ret
   147fe:	8e5d                	or	a2,a2,a5
   14800:	c609                	beqz	a2,1480a <__eqtf2+0x44>
   14802:	93bd                	srli	a5,a5,0x2f
   14804:	e399                	bnez	a5,1480a <__eqtf2+0x44>
   14806:	00186073          	csrsi	fflags,16
   1480a:	4505                	li	a0,1
   1480c:	8082                	ret
   1480e:	00ae6733          	or	a4,t3,a0
   14812:	e71d                	bnez	a4,14840 <__eqtf2+0x7a>
   14814:	4505                	li	a0,1
   14816:	ff0893e3          	bne	a7,a6,147fc <__eqtf2+0x36>
   1481a:	00c7e733          	or	a4,a5,a2
   1481e:	f375                	bnez	a4,14802 <__eqtf2+0x3c>
   14820:	4505                	li	a0,1
   14822:	fcfe1de3          	bne	t3,a5,147fc <__eqtf2+0x36>
   14826:	fcc31be3          	bne	t1,a2,147fc <__eqtf2+0x36>
   1482a:	4501                	li	a0,0
   1482c:	fcd588e3          	beq	a1,a3,147fc <__eqtf2+0x36>
   14830:	4505                	li	a0,1
   14832:	fc0815e3          	bnez	a6,147fc <__eqtf2+0x36>
   14836:	006e6e33          	or	t3,t3,t1
   1483a:	01c03533          	snez	a0,t3
   1483e:	8082                	ret
   14840:	02fe5e13          	srli	t3,t3,0x2f
   14844:	fc0e01e3          	beqz	t3,14806 <__eqtf2+0x40>
   14848:	4505                	li	a0,1
   1484a:	fb0899e3          	bne	a7,a6,147fc <__eqtf2+0x36>
   1484e:	8e5d                	or	a2,a2,a5
   14850:	fa4d                	bnez	a2,14802 <__eqtf2+0x3c>
   14852:	8082                	ret

0000000000014854 <__multf3>:
   14854:	7159                	addi	sp,sp,-112
   14856:	f0a2                	sd	s0,96(sp)
   14858:	e8ca                	sd	s2,80(sp)
   1485a:	ec66                	sd	s9,24(sp)
   1485c:	f486                	sd	ra,104(sp)
   1485e:	eca6                	sd	s1,88(sp)
   14860:	e4ce                	sd	s3,72(sp)
   14862:	e0d2                	sd	s4,64(sp)
   14864:	fc56                	sd	s5,56(sp)
   14866:	f85a                	sd	s6,48(sp)
   14868:	f45e                	sd	s7,40(sp)
   1486a:	f062                	sd	s8,32(sp)
   1486c:	e86a                	sd	s10,16(sp)
   1486e:	e46e                	sd	s11,8(sp)
   14870:	842a                	mv	s0,a0
   14872:	8cb2                	mv	s9,a2
   14874:	8936                	mv	s2,a3
   14876:	00202a73          	frrm	s4
   1487a:	6721                	lui	a4,0x8
   1487c:	0305d793          	srli	a5,a1,0x30
   14880:	177d                	addi	a4,a4,-1
   14882:	01059a93          	slli	s5,a1,0x10
   14886:	8ff9                	and	a5,a5,a4
   14888:	2a01                	sext.w	s4,s4
   1488a:	010ada93          	srli	s5,s5,0x10
   1488e:	03f5dc13          	srli	s8,a1,0x3f
   14892:	38078063          	beqz	a5,14c12 <__multf3+0x3be>
   14896:	0007881b          	sext.w	a6,a5
   1489a:	30e78a63          	beq	a5,a4,14bae <__multf3+0x35a>
   1489e:	0a8e                	slli	s5,s5,0x3
   148a0:	03d55713          	srli	a4,a0,0x3d
   148a4:	01576733          	or	a4,a4,s5
   148a8:	7871                	lui	a6,0xffffc
   148aa:	4a85                	li	s5,1
   148ac:	1ace                	slli	s5,s5,0x33
   148ae:	0805                	addi	a6,a6,1
   148b0:	01576ab3          	or	s5,a4,s5
   148b4:	00351b93          	slli	s7,a0,0x3
   148b8:	01078db3          	add	s11,a5,a6
   148bc:	4481                	li	s1,0
   148be:	4d01                	li	s10,0
   148c0:	4981                	li	s3,0
   148c2:	6721                	lui	a4,0x8
   148c4:	03095693          	srli	a3,s2,0x30
   148c8:	fff70793          	addi	a5,a4,-1 # 7fff <exit-0x8121>
   148cc:	01091413          	slli	s0,s2,0x10
   148d0:	8efd                	and	a3,a3,a5
   148d2:	8b66                	mv	s6,s9
   148d4:	8041                	srli	s0,s0,0x10
   148d6:	03f95913          	srli	s2,s2,0x3f
   148da:	2e068463          	beqz	a3,14bc2 <__multf3+0x36e>
   148de:	0006851b          	sext.w	a0,a3
   148e2:	04f68163          	beq	a3,a5,14924 <__multf3+0xd0>
   148e6:	040e                	slli	s0,s0,0x3
   148e8:	03dcd793          	srli	a5,s9,0x3d
   148ec:	7571                	lui	a0,0xffffc
   148ee:	8fc1                	or	a5,a5,s0
   148f0:	0505                	addi	a0,a0,1
   148f2:	4405                	li	s0,1
   148f4:	9536                	add	a0,a0,a3
   148f6:	144e                	slli	s0,s0,0x33
   148f8:	8c5d                	or	s0,s0,a5
   148fa:	956e                	add	a0,a0,s11
   148fc:	012c47b3          	xor	a5,s8,s2
   14900:	4729                	li	a4,10
   14902:	003c9b13          	slli	s6,s9,0x3
   14906:	4581                	li	a1,0
   14908:	863e                	mv	a2,a5
   1490a:	00150813          	addi	a6,a0,1 # ffffffffffffc001 <__BSS_END__+0xfffffffffffe3449>
   1490e:	02975c63          	bge	a4,s1,14946 <__multf3+0xf2>
   14912:	47ad                	li	a5,11
   14914:	8662                	mv	a2,s8
   14916:	0af49763          	bne	s1,a5,149c4 <__multf3+0x170>
   1491a:	864a                	mv	a2,s2
   1491c:	8aa2                	mv	s5,s0
   1491e:	8bda                	mv	s7,s6
   14920:	8d2e                	mv	s10,a1
   14922:	a04d                	j	149c4 <__multf3+0x170>
   14924:	008ce7b3          	or	a5,s9,s0
   14928:	956e                	add	a0,a0,s11
   1492a:	e7b5                	bnez	a5,14996 <__multf3+0x142>
   1492c:	012c47b3          	xor	a5,s8,s2
   14930:	0024e493          	ori	s1,s1,2
   14934:	45a9                	li	a1,10
   14936:	863e                	mv	a2,a5
   14938:	00ed8833          	add	a6,s11,a4
   1493c:	4401                	li	s0,0
   1493e:	4b01                	li	s6,0
   14940:	3a95cd63          	blt	a1,s1,14cfa <__multf3+0x4a6>
   14944:	4589                	li	a1,2
   14946:	4709                	li	a4,2
   14948:	06974863          	blt	a4,s1,149b8 <__multf3+0x164>
   1494c:	14fd                	addi	s1,s1,-1
   1494e:	4685                	li	a3,1
   14950:	0896ee63          	bltu	a3,s1,149ec <__multf3+0x198>
   14954:	24e58763          	beq	a1,a4,14ba2 <__multf3+0x34e>
   14958:	4785                	li	a5,1
   1495a:	2ef59f63          	bne	a1,a5,14c58 <__multf3+0x404>
   1495e:	87b2                	mv	a5,a2
   14960:	4681                	li	a3,0
   14962:	4401                	li	s0,0
   14964:	4501                	li	a0,0
   14966:	07be                	slli	a5,a5,0xf
   14968:	01041593          	slli	a1,s0,0x10
   1496c:	8fd5                	or	a5,a5,a3
   1496e:	17c2                	slli	a5,a5,0x30
   14970:	81c1                	srli	a1,a1,0x10
   14972:	8ddd                	or	a1,a1,a5
   14974:	44099963          	bnez	s3,14dc6 <__multf3+0x572>
   14978:	70a6                	ld	ra,104(sp)
   1497a:	7406                	ld	s0,96(sp)
   1497c:	64e6                	ld	s1,88(sp)
   1497e:	6946                	ld	s2,80(sp)
   14980:	69a6                	ld	s3,72(sp)
   14982:	6a06                	ld	s4,64(sp)
   14984:	7ae2                	ld	s5,56(sp)
   14986:	7b42                	ld	s6,48(sp)
   14988:	7ba2                	ld	s7,40(sp)
   1498a:	7c02                	ld	s8,32(sp)
   1498c:	6ce2                	ld	s9,24(sp)
   1498e:	6d42                	ld	s10,16(sp)
   14990:	6da2                	ld	s11,8(sp)
   14992:	6165                	addi	sp,sp,112
   14994:	8082                	ret
   14996:	02f45793          	srli	a5,s0,0x2f
   1499a:	8b85                	andi	a5,a5,1
   1499c:	0034e493          	ori	s1,s1,3
   149a0:	e391                	bnez	a5,149a4 <__multf3+0x150>
   149a2:	49c1                	li	s3,16
   149a4:	65a1                	lui	a1,0x8
   149a6:	012c47b3          	xor	a5,s8,s2
   149aa:	4729                	li	a4,10
   149ac:	00bd8833          	add	a6,s11,a1
   149b0:	863e                	mv	a2,a5
   149b2:	458d                	li	a1,3
   149b4:	34974463          	blt	a4,s1,14cfc <__multf3+0x4a8>
   149b8:	4705                	li	a4,1
   149ba:	00971733          	sll	a4,a4,s1
   149be:	53077693          	andi	a3,a4,1328
   149c2:	ce91                	beqz	a3,149de <__multf3+0x18a>
   149c4:	4789                	li	a5,2
   149c6:	1cfd0e63          	beq	s10,a5,14ba2 <__multf3+0x34e>
   149ca:	478d                	li	a5,3
   149cc:	4efd0f63          	beq	s10,a5,14eca <__multf3+0x676>
   149d0:	85ea                	mv	a1,s10
   149d2:	4785                	li	a5,1
   149d4:	8456                	mv	s0,s5
   149d6:	8b5e                	mv	s6,s7
   149d8:	f8f583e3          	beq	a1,a5,1495e <__multf3+0x10a>
   149dc:	acb5                	j	14c58 <__multf3+0x404>
   149de:	24077693          	andi	a3,a4,576
   149e2:	48069b63          	bnez	a3,14e78 <__multf3+0x624>
   149e6:	08877713          	andi	a4,a4,136
   149ea:	fb05                	bnez	a4,1491a <__multf3+0xc6>
   149ec:	577d                	li	a4,-1
   149ee:	9301                	srli	a4,a4,0x20
   149f0:	00ebf6b3          	and	a3,s7,a4
   149f4:	020bd493          	srli	s1,s7,0x20
   149f8:	020b5313          	srli	t1,s6,0x20
   149fc:	00eb7733          	and	a4,s6,a4
   14a00:	02d703b3          	mul	t2,a4,a3
   14a04:	017a8eb3          	add	t4,s5,s7
   14a08:	016408b3          	add	a7,s0,s6
   14a0c:	017ebf33          	sltu	t5,t4,s7
   14a10:	0168bfb3          	sltu	t6,a7,s6
   14a14:	8bfa                	mv	s7,t5
   14a16:	8b7e                	mv	s6,t6
   14a18:	02e48733          	mul	a4,s1,a4
   14a1c:	0203d593          	srli	a1,t2,0x20
   14a20:	02d306b3          	mul	a3,t1,a3
   14a24:	96ba                	add	a3,a3,a4
   14a26:	95b6                	add	a1,a1,a3
   14a28:	026484b3          	mul	s1,s1,t1
   14a2c:	00e5f563          	bgeu	a1,a4,14a36 <__multf3+0x1e2>
   14a30:	4705                	li	a4,1
   14a32:	1702                	slli	a4,a4,0x20
   14a34:	94ba                	add	s1,s1,a4
   14a36:	577d                	li	a4,-1
   14a38:	9301                	srli	a4,a4,0x20
   14a3a:	00eef6b3          	and	a3,t4,a4
   14a3e:	00e8f333          	and	t1,a7,a4
   14a42:	020ed913          	srli	s2,t4,0x20
   14a46:	0208d293          	srli	t0,a7,0x20
   14a4a:	02d30c33          	mul	s8,t1,a3
   14a4e:	00e5fe33          	and	t3,a1,a4
   14a52:	1e02                	slli	t3,t3,0x20
   14a54:	00e3f733          	and	a4,t2,a4
   14a58:	9e3a                	add	t3,t3,a4
   14a5a:	9181                	srli	a1,a1,0x20
   14a5c:	95a6                	add	a1,a1,s1
   14a5e:	02690333          	mul	t1,s2,t1
   14a62:	020c5713          	srli	a4,s8,0x20
   14a66:	02d286b3          	mul	a3,t0,a3
   14a6a:	969a                	add	a3,a3,t1
   14a6c:	9736                	add	a4,a4,a3
   14a6e:	02590933          	mul	s2,s2,t0
   14a72:	00677563          	bgeu	a4,t1,14a7c <__multf3+0x228>
   14a76:	4685                	li	a3,1
   14a78:	1682                	slli	a3,a3,0x20
   14a7a:	9936                	add	s2,s2,a3
   14a7c:	56fd                	li	a3,-1
   14a7e:	9281                	srli	a3,a3,0x20
   14a80:	020ad493          	srli	s1,s5,0x20
   14a84:	02045c93          	srli	s9,s0,0x20
   14a88:	00dafab3          	and	s5,s5,a3
   14a8c:	8c75                	and	s0,s0,a3
   14a8e:	028a83b3          	mul	t2,s5,s0
   14a92:	00d772b3          	and	t0,a4,a3
   14a96:	1282                	slli	t0,t0,0x20
   14a98:	00dc7c33          	and	s8,s8,a3
   14a9c:	9301                	srli	a4,a4,0x20
   14a9e:	92e2                	add	t0,t0,s8
   14aa0:	02848433          	mul	s0,s1,s0
   14aa4:	0203d313          	srli	t1,t2,0x20
   14aa8:	035c8ab3          	mul	s5,s9,s5
   14aac:	9aa2                	add	s5,s5,s0
   14aae:	9356                	add	t1,t1,s5
   14ab0:	039484b3          	mul	s1,s1,s9
   14ab4:	00837563          	bgeu	t1,s0,14abe <__multf3+0x26a>
   14ab8:	4685                	li	a3,1
   14aba:	1682                	slli	a3,a3,0x20
   14abc:	94b6                	add	s1,s1,a3
   14abe:	92ae                	add	t0,t0,a1
   14ac0:	00b2b6b3          	sltu	a3,t0,a1
   14ac4:	9736                	add	a4,a4,a3
   14ac6:	41600b33          	neg	s6,s6
   14aca:	01270433          	add	s0,a4,s2
   14ace:	01db7b33          	and	s6,s6,t4
   14ad2:	41700bb3          	neg	s7,s7
   14ad6:	5efd                	li	t4,-1
   14ad8:	9b22                	add	s6,s6,s0
   14ada:	020ede93          	srli	t4,t4,0x20
   14ade:	01ff7f33          	and	t5,t5,t6
   14ae2:	011bfbb3          	and	s7,s7,a7
   14ae6:	00d436b3          	sltu	a3,s0,a3
   14aea:	9bda                	add	s7,s7,s6
   14aec:	01d37733          	and	a4,t1,t4
   14af0:	96fa                	add	a3,a3,t5
   14af2:	41c28fb3          	sub	t6,t0,t3
   14af6:	008b3f33          	sltu	t5,s6,s0
   14afa:	01d3f3b3          	and	t2,t2,t4
   14afe:	40bb88b3          	sub	a7,s7,a1
   14b02:	96fa                	add	a3,a3,t5
   14b04:	02035313          	srli	t1,t1,0x20
   14b08:	1702                	slli	a4,a4,0x20
   14b0a:	016bbeb3          	sltu	t4,s7,s6
   14b0e:	01f2bf33          	sltu	t5,t0,t6
   14b12:	971e                	add	a4,a4,t2
   14b14:	9326                	add	t1,t1,s1
   14b16:	011bb3b3          	sltu	t2,s7,a7
   14b1a:	96f6                	add	a3,a3,t4
   14b1c:	41e888b3          	sub	a7,a7,t5
   14b20:	01f2f463          	bgeu	t0,t6,14b28 <__multf3+0x2d4>
   14b24:	3b758163          	beq	a1,s7,14ec6 <__multf3+0x672>
   14b28:	40ef8f33          	sub	t5,t6,a4
   14b2c:	406885b3          	sub	a1,a7,t1
   14b30:	01efbeb3          	sltu	t4,t6,t5
   14b34:	969a                	add	a3,a3,t1
   14b36:	00b8b8b3          	sltu	a7,a7,a1
   14b3a:	41d70333          	sub	t1,a4,t4
   14b3e:	01eff663          	bgeu	t6,t5,14b4a <__multf3+0x2f6>
   14b42:	0015be93          	seqz	t4,a1
   14b46:	011ee8b3          	or	a7,t4,a7
   14b4a:	959a                	add	a1,a1,t1
   14b4c:	00e5b433          	sltu	s0,a1,a4
   14b50:	9436                	add	s0,s0,a3
   14b52:	40740433          	sub	s0,s0,t2
   14b56:	41140433          	sub	s0,s0,a7
   14b5a:	00df1b13          	slli	s6,t5,0xd
   14b5e:	0436                	slli	s0,s0,0xd
   14b60:	01cb6b33          	or	s6,s6,t3
   14b64:	033f5713          	srli	a4,t5,0x33
   14b68:	03445693          	srli	a3,s0,0x34
   14b6c:	01603b33          	snez	s6,s6
   14b70:	0335d893          	srli	a7,a1,0x33
   14b74:	00eb6b33          	or	s6,s6,a4
   14b78:	05b6                	slli	a1,a1,0xd
   14b7a:	0016f713          	andi	a4,a3,1
   14b7e:	01146433          	or	s0,s0,a7
   14b82:	00bb6b33          	or	s6,s6,a1
   14b86:	cb79                	beqz	a4,14c5c <__multf3+0x408>
   14b88:	001b5713          	srli	a4,s6,0x1
   14b8c:	001b7b13          	andi	s6,s6,1
   14b90:	03f41693          	slli	a3,s0,0x3f
   14b94:	01676733          	or	a4,a4,s6
   14b98:	00d76b33          	or	s6,a4,a3
   14b9c:	8005                	srli	s0,s0,0x1
   14b9e:	8542                	mv	a0,a6
   14ba0:	a875                	j	14c5c <__multf3+0x408>
   14ba2:	66a1                	lui	a3,0x8
   14ba4:	87b2                	mv	a5,a2
   14ba6:	16fd                	addi	a3,a3,-1
   14ba8:	4401                	li	s0,0
   14baa:	4501                	li	a0,0
   14bac:	bb6d                	j	14966 <__multf3+0x112>
   14bae:	00aaebb3          	or	s7,s5,a0
   14bb2:	100b9363          	bnez	s7,14cb8 <__multf3+0x464>
   14bb6:	4a81                	li	s5,0
   14bb8:	44a1                	li	s1,8
   14bba:	8dc2                	mv	s11,a6
   14bbc:	4d09                	li	s10,2
   14bbe:	4981                	li	s3,0
   14bc0:	b309                	j	148c2 <__multf3+0x6e>
   14bc2:	008ce7b3          	or	a5,s9,s0
   14bc6:	10078b63          	beqz	a5,14cdc <__multf3+0x488>
   14bca:	22040363          	beqz	s0,14df0 <__multf3+0x59c>
   14bce:	8522                	mv	a0,s0
   14bd0:	064010ef          	jal	ra,15c34 <__clzdi2>
   14bd4:	0005071b          	sext.w	a4,a0
   14bd8:	ff15079b          	addiw	a5,a0,-15
   14bdc:	03d00693          	li	a3,61
   14be0:	00378b1b          	addiw	s6,a5,3
   14be4:	40f687bb          	subw	a5,a3,a5
   14be8:	01641433          	sll	s0,s0,s6
   14bec:	00fcd7b3          	srl	a5,s9,a5
   14bf0:	8c5d                	or	s0,s0,a5
   14bf2:	016c9b33          	sll	s6,s9,s6
   14bf6:	7571                	lui	a0,0xffffc
   14bf8:	0545                	addi	a0,a0,17
   14bfa:	8d19                	sub	a0,a0,a4
   14bfc:	956e                	add	a0,a0,s11
   14bfe:	012c47b3          	xor	a5,s8,s2
   14c02:	4729                	li	a4,10
   14c04:	4581                	li	a1,0
   14c06:	863e                	mv	a2,a5
   14c08:	00150813          	addi	a6,a0,1 # ffffffffffffc001 <__BSS_END__+0xfffffffffffe3449>
   14c0c:	d09743e3          	blt	a4,s1,14912 <__multf3+0xbe>
   14c10:	bb1d                	j	14946 <__multf3+0xf2>
   14c12:	00aaebb3          	or	s7,s5,a0
   14c16:	0a0b8d63          	beqz	s7,14cd0 <__multf3+0x47c>
   14c1a:	1a0a8963          	beqz	s5,14dcc <__multf3+0x578>
   14c1e:	8556                	mv	a0,s5
   14c20:	014010ef          	jal	ra,15c34 <__clzdi2>
   14c24:	0005071b          	sext.w	a4,a0
   14c28:	ff15079b          	addiw	a5,a0,-15
   14c2c:	03d00693          	li	a3,61
   14c30:	00378b9b          	addiw	s7,a5,3
   14c34:	40f687bb          	subw	a5,a3,a5
   14c38:	017a9ab3          	sll	s5,s5,s7
   14c3c:	00f457b3          	srl	a5,s0,a5
   14c40:	0157eab3          	or	s5,a5,s5
   14c44:	01741bb3          	sll	s7,s0,s7
   14c48:	7871                	lui	a6,0xffffc
   14c4a:	0845                	addi	a6,a6,17
   14c4c:	40e80db3          	sub	s11,a6,a4
   14c50:	4481                	li	s1,0
   14c52:	4d01                	li	s10,0
   14c54:	4981                	li	s3,0
   14c56:	b1b5                	j	148c2 <__multf3+0x6e>
   14c58:	87b2                	mv	a5,a2
   14c5a:	8542                	mv	a0,a6
   14c5c:	6711                	lui	a4,0x4
   14c5e:	177d                	addi	a4,a4,-1
   14c60:	972a                	add	a4,a4,a0
   14c62:	0ae05563          	blez	a4,14d0c <__multf3+0x4b8>
   14c66:	007b7693          	andi	a3,s6,7
   14c6a:	ca99                	beqz	a3,14c80 <__multf3+0x42c>
   14c6c:	4689                	li	a3,2
   14c6e:	0019e993          	ori	s3,s3,1
   14c72:	2ada0263          	beq	s4,a3,14f16 <__multf3+0x6c2>
   14c76:	468d                	li	a3,3
   14c78:	22da0e63          	beq	s4,a3,14eb4 <__multf3+0x660>
   14c7c:	220a0063          	beqz	s4,14e9c <__multf3+0x648>
   14c80:	03445693          	srli	a3,s0,0x34
   14c84:	8a85                	andi	a3,a3,1
   14c86:	c699                	beqz	a3,14c94 <__multf3+0x440>
   14c88:	577d                	li	a4,-1
   14c8a:	1752                	slli	a4,a4,0x34
   14c8c:	177d                	addi	a4,a4,-1
   14c8e:	8c79                	and	s0,s0,a4
   14c90:	6711                	lui	a4,0x4
   14c92:	972a                	add	a4,a4,a0
   14c94:	66a1                	lui	a3,0x8
   14c96:	ffe68593          	addi	a1,a3,-2 # 7ffe <exit-0x8122>
   14c9a:	1ce5c063          	blt	a1,a4,14e5a <__multf3+0x606>
   14c9e:	16fd                	addi	a3,a3,-1
   14ca0:	8ef9                	and	a3,a3,a4
   14ca2:	03d41513          	slli	a0,s0,0x3d
   14ca6:	003b5b13          	srli	s6,s6,0x3
   14caa:	0436                	slli	s0,s0,0xd
   14cac:	16c2                	slli	a3,a3,0x30
   14cae:	01656533          	or	a0,a0,s6
   14cb2:	8041                	srli	s0,s0,0x10
   14cb4:	92c1                	srli	a3,a3,0x30
   14cb6:	b945                	j	14966 <__multf3+0x112>
   14cb8:	02fad993          	srli	s3,s5,0x2f
   14cbc:	0019c993          	xori	s3,s3,1
   14cc0:	0019f993          	andi	s3,s3,1
   14cc4:	0992                	slli	s3,s3,0x4
   14cc6:	8baa                	mv	s7,a0
   14cc8:	44b1                	li	s1,12
   14cca:	8dc2                	mv	s11,a6
   14ccc:	4d0d                	li	s10,3
   14cce:	bed5                	j	148c2 <__multf3+0x6e>
   14cd0:	4a81                	li	s5,0
   14cd2:	4491                	li	s1,4
   14cd4:	4d81                	li	s11,0
   14cd6:	4d05                	li	s10,1
   14cd8:	4981                	li	s3,0
   14cda:	b6e5                	j	148c2 <__multf3+0x6e>
   14cdc:	856e                	mv	a0,s11
   14cde:	012c47b3          	xor	a5,s8,s2
   14ce2:	0014e493          	ori	s1,s1,1
   14ce6:	4729                	li	a4,10
   14ce8:	4401                	li	s0,0
   14cea:	4b01                	li	s6,0
   14cec:	4585                	li	a1,1
   14cee:	863e                	mv	a2,a5
   14cf0:	00150813          	addi	a6,a0,1
   14cf4:	c0974fe3          	blt	a4,s1,14912 <__multf3+0xbe>
   14cf8:	b1b9                	j	14946 <__multf3+0xf2>
   14cfa:	4589                	li	a1,2
   14cfc:	47bd                	li	a5,15
   14cfe:	c0f49ae3          	bne	s1,a5,14912 <__multf3+0xbe>
   14d02:	4405                	li	s0,1
   14d04:	4781                	li	a5,0
   14d06:	143e                	slli	s0,s0,0x2f
   14d08:	4501                	li	a0,0
   14d0a:	b9b1                	j	14966 <__multf3+0x112>
   14d0c:	4685                	li	a3,1
   14d0e:	40e685b3          	sub	a1,a3,a4
   14d12:	10071363          	bnez	a4,14e18 <__multf3+0x5c4>
   14d16:	007b7693          	andi	a3,s6,7
   14d1a:	8722                	mv	a4,s0
   14d1c:	c69d                	beqz	a3,14d4a <__multf3+0x4f6>
   14d1e:	4689                	li	a3,2
   14d20:	0019e993          	ori	s3,s3,1
   14d24:	24da0063          	beq	s4,a3,14f64 <__multf3+0x710>
   14d28:	468d                	li	a3,3
   14d2a:	22da0363          	beq	s4,a3,14f50 <__multf3+0x6fc>
   14d2e:	000a1e63          	bnez	s4,14d4a <__multf3+0x4f6>
   14d32:	00fb7693          	andi	a3,s6,15
   14d36:	4511                	li	a0,4
   14d38:	00a68963          	beq	a3,a0,14d4a <__multf3+0x4f6>
   14d3c:	ffcb3713          	sltiu	a4,s6,-4
   14d40:	00174713          	xori	a4,a4,1
   14d44:	1702                	slli	a4,a4,0x20
   14d46:	9301                	srli	a4,a4,0x20
   14d48:	9722                	add	a4,a4,s0
   14d4a:	9351                	srli	a4,a4,0x34
   14d4c:	00174713          	xori	a4,a4,1
   14d50:	8b05                	andi	a4,a4,1
   14d52:	0005869b          	sext.w	a3,a1
   14d56:	04000593          	li	a1,64
   14d5a:	9d95                	subw	a1,a1,a3
   14d5c:	00b41533          	sll	a0,s0,a1
   14d60:	00db5833          	srl	a6,s6,a3
   14d64:	00bb15b3          	sll	a1,s6,a1
   14d68:	00b035b3          	snez	a1,a1
   14d6c:	01056533          	or	a0,a0,a6
   14d70:	8d4d                	or	a0,a0,a1
   14d72:	00757593          	andi	a1,a0,7
   14d76:	00d456b3          	srl	a3,s0,a3
   14d7a:	c595                	beqz	a1,14da6 <__multf3+0x552>
   14d7c:	4589                	li	a1,2
   14d7e:	0019e993          	ori	s3,s3,1
   14d82:	1eba0d63          	beq	s4,a1,14f7c <__multf3+0x728>
   14d86:	458d                	li	a1,3
   14d88:	1eba0163          	beq	s4,a1,14f6a <__multf3+0x716>
   14d8c:	000a1d63          	bnez	s4,14da6 <__multf3+0x552>
   14d90:	00f57613          	andi	a2,a0,15
   14d94:	4591                	li	a1,4
   14d96:	00b60863          	beq	a2,a1,14da6 <__multf3+0x552>
   14d9a:	00450613          	addi	a2,a0,4
   14d9e:	00a63533          	sltu	a0,a2,a0
   14da2:	96aa                	add	a3,a3,a0
   14da4:	8532                	mv	a0,a2
   14da6:	4805                	li	a6,1
   14da8:	03381613          	slli	a2,a6,0x33
   14dac:	8e75                	and	a2,a2,a3
   14dae:	18060863          	beqz	a2,14f3e <__multf3+0x6ea>
   14db2:	0019e993          	ori	s3,s3,1
   14db6:	16071e63          	bnez	a4,14f32 <__multf3+0x6de>
   14dba:	03f79593          	slli	a1,a5,0x3f
   14dbe:	1842                	slli	a6,a6,0x30
   14dc0:	4501                	li	a0,0
   14dc2:	0105e5b3          	or	a1,a1,a6
   14dc6:	0019a073          	csrs	fflags,s3
   14dca:	b67d                	j	14978 <__multf3+0x124>
   14dcc:	669000ef          	jal	ra,15c34 <__clzdi2>
   14dd0:	0405071b          	addiw	a4,a0,64
   14dd4:	ff170693          	addi	a3,a4,-15 # 3ff1 <exit-0xc12f>
   14dd8:	03c00613          	li	a2,60
   14ddc:	0006879b          	sext.w	a5,a3
   14de0:	e4d656e3          	bge	a2,a3,14c2c <__multf3+0x3d8>
   14de4:	fc37879b          	addiw	a5,a5,-61
   14de8:	4b81                	li	s7,0
   14dea:	00f41ab3          	sll	s5,s0,a5
   14dee:	bda9                	j	14c48 <__multf3+0x3f4>
   14df0:	8566                	mv	a0,s9
   14df2:	643000ef          	jal	ra,15c34 <__clzdi2>
   14df6:	0405071b          	addiw	a4,a0,64
   14dfa:	ff170693          	addi	a3,a4,-15
   14dfe:	03c00613          	li	a2,60
   14e02:	0006879b          	sext.w	a5,a3
   14e06:	dcd65be3          	bge	a2,a3,14bdc <__multf3+0x388>
   14e0a:	fc37879b          	addiw	a5,a5,-61
   14e0e:	00fc97b3          	sll	a5,s9,a5
   14e12:	843e                	mv	s0,a5
   14e14:	4b01                	li	s6,0
   14e16:	b3c5                	j	14bf6 <__multf3+0x3a2>
   14e18:	07400713          	li	a4,116
   14e1c:	0ab75e63          	bge	a4,a1,14ed8 <__multf3+0x684>
   14e20:	008b6533          	or	a0,s6,s0
   14e24:	cd09                	beqz	a0,14e3e <__multf3+0x5ea>
   14e26:	4709                	li	a4,2
   14e28:	0019e993          	ori	s3,s3,1
   14e2c:	8532                	mv	a0,a2
   14e2e:	00ea0863          	beq	s4,a4,14e3e <__multf3+0x5ea>
   14e32:	470d                	li	a4,3
   14e34:	4501                	li	a0,0
   14e36:	00ea1463          	bne	s4,a4,14e3e <__multf3+0x5ea>
   14e3a:	40c68533          	sub	a0,a3,a2
   14e3e:	0029e993          	ori	s3,s3,2
   14e42:	4701                	li	a4,0
   14e44:	4401                	li	s0,0
   14e46:	01041593          	slli	a1,s0,0x10
   14e4a:	1742                	slli	a4,a4,0x30
   14e4c:	81c1                	srli	a1,a1,0x10
   14e4e:	17fe                	slli	a5,a5,0x3f
   14e50:	8dd9                	or	a1,a1,a4
   14e52:	8ddd                	or	a1,a1,a5
   14e54:	0019a073          	csrs	fflags,s3
   14e58:	b605                	j	14978 <__multf3+0x124>
   14e5a:	4709                	li	a4,2
   14e5c:	02ea0663          	beq	s4,a4,14e88 <__multf3+0x634>
   14e60:	470d                	li	a4,3
   14e62:	02ea0b63          	beq	s4,a4,14e98 <__multf3+0x644>
   14e66:	020a0263          	beqz	s4,14e8a <__multf3+0x636>
   14e6a:	547d                	li	s0,-1
   14e6c:	872e                	mv	a4,a1
   14e6e:	8041                	srli	s0,s0,0x10
   14e70:	557d                	li	a0,-1
   14e72:	0059e993          	ori	s3,s3,5
   14e76:	bfc1                	j	14e46 <__multf3+0x5f2>
   14e78:	0ffff5b7          	lui	a1,0xffff
   14e7c:	4501                	li	a0,0
   14e7e:	158e                	slli	a1,a1,0x23
   14e80:	49c1                	li	s3,16
   14e82:	0019a073          	csrs	fflags,s3
   14e86:	bccd                	j	14978 <__multf3+0x124>
   14e88:	d26d                	beqz	a2,14e6a <__multf3+0x616>
   14e8a:	fff68713          	addi	a4,a3,-1
   14e8e:	4401                	li	s0,0
   14e90:	4501                	li	a0,0
   14e92:	0059e993          	ori	s3,s3,5
   14e96:	bf45                	j	14e46 <__multf3+0x5f2>
   14e98:	fa69                	bnez	a2,14e6a <__multf3+0x616>
   14e9a:	bfc5                	j	14e8a <__multf3+0x636>
   14e9c:	00fb7693          	andi	a3,s6,15
   14ea0:	4591                	li	a1,4
   14ea2:	dcb68fe3          	beq	a3,a1,14c80 <__multf3+0x42c>
   14ea6:	004b0693          	addi	a3,s6,4
   14eaa:	0166bb33          	sltu	s6,a3,s6
   14eae:	945a                	add	s0,s0,s6
   14eb0:	8b36                	mv	s6,a3
   14eb2:	b3f9                	j	14c80 <__multf3+0x42c>
   14eb4:	dc0616e3          	bnez	a2,14c80 <__multf3+0x42c>
   14eb8:	008b0693          	addi	a3,s6,8
   14ebc:	0166bb33          	sltu	s6,a3,s6
   14ec0:	945a                	add	s0,s0,s6
   14ec2:	8b36                	mv	s6,a3
   14ec4:	bb75                	j	14c80 <__multf3+0x42c>
   14ec6:	4385                	li	t2,1
   14ec8:	b185                	j	14b28 <__multf3+0x2d4>
   14eca:	66a1                	lui	a3,0x8
   14ecc:	4405                	li	s0,1
   14ece:	4781                	li	a5,0
   14ed0:	16fd                	addi	a3,a3,-1
   14ed2:	143e                	slli	s0,s0,0x2f
   14ed4:	4501                	li	a0,0
   14ed6:	bc41                	j	14966 <__multf3+0x112>
   14ed8:	03f00713          	li	a4,63
   14edc:	0005869b          	sext.w	a3,a1
   14ee0:	0ab75163          	bge	a4,a1,14f82 <__multf3+0x72e>
   14ee4:	fc06871b          	addiw	a4,a3,-64
   14ee8:	04000513          	li	a0,64
   14eec:	00e45733          	srl	a4,s0,a4
   14ef0:	00a58a63          	beq	a1,a0,14f04 <__multf3+0x6b0>
   14ef4:	08000593          	li	a1,128
   14ef8:	40d586bb          	subw	a3,a1,a3
   14efc:	00d416b3          	sll	a3,s0,a3
   14f00:	00db6b33          	or	s6,s6,a3
   14f04:	01603533          	snez	a0,s6
   14f08:	8d59                	or	a0,a0,a4
   14f0a:	00757713          	andi	a4,a0,7
   14f0e:	c719                	beqz	a4,14f1c <__multf3+0x6c8>
   14f10:	4705                	li	a4,1
   14f12:	4681                	li	a3,0
   14f14:	b5a5                	j	14d7c <__multf3+0x528>
   14f16:	d60605e3          	beqz	a2,14c80 <__multf3+0x42c>
   14f1a:	bf79                	j	14eb8 <__multf3+0x664>
   14f1c:	810d                	srli	a0,a0,0x3
   14f1e:	4401                	li	s0,0
   14f20:	0019f713          	andi	a4,s3,1
   14f24:	4681                	li	a3,0
   14f26:	a40700e3          	beqz	a4,14966 <__multf3+0x112>
   14f2a:	4701                	li	a4,0
   14f2c:	0029e993          	ori	s3,s3,2
   14f30:	bf19                	j	14e46 <__multf3+0x5f2>
   14f32:	4705                	li	a4,1
   14f34:	4401                	li	s0,0
   14f36:	4501                	li	a0,0
   14f38:	0029e993          	ori	s3,s3,2
   14f3c:	b729                	j	14e46 <__multf3+0x5f2>
   14f3e:	00d69413          	slli	s0,a3,0xd
   14f42:	810d                	srli	a0,a0,0x3
   14f44:	16f6                	slli	a3,a3,0x3d
   14f46:	8041                	srli	s0,s0,0x10
   14f48:	8d55                	or	a0,a0,a3
   14f4a:	fb79                	bnez	a4,14f20 <__multf3+0x6cc>
   14f4c:	4681                	li	a3,0
   14f4e:	bc21                	j	14966 <__multf3+0x112>
   14f50:	de061de3          	bnez	a2,14d4a <__multf3+0x4f6>
   14f54:	ff8b3713          	sltiu	a4,s6,-8
   14f58:	00174713          	xori	a4,a4,1
   14f5c:	1702                	slli	a4,a4,0x20
   14f5e:	9301                	srli	a4,a4,0x20
   14f60:	9722                	add	a4,a4,s0
   14f62:	b3e5                	j	14d4a <__multf3+0x4f6>
   14f64:	de0603e3          	beqz	a2,14d4a <__multf3+0x4f6>
   14f68:	b7f5                	j	14f54 <__multf3+0x700>
   14f6a:	e2061ee3          	bnez	a2,14da6 <__multf3+0x552>
   14f6e:	00850613          	addi	a2,a0,8
   14f72:	00a63533          	sltu	a0,a2,a0
   14f76:	96aa                	add	a3,a3,a0
   14f78:	8532                	mv	a0,a2
   14f7a:	b535                	j	14da6 <__multf3+0x552>
   14f7c:	e20605e3          	beqz	a2,14da6 <__multf3+0x552>
   14f80:	b7fd                	j	14f6e <__multf3+0x71a>
   14f82:	4705                	li	a4,1
   14f84:	bbc9                	j	14d56 <__multf3+0x502>

0000000000014f86 <__subtf3>:
   14f86:	7179                	addi	sp,sp,-48
   14f88:	f406                	sd	ra,40(sp)
   14f8a:	f022                	sd	s0,32(sp)
   14f8c:	ec26                	sd	s1,24(sp)
   14f8e:	e84a                	sd	s2,16(sp)
   14f90:	e44e                	sd	s3,8(sp)
   14f92:	e052                	sd	s4,0(sp)
   14f94:	002029f3          	frrm	s3
   14f98:	5efd                	li	t4,-1
   14f9a:	010ed813          	srli	a6,t4,0x10
   14f9e:	68a1                	lui	a7,0x8
   14fa0:	0105f7b3          	and	a5,a1,a6
   14fa4:	18fd                	addi	a7,a7,-1
   14fa6:	0306d713          	srli	a4,a3,0x30
   14faa:	0106f833          	and	a6,a3,a6
   14fae:	0305d413          	srli	s0,a1,0x30
   14fb2:	03d55e13          	srli	t3,a0,0x3d
   14fb6:	03d65313          	srli	t1,a2,0x3d
   14fba:	078e                	slli	a5,a5,0x3
   14fbc:	080e                	slli	a6,a6,0x3
   14fbe:	01177733          	and	a4,a4,a7
   14fc2:	03f5d913          	srli	s2,a1,0x3f
   14fc6:	2981                	sext.w	s3,s3
   14fc8:	00fe65b3          	or	a1,t3,a5
   14fcc:	01147433          	and	s0,s0,a7
   14fd0:	01036e33          	or	t3,t1,a6
   14fd4:	00351f13          	slli	t5,a0,0x3
   14fd8:	92fd                	srli	a3,a3,0x3f
   14fda:	00361313          	slli	t1,a2,0x3
   14fde:	1d170b63          	beq	a4,a7,151b4 <__subtf3+0x22e>
   14fe2:	0016c693          	xori	a3,a3,1
   14fe6:	16d90f63          	beq	s2,a3,15164 <__subtf3+0x1de>
   14fea:	40e4083b          	subw	a6,s0,a4
   14fee:	1d005c63          	blez	a6,151c6 <__subtf3+0x240>
   14ff2:	22070763          	beqz	a4,15220 <__subtf3+0x29a>
   14ff6:	67a1                	lui	a5,0x8
   14ff8:	17fd                	addi	a5,a5,-1
   14ffa:	22f40e63          	beq	s0,a5,15236 <__subtf3+0x2b0>
   14ffe:	4785                	li	a5,1
   15000:	17ce                	slli	a5,a5,0x33
   15002:	00fe6e33          	or	t3,t3,a5
   15006:	07400793          	li	a5,116
   1500a:	4107c663          	blt	a5,a6,15416 <__subtf3+0x490>
   1500e:	03f00793          	li	a5,63
   15012:	5907c763          	blt	a5,a6,155a0 <__subtf3+0x61a>
   15016:	04000793          	li	a5,64
   1501a:	410787bb          	subw	a5,a5,a6
   1501e:	00fe14b3          	sll	s1,t3,a5
   15022:	01035733          	srl	a4,t1,a6
   15026:	00f317b3          	sll	a5,t1,a5
   1502a:	8cd9                	or	s1,s1,a4
   1502c:	00f037b3          	snez	a5,a5
   15030:	010e5333          	srl	t1,t3,a6
   15034:	8cdd                	or	s1,s1,a5
   15036:	406585b3          	sub	a1,a1,t1
   1503a:	409f04b3          	sub	s1,t5,s1
   1503e:	009f3f33          	sltu	t5,t5,s1
   15042:	41e585b3          	sub	a1,a1,t5
   15046:	0335d793          	srli	a5,a1,0x33
   1504a:	8b85                	andi	a5,a5,1
   1504c:	32078363          	beqz	a5,15372 <__subtf3+0x3ec>
   15050:	00d59a13          	slli	s4,a1,0xd
   15054:	00da5a13          	srli	s4,s4,0xd
   15058:	340a0b63          	beqz	s4,153ae <__subtf3+0x428>
   1505c:	8552                	mv	a0,s4
   1505e:	3d7000ef          	jal	ra,15c34 <__clzdi2>
   15062:	3551                	addiw	a0,a0,-12
   15064:	04000593          	li	a1,64
   15068:	9d89                	subw	a1,a1,a0
   1506a:	00aa1a33          	sll	s4,s4,a0
   1506e:	00b4d5b3          	srl	a1,s1,a1
   15072:	0145e5b3          	or	a1,a1,s4
   15076:	00a49a33          	sll	s4,s1,a0
   1507a:	2e854663          	blt	a0,s0,15366 <__subtf3+0x3e0>
   1507e:	9d01                	subw	a0,a0,s0
   15080:	0015071b          	addiw	a4,a0,1
   15084:	03f00793          	li	a5,63
   15088:	86ba                	mv	a3,a4
   1508a:	4ee7c563          	blt	a5,a4,15574 <__subtf3+0x5ee>
   1508e:	04000793          	li	a5,64
   15092:	9f99                	subw	a5,a5,a4
   15094:	00f594b3          	sll	s1,a1,a5
   15098:	00ea56b3          	srl	a3,s4,a4
   1509c:	00fa17b3          	sll	a5,s4,a5
   150a0:	8cd5                	or	s1,s1,a3
   150a2:	00f037b3          	snez	a5,a5
   150a6:	8cdd                	or	s1,s1,a5
   150a8:	00e5d5b3          	srl	a1,a1,a4
   150ac:	00b4e7b3          	or	a5,s1,a1
   150b0:	26078063          	beqz	a5,15310 <__subtf3+0x38a>
   150b4:	0074f793          	andi	a5,s1,7
   150b8:	00149613          	slli	a2,s1,0x1
   150bc:	00159693          	slli	a3,a1,0x1
   150c0:	03f4d713          	srli	a4,s1,0x3f
   150c4:	00767513          	andi	a0,a2,7
   150c8:	96ba                	add	a3,a3,a4
   150ca:	4801                	li	a6,0
   150cc:	c911                	beqz	a0,150e0 <__subtf3+0x15a>
   150ce:	4709                	li	a4,2
   150d0:	66e98d63          	beq	s3,a4,1574a <__subtf3+0x7c4>
   150d4:	470d                	li	a4,3
   150d6:	4805                	li	a6,1
   150d8:	6ae98163          	beq	s3,a4,1577a <__subtf3+0x7f4>
   150dc:	68098263          	beqz	s3,15760 <__subtf3+0x7da>
   150e0:	4705                	li	a4,1
   150e2:	03471613          	slli	a2,a4,0x34
   150e6:	8ef1                	and	a3,a3,a2
   150e8:	0016b613          	seqz	a2,a3
   150ec:	4401                	li	s0,0
   150ee:	6a078963          	beqz	a5,157a0 <__subtf3+0x81a>
   150f2:	4789                	li	a5,2
   150f4:	2ef98d63          	beq	s3,a5,153ee <__subtf3+0x468>
   150f8:	478d                	li	a5,3
   150fa:	2ef98f63          	beq	s3,a5,153f8 <__subtf3+0x472>
   150fe:	2c098663          	beqz	s3,153ca <__subtf3+0x444>
   15102:	4785                	li	a5,1
   15104:	17ce                	slli	a5,a5,0x33
   15106:	8fed                	and	a5,a5,a1
   15108:	4805                	li	a6,1
   1510a:	c219                	beqz	a2,15110 <__subtf3+0x18a>
   1510c:	00286813          	ori	a6,a6,2
   15110:	24078063          	beqz	a5,15350 <__subtf3+0x3ca>
   15114:	6721                	lui	a4,0x8
   15116:	0405                	addi	s0,s0,1
   15118:	177d                	addi	a4,a4,-1
   1511a:	26e40a63          	beq	s0,a4,1538e <__subtf3+0x408>
   1511e:	56fd                	li	a3,-1
   15120:	03369793          	slli	a5,a3,0x33
   15124:	17fd                	addi	a5,a5,-1
   15126:	8fed                	and	a5,a5,a1
   15128:	8c79                	and	s0,s0,a4
   1512a:	03d79513          	slli	a0,a5,0x3d
   1512e:	808d                	srli	s1,s1,0x3
   15130:	838d                	srli	a5,a5,0x3
   15132:	82c1                	srli	a3,a3,0x10
   15134:	1442                	slli	s0,s0,0x30
   15136:	8d45                	or	a0,a0,s1
   15138:	8ff5                	and	a5,a5,a3
   1513a:	9041                	srli	s0,s0,0x30
   1513c:	00197713          	andi	a4,s2,1
   15140:	073e                	slli	a4,a4,0xf
   15142:	01079593          	slli	a1,a5,0x10
   15146:	008767b3          	or	a5,a4,s0
   1514a:	17c2                	slli	a5,a5,0x30
   1514c:	81c1                	srli	a1,a1,0x10
   1514e:	8ddd                	or	a1,a1,a5
   15150:	2e081663          	bnez	a6,1543c <__subtf3+0x4b6>
   15154:	70a2                	ld	ra,40(sp)
   15156:	7402                	ld	s0,32(sp)
   15158:	64e2                	ld	s1,24(sp)
   1515a:	6942                	ld	s2,16(sp)
   1515c:	69a2                	ld	s3,8(sp)
   1515e:	6a02                	ld	s4,0(sp)
   15160:	6145                	addi	sp,sp,48
   15162:	8082                	ret
   15164:	40e4083b          	subw	a6,s0,a4
   15168:	0f005b63          	blez	a6,1525e <__subtf3+0x2d8>
   1516c:	1a070c63          	beqz	a4,15324 <__subtf3+0x39e>
   15170:	65140263          	beq	s0,a7,157b4 <__subtf3+0x82e>
   15174:	4785                	li	a5,1
   15176:	17ce                	slli	a5,a5,0x33
   15178:	00fe6e33          	or	t3,t3,a5
   1517c:	07400793          	li	a5,116
   15180:	3b07c863          	blt	a5,a6,15530 <__subtf3+0x5aa>
   15184:	03f00793          	li	a5,63
   15188:	4b07dc63          	bge	a5,a6,15640 <__subtf3+0x6ba>
   1518c:	fc08079b          	addiw	a5,a6,-64
   15190:	04000713          	li	a4,64
   15194:	00fe57b3          	srl	a5,t3,a5
   15198:	00e80a63          	beq	a6,a4,151ac <__subtf3+0x226>
   1519c:	08000713          	li	a4,128
   151a0:	4107073b          	subw	a4,a4,a6
   151a4:	00ee1733          	sll	a4,t3,a4
   151a8:	00e36333          	or	t1,t1,a4
   151ac:	006034b3          	snez	s1,t1
   151b0:	8cdd                	or	s1,s1,a5
   151b2:	a659                	j	15538 <__subtf3+0x5b2>
   151b4:	006e67b3          	or	a5,t3,t1
   151b8:	cbd9                	beqz	a5,1524e <__subtf3+0x2c8>
   151ba:	08d90e63          	beq	s2,a3,15256 <__subtf3+0x2d0>
   151be:	7861                	lui	a6,0xffff8
   151c0:	2805                	addiw	a6,a6,1
   151c2:	0088083b          	addw	a6,a6,s0
   151c6:	0e080963          	beqz	a6,152b8 <__subtf3+0x332>
   151ca:	30041263          	bnez	s0,154ce <__subtf3+0x548>
   151ce:	01e5e7b3          	or	a5,a1,t5
   151d2:	4c078663          	beqz	a5,1569e <__subtf3+0x718>
   151d6:	fff84813          	not	a6,a6
   151da:	64080763          	beqz	a6,15828 <__subtf3+0x8a2>
   151de:	67a1                	lui	a5,0x8
   151e0:	17fd                	addi	a5,a5,-1
   151e2:	2ef71f63          	bne	a4,a5,154e0 <__subtf3+0x55a>
   151e6:	006e6333          	or	t1,t3,t1
   151ea:	64030a63          	beqz	t1,1583e <__subtf3+0x8b8>
   151ee:	032e5813          	srli	a6,t3,0x32
   151f2:	00184813          	xori	a6,a6,1
   151f6:	00361793          	slli	a5,a2,0x3
   151fa:	838d                	srli	a5,a5,0x3
   151fc:	00187813          	andi	a6,a6,1
   15200:	03de1513          	slli	a0,t3,0x3d
   15204:	8d5d                	or	a0,a0,a5
   15206:	0812                	slli	a6,a6,0x4
   15208:	003e5793          	srli	a5,t3,0x3
   1520c:	8936                	mv	s2,a3
   1520e:	8d5d                	or	a0,a0,a5
   15210:	c905                	beqz	a0,15240 <__subtf3+0x2ba>
   15212:	6421                	lui	s0,0x8
   15214:	4785                	li	a5,1
   15216:	4701                	li	a4,0
   15218:	147d                	addi	s0,s0,-1
   1521a:	17be                	slli	a5,a5,0x2f
   1521c:	4501                	li	a0,0
   1521e:	b70d                	j	15140 <__subtf3+0x1ba>
   15220:	006e6733          	or	a4,t3,t1
   15224:	2e070963          	beqz	a4,15516 <__subtf3+0x590>
   15228:	387d                	addiw	a6,a6,-1
   1522a:	4e080b63          	beqz	a6,15720 <__subtf3+0x79a>
   1522e:	67a1                	lui	a5,0x8
   15230:	17fd                	addi	a5,a5,-1
   15232:	dcf41ae3          	bne	s0,a5,15006 <__subtf3+0x80>
   15236:	01e5ef33          	or	t5,a1,t5
   1523a:	3e0f1463          	bnez	t5,15622 <__subtf3+0x69c>
   1523e:	4801                	li	a6,0
   15240:	6421                	lui	s0,0x8
   15242:	00197713          	andi	a4,s2,1
   15246:	147d                	addi	s0,s0,-1
   15248:	4781                	li	a5,0
   1524a:	4501                	li	a0,0
   1524c:	bdd5                	j	15140 <__subtf3+0x1ba>
   1524e:	0016c693          	xori	a3,a3,1
   15252:	d8d91ce3          	bne	s2,a3,14fea <__subtf3+0x64>
   15256:	7861                	lui	a6,0xffff8
   15258:	2805                	addiw	a6,a6,1
   1525a:	0088083b          	addw	a6,a6,s0
   1525e:	1e080963          	beqz	a6,15450 <__subtf3+0x4ca>
   15262:	38040063          	beqz	s0,155e2 <__subtf3+0x65c>
   15266:	67a1                	lui	a5,0x8
   15268:	17fd                	addi	a5,a5,-1
   1526a:	38f70863          	beq	a4,a5,155fa <__subtf3+0x674>
   1526e:	4785                	li	a5,1
   15270:	17ce                	slli	a5,a5,0x33
   15272:	4100083b          	negw	a6,a6
   15276:	8ddd                	or	a1,a1,a5
   15278:	07400793          	li	a5,116
   1527c:	5707c263          	blt	a5,a6,157e0 <__subtf3+0x85a>
   15280:	03f00793          	li	a5,63
   15284:	5d07cf63          	blt	a5,a6,15862 <__subtf3+0x8dc>
   15288:	04000793          	li	a5,64
   1528c:	410787bb          	subw	a5,a5,a6
   15290:	00f594b3          	sll	s1,a1,a5
   15294:	010f56b3          	srl	a3,t5,a6
   15298:	00ff17b3          	sll	a5,t5,a5
   1529c:	8cd5                	or	s1,s1,a3
   1529e:	00f037b3          	snez	a5,a5
   152a2:	0105d833          	srl	a6,a1,a6
   152a6:	8cdd                	or	s1,s1,a5
   152a8:	9e42                	add	t3,t3,a6
   152aa:	949a                	add	s1,s1,t1
   152ac:	0064b333          	sltu	t1,s1,t1
   152b0:	01c305b3          	add	a1,t1,t3
   152b4:	843a                	mv	s0,a4
   152b6:	a469                	j	15540 <__subtf3+0x5ba>
   152b8:	68a1                	lui	a7,0x8
   152ba:	00140793          	addi	a5,s0,1 # 8001 <exit-0x811f>
   152be:	ffe88e93          	addi	t4,a7,-2 # 7ffe <exit-0x8122>
   152c2:	01d7f7b3          	and	a5,a5,t4
   152c6:	1c079d63          	bnez	a5,154a0 <__subtf3+0x51a>
   152ca:	006e67b3          	or	a5,t3,t1
   152ce:	01e5eeb3          	or	t4,a1,t5
   152d2:	14041763          	bnez	s0,15420 <__subtf3+0x49a>
   152d6:	440e8e63          	beqz	t4,15732 <__subtf3+0x7ac>
   152da:	46078263          	beqz	a5,1573e <__subtf3+0x7b8>
   152de:	406f0633          	sub	a2,t5,t1
   152e2:	00cf37b3          	sltu	a5,t5,a2
   152e6:	41c58733          	sub	a4,a1,t3
   152ea:	8f1d                	sub	a4,a4,a5
   152ec:	03375793          	srli	a5,a4,0x33
   152f0:	8b85                	andi	a5,a5,1
   152f2:	62078063          	beqz	a5,15912 <__subtf3+0x98c>
   152f6:	41e304b3          	sub	s1,t1,t5
   152fa:	009337b3          	sltu	a5,t1,s1
   152fe:	40be0e33          	sub	t3,t3,a1
   15302:	40fe05b3          	sub	a1,t3,a5
   15306:	00b4e7b3          	or	a5,s1,a1
   1530a:	8936                	mv	s2,a3
   1530c:	da0794e3          	bnez	a5,150b4 <__subtf3+0x12e>
   15310:	4501                	li	a0,0
   15312:	4401                	li	s0,0
   15314:	4801                	li	a6,0
   15316:	07c2                	slli	a5,a5,0x10
   15318:	1446                	slli	s0,s0,0x31
   1531a:	83c1                	srli	a5,a5,0x10
   1531c:	9045                	srli	s0,s0,0x31
   1531e:	00197713          	andi	a4,s2,1
   15322:	bd39                	j	15140 <__subtf3+0x1ba>
   15324:	006e6733          	or	a4,t3,t1
   15328:	40070d63          	beqz	a4,15742 <__subtf3+0x7bc>
   1532c:	387d                	addiw	a6,a6,-1
   1532e:	38080163          	beqz	a6,156b0 <__subtf3+0x72a>
   15332:	e51415e3          	bne	s0,a7,1517c <__subtf3+0x1f6>
   15336:	01e5e7b3          	or	a5,a1,t5
   1533a:	d391                	beqz	a5,1523e <__subtf3+0x2b8>
   1533c:	0325d813          	srli	a6,a1,0x32
   15340:	00184813          	xori	a6,a6,1
   15344:	00187813          	andi	a6,a6,1
   15348:	0812                	slli	a6,a6,0x4
   1534a:	6421                	lui	s0,0x8
   1534c:	84fa                	mv	s1,t5
   1534e:	147d                	addi	s0,s0,-1
   15350:	6721                	lui	a4,0x8
   15352:	03d59513          	slli	a0,a1,0x3d
   15356:	808d                	srli	s1,s1,0x3
   15358:	177d                	addi	a4,a4,-1
   1535a:	8d45                	or	a0,a0,s1
   1535c:	0035d793          	srli	a5,a1,0x3
   15360:	eae407e3          	beq	s0,a4,1520e <__subtf3+0x288>
   15364:	bf4d                	j	15316 <__subtf3+0x390>
   15366:	57fd                	li	a5,-1
   15368:	17ce                	slli	a5,a5,0x33
   1536a:	17fd                	addi	a5,a5,-1
   1536c:	8c09                	sub	s0,s0,a0
   1536e:	8dfd                	and	a1,a1,a5
   15370:	84d2                	mv	s1,s4
   15372:	00b4e7b3          	or	a5,s1,a1
   15376:	d2040de3          	beqz	s0,150b0 <__subtf3+0x12a>
   1537a:	0074f793          	andi	a5,s1,7
   1537e:	4601                	li	a2,0
   15380:	d60799e3          	bnez	a5,150f2 <__subtf3+0x16c>
   15384:	4785                	li	a5,1
   15386:	17ce                	slli	a5,a5,0x33
   15388:	8fed                	and	a5,a5,a1
   1538a:	4801                	li	a6,0
   1538c:	b351                	j	15110 <__subtf3+0x18a>
   1538e:	08098163          	beqz	s3,15410 <__subtf3+0x48a>
   15392:	478d                	li	a5,3
   15394:	06f98c63          	beq	s3,a5,1540c <__subtf3+0x486>
   15398:	4789                	li	a5,2
   1539a:	32f98463          	beq	s3,a5,156c2 <__subtf3+0x73c>
   1539e:	557d                	li	a0,-1
   153a0:	6421                	lui	s0,0x8
   153a2:	00586813          	ori	a6,a6,5
   153a6:	00355793          	srli	a5,a0,0x3
   153aa:	1479                	addi	s0,s0,-2
   153ac:	b7ad                	j	15316 <__subtf3+0x390>
   153ae:	8526                	mv	a0,s1
   153b0:	085000ef          	jal	ra,15c34 <__clzdi2>
   153b4:	ff45059b          	addiw	a1,a0,-12
   153b8:	03f00793          	li	a5,63
   153bc:	0345051b          	addiw	a0,a0,52
   153c0:	00b495b3          	sll	a1,s1,a1
   153c4:	caa7cbe3          	blt	a5,a0,1507a <__subtf3+0xf4>
   153c8:	b971                	j	15064 <__subtf3+0xde>
   153ca:	00f4f793          	andi	a5,s1,15
   153ce:	4711                	li	a4,4
   153d0:	d2e789e3          	beq	a5,a4,15102 <__subtf3+0x17c>
   153d4:	00448713          	addi	a4,s1,4
   153d8:	009734b3          	sltu	s1,a4,s1
   153dc:	4785                	li	a5,1
   153de:	95a6                	add	a1,a1,s1
   153e0:	17ce                	slli	a5,a5,0x33
   153e2:	8fed                	and	a5,a5,a1
   153e4:	84ba                	mv	s1,a4
   153e6:	4805                	li	a6,1
   153e8:	d20612e3          	bnez	a2,1510c <__subtf3+0x186>
   153ec:	b315                	j	15110 <__subtf3+0x18a>
   153ee:	d0090ae3          	beqz	s2,15102 <__subtf3+0x17c>
   153f2:	00848713          	addi	a4,s1,8
   153f6:	b7cd                	j	153d8 <__subtf3+0x452>
   153f8:	fe090de3          	beqz	s2,153f2 <__subtf3+0x46c>
   153fc:	4805                	li	a6,1
   153fe:	4785                	li	a5,1
   15400:	17ce                	slli	a5,a5,0x33
   15402:	8fed                	and	a5,a5,a1
   15404:	4905                	li	s2,1
   15406:	d00613e3          	bnez	a2,1510c <__subtf3+0x186>
   1540a:	b319                	j	15110 <__subtf3+0x18a>
   1540c:	f80919e3          	bnez	s2,1539e <__subtf3+0x418>
   15410:	00586813          	ori	a6,a6,5
   15414:	b535                	j	15240 <__subtf3+0x2ba>
   15416:	006e64b3          	or	s1,t3,t1
   1541a:	009034b3          	snez	s1,s1
   1541e:	b931                	j	1503a <__subtf3+0xb4>
   15420:	18fd                	addi	a7,a7,-1
   15422:	2b140363          	beq	s0,a7,156c8 <__subtf3+0x742>
   15426:	2d170a63          	beq	a4,a7,156fa <__subtf3+0x774>
   1542a:	2a0e9a63          	bnez	t4,156de <__subtf3+0x758>
   1542e:	2c079f63          	bnez	a5,1570c <__subtf3+0x786>
   15432:	0ffff5b7          	lui	a1,0xffff
   15436:	4501                	li	a0,0
   15438:	158e                	slli	a1,a1,0x23
   1543a:	4841                	li	a6,16
   1543c:	00182073          	csrs	fflags,a6
   15440:	70a2                	ld	ra,40(sp)
   15442:	7402                	ld	s0,32(sp)
   15444:	64e2                	ld	s1,24(sp)
   15446:	6942                	ld	s2,16(sp)
   15448:	69a2                	ld	s3,8(sp)
   1544a:	6a02                	ld	s4,0(sp)
   1544c:	6145                	addi	sp,sp,48
   1544e:	8082                	ret
   15450:	67a1                	lui	a5,0x8
   15452:	00140693          	addi	a3,s0,1 # 8001 <exit-0x811f>
   15456:	ffe78893          	addi	a7,a5,-2 # 7ffe <exit-0x8122>
   1545a:	0116feb3          	and	t4,a3,a7
   1545e:	200e9363          	bnez	t4,15664 <__subtf3+0x6de>
   15462:	01e5e6b3          	or	a3,a1,t5
   15466:	3a041663          	bnez	s0,15812 <__subtf3+0x88c>
   1546a:	006e67b3          	or	a5,t3,t1
   1546e:	3e068763          	beqz	a3,1585c <__subtf3+0x8d6>
   15472:	2c078663          	beqz	a5,1573e <__subtf3+0x7b8>
   15476:	006f04b3          	add	s1,t5,t1
   1547a:	01e4bf33          	sltu	t5,s1,t5
   1547e:	01c58333          	add	t1,a1,t3
   15482:	01e305b3          	add	a1,t1,t5
   15486:	0335d793          	srli	a5,a1,0x33
   1548a:	8b85                	andi	a5,a5,1
   1548c:	c20780e3          	beqz	a5,150ac <__subtf3+0x126>
   15490:	57fd                	li	a5,-1
   15492:	17ce                	slli	a5,a5,0x33
   15494:	17fd                	addi	a5,a5,-1
   15496:	8dfd                	and	a1,a1,a5
   15498:	4405                	li	s0,1
   1549a:	0074f793          	andi	a5,s1,7
   1549e:	b5c5                	j	1537e <__subtf3+0x3f8>
   154a0:	406f04b3          	sub	s1,t5,t1
   154a4:	009f37b3          	sltu	a5,t5,s1
   154a8:	41c58a33          	sub	s4,a1,t3
   154ac:	40fa0a33          	sub	s4,s4,a5
   154b0:	033a5793          	srli	a5,s4,0x33
   154b4:	8b85                	andi	a5,a5,1
   154b6:	1c079a63          	bnez	a5,1568a <__subtf3+0x704>
   154ba:	0144e7b3          	or	a5,s1,s4
   154be:	b8079de3          	bnez	a5,15058 <__subtf3+0xd2>
   154c2:	19f9                	addi	s3,s3,-2
   154c4:	0019b913          	seqz	s2,s3
   154c8:	4501                	li	a0,0
   154ca:	4401                	li	s0,0
   154cc:	b5a9                	j	15316 <__subtf3+0x390>
   154ce:	67a1                	lui	a5,0x8
   154d0:	17fd                	addi	a5,a5,-1
   154d2:	d0f70ae3          	beq	a4,a5,151e6 <__subtf3+0x260>
   154d6:	4785                	li	a5,1
   154d8:	17ce                	slli	a5,a5,0x33
   154da:	4100083b          	negw	a6,a6
   154de:	8ddd                	or	a1,a1,a5
   154e0:	07400793          	li	a5,116
   154e4:	0f07c263          	blt	a5,a6,155c8 <__subtf3+0x642>
   154e8:	03f00793          	li	a5,63
   154ec:	2f07cf63          	blt	a5,a6,157ea <__subtf3+0x864>
   154f0:	04000793          	li	a5,64
   154f4:	410787bb          	subw	a5,a5,a6
   154f8:	00f594b3          	sll	s1,a1,a5
   154fc:	010f5633          	srl	a2,t5,a6
   15500:	00ff17b3          	sll	a5,t5,a5
   15504:	8cd1                	or	s1,s1,a2
   15506:	00f037b3          	snez	a5,a5
   1550a:	0105d833          	srl	a6,a1,a6
   1550e:	8cdd                	or	s1,s1,a5
   15510:	410e0e33          	sub	t3,t3,a6
   15514:	a875                	j	155d0 <__subtf3+0x64a>
   15516:	67a1                	lui	a5,0x8
   15518:	17fd                	addi	a5,a5,-1
   1551a:	84fa                	mv	s1,t5
   1551c:	e4f41be3          	bne	s0,a5,15372 <__subtf3+0x3ec>
   15520:	01e5e7b3          	or	a5,a1,t5
   15524:	e0079ce3          	bnez	a5,1533c <__subtf3+0x3b6>
   15528:	4501                	li	a0,0
   1552a:	4781                	li	a5,0
   1552c:	4801                	li	a6,0
   1552e:	b1c5                	j	1520e <__subtf3+0x288>
   15530:	006e64b3          	or	s1,t3,t1
   15534:	009034b3          	snez	s1,s1
   15538:	94fa                	add	s1,s1,t5
   1553a:	01e4bf33          	sltu	t5,s1,t5
   1553e:	95fa                	add	a1,a1,t5
   15540:	0335d793          	srli	a5,a1,0x33
   15544:	8b85                	andi	a5,a5,1
   15546:	e20786e3          	beqz	a5,15372 <__subtf3+0x3ec>
   1554a:	67a1                	lui	a5,0x8
   1554c:	0405                	addi	s0,s0,1
   1554e:	fff78713          	addi	a4,a5,-1 # 7fff <exit-0x8121>
   15552:	22e40763          	beq	s0,a4,15780 <__subtf3+0x7fa>
   15556:	577d                	li	a4,-1
   15558:	174e                	slli	a4,a4,0x33
   1555a:	177d                	addi	a4,a4,-1
   1555c:	8f6d                	and	a4,a4,a1
   1555e:	0014d793          	srli	a5,s1,0x1
   15562:	8885                	andi	s1,s1,1
   15564:	8fc5                	or	a5,a5,s1
   15566:	03f71493          	slli	s1,a4,0x3f
   1556a:	8cdd                	or	s1,s1,a5
   1556c:	00175593          	srli	a1,a4,0x1
   15570:	8b9d                	andi	a5,a5,7
   15572:	b531                	j	1537e <__subtf3+0x3f8>
   15574:	fc15051b          	addiw	a0,a0,-63
   15578:	04000613          	li	a2,64
   1557c:	00a5d7b3          	srl	a5,a1,a0
   15580:	00c70963          	beq	a4,a2,15592 <__subtf3+0x60c>
   15584:	08000713          	li	a4,128
   15588:	9f15                	subw	a4,a4,a3
   1558a:	00e595b3          	sll	a1,a1,a4
   1558e:	00ba6a33          	or	s4,s4,a1
   15592:	01403a33          	snez	s4,s4
   15596:	00fa67b3          	or	a5,s4,a5
   1559a:	84be                	mv	s1,a5
   1559c:	4581                	li	a1,0
   1559e:	be09                	j	150b0 <__subtf3+0x12a>
   155a0:	fc08079b          	addiw	a5,a6,-64
   155a4:	04000713          	li	a4,64
   155a8:	00fe57b3          	srl	a5,t3,a5
   155ac:	00e80a63          	beq	a6,a4,155c0 <__subtf3+0x63a>
   155b0:	08000713          	li	a4,128
   155b4:	4107073b          	subw	a4,a4,a6
   155b8:	00ee1733          	sll	a4,t3,a4
   155bc:	00e36333          	or	t1,t1,a4
   155c0:	006034b3          	snez	s1,t1
   155c4:	8cdd                	or	s1,s1,a5
   155c6:	bc95                	j	1503a <__subtf3+0xb4>
   155c8:	01e5e4b3          	or	s1,a1,t5
   155cc:	009034b3          	snez	s1,s1
   155d0:	409304b3          	sub	s1,t1,s1
   155d4:	00933333          	sltu	t1,t1,s1
   155d8:	406e05b3          	sub	a1,t3,t1
   155dc:	843a                	mv	s0,a4
   155de:	8936                	mv	s2,a3
   155e0:	b49d                	j	15046 <__subtf3+0xc0>
   155e2:	01e5e7b3          	or	a5,a1,t5
   155e6:	24078e63          	beqz	a5,15842 <__subtf3+0x8bc>
   155ea:	fff84813          	not	a6,a6
   155ee:	30080963          	beqz	a6,15900 <__subtf3+0x97a>
   155f2:	67a1                	lui	a5,0x8
   155f4:	17fd                	addi	a5,a5,-1
   155f6:	c8f711e3          	bne	a4,a5,15278 <__subtf3+0x2f2>
   155fa:	006e6333          	or	t1,t3,t1
   155fe:	c40300e3          	beqz	t1,1523e <__subtf3+0x2b8>
   15602:	032e5813          	srli	a6,t3,0x32
   15606:	00184813          	xori	a6,a6,1
   1560a:	060e                	slli	a2,a2,0x3
   1560c:	03de1793          	slli	a5,t3,0x3d
   15610:	00187813          	andi	a6,a6,1
   15614:	820d                	srli	a2,a2,0x3
   15616:	00f66533          	or	a0,a2,a5
   1561a:	0812                	slli	a6,a6,0x4
   1561c:	003e5793          	srli	a5,t3,0x3
   15620:	b6fd                	j	1520e <__subtf3+0x288>
   15622:	0325d813          	srli	a6,a1,0x32
   15626:	00184813          	xori	a6,a6,1
   1562a:	050e                	slli	a0,a0,0x3
   1562c:	03d59793          	slli	a5,a1,0x3d
   15630:	00187813          	andi	a6,a6,1
   15634:	810d                	srli	a0,a0,0x3
   15636:	8d5d                	or	a0,a0,a5
   15638:	0812                	slli	a6,a6,0x4
   1563a:	0035d793          	srli	a5,a1,0x3
   1563e:	bec1                	j	1520e <__subtf3+0x288>
   15640:	04000793          	li	a5,64
   15644:	410787bb          	subw	a5,a5,a6
   15648:	00fe14b3          	sll	s1,t3,a5
   1564c:	01035733          	srl	a4,t1,a6
   15650:	00f317b3          	sll	a5,t1,a5
   15654:	8cd9                	or	s1,s1,a4
   15656:	00f037b3          	snez	a5,a5
   1565a:	010e5333          	srl	t1,t3,a6
   1565e:	8cdd                	or	s1,s1,a5
   15660:	959a                	add	a1,a1,t1
   15662:	bdd9                	j	15538 <__subtf3+0x5b2>
   15664:	17fd                	addi	a5,a5,-1
   15666:	22f68263          	beq	a3,a5,1588a <__subtf3+0x904>
   1566a:	006f07b3          	add	a5,t5,t1
   1566e:	01c58733          	add	a4,a1,t3
   15672:	01e7bf33          	sltu	t5,a5,t5
   15676:	977a                	add	a4,a4,t5
   15678:	8385                	srli	a5,a5,0x1
   1567a:	03f71493          	slli	s1,a4,0x3f
   1567e:	8cdd                	or	s1,s1,a5
   15680:	00175593          	srli	a1,a4,0x1
   15684:	8b9d                	andi	a5,a5,7
   15686:	8436                	mv	s0,a3
   15688:	b9dd                	j	1537e <__subtf3+0x3f8>
   1568a:	41e304b3          	sub	s1,t1,t5
   1568e:	40be0a33          	sub	s4,t3,a1
   15692:	00933333          	sltu	t1,t1,s1
   15696:	406a0a33          	sub	s4,s4,t1
   1569a:	8936                	mv	s2,a3
   1569c:	ba75                	j	15058 <__subtf3+0xd2>
   1569e:	67a1                	lui	a5,0x8
   156a0:	17fd                	addi	a5,a5,-1
   156a2:	20f70363          	beq	a4,a5,158a8 <__subtf3+0x922>
   156a6:	85f2                	mv	a1,t3
   156a8:	849a                	mv	s1,t1
   156aa:	843a                	mv	s0,a4
   156ac:	8936                	mv	s2,a3
   156ae:	b1d1                	j	15372 <__subtf3+0x3ec>
   156b0:	006f04b3          	add	s1,t5,t1
   156b4:	01e4bf33          	sltu	t5,s1,t5
   156b8:	01c58333          	add	t1,a1,t3
   156bc:	01e305b3          	add	a1,t1,t5
   156c0:	b541                	j	15540 <__subtf3+0x5ba>
   156c2:	cc090ee3          	beqz	s2,1539e <__subtf3+0x418>
   156c6:	b3a9                	j	15410 <__subtf3+0x48a>
   156c8:	020e8763          	beqz	t4,156f6 <__subtf3+0x770>
   156cc:	0325d813          	srli	a6,a1,0x32
   156d0:	00184813          	xori	a6,a6,1
   156d4:	00187813          	andi	a6,a6,1
   156d8:	0812                	slli	a6,a6,0x4
   156da:	02870063          	beq	a4,s0,156fa <__subtf3+0x774>
   156de:	b2079ae3          	bnez	a5,15212 <__subtf3+0x28c>
   156e2:	00351713          	slli	a4,a0,0x3
   156e6:	03d59793          	slli	a5,a1,0x3d
   156ea:	830d                	srli	a4,a4,0x3
   156ec:	00e7e533          	or	a0,a5,a4
   156f0:	0035d793          	srli	a5,a1,0x3
   156f4:	be29                	j	1520e <__subtf3+0x288>
   156f6:	d2871ce3          	bne	a4,s0,1542e <__subtf3+0x4a8>
   156fa:	d20788e3          	beqz	a5,1542a <__subtf3+0x4a4>
   156fe:	032e5793          	srli	a5,t3,0x32
   15702:	8b85                	andi	a5,a5,1
   15704:	e391                	bnez	a5,15708 <__subtf3+0x782>
   15706:	4841                	li	a6,16
   15708:	b00e95e3          	bnez	t4,15212 <__subtf3+0x28c>
   1570c:	00361793          	slli	a5,a2,0x3
   15710:	838d                	srli	a5,a5,0x3
   15712:	03de1513          	slli	a0,t3,0x3d
   15716:	8d5d                	or	a0,a0,a5
   15718:	8936                	mv	s2,a3
   1571a:	003e5793          	srli	a5,t3,0x3
   1571e:	bcc5                	j	1520e <__subtf3+0x288>
   15720:	406f04b3          	sub	s1,t5,t1
   15724:	009f3f33          	sltu	t5,t5,s1
   15728:	41c58333          	sub	t1,a1,t3
   1572c:	41e305b3          	sub	a1,t1,t5
   15730:	ba19                	j	15046 <__subtf3+0xc0>
   15732:	12078063          	beqz	a5,15852 <__subtf3+0x8cc>
   15736:	4781                	li	a5,0
   15738:	85f2                	mv	a1,t3
   1573a:	8f1a                	mv	t5,t1
   1573c:	8936                	mv	s2,a3
   1573e:	84fa                	mv	s1,t5
   15740:	baa5                	j	150b8 <__subtf3+0x132>
   15742:	84fa                	mv	s1,t5
   15744:	c31417e3          	bne	s0,a7,15372 <__subtf3+0x3ec>
   15748:	bbe1                	j	15520 <__subtf3+0x59a>
   1574a:	4805                	li	a6,1
   1574c:	98090ae3          	beqz	s2,150e0 <__subtf3+0x15a>
   15750:	ff863713          	sltiu	a4,a2,-8
   15754:	00174713          	xori	a4,a4,1
   15758:	1702                	slli	a4,a4,0x20
   1575a:	9301                	srli	a4,a4,0x20
   1575c:	96ba                	add	a3,a3,a4
   1575e:	b249                	j	150e0 <__subtf3+0x15a>
   15760:	00f67713          	andi	a4,a2,15
   15764:	4511                	li	a0,4
   15766:	96a70de3          	beq	a4,a0,150e0 <__subtf3+0x15a>
   1576a:	ffc63713          	sltiu	a4,a2,-4
   1576e:	00174713          	xori	a4,a4,1
   15772:	1702                	slli	a4,a4,0x20
   15774:	9301                	srli	a4,a4,0x20
   15776:	96ba                	add	a3,a3,a4
   15778:	b2a5                	j	150e0 <__subtf3+0x15a>
   1577a:	960913e3          	bnez	s2,150e0 <__subtf3+0x15a>
   1577e:	bfc9                	j	15750 <__subtf3+0x7ca>
   15780:	04098e63          	beqz	s3,157dc <__subtf3+0x856>
   15784:	470d                	li	a4,3
   15786:	1ae98063          	beq	s3,a4,15926 <__subtf3+0x9a0>
   1578a:	4709                	li	a4,2
   1578c:	4815                	li	a6,5
   1578e:	c0e992e3          	bne	s3,a4,15392 <__subtf3+0x40c>
   15792:	aa0917e3          	bnez	s2,15240 <__subtf3+0x2ba>
   15796:	ffe78413          	addi	s0,a5,-2 # 7ffe <exit-0x8122>
   1579a:	55fd                	li	a1,-1
   1579c:	54fd                	li	s1,-1
   1579e:	ba9d                	j	15114 <__subtf3+0x18e>
   157a0:	03371793          	slli	a5,a4,0x33
   157a4:	8fed                	and	a5,a5,a1
   157a6:	960695e3          	bnez	a3,15110 <__subtf3+0x18a>
   157aa:	960803e3          	beqz	a6,15110 <__subtf3+0x18a>
   157ae:	00286813          	ori	a6,a6,2
   157b2:	bab9                	j	15110 <__subtf3+0x18a>
   157b4:	01e5ef33          	or	t5,a1,t5
   157b8:	a80f03e3          	beqz	t5,1523e <__subtf3+0x2b8>
   157bc:	0325d813          	srli	a6,a1,0x32
   157c0:	00184813          	xori	a6,a6,1
   157c4:	003ed713          	srli	a4,t4,0x3
   157c8:	03d59793          	slli	a5,a1,0x3d
   157cc:	00187813          	andi	a6,a6,1
   157d0:	8d79                	and	a0,a0,a4
   157d2:	8d5d                	or	a0,a0,a5
   157d4:	0812                	slli	a6,a6,0x4
   157d6:	0035d793          	srli	a5,a1,0x3
   157da:	bc15                	j	1520e <__subtf3+0x288>
   157dc:	4815                	li	a6,5
   157de:	b48d                	j	15240 <__subtf3+0x2ba>
   157e0:	01e5e4b3          	or	s1,a1,t5
   157e4:	009034b3          	snez	s1,s1
   157e8:	b4c9                	j	152aa <__subtf3+0x324>
   157ea:	fc08079b          	addiw	a5,a6,-64
   157ee:	04000613          	li	a2,64
   157f2:	00f5d7b3          	srl	a5,a1,a5
   157f6:	00c80a63          	beq	a6,a2,1580a <__subtf3+0x884>
   157fa:	08000613          	li	a2,128
   157fe:	4106063b          	subw	a2,a2,a6
   15802:	00c59633          	sll	a2,a1,a2
   15806:	00cf6f33          	or	t5,t5,a2
   1580a:	01e034b3          	snez	s1,t5
   1580e:	8cdd                	or	s1,s1,a5
   15810:	b3c1                	j	155d0 <__subtf3+0x64a>
   15812:	17fd                	addi	a5,a5,-1
   15814:	0af40863          	beq	s0,a5,158c4 <__subtf3+0x93e>
   15818:	14f70063          	beq	a4,a5,15958 <__subtf3+0x9d2>
   1581c:	cae9                	beqz	a3,158ee <__subtf3+0x968>
   1581e:	006e6333          	or	t1,t3,t1
   15822:	9e0318e3          	bnez	t1,15212 <__subtf3+0x28c>
   15826:	bd75                	j	156e2 <__subtf3+0x75c>
   15828:	41e304b3          	sub	s1,t1,t5
   1582c:	40be0e33          	sub	t3,t3,a1
   15830:	009337b3          	sltu	a5,t1,s1
   15834:	40fe05b3          	sub	a1,t3,a5
   15838:	843a                	mv	s0,a4
   1583a:	8936                	mv	s2,a3
   1583c:	b029                	j	15046 <__subtf3+0xc0>
   1583e:	8936                	mv	s2,a3
   15840:	bafd                	j	1523e <__subtf3+0x2b8>
   15842:	67a1                	lui	a5,0x8
   15844:	17fd                	addi	a5,a5,-1
   15846:	0ef70963          	beq	a4,a5,15938 <__subtf3+0x9b2>
   1584a:	85f2                	mv	a1,t3
   1584c:	849a                	mv	s1,t1
   1584e:	843a                	mv	s0,a4
   15850:	b60d                	j	15372 <__subtf3+0x3ec>
   15852:	19f9                	addi	s3,s3,-2
   15854:	0019b913          	seqz	s2,s3
   15858:	4501                	li	a0,0
   1585a:	bc75                	j	15316 <__subtf3+0x390>
   1585c:	85f2                	mv	a1,t3
   1585e:	849a                	mv	s1,t1
   15860:	b881                	j	150b0 <__subtf3+0x12a>
   15862:	fc08079b          	addiw	a5,a6,-64
   15866:	04000693          	li	a3,64
   1586a:	00f5d7b3          	srl	a5,a1,a5
   1586e:	00d80a63          	beq	a6,a3,15882 <__subtf3+0x8fc>
   15872:	08000693          	li	a3,128
   15876:	410686bb          	subw	a3,a3,a6
   1587a:	00d596b3          	sll	a3,a1,a3
   1587e:	00df6f33          	or	t5,t5,a3
   15882:	01e034b3          	snez	s1,t5
   15886:	8cdd                	or	s1,s1,a5
   15888:	b40d                	j	152aa <__subtf3+0x324>
   1588a:	f40989e3          	beqz	s3,157dc <__subtf3+0x856>
   1588e:	478d                	li	a5,3
   15890:	0ef98263          	beq	s3,a5,15974 <__subtf3+0x9ee>
   15894:	4789                	li	a5,2
   15896:	4815                	li	a6,5
   15898:	b0f993e3          	bne	s3,a5,1539e <__subtf3+0x418>
   1589c:	9a0912e3          	bnez	s2,15240 <__subtf3+0x2ba>
   158a0:	8446                	mv	s0,a7
   158a2:	55fd                	li	a1,-1
   158a4:	54fd                	li	s1,-1
   158a6:	b0bd                	j	15114 <__subtf3+0x18e>
   158a8:	006e67b3          	or	a5,t3,t1
   158ac:	c7c5                	beqz	a5,15954 <__subtf3+0x9ce>
   158ae:	032e5813          	srli	a6,t3,0x32
   158b2:	00184813          	xori	a6,a6,1
   158b6:	00187813          	andi	a6,a6,1
   158ba:	0812                	slli	a6,a6,0x4
   158bc:	85f2                	mv	a1,t3
   158be:	8f1a                	mv	t5,t1
   158c0:	8936                	mv	s2,a3
   158c2:	b461                	j	1534a <__subtf3+0x3c4>
   158c4:	c2cd                	beqz	a3,15966 <__subtf3+0x9e0>
   158c6:	0325d813          	srli	a6,a1,0x32
   158ca:	00184813          	xori	a6,a6,1
   158ce:	00187813          	andi	a6,a6,1
   158d2:	0812                	slli	a6,a6,0x4
   158d4:	f48715e3          	bne	a4,s0,1581e <__subtf3+0x898>
   158d8:	006e6333          	or	t1,t3,t1
   158dc:	e00303e3          	beqz	t1,156e2 <__subtf3+0x75c>
   158e0:	032e5793          	srli	a5,t3,0x32
   158e4:	8b85                	andi	a5,a5,1
   158e6:	e391                	bnez	a5,158ea <__subtf3+0x964>
   158e8:	4841                	li	a6,16
   158ea:	920694e3          	bnez	a3,15212 <__subtf3+0x28c>
   158ee:	00361793          	slli	a5,a2,0x3
   158f2:	838d                	srli	a5,a5,0x3
   158f4:	03de1513          	slli	a0,t3,0x3d
   158f8:	8d5d                	or	a0,a0,a5
   158fa:	003e5793          	srli	a5,t3,0x3
   158fe:	ba01                	j	1520e <__subtf3+0x288>
   15900:	006f04b3          	add	s1,t5,t1
   15904:	9e2e                	add	t3,t3,a1
   15906:	0064b7b3          	sltu	a5,s1,t1
   1590a:	00fe05b3          	add	a1,t3,a5
   1590e:	843a                	mv	s0,a4
   15910:	b905                	j	15540 <__subtf3+0x5ba>
   15912:	00e667b3          	or	a5,a2,a4
   15916:	df95                	beqz	a5,15852 <__subtf3+0x8cc>
   15918:	8f32                	mv	t5,a2
   1591a:	00767793          	andi	a5,a2,7
   1591e:	85ba                	mv	a1,a4
   15920:	84fa                	mv	s1,t5
   15922:	f96ff06f          	j	150b8 <__subtf3+0x132>
   15926:	4815                	li	a6,5
   15928:	90090ce3          	beqz	s2,15240 <__subtf3+0x2ba>
   1592c:	54fd                	li	s1,-1
   1592e:	55fd                	li	a1,-1
   15930:	ffe78413          	addi	s0,a5,-2 # 7ffe <exit-0x8122>
   15934:	4601                	li	a2,0
   15936:	b4e1                	j	153fe <__subtf3+0x478>
   15938:	006e67b3          	or	a5,t3,t1
   1593c:	be0786e3          	beqz	a5,15528 <__subtf3+0x5a2>
   15940:	032e5813          	srli	a6,t3,0x32
   15944:	00184813          	xori	a6,a6,1
   15948:	00187813          	andi	a6,a6,1
   1594c:	0812                	slli	a6,a6,0x4
   1594e:	85f2                	mv	a1,t3
   15950:	8f1a                	mv	t5,t1
   15952:	bae5                	j	1534a <__subtf3+0x3c4>
   15954:	8936                	mv	s2,a3
   15956:	bec9                	j	15528 <__subtf3+0x5a2>
   15958:	006e6333          	or	t1,t3,t1
   1595c:	f80312e3          	bnez	t1,158e0 <__subtf3+0x95a>
   15960:	d80691e3          	bnez	a3,156e2 <__subtf3+0x75c>
   15964:	b769                	j	158ee <__subtf3+0x968>
   15966:	f88714e3          	bne	a4,s0,158ee <__subtf3+0x968>
   1596a:	006e6333          	or	t1,t3,t1
   1596e:	f60319e3          	bnez	t1,158e0 <__subtf3+0x95a>
   15972:	bfb5                	j	158ee <__subtf3+0x968>
   15974:	e60904e3          	beqz	s2,157dc <__subtf3+0x856>
   15978:	4601                	li	a2,0
   1597a:	4815                	li	a6,5
   1597c:	54fd                	li	s1,-1
   1597e:	55fd                	li	a1,-1
   15980:	8446                	mv	s0,a7
   15982:	bcb5                	j	153fe <__subtf3+0x478>

0000000000015984 <__fixtfsi>:
   15984:	882a                	mv	a6,a0
   15986:	002027f3          	frrm	a5
   1598a:	6611                	lui	a2,0x4
   1598c:	00159793          	slli	a5,a1,0x1
   15990:	01059713          	slli	a4,a1,0x10
   15994:	93c5                	srli	a5,a5,0x31
   15996:	ffe60693          	addi	a3,a2,-2 # 3ffe <exit-0xc122>
   1599a:	8341                	srli	a4,a4,0x10
   1599c:	91fd                	srli	a1,a1,0x3f
   1599e:	00f6c863          	blt	a3,a5,159ae <__fixtfsi+0x2a>
   159a2:	cbad                	beqz	a5,15a14 <__fixtfsi+0x90>
   159a4:	4501                	li	a0,0
   159a6:	4685                	li	a3,1
   159a8:	0016a073          	csrs	fflags,a3
   159ac:	8082                	ret
   159ae:	01d60693          	addi	a3,a2,29
   159b2:	02f6d563          	bge	a3,a5,159dc <__fixtfsi+0x58>
   159b6:	800006b7          	lui	a3,0x80000
   159ba:	fff6c693          	not	a3,a3
   159be:	00b6853b          	addw	a0,a3,a1
   159c2:	cdb1                	beqz	a1,15a1e <__fixtfsi+0x9a>
   159c4:	0679                	addi	a2,a2,30
   159c6:	46c1                	li	a3,16
   159c8:	fec790e3          	bne	a5,a2,159a8 <__fixtfsi+0x24>
   159cc:	01175793          	srli	a5,a4,0x11
   159d0:	ffe1                	bnez	a5,159a8 <__fixtfsi+0x24>
   159d2:	173e                	slli	a4,a4,0x2f
   159d4:	01076733          	or	a4,a4,a6
   159d8:	eb15                	bnez	a4,15a0c <__fixtfsi+0x88>
   159da:	8082                	ret
   159dc:	4685                	li	a3,1
   159de:	16c2                	slli	a3,a3,0x30
   159e0:	8f55                	or	a4,a4,a3
   159e2:	6611                	lui	a2,0x4
   159e4:	76f1                	lui	a3,0xffffc
   159e6:	26c5                	addiw	a3,a3,17
   159e8:	02f6061b          	addiw	a2,a2,47
   159ec:	9ebd                	addw	a3,a3,a5
   159ee:	40f607bb          	subw	a5,a2,a5
   159f2:	00d716b3          	sll	a3,a4,a3
   159f6:	00f75733          	srl	a4,a4,a5
   159fa:	8ec9                	or	a3,a3,a0
   159fc:	0007079b          	sext.w	a5,a4
   15a00:	c199                	beqz	a1,15a06 <__fixtfsi+0x82>
   15a02:	40f007bb          	negw	a5,a5
   15a06:	0007851b          	sext.w	a0,a5
   15a0a:	ca89                	beqz	a3,15a1c <__fixtfsi+0x98>
   15a0c:	4685                	li	a3,1
   15a0e:	0016a073          	csrs	fflags,a3
   15a12:	8082                	ret
   15a14:	8f49                	or	a4,a4,a0
   15a16:	4501                	li	a0,0
   15a18:	fb75                	bnez	a4,15a0c <__fixtfsi+0x88>
   15a1a:	8082                	ret
   15a1c:	8082                	ret
   15a1e:	46c1                	li	a3,16
   15a20:	b761                	j	159a8 <__fixtfsi+0x24>

0000000000015a22 <__fixunstfsi>:
   15a22:	002027f3          	frrm	a5
   15a26:	6611                	lui	a2,0x4
   15a28:	00159793          	slli	a5,a1,0x1
   15a2c:	01059713          	slli	a4,a1,0x10
   15a30:	93c5                	srli	a5,a5,0x31
   15a32:	ffe60693          	addi	a3,a2,-2 # 3ffe <exit-0xc122>
   15a36:	8341                	srli	a4,a4,0x10
   15a38:	91fd                	srli	a1,a1,0x3f
   15a3a:	00f6c863          	blt	a3,a5,15a4a <__fixunstfsi+0x28>
   15a3e:	c395                	beqz	a5,15a62 <__fixunstfsi+0x40>
   15a40:	4501                	li	a0,0
   15a42:	4785                	li	a5,1
   15a44:	0017a073          	csrs	fflags,a5
   15a48:	8082                	ret
   15a4a:	0015b693          	seqz	a3,a1
   15a4e:	96b2                	add	a3,a3,a2
   15a50:	06f9                	addi	a3,a3,30
   15a52:	00d7cb63          	blt	a5,a3,15a68 <__fixunstfsi+0x46>
   15a56:	fff5851b          	addiw	a0,a1,-1
   15a5a:	47c1                	li	a5,16
   15a5c:	0017a073          	csrs	fflags,a5
   15a60:	8082                	ret
   15a62:	8d59                	or	a0,a0,a4
   15a64:	fd71                	bnez	a0,15a40 <__fixunstfsi+0x1e>
   15a66:	8082                	ret
   15a68:	e585                	bnez	a1,15a90 <__fixunstfsi+0x6e>
   15a6a:	4685                	li	a3,1
   15a6c:	16c2                	slli	a3,a3,0x30
   15a6e:	8f55                	or	a4,a4,a3
   15a70:	76f1                	lui	a3,0xffffc
   15a72:	26c5                	addiw	a3,a3,17
   15a74:	6611                	lui	a2,0x4
   15a76:	9ebd                	addw	a3,a3,a5
   15a78:	02f6061b          	addiw	a2,a2,47
   15a7c:	9e1d                	subw	a2,a2,a5
   15a7e:	00d717b3          	sll	a5,a4,a3
   15a82:	8fc9                	or	a5,a5,a0
   15a84:	00c75733          	srl	a4,a4,a2
   15a88:	0007051b          	sext.w	a0,a4
   15a8c:	e789                	bnez	a5,15a96 <__fixunstfsi+0x74>
   15a8e:	8082                	ret
   15a90:	4501                	li	a0,0
   15a92:	47c1                	li	a5,16
   15a94:	bf45                	j	15a44 <__fixunstfsi+0x22>
   15a96:	4785                	li	a5,1
   15a98:	b775                	j	15a44 <__fixunstfsi+0x22>

0000000000015a9a <__floatsitf>:
   15a9a:	1101                	addi	sp,sp,-32
   15a9c:	ec06                	sd	ra,24(sp)
   15a9e:	e822                	sd	s0,16(sp)
   15aa0:	e426                	sd	s1,8(sp)
   15aa2:	c531                	beqz	a0,15aee <__floatsitf+0x54>
   15aa4:	0005079b          	sext.w	a5,a0
   15aa8:	01f5549b          	srliw	s1,a0,0x1f
   15aac:	04054563          	bltz	a0,15af6 <__floatsitf+0x5c>
   15ab0:	02079413          	slli	s0,a5,0x20
   15ab4:	9001                	srli	s0,s0,0x20
   15ab6:	8522                	mv	a0,s0
   15ab8:	17c000ef          	jal	ra,15c34 <__clzdi2>
   15abc:	6711                	lui	a4,0x4
   15abe:	ff15079b          	addiw	a5,a0,-15
   15ac2:	03e7071b          	addiw	a4,a4,62
   15ac6:	00f417b3          	sll	a5,s0,a5
   15aca:	9f09                	subw	a4,a4,a0
   15acc:	07c2                	slli	a5,a5,0x10
   15ace:	1746                	slli	a4,a4,0x31
   15ad0:	83c1                	srli	a5,a5,0x10
   15ad2:	9345                	srli	a4,a4,0x31
   15ad4:	60e2                	ld	ra,24(sp)
   15ad6:	6442                	ld	s0,16(sp)
   15ad8:	00f49593          	slli	a1,s1,0xf
   15adc:	07c2                	slli	a5,a5,0x10
   15ade:	8dd9                	or	a1,a1,a4
   15ae0:	15c2                	slli	a1,a1,0x30
   15ae2:	83c1                	srli	a5,a5,0x10
   15ae4:	64a2                	ld	s1,8(sp)
   15ae6:	4501                	li	a0,0
   15ae8:	8ddd                	or	a1,a1,a5
   15aea:	6105                	addi	sp,sp,32
   15aec:	8082                	ret
   15aee:	4481                	li	s1,0
   15af0:	4701                	li	a4,0
   15af2:	4781                	li	a5,0
   15af4:	b7c5                	j	15ad4 <__floatsitf+0x3a>
   15af6:	40f007bb          	negw	a5,a5
   15afa:	bf5d                	j	15ab0 <__floatsitf+0x16>

0000000000015afc <__floatunsitf>:
   15afc:	cd1d                	beqz	a0,15b3a <__floatunsitf+0x3e>
   15afe:	1141                	addi	sp,sp,-16
   15b00:	e022                	sd	s0,0(sp)
   15b02:	02051413          	slli	s0,a0,0x20
   15b06:	9001                	srli	s0,s0,0x20
   15b08:	8522                	mv	a0,s0
   15b0a:	e406                	sd	ra,8(sp)
   15b0c:	128000ef          	jal	ra,15c34 <__clzdi2>
   15b10:	ff15079b          	addiw	a5,a0,-15
   15b14:	6591                	lui	a1,0x4
   15b16:	00f417b3          	sll	a5,s0,a5
   15b1a:	03e5859b          	addiw	a1,a1,62
   15b1e:	9d89                	subw	a1,a1,a0
   15b20:	07c2                	slli	a5,a5,0x10
   15b22:	60a2                	ld	ra,8(sp)
   15b24:	6402                	ld	s0,0(sp)
   15b26:	15c6                	slli	a1,a1,0x31
   15b28:	83c1                	srli	a5,a5,0x10
   15b2a:	91c5                	srli	a1,a1,0x31
   15b2c:	07c2                	slli	a5,a5,0x10
   15b2e:	15c2                	slli	a1,a1,0x30
   15b30:	83c1                	srli	a5,a5,0x10
   15b32:	4501                	li	a0,0
   15b34:	8ddd                	or	a1,a1,a5
   15b36:	0141                	addi	sp,sp,16
   15b38:	8082                	ret
   15b3a:	4781                	li	a5,0
   15b3c:	4581                	li	a1,0
   15b3e:	07c2                	slli	a5,a5,0x10
   15b40:	83c1                	srli	a5,a5,0x10
   15b42:	15c2                	slli	a1,a1,0x30
   15b44:	4501                	li	a0,0
   15b46:	8ddd                	or	a1,a1,a5
   15b48:	8082                	ret

0000000000015b4a <__extenddftf2>:
   15b4a:	1101                	addi	sp,sp,-32
   15b4c:	e2050753          	fmv.x.d	a4,fa0
   15b50:	ec06                	sd	ra,24(sp)
   15b52:	e822                	sd	s0,16(sp)
   15b54:	e426                	sd	s1,8(sp)
   15b56:	002027f3          	frrm	a5
   15b5a:	03475793          	srli	a5,a4,0x34
   15b5e:	7ff7f793          	andi	a5,a5,2047
   15b62:	567d                	li	a2,-1
   15b64:	00178693          	addi	a3,a5,1
   15b68:	00c65513          	srli	a0,a2,0xc
   15b6c:	7fe6f693          	andi	a3,a3,2046
   15b70:	00e57433          	and	s0,a0,a4
   15b74:	03f75493          	srli	s1,a4,0x3f
   15b78:	c695                	beqz	a3,15ba4 <__extenddftf2+0x5a>
   15b7a:	6711                	lui	a4,0x4
   15b7c:	c0070713          	addi	a4,a4,-1024 # 3c00 <exit-0xc520>
   15b80:	97ba                	add	a5,a5,a4
   15b82:	17c6                	slli	a5,a5,0x31
   15b84:	00445593          	srli	a1,s0,0x4
   15b88:	93c5                	srli	a5,a5,0x31
   15b8a:	1472                	slli	s0,s0,0x3c
   15b8c:	17c6                	slli	a5,a5,0x31
   15b8e:	8385                	srli	a5,a5,0x1
   15b90:	03f49713          	slli	a4,s1,0x3f
   15b94:	8ddd                	or	a1,a1,a5
   15b96:	8522                	mv	a0,s0
   15b98:	8dd9                	or	a1,a1,a4
   15b9a:	60e2                	ld	ra,24(sp)
   15b9c:	6442                	ld	s0,16(sp)
   15b9e:	64a2                	ld	s1,8(sp)
   15ba0:	6105                	addi	sp,sp,32
   15ba2:	8082                	ret
   15ba4:	eb9d                	bnez	a5,15bda <__extenddftf2+0x90>
   15ba6:	c835                	beqz	s0,15c1a <__extenddftf2+0xd0>
   15ba8:	8522                	mv	a0,s0
   15baa:	08a000ef          	jal	ra,15c34 <__clzdi2>
   15bae:	0005071b          	sext.w	a4,a0
   15bb2:	47b9                	li	a5,14
   15bb4:	06e7ca63          	blt	a5,a4,15c28 <__extenddftf2+0xde>
   15bb8:	45bd                	li	a1,15
   15bba:	9d89                	subw	a1,a1,a0
   15bbc:	0315079b          	addiw	a5,a0,49
   15bc0:	00b455b3          	srl	a1,s0,a1
   15bc4:	00f41433          	sll	s0,s0,a5
   15bc8:	6791                	lui	a5,0x4
   15bca:	c0c7879b          	addiw	a5,a5,-1012
   15bce:	9f89                	subw	a5,a5,a0
   15bd0:	05c2                	slli	a1,a1,0x10
   15bd2:	17c6                	slli	a5,a5,0x31
   15bd4:	81c1                	srli	a1,a1,0x10
   15bd6:	93c5                	srli	a5,a5,0x31
   15bd8:	bf55                	j	15b8c <__extenddftf2+0x42>
   15bda:	c039                	beqz	s0,15c20 <__extenddftf2+0xd6>
   15bdc:	4705                	li	a4,1
   15bde:	173e                	slli	a4,a4,0x2f
   15be0:	00445593          	srli	a1,s0,0x4
   15be4:	8dd9                	or	a1,a1,a4
   15be6:	03345793          	srli	a5,s0,0x33
   15bea:	8241                	srli	a2,a2,0x10
   15bec:	07fff6b7          	lui	a3,0x7fff
   15bf0:	1692                	slli	a3,a3,0x24
   15bf2:	0017c793          	xori	a5,a5,1
   15bf6:	8df1                	and	a1,a1,a2
   15bf8:	8dd5                	or	a1,a1,a3
   15bfa:	8b85                	andi	a5,a5,1
   15bfc:	03f49713          	slli	a4,s1,0x3f
   15c00:	0047969b          	slliw	a3,a5,0x4
   15c04:	03c41513          	slli	a0,s0,0x3c
   15c08:	8dd9                	or	a1,a1,a4
   15c0a:	dbc1                	beqz	a5,15b9a <__extenddftf2+0x50>
   15c0c:	0016a073          	csrs	fflags,a3
   15c10:	60e2                	ld	ra,24(sp)
   15c12:	6442                	ld	s0,16(sp)
   15c14:	64a2                	ld	s1,8(sp)
   15c16:	6105                	addi	sp,sp,32
   15c18:	8082                	ret
   15c1a:	4781                	li	a5,0
   15c1c:	4581                	li	a1,0
   15c1e:	b7bd                	j	15b8c <__extenddftf2+0x42>
   15c20:	67a1                	lui	a5,0x8
   15c22:	17fd                	addi	a5,a5,-1
   15c24:	4581                	li	a1,0
   15c26:	b79d                	j	15b8c <__extenddftf2+0x42>
   15c28:	ff15059b          	addiw	a1,a0,-15
   15c2c:	00b415b3          	sll	a1,s0,a1
   15c30:	4401                	li	s0,0
   15c32:	bf59                	j	15bc8 <__extenddftf2+0x7e>

0000000000015c34 <__clzdi2>:
   15c34:	03800793          	li	a5,56
   15c38:	00f55733          	srl	a4,a0,a5
   15c3c:	0ff77693          	zext.b	a3,a4
   15c40:	ee99                	bnez	a3,15c5e <__clzdi2+0x2a>
   15c42:	17e1                	addi	a5,a5,-8
   15c44:	fbf5                	bnez	a5,15c38 <__clzdi2+0x4>
   15c46:	00002797          	auipc	a5,0x2
   15c4a:	51a7b783          	ld	a5,1306(a5) # 18160 <_GLOBAL_OFFSET_TABLE_+0x58>
   15c4e:	97aa                	add	a5,a5,a0
   15c50:	0007c503          	lbu	a0,0(a5)
   15c54:	04000693          	li	a3,64
   15c58:	40a6853b          	subw	a0,a3,a0
   15c5c:	8082                	ret
   15c5e:	04000693          	li	a3,64
   15c62:	8e9d                	sub	a3,a3,a5
   15c64:	853a                	mv	a0,a4
   15c66:	00002797          	auipc	a5,0x2
   15c6a:	4fa7b783          	ld	a5,1274(a5) # 18160 <_GLOBAL_OFFSET_TABLE_+0x58>
   15c6e:	97aa                	add	a5,a5,a0
   15c70:	0007c503          	lbu	a0,0(a5)
   15c74:	40a6853b          	subw	a0,a3,a0
   15c78:	8082                	ret
