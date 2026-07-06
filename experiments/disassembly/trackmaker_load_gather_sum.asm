
riscv_workspace/experiments/programs/trackmaker_load_gather_sum:     file format elf64-littleriscv


Disassembly of section .text:

0000000000010120 <exit>:
   10120:	1101                	addi	sp,sp,-32
   10122:	e42a                	sd	a0,8(sp)
   10124:	ec06                	sd	ra,24(sp)
   10126:	3c4000ef          	jal	ra,104ea <__funcs_on_exit>
   1012a:	3c2000ef          	jal	ra,104ec <__libc_exit_fini>
   1012e:	00008317          	auipc	t1,0x8
   10132:	01a33303          	ld	t1,26(t1) # 18148 <_GLOBAL_OFFSET_TABLE_+0x40>
   10136:	9302                	jalr	t1
   10138:	6522                	ld	a0,8(sp)
   1013a:	662030ef          	jal	ra,1379c <_Exit>
	...

0000000000010140 <main>:
enum { DATA_SIZE = 1 << 20, INDEX_SIZE = 1 << 18, ROUNDS = 128 };

static uint32_t lcg_next(uint32_t x) { return x * 1103515245U + 12345U; }

int main(void)
{
   10140:	fe010113          	addi	sp,sp,-32
  uint64_t* data = (uint64_t*)malloc(sizeof(*data) * DATA_SIZE);
   10144:	00800537          	lui	a0,0x800
{
   10148:	00113c23          	sd	ra,24(sp)
   1014c:	00813823          	sd	s0,16(sp)
   10150:	00913423          	sd	s1,8(sp)
  uint64_t* data = (uint64_t*)malloc(sizeof(*data) * DATA_SIZE);
   10154:	61a000ef          	jal	ra,1076e <malloc>
   10158:	00050413          	mv	s0,a0
  uint32_t* index = (uint32_t*)malloc(sizeof(*index) * INDEX_SIZE);
   1015c:	00100537          	lui	a0,0x100
   10160:	60e000ef          	jal	ra,1076e <malloc>
   10164:	00050493          	mv	s1,a0
  if (data == NULL || index == NULL) {
   10168:	0c040463          	beqz	s0,10230 <main+0xf0>
    free(data);
    free(index);
    return 1;
  }

  for (size_t i = 0; i < DATA_SIZE; ++i) {
   1016c:	009006b7          	lui	a3,0x900
   10170:	00040713          	mv	a4,s0
  if (data == NULL || index == NULL) {
   10174:	00100793          	li	a5,1
  for (size_t i = 0; i < DATA_SIZE; ++i) {
   10178:	00168693          	addi	a3,a3,1 # 900001 <__BSS_END__+0x8e7449>
  if (data == NULL || index == NULL) {
   1017c:	0a050a63          	beqz	a0,10230 <main+0xf0>
    data[i] = (uint64_t)(i * 9U + 1U);
   10180:	00f73023          	sd	a5,0(a4)
  for (size_t i = 0; i < DATA_SIZE; ++i) {
   10184:	00978793          	addi	a5,a5,9
   10188:	00870713          	addi	a4,a4,8
   1018c:	fed79ae3          	bne	a5,a3,10180 <main+0x40>
   10190:	001005b7          	lui	a1,0x100
static uint32_t lcg_next(uint32_t x) { return x * 1103515245U + 12345U; }
   10194:	41c65837          	lui	a6,0x41c65
   10198:	00003537          	lui	a0,0x3
   1019c:	00b486b3          	add	a3,s1,a1
  for (size_t i = 0; i < DATA_SIZE; ++i) {
   101a0:	00048713          	mv	a4,s1
  }

  uint32_t state = 1U;
   101a4:	00100793          	li	a5,1
static uint32_t lcg_next(uint32_t x) { return x * 1103515245U + 12345U; }
   101a8:	e6d8081b          	addiw	a6,a6,-403
   101ac:	0395051b          	addiw	a0,a0,57
  for (size_t i = 0; i < INDEX_SIZE; ++i) {
    state = lcg_next(state);
    index[i] = state % DATA_SIZE;
   101b0:	fff58593          	addi	a1,a1,-1 # fffff <__BSS_END__+0xe7447>
static uint32_t lcg_next(uint32_t x) { return x * 1103515245U + 12345U; }
   101b4:	030787bb          	mulw	a5,a5,a6
  for (size_t i = 0; i < INDEX_SIZE; ++i) {
   101b8:	00470713          	addi	a4,a4,4
static uint32_t lcg_next(uint32_t x) { return x * 1103515245U + 12345U; }
   101bc:	00a787bb          	addw	a5,a5,a0
    index[i] = state % DATA_SIZE;
   101c0:	00f5f633          	and	a2,a1,a5
   101c4:	fec72e23          	sw	a2,-4(a4)
  for (size_t i = 0; i < INDEX_SIZE; ++i) {
   101c8:	fee696e3          	bne	a3,a4,101b4 <main+0x74>
   101cc:	08000613          	li	a2,128
  }

  uint64_t sum = 0;
   101d0:	00000593          	li	a1,0
  uint32_t state = 1U;
   101d4:	00048713          	mv	a4,s1
  for (size_t round = 0; round < ROUNDS; ++round) {
    for (size_t i = 0; i < INDEX_SIZE; ++i) {
      sum += data[index[i]];
   101d8:	00076783          	lwu	a5,0(a4)
    for (size_t i = 0; i < INDEX_SIZE; ++i) {
   101dc:	00470713          	addi	a4,a4,4
      sum += data[index[i]];
   101e0:	00379793          	slli	a5,a5,0x3
   101e4:	00f407b3          	add	a5,s0,a5
   101e8:	0007b783          	ld	a5,0(a5)
   101ec:	00f585b3          	add	a1,a1,a5
    for (size_t i = 0; i < INDEX_SIZE; ++i) {
   101f0:	fed714e3          	bne	a4,a3,101d8 <main+0x98>
  for (size_t round = 0; round < ROUNDS; ++round) {
   101f4:	fff60613          	addi	a2,a2,-1
   101f8:	fc061ee3          	bnez	a2,101d4 <main+0x94>
    }
  }

  printf("load_gather_sum=%llu\n", (unsigned long long)sum);
   101fc:	00016537          	lui	a0,0x16
   10200:	cf050513          	addi	a0,a0,-784 # 15cf0 <__clzdi2+0x54>
   10204:	782010ef          	jal	ra,11986 <printf>
  free(index);
   10208:	00048513          	mv	a0,s1
   1020c:	318000ef          	jal	ra,10524 <free>
  free(data);
   10210:	00040513          	mv	a0,s0
   10214:	310000ef          	jal	ra,10524 <free>
  return 0;
   10218:	00000513          	li	a0,0
}
   1021c:	01813083          	ld	ra,24(sp)
   10220:	01013403          	ld	s0,16(sp)
   10224:	00813483          	ld	s1,8(sp)
   10228:	02010113          	addi	sp,sp,32
   1022c:	00008067          	ret
    free(data);
   10230:	00040513          	mv	a0,s0
   10234:	2f0000ef          	jal	ra,10524 <free>
    free(index);
   10238:	00048513          	mv	a0,s1
   1023c:	2e8000ef          	jal	ra,10524 <free>
    return 1;
   10240:	00100513          	li	a0,1
   10244:	fd9ff06f          	j	1021c <main+0xdc>

0000000000010248 <_start>:
   10248:	00008197          	auipc	gp,0x8
   1024c:	5b818193          	addi	gp,gp,1464 # 18800 <__global_pointer$>
   10250:	850a                	mv	a0,sp
   10252:	00000593          	li	a1,0
   10256:	ff017113          	andi	sp,sp,-16
   1025a:	a009                	j	1025c <_start_c>

000000000001025c <_start_c>:
   1025c:	410c                	lw	a1,0(a0)
   1025e:	00850613          	addi	a2,a0,8
   10262:	4781                	li	a5,0
   10264:	00008717          	auipc	a4,0x8
   10268:	ef473703          	ld	a4,-268(a4) # 18158 <_GLOBAL_OFFSET_TABLE_+0x50>
   1026c:	00008697          	auipc	a3,0x8
   10270:	ebc6b683          	ld	a3,-324(a3) # 18128 <_GLOBAL_OFFSET_TABLE_+0x20>
   10274:	00008517          	auipc	a0,0x8
   10278:	ecc53503          	ld	a0,-308(a0) # 18140 <_GLOBAL_OFFSET_TABLE_+0x38>
   1027c:	ac2d                	j	104b6 <__libc_start_main>

000000000001027e <deregister_tm_clones>:
   1027e:	8f818793          	addi	a5,gp,-1800 # 180f8 <__TMC_END__>
   10282:	8f818713          	addi	a4,gp,-1800 # 180f8 <__TMC_END__>
   10286:	00f70863          	beq	a4,a5,10296 <deregister_tm_clones+0x18>
   1028a:	00000793          	li	a5,0
   1028e:	c781                	beqz	a5,10296 <deregister_tm_clones+0x18>
   10290:	8f818513          	addi	a0,gp,-1800 # 180f8 <__TMC_END__>
   10294:	8782                	jr	a5
   10296:	8082                	ret

0000000000010298 <register_tm_clones>:
   10298:	8f818793          	addi	a5,gp,-1800 # 180f8 <__TMC_END__>
   1029c:	8f818593          	addi	a1,gp,-1800 # 180f8 <__TMC_END__>
   102a0:	8d9d                	sub	a1,a1,a5
   102a2:	4035d793          	srai	a5,a1,0x3
   102a6:	91fd                	srli	a1,a1,0x3f
   102a8:	95be                	add	a1,a1,a5
   102aa:	8585                	srai	a1,a1,0x1
   102ac:	c599                	beqz	a1,102ba <register_tm_clones+0x22>
   102ae:	00000793          	li	a5,0
   102b2:	c781                	beqz	a5,102ba <register_tm_clones+0x22>
   102b4:	8f818513          	addi	a0,gp,-1800 # 180f8 <__TMC_END__>
   102b8:	8782                	jr	a5
   102ba:	8082                	ret

00000000000102bc <__do_global_dtors_aux>:
   102bc:	1141                	addi	sp,sp,-16
   102be:	e022                	sd	s0,0(sp)
   102c0:	9801c783          	lbu	a5,-1664(gp) # 18180 <completed.1>
   102c4:	e406                	sd	ra,8(sp)
   102c6:	e385                	bnez	a5,102e6 <__do_global_dtors_aux+0x2a>
   102c8:	fb7ff0ef          	jal	ra,1027e <deregister_tm_clones>
   102cc:	00000793          	li	a5,0
   102d0:	cb81                	beqz	a5,102e0 <__do_global_dtors_aux+0x24>
   102d2:	655d                	lui	a0,0x17
   102d4:	b2850513          	addi	a0,a0,-1240 # 16b28 <__FRAME_END__>
   102d8:	00000097          	auipc	ra,0x0
   102dc:	000000e7          	jalr	zero # 0 <exit-0x10120>
   102e0:	4785                	li	a5,1
   102e2:	98f18023          	sb	a5,-1664(gp) # 18180 <completed.1>
   102e6:	60a2                	ld	ra,8(sp)
   102e8:	6402                	ld	s0,0(sp)
   102ea:	0141                	addi	sp,sp,16
   102ec:	8082                	ret

00000000000102ee <frame_dummy>:
   102ee:	00000793          	li	a5,0
   102f2:	cf99                	beqz	a5,10310 <frame_dummy+0x22>
   102f4:	655d                	lui	a0,0x17
   102f6:	1141                	addi	sp,sp,-16
   102f8:	98818593          	addi	a1,gp,-1656 # 18188 <object.0>
   102fc:	b2850513          	addi	a0,a0,-1240 # 16b28 <__FRAME_END__>
   10300:	e406                	sd	ra,8(sp)
   10302:	00000097          	auipc	ra,0x0
   10306:	000000e7          	jalr	zero # 0 <exit-0x10120>
   1030a:	60a2                	ld	ra,8(sp)
   1030c:	0141                	addi	sp,sp,16
   1030e:	b769                	j	10298 <register_tm_clones>
   10310:	b761                	j	10298 <register_tm_clones>
	...

0000000000010314 <_init>:
   10314:	8082                	ret

0000000000010316 <__init_ssp>:
   10316:	8082                	ret

0000000000010318 <__init_libc>:
   10318:	7109                	addi	sp,sp,-384
   1031a:	f2ca                	sd	s2,352(sp)
   1031c:	03010913          	addi	s2,sp,48
   10320:	faa2                	sd	s0,368(sp)
   10322:	f6a6                	sd	s1,360(sp)
   10324:	842e                	mv	s0,a1
   10326:	84aa                	mv	s1,a0
   10328:	13000613          	li	a2,304
   1032c:	4581                	li	a1,0
   1032e:	854a                	mv	a0,s2
   10330:	fe86                	sd	ra,376(sp)
   10332:	006030ef          	jal	ra,13338 <memset>
   10336:	00008797          	auipc	a5,0x8
   1033a:	dea7b783          	ld	a5,-534(a5) # 18120 <_GLOBAL_OFFSET_TABLE_+0x18>
   1033e:	e384                	sd	s1,0(a5)
   10340:	4701                	li	a4,0
   10342:	00371793          	slli	a5,a4,0x3
   10346:	00f486b3          	add	a3,s1,a5
   1034a:	6294                	ld	a3,0(a3)
   1034c:	0705                	addi	a4,a4,1
   1034e:	faf5                	bnez	a3,10342 <__init_libc+0x2a>
   10350:	07a1                	addi	a5,a5,8
   10352:	00f48533          	add	a0,s1,a5
   10356:	9c818493          	addi	s1,gp,-1592 # 181c8 <__libc>
   1035a:	e488                	sd	a0,8(s1)
   1035c:	02500713          	li	a4,37
   10360:	611c                	ld	a5,0(a0)
   10362:	efd5                	bnez	a5,1041e <__init_libc+0x106>
   10364:	77ca                	ld	a5,176(sp)
   10366:	9cf1b023          	sd	a5,-1600(gp) # 181c0 <__hwcap>
   1036a:	77d2                	ld	a5,304(sp)
   1036c:	c399                	beqz	a5,10372 <__init_libc+0x5a>
   1036e:	9af1bc23          	sd	a5,-1608(gp) # 181b8 <__sysinfo>
   10372:	7786                	ld	a5,96(sp)
   10374:	f89c                	sd	a5,48(s1)
   10376:	e801                	bnez	s0,10386 <__init_libc+0x6e>
   10378:	77b2                	ld	a5,296(sp)
   1037a:	00006417          	auipc	s0,0x6
   1037e:	98e40413          	addi	s0,s0,-1650 # 15d08 <__clzdi2+0x6c>
   10382:	c391                	beqz	a5,10386 <__init_libc+0x6e>
   10384:	843e                	mv	s0,a5
   10386:	00008797          	auipc	a5,0x8
   1038a:	dea7b783          	ld	a5,-534(a5) # 18170 <_GLOBAL_OFFSET_TABLE_+0x68>
   1038e:	00008717          	auipc	a4,0x8
   10392:	da273703          	ld	a4,-606(a4) # 18130 <_GLOBAL_OFFSET_TABLE_+0x28>
   10396:	e380                	sd	s0,0(a5)
   10398:	e300                	sd	s0,0(a4)
   1039a:	02f00693          	li	a3,47
   1039e:	0405                	addi	s0,s0,1
   103a0:	fff44783          	lbu	a5,-1(s0)
   103a4:	ebc1                	bnez	a5,10434 <__init_libc+0x11c>
   103a6:	854a                	mv	a0,s2
   103a8:	298030ef          	jal	ra,13640 <__init_tls>
   103ac:	756e                	ld	a0,248(sp)
   103ae:	f69ff0ef          	jal	ra,10316 <__init_ssp>
   103b2:	672a                	ld	a4,136(sp)
   103b4:	67ca                	ld	a5,144(sp)
   103b6:	00f71863          	bne	a4,a5,103c6 <__init_libc+0xae>
   103ba:	676a                	ld	a4,152(sp)
   103bc:	778a                	ld	a5,160(sp)
   103be:	00f71463          	bne	a4,a5,103c6 <__init_libc+0xae>
   103c2:	77ae                	ld	a5,232(sp)
   103c4:	c3d9                	beqz	a5,1044a <__init_libc+0x132>
   103c6:	f002                	sd	zero,32(sp)
   103c8:	4785                	li	a5,1
   103ca:	f402                	sd	zero,40(sp)
   103cc:	d03e                	sw	a5,32(sp)
   103ce:	4789                	li	a5,2
   103d0:	d43e                	sw	a5,40(sp)
   103d2:	083c                	addi	a5,sp,24
   103d4:	ec02                	sd	zero,24(sp)
   103d6:	e402                	sd	zero,8(sp)
   103d8:	e802                	sd	zero,16(sp)
   103da:	04900893          	li	a7,73
   103de:	853e                	mv	a0,a5
   103e0:	458d                	li	a1,3
   103e2:	0030                	addi	a2,sp,8
   103e4:	4681                	li	a3,0
   103e6:	4721                	li	a4,8
   103e8:	00000073          	ecall
   103ec:	2501                	sext.w	a0,a0
   103ee:	02054563          	bltz	a0,10418 <__init_libc+0x100>
   103f2:	6621                	lui	a2,0x8
   103f4:	00006597          	auipc	a1,0x6
   103f8:	91c58593          	addi	a1,a1,-1764 # 15d10 <__clzdi2+0x74>
   103fc:	0609                	addi	a2,a2,2
   103fe:	0067d703          	lhu	a4,6(a5)
   10402:	02077713          	andi	a4,a4,32
   10406:	cf05                	beqz	a4,1043e <__init_libc+0x126>
   10408:	03800893          	li	a7,56
   1040c:	f9c00513          	li	a0,-100
   10410:	00000073          	ecall
   10414:	02055563          	bgez	a0,1043e <__init_libc+0x126>
   10418:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   1041c:	9002                	ebreak
   1041e:	00f76963          	bltu	a4,a5,10430 <__init_libc+0x118>
   10422:	6514                	ld	a3,8(a0)
   10424:	078e                	slli	a5,a5,0x3
   10426:	16078793          	addi	a5,a5,352
   1042a:	978a                	add	a5,a5,sp
   1042c:	ecd7b823          	sd	a3,-304(a5)
   10430:	0541                	addi	a0,a0,16
   10432:	b73d                	j	10360 <__init_libc+0x48>
   10434:	00d79363          	bne	a5,a3,1043a <__init_libc+0x122>
   10438:	e300                	sd	s0,0(a4)
   1043a:	0405                	addi	s0,s0,1
   1043c:	b795                	j	103a0 <__init_libc+0x88>
   1043e:	07a1                	addi	a5,a5,8
   10440:	faf91fe3          	bne	s2,a5,103fe <__init_libc+0xe6>
   10444:	4785                	li	a5,1
   10446:	00f48123          	sb	a5,2(s1)
   1044a:	70f6                	ld	ra,376(sp)
   1044c:	7456                	ld	s0,368(sp)
   1044e:	74b6                	ld	s1,360(sp)
   10450:	7916                	ld	s2,352(sp)
   10452:	6119                	addi	sp,sp,384
   10454:	8082                	ret

0000000000010456 <__libc_start_init>:
   10456:	1101                	addi	sp,sp,-32
   10458:	00008317          	auipc	t1,0x8
   1045c:	cd033303          	ld	t1,-816(t1) # 18128 <_GLOBAL_OFFSET_TABLE_+0x20>
   10460:	e822                	sd	s0,16(sp)
   10462:	e426                	sd	s1,8(sp)
   10464:	ec06                	sd	ra,24(sp)
   10466:	00008417          	auipc	s0,0x8
   1046a:	d0243403          	ld	s0,-766(s0) # 18168 <_GLOBAL_OFFSET_TABLE_+0x60>
   1046e:	9302                	jalr	t1
   10470:	00008497          	auipc	s1,0x8
   10474:	ce04b483          	ld	s1,-800(s1) # 18150 <_GLOBAL_OFFSET_TABLE_+0x48>
   10478:	00946763          	bltu	s0,s1,10486 <__libc_start_init+0x30>
   1047c:	60e2                	ld	ra,24(sp)
   1047e:	6442                	ld	s0,16(sp)
   10480:	64a2                	ld	s1,8(sp)
   10482:	6105                	addi	sp,sp,32
   10484:	8082                	ret
   10486:	601c                	ld	a5,0(s0)
   10488:	0421                	addi	s0,s0,8
   1048a:	9782                	jalr	a5
   1048c:	b7f5                	j	10478 <__libc_start_init+0x22>

000000000001048e <libc_start_main_stage2>:
   1048e:	7179                	addi	sp,sp,-48
   10490:	f022                	sd	s0,32(sp)
   10492:	00158413          	addi	s0,a1,1
   10496:	040e                	slli	s0,s0,0x3
   10498:	f406                	sd	ra,40(sp)
   1049a:	ec26                	sd	s1,24(sp)
   1049c:	e84a                	sd	s2,16(sp)
   1049e:	84ae                	mv	s1,a1
   104a0:	892a                	mv	s2,a0
   104a2:	9432                	add	s0,s0,a2
   104a4:	e432                	sd	a2,8(sp)
   104a6:	fb1ff0ef          	jal	ra,10456 <__libc_start_init>
   104aa:	65a2                	ld	a1,8(sp)
   104ac:	8622                	mv	a2,s0
   104ae:	8526                	mv	a0,s1
   104b0:	9902                	jalr	s2
   104b2:	c6fff0ef          	jal	ra,10120 <exit>

00000000000104b6 <__libc_start_main>:
   104b6:	7179                	addi	sp,sp,-48
   104b8:	f022                	sd	s0,32(sp)
   104ba:	ec26                	sd	s1,24(sp)
   104bc:	842e                	mv	s0,a1
   104be:	84aa                	mv	s1,a0
   104c0:	00158513          	addi	a0,a1,1
   104c4:	620c                	ld	a1,0(a2)
   104c6:	050e                	slli	a0,a0,0x3
   104c8:	9532                	add	a0,a0,a2
   104ca:	f406                	sd	ra,40(sp)
   104cc:	e432                	sd	a2,8(sp)
   104ce:	e4bff0ef          	jal	ra,10318 <__init_libc>
   104d2:	00000797          	auipc	a5,0x0
   104d6:	fbc78793          	addi	a5,a5,-68 # 1048e <libc_start_main_stage2>
   104da:	85a2                	mv	a1,s0
   104dc:	7402                	ld	s0,32(sp)
   104de:	6622                	ld	a2,8(sp)
   104e0:	70a2                	ld	ra,40(sp)
   104e2:	8526                	mv	a0,s1
   104e4:	64e2                	ld	s1,24(sp)
   104e6:	6145                	addi	sp,sp,48
   104e8:	8782                	jr	a5

00000000000104ea <__funcs_on_exit>:
   104ea:	8082                	ret

00000000000104ec <__libc_exit_fini>:
   104ec:	1101                	addi	sp,sp,-32
   104ee:	e822                	sd	s0,16(sp)
   104f0:	e426                	sd	s1,8(sp)
   104f2:	ec06                	sd	ra,24(sp)
   104f4:	00008417          	auipc	s0,0x8
   104f8:	c2443403          	ld	s0,-988(s0) # 18118 <_GLOBAL_OFFSET_TABLE_+0x10>
   104fc:	00008497          	auipc	s1,0x8
   10500:	c3c4b483          	ld	s1,-964(s1) # 18138 <_GLOBAL_OFFSET_TABLE_+0x30>
   10504:	0084eb63          	bltu	s1,s0,1051a <__libc_exit_fini+0x2e>
   10508:	6442                	ld	s0,16(sp)
   1050a:	60e2                	ld	ra,24(sp)
   1050c:	64a2                	ld	s1,8(sp)
   1050e:	00008317          	auipc	t1,0x8
   10512:	c4a33303          	ld	t1,-950(t1) # 18158 <_GLOBAL_OFFSET_TABLE_+0x50>
   10516:	6105                	addi	sp,sp,32
   10518:	8302                	jr	t1
   1051a:	ff843783          	ld	a5,-8(s0)
   1051e:	1461                	addi	s0,s0,-8
   10520:	9782                	jalr	a5
   10522:	b7cd                	j	10504 <__libc_exit_fini+0x18>

0000000000010524 <free>:
   10524:	a521                	j	10b2c <__libc_free>

0000000000010526 <__simple_malloc>:
   10526:	715d                	addi	sp,sp,-80
   10528:	e486                	sd	ra,72(sp)
   1052a:	e0a2                	sd	s0,64(sp)
   1052c:	fc26                	sd	s1,56(sp)
   1052e:	f84a                	sd	s2,48(sp)
   10530:	f44e                	sd	s3,40(sp)
   10532:	1e054063          	bltz	a0,10712 <__simple_malloc+0x1ec>
   10536:	842a                	mv	s0,a0
   10538:	c961                	beqz	a0,10608 <__simple_malloc+0xe2>
   1053a:	4785                	li	a5,1
   1053c:	20a7f763          	bgeu	a5,a0,1074a <__simple_malloc+0x224>
   10540:	4789                	li	a5,2
   10542:	20a7f663          	bgeu	a5,a0,1074e <__simple_malloc+0x228>
   10546:	4791                	li	a5,4
   10548:	20a7f663          	bgeu	a5,a0,10754 <__simple_malloc+0x22e>
   1054c:	47a1                	li	a5,8
   1054e:	20a7f663          	bgeu	a5,a0,1075a <__simple_malloc+0x234>
   10552:	47c1                	li	a5,16
   10554:	44bd                	li	s1,15
   10556:	20a7f563          	bgeu	a5,a0,10760 <__simple_malloc+0x23a>
   1055a:	a5818513          	addi	a0,gp,-1448 # 18258 <lock>
   1055e:	6d9020ef          	jal	ra,13436 <__lock>
   10562:	a4818913          	addi	s2,gp,-1464 # 18248 <cur.0>
   10566:	00093703          	ld	a4,0(s2)
   1056a:	a5018993          	addi	s3,gp,-1456 # 18250 <end.1>
   1056e:	0009b803          	ld	a6,0(s3)
   10572:	40e007b3          	neg	a5,a4
   10576:	8fe5                	and	a5,a5,s1
   10578:	97ba                	add	a5,a5,a4
   1057a:	00f93023          	sd	a5,0(s2)
   1057e:	40f80733          	sub	a4,a6,a5
   10582:	12877b63          	bgeu	a4,s0,106b8 <__simple_malloc+0x192>
   10586:	9c818313          	addi	t1,gp,-1592 # 181c8 <__libc>
   1058a:	03033683          	ld	a3,48(t1)
   1058e:	fff68593          	addi	a1,a3,-1
   10592:	40d00e33          	neg	t3,a3
   10596:	cbbd                	beqz	a5,1060c <__simple_malloc+0xe6>
   10598:	a4018e93          	addi	t4,gp,-1472 # 18240 <brk.2>
   1059c:	000eb603          	ld	a2,0(t4)
   105a0:	1cc80363          	beq	a6,a2,10766 <__simple_malloc+0x240>
   105a4:	95a2                	add	a1,a1,s0
   105a6:	01c5f5b3          	and	a1,a1,t3
   105aa:	40858733          	sub	a4,a1,s0
   105ae:	0035d793          	srli	a5,a1,0x3
   105b2:	02e7f363          	bgeu	a5,a4,105d8 <__simple_malloc+0xb2>
   105b6:	a5c18613          	addi	a2,gp,-1444 # 1825c <mmap_step.3>
   105ba:	4218                	lw	a4,0(a2)
   105bc:	0009b783          	ld	a5,0(s3)
   105c0:	00093803          	ld	a6,0(s2)
   105c4:	0017551b          	srliw	a0,a4,0x1
   105c8:	00a696b3          	sll	a3,a3,a0
   105cc:	40868533          	sub	a0,a3,s0
   105d0:	410787b3          	sub	a5,a5,a6
   105d4:	10a7e263          	bltu	a5,a0,106d8 <__simple_malloc+0x1b2>
   105d8:	4781                	li	a5,0
   105da:	577d                	li	a4,-1
   105dc:	02200693          	li	a3,34
   105e0:	460d                	li	a2,3
   105e2:	4501                	li	a0,0
   105e4:	2ce010ef          	jal	ra,118b2 <__mmap>
   105e8:	57fd                	li	a5,-1
   105ea:	84aa                	mv	s1,a0
   105ec:	14f50063          	beq	a0,a5,1072c <__simple_malloc+0x206>
   105f0:	a5818513          	addi	a0,gp,-1448 # 18258 <lock>
   105f4:	70d020ef          	jal	ra,13500 <__unlock>
   105f8:	60a6                	ld	ra,72(sp)
   105fa:	6406                	ld	s0,64(sp)
   105fc:	7942                	ld	s2,48(sp)
   105fe:	79a2                	ld	s3,40(sp)
   10600:	8526                	mv	a0,s1
   10602:	74e2                	ld	s1,56(sp)
   10604:	6161                	addi	sp,sp,80
   10606:	8082                	ret
   10608:	4405                	li	s0,1
   1060a:	bf05                	j	1053a <__simple_malloc+0x14>
   1060c:	0d600893          	li	a7,214
   10610:	4501                	li	a0,0
   10612:	00000073          	ecall
   10616:	03033683          	ld	a3,48(t1)
   1061a:	40a00633          	neg	a2,a0
   1061e:	a4018e93          	addi	t4,gp,-1472 # 18240 <brk.2>
   10622:	fff68893          	addi	a7,a3,-1
   10626:	01167633          	and	a2,a2,a7
   1062a:	962a                	add	a2,a2,a0
   1062c:	00ceb023          	sd	a2,0(t4)
   10630:	00c9b023          	sd	a2,0(s3)
   10634:	00c93023          	sd	a2,0(s2)
   10638:	41058733          	sub	a4,a1,a6
   1063c:	9722                	add	a4,a4,s0
   1063e:	973e                	add	a4,a4,a5
   10640:	01c77733          	and	a4,a4,t3
   10644:	fff64793          	not	a5,a2
   10648:	0cf77163          	bgeu	a4,a5,1070a <__simple_malloc+0x1e4>
   1064c:	00833683          	ld	a3,8(t1)
   10650:	008005b7          	lui	a1,0x800
   10654:	00c70533          	add	a0,a4,a2
   10658:	87b6                	mv	a5,a3
   1065a:	0cb6ef63          	bltu	a3,a1,10738 <__simple_malloc+0x212>
   1065e:	ff8005b7          	lui	a1,0xff800
   10662:	97ae                	add	a5,a5,a1
   10664:	00a7f463          	bgeu	a5,a0,1066c <__simple_malloc+0x146>
   10668:	02d66863          	bltu	a2,a3,10698 <__simple_malloc+0x172>
   1066c:	0834                	addi	a3,sp,24
   1066e:	008005b7          	lui	a1,0x800
   10672:	87b6                	mv	a5,a3
   10674:	0cb6e563          	bltu	a3,a1,1073e <__simple_malloc+0x218>
   10678:	ff8005b7          	lui	a1,0xff800
   1067c:	97ae                	add	a5,a5,a1
   1067e:	00a7f463          	bgeu	a5,a0,10686 <__simple_malloc+0x160>
   10682:	00d66b63          	bltu	a2,a3,10698 <__simple_malloc+0x172>
   10686:	0d600893          	li	a7,214
   1068a:	00000073          	ecall
   1068e:	000eb783          	ld	a5,0(t4)
   10692:	97ba                	add	a5,a5,a4
   10694:	00f50963          	beq	a0,a5,106a6 <__simple_malloc+0x180>
   10698:	03033683          	ld	a3,48(t1)
   1069c:	fff68593          	addi	a1,a3,-1
   106a0:	40d00e33          	neg	t3,a3
   106a4:	b701                	j	105a4 <__simple_malloc+0x7e>
   106a6:	0009b683          	ld	a3,0(s3)
   106aa:	00093783          	ld	a5,0(s2)
   106ae:	9736                	add	a4,a4,a3
   106b0:	00e9b023          	sd	a4,0(s3)
   106b4:	00eeb023          	sd	a4,0(t4)
   106b8:	84be                	mv	s1,a5
   106ba:	97a2                	add	a5,a5,s0
   106bc:	a5818513          	addi	a0,gp,-1448 # 18258 <lock>
   106c0:	00f93023          	sd	a5,0(s2)
   106c4:	63d020ef          	jal	ra,13500 <__unlock>
   106c8:	60a6                	ld	ra,72(sp)
   106ca:	6406                	ld	s0,64(sp)
   106cc:	7942                	ld	s2,48(sp)
   106ce:	79a2                	ld	s3,40(sp)
   106d0:	8526                	mv	a0,s1
   106d2:	74e2                	ld	s1,56(sp)
   106d4:	6161                	addi	sp,sp,80
   106d6:	8082                	ret
   106d8:	00d5f663          	bgeu	a1,a3,106e4 <__simple_malloc+0x1be>
   106dc:	47ad                	li	a5,11
   106de:	85b6                	mv	a1,a3
   106e0:	06e7f263          	bgeu	a5,a4,10744 <__simple_malloc+0x21e>
   106e4:	4781                	li	a5,0
   106e6:	577d                	li	a4,-1
   106e8:	02200693          	li	a3,34
   106ec:	460d                	li	a2,3
   106ee:	4501                	li	a0,0
   106f0:	e42e                	sd	a1,8(sp)
   106f2:	1c0010ef          	jal	ra,118b2 <__mmap>
   106f6:	57fd                	li	a5,-1
   106f8:	65a2                	ld	a1,8(sp)
   106fa:	84aa                	mv	s1,a0
   106fc:	02f50863          	beq	a0,a5,1072c <__simple_malloc+0x206>
   10700:	95a6                	add	a1,a1,s1
   10702:	87a6                	mv	a5,s1
   10704:	00b9b023          	sd	a1,0(s3)
   10708:	bf4d                	j	106ba <__simple_malloc+0x194>
   1070a:	40d00e33          	neg	t3,a3
   1070e:	85c6                	mv	a1,a7
   10710:	bd51                	j	105a4 <__simple_malloc+0x7e>
   10712:	052030ef          	jal	ra,13764 <__errno_location>
   10716:	60a6                	ld	ra,72(sp)
   10718:	6406                	ld	s0,64(sp)
   1071a:	47b1                	li	a5,12
   1071c:	c11c                	sw	a5,0(a0)
   1071e:	4481                	li	s1,0
   10720:	7942                	ld	s2,48(sp)
   10722:	79a2                	ld	s3,40(sp)
   10724:	8526                	mv	a0,s1
   10726:	74e2                	ld	s1,56(sp)
   10728:	6161                	addi	sp,sp,80
   1072a:	8082                	ret
   1072c:	a5818513          	addi	a0,gp,-1448 # 18258 <lock>
   10730:	5d1020ef          	jal	ra,13500 <__unlock>
   10734:	4481                	li	s1,0
   10736:	b5c9                	j	105f8 <__simple_malloc+0xd2>
   10738:	008007b7          	lui	a5,0x800
   1073c:	b70d                	j	1065e <__simple_malloc+0x138>
   1073e:	008007b7          	lui	a5,0x800
   10742:	bf1d                	j	10678 <__simple_malloc+0x152>
   10744:	2705                	addiw	a4,a4,1
   10746:	c218                	sw	a4,0(a2)
   10748:	bf71                	j	106e4 <__simple_malloc+0x1be>
   1074a:	4481                	li	s1,0
   1074c:	b539                	j	1055a <__simple_malloc+0x34>
   1074e:	4489                	li	s1,2
   10750:	14fd                	addi	s1,s1,-1
   10752:	b521                	j	1055a <__simple_malloc+0x34>
   10754:	4491                	li	s1,4
   10756:	14fd                	addi	s1,s1,-1
   10758:	b509                	j	1055a <__simple_malloc+0x34>
   1075a:	44a1                	li	s1,8
   1075c:	14fd                	addi	s1,s1,-1
   1075e:	bbf5                	j	1055a <__simple_malloc+0x34>
   10760:	44c1                	li	s1,16
   10762:	14fd                	addi	s1,s1,-1
   10764:	bbdd                	j	1055a <__simple_malloc+0x34>
   10766:	88ae                	mv	a7,a1
   10768:	bdc1                	j	10638 <__simple_malloc+0x112>

000000000001076a <__libc_malloc>:
   1076a:	65b0006f          	j	115c4 <__libc_malloc_impl>

000000000001076e <malloc>:
   1076e:	6570006f          	j	115c4 <__libc_malloc_impl>

0000000000010772 <queue>:
   10772:	659c                	ld	a5,8(a1)
   10774:	c781                	beqz	a5,1077c <queue+0xa>
   10776:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   1077a:	9002                	ebreak
   1077c:	619c                	ld	a5,0(a1)
   1077e:	ffe5                	bnez	a5,10776 <queue+0x4>
   10780:	611c                	ld	a5,0(a0)
   10782:	cb81                	beqz	a5,10792 <queue+0x20>
   10784:	e59c                	sd	a5,8(a1)
   10786:	639c                	ld	a5,0(a5)
   10788:	e19c                	sd	a5,0(a1)
   1078a:	e78c                	sd	a1,8(a5)
   1078c:	659c                	ld	a5,8(a1)
   1078e:	e38c                	sd	a1,0(a5)
   10790:	8082                	ret
   10792:	e58c                	sd	a1,8(a1)
   10794:	e18c                	sd	a1,0(a1)
   10796:	e10c                	sd	a1,0(a0)
   10798:	8082                	ret

000000000001079a <get_meta>:
   1079a:	00f57793          	andi	a5,a0,15
   1079e:	c781                	beqz	a5,107a6 <get_meta+0xc>
   107a0:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   107a4:	9002                	ebreak
   107a6:	ffd54683          	lbu	a3,-3(a0)
   107aa:	ffc54783          	lbu	a5,-4(a0)
   107ae:	ffe55703          	lhu	a4,-2(a0)
   107b2:	01f6f593          	andi	a1,a3,31
   107b6:	8afd                	andi	a3,a3,31
   107b8:	c799                	beqz	a5,107c6 <get_meta+0x2c>
   107ba:	f37d                	bnez	a4,107a0 <get_meta+0x6>
   107bc:	ff852703          	lw	a4,-8(a0)
   107c0:	67c1                	lui	a5,0x10
   107c2:	fcf74fe3          	blt	a4,a5,107a0 <get_meta+0x6>
   107c6:	0047179b          	slliw	a5,a4,0x4
   107ca:	8d1d                	sub	a0,a0,a5
   107cc:	ff050793          	addi	a5,a0,-16
   107d0:	6388                	ld	a0,0(a5)
   107d2:	6910                	ld	a2,16(a0)
   107d4:	fcf616e3          	bne	a2,a5,107a0 <get_meta+0x6>
   107d8:	711c                	ld	a5,32(a0)
   107da:	01f7f613          	andi	a2,a5,31
   107de:	fcd641e3          	blt	a2,a3,107a0 <get_meta+0x6>
   107e2:	4d10                	lw	a2,24(a0)
   107e4:	00d6563b          	srlw	a2,a2,a3
   107e8:	8a05                	andi	a2,a2,1
   107ea:	fa5d                	bnez	a2,107a0 <get_meta+0x6>
   107ec:	4d50                	lw	a2,28(a0)
   107ee:	00d656bb          	srlw	a3,a2,a3
   107f2:	8a85                	andi	a3,a3,1
   107f4:	f6d5                	bnez	a3,107a0 <get_meta+0x6>
   107f6:	76fd                	lui	a3,0xfffff
   107f8:	8ee9                	and	a3,a3,a0
   107fa:	6290                	ld	a2,0(a3)
   107fc:	00008697          	auipc	a3,0x8
   10800:	a646b683          	ld	a3,-1436(a3) # 18260 <__malloc_context>
   10804:	f8d61ee3          	bne	a2,a3,107a0 <get_meta+0x6>
   10808:	0067d693          	srli	a3,a5,0x6
   1080c:	03f6f693          	andi	a3,a3,63
   10810:	02f00613          	li	a2,47
   10814:	02d66a63          	bltu	a2,a3,10848 <get_meta+0xae>
   10818:	0686                	slli	a3,a3,0x1
   1081a:	00005617          	auipc	a2,0x5
   1081e:	50660613          	addi	a2,a2,1286 # 15d20 <__malloc_size_classes>
   10822:	96b2                	add	a3,a3,a2
   10824:	0006d683          	lhu	a3,0(a3)
   10828:	02b685bb          	mulw	a1,a3,a1
   1082c:	f6b74ae3          	blt	a4,a1,107a0 <get_meta+0x6>
   10830:	9ead                	addw	a3,a3,a1
   10832:	f6d757e3          	bge	a4,a3,107a0 <get_meta+0x6>
   10836:	76fd                	lui	a3,0xfffff
   10838:	8efd                	and	a3,a3,a5
   1083a:	c691                	beqz	a3,10846 <get_meta+0xac>
   1083c:	83b1                	srli	a5,a5,0xc
   1083e:	07a2                	slli	a5,a5,0x8
   10840:	17fd                	addi	a5,a5,-1
   10842:	f4e7efe3          	bltu	a5,a4,107a0 <get_meta+0x6>
   10846:	8082                	ret
   10848:	6685                	lui	a3,0x1
   1084a:	fc068693          	addi	a3,a3,-64 # fc0 <exit-0xf160>
   1084e:	00d7f633          	and	a2,a5,a3
   10852:	f4d617e3          	bne	a2,a3,107a0 <get_meta+0x6>
   10856:	b7c5                	j	10836 <get_meta+0x9c>

0000000000010858 <get_stride>:
   10858:	7108                	ld	a0,32(a0)
   1085a:	01f57793          	andi	a5,a0,31
   1085e:	eb81                	bnez	a5,1086e <get_stride+0x16>
   10860:	77fd                	lui	a5,0xfffff
   10862:	8fe9                	and	a5,a5,a0
   10864:	c789                	beqz	a5,1086e <get_stride+0x16>
   10866:	8131                	srli	a0,a0,0xc
   10868:	0532                	slli	a0,a0,0xc
   1086a:	1541                	addi	a0,a0,-16
   1086c:	8082                	ret
   1086e:	8115                	srli	a0,a0,0x5
   10870:	07e57513          	andi	a0,a0,126
   10874:	00005797          	auipc	a5,0x5
   10878:	4ac78793          	addi	a5,a5,1196 # 15d20 <__malloc_size_classes>
   1087c:	97aa                	add	a5,a5,a0
   1087e:	0007d503          	lhu	a0,0(a5)
   10882:	0045151b          	slliw	a0,a0,0x4
   10886:	8082                	ret

0000000000010888 <nontrivial_free>:
   10888:	7159                	addi	sp,sp,-112
   1088a:	fc56                	sd	s5,56(sp)
   1088c:	01c52a83          	lw	s5,28(a0)
   10890:	4d1c                	lw	a5,24(a0)
   10892:	e8ca                	sd	s2,80(sp)
   10894:	02053903          	ld	s2,32(a0)
   10898:	00faeab3          	or	s5,s5,a5
   1089c:	e4ce                	sd	s3,72(sp)
   1089e:	4789                	li	a5,2
   108a0:	4985                	li	s3,1
   108a2:	eca6                	sd	s1,88(sp)
   108a4:	00b999bb          	sllw	s3,s3,a1
   108a8:	00695493          	srli	s1,s2,0x6
   108ac:	012797bb          	sllw	a5,a5,s2
   108b0:	f0a2                	sd	s0,96(sp)
   108b2:	f45e                	sd	s7,40(sp)
   108b4:	f486                	sd	ra,104(sp)
   108b6:	03f4fb93          	andi	s7,s1,63
   108ba:	e0d2                	sd	s4,64(sp)
   108bc:	f85a                	sd	s6,48(sp)
   108be:	0159873b          	addw	a4,s3,s5
   108c2:	37fd                	addiw	a5,a5,-1
   108c4:	842a                	mv	s0,a0
   108c6:	84de                	mv	s1,s7
   108c8:	20f71363          	bne	a4,a5,10ace <nontrivial_free+0x246>
   108cc:	02097793          	andi	a5,s2,32
   108d0:	1e078f63          	beqz	a5,10ace <nontrivial_free+0x246>
   108d4:	02f00793          	li	a5,47
   108d8:	00853a03          	ld	s4,8(a0)
   108dc:	1b77cc63          	blt	a5,s7,10a94 <nontrivial_free+0x20c>
   108e0:	f79ff0ef          	jal	ra,10858 <get_stride>
   108e4:	001b9713          	slli	a4,s7,0x1
   108e8:	00005797          	auipc	a5,0x5
   108ec:	43878793          	addi	a5,a5,1080 # 15d20 <__malloc_size_classes>
   108f0:	97ba                	add	a5,a5,a4
   108f2:	0007d783          	lhu	a5,0(a5)
   108f6:	0047979b          	slliw	a5,a5,0x4
   108fa:	18f56d63          	bltu	a0,a5,10a94 <nontrivial_free+0x20c>
   108fe:	77fd                	lui	a5,0xfffff
   10900:	01f97b13          	andi	s6,s2,31
   10904:	00f97933          	and	s2,s2,a5
   10908:	18090663          	beqz	s2,10a94 <nontrivial_free+0x20c>
   1090c:	19441463          	bne	s0,s4,10a94 <nontrivial_free+0x20c>
   10910:	3be5                	addiw	s7,s7,-7
   10912:	47fd                	li	a5,31
   10914:	0377ee63          	bltu	a5,s7,10950 <nontrivial_free+0xc8>
   10918:	00008717          	auipc	a4,0x8
   1091c:	94870713          	addi	a4,a4,-1720 # 18260 <__malloc_context>
   10920:	ff94879b          	addiw	a5,s1,-7
   10924:	97ba                	add	a5,a5,a4
   10926:	3707c683          	lbu	a3,880(a5) # fffffffffffff370 <__BSS_END__+0xfffffffffffe67b8>
   1092a:	06300793          	li	a5,99
   1092e:	02d7f163          	bgeu	a5,a3,10950 <nontrivial_free+0xc8>
   10932:	03a48693          	addi	a3,s1,58
   10936:	068e                	slli	a3,a3,0x3
   10938:	9736                	add	a4,a4,a3
   1093a:	001b079b          	addiw	a5,s6,1
   1093e:	46a5                	li	a3,9
   10940:	02d786b3          	mul	a3,a5,a3
   10944:	6318                	ld	a4,0(a4)
   10946:	1ed76063          	bltu	a4,a3,10b26 <nontrivial_free+0x29e>
   1094a:	474d                	li	a4,19
   1094c:	1cf74d63          	blt	a4,a5,10b26 <nontrivial_free+0x29e>
   10950:	04a9                	addi	s1,s1,10
   10952:	00008717          	auipc	a4,0x8
   10956:	90e70713          	addi	a4,a4,-1778 # 18260 <__malloc_context>
   1095a:	00349793          	slli	a5,s1,0x3
   1095e:	97ba                	add	a5,a5,a4
   10960:	6390                	ld	a2,0(a5)
   10962:	15440263          	beq	s0,s4,10aa6 <nontrivial_free+0x21e>
   10966:	6014                	ld	a3,0(s0)
   10968:	0146b423          	sd	s4,8(a3)
   1096c:	00da3023          	sd	a3,0(s4)
   10970:	6394                	ld	a3,0(a5)
   10972:	00d41463          	bne	s0,a3,1097a <nontrivial_free+0xf2>
   10976:	0147b023          	sd	s4,0(a5)
   1097a:	00043423          	sd	zero,8(s0)
   1097e:	00043023          	sd	zero,0(s0)
   10982:	04861a63          	bne	a2,s0,109d6 <nontrivial_free+0x14e>
   10986:	048e                	slli	s1,s1,0x3
   10988:	9726                	add	a4,a4,s1
   1098a:	6318                	ld	a4,0(a4)
   1098c:	c729                	beqz	a4,109d6 <nontrivial_free+0x14e>
   1098e:	4f1c                	lw	a5,24(a4)
   10990:	10079863          	bnez	a5,10aa0 <nontrivial_free+0x218>
   10994:	6b1c                	ld	a5,16(a4)
   10996:	01c70813          	addi	a6,a4,28
   1099a:	6794                	ld	a3,8(a5)
   1099c:	4789                	li	a5,2
   1099e:	00d797bb          	sllw	a5,a5,a3
   109a2:	fff7861b          	addiw	a2,a5,-1
   109a6:	40f006bb          	negw	a3,a5
   109aa:	4f5c                	lw	a5,28(a4)
   109ac:	0007851b          	sext.w	a0,a5
   109b0:	88be                	mv	a7,a5
   109b2:	8ff5                	and	a5,a5,a3
   109b4:	2781                	sext.w	a5,a5
   109b6:	160825af          	lr.w.aqrl	a1,(a6)
   109ba:	00a59663          	bne	a1,a0,109c6 <nontrivial_free+0x13e>
   109be:	1ef8232f          	sc.w.aqrl	t1,a5,(a6)
   109c2:	fe031ae3          	bnez	t1,109b6 <nontrivial_free+0x12e>
   109c6:	0005879b          	sext.w	a5,a1
   109ca:	fef510e3          	bne	a0,a5,109aa <nontrivial_free+0x122>
   109ce:	011677b3          	and	a5,a2,a7
   109d2:	2781                	sext.w	a5,a5
   109d4:	cf1c                	sw	a5,24(a4)
   109d6:	7014                	ld	a3,32(s0)
   109d8:	02f00793          	li	a5,47
   109dc:	0066d713          	srli	a4,a3,0x6
   109e0:	03f77613          	andi	a2,a4,63
   109e4:	8732                	mv	a4,a2
   109e6:	02c7c063          	blt	a5,a2,10a06 <nontrivial_free+0x17e>
   109ea:	03a60593          	addi	a1,a2,58
   109ee:	058e                	slli	a1,a1,0x3
   109f0:	00008797          	auipc	a5,0x8
   109f4:	87078793          	addi	a5,a5,-1936 # 18260 <__malloc_context>
   109f8:	97ae                	add	a5,a5,a1
   109fa:	638c                	ld	a1,0(a5)
   109fc:	01f6f513          	andi	a0,a3,31
   10a00:	2505                	addiw	a0,a0,1
   10a02:	8d89                	sub	a1,a1,a0
   10a04:	e38c                	sd	a1,0(a5)
   10a06:	77fd                	lui	a5,0xfffff
   10a08:	8ff5                	and	a5,a5,a3
   10a0a:	01043903          	ld	s2,16(s0)
   10a0e:	c3dd                	beqz	a5,10ab4 <nontrivial_free+0x22c>
   10a10:	00008697          	auipc	a3,0x8
   10a14:	85068693          	addi	a3,a3,-1968 # 18260 <__malloc_context>
   10a18:	3906c783          	lbu	a5,912(a3)
   10a1c:	0ff00593          	li	a1,255
   10a20:	08b79663          	bne	a5,a1,10aac <nontrivial_free+0x224>
   10a24:	87b6                	mv	a5,a3
   10a26:	00008597          	auipc	a1,0x8
   10a2a:	85a58593          	addi	a1,a1,-1958 # 18280 <__malloc_context+0x20>
   10a2e:	34078823          	sb	zero,848(a5) # fffffffffffff350 <__BSS_END__+0xfffffffffffe6798>
   10a32:	0785                	addi	a5,a5,1
   10a34:	feb79de3          	bne	a5,a1,10a2e <nontrivial_free+0x1a6>
   10a38:	4785                	li	a5,1
   10a3a:	38f68823          	sb	a5,912(a3)
   10a3e:	3665                	addiw	a2,a2,-7
   10a40:	45fd                	li	a1,31
   10a42:	00c5e663          	bltu	a1,a2,10a4e <nontrivial_free+0x1c6>
   10a46:	3765                	addiw	a4,a4,-7
   10a48:	96ba                	add	a3,a3,a4
   10a4a:	34f68823          	sb	a5,848(a3)
   10a4e:	7004                	ld	s1,32(s0)
   10a50:	80b1                	srli	s1,s1,0xc
   10a52:	04b2                	slli	s1,s1,0xc
   10a54:	00043023          	sd	zero,0(s0)
   10a58:	00043423          	sd	zero,8(s0)
   10a5c:	00043823          	sd	zero,16(s0)
   10a60:	00043c23          	sd	zero,24(s0)
   10a64:	02043023          	sd	zero,32(s0)
   10a68:	85a2                	mv	a1,s0
   10a6a:	00008517          	auipc	a0,0x8
   10a6e:	80650513          	addi	a0,a0,-2042 # 18270 <__malloc_context+0x10>
   10a72:	d01ff0ef          	jal	ra,10772 <queue>
   10a76:	e04a                	sd	s2,0(sp)
   10a78:	e426                	sd	s1,8(sp)
   10a7a:	70a6                	ld	ra,104(sp)
   10a7c:	7406                	ld	s0,96(sp)
   10a7e:	6502                	ld	a0,0(sp)
   10a80:	65a2                	ld	a1,8(sp)
   10a82:	64e6                	ld	s1,88(sp)
   10a84:	6946                	ld	s2,80(sp)
   10a86:	69a6                	ld	s3,72(sp)
   10a88:	6a06                	ld	s4,64(sp)
   10a8a:	7ae2                	ld	s5,56(sp)
   10a8c:	7b42                	ld	s6,48(sp)
   10a8e:	7ba2                	ld	s7,40(sp)
   10a90:	6165                	addi	sp,sp,112
   10a92:	8082                	ret
   10a94:	f40a01e3          	beqz	s4,109d6 <nontrivial_free+0x14e>
   10a98:	02f00793          	li	a5,47
   10a9c:	ea97dae3          	bge	a5,s1,10950 <nontrivial_free+0xc8>
   10aa0:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10aa4:	9002                	ebreak
   10aa6:	0007b023          	sd	zero,0(a5)
   10aaa:	bdc1                	j	1097a <nontrivial_free+0xf2>
   10aac:	2785                	addiw	a5,a5,1
   10aae:	0ff7f793          	zext.b	a5,a5
   10ab2:	b761                	j	10a3a <nontrivial_free+0x1b2>
   10ab4:	854a                	mv	a0,s2
   10ab6:	ce5ff0ef          	jal	ra,1079a <get_meta>
   10aba:	ffd94583          	lbu	a1,-3(s2)
   10abe:	00093023          	sd	zero,0(s2)
   10ac2:	89fd                	andi	a1,a1,31
   10ac4:	dc5ff0ef          	jal	ra,10888 <nontrivial_free>
   10ac8:	892a                	mv	s2,a0
   10aca:	84ae                	mv	s1,a1
   10acc:	b761                	j	10a54 <nontrivial_free+0x1cc>
   10ace:	020a9763          	bnez	s5,10afc <nontrivial_free+0x274>
   10ad2:	02f00793          	li	a5,47
   10ad6:	fc97c5e3          	blt	a5,s1,10aa0 <nontrivial_free+0x218>
   10ada:	00a48793          	addi	a5,s1,10
   10ade:	00007517          	auipc	a0,0x7
   10ae2:	78250513          	addi	a0,a0,1922 # 18260 <__malloc_context>
   10ae6:	078e                	slli	a5,a5,0x3
   10ae8:	97aa                	add	a5,a5,a0
   10aea:	639c                	ld	a5,0(a5)
   10aec:	00878863          	beq	a5,s0,10afc <nontrivial_free+0x274>
   10af0:	04a9                	addi	s1,s1,10
   10af2:	048e                	slli	s1,s1,0x3
   10af4:	85a2                	mv	a1,s0
   10af6:	9526                	add	a0,a0,s1
   10af8:	c7bff0ef          	jal	ra,10772 <queue>
   10afc:	01c40613          	addi	a2,s0,28
   10b00:	4c5c                	lw	a5,28(s0)
   10b02:	0007869b          	sext.w	a3,a5
   10b06:	00f9e7b3          	or	a5,s3,a5
   10b0a:	1606272f          	lr.w.aqrl	a4,(a2)
   10b0e:	00d71563          	bne	a4,a3,10b18 <nontrivial_free+0x290>
   10b12:	1ef625af          	sc.w.aqrl	a1,a5,(a2)
   10b16:	f9f5                	bnez	a1,10b0a <nontrivial_free+0x282>
   10b18:	0007079b          	sext.w	a5,a4
   10b1c:	fef692e3          	bne	a3,a5,10b00 <nontrivial_free+0x278>
   10b20:	e002                	sd	zero,0(sp)
   10b22:	e402                	sd	zero,8(sp)
   10b24:	bf99                	j	10a7a <nontrivial_free+0x1f2>
   10b26:	fa0a8ae3          	beqz	s5,10ada <nontrivial_free+0x252>
   10b2a:	bfc9                	j	10afc <nontrivial_free+0x274>

0000000000010b2c <__libc_free>:
   10b2c:	1a050263          	beqz	a0,10cd0 <__libc_free+0x1a4>
   10b30:	7159                	addi	sp,sp,-112
   10b32:	eca6                	sd	s1,88(sp)
   10b34:	84aa                	mv	s1,a0
   10b36:	f486                	sd	ra,104(sp)
   10b38:	f0a2                	sd	s0,96(sp)
   10b3a:	e8ca                	sd	s2,80(sp)
   10b3c:	e4ce                	sd	s3,72(sp)
   10b3e:	e0d2                	sd	s4,64(sp)
   10b40:	fc56                	sd	s5,56(sp)
   10b42:	f85a                	sd	s6,48(sp)
   10b44:	f45e                	sd	s7,40(sp)
   10b46:	f062                	sd	s8,32(sp)
   10b48:	c53ff0ef          	jal	ra,1079a <get_meta>
   10b4c:	ffd4c903          	lbu	s2,-3(s1)
   10b50:	842a                	mv	s0,a0
   10b52:	d07ff0ef          	jal	ra,10858 <get_stride>
   10b56:	01f97a93          	andi	s5,s2,31
   10b5a:	89d6                	mv	s3,s5
   10b5c:	02aa8ab3          	mul	s5,s5,a0
   10b60:	01043a03          	ld	s4,16(s0)
   10b64:	ffc50593          	addi	a1,a0,-4
   10b68:	00595913          	srli	s2,s2,0x5
   10b6c:	0a41                	addi	s4,s4,16
   10b6e:	4691                	li	a3,4
   10b70:	874a                	mv	a4,s2
   10b72:	9a56                	add	s4,s4,s5
   10b74:	00ba07b3          	add	a5,s4,a1
   10b78:	0326f563          	bgeu	a3,s2,10ba2 <__libc_free+0x76>
   10b7c:	4715                	li	a4,5
   10b7e:	00e90563          	beq	s2,a4,10b88 <__libc_free+0x5c>
   10b82:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10b86:	9002                	ebreak
   10b88:	ffc7e703          	lwu	a4,-4(a5)
   10b8c:	00e6e563          	bltu	a3,a4,10b96 <__libc_free+0x6a>
   10b90:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10b94:	9002                	ebreak
   10b96:	ffb7c683          	lbu	a3,-5(a5)
   10b9a:	c681                	beqz	a3,10ba2 <__libc_free+0x76>
   10b9c:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10ba0:	9002                	ebreak
   10ba2:	409786b3          	sub	a3,a5,s1
   10ba6:	00e6f563          	bgeu	a3,a4,10bb0 <__libc_free+0x84>
   10baa:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10bae:	9002                	ebreak
   10bb0:	40e78733          	sub	a4,a5,a4
   10bb4:	00074703          	lbu	a4,0(a4)
   10bb8:	c701                	beqz	a4,10bc0 <__libc_free+0x94>
   10bba:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10bbe:	9002                	ebreak
   10bc0:	0007c703          	lbu	a4,0(a5)
   10bc4:	c701                	beqz	a4,10bcc <__libc_free+0xa0>
   10bc6:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10bca:	9002                	ebreak
   10bcc:	7018                	ld	a4,32(s0)
   10bce:	4b09                	li	s6,2
   10bd0:	9c818b93          	addi	s7,gp,-1592 # 181c8 <__libc>
   10bd4:	00eb1b3b          	sllw	s6,s6,a4
   10bd8:	577d                	li	a4,-1
   10bda:	fee48ea3          	sb	a4,-3(s1)
   10bde:	030bb703          	ld	a4,48(s7)
   10be2:	fffa0693          	addi	a3,s4,-1
   10be6:	4a85                	li	s5,1
   10be8:	8fb5                	xor	a5,a5,a3
   10bea:	fe049f23          	sh	zero,-2(s1)
   10bee:	00171693          	slli	a3,a4,0x1
   10bf2:	013a9abb          	sllw	s5,s5,s3
   10bf6:	3b7d                	addiw	s6,s6,-1
   10bf8:	02d7ed63          	bltu	a5,a3,10c32 <__libc_free+0x106>
   10bfc:	701c                	ld	a5,32(s0)
   10bfe:	8bfd                	andi	a5,a5,31
   10c00:	cb8d                	beqz	a5,10c32 <__libc_free+0x106>
   10c02:	fff70793          	addi	a5,a4,-1
   10c06:	414004b3          	neg	s1,s4
   10c0a:	8cfd                	and	s1,s1,a5
   10c0c:	8d85                	sub	a1,a1,s1
   10c0e:	40e00733          	neg	a4,a4
   10c12:	8df9                	and	a1,a1,a4
   10c14:	cd99                	beqz	a1,10c32 <__libc_free+0x106>
   10c16:	e42e                	sd	a1,8(sp)
   10c18:	34d020ef          	jal	ra,13764 <__errno_location>
   10c1c:	00052c03          	lw	s8,0(a0)
   10c20:	65a2                	ld	a1,8(sp)
   10c22:	892a                	mv	s2,a0
   10c24:	4621                	li	a2,8
   10c26:	009a0533          	add	a0,s4,s1
   10c2a:	46f000ef          	jal	ra,11898 <__madvise>
   10c2e:	01892023          	sw	s8,0(s2)
   10c32:	01c40613          	addi	a2,s0,28
   10c36:	4c5c                	lw	a5,28(s0)
   10c38:	4c18                	lw	a4,24(s0)
   10c3a:	0007869b          	sext.w	a3,a5
   10c3e:	8f5d                	or	a4,a4,a5
   10c40:	00eaf5b3          	and	a1,s5,a4
   10c44:	c581                	beqz	a1,10c4c <__libc_free+0x120>
   10c46:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10c4a:	9002                	ebreak
   10c4c:	c3b9                	beqz	a5,10c92 <__libc_free+0x166>
   10c4e:	00ea873b          	addw	a4,s5,a4
   10c52:	05670063          	beq	a4,s6,10c92 <__libc_free+0x166>
   10c56:	003bc703          	lbu	a4,3(s7)
   10c5a:	00fa87bb          	addw	a5,s5,a5
   10c5e:	ef11                	bnez	a4,10c7a <__libc_free+0x14e>
   10c60:	cc5c                	sw	a5,28(s0)
   10c62:	70a6                	ld	ra,104(sp)
   10c64:	7406                	ld	s0,96(sp)
   10c66:	64e6                	ld	s1,88(sp)
   10c68:	6946                	ld	s2,80(sp)
   10c6a:	69a6                	ld	s3,72(sp)
   10c6c:	6a06                	ld	s4,64(sp)
   10c6e:	7ae2                	ld	s5,56(sp)
   10c70:	7b42                	ld	s6,48(sp)
   10c72:	7ba2                	ld	s7,40(sp)
   10c74:	7c02                	ld	s8,32(sp)
   10c76:	6165                	addi	sp,sp,112
   10c78:	8082                	ret
   10c7a:	1606272f          	lr.w.aqrl	a4,(a2)
   10c7e:	00d71563          	bne	a4,a3,10c88 <__libc_free+0x15c>
   10c82:	1ef625af          	sc.w.aqrl	a1,a5,(a2)
   10c86:	f9f5                	bnez	a1,10c7a <__libc_free+0x14e>
   10c88:	0007079b          	sext.w	a5,a4
   10c8c:	fcf68be3          	beq	a3,a5,10c62 <__libc_free+0x136>
   10c90:	b75d                	j	10c36 <__libc_free+0x10a>
   10c92:	003bc783          	lbu	a5,3(s7)
   10c96:	c789                	beqz	a5,10ca0 <__libc_free+0x174>
   10c98:	e0018513          	addi	a0,gp,-512 # 18600 <__malloc_lock>
   10c9c:	79a020ef          	jal	ra,13436 <__lock>
   10ca0:	8522                	mv	a0,s0
   10ca2:	85ce                	mv	a1,s3
   10ca4:	be5ff0ef          	jal	ra,10888 <nontrivial_free>
   10ca8:	842e                	mv	s0,a1
   10caa:	e82a                	sd	a0,16(sp)
   10cac:	e0018513          	addi	a0,gp,-512 # 18600 <__malloc_lock>
   10cb0:	ec2e                	sd	a1,24(sp)
   10cb2:	04f020ef          	jal	ra,13500 <__unlock>
   10cb6:	d455                	beqz	s0,10c62 <__libc_free+0x136>
   10cb8:	2ad020ef          	jal	ra,13764 <__errno_location>
   10cbc:	00052903          	lw	s2,0(a0)
   10cc0:	84aa                	mv	s1,a0
   10cc2:	6542                	ld	a0,16(sp)
   10cc4:	85a2                	mv	a1,s0
   10cc6:	49d000ef          	jal	ra,11962 <__munmap>
   10cca:	0124a023          	sw	s2,0(s1)
   10cce:	bf51                	j	10c62 <__libc_free+0x136>
   10cd0:	8082                	ret

0000000000010cd2 <queue>:
   10cd2:	659c                	ld	a5,8(a1)
   10cd4:	c781                	beqz	a5,10cdc <queue+0xa>
   10cd6:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10cda:	9002                	ebreak
   10cdc:	619c                	ld	a5,0(a1)
   10cde:	ffe5                	bnez	a5,10cd6 <queue+0x4>
   10ce0:	611c                	ld	a5,0(a0)
   10ce2:	cb81                	beqz	a5,10cf2 <queue+0x20>
   10ce4:	e59c                	sd	a5,8(a1)
   10ce6:	639c                	ld	a5,0(a5)
   10ce8:	e19c                	sd	a5,0(a1)
   10cea:	e78c                	sd	a1,8(a5)
   10cec:	659c                	ld	a5,8(a1)
   10cee:	e38c                	sd	a1,0(a5)
   10cf0:	8082                	ret
   10cf2:	e58c                	sd	a1,8(a1)
   10cf4:	e18c                	sd	a1,0(a1)
   10cf6:	e10c                	sd	a1,0(a0)
   10cf8:	8082                	ret

0000000000010cfa <get_stride>:
   10cfa:	7108                	ld	a0,32(a0)
   10cfc:	01f57793          	andi	a5,a0,31
   10d00:	eb81                	bnez	a5,10d10 <get_stride+0x16>
   10d02:	77fd                	lui	a5,0xfffff
   10d04:	8fe9                	and	a5,a5,a0
   10d06:	c789                	beqz	a5,10d10 <get_stride+0x16>
   10d08:	8131                	srli	a0,a0,0xc
   10d0a:	0532                	slli	a0,a0,0xc
   10d0c:	1541                	addi	a0,a0,-16
   10d0e:	8082                	ret
   10d10:	8115                	srli	a0,a0,0x5
   10d12:	07e57513          	andi	a0,a0,126
   10d16:	00005797          	auipc	a5,0x5
   10d1a:	00a78793          	addi	a5,a5,10 # 15d20 <__malloc_size_classes>
   10d1e:	97aa                	add	a5,a5,a0
   10d20:	0007d503          	lhu	a0,0(a5)
   10d24:	0045151b          	slliw	a0,a0,0x4
   10d28:	8082                	ret

0000000000010d2a <enframe>:
   10d2a:	7179                	addi	sp,sp,-48
   10d2c:	f022                	sd	s0,32(sp)
   10d2e:	ec26                	sd	s1,24(sp)
   10d30:	8436                	mv	s0,a3
   10d32:	84b2                	mv	s1,a2
   10d34:	e84a                	sd	s2,16(sp)
   10d36:	e44e                	sd	s3,8(sp)
   10d38:	892e                	mv	s2,a1
   10d3a:	89aa                	mv	s3,a0
   10d3c:	f406                	sd	ra,40(sp)
   10d3e:	fbdff0ef          	jal	ra,10cfa <get_stride>
   10d42:	87aa                	mv	a5,a0
   10d44:	02f906b3          	mul	a3,s2,a5
   10d48:	40950733          	sub	a4,a0,s1
   10d4c:	0109b503          	ld	a0,16(s3)
   10d50:	1771                	addi	a4,a4,-4
   10d52:	17f1                	addi	a5,a5,-4
   10d54:	0541                	addi	a0,a0,16
   10d56:	00475613          	srli	a2,a4,0x4
   10d5a:	9536                	add	a0,a0,a3
   10d5c:	ffd54583          	lbu	a1,-3(a0)
   10d60:	97aa                	add	a5,a5,a0
   10d62:	0ff47693          	zext.b	a3,s0
   10d66:	c591                	beqz	a1,10d72 <enframe+0x48>
   10d68:	ffe55683          	lhu	a3,-2(a0)
   10d6c:	2685                	addiw	a3,a3,1
   10d6e:	0ff6f693          	zext.b	a3,a3
   10d72:	ffc54583          	lbu	a1,-4(a0)
   10d76:	c581                	beqz	a1,10d7e <enframe+0x54>
   10d78:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10d7c:	9002                	ebreak
   10d7e:	02d67263          	bgeu	a2,a3,10da2 <enframe+0x78>
   10d82:	8315                	srli	a4,a4,0x5
   10d84:	8f51                	or	a4,a4,a2
   10d86:	00275593          	srli	a1,a4,0x2
   10d8a:	8f4d                	or	a4,a4,a1
   10d8c:	00475593          	srli	a1,a4,0x4
   10d90:	8f4d                	or	a4,a4,a1
   10d92:	8ef9                	and	a3,a3,a4
   10d94:	2681                	sext.w	a3,a3
   10d96:	00d67663          	bgeu	a2,a3,10da2 <enframe+0x78>
   10d9a:	9e91                	subw	a3,a3,a2
   10d9c:	36fd                	addiw	a3,a3,-1
   10d9e:	fcd66de3          	bltu	a2,a3,10d78 <enframe+0x4e>
   10da2:	ca99                	beqz	a3,10db8 <enframe+0x8e>
   10da4:	fed51f23          	sh	a3,-2(a0)
   10da8:	5701                	li	a4,-32
   10daa:	0046969b          	slliw	a3,a3,0x4
   10dae:	fee50ea3          	sb	a4,-3(a0)
   10db2:	9536                	add	a0,a0,a3
   10db4:	fe050e23          	sb	zero,-4(a0)
   10db8:	0109b703          	ld	a4,16(s3)
   10dbc:	ff250ea3          	sb	s2,-3(a0)
   10dc0:	0741                	addi	a4,a4,16
   10dc2:	40e50733          	sub	a4,a0,a4
   10dc6:	8311                	srli	a4,a4,0x4
   10dc8:	fee51f23          	sh	a4,-2(a0)
   10dcc:	40a78733          	sub	a4,a5,a0
   10dd0:	9f05                	subw	a4,a4,s1
   10dd2:	cf11                	beqz	a4,10dee <enframe+0xc4>
   10dd4:	40e006bb          	negw	a3,a4
   10dd8:	96be                	add	a3,a3,a5
   10dda:	00068023          	sb	zero,0(a3)
   10dde:	4691                	li	a3,4
   10de0:	00e6d763          	bge	a3,a4,10dee <enframe+0xc4>
   10de4:	fee7ae23          	sw	a4,-4(a5)
   10de8:	fe078da3          	sb	zero,-5(a5)
   10dec:	4715                	li	a4,5
   10dee:	ffd54783          	lbu	a5,-3(a0)
   10df2:	0057171b          	slliw	a4,a4,0x5
   10df6:	8bfd                	andi	a5,a5,31
   10df8:	9f3d                	addw	a4,a4,a5
   10dfa:	fee50ea3          	sb	a4,-3(a0)
   10dfe:	70a2                	ld	ra,40(sp)
   10e00:	7402                	ld	s0,32(sp)
   10e02:	64e2                	ld	s1,24(sp)
   10e04:	6942                	ld	s2,16(sp)
   10e06:	69a2                	ld	s3,8(sp)
   10e08:	6145                	addi	sp,sp,48
   10e0a:	8082                	ret

0000000000010e0c <size_to_class>:
   10e0c:	050d                	addi	a0,a0,3
   10e0e:	8111                	srli	a0,a0,0x4
   10e10:	47a5                	li	a5,9
   10e12:	00a7e463          	bltu	a5,a0,10e1a <size_to_class+0xe>
   10e16:	2501                	sext.w	a0,a0
   10e18:	8082                	ret
   10e1a:	00150693          	addi	a3,a0,1
   10e1e:	0016d79b          	srliw	a5,a3,0x1
   10e22:	0026d71b          	srliw	a4,a3,0x2
   10e26:	8f5d                	or	a4,a4,a5
   10e28:	0007079b          	sext.w	a5,a4
   10e2c:	0027571b          	srliw	a4,a4,0x2
   10e30:	8fd9                	or	a5,a5,a4
   10e32:	0007871b          	sext.w	a4,a5
   10e36:	0047d79b          	srliw	a5,a5,0x4
   10e3a:	8f5d                	or	a4,a4,a5
   10e3c:	0007079b          	sext.w	a5,a4
   10e40:	0087571b          	srliw	a4,a4,0x8
   10e44:	8fd9                	or	a5,a5,a4
   10e46:	0007871b          	sext.w	a4,a5
   10e4a:	0107d79b          	srliw	a5,a5,0x10
   10e4e:	8f5d                	or	a4,a4,a5
   10e50:	0007079b          	sext.w	a5,a4
   10e54:	fff7c793          	not	a5,a5
   10e58:	2705                	addiw	a4,a4,1
   10e5a:	8ff9                	and	a5,a5,a4
   10e5c:	076be737          	lui	a4,0x76be
   10e60:	6297071b          	addiw	a4,a4,1577
   10e64:	02e787bb          	mulw	a5,a5,a4
   10e68:	00005717          	auipc	a4,0x5
   10e6c:	f1870713          	addi	a4,a4,-232 # 15d80 <debruijn32.0>
   10e70:	00005617          	auipc	a2,0x5
   10e74:	eb060613          	addi	a2,a2,-336 # 15d20 <__malloc_size_classes>
   10e78:	01b7d79b          	srliw	a5,a5,0x1b
   10e7c:	97ba                	add	a5,a5,a4
   10e7e:	0007c783          	lbu	a5,0(a5)
   10e82:	37fd                	addiw	a5,a5,-1
   10e84:	0027951b          	slliw	a0,a5,0x2
   10e88:	0015071b          	addiw	a4,a0,1
   10e8c:	0706                	slli	a4,a4,0x1
   10e8e:	9732                	add	a4,a4,a2
   10e90:	00075703          	lhu	a4,0(a4)
   10e94:	00d77363          	bgeu	a4,a3,10e9a <size_to_class+0x8e>
   10e98:	2509                	addiw	a0,a0,2
   10e9a:	00151793          	slli	a5,a0,0x1
   10e9e:	963e                	add	a2,a2,a5
   10ea0:	00065783          	lhu	a5,0(a2)
   10ea4:	00d7f363          	bgeu	a5,a3,10eaa <size_to_class+0x9e>
   10ea8:	2505                	addiw	a0,a0,1
   10eaa:	8082                	ret

0000000000010eac <rdlock>:
   10eac:	9cb18783          	lb	a5,-1589(gp) # 181cb <__libc+0x3>
   10eb0:	c789                	beqz	a5,10eba <rdlock+0xe>
   10eb2:	e0018513          	addi	a0,gp,-512 # 18600 <__malloc_lock>
   10eb6:	5800206f          	j	13436 <__lock>
   10eba:	8082                	ret

0000000000010ebc <step_seq>:
   10ebc:	a6018713          	addi	a4,gp,-1440 # 18260 <__malloc_context>
   10ec0:	39074783          	lbu	a5,912(a4)
   10ec4:	0ff00693          	li	a3,255
   10ec8:	00d79e63          	bne	a5,a3,10ee4 <step_seq+0x28>
   10ecc:	87ba                	mv	a5,a4
   10ece:	a8018693          	addi	a3,gp,-1408 # 18280 <__malloc_context+0x20>
   10ed2:	34078823          	sb	zero,848(a5)
   10ed6:	0785                	addi	a5,a5,1
   10ed8:	fed79de3          	bne	a5,a3,10ed2 <step_seq+0x16>
   10edc:	4785                	li	a5,1
   10ede:	38f70823          	sb	a5,912(a4)
   10ee2:	8082                	ret
   10ee4:	2785                	addiw	a5,a5,1
   10ee6:	0ff7f793          	zext.b	a5,a5
   10eea:	bfd5                	j	10ede <step_seq+0x22>

0000000000010eec <__malloc_atfork>:
   10eec:	00055363          	bgez	a0,10ef2 <__malloc_atfork+0x6>
   10ef0:	bf75                	j	10eac <rdlock>
   10ef2:	c501                	beqz	a0,10efa <__malloc_atfork+0xe>
   10ef4:	e001a023          	sw	zero,-512(gp) # 18600 <__malloc_lock>
   10ef8:	8082                	ret
   10efa:	e0018513          	addi	a0,gp,-512 # 18600 <__malloc_lock>
   10efe:	6020206f          	j	13500 <__unlock>

0000000000010f02 <__malloc_alloc_meta>:
   10f02:	7139                	addi	sp,sp,-64
   10f04:	f822                	sd	s0,48(sp)
   10f06:	a6018413          	addi	s0,gp,-1440 # 18260 <__malloc_context>
   10f0a:	441c                	lw	a5,8(s0)
   10f0c:	f04a                	sd	s2,32(sp)
   10f0e:	fc06                	sd	ra,56(sp)
   10f10:	f426                	sd	s1,40(sp)
   10f12:	ec4e                	sd	s3,24(sp)
   10f14:	e852                	sd	s4,16(sp)
   10f16:	9c818913          	addi	s2,gp,-1592 # 181c8 <__libc>
   10f1a:	e78d                	bnez	a5,10f44 <__malloc_alloc_meta+0x42>
   10f1c:	41c657b7          	lui	a5,0x41c65
   10f20:	00810993          	addi	s3,sp,8
   10f24:	e6d78793          	addi	a5,a5,-403 # 41c64e6d <__BSS_END__+0x41c4c2b5>
   10f28:	02f987b3          	mul	a5,s3,a5
   10f2c:	4481                	li	s1,0
   10f2e:	4a65                	li	s4,25
   10f30:	e43e                	sd	a5,8(sp)
   10f32:	00893783          	ld	a5,8(s2)
   10f36:	97a6                	add	a5,a5,s1
   10f38:	6398                	ld	a4,0(a5)
   10f3a:	ef05                	bnez	a4,10f72 <__malloc_alloc_meta+0x70>
   10f3c:	67a2                	ld	a5,8(sp)
   10f3e:	e01c                	sd	a5,0(s0)
   10f40:	4785                	li	a5,1
   10f42:	c41c                	sw	a5,8(s0)
   10f44:	01043983          	ld	s3,16(s0)
   10f48:	03093483          	ld	s1,48(s2)
   10f4c:	0e098863          	beqz	s3,1103c <__malloc_alloc_meta+0x13a>
   10f50:	0089b783          	ld	a5,8(s3)
   10f54:	02f98963          	beq	s3,a5,10f86 <__malloc_alloc_meta+0x84>
   10f58:	0009b703          	ld	a4,0(s3)
   10f5c:	e71c                	sd	a5,8(a4)
   10f5e:	e398                	sd	a4,0(a5)
   10f60:	6818                	ld	a4,16(s0)
   10f62:	00e99363          	bne	s3,a4,10f68 <__malloc_alloc_meta+0x66>
   10f66:	e81c                	sd	a5,16(s0)
   10f68:	0009b423          	sd	zero,8(s3)
   10f6c:	0009b023          	sd	zero,0(s3)
   10f70:	a069                	j	10ffa <__malloc_alloc_meta+0xf8>
   10f72:	01471863          	bne	a4,s4,10f82 <__malloc_alloc_meta+0x80>
   10f76:	678c                	ld	a1,8(a5)
   10f78:	4621                	li	a2,8
   10f7a:	854e                	mv	a0,s3
   10f7c:	05a1                	addi	a1,a1,8
   10f7e:	76b010ef          	jal	ra,12ee8 <memcpy>
   10f82:	04c1                	addi	s1,s1,16
   10f84:	b77d                	j	10f32 <__malloc_alloc_meta+0x30>
   10f86:	a601b823          	sd	zero,-1424(gp) # 18270 <__malloc_context+0x10>
   10f8a:	bff9                	j	10f68 <__malloc_alloc_meta+0x66>
   10f8c:	0d600893          	li	a7,214
   10f90:	4501                	li	a0,0
   10f92:	00000073          	ecall
   10f96:	40a007b3          	neg	a5,a0
   10f9a:	fff48713          	addi	a4,s1,-1
   10f9e:	8ff9                	and	a5,a5,a4
   10fa0:	953e                	add	a0,a0,a5
   10fa2:	00149913          	slli	s2,s1,0x1
   10fa6:	38a43c23          	sd	a0,920(s0)
   10faa:	992a                	add	s2,s2,a0
   10fac:	4785                	li	a5,1
   10fae:	a84d                	j	11060 <__malloc_alloc_meta+0x15e>
   10fb0:	cb99                	beqz	a5,10fc6 <__malloc_alloc_meta+0xc4>
   10fb2:	39843503          	ld	a0,920(s0)
   10fb6:	4781                	li	a5,0
   10fb8:	577d                	li	a4,-1
   10fba:	03200693          	li	a3,50
   10fbe:	4601                	li	a2,0
   10fc0:	85a6                	mv	a1,s1
   10fc2:	0f1000ef          	jal	ra,118b2 <__mmap>
   10fc6:	39243c23          	sd	s2,920(s0)
   10fca:	00c4d793          	srli	a5,s1,0xc
   10fce:	40990933          	sub	s2,s2,s1
   10fd2:	05243423          	sd	s2,72(s0)
   10fd6:	f41c                	sd	a5,40(s0)
   10fd8:	4a01                	li	s4,0
   10fda:	a871                	j	11076 <__malloc_alloc_meta+0x174>
   10fdc:	0e0a0363          	beqz	s4,110c2 <__malloc_alloc_meta+0x1c0>
   10fe0:	460d                	li	a2,3
   10fe2:	85a6                	mv	a1,s1
   10fe4:	854a                	mv	a0,s2
   10fe6:	14b000ef          	jal	ra,11930 <__mprotect>
   10fea:	cd61                	beqz	a0,110c2 <__malloc_alloc_meta+0x1c0>
   10fec:	778020ef          	jal	ra,13764 <__errno_location>
   10ff0:	4118                	lw	a4,0(a0)
   10ff2:	02600793          	li	a5,38
   10ff6:	0cf70663          	beq	a4,a5,110c2 <__malloc_alloc_meta+0x1c0>
   10ffa:	70e2                	ld	ra,56(sp)
   10ffc:	7442                	ld	s0,48(sp)
   10ffe:	74a2                	ld	s1,40(sp)
   11000:	7902                	ld	s2,32(sp)
   11002:	6a42                	ld	s4,16(sp)
   11004:	854e                	mv	a0,s3
   11006:	69e2                	ld	s3,24(sp)
   11008:	6121                	addi	sp,sp,64
   1100a:	8082                	ret
   1100c:	0127b423          	sd	s2,8(a5)
   11010:	601c                	ld	a5,0(s0)
   11012:	05243023          	sd	s2,64(s0)
   11016:	0961                	addi	s2,s2,24
   11018:	fef93423          	sd	a5,-24(s2)
   1101c:	06500793          	li	a5,101
   11020:	fef92c23          	sw	a5,-8(s2)
   11024:	f01c                	sd	a5,32(s0)
   11026:	01243c23          	sd	s2,24(s0)
   1102a:	701c                	ld	a5,32(s0)
   1102c:	01843983          	ld	s3,24(s0)
   11030:	17fd                	addi	a5,a5,-1
   11032:	f01c                	sd	a5,32(s0)
   11034:	02898793          	addi	a5,s3,40
   11038:	ec1c                	sd	a5,24(s0)
   1103a:	b73d                	j	10f68 <__malloc_alloc_meta+0x66>
   1103c:	701c                	ld	a5,32(s0)
   1103e:	f7f5                	bnez	a5,1102a <__malloc_alloc_meta+0x128>
   11040:	6785                	lui	a5,0x1
   11042:	00f4f363          	bgeu	s1,a5,11048 <__malloc_alloc_meta+0x146>
   11046:	6485                	lui	s1,0x1
   11048:	741c                	ld	a5,40(s0)
   1104a:	4a05                	li	s4,1
   1104c:	e78d                	bnez	a5,11076 <__malloc_alloc_meta+0x174>
   1104e:	39843903          	ld	s2,920(s0)
   11052:	57fd                	li	a5,-1
   11054:	02f90163          	beq	s2,a5,11076 <__malloc_alloc_meta+0x174>
   11058:	f2090ae3          	beqz	s2,10f8c <__malloc_alloc_meta+0x8a>
   1105c:	9926                	add	s2,s2,s1
   1105e:	4781                	li	a5,0
   11060:	0d600893          	li	a7,214
   11064:	854a                	mv	a0,s2
   11066:	00000073          	ecall
   1106a:	f4a903e3          	beq	s2,a0,10fb0 <__malloc_alloc_meta+0xae>
   1106e:	57fd                	li	a5,-1
   11070:	38f43c23          	sd	a5,920(s0)
   11074:	4a05                	li	s4,1
   11076:	741c                	ld	a5,40(s0)
   11078:	ef95                	bnez	a5,110b4 <__malloc_alloc_meta+0x1b2>
   1107a:	781c                	ld	a5,48(s0)
   1107c:	4909                	li	s2,2
   1107e:	577d                	li	a4,-1
   11080:	00f91933          	sll	s2,s2,a5
   11084:	032485b3          	mul	a1,s1,s2
   11088:	4781                	li	a5,0
   1108a:	02200693          	li	a3,34
   1108e:	4601                	li	a2,0
   11090:	4501                	li	a0,0
   11092:	021000ef          	jal	ra,118b2 <__mmap>
   11096:	57fd                	li	a5,-1
   11098:	f6f501e3          	beq	a0,a5,10ffa <__malloc_alloc_meta+0xf8>
   1109c:	00c4d793          	srli	a5,s1,0xc
   110a0:	197d                	addi	s2,s2,-1
   110a2:	02f90933          	mul	s2,s2,a5
   110a6:	781c                	ld	a5,48(s0)
   110a8:	9526                	add	a0,a0,s1
   110aa:	e428                	sd	a0,72(s0)
   110ac:	0785                	addi	a5,a5,1
   110ae:	f81c                	sd	a5,48(s0)
   110b0:	03243423          	sd	s2,40(s0)
   110b4:	04843903          	ld	s2,72(s0)
   110b8:	fff48793          	addi	a5,s1,-1 # fff <exit-0xf121>
   110bc:	00f977b3          	and	a5,s2,a5
   110c0:	df91                	beqz	a5,10fdc <__malloc_alloc_meta+0xda>
   110c2:	741c                	ld	a5,40(s0)
   110c4:	17fd                	addi	a5,a5,-1
   110c6:	f41c                	sd	a5,40(s0)
   110c8:	6785                	lui	a5,0x1
   110ca:	97ca                	add	a5,a5,s2
   110cc:	e43c                	sd	a5,72(s0)
   110ce:	603c                	ld	a5,64(s0)
   110d0:	ff95                	bnez	a5,1100c <__malloc_alloc_meta+0x10a>
   110d2:	03243c23          	sd	s2,56(s0)
   110d6:	bf2d                	j	11010 <__malloc_alloc_meta+0x10e>

00000000000110d8 <alloc_slot>:
   110d8:	7119                	addi	sp,sp,-128
   110da:	ecce                	sd	s3,88(sp)
   110dc:	00a50993          	addi	s3,a0,10
   110e0:	e8d2                	sd	s4,80(sp)
   110e2:	00399713          	slli	a4,s3,0x3
   110e6:	a6018a13          	addi	s4,gp,-1440 # 18260 <__malloc_context>
   110ea:	9752                	add	a4,a4,s4
   110ec:	631c                	ld	a5,0(a4)
   110ee:	f0ca                	sd	s2,96(sp)
   110f0:	e0da                	sd	s6,64(sp)
   110f2:	fc86                	sd	ra,120(sp)
   110f4:	f8a2                	sd	s0,112(sp)
   110f6:	f4a6                	sd	s1,104(sp)
   110f8:	e4d6                	sd	s5,72(sp)
   110fa:	fc5e                	sd	s7,56(sp)
   110fc:	f862                	sd	s8,48(sp)
   110fe:	f466                	sd	s9,40(sp)
   11100:	f06a                	sd	s10,32(sp)
   11102:	ec6e                	sd	s11,24(sp)
   11104:	892a                	mv	s2,a0
   11106:	8b2e                	mv	s6,a1
   11108:	cb9d                	beqz	a5,1113e <alloc_slot+0x66>
   1110a:	4f94                	lw	a3,24(a5)
   1110c:	2e069363          	bnez	a3,113f2 <alloc_slot+0x31a>
   11110:	4fd0                	lw	a2,28(a5)
   11112:	6794                	ld	a3,8(a5)
   11114:	1c061263          	bnez	a2,112d8 <alloc_slot+0x200>
   11118:	1ad78d63          	beq	a5,a3,112d2 <alloc_slot+0x1fa>
   1111c:	6390                	ld	a2,0(a5)
   1111e:	e614                	sd	a3,8(a2)
   11120:	e290                	sd	a2,0(a3)
   11122:	6310                	ld	a2,0(a4)
   11124:	00c79363          	bne	a5,a2,1112a <alloc_slot+0x52>
   11128:	e314                	sd	a3,0(a4)
   1112a:	0007b023          	sd	zero,0(a5) # 1000 <exit-0xf120>
   1112e:	0007b423          	sd	zero,8(a5)
   11132:	00399793          	slli	a5,s3,0x3
   11136:	97d2                	add	a5,a5,s4
   11138:	639c                	ld	a5,0(a5)
   1113a:	1a079163          	bnez	a5,112dc <alloc_slot+0x204>
   1113e:	00005c97          	auipc	s9,0x5
   11142:	be2c8c93          	addi	s9,s9,-1054 # 15d20 <__malloc_size_classes>
   11146:	00191793          	slli	a5,s2,0x1
   1114a:	97e6                	add	a5,a5,s9
   1114c:	0007dc03          	lhu	s8,0(a5)
   11150:	db3ff0ef          	jal	ra,10f02 <__malloc_alloc_meta>
   11154:	84aa                	mv	s1,a0
   11156:	004c1c1b          	slliw	s8,s8,0x4
   1115a:	557d                	li	a0,-1
   1115c:	2c048663          	beqz	s1,11428 <alloc_slot+0x350>
   11160:	03a90b93          	addi	s7,s2,58
   11164:	003b9793          	slli	a5,s7,0x3
   11168:	97d2                	add	a5,a5,s4
   1116a:	0007bd83          	ld	s11,0(a5)
   1116e:	47a1                	li	a5,8
   11170:	9f81bd03          	ld	s10,-1544(gp) # 181f8 <__libc+0x30>
   11174:	2d27c963          	blt	a5,s2,11446 <alloc_slot+0x36e>
   11178:	468d                	li	a3,3
   1117a:	02d906b3          	mul	a3,s2,a3
   1117e:	00005717          	auipc	a4,0x5
   11182:	c2a70713          	addi	a4,a4,-982 # 15da8 <small_cnt_tab>
   11186:	4781                	li	a5,0
   11188:	96ba                	add	a3,a3,a4
   1118a:	0006c603          	lbu	a2,0(a3)
   1118e:	0026161b          	slliw	a2,a2,0x2
   11192:	00cdf963          	bgeu	s11,a2,111a4 <alloc_slot+0xcc>
   11196:	0016c783          	lbu	a5,1(a3)
   1119a:	0027979b          	slliw	a5,a5,0x2
   1119e:	00fdb7b3          	sltu	a5,s11,a5
   111a2:	0785                	addi	a5,a5,1
   111a4:	468d                	li	a3,3
   111a6:	02d906b3          	mul	a3,s2,a3
   111aa:	9736                	add	a4,a4,a3
   111ac:	973e                	add	a4,a4,a5
   111ae:	00074403          	lbu	s0,0(a4)
   111b2:	4705                	li	a4,1
   111b4:	001d5793          	srli	a5,s10,0x1
   111b8:	00e41763          	bne	s0,a4,111c6 <alloc_slot+0xee>
   111bc:	010c0713          	addi	a4,s8,16
   111c0:	00e7e363          	bltu	a5,a4,111c6 <alloc_slot+0xee>
   111c4:	4409                	li	s0,2
   111c6:	03840ab3          	mul	s5,s0,s8
   111ca:	010a8713          	addi	a4,s5,16
   111ce:	38e7f663          	bgeu	a5,a4,1155a <alloc_slot+0x482>
   111d2:	ff99079b          	addiw	a5,s2,-7
   111d6:	477d                	li	a4,31
   111d8:	4c81                	li	s9,0
   111da:	02f76a63          	bltu	a4,a5,1120e <alloc_slot+0x136>
   111de:	97d2                	add	a5,a5,s4
   111e0:	3707c703          	lbu	a4,880(a5)
   111e4:	3507c683          	lbu	a3,848(a5)
   111e8:	06300c93          	li	s9,99
   111ec:	00ecbcb3          	sltu	s9,s9,a4
   111f0:	8636                	mv	a2,a3
   111f2:	ce91                	beqz	a3,1120e <alloc_slot+0x136>
   111f4:	390a4683          	lbu	a3,912(s4)
   111f8:	9e91                	subw	a3,a3,a2
   111fa:	4625                	li	a2,9
   111fc:	00d64963          	blt	a2,a3,1120e <alloc_slot+0x136>
   11200:	06200693          	li	a3,98
   11204:	26e6ec63          	bltu	a3,a4,1147c <alloc_slot+0x3a4>
   11208:	2705                	addiw	a4,a4,1
   1120a:	36e78823          	sb	a4,880(a5)
   1120e:	cafff0ef          	jal	ra,10ebc <step_seq>
   11212:	00197793          	andi	a5,s2,1
   11216:	ef81                	bnez	a5,1122e <alloc_slot+0x156>
   11218:	47fd                	li	a5,31
   1121a:	0127ca63          	blt	a5,s2,1122e <alloc_slot+0x156>
   1121e:	0019079b          	addiw	a5,s2,1
   11222:	03a78793          	addi	a5,a5,58
   11226:	078e                	slli	a5,a5,0x3
   11228:	97d2                	add	a5,a5,s4
   1122a:	639c                	ld	a5,0(a5)
   1122c:	9dbe                	add	s11,s11,a5
   1122e:	0024179b          	slliw	a5,s0,0x2
   11232:	00fdfd63          	bgeu	s11,a5,1124c <alloc_slot+0x174>
   11236:	000c9b63          	bnez	s9,1124c <alloc_slot+0x174>
   1123a:	00397793          	andi	a5,s2,3
   1123e:	4705                	li	a4,1
   11240:	24e79163          	bne	a5,a4,11482 <alloc_slot+0x3aa>
   11244:	003d1793          	slli	a5,s10,0x3
   11248:	2757e263          	bltu	a5,s5,114ac <alloc_slot+0x3d4>
   1124c:	038407b3          	mul	a5,s0,s8
   11250:	5ac1                	li	s5,-16
   11252:	fffd0713          	addi	a4,s10,-1
   11256:	40fa8ab3          	sub	s5,s5,a5
   1125a:	01078693          	addi	a3,a5,16
   1125e:	00eafab3          	and	s5,s5,a4
   11262:	9ab6                	add	s5,s5,a3
   11264:	020c9a63          	bnez	s9,11298 <alloc_slot+0x1c0>
   11268:	479d                	li	a5,7
   1126a:	0287c763          	blt	a5,s0,11298 <alloc_slot+0x1c0>
   1126e:	57b1                	li	a5,-20
   11270:	416787b3          	sub	a5,a5,s6
   11274:	8ff9                	and	a5,a5,a4
   11276:	014b0693          	addi	a3,s6,20
   1127a:	97b6                	add	a5,a5,a3
   1127c:	010c0713          	addi	a4,s8,16
   11280:	00e7ea63          	bltu	a5,a4,11294 <alloc_slot+0x1bc>
   11284:	002d1713          	slli	a4,s10,0x2
   11288:	00e7e863          	bltu	a5,a4,11298 <alloc_slot+0x1c0>
   1128c:	00141713          	slli	a4,s0,0x1
   11290:	00edf463          	bgeu	s11,a4,11298 <alloc_slot+0x1c0>
   11294:	8abe                	mv	s5,a5
   11296:	4405                	li	s0,1
   11298:	4781                	li	a5,0
   1129a:	577d                	li	a4,-1
   1129c:	02200693          	li	a3,34
   112a0:	460d                	li	a2,3
   112a2:	85d6                	mv	a1,s5
   112a4:	4501                	li	a0,0
   112a6:	60c000ef          	jal	ra,118b2 <__mmap>
   112aa:	57fd                	li	a5,-1
   112ac:	20f51263          	bne	a0,a5,114b0 <alloc_slot+0x3d8>
   112b0:	a7018513          	addi	a0,gp,-1424 # 18270 <__malloc_context+0x10>
   112b4:	0004b023          	sd	zero,0(s1)
   112b8:	0004b423          	sd	zero,8(s1)
   112bc:	0004b823          	sd	zero,16(s1)
   112c0:	0004bc23          	sd	zero,24(s1)
   112c4:	0204b023          	sd	zero,32(s1)
   112c8:	85a6                	mv	a1,s1
   112ca:	a09ff0ef          	jal	ra,10cd2 <queue>
   112ce:	557d                	li	a0,-1
   112d0:	aaa1                	j	11428 <alloc_slot+0x350>
   112d2:	00073023          	sd	zero,0(a4)
   112d6:	bd91                	j	1112a <alloc_slot+0x52>
   112d8:	e314                	sd	a3,0(a4)
   112da:	87b6                	mv	a5,a3
   112dc:	7390                	ld	a2,32(a5)
   112de:	4709                	li	a4,2
   112e0:	4fd4                	lw	a3,28(a5)
   112e2:	00c7173b          	sllw	a4,a4,a2
   112e6:	377d                	addiw	a4,a4,-1
   112e8:	00d71b63          	bne	a4,a3,112fe <alloc_slot+0x226>
   112ec:	02067613          	andi	a2,a2,32
   112f0:	c619                	beqz	a2,112fe <alloc_slot+0x226>
   112f2:	679c                	ld	a5,8(a5)
   112f4:	00399713          	slli	a4,s3,0x3
   112f8:	9752                	add	a4,a4,s4
   112fa:	4fd4                	lw	a3,28(a5)
   112fc:	e31c                	sd	a5,0(a4)
   112fe:	6b8c                	ld	a1,16(a5)
   11300:	4609                	li	a2,2
   11302:	6588                	ld	a0,8(a1)
   11304:	00a6163b          	sllw	a2,a2,a0
   11308:	367d                	addiw	a2,a2,-1
   1130a:	8ef1                	and	a3,a3,a2
   1130c:	2681                	sext.w	a3,a3
   1130e:	01f57713          	andi	a4,a0,31
   11312:	ea89                	bnez	a3,11324 <alloc_slot+0x24c>
   11314:	6794                	ld	a3,8(a5)
   11316:	00d78c63          	beq	a5,a3,1132e <alloc_slot+0x256>
   1131a:	00399793          	slli	a5,s3,0x3
   1131e:	97d2                	add	a5,a5,s4
   11320:	e394                	sd	a3,0(a5)
   11322:	87b6                	mv	a5,a3
   11324:	4f98                	lw	a4,24(a5)
   11326:	c725                	beqz	a4,1138e <alloc_slot+0x2b6>
   11328:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   1132c:	9002                	ebreak
   1132e:	0027061b          	addiw	a2,a4,2
   11332:	7298                	ld	a4,32(a3)
   11334:	00005517          	auipc	a0,0x5
   11338:	9ec50513          	addi	a0,a0,-1556 # 15d20 <__malloc_size_classes>
   1133c:	00575813          	srli	a6,a4,0x5
   11340:	07e87813          	andi	a6,a6,126
   11344:	9542                	add	a0,a0,a6
   11346:	00055503          	lhu	a0,0(a0)
   1134a:	6805                	lui	a6,0x1
   1134c:	0045131b          	slliw	t1,a0,0x4
   11350:	026607bb          	mulw	a5,a2,t1
   11354:	27c1                	addiw	a5,a5,16
   11356:	00f308bb          	addw	a7,t1,a5
   1135a:	fff8851b          	addiw	a0,a7,-1
   1135e:	8fa9                	xor	a5,a5,a0
   11360:	2781                	sext.w	a5,a5
   11362:	0307c363          	blt	a5,a6,11388 <alloc_slot+0x2b0>
   11366:	01f77793          	andi	a5,a4,31
   1136a:	0017871b          	addiw	a4,a5,1
   1136e:	87ba                	mv	a5,a4
   11370:	00e65363          	bge	a2,a4,11376 <alloc_slot+0x29e>
   11374:	87b2                	mv	a5,a2
   11376:	0085c703          	lbu	a4,8(a1)
   1137a:	37fd                	addiw	a5,a5,-1
   1137c:	8bfd                	andi	a5,a5,31
   1137e:	9b01                	andi	a4,a4,-32
   11380:	8fd9                	or	a5,a5,a4
   11382:	00f58423          	sb	a5,8(a1)
   11386:	bf71                	j	11322 <alloc_slot+0x24a>
   11388:	2605                	addiw	a2,a2,1
   1138a:	87c6                	mv	a5,a7
   1138c:	b7e9                	j	11356 <alloc_slot+0x27e>
   1138e:	6b98                	ld	a4,16(a5)
   11390:	01c78813          	addi	a6,a5,28
   11394:	6714                	ld	a3,8(a4)
   11396:	4709                	li	a4,2
   11398:	00d7173b          	sllw	a4,a4,a3
   1139c:	fff7069b          	addiw	a3,a4,-1
   113a0:	40e0063b          	negw	a2,a4
   113a4:	4fd8                	lw	a4,28(a5)
   113a6:	0007051b          	sext.w	a0,a4
   113aa:	88ba                	mv	a7,a4
   113ac:	8f71                	and	a4,a4,a2
   113ae:	2701                	sext.w	a4,a4
   113b0:	160825af          	lr.w.aqrl	a1,(a6)
   113b4:	00a59663          	bne	a1,a0,113c0 <alloc_slot+0x2e8>
   113b8:	1ee8232f          	sc.w.aqrl	t1,a4,(a6)
   113bc:	fe031ae3          	bnez	t1,113b0 <alloc_slot+0x2d8>
   113c0:	0005871b          	sext.w	a4,a1
   113c4:	fee510e3          	bne	a0,a4,113a4 <alloc_slot+0x2cc>
   113c8:	0116f733          	and	a4,a3,a7
   113cc:	0007069b          	sext.w	a3,a4
   113d0:	cf94                	sw	a3,24(a5)
   113d2:	dab9                	beqz	a3,11328 <alloc_slot+0x250>
   113d4:	7398                	ld	a4,32(a5)
   113d6:	467d                	li	a2,31
   113d8:	8319                	srli	a4,a4,0x6
   113da:	03f77713          	andi	a4,a4,63
   113de:	3765                	addiw	a4,a4,-7
   113e0:	00e66963          	bltu	a2,a4,113f2 <alloc_slot+0x31a>
   113e4:	9752                	add	a4,a4,s4
   113e6:	37074603          	lbu	a2,880(a4)
   113ea:	c601                	beqz	a2,113f2 <alloc_slot+0x31a>
   113ec:	367d                	addiw	a2,a2,-1
   113ee:	36c70823          	sb	a2,880(a4)
   113f2:	40d0063b          	negw	a2,a3
   113f6:	8e75                	and	a2,a2,a3
   113f8:	9e91                	subw	a3,a3,a2
   113fa:	0006071b          	sext.w	a4,a2
   113fe:	cf94                	sw	a3,24(a5)
   11400:	d2070fe3          	beqz	a4,1113e <alloc_slot+0x66>
   11404:	40e007bb          	negw	a5,a4
   11408:	8f7d                	and	a4,a4,a5
   1140a:	076be7b7          	lui	a5,0x76be
   1140e:	6297879b          	addiw	a5,a5,1577
   11412:	02f7073b          	mulw	a4,a4,a5
   11416:	00005797          	auipc	a5,0x5
   1141a:	96a78793          	addi	a5,a5,-1686 # 15d80 <debruijn32.0>
   1141e:	01b7571b          	srliw	a4,a4,0x1b
   11422:	97ba                	add	a5,a5,a4
   11424:	0007c503          	lbu	a0,0(a5)
   11428:	70e6                	ld	ra,120(sp)
   1142a:	7446                	ld	s0,112(sp)
   1142c:	74a6                	ld	s1,104(sp)
   1142e:	7906                	ld	s2,96(sp)
   11430:	69e6                	ld	s3,88(sp)
   11432:	6a46                	ld	s4,80(sp)
   11434:	6aa6                	ld	s5,72(sp)
   11436:	6b06                	ld	s6,64(sp)
   11438:	7be2                	ld	s7,56(sp)
   1143a:	7c42                	ld	s8,48(sp)
   1143c:	7ca2                	ld	s9,40(sp)
   1143e:	7d02                	ld	s10,32(sp)
   11440:	6de2                	ld	s11,24(sp)
   11442:	6109                	addi	sp,sp,128
   11444:	8082                	ret
   11446:	00397713          	andi	a4,s2,3
   1144a:	00005797          	auipc	a5,0x5
   1144e:	95678793          	addi	a5,a5,-1706 # 15da0 <med_cnt_tab>
   11452:	97ba                	add	a5,a5,a4
   11454:	0007c403          	lbu	s0,0(a5)
   11458:	00147793          	andi	a5,s0,1
   1145c:	e789                	bnez	a5,11466 <alloc_slot+0x38e>
   1145e:	0024179b          	slliw	a5,s0,0x2
   11462:	00fde563          	bltu	s11,a5,1146c <alloc_slot+0x394>
   11466:	001007b7          	lui	a5,0x100
   1146a:	a021                	j	11472 <alloc_slot+0x39a>
   1146c:	8405                	srai	s0,s0,0x1
   1146e:	b7ed                	j	11458 <alloc_slot+0x380>
   11470:	8405                	srai	s0,s0,0x1
   11472:	03840733          	mul	a4,s0,s8
   11476:	fef77de3          	bgeu	a4,a5,11470 <alloc_slot+0x398>
   1147a:	bb25                	j	111b2 <alloc_slot+0xda>
   1147c:	f9600713          	li	a4,-106
   11480:	b369                	j	1120a <alloc_slot+0x132>
   11482:	4709                	li	a4,2
   11484:	00e79863          	bne	a5,a4,11494 <alloc_slot+0x3bc>
   11488:	002d1793          	slli	a5,s10,0x2
   1148c:	dd57f0e3          	bgeu	a5,s5,1124c <alloc_slot+0x174>
   11490:	440d                	li	s0,3
   11492:	bb6d                	j	1124c <alloc_slot+0x174>
   11494:	da079ce3          	bnez	a5,1124c <alloc_slot+0x174>
   11498:	003d1793          	slli	a5,s10,0x3
   1149c:	ff57eae3          	bltu	a5,s5,11490 <alloc_slot+0x3b8>
   114a0:	001d1793          	slli	a5,s10,0x1
   114a4:	db57f4e3          	bgeu	a5,s5,1124c <alloc_slot+0x174>
   114a8:	4415                	li	s0,5
   114aa:	b34d                	j	1124c <alloc_slot+0x174>
   114ac:	4409                	li	s0,2
   114ae:	bb79                	j	1124c <alloc_slot+0x174>
   114b0:	6785                	lui	a5,0x1
   114b2:	fff78693          	addi	a3,a5,-1 # fff <exit-0xf121>
   114b6:	17c1                	addi	a5,a5,-16
   114b8:	0387d7b3          	divu	a5,a5,s8
   114bc:	7098                	ld	a4,32(s1)
   114be:	00cada93          	srli	s5,s5,0xc
   114c2:	0ab2                	slli	s5,s5,0xc
   114c4:	8f75                	and	a4,a4,a3
   114c6:	01576733          	or	a4,a4,s5
   114ca:	f098                	sd	a4,32(s1)
   114cc:	00ca2703          	lw	a4,12(s4)
   114d0:	2705                	addiw	a4,a4,1
   114d2:	00ea2623          	sw	a4,12(s4)
   114d6:	37fd                	addiw	a5,a5,-1
   114d8:	0087c463          	blt	a5,s0,114e0 <alloc_slot+0x408>
   114dc:	fff4079b          	addiw	a5,s0,-1
   114e0:	873e                	mv	a4,a5
   114e2:	0007d363          	bgez	a5,114e8 <alloc_slot+0x410>
   114e6:	4701                	li	a4,0
   114e8:	0007079b          	sext.w	a5,a4
   114ec:	0b8e                	slli	s7,s7,0x3
   114ee:	9bd2                	add	s7,s7,s4
   114f0:	000bb703          	ld	a4,0(s7)
   114f4:	03f97913          	andi	s2,s2,63
   114f8:	091a                	slli	s2,s2,0x6
   114fa:	9722                	add	a4,a4,s0
   114fc:	00ebb023          	sd	a4,0(s7)
   11500:	4709                	li	a4,2
   11502:	00f716bb          	sllw	a3,a4,a5
   11506:	36fd                	addiw	a3,a3,-1
   11508:	cc94                	sw	a3,24(s1)
   1150a:	4c94                	lw	a3,24(s1)
   1150c:	347d                	addiw	s0,s0,-1
   1150e:	0087173b          	sllw	a4,a4,s0
   11512:	9f15                	subw	a4,a4,a3
   11514:	377d                	addiw	a4,a4,-1
   11516:	ccd8                	sw	a4,28(s1)
   11518:	00854703          	lbu	a4,8(a0)
   1151c:	8bfd                	andi	a5,a5,31
   1151e:	e888                	sd	a0,16(s1)
   11520:	9b01                	andi	a4,a4,-32
   11522:	8fd9                	or	a5,a5,a4
   11524:	00f50423          	sb	a5,8(a0)
   11528:	0204d783          	lhu	a5,32(s1)
   1152c:	887d                	andi	s0,s0,31
   1152e:	777d                	lui	a4,0xfffff
   11530:	02046413          	ori	s0,s0,32
   11534:	8ff9                	and	a5,a5,a4
   11536:	00896933          	or	s2,s2,s0
   1153a:	00f96933          	or	s2,s2,a5
   1153e:	4c9c                	lw	a5,24(s1)
   11540:	e104                	sd	s1,0(a0)
   11542:	00399513          	slli	a0,s3,0x3
   11546:	37fd                	addiw	a5,a5,-1
   11548:	9552                	add	a0,a0,s4
   1154a:	03249023          	sh	s2,32(s1)
   1154e:	cc9c                	sw	a5,24(s1)
   11550:	85a6                	mv	a1,s1
   11552:	f80ff0ef          	jal	ra,10cd2 <queue>
   11556:	4501                	li	a0,0
   11558:	bdc1                	j	11428 <alloc_slot+0x350>
   1155a:	00ca8593          	addi	a1,s5,12
   1155e:	852e                	mv	a0,a1
   11560:	e42e                	sd	a1,8(sp)
   11562:	8abff0ef          	jal	ra,10e0c <size_to_class>
   11566:	65a2                	ld	a1,8(sp)
   11568:	8aaa                	mv	s5,a0
   1156a:	b6fff0ef          	jal	ra,110d8 <alloc_slot>
   1156e:	85aa                	mv	a1,a0
   11570:	d40540e3          	bltz	a0,112b0 <alloc_slot+0x1d8>
   11574:	001a9793          	slli	a5,s5,0x1
   11578:	9cbe                	add	s9,s9,a5
   1157a:	0aa9                	addi	s5,s5,10
   1157c:	000cd603          	lhu	a2,0(s9)
   11580:	0a8e                	slli	s5,s5,0x3
   11582:	9ad2                	add	s5,s5,s4
   11584:	00ca2683          	lw	a3,12(s4)
   11588:	000ab503          	ld	a0,0(s5)
   1158c:	0046161b          	slliw	a2,a2,0x4
   11590:	3671                	addiw	a2,a2,-4
   11592:	f98ff0ef          	jal	ra,10d2a <enframe>
   11596:	709c                	ld	a5,32(s1)
   11598:	00c50713          	addi	a4,a0,12
   1159c:	17d2                	slli	a5,a5,0x34
   1159e:	93d1                	srli	a5,a5,0x34
   115a0:	f09c                	sd	a5,32(s1)
   115a2:	ffd54783          	lbu	a5,-3(a0)
   115a6:	8bfd                	andi	a5,a5,31
   115a8:	fc07e793          	ori	a5,a5,-64
   115ac:	fef50ea3          	sb	a5,-3(a0)
   115b0:	4781                	li	a5,0
   115b2:	00070023          	sb	zero,0(a4) # fffffffffffff000 <__BSS_END__+0xfffffffffffe6448>
   115b6:	2785                	addiw	a5,a5,1
   115b8:	9762                	add	a4,a4,s8
   115ba:	fef45ce3          	bge	s0,a5,115b2 <alloc_slot+0x4da>
   115be:	fff4079b          	addiw	a5,s0,-1
   115c2:	b72d                	j	114ec <alloc_slot+0x414>

00000000000115c4 <__libc_malloc_impl>:
   115c4:	77f9                	lui	a5,0xffffe
   115c6:	7139                	addi	sp,sp,-64
   115c8:	17f5                	addi	a5,a5,-3
   115ca:	fc06                	sd	ra,56(sp)
   115cc:	f822                	sd	s0,48(sp)
   115ce:	f426                	sd	s1,40(sp)
   115d0:	f04a                	sd	s2,32(sp)
   115d2:	ec4e                	sd	s3,24(sp)
   115d4:	8385                	srli	a5,a5,0x1
   115d6:	0ca7e163          	bltu	a5,a0,11698 <__libc_malloc_impl+0xd4>
   115da:	000207b7          	lui	a5,0x20
   115de:	17ad                	addi	a5,a5,-21
   115e0:	892a                	mv	s2,a0
   115e2:	0ca7e763          	bltu	a5,a0,116b0 <__libc_malloc_impl+0xec>
   115e6:	827ff0ef          	jal	ra,10e0c <size_to_class>
   115ea:	84aa                	mv	s1,a0
   115ec:	8c1ff0ef          	jal	ra,10eac <rdlock>
   115f0:	00a48793          	addi	a5,s1,10
   115f4:	a6018993          	addi	s3,gp,-1440 # 18260 <__malloc_context>
   115f8:	078e                	slli	a5,a5,0x3
   115fa:	97ce                	add	a5,a5,s3
   115fc:	6380                	ld	s0,0(a5)
   115fe:	e02d                	bnez	s0,11660 <__libc_malloc_impl+0x9c>
   11600:	ffc4879b          	addiw	a5,s1,-4
   11604:	46ed                	li	a3,27
   11606:	4701                	li	a4,0
   11608:	04f6ed63          	bltu	a3,a5,11662 <__libc_malloc_impl+0x9e>
   1160c:	4799                	li	a5,6
   1160e:	04f48a63          	beq	s1,a5,11662 <__libc_malloc_impl+0x9e>
   11612:	0014f793          	andi	a5,s1,1
   11616:	e7b1                	bnez	a5,11662 <__libc_malloc_impl+0x9e>
   11618:	03a48793          	addi	a5,s1,58
   1161c:	078e                	slli	a5,a5,0x3
   1161e:	97ce                	add	a5,a5,s3
   11620:	639c                	ld	a5,0(a5)
   11622:	e3a1                	bnez	a5,11662 <__libc_malloc_impl+0x9e>
   11624:	0014e793          	ori	a5,s1,1
   11628:	2781                	sext.w	a5,a5
   1162a:	03a78713          	addi	a4,a5,58 # 2003a <__BSS_END__+0x7482>
   1162e:	070e                	slli	a4,a4,0x3
   11630:	974e                	add	a4,a4,s3
   11632:	6314                	ld	a3,0(a4)
   11634:	00a78713          	addi	a4,a5,10
   11638:	070e                	slli	a4,a4,0x3
   1163a:	974e                	add	a4,a4,s3
   1163c:	6318                	ld	a4,0(a4)
   1163e:	c709                	beqz	a4,11648 <__libc_malloc_impl+0x84>
   11640:	4f10                	lw	a2,24(a4)
   11642:	e601                	bnez	a2,1164a <__libc_malloc_impl+0x86>
   11644:	4f58                	lw	a4,28(a4)
   11646:	e311                	bnez	a4,1164a <__libc_malloc_impl+0x86>
   11648:	068d                	addi	a3,a3,3
   1164a:	4731                	li	a4,12
   1164c:	00d76363          	bltu	a4,a3,11652 <__libc_malloc_impl+0x8e>
   11650:	84be                	mv	s1,a5
   11652:	00a48793          	addi	a5,s1,10
   11656:	078e                	slli	a5,a5,0x3
   11658:	97ce                	add	a5,a5,s3
   1165a:	6380                	ld	s0,0(a5)
   1165c:	4701                	li	a4,0
   1165e:	c011                	beqz	s0,11662 <__libc_malloc_impl+0x9e>
   11660:	4c18                	lw	a4,24(s0)
   11662:	40e007bb          	negw	a5,a4
   11666:	8ff9                	and	a5,a5,a4
   11668:	2781                	sext.w	a5,a5
   1166a:	0c078c63          	beqz	a5,11742 <__libc_malloc_impl+0x17e>
   1166e:	9f1d                	subw	a4,a4,a5
   11670:	cc18                	sw	a4,24(s0)
   11672:	40f0073b          	negw	a4,a5
   11676:	8ff9                	and	a5,a5,a4
   11678:	076be737          	lui	a4,0x76be
   1167c:	6297071b          	addiw	a4,a4,1577
   11680:	02e787bb          	mulw	a5,a5,a4
   11684:	00004717          	auipc	a4,0x4
   11688:	6fc70713          	addi	a4,a4,1788 # 15d80 <debruijn32.0>
   1168c:	01b7d79b          	srliw	a5,a5,0x1b
   11690:	97ba                	add	a5,a5,a4
   11692:	0007c583          	lbu	a1,0(a5)
   11696:	a051                	j	1171a <__libc_malloc_impl+0x156>
   11698:	0cc020ef          	jal	ra,13764 <__errno_location>
   1169c:	47b1                	li	a5,12
   1169e:	c11c                	sw	a5,0(a0)
   116a0:	70e2                	ld	ra,56(sp)
   116a2:	7442                	ld	s0,48(sp)
   116a4:	74a2                	ld	s1,40(sp)
   116a6:	7902                	ld	s2,32(sp)
   116a8:	69e2                	ld	s3,24(sp)
   116aa:	4501                	li	a0,0
   116ac:	6121                	addi	sp,sp,64
   116ae:	8082                	ret
   116b0:	01450993          	addi	s3,a0,20
   116b4:	4781                	li	a5,0
   116b6:	577d                	li	a4,-1
   116b8:	02200693          	li	a3,34
   116bc:	460d                	li	a2,3
   116be:	85ce                	mv	a1,s3
   116c0:	4501                	li	a0,0
   116c2:	1f0000ef          	jal	ra,118b2 <__mmap>
   116c6:	57fd                	li	a5,-1
   116c8:	84aa                	mv	s1,a0
   116ca:	fcf50be3          	beq	a0,a5,116a0 <__libc_malloc_impl+0xdc>
   116ce:	fdeff0ef          	jal	ra,10eac <rdlock>
   116d2:	feaff0ef          	jal	ra,10ebc <step_seq>
   116d6:	82dff0ef          	jal	ra,10f02 <__malloc_alloc_meta>
   116da:	842a                	mv	s0,a0
   116dc:	e911                	bnez	a0,116f0 <__libc_malloc_impl+0x12c>
   116de:	e0018513          	addi	a0,gp,-512 # 18600 <__malloc_lock>
   116e2:	61f010ef          	jal	ra,13500 <__unlock>
   116e6:	85ce                	mv	a1,s3
   116e8:	8526                	mv	a0,s1
   116ea:	278000ef          	jal	ra,11962 <__munmap>
   116ee:	bf4d                	j	116a0 <__libc_malloc_impl+0xdc>
   116f0:	6705                	lui	a4,0x1
   116f2:	01370793          	addi	a5,a4,19 # 1013 <exit-0xf10d>
   116f6:	97ca                	add	a5,a5,s2
   116f8:	83b1                	srli	a5,a5,0xc
   116fa:	1701                	addi	a4,a4,-32
   116fc:	e904                	sd	s1,16(a0)
   116fe:	07b2                	slli	a5,a5,0xc
   11700:	e088                	sd	a0,0(s1)
   11702:	8fd9                	or	a5,a5,a4
   11704:	a6018713          	addi	a4,gp,-1440 # 18260 <__malloc_context>
   11708:	f11c                	sd	a5,32(a0)
   1170a:	475c                	lw	a5,12(a4)
   1170c:	00052e23          	sw	zero,28(a0)
   11710:	00052c23          	sw	zero,24(a0)
   11714:	2785                	addiw	a5,a5,1
   11716:	c75c                	sw	a5,12(a4)
   11718:	4581                	li	a1,0
   1171a:	a6c1a683          	lw	a3,-1428(gp) # 1826c <__malloc_context+0xc>
   1171e:	e0018513          	addi	a0,gp,-512 # 18600 <__malloc_lock>
   11722:	e42e                	sd	a1,8(sp)
   11724:	e036                	sd	a3,0(sp)
   11726:	5db010ef          	jal	ra,13500 <__unlock>
   1172a:	8522                	mv	a0,s0
   1172c:	7442                	ld	s0,48(sp)
   1172e:	6682                	ld	a3,0(sp)
   11730:	65a2                	ld	a1,8(sp)
   11732:	70e2                	ld	ra,56(sp)
   11734:	74a2                	ld	s1,40(sp)
   11736:	69e2                	ld	s3,24(sp)
   11738:	864a                	mv	a2,s2
   1173a:	7902                	ld	s2,32(sp)
   1173c:	6121                	addi	sp,sp,64
   1173e:	decff06f          	j	10d2a <enframe>
   11742:	85ca                	mv	a1,s2
   11744:	8526                	mv	a0,s1
   11746:	993ff0ef          	jal	ra,110d8 <alloc_slot>
   1174a:	85aa                	mv	a1,a0
   1174c:	00055763          	bgez	a0,1175a <__libc_malloc_impl+0x196>
   11750:	e0018513          	addi	a0,gp,-512 # 18600 <__malloc_lock>
   11754:	5ad010ef          	jal	ra,13500 <__unlock>
   11758:	b7a1                	j	116a0 <__libc_malloc_impl+0xdc>
   1175a:	04a9                	addi	s1,s1,10
   1175c:	048e                	slli	s1,s1,0x3
   1175e:	99a6                	add	s3,s3,s1
   11760:	0009b403          	ld	s0,0(s3)
   11764:	bf5d                	j	1171a <__libc_malloc_impl+0x156>

0000000000011766 <__malloc_allzerop>:
   11766:	00f57793          	andi	a5,a0,15
   1176a:	c781                	beqz	a5,11772 <__malloc_allzerop+0xc>
   1176c:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11770:	9002                	ebreak
   11772:	ffd54603          	lbu	a2,-3(a0)
   11776:	ffc54783          	lbu	a5,-4(a0)
   1177a:	ffe55703          	lhu	a4,-2(a0)
   1177e:	01f67813          	andi	a6,a2,31
   11782:	8a7d                	andi	a2,a2,31
   11784:	cf89                	beqz	a5,1179e <__malloc_allzerop+0x38>
   11786:	c701                	beqz	a4,1178e <__malloc_allzerop+0x28>
   11788:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   1178c:	9002                	ebreak
   1178e:	ff852703          	lw	a4,-8(a0)
   11792:	67c1                	lui	a5,0x10
   11794:	00f75563          	bge	a4,a5,1179e <__malloc_allzerop+0x38>
   11798:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   1179c:	9002                	ebreak
   1179e:	0047179b          	slliw	a5,a4,0x4
   117a2:	8d1d                	sub	a0,a0,a5
   117a4:	ff053683          	ld	a3,-16(a0)
   117a8:	ff050793          	addi	a5,a0,-16
   117ac:	6a8c                	ld	a1,16(a3)
   117ae:	00b78563          	beq	a5,a1,117b8 <__malloc_allzerop+0x52>
   117b2:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   117b6:	9002                	ebreak
   117b8:	729c                	ld	a5,32(a3)
   117ba:	01f7f593          	andi	a1,a5,31
   117be:	00c5d563          	bge	a1,a2,117c8 <__malloc_allzerop+0x62>
   117c2:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   117c6:	9002                	ebreak
   117c8:	4e8c                	lw	a1,24(a3)
   117ca:	00c5d5bb          	srlw	a1,a1,a2
   117ce:	8985                	andi	a1,a1,1
   117d0:	c581                	beqz	a1,117d8 <__malloc_allzerop+0x72>
   117d2:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   117d6:	9002                	ebreak
   117d8:	4ecc                	lw	a1,28(a3)
   117da:	00c5d63b          	srlw	a2,a1,a2
   117de:	8a05                	andi	a2,a2,1
   117e0:	c601                	beqz	a2,117e8 <__malloc_allzerop+0x82>
   117e2:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   117e6:	9002                	ebreak
   117e8:	767d                	lui	a2,0xfffff
   117ea:	8e75                	and	a2,a2,a3
   117ec:	620c                	ld	a1,0(a2)
   117ee:	a601b603          	ld	a2,-1440(gp) # 18260 <__malloc_context>
   117f2:	00c58563          	beq	a1,a2,117fc <__malloc_allzerop+0x96>
   117f6:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   117fa:	9002                	ebreak
   117fc:	1141                	addi	sp,sp,-16
   117fe:	e022                	sd	s0,0(sp)
   11800:	0067d413          	srli	s0,a5,0x6
   11804:	e406                	sd	ra,8(sp)
   11806:	03f47413          	andi	s0,s0,63
   1180a:	02f00613          	li	a2,47
   1180e:	02866863          	bltu	a2,s0,1183e <__malloc_allzerop+0xd8>
   11812:	00141593          	slli	a1,s0,0x1
   11816:	00004617          	auipc	a2,0x4
   1181a:	50a60613          	addi	a2,a2,1290 # 15d20 <__malloc_size_classes>
   1181e:	962e                	add	a2,a2,a1
   11820:	00065603          	lhu	a2,0(a2)
   11824:	02c8053b          	mulw	a0,a6,a2
   11828:	00a75563          	bge	a4,a0,11832 <__malloc_allzerop+0xcc>
   1182c:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11830:	9002                	ebreak
   11832:	9e29                	addw	a2,a2,a0
   11834:	00c74f63          	blt	a4,a2,11852 <__malloc_allzerop+0xec>
   11838:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   1183c:	9002                	ebreak
   1183e:	6605                	lui	a2,0x1
   11840:	fc060613          	addi	a2,a2,-64 # fc0 <exit-0xf160>
   11844:	00c7f5b3          	and	a1,a5,a2
   11848:	00c58563          	beq	a1,a2,11852 <__malloc_allzerop+0xec>
   1184c:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11850:	9002                	ebreak
   11852:	767d                	lui	a2,0xfffff
   11854:	8e7d                	and	a2,a2,a5
   11856:	ca09                	beqz	a2,11868 <__malloc_allzerop+0x102>
   11858:	83b1                	srli	a5,a5,0xc
   1185a:	07a2                	slli	a5,a5,0x8
   1185c:	17fd                	addi	a5,a5,-1
   1185e:	00e7f563          	bgeu	a5,a4,11868 <__malloc_allzerop+0x102>
   11862:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11866:	9002                	ebreak
   11868:	02f00793          	li	a5,47
   1186c:	4505                	li	a0,1
   1186e:	0287e163          	bltu	a5,s0,11890 <__malloc_allzerop+0x12a>
   11872:	8536                	mv	a0,a3
   11874:	c86ff0ef          	jal	ra,10cfa <get_stride>
   11878:	0406                	slli	s0,s0,0x1
   1187a:	00004797          	auipc	a5,0x4
   1187e:	4a678793          	addi	a5,a5,1190 # 15d20 <__malloc_size_classes>
   11882:	97a2                	add	a5,a5,s0
   11884:	0007d783          	lhu	a5,0(a5)
   11888:	0047979b          	slliw	a5,a5,0x4
   1188c:	00f53533          	sltu	a0,a0,a5
   11890:	60a2                	ld	ra,8(sp)
   11892:	6402                	ld	s0,0(sp)
   11894:	0141                	addi	sp,sp,16
   11896:	8082                	ret

0000000000011898 <__madvise>:
   11898:	1141                	addi	sp,sp,-16
   1189a:	e406                	sd	ra,8(sp)
   1189c:	0e900893          	li	a7,233
   118a0:	00000073          	ecall
   118a4:	70b010ef          	jal	ra,137ae <__syscall_ret>
   118a8:	60a2                	ld	ra,8(sp)
   118aa:	2501                	sext.w	a0,a0
   118ac:	0141                	addi	sp,sp,16
   118ae:	8082                	ret

00000000000118b0 <__vm_wait>:
   118b0:	8082                	ret

00000000000118b2 <__mmap>:
   118b2:	7139                	addi	sp,sp,-64
   118b4:	f822                	sd	s0,48(sp)
   118b6:	fc06                	sd	ra,56(sp)
   118b8:	8436                	mv	s0,a3
   118ba:	f426                	sd	s1,40(sp)
   118bc:	03479693          	slli	a3,a5,0x34
   118c0:	ca99                	beqz	a3,118d6 <__mmap+0x24>
   118c2:	6a3010ef          	jal	ra,13764 <__errno_location>
   118c6:	47d9                	li	a5,22
   118c8:	70e2                	ld	ra,56(sp)
   118ca:	7442                	ld	s0,48(sp)
   118cc:	c11c                	sw	a5,0(a0)
   118ce:	74a2                	ld	s1,40(sp)
   118d0:	557d                	li	a0,-1
   118d2:	6121                	addi	sp,sp,64
   118d4:	8082                	ret
   118d6:	56f5                	li	a3,-3
   118d8:	8285                	srli	a3,a3,0x1
   118da:	00b6f663          	bgeu	a3,a1,118e6 <__mmap+0x34>
   118de:	687010ef          	jal	ra,13764 <__errno_location>
   118e2:	47b1                	li	a5,12
   118e4:	b7d5                	j	118c8 <__mmap+0x16>
   118e6:	01047693          	andi	a3,s0,16
   118ea:	84aa                	mv	s1,a0
   118ec:	ca99                	beqz	a3,11902 <__mmap+0x50>
   118ee:	ec3e                	sd	a5,24(sp)
   118f0:	e83a                	sd	a4,16(sp)
   118f2:	e432                	sd	a2,8(sp)
   118f4:	e02e                	sd	a1,0(sp)
   118f6:	fbbff0ef          	jal	ra,118b0 <__vm_wait>
   118fa:	67e2                	ld	a5,24(sp)
   118fc:	6742                	ld	a4,16(sp)
   118fe:	6622                	ld	a2,8(sp)
   11900:	6582                	ld	a1,0(sp)
   11902:	0de00893          	li	a7,222
   11906:	8526                	mv	a0,s1
   11908:	86a2                	mv	a3,s0
   1190a:	00000073          	ecall
   1190e:	57fd                	li	a5,-1
   11910:	00f51a63          	bne	a0,a5,11924 <__mmap+0x72>
   11914:	e881                	bnez	s1,11924 <__mmap+0x72>
   11916:	03047413          	andi	s0,s0,48
   1191a:	02000793          	li	a5,32
   1191e:	00f41363          	bne	s0,a5,11924 <__mmap+0x72>
   11922:	5551                	li	a0,-12
   11924:	7442                	ld	s0,48(sp)
   11926:	70e2                	ld	ra,56(sp)
   11928:	74a2                	ld	s1,40(sp)
   1192a:	6121                	addi	sp,sp,64
   1192c:	6830106f          	j	137ae <__syscall_ret>

0000000000011930 <__mprotect>:
   11930:	9f81b703          	ld	a4,-1544(gp) # 181f8 <__libc+0x30>
   11934:	40e006b3          	neg	a3,a4
   11938:	177d                	addi	a4,a4,-1
   1193a:	87aa                	mv	a5,a0
   1193c:	972e                	add	a4,a4,a1
   1193e:	00e785b3          	add	a1,a5,a4
   11942:	1141                	addi	sp,sp,-16
   11944:	8d75                	and	a0,a0,a3
   11946:	8df5                	and	a1,a1,a3
   11948:	e406                	sd	ra,8(sp)
   1194a:	0e200893          	li	a7,226
   1194e:	8d89                	sub	a1,a1,a0
   11950:	00000073          	ecall
   11954:	65b010ef          	jal	ra,137ae <__syscall_ret>
   11958:	60a2                	ld	ra,8(sp)
   1195a:	2501                	sext.w	a0,a0
   1195c:	0141                	addi	sp,sp,16
   1195e:	8082                	ret

0000000000011960 <dummy>:
   11960:	8082                	ret

0000000000011962 <__munmap>:
   11962:	1101                	addi	sp,sp,-32
   11964:	ec06                	sd	ra,24(sp)
   11966:	e42a                	sd	a0,8(sp)
   11968:	e02e                	sd	a1,0(sp)
   1196a:	f47ff0ef          	jal	ra,118b0 <__vm_wait>
   1196e:	6522                	ld	a0,8(sp)
   11970:	6582                	ld	a1,0(sp)
   11972:	0d700893          	li	a7,215
   11976:	00000073          	ecall
   1197a:	635010ef          	jal	ra,137ae <__syscall_ret>
   1197e:	60e2                	ld	ra,24(sp)
   11980:	2501                	sext.w	a0,a0
   11982:	6105                	addi	sp,sp,32
   11984:	8082                	ret

0000000000011986 <printf>:
   11986:	711d                	addi	sp,sp,-96
   11988:	f42e                	sd	a1,40(sp)
   1198a:	f832                	sd	a2,48(sp)
   1198c:	85aa                	mv	a1,a0
   1198e:	1030                	addi	a2,sp,40
   11990:	00006517          	auipc	a0,0x6
   11994:	67050513          	addi	a0,a0,1648 # 18000 <__stdout_FILE>
   11998:	ec06                	sd	ra,24(sp)
   1199a:	fc36                	sd	a3,56(sp)
   1199c:	e0ba                	sd	a4,64(sp)
   1199e:	e4be                	sd	a5,72(sp)
   119a0:	e8c2                	sd	a6,80(sp)
   119a2:	ecc6                	sd	a7,88(sp)
   119a4:	e432                	sd	a2,8(sp)
   119a6:	438010ef          	jal	ra,12dde <vfprintf>
   119aa:	60e2                	ld	ra,24(sp)
   119ac:	6125                	addi	sp,sp,96
   119ae:	8082                	ret

00000000000119b0 <pop_arg>:
   119b0:	35dd                	addiw	a1,a1,-9
   119b2:	0005871b          	sext.w	a4,a1
   119b6:	47c5                	li	a5,17
   119b8:	0ae7e263          	bltu	a5,a4,11a5c <pop_arg+0xac>
   119bc:	02059793          	slli	a5,a1,0x20
   119c0:	01e7d593          	srli	a1,a5,0x1e
   119c4:	00004797          	auipc	a5,0x4
   119c8:	40078793          	addi	a5,a5,1024 # 15dc4 <small_cnt_tab+0x1c>
   119cc:	95be                	add	a1,a1,a5
   119ce:	4198                	lw	a4,0(a1)
   119d0:	1141                	addi	sp,sp,-16
   119d2:	e022                	sd	s0,0(sp)
   119d4:	973e                	add	a4,a4,a5
   119d6:	e406                	sd	ra,8(sp)
   119d8:	621c                	ld	a5,0(a2)
   119da:	842a                	mv	s0,a0
   119dc:	8702                	jr	a4
   119de:	00878713          	addi	a4,a5,8
   119e2:	439c                	lw	a5,0(a5)
   119e4:	e218                	sd	a4,0(a2)
   119e6:	e01c                	sd	a5,0(s0)
   119e8:	60a2                	ld	ra,8(sp)
   119ea:	6402                	ld	s0,0(sp)
   119ec:	0141                	addi	sp,sp,16
   119ee:	8082                	ret
   119f0:	00878713          	addi	a4,a5,8
   119f4:	e218                	sd	a4,0(a2)
   119f6:	0007e783          	lwu	a5,0(a5)
   119fa:	b7f5                	j	119e6 <pop_arg+0x36>
   119fc:	00878713          	addi	a4,a5,8
   11a00:	e218                	sd	a4,0(a2)
   11a02:	00079783          	lh	a5,0(a5)
   11a06:	b7c5                	j	119e6 <pop_arg+0x36>
   11a08:	00878713          	addi	a4,a5,8
   11a0c:	e218                	sd	a4,0(a2)
   11a0e:	0007d783          	lhu	a5,0(a5)
   11a12:	bfd1                	j	119e6 <pop_arg+0x36>
   11a14:	00878713          	addi	a4,a5,8
   11a18:	e218                	sd	a4,0(a2)
   11a1a:	00078783          	lb	a5,0(a5)
   11a1e:	b7e1                	j	119e6 <pop_arg+0x36>
   11a20:	00878713          	addi	a4,a5,8
   11a24:	e218                	sd	a4,0(a2)
   11a26:	0007c783          	lbu	a5,0(a5)
   11a2a:	bf75                	j	119e6 <pop_arg+0x36>
   11a2c:	00878713          	addi	a4,a5,8
   11a30:	e218                	sd	a4,0(a2)
   11a32:	639c                	ld	a5,0(a5)
   11a34:	bf4d                	j	119e6 <pop_arg+0x36>
   11a36:	2388                	fld	fa0,0(a5)
   11a38:	00878713          	addi	a4,a5,8
   11a3c:	e218                	sd	a4,0(a2)
   11a3e:	174040ef          	jal	ra,15bb2 <__extenddftf2>
   11a42:	e008                	sd	a0,0(s0)
   11a44:	e40c                	sd	a1,8(s0)
   11a46:	b74d                	j	119e8 <pop_arg+0x38>
   11a48:	07bd                	addi	a5,a5,15
   11a4a:	9bc1                	andi	a5,a5,-16
   11a4c:	01078713          	addi	a4,a5,16
   11a50:	e218                	sd	a4,0(a2)
   11a52:	6398                	ld	a4,0(a5)
   11a54:	679c                	ld	a5,8(a5)
   11a56:	e118                	sd	a4,0(a0)
   11a58:	e51c                	sd	a5,8(a0)
   11a5a:	b779                	j	119e8 <pop_arg+0x38>
   11a5c:	8082                	ret

0000000000011a5e <fmt_u>:
   11a5e:	87aa                	mv	a5,a0
   11a60:	46a9                	li	a3,10
   11a62:	852e                	mv	a0,a1
   11a64:	e391                	bnez	a5,11a68 <fmt_u+0xa>
   11a66:	8082                	ret
   11a68:	02d7f733          	remu	a4,a5,a3
   11a6c:	157d                	addi	a0,a0,-1
   11a6e:	0307071b          	addiw	a4,a4,48
   11a72:	02d7d7b3          	divu	a5,a5,a3
   11a76:	00e50023          	sb	a4,0(a0)
   11a7a:	b7ed                	j	11a64 <fmt_u+0x6>

0000000000011a7c <getint>:
   11a7c:	0cccd637          	lui	a2,0xcccd
   11a80:	800005b7          	lui	a1,0x80000
   11a84:	86aa                	mv	a3,a0
   11a86:	4325                	li	t1,9
   11a88:	4501                	li	a0,0
   11a8a:	ccc60613          	addi	a2,a2,-820 # ccccccc <__BSS_END__+0xccb4114>
   11a8e:	5e59                	li	t3,-10
   11a90:	fff5c593          	not	a1,a1
   11a94:	6298                	ld	a4,0(a3)
   11a96:	00074783          	lbu	a5,0(a4)
   11a9a:	fd07881b          	addiw	a6,a5,-48
   11a9e:	87c2                	mv	a5,a6
   11aa0:	01037363          	bgeu	t1,a6,11aa6 <getint+0x2a>
   11aa4:	8082                	ret
   11aa6:	00a66e63          	bltu	a2,a0,11ac2 <getint+0x46>
   11aaa:	02ae08bb          	mulw	a7,t3,a0
   11aae:	557d                	li	a0,-1
   11ab0:	00b88ebb          	addw	t4,a7,a1
   11ab4:	010ec463          	blt	t4,a6,11abc <getint+0x40>
   11ab8:	4117853b          	subw	a0,a5,a7
   11abc:	0705                	addi	a4,a4,1
   11abe:	e298                	sd	a4,0(a3)
   11ac0:	bfd1                	j	11a94 <getint+0x18>
   11ac2:	557d                	li	a0,-1
   11ac4:	bfe5                	j	11abc <getint+0x40>

0000000000011ac6 <out>:
   11ac6:	87aa                	mv	a5,a0
   11ac8:	4398                	lw	a4,0(a5)
   11aca:	852e                	mv	a0,a1
   11acc:	85b2                	mv	a1,a2
   11ace:	02077713          	andi	a4,a4,32
   11ad2:	e701                	bnez	a4,11ada <out+0x14>
   11ad4:	863e                	mv	a2,a5
   11ad6:	7670106f          	j	13a3c <__fwritex>
   11ada:	8082                	ret

0000000000011adc <pad>:
   11adc:	67c9                	lui	a5,0x12
   11ade:	8f7d                	and	a4,a4,a5
   11ae0:	eb35                	bnez	a4,11b54 <pad+0x78>
   11ae2:	06c6d963          	bge	a3,a2,11b54 <pad+0x78>
   11ae6:	7169                	addi	sp,sp,-304
   11ae8:	f222                	sd	s0,288(sp)
   11aea:	ee26                	sd	s1,280(sp)
   11aec:	ea4a                	sd	s2,272(sp)
   11aee:	40d604bb          	subw	s1,a2,a3
   11af2:	f606                	sd	ra,296(sp)
   11af4:	e64e                	sd	s3,264(sp)
   11af6:	e252                	sd	s4,256(sp)
   11af8:	10000793          	li	a5,256
   11afc:	892a                	mv	s2,a0
   11afe:	8426                	mv	s0,s1
   11b00:	0004861b          	sext.w	a2,s1
   11b04:	0097d463          	bge	a5,s1,11b0c <pad+0x30>
   11b08:	10000613          	li	a2,256
   11b0c:	898a                	mv	s3,sp
   11b0e:	854e                	mv	a0,s3
   11b10:	029010ef          	jal	ra,13338 <memset>
   11b14:	0ff00a13          	li	s4,255
   11b18:	029a4563          	blt	s4,s1,11b42 <pad+0x66>
   11b1c:	0084561b          	srliw	a2,s0,0x8
   11b20:	f0000793          	li	a5,-256
   11b24:	02f6063b          	mulw	a2,a2,a5
   11b28:	85ce                	mv	a1,s3
   11b2a:	854a                	mv	a0,s2
   11b2c:	9e21                	addw	a2,a2,s0
   11b2e:	f99ff0ef          	jal	ra,11ac6 <out>
   11b32:	70b2                	ld	ra,296(sp)
   11b34:	7412                	ld	s0,288(sp)
   11b36:	64f2                	ld	s1,280(sp)
   11b38:	6952                	ld	s2,272(sp)
   11b3a:	69b2                	ld	s3,264(sp)
   11b3c:	6a12                	ld	s4,256(sp)
   11b3e:	6155                	addi	sp,sp,304
   11b40:	8082                	ret
   11b42:	10000613          	li	a2,256
   11b46:	85ce                	mv	a1,s3
   11b48:	854a                	mv	a0,s2
   11b4a:	f7dff0ef          	jal	ra,11ac6 <out>
   11b4e:	f004849b          	addiw	s1,s1,-256
   11b52:	b7d9                	j	11b18 <pad+0x3c>
   11b54:	8082                	ret

0000000000011b56 <fmt_fp>:
   11b56:	7119                	addi	sp,sp,-128
   11b58:	72f9                	lui	t0,0xffffe
   11b5a:	f8a2                	sd	s0,112(sp)
   11b5c:	2c028293          	addi	t0,t0,704 # ffffffffffffe2c0 <__BSS_END__+0xfffffffffffe5708>
   11b60:	843a                	mv	s0,a4
   11b62:	6709                	lui	a4,0x2
   11b64:	f4a6                	sd	s1,104(sp)
   11b66:	f0ca                	sd	s2,96(sp)
   11b68:	ecce                	sd	s3,88(sp)
   11b6a:	e0da                	sd	s6,64(sp)
   11b6c:	f862                	sd	s8,48(sp)
   11b6e:	f466                	sd	s9,40(sp)
   11b70:	fc86                	sd	ra,120(sp)
   11b72:	e8d2                	sd	s4,80(sp)
   11b74:	e4d6                	sd	s5,72(sp)
   11b76:	fc5e                	sd	s7,56(sp)
   11b78:	f06a                	sd	s10,32(sp)
   11b7a:	ec6e                	sd	s11,24(sp)
   11b7c:	89be                	mv	s3,a5
   11b7e:	9116                	add	sp,sp,t0
   11b80:	77f9                	lui	a5,0xffffe
   11b82:	d1070713          	addi	a4,a4,-752 # 1d10 <exit-0xe410>
   11b86:	973e                	add	a4,a4,a5
   11b88:	009c                	addi	a5,sp,64
   11b8a:	84aa                	mv	s1,a0
   11b8c:	8cae                	mv	s9,a1
   11b8e:	97ba                	add	a5,a5,a4
   11b90:	852e                	mv	a0,a1
   11b92:	85b2                	mv	a1,a2
   11b94:	8c32                	mv	s8,a2
   11b96:	8936                	mv	s2,a3
   11b98:	8b42                	mv	s6,a6
   11b9a:	2e07ae23          	sw	zero,764(a5) # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe5744>
   11b9e:	46d010ef          	jal	ra,1380a <__signbitl>
   11ba2:	c961                	beqz	a0,11c72 <fmt_fp+0x11c>
   11ba4:	57fd                	li	a5,-1
   11ba6:	17fe                	slli	a5,a5,0x3f
   11ba8:	00fc4c33          	xor	s8,s8,a5
   11bac:	4a05                	li	s4,1
   11bae:	00004a97          	auipc	s5,0x4
   11bb2:	262a8a93          	addi	s5,s5,610 # 15e10 <small_cnt_tab+0x68>
   11bb6:	8566                	mv	a0,s9
   11bb8:	85e2                	mv	a1,s8
   11bba:	427010ef          	jal	ra,137e0 <__fpclassifyl>
   11bbe:	4785                	li	a5,1
   11bc0:	0ea7c363          	blt	a5,a0,11ca6 <fmt_fp+0x150>
   11bc4:	020b7b13          	andi	s6,s6,32
   11bc8:	00004b97          	auipc	s7,0x4
   11bcc:	260b8b93          	addi	s7,s7,608 # 15e28 <small_cnt_tab+0x80>
   11bd0:	000b1663          	bnez	s6,11bdc <fmt_fp+0x86>
   11bd4:	00004b97          	auipc	s7,0x4
   11bd8:	25cb8b93          	addi	s7,s7,604 # 15e30 <small_cnt_tab+0x88>
   11bdc:	8666                	mv	a2,s9
   11bde:	86e2                	mv	a3,s8
   11be0:	8566                	mv	a0,s9
   11be2:	85e2                	mv	a1,s8
   11be4:	44b020ef          	jal	ra,1482e <__eqtf2>
   11be8:	c919                	beqz	a0,11bfe <fmt_fp+0xa8>
   11bea:	00004b97          	auipc	s7,0x4
   11bee:	256b8b93          	addi	s7,s7,598 # 15e40 <small_cnt_tab+0x98>
   11bf2:	000b1663          	bnez	s6,11bfe <fmt_fp+0xa8>
   11bf6:	00004b97          	auipc	s7,0x4
   11bfa:	242b8b93          	addi	s7,s7,578 # 15e38 <small_cnt_tab+0x90>
   11bfe:	7741                	lui	a4,0xffff0
   11c00:	003a0b1b          	addiw	s6,s4,3
   11c04:	177d                	addi	a4,a4,-1
   11c06:	00e9f733          	and	a4,s3,a4
   11c0a:	86da                	mv	a3,s6
   11c0c:	864a                	mv	a2,s2
   11c0e:	02000593          	li	a1,32
   11c12:	8526                	mv	a0,s1
   11c14:	ec9ff0ef          	jal	ra,11adc <pad>
   11c18:	8652                	mv	a2,s4
   11c1a:	85d6                	mv	a1,s5
   11c1c:	8526                	mv	a0,s1
   11c1e:	ea9ff0ef          	jal	ra,11ac6 <out>
   11c22:	460d                	li	a2,3
   11c24:	85de                	mv	a1,s7
   11c26:	8526                	mv	a0,s1
   11c28:	e9fff0ef          	jal	ra,11ac6 <out>
   11c2c:	6709                	lui	a4,0x2
   11c2e:	00e9c733          	xor	a4,s3,a4
   11c32:	86da                	mv	a3,s6
   11c34:	864a                	mv	a2,s2
   11c36:	02000593          	li	a1,32
   11c3a:	8526                	mv	a0,s1
   11c3c:	845a                	mv	s0,s6
   11c3e:	e9fff0ef          	jal	ra,11adc <pad>
   11c42:	012b5363          	bge	s6,s2,11c48 <fmt_fp+0xf2>
   11c46:	844a                	mv	s0,s2
   11c48:	0004051b          	sext.w	a0,s0
   11c4c:	6289                	lui	t0,0x2
   11c4e:	d4028293          	addi	t0,t0,-704 # 1d40 <exit-0xe3e0>
   11c52:	9116                	add	sp,sp,t0
   11c54:	70e6                	ld	ra,120(sp)
   11c56:	7446                	ld	s0,112(sp)
   11c58:	74a6                	ld	s1,104(sp)
   11c5a:	7906                	ld	s2,96(sp)
   11c5c:	69e6                	ld	s3,88(sp)
   11c5e:	6a46                	ld	s4,80(sp)
   11c60:	6aa6                	ld	s5,72(sp)
   11c62:	6b06                	ld	s6,64(sp)
   11c64:	7be2                	ld	s7,56(sp)
   11c66:	7c42                	ld	s8,48(sp)
   11c68:	7ca2                	ld	s9,40(sp)
   11c6a:	7d02                	ld	s10,32(sp)
   11c6c:	6de2                	ld	s11,24(sp)
   11c6e:	6109                	addi	sp,sp,128
   11c70:	8082                	ret
   11c72:	00b9d713          	srli	a4,s3,0xb
   11c76:	8b05                	andi	a4,a4,1
   11c78:	0009879b          	sext.w	a5,s3
   11c7c:	eb09                	bnez	a4,11c8e <fmt_fp+0x138>
   11c7e:	8b85                	andi	a5,a5,1
   11c80:	ef89                	bnez	a5,11c9a <fmt_fp+0x144>
   11c82:	8a2a                	mv	s4,a0
   11c84:	00004a97          	auipc	s5,0x4
   11c88:	18da8a93          	addi	s5,s5,397 # 15e11 <small_cnt_tab+0x69>
   11c8c:	b72d                	j	11bb6 <fmt_fp+0x60>
   11c8e:	4a05                	li	s4,1
   11c90:	00004a97          	auipc	s5,0x4
   11c94:	183a8a93          	addi	s5,s5,387 # 15e13 <small_cnt_tab+0x6b>
   11c98:	bf39                	j	11bb6 <fmt_fp+0x60>
   11c9a:	4a05                	li	s4,1
   11c9c:	00004a97          	auipc	s5,0x4
   11ca0:	17aa8a93          	addi	s5,s5,378 # 15e16 <small_cnt_tab+0x6e>
   11ca4:	bf09                	j	11bb6 <fmt_fp+0x60>
   11ca6:	7d79                	lui	s10,0xffffe
   11ca8:	6b89                	lui	s7,0x2
   11caa:	2fcd0613          	addi	a2,s10,764 # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe5744>
   11cae:	d10b8793          	addi	a5,s7,-752 # 1d10 <exit-0xe410>
   11cb2:	97b2                	add	a5,a5,a2
   11cb4:	0098                	addi	a4,sp,64
   11cb6:	00e78633          	add	a2,a5,a4
   11cba:	8566                	mv	a0,s9
   11cbc:	85e2                	mv	a1,s8
   11cbe:	353010ef          	jal	ra,13810 <frexpl>
   11cc2:	862a                	mv	a2,a0
   11cc4:	86ae                	mv	a3,a1
   11cc6:	14c020ef          	jal	ra,13e12 <__addtf3>
   11cca:	4601                	li	a2,0
   11ccc:	4681                	li	a3,0
   11cce:	8caa                	mv	s9,a0
   11cd0:	8c2e                	mv	s8,a1
   11cd2:	e82a                	sd	a0,16(sp)
   11cd4:	e02e                	sd	a1,0(sp)
   11cd6:	359020ef          	jal	ra,1482e <__eqtf2>
   11cda:	87e2                	mv	a5,s8
   11cdc:	8766                	mv	a4,s9
   11cde:	cd01                	beqz	a0,11cf6 <fmt_fp+0x1a0>
   11ce0:	d10b8693          	addi	a3,s7,-752
   11ce4:	96ea                	add	a3,a3,s10
   11ce6:	0090                	addi	a2,sp,64
   11ce8:	00c68d33          	add	s10,a3,a2
   11cec:	2fcd2683          	lw	a3,764(s10)
   11cf0:	36fd                	addiw	a3,a3,-1
   11cf2:	2edd2e23          	sw	a3,764(s10)
   11cf6:	020b6693          	ori	a3,s6,32
   11cfa:	e036                	sd	a3,0(sp)
   11cfc:	020b6613          	ori	a2,s6,32
   11d00:	06100693          	li	a3,97
   11d04:	2cd61263          	bne	a2,a3,11fc8 <fmt_fp+0x472>
   11d08:	020b7693          	andi	a3,s6,32
   11d0c:	e836                	sd	a3,16(sp)
   11d0e:	c291                	beqz	a3,11d12 <fmt_fp+0x1bc>
   11d10:	0aa5                	addi	s5,s5,9
   11d12:	0004069b          	sext.w	a3,s0
   11d16:	002a0d1b          	addiw	s10,s4,2
   11d1a:	e436                	sd	a3,8(sp)
   11d1c:	46e9                	li	a3,26
   11d1e:	8a6a                	mv	s4,s10
   11d20:	00004d97          	auipc	s11,0x4
   11d24:	250d8d93          	addi	s11,s11,592 # 15f70 <small_cnt_tab+0x1c8>
   11d28:	0486e463          	bltu	a3,s0,11d70 <fmt_fp+0x21a>
   11d2c:	000dbc83          	ld	s9,0(s11)
   11d30:	008dbc03          	ld	s8,8(s11)
   11d34:	4bed                	li	s7,27
   11d36:	408b8bbb          	subw	s7,s7,s0
   11d3a:	587d                	li	a6,-1
   11d3c:	3bfd                	addiw	s7,s7,-1
   11d3e:	190b9563          	bne	s7,a6,11ec8 <fmt_fp+0x372>
   11d42:	000ac603          	lbu	a2,0(s5)
   11d46:	02d00693          	li	a3,45
   11d4a:	18d61e63          	bne	a2,a3,11ee6 <fmt_fp+0x390>
   11d4e:	1bfe                	slli	s7,s7,0x3f
   11d50:	8666                	mv	a2,s9
   11d52:	86e2                	mv	a3,s8
   11d54:	853a                	mv	a0,a4
   11d56:	0177c5b3          	xor	a1,a5,s7
   11d5a:	294030ef          	jal	ra,14fee <__subtf3>
   11d5e:	862a                	mv	a2,a0
   11d60:	86ae                	mv	a3,a1
   11d62:	8566                	mv	a0,s9
   11d64:	85e2                	mv	a1,s8
   11d66:	0ac020ef          	jal	ra,13e12 <__addtf3>
   11d6a:	8caa                	mv	s9,a0
   11d6c:	0175cc33          	xor	s8,a1,s7
   11d70:	7bf9                	lui	s7,0xffffe
   11d72:	6689                	lui	a3,0x2
   11d74:	300b8793          	addi	a5,s7,768 # ffffffffffffe300 <__BSS_END__+0xfffffffffffe5748>
   11d78:	d1068713          	addi	a4,a3,-752 # 1d10 <exit-0xe410>
   11d7c:	973e                	add	a4,a4,a5
   11d7e:	009c                	addi	a5,sp,64
   11d80:	97ba                	add	a5,a5,a4
   11d82:	00c78593          	addi	a1,a5,12
   11d86:	ec3e                	sd	a5,24(sp)
   11d88:	d1068793          	addi	a5,a3,-752
   11d8c:	97de                	add	a5,a5,s7
   11d8e:	0098                	addi	a4,sp,64
   11d90:	00e78bb3          	add	s7,a5,a4
   11d94:	2fcba703          	lw	a4,764(s7)
   11d98:	e02e                	sd	a1,0(sp)
   11d9a:	41f7551b          	sraiw	a0,a4,0x1f
   11d9e:	8f29                	xor	a4,a4,a0
   11da0:	40a7053b          	subw	a0,a4,a0
   11da4:	cbbff0ef          	jal	ra,11a5e <fmt_u>
   11da8:	6582                	ld	a1,0(sp)
   11daa:	67e2                	ld	a5,24(sp)
   11dac:	00b51863          	bne	a0,a1,11dbc <fmt_fp+0x266>
   11db0:	03000713          	li	a4,48
   11db4:	30eb85a3          	sb	a4,779(s7)
   11db8:	00b78513          	addi	a0,a5,11
   11dbc:	6709                	lui	a4,0x2
   11dbe:	77f9                	lui	a5,0xffffe
   11dc0:	d1070713          	addi	a4,a4,-752 # 1d10 <exit-0xe410>
   11dc4:	973e                	add	a4,a4,a5
   11dc6:	009c                	addi	a5,sp,64
   11dc8:	97ba                	add	a5,a5,a4
   11dca:	2fc7a703          	lw	a4,764(a5) # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe5744>
   11dce:	02d00793          	li	a5,45
   11dd2:	00074463          	bltz	a4,11dda <fmt_fp+0x284>
   11dd6:	02b00793          	li	a5,43
   11dda:	fef50fa3          	sb	a5,-1(a0)
   11dde:	ffe50793          	addi	a5,a0,-2
   11de2:	e03e                	sd	a5,0(sp)
   11de4:	6709                	lui	a4,0x2
   11de6:	77f9                	lui	a5,0xffffe
   11de8:	31078793          	addi	a5,a5,784 # ffffffffffffe310 <__BSS_END__+0xfffffffffffe5758>
   11dec:	d1070713          	addi	a4,a4,-752 # 1d10 <exit-0xe410>
   11df0:	973e                	add	a4,a4,a5
   11df2:	009c                	addi	a5,sp,64
   11df4:	00f70bb3          	add	s7,a4,a5
   11df8:	000db783          	ld	a5,0(s11)
   11dfc:	2b3d                	addiw	s6,s6,15
   11dfe:	ff650f23          	sb	s6,-2(a0)
   11e02:	f03e                	sd	a5,32(sp)
   11e04:	008db783          	ld	a5,8(s11)
   11e08:	ec5e                	sd	s7,24(sp)
   11e0a:	0089fd93          	andi	s11,s3,8
   11e0e:	f43e                	sd	a5,40(sp)
   11e10:	85e2                	mv	a1,s8
   11e12:	8566                	mv	a0,s9
   11e14:	3d9030ef          	jal	ra,159ec <__fixtfsi>
   11e18:	2501                	sext.w	a0,a0
   11e1a:	00004797          	auipc	a5,0x4
   11e1e:	3a678793          	addi	a5,a5,934 # 161c0 <xdigits>
   11e22:	00a78733          	add	a4,a5,a0
   11e26:	00074703          	lbu	a4,0(a4)
   11e2a:	67c2                	ld	a5,16(sp)
   11e2c:	001b8b13          	addi	s6,s7,1
   11e30:	8f5d                	or	a4,a4,a5
   11e32:	00eb8023          	sb	a4,0(s7)
   11e36:	4cd030ef          	jal	ra,15b02 <__floatsitf>
   11e3a:	862a                	mv	a2,a0
   11e3c:	86ae                	mv	a3,a1
   11e3e:	8566                	mv	a0,s9
   11e40:	85e2                	mv	a1,s8
   11e42:	1ac030ef          	jal	ra,14fee <__subtf3>
   11e46:	76a2                	ld	a3,40(sp)
   11e48:	7602                	ld	a2,32(sp)
   11e4a:	273020ef          	jal	ra,148bc <__multf3>
   11e4e:	67e2                	ld	a5,24(sp)
   11e50:	882a                	mv	a6,a0
   11e52:	872e                	mv	a4,a1
   11e54:	40fb06b3          	sub	a3,s6,a5
   11e58:	4785                	li	a5,1
   11e5a:	8caa                	mv	s9,a0
   11e5c:	8c2e                	mv	s8,a1
   11e5e:	02f69563          	bne	a3,a5,11e88 <fmt_fp+0x332>
   11e62:	4601                	li	a2,0
   11e64:	4681                	li	a3,0
   11e66:	fc2e                	sd	a1,56(sp)
   11e68:	f82a                	sd	a0,48(sp)
   11e6a:	1c5020ef          	jal	ra,1482e <__eqtf2>
   11e6e:	8866                	mv	a6,s9
   11e70:	8762                	mv	a4,s8
   11e72:	e509                	bnez	a0,11e7c <fmt_fp+0x326>
   11e74:	00804463          	bgtz	s0,11e7c <fmt_fp+0x326>
   11e78:	000d8f63          	beqz	s11,11e96 <fmt_fp+0x340>
   11e7c:	02e00793          	li	a5,46
   11e80:	002b8b13          	addi	s6,s7,2
   11e84:	00fb80a3          	sb	a5,1(s7)
   11e88:	4601                	li	a2,0
   11e8a:	4681                	li	a3,0
   11e8c:	8542                	mv	a0,a6
   11e8e:	85ba                	mv	a1,a4
   11e90:	19f020ef          	jal	ra,1482e <__eqtf2>
   11e94:	e535                	bnez	a0,11f00 <fmt_fp+0x3aa>
   11e96:	6789                	lui	a5,0x2
   11e98:	7779                	lui	a4,0xffffe
   11e9a:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   11e9e:	97ba                	add	a5,a5,a4
   11ea0:	0094                	addi	a3,sp,64
   11ea2:	00d78c33          	add	s8,a5,a3
   11ea6:	6782                	ld	a5,0(sp)
   11ea8:	30cc0c13          	addi	s8,s8,780
   11eac:	40fc0c33          	sub	s8,s8,a5
   11eb0:	800007b7          	lui	a5,0x80000
   11eb4:	ffd7c793          	xori	a5,a5,-3
   11eb8:	418787b3          	sub	a5,a5,s8
   11ebc:	41a787b3          	sub	a5,a5,s10
   11ec0:	0487d263          	bge	a5,s0,11f04 <fmt_fp+0x3ae>
   11ec4:	557d                	li	a0,-1
   11ec6:	b359                	j	11c4c <fmt_fp+0xf6>
   11ec8:	000db603          	ld	a2,0(s11)
   11ecc:	008db683          	ld	a3,8(s11)
   11ed0:	8566                	mv	a0,s9
   11ed2:	85e2                	mv	a1,s8
   11ed4:	ec3e                	sd	a5,24(sp)
   11ed6:	e03a                	sd	a4,0(sp)
   11ed8:	1e5020ef          	jal	ra,148bc <__multf3>
   11edc:	67e2                	ld	a5,24(sp)
   11ede:	6702                	ld	a4,0(sp)
   11ee0:	8caa                	mv	s9,a0
   11ee2:	8c2e                	mv	s8,a1
   11ee4:	bd99                	j	11d3a <fmt_fp+0x1e4>
   11ee6:	863a                	mv	a2,a4
   11ee8:	86be                	mv	a3,a5
   11eea:	8566                	mv	a0,s9
   11eec:	85e2                	mv	a1,s8
   11eee:	725010ef          	jal	ra,13e12 <__addtf3>
   11ef2:	8666                	mv	a2,s9
   11ef4:	86e2                	mv	a3,s8
   11ef6:	0f8030ef          	jal	ra,14fee <__subtf3>
   11efa:	8caa                	mv	s9,a0
   11efc:	8c2e                	mv	s8,a1
   11efe:	bd8d                	j	11d70 <fmt_fp+0x21a>
   11f00:	8bda                	mv	s7,s6
   11f02:	b739                	j	11e10 <fmt_fp+0x2ba>
   11f04:	6789                	lui	a5,0x2
   11f06:	31070713          	addi	a4,a4,784 # ffffffffffffe310 <__BSS_END__+0xfffffffffffe5758>
   11f0a:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   11f0e:	97ba                	add	a5,a5,a4
   11f10:	0098                	addi	a4,sp,64
   11f12:	973e                	add	a4,a4,a5
   11f14:	40eb0b33          	sub	s6,s6,a4
   11f18:	000c079b          	sext.w	a5,s8
   11f1c:	016c0dbb          	addw	s11,s8,s6
   11f20:	c04d                	beqz	s0,11fc2 <fmt_fp+0x46c>
   11f22:	fffb0713          	addi	a4,s6,-1
   11f26:	08e44e63          	blt	s0,a4,11fc2 <fmt_fp+0x46c>
   11f2a:	6722                	ld	a4,8(sp)
   11f2c:	0027041b          	addiw	s0,a4,2
   11f30:	9c3d                	addw	s0,s0,a5
   11f32:	01440cbb          	addw	s9,s0,s4
   11f36:	874e                	mv	a4,s3
   11f38:	86e6                	mv	a3,s9
   11f3a:	864a                	mv	a2,s2
   11f3c:	02000593          	li	a1,32
   11f40:	8526                	mv	a0,s1
   11f42:	b9bff0ef          	jal	ra,11adc <pad>
   11f46:	85d6                	mv	a1,s5
   11f48:	866a                	mv	a2,s10
   11f4a:	8526                	mv	a0,s1
   11f4c:	b7bff0ef          	jal	ra,11ac6 <out>
   11f50:	6741                	lui	a4,0x10
   11f52:	86e6                	mv	a3,s9
   11f54:	00e9c733          	xor	a4,s3,a4
   11f58:	864a                	mv	a2,s2
   11f5a:	03000593          	li	a1,48
   11f5e:	8526                	mv	a0,s1
   11f60:	b7dff0ef          	jal	ra,11adc <pad>
   11f64:	75f9                	lui	a1,0xffffe
   11f66:	6789                	lui	a5,0x2
   11f68:	31058593          	addi	a1,a1,784 # ffffffffffffe310 <__BSS_END__+0xfffffffffffe5758>
   11f6c:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   11f70:	97ae                	add	a5,a5,a1
   11f72:	0098                	addi	a4,sp,64
   11f74:	00e785b3          	add	a1,a5,a4
   11f78:	865a                	mv	a2,s6
   11f7a:	8526                	mv	a0,s1
   11f7c:	b4bff0ef          	jal	ra,11ac6 <out>
   11f80:	4701                	li	a4,0
   11f82:	4681                	li	a3,0
   11f84:	41b4063b          	subw	a2,s0,s11
   11f88:	03000593          	li	a1,48
   11f8c:	8526                	mv	a0,s1
   11f8e:	b4fff0ef          	jal	ra,11adc <pad>
   11f92:	6582                	ld	a1,0(sp)
   11f94:	8662                	mv	a2,s8
   11f96:	8526                	mv	a0,s1
   11f98:	b2fff0ef          	jal	ra,11ac6 <out>
   11f9c:	00098a9b          	sext.w	s5,s3
   11fa0:	6709                	lui	a4,0x2
   11fa2:	00eac733          	xor	a4,s5,a4
   11fa6:	86e6                	mv	a3,s9
   11fa8:	864a                	mv	a2,s2
   11faa:	02000593          	li	a1,32
   11fae:	8526                	mv	a0,s1
   11fb0:	8a66                	mv	s4,s9
   11fb2:	b2bff0ef          	jal	ra,11adc <pad>
   11fb6:	012cd363          	bge	s9,s2,11fbc <fmt_fp+0x466>
   11fba:	8a4a                	mv	s4,s2
   11fbc:	000a051b          	sext.w	a0,s4
   11fc0:	b171                	j	11c4c <fmt_fp+0xf6>
   11fc2:	000d841b          	sext.w	s0,s11
   11fc6:	b7b5                	j	11f32 <fmt_fp+0x3dc>
   11fc8:	00045363          	bgez	s0,11fce <fmt_fp+0x478>
   11fcc:	4419                	li	s0,6
   11fce:	4601                	li	a2,0
   11fd0:	4681                	li	a3,0
   11fd2:	853a                	mv	a0,a4
   11fd4:	85be                	mv	a1,a5
   11fd6:	ec3a                	sd	a4,24(sp)
   11fd8:	e83e                	sd	a5,16(sp)
   11fda:	055020ef          	jal	ra,1482e <__eqtf2>
   11fde:	c91d                	beqz	a0,12014 <fmt_fp+0x4be>
   11fe0:	6762                	ld	a4,24(sp)
   11fe2:	67c2                	ld	a5,16(sp)
   11fe4:	00004697          	auipc	a3,0x4
   11fe8:	fec68693          	addi	a3,a3,-20 # 15fd0 <small_cnt_tab+0x228>
   11fec:	6290                	ld	a2,0(a3)
   11fee:	6694                	ld	a3,8(a3)
   11ff0:	853a                	mv	a0,a4
   11ff2:	85be                	mv	a1,a5
   11ff4:	0c9020ef          	jal	ra,148bc <__multf3>
   11ff8:	6709                	lui	a4,0x2
   11ffa:	77f9                	lui	a5,0xffffe
   11ffc:	d1070713          	addi	a4,a4,-752 # 1d10 <exit-0xe410>
   12000:	973e                	add	a4,a4,a5
   12002:	009c                	addi	a5,sp,64
   12004:	97ba                	add	a5,a5,a4
   12006:	2fc7a703          	lw	a4,764(a5) # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe5744>
   1200a:	8caa                	mv	s9,a0
   1200c:	8c2e                	mv	s8,a1
   1200e:	3711                	addiw	a4,a4,-28
   12010:	2ee7ae23          	sw	a4,764(a5)
   12014:	6689                	lui	a3,0x2
   12016:	d1068713          	addi	a4,a3,-752 # 1d10 <exit-0xe410>
   1201a:	77f9                	lui	a5,0xffffe
   1201c:	973e                	add	a4,a4,a5
   1201e:	0090                	addi	a2,sp,64
   12020:	9732                	add	a4,a4,a2
   12022:	2fc72303          	lw	t1,764(a4)
   12026:	8736                	mv	a4,a3
   12028:	b8868693          	addi	a3,a3,-1144
   1202c:	002688b3          	add	a7,a3,sp
   12030:	00035963          	bgez	t1,12042 <fmt_fp+0x4ec>
   12034:	33878793          	addi	a5,a5,824 # ffffffffffffe338 <__BSS_END__+0xfffffffffffe5780>
   12038:	d1070713          	addi	a4,a4,-752
   1203c:	973e                	add	a4,a4,a5
   1203e:	00c708b3          	add	a7,a4,a2
   12042:	00004717          	auipc	a4,0x4
   12046:	f9e70713          	addi	a4,a4,-98 # 15fe0 <small_cnt_tab+0x238>
   1204a:	00073d83          	ld	s11,0(a4)
   1204e:	00873b83          	ld	s7,8(a4)
   12052:	8d46                	mv	s10,a7
   12054:	85e2                	mv	a1,s8
   12056:	8566                	mv	a0,s9
   12058:	ec46                	sd	a7,24(sp)
   1205a:	e81a                	sd	t1,16(sp)
   1205c:	22f030ef          	jal	ra,15a8a <__fixunstfsi>
   12060:	00ad2023          	sw	a0,0(s10)
   12064:	2501                	sext.w	a0,a0
   12066:	2ff030ef          	jal	ra,15b64 <__floatunsitf>
   1206a:	862a                	mv	a2,a0
   1206c:	86ae                	mv	a3,a1
   1206e:	8566                	mv	a0,s9
   12070:	85e2                	mv	a1,s8
   12072:	77d020ef          	jal	ra,14fee <__subtf3>
   12076:	866e                	mv	a2,s11
   12078:	86de                	mv	a3,s7
   1207a:	043020ef          	jal	ra,148bc <__multf3>
   1207e:	4601                	li	a2,0
   12080:	4681                	li	a3,0
   12082:	8caa                	mv	s9,a0
   12084:	8c2e                	mv	s8,a1
   12086:	7a8020ef          	jal	ra,1482e <__eqtf2>
   1208a:	6342                	ld	t1,16(sp)
   1208c:	68e2                	ld	a7,24(sp)
   1208e:	0d11                	addi	s10,s10,4
   12090:	f171                	bnez	a0,12054 <fmt_fp+0x4fe>
   12092:	3b9ad537          	lui	a0,0x3b9ad
   12096:	8bc6                	mv	s7,a7
   12098:	4701                	li	a4,0
   1209a:	4e75                	li	t3,29
   1209c:	a0050513          	addi	a0,a0,-1536 # 3b9aca00 <__BSS_END__+0x3b993e48>
   120a0:	14604263          	bgtz	t1,121e4 <fmt_fp+0x68e>
   120a4:	cb11                	beqz	a4,120b8 <fmt_fp+0x562>
   120a6:	6789                	lui	a5,0x2
   120a8:	7779                	lui	a4,0xffffe
   120aa:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   120ae:	97ba                	add	a5,a5,a4
   120b0:	0098                	addi	a4,sp,64
   120b2:	973e                	add	a4,a4,a5
   120b4:	2e672e23          	sw	t1,764(a4) # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe5744>
   120b8:	46a5                	li	a3,9
   120ba:	02d4071b          	addiw	a4,s0,45
   120be:	02d7573b          	divuw	a4,a4,a3
   120c2:	6789                	lui	a5,0x2
   120c4:	76f9                	lui	a3,0xffffe
   120c6:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   120ca:	97b6                	add	a5,a5,a3
   120cc:	0094                	addi	a3,sp,64
   120ce:	96be                	add	a3,a3,a5
   120d0:	3b9ade37          	lui	t3,0x3b9ad
   120d4:	2fc6a603          	lw	a2,764(a3) # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe5744>
   120d8:	5f5d                	li	t5,-9
   120da:	4681                	li	a3,0
   120dc:	4f85                	li	t6,1
   120de:	a00e0e1b          	addiw	t3,t3,-1536
   120e2:	06600293          	li	t0,102
   120e6:	2705                	addiw	a4,a4,1
   120e8:	1702                	slli	a4,a4,0x20
   120ea:	9301                	srli	a4,a4,0x20
   120ec:	00271e93          	slli	t4,a4,0x2
   120f0:	14064363          	bltz	a2,12236 <fmt_fp+0x6e0>
   120f4:	ca91                	beqz	a3,12108 <fmt_fp+0x5b2>
   120f6:	6789                	lui	a5,0x2
   120f8:	7779                	lui	a4,0xffffe
   120fa:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   120fe:	97ba                	add	a5,a5,a4
   12100:	0098                	addi	a4,sp,64
   12102:	973e                	add	a4,a4,a5
   12104:	2ec72e23          	sw	a2,764(a4) # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe5744>
   12108:	4301                	li	t1,0
   1210a:	01abfe63          	bgeu	s7,s10,12126 <fmt_fp+0x5d0>
   1210e:	41788733          	sub	a4,a7,s7
   12112:	000ba683          	lw	a3,0(s7)
   12116:	8709                	srai	a4,a4,0x2
   12118:	4325                	li	t1,9
   1211a:	02e3033b          	mulw	t1,t1,a4
   1211e:	4629                	li	a2,10
   12120:	4729                	li	a4,10
   12122:	16e6fc63          	bgeu	a3,a4,1229a <fmt_fp+0x744>
   12126:	6782                	ld	a5,0(sp)
   12128:	06700613          	li	a2,103
   1212c:	4701                	li	a4,0
   1212e:	f9a78693          	addi	a3,a5,-102
   12132:	00d036b3          	snez	a3,a3
   12136:	026686bb          	mulw	a3,a3,t1
   1213a:	40d406bb          	subw	a3,s0,a3
   1213e:	00c79463          	bne	a5,a2,12146 <fmt_fp+0x5f0>
   12142:	00803733          	snez	a4,s0
   12146:	40e6863b          	subw	a2,a3,a4
   1214a:	411d0733          	sub	a4,s10,a7
   1214e:	8709                	srai	a4,a4,0x2
   12150:	177d                	addi	a4,a4,-1
   12152:	45a5                	li	a1,9
   12154:	02b70733          	mul	a4,a4,a1
   12158:	1ae65b63          	bge	a2,a4,1230e <fmt_fp+0x7b8>
   1215c:	00024737          	lui	a4,0x24
   12160:	9f31                	addw	a4,a4,a2
   12162:	4625                	li	a2,9
   12164:	02c74c3b          	divw	s8,a4,a2
   12168:	76c1                	lui	a3,0xffff0
   1216a:	0691                	addi	a3,a3,4
   1216c:	45a9                	li	a1,10
   1216e:	02c7673b          	remw	a4,a4,a2
   12172:	0c0a                	slli	s8,s8,0x2
   12174:	9c36                	add	s8,s8,a3
   12176:	9c46                	add	s8,s8,a7
   12178:	46a9                	li	a3,10
   1217a:	4625                	li	a2,9
   1217c:	2705                	addiw	a4,a4,1
   1217e:	12c71263          	bne	a4,a2,122a2 <fmt_fp+0x74c>
   12182:	000c2d83          	lw	s11,0(s8)
   12186:	00068e1b          	sext.w	t3,a3
   1218a:	02ddf63b          	remuw	a2,s11,a3
   1218e:	8532                	mv	a0,a2
   12190:	e609                	bnez	a2,1219a <fmt_fp+0x644>
   12192:	004c0713          	addi	a4,s8,4
   12196:	16ed0863          	beq	s10,a4,12306 <fmt_fp+0x7b0>
   1219a:	03cdd73b          	divuw	a4,s11,t3
   1219e:	8b05                	andi	a4,a4,1
   121a0:	ef09                	bnez	a4,121ba <fmt_fp+0x664>
   121a2:	3b9ad737          	lui	a4,0x3b9ad
   121a6:	a0070713          	addi	a4,a4,-1536 # 3b9aca00 <__BSS_END__+0x3b993e48>
   121aa:	10e69063          	bne	a3,a4,122aa <fmt_fp+0x754>
   121ae:	0f8bfe63          	bgeu	s7,s8,122aa <fmt_fp+0x754>
   121b2:	ffcc2703          	lw	a4,-4(s8)
   121b6:	8b05                	andi	a4,a4,1
   121b8:	cb6d                	beqz	a4,122aa <fmt_fp+0x754>
   121ba:	00004597          	auipc	a1,0x4
   121be:	dc658593          	addi	a1,a1,-570 # 15f80 <small_cnt_tab+0x1d8>
   121c2:	8685                	srai	a3,a3,0x1
   121c4:	6198                	ld	a4,0(a1)
   121c6:	0085bc83          	ld	s9,8(a1)
   121ca:	0ed66563          	bltu	a2,a3,122b4 <fmt_fp+0x75e>
   121ce:	00c69663          	bne	a3,a2,121da <fmt_fp+0x684>
   121d2:	004c0693          	addi	a3,s8,4
   121d6:	2add0f63          	beq	s10,a3,12494 <fmt_fp+0x93e>
   121da:	00004697          	auipc	a3,0x4
   121de:	de668693          	addi	a3,a3,-538 # 15fc0 <small_cnt_tab+0x218>
   121e2:	a8e9                	j	122bc <fmt_fp+0x766>
   121e4:	0003061b          	sext.w	a2,t1
   121e8:	006e5363          	bge	t3,t1,121ee <fmt_fp+0x698>
   121ec:	4675                	li	a2,29
   121ee:	ffcd0593          	addi	a1,s10,-4
   121f2:	4681                	li	a3,0
   121f4:	0175ff63          	bgeu	a1,s7,12212 <fmt_fp+0x6bc>
   121f8:	c681                	beqz	a3,12200 <fmt_fp+0x6aa>
   121fa:	fedbae23          	sw	a3,-4(s7)
   121fe:	1bf1                	addi	s7,s7,-4
   12200:	01abf563          	bgeu	s7,s10,1220a <fmt_fp+0x6b4>
   12204:	ffcd2703          	lw	a4,-4(s10)
   12208:	c70d                	beqz	a4,12232 <fmt_fp+0x6dc>
   1220a:	40c3033b          	subw	t1,t1,a2
   1220e:	4705                	li	a4,1
   12210:	bd41                	j	120a0 <fmt_fp+0x54a>
   12212:	0005e703          	lwu	a4,0(a1)
   12216:	1682                	slli	a3,a3,0x20
   12218:	9281                	srli	a3,a3,0x20
   1221a:	00c71733          	sll	a4,a4,a2
   1221e:	9736                	add	a4,a4,a3
   12220:	02a776b3          	remu	a3,a4,a0
   12224:	15f1                	addi	a1,a1,-4
   12226:	02a75733          	divu	a4,a4,a0
   1222a:	c1d4                	sw	a3,4(a1)
   1222c:	0007069b          	sext.w	a3,a4
   12230:	b7d1                	j	121f4 <fmt_fp+0x69e>
   12232:	1d71                	addi	s10,s10,-4
   12234:	b7f1                	j	12200 <fmt_fp+0x6aa>
   12236:	45a5                	li	a1,9
   12238:	01e64463          	blt	a2,t5,12240 <fmt_fp+0x6ea>
   1223c:	40c005bb          	negw	a1,a2
   12240:	00bf93bb          	sllw	t2,t6,a1
   12244:	33fd                	addiw	t2,t2,-1
   12246:	40be5c3b          	sraw	s8,t3,a1
   1224a:	86de                	mv	a3,s7
   1224c:	4501                	li	a0,0
   1224e:	03a6e963          	bltu	a3,s10,12280 <fmt_fp+0x72a>
   12252:	000ba683          	lw	a3,0(s7)
   12256:	e291                	bnez	a3,1225a <fmt_fp+0x704>
   12258:	0b91                	addi	s7,s7,4
   1225a:	c501                	beqz	a0,12262 <fmt_fp+0x70c>
   1225c:	00ad2023          	sw	a0,0(s10)
   12260:	0d11                	addi	s10,s10,4
   12262:	6782                	ld	a5,0(sp)
   12264:	86c6                	mv	a3,a7
   12266:	00578363          	beq	a5,t0,1226c <fmt_fp+0x716>
   1226a:	86de                	mv	a3,s7
   1226c:	40dd0533          	sub	a0,s10,a3
   12270:	8509                	srai	a0,a0,0x2
   12272:	00a75463          	bge	a4,a0,1227a <fmt_fp+0x724>
   12276:	01d68d33          	add	s10,a3,t4
   1227a:	9e2d                	addw	a2,a2,a1
   1227c:	4685                	li	a3,1
   1227e:	bd8d                	j	120f0 <fmt_fp+0x59a>
   12280:	0006a303          	lw	t1,0(a3)
   12284:	00b35cbb          	srlw	s9,t1,a1
   12288:	00ac853b          	addw	a0,s9,a0
   1228c:	00737333          	and	t1,t1,t2
   12290:	c288                	sw	a0,0(a3)
   12292:	0383053b          	mulw	a0,t1,s8
   12296:	0691                	addi	a3,a3,4
   12298:	bf5d                	j	1224e <fmt_fp+0x6f8>
   1229a:	02e6073b          	mulw	a4,a2,a4
   1229e:	2305                	addiw	t1,t1,1
   122a0:	b549                	j	12122 <fmt_fp+0x5cc>
   122a2:	02d586bb          	mulw	a3,a1,a3
   122a6:	2705                	addiw	a4,a4,1
   122a8:	bdd9                	j	1217e <fmt_fp+0x628>
   122aa:	00004597          	auipc	a1,0x4
   122ae:	ce658593          	addi	a1,a1,-794 # 15f90 <small_cnt_tab+0x1e8>
   122b2:	bf01                	j	121c2 <fmt_fp+0x66c>
   122b4:	00004697          	auipc	a3,0x4
   122b8:	cec68693          	addi	a3,a3,-788 # 15fa0 <small_cnt_tab+0x1f8>
   122bc:	6290                	ld	a2,0(a3)
   122be:	6694                	ld	a3,8(a3)
   122c0:	000a0d63          	beqz	s4,122da <fmt_fp+0x784>
   122c4:	000ace83          	lbu	t4,0(s5)
   122c8:	02d00593          	li	a1,45
   122cc:	00be9763          	bne	t4,a1,122da <fmt_fp+0x784>
   122d0:	55fd                	li	a1,-1
   122d2:	15fe                	slli	a1,a1,0x3f
   122d4:	00bcccb3          	xor	s9,s9,a1
   122d8:	8ead                	xor	a3,a3,a1
   122da:	40ad8dbb          	subw	s11,s11,a0
   122de:	85e6                	mv	a1,s9
   122e0:	853a                	mv	a0,a4
   122e2:	f446                	sd	a7,40(sp)
   122e4:	ec72                	sd	t3,24(sp)
   122e6:	f01a                	sd	t1,32(sp)
   122e8:	e83a                	sd	a4,16(sp)
   122ea:	329010ef          	jal	ra,13e12 <__addtf3>
   122ee:	6742                	ld	a4,16(sp)
   122f0:	86e6                	mv	a3,s9
   122f2:	863a                	mv	a2,a4
   122f4:	53a020ef          	jal	ra,1482e <__eqtf2>
   122f8:	6e62                	ld	t3,24(sp)
   122fa:	78a2                	ld	a7,40(sp)
   122fc:	1a051163          	bnez	a0,1249e <fmt_fp+0x948>
   12300:	7302                	ld	t1,32(sp)
   12302:	01bc2023          	sw	s11,0(s8)
   12306:	0c11                	addi	s8,s8,4
   12308:	01ac7363          	bgeu	s8,s10,1230e <fmt_fp+0x7b8>
   1230c:	8d62                	mv	s10,s8
   1230e:	01abf663          	bgeu	s7,s10,1231a <fmt_fp+0x7c4>
   12312:	ffcd2703          	lw	a4,-4(s10)
   12316:	1c070e63          	beqz	a4,124f2 <fmt_fp+0x99c>
   1231a:	6782                	ld	a5,0(sp)
   1231c:	06700713          	li	a4,103
   12320:	04e79d63          	bne	a5,a4,1237a <fmt_fp+0x824>
   12324:	e011                	bnez	s0,12328 <fmt_fp+0x7d2>
   12326:	4405                	li	s0,1
   12328:	1c835763          	bge	t1,s0,124f6 <fmt_fp+0x9a0>
   1232c:	5771                	li	a4,-4
   1232e:	1ce34463          	blt	t1,a4,124f6 <fmt_fp+0x9a0>
   12332:	0013071b          	addiw	a4,t1,1
   12336:	3b7d                	addiw	s6,s6,-1
   12338:	9c19                	subw	s0,s0,a4
   1233a:	0089f713          	andi	a4,s3,8
   1233e:	ef15                	bnez	a4,1237a <fmt_fp+0x824>
   12340:	46a5                	li	a3,9
   12342:	01abf663          	bgeu	s7,s10,1234e <fmt_fp+0x7f8>
   12346:	ffcd2603          	lw	a2,-4(s10)
   1234a:	1c061063          	bnez	a2,1250a <fmt_fp+0x9b4>
   1234e:	411d0733          	sub	a4,s10,a7
   12352:	8709                	srai	a4,a4,0x2
   12354:	4625                	li	a2,9
   12356:	177d                	addi	a4,a4,-1
   12358:	02c70733          	mul	a4,a4,a2
   1235c:	06600593          	li	a1,102
   12360:	020b6613          	ori	a2,s6,32
   12364:	1ab61763          	bne	a2,a1,12512 <fmt_fp+0x9bc>
   12368:	8f15                	sub	a4,a4,a3
   1236a:	00075363          	bgez	a4,12370 <fmt_fp+0x81a>
   1236e:	4701                	li	a4,0
   12370:	00e45363          	bge	s0,a4,12376 <fmt_fp+0x820>
   12374:	8722                	mv	a4,s0
   12376:	0007041b          	sext.w	s0,a4
   1237a:	80000737          	lui	a4,0x80000
   1237e:	ffd74713          	xori	a4,a4,-3
   12382:	b48741e3          	blt	a4,s0,11ec4 <fmt_fp+0x36e>
   12386:	0089fc93          	andi	s9,s3,8
   1238a:	01946c33          	or	s8,s0,s9
   1238e:	0009879b          	sext.w	a5,s3
   12392:	018036b3          	snez	a3,s8
   12396:	0014071b          	addiw	a4,s0,1
   1239a:	80000637          	lui	a2,0x80000
   1239e:	9f35                	addw	a4,a4,a3
   123a0:	fff64613          	not	a2,a2
   123a4:	e03e                	sd	a5,0(sp)
   123a6:	020b6d93          	ori	s11,s6,32
   123aa:	06600593          	li	a1,102
   123ae:	9e19                	subw	a2,a2,a4
   123b0:	16bd9363          	bne	s11,a1,12516 <fmt_fp+0x9c0>
   123b4:	b06648e3          	blt	a2,t1,11ec4 <fmt_fp+0x36e>
   123b8:	00605463          	blez	t1,123c0 <fmt_fp+0x86a>
   123bc:	0067073b          	addw	a4,a4,t1
   123c0:	800006b7          	lui	a3,0x80000
   123c4:	1c0a1b63          	bnez	s4,1259a <fmt_fp+0xa44>
   123c8:	fff6c693          	not	a3,a3
   123cc:	ec46                	sd	a7,24(sp)
   123ce:	2681                	sext.w	a3,a3
   123d0:	aee6cae3          	blt	a3,a4,11ec4 <fmt_fp+0x36e>
   123d4:	01470b3b          	addw	s6,a4,s4
   123d8:	86da                	mv	a3,s6
   123da:	874e                	mv	a4,s3
   123dc:	864a                	mv	a2,s2
   123de:	02000593          	li	a1,32
   123e2:	8526                	mv	a0,s1
   123e4:	c85a                	sw	s6,16(sp)
   123e6:	ef6ff0ef          	jal	ra,11adc <pad>
   123ea:	8652                	mv	a2,s4
   123ec:	85d6                	mv	a1,s5
   123ee:	8526                	mv	a0,s1
   123f0:	ed6ff0ef          	jal	ra,11ac6 <out>
   123f4:	6782                	ld	a5,0(sp)
   123f6:	6741                	lui	a4,0x10
   123f8:	86da                	mv	a3,s6
   123fa:	8f3d                	xor	a4,a4,a5
   123fc:	864a                	mv	a2,s2
   123fe:	03000593          	li	a1,48
   12402:	8526                	mv	a0,s1
   12404:	ed8ff0ef          	jal	ra,11adc <pad>
   12408:	06600713          	li	a4,102
   1240c:	68e2                	ld	a7,24(sp)
   1240e:	24ed9b63          	bne	s11,a4,12664 <fmt_fp+0xb0e>
   12412:	89c6                	mv	s3,a7
   12414:	011bf363          	bgeu	s7,a7,1241a <fmt_fp+0x8c4>
   12418:	89de                	mv	s3,s7
   1241a:	7a79                	lui	s4,0xffffe
   1241c:	6709                	lui	a4,0x2
   1241e:	310a0b93          	addi	s7,s4,784 # ffffffffffffe310 <__BSS_END__+0xfffffffffffe5758>
   12422:	d1070793          	addi	a5,a4,-752 # 1d10 <exit-0xe410>
   12426:	97de                	add	a5,a5,s7
   12428:	0094                	addi	a3,sp,64
   1242a:	00d78bb3          	add	s7,a5,a3
   1242e:	d1070793          	addi	a5,a4,-752
   12432:	97d2                	add	a5,a5,s4
   12434:	8cce                	mv	s9,s3
   12436:	009b8d93          	addi	s11,s7,9
   1243a:	03000a93          	li	s5,48
   1243e:	00d78a33          	add	s4,a5,a3
   12442:	1598ff63          	bgeu	a7,s9,125a0 <fmt_fp+0xa4a>
   12446:	00188693          	addi	a3,a7,1
   1244a:	ffd98713          	addi	a4,s3,-3
   1244e:	4601                	li	a2,0
   12450:	00e6e763          	bltu	a3,a4,1245e <fmt_fp+0x908>
   12454:	0891                	addi	a7,a7,4
   12456:	413888b3          	sub	a7,a7,s3
   1245a:	ffc8f613          	andi	a2,a7,-4
   1245e:	99b2                	add	s3,s3,a2
   12460:	200c0063          	beqz	s8,12660 <fmt_fp+0xb0a>
   12464:	4605                	li	a2,1
   12466:	00004597          	auipc	a1,0x4
   1246a:	9e258593          	addi	a1,a1,-1566 # 15e48 <small_cnt_tab+0xa0>
   1246e:	8526                	mv	a0,s1
   12470:	e56ff0ef          	jal	ra,11ac6 <out>
   12474:	7a79                	lui	s4,0xffffe
   12476:	6789                	lui	a5,0x2
   12478:	310a0a13          	addi	s4,s4,784 # ffffffffffffe310 <__BSS_END__+0xfffffffffffe5758>
   1247c:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   12480:	97d2                	add	a5,a5,s4
   12482:	0098                	addi	a4,sp,64
   12484:	00e78a33          	add	s4,a5,a4
   12488:	009a0a93          	addi	s5,s4,9
   1248c:	03000b93          	li	s7,48
   12490:	4ca5                	li	s9,9
   12492:	a269                	j	1261c <fmt_fp+0xac6>
   12494:	00004697          	auipc	a3,0x4
   12498:	b1c68693          	addi	a3,a3,-1252 # 15fb0 <small_cnt_tab+0x208>
   1249c:	b505                	j	122bc <fmt_fp+0x766>
   1249e:	01be0e3b          	addw	t3,t3,s11
   124a2:	3b9ad737          	lui	a4,0x3b9ad
   124a6:	01cc2023          	sw	t3,0(s8)
   124aa:	9ff70713          	addi	a4,a4,-1537 # 3b9ac9ff <__BSS_END__+0x3b993e47>
   124ae:	000c2683          	lw	a3,0(s8)
   124b2:	02d76263          	bltu	a4,a3,124d6 <fmt_fp+0x980>
   124b6:	41788733          	sub	a4,a7,s7
   124ba:	000ba683          	lw	a3,0(s7)
   124be:	8709                	srai	a4,a4,0x2
   124c0:	4325                	li	t1,9
   124c2:	02e3033b          	mulw	t1,t1,a4
   124c6:	4629                	li	a2,10
   124c8:	4729                	li	a4,10
   124ca:	e2e6eee3          	bltu	a3,a4,12306 <fmt_fp+0x7b0>
   124ce:	2305                	addiw	t1,t1,1
   124d0:	02e6073b          	mulw	a4,a2,a4
   124d4:	bfdd                	j	124ca <fmt_fp+0x974>
   124d6:	1c71                	addi	s8,s8,-4
   124d8:	000c2223          	sw	zero,4(s8)
   124dc:	017c7563          	bgeu	s8,s7,124e6 <fmt_fp+0x990>
   124e0:	fe0bae23          	sw	zero,-4(s7)
   124e4:	1bf1                	addi	s7,s7,-4
   124e6:	000c2683          	lw	a3,0(s8)
   124ea:	2685                	addiw	a3,a3,1
   124ec:	00dc2023          	sw	a3,0(s8)
   124f0:	bf7d                	j	124ae <fmt_fp+0x958>
   124f2:	1d71                	addi	s10,s10,-4
   124f4:	bd29                	j	1230e <fmt_fp+0x7b8>
   124f6:	3b79                	addiw	s6,s6,-2
   124f8:	347d                	addiw	s0,s0,-1
   124fa:	b581                	j	1233a <fmt_fp+0x7e4>
   124fc:	02e5073b          	mulw	a4,a0,a4
   12500:	2685                	addiw	a3,a3,1
   12502:	02e675bb          	remuw	a1,a2,a4
   12506:	d9fd                	beqz	a1,124fc <fmt_fp+0x9a6>
   12508:	b599                	j	1234e <fmt_fp+0x7f8>
   1250a:	4681                	li	a3,0
   1250c:	4729                	li	a4,10
   1250e:	4529                	li	a0,10
   12510:	bfcd                	j	12502 <fmt_fp+0x9ac>
   12512:	971a                	add	a4,a4,t1
   12514:	bd91                	j	12368 <fmt_fp+0x812>
   12516:	d43a                	sw	a4,40(sp)
   12518:	6709                	lui	a4,0x2
   1251a:	77f9                	lui	a5,0xffffe
   1251c:	d1070713          	addi	a4,a4,-752 # 1d10 <exit-0xe410>
   12520:	973e                	add	a4,a4,a5
   12522:	009c                	addi	a5,sp,64
   12524:	97ba                	add	a5,a5,a4
   12526:	41f3571b          	sraiw	a4,t1,0x1f
   1252a:	30c78793          	addi	a5,a5,780 # ffffffffffffe30c <__BSS_END__+0xfffffffffffe5754>
   1252e:	00e34533          	xor	a0,t1,a4
   12532:	85be                	mv	a1,a5
   12534:	9d19                	subw	a0,a0,a4
   12536:	f032                	sd	a2,32(sp)
   12538:	ec46                	sd	a7,24(sp)
   1253a:	e81a                	sd	t1,16(sp)
   1253c:	e43e                	sd	a5,8(sp)
   1253e:	d20ff0ef          	jal	ra,11a5e <fmt_u>
   12542:	67a2                	ld	a5,8(sp)
   12544:	6342                	ld	t1,16(sp)
   12546:	68e2                	ld	a7,24(sp)
   12548:	7602                	ld	a2,32(sp)
   1254a:	56a2                	lw	a3,40(sp)
   1254c:	4705                	li	a4,1
   1254e:	03000e13          	li	t3,48
   12552:	40a785b3          	sub	a1,a5,a0
   12556:	02b75e63          	bge	a4,a1,12592 <fmt_fp+0xa3c>
   1255a:	02d00713          	li	a4,45
   1255e:	00034463          	bltz	t1,12566 <fmt_fp+0xa10>
   12562:	02b00713          	li	a4,43
   12566:	ffe50793          	addi	a5,a0,-2
   1256a:	e43e                	sd	a5,8(sp)
   1256c:	6789                	lui	a5,0x2
   1256e:	fee50fa3          	sb	a4,-1(a0)
   12572:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   12576:	7779                	lui	a4,0xffffe
   12578:	97ba                	add	a5,a5,a4
   1257a:	0098                	addi	a4,sp,64
   1257c:	973e                	add	a4,a4,a5
   1257e:	67a2                	ld	a5,8(sp)
   12580:	30c70713          	addi	a4,a4,780 # ffffffffffffe30c <__BSS_END__+0xfffffffffffe5754>
   12584:	ff650f23          	sb	s6,-2(a0)
   12588:	8f1d                	sub	a4,a4,a5
   1258a:	92e64de3          	blt	a2,a4,11ec4 <fmt_fp+0x36e>
   1258e:	9f35                	addw	a4,a4,a3
   12590:	bd05                	j	123c0 <fmt_fp+0x86a>
   12592:	157d                	addi	a0,a0,-1
   12594:	01c50023          	sb	t3,0(a0)
   12598:	bf6d                	j	12552 <fmt_fp+0x9fc>
   1259a:	ffe6c693          	xori	a3,a3,-2
   1259e:	b53d                	j	123cc <fmt_fp+0x876>
   125a0:	000ce503          	lwu	a0,0(s9)
   125a4:	85ee                	mv	a1,s11
   125a6:	e446                	sd	a7,8(sp)
   125a8:	cb6ff0ef          	jal	ra,11a5e <fmt_u>
   125ac:	68a2                	ld	a7,8(sp)
   125ae:	85aa                	mv	a1,a0
   125b0:	872a                	mv	a4,a0
   125b2:	013c9c63          	bne	s9,s3,125ca <fmt_fp+0xa74>
   125b6:	03b51263          	bne	a0,s11,125da <fmt_fp+0xa84>
   125ba:	315a0c23          	sb	s5,792(s4)
   125be:	008b8593          	addi	a1,s7,8
   125c2:	a821                	j	125da <fmt_fp+0xa84>
   125c4:	177d                	addi	a4,a4,-1
   125c6:	01570023          	sb	s5,0(a4)
   125ca:	feebede3          	bltu	s7,a4,125c4 <fmt_fp+0xa6e>
   125ce:	4701                	li	a4,0
   125d0:	0175e463          	bltu	a1,s7,125d8 <fmt_fp+0xa82>
   125d4:	40bb8733          	sub	a4,s7,a1
   125d8:	95ba                	add	a1,a1,a4
   125da:	40bd8633          	sub	a2,s11,a1
   125de:	8526                	mv	a0,s1
   125e0:	e446                	sd	a7,8(sp)
   125e2:	ce4ff0ef          	jal	ra,11ac6 <out>
   125e6:	68a2                	ld	a7,8(sp)
   125e8:	0c91                	addi	s9,s9,4
   125ea:	bda1                	j	12442 <fmt_fp+0x8ec>
   125ec:	0009e503          	lwu	a0,0(s3)
   125f0:	85d6                	mv	a1,s5
   125f2:	c6cff0ef          	jal	ra,11a5e <fmt_u>
   125f6:	872a                	mv	a4,a0
   125f8:	06ea6063          	bltu	s4,a4,12658 <fmt_fp+0xb02>
   125fc:	4581                	li	a1,0
   125fe:	01456463          	bltu	a0,s4,12606 <fmt_fp+0xab0>
   12602:	40aa05b3          	sub	a1,s4,a0
   12606:	0004061b          	sext.w	a2,s0
   1260a:	008cd363          	bge	s9,s0,12610 <fmt_fp+0xaba>
   1260e:	4625                	li	a2,9
   12610:	95aa                	add	a1,a1,a0
   12612:	8526                	mv	a0,s1
   12614:	cb2ff0ef          	jal	ra,11ac6 <out>
   12618:	0991                	addi	s3,s3,4
   1261a:	345d                	addiw	s0,s0,-9
   1261c:	01a9f463          	bgeu	s3,s10,12624 <fmt_fp+0xace>
   12620:	fc8046e3          	bgtz	s0,125ec <fmt_fp+0xa96>
   12624:	4701                	li	a4,0
   12626:	46a5                	li	a3,9
   12628:	0094061b          	addiw	a2,s0,9
   1262c:	03000593          	li	a1,48
   12630:	8526                	mv	a0,s1
   12632:	caaff0ef          	jal	ra,11adc <pad>
   12636:	6782                	ld	a5,0(sp)
   12638:	6709                	lui	a4,0x2
   1263a:	8526                	mv	a0,s1
   1263c:	8f3d                	xor	a4,a4,a5
   1263e:	86da                	mv	a3,s6
   12640:	864a                	mv	a2,s2
   12642:	02000593          	li	a1,32
   12646:	c96ff0ef          	jal	ra,11adc <pad>
   1264a:	4542                	lw	a0,16(sp)
   1264c:	012b5363          	bge	s6,s2,12652 <fmt_fp+0xafc>
   12650:	854a                	mv	a0,s2
   12652:	2501                	sext.w	a0,a0
   12654:	df8ff06f          	j	11c4c <fmt_fp+0xf6>
   12658:	177d                	addi	a4,a4,-1
   1265a:	01770023          	sb	s7,0(a4) # 2000 <exit-0xe120>
   1265e:	bf69                	j	125f8 <fmt_fp+0xaa2>
   12660:	4401                	li	s0,0
   12662:	bd09                	j	12474 <fmt_fp+0x91e>
   12664:	01abe463          	bltu	s7,s10,1266c <fmt_fp+0xb16>
   12668:	004b8d13          	addi	s10,s7,4
   1266c:	7779                	lui	a4,0xffffe
   1266e:	6689                	lui	a3,0x2
   12670:	31070993          	addi	s3,a4,784 # ffffffffffffe310 <__BSS_END__+0xfffffffffffe5758>
   12674:	d1068793          	addi	a5,a3,-752 # 1d10 <exit-0xe410>
   12678:	97ce                	add	a5,a5,s3
   1267a:	0090                	addi	a2,sp,64
   1267c:	00c789b3          	add	s3,a5,a2
   12680:	d1068793          	addi	a5,a3,-752
   12684:	97ba                	add	a5,a5,a4
   12686:	97b2                	add	a5,a5,a2
   12688:	ec3e                	sd	a5,24(sp)
   1268a:	00898793          	addi	a5,s3,8
   1268e:	8a5e                	mv	s4,s7
   12690:	00998a93          	addi	s5,s3,9
   12694:	f03e                	sd	a5,32(sp)
   12696:	01aa7463          	bgeu	s4,s10,1269e <fmt_fp+0xb48>
   1269a:	02045c63          	bgez	s0,126d2 <fmt_fp+0xb7c>
   1269e:	0124061b          	addiw	a2,s0,18
   126a2:	8526                	mv	a0,s1
   126a4:	4701                	li	a4,0
   126a6:	46c9                	li	a3,18
   126a8:	03000593          	li	a1,48
   126ac:	c30ff0ef          	jal	ra,11adc <pad>
   126b0:	6789                	lui	a5,0x2
   126b2:	7679                	lui	a2,0xffffe
   126b4:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   126b8:	97b2                	add	a5,a5,a2
   126ba:	0098                	addi	a4,sp,64
   126bc:	00e78633          	add	a2,a5,a4
   126c0:	67a2                	ld	a5,8(sp)
   126c2:	30c60613          	addi	a2,a2,780 # ffffffffffffe30c <__BSS_END__+0xfffffffffffe5754>
   126c6:	8526                	mv	a0,s1
   126c8:	8e1d                	sub	a2,a2,a5
   126ca:	85be                	mv	a1,a5
   126cc:	bfaff0ef          	jal	ra,11ac6 <out>
   126d0:	b79d                	j	12636 <fmt_fp+0xae0>
   126d2:	000a6503          	lwu	a0,0(s4)
   126d6:	85d6                	mv	a1,s5
   126d8:	b86ff0ef          	jal	ra,11a5e <fmt_u>
   126dc:	85aa                	mv	a1,a0
   126de:	01551863          	bne	a0,s5,126ee <fmt_fp+0xb98>
   126e2:	67e2                	ld	a5,24(sp)
   126e4:	7582                	ld	a1,32(sp)
   126e6:	03000713          	li	a4,48
   126ea:	30e78c23          	sb	a4,792(a5)
   126ee:	00040d9b          	sext.w	s11,s0
   126f2:	872e                	mv	a4,a1
   126f4:	037a1963          	bne	s4,s7,12726 <fmt_fp+0xbd0>
   126f8:	4605                	li	a2,1
   126fa:	8526                	mv	a0,s1
   126fc:	00158c13          	addi	s8,a1,1
   12700:	bc6ff0ef          	jal	ra,11ac6 <out>
   12704:	01bce6b3          	or	a3,s9,s11
   12708:	ca85                	beqz	a3,12738 <fmt_fp+0xbe2>
   1270a:	4605                	li	a2,1
   1270c:	00003597          	auipc	a1,0x3
   12710:	73c58593          	addi	a1,a1,1852 # 15e48 <small_cnt_tab+0xa0>
   12714:	8526                	mv	a0,s1
   12716:	bb0ff0ef          	jal	ra,11ac6 <out>
   1271a:	a839                	j	12738 <fmt_fp+0xbe2>
   1271c:	177d                	addi	a4,a4,-1
   1271e:	03000793          	li	a5,48
   12722:	00f70023          	sb	a5,0(a4)
   12726:	fee9ebe3          	bltu	s3,a4,1271c <fmt_fp+0xbc6>
   1272a:	4701                	li	a4,0
   1272c:	0135e463          	bltu	a1,s3,12734 <fmt_fp+0xbde>
   12730:	40b98733          	sub	a4,s3,a1
   12734:	00e58c33          	add	s8,a1,a4
   12738:	418a86b3          	sub	a3,s5,s8
   1273c:	8622                	mv	a2,s0
   1273e:	0086d363          	bge	a3,s0,12744 <fmt_fp+0xbee>
   12742:	8636                	mv	a2,a3
   12744:	85e2                	mv	a1,s8
   12746:	8526                	mv	a0,s1
   12748:	f436                	sd	a3,40(sp)
   1274a:	b7cff0ef          	jal	ra,11ac6 <out>
   1274e:	76a2                	ld	a3,40(sp)
   12750:	0a11                	addi	s4,s4,4
   12752:	40dd843b          	subw	s0,s11,a3
   12756:	b781                	j	12696 <fmt_fp+0xb40>

0000000000012758 <printf_core>:
   12758:	800007b7          	lui	a5,0x80000
   1275c:	716d                	addi	sp,sp,-272
   1275e:	fff7c793          	not	a5,a5
   12762:	cc3e                	sw	a5,24(sp)
   12764:	67cd                	lui	a5,0x13
   12766:	8897879b          	addiw	a5,a5,-1911
   1276a:	e222                	sd	s0,256(sp)
   1276c:	f9ca                	sd	s2,240(sp)
   1276e:	f5ce                	sd	s3,232(sp)
   12770:	f1d2                	sd	s4,224(sp)
   12772:	edd6                	sd	s5,216(sp)
   12774:	e5de                	sd	s7,200(sp)
   12776:	f56e                	sd	s11,168(sp)
   12778:	e606                	sd	ra,264(sp)
   1277a:	fda6                	sd	s1,248(sp)
   1277c:	e9da                	sd	s6,208(sp)
   1277e:	e1e2                	sd	s8,192(sp)
   12780:	fd66                	sd	s9,184(sp)
   12782:	f96a                	sd	s10,176(sp)
   12784:	842a                	mv	s0,a0
   12786:	8a32                	mv	s4,a2
   12788:	e036                	sd	a3,0(sp)
   1278a:	8aba                	mv	s5,a4
   1278c:	e0ae                	sd	a1,64(sp)
   1278e:	4d81                	li	s11,0
   12790:	4901                	li	s2,0
   12792:	4b81                	li	s7,0
   12794:	ce3e                	sw	a5,28(sp)
   12796:	00003997          	auipc	s3,0x3
   1279a:	6ba98993          	addi	s3,s3,1722 # 15e50 <small_cnt_tab+0xa8>
   1279e:	6d06                	ld	s10,64(sp)
   127a0:	012d893b          	addw	s2,s11,s2
   127a4:	8c4a                	mv	s8,s2
   127a6:	000d4783          	lbu	a5,0(s10)
   127aa:	5e078863          	beqz	a5,12d9a <printf_core+0x642>
   127ae:	02500713          	li	a4,37
   127b2:	6d86                	ld	s11,64(sp)
   127b4:	000dc783          	lbu	a5,0(s11)
   127b8:	c399                	beqz	a5,127be <printf_core+0x66>
   127ba:	00e79563          	bne	a5,a4,127c4 <printf_core+0x6c>
   127be:	02500713          	li	a4,37
   127c2:	a039                	j	127d0 <printf_core+0x78>
   127c4:	0d85                	addi	s11,s11,1
   127c6:	e0ee                	sd	s11,64(sp)
   127c8:	b7ed                	j	127b2 <printf_core+0x5a>
   127ca:	0789                	addi	a5,a5,2
   127cc:	0d85                	addi	s11,s11,1
   127ce:	e0be                	sd	a5,64(sp)
   127d0:	6786                	ld	a5,64(sp)
   127d2:	0007c683          	lbu	a3,0(a5) # 13000 <memcpy+0x118>
   127d6:	00e69663          	bne	a3,a4,127e2 <printf_core+0x8a>
   127da:	0017c683          	lbu	a3,1(a5)
   127de:	fee686e3          	beq	a3,a4,127ca <printf_core+0x72>
   127e2:	47e2                	lw	a5,24(sp)
   127e4:	41ad8db3          	sub	s11,s11,s10
   127e8:	418787bb          	subw	a5,a5,s8
   127ec:	e43e                	sd	a5,8(sp)
   127ee:	55b7c963          	blt	a5,s11,12d40 <printf_core+0x5e8>
   127f2:	2d81                	sext.w	s11,s11
   127f4:	c411                	beqz	s0,12800 <printf_core+0xa8>
   127f6:	866e                	mv	a2,s11
   127f8:	85ea                	mv	a1,s10
   127fa:	8522                	mv	a0,s0
   127fc:	acaff0ef          	jal	ra,11ac6 <out>
   12800:	520d9d63          	bnez	s11,12d3a <printf_core+0x5e2>
   12804:	6706                	ld	a4,64(sp)
   12806:	47a5                	li	a5,9
   12808:	00174683          	lbu	a3,1(a4)
   1280c:	fd06869b          	addiw	a3,a3,-48
   12810:	12d7ed63          	bltu	a5,a3,1294a <printf_core+0x1f2>
   12814:	00274603          	lbu	a2,2(a4)
   12818:	02400793          	li	a5,36
   1281c:	12f61763          	bne	a2,a5,1294a <printf_core+0x1f2>
   12820:	070d                	addi	a4,a4,3
   12822:	4b85                	li	s7,1
   12824:	4b01                	li	s6,0
   12826:	487d                	li	a6,31
   12828:	4305                	li	t1,1
   1282a:	e0ba                	sd	a4,64(sp)
   1282c:	00074503          	lbu	a0,0(a4)
   12830:	fe05061b          	addiw	a2,a0,-32
   12834:	00c86863          	bltu	a6,a2,12844 <printf_core+0xec>
   12838:	47f2                	lw	a5,28(sp)
   1283a:	00c7d5bb          	srlw	a1,a5,a2
   1283e:	8985                	andi	a1,a1,1
   12840:	10059863          	bnez	a1,12950 <printf_core+0x1f8>
   12844:	02a00613          	li	a2,42
   12848:	12c51f63          	bne	a0,a2,12986 <printf_core+0x22e>
   1284c:	00174603          	lbu	a2,1(a4)
   12850:	45a5                	li	a1,9
   12852:	fd06051b          	addiw	a0,a2,-48
   12856:	10a5e563          	bltu	a1,a0,12960 <printf_core+0x208>
   1285a:	00274503          	lbu	a0,2(a4)
   1285e:	02400593          	li	a1,36
   12862:	0eb51f63          	bne	a0,a1,12960 <printf_core+0x208>
   12866:	060a                	slli	a2,a2,0x2
   12868:	9656                	add	a2,a2,s5
   1286a:	45a9                	li	a1,10
   1286c:	f4b62023          	sw	a1,-192(a2)
   12870:	00174603          	lbu	a2,1(a4)
   12874:	6782                	ld	a5,0(sp)
   12876:	070d                	addi	a4,a4,3
   12878:	0612                	slli	a2,a2,0x4
   1287a:	963e                	add	a2,a2,a5
   1287c:	d0062483          	lw	s1,-768(a2)
   12880:	4b85                	li	s7,1
   12882:	e0ba                	sd	a4,64(sp)
   12884:	0004d763          	bgez	s1,12892 <printf_core+0x13a>
   12888:	6709                	lui	a4,0x2
   1288a:	00eb6b33          	or	s6,s6,a4
   1288e:	409004bb          	negw	s1,s1
   12892:	6706                	ld	a4,64(sp)
   12894:	02e00613          	li	a2,46
   12898:	00074583          	lbu	a1,0(a4) # 2000 <exit-0xe120>
   1289c:	12c59663          	bne	a1,a2,129c8 <printf_core+0x270>
   128a0:	00174583          	lbu	a1,1(a4)
   128a4:	02a00613          	li	a2,42
   128a8:	10c59663          	bne	a1,a2,129b4 <printf_core+0x25c>
   128ac:	00274603          	lbu	a2,2(a4)
   128b0:	45a5                	li	a1,9
   128b2:	fd06051b          	addiw	a0,a2,-48
   128b6:	0ea5e163          	bltu	a1,a0,12998 <printf_core+0x240>
   128ba:	00374503          	lbu	a0,3(a4)
   128be:	02400593          	li	a1,36
   128c2:	0cb51b63          	bne	a0,a1,12998 <printf_core+0x240>
   128c6:	060a                	slli	a2,a2,0x2
   128c8:	9656                	add	a2,a2,s5
   128ca:	45a9                	li	a1,10
   128cc:	f4b62023          	sw	a1,-192(a2)
   128d0:	00274603          	lbu	a2,2(a4)
   128d4:	6782                	ld	a5,0(sp)
   128d6:	0711                	addi	a4,a4,4
   128d8:	0612                	slli	a2,a2,0x4
   128da:	963e                	add	a2,a2,a5
   128dc:	d0062c83          	lw	s9,-768(a2)
   128e0:	fffcce13          	not	t3,s9
   128e4:	e0ba                	sd	a4,64(sp)
   128e6:	01fe5e1b          	srliw	t3,t3,0x1f
   128ea:	4701                	li	a4,0
   128ec:	03900e93          	li	t4,57
   128f0:	03a00313          	li	t1,58
   128f4:	451d                	li	a0,7
   128f6:	6806                	ld	a6,64(sp)
   128f8:	00084603          	lbu	a2,0(a6) # 1000 <exit-0xf120>
   128fc:	fbf6061b          	addiw	a2,a2,-65
   12900:	06cee263          	bltu	t4,a2,12964 <printf_core+0x20c>
   12904:	00180613          	addi	a2,a6,1
   12908:	e0b2                	sd	a2,64(sp)
   1290a:	02071613          	slli	a2,a4,0x20
   1290e:	9201                	srli	a2,a2,0x20
   12910:	02660633          	mul	a2,a2,t1
   12914:	00084583          	lbu	a1,0(a6)
   12918:	00003797          	auipc	a5,0x3
   1291c:	6d878793          	addi	a5,a5,1752 # 15ff0 <states>
   12920:	fbf5859b          	addiw	a1,a1,-65
   12924:	963e                	add	a2,a2,a5
   12926:	962e                	add	a2,a2,a1
   12928:	00064f03          	lbu	t5,0(a2)
   1292c:	ffff061b          	addiw	a2,t5,-1
   12930:	000f059b          	sext.w	a1,t5
   12934:	08c57d63          	bgeu	a0,a2,129ce <printf_core+0x276>
   12938:	c595                	beqz	a1,12964 <printf_core+0x20c>
   1293a:	466d                	li	a2,27
   1293c:	08c59b63          	bne	a1,a2,129d2 <printf_core+0x27a>
   12940:	567d                	li	a2,-1
   12942:	02c69163          	bne	a3,a2,12964 <printf_core+0x20c>
   12946:	e075                	bnez	s0,12a2a <printf_core+0x2d2>
   12948:	bd99                	j	1279e <printf_core+0x46>
   1294a:	0705                	addi	a4,a4,1
   1294c:	56fd                	li	a3,-1
   1294e:	bdd9                	j	12824 <printf_core+0xcc>
   12950:	00c3163b          	sllw	a2,t1,a2
   12954:	00cb6633          	or	a2,s6,a2
   12958:	00060b1b          	sext.w	s6,a2
   1295c:	0705                	addi	a4,a4,1
   1295e:	b5f1                	j	1282a <printf_core+0xd2>
   12960:	000b8863          	beqz	s7,12970 <printf_core+0x218>
   12964:	601000ef          	jal	ra,13764 <__errno_location>
   12968:	47d9                	li	a5,22
   1296a:	c11c                	sw	a5,0(a0)
   1296c:	597d                	li	s2,-1
   1296e:	a061                	j	129f6 <printf_core+0x29e>
   12970:	4481                	li	s1,0
   12972:	c801                	beqz	s0,12982 <printf_core+0x22a>
   12974:	000a3603          	ld	a2,0(s4)
   12978:	4204                	lw	s1,0(a2)
   1297a:	00860593          	addi	a1,a2,8
   1297e:	00ba3023          	sd	a1,0(s4)
   12982:	0705                	addi	a4,a4,1
   12984:	bdfd                	j	12882 <printf_core+0x12a>
   12986:	0088                	addi	a0,sp,64
   12988:	e836                	sd	a3,16(sp)
   1298a:	8f2ff0ef          	jal	ra,11a7c <getint>
   1298e:	66c2                	ld	a3,16(sp)
   12990:	84aa                	mv	s1,a0
   12992:	f00550e3          	bgez	a0,12892 <printf_core+0x13a>
   12996:	a66d                	j	12d40 <printf_core+0x5e8>
   12998:	fc0b96e3          	bnez	s7,12964 <printf_core+0x20c>
   1299c:	4c81                	li	s9,0
   1299e:	c809                	beqz	s0,129b0 <printf_core+0x258>
   129a0:	000a3603          	ld	a2,0(s4)
   129a4:	00062c83          	lw	s9,0(a2)
   129a8:	00860593          	addi	a1,a2,8
   129ac:	00ba3023          	sd	a1,0(s4)
   129b0:	0709                	addi	a4,a4,2
   129b2:	b73d                	j	128e0 <printf_core+0x188>
   129b4:	0705                	addi	a4,a4,1
   129b6:	0088                	addi	a0,sp,64
   129b8:	e836                	sd	a3,16(sp)
   129ba:	e0ba                	sd	a4,64(sp)
   129bc:	8c0ff0ef          	jal	ra,11a7c <getint>
   129c0:	66c2                	ld	a3,16(sp)
   129c2:	8caa                	mv	s9,a0
   129c4:	4e05                	li	t3,1
   129c6:	b715                	j	128ea <printf_core+0x192>
   129c8:	4e01                	li	t3,0
   129ca:	5cfd                	li	s9,-1
   129cc:	bf39                	j	128ea <printf_core+0x192>
   129ce:	872e                	mv	a4,a1
   129d0:	b71d                	j	128f6 <printf_core+0x19e>
   129d2:	567d                	li	a2,-1
   129d4:	00c68f63          	beq	a3,a2,129f2 <printf_core+0x29a>
   129d8:	6782                	ld	a5,0(sp)
   129da:	00269613          	slli	a2,a3,0x2
   129de:	0692                	slli	a3,a3,0x4
   129e0:	9656                	add	a2,a2,s5
   129e2:	96be                	add	a3,a3,a5
   129e4:	01e62023          	sw	t5,0(a2)
   129e8:	6290                	ld	a2,0(a3)
   129ea:	6694                	ld	a3,8(a3)
   129ec:	e8b2                	sd	a2,80(sp)
   129ee:	ecb6                	sd	a3,88(sp)
   129f0:	bf99                	j	12946 <printf_core+0x1ee>
   129f2:	e015                	bnez	s0,12a16 <printf_core+0x2be>
   129f4:	4901                	li	s2,0
   129f6:	60b2                	ld	ra,264(sp)
   129f8:	6412                	ld	s0,256(sp)
   129fa:	74ee                	ld	s1,248(sp)
   129fc:	79ae                	ld	s3,232(sp)
   129fe:	7a0e                	ld	s4,224(sp)
   12a00:	6aee                	ld	s5,216(sp)
   12a02:	6b4e                	ld	s6,208(sp)
   12a04:	6bae                	ld	s7,200(sp)
   12a06:	6c0e                	ld	s8,192(sp)
   12a08:	7cea                	ld	s9,184(sp)
   12a0a:	7d4a                	ld	s10,176(sp)
   12a0c:	7daa                	ld	s11,168(sp)
   12a0e:	854a                	mv	a0,s2
   12a10:	794e                	ld	s2,240(sp)
   12a12:	6151                	addi	sp,sp,272
   12a14:	8082                	ret
   12a16:	8652                	mv	a2,s4
   12a18:	0888                	addi	a0,sp,80
   12a1a:	f43a                	sd	a4,40(sp)
   12a1c:	f072                	sd	t3,32(sp)
   12a1e:	e842                	sd	a6,16(sp)
   12a20:	f91fe0ef          	jal	ra,119b0 <pop_arg>
   12a24:	6842                	ld	a6,16(sp)
   12a26:	7e02                	ld	t3,32(sp)
   12a28:	7722                	ld	a4,40(sp)
   12a2a:	00084683          	lbu	a3,0(a6)
   12a2e:	0006881b          	sext.w	a6,a3
   12a32:	c719                	beqz	a4,12a40 <printf_core+0x2e8>
   12a34:	8abd                	andi	a3,a3,15
   12a36:	460d                	li	a2,3
   12a38:	00c69463          	bne	a3,a2,12a40 <printf_core+0x2e8>
   12a3c:	0df87813          	andi	a6,a6,223
   12a40:	00db5693          	srli	a3,s6,0xd
   12a44:	8a85                	andi	a3,a3,1
   12a46:	c689                	beqz	a3,12a50 <printf_core+0x2f8>
   12a48:	76c1                	lui	a3,0xffff0
   12a4a:	16fd                	addi	a3,a3,-1
   12a4c:	00db7b33          	and	s6,s6,a3
   12a50:	fbf8069b          	addiw	a3,a6,-65
   12a54:	0006859b          	sext.w	a1,a3
   12a58:	03700613          	li	a2,55
   12a5c:	32b66963          	bltu	a2,a1,12d8e <printf_core+0x636>
   12a60:	02069613          	slli	a2,a3,0x20
   12a64:	01e65693          	srli	a3,a2,0x1e
   12a68:	00003617          	auipc	a2,0x3
   12a6c:	40060613          	addi	a2,a2,1024 # 15e68 <small_cnt_tab+0xc0>
   12a70:	96b2                	add	a3,a3,a2
   12a72:	4294                	lw	a3,0(a3)
   12a74:	96b2                	add	a3,a3,a2
   12a76:	8682                	jr	a3
   12a78:	479d                	li	a5,7
   12a7a:	2ce7e063          	bltu	a5,a4,12d3a <printf_core+0x5e2>
   12a7e:	00003697          	auipc	a3,0x3
   12a82:	4ca68693          	addi	a3,a3,1226 # 15f48 <small_cnt_tab+0x1a0>
   12a86:	070a                	slli	a4,a4,0x2
   12a88:	9736                	add	a4,a4,a3
   12a8a:	431c                	lw	a5,0(a4)
   12a8c:	97b6                	add	a5,a5,a3
   12a8e:	8782                	jr	a5
   12a90:	67c6                	ld	a5,80(sp)
   12a92:	0187a023          	sw	s8,0(a5)
   12a96:	b321                	j	1279e <printf_core+0x46>
   12a98:	67c6                	ld	a5,80(sp)
   12a9a:	01279023          	sh	s2,0(a5)
   12a9e:	b301                	j	1279e <printf_core+0x46>
   12aa0:	67c6                	ld	a5,80(sp)
   12aa2:	01278023          	sb	s2,0(a5)
   12aa6:	b9e5                	j	1279e <printf_core+0x46>
   12aa8:	67c6                	ld	a5,80(sp)
   12aaa:	0127b023          	sd	s2,0(a5)
   12aae:	b9c5                	j	1279e <printf_core+0x46>
   12ab0:	8766                	mv	a4,s9
   12ab2:	46c1                	li	a3,16
   12ab4:	2c81                	sext.w	s9,s9
   12ab6:	00dcf363          	bgeu	s9,a3,12abc <printf_core+0x364>
   12aba:	4741                	li	a4,16
   12abc:	00070c9b          	sext.w	s9,a4
   12ac0:	008b6b13          	ori	s6,s6,8
   12ac4:	07800813          	li	a6,120
   12ac8:	6646                	ld	a2,80(sp)
   12aca:	02087593          	andi	a1,a6,32
   12ace:	09f10d13          	addi	s10,sp,159
   12ad2:	8732                	mv	a4,a2
   12ad4:	00003517          	auipc	a0,0x3
   12ad8:	6ec50513          	addi	a0,a0,1772 # 161c0 <xdigits>
   12adc:	ef79                	bnez	a4,12bba <printf_core+0x462>
   12ade:	834e                	mv	t1,s3
   12ae0:	ca09                	beqz	a2,12af2 <printf_core+0x39a>
   12ae2:	008b7713          	andi	a4,s6,8
   12ae6:	c711                	beqz	a4,12af2 <printf_core+0x39a>
   12ae8:	00485813          	srli	a6,a6,0x4
   12aec:	01098333          	add	t1,s3,a6
   12af0:	4d89                	li	s11,2
   12af2:	000e0863          	beqz	t3,12b02 <printf_core+0x3aa>
   12af6:	240cc563          	bltz	s9,12d40 <printf_core+0x5e8>
   12afa:	7741                	lui	a4,0xffff0
   12afc:	177d                	addi	a4,a4,-1
   12afe:	00eb7b33          	and	s6,s6,a4
   12b02:	66c6                	ld	a3,80(sp)
   12b04:	09f10613          	addi	a2,sp,159
   12b08:	e299                	bnez	a3,12b0e <printf_core+0x3b6>
   12b0a:	280c8663          	beqz	s9,12d96 <printf_core+0x63e>
   12b0e:	41a60733          	sub	a4,a2,s10
   12b12:	0016b693          	seqz	a3,a3
   12b16:	9736                	add	a4,a4,a3
   12b18:	01975363          	bge	a4,s9,12b1e <printf_core+0x3c6>
   12b1c:	8766                	mv	a4,s9
   12b1e:	00070c9b          	sext.w	s9,a4
   12b22:	41a60c33          	sub	s8,a2,s10
   12b26:	018cd463          	bge	s9,s8,12b2e <printf_core+0x3d6>
   12b2a:	000c0c9b          	sext.w	s9,s8
   12b2e:	47e2                	lw	a5,24(sp)
   12b30:	41b7873b          	subw	a4,a5,s11
   12b34:	21974663          	blt	a4,s9,12d40 <printf_core+0x5e8>
   12b38:	01bc87bb          	addw	a5,s9,s11
   12b3c:	873e                	mv	a4,a5
   12b3e:	0097d363          	bge	a5,s1,12b44 <printf_core+0x3ec>
   12b42:	8726                	mv	a4,s1
   12b44:	0007049b          	sext.w	s1,a4
   12b48:	6722                	ld	a4,8(sp)
   12b4a:	e81a                	sd	t1,16(sp)
   12b4c:	1e974a63          	blt	a4,s1,12d40 <printf_core+0x5e8>
   12b50:	86be                	mv	a3,a5
   12b52:	875a                	mv	a4,s6
   12b54:	8626                	mv	a2,s1
   12b56:	02000593          	li	a1,32
   12b5a:	8522                	mv	a0,s0
   12b5c:	e43e                	sd	a5,8(sp)
   12b5e:	f7ffe0ef          	jal	ra,11adc <pad>
   12b62:	6342                	ld	t1,16(sp)
   12b64:	866e                	mv	a2,s11
   12b66:	8522                	mv	a0,s0
   12b68:	859a                	mv	a1,t1
   12b6a:	f5dfe0ef          	jal	ra,11ac6 <out>
   12b6e:	67a2                	ld	a5,8(sp)
   12b70:	6741                	lui	a4,0x10
   12b72:	00eb4733          	xor	a4,s6,a4
   12b76:	86be                	mv	a3,a5
   12b78:	8626                	mv	a2,s1
   12b7a:	03000593          	li	a1,48
   12b7e:	8522                	mv	a0,s0
   12b80:	f5dfe0ef          	jal	ra,11adc <pad>
   12b84:	4701                	li	a4,0
   12b86:	000c069b          	sext.w	a3,s8
   12b8a:	8666                	mv	a2,s9
   12b8c:	03000593          	li	a1,48
   12b90:	8522                	mv	a0,s0
   12b92:	f4bfe0ef          	jal	ra,11adc <pad>
   12b96:	8662                	mv	a2,s8
   12b98:	85ea                	mv	a1,s10
   12b9a:	8522                	mv	a0,s0
   12b9c:	f2bfe0ef          	jal	ra,11ac6 <out>
   12ba0:	67a2                	ld	a5,8(sp)
   12ba2:	6709                	lui	a4,0x2
   12ba4:	00eb4733          	xor	a4,s6,a4
   12ba8:	86be                	mv	a3,a5
   12baa:	8626                	mv	a2,s1
   12bac:	02000593          	li	a1,32
   12bb0:	8522                	mv	a0,s0
   12bb2:	f2bfe0ef          	jal	ra,11adc <pad>
   12bb6:	8da6                	mv	s11,s1
   12bb8:	b6dd                	j	1279e <printf_core+0x46>
   12bba:	00f77693          	andi	a3,a4,15
   12bbe:	96aa                	add	a3,a3,a0
   12bc0:	0006c683          	lbu	a3,0(a3)
   12bc4:	1d7d                	addi	s10,s10,-1
   12bc6:	8311                	srli	a4,a4,0x4
   12bc8:	8ecd                	or	a3,a3,a1
   12bca:	00dd0023          	sb	a3,0(s10)
   12bce:	b739                	j	12adc <printf_core+0x384>
   12bd0:	66c6                	ld	a3,80(sp)
   12bd2:	09f10d13          	addi	s10,sp,159
   12bd6:	876a                	mv	a4,s10
   12bd8:	ee89                	bnez	a3,12bf2 <printf_core+0x49a>
   12bda:	008b7693          	andi	a3,s6,8
   12bde:	834e                	mv	t1,s3
   12be0:	f00689e3          	beqz	a3,12af2 <printf_core+0x39a>
   12be4:	41a70733          	sub	a4,a4,s10
   12be8:	f19745e3          	blt	a4,s9,12af2 <printf_core+0x39a>
   12bec:	00170c9b          	addiw	s9,a4,1
   12bf0:	b709                	j	12af2 <printf_core+0x39a>
   12bf2:	0076f613          	andi	a2,a3,7
   12bf6:	1d7d                	addi	s10,s10,-1
   12bf8:	0306061b          	addiw	a2,a2,48
   12bfc:	00cd0023          	sb	a2,0(s10)
   12c00:	828d                	srli	a3,a3,0x3
   12c02:	bfd9                	j	12bd8 <printf_core+0x480>
   12c04:	6746                	ld	a4,80(sp)
   12c06:	02075263          	bgez	a4,12c2a <printf_core+0x4d2>
   12c0a:	40e00733          	neg	a4,a4
   12c0e:	e8ba                	sd	a4,80(sp)
   12c10:	4d85                	li	s11,1
   12c12:	834e                	mv	t1,s3
   12c14:	6546                	ld	a0,80(sp)
   12c16:	09f10593          	addi	a1,sp,159
   12c1a:	f01a                	sd	t1,32(sp)
   12c1c:	e872                	sd	t3,16(sp)
   12c1e:	e41fe0ef          	jal	ra,11a5e <fmt_u>
   12c22:	7302                	ld	t1,32(sp)
   12c24:	6e42                	ld	t3,16(sp)
   12c26:	8d2a                	mv	s10,a0
   12c28:	b5e9                	j	12af2 <printf_core+0x39a>
   12c2a:	00bb5713          	srli	a4,s6,0xb
   12c2e:	8b05                	andi	a4,a4,1
   12c30:	eb11                	bnez	a4,12c44 <printf_core+0x4ec>
   12c32:	001b7713          	andi	a4,s6,1
   12c36:	df71                	beqz	a4,12c12 <printf_core+0x4ba>
   12c38:	4d85                	li	s11,1
   12c3a:	00003317          	auipc	t1,0x3
   12c3e:	21830313          	addi	t1,t1,536 # 15e52 <small_cnt_tab+0xaa>
   12c42:	bfc9                	j	12c14 <printf_core+0x4bc>
   12c44:	4d85                	li	s11,1
   12c46:	00003317          	auipc	t1,0x3
   12c4a:	20b30313          	addi	t1,t1,523 # 15e51 <small_cnt_tab+0xa9>
   12c4e:	b7d9                	j	12c14 <printf_core+0x4bc>
   12c50:	6746                	ld	a4,80(sp)
   12c52:	834e                	mv	t1,s3
   12c54:	4c85                	li	s9,1
   12c56:	08e10f23          	sb	a4,158(sp)
   12c5a:	7741                	lui	a4,0xffff0
   12c5c:	177d                	addi	a4,a4,-1
   12c5e:	00eb7b33          	and	s6,s6,a4
   12c62:	09f10613          	addi	a2,sp,159
   12c66:	09e10d13          	addi	s10,sp,158
   12c6a:	bd65                	j	12b22 <printf_core+0x3ca>
   12c6c:	2f9000ef          	jal	ra,13764 <__errno_location>
   12c70:	4108                	lw	a0,0(a0)
   12c72:	323000ef          	jal	ra,13794 <strerror>
   12c76:	8d2a                	mv	s10,a0
   12c78:	85e6                	mv	a1,s9
   12c7a:	000cd663          	bgez	s9,12c86 <printf_core+0x52e>
   12c7e:	800005b7          	lui	a1,0x80000
   12c82:	fff5c593          	not	a1,a1
   12c86:	856a                	mv	a0,s10
   12c88:	780000ef          	jal	ra,13408 <strnlen>
   12c8c:	00ad0633          	add	a2,s10,a0
   12c90:	000cd563          	bgez	s9,12c9a <printf_core+0x542>
   12c94:	00064703          	lbu	a4,0(a2)
   12c98:	e745                	bnez	a4,12d40 <printf_core+0x5e8>
   12c9a:	7741                	lui	a4,0xffff0
   12c9c:	177d                	addi	a4,a4,-1
   12c9e:	00050c9b          	sext.w	s9,a0
   12ca2:	00eb7b33          	and	s6,s6,a4
   12ca6:	834e                	mv	t1,s3
   12ca8:	bdad                	j	12b22 <printf_core+0x3ca>
   12caa:	6d46                	ld	s10,80(sp)
   12cac:	fc0d16e3          	bnez	s10,12c78 <printf_core+0x520>
   12cb0:	00003d17          	auipc	s10,0x3
   12cb4:	1b0d0d13          	addi	s10,s10,432 # 15e60 <small_cnt_tab+0xb8>
   12cb8:	b7c1                	j	12c78 <printf_core+0x520>
   12cba:	6746                	ld	a4,80(sp)
   12cbc:	c682                	sw	zero,76(sp)
   12cbe:	5cfd                	li	s9,-1
   12cc0:	c4ba                	sw	a4,72(sp)
   12cc2:	00b8                	addi	a4,sp,72
   12cc4:	e8ba                	sd	a4,80(sp)
   12cc6:	6c46                	ld	s8,80(sp)
   12cc8:	4d01                	li	s10,0
   12cca:	1834                	addi	a3,sp,56
   12ccc:	8de2                	mv	s11,s8
   12cce:	039d7163          	bgeu	s10,s9,12cf0 <printf_core+0x598>
   12cd2:	000da583          	lw	a1,0(s11)
   12cd6:	cd89                	beqz	a1,12cf0 <printf_core+0x598>
   12cd8:	8536                	mv	a0,a3
   12cda:	0d91                	addi	s11,s11,4
   12cdc:	e836                	sd	a3,16(sp)
   12cde:	3c1000ef          	jal	ra,1389e <wctomb>
   12ce2:	c80545e3          	bltz	a0,1296c <printf_core+0x214>
   12ce6:	41ac8733          	sub	a4,s9,s10
   12cea:	66c2                	ld	a3,16(sp)
   12cec:	04a77f63          	bgeu	a4,a0,12d4a <printf_core+0x5f2>
   12cf0:	80000737          	lui	a4,0x80000
   12cf4:	fff74713          	not	a4,a4
   12cf8:	05a76463          	bltu	a4,s10,12d40 <printf_core+0x5e8>
   12cfc:	000d0c9b          	sext.w	s9,s10
   12d00:	875a                	mv	a4,s6
   12d02:	86e6                	mv	a3,s9
   12d04:	8626                	mv	a2,s1
   12d06:	02000593          	li	a1,32
   12d0a:	8522                	mv	a0,s0
   12d0c:	dd1fe0ef          	jal	ra,11adc <pad>
   12d10:	183c                	addi	a5,sp,56
   12d12:	4d81                	li	s11,0
   12d14:	e83e                	sd	a5,16(sp)
   12d16:	03adec63          	bltu	s11,s10,12d4e <printf_core+0x5f6>
   12d1a:	6709                	lui	a4,0x2
   12d1c:	00eb4733          	xor	a4,s6,a4
   12d20:	86e6                	mv	a3,s9
   12d22:	8626                	mv	a2,s1
   12d24:	02000593          	li	a1,32
   12d28:	8522                	mv	a0,s0
   12d2a:	db3fe0ef          	jal	ra,11adc <pad>
   12d2e:	00048d9b          	sext.w	s11,s1
   12d32:	0194d463          	bge	s1,s9,12d3a <printf_core+0x5e2>
   12d36:	000c8d9b          	sext.w	s11,s9
   12d3a:	67a2                	ld	a5,8(sp)
   12d3c:	a7b7d1e3          	bge	a5,s11,1279e <printf_core+0x46>
   12d40:	225000ef          	jal	ra,13764 <__errno_location>
   12d44:	04b00793          	li	a5,75
   12d48:	b10d                	j	1296a <printf_core+0x212>
   12d4a:	9d2a                	add	s10,s10,a0
   12d4c:	b749                	j	12cce <printf_core+0x576>
   12d4e:	000c2583          	lw	a1,0(s8)
   12d52:	d5e1                	beqz	a1,12d1a <printf_core+0x5c2>
   12d54:	6542                	ld	a0,16(sp)
   12d56:	0c11                	addi	s8,s8,4
   12d58:	347000ef          	jal	ra,1389e <wctomb>
   12d5c:	9daa                	add	s11,s11,a0
   12d5e:	862a                	mv	a2,a0
   12d60:	fbbd6de3          	bltu	s10,s11,12d1a <printf_core+0x5c2>
   12d64:	65c2                	ld	a1,16(sp)
   12d66:	8522                	mv	a0,s0
   12d68:	d5ffe0ef          	jal	ra,11ac6 <out>
   12d6c:	b76d                	j	12d16 <printf_core+0x5be>
   12d6e:	000e0463          	beqz	t3,12d76 <printf_core+0x61e>
   12d72:	fc0cc7e3          	bltz	s9,12d40 <printf_core+0x5e8>
   12d76:	65c6                	ld	a1,80(sp)
   12d78:	6666                	ld	a2,88(sp)
   12d7a:	87da                	mv	a5,s6
   12d7c:	8766                	mv	a4,s9
   12d7e:	86a6                	mv	a3,s1
   12d80:	8522                	mv	a0,s0
   12d82:	dd5fe0ef          	jal	ra,11b56 <fmt_fp>
   12d86:	8daa                	mv	s11,a0
   12d88:	fa0559e3          	bgez	a0,12d3a <printf_core+0x5e2>
   12d8c:	bf55                	j	12d40 <printf_core+0x5e8>
   12d8e:	834e                	mv	t1,s3
   12d90:	09f10613          	addi	a2,sp,159
   12d94:	b379                	j	12b22 <printf_core+0x3ca>
   12d96:	8d32                	mv	s10,a2
   12d98:	b369                	j	12b22 <printf_core+0x3ca>
   12d9a:	c4041ee3          	bnez	s0,129f6 <printf_core+0x29e>
   12d9e:	c40b8be3          	beqz	s7,129f4 <printf_core+0x29c>
   12da2:	4405                	li	s0,1
   12da4:	44a9                	li	s1,10
   12da6:	00241793          	slli	a5,s0,0x2
   12daa:	97d6                	add	a5,a5,s5
   12dac:	438c                	lw	a1,0(a5)
   12dae:	ed81                	bnez	a1,12dc6 <printf_core+0x66e>
   12db0:	4729                	li	a4,10
   12db2:	00241793          	slli	a5,s0,0x2
   12db6:	97d6                	add	a5,a5,s5
   12db8:	439c                	lw	a5,0(a5)
   12dba:	ba0795e3          	bnez	a5,12964 <printf_core+0x20c>
   12dbe:	0405                	addi	s0,s0,1
   12dc0:	fee419e3          	bne	s0,a4,12db2 <printf_core+0x65a>
   12dc4:	a819                	j	12dda <printf_core+0x682>
   12dc6:	6782                	ld	a5,0(sp)
   12dc8:	00441513          	slli	a0,s0,0x4
   12dcc:	8652                	mv	a2,s4
   12dce:	953e                	add	a0,a0,a5
   12dd0:	0405                	addi	s0,s0,1
   12dd2:	bdffe0ef          	jal	ra,119b0 <pop_arg>
   12dd6:	fc9418e3          	bne	s0,s1,12da6 <printf_core+0x64e>
   12dda:	4905                	li	s2,1
   12ddc:	b929                	j	129f6 <printf_core+0x29e>

0000000000012dde <vfprintf>:
   12dde:	7149                	addi	sp,sp,-368
   12de0:	fa5a                	sd	s6,304(sp)
   12de2:	f65e                	sd	s7,296(sp)
   12de4:	f262                	sd	s8,288(sp)
   12de6:	08010b93          	addi	s7,sp,128
   12dea:	00810c13          	addi	s8,sp,8
   12dee:	8b0a                	mv	s6,sp
   12df0:	f2a2                	sd	s0,352(sp)
   12df2:	e032                	sd	a2,0(sp)
   12df4:	842a                	mv	s0,a0
   12df6:	8762                	mv	a4,s8
   12df8:	86de                	mv	a3,s7
   12dfa:	865a                	mv	a2,s6
   12dfc:	4501                	li	a0,0
   12dfe:	eea6                	sd	s1,344(sp)
   12e00:	fe56                	sd	s5,312(sp)
   12e02:	f686                	sd	ra,360(sp)
   12e04:	eaca                	sd	s2,336(sp)
   12e06:	e6ce                	sd	s3,328(sp)
   12e08:	e2d2                	sd	s4,320(sp)
   12e0a:	8aae                	mv	s5,a1
   12e0c:	e402                	sd	zero,8(sp)
   12e0e:	e802                	sd	zero,16(sp)
   12e10:	ec02                	sd	zero,24(sp)
   12e12:	f002                	sd	zero,32(sp)
   12e14:	f402                	sd	zero,40(sp)
   12e16:	943ff0ef          	jal	ra,12758 <printf_core>
   12e1a:	54fd                	li	s1,-1
   12e1c:	0a054363          	bltz	a0,12ec2 <vfprintf+0xe4>
   12e20:	08c42783          	lw	a5,140(s0)
   12e24:	4981                	li	s3,0
   12e26:	0007c663          	bltz	a5,12e32 <vfprintf+0x54>
   12e2a:	8522                	mv	a0,s0
   12e2c:	28b000ef          	jal	ra,138b6 <__lockfile>
   12e30:	89aa                	mv	s3,a0
   12e32:	401c                	lw	a5,0(s0)
   12e34:	08842703          	lw	a4,136(s0)
   12e38:	0207fa13          	andi	s4,a5,32
   12e3c:	00e04563          	bgtz	a4,12e46 <vfprintf+0x68>
   12e40:	fdf7f793          	andi	a5,a5,-33
   12e44:	c01c                	sw	a5,0(s0)
   12e46:	703c                	ld	a5,96(s0)
   12e48:	ebd1                	bnez	a5,12edc <vfprintf+0xfe>
   12e4a:	181c                	addi	a5,sp,48
   12e4c:	05843903          	ld	s2,88(s0)
   12e50:	ec3c                	sd	a5,88(s0)
   12e52:	05000793          	li	a5,80
   12e56:	f03c                	sd	a5,96(s0)
   12e58:	02043023          	sd	zero,32(s0)
   12e5c:	02043c23          	sd	zero,56(s0)
   12e60:	02043423          	sd	zero,40(s0)
   12e64:	8522                	mv	a0,s0
   12e66:	39d000ef          	jal	ra,13a02 <__towrite>
   12e6a:	54fd                	li	s1,-1
   12e6c:	e909                	bnez	a0,12e7e <vfprintf+0xa0>
   12e6e:	8762                	mv	a4,s8
   12e70:	86de                	mv	a3,s7
   12e72:	865a                	mv	a2,s6
   12e74:	85d6                	mv	a1,s5
   12e76:	8522                	mv	a0,s0
   12e78:	8e1ff0ef          	jal	ra,12758 <printf_core>
   12e7c:	84aa                	mv	s1,a0
   12e7e:	02090463          	beqz	s2,12ea6 <vfprintf+0xc8>
   12e82:	643c                	ld	a5,72(s0)
   12e84:	4601                	li	a2,0
   12e86:	4581                	li	a1,0
   12e88:	8522                	mv	a0,s0
   12e8a:	9782                	jalr	a5
   12e8c:	741c                	ld	a5,40(s0)
   12e8e:	e391                	bnez	a5,12e92 <vfprintf+0xb4>
   12e90:	54fd                	li	s1,-1
   12e92:	05243c23          	sd	s2,88(s0)
   12e96:	06043023          	sd	zero,96(s0)
   12e9a:	02043023          	sd	zero,32(s0)
   12e9e:	02043c23          	sd	zero,56(s0)
   12ea2:	02043423          	sd	zero,40(s0)
   12ea6:	401c                	lw	a5,0(s0)
   12ea8:	0207f713          	andi	a4,a5,32
   12eac:	c311                	beqz	a4,12eb0 <vfprintf+0xd2>
   12eae:	54fd                	li	s1,-1
   12eb0:	00fa6a33          	or	s4,s4,a5
   12eb4:	01442023          	sw	s4,0(s0)
   12eb8:	00098563          	beqz	s3,12ec2 <vfprintf+0xe4>
   12ebc:	8522                	mv	a0,s0
   12ebe:	295000ef          	jal	ra,13952 <__unlockfile>
   12ec2:	70b6                	ld	ra,360(sp)
   12ec4:	7416                	ld	s0,352(sp)
   12ec6:	6956                	ld	s2,336(sp)
   12ec8:	69b6                	ld	s3,328(sp)
   12eca:	6a16                	ld	s4,320(sp)
   12ecc:	7af2                	ld	s5,312(sp)
   12ece:	7b52                	ld	s6,304(sp)
   12ed0:	7bb2                	ld	s7,296(sp)
   12ed2:	7c12                	ld	s8,288(sp)
   12ed4:	8526                	mv	a0,s1
   12ed6:	64f6                	ld	s1,344(sp)
   12ed8:	6175                	addi	sp,sp,368
   12eda:	8082                	ret
   12edc:	02043903          	ld	s2,32(s0)
   12ee0:	f80902e3          	beqz	s2,12e64 <vfprintf+0x86>
   12ee4:	4901                	li	s2,0
   12ee6:	b761                	j	12e6e <vfprintf+0x90>

0000000000012ee8 <memcpy>:
   12ee8:	0035f793          	andi	a5,a1,3
   12eec:	40078363          	beqz	a5,132f2 <memcpy+0x40a>
   12ef0:	22060b63          	beqz	a2,13126 <memcpy+0x23e>
   12ef4:	8e2a                	mv	t3,a0
   12ef6:	a019                	j	12efc <memcpy+0x14>
   12ef8:	22060663          	beqz	a2,13124 <memcpy+0x23c>
   12efc:	0005c703          	lbu	a4,0(a1) # ffffffff80000000 <__BSS_END__+0xffffffff7ffe7448>
   12f00:	0585                	addi	a1,a1,1
   12f02:	0035f793          	andi	a5,a1,3
   12f06:	00ee0023          	sb	a4,0(t3) # 3b9ad000 <__BSS_END__+0x3b994448>
   12f0a:	167d                	addi	a2,a2,-1
   12f0c:	0e05                	addi	t3,t3,1
   12f0e:	f7ed                	bnez	a5,12ef8 <memcpy+0x10>
   12f10:	003e7693          	andi	a3,t3,3
   12f14:	87f2                	mv	a5,t3
   12f16:	20068963          	beqz	a3,13128 <memcpy+0x240>
   12f1a:	7139                	addi	sp,sp,-64
   12f1c:	fc22                	sd	s0,56(sp)
   12f1e:	f826                	sd	s1,48(sp)
   12f20:	f44a                	sd	s2,40(sp)
   12f22:	f04e                	sd	s3,32(sp)
   12f24:	ec52                	sd	s4,24(sp)
   12f26:	e856                	sd	s5,16(sp)
   12f28:	e45a                	sd	s6,8(sp)
   12f2a:	e05e                	sd	s7,0(sp)
   12f2c:	47fd                	li	a5,31
   12f2e:	0ac7f763          	bgeu	a5,a2,12fdc <memcpy+0xf4>
   12f32:	4709                	li	a4,2
   12f34:	0005c803          	lbu	a6,0(a1)
   12f38:	419c                	lw	a5,0(a1)
   12f3a:	30e68f63          	beq	a3,a4,13258 <memcpy+0x370>
   12f3e:	470d                	li	a4,3
   12f40:	28e68863          	beq	a3,a4,131d0 <memcpy+0x2e8>
   12f44:	0015c883          	lbu	a7,1(a1)
   12f48:	0025c683          	lbu	a3,2(a1)
   12f4c:	fec60713          	addi	a4,a2,-20
   12f50:	ff077393          	andi	t2,a4,-16
   12f54:	058d                	addi	a1,a1,3
   12f56:	003e0413          	addi	s0,t3,3
   12f5a:	01338913          	addi	s2,t2,19
   12f5e:	00475493          	srli	s1,a4,0x4
   12f62:	010e0023          	sb	a6,0(t3)
   12f66:	011e00a3          	sb	a7,1(t3)
   12f6a:	00de0123          	sb	a3,2(t3)
   12f6e:	9972                	add	s2,s2,t3
   12f70:	832e                	mv	t1,a1
   12f72:	8722                	mv	a4,s0
   12f74:	00132883          	lw	a7,1(t1)
   12f78:	00532803          	lw	a6,5(t1)
   12f7c:	00932683          	lw	a3,9(t1)
   12f80:	0187de1b          	srliw	t3,a5,0x18
   12f84:	00d32783          	lw	a5,13(t1)
   12f88:	0088929b          	slliw	t0,a7,0x8
   12f8c:	00881f9b          	slliw	t6,a6,0x8
   12f90:	00869f1b          	slliw	t5,a3,0x8
   12f94:	0188d89b          	srliw	a7,a7,0x18
   12f98:	0188581b          	srliw	a6,a6,0x18
   12f9c:	0186d69b          	srliw	a3,a3,0x18
   12fa0:	00879e9b          	slliw	t4,a5,0x8
   12fa4:	005e6e33          	or	t3,t3,t0
   12fa8:	01f8e8b3          	or	a7,a7,t6
   12fac:	01e86833          	or	a6,a6,t5
   12fb0:	01d6e6b3          	or	a3,a3,t4
   12fb4:	01c72023          	sw	t3,0(a4) # 2000 <exit-0xe120>
   12fb8:	01172223          	sw	a7,4(a4)
   12fbc:	01072423          	sw	a6,8(a4)
   12fc0:	c754                	sw	a3,12(a4)
   12fc2:	0741                	addi	a4,a4,16
   12fc4:	0341                	addi	t1,t1,16
   12fc6:	fb2717e3          	bne	a4,s2,12f74 <memcpy+0x8c>
   12fca:	00148793          	addi	a5,s1,1
   12fce:	0792                	slli	a5,a5,0x4
   12fd0:	1635                	addi	a2,a2,-19
   12fd2:	40760633          	sub	a2,a2,t2
   12fd6:	00f40e33          	add	t3,s0,a5
   12fda:	95be                	add	a1,a1,a5
   12fdc:	01067793          	andi	a5,a2,16
   12fe0:	00867713          	andi	a4,a2,8
   12fe4:	00467813          	andi	a6,a2,4
   12fe8:	00267693          	andi	a3,a2,2
   12fec:	8a05                	andi	a2,a2,1
   12fee:	34078163          	beqz	a5,13330 <memcpy+0x448>
   12ff2:	00e5c783          	lbu	a5,14(a1)
   12ff6:	0005cb83          	lbu	s7,0(a1)
   12ffa:	0015cb03          	lbu	s6,1(a1)
   12ffe:	0025ca83          	lbu	s5,2(a1)
   13002:	0035ca03          	lbu	s4,3(a1)
   13006:	0045c983          	lbu	s3,4(a1)
   1300a:	0055c903          	lbu	s2,5(a1)
   1300e:	0065c483          	lbu	s1,6(a1)
   13012:	0075c403          	lbu	s0,7(a1)
   13016:	0085c383          	lbu	t2,8(a1)
   1301a:	0095c283          	lbu	t0,9(a1)
   1301e:	00a5cf83          	lbu	t6,10(a1)
   13022:	00b5cf03          	lbu	t5,11(a1)
   13026:	00c5ce83          	lbu	t4,12(a1)
   1302a:	00d5c303          	lbu	t1,13(a1)
   1302e:	00f5c883          	lbu	a7,15(a1)
   13032:	00fe0723          	sb	a5,14(t3)
   13036:	017e0023          	sb	s7,0(t3)
   1303a:	016e00a3          	sb	s6,1(t3)
   1303e:	015e0123          	sb	s5,2(t3)
   13042:	014e01a3          	sb	s4,3(t3)
   13046:	013e0223          	sb	s3,4(t3)
   1304a:	012e02a3          	sb	s2,5(t3)
   1304e:	009e0323          	sb	s1,6(t3)
   13052:	008e03a3          	sb	s0,7(t3)
   13056:	007e0423          	sb	t2,8(t3)
   1305a:	005e04a3          	sb	t0,9(t3)
   1305e:	01fe0523          	sb	t6,10(t3)
   13062:	01ee05a3          	sb	t5,11(t3)
   13066:	01de0623          	sb	t4,12(t3)
   1306a:	006e06a3          	sb	t1,13(t3)
   1306e:	05c1                	addi	a1,a1,16
   13070:	010e0793          	addi	a5,t3,16
   13074:	011e07a3          	sb	a7,15(t3)
   13078:	26070b63          	beqz	a4,132ee <memcpy+0x406>
   1307c:	0065c703          	lbu	a4,6(a1)
   13080:	0005c283          	lbu	t0,0(a1)
   13084:	0015cf83          	lbu	t6,1(a1)
   13088:	0025cf03          	lbu	t5,2(a1)
   1308c:	0035ce83          	lbu	t4,3(a1)
   13090:	0045ce03          	lbu	t3,4(a1)
   13094:	0055c303          	lbu	t1,5(a1)
   13098:	0075c883          	lbu	a7,7(a1)
   1309c:	00e78323          	sb	a4,6(a5)
   130a0:	00578023          	sb	t0,0(a5)
   130a4:	01f780a3          	sb	t6,1(a5)
   130a8:	01e78123          	sb	t5,2(a5)
   130ac:	01d781a3          	sb	t4,3(a5)
   130b0:	01c78223          	sb	t3,4(a5)
   130b4:	006782a3          	sb	t1,5(a5)
   130b8:	05a1                	addi	a1,a1,8
   130ba:	00878713          	addi	a4,a5,8
   130be:	011783a3          	sb	a7,7(a5)
   130c2:	26080563          	beqz	a6,1332c <memcpy+0x444>
   130c6:	0025c783          	lbu	a5,2(a1)
   130ca:	0005c303          	lbu	t1,0(a1)
   130ce:	0015c883          	lbu	a7,1(a1)
   130d2:	0035c803          	lbu	a6,3(a1)
   130d6:	00f70123          	sb	a5,2(a4)
   130da:	00670023          	sb	t1,0(a4)
   130de:	011700a3          	sb	a7,1(a4)
   130e2:	0591                	addi	a1,a1,4
   130e4:	00470793          	addi	a5,a4,4
   130e8:	010701a3          	sb	a6,3(a4)
   130ec:	1e068f63          	beqz	a3,132ea <memcpy+0x402>
   130f0:	0005c703          	lbu	a4,0(a1)
   130f4:	0015c683          	lbu	a3,1(a1)
   130f8:	0589                	addi	a1,a1,2
   130fa:	00e78023          	sb	a4,0(a5)
   130fe:	00d780a3          	sb	a3,1(a5)
   13102:	00278713          	addi	a4,a5,2
   13106:	c609                	beqz	a2,13110 <memcpy+0x228>
   13108:	0005c783          	lbu	a5,0(a1)
   1310c:	00f70023          	sb	a5,0(a4)
   13110:	7462                	ld	s0,56(sp)
   13112:	74c2                	ld	s1,48(sp)
   13114:	7922                	ld	s2,40(sp)
   13116:	7982                	ld	s3,32(sp)
   13118:	6a62                	ld	s4,24(sp)
   1311a:	6ac2                	ld	s5,16(sp)
   1311c:	6b22                	ld	s6,8(sp)
   1311e:	6b82                	ld	s7,0(sp)
   13120:	6121                	addi	sp,sp,64
   13122:	8082                	ret
   13124:	8082                	ret
   13126:	8082                	ret
   13128:	473d                	li	a4,15
   1312a:	04c77963          	bgeu	a4,a2,1317c <memcpy+0x294>
   1312e:	01c5e733          	or	a4,a1,t3
   13132:	8b1d                	andi	a4,a4,7
   13134:	ff060e93          	addi	t4,a2,-16
   13138:	1a071f63          	bnez	a4,132f6 <memcpy+0x40e>
   1313c:	010eb713          	sltiu	a4,t4,16
   13140:	00174713          	xori	a4,a4,1
   13144:	0ff77713          	zext.b	a4,a4
   13148:	1a070763          	beqz	a4,132f6 <memcpy+0x40e>
   1314c:	004ede93          	srli	t4,t4,0x4
   13150:	001e8313          	addi	t1,t4,1
   13154:	872e                	mv	a4,a1
   13156:	00873883          	ld	a7,8(a4)
   1315a:	00073803          	ld	a6,0(a4)
   1315e:	0685                	addi	a3,a3,1
   13160:	0117b423          	sd	a7,8(a5)
   13164:	0107b023          	sd	a6,0(a5)
   13168:	0741                	addi	a4,a4,16
   1316a:	07c1                	addi	a5,a5,16
   1316c:	fe66e5e3          	bltu	a3,t1,13156 <memcpy+0x26e>
   13170:	001e8793          	addi	a5,t4,1
   13174:	0792                	slli	a5,a5,0x4
   13176:	8a3d                	andi	a2,a2,15
   13178:	9e3e                	add	t3,t3,a5
   1317a:	95be                	add	a1,a1,a5
   1317c:	00867693          	andi	a3,a2,8
   13180:	00467713          	andi	a4,a2,4
   13184:	00267793          	andi	a5,a2,2
   13188:	8a05                	andi	a2,a2,1
   1318a:	ca91                	beqz	a3,1319e <memcpy+0x2b6>
   1318c:	0005a803          	lw	a6,0(a1)
   13190:	41d4                	lw	a3,4(a1)
   13192:	0e21                	addi	t3,t3,8
   13194:	05a1                	addi	a1,a1,8
   13196:	ff0e2c23          	sw	a6,-8(t3)
   1319a:	fede2e23          	sw	a3,-4(t3)
   1319e:	c711                	beqz	a4,131aa <memcpy+0x2c2>
   131a0:	4198                	lw	a4,0(a1)
   131a2:	0e11                	addi	t3,t3,4
   131a4:	0591                	addi	a1,a1,4
   131a6:	feee2e23          	sw	a4,-4(t3)
   131aa:	18078563          	beqz	a5,13334 <memcpy+0x44c>
   131ae:	0005c783          	lbu	a5,0(a1)
   131b2:	0015c703          	lbu	a4,1(a1)
   131b6:	0589                	addi	a1,a1,2
   131b8:	00fe0023          	sb	a5,0(t3)
   131bc:	00ee00a3          	sb	a4,1(t3)
   131c0:	002e0793          	addi	a5,t3,2
   131c4:	d22d                	beqz	a2,13126 <memcpy+0x23e>
   131c6:	0005c703          	lbu	a4,0(a1)
   131ca:	00e78023          	sb	a4,0(a5)
   131ce:	8082                	ret
   131d0:	fec60713          	addi	a4,a2,-20
   131d4:	ff077413          	andi	s0,a4,-16
   131d8:	0585                	addi	a1,a1,1
   131da:	001e0493          	addi	s1,t3,1
   131de:	01140393          	addi	t2,s0,17
   131e2:	00475913          	srli	s2,a4,0x4
   131e6:	010e0023          	sb	a6,0(t3)
   131ea:	93f2                	add	t2,t2,t3
   131ec:	832e                	mv	t1,a1
   131ee:	8726                	mv	a4,s1
   131f0:	00332883          	lw	a7,3(t1)
   131f4:	00732803          	lw	a6,7(t1)
   131f8:	00b32683          	lw	a3,11(t1)
   131fc:	0087de1b          	srliw	t3,a5,0x8
   13200:	00f32783          	lw	a5,15(t1)
   13204:	0188929b          	slliw	t0,a7,0x18
   13208:	01881f9b          	slliw	t6,a6,0x18
   1320c:	01869f1b          	slliw	t5,a3,0x18
   13210:	0088d89b          	srliw	a7,a7,0x8
   13214:	0088581b          	srliw	a6,a6,0x8
   13218:	0086d69b          	srliw	a3,a3,0x8
   1321c:	01879e9b          	slliw	t4,a5,0x18
   13220:	005e6e33          	or	t3,t3,t0
   13224:	01f8e8b3          	or	a7,a7,t6
   13228:	01e86833          	or	a6,a6,t5
   1322c:	01d6e6b3          	or	a3,a3,t4
   13230:	01c72023          	sw	t3,0(a4)
   13234:	01172223          	sw	a7,4(a4)
   13238:	01072423          	sw	a6,8(a4)
   1323c:	c754                	sw	a3,12(a4)
   1323e:	0741                	addi	a4,a4,16
   13240:	0341                	addi	t1,t1,16
   13242:	fa7717e3          	bne	a4,t2,131f0 <memcpy+0x308>
   13246:	00190793          	addi	a5,s2,1
   1324a:	0792                	slli	a5,a5,0x4
   1324c:	163d                	addi	a2,a2,-17
   1324e:	8e01                	sub	a2,a2,s0
   13250:	00f48e33          	add	t3,s1,a5
   13254:	95be                	add	a1,a1,a5
   13256:	b359                	j	12fdc <memcpy+0xf4>
   13258:	0015c683          	lbu	a3,1(a1)
   1325c:	fec60713          	addi	a4,a2,-20
   13260:	ff077393          	andi	t2,a4,-16
   13264:	0589                	addi	a1,a1,2
   13266:	002e0413          	addi	s0,t3,2
   1326a:	01238913          	addi	s2,t2,18
   1326e:	00475493          	srli	s1,a4,0x4
   13272:	010e0023          	sb	a6,0(t3)
   13276:	00de00a3          	sb	a3,1(t3)
   1327a:	9972                	add	s2,s2,t3
   1327c:	832e                	mv	t1,a1
   1327e:	8722                	mv	a4,s0
   13280:	00232883          	lw	a7,2(t1)
   13284:	00632803          	lw	a6,6(t1)
   13288:	00a32683          	lw	a3,10(t1)
   1328c:	0107de1b          	srliw	t3,a5,0x10
   13290:	00e32783          	lw	a5,14(t1)
   13294:	0108929b          	slliw	t0,a7,0x10
   13298:	01081f9b          	slliw	t6,a6,0x10
   1329c:	01069f1b          	slliw	t5,a3,0x10
   132a0:	0108d89b          	srliw	a7,a7,0x10
   132a4:	0108581b          	srliw	a6,a6,0x10
   132a8:	0106d69b          	srliw	a3,a3,0x10
   132ac:	01079e9b          	slliw	t4,a5,0x10
   132b0:	005e6e33          	or	t3,t3,t0
   132b4:	01f8e8b3          	or	a7,a7,t6
   132b8:	01e86833          	or	a6,a6,t5
   132bc:	01d6e6b3          	or	a3,a3,t4
   132c0:	01c72023          	sw	t3,0(a4)
   132c4:	01172223          	sw	a7,4(a4)
   132c8:	01072423          	sw	a6,8(a4)
   132cc:	c754                	sw	a3,12(a4)
   132ce:	0741                	addi	a4,a4,16
   132d0:	0341                	addi	t1,t1,16
   132d2:	fb2717e3          	bne	a4,s2,13280 <memcpy+0x398>
   132d6:	00148793          	addi	a5,s1,1
   132da:	0792                	slli	a5,a5,0x4
   132dc:	1639                	addi	a2,a2,-18
   132de:	40760633          	sub	a2,a2,t2
   132e2:	00f40e33          	add	t3,s0,a5
   132e6:	95be                	add	a1,a1,a5
   132e8:	b9d5                	j	12fdc <memcpy+0xf4>
   132ea:	873e                	mv	a4,a5
   132ec:	bd29                	j	13106 <memcpy+0x21e>
   132ee:	873e                	mv	a4,a5
   132f0:	bbc9                	j	130c2 <memcpy+0x1da>
   132f2:	8e2a                	mv	t3,a0
   132f4:	b931                	j	12f10 <memcpy+0x28>
   132f6:	004ede93          	srli	t4,t4,0x4
   132fa:	001e8f13          	addi	t5,t4,1
   132fe:	0f12                	slli	t5,t5,0x4
   13300:	9f2e                	add	t5,t5,a1
   13302:	87ae                	mv	a5,a1
   13304:	8772                	mv	a4,t3
   13306:	0007a303          	lw	t1,0(a5)
   1330a:	0047a883          	lw	a7,4(a5)
   1330e:	0087a803          	lw	a6,8(a5)
   13312:	47d4                	lw	a3,12(a5)
   13314:	00672023          	sw	t1,0(a4)
   13318:	01172223          	sw	a7,4(a4)
   1331c:	01072423          	sw	a6,8(a4)
   13320:	c754                	sw	a3,12(a4)
   13322:	07c1                	addi	a5,a5,16
   13324:	0741                	addi	a4,a4,16
   13326:	feff10e3          	bne	t5,a5,13306 <memcpy+0x41e>
   1332a:	b599                	j	13170 <memcpy+0x288>
   1332c:	87ba                	mv	a5,a4
   1332e:	bb7d                	j	130ec <memcpy+0x204>
   13330:	87f2                	mv	a5,t3
   13332:	b399                	j	13078 <memcpy+0x190>
   13334:	87f2                	mv	a5,t3
   13336:	b579                	j	131c4 <memcpy+0x2dc>

0000000000013338 <memset>:
   13338:	c679                	beqz	a2,13406 <memset+0xce>
   1333a:	0ff5f793          	zext.b	a5,a1
   1333e:	00f50023          	sb	a5,0(a0)
   13342:	00c50733          	add	a4,a0,a2
   13346:	fef70fa3          	sb	a5,-1(a4)
   1334a:	4689                	li	a3,2
   1334c:	0ac6fd63          	bgeu	a3,a2,13406 <memset+0xce>
   13350:	00f500a3          	sb	a5,1(a0)
   13354:	00f50123          	sb	a5,2(a0)
   13358:	fef70f23          	sb	a5,-2(a4)
   1335c:	fef70ea3          	sb	a5,-3(a4)
   13360:	4699                	li	a3,6
   13362:	0ac6f263          	bgeu	a3,a2,13406 <memset+0xce>
   13366:	00f501a3          	sb	a5,3(a0)
   1336a:	fef70e23          	sb	a5,-4(a4)
   1336e:	46a1                	li	a3,8
   13370:	08c6fb63          	bgeu	a3,a2,13406 <memset+0xce>
   13374:	0ff5f593          	zext.b	a1,a1
   13378:	0085979b          	slliw	a5,a1,0x8
   1337c:	40a00733          	neg	a4,a0
   13380:	8b0d                	andi	a4,a4,3
   13382:	9fad                	addw	a5,a5,a1
   13384:	8e19                	sub	a2,a2,a4
   13386:	0107959b          	slliw	a1,a5,0x10
   1338a:	9fad                	addw	a5,a5,a1
   1338c:	972a                	add	a4,a4,a0
   1338e:	9a71                	andi	a2,a2,-4
   13390:	c31c                	sw	a5,0(a4)
   13392:	00c705b3          	add	a1,a4,a2
   13396:	fef5ae23          	sw	a5,-4(a1)
   1339a:	06c6f663          	bgeu	a3,a2,13406 <memset+0xce>
   1339e:	c35c                	sw	a5,4(a4)
   133a0:	c71c                	sw	a5,8(a4)
   133a2:	fef5aa23          	sw	a5,-12(a1)
   133a6:	fef5ac23          	sw	a5,-8(a1)
   133aa:	46e1                	li	a3,24
   133ac:	04c6fd63          	bgeu	a3,a2,13406 <memset+0xce>
   133b0:	00477813          	andi	a6,a4,4
   133b4:	c75c                	sw	a5,12(a4)
   133b6:	cb1c                	sw	a5,16(a4)
   133b8:	cb5c                	sw	a5,20(a4)
   133ba:	cf1c                	sw	a5,24(a4)
   133bc:	0861                	addi	a6,a6,24
   133be:	02079893          	slli	a7,a5,0x20
   133c2:	02079693          	slli	a3,a5,0x20
   133c6:	0208d893          	srli	a7,a7,0x20
   133ca:	fef5a223          	sw	a5,-28(a1)
   133ce:	fef5a423          	sw	a5,-24(a1)
   133d2:	fef5a623          	sw	a5,-20(a1)
   133d6:	fef5a823          	sw	a5,-16(a1)
   133da:	41060633          	sub	a2,a2,a6
   133de:	47fd                	li	a5,31
   133e0:	9742                	add	a4,a4,a6
   133e2:	0116e6b3          	or	a3,a3,a7
   133e6:	02c7f063          	bgeu	a5,a2,13406 <memset+0xce>
   133ea:	1601                	addi	a2,a2,-32
   133ec:	fe067793          	andi	a5,a2,-32
   133f0:	02078793          	addi	a5,a5,32
   133f4:	97ba                	add	a5,a5,a4
   133f6:	e314                	sd	a3,0(a4)
   133f8:	e714                	sd	a3,8(a4)
   133fa:	eb14                	sd	a3,16(a4)
   133fc:	ef14                	sd	a3,24(a4)
   133fe:	02070713          	addi	a4,a4,32
   13402:	fef71ae3          	bne	a4,a5,133f6 <memset+0xbe>
   13406:	8082                	ret

0000000000013408 <strnlen>:
   13408:	1101                	addi	sp,sp,-32
   1340a:	e822                	sd	s0,16(sp)
   1340c:	862e                	mv	a2,a1
   1340e:	842e                	mv	s0,a1
   13410:	4581                	li	a1,0
   13412:	e426                	sd	s1,8(sp)
   13414:	ec06                	sd	ra,24(sp)
   13416:	84aa                	mv	s1,a0
   13418:	724000ef          	jal	ra,13b3c <memchr>
   1341c:	c519                	beqz	a0,1342a <strnlen+0x22>
   1341e:	60e2                	ld	ra,24(sp)
   13420:	6442                	ld	s0,16(sp)
   13422:	8d05                	sub	a0,a0,s1
   13424:	64a2                	ld	s1,8(sp)
   13426:	6105                	addi	sp,sp,32
   13428:	8082                	ret
   1342a:	60e2                	ld	ra,24(sp)
   1342c:	8522                	mv	a0,s0
   1342e:	6442                	ld	s0,16(sp)
   13430:	64a2                	ld	s1,8(sp)
   13432:	6105                	addi	sp,sp,32
   13434:	8082                	ret

0000000000013436 <__lock>:
   13436:	9cb18603          	lb	a2,-1589(gp) # 181cb <__libc+0x3>
   1343a:	872a                	mv	a4,a0
   1343c:	c269                	beqz	a2,134fe <__lock+0xc8>
   1343e:	800006b7          	lui	a3,0x80000
   13442:	4581                	li	a1,0
   13444:	0685                	addi	a3,a3,1
   13446:	160727af          	lr.w.aqrl	a5,(a4)
   1344a:	00b79563          	bne	a5,a1,13454 <__lock+0x1e>
   1344e:	1ed7252f          	sc.w.aqrl	a0,a3,(a4)
   13452:	f975                	bnez	a0,13446 <__lock+0x10>
   13454:	2781                	sext.w	a5,a5
   13456:	00065463          	bgez	a2,1345e <__lock+0x28>
   1345a:	9c0185a3          	sb	zero,-1589(gp) # 181cb <__libc+0x3>
   1345e:	c3c5                	beqz	a5,134fe <__lock+0xc8>
   13460:	800006b7          	lui	a3,0x80000
   13464:	45a9                	li	a1,10
   13466:	fff6c813          	not	a6,a3
   1346a:	0016861b          	addiw	a2,a3,1
   1346e:	86be                	mv	a3,a5
   13470:	0007d463          	bgez	a5,13478 <__lock+0x42>
   13474:	00f806bb          	addw	a3,a6,a5
   13478:	00d6053b          	addw	a0,a2,a3
   1347c:	160727af          	lr.w.aqrl	a5,(a4)
   13480:	00d79663          	bne	a5,a3,1348c <__lock+0x56>
   13484:	1ea728af          	sc.w.aqrl	a7,a0,(a4)
   13488:	fe089ae3          	bnez	a7,1347c <__lock+0x46>
   1348c:	2781                	sext.w	a5,a5
   1348e:	06f68863          	beq	a3,a5,134fe <__lock+0xc8>
   13492:	35fd                	addiw	a1,a1,-1
   13494:	fde9                	bnez	a1,1346e <__lock+0x38>
   13496:	431c                	lw	a5,0(a4)
   13498:	0007861b          	sext.w	a2,a5
   1349c:	2785                	addiw	a5,a5,1
   1349e:	160726af          	lr.w.aqrl	a3,(a4)
   134a2:	00c69563          	bne	a3,a2,134ac <__lock+0x76>
   134a6:	1ef725af          	sc.w.aqrl	a1,a5,(a4)
   134aa:	f9f5                	bnez	a1,1349e <__lock+0x68>
   134ac:	2681                	sext.w	a3,a3
   134ae:	fed614e3          	bne	a2,a3,13496 <__lock+0x60>
   134b2:	80000837          	lui	a6,0x80000
   134b6:	fda00313          	li	t1,-38
   134ba:	fff84e13          	not	t3,a6
   134be:	86be                	mv	a3,a5
   134c0:	0207d363          	bgez	a5,134e6 <__lock+0xb0>
   134c4:	06200893          	li	a7,98
   134c8:	853a                	mv	a0,a4
   134ca:	08000593          	li	a1,128
   134ce:	863e                	mv	a2,a5
   134d0:	4681                	li	a3,0
   134d2:	00000073          	ecall
   134d6:	00651663          	bne	a0,t1,134e2 <__lock+0xac>
   134da:	853a                	mv	a0,a4
   134dc:	4581                	li	a1,0
   134de:	00000073          	ecall
   134e2:	00fe06bb          	addw	a3,t3,a5
   134e6:	00d8063b          	addw	a2,a6,a3
   134ea:	160727af          	lr.w.aqrl	a5,(a4)
   134ee:	00d79563          	bne	a5,a3,134f8 <__lock+0xc2>
   134f2:	1ec725af          	sc.w.aqrl	a1,a2,(a4)
   134f6:	f9f5                	bnez	a1,134ea <__lock+0xb4>
   134f8:	2781                	sext.w	a5,a5
   134fa:	fcf692e3          	bne	a3,a5,134be <__lock+0x88>
   134fe:	8082                	ret

0000000000013500 <__unlock>:
   13500:	4118                	lw	a4,0(a0)
   13502:	87aa                	mv	a5,a0
   13504:	04075a63          	bgez	a4,13558 <__unlock+0x58>
   13508:	800005b7          	lui	a1,0x80000
   1350c:	fff5c593          	not	a1,a1
   13510:	4398                	lw	a4,0(a5)
   13512:	0007069b          	sext.w	a3,a4
   13516:	9f2d                	addw	a4,a4,a1
   13518:	1607a62f          	lr.w.aqrl	a2,(a5)
   1351c:	00d61563          	bne	a2,a3,13526 <__unlock+0x26>
   13520:	1ee7a52f          	sc.w.aqrl	a0,a4,(a5)
   13524:	f975                	bnez	a0,13518 <__unlock+0x18>
   13526:	0006071b          	sext.w	a4,a2
   1352a:	fee693e3          	bne	a3,a4,13510 <__unlock+0x10>
   1352e:	80000737          	lui	a4,0x80000
   13532:	0705                	addi	a4,a4,1
   13534:	02e68263          	beq	a3,a4,13558 <__unlock+0x58>
   13538:	06200893          	li	a7,98
   1353c:	853e                	mv	a0,a5
   1353e:	08100593          	li	a1,129
   13542:	4605                	li	a2,1
   13544:	00000073          	ecall
   13548:	fda00713          	li	a4,-38
   1354c:	00e51663          	bne	a0,a4,13558 <__unlock+0x58>
   13550:	853e                	mv	a0,a5
   13552:	4585                	li	a1,1
   13554:	00000073          	ecall
   13558:	8082                	ret

000000000001355a <__init_tp>:
   1355a:	1141                	addi	sp,sp,-16
   1355c:	e022                	sd	s0,0(sp)
   1355e:	e406                	sd	ra,8(sp)
   13560:	842a                	mv	s0,a0
   13562:	e108                	sd	a0,0(a0)
   13564:	0c850513          	addi	a0,a0,200
   13568:	662000ef          	jal	ra,13bca <__set_thread_area>
   1356c:	02054f63          	bltz	a0,135aa <__init_tp+0x50>
   13570:	e501                	bnez	a0,13578 <__init_tp+0x1e>
   13572:	4785                	li	a5,1
   13574:	9cf18423          	sb	a5,-1592(gp) # 181c8 <__libc>
   13578:	4789                	li	a5,2
   1357a:	d41c                	sw	a5,40(s0)
   1357c:	06000893          	li	a7,96
   13580:	21818513          	addi	a0,gp,536 # 18a18 <__thread_list_lock>
   13584:	00000073          	ecall
   13588:	a0018793          	addi	a5,gp,-1536 # 18200 <__libc+0x38>
   1358c:	ec5c                	sd	a5,152(s0)
   1358e:	07840793          	addi	a5,s0,120
   13592:	fc3c                	sd	a5,120(s0)
   13594:	9b81b783          	ld	a5,-1608(gp) # 181b8 <__sysinfo>
   13598:	d008                	sw	a0,32(s0)
   1359a:	ec1c                	sd	a5,24(s0)
   1359c:	e400                	sd	s0,8(s0)
   1359e:	e800                	sd	s0,16(s0)
   135a0:	4501                	li	a0,0
   135a2:	60a2                	ld	ra,8(sp)
   135a4:	6402                	ld	s0,0(sp)
   135a6:	0141                	addi	sp,sp,16
   135a8:	8082                	ret
   135aa:	557d                	li	a0,-1
   135ac:	bfdd                	j	135a2 <__init_tp+0x48>

00000000000135ae <__copy_tls>:
   135ae:	7139                	addi	sp,sp,-64
   135b0:	ec4e                	sd	s3,24(sp)
   135b2:	9c818993          	addi	s3,gp,-1592 # 181c8 <__libc>
   135b6:	0289b783          	ld	a5,40(s3)
   135ba:	f426                	sd	s1,40(sp)
   135bc:	0189b483          	ld	s1,24(s3)
   135c0:	078e                	slli	a5,a5,0x3
   135c2:	f3800713          	li	a4,-200
   135c6:	14e1                	addi	s1,s1,-8
   135c8:	8c9d                	sub	s1,s1,a5
   135ca:	0209b783          	ld	a5,32(s3)
   135ce:	8f09                	sub	a4,a4,a0
   135d0:	f04a                	sd	s2,32(sp)
   135d2:	17fd                	addi	a5,a5,-1
   135d4:	8ff9                	and	a5,a5,a4
   135d6:	0109b903          	ld	s2,16(s3)
   135da:	f822                	sd	s0,48(sp)
   135dc:	e456                	sd	s5,8(sp)
   135de:	94aa                	add	s1,s1,a0
   135e0:	00f50433          	add	s0,a0,a5
   135e4:	6a85                	lui	s5,0x1
   135e6:	e852                	sd	s4,16(sp)
   135e8:	e05a                	sd	s6,0(sp)
   135ea:	fc06                	sd	ra,56(sp)
   135ec:	0c840b13          	addi	s6,s0,200
   135f0:	00848a13          	addi	s4,s1,8
   135f4:	800a8a93          	addi	s5,s5,-2048 # 800 <exit-0xf920>
   135f8:	02091163          	bnez	s2,1361a <__copy_tls+0x6c>
   135fc:	0289b783          	ld	a5,40(s3)
   13600:	70e2                	ld	ra,56(sp)
   13602:	8522                	mv	a0,s0
   13604:	e09c                	sd	a5,0(s1)
   13606:	e064                	sd	s1,192(s0)
   13608:	7442                	ld	s0,48(sp)
   1360a:	74a2                	ld	s1,40(sp)
   1360c:	7902                	ld	s2,32(sp)
   1360e:	69e2                	ld	s3,24(sp)
   13610:	6a42                	ld	s4,16(sp)
   13612:	6aa2                	ld	s5,8(sp)
   13614:	6b02                	ld	s6,0(sp)
   13616:	6121                	addi	sp,sp,64
   13618:	8082                	ret
   1361a:	02893783          	ld	a5,40(s2)
   1361e:	00893583          	ld	a1,8(s2)
   13622:	0a21                	addi	s4,s4,8
   13624:	97da                	add	a5,a5,s6
   13626:	97d6                	add	a5,a5,s5
   13628:	fefa3c23          	sd	a5,-8(s4)
   1362c:	02893503          	ld	a0,40(s2)
   13630:	01093603          	ld	a2,16(s2)
   13634:	955a                	add	a0,a0,s6
   13636:	8b3ff0ef          	jal	ra,12ee8 <memcpy>
   1363a:	00093903          	ld	s2,0(s2)
   1363e:	bf6d                	j	135f8 <__copy_tls+0x4a>

0000000000013640 <__init_tls>:
   13640:	01853e83          	ld	t4,24(a0)
   13644:	8f418313          	addi	t1,gp,-1804 # 180f4 <__default_stacksize>
   13648:	02853803          	ld	a6,40(a0)
   1364c:	00032583          	lw	a1,0(t1)
   13650:	1141                	addi	sp,sp,-16
   13652:	6474e8b7          	lui	a7,0x6474e
   13656:	e406                	sd	ra,8(sp)
   13658:	e022                	sd	s0,0(sp)
   1365a:	87f6                	mv	a5,t4
   1365c:	4e01                	li	t3,0
   1365e:	4701                	li	a4,0
   13660:	4681                	li	a3,0
   13662:	4f99                	li	t6,6
   13664:	4289                	li	t0,2
   13666:	00005f17          	auipc	t5,0x5
   1366a:	aaaf3f03          	ld	t5,-1366(t5) # 18110 <_GLOBAL_OFFSET_TABLE_+0x8>
   1366e:	439d                	li	t2,7
   13670:	55188893          	addi	a7,a7,1361 # 6474e551 <__BSS_END__+0x64735999>
   13674:	008000b7          	lui	ra,0x800
   13678:	08081c63          	bnez	a6,13710 <__init_tls+0xd0>
   1367c:	000e0463          	beqz	t3,13684 <__init_tls+0x44>
   13680:	00b32023          	sw	a1,0(t1)
   13684:	37018793          	addi	a5,gp,880 # 18b70 <main_tls>
   13688:	9c818613          	addi	a2,gp,-1592 # 181c8 <__libc>
   1368c:	ce89                	beqz	a3,136a6 <__init_tls+0x66>
   1368e:	6a8c                	ld	a1,16(a3)
   13690:	ea1c                	sd	a5,16(a2)
   13692:	972e                	add	a4,a4,a1
   13694:	e798                	sd	a4,8(a5)
   13696:	7298                	ld	a4,32(a3)
   13698:	eb98                	sd	a4,16(a5)
   1369a:	7698                	ld	a4,40(a3)
   1369c:	ef98                	sd	a4,24(a5)
   1369e:	7a98                	ld	a4,48(a3)
   136a0:	f398                	sd	a4,32(a5)
   136a2:	4705                	li	a4,1
   136a4:	f618                	sd	a4,40(a2)
   136a6:	0187b803          	ld	a6,24(a5)
   136aa:	6794                	ld	a3,8(a5)
   136ac:	738c                	ld	a1,32(a5)
   136ae:	00d80733          	add	a4,a6,a3
   136b2:	fff58513          	addi	a0,a1,-1 # ffffffff7fffffff <__BSS_END__+0xffffffff7ffe7447>
   136b6:	40e00733          	neg	a4,a4
   136ba:	8f69                	and	a4,a4,a0
   136bc:	8ee9                	and	a3,a3,a0
   136be:	9742                	add	a4,a4,a6
   136c0:	ef98                	sd	a4,24(a5)
   136c2:	f794                	sd	a3,40(a5)
   136c4:	451d                	li	a0,7
   136c6:	00b56463          	bltu	a0,a1,136ce <__init_tls+0x8e>
   136ca:	45a1                	li	a1,8
   136cc:	f38c                	sd	a1,32(a5)
   136ce:	739c                	ld	a5,32(a5)
   136d0:	22018513          	addi	a0,gp,544 # 18a20 <builtin_tls>
   136d4:	0df78593          	addi	a1,a5,223
   136d8:	95b6                	add	a1,a1,a3
   136da:	95ba                	add	a1,a1,a4
   136dc:	99e1                	andi	a1,a1,-8
   136de:	f21c                	sd	a5,32(a2)
   136e0:	ee0c                	sd	a1,24(a2)
   136e2:	15000793          	li	a5,336
   136e6:	00b7fc63          	bgeu	a5,a1,136fe <__init_tls+0xbe>
   136ea:	0de00893          	li	a7,222
   136ee:	4501                	li	a0,0
   136f0:	460d                	li	a2,3
   136f2:	02200693          	li	a3,34
   136f6:	577d                	li	a4,-1
   136f8:	4781                	li	a5,0
   136fa:	00000073          	ecall
   136fe:	eb1ff0ef          	jal	ra,135ae <__copy_tls>
   13702:	e59ff0ef          	jal	ra,1355a <__init_tp>
   13706:	04055b63          	bgez	a0,1375c <__init_tls+0x11c>
   1370a:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   1370e:	9002                	ebreak
   13710:	4390                	lw	a2,0(a5)
   13712:	01f61963          	bne	a2,t6,13724 <__init_tls+0xe4>
   13716:	6b98                	ld	a4,16(a5)
   13718:	40ee8733          	sub	a4,t4,a4
   1371c:	7110                	ld	a2,32(a0)
   1371e:	187d                	addi	a6,a6,-1
   13720:	97b2                	add	a5,a5,a2
   13722:	bf99                	j	13678 <__init_tls+0x38>
   13724:	02560463          	beq	a2,t0,1374c <__init_tls+0x10c>
   13728:	02760863          	beq	a2,t2,13758 <__init_tls+0x118>
   1372c:	ff1618e3          	bne	a2,a7,1371c <__init_tls+0xdc>
   13730:	7790                	ld	a2,40(a5)
   13732:	02059413          	slli	s0,a1,0x20
   13736:	9001                	srli	s0,s0,0x20
   13738:	fec472e3          	bgeu	s0,a2,1371c <__init_tls+0xdc>
   1373c:	00c0f463          	bgeu	ra,a2,13744 <__init_tls+0x104>
   13740:	00800637          	lui	a2,0x800
   13744:	0006059b          	sext.w	a1,a2
   13748:	4e05                	li	t3,1
   1374a:	bfc9                	j	1371c <__init_tls+0xdc>
   1374c:	fc0f08e3          	beqz	t5,1371c <__init_tls+0xdc>
   13750:	6b98                	ld	a4,16(a5)
   13752:	40ef0733          	sub	a4,t5,a4
   13756:	b7d9                	j	1371c <__init_tls+0xdc>
   13758:	86be                	mv	a3,a5
   1375a:	b7c9                	j	1371c <__init_tls+0xdc>
   1375c:	60a2                	ld	ra,8(sp)
   1375e:	6402                	ld	s0,0(sp)
   13760:	0141                	addi	sp,sp,16
   13762:	8082                	ret

0000000000013764 <__errno_location>:
   13764:	8512                	mv	a0,tp
   13766:	f5c50513          	addi	a0,a0,-164
   1376a:	8082                	ret

000000000001376c <__strerror_l>:
   1376c:	08300793          	li	a5,131
   13770:	00a7f363          	bgeu	a5,a0,13776 <__strerror_l+0xa>
   13774:	4501                	li	a0,0
   13776:	0506                	slli	a0,a0,0x1
   13778:	00003797          	auipc	a5,0x3
   1377c:	a5878793          	addi	a5,a5,-1448 # 161d0 <errmsgidx>
   13780:	97aa                	add	a5,a5,a0
   13782:	0007d783          	lhu	a5,0(a5)
   13786:	758c                	ld	a1,40(a1)
   13788:	00003517          	auipc	a0,0x3
   1378c:	b5050513          	addi	a0,a0,-1200 # 162d8 <errmsgstr>
   13790:	953e                	add	a0,a0,a5
   13792:	a089                	j	137d4 <__lctrans>

0000000000013794 <strerror>:
   13794:	8792                	mv	a5,tp
   13796:	fd07b583          	ld	a1,-48(a5)
   1379a:	bfc9                	j	1376c <__strerror_l>

000000000001379c <_Exit>:
   1379c:	87aa                	mv	a5,a0
   1379e:	05e00893          	li	a7,94
   137a2:	00000073          	ecall
   137a6:	05d00893          	li	a7,93
   137aa:	853e                	mv	a0,a5
   137ac:	bfdd                	j	137a2 <_Exit+0x6>

00000000000137ae <__syscall_ret>:
   137ae:	1141                	addi	sp,sp,-16
   137b0:	e022                	sd	s0,0(sp)
   137b2:	e406                	sd	ra,8(sp)
   137b4:	77fd                	lui	a5,0xfffff
   137b6:	842a                	mv	s0,a0
   137b8:	00a7e663          	bltu	a5,a0,137c4 <__syscall_ret+0x16>
   137bc:	60a2                	ld	ra,8(sp)
   137be:	6402                	ld	s0,0(sp)
   137c0:	0141                	addi	sp,sp,16
   137c2:	8082                	ret
   137c4:	fa1ff0ef          	jal	ra,13764 <__errno_location>
   137c8:	4080043b          	negw	s0,s0
   137cc:	c100                	sw	s0,0(a0)
   137ce:	557d                	li	a0,-1
   137d0:	b7f5                	j	137bc <__syscall_ret+0xe>

00000000000137d2 <__lctrans_impl>:
   137d2:	8082                	ret

00000000000137d4 <__lctrans>:
   137d4:	bffd                	j	137d2 <__lctrans_impl>

00000000000137d6 <__lctrans_cur>:
   137d6:	8792                	mv	a5,tp
   137d8:	fd07b783          	ld	a5,-48(a5) # ffffffffffffefd0 <__BSS_END__+0xfffffffffffe6418>
   137dc:	778c                	ld	a1,40(a5)
   137de:	bfd5                	j	137d2 <__lctrans_impl>

00000000000137e0 <__fpclassifyl>:
   137e0:	6721                	lui	a4,0x8
   137e2:	0305d693          	srli	a3,a1,0x30
   137e6:	177d                	addi	a4,a4,-1
   137e8:	05c2                	slli	a1,a1,0x10
   137ea:	8ef9                	and	a3,a3,a4
   137ec:	87aa                	mv	a5,a0
   137ee:	81c1                	srli	a1,a1,0x10
   137f0:	e691                	bnez	a3,137fc <__fpclassifyl+0x1c>
   137f2:	8dc9                	or	a1,a1,a0
   137f4:	00b03533          	snez	a0,a1
   137f8:	0509                	addi	a0,a0,2
   137fa:	8082                	ret
   137fc:	4511                	li	a0,4
   137fe:	00e69563          	bne	a3,a4,13808 <__fpclassifyl+0x28>
   13802:	8ddd                	or	a1,a1,a5
   13804:	0015b513          	seqz	a0,a1
   13808:	8082                	ret

000000000001380a <__signbitl>:
   1380a:	03f5d513          	srli	a0,a1,0x3f
   1380e:	8082                	ret

0000000000013810 <frexpl>:
   13810:	6721                	lui	a4,0x8
   13812:	1101                	addi	sp,sp,-32
   13814:	0305d793          	srli	a5,a1,0x30
   13818:	177d                	addi	a4,a4,-1
   1381a:	e822                	sd	s0,16(sp)
   1381c:	e426                	sd	s1,8(sp)
   1381e:	e04a                	sd	s2,0(sp)
   13820:	ec06                	sd	ra,24(sp)
   13822:	8932                	mv	s2,a2
   13824:	00e7f633          	and	a2,a5,a4
   13828:	84aa                	mv	s1,a0
   1382a:	842e                	mv	s0,a1
   1382c:	e629                	bnez	a2,13876 <frexpl+0x66>
   1382e:	4681                	li	a3,0
   13830:	7ff000ef          	jal	ra,1482e <__eqtf2>
   13834:	cd15                	beqz	a0,13870 <frexpl+0x60>
   13836:	00003797          	auipc	a5,0x3
   1383a:	1ca78793          	addi	a5,a5,458 # 16a00 <errmsgstr+0x728>
   1383e:	6390                	ld	a2,0(a5)
   13840:	6794                	ld	a3,8(a5)
   13842:	8526                	mv	a0,s1
   13844:	85a2                	mv	a1,s0
   13846:	076010ef          	jal	ra,148bc <__multf3>
   1384a:	864a                	mv	a2,s2
   1384c:	fc5ff0ef          	jal	ra,13810 <frexpl>
   13850:	00092783          	lw	a5,0(s2)
   13854:	84aa                	mv	s1,a0
   13856:	842e                	mv	s0,a1
   13858:	f887879b          	addiw	a5,a5,-120
   1385c:	00f92023          	sw	a5,0(s2)
   13860:	60e2                	ld	ra,24(sp)
   13862:	85a2                	mv	a1,s0
   13864:	6442                	ld	s0,16(sp)
   13866:	6902                	ld	s2,0(sp)
   13868:	8526                	mv	a0,s1
   1386a:	64a2                	ld	s1,8(sp)
   1386c:	6105                	addi	sp,sp,32
   1386e:	8082                	ret
   13870:	00092023          	sw	zero,0(s2)
   13874:	b7f5                	j	13860 <frexpl+0x50>
   13876:	0006069b          	sext.w	a3,a2
   1387a:	fee603e3          	beq	a2,a4,13860 <frexpl+0x50>
   1387e:	7771                	lui	a4,0xffffc
   13880:	2709                	addiw	a4,a4,2
   13882:	9f35                	addw	a4,a4,a3
   13884:	00e92023          	sw	a4,0(s2)
   13888:	7761                	lui	a4,0xffff8
   1388a:	8ff9                	and	a5,a5,a4
   1388c:	6711                	lui	a4,0x4
   1388e:	1779                	addi	a4,a4,-2
   13890:	8fd9                	or	a5,a5,a4
   13892:	01059413          	slli	s0,a1,0x10
   13896:	17c2                	slli	a5,a5,0x30
   13898:	8041                	srli	s0,s0,0x10
   1389a:	8c5d                	or	s0,s0,a5
   1389c:	b7d1                	j	13860 <frexpl+0x50>

000000000001389e <wctomb>:
   1389e:	c911                	beqz	a0,138b2 <wctomb+0x14>
   138a0:	1141                	addi	sp,sp,-16
   138a2:	4601                	li	a2,0
   138a4:	e406                	sd	ra,8(sp)
   138a6:	334000ef          	jal	ra,13bda <wcrtomb>
   138aa:	60a2                	ld	ra,8(sp)
   138ac:	2501                	sext.w	a0,a0
   138ae:	0141                	addi	sp,sp,16
   138b0:	8082                	ret
   138b2:	4501                	li	a0,0
   138b4:	8082                	ret

00000000000138b6 <__lockfile>:
   138b6:	08c52783          	lw	a5,140(a0)
   138ba:	2781                	sext.w	a5,a5
   138bc:	8712                	mv	a4,tp
   138be:	c00006b7          	lui	a3,0xc0000
   138c2:	f5872703          	lw	a4,-168(a4) # 3f58 <exit-0xc1c8>
   138c6:	16fd                	addi	a3,a3,-1
   138c8:	8ff5                	and	a5,a5,a3
   138ca:	08e78263          	beq	a5,a4,1394e <__lockfile+0x98>
   138ce:	08c50793          	addi	a5,a0,140
   138d2:	4601                	li	a2,0
   138d4:	1607a6af          	lr.w.aqrl	a3,(a5)
   138d8:	00c69563          	bne	a3,a2,138e2 <__lockfile+0x2c>
   138dc:	1ee7a5af          	sc.w.aqrl	a1,a4,(a5)
   138e0:	f9f5                	bnez	a1,138d4 <__lockfile+0x1e>
   138e2:	2681                	sext.w	a3,a3
   138e4:	c295                	beqz	a3,13908 <__lockfile+0x52>
   138e6:	40000837          	lui	a6,0x40000
   138ea:	01076733          	or	a4,a4,a6
   138ee:	4301                	li	t1,0
   138f0:	2701                	sext.w	a4,a4
   138f2:	fda00e13          	li	t3,-38
   138f6:	1607a6af          	lr.w.aqrl	a3,(a5)
   138fa:	00669563          	bne	a3,t1,13904 <__lockfile+0x4e>
   138fe:	1ee7a62f          	sc.w.aqrl	a2,a4,(a5)
   13902:	fa75                	bnez	a2,138f6 <__lockfile+0x40>
   13904:	2681                	sext.w	a3,a3
   13906:	e299                	bnez	a3,1390c <__lockfile+0x56>
   13908:	4505                	li	a0,1
   1390a:	8082                	ret
   1390c:	0106f5b3          	and	a1,a3,a6
   13910:	0106e633          	or	a2,a3,a6
   13914:	2581                	sext.w	a1,a1
   13916:	2601                	sext.w	a2,a2
   13918:	c185                	beqz	a1,13938 <__lockfile+0x82>
   1391a:	06200893          	li	a7,98
   1391e:	853e                	mv	a0,a5
   13920:	08000593          	li	a1,128
   13924:	4681                	li	a3,0
   13926:	00000073          	ecall
   1392a:	fdc516e3          	bne	a0,t3,138f6 <__lockfile+0x40>
   1392e:	853e                	mv	a0,a5
   13930:	4581                	li	a1,0
   13932:	00000073          	ecall
   13936:	b7c1                	j	138f6 <__lockfile+0x40>
   13938:	1607a5af          	lr.w.aqrl	a1,(a5)
   1393c:	00d59563          	bne	a1,a3,13946 <__lockfile+0x90>
   13940:	1ec7a52f          	sc.w.aqrl	a0,a2,(a5)
   13944:	f975                	bnez	a0,13938 <__lockfile+0x82>
   13946:	2581                	sext.w	a1,a1
   13948:	fad597e3          	bne	a1,a3,138f6 <__lockfile+0x40>
   1394c:	b7f9                	j	1391a <__lockfile+0x64>
   1394e:	4501                	li	a0,0
   13950:	8082                	ret

0000000000013952 <__unlockfile>:
   13952:	08c50713          	addi	a4,a0,140
   13956:	4601                	li	a2,0
   13958:	08c52783          	lw	a5,140(a0)
   1395c:	2781                	sext.w	a5,a5
   1395e:	160726af          	lr.w.aqrl	a3,(a4)
   13962:	00f69563          	bne	a3,a5,1396c <__unlockfile+0x1a>
   13966:	1ec725af          	sc.w.aqrl	a1,a2,(a4)
   1396a:	f9f5                	bnez	a1,1395e <__unlockfile+0xc>
   1396c:	2681                	sext.w	a3,a3
   1396e:	fed795e3          	bne	a5,a3,13958 <__unlockfile+0x6>
   13972:	83f9                	srli	a5,a5,0x1e
   13974:	8b85                	andi	a5,a5,1
   13976:	c38d                	beqz	a5,13998 <__unlockfile+0x46>
   13978:	06200893          	li	a7,98
   1397c:	853a                	mv	a0,a4
   1397e:	08100593          	li	a1,129
   13982:	4605                	li	a2,1
   13984:	00000073          	ecall
   13988:	fda00793          	li	a5,-38
   1398c:	00f51663          	bne	a0,a5,13998 <__unlockfile+0x46>
   13990:	853a                	mv	a0,a4
   13992:	4585                	li	a1,1
   13994:	00000073          	ecall
   13998:	8082                	ret

000000000001399a <__aio_close>:
   1399a:	8082                	ret

000000000001399c <__stdio_close>:
   1399c:	5d28                	lw	a0,120(a0)
   1399e:	1141                	addi	sp,sp,-16
   139a0:	e406                	sd	ra,8(sp)
   139a2:	ff9ff0ef          	jal	ra,1399a <__aio_close>
   139a6:	03900893          	li	a7,57
   139aa:	00000073          	ecall
   139ae:	e01ff0ef          	jal	ra,137ae <__syscall_ret>
   139b2:	60a2                	ld	ra,8(sp)
   139b4:	2501                	sext.w	a0,a0
   139b6:	0141                	addi	sp,sp,16
   139b8:	8082                	ret

00000000000139ba <__stdio_seek>:
   139ba:	5d28                	lw	a0,120(a0)
   139bc:	ac11                	j	13bd0 <__lseek>

00000000000139be <__stdout_write>:
   139be:	1101                	addi	sp,sp,-32
   139c0:	ec06                	sd	ra,24(sp)
   139c2:	86b2                	mv	a3,a2
   139c4:	00000617          	auipc	a2,0x0
   139c8:	38a60613          	addi	a2,a2,906 # 13d4e <__stdio_write>
   139cc:	e530                	sd	a2,72(a0)
   139ce:	4110                	lw	a2,0(a0)
   139d0:	87aa                	mv	a5,a0
   139d2:	872e                	mv	a4,a1
   139d4:	04067613          	andi	a2,a2,64
   139d8:	ee09                	bnez	a2,139f2 <__stdout_write+0x34>
   139da:	6595                	lui	a1,0x5
   139dc:	5d28                	lw	a0,120(a0)
   139de:	48f5                	li	a7,29
   139e0:	41358593          	addi	a1,a1,1043 # 5413 <exit-0xad0d>
   139e4:	0030                	addi	a2,sp,8
   139e6:	00000073          	ecall
   139ea:	c501                	beqz	a0,139f2 <__stdout_write+0x34>
   139ec:	567d                	li	a2,-1
   139ee:	08c7a823          	sw	a2,144(a5)
   139f2:	8636                	mv	a2,a3
   139f4:	85ba                	mv	a1,a4
   139f6:	853e                	mv	a0,a5
   139f8:	356000ef          	jal	ra,13d4e <__stdio_write>
   139fc:	60e2                	ld	ra,24(sp)
   139fe:	6105                	addi	sp,sp,32
   13a00:	8082                	ret

0000000000013a02 <__towrite>:
   13a02:	08852783          	lw	a5,136(a0)
   13a06:	fff7871b          	addiw	a4,a5,-1
   13a0a:	8fd9                	or	a5,a5,a4
   13a0c:	08f52423          	sw	a5,136(a0)
   13a10:	411c                	lw	a5,0(a0)
   13a12:	0087f713          	andi	a4,a5,8
   13a16:	c711                	beqz	a4,13a22 <__towrite+0x20>
   13a18:	0207e793          	ori	a5,a5,32
   13a1c:	c11c                	sw	a5,0(a0)
   13a1e:	557d                	li	a0,-1
   13a20:	8082                	ret
   13a22:	6d3c                	ld	a5,88(a0)
   13a24:	7138                	ld	a4,96(a0)
   13a26:	00053823          	sd	zero,16(a0)
   13a2a:	fd1c                	sd	a5,56(a0)
   13a2c:	f51c                	sd	a5,40(a0)
   13a2e:	97ba                	add	a5,a5,a4
   13a30:	00053423          	sd	zero,8(a0)
   13a34:	f11c                	sd	a5,32(a0)
   13a36:	4501                	li	a0,0
   13a38:	8082                	ret

0000000000013a3a <__towrite_needs_stdio_exit>:
   13a3a:	a4c5                	j	13d1a <__stdio_exit_needed>

0000000000013a3c <__fwritex>:
   13a3c:	721c                	ld	a5,32(a2)
   13a3e:	7179                	addi	sp,sp,-48
   13a40:	f022                	sd	s0,32(sp)
   13a42:	e84a                	sd	s2,16(sp)
   13a44:	e44e                	sd	s3,8(sp)
   13a46:	f406                	sd	ra,40(sp)
   13a48:	ec26                	sd	s1,24(sp)
   13a4a:	89aa                	mv	s3,a0
   13a4c:	892e                	mv	s2,a1
   13a4e:	8432                	mv	s0,a2
   13a50:	c38d                	beqz	a5,13a72 <__fwritex+0x36>
   13a52:	701c                	ld	a5,32(s0)
   13a54:	7418                	ld	a4,40(s0)
   13a56:	8f99                	sub	a5,a5,a4
   13a58:	0327f363          	bgeu	a5,s2,13a7e <__fwritex+0x42>
   13a5c:	643c                	ld	a5,72(s0)
   13a5e:	8522                	mv	a0,s0
   13a60:	7402                	ld	s0,32(sp)
   13a62:	70a2                	ld	ra,40(sp)
   13a64:	64e2                	ld	s1,24(sp)
   13a66:	864a                	mv	a2,s2
   13a68:	85ce                	mv	a1,s3
   13a6a:	6942                	ld	s2,16(sp)
   13a6c:	69a2                	ld	s3,8(sp)
   13a6e:	6145                	addi	sp,sp,48
   13a70:	8782                	jr	a5
   13a72:	8532                	mv	a0,a2
   13a74:	f8fff0ef          	jal	ra,13a02 <__towrite>
   13a78:	dd69                	beqz	a0,13a52 <__fwritex+0x16>
   13a7a:	4501                	li	a0,0
   13a7c:	a005                	j	13a9c <__fwritex+0x60>
   13a7e:	09042783          	lw	a5,144(s0)
   13a82:	84ca                	mv	s1,s2
   13a84:	4729                	li	a4,10
   13a86:	0207d363          	bgez	a5,13aac <__fwritex+0x70>
   13a8a:	7408                	ld	a0,40(s0)
   13a8c:	8626                	mv	a2,s1
   13a8e:	85ce                	mv	a1,s3
   13a90:	c58ff0ef          	jal	ra,12ee8 <memcpy>
   13a94:	741c                	ld	a5,40(s0)
   13a96:	854a                	mv	a0,s2
   13a98:	97a6                	add	a5,a5,s1
   13a9a:	f41c                	sd	a5,40(s0)
   13a9c:	70a2                	ld	ra,40(sp)
   13a9e:	7402                	ld	s0,32(sp)
   13aa0:	64e2                	ld	s1,24(sp)
   13aa2:	6942                	ld	s2,16(sp)
   13aa4:	69a2                	ld	s3,8(sp)
   13aa6:	6145                	addi	sp,sp,48
   13aa8:	8082                	ret
   13aaa:	84be                	mv	s1,a5
   13aac:	c485                	beqz	s1,13ad4 <__fwritex+0x98>
   13aae:	fff48793          	addi	a5,s1,-1
   13ab2:	00f986b3          	add	a3,s3,a5
   13ab6:	0006c683          	lbu	a3,0(a3) # ffffffffc0000000 <__BSS_END__+0xffffffffbffe7448>
   13aba:	fee698e3          	bne	a3,a4,13aaa <__fwritex+0x6e>
   13abe:	643c                	ld	a5,72(s0)
   13ac0:	8626                	mv	a2,s1
   13ac2:	85ce                	mv	a1,s3
   13ac4:	8522                	mv	a0,s0
   13ac6:	9782                	jalr	a5
   13ac8:	fc956ae3          	bltu	a0,s1,13a9c <__fwritex+0x60>
   13acc:	99a6                	add	s3,s3,s1
   13ace:	409904b3          	sub	s1,s2,s1
   13ad2:	bf65                	j	13a8a <__fwritex+0x4e>
   13ad4:	84ca                	mv	s1,s2
   13ad6:	bf55                	j	13a8a <__fwritex+0x4e>

0000000000013ad8 <fwrite>:
   13ad8:	7139                	addi	sp,sp,-64
   13ada:	f822                	sd	s0,48(sp)
   13adc:	f426                	sd	s1,40(sp)
   13ade:	f04a                	sd	s2,32(sp)
   13ae0:	ec4e                	sd	s3,24(sp)
   13ae2:	e456                	sd	s5,8(sp)
   13ae4:	fc06                	sd	ra,56(sp)
   13ae6:	e852                	sd	s4,16(sp)
   13ae8:	02c58ab3          	mul	s5,a1,a2
   13aec:	89aa                	mv	s3,a0
   13aee:	892e                	mv	s2,a1
   13af0:	84b6                	mv	s1,a3
   13af2:	4401                	li	s0,0
   13af4:	c191                	beqz	a1,13af8 <fwrite+0x20>
   13af6:	8432                	mv	s0,a2
   13af8:	08c4a783          	lw	a5,140(s1)
   13afc:	4a01                	li	s4,0
   13afe:	0007c663          	bltz	a5,13b0a <fwrite+0x32>
   13b02:	8526                	mv	a0,s1
   13b04:	db3ff0ef          	jal	ra,138b6 <__lockfile>
   13b08:	8a2a                	mv	s4,a0
   13b0a:	854e                	mv	a0,s3
   13b0c:	8626                	mv	a2,s1
   13b0e:	85d6                	mv	a1,s5
   13b10:	f2dff0ef          	jal	ra,13a3c <__fwritex>
   13b14:	89aa                	mv	s3,a0
   13b16:	000a0563          	beqz	s4,13b20 <fwrite+0x48>
   13b1a:	8526                	mv	a0,s1
   13b1c:	e37ff0ef          	jal	ra,13952 <__unlockfile>
   13b20:	013a8463          	beq	s5,s3,13b28 <fwrite+0x50>
   13b24:	0329d433          	divu	s0,s3,s2
   13b28:	70e2                	ld	ra,56(sp)
   13b2a:	8522                	mv	a0,s0
   13b2c:	7442                	ld	s0,48(sp)
   13b2e:	74a2                	ld	s1,40(sp)
   13b30:	7902                	ld	s2,32(sp)
   13b32:	69e2                	ld	s3,24(sp)
   13b34:	6a42                	ld	s4,16(sp)
   13b36:	6aa2                	ld	s5,8(sp)
   13b38:	6121                	addi	sp,sp,64
   13b3a:	8082                	ret

0000000000013b3c <memchr>:
   13b3c:	00757713          	andi	a4,a0,7
   13b40:	87aa                	mv	a5,a0
   13b42:	0ff5f593          	zext.b	a1,a1
   13b46:	cb19                	beqz	a4,13b5c <memchr+0x20>
   13b48:	ce25                	beqz	a2,13bc0 <memchr+0x84>
   13b4a:	0007c703          	lbu	a4,0(a5)
   13b4e:	04b70e63          	beq	a4,a1,13baa <memchr+0x6e>
   13b52:	0785                	addi	a5,a5,1
   13b54:	0077f713          	andi	a4,a5,7
   13b58:	167d                	addi	a2,a2,-1
   13b5a:	f77d                	bnez	a4,13b48 <memchr+0xc>
   13b5c:	4501                	li	a0,0
   13b5e:	c235                	beqz	a2,13bc2 <memchr+0x86>
   13b60:	0007c703          	lbu	a4,0(a5)
   13b64:	04b70363          	beq	a4,a1,13baa <memchr+0x6e>
   13b68:	00003517          	auipc	a0,0x3
   13b6c:	ea853503          	ld	a0,-344(a0) # 16a10 <errmsgstr+0x738>
   13b70:	471d                	li	a4,7
   13b72:	02a58533          	mul	a0,a1,a0
   13b76:	02c77a63          	bgeu	a4,a2,13baa <memchr+0x6e>
   13b7a:	00003897          	auipc	a7,0x3
   13b7e:	e9e8b883          	ld	a7,-354(a7) # 16a18 <errmsgstr+0x740>
   13b82:	00003817          	auipc	a6,0x3
   13b86:	e9e83803          	ld	a6,-354(a6) # 16a20 <errmsgstr+0x748>
   13b8a:	431d                	li	t1,7
   13b8c:	a029                	j	13b96 <memchr+0x5a>
   13b8e:	1661                	addi	a2,a2,-8
   13b90:	07a1                	addi	a5,a5,8
   13b92:	02c37963          	bgeu	t1,a2,13bc4 <memchr+0x88>
   13b96:	6398                	ld	a4,0(a5)
   13b98:	8f29                	xor	a4,a4,a0
   13b9a:	011706b3          	add	a3,a4,a7
   13b9e:	fff74713          	not	a4,a4
   13ba2:	8f75                	and	a4,a4,a3
   13ba4:	01077733          	and	a4,a4,a6
   13ba8:	d37d                	beqz	a4,13b8e <memchr+0x52>
   13baa:	853e                	mv	a0,a5
   13bac:	97b2                	add	a5,a5,a2
   13bae:	a021                	j	13bb6 <memchr+0x7a>
   13bb0:	0505                	addi	a0,a0,1
   13bb2:	00f50763          	beq	a0,a5,13bc0 <memchr+0x84>
   13bb6:	00054703          	lbu	a4,0(a0)
   13bba:	feb71be3          	bne	a4,a1,13bb0 <memchr+0x74>
   13bbe:	8082                	ret
   13bc0:	4501                	li	a0,0
   13bc2:	8082                	ret
   13bc4:	4501                	li	a0,0
   13bc6:	f275                	bnez	a2,13baa <memchr+0x6e>
   13bc8:	8082                	ret

0000000000013bca <__set_thread_area>:
   13bca:	822a                	mv	tp,a0
   13bcc:	4501                	li	a0,0
   13bce:	8082                	ret

0000000000013bd0 <__lseek>:
   13bd0:	03e00893          	li	a7,62
   13bd4:	00000073          	ecall
   13bd8:	bed9                	j	137ae <__syscall_ret>

0000000000013bda <wcrtomb>:
   13bda:	c909                	beqz	a0,13bec <wcrtomb+0x12>
   13bdc:	07f00693          	li	a3,127
   13be0:	0005879b          	sext.w	a5,a1
   13be4:	00b6ec63          	bltu	a3,a1,13bfc <wcrtomb+0x22>
   13be8:	00b50023          	sb	a1,0(a0)
   13bec:	4505                	li	a0,1
   13bee:	8082                	ret
   13bf0:	00b50023          	sb	a1,0(a0)
   13bf4:	4505                	li	a0,1
   13bf6:	60a2                	ld	ra,8(sp)
   13bf8:	0141                	addi	sp,sp,16
   13bfa:	8082                	ret
   13bfc:	1141                	addi	sp,sp,-16
   13bfe:	e406                	sd	ra,8(sp)
   13c00:	8712                	mv	a4,tp
   13c02:	fd073703          	ld	a4,-48(a4)
   13c06:	6318                	ld	a4,0(a4)
   13c08:	ef11                	bnez	a4,13c24 <wcrtomb+0x4a>
   13c0a:	7749                	lui	a4,0xffff2
   13c0c:	0807071b          	addiw	a4,a4,128
   13c10:	9fb9                	addw	a5,a5,a4
   13c12:	fcf6ffe3          	bgeu	a3,a5,13bf0 <wcrtomb+0x16>
   13c16:	b4fff0ef          	jal	ra,13764 <__errno_location>
   13c1a:	05400793          	li	a5,84
   13c1e:	c11c                	sw	a5,0(a0)
   13c20:	557d                	li	a0,-1
   13c22:	bfd1                	j	13bf6 <wcrtomb+0x1c>
   13c24:	7ff00713          	li	a4,2047
   13c28:	02f76063          	bltu	a4,a5,13c48 <wcrtomb+0x6e>
   13c2c:	4065d79b          	sraiw	a5,a1,0x6
   13c30:	03f5f593          	andi	a1,a1,63
   13c34:	fc07e793          	ori	a5,a5,-64
   13c38:	f805e593          	ori	a1,a1,-128
   13c3c:	00f50023          	sb	a5,0(a0)
   13c40:	00b500a3          	sb	a1,1(a0)
   13c44:	4509                	li	a0,2
   13c46:	bf45                	j	13bf6 <wcrtomb+0x1c>
   13c48:	6735                	lui	a4,0xd
   13c4a:	7ff70713          	addi	a4,a4,2047 # d7ff <exit-0x2921>
   13c4e:	00f77763          	bgeu	a4,a5,13c5c <wcrtomb+0x82>
   13c52:	7749                	lui	a4,0xffff2
   13c54:	9f3d                	addw	a4,a4,a5
   13c56:	6689                	lui	a3,0x2
   13c58:	02d77863          	bgeu	a4,a3,13c88 <wcrtomb+0xae>
   13c5c:	40c5d79b          	sraiw	a5,a1,0xc
   13c60:	fe07e793          	ori	a5,a5,-32
   13c64:	00f50023          	sb	a5,0(a0)
   13c68:	4065d79b          	sraiw	a5,a1,0x6
   13c6c:	03f7f793          	andi	a5,a5,63
   13c70:	03f5f593          	andi	a1,a1,63
   13c74:	f807e793          	ori	a5,a5,-128
   13c78:	f805e593          	ori	a1,a1,-128
   13c7c:	00f500a3          	sb	a5,1(a0)
   13c80:	00b50123          	sb	a1,2(a0)
   13c84:	450d                	li	a0,3
   13c86:	bf85                	j	13bf6 <wcrtomb+0x1c>
   13c88:	7741                	lui	a4,0xffff0
   13c8a:	9fb9                	addw	a5,a5,a4
   13c8c:	00100737          	lui	a4,0x100
   13c90:	f8e7f3e3          	bgeu	a5,a4,13c16 <wcrtomb+0x3c>
   13c94:	4125d79b          	sraiw	a5,a1,0x12
   13c98:	ff07e793          	ori	a5,a5,-16
   13c9c:	00f50023          	sb	a5,0(a0)
   13ca0:	40c5d79b          	sraiw	a5,a1,0xc
   13ca4:	03f7f793          	andi	a5,a5,63
   13ca8:	f807e793          	ori	a5,a5,-128
   13cac:	00f500a3          	sb	a5,1(a0)
   13cb0:	4065d79b          	sraiw	a5,a1,0x6
   13cb4:	03f7f793          	andi	a5,a5,63
   13cb8:	03f5f593          	andi	a1,a1,63
   13cbc:	f807e793          	ori	a5,a5,-128
   13cc0:	f805e593          	ori	a1,a1,-128
   13cc4:	00f50123          	sb	a5,2(a0)
   13cc8:	00b501a3          	sb	a1,3(a0)
   13ccc:	4511                	li	a0,4
   13cce:	b725                	j	13bf6 <wcrtomb+0x1c>

0000000000013cd0 <close_file>:
   13cd0:	c521                	beqz	a0,13d18 <close_file+0x48>
   13cd2:	08c52783          	lw	a5,140(a0)
   13cd6:	1141                	addi	sp,sp,-16
   13cd8:	e022                	sd	s0,0(sp)
   13cda:	e406                	sd	ra,8(sp)
   13cdc:	842a                	mv	s0,a0
   13cde:	0007c463          	bltz	a5,13ce6 <close_file+0x16>
   13ce2:	bd5ff0ef          	jal	ra,138b6 <__lockfile>
   13ce6:	7418                	ld	a4,40(s0)
   13ce8:	7c1c                	ld	a5,56(s0)
   13cea:	00f70763          	beq	a4,a5,13cf8 <close_file+0x28>
   13cee:	643c                	ld	a5,72(s0)
   13cf0:	4601                	li	a2,0
   13cf2:	4581                	li	a1,0
   13cf4:	8522                	mv	a0,s0
   13cf6:	9782                	jalr	a5
   13cf8:	640c                	ld	a1,8(s0)
   13cfa:	681c                	ld	a5,16(s0)
   13cfc:	00f58a63          	beq	a1,a5,13d10 <close_file+0x40>
   13d00:	6838                	ld	a4,80(s0)
   13d02:	8522                	mv	a0,s0
   13d04:	6402                	ld	s0,0(sp)
   13d06:	60a2                	ld	ra,8(sp)
   13d08:	4605                	li	a2,1
   13d0a:	8d9d                	sub	a1,a1,a5
   13d0c:	0141                	addi	sp,sp,16
   13d0e:	8702                	jr	a4
   13d10:	60a2                	ld	ra,8(sp)
   13d12:	6402                	ld	s0,0(sp)
   13d14:	0141                	addi	sp,sp,16
   13d16:	8082                	ret
   13d18:	8082                	ret

0000000000013d1a <__stdio_exit_needed>:
   13d1a:	1141                	addi	sp,sp,-16
   13d1c:	e022                	sd	s0,0(sp)
   13d1e:	e406                	sd	ra,8(sp)
   13d20:	0d4000ef          	jal	ra,13df4 <__ofl_lock>
   13d24:	6100                	ld	s0,0(a0)
   13d26:	ec19                	bnez	s0,13d44 <__stdio_exit_needed+0x2a>
   13d28:	3a01b503          	ld	a0,928(gp) # 18ba0 <__stderr_used>
   13d2c:	fa5ff0ef          	jal	ra,13cd0 <close_file>
   13d30:	8e81b503          	ld	a0,-1816(gp) # 180e8 <__stdout_used>
   13d34:	f9dff0ef          	jal	ra,13cd0 <close_file>
   13d38:	6402                	ld	s0,0(sp)
   13d3a:	60a2                	ld	ra,8(sp)
   13d3c:	3a01b503          	ld	a0,928(gp) # 18ba0 <__stderr_used>
   13d40:	0141                	addi	sp,sp,16
   13d42:	b779                	j	13cd0 <close_file>
   13d44:	8522                	mv	a0,s0
   13d46:	f8bff0ef          	jal	ra,13cd0 <close_file>
   13d4a:	7820                	ld	s0,112(s0)
   13d4c:	bfe9                	j	13d26 <__stdio_exit_needed+0xc>

0000000000013d4e <__stdio_write>:
   13d4e:	715d                	addi	sp,sp,-80
   13d50:	7d1c                	ld	a5,56(a0)
   13d52:	f44e                	sd	s3,40(sp)
   13d54:	02853983          	ld	s3,40(a0)
   13d58:	e0a2                	sd	s0,64(sp)
   13d5a:	fc26                	sd	s1,56(sp)
   13d5c:	40f989b3          	sub	s3,s3,a5
   13d60:	f84a                	sd	s2,48(sp)
   13d62:	f052                	sd	s4,32(sp)
   13d64:	e44e                	sd	s3,8(sp)
   13d66:	e486                	sd	ra,72(sp)
   13d68:	842a                	mv	s0,a0
   13d6a:	8932                	mv	s2,a2
   13d6c:	e03e                	sd	a5,0(sp)
   13d6e:	e82e                	sd	a1,16(sp)
   13d70:	ec32                	sd	a2,24(sp)
   13d72:	99b2                	add	s3,s3,a2
   13d74:	4a09                	li	s4,2
   13d76:	848a                	mv	s1,sp
   13d78:	5c28                	lw	a0,120(s0)
   13d7a:	04200893          	li	a7,66
   13d7e:	85a6                	mv	a1,s1
   13d80:	8652                	mv	a2,s4
   13d82:	00000073          	ecall
   13d86:	a29ff0ef          	jal	ra,137ae <__syscall_ret>
   13d8a:	02a99163          	bne	s3,a0,13dac <__stdio_write+0x5e>
   13d8e:	6c3c                	ld	a5,88(s0)
   13d90:	7038                	ld	a4,96(s0)
   13d92:	fc1c                	sd	a5,56(s0)
   13d94:	973e                	add	a4,a4,a5
   13d96:	f018                	sd	a4,32(s0)
   13d98:	f41c                	sd	a5,40(s0)
   13d9a:	60a6                	ld	ra,72(sp)
   13d9c:	6406                	ld	s0,64(sp)
   13d9e:	74e2                	ld	s1,56(sp)
   13da0:	79a2                	ld	s3,40(sp)
   13da2:	7a02                	ld	s4,32(sp)
   13da4:	854a                	mv	a0,s2
   13da6:	7942                	ld	s2,48(sp)
   13da8:	6161                	addi	sp,sp,80
   13daa:	8082                	ret
   13dac:	02055363          	bgez	a0,13dd2 <__stdio_write+0x84>
   13db0:	401c                	lw	a5,0(s0)
   13db2:	02043023          	sd	zero,32(s0)
   13db6:	02043c23          	sd	zero,56(s0)
   13dba:	0207e793          	ori	a5,a5,32
   13dbe:	c01c                	sw	a5,0(s0)
   13dc0:	02043423          	sd	zero,40(s0)
   13dc4:	4789                	li	a5,2
   13dc6:	02fa0563          	beq	s4,a5,13df0 <__stdio_write+0xa2>
   13dca:	649c                	ld	a5,8(s1)
   13dcc:	40f90933          	sub	s2,s2,a5
   13dd0:	b7e9                	j	13d9a <__stdio_write+0x4c>
   13dd2:	649c                	ld	a5,8(s1)
   13dd4:	40a989b3          	sub	s3,s3,a0
   13dd8:	00a7f563          	bgeu	a5,a0,13de2 <__stdio_write+0x94>
   13ddc:	8d1d                	sub	a0,a0,a5
   13dde:	04c1                	addi	s1,s1,16
   13de0:	3a7d                	addiw	s4,s4,-1
   13de2:	609c                	ld	a5,0(s1)
   13de4:	97aa                	add	a5,a5,a0
   13de6:	e09c                	sd	a5,0(s1)
   13de8:	649c                	ld	a5,8(s1)
   13dea:	8f89                	sub	a5,a5,a0
   13dec:	e49c                	sd	a5,8(s1)
   13dee:	b769                	j	13d78 <__stdio_write+0x2a>
   13df0:	4901                	li	s2,0
   13df2:	b765                	j	13d9a <__stdio_write+0x4c>

0000000000013df4 <__ofl_lock>:
   13df4:	1141                	addi	sp,sp,-16
   13df6:	3b018513          	addi	a0,gp,944 # 18bb0 <ofl_lock>
   13dfa:	e406                	sd	ra,8(sp)
   13dfc:	e3aff0ef          	jal	ra,13436 <__lock>
   13e00:	60a2                	ld	ra,8(sp)
   13e02:	3a818513          	addi	a0,gp,936 # 18ba8 <ofl_head>
   13e06:	0141                	addi	sp,sp,16
   13e08:	8082                	ret

0000000000013e0a <__ofl_unlock>:
   13e0a:	3b018513          	addi	a0,gp,944 # 18bb0 <ofl_lock>
   13e0e:	ef2ff06f          	j	13500 <__unlock>

0000000000013e12 <__addtf3>:
   13e12:	7179                	addi	sp,sp,-48
   13e14:	f406                	sd	ra,40(sp)
   13e16:	f022                	sd	s0,32(sp)
   13e18:	ec26                	sd	s1,24(sp)
   13e1a:	e84a                	sd	s2,16(sp)
   13e1c:	e44e                	sd	s3,8(sp)
   13e1e:	e052                	sd	s4,0(sp)
   13e20:	002029f3          	frrm	s3
   13e24:	58fd                	li	a7,-1
   13e26:	0108d793          	srli	a5,a7,0x10
   13e2a:	00f5f833          	and	a6,a1,a5
   13e2e:	62a1                	lui	t0,0x8
   13e30:	8ff5                	and	a5,a5,a3
   13e32:	fff28f13          	addi	t5,t0,-1 # 7fff <exit-0x8121>
   13e36:	0305d713          	srli	a4,a1,0x30
   13e3a:	0306d313          	srli	t1,a3,0x30
   13e3e:	03d65e13          	srli	t3,a2,0x3d
   13e42:	080e                	slli	a6,a6,0x3
   13e44:	03d55e93          	srli	t4,a0,0x3d
   13e48:	078e                	slli	a5,a5,0x3
   13e4a:	03f5d413          	srli	s0,a1,0x3f
   13e4e:	92fd                	srli	a3,a3,0x3f
   13e50:	01e774b3          	and	s1,a4,t5
   13e54:	2981                	sext.w	s3,s3
   13e56:	00fe6733          	or	a4,t3,a5
   13e5a:	010ee833          	or	a6,t4,a6
   13e5e:	00351f93          	slli	t6,a0,0x3
   13e62:	01e37333          	and	t1,t1,t5
   13e66:	00361e13          	slli	t3,a2,0x3
   13e6a:	1cd40e63          	beq	s0,a3,14046 <__addtf3+0x234>
   13e6e:	40648ebb          	subw	t4,s1,t1
   13e72:	000e879b          	sext.w	a5,t4
   13e76:	16f05d63          	blez	a5,13ff0 <__addtf3+0x1de>
   13e7a:	22030063          	beqz	t1,1409a <__addtf3+0x288>
   13e7e:	23e48863          	beq	s1,t5,140ae <__addtf3+0x29c>
   13e82:	4685                	li	a3,1
   13e84:	16ce                	slli	a3,a3,0x33
   13e86:	8f55                	or	a4,a4,a3
   13e88:	07400693          	li	a3,116
   13e8c:	3ef6c763          	blt	a3,a5,1427a <__addtf3+0x468>
   13e90:	03f00693          	li	a3,63
   13e94:	56f6ca63          	blt	a3,a5,14408 <__addtf3+0x5f6>
   13e98:	04000693          	li	a3,64
   13e9c:	9e9d                	subw	a3,a3,a5
   13e9e:	00d71933          	sll	s2,a4,a3
   13ea2:	00fe5633          	srl	a2,t3,a5
   13ea6:	00de16b3          	sll	a3,t3,a3
   13eaa:	00c96933          	or	s2,s2,a2
   13eae:	00d036b3          	snez	a3,a3
   13eb2:	00f75733          	srl	a4,a4,a5
   13eb6:	00d96933          	or	s2,s2,a3
   13eba:	40e80833          	sub	a6,a6,a4
   13ebe:	412f8933          	sub	s2,t6,s2
   13ec2:	012fbfb3          	sltu	t6,t6,s2
   13ec6:	41f80833          	sub	a6,a6,t6
   13eca:	03385793          	srli	a5,a6,0x33
   13ece:	8b85                	andi	a5,a5,1
   13ed0:	2c078563          	beqz	a5,1419a <__addtf3+0x388>
   13ed4:	00d81a13          	slli	s4,a6,0xd
   13ed8:	00da5a13          	srli	s4,s4,0xd
   13edc:	2e0a0f63          	beqz	s4,141da <__addtf3+0x3c8>
   13ee0:	8552                	mv	a0,s4
   13ee2:	5bb010ef          	jal	ra,15c9c <__clzdi2>
   13ee6:	3551                	addiw	a0,a0,-12
   13ee8:	04000813          	li	a6,64
   13eec:	40a8083b          	subw	a6,a6,a0
   13ef0:	00aa1a33          	sll	s4,s4,a0
   13ef4:	01095833          	srl	a6,s2,a6
   13ef8:	01486833          	or	a6,a6,s4
   13efc:	00a91a33          	sll	s4,s2,a0
   13f00:	28954663          	blt	a0,s1,1418c <__addtf3+0x37a>
   13f04:	9d05                	subw	a0,a0,s1
   13f06:	0015071b          	addiw	a4,a0,1
   13f0a:	03f00793          	li	a5,63
   13f0e:	4ce7c763          	blt	a5,a4,143dc <__addtf3+0x5ca>
   13f12:	04000793          	li	a5,64
   13f16:	9f99                	subw	a5,a5,a4
   13f18:	00f81933          	sll	s2,a6,a5
   13f1c:	00ea56b3          	srl	a3,s4,a4
   13f20:	00fa17b3          	sll	a5,s4,a5
   13f24:	00d96933          	or	s2,s2,a3
   13f28:	00f037b3          	snez	a5,a5
   13f2c:	00f96933          	or	s2,s2,a5
   13f30:	00e85833          	srl	a6,a6,a4
   13f34:	010965b3          	or	a1,s2,a6
   13f38:	1e058063          	beqz	a1,14118 <__addtf3+0x306>
   13f3c:	00797593          	andi	a1,s2,7
   13f40:	00191693          	slli	a3,s2,0x1
   13f44:	03f95793          	srli	a5,s2,0x3f
   13f48:	00181713          	slli	a4,a6,0x1
   13f4c:	0076f613          	andi	a2,a3,7
   13f50:	973e                	add	a4,a4,a5
   13f52:	4781                	li	a5,0
   13f54:	ca11                	beqz	a2,13f68 <__addtf3+0x156>
   13f56:	4789                	li	a5,2
   13f58:	6af98063          	beq	s3,a5,145f8 <__addtf3+0x7e6>
   13f5c:	478d                	li	a5,3
   13f5e:	68f98263          	beq	s3,a5,145e2 <__addtf3+0x7d0>
   13f62:	4785                	li	a5,1
   13f64:	66098263          	beqz	s3,145c8 <__addtf3+0x7b6>
   13f68:	4685                	li	a3,1
   13f6a:	03469613          	slli	a2,a3,0x34
   13f6e:	8f71                	and	a4,a4,a2
   13f70:	00173613          	seqz	a2,a4
   13f74:	4481                	li	s1,0
   13f76:	6a058563          	beqz	a1,14620 <__addtf3+0x80e>
   13f7a:	4789                	li	a5,2
   13f7c:	2cf98963          	beq	s3,a5,1424e <__addtf3+0x43c>
   13f80:	478d                	li	a5,3
   13f82:	2ef98263          	beq	s3,a5,14266 <__addtf3+0x454>
   13f86:	4785                	li	a5,1
   13f88:	1e098463          	beqz	s3,14170 <__addtf3+0x35e>
   13f8c:	c219                	beqz	a2,13f92 <__addtf3+0x180>
   13f8e:	0027e793          	ori	a5,a5,2
   13f92:	4685                	li	a3,1
   13f94:	16ce                	slli	a3,a3,0x33
   13f96:	00d876b3          	and	a3,a6,a3
   13f9a:	1a068f63          	beqz	a3,14158 <__addtf3+0x346>
   13f9e:	66a1                	lui	a3,0x8
   13fa0:	00148713          	addi	a4,s1,1
   13fa4:	fff68613          	addi	a2,a3,-1 # 7fff <exit-0x8121>
   13fa8:	20c70863          	beq	a4,a2,141b8 <__addtf3+0x3a6>
   13fac:	56fd                	li	a3,-1
   13fae:	03369593          	slli	a1,a3,0x33
   13fb2:	15fd                	addi	a1,a1,-1
   13fb4:	00b875b3          	and	a1,a6,a1
   13fb8:	8f71                	and	a4,a4,a2
   13fba:	03d59513          	slli	a0,a1,0x3d
   13fbe:	00395913          	srli	s2,s2,0x3
   13fc2:	818d                	srli	a1,a1,0x3
   13fc4:	82c1                	srli	a3,a3,0x10
   13fc6:	1742                	slli	a4,a4,0x30
   13fc8:	01256533          	or	a0,a0,s2
   13fcc:	8df5                	and	a1,a1,a3
   13fce:	9341                	srli	a4,a4,0x30
   13fd0:	043e                	slli	s0,s0,0xf
   13fd2:	05c2                	slli	a1,a1,0x10
   13fd4:	8c59                	or	s0,s0,a4
   13fd6:	1442                	slli	s0,s0,0x30
   13fd8:	81c1                	srli	a1,a1,0x10
   13fda:	8dc1                	or	a1,a1,s0
   13fdc:	2c079163          	bnez	a5,1429e <__addtf3+0x48c>
   13fe0:	70a2                	ld	ra,40(sp)
   13fe2:	7402                	ld	s0,32(sp)
   13fe4:	64e2                	ld	s1,24(sp)
   13fe6:	6942                	ld	s2,16(sp)
   13fe8:	69a2                	ld	s3,8(sp)
   13fea:	6a02                	ld	s4,0(sp)
   13fec:	6145                	addi	sp,sp,48
   13fee:	8082                	ret
   13ff0:	cbe9                	beqz	a5,140c2 <__addtf3+0x2b0>
   13ff2:	32049f63          	bnez	s1,14330 <__addtf3+0x51e>
   13ff6:	01f867b3          	or	a5,a6,t6
   13ffa:	50078563          	beqz	a5,14504 <__addtf3+0x6f2>
   13ffe:	fffece93          	not	t4,t4
   14002:	2e81                	sext.w	t4,t4
   14004:	6a0e8763          	beqz	t4,146b2 <__addtf3+0x8a0>
   14008:	33e31c63          	bne	t1,t5,14340 <__addtf3+0x52e>
   1400c:	01c76e33          	or	t3,a4,t3
   14010:	6a0e0d63          	beqz	t3,146ca <__addtf3+0x8b8>
   14014:	03275793          	srli	a5,a4,0x32
   14018:	0038d513          	srli	a0,a7,0x3
   1401c:	0017c793          	xori	a5,a5,1
   14020:	03d71593          	slli	a1,a4,0x3d
   14024:	8b85                	andi	a5,a5,1
   14026:	8e69                	and	a2,a2,a0
   14028:	00b66533          	or	a0,a2,a1
   1402c:	0792                	slli	a5,a5,0x4
   1402e:	00375593          	srli	a1,a4,0x3
   14032:	8436                	mv	s0,a3
   14034:	8d4d                	or	a0,a0,a1
   14036:	c149                	beqz	a0,140b8 <__addtf3+0x2a6>
   14038:	6721                	lui	a4,0x8
   1403a:	4585                	li	a1,1
   1403c:	4401                	li	s0,0
   1403e:	177d                	addi	a4,a4,-1
   14040:	15be                	slli	a1,a1,0x2f
   14042:	4501                	li	a0,0
   14044:	b771                	j	13fd0 <__addtf3+0x1be>
   14046:	406486bb          	subw	a3,s1,t1
   1404a:	0006879b          	sext.w	a5,a3
   1404e:	1af05463          	blez	a5,141f6 <__addtf3+0x3e4>
   14052:	0c030c63          	beqz	t1,1412a <__addtf3+0x318>
   14056:	5de48f63          	beq	s1,t5,14634 <__addtf3+0x822>
   1405a:	4685                	li	a3,1
   1405c:	16ce                	slli	a3,a3,0x33
   1405e:	8f55                	or	a4,a4,a3
   14060:	07400693          	li	a3,116
   14064:	32f6c663          	blt	a3,a5,14390 <__addtf3+0x57e>
   14068:	03f00693          	li	a3,63
   1406c:	44f6d763          	bge	a3,a5,144ba <__addtf3+0x6a8>
   14070:	fc07869b          	addiw	a3,a5,-64
   14074:	04000613          	li	a2,64
   14078:	00d756b3          	srl	a3,a4,a3
   1407c:	00c78a63          	beq	a5,a2,14090 <__addtf3+0x27e>
   14080:	08000613          	li	a2,128
   14084:	40f607bb          	subw	a5,a2,a5
   14088:	00f717b3          	sll	a5,a4,a5
   1408c:	00fe6e33          	or	t3,t3,a5
   14090:	01c03933          	snez	s2,t3
   14094:	00d96933          	or	s2,s2,a3
   14098:	a601                	j	14398 <__addtf3+0x586>
   1409a:	01c767b3          	or	a5,a4,t3
   1409e:	2c078e63          	beqz	a5,1437a <__addtf3+0x568>
   140a2:	fffe879b          	addiw	a5,t4,-1
   140a6:	4e078363          	beqz	a5,1458c <__addtf3+0x77a>
   140aa:	dde49fe3          	bne	s1,t5,13e88 <__addtf3+0x76>
   140ae:	01f86fb3          	or	t6,a6,t6
   140b2:	3c0f9b63          	bnez	t6,14488 <__addtf3+0x676>
   140b6:	4781                	li	a5,0
   140b8:	6721                	lui	a4,0x8
   140ba:	177d                	addi	a4,a4,-1
   140bc:	4581                	li	a1,0
   140be:	4501                	li	a0,0
   140c0:	bf01                	j	13fd0 <__addtf3+0x1be>
   140c2:	00148893          	addi	a7,s1,1
   140c6:	ffe28593          	addi	a1,t0,-2
   140ca:	00b8f5b3          	and	a1,a7,a1
   140ce:	22059a63          	bnez	a1,14302 <__addtf3+0x4f0>
   140d2:	01f868b3          	or	a7,a6,t6
   140d6:	01c765b3          	or	a1,a4,t3
   140da:	1a049563          	bnez	s1,14284 <__addtf3+0x472>
   140de:	4c088063          	beqz	a7,1459e <__addtf3+0x78c>
   140e2:	4c058463          	beqz	a1,145aa <__addtf3+0x798>
   140e6:	41cf8533          	sub	a0,t6,t3
   140ea:	00afb5b3          	sltu	a1,t6,a0
   140ee:	40e80633          	sub	a2,a6,a4
   140f2:	8e0d                	sub	a2,a2,a1
   140f4:	03365593          	srli	a1,a2,0x33
   140f8:	8985                	andi	a1,a1,1
   140fa:	68058f63          	beqz	a1,14798 <__addtf3+0x986>
   140fe:	41fe0933          	sub	s2,t3,t6
   14102:	41070733          	sub	a4,a4,a6
   14106:	012e3e33          	sltu	t3,t3,s2
   1410a:	41c70833          	sub	a6,a4,t3
   1410e:	010965b3          	or	a1,s2,a6
   14112:	8436                	mv	s0,a3
   14114:	e20594e3          	bnez	a1,13f3c <__addtf3+0x12a>
   14118:	4501                	li	a0,0
   1411a:	4481                	li	s1,0
   1411c:	4781                	li	a5,0
   1411e:	05c2                	slli	a1,a1,0x10
   14120:	03149713          	slli	a4,s1,0x31
   14124:	81c1                	srli	a1,a1,0x10
   14126:	9345                	srli	a4,a4,0x31
   14128:	b565                	j	13fd0 <__addtf3+0x1be>
   1412a:	01c767b3          	or	a5,a4,t3
   1412e:	48078063          	beqz	a5,145ae <__addtf3+0x79c>
   14132:	fff6879b          	addiw	a5,a3,-1
   14136:	3e078863          	beqz	a5,14526 <__addtf3+0x714>
   1413a:	f3e493e3          	bne	s1,t5,14060 <__addtf3+0x24e>
   1413e:	01f867b3          	or	a5,a6,t6
   14142:	dbb5                	beqz	a5,140b6 <__addtf3+0x2a4>
   14144:	03285793          	srli	a5,a6,0x32
   14148:	0017c793          	xori	a5,a5,1
   1414c:	8b85                	andi	a5,a5,1
   1414e:	0792                	slli	a5,a5,0x4
   14150:	6721                	lui	a4,0x8
   14152:	897e                	mv	s2,t6
   14154:	fff70493          	addi	s1,a4,-1 # 7fff <exit-0x8121>
   14158:	6721                	lui	a4,0x8
   1415a:	00395513          	srli	a0,s2,0x3
   1415e:	03d81693          	slli	a3,a6,0x3d
   14162:	177d                	addi	a4,a4,-1
   14164:	8d55                	or	a0,a0,a3
   14166:	00385593          	srli	a1,a6,0x3
   1416a:	ece485e3          	beq	s1,a4,14034 <__addtf3+0x222>
   1416e:	bf45                	j	1411e <__addtf3+0x30c>
   14170:	00f97713          	andi	a4,s2,15
   14174:	4691                	li	a3,4
   14176:	e0d70be3          	beq	a4,a3,13f8c <__addtf3+0x17a>
   1417a:	00490713          	addi	a4,s2,4
   1417e:	01273933          	sltu	s2,a4,s2
   14182:	984a                	add	a6,a6,s2
   14184:	893a                	mv	s2,a4
   14186:	e00614e3          	bnez	a2,13f8e <__addtf3+0x17c>
   1418a:	b521                	j	13f92 <__addtf3+0x180>
   1418c:	57fd                	li	a5,-1
   1418e:	17ce                	slli	a5,a5,0x33
   14190:	17fd                	addi	a5,a5,-1
   14192:	8c89                	sub	s1,s1,a0
   14194:	00f87833          	and	a6,a6,a5
   14198:	8952                	mv	s2,s4
   1419a:	010965b3          	or	a1,s2,a6
   1419e:	00797793          	andi	a5,s2,7
   141a2:	d8048be3          	beqz	s1,13f38 <__addtf3+0x126>
   141a6:	4601                	li	a2,0
   141a8:	dc0799e3          	bnez	a5,13f7a <__addtf3+0x168>
   141ac:	4685                	li	a3,1
   141ae:	16ce                	slli	a3,a3,0x33
   141b0:	00d876b3          	and	a3,a6,a3
   141b4:	4781                	li	a5,0
   141b6:	b3d5                	j	13f9a <__addtf3+0x188>
   141b8:	0a098e63          	beqz	s3,14274 <__addtf3+0x462>
   141bc:	470d                	li	a4,3
   141be:	2ee98463          	beq	s3,a4,144a6 <__addtf3+0x694>
   141c2:	4709                	li	a4,2
   141c4:	0ae98663          	beq	s3,a4,14270 <__addtf3+0x45e>
   141c8:	557d                	li	a0,-1
   141ca:	6721                	lui	a4,0x8
   141cc:	0057e793          	ori	a5,a5,5
   141d0:	00355593          	srli	a1,a0,0x3
   141d4:	ffe70493          	addi	s1,a4,-2 # 7ffe <exit-0x8122>
   141d8:	b799                	j	1411e <__addtf3+0x30c>
   141da:	854a                	mv	a0,s2
   141dc:	2c1010ef          	jal	ra,15c9c <__clzdi2>
   141e0:	ff45081b          	addiw	a6,a0,-12
   141e4:	03f00793          	li	a5,63
   141e8:	0345051b          	addiw	a0,a0,52
   141ec:	01091833          	sll	a6,s2,a6
   141f0:	d0a7c8e3          	blt	a5,a0,13f00 <__addtf3+0xee>
   141f4:	b9d5                	j	13ee8 <__addtf3+0xd6>
   141f6:	cfd5                	beqz	a5,142b2 <__addtf3+0x4a0>
   141f8:	24048a63          	beqz	s1,1444c <__addtf3+0x63a>
   141fc:	5be30863          	beq	t1,t5,147ac <__addtf3+0x99a>
   14200:	4785                	li	a5,1
   14202:	17ce                	slli	a5,a5,0x33
   14204:	40d006bb          	negw	a3,a3
   14208:	00f86833          	or	a6,a6,a5
   1420c:	07400793          	li	a5,116
   14210:	44d7c663          	blt	a5,a3,1465c <__addtf3+0x84a>
   14214:	03f00793          	li	a5,63
   14218:	4cd7c963          	blt	a5,a3,146ea <__addtf3+0x8d8>
   1421c:	04000793          	li	a5,64
   14220:	9f95                	subw	a5,a5,a3
   14222:	00f81933          	sll	s2,a6,a5
   14226:	00dfd633          	srl	a2,t6,a3
   1422a:	00ff97b3          	sll	a5,t6,a5
   1422e:	00c96933          	or	s2,s2,a2
   14232:	00f037b3          	snez	a5,a5
   14236:	00d856b3          	srl	a3,a6,a3
   1423a:	00f96933          	or	s2,s2,a5
   1423e:	9736                	add	a4,a4,a3
   14240:	9972                	add	s2,s2,t3
   14242:	01c93e33          	sltu	t3,s2,t3
   14246:	00ee0833          	add	a6,t3,a4
   1424a:	849a                	mv	s1,t1
   1424c:	aa91                	j	143a0 <__addtf3+0x58e>
   1424e:	4785                	li	a5,1
   14250:	d2040ee3          	beqz	s0,13f8c <__addtf3+0x17a>
   14254:	00890713          	addi	a4,s2,8
   14258:	01273933          	sltu	s2,a4,s2
   1425c:	984a                	add	a6,a6,s2
   1425e:	893a                	mv	s2,a4
   14260:	d20617e3          	bnez	a2,13f8e <__addtf3+0x17c>
   14264:	b33d                	j	13f92 <__addtf3+0x180>
   14266:	4785                	li	a5,1
   14268:	d475                	beqz	s0,14254 <__addtf3+0x442>
   1426a:	d20612e3          	bnez	a2,13f8e <__addtf3+0x17c>
   1426e:	b315                	j	13f92 <__addtf3+0x180>
   14270:	22040d63          	beqz	s0,144aa <__addtf3+0x698>
   14274:	0057e793          	ori	a5,a5,5
   14278:	b581                	j	140b8 <__addtf3+0x2a6>
   1427a:	01c76933          	or	s2,a4,t3
   1427e:	01203933          	snez	s2,s2
   14282:	b935                	j	13ebe <__addtf3+0xac>
   14284:	2be48963          	beq	s1,t5,14536 <__addtf3+0x724>
   14288:	2de30f63          	beq	t1,t5,14566 <__addtf3+0x754>
   1428c:	2a089f63          	bnez	a7,1454a <__addtf3+0x738>
   14290:	2e059463          	bnez	a1,14578 <__addtf3+0x766>
   14294:	0ffff5b7          	lui	a1,0xffff
   14298:	4501                	li	a0,0
   1429a:	158e                	slli	a1,a1,0x23
   1429c:	47c1                	li	a5,16
   1429e:	0017a073          	csrs	fflags,a5
   142a2:	70a2                	ld	ra,40(sp)
   142a4:	7402                	ld	s0,32(sp)
   142a6:	64e2                	ld	s1,24(sp)
   142a8:	6942                	ld	s2,16(sp)
   142aa:	69a2                	ld	s3,8(sp)
   142ac:	6a02                	ld	s4,0(sp)
   142ae:	6145                	addi	sp,sp,48
   142b0:	8082                	ret
   142b2:	00148693          	addi	a3,s1,1
   142b6:	ffe28593          	addi	a1,t0,-2
   142ba:	00b6feb3          	and	t4,a3,a1
   142be:	220e9163          	bnez	t4,144e0 <__addtf3+0x6ce>
   142c2:	01f866b3          	or	a3,a6,t6
   142c6:	3c049563          	bnez	s1,14690 <__addtf3+0x87e>
   142ca:	01c765b3          	or	a1,a4,t3
   142ce:	40068b63          	beqz	a3,146e4 <__addtf3+0x8d2>
   142d2:	2c058c63          	beqz	a1,145aa <__addtf3+0x798>
   142d6:	01cf8933          	add	s2,t6,t3
   142da:	9742                	add	a4,a4,a6
   142dc:	01f93fb3          	sltu	t6,s2,t6
   142e0:	01f70833          	add	a6,a4,t6
   142e4:	03385793          	srli	a5,a6,0x33
   142e8:	8b85                	andi	a5,a5,1
   142ea:	c40785e3          	beqz	a5,13f34 <__addtf3+0x122>
   142ee:	03389513          	slli	a0,a7,0x33
   142f2:	fff50793          	addi	a5,a0,-1
   142f6:	00f87833          	and	a6,a6,a5
   142fa:	4485                	li	s1,1
   142fc:	00797793          	andi	a5,s2,7
   14300:	b55d                	j	141a6 <__addtf3+0x394>
   14302:	41cf8933          	sub	s2,t6,t3
   14306:	012fb633          	sltu	a2,t6,s2
   1430a:	40e80a33          	sub	s4,a6,a4
   1430e:	40ca0a33          	sub	s4,s4,a2
   14312:	033a5613          	srli	a2,s4,0x33
   14316:	8a05                	andi	a2,a2,1
   14318:	1e061d63          	bnez	a2,14512 <__addtf3+0x700>
   1431c:	014965b3          	or	a1,s2,s4
   14320:	ba059ee3          	bnez	a1,13edc <__addtf3+0xca>
   14324:	19f9                	addi	s3,s3,-2
   14326:	0019b413          	seqz	s0,s3
   1432a:	4501                	li	a0,0
   1432c:	4481                	li	s1,0
   1432e:	bbc5                	j	1411e <__addtf3+0x30c>
   14330:	cde30ee3          	beq	t1,t5,1400c <__addtf3+0x1fa>
   14334:	4785                	li	a5,1
   14336:	17ce                	slli	a5,a5,0x33
   14338:	41d00ebb          	negw	t4,t4
   1433c:	00f86833          	or	a6,a6,a5
   14340:	07400793          	li	a5,116
   14344:	0fd7c763          	blt	a5,t4,14432 <__addtf3+0x620>
   14348:	03f00793          	li	a5,63
   1434c:	31d7cd63          	blt	a5,t4,14666 <__addtf3+0x854>
   14350:	04000793          	li	a5,64
   14354:	41d787bb          	subw	a5,a5,t4
   14358:	00f81933          	sll	s2,a6,a5
   1435c:	01dfd633          	srl	a2,t6,t4
   14360:	00ff97b3          	sll	a5,t6,a5
   14364:	00c96933          	or	s2,s2,a2
   14368:	00f037b3          	snez	a5,a5
   1436c:	01d85eb3          	srl	t4,a6,t4
   14370:	00f96933          	or	s2,s2,a5
   14374:	41d70733          	sub	a4,a4,t4
   14378:	a0c9                	j	1443a <__addtf3+0x628>
   1437a:	897e                	mv	s2,t6
   1437c:	e1e49fe3          	bne	s1,t5,1419a <__addtf3+0x388>
   14380:	01f867b3          	or	a5,a6,t6
   14384:	dc0790e3          	bnez	a5,14144 <__addtf3+0x332>
   14388:	4501                	li	a0,0
   1438a:	4581                	li	a1,0
   1438c:	4781                	li	a5,0
   1438e:	b15d                	j	14034 <__addtf3+0x222>
   14390:	01c76933          	or	s2,a4,t3
   14394:	01203933          	snez	s2,s2
   14398:	997e                	add	s2,s2,t6
   1439a:	01f93fb3          	sltu	t6,s2,t6
   1439e:	987e                	add	a6,a6,t6
   143a0:	03385793          	srli	a5,a6,0x33
   143a4:	8b85                	andi	a5,a5,1
   143a6:	de078ae3          	beqz	a5,1419a <__addtf3+0x388>
   143aa:	6721                	lui	a4,0x8
   143ac:	0485                	addi	s1,s1,1
   143ae:	fff70793          	addi	a5,a4,-1 # 7fff <exit-0x8121>
   143b2:	24f48763          	beq	s1,a5,14600 <__addtf3+0x7ee>
   143b6:	577d                	li	a4,-1
   143b8:	174e                	slli	a4,a4,0x33
   143ba:	177d                	addi	a4,a4,-1
   143bc:	00e87733          	and	a4,a6,a4
   143c0:	00195793          	srli	a5,s2,0x1
   143c4:	00197913          	andi	s2,s2,1
   143c8:	0127e7b3          	or	a5,a5,s2
   143cc:	03f71913          	slli	s2,a4,0x3f
   143d0:	00f96933          	or	s2,s2,a5
   143d4:	00175813          	srli	a6,a4,0x1
   143d8:	8b9d                	andi	a5,a5,7
   143da:	b3f1                	j	141a6 <__addtf3+0x394>
   143dc:	fc15051b          	addiw	a0,a0,-63
   143e0:	04000793          	li	a5,64
   143e4:	00a855b3          	srl	a1,a6,a0
   143e8:	00f70963          	beq	a4,a5,143fa <__addtf3+0x5e8>
   143ec:	08000793          	li	a5,128
   143f0:	9f99                	subw	a5,a5,a4
   143f2:	00f81833          	sll	a6,a6,a5
   143f6:	010a6a33          	or	s4,s4,a6
   143fa:	01403a33          	snez	s4,s4
   143fe:	00ba65b3          	or	a1,s4,a1
   14402:	892e                	mv	s2,a1
   14404:	4801                	li	a6,0
   14406:	be0d                	j	13f38 <__addtf3+0x126>
   14408:	fc07869b          	addiw	a3,a5,-64
   1440c:	04000613          	li	a2,64
   14410:	00d756b3          	srl	a3,a4,a3
   14414:	00c78a63          	beq	a5,a2,14428 <__addtf3+0x616>
   14418:	08000613          	li	a2,128
   1441c:	40f607bb          	subw	a5,a2,a5
   14420:	00f717b3          	sll	a5,a4,a5
   14424:	00fe6e33          	or	t3,t3,a5
   14428:	01c03933          	snez	s2,t3
   1442c:	00d96933          	or	s2,s2,a3
   14430:	b479                	j	13ebe <__addtf3+0xac>
   14432:	01f86933          	or	s2,a6,t6
   14436:	01203933          	snez	s2,s2
   1443a:	412e0933          	sub	s2,t3,s2
   1443e:	012e3e33          	sltu	t3,t3,s2
   14442:	41c70833          	sub	a6,a4,t3
   14446:	849a                	mv	s1,t1
   14448:	8436                	mv	s0,a3
   1444a:	b441                	j	13eca <__addtf3+0xb8>
   1444c:	01f867b3          	or	a5,a6,t6
   14450:	26078f63          	beqz	a5,146ce <__addtf3+0x8bc>
   14454:	fff6c693          	not	a3,a3
   14458:	2681                	sext.w	a3,a3
   1445a:	2e068963          	beqz	a3,1474c <__addtf3+0x93a>
   1445e:	dbe317e3          	bne	t1,t5,1420c <__addtf3+0x3fa>
   14462:	01c76e33          	or	t3,a4,t3
   14466:	c40e08e3          	beqz	t3,140b6 <__addtf3+0x2a4>
   1446a:	03275793          	srli	a5,a4,0x32
   1446e:	0017c793          	xori	a5,a5,1
   14472:	0038d693          	srli	a3,a7,0x3
   14476:	8b85                	andi	a5,a5,1
   14478:	03d71513          	slli	a0,a4,0x3d
   1447c:	8ef1                	and	a3,a3,a2
   1447e:	0792                	slli	a5,a5,0x4
   14480:	8d55                	or	a0,a0,a3
   14482:	00375593          	srli	a1,a4,0x3
   14486:	b67d                	j	14034 <__addtf3+0x222>
   14488:	03285793          	srli	a5,a6,0x32
   1448c:	0038d713          	srli	a4,a7,0x3
   14490:	0017c793          	xori	a5,a5,1
   14494:	8d79                	and	a0,a0,a4
   14496:	8b85                	andi	a5,a5,1
   14498:	03d81713          	slli	a4,a6,0x3d
   1449c:	0792                	slli	a5,a5,0x4
   1449e:	8d59                	or	a0,a0,a4
   144a0:	00385593          	srli	a1,a6,0x3
   144a4:	be41                	j	14034 <__addtf3+0x222>
   144a6:	dc0407e3          	beqz	s0,14274 <__addtf3+0x462>
   144aa:	557d                	li	a0,-1
   144ac:	0057e793          	ori	a5,a5,5
   144b0:	00355593          	srli	a1,a0,0x3
   144b4:	ffe68493          	addi	s1,a3,-2
   144b8:	b19d                	j	1411e <__addtf3+0x30c>
   144ba:	04000693          	li	a3,64
   144be:	9e9d                	subw	a3,a3,a5
   144c0:	00d71933          	sll	s2,a4,a3
   144c4:	00fe5633          	srl	a2,t3,a5
   144c8:	00de16b3          	sll	a3,t3,a3
   144cc:	00c96933          	or	s2,s2,a2
   144d0:	00d036b3          	snez	a3,a3
   144d4:	00f75733          	srl	a4,a4,a5
   144d8:	00d96933          	or	s2,s2,a3
   144dc:	983a                	add	a6,a6,a4
   144de:	bd6d                	j	14398 <__addtf3+0x586>
   144e0:	23e68a63          	beq	a3,t5,14714 <__addtf3+0x902>
   144e4:	01cf87b3          	add	a5,t6,t3
   144e8:	9742                	add	a4,a4,a6
   144ea:	01f7bfb3          	sltu	t6,a5,t6
   144ee:	977e                	add	a4,a4,t6
   144f0:	8385                	srli	a5,a5,0x1
   144f2:	03f71913          	slli	s2,a4,0x3f
   144f6:	00f96933          	or	s2,s2,a5
   144fa:	00175813          	srli	a6,a4,0x1
   144fe:	8b9d                	andi	a5,a5,7
   14500:	84b6                	mv	s1,a3
   14502:	b155                	j	141a6 <__addtf3+0x394>
   14504:	23e30763          	beq	t1,t5,14732 <__addtf3+0x920>
   14508:	883a                	mv	a6,a4
   1450a:	8972                	mv	s2,t3
   1450c:	849a                	mv	s1,t1
   1450e:	8436                	mv	s0,a3
   14510:	b169                	j	1419a <__addtf3+0x388>
   14512:	41fe0933          	sub	s2,t3,t6
   14516:	41070a33          	sub	s4,a4,a6
   1451a:	012e3e33          	sltu	t3,t3,s2
   1451e:	41ca0a33          	sub	s4,s4,t3
   14522:	8436                	mv	s0,a3
   14524:	ba65                	j	13edc <__addtf3+0xca>
   14526:	01cf8933          	add	s2,t6,t3
   1452a:	9742                	add	a4,a4,a6
   1452c:	01f93fb3          	sltu	t6,s2,t6
   14530:	01f70833          	add	a6,a4,t6
   14534:	b5b5                	j	143a0 <__addtf3+0x58e>
   14536:	02088663          	beqz	a7,14562 <__addtf3+0x750>
   1453a:	03285793          	srli	a5,a6,0x32
   1453e:	0017c793          	xori	a5,a5,1
   14542:	8b85                	andi	a5,a5,1
   14544:	0792                	slli	a5,a5,0x4
   14546:	02930063          	beq	t1,s1,14566 <__addtf3+0x754>
   1454a:	ae0597e3          	bnez	a1,14038 <__addtf3+0x226>
   1454e:	00351693          	slli	a3,a0,0x3
   14552:	03d81713          	slli	a4,a6,0x3d
   14556:	828d                	srli	a3,a3,0x3
   14558:	00d76533          	or	a0,a4,a3
   1455c:	00385593          	srli	a1,a6,0x3
   14560:	bcd1                	j	14034 <__addtf3+0x222>
   14562:	d29317e3          	bne	t1,s1,14290 <__addtf3+0x47e>
   14566:	d20583e3          	beqz	a1,1428c <__addtf3+0x47a>
   1456a:	03275593          	srli	a1,a4,0x32
   1456e:	8985                	andi	a1,a1,1
   14570:	e191                	bnez	a1,14574 <__addtf3+0x762>
   14572:	47c1                	li	a5,16
   14574:	ac0892e3          	bnez	a7,14038 <__addtf3+0x226>
   14578:	060e                	slli	a2,a2,0x3
   1457a:	03d71593          	slli	a1,a4,0x3d
   1457e:	820d                	srli	a2,a2,0x3
   14580:	00b66533          	or	a0,a2,a1
   14584:	8436                	mv	s0,a3
   14586:	00375593          	srli	a1,a4,0x3
   1458a:	b46d                	j	14034 <__addtf3+0x222>
   1458c:	41cf8933          	sub	s2,t6,t3
   14590:	40e80733          	sub	a4,a6,a4
   14594:	012fbfb3          	sltu	t6,t6,s2
   14598:	41f70833          	sub	a6,a4,t6
   1459c:	b23d                	j	13eca <__addtf3+0xb8>
   1459e:	12058e63          	beqz	a1,146da <__addtf3+0x8c8>
   145a2:	4581                	li	a1,0
   145a4:	883a                	mv	a6,a4
   145a6:	8ff2                	mv	t6,t3
   145a8:	8436                	mv	s0,a3
   145aa:	897e                	mv	s2,t6
   145ac:	ba51                	j	13f40 <__addtf3+0x12e>
   145ae:	897e                	mv	s2,t6
   145b0:	bfe495e3          	bne	s1,t5,1419a <__addtf3+0x388>
   145b4:	01f867b3          	or	a5,a6,t6
   145b8:	dc0788e3          	beqz	a5,14388 <__addtf3+0x576>
   145bc:	03285793          	srli	a5,a6,0x32
   145c0:	0017c793          	xori	a5,a5,1
   145c4:	0792                	slli	a5,a5,0x4
   145c6:	b669                	j	14150 <__addtf3+0x33e>
   145c8:	00f6f613          	andi	a2,a3,15
   145cc:	4511                	li	a0,4
   145ce:	98a60de3          	beq	a2,a0,13f68 <__addtf3+0x156>
   145d2:	ffc6b693          	sltiu	a3,a3,-4
   145d6:	0016c693          	xori	a3,a3,1
   145da:	1682                	slli	a3,a3,0x20
   145dc:	9281                	srli	a3,a3,0x20
   145de:	9736                	add	a4,a4,a3
   145e0:	b261                	j	13f68 <__addtf3+0x156>
   145e2:	4785                	li	a5,1
   145e4:	980412e3          	bnez	s0,13f68 <__addtf3+0x156>
   145e8:	ff86b693          	sltiu	a3,a3,-8
   145ec:	0016c693          	xori	a3,a3,1
   145f0:	1682                	slli	a3,a3,0x20
   145f2:	9281                	srli	a3,a3,0x20
   145f4:	9736                	add	a4,a4,a3
   145f6:	ba8d                	j	13f68 <__addtf3+0x156>
   145f8:	4785                	li	a5,1
   145fa:	960407e3          	beqz	s0,13f68 <__addtf3+0x156>
   145fe:	b7ed                	j	145e8 <__addtf3+0x7d6>
   14600:	02098863          	beqz	s3,14630 <__addtf3+0x81e>
   14604:	478d                	li	a5,3
   14606:	1cf98763          	beq	s3,a5,147d4 <__addtf3+0x9c2>
   1460a:	4689                	li	a3,2
   1460c:	4795                	li	a5,5
   1460e:	bad99de3          	bne	s3,a3,141c8 <__addtf3+0x3b6>
   14612:	aa0413e3          	bnez	s0,140b8 <__addtf3+0x2a6>
   14616:	587d                	li	a6,-1
   14618:	597d                	li	s2,-1
   1461a:	ffe70493          	addi	s1,a4,-2
   1461e:	ba95                	j	13f92 <__addtf3+0x180>
   14620:	16ce                	slli	a3,a3,0x33
   14622:	00d876b3          	and	a3,a6,a3
   14626:	96071ae3          	bnez	a4,13f9a <__addtf3+0x188>
   1462a:	960788e3          	beqz	a5,13f9a <__addtf3+0x188>
   1462e:	b285                	j	13f8e <__addtf3+0x17c>
   14630:	4795                	li	a5,5
   14632:	b459                	j	140b8 <__addtf3+0x2a6>
   14634:	01f86fb3          	or	t6,a6,t6
   14638:	a60f8fe3          	beqz	t6,140b6 <__addtf3+0x2a4>
   1463c:	03285793          	srli	a5,a6,0x32
   14640:	0017c793          	xori	a5,a5,1
   14644:	0038d693          	srli	a3,a7,0x3
   14648:	8b85                	andi	a5,a5,1
   1464a:	03d81713          	slli	a4,a6,0x3d
   1464e:	8ee9                	and	a3,a3,a0
   14650:	0792                	slli	a5,a5,0x4
   14652:	00d76533          	or	a0,a4,a3
   14656:	00385593          	srli	a1,a6,0x3
   1465a:	bae9                	j	14034 <__addtf3+0x222>
   1465c:	01f86933          	or	s2,a6,t6
   14660:	01203933          	snez	s2,s2
   14664:	bef1                	j	14240 <__addtf3+0x42e>
   14666:	fc0e879b          	addiw	a5,t4,-64
   1466a:	04000613          	li	a2,64
   1466e:	00f857b3          	srl	a5,a6,a5
   14672:	00ce8a63          	beq	t4,a2,14686 <__addtf3+0x874>
   14676:	08000613          	li	a2,128
   1467a:	41d6063b          	subw	a2,a2,t4
   1467e:	00c81633          	sll	a2,a6,a2
   14682:	00cfefb3          	or	t6,t6,a2
   14686:	01f03933          	snez	s2,t6
   1468a:	00f96933          	or	s2,s2,a5
   1468e:	b375                	j	1443a <__addtf3+0x628>
   14690:	0de48763          	beq	s1,t5,1475e <__addtf3+0x94c>
   14694:	17e30863          	beq	t1,t5,14804 <__addtf3+0x9f2>
   14698:	c6fd                	beqz	a3,14786 <__addtf3+0x974>
   1469a:	01c76e33          	or	t3,a4,t3
   1469e:	980e1de3          	bnez	t3,14038 <__addtf3+0x226>
   146a2:	050e                	slli	a0,a0,0x3
   146a4:	810d                	srli	a0,a0,0x3
   146a6:	03d81713          	slli	a4,a6,0x3d
   146aa:	8d59                	or	a0,a0,a4
   146ac:	00385593          	srli	a1,a6,0x3
   146b0:	b251                	j	14034 <__addtf3+0x222>
   146b2:	41fe0933          	sub	s2,t3,t6
   146b6:	41070733          	sub	a4,a4,a6
   146ba:	012e3e33          	sltu	t3,t3,s2
   146be:	41c70833          	sub	a6,a4,t3
   146c2:	849a                	mv	s1,t1
   146c4:	8436                	mv	s0,a3
   146c6:	805ff06f          	j	13eca <__addtf3+0xb8>
   146ca:	8436                	mv	s0,a3
   146cc:	b2ed                	j	140b6 <__addtf3+0x2a4>
   146ce:	11e30c63          	beq	t1,t5,147e6 <__addtf3+0x9d4>
   146d2:	883a                	mv	a6,a4
   146d4:	8972                	mv	s2,t3
   146d6:	849a                	mv	s1,t1
   146d8:	b4c9                	j	1419a <__addtf3+0x388>
   146da:	19f9                	addi	s3,s3,-2
   146dc:	0019b413          	seqz	s0,s3
   146e0:	4501                	li	a0,0
   146e2:	bc35                	j	1411e <__addtf3+0x30c>
   146e4:	883a                	mv	a6,a4
   146e6:	8972                	mv	s2,t3
   146e8:	b881                	j	13f38 <__addtf3+0x126>
   146ea:	fc06879b          	addiw	a5,a3,-64
   146ee:	04000613          	li	a2,64
   146f2:	00f857b3          	srl	a5,a6,a5
   146f6:	00c68a63          	beq	a3,a2,1470a <__addtf3+0x8f8>
   146fa:	08000613          	li	a2,128
   146fe:	40d606bb          	subw	a3,a2,a3
   14702:	00d816b3          	sll	a3,a6,a3
   14706:	00dfefb3          	or	t6,t6,a3
   1470a:	01f03933          	snez	s2,t6
   1470e:	00f96933          	or	s2,s2,a5
   14712:	b63d                	j	14240 <__addtf3+0x42e>
   14714:	f0098ee3          	beqz	s3,14630 <__addtf3+0x81e>
   14718:	478d                	li	a5,3
   1471a:	10f98263          	beq	s3,a5,1481e <__addtf3+0xa0c>
   1471e:	4709                	li	a4,2
   14720:	4795                	li	a5,5
   14722:	aae993e3          	bne	s3,a4,141c8 <__addtf3+0x3b6>
   14726:	980419e3          	bnez	s0,140b8 <__addtf3+0x2a6>
   1472a:	587d                	li	a6,-1
   1472c:	597d                	li	s2,-1
   1472e:	84ae                	mv	s1,a1
   14730:	b08d                	j	13f92 <__addtf3+0x180>
   14732:	01c767b3          	or	a5,a4,t3
   14736:	c7e9                	beqz	a5,14800 <__addtf3+0x9ee>
   14738:	03275793          	srli	a5,a4,0x32
   1473c:	0017c793          	xori	a5,a5,1
   14740:	8b85                	andi	a5,a5,1
   14742:	0792                	slli	a5,a5,0x4
   14744:	883a                	mv	a6,a4
   14746:	8ff2                	mv	t6,t3
   14748:	8436                	mv	s0,a3
   1474a:	b419                	j	14150 <__addtf3+0x33e>
   1474c:	01cf8933          	add	s2,t6,t3
   14750:	9742                	add	a4,a4,a6
   14752:	01c93e33          	sltu	t3,s2,t3
   14756:	01c70833          	add	a6,a4,t3
   1475a:	849a                	mv	s1,t1
   1475c:	b191                	j	143a0 <__addtf3+0x58e>
   1475e:	cacd                	beqz	a3,14810 <__addtf3+0x9fe>
   14760:	03285793          	srli	a5,a6,0x32
   14764:	0017c793          	xori	a5,a5,1
   14768:	8b85                	andi	a5,a5,1
   1476a:	0792                	slli	a5,a5,0x4
   1476c:	f29317e3          	bne	t1,s1,1469a <__addtf3+0x888>
   14770:	01c76e33          	or	t3,a4,t3
   14774:	f20e07e3          	beqz	t3,146a2 <__addtf3+0x890>
   14778:	03275593          	srli	a1,a4,0x32
   1477c:	8985                	andi	a1,a1,1
   1477e:	e191                	bnez	a1,14782 <__addtf3+0x970>
   14780:	47c1                	li	a5,16
   14782:	8a069be3          	bnez	a3,14038 <__addtf3+0x226>
   14786:	060e                	slli	a2,a2,0x3
   14788:	820d                	srli	a2,a2,0x3
   1478a:	03d71693          	slli	a3,a4,0x3d
   1478e:	00d66533          	or	a0,a2,a3
   14792:	00375593          	srli	a1,a4,0x3
   14796:	b879                	j	14034 <__addtf3+0x222>
   14798:	00c565b3          	or	a1,a0,a2
   1479c:	dd9d                	beqz	a1,146da <__addtf3+0x8c8>
   1479e:	8faa                	mv	t6,a0
   147a0:	00757593          	andi	a1,a0,7
   147a4:	8832                	mv	a6,a2
   147a6:	897e                	mv	s2,t6
   147a8:	f98ff06f          	j	13f40 <__addtf3+0x12e>
   147ac:	01c76e33          	or	t3,a4,t3
   147b0:	900e03e3          	beqz	t3,140b6 <__addtf3+0x2a4>
   147b4:	03275793          	srli	a5,a4,0x32
   147b8:	0038d513          	srli	a0,a7,0x3
   147bc:	0017c793          	xori	a5,a5,1
   147c0:	8b85                	andi	a5,a5,1
   147c2:	8e69                	and	a2,a2,a0
   147c4:	03d71693          	slli	a3,a4,0x3d
   147c8:	0792                	slli	a5,a5,0x4
   147ca:	00d66533          	or	a0,a2,a3
   147ce:	00375593          	srli	a1,a4,0x3
   147d2:	b08d                	j	14034 <__addtf3+0x222>
   147d4:	e4040ee3          	beqz	s0,14630 <__addtf3+0x81e>
   147d8:	ffe70493          	addi	s1,a4,-2
   147dc:	4795                	li	a5,5
   147de:	587d                	li	a6,-1
   147e0:	597d                	li	s2,-1
   147e2:	fb0ff06f          	j	13f92 <__addtf3+0x180>
   147e6:	01c767b3          	or	a5,a4,t3
   147ea:	b8078fe3          	beqz	a5,14388 <__addtf3+0x576>
   147ee:	03275793          	srli	a5,a4,0x32
   147f2:	0017c793          	xori	a5,a5,1
   147f6:	8b85                	andi	a5,a5,1
   147f8:	0792                	slli	a5,a5,0x4
   147fa:	883a                	mv	a6,a4
   147fc:	8ff2                	mv	t6,t3
   147fe:	ba89                	j	14150 <__addtf3+0x33e>
   14800:	8436                	mv	s0,a3
   14802:	b659                	j	14388 <__addtf3+0x576>
   14804:	01c76e33          	or	t3,a4,t3
   14808:	f60e18e3          	bnez	t3,14778 <__addtf3+0x966>
   1480c:	dead                	beqz	a3,14786 <__addtf3+0x974>
   1480e:	bd51                	j	146a2 <__addtf3+0x890>
   14810:	f6931be3          	bne	t1,s1,14786 <__addtf3+0x974>
   14814:	01c76e33          	or	t3,a4,t3
   14818:	f60e10e3          	bnez	t3,14778 <__addtf3+0x966>
   1481c:	b7ad                	j	14786 <__addtf3+0x974>
   1481e:	e00409e3          	beqz	s0,14630 <__addtf3+0x81e>
   14822:	84ae                	mv	s1,a1
   14824:	4795                	li	a5,5
   14826:	587d                	li	a6,-1
   14828:	597d                	li	s2,-1
   1482a:	f68ff06f          	j	13f92 <__addtf3+0x180>

000000000001482e <__eqtf2>:
   1482e:	832a                	mv	t1,a0
   14830:	002027f3          	frrm	a5
   14834:	6721                	lui	a4,0x8
   14836:	177d                	addi	a4,a4,-1
   14838:	0305d813          	srli	a6,a1,0x30
   1483c:	57fd                	li	a5,-1
   1483e:	83c1                	srli	a5,a5,0x10
   14840:	0306d893          	srli	a7,a3,0x30
   14844:	00e87833          	and	a6,a6,a4
   14848:	00f5fe33          	and	t3,a1,a5
   1484c:	00e8f8b3          	and	a7,a7,a4
   14850:	8ff5                	and	a5,a5,a3
   14852:	91fd                	srli	a1,a1,0x3f
   14854:	92fd                	srli	a3,a3,0x3f
   14856:	02e80063          	beq	a6,a4,14876 <__eqtf2+0x48>
   1485a:	00e88663          	beq	a7,a4,14866 <__eqtf2+0x38>
   1485e:	4505                	li	a0,1
   14860:	03180463          	beq	a6,a7,14888 <__eqtf2+0x5a>
   14864:	8082                	ret
   14866:	8e5d                	or	a2,a2,a5
   14868:	c609                	beqz	a2,14872 <__eqtf2+0x44>
   1486a:	93bd                	srli	a5,a5,0x2f
   1486c:	e399                	bnez	a5,14872 <__eqtf2+0x44>
   1486e:	00186073          	csrsi	fflags,16
   14872:	4505                	li	a0,1
   14874:	8082                	ret
   14876:	00ae6733          	or	a4,t3,a0
   1487a:	e71d                	bnez	a4,148a8 <__eqtf2+0x7a>
   1487c:	4505                	li	a0,1
   1487e:	ff0893e3          	bne	a7,a6,14864 <__eqtf2+0x36>
   14882:	00c7e733          	or	a4,a5,a2
   14886:	f375                	bnez	a4,1486a <__eqtf2+0x3c>
   14888:	4505                	li	a0,1
   1488a:	fcfe1de3          	bne	t3,a5,14864 <__eqtf2+0x36>
   1488e:	fcc31be3          	bne	t1,a2,14864 <__eqtf2+0x36>
   14892:	4501                	li	a0,0
   14894:	fcd588e3          	beq	a1,a3,14864 <__eqtf2+0x36>
   14898:	4505                	li	a0,1
   1489a:	fc0815e3          	bnez	a6,14864 <__eqtf2+0x36>
   1489e:	006e6e33          	or	t3,t3,t1
   148a2:	01c03533          	snez	a0,t3
   148a6:	8082                	ret
   148a8:	02fe5e13          	srli	t3,t3,0x2f
   148ac:	fc0e01e3          	beqz	t3,1486e <__eqtf2+0x40>
   148b0:	4505                	li	a0,1
   148b2:	fb0899e3          	bne	a7,a6,14864 <__eqtf2+0x36>
   148b6:	8e5d                	or	a2,a2,a5
   148b8:	fa4d                	bnez	a2,1486a <__eqtf2+0x3c>
   148ba:	8082                	ret

00000000000148bc <__multf3>:
   148bc:	7159                	addi	sp,sp,-112
   148be:	f0a2                	sd	s0,96(sp)
   148c0:	e8ca                	sd	s2,80(sp)
   148c2:	ec66                	sd	s9,24(sp)
   148c4:	f486                	sd	ra,104(sp)
   148c6:	eca6                	sd	s1,88(sp)
   148c8:	e4ce                	sd	s3,72(sp)
   148ca:	e0d2                	sd	s4,64(sp)
   148cc:	fc56                	sd	s5,56(sp)
   148ce:	f85a                	sd	s6,48(sp)
   148d0:	f45e                	sd	s7,40(sp)
   148d2:	f062                	sd	s8,32(sp)
   148d4:	e86a                	sd	s10,16(sp)
   148d6:	e46e                	sd	s11,8(sp)
   148d8:	842a                	mv	s0,a0
   148da:	8cb2                	mv	s9,a2
   148dc:	8936                	mv	s2,a3
   148de:	00202a73          	frrm	s4
   148e2:	6721                	lui	a4,0x8
   148e4:	0305d793          	srli	a5,a1,0x30
   148e8:	177d                	addi	a4,a4,-1
   148ea:	01059a93          	slli	s5,a1,0x10
   148ee:	8ff9                	and	a5,a5,a4
   148f0:	2a01                	sext.w	s4,s4
   148f2:	010ada93          	srli	s5,s5,0x10
   148f6:	03f5dc13          	srli	s8,a1,0x3f
   148fa:	38078063          	beqz	a5,14c7a <__multf3+0x3be>
   148fe:	0007881b          	sext.w	a6,a5
   14902:	30e78a63          	beq	a5,a4,14c16 <__multf3+0x35a>
   14906:	0a8e                	slli	s5,s5,0x3
   14908:	03d55713          	srli	a4,a0,0x3d
   1490c:	01576733          	or	a4,a4,s5
   14910:	7871                	lui	a6,0xffffc
   14912:	4a85                	li	s5,1
   14914:	1ace                	slli	s5,s5,0x33
   14916:	0805                	addi	a6,a6,1
   14918:	01576ab3          	or	s5,a4,s5
   1491c:	00351b93          	slli	s7,a0,0x3
   14920:	01078db3          	add	s11,a5,a6
   14924:	4481                	li	s1,0
   14926:	4d01                	li	s10,0
   14928:	4981                	li	s3,0
   1492a:	6721                	lui	a4,0x8
   1492c:	03095693          	srli	a3,s2,0x30
   14930:	fff70793          	addi	a5,a4,-1 # 7fff <exit-0x8121>
   14934:	01091413          	slli	s0,s2,0x10
   14938:	8efd                	and	a3,a3,a5
   1493a:	8b66                	mv	s6,s9
   1493c:	8041                	srli	s0,s0,0x10
   1493e:	03f95913          	srli	s2,s2,0x3f
   14942:	2e068463          	beqz	a3,14c2a <__multf3+0x36e>
   14946:	0006851b          	sext.w	a0,a3
   1494a:	04f68163          	beq	a3,a5,1498c <__multf3+0xd0>
   1494e:	040e                	slli	s0,s0,0x3
   14950:	03dcd793          	srli	a5,s9,0x3d
   14954:	7571                	lui	a0,0xffffc
   14956:	8fc1                	or	a5,a5,s0
   14958:	0505                	addi	a0,a0,1
   1495a:	4405                	li	s0,1
   1495c:	9536                	add	a0,a0,a3
   1495e:	144e                	slli	s0,s0,0x33
   14960:	8c5d                	or	s0,s0,a5
   14962:	956e                	add	a0,a0,s11
   14964:	012c47b3          	xor	a5,s8,s2
   14968:	4729                	li	a4,10
   1496a:	003c9b13          	slli	s6,s9,0x3
   1496e:	4581                	li	a1,0
   14970:	863e                	mv	a2,a5
   14972:	00150813          	addi	a6,a0,1 # ffffffffffffc001 <__BSS_END__+0xfffffffffffe3449>
   14976:	02975c63          	bge	a4,s1,149ae <__multf3+0xf2>
   1497a:	47ad                	li	a5,11
   1497c:	8662                	mv	a2,s8
   1497e:	0af49763          	bne	s1,a5,14a2c <__multf3+0x170>
   14982:	864a                	mv	a2,s2
   14984:	8aa2                	mv	s5,s0
   14986:	8bda                	mv	s7,s6
   14988:	8d2e                	mv	s10,a1
   1498a:	a04d                	j	14a2c <__multf3+0x170>
   1498c:	008ce7b3          	or	a5,s9,s0
   14990:	956e                	add	a0,a0,s11
   14992:	e7b5                	bnez	a5,149fe <__multf3+0x142>
   14994:	012c47b3          	xor	a5,s8,s2
   14998:	0024e493          	ori	s1,s1,2
   1499c:	45a9                	li	a1,10
   1499e:	863e                	mv	a2,a5
   149a0:	00ed8833          	add	a6,s11,a4
   149a4:	4401                	li	s0,0
   149a6:	4b01                	li	s6,0
   149a8:	3a95cd63          	blt	a1,s1,14d62 <__multf3+0x4a6>
   149ac:	4589                	li	a1,2
   149ae:	4709                	li	a4,2
   149b0:	06974863          	blt	a4,s1,14a20 <__multf3+0x164>
   149b4:	14fd                	addi	s1,s1,-1
   149b6:	4685                	li	a3,1
   149b8:	0896ee63          	bltu	a3,s1,14a54 <__multf3+0x198>
   149bc:	24e58763          	beq	a1,a4,14c0a <__multf3+0x34e>
   149c0:	4785                	li	a5,1
   149c2:	2ef59f63          	bne	a1,a5,14cc0 <__multf3+0x404>
   149c6:	87b2                	mv	a5,a2
   149c8:	4681                	li	a3,0
   149ca:	4401                	li	s0,0
   149cc:	4501                	li	a0,0
   149ce:	07be                	slli	a5,a5,0xf
   149d0:	01041593          	slli	a1,s0,0x10
   149d4:	8fd5                	or	a5,a5,a3
   149d6:	17c2                	slli	a5,a5,0x30
   149d8:	81c1                	srli	a1,a1,0x10
   149da:	8ddd                	or	a1,a1,a5
   149dc:	44099963          	bnez	s3,14e2e <__multf3+0x572>
   149e0:	70a6                	ld	ra,104(sp)
   149e2:	7406                	ld	s0,96(sp)
   149e4:	64e6                	ld	s1,88(sp)
   149e6:	6946                	ld	s2,80(sp)
   149e8:	69a6                	ld	s3,72(sp)
   149ea:	6a06                	ld	s4,64(sp)
   149ec:	7ae2                	ld	s5,56(sp)
   149ee:	7b42                	ld	s6,48(sp)
   149f0:	7ba2                	ld	s7,40(sp)
   149f2:	7c02                	ld	s8,32(sp)
   149f4:	6ce2                	ld	s9,24(sp)
   149f6:	6d42                	ld	s10,16(sp)
   149f8:	6da2                	ld	s11,8(sp)
   149fa:	6165                	addi	sp,sp,112
   149fc:	8082                	ret
   149fe:	02f45793          	srli	a5,s0,0x2f
   14a02:	8b85                	andi	a5,a5,1
   14a04:	0034e493          	ori	s1,s1,3
   14a08:	e391                	bnez	a5,14a0c <__multf3+0x150>
   14a0a:	49c1                	li	s3,16
   14a0c:	65a1                	lui	a1,0x8
   14a0e:	012c47b3          	xor	a5,s8,s2
   14a12:	4729                	li	a4,10
   14a14:	00bd8833          	add	a6,s11,a1
   14a18:	863e                	mv	a2,a5
   14a1a:	458d                	li	a1,3
   14a1c:	34974463          	blt	a4,s1,14d64 <__multf3+0x4a8>
   14a20:	4705                	li	a4,1
   14a22:	00971733          	sll	a4,a4,s1
   14a26:	53077693          	andi	a3,a4,1328
   14a2a:	ce91                	beqz	a3,14a46 <__multf3+0x18a>
   14a2c:	4789                	li	a5,2
   14a2e:	1cfd0e63          	beq	s10,a5,14c0a <__multf3+0x34e>
   14a32:	478d                	li	a5,3
   14a34:	4efd0f63          	beq	s10,a5,14f32 <__multf3+0x676>
   14a38:	85ea                	mv	a1,s10
   14a3a:	4785                	li	a5,1
   14a3c:	8456                	mv	s0,s5
   14a3e:	8b5e                	mv	s6,s7
   14a40:	f8f583e3          	beq	a1,a5,149c6 <__multf3+0x10a>
   14a44:	acb5                	j	14cc0 <__multf3+0x404>
   14a46:	24077693          	andi	a3,a4,576
   14a4a:	48069b63          	bnez	a3,14ee0 <__multf3+0x624>
   14a4e:	08877713          	andi	a4,a4,136
   14a52:	fb05                	bnez	a4,14982 <__multf3+0xc6>
   14a54:	577d                	li	a4,-1
   14a56:	9301                	srli	a4,a4,0x20
   14a58:	00ebf6b3          	and	a3,s7,a4
   14a5c:	020bd493          	srli	s1,s7,0x20
   14a60:	020b5313          	srli	t1,s6,0x20
   14a64:	00eb7733          	and	a4,s6,a4
   14a68:	02d703b3          	mul	t2,a4,a3
   14a6c:	017a8eb3          	add	t4,s5,s7
   14a70:	016408b3          	add	a7,s0,s6
   14a74:	017ebf33          	sltu	t5,t4,s7
   14a78:	0168bfb3          	sltu	t6,a7,s6
   14a7c:	8bfa                	mv	s7,t5
   14a7e:	8b7e                	mv	s6,t6
   14a80:	02e48733          	mul	a4,s1,a4
   14a84:	0203d593          	srli	a1,t2,0x20
   14a88:	02d306b3          	mul	a3,t1,a3
   14a8c:	96ba                	add	a3,a3,a4
   14a8e:	95b6                	add	a1,a1,a3
   14a90:	026484b3          	mul	s1,s1,t1
   14a94:	00e5f563          	bgeu	a1,a4,14a9e <__multf3+0x1e2>
   14a98:	4705                	li	a4,1
   14a9a:	1702                	slli	a4,a4,0x20
   14a9c:	94ba                	add	s1,s1,a4
   14a9e:	577d                	li	a4,-1
   14aa0:	9301                	srli	a4,a4,0x20
   14aa2:	00eef6b3          	and	a3,t4,a4
   14aa6:	00e8f333          	and	t1,a7,a4
   14aaa:	020ed913          	srli	s2,t4,0x20
   14aae:	0208d293          	srli	t0,a7,0x20
   14ab2:	02d30c33          	mul	s8,t1,a3
   14ab6:	00e5fe33          	and	t3,a1,a4
   14aba:	1e02                	slli	t3,t3,0x20
   14abc:	00e3f733          	and	a4,t2,a4
   14ac0:	9e3a                	add	t3,t3,a4
   14ac2:	9181                	srli	a1,a1,0x20
   14ac4:	95a6                	add	a1,a1,s1
   14ac6:	02690333          	mul	t1,s2,t1
   14aca:	020c5713          	srli	a4,s8,0x20
   14ace:	02d286b3          	mul	a3,t0,a3
   14ad2:	969a                	add	a3,a3,t1
   14ad4:	9736                	add	a4,a4,a3
   14ad6:	02590933          	mul	s2,s2,t0
   14ada:	00677563          	bgeu	a4,t1,14ae4 <__multf3+0x228>
   14ade:	4685                	li	a3,1
   14ae0:	1682                	slli	a3,a3,0x20
   14ae2:	9936                	add	s2,s2,a3
   14ae4:	56fd                	li	a3,-1
   14ae6:	9281                	srli	a3,a3,0x20
   14ae8:	020ad493          	srli	s1,s5,0x20
   14aec:	02045c93          	srli	s9,s0,0x20
   14af0:	00dafab3          	and	s5,s5,a3
   14af4:	8c75                	and	s0,s0,a3
   14af6:	028a83b3          	mul	t2,s5,s0
   14afa:	00d772b3          	and	t0,a4,a3
   14afe:	1282                	slli	t0,t0,0x20
   14b00:	00dc7c33          	and	s8,s8,a3
   14b04:	9301                	srli	a4,a4,0x20
   14b06:	92e2                	add	t0,t0,s8
   14b08:	02848433          	mul	s0,s1,s0
   14b0c:	0203d313          	srli	t1,t2,0x20
   14b10:	035c8ab3          	mul	s5,s9,s5
   14b14:	9aa2                	add	s5,s5,s0
   14b16:	9356                	add	t1,t1,s5
   14b18:	039484b3          	mul	s1,s1,s9
   14b1c:	00837563          	bgeu	t1,s0,14b26 <__multf3+0x26a>
   14b20:	4685                	li	a3,1
   14b22:	1682                	slli	a3,a3,0x20
   14b24:	94b6                	add	s1,s1,a3
   14b26:	92ae                	add	t0,t0,a1
   14b28:	00b2b6b3          	sltu	a3,t0,a1
   14b2c:	9736                	add	a4,a4,a3
   14b2e:	41600b33          	neg	s6,s6
   14b32:	01270433          	add	s0,a4,s2
   14b36:	01db7b33          	and	s6,s6,t4
   14b3a:	41700bb3          	neg	s7,s7
   14b3e:	5efd                	li	t4,-1
   14b40:	9b22                	add	s6,s6,s0
   14b42:	020ede93          	srli	t4,t4,0x20
   14b46:	01ff7f33          	and	t5,t5,t6
   14b4a:	011bfbb3          	and	s7,s7,a7
   14b4e:	00d436b3          	sltu	a3,s0,a3
   14b52:	9bda                	add	s7,s7,s6
   14b54:	01d37733          	and	a4,t1,t4
   14b58:	96fa                	add	a3,a3,t5
   14b5a:	41c28fb3          	sub	t6,t0,t3
   14b5e:	008b3f33          	sltu	t5,s6,s0
   14b62:	01d3f3b3          	and	t2,t2,t4
   14b66:	40bb88b3          	sub	a7,s7,a1
   14b6a:	96fa                	add	a3,a3,t5
   14b6c:	02035313          	srli	t1,t1,0x20
   14b70:	1702                	slli	a4,a4,0x20
   14b72:	016bbeb3          	sltu	t4,s7,s6
   14b76:	01f2bf33          	sltu	t5,t0,t6
   14b7a:	971e                	add	a4,a4,t2
   14b7c:	9326                	add	t1,t1,s1
   14b7e:	011bb3b3          	sltu	t2,s7,a7
   14b82:	96f6                	add	a3,a3,t4
   14b84:	41e888b3          	sub	a7,a7,t5
   14b88:	01f2f463          	bgeu	t0,t6,14b90 <__multf3+0x2d4>
   14b8c:	3b758163          	beq	a1,s7,14f2e <__multf3+0x672>
   14b90:	40ef8f33          	sub	t5,t6,a4
   14b94:	406885b3          	sub	a1,a7,t1
   14b98:	01efbeb3          	sltu	t4,t6,t5
   14b9c:	969a                	add	a3,a3,t1
   14b9e:	00b8b8b3          	sltu	a7,a7,a1
   14ba2:	41d70333          	sub	t1,a4,t4
   14ba6:	01eff663          	bgeu	t6,t5,14bb2 <__multf3+0x2f6>
   14baa:	0015be93          	seqz	t4,a1
   14bae:	011ee8b3          	or	a7,t4,a7
   14bb2:	959a                	add	a1,a1,t1
   14bb4:	00e5b433          	sltu	s0,a1,a4
   14bb8:	9436                	add	s0,s0,a3
   14bba:	40740433          	sub	s0,s0,t2
   14bbe:	41140433          	sub	s0,s0,a7
   14bc2:	00df1b13          	slli	s6,t5,0xd
   14bc6:	0436                	slli	s0,s0,0xd
   14bc8:	01cb6b33          	or	s6,s6,t3
   14bcc:	033f5713          	srli	a4,t5,0x33
   14bd0:	03445693          	srli	a3,s0,0x34
   14bd4:	01603b33          	snez	s6,s6
   14bd8:	0335d893          	srli	a7,a1,0x33
   14bdc:	00eb6b33          	or	s6,s6,a4
   14be0:	05b6                	slli	a1,a1,0xd
   14be2:	0016f713          	andi	a4,a3,1
   14be6:	01146433          	or	s0,s0,a7
   14bea:	00bb6b33          	or	s6,s6,a1
   14bee:	cb79                	beqz	a4,14cc4 <__multf3+0x408>
   14bf0:	001b5713          	srli	a4,s6,0x1
   14bf4:	001b7b13          	andi	s6,s6,1
   14bf8:	03f41693          	slli	a3,s0,0x3f
   14bfc:	01676733          	or	a4,a4,s6
   14c00:	00d76b33          	or	s6,a4,a3
   14c04:	8005                	srli	s0,s0,0x1
   14c06:	8542                	mv	a0,a6
   14c08:	a875                	j	14cc4 <__multf3+0x408>
   14c0a:	66a1                	lui	a3,0x8
   14c0c:	87b2                	mv	a5,a2
   14c0e:	16fd                	addi	a3,a3,-1
   14c10:	4401                	li	s0,0
   14c12:	4501                	li	a0,0
   14c14:	bb6d                	j	149ce <__multf3+0x112>
   14c16:	00aaebb3          	or	s7,s5,a0
   14c1a:	100b9363          	bnez	s7,14d20 <__multf3+0x464>
   14c1e:	4a81                	li	s5,0
   14c20:	44a1                	li	s1,8
   14c22:	8dc2                	mv	s11,a6
   14c24:	4d09                	li	s10,2
   14c26:	4981                	li	s3,0
   14c28:	b309                	j	1492a <__multf3+0x6e>
   14c2a:	008ce7b3          	or	a5,s9,s0
   14c2e:	10078b63          	beqz	a5,14d44 <__multf3+0x488>
   14c32:	22040363          	beqz	s0,14e58 <__multf3+0x59c>
   14c36:	8522                	mv	a0,s0
   14c38:	064010ef          	jal	ra,15c9c <__clzdi2>
   14c3c:	0005071b          	sext.w	a4,a0
   14c40:	ff15079b          	addiw	a5,a0,-15
   14c44:	03d00693          	li	a3,61
   14c48:	00378b1b          	addiw	s6,a5,3
   14c4c:	40f687bb          	subw	a5,a3,a5
   14c50:	01641433          	sll	s0,s0,s6
   14c54:	00fcd7b3          	srl	a5,s9,a5
   14c58:	8c5d                	or	s0,s0,a5
   14c5a:	016c9b33          	sll	s6,s9,s6
   14c5e:	7571                	lui	a0,0xffffc
   14c60:	0545                	addi	a0,a0,17
   14c62:	8d19                	sub	a0,a0,a4
   14c64:	956e                	add	a0,a0,s11
   14c66:	012c47b3          	xor	a5,s8,s2
   14c6a:	4729                	li	a4,10
   14c6c:	4581                	li	a1,0
   14c6e:	863e                	mv	a2,a5
   14c70:	00150813          	addi	a6,a0,1 # ffffffffffffc001 <__BSS_END__+0xfffffffffffe3449>
   14c74:	d09743e3          	blt	a4,s1,1497a <__multf3+0xbe>
   14c78:	bb1d                	j	149ae <__multf3+0xf2>
   14c7a:	00aaebb3          	or	s7,s5,a0
   14c7e:	0a0b8d63          	beqz	s7,14d38 <__multf3+0x47c>
   14c82:	1a0a8963          	beqz	s5,14e34 <__multf3+0x578>
   14c86:	8556                	mv	a0,s5
   14c88:	014010ef          	jal	ra,15c9c <__clzdi2>
   14c8c:	0005071b          	sext.w	a4,a0
   14c90:	ff15079b          	addiw	a5,a0,-15
   14c94:	03d00693          	li	a3,61
   14c98:	00378b9b          	addiw	s7,a5,3
   14c9c:	40f687bb          	subw	a5,a3,a5
   14ca0:	017a9ab3          	sll	s5,s5,s7
   14ca4:	00f457b3          	srl	a5,s0,a5
   14ca8:	0157eab3          	or	s5,a5,s5
   14cac:	01741bb3          	sll	s7,s0,s7
   14cb0:	7871                	lui	a6,0xffffc
   14cb2:	0845                	addi	a6,a6,17
   14cb4:	40e80db3          	sub	s11,a6,a4
   14cb8:	4481                	li	s1,0
   14cba:	4d01                	li	s10,0
   14cbc:	4981                	li	s3,0
   14cbe:	b1b5                	j	1492a <__multf3+0x6e>
   14cc0:	87b2                	mv	a5,a2
   14cc2:	8542                	mv	a0,a6
   14cc4:	6711                	lui	a4,0x4
   14cc6:	177d                	addi	a4,a4,-1
   14cc8:	972a                	add	a4,a4,a0
   14cca:	0ae05563          	blez	a4,14d74 <__multf3+0x4b8>
   14cce:	007b7693          	andi	a3,s6,7
   14cd2:	ca99                	beqz	a3,14ce8 <__multf3+0x42c>
   14cd4:	4689                	li	a3,2
   14cd6:	0019e993          	ori	s3,s3,1
   14cda:	2ada0263          	beq	s4,a3,14f7e <__multf3+0x6c2>
   14cde:	468d                	li	a3,3
   14ce0:	22da0e63          	beq	s4,a3,14f1c <__multf3+0x660>
   14ce4:	220a0063          	beqz	s4,14f04 <__multf3+0x648>
   14ce8:	03445693          	srli	a3,s0,0x34
   14cec:	8a85                	andi	a3,a3,1
   14cee:	c699                	beqz	a3,14cfc <__multf3+0x440>
   14cf0:	577d                	li	a4,-1
   14cf2:	1752                	slli	a4,a4,0x34
   14cf4:	177d                	addi	a4,a4,-1
   14cf6:	8c79                	and	s0,s0,a4
   14cf8:	6711                	lui	a4,0x4
   14cfa:	972a                	add	a4,a4,a0
   14cfc:	66a1                	lui	a3,0x8
   14cfe:	ffe68593          	addi	a1,a3,-2 # 7ffe <exit-0x8122>
   14d02:	1ce5c063          	blt	a1,a4,14ec2 <__multf3+0x606>
   14d06:	16fd                	addi	a3,a3,-1
   14d08:	8ef9                	and	a3,a3,a4
   14d0a:	03d41513          	slli	a0,s0,0x3d
   14d0e:	003b5b13          	srli	s6,s6,0x3
   14d12:	0436                	slli	s0,s0,0xd
   14d14:	16c2                	slli	a3,a3,0x30
   14d16:	01656533          	or	a0,a0,s6
   14d1a:	8041                	srli	s0,s0,0x10
   14d1c:	92c1                	srli	a3,a3,0x30
   14d1e:	b945                	j	149ce <__multf3+0x112>
   14d20:	02fad993          	srli	s3,s5,0x2f
   14d24:	0019c993          	xori	s3,s3,1
   14d28:	0019f993          	andi	s3,s3,1
   14d2c:	0992                	slli	s3,s3,0x4
   14d2e:	8baa                	mv	s7,a0
   14d30:	44b1                	li	s1,12
   14d32:	8dc2                	mv	s11,a6
   14d34:	4d0d                	li	s10,3
   14d36:	bed5                	j	1492a <__multf3+0x6e>
   14d38:	4a81                	li	s5,0
   14d3a:	4491                	li	s1,4
   14d3c:	4d81                	li	s11,0
   14d3e:	4d05                	li	s10,1
   14d40:	4981                	li	s3,0
   14d42:	b6e5                	j	1492a <__multf3+0x6e>
   14d44:	856e                	mv	a0,s11
   14d46:	012c47b3          	xor	a5,s8,s2
   14d4a:	0014e493          	ori	s1,s1,1
   14d4e:	4729                	li	a4,10
   14d50:	4401                	li	s0,0
   14d52:	4b01                	li	s6,0
   14d54:	4585                	li	a1,1
   14d56:	863e                	mv	a2,a5
   14d58:	00150813          	addi	a6,a0,1
   14d5c:	c0974fe3          	blt	a4,s1,1497a <__multf3+0xbe>
   14d60:	b1b9                	j	149ae <__multf3+0xf2>
   14d62:	4589                	li	a1,2
   14d64:	47bd                	li	a5,15
   14d66:	c0f49ae3          	bne	s1,a5,1497a <__multf3+0xbe>
   14d6a:	4405                	li	s0,1
   14d6c:	4781                	li	a5,0
   14d6e:	143e                	slli	s0,s0,0x2f
   14d70:	4501                	li	a0,0
   14d72:	b9b1                	j	149ce <__multf3+0x112>
   14d74:	4685                	li	a3,1
   14d76:	40e685b3          	sub	a1,a3,a4
   14d7a:	10071363          	bnez	a4,14e80 <__multf3+0x5c4>
   14d7e:	007b7693          	andi	a3,s6,7
   14d82:	8722                	mv	a4,s0
   14d84:	c69d                	beqz	a3,14db2 <__multf3+0x4f6>
   14d86:	4689                	li	a3,2
   14d88:	0019e993          	ori	s3,s3,1
   14d8c:	24da0063          	beq	s4,a3,14fcc <__multf3+0x710>
   14d90:	468d                	li	a3,3
   14d92:	22da0363          	beq	s4,a3,14fb8 <__multf3+0x6fc>
   14d96:	000a1e63          	bnez	s4,14db2 <__multf3+0x4f6>
   14d9a:	00fb7693          	andi	a3,s6,15
   14d9e:	4511                	li	a0,4
   14da0:	00a68963          	beq	a3,a0,14db2 <__multf3+0x4f6>
   14da4:	ffcb3713          	sltiu	a4,s6,-4
   14da8:	00174713          	xori	a4,a4,1
   14dac:	1702                	slli	a4,a4,0x20
   14dae:	9301                	srli	a4,a4,0x20
   14db0:	9722                	add	a4,a4,s0
   14db2:	9351                	srli	a4,a4,0x34
   14db4:	00174713          	xori	a4,a4,1
   14db8:	8b05                	andi	a4,a4,1
   14dba:	0005869b          	sext.w	a3,a1
   14dbe:	04000593          	li	a1,64
   14dc2:	9d95                	subw	a1,a1,a3
   14dc4:	00b41533          	sll	a0,s0,a1
   14dc8:	00db5833          	srl	a6,s6,a3
   14dcc:	00bb15b3          	sll	a1,s6,a1
   14dd0:	00b035b3          	snez	a1,a1
   14dd4:	01056533          	or	a0,a0,a6
   14dd8:	8d4d                	or	a0,a0,a1
   14dda:	00757593          	andi	a1,a0,7
   14dde:	00d456b3          	srl	a3,s0,a3
   14de2:	c595                	beqz	a1,14e0e <__multf3+0x552>
   14de4:	4589                	li	a1,2
   14de6:	0019e993          	ori	s3,s3,1
   14dea:	1eba0d63          	beq	s4,a1,14fe4 <__multf3+0x728>
   14dee:	458d                	li	a1,3
   14df0:	1eba0163          	beq	s4,a1,14fd2 <__multf3+0x716>
   14df4:	000a1d63          	bnez	s4,14e0e <__multf3+0x552>
   14df8:	00f57613          	andi	a2,a0,15
   14dfc:	4591                	li	a1,4
   14dfe:	00b60863          	beq	a2,a1,14e0e <__multf3+0x552>
   14e02:	00450613          	addi	a2,a0,4
   14e06:	00a63533          	sltu	a0,a2,a0
   14e0a:	96aa                	add	a3,a3,a0
   14e0c:	8532                	mv	a0,a2
   14e0e:	4805                	li	a6,1
   14e10:	03381613          	slli	a2,a6,0x33
   14e14:	8e75                	and	a2,a2,a3
   14e16:	18060863          	beqz	a2,14fa6 <__multf3+0x6ea>
   14e1a:	0019e993          	ori	s3,s3,1
   14e1e:	16071e63          	bnez	a4,14f9a <__multf3+0x6de>
   14e22:	03f79593          	slli	a1,a5,0x3f
   14e26:	1842                	slli	a6,a6,0x30
   14e28:	4501                	li	a0,0
   14e2a:	0105e5b3          	or	a1,a1,a6
   14e2e:	0019a073          	csrs	fflags,s3
   14e32:	b67d                	j	149e0 <__multf3+0x124>
   14e34:	669000ef          	jal	ra,15c9c <__clzdi2>
   14e38:	0405071b          	addiw	a4,a0,64
   14e3c:	ff170693          	addi	a3,a4,-15 # 3ff1 <exit-0xc12f>
   14e40:	03c00613          	li	a2,60
   14e44:	0006879b          	sext.w	a5,a3
   14e48:	e4d656e3          	bge	a2,a3,14c94 <__multf3+0x3d8>
   14e4c:	fc37879b          	addiw	a5,a5,-61
   14e50:	4b81                	li	s7,0
   14e52:	00f41ab3          	sll	s5,s0,a5
   14e56:	bda9                	j	14cb0 <__multf3+0x3f4>
   14e58:	8566                	mv	a0,s9
   14e5a:	643000ef          	jal	ra,15c9c <__clzdi2>
   14e5e:	0405071b          	addiw	a4,a0,64
   14e62:	ff170693          	addi	a3,a4,-15
   14e66:	03c00613          	li	a2,60
   14e6a:	0006879b          	sext.w	a5,a3
   14e6e:	dcd65be3          	bge	a2,a3,14c44 <__multf3+0x388>
   14e72:	fc37879b          	addiw	a5,a5,-61
   14e76:	00fc97b3          	sll	a5,s9,a5
   14e7a:	843e                	mv	s0,a5
   14e7c:	4b01                	li	s6,0
   14e7e:	b3c5                	j	14c5e <__multf3+0x3a2>
   14e80:	07400713          	li	a4,116
   14e84:	0ab75e63          	bge	a4,a1,14f40 <__multf3+0x684>
   14e88:	008b6533          	or	a0,s6,s0
   14e8c:	cd09                	beqz	a0,14ea6 <__multf3+0x5ea>
   14e8e:	4709                	li	a4,2
   14e90:	0019e993          	ori	s3,s3,1
   14e94:	8532                	mv	a0,a2
   14e96:	00ea0863          	beq	s4,a4,14ea6 <__multf3+0x5ea>
   14e9a:	470d                	li	a4,3
   14e9c:	4501                	li	a0,0
   14e9e:	00ea1463          	bne	s4,a4,14ea6 <__multf3+0x5ea>
   14ea2:	40c68533          	sub	a0,a3,a2
   14ea6:	0029e993          	ori	s3,s3,2
   14eaa:	4701                	li	a4,0
   14eac:	4401                	li	s0,0
   14eae:	01041593          	slli	a1,s0,0x10
   14eb2:	1742                	slli	a4,a4,0x30
   14eb4:	81c1                	srli	a1,a1,0x10
   14eb6:	17fe                	slli	a5,a5,0x3f
   14eb8:	8dd9                	or	a1,a1,a4
   14eba:	8ddd                	or	a1,a1,a5
   14ebc:	0019a073          	csrs	fflags,s3
   14ec0:	b605                	j	149e0 <__multf3+0x124>
   14ec2:	4709                	li	a4,2
   14ec4:	02ea0663          	beq	s4,a4,14ef0 <__multf3+0x634>
   14ec8:	470d                	li	a4,3
   14eca:	02ea0b63          	beq	s4,a4,14f00 <__multf3+0x644>
   14ece:	020a0263          	beqz	s4,14ef2 <__multf3+0x636>
   14ed2:	547d                	li	s0,-1
   14ed4:	872e                	mv	a4,a1
   14ed6:	8041                	srli	s0,s0,0x10
   14ed8:	557d                	li	a0,-1
   14eda:	0059e993          	ori	s3,s3,5
   14ede:	bfc1                	j	14eae <__multf3+0x5f2>
   14ee0:	0ffff5b7          	lui	a1,0xffff
   14ee4:	4501                	li	a0,0
   14ee6:	158e                	slli	a1,a1,0x23
   14ee8:	49c1                	li	s3,16
   14eea:	0019a073          	csrs	fflags,s3
   14eee:	bccd                	j	149e0 <__multf3+0x124>
   14ef0:	d26d                	beqz	a2,14ed2 <__multf3+0x616>
   14ef2:	fff68713          	addi	a4,a3,-1
   14ef6:	4401                	li	s0,0
   14ef8:	4501                	li	a0,0
   14efa:	0059e993          	ori	s3,s3,5
   14efe:	bf45                	j	14eae <__multf3+0x5f2>
   14f00:	fa69                	bnez	a2,14ed2 <__multf3+0x616>
   14f02:	bfc5                	j	14ef2 <__multf3+0x636>
   14f04:	00fb7693          	andi	a3,s6,15
   14f08:	4591                	li	a1,4
   14f0a:	dcb68fe3          	beq	a3,a1,14ce8 <__multf3+0x42c>
   14f0e:	004b0693          	addi	a3,s6,4
   14f12:	0166bb33          	sltu	s6,a3,s6
   14f16:	945a                	add	s0,s0,s6
   14f18:	8b36                	mv	s6,a3
   14f1a:	b3f9                	j	14ce8 <__multf3+0x42c>
   14f1c:	dc0616e3          	bnez	a2,14ce8 <__multf3+0x42c>
   14f20:	008b0693          	addi	a3,s6,8
   14f24:	0166bb33          	sltu	s6,a3,s6
   14f28:	945a                	add	s0,s0,s6
   14f2a:	8b36                	mv	s6,a3
   14f2c:	bb75                	j	14ce8 <__multf3+0x42c>
   14f2e:	4385                	li	t2,1
   14f30:	b185                	j	14b90 <__multf3+0x2d4>
   14f32:	66a1                	lui	a3,0x8
   14f34:	4405                	li	s0,1
   14f36:	4781                	li	a5,0
   14f38:	16fd                	addi	a3,a3,-1
   14f3a:	143e                	slli	s0,s0,0x2f
   14f3c:	4501                	li	a0,0
   14f3e:	bc41                	j	149ce <__multf3+0x112>
   14f40:	03f00713          	li	a4,63
   14f44:	0005869b          	sext.w	a3,a1
   14f48:	0ab75163          	bge	a4,a1,14fea <__multf3+0x72e>
   14f4c:	fc06871b          	addiw	a4,a3,-64
   14f50:	04000513          	li	a0,64
   14f54:	00e45733          	srl	a4,s0,a4
   14f58:	00a58a63          	beq	a1,a0,14f6c <__multf3+0x6b0>
   14f5c:	08000593          	li	a1,128
   14f60:	40d586bb          	subw	a3,a1,a3
   14f64:	00d416b3          	sll	a3,s0,a3
   14f68:	00db6b33          	or	s6,s6,a3
   14f6c:	01603533          	snez	a0,s6
   14f70:	8d59                	or	a0,a0,a4
   14f72:	00757713          	andi	a4,a0,7
   14f76:	c719                	beqz	a4,14f84 <__multf3+0x6c8>
   14f78:	4705                	li	a4,1
   14f7a:	4681                	li	a3,0
   14f7c:	b5a5                	j	14de4 <__multf3+0x528>
   14f7e:	d60605e3          	beqz	a2,14ce8 <__multf3+0x42c>
   14f82:	bf79                	j	14f20 <__multf3+0x664>
   14f84:	810d                	srli	a0,a0,0x3
   14f86:	4401                	li	s0,0
   14f88:	0019f713          	andi	a4,s3,1
   14f8c:	4681                	li	a3,0
   14f8e:	a40700e3          	beqz	a4,149ce <__multf3+0x112>
   14f92:	4701                	li	a4,0
   14f94:	0029e993          	ori	s3,s3,2
   14f98:	bf19                	j	14eae <__multf3+0x5f2>
   14f9a:	4705                	li	a4,1
   14f9c:	4401                	li	s0,0
   14f9e:	4501                	li	a0,0
   14fa0:	0029e993          	ori	s3,s3,2
   14fa4:	b729                	j	14eae <__multf3+0x5f2>
   14fa6:	00d69413          	slli	s0,a3,0xd
   14faa:	810d                	srli	a0,a0,0x3
   14fac:	16f6                	slli	a3,a3,0x3d
   14fae:	8041                	srli	s0,s0,0x10
   14fb0:	8d55                	or	a0,a0,a3
   14fb2:	fb79                	bnez	a4,14f88 <__multf3+0x6cc>
   14fb4:	4681                	li	a3,0
   14fb6:	bc21                	j	149ce <__multf3+0x112>
   14fb8:	de061de3          	bnez	a2,14db2 <__multf3+0x4f6>
   14fbc:	ff8b3713          	sltiu	a4,s6,-8
   14fc0:	00174713          	xori	a4,a4,1
   14fc4:	1702                	slli	a4,a4,0x20
   14fc6:	9301                	srli	a4,a4,0x20
   14fc8:	9722                	add	a4,a4,s0
   14fca:	b3e5                	j	14db2 <__multf3+0x4f6>
   14fcc:	de0603e3          	beqz	a2,14db2 <__multf3+0x4f6>
   14fd0:	b7f5                	j	14fbc <__multf3+0x700>
   14fd2:	e2061ee3          	bnez	a2,14e0e <__multf3+0x552>
   14fd6:	00850613          	addi	a2,a0,8
   14fda:	00a63533          	sltu	a0,a2,a0
   14fde:	96aa                	add	a3,a3,a0
   14fe0:	8532                	mv	a0,a2
   14fe2:	b535                	j	14e0e <__multf3+0x552>
   14fe4:	e20605e3          	beqz	a2,14e0e <__multf3+0x552>
   14fe8:	b7fd                	j	14fd6 <__multf3+0x71a>
   14fea:	4705                	li	a4,1
   14fec:	bbc9                	j	14dbe <__multf3+0x502>

0000000000014fee <__subtf3>:
   14fee:	7179                	addi	sp,sp,-48
   14ff0:	f406                	sd	ra,40(sp)
   14ff2:	f022                	sd	s0,32(sp)
   14ff4:	ec26                	sd	s1,24(sp)
   14ff6:	e84a                	sd	s2,16(sp)
   14ff8:	e44e                	sd	s3,8(sp)
   14ffa:	e052                	sd	s4,0(sp)
   14ffc:	002029f3          	frrm	s3
   15000:	5efd                	li	t4,-1
   15002:	010ed813          	srli	a6,t4,0x10
   15006:	68a1                	lui	a7,0x8
   15008:	0105f7b3          	and	a5,a1,a6
   1500c:	18fd                	addi	a7,a7,-1
   1500e:	0306d713          	srli	a4,a3,0x30
   15012:	0106f833          	and	a6,a3,a6
   15016:	0305d413          	srli	s0,a1,0x30
   1501a:	03d55e13          	srli	t3,a0,0x3d
   1501e:	03d65313          	srli	t1,a2,0x3d
   15022:	078e                	slli	a5,a5,0x3
   15024:	080e                	slli	a6,a6,0x3
   15026:	01177733          	and	a4,a4,a7
   1502a:	03f5d913          	srli	s2,a1,0x3f
   1502e:	2981                	sext.w	s3,s3
   15030:	00fe65b3          	or	a1,t3,a5
   15034:	01147433          	and	s0,s0,a7
   15038:	01036e33          	or	t3,t1,a6
   1503c:	00351f13          	slli	t5,a0,0x3
   15040:	92fd                	srli	a3,a3,0x3f
   15042:	00361313          	slli	t1,a2,0x3
   15046:	1d170b63          	beq	a4,a7,1521c <__subtf3+0x22e>
   1504a:	0016c693          	xori	a3,a3,1
   1504e:	16d90f63          	beq	s2,a3,151cc <__subtf3+0x1de>
   15052:	40e4083b          	subw	a6,s0,a4
   15056:	1d005c63          	blez	a6,1522e <__subtf3+0x240>
   1505a:	22070763          	beqz	a4,15288 <__subtf3+0x29a>
   1505e:	67a1                	lui	a5,0x8
   15060:	17fd                	addi	a5,a5,-1
   15062:	22f40e63          	beq	s0,a5,1529e <__subtf3+0x2b0>
   15066:	4785                	li	a5,1
   15068:	17ce                	slli	a5,a5,0x33
   1506a:	00fe6e33          	or	t3,t3,a5
   1506e:	07400793          	li	a5,116
   15072:	4107c663          	blt	a5,a6,1547e <__subtf3+0x490>
   15076:	03f00793          	li	a5,63
   1507a:	5907c763          	blt	a5,a6,15608 <__subtf3+0x61a>
   1507e:	04000793          	li	a5,64
   15082:	410787bb          	subw	a5,a5,a6
   15086:	00fe14b3          	sll	s1,t3,a5
   1508a:	01035733          	srl	a4,t1,a6
   1508e:	00f317b3          	sll	a5,t1,a5
   15092:	8cd9                	or	s1,s1,a4
   15094:	00f037b3          	snez	a5,a5
   15098:	010e5333          	srl	t1,t3,a6
   1509c:	8cdd                	or	s1,s1,a5
   1509e:	406585b3          	sub	a1,a1,t1
   150a2:	409f04b3          	sub	s1,t5,s1
   150a6:	009f3f33          	sltu	t5,t5,s1
   150aa:	41e585b3          	sub	a1,a1,t5
   150ae:	0335d793          	srli	a5,a1,0x33
   150b2:	8b85                	andi	a5,a5,1
   150b4:	32078363          	beqz	a5,153da <__subtf3+0x3ec>
   150b8:	00d59a13          	slli	s4,a1,0xd
   150bc:	00da5a13          	srli	s4,s4,0xd
   150c0:	340a0b63          	beqz	s4,15416 <__subtf3+0x428>
   150c4:	8552                	mv	a0,s4
   150c6:	3d7000ef          	jal	ra,15c9c <__clzdi2>
   150ca:	3551                	addiw	a0,a0,-12
   150cc:	04000593          	li	a1,64
   150d0:	9d89                	subw	a1,a1,a0
   150d2:	00aa1a33          	sll	s4,s4,a0
   150d6:	00b4d5b3          	srl	a1,s1,a1
   150da:	0145e5b3          	or	a1,a1,s4
   150de:	00a49a33          	sll	s4,s1,a0
   150e2:	2e854663          	blt	a0,s0,153ce <__subtf3+0x3e0>
   150e6:	9d01                	subw	a0,a0,s0
   150e8:	0015071b          	addiw	a4,a0,1
   150ec:	03f00793          	li	a5,63
   150f0:	86ba                	mv	a3,a4
   150f2:	4ee7c563          	blt	a5,a4,155dc <__subtf3+0x5ee>
   150f6:	04000793          	li	a5,64
   150fa:	9f99                	subw	a5,a5,a4
   150fc:	00f594b3          	sll	s1,a1,a5
   15100:	00ea56b3          	srl	a3,s4,a4
   15104:	00fa17b3          	sll	a5,s4,a5
   15108:	8cd5                	or	s1,s1,a3
   1510a:	00f037b3          	snez	a5,a5
   1510e:	8cdd                	or	s1,s1,a5
   15110:	00e5d5b3          	srl	a1,a1,a4
   15114:	00b4e7b3          	or	a5,s1,a1
   15118:	26078063          	beqz	a5,15378 <__subtf3+0x38a>
   1511c:	0074f793          	andi	a5,s1,7
   15120:	00149613          	slli	a2,s1,0x1
   15124:	00159693          	slli	a3,a1,0x1
   15128:	03f4d713          	srli	a4,s1,0x3f
   1512c:	00767513          	andi	a0,a2,7
   15130:	96ba                	add	a3,a3,a4
   15132:	4801                	li	a6,0
   15134:	c911                	beqz	a0,15148 <__subtf3+0x15a>
   15136:	4709                	li	a4,2
   15138:	66e98d63          	beq	s3,a4,157b2 <__subtf3+0x7c4>
   1513c:	470d                	li	a4,3
   1513e:	4805                	li	a6,1
   15140:	6ae98163          	beq	s3,a4,157e2 <__subtf3+0x7f4>
   15144:	68098263          	beqz	s3,157c8 <__subtf3+0x7da>
   15148:	4705                	li	a4,1
   1514a:	03471613          	slli	a2,a4,0x34
   1514e:	8ef1                	and	a3,a3,a2
   15150:	0016b613          	seqz	a2,a3
   15154:	4401                	li	s0,0
   15156:	6a078963          	beqz	a5,15808 <__subtf3+0x81a>
   1515a:	4789                	li	a5,2
   1515c:	2ef98d63          	beq	s3,a5,15456 <__subtf3+0x468>
   15160:	478d                	li	a5,3
   15162:	2ef98f63          	beq	s3,a5,15460 <__subtf3+0x472>
   15166:	2c098663          	beqz	s3,15432 <__subtf3+0x444>
   1516a:	4785                	li	a5,1
   1516c:	17ce                	slli	a5,a5,0x33
   1516e:	8fed                	and	a5,a5,a1
   15170:	4805                	li	a6,1
   15172:	c219                	beqz	a2,15178 <__subtf3+0x18a>
   15174:	00286813          	ori	a6,a6,2
   15178:	24078063          	beqz	a5,153b8 <__subtf3+0x3ca>
   1517c:	6721                	lui	a4,0x8
   1517e:	0405                	addi	s0,s0,1
   15180:	177d                	addi	a4,a4,-1
   15182:	26e40a63          	beq	s0,a4,153f6 <__subtf3+0x408>
   15186:	56fd                	li	a3,-1
   15188:	03369793          	slli	a5,a3,0x33
   1518c:	17fd                	addi	a5,a5,-1
   1518e:	8fed                	and	a5,a5,a1
   15190:	8c79                	and	s0,s0,a4
   15192:	03d79513          	slli	a0,a5,0x3d
   15196:	808d                	srli	s1,s1,0x3
   15198:	838d                	srli	a5,a5,0x3
   1519a:	82c1                	srli	a3,a3,0x10
   1519c:	1442                	slli	s0,s0,0x30
   1519e:	8d45                	or	a0,a0,s1
   151a0:	8ff5                	and	a5,a5,a3
   151a2:	9041                	srli	s0,s0,0x30
   151a4:	00197713          	andi	a4,s2,1
   151a8:	073e                	slli	a4,a4,0xf
   151aa:	01079593          	slli	a1,a5,0x10
   151ae:	008767b3          	or	a5,a4,s0
   151b2:	17c2                	slli	a5,a5,0x30
   151b4:	81c1                	srli	a1,a1,0x10
   151b6:	8ddd                	or	a1,a1,a5
   151b8:	2e081663          	bnez	a6,154a4 <__subtf3+0x4b6>
   151bc:	70a2                	ld	ra,40(sp)
   151be:	7402                	ld	s0,32(sp)
   151c0:	64e2                	ld	s1,24(sp)
   151c2:	6942                	ld	s2,16(sp)
   151c4:	69a2                	ld	s3,8(sp)
   151c6:	6a02                	ld	s4,0(sp)
   151c8:	6145                	addi	sp,sp,48
   151ca:	8082                	ret
   151cc:	40e4083b          	subw	a6,s0,a4
   151d0:	0f005b63          	blez	a6,152c6 <__subtf3+0x2d8>
   151d4:	1a070c63          	beqz	a4,1538c <__subtf3+0x39e>
   151d8:	65140263          	beq	s0,a7,1581c <__subtf3+0x82e>
   151dc:	4785                	li	a5,1
   151de:	17ce                	slli	a5,a5,0x33
   151e0:	00fe6e33          	or	t3,t3,a5
   151e4:	07400793          	li	a5,116
   151e8:	3b07c863          	blt	a5,a6,15598 <__subtf3+0x5aa>
   151ec:	03f00793          	li	a5,63
   151f0:	4b07dc63          	bge	a5,a6,156a8 <__subtf3+0x6ba>
   151f4:	fc08079b          	addiw	a5,a6,-64
   151f8:	04000713          	li	a4,64
   151fc:	00fe57b3          	srl	a5,t3,a5
   15200:	00e80a63          	beq	a6,a4,15214 <__subtf3+0x226>
   15204:	08000713          	li	a4,128
   15208:	4107073b          	subw	a4,a4,a6
   1520c:	00ee1733          	sll	a4,t3,a4
   15210:	00e36333          	or	t1,t1,a4
   15214:	006034b3          	snez	s1,t1
   15218:	8cdd                	or	s1,s1,a5
   1521a:	a659                	j	155a0 <__subtf3+0x5b2>
   1521c:	006e67b3          	or	a5,t3,t1
   15220:	cbd9                	beqz	a5,152b6 <__subtf3+0x2c8>
   15222:	08d90e63          	beq	s2,a3,152be <__subtf3+0x2d0>
   15226:	7861                	lui	a6,0xffff8
   15228:	2805                	addiw	a6,a6,1
   1522a:	0088083b          	addw	a6,a6,s0
   1522e:	0e080963          	beqz	a6,15320 <__subtf3+0x332>
   15232:	30041263          	bnez	s0,15536 <__subtf3+0x548>
   15236:	01e5e7b3          	or	a5,a1,t5
   1523a:	4c078663          	beqz	a5,15706 <__subtf3+0x718>
   1523e:	fff84813          	not	a6,a6
   15242:	64080763          	beqz	a6,15890 <__subtf3+0x8a2>
   15246:	67a1                	lui	a5,0x8
   15248:	17fd                	addi	a5,a5,-1
   1524a:	2ef71f63          	bne	a4,a5,15548 <__subtf3+0x55a>
   1524e:	006e6333          	or	t1,t3,t1
   15252:	64030a63          	beqz	t1,158a6 <__subtf3+0x8b8>
   15256:	032e5813          	srli	a6,t3,0x32
   1525a:	00184813          	xori	a6,a6,1
   1525e:	00361793          	slli	a5,a2,0x3
   15262:	838d                	srli	a5,a5,0x3
   15264:	00187813          	andi	a6,a6,1
   15268:	03de1513          	slli	a0,t3,0x3d
   1526c:	8d5d                	or	a0,a0,a5
   1526e:	0812                	slli	a6,a6,0x4
   15270:	003e5793          	srli	a5,t3,0x3
   15274:	8936                	mv	s2,a3
   15276:	8d5d                	or	a0,a0,a5
   15278:	c905                	beqz	a0,152a8 <__subtf3+0x2ba>
   1527a:	6421                	lui	s0,0x8
   1527c:	4785                	li	a5,1
   1527e:	4701                	li	a4,0
   15280:	147d                	addi	s0,s0,-1
   15282:	17be                	slli	a5,a5,0x2f
   15284:	4501                	li	a0,0
   15286:	b70d                	j	151a8 <__subtf3+0x1ba>
   15288:	006e6733          	or	a4,t3,t1
   1528c:	2e070963          	beqz	a4,1557e <__subtf3+0x590>
   15290:	387d                	addiw	a6,a6,-1
   15292:	4e080b63          	beqz	a6,15788 <__subtf3+0x79a>
   15296:	67a1                	lui	a5,0x8
   15298:	17fd                	addi	a5,a5,-1
   1529a:	dcf41ae3          	bne	s0,a5,1506e <__subtf3+0x80>
   1529e:	01e5ef33          	or	t5,a1,t5
   152a2:	3e0f1463          	bnez	t5,1568a <__subtf3+0x69c>
   152a6:	4801                	li	a6,0
   152a8:	6421                	lui	s0,0x8
   152aa:	00197713          	andi	a4,s2,1
   152ae:	147d                	addi	s0,s0,-1
   152b0:	4781                	li	a5,0
   152b2:	4501                	li	a0,0
   152b4:	bdd5                	j	151a8 <__subtf3+0x1ba>
   152b6:	0016c693          	xori	a3,a3,1
   152ba:	d8d91ce3          	bne	s2,a3,15052 <__subtf3+0x64>
   152be:	7861                	lui	a6,0xffff8
   152c0:	2805                	addiw	a6,a6,1
   152c2:	0088083b          	addw	a6,a6,s0
   152c6:	1e080963          	beqz	a6,154b8 <__subtf3+0x4ca>
   152ca:	38040063          	beqz	s0,1564a <__subtf3+0x65c>
   152ce:	67a1                	lui	a5,0x8
   152d0:	17fd                	addi	a5,a5,-1
   152d2:	38f70863          	beq	a4,a5,15662 <__subtf3+0x674>
   152d6:	4785                	li	a5,1
   152d8:	17ce                	slli	a5,a5,0x33
   152da:	4100083b          	negw	a6,a6
   152de:	8ddd                	or	a1,a1,a5
   152e0:	07400793          	li	a5,116
   152e4:	5707c263          	blt	a5,a6,15848 <__subtf3+0x85a>
   152e8:	03f00793          	li	a5,63
   152ec:	5d07cf63          	blt	a5,a6,158ca <__subtf3+0x8dc>
   152f0:	04000793          	li	a5,64
   152f4:	410787bb          	subw	a5,a5,a6
   152f8:	00f594b3          	sll	s1,a1,a5
   152fc:	010f56b3          	srl	a3,t5,a6
   15300:	00ff17b3          	sll	a5,t5,a5
   15304:	8cd5                	or	s1,s1,a3
   15306:	00f037b3          	snez	a5,a5
   1530a:	0105d833          	srl	a6,a1,a6
   1530e:	8cdd                	or	s1,s1,a5
   15310:	9e42                	add	t3,t3,a6
   15312:	949a                	add	s1,s1,t1
   15314:	0064b333          	sltu	t1,s1,t1
   15318:	01c305b3          	add	a1,t1,t3
   1531c:	843a                	mv	s0,a4
   1531e:	a469                	j	155a8 <__subtf3+0x5ba>
   15320:	68a1                	lui	a7,0x8
   15322:	00140793          	addi	a5,s0,1 # 8001 <exit-0x811f>
   15326:	ffe88e93          	addi	t4,a7,-2 # 7ffe <exit-0x8122>
   1532a:	01d7f7b3          	and	a5,a5,t4
   1532e:	1c079d63          	bnez	a5,15508 <__subtf3+0x51a>
   15332:	006e67b3          	or	a5,t3,t1
   15336:	01e5eeb3          	or	t4,a1,t5
   1533a:	14041763          	bnez	s0,15488 <__subtf3+0x49a>
   1533e:	440e8e63          	beqz	t4,1579a <__subtf3+0x7ac>
   15342:	46078263          	beqz	a5,157a6 <__subtf3+0x7b8>
   15346:	406f0633          	sub	a2,t5,t1
   1534a:	00cf37b3          	sltu	a5,t5,a2
   1534e:	41c58733          	sub	a4,a1,t3
   15352:	8f1d                	sub	a4,a4,a5
   15354:	03375793          	srli	a5,a4,0x33
   15358:	8b85                	andi	a5,a5,1
   1535a:	62078063          	beqz	a5,1597a <__subtf3+0x98c>
   1535e:	41e304b3          	sub	s1,t1,t5
   15362:	009337b3          	sltu	a5,t1,s1
   15366:	40be0e33          	sub	t3,t3,a1
   1536a:	40fe05b3          	sub	a1,t3,a5
   1536e:	00b4e7b3          	or	a5,s1,a1
   15372:	8936                	mv	s2,a3
   15374:	da0794e3          	bnez	a5,1511c <__subtf3+0x12e>
   15378:	4501                	li	a0,0
   1537a:	4401                	li	s0,0
   1537c:	4801                	li	a6,0
   1537e:	07c2                	slli	a5,a5,0x10
   15380:	1446                	slli	s0,s0,0x31
   15382:	83c1                	srli	a5,a5,0x10
   15384:	9045                	srli	s0,s0,0x31
   15386:	00197713          	andi	a4,s2,1
   1538a:	bd39                	j	151a8 <__subtf3+0x1ba>
   1538c:	006e6733          	or	a4,t3,t1
   15390:	40070d63          	beqz	a4,157aa <__subtf3+0x7bc>
   15394:	387d                	addiw	a6,a6,-1
   15396:	38080163          	beqz	a6,15718 <__subtf3+0x72a>
   1539a:	e51415e3          	bne	s0,a7,151e4 <__subtf3+0x1f6>
   1539e:	01e5e7b3          	or	a5,a1,t5
   153a2:	d391                	beqz	a5,152a6 <__subtf3+0x2b8>
   153a4:	0325d813          	srli	a6,a1,0x32
   153a8:	00184813          	xori	a6,a6,1
   153ac:	00187813          	andi	a6,a6,1
   153b0:	0812                	slli	a6,a6,0x4
   153b2:	6421                	lui	s0,0x8
   153b4:	84fa                	mv	s1,t5
   153b6:	147d                	addi	s0,s0,-1
   153b8:	6721                	lui	a4,0x8
   153ba:	03d59513          	slli	a0,a1,0x3d
   153be:	808d                	srli	s1,s1,0x3
   153c0:	177d                	addi	a4,a4,-1
   153c2:	8d45                	or	a0,a0,s1
   153c4:	0035d793          	srli	a5,a1,0x3
   153c8:	eae407e3          	beq	s0,a4,15276 <__subtf3+0x288>
   153cc:	bf4d                	j	1537e <__subtf3+0x390>
   153ce:	57fd                	li	a5,-1
   153d0:	17ce                	slli	a5,a5,0x33
   153d2:	17fd                	addi	a5,a5,-1
   153d4:	8c09                	sub	s0,s0,a0
   153d6:	8dfd                	and	a1,a1,a5
   153d8:	84d2                	mv	s1,s4
   153da:	00b4e7b3          	or	a5,s1,a1
   153de:	d2040de3          	beqz	s0,15118 <__subtf3+0x12a>
   153e2:	0074f793          	andi	a5,s1,7
   153e6:	4601                	li	a2,0
   153e8:	d60799e3          	bnez	a5,1515a <__subtf3+0x16c>
   153ec:	4785                	li	a5,1
   153ee:	17ce                	slli	a5,a5,0x33
   153f0:	8fed                	and	a5,a5,a1
   153f2:	4801                	li	a6,0
   153f4:	b351                	j	15178 <__subtf3+0x18a>
   153f6:	08098163          	beqz	s3,15478 <__subtf3+0x48a>
   153fa:	478d                	li	a5,3
   153fc:	06f98c63          	beq	s3,a5,15474 <__subtf3+0x486>
   15400:	4789                	li	a5,2
   15402:	32f98463          	beq	s3,a5,1572a <__subtf3+0x73c>
   15406:	557d                	li	a0,-1
   15408:	6421                	lui	s0,0x8
   1540a:	00586813          	ori	a6,a6,5
   1540e:	00355793          	srli	a5,a0,0x3
   15412:	1479                	addi	s0,s0,-2
   15414:	b7ad                	j	1537e <__subtf3+0x390>
   15416:	8526                	mv	a0,s1
   15418:	085000ef          	jal	ra,15c9c <__clzdi2>
   1541c:	ff45059b          	addiw	a1,a0,-12
   15420:	03f00793          	li	a5,63
   15424:	0345051b          	addiw	a0,a0,52
   15428:	00b495b3          	sll	a1,s1,a1
   1542c:	caa7cbe3          	blt	a5,a0,150e2 <__subtf3+0xf4>
   15430:	b971                	j	150cc <__subtf3+0xde>
   15432:	00f4f793          	andi	a5,s1,15
   15436:	4711                	li	a4,4
   15438:	d2e789e3          	beq	a5,a4,1516a <__subtf3+0x17c>
   1543c:	00448713          	addi	a4,s1,4
   15440:	009734b3          	sltu	s1,a4,s1
   15444:	4785                	li	a5,1
   15446:	95a6                	add	a1,a1,s1
   15448:	17ce                	slli	a5,a5,0x33
   1544a:	8fed                	and	a5,a5,a1
   1544c:	84ba                	mv	s1,a4
   1544e:	4805                	li	a6,1
   15450:	d20612e3          	bnez	a2,15174 <__subtf3+0x186>
   15454:	b315                	j	15178 <__subtf3+0x18a>
   15456:	d0090ae3          	beqz	s2,1516a <__subtf3+0x17c>
   1545a:	00848713          	addi	a4,s1,8
   1545e:	b7cd                	j	15440 <__subtf3+0x452>
   15460:	fe090de3          	beqz	s2,1545a <__subtf3+0x46c>
   15464:	4805                	li	a6,1
   15466:	4785                	li	a5,1
   15468:	17ce                	slli	a5,a5,0x33
   1546a:	8fed                	and	a5,a5,a1
   1546c:	4905                	li	s2,1
   1546e:	d00613e3          	bnez	a2,15174 <__subtf3+0x186>
   15472:	b319                	j	15178 <__subtf3+0x18a>
   15474:	f80919e3          	bnez	s2,15406 <__subtf3+0x418>
   15478:	00586813          	ori	a6,a6,5
   1547c:	b535                	j	152a8 <__subtf3+0x2ba>
   1547e:	006e64b3          	or	s1,t3,t1
   15482:	009034b3          	snez	s1,s1
   15486:	b931                	j	150a2 <__subtf3+0xb4>
   15488:	18fd                	addi	a7,a7,-1
   1548a:	2b140363          	beq	s0,a7,15730 <__subtf3+0x742>
   1548e:	2d170a63          	beq	a4,a7,15762 <__subtf3+0x774>
   15492:	2a0e9a63          	bnez	t4,15746 <__subtf3+0x758>
   15496:	2c079f63          	bnez	a5,15774 <__subtf3+0x786>
   1549a:	0ffff5b7          	lui	a1,0xffff
   1549e:	4501                	li	a0,0
   154a0:	158e                	slli	a1,a1,0x23
   154a2:	4841                	li	a6,16
   154a4:	00182073          	csrs	fflags,a6
   154a8:	70a2                	ld	ra,40(sp)
   154aa:	7402                	ld	s0,32(sp)
   154ac:	64e2                	ld	s1,24(sp)
   154ae:	6942                	ld	s2,16(sp)
   154b0:	69a2                	ld	s3,8(sp)
   154b2:	6a02                	ld	s4,0(sp)
   154b4:	6145                	addi	sp,sp,48
   154b6:	8082                	ret
   154b8:	67a1                	lui	a5,0x8
   154ba:	00140693          	addi	a3,s0,1 # 8001 <exit-0x811f>
   154be:	ffe78893          	addi	a7,a5,-2 # 7ffe <exit-0x8122>
   154c2:	0116feb3          	and	t4,a3,a7
   154c6:	200e9363          	bnez	t4,156cc <__subtf3+0x6de>
   154ca:	01e5e6b3          	or	a3,a1,t5
   154ce:	3a041663          	bnez	s0,1587a <__subtf3+0x88c>
   154d2:	006e67b3          	or	a5,t3,t1
   154d6:	3e068763          	beqz	a3,158c4 <__subtf3+0x8d6>
   154da:	2c078663          	beqz	a5,157a6 <__subtf3+0x7b8>
   154de:	006f04b3          	add	s1,t5,t1
   154e2:	01e4bf33          	sltu	t5,s1,t5
   154e6:	01c58333          	add	t1,a1,t3
   154ea:	01e305b3          	add	a1,t1,t5
   154ee:	0335d793          	srli	a5,a1,0x33
   154f2:	8b85                	andi	a5,a5,1
   154f4:	c20780e3          	beqz	a5,15114 <__subtf3+0x126>
   154f8:	57fd                	li	a5,-1
   154fa:	17ce                	slli	a5,a5,0x33
   154fc:	17fd                	addi	a5,a5,-1
   154fe:	8dfd                	and	a1,a1,a5
   15500:	4405                	li	s0,1
   15502:	0074f793          	andi	a5,s1,7
   15506:	b5c5                	j	153e6 <__subtf3+0x3f8>
   15508:	406f04b3          	sub	s1,t5,t1
   1550c:	009f37b3          	sltu	a5,t5,s1
   15510:	41c58a33          	sub	s4,a1,t3
   15514:	40fa0a33          	sub	s4,s4,a5
   15518:	033a5793          	srli	a5,s4,0x33
   1551c:	8b85                	andi	a5,a5,1
   1551e:	1c079a63          	bnez	a5,156f2 <__subtf3+0x704>
   15522:	0144e7b3          	or	a5,s1,s4
   15526:	b8079de3          	bnez	a5,150c0 <__subtf3+0xd2>
   1552a:	19f9                	addi	s3,s3,-2
   1552c:	0019b913          	seqz	s2,s3
   15530:	4501                	li	a0,0
   15532:	4401                	li	s0,0
   15534:	b5a9                	j	1537e <__subtf3+0x390>
   15536:	67a1                	lui	a5,0x8
   15538:	17fd                	addi	a5,a5,-1
   1553a:	d0f70ae3          	beq	a4,a5,1524e <__subtf3+0x260>
   1553e:	4785                	li	a5,1
   15540:	17ce                	slli	a5,a5,0x33
   15542:	4100083b          	negw	a6,a6
   15546:	8ddd                	or	a1,a1,a5
   15548:	07400793          	li	a5,116
   1554c:	0f07c263          	blt	a5,a6,15630 <__subtf3+0x642>
   15550:	03f00793          	li	a5,63
   15554:	2f07cf63          	blt	a5,a6,15852 <__subtf3+0x864>
   15558:	04000793          	li	a5,64
   1555c:	410787bb          	subw	a5,a5,a6
   15560:	00f594b3          	sll	s1,a1,a5
   15564:	010f5633          	srl	a2,t5,a6
   15568:	00ff17b3          	sll	a5,t5,a5
   1556c:	8cd1                	or	s1,s1,a2
   1556e:	00f037b3          	snez	a5,a5
   15572:	0105d833          	srl	a6,a1,a6
   15576:	8cdd                	or	s1,s1,a5
   15578:	410e0e33          	sub	t3,t3,a6
   1557c:	a875                	j	15638 <__subtf3+0x64a>
   1557e:	67a1                	lui	a5,0x8
   15580:	17fd                	addi	a5,a5,-1
   15582:	84fa                	mv	s1,t5
   15584:	e4f41be3          	bne	s0,a5,153da <__subtf3+0x3ec>
   15588:	01e5e7b3          	or	a5,a1,t5
   1558c:	e0079ce3          	bnez	a5,153a4 <__subtf3+0x3b6>
   15590:	4501                	li	a0,0
   15592:	4781                	li	a5,0
   15594:	4801                	li	a6,0
   15596:	b1c5                	j	15276 <__subtf3+0x288>
   15598:	006e64b3          	or	s1,t3,t1
   1559c:	009034b3          	snez	s1,s1
   155a0:	94fa                	add	s1,s1,t5
   155a2:	01e4bf33          	sltu	t5,s1,t5
   155a6:	95fa                	add	a1,a1,t5
   155a8:	0335d793          	srli	a5,a1,0x33
   155ac:	8b85                	andi	a5,a5,1
   155ae:	e20786e3          	beqz	a5,153da <__subtf3+0x3ec>
   155b2:	67a1                	lui	a5,0x8
   155b4:	0405                	addi	s0,s0,1
   155b6:	fff78713          	addi	a4,a5,-1 # 7fff <exit-0x8121>
   155ba:	22e40763          	beq	s0,a4,157e8 <__subtf3+0x7fa>
   155be:	577d                	li	a4,-1
   155c0:	174e                	slli	a4,a4,0x33
   155c2:	177d                	addi	a4,a4,-1
   155c4:	8f6d                	and	a4,a4,a1
   155c6:	0014d793          	srli	a5,s1,0x1
   155ca:	8885                	andi	s1,s1,1
   155cc:	8fc5                	or	a5,a5,s1
   155ce:	03f71493          	slli	s1,a4,0x3f
   155d2:	8cdd                	or	s1,s1,a5
   155d4:	00175593          	srli	a1,a4,0x1
   155d8:	8b9d                	andi	a5,a5,7
   155da:	b531                	j	153e6 <__subtf3+0x3f8>
   155dc:	fc15051b          	addiw	a0,a0,-63
   155e0:	04000613          	li	a2,64
   155e4:	00a5d7b3          	srl	a5,a1,a0
   155e8:	00c70963          	beq	a4,a2,155fa <__subtf3+0x60c>
   155ec:	08000713          	li	a4,128
   155f0:	9f15                	subw	a4,a4,a3
   155f2:	00e595b3          	sll	a1,a1,a4
   155f6:	00ba6a33          	or	s4,s4,a1
   155fa:	01403a33          	snez	s4,s4
   155fe:	00fa67b3          	or	a5,s4,a5
   15602:	84be                	mv	s1,a5
   15604:	4581                	li	a1,0
   15606:	be09                	j	15118 <__subtf3+0x12a>
   15608:	fc08079b          	addiw	a5,a6,-64
   1560c:	04000713          	li	a4,64
   15610:	00fe57b3          	srl	a5,t3,a5
   15614:	00e80a63          	beq	a6,a4,15628 <__subtf3+0x63a>
   15618:	08000713          	li	a4,128
   1561c:	4107073b          	subw	a4,a4,a6
   15620:	00ee1733          	sll	a4,t3,a4
   15624:	00e36333          	or	t1,t1,a4
   15628:	006034b3          	snez	s1,t1
   1562c:	8cdd                	or	s1,s1,a5
   1562e:	bc95                	j	150a2 <__subtf3+0xb4>
   15630:	01e5e4b3          	or	s1,a1,t5
   15634:	009034b3          	snez	s1,s1
   15638:	409304b3          	sub	s1,t1,s1
   1563c:	00933333          	sltu	t1,t1,s1
   15640:	406e05b3          	sub	a1,t3,t1
   15644:	843a                	mv	s0,a4
   15646:	8936                	mv	s2,a3
   15648:	b49d                	j	150ae <__subtf3+0xc0>
   1564a:	01e5e7b3          	or	a5,a1,t5
   1564e:	24078e63          	beqz	a5,158aa <__subtf3+0x8bc>
   15652:	fff84813          	not	a6,a6
   15656:	30080963          	beqz	a6,15968 <__subtf3+0x97a>
   1565a:	67a1                	lui	a5,0x8
   1565c:	17fd                	addi	a5,a5,-1
   1565e:	c8f711e3          	bne	a4,a5,152e0 <__subtf3+0x2f2>
   15662:	006e6333          	or	t1,t3,t1
   15666:	c40300e3          	beqz	t1,152a6 <__subtf3+0x2b8>
   1566a:	032e5813          	srli	a6,t3,0x32
   1566e:	00184813          	xori	a6,a6,1
   15672:	060e                	slli	a2,a2,0x3
   15674:	03de1793          	slli	a5,t3,0x3d
   15678:	00187813          	andi	a6,a6,1
   1567c:	820d                	srli	a2,a2,0x3
   1567e:	00f66533          	or	a0,a2,a5
   15682:	0812                	slli	a6,a6,0x4
   15684:	003e5793          	srli	a5,t3,0x3
   15688:	b6fd                	j	15276 <__subtf3+0x288>
   1568a:	0325d813          	srli	a6,a1,0x32
   1568e:	00184813          	xori	a6,a6,1
   15692:	050e                	slli	a0,a0,0x3
   15694:	03d59793          	slli	a5,a1,0x3d
   15698:	00187813          	andi	a6,a6,1
   1569c:	810d                	srli	a0,a0,0x3
   1569e:	8d5d                	or	a0,a0,a5
   156a0:	0812                	slli	a6,a6,0x4
   156a2:	0035d793          	srli	a5,a1,0x3
   156a6:	bec1                	j	15276 <__subtf3+0x288>
   156a8:	04000793          	li	a5,64
   156ac:	410787bb          	subw	a5,a5,a6
   156b0:	00fe14b3          	sll	s1,t3,a5
   156b4:	01035733          	srl	a4,t1,a6
   156b8:	00f317b3          	sll	a5,t1,a5
   156bc:	8cd9                	or	s1,s1,a4
   156be:	00f037b3          	snez	a5,a5
   156c2:	010e5333          	srl	t1,t3,a6
   156c6:	8cdd                	or	s1,s1,a5
   156c8:	959a                	add	a1,a1,t1
   156ca:	bdd9                	j	155a0 <__subtf3+0x5b2>
   156cc:	17fd                	addi	a5,a5,-1
   156ce:	22f68263          	beq	a3,a5,158f2 <__subtf3+0x904>
   156d2:	006f07b3          	add	a5,t5,t1
   156d6:	01c58733          	add	a4,a1,t3
   156da:	01e7bf33          	sltu	t5,a5,t5
   156de:	977a                	add	a4,a4,t5
   156e0:	8385                	srli	a5,a5,0x1
   156e2:	03f71493          	slli	s1,a4,0x3f
   156e6:	8cdd                	or	s1,s1,a5
   156e8:	00175593          	srli	a1,a4,0x1
   156ec:	8b9d                	andi	a5,a5,7
   156ee:	8436                	mv	s0,a3
   156f0:	b9dd                	j	153e6 <__subtf3+0x3f8>
   156f2:	41e304b3          	sub	s1,t1,t5
   156f6:	40be0a33          	sub	s4,t3,a1
   156fa:	00933333          	sltu	t1,t1,s1
   156fe:	406a0a33          	sub	s4,s4,t1
   15702:	8936                	mv	s2,a3
   15704:	ba75                	j	150c0 <__subtf3+0xd2>
   15706:	67a1                	lui	a5,0x8
   15708:	17fd                	addi	a5,a5,-1
   1570a:	20f70363          	beq	a4,a5,15910 <__subtf3+0x922>
   1570e:	85f2                	mv	a1,t3
   15710:	849a                	mv	s1,t1
   15712:	843a                	mv	s0,a4
   15714:	8936                	mv	s2,a3
   15716:	b1d1                	j	153da <__subtf3+0x3ec>
   15718:	006f04b3          	add	s1,t5,t1
   1571c:	01e4bf33          	sltu	t5,s1,t5
   15720:	01c58333          	add	t1,a1,t3
   15724:	01e305b3          	add	a1,t1,t5
   15728:	b541                	j	155a8 <__subtf3+0x5ba>
   1572a:	cc090ee3          	beqz	s2,15406 <__subtf3+0x418>
   1572e:	b3a9                	j	15478 <__subtf3+0x48a>
   15730:	020e8763          	beqz	t4,1575e <__subtf3+0x770>
   15734:	0325d813          	srli	a6,a1,0x32
   15738:	00184813          	xori	a6,a6,1
   1573c:	00187813          	andi	a6,a6,1
   15740:	0812                	slli	a6,a6,0x4
   15742:	02870063          	beq	a4,s0,15762 <__subtf3+0x774>
   15746:	b2079ae3          	bnez	a5,1527a <__subtf3+0x28c>
   1574a:	00351713          	slli	a4,a0,0x3
   1574e:	03d59793          	slli	a5,a1,0x3d
   15752:	830d                	srli	a4,a4,0x3
   15754:	00e7e533          	or	a0,a5,a4
   15758:	0035d793          	srli	a5,a1,0x3
   1575c:	be29                	j	15276 <__subtf3+0x288>
   1575e:	d2871ce3          	bne	a4,s0,15496 <__subtf3+0x4a8>
   15762:	d20788e3          	beqz	a5,15492 <__subtf3+0x4a4>
   15766:	032e5793          	srli	a5,t3,0x32
   1576a:	8b85                	andi	a5,a5,1
   1576c:	e391                	bnez	a5,15770 <__subtf3+0x782>
   1576e:	4841                	li	a6,16
   15770:	b00e95e3          	bnez	t4,1527a <__subtf3+0x28c>
   15774:	00361793          	slli	a5,a2,0x3
   15778:	838d                	srli	a5,a5,0x3
   1577a:	03de1513          	slli	a0,t3,0x3d
   1577e:	8d5d                	or	a0,a0,a5
   15780:	8936                	mv	s2,a3
   15782:	003e5793          	srli	a5,t3,0x3
   15786:	bcc5                	j	15276 <__subtf3+0x288>
   15788:	406f04b3          	sub	s1,t5,t1
   1578c:	009f3f33          	sltu	t5,t5,s1
   15790:	41c58333          	sub	t1,a1,t3
   15794:	41e305b3          	sub	a1,t1,t5
   15798:	ba19                	j	150ae <__subtf3+0xc0>
   1579a:	12078063          	beqz	a5,158ba <__subtf3+0x8cc>
   1579e:	4781                	li	a5,0
   157a0:	85f2                	mv	a1,t3
   157a2:	8f1a                	mv	t5,t1
   157a4:	8936                	mv	s2,a3
   157a6:	84fa                	mv	s1,t5
   157a8:	baa5                	j	15120 <__subtf3+0x132>
   157aa:	84fa                	mv	s1,t5
   157ac:	c31417e3          	bne	s0,a7,153da <__subtf3+0x3ec>
   157b0:	bbe1                	j	15588 <__subtf3+0x59a>
   157b2:	4805                	li	a6,1
   157b4:	98090ae3          	beqz	s2,15148 <__subtf3+0x15a>
   157b8:	ff863713          	sltiu	a4,a2,-8
   157bc:	00174713          	xori	a4,a4,1
   157c0:	1702                	slli	a4,a4,0x20
   157c2:	9301                	srli	a4,a4,0x20
   157c4:	96ba                	add	a3,a3,a4
   157c6:	b249                	j	15148 <__subtf3+0x15a>
   157c8:	00f67713          	andi	a4,a2,15
   157cc:	4511                	li	a0,4
   157ce:	96a70de3          	beq	a4,a0,15148 <__subtf3+0x15a>
   157d2:	ffc63713          	sltiu	a4,a2,-4
   157d6:	00174713          	xori	a4,a4,1
   157da:	1702                	slli	a4,a4,0x20
   157dc:	9301                	srli	a4,a4,0x20
   157de:	96ba                	add	a3,a3,a4
   157e0:	b2a5                	j	15148 <__subtf3+0x15a>
   157e2:	960913e3          	bnez	s2,15148 <__subtf3+0x15a>
   157e6:	bfc9                	j	157b8 <__subtf3+0x7ca>
   157e8:	04098e63          	beqz	s3,15844 <__subtf3+0x856>
   157ec:	470d                	li	a4,3
   157ee:	1ae98063          	beq	s3,a4,1598e <__subtf3+0x9a0>
   157f2:	4709                	li	a4,2
   157f4:	4815                	li	a6,5
   157f6:	c0e992e3          	bne	s3,a4,153fa <__subtf3+0x40c>
   157fa:	aa0917e3          	bnez	s2,152a8 <__subtf3+0x2ba>
   157fe:	ffe78413          	addi	s0,a5,-2 # 7ffe <exit-0x8122>
   15802:	55fd                	li	a1,-1
   15804:	54fd                	li	s1,-1
   15806:	ba9d                	j	1517c <__subtf3+0x18e>
   15808:	03371793          	slli	a5,a4,0x33
   1580c:	8fed                	and	a5,a5,a1
   1580e:	960695e3          	bnez	a3,15178 <__subtf3+0x18a>
   15812:	960803e3          	beqz	a6,15178 <__subtf3+0x18a>
   15816:	00286813          	ori	a6,a6,2
   1581a:	bab9                	j	15178 <__subtf3+0x18a>
   1581c:	01e5ef33          	or	t5,a1,t5
   15820:	a80f03e3          	beqz	t5,152a6 <__subtf3+0x2b8>
   15824:	0325d813          	srli	a6,a1,0x32
   15828:	00184813          	xori	a6,a6,1
   1582c:	003ed713          	srli	a4,t4,0x3
   15830:	03d59793          	slli	a5,a1,0x3d
   15834:	00187813          	andi	a6,a6,1
   15838:	8d79                	and	a0,a0,a4
   1583a:	8d5d                	or	a0,a0,a5
   1583c:	0812                	slli	a6,a6,0x4
   1583e:	0035d793          	srli	a5,a1,0x3
   15842:	bc15                	j	15276 <__subtf3+0x288>
   15844:	4815                	li	a6,5
   15846:	b48d                	j	152a8 <__subtf3+0x2ba>
   15848:	01e5e4b3          	or	s1,a1,t5
   1584c:	009034b3          	snez	s1,s1
   15850:	b4c9                	j	15312 <__subtf3+0x324>
   15852:	fc08079b          	addiw	a5,a6,-64
   15856:	04000613          	li	a2,64
   1585a:	00f5d7b3          	srl	a5,a1,a5
   1585e:	00c80a63          	beq	a6,a2,15872 <__subtf3+0x884>
   15862:	08000613          	li	a2,128
   15866:	4106063b          	subw	a2,a2,a6
   1586a:	00c59633          	sll	a2,a1,a2
   1586e:	00cf6f33          	or	t5,t5,a2
   15872:	01e034b3          	snez	s1,t5
   15876:	8cdd                	or	s1,s1,a5
   15878:	b3c1                	j	15638 <__subtf3+0x64a>
   1587a:	17fd                	addi	a5,a5,-1
   1587c:	0af40863          	beq	s0,a5,1592c <__subtf3+0x93e>
   15880:	14f70063          	beq	a4,a5,159c0 <__subtf3+0x9d2>
   15884:	cae9                	beqz	a3,15956 <__subtf3+0x968>
   15886:	006e6333          	or	t1,t3,t1
   1588a:	9e0318e3          	bnez	t1,1527a <__subtf3+0x28c>
   1588e:	bd75                	j	1574a <__subtf3+0x75c>
   15890:	41e304b3          	sub	s1,t1,t5
   15894:	40be0e33          	sub	t3,t3,a1
   15898:	009337b3          	sltu	a5,t1,s1
   1589c:	40fe05b3          	sub	a1,t3,a5
   158a0:	843a                	mv	s0,a4
   158a2:	8936                	mv	s2,a3
   158a4:	b029                	j	150ae <__subtf3+0xc0>
   158a6:	8936                	mv	s2,a3
   158a8:	bafd                	j	152a6 <__subtf3+0x2b8>
   158aa:	67a1                	lui	a5,0x8
   158ac:	17fd                	addi	a5,a5,-1
   158ae:	0ef70963          	beq	a4,a5,159a0 <__subtf3+0x9b2>
   158b2:	85f2                	mv	a1,t3
   158b4:	849a                	mv	s1,t1
   158b6:	843a                	mv	s0,a4
   158b8:	b60d                	j	153da <__subtf3+0x3ec>
   158ba:	19f9                	addi	s3,s3,-2
   158bc:	0019b913          	seqz	s2,s3
   158c0:	4501                	li	a0,0
   158c2:	bc75                	j	1537e <__subtf3+0x390>
   158c4:	85f2                	mv	a1,t3
   158c6:	849a                	mv	s1,t1
   158c8:	b881                	j	15118 <__subtf3+0x12a>
   158ca:	fc08079b          	addiw	a5,a6,-64
   158ce:	04000693          	li	a3,64
   158d2:	00f5d7b3          	srl	a5,a1,a5
   158d6:	00d80a63          	beq	a6,a3,158ea <__subtf3+0x8fc>
   158da:	08000693          	li	a3,128
   158de:	410686bb          	subw	a3,a3,a6
   158e2:	00d596b3          	sll	a3,a1,a3
   158e6:	00df6f33          	or	t5,t5,a3
   158ea:	01e034b3          	snez	s1,t5
   158ee:	8cdd                	or	s1,s1,a5
   158f0:	b40d                	j	15312 <__subtf3+0x324>
   158f2:	f40989e3          	beqz	s3,15844 <__subtf3+0x856>
   158f6:	478d                	li	a5,3
   158f8:	0ef98263          	beq	s3,a5,159dc <__subtf3+0x9ee>
   158fc:	4789                	li	a5,2
   158fe:	4815                	li	a6,5
   15900:	b0f993e3          	bne	s3,a5,15406 <__subtf3+0x418>
   15904:	9a0912e3          	bnez	s2,152a8 <__subtf3+0x2ba>
   15908:	8446                	mv	s0,a7
   1590a:	55fd                	li	a1,-1
   1590c:	54fd                	li	s1,-1
   1590e:	b0bd                	j	1517c <__subtf3+0x18e>
   15910:	006e67b3          	or	a5,t3,t1
   15914:	c7c5                	beqz	a5,159bc <__subtf3+0x9ce>
   15916:	032e5813          	srli	a6,t3,0x32
   1591a:	00184813          	xori	a6,a6,1
   1591e:	00187813          	andi	a6,a6,1
   15922:	0812                	slli	a6,a6,0x4
   15924:	85f2                	mv	a1,t3
   15926:	8f1a                	mv	t5,t1
   15928:	8936                	mv	s2,a3
   1592a:	b461                	j	153b2 <__subtf3+0x3c4>
   1592c:	c2cd                	beqz	a3,159ce <__subtf3+0x9e0>
   1592e:	0325d813          	srli	a6,a1,0x32
   15932:	00184813          	xori	a6,a6,1
   15936:	00187813          	andi	a6,a6,1
   1593a:	0812                	slli	a6,a6,0x4
   1593c:	f48715e3          	bne	a4,s0,15886 <__subtf3+0x898>
   15940:	006e6333          	or	t1,t3,t1
   15944:	e00303e3          	beqz	t1,1574a <__subtf3+0x75c>
   15948:	032e5793          	srli	a5,t3,0x32
   1594c:	8b85                	andi	a5,a5,1
   1594e:	e391                	bnez	a5,15952 <__subtf3+0x964>
   15950:	4841                	li	a6,16
   15952:	920694e3          	bnez	a3,1527a <__subtf3+0x28c>
   15956:	00361793          	slli	a5,a2,0x3
   1595a:	838d                	srli	a5,a5,0x3
   1595c:	03de1513          	slli	a0,t3,0x3d
   15960:	8d5d                	or	a0,a0,a5
   15962:	003e5793          	srli	a5,t3,0x3
   15966:	ba01                	j	15276 <__subtf3+0x288>
   15968:	006f04b3          	add	s1,t5,t1
   1596c:	9e2e                	add	t3,t3,a1
   1596e:	0064b7b3          	sltu	a5,s1,t1
   15972:	00fe05b3          	add	a1,t3,a5
   15976:	843a                	mv	s0,a4
   15978:	b905                	j	155a8 <__subtf3+0x5ba>
   1597a:	00e667b3          	or	a5,a2,a4
   1597e:	df95                	beqz	a5,158ba <__subtf3+0x8cc>
   15980:	8f32                	mv	t5,a2
   15982:	00767793          	andi	a5,a2,7
   15986:	85ba                	mv	a1,a4
   15988:	84fa                	mv	s1,t5
   1598a:	f96ff06f          	j	15120 <__subtf3+0x132>
   1598e:	4815                	li	a6,5
   15990:	90090ce3          	beqz	s2,152a8 <__subtf3+0x2ba>
   15994:	54fd                	li	s1,-1
   15996:	55fd                	li	a1,-1
   15998:	ffe78413          	addi	s0,a5,-2 # 7ffe <exit-0x8122>
   1599c:	4601                	li	a2,0
   1599e:	b4e1                	j	15466 <__subtf3+0x478>
   159a0:	006e67b3          	or	a5,t3,t1
   159a4:	be0786e3          	beqz	a5,15590 <__subtf3+0x5a2>
   159a8:	032e5813          	srli	a6,t3,0x32
   159ac:	00184813          	xori	a6,a6,1
   159b0:	00187813          	andi	a6,a6,1
   159b4:	0812                	slli	a6,a6,0x4
   159b6:	85f2                	mv	a1,t3
   159b8:	8f1a                	mv	t5,t1
   159ba:	bae5                	j	153b2 <__subtf3+0x3c4>
   159bc:	8936                	mv	s2,a3
   159be:	bec9                	j	15590 <__subtf3+0x5a2>
   159c0:	006e6333          	or	t1,t3,t1
   159c4:	f80312e3          	bnez	t1,15948 <__subtf3+0x95a>
   159c8:	d80691e3          	bnez	a3,1574a <__subtf3+0x75c>
   159cc:	b769                	j	15956 <__subtf3+0x968>
   159ce:	f88714e3          	bne	a4,s0,15956 <__subtf3+0x968>
   159d2:	006e6333          	or	t1,t3,t1
   159d6:	f60319e3          	bnez	t1,15948 <__subtf3+0x95a>
   159da:	bfb5                	j	15956 <__subtf3+0x968>
   159dc:	e60904e3          	beqz	s2,15844 <__subtf3+0x856>
   159e0:	4601                	li	a2,0
   159e2:	4815                	li	a6,5
   159e4:	54fd                	li	s1,-1
   159e6:	55fd                	li	a1,-1
   159e8:	8446                	mv	s0,a7
   159ea:	bcb5                	j	15466 <__subtf3+0x478>

00000000000159ec <__fixtfsi>:
   159ec:	882a                	mv	a6,a0
   159ee:	002027f3          	frrm	a5
   159f2:	6611                	lui	a2,0x4
   159f4:	00159793          	slli	a5,a1,0x1
   159f8:	01059713          	slli	a4,a1,0x10
   159fc:	93c5                	srli	a5,a5,0x31
   159fe:	ffe60693          	addi	a3,a2,-2 # 3ffe <exit-0xc122>
   15a02:	8341                	srli	a4,a4,0x10
   15a04:	91fd                	srli	a1,a1,0x3f
   15a06:	00f6c863          	blt	a3,a5,15a16 <__fixtfsi+0x2a>
   15a0a:	cbad                	beqz	a5,15a7c <__fixtfsi+0x90>
   15a0c:	4501                	li	a0,0
   15a0e:	4685                	li	a3,1
   15a10:	0016a073          	csrs	fflags,a3
   15a14:	8082                	ret
   15a16:	01d60693          	addi	a3,a2,29
   15a1a:	02f6d563          	bge	a3,a5,15a44 <__fixtfsi+0x58>
   15a1e:	800006b7          	lui	a3,0x80000
   15a22:	fff6c693          	not	a3,a3
   15a26:	00b6853b          	addw	a0,a3,a1
   15a2a:	cdb1                	beqz	a1,15a86 <__fixtfsi+0x9a>
   15a2c:	0679                	addi	a2,a2,30
   15a2e:	46c1                	li	a3,16
   15a30:	fec790e3          	bne	a5,a2,15a10 <__fixtfsi+0x24>
   15a34:	01175793          	srli	a5,a4,0x11
   15a38:	ffe1                	bnez	a5,15a10 <__fixtfsi+0x24>
   15a3a:	173e                	slli	a4,a4,0x2f
   15a3c:	01076733          	or	a4,a4,a6
   15a40:	eb15                	bnez	a4,15a74 <__fixtfsi+0x88>
   15a42:	8082                	ret
   15a44:	4685                	li	a3,1
   15a46:	16c2                	slli	a3,a3,0x30
   15a48:	8f55                	or	a4,a4,a3
   15a4a:	6611                	lui	a2,0x4
   15a4c:	76f1                	lui	a3,0xffffc
   15a4e:	26c5                	addiw	a3,a3,17
   15a50:	02f6061b          	addiw	a2,a2,47
   15a54:	9ebd                	addw	a3,a3,a5
   15a56:	40f607bb          	subw	a5,a2,a5
   15a5a:	00d716b3          	sll	a3,a4,a3
   15a5e:	00f75733          	srl	a4,a4,a5
   15a62:	8ec9                	or	a3,a3,a0
   15a64:	0007079b          	sext.w	a5,a4
   15a68:	c199                	beqz	a1,15a6e <__fixtfsi+0x82>
   15a6a:	40f007bb          	negw	a5,a5
   15a6e:	0007851b          	sext.w	a0,a5
   15a72:	ca89                	beqz	a3,15a84 <__fixtfsi+0x98>
   15a74:	4685                	li	a3,1
   15a76:	0016a073          	csrs	fflags,a3
   15a7a:	8082                	ret
   15a7c:	8f49                	or	a4,a4,a0
   15a7e:	4501                	li	a0,0
   15a80:	fb75                	bnez	a4,15a74 <__fixtfsi+0x88>
   15a82:	8082                	ret
   15a84:	8082                	ret
   15a86:	46c1                	li	a3,16
   15a88:	b761                	j	15a10 <__fixtfsi+0x24>

0000000000015a8a <__fixunstfsi>:
   15a8a:	002027f3          	frrm	a5
   15a8e:	6611                	lui	a2,0x4
   15a90:	00159793          	slli	a5,a1,0x1
   15a94:	01059713          	slli	a4,a1,0x10
   15a98:	93c5                	srli	a5,a5,0x31
   15a9a:	ffe60693          	addi	a3,a2,-2 # 3ffe <exit-0xc122>
   15a9e:	8341                	srli	a4,a4,0x10
   15aa0:	91fd                	srli	a1,a1,0x3f
   15aa2:	00f6c863          	blt	a3,a5,15ab2 <__fixunstfsi+0x28>
   15aa6:	c395                	beqz	a5,15aca <__fixunstfsi+0x40>
   15aa8:	4501                	li	a0,0
   15aaa:	4785                	li	a5,1
   15aac:	0017a073          	csrs	fflags,a5
   15ab0:	8082                	ret
   15ab2:	0015b693          	seqz	a3,a1
   15ab6:	96b2                	add	a3,a3,a2
   15ab8:	06f9                	addi	a3,a3,30
   15aba:	00d7cb63          	blt	a5,a3,15ad0 <__fixunstfsi+0x46>
   15abe:	fff5851b          	addiw	a0,a1,-1
   15ac2:	47c1                	li	a5,16
   15ac4:	0017a073          	csrs	fflags,a5
   15ac8:	8082                	ret
   15aca:	8d59                	or	a0,a0,a4
   15acc:	fd71                	bnez	a0,15aa8 <__fixunstfsi+0x1e>
   15ace:	8082                	ret
   15ad0:	e585                	bnez	a1,15af8 <__fixunstfsi+0x6e>
   15ad2:	4685                	li	a3,1
   15ad4:	16c2                	slli	a3,a3,0x30
   15ad6:	8f55                	or	a4,a4,a3
   15ad8:	76f1                	lui	a3,0xffffc
   15ada:	26c5                	addiw	a3,a3,17
   15adc:	6611                	lui	a2,0x4
   15ade:	9ebd                	addw	a3,a3,a5
   15ae0:	02f6061b          	addiw	a2,a2,47
   15ae4:	9e1d                	subw	a2,a2,a5
   15ae6:	00d717b3          	sll	a5,a4,a3
   15aea:	8fc9                	or	a5,a5,a0
   15aec:	00c75733          	srl	a4,a4,a2
   15af0:	0007051b          	sext.w	a0,a4
   15af4:	e789                	bnez	a5,15afe <__fixunstfsi+0x74>
   15af6:	8082                	ret
   15af8:	4501                	li	a0,0
   15afa:	47c1                	li	a5,16
   15afc:	bf45                	j	15aac <__fixunstfsi+0x22>
   15afe:	4785                	li	a5,1
   15b00:	b775                	j	15aac <__fixunstfsi+0x22>

0000000000015b02 <__floatsitf>:
   15b02:	1101                	addi	sp,sp,-32
   15b04:	ec06                	sd	ra,24(sp)
   15b06:	e822                	sd	s0,16(sp)
   15b08:	e426                	sd	s1,8(sp)
   15b0a:	c531                	beqz	a0,15b56 <__floatsitf+0x54>
   15b0c:	0005079b          	sext.w	a5,a0
   15b10:	01f5549b          	srliw	s1,a0,0x1f
   15b14:	04054563          	bltz	a0,15b5e <__floatsitf+0x5c>
   15b18:	02079413          	slli	s0,a5,0x20
   15b1c:	9001                	srli	s0,s0,0x20
   15b1e:	8522                	mv	a0,s0
   15b20:	17c000ef          	jal	ra,15c9c <__clzdi2>
   15b24:	6711                	lui	a4,0x4
   15b26:	ff15079b          	addiw	a5,a0,-15
   15b2a:	03e7071b          	addiw	a4,a4,62
   15b2e:	00f417b3          	sll	a5,s0,a5
   15b32:	9f09                	subw	a4,a4,a0
   15b34:	07c2                	slli	a5,a5,0x10
   15b36:	1746                	slli	a4,a4,0x31
   15b38:	83c1                	srli	a5,a5,0x10
   15b3a:	9345                	srli	a4,a4,0x31
   15b3c:	60e2                	ld	ra,24(sp)
   15b3e:	6442                	ld	s0,16(sp)
   15b40:	00f49593          	slli	a1,s1,0xf
   15b44:	07c2                	slli	a5,a5,0x10
   15b46:	8dd9                	or	a1,a1,a4
   15b48:	15c2                	slli	a1,a1,0x30
   15b4a:	83c1                	srli	a5,a5,0x10
   15b4c:	64a2                	ld	s1,8(sp)
   15b4e:	4501                	li	a0,0
   15b50:	8ddd                	or	a1,a1,a5
   15b52:	6105                	addi	sp,sp,32
   15b54:	8082                	ret
   15b56:	4481                	li	s1,0
   15b58:	4701                	li	a4,0
   15b5a:	4781                	li	a5,0
   15b5c:	b7c5                	j	15b3c <__floatsitf+0x3a>
   15b5e:	40f007bb          	negw	a5,a5
   15b62:	bf5d                	j	15b18 <__floatsitf+0x16>

0000000000015b64 <__floatunsitf>:
   15b64:	cd1d                	beqz	a0,15ba2 <__floatunsitf+0x3e>
   15b66:	1141                	addi	sp,sp,-16
   15b68:	e022                	sd	s0,0(sp)
   15b6a:	02051413          	slli	s0,a0,0x20
   15b6e:	9001                	srli	s0,s0,0x20
   15b70:	8522                	mv	a0,s0
   15b72:	e406                	sd	ra,8(sp)
   15b74:	128000ef          	jal	ra,15c9c <__clzdi2>
   15b78:	ff15079b          	addiw	a5,a0,-15
   15b7c:	6591                	lui	a1,0x4
   15b7e:	00f417b3          	sll	a5,s0,a5
   15b82:	03e5859b          	addiw	a1,a1,62
   15b86:	9d89                	subw	a1,a1,a0
   15b88:	07c2                	slli	a5,a5,0x10
   15b8a:	60a2                	ld	ra,8(sp)
   15b8c:	6402                	ld	s0,0(sp)
   15b8e:	15c6                	slli	a1,a1,0x31
   15b90:	83c1                	srli	a5,a5,0x10
   15b92:	91c5                	srli	a1,a1,0x31
   15b94:	07c2                	slli	a5,a5,0x10
   15b96:	15c2                	slli	a1,a1,0x30
   15b98:	83c1                	srli	a5,a5,0x10
   15b9a:	4501                	li	a0,0
   15b9c:	8ddd                	or	a1,a1,a5
   15b9e:	0141                	addi	sp,sp,16
   15ba0:	8082                	ret
   15ba2:	4781                	li	a5,0
   15ba4:	4581                	li	a1,0
   15ba6:	07c2                	slli	a5,a5,0x10
   15ba8:	83c1                	srli	a5,a5,0x10
   15baa:	15c2                	slli	a1,a1,0x30
   15bac:	4501                	li	a0,0
   15bae:	8ddd                	or	a1,a1,a5
   15bb0:	8082                	ret

0000000000015bb2 <__extenddftf2>:
   15bb2:	1101                	addi	sp,sp,-32
   15bb4:	e2050753          	fmv.x.d	a4,fa0
   15bb8:	ec06                	sd	ra,24(sp)
   15bba:	e822                	sd	s0,16(sp)
   15bbc:	e426                	sd	s1,8(sp)
   15bbe:	002027f3          	frrm	a5
   15bc2:	03475793          	srli	a5,a4,0x34
   15bc6:	7ff7f793          	andi	a5,a5,2047
   15bca:	567d                	li	a2,-1
   15bcc:	00178693          	addi	a3,a5,1
   15bd0:	00c65513          	srli	a0,a2,0xc
   15bd4:	7fe6f693          	andi	a3,a3,2046
   15bd8:	00e57433          	and	s0,a0,a4
   15bdc:	03f75493          	srli	s1,a4,0x3f
   15be0:	c695                	beqz	a3,15c0c <__extenddftf2+0x5a>
   15be2:	6711                	lui	a4,0x4
   15be4:	c0070713          	addi	a4,a4,-1024 # 3c00 <exit-0xc520>
   15be8:	97ba                	add	a5,a5,a4
   15bea:	17c6                	slli	a5,a5,0x31
   15bec:	00445593          	srli	a1,s0,0x4
   15bf0:	93c5                	srli	a5,a5,0x31
   15bf2:	1472                	slli	s0,s0,0x3c
   15bf4:	17c6                	slli	a5,a5,0x31
   15bf6:	8385                	srli	a5,a5,0x1
   15bf8:	03f49713          	slli	a4,s1,0x3f
   15bfc:	8ddd                	or	a1,a1,a5
   15bfe:	8522                	mv	a0,s0
   15c00:	8dd9                	or	a1,a1,a4
   15c02:	60e2                	ld	ra,24(sp)
   15c04:	6442                	ld	s0,16(sp)
   15c06:	64a2                	ld	s1,8(sp)
   15c08:	6105                	addi	sp,sp,32
   15c0a:	8082                	ret
   15c0c:	eb9d                	bnez	a5,15c42 <__extenddftf2+0x90>
   15c0e:	c835                	beqz	s0,15c82 <__extenddftf2+0xd0>
   15c10:	8522                	mv	a0,s0
   15c12:	08a000ef          	jal	ra,15c9c <__clzdi2>
   15c16:	0005071b          	sext.w	a4,a0
   15c1a:	47b9                	li	a5,14
   15c1c:	06e7ca63          	blt	a5,a4,15c90 <__extenddftf2+0xde>
   15c20:	45bd                	li	a1,15
   15c22:	9d89                	subw	a1,a1,a0
   15c24:	0315079b          	addiw	a5,a0,49
   15c28:	00b455b3          	srl	a1,s0,a1
   15c2c:	00f41433          	sll	s0,s0,a5
   15c30:	6791                	lui	a5,0x4
   15c32:	c0c7879b          	addiw	a5,a5,-1012
   15c36:	9f89                	subw	a5,a5,a0
   15c38:	05c2                	slli	a1,a1,0x10
   15c3a:	17c6                	slli	a5,a5,0x31
   15c3c:	81c1                	srli	a1,a1,0x10
   15c3e:	93c5                	srli	a5,a5,0x31
   15c40:	bf55                	j	15bf4 <__extenddftf2+0x42>
   15c42:	c039                	beqz	s0,15c88 <__extenddftf2+0xd6>
   15c44:	4705                	li	a4,1
   15c46:	173e                	slli	a4,a4,0x2f
   15c48:	00445593          	srli	a1,s0,0x4
   15c4c:	8dd9                	or	a1,a1,a4
   15c4e:	03345793          	srli	a5,s0,0x33
   15c52:	8241                	srli	a2,a2,0x10
   15c54:	07fff6b7          	lui	a3,0x7fff
   15c58:	1692                	slli	a3,a3,0x24
   15c5a:	0017c793          	xori	a5,a5,1
   15c5e:	8df1                	and	a1,a1,a2
   15c60:	8dd5                	or	a1,a1,a3
   15c62:	8b85                	andi	a5,a5,1
   15c64:	03f49713          	slli	a4,s1,0x3f
   15c68:	0047969b          	slliw	a3,a5,0x4
   15c6c:	03c41513          	slli	a0,s0,0x3c
   15c70:	8dd9                	or	a1,a1,a4
   15c72:	dbc1                	beqz	a5,15c02 <__extenddftf2+0x50>
   15c74:	0016a073          	csrs	fflags,a3
   15c78:	60e2                	ld	ra,24(sp)
   15c7a:	6442                	ld	s0,16(sp)
   15c7c:	64a2                	ld	s1,8(sp)
   15c7e:	6105                	addi	sp,sp,32
   15c80:	8082                	ret
   15c82:	4781                	li	a5,0
   15c84:	4581                	li	a1,0
   15c86:	b7bd                	j	15bf4 <__extenddftf2+0x42>
   15c88:	67a1                	lui	a5,0x8
   15c8a:	17fd                	addi	a5,a5,-1
   15c8c:	4581                	li	a1,0
   15c8e:	b79d                	j	15bf4 <__extenddftf2+0x42>
   15c90:	ff15059b          	addiw	a1,a0,-15
   15c94:	00b415b3          	sll	a1,s0,a1
   15c98:	4401                	li	s0,0
   15c9a:	bf59                	j	15c30 <__extenddftf2+0x7e>

0000000000015c9c <__clzdi2>:
   15c9c:	03800793          	li	a5,56
   15ca0:	00f55733          	srl	a4,a0,a5
   15ca4:	0ff77693          	zext.b	a3,a4
   15ca8:	ee99                	bnez	a3,15cc6 <__clzdi2+0x2a>
   15caa:	17e1                	addi	a5,a5,-8
   15cac:	fbf5                	bnez	a5,15ca0 <__clzdi2+0x4>
   15cae:	00002797          	auipc	a5,0x2
   15cb2:	4b27b783          	ld	a5,1202(a5) # 18160 <_GLOBAL_OFFSET_TABLE_+0x58>
   15cb6:	97aa                	add	a5,a5,a0
   15cb8:	0007c503          	lbu	a0,0(a5)
   15cbc:	04000693          	li	a3,64
   15cc0:	40a6853b          	subw	a0,a3,a0
   15cc4:	8082                	ret
   15cc6:	04000693          	li	a3,64
   15cca:	8e9d                	sub	a3,a3,a5
   15ccc:	853a                	mv	a0,a4
   15cce:	00002797          	auipc	a5,0x2
   15cd2:	4927b783          	ld	a5,1170(a5) # 18160 <_GLOBAL_OFFSET_TABLE_+0x58>
   15cd6:	97aa                	add	a5,a5,a0
   15cd8:	0007c503          	lbu	a0,0(a5)
   15cdc:	40a6853b          	subw	a0,a3,a0
   15ce0:	8082                	ret
