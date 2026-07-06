
riscv_workspace/experiments/programs/trackmaker_load_seq_sum:     file format elf64-littleriscv


Disassembly of section .text:

0000000000010120 <exit>:
   10120:	1101                	addi	sp,sp,-32
   10122:	e42a                	sd	a0,8(sp)
   10124:	ec06                	sd	ra,24(sp)
   10126:	354000ef          	jal	ra,1047a <__funcs_on_exit>
   1012a:	352000ef          	jal	ra,1047c <__libc_exit_fini>
   1012e:	00008317          	auipc	t1,0x8
   10132:	01a33303          	ld	t1,26(t1) # 18148 <_GLOBAL_OFFSET_TABLE_+0x40>
   10136:	9302                	jalr	t1
   10138:	6522                	ld	a0,8(sp)
   1013a:	5f2030ef          	jal	ra,1372c <_Exit>
	...

0000000000010140 <main>:
#include <stdlib.h>

enum { ARRAY_SIZE = 1 << 20, ROUNDS = 128 };

int main(void)
{
   10140:	ff010113          	addi	sp,sp,-16
  uint64_t* data = (uint64_t*)malloc(sizeof(*data) * ARRAY_SIZE);
   10144:	00800537          	lui	a0,0x800
{
   10148:	00113423          	sd	ra,8(sp)
   1014c:	00813023          	sd	s0,0(sp)
  uint64_t* data = (uint64_t*)malloc(sizeof(*data) * ARRAY_SIZE);
   10150:	5ae000ef          	jal	ra,106fe <malloc>
  if (data == NULL) {
   10154:	06050e63          	beqz	a0,101d0 <main+0x90>
    return 1;
  }

  for (size_t i = 0; i < ARRAY_SIZE; ++i) {
   10158:	00d00637          	lui	a2,0xd00
   1015c:	00050413          	mv	s0,a0
   10160:	00050693          	mv	a3,a0
  if (data == NULL) {
   10164:	00050713          	mv	a4,a0
   10168:	00700793          	li	a5,7
  for (size_t i = 0; i < ARRAY_SIZE; ++i) {
   1016c:	00760613          	addi	a2,a2,7 # d00007 <__BSS_END__+0xce744f>
    data[i] = (uint64_t)(i * 13U + 7U);
   10170:	00f73023          	sd	a5,0(a4)
  for (size_t i = 0; i < ARRAY_SIZE; ++i) {
   10174:	00d78793          	addi	a5,a5,13
   10178:	00870713          	addi	a4,a4,8
   1017c:	fec79ae3          	bne	a5,a2,10170 <main+0x30>
   10180:	00800637          	lui	a2,0x800
   10184:	00c40633          	add	a2,s0,a2
  }

  uint64_t sum = 0;
   10188:	00000593          	li	a1,0
  for (size_t round = 0; round < ROUNDS; ++round) {
    for (size_t i = 0; i < ARRAY_SIZE; ++i) {
      sum += data[i];
   1018c:	0006b703          	ld	a4,0(a3)
   10190:	08000793          	li	a5,128
    for (size_t i = 0; i < ARRAY_SIZE; ++i) {
   10194:	fff78793          	addi	a5,a5,-1
      sum += data[i];
   10198:	00e585b3          	add	a1,a1,a4
    for (size_t i = 0; i < ARRAY_SIZE; ++i) {
   1019c:	fe079ce3          	bnez	a5,10194 <main+0x54>
  for (size_t round = 0; round < ROUNDS; ++round) {
   101a0:	00868693          	addi	a3,a3,8
   101a4:	fec694e3          	bne	a3,a2,1018c <main+0x4c>
    }
  }

  printf("load_seq_sum=%llu\n", (unsigned long long)sum);
   101a8:	00016537          	lui	a0,0x16
   101ac:	c8050513          	addi	a0,a0,-896 # 15c80 <__clzdi2+0x54>
   101b0:	766010ef          	jal	ra,11916 <printf>
  free(data);
   101b4:	00040513          	mv	a0,s0
   101b8:	2fc000ef          	jal	ra,104b4 <free>
  return 0;
   101bc:	00000513          	li	a0,0
}
   101c0:	00813083          	ld	ra,8(sp)
   101c4:	00013403          	ld	s0,0(sp)
   101c8:	01010113          	addi	sp,sp,16
   101cc:	00008067          	ret
    return 1;
   101d0:	00100513          	li	a0,1
   101d4:	fedff06f          	j	101c0 <main+0x80>

00000000000101d8 <_start>:
   101d8:	00008197          	auipc	gp,0x8
   101dc:	62818193          	addi	gp,gp,1576 # 18800 <__global_pointer$>
   101e0:	850a                	mv	a0,sp
   101e2:	00000593          	li	a1,0
   101e6:	ff017113          	andi	sp,sp,-16
   101ea:	a009                	j	101ec <_start_c>

00000000000101ec <_start_c>:
   101ec:	410c                	lw	a1,0(a0)
   101ee:	00850613          	addi	a2,a0,8
   101f2:	4781                	li	a5,0
   101f4:	00008717          	auipc	a4,0x8
   101f8:	f6473703          	ld	a4,-156(a4) # 18158 <_GLOBAL_OFFSET_TABLE_+0x50>
   101fc:	00008697          	auipc	a3,0x8
   10200:	f2c6b683          	ld	a3,-212(a3) # 18128 <_GLOBAL_OFFSET_TABLE_+0x20>
   10204:	00008517          	auipc	a0,0x8
   10208:	f3c53503          	ld	a0,-196(a0) # 18140 <_GLOBAL_OFFSET_TABLE_+0x38>
   1020c:	ac2d                	j	10446 <__libc_start_main>

000000000001020e <deregister_tm_clones>:
   1020e:	8f818793          	addi	a5,gp,-1800 # 180f8 <__TMC_END__>
   10212:	8f818713          	addi	a4,gp,-1800 # 180f8 <__TMC_END__>
   10216:	00f70863          	beq	a4,a5,10226 <deregister_tm_clones+0x18>
   1021a:	00000793          	li	a5,0
   1021e:	c781                	beqz	a5,10226 <deregister_tm_clones+0x18>
   10220:	8f818513          	addi	a0,gp,-1800 # 180f8 <__TMC_END__>
   10224:	8782                	jr	a5
   10226:	8082                	ret

0000000000010228 <register_tm_clones>:
   10228:	8f818793          	addi	a5,gp,-1800 # 180f8 <__TMC_END__>
   1022c:	8f818593          	addi	a1,gp,-1800 # 180f8 <__TMC_END__>
   10230:	8d9d                	sub	a1,a1,a5
   10232:	4035d793          	srai	a5,a1,0x3
   10236:	91fd                	srli	a1,a1,0x3f
   10238:	95be                	add	a1,a1,a5
   1023a:	8585                	srai	a1,a1,0x1
   1023c:	c599                	beqz	a1,1024a <register_tm_clones+0x22>
   1023e:	00000793          	li	a5,0
   10242:	c781                	beqz	a5,1024a <register_tm_clones+0x22>
   10244:	8f818513          	addi	a0,gp,-1800 # 180f8 <__TMC_END__>
   10248:	8782                	jr	a5
   1024a:	8082                	ret

000000000001024c <__do_global_dtors_aux>:
   1024c:	1141                	addi	sp,sp,-16
   1024e:	e022                	sd	s0,0(sp)
   10250:	9801c783          	lbu	a5,-1664(gp) # 18180 <completed.1>
   10254:	e406                	sd	ra,8(sp)
   10256:	e385                	bnez	a5,10276 <__do_global_dtors_aux+0x2a>
   10258:	fb7ff0ef          	jal	ra,1020e <deregister_tm_clones>
   1025c:	00000793          	li	a5,0
   10260:	cb81                	beqz	a5,10270 <__do_global_dtors_aux+0x24>
   10262:	655d                	lui	a0,0x17
   10264:	ab850513          	addi	a0,a0,-1352 # 16ab8 <__FRAME_END__>
   10268:	00000097          	auipc	ra,0x0
   1026c:	000000e7          	jalr	zero # 0 <exit-0x10120>
   10270:	4785                	li	a5,1
   10272:	98f18023          	sb	a5,-1664(gp) # 18180 <completed.1>
   10276:	60a2                	ld	ra,8(sp)
   10278:	6402                	ld	s0,0(sp)
   1027a:	0141                	addi	sp,sp,16
   1027c:	8082                	ret

000000000001027e <frame_dummy>:
   1027e:	00000793          	li	a5,0
   10282:	cf99                	beqz	a5,102a0 <frame_dummy+0x22>
   10284:	655d                	lui	a0,0x17
   10286:	1141                	addi	sp,sp,-16
   10288:	98818593          	addi	a1,gp,-1656 # 18188 <object.0>
   1028c:	ab850513          	addi	a0,a0,-1352 # 16ab8 <__FRAME_END__>
   10290:	e406                	sd	ra,8(sp)
   10292:	00000097          	auipc	ra,0x0
   10296:	000000e7          	jalr	zero # 0 <exit-0x10120>
   1029a:	60a2                	ld	ra,8(sp)
   1029c:	0141                	addi	sp,sp,16
   1029e:	b769                	j	10228 <register_tm_clones>
   102a0:	b761                	j	10228 <register_tm_clones>
	...

00000000000102a4 <_init>:
   102a4:	8082                	ret

00000000000102a6 <__init_ssp>:
   102a6:	8082                	ret

00000000000102a8 <__init_libc>:
   102a8:	7109                	addi	sp,sp,-384
   102aa:	f2ca                	sd	s2,352(sp)
   102ac:	03010913          	addi	s2,sp,48
   102b0:	faa2                	sd	s0,368(sp)
   102b2:	f6a6                	sd	s1,360(sp)
   102b4:	842e                	mv	s0,a1
   102b6:	84aa                	mv	s1,a0
   102b8:	13000613          	li	a2,304
   102bc:	4581                	li	a1,0
   102be:	854a                	mv	a0,s2
   102c0:	fe86                	sd	ra,376(sp)
   102c2:	006030ef          	jal	ra,132c8 <memset>
   102c6:	00008797          	auipc	a5,0x8
   102ca:	e5a7b783          	ld	a5,-422(a5) # 18120 <_GLOBAL_OFFSET_TABLE_+0x18>
   102ce:	e384                	sd	s1,0(a5)
   102d0:	4701                	li	a4,0
   102d2:	00371793          	slli	a5,a4,0x3
   102d6:	00f486b3          	add	a3,s1,a5
   102da:	6294                	ld	a3,0(a3)
   102dc:	0705                	addi	a4,a4,1
   102de:	faf5                	bnez	a3,102d2 <__init_libc+0x2a>
   102e0:	07a1                	addi	a5,a5,8
   102e2:	00f48533          	add	a0,s1,a5
   102e6:	9c818493          	addi	s1,gp,-1592 # 181c8 <__libc>
   102ea:	e488                	sd	a0,8(s1)
   102ec:	02500713          	li	a4,37
   102f0:	611c                	ld	a5,0(a0)
   102f2:	efd5                	bnez	a5,103ae <__init_libc+0x106>
   102f4:	77ca                	ld	a5,176(sp)
   102f6:	9cf1b023          	sd	a5,-1600(gp) # 181c0 <__hwcap>
   102fa:	77d2                	ld	a5,304(sp)
   102fc:	c399                	beqz	a5,10302 <__init_libc+0x5a>
   102fe:	9af1bc23          	sd	a5,-1608(gp) # 181b8 <__sysinfo>
   10302:	7786                	ld	a5,96(sp)
   10304:	f89c                	sd	a5,48(s1)
   10306:	e801                	bnez	s0,10316 <__init_libc+0x6e>
   10308:	77b2                	ld	a5,296(sp)
   1030a:	00006417          	auipc	s0,0x6
   1030e:	98e40413          	addi	s0,s0,-1650 # 15c98 <__clzdi2+0x6c>
   10312:	c391                	beqz	a5,10316 <__init_libc+0x6e>
   10314:	843e                	mv	s0,a5
   10316:	00008797          	auipc	a5,0x8
   1031a:	e5a7b783          	ld	a5,-422(a5) # 18170 <_GLOBAL_OFFSET_TABLE_+0x68>
   1031e:	00008717          	auipc	a4,0x8
   10322:	e1273703          	ld	a4,-494(a4) # 18130 <_GLOBAL_OFFSET_TABLE_+0x28>
   10326:	e380                	sd	s0,0(a5)
   10328:	e300                	sd	s0,0(a4)
   1032a:	02f00693          	li	a3,47
   1032e:	0405                	addi	s0,s0,1
   10330:	fff44783          	lbu	a5,-1(s0)
   10334:	ebc1                	bnez	a5,103c4 <__init_libc+0x11c>
   10336:	854a                	mv	a0,s2
   10338:	298030ef          	jal	ra,135d0 <__init_tls>
   1033c:	756e                	ld	a0,248(sp)
   1033e:	f69ff0ef          	jal	ra,102a6 <__init_ssp>
   10342:	672a                	ld	a4,136(sp)
   10344:	67ca                	ld	a5,144(sp)
   10346:	00f71863          	bne	a4,a5,10356 <__init_libc+0xae>
   1034a:	676a                	ld	a4,152(sp)
   1034c:	778a                	ld	a5,160(sp)
   1034e:	00f71463          	bne	a4,a5,10356 <__init_libc+0xae>
   10352:	77ae                	ld	a5,232(sp)
   10354:	c3d9                	beqz	a5,103da <__init_libc+0x132>
   10356:	f002                	sd	zero,32(sp)
   10358:	4785                	li	a5,1
   1035a:	f402                	sd	zero,40(sp)
   1035c:	d03e                	sw	a5,32(sp)
   1035e:	4789                	li	a5,2
   10360:	d43e                	sw	a5,40(sp)
   10362:	083c                	addi	a5,sp,24
   10364:	ec02                	sd	zero,24(sp)
   10366:	e402                	sd	zero,8(sp)
   10368:	e802                	sd	zero,16(sp)
   1036a:	04900893          	li	a7,73
   1036e:	853e                	mv	a0,a5
   10370:	458d                	li	a1,3
   10372:	0030                	addi	a2,sp,8
   10374:	4681                	li	a3,0
   10376:	4721                	li	a4,8
   10378:	00000073          	ecall
   1037c:	2501                	sext.w	a0,a0
   1037e:	02054563          	bltz	a0,103a8 <__init_libc+0x100>
   10382:	6621                	lui	a2,0x8
   10384:	00006597          	auipc	a1,0x6
   10388:	91c58593          	addi	a1,a1,-1764 # 15ca0 <__clzdi2+0x74>
   1038c:	0609                	addi	a2,a2,2
   1038e:	0067d703          	lhu	a4,6(a5)
   10392:	02077713          	andi	a4,a4,32
   10396:	cf05                	beqz	a4,103ce <__init_libc+0x126>
   10398:	03800893          	li	a7,56
   1039c:	f9c00513          	li	a0,-100
   103a0:	00000073          	ecall
   103a4:	02055563          	bgez	a0,103ce <__init_libc+0x126>
   103a8:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   103ac:	9002                	ebreak
   103ae:	00f76963          	bltu	a4,a5,103c0 <__init_libc+0x118>
   103b2:	6514                	ld	a3,8(a0)
   103b4:	078e                	slli	a5,a5,0x3
   103b6:	16078793          	addi	a5,a5,352
   103ba:	978a                	add	a5,a5,sp
   103bc:	ecd7b823          	sd	a3,-304(a5)
   103c0:	0541                	addi	a0,a0,16
   103c2:	b73d                	j	102f0 <__init_libc+0x48>
   103c4:	00d79363          	bne	a5,a3,103ca <__init_libc+0x122>
   103c8:	e300                	sd	s0,0(a4)
   103ca:	0405                	addi	s0,s0,1
   103cc:	b795                	j	10330 <__init_libc+0x88>
   103ce:	07a1                	addi	a5,a5,8
   103d0:	faf91fe3          	bne	s2,a5,1038e <__init_libc+0xe6>
   103d4:	4785                	li	a5,1
   103d6:	00f48123          	sb	a5,2(s1)
   103da:	70f6                	ld	ra,376(sp)
   103dc:	7456                	ld	s0,368(sp)
   103de:	74b6                	ld	s1,360(sp)
   103e0:	7916                	ld	s2,352(sp)
   103e2:	6119                	addi	sp,sp,384
   103e4:	8082                	ret

00000000000103e6 <__libc_start_init>:
   103e6:	1101                	addi	sp,sp,-32
   103e8:	00008317          	auipc	t1,0x8
   103ec:	d4033303          	ld	t1,-704(t1) # 18128 <_GLOBAL_OFFSET_TABLE_+0x20>
   103f0:	e822                	sd	s0,16(sp)
   103f2:	e426                	sd	s1,8(sp)
   103f4:	ec06                	sd	ra,24(sp)
   103f6:	00008417          	auipc	s0,0x8
   103fa:	d7243403          	ld	s0,-654(s0) # 18168 <_GLOBAL_OFFSET_TABLE_+0x60>
   103fe:	9302                	jalr	t1
   10400:	00008497          	auipc	s1,0x8
   10404:	d504b483          	ld	s1,-688(s1) # 18150 <_GLOBAL_OFFSET_TABLE_+0x48>
   10408:	00946763          	bltu	s0,s1,10416 <__libc_start_init+0x30>
   1040c:	60e2                	ld	ra,24(sp)
   1040e:	6442                	ld	s0,16(sp)
   10410:	64a2                	ld	s1,8(sp)
   10412:	6105                	addi	sp,sp,32
   10414:	8082                	ret
   10416:	601c                	ld	a5,0(s0)
   10418:	0421                	addi	s0,s0,8
   1041a:	9782                	jalr	a5
   1041c:	b7f5                	j	10408 <__libc_start_init+0x22>

000000000001041e <libc_start_main_stage2>:
   1041e:	7179                	addi	sp,sp,-48
   10420:	f022                	sd	s0,32(sp)
   10422:	00158413          	addi	s0,a1,1
   10426:	040e                	slli	s0,s0,0x3
   10428:	f406                	sd	ra,40(sp)
   1042a:	ec26                	sd	s1,24(sp)
   1042c:	e84a                	sd	s2,16(sp)
   1042e:	84ae                	mv	s1,a1
   10430:	892a                	mv	s2,a0
   10432:	9432                	add	s0,s0,a2
   10434:	e432                	sd	a2,8(sp)
   10436:	fb1ff0ef          	jal	ra,103e6 <__libc_start_init>
   1043a:	65a2                	ld	a1,8(sp)
   1043c:	8622                	mv	a2,s0
   1043e:	8526                	mv	a0,s1
   10440:	9902                	jalr	s2
   10442:	cdfff0ef          	jal	ra,10120 <exit>

0000000000010446 <__libc_start_main>:
   10446:	7179                	addi	sp,sp,-48
   10448:	f022                	sd	s0,32(sp)
   1044a:	ec26                	sd	s1,24(sp)
   1044c:	842e                	mv	s0,a1
   1044e:	84aa                	mv	s1,a0
   10450:	00158513          	addi	a0,a1,1
   10454:	620c                	ld	a1,0(a2)
   10456:	050e                	slli	a0,a0,0x3
   10458:	9532                	add	a0,a0,a2
   1045a:	f406                	sd	ra,40(sp)
   1045c:	e432                	sd	a2,8(sp)
   1045e:	e4bff0ef          	jal	ra,102a8 <__init_libc>
   10462:	00000797          	auipc	a5,0x0
   10466:	fbc78793          	addi	a5,a5,-68 # 1041e <libc_start_main_stage2>
   1046a:	85a2                	mv	a1,s0
   1046c:	7402                	ld	s0,32(sp)
   1046e:	6622                	ld	a2,8(sp)
   10470:	70a2                	ld	ra,40(sp)
   10472:	8526                	mv	a0,s1
   10474:	64e2                	ld	s1,24(sp)
   10476:	6145                	addi	sp,sp,48
   10478:	8782                	jr	a5

000000000001047a <__funcs_on_exit>:
   1047a:	8082                	ret

000000000001047c <__libc_exit_fini>:
   1047c:	1101                	addi	sp,sp,-32
   1047e:	e822                	sd	s0,16(sp)
   10480:	e426                	sd	s1,8(sp)
   10482:	ec06                	sd	ra,24(sp)
   10484:	00008417          	auipc	s0,0x8
   10488:	c9443403          	ld	s0,-876(s0) # 18118 <_GLOBAL_OFFSET_TABLE_+0x10>
   1048c:	00008497          	auipc	s1,0x8
   10490:	cac4b483          	ld	s1,-852(s1) # 18138 <_GLOBAL_OFFSET_TABLE_+0x30>
   10494:	0084eb63          	bltu	s1,s0,104aa <__libc_exit_fini+0x2e>
   10498:	6442                	ld	s0,16(sp)
   1049a:	60e2                	ld	ra,24(sp)
   1049c:	64a2                	ld	s1,8(sp)
   1049e:	00008317          	auipc	t1,0x8
   104a2:	cba33303          	ld	t1,-838(t1) # 18158 <_GLOBAL_OFFSET_TABLE_+0x50>
   104a6:	6105                	addi	sp,sp,32
   104a8:	8302                	jr	t1
   104aa:	ff843783          	ld	a5,-8(s0)
   104ae:	1461                	addi	s0,s0,-8
   104b0:	9782                	jalr	a5
   104b2:	b7cd                	j	10494 <__libc_exit_fini+0x18>

00000000000104b4 <free>:
   104b4:	a521                	j	10abc <__libc_free>

00000000000104b6 <__simple_malloc>:
   104b6:	715d                	addi	sp,sp,-80
   104b8:	e486                	sd	ra,72(sp)
   104ba:	e0a2                	sd	s0,64(sp)
   104bc:	fc26                	sd	s1,56(sp)
   104be:	f84a                	sd	s2,48(sp)
   104c0:	f44e                	sd	s3,40(sp)
   104c2:	1e054063          	bltz	a0,106a2 <__simple_malloc+0x1ec>
   104c6:	842a                	mv	s0,a0
   104c8:	c961                	beqz	a0,10598 <__simple_malloc+0xe2>
   104ca:	4785                	li	a5,1
   104cc:	20a7f763          	bgeu	a5,a0,106da <__simple_malloc+0x224>
   104d0:	4789                	li	a5,2
   104d2:	20a7f663          	bgeu	a5,a0,106de <__simple_malloc+0x228>
   104d6:	4791                	li	a5,4
   104d8:	20a7f663          	bgeu	a5,a0,106e4 <__simple_malloc+0x22e>
   104dc:	47a1                	li	a5,8
   104de:	20a7f663          	bgeu	a5,a0,106ea <__simple_malloc+0x234>
   104e2:	47c1                	li	a5,16
   104e4:	44bd                	li	s1,15
   104e6:	20a7f563          	bgeu	a5,a0,106f0 <__simple_malloc+0x23a>
   104ea:	a5818513          	addi	a0,gp,-1448 # 18258 <lock>
   104ee:	6d9020ef          	jal	ra,133c6 <__lock>
   104f2:	a4818913          	addi	s2,gp,-1464 # 18248 <cur.0>
   104f6:	00093703          	ld	a4,0(s2)
   104fa:	a5018993          	addi	s3,gp,-1456 # 18250 <end.1>
   104fe:	0009b803          	ld	a6,0(s3)
   10502:	40e007b3          	neg	a5,a4
   10506:	8fe5                	and	a5,a5,s1
   10508:	97ba                	add	a5,a5,a4
   1050a:	00f93023          	sd	a5,0(s2)
   1050e:	40f80733          	sub	a4,a6,a5
   10512:	12877b63          	bgeu	a4,s0,10648 <__simple_malloc+0x192>
   10516:	9c818313          	addi	t1,gp,-1592 # 181c8 <__libc>
   1051a:	03033683          	ld	a3,48(t1)
   1051e:	fff68593          	addi	a1,a3,-1
   10522:	40d00e33          	neg	t3,a3
   10526:	cbbd                	beqz	a5,1059c <__simple_malloc+0xe6>
   10528:	a4018e93          	addi	t4,gp,-1472 # 18240 <brk.2>
   1052c:	000eb603          	ld	a2,0(t4)
   10530:	1cc80363          	beq	a6,a2,106f6 <__simple_malloc+0x240>
   10534:	95a2                	add	a1,a1,s0
   10536:	01c5f5b3          	and	a1,a1,t3
   1053a:	40858733          	sub	a4,a1,s0
   1053e:	0035d793          	srli	a5,a1,0x3
   10542:	02e7f363          	bgeu	a5,a4,10568 <__simple_malloc+0xb2>
   10546:	a5c18613          	addi	a2,gp,-1444 # 1825c <mmap_step.3>
   1054a:	4218                	lw	a4,0(a2)
   1054c:	0009b783          	ld	a5,0(s3)
   10550:	00093803          	ld	a6,0(s2)
   10554:	0017551b          	srliw	a0,a4,0x1
   10558:	00a696b3          	sll	a3,a3,a0
   1055c:	40868533          	sub	a0,a3,s0
   10560:	410787b3          	sub	a5,a5,a6
   10564:	10a7e263          	bltu	a5,a0,10668 <__simple_malloc+0x1b2>
   10568:	4781                	li	a5,0
   1056a:	577d                	li	a4,-1
   1056c:	02200693          	li	a3,34
   10570:	460d                	li	a2,3
   10572:	4501                	li	a0,0
   10574:	2ce010ef          	jal	ra,11842 <__mmap>
   10578:	57fd                	li	a5,-1
   1057a:	84aa                	mv	s1,a0
   1057c:	14f50063          	beq	a0,a5,106bc <__simple_malloc+0x206>
   10580:	a5818513          	addi	a0,gp,-1448 # 18258 <lock>
   10584:	70d020ef          	jal	ra,13490 <__unlock>
   10588:	60a6                	ld	ra,72(sp)
   1058a:	6406                	ld	s0,64(sp)
   1058c:	7942                	ld	s2,48(sp)
   1058e:	79a2                	ld	s3,40(sp)
   10590:	8526                	mv	a0,s1
   10592:	74e2                	ld	s1,56(sp)
   10594:	6161                	addi	sp,sp,80
   10596:	8082                	ret
   10598:	4405                	li	s0,1
   1059a:	bf05                	j	104ca <__simple_malloc+0x14>
   1059c:	0d600893          	li	a7,214
   105a0:	4501                	li	a0,0
   105a2:	00000073          	ecall
   105a6:	03033683          	ld	a3,48(t1)
   105aa:	40a00633          	neg	a2,a0
   105ae:	a4018e93          	addi	t4,gp,-1472 # 18240 <brk.2>
   105b2:	fff68893          	addi	a7,a3,-1
   105b6:	01167633          	and	a2,a2,a7
   105ba:	962a                	add	a2,a2,a0
   105bc:	00ceb023          	sd	a2,0(t4)
   105c0:	00c9b023          	sd	a2,0(s3)
   105c4:	00c93023          	sd	a2,0(s2)
   105c8:	41058733          	sub	a4,a1,a6
   105cc:	9722                	add	a4,a4,s0
   105ce:	973e                	add	a4,a4,a5
   105d0:	01c77733          	and	a4,a4,t3
   105d4:	fff64793          	not	a5,a2
   105d8:	0cf77163          	bgeu	a4,a5,1069a <__simple_malloc+0x1e4>
   105dc:	00833683          	ld	a3,8(t1)
   105e0:	008005b7          	lui	a1,0x800
   105e4:	00c70533          	add	a0,a4,a2
   105e8:	87b6                	mv	a5,a3
   105ea:	0cb6ef63          	bltu	a3,a1,106c8 <__simple_malloc+0x212>
   105ee:	ff8005b7          	lui	a1,0xff800
   105f2:	97ae                	add	a5,a5,a1
   105f4:	00a7f463          	bgeu	a5,a0,105fc <__simple_malloc+0x146>
   105f8:	02d66863          	bltu	a2,a3,10628 <__simple_malloc+0x172>
   105fc:	0834                	addi	a3,sp,24
   105fe:	008005b7          	lui	a1,0x800
   10602:	87b6                	mv	a5,a3
   10604:	0cb6e563          	bltu	a3,a1,106ce <__simple_malloc+0x218>
   10608:	ff8005b7          	lui	a1,0xff800
   1060c:	97ae                	add	a5,a5,a1
   1060e:	00a7f463          	bgeu	a5,a0,10616 <__simple_malloc+0x160>
   10612:	00d66b63          	bltu	a2,a3,10628 <__simple_malloc+0x172>
   10616:	0d600893          	li	a7,214
   1061a:	00000073          	ecall
   1061e:	000eb783          	ld	a5,0(t4)
   10622:	97ba                	add	a5,a5,a4
   10624:	00f50963          	beq	a0,a5,10636 <__simple_malloc+0x180>
   10628:	03033683          	ld	a3,48(t1)
   1062c:	fff68593          	addi	a1,a3,-1
   10630:	40d00e33          	neg	t3,a3
   10634:	b701                	j	10534 <__simple_malloc+0x7e>
   10636:	0009b683          	ld	a3,0(s3)
   1063a:	00093783          	ld	a5,0(s2)
   1063e:	9736                	add	a4,a4,a3
   10640:	00e9b023          	sd	a4,0(s3)
   10644:	00eeb023          	sd	a4,0(t4)
   10648:	84be                	mv	s1,a5
   1064a:	97a2                	add	a5,a5,s0
   1064c:	a5818513          	addi	a0,gp,-1448 # 18258 <lock>
   10650:	00f93023          	sd	a5,0(s2)
   10654:	63d020ef          	jal	ra,13490 <__unlock>
   10658:	60a6                	ld	ra,72(sp)
   1065a:	6406                	ld	s0,64(sp)
   1065c:	7942                	ld	s2,48(sp)
   1065e:	79a2                	ld	s3,40(sp)
   10660:	8526                	mv	a0,s1
   10662:	74e2                	ld	s1,56(sp)
   10664:	6161                	addi	sp,sp,80
   10666:	8082                	ret
   10668:	00d5f663          	bgeu	a1,a3,10674 <__simple_malloc+0x1be>
   1066c:	47ad                	li	a5,11
   1066e:	85b6                	mv	a1,a3
   10670:	06e7f263          	bgeu	a5,a4,106d4 <__simple_malloc+0x21e>
   10674:	4781                	li	a5,0
   10676:	577d                	li	a4,-1
   10678:	02200693          	li	a3,34
   1067c:	460d                	li	a2,3
   1067e:	4501                	li	a0,0
   10680:	e42e                	sd	a1,8(sp)
   10682:	1c0010ef          	jal	ra,11842 <__mmap>
   10686:	57fd                	li	a5,-1
   10688:	65a2                	ld	a1,8(sp)
   1068a:	84aa                	mv	s1,a0
   1068c:	02f50863          	beq	a0,a5,106bc <__simple_malloc+0x206>
   10690:	95a6                	add	a1,a1,s1
   10692:	87a6                	mv	a5,s1
   10694:	00b9b023          	sd	a1,0(s3)
   10698:	bf4d                	j	1064a <__simple_malloc+0x194>
   1069a:	40d00e33          	neg	t3,a3
   1069e:	85c6                	mv	a1,a7
   106a0:	bd51                	j	10534 <__simple_malloc+0x7e>
   106a2:	052030ef          	jal	ra,136f4 <__errno_location>
   106a6:	60a6                	ld	ra,72(sp)
   106a8:	6406                	ld	s0,64(sp)
   106aa:	47b1                	li	a5,12
   106ac:	c11c                	sw	a5,0(a0)
   106ae:	4481                	li	s1,0
   106b0:	7942                	ld	s2,48(sp)
   106b2:	79a2                	ld	s3,40(sp)
   106b4:	8526                	mv	a0,s1
   106b6:	74e2                	ld	s1,56(sp)
   106b8:	6161                	addi	sp,sp,80
   106ba:	8082                	ret
   106bc:	a5818513          	addi	a0,gp,-1448 # 18258 <lock>
   106c0:	5d1020ef          	jal	ra,13490 <__unlock>
   106c4:	4481                	li	s1,0
   106c6:	b5c9                	j	10588 <__simple_malloc+0xd2>
   106c8:	008007b7          	lui	a5,0x800
   106cc:	b70d                	j	105ee <__simple_malloc+0x138>
   106ce:	008007b7          	lui	a5,0x800
   106d2:	bf1d                	j	10608 <__simple_malloc+0x152>
   106d4:	2705                	addiw	a4,a4,1
   106d6:	c218                	sw	a4,0(a2)
   106d8:	bf71                	j	10674 <__simple_malloc+0x1be>
   106da:	4481                	li	s1,0
   106dc:	b539                	j	104ea <__simple_malloc+0x34>
   106de:	4489                	li	s1,2
   106e0:	14fd                	addi	s1,s1,-1
   106e2:	b521                	j	104ea <__simple_malloc+0x34>
   106e4:	4491                	li	s1,4
   106e6:	14fd                	addi	s1,s1,-1
   106e8:	b509                	j	104ea <__simple_malloc+0x34>
   106ea:	44a1                	li	s1,8
   106ec:	14fd                	addi	s1,s1,-1
   106ee:	bbf5                	j	104ea <__simple_malloc+0x34>
   106f0:	44c1                	li	s1,16
   106f2:	14fd                	addi	s1,s1,-1
   106f4:	bbdd                	j	104ea <__simple_malloc+0x34>
   106f6:	88ae                	mv	a7,a1
   106f8:	bdc1                	j	105c8 <__simple_malloc+0x112>

00000000000106fa <__libc_malloc>:
   106fa:	65b0006f          	j	11554 <__libc_malloc_impl>

00000000000106fe <malloc>:
   106fe:	6570006f          	j	11554 <__libc_malloc_impl>

0000000000010702 <queue>:
   10702:	659c                	ld	a5,8(a1)
   10704:	c781                	beqz	a5,1070c <queue+0xa>
   10706:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   1070a:	9002                	ebreak
   1070c:	619c                	ld	a5,0(a1)
   1070e:	ffe5                	bnez	a5,10706 <queue+0x4>
   10710:	611c                	ld	a5,0(a0)
   10712:	cb81                	beqz	a5,10722 <queue+0x20>
   10714:	e59c                	sd	a5,8(a1)
   10716:	639c                	ld	a5,0(a5)
   10718:	e19c                	sd	a5,0(a1)
   1071a:	e78c                	sd	a1,8(a5)
   1071c:	659c                	ld	a5,8(a1)
   1071e:	e38c                	sd	a1,0(a5)
   10720:	8082                	ret
   10722:	e58c                	sd	a1,8(a1)
   10724:	e18c                	sd	a1,0(a1)
   10726:	e10c                	sd	a1,0(a0)
   10728:	8082                	ret

000000000001072a <get_meta>:
   1072a:	00f57793          	andi	a5,a0,15
   1072e:	c781                	beqz	a5,10736 <get_meta+0xc>
   10730:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10734:	9002                	ebreak
   10736:	ffd54683          	lbu	a3,-3(a0)
   1073a:	ffc54783          	lbu	a5,-4(a0)
   1073e:	ffe55703          	lhu	a4,-2(a0)
   10742:	01f6f593          	andi	a1,a3,31
   10746:	8afd                	andi	a3,a3,31
   10748:	c799                	beqz	a5,10756 <get_meta+0x2c>
   1074a:	f37d                	bnez	a4,10730 <get_meta+0x6>
   1074c:	ff852703          	lw	a4,-8(a0)
   10750:	67c1                	lui	a5,0x10
   10752:	fcf74fe3          	blt	a4,a5,10730 <get_meta+0x6>
   10756:	0047179b          	slliw	a5,a4,0x4
   1075a:	8d1d                	sub	a0,a0,a5
   1075c:	ff050793          	addi	a5,a0,-16
   10760:	6388                	ld	a0,0(a5)
   10762:	6910                	ld	a2,16(a0)
   10764:	fcf616e3          	bne	a2,a5,10730 <get_meta+0x6>
   10768:	711c                	ld	a5,32(a0)
   1076a:	01f7f613          	andi	a2,a5,31
   1076e:	fcd641e3          	blt	a2,a3,10730 <get_meta+0x6>
   10772:	4d10                	lw	a2,24(a0)
   10774:	00d6563b          	srlw	a2,a2,a3
   10778:	8a05                	andi	a2,a2,1
   1077a:	fa5d                	bnez	a2,10730 <get_meta+0x6>
   1077c:	4d50                	lw	a2,28(a0)
   1077e:	00d656bb          	srlw	a3,a2,a3
   10782:	8a85                	andi	a3,a3,1
   10784:	f6d5                	bnez	a3,10730 <get_meta+0x6>
   10786:	76fd                	lui	a3,0xfffff
   10788:	8ee9                	and	a3,a3,a0
   1078a:	6290                	ld	a2,0(a3)
   1078c:	00008697          	auipc	a3,0x8
   10790:	ad46b683          	ld	a3,-1324(a3) # 18260 <__malloc_context>
   10794:	f8d61ee3          	bne	a2,a3,10730 <get_meta+0x6>
   10798:	0067d693          	srli	a3,a5,0x6
   1079c:	03f6f693          	andi	a3,a3,63
   107a0:	02f00613          	li	a2,47
   107a4:	02d66a63          	bltu	a2,a3,107d8 <get_meta+0xae>
   107a8:	0686                	slli	a3,a3,0x1
   107aa:	00005617          	auipc	a2,0x5
   107ae:	50660613          	addi	a2,a2,1286 # 15cb0 <__malloc_size_classes>
   107b2:	96b2                	add	a3,a3,a2
   107b4:	0006d683          	lhu	a3,0(a3)
   107b8:	02b685bb          	mulw	a1,a3,a1
   107bc:	f6b74ae3          	blt	a4,a1,10730 <get_meta+0x6>
   107c0:	9ead                	addw	a3,a3,a1
   107c2:	f6d757e3          	bge	a4,a3,10730 <get_meta+0x6>
   107c6:	76fd                	lui	a3,0xfffff
   107c8:	8efd                	and	a3,a3,a5
   107ca:	c691                	beqz	a3,107d6 <get_meta+0xac>
   107cc:	83b1                	srli	a5,a5,0xc
   107ce:	07a2                	slli	a5,a5,0x8
   107d0:	17fd                	addi	a5,a5,-1
   107d2:	f4e7efe3          	bltu	a5,a4,10730 <get_meta+0x6>
   107d6:	8082                	ret
   107d8:	6685                	lui	a3,0x1
   107da:	fc068693          	addi	a3,a3,-64 # fc0 <exit-0xf160>
   107de:	00d7f633          	and	a2,a5,a3
   107e2:	f4d617e3          	bne	a2,a3,10730 <get_meta+0x6>
   107e6:	b7c5                	j	107c6 <get_meta+0x9c>

00000000000107e8 <get_stride>:
   107e8:	7108                	ld	a0,32(a0)
   107ea:	01f57793          	andi	a5,a0,31
   107ee:	eb81                	bnez	a5,107fe <get_stride+0x16>
   107f0:	77fd                	lui	a5,0xfffff
   107f2:	8fe9                	and	a5,a5,a0
   107f4:	c789                	beqz	a5,107fe <get_stride+0x16>
   107f6:	8131                	srli	a0,a0,0xc
   107f8:	0532                	slli	a0,a0,0xc
   107fa:	1541                	addi	a0,a0,-16
   107fc:	8082                	ret
   107fe:	8115                	srli	a0,a0,0x5
   10800:	07e57513          	andi	a0,a0,126
   10804:	00005797          	auipc	a5,0x5
   10808:	4ac78793          	addi	a5,a5,1196 # 15cb0 <__malloc_size_classes>
   1080c:	97aa                	add	a5,a5,a0
   1080e:	0007d503          	lhu	a0,0(a5)
   10812:	0045151b          	slliw	a0,a0,0x4
   10816:	8082                	ret

0000000000010818 <nontrivial_free>:
   10818:	7159                	addi	sp,sp,-112
   1081a:	fc56                	sd	s5,56(sp)
   1081c:	01c52a83          	lw	s5,28(a0)
   10820:	4d1c                	lw	a5,24(a0)
   10822:	e8ca                	sd	s2,80(sp)
   10824:	02053903          	ld	s2,32(a0)
   10828:	00faeab3          	or	s5,s5,a5
   1082c:	e4ce                	sd	s3,72(sp)
   1082e:	4789                	li	a5,2
   10830:	4985                	li	s3,1
   10832:	eca6                	sd	s1,88(sp)
   10834:	00b999bb          	sllw	s3,s3,a1
   10838:	00695493          	srli	s1,s2,0x6
   1083c:	012797bb          	sllw	a5,a5,s2
   10840:	f0a2                	sd	s0,96(sp)
   10842:	f45e                	sd	s7,40(sp)
   10844:	f486                	sd	ra,104(sp)
   10846:	03f4fb93          	andi	s7,s1,63
   1084a:	e0d2                	sd	s4,64(sp)
   1084c:	f85a                	sd	s6,48(sp)
   1084e:	0159873b          	addw	a4,s3,s5
   10852:	37fd                	addiw	a5,a5,-1
   10854:	842a                	mv	s0,a0
   10856:	84de                	mv	s1,s7
   10858:	20f71363          	bne	a4,a5,10a5e <nontrivial_free+0x246>
   1085c:	02097793          	andi	a5,s2,32
   10860:	1e078f63          	beqz	a5,10a5e <nontrivial_free+0x246>
   10864:	02f00793          	li	a5,47
   10868:	00853a03          	ld	s4,8(a0)
   1086c:	1b77cc63          	blt	a5,s7,10a24 <nontrivial_free+0x20c>
   10870:	f79ff0ef          	jal	ra,107e8 <get_stride>
   10874:	001b9713          	slli	a4,s7,0x1
   10878:	00005797          	auipc	a5,0x5
   1087c:	43878793          	addi	a5,a5,1080 # 15cb0 <__malloc_size_classes>
   10880:	97ba                	add	a5,a5,a4
   10882:	0007d783          	lhu	a5,0(a5)
   10886:	0047979b          	slliw	a5,a5,0x4
   1088a:	18f56d63          	bltu	a0,a5,10a24 <nontrivial_free+0x20c>
   1088e:	77fd                	lui	a5,0xfffff
   10890:	01f97b13          	andi	s6,s2,31
   10894:	00f97933          	and	s2,s2,a5
   10898:	18090663          	beqz	s2,10a24 <nontrivial_free+0x20c>
   1089c:	19441463          	bne	s0,s4,10a24 <nontrivial_free+0x20c>
   108a0:	3be5                	addiw	s7,s7,-7
   108a2:	47fd                	li	a5,31
   108a4:	0377ee63          	bltu	a5,s7,108e0 <nontrivial_free+0xc8>
   108a8:	00008717          	auipc	a4,0x8
   108ac:	9b870713          	addi	a4,a4,-1608 # 18260 <__malloc_context>
   108b0:	ff94879b          	addiw	a5,s1,-7
   108b4:	97ba                	add	a5,a5,a4
   108b6:	3707c683          	lbu	a3,880(a5) # fffffffffffff370 <__BSS_END__+0xfffffffffffe67b8>
   108ba:	06300793          	li	a5,99
   108be:	02d7f163          	bgeu	a5,a3,108e0 <nontrivial_free+0xc8>
   108c2:	03a48693          	addi	a3,s1,58
   108c6:	068e                	slli	a3,a3,0x3
   108c8:	9736                	add	a4,a4,a3
   108ca:	001b079b          	addiw	a5,s6,1
   108ce:	46a5                	li	a3,9
   108d0:	02d786b3          	mul	a3,a5,a3
   108d4:	6318                	ld	a4,0(a4)
   108d6:	1ed76063          	bltu	a4,a3,10ab6 <nontrivial_free+0x29e>
   108da:	474d                	li	a4,19
   108dc:	1cf74d63          	blt	a4,a5,10ab6 <nontrivial_free+0x29e>
   108e0:	04a9                	addi	s1,s1,10
   108e2:	00008717          	auipc	a4,0x8
   108e6:	97e70713          	addi	a4,a4,-1666 # 18260 <__malloc_context>
   108ea:	00349793          	slli	a5,s1,0x3
   108ee:	97ba                	add	a5,a5,a4
   108f0:	6390                	ld	a2,0(a5)
   108f2:	15440263          	beq	s0,s4,10a36 <nontrivial_free+0x21e>
   108f6:	6014                	ld	a3,0(s0)
   108f8:	0146b423          	sd	s4,8(a3)
   108fc:	00da3023          	sd	a3,0(s4)
   10900:	6394                	ld	a3,0(a5)
   10902:	00d41463          	bne	s0,a3,1090a <nontrivial_free+0xf2>
   10906:	0147b023          	sd	s4,0(a5)
   1090a:	00043423          	sd	zero,8(s0)
   1090e:	00043023          	sd	zero,0(s0)
   10912:	04861a63          	bne	a2,s0,10966 <nontrivial_free+0x14e>
   10916:	048e                	slli	s1,s1,0x3
   10918:	9726                	add	a4,a4,s1
   1091a:	6318                	ld	a4,0(a4)
   1091c:	c729                	beqz	a4,10966 <nontrivial_free+0x14e>
   1091e:	4f1c                	lw	a5,24(a4)
   10920:	10079863          	bnez	a5,10a30 <nontrivial_free+0x218>
   10924:	6b1c                	ld	a5,16(a4)
   10926:	01c70813          	addi	a6,a4,28
   1092a:	6794                	ld	a3,8(a5)
   1092c:	4789                	li	a5,2
   1092e:	00d797bb          	sllw	a5,a5,a3
   10932:	fff7861b          	addiw	a2,a5,-1
   10936:	40f006bb          	negw	a3,a5
   1093a:	4f5c                	lw	a5,28(a4)
   1093c:	0007851b          	sext.w	a0,a5
   10940:	88be                	mv	a7,a5
   10942:	8ff5                	and	a5,a5,a3
   10944:	2781                	sext.w	a5,a5
   10946:	160825af          	lr.w.aqrl	a1,(a6)
   1094a:	00a59663          	bne	a1,a0,10956 <nontrivial_free+0x13e>
   1094e:	1ef8232f          	sc.w.aqrl	t1,a5,(a6)
   10952:	fe031ae3          	bnez	t1,10946 <nontrivial_free+0x12e>
   10956:	0005879b          	sext.w	a5,a1
   1095a:	fef510e3          	bne	a0,a5,1093a <nontrivial_free+0x122>
   1095e:	011677b3          	and	a5,a2,a7
   10962:	2781                	sext.w	a5,a5
   10964:	cf1c                	sw	a5,24(a4)
   10966:	7014                	ld	a3,32(s0)
   10968:	02f00793          	li	a5,47
   1096c:	0066d713          	srli	a4,a3,0x6
   10970:	03f77613          	andi	a2,a4,63
   10974:	8732                	mv	a4,a2
   10976:	02c7c063          	blt	a5,a2,10996 <nontrivial_free+0x17e>
   1097a:	03a60593          	addi	a1,a2,58
   1097e:	058e                	slli	a1,a1,0x3
   10980:	00008797          	auipc	a5,0x8
   10984:	8e078793          	addi	a5,a5,-1824 # 18260 <__malloc_context>
   10988:	97ae                	add	a5,a5,a1
   1098a:	638c                	ld	a1,0(a5)
   1098c:	01f6f513          	andi	a0,a3,31
   10990:	2505                	addiw	a0,a0,1
   10992:	8d89                	sub	a1,a1,a0
   10994:	e38c                	sd	a1,0(a5)
   10996:	77fd                	lui	a5,0xfffff
   10998:	8ff5                	and	a5,a5,a3
   1099a:	01043903          	ld	s2,16(s0)
   1099e:	c3dd                	beqz	a5,10a44 <nontrivial_free+0x22c>
   109a0:	00008697          	auipc	a3,0x8
   109a4:	8c068693          	addi	a3,a3,-1856 # 18260 <__malloc_context>
   109a8:	3906c783          	lbu	a5,912(a3)
   109ac:	0ff00593          	li	a1,255
   109b0:	08b79663          	bne	a5,a1,10a3c <nontrivial_free+0x224>
   109b4:	87b6                	mv	a5,a3
   109b6:	00008597          	auipc	a1,0x8
   109ba:	8ca58593          	addi	a1,a1,-1846 # 18280 <__malloc_context+0x20>
   109be:	34078823          	sb	zero,848(a5) # fffffffffffff350 <__BSS_END__+0xfffffffffffe6798>
   109c2:	0785                	addi	a5,a5,1
   109c4:	feb79de3          	bne	a5,a1,109be <nontrivial_free+0x1a6>
   109c8:	4785                	li	a5,1
   109ca:	38f68823          	sb	a5,912(a3)
   109ce:	3665                	addiw	a2,a2,-7
   109d0:	45fd                	li	a1,31
   109d2:	00c5e663          	bltu	a1,a2,109de <nontrivial_free+0x1c6>
   109d6:	3765                	addiw	a4,a4,-7
   109d8:	96ba                	add	a3,a3,a4
   109da:	34f68823          	sb	a5,848(a3)
   109de:	7004                	ld	s1,32(s0)
   109e0:	80b1                	srli	s1,s1,0xc
   109e2:	04b2                	slli	s1,s1,0xc
   109e4:	00043023          	sd	zero,0(s0)
   109e8:	00043423          	sd	zero,8(s0)
   109ec:	00043823          	sd	zero,16(s0)
   109f0:	00043c23          	sd	zero,24(s0)
   109f4:	02043023          	sd	zero,32(s0)
   109f8:	85a2                	mv	a1,s0
   109fa:	00008517          	auipc	a0,0x8
   109fe:	87650513          	addi	a0,a0,-1930 # 18270 <__malloc_context+0x10>
   10a02:	d01ff0ef          	jal	ra,10702 <queue>
   10a06:	e04a                	sd	s2,0(sp)
   10a08:	e426                	sd	s1,8(sp)
   10a0a:	70a6                	ld	ra,104(sp)
   10a0c:	7406                	ld	s0,96(sp)
   10a0e:	6502                	ld	a0,0(sp)
   10a10:	65a2                	ld	a1,8(sp)
   10a12:	64e6                	ld	s1,88(sp)
   10a14:	6946                	ld	s2,80(sp)
   10a16:	69a6                	ld	s3,72(sp)
   10a18:	6a06                	ld	s4,64(sp)
   10a1a:	7ae2                	ld	s5,56(sp)
   10a1c:	7b42                	ld	s6,48(sp)
   10a1e:	7ba2                	ld	s7,40(sp)
   10a20:	6165                	addi	sp,sp,112
   10a22:	8082                	ret
   10a24:	f40a01e3          	beqz	s4,10966 <nontrivial_free+0x14e>
   10a28:	02f00793          	li	a5,47
   10a2c:	ea97dae3          	bge	a5,s1,108e0 <nontrivial_free+0xc8>
   10a30:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10a34:	9002                	ebreak
   10a36:	0007b023          	sd	zero,0(a5)
   10a3a:	bdc1                	j	1090a <nontrivial_free+0xf2>
   10a3c:	2785                	addiw	a5,a5,1
   10a3e:	0ff7f793          	zext.b	a5,a5
   10a42:	b761                	j	109ca <nontrivial_free+0x1b2>
   10a44:	854a                	mv	a0,s2
   10a46:	ce5ff0ef          	jal	ra,1072a <get_meta>
   10a4a:	ffd94583          	lbu	a1,-3(s2)
   10a4e:	00093023          	sd	zero,0(s2)
   10a52:	89fd                	andi	a1,a1,31
   10a54:	dc5ff0ef          	jal	ra,10818 <nontrivial_free>
   10a58:	892a                	mv	s2,a0
   10a5a:	84ae                	mv	s1,a1
   10a5c:	b761                	j	109e4 <nontrivial_free+0x1cc>
   10a5e:	020a9763          	bnez	s5,10a8c <nontrivial_free+0x274>
   10a62:	02f00793          	li	a5,47
   10a66:	fc97c5e3          	blt	a5,s1,10a30 <nontrivial_free+0x218>
   10a6a:	00a48793          	addi	a5,s1,10
   10a6e:	00007517          	auipc	a0,0x7
   10a72:	7f250513          	addi	a0,a0,2034 # 18260 <__malloc_context>
   10a76:	078e                	slli	a5,a5,0x3
   10a78:	97aa                	add	a5,a5,a0
   10a7a:	639c                	ld	a5,0(a5)
   10a7c:	00878863          	beq	a5,s0,10a8c <nontrivial_free+0x274>
   10a80:	04a9                	addi	s1,s1,10
   10a82:	048e                	slli	s1,s1,0x3
   10a84:	85a2                	mv	a1,s0
   10a86:	9526                	add	a0,a0,s1
   10a88:	c7bff0ef          	jal	ra,10702 <queue>
   10a8c:	01c40613          	addi	a2,s0,28
   10a90:	4c5c                	lw	a5,28(s0)
   10a92:	0007869b          	sext.w	a3,a5
   10a96:	00f9e7b3          	or	a5,s3,a5
   10a9a:	1606272f          	lr.w.aqrl	a4,(a2)
   10a9e:	00d71563          	bne	a4,a3,10aa8 <nontrivial_free+0x290>
   10aa2:	1ef625af          	sc.w.aqrl	a1,a5,(a2)
   10aa6:	f9f5                	bnez	a1,10a9a <nontrivial_free+0x282>
   10aa8:	0007079b          	sext.w	a5,a4
   10aac:	fef692e3          	bne	a3,a5,10a90 <nontrivial_free+0x278>
   10ab0:	e002                	sd	zero,0(sp)
   10ab2:	e402                	sd	zero,8(sp)
   10ab4:	bf99                	j	10a0a <nontrivial_free+0x1f2>
   10ab6:	fa0a8ae3          	beqz	s5,10a6a <nontrivial_free+0x252>
   10aba:	bfc9                	j	10a8c <nontrivial_free+0x274>

0000000000010abc <__libc_free>:
   10abc:	1a050263          	beqz	a0,10c60 <__libc_free+0x1a4>
   10ac0:	7159                	addi	sp,sp,-112
   10ac2:	eca6                	sd	s1,88(sp)
   10ac4:	84aa                	mv	s1,a0
   10ac6:	f486                	sd	ra,104(sp)
   10ac8:	f0a2                	sd	s0,96(sp)
   10aca:	e8ca                	sd	s2,80(sp)
   10acc:	e4ce                	sd	s3,72(sp)
   10ace:	e0d2                	sd	s4,64(sp)
   10ad0:	fc56                	sd	s5,56(sp)
   10ad2:	f85a                	sd	s6,48(sp)
   10ad4:	f45e                	sd	s7,40(sp)
   10ad6:	f062                	sd	s8,32(sp)
   10ad8:	c53ff0ef          	jal	ra,1072a <get_meta>
   10adc:	ffd4c903          	lbu	s2,-3(s1)
   10ae0:	842a                	mv	s0,a0
   10ae2:	d07ff0ef          	jal	ra,107e8 <get_stride>
   10ae6:	01f97a93          	andi	s5,s2,31
   10aea:	89d6                	mv	s3,s5
   10aec:	02aa8ab3          	mul	s5,s5,a0
   10af0:	01043a03          	ld	s4,16(s0)
   10af4:	ffc50593          	addi	a1,a0,-4
   10af8:	00595913          	srli	s2,s2,0x5
   10afc:	0a41                	addi	s4,s4,16
   10afe:	4691                	li	a3,4
   10b00:	874a                	mv	a4,s2
   10b02:	9a56                	add	s4,s4,s5
   10b04:	00ba07b3          	add	a5,s4,a1
   10b08:	0326f563          	bgeu	a3,s2,10b32 <__libc_free+0x76>
   10b0c:	4715                	li	a4,5
   10b0e:	00e90563          	beq	s2,a4,10b18 <__libc_free+0x5c>
   10b12:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10b16:	9002                	ebreak
   10b18:	ffc7e703          	lwu	a4,-4(a5)
   10b1c:	00e6e563          	bltu	a3,a4,10b26 <__libc_free+0x6a>
   10b20:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10b24:	9002                	ebreak
   10b26:	ffb7c683          	lbu	a3,-5(a5)
   10b2a:	c681                	beqz	a3,10b32 <__libc_free+0x76>
   10b2c:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10b30:	9002                	ebreak
   10b32:	409786b3          	sub	a3,a5,s1
   10b36:	00e6f563          	bgeu	a3,a4,10b40 <__libc_free+0x84>
   10b3a:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10b3e:	9002                	ebreak
   10b40:	40e78733          	sub	a4,a5,a4
   10b44:	00074703          	lbu	a4,0(a4)
   10b48:	c701                	beqz	a4,10b50 <__libc_free+0x94>
   10b4a:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10b4e:	9002                	ebreak
   10b50:	0007c703          	lbu	a4,0(a5)
   10b54:	c701                	beqz	a4,10b5c <__libc_free+0xa0>
   10b56:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10b5a:	9002                	ebreak
   10b5c:	7018                	ld	a4,32(s0)
   10b5e:	4b09                	li	s6,2
   10b60:	9c818b93          	addi	s7,gp,-1592 # 181c8 <__libc>
   10b64:	00eb1b3b          	sllw	s6,s6,a4
   10b68:	577d                	li	a4,-1
   10b6a:	fee48ea3          	sb	a4,-3(s1)
   10b6e:	030bb703          	ld	a4,48(s7)
   10b72:	fffa0693          	addi	a3,s4,-1
   10b76:	4a85                	li	s5,1
   10b78:	8fb5                	xor	a5,a5,a3
   10b7a:	fe049f23          	sh	zero,-2(s1)
   10b7e:	00171693          	slli	a3,a4,0x1
   10b82:	013a9abb          	sllw	s5,s5,s3
   10b86:	3b7d                	addiw	s6,s6,-1
   10b88:	02d7ed63          	bltu	a5,a3,10bc2 <__libc_free+0x106>
   10b8c:	701c                	ld	a5,32(s0)
   10b8e:	8bfd                	andi	a5,a5,31
   10b90:	cb8d                	beqz	a5,10bc2 <__libc_free+0x106>
   10b92:	fff70793          	addi	a5,a4,-1
   10b96:	414004b3          	neg	s1,s4
   10b9a:	8cfd                	and	s1,s1,a5
   10b9c:	8d85                	sub	a1,a1,s1
   10b9e:	40e00733          	neg	a4,a4
   10ba2:	8df9                	and	a1,a1,a4
   10ba4:	cd99                	beqz	a1,10bc2 <__libc_free+0x106>
   10ba6:	e42e                	sd	a1,8(sp)
   10ba8:	34d020ef          	jal	ra,136f4 <__errno_location>
   10bac:	00052c03          	lw	s8,0(a0)
   10bb0:	65a2                	ld	a1,8(sp)
   10bb2:	892a                	mv	s2,a0
   10bb4:	4621                	li	a2,8
   10bb6:	009a0533          	add	a0,s4,s1
   10bba:	46f000ef          	jal	ra,11828 <__madvise>
   10bbe:	01892023          	sw	s8,0(s2)
   10bc2:	01c40613          	addi	a2,s0,28
   10bc6:	4c5c                	lw	a5,28(s0)
   10bc8:	4c18                	lw	a4,24(s0)
   10bca:	0007869b          	sext.w	a3,a5
   10bce:	8f5d                	or	a4,a4,a5
   10bd0:	00eaf5b3          	and	a1,s5,a4
   10bd4:	c581                	beqz	a1,10bdc <__libc_free+0x120>
   10bd6:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10bda:	9002                	ebreak
   10bdc:	c3b9                	beqz	a5,10c22 <__libc_free+0x166>
   10bde:	00ea873b          	addw	a4,s5,a4
   10be2:	05670063          	beq	a4,s6,10c22 <__libc_free+0x166>
   10be6:	003bc703          	lbu	a4,3(s7)
   10bea:	00fa87bb          	addw	a5,s5,a5
   10bee:	ef11                	bnez	a4,10c0a <__libc_free+0x14e>
   10bf0:	cc5c                	sw	a5,28(s0)
   10bf2:	70a6                	ld	ra,104(sp)
   10bf4:	7406                	ld	s0,96(sp)
   10bf6:	64e6                	ld	s1,88(sp)
   10bf8:	6946                	ld	s2,80(sp)
   10bfa:	69a6                	ld	s3,72(sp)
   10bfc:	6a06                	ld	s4,64(sp)
   10bfe:	7ae2                	ld	s5,56(sp)
   10c00:	7b42                	ld	s6,48(sp)
   10c02:	7ba2                	ld	s7,40(sp)
   10c04:	7c02                	ld	s8,32(sp)
   10c06:	6165                	addi	sp,sp,112
   10c08:	8082                	ret
   10c0a:	1606272f          	lr.w.aqrl	a4,(a2)
   10c0e:	00d71563          	bne	a4,a3,10c18 <__libc_free+0x15c>
   10c12:	1ef625af          	sc.w.aqrl	a1,a5,(a2)
   10c16:	f9f5                	bnez	a1,10c0a <__libc_free+0x14e>
   10c18:	0007079b          	sext.w	a5,a4
   10c1c:	fcf68be3          	beq	a3,a5,10bf2 <__libc_free+0x136>
   10c20:	b75d                	j	10bc6 <__libc_free+0x10a>
   10c22:	003bc783          	lbu	a5,3(s7)
   10c26:	c789                	beqz	a5,10c30 <__libc_free+0x174>
   10c28:	e0018513          	addi	a0,gp,-512 # 18600 <__malloc_lock>
   10c2c:	79a020ef          	jal	ra,133c6 <__lock>
   10c30:	8522                	mv	a0,s0
   10c32:	85ce                	mv	a1,s3
   10c34:	be5ff0ef          	jal	ra,10818 <nontrivial_free>
   10c38:	842e                	mv	s0,a1
   10c3a:	e82a                	sd	a0,16(sp)
   10c3c:	e0018513          	addi	a0,gp,-512 # 18600 <__malloc_lock>
   10c40:	ec2e                	sd	a1,24(sp)
   10c42:	04f020ef          	jal	ra,13490 <__unlock>
   10c46:	d455                	beqz	s0,10bf2 <__libc_free+0x136>
   10c48:	2ad020ef          	jal	ra,136f4 <__errno_location>
   10c4c:	00052903          	lw	s2,0(a0)
   10c50:	84aa                	mv	s1,a0
   10c52:	6542                	ld	a0,16(sp)
   10c54:	85a2                	mv	a1,s0
   10c56:	49d000ef          	jal	ra,118f2 <__munmap>
   10c5a:	0124a023          	sw	s2,0(s1)
   10c5e:	bf51                	j	10bf2 <__libc_free+0x136>
   10c60:	8082                	ret

0000000000010c62 <queue>:
   10c62:	659c                	ld	a5,8(a1)
   10c64:	c781                	beqz	a5,10c6c <queue+0xa>
   10c66:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10c6a:	9002                	ebreak
   10c6c:	619c                	ld	a5,0(a1)
   10c6e:	ffe5                	bnez	a5,10c66 <queue+0x4>
   10c70:	611c                	ld	a5,0(a0)
   10c72:	cb81                	beqz	a5,10c82 <queue+0x20>
   10c74:	e59c                	sd	a5,8(a1)
   10c76:	639c                	ld	a5,0(a5)
   10c78:	e19c                	sd	a5,0(a1)
   10c7a:	e78c                	sd	a1,8(a5)
   10c7c:	659c                	ld	a5,8(a1)
   10c7e:	e38c                	sd	a1,0(a5)
   10c80:	8082                	ret
   10c82:	e58c                	sd	a1,8(a1)
   10c84:	e18c                	sd	a1,0(a1)
   10c86:	e10c                	sd	a1,0(a0)
   10c88:	8082                	ret

0000000000010c8a <get_stride>:
   10c8a:	7108                	ld	a0,32(a0)
   10c8c:	01f57793          	andi	a5,a0,31
   10c90:	eb81                	bnez	a5,10ca0 <get_stride+0x16>
   10c92:	77fd                	lui	a5,0xfffff
   10c94:	8fe9                	and	a5,a5,a0
   10c96:	c789                	beqz	a5,10ca0 <get_stride+0x16>
   10c98:	8131                	srli	a0,a0,0xc
   10c9a:	0532                	slli	a0,a0,0xc
   10c9c:	1541                	addi	a0,a0,-16
   10c9e:	8082                	ret
   10ca0:	8115                	srli	a0,a0,0x5
   10ca2:	07e57513          	andi	a0,a0,126
   10ca6:	00005797          	auipc	a5,0x5
   10caa:	00a78793          	addi	a5,a5,10 # 15cb0 <__malloc_size_classes>
   10cae:	97aa                	add	a5,a5,a0
   10cb0:	0007d503          	lhu	a0,0(a5)
   10cb4:	0045151b          	slliw	a0,a0,0x4
   10cb8:	8082                	ret

0000000000010cba <enframe>:
   10cba:	7179                	addi	sp,sp,-48
   10cbc:	f022                	sd	s0,32(sp)
   10cbe:	ec26                	sd	s1,24(sp)
   10cc0:	8436                	mv	s0,a3
   10cc2:	84b2                	mv	s1,a2
   10cc4:	e84a                	sd	s2,16(sp)
   10cc6:	e44e                	sd	s3,8(sp)
   10cc8:	892e                	mv	s2,a1
   10cca:	89aa                	mv	s3,a0
   10ccc:	f406                	sd	ra,40(sp)
   10cce:	fbdff0ef          	jal	ra,10c8a <get_stride>
   10cd2:	87aa                	mv	a5,a0
   10cd4:	02f906b3          	mul	a3,s2,a5
   10cd8:	40950733          	sub	a4,a0,s1
   10cdc:	0109b503          	ld	a0,16(s3)
   10ce0:	1771                	addi	a4,a4,-4
   10ce2:	17f1                	addi	a5,a5,-4
   10ce4:	0541                	addi	a0,a0,16
   10ce6:	00475613          	srli	a2,a4,0x4
   10cea:	9536                	add	a0,a0,a3
   10cec:	ffd54583          	lbu	a1,-3(a0)
   10cf0:	97aa                	add	a5,a5,a0
   10cf2:	0ff47693          	zext.b	a3,s0
   10cf6:	c591                	beqz	a1,10d02 <enframe+0x48>
   10cf8:	ffe55683          	lhu	a3,-2(a0)
   10cfc:	2685                	addiw	a3,a3,1
   10cfe:	0ff6f693          	zext.b	a3,a3
   10d02:	ffc54583          	lbu	a1,-4(a0)
   10d06:	c581                	beqz	a1,10d0e <enframe+0x54>
   10d08:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10d0c:	9002                	ebreak
   10d0e:	02d67263          	bgeu	a2,a3,10d32 <enframe+0x78>
   10d12:	8315                	srli	a4,a4,0x5
   10d14:	8f51                	or	a4,a4,a2
   10d16:	00275593          	srli	a1,a4,0x2
   10d1a:	8f4d                	or	a4,a4,a1
   10d1c:	00475593          	srli	a1,a4,0x4
   10d20:	8f4d                	or	a4,a4,a1
   10d22:	8ef9                	and	a3,a3,a4
   10d24:	2681                	sext.w	a3,a3
   10d26:	00d67663          	bgeu	a2,a3,10d32 <enframe+0x78>
   10d2a:	9e91                	subw	a3,a3,a2
   10d2c:	36fd                	addiw	a3,a3,-1
   10d2e:	fcd66de3          	bltu	a2,a3,10d08 <enframe+0x4e>
   10d32:	ca99                	beqz	a3,10d48 <enframe+0x8e>
   10d34:	fed51f23          	sh	a3,-2(a0)
   10d38:	5701                	li	a4,-32
   10d3a:	0046969b          	slliw	a3,a3,0x4
   10d3e:	fee50ea3          	sb	a4,-3(a0)
   10d42:	9536                	add	a0,a0,a3
   10d44:	fe050e23          	sb	zero,-4(a0)
   10d48:	0109b703          	ld	a4,16(s3)
   10d4c:	ff250ea3          	sb	s2,-3(a0)
   10d50:	0741                	addi	a4,a4,16
   10d52:	40e50733          	sub	a4,a0,a4
   10d56:	8311                	srli	a4,a4,0x4
   10d58:	fee51f23          	sh	a4,-2(a0)
   10d5c:	40a78733          	sub	a4,a5,a0
   10d60:	9f05                	subw	a4,a4,s1
   10d62:	cf11                	beqz	a4,10d7e <enframe+0xc4>
   10d64:	40e006bb          	negw	a3,a4
   10d68:	96be                	add	a3,a3,a5
   10d6a:	00068023          	sb	zero,0(a3)
   10d6e:	4691                	li	a3,4
   10d70:	00e6d763          	bge	a3,a4,10d7e <enframe+0xc4>
   10d74:	fee7ae23          	sw	a4,-4(a5)
   10d78:	fe078da3          	sb	zero,-5(a5)
   10d7c:	4715                	li	a4,5
   10d7e:	ffd54783          	lbu	a5,-3(a0)
   10d82:	0057171b          	slliw	a4,a4,0x5
   10d86:	8bfd                	andi	a5,a5,31
   10d88:	9f3d                	addw	a4,a4,a5
   10d8a:	fee50ea3          	sb	a4,-3(a0)
   10d8e:	70a2                	ld	ra,40(sp)
   10d90:	7402                	ld	s0,32(sp)
   10d92:	64e2                	ld	s1,24(sp)
   10d94:	6942                	ld	s2,16(sp)
   10d96:	69a2                	ld	s3,8(sp)
   10d98:	6145                	addi	sp,sp,48
   10d9a:	8082                	ret

0000000000010d9c <size_to_class>:
   10d9c:	050d                	addi	a0,a0,3
   10d9e:	8111                	srli	a0,a0,0x4
   10da0:	47a5                	li	a5,9
   10da2:	00a7e463          	bltu	a5,a0,10daa <size_to_class+0xe>
   10da6:	2501                	sext.w	a0,a0
   10da8:	8082                	ret
   10daa:	00150693          	addi	a3,a0,1
   10dae:	0016d79b          	srliw	a5,a3,0x1
   10db2:	0026d71b          	srliw	a4,a3,0x2
   10db6:	8f5d                	or	a4,a4,a5
   10db8:	0007079b          	sext.w	a5,a4
   10dbc:	0027571b          	srliw	a4,a4,0x2
   10dc0:	8fd9                	or	a5,a5,a4
   10dc2:	0007871b          	sext.w	a4,a5
   10dc6:	0047d79b          	srliw	a5,a5,0x4
   10dca:	8f5d                	or	a4,a4,a5
   10dcc:	0007079b          	sext.w	a5,a4
   10dd0:	0087571b          	srliw	a4,a4,0x8
   10dd4:	8fd9                	or	a5,a5,a4
   10dd6:	0007871b          	sext.w	a4,a5
   10dda:	0107d79b          	srliw	a5,a5,0x10
   10dde:	8f5d                	or	a4,a4,a5
   10de0:	0007079b          	sext.w	a5,a4
   10de4:	fff7c793          	not	a5,a5
   10de8:	2705                	addiw	a4,a4,1
   10dea:	8ff9                	and	a5,a5,a4
   10dec:	076be737          	lui	a4,0x76be
   10df0:	6297071b          	addiw	a4,a4,1577
   10df4:	02e787bb          	mulw	a5,a5,a4
   10df8:	00005717          	auipc	a4,0x5
   10dfc:	f1870713          	addi	a4,a4,-232 # 15d10 <debruijn32.0>
   10e00:	00005617          	auipc	a2,0x5
   10e04:	eb060613          	addi	a2,a2,-336 # 15cb0 <__malloc_size_classes>
   10e08:	01b7d79b          	srliw	a5,a5,0x1b
   10e0c:	97ba                	add	a5,a5,a4
   10e0e:	0007c783          	lbu	a5,0(a5)
   10e12:	37fd                	addiw	a5,a5,-1
   10e14:	0027951b          	slliw	a0,a5,0x2
   10e18:	0015071b          	addiw	a4,a0,1
   10e1c:	0706                	slli	a4,a4,0x1
   10e1e:	9732                	add	a4,a4,a2
   10e20:	00075703          	lhu	a4,0(a4)
   10e24:	00d77363          	bgeu	a4,a3,10e2a <size_to_class+0x8e>
   10e28:	2509                	addiw	a0,a0,2
   10e2a:	00151793          	slli	a5,a0,0x1
   10e2e:	963e                	add	a2,a2,a5
   10e30:	00065783          	lhu	a5,0(a2)
   10e34:	00d7f363          	bgeu	a5,a3,10e3a <size_to_class+0x9e>
   10e38:	2505                	addiw	a0,a0,1
   10e3a:	8082                	ret

0000000000010e3c <rdlock>:
   10e3c:	9cb18783          	lb	a5,-1589(gp) # 181cb <__libc+0x3>
   10e40:	c789                	beqz	a5,10e4a <rdlock+0xe>
   10e42:	e0018513          	addi	a0,gp,-512 # 18600 <__malloc_lock>
   10e46:	5800206f          	j	133c6 <__lock>
   10e4a:	8082                	ret

0000000000010e4c <step_seq>:
   10e4c:	a6018713          	addi	a4,gp,-1440 # 18260 <__malloc_context>
   10e50:	39074783          	lbu	a5,912(a4)
   10e54:	0ff00693          	li	a3,255
   10e58:	00d79e63          	bne	a5,a3,10e74 <step_seq+0x28>
   10e5c:	87ba                	mv	a5,a4
   10e5e:	a8018693          	addi	a3,gp,-1408 # 18280 <__malloc_context+0x20>
   10e62:	34078823          	sb	zero,848(a5)
   10e66:	0785                	addi	a5,a5,1
   10e68:	fed79de3          	bne	a5,a3,10e62 <step_seq+0x16>
   10e6c:	4785                	li	a5,1
   10e6e:	38f70823          	sb	a5,912(a4)
   10e72:	8082                	ret
   10e74:	2785                	addiw	a5,a5,1
   10e76:	0ff7f793          	zext.b	a5,a5
   10e7a:	bfd5                	j	10e6e <step_seq+0x22>

0000000000010e7c <__malloc_atfork>:
   10e7c:	00055363          	bgez	a0,10e82 <__malloc_atfork+0x6>
   10e80:	bf75                	j	10e3c <rdlock>
   10e82:	c501                	beqz	a0,10e8a <__malloc_atfork+0xe>
   10e84:	e001a023          	sw	zero,-512(gp) # 18600 <__malloc_lock>
   10e88:	8082                	ret
   10e8a:	e0018513          	addi	a0,gp,-512 # 18600 <__malloc_lock>
   10e8e:	6020206f          	j	13490 <__unlock>

0000000000010e92 <__malloc_alloc_meta>:
   10e92:	7139                	addi	sp,sp,-64
   10e94:	f822                	sd	s0,48(sp)
   10e96:	a6018413          	addi	s0,gp,-1440 # 18260 <__malloc_context>
   10e9a:	441c                	lw	a5,8(s0)
   10e9c:	f04a                	sd	s2,32(sp)
   10e9e:	fc06                	sd	ra,56(sp)
   10ea0:	f426                	sd	s1,40(sp)
   10ea2:	ec4e                	sd	s3,24(sp)
   10ea4:	e852                	sd	s4,16(sp)
   10ea6:	9c818913          	addi	s2,gp,-1592 # 181c8 <__libc>
   10eaa:	e78d                	bnez	a5,10ed4 <__malloc_alloc_meta+0x42>
   10eac:	41c657b7          	lui	a5,0x41c65
   10eb0:	00810993          	addi	s3,sp,8
   10eb4:	e6d78793          	addi	a5,a5,-403 # 41c64e6d <__BSS_END__+0x41c4c2b5>
   10eb8:	02f987b3          	mul	a5,s3,a5
   10ebc:	4481                	li	s1,0
   10ebe:	4a65                	li	s4,25
   10ec0:	e43e                	sd	a5,8(sp)
   10ec2:	00893783          	ld	a5,8(s2)
   10ec6:	97a6                	add	a5,a5,s1
   10ec8:	6398                	ld	a4,0(a5)
   10eca:	ef05                	bnez	a4,10f02 <__malloc_alloc_meta+0x70>
   10ecc:	67a2                	ld	a5,8(sp)
   10ece:	e01c                	sd	a5,0(s0)
   10ed0:	4785                	li	a5,1
   10ed2:	c41c                	sw	a5,8(s0)
   10ed4:	01043983          	ld	s3,16(s0)
   10ed8:	03093483          	ld	s1,48(s2)
   10edc:	0e098863          	beqz	s3,10fcc <__malloc_alloc_meta+0x13a>
   10ee0:	0089b783          	ld	a5,8(s3)
   10ee4:	02f98963          	beq	s3,a5,10f16 <__malloc_alloc_meta+0x84>
   10ee8:	0009b703          	ld	a4,0(s3)
   10eec:	e71c                	sd	a5,8(a4)
   10eee:	e398                	sd	a4,0(a5)
   10ef0:	6818                	ld	a4,16(s0)
   10ef2:	00e99363          	bne	s3,a4,10ef8 <__malloc_alloc_meta+0x66>
   10ef6:	e81c                	sd	a5,16(s0)
   10ef8:	0009b423          	sd	zero,8(s3)
   10efc:	0009b023          	sd	zero,0(s3)
   10f00:	a069                	j	10f8a <__malloc_alloc_meta+0xf8>
   10f02:	01471863          	bne	a4,s4,10f12 <__malloc_alloc_meta+0x80>
   10f06:	678c                	ld	a1,8(a5)
   10f08:	4621                	li	a2,8
   10f0a:	854e                	mv	a0,s3
   10f0c:	05a1                	addi	a1,a1,8
   10f0e:	76b010ef          	jal	ra,12e78 <memcpy>
   10f12:	04c1                	addi	s1,s1,16
   10f14:	b77d                	j	10ec2 <__malloc_alloc_meta+0x30>
   10f16:	a601b823          	sd	zero,-1424(gp) # 18270 <__malloc_context+0x10>
   10f1a:	bff9                	j	10ef8 <__malloc_alloc_meta+0x66>
   10f1c:	0d600893          	li	a7,214
   10f20:	4501                	li	a0,0
   10f22:	00000073          	ecall
   10f26:	40a007b3          	neg	a5,a0
   10f2a:	fff48713          	addi	a4,s1,-1
   10f2e:	8ff9                	and	a5,a5,a4
   10f30:	953e                	add	a0,a0,a5
   10f32:	00149913          	slli	s2,s1,0x1
   10f36:	38a43c23          	sd	a0,920(s0)
   10f3a:	992a                	add	s2,s2,a0
   10f3c:	4785                	li	a5,1
   10f3e:	a84d                	j	10ff0 <__malloc_alloc_meta+0x15e>
   10f40:	cb99                	beqz	a5,10f56 <__malloc_alloc_meta+0xc4>
   10f42:	39843503          	ld	a0,920(s0)
   10f46:	4781                	li	a5,0
   10f48:	577d                	li	a4,-1
   10f4a:	03200693          	li	a3,50
   10f4e:	4601                	li	a2,0
   10f50:	85a6                	mv	a1,s1
   10f52:	0f1000ef          	jal	ra,11842 <__mmap>
   10f56:	39243c23          	sd	s2,920(s0)
   10f5a:	00c4d793          	srli	a5,s1,0xc
   10f5e:	40990933          	sub	s2,s2,s1
   10f62:	05243423          	sd	s2,72(s0)
   10f66:	f41c                	sd	a5,40(s0)
   10f68:	4a01                	li	s4,0
   10f6a:	a871                	j	11006 <__malloc_alloc_meta+0x174>
   10f6c:	0e0a0363          	beqz	s4,11052 <__malloc_alloc_meta+0x1c0>
   10f70:	460d                	li	a2,3
   10f72:	85a6                	mv	a1,s1
   10f74:	854a                	mv	a0,s2
   10f76:	14b000ef          	jal	ra,118c0 <__mprotect>
   10f7a:	cd61                	beqz	a0,11052 <__malloc_alloc_meta+0x1c0>
   10f7c:	778020ef          	jal	ra,136f4 <__errno_location>
   10f80:	4118                	lw	a4,0(a0)
   10f82:	02600793          	li	a5,38
   10f86:	0cf70663          	beq	a4,a5,11052 <__malloc_alloc_meta+0x1c0>
   10f8a:	70e2                	ld	ra,56(sp)
   10f8c:	7442                	ld	s0,48(sp)
   10f8e:	74a2                	ld	s1,40(sp)
   10f90:	7902                	ld	s2,32(sp)
   10f92:	6a42                	ld	s4,16(sp)
   10f94:	854e                	mv	a0,s3
   10f96:	69e2                	ld	s3,24(sp)
   10f98:	6121                	addi	sp,sp,64
   10f9a:	8082                	ret
   10f9c:	0127b423          	sd	s2,8(a5)
   10fa0:	601c                	ld	a5,0(s0)
   10fa2:	05243023          	sd	s2,64(s0)
   10fa6:	0961                	addi	s2,s2,24
   10fa8:	fef93423          	sd	a5,-24(s2)
   10fac:	06500793          	li	a5,101
   10fb0:	fef92c23          	sw	a5,-8(s2)
   10fb4:	f01c                	sd	a5,32(s0)
   10fb6:	01243c23          	sd	s2,24(s0)
   10fba:	701c                	ld	a5,32(s0)
   10fbc:	01843983          	ld	s3,24(s0)
   10fc0:	17fd                	addi	a5,a5,-1
   10fc2:	f01c                	sd	a5,32(s0)
   10fc4:	02898793          	addi	a5,s3,40
   10fc8:	ec1c                	sd	a5,24(s0)
   10fca:	b73d                	j	10ef8 <__malloc_alloc_meta+0x66>
   10fcc:	701c                	ld	a5,32(s0)
   10fce:	f7f5                	bnez	a5,10fba <__malloc_alloc_meta+0x128>
   10fd0:	6785                	lui	a5,0x1
   10fd2:	00f4f363          	bgeu	s1,a5,10fd8 <__malloc_alloc_meta+0x146>
   10fd6:	6485                	lui	s1,0x1
   10fd8:	741c                	ld	a5,40(s0)
   10fda:	4a05                	li	s4,1
   10fdc:	e78d                	bnez	a5,11006 <__malloc_alloc_meta+0x174>
   10fde:	39843903          	ld	s2,920(s0)
   10fe2:	57fd                	li	a5,-1
   10fe4:	02f90163          	beq	s2,a5,11006 <__malloc_alloc_meta+0x174>
   10fe8:	f2090ae3          	beqz	s2,10f1c <__malloc_alloc_meta+0x8a>
   10fec:	9926                	add	s2,s2,s1
   10fee:	4781                	li	a5,0
   10ff0:	0d600893          	li	a7,214
   10ff4:	854a                	mv	a0,s2
   10ff6:	00000073          	ecall
   10ffa:	f4a903e3          	beq	s2,a0,10f40 <__malloc_alloc_meta+0xae>
   10ffe:	57fd                	li	a5,-1
   11000:	38f43c23          	sd	a5,920(s0)
   11004:	4a05                	li	s4,1
   11006:	741c                	ld	a5,40(s0)
   11008:	ef95                	bnez	a5,11044 <__malloc_alloc_meta+0x1b2>
   1100a:	781c                	ld	a5,48(s0)
   1100c:	4909                	li	s2,2
   1100e:	577d                	li	a4,-1
   11010:	00f91933          	sll	s2,s2,a5
   11014:	032485b3          	mul	a1,s1,s2
   11018:	4781                	li	a5,0
   1101a:	02200693          	li	a3,34
   1101e:	4601                	li	a2,0
   11020:	4501                	li	a0,0
   11022:	021000ef          	jal	ra,11842 <__mmap>
   11026:	57fd                	li	a5,-1
   11028:	f6f501e3          	beq	a0,a5,10f8a <__malloc_alloc_meta+0xf8>
   1102c:	00c4d793          	srli	a5,s1,0xc
   11030:	197d                	addi	s2,s2,-1
   11032:	02f90933          	mul	s2,s2,a5
   11036:	781c                	ld	a5,48(s0)
   11038:	9526                	add	a0,a0,s1
   1103a:	e428                	sd	a0,72(s0)
   1103c:	0785                	addi	a5,a5,1
   1103e:	f81c                	sd	a5,48(s0)
   11040:	03243423          	sd	s2,40(s0)
   11044:	04843903          	ld	s2,72(s0)
   11048:	fff48793          	addi	a5,s1,-1 # fff <exit-0xf121>
   1104c:	00f977b3          	and	a5,s2,a5
   11050:	df91                	beqz	a5,10f6c <__malloc_alloc_meta+0xda>
   11052:	741c                	ld	a5,40(s0)
   11054:	17fd                	addi	a5,a5,-1
   11056:	f41c                	sd	a5,40(s0)
   11058:	6785                	lui	a5,0x1
   1105a:	97ca                	add	a5,a5,s2
   1105c:	e43c                	sd	a5,72(s0)
   1105e:	603c                	ld	a5,64(s0)
   11060:	ff95                	bnez	a5,10f9c <__malloc_alloc_meta+0x10a>
   11062:	03243c23          	sd	s2,56(s0)
   11066:	bf2d                	j	10fa0 <__malloc_alloc_meta+0x10e>

0000000000011068 <alloc_slot>:
   11068:	7119                	addi	sp,sp,-128
   1106a:	ecce                	sd	s3,88(sp)
   1106c:	00a50993          	addi	s3,a0,10
   11070:	e8d2                	sd	s4,80(sp)
   11072:	00399713          	slli	a4,s3,0x3
   11076:	a6018a13          	addi	s4,gp,-1440 # 18260 <__malloc_context>
   1107a:	9752                	add	a4,a4,s4
   1107c:	631c                	ld	a5,0(a4)
   1107e:	f0ca                	sd	s2,96(sp)
   11080:	e0da                	sd	s6,64(sp)
   11082:	fc86                	sd	ra,120(sp)
   11084:	f8a2                	sd	s0,112(sp)
   11086:	f4a6                	sd	s1,104(sp)
   11088:	e4d6                	sd	s5,72(sp)
   1108a:	fc5e                	sd	s7,56(sp)
   1108c:	f862                	sd	s8,48(sp)
   1108e:	f466                	sd	s9,40(sp)
   11090:	f06a                	sd	s10,32(sp)
   11092:	ec6e                	sd	s11,24(sp)
   11094:	892a                	mv	s2,a0
   11096:	8b2e                	mv	s6,a1
   11098:	cb9d                	beqz	a5,110ce <alloc_slot+0x66>
   1109a:	4f94                	lw	a3,24(a5)
   1109c:	2e069363          	bnez	a3,11382 <alloc_slot+0x31a>
   110a0:	4fd0                	lw	a2,28(a5)
   110a2:	6794                	ld	a3,8(a5)
   110a4:	1c061263          	bnez	a2,11268 <alloc_slot+0x200>
   110a8:	1ad78d63          	beq	a5,a3,11262 <alloc_slot+0x1fa>
   110ac:	6390                	ld	a2,0(a5)
   110ae:	e614                	sd	a3,8(a2)
   110b0:	e290                	sd	a2,0(a3)
   110b2:	6310                	ld	a2,0(a4)
   110b4:	00c79363          	bne	a5,a2,110ba <alloc_slot+0x52>
   110b8:	e314                	sd	a3,0(a4)
   110ba:	0007b023          	sd	zero,0(a5) # 1000 <exit-0xf120>
   110be:	0007b423          	sd	zero,8(a5)
   110c2:	00399793          	slli	a5,s3,0x3
   110c6:	97d2                	add	a5,a5,s4
   110c8:	639c                	ld	a5,0(a5)
   110ca:	1a079163          	bnez	a5,1126c <alloc_slot+0x204>
   110ce:	00005c97          	auipc	s9,0x5
   110d2:	be2c8c93          	addi	s9,s9,-1054 # 15cb0 <__malloc_size_classes>
   110d6:	00191793          	slli	a5,s2,0x1
   110da:	97e6                	add	a5,a5,s9
   110dc:	0007dc03          	lhu	s8,0(a5)
   110e0:	db3ff0ef          	jal	ra,10e92 <__malloc_alloc_meta>
   110e4:	84aa                	mv	s1,a0
   110e6:	004c1c1b          	slliw	s8,s8,0x4
   110ea:	557d                	li	a0,-1
   110ec:	2c048663          	beqz	s1,113b8 <alloc_slot+0x350>
   110f0:	03a90b93          	addi	s7,s2,58
   110f4:	003b9793          	slli	a5,s7,0x3
   110f8:	97d2                	add	a5,a5,s4
   110fa:	0007bd83          	ld	s11,0(a5)
   110fe:	47a1                	li	a5,8
   11100:	9f81bd03          	ld	s10,-1544(gp) # 181f8 <__libc+0x30>
   11104:	2d27c963          	blt	a5,s2,113d6 <alloc_slot+0x36e>
   11108:	468d                	li	a3,3
   1110a:	02d906b3          	mul	a3,s2,a3
   1110e:	00005717          	auipc	a4,0x5
   11112:	c2a70713          	addi	a4,a4,-982 # 15d38 <small_cnt_tab>
   11116:	4781                	li	a5,0
   11118:	96ba                	add	a3,a3,a4
   1111a:	0006c603          	lbu	a2,0(a3)
   1111e:	0026161b          	slliw	a2,a2,0x2
   11122:	00cdf963          	bgeu	s11,a2,11134 <alloc_slot+0xcc>
   11126:	0016c783          	lbu	a5,1(a3)
   1112a:	0027979b          	slliw	a5,a5,0x2
   1112e:	00fdb7b3          	sltu	a5,s11,a5
   11132:	0785                	addi	a5,a5,1
   11134:	468d                	li	a3,3
   11136:	02d906b3          	mul	a3,s2,a3
   1113a:	9736                	add	a4,a4,a3
   1113c:	973e                	add	a4,a4,a5
   1113e:	00074403          	lbu	s0,0(a4)
   11142:	4705                	li	a4,1
   11144:	001d5793          	srli	a5,s10,0x1
   11148:	00e41763          	bne	s0,a4,11156 <alloc_slot+0xee>
   1114c:	010c0713          	addi	a4,s8,16
   11150:	00e7e363          	bltu	a5,a4,11156 <alloc_slot+0xee>
   11154:	4409                	li	s0,2
   11156:	03840ab3          	mul	s5,s0,s8
   1115a:	010a8713          	addi	a4,s5,16
   1115e:	38e7f663          	bgeu	a5,a4,114ea <alloc_slot+0x482>
   11162:	ff99079b          	addiw	a5,s2,-7
   11166:	477d                	li	a4,31
   11168:	4c81                	li	s9,0
   1116a:	02f76a63          	bltu	a4,a5,1119e <alloc_slot+0x136>
   1116e:	97d2                	add	a5,a5,s4
   11170:	3707c703          	lbu	a4,880(a5)
   11174:	3507c683          	lbu	a3,848(a5)
   11178:	06300c93          	li	s9,99
   1117c:	00ecbcb3          	sltu	s9,s9,a4
   11180:	8636                	mv	a2,a3
   11182:	ce91                	beqz	a3,1119e <alloc_slot+0x136>
   11184:	390a4683          	lbu	a3,912(s4)
   11188:	9e91                	subw	a3,a3,a2
   1118a:	4625                	li	a2,9
   1118c:	00d64963          	blt	a2,a3,1119e <alloc_slot+0x136>
   11190:	06200693          	li	a3,98
   11194:	26e6ec63          	bltu	a3,a4,1140c <alloc_slot+0x3a4>
   11198:	2705                	addiw	a4,a4,1
   1119a:	36e78823          	sb	a4,880(a5)
   1119e:	cafff0ef          	jal	ra,10e4c <step_seq>
   111a2:	00197793          	andi	a5,s2,1
   111a6:	ef81                	bnez	a5,111be <alloc_slot+0x156>
   111a8:	47fd                	li	a5,31
   111aa:	0127ca63          	blt	a5,s2,111be <alloc_slot+0x156>
   111ae:	0019079b          	addiw	a5,s2,1
   111b2:	03a78793          	addi	a5,a5,58
   111b6:	078e                	slli	a5,a5,0x3
   111b8:	97d2                	add	a5,a5,s4
   111ba:	639c                	ld	a5,0(a5)
   111bc:	9dbe                	add	s11,s11,a5
   111be:	0024179b          	slliw	a5,s0,0x2
   111c2:	00fdfd63          	bgeu	s11,a5,111dc <alloc_slot+0x174>
   111c6:	000c9b63          	bnez	s9,111dc <alloc_slot+0x174>
   111ca:	00397793          	andi	a5,s2,3
   111ce:	4705                	li	a4,1
   111d0:	24e79163          	bne	a5,a4,11412 <alloc_slot+0x3aa>
   111d4:	003d1793          	slli	a5,s10,0x3
   111d8:	2757e263          	bltu	a5,s5,1143c <alloc_slot+0x3d4>
   111dc:	038407b3          	mul	a5,s0,s8
   111e0:	5ac1                	li	s5,-16
   111e2:	fffd0713          	addi	a4,s10,-1
   111e6:	40fa8ab3          	sub	s5,s5,a5
   111ea:	01078693          	addi	a3,a5,16
   111ee:	00eafab3          	and	s5,s5,a4
   111f2:	9ab6                	add	s5,s5,a3
   111f4:	020c9a63          	bnez	s9,11228 <alloc_slot+0x1c0>
   111f8:	479d                	li	a5,7
   111fa:	0287c763          	blt	a5,s0,11228 <alloc_slot+0x1c0>
   111fe:	57b1                	li	a5,-20
   11200:	416787b3          	sub	a5,a5,s6
   11204:	8ff9                	and	a5,a5,a4
   11206:	014b0693          	addi	a3,s6,20
   1120a:	97b6                	add	a5,a5,a3
   1120c:	010c0713          	addi	a4,s8,16
   11210:	00e7ea63          	bltu	a5,a4,11224 <alloc_slot+0x1bc>
   11214:	002d1713          	slli	a4,s10,0x2
   11218:	00e7e863          	bltu	a5,a4,11228 <alloc_slot+0x1c0>
   1121c:	00141713          	slli	a4,s0,0x1
   11220:	00edf463          	bgeu	s11,a4,11228 <alloc_slot+0x1c0>
   11224:	8abe                	mv	s5,a5
   11226:	4405                	li	s0,1
   11228:	4781                	li	a5,0
   1122a:	577d                	li	a4,-1
   1122c:	02200693          	li	a3,34
   11230:	460d                	li	a2,3
   11232:	85d6                	mv	a1,s5
   11234:	4501                	li	a0,0
   11236:	60c000ef          	jal	ra,11842 <__mmap>
   1123a:	57fd                	li	a5,-1
   1123c:	20f51263          	bne	a0,a5,11440 <alloc_slot+0x3d8>
   11240:	a7018513          	addi	a0,gp,-1424 # 18270 <__malloc_context+0x10>
   11244:	0004b023          	sd	zero,0(s1)
   11248:	0004b423          	sd	zero,8(s1)
   1124c:	0004b823          	sd	zero,16(s1)
   11250:	0004bc23          	sd	zero,24(s1)
   11254:	0204b023          	sd	zero,32(s1)
   11258:	85a6                	mv	a1,s1
   1125a:	a09ff0ef          	jal	ra,10c62 <queue>
   1125e:	557d                	li	a0,-1
   11260:	aaa1                	j	113b8 <alloc_slot+0x350>
   11262:	00073023          	sd	zero,0(a4)
   11266:	bd91                	j	110ba <alloc_slot+0x52>
   11268:	e314                	sd	a3,0(a4)
   1126a:	87b6                	mv	a5,a3
   1126c:	7390                	ld	a2,32(a5)
   1126e:	4709                	li	a4,2
   11270:	4fd4                	lw	a3,28(a5)
   11272:	00c7173b          	sllw	a4,a4,a2
   11276:	377d                	addiw	a4,a4,-1
   11278:	00d71b63          	bne	a4,a3,1128e <alloc_slot+0x226>
   1127c:	02067613          	andi	a2,a2,32
   11280:	c619                	beqz	a2,1128e <alloc_slot+0x226>
   11282:	679c                	ld	a5,8(a5)
   11284:	00399713          	slli	a4,s3,0x3
   11288:	9752                	add	a4,a4,s4
   1128a:	4fd4                	lw	a3,28(a5)
   1128c:	e31c                	sd	a5,0(a4)
   1128e:	6b8c                	ld	a1,16(a5)
   11290:	4609                	li	a2,2
   11292:	6588                	ld	a0,8(a1)
   11294:	00a6163b          	sllw	a2,a2,a0
   11298:	367d                	addiw	a2,a2,-1
   1129a:	8ef1                	and	a3,a3,a2
   1129c:	2681                	sext.w	a3,a3
   1129e:	01f57713          	andi	a4,a0,31
   112a2:	ea89                	bnez	a3,112b4 <alloc_slot+0x24c>
   112a4:	6794                	ld	a3,8(a5)
   112a6:	00d78c63          	beq	a5,a3,112be <alloc_slot+0x256>
   112aa:	00399793          	slli	a5,s3,0x3
   112ae:	97d2                	add	a5,a5,s4
   112b0:	e394                	sd	a3,0(a5)
   112b2:	87b6                	mv	a5,a3
   112b4:	4f98                	lw	a4,24(a5)
   112b6:	c725                	beqz	a4,1131e <alloc_slot+0x2b6>
   112b8:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   112bc:	9002                	ebreak
   112be:	0027061b          	addiw	a2,a4,2
   112c2:	7298                	ld	a4,32(a3)
   112c4:	00005517          	auipc	a0,0x5
   112c8:	9ec50513          	addi	a0,a0,-1556 # 15cb0 <__malloc_size_classes>
   112cc:	00575813          	srli	a6,a4,0x5
   112d0:	07e87813          	andi	a6,a6,126
   112d4:	9542                	add	a0,a0,a6
   112d6:	00055503          	lhu	a0,0(a0)
   112da:	6805                	lui	a6,0x1
   112dc:	0045131b          	slliw	t1,a0,0x4
   112e0:	026607bb          	mulw	a5,a2,t1
   112e4:	27c1                	addiw	a5,a5,16
   112e6:	00f308bb          	addw	a7,t1,a5
   112ea:	fff8851b          	addiw	a0,a7,-1
   112ee:	8fa9                	xor	a5,a5,a0
   112f0:	2781                	sext.w	a5,a5
   112f2:	0307c363          	blt	a5,a6,11318 <alloc_slot+0x2b0>
   112f6:	01f77793          	andi	a5,a4,31
   112fa:	0017871b          	addiw	a4,a5,1
   112fe:	87ba                	mv	a5,a4
   11300:	00e65363          	bge	a2,a4,11306 <alloc_slot+0x29e>
   11304:	87b2                	mv	a5,a2
   11306:	0085c703          	lbu	a4,8(a1)
   1130a:	37fd                	addiw	a5,a5,-1
   1130c:	8bfd                	andi	a5,a5,31
   1130e:	9b01                	andi	a4,a4,-32
   11310:	8fd9                	or	a5,a5,a4
   11312:	00f58423          	sb	a5,8(a1)
   11316:	bf71                	j	112b2 <alloc_slot+0x24a>
   11318:	2605                	addiw	a2,a2,1
   1131a:	87c6                	mv	a5,a7
   1131c:	b7e9                	j	112e6 <alloc_slot+0x27e>
   1131e:	6b98                	ld	a4,16(a5)
   11320:	01c78813          	addi	a6,a5,28
   11324:	6714                	ld	a3,8(a4)
   11326:	4709                	li	a4,2
   11328:	00d7173b          	sllw	a4,a4,a3
   1132c:	fff7069b          	addiw	a3,a4,-1
   11330:	40e0063b          	negw	a2,a4
   11334:	4fd8                	lw	a4,28(a5)
   11336:	0007051b          	sext.w	a0,a4
   1133a:	88ba                	mv	a7,a4
   1133c:	8f71                	and	a4,a4,a2
   1133e:	2701                	sext.w	a4,a4
   11340:	160825af          	lr.w.aqrl	a1,(a6)
   11344:	00a59663          	bne	a1,a0,11350 <alloc_slot+0x2e8>
   11348:	1ee8232f          	sc.w.aqrl	t1,a4,(a6)
   1134c:	fe031ae3          	bnez	t1,11340 <alloc_slot+0x2d8>
   11350:	0005871b          	sext.w	a4,a1
   11354:	fee510e3          	bne	a0,a4,11334 <alloc_slot+0x2cc>
   11358:	0116f733          	and	a4,a3,a7
   1135c:	0007069b          	sext.w	a3,a4
   11360:	cf94                	sw	a3,24(a5)
   11362:	dab9                	beqz	a3,112b8 <alloc_slot+0x250>
   11364:	7398                	ld	a4,32(a5)
   11366:	467d                	li	a2,31
   11368:	8319                	srli	a4,a4,0x6
   1136a:	03f77713          	andi	a4,a4,63
   1136e:	3765                	addiw	a4,a4,-7
   11370:	00e66963          	bltu	a2,a4,11382 <alloc_slot+0x31a>
   11374:	9752                	add	a4,a4,s4
   11376:	37074603          	lbu	a2,880(a4)
   1137a:	c601                	beqz	a2,11382 <alloc_slot+0x31a>
   1137c:	367d                	addiw	a2,a2,-1
   1137e:	36c70823          	sb	a2,880(a4)
   11382:	40d0063b          	negw	a2,a3
   11386:	8e75                	and	a2,a2,a3
   11388:	9e91                	subw	a3,a3,a2
   1138a:	0006071b          	sext.w	a4,a2
   1138e:	cf94                	sw	a3,24(a5)
   11390:	d2070fe3          	beqz	a4,110ce <alloc_slot+0x66>
   11394:	40e007bb          	negw	a5,a4
   11398:	8f7d                	and	a4,a4,a5
   1139a:	076be7b7          	lui	a5,0x76be
   1139e:	6297879b          	addiw	a5,a5,1577
   113a2:	02f7073b          	mulw	a4,a4,a5
   113a6:	00005797          	auipc	a5,0x5
   113aa:	96a78793          	addi	a5,a5,-1686 # 15d10 <debruijn32.0>
   113ae:	01b7571b          	srliw	a4,a4,0x1b
   113b2:	97ba                	add	a5,a5,a4
   113b4:	0007c503          	lbu	a0,0(a5)
   113b8:	70e6                	ld	ra,120(sp)
   113ba:	7446                	ld	s0,112(sp)
   113bc:	74a6                	ld	s1,104(sp)
   113be:	7906                	ld	s2,96(sp)
   113c0:	69e6                	ld	s3,88(sp)
   113c2:	6a46                	ld	s4,80(sp)
   113c4:	6aa6                	ld	s5,72(sp)
   113c6:	6b06                	ld	s6,64(sp)
   113c8:	7be2                	ld	s7,56(sp)
   113ca:	7c42                	ld	s8,48(sp)
   113cc:	7ca2                	ld	s9,40(sp)
   113ce:	7d02                	ld	s10,32(sp)
   113d0:	6de2                	ld	s11,24(sp)
   113d2:	6109                	addi	sp,sp,128
   113d4:	8082                	ret
   113d6:	00397713          	andi	a4,s2,3
   113da:	00005797          	auipc	a5,0x5
   113de:	95678793          	addi	a5,a5,-1706 # 15d30 <med_cnt_tab>
   113e2:	97ba                	add	a5,a5,a4
   113e4:	0007c403          	lbu	s0,0(a5)
   113e8:	00147793          	andi	a5,s0,1
   113ec:	e789                	bnez	a5,113f6 <alloc_slot+0x38e>
   113ee:	0024179b          	slliw	a5,s0,0x2
   113f2:	00fde563          	bltu	s11,a5,113fc <alloc_slot+0x394>
   113f6:	001007b7          	lui	a5,0x100
   113fa:	a021                	j	11402 <alloc_slot+0x39a>
   113fc:	8405                	srai	s0,s0,0x1
   113fe:	b7ed                	j	113e8 <alloc_slot+0x380>
   11400:	8405                	srai	s0,s0,0x1
   11402:	03840733          	mul	a4,s0,s8
   11406:	fef77de3          	bgeu	a4,a5,11400 <alloc_slot+0x398>
   1140a:	bb25                	j	11142 <alloc_slot+0xda>
   1140c:	f9600713          	li	a4,-106
   11410:	b369                	j	1119a <alloc_slot+0x132>
   11412:	4709                	li	a4,2
   11414:	00e79863          	bne	a5,a4,11424 <alloc_slot+0x3bc>
   11418:	002d1793          	slli	a5,s10,0x2
   1141c:	dd57f0e3          	bgeu	a5,s5,111dc <alloc_slot+0x174>
   11420:	440d                	li	s0,3
   11422:	bb6d                	j	111dc <alloc_slot+0x174>
   11424:	da079ce3          	bnez	a5,111dc <alloc_slot+0x174>
   11428:	003d1793          	slli	a5,s10,0x3
   1142c:	ff57eae3          	bltu	a5,s5,11420 <alloc_slot+0x3b8>
   11430:	001d1793          	slli	a5,s10,0x1
   11434:	db57f4e3          	bgeu	a5,s5,111dc <alloc_slot+0x174>
   11438:	4415                	li	s0,5
   1143a:	b34d                	j	111dc <alloc_slot+0x174>
   1143c:	4409                	li	s0,2
   1143e:	bb79                	j	111dc <alloc_slot+0x174>
   11440:	6785                	lui	a5,0x1
   11442:	fff78693          	addi	a3,a5,-1 # fff <exit-0xf121>
   11446:	17c1                	addi	a5,a5,-16
   11448:	0387d7b3          	divu	a5,a5,s8
   1144c:	7098                	ld	a4,32(s1)
   1144e:	00cada93          	srli	s5,s5,0xc
   11452:	0ab2                	slli	s5,s5,0xc
   11454:	8f75                	and	a4,a4,a3
   11456:	01576733          	or	a4,a4,s5
   1145a:	f098                	sd	a4,32(s1)
   1145c:	00ca2703          	lw	a4,12(s4)
   11460:	2705                	addiw	a4,a4,1
   11462:	00ea2623          	sw	a4,12(s4)
   11466:	37fd                	addiw	a5,a5,-1
   11468:	0087c463          	blt	a5,s0,11470 <alloc_slot+0x408>
   1146c:	fff4079b          	addiw	a5,s0,-1
   11470:	873e                	mv	a4,a5
   11472:	0007d363          	bgez	a5,11478 <alloc_slot+0x410>
   11476:	4701                	li	a4,0
   11478:	0007079b          	sext.w	a5,a4
   1147c:	0b8e                	slli	s7,s7,0x3
   1147e:	9bd2                	add	s7,s7,s4
   11480:	000bb703          	ld	a4,0(s7)
   11484:	03f97913          	andi	s2,s2,63
   11488:	091a                	slli	s2,s2,0x6
   1148a:	9722                	add	a4,a4,s0
   1148c:	00ebb023          	sd	a4,0(s7)
   11490:	4709                	li	a4,2
   11492:	00f716bb          	sllw	a3,a4,a5
   11496:	36fd                	addiw	a3,a3,-1
   11498:	cc94                	sw	a3,24(s1)
   1149a:	4c94                	lw	a3,24(s1)
   1149c:	347d                	addiw	s0,s0,-1
   1149e:	0087173b          	sllw	a4,a4,s0
   114a2:	9f15                	subw	a4,a4,a3
   114a4:	377d                	addiw	a4,a4,-1
   114a6:	ccd8                	sw	a4,28(s1)
   114a8:	00854703          	lbu	a4,8(a0)
   114ac:	8bfd                	andi	a5,a5,31
   114ae:	e888                	sd	a0,16(s1)
   114b0:	9b01                	andi	a4,a4,-32
   114b2:	8fd9                	or	a5,a5,a4
   114b4:	00f50423          	sb	a5,8(a0)
   114b8:	0204d783          	lhu	a5,32(s1)
   114bc:	887d                	andi	s0,s0,31
   114be:	777d                	lui	a4,0xfffff
   114c0:	02046413          	ori	s0,s0,32
   114c4:	8ff9                	and	a5,a5,a4
   114c6:	00896933          	or	s2,s2,s0
   114ca:	00f96933          	or	s2,s2,a5
   114ce:	4c9c                	lw	a5,24(s1)
   114d0:	e104                	sd	s1,0(a0)
   114d2:	00399513          	slli	a0,s3,0x3
   114d6:	37fd                	addiw	a5,a5,-1
   114d8:	9552                	add	a0,a0,s4
   114da:	03249023          	sh	s2,32(s1)
   114de:	cc9c                	sw	a5,24(s1)
   114e0:	85a6                	mv	a1,s1
   114e2:	f80ff0ef          	jal	ra,10c62 <queue>
   114e6:	4501                	li	a0,0
   114e8:	bdc1                	j	113b8 <alloc_slot+0x350>
   114ea:	00ca8593          	addi	a1,s5,12
   114ee:	852e                	mv	a0,a1
   114f0:	e42e                	sd	a1,8(sp)
   114f2:	8abff0ef          	jal	ra,10d9c <size_to_class>
   114f6:	65a2                	ld	a1,8(sp)
   114f8:	8aaa                	mv	s5,a0
   114fa:	b6fff0ef          	jal	ra,11068 <alloc_slot>
   114fe:	85aa                	mv	a1,a0
   11500:	d40540e3          	bltz	a0,11240 <alloc_slot+0x1d8>
   11504:	001a9793          	slli	a5,s5,0x1
   11508:	9cbe                	add	s9,s9,a5
   1150a:	0aa9                	addi	s5,s5,10
   1150c:	000cd603          	lhu	a2,0(s9)
   11510:	0a8e                	slli	s5,s5,0x3
   11512:	9ad2                	add	s5,s5,s4
   11514:	00ca2683          	lw	a3,12(s4)
   11518:	000ab503          	ld	a0,0(s5)
   1151c:	0046161b          	slliw	a2,a2,0x4
   11520:	3671                	addiw	a2,a2,-4
   11522:	f98ff0ef          	jal	ra,10cba <enframe>
   11526:	709c                	ld	a5,32(s1)
   11528:	00c50713          	addi	a4,a0,12
   1152c:	17d2                	slli	a5,a5,0x34
   1152e:	93d1                	srli	a5,a5,0x34
   11530:	f09c                	sd	a5,32(s1)
   11532:	ffd54783          	lbu	a5,-3(a0)
   11536:	8bfd                	andi	a5,a5,31
   11538:	fc07e793          	ori	a5,a5,-64
   1153c:	fef50ea3          	sb	a5,-3(a0)
   11540:	4781                	li	a5,0
   11542:	00070023          	sb	zero,0(a4) # fffffffffffff000 <__BSS_END__+0xfffffffffffe6448>
   11546:	2785                	addiw	a5,a5,1
   11548:	9762                	add	a4,a4,s8
   1154a:	fef45ce3          	bge	s0,a5,11542 <alloc_slot+0x4da>
   1154e:	fff4079b          	addiw	a5,s0,-1
   11552:	b72d                	j	1147c <alloc_slot+0x414>

0000000000011554 <__libc_malloc_impl>:
   11554:	77f9                	lui	a5,0xffffe
   11556:	7139                	addi	sp,sp,-64
   11558:	17f5                	addi	a5,a5,-3
   1155a:	fc06                	sd	ra,56(sp)
   1155c:	f822                	sd	s0,48(sp)
   1155e:	f426                	sd	s1,40(sp)
   11560:	f04a                	sd	s2,32(sp)
   11562:	ec4e                	sd	s3,24(sp)
   11564:	8385                	srli	a5,a5,0x1
   11566:	0ca7e163          	bltu	a5,a0,11628 <__libc_malloc_impl+0xd4>
   1156a:	000207b7          	lui	a5,0x20
   1156e:	17ad                	addi	a5,a5,-21
   11570:	892a                	mv	s2,a0
   11572:	0ca7e763          	bltu	a5,a0,11640 <__libc_malloc_impl+0xec>
   11576:	827ff0ef          	jal	ra,10d9c <size_to_class>
   1157a:	84aa                	mv	s1,a0
   1157c:	8c1ff0ef          	jal	ra,10e3c <rdlock>
   11580:	00a48793          	addi	a5,s1,10
   11584:	a6018993          	addi	s3,gp,-1440 # 18260 <__malloc_context>
   11588:	078e                	slli	a5,a5,0x3
   1158a:	97ce                	add	a5,a5,s3
   1158c:	6380                	ld	s0,0(a5)
   1158e:	e02d                	bnez	s0,115f0 <__libc_malloc_impl+0x9c>
   11590:	ffc4879b          	addiw	a5,s1,-4
   11594:	46ed                	li	a3,27
   11596:	4701                	li	a4,0
   11598:	04f6ed63          	bltu	a3,a5,115f2 <__libc_malloc_impl+0x9e>
   1159c:	4799                	li	a5,6
   1159e:	04f48a63          	beq	s1,a5,115f2 <__libc_malloc_impl+0x9e>
   115a2:	0014f793          	andi	a5,s1,1
   115a6:	e7b1                	bnez	a5,115f2 <__libc_malloc_impl+0x9e>
   115a8:	03a48793          	addi	a5,s1,58
   115ac:	078e                	slli	a5,a5,0x3
   115ae:	97ce                	add	a5,a5,s3
   115b0:	639c                	ld	a5,0(a5)
   115b2:	e3a1                	bnez	a5,115f2 <__libc_malloc_impl+0x9e>
   115b4:	0014e793          	ori	a5,s1,1
   115b8:	2781                	sext.w	a5,a5
   115ba:	03a78713          	addi	a4,a5,58 # 2003a <__BSS_END__+0x7482>
   115be:	070e                	slli	a4,a4,0x3
   115c0:	974e                	add	a4,a4,s3
   115c2:	6314                	ld	a3,0(a4)
   115c4:	00a78713          	addi	a4,a5,10
   115c8:	070e                	slli	a4,a4,0x3
   115ca:	974e                	add	a4,a4,s3
   115cc:	6318                	ld	a4,0(a4)
   115ce:	c709                	beqz	a4,115d8 <__libc_malloc_impl+0x84>
   115d0:	4f10                	lw	a2,24(a4)
   115d2:	e601                	bnez	a2,115da <__libc_malloc_impl+0x86>
   115d4:	4f58                	lw	a4,28(a4)
   115d6:	e311                	bnez	a4,115da <__libc_malloc_impl+0x86>
   115d8:	068d                	addi	a3,a3,3
   115da:	4731                	li	a4,12
   115dc:	00d76363          	bltu	a4,a3,115e2 <__libc_malloc_impl+0x8e>
   115e0:	84be                	mv	s1,a5
   115e2:	00a48793          	addi	a5,s1,10
   115e6:	078e                	slli	a5,a5,0x3
   115e8:	97ce                	add	a5,a5,s3
   115ea:	6380                	ld	s0,0(a5)
   115ec:	4701                	li	a4,0
   115ee:	c011                	beqz	s0,115f2 <__libc_malloc_impl+0x9e>
   115f0:	4c18                	lw	a4,24(s0)
   115f2:	40e007bb          	negw	a5,a4
   115f6:	8ff9                	and	a5,a5,a4
   115f8:	2781                	sext.w	a5,a5
   115fa:	0c078c63          	beqz	a5,116d2 <__libc_malloc_impl+0x17e>
   115fe:	9f1d                	subw	a4,a4,a5
   11600:	cc18                	sw	a4,24(s0)
   11602:	40f0073b          	negw	a4,a5
   11606:	8ff9                	and	a5,a5,a4
   11608:	076be737          	lui	a4,0x76be
   1160c:	6297071b          	addiw	a4,a4,1577
   11610:	02e787bb          	mulw	a5,a5,a4
   11614:	00004717          	auipc	a4,0x4
   11618:	6fc70713          	addi	a4,a4,1788 # 15d10 <debruijn32.0>
   1161c:	01b7d79b          	srliw	a5,a5,0x1b
   11620:	97ba                	add	a5,a5,a4
   11622:	0007c583          	lbu	a1,0(a5)
   11626:	a051                	j	116aa <__libc_malloc_impl+0x156>
   11628:	0cc020ef          	jal	ra,136f4 <__errno_location>
   1162c:	47b1                	li	a5,12
   1162e:	c11c                	sw	a5,0(a0)
   11630:	70e2                	ld	ra,56(sp)
   11632:	7442                	ld	s0,48(sp)
   11634:	74a2                	ld	s1,40(sp)
   11636:	7902                	ld	s2,32(sp)
   11638:	69e2                	ld	s3,24(sp)
   1163a:	4501                	li	a0,0
   1163c:	6121                	addi	sp,sp,64
   1163e:	8082                	ret
   11640:	01450993          	addi	s3,a0,20
   11644:	4781                	li	a5,0
   11646:	577d                	li	a4,-1
   11648:	02200693          	li	a3,34
   1164c:	460d                	li	a2,3
   1164e:	85ce                	mv	a1,s3
   11650:	4501                	li	a0,0
   11652:	1f0000ef          	jal	ra,11842 <__mmap>
   11656:	57fd                	li	a5,-1
   11658:	84aa                	mv	s1,a0
   1165a:	fcf50be3          	beq	a0,a5,11630 <__libc_malloc_impl+0xdc>
   1165e:	fdeff0ef          	jal	ra,10e3c <rdlock>
   11662:	feaff0ef          	jal	ra,10e4c <step_seq>
   11666:	82dff0ef          	jal	ra,10e92 <__malloc_alloc_meta>
   1166a:	842a                	mv	s0,a0
   1166c:	e911                	bnez	a0,11680 <__libc_malloc_impl+0x12c>
   1166e:	e0018513          	addi	a0,gp,-512 # 18600 <__malloc_lock>
   11672:	61f010ef          	jal	ra,13490 <__unlock>
   11676:	85ce                	mv	a1,s3
   11678:	8526                	mv	a0,s1
   1167a:	278000ef          	jal	ra,118f2 <__munmap>
   1167e:	bf4d                	j	11630 <__libc_malloc_impl+0xdc>
   11680:	6705                	lui	a4,0x1
   11682:	01370793          	addi	a5,a4,19 # 1013 <exit-0xf10d>
   11686:	97ca                	add	a5,a5,s2
   11688:	83b1                	srli	a5,a5,0xc
   1168a:	1701                	addi	a4,a4,-32
   1168c:	e904                	sd	s1,16(a0)
   1168e:	07b2                	slli	a5,a5,0xc
   11690:	e088                	sd	a0,0(s1)
   11692:	8fd9                	or	a5,a5,a4
   11694:	a6018713          	addi	a4,gp,-1440 # 18260 <__malloc_context>
   11698:	f11c                	sd	a5,32(a0)
   1169a:	475c                	lw	a5,12(a4)
   1169c:	00052e23          	sw	zero,28(a0)
   116a0:	00052c23          	sw	zero,24(a0)
   116a4:	2785                	addiw	a5,a5,1
   116a6:	c75c                	sw	a5,12(a4)
   116a8:	4581                	li	a1,0
   116aa:	a6c1a683          	lw	a3,-1428(gp) # 1826c <__malloc_context+0xc>
   116ae:	e0018513          	addi	a0,gp,-512 # 18600 <__malloc_lock>
   116b2:	e42e                	sd	a1,8(sp)
   116b4:	e036                	sd	a3,0(sp)
   116b6:	5db010ef          	jal	ra,13490 <__unlock>
   116ba:	8522                	mv	a0,s0
   116bc:	7442                	ld	s0,48(sp)
   116be:	6682                	ld	a3,0(sp)
   116c0:	65a2                	ld	a1,8(sp)
   116c2:	70e2                	ld	ra,56(sp)
   116c4:	74a2                	ld	s1,40(sp)
   116c6:	69e2                	ld	s3,24(sp)
   116c8:	864a                	mv	a2,s2
   116ca:	7902                	ld	s2,32(sp)
   116cc:	6121                	addi	sp,sp,64
   116ce:	decff06f          	j	10cba <enframe>
   116d2:	85ca                	mv	a1,s2
   116d4:	8526                	mv	a0,s1
   116d6:	993ff0ef          	jal	ra,11068 <alloc_slot>
   116da:	85aa                	mv	a1,a0
   116dc:	00055763          	bgez	a0,116ea <__libc_malloc_impl+0x196>
   116e0:	e0018513          	addi	a0,gp,-512 # 18600 <__malloc_lock>
   116e4:	5ad010ef          	jal	ra,13490 <__unlock>
   116e8:	b7a1                	j	11630 <__libc_malloc_impl+0xdc>
   116ea:	04a9                	addi	s1,s1,10
   116ec:	048e                	slli	s1,s1,0x3
   116ee:	99a6                	add	s3,s3,s1
   116f0:	0009b403          	ld	s0,0(s3)
   116f4:	bf5d                	j	116aa <__libc_malloc_impl+0x156>

00000000000116f6 <__malloc_allzerop>:
   116f6:	00f57793          	andi	a5,a0,15
   116fa:	c781                	beqz	a5,11702 <__malloc_allzerop+0xc>
   116fc:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11700:	9002                	ebreak
   11702:	ffd54603          	lbu	a2,-3(a0)
   11706:	ffc54783          	lbu	a5,-4(a0)
   1170a:	ffe55703          	lhu	a4,-2(a0)
   1170e:	01f67813          	andi	a6,a2,31
   11712:	8a7d                	andi	a2,a2,31
   11714:	cf89                	beqz	a5,1172e <__malloc_allzerop+0x38>
   11716:	c701                	beqz	a4,1171e <__malloc_allzerop+0x28>
   11718:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   1171c:	9002                	ebreak
   1171e:	ff852703          	lw	a4,-8(a0)
   11722:	67c1                	lui	a5,0x10
   11724:	00f75563          	bge	a4,a5,1172e <__malloc_allzerop+0x38>
   11728:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   1172c:	9002                	ebreak
   1172e:	0047179b          	slliw	a5,a4,0x4
   11732:	8d1d                	sub	a0,a0,a5
   11734:	ff053683          	ld	a3,-16(a0)
   11738:	ff050793          	addi	a5,a0,-16
   1173c:	6a8c                	ld	a1,16(a3)
   1173e:	00b78563          	beq	a5,a1,11748 <__malloc_allzerop+0x52>
   11742:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11746:	9002                	ebreak
   11748:	729c                	ld	a5,32(a3)
   1174a:	01f7f593          	andi	a1,a5,31
   1174e:	00c5d563          	bge	a1,a2,11758 <__malloc_allzerop+0x62>
   11752:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11756:	9002                	ebreak
   11758:	4e8c                	lw	a1,24(a3)
   1175a:	00c5d5bb          	srlw	a1,a1,a2
   1175e:	8985                	andi	a1,a1,1
   11760:	c581                	beqz	a1,11768 <__malloc_allzerop+0x72>
   11762:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11766:	9002                	ebreak
   11768:	4ecc                	lw	a1,28(a3)
   1176a:	00c5d63b          	srlw	a2,a1,a2
   1176e:	8a05                	andi	a2,a2,1
   11770:	c601                	beqz	a2,11778 <__malloc_allzerop+0x82>
   11772:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11776:	9002                	ebreak
   11778:	767d                	lui	a2,0xfffff
   1177a:	8e75                	and	a2,a2,a3
   1177c:	620c                	ld	a1,0(a2)
   1177e:	a601b603          	ld	a2,-1440(gp) # 18260 <__malloc_context>
   11782:	00c58563          	beq	a1,a2,1178c <__malloc_allzerop+0x96>
   11786:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   1178a:	9002                	ebreak
   1178c:	1141                	addi	sp,sp,-16
   1178e:	e022                	sd	s0,0(sp)
   11790:	0067d413          	srli	s0,a5,0x6
   11794:	e406                	sd	ra,8(sp)
   11796:	03f47413          	andi	s0,s0,63
   1179a:	02f00613          	li	a2,47
   1179e:	02866863          	bltu	a2,s0,117ce <__malloc_allzerop+0xd8>
   117a2:	00141593          	slli	a1,s0,0x1
   117a6:	00004617          	auipc	a2,0x4
   117aa:	50a60613          	addi	a2,a2,1290 # 15cb0 <__malloc_size_classes>
   117ae:	962e                	add	a2,a2,a1
   117b0:	00065603          	lhu	a2,0(a2)
   117b4:	02c8053b          	mulw	a0,a6,a2
   117b8:	00a75563          	bge	a4,a0,117c2 <__malloc_allzerop+0xcc>
   117bc:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   117c0:	9002                	ebreak
   117c2:	9e29                	addw	a2,a2,a0
   117c4:	00c74f63          	blt	a4,a2,117e2 <__malloc_allzerop+0xec>
   117c8:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   117cc:	9002                	ebreak
   117ce:	6605                	lui	a2,0x1
   117d0:	fc060613          	addi	a2,a2,-64 # fc0 <exit-0xf160>
   117d4:	00c7f5b3          	and	a1,a5,a2
   117d8:	00c58563          	beq	a1,a2,117e2 <__malloc_allzerop+0xec>
   117dc:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   117e0:	9002                	ebreak
   117e2:	767d                	lui	a2,0xfffff
   117e4:	8e7d                	and	a2,a2,a5
   117e6:	ca09                	beqz	a2,117f8 <__malloc_allzerop+0x102>
   117e8:	83b1                	srli	a5,a5,0xc
   117ea:	07a2                	slli	a5,a5,0x8
   117ec:	17fd                	addi	a5,a5,-1
   117ee:	00e7f563          	bgeu	a5,a4,117f8 <__malloc_allzerop+0x102>
   117f2:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   117f6:	9002                	ebreak
   117f8:	02f00793          	li	a5,47
   117fc:	4505                	li	a0,1
   117fe:	0287e163          	bltu	a5,s0,11820 <__malloc_allzerop+0x12a>
   11802:	8536                	mv	a0,a3
   11804:	c86ff0ef          	jal	ra,10c8a <get_stride>
   11808:	0406                	slli	s0,s0,0x1
   1180a:	00004797          	auipc	a5,0x4
   1180e:	4a678793          	addi	a5,a5,1190 # 15cb0 <__malloc_size_classes>
   11812:	97a2                	add	a5,a5,s0
   11814:	0007d783          	lhu	a5,0(a5)
   11818:	0047979b          	slliw	a5,a5,0x4
   1181c:	00f53533          	sltu	a0,a0,a5
   11820:	60a2                	ld	ra,8(sp)
   11822:	6402                	ld	s0,0(sp)
   11824:	0141                	addi	sp,sp,16
   11826:	8082                	ret

0000000000011828 <__madvise>:
   11828:	1141                	addi	sp,sp,-16
   1182a:	e406                	sd	ra,8(sp)
   1182c:	0e900893          	li	a7,233
   11830:	00000073          	ecall
   11834:	70b010ef          	jal	ra,1373e <__syscall_ret>
   11838:	60a2                	ld	ra,8(sp)
   1183a:	2501                	sext.w	a0,a0
   1183c:	0141                	addi	sp,sp,16
   1183e:	8082                	ret

0000000000011840 <__vm_wait>:
   11840:	8082                	ret

0000000000011842 <__mmap>:
   11842:	7139                	addi	sp,sp,-64
   11844:	f822                	sd	s0,48(sp)
   11846:	fc06                	sd	ra,56(sp)
   11848:	8436                	mv	s0,a3
   1184a:	f426                	sd	s1,40(sp)
   1184c:	03479693          	slli	a3,a5,0x34
   11850:	ca99                	beqz	a3,11866 <__mmap+0x24>
   11852:	6a3010ef          	jal	ra,136f4 <__errno_location>
   11856:	47d9                	li	a5,22
   11858:	70e2                	ld	ra,56(sp)
   1185a:	7442                	ld	s0,48(sp)
   1185c:	c11c                	sw	a5,0(a0)
   1185e:	74a2                	ld	s1,40(sp)
   11860:	557d                	li	a0,-1
   11862:	6121                	addi	sp,sp,64
   11864:	8082                	ret
   11866:	56f5                	li	a3,-3
   11868:	8285                	srli	a3,a3,0x1
   1186a:	00b6f663          	bgeu	a3,a1,11876 <__mmap+0x34>
   1186e:	687010ef          	jal	ra,136f4 <__errno_location>
   11872:	47b1                	li	a5,12
   11874:	b7d5                	j	11858 <__mmap+0x16>
   11876:	01047693          	andi	a3,s0,16
   1187a:	84aa                	mv	s1,a0
   1187c:	ca99                	beqz	a3,11892 <__mmap+0x50>
   1187e:	ec3e                	sd	a5,24(sp)
   11880:	e83a                	sd	a4,16(sp)
   11882:	e432                	sd	a2,8(sp)
   11884:	e02e                	sd	a1,0(sp)
   11886:	fbbff0ef          	jal	ra,11840 <__vm_wait>
   1188a:	67e2                	ld	a5,24(sp)
   1188c:	6742                	ld	a4,16(sp)
   1188e:	6622                	ld	a2,8(sp)
   11890:	6582                	ld	a1,0(sp)
   11892:	0de00893          	li	a7,222
   11896:	8526                	mv	a0,s1
   11898:	86a2                	mv	a3,s0
   1189a:	00000073          	ecall
   1189e:	57fd                	li	a5,-1
   118a0:	00f51a63          	bne	a0,a5,118b4 <__mmap+0x72>
   118a4:	e881                	bnez	s1,118b4 <__mmap+0x72>
   118a6:	03047413          	andi	s0,s0,48
   118aa:	02000793          	li	a5,32
   118ae:	00f41363          	bne	s0,a5,118b4 <__mmap+0x72>
   118b2:	5551                	li	a0,-12
   118b4:	7442                	ld	s0,48(sp)
   118b6:	70e2                	ld	ra,56(sp)
   118b8:	74a2                	ld	s1,40(sp)
   118ba:	6121                	addi	sp,sp,64
   118bc:	6830106f          	j	1373e <__syscall_ret>

00000000000118c0 <__mprotect>:
   118c0:	9f81b703          	ld	a4,-1544(gp) # 181f8 <__libc+0x30>
   118c4:	40e006b3          	neg	a3,a4
   118c8:	177d                	addi	a4,a4,-1
   118ca:	87aa                	mv	a5,a0
   118cc:	972e                	add	a4,a4,a1
   118ce:	00e785b3          	add	a1,a5,a4
   118d2:	1141                	addi	sp,sp,-16
   118d4:	8d75                	and	a0,a0,a3
   118d6:	8df5                	and	a1,a1,a3
   118d8:	e406                	sd	ra,8(sp)
   118da:	0e200893          	li	a7,226
   118de:	8d89                	sub	a1,a1,a0
   118e0:	00000073          	ecall
   118e4:	65b010ef          	jal	ra,1373e <__syscall_ret>
   118e8:	60a2                	ld	ra,8(sp)
   118ea:	2501                	sext.w	a0,a0
   118ec:	0141                	addi	sp,sp,16
   118ee:	8082                	ret

00000000000118f0 <dummy>:
   118f0:	8082                	ret

00000000000118f2 <__munmap>:
   118f2:	1101                	addi	sp,sp,-32
   118f4:	ec06                	sd	ra,24(sp)
   118f6:	e42a                	sd	a0,8(sp)
   118f8:	e02e                	sd	a1,0(sp)
   118fa:	f47ff0ef          	jal	ra,11840 <__vm_wait>
   118fe:	6522                	ld	a0,8(sp)
   11900:	6582                	ld	a1,0(sp)
   11902:	0d700893          	li	a7,215
   11906:	00000073          	ecall
   1190a:	635010ef          	jal	ra,1373e <__syscall_ret>
   1190e:	60e2                	ld	ra,24(sp)
   11910:	2501                	sext.w	a0,a0
   11912:	6105                	addi	sp,sp,32
   11914:	8082                	ret

0000000000011916 <printf>:
   11916:	711d                	addi	sp,sp,-96
   11918:	f42e                	sd	a1,40(sp)
   1191a:	f832                	sd	a2,48(sp)
   1191c:	85aa                	mv	a1,a0
   1191e:	1030                	addi	a2,sp,40
   11920:	00006517          	auipc	a0,0x6
   11924:	6e050513          	addi	a0,a0,1760 # 18000 <__stdout_FILE>
   11928:	ec06                	sd	ra,24(sp)
   1192a:	fc36                	sd	a3,56(sp)
   1192c:	e0ba                	sd	a4,64(sp)
   1192e:	e4be                	sd	a5,72(sp)
   11930:	e8c2                	sd	a6,80(sp)
   11932:	ecc6                	sd	a7,88(sp)
   11934:	e432                	sd	a2,8(sp)
   11936:	438010ef          	jal	ra,12d6e <vfprintf>
   1193a:	60e2                	ld	ra,24(sp)
   1193c:	6125                	addi	sp,sp,96
   1193e:	8082                	ret

0000000000011940 <pop_arg>:
   11940:	35dd                	addiw	a1,a1,-9
   11942:	0005871b          	sext.w	a4,a1
   11946:	47c5                	li	a5,17
   11948:	0ae7e263          	bltu	a5,a4,119ec <pop_arg+0xac>
   1194c:	02059793          	slli	a5,a1,0x20
   11950:	01e7d593          	srli	a1,a5,0x1e
   11954:	00004797          	auipc	a5,0x4
   11958:	40078793          	addi	a5,a5,1024 # 15d54 <small_cnt_tab+0x1c>
   1195c:	95be                	add	a1,a1,a5
   1195e:	4198                	lw	a4,0(a1)
   11960:	1141                	addi	sp,sp,-16
   11962:	e022                	sd	s0,0(sp)
   11964:	973e                	add	a4,a4,a5
   11966:	e406                	sd	ra,8(sp)
   11968:	621c                	ld	a5,0(a2)
   1196a:	842a                	mv	s0,a0
   1196c:	8702                	jr	a4
   1196e:	00878713          	addi	a4,a5,8
   11972:	439c                	lw	a5,0(a5)
   11974:	e218                	sd	a4,0(a2)
   11976:	e01c                	sd	a5,0(s0)
   11978:	60a2                	ld	ra,8(sp)
   1197a:	6402                	ld	s0,0(sp)
   1197c:	0141                	addi	sp,sp,16
   1197e:	8082                	ret
   11980:	00878713          	addi	a4,a5,8
   11984:	e218                	sd	a4,0(a2)
   11986:	0007e783          	lwu	a5,0(a5)
   1198a:	b7f5                	j	11976 <pop_arg+0x36>
   1198c:	00878713          	addi	a4,a5,8
   11990:	e218                	sd	a4,0(a2)
   11992:	00079783          	lh	a5,0(a5)
   11996:	b7c5                	j	11976 <pop_arg+0x36>
   11998:	00878713          	addi	a4,a5,8
   1199c:	e218                	sd	a4,0(a2)
   1199e:	0007d783          	lhu	a5,0(a5)
   119a2:	bfd1                	j	11976 <pop_arg+0x36>
   119a4:	00878713          	addi	a4,a5,8
   119a8:	e218                	sd	a4,0(a2)
   119aa:	00078783          	lb	a5,0(a5)
   119ae:	b7e1                	j	11976 <pop_arg+0x36>
   119b0:	00878713          	addi	a4,a5,8
   119b4:	e218                	sd	a4,0(a2)
   119b6:	0007c783          	lbu	a5,0(a5)
   119ba:	bf75                	j	11976 <pop_arg+0x36>
   119bc:	00878713          	addi	a4,a5,8
   119c0:	e218                	sd	a4,0(a2)
   119c2:	639c                	ld	a5,0(a5)
   119c4:	bf4d                	j	11976 <pop_arg+0x36>
   119c6:	2388                	fld	fa0,0(a5)
   119c8:	00878713          	addi	a4,a5,8
   119cc:	e218                	sd	a4,0(a2)
   119ce:	174040ef          	jal	ra,15b42 <__extenddftf2>
   119d2:	e008                	sd	a0,0(s0)
   119d4:	e40c                	sd	a1,8(s0)
   119d6:	b74d                	j	11978 <pop_arg+0x38>
   119d8:	07bd                	addi	a5,a5,15
   119da:	9bc1                	andi	a5,a5,-16
   119dc:	01078713          	addi	a4,a5,16
   119e0:	e218                	sd	a4,0(a2)
   119e2:	6398                	ld	a4,0(a5)
   119e4:	679c                	ld	a5,8(a5)
   119e6:	e118                	sd	a4,0(a0)
   119e8:	e51c                	sd	a5,8(a0)
   119ea:	b779                	j	11978 <pop_arg+0x38>
   119ec:	8082                	ret

00000000000119ee <fmt_u>:
   119ee:	87aa                	mv	a5,a0
   119f0:	46a9                	li	a3,10
   119f2:	852e                	mv	a0,a1
   119f4:	e391                	bnez	a5,119f8 <fmt_u+0xa>
   119f6:	8082                	ret
   119f8:	02d7f733          	remu	a4,a5,a3
   119fc:	157d                	addi	a0,a0,-1
   119fe:	0307071b          	addiw	a4,a4,48
   11a02:	02d7d7b3          	divu	a5,a5,a3
   11a06:	00e50023          	sb	a4,0(a0)
   11a0a:	b7ed                	j	119f4 <fmt_u+0x6>

0000000000011a0c <getint>:
   11a0c:	0cccd637          	lui	a2,0xcccd
   11a10:	800005b7          	lui	a1,0x80000
   11a14:	86aa                	mv	a3,a0
   11a16:	4325                	li	t1,9
   11a18:	4501                	li	a0,0
   11a1a:	ccc60613          	addi	a2,a2,-820 # ccccccc <__BSS_END__+0xccb4114>
   11a1e:	5e59                	li	t3,-10
   11a20:	fff5c593          	not	a1,a1
   11a24:	6298                	ld	a4,0(a3)
   11a26:	00074783          	lbu	a5,0(a4)
   11a2a:	fd07881b          	addiw	a6,a5,-48
   11a2e:	87c2                	mv	a5,a6
   11a30:	01037363          	bgeu	t1,a6,11a36 <getint+0x2a>
   11a34:	8082                	ret
   11a36:	00a66e63          	bltu	a2,a0,11a52 <getint+0x46>
   11a3a:	02ae08bb          	mulw	a7,t3,a0
   11a3e:	557d                	li	a0,-1
   11a40:	00b88ebb          	addw	t4,a7,a1
   11a44:	010ec463          	blt	t4,a6,11a4c <getint+0x40>
   11a48:	4117853b          	subw	a0,a5,a7
   11a4c:	0705                	addi	a4,a4,1
   11a4e:	e298                	sd	a4,0(a3)
   11a50:	bfd1                	j	11a24 <getint+0x18>
   11a52:	557d                	li	a0,-1
   11a54:	bfe5                	j	11a4c <getint+0x40>

0000000000011a56 <out>:
   11a56:	87aa                	mv	a5,a0
   11a58:	4398                	lw	a4,0(a5)
   11a5a:	852e                	mv	a0,a1
   11a5c:	85b2                	mv	a1,a2
   11a5e:	02077713          	andi	a4,a4,32
   11a62:	e701                	bnez	a4,11a6a <out+0x14>
   11a64:	863e                	mv	a2,a5
   11a66:	7670106f          	j	139cc <__fwritex>
   11a6a:	8082                	ret

0000000000011a6c <pad>:
   11a6c:	67c9                	lui	a5,0x12
   11a6e:	8f7d                	and	a4,a4,a5
   11a70:	eb35                	bnez	a4,11ae4 <pad+0x78>
   11a72:	06c6d963          	bge	a3,a2,11ae4 <pad+0x78>
   11a76:	7169                	addi	sp,sp,-304
   11a78:	f222                	sd	s0,288(sp)
   11a7a:	ee26                	sd	s1,280(sp)
   11a7c:	ea4a                	sd	s2,272(sp)
   11a7e:	40d604bb          	subw	s1,a2,a3
   11a82:	f606                	sd	ra,296(sp)
   11a84:	e64e                	sd	s3,264(sp)
   11a86:	e252                	sd	s4,256(sp)
   11a88:	10000793          	li	a5,256
   11a8c:	892a                	mv	s2,a0
   11a8e:	8426                	mv	s0,s1
   11a90:	0004861b          	sext.w	a2,s1
   11a94:	0097d463          	bge	a5,s1,11a9c <pad+0x30>
   11a98:	10000613          	li	a2,256
   11a9c:	898a                	mv	s3,sp
   11a9e:	854e                	mv	a0,s3
   11aa0:	029010ef          	jal	ra,132c8 <memset>
   11aa4:	0ff00a13          	li	s4,255
   11aa8:	029a4563          	blt	s4,s1,11ad2 <pad+0x66>
   11aac:	0084561b          	srliw	a2,s0,0x8
   11ab0:	f0000793          	li	a5,-256
   11ab4:	02f6063b          	mulw	a2,a2,a5
   11ab8:	85ce                	mv	a1,s3
   11aba:	854a                	mv	a0,s2
   11abc:	9e21                	addw	a2,a2,s0
   11abe:	f99ff0ef          	jal	ra,11a56 <out>
   11ac2:	70b2                	ld	ra,296(sp)
   11ac4:	7412                	ld	s0,288(sp)
   11ac6:	64f2                	ld	s1,280(sp)
   11ac8:	6952                	ld	s2,272(sp)
   11aca:	69b2                	ld	s3,264(sp)
   11acc:	6a12                	ld	s4,256(sp)
   11ace:	6155                	addi	sp,sp,304
   11ad0:	8082                	ret
   11ad2:	10000613          	li	a2,256
   11ad6:	85ce                	mv	a1,s3
   11ad8:	854a                	mv	a0,s2
   11ada:	f7dff0ef          	jal	ra,11a56 <out>
   11ade:	f004849b          	addiw	s1,s1,-256
   11ae2:	b7d9                	j	11aa8 <pad+0x3c>
   11ae4:	8082                	ret

0000000000011ae6 <fmt_fp>:
   11ae6:	7119                	addi	sp,sp,-128
   11ae8:	72f9                	lui	t0,0xffffe
   11aea:	f8a2                	sd	s0,112(sp)
   11aec:	2c028293          	addi	t0,t0,704 # ffffffffffffe2c0 <__BSS_END__+0xfffffffffffe5708>
   11af0:	843a                	mv	s0,a4
   11af2:	6709                	lui	a4,0x2
   11af4:	f4a6                	sd	s1,104(sp)
   11af6:	f0ca                	sd	s2,96(sp)
   11af8:	ecce                	sd	s3,88(sp)
   11afa:	e0da                	sd	s6,64(sp)
   11afc:	f862                	sd	s8,48(sp)
   11afe:	f466                	sd	s9,40(sp)
   11b00:	fc86                	sd	ra,120(sp)
   11b02:	e8d2                	sd	s4,80(sp)
   11b04:	e4d6                	sd	s5,72(sp)
   11b06:	fc5e                	sd	s7,56(sp)
   11b08:	f06a                	sd	s10,32(sp)
   11b0a:	ec6e                	sd	s11,24(sp)
   11b0c:	89be                	mv	s3,a5
   11b0e:	9116                	add	sp,sp,t0
   11b10:	77f9                	lui	a5,0xffffe
   11b12:	d1070713          	addi	a4,a4,-752 # 1d10 <exit-0xe410>
   11b16:	973e                	add	a4,a4,a5
   11b18:	009c                	addi	a5,sp,64
   11b1a:	84aa                	mv	s1,a0
   11b1c:	8cae                	mv	s9,a1
   11b1e:	97ba                	add	a5,a5,a4
   11b20:	852e                	mv	a0,a1
   11b22:	85b2                	mv	a1,a2
   11b24:	8c32                	mv	s8,a2
   11b26:	8936                	mv	s2,a3
   11b28:	8b42                	mv	s6,a6
   11b2a:	2e07ae23          	sw	zero,764(a5) # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe5744>
   11b2e:	46d010ef          	jal	ra,1379a <__signbitl>
   11b32:	c961                	beqz	a0,11c02 <fmt_fp+0x11c>
   11b34:	57fd                	li	a5,-1
   11b36:	17fe                	slli	a5,a5,0x3f
   11b38:	00fc4c33          	xor	s8,s8,a5
   11b3c:	4a05                	li	s4,1
   11b3e:	00004a97          	auipc	s5,0x4
   11b42:	262a8a93          	addi	s5,s5,610 # 15da0 <small_cnt_tab+0x68>
   11b46:	8566                	mv	a0,s9
   11b48:	85e2                	mv	a1,s8
   11b4a:	427010ef          	jal	ra,13770 <__fpclassifyl>
   11b4e:	4785                	li	a5,1
   11b50:	0ea7c363          	blt	a5,a0,11c36 <fmt_fp+0x150>
   11b54:	020b7b13          	andi	s6,s6,32
   11b58:	00004b97          	auipc	s7,0x4
   11b5c:	260b8b93          	addi	s7,s7,608 # 15db8 <small_cnt_tab+0x80>
   11b60:	000b1663          	bnez	s6,11b6c <fmt_fp+0x86>
   11b64:	00004b97          	auipc	s7,0x4
   11b68:	25cb8b93          	addi	s7,s7,604 # 15dc0 <small_cnt_tab+0x88>
   11b6c:	8666                	mv	a2,s9
   11b6e:	86e2                	mv	a3,s8
   11b70:	8566                	mv	a0,s9
   11b72:	85e2                	mv	a1,s8
   11b74:	44b020ef          	jal	ra,147be <__eqtf2>
   11b78:	c919                	beqz	a0,11b8e <fmt_fp+0xa8>
   11b7a:	00004b97          	auipc	s7,0x4
   11b7e:	256b8b93          	addi	s7,s7,598 # 15dd0 <small_cnt_tab+0x98>
   11b82:	000b1663          	bnez	s6,11b8e <fmt_fp+0xa8>
   11b86:	00004b97          	auipc	s7,0x4
   11b8a:	242b8b93          	addi	s7,s7,578 # 15dc8 <small_cnt_tab+0x90>
   11b8e:	7741                	lui	a4,0xffff0
   11b90:	003a0b1b          	addiw	s6,s4,3
   11b94:	177d                	addi	a4,a4,-1
   11b96:	00e9f733          	and	a4,s3,a4
   11b9a:	86da                	mv	a3,s6
   11b9c:	864a                	mv	a2,s2
   11b9e:	02000593          	li	a1,32
   11ba2:	8526                	mv	a0,s1
   11ba4:	ec9ff0ef          	jal	ra,11a6c <pad>
   11ba8:	8652                	mv	a2,s4
   11baa:	85d6                	mv	a1,s5
   11bac:	8526                	mv	a0,s1
   11bae:	ea9ff0ef          	jal	ra,11a56 <out>
   11bb2:	460d                	li	a2,3
   11bb4:	85de                	mv	a1,s7
   11bb6:	8526                	mv	a0,s1
   11bb8:	e9fff0ef          	jal	ra,11a56 <out>
   11bbc:	6709                	lui	a4,0x2
   11bbe:	00e9c733          	xor	a4,s3,a4
   11bc2:	86da                	mv	a3,s6
   11bc4:	864a                	mv	a2,s2
   11bc6:	02000593          	li	a1,32
   11bca:	8526                	mv	a0,s1
   11bcc:	845a                	mv	s0,s6
   11bce:	e9fff0ef          	jal	ra,11a6c <pad>
   11bd2:	012b5363          	bge	s6,s2,11bd8 <fmt_fp+0xf2>
   11bd6:	844a                	mv	s0,s2
   11bd8:	0004051b          	sext.w	a0,s0
   11bdc:	6289                	lui	t0,0x2
   11bde:	d4028293          	addi	t0,t0,-704 # 1d40 <exit-0xe3e0>
   11be2:	9116                	add	sp,sp,t0
   11be4:	70e6                	ld	ra,120(sp)
   11be6:	7446                	ld	s0,112(sp)
   11be8:	74a6                	ld	s1,104(sp)
   11bea:	7906                	ld	s2,96(sp)
   11bec:	69e6                	ld	s3,88(sp)
   11bee:	6a46                	ld	s4,80(sp)
   11bf0:	6aa6                	ld	s5,72(sp)
   11bf2:	6b06                	ld	s6,64(sp)
   11bf4:	7be2                	ld	s7,56(sp)
   11bf6:	7c42                	ld	s8,48(sp)
   11bf8:	7ca2                	ld	s9,40(sp)
   11bfa:	7d02                	ld	s10,32(sp)
   11bfc:	6de2                	ld	s11,24(sp)
   11bfe:	6109                	addi	sp,sp,128
   11c00:	8082                	ret
   11c02:	00b9d713          	srli	a4,s3,0xb
   11c06:	8b05                	andi	a4,a4,1
   11c08:	0009879b          	sext.w	a5,s3
   11c0c:	eb09                	bnez	a4,11c1e <fmt_fp+0x138>
   11c0e:	8b85                	andi	a5,a5,1
   11c10:	ef89                	bnez	a5,11c2a <fmt_fp+0x144>
   11c12:	8a2a                	mv	s4,a0
   11c14:	00004a97          	auipc	s5,0x4
   11c18:	18da8a93          	addi	s5,s5,397 # 15da1 <small_cnt_tab+0x69>
   11c1c:	b72d                	j	11b46 <fmt_fp+0x60>
   11c1e:	4a05                	li	s4,1
   11c20:	00004a97          	auipc	s5,0x4
   11c24:	183a8a93          	addi	s5,s5,387 # 15da3 <small_cnt_tab+0x6b>
   11c28:	bf39                	j	11b46 <fmt_fp+0x60>
   11c2a:	4a05                	li	s4,1
   11c2c:	00004a97          	auipc	s5,0x4
   11c30:	17aa8a93          	addi	s5,s5,378 # 15da6 <small_cnt_tab+0x6e>
   11c34:	bf09                	j	11b46 <fmt_fp+0x60>
   11c36:	7d79                	lui	s10,0xffffe
   11c38:	6b89                	lui	s7,0x2
   11c3a:	2fcd0613          	addi	a2,s10,764 # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe5744>
   11c3e:	d10b8793          	addi	a5,s7,-752 # 1d10 <exit-0xe410>
   11c42:	97b2                	add	a5,a5,a2
   11c44:	0098                	addi	a4,sp,64
   11c46:	00e78633          	add	a2,a5,a4
   11c4a:	8566                	mv	a0,s9
   11c4c:	85e2                	mv	a1,s8
   11c4e:	353010ef          	jal	ra,137a0 <frexpl>
   11c52:	862a                	mv	a2,a0
   11c54:	86ae                	mv	a3,a1
   11c56:	14c020ef          	jal	ra,13da2 <__addtf3>
   11c5a:	4601                	li	a2,0
   11c5c:	4681                	li	a3,0
   11c5e:	8caa                	mv	s9,a0
   11c60:	8c2e                	mv	s8,a1
   11c62:	e82a                	sd	a0,16(sp)
   11c64:	e02e                	sd	a1,0(sp)
   11c66:	359020ef          	jal	ra,147be <__eqtf2>
   11c6a:	87e2                	mv	a5,s8
   11c6c:	8766                	mv	a4,s9
   11c6e:	cd01                	beqz	a0,11c86 <fmt_fp+0x1a0>
   11c70:	d10b8693          	addi	a3,s7,-752
   11c74:	96ea                	add	a3,a3,s10
   11c76:	0090                	addi	a2,sp,64
   11c78:	00c68d33          	add	s10,a3,a2
   11c7c:	2fcd2683          	lw	a3,764(s10)
   11c80:	36fd                	addiw	a3,a3,-1
   11c82:	2edd2e23          	sw	a3,764(s10)
   11c86:	020b6693          	ori	a3,s6,32
   11c8a:	e036                	sd	a3,0(sp)
   11c8c:	020b6613          	ori	a2,s6,32
   11c90:	06100693          	li	a3,97
   11c94:	2cd61263          	bne	a2,a3,11f58 <fmt_fp+0x472>
   11c98:	020b7693          	andi	a3,s6,32
   11c9c:	e836                	sd	a3,16(sp)
   11c9e:	c291                	beqz	a3,11ca2 <fmt_fp+0x1bc>
   11ca0:	0aa5                	addi	s5,s5,9
   11ca2:	0004069b          	sext.w	a3,s0
   11ca6:	002a0d1b          	addiw	s10,s4,2
   11caa:	e436                	sd	a3,8(sp)
   11cac:	46e9                	li	a3,26
   11cae:	8a6a                	mv	s4,s10
   11cb0:	00004d97          	auipc	s11,0x4
   11cb4:	250d8d93          	addi	s11,s11,592 # 15f00 <small_cnt_tab+0x1c8>
   11cb8:	0486e463          	bltu	a3,s0,11d00 <fmt_fp+0x21a>
   11cbc:	000dbc83          	ld	s9,0(s11)
   11cc0:	008dbc03          	ld	s8,8(s11)
   11cc4:	4bed                	li	s7,27
   11cc6:	408b8bbb          	subw	s7,s7,s0
   11cca:	587d                	li	a6,-1
   11ccc:	3bfd                	addiw	s7,s7,-1
   11cce:	190b9563          	bne	s7,a6,11e58 <fmt_fp+0x372>
   11cd2:	000ac603          	lbu	a2,0(s5)
   11cd6:	02d00693          	li	a3,45
   11cda:	18d61e63          	bne	a2,a3,11e76 <fmt_fp+0x390>
   11cde:	1bfe                	slli	s7,s7,0x3f
   11ce0:	8666                	mv	a2,s9
   11ce2:	86e2                	mv	a3,s8
   11ce4:	853a                	mv	a0,a4
   11ce6:	0177c5b3          	xor	a1,a5,s7
   11cea:	294030ef          	jal	ra,14f7e <__subtf3>
   11cee:	862a                	mv	a2,a0
   11cf0:	86ae                	mv	a3,a1
   11cf2:	8566                	mv	a0,s9
   11cf4:	85e2                	mv	a1,s8
   11cf6:	0ac020ef          	jal	ra,13da2 <__addtf3>
   11cfa:	8caa                	mv	s9,a0
   11cfc:	0175cc33          	xor	s8,a1,s7
   11d00:	7bf9                	lui	s7,0xffffe
   11d02:	6689                	lui	a3,0x2
   11d04:	300b8793          	addi	a5,s7,768 # ffffffffffffe300 <__BSS_END__+0xfffffffffffe5748>
   11d08:	d1068713          	addi	a4,a3,-752 # 1d10 <exit-0xe410>
   11d0c:	973e                	add	a4,a4,a5
   11d0e:	009c                	addi	a5,sp,64
   11d10:	97ba                	add	a5,a5,a4
   11d12:	00c78593          	addi	a1,a5,12
   11d16:	ec3e                	sd	a5,24(sp)
   11d18:	d1068793          	addi	a5,a3,-752
   11d1c:	97de                	add	a5,a5,s7
   11d1e:	0098                	addi	a4,sp,64
   11d20:	00e78bb3          	add	s7,a5,a4
   11d24:	2fcba703          	lw	a4,764(s7)
   11d28:	e02e                	sd	a1,0(sp)
   11d2a:	41f7551b          	sraiw	a0,a4,0x1f
   11d2e:	8f29                	xor	a4,a4,a0
   11d30:	40a7053b          	subw	a0,a4,a0
   11d34:	cbbff0ef          	jal	ra,119ee <fmt_u>
   11d38:	6582                	ld	a1,0(sp)
   11d3a:	67e2                	ld	a5,24(sp)
   11d3c:	00b51863          	bne	a0,a1,11d4c <fmt_fp+0x266>
   11d40:	03000713          	li	a4,48
   11d44:	30eb85a3          	sb	a4,779(s7)
   11d48:	00b78513          	addi	a0,a5,11
   11d4c:	6709                	lui	a4,0x2
   11d4e:	77f9                	lui	a5,0xffffe
   11d50:	d1070713          	addi	a4,a4,-752 # 1d10 <exit-0xe410>
   11d54:	973e                	add	a4,a4,a5
   11d56:	009c                	addi	a5,sp,64
   11d58:	97ba                	add	a5,a5,a4
   11d5a:	2fc7a703          	lw	a4,764(a5) # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe5744>
   11d5e:	02d00793          	li	a5,45
   11d62:	00074463          	bltz	a4,11d6a <fmt_fp+0x284>
   11d66:	02b00793          	li	a5,43
   11d6a:	fef50fa3          	sb	a5,-1(a0)
   11d6e:	ffe50793          	addi	a5,a0,-2
   11d72:	e03e                	sd	a5,0(sp)
   11d74:	6709                	lui	a4,0x2
   11d76:	77f9                	lui	a5,0xffffe
   11d78:	31078793          	addi	a5,a5,784 # ffffffffffffe310 <__BSS_END__+0xfffffffffffe5758>
   11d7c:	d1070713          	addi	a4,a4,-752 # 1d10 <exit-0xe410>
   11d80:	973e                	add	a4,a4,a5
   11d82:	009c                	addi	a5,sp,64
   11d84:	00f70bb3          	add	s7,a4,a5
   11d88:	000db783          	ld	a5,0(s11)
   11d8c:	2b3d                	addiw	s6,s6,15
   11d8e:	ff650f23          	sb	s6,-2(a0)
   11d92:	f03e                	sd	a5,32(sp)
   11d94:	008db783          	ld	a5,8(s11)
   11d98:	ec5e                	sd	s7,24(sp)
   11d9a:	0089fd93          	andi	s11,s3,8
   11d9e:	f43e                	sd	a5,40(sp)
   11da0:	85e2                	mv	a1,s8
   11da2:	8566                	mv	a0,s9
   11da4:	3d9030ef          	jal	ra,1597c <__fixtfsi>
   11da8:	2501                	sext.w	a0,a0
   11daa:	00004797          	auipc	a5,0x4
   11dae:	3a678793          	addi	a5,a5,934 # 16150 <xdigits>
   11db2:	00a78733          	add	a4,a5,a0
   11db6:	00074703          	lbu	a4,0(a4)
   11dba:	67c2                	ld	a5,16(sp)
   11dbc:	001b8b13          	addi	s6,s7,1
   11dc0:	8f5d                	or	a4,a4,a5
   11dc2:	00eb8023          	sb	a4,0(s7)
   11dc6:	4cd030ef          	jal	ra,15a92 <__floatsitf>
   11dca:	862a                	mv	a2,a0
   11dcc:	86ae                	mv	a3,a1
   11dce:	8566                	mv	a0,s9
   11dd0:	85e2                	mv	a1,s8
   11dd2:	1ac030ef          	jal	ra,14f7e <__subtf3>
   11dd6:	76a2                	ld	a3,40(sp)
   11dd8:	7602                	ld	a2,32(sp)
   11dda:	273020ef          	jal	ra,1484c <__multf3>
   11dde:	67e2                	ld	a5,24(sp)
   11de0:	882a                	mv	a6,a0
   11de2:	872e                	mv	a4,a1
   11de4:	40fb06b3          	sub	a3,s6,a5
   11de8:	4785                	li	a5,1
   11dea:	8caa                	mv	s9,a0
   11dec:	8c2e                	mv	s8,a1
   11dee:	02f69563          	bne	a3,a5,11e18 <fmt_fp+0x332>
   11df2:	4601                	li	a2,0
   11df4:	4681                	li	a3,0
   11df6:	fc2e                	sd	a1,56(sp)
   11df8:	f82a                	sd	a0,48(sp)
   11dfa:	1c5020ef          	jal	ra,147be <__eqtf2>
   11dfe:	8866                	mv	a6,s9
   11e00:	8762                	mv	a4,s8
   11e02:	e509                	bnez	a0,11e0c <fmt_fp+0x326>
   11e04:	00804463          	bgtz	s0,11e0c <fmt_fp+0x326>
   11e08:	000d8f63          	beqz	s11,11e26 <fmt_fp+0x340>
   11e0c:	02e00793          	li	a5,46
   11e10:	002b8b13          	addi	s6,s7,2
   11e14:	00fb80a3          	sb	a5,1(s7)
   11e18:	4601                	li	a2,0
   11e1a:	4681                	li	a3,0
   11e1c:	8542                	mv	a0,a6
   11e1e:	85ba                	mv	a1,a4
   11e20:	19f020ef          	jal	ra,147be <__eqtf2>
   11e24:	e535                	bnez	a0,11e90 <fmt_fp+0x3aa>
   11e26:	6789                	lui	a5,0x2
   11e28:	7779                	lui	a4,0xffffe
   11e2a:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   11e2e:	97ba                	add	a5,a5,a4
   11e30:	0094                	addi	a3,sp,64
   11e32:	00d78c33          	add	s8,a5,a3
   11e36:	6782                	ld	a5,0(sp)
   11e38:	30cc0c13          	addi	s8,s8,780
   11e3c:	40fc0c33          	sub	s8,s8,a5
   11e40:	800007b7          	lui	a5,0x80000
   11e44:	ffd7c793          	xori	a5,a5,-3
   11e48:	418787b3          	sub	a5,a5,s8
   11e4c:	41a787b3          	sub	a5,a5,s10
   11e50:	0487d263          	bge	a5,s0,11e94 <fmt_fp+0x3ae>
   11e54:	557d                	li	a0,-1
   11e56:	b359                	j	11bdc <fmt_fp+0xf6>
   11e58:	000db603          	ld	a2,0(s11)
   11e5c:	008db683          	ld	a3,8(s11)
   11e60:	8566                	mv	a0,s9
   11e62:	85e2                	mv	a1,s8
   11e64:	ec3e                	sd	a5,24(sp)
   11e66:	e03a                	sd	a4,0(sp)
   11e68:	1e5020ef          	jal	ra,1484c <__multf3>
   11e6c:	67e2                	ld	a5,24(sp)
   11e6e:	6702                	ld	a4,0(sp)
   11e70:	8caa                	mv	s9,a0
   11e72:	8c2e                	mv	s8,a1
   11e74:	bd99                	j	11cca <fmt_fp+0x1e4>
   11e76:	863a                	mv	a2,a4
   11e78:	86be                	mv	a3,a5
   11e7a:	8566                	mv	a0,s9
   11e7c:	85e2                	mv	a1,s8
   11e7e:	725010ef          	jal	ra,13da2 <__addtf3>
   11e82:	8666                	mv	a2,s9
   11e84:	86e2                	mv	a3,s8
   11e86:	0f8030ef          	jal	ra,14f7e <__subtf3>
   11e8a:	8caa                	mv	s9,a0
   11e8c:	8c2e                	mv	s8,a1
   11e8e:	bd8d                	j	11d00 <fmt_fp+0x21a>
   11e90:	8bda                	mv	s7,s6
   11e92:	b739                	j	11da0 <fmt_fp+0x2ba>
   11e94:	6789                	lui	a5,0x2
   11e96:	31070713          	addi	a4,a4,784 # ffffffffffffe310 <__BSS_END__+0xfffffffffffe5758>
   11e9a:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   11e9e:	97ba                	add	a5,a5,a4
   11ea0:	0098                	addi	a4,sp,64
   11ea2:	973e                	add	a4,a4,a5
   11ea4:	40eb0b33          	sub	s6,s6,a4
   11ea8:	000c079b          	sext.w	a5,s8
   11eac:	016c0dbb          	addw	s11,s8,s6
   11eb0:	c04d                	beqz	s0,11f52 <fmt_fp+0x46c>
   11eb2:	fffb0713          	addi	a4,s6,-1
   11eb6:	08e44e63          	blt	s0,a4,11f52 <fmt_fp+0x46c>
   11eba:	6722                	ld	a4,8(sp)
   11ebc:	0027041b          	addiw	s0,a4,2
   11ec0:	9c3d                	addw	s0,s0,a5
   11ec2:	01440cbb          	addw	s9,s0,s4
   11ec6:	874e                	mv	a4,s3
   11ec8:	86e6                	mv	a3,s9
   11eca:	864a                	mv	a2,s2
   11ecc:	02000593          	li	a1,32
   11ed0:	8526                	mv	a0,s1
   11ed2:	b9bff0ef          	jal	ra,11a6c <pad>
   11ed6:	85d6                	mv	a1,s5
   11ed8:	866a                	mv	a2,s10
   11eda:	8526                	mv	a0,s1
   11edc:	b7bff0ef          	jal	ra,11a56 <out>
   11ee0:	6741                	lui	a4,0x10
   11ee2:	86e6                	mv	a3,s9
   11ee4:	00e9c733          	xor	a4,s3,a4
   11ee8:	864a                	mv	a2,s2
   11eea:	03000593          	li	a1,48
   11eee:	8526                	mv	a0,s1
   11ef0:	b7dff0ef          	jal	ra,11a6c <pad>
   11ef4:	75f9                	lui	a1,0xffffe
   11ef6:	6789                	lui	a5,0x2
   11ef8:	31058593          	addi	a1,a1,784 # ffffffffffffe310 <__BSS_END__+0xfffffffffffe5758>
   11efc:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   11f00:	97ae                	add	a5,a5,a1
   11f02:	0098                	addi	a4,sp,64
   11f04:	00e785b3          	add	a1,a5,a4
   11f08:	865a                	mv	a2,s6
   11f0a:	8526                	mv	a0,s1
   11f0c:	b4bff0ef          	jal	ra,11a56 <out>
   11f10:	4701                	li	a4,0
   11f12:	4681                	li	a3,0
   11f14:	41b4063b          	subw	a2,s0,s11
   11f18:	03000593          	li	a1,48
   11f1c:	8526                	mv	a0,s1
   11f1e:	b4fff0ef          	jal	ra,11a6c <pad>
   11f22:	6582                	ld	a1,0(sp)
   11f24:	8662                	mv	a2,s8
   11f26:	8526                	mv	a0,s1
   11f28:	b2fff0ef          	jal	ra,11a56 <out>
   11f2c:	00098a9b          	sext.w	s5,s3
   11f30:	6709                	lui	a4,0x2
   11f32:	00eac733          	xor	a4,s5,a4
   11f36:	86e6                	mv	a3,s9
   11f38:	864a                	mv	a2,s2
   11f3a:	02000593          	li	a1,32
   11f3e:	8526                	mv	a0,s1
   11f40:	8a66                	mv	s4,s9
   11f42:	b2bff0ef          	jal	ra,11a6c <pad>
   11f46:	012cd363          	bge	s9,s2,11f4c <fmt_fp+0x466>
   11f4a:	8a4a                	mv	s4,s2
   11f4c:	000a051b          	sext.w	a0,s4
   11f50:	b171                	j	11bdc <fmt_fp+0xf6>
   11f52:	000d841b          	sext.w	s0,s11
   11f56:	b7b5                	j	11ec2 <fmt_fp+0x3dc>
   11f58:	00045363          	bgez	s0,11f5e <fmt_fp+0x478>
   11f5c:	4419                	li	s0,6
   11f5e:	4601                	li	a2,0
   11f60:	4681                	li	a3,0
   11f62:	853a                	mv	a0,a4
   11f64:	85be                	mv	a1,a5
   11f66:	ec3a                	sd	a4,24(sp)
   11f68:	e83e                	sd	a5,16(sp)
   11f6a:	055020ef          	jal	ra,147be <__eqtf2>
   11f6e:	c91d                	beqz	a0,11fa4 <fmt_fp+0x4be>
   11f70:	6762                	ld	a4,24(sp)
   11f72:	67c2                	ld	a5,16(sp)
   11f74:	00004697          	auipc	a3,0x4
   11f78:	fec68693          	addi	a3,a3,-20 # 15f60 <small_cnt_tab+0x228>
   11f7c:	6290                	ld	a2,0(a3)
   11f7e:	6694                	ld	a3,8(a3)
   11f80:	853a                	mv	a0,a4
   11f82:	85be                	mv	a1,a5
   11f84:	0c9020ef          	jal	ra,1484c <__multf3>
   11f88:	6709                	lui	a4,0x2
   11f8a:	77f9                	lui	a5,0xffffe
   11f8c:	d1070713          	addi	a4,a4,-752 # 1d10 <exit-0xe410>
   11f90:	973e                	add	a4,a4,a5
   11f92:	009c                	addi	a5,sp,64
   11f94:	97ba                	add	a5,a5,a4
   11f96:	2fc7a703          	lw	a4,764(a5) # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe5744>
   11f9a:	8caa                	mv	s9,a0
   11f9c:	8c2e                	mv	s8,a1
   11f9e:	3711                	addiw	a4,a4,-28
   11fa0:	2ee7ae23          	sw	a4,764(a5)
   11fa4:	6689                	lui	a3,0x2
   11fa6:	d1068713          	addi	a4,a3,-752 # 1d10 <exit-0xe410>
   11faa:	77f9                	lui	a5,0xffffe
   11fac:	973e                	add	a4,a4,a5
   11fae:	0090                	addi	a2,sp,64
   11fb0:	9732                	add	a4,a4,a2
   11fb2:	2fc72303          	lw	t1,764(a4)
   11fb6:	8736                	mv	a4,a3
   11fb8:	b8868693          	addi	a3,a3,-1144
   11fbc:	002688b3          	add	a7,a3,sp
   11fc0:	00035963          	bgez	t1,11fd2 <fmt_fp+0x4ec>
   11fc4:	33878793          	addi	a5,a5,824 # ffffffffffffe338 <__BSS_END__+0xfffffffffffe5780>
   11fc8:	d1070713          	addi	a4,a4,-752
   11fcc:	973e                	add	a4,a4,a5
   11fce:	00c708b3          	add	a7,a4,a2
   11fd2:	00004717          	auipc	a4,0x4
   11fd6:	f9e70713          	addi	a4,a4,-98 # 15f70 <small_cnt_tab+0x238>
   11fda:	00073d83          	ld	s11,0(a4)
   11fde:	00873b83          	ld	s7,8(a4)
   11fe2:	8d46                	mv	s10,a7
   11fe4:	85e2                	mv	a1,s8
   11fe6:	8566                	mv	a0,s9
   11fe8:	ec46                	sd	a7,24(sp)
   11fea:	e81a                	sd	t1,16(sp)
   11fec:	22f030ef          	jal	ra,15a1a <__fixunstfsi>
   11ff0:	00ad2023          	sw	a0,0(s10)
   11ff4:	2501                	sext.w	a0,a0
   11ff6:	2ff030ef          	jal	ra,15af4 <__floatunsitf>
   11ffa:	862a                	mv	a2,a0
   11ffc:	86ae                	mv	a3,a1
   11ffe:	8566                	mv	a0,s9
   12000:	85e2                	mv	a1,s8
   12002:	77d020ef          	jal	ra,14f7e <__subtf3>
   12006:	866e                	mv	a2,s11
   12008:	86de                	mv	a3,s7
   1200a:	043020ef          	jal	ra,1484c <__multf3>
   1200e:	4601                	li	a2,0
   12010:	4681                	li	a3,0
   12012:	8caa                	mv	s9,a0
   12014:	8c2e                	mv	s8,a1
   12016:	7a8020ef          	jal	ra,147be <__eqtf2>
   1201a:	6342                	ld	t1,16(sp)
   1201c:	68e2                	ld	a7,24(sp)
   1201e:	0d11                	addi	s10,s10,4
   12020:	f171                	bnez	a0,11fe4 <fmt_fp+0x4fe>
   12022:	3b9ad537          	lui	a0,0x3b9ad
   12026:	8bc6                	mv	s7,a7
   12028:	4701                	li	a4,0
   1202a:	4e75                	li	t3,29
   1202c:	a0050513          	addi	a0,a0,-1536 # 3b9aca00 <__BSS_END__+0x3b993e48>
   12030:	14604263          	bgtz	t1,12174 <fmt_fp+0x68e>
   12034:	cb11                	beqz	a4,12048 <fmt_fp+0x562>
   12036:	6789                	lui	a5,0x2
   12038:	7779                	lui	a4,0xffffe
   1203a:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   1203e:	97ba                	add	a5,a5,a4
   12040:	0098                	addi	a4,sp,64
   12042:	973e                	add	a4,a4,a5
   12044:	2e672e23          	sw	t1,764(a4) # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe5744>
   12048:	46a5                	li	a3,9
   1204a:	02d4071b          	addiw	a4,s0,45
   1204e:	02d7573b          	divuw	a4,a4,a3
   12052:	6789                	lui	a5,0x2
   12054:	76f9                	lui	a3,0xffffe
   12056:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   1205a:	97b6                	add	a5,a5,a3
   1205c:	0094                	addi	a3,sp,64
   1205e:	96be                	add	a3,a3,a5
   12060:	3b9ade37          	lui	t3,0x3b9ad
   12064:	2fc6a603          	lw	a2,764(a3) # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe5744>
   12068:	5f5d                	li	t5,-9
   1206a:	4681                	li	a3,0
   1206c:	4f85                	li	t6,1
   1206e:	a00e0e1b          	addiw	t3,t3,-1536
   12072:	06600293          	li	t0,102
   12076:	2705                	addiw	a4,a4,1
   12078:	1702                	slli	a4,a4,0x20
   1207a:	9301                	srli	a4,a4,0x20
   1207c:	00271e93          	slli	t4,a4,0x2
   12080:	14064363          	bltz	a2,121c6 <fmt_fp+0x6e0>
   12084:	ca91                	beqz	a3,12098 <fmt_fp+0x5b2>
   12086:	6789                	lui	a5,0x2
   12088:	7779                	lui	a4,0xffffe
   1208a:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   1208e:	97ba                	add	a5,a5,a4
   12090:	0098                	addi	a4,sp,64
   12092:	973e                	add	a4,a4,a5
   12094:	2ec72e23          	sw	a2,764(a4) # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe5744>
   12098:	4301                	li	t1,0
   1209a:	01abfe63          	bgeu	s7,s10,120b6 <fmt_fp+0x5d0>
   1209e:	41788733          	sub	a4,a7,s7
   120a2:	000ba683          	lw	a3,0(s7)
   120a6:	8709                	srai	a4,a4,0x2
   120a8:	4325                	li	t1,9
   120aa:	02e3033b          	mulw	t1,t1,a4
   120ae:	4629                	li	a2,10
   120b0:	4729                	li	a4,10
   120b2:	16e6fc63          	bgeu	a3,a4,1222a <fmt_fp+0x744>
   120b6:	6782                	ld	a5,0(sp)
   120b8:	06700613          	li	a2,103
   120bc:	4701                	li	a4,0
   120be:	f9a78693          	addi	a3,a5,-102
   120c2:	00d036b3          	snez	a3,a3
   120c6:	026686bb          	mulw	a3,a3,t1
   120ca:	40d406bb          	subw	a3,s0,a3
   120ce:	00c79463          	bne	a5,a2,120d6 <fmt_fp+0x5f0>
   120d2:	00803733          	snez	a4,s0
   120d6:	40e6863b          	subw	a2,a3,a4
   120da:	411d0733          	sub	a4,s10,a7
   120de:	8709                	srai	a4,a4,0x2
   120e0:	177d                	addi	a4,a4,-1
   120e2:	45a5                	li	a1,9
   120e4:	02b70733          	mul	a4,a4,a1
   120e8:	1ae65b63          	bge	a2,a4,1229e <fmt_fp+0x7b8>
   120ec:	00024737          	lui	a4,0x24
   120f0:	9f31                	addw	a4,a4,a2
   120f2:	4625                	li	a2,9
   120f4:	02c74c3b          	divw	s8,a4,a2
   120f8:	76c1                	lui	a3,0xffff0
   120fa:	0691                	addi	a3,a3,4
   120fc:	45a9                	li	a1,10
   120fe:	02c7673b          	remw	a4,a4,a2
   12102:	0c0a                	slli	s8,s8,0x2
   12104:	9c36                	add	s8,s8,a3
   12106:	9c46                	add	s8,s8,a7
   12108:	46a9                	li	a3,10
   1210a:	4625                	li	a2,9
   1210c:	2705                	addiw	a4,a4,1
   1210e:	12c71263          	bne	a4,a2,12232 <fmt_fp+0x74c>
   12112:	000c2d83          	lw	s11,0(s8)
   12116:	00068e1b          	sext.w	t3,a3
   1211a:	02ddf63b          	remuw	a2,s11,a3
   1211e:	8532                	mv	a0,a2
   12120:	e609                	bnez	a2,1212a <fmt_fp+0x644>
   12122:	004c0713          	addi	a4,s8,4
   12126:	16ed0863          	beq	s10,a4,12296 <fmt_fp+0x7b0>
   1212a:	03cdd73b          	divuw	a4,s11,t3
   1212e:	8b05                	andi	a4,a4,1
   12130:	ef09                	bnez	a4,1214a <fmt_fp+0x664>
   12132:	3b9ad737          	lui	a4,0x3b9ad
   12136:	a0070713          	addi	a4,a4,-1536 # 3b9aca00 <__BSS_END__+0x3b993e48>
   1213a:	10e69063          	bne	a3,a4,1223a <fmt_fp+0x754>
   1213e:	0f8bfe63          	bgeu	s7,s8,1223a <fmt_fp+0x754>
   12142:	ffcc2703          	lw	a4,-4(s8)
   12146:	8b05                	andi	a4,a4,1
   12148:	cb6d                	beqz	a4,1223a <fmt_fp+0x754>
   1214a:	00004597          	auipc	a1,0x4
   1214e:	dc658593          	addi	a1,a1,-570 # 15f10 <small_cnt_tab+0x1d8>
   12152:	8685                	srai	a3,a3,0x1
   12154:	6198                	ld	a4,0(a1)
   12156:	0085bc83          	ld	s9,8(a1)
   1215a:	0ed66563          	bltu	a2,a3,12244 <fmt_fp+0x75e>
   1215e:	00c69663          	bne	a3,a2,1216a <fmt_fp+0x684>
   12162:	004c0693          	addi	a3,s8,4
   12166:	2add0f63          	beq	s10,a3,12424 <fmt_fp+0x93e>
   1216a:	00004697          	auipc	a3,0x4
   1216e:	de668693          	addi	a3,a3,-538 # 15f50 <small_cnt_tab+0x218>
   12172:	a8e9                	j	1224c <fmt_fp+0x766>
   12174:	0003061b          	sext.w	a2,t1
   12178:	006e5363          	bge	t3,t1,1217e <fmt_fp+0x698>
   1217c:	4675                	li	a2,29
   1217e:	ffcd0593          	addi	a1,s10,-4
   12182:	4681                	li	a3,0
   12184:	0175ff63          	bgeu	a1,s7,121a2 <fmt_fp+0x6bc>
   12188:	c681                	beqz	a3,12190 <fmt_fp+0x6aa>
   1218a:	fedbae23          	sw	a3,-4(s7)
   1218e:	1bf1                	addi	s7,s7,-4
   12190:	01abf563          	bgeu	s7,s10,1219a <fmt_fp+0x6b4>
   12194:	ffcd2703          	lw	a4,-4(s10)
   12198:	c70d                	beqz	a4,121c2 <fmt_fp+0x6dc>
   1219a:	40c3033b          	subw	t1,t1,a2
   1219e:	4705                	li	a4,1
   121a0:	bd41                	j	12030 <fmt_fp+0x54a>
   121a2:	0005e703          	lwu	a4,0(a1)
   121a6:	1682                	slli	a3,a3,0x20
   121a8:	9281                	srli	a3,a3,0x20
   121aa:	00c71733          	sll	a4,a4,a2
   121ae:	9736                	add	a4,a4,a3
   121b0:	02a776b3          	remu	a3,a4,a0
   121b4:	15f1                	addi	a1,a1,-4
   121b6:	02a75733          	divu	a4,a4,a0
   121ba:	c1d4                	sw	a3,4(a1)
   121bc:	0007069b          	sext.w	a3,a4
   121c0:	b7d1                	j	12184 <fmt_fp+0x69e>
   121c2:	1d71                	addi	s10,s10,-4
   121c4:	b7f1                	j	12190 <fmt_fp+0x6aa>
   121c6:	45a5                	li	a1,9
   121c8:	01e64463          	blt	a2,t5,121d0 <fmt_fp+0x6ea>
   121cc:	40c005bb          	negw	a1,a2
   121d0:	00bf93bb          	sllw	t2,t6,a1
   121d4:	33fd                	addiw	t2,t2,-1
   121d6:	40be5c3b          	sraw	s8,t3,a1
   121da:	86de                	mv	a3,s7
   121dc:	4501                	li	a0,0
   121de:	03a6e963          	bltu	a3,s10,12210 <fmt_fp+0x72a>
   121e2:	000ba683          	lw	a3,0(s7)
   121e6:	e291                	bnez	a3,121ea <fmt_fp+0x704>
   121e8:	0b91                	addi	s7,s7,4
   121ea:	c501                	beqz	a0,121f2 <fmt_fp+0x70c>
   121ec:	00ad2023          	sw	a0,0(s10)
   121f0:	0d11                	addi	s10,s10,4
   121f2:	6782                	ld	a5,0(sp)
   121f4:	86c6                	mv	a3,a7
   121f6:	00578363          	beq	a5,t0,121fc <fmt_fp+0x716>
   121fa:	86de                	mv	a3,s7
   121fc:	40dd0533          	sub	a0,s10,a3
   12200:	8509                	srai	a0,a0,0x2
   12202:	00a75463          	bge	a4,a0,1220a <fmt_fp+0x724>
   12206:	01d68d33          	add	s10,a3,t4
   1220a:	9e2d                	addw	a2,a2,a1
   1220c:	4685                	li	a3,1
   1220e:	bd8d                	j	12080 <fmt_fp+0x59a>
   12210:	0006a303          	lw	t1,0(a3)
   12214:	00b35cbb          	srlw	s9,t1,a1
   12218:	00ac853b          	addw	a0,s9,a0
   1221c:	00737333          	and	t1,t1,t2
   12220:	c288                	sw	a0,0(a3)
   12222:	0383053b          	mulw	a0,t1,s8
   12226:	0691                	addi	a3,a3,4
   12228:	bf5d                	j	121de <fmt_fp+0x6f8>
   1222a:	02e6073b          	mulw	a4,a2,a4
   1222e:	2305                	addiw	t1,t1,1
   12230:	b549                	j	120b2 <fmt_fp+0x5cc>
   12232:	02d586bb          	mulw	a3,a1,a3
   12236:	2705                	addiw	a4,a4,1
   12238:	bdd9                	j	1210e <fmt_fp+0x628>
   1223a:	00004597          	auipc	a1,0x4
   1223e:	ce658593          	addi	a1,a1,-794 # 15f20 <small_cnt_tab+0x1e8>
   12242:	bf01                	j	12152 <fmt_fp+0x66c>
   12244:	00004697          	auipc	a3,0x4
   12248:	cec68693          	addi	a3,a3,-788 # 15f30 <small_cnt_tab+0x1f8>
   1224c:	6290                	ld	a2,0(a3)
   1224e:	6694                	ld	a3,8(a3)
   12250:	000a0d63          	beqz	s4,1226a <fmt_fp+0x784>
   12254:	000ace83          	lbu	t4,0(s5)
   12258:	02d00593          	li	a1,45
   1225c:	00be9763          	bne	t4,a1,1226a <fmt_fp+0x784>
   12260:	55fd                	li	a1,-1
   12262:	15fe                	slli	a1,a1,0x3f
   12264:	00bcccb3          	xor	s9,s9,a1
   12268:	8ead                	xor	a3,a3,a1
   1226a:	40ad8dbb          	subw	s11,s11,a0
   1226e:	85e6                	mv	a1,s9
   12270:	853a                	mv	a0,a4
   12272:	f446                	sd	a7,40(sp)
   12274:	ec72                	sd	t3,24(sp)
   12276:	f01a                	sd	t1,32(sp)
   12278:	e83a                	sd	a4,16(sp)
   1227a:	329010ef          	jal	ra,13da2 <__addtf3>
   1227e:	6742                	ld	a4,16(sp)
   12280:	86e6                	mv	a3,s9
   12282:	863a                	mv	a2,a4
   12284:	53a020ef          	jal	ra,147be <__eqtf2>
   12288:	6e62                	ld	t3,24(sp)
   1228a:	78a2                	ld	a7,40(sp)
   1228c:	1a051163          	bnez	a0,1242e <fmt_fp+0x948>
   12290:	7302                	ld	t1,32(sp)
   12292:	01bc2023          	sw	s11,0(s8)
   12296:	0c11                	addi	s8,s8,4
   12298:	01ac7363          	bgeu	s8,s10,1229e <fmt_fp+0x7b8>
   1229c:	8d62                	mv	s10,s8
   1229e:	01abf663          	bgeu	s7,s10,122aa <fmt_fp+0x7c4>
   122a2:	ffcd2703          	lw	a4,-4(s10)
   122a6:	1c070e63          	beqz	a4,12482 <fmt_fp+0x99c>
   122aa:	6782                	ld	a5,0(sp)
   122ac:	06700713          	li	a4,103
   122b0:	04e79d63          	bne	a5,a4,1230a <fmt_fp+0x824>
   122b4:	e011                	bnez	s0,122b8 <fmt_fp+0x7d2>
   122b6:	4405                	li	s0,1
   122b8:	1c835763          	bge	t1,s0,12486 <fmt_fp+0x9a0>
   122bc:	5771                	li	a4,-4
   122be:	1ce34463          	blt	t1,a4,12486 <fmt_fp+0x9a0>
   122c2:	0013071b          	addiw	a4,t1,1
   122c6:	3b7d                	addiw	s6,s6,-1
   122c8:	9c19                	subw	s0,s0,a4
   122ca:	0089f713          	andi	a4,s3,8
   122ce:	ef15                	bnez	a4,1230a <fmt_fp+0x824>
   122d0:	46a5                	li	a3,9
   122d2:	01abf663          	bgeu	s7,s10,122de <fmt_fp+0x7f8>
   122d6:	ffcd2603          	lw	a2,-4(s10)
   122da:	1c061063          	bnez	a2,1249a <fmt_fp+0x9b4>
   122de:	411d0733          	sub	a4,s10,a7
   122e2:	8709                	srai	a4,a4,0x2
   122e4:	4625                	li	a2,9
   122e6:	177d                	addi	a4,a4,-1
   122e8:	02c70733          	mul	a4,a4,a2
   122ec:	06600593          	li	a1,102
   122f0:	020b6613          	ori	a2,s6,32
   122f4:	1ab61763          	bne	a2,a1,124a2 <fmt_fp+0x9bc>
   122f8:	8f15                	sub	a4,a4,a3
   122fa:	00075363          	bgez	a4,12300 <fmt_fp+0x81a>
   122fe:	4701                	li	a4,0
   12300:	00e45363          	bge	s0,a4,12306 <fmt_fp+0x820>
   12304:	8722                	mv	a4,s0
   12306:	0007041b          	sext.w	s0,a4
   1230a:	80000737          	lui	a4,0x80000
   1230e:	ffd74713          	xori	a4,a4,-3
   12312:	b48741e3          	blt	a4,s0,11e54 <fmt_fp+0x36e>
   12316:	0089fc93          	andi	s9,s3,8
   1231a:	01946c33          	or	s8,s0,s9
   1231e:	0009879b          	sext.w	a5,s3
   12322:	018036b3          	snez	a3,s8
   12326:	0014071b          	addiw	a4,s0,1
   1232a:	80000637          	lui	a2,0x80000
   1232e:	9f35                	addw	a4,a4,a3
   12330:	fff64613          	not	a2,a2
   12334:	e03e                	sd	a5,0(sp)
   12336:	020b6d93          	ori	s11,s6,32
   1233a:	06600593          	li	a1,102
   1233e:	9e19                	subw	a2,a2,a4
   12340:	16bd9363          	bne	s11,a1,124a6 <fmt_fp+0x9c0>
   12344:	b06648e3          	blt	a2,t1,11e54 <fmt_fp+0x36e>
   12348:	00605463          	blez	t1,12350 <fmt_fp+0x86a>
   1234c:	0067073b          	addw	a4,a4,t1
   12350:	800006b7          	lui	a3,0x80000
   12354:	1c0a1b63          	bnez	s4,1252a <fmt_fp+0xa44>
   12358:	fff6c693          	not	a3,a3
   1235c:	ec46                	sd	a7,24(sp)
   1235e:	2681                	sext.w	a3,a3
   12360:	aee6cae3          	blt	a3,a4,11e54 <fmt_fp+0x36e>
   12364:	01470b3b          	addw	s6,a4,s4
   12368:	86da                	mv	a3,s6
   1236a:	874e                	mv	a4,s3
   1236c:	864a                	mv	a2,s2
   1236e:	02000593          	li	a1,32
   12372:	8526                	mv	a0,s1
   12374:	c85a                	sw	s6,16(sp)
   12376:	ef6ff0ef          	jal	ra,11a6c <pad>
   1237a:	8652                	mv	a2,s4
   1237c:	85d6                	mv	a1,s5
   1237e:	8526                	mv	a0,s1
   12380:	ed6ff0ef          	jal	ra,11a56 <out>
   12384:	6782                	ld	a5,0(sp)
   12386:	6741                	lui	a4,0x10
   12388:	86da                	mv	a3,s6
   1238a:	8f3d                	xor	a4,a4,a5
   1238c:	864a                	mv	a2,s2
   1238e:	03000593          	li	a1,48
   12392:	8526                	mv	a0,s1
   12394:	ed8ff0ef          	jal	ra,11a6c <pad>
   12398:	06600713          	li	a4,102
   1239c:	68e2                	ld	a7,24(sp)
   1239e:	24ed9b63          	bne	s11,a4,125f4 <fmt_fp+0xb0e>
   123a2:	89c6                	mv	s3,a7
   123a4:	011bf363          	bgeu	s7,a7,123aa <fmt_fp+0x8c4>
   123a8:	89de                	mv	s3,s7
   123aa:	7a79                	lui	s4,0xffffe
   123ac:	6709                	lui	a4,0x2
   123ae:	310a0b93          	addi	s7,s4,784 # ffffffffffffe310 <__BSS_END__+0xfffffffffffe5758>
   123b2:	d1070793          	addi	a5,a4,-752 # 1d10 <exit-0xe410>
   123b6:	97de                	add	a5,a5,s7
   123b8:	0094                	addi	a3,sp,64
   123ba:	00d78bb3          	add	s7,a5,a3
   123be:	d1070793          	addi	a5,a4,-752
   123c2:	97d2                	add	a5,a5,s4
   123c4:	8cce                	mv	s9,s3
   123c6:	009b8d93          	addi	s11,s7,9
   123ca:	03000a93          	li	s5,48
   123ce:	00d78a33          	add	s4,a5,a3
   123d2:	1598ff63          	bgeu	a7,s9,12530 <fmt_fp+0xa4a>
   123d6:	00188693          	addi	a3,a7,1
   123da:	ffd98713          	addi	a4,s3,-3
   123de:	4601                	li	a2,0
   123e0:	00e6e763          	bltu	a3,a4,123ee <fmt_fp+0x908>
   123e4:	0891                	addi	a7,a7,4
   123e6:	413888b3          	sub	a7,a7,s3
   123ea:	ffc8f613          	andi	a2,a7,-4
   123ee:	99b2                	add	s3,s3,a2
   123f0:	200c0063          	beqz	s8,125f0 <fmt_fp+0xb0a>
   123f4:	4605                	li	a2,1
   123f6:	00004597          	auipc	a1,0x4
   123fa:	9e258593          	addi	a1,a1,-1566 # 15dd8 <small_cnt_tab+0xa0>
   123fe:	8526                	mv	a0,s1
   12400:	e56ff0ef          	jal	ra,11a56 <out>
   12404:	7a79                	lui	s4,0xffffe
   12406:	6789                	lui	a5,0x2
   12408:	310a0a13          	addi	s4,s4,784 # ffffffffffffe310 <__BSS_END__+0xfffffffffffe5758>
   1240c:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   12410:	97d2                	add	a5,a5,s4
   12412:	0098                	addi	a4,sp,64
   12414:	00e78a33          	add	s4,a5,a4
   12418:	009a0a93          	addi	s5,s4,9
   1241c:	03000b93          	li	s7,48
   12420:	4ca5                	li	s9,9
   12422:	a269                	j	125ac <fmt_fp+0xac6>
   12424:	00004697          	auipc	a3,0x4
   12428:	b1c68693          	addi	a3,a3,-1252 # 15f40 <small_cnt_tab+0x208>
   1242c:	b505                	j	1224c <fmt_fp+0x766>
   1242e:	01be0e3b          	addw	t3,t3,s11
   12432:	3b9ad737          	lui	a4,0x3b9ad
   12436:	01cc2023          	sw	t3,0(s8)
   1243a:	9ff70713          	addi	a4,a4,-1537 # 3b9ac9ff <__BSS_END__+0x3b993e47>
   1243e:	000c2683          	lw	a3,0(s8)
   12442:	02d76263          	bltu	a4,a3,12466 <fmt_fp+0x980>
   12446:	41788733          	sub	a4,a7,s7
   1244a:	000ba683          	lw	a3,0(s7)
   1244e:	8709                	srai	a4,a4,0x2
   12450:	4325                	li	t1,9
   12452:	02e3033b          	mulw	t1,t1,a4
   12456:	4629                	li	a2,10
   12458:	4729                	li	a4,10
   1245a:	e2e6eee3          	bltu	a3,a4,12296 <fmt_fp+0x7b0>
   1245e:	2305                	addiw	t1,t1,1
   12460:	02e6073b          	mulw	a4,a2,a4
   12464:	bfdd                	j	1245a <fmt_fp+0x974>
   12466:	1c71                	addi	s8,s8,-4
   12468:	000c2223          	sw	zero,4(s8)
   1246c:	017c7563          	bgeu	s8,s7,12476 <fmt_fp+0x990>
   12470:	fe0bae23          	sw	zero,-4(s7)
   12474:	1bf1                	addi	s7,s7,-4
   12476:	000c2683          	lw	a3,0(s8)
   1247a:	2685                	addiw	a3,a3,1
   1247c:	00dc2023          	sw	a3,0(s8)
   12480:	bf7d                	j	1243e <fmt_fp+0x958>
   12482:	1d71                	addi	s10,s10,-4
   12484:	bd29                	j	1229e <fmt_fp+0x7b8>
   12486:	3b79                	addiw	s6,s6,-2
   12488:	347d                	addiw	s0,s0,-1
   1248a:	b581                	j	122ca <fmt_fp+0x7e4>
   1248c:	02e5073b          	mulw	a4,a0,a4
   12490:	2685                	addiw	a3,a3,1
   12492:	02e675bb          	remuw	a1,a2,a4
   12496:	d9fd                	beqz	a1,1248c <fmt_fp+0x9a6>
   12498:	b599                	j	122de <fmt_fp+0x7f8>
   1249a:	4681                	li	a3,0
   1249c:	4729                	li	a4,10
   1249e:	4529                	li	a0,10
   124a0:	bfcd                	j	12492 <fmt_fp+0x9ac>
   124a2:	971a                	add	a4,a4,t1
   124a4:	bd91                	j	122f8 <fmt_fp+0x812>
   124a6:	d43a                	sw	a4,40(sp)
   124a8:	6709                	lui	a4,0x2
   124aa:	77f9                	lui	a5,0xffffe
   124ac:	d1070713          	addi	a4,a4,-752 # 1d10 <exit-0xe410>
   124b0:	973e                	add	a4,a4,a5
   124b2:	009c                	addi	a5,sp,64
   124b4:	97ba                	add	a5,a5,a4
   124b6:	41f3571b          	sraiw	a4,t1,0x1f
   124ba:	30c78793          	addi	a5,a5,780 # ffffffffffffe30c <__BSS_END__+0xfffffffffffe5754>
   124be:	00e34533          	xor	a0,t1,a4
   124c2:	85be                	mv	a1,a5
   124c4:	9d19                	subw	a0,a0,a4
   124c6:	f032                	sd	a2,32(sp)
   124c8:	ec46                	sd	a7,24(sp)
   124ca:	e81a                	sd	t1,16(sp)
   124cc:	e43e                	sd	a5,8(sp)
   124ce:	d20ff0ef          	jal	ra,119ee <fmt_u>
   124d2:	67a2                	ld	a5,8(sp)
   124d4:	6342                	ld	t1,16(sp)
   124d6:	68e2                	ld	a7,24(sp)
   124d8:	7602                	ld	a2,32(sp)
   124da:	56a2                	lw	a3,40(sp)
   124dc:	4705                	li	a4,1
   124de:	03000e13          	li	t3,48
   124e2:	40a785b3          	sub	a1,a5,a0
   124e6:	02b75e63          	bge	a4,a1,12522 <fmt_fp+0xa3c>
   124ea:	02d00713          	li	a4,45
   124ee:	00034463          	bltz	t1,124f6 <fmt_fp+0xa10>
   124f2:	02b00713          	li	a4,43
   124f6:	ffe50793          	addi	a5,a0,-2
   124fa:	e43e                	sd	a5,8(sp)
   124fc:	6789                	lui	a5,0x2
   124fe:	fee50fa3          	sb	a4,-1(a0)
   12502:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   12506:	7779                	lui	a4,0xffffe
   12508:	97ba                	add	a5,a5,a4
   1250a:	0098                	addi	a4,sp,64
   1250c:	973e                	add	a4,a4,a5
   1250e:	67a2                	ld	a5,8(sp)
   12510:	30c70713          	addi	a4,a4,780 # ffffffffffffe30c <__BSS_END__+0xfffffffffffe5754>
   12514:	ff650f23          	sb	s6,-2(a0)
   12518:	8f1d                	sub	a4,a4,a5
   1251a:	92e64de3          	blt	a2,a4,11e54 <fmt_fp+0x36e>
   1251e:	9f35                	addw	a4,a4,a3
   12520:	bd05                	j	12350 <fmt_fp+0x86a>
   12522:	157d                	addi	a0,a0,-1
   12524:	01c50023          	sb	t3,0(a0)
   12528:	bf6d                	j	124e2 <fmt_fp+0x9fc>
   1252a:	ffe6c693          	xori	a3,a3,-2
   1252e:	b53d                	j	1235c <fmt_fp+0x876>
   12530:	000ce503          	lwu	a0,0(s9)
   12534:	85ee                	mv	a1,s11
   12536:	e446                	sd	a7,8(sp)
   12538:	cb6ff0ef          	jal	ra,119ee <fmt_u>
   1253c:	68a2                	ld	a7,8(sp)
   1253e:	85aa                	mv	a1,a0
   12540:	872a                	mv	a4,a0
   12542:	013c9c63          	bne	s9,s3,1255a <fmt_fp+0xa74>
   12546:	03b51263          	bne	a0,s11,1256a <fmt_fp+0xa84>
   1254a:	315a0c23          	sb	s5,792(s4)
   1254e:	008b8593          	addi	a1,s7,8
   12552:	a821                	j	1256a <fmt_fp+0xa84>
   12554:	177d                	addi	a4,a4,-1
   12556:	01570023          	sb	s5,0(a4)
   1255a:	feebede3          	bltu	s7,a4,12554 <fmt_fp+0xa6e>
   1255e:	4701                	li	a4,0
   12560:	0175e463          	bltu	a1,s7,12568 <fmt_fp+0xa82>
   12564:	40bb8733          	sub	a4,s7,a1
   12568:	95ba                	add	a1,a1,a4
   1256a:	40bd8633          	sub	a2,s11,a1
   1256e:	8526                	mv	a0,s1
   12570:	e446                	sd	a7,8(sp)
   12572:	ce4ff0ef          	jal	ra,11a56 <out>
   12576:	68a2                	ld	a7,8(sp)
   12578:	0c91                	addi	s9,s9,4
   1257a:	bda1                	j	123d2 <fmt_fp+0x8ec>
   1257c:	0009e503          	lwu	a0,0(s3)
   12580:	85d6                	mv	a1,s5
   12582:	c6cff0ef          	jal	ra,119ee <fmt_u>
   12586:	872a                	mv	a4,a0
   12588:	06ea6063          	bltu	s4,a4,125e8 <fmt_fp+0xb02>
   1258c:	4581                	li	a1,0
   1258e:	01456463          	bltu	a0,s4,12596 <fmt_fp+0xab0>
   12592:	40aa05b3          	sub	a1,s4,a0
   12596:	0004061b          	sext.w	a2,s0
   1259a:	008cd363          	bge	s9,s0,125a0 <fmt_fp+0xaba>
   1259e:	4625                	li	a2,9
   125a0:	95aa                	add	a1,a1,a0
   125a2:	8526                	mv	a0,s1
   125a4:	cb2ff0ef          	jal	ra,11a56 <out>
   125a8:	0991                	addi	s3,s3,4
   125aa:	345d                	addiw	s0,s0,-9
   125ac:	01a9f463          	bgeu	s3,s10,125b4 <fmt_fp+0xace>
   125b0:	fc8046e3          	bgtz	s0,1257c <fmt_fp+0xa96>
   125b4:	4701                	li	a4,0
   125b6:	46a5                	li	a3,9
   125b8:	0094061b          	addiw	a2,s0,9
   125bc:	03000593          	li	a1,48
   125c0:	8526                	mv	a0,s1
   125c2:	caaff0ef          	jal	ra,11a6c <pad>
   125c6:	6782                	ld	a5,0(sp)
   125c8:	6709                	lui	a4,0x2
   125ca:	8526                	mv	a0,s1
   125cc:	8f3d                	xor	a4,a4,a5
   125ce:	86da                	mv	a3,s6
   125d0:	864a                	mv	a2,s2
   125d2:	02000593          	li	a1,32
   125d6:	c96ff0ef          	jal	ra,11a6c <pad>
   125da:	4542                	lw	a0,16(sp)
   125dc:	012b5363          	bge	s6,s2,125e2 <fmt_fp+0xafc>
   125e0:	854a                	mv	a0,s2
   125e2:	2501                	sext.w	a0,a0
   125e4:	df8ff06f          	j	11bdc <fmt_fp+0xf6>
   125e8:	177d                	addi	a4,a4,-1
   125ea:	01770023          	sb	s7,0(a4) # 2000 <exit-0xe120>
   125ee:	bf69                	j	12588 <fmt_fp+0xaa2>
   125f0:	4401                	li	s0,0
   125f2:	bd09                	j	12404 <fmt_fp+0x91e>
   125f4:	01abe463          	bltu	s7,s10,125fc <fmt_fp+0xb16>
   125f8:	004b8d13          	addi	s10,s7,4
   125fc:	7779                	lui	a4,0xffffe
   125fe:	6689                	lui	a3,0x2
   12600:	31070993          	addi	s3,a4,784 # ffffffffffffe310 <__BSS_END__+0xfffffffffffe5758>
   12604:	d1068793          	addi	a5,a3,-752 # 1d10 <exit-0xe410>
   12608:	97ce                	add	a5,a5,s3
   1260a:	0090                	addi	a2,sp,64
   1260c:	00c789b3          	add	s3,a5,a2
   12610:	d1068793          	addi	a5,a3,-752
   12614:	97ba                	add	a5,a5,a4
   12616:	97b2                	add	a5,a5,a2
   12618:	ec3e                	sd	a5,24(sp)
   1261a:	00898793          	addi	a5,s3,8
   1261e:	8a5e                	mv	s4,s7
   12620:	00998a93          	addi	s5,s3,9
   12624:	f03e                	sd	a5,32(sp)
   12626:	01aa7463          	bgeu	s4,s10,1262e <fmt_fp+0xb48>
   1262a:	02045c63          	bgez	s0,12662 <fmt_fp+0xb7c>
   1262e:	0124061b          	addiw	a2,s0,18
   12632:	8526                	mv	a0,s1
   12634:	4701                	li	a4,0
   12636:	46c9                	li	a3,18
   12638:	03000593          	li	a1,48
   1263c:	c30ff0ef          	jal	ra,11a6c <pad>
   12640:	6789                	lui	a5,0x2
   12642:	7679                	lui	a2,0xffffe
   12644:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   12648:	97b2                	add	a5,a5,a2
   1264a:	0098                	addi	a4,sp,64
   1264c:	00e78633          	add	a2,a5,a4
   12650:	67a2                	ld	a5,8(sp)
   12652:	30c60613          	addi	a2,a2,780 # ffffffffffffe30c <__BSS_END__+0xfffffffffffe5754>
   12656:	8526                	mv	a0,s1
   12658:	8e1d                	sub	a2,a2,a5
   1265a:	85be                	mv	a1,a5
   1265c:	bfaff0ef          	jal	ra,11a56 <out>
   12660:	b79d                	j	125c6 <fmt_fp+0xae0>
   12662:	000a6503          	lwu	a0,0(s4)
   12666:	85d6                	mv	a1,s5
   12668:	b86ff0ef          	jal	ra,119ee <fmt_u>
   1266c:	85aa                	mv	a1,a0
   1266e:	01551863          	bne	a0,s5,1267e <fmt_fp+0xb98>
   12672:	67e2                	ld	a5,24(sp)
   12674:	7582                	ld	a1,32(sp)
   12676:	03000713          	li	a4,48
   1267a:	30e78c23          	sb	a4,792(a5)
   1267e:	00040d9b          	sext.w	s11,s0
   12682:	872e                	mv	a4,a1
   12684:	037a1963          	bne	s4,s7,126b6 <fmt_fp+0xbd0>
   12688:	4605                	li	a2,1
   1268a:	8526                	mv	a0,s1
   1268c:	00158c13          	addi	s8,a1,1
   12690:	bc6ff0ef          	jal	ra,11a56 <out>
   12694:	01bce6b3          	or	a3,s9,s11
   12698:	ca85                	beqz	a3,126c8 <fmt_fp+0xbe2>
   1269a:	4605                	li	a2,1
   1269c:	00003597          	auipc	a1,0x3
   126a0:	73c58593          	addi	a1,a1,1852 # 15dd8 <small_cnt_tab+0xa0>
   126a4:	8526                	mv	a0,s1
   126a6:	bb0ff0ef          	jal	ra,11a56 <out>
   126aa:	a839                	j	126c8 <fmt_fp+0xbe2>
   126ac:	177d                	addi	a4,a4,-1
   126ae:	03000793          	li	a5,48
   126b2:	00f70023          	sb	a5,0(a4)
   126b6:	fee9ebe3          	bltu	s3,a4,126ac <fmt_fp+0xbc6>
   126ba:	4701                	li	a4,0
   126bc:	0135e463          	bltu	a1,s3,126c4 <fmt_fp+0xbde>
   126c0:	40b98733          	sub	a4,s3,a1
   126c4:	00e58c33          	add	s8,a1,a4
   126c8:	418a86b3          	sub	a3,s5,s8
   126cc:	8622                	mv	a2,s0
   126ce:	0086d363          	bge	a3,s0,126d4 <fmt_fp+0xbee>
   126d2:	8636                	mv	a2,a3
   126d4:	85e2                	mv	a1,s8
   126d6:	8526                	mv	a0,s1
   126d8:	f436                	sd	a3,40(sp)
   126da:	b7cff0ef          	jal	ra,11a56 <out>
   126de:	76a2                	ld	a3,40(sp)
   126e0:	0a11                	addi	s4,s4,4
   126e2:	40dd843b          	subw	s0,s11,a3
   126e6:	b781                	j	12626 <fmt_fp+0xb40>

00000000000126e8 <printf_core>:
   126e8:	800007b7          	lui	a5,0x80000
   126ec:	716d                	addi	sp,sp,-272
   126ee:	fff7c793          	not	a5,a5
   126f2:	cc3e                	sw	a5,24(sp)
   126f4:	67cd                	lui	a5,0x13
   126f6:	8897879b          	addiw	a5,a5,-1911
   126fa:	e222                	sd	s0,256(sp)
   126fc:	f9ca                	sd	s2,240(sp)
   126fe:	f5ce                	sd	s3,232(sp)
   12700:	f1d2                	sd	s4,224(sp)
   12702:	edd6                	sd	s5,216(sp)
   12704:	e5de                	sd	s7,200(sp)
   12706:	f56e                	sd	s11,168(sp)
   12708:	e606                	sd	ra,264(sp)
   1270a:	fda6                	sd	s1,248(sp)
   1270c:	e9da                	sd	s6,208(sp)
   1270e:	e1e2                	sd	s8,192(sp)
   12710:	fd66                	sd	s9,184(sp)
   12712:	f96a                	sd	s10,176(sp)
   12714:	842a                	mv	s0,a0
   12716:	8a32                	mv	s4,a2
   12718:	e036                	sd	a3,0(sp)
   1271a:	8aba                	mv	s5,a4
   1271c:	e0ae                	sd	a1,64(sp)
   1271e:	4d81                	li	s11,0
   12720:	4901                	li	s2,0
   12722:	4b81                	li	s7,0
   12724:	ce3e                	sw	a5,28(sp)
   12726:	00003997          	auipc	s3,0x3
   1272a:	6ba98993          	addi	s3,s3,1722 # 15de0 <small_cnt_tab+0xa8>
   1272e:	6d06                	ld	s10,64(sp)
   12730:	012d893b          	addw	s2,s11,s2
   12734:	8c4a                	mv	s8,s2
   12736:	000d4783          	lbu	a5,0(s10)
   1273a:	5e078863          	beqz	a5,12d2a <printf_core+0x642>
   1273e:	02500713          	li	a4,37
   12742:	6d86                	ld	s11,64(sp)
   12744:	000dc783          	lbu	a5,0(s11)
   12748:	c399                	beqz	a5,1274e <printf_core+0x66>
   1274a:	00e79563          	bne	a5,a4,12754 <printf_core+0x6c>
   1274e:	02500713          	li	a4,37
   12752:	a039                	j	12760 <printf_core+0x78>
   12754:	0d85                	addi	s11,s11,1
   12756:	e0ee                	sd	s11,64(sp)
   12758:	b7ed                	j	12742 <printf_core+0x5a>
   1275a:	0789                	addi	a5,a5,2
   1275c:	0d85                	addi	s11,s11,1
   1275e:	e0be                	sd	a5,64(sp)
   12760:	6786                	ld	a5,64(sp)
   12762:	0007c683          	lbu	a3,0(a5) # 13000 <memcpy+0x188>
   12766:	00e69663          	bne	a3,a4,12772 <printf_core+0x8a>
   1276a:	0017c683          	lbu	a3,1(a5)
   1276e:	fee686e3          	beq	a3,a4,1275a <printf_core+0x72>
   12772:	47e2                	lw	a5,24(sp)
   12774:	41ad8db3          	sub	s11,s11,s10
   12778:	418787bb          	subw	a5,a5,s8
   1277c:	e43e                	sd	a5,8(sp)
   1277e:	55b7c963          	blt	a5,s11,12cd0 <printf_core+0x5e8>
   12782:	2d81                	sext.w	s11,s11
   12784:	c411                	beqz	s0,12790 <printf_core+0xa8>
   12786:	866e                	mv	a2,s11
   12788:	85ea                	mv	a1,s10
   1278a:	8522                	mv	a0,s0
   1278c:	acaff0ef          	jal	ra,11a56 <out>
   12790:	520d9d63          	bnez	s11,12cca <printf_core+0x5e2>
   12794:	6706                	ld	a4,64(sp)
   12796:	47a5                	li	a5,9
   12798:	00174683          	lbu	a3,1(a4)
   1279c:	fd06869b          	addiw	a3,a3,-48
   127a0:	12d7ed63          	bltu	a5,a3,128da <printf_core+0x1f2>
   127a4:	00274603          	lbu	a2,2(a4)
   127a8:	02400793          	li	a5,36
   127ac:	12f61763          	bne	a2,a5,128da <printf_core+0x1f2>
   127b0:	070d                	addi	a4,a4,3
   127b2:	4b85                	li	s7,1
   127b4:	4b01                	li	s6,0
   127b6:	487d                	li	a6,31
   127b8:	4305                	li	t1,1
   127ba:	e0ba                	sd	a4,64(sp)
   127bc:	00074503          	lbu	a0,0(a4)
   127c0:	fe05061b          	addiw	a2,a0,-32
   127c4:	00c86863          	bltu	a6,a2,127d4 <printf_core+0xec>
   127c8:	47f2                	lw	a5,28(sp)
   127ca:	00c7d5bb          	srlw	a1,a5,a2
   127ce:	8985                	andi	a1,a1,1
   127d0:	10059863          	bnez	a1,128e0 <printf_core+0x1f8>
   127d4:	02a00613          	li	a2,42
   127d8:	12c51f63          	bne	a0,a2,12916 <printf_core+0x22e>
   127dc:	00174603          	lbu	a2,1(a4)
   127e0:	45a5                	li	a1,9
   127e2:	fd06051b          	addiw	a0,a2,-48
   127e6:	10a5e563          	bltu	a1,a0,128f0 <printf_core+0x208>
   127ea:	00274503          	lbu	a0,2(a4)
   127ee:	02400593          	li	a1,36
   127f2:	0eb51f63          	bne	a0,a1,128f0 <printf_core+0x208>
   127f6:	060a                	slli	a2,a2,0x2
   127f8:	9656                	add	a2,a2,s5
   127fa:	45a9                	li	a1,10
   127fc:	f4b62023          	sw	a1,-192(a2)
   12800:	00174603          	lbu	a2,1(a4)
   12804:	6782                	ld	a5,0(sp)
   12806:	070d                	addi	a4,a4,3
   12808:	0612                	slli	a2,a2,0x4
   1280a:	963e                	add	a2,a2,a5
   1280c:	d0062483          	lw	s1,-768(a2)
   12810:	4b85                	li	s7,1
   12812:	e0ba                	sd	a4,64(sp)
   12814:	0004d763          	bgez	s1,12822 <printf_core+0x13a>
   12818:	6709                	lui	a4,0x2
   1281a:	00eb6b33          	or	s6,s6,a4
   1281e:	409004bb          	negw	s1,s1
   12822:	6706                	ld	a4,64(sp)
   12824:	02e00613          	li	a2,46
   12828:	00074583          	lbu	a1,0(a4) # 2000 <exit-0xe120>
   1282c:	12c59663          	bne	a1,a2,12958 <printf_core+0x270>
   12830:	00174583          	lbu	a1,1(a4)
   12834:	02a00613          	li	a2,42
   12838:	10c59663          	bne	a1,a2,12944 <printf_core+0x25c>
   1283c:	00274603          	lbu	a2,2(a4)
   12840:	45a5                	li	a1,9
   12842:	fd06051b          	addiw	a0,a2,-48
   12846:	0ea5e163          	bltu	a1,a0,12928 <printf_core+0x240>
   1284a:	00374503          	lbu	a0,3(a4)
   1284e:	02400593          	li	a1,36
   12852:	0cb51b63          	bne	a0,a1,12928 <printf_core+0x240>
   12856:	060a                	slli	a2,a2,0x2
   12858:	9656                	add	a2,a2,s5
   1285a:	45a9                	li	a1,10
   1285c:	f4b62023          	sw	a1,-192(a2)
   12860:	00274603          	lbu	a2,2(a4)
   12864:	6782                	ld	a5,0(sp)
   12866:	0711                	addi	a4,a4,4
   12868:	0612                	slli	a2,a2,0x4
   1286a:	963e                	add	a2,a2,a5
   1286c:	d0062c83          	lw	s9,-768(a2)
   12870:	fffcce13          	not	t3,s9
   12874:	e0ba                	sd	a4,64(sp)
   12876:	01fe5e1b          	srliw	t3,t3,0x1f
   1287a:	4701                	li	a4,0
   1287c:	03900e93          	li	t4,57
   12880:	03a00313          	li	t1,58
   12884:	451d                	li	a0,7
   12886:	6806                	ld	a6,64(sp)
   12888:	00084603          	lbu	a2,0(a6) # 1000 <exit-0xf120>
   1288c:	fbf6061b          	addiw	a2,a2,-65
   12890:	06cee263          	bltu	t4,a2,128f4 <printf_core+0x20c>
   12894:	00180613          	addi	a2,a6,1
   12898:	e0b2                	sd	a2,64(sp)
   1289a:	02071613          	slli	a2,a4,0x20
   1289e:	9201                	srli	a2,a2,0x20
   128a0:	02660633          	mul	a2,a2,t1
   128a4:	00084583          	lbu	a1,0(a6)
   128a8:	00003797          	auipc	a5,0x3
   128ac:	6d878793          	addi	a5,a5,1752 # 15f80 <states>
   128b0:	fbf5859b          	addiw	a1,a1,-65
   128b4:	963e                	add	a2,a2,a5
   128b6:	962e                	add	a2,a2,a1
   128b8:	00064f03          	lbu	t5,0(a2)
   128bc:	ffff061b          	addiw	a2,t5,-1
   128c0:	000f059b          	sext.w	a1,t5
   128c4:	08c57d63          	bgeu	a0,a2,1295e <printf_core+0x276>
   128c8:	c595                	beqz	a1,128f4 <printf_core+0x20c>
   128ca:	466d                	li	a2,27
   128cc:	08c59b63          	bne	a1,a2,12962 <printf_core+0x27a>
   128d0:	567d                	li	a2,-1
   128d2:	02c69163          	bne	a3,a2,128f4 <printf_core+0x20c>
   128d6:	e075                	bnez	s0,129ba <printf_core+0x2d2>
   128d8:	bd99                	j	1272e <printf_core+0x46>
   128da:	0705                	addi	a4,a4,1
   128dc:	56fd                	li	a3,-1
   128de:	bdd9                	j	127b4 <printf_core+0xcc>
   128e0:	00c3163b          	sllw	a2,t1,a2
   128e4:	00cb6633          	or	a2,s6,a2
   128e8:	00060b1b          	sext.w	s6,a2
   128ec:	0705                	addi	a4,a4,1
   128ee:	b5f1                	j	127ba <printf_core+0xd2>
   128f0:	000b8863          	beqz	s7,12900 <printf_core+0x218>
   128f4:	601000ef          	jal	ra,136f4 <__errno_location>
   128f8:	47d9                	li	a5,22
   128fa:	c11c                	sw	a5,0(a0)
   128fc:	597d                	li	s2,-1
   128fe:	a061                	j	12986 <printf_core+0x29e>
   12900:	4481                	li	s1,0
   12902:	c801                	beqz	s0,12912 <printf_core+0x22a>
   12904:	000a3603          	ld	a2,0(s4)
   12908:	4204                	lw	s1,0(a2)
   1290a:	00860593          	addi	a1,a2,8
   1290e:	00ba3023          	sd	a1,0(s4)
   12912:	0705                	addi	a4,a4,1
   12914:	bdfd                	j	12812 <printf_core+0x12a>
   12916:	0088                	addi	a0,sp,64
   12918:	e836                	sd	a3,16(sp)
   1291a:	8f2ff0ef          	jal	ra,11a0c <getint>
   1291e:	66c2                	ld	a3,16(sp)
   12920:	84aa                	mv	s1,a0
   12922:	f00550e3          	bgez	a0,12822 <printf_core+0x13a>
   12926:	a66d                	j	12cd0 <printf_core+0x5e8>
   12928:	fc0b96e3          	bnez	s7,128f4 <printf_core+0x20c>
   1292c:	4c81                	li	s9,0
   1292e:	c809                	beqz	s0,12940 <printf_core+0x258>
   12930:	000a3603          	ld	a2,0(s4)
   12934:	00062c83          	lw	s9,0(a2)
   12938:	00860593          	addi	a1,a2,8
   1293c:	00ba3023          	sd	a1,0(s4)
   12940:	0709                	addi	a4,a4,2
   12942:	b73d                	j	12870 <printf_core+0x188>
   12944:	0705                	addi	a4,a4,1
   12946:	0088                	addi	a0,sp,64
   12948:	e836                	sd	a3,16(sp)
   1294a:	e0ba                	sd	a4,64(sp)
   1294c:	8c0ff0ef          	jal	ra,11a0c <getint>
   12950:	66c2                	ld	a3,16(sp)
   12952:	8caa                	mv	s9,a0
   12954:	4e05                	li	t3,1
   12956:	b715                	j	1287a <printf_core+0x192>
   12958:	4e01                	li	t3,0
   1295a:	5cfd                	li	s9,-1
   1295c:	bf39                	j	1287a <printf_core+0x192>
   1295e:	872e                	mv	a4,a1
   12960:	b71d                	j	12886 <printf_core+0x19e>
   12962:	567d                	li	a2,-1
   12964:	00c68f63          	beq	a3,a2,12982 <printf_core+0x29a>
   12968:	6782                	ld	a5,0(sp)
   1296a:	00269613          	slli	a2,a3,0x2
   1296e:	0692                	slli	a3,a3,0x4
   12970:	9656                	add	a2,a2,s5
   12972:	96be                	add	a3,a3,a5
   12974:	01e62023          	sw	t5,0(a2)
   12978:	6290                	ld	a2,0(a3)
   1297a:	6694                	ld	a3,8(a3)
   1297c:	e8b2                	sd	a2,80(sp)
   1297e:	ecb6                	sd	a3,88(sp)
   12980:	bf99                	j	128d6 <printf_core+0x1ee>
   12982:	e015                	bnez	s0,129a6 <printf_core+0x2be>
   12984:	4901                	li	s2,0
   12986:	60b2                	ld	ra,264(sp)
   12988:	6412                	ld	s0,256(sp)
   1298a:	74ee                	ld	s1,248(sp)
   1298c:	79ae                	ld	s3,232(sp)
   1298e:	7a0e                	ld	s4,224(sp)
   12990:	6aee                	ld	s5,216(sp)
   12992:	6b4e                	ld	s6,208(sp)
   12994:	6bae                	ld	s7,200(sp)
   12996:	6c0e                	ld	s8,192(sp)
   12998:	7cea                	ld	s9,184(sp)
   1299a:	7d4a                	ld	s10,176(sp)
   1299c:	7daa                	ld	s11,168(sp)
   1299e:	854a                	mv	a0,s2
   129a0:	794e                	ld	s2,240(sp)
   129a2:	6151                	addi	sp,sp,272
   129a4:	8082                	ret
   129a6:	8652                	mv	a2,s4
   129a8:	0888                	addi	a0,sp,80
   129aa:	f43a                	sd	a4,40(sp)
   129ac:	f072                	sd	t3,32(sp)
   129ae:	e842                	sd	a6,16(sp)
   129b0:	f91fe0ef          	jal	ra,11940 <pop_arg>
   129b4:	6842                	ld	a6,16(sp)
   129b6:	7e02                	ld	t3,32(sp)
   129b8:	7722                	ld	a4,40(sp)
   129ba:	00084683          	lbu	a3,0(a6)
   129be:	0006881b          	sext.w	a6,a3
   129c2:	c719                	beqz	a4,129d0 <printf_core+0x2e8>
   129c4:	8abd                	andi	a3,a3,15
   129c6:	460d                	li	a2,3
   129c8:	00c69463          	bne	a3,a2,129d0 <printf_core+0x2e8>
   129cc:	0df87813          	andi	a6,a6,223
   129d0:	00db5693          	srli	a3,s6,0xd
   129d4:	8a85                	andi	a3,a3,1
   129d6:	c689                	beqz	a3,129e0 <printf_core+0x2f8>
   129d8:	76c1                	lui	a3,0xffff0
   129da:	16fd                	addi	a3,a3,-1
   129dc:	00db7b33          	and	s6,s6,a3
   129e0:	fbf8069b          	addiw	a3,a6,-65
   129e4:	0006859b          	sext.w	a1,a3
   129e8:	03700613          	li	a2,55
   129ec:	32b66963          	bltu	a2,a1,12d1e <printf_core+0x636>
   129f0:	02069613          	slli	a2,a3,0x20
   129f4:	01e65693          	srli	a3,a2,0x1e
   129f8:	00003617          	auipc	a2,0x3
   129fc:	40060613          	addi	a2,a2,1024 # 15df8 <small_cnt_tab+0xc0>
   12a00:	96b2                	add	a3,a3,a2
   12a02:	4294                	lw	a3,0(a3)
   12a04:	96b2                	add	a3,a3,a2
   12a06:	8682                	jr	a3
   12a08:	479d                	li	a5,7
   12a0a:	2ce7e063          	bltu	a5,a4,12cca <printf_core+0x5e2>
   12a0e:	00003697          	auipc	a3,0x3
   12a12:	4ca68693          	addi	a3,a3,1226 # 15ed8 <small_cnt_tab+0x1a0>
   12a16:	070a                	slli	a4,a4,0x2
   12a18:	9736                	add	a4,a4,a3
   12a1a:	431c                	lw	a5,0(a4)
   12a1c:	97b6                	add	a5,a5,a3
   12a1e:	8782                	jr	a5
   12a20:	67c6                	ld	a5,80(sp)
   12a22:	0187a023          	sw	s8,0(a5)
   12a26:	b321                	j	1272e <printf_core+0x46>
   12a28:	67c6                	ld	a5,80(sp)
   12a2a:	01279023          	sh	s2,0(a5)
   12a2e:	b301                	j	1272e <printf_core+0x46>
   12a30:	67c6                	ld	a5,80(sp)
   12a32:	01278023          	sb	s2,0(a5)
   12a36:	b9e5                	j	1272e <printf_core+0x46>
   12a38:	67c6                	ld	a5,80(sp)
   12a3a:	0127b023          	sd	s2,0(a5)
   12a3e:	b9c5                	j	1272e <printf_core+0x46>
   12a40:	8766                	mv	a4,s9
   12a42:	46c1                	li	a3,16
   12a44:	2c81                	sext.w	s9,s9
   12a46:	00dcf363          	bgeu	s9,a3,12a4c <printf_core+0x364>
   12a4a:	4741                	li	a4,16
   12a4c:	00070c9b          	sext.w	s9,a4
   12a50:	008b6b13          	ori	s6,s6,8
   12a54:	07800813          	li	a6,120
   12a58:	6646                	ld	a2,80(sp)
   12a5a:	02087593          	andi	a1,a6,32
   12a5e:	09f10d13          	addi	s10,sp,159
   12a62:	8732                	mv	a4,a2
   12a64:	00003517          	auipc	a0,0x3
   12a68:	6ec50513          	addi	a0,a0,1772 # 16150 <xdigits>
   12a6c:	ef79                	bnez	a4,12b4a <printf_core+0x462>
   12a6e:	834e                	mv	t1,s3
   12a70:	ca09                	beqz	a2,12a82 <printf_core+0x39a>
   12a72:	008b7713          	andi	a4,s6,8
   12a76:	c711                	beqz	a4,12a82 <printf_core+0x39a>
   12a78:	00485813          	srli	a6,a6,0x4
   12a7c:	01098333          	add	t1,s3,a6
   12a80:	4d89                	li	s11,2
   12a82:	000e0863          	beqz	t3,12a92 <printf_core+0x3aa>
   12a86:	240cc563          	bltz	s9,12cd0 <printf_core+0x5e8>
   12a8a:	7741                	lui	a4,0xffff0
   12a8c:	177d                	addi	a4,a4,-1
   12a8e:	00eb7b33          	and	s6,s6,a4
   12a92:	66c6                	ld	a3,80(sp)
   12a94:	09f10613          	addi	a2,sp,159
   12a98:	e299                	bnez	a3,12a9e <printf_core+0x3b6>
   12a9a:	280c8663          	beqz	s9,12d26 <printf_core+0x63e>
   12a9e:	41a60733          	sub	a4,a2,s10
   12aa2:	0016b693          	seqz	a3,a3
   12aa6:	9736                	add	a4,a4,a3
   12aa8:	01975363          	bge	a4,s9,12aae <printf_core+0x3c6>
   12aac:	8766                	mv	a4,s9
   12aae:	00070c9b          	sext.w	s9,a4
   12ab2:	41a60c33          	sub	s8,a2,s10
   12ab6:	018cd463          	bge	s9,s8,12abe <printf_core+0x3d6>
   12aba:	000c0c9b          	sext.w	s9,s8
   12abe:	47e2                	lw	a5,24(sp)
   12ac0:	41b7873b          	subw	a4,a5,s11
   12ac4:	21974663          	blt	a4,s9,12cd0 <printf_core+0x5e8>
   12ac8:	01bc87bb          	addw	a5,s9,s11
   12acc:	873e                	mv	a4,a5
   12ace:	0097d363          	bge	a5,s1,12ad4 <printf_core+0x3ec>
   12ad2:	8726                	mv	a4,s1
   12ad4:	0007049b          	sext.w	s1,a4
   12ad8:	6722                	ld	a4,8(sp)
   12ada:	e81a                	sd	t1,16(sp)
   12adc:	1e974a63          	blt	a4,s1,12cd0 <printf_core+0x5e8>
   12ae0:	86be                	mv	a3,a5
   12ae2:	875a                	mv	a4,s6
   12ae4:	8626                	mv	a2,s1
   12ae6:	02000593          	li	a1,32
   12aea:	8522                	mv	a0,s0
   12aec:	e43e                	sd	a5,8(sp)
   12aee:	f7ffe0ef          	jal	ra,11a6c <pad>
   12af2:	6342                	ld	t1,16(sp)
   12af4:	866e                	mv	a2,s11
   12af6:	8522                	mv	a0,s0
   12af8:	859a                	mv	a1,t1
   12afa:	f5dfe0ef          	jal	ra,11a56 <out>
   12afe:	67a2                	ld	a5,8(sp)
   12b00:	6741                	lui	a4,0x10
   12b02:	00eb4733          	xor	a4,s6,a4
   12b06:	86be                	mv	a3,a5
   12b08:	8626                	mv	a2,s1
   12b0a:	03000593          	li	a1,48
   12b0e:	8522                	mv	a0,s0
   12b10:	f5dfe0ef          	jal	ra,11a6c <pad>
   12b14:	4701                	li	a4,0
   12b16:	000c069b          	sext.w	a3,s8
   12b1a:	8666                	mv	a2,s9
   12b1c:	03000593          	li	a1,48
   12b20:	8522                	mv	a0,s0
   12b22:	f4bfe0ef          	jal	ra,11a6c <pad>
   12b26:	8662                	mv	a2,s8
   12b28:	85ea                	mv	a1,s10
   12b2a:	8522                	mv	a0,s0
   12b2c:	f2bfe0ef          	jal	ra,11a56 <out>
   12b30:	67a2                	ld	a5,8(sp)
   12b32:	6709                	lui	a4,0x2
   12b34:	00eb4733          	xor	a4,s6,a4
   12b38:	86be                	mv	a3,a5
   12b3a:	8626                	mv	a2,s1
   12b3c:	02000593          	li	a1,32
   12b40:	8522                	mv	a0,s0
   12b42:	f2bfe0ef          	jal	ra,11a6c <pad>
   12b46:	8da6                	mv	s11,s1
   12b48:	b6dd                	j	1272e <printf_core+0x46>
   12b4a:	00f77693          	andi	a3,a4,15
   12b4e:	96aa                	add	a3,a3,a0
   12b50:	0006c683          	lbu	a3,0(a3)
   12b54:	1d7d                	addi	s10,s10,-1
   12b56:	8311                	srli	a4,a4,0x4
   12b58:	8ecd                	or	a3,a3,a1
   12b5a:	00dd0023          	sb	a3,0(s10)
   12b5e:	b739                	j	12a6c <printf_core+0x384>
   12b60:	66c6                	ld	a3,80(sp)
   12b62:	09f10d13          	addi	s10,sp,159
   12b66:	876a                	mv	a4,s10
   12b68:	ee89                	bnez	a3,12b82 <printf_core+0x49a>
   12b6a:	008b7693          	andi	a3,s6,8
   12b6e:	834e                	mv	t1,s3
   12b70:	f00689e3          	beqz	a3,12a82 <printf_core+0x39a>
   12b74:	41a70733          	sub	a4,a4,s10
   12b78:	f19745e3          	blt	a4,s9,12a82 <printf_core+0x39a>
   12b7c:	00170c9b          	addiw	s9,a4,1
   12b80:	b709                	j	12a82 <printf_core+0x39a>
   12b82:	0076f613          	andi	a2,a3,7
   12b86:	1d7d                	addi	s10,s10,-1
   12b88:	0306061b          	addiw	a2,a2,48
   12b8c:	00cd0023          	sb	a2,0(s10)
   12b90:	828d                	srli	a3,a3,0x3
   12b92:	bfd9                	j	12b68 <printf_core+0x480>
   12b94:	6746                	ld	a4,80(sp)
   12b96:	02075263          	bgez	a4,12bba <printf_core+0x4d2>
   12b9a:	40e00733          	neg	a4,a4
   12b9e:	e8ba                	sd	a4,80(sp)
   12ba0:	4d85                	li	s11,1
   12ba2:	834e                	mv	t1,s3
   12ba4:	6546                	ld	a0,80(sp)
   12ba6:	09f10593          	addi	a1,sp,159
   12baa:	f01a                	sd	t1,32(sp)
   12bac:	e872                	sd	t3,16(sp)
   12bae:	e41fe0ef          	jal	ra,119ee <fmt_u>
   12bb2:	7302                	ld	t1,32(sp)
   12bb4:	6e42                	ld	t3,16(sp)
   12bb6:	8d2a                	mv	s10,a0
   12bb8:	b5e9                	j	12a82 <printf_core+0x39a>
   12bba:	00bb5713          	srli	a4,s6,0xb
   12bbe:	8b05                	andi	a4,a4,1
   12bc0:	eb11                	bnez	a4,12bd4 <printf_core+0x4ec>
   12bc2:	001b7713          	andi	a4,s6,1
   12bc6:	df71                	beqz	a4,12ba2 <printf_core+0x4ba>
   12bc8:	4d85                	li	s11,1
   12bca:	00003317          	auipc	t1,0x3
   12bce:	21830313          	addi	t1,t1,536 # 15de2 <small_cnt_tab+0xaa>
   12bd2:	bfc9                	j	12ba4 <printf_core+0x4bc>
   12bd4:	4d85                	li	s11,1
   12bd6:	00003317          	auipc	t1,0x3
   12bda:	20b30313          	addi	t1,t1,523 # 15de1 <small_cnt_tab+0xa9>
   12bde:	b7d9                	j	12ba4 <printf_core+0x4bc>
   12be0:	6746                	ld	a4,80(sp)
   12be2:	834e                	mv	t1,s3
   12be4:	4c85                	li	s9,1
   12be6:	08e10f23          	sb	a4,158(sp)
   12bea:	7741                	lui	a4,0xffff0
   12bec:	177d                	addi	a4,a4,-1
   12bee:	00eb7b33          	and	s6,s6,a4
   12bf2:	09f10613          	addi	a2,sp,159
   12bf6:	09e10d13          	addi	s10,sp,158
   12bfa:	bd65                	j	12ab2 <printf_core+0x3ca>
   12bfc:	2f9000ef          	jal	ra,136f4 <__errno_location>
   12c00:	4108                	lw	a0,0(a0)
   12c02:	323000ef          	jal	ra,13724 <strerror>
   12c06:	8d2a                	mv	s10,a0
   12c08:	85e6                	mv	a1,s9
   12c0a:	000cd663          	bgez	s9,12c16 <printf_core+0x52e>
   12c0e:	800005b7          	lui	a1,0x80000
   12c12:	fff5c593          	not	a1,a1
   12c16:	856a                	mv	a0,s10
   12c18:	780000ef          	jal	ra,13398 <strnlen>
   12c1c:	00ad0633          	add	a2,s10,a0
   12c20:	000cd563          	bgez	s9,12c2a <printf_core+0x542>
   12c24:	00064703          	lbu	a4,0(a2)
   12c28:	e745                	bnez	a4,12cd0 <printf_core+0x5e8>
   12c2a:	7741                	lui	a4,0xffff0
   12c2c:	177d                	addi	a4,a4,-1
   12c2e:	00050c9b          	sext.w	s9,a0
   12c32:	00eb7b33          	and	s6,s6,a4
   12c36:	834e                	mv	t1,s3
   12c38:	bdad                	j	12ab2 <printf_core+0x3ca>
   12c3a:	6d46                	ld	s10,80(sp)
   12c3c:	fc0d16e3          	bnez	s10,12c08 <printf_core+0x520>
   12c40:	00003d17          	auipc	s10,0x3
   12c44:	1b0d0d13          	addi	s10,s10,432 # 15df0 <small_cnt_tab+0xb8>
   12c48:	b7c1                	j	12c08 <printf_core+0x520>
   12c4a:	6746                	ld	a4,80(sp)
   12c4c:	c682                	sw	zero,76(sp)
   12c4e:	5cfd                	li	s9,-1
   12c50:	c4ba                	sw	a4,72(sp)
   12c52:	00b8                	addi	a4,sp,72
   12c54:	e8ba                	sd	a4,80(sp)
   12c56:	6c46                	ld	s8,80(sp)
   12c58:	4d01                	li	s10,0
   12c5a:	1834                	addi	a3,sp,56
   12c5c:	8de2                	mv	s11,s8
   12c5e:	039d7163          	bgeu	s10,s9,12c80 <printf_core+0x598>
   12c62:	000da583          	lw	a1,0(s11)
   12c66:	cd89                	beqz	a1,12c80 <printf_core+0x598>
   12c68:	8536                	mv	a0,a3
   12c6a:	0d91                	addi	s11,s11,4
   12c6c:	e836                	sd	a3,16(sp)
   12c6e:	3c1000ef          	jal	ra,1382e <wctomb>
   12c72:	c80545e3          	bltz	a0,128fc <printf_core+0x214>
   12c76:	41ac8733          	sub	a4,s9,s10
   12c7a:	66c2                	ld	a3,16(sp)
   12c7c:	04a77f63          	bgeu	a4,a0,12cda <printf_core+0x5f2>
   12c80:	80000737          	lui	a4,0x80000
   12c84:	fff74713          	not	a4,a4
   12c88:	05a76463          	bltu	a4,s10,12cd0 <printf_core+0x5e8>
   12c8c:	000d0c9b          	sext.w	s9,s10
   12c90:	875a                	mv	a4,s6
   12c92:	86e6                	mv	a3,s9
   12c94:	8626                	mv	a2,s1
   12c96:	02000593          	li	a1,32
   12c9a:	8522                	mv	a0,s0
   12c9c:	dd1fe0ef          	jal	ra,11a6c <pad>
   12ca0:	183c                	addi	a5,sp,56
   12ca2:	4d81                	li	s11,0
   12ca4:	e83e                	sd	a5,16(sp)
   12ca6:	03adec63          	bltu	s11,s10,12cde <printf_core+0x5f6>
   12caa:	6709                	lui	a4,0x2
   12cac:	00eb4733          	xor	a4,s6,a4
   12cb0:	86e6                	mv	a3,s9
   12cb2:	8626                	mv	a2,s1
   12cb4:	02000593          	li	a1,32
   12cb8:	8522                	mv	a0,s0
   12cba:	db3fe0ef          	jal	ra,11a6c <pad>
   12cbe:	00048d9b          	sext.w	s11,s1
   12cc2:	0194d463          	bge	s1,s9,12cca <printf_core+0x5e2>
   12cc6:	000c8d9b          	sext.w	s11,s9
   12cca:	67a2                	ld	a5,8(sp)
   12ccc:	a7b7d1e3          	bge	a5,s11,1272e <printf_core+0x46>
   12cd0:	225000ef          	jal	ra,136f4 <__errno_location>
   12cd4:	04b00793          	li	a5,75
   12cd8:	b10d                	j	128fa <printf_core+0x212>
   12cda:	9d2a                	add	s10,s10,a0
   12cdc:	b749                	j	12c5e <printf_core+0x576>
   12cde:	000c2583          	lw	a1,0(s8)
   12ce2:	d5e1                	beqz	a1,12caa <printf_core+0x5c2>
   12ce4:	6542                	ld	a0,16(sp)
   12ce6:	0c11                	addi	s8,s8,4
   12ce8:	347000ef          	jal	ra,1382e <wctomb>
   12cec:	9daa                	add	s11,s11,a0
   12cee:	862a                	mv	a2,a0
   12cf0:	fbbd6de3          	bltu	s10,s11,12caa <printf_core+0x5c2>
   12cf4:	65c2                	ld	a1,16(sp)
   12cf6:	8522                	mv	a0,s0
   12cf8:	d5ffe0ef          	jal	ra,11a56 <out>
   12cfc:	b76d                	j	12ca6 <printf_core+0x5be>
   12cfe:	000e0463          	beqz	t3,12d06 <printf_core+0x61e>
   12d02:	fc0cc7e3          	bltz	s9,12cd0 <printf_core+0x5e8>
   12d06:	65c6                	ld	a1,80(sp)
   12d08:	6666                	ld	a2,88(sp)
   12d0a:	87da                	mv	a5,s6
   12d0c:	8766                	mv	a4,s9
   12d0e:	86a6                	mv	a3,s1
   12d10:	8522                	mv	a0,s0
   12d12:	dd5fe0ef          	jal	ra,11ae6 <fmt_fp>
   12d16:	8daa                	mv	s11,a0
   12d18:	fa0559e3          	bgez	a0,12cca <printf_core+0x5e2>
   12d1c:	bf55                	j	12cd0 <printf_core+0x5e8>
   12d1e:	834e                	mv	t1,s3
   12d20:	09f10613          	addi	a2,sp,159
   12d24:	b379                	j	12ab2 <printf_core+0x3ca>
   12d26:	8d32                	mv	s10,a2
   12d28:	b369                	j	12ab2 <printf_core+0x3ca>
   12d2a:	c4041ee3          	bnez	s0,12986 <printf_core+0x29e>
   12d2e:	c40b8be3          	beqz	s7,12984 <printf_core+0x29c>
   12d32:	4405                	li	s0,1
   12d34:	44a9                	li	s1,10
   12d36:	00241793          	slli	a5,s0,0x2
   12d3a:	97d6                	add	a5,a5,s5
   12d3c:	438c                	lw	a1,0(a5)
   12d3e:	ed81                	bnez	a1,12d56 <printf_core+0x66e>
   12d40:	4729                	li	a4,10
   12d42:	00241793          	slli	a5,s0,0x2
   12d46:	97d6                	add	a5,a5,s5
   12d48:	439c                	lw	a5,0(a5)
   12d4a:	ba0795e3          	bnez	a5,128f4 <printf_core+0x20c>
   12d4e:	0405                	addi	s0,s0,1
   12d50:	fee419e3          	bne	s0,a4,12d42 <printf_core+0x65a>
   12d54:	a819                	j	12d6a <printf_core+0x682>
   12d56:	6782                	ld	a5,0(sp)
   12d58:	00441513          	slli	a0,s0,0x4
   12d5c:	8652                	mv	a2,s4
   12d5e:	953e                	add	a0,a0,a5
   12d60:	0405                	addi	s0,s0,1
   12d62:	bdffe0ef          	jal	ra,11940 <pop_arg>
   12d66:	fc9418e3          	bne	s0,s1,12d36 <printf_core+0x64e>
   12d6a:	4905                	li	s2,1
   12d6c:	b929                	j	12986 <printf_core+0x29e>

0000000000012d6e <vfprintf>:
   12d6e:	7149                	addi	sp,sp,-368
   12d70:	fa5a                	sd	s6,304(sp)
   12d72:	f65e                	sd	s7,296(sp)
   12d74:	f262                	sd	s8,288(sp)
   12d76:	08010b93          	addi	s7,sp,128
   12d7a:	00810c13          	addi	s8,sp,8
   12d7e:	8b0a                	mv	s6,sp
   12d80:	f2a2                	sd	s0,352(sp)
   12d82:	e032                	sd	a2,0(sp)
   12d84:	842a                	mv	s0,a0
   12d86:	8762                	mv	a4,s8
   12d88:	86de                	mv	a3,s7
   12d8a:	865a                	mv	a2,s6
   12d8c:	4501                	li	a0,0
   12d8e:	eea6                	sd	s1,344(sp)
   12d90:	fe56                	sd	s5,312(sp)
   12d92:	f686                	sd	ra,360(sp)
   12d94:	eaca                	sd	s2,336(sp)
   12d96:	e6ce                	sd	s3,328(sp)
   12d98:	e2d2                	sd	s4,320(sp)
   12d9a:	8aae                	mv	s5,a1
   12d9c:	e402                	sd	zero,8(sp)
   12d9e:	e802                	sd	zero,16(sp)
   12da0:	ec02                	sd	zero,24(sp)
   12da2:	f002                	sd	zero,32(sp)
   12da4:	f402                	sd	zero,40(sp)
   12da6:	943ff0ef          	jal	ra,126e8 <printf_core>
   12daa:	54fd                	li	s1,-1
   12dac:	0a054363          	bltz	a0,12e52 <vfprintf+0xe4>
   12db0:	08c42783          	lw	a5,140(s0)
   12db4:	4981                	li	s3,0
   12db6:	0007c663          	bltz	a5,12dc2 <vfprintf+0x54>
   12dba:	8522                	mv	a0,s0
   12dbc:	28b000ef          	jal	ra,13846 <__lockfile>
   12dc0:	89aa                	mv	s3,a0
   12dc2:	401c                	lw	a5,0(s0)
   12dc4:	08842703          	lw	a4,136(s0)
   12dc8:	0207fa13          	andi	s4,a5,32
   12dcc:	00e04563          	bgtz	a4,12dd6 <vfprintf+0x68>
   12dd0:	fdf7f793          	andi	a5,a5,-33
   12dd4:	c01c                	sw	a5,0(s0)
   12dd6:	703c                	ld	a5,96(s0)
   12dd8:	ebd1                	bnez	a5,12e6c <vfprintf+0xfe>
   12dda:	181c                	addi	a5,sp,48
   12ddc:	05843903          	ld	s2,88(s0)
   12de0:	ec3c                	sd	a5,88(s0)
   12de2:	05000793          	li	a5,80
   12de6:	f03c                	sd	a5,96(s0)
   12de8:	02043023          	sd	zero,32(s0)
   12dec:	02043c23          	sd	zero,56(s0)
   12df0:	02043423          	sd	zero,40(s0)
   12df4:	8522                	mv	a0,s0
   12df6:	39d000ef          	jal	ra,13992 <__towrite>
   12dfa:	54fd                	li	s1,-1
   12dfc:	e909                	bnez	a0,12e0e <vfprintf+0xa0>
   12dfe:	8762                	mv	a4,s8
   12e00:	86de                	mv	a3,s7
   12e02:	865a                	mv	a2,s6
   12e04:	85d6                	mv	a1,s5
   12e06:	8522                	mv	a0,s0
   12e08:	8e1ff0ef          	jal	ra,126e8 <printf_core>
   12e0c:	84aa                	mv	s1,a0
   12e0e:	02090463          	beqz	s2,12e36 <vfprintf+0xc8>
   12e12:	643c                	ld	a5,72(s0)
   12e14:	4601                	li	a2,0
   12e16:	4581                	li	a1,0
   12e18:	8522                	mv	a0,s0
   12e1a:	9782                	jalr	a5
   12e1c:	741c                	ld	a5,40(s0)
   12e1e:	e391                	bnez	a5,12e22 <vfprintf+0xb4>
   12e20:	54fd                	li	s1,-1
   12e22:	05243c23          	sd	s2,88(s0)
   12e26:	06043023          	sd	zero,96(s0)
   12e2a:	02043023          	sd	zero,32(s0)
   12e2e:	02043c23          	sd	zero,56(s0)
   12e32:	02043423          	sd	zero,40(s0)
   12e36:	401c                	lw	a5,0(s0)
   12e38:	0207f713          	andi	a4,a5,32
   12e3c:	c311                	beqz	a4,12e40 <vfprintf+0xd2>
   12e3e:	54fd                	li	s1,-1
   12e40:	00fa6a33          	or	s4,s4,a5
   12e44:	01442023          	sw	s4,0(s0)
   12e48:	00098563          	beqz	s3,12e52 <vfprintf+0xe4>
   12e4c:	8522                	mv	a0,s0
   12e4e:	295000ef          	jal	ra,138e2 <__unlockfile>
   12e52:	70b6                	ld	ra,360(sp)
   12e54:	7416                	ld	s0,352(sp)
   12e56:	6956                	ld	s2,336(sp)
   12e58:	69b6                	ld	s3,328(sp)
   12e5a:	6a16                	ld	s4,320(sp)
   12e5c:	7af2                	ld	s5,312(sp)
   12e5e:	7b52                	ld	s6,304(sp)
   12e60:	7bb2                	ld	s7,296(sp)
   12e62:	7c12                	ld	s8,288(sp)
   12e64:	8526                	mv	a0,s1
   12e66:	64f6                	ld	s1,344(sp)
   12e68:	6175                	addi	sp,sp,368
   12e6a:	8082                	ret
   12e6c:	02043903          	ld	s2,32(s0)
   12e70:	f80902e3          	beqz	s2,12df4 <vfprintf+0x86>
   12e74:	4901                	li	s2,0
   12e76:	b761                	j	12dfe <vfprintf+0x90>

0000000000012e78 <memcpy>:
   12e78:	0035f793          	andi	a5,a1,3
   12e7c:	40078363          	beqz	a5,13282 <memcpy+0x40a>
   12e80:	22060b63          	beqz	a2,130b6 <memcpy+0x23e>
   12e84:	8e2a                	mv	t3,a0
   12e86:	a019                	j	12e8c <memcpy+0x14>
   12e88:	22060663          	beqz	a2,130b4 <memcpy+0x23c>
   12e8c:	0005c703          	lbu	a4,0(a1) # ffffffff80000000 <__BSS_END__+0xffffffff7ffe7448>
   12e90:	0585                	addi	a1,a1,1
   12e92:	0035f793          	andi	a5,a1,3
   12e96:	00ee0023          	sb	a4,0(t3) # 3b9ad000 <__BSS_END__+0x3b994448>
   12e9a:	167d                	addi	a2,a2,-1
   12e9c:	0e05                	addi	t3,t3,1
   12e9e:	f7ed                	bnez	a5,12e88 <memcpy+0x10>
   12ea0:	003e7693          	andi	a3,t3,3
   12ea4:	87f2                	mv	a5,t3
   12ea6:	20068963          	beqz	a3,130b8 <memcpy+0x240>
   12eaa:	7139                	addi	sp,sp,-64
   12eac:	fc22                	sd	s0,56(sp)
   12eae:	f826                	sd	s1,48(sp)
   12eb0:	f44a                	sd	s2,40(sp)
   12eb2:	f04e                	sd	s3,32(sp)
   12eb4:	ec52                	sd	s4,24(sp)
   12eb6:	e856                	sd	s5,16(sp)
   12eb8:	e45a                	sd	s6,8(sp)
   12eba:	e05e                	sd	s7,0(sp)
   12ebc:	47fd                	li	a5,31
   12ebe:	0ac7f763          	bgeu	a5,a2,12f6c <memcpy+0xf4>
   12ec2:	4709                	li	a4,2
   12ec4:	0005c803          	lbu	a6,0(a1)
   12ec8:	419c                	lw	a5,0(a1)
   12eca:	30e68f63          	beq	a3,a4,131e8 <memcpy+0x370>
   12ece:	470d                	li	a4,3
   12ed0:	28e68863          	beq	a3,a4,13160 <memcpy+0x2e8>
   12ed4:	0015c883          	lbu	a7,1(a1)
   12ed8:	0025c683          	lbu	a3,2(a1)
   12edc:	fec60713          	addi	a4,a2,-20
   12ee0:	ff077393          	andi	t2,a4,-16
   12ee4:	058d                	addi	a1,a1,3
   12ee6:	003e0413          	addi	s0,t3,3
   12eea:	01338913          	addi	s2,t2,19
   12eee:	00475493          	srli	s1,a4,0x4
   12ef2:	010e0023          	sb	a6,0(t3)
   12ef6:	011e00a3          	sb	a7,1(t3)
   12efa:	00de0123          	sb	a3,2(t3)
   12efe:	9972                	add	s2,s2,t3
   12f00:	832e                	mv	t1,a1
   12f02:	8722                	mv	a4,s0
   12f04:	00132883          	lw	a7,1(t1)
   12f08:	00532803          	lw	a6,5(t1)
   12f0c:	00932683          	lw	a3,9(t1)
   12f10:	0187de1b          	srliw	t3,a5,0x18
   12f14:	00d32783          	lw	a5,13(t1)
   12f18:	0088929b          	slliw	t0,a7,0x8
   12f1c:	00881f9b          	slliw	t6,a6,0x8
   12f20:	00869f1b          	slliw	t5,a3,0x8
   12f24:	0188d89b          	srliw	a7,a7,0x18
   12f28:	0188581b          	srliw	a6,a6,0x18
   12f2c:	0186d69b          	srliw	a3,a3,0x18
   12f30:	00879e9b          	slliw	t4,a5,0x8
   12f34:	005e6e33          	or	t3,t3,t0
   12f38:	01f8e8b3          	or	a7,a7,t6
   12f3c:	01e86833          	or	a6,a6,t5
   12f40:	01d6e6b3          	or	a3,a3,t4
   12f44:	01c72023          	sw	t3,0(a4) # 2000 <exit-0xe120>
   12f48:	01172223          	sw	a7,4(a4)
   12f4c:	01072423          	sw	a6,8(a4)
   12f50:	c754                	sw	a3,12(a4)
   12f52:	0741                	addi	a4,a4,16
   12f54:	0341                	addi	t1,t1,16
   12f56:	fb2717e3          	bne	a4,s2,12f04 <memcpy+0x8c>
   12f5a:	00148793          	addi	a5,s1,1
   12f5e:	0792                	slli	a5,a5,0x4
   12f60:	1635                	addi	a2,a2,-19
   12f62:	40760633          	sub	a2,a2,t2
   12f66:	00f40e33          	add	t3,s0,a5
   12f6a:	95be                	add	a1,a1,a5
   12f6c:	01067793          	andi	a5,a2,16
   12f70:	00867713          	andi	a4,a2,8
   12f74:	00467813          	andi	a6,a2,4
   12f78:	00267693          	andi	a3,a2,2
   12f7c:	8a05                	andi	a2,a2,1
   12f7e:	34078163          	beqz	a5,132c0 <memcpy+0x448>
   12f82:	00e5c783          	lbu	a5,14(a1)
   12f86:	0005cb83          	lbu	s7,0(a1)
   12f8a:	0015cb03          	lbu	s6,1(a1)
   12f8e:	0025ca83          	lbu	s5,2(a1)
   12f92:	0035ca03          	lbu	s4,3(a1)
   12f96:	0045c983          	lbu	s3,4(a1)
   12f9a:	0055c903          	lbu	s2,5(a1)
   12f9e:	0065c483          	lbu	s1,6(a1)
   12fa2:	0075c403          	lbu	s0,7(a1)
   12fa6:	0085c383          	lbu	t2,8(a1)
   12faa:	0095c283          	lbu	t0,9(a1)
   12fae:	00a5cf83          	lbu	t6,10(a1)
   12fb2:	00b5cf03          	lbu	t5,11(a1)
   12fb6:	00c5ce83          	lbu	t4,12(a1)
   12fba:	00d5c303          	lbu	t1,13(a1)
   12fbe:	00f5c883          	lbu	a7,15(a1)
   12fc2:	00fe0723          	sb	a5,14(t3)
   12fc6:	017e0023          	sb	s7,0(t3)
   12fca:	016e00a3          	sb	s6,1(t3)
   12fce:	015e0123          	sb	s5,2(t3)
   12fd2:	014e01a3          	sb	s4,3(t3)
   12fd6:	013e0223          	sb	s3,4(t3)
   12fda:	012e02a3          	sb	s2,5(t3)
   12fde:	009e0323          	sb	s1,6(t3)
   12fe2:	008e03a3          	sb	s0,7(t3)
   12fe6:	007e0423          	sb	t2,8(t3)
   12fea:	005e04a3          	sb	t0,9(t3)
   12fee:	01fe0523          	sb	t6,10(t3)
   12ff2:	01ee05a3          	sb	t5,11(t3)
   12ff6:	01de0623          	sb	t4,12(t3)
   12ffa:	006e06a3          	sb	t1,13(t3)
   12ffe:	05c1                	addi	a1,a1,16
   13000:	010e0793          	addi	a5,t3,16
   13004:	011e07a3          	sb	a7,15(t3)
   13008:	26070b63          	beqz	a4,1327e <memcpy+0x406>
   1300c:	0065c703          	lbu	a4,6(a1)
   13010:	0005c283          	lbu	t0,0(a1)
   13014:	0015cf83          	lbu	t6,1(a1)
   13018:	0025cf03          	lbu	t5,2(a1)
   1301c:	0035ce83          	lbu	t4,3(a1)
   13020:	0045ce03          	lbu	t3,4(a1)
   13024:	0055c303          	lbu	t1,5(a1)
   13028:	0075c883          	lbu	a7,7(a1)
   1302c:	00e78323          	sb	a4,6(a5)
   13030:	00578023          	sb	t0,0(a5)
   13034:	01f780a3          	sb	t6,1(a5)
   13038:	01e78123          	sb	t5,2(a5)
   1303c:	01d781a3          	sb	t4,3(a5)
   13040:	01c78223          	sb	t3,4(a5)
   13044:	006782a3          	sb	t1,5(a5)
   13048:	05a1                	addi	a1,a1,8
   1304a:	00878713          	addi	a4,a5,8
   1304e:	011783a3          	sb	a7,7(a5)
   13052:	26080563          	beqz	a6,132bc <memcpy+0x444>
   13056:	0025c783          	lbu	a5,2(a1)
   1305a:	0005c303          	lbu	t1,0(a1)
   1305e:	0015c883          	lbu	a7,1(a1)
   13062:	0035c803          	lbu	a6,3(a1)
   13066:	00f70123          	sb	a5,2(a4)
   1306a:	00670023          	sb	t1,0(a4)
   1306e:	011700a3          	sb	a7,1(a4)
   13072:	0591                	addi	a1,a1,4
   13074:	00470793          	addi	a5,a4,4
   13078:	010701a3          	sb	a6,3(a4)
   1307c:	1e068f63          	beqz	a3,1327a <memcpy+0x402>
   13080:	0005c703          	lbu	a4,0(a1)
   13084:	0015c683          	lbu	a3,1(a1)
   13088:	0589                	addi	a1,a1,2
   1308a:	00e78023          	sb	a4,0(a5)
   1308e:	00d780a3          	sb	a3,1(a5)
   13092:	00278713          	addi	a4,a5,2
   13096:	c609                	beqz	a2,130a0 <memcpy+0x228>
   13098:	0005c783          	lbu	a5,0(a1)
   1309c:	00f70023          	sb	a5,0(a4)
   130a0:	7462                	ld	s0,56(sp)
   130a2:	74c2                	ld	s1,48(sp)
   130a4:	7922                	ld	s2,40(sp)
   130a6:	7982                	ld	s3,32(sp)
   130a8:	6a62                	ld	s4,24(sp)
   130aa:	6ac2                	ld	s5,16(sp)
   130ac:	6b22                	ld	s6,8(sp)
   130ae:	6b82                	ld	s7,0(sp)
   130b0:	6121                	addi	sp,sp,64
   130b2:	8082                	ret
   130b4:	8082                	ret
   130b6:	8082                	ret
   130b8:	473d                	li	a4,15
   130ba:	04c77963          	bgeu	a4,a2,1310c <memcpy+0x294>
   130be:	01c5e733          	or	a4,a1,t3
   130c2:	8b1d                	andi	a4,a4,7
   130c4:	ff060e93          	addi	t4,a2,-16
   130c8:	1a071f63          	bnez	a4,13286 <memcpy+0x40e>
   130cc:	010eb713          	sltiu	a4,t4,16
   130d0:	00174713          	xori	a4,a4,1
   130d4:	0ff77713          	zext.b	a4,a4
   130d8:	1a070763          	beqz	a4,13286 <memcpy+0x40e>
   130dc:	004ede93          	srli	t4,t4,0x4
   130e0:	001e8313          	addi	t1,t4,1
   130e4:	872e                	mv	a4,a1
   130e6:	00873883          	ld	a7,8(a4)
   130ea:	00073803          	ld	a6,0(a4)
   130ee:	0685                	addi	a3,a3,1
   130f0:	0117b423          	sd	a7,8(a5)
   130f4:	0107b023          	sd	a6,0(a5)
   130f8:	0741                	addi	a4,a4,16
   130fa:	07c1                	addi	a5,a5,16
   130fc:	fe66e5e3          	bltu	a3,t1,130e6 <memcpy+0x26e>
   13100:	001e8793          	addi	a5,t4,1
   13104:	0792                	slli	a5,a5,0x4
   13106:	8a3d                	andi	a2,a2,15
   13108:	9e3e                	add	t3,t3,a5
   1310a:	95be                	add	a1,a1,a5
   1310c:	00867693          	andi	a3,a2,8
   13110:	00467713          	andi	a4,a2,4
   13114:	00267793          	andi	a5,a2,2
   13118:	8a05                	andi	a2,a2,1
   1311a:	ca91                	beqz	a3,1312e <memcpy+0x2b6>
   1311c:	0005a803          	lw	a6,0(a1)
   13120:	41d4                	lw	a3,4(a1)
   13122:	0e21                	addi	t3,t3,8
   13124:	05a1                	addi	a1,a1,8
   13126:	ff0e2c23          	sw	a6,-8(t3)
   1312a:	fede2e23          	sw	a3,-4(t3)
   1312e:	c711                	beqz	a4,1313a <memcpy+0x2c2>
   13130:	4198                	lw	a4,0(a1)
   13132:	0e11                	addi	t3,t3,4
   13134:	0591                	addi	a1,a1,4
   13136:	feee2e23          	sw	a4,-4(t3)
   1313a:	18078563          	beqz	a5,132c4 <memcpy+0x44c>
   1313e:	0005c783          	lbu	a5,0(a1)
   13142:	0015c703          	lbu	a4,1(a1)
   13146:	0589                	addi	a1,a1,2
   13148:	00fe0023          	sb	a5,0(t3)
   1314c:	00ee00a3          	sb	a4,1(t3)
   13150:	002e0793          	addi	a5,t3,2
   13154:	d22d                	beqz	a2,130b6 <memcpy+0x23e>
   13156:	0005c703          	lbu	a4,0(a1)
   1315a:	00e78023          	sb	a4,0(a5)
   1315e:	8082                	ret
   13160:	fec60713          	addi	a4,a2,-20
   13164:	ff077413          	andi	s0,a4,-16
   13168:	0585                	addi	a1,a1,1
   1316a:	001e0493          	addi	s1,t3,1
   1316e:	01140393          	addi	t2,s0,17
   13172:	00475913          	srli	s2,a4,0x4
   13176:	010e0023          	sb	a6,0(t3)
   1317a:	93f2                	add	t2,t2,t3
   1317c:	832e                	mv	t1,a1
   1317e:	8726                	mv	a4,s1
   13180:	00332883          	lw	a7,3(t1)
   13184:	00732803          	lw	a6,7(t1)
   13188:	00b32683          	lw	a3,11(t1)
   1318c:	0087de1b          	srliw	t3,a5,0x8
   13190:	00f32783          	lw	a5,15(t1)
   13194:	0188929b          	slliw	t0,a7,0x18
   13198:	01881f9b          	slliw	t6,a6,0x18
   1319c:	01869f1b          	slliw	t5,a3,0x18
   131a0:	0088d89b          	srliw	a7,a7,0x8
   131a4:	0088581b          	srliw	a6,a6,0x8
   131a8:	0086d69b          	srliw	a3,a3,0x8
   131ac:	01879e9b          	slliw	t4,a5,0x18
   131b0:	005e6e33          	or	t3,t3,t0
   131b4:	01f8e8b3          	or	a7,a7,t6
   131b8:	01e86833          	or	a6,a6,t5
   131bc:	01d6e6b3          	or	a3,a3,t4
   131c0:	01c72023          	sw	t3,0(a4)
   131c4:	01172223          	sw	a7,4(a4)
   131c8:	01072423          	sw	a6,8(a4)
   131cc:	c754                	sw	a3,12(a4)
   131ce:	0741                	addi	a4,a4,16
   131d0:	0341                	addi	t1,t1,16
   131d2:	fa7717e3          	bne	a4,t2,13180 <memcpy+0x308>
   131d6:	00190793          	addi	a5,s2,1
   131da:	0792                	slli	a5,a5,0x4
   131dc:	163d                	addi	a2,a2,-17
   131de:	8e01                	sub	a2,a2,s0
   131e0:	00f48e33          	add	t3,s1,a5
   131e4:	95be                	add	a1,a1,a5
   131e6:	b359                	j	12f6c <memcpy+0xf4>
   131e8:	0015c683          	lbu	a3,1(a1)
   131ec:	fec60713          	addi	a4,a2,-20
   131f0:	ff077393          	andi	t2,a4,-16
   131f4:	0589                	addi	a1,a1,2
   131f6:	002e0413          	addi	s0,t3,2
   131fa:	01238913          	addi	s2,t2,18
   131fe:	00475493          	srli	s1,a4,0x4
   13202:	010e0023          	sb	a6,0(t3)
   13206:	00de00a3          	sb	a3,1(t3)
   1320a:	9972                	add	s2,s2,t3
   1320c:	832e                	mv	t1,a1
   1320e:	8722                	mv	a4,s0
   13210:	00232883          	lw	a7,2(t1)
   13214:	00632803          	lw	a6,6(t1)
   13218:	00a32683          	lw	a3,10(t1)
   1321c:	0107de1b          	srliw	t3,a5,0x10
   13220:	00e32783          	lw	a5,14(t1)
   13224:	0108929b          	slliw	t0,a7,0x10
   13228:	01081f9b          	slliw	t6,a6,0x10
   1322c:	01069f1b          	slliw	t5,a3,0x10
   13230:	0108d89b          	srliw	a7,a7,0x10
   13234:	0108581b          	srliw	a6,a6,0x10
   13238:	0106d69b          	srliw	a3,a3,0x10
   1323c:	01079e9b          	slliw	t4,a5,0x10
   13240:	005e6e33          	or	t3,t3,t0
   13244:	01f8e8b3          	or	a7,a7,t6
   13248:	01e86833          	or	a6,a6,t5
   1324c:	01d6e6b3          	or	a3,a3,t4
   13250:	01c72023          	sw	t3,0(a4)
   13254:	01172223          	sw	a7,4(a4)
   13258:	01072423          	sw	a6,8(a4)
   1325c:	c754                	sw	a3,12(a4)
   1325e:	0741                	addi	a4,a4,16
   13260:	0341                	addi	t1,t1,16
   13262:	fb2717e3          	bne	a4,s2,13210 <memcpy+0x398>
   13266:	00148793          	addi	a5,s1,1
   1326a:	0792                	slli	a5,a5,0x4
   1326c:	1639                	addi	a2,a2,-18
   1326e:	40760633          	sub	a2,a2,t2
   13272:	00f40e33          	add	t3,s0,a5
   13276:	95be                	add	a1,a1,a5
   13278:	b9d5                	j	12f6c <memcpy+0xf4>
   1327a:	873e                	mv	a4,a5
   1327c:	bd29                	j	13096 <memcpy+0x21e>
   1327e:	873e                	mv	a4,a5
   13280:	bbc9                	j	13052 <memcpy+0x1da>
   13282:	8e2a                	mv	t3,a0
   13284:	b931                	j	12ea0 <memcpy+0x28>
   13286:	004ede93          	srli	t4,t4,0x4
   1328a:	001e8f13          	addi	t5,t4,1
   1328e:	0f12                	slli	t5,t5,0x4
   13290:	9f2e                	add	t5,t5,a1
   13292:	87ae                	mv	a5,a1
   13294:	8772                	mv	a4,t3
   13296:	0007a303          	lw	t1,0(a5)
   1329a:	0047a883          	lw	a7,4(a5)
   1329e:	0087a803          	lw	a6,8(a5)
   132a2:	47d4                	lw	a3,12(a5)
   132a4:	00672023          	sw	t1,0(a4)
   132a8:	01172223          	sw	a7,4(a4)
   132ac:	01072423          	sw	a6,8(a4)
   132b0:	c754                	sw	a3,12(a4)
   132b2:	07c1                	addi	a5,a5,16
   132b4:	0741                	addi	a4,a4,16
   132b6:	feff10e3          	bne	t5,a5,13296 <memcpy+0x41e>
   132ba:	b599                	j	13100 <memcpy+0x288>
   132bc:	87ba                	mv	a5,a4
   132be:	bb7d                	j	1307c <memcpy+0x204>
   132c0:	87f2                	mv	a5,t3
   132c2:	b399                	j	13008 <memcpy+0x190>
   132c4:	87f2                	mv	a5,t3
   132c6:	b579                	j	13154 <memcpy+0x2dc>

00000000000132c8 <memset>:
   132c8:	c679                	beqz	a2,13396 <memset+0xce>
   132ca:	0ff5f793          	zext.b	a5,a1
   132ce:	00f50023          	sb	a5,0(a0)
   132d2:	00c50733          	add	a4,a0,a2
   132d6:	fef70fa3          	sb	a5,-1(a4)
   132da:	4689                	li	a3,2
   132dc:	0ac6fd63          	bgeu	a3,a2,13396 <memset+0xce>
   132e0:	00f500a3          	sb	a5,1(a0)
   132e4:	00f50123          	sb	a5,2(a0)
   132e8:	fef70f23          	sb	a5,-2(a4)
   132ec:	fef70ea3          	sb	a5,-3(a4)
   132f0:	4699                	li	a3,6
   132f2:	0ac6f263          	bgeu	a3,a2,13396 <memset+0xce>
   132f6:	00f501a3          	sb	a5,3(a0)
   132fa:	fef70e23          	sb	a5,-4(a4)
   132fe:	46a1                	li	a3,8
   13300:	08c6fb63          	bgeu	a3,a2,13396 <memset+0xce>
   13304:	0ff5f593          	zext.b	a1,a1
   13308:	0085979b          	slliw	a5,a1,0x8
   1330c:	40a00733          	neg	a4,a0
   13310:	8b0d                	andi	a4,a4,3
   13312:	9fad                	addw	a5,a5,a1
   13314:	8e19                	sub	a2,a2,a4
   13316:	0107959b          	slliw	a1,a5,0x10
   1331a:	9fad                	addw	a5,a5,a1
   1331c:	972a                	add	a4,a4,a0
   1331e:	9a71                	andi	a2,a2,-4
   13320:	c31c                	sw	a5,0(a4)
   13322:	00c705b3          	add	a1,a4,a2
   13326:	fef5ae23          	sw	a5,-4(a1)
   1332a:	06c6f663          	bgeu	a3,a2,13396 <memset+0xce>
   1332e:	c35c                	sw	a5,4(a4)
   13330:	c71c                	sw	a5,8(a4)
   13332:	fef5aa23          	sw	a5,-12(a1)
   13336:	fef5ac23          	sw	a5,-8(a1)
   1333a:	46e1                	li	a3,24
   1333c:	04c6fd63          	bgeu	a3,a2,13396 <memset+0xce>
   13340:	00477813          	andi	a6,a4,4
   13344:	c75c                	sw	a5,12(a4)
   13346:	cb1c                	sw	a5,16(a4)
   13348:	cb5c                	sw	a5,20(a4)
   1334a:	cf1c                	sw	a5,24(a4)
   1334c:	0861                	addi	a6,a6,24
   1334e:	02079893          	slli	a7,a5,0x20
   13352:	02079693          	slli	a3,a5,0x20
   13356:	0208d893          	srli	a7,a7,0x20
   1335a:	fef5a223          	sw	a5,-28(a1)
   1335e:	fef5a423          	sw	a5,-24(a1)
   13362:	fef5a623          	sw	a5,-20(a1)
   13366:	fef5a823          	sw	a5,-16(a1)
   1336a:	41060633          	sub	a2,a2,a6
   1336e:	47fd                	li	a5,31
   13370:	9742                	add	a4,a4,a6
   13372:	0116e6b3          	or	a3,a3,a7
   13376:	02c7f063          	bgeu	a5,a2,13396 <memset+0xce>
   1337a:	1601                	addi	a2,a2,-32
   1337c:	fe067793          	andi	a5,a2,-32
   13380:	02078793          	addi	a5,a5,32
   13384:	97ba                	add	a5,a5,a4
   13386:	e314                	sd	a3,0(a4)
   13388:	e714                	sd	a3,8(a4)
   1338a:	eb14                	sd	a3,16(a4)
   1338c:	ef14                	sd	a3,24(a4)
   1338e:	02070713          	addi	a4,a4,32
   13392:	fef71ae3          	bne	a4,a5,13386 <memset+0xbe>
   13396:	8082                	ret

0000000000013398 <strnlen>:
   13398:	1101                	addi	sp,sp,-32
   1339a:	e822                	sd	s0,16(sp)
   1339c:	862e                	mv	a2,a1
   1339e:	842e                	mv	s0,a1
   133a0:	4581                	li	a1,0
   133a2:	e426                	sd	s1,8(sp)
   133a4:	ec06                	sd	ra,24(sp)
   133a6:	84aa                	mv	s1,a0
   133a8:	724000ef          	jal	ra,13acc <memchr>
   133ac:	c519                	beqz	a0,133ba <strnlen+0x22>
   133ae:	60e2                	ld	ra,24(sp)
   133b0:	6442                	ld	s0,16(sp)
   133b2:	8d05                	sub	a0,a0,s1
   133b4:	64a2                	ld	s1,8(sp)
   133b6:	6105                	addi	sp,sp,32
   133b8:	8082                	ret
   133ba:	60e2                	ld	ra,24(sp)
   133bc:	8522                	mv	a0,s0
   133be:	6442                	ld	s0,16(sp)
   133c0:	64a2                	ld	s1,8(sp)
   133c2:	6105                	addi	sp,sp,32
   133c4:	8082                	ret

00000000000133c6 <__lock>:
   133c6:	9cb18603          	lb	a2,-1589(gp) # 181cb <__libc+0x3>
   133ca:	872a                	mv	a4,a0
   133cc:	c269                	beqz	a2,1348e <__lock+0xc8>
   133ce:	800006b7          	lui	a3,0x80000
   133d2:	4581                	li	a1,0
   133d4:	0685                	addi	a3,a3,1
   133d6:	160727af          	lr.w.aqrl	a5,(a4)
   133da:	00b79563          	bne	a5,a1,133e4 <__lock+0x1e>
   133de:	1ed7252f          	sc.w.aqrl	a0,a3,(a4)
   133e2:	f975                	bnez	a0,133d6 <__lock+0x10>
   133e4:	2781                	sext.w	a5,a5
   133e6:	00065463          	bgez	a2,133ee <__lock+0x28>
   133ea:	9c0185a3          	sb	zero,-1589(gp) # 181cb <__libc+0x3>
   133ee:	c3c5                	beqz	a5,1348e <__lock+0xc8>
   133f0:	800006b7          	lui	a3,0x80000
   133f4:	45a9                	li	a1,10
   133f6:	fff6c813          	not	a6,a3
   133fa:	0016861b          	addiw	a2,a3,1
   133fe:	86be                	mv	a3,a5
   13400:	0007d463          	bgez	a5,13408 <__lock+0x42>
   13404:	00f806bb          	addw	a3,a6,a5
   13408:	00d6053b          	addw	a0,a2,a3
   1340c:	160727af          	lr.w.aqrl	a5,(a4)
   13410:	00d79663          	bne	a5,a3,1341c <__lock+0x56>
   13414:	1ea728af          	sc.w.aqrl	a7,a0,(a4)
   13418:	fe089ae3          	bnez	a7,1340c <__lock+0x46>
   1341c:	2781                	sext.w	a5,a5
   1341e:	06f68863          	beq	a3,a5,1348e <__lock+0xc8>
   13422:	35fd                	addiw	a1,a1,-1
   13424:	fde9                	bnez	a1,133fe <__lock+0x38>
   13426:	431c                	lw	a5,0(a4)
   13428:	0007861b          	sext.w	a2,a5
   1342c:	2785                	addiw	a5,a5,1
   1342e:	160726af          	lr.w.aqrl	a3,(a4)
   13432:	00c69563          	bne	a3,a2,1343c <__lock+0x76>
   13436:	1ef725af          	sc.w.aqrl	a1,a5,(a4)
   1343a:	f9f5                	bnez	a1,1342e <__lock+0x68>
   1343c:	2681                	sext.w	a3,a3
   1343e:	fed614e3          	bne	a2,a3,13426 <__lock+0x60>
   13442:	80000837          	lui	a6,0x80000
   13446:	fda00313          	li	t1,-38
   1344a:	fff84e13          	not	t3,a6
   1344e:	86be                	mv	a3,a5
   13450:	0207d363          	bgez	a5,13476 <__lock+0xb0>
   13454:	06200893          	li	a7,98
   13458:	853a                	mv	a0,a4
   1345a:	08000593          	li	a1,128
   1345e:	863e                	mv	a2,a5
   13460:	4681                	li	a3,0
   13462:	00000073          	ecall
   13466:	00651663          	bne	a0,t1,13472 <__lock+0xac>
   1346a:	853a                	mv	a0,a4
   1346c:	4581                	li	a1,0
   1346e:	00000073          	ecall
   13472:	00fe06bb          	addw	a3,t3,a5
   13476:	00d8063b          	addw	a2,a6,a3
   1347a:	160727af          	lr.w.aqrl	a5,(a4)
   1347e:	00d79563          	bne	a5,a3,13488 <__lock+0xc2>
   13482:	1ec725af          	sc.w.aqrl	a1,a2,(a4)
   13486:	f9f5                	bnez	a1,1347a <__lock+0xb4>
   13488:	2781                	sext.w	a5,a5
   1348a:	fcf692e3          	bne	a3,a5,1344e <__lock+0x88>
   1348e:	8082                	ret

0000000000013490 <__unlock>:
   13490:	4118                	lw	a4,0(a0)
   13492:	87aa                	mv	a5,a0
   13494:	04075a63          	bgez	a4,134e8 <__unlock+0x58>
   13498:	800005b7          	lui	a1,0x80000
   1349c:	fff5c593          	not	a1,a1
   134a0:	4398                	lw	a4,0(a5)
   134a2:	0007069b          	sext.w	a3,a4
   134a6:	9f2d                	addw	a4,a4,a1
   134a8:	1607a62f          	lr.w.aqrl	a2,(a5)
   134ac:	00d61563          	bne	a2,a3,134b6 <__unlock+0x26>
   134b0:	1ee7a52f          	sc.w.aqrl	a0,a4,(a5)
   134b4:	f975                	bnez	a0,134a8 <__unlock+0x18>
   134b6:	0006071b          	sext.w	a4,a2
   134ba:	fee693e3          	bne	a3,a4,134a0 <__unlock+0x10>
   134be:	80000737          	lui	a4,0x80000
   134c2:	0705                	addi	a4,a4,1
   134c4:	02e68263          	beq	a3,a4,134e8 <__unlock+0x58>
   134c8:	06200893          	li	a7,98
   134cc:	853e                	mv	a0,a5
   134ce:	08100593          	li	a1,129
   134d2:	4605                	li	a2,1
   134d4:	00000073          	ecall
   134d8:	fda00713          	li	a4,-38
   134dc:	00e51663          	bne	a0,a4,134e8 <__unlock+0x58>
   134e0:	853e                	mv	a0,a5
   134e2:	4585                	li	a1,1
   134e4:	00000073          	ecall
   134e8:	8082                	ret

00000000000134ea <__init_tp>:
   134ea:	1141                	addi	sp,sp,-16
   134ec:	e022                	sd	s0,0(sp)
   134ee:	e406                	sd	ra,8(sp)
   134f0:	842a                	mv	s0,a0
   134f2:	e108                	sd	a0,0(a0)
   134f4:	0c850513          	addi	a0,a0,200
   134f8:	662000ef          	jal	ra,13b5a <__set_thread_area>
   134fc:	02054f63          	bltz	a0,1353a <__init_tp+0x50>
   13500:	e501                	bnez	a0,13508 <__init_tp+0x1e>
   13502:	4785                	li	a5,1
   13504:	9cf18423          	sb	a5,-1592(gp) # 181c8 <__libc>
   13508:	4789                	li	a5,2
   1350a:	d41c                	sw	a5,40(s0)
   1350c:	06000893          	li	a7,96
   13510:	21818513          	addi	a0,gp,536 # 18a18 <__thread_list_lock>
   13514:	00000073          	ecall
   13518:	a0018793          	addi	a5,gp,-1536 # 18200 <__libc+0x38>
   1351c:	ec5c                	sd	a5,152(s0)
   1351e:	07840793          	addi	a5,s0,120
   13522:	fc3c                	sd	a5,120(s0)
   13524:	9b81b783          	ld	a5,-1608(gp) # 181b8 <__sysinfo>
   13528:	d008                	sw	a0,32(s0)
   1352a:	ec1c                	sd	a5,24(s0)
   1352c:	e400                	sd	s0,8(s0)
   1352e:	e800                	sd	s0,16(s0)
   13530:	4501                	li	a0,0
   13532:	60a2                	ld	ra,8(sp)
   13534:	6402                	ld	s0,0(sp)
   13536:	0141                	addi	sp,sp,16
   13538:	8082                	ret
   1353a:	557d                	li	a0,-1
   1353c:	bfdd                	j	13532 <__init_tp+0x48>

000000000001353e <__copy_tls>:
   1353e:	7139                	addi	sp,sp,-64
   13540:	ec4e                	sd	s3,24(sp)
   13542:	9c818993          	addi	s3,gp,-1592 # 181c8 <__libc>
   13546:	0289b783          	ld	a5,40(s3)
   1354a:	f426                	sd	s1,40(sp)
   1354c:	0189b483          	ld	s1,24(s3)
   13550:	078e                	slli	a5,a5,0x3
   13552:	f3800713          	li	a4,-200
   13556:	14e1                	addi	s1,s1,-8
   13558:	8c9d                	sub	s1,s1,a5
   1355a:	0209b783          	ld	a5,32(s3)
   1355e:	8f09                	sub	a4,a4,a0
   13560:	f04a                	sd	s2,32(sp)
   13562:	17fd                	addi	a5,a5,-1
   13564:	8ff9                	and	a5,a5,a4
   13566:	0109b903          	ld	s2,16(s3)
   1356a:	f822                	sd	s0,48(sp)
   1356c:	e456                	sd	s5,8(sp)
   1356e:	94aa                	add	s1,s1,a0
   13570:	00f50433          	add	s0,a0,a5
   13574:	6a85                	lui	s5,0x1
   13576:	e852                	sd	s4,16(sp)
   13578:	e05a                	sd	s6,0(sp)
   1357a:	fc06                	sd	ra,56(sp)
   1357c:	0c840b13          	addi	s6,s0,200
   13580:	00848a13          	addi	s4,s1,8
   13584:	800a8a93          	addi	s5,s5,-2048 # 800 <exit-0xf920>
   13588:	02091163          	bnez	s2,135aa <__copy_tls+0x6c>
   1358c:	0289b783          	ld	a5,40(s3)
   13590:	70e2                	ld	ra,56(sp)
   13592:	8522                	mv	a0,s0
   13594:	e09c                	sd	a5,0(s1)
   13596:	e064                	sd	s1,192(s0)
   13598:	7442                	ld	s0,48(sp)
   1359a:	74a2                	ld	s1,40(sp)
   1359c:	7902                	ld	s2,32(sp)
   1359e:	69e2                	ld	s3,24(sp)
   135a0:	6a42                	ld	s4,16(sp)
   135a2:	6aa2                	ld	s5,8(sp)
   135a4:	6b02                	ld	s6,0(sp)
   135a6:	6121                	addi	sp,sp,64
   135a8:	8082                	ret
   135aa:	02893783          	ld	a5,40(s2)
   135ae:	00893583          	ld	a1,8(s2)
   135b2:	0a21                	addi	s4,s4,8
   135b4:	97da                	add	a5,a5,s6
   135b6:	97d6                	add	a5,a5,s5
   135b8:	fefa3c23          	sd	a5,-8(s4)
   135bc:	02893503          	ld	a0,40(s2)
   135c0:	01093603          	ld	a2,16(s2)
   135c4:	955a                	add	a0,a0,s6
   135c6:	8b3ff0ef          	jal	ra,12e78 <memcpy>
   135ca:	00093903          	ld	s2,0(s2)
   135ce:	bf6d                	j	13588 <__copy_tls+0x4a>

00000000000135d0 <__init_tls>:
   135d0:	01853e83          	ld	t4,24(a0)
   135d4:	8f418313          	addi	t1,gp,-1804 # 180f4 <__default_stacksize>
   135d8:	02853803          	ld	a6,40(a0)
   135dc:	00032583          	lw	a1,0(t1)
   135e0:	1141                	addi	sp,sp,-16
   135e2:	6474e8b7          	lui	a7,0x6474e
   135e6:	e406                	sd	ra,8(sp)
   135e8:	e022                	sd	s0,0(sp)
   135ea:	87f6                	mv	a5,t4
   135ec:	4e01                	li	t3,0
   135ee:	4701                	li	a4,0
   135f0:	4681                	li	a3,0
   135f2:	4f99                	li	t6,6
   135f4:	4289                	li	t0,2
   135f6:	00005f17          	auipc	t5,0x5
   135fa:	b1af3f03          	ld	t5,-1254(t5) # 18110 <_GLOBAL_OFFSET_TABLE_+0x8>
   135fe:	439d                	li	t2,7
   13600:	55188893          	addi	a7,a7,1361 # 6474e551 <__BSS_END__+0x64735999>
   13604:	008000b7          	lui	ra,0x800
   13608:	08081c63          	bnez	a6,136a0 <__init_tls+0xd0>
   1360c:	000e0463          	beqz	t3,13614 <__init_tls+0x44>
   13610:	00b32023          	sw	a1,0(t1)
   13614:	37018793          	addi	a5,gp,880 # 18b70 <main_tls>
   13618:	9c818613          	addi	a2,gp,-1592 # 181c8 <__libc>
   1361c:	ce89                	beqz	a3,13636 <__init_tls+0x66>
   1361e:	6a8c                	ld	a1,16(a3)
   13620:	ea1c                	sd	a5,16(a2)
   13622:	972e                	add	a4,a4,a1
   13624:	e798                	sd	a4,8(a5)
   13626:	7298                	ld	a4,32(a3)
   13628:	eb98                	sd	a4,16(a5)
   1362a:	7698                	ld	a4,40(a3)
   1362c:	ef98                	sd	a4,24(a5)
   1362e:	7a98                	ld	a4,48(a3)
   13630:	f398                	sd	a4,32(a5)
   13632:	4705                	li	a4,1
   13634:	f618                	sd	a4,40(a2)
   13636:	0187b803          	ld	a6,24(a5)
   1363a:	6794                	ld	a3,8(a5)
   1363c:	738c                	ld	a1,32(a5)
   1363e:	00d80733          	add	a4,a6,a3
   13642:	fff58513          	addi	a0,a1,-1 # ffffffff7fffffff <__BSS_END__+0xffffffff7ffe7447>
   13646:	40e00733          	neg	a4,a4
   1364a:	8f69                	and	a4,a4,a0
   1364c:	8ee9                	and	a3,a3,a0
   1364e:	9742                	add	a4,a4,a6
   13650:	ef98                	sd	a4,24(a5)
   13652:	f794                	sd	a3,40(a5)
   13654:	451d                	li	a0,7
   13656:	00b56463          	bltu	a0,a1,1365e <__init_tls+0x8e>
   1365a:	45a1                	li	a1,8
   1365c:	f38c                	sd	a1,32(a5)
   1365e:	739c                	ld	a5,32(a5)
   13660:	22018513          	addi	a0,gp,544 # 18a20 <builtin_tls>
   13664:	0df78593          	addi	a1,a5,223
   13668:	95b6                	add	a1,a1,a3
   1366a:	95ba                	add	a1,a1,a4
   1366c:	99e1                	andi	a1,a1,-8
   1366e:	f21c                	sd	a5,32(a2)
   13670:	ee0c                	sd	a1,24(a2)
   13672:	15000793          	li	a5,336
   13676:	00b7fc63          	bgeu	a5,a1,1368e <__init_tls+0xbe>
   1367a:	0de00893          	li	a7,222
   1367e:	4501                	li	a0,0
   13680:	460d                	li	a2,3
   13682:	02200693          	li	a3,34
   13686:	577d                	li	a4,-1
   13688:	4781                	li	a5,0
   1368a:	00000073          	ecall
   1368e:	eb1ff0ef          	jal	ra,1353e <__copy_tls>
   13692:	e59ff0ef          	jal	ra,134ea <__init_tp>
   13696:	04055b63          	bgez	a0,136ec <__init_tls+0x11c>
   1369a:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   1369e:	9002                	ebreak
   136a0:	4390                	lw	a2,0(a5)
   136a2:	01f61963          	bne	a2,t6,136b4 <__init_tls+0xe4>
   136a6:	6b98                	ld	a4,16(a5)
   136a8:	40ee8733          	sub	a4,t4,a4
   136ac:	7110                	ld	a2,32(a0)
   136ae:	187d                	addi	a6,a6,-1
   136b0:	97b2                	add	a5,a5,a2
   136b2:	bf99                	j	13608 <__init_tls+0x38>
   136b4:	02560463          	beq	a2,t0,136dc <__init_tls+0x10c>
   136b8:	02760863          	beq	a2,t2,136e8 <__init_tls+0x118>
   136bc:	ff1618e3          	bne	a2,a7,136ac <__init_tls+0xdc>
   136c0:	7790                	ld	a2,40(a5)
   136c2:	02059413          	slli	s0,a1,0x20
   136c6:	9001                	srli	s0,s0,0x20
   136c8:	fec472e3          	bgeu	s0,a2,136ac <__init_tls+0xdc>
   136cc:	00c0f463          	bgeu	ra,a2,136d4 <__init_tls+0x104>
   136d0:	00800637          	lui	a2,0x800
   136d4:	0006059b          	sext.w	a1,a2
   136d8:	4e05                	li	t3,1
   136da:	bfc9                	j	136ac <__init_tls+0xdc>
   136dc:	fc0f08e3          	beqz	t5,136ac <__init_tls+0xdc>
   136e0:	6b98                	ld	a4,16(a5)
   136e2:	40ef0733          	sub	a4,t5,a4
   136e6:	b7d9                	j	136ac <__init_tls+0xdc>
   136e8:	86be                	mv	a3,a5
   136ea:	b7c9                	j	136ac <__init_tls+0xdc>
   136ec:	60a2                	ld	ra,8(sp)
   136ee:	6402                	ld	s0,0(sp)
   136f0:	0141                	addi	sp,sp,16
   136f2:	8082                	ret

00000000000136f4 <__errno_location>:
   136f4:	8512                	mv	a0,tp
   136f6:	f5c50513          	addi	a0,a0,-164
   136fa:	8082                	ret

00000000000136fc <__strerror_l>:
   136fc:	08300793          	li	a5,131
   13700:	00a7f363          	bgeu	a5,a0,13706 <__strerror_l+0xa>
   13704:	4501                	li	a0,0
   13706:	0506                	slli	a0,a0,0x1
   13708:	00003797          	auipc	a5,0x3
   1370c:	a5878793          	addi	a5,a5,-1448 # 16160 <errmsgidx>
   13710:	97aa                	add	a5,a5,a0
   13712:	0007d783          	lhu	a5,0(a5)
   13716:	758c                	ld	a1,40(a1)
   13718:	00003517          	auipc	a0,0x3
   1371c:	b5050513          	addi	a0,a0,-1200 # 16268 <errmsgstr>
   13720:	953e                	add	a0,a0,a5
   13722:	a089                	j	13764 <__lctrans>

0000000000013724 <strerror>:
   13724:	8792                	mv	a5,tp
   13726:	fd07b583          	ld	a1,-48(a5)
   1372a:	bfc9                	j	136fc <__strerror_l>

000000000001372c <_Exit>:
   1372c:	87aa                	mv	a5,a0
   1372e:	05e00893          	li	a7,94
   13732:	00000073          	ecall
   13736:	05d00893          	li	a7,93
   1373a:	853e                	mv	a0,a5
   1373c:	bfdd                	j	13732 <_Exit+0x6>

000000000001373e <__syscall_ret>:
   1373e:	1141                	addi	sp,sp,-16
   13740:	e022                	sd	s0,0(sp)
   13742:	e406                	sd	ra,8(sp)
   13744:	77fd                	lui	a5,0xfffff
   13746:	842a                	mv	s0,a0
   13748:	00a7e663          	bltu	a5,a0,13754 <__syscall_ret+0x16>
   1374c:	60a2                	ld	ra,8(sp)
   1374e:	6402                	ld	s0,0(sp)
   13750:	0141                	addi	sp,sp,16
   13752:	8082                	ret
   13754:	fa1ff0ef          	jal	ra,136f4 <__errno_location>
   13758:	4080043b          	negw	s0,s0
   1375c:	c100                	sw	s0,0(a0)
   1375e:	557d                	li	a0,-1
   13760:	b7f5                	j	1374c <__syscall_ret+0xe>

0000000000013762 <__lctrans_impl>:
   13762:	8082                	ret

0000000000013764 <__lctrans>:
   13764:	bffd                	j	13762 <__lctrans_impl>

0000000000013766 <__lctrans_cur>:
   13766:	8792                	mv	a5,tp
   13768:	fd07b783          	ld	a5,-48(a5) # ffffffffffffefd0 <__BSS_END__+0xfffffffffffe6418>
   1376c:	778c                	ld	a1,40(a5)
   1376e:	bfd5                	j	13762 <__lctrans_impl>

0000000000013770 <__fpclassifyl>:
   13770:	6721                	lui	a4,0x8
   13772:	0305d693          	srli	a3,a1,0x30
   13776:	177d                	addi	a4,a4,-1
   13778:	05c2                	slli	a1,a1,0x10
   1377a:	8ef9                	and	a3,a3,a4
   1377c:	87aa                	mv	a5,a0
   1377e:	81c1                	srli	a1,a1,0x10
   13780:	e691                	bnez	a3,1378c <__fpclassifyl+0x1c>
   13782:	8dc9                	or	a1,a1,a0
   13784:	00b03533          	snez	a0,a1
   13788:	0509                	addi	a0,a0,2
   1378a:	8082                	ret
   1378c:	4511                	li	a0,4
   1378e:	00e69563          	bne	a3,a4,13798 <__fpclassifyl+0x28>
   13792:	8ddd                	or	a1,a1,a5
   13794:	0015b513          	seqz	a0,a1
   13798:	8082                	ret

000000000001379a <__signbitl>:
   1379a:	03f5d513          	srli	a0,a1,0x3f
   1379e:	8082                	ret

00000000000137a0 <frexpl>:
   137a0:	6721                	lui	a4,0x8
   137a2:	1101                	addi	sp,sp,-32
   137a4:	0305d793          	srli	a5,a1,0x30
   137a8:	177d                	addi	a4,a4,-1
   137aa:	e822                	sd	s0,16(sp)
   137ac:	e426                	sd	s1,8(sp)
   137ae:	e04a                	sd	s2,0(sp)
   137b0:	ec06                	sd	ra,24(sp)
   137b2:	8932                	mv	s2,a2
   137b4:	00e7f633          	and	a2,a5,a4
   137b8:	84aa                	mv	s1,a0
   137ba:	842e                	mv	s0,a1
   137bc:	e629                	bnez	a2,13806 <frexpl+0x66>
   137be:	4681                	li	a3,0
   137c0:	7ff000ef          	jal	ra,147be <__eqtf2>
   137c4:	cd15                	beqz	a0,13800 <frexpl+0x60>
   137c6:	00003797          	auipc	a5,0x3
   137ca:	1ca78793          	addi	a5,a5,458 # 16990 <errmsgstr+0x728>
   137ce:	6390                	ld	a2,0(a5)
   137d0:	6794                	ld	a3,8(a5)
   137d2:	8526                	mv	a0,s1
   137d4:	85a2                	mv	a1,s0
   137d6:	076010ef          	jal	ra,1484c <__multf3>
   137da:	864a                	mv	a2,s2
   137dc:	fc5ff0ef          	jal	ra,137a0 <frexpl>
   137e0:	00092783          	lw	a5,0(s2)
   137e4:	84aa                	mv	s1,a0
   137e6:	842e                	mv	s0,a1
   137e8:	f887879b          	addiw	a5,a5,-120
   137ec:	00f92023          	sw	a5,0(s2)
   137f0:	60e2                	ld	ra,24(sp)
   137f2:	85a2                	mv	a1,s0
   137f4:	6442                	ld	s0,16(sp)
   137f6:	6902                	ld	s2,0(sp)
   137f8:	8526                	mv	a0,s1
   137fa:	64a2                	ld	s1,8(sp)
   137fc:	6105                	addi	sp,sp,32
   137fe:	8082                	ret
   13800:	00092023          	sw	zero,0(s2)
   13804:	b7f5                	j	137f0 <frexpl+0x50>
   13806:	0006069b          	sext.w	a3,a2
   1380a:	fee603e3          	beq	a2,a4,137f0 <frexpl+0x50>
   1380e:	7771                	lui	a4,0xffffc
   13810:	2709                	addiw	a4,a4,2
   13812:	9f35                	addw	a4,a4,a3
   13814:	00e92023          	sw	a4,0(s2)
   13818:	7761                	lui	a4,0xffff8
   1381a:	8ff9                	and	a5,a5,a4
   1381c:	6711                	lui	a4,0x4
   1381e:	1779                	addi	a4,a4,-2
   13820:	8fd9                	or	a5,a5,a4
   13822:	01059413          	slli	s0,a1,0x10
   13826:	17c2                	slli	a5,a5,0x30
   13828:	8041                	srli	s0,s0,0x10
   1382a:	8c5d                	or	s0,s0,a5
   1382c:	b7d1                	j	137f0 <frexpl+0x50>

000000000001382e <wctomb>:
   1382e:	c911                	beqz	a0,13842 <wctomb+0x14>
   13830:	1141                	addi	sp,sp,-16
   13832:	4601                	li	a2,0
   13834:	e406                	sd	ra,8(sp)
   13836:	334000ef          	jal	ra,13b6a <wcrtomb>
   1383a:	60a2                	ld	ra,8(sp)
   1383c:	2501                	sext.w	a0,a0
   1383e:	0141                	addi	sp,sp,16
   13840:	8082                	ret
   13842:	4501                	li	a0,0
   13844:	8082                	ret

0000000000013846 <__lockfile>:
   13846:	08c52783          	lw	a5,140(a0)
   1384a:	2781                	sext.w	a5,a5
   1384c:	8712                	mv	a4,tp
   1384e:	c00006b7          	lui	a3,0xc0000
   13852:	f5872703          	lw	a4,-168(a4) # 3f58 <exit-0xc1c8>
   13856:	16fd                	addi	a3,a3,-1
   13858:	8ff5                	and	a5,a5,a3
   1385a:	08e78263          	beq	a5,a4,138de <__lockfile+0x98>
   1385e:	08c50793          	addi	a5,a0,140
   13862:	4601                	li	a2,0
   13864:	1607a6af          	lr.w.aqrl	a3,(a5)
   13868:	00c69563          	bne	a3,a2,13872 <__lockfile+0x2c>
   1386c:	1ee7a5af          	sc.w.aqrl	a1,a4,(a5)
   13870:	f9f5                	bnez	a1,13864 <__lockfile+0x1e>
   13872:	2681                	sext.w	a3,a3
   13874:	c295                	beqz	a3,13898 <__lockfile+0x52>
   13876:	40000837          	lui	a6,0x40000
   1387a:	01076733          	or	a4,a4,a6
   1387e:	4301                	li	t1,0
   13880:	2701                	sext.w	a4,a4
   13882:	fda00e13          	li	t3,-38
   13886:	1607a6af          	lr.w.aqrl	a3,(a5)
   1388a:	00669563          	bne	a3,t1,13894 <__lockfile+0x4e>
   1388e:	1ee7a62f          	sc.w.aqrl	a2,a4,(a5)
   13892:	fa75                	bnez	a2,13886 <__lockfile+0x40>
   13894:	2681                	sext.w	a3,a3
   13896:	e299                	bnez	a3,1389c <__lockfile+0x56>
   13898:	4505                	li	a0,1
   1389a:	8082                	ret
   1389c:	0106f5b3          	and	a1,a3,a6
   138a0:	0106e633          	or	a2,a3,a6
   138a4:	2581                	sext.w	a1,a1
   138a6:	2601                	sext.w	a2,a2
   138a8:	c185                	beqz	a1,138c8 <__lockfile+0x82>
   138aa:	06200893          	li	a7,98
   138ae:	853e                	mv	a0,a5
   138b0:	08000593          	li	a1,128
   138b4:	4681                	li	a3,0
   138b6:	00000073          	ecall
   138ba:	fdc516e3          	bne	a0,t3,13886 <__lockfile+0x40>
   138be:	853e                	mv	a0,a5
   138c0:	4581                	li	a1,0
   138c2:	00000073          	ecall
   138c6:	b7c1                	j	13886 <__lockfile+0x40>
   138c8:	1607a5af          	lr.w.aqrl	a1,(a5)
   138cc:	00d59563          	bne	a1,a3,138d6 <__lockfile+0x90>
   138d0:	1ec7a52f          	sc.w.aqrl	a0,a2,(a5)
   138d4:	f975                	bnez	a0,138c8 <__lockfile+0x82>
   138d6:	2581                	sext.w	a1,a1
   138d8:	fad597e3          	bne	a1,a3,13886 <__lockfile+0x40>
   138dc:	b7f9                	j	138aa <__lockfile+0x64>
   138de:	4501                	li	a0,0
   138e0:	8082                	ret

00000000000138e2 <__unlockfile>:
   138e2:	08c50713          	addi	a4,a0,140
   138e6:	4601                	li	a2,0
   138e8:	08c52783          	lw	a5,140(a0)
   138ec:	2781                	sext.w	a5,a5
   138ee:	160726af          	lr.w.aqrl	a3,(a4)
   138f2:	00f69563          	bne	a3,a5,138fc <__unlockfile+0x1a>
   138f6:	1ec725af          	sc.w.aqrl	a1,a2,(a4)
   138fa:	f9f5                	bnez	a1,138ee <__unlockfile+0xc>
   138fc:	2681                	sext.w	a3,a3
   138fe:	fed795e3          	bne	a5,a3,138e8 <__unlockfile+0x6>
   13902:	83f9                	srli	a5,a5,0x1e
   13904:	8b85                	andi	a5,a5,1
   13906:	c38d                	beqz	a5,13928 <__unlockfile+0x46>
   13908:	06200893          	li	a7,98
   1390c:	853a                	mv	a0,a4
   1390e:	08100593          	li	a1,129
   13912:	4605                	li	a2,1
   13914:	00000073          	ecall
   13918:	fda00793          	li	a5,-38
   1391c:	00f51663          	bne	a0,a5,13928 <__unlockfile+0x46>
   13920:	853a                	mv	a0,a4
   13922:	4585                	li	a1,1
   13924:	00000073          	ecall
   13928:	8082                	ret

000000000001392a <__aio_close>:
   1392a:	8082                	ret

000000000001392c <__stdio_close>:
   1392c:	5d28                	lw	a0,120(a0)
   1392e:	1141                	addi	sp,sp,-16
   13930:	e406                	sd	ra,8(sp)
   13932:	ff9ff0ef          	jal	ra,1392a <__aio_close>
   13936:	03900893          	li	a7,57
   1393a:	00000073          	ecall
   1393e:	e01ff0ef          	jal	ra,1373e <__syscall_ret>
   13942:	60a2                	ld	ra,8(sp)
   13944:	2501                	sext.w	a0,a0
   13946:	0141                	addi	sp,sp,16
   13948:	8082                	ret

000000000001394a <__stdio_seek>:
   1394a:	5d28                	lw	a0,120(a0)
   1394c:	ac11                	j	13b60 <__lseek>

000000000001394e <__stdout_write>:
   1394e:	1101                	addi	sp,sp,-32
   13950:	ec06                	sd	ra,24(sp)
   13952:	86b2                	mv	a3,a2
   13954:	00000617          	auipc	a2,0x0
   13958:	38a60613          	addi	a2,a2,906 # 13cde <__stdio_write>
   1395c:	e530                	sd	a2,72(a0)
   1395e:	4110                	lw	a2,0(a0)
   13960:	87aa                	mv	a5,a0
   13962:	872e                	mv	a4,a1
   13964:	04067613          	andi	a2,a2,64
   13968:	ee09                	bnez	a2,13982 <__stdout_write+0x34>
   1396a:	6595                	lui	a1,0x5
   1396c:	5d28                	lw	a0,120(a0)
   1396e:	48f5                	li	a7,29
   13970:	41358593          	addi	a1,a1,1043 # 5413 <exit-0xad0d>
   13974:	0030                	addi	a2,sp,8
   13976:	00000073          	ecall
   1397a:	c501                	beqz	a0,13982 <__stdout_write+0x34>
   1397c:	567d                	li	a2,-1
   1397e:	08c7a823          	sw	a2,144(a5)
   13982:	8636                	mv	a2,a3
   13984:	85ba                	mv	a1,a4
   13986:	853e                	mv	a0,a5
   13988:	356000ef          	jal	ra,13cde <__stdio_write>
   1398c:	60e2                	ld	ra,24(sp)
   1398e:	6105                	addi	sp,sp,32
   13990:	8082                	ret

0000000000013992 <__towrite>:
   13992:	08852783          	lw	a5,136(a0)
   13996:	fff7871b          	addiw	a4,a5,-1
   1399a:	8fd9                	or	a5,a5,a4
   1399c:	08f52423          	sw	a5,136(a0)
   139a0:	411c                	lw	a5,0(a0)
   139a2:	0087f713          	andi	a4,a5,8
   139a6:	c711                	beqz	a4,139b2 <__towrite+0x20>
   139a8:	0207e793          	ori	a5,a5,32
   139ac:	c11c                	sw	a5,0(a0)
   139ae:	557d                	li	a0,-1
   139b0:	8082                	ret
   139b2:	6d3c                	ld	a5,88(a0)
   139b4:	7138                	ld	a4,96(a0)
   139b6:	00053823          	sd	zero,16(a0)
   139ba:	fd1c                	sd	a5,56(a0)
   139bc:	f51c                	sd	a5,40(a0)
   139be:	97ba                	add	a5,a5,a4
   139c0:	00053423          	sd	zero,8(a0)
   139c4:	f11c                	sd	a5,32(a0)
   139c6:	4501                	li	a0,0
   139c8:	8082                	ret

00000000000139ca <__towrite_needs_stdio_exit>:
   139ca:	a4c5                	j	13caa <__stdio_exit_needed>

00000000000139cc <__fwritex>:
   139cc:	721c                	ld	a5,32(a2)
   139ce:	7179                	addi	sp,sp,-48
   139d0:	f022                	sd	s0,32(sp)
   139d2:	e84a                	sd	s2,16(sp)
   139d4:	e44e                	sd	s3,8(sp)
   139d6:	f406                	sd	ra,40(sp)
   139d8:	ec26                	sd	s1,24(sp)
   139da:	89aa                	mv	s3,a0
   139dc:	892e                	mv	s2,a1
   139de:	8432                	mv	s0,a2
   139e0:	c38d                	beqz	a5,13a02 <__fwritex+0x36>
   139e2:	701c                	ld	a5,32(s0)
   139e4:	7418                	ld	a4,40(s0)
   139e6:	8f99                	sub	a5,a5,a4
   139e8:	0327f363          	bgeu	a5,s2,13a0e <__fwritex+0x42>
   139ec:	643c                	ld	a5,72(s0)
   139ee:	8522                	mv	a0,s0
   139f0:	7402                	ld	s0,32(sp)
   139f2:	70a2                	ld	ra,40(sp)
   139f4:	64e2                	ld	s1,24(sp)
   139f6:	864a                	mv	a2,s2
   139f8:	85ce                	mv	a1,s3
   139fa:	6942                	ld	s2,16(sp)
   139fc:	69a2                	ld	s3,8(sp)
   139fe:	6145                	addi	sp,sp,48
   13a00:	8782                	jr	a5
   13a02:	8532                	mv	a0,a2
   13a04:	f8fff0ef          	jal	ra,13992 <__towrite>
   13a08:	dd69                	beqz	a0,139e2 <__fwritex+0x16>
   13a0a:	4501                	li	a0,0
   13a0c:	a005                	j	13a2c <__fwritex+0x60>
   13a0e:	09042783          	lw	a5,144(s0)
   13a12:	84ca                	mv	s1,s2
   13a14:	4729                	li	a4,10
   13a16:	0207d363          	bgez	a5,13a3c <__fwritex+0x70>
   13a1a:	7408                	ld	a0,40(s0)
   13a1c:	8626                	mv	a2,s1
   13a1e:	85ce                	mv	a1,s3
   13a20:	c58ff0ef          	jal	ra,12e78 <memcpy>
   13a24:	741c                	ld	a5,40(s0)
   13a26:	854a                	mv	a0,s2
   13a28:	97a6                	add	a5,a5,s1
   13a2a:	f41c                	sd	a5,40(s0)
   13a2c:	70a2                	ld	ra,40(sp)
   13a2e:	7402                	ld	s0,32(sp)
   13a30:	64e2                	ld	s1,24(sp)
   13a32:	6942                	ld	s2,16(sp)
   13a34:	69a2                	ld	s3,8(sp)
   13a36:	6145                	addi	sp,sp,48
   13a38:	8082                	ret
   13a3a:	84be                	mv	s1,a5
   13a3c:	c485                	beqz	s1,13a64 <__fwritex+0x98>
   13a3e:	fff48793          	addi	a5,s1,-1
   13a42:	00f986b3          	add	a3,s3,a5
   13a46:	0006c683          	lbu	a3,0(a3) # ffffffffc0000000 <__BSS_END__+0xffffffffbffe7448>
   13a4a:	fee698e3          	bne	a3,a4,13a3a <__fwritex+0x6e>
   13a4e:	643c                	ld	a5,72(s0)
   13a50:	8626                	mv	a2,s1
   13a52:	85ce                	mv	a1,s3
   13a54:	8522                	mv	a0,s0
   13a56:	9782                	jalr	a5
   13a58:	fc956ae3          	bltu	a0,s1,13a2c <__fwritex+0x60>
   13a5c:	99a6                	add	s3,s3,s1
   13a5e:	409904b3          	sub	s1,s2,s1
   13a62:	bf65                	j	13a1a <__fwritex+0x4e>
   13a64:	84ca                	mv	s1,s2
   13a66:	bf55                	j	13a1a <__fwritex+0x4e>

0000000000013a68 <fwrite>:
   13a68:	7139                	addi	sp,sp,-64
   13a6a:	f822                	sd	s0,48(sp)
   13a6c:	f426                	sd	s1,40(sp)
   13a6e:	f04a                	sd	s2,32(sp)
   13a70:	ec4e                	sd	s3,24(sp)
   13a72:	e456                	sd	s5,8(sp)
   13a74:	fc06                	sd	ra,56(sp)
   13a76:	e852                	sd	s4,16(sp)
   13a78:	02c58ab3          	mul	s5,a1,a2
   13a7c:	89aa                	mv	s3,a0
   13a7e:	892e                	mv	s2,a1
   13a80:	84b6                	mv	s1,a3
   13a82:	4401                	li	s0,0
   13a84:	c191                	beqz	a1,13a88 <fwrite+0x20>
   13a86:	8432                	mv	s0,a2
   13a88:	08c4a783          	lw	a5,140(s1)
   13a8c:	4a01                	li	s4,0
   13a8e:	0007c663          	bltz	a5,13a9a <fwrite+0x32>
   13a92:	8526                	mv	a0,s1
   13a94:	db3ff0ef          	jal	ra,13846 <__lockfile>
   13a98:	8a2a                	mv	s4,a0
   13a9a:	854e                	mv	a0,s3
   13a9c:	8626                	mv	a2,s1
   13a9e:	85d6                	mv	a1,s5
   13aa0:	f2dff0ef          	jal	ra,139cc <__fwritex>
   13aa4:	89aa                	mv	s3,a0
   13aa6:	000a0563          	beqz	s4,13ab0 <fwrite+0x48>
   13aaa:	8526                	mv	a0,s1
   13aac:	e37ff0ef          	jal	ra,138e2 <__unlockfile>
   13ab0:	013a8463          	beq	s5,s3,13ab8 <fwrite+0x50>
   13ab4:	0329d433          	divu	s0,s3,s2
   13ab8:	70e2                	ld	ra,56(sp)
   13aba:	8522                	mv	a0,s0
   13abc:	7442                	ld	s0,48(sp)
   13abe:	74a2                	ld	s1,40(sp)
   13ac0:	7902                	ld	s2,32(sp)
   13ac2:	69e2                	ld	s3,24(sp)
   13ac4:	6a42                	ld	s4,16(sp)
   13ac6:	6aa2                	ld	s5,8(sp)
   13ac8:	6121                	addi	sp,sp,64
   13aca:	8082                	ret

0000000000013acc <memchr>:
   13acc:	00757713          	andi	a4,a0,7
   13ad0:	87aa                	mv	a5,a0
   13ad2:	0ff5f593          	zext.b	a1,a1
   13ad6:	cb19                	beqz	a4,13aec <memchr+0x20>
   13ad8:	ce25                	beqz	a2,13b50 <memchr+0x84>
   13ada:	0007c703          	lbu	a4,0(a5)
   13ade:	04b70e63          	beq	a4,a1,13b3a <memchr+0x6e>
   13ae2:	0785                	addi	a5,a5,1
   13ae4:	0077f713          	andi	a4,a5,7
   13ae8:	167d                	addi	a2,a2,-1
   13aea:	f77d                	bnez	a4,13ad8 <memchr+0xc>
   13aec:	4501                	li	a0,0
   13aee:	c235                	beqz	a2,13b52 <memchr+0x86>
   13af0:	0007c703          	lbu	a4,0(a5)
   13af4:	04b70363          	beq	a4,a1,13b3a <memchr+0x6e>
   13af8:	00003517          	auipc	a0,0x3
   13afc:	ea853503          	ld	a0,-344(a0) # 169a0 <errmsgstr+0x738>
   13b00:	471d                	li	a4,7
   13b02:	02a58533          	mul	a0,a1,a0
   13b06:	02c77a63          	bgeu	a4,a2,13b3a <memchr+0x6e>
   13b0a:	00003897          	auipc	a7,0x3
   13b0e:	e9e8b883          	ld	a7,-354(a7) # 169a8 <errmsgstr+0x740>
   13b12:	00003817          	auipc	a6,0x3
   13b16:	e9e83803          	ld	a6,-354(a6) # 169b0 <errmsgstr+0x748>
   13b1a:	431d                	li	t1,7
   13b1c:	a029                	j	13b26 <memchr+0x5a>
   13b1e:	1661                	addi	a2,a2,-8
   13b20:	07a1                	addi	a5,a5,8
   13b22:	02c37963          	bgeu	t1,a2,13b54 <memchr+0x88>
   13b26:	6398                	ld	a4,0(a5)
   13b28:	8f29                	xor	a4,a4,a0
   13b2a:	011706b3          	add	a3,a4,a7
   13b2e:	fff74713          	not	a4,a4
   13b32:	8f75                	and	a4,a4,a3
   13b34:	01077733          	and	a4,a4,a6
   13b38:	d37d                	beqz	a4,13b1e <memchr+0x52>
   13b3a:	853e                	mv	a0,a5
   13b3c:	97b2                	add	a5,a5,a2
   13b3e:	a021                	j	13b46 <memchr+0x7a>
   13b40:	0505                	addi	a0,a0,1
   13b42:	00f50763          	beq	a0,a5,13b50 <memchr+0x84>
   13b46:	00054703          	lbu	a4,0(a0)
   13b4a:	feb71be3          	bne	a4,a1,13b40 <memchr+0x74>
   13b4e:	8082                	ret
   13b50:	4501                	li	a0,0
   13b52:	8082                	ret
   13b54:	4501                	li	a0,0
   13b56:	f275                	bnez	a2,13b3a <memchr+0x6e>
   13b58:	8082                	ret

0000000000013b5a <__set_thread_area>:
   13b5a:	822a                	mv	tp,a0
   13b5c:	4501                	li	a0,0
   13b5e:	8082                	ret

0000000000013b60 <__lseek>:
   13b60:	03e00893          	li	a7,62
   13b64:	00000073          	ecall
   13b68:	bed9                	j	1373e <__syscall_ret>

0000000000013b6a <wcrtomb>:
   13b6a:	c909                	beqz	a0,13b7c <wcrtomb+0x12>
   13b6c:	07f00693          	li	a3,127
   13b70:	0005879b          	sext.w	a5,a1
   13b74:	00b6ec63          	bltu	a3,a1,13b8c <wcrtomb+0x22>
   13b78:	00b50023          	sb	a1,0(a0)
   13b7c:	4505                	li	a0,1
   13b7e:	8082                	ret
   13b80:	00b50023          	sb	a1,0(a0)
   13b84:	4505                	li	a0,1
   13b86:	60a2                	ld	ra,8(sp)
   13b88:	0141                	addi	sp,sp,16
   13b8a:	8082                	ret
   13b8c:	1141                	addi	sp,sp,-16
   13b8e:	e406                	sd	ra,8(sp)
   13b90:	8712                	mv	a4,tp
   13b92:	fd073703          	ld	a4,-48(a4)
   13b96:	6318                	ld	a4,0(a4)
   13b98:	ef11                	bnez	a4,13bb4 <wcrtomb+0x4a>
   13b9a:	7749                	lui	a4,0xffff2
   13b9c:	0807071b          	addiw	a4,a4,128
   13ba0:	9fb9                	addw	a5,a5,a4
   13ba2:	fcf6ffe3          	bgeu	a3,a5,13b80 <wcrtomb+0x16>
   13ba6:	b4fff0ef          	jal	ra,136f4 <__errno_location>
   13baa:	05400793          	li	a5,84
   13bae:	c11c                	sw	a5,0(a0)
   13bb0:	557d                	li	a0,-1
   13bb2:	bfd1                	j	13b86 <wcrtomb+0x1c>
   13bb4:	7ff00713          	li	a4,2047
   13bb8:	02f76063          	bltu	a4,a5,13bd8 <wcrtomb+0x6e>
   13bbc:	4065d79b          	sraiw	a5,a1,0x6
   13bc0:	03f5f593          	andi	a1,a1,63
   13bc4:	fc07e793          	ori	a5,a5,-64
   13bc8:	f805e593          	ori	a1,a1,-128
   13bcc:	00f50023          	sb	a5,0(a0)
   13bd0:	00b500a3          	sb	a1,1(a0)
   13bd4:	4509                	li	a0,2
   13bd6:	bf45                	j	13b86 <wcrtomb+0x1c>
   13bd8:	6735                	lui	a4,0xd
   13bda:	7ff70713          	addi	a4,a4,2047 # d7ff <exit-0x2921>
   13bde:	00f77763          	bgeu	a4,a5,13bec <wcrtomb+0x82>
   13be2:	7749                	lui	a4,0xffff2
   13be4:	9f3d                	addw	a4,a4,a5
   13be6:	6689                	lui	a3,0x2
   13be8:	02d77863          	bgeu	a4,a3,13c18 <wcrtomb+0xae>
   13bec:	40c5d79b          	sraiw	a5,a1,0xc
   13bf0:	fe07e793          	ori	a5,a5,-32
   13bf4:	00f50023          	sb	a5,0(a0)
   13bf8:	4065d79b          	sraiw	a5,a1,0x6
   13bfc:	03f7f793          	andi	a5,a5,63
   13c00:	03f5f593          	andi	a1,a1,63
   13c04:	f807e793          	ori	a5,a5,-128
   13c08:	f805e593          	ori	a1,a1,-128
   13c0c:	00f500a3          	sb	a5,1(a0)
   13c10:	00b50123          	sb	a1,2(a0)
   13c14:	450d                	li	a0,3
   13c16:	bf85                	j	13b86 <wcrtomb+0x1c>
   13c18:	7741                	lui	a4,0xffff0
   13c1a:	9fb9                	addw	a5,a5,a4
   13c1c:	00100737          	lui	a4,0x100
   13c20:	f8e7f3e3          	bgeu	a5,a4,13ba6 <wcrtomb+0x3c>
   13c24:	4125d79b          	sraiw	a5,a1,0x12
   13c28:	ff07e793          	ori	a5,a5,-16
   13c2c:	00f50023          	sb	a5,0(a0)
   13c30:	40c5d79b          	sraiw	a5,a1,0xc
   13c34:	03f7f793          	andi	a5,a5,63
   13c38:	f807e793          	ori	a5,a5,-128
   13c3c:	00f500a3          	sb	a5,1(a0)
   13c40:	4065d79b          	sraiw	a5,a1,0x6
   13c44:	03f7f793          	andi	a5,a5,63
   13c48:	03f5f593          	andi	a1,a1,63
   13c4c:	f807e793          	ori	a5,a5,-128
   13c50:	f805e593          	ori	a1,a1,-128
   13c54:	00f50123          	sb	a5,2(a0)
   13c58:	00b501a3          	sb	a1,3(a0)
   13c5c:	4511                	li	a0,4
   13c5e:	b725                	j	13b86 <wcrtomb+0x1c>

0000000000013c60 <close_file>:
   13c60:	c521                	beqz	a0,13ca8 <close_file+0x48>
   13c62:	08c52783          	lw	a5,140(a0)
   13c66:	1141                	addi	sp,sp,-16
   13c68:	e022                	sd	s0,0(sp)
   13c6a:	e406                	sd	ra,8(sp)
   13c6c:	842a                	mv	s0,a0
   13c6e:	0007c463          	bltz	a5,13c76 <close_file+0x16>
   13c72:	bd5ff0ef          	jal	ra,13846 <__lockfile>
   13c76:	7418                	ld	a4,40(s0)
   13c78:	7c1c                	ld	a5,56(s0)
   13c7a:	00f70763          	beq	a4,a5,13c88 <close_file+0x28>
   13c7e:	643c                	ld	a5,72(s0)
   13c80:	4601                	li	a2,0
   13c82:	4581                	li	a1,0
   13c84:	8522                	mv	a0,s0
   13c86:	9782                	jalr	a5
   13c88:	640c                	ld	a1,8(s0)
   13c8a:	681c                	ld	a5,16(s0)
   13c8c:	00f58a63          	beq	a1,a5,13ca0 <close_file+0x40>
   13c90:	6838                	ld	a4,80(s0)
   13c92:	8522                	mv	a0,s0
   13c94:	6402                	ld	s0,0(sp)
   13c96:	60a2                	ld	ra,8(sp)
   13c98:	4605                	li	a2,1
   13c9a:	8d9d                	sub	a1,a1,a5
   13c9c:	0141                	addi	sp,sp,16
   13c9e:	8702                	jr	a4
   13ca0:	60a2                	ld	ra,8(sp)
   13ca2:	6402                	ld	s0,0(sp)
   13ca4:	0141                	addi	sp,sp,16
   13ca6:	8082                	ret
   13ca8:	8082                	ret

0000000000013caa <__stdio_exit_needed>:
   13caa:	1141                	addi	sp,sp,-16
   13cac:	e022                	sd	s0,0(sp)
   13cae:	e406                	sd	ra,8(sp)
   13cb0:	0d4000ef          	jal	ra,13d84 <__ofl_lock>
   13cb4:	6100                	ld	s0,0(a0)
   13cb6:	ec19                	bnez	s0,13cd4 <__stdio_exit_needed+0x2a>
   13cb8:	3a01b503          	ld	a0,928(gp) # 18ba0 <__stderr_used>
   13cbc:	fa5ff0ef          	jal	ra,13c60 <close_file>
   13cc0:	8e81b503          	ld	a0,-1816(gp) # 180e8 <__stdout_used>
   13cc4:	f9dff0ef          	jal	ra,13c60 <close_file>
   13cc8:	6402                	ld	s0,0(sp)
   13cca:	60a2                	ld	ra,8(sp)
   13ccc:	3a01b503          	ld	a0,928(gp) # 18ba0 <__stderr_used>
   13cd0:	0141                	addi	sp,sp,16
   13cd2:	b779                	j	13c60 <close_file>
   13cd4:	8522                	mv	a0,s0
   13cd6:	f8bff0ef          	jal	ra,13c60 <close_file>
   13cda:	7820                	ld	s0,112(s0)
   13cdc:	bfe9                	j	13cb6 <__stdio_exit_needed+0xc>

0000000000013cde <__stdio_write>:
   13cde:	715d                	addi	sp,sp,-80
   13ce0:	7d1c                	ld	a5,56(a0)
   13ce2:	f44e                	sd	s3,40(sp)
   13ce4:	02853983          	ld	s3,40(a0)
   13ce8:	e0a2                	sd	s0,64(sp)
   13cea:	fc26                	sd	s1,56(sp)
   13cec:	40f989b3          	sub	s3,s3,a5
   13cf0:	f84a                	sd	s2,48(sp)
   13cf2:	f052                	sd	s4,32(sp)
   13cf4:	e44e                	sd	s3,8(sp)
   13cf6:	e486                	sd	ra,72(sp)
   13cf8:	842a                	mv	s0,a0
   13cfa:	8932                	mv	s2,a2
   13cfc:	e03e                	sd	a5,0(sp)
   13cfe:	e82e                	sd	a1,16(sp)
   13d00:	ec32                	sd	a2,24(sp)
   13d02:	99b2                	add	s3,s3,a2
   13d04:	4a09                	li	s4,2
   13d06:	848a                	mv	s1,sp
   13d08:	5c28                	lw	a0,120(s0)
   13d0a:	04200893          	li	a7,66
   13d0e:	85a6                	mv	a1,s1
   13d10:	8652                	mv	a2,s4
   13d12:	00000073          	ecall
   13d16:	a29ff0ef          	jal	ra,1373e <__syscall_ret>
   13d1a:	02a99163          	bne	s3,a0,13d3c <__stdio_write+0x5e>
   13d1e:	6c3c                	ld	a5,88(s0)
   13d20:	7038                	ld	a4,96(s0)
   13d22:	fc1c                	sd	a5,56(s0)
   13d24:	973e                	add	a4,a4,a5
   13d26:	f018                	sd	a4,32(s0)
   13d28:	f41c                	sd	a5,40(s0)
   13d2a:	60a6                	ld	ra,72(sp)
   13d2c:	6406                	ld	s0,64(sp)
   13d2e:	74e2                	ld	s1,56(sp)
   13d30:	79a2                	ld	s3,40(sp)
   13d32:	7a02                	ld	s4,32(sp)
   13d34:	854a                	mv	a0,s2
   13d36:	7942                	ld	s2,48(sp)
   13d38:	6161                	addi	sp,sp,80
   13d3a:	8082                	ret
   13d3c:	02055363          	bgez	a0,13d62 <__stdio_write+0x84>
   13d40:	401c                	lw	a5,0(s0)
   13d42:	02043023          	sd	zero,32(s0)
   13d46:	02043c23          	sd	zero,56(s0)
   13d4a:	0207e793          	ori	a5,a5,32
   13d4e:	c01c                	sw	a5,0(s0)
   13d50:	02043423          	sd	zero,40(s0)
   13d54:	4789                	li	a5,2
   13d56:	02fa0563          	beq	s4,a5,13d80 <__stdio_write+0xa2>
   13d5a:	649c                	ld	a5,8(s1)
   13d5c:	40f90933          	sub	s2,s2,a5
   13d60:	b7e9                	j	13d2a <__stdio_write+0x4c>
   13d62:	649c                	ld	a5,8(s1)
   13d64:	40a989b3          	sub	s3,s3,a0
   13d68:	00a7f563          	bgeu	a5,a0,13d72 <__stdio_write+0x94>
   13d6c:	8d1d                	sub	a0,a0,a5
   13d6e:	04c1                	addi	s1,s1,16
   13d70:	3a7d                	addiw	s4,s4,-1
   13d72:	609c                	ld	a5,0(s1)
   13d74:	97aa                	add	a5,a5,a0
   13d76:	e09c                	sd	a5,0(s1)
   13d78:	649c                	ld	a5,8(s1)
   13d7a:	8f89                	sub	a5,a5,a0
   13d7c:	e49c                	sd	a5,8(s1)
   13d7e:	b769                	j	13d08 <__stdio_write+0x2a>
   13d80:	4901                	li	s2,0
   13d82:	b765                	j	13d2a <__stdio_write+0x4c>

0000000000013d84 <__ofl_lock>:
   13d84:	1141                	addi	sp,sp,-16
   13d86:	3b018513          	addi	a0,gp,944 # 18bb0 <ofl_lock>
   13d8a:	e406                	sd	ra,8(sp)
   13d8c:	e3aff0ef          	jal	ra,133c6 <__lock>
   13d90:	60a2                	ld	ra,8(sp)
   13d92:	3a818513          	addi	a0,gp,936 # 18ba8 <ofl_head>
   13d96:	0141                	addi	sp,sp,16
   13d98:	8082                	ret

0000000000013d9a <__ofl_unlock>:
   13d9a:	3b018513          	addi	a0,gp,944 # 18bb0 <ofl_lock>
   13d9e:	ef2ff06f          	j	13490 <__unlock>

0000000000013da2 <__addtf3>:
   13da2:	7179                	addi	sp,sp,-48
   13da4:	f406                	sd	ra,40(sp)
   13da6:	f022                	sd	s0,32(sp)
   13da8:	ec26                	sd	s1,24(sp)
   13daa:	e84a                	sd	s2,16(sp)
   13dac:	e44e                	sd	s3,8(sp)
   13dae:	e052                	sd	s4,0(sp)
   13db0:	002029f3          	frrm	s3
   13db4:	58fd                	li	a7,-1
   13db6:	0108d793          	srli	a5,a7,0x10
   13dba:	00f5f833          	and	a6,a1,a5
   13dbe:	62a1                	lui	t0,0x8
   13dc0:	8ff5                	and	a5,a5,a3
   13dc2:	fff28f13          	addi	t5,t0,-1 # 7fff <exit-0x8121>
   13dc6:	0305d713          	srli	a4,a1,0x30
   13dca:	0306d313          	srli	t1,a3,0x30
   13dce:	03d65e13          	srli	t3,a2,0x3d
   13dd2:	080e                	slli	a6,a6,0x3
   13dd4:	03d55e93          	srli	t4,a0,0x3d
   13dd8:	078e                	slli	a5,a5,0x3
   13dda:	03f5d413          	srli	s0,a1,0x3f
   13dde:	92fd                	srli	a3,a3,0x3f
   13de0:	01e774b3          	and	s1,a4,t5
   13de4:	2981                	sext.w	s3,s3
   13de6:	00fe6733          	or	a4,t3,a5
   13dea:	010ee833          	or	a6,t4,a6
   13dee:	00351f93          	slli	t6,a0,0x3
   13df2:	01e37333          	and	t1,t1,t5
   13df6:	00361e13          	slli	t3,a2,0x3
   13dfa:	1cd40e63          	beq	s0,a3,13fd6 <__addtf3+0x234>
   13dfe:	40648ebb          	subw	t4,s1,t1
   13e02:	000e879b          	sext.w	a5,t4
   13e06:	16f05d63          	blez	a5,13f80 <__addtf3+0x1de>
   13e0a:	22030063          	beqz	t1,1402a <__addtf3+0x288>
   13e0e:	23e48863          	beq	s1,t5,1403e <__addtf3+0x29c>
   13e12:	4685                	li	a3,1
   13e14:	16ce                	slli	a3,a3,0x33
   13e16:	8f55                	or	a4,a4,a3
   13e18:	07400693          	li	a3,116
   13e1c:	3ef6c763          	blt	a3,a5,1420a <__addtf3+0x468>
   13e20:	03f00693          	li	a3,63
   13e24:	56f6ca63          	blt	a3,a5,14398 <__addtf3+0x5f6>
   13e28:	04000693          	li	a3,64
   13e2c:	9e9d                	subw	a3,a3,a5
   13e2e:	00d71933          	sll	s2,a4,a3
   13e32:	00fe5633          	srl	a2,t3,a5
   13e36:	00de16b3          	sll	a3,t3,a3
   13e3a:	00c96933          	or	s2,s2,a2
   13e3e:	00d036b3          	snez	a3,a3
   13e42:	00f75733          	srl	a4,a4,a5
   13e46:	00d96933          	or	s2,s2,a3
   13e4a:	40e80833          	sub	a6,a6,a4
   13e4e:	412f8933          	sub	s2,t6,s2
   13e52:	012fbfb3          	sltu	t6,t6,s2
   13e56:	41f80833          	sub	a6,a6,t6
   13e5a:	03385793          	srli	a5,a6,0x33
   13e5e:	8b85                	andi	a5,a5,1
   13e60:	2c078563          	beqz	a5,1412a <__addtf3+0x388>
   13e64:	00d81a13          	slli	s4,a6,0xd
   13e68:	00da5a13          	srli	s4,s4,0xd
   13e6c:	2e0a0f63          	beqz	s4,1416a <__addtf3+0x3c8>
   13e70:	8552                	mv	a0,s4
   13e72:	5bb010ef          	jal	ra,15c2c <__clzdi2>
   13e76:	3551                	addiw	a0,a0,-12
   13e78:	04000813          	li	a6,64
   13e7c:	40a8083b          	subw	a6,a6,a0
   13e80:	00aa1a33          	sll	s4,s4,a0
   13e84:	01095833          	srl	a6,s2,a6
   13e88:	01486833          	or	a6,a6,s4
   13e8c:	00a91a33          	sll	s4,s2,a0
   13e90:	28954663          	blt	a0,s1,1411c <__addtf3+0x37a>
   13e94:	9d05                	subw	a0,a0,s1
   13e96:	0015071b          	addiw	a4,a0,1
   13e9a:	03f00793          	li	a5,63
   13e9e:	4ce7c763          	blt	a5,a4,1436c <__addtf3+0x5ca>
   13ea2:	04000793          	li	a5,64
   13ea6:	9f99                	subw	a5,a5,a4
   13ea8:	00f81933          	sll	s2,a6,a5
   13eac:	00ea56b3          	srl	a3,s4,a4
   13eb0:	00fa17b3          	sll	a5,s4,a5
   13eb4:	00d96933          	or	s2,s2,a3
   13eb8:	00f037b3          	snez	a5,a5
   13ebc:	00f96933          	or	s2,s2,a5
   13ec0:	00e85833          	srl	a6,a6,a4
   13ec4:	010965b3          	or	a1,s2,a6
   13ec8:	1e058063          	beqz	a1,140a8 <__addtf3+0x306>
   13ecc:	00797593          	andi	a1,s2,7
   13ed0:	00191693          	slli	a3,s2,0x1
   13ed4:	03f95793          	srli	a5,s2,0x3f
   13ed8:	00181713          	slli	a4,a6,0x1
   13edc:	0076f613          	andi	a2,a3,7
   13ee0:	973e                	add	a4,a4,a5
   13ee2:	4781                	li	a5,0
   13ee4:	ca11                	beqz	a2,13ef8 <__addtf3+0x156>
   13ee6:	4789                	li	a5,2
   13ee8:	6af98063          	beq	s3,a5,14588 <__addtf3+0x7e6>
   13eec:	478d                	li	a5,3
   13eee:	68f98263          	beq	s3,a5,14572 <__addtf3+0x7d0>
   13ef2:	4785                	li	a5,1
   13ef4:	66098263          	beqz	s3,14558 <__addtf3+0x7b6>
   13ef8:	4685                	li	a3,1
   13efa:	03469613          	slli	a2,a3,0x34
   13efe:	8f71                	and	a4,a4,a2
   13f00:	00173613          	seqz	a2,a4
   13f04:	4481                	li	s1,0
   13f06:	6a058563          	beqz	a1,145b0 <__addtf3+0x80e>
   13f0a:	4789                	li	a5,2
   13f0c:	2cf98963          	beq	s3,a5,141de <__addtf3+0x43c>
   13f10:	478d                	li	a5,3
   13f12:	2ef98263          	beq	s3,a5,141f6 <__addtf3+0x454>
   13f16:	4785                	li	a5,1
   13f18:	1e098463          	beqz	s3,14100 <__addtf3+0x35e>
   13f1c:	c219                	beqz	a2,13f22 <__addtf3+0x180>
   13f1e:	0027e793          	ori	a5,a5,2
   13f22:	4685                	li	a3,1
   13f24:	16ce                	slli	a3,a3,0x33
   13f26:	00d876b3          	and	a3,a6,a3
   13f2a:	1a068f63          	beqz	a3,140e8 <__addtf3+0x346>
   13f2e:	66a1                	lui	a3,0x8
   13f30:	00148713          	addi	a4,s1,1
   13f34:	fff68613          	addi	a2,a3,-1 # 7fff <exit-0x8121>
   13f38:	20c70863          	beq	a4,a2,14148 <__addtf3+0x3a6>
   13f3c:	56fd                	li	a3,-1
   13f3e:	03369593          	slli	a1,a3,0x33
   13f42:	15fd                	addi	a1,a1,-1
   13f44:	00b875b3          	and	a1,a6,a1
   13f48:	8f71                	and	a4,a4,a2
   13f4a:	03d59513          	slli	a0,a1,0x3d
   13f4e:	00395913          	srli	s2,s2,0x3
   13f52:	818d                	srli	a1,a1,0x3
   13f54:	82c1                	srli	a3,a3,0x10
   13f56:	1742                	slli	a4,a4,0x30
   13f58:	01256533          	or	a0,a0,s2
   13f5c:	8df5                	and	a1,a1,a3
   13f5e:	9341                	srli	a4,a4,0x30
   13f60:	043e                	slli	s0,s0,0xf
   13f62:	05c2                	slli	a1,a1,0x10
   13f64:	8c59                	or	s0,s0,a4
   13f66:	1442                	slli	s0,s0,0x30
   13f68:	81c1                	srli	a1,a1,0x10
   13f6a:	8dc1                	or	a1,a1,s0
   13f6c:	2c079163          	bnez	a5,1422e <__addtf3+0x48c>
   13f70:	70a2                	ld	ra,40(sp)
   13f72:	7402                	ld	s0,32(sp)
   13f74:	64e2                	ld	s1,24(sp)
   13f76:	6942                	ld	s2,16(sp)
   13f78:	69a2                	ld	s3,8(sp)
   13f7a:	6a02                	ld	s4,0(sp)
   13f7c:	6145                	addi	sp,sp,48
   13f7e:	8082                	ret
   13f80:	cbe9                	beqz	a5,14052 <__addtf3+0x2b0>
   13f82:	32049f63          	bnez	s1,142c0 <__addtf3+0x51e>
   13f86:	01f867b3          	or	a5,a6,t6
   13f8a:	50078563          	beqz	a5,14494 <__addtf3+0x6f2>
   13f8e:	fffece93          	not	t4,t4
   13f92:	2e81                	sext.w	t4,t4
   13f94:	6a0e8763          	beqz	t4,14642 <__addtf3+0x8a0>
   13f98:	33e31c63          	bne	t1,t5,142d0 <__addtf3+0x52e>
   13f9c:	01c76e33          	or	t3,a4,t3
   13fa0:	6a0e0d63          	beqz	t3,1465a <__addtf3+0x8b8>
   13fa4:	03275793          	srli	a5,a4,0x32
   13fa8:	0038d513          	srli	a0,a7,0x3
   13fac:	0017c793          	xori	a5,a5,1
   13fb0:	03d71593          	slli	a1,a4,0x3d
   13fb4:	8b85                	andi	a5,a5,1
   13fb6:	8e69                	and	a2,a2,a0
   13fb8:	00b66533          	or	a0,a2,a1
   13fbc:	0792                	slli	a5,a5,0x4
   13fbe:	00375593          	srli	a1,a4,0x3
   13fc2:	8436                	mv	s0,a3
   13fc4:	8d4d                	or	a0,a0,a1
   13fc6:	c149                	beqz	a0,14048 <__addtf3+0x2a6>
   13fc8:	6721                	lui	a4,0x8
   13fca:	4585                	li	a1,1
   13fcc:	4401                	li	s0,0
   13fce:	177d                	addi	a4,a4,-1
   13fd0:	15be                	slli	a1,a1,0x2f
   13fd2:	4501                	li	a0,0
   13fd4:	b771                	j	13f60 <__addtf3+0x1be>
   13fd6:	406486bb          	subw	a3,s1,t1
   13fda:	0006879b          	sext.w	a5,a3
   13fde:	1af05463          	blez	a5,14186 <__addtf3+0x3e4>
   13fe2:	0c030c63          	beqz	t1,140ba <__addtf3+0x318>
   13fe6:	5de48f63          	beq	s1,t5,145c4 <__addtf3+0x822>
   13fea:	4685                	li	a3,1
   13fec:	16ce                	slli	a3,a3,0x33
   13fee:	8f55                	or	a4,a4,a3
   13ff0:	07400693          	li	a3,116
   13ff4:	32f6c663          	blt	a3,a5,14320 <__addtf3+0x57e>
   13ff8:	03f00693          	li	a3,63
   13ffc:	44f6d763          	bge	a3,a5,1444a <__addtf3+0x6a8>
   14000:	fc07869b          	addiw	a3,a5,-64
   14004:	04000613          	li	a2,64
   14008:	00d756b3          	srl	a3,a4,a3
   1400c:	00c78a63          	beq	a5,a2,14020 <__addtf3+0x27e>
   14010:	08000613          	li	a2,128
   14014:	40f607bb          	subw	a5,a2,a5
   14018:	00f717b3          	sll	a5,a4,a5
   1401c:	00fe6e33          	or	t3,t3,a5
   14020:	01c03933          	snez	s2,t3
   14024:	00d96933          	or	s2,s2,a3
   14028:	a601                	j	14328 <__addtf3+0x586>
   1402a:	01c767b3          	or	a5,a4,t3
   1402e:	2c078e63          	beqz	a5,1430a <__addtf3+0x568>
   14032:	fffe879b          	addiw	a5,t4,-1
   14036:	4e078363          	beqz	a5,1451c <__addtf3+0x77a>
   1403a:	dde49fe3          	bne	s1,t5,13e18 <__addtf3+0x76>
   1403e:	01f86fb3          	or	t6,a6,t6
   14042:	3c0f9b63          	bnez	t6,14418 <__addtf3+0x676>
   14046:	4781                	li	a5,0
   14048:	6721                	lui	a4,0x8
   1404a:	177d                	addi	a4,a4,-1
   1404c:	4581                	li	a1,0
   1404e:	4501                	li	a0,0
   14050:	bf01                	j	13f60 <__addtf3+0x1be>
   14052:	00148893          	addi	a7,s1,1
   14056:	ffe28593          	addi	a1,t0,-2
   1405a:	00b8f5b3          	and	a1,a7,a1
   1405e:	22059a63          	bnez	a1,14292 <__addtf3+0x4f0>
   14062:	01f868b3          	or	a7,a6,t6
   14066:	01c765b3          	or	a1,a4,t3
   1406a:	1a049563          	bnez	s1,14214 <__addtf3+0x472>
   1406e:	4c088063          	beqz	a7,1452e <__addtf3+0x78c>
   14072:	4c058463          	beqz	a1,1453a <__addtf3+0x798>
   14076:	41cf8533          	sub	a0,t6,t3
   1407a:	00afb5b3          	sltu	a1,t6,a0
   1407e:	40e80633          	sub	a2,a6,a4
   14082:	8e0d                	sub	a2,a2,a1
   14084:	03365593          	srli	a1,a2,0x33
   14088:	8985                	andi	a1,a1,1
   1408a:	68058f63          	beqz	a1,14728 <__addtf3+0x986>
   1408e:	41fe0933          	sub	s2,t3,t6
   14092:	41070733          	sub	a4,a4,a6
   14096:	012e3e33          	sltu	t3,t3,s2
   1409a:	41c70833          	sub	a6,a4,t3
   1409e:	010965b3          	or	a1,s2,a6
   140a2:	8436                	mv	s0,a3
   140a4:	e20594e3          	bnez	a1,13ecc <__addtf3+0x12a>
   140a8:	4501                	li	a0,0
   140aa:	4481                	li	s1,0
   140ac:	4781                	li	a5,0
   140ae:	05c2                	slli	a1,a1,0x10
   140b0:	03149713          	slli	a4,s1,0x31
   140b4:	81c1                	srli	a1,a1,0x10
   140b6:	9345                	srli	a4,a4,0x31
   140b8:	b565                	j	13f60 <__addtf3+0x1be>
   140ba:	01c767b3          	or	a5,a4,t3
   140be:	48078063          	beqz	a5,1453e <__addtf3+0x79c>
   140c2:	fff6879b          	addiw	a5,a3,-1
   140c6:	3e078863          	beqz	a5,144b6 <__addtf3+0x714>
   140ca:	f3e493e3          	bne	s1,t5,13ff0 <__addtf3+0x24e>
   140ce:	01f867b3          	or	a5,a6,t6
   140d2:	dbb5                	beqz	a5,14046 <__addtf3+0x2a4>
   140d4:	03285793          	srli	a5,a6,0x32
   140d8:	0017c793          	xori	a5,a5,1
   140dc:	8b85                	andi	a5,a5,1
   140de:	0792                	slli	a5,a5,0x4
   140e0:	6721                	lui	a4,0x8
   140e2:	897e                	mv	s2,t6
   140e4:	fff70493          	addi	s1,a4,-1 # 7fff <exit-0x8121>
   140e8:	6721                	lui	a4,0x8
   140ea:	00395513          	srli	a0,s2,0x3
   140ee:	03d81693          	slli	a3,a6,0x3d
   140f2:	177d                	addi	a4,a4,-1
   140f4:	8d55                	or	a0,a0,a3
   140f6:	00385593          	srli	a1,a6,0x3
   140fa:	ece485e3          	beq	s1,a4,13fc4 <__addtf3+0x222>
   140fe:	bf45                	j	140ae <__addtf3+0x30c>
   14100:	00f97713          	andi	a4,s2,15
   14104:	4691                	li	a3,4
   14106:	e0d70be3          	beq	a4,a3,13f1c <__addtf3+0x17a>
   1410a:	00490713          	addi	a4,s2,4
   1410e:	01273933          	sltu	s2,a4,s2
   14112:	984a                	add	a6,a6,s2
   14114:	893a                	mv	s2,a4
   14116:	e00614e3          	bnez	a2,13f1e <__addtf3+0x17c>
   1411a:	b521                	j	13f22 <__addtf3+0x180>
   1411c:	57fd                	li	a5,-1
   1411e:	17ce                	slli	a5,a5,0x33
   14120:	17fd                	addi	a5,a5,-1
   14122:	8c89                	sub	s1,s1,a0
   14124:	00f87833          	and	a6,a6,a5
   14128:	8952                	mv	s2,s4
   1412a:	010965b3          	or	a1,s2,a6
   1412e:	00797793          	andi	a5,s2,7
   14132:	d8048be3          	beqz	s1,13ec8 <__addtf3+0x126>
   14136:	4601                	li	a2,0
   14138:	dc0799e3          	bnez	a5,13f0a <__addtf3+0x168>
   1413c:	4685                	li	a3,1
   1413e:	16ce                	slli	a3,a3,0x33
   14140:	00d876b3          	and	a3,a6,a3
   14144:	4781                	li	a5,0
   14146:	b3d5                	j	13f2a <__addtf3+0x188>
   14148:	0a098e63          	beqz	s3,14204 <__addtf3+0x462>
   1414c:	470d                	li	a4,3
   1414e:	2ee98463          	beq	s3,a4,14436 <__addtf3+0x694>
   14152:	4709                	li	a4,2
   14154:	0ae98663          	beq	s3,a4,14200 <__addtf3+0x45e>
   14158:	557d                	li	a0,-1
   1415a:	6721                	lui	a4,0x8
   1415c:	0057e793          	ori	a5,a5,5
   14160:	00355593          	srli	a1,a0,0x3
   14164:	ffe70493          	addi	s1,a4,-2 # 7ffe <exit-0x8122>
   14168:	b799                	j	140ae <__addtf3+0x30c>
   1416a:	854a                	mv	a0,s2
   1416c:	2c1010ef          	jal	ra,15c2c <__clzdi2>
   14170:	ff45081b          	addiw	a6,a0,-12
   14174:	03f00793          	li	a5,63
   14178:	0345051b          	addiw	a0,a0,52
   1417c:	01091833          	sll	a6,s2,a6
   14180:	d0a7c8e3          	blt	a5,a0,13e90 <__addtf3+0xee>
   14184:	b9d5                	j	13e78 <__addtf3+0xd6>
   14186:	cfd5                	beqz	a5,14242 <__addtf3+0x4a0>
   14188:	24048a63          	beqz	s1,143dc <__addtf3+0x63a>
   1418c:	5be30863          	beq	t1,t5,1473c <__addtf3+0x99a>
   14190:	4785                	li	a5,1
   14192:	17ce                	slli	a5,a5,0x33
   14194:	40d006bb          	negw	a3,a3
   14198:	00f86833          	or	a6,a6,a5
   1419c:	07400793          	li	a5,116
   141a0:	44d7c663          	blt	a5,a3,145ec <__addtf3+0x84a>
   141a4:	03f00793          	li	a5,63
   141a8:	4cd7c963          	blt	a5,a3,1467a <__addtf3+0x8d8>
   141ac:	04000793          	li	a5,64
   141b0:	9f95                	subw	a5,a5,a3
   141b2:	00f81933          	sll	s2,a6,a5
   141b6:	00dfd633          	srl	a2,t6,a3
   141ba:	00ff97b3          	sll	a5,t6,a5
   141be:	00c96933          	or	s2,s2,a2
   141c2:	00f037b3          	snez	a5,a5
   141c6:	00d856b3          	srl	a3,a6,a3
   141ca:	00f96933          	or	s2,s2,a5
   141ce:	9736                	add	a4,a4,a3
   141d0:	9972                	add	s2,s2,t3
   141d2:	01c93e33          	sltu	t3,s2,t3
   141d6:	00ee0833          	add	a6,t3,a4
   141da:	849a                	mv	s1,t1
   141dc:	aa91                	j	14330 <__addtf3+0x58e>
   141de:	4785                	li	a5,1
   141e0:	d2040ee3          	beqz	s0,13f1c <__addtf3+0x17a>
   141e4:	00890713          	addi	a4,s2,8
   141e8:	01273933          	sltu	s2,a4,s2
   141ec:	984a                	add	a6,a6,s2
   141ee:	893a                	mv	s2,a4
   141f0:	d20617e3          	bnez	a2,13f1e <__addtf3+0x17c>
   141f4:	b33d                	j	13f22 <__addtf3+0x180>
   141f6:	4785                	li	a5,1
   141f8:	d475                	beqz	s0,141e4 <__addtf3+0x442>
   141fa:	d20612e3          	bnez	a2,13f1e <__addtf3+0x17c>
   141fe:	b315                	j	13f22 <__addtf3+0x180>
   14200:	22040d63          	beqz	s0,1443a <__addtf3+0x698>
   14204:	0057e793          	ori	a5,a5,5
   14208:	b581                	j	14048 <__addtf3+0x2a6>
   1420a:	01c76933          	or	s2,a4,t3
   1420e:	01203933          	snez	s2,s2
   14212:	b935                	j	13e4e <__addtf3+0xac>
   14214:	2be48963          	beq	s1,t5,144c6 <__addtf3+0x724>
   14218:	2de30f63          	beq	t1,t5,144f6 <__addtf3+0x754>
   1421c:	2a089f63          	bnez	a7,144da <__addtf3+0x738>
   14220:	2e059463          	bnez	a1,14508 <__addtf3+0x766>
   14224:	0ffff5b7          	lui	a1,0xffff
   14228:	4501                	li	a0,0
   1422a:	158e                	slli	a1,a1,0x23
   1422c:	47c1                	li	a5,16
   1422e:	0017a073          	csrs	fflags,a5
   14232:	70a2                	ld	ra,40(sp)
   14234:	7402                	ld	s0,32(sp)
   14236:	64e2                	ld	s1,24(sp)
   14238:	6942                	ld	s2,16(sp)
   1423a:	69a2                	ld	s3,8(sp)
   1423c:	6a02                	ld	s4,0(sp)
   1423e:	6145                	addi	sp,sp,48
   14240:	8082                	ret
   14242:	00148693          	addi	a3,s1,1
   14246:	ffe28593          	addi	a1,t0,-2
   1424a:	00b6feb3          	and	t4,a3,a1
   1424e:	220e9163          	bnez	t4,14470 <__addtf3+0x6ce>
   14252:	01f866b3          	or	a3,a6,t6
   14256:	3c049563          	bnez	s1,14620 <__addtf3+0x87e>
   1425a:	01c765b3          	or	a1,a4,t3
   1425e:	40068b63          	beqz	a3,14674 <__addtf3+0x8d2>
   14262:	2c058c63          	beqz	a1,1453a <__addtf3+0x798>
   14266:	01cf8933          	add	s2,t6,t3
   1426a:	9742                	add	a4,a4,a6
   1426c:	01f93fb3          	sltu	t6,s2,t6
   14270:	01f70833          	add	a6,a4,t6
   14274:	03385793          	srli	a5,a6,0x33
   14278:	8b85                	andi	a5,a5,1
   1427a:	c40785e3          	beqz	a5,13ec4 <__addtf3+0x122>
   1427e:	03389513          	slli	a0,a7,0x33
   14282:	fff50793          	addi	a5,a0,-1
   14286:	00f87833          	and	a6,a6,a5
   1428a:	4485                	li	s1,1
   1428c:	00797793          	andi	a5,s2,7
   14290:	b55d                	j	14136 <__addtf3+0x394>
   14292:	41cf8933          	sub	s2,t6,t3
   14296:	012fb633          	sltu	a2,t6,s2
   1429a:	40e80a33          	sub	s4,a6,a4
   1429e:	40ca0a33          	sub	s4,s4,a2
   142a2:	033a5613          	srli	a2,s4,0x33
   142a6:	8a05                	andi	a2,a2,1
   142a8:	1e061d63          	bnez	a2,144a2 <__addtf3+0x700>
   142ac:	014965b3          	or	a1,s2,s4
   142b0:	ba059ee3          	bnez	a1,13e6c <__addtf3+0xca>
   142b4:	19f9                	addi	s3,s3,-2
   142b6:	0019b413          	seqz	s0,s3
   142ba:	4501                	li	a0,0
   142bc:	4481                	li	s1,0
   142be:	bbc5                	j	140ae <__addtf3+0x30c>
   142c0:	cde30ee3          	beq	t1,t5,13f9c <__addtf3+0x1fa>
   142c4:	4785                	li	a5,1
   142c6:	17ce                	slli	a5,a5,0x33
   142c8:	41d00ebb          	negw	t4,t4
   142cc:	00f86833          	or	a6,a6,a5
   142d0:	07400793          	li	a5,116
   142d4:	0fd7c763          	blt	a5,t4,143c2 <__addtf3+0x620>
   142d8:	03f00793          	li	a5,63
   142dc:	31d7cd63          	blt	a5,t4,145f6 <__addtf3+0x854>
   142e0:	04000793          	li	a5,64
   142e4:	41d787bb          	subw	a5,a5,t4
   142e8:	00f81933          	sll	s2,a6,a5
   142ec:	01dfd633          	srl	a2,t6,t4
   142f0:	00ff97b3          	sll	a5,t6,a5
   142f4:	00c96933          	or	s2,s2,a2
   142f8:	00f037b3          	snez	a5,a5
   142fc:	01d85eb3          	srl	t4,a6,t4
   14300:	00f96933          	or	s2,s2,a5
   14304:	41d70733          	sub	a4,a4,t4
   14308:	a0c9                	j	143ca <__addtf3+0x628>
   1430a:	897e                	mv	s2,t6
   1430c:	e1e49fe3          	bne	s1,t5,1412a <__addtf3+0x388>
   14310:	01f867b3          	or	a5,a6,t6
   14314:	dc0790e3          	bnez	a5,140d4 <__addtf3+0x332>
   14318:	4501                	li	a0,0
   1431a:	4581                	li	a1,0
   1431c:	4781                	li	a5,0
   1431e:	b15d                	j	13fc4 <__addtf3+0x222>
   14320:	01c76933          	or	s2,a4,t3
   14324:	01203933          	snez	s2,s2
   14328:	997e                	add	s2,s2,t6
   1432a:	01f93fb3          	sltu	t6,s2,t6
   1432e:	987e                	add	a6,a6,t6
   14330:	03385793          	srli	a5,a6,0x33
   14334:	8b85                	andi	a5,a5,1
   14336:	de078ae3          	beqz	a5,1412a <__addtf3+0x388>
   1433a:	6721                	lui	a4,0x8
   1433c:	0485                	addi	s1,s1,1
   1433e:	fff70793          	addi	a5,a4,-1 # 7fff <exit-0x8121>
   14342:	24f48763          	beq	s1,a5,14590 <__addtf3+0x7ee>
   14346:	577d                	li	a4,-1
   14348:	174e                	slli	a4,a4,0x33
   1434a:	177d                	addi	a4,a4,-1
   1434c:	00e87733          	and	a4,a6,a4
   14350:	00195793          	srli	a5,s2,0x1
   14354:	00197913          	andi	s2,s2,1
   14358:	0127e7b3          	or	a5,a5,s2
   1435c:	03f71913          	slli	s2,a4,0x3f
   14360:	00f96933          	or	s2,s2,a5
   14364:	00175813          	srli	a6,a4,0x1
   14368:	8b9d                	andi	a5,a5,7
   1436a:	b3f1                	j	14136 <__addtf3+0x394>
   1436c:	fc15051b          	addiw	a0,a0,-63
   14370:	04000793          	li	a5,64
   14374:	00a855b3          	srl	a1,a6,a0
   14378:	00f70963          	beq	a4,a5,1438a <__addtf3+0x5e8>
   1437c:	08000793          	li	a5,128
   14380:	9f99                	subw	a5,a5,a4
   14382:	00f81833          	sll	a6,a6,a5
   14386:	010a6a33          	or	s4,s4,a6
   1438a:	01403a33          	snez	s4,s4
   1438e:	00ba65b3          	or	a1,s4,a1
   14392:	892e                	mv	s2,a1
   14394:	4801                	li	a6,0
   14396:	be0d                	j	13ec8 <__addtf3+0x126>
   14398:	fc07869b          	addiw	a3,a5,-64
   1439c:	04000613          	li	a2,64
   143a0:	00d756b3          	srl	a3,a4,a3
   143a4:	00c78a63          	beq	a5,a2,143b8 <__addtf3+0x616>
   143a8:	08000613          	li	a2,128
   143ac:	40f607bb          	subw	a5,a2,a5
   143b0:	00f717b3          	sll	a5,a4,a5
   143b4:	00fe6e33          	or	t3,t3,a5
   143b8:	01c03933          	snez	s2,t3
   143bc:	00d96933          	or	s2,s2,a3
   143c0:	b479                	j	13e4e <__addtf3+0xac>
   143c2:	01f86933          	or	s2,a6,t6
   143c6:	01203933          	snez	s2,s2
   143ca:	412e0933          	sub	s2,t3,s2
   143ce:	012e3e33          	sltu	t3,t3,s2
   143d2:	41c70833          	sub	a6,a4,t3
   143d6:	849a                	mv	s1,t1
   143d8:	8436                	mv	s0,a3
   143da:	b441                	j	13e5a <__addtf3+0xb8>
   143dc:	01f867b3          	or	a5,a6,t6
   143e0:	26078f63          	beqz	a5,1465e <__addtf3+0x8bc>
   143e4:	fff6c693          	not	a3,a3
   143e8:	2681                	sext.w	a3,a3
   143ea:	2e068963          	beqz	a3,146dc <__addtf3+0x93a>
   143ee:	dbe317e3          	bne	t1,t5,1419c <__addtf3+0x3fa>
   143f2:	01c76e33          	or	t3,a4,t3
   143f6:	c40e08e3          	beqz	t3,14046 <__addtf3+0x2a4>
   143fa:	03275793          	srli	a5,a4,0x32
   143fe:	0017c793          	xori	a5,a5,1
   14402:	0038d693          	srli	a3,a7,0x3
   14406:	8b85                	andi	a5,a5,1
   14408:	03d71513          	slli	a0,a4,0x3d
   1440c:	8ef1                	and	a3,a3,a2
   1440e:	0792                	slli	a5,a5,0x4
   14410:	8d55                	or	a0,a0,a3
   14412:	00375593          	srli	a1,a4,0x3
   14416:	b67d                	j	13fc4 <__addtf3+0x222>
   14418:	03285793          	srli	a5,a6,0x32
   1441c:	0038d713          	srli	a4,a7,0x3
   14420:	0017c793          	xori	a5,a5,1
   14424:	8d79                	and	a0,a0,a4
   14426:	8b85                	andi	a5,a5,1
   14428:	03d81713          	slli	a4,a6,0x3d
   1442c:	0792                	slli	a5,a5,0x4
   1442e:	8d59                	or	a0,a0,a4
   14430:	00385593          	srli	a1,a6,0x3
   14434:	be41                	j	13fc4 <__addtf3+0x222>
   14436:	dc0407e3          	beqz	s0,14204 <__addtf3+0x462>
   1443a:	557d                	li	a0,-1
   1443c:	0057e793          	ori	a5,a5,5
   14440:	00355593          	srli	a1,a0,0x3
   14444:	ffe68493          	addi	s1,a3,-2
   14448:	b19d                	j	140ae <__addtf3+0x30c>
   1444a:	04000693          	li	a3,64
   1444e:	9e9d                	subw	a3,a3,a5
   14450:	00d71933          	sll	s2,a4,a3
   14454:	00fe5633          	srl	a2,t3,a5
   14458:	00de16b3          	sll	a3,t3,a3
   1445c:	00c96933          	or	s2,s2,a2
   14460:	00d036b3          	snez	a3,a3
   14464:	00f75733          	srl	a4,a4,a5
   14468:	00d96933          	or	s2,s2,a3
   1446c:	983a                	add	a6,a6,a4
   1446e:	bd6d                	j	14328 <__addtf3+0x586>
   14470:	23e68a63          	beq	a3,t5,146a4 <__addtf3+0x902>
   14474:	01cf87b3          	add	a5,t6,t3
   14478:	9742                	add	a4,a4,a6
   1447a:	01f7bfb3          	sltu	t6,a5,t6
   1447e:	977e                	add	a4,a4,t6
   14480:	8385                	srli	a5,a5,0x1
   14482:	03f71913          	slli	s2,a4,0x3f
   14486:	00f96933          	or	s2,s2,a5
   1448a:	00175813          	srli	a6,a4,0x1
   1448e:	8b9d                	andi	a5,a5,7
   14490:	84b6                	mv	s1,a3
   14492:	b155                	j	14136 <__addtf3+0x394>
   14494:	23e30763          	beq	t1,t5,146c2 <__addtf3+0x920>
   14498:	883a                	mv	a6,a4
   1449a:	8972                	mv	s2,t3
   1449c:	849a                	mv	s1,t1
   1449e:	8436                	mv	s0,a3
   144a0:	b169                	j	1412a <__addtf3+0x388>
   144a2:	41fe0933          	sub	s2,t3,t6
   144a6:	41070a33          	sub	s4,a4,a6
   144aa:	012e3e33          	sltu	t3,t3,s2
   144ae:	41ca0a33          	sub	s4,s4,t3
   144b2:	8436                	mv	s0,a3
   144b4:	ba65                	j	13e6c <__addtf3+0xca>
   144b6:	01cf8933          	add	s2,t6,t3
   144ba:	9742                	add	a4,a4,a6
   144bc:	01f93fb3          	sltu	t6,s2,t6
   144c0:	01f70833          	add	a6,a4,t6
   144c4:	b5b5                	j	14330 <__addtf3+0x58e>
   144c6:	02088663          	beqz	a7,144f2 <__addtf3+0x750>
   144ca:	03285793          	srli	a5,a6,0x32
   144ce:	0017c793          	xori	a5,a5,1
   144d2:	8b85                	andi	a5,a5,1
   144d4:	0792                	slli	a5,a5,0x4
   144d6:	02930063          	beq	t1,s1,144f6 <__addtf3+0x754>
   144da:	ae0597e3          	bnez	a1,13fc8 <__addtf3+0x226>
   144de:	00351693          	slli	a3,a0,0x3
   144e2:	03d81713          	slli	a4,a6,0x3d
   144e6:	828d                	srli	a3,a3,0x3
   144e8:	00d76533          	or	a0,a4,a3
   144ec:	00385593          	srli	a1,a6,0x3
   144f0:	bcd1                	j	13fc4 <__addtf3+0x222>
   144f2:	d29317e3          	bne	t1,s1,14220 <__addtf3+0x47e>
   144f6:	d20583e3          	beqz	a1,1421c <__addtf3+0x47a>
   144fa:	03275593          	srli	a1,a4,0x32
   144fe:	8985                	andi	a1,a1,1
   14500:	e191                	bnez	a1,14504 <__addtf3+0x762>
   14502:	47c1                	li	a5,16
   14504:	ac0892e3          	bnez	a7,13fc8 <__addtf3+0x226>
   14508:	060e                	slli	a2,a2,0x3
   1450a:	03d71593          	slli	a1,a4,0x3d
   1450e:	820d                	srli	a2,a2,0x3
   14510:	00b66533          	or	a0,a2,a1
   14514:	8436                	mv	s0,a3
   14516:	00375593          	srli	a1,a4,0x3
   1451a:	b46d                	j	13fc4 <__addtf3+0x222>
   1451c:	41cf8933          	sub	s2,t6,t3
   14520:	40e80733          	sub	a4,a6,a4
   14524:	012fbfb3          	sltu	t6,t6,s2
   14528:	41f70833          	sub	a6,a4,t6
   1452c:	b23d                	j	13e5a <__addtf3+0xb8>
   1452e:	12058e63          	beqz	a1,1466a <__addtf3+0x8c8>
   14532:	4581                	li	a1,0
   14534:	883a                	mv	a6,a4
   14536:	8ff2                	mv	t6,t3
   14538:	8436                	mv	s0,a3
   1453a:	897e                	mv	s2,t6
   1453c:	ba51                	j	13ed0 <__addtf3+0x12e>
   1453e:	897e                	mv	s2,t6
   14540:	bfe495e3          	bne	s1,t5,1412a <__addtf3+0x388>
   14544:	01f867b3          	or	a5,a6,t6
   14548:	dc0788e3          	beqz	a5,14318 <__addtf3+0x576>
   1454c:	03285793          	srli	a5,a6,0x32
   14550:	0017c793          	xori	a5,a5,1
   14554:	0792                	slli	a5,a5,0x4
   14556:	b669                	j	140e0 <__addtf3+0x33e>
   14558:	00f6f613          	andi	a2,a3,15
   1455c:	4511                	li	a0,4
   1455e:	98a60de3          	beq	a2,a0,13ef8 <__addtf3+0x156>
   14562:	ffc6b693          	sltiu	a3,a3,-4
   14566:	0016c693          	xori	a3,a3,1
   1456a:	1682                	slli	a3,a3,0x20
   1456c:	9281                	srli	a3,a3,0x20
   1456e:	9736                	add	a4,a4,a3
   14570:	b261                	j	13ef8 <__addtf3+0x156>
   14572:	4785                	li	a5,1
   14574:	980412e3          	bnez	s0,13ef8 <__addtf3+0x156>
   14578:	ff86b693          	sltiu	a3,a3,-8
   1457c:	0016c693          	xori	a3,a3,1
   14580:	1682                	slli	a3,a3,0x20
   14582:	9281                	srli	a3,a3,0x20
   14584:	9736                	add	a4,a4,a3
   14586:	ba8d                	j	13ef8 <__addtf3+0x156>
   14588:	4785                	li	a5,1
   1458a:	960407e3          	beqz	s0,13ef8 <__addtf3+0x156>
   1458e:	b7ed                	j	14578 <__addtf3+0x7d6>
   14590:	02098863          	beqz	s3,145c0 <__addtf3+0x81e>
   14594:	478d                	li	a5,3
   14596:	1cf98763          	beq	s3,a5,14764 <__addtf3+0x9c2>
   1459a:	4689                	li	a3,2
   1459c:	4795                	li	a5,5
   1459e:	bad99de3          	bne	s3,a3,14158 <__addtf3+0x3b6>
   145a2:	aa0413e3          	bnez	s0,14048 <__addtf3+0x2a6>
   145a6:	587d                	li	a6,-1
   145a8:	597d                	li	s2,-1
   145aa:	ffe70493          	addi	s1,a4,-2
   145ae:	ba95                	j	13f22 <__addtf3+0x180>
   145b0:	16ce                	slli	a3,a3,0x33
   145b2:	00d876b3          	and	a3,a6,a3
   145b6:	96071ae3          	bnez	a4,13f2a <__addtf3+0x188>
   145ba:	960788e3          	beqz	a5,13f2a <__addtf3+0x188>
   145be:	b285                	j	13f1e <__addtf3+0x17c>
   145c0:	4795                	li	a5,5
   145c2:	b459                	j	14048 <__addtf3+0x2a6>
   145c4:	01f86fb3          	or	t6,a6,t6
   145c8:	a60f8fe3          	beqz	t6,14046 <__addtf3+0x2a4>
   145cc:	03285793          	srli	a5,a6,0x32
   145d0:	0017c793          	xori	a5,a5,1
   145d4:	0038d693          	srli	a3,a7,0x3
   145d8:	8b85                	andi	a5,a5,1
   145da:	03d81713          	slli	a4,a6,0x3d
   145de:	8ee9                	and	a3,a3,a0
   145e0:	0792                	slli	a5,a5,0x4
   145e2:	00d76533          	or	a0,a4,a3
   145e6:	00385593          	srli	a1,a6,0x3
   145ea:	bae9                	j	13fc4 <__addtf3+0x222>
   145ec:	01f86933          	or	s2,a6,t6
   145f0:	01203933          	snez	s2,s2
   145f4:	bef1                	j	141d0 <__addtf3+0x42e>
   145f6:	fc0e879b          	addiw	a5,t4,-64
   145fa:	04000613          	li	a2,64
   145fe:	00f857b3          	srl	a5,a6,a5
   14602:	00ce8a63          	beq	t4,a2,14616 <__addtf3+0x874>
   14606:	08000613          	li	a2,128
   1460a:	41d6063b          	subw	a2,a2,t4
   1460e:	00c81633          	sll	a2,a6,a2
   14612:	00cfefb3          	or	t6,t6,a2
   14616:	01f03933          	snez	s2,t6
   1461a:	00f96933          	or	s2,s2,a5
   1461e:	b375                	j	143ca <__addtf3+0x628>
   14620:	0de48763          	beq	s1,t5,146ee <__addtf3+0x94c>
   14624:	17e30863          	beq	t1,t5,14794 <__addtf3+0x9f2>
   14628:	c6fd                	beqz	a3,14716 <__addtf3+0x974>
   1462a:	01c76e33          	or	t3,a4,t3
   1462e:	980e1de3          	bnez	t3,13fc8 <__addtf3+0x226>
   14632:	050e                	slli	a0,a0,0x3
   14634:	810d                	srli	a0,a0,0x3
   14636:	03d81713          	slli	a4,a6,0x3d
   1463a:	8d59                	or	a0,a0,a4
   1463c:	00385593          	srli	a1,a6,0x3
   14640:	b251                	j	13fc4 <__addtf3+0x222>
   14642:	41fe0933          	sub	s2,t3,t6
   14646:	41070733          	sub	a4,a4,a6
   1464a:	012e3e33          	sltu	t3,t3,s2
   1464e:	41c70833          	sub	a6,a4,t3
   14652:	849a                	mv	s1,t1
   14654:	8436                	mv	s0,a3
   14656:	805ff06f          	j	13e5a <__addtf3+0xb8>
   1465a:	8436                	mv	s0,a3
   1465c:	b2ed                	j	14046 <__addtf3+0x2a4>
   1465e:	11e30c63          	beq	t1,t5,14776 <__addtf3+0x9d4>
   14662:	883a                	mv	a6,a4
   14664:	8972                	mv	s2,t3
   14666:	849a                	mv	s1,t1
   14668:	b4c9                	j	1412a <__addtf3+0x388>
   1466a:	19f9                	addi	s3,s3,-2
   1466c:	0019b413          	seqz	s0,s3
   14670:	4501                	li	a0,0
   14672:	bc35                	j	140ae <__addtf3+0x30c>
   14674:	883a                	mv	a6,a4
   14676:	8972                	mv	s2,t3
   14678:	b881                	j	13ec8 <__addtf3+0x126>
   1467a:	fc06879b          	addiw	a5,a3,-64
   1467e:	04000613          	li	a2,64
   14682:	00f857b3          	srl	a5,a6,a5
   14686:	00c68a63          	beq	a3,a2,1469a <__addtf3+0x8f8>
   1468a:	08000613          	li	a2,128
   1468e:	40d606bb          	subw	a3,a2,a3
   14692:	00d816b3          	sll	a3,a6,a3
   14696:	00dfefb3          	or	t6,t6,a3
   1469a:	01f03933          	snez	s2,t6
   1469e:	00f96933          	or	s2,s2,a5
   146a2:	b63d                	j	141d0 <__addtf3+0x42e>
   146a4:	f0098ee3          	beqz	s3,145c0 <__addtf3+0x81e>
   146a8:	478d                	li	a5,3
   146aa:	10f98263          	beq	s3,a5,147ae <__addtf3+0xa0c>
   146ae:	4709                	li	a4,2
   146b0:	4795                	li	a5,5
   146b2:	aae993e3          	bne	s3,a4,14158 <__addtf3+0x3b6>
   146b6:	980419e3          	bnez	s0,14048 <__addtf3+0x2a6>
   146ba:	587d                	li	a6,-1
   146bc:	597d                	li	s2,-1
   146be:	84ae                	mv	s1,a1
   146c0:	b08d                	j	13f22 <__addtf3+0x180>
   146c2:	01c767b3          	or	a5,a4,t3
   146c6:	c7e9                	beqz	a5,14790 <__addtf3+0x9ee>
   146c8:	03275793          	srli	a5,a4,0x32
   146cc:	0017c793          	xori	a5,a5,1
   146d0:	8b85                	andi	a5,a5,1
   146d2:	0792                	slli	a5,a5,0x4
   146d4:	883a                	mv	a6,a4
   146d6:	8ff2                	mv	t6,t3
   146d8:	8436                	mv	s0,a3
   146da:	b419                	j	140e0 <__addtf3+0x33e>
   146dc:	01cf8933          	add	s2,t6,t3
   146e0:	9742                	add	a4,a4,a6
   146e2:	01c93e33          	sltu	t3,s2,t3
   146e6:	01c70833          	add	a6,a4,t3
   146ea:	849a                	mv	s1,t1
   146ec:	b191                	j	14330 <__addtf3+0x58e>
   146ee:	cacd                	beqz	a3,147a0 <__addtf3+0x9fe>
   146f0:	03285793          	srli	a5,a6,0x32
   146f4:	0017c793          	xori	a5,a5,1
   146f8:	8b85                	andi	a5,a5,1
   146fa:	0792                	slli	a5,a5,0x4
   146fc:	f29317e3          	bne	t1,s1,1462a <__addtf3+0x888>
   14700:	01c76e33          	or	t3,a4,t3
   14704:	f20e07e3          	beqz	t3,14632 <__addtf3+0x890>
   14708:	03275593          	srli	a1,a4,0x32
   1470c:	8985                	andi	a1,a1,1
   1470e:	e191                	bnez	a1,14712 <__addtf3+0x970>
   14710:	47c1                	li	a5,16
   14712:	8a069be3          	bnez	a3,13fc8 <__addtf3+0x226>
   14716:	060e                	slli	a2,a2,0x3
   14718:	820d                	srli	a2,a2,0x3
   1471a:	03d71693          	slli	a3,a4,0x3d
   1471e:	00d66533          	or	a0,a2,a3
   14722:	00375593          	srli	a1,a4,0x3
   14726:	b879                	j	13fc4 <__addtf3+0x222>
   14728:	00c565b3          	or	a1,a0,a2
   1472c:	dd9d                	beqz	a1,1466a <__addtf3+0x8c8>
   1472e:	8faa                	mv	t6,a0
   14730:	00757593          	andi	a1,a0,7
   14734:	8832                	mv	a6,a2
   14736:	897e                	mv	s2,t6
   14738:	f98ff06f          	j	13ed0 <__addtf3+0x12e>
   1473c:	01c76e33          	or	t3,a4,t3
   14740:	900e03e3          	beqz	t3,14046 <__addtf3+0x2a4>
   14744:	03275793          	srli	a5,a4,0x32
   14748:	0038d513          	srli	a0,a7,0x3
   1474c:	0017c793          	xori	a5,a5,1
   14750:	8b85                	andi	a5,a5,1
   14752:	8e69                	and	a2,a2,a0
   14754:	03d71693          	slli	a3,a4,0x3d
   14758:	0792                	slli	a5,a5,0x4
   1475a:	00d66533          	or	a0,a2,a3
   1475e:	00375593          	srli	a1,a4,0x3
   14762:	b08d                	j	13fc4 <__addtf3+0x222>
   14764:	e4040ee3          	beqz	s0,145c0 <__addtf3+0x81e>
   14768:	ffe70493          	addi	s1,a4,-2
   1476c:	4795                	li	a5,5
   1476e:	587d                	li	a6,-1
   14770:	597d                	li	s2,-1
   14772:	fb0ff06f          	j	13f22 <__addtf3+0x180>
   14776:	01c767b3          	or	a5,a4,t3
   1477a:	b8078fe3          	beqz	a5,14318 <__addtf3+0x576>
   1477e:	03275793          	srli	a5,a4,0x32
   14782:	0017c793          	xori	a5,a5,1
   14786:	8b85                	andi	a5,a5,1
   14788:	0792                	slli	a5,a5,0x4
   1478a:	883a                	mv	a6,a4
   1478c:	8ff2                	mv	t6,t3
   1478e:	ba89                	j	140e0 <__addtf3+0x33e>
   14790:	8436                	mv	s0,a3
   14792:	b659                	j	14318 <__addtf3+0x576>
   14794:	01c76e33          	or	t3,a4,t3
   14798:	f60e18e3          	bnez	t3,14708 <__addtf3+0x966>
   1479c:	dead                	beqz	a3,14716 <__addtf3+0x974>
   1479e:	bd51                	j	14632 <__addtf3+0x890>
   147a0:	f6931be3          	bne	t1,s1,14716 <__addtf3+0x974>
   147a4:	01c76e33          	or	t3,a4,t3
   147a8:	f60e10e3          	bnez	t3,14708 <__addtf3+0x966>
   147ac:	b7ad                	j	14716 <__addtf3+0x974>
   147ae:	e00409e3          	beqz	s0,145c0 <__addtf3+0x81e>
   147b2:	84ae                	mv	s1,a1
   147b4:	4795                	li	a5,5
   147b6:	587d                	li	a6,-1
   147b8:	597d                	li	s2,-1
   147ba:	f68ff06f          	j	13f22 <__addtf3+0x180>

00000000000147be <__eqtf2>:
   147be:	832a                	mv	t1,a0
   147c0:	002027f3          	frrm	a5
   147c4:	6721                	lui	a4,0x8
   147c6:	177d                	addi	a4,a4,-1
   147c8:	0305d813          	srli	a6,a1,0x30
   147cc:	57fd                	li	a5,-1
   147ce:	83c1                	srli	a5,a5,0x10
   147d0:	0306d893          	srli	a7,a3,0x30
   147d4:	00e87833          	and	a6,a6,a4
   147d8:	00f5fe33          	and	t3,a1,a5
   147dc:	00e8f8b3          	and	a7,a7,a4
   147e0:	8ff5                	and	a5,a5,a3
   147e2:	91fd                	srli	a1,a1,0x3f
   147e4:	92fd                	srli	a3,a3,0x3f
   147e6:	02e80063          	beq	a6,a4,14806 <__eqtf2+0x48>
   147ea:	00e88663          	beq	a7,a4,147f6 <__eqtf2+0x38>
   147ee:	4505                	li	a0,1
   147f0:	03180463          	beq	a6,a7,14818 <__eqtf2+0x5a>
   147f4:	8082                	ret
   147f6:	8e5d                	or	a2,a2,a5
   147f8:	c609                	beqz	a2,14802 <__eqtf2+0x44>
   147fa:	93bd                	srli	a5,a5,0x2f
   147fc:	e399                	bnez	a5,14802 <__eqtf2+0x44>
   147fe:	00186073          	csrsi	fflags,16
   14802:	4505                	li	a0,1
   14804:	8082                	ret
   14806:	00ae6733          	or	a4,t3,a0
   1480a:	e71d                	bnez	a4,14838 <__eqtf2+0x7a>
   1480c:	4505                	li	a0,1
   1480e:	ff0893e3          	bne	a7,a6,147f4 <__eqtf2+0x36>
   14812:	00c7e733          	or	a4,a5,a2
   14816:	f375                	bnez	a4,147fa <__eqtf2+0x3c>
   14818:	4505                	li	a0,1
   1481a:	fcfe1de3          	bne	t3,a5,147f4 <__eqtf2+0x36>
   1481e:	fcc31be3          	bne	t1,a2,147f4 <__eqtf2+0x36>
   14822:	4501                	li	a0,0
   14824:	fcd588e3          	beq	a1,a3,147f4 <__eqtf2+0x36>
   14828:	4505                	li	a0,1
   1482a:	fc0815e3          	bnez	a6,147f4 <__eqtf2+0x36>
   1482e:	006e6e33          	or	t3,t3,t1
   14832:	01c03533          	snez	a0,t3
   14836:	8082                	ret
   14838:	02fe5e13          	srli	t3,t3,0x2f
   1483c:	fc0e01e3          	beqz	t3,147fe <__eqtf2+0x40>
   14840:	4505                	li	a0,1
   14842:	fb0899e3          	bne	a7,a6,147f4 <__eqtf2+0x36>
   14846:	8e5d                	or	a2,a2,a5
   14848:	fa4d                	bnez	a2,147fa <__eqtf2+0x3c>
   1484a:	8082                	ret

000000000001484c <__multf3>:
   1484c:	7159                	addi	sp,sp,-112
   1484e:	f0a2                	sd	s0,96(sp)
   14850:	e8ca                	sd	s2,80(sp)
   14852:	ec66                	sd	s9,24(sp)
   14854:	f486                	sd	ra,104(sp)
   14856:	eca6                	sd	s1,88(sp)
   14858:	e4ce                	sd	s3,72(sp)
   1485a:	e0d2                	sd	s4,64(sp)
   1485c:	fc56                	sd	s5,56(sp)
   1485e:	f85a                	sd	s6,48(sp)
   14860:	f45e                	sd	s7,40(sp)
   14862:	f062                	sd	s8,32(sp)
   14864:	e86a                	sd	s10,16(sp)
   14866:	e46e                	sd	s11,8(sp)
   14868:	842a                	mv	s0,a0
   1486a:	8cb2                	mv	s9,a2
   1486c:	8936                	mv	s2,a3
   1486e:	00202a73          	frrm	s4
   14872:	6721                	lui	a4,0x8
   14874:	0305d793          	srli	a5,a1,0x30
   14878:	177d                	addi	a4,a4,-1
   1487a:	01059a93          	slli	s5,a1,0x10
   1487e:	8ff9                	and	a5,a5,a4
   14880:	2a01                	sext.w	s4,s4
   14882:	010ada93          	srli	s5,s5,0x10
   14886:	03f5dc13          	srli	s8,a1,0x3f
   1488a:	38078063          	beqz	a5,14c0a <__multf3+0x3be>
   1488e:	0007881b          	sext.w	a6,a5
   14892:	30e78a63          	beq	a5,a4,14ba6 <__multf3+0x35a>
   14896:	0a8e                	slli	s5,s5,0x3
   14898:	03d55713          	srli	a4,a0,0x3d
   1489c:	01576733          	or	a4,a4,s5
   148a0:	7871                	lui	a6,0xffffc
   148a2:	4a85                	li	s5,1
   148a4:	1ace                	slli	s5,s5,0x33
   148a6:	0805                	addi	a6,a6,1
   148a8:	01576ab3          	or	s5,a4,s5
   148ac:	00351b93          	slli	s7,a0,0x3
   148b0:	01078db3          	add	s11,a5,a6
   148b4:	4481                	li	s1,0
   148b6:	4d01                	li	s10,0
   148b8:	4981                	li	s3,0
   148ba:	6721                	lui	a4,0x8
   148bc:	03095693          	srli	a3,s2,0x30
   148c0:	fff70793          	addi	a5,a4,-1 # 7fff <exit-0x8121>
   148c4:	01091413          	slli	s0,s2,0x10
   148c8:	8efd                	and	a3,a3,a5
   148ca:	8b66                	mv	s6,s9
   148cc:	8041                	srli	s0,s0,0x10
   148ce:	03f95913          	srli	s2,s2,0x3f
   148d2:	2e068463          	beqz	a3,14bba <__multf3+0x36e>
   148d6:	0006851b          	sext.w	a0,a3
   148da:	04f68163          	beq	a3,a5,1491c <__multf3+0xd0>
   148de:	040e                	slli	s0,s0,0x3
   148e0:	03dcd793          	srli	a5,s9,0x3d
   148e4:	7571                	lui	a0,0xffffc
   148e6:	8fc1                	or	a5,a5,s0
   148e8:	0505                	addi	a0,a0,1
   148ea:	4405                	li	s0,1
   148ec:	9536                	add	a0,a0,a3
   148ee:	144e                	slli	s0,s0,0x33
   148f0:	8c5d                	or	s0,s0,a5
   148f2:	956e                	add	a0,a0,s11
   148f4:	012c47b3          	xor	a5,s8,s2
   148f8:	4729                	li	a4,10
   148fa:	003c9b13          	slli	s6,s9,0x3
   148fe:	4581                	li	a1,0
   14900:	863e                	mv	a2,a5
   14902:	00150813          	addi	a6,a0,1 # ffffffffffffc001 <__BSS_END__+0xfffffffffffe3449>
   14906:	02975c63          	bge	a4,s1,1493e <__multf3+0xf2>
   1490a:	47ad                	li	a5,11
   1490c:	8662                	mv	a2,s8
   1490e:	0af49763          	bne	s1,a5,149bc <__multf3+0x170>
   14912:	864a                	mv	a2,s2
   14914:	8aa2                	mv	s5,s0
   14916:	8bda                	mv	s7,s6
   14918:	8d2e                	mv	s10,a1
   1491a:	a04d                	j	149bc <__multf3+0x170>
   1491c:	008ce7b3          	or	a5,s9,s0
   14920:	956e                	add	a0,a0,s11
   14922:	e7b5                	bnez	a5,1498e <__multf3+0x142>
   14924:	012c47b3          	xor	a5,s8,s2
   14928:	0024e493          	ori	s1,s1,2
   1492c:	45a9                	li	a1,10
   1492e:	863e                	mv	a2,a5
   14930:	00ed8833          	add	a6,s11,a4
   14934:	4401                	li	s0,0
   14936:	4b01                	li	s6,0
   14938:	3a95cd63          	blt	a1,s1,14cf2 <__multf3+0x4a6>
   1493c:	4589                	li	a1,2
   1493e:	4709                	li	a4,2
   14940:	06974863          	blt	a4,s1,149b0 <__multf3+0x164>
   14944:	14fd                	addi	s1,s1,-1
   14946:	4685                	li	a3,1
   14948:	0896ee63          	bltu	a3,s1,149e4 <__multf3+0x198>
   1494c:	24e58763          	beq	a1,a4,14b9a <__multf3+0x34e>
   14950:	4785                	li	a5,1
   14952:	2ef59f63          	bne	a1,a5,14c50 <__multf3+0x404>
   14956:	87b2                	mv	a5,a2
   14958:	4681                	li	a3,0
   1495a:	4401                	li	s0,0
   1495c:	4501                	li	a0,0
   1495e:	07be                	slli	a5,a5,0xf
   14960:	01041593          	slli	a1,s0,0x10
   14964:	8fd5                	or	a5,a5,a3
   14966:	17c2                	slli	a5,a5,0x30
   14968:	81c1                	srli	a1,a1,0x10
   1496a:	8ddd                	or	a1,a1,a5
   1496c:	44099963          	bnez	s3,14dbe <__multf3+0x572>
   14970:	70a6                	ld	ra,104(sp)
   14972:	7406                	ld	s0,96(sp)
   14974:	64e6                	ld	s1,88(sp)
   14976:	6946                	ld	s2,80(sp)
   14978:	69a6                	ld	s3,72(sp)
   1497a:	6a06                	ld	s4,64(sp)
   1497c:	7ae2                	ld	s5,56(sp)
   1497e:	7b42                	ld	s6,48(sp)
   14980:	7ba2                	ld	s7,40(sp)
   14982:	7c02                	ld	s8,32(sp)
   14984:	6ce2                	ld	s9,24(sp)
   14986:	6d42                	ld	s10,16(sp)
   14988:	6da2                	ld	s11,8(sp)
   1498a:	6165                	addi	sp,sp,112
   1498c:	8082                	ret
   1498e:	02f45793          	srli	a5,s0,0x2f
   14992:	8b85                	andi	a5,a5,1
   14994:	0034e493          	ori	s1,s1,3
   14998:	e391                	bnez	a5,1499c <__multf3+0x150>
   1499a:	49c1                	li	s3,16
   1499c:	65a1                	lui	a1,0x8
   1499e:	012c47b3          	xor	a5,s8,s2
   149a2:	4729                	li	a4,10
   149a4:	00bd8833          	add	a6,s11,a1
   149a8:	863e                	mv	a2,a5
   149aa:	458d                	li	a1,3
   149ac:	34974463          	blt	a4,s1,14cf4 <__multf3+0x4a8>
   149b0:	4705                	li	a4,1
   149b2:	00971733          	sll	a4,a4,s1
   149b6:	53077693          	andi	a3,a4,1328
   149ba:	ce91                	beqz	a3,149d6 <__multf3+0x18a>
   149bc:	4789                	li	a5,2
   149be:	1cfd0e63          	beq	s10,a5,14b9a <__multf3+0x34e>
   149c2:	478d                	li	a5,3
   149c4:	4efd0f63          	beq	s10,a5,14ec2 <__multf3+0x676>
   149c8:	85ea                	mv	a1,s10
   149ca:	4785                	li	a5,1
   149cc:	8456                	mv	s0,s5
   149ce:	8b5e                	mv	s6,s7
   149d0:	f8f583e3          	beq	a1,a5,14956 <__multf3+0x10a>
   149d4:	acb5                	j	14c50 <__multf3+0x404>
   149d6:	24077693          	andi	a3,a4,576
   149da:	48069b63          	bnez	a3,14e70 <__multf3+0x624>
   149de:	08877713          	andi	a4,a4,136
   149e2:	fb05                	bnez	a4,14912 <__multf3+0xc6>
   149e4:	577d                	li	a4,-1
   149e6:	9301                	srli	a4,a4,0x20
   149e8:	00ebf6b3          	and	a3,s7,a4
   149ec:	020bd493          	srli	s1,s7,0x20
   149f0:	020b5313          	srli	t1,s6,0x20
   149f4:	00eb7733          	and	a4,s6,a4
   149f8:	02d703b3          	mul	t2,a4,a3
   149fc:	017a8eb3          	add	t4,s5,s7
   14a00:	016408b3          	add	a7,s0,s6
   14a04:	017ebf33          	sltu	t5,t4,s7
   14a08:	0168bfb3          	sltu	t6,a7,s6
   14a0c:	8bfa                	mv	s7,t5
   14a0e:	8b7e                	mv	s6,t6
   14a10:	02e48733          	mul	a4,s1,a4
   14a14:	0203d593          	srli	a1,t2,0x20
   14a18:	02d306b3          	mul	a3,t1,a3
   14a1c:	96ba                	add	a3,a3,a4
   14a1e:	95b6                	add	a1,a1,a3
   14a20:	026484b3          	mul	s1,s1,t1
   14a24:	00e5f563          	bgeu	a1,a4,14a2e <__multf3+0x1e2>
   14a28:	4705                	li	a4,1
   14a2a:	1702                	slli	a4,a4,0x20
   14a2c:	94ba                	add	s1,s1,a4
   14a2e:	577d                	li	a4,-1
   14a30:	9301                	srli	a4,a4,0x20
   14a32:	00eef6b3          	and	a3,t4,a4
   14a36:	00e8f333          	and	t1,a7,a4
   14a3a:	020ed913          	srli	s2,t4,0x20
   14a3e:	0208d293          	srli	t0,a7,0x20
   14a42:	02d30c33          	mul	s8,t1,a3
   14a46:	00e5fe33          	and	t3,a1,a4
   14a4a:	1e02                	slli	t3,t3,0x20
   14a4c:	00e3f733          	and	a4,t2,a4
   14a50:	9e3a                	add	t3,t3,a4
   14a52:	9181                	srli	a1,a1,0x20
   14a54:	95a6                	add	a1,a1,s1
   14a56:	02690333          	mul	t1,s2,t1
   14a5a:	020c5713          	srli	a4,s8,0x20
   14a5e:	02d286b3          	mul	a3,t0,a3
   14a62:	969a                	add	a3,a3,t1
   14a64:	9736                	add	a4,a4,a3
   14a66:	02590933          	mul	s2,s2,t0
   14a6a:	00677563          	bgeu	a4,t1,14a74 <__multf3+0x228>
   14a6e:	4685                	li	a3,1
   14a70:	1682                	slli	a3,a3,0x20
   14a72:	9936                	add	s2,s2,a3
   14a74:	56fd                	li	a3,-1
   14a76:	9281                	srli	a3,a3,0x20
   14a78:	020ad493          	srli	s1,s5,0x20
   14a7c:	02045c93          	srli	s9,s0,0x20
   14a80:	00dafab3          	and	s5,s5,a3
   14a84:	8c75                	and	s0,s0,a3
   14a86:	028a83b3          	mul	t2,s5,s0
   14a8a:	00d772b3          	and	t0,a4,a3
   14a8e:	1282                	slli	t0,t0,0x20
   14a90:	00dc7c33          	and	s8,s8,a3
   14a94:	9301                	srli	a4,a4,0x20
   14a96:	92e2                	add	t0,t0,s8
   14a98:	02848433          	mul	s0,s1,s0
   14a9c:	0203d313          	srli	t1,t2,0x20
   14aa0:	035c8ab3          	mul	s5,s9,s5
   14aa4:	9aa2                	add	s5,s5,s0
   14aa6:	9356                	add	t1,t1,s5
   14aa8:	039484b3          	mul	s1,s1,s9
   14aac:	00837563          	bgeu	t1,s0,14ab6 <__multf3+0x26a>
   14ab0:	4685                	li	a3,1
   14ab2:	1682                	slli	a3,a3,0x20
   14ab4:	94b6                	add	s1,s1,a3
   14ab6:	92ae                	add	t0,t0,a1
   14ab8:	00b2b6b3          	sltu	a3,t0,a1
   14abc:	9736                	add	a4,a4,a3
   14abe:	41600b33          	neg	s6,s6
   14ac2:	01270433          	add	s0,a4,s2
   14ac6:	01db7b33          	and	s6,s6,t4
   14aca:	41700bb3          	neg	s7,s7
   14ace:	5efd                	li	t4,-1
   14ad0:	9b22                	add	s6,s6,s0
   14ad2:	020ede93          	srli	t4,t4,0x20
   14ad6:	01ff7f33          	and	t5,t5,t6
   14ada:	011bfbb3          	and	s7,s7,a7
   14ade:	00d436b3          	sltu	a3,s0,a3
   14ae2:	9bda                	add	s7,s7,s6
   14ae4:	01d37733          	and	a4,t1,t4
   14ae8:	96fa                	add	a3,a3,t5
   14aea:	41c28fb3          	sub	t6,t0,t3
   14aee:	008b3f33          	sltu	t5,s6,s0
   14af2:	01d3f3b3          	and	t2,t2,t4
   14af6:	40bb88b3          	sub	a7,s7,a1
   14afa:	96fa                	add	a3,a3,t5
   14afc:	02035313          	srli	t1,t1,0x20
   14b00:	1702                	slli	a4,a4,0x20
   14b02:	016bbeb3          	sltu	t4,s7,s6
   14b06:	01f2bf33          	sltu	t5,t0,t6
   14b0a:	971e                	add	a4,a4,t2
   14b0c:	9326                	add	t1,t1,s1
   14b0e:	011bb3b3          	sltu	t2,s7,a7
   14b12:	96f6                	add	a3,a3,t4
   14b14:	41e888b3          	sub	a7,a7,t5
   14b18:	01f2f463          	bgeu	t0,t6,14b20 <__multf3+0x2d4>
   14b1c:	3b758163          	beq	a1,s7,14ebe <__multf3+0x672>
   14b20:	40ef8f33          	sub	t5,t6,a4
   14b24:	406885b3          	sub	a1,a7,t1
   14b28:	01efbeb3          	sltu	t4,t6,t5
   14b2c:	969a                	add	a3,a3,t1
   14b2e:	00b8b8b3          	sltu	a7,a7,a1
   14b32:	41d70333          	sub	t1,a4,t4
   14b36:	01eff663          	bgeu	t6,t5,14b42 <__multf3+0x2f6>
   14b3a:	0015be93          	seqz	t4,a1
   14b3e:	011ee8b3          	or	a7,t4,a7
   14b42:	959a                	add	a1,a1,t1
   14b44:	00e5b433          	sltu	s0,a1,a4
   14b48:	9436                	add	s0,s0,a3
   14b4a:	40740433          	sub	s0,s0,t2
   14b4e:	41140433          	sub	s0,s0,a7
   14b52:	00df1b13          	slli	s6,t5,0xd
   14b56:	0436                	slli	s0,s0,0xd
   14b58:	01cb6b33          	or	s6,s6,t3
   14b5c:	033f5713          	srli	a4,t5,0x33
   14b60:	03445693          	srli	a3,s0,0x34
   14b64:	01603b33          	snez	s6,s6
   14b68:	0335d893          	srli	a7,a1,0x33
   14b6c:	00eb6b33          	or	s6,s6,a4
   14b70:	05b6                	slli	a1,a1,0xd
   14b72:	0016f713          	andi	a4,a3,1
   14b76:	01146433          	or	s0,s0,a7
   14b7a:	00bb6b33          	or	s6,s6,a1
   14b7e:	cb79                	beqz	a4,14c54 <__multf3+0x408>
   14b80:	001b5713          	srli	a4,s6,0x1
   14b84:	001b7b13          	andi	s6,s6,1
   14b88:	03f41693          	slli	a3,s0,0x3f
   14b8c:	01676733          	or	a4,a4,s6
   14b90:	00d76b33          	or	s6,a4,a3
   14b94:	8005                	srli	s0,s0,0x1
   14b96:	8542                	mv	a0,a6
   14b98:	a875                	j	14c54 <__multf3+0x408>
   14b9a:	66a1                	lui	a3,0x8
   14b9c:	87b2                	mv	a5,a2
   14b9e:	16fd                	addi	a3,a3,-1
   14ba0:	4401                	li	s0,0
   14ba2:	4501                	li	a0,0
   14ba4:	bb6d                	j	1495e <__multf3+0x112>
   14ba6:	00aaebb3          	or	s7,s5,a0
   14baa:	100b9363          	bnez	s7,14cb0 <__multf3+0x464>
   14bae:	4a81                	li	s5,0
   14bb0:	44a1                	li	s1,8
   14bb2:	8dc2                	mv	s11,a6
   14bb4:	4d09                	li	s10,2
   14bb6:	4981                	li	s3,0
   14bb8:	b309                	j	148ba <__multf3+0x6e>
   14bba:	008ce7b3          	or	a5,s9,s0
   14bbe:	10078b63          	beqz	a5,14cd4 <__multf3+0x488>
   14bc2:	22040363          	beqz	s0,14de8 <__multf3+0x59c>
   14bc6:	8522                	mv	a0,s0
   14bc8:	064010ef          	jal	ra,15c2c <__clzdi2>
   14bcc:	0005071b          	sext.w	a4,a0
   14bd0:	ff15079b          	addiw	a5,a0,-15
   14bd4:	03d00693          	li	a3,61
   14bd8:	00378b1b          	addiw	s6,a5,3
   14bdc:	40f687bb          	subw	a5,a3,a5
   14be0:	01641433          	sll	s0,s0,s6
   14be4:	00fcd7b3          	srl	a5,s9,a5
   14be8:	8c5d                	or	s0,s0,a5
   14bea:	016c9b33          	sll	s6,s9,s6
   14bee:	7571                	lui	a0,0xffffc
   14bf0:	0545                	addi	a0,a0,17
   14bf2:	8d19                	sub	a0,a0,a4
   14bf4:	956e                	add	a0,a0,s11
   14bf6:	012c47b3          	xor	a5,s8,s2
   14bfa:	4729                	li	a4,10
   14bfc:	4581                	li	a1,0
   14bfe:	863e                	mv	a2,a5
   14c00:	00150813          	addi	a6,a0,1 # ffffffffffffc001 <__BSS_END__+0xfffffffffffe3449>
   14c04:	d09743e3          	blt	a4,s1,1490a <__multf3+0xbe>
   14c08:	bb1d                	j	1493e <__multf3+0xf2>
   14c0a:	00aaebb3          	or	s7,s5,a0
   14c0e:	0a0b8d63          	beqz	s7,14cc8 <__multf3+0x47c>
   14c12:	1a0a8963          	beqz	s5,14dc4 <__multf3+0x578>
   14c16:	8556                	mv	a0,s5
   14c18:	014010ef          	jal	ra,15c2c <__clzdi2>
   14c1c:	0005071b          	sext.w	a4,a0
   14c20:	ff15079b          	addiw	a5,a0,-15
   14c24:	03d00693          	li	a3,61
   14c28:	00378b9b          	addiw	s7,a5,3
   14c2c:	40f687bb          	subw	a5,a3,a5
   14c30:	017a9ab3          	sll	s5,s5,s7
   14c34:	00f457b3          	srl	a5,s0,a5
   14c38:	0157eab3          	or	s5,a5,s5
   14c3c:	01741bb3          	sll	s7,s0,s7
   14c40:	7871                	lui	a6,0xffffc
   14c42:	0845                	addi	a6,a6,17
   14c44:	40e80db3          	sub	s11,a6,a4
   14c48:	4481                	li	s1,0
   14c4a:	4d01                	li	s10,0
   14c4c:	4981                	li	s3,0
   14c4e:	b1b5                	j	148ba <__multf3+0x6e>
   14c50:	87b2                	mv	a5,a2
   14c52:	8542                	mv	a0,a6
   14c54:	6711                	lui	a4,0x4
   14c56:	177d                	addi	a4,a4,-1
   14c58:	972a                	add	a4,a4,a0
   14c5a:	0ae05563          	blez	a4,14d04 <__multf3+0x4b8>
   14c5e:	007b7693          	andi	a3,s6,7
   14c62:	ca99                	beqz	a3,14c78 <__multf3+0x42c>
   14c64:	4689                	li	a3,2
   14c66:	0019e993          	ori	s3,s3,1
   14c6a:	2ada0263          	beq	s4,a3,14f0e <__multf3+0x6c2>
   14c6e:	468d                	li	a3,3
   14c70:	22da0e63          	beq	s4,a3,14eac <__multf3+0x660>
   14c74:	220a0063          	beqz	s4,14e94 <__multf3+0x648>
   14c78:	03445693          	srli	a3,s0,0x34
   14c7c:	8a85                	andi	a3,a3,1
   14c7e:	c699                	beqz	a3,14c8c <__multf3+0x440>
   14c80:	577d                	li	a4,-1
   14c82:	1752                	slli	a4,a4,0x34
   14c84:	177d                	addi	a4,a4,-1
   14c86:	8c79                	and	s0,s0,a4
   14c88:	6711                	lui	a4,0x4
   14c8a:	972a                	add	a4,a4,a0
   14c8c:	66a1                	lui	a3,0x8
   14c8e:	ffe68593          	addi	a1,a3,-2 # 7ffe <exit-0x8122>
   14c92:	1ce5c063          	blt	a1,a4,14e52 <__multf3+0x606>
   14c96:	16fd                	addi	a3,a3,-1
   14c98:	8ef9                	and	a3,a3,a4
   14c9a:	03d41513          	slli	a0,s0,0x3d
   14c9e:	003b5b13          	srli	s6,s6,0x3
   14ca2:	0436                	slli	s0,s0,0xd
   14ca4:	16c2                	slli	a3,a3,0x30
   14ca6:	01656533          	or	a0,a0,s6
   14caa:	8041                	srli	s0,s0,0x10
   14cac:	92c1                	srli	a3,a3,0x30
   14cae:	b945                	j	1495e <__multf3+0x112>
   14cb0:	02fad993          	srli	s3,s5,0x2f
   14cb4:	0019c993          	xori	s3,s3,1
   14cb8:	0019f993          	andi	s3,s3,1
   14cbc:	0992                	slli	s3,s3,0x4
   14cbe:	8baa                	mv	s7,a0
   14cc0:	44b1                	li	s1,12
   14cc2:	8dc2                	mv	s11,a6
   14cc4:	4d0d                	li	s10,3
   14cc6:	bed5                	j	148ba <__multf3+0x6e>
   14cc8:	4a81                	li	s5,0
   14cca:	4491                	li	s1,4
   14ccc:	4d81                	li	s11,0
   14cce:	4d05                	li	s10,1
   14cd0:	4981                	li	s3,0
   14cd2:	b6e5                	j	148ba <__multf3+0x6e>
   14cd4:	856e                	mv	a0,s11
   14cd6:	012c47b3          	xor	a5,s8,s2
   14cda:	0014e493          	ori	s1,s1,1
   14cde:	4729                	li	a4,10
   14ce0:	4401                	li	s0,0
   14ce2:	4b01                	li	s6,0
   14ce4:	4585                	li	a1,1
   14ce6:	863e                	mv	a2,a5
   14ce8:	00150813          	addi	a6,a0,1
   14cec:	c0974fe3          	blt	a4,s1,1490a <__multf3+0xbe>
   14cf0:	b1b9                	j	1493e <__multf3+0xf2>
   14cf2:	4589                	li	a1,2
   14cf4:	47bd                	li	a5,15
   14cf6:	c0f49ae3          	bne	s1,a5,1490a <__multf3+0xbe>
   14cfa:	4405                	li	s0,1
   14cfc:	4781                	li	a5,0
   14cfe:	143e                	slli	s0,s0,0x2f
   14d00:	4501                	li	a0,0
   14d02:	b9b1                	j	1495e <__multf3+0x112>
   14d04:	4685                	li	a3,1
   14d06:	40e685b3          	sub	a1,a3,a4
   14d0a:	10071363          	bnez	a4,14e10 <__multf3+0x5c4>
   14d0e:	007b7693          	andi	a3,s6,7
   14d12:	8722                	mv	a4,s0
   14d14:	c69d                	beqz	a3,14d42 <__multf3+0x4f6>
   14d16:	4689                	li	a3,2
   14d18:	0019e993          	ori	s3,s3,1
   14d1c:	24da0063          	beq	s4,a3,14f5c <__multf3+0x710>
   14d20:	468d                	li	a3,3
   14d22:	22da0363          	beq	s4,a3,14f48 <__multf3+0x6fc>
   14d26:	000a1e63          	bnez	s4,14d42 <__multf3+0x4f6>
   14d2a:	00fb7693          	andi	a3,s6,15
   14d2e:	4511                	li	a0,4
   14d30:	00a68963          	beq	a3,a0,14d42 <__multf3+0x4f6>
   14d34:	ffcb3713          	sltiu	a4,s6,-4
   14d38:	00174713          	xori	a4,a4,1
   14d3c:	1702                	slli	a4,a4,0x20
   14d3e:	9301                	srli	a4,a4,0x20
   14d40:	9722                	add	a4,a4,s0
   14d42:	9351                	srli	a4,a4,0x34
   14d44:	00174713          	xori	a4,a4,1
   14d48:	8b05                	andi	a4,a4,1
   14d4a:	0005869b          	sext.w	a3,a1
   14d4e:	04000593          	li	a1,64
   14d52:	9d95                	subw	a1,a1,a3
   14d54:	00b41533          	sll	a0,s0,a1
   14d58:	00db5833          	srl	a6,s6,a3
   14d5c:	00bb15b3          	sll	a1,s6,a1
   14d60:	00b035b3          	snez	a1,a1
   14d64:	01056533          	or	a0,a0,a6
   14d68:	8d4d                	or	a0,a0,a1
   14d6a:	00757593          	andi	a1,a0,7
   14d6e:	00d456b3          	srl	a3,s0,a3
   14d72:	c595                	beqz	a1,14d9e <__multf3+0x552>
   14d74:	4589                	li	a1,2
   14d76:	0019e993          	ori	s3,s3,1
   14d7a:	1eba0d63          	beq	s4,a1,14f74 <__multf3+0x728>
   14d7e:	458d                	li	a1,3
   14d80:	1eba0163          	beq	s4,a1,14f62 <__multf3+0x716>
   14d84:	000a1d63          	bnez	s4,14d9e <__multf3+0x552>
   14d88:	00f57613          	andi	a2,a0,15
   14d8c:	4591                	li	a1,4
   14d8e:	00b60863          	beq	a2,a1,14d9e <__multf3+0x552>
   14d92:	00450613          	addi	a2,a0,4
   14d96:	00a63533          	sltu	a0,a2,a0
   14d9a:	96aa                	add	a3,a3,a0
   14d9c:	8532                	mv	a0,a2
   14d9e:	4805                	li	a6,1
   14da0:	03381613          	slli	a2,a6,0x33
   14da4:	8e75                	and	a2,a2,a3
   14da6:	18060863          	beqz	a2,14f36 <__multf3+0x6ea>
   14daa:	0019e993          	ori	s3,s3,1
   14dae:	16071e63          	bnez	a4,14f2a <__multf3+0x6de>
   14db2:	03f79593          	slli	a1,a5,0x3f
   14db6:	1842                	slli	a6,a6,0x30
   14db8:	4501                	li	a0,0
   14dba:	0105e5b3          	or	a1,a1,a6
   14dbe:	0019a073          	csrs	fflags,s3
   14dc2:	b67d                	j	14970 <__multf3+0x124>
   14dc4:	669000ef          	jal	ra,15c2c <__clzdi2>
   14dc8:	0405071b          	addiw	a4,a0,64
   14dcc:	ff170693          	addi	a3,a4,-15 # 3ff1 <exit-0xc12f>
   14dd0:	03c00613          	li	a2,60
   14dd4:	0006879b          	sext.w	a5,a3
   14dd8:	e4d656e3          	bge	a2,a3,14c24 <__multf3+0x3d8>
   14ddc:	fc37879b          	addiw	a5,a5,-61
   14de0:	4b81                	li	s7,0
   14de2:	00f41ab3          	sll	s5,s0,a5
   14de6:	bda9                	j	14c40 <__multf3+0x3f4>
   14de8:	8566                	mv	a0,s9
   14dea:	643000ef          	jal	ra,15c2c <__clzdi2>
   14dee:	0405071b          	addiw	a4,a0,64
   14df2:	ff170693          	addi	a3,a4,-15
   14df6:	03c00613          	li	a2,60
   14dfa:	0006879b          	sext.w	a5,a3
   14dfe:	dcd65be3          	bge	a2,a3,14bd4 <__multf3+0x388>
   14e02:	fc37879b          	addiw	a5,a5,-61
   14e06:	00fc97b3          	sll	a5,s9,a5
   14e0a:	843e                	mv	s0,a5
   14e0c:	4b01                	li	s6,0
   14e0e:	b3c5                	j	14bee <__multf3+0x3a2>
   14e10:	07400713          	li	a4,116
   14e14:	0ab75e63          	bge	a4,a1,14ed0 <__multf3+0x684>
   14e18:	008b6533          	or	a0,s6,s0
   14e1c:	cd09                	beqz	a0,14e36 <__multf3+0x5ea>
   14e1e:	4709                	li	a4,2
   14e20:	0019e993          	ori	s3,s3,1
   14e24:	8532                	mv	a0,a2
   14e26:	00ea0863          	beq	s4,a4,14e36 <__multf3+0x5ea>
   14e2a:	470d                	li	a4,3
   14e2c:	4501                	li	a0,0
   14e2e:	00ea1463          	bne	s4,a4,14e36 <__multf3+0x5ea>
   14e32:	40c68533          	sub	a0,a3,a2
   14e36:	0029e993          	ori	s3,s3,2
   14e3a:	4701                	li	a4,0
   14e3c:	4401                	li	s0,0
   14e3e:	01041593          	slli	a1,s0,0x10
   14e42:	1742                	slli	a4,a4,0x30
   14e44:	81c1                	srli	a1,a1,0x10
   14e46:	17fe                	slli	a5,a5,0x3f
   14e48:	8dd9                	or	a1,a1,a4
   14e4a:	8ddd                	or	a1,a1,a5
   14e4c:	0019a073          	csrs	fflags,s3
   14e50:	b605                	j	14970 <__multf3+0x124>
   14e52:	4709                	li	a4,2
   14e54:	02ea0663          	beq	s4,a4,14e80 <__multf3+0x634>
   14e58:	470d                	li	a4,3
   14e5a:	02ea0b63          	beq	s4,a4,14e90 <__multf3+0x644>
   14e5e:	020a0263          	beqz	s4,14e82 <__multf3+0x636>
   14e62:	547d                	li	s0,-1
   14e64:	872e                	mv	a4,a1
   14e66:	8041                	srli	s0,s0,0x10
   14e68:	557d                	li	a0,-1
   14e6a:	0059e993          	ori	s3,s3,5
   14e6e:	bfc1                	j	14e3e <__multf3+0x5f2>
   14e70:	0ffff5b7          	lui	a1,0xffff
   14e74:	4501                	li	a0,0
   14e76:	158e                	slli	a1,a1,0x23
   14e78:	49c1                	li	s3,16
   14e7a:	0019a073          	csrs	fflags,s3
   14e7e:	bccd                	j	14970 <__multf3+0x124>
   14e80:	d26d                	beqz	a2,14e62 <__multf3+0x616>
   14e82:	fff68713          	addi	a4,a3,-1
   14e86:	4401                	li	s0,0
   14e88:	4501                	li	a0,0
   14e8a:	0059e993          	ori	s3,s3,5
   14e8e:	bf45                	j	14e3e <__multf3+0x5f2>
   14e90:	fa69                	bnez	a2,14e62 <__multf3+0x616>
   14e92:	bfc5                	j	14e82 <__multf3+0x636>
   14e94:	00fb7693          	andi	a3,s6,15
   14e98:	4591                	li	a1,4
   14e9a:	dcb68fe3          	beq	a3,a1,14c78 <__multf3+0x42c>
   14e9e:	004b0693          	addi	a3,s6,4
   14ea2:	0166bb33          	sltu	s6,a3,s6
   14ea6:	945a                	add	s0,s0,s6
   14ea8:	8b36                	mv	s6,a3
   14eaa:	b3f9                	j	14c78 <__multf3+0x42c>
   14eac:	dc0616e3          	bnez	a2,14c78 <__multf3+0x42c>
   14eb0:	008b0693          	addi	a3,s6,8
   14eb4:	0166bb33          	sltu	s6,a3,s6
   14eb8:	945a                	add	s0,s0,s6
   14eba:	8b36                	mv	s6,a3
   14ebc:	bb75                	j	14c78 <__multf3+0x42c>
   14ebe:	4385                	li	t2,1
   14ec0:	b185                	j	14b20 <__multf3+0x2d4>
   14ec2:	66a1                	lui	a3,0x8
   14ec4:	4405                	li	s0,1
   14ec6:	4781                	li	a5,0
   14ec8:	16fd                	addi	a3,a3,-1
   14eca:	143e                	slli	s0,s0,0x2f
   14ecc:	4501                	li	a0,0
   14ece:	bc41                	j	1495e <__multf3+0x112>
   14ed0:	03f00713          	li	a4,63
   14ed4:	0005869b          	sext.w	a3,a1
   14ed8:	0ab75163          	bge	a4,a1,14f7a <__multf3+0x72e>
   14edc:	fc06871b          	addiw	a4,a3,-64
   14ee0:	04000513          	li	a0,64
   14ee4:	00e45733          	srl	a4,s0,a4
   14ee8:	00a58a63          	beq	a1,a0,14efc <__multf3+0x6b0>
   14eec:	08000593          	li	a1,128
   14ef0:	40d586bb          	subw	a3,a1,a3
   14ef4:	00d416b3          	sll	a3,s0,a3
   14ef8:	00db6b33          	or	s6,s6,a3
   14efc:	01603533          	snez	a0,s6
   14f00:	8d59                	or	a0,a0,a4
   14f02:	00757713          	andi	a4,a0,7
   14f06:	c719                	beqz	a4,14f14 <__multf3+0x6c8>
   14f08:	4705                	li	a4,1
   14f0a:	4681                	li	a3,0
   14f0c:	b5a5                	j	14d74 <__multf3+0x528>
   14f0e:	d60605e3          	beqz	a2,14c78 <__multf3+0x42c>
   14f12:	bf79                	j	14eb0 <__multf3+0x664>
   14f14:	810d                	srli	a0,a0,0x3
   14f16:	4401                	li	s0,0
   14f18:	0019f713          	andi	a4,s3,1
   14f1c:	4681                	li	a3,0
   14f1e:	a40700e3          	beqz	a4,1495e <__multf3+0x112>
   14f22:	4701                	li	a4,0
   14f24:	0029e993          	ori	s3,s3,2
   14f28:	bf19                	j	14e3e <__multf3+0x5f2>
   14f2a:	4705                	li	a4,1
   14f2c:	4401                	li	s0,0
   14f2e:	4501                	li	a0,0
   14f30:	0029e993          	ori	s3,s3,2
   14f34:	b729                	j	14e3e <__multf3+0x5f2>
   14f36:	00d69413          	slli	s0,a3,0xd
   14f3a:	810d                	srli	a0,a0,0x3
   14f3c:	16f6                	slli	a3,a3,0x3d
   14f3e:	8041                	srli	s0,s0,0x10
   14f40:	8d55                	or	a0,a0,a3
   14f42:	fb79                	bnez	a4,14f18 <__multf3+0x6cc>
   14f44:	4681                	li	a3,0
   14f46:	bc21                	j	1495e <__multf3+0x112>
   14f48:	de061de3          	bnez	a2,14d42 <__multf3+0x4f6>
   14f4c:	ff8b3713          	sltiu	a4,s6,-8
   14f50:	00174713          	xori	a4,a4,1
   14f54:	1702                	slli	a4,a4,0x20
   14f56:	9301                	srli	a4,a4,0x20
   14f58:	9722                	add	a4,a4,s0
   14f5a:	b3e5                	j	14d42 <__multf3+0x4f6>
   14f5c:	de0603e3          	beqz	a2,14d42 <__multf3+0x4f6>
   14f60:	b7f5                	j	14f4c <__multf3+0x700>
   14f62:	e2061ee3          	bnez	a2,14d9e <__multf3+0x552>
   14f66:	00850613          	addi	a2,a0,8
   14f6a:	00a63533          	sltu	a0,a2,a0
   14f6e:	96aa                	add	a3,a3,a0
   14f70:	8532                	mv	a0,a2
   14f72:	b535                	j	14d9e <__multf3+0x552>
   14f74:	e20605e3          	beqz	a2,14d9e <__multf3+0x552>
   14f78:	b7fd                	j	14f66 <__multf3+0x71a>
   14f7a:	4705                	li	a4,1
   14f7c:	bbc9                	j	14d4e <__multf3+0x502>

0000000000014f7e <__subtf3>:
   14f7e:	7179                	addi	sp,sp,-48
   14f80:	f406                	sd	ra,40(sp)
   14f82:	f022                	sd	s0,32(sp)
   14f84:	ec26                	sd	s1,24(sp)
   14f86:	e84a                	sd	s2,16(sp)
   14f88:	e44e                	sd	s3,8(sp)
   14f8a:	e052                	sd	s4,0(sp)
   14f8c:	002029f3          	frrm	s3
   14f90:	5efd                	li	t4,-1
   14f92:	010ed813          	srli	a6,t4,0x10
   14f96:	68a1                	lui	a7,0x8
   14f98:	0105f7b3          	and	a5,a1,a6
   14f9c:	18fd                	addi	a7,a7,-1
   14f9e:	0306d713          	srli	a4,a3,0x30
   14fa2:	0106f833          	and	a6,a3,a6
   14fa6:	0305d413          	srli	s0,a1,0x30
   14faa:	03d55e13          	srli	t3,a0,0x3d
   14fae:	03d65313          	srli	t1,a2,0x3d
   14fb2:	078e                	slli	a5,a5,0x3
   14fb4:	080e                	slli	a6,a6,0x3
   14fb6:	01177733          	and	a4,a4,a7
   14fba:	03f5d913          	srli	s2,a1,0x3f
   14fbe:	2981                	sext.w	s3,s3
   14fc0:	00fe65b3          	or	a1,t3,a5
   14fc4:	01147433          	and	s0,s0,a7
   14fc8:	01036e33          	or	t3,t1,a6
   14fcc:	00351f13          	slli	t5,a0,0x3
   14fd0:	92fd                	srli	a3,a3,0x3f
   14fd2:	00361313          	slli	t1,a2,0x3
   14fd6:	1d170b63          	beq	a4,a7,151ac <__subtf3+0x22e>
   14fda:	0016c693          	xori	a3,a3,1
   14fde:	16d90f63          	beq	s2,a3,1515c <__subtf3+0x1de>
   14fe2:	40e4083b          	subw	a6,s0,a4
   14fe6:	1d005c63          	blez	a6,151be <__subtf3+0x240>
   14fea:	22070763          	beqz	a4,15218 <__subtf3+0x29a>
   14fee:	67a1                	lui	a5,0x8
   14ff0:	17fd                	addi	a5,a5,-1
   14ff2:	22f40e63          	beq	s0,a5,1522e <__subtf3+0x2b0>
   14ff6:	4785                	li	a5,1
   14ff8:	17ce                	slli	a5,a5,0x33
   14ffa:	00fe6e33          	or	t3,t3,a5
   14ffe:	07400793          	li	a5,116
   15002:	4107c663          	blt	a5,a6,1540e <__subtf3+0x490>
   15006:	03f00793          	li	a5,63
   1500a:	5907c763          	blt	a5,a6,15598 <__subtf3+0x61a>
   1500e:	04000793          	li	a5,64
   15012:	410787bb          	subw	a5,a5,a6
   15016:	00fe14b3          	sll	s1,t3,a5
   1501a:	01035733          	srl	a4,t1,a6
   1501e:	00f317b3          	sll	a5,t1,a5
   15022:	8cd9                	or	s1,s1,a4
   15024:	00f037b3          	snez	a5,a5
   15028:	010e5333          	srl	t1,t3,a6
   1502c:	8cdd                	or	s1,s1,a5
   1502e:	406585b3          	sub	a1,a1,t1
   15032:	409f04b3          	sub	s1,t5,s1
   15036:	009f3f33          	sltu	t5,t5,s1
   1503a:	41e585b3          	sub	a1,a1,t5
   1503e:	0335d793          	srli	a5,a1,0x33
   15042:	8b85                	andi	a5,a5,1
   15044:	32078363          	beqz	a5,1536a <__subtf3+0x3ec>
   15048:	00d59a13          	slli	s4,a1,0xd
   1504c:	00da5a13          	srli	s4,s4,0xd
   15050:	340a0b63          	beqz	s4,153a6 <__subtf3+0x428>
   15054:	8552                	mv	a0,s4
   15056:	3d7000ef          	jal	ra,15c2c <__clzdi2>
   1505a:	3551                	addiw	a0,a0,-12
   1505c:	04000593          	li	a1,64
   15060:	9d89                	subw	a1,a1,a0
   15062:	00aa1a33          	sll	s4,s4,a0
   15066:	00b4d5b3          	srl	a1,s1,a1
   1506a:	0145e5b3          	or	a1,a1,s4
   1506e:	00a49a33          	sll	s4,s1,a0
   15072:	2e854663          	blt	a0,s0,1535e <__subtf3+0x3e0>
   15076:	9d01                	subw	a0,a0,s0
   15078:	0015071b          	addiw	a4,a0,1
   1507c:	03f00793          	li	a5,63
   15080:	86ba                	mv	a3,a4
   15082:	4ee7c563          	blt	a5,a4,1556c <__subtf3+0x5ee>
   15086:	04000793          	li	a5,64
   1508a:	9f99                	subw	a5,a5,a4
   1508c:	00f594b3          	sll	s1,a1,a5
   15090:	00ea56b3          	srl	a3,s4,a4
   15094:	00fa17b3          	sll	a5,s4,a5
   15098:	8cd5                	or	s1,s1,a3
   1509a:	00f037b3          	snez	a5,a5
   1509e:	8cdd                	or	s1,s1,a5
   150a0:	00e5d5b3          	srl	a1,a1,a4
   150a4:	00b4e7b3          	or	a5,s1,a1
   150a8:	26078063          	beqz	a5,15308 <__subtf3+0x38a>
   150ac:	0074f793          	andi	a5,s1,7
   150b0:	00149613          	slli	a2,s1,0x1
   150b4:	00159693          	slli	a3,a1,0x1
   150b8:	03f4d713          	srli	a4,s1,0x3f
   150bc:	00767513          	andi	a0,a2,7
   150c0:	96ba                	add	a3,a3,a4
   150c2:	4801                	li	a6,0
   150c4:	c911                	beqz	a0,150d8 <__subtf3+0x15a>
   150c6:	4709                	li	a4,2
   150c8:	66e98d63          	beq	s3,a4,15742 <__subtf3+0x7c4>
   150cc:	470d                	li	a4,3
   150ce:	4805                	li	a6,1
   150d0:	6ae98163          	beq	s3,a4,15772 <__subtf3+0x7f4>
   150d4:	68098263          	beqz	s3,15758 <__subtf3+0x7da>
   150d8:	4705                	li	a4,1
   150da:	03471613          	slli	a2,a4,0x34
   150de:	8ef1                	and	a3,a3,a2
   150e0:	0016b613          	seqz	a2,a3
   150e4:	4401                	li	s0,0
   150e6:	6a078963          	beqz	a5,15798 <__subtf3+0x81a>
   150ea:	4789                	li	a5,2
   150ec:	2ef98d63          	beq	s3,a5,153e6 <__subtf3+0x468>
   150f0:	478d                	li	a5,3
   150f2:	2ef98f63          	beq	s3,a5,153f0 <__subtf3+0x472>
   150f6:	2c098663          	beqz	s3,153c2 <__subtf3+0x444>
   150fa:	4785                	li	a5,1
   150fc:	17ce                	slli	a5,a5,0x33
   150fe:	8fed                	and	a5,a5,a1
   15100:	4805                	li	a6,1
   15102:	c219                	beqz	a2,15108 <__subtf3+0x18a>
   15104:	00286813          	ori	a6,a6,2
   15108:	24078063          	beqz	a5,15348 <__subtf3+0x3ca>
   1510c:	6721                	lui	a4,0x8
   1510e:	0405                	addi	s0,s0,1
   15110:	177d                	addi	a4,a4,-1
   15112:	26e40a63          	beq	s0,a4,15386 <__subtf3+0x408>
   15116:	56fd                	li	a3,-1
   15118:	03369793          	slli	a5,a3,0x33
   1511c:	17fd                	addi	a5,a5,-1
   1511e:	8fed                	and	a5,a5,a1
   15120:	8c79                	and	s0,s0,a4
   15122:	03d79513          	slli	a0,a5,0x3d
   15126:	808d                	srli	s1,s1,0x3
   15128:	838d                	srli	a5,a5,0x3
   1512a:	82c1                	srli	a3,a3,0x10
   1512c:	1442                	slli	s0,s0,0x30
   1512e:	8d45                	or	a0,a0,s1
   15130:	8ff5                	and	a5,a5,a3
   15132:	9041                	srli	s0,s0,0x30
   15134:	00197713          	andi	a4,s2,1
   15138:	073e                	slli	a4,a4,0xf
   1513a:	01079593          	slli	a1,a5,0x10
   1513e:	008767b3          	or	a5,a4,s0
   15142:	17c2                	slli	a5,a5,0x30
   15144:	81c1                	srli	a1,a1,0x10
   15146:	8ddd                	or	a1,a1,a5
   15148:	2e081663          	bnez	a6,15434 <__subtf3+0x4b6>
   1514c:	70a2                	ld	ra,40(sp)
   1514e:	7402                	ld	s0,32(sp)
   15150:	64e2                	ld	s1,24(sp)
   15152:	6942                	ld	s2,16(sp)
   15154:	69a2                	ld	s3,8(sp)
   15156:	6a02                	ld	s4,0(sp)
   15158:	6145                	addi	sp,sp,48
   1515a:	8082                	ret
   1515c:	40e4083b          	subw	a6,s0,a4
   15160:	0f005b63          	blez	a6,15256 <__subtf3+0x2d8>
   15164:	1a070c63          	beqz	a4,1531c <__subtf3+0x39e>
   15168:	65140263          	beq	s0,a7,157ac <__subtf3+0x82e>
   1516c:	4785                	li	a5,1
   1516e:	17ce                	slli	a5,a5,0x33
   15170:	00fe6e33          	or	t3,t3,a5
   15174:	07400793          	li	a5,116
   15178:	3b07c863          	blt	a5,a6,15528 <__subtf3+0x5aa>
   1517c:	03f00793          	li	a5,63
   15180:	4b07dc63          	bge	a5,a6,15638 <__subtf3+0x6ba>
   15184:	fc08079b          	addiw	a5,a6,-64
   15188:	04000713          	li	a4,64
   1518c:	00fe57b3          	srl	a5,t3,a5
   15190:	00e80a63          	beq	a6,a4,151a4 <__subtf3+0x226>
   15194:	08000713          	li	a4,128
   15198:	4107073b          	subw	a4,a4,a6
   1519c:	00ee1733          	sll	a4,t3,a4
   151a0:	00e36333          	or	t1,t1,a4
   151a4:	006034b3          	snez	s1,t1
   151a8:	8cdd                	or	s1,s1,a5
   151aa:	a659                	j	15530 <__subtf3+0x5b2>
   151ac:	006e67b3          	or	a5,t3,t1
   151b0:	cbd9                	beqz	a5,15246 <__subtf3+0x2c8>
   151b2:	08d90e63          	beq	s2,a3,1524e <__subtf3+0x2d0>
   151b6:	7861                	lui	a6,0xffff8
   151b8:	2805                	addiw	a6,a6,1
   151ba:	0088083b          	addw	a6,a6,s0
   151be:	0e080963          	beqz	a6,152b0 <__subtf3+0x332>
   151c2:	30041263          	bnez	s0,154c6 <__subtf3+0x548>
   151c6:	01e5e7b3          	or	a5,a1,t5
   151ca:	4c078663          	beqz	a5,15696 <__subtf3+0x718>
   151ce:	fff84813          	not	a6,a6
   151d2:	64080763          	beqz	a6,15820 <__subtf3+0x8a2>
   151d6:	67a1                	lui	a5,0x8
   151d8:	17fd                	addi	a5,a5,-1
   151da:	2ef71f63          	bne	a4,a5,154d8 <__subtf3+0x55a>
   151de:	006e6333          	or	t1,t3,t1
   151e2:	64030a63          	beqz	t1,15836 <__subtf3+0x8b8>
   151e6:	032e5813          	srli	a6,t3,0x32
   151ea:	00184813          	xori	a6,a6,1
   151ee:	00361793          	slli	a5,a2,0x3
   151f2:	838d                	srli	a5,a5,0x3
   151f4:	00187813          	andi	a6,a6,1
   151f8:	03de1513          	slli	a0,t3,0x3d
   151fc:	8d5d                	or	a0,a0,a5
   151fe:	0812                	slli	a6,a6,0x4
   15200:	003e5793          	srli	a5,t3,0x3
   15204:	8936                	mv	s2,a3
   15206:	8d5d                	or	a0,a0,a5
   15208:	c905                	beqz	a0,15238 <__subtf3+0x2ba>
   1520a:	6421                	lui	s0,0x8
   1520c:	4785                	li	a5,1
   1520e:	4701                	li	a4,0
   15210:	147d                	addi	s0,s0,-1
   15212:	17be                	slli	a5,a5,0x2f
   15214:	4501                	li	a0,0
   15216:	b70d                	j	15138 <__subtf3+0x1ba>
   15218:	006e6733          	or	a4,t3,t1
   1521c:	2e070963          	beqz	a4,1550e <__subtf3+0x590>
   15220:	387d                	addiw	a6,a6,-1
   15222:	4e080b63          	beqz	a6,15718 <__subtf3+0x79a>
   15226:	67a1                	lui	a5,0x8
   15228:	17fd                	addi	a5,a5,-1
   1522a:	dcf41ae3          	bne	s0,a5,14ffe <__subtf3+0x80>
   1522e:	01e5ef33          	or	t5,a1,t5
   15232:	3e0f1463          	bnez	t5,1561a <__subtf3+0x69c>
   15236:	4801                	li	a6,0
   15238:	6421                	lui	s0,0x8
   1523a:	00197713          	andi	a4,s2,1
   1523e:	147d                	addi	s0,s0,-1
   15240:	4781                	li	a5,0
   15242:	4501                	li	a0,0
   15244:	bdd5                	j	15138 <__subtf3+0x1ba>
   15246:	0016c693          	xori	a3,a3,1
   1524a:	d8d91ce3          	bne	s2,a3,14fe2 <__subtf3+0x64>
   1524e:	7861                	lui	a6,0xffff8
   15250:	2805                	addiw	a6,a6,1
   15252:	0088083b          	addw	a6,a6,s0
   15256:	1e080963          	beqz	a6,15448 <__subtf3+0x4ca>
   1525a:	38040063          	beqz	s0,155da <__subtf3+0x65c>
   1525e:	67a1                	lui	a5,0x8
   15260:	17fd                	addi	a5,a5,-1
   15262:	38f70863          	beq	a4,a5,155f2 <__subtf3+0x674>
   15266:	4785                	li	a5,1
   15268:	17ce                	slli	a5,a5,0x33
   1526a:	4100083b          	negw	a6,a6
   1526e:	8ddd                	or	a1,a1,a5
   15270:	07400793          	li	a5,116
   15274:	5707c263          	blt	a5,a6,157d8 <__subtf3+0x85a>
   15278:	03f00793          	li	a5,63
   1527c:	5d07cf63          	blt	a5,a6,1585a <__subtf3+0x8dc>
   15280:	04000793          	li	a5,64
   15284:	410787bb          	subw	a5,a5,a6
   15288:	00f594b3          	sll	s1,a1,a5
   1528c:	010f56b3          	srl	a3,t5,a6
   15290:	00ff17b3          	sll	a5,t5,a5
   15294:	8cd5                	or	s1,s1,a3
   15296:	00f037b3          	snez	a5,a5
   1529a:	0105d833          	srl	a6,a1,a6
   1529e:	8cdd                	or	s1,s1,a5
   152a0:	9e42                	add	t3,t3,a6
   152a2:	949a                	add	s1,s1,t1
   152a4:	0064b333          	sltu	t1,s1,t1
   152a8:	01c305b3          	add	a1,t1,t3
   152ac:	843a                	mv	s0,a4
   152ae:	a469                	j	15538 <__subtf3+0x5ba>
   152b0:	68a1                	lui	a7,0x8
   152b2:	00140793          	addi	a5,s0,1 # 8001 <exit-0x811f>
   152b6:	ffe88e93          	addi	t4,a7,-2 # 7ffe <exit-0x8122>
   152ba:	01d7f7b3          	and	a5,a5,t4
   152be:	1c079d63          	bnez	a5,15498 <__subtf3+0x51a>
   152c2:	006e67b3          	or	a5,t3,t1
   152c6:	01e5eeb3          	or	t4,a1,t5
   152ca:	14041763          	bnez	s0,15418 <__subtf3+0x49a>
   152ce:	440e8e63          	beqz	t4,1572a <__subtf3+0x7ac>
   152d2:	46078263          	beqz	a5,15736 <__subtf3+0x7b8>
   152d6:	406f0633          	sub	a2,t5,t1
   152da:	00cf37b3          	sltu	a5,t5,a2
   152de:	41c58733          	sub	a4,a1,t3
   152e2:	8f1d                	sub	a4,a4,a5
   152e4:	03375793          	srli	a5,a4,0x33
   152e8:	8b85                	andi	a5,a5,1
   152ea:	62078063          	beqz	a5,1590a <__subtf3+0x98c>
   152ee:	41e304b3          	sub	s1,t1,t5
   152f2:	009337b3          	sltu	a5,t1,s1
   152f6:	40be0e33          	sub	t3,t3,a1
   152fa:	40fe05b3          	sub	a1,t3,a5
   152fe:	00b4e7b3          	or	a5,s1,a1
   15302:	8936                	mv	s2,a3
   15304:	da0794e3          	bnez	a5,150ac <__subtf3+0x12e>
   15308:	4501                	li	a0,0
   1530a:	4401                	li	s0,0
   1530c:	4801                	li	a6,0
   1530e:	07c2                	slli	a5,a5,0x10
   15310:	1446                	slli	s0,s0,0x31
   15312:	83c1                	srli	a5,a5,0x10
   15314:	9045                	srli	s0,s0,0x31
   15316:	00197713          	andi	a4,s2,1
   1531a:	bd39                	j	15138 <__subtf3+0x1ba>
   1531c:	006e6733          	or	a4,t3,t1
   15320:	40070d63          	beqz	a4,1573a <__subtf3+0x7bc>
   15324:	387d                	addiw	a6,a6,-1
   15326:	38080163          	beqz	a6,156a8 <__subtf3+0x72a>
   1532a:	e51415e3          	bne	s0,a7,15174 <__subtf3+0x1f6>
   1532e:	01e5e7b3          	or	a5,a1,t5
   15332:	d391                	beqz	a5,15236 <__subtf3+0x2b8>
   15334:	0325d813          	srli	a6,a1,0x32
   15338:	00184813          	xori	a6,a6,1
   1533c:	00187813          	andi	a6,a6,1
   15340:	0812                	slli	a6,a6,0x4
   15342:	6421                	lui	s0,0x8
   15344:	84fa                	mv	s1,t5
   15346:	147d                	addi	s0,s0,-1
   15348:	6721                	lui	a4,0x8
   1534a:	03d59513          	slli	a0,a1,0x3d
   1534e:	808d                	srli	s1,s1,0x3
   15350:	177d                	addi	a4,a4,-1
   15352:	8d45                	or	a0,a0,s1
   15354:	0035d793          	srli	a5,a1,0x3
   15358:	eae407e3          	beq	s0,a4,15206 <__subtf3+0x288>
   1535c:	bf4d                	j	1530e <__subtf3+0x390>
   1535e:	57fd                	li	a5,-1
   15360:	17ce                	slli	a5,a5,0x33
   15362:	17fd                	addi	a5,a5,-1
   15364:	8c09                	sub	s0,s0,a0
   15366:	8dfd                	and	a1,a1,a5
   15368:	84d2                	mv	s1,s4
   1536a:	00b4e7b3          	or	a5,s1,a1
   1536e:	d2040de3          	beqz	s0,150a8 <__subtf3+0x12a>
   15372:	0074f793          	andi	a5,s1,7
   15376:	4601                	li	a2,0
   15378:	d60799e3          	bnez	a5,150ea <__subtf3+0x16c>
   1537c:	4785                	li	a5,1
   1537e:	17ce                	slli	a5,a5,0x33
   15380:	8fed                	and	a5,a5,a1
   15382:	4801                	li	a6,0
   15384:	b351                	j	15108 <__subtf3+0x18a>
   15386:	08098163          	beqz	s3,15408 <__subtf3+0x48a>
   1538a:	478d                	li	a5,3
   1538c:	06f98c63          	beq	s3,a5,15404 <__subtf3+0x486>
   15390:	4789                	li	a5,2
   15392:	32f98463          	beq	s3,a5,156ba <__subtf3+0x73c>
   15396:	557d                	li	a0,-1
   15398:	6421                	lui	s0,0x8
   1539a:	00586813          	ori	a6,a6,5
   1539e:	00355793          	srli	a5,a0,0x3
   153a2:	1479                	addi	s0,s0,-2
   153a4:	b7ad                	j	1530e <__subtf3+0x390>
   153a6:	8526                	mv	a0,s1
   153a8:	085000ef          	jal	ra,15c2c <__clzdi2>
   153ac:	ff45059b          	addiw	a1,a0,-12
   153b0:	03f00793          	li	a5,63
   153b4:	0345051b          	addiw	a0,a0,52
   153b8:	00b495b3          	sll	a1,s1,a1
   153bc:	caa7cbe3          	blt	a5,a0,15072 <__subtf3+0xf4>
   153c0:	b971                	j	1505c <__subtf3+0xde>
   153c2:	00f4f793          	andi	a5,s1,15
   153c6:	4711                	li	a4,4
   153c8:	d2e789e3          	beq	a5,a4,150fa <__subtf3+0x17c>
   153cc:	00448713          	addi	a4,s1,4
   153d0:	009734b3          	sltu	s1,a4,s1
   153d4:	4785                	li	a5,1
   153d6:	95a6                	add	a1,a1,s1
   153d8:	17ce                	slli	a5,a5,0x33
   153da:	8fed                	and	a5,a5,a1
   153dc:	84ba                	mv	s1,a4
   153de:	4805                	li	a6,1
   153e0:	d20612e3          	bnez	a2,15104 <__subtf3+0x186>
   153e4:	b315                	j	15108 <__subtf3+0x18a>
   153e6:	d0090ae3          	beqz	s2,150fa <__subtf3+0x17c>
   153ea:	00848713          	addi	a4,s1,8
   153ee:	b7cd                	j	153d0 <__subtf3+0x452>
   153f0:	fe090de3          	beqz	s2,153ea <__subtf3+0x46c>
   153f4:	4805                	li	a6,1
   153f6:	4785                	li	a5,1
   153f8:	17ce                	slli	a5,a5,0x33
   153fa:	8fed                	and	a5,a5,a1
   153fc:	4905                	li	s2,1
   153fe:	d00613e3          	bnez	a2,15104 <__subtf3+0x186>
   15402:	b319                	j	15108 <__subtf3+0x18a>
   15404:	f80919e3          	bnez	s2,15396 <__subtf3+0x418>
   15408:	00586813          	ori	a6,a6,5
   1540c:	b535                	j	15238 <__subtf3+0x2ba>
   1540e:	006e64b3          	or	s1,t3,t1
   15412:	009034b3          	snez	s1,s1
   15416:	b931                	j	15032 <__subtf3+0xb4>
   15418:	18fd                	addi	a7,a7,-1
   1541a:	2b140363          	beq	s0,a7,156c0 <__subtf3+0x742>
   1541e:	2d170a63          	beq	a4,a7,156f2 <__subtf3+0x774>
   15422:	2a0e9a63          	bnez	t4,156d6 <__subtf3+0x758>
   15426:	2c079f63          	bnez	a5,15704 <__subtf3+0x786>
   1542a:	0ffff5b7          	lui	a1,0xffff
   1542e:	4501                	li	a0,0
   15430:	158e                	slli	a1,a1,0x23
   15432:	4841                	li	a6,16
   15434:	00182073          	csrs	fflags,a6
   15438:	70a2                	ld	ra,40(sp)
   1543a:	7402                	ld	s0,32(sp)
   1543c:	64e2                	ld	s1,24(sp)
   1543e:	6942                	ld	s2,16(sp)
   15440:	69a2                	ld	s3,8(sp)
   15442:	6a02                	ld	s4,0(sp)
   15444:	6145                	addi	sp,sp,48
   15446:	8082                	ret
   15448:	67a1                	lui	a5,0x8
   1544a:	00140693          	addi	a3,s0,1 # 8001 <exit-0x811f>
   1544e:	ffe78893          	addi	a7,a5,-2 # 7ffe <exit-0x8122>
   15452:	0116feb3          	and	t4,a3,a7
   15456:	200e9363          	bnez	t4,1565c <__subtf3+0x6de>
   1545a:	01e5e6b3          	or	a3,a1,t5
   1545e:	3a041663          	bnez	s0,1580a <__subtf3+0x88c>
   15462:	006e67b3          	or	a5,t3,t1
   15466:	3e068763          	beqz	a3,15854 <__subtf3+0x8d6>
   1546a:	2c078663          	beqz	a5,15736 <__subtf3+0x7b8>
   1546e:	006f04b3          	add	s1,t5,t1
   15472:	01e4bf33          	sltu	t5,s1,t5
   15476:	01c58333          	add	t1,a1,t3
   1547a:	01e305b3          	add	a1,t1,t5
   1547e:	0335d793          	srli	a5,a1,0x33
   15482:	8b85                	andi	a5,a5,1
   15484:	c20780e3          	beqz	a5,150a4 <__subtf3+0x126>
   15488:	57fd                	li	a5,-1
   1548a:	17ce                	slli	a5,a5,0x33
   1548c:	17fd                	addi	a5,a5,-1
   1548e:	8dfd                	and	a1,a1,a5
   15490:	4405                	li	s0,1
   15492:	0074f793          	andi	a5,s1,7
   15496:	b5c5                	j	15376 <__subtf3+0x3f8>
   15498:	406f04b3          	sub	s1,t5,t1
   1549c:	009f37b3          	sltu	a5,t5,s1
   154a0:	41c58a33          	sub	s4,a1,t3
   154a4:	40fa0a33          	sub	s4,s4,a5
   154a8:	033a5793          	srli	a5,s4,0x33
   154ac:	8b85                	andi	a5,a5,1
   154ae:	1c079a63          	bnez	a5,15682 <__subtf3+0x704>
   154b2:	0144e7b3          	or	a5,s1,s4
   154b6:	b8079de3          	bnez	a5,15050 <__subtf3+0xd2>
   154ba:	19f9                	addi	s3,s3,-2
   154bc:	0019b913          	seqz	s2,s3
   154c0:	4501                	li	a0,0
   154c2:	4401                	li	s0,0
   154c4:	b5a9                	j	1530e <__subtf3+0x390>
   154c6:	67a1                	lui	a5,0x8
   154c8:	17fd                	addi	a5,a5,-1
   154ca:	d0f70ae3          	beq	a4,a5,151de <__subtf3+0x260>
   154ce:	4785                	li	a5,1
   154d0:	17ce                	slli	a5,a5,0x33
   154d2:	4100083b          	negw	a6,a6
   154d6:	8ddd                	or	a1,a1,a5
   154d8:	07400793          	li	a5,116
   154dc:	0f07c263          	blt	a5,a6,155c0 <__subtf3+0x642>
   154e0:	03f00793          	li	a5,63
   154e4:	2f07cf63          	blt	a5,a6,157e2 <__subtf3+0x864>
   154e8:	04000793          	li	a5,64
   154ec:	410787bb          	subw	a5,a5,a6
   154f0:	00f594b3          	sll	s1,a1,a5
   154f4:	010f5633          	srl	a2,t5,a6
   154f8:	00ff17b3          	sll	a5,t5,a5
   154fc:	8cd1                	or	s1,s1,a2
   154fe:	00f037b3          	snez	a5,a5
   15502:	0105d833          	srl	a6,a1,a6
   15506:	8cdd                	or	s1,s1,a5
   15508:	410e0e33          	sub	t3,t3,a6
   1550c:	a875                	j	155c8 <__subtf3+0x64a>
   1550e:	67a1                	lui	a5,0x8
   15510:	17fd                	addi	a5,a5,-1
   15512:	84fa                	mv	s1,t5
   15514:	e4f41be3          	bne	s0,a5,1536a <__subtf3+0x3ec>
   15518:	01e5e7b3          	or	a5,a1,t5
   1551c:	e0079ce3          	bnez	a5,15334 <__subtf3+0x3b6>
   15520:	4501                	li	a0,0
   15522:	4781                	li	a5,0
   15524:	4801                	li	a6,0
   15526:	b1c5                	j	15206 <__subtf3+0x288>
   15528:	006e64b3          	or	s1,t3,t1
   1552c:	009034b3          	snez	s1,s1
   15530:	94fa                	add	s1,s1,t5
   15532:	01e4bf33          	sltu	t5,s1,t5
   15536:	95fa                	add	a1,a1,t5
   15538:	0335d793          	srli	a5,a1,0x33
   1553c:	8b85                	andi	a5,a5,1
   1553e:	e20786e3          	beqz	a5,1536a <__subtf3+0x3ec>
   15542:	67a1                	lui	a5,0x8
   15544:	0405                	addi	s0,s0,1
   15546:	fff78713          	addi	a4,a5,-1 # 7fff <exit-0x8121>
   1554a:	22e40763          	beq	s0,a4,15778 <__subtf3+0x7fa>
   1554e:	577d                	li	a4,-1
   15550:	174e                	slli	a4,a4,0x33
   15552:	177d                	addi	a4,a4,-1
   15554:	8f6d                	and	a4,a4,a1
   15556:	0014d793          	srli	a5,s1,0x1
   1555a:	8885                	andi	s1,s1,1
   1555c:	8fc5                	or	a5,a5,s1
   1555e:	03f71493          	slli	s1,a4,0x3f
   15562:	8cdd                	or	s1,s1,a5
   15564:	00175593          	srli	a1,a4,0x1
   15568:	8b9d                	andi	a5,a5,7
   1556a:	b531                	j	15376 <__subtf3+0x3f8>
   1556c:	fc15051b          	addiw	a0,a0,-63
   15570:	04000613          	li	a2,64
   15574:	00a5d7b3          	srl	a5,a1,a0
   15578:	00c70963          	beq	a4,a2,1558a <__subtf3+0x60c>
   1557c:	08000713          	li	a4,128
   15580:	9f15                	subw	a4,a4,a3
   15582:	00e595b3          	sll	a1,a1,a4
   15586:	00ba6a33          	or	s4,s4,a1
   1558a:	01403a33          	snez	s4,s4
   1558e:	00fa67b3          	or	a5,s4,a5
   15592:	84be                	mv	s1,a5
   15594:	4581                	li	a1,0
   15596:	be09                	j	150a8 <__subtf3+0x12a>
   15598:	fc08079b          	addiw	a5,a6,-64
   1559c:	04000713          	li	a4,64
   155a0:	00fe57b3          	srl	a5,t3,a5
   155a4:	00e80a63          	beq	a6,a4,155b8 <__subtf3+0x63a>
   155a8:	08000713          	li	a4,128
   155ac:	4107073b          	subw	a4,a4,a6
   155b0:	00ee1733          	sll	a4,t3,a4
   155b4:	00e36333          	or	t1,t1,a4
   155b8:	006034b3          	snez	s1,t1
   155bc:	8cdd                	or	s1,s1,a5
   155be:	bc95                	j	15032 <__subtf3+0xb4>
   155c0:	01e5e4b3          	or	s1,a1,t5
   155c4:	009034b3          	snez	s1,s1
   155c8:	409304b3          	sub	s1,t1,s1
   155cc:	00933333          	sltu	t1,t1,s1
   155d0:	406e05b3          	sub	a1,t3,t1
   155d4:	843a                	mv	s0,a4
   155d6:	8936                	mv	s2,a3
   155d8:	b49d                	j	1503e <__subtf3+0xc0>
   155da:	01e5e7b3          	or	a5,a1,t5
   155de:	24078e63          	beqz	a5,1583a <__subtf3+0x8bc>
   155e2:	fff84813          	not	a6,a6
   155e6:	30080963          	beqz	a6,158f8 <__subtf3+0x97a>
   155ea:	67a1                	lui	a5,0x8
   155ec:	17fd                	addi	a5,a5,-1
   155ee:	c8f711e3          	bne	a4,a5,15270 <__subtf3+0x2f2>
   155f2:	006e6333          	or	t1,t3,t1
   155f6:	c40300e3          	beqz	t1,15236 <__subtf3+0x2b8>
   155fa:	032e5813          	srli	a6,t3,0x32
   155fe:	00184813          	xori	a6,a6,1
   15602:	060e                	slli	a2,a2,0x3
   15604:	03de1793          	slli	a5,t3,0x3d
   15608:	00187813          	andi	a6,a6,1
   1560c:	820d                	srli	a2,a2,0x3
   1560e:	00f66533          	or	a0,a2,a5
   15612:	0812                	slli	a6,a6,0x4
   15614:	003e5793          	srli	a5,t3,0x3
   15618:	b6fd                	j	15206 <__subtf3+0x288>
   1561a:	0325d813          	srli	a6,a1,0x32
   1561e:	00184813          	xori	a6,a6,1
   15622:	050e                	slli	a0,a0,0x3
   15624:	03d59793          	slli	a5,a1,0x3d
   15628:	00187813          	andi	a6,a6,1
   1562c:	810d                	srli	a0,a0,0x3
   1562e:	8d5d                	or	a0,a0,a5
   15630:	0812                	slli	a6,a6,0x4
   15632:	0035d793          	srli	a5,a1,0x3
   15636:	bec1                	j	15206 <__subtf3+0x288>
   15638:	04000793          	li	a5,64
   1563c:	410787bb          	subw	a5,a5,a6
   15640:	00fe14b3          	sll	s1,t3,a5
   15644:	01035733          	srl	a4,t1,a6
   15648:	00f317b3          	sll	a5,t1,a5
   1564c:	8cd9                	or	s1,s1,a4
   1564e:	00f037b3          	snez	a5,a5
   15652:	010e5333          	srl	t1,t3,a6
   15656:	8cdd                	or	s1,s1,a5
   15658:	959a                	add	a1,a1,t1
   1565a:	bdd9                	j	15530 <__subtf3+0x5b2>
   1565c:	17fd                	addi	a5,a5,-1
   1565e:	22f68263          	beq	a3,a5,15882 <__subtf3+0x904>
   15662:	006f07b3          	add	a5,t5,t1
   15666:	01c58733          	add	a4,a1,t3
   1566a:	01e7bf33          	sltu	t5,a5,t5
   1566e:	977a                	add	a4,a4,t5
   15670:	8385                	srli	a5,a5,0x1
   15672:	03f71493          	slli	s1,a4,0x3f
   15676:	8cdd                	or	s1,s1,a5
   15678:	00175593          	srli	a1,a4,0x1
   1567c:	8b9d                	andi	a5,a5,7
   1567e:	8436                	mv	s0,a3
   15680:	b9dd                	j	15376 <__subtf3+0x3f8>
   15682:	41e304b3          	sub	s1,t1,t5
   15686:	40be0a33          	sub	s4,t3,a1
   1568a:	00933333          	sltu	t1,t1,s1
   1568e:	406a0a33          	sub	s4,s4,t1
   15692:	8936                	mv	s2,a3
   15694:	ba75                	j	15050 <__subtf3+0xd2>
   15696:	67a1                	lui	a5,0x8
   15698:	17fd                	addi	a5,a5,-1
   1569a:	20f70363          	beq	a4,a5,158a0 <__subtf3+0x922>
   1569e:	85f2                	mv	a1,t3
   156a0:	849a                	mv	s1,t1
   156a2:	843a                	mv	s0,a4
   156a4:	8936                	mv	s2,a3
   156a6:	b1d1                	j	1536a <__subtf3+0x3ec>
   156a8:	006f04b3          	add	s1,t5,t1
   156ac:	01e4bf33          	sltu	t5,s1,t5
   156b0:	01c58333          	add	t1,a1,t3
   156b4:	01e305b3          	add	a1,t1,t5
   156b8:	b541                	j	15538 <__subtf3+0x5ba>
   156ba:	cc090ee3          	beqz	s2,15396 <__subtf3+0x418>
   156be:	b3a9                	j	15408 <__subtf3+0x48a>
   156c0:	020e8763          	beqz	t4,156ee <__subtf3+0x770>
   156c4:	0325d813          	srli	a6,a1,0x32
   156c8:	00184813          	xori	a6,a6,1
   156cc:	00187813          	andi	a6,a6,1
   156d0:	0812                	slli	a6,a6,0x4
   156d2:	02870063          	beq	a4,s0,156f2 <__subtf3+0x774>
   156d6:	b2079ae3          	bnez	a5,1520a <__subtf3+0x28c>
   156da:	00351713          	slli	a4,a0,0x3
   156de:	03d59793          	slli	a5,a1,0x3d
   156e2:	830d                	srli	a4,a4,0x3
   156e4:	00e7e533          	or	a0,a5,a4
   156e8:	0035d793          	srli	a5,a1,0x3
   156ec:	be29                	j	15206 <__subtf3+0x288>
   156ee:	d2871ce3          	bne	a4,s0,15426 <__subtf3+0x4a8>
   156f2:	d20788e3          	beqz	a5,15422 <__subtf3+0x4a4>
   156f6:	032e5793          	srli	a5,t3,0x32
   156fa:	8b85                	andi	a5,a5,1
   156fc:	e391                	bnez	a5,15700 <__subtf3+0x782>
   156fe:	4841                	li	a6,16
   15700:	b00e95e3          	bnez	t4,1520a <__subtf3+0x28c>
   15704:	00361793          	slli	a5,a2,0x3
   15708:	838d                	srli	a5,a5,0x3
   1570a:	03de1513          	slli	a0,t3,0x3d
   1570e:	8d5d                	or	a0,a0,a5
   15710:	8936                	mv	s2,a3
   15712:	003e5793          	srli	a5,t3,0x3
   15716:	bcc5                	j	15206 <__subtf3+0x288>
   15718:	406f04b3          	sub	s1,t5,t1
   1571c:	009f3f33          	sltu	t5,t5,s1
   15720:	41c58333          	sub	t1,a1,t3
   15724:	41e305b3          	sub	a1,t1,t5
   15728:	ba19                	j	1503e <__subtf3+0xc0>
   1572a:	12078063          	beqz	a5,1584a <__subtf3+0x8cc>
   1572e:	4781                	li	a5,0
   15730:	85f2                	mv	a1,t3
   15732:	8f1a                	mv	t5,t1
   15734:	8936                	mv	s2,a3
   15736:	84fa                	mv	s1,t5
   15738:	baa5                	j	150b0 <__subtf3+0x132>
   1573a:	84fa                	mv	s1,t5
   1573c:	c31417e3          	bne	s0,a7,1536a <__subtf3+0x3ec>
   15740:	bbe1                	j	15518 <__subtf3+0x59a>
   15742:	4805                	li	a6,1
   15744:	98090ae3          	beqz	s2,150d8 <__subtf3+0x15a>
   15748:	ff863713          	sltiu	a4,a2,-8
   1574c:	00174713          	xori	a4,a4,1
   15750:	1702                	slli	a4,a4,0x20
   15752:	9301                	srli	a4,a4,0x20
   15754:	96ba                	add	a3,a3,a4
   15756:	b249                	j	150d8 <__subtf3+0x15a>
   15758:	00f67713          	andi	a4,a2,15
   1575c:	4511                	li	a0,4
   1575e:	96a70de3          	beq	a4,a0,150d8 <__subtf3+0x15a>
   15762:	ffc63713          	sltiu	a4,a2,-4
   15766:	00174713          	xori	a4,a4,1
   1576a:	1702                	slli	a4,a4,0x20
   1576c:	9301                	srli	a4,a4,0x20
   1576e:	96ba                	add	a3,a3,a4
   15770:	b2a5                	j	150d8 <__subtf3+0x15a>
   15772:	960913e3          	bnez	s2,150d8 <__subtf3+0x15a>
   15776:	bfc9                	j	15748 <__subtf3+0x7ca>
   15778:	04098e63          	beqz	s3,157d4 <__subtf3+0x856>
   1577c:	470d                	li	a4,3
   1577e:	1ae98063          	beq	s3,a4,1591e <__subtf3+0x9a0>
   15782:	4709                	li	a4,2
   15784:	4815                	li	a6,5
   15786:	c0e992e3          	bne	s3,a4,1538a <__subtf3+0x40c>
   1578a:	aa0917e3          	bnez	s2,15238 <__subtf3+0x2ba>
   1578e:	ffe78413          	addi	s0,a5,-2 # 7ffe <exit-0x8122>
   15792:	55fd                	li	a1,-1
   15794:	54fd                	li	s1,-1
   15796:	ba9d                	j	1510c <__subtf3+0x18e>
   15798:	03371793          	slli	a5,a4,0x33
   1579c:	8fed                	and	a5,a5,a1
   1579e:	960695e3          	bnez	a3,15108 <__subtf3+0x18a>
   157a2:	960803e3          	beqz	a6,15108 <__subtf3+0x18a>
   157a6:	00286813          	ori	a6,a6,2
   157aa:	bab9                	j	15108 <__subtf3+0x18a>
   157ac:	01e5ef33          	or	t5,a1,t5
   157b0:	a80f03e3          	beqz	t5,15236 <__subtf3+0x2b8>
   157b4:	0325d813          	srli	a6,a1,0x32
   157b8:	00184813          	xori	a6,a6,1
   157bc:	003ed713          	srli	a4,t4,0x3
   157c0:	03d59793          	slli	a5,a1,0x3d
   157c4:	00187813          	andi	a6,a6,1
   157c8:	8d79                	and	a0,a0,a4
   157ca:	8d5d                	or	a0,a0,a5
   157cc:	0812                	slli	a6,a6,0x4
   157ce:	0035d793          	srli	a5,a1,0x3
   157d2:	bc15                	j	15206 <__subtf3+0x288>
   157d4:	4815                	li	a6,5
   157d6:	b48d                	j	15238 <__subtf3+0x2ba>
   157d8:	01e5e4b3          	or	s1,a1,t5
   157dc:	009034b3          	snez	s1,s1
   157e0:	b4c9                	j	152a2 <__subtf3+0x324>
   157e2:	fc08079b          	addiw	a5,a6,-64
   157e6:	04000613          	li	a2,64
   157ea:	00f5d7b3          	srl	a5,a1,a5
   157ee:	00c80a63          	beq	a6,a2,15802 <__subtf3+0x884>
   157f2:	08000613          	li	a2,128
   157f6:	4106063b          	subw	a2,a2,a6
   157fa:	00c59633          	sll	a2,a1,a2
   157fe:	00cf6f33          	or	t5,t5,a2
   15802:	01e034b3          	snez	s1,t5
   15806:	8cdd                	or	s1,s1,a5
   15808:	b3c1                	j	155c8 <__subtf3+0x64a>
   1580a:	17fd                	addi	a5,a5,-1
   1580c:	0af40863          	beq	s0,a5,158bc <__subtf3+0x93e>
   15810:	14f70063          	beq	a4,a5,15950 <__subtf3+0x9d2>
   15814:	cae9                	beqz	a3,158e6 <__subtf3+0x968>
   15816:	006e6333          	or	t1,t3,t1
   1581a:	9e0318e3          	bnez	t1,1520a <__subtf3+0x28c>
   1581e:	bd75                	j	156da <__subtf3+0x75c>
   15820:	41e304b3          	sub	s1,t1,t5
   15824:	40be0e33          	sub	t3,t3,a1
   15828:	009337b3          	sltu	a5,t1,s1
   1582c:	40fe05b3          	sub	a1,t3,a5
   15830:	843a                	mv	s0,a4
   15832:	8936                	mv	s2,a3
   15834:	b029                	j	1503e <__subtf3+0xc0>
   15836:	8936                	mv	s2,a3
   15838:	bafd                	j	15236 <__subtf3+0x2b8>
   1583a:	67a1                	lui	a5,0x8
   1583c:	17fd                	addi	a5,a5,-1
   1583e:	0ef70963          	beq	a4,a5,15930 <__subtf3+0x9b2>
   15842:	85f2                	mv	a1,t3
   15844:	849a                	mv	s1,t1
   15846:	843a                	mv	s0,a4
   15848:	b60d                	j	1536a <__subtf3+0x3ec>
   1584a:	19f9                	addi	s3,s3,-2
   1584c:	0019b913          	seqz	s2,s3
   15850:	4501                	li	a0,0
   15852:	bc75                	j	1530e <__subtf3+0x390>
   15854:	85f2                	mv	a1,t3
   15856:	849a                	mv	s1,t1
   15858:	b881                	j	150a8 <__subtf3+0x12a>
   1585a:	fc08079b          	addiw	a5,a6,-64
   1585e:	04000693          	li	a3,64
   15862:	00f5d7b3          	srl	a5,a1,a5
   15866:	00d80a63          	beq	a6,a3,1587a <__subtf3+0x8fc>
   1586a:	08000693          	li	a3,128
   1586e:	410686bb          	subw	a3,a3,a6
   15872:	00d596b3          	sll	a3,a1,a3
   15876:	00df6f33          	or	t5,t5,a3
   1587a:	01e034b3          	snez	s1,t5
   1587e:	8cdd                	or	s1,s1,a5
   15880:	b40d                	j	152a2 <__subtf3+0x324>
   15882:	f40989e3          	beqz	s3,157d4 <__subtf3+0x856>
   15886:	478d                	li	a5,3
   15888:	0ef98263          	beq	s3,a5,1596c <__subtf3+0x9ee>
   1588c:	4789                	li	a5,2
   1588e:	4815                	li	a6,5
   15890:	b0f993e3          	bne	s3,a5,15396 <__subtf3+0x418>
   15894:	9a0912e3          	bnez	s2,15238 <__subtf3+0x2ba>
   15898:	8446                	mv	s0,a7
   1589a:	55fd                	li	a1,-1
   1589c:	54fd                	li	s1,-1
   1589e:	b0bd                	j	1510c <__subtf3+0x18e>
   158a0:	006e67b3          	or	a5,t3,t1
   158a4:	c7c5                	beqz	a5,1594c <__subtf3+0x9ce>
   158a6:	032e5813          	srli	a6,t3,0x32
   158aa:	00184813          	xori	a6,a6,1
   158ae:	00187813          	andi	a6,a6,1
   158b2:	0812                	slli	a6,a6,0x4
   158b4:	85f2                	mv	a1,t3
   158b6:	8f1a                	mv	t5,t1
   158b8:	8936                	mv	s2,a3
   158ba:	b461                	j	15342 <__subtf3+0x3c4>
   158bc:	c2cd                	beqz	a3,1595e <__subtf3+0x9e0>
   158be:	0325d813          	srli	a6,a1,0x32
   158c2:	00184813          	xori	a6,a6,1
   158c6:	00187813          	andi	a6,a6,1
   158ca:	0812                	slli	a6,a6,0x4
   158cc:	f48715e3          	bne	a4,s0,15816 <__subtf3+0x898>
   158d0:	006e6333          	or	t1,t3,t1
   158d4:	e00303e3          	beqz	t1,156da <__subtf3+0x75c>
   158d8:	032e5793          	srli	a5,t3,0x32
   158dc:	8b85                	andi	a5,a5,1
   158de:	e391                	bnez	a5,158e2 <__subtf3+0x964>
   158e0:	4841                	li	a6,16
   158e2:	920694e3          	bnez	a3,1520a <__subtf3+0x28c>
   158e6:	00361793          	slli	a5,a2,0x3
   158ea:	838d                	srli	a5,a5,0x3
   158ec:	03de1513          	slli	a0,t3,0x3d
   158f0:	8d5d                	or	a0,a0,a5
   158f2:	003e5793          	srli	a5,t3,0x3
   158f6:	ba01                	j	15206 <__subtf3+0x288>
   158f8:	006f04b3          	add	s1,t5,t1
   158fc:	9e2e                	add	t3,t3,a1
   158fe:	0064b7b3          	sltu	a5,s1,t1
   15902:	00fe05b3          	add	a1,t3,a5
   15906:	843a                	mv	s0,a4
   15908:	b905                	j	15538 <__subtf3+0x5ba>
   1590a:	00e667b3          	or	a5,a2,a4
   1590e:	df95                	beqz	a5,1584a <__subtf3+0x8cc>
   15910:	8f32                	mv	t5,a2
   15912:	00767793          	andi	a5,a2,7
   15916:	85ba                	mv	a1,a4
   15918:	84fa                	mv	s1,t5
   1591a:	f96ff06f          	j	150b0 <__subtf3+0x132>
   1591e:	4815                	li	a6,5
   15920:	90090ce3          	beqz	s2,15238 <__subtf3+0x2ba>
   15924:	54fd                	li	s1,-1
   15926:	55fd                	li	a1,-1
   15928:	ffe78413          	addi	s0,a5,-2 # 7ffe <exit-0x8122>
   1592c:	4601                	li	a2,0
   1592e:	b4e1                	j	153f6 <__subtf3+0x478>
   15930:	006e67b3          	or	a5,t3,t1
   15934:	be0786e3          	beqz	a5,15520 <__subtf3+0x5a2>
   15938:	032e5813          	srli	a6,t3,0x32
   1593c:	00184813          	xori	a6,a6,1
   15940:	00187813          	andi	a6,a6,1
   15944:	0812                	slli	a6,a6,0x4
   15946:	85f2                	mv	a1,t3
   15948:	8f1a                	mv	t5,t1
   1594a:	bae5                	j	15342 <__subtf3+0x3c4>
   1594c:	8936                	mv	s2,a3
   1594e:	bec9                	j	15520 <__subtf3+0x5a2>
   15950:	006e6333          	or	t1,t3,t1
   15954:	f80312e3          	bnez	t1,158d8 <__subtf3+0x95a>
   15958:	d80691e3          	bnez	a3,156da <__subtf3+0x75c>
   1595c:	b769                	j	158e6 <__subtf3+0x968>
   1595e:	f88714e3          	bne	a4,s0,158e6 <__subtf3+0x968>
   15962:	006e6333          	or	t1,t3,t1
   15966:	f60319e3          	bnez	t1,158d8 <__subtf3+0x95a>
   1596a:	bfb5                	j	158e6 <__subtf3+0x968>
   1596c:	e60904e3          	beqz	s2,157d4 <__subtf3+0x856>
   15970:	4601                	li	a2,0
   15972:	4815                	li	a6,5
   15974:	54fd                	li	s1,-1
   15976:	55fd                	li	a1,-1
   15978:	8446                	mv	s0,a7
   1597a:	bcb5                	j	153f6 <__subtf3+0x478>

000000000001597c <__fixtfsi>:
   1597c:	882a                	mv	a6,a0
   1597e:	002027f3          	frrm	a5
   15982:	6611                	lui	a2,0x4
   15984:	00159793          	slli	a5,a1,0x1
   15988:	01059713          	slli	a4,a1,0x10
   1598c:	93c5                	srli	a5,a5,0x31
   1598e:	ffe60693          	addi	a3,a2,-2 # 3ffe <exit-0xc122>
   15992:	8341                	srli	a4,a4,0x10
   15994:	91fd                	srli	a1,a1,0x3f
   15996:	00f6c863          	blt	a3,a5,159a6 <__fixtfsi+0x2a>
   1599a:	cbad                	beqz	a5,15a0c <__fixtfsi+0x90>
   1599c:	4501                	li	a0,0
   1599e:	4685                	li	a3,1
   159a0:	0016a073          	csrs	fflags,a3
   159a4:	8082                	ret
   159a6:	01d60693          	addi	a3,a2,29
   159aa:	02f6d563          	bge	a3,a5,159d4 <__fixtfsi+0x58>
   159ae:	800006b7          	lui	a3,0x80000
   159b2:	fff6c693          	not	a3,a3
   159b6:	00b6853b          	addw	a0,a3,a1
   159ba:	cdb1                	beqz	a1,15a16 <__fixtfsi+0x9a>
   159bc:	0679                	addi	a2,a2,30
   159be:	46c1                	li	a3,16
   159c0:	fec790e3          	bne	a5,a2,159a0 <__fixtfsi+0x24>
   159c4:	01175793          	srli	a5,a4,0x11
   159c8:	ffe1                	bnez	a5,159a0 <__fixtfsi+0x24>
   159ca:	173e                	slli	a4,a4,0x2f
   159cc:	01076733          	or	a4,a4,a6
   159d0:	eb15                	bnez	a4,15a04 <__fixtfsi+0x88>
   159d2:	8082                	ret
   159d4:	4685                	li	a3,1
   159d6:	16c2                	slli	a3,a3,0x30
   159d8:	8f55                	or	a4,a4,a3
   159da:	6611                	lui	a2,0x4
   159dc:	76f1                	lui	a3,0xffffc
   159de:	26c5                	addiw	a3,a3,17
   159e0:	02f6061b          	addiw	a2,a2,47
   159e4:	9ebd                	addw	a3,a3,a5
   159e6:	40f607bb          	subw	a5,a2,a5
   159ea:	00d716b3          	sll	a3,a4,a3
   159ee:	00f75733          	srl	a4,a4,a5
   159f2:	8ec9                	or	a3,a3,a0
   159f4:	0007079b          	sext.w	a5,a4
   159f8:	c199                	beqz	a1,159fe <__fixtfsi+0x82>
   159fa:	40f007bb          	negw	a5,a5
   159fe:	0007851b          	sext.w	a0,a5
   15a02:	ca89                	beqz	a3,15a14 <__fixtfsi+0x98>
   15a04:	4685                	li	a3,1
   15a06:	0016a073          	csrs	fflags,a3
   15a0a:	8082                	ret
   15a0c:	8f49                	or	a4,a4,a0
   15a0e:	4501                	li	a0,0
   15a10:	fb75                	bnez	a4,15a04 <__fixtfsi+0x88>
   15a12:	8082                	ret
   15a14:	8082                	ret
   15a16:	46c1                	li	a3,16
   15a18:	b761                	j	159a0 <__fixtfsi+0x24>

0000000000015a1a <__fixunstfsi>:
   15a1a:	002027f3          	frrm	a5
   15a1e:	6611                	lui	a2,0x4
   15a20:	00159793          	slli	a5,a1,0x1
   15a24:	01059713          	slli	a4,a1,0x10
   15a28:	93c5                	srli	a5,a5,0x31
   15a2a:	ffe60693          	addi	a3,a2,-2 # 3ffe <exit-0xc122>
   15a2e:	8341                	srli	a4,a4,0x10
   15a30:	91fd                	srli	a1,a1,0x3f
   15a32:	00f6c863          	blt	a3,a5,15a42 <__fixunstfsi+0x28>
   15a36:	c395                	beqz	a5,15a5a <__fixunstfsi+0x40>
   15a38:	4501                	li	a0,0
   15a3a:	4785                	li	a5,1
   15a3c:	0017a073          	csrs	fflags,a5
   15a40:	8082                	ret
   15a42:	0015b693          	seqz	a3,a1
   15a46:	96b2                	add	a3,a3,a2
   15a48:	06f9                	addi	a3,a3,30
   15a4a:	00d7cb63          	blt	a5,a3,15a60 <__fixunstfsi+0x46>
   15a4e:	fff5851b          	addiw	a0,a1,-1
   15a52:	47c1                	li	a5,16
   15a54:	0017a073          	csrs	fflags,a5
   15a58:	8082                	ret
   15a5a:	8d59                	or	a0,a0,a4
   15a5c:	fd71                	bnez	a0,15a38 <__fixunstfsi+0x1e>
   15a5e:	8082                	ret
   15a60:	e585                	bnez	a1,15a88 <__fixunstfsi+0x6e>
   15a62:	4685                	li	a3,1
   15a64:	16c2                	slli	a3,a3,0x30
   15a66:	8f55                	or	a4,a4,a3
   15a68:	76f1                	lui	a3,0xffffc
   15a6a:	26c5                	addiw	a3,a3,17
   15a6c:	6611                	lui	a2,0x4
   15a6e:	9ebd                	addw	a3,a3,a5
   15a70:	02f6061b          	addiw	a2,a2,47
   15a74:	9e1d                	subw	a2,a2,a5
   15a76:	00d717b3          	sll	a5,a4,a3
   15a7a:	8fc9                	or	a5,a5,a0
   15a7c:	00c75733          	srl	a4,a4,a2
   15a80:	0007051b          	sext.w	a0,a4
   15a84:	e789                	bnez	a5,15a8e <__fixunstfsi+0x74>
   15a86:	8082                	ret
   15a88:	4501                	li	a0,0
   15a8a:	47c1                	li	a5,16
   15a8c:	bf45                	j	15a3c <__fixunstfsi+0x22>
   15a8e:	4785                	li	a5,1
   15a90:	b775                	j	15a3c <__fixunstfsi+0x22>

0000000000015a92 <__floatsitf>:
   15a92:	1101                	addi	sp,sp,-32
   15a94:	ec06                	sd	ra,24(sp)
   15a96:	e822                	sd	s0,16(sp)
   15a98:	e426                	sd	s1,8(sp)
   15a9a:	c531                	beqz	a0,15ae6 <__floatsitf+0x54>
   15a9c:	0005079b          	sext.w	a5,a0
   15aa0:	01f5549b          	srliw	s1,a0,0x1f
   15aa4:	04054563          	bltz	a0,15aee <__floatsitf+0x5c>
   15aa8:	02079413          	slli	s0,a5,0x20
   15aac:	9001                	srli	s0,s0,0x20
   15aae:	8522                	mv	a0,s0
   15ab0:	17c000ef          	jal	ra,15c2c <__clzdi2>
   15ab4:	6711                	lui	a4,0x4
   15ab6:	ff15079b          	addiw	a5,a0,-15
   15aba:	03e7071b          	addiw	a4,a4,62
   15abe:	00f417b3          	sll	a5,s0,a5
   15ac2:	9f09                	subw	a4,a4,a0
   15ac4:	07c2                	slli	a5,a5,0x10
   15ac6:	1746                	slli	a4,a4,0x31
   15ac8:	83c1                	srli	a5,a5,0x10
   15aca:	9345                	srli	a4,a4,0x31
   15acc:	60e2                	ld	ra,24(sp)
   15ace:	6442                	ld	s0,16(sp)
   15ad0:	00f49593          	slli	a1,s1,0xf
   15ad4:	07c2                	slli	a5,a5,0x10
   15ad6:	8dd9                	or	a1,a1,a4
   15ad8:	15c2                	slli	a1,a1,0x30
   15ada:	83c1                	srli	a5,a5,0x10
   15adc:	64a2                	ld	s1,8(sp)
   15ade:	4501                	li	a0,0
   15ae0:	8ddd                	or	a1,a1,a5
   15ae2:	6105                	addi	sp,sp,32
   15ae4:	8082                	ret
   15ae6:	4481                	li	s1,0
   15ae8:	4701                	li	a4,0
   15aea:	4781                	li	a5,0
   15aec:	b7c5                	j	15acc <__floatsitf+0x3a>
   15aee:	40f007bb          	negw	a5,a5
   15af2:	bf5d                	j	15aa8 <__floatsitf+0x16>

0000000000015af4 <__floatunsitf>:
   15af4:	cd1d                	beqz	a0,15b32 <__floatunsitf+0x3e>
   15af6:	1141                	addi	sp,sp,-16
   15af8:	e022                	sd	s0,0(sp)
   15afa:	02051413          	slli	s0,a0,0x20
   15afe:	9001                	srli	s0,s0,0x20
   15b00:	8522                	mv	a0,s0
   15b02:	e406                	sd	ra,8(sp)
   15b04:	128000ef          	jal	ra,15c2c <__clzdi2>
   15b08:	ff15079b          	addiw	a5,a0,-15
   15b0c:	6591                	lui	a1,0x4
   15b0e:	00f417b3          	sll	a5,s0,a5
   15b12:	03e5859b          	addiw	a1,a1,62
   15b16:	9d89                	subw	a1,a1,a0
   15b18:	07c2                	slli	a5,a5,0x10
   15b1a:	60a2                	ld	ra,8(sp)
   15b1c:	6402                	ld	s0,0(sp)
   15b1e:	15c6                	slli	a1,a1,0x31
   15b20:	83c1                	srli	a5,a5,0x10
   15b22:	91c5                	srli	a1,a1,0x31
   15b24:	07c2                	slli	a5,a5,0x10
   15b26:	15c2                	slli	a1,a1,0x30
   15b28:	83c1                	srli	a5,a5,0x10
   15b2a:	4501                	li	a0,0
   15b2c:	8ddd                	or	a1,a1,a5
   15b2e:	0141                	addi	sp,sp,16
   15b30:	8082                	ret
   15b32:	4781                	li	a5,0
   15b34:	4581                	li	a1,0
   15b36:	07c2                	slli	a5,a5,0x10
   15b38:	83c1                	srli	a5,a5,0x10
   15b3a:	15c2                	slli	a1,a1,0x30
   15b3c:	4501                	li	a0,0
   15b3e:	8ddd                	or	a1,a1,a5
   15b40:	8082                	ret

0000000000015b42 <__extenddftf2>:
   15b42:	1101                	addi	sp,sp,-32
   15b44:	e2050753          	fmv.x.d	a4,fa0
   15b48:	ec06                	sd	ra,24(sp)
   15b4a:	e822                	sd	s0,16(sp)
   15b4c:	e426                	sd	s1,8(sp)
   15b4e:	002027f3          	frrm	a5
   15b52:	03475793          	srli	a5,a4,0x34
   15b56:	7ff7f793          	andi	a5,a5,2047
   15b5a:	567d                	li	a2,-1
   15b5c:	00178693          	addi	a3,a5,1
   15b60:	00c65513          	srli	a0,a2,0xc
   15b64:	7fe6f693          	andi	a3,a3,2046
   15b68:	00e57433          	and	s0,a0,a4
   15b6c:	03f75493          	srli	s1,a4,0x3f
   15b70:	c695                	beqz	a3,15b9c <__extenddftf2+0x5a>
   15b72:	6711                	lui	a4,0x4
   15b74:	c0070713          	addi	a4,a4,-1024 # 3c00 <exit-0xc520>
   15b78:	97ba                	add	a5,a5,a4
   15b7a:	17c6                	slli	a5,a5,0x31
   15b7c:	00445593          	srli	a1,s0,0x4
   15b80:	93c5                	srli	a5,a5,0x31
   15b82:	1472                	slli	s0,s0,0x3c
   15b84:	17c6                	slli	a5,a5,0x31
   15b86:	8385                	srli	a5,a5,0x1
   15b88:	03f49713          	slli	a4,s1,0x3f
   15b8c:	8ddd                	or	a1,a1,a5
   15b8e:	8522                	mv	a0,s0
   15b90:	8dd9                	or	a1,a1,a4
   15b92:	60e2                	ld	ra,24(sp)
   15b94:	6442                	ld	s0,16(sp)
   15b96:	64a2                	ld	s1,8(sp)
   15b98:	6105                	addi	sp,sp,32
   15b9a:	8082                	ret
   15b9c:	eb9d                	bnez	a5,15bd2 <__extenddftf2+0x90>
   15b9e:	c835                	beqz	s0,15c12 <__extenddftf2+0xd0>
   15ba0:	8522                	mv	a0,s0
   15ba2:	08a000ef          	jal	ra,15c2c <__clzdi2>
   15ba6:	0005071b          	sext.w	a4,a0
   15baa:	47b9                	li	a5,14
   15bac:	06e7ca63          	blt	a5,a4,15c20 <__extenddftf2+0xde>
   15bb0:	45bd                	li	a1,15
   15bb2:	9d89                	subw	a1,a1,a0
   15bb4:	0315079b          	addiw	a5,a0,49
   15bb8:	00b455b3          	srl	a1,s0,a1
   15bbc:	00f41433          	sll	s0,s0,a5
   15bc0:	6791                	lui	a5,0x4
   15bc2:	c0c7879b          	addiw	a5,a5,-1012
   15bc6:	9f89                	subw	a5,a5,a0
   15bc8:	05c2                	slli	a1,a1,0x10
   15bca:	17c6                	slli	a5,a5,0x31
   15bcc:	81c1                	srli	a1,a1,0x10
   15bce:	93c5                	srli	a5,a5,0x31
   15bd0:	bf55                	j	15b84 <__extenddftf2+0x42>
   15bd2:	c039                	beqz	s0,15c18 <__extenddftf2+0xd6>
   15bd4:	4705                	li	a4,1
   15bd6:	173e                	slli	a4,a4,0x2f
   15bd8:	00445593          	srli	a1,s0,0x4
   15bdc:	8dd9                	or	a1,a1,a4
   15bde:	03345793          	srli	a5,s0,0x33
   15be2:	8241                	srli	a2,a2,0x10
   15be4:	07fff6b7          	lui	a3,0x7fff
   15be8:	1692                	slli	a3,a3,0x24
   15bea:	0017c793          	xori	a5,a5,1
   15bee:	8df1                	and	a1,a1,a2
   15bf0:	8dd5                	or	a1,a1,a3
   15bf2:	8b85                	andi	a5,a5,1
   15bf4:	03f49713          	slli	a4,s1,0x3f
   15bf8:	0047969b          	slliw	a3,a5,0x4
   15bfc:	03c41513          	slli	a0,s0,0x3c
   15c00:	8dd9                	or	a1,a1,a4
   15c02:	dbc1                	beqz	a5,15b92 <__extenddftf2+0x50>
   15c04:	0016a073          	csrs	fflags,a3
   15c08:	60e2                	ld	ra,24(sp)
   15c0a:	6442                	ld	s0,16(sp)
   15c0c:	64a2                	ld	s1,8(sp)
   15c0e:	6105                	addi	sp,sp,32
   15c10:	8082                	ret
   15c12:	4781                	li	a5,0
   15c14:	4581                	li	a1,0
   15c16:	b7bd                	j	15b84 <__extenddftf2+0x42>
   15c18:	67a1                	lui	a5,0x8
   15c1a:	17fd                	addi	a5,a5,-1
   15c1c:	4581                	li	a1,0
   15c1e:	b79d                	j	15b84 <__extenddftf2+0x42>
   15c20:	ff15059b          	addiw	a1,a0,-15
   15c24:	00b415b3          	sll	a1,s0,a1
   15c28:	4401                	li	s0,0
   15c2a:	bf59                	j	15bc0 <__extenddftf2+0x7e>

0000000000015c2c <__clzdi2>:
   15c2c:	03800793          	li	a5,56
   15c30:	00f55733          	srl	a4,a0,a5
   15c34:	0ff77693          	zext.b	a3,a4
   15c38:	ee99                	bnez	a3,15c56 <__clzdi2+0x2a>
   15c3a:	17e1                	addi	a5,a5,-8
   15c3c:	fbf5                	bnez	a5,15c30 <__clzdi2+0x4>
   15c3e:	00002797          	auipc	a5,0x2
   15c42:	5227b783          	ld	a5,1314(a5) # 18160 <_GLOBAL_OFFSET_TABLE_+0x58>
   15c46:	97aa                	add	a5,a5,a0
   15c48:	0007c503          	lbu	a0,0(a5)
   15c4c:	04000693          	li	a3,64
   15c50:	40a6853b          	subw	a0,a3,a0
   15c54:	8082                	ret
   15c56:	04000693          	li	a3,64
   15c5a:	8e9d                	sub	a3,a3,a5
   15c5c:	853a                	mv	a0,a4
   15c5e:	00002797          	auipc	a5,0x2
   15c62:	5027b783          	ld	a5,1282(a5) # 18160 <_GLOBAL_OFFSET_TABLE_+0x58>
   15c66:	97aa                	add	a5,a5,a0
   15c68:	0007c503          	lbu	a0,0(a5)
   15c6c:	40a6853b          	subw	a0,a3,a0
   15c70:	8082                	ret
