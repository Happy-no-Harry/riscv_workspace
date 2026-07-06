
riscv_workspace/experiments/programs/trackmaker_load_chase_sum:     file format elf64-littleriscv


Disassembly of section .text:

0000000000010120 <exit>:
   10120:	1101                	addi	sp,sp,-32
   10122:	e42a                	sd	a0,8(sp)
   10124:	ec06                	sd	ra,24(sp)
   10126:	44c000ef          	jal	ra,10572 <__funcs_on_exit>
   1012a:	44a000ef          	jal	ra,10574 <__libc_exit_fini>
   1012e:	00008317          	auipc	t1,0x8
   10132:	01a33303          	ld	t1,26(t1) # 18148 <_GLOBAL_OFFSET_TABLE_+0x40>
   10136:	9302                	jalr	t1
   10138:	6522                	ld	a0,8(sp)
   1013a:	6ea030ef          	jal	ra,13824 <_Exit>
	...

0000000000010140 <main>:
    order[j] = tmp;
  }
}

int main(void)
{
   10140:	fe010113          	addi	sp,sp,-32
  struct node* nodes = (struct node*)malloc(sizeof(*nodes) * NODE_COUNT);
   10144:	00400537          	lui	a0,0x400
{
   10148:	00113c23          	sd	ra,24(sp)
   1014c:	00813823          	sd	s0,16(sp)
   10150:	00913423          	sd	s1,8(sp)
  struct node* nodes = (struct node*)malloc(sizeof(*nodes) * NODE_COUNT);
   10154:	6a2000ef          	jal	ra,107f6 <malloc>
   10158:	00050493          	mv	s1,a0
  size_t* order = (size_t*)malloc(sizeof(*order) * NODE_COUNT);
   1015c:	00200537          	lui	a0,0x200
   10160:	696000ef          	jal	ra,107f6 <malloc>
   10164:	00050413          	mv	s0,a0
  if (nodes == NULL || order == NULL) {
   10168:	14048863          	beqz	s1,102b8 <main+0x178>
   1016c:	14050663          	beqz	a0,102b8 <main+0x178>
   10170:	00848613          	addi	a2,s1,8
   10174:	00050693          	mv	a3,a0
   10178:	00300713          	li	a4,3
    free(nodes);
    free(order);
    return 1;
  }

  for (size_t i = 0; i < NODE_COUNT; ++i) {
   1017c:	00000793          	li	a5,0
   10180:	000405b7          	lui	a1,0x40
    order[i] = i;
   10184:	00f6b023          	sd	a5,0(a3)
    nodes[i].value = (uint64_t)(i * 17U + 3U);
   10188:	00e63023          	sd	a4,0(a2)
  for (size_t i = 0; i < NODE_COUNT; ++i) {
   1018c:	00178793          	addi	a5,a5,1
   10190:	00868693          	addi	a3,a3,8
   10194:	01170713          	addi	a4,a4,17
   10198:	01060613          	addi	a2,a2,16
   1019c:	feb794e3          	bne	a5,a1,10184 <main+0x44>
  uint64_t state = 0x9e3779b97f4a7c15ULL;
   101a0:	9781b603          	ld	a2,-1672(gp) # 18178 <__SDATA_BEGIN__>
   101a4:	002008b7          	lui	a7,0x200
    state = state * 6364136223846793005ULL + 1ULL;
   101a8:	ff888893          	addi	a7,a7,-8 # 1ffff8 <__BSS_END__+0x1e7430>
   101ac:	9801b503          	ld	a0,-1664(gp) # 18180 <__SDATA_BEGIN__+0x8>
   101b0:	011408b3          	add	a7,s0,a7
   101b4:	00088693          	mv	a3,a7
   101b8:	02a60633          	mul	a2,a2,a0
    size_t tmp = order[i];
   101bc:	0006b583          	ld	a1,0(a3)
  for (size_t i = size - 1; i > 0; --i) {
   101c0:	ff868693          	addi	a3,a3,-8
    state = state * 6364136223846793005ULL + 1ULL;
   101c4:	00160613          	addi	a2,a2,1
    size_t j = (size_t)(state % (i + 1));
   101c8:	02f67733          	remu	a4,a2,a5
    order[i] = order[j];
   101cc:	fff78793          	addi	a5,a5,-1
   101d0:	00371713          	slli	a4,a4,0x3
   101d4:	00e40733          	add	a4,s0,a4
   101d8:	00073803          	ld	a6,0(a4)
   101dc:	0106b423          	sd	a6,8(a3)
    order[j] = tmp;
   101e0:	00b73023          	sd	a1,0(a4)
  for (size_t i = size - 1; i > 0; --i) {
   101e4:	fcd41ae3          	bne	s0,a3,101b8 <main+0x78>

  shuffle(order, NODE_COUNT);
  for (size_t i = 0; i + 1 < NODE_COUNT; ++i) {
    nodes[order[i]].next = &nodes[order[i + 1]];
  }
  nodes[order[NODE_COUNT - 1]].next = &nodes[order[0]];
   101e8:	00043803          	ld	a6,0(s0)
   101ec:	000405b7          	lui	a1,0x40
   101f0:	00840613          	addi	a2,s0,8
   101f4:	00481693          	slli	a3,a6,0x4
   101f8:	00d487b3          	add	a5,s1,a3
  for (size_t i = 0; i + 1 < NODE_COUNT; ++i) {
   101fc:	00000513          	li	a0,0
   10200:	ffe58593          	addi	a1,a1,-2 # 3fffe <__BSS_END__+0x27436>
    nodes[order[i]].next = &nodes[order[i + 1]];
   10204:	00063703          	ld	a4,0(a2)
   10208:	00863803          	ld	a6,8(a2)
   1020c:	00d48333          	add	t1,s1,a3
   10210:	00471713          	slli	a4,a4,0x4
   10214:	00e48733          	add	a4,s1,a4
   10218:	00481693          	slli	a3,a6,0x4
   1021c:	00e33023          	sd	a4,0(t1)
   10220:	00d48833          	add	a6,s1,a3
   10224:	00250513          	addi	a0,a0,2 # 200002 <__BSS_END__+0x1e743a>
   10228:	01073023          	sd	a6,0(a4)
  for (size_t i = 0; i + 1 < NODE_COUNT; ++i) {
   1022c:	01060613          	addi	a2,a2,16
   10230:	fcb51ae3          	bne	a0,a1,10204 <main+0xc4>
    nodes[order[i]].next = &nodes[order[i + 1]];
   10234:	00200737          	lui	a4,0x200
   10238:	00e40733          	add	a4,s0,a4
   1023c:	0008b603          	ld	a2,0(a7)
   10240:	ff073683          	ld	a3,-16(a4) # 1ffff0 <__BSS_END__+0x1e7428>
  nodes[order[NODE_COUNT - 1]].next = &nodes[order[0]];
   10244:	ff873703          	ld	a4,-8(a4)
    nodes[order[i]].next = &nodes[order[i + 1]];
   10248:	00461613          	slli	a2,a2,0x4
   1024c:	00469693          	slli	a3,a3,0x4
   10250:	00d486b3          	add	a3,s1,a3
   10254:	00c48633          	add	a2,s1,a2
  nodes[order[NODE_COUNT - 1]].next = &nodes[order[0]];
   10258:	00471713          	slli	a4,a4,0x4
   1025c:	00e48733          	add	a4,s1,a4
    nodes[order[i]].next = &nodes[order[i + 1]];
   10260:	00c6b023          	sd	a2,0(a3)
  nodes[order[NODE_COUNT - 1]].next = &nodes[order[0]];
   10264:	00f73023          	sd	a5,0(a4)

  struct node* cur = &nodes[order[0]];
  uint64_t sum = 0;
   10268:	00000593          	li	a1,0
  nodes[order[NODE_COUNT - 1]].next = &nodes[order[0]];
   1026c:	01000737          	lui	a4,0x1000
  for (size_t i = 0; i < STEPS; ++i) {
    sum += cur->value;
   10270:	0087b683          	ld	a3,8(a5)
  for (size_t i = 0; i < STEPS; ++i) {
   10274:	fff70713          	addi	a4,a4,-1 # ffffff <__BSS_END__+0xfe7437>
    cur = cur->next;
   10278:	0007b783          	ld	a5,0(a5)
    sum += cur->value;
   1027c:	00d585b3          	add	a1,a1,a3
  for (size_t i = 0; i < STEPS; ++i) {
   10280:	fe0718e3          	bnez	a4,10270 <main+0x130>
  }

  printf("load_chase_sum=%llu\n", (unsigned long long)sum);
   10284:	00016537          	lui	a0,0x16
   10288:	d7050513          	addi	a0,a0,-656 # 15d70 <__clzdi2+0x4c>
   1028c:	782010ef          	jal	ra,11a0e <printf>
  free(order);
   10290:	00040513          	mv	a0,s0
   10294:	318000ef          	jal	ra,105ac <free>
  free(nodes);
   10298:	00048513          	mv	a0,s1
   1029c:	310000ef          	jal	ra,105ac <free>
  return 0;
   102a0:	00000513          	li	a0,0
}
   102a4:	01813083          	ld	ra,24(sp)
   102a8:	01013403          	ld	s0,16(sp)
   102ac:	00813483          	ld	s1,8(sp)
   102b0:	02010113          	addi	sp,sp,32
   102b4:	00008067          	ret
    free(nodes);
   102b8:	00048513          	mv	a0,s1
   102bc:	2f0000ef          	jal	ra,105ac <free>
    free(order);
   102c0:	00040513          	mv	a0,s0
   102c4:	2e8000ef          	jal	ra,105ac <free>
    return 1;
   102c8:	00100513          	li	a0,1
   102cc:	fd9ff06f          	j	102a4 <main+0x164>

00000000000102d0 <_start>:
   102d0:	00008197          	auipc	gp,0x8
   102d4:	53018193          	addi	gp,gp,1328 # 18800 <__global_pointer$>
   102d8:	850a                	mv	a0,sp
   102da:	00000593          	li	a1,0
   102de:	ff017113          	andi	sp,sp,-16
   102e2:	a009                	j	102e4 <_start_c>

00000000000102e4 <_start_c>:
   102e4:	410c                	lw	a1,0(a0)
   102e6:	00850613          	addi	a2,a0,8
   102ea:	4781                	li	a5,0
   102ec:	00008717          	auipc	a4,0x8
   102f0:	e6c73703          	ld	a4,-404(a4) # 18158 <_GLOBAL_OFFSET_TABLE_+0x50>
   102f4:	00008697          	auipc	a3,0x8
   102f8:	e346b683          	ld	a3,-460(a3) # 18128 <_GLOBAL_OFFSET_TABLE_+0x20>
   102fc:	00008517          	auipc	a0,0x8
   10300:	e4453503          	ld	a0,-444(a0) # 18140 <_GLOBAL_OFFSET_TABLE_+0x38>
   10304:	ac2d                	j	1053e <__libc_start_main>

0000000000010306 <deregister_tm_clones>:
   10306:	8f818793          	addi	a5,gp,-1800 # 180f8 <__TMC_END__>
   1030a:	8f818713          	addi	a4,gp,-1800 # 180f8 <__TMC_END__>
   1030e:	00f70863          	beq	a4,a5,1031e <deregister_tm_clones+0x18>
   10312:	00000793          	li	a5,0
   10316:	c781                	beqz	a5,1031e <deregister_tm_clones+0x18>
   10318:	8f818513          	addi	a0,gp,-1800 # 180f8 <__TMC_END__>
   1031c:	8782                	jr	a5
   1031e:	8082                	ret

0000000000010320 <register_tm_clones>:
   10320:	8f818793          	addi	a5,gp,-1800 # 180f8 <__TMC_END__>
   10324:	8f818593          	addi	a1,gp,-1800 # 180f8 <__TMC_END__>
   10328:	8d9d                	sub	a1,a1,a5
   1032a:	4035d793          	srai	a5,a1,0x3
   1032e:	91fd                	srli	a1,a1,0x3f
   10330:	95be                	add	a1,a1,a5
   10332:	8585                	srai	a1,a1,0x1
   10334:	c599                	beqz	a1,10342 <register_tm_clones+0x22>
   10336:	00000793          	li	a5,0
   1033a:	c781                	beqz	a5,10342 <register_tm_clones+0x22>
   1033c:	8f818513          	addi	a0,gp,-1800 # 180f8 <__TMC_END__>
   10340:	8782                	jr	a5
   10342:	8082                	ret

0000000000010344 <__do_global_dtors_aux>:
   10344:	1141                	addi	sp,sp,-16
   10346:	e022                	sd	s0,0(sp)
   10348:	9901c783          	lbu	a5,-1648(gp) # 18190 <completed.1>
   1034c:	e406                	sd	ra,8(sp)
   1034e:	e385                	bnez	a5,1036e <__do_global_dtors_aux+0x2a>
   10350:	fb7ff0ef          	jal	ra,10306 <deregister_tm_clones>
   10354:	00000793          	li	a5,0
   10358:	cb81                	beqz	a5,10368 <__do_global_dtors_aux+0x24>
   1035a:	655d                	lui	a0,0x17
   1035c:	ba850513          	addi	a0,a0,-1112 # 16ba8 <__FRAME_END__>
   10360:	00000097          	auipc	ra,0x0
   10364:	000000e7          	jalr	zero # 0 <exit-0x10120>
   10368:	4785                	li	a5,1
   1036a:	98f18823          	sb	a5,-1648(gp) # 18190 <completed.1>
   1036e:	60a2                	ld	ra,8(sp)
   10370:	6402                	ld	s0,0(sp)
   10372:	0141                	addi	sp,sp,16
   10374:	8082                	ret

0000000000010376 <frame_dummy>:
   10376:	00000793          	li	a5,0
   1037a:	cf99                	beqz	a5,10398 <frame_dummy+0x22>
   1037c:	655d                	lui	a0,0x17
   1037e:	1141                	addi	sp,sp,-16
   10380:	99818593          	addi	a1,gp,-1640 # 18198 <object.0>
   10384:	ba850513          	addi	a0,a0,-1112 # 16ba8 <__FRAME_END__>
   10388:	e406                	sd	ra,8(sp)
   1038a:	00000097          	auipc	ra,0x0
   1038e:	000000e7          	jalr	zero # 0 <exit-0x10120>
   10392:	60a2                	ld	ra,8(sp)
   10394:	0141                	addi	sp,sp,16
   10396:	b769                	j	10320 <register_tm_clones>
   10398:	b761                	j	10320 <register_tm_clones>
	...

000000000001039c <_init>:
   1039c:	8082                	ret

000000000001039e <__init_ssp>:
   1039e:	8082                	ret

00000000000103a0 <__init_libc>:
   103a0:	7109                	addi	sp,sp,-384
   103a2:	f2ca                	sd	s2,352(sp)
   103a4:	03010913          	addi	s2,sp,48
   103a8:	faa2                	sd	s0,368(sp)
   103aa:	f6a6                	sd	s1,360(sp)
   103ac:	842e                	mv	s0,a1
   103ae:	84aa                	mv	s1,a0
   103b0:	13000613          	li	a2,304
   103b4:	4581                	li	a1,0
   103b6:	854a                	mv	a0,s2
   103b8:	fe86                	sd	ra,376(sp)
   103ba:	006030ef          	jal	ra,133c0 <memset>
   103be:	00008797          	auipc	a5,0x8
   103c2:	d627b783          	ld	a5,-670(a5) # 18120 <_GLOBAL_OFFSET_TABLE_+0x18>
   103c6:	e384                	sd	s1,0(a5)
   103c8:	4701                	li	a4,0
   103ca:	00371793          	slli	a5,a4,0x3
   103ce:	00f486b3          	add	a3,s1,a5
   103d2:	6294                	ld	a3,0(a3)
   103d4:	0705                	addi	a4,a4,1
   103d6:	faf5                	bnez	a3,103ca <__init_libc+0x2a>
   103d8:	07a1                	addi	a5,a5,8
   103da:	00f48533          	add	a0,s1,a5
   103de:	9d818493          	addi	s1,gp,-1576 # 181d8 <__libc>
   103e2:	e488                	sd	a0,8(s1)
   103e4:	02500713          	li	a4,37
   103e8:	611c                	ld	a5,0(a0)
   103ea:	efd5                	bnez	a5,104a6 <__init_libc+0x106>
   103ec:	77ca                	ld	a5,176(sp)
   103ee:	9cf1b823          	sd	a5,-1584(gp) # 181d0 <__hwcap>
   103f2:	77d2                	ld	a5,304(sp)
   103f4:	c399                	beqz	a5,103fa <__init_libc+0x5a>
   103f6:	9cf1b423          	sd	a5,-1592(gp) # 181c8 <__sysinfo>
   103fa:	7786                	ld	a5,96(sp)
   103fc:	f89c                	sd	a5,48(s1)
   103fe:	e801                	bnez	s0,1040e <__init_libc+0x6e>
   10400:	77b2                	ld	a5,296(sp)
   10402:	00006417          	auipc	s0,0x6
   10406:	98640413          	addi	s0,s0,-1658 # 15d88 <__clzdi2+0x64>
   1040a:	c391                	beqz	a5,1040e <__init_libc+0x6e>
   1040c:	843e                	mv	s0,a5
   1040e:	00008797          	auipc	a5,0x8
   10412:	d627b783          	ld	a5,-670(a5) # 18170 <_GLOBAL_OFFSET_TABLE_+0x68>
   10416:	00008717          	auipc	a4,0x8
   1041a:	d1a73703          	ld	a4,-742(a4) # 18130 <_GLOBAL_OFFSET_TABLE_+0x28>
   1041e:	e380                	sd	s0,0(a5)
   10420:	e300                	sd	s0,0(a4)
   10422:	02f00693          	li	a3,47
   10426:	0405                	addi	s0,s0,1
   10428:	fff44783          	lbu	a5,-1(s0)
   1042c:	ebc1                	bnez	a5,104bc <__init_libc+0x11c>
   1042e:	854a                	mv	a0,s2
   10430:	298030ef          	jal	ra,136c8 <__init_tls>
   10434:	756e                	ld	a0,248(sp)
   10436:	f69ff0ef          	jal	ra,1039e <__init_ssp>
   1043a:	672a                	ld	a4,136(sp)
   1043c:	67ca                	ld	a5,144(sp)
   1043e:	00f71863          	bne	a4,a5,1044e <__init_libc+0xae>
   10442:	676a                	ld	a4,152(sp)
   10444:	778a                	ld	a5,160(sp)
   10446:	00f71463          	bne	a4,a5,1044e <__init_libc+0xae>
   1044a:	77ae                	ld	a5,232(sp)
   1044c:	c3d9                	beqz	a5,104d2 <__init_libc+0x132>
   1044e:	f002                	sd	zero,32(sp)
   10450:	4785                	li	a5,1
   10452:	f402                	sd	zero,40(sp)
   10454:	d03e                	sw	a5,32(sp)
   10456:	4789                	li	a5,2
   10458:	d43e                	sw	a5,40(sp)
   1045a:	083c                	addi	a5,sp,24
   1045c:	ec02                	sd	zero,24(sp)
   1045e:	e402                	sd	zero,8(sp)
   10460:	e802                	sd	zero,16(sp)
   10462:	04900893          	li	a7,73
   10466:	853e                	mv	a0,a5
   10468:	458d                	li	a1,3
   1046a:	0030                	addi	a2,sp,8
   1046c:	4681                	li	a3,0
   1046e:	4721                	li	a4,8
   10470:	00000073          	ecall
   10474:	2501                	sext.w	a0,a0
   10476:	02054563          	bltz	a0,104a0 <__init_libc+0x100>
   1047a:	6621                	lui	a2,0x8
   1047c:	00006597          	auipc	a1,0x6
   10480:	91458593          	addi	a1,a1,-1772 # 15d90 <__clzdi2+0x6c>
   10484:	0609                	addi	a2,a2,2
   10486:	0067d703          	lhu	a4,6(a5)
   1048a:	02077713          	andi	a4,a4,32
   1048e:	cf05                	beqz	a4,104c6 <__init_libc+0x126>
   10490:	03800893          	li	a7,56
   10494:	f9c00513          	li	a0,-100
   10498:	00000073          	ecall
   1049c:	02055563          	bgez	a0,104c6 <__init_libc+0x126>
   104a0:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   104a4:	9002                	ebreak
   104a6:	00f76963          	bltu	a4,a5,104b8 <__init_libc+0x118>
   104aa:	6514                	ld	a3,8(a0)
   104ac:	078e                	slli	a5,a5,0x3
   104ae:	16078793          	addi	a5,a5,352
   104b2:	978a                	add	a5,a5,sp
   104b4:	ecd7b823          	sd	a3,-304(a5)
   104b8:	0541                	addi	a0,a0,16
   104ba:	b73d                	j	103e8 <__init_libc+0x48>
   104bc:	00d79363          	bne	a5,a3,104c2 <__init_libc+0x122>
   104c0:	e300                	sd	s0,0(a4)
   104c2:	0405                	addi	s0,s0,1
   104c4:	b795                	j	10428 <__init_libc+0x88>
   104c6:	07a1                	addi	a5,a5,8
   104c8:	faf91fe3          	bne	s2,a5,10486 <__init_libc+0xe6>
   104cc:	4785                	li	a5,1
   104ce:	00f48123          	sb	a5,2(s1)
   104d2:	70f6                	ld	ra,376(sp)
   104d4:	7456                	ld	s0,368(sp)
   104d6:	74b6                	ld	s1,360(sp)
   104d8:	7916                	ld	s2,352(sp)
   104da:	6119                	addi	sp,sp,384
   104dc:	8082                	ret

00000000000104de <__libc_start_init>:
   104de:	1101                	addi	sp,sp,-32
   104e0:	00008317          	auipc	t1,0x8
   104e4:	c4833303          	ld	t1,-952(t1) # 18128 <_GLOBAL_OFFSET_TABLE_+0x20>
   104e8:	e822                	sd	s0,16(sp)
   104ea:	e426                	sd	s1,8(sp)
   104ec:	ec06                	sd	ra,24(sp)
   104ee:	00008417          	auipc	s0,0x8
   104f2:	c7a43403          	ld	s0,-902(s0) # 18168 <_GLOBAL_OFFSET_TABLE_+0x60>
   104f6:	9302                	jalr	t1
   104f8:	00008497          	auipc	s1,0x8
   104fc:	c584b483          	ld	s1,-936(s1) # 18150 <_GLOBAL_OFFSET_TABLE_+0x48>
   10500:	00946763          	bltu	s0,s1,1050e <__libc_start_init+0x30>
   10504:	60e2                	ld	ra,24(sp)
   10506:	6442                	ld	s0,16(sp)
   10508:	64a2                	ld	s1,8(sp)
   1050a:	6105                	addi	sp,sp,32
   1050c:	8082                	ret
   1050e:	601c                	ld	a5,0(s0)
   10510:	0421                	addi	s0,s0,8
   10512:	9782                	jalr	a5
   10514:	b7f5                	j	10500 <__libc_start_init+0x22>

0000000000010516 <libc_start_main_stage2>:
   10516:	7179                	addi	sp,sp,-48
   10518:	f022                	sd	s0,32(sp)
   1051a:	00158413          	addi	s0,a1,1
   1051e:	040e                	slli	s0,s0,0x3
   10520:	f406                	sd	ra,40(sp)
   10522:	ec26                	sd	s1,24(sp)
   10524:	e84a                	sd	s2,16(sp)
   10526:	84ae                	mv	s1,a1
   10528:	892a                	mv	s2,a0
   1052a:	9432                	add	s0,s0,a2
   1052c:	e432                	sd	a2,8(sp)
   1052e:	fb1ff0ef          	jal	ra,104de <__libc_start_init>
   10532:	65a2                	ld	a1,8(sp)
   10534:	8622                	mv	a2,s0
   10536:	8526                	mv	a0,s1
   10538:	9902                	jalr	s2
   1053a:	be7ff0ef          	jal	ra,10120 <exit>

000000000001053e <__libc_start_main>:
   1053e:	7179                	addi	sp,sp,-48
   10540:	f022                	sd	s0,32(sp)
   10542:	ec26                	sd	s1,24(sp)
   10544:	842e                	mv	s0,a1
   10546:	84aa                	mv	s1,a0
   10548:	00158513          	addi	a0,a1,1
   1054c:	620c                	ld	a1,0(a2)
   1054e:	050e                	slli	a0,a0,0x3
   10550:	9532                	add	a0,a0,a2
   10552:	f406                	sd	ra,40(sp)
   10554:	e432                	sd	a2,8(sp)
   10556:	e4bff0ef          	jal	ra,103a0 <__init_libc>
   1055a:	00000797          	auipc	a5,0x0
   1055e:	fbc78793          	addi	a5,a5,-68 # 10516 <libc_start_main_stage2>
   10562:	85a2                	mv	a1,s0
   10564:	7402                	ld	s0,32(sp)
   10566:	6622                	ld	a2,8(sp)
   10568:	70a2                	ld	ra,40(sp)
   1056a:	8526                	mv	a0,s1
   1056c:	64e2                	ld	s1,24(sp)
   1056e:	6145                	addi	sp,sp,48
   10570:	8782                	jr	a5

0000000000010572 <__funcs_on_exit>:
   10572:	8082                	ret

0000000000010574 <__libc_exit_fini>:
   10574:	1101                	addi	sp,sp,-32
   10576:	e822                	sd	s0,16(sp)
   10578:	e426                	sd	s1,8(sp)
   1057a:	ec06                	sd	ra,24(sp)
   1057c:	00008417          	auipc	s0,0x8
   10580:	b9c43403          	ld	s0,-1124(s0) # 18118 <_GLOBAL_OFFSET_TABLE_+0x10>
   10584:	00008497          	auipc	s1,0x8
   10588:	bb44b483          	ld	s1,-1100(s1) # 18138 <_GLOBAL_OFFSET_TABLE_+0x30>
   1058c:	0084eb63          	bltu	s1,s0,105a2 <__libc_exit_fini+0x2e>
   10590:	6442                	ld	s0,16(sp)
   10592:	60e2                	ld	ra,24(sp)
   10594:	64a2                	ld	s1,8(sp)
   10596:	00008317          	auipc	t1,0x8
   1059a:	bc233303          	ld	t1,-1086(t1) # 18158 <_GLOBAL_OFFSET_TABLE_+0x50>
   1059e:	6105                	addi	sp,sp,32
   105a0:	8302                	jr	t1
   105a2:	ff843783          	ld	a5,-8(s0)
   105a6:	1461                	addi	s0,s0,-8
   105a8:	9782                	jalr	a5
   105aa:	b7cd                	j	1058c <__libc_exit_fini+0x18>

00000000000105ac <free>:
   105ac:	a521                	j	10bb4 <__libc_free>

00000000000105ae <__simple_malloc>:
   105ae:	715d                	addi	sp,sp,-80
   105b0:	e486                	sd	ra,72(sp)
   105b2:	e0a2                	sd	s0,64(sp)
   105b4:	fc26                	sd	s1,56(sp)
   105b6:	f84a                	sd	s2,48(sp)
   105b8:	f44e                	sd	s3,40(sp)
   105ba:	1e054063          	bltz	a0,1079a <__simple_malloc+0x1ec>
   105be:	842a                	mv	s0,a0
   105c0:	c961                	beqz	a0,10690 <__simple_malloc+0xe2>
   105c2:	4785                	li	a5,1
   105c4:	20a7f763          	bgeu	a5,a0,107d2 <__simple_malloc+0x224>
   105c8:	4789                	li	a5,2
   105ca:	20a7f663          	bgeu	a5,a0,107d6 <__simple_malloc+0x228>
   105ce:	4791                	li	a5,4
   105d0:	20a7f663          	bgeu	a5,a0,107dc <__simple_malloc+0x22e>
   105d4:	47a1                	li	a5,8
   105d6:	20a7f663          	bgeu	a5,a0,107e2 <__simple_malloc+0x234>
   105da:	47c1                	li	a5,16
   105dc:	44bd                	li	s1,15
   105de:	20a7f563          	bgeu	a5,a0,107e8 <__simple_malloc+0x23a>
   105e2:	a6818513          	addi	a0,gp,-1432 # 18268 <lock>
   105e6:	6d9020ef          	jal	ra,134be <__lock>
   105ea:	a5818913          	addi	s2,gp,-1448 # 18258 <cur.0>
   105ee:	00093703          	ld	a4,0(s2)
   105f2:	a6018993          	addi	s3,gp,-1440 # 18260 <end.1>
   105f6:	0009b803          	ld	a6,0(s3)
   105fa:	40e007b3          	neg	a5,a4
   105fe:	8fe5                	and	a5,a5,s1
   10600:	97ba                	add	a5,a5,a4
   10602:	00f93023          	sd	a5,0(s2)
   10606:	40f80733          	sub	a4,a6,a5
   1060a:	12877b63          	bgeu	a4,s0,10740 <__simple_malloc+0x192>
   1060e:	9d818313          	addi	t1,gp,-1576 # 181d8 <__libc>
   10612:	03033683          	ld	a3,48(t1)
   10616:	fff68593          	addi	a1,a3,-1
   1061a:	40d00e33          	neg	t3,a3
   1061e:	cbbd                	beqz	a5,10694 <__simple_malloc+0xe6>
   10620:	a5018e93          	addi	t4,gp,-1456 # 18250 <brk.2>
   10624:	000eb603          	ld	a2,0(t4)
   10628:	1cc80363          	beq	a6,a2,107ee <__simple_malloc+0x240>
   1062c:	95a2                	add	a1,a1,s0
   1062e:	01c5f5b3          	and	a1,a1,t3
   10632:	40858733          	sub	a4,a1,s0
   10636:	0035d793          	srli	a5,a1,0x3
   1063a:	02e7f363          	bgeu	a5,a4,10660 <__simple_malloc+0xb2>
   1063e:	a6c18613          	addi	a2,gp,-1428 # 1826c <mmap_step.3>
   10642:	4218                	lw	a4,0(a2)
   10644:	0009b783          	ld	a5,0(s3)
   10648:	00093803          	ld	a6,0(s2)
   1064c:	0017551b          	srliw	a0,a4,0x1
   10650:	00a696b3          	sll	a3,a3,a0
   10654:	40868533          	sub	a0,a3,s0
   10658:	410787b3          	sub	a5,a5,a6
   1065c:	10a7e263          	bltu	a5,a0,10760 <__simple_malloc+0x1b2>
   10660:	4781                	li	a5,0
   10662:	577d                	li	a4,-1
   10664:	02200693          	li	a3,34
   10668:	460d                	li	a2,3
   1066a:	4501                	li	a0,0
   1066c:	2ce010ef          	jal	ra,1193a <__mmap>
   10670:	57fd                	li	a5,-1
   10672:	84aa                	mv	s1,a0
   10674:	14f50063          	beq	a0,a5,107b4 <__simple_malloc+0x206>
   10678:	a6818513          	addi	a0,gp,-1432 # 18268 <lock>
   1067c:	70d020ef          	jal	ra,13588 <__unlock>
   10680:	60a6                	ld	ra,72(sp)
   10682:	6406                	ld	s0,64(sp)
   10684:	7942                	ld	s2,48(sp)
   10686:	79a2                	ld	s3,40(sp)
   10688:	8526                	mv	a0,s1
   1068a:	74e2                	ld	s1,56(sp)
   1068c:	6161                	addi	sp,sp,80
   1068e:	8082                	ret
   10690:	4405                	li	s0,1
   10692:	bf05                	j	105c2 <__simple_malloc+0x14>
   10694:	0d600893          	li	a7,214
   10698:	4501                	li	a0,0
   1069a:	00000073          	ecall
   1069e:	03033683          	ld	a3,48(t1)
   106a2:	40a00633          	neg	a2,a0
   106a6:	a5018e93          	addi	t4,gp,-1456 # 18250 <brk.2>
   106aa:	fff68893          	addi	a7,a3,-1
   106ae:	01167633          	and	a2,a2,a7
   106b2:	962a                	add	a2,a2,a0
   106b4:	00ceb023          	sd	a2,0(t4)
   106b8:	00c9b023          	sd	a2,0(s3)
   106bc:	00c93023          	sd	a2,0(s2)
   106c0:	41058733          	sub	a4,a1,a6
   106c4:	9722                	add	a4,a4,s0
   106c6:	973e                	add	a4,a4,a5
   106c8:	01c77733          	and	a4,a4,t3
   106cc:	fff64793          	not	a5,a2
   106d0:	0cf77163          	bgeu	a4,a5,10792 <__simple_malloc+0x1e4>
   106d4:	00833683          	ld	a3,8(t1)
   106d8:	008005b7          	lui	a1,0x800
   106dc:	00c70533          	add	a0,a4,a2
   106e0:	87b6                	mv	a5,a3
   106e2:	0cb6ef63          	bltu	a3,a1,107c0 <__simple_malloc+0x212>
   106e6:	ff8005b7          	lui	a1,0xff800
   106ea:	97ae                	add	a5,a5,a1
   106ec:	00a7f463          	bgeu	a5,a0,106f4 <__simple_malloc+0x146>
   106f0:	02d66863          	bltu	a2,a3,10720 <__simple_malloc+0x172>
   106f4:	0834                	addi	a3,sp,24
   106f6:	008005b7          	lui	a1,0x800
   106fa:	87b6                	mv	a5,a3
   106fc:	0cb6e563          	bltu	a3,a1,107c6 <__simple_malloc+0x218>
   10700:	ff8005b7          	lui	a1,0xff800
   10704:	97ae                	add	a5,a5,a1
   10706:	00a7f463          	bgeu	a5,a0,1070e <__simple_malloc+0x160>
   1070a:	00d66b63          	bltu	a2,a3,10720 <__simple_malloc+0x172>
   1070e:	0d600893          	li	a7,214
   10712:	00000073          	ecall
   10716:	000eb783          	ld	a5,0(t4)
   1071a:	97ba                	add	a5,a5,a4
   1071c:	00f50963          	beq	a0,a5,1072e <__simple_malloc+0x180>
   10720:	03033683          	ld	a3,48(t1)
   10724:	fff68593          	addi	a1,a3,-1
   10728:	40d00e33          	neg	t3,a3
   1072c:	b701                	j	1062c <__simple_malloc+0x7e>
   1072e:	0009b683          	ld	a3,0(s3)
   10732:	00093783          	ld	a5,0(s2)
   10736:	9736                	add	a4,a4,a3
   10738:	00e9b023          	sd	a4,0(s3)
   1073c:	00eeb023          	sd	a4,0(t4)
   10740:	84be                	mv	s1,a5
   10742:	97a2                	add	a5,a5,s0
   10744:	a6818513          	addi	a0,gp,-1432 # 18268 <lock>
   10748:	00f93023          	sd	a5,0(s2)
   1074c:	63d020ef          	jal	ra,13588 <__unlock>
   10750:	60a6                	ld	ra,72(sp)
   10752:	6406                	ld	s0,64(sp)
   10754:	7942                	ld	s2,48(sp)
   10756:	79a2                	ld	s3,40(sp)
   10758:	8526                	mv	a0,s1
   1075a:	74e2                	ld	s1,56(sp)
   1075c:	6161                	addi	sp,sp,80
   1075e:	8082                	ret
   10760:	00d5f663          	bgeu	a1,a3,1076c <__simple_malloc+0x1be>
   10764:	47ad                	li	a5,11
   10766:	85b6                	mv	a1,a3
   10768:	06e7f263          	bgeu	a5,a4,107cc <__simple_malloc+0x21e>
   1076c:	4781                	li	a5,0
   1076e:	577d                	li	a4,-1
   10770:	02200693          	li	a3,34
   10774:	460d                	li	a2,3
   10776:	4501                	li	a0,0
   10778:	e42e                	sd	a1,8(sp)
   1077a:	1c0010ef          	jal	ra,1193a <__mmap>
   1077e:	57fd                	li	a5,-1
   10780:	65a2                	ld	a1,8(sp)
   10782:	84aa                	mv	s1,a0
   10784:	02f50863          	beq	a0,a5,107b4 <__simple_malloc+0x206>
   10788:	95a6                	add	a1,a1,s1
   1078a:	87a6                	mv	a5,s1
   1078c:	00b9b023          	sd	a1,0(s3)
   10790:	bf4d                	j	10742 <__simple_malloc+0x194>
   10792:	40d00e33          	neg	t3,a3
   10796:	85c6                	mv	a1,a7
   10798:	bd51                	j	1062c <__simple_malloc+0x7e>
   1079a:	052030ef          	jal	ra,137ec <__errno_location>
   1079e:	60a6                	ld	ra,72(sp)
   107a0:	6406                	ld	s0,64(sp)
   107a2:	47b1                	li	a5,12
   107a4:	c11c                	sw	a5,0(a0)
   107a6:	4481                	li	s1,0
   107a8:	7942                	ld	s2,48(sp)
   107aa:	79a2                	ld	s3,40(sp)
   107ac:	8526                	mv	a0,s1
   107ae:	74e2                	ld	s1,56(sp)
   107b0:	6161                	addi	sp,sp,80
   107b2:	8082                	ret
   107b4:	a6818513          	addi	a0,gp,-1432 # 18268 <lock>
   107b8:	5d1020ef          	jal	ra,13588 <__unlock>
   107bc:	4481                	li	s1,0
   107be:	b5c9                	j	10680 <__simple_malloc+0xd2>
   107c0:	008007b7          	lui	a5,0x800
   107c4:	b70d                	j	106e6 <__simple_malloc+0x138>
   107c6:	008007b7          	lui	a5,0x800
   107ca:	bf1d                	j	10700 <__simple_malloc+0x152>
   107cc:	2705                	addiw	a4,a4,1
   107ce:	c218                	sw	a4,0(a2)
   107d0:	bf71                	j	1076c <__simple_malloc+0x1be>
   107d2:	4481                	li	s1,0
   107d4:	b539                	j	105e2 <__simple_malloc+0x34>
   107d6:	4489                	li	s1,2
   107d8:	14fd                	addi	s1,s1,-1
   107da:	b521                	j	105e2 <__simple_malloc+0x34>
   107dc:	4491                	li	s1,4
   107de:	14fd                	addi	s1,s1,-1
   107e0:	b509                	j	105e2 <__simple_malloc+0x34>
   107e2:	44a1                	li	s1,8
   107e4:	14fd                	addi	s1,s1,-1
   107e6:	bbf5                	j	105e2 <__simple_malloc+0x34>
   107e8:	44c1                	li	s1,16
   107ea:	14fd                	addi	s1,s1,-1
   107ec:	bbdd                	j	105e2 <__simple_malloc+0x34>
   107ee:	88ae                	mv	a7,a1
   107f0:	bdc1                	j	106c0 <__simple_malloc+0x112>

00000000000107f2 <__libc_malloc>:
   107f2:	65b0006f          	j	1164c <__libc_malloc_impl>

00000000000107f6 <malloc>:
   107f6:	6570006f          	j	1164c <__libc_malloc_impl>

00000000000107fa <queue>:
   107fa:	659c                	ld	a5,8(a1)
   107fc:	c781                	beqz	a5,10804 <queue+0xa>
   107fe:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10802:	9002                	ebreak
   10804:	619c                	ld	a5,0(a1)
   10806:	ffe5                	bnez	a5,107fe <queue+0x4>
   10808:	611c                	ld	a5,0(a0)
   1080a:	cb81                	beqz	a5,1081a <queue+0x20>
   1080c:	e59c                	sd	a5,8(a1)
   1080e:	639c                	ld	a5,0(a5)
   10810:	e19c                	sd	a5,0(a1)
   10812:	e78c                	sd	a1,8(a5)
   10814:	659c                	ld	a5,8(a1)
   10816:	e38c                	sd	a1,0(a5)
   10818:	8082                	ret
   1081a:	e58c                	sd	a1,8(a1)
   1081c:	e18c                	sd	a1,0(a1)
   1081e:	e10c                	sd	a1,0(a0)
   10820:	8082                	ret

0000000000010822 <get_meta>:
   10822:	00f57793          	andi	a5,a0,15
   10826:	c781                	beqz	a5,1082e <get_meta+0xc>
   10828:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   1082c:	9002                	ebreak
   1082e:	ffd54683          	lbu	a3,-3(a0)
   10832:	ffc54783          	lbu	a5,-4(a0)
   10836:	ffe55703          	lhu	a4,-2(a0)
   1083a:	01f6f593          	andi	a1,a3,31
   1083e:	8afd                	andi	a3,a3,31
   10840:	c799                	beqz	a5,1084e <get_meta+0x2c>
   10842:	f37d                	bnez	a4,10828 <get_meta+0x6>
   10844:	ff852703          	lw	a4,-8(a0)
   10848:	67c1                	lui	a5,0x10
   1084a:	fcf74fe3          	blt	a4,a5,10828 <get_meta+0x6>
   1084e:	0047179b          	slliw	a5,a4,0x4
   10852:	8d1d                	sub	a0,a0,a5
   10854:	ff050793          	addi	a5,a0,-16
   10858:	6388                	ld	a0,0(a5)
   1085a:	6910                	ld	a2,16(a0)
   1085c:	fcf616e3          	bne	a2,a5,10828 <get_meta+0x6>
   10860:	711c                	ld	a5,32(a0)
   10862:	01f7f613          	andi	a2,a5,31
   10866:	fcd641e3          	blt	a2,a3,10828 <get_meta+0x6>
   1086a:	4d10                	lw	a2,24(a0)
   1086c:	00d6563b          	srlw	a2,a2,a3
   10870:	8a05                	andi	a2,a2,1
   10872:	fa5d                	bnez	a2,10828 <get_meta+0x6>
   10874:	4d50                	lw	a2,28(a0)
   10876:	00d656bb          	srlw	a3,a2,a3
   1087a:	8a85                	andi	a3,a3,1
   1087c:	f6d5                	bnez	a3,10828 <get_meta+0x6>
   1087e:	76fd                	lui	a3,0xfffff
   10880:	8ee9                	and	a3,a3,a0
   10882:	6290                	ld	a2,0(a3)
   10884:	00008697          	auipc	a3,0x8
   10888:	9ec6b683          	ld	a3,-1556(a3) # 18270 <__malloc_context>
   1088c:	f8d61ee3          	bne	a2,a3,10828 <get_meta+0x6>
   10890:	0067d693          	srli	a3,a5,0x6
   10894:	03f6f693          	andi	a3,a3,63
   10898:	02f00613          	li	a2,47
   1089c:	02d66a63          	bltu	a2,a3,108d0 <get_meta+0xae>
   108a0:	0686                	slli	a3,a3,0x1
   108a2:	00005617          	auipc	a2,0x5
   108a6:	4fe60613          	addi	a2,a2,1278 # 15da0 <__malloc_size_classes>
   108aa:	96b2                	add	a3,a3,a2
   108ac:	0006d683          	lhu	a3,0(a3)
   108b0:	02b685bb          	mulw	a1,a3,a1
   108b4:	f6b74ae3          	blt	a4,a1,10828 <get_meta+0x6>
   108b8:	9ead                	addw	a3,a3,a1
   108ba:	f6d757e3          	bge	a4,a3,10828 <get_meta+0x6>
   108be:	76fd                	lui	a3,0xfffff
   108c0:	8efd                	and	a3,a3,a5
   108c2:	c691                	beqz	a3,108ce <get_meta+0xac>
   108c4:	83b1                	srli	a5,a5,0xc
   108c6:	07a2                	slli	a5,a5,0x8
   108c8:	17fd                	addi	a5,a5,-1
   108ca:	f4e7efe3          	bltu	a5,a4,10828 <get_meta+0x6>
   108ce:	8082                	ret
   108d0:	6685                	lui	a3,0x1
   108d2:	fc068693          	addi	a3,a3,-64 # fc0 <exit-0xf160>
   108d6:	00d7f633          	and	a2,a5,a3
   108da:	f4d617e3          	bne	a2,a3,10828 <get_meta+0x6>
   108de:	b7c5                	j	108be <get_meta+0x9c>

00000000000108e0 <get_stride>:
   108e0:	7108                	ld	a0,32(a0)
   108e2:	01f57793          	andi	a5,a0,31
   108e6:	eb81                	bnez	a5,108f6 <get_stride+0x16>
   108e8:	77fd                	lui	a5,0xfffff
   108ea:	8fe9                	and	a5,a5,a0
   108ec:	c789                	beqz	a5,108f6 <get_stride+0x16>
   108ee:	8131                	srli	a0,a0,0xc
   108f0:	0532                	slli	a0,a0,0xc
   108f2:	1541                	addi	a0,a0,-16
   108f4:	8082                	ret
   108f6:	8115                	srli	a0,a0,0x5
   108f8:	07e57513          	andi	a0,a0,126
   108fc:	00005797          	auipc	a5,0x5
   10900:	4a478793          	addi	a5,a5,1188 # 15da0 <__malloc_size_classes>
   10904:	97aa                	add	a5,a5,a0
   10906:	0007d503          	lhu	a0,0(a5)
   1090a:	0045151b          	slliw	a0,a0,0x4
   1090e:	8082                	ret

0000000000010910 <nontrivial_free>:
   10910:	7159                	addi	sp,sp,-112
   10912:	fc56                	sd	s5,56(sp)
   10914:	01c52a83          	lw	s5,28(a0)
   10918:	4d1c                	lw	a5,24(a0)
   1091a:	e8ca                	sd	s2,80(sp)
   1091c:	02053903          	ld	s2,32(a0)
   10920:	00faeab3          	or	s5,s5,a5
   10924:	e4ce                	sd	s3,72(sp)
   10926:	4789                	li	a5,2
   10928:	4985                	li	s3,1
   1092a:	eca6                	sd	s1,88(sp)
   1092c:	00b999bb          	sllw	s3,s3,a1
   10930:	00695493          	srli	s1,s2,0x6
   10934:	012797bb          	sllw	a5,a5,s2
   10938:	f0a2                	sd	s0,96(sp)
   1093a:	f45e                	sd	s7,40(sp)
   1093c:	f486                	sd	ra,104(sp)
   1093e:	03f4fb93          	andi	s7,s1,63
   10942:	e0d2                	sd	s4,64(sp)
   10944:	f85a                	sd	s6,48(sp)
   10946:	0159873b          	addw	a4,s3,s5
   1094a:	37fd                	addiw	a5,a5,-1
   1094c:	842a                	mv	s0,a0
   1094e:	84de                	mv	s1,s7
   10950:	20f71363          	bne	a4,a5,10b56 <nontrivial_free+0x246>
   10954:	02097793          	andi	a5,s2,32
   10958:	1e078f63          	beqz	a5,10b56 <nontrivial_free+0x246>
   1095c:	02f00793          	li	a5,47
   10960:	00853a03          	ld	s4,8(a0)
   10964:	1b77cc63          	blt	a5,s7,10b1c <nontrivial_free+0x20c>
   10968:	f79ff0ef          	jal	ra,108e0 <get_stride>
   1096c:	001b9713          	slli	a4,s7,0x1
   10970:	00005797          	auipc	a5,0x5
   10974:	43078793          	addi	a5,a5,1072 # 15da0 <__malloc_size_classes>
   10978:	97ba                	add	a5,a5,a4
   1097a:	0007d783          	lhu	a5,0(a5)
   1097e:	0047979b          	slliw	a5,a5,0x4
   10982:	18f56d63          	bltu	a0,a5,10b1c <nontrivial_free+0x20c>
   10986:	77fd                	lui	a5,0xfffff
   10988:	01f97b13          	andi	s6,s2,31
   1098c:	00f97933          	and	s2,s2,a5
   10990:	18090663          	beqz	s2,10b1c <nontrivial_free+0x20c>
   10994:	19441463          	bne	s0,s4,10b1c <nontrivial_free+0x20c>
   10998:	3be5                	addiw	s7,s7,-7
   1099a:	47fd                	li	a5,31
   1099c:	0377ee63          	bltu	a5,s7,109d8 <nontrivial_free+0xc8>
   109a0:	00008717          	auipc	a4,0x8
   109a4:	8d070713          	addi	a4,a4,-1840 # 18270 <__malloc_context>
   109a8:	ff94879b          	addiw	a5,s1,-7
   109ac:	97ba                	add	a5,a5,a4
   109ae:	3707c683          	lbu	a3,880(a5) # fffffffffffff370 <__BSS_END__+0xfffffffffffe67a8>
   109b2:	06300793          	li	a5,99
   109b6:	02d7f163          	bgeu	a5,a3,109d8 <nontrivial_free+0xc8>
   109ba:	03a48693          	addi	a3,s1,58
   109be:	068e                	slli	a3,a3,0x3
   109c0:	9736                	add	a4,a4,a3
   109c2:	001b079b          	addiw	a5,s6,1
   109c6:	46a5                	li	a3,9
   109c8:	02d786b3          	mul	a3,a5,a3
   109cc:	6318                	ld	a4,0(a4)
   109ce:	1ed76063          	bltu	a4,a3,10bae <nontrivial_free+0x29e>
   109d2:	474d                	li	a4,19
   109d4:	1cf74d63          	blt	a4,a5,10bae <nontrivial_free+0x29e>
   109d8:	04a9                	addi	s1,s1,10
   109da:	00008717          	auipc	a4,0x8
   109de:	89670713          	addi	a4,a4,-1898 # 18270 <__malloc_context>
   109e2:	00349793          	slli	a5,s1,0x3
   109e6:	97ba                	add	a5,a5,a4
   109e8:	6390                	ld	a2,0(a5)
   109ea:	15440263          	beq	s0,s4,10b2e <nontrivial_free+0x21e>
   109ee:	6014                	ld	a3,0(s0)
   109f0:	0146b423          	sd	s4,8(a3)
   109f4:	00da3023          	sd	a3,0(s4)
   109f8:	6394                	ld	a3,0(a5)
   109fa:	00d41463          	bne	s0,a3,10a02 <nontrivial_free+0xf2>
   109fe:	0147b023          	sd	s4,0(a5)
   10a02:	00043423          	sd	zero,8(s0)
   10a06:	00043023          	sd	zero,0(s0)
   10a0a:	04861a63          	bne	a2,s0,10a5e <nontrivial_free+0x14e>
   10a0e:	048e                	slli	s1,s1,0x3
   10a10:	9726                	add	a4,a4,s1
   10a12:	6318                	ld	a4,0(a4)
   10a14:	c729                	beqz	a4,10a5e <nontrivial_free+0x14e>
   10a16:	4f1c                	lw	a5,24(a4)
   10a18:	10079863          	bnez	a5,10b28 <nontrivial_free+0x218>
   10a1c:	6b1c                	ld	a5,16(a4)
   10a1e:	01c70813          	addi	a6,a4,28
   10a22:	6794                	ld	a3,8(a5)
   10a24:	4789                	li	a5,2
   10a26:	00d797bb          	sllw	a5,a5,a3
   10a2a:	fff7861b          	addiw	a2,a5,-1
   10a2e:	40f006bb          	negw	a3,a5
   10a32:	4f5c                	lw	a5,28(a4)
   10a34:	0007851b          	sext.w	a0,a5
   10a38:	88be                	mv	a7,a5
   10a3a:	8ff5                	and	a5,a5,a3
   10a3c:	2781                	sext.w	a5,a5
   10a3e:	160825af          	lr.w.aqrl	a1,(a6)
   10a42:	00a59663          	bne	a1,a0,10a4e <nontrivial_free+0x13e>
   10a46:	1ef8232f          	sc.w.aqrl	t1,a5,(a6)
   10a4a:	fe031ae3          	bnez	t1,10a3e <nontrivial_free+0x12e>
   10a4e:	0005879b          	sext.w	a5,a1
   10a52:	fef510e3          	bne	a0,a5,10a32 <nontrivial_free+0x122>
   10a56:	011677b3          	and	a5,a2,a7
   10a5a:	2781                	sext.w	a5,a5
   10a5c:	cf1c                	sw	a5,24(a4)
   10a5e:	7014                	ld	a3,32(s0)
   10a60:	02f00793          	li	a5,47
   10a64:	0066d713          	srli	a4,a3,0x6
   10a68:	03f77613          	andi	a2,a4,63
   10a6c:	8732                	mv	a4,a2
   10a6e:	02c7c063          	blt	a5,a2,10a8e <nontrivial_free+0x17e>
   10a72:	03a60593          	addi	a1,a2,58
   10a76:	058e                	slli	a1,a1,0x3
   10a78:	00007797          	auipc	a5,0x7
   10a7c:	7f878793          	addi	a5,a5,2040 # 18270 <__malloc_context>
   10a80:	97ae                	add	a5,a5,a1
   10a82:	638c                	ld	a1,0(a5)
   10a84:	01f6f513          	andi	a0,a3,31
   10a88:	2505                	addiw	a0,a0,1
   10a8a:	8d89                	sub	a1,a1,a0
   10a8c:	e38c                	sd	a1,0(a5)
   10a8e:	77fd                	lui	a5,0xfffff
   10a90:	8ff5                	and	a5,a5,a3
   10a92:	01043903          	ld	s2,16(s0)
   10a96:	c3dd                	beqz	a5,10b3c <nontrivial_free+0x22c>
   10a98:	00007697          	auipc	a3,0x7
   10a9c:	7d868693          	addi	a3,a3,2008 # 18270 <__malloc_context>
   10aa0:	3906c783          	lbu	a5,912(a3)
   10aa4:	0ff00593          	li	a1,255
   10aa8:	08b79663          	bne	a5,a1,10b34 <nontrivial_free+0x224>
   10aac:	87b6                	mv	a5,a3
   10aae:	00007597          	auipc	a1,0x7
   10ab2:	7e258593          	addi	a1,a1,2018 # 18290 <__malloc_context+0x20>
   10ab6:	34078823          	sb	zero,848(a5) # fffffffffffff350 <__BSS_END__+0xfffffffffffe6788>
   10aba:	0785                	addi	a5,a5,1
   10abc:	feb79de3          	bne	a5,a1,10ab6 <nontrivial_free+0x1a6>
   10ac0:	4785                	li	a5,1
   10ac2:	38f68823          	sb	a5,912(a3)
   10ac6:	3665                	addiw	a2,a2,-7
   10ac8:	45fd                	li	a1,31
   10aca:	00c5e663          	bltu	a1,a2,10ad6 <nontrivial_free+0x1c6>
   10ace:	3765                	addiw	a4,a4,-7
   10ad0:	96ba                	add	a3,a3,a4
   10ad2:	34f68823          	sb	a5,848(a3)
   10ad6:	7004                	ld	s1,32(s0)
   10ad8:	80b1                	srli	s1,s1,0xc
   10ada:	04b2                	slli	s1,s1,0xc
   10adc:	00043023          	sd	zero,0(s0)
   10ae0:	00043423          	sd	zero,8(s0)
   10ae4:	00043823          	sd	zero,16(s0)
   10ae8:	00043c23          	sd	zero,24(s0)
   10aec:	02043023          	sd	zero,32(s0)
   10af0:	85a2                	mv	a1,s0
   10af2:	00007517          	auipc	a0,0x7
   10af6:	78e50513          	addi	a0,a0,1934 # 18280 <__malloc_context+0x10>
   10afa:	d01ff0ef          	jal	ra,107fa <queue>
   10afe:	e04a                	sd	s2,0(sp)
   10b00:	e426                	sd	s1,8(sp)
   10b02:	70a6                	ld	ra,104(sp)
   10b04:	7406                	ld	s0,96(sp)
   10b06:	6502                	ld	a0,0(sp)
   10b08:	65a2                	ld	a1,8(sp)
   10b0a:	64e6                	ld	s1,88(sp)
   10b0c:	6946                	ld	s2,80(sp)
   10b0e:	69a6                	ld	s3,72(sp)
   10b10:	6a06                	ld	s4,64(sp)
   10b12:	7ae2                	ld	s5,56(sp)
   10b14:	7b42                	ld	s6,48(sp)
   10b16:	7ba2                	ld	s7,40(sp)
   10b18:	6165                	addi	sp,sp,112
   10b1a:	8082                	ret
   10b1c:	f40a01e3          	beqz	s4,10a5e <nontrivial_free+0x14e>
   10b20:	02f00793          	li	a5,47
   10b24:	ea97dae3          	bge	a5,s1,109d8 <nontrivial_free+0xc8>
   10b28:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10b2c:	9002                	ebreak
   10b2e:	0007b023          	sd	zero,0(a5)
   10b32:	bdc1                	j	10a02 <nontrivial_free+0xf2>
   10b34:	2785                	addiw	a5,a5,1
   10b36:	0ff7f793          	zext.b	a5,a5
   10b3a:	b761                	j	10ac2 <nontrivial_free+0x1b2>
   10b3c:	854a                	mv	a0,s2
   10b3e:	ce5ff0ef          	jal	ra,10822 <get_meta>
   10b42:	ffd94583          	lbu	a1,-3(s2)
   10b46:	00093023          	sd	zero,0(s2)
   10b4a:	89fd                	andi	a1,a1,31
   10b4c:	dc5ff0ef          	jal	ra,10910 <nontrivial_free>
   10b50:	892a                	mv	s2,a0
   10b52:	84ae                	mv	s1,a1
   10b54:	b761                	j	10adc <nontrivial_free+0x1cc>
   10b56:	020a9763          	bnez	s5,10b84 <nontrivial_free+0x274>
   10b5a:	02f00793          	li	a5,47
   10b5e:	fc97c5e3          	blt	a5,s1,10b28 <nontrivial_free+0x218>
   10b62:	00a48793          	addi	a5,s1,10
   10b66:	00007517          	auipc	a0,0x7
   10b6a:	70a50513          	addi	a0,a0,1802 # 18270 <__malloc_context>
   10b6e:	078e                	slli	a5,a5,0x3
   10b70:	97aa                	add	a5,a5,a0
   10b72:	639c                	ld	a5,0(a5)
   10b74:	00878863          	beq	a5,s0,10b84 <nontrivial_free+0x274>
   10b78:	04a9                	addi	s1,s1,10
   10b7a:	048e                	slli	s1,s1,0x3
   10b7c:	85a2                	mv	a1,s0
   10b7e:	9526                	add	a0,a0,s1
   10b80:	c7bff0ef          	jal	ra,107fa <queue>
   10b84:	01c40613          	addi	a2,s0,28
   10b88:	4c5c                	lw	a5,28(s0)
   10b8a:	0007869b          	sext.w	a3,a5
   10b8e:	00f9e7b3          	or	a5,s3,a5
   10b92:	1606272f          	lr.w.aqrl	a4,(a2)
   10b96:	00d71563          	bne	a4,a3,10ba0 <nontrivial_free+0x290>
   10b9a:	1ef625af          	sc.w.aqrl	a1,a5,(a2)
   10b9e:	f9f5                	bnez	a1,10b92 <nontrivial_free+0x282>
   10ba0:	0007079b          	sext.w	a5,a4
   10ba4:	fef692e3          	bne	a3,a5,10b88 <nontrivial_free+0x278>
   10ba8:	e002                	sd	zero,0(sp)
   10baa:	e402                	sd	zero,8(sp)
   10bac:	bf99                	j	10b02 <nontrivial_free+0x1f2>
   10bae:	fa0a8ae3          	beqz	s5,10b62 <nontrivial_free+0x252>
   10bb2:	bfc9                	j	10b84 <nontrivial_free+0x274>

0000000000010bb4 <__libc_free>:
   10bb4:	1a050263          	beqz	a0,10d58 <__libc_free+0x1a4>
   10bb8:	7159                	addi	sp,sp,-112
   10bba:	eca6                	sd	s1,88(sp)
   10bbc:	84aa                	mv	s1,a0
   10bbe:	f486                	sd	ra,104(sp)
   10bc0:	f0a2                	sd	s0,96(sp)
   10bc2:	e8ca                	sd	s2,80(sp)
   10bc4:	e4ce                	sd	s3,72(sp)
   10bc6:	e0d2                	sd	s4,64(sp)
   10bc8:	fc56                	sd	s5,56(sp)
   10bca:	f85a                	sd	s6,48(sp)
   10bcc:	f45e                	sd	s7,40(sp)
   10bce:	f062                	sd	s8,32(sp)
   10bd0:	c53ff0ef          	jal	ra,10822 <get_meta>
   10bd4:	ffd4c903          	lbu	s2,-3(s1)
   10bd8:	842a                	mv	s0,a0
   10bda:	d07ff0ef          	jal	ra,108e0 <get_stride>
   10bde:	01f97a93          	andi	s5,s2,31
   10be2:	89d6                	mv	s3,s5
   10be4:	02aa8ab3          	mul	s5,s5,a0
   10be8:	01043a03          	ld	s4,16(s0)
   10bec:	ffc50593          	addi	a1,a0,-4
   10bf0:	00595913          	srli	s2,s2,0x5
   10bf4:	0a41                	addi	s4,s4,16
   10bf6:	4691                	li	a3,4
   10bf8:	874a                	mv	a4,s2
   10bfa:	9a56                	add	s4,s4,s5
   10bfc:	00ba07b3          	add	a5,s4,a1
   10c00:	0326f563          	bgeu	a3,s2,10c2a <__libc_free+0x76>
   10c04:	4715                	li	a4,5
   10c06:	00e90563          	beq	s2,a4,10c10 <__libc_free+0x5c>
   10c0a:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10c0e:	9002                	ebreak
   10c10:	ffc7e703          	lwu	a4,-4(a5)
   10c14:	00e6e563          	bltu	a3,a4,10c1e <__libc_free+0x6a>
   10c18:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10c1c:	9002                	ebreak
   10c1e:	ffb7c683          	lbu	a3,-5(a5)
   10c22:	c681                	beqz	a3,10c2a <__libc_free+0x76>
   10c24:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10c28:	9002                	ebreak
   10c2a:	409786b3          	sub	a3,a5,s1
   10c2e:	00e6f563          	bgeu	a3,a4,10c38 <__libc_free+0x84>
   10c32:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10c36:	9002                	ebreak
   10c38:	40e78733          	sub	a4,a5,a4
   10c3c:	00074703          	lbu	a4,0(a4)
   10c40:	c701                	beqz	a4,10c48 <__libc_free+0x94>
   10c42:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10c46:	9002                	ebreak
   10c48:	0007c703          	lbu	a4,0(a5)
   10c4c:	c701                	beqz	a4,10c54 <__libc_free+0xa0>
   10c4e:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10c52:	9002                	ebreak
   10c54:	7018                	ld	a4,32(s0)
   10c56:	4b09                	li	s6,2
   10c58:	9d818b93          	addi	s7,gp,-1576 # 181d8 <__libc>
   10c5c:	00eb1b3b          	sllw	s6,s6,a4
   10c60:	577d                	li	a4,-1
   10c62:	fee48ea3          	sb	a4,-3(s1)
   10c66:	030bb703          	ld	a4,48(s7)
   10c6a:	fffa0693          	addi	a3,s4,-1
   10c6e:	4a85                	li	s5,1
   10c70:	8fb5                	xor	a5,a5,a3
   10c72:	fe049f23          	sh	zero,-2(s1)
   10c76:	00171693          	slli	a3,a4,0x1
   10c7a:	013a9abb          	sllw	s5,s5,s3
   10c7e:	3b7d                	addiw	s6,s6,-1
   10c80:	02d7ed63          	bltu	a5,a3,10cba <__libc_free+0x106>
   10c84:	701c                	ld	a5,32(s0)
   10c86:	8bfd                	andi	a5,a5,31
   10c88:	cb8d                	beqz	a5,10cba <__libc_free+0x106>
   10c8a:	fff70793          	addi	a5,a4,-1
   10c8e:	414004b3          	neg	s1,s4
   10c92:	8cfd                	and	s1,s1,a5
   10c94:	8d85                	sub	a1,a1,s1
   10c96:	40e00733          	neg	a4,a4
   10c9a:	8df9                	and	a1,a1,a4
   10c9c:	cd99                	beqz	a1,10cba <__libc_free+0x106>
   10c9e:	e42e                	sd	a1,8(sp)
   10ca0:	34d020ef          	jal	ra,137ec <__errno_location>
   10ca4:	00052c03          	lw	s8,0(a0)
   10ca8:	65a2                	ld	a1,8(sp)
   10caa:	892a                	mv	s2,a0
   10cac:	4621                	li	a2,8
   10cae:	009a0533          	add	a0,s4,s1
   10cb2:	46f000ef          	jal	ra,11920 <__madvise>
   10cb6:	01892023          	sw	s8,0(s2)
   10cba:	01c40613          	addi	a2,s0,28
   10cbe:	4c5c                	lw	a5,28(s0)
   10cc0:	4c18                	lw	a4,24(s0)
   10cc2:	0007869b          	sext.w	a3,a5
   10cc6:	8f5d                	or	a4,a4,a5
   10cc8:	00eaf5b3          	and	a1,s5,a4
   10ccc:	c581                	beqz	a1,10cd4 <__libc_free+0x120>
   10cce:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10cd2:	9002                	ebreak
   10cd4:	c3b9                	beqz	a5,10d1a <__libc_free+0x166>
   10cd6:	00ea873b          	addw	a4,s5,a4
   10cda:	05670063          	beq	a4,s6,10d1a <__libc_free+0x166>
   10cde:	003bc703          	lbu	a4,3(s7)
   10ce2:	00fa87bb          	addw	a5,s5,a5
   10ce6:	ef11                	bnez	a4,10d02 <__libc_free+0x14e>
   10ce8:	cc5c                	sw	a5,28(s0)
   10cea:	70a6                	ld	ra,104(sp)
   10cec:	7406                	ld	s0,96(sp)
   10cee:	64e6                	ld	s1,88(sp)
   10cf0:	6946                	ld	s2,80(sp)
   10cf2:	69a6                	ld	s3,72(sp)
   10cf4:	6a06                	ld	s4,64(sp)
   10cf6:	7ae2                	ld	s5,56(sp)
   10cf8:	7b42                	ld	s6,48(sp)
   10cfa:	7ba2                	ld	s7,40(sp)
   10cfc:	7c02                	ld	s8,32(sp)
   10cfe:	6165                	addi	sp,sp,112
   10d00:	8082                	ret
   10d02:	1606272f          	lr.w.aqrl	a4,(a2)
   10d06:	00d71563          	bne	a4,a3,10d10 <__libc_free+0x15c>
   10d0a:	1ef625af          	sc.w.aqrl	a1,a5,(a2)
   10d0e:	f9f5                	bnez	a1,10d02 <__libc_free+0x14e>
   10d10:	0007079b          	sext.w	a5,a4
   10d14:	fcf68be3          	beq	a3,a5,10cea <__libc_free+0x136>
   10d18:	b75d                	j	10cbe <__libc_free+0x10a>
   10d1a:	003bc783          	lbu	a5,3(s7)
   10d1e:	c789                	beqz	a5,10d28 <__libc_free+0x174>
   10d20:	e1018513          	addi	a0,gp,-496 # 18610 <__malloc_lock>
   10d24:	79a020ef          	jal	ra,134be <__lock>
   10d28:	8522                	mv	a0,s0
   10d2a:	85ce                	mv	a1,s3
   10d2c:	be5ff0ef          	jal	ra,10910 <nontrivial_free>
   10d30:	842e                	mv	s0,a1
   10d32:	e82a                	sd	a0,16(sp)
   10d34:	e1018513          	addi	a0,gp,-496 # 18610 <__malloc_lock>
   10d38:	ec2e                	sd	a1,24(sp)
   10d3a:	04f020ef          	jal	ra,13588 <__unlock>
   10d3e:	d455                	beqz	s0,10cea <__libc_free+0x136>
   10d40:	2ad020ef          	jal	ra,137ec <__errno_location>
   10d44:	00052903          	lw	s2,0(a0)
   10d48:	84aa                	mv	s1,a0
   10d4a:	6542                	ld	a0,16(sp)
   10d4c:	85a2                	mv	a1,s0
   10d4e:	49d000ef          	jal	ra,119ea <__munmap>
   10d52:	0124a023          	sw	s2,0(s1)
   10d56:	bf51                	j	10cea <__libc_free+0x136>
   10d58:	8082                	ret

0000000000010d5a <queue>:
   10d5a:	659c                	ld	a5,8(a1)
   10d5c:	c781                	beqz	a5,10d64 <queue+0xa>
   10d5e:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10d62:	9002                	ebreak
   10d64:	619c                	ld	a5,0(a1)
   10d66:	ffe5                	bnez	a5,10d5e <queue+0x4>
   10d68:	611c                	ld	a5,0(a0)
   10d6a:	cb81                	beqz	a5,10d7a <queue+0x20>
   10d6c:	e59c                	sd	a5,8(a1)
   10d6e:	639c                	ld	a5,0(a5)
   10d70:	e19c                	sd	a5,0(a1)
   10d72:	e78c                	sd	a1,8(a5)
   10d74:	659c                	ld	a5,8(a1)
   10d76:	e38c                	sd	a1,0(a5)
   10d78:	8082                	ret
   10d7a:	e58c                	sd	a1,8(a1)
   10d7c:	e18c                	sd	a1,0(a1)
   10d7e:	e10c                	sd	a1,0(a0)
   10d80:	8082                	ret

0000000000010d82 <get_stride>:
   10d82:	7108                	ld	a0,32(a0)
   10d84:	01f57793          	andi	a5,a0,31
   10d88:	eb81                	bnez	a5,10d98 <get_stride+0x16>
   10d8a:	77fd                	lui	a5,0xfffff
   10d8c:	8fe9                	and	a5,a5,a0
   10d8e:	c789                	beqz	a5,10d98 <get_stride+0x16>
   10d90:	8131                	srli	a0,a0,0xc
   10d92:	0532                	slli	a0,a0,0xc
   10d94:	1541                	addi	a0,a0,-16
   10d96:	8082                	ret
   10d98:	8115                	srli	a0,a0,0x5
   10d9a:	07e57513          	andi	a0,a0,126
   10d9e:	00005797          	auipc	a5,0x5
   10da2:	00278793          	addi	a5,a5,2 # 15da0 <__malloc_size_classes>
   10da6:	97aa                	add	a5,a5,a0
   10da8:	0007d503          	lhu	a0,0(a5)
   10dac:	0045151b          	slliw	a0,a0,0x4
   10db0:	8082                	ret

0000000000010db2 <enframe>:
   10db2:	7179                	addi	sp,sp,-48
   10db4:	f022                	sd	s0,32(sp)
   10db6:	ec26                	sd	s1,24(sp)
   10db8:	8436                	mv	s0,a3
   10dba:	84b2                	mv	s1,a2
   10dbc:	e84a                	sd	s2,16(sp)
   10dbe:	e44e                	sd	s3,8(sp)
   10dc0:	892e                	mv	s2,a1
   10dc2:	89aa                	mv	s3,a0
   10dc4:	f406                	sd	ra,40(sp)
   10dc6:	fbdff0ef          	jal	ra,10d82 <get_stride>
   10dca:	87aa                	mv	a5,a0
   10dcc:	02f906b3          	mul	a3,s2,a5
   10dd0:	40950733          	sub	a4,a0,s1
   10dd4:	0109b503          	ld	a0,16(s3)
   10dd8:	1771                	addi	a4,a4,-4
   10dda:	17f1                	addi	a5,a5,-4
   10ddc:	0541                	addi	a0,a0,16
   10dde:	00475613          	srli	a2,a4,0x4
   10de2:	9536                	add	a0,a0,a3
   10de4:	ffd54583          	lbu	a1,-3(a0)
   10de8:	97aa                	add	a5,a5,a0
   10dea:	0ff47693          	zext.b	a3,s0
   10dee:	c591                	beqz	a1,10dfa <enframe+0x48>
   10df0:	ffe55683          	lhu	a3,-2(a0)
   10df4:	2685                	addiw	a3,a3,1
   10df6:	0ff6f693          	zext.b	a3,a3
   10dfa:	ffc54583          	lbu	a1,-4(a0)
   10dfe:	c581                	beqz	a1,10e06 <enframe+0x54>
   10e00:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10e04:	9002                	ebreak
   10e06:	02d67263          	bgeu	a2,a3,10e2a <enframe+0x78>
   10e0a:	8315                	srli	a4,a4,0x5
   10e0c:	8f51                	or	a4,a4,a2
   10e0e:	00275593          	srli	a1,a4,0x2
   10e12:	8f4d                	or	a4,a4,a1
   10e14:	00475593          	srli	a1,a4,0x4
   10e18:	8f4d                	or	a4,a4,a1
   10e1a:	8ef9                	and	a3,a3,a4
   10e1c:	2681                	sext.w	a3,a3
   10e1e:	00d67663          	bgeu	a2,a3,10e2a <enframe+0x78>
   10e22:	9e91                	subw	a3,a3,a2
   10e24:	36fd                	addiw	a3,a3,-1
   10e26:	fcd66de3          	bltu	a2,a3,10e00 <enframe+0x4e>
   10e2a:	ca99                	beqz	a3,10e40 <enframe+0x8e>
   10e2c:	fed51f23          	sh	a3,-2(a0)
   10e30:	5701                	li	a4,-32
   10e32:	0046969b          	slliw	a3,a3,0x4
   10e36:	fee50ea3          	sb	a4,-3(a0)
   10e3a:	9536                	add	a0,a0,a3
   10e3c:	fe050e23          	sb	zero,-4(a0)
   10e40:	0109b703          	ld	a4,16(s3)
   10e44:	ff250ea3          	sb	s2,-3(a0)
   10e48:	0741                	addi	a4,a4,16
   10e4a:	40e50733          	sub	a4,a0,a4
   10e4e:	8311                	srli	a4,a4,0x4
   10e50:	fee51f23          	sh	a4,-2(a0)
   10e54:	40a78733          	sub	a4,a5,a0
   10e58:	9f05                	subw	a4,a4,s1
   10e5a:	cf11                	beqz	a4,10e76 <enframe+0xc4>
   10e5c:	40e006bb          	negw	a3,a4
   10e60:	96be                	add	a3,a3,a5
   10e62:	00068023          	sb	zero,0(a3)
   10e66:	4691                	li	a3,4
   10e68:	00e6d763          	bge	a3,a4,10e76 <enframe+0xc4>
   10e6c:	fee7ae23          	sw	a4,-4(a5)
   10e70:	fe078da3          	sb	zero,-5(a5)
   10e74:	4715                	li	a4,5
   10e76:	ffd54783          	lbu	a5,-3(a0)
   10e7a:	0057171b          	slliw	a4,a4,0x5
   10e7e:	8bfd                	andi	a5,a5,31
   10e80:	9f3d                	addw	a4,a4,a5
   10e82:	fee50ea3          	sb	a4,-3(a0)
   10e86:	70a2                	ld	ra,40(sp)
   10e88:	7402                	ld	s0,32(sp)
   10e8a:	64e2                	ld	s1,24(sp)
   10e8c:	6942                	ld	s2,16(sp)
   10e8e:	69a2                	ld	s3,8(sp)
   10e90:	6145                	addi	sp,sp,48
   10e92:	8082                	ret

0000000000010e94 <size_to_class>:
   10e94:	050d                	addi	a0,a0,3
   10e96:	8111                	srli	a0,a0,0x4
   10e98:	47a5                	li	a5,9
   10e9a:	00a7e463          	bltu	a5,a0,10ea2 <size_to_class+0xe>
   10e9e:	2501                	sext.w	a0,a0
   10ea0:	8082                	ret
   10ea2:	00150693          	addi	a3,a0,1
   10ea6:	0016d79b          	srliw	a5,a3,0x1
   10eaa:	0026d71b          	srliw	a4,a3,0x2
   10eae:	8f5d                	or	a4,a4,a5
   10eb0:	0007079b          	sext.w	a5,a4
   10eb4:	0027571b          	srliw	a4,a4,0x2
   10eb8:	8fd9                	or	a5,a5,a4
   10eba:	0007871b          	sext.w	a4,a5
   10ebe:	0047d79b          	srliw	a5,a5,0x4
   10ec2:	8f5d                	or	a4,a4,a5
   10ec4:	0007079b          	sext.w	a5,a4
   10ec8:	0087571b          	srliw	a4,a4,0x8
   10ecc:	8fd9                	or	a5,a5,a4
   10ece:	0007871b          	sext.w	a4,a5
   10ed2:	0107d79b          	srliw	a5,a5,0x10
   10ed6:	8f5d                	or	a4,a4,a5
   10ed8:	0007079b          	sext.w	a5,a4
   10edc:	fff7c793          	not	a5,a5
   10ee0:	2705                	addiw	a4,a4,1
   10ee2:	8ff9                	and	a5,a5,a4
   10ee4:	076be737          	lui	a4,0x76be
   10ee8:	6297071b          	addiw	a4,a4,1577
   10eec:	02e787bb          	mulw	a5,a5,a4
   10ef0:	00005717          	auipc	a4,0x5
   10ef4:	f1070713          	addi	a4,a4,-240 # 15e00 <debruijn32.0>
   10ef8:	00005617          	auipc	a2,0x5
   10efc:	ea860613          	addi	a2,a2,-344 # 15da0 <__malloc_size_classes>
   10f00:	01b7d79b          	srliw	a5,a5,0x1b
   10f04:	97ba                	add	a5,a5,a4
   10f06:	0007c783          	lbu	a5,0(a5)
   10f0a:	37fd                	addiw	a5,a5,-1
   10f0c:	0027951b          	slliw	a0,a5,0x2
   10f10:	0015071b          	addiw	a4,a0,1
   10f14:	0706                	slli	a4,a4,0x1
   10f16:	9732                	add	a4,a4,a2
   10f18:	00075703          	lhu	a4,0(a4)
   10f1c:	00d77363          	bgeu	a4,a3,10f22 <size_to_class+0x8e>
   10f20:	2509                	addiw	a0,a0,2
   10f22:	00151793          	slli	a5,a0,0x1
   10f26:	963e                	add	a2,a2,a5
   10f28:	00065783          	lhu	a5,0(a2)
   10f2c:	00d7f363          	bgeu	a5,a3,10f32 <size_to_class+0x9e>
   10f30:	2505                	addiw	a0,a0,1
   10f32:	8082                	ret

0000000000010f34 <rdlock>:
   10f34:	9db18783          	lb	a5,-1573(gp) # 181db <__libc+0x3>
   10f38:	c789                	beqz	a5,10f42 <rdlock+0xe>
   10f3a:	e1018513          	addi	a0,gp,-496 # 18610 <__malloc_lock>
   10f3e:	5800206f          	j	134be <__lock>
   10f42:	8082                	ret

0000000000010f44 <step_seq>:
   10f44:	a7018713          	addi	a4,gp,-1424 # 18270 <__malloc_context>
   10f48:	39074783          	lbu	a5,912(a4)
   10f4c:	0ff00693          	li	a3,255
   10f50:	00d79e63          	bne	a5,a3,10f6c <step_seq+0x28>
   10f54:	87ba                	mv	a5,a4
   10f56:	a9018693          	addi	a3,gp,-1392 # 18290 <__malloc_context+0x20>
   10f5a:	34078823          	sb	zero,848(a5)
   10f5e:	0785                	addi	a5,a5,1
   10f60:	fed79de3          	bne	a5,a3,10f5a <step_seq+0x16>
   10f64:	4785                	li	a5,1
   10f66:	38f70823          	sb	a5,912(a4)
   10f6a:	8082                	ret
   10f6c:	2785                	addiw	a5,a5,1
   10f6e:	0ff7f793          	zext.b	a5,a5
   10f72:	bfd5                	j	10f66 <step_seq+0x22>

0000000000010f74 <__malloc_atfork>:
   10f74:	00055363          	bgez	a0,10f7a <__malloc_atfork+0x6>
   10f78:	bf75                	j	10f34 <rdlock>
   10f7a:	c501                	beqz	a0,10f82 <__malloc_atfork+0xe>
   10f7c:	e001a823          	sw	zero,-496(gp) # 18610 <__malloc_lock>
   10f80:	8082                	ret
   10f82:	e1018513          	addi	a0,gp,-496 # 18610 <__malloc_lock>
   10f86:	6020206f          	j	13588 <__unlock>

0000000000010f8a <__malloc_alloc_meta>:
   10f8a:	7139                	addi	sp,sp,-64
   10f8c:	f822                	sd	s0,48(sp)
   10f8e:	a7018413          	addi	s0,gp,-1424 # 18270 <__malloc_context>
   10f92:	441c                	lw	a5,8(s0)
   10f94:	f04a                	sd	s2,32(sp)
   10f96:	fc06                	sd	ra,56(sp)
   10f98:	f426                	sd	s1,40(sp)
   10f9a:	ec4e                	sd	s3,24(sp)
   10f9c:	e852                	sd	s4,16(sp)
   10f9e:	9d818913          	addi	s2,gp,-1576 # 181d8 <__libc>
   10fa2:	e78d                	bnez	a5,10fcc <__malloc_alloc_meta+0x42>
   10fa4:	41c657b7          	lui	a5,0x41c65
   10fa8:	00810993          	addi	s3,sp,8
   10fac:	e6d78793          	addi	a5,a5,-403 # 41c64e6d <__BSS_END__+0x41c4c2a5>
   10fb0:	02f987b3          	mul	a5,s3,a5
   10fb4:	4481                	li	s1,0
   10fb6:	4a65                	li	s4,25
   10fb8:	e43e                	sd	a5,8(sp)
   10fba:	00893783          	ld	a5,8(s2)
   10fbe:	97a6                	add	a5,a5,s1
   10fc0:	6398                	ld	a4,0(a5)
   10fc2:	ef05                	bnez	a4,10ffa <__malloc_alloc_meta+0x70>
   10fc4:	67a2                	ld	a5,8(sp)
   10fc6:	e01c                	sd	a5,0(s0)
   10fc8:	4785                	li	a5,1
   10fca:	c41c                	sw	a5,8(s0)
   10fcc:	01043983          	ld	s3,16(s0)
   10fd0:	03093483          	ld	s1,48(s2)
   10fd4:	0e098863          	beqz	s3,110c4 <__malloc_alloc_meta+0x13a>
   10fd8:	0089b783          	ld	a5,8(s3)
   10fdc:	02f98963          	beq	s3,a5,1100e <__malloc_alloc_meta+0x84>
   10fe0:	0009b703          	ld	a4,0(s3)
   10fe4:	e71c                	sd	a5,8(a4)
   10fe6:	e398                	sd	a4,0(a5)
   10fe8:	6818                	ld	a4,16(s0)
   10fea:	00e99363          	bne	s3,a4,10ff0 <__malloc_alloc_meta+0x66>
   10fee:	e81c                	sd	a5,16(s0)
   10ff0:	0009b423          	sd	zero,8(s3)
   10ff4:	0009b023          	sd	zero,0(s3)
   10ff8:	a069                	j	11082 <__malloc_alloc_meta+0xf8>
   10ffa:	01471863          	bne	a4,s4,1100a <__malloc_alloc_meta+0x80>
   10ffe:	678c                	ld	a1,8(a5)
   11000:	4621                	li	a2,8
   11002:	854e                	mv	a0,s3
   11004:	05a1                	addi	a1,a1,8
   11006:	76b010ef          	jal	ra,12f70 <memcpy>
   1100a:	04c1                	addi	s1,s1,16
   1100c:	b77d                	j	10fba <__malloc_alloc_meta+0x30>
   1100e:	a801b023          	sd	zero,-1408(gp) # 18280 <__malloc_context+0x10>
   11012:	bff9                	j	10ff0 <__malloc_alloc_meta+0x66>
   11014:	0d600893          	li	a7,214
   11018:	4501                	li	a0,0
   1101a:	00000073          	ecall
   1101e:	40a007b3          	neg	a5,a0
   11022:	fff48713          	addi	a4,s1,-1
   11026:	8ff9                	and	a5,a5,a4
   11028:	953e                	add	a0,a0,a5
   1102a:	00149913          	slli	s2,s1,0x1
   1102e:	38a43c23          	sd	a0,920(s0)
   11032:	992a                	add	s2,s2,a0
   11034:	4785                	li	a5,1
   11036:	a84d                	j	110e8 <__malloc_alloc_meta+0x15e>
   11038:	cb99                	beqz	a5,1104e <__malloc_alloc_meta+0xc4>
   1103a:	39843503          	ld	a0,920(s0)
   1103e:	4781                	li	a5,0
   11040:	577d                	li	a4,-1
   11042:	03200693          	li	a3,50
   11046:	4601                	li	a2,0
   11048:	85a6                	mv	a1,s1
   1104a:	0f1000ef          	jal	ra,1193a <__mmap>
   1104e:	39243c23          	sd	s2,920(s0)
   11052:	00c4d793          	srli	a5,s1,0xc
   11056:	40990933          	sub	s2,s2,s1
   1105a:	05243423          	sd	s2,72(s0)
   1105e:	f41c                	sd	a5,40(s0)
   11060:	4a01                	li	s4,0
   11062:	a871                	j	110fe <__malloc_alloc_meta+0x174>
   11064:	0e0a0363          	beqz	s4,1114a <__malloc_alloc_meta+0x1c0>
   11068:	460d                	li	a2,3
   1106a:	85a6                	mv	a1,s1
   1106c:	854a                	mv	a0,s2
   1106e:	14b000ef          	jal	ra,119b8 <__mprotect>
   11072:	cd61                	beqz	a0,1114a <__malloc_alloc_meta+0x1c0>
   11074:	778020ef          	jal	ra,137ec <__errno_location>
   11078:	4118                	lw	a4,0(a0)
   1107a:	02600793          	li	a5,38
   1107e:	0cf70663          	beq	a4,a5,1114a <__malloc_alloc_meta+0x1c0>
   11082:	70e2                	ld	ra,56(sp)
   11084:	7442                	ld	s0,48(sp)
   11086:	74a2                	ld	s1,40(sp)
   11088:	7902                	ld	s2,32(sp)
   1108a:	6a42                	ld	s4,16(sp)
   1108c:	854e                	mv	a0,s3
   1108e:	69e2                	ld	s3,24(sp)
   11090:	6121                	addi	sp,sp,64
   11092:	8082                	ret
   11094:	0127b423          	sd	s2,8(a5)
   11098:	601c                	ld	a5,0(s0)
   1109a:	05243023          	sd	s2,64(s0)
   1109e:	0961                	addi	s2,s2,24
   110a0:	fef93423          	sd	a5,-24(s2)
   110a4:	06500793          	li	a5,101
   110a8:	fef92c23          	sw	a5,-8(s2)
   110ac:	f01c                	sd	a5,32(s0)
   110ae:	01243c23          	sd	s2,24(s0)
   110b2:	701c                	ld	a5,32(s0)
   110b4:	01843983          	ld	s3,24(s0)
   110b8:	17fd                	addi	a5,a5,-1
   110ba:	f01c                	sd	a5,32(s0)
   110bc:	02898793          	addi	a5,s3,40
   110c0:	ec1c                	sd	a5,24(s0)
   110c2:	b73d                	j	10ff0 <__malloc_alloc_meta+0x66>
   110c4:	701c                	ld	a5,32(s0)
   110c6:	f7f5                	bnez	a5,110b2 <__malloc_alloc_meta+0x128>
   110c8:	6785                	lui	a5,0x1
   110ca:	00f4f363          	bgeu	s1,a5,110d0 <__malloc_alloc_meta+0x146>
   110ce:	6485                	lui	s1,0x1
   110d0:	741c                	ld	a5,40(s0)
   110d2:	4a05                	li	s4,1
   110d4:	e78d                	bnez	a5,110fe <__malloc_alloc_meta+0x174>
   110d6:	39843903          	ld	s2,920(s0)
   110da:	57fd                	li	a5,-1
   110dc:	02f90163          	beq	s2,a5,110fe <__malloc_alloc_meta+0x174>
   110e0:	f2090ae3          	beqz	s2,11014 <__malloc_alloc_meta+0x8a>
   110e4:	9926                	add	s2,s2,s1
   110e6:	4781                	li	a5,0
   110e8:	0d600893          	li	a7,214
   110ec:	854a                	mv	a0,s2
   110ee:	00000073          	ecall
   110f2:	f4a903e3          	beq	s2,a0,11038 <__malloc_alloc_meta+0xae>
   110f6:	57fd                	li	a5,-1
   110f8:	38f43c23          	sd	a5,920(s0)
   110fc:	4a05                	li	s4,1
   110fe:	741c                	ld	a5,40(s0)
   11100:	ef95                	bnez	a5,1113c <__malloc_alloc_meta+0x1b2>
   11102:	781c                	ld	a5,48(s0)
   11104:	4909                	li	s2,2
   11106:	577d                	li	a4,-1
   11108:	00f91933          	sll	s2,s2,a5
   1110c:	032485b3          	mul	a1,s1,s2
   11110:	4781                	li	a5,0
   11112:	02200693          	li	a3,34
   11116:	4601                	li	a2,0
   11118:	4501                	li	a0,0
   1111a:	021000ef          	jal	ra,1193a <__mmap>
   1111e:	57fd                	li	a5,-1
   11120:	f6f501e3          	beq	a0,a5,11082 <__malloc_alloc_meta+0xf8>
   11124:	00c4d793          	srli	a5,s1,0xc
   11128:	197d                	addi	s2,s2,-1
   1112a:	02f90933          	mul	s2,s2,a5
   1112e:	781c                	ld	a5,48(s0)
   11130:	9526                	add	a0,a0,s1
   11132:	e428                	sd	a0,72(s0)
   11134:	0785                	addi	a5,a5,1
   11136:	f81c                	sd	a5,48(s0)
   11138:	03243423          	sd	s2,40(s0)
   1113c:	04843903          	ld	s2,72(s0)
   11140:	fff48793          	addi	a5,s1,-1 # fff <exit-0xf121>
   11144:	00f977b3          	and	a5,s2,a5
   11148:	df91                	beqz	a5,11064 <__malloc_alloc_meta+0xda>
   1114a:	741c                	ld	a5,40(s0)
   1114c:	17fd                	addi	a5,a5,-1
   1114e:	f41c                	sd	a5,40(s0)
   11150:	6785                	lui	a5,0x1
   11152:	97ca                	add	a5,a5,s2
   11154:	e43c                	sd	a5,72(s0)
   11156:	603c                	ld	a5,64(s0)
   11158:	ff95                	bnez	a5,11094 <__malloc_alloc_meta+0x10a>
   1115a:	03243c23          	sd	s2,56(s0)
   1115e:	bf2d                	j	11098 <__malloc_alloc_meta+0x10e>

0000000000011160 <alloc_slot>:
   11160:	7119                	addi	sp,sp,-128
   11162:	ecce                	sd	s3,88(sp)
   11164:	00a50993          	addi	s3,a0,10
   11168:	e8d2                	sd	s4,80(sp)
   1116a:	00399713          	slli	a4,s3,0x3
   1116e:	a7018a13          	addi	s4,gp,-1424 # 18270 <__malloc_context>
   11172:	9752                	add	a4,a4,s4
   11174:	631c                	ld	a5,0(a4)
   11176:	f0ca                	sd	s2,96(sp)
   11178:	e0da                	sd	s6,64(sp)
   1117a:	fc86                	sd	ra,120(sp)
   1117c:	f8a2                	sd	s0,112(sp)
   1117e:	f4a6                	sd	s1,104(sp)
   11180:	e4d6                	sd	s5,72(sp)
   11182:	fc5e                	sd	s7,56(sp)
   11184:	f862                	sd	s8,48(sp)
   11186:	f466                	sd	s9,40(sp)
   11188:	f06a                	sd	s10,32(sp)
   1118a:	ec6e                	sd	s11,24(sp)
   1118c:	892a                	mv	s2,a0
   1118e:	8b2e                	mv	s6,a1
   11190:	cb9d                	beqz	a5,111c6 <alloc_slot+0x66>
   11192:	4f94                	lw	a3,24(a5)
   11194:	2e069363          	bnez	a3,1147a <alloc_slot+0x31a>
   11198:	4fd0                	lw	a2,28(a5)
   1119a:	6794                	ld	a3,8(a5)
   1119c:	1c061263          	bnez	a2,11360 <alloc_slot+0x200>
   111a0:	1ad78d63          	beq	a5,a3,1135a <alloc_slot+0x1fa>
   111a4:	6390                	ld	a2,0(a5)
   111a6:	e614                	sd	a3,8(a2)
   111a8:	e290                	sd	a2,0(a3)
   111aa:	6310                	ld	a2,0(a4)
   111ac:	00c79363          	bne	a5,a2,111b2 <alloc_slot+0x52>
   111b0:	e314                	sd	a3,0(a4)
   111b2:	0007b023          	sd	zero,0(a5) # 1000 <exit-0xf120>
   111b6:	0007b423          	sd	zero,8(a5)
   111ba:	00399793          	slli	a5,s3,0x3
   111be:	97d2                	add	a5,a5,s4
   111c0:	639c                	ld	a5,0(a5)
   111c2:	1a079163          	bnez	a5,11364 <alloc_slot+0x204>
   111c6:	00005c97          	auipc	s9,0x5
   111ca:	bdac8c93          	addi	s9,s9,-1062 # 15da0 <__malloc_size_classes>
   111ce:	00191793          	slli	a5,s2,0x1
   111d2:	97e6                	add	a5,a5,s9
   111d4:	0007dc03          	lhu	s8,0(a5)
   111d8:	db3ff0ef          	jal	ra,10f8a <__malloc_alloc_meta>
   111dc:	84aa                	mv	s1,a0
   111de:	004c1c1b          	slliw	s8,s8,0x4
   111e2:	557d                	li	a0,-1
   111e4:	2c048663          	beqz	s1,114b0 <alloc_slot+0x350>
   111e8:	03a90b93          	addi	s7,s2,58
   111ec:	003b9793          	slli	a5,s7,0x3
   111f0:	97d2                	add	a5,a5,s4
   111f2:	0007bd83          	ld	s11,0(a5)
   111f6:	47a1                	li	a5,8
   111f8:	a081bd03          	ld	s10,-1528(gp) # 18208 <__libc+0x30>
   111fc:	2d27c963          	blt	a5,s2,114ce <alloc_slot+0x36e>
   11200:	468d                	li	a3,3
   11202:	02d906b3          	mul	a3,s2,a3
   11206:	00005717          	auipc	a4,0x5
   1120a:	c2270713          	addi	a4,a4,-990 # 15e28 <small_cnt_tab>
   1120e:	4781                	li	a5,0
   11210:	96ba                	add	a3,a3,a4
   11212:	0006c603          	lbu	a2,0(a3)
   11216:	0026161b          	slliw	a2,a2,0x2
   1121a:	00cdf963          	bgeu	s11,a2,1122c <alloc_slot+0xcc>
   1121e:	0016c783          	lbu	a5,1(a3)
   11222:	0027979b          	slliw	a5,a5,0x2
   11226:	00fdb7b3          	sltu	a5,s11,a5
   1122a:	0785                	addi	a5,a5,1
   1122c:	468d                	li	a3,3
   1122e:	02d906b3          	mul	a3,s2,a3
   11232:	9736                	add	a4,a4,a3
   11234:	973e                	add	a4,a4,a5
   11236:	00074403          	lbu	s0,0(a4)
   1123a:	4705                	li	a4,1
   1123c:	001d5793          	srli	a5,s10,0x1
   11240:	00e41763          	bne	s0,a4,1124e <alloc_slot+0xee>
   11244:	010c0713          	addi	a4,s8,16
   11248:	00e7e363          	bltu	a5,a4,1124e <alloc_slot+0xee>
   1124c:	4409                	li	s0,2
   1124e:	03840ab3          	mul	s5,s0,s8
   11252:	010a8713          	addi	a4,s5,16
   11256:	38e7f663          	bgeu	a5,a4,115e2 <alloc_slot+0x482>
   1125a:	ff99079b          	addiw	a5,s2,-7
   1125e:	477d                	li	a4,31
   11260:	4c81                	li	s9,0
   11262:	02f76a63          	bltu	a4,a5,11296 <alloc_slot+0x136>
   11266:	97d2                	add	a5,a5,s4
   11268:	3707c703          	lbu	a4,880(a5)
   1126c:	3507c683          	lbu	a3,848(a5)
   11270:	06300c93          	li	s9,99
   11274:	00ecbcb3          	sltu	s9,s9,a4
   11278:	8636                	mv	a2,a3
   1127a:	ce91                	beqz	a3,11296 <alloc_slot+0x136>
   1127c:	390a4683          	lbu	a3,912(s4)
   11280:	9e91                	subw	a3,a3,a2
   11282:	4625                	li	a2,9
   11284:	00d64963          	blt	a2,a3,11296 <alloc_slot+0x136>
   11288:	06200693          	li	a3,98
   1128c:	26e6ec63          	bltu	a3,a4,11504 <alloc_slot+0x3a4>
   11290:	2705                	addiw	a4,a4,1
   11292:	36e78823          	sb	a4,880(a5)
   11296:	cafff0ef          	jal	ra,10f44 <step_seq>
   1129a:	00197793          	andi	a5,s2,1
   1129e:	ef81                	bnez	a5,112b6 <alloc_slot+0x156>
   112a0:	47fd                	li	a5,31
   112a2:	0127ca63          	blt	a5,s2,112b6 <alloc_slot+0x156>
   112a6:	0019079b          	addiw	a5,s2,1
   112aa:	03a78793          	addi	a5,a5,58
   112ae:	078e                	slli	a5,a5,0x3
   112b0:	97d2                	add	a5,a5,s4
   112b2:	639c                	ld	a5,0(a5)
   112b4:	9dbe                	add	s11,s11,a5
   112b6:	0024179b          	slliw	a5,s0,0x2
   112ba:	00fdfd63          	bgeu	s11,a5,112d4 <alloc_slot+0x174>
   112be:	000c9b63          	bnez	s9,112d4 <alloc_slot+0x174>
   112c2:	00397793          	andi	a5,s2,3
   112c6:	4705                	li	a4,1
   112c8:	24e79163          	bne	a5,a4,1150a <alloc_slot+0x3aa>
   112cc:	003d1793          	slli	a5,s10,0x3
   112d0:	2757e263          	bltu	a5,s5,11534 <alloc_slot+0x3d4>
   112d4:	038407b3          	mul	a5,s0,s8
   112d8:	5ac1                	li	s5,-16
   112da:	fffd0713          	addi	a4,s10,-1
   112de:	40fa8ab3          	sub	s5,s5,a5
   112e2:	01078693          	addi	a3,a5,16
   112e6:	00eafab3          	and	s5,s5,a4
   112ea:	9ab6                	add	s5,s5,a3
   112ec:	020c9a63          	bnez	s9,11320 <alloc_slot+0x1c0>
   112f0:	479d                	li	a5,7
   112f2:	0287c763          	blt	a5,s0,11320 <alloc_slot+0x1c0>
   112f6:	57b1                	li	a5,-20
   112f8:	416787b3          	sub	a5,a5,s6
   112fc:	8ff9                	and	a5,a5,a4
   112fe:	014b0693          	addi	a3,s6,20
   11302:	97b6                	add	a5,a5,a3
   11304:	010c0713          	addi	a4,s8,16
   11308:	00e7ea63          	bltu	a5,a4,1131c <alloc_slot+0x1bc>
   1130c:	002d1713          	slli	a4,s10,0x2
   11310:	00e7e863          	bltu	a5,a4,11320 <alloc_slot+0x1c0>
   11314:	00141713          	slli	a4,s0,0x1
   11318:	00edf463          	bgeu	s11,a4,11320 <alloc_slot+0x1c0>
   1131c:	8abe                	mv	s5,a5
   1131e:	4405                	li	s0,1
   11320:	4781                	li	a5,0
   11322:	577d                	li	a4,-1
   11324:	02200693          	li	a3,34
   11328:	460d                	li	a2,3
   1132a:	85d6                	mv	a1,s5
   1132c:	4501                	li	a0,0
   1132e:	60c000ef          	jal	ra,1193a <__mmap>
   11332:	57fd                	li	a5,-1
   11334:	20f51263          	bne	a0,a5,11538 <alloc_slot+0x3d8>
   11338:	a8018513          	addi	a0,gp,-1408 # 18280 <__malloc_context+0x10>
   1133c:	0004b023          	sd	zero,0(s1)
   11340:	0004b423          	sd	zero,8(s1)
   11344:	0004b823          	sd	zero,16(s1)
   11348:	0004bc23          	sd	zero,24(s1)
   1134c:	0204b023          	sd	zero,32(s1)
   11350:	85a6                	mv	a1,s1
   11352:	a09ff0ef          	jal	ra,10d5a <queue>
   11356:	557d                	li	a0,-1
   11358:	aaa1                	j	114b0 <alloc_slot+0x350>
   1135a:	00073023          	sd	zero,0(a4)
   1135e:	bd91                	j	111b2 <alloc_slot+0x52>
   11360:	e314                	sd	a3,0(a4)
   11362:	87b6                	mv	a5,a3
   11364:	7390                	ld	a2,32(a5)
   11366:	4709                	li	a4,2
   11368:	4fd4                	lw	a3,28(a5)
   1136a:	00c7173b          	sllw	a4,a4,a2
   1136e:	377d                	addiw	a4,a4,-1
   11370:	00d71b63          	bne	a4,a3,11386 <alloc_slot+0x226>
   11374:	02067613          	andi	a2,a2,32
   11378:	c619                	beqz	a2,11386 <alloc_slot+0x226>
   1137a:	679c                	ld	a5,8(a5)
   1137c:	00399713          	slli	a4,s3,0x3
   11380:	9752                	add	a4,a4,s4
   11382:	4fd4                	lw	a3,28(a5)
   11384:	e31c                	sd	a5,0(a4)
   11386:	6b8c                	ld	a1,16(a5)
   11388:	4609                	li	a2,2
   1138a:	6588                	ld	a0,8(a1)
   1138c:	00a6163b          	sllw	a2,a2,a0
   11390:	367d                	addiw	a2,a2,-1
   11392:	8ef1                	and	a3,a3,a2
   11394:	2681                	sext.w	a3,a3
   11396:	01f57713          	andi	a4,a0,31
   1139a:	ea89                	bnez	a3,113ac <alloc_slot+0x24c>
   1139c:	6794                	ld	a3,8(a5)
   1139e:	00d78c63          	beq	a5,a3,113b6 <alloc_slot+0x256>
   113a2:	00399793          	slli	a5,s3,0x3
   113a6:	97d2                	add	a5,a5,s4
   113a8:	e394                	sd	a3,0(a5)
   113aa:	87b6                	mv	a5,a3
   113ac:	4f98                	lw	a4,24(a5)
   113ae:	c725                	beqz	a4,11416 <alloc_slot+0x2b6>
   113b0:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   113b4:	9002                	ebreak
   113b6:	0027061b          	addiw	a2,a4,2
   113ba:	7298                	ld	a4,32(a3)
   113bc:	00005517          	auipc	a0,0x5
   113c0:	9e450513          	addi	a0,a0,-1564 # 15da0 <__malloc_size_classes>
   113c4:	00575813          	srli	a6,a4,0x5
   113c8:	07e87813          	andi	a6,a6,126
   113cc:	9542                	add	a0,a0,a6
   113ce:	00055503          	lhu	a0,0(a0)
   113d2:	6805                	lui	a6,0x1
   113d4:	0045131b          	slliw	t1,a0,0x4
   113d8:	026607bb          	mulw	a5,a2,t1
   113dc:	27c1                	addiw	a5,a5,16
   113de:	00f308bb          	addw	a7,t1,a5
   113e2:	fff8851b          	addiw	a0,a7,-1
   113e6:	8fa9                	xor	a5,a5,a0
   113e8:	2781                	sext.w	a5,a5
   113ea:	0307c363          	blt	a5,a6,11410 <alloc_slot+0x2b0>
   113ee:	01f77793          	andi	a5,a4,31
   113f2:	0017871b          	addiw	a4,a5,1
   113f6:	87ba                	mv	a5,a4
   113f8:	00e65363          	bge	a2,a4,113fe <alloc_slot+0x29e>
   113fc:	87b2                	mv	a5,a2
   113fe:	0085c703          	lbu	a4,8(a1)
   11402:	37fd                	addiw	a5,a5,-1
   11404:	8bfd                	andi	a5,a5,31
   11406:	9b01                	andi	a4,a4,-32
   11408:	8fd9                	or	a5,a5,a4
   1140a:	00f58423          	sb	a5,8(a1)
   1140e:	bf71                	j	113aa <alloc_slot+0x24a>
   11410:	2605                	addiw	a2,a2,1
   11412:	87c6                	mv	a5,a7
   11414:	b7e9                	j	113de <alloc_slot+0x27e>
   11416:	6b98                	ld	a4,16(a5)
   11418:	01c78813          	addi	a6,a5,28
   1141c:	6714                	ld	a3,8(a4)
   1141e:	4709                	li	a4,2
   11420:	00d7173b          	sllw	a4,a4,a3
   11424:	fff7069b          	addiw	a3,a4,-1
   11428:	40e0063b          	negw	a2,a4
   1142c:	4fd8                	lw	a4,28(a5)
   1142e:	0007051b          	sext.w	a0,a4
   11432:	88ba                	mv	a7,a4
   11434:	8f71                	and	a4,a4,a2
   11436:	2701                	sext.w	a4,a4
   11438:	160825af          	lr.w.aqrl	a1,(a6)
   1143c:	00a59663          	bne	a1,a0,11448 <alloc_slot+0x2e8>
   11440:	1ee8232f          	sc.w.aqrl	t1,a4,(a6)
   11444:	fe031ae3          	bnez	t1,11438 <alloc_slot+0x2d8>
   11448:	0005871b          	sext.w	a4,a1
   1144c:	fee510e3          	bne	a0,a4,1142c <alloc_slot+0x2cc>
   11450:	0116f733          	and	a4,a3,a7
   11454:	0007069b          	sext.w	a3,a4
   11458:	cf94                	sw	a3,24(a5)
   1145a:	dab9                	beqz	a3,113b0 <alloc_slot+0x250>
   1145c:	7398                	ld	a4,32(a5)
   1145e:	467d                	li	a2,31
   11460:	8319                	srli	a4,a4,0x6
   11462:	03f77713          	andi	a4,a4,63
   11466:	3765                	addiw	a4,a4,-7
   11468:	00e66963          	bltu	a2,a4,1147a <alloc_slot+0x31a>
   1146c:	9752                	add	a4,a4,s4
   1146e:	37074603          	lbu	a2,880(a4)
   11472:	c601                	beqz	a2,1147a <alloc_slot+0x31a>
   11474:	367d                	addiw	a2,a2,-1
   11476:	36c70823          	sb	a2,880(a4)
   1147a:	40d0063b          	negw	a2,a3
   1147e:	8e75                	and	a2,a2,a3
   11480:	9e91                	subw	a3,a3,a2
   11482:	0006071b          	sext.w	a4,a2
   11486:	cf94                	sw	a3,24(a5)
   11488:	d2070fe3          	beqz	a4,111c6 <alloc_slot+0x66>
   1148c:	40e007bb          	negw	a5,a4
   11490:	8f7d                	and	a4,a4,a5
   11492:	076be7b7          	lui	a5,0x76be
   11496:	6297879b          	addiw	a5,a5,1577
   1149a:	02f7073b          	mulw	a4,a4,a5
   1149e:	00005797          	auipc	a5,0x5
   114a2:	96278793          	addi	a5,a5,-1694 # 15e00 <debruijn32.0>
   114a6:	01b7571b          	srliw	a4,a4,0x1b
   114aa:	97ba                	add	a5,a5,a4
   114ac:	0007c503          	lbu	a0,0(a5)
   114b0:	70e6                	ld	ra,120(sp)
   114b2:	7446                	ld	s0,112(sp)
   114b4:	74a6                	ld	s1,104(sp)
   114b6:	7906                	ld	s2,96(sp)
   114b8:	69e6                	ld	s3,88(sp)
   114ba:	6a46                	ld	s4,80(sp)
   114bc:	6aa6                	ld	s5,72(sp)
   114be:	6b06                	ld	s6,64(sp)
   114c0:	7be2                	ld	s7,56(sp)
   114c2:	7c42                	ld	s8,48(sp)
   114c4:	7ca2                	ld	s9,40(sp)
   114c6:	7d02                	ld	s10,32(sp)
   114c8:	6de2                	ld	s11,24(sp)
   114ca:	6109                	addi	sp,sp,128
   114cc:	8082                	ret
   114ce:	00397713          	andi	a4,s2,3
   114d2:	00005797          	auipc	a5,0x5
   114d6:	94e78793          	addi	a5,a5,-1714 # 15e20 <med_cnt_tab>
   114da:	97ba                	add	a5,a5,a4
   114dc:	0007c403          	lbu	s0,0(a5)
   114e0:	00147793          	andi	a5,s0,1
   114e4:	e789                	bnez	a5,114ee <alloc_slot+0x38e>
   114e6:	0024179b          	slliw	a5,s0,0x2
   114ea:	00fde563          	bltu	s11,a5,114f4 <alloc_slot+0x394>
   114ee:	001007b7          	lui	a5,0x100
   114f2:	a021                	j	114fa <alloc_slot+0x39a>
   114f4:	8405                	srai	s0,s0,0x1
   114f6:	b7ed                	j	114e0 <alloc_slot+0x380>
   114f8:	8405                	srai	s0,s0,0x1
   114fa:	03840733          	mul	a4,s0,s8
   114fe:	fef77de3          	bgeu	a4,a5,114f8 <alloc_slot+0x398>
   11502:	bb25                	j	1123a <alloc_slot+0xda>
   11504:	f9600713          	li	a4,-106
   11508:	b369                	j	11292 <alloc_slot+0x132>
   1150a:	4709                	li	a4,2
   1150c:	00e79863          	bne	a5,a4,1151c <alloc_slot+0x3bc>
   11510:	002d1793          	slli	a5,s10,0x2
   11514:	dd57f0e3          	bgeu	a5,s5,112d4 <alloc_slot+0x174>
   11518:	440d                	li	s0,3
   1151a:	bb6d                	j	112d4 <alloc_slot+0x174>
   1151c:	da079ce3          	bnez	a5,112d4 <alloc_slot+0x174>
   11520:	003d1793          	slli	a5,s10,0x3
   11524:	ff57eae3          	bltu	a5,s5,11518 <alloc_slot+0x3b8>
   11528:	001d1793          	slli	a5,s10,0x1
   1152c:	db57f4e3          	bgeu	a5,s5,112d4 <alloc_slot+0x174>
   11530:	4415                	li	s0,5
   11532:	b34d                	j	112d4 <alloc_slot+0x174>
   11534:	4409                	li	s0,2
   11536:	bb79                	j	112d4 <alloc_slot+0x174>
   11538:	6785                	lui	a5,0x1
   1153a:	fff78693          	addi	a3,a5,-1 # fff <exit-0xf121>
   1153e:	17c1                	addi	a5,a5,-16
   11540:	0387d7b3          	divu	a5,a5,s8
   11544:	7098                	ld	a4,32(s1)
   11546:	00cada93          	srli	s5,s5,0xc
   1154a:	0ab2                	slli	s5,s5,0xc
   1154c:	8f75                	and	a4,a4,a3
   1154e:	01576733          	or	a4,a4,s5
   11552:	f098                	sd	a4,32(s1)
   11554:	00ca2703          	lw	a4,12(s4)
   11558:	2705                	addiw	a4,a4,1
   1155a:	00ea2623          	sw	a4,12(s4)
   1155e:	37fd                	addiw	a5,a5,-1
   11560:	0087c463          	blt	a5,s0,11568 <alloc_slot+0x408>
   11564:	fff4079b          	addiw	a5,s0,-1
   11568:	873e                	mv	a4,a5
   1156a:	0007d363          	bgez	a5,11570 <alloc_slot+0x410>
   1156e:	4701                	li	a4,0
   11570:	0007079b          	sext.w	a5,a4
   11574:	0b8e                	slli	s7,s7,0x3
   11576:	9bd2                	add	s7,s7,s4
   11578:	000bb703          	ld	a4,0(s7)
   1157c:	03f97913          	andi	s2,s2,63
   11580:	091a                	slli	s2,s2,0x6
   11582:	9722                	add	a4,a4,s0
   11584:	00ebb023          	sd	a4,0(s7)
   11588:	4709                	li	a4,2
   1158a:	00f716bb          	sllw	a3,a4,a5
   1158e:	36fd                	addiw	a3,a3,-1
   11590:	cc94                	sw	a3,24(s1)
   11592:	4c94                	lw	a3,24(s1)
   11594:	347d                	addiw	s0,s0,-1
   11596:	0087173b          	sllw	a4,a4,s0
   1159a:	9f15                	subw	a4,a4,a3
   1159c:	377d                	addiw	a4,a4,-1
   1159e:	ccd8                	sw	a4,28(s1)
   115a0:	00854703          	lbu	a4,8(a0)
   115a4:	8bfd                	andi	a5,a5,31
   115a6:	e888                	sd	a0,16(s1)
   115a8:	9b01                	andi	a4,a4,-32
   115aa:	8fd9                	or	a5,a5,a4
   115ac:	00f50423          	sb	a5,8(a0)
   115b0:	0204d783          	lhu	a5,32(s1)
   115b4:	887d                	andi	s0,s0,31
   115b6:	777d                	lui	a4,0xfffff
   115b8:	02046413          	ori	s0,s0,32
   115bc:	8ff9                	and	a5,a5,a4
   115be:	00896933          	or	s2,s2,s0
   115c2:	00f96933          	or	s2,s2,a5
   115c6:	4c9c                	lw	a5,24(s1)
   115c8:	e104                	sd	s1,0(a0)
   115ca:	00399513          	slli	a0,s3,0x3
   115ce:	37fd                	addiw	a5,a5,-1
   115d0:	9552                	add	a0,a0,s4
   115d2:	03249023          	sh	s2,32(s1)
   115d6:	cc9c                	sw	a5,24(s1)
   115d8:	85a6                	mv	a1,s1
   115da:	f80ff0ef          	jal	ra,10d5a <queue>
   115de:	4501                	li	a0,0
   115e0:	bdc1                	j	114b0 <alloc_slot+0x350>
   115e2:	00ca8593          	addi	a1,s5,12
   115e6:	852e                	mv	a0,a1
   115e8:	e42e                	sd	a1,8(sp)
   115ea:	8abff0ef          	jal	ra,10e94 <size_to_class>
   115ee:	65a2                	ld	a1,8(sp)
   115f0:	8aaa                	mv	s5,a0
   115f2:	b6fff0ef          	jal	ra,11160 <alloc_slot>
   115f6:	85aa                	mv	a1,a0
   115f8:	d40540e3          	bltz	a0,11338 <alloc_slot+0x1d8>
   115fc:	001a9793          	slli	a5,s5,0x1
   11600:	9cbe                	add	s9,s9,a5
   11602:	0aa9                	addi	s5,s5,10
   11604:	000cd603          	lhu	a2,0(s9)
   11608:	0a8e                	slli	s5,s5,0x3
   1160a:	9ad2                	add	s5,s5,s4
   1160c:	00ca2683          	lw	a3,12(s4)
   11610:	000ab503          	ld	a0,0(s5)
   11614:	0046161b          	slliw	a2,a2,0x4
   11618:	3671                	addiw	a2,a2,-4
   1161a:	f98ff0ef          	jal	ra,10db2 <enframe>
   1161e:	709c                	ld	a5,32(s1)
   11620:	00c50713          	addi	a4,a0,12
   11624:	17d2                	slli	a5,a5,0x34
   11626:	93d1                	srli	a5,a5,0x34
   11628:	f09c                	sd	a5,32(s1)
   1162a:	ffd54783          	lbu	a5,-3(a0)
   1162e:	8bfd                	andi	a5,a5,31
   11630:	fc07e793          	ori	a5,a5,-64
   11634:	fef50ea3          	sb	a5,-3(a0)
   11638:	4781                	li	a5,0
   1163a:	00070023          	sb	zero,0(a4) # fffffffffffff000 <__BSS_END__+0xfffffffffffe6438>
   1163e:	2785                	addiw	a5,a5,1
   11640:	9762                	add	a4,a4,s8
   11642:	fef45ce3          	bge	s0,a5,1163a <alloc_slot+0x4da>
   11646:	fff4079b          	addiw	a5,s0,-1
   1164a:	b72d                	j	11574 <alloc_slot+0x414>

000000000001164c <__libc_malloc_impl>:
   1164c:	77f9                	lui	a5,0xffffe
   1164e:	7139                	addi	sp,sp,-64
   11650:	17f5                	addi	a5,a5,-3
   11652:	fc06                	sd	ra,56(sp)
   11654:	f822                	sd	s0,48(sp)
   11656:	f426                	sd	s1,40(sp)
   11658:	f04a                	sd	s2,32(sp)
   1165a:	ec4e                	sd	s3,24(sp)
   1165c:	8385                	srli	a5,a5,0x1
   1165e:	0ca7e163          	bltu	a5,a0,11720 <__libc_malloc_impl+0xd4>
   11662:	000207b7          	lui	a5,0x20
   11666:	17ad                	addi	a5,a5,-21
   11668:	892a                	mv	s2,a0
   1166a:	0ca7e763          	bltu	a5,a0,11738 <__libc_malloc_impl+0xec>
   1166e:	827ff0ef          	jal	ra,10e94 <size_to_class>
   11672:	84aa                	mv	s1,a0
   11674:	8c1ff0ef          	jal	ra,10f34 <rdlock>
   11678:	00a48793          	addi	a5,s1,10
   1167c:	a7018993          	addi	s3,gp,-1424 # 18270 <__malloc_context>
   11680:	078e                	slli	a5,a5,0x3
   11682:	97ce                	add	a5,a5,s3
   11684:	6380                	ld	s0,0(a5)
   11686:	e02d                	bnez	s0,116e8 <__libc_malloc_impl+0x9c>
   11688:	ffc4879b          	addiw	a5,s1,-4
   1168c:	46ed                	li	a3,27
   1168e:	4701                	li	a4,0
   11690:	04f6ed63          	bltu	a3,a5,116ea <__libc_malloc_impl+0x9e>
   11694:	4799                	li	a5,6
   11696:	04f48a63          	beq	s1,a5,116ea <__libc_malloc_impl+0x9e>
   1169a:	0014f793          	andi	a5,s1,1
   1169e:	e7b1                	bnez	a5,116ea <__libc_malloc_impl+0x9e>
   116a0:	03a48793          	addi	a5,s1,58
   116a4:	078e                	slli	a5,a5,0x3
   116a6:	97ce                	add	a5,a5,s3
   116a8:	639c                	ld	a5,0(a5)
   116aa:	e3a1                	bnez	a5,116ea <__libc_malloc_impl+0x9e>
   116ac:	0014e793          	ori	a5,s1,1
   116b0:	2781                	sext.w	a5,a5
   116b2:	03a78713          	addi	a4,a5,58 # 2003a <__BSS_END__+0x7472>
   116b6:	070e                	slli	a4,a4,0x3
   116b8:	974e                	add	a4,a4,s3
   116ba:	6314                	ld	a3,0(a4)
   116bc:	00a78713          	addi	a4,a5,10
   116c0:	070e                	slli	a4,a4,0x3
   116c2:	974e                	add	a4,a4,s3
   116c4:	6318                	ld	a4,0(a4)
   116c6:	c709                	beqz	a4,116d0 <__libc_malloc_impl+0x84>
   116c8:	4f10                	lw	a2,24(a4)
   116ca:	e601                	bnez	a2,116d2 <__libc_malloc_impl+0x86>
   116cc:	4f58                	lw	a4,28(a4)
   116ce:	e311                	bnez	a4,116d2 <__libc_malloc_impl+0x86>
   116d0:	068d                	addi	a3,a3,3
   116d2:	4731                	li	a4,12
   116d4:	00d76363          	bltu	a4,a3,116da <__libc_malloc_impl+0x8e>
   116d8:	84be                	mv	s1,a5
   116da:	00a48793          	addi	a5,s1,10
   116de:	078e                	slli	a5,a5,0x3
   116e0:	97ce                	add	a5,a5,s3
   116e2:	6380                	ld	s0,0(a5)
   116e4:	4701                	li	a4,0
   116e6:	c011                	beqz	s0,116ea <__libc_malloc_impl+0x9e>
   116e8:	4c18                	lw	a4,24(s0)
   116ea:	40e007bb          	negw	a5,a4
   116ee:	8ff9                	and	a5,a5,a4
   116f0:	2781                	sext.w	a5,a5
   116f2:	0c078c63          	beqz	a5,117ca <__libc_malloc_impl+0x17e>
   116f6:	9f1d                	subw	a4,a4,a5
   116f8:	cc18                	sw	a4,24(s0)
   116fa:	40f0073b          	negw	a4,a5
   116fe:	8ff9                	and	a5,a5,a4
   11700:	076be737          	lui	a4,0x76be
   11704:	6297071b          	addiw	a4,a4,1577
   11708:	02e787bb          	mulw	a5,a5,a4
   1170c:	00004717          	auipc	a4,0x4
   11710:	6f470713          	addi	a4,a4,1780 # 15e00 <debruijn32.0>
   11714:	01b7d79b          	srliw	a5,a5,0x1b
   11718:	97ba                	add	a5,a5,a4
   1171a:	0007c583          	lbu	a1,0(a5)
   1171e:	a051                	j	117a2 <__libc_malloc_impl+0x156>
   11720:	0cc020ef          	jal	ra,137ec <__errno_location>
   11724:	47b1                	li	a5,12
   11726:	c11c                	sw	a5,0(a0)
   11728:	70e2                	ld	ra,56(sp)
   1172a:	7442                	ld	s0,48(sp)
   1172c:	74a2                	ld	s1,40(sp)
   1172e:	7902                	ld	s2,32(sp)
   11730:	69e2                	ld	s3,24(sp)
   11732:	4501                	li	a0,0
   11734:	6121                	addi	sp,sp,64
   11736:	8082                	ret
   11738:	01450993          	addi	s3,a0,20
   1173c:	4781                	li	a5,0
   1173e:	577d                	li	a4,-1
   11740:	02200693          	li	a3,34
   11744:	460d                	li	a2,3
   11746:	85ce                	mv	a1,s3
   11748:	4501                	li	a0,0
   1174a:	1f0000ef          	jal	ra,1193a <__mmap>
   1174e:	57fd                	li	a5,-1
   11750:	84aa                	mv	s1,a0
   11752:	fcf50be3          	beq	a0,a5,11728 <__libc_malloc_impl+0xdc>
   11756:	fdeff0ef          	jal	ra,10f34 <rdlock>
   1175a:	feaff0ef          	jal	ra,10f44 <step_seq>
   1175e:	82dff0ef          	jal	ra,10f8a <__malloc_alloc_meta>
   11762:	842a                	mv	s0,a0
   11764:	e911                	bnez	a0,11778 <__libc_malloc_impl+0x12c>
   11766:	e1018513          	addi	a0,gp,-496 # 18610 <__malloc_lock>
   1176a:	61f010ef          	jal	ra,13588 <__unlock>
   1176e:	85ce                	mv	a1,s3
   11770:	8526                	mv	a0,s1
   11772:	278000ef          	jal	ra,119ea <__munmap>
   11776:	bf4d                	j	11728 <__libc_malloc_impl+0xdc>
   11778:	6705                	lui	a4,0x1
   1177a:	01370793          	addi	a5,a4,19 # 1013 <exit-0xf10d>
   1177e:	97ca                	add	a5,a5,s2
   11780:	83b1                	srli	a5,a5,0xc
   11782:	1701                	addi	a4,a4,-32
   11784:	e904                	sd	s1,16(a0)
   11786:	07b2                	slli	a5,a5,0xc
   11788:	e088                	sd	a0,0(s1)
   1178a:	8fd9                	or	a5,a5,a4
   1178c:	a7018713          	addi	a4,gp,-1424 # 18270 <__malloc_context>
   11790:	f11c                	sd	a5,32(a0)
   11792:	475c                	lw	a5,12(a4)
   11794:	00052e23          	sw	zero,28(a0)
   11798:	00052c23          	sw	zero,24(a0)
   1179c:	2785                	addiw	a5,a5,1
   1179e:	c75c                	sw	a5,12(a4)
   117a0:	4581                	li	a1,0
   117a2:	a7c1a683          	lw	a3,-1412(gp) # 1827c <__malloc_context+0xc>
   117a6:	e1018513          	addi	a0,gp,-496 # 18610 <__malloc_lock>
   117aa:	e42e                	sd	a1,8(sp)
   117ac:	e036                	sd	a3,0(sp)
   117ae:	5db010ef          	jal	ra,13588 <__unlock>
   117b2:	8522                	mv	a0,s0
   117b4:	7442                	ld	s0,48(sp)
   117b6:	6682                	ld	a3,0(sp)
   117b8:	65a2                	ld	a1,8(sp)
   117ba:	70e2                	ld	ra,56(sp)
   117bc:	74a2                	ld	s1,40(sp)
   117be:	69e2                	ld	s3,24(sp)
   117c0:	864a                	mv	a2,s2
   117c2:	7902                	ld	s2,32(sp)
   117c4:	6121                	addi	sp,sp,64
   117c6:	decff06f          	j	10db2 <enframe>
   117ca:	85ca                	mv	a1,s2
   117cc:	8526                	mv	a0,s1
   117ce:	993ff0ef          	jal	ra,11160 <alloc_slot>
   117d2:	85aa                	mv	a1,a0
   117d4:	00055763          	bgez	a0,117e2 <__libc_malloc_impl+0x196>
   117d8:	e1018513          	addi	a0,gp,-496 # 18610 <__malloc_lock>
   117dc:	5ad010ef          	jal	ra,13588 <__unlock>
   117e0:	b7a1                	j	11728 <__libc_malloc_impl+0xdc>
   117e2:	04a9                	addi	s1,s1,10
   117e4:	048e                	slli	s1,s1,0x3
   117e6:	99a6                	add	s3,s3,s1
   117e8:	0009b403          	ld	s0,0(s3)
   117ec:	bf5d                	j	117a2 <__libc_malloc_impl+0x156>

00000000000117ee <__malloc_allzerop>:
   117ee:	00f57793          	andi	a5,a0,15
   117f2:	c781                	beqz	a5,117fa <__malloc_allzerop+0xc>
   117f4:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   117f8:	9002                	ebreak
   117fa:	ffd54603          	lbu	a2,-3(a0)
   117fe:	ffc54783          	lbu	a5,-4(a0)
   11802:	ffe55703          	lhu	a4,-2(a0)
   11806:	01f67813          	andi	a6,a2,31
   1180a:	8a7d                	andi	a2,a2,31
   1180c:	cf89                	beqz	a5,11826 <__malloc_allzerop+0x38>
   1180e:	c701                	beqz	a4,11816 <__malloc_allzerop+0x28>
   11810:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11814:	9002                	ebreak
   11816:	ff852703          	lw	a4,-8(a0)
   1181a:	67c1                	lui	a5,0x10
   1181c:	00f75563          	bge	a4,a5,11826 <__malloc_allzerop+0x38>
   11820:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11824:	9002                	ebreak
   11826:	0047179b          	slliw	a5,a4,0x4
   1182a:	8d1d                	sub	a0,a0,a5
   1182c:	ff053683          	ld	a3,-16(a0)
   11830:	ff050793          	addi	a5,a0,-16
   11834:	6a8c                	ld	a1,16(a3)
   11836:	00b78563          	beq	a5,a1,11840 <__malloc_allzerop+0x52>
   1183a:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   1183e:	9002                	ebreak
   11840:	729c                	ld	a5,32(a3)
   11842:	01f7f593          	andi	a1,a5,31
   11846:	00c5d563          	bge	a1,a2,11850 <__malloc_allzerop+0x62>
   1184a:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   1184e:	9002                	ebreak
   11850:	4e8c                	lw	a1,24(a3)
   11852:	00c5d5bb          	srlw	a1,a1,a2
   11856:	8985                	andi	a1,a1,1
   11858:	c581                	beqz	a1,11860 <__malloc_allzerop+0x72>
   1185a:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   1185e:	9002                	ebreak
   11860:	4ecc                	lw	a1,28(a3)
   11862:	00c5d63b          	srlw	a2,a1,a2
   11866:	8a05                	andi	a2,a2,1
   11868:	c601                	beqz	a2,11870 <__malloc_allzerop+0x82>
   1186a:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   1186e:	9002                	ebreak
   11870:	767d                	lui	a2,0xfffff
   11872:	8e75                	and	a2,a2,a3
   11874:	620c                	ld	a1,0(a2)
   11876:	a701b603          	ld	a2,-1424(gp) # 18270 <__malloc_context>
   1187a:	00c58563          	beq	a1,a2,11884 <__malloc_allzerop+0x96>
   1187e:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11882:	9002                	ebreak
   11884:	1141                	addi	sp,sp,-16
   11886:	e022                	sd	s0,0(sp)
   11888:	0067d413          	srli	s0,a5,0x6
   1188c:	e406                	sd	ra,8(sp)
   1188e:	03f47413          	andi	s0,s0,63
   11892:	02f00613          	li	a2,47
   11896:	02866863          	bltu	a2,s0,118c6 <__malloc_allzerop+0xd8>
   1189a:	00141593          	slli	a1,s0,0x1
   1189e:	00004617          	auipc	a2,0x4
   118a2:	50260613          	addi	a2,a2,1282 # 15da0 <__malloc_size_classes>
   118a6:	962e                	add	a2,a2,a1
   118a8:	00065603          	lhu	a2,0(a2)
   118ac:	02c8053b          	mulw	a0,a6,a2
   118b0:	00a75563          	bge	a4,a0,118ba <__malloc_allzerop+0xcc>
   118b4:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   118b8:	9002                	ebreak
   118ba:	9e29                	addw	a2,a2,a0
   118bc:	00c74f63          	blt	a4,a2,118da <__malloc_allzerop+0xec>
   118c0:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   118c4:	9002                	ebreak
   118c6:	6605                	lui	a2,0x1
   118c8:	fc060613          	addi	a2,a2,-64 # fc0 <exit-0xf160>
   118cc:	00c7f5b3          	and	a1,a5,a2
   118d0:	00c58563          	beq	a1,a2,118da <__malloc_allzerop+0xec>
   118d4:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   118d8:	9002                	ebreak
   118da:	767d                	lui	a2,0xfffff
   118dc:	8e7d                	and	a2,a2,a5
   118de:	ca09                	beqz	a2,118f0 <__malloc_allzerop+0x102>
   118e0:	83b1                	srli	a5,a5,0xc
   118e2:	07a2                	slli	a5,a5,0x8
   118e4:	17fd                	addi	a5,a5,-1
   118e6:	00e7f563          	bgeu	a5,a4,118f0 <__malloc_allzerop+0x102>
   118ea:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   118ee:	9002                	ebreak
   118f0:	02f00793          	li	a5,47
   118f4:	4505                	li	a0,1
   118f6:	0287e163          	bltu	a5,s0,11918 <__malloc_allzerop+0x12a>
   118fa:	8536                	mv	a0,a3
   118fc:	c86ff0ef          	jal	ra,10d82 <get_stride>
   11900:	0406                	slli	s0,s0,0x1
   11902:	00004797          	auipc	a5,0x4
   11906:	49e78793          	addi	a5,a5,1182 # 15da0 <__malloc_size_classes>
   1190a:	97a2                	add	a5,a5,s0
   1190c:	0007d783          	lhu	a5,0(a5)
   11910:	0047979b          	slliw	a5,a5,0x4
   11914:	00f53533          	sltu	a0,a0,a5
   11918:	60a2                	ld	ra,8(sp)
   1191a:	6402                	ld	s0,0(sp)
   1191c:	0141                	addi	sp,sp,16
   1191e:	8082                	ret

0000000000011920 <__madvise>:
   11920:	1141                	addi	sp,sp,-16
   11922:	e406                	sd	ra,8(sp)
   11924:	0e900893          	li	a7,233
   11928:	00000073          	ecall
   1192c:	70b010ef          	jal	ra,13836 <__syscall_ret>
   11930:	60a2                	ld	ra,8(sp)
   11932:	2501                	sext.w	a0,a0
   11934:	0141                	addi	sp,sp,16
   11936:	8082                	ret

0000000000011938 <__vm_wait>:
   11938:	8082                	ret

000000000001193a <__mmap>:
   1193a:	7139                	addi	sp,sp,-64
   1193c:	f822                	sd	s0,48(sp)
   1193e:	fc06                	sd	ra,56(sp)
   11940:	8436                	mv	s0,a3
   11942:	f426                	sd	s1,40(sp)
   11944:	03479693          	slli	a3,a5,0x34
   11948:	ca99                	beqz	a3,1195e <__mmap+0x24>
   1194a:	6a3010ef          	jal	ra,137ec <__errno_location>
   1194e:	47d9                	li	a5,22
   11950:	70e2                	ld	ra,56(sp)
   11952:	7442                	ld	s0,48(sp)
   11954:	c11c                	sw	a5,0(a0)
   11956:	74a2                	ld	s1,40(sp)
   11958:	557d                	li	a0,-1
   1195a:	6121                	addi	sp,sp,64
   1195c:	8082                	ret
   1195e:	56f5                	li	a3,-3
   11960:	8285                	srli	a3,a3,0x1
   11962:	00b6f663          	bgeu	a3,a1,1196e <__mmap+0x34>
   11966:	687010ef          	jal	ra,137ec <__errno_location>
   1196a:	47b1                	li	a5,12
   1196c:	b7d5                	j	11950 <__mmap+0x16>
   1196e:	01047693          	andi	a3,s0,16
   11972:	84aa                	mv	s1,a0
   11974:	ca99                	beqz	a3,1198a <__mmap+0x50>
   11976:	ec3e                	sd	a5,24(sp)
   11978:	e83a                	sd	a4,16(sp)
   1197a:	e432                	sd	a2,8(sp)
   1197c:	e02e                	sd	a1,0(sp)
   1197e:	fbbff0ef          	jal	ra,11938 <__vm_wait>
   11982:	67e2                	ld	a5,24(sp)
   11984:	6742                	ld	a4,16(sp)
   11986:	6622                	ld	a2,8(sp)
   11988:	6582                	ld	a1,0(sp)
   1198a:	0de00893          	li	a7,222
   1198e:	8526                	mv	a0,s1
   11990:	86a2                	mv	a3,s0
   11992:	00000073          	ecall
   11996:	57fd                	li	a5,-1
   11998:	00f51a63          	bne	a0,a5,119ac <__mmap+0x72>
   1199c:	e881                	bnez	s1,119ac <__mmap+0x72>
   1199e:	03047413          	andi	s0,s0,48
   119a2:	02000793          	li	a5,32
   119a6:	00f41363          	bne	s0,a5,119ac <__mmap+0x72>
   119aa:	5551                	li	a0,-12
   119ac:	7442                	ld	s0,48(sp)
   119ae:	70e2                	ld	ra,56(sp)
   119b0:	74a2                	ld	s1,40(sp)
   119b2:	6121                	addi	sp,sp,64
   119b4:	6830106f          	j	13836 <__syscall_ret>

00000000000119b8 <__mprotect>:
   119b8:	a081b703          	ld	a4,-1528(gp) # 18208 <__libc+0x30>
   119bc:	40e006b3          	neg	a3,a4
   119c0:	177d                	addi	a4,a4,-1
   119c2:	87aa                	mv	a5,a0
   119c4:	972e                	add	a4,a4,a1
   119c6:	00e785b3          	add	a1,a5,a4
   119ca:	1141                	addi	sp,sp,-16
   119cc:	8d75                	and	a0,a0,a3
   119ce:	8df5                	and	a1,a1,a3
   119d0:	e406                	sd	ra,8(sp)
   119d2:	0e200893          	li	a7,226
   119d6:	8d89                	sub	a1,a1,a0
   119d8:	00000073          	ecall
   119dc:	65b010ef          	jal	ra,13836 <__syscall_ret>
   119e0:	60a2                	ld	ra,8(sp)
   119e2:	2501                	sext.w	a0,a0
   119e4:	0141                	addi	sp,sp,16
   119e6:	8082                	ret

00000000000119e8 <dummy>:
   119e8:	8082                	ret

00000000000119ea <__munmap>:
   119ea:	1101                	addi	sp,sp,-32
   119ec:	ec06                	sd	ra,24(sp)
   119ee:	e42a                	sd	a0,8(sp)
   119f0:	e02e                	sd	a1,0(sp)
   119f2:	f47ff0ef          	jal	ra,11938 <__vm_wait>
   119f6:	6522                	ld	a0,8(sp)
   119f8:	6582                	ld	a1,0(sp)
   119fa:	0d700893          	li	a7,215
   119fe:	00000073          	ecall
   11a02:	635010ef          	jal	ra,13836 <__syscall_ret>
   11a06:	60e2                	ld	ra,24(sp)
   11a08:	2501                	sext.w	a0,a0
   11a0a:	6105                	addi	sp,sp,32
   11a0c:	8082                	ret

0000000000011a0e <printf>:
   11a0e:	711d                	addi	sp,sp,-96
   11a10:	f42e                	sd	a1,40(sp)
   11a12:	f832                	sd	a2,48(sp)
   11a14:	85aa                	mv	a1,a0
   11a16:	1030                	addi	a2,sp,40
   11a18:	00006517          	auipc	a0,0x6
   11a1c:	5e850513          	addi	a0,a0,1512 # 18000 <__stdout_FILE>
   11a20:	ec06                	sd	ra,24(sp)
   11a22:	fc36                	sd	a3,56(sp)
   11a24:	e0ba                	sd	a4,64(sp)
   11a26:	e4be                	sd	a5,72(sp)
   11a28:	e8c2                	sd	a6,80(sp)
   11a2a:	ecc6                	sd	a7,88(sp)
   11a2c:	e432                	sd	a2,8(sp)
   11a2e:	438010ef          	jal	ra,12e66 <vfprintf>
   11a32:	60e2                	ld	ra,24(sp)
   11a34:	6125                	addi	sp,sp,96
   11a36:	8082                	ret

0000000000011a38 <pop_arg>:
   11a38:	35dd                	addiw	a1,a1,-9
   11a3a:	0005871b          	sext.w	a4,a1
   11a3e:	47c5                	li	a5,17
   11a40:	0ae7e263          	bltu	a5,a4,11ae4 <pop_arg+0xac>
   11a44:	02059793          	slli	a5,a1,0x20
   11a48:	01e7d593          	srli	a1,a5,0x1e
   11a4c:	00004797          	auipc	a5,0x4
   11a50:	3f878793          	addi	a5,a5,1016 # 15e44 <small_cnt_tab+0x1c>
   11a54:	95be                	add	a1,a1,a5
   11a56:	4198                	lw	a4,0(a1)
   11a58:	1141                	addi	sp,sp,-16
   11a5a:	e022                	sd	s0,0(sp)
   11a5c:	973e                	add	a4,a4,a5
   11a5e:	e406                	sd	ra,8(sp)
   11a60:	621c                	ld	a5,0(a2)
   11a62:	842a                	mv	s0,a0
   11a64:	8702                	jr	a4
   11a66:	00878713          	addi	a4,a5,8
   11a6a:	439c                	lw	a5,0(a5)
   11a6c:	e218                	sd	a4,0(a2)
   11a6e:	e01c                	sd	a5,0(s0)
   11a70:	60a2                	ld	ra,8(sp)
   11a72:	6402                	ld	s0,0(sp)
   11a74:	0141                	addi	sp,sp,16
   11a76:	8082                	ret
   11a78:	00878713          	addi	a4,a5,8
   11a7c:	e218                	sd	a4,0(a2)
   11a7e:	0007e783          	lwu	a5,0(a5)
   11a82:	b7f5                	j	11a6e <pop_arg+0x36>
   11a84:	00878713          	addi	a4,a5,8
   11a88:	e218                	sd	a4,0(a2)
   11a8a:	00079783          	lh	a5,0(a5)
   11a8e:	b7c5                	j	11a6e <pop_arg+0x36>
   11a90:	00878713          	addi	a4,a5,8
   11a94:	e218                	sd	a4,0(a2)
   11a96:	0007d783          	lhu	a5,0(a5)
   11a9a:	bfd1                	j	11a6e <pop_arg+0x36>
   11a9c:	00878713          	addi	a4,a5,8
   11aa0:	e218                	sd	a4,0(a2)
   11aa2:	00078783          	lb	a5,0(a5)
   11aa6:	b7e1                	j	11a6e <pop_arg+0x36>
   11aa8:	00878713          	addi	a4,a5,8
   11aac:	e218                	sd	a4,0(a2)
   11aae:	0007c783          	lbu	a5,0(a5)
   11ab2:	bf75                	j	11a6e <pop_arg+0x36>
   11ab4:	00878713          	addi	a4,a5,8
   11ab8:	e218                	sd	a4,0(a2)
   11aba:	639c                	ld	a5,0(a5)
   11abc:	bf4d                	j	11a6e <pop_arg+0x36>
   11abe:	2388                	fld	fa0,0(a5)
   11ac0:	00878713          	addi	a4,a5,8
   11ac4:	e218                	sd	a4,0(a2)
   11ac6:	174040ef          	jal	ra,15c3a <__extenddftf2>
   11aca:	e008                	sd	a0,0(s0)
   11acc:	e40c                	sd	a1,8(s0)
   11ace:	b74d                	j	11a70 <pop_arg+0x38>
   11ad0:	07bd                	addi	a5,a5,15
   11ad2:	9bc1                	andi	a5,a5,-16
   11ad4:	01078713          	addi	a4,a5,16
   11ad8:	e218                	sd	a4,0(a2)
   11ada:	6398                	ld	a4,0(a5)
   11adc:	679c                	ld	a5,8(a5)
   11ade:	e118                	sd	a4,0(a0)
   11ae0:	e51c                	sd	a5,8(a0)
   11ae2:	b779                	j	11a70 <pop_arg+0x38>
   11ae4:	8082                	ret

0000000000011ae6 <fmt_u>:
   11ae6:	87aa                	mv	a5,a0
   11ae8:	46a9                	li	a3,10
   11aea:	852e                	mv	a0,a1
   11aec:	e391                	bnez	a5,11af0 <fmt_u+0xa>
   11aee:	8082                	ret
   11af0:	02d7f733          	remu	a4,a5,a3
   11af4:	157d                	addi	a0,a0,-1
   11af6:	0307071b          	addiw	a4,a4,48
   11afa:	02d7d7b3          	divu	a5,a5,a3
   11afe:	00e50023          	sb	a4,0(a0)
   11b02:	b7ed                	j	11aec <fmt_u+0x6>

0000000000011b04 <getint>:
   11b04:	0cccd637          	lui	a2,0xcccd
   11b08:	800005b7          	lui	a1,0x80000
   11b0c:	86aa                	mv	a3,a0
   11b0e:	4325                	li	t1,9
   11b10:	4501                	li	a0,0
   11b12:	ccc60613          	addi	a2,a2,-820 # ccccccc <__BSS_END__+0xccb4104>
   11b16:	5e59                	li	t3,-10
   11b18:	fff5c593          	not	a1,a1
   11b1c:	6298                	ld	a4,0(a3)
   11b1e:	00074783          	lbu	a5,0(a4)
   11b22:	fd07881b          	addiw	a6,a5,-48
   11b26:	87c2                	mv	a5,a6
   11b28:	01037363          	bgeu	t1,a6,11b2e <getint+0x2a>
   11b2c:	8082                	ret
   11b2e:	00a66e63          	bltu	a2,a0,11b4a <getint+0x46>
   11b32:	02ae08bb          	mulw	a7,t3,a0
   11b36:	557d                	li	a0,-1
   11b38:	00b88ebb          	addw	t4,a7,a1
   11b3c:	010ec463          	blt	t4,a6,11b44 <getint+0x40>
   11b40:	4117853b          	subw	a0,a5,a7
   11b44:	0705                	addi	a4,a4,1
   11b46:	e298                	sd	a4,0(a3)
   11b48:	bfd1                	j	11b1c <getint+0x18>
   11b4a:	557d                	li	a0,-1
   11b4c:	bfe5                	j	11b44 <getint+0x40>

0000000000011b4e <out>:
   11b4e:	87aa                	mv	a5,a0
   11b50:	4398                	lw	a4,0(a5)
   11b52:	852e                	mv	a0,a1
   11b54:	85b2                	mv	a1,a2
   11b56:	02077713          	andi	a4,a4,32
   11b5a:	e701                	bnez	a4,11b62 <out+0x14>
   11b5c:	863e                	mv	a2,a5
   11b5e:	7670106f          	j	13ac4 <__fwritex>
   11b62:	8082                	ret

0000000000011b64 <pad>:
   11b64:	67c9                	lui	a5,0x12
   11b66:	8f7d                	and	a4,a4,a5
   11b68:	eb35                	bnez	a4,11bdc <pad+0x78>
   11b6a:	06c6d963          	bge	a3,a2,11bdc <pad+0x78>
   11b6e:	7169                	addi	sp,sp,-304
   11b70:	f222                	sd	s0,288(sp)
   11b72:	ee26                	sd	s1,280(sp)
   11b74:	ea4a                	sd	s2,272(sp)
   11b76:	40d604bb          	subw	s1,a2,a3
   11b7a:	f606                	sd	ra,296(sp)
   11b7c:	e64e                	sd	s3,264(sp)
   11b7e:	e252                	sd	s4,256(sp)
   11b80:	10000793          	li	a5,256
   11b84:	892a                	mv	s2,a0
   11b86:	8426                	mv	s0,s1
   11b88:	0004861b          	sext.w	a2,s1
   11b8c:	0097d463          	bge	a5,s1,11b94 <pad+0x30>
   11b90:	10000613          	li	a2,256
   11b94:	898a                	mv	s3,sp
   11b96:	854e                	mv	a0,s3
   11b98:	029010ef          	jal	ra,133c0 <memset>
   11b9c:	0ff00a13          	li	s4,255
   11ba0:	029a4563          	blt	s4,s1,11bca <pad+0x66>
   11ba4:	0084561b          	srliw	a2,s0,0x8
   11ba8:	f0000793          	li	a5,-256
   11bac:	02f6063b          	mulw	a2,a2,a5
   11bb0:	85ce                	mv	a1,s3
   11bb2:	854a                	mv	a0,s2
   11bb4:	9e21                	addw	a2,a2,s0
   11bb6:	f99ff0ef          	jal	ra,11b4e <out>
   11bba:	70b2                	ld	ra,296(sp)
   11bbc:	7412                	ld	s0,288(sp)
   11bbe:	64f2                	ld	s1,280(sp)
   11bc0:	6952                	ld	s2,272(sp)
   11bc2:	69b2                	ld	s3,264(sp)
   11bc4:	6a12                	ld	s4,256(sp)
   11bc6:	6155                	addi	sp,sp,304
   11bc8:	8082                	ret
   11bca:	10000613          	li	a2,256
   11bce:	85ce                	mv	a1,s3
   11bd0:	854a                	mv	a0,s2
   11bd2:	f7dff0ef          	jal	ra,11b4e <out>
   11bd6:	f004849b          	addiw	s1,s1,-256
   11bda:	b7d9                	j	11ba0 <pad+0x3c>
   11bdc:	8082                	ret

0000000000011bde <fmt_fp>:
   11bde:	7119                	addi	sp,sp,-128
   11be0:	72f9                	lui	t0,0xffffe
   11be2:	f8a2                	sd	s0,112(sp)
   11be4:	2c028293          	addi	t0,t0,704 # ffffffffffffe2c0 <__BSS_END__+0xfffffffffffe56f8>
   11be8:	843a                	mv	s0,a4
   11bea:	6709                	lui	a4,0x2
   11bec:	f4a6                	sd	s1,104(sp)
   11bee:	f0ca                	sd	s2,96(sp)
   11bf0:	ecce                	sd	s3,88(sp)
   11bf2:	e0da                	sd	s6,64(sp)
   11bf4:	f862                	sd	s8,48(sp)
   11bf6:	f466                	sd	s9,40(sp)
   11bf8:	fc86                	sd	ra,120(sp)
   11bfa:	e8d2                	sd	s4,80(sp)
   11bfc:	e4d6                	sd	s5,72(sp)
   11bfe:	fc5e                	sd	s7,56(sp)
   11c00:	f06a                	sd	s10,32(sp)
   11c02:	ec6e                	sd	s11,24(sp)
   11c04:	89be                	mv	s3,a5
   11c06:	9116                	add	sp,sp,t0
   11c08:	77f9                	lui	a5,0xffffe
   11c0a:	d1070713          	addi	a4,a4,-752 # 1d10 <exit-0xe410>
   11c0e:	973e                	add	a4,a4,a5
   11c10:	009c                	addi	a5,sp,64
   11c12:	84aa                	mv	s1,a0
   11c14:	8cae                	mv	s9,a1
   11c16:	97ba                	add	a5,a5,a4
   11c18:	852e                	mv	a0,a1
   11c1a:	85b2                	mv	a1,a2
   11c1c:	8c32                	mv	s8,a2
   11c1e:	8936                	mv	s2,a3
   11c20:	8b42                	mv	s6,a6
   11c22:	2e07ae23          	sw	zero,764(a5) # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe5734>
   11c26:	46d010ef          	jal	ra,13892 <__signbitl>
   11c2a:	c961                	beqz	a0,11cfa <fmt_fp+0x11c>
   11c2c:	57fd                	li	a5,-1
   11c2e:	17fe                	slli	a5,a5,0x3f
   11c30:	00fc4c33          	xor	s8,s8,a5
   11c34:	4a05                	li	s4,1
   11c36:	00004a97          	auipc	s5,0x4
   11c3a:	25aa8a93          	addi	s5,s5,602 # 15e90 <small_cnt_tab+0x68>
   11c3e:	8566                	mv	a0,s9
   11c40:	85e2                	mv	a1,s8
   11c42:	427010ef          	jal	ra,13868 <__fpclassifyl>
   11c46:	4785                	li	a5,1
   11c48:	0ea7c363          	blt	a5,a0,11d2e <fmt_fp+0x150>
   11c4c:	020b7b13          	andi	s6,s6,32
   11c50:	00004b97          	auipc	s7,0x4
   11c54:	258b8b93          	addi	s7,s7,600 # 15ea8 <small_cnt_tab+0x80>
   11c58:	000b1663          	bnez	s6,11c64 <fmt_fp+0x86>
   11c5c:	00004b97          	auipc	s7,0x4
   11c60:	254b8b93          	addi	s7,s7,596 # 15eb0 <small_cnt_tab+0x88>
   11c64:	8666                	mv	a2,s9
   11c66:	86e2                	mv	a3,s8
   11c68:	8566                	mv	a0,s9
   11c6a:	85e2                	mv	a1,s8
   11c6c:	44b020ef          	jal	ra,148b6 <__eqtf2>
   11c70:	c919                	beqz	a0,11c86 <fmt_fp+0xa8>
   11c72:	00004b97          	auipc	s7,0x4
   11c76:	24eb8b93          	addi	s7,s7,590 # 15ec0 <small_cnt_tab+0x98>
   11c7a:	000b1663          	bnez	s6,11c86 <fmt_fp+0xa8>
   11c7e:	00004b97          	auipc	s7,0x4
   11c82:	23ab8b93          	addi	s7,s7,570 # 15eb8 <small_cnt_tab+0x90>
   11c86:	7741                	lui	a4,0xffff0
   11c88:	003a0b1b          	addiw	s6,s4,3
   11c8c:	177d                	addi	a4,a4,-1
   11c8e:	00e9f733          	and	a4,s3,a4
   11c92:	86da                	mv	a3,s6
   11c94:	864a                	mv	a2,s2
   11c96:	02000593          	li	a1,32
   11c9a:	8526                	mv	a0,s1
   11c9c:	ec9ff0ef          	jal	ra,11b64 <pad>
   11ca0:	8652                	mv	a2,s4
   11ca2:	85d6                	mv	a1,s5
   11ca4:	8526                	mv	a0,s1
   11ca6:	ea9ff0ef          	jal	ra,11b4e <out>
   11caa:	460d                	li	a2,3
   11cac:	85de                	mv	a1,s7
   11cae:	8526                	mv	a0,s1
   11cb0:	e9fff0ef          	jal	ra,11b4e <out>
   11cb4:	6709                	lui	a4,0x2
   11cb6:	00e9c733          	xor	a4,s3,a4
   11cba:	86da                	mv	a3,s6
   11cbc:	864a                	mv	a2,s2
   11cbe:	02000593          	li	a1,32
   11cc2:	8526                	mv	a0,s1
   11cc4:	845a                	mv	s0,s6
   11cc6:	e9fff0ef          	jal	ra,11b64 <pad>
   11cca:	012b5363          	bge	s6,s2,11cd0 <fmt_fp+0xf2>
   11cce:	844a                	mv	s0,s2
   11cd0:	0004051b          	sext.w	a0,s0
   11cd4:	6289                	lui	t0,0x2
   11cd6:	d4028293          	addi	t0,t0,-704 # 1d40 <exit-0xe3e0>
   11cda:	9116                	add	sp,sp,t0
   11cdc:	70e6                	ld	ra,120(sp)
   11cde:	7446                	ld	s0,112(sp)
   11ce0:	74a6                	ld	s1,104(sp)
   11ce2:	7906                	ld	s2,96(sp)
   11ce4:	69e6                	ld	s3,88(sp)
   11ce6:	6a46                	ld	s4,80(sp)
   11ce8:	6aa6                	ld	s5,72(sp)
   11cea:	6b06                	ld	s6,64(sp)
   11cec:	7be2                	ld	s7,56(sp)
   11cee:	7c42                	ld	s8,48(sp)
   11cf0:	7ca2                	ld	s9,40(sp)
   11cf2:	7d02                	ld	s10,32(sp)
   11cf4:	6de2                	ld	s11,24(sp)
   11cf6:	6109                	addi	sp,sp,128
   11cf8:	8082                	ret
   11cfa:	00b9d713          	srli	a4,s3,0xb
   11cfe:	8b05                	andi	a4,a4,1
   11d00:	0009879b          	sext.w	a5,s3
   11d04:	eb09                	bnez	a4,11d16 <fmt_fp+0x138>
   11d06:	8b85                	andi	a5,a5,1
   11d08:	ef89                	bnez	a5,11d22 <fmt_fp+0x144>
   11d0a:	8a2a                	mv	s4,a0
   11d0c:	00004a97          	auipc	s5,0x4
   11d10:	185a8a93          	addi	s5,s5,389 # 15e91 <small_cnt_tab+0x69>
   11d14:	b72d                	j	11c3e <fmt_fp+0x60>
   11d16:	4a05                	li	s4,1
   11d18:	00004a97          	auipc	s5,0x4
   11d1c:	17ba8a93          	addi	s5,s5,379 # 15e93 <small_cnt_tab+0x6b>
   11d20:	bf39                	j	11c3e <fmt_fp+0x60>
   11d22:	4a05                	li	s4,1
   11d24:	00004a97          	auipc	s5,0x4
   11d28:	172a8a93          	addi	s5,s5,370 # 15e96 <small_cnt_tab+0x6e>
   11d2c:	bf09                	j	11c3e <fmt_fp+0x60>
   11d2e:	7d79                	lui	s10,0xffffe
   11d30:	6b89                	lui	s7,0x2
   11d32:	2fcd0613          	addi	a2,s10,764 # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe5734>
   11d36:	d10b8793          	addi	a5,s7,-752 # 1d10 <exit-0xe410>
   11d3a:	97b2                	add	a5,a5,a2
   11d3c:	0098                	addi	a4,sp,64
   11d3e:	00e78633          	add	a2,a5,a4
   11d42:	8566                	mv	a0,s9
   11d44:	85e2                	mv	a1,s8
   11d46:	353010ef          	jal	ra,13898 <frexpl>
   11d4a:	862a                	mv	a2,a0
   11d4c:	86ae                	mv	a3,a1
   11d4e:	14c020ef          	jal	ra,13e9a <__addtf3>
   11d52:	4601                	li	a2,0
   11d54:	4681                	li	a3,0
   11d56:	8caa                	mv	s9,a0
   11d58:	8c2e                	mv	s8,a1
   11d5a:	e82a                	sd	a0,16(sp)
   11d5c:	e02e                	sd	a1,0(sp)
   11d5e:	359020ef          	jal	ra,148b6 <__eqtf2>
   11d62:	87e2                	mv	a5,s8
   11d64:	8766                	mv	a4,s9
   11d66:	cd01                	beqz	a0,11d7e <fmt_fp+0x1a0>
   11d68:	d10b8693          	addi	a3,s7,-752
   11d6c:	96ea                	add	a3,a3,s10
   11d6e:	0090                	addi	a2,sp,64
   11d70:	00c68d33          	add	s10,a3,a2
   11d74:	2fcd2683          	lw	a3,764(s10)
   11d78:	36fd                	addiw	a3,a3,-1
   11d7a:	2edd2e23          	sw	a3,764(s10)
   11d7e:	020b6693          	ori	a3,s6,32
   11d82:	e036                	sd	a3,0(sp)
   11d84:	020b6613          	ori	a2,s6,32
   11d88:	06100693          	li	a3,97
   11d8c:	2cd61263          	bne	a2,a3,12050 <fmt_fp+0x472>
   11d90:	020b7693          	andi	a3,s6,32
   11d94:	e836                	sd	a3,16(sp)
   11d96:	c291                	beqz	a3,11d9a <fmt_fp+0x1bc>
   11d98:	0aa5                	addi	s5,s5,9
   11d9a:	0004069b          	sext.w	a3,s0
   11d9e:	002a0d1b          	addiw	s10,s4,2
   11da2:	e436                	sd	a3,8(sp)
   11da4:	46e9                	li	a3,26
   11da6:	8a6a                	mv	s4,s10
   11da8:	00004d97          	auipc	s11,0x4
   11dac:	248d8d93          	addi	s11,s11,584 # 15ff0 <small_cnt_tab+0x1c8>
   11db0:	0486e463          	bltu	a3,s0,11df8 <fmt_fp+0x21a>
   11db4:	000dbc83          	ld	s9,0(s11)
   11db8:	008dbc03          	ld	s8,8(s11)
   11dbc:	4bed                	li	s7,27
   11dbe:	408b8bbb          	subw	s7,s7,s0
   11dc2:	587d                	li	a6,-1
   11dc4:	3bfd                	addiw	s7,s7,-1
   11dc6:	190b9563          	bne	s7,a6,11f50 <fmt_fp+0x372>
   11dca:	000ac603          	lbu	a2,0(s5)
   11dce:	02d00693          	li	a3,45
   11dd2:	18d61e63          	bne	a2,a3,11f6e <fmt_fp+0x390>
   11dd6:	1bfe                	slli	s7,s7,0x3f
   11dd8:	8666                	mv	a2,s9
   11dda:	86e2                	mv	a3,s8
   11ddc:	853a                	mv	a0,a4
   11dde:	0177c5b3          	xor	a1,a5,s7
   11de2:	294030ef          	jal	ra,15076 <__subtf3>
   11de6:	862a                	mv	a2,a0
   11de8:	86ae                	mv	a3,a1
   11dea:	8566                	mv	a0,s9
   11dec:	85e2                	mv	a1,s8
   11dee:	0ac020ef          	jal	ra,13e9a <__addtf3>
   11df2:	8caa                	mv	s9,a0
   11df4:	0175cc33          	xor	s8,a1,s7
   11df8:	7bf9                	lui	s7,0xffffe
   11dfa:	6689                	lui	a3,0x2
   11dfc:	300b8793          	addi	a5,s7,768 # ffffffffffffe300 <__BSS_END__+0xfffffffffffe5738>
   11e00:	d1068713          	addi	a4,a3,-752 # 1d10 <exit-0xe410>
   11e04:	973e                	add	a4,a4,a5
   11e06:	009c                	addi	a5,sp,64
   11e08:	97ba                	add	a5,a5,a4
   11e0a:	00c78593          	addi	a1,a5,12
   11e0e:	ec3e                	sd	a5,24(sp)
   11e10:	d1068793          	addi	a5,a3,-752
   11e14:	97de                	add	a5,a5,s7
   11e16:	0098                	addi	a4,sp,64
   11e18:	00e78bb3          	add	s7,a5,a4
   11e1c:	2fcba703          	lw	a4,764(s7)
   11e20:	e02e                	sd	a1,0(sp)
   11e22:	41f7551b          	sraiw	a0,a4,0x1f
   11e26:	8f29                	xor	a4,a4,a0
   11e28:	40a7053b          	subw	a0,a4,a0
   11e2c:	cbbff0ef          	jal	ra,11ae6 <fmt_u>
   11e30:	6582                	ld	a1,0(sp)
   11e32:	67e2                	ld	a5,24(sp)
   11e34:	00b51863          	bne	a0,a1,11e44 <fmt_fp+0x266>
   11e38:	03000713          	li	a4,48
   11e3c:	30eb85a3          	sb	a4,779(s7)
   11e40:	00b78513          	addi	a0,a5,11
   11e44:	6709                	lui	a4,0x2
   11e46:	77f9                	lui	a5,0xffffe
   11e48:	d1070713          	addi	a4,a4,-752 # 1d10 <exit-0xe410>
   11e4c:	973e                	add	a4,a4,a5
   11e4e:	009c                	addi	a5,sp,64
   11e50:	97ba                	add	a5,a5,a4
   11e52:	2fc7a703          	lw	a4,764(a5) # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe5734>
   11e56:	02d00793          	li	a5,45
   11e5a:	00074463          	bltz	a4,11e62 <fmt_fp+0x284>
   11e5e:	02b00793          	li	a5,43
   11e62:	fef50fa3          	sb	a5,-1(a0)
   11e66:	ffe50793          	addi	a5,a0,-2
   11e6a:	e03e                	sd	a5,0(sp)
   11e6c:	6709                	lui	a4,0x2
   11e6e:	77f9                	lui	a5,0xffffe
   11e70:	31078793          	addi	a5,a5,784 # ffffffffffffe310 <__BSS_END__+0xfffffffffffe5748>
   11e74:	d1070713          	addi	a4,a4,-752 # 1d10 <exit-0xe410>
   11e78:	973e                	add	a4,a4,a5
   11e7a:	009c                	addi	a5,sp,64
   11e7c:	00f70bb3          	add	s7,a4,a5
   11e80:	000db783          	ld	a5,0(s11)
   11e84:	2b3d                	addiw	s6,s6,15
   11e86:	ff650f23          	sb	s6,-2(a0)
   11e8a:	f03e                	sd	a5,32(sp)
   11e8c:	008db783          	ld	a5,8(s11)
   11e90:	ec5e                	sd	s7,24(sp)
   11e92:	0089fd93          	andi	s11,s3,8
   11e96:	f43e                	sd	a5,40(sp)
   11e98:	85e2                	mv	a1,s8
   11e9a:	8566                	mv	a0,s9
   11e9c:	3d9030ef          	jal	ra,15a74 <__fixtfsi>
   11ea0:	2501                	sext.w	a0,a0
   11ea2:	00004797          	auipc	a5,0x4
   11ea6:	39e78793          	addi	a5,a5,926 # 16240 <xdigits>
   11eaa:	00a78733          	add	a4,a5,a0
   11eae:	00074703          	lbu	a4,0(a4)
   11eb2:	67c2                	ld	a5,16(sp)
   11eb4:	001b8b13          	addi	s6,s7,1
   11eb8:	8f5d                	or	a4,a4,a5
   11eba:	00eb8023          	sb	a4,0(s7)
   11ebe:	4cd030ef          	jal	ra,15b8a <__floatsitf>
   11ec2:	862a                	mv	a2,a0
   11ec4:	86ae                	mv	a3,a1
   11ec6:	8566                	mv	a0,s9
   11ec8:	85e2                	mv	a1,s8
   11eca:	1ac030ef          	jal	ra,15076 <__subtf3>
   11ece:	76a2                	ld	a3,40(sp)
   11ed0:	7602                	ld	a2,32(sp)
   11ed2:	273020ef          	jal	ra,14944 <__multf3>
   11ed6:	67e2                	ld	a5,24(sp)
   11ed8:	882a                	mv	a6,a0
   11eda:	872e                	mv	a4,a1
   11edc:	40fb06b3          	sub	a3,s6,a5
   11ee0:	4785                	li	a5,1
   11ee2:	8caa                	mv	s9,a0
   11ee4:	8c2e                	mv	s8,a1
   11ee6:	02f69563          	bne	a3,a5,11f10 <fmt_fp+0x332>
   11eea:	4601                	li	a2,0
   11eec:	4681                	li	a3,0
   11eee:	fc2e                	sd	a1,56(sp)
   11ef0:	f82a                	sd	a0,48(sp)
   11ef2:	1c5020ef          	jal	ra,148b6 <__eqtf2>
   11ef6:	8866                	mv	a6,s9
   11ef8:	8762                	mv	a4,s8
   11efa:	e509                	bnez	a0,11f04 <fmt_fp+0x326>
   11efc:	00804463          	bgtz	s0,11f04 <fmt_fp+0x326>
   11f00:	000d8f63          	beqz	s11,11f1e <fmt_fp+0x340>
   11f04:	02e00793          	li	a5,46
   11f08:	002b8b13          	addi	s6,s7,2
   11f0c:	00fb80a3          	sb	a5,1(s7)
   11f10:	4601                	li	a2,0
   11f12:	4681                	li	a3,0
   11f14:	8542                	mv	a0,a6
   11f16:	85ba                	mv	a1,a4
   11f18:	19f020ef          	jal	ra,148b6 <__eqtf2>
   11f1c:	e535                	bnez	a0,11f88 <fmt_fp+0x3aa>
   11f1e:	6789                	lui	a5,0x2
   11f20:	7779                	lui	a4,0xffffe
   11f22:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   11f26:	97ba                	add	a5,a5,a4
   11f28:	0094                	addi	a3,sp,64
   11f2a:	00d78c33          	add	s8,a5,a3
   11f2e:	6782                	ld	a5,0(sp)
   11f30:	30cc0c13          	addi	s8,s8,780
   11f34:	40fc0c33          	sub	s8,s8,a5
   11f38:	800007b7          	lui	a5,0x80000
   11f3c:	ffd7c793          	xori	a5,a5,-3
   11f40:	418787b3          	sub	a5,a5,s8
   11f44:	41a787b3          	sub	a5,a5,s10
   11f48:	0487d263          	bge	a5,s0,11f8c <fmt_fp+0x3ae>
   11f4c:	557d                	li	a0,-1
   11f4e:	b359                	j	11cd4 <fmt_fp+0xf6>
   11f50:	000db603          	ld	a2,0(s11)
   11f54:	008db683          	ld	a3,8(s11)
   11f58:	8566                	mv	a0,s9
   11f5a:	85e2                	mv	a1,s8
   11f5c:	ec3e                	sd	a5,24(sp)
   11f5e:	e03a                	sd	a4,0(sp)
   11f60:	1e5020ef          	jal	ra,14944 <__multf3>
   11f64:	67e2                	ld	a5,24(sp)
   11f66:	6702                	ld	a4,0(sp)
   11f68:	8caa                	mv	s9,a0
   11f6a:	8c2e                	mv	s8,a1
   11f6c:	bd99                	j	11dc2 <fmt_fp+0x1e4>
   11f6e:	863a                	mv	a2,a4
   11f70:	86be                	mv	a3,a5
   11f72:	8566                	mv	a0,s9
   11f74:	85e2                	mv	a1,s8
   11f76:	725010ef          	jal	ra,13e9a <__addtf3>
   11f7a:	8666                	mv	a2,s9
   11f7c:	86e2                	mv	a3,s8
   11f7e:	0f8030ef          	jal	ra,15076 <__subtf3>
   11f82:	8caa                	mv	s9,a0
   11f84:	8c2e                	mv	s8,a1
   11f86:	bd8d                	j	11df8 <fmt_fp+0x21a>
   11f88:	8bda                	mv	s7,s6
   11f8a:	b739                	j	11e98 <fmt_fp+0x2ba>
   11f8c:	6789                	lui	a5,0x2
   11f8e:	31070713          	addi	a4,a4,784 # ffffffffffffe310 <__BSS_END__+0xfffffffffffe5748>
   11f92:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   11f96:	97ba                	add	a5,a5,a4
   11f98:	0098                	addi	a4,sp,64
   11f9a:	973e                	add	a4,a4,a5
   11f9c:	40eb0b33          	sub	s6,s6,a4
   11fa0:	000c079b          	sext.w	a5,s8
   11fa4:	016c0dbb          	addw	s11,s8,s6
   11fa8:	c04d                	beqz	s0,1204a <fmt_fp+0x46c>
   11faa:	fffb0713          	addi	a4,s6,-1
   11fae:	08e44e63          	blt	s0,a4,1204a <fmt_fp+0x46c>
   11fb2:	6722                	ld	a4,8(sp)
   11fb4:	0027041b          	addiw	s0,a4,2
   11fb8:	9c3d                	addw	s0,s0,a5
   11fba:	01440cbb          	addw	s9,s0,s4
   11fbe:	874e                	mv	a4,s3
   11fc0:	86e6                	mv	a3,s9
   11fc2:	864a                	mv	a2,s2
   11fc4:	02000593          	li	a1,32
   11fc8:	8526                	mv	a0,s1
   11fca:	b9bff0ef          	jal	ra,11b64 <pad>
   11fce:	85d6                	mv	a1,s5
   11fd0:	866a                	mv	a2,s10
   11fd2:	8526                	mv	a0,s1
   11fd4:	b7bff0ef          	jal	ra,11b4e <out>
   11fd8:	6741                	lui	a4,0x10
   11fda:	86e6                	mv	a3,s9
   11fdc:	00e9c733          	xor	a4,s3,a4
   11fe0:	864a                	mv	a2,s2
   11fe2:	03000593          	li	a1,48
   11fe6:	8526                	mv	a0,s1
   11fe8:	b7dff0ef          	jal	ra,11b64 <pad>
   11fec:	75f9                	lui	a1,0xffffe
   11fee:	6789                	lui	a5,0x2
   11ff0:	31058593          	addi	a1,a1,784 # ffffffffffffe310 <__BSS_END__+0xfffffffffffe5748>
   11ff4:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   11ff8:	97ae                	add	a5,a5,a1
   11ffa:	0098                	addi	a4,sp,64
   11ffc:	00e785b3          	add	a1,a5,a4
   12000:	865a                	mv	a2,s6
   12002:	8526                	mv	a0,s1
   12004:	b4bff0ef          	jal	ra,11b4e <out>
   12008:	4701                	li	a4,0
   1200a:	4681                	li	a3,0
   1200c:	41b4063b          	subw	a2,s0,s11
   12010:	03000593          	li	a1,48
   12014:	8526                	mv	a0,s1
   12016:	b4fff0ef          	jal	ra,11b64 <pad>
   1201a:	6582                	ld	a1,0(sp)
   1201c:	8662                	mv	a2,s8
   1201e:	8526                	mv	a0,s1
   12020:	b2fff0ef          	jal	ra,11b4e <out>
   12024:	00098a9b          	sext.w	s5,s3
   12028:	6709                	lui	a4,0x2
   1202a:	00eac733          	xor	a4,s5,a4
   1202e:	86e6                	mv	a3,s9
   12030:	864a                	mv	a2,s2
   12032:	02000593          	li	a1,32
   12036:	8526                	mv	a0,s1
   12038:	8a66                	mv	s4,s9
   1203a:	b2bff0ef          	jal	ra,11b64 <pad>
   1203e:	012cd363          	bge	s9,s2,12044 <fmt_fp+0x466>
   12042:	8a4a                	mv	s4,s2
   12044:	000a051b          	sext.w	a0,s4
   12048:	b171                	j	11cd4 <fmt_fp+0xf6>
   1204a:	000d841b          	sext.w	s0,s11
   1204e:	b7b5                	j	11fba <fmt_fp+0x3dc>
   12050:	00045363          	bgez	s0,12056 <fmt_fp+0x478>
   12054:	4419                	li	s0,6
   12056:	4601                	li	a2,0
   12058:	4681                	li	a3,0
   1205a:	853a                	mv	a0,a4
   1205c:	85be                	mv	a1,a5
   1205e:	ec3a                	sd	a4,24(sp)
   12060:	e83e                	sd	a5,16(sp)
   12062:	055020ef          	jal	ra,148b6 <__eqtf2>
   12066:	c91d                	beqz	a0,1209c <fmt_fp+0x4be>
   12068:	6762                	ld	a4,24(sp)
   1206a:	67c2                	ld	a5,16(sp)
   1206c:	00004697          	auipc	a3,0x4
   12070:	fe468693          	addi	a3,a3,-28 # 16050 <small_cnt_tab+0x228>
   12074:	6290                	ld	a2,0(a3)
   12076:	6694                	ld	a3,8(a3)
   12078:	853a                	mv	a0,a4
   1207a:	85be                	mv	a1,a5
   1207c:	0c9020ef          	jal	ra,14944 <__multf3>
   12080:	6709                	lui	a4,0x2
   12082:	77f9                	lui	a5,0xffffe
   12084:	d1070713          	addi	a4,a4,-752 # 1d10 <exit-0xe410>
   12088:	973e                	add	a4,a4,a5
   1208a:	009c                	addi	a5,sp,64
   1208c:	97ba                	add	a5,a5,a4
   1208e:	2fc7a703          	lw	a4,764(a5) # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe5734>
   12092:	8caa                	mv	s9,a0
   12094:	8c2e                	mv	s8,a1
   12096:	3711                	addiw	a4,a4,-28
   12098:	2ee7ae23          	sw	a4,764(a5)
   1209c:	6689                	lui	a3,0x2
   1209e:	d1068713          	addi	a4,a3,-752 # 1d10 <exit-0xe410>
   120a2:	77f9                	lui	a5,0xffffe
   120a4:	973e                	add	a4,a4,a5
   120a6:	0090                	addi	a2,sp,64
   120a8:	9732                	add	a4,a4,a2
   120aa:	2fc72303          	lw	t1,764(a4)
   120ae:	8736                	mv	a4,a3
   120b0:	b8868693          	addi	a3,a3,-1144
   120b4:	002688b3          	add	a7,a3,sp
   120b8:	00035963          	bgez	t1,120ca <fmt_fp+0x4ec>
   120bc:	33878793          	addi	a5,a5,824 # ffffffffffffe338 <__BSS_END__+0xfffffffffffe5770>
   120c0:	d1070713          	addi	a4,a4,-752
   120c4:	973e                	add	a4,a4,a5
   120c6:	00c708b3          	add	a7,a4,a2
   120ca:	00004717          	auipc	a4,0x4
   120ce:	f9670713          	addi	a4,a4,-106 # 16060 <small_cnt_tab+0x238>
   120d2:	00073d83          	ld	s11,0(a4)
   120d6:	00873b83          	ld	s7,8(a4)
   120da:	8d46                	mv	s10,a7
   120dc:	85e2                	mv	a1,s8
   120de:	8566                	mv	a0,s9
   120e0:	ec46                	sd	a7,24(sp)
   120e2:	e81a                	sd	t1,16(sp)
   120e4:	22f030ef          	jal	ra,15b12 <__fixunstfsi>
   120e8:	00ad2023          	sw	a0,0(s10)
   120ec:	2501                	sext.w	a0,a0
   120ee:	2ff030ef          	jal	ra,15bec <__floatunsitf>
   120f2:	862a                	mv	a2,a0
   120f4:	86ae                	mv	a3,a1
   120f6:	8566                	mv	a0,s9
   120f8:	85e2                	mv	a1,s8
   120fa:	77d020ef          	jal	ra,15076 <__subtf3>
   120fe:	866e                	mv	a2,s11
   12100:	86de                	mv	a3,s7
   12102:	043020ef          	jal	ra,14944 <__multf3>
   12106:	4601                	li	a2,0
   12108:	4681                	li	a3,0
   1210a:	8caa                	mv	s9,a0
   1210c:	8c2e                	mv	s8,a1
   1210e:	7a8020ef          	jal	ra,148b6 <__eqtf2>
   12112:	6342                	ld	t1,16(sp)
   12114:	68e2                	ld	a7,24(sp)
   12116:	0d11                	addi	s10,s10,4
   12118:	f171                	bnez	a0,120dc <fmt_fp+0x4fe>
   1211a:	3b9ad537          	lui	a0,0x3b9ad
   1211e:	8bc6                	mv	s7,a7
   12120:	4701                	li	a4,0
   12122:	4e75                	li	t3,29
   12124:	a0050513          	addi	a0,a0,-1536 # 3b9aca00 <__BSS_END__+0x3b993e38>
   12128:	14604263          	bgtz	t1,1226c <fmt_fp+0x68e>
   1212c:	cb11                	beqz	a4,12140 <fmt_fp+0x562>
   1212e:	6789                	lui	a5,0x2
   12130:	7779                	lui	a4,0xffffe
   12132:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   12136:	97ba                	add	a5,a5,a4
   12138:	0098                	addi	a4,sp,64
   1213a:	973e                	add	a4,a4,a5
   1213c:	2e672e23          	sw	t1,764(a4) # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe5734>
   12140:	46a5                	li	a3,9
   12142:	02d4071b          	addiw	a4,s0,45
   12146:	02d7573b          	divuw	a4,a4,a3
   1214a:	6789                	lui	a5,0x2
   1214c:	76f9                	lui	a3,0xffffe
   1214e:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   12152:	97b6                	add	a5,a5,a3
   12154:	0094                	addi	a3,sp,64
   12156:	96be                	add	a3,a3,a5
   12158:	3b9ade37          	lui	t3,0x3b9ad
   1215c:	2fc6a603          	lw	a2,764(a3) # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe5734>
   12160:	5f5d                	li	t5,-9
   12162:	4681                	li	a3,0
   12164:	4f85                	li	t6,1
   12166:	a00e0e1b          	addiw	t3,t3,-1536
   1216a:	06600293          	li	t0,102
   1216e:	2705                	addiw	a4,a4,1
   12170:	1702                	slli	a4,a4,0x20
   12172:	9301                	srli	a4,a4,0x20
   12174:	00271e93          	slli	t4,a4,0x2
   12178:	14064363          	bltz	a2,122be <fmt_fp+0x6e0>
   1217c:	ca91                	beqz	a3,12190 <fmt_fp+0x5b2>
   1217e:	6789                	lui	a5,0x2
   12180:	7779                	lui	a4,0xffffe
   12182:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   12186:	97ba                	add	a5,a5,a4
   12188:	0098                	addi	a4,sp,64
   1218a:	973e                	add	a4,a4,a5
   1218c:	2ec72e23          	sw	a2,764(a4) # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe5734>
   12190:	4301                	li	t1,0
   12192:	01abfe63          	bgeu	s7,s10,121ae <fmt_fp+0x5d0>
   12196:	41788733          	sub	a4,a7,s7
   1219a:	000ba683          	lw	a3,0(s7)
   1219e:	8709                	srai	a4,a4,0x2
   121a0:	4325                	li	t1,9
   121a2:	02e3033b          	mulw	t1,t1,a4
   121a6:	4629                	li	a2,10
   121a8:	4729                	li	a4,10
   121aa:	16e6fc63          	bgeu	a3,a4,12322 <fmt_fp+0x744>
   121ae:	6782                	ld	a5,0(sp)
   121b0:	06700613          	li	a2,103
   121b4:	4701                	li	a4,0
   121b6:	f9a78693          	addi	a3,a5,-102
   121ba:	00d036b3          	snez	a3,a3
   121be:	026686bb          	mulw	a3,a3,t1
   121c2:	40d406bb          	subw	a3,s0,a3
   121c6:	00c79463          	bne	a5,a2,121ce <fmt_fp+0x5f0>
   121ca:	00803733          	snez	a4,s0
   121ce:	40e6863b          	subw	a2,a3,a4
   121d2:	411d0733          	sub	a4,s10,a7
   121d6:	8709                	srai	a4,a4,0x2
   121d8:	177d                	addi	a4,a4,-1
   121da:	45a5                	li	a1,9
   121dc:	02b70733          	mul	a4,a4,a1
   121e0:	1ae65b63          	bge	a2,a4,12396 <fmt_fp+0x7b8>
   121e4:	00024737          	lui	a4,0x24
   121e8:	9f31                	addw	a4,a4,a2
   121ea:	4625                	li	a2,9
   121ec:	02c74c3b          	divw	s8,a4,a2
   121f0:	76c1                	lui	a3,0xffff0
   121f2:	0691                	addi	a3,a3,4
   121f4:	45a9                	li	a1,10
   121f6:	02c7673b          	remw	a4,a4,a2
   121fa:	0c0a                	slli	s8,s8,0x2
   121fc:	9c36                	add	s8,s8,a3
   121fe:	9c46                	add	s8,s8,a7
   12200:	46a9                	li	a3,10
   12202:	4625                	li	a2,9
   12204:	2705                	addiw	a4,a4,1
   12206:	12c71263          	bne	a4,a2,1232a <fmt_fp+0x74c>
   1220a:	000c2d83          	lw	s11,0(s8)
   1220e:	00068e1b          	sext.w	t3,a3
   12212:	02ddf63b          	remuw	a2,s11,a3
   12216:	8532                	mv	a0,a2
   12218:	e609                	bnez	a2,12222 <fmt_fp+0x644>
   1221a:	004c0713          	addi	a4,s8,4
   1221e:	16ed0863          	beq	s10,a4,1238e <fmt_fp+0x7b0>
   12222:	03cdd73b          	divuw	a4,s11,t3
   12226:	8b05                	andi	a4,a4,1
   12228:	ef09                	bnez	a4,12242 <fmt_fp+0x664>
   1222a:	3b9ad737          	lui	a4,0x3b9ad
   1222e:	a0070713          	addi	a4,a4,-1536 # 3b9aca00 <__BSS_END__+0x3b993e38>
   12232:	10e69063          	bne	a3,a4,12332 <fmt_fp+0x754>
   12236:	0f8bfe63          	bgeu	s7,s8,12332 <fmt_fp+0x754>
   1223a:	ffcc2703          	lw	a4,-4(s8)
   1223e:	8b05                	andi	a4,a4,1
   12240:	cb6d                	beqz	a4,12332 <fmt_fp+0x754>
   12242:	00004597          	auipc	a1,0x4
   12246:	dbe58593          	addi	a1,a1,-578 # 16000 <small_cnt_tab+0x1d8>
   1224a:	8685                	srai	a3,a3,0x1
   1224c:	6198                	ld	a4,0(a1)
   1224e:	0085bc83          	ld	s9,8(a1)
   12252:	0ed66563          	bltu	a2,a3,1233c <fmt_fp+0x75e>
   12256:	00c69663          	bne	a3,a2,12262 <fmt_fp+0x684>
   1225a:	004c0693          	addi	a3,s8,4
   1225e:	2add0f63          	beq	s10,a3,1251c <fmt_fp+0x93e>
   12262:	00004697          	auipc	a3,0x4
   12266:	dde68693          	addi	a3,a3,-546 # 16040 <small_cnt_tab+0x218>
   1226a:	a8e9                	j	12344 <fmt_fp+0x766>
   1226c:	0003061b          	sext.w	a2,t1
   12270:	006e5363          	bge	t3,t1,12276 <fmt_fp+0x698>
   12274:	4675                	li	a2,29
   12276:	ffcd0593          	addi	a1,s10,-4
   1227a:	4681                	li	a3,0
   1227c:	0175ff63          	bgeu	a1,s7,1229a <fmt_fp+0x6bc>
   12280:	c681                	beqz	a3,12288 <fmt_fp+0x6aa>
   12282:	fedbae23          	sw	a3,-4(s7)
   12286:	1bf1                	addi	s7,s7,-4
   12288:	01abf563          	bgeu	s7,s10,12292 <fmt_fp+0x6b4>
   1228c:	ffcd2703          	lw	a4,-4(s10)
   12290:	c70d                	beqz	a4,122ba <fmt_fp+0x6dc>
   12292:	40c3033b          	subw	t1,t1,a2
   12296:	4705                	li	a4,1
   12298:	bd41                	j	12128 <fmt_fp+0x54a>
   1229a:	0005e703          	lwu	a4,0(a1)
   1229e:	1682                	slli	a3,a3,0x20
   122a0:	9281                	srli	a3,a3,0x20
   122a2:	00c71733          	sll	a4,a4,a2
   122a6:	9736                	add	a4,a4,a3
   122a8:	02a776b3          	remu	a3,a4,a0
   122ac:	15f1                	addi	a1,a1,-4
   122ae:	02a75733          	divu	a4,a4,a0
   122b2:	c1d4                	sw	a3,4(a1)
   122b4:	0007069b          	sext.w	a3,a4
   122b8:	b7d1                	j	1227c <fmt_fp+0x69e>
   122ba:	1d71                	addi	s10,s10,-4
   122bc:	b7f1                	j	12288 <fmt_fp+0x6aa>
   122be:	45a5                	li	a1,9
   122c0:	01e64463          	blt	a2,t5,122c8 <fmt_fp+0x6ea>
   122c4:	40c005bb          	negw	a1,a2
   122c8:	00bf93bb          	sllw	t2,t6,a1
   122cc:	33fd                	addiw	t2,t2,-1
   122ce:	40be5c3b          	sraw	s8,t3,a1
   122d2:	86de                	mv	a3,s7
   122d4:	4501                	li	a0,0
   122d6:	03a6e963          	bltu	a3,s10,12308 <fmt_fp+0x72a>
   122da:	000ba683          	lw	a3,0(s7)
   122de:	e291                	bnez	a3,122e2 <fmt_fp+0x704>
   122e0:	0b91                	addi	s7,s7,4
   122e2:	c501                	beqz	a0,122ea <fmt_fp+0x70c>
   122e4:	00ad2023          	sw	a0,0(s10)
   122e8:	0d11                	addi	s10,s10,4
   122ea:	6782                	ld	a5,0(sp)
   122ec:	86c6                	mv	a3,a7
   122ee:	00578363          	beq	a5,t0,122f4 <fmt_fp+0x716>
   122f2:	86de                	mv	a3,s7
   122f4:	40dd0533          	sub	a0,s10,a3
   122f8:	8509                	srai	a0,a0,0x2
   122fa:	00a75463          	bge	a4,a0,12302 <fmt_fp+0x724>
   122fe:	01d68d33          	add	s10,a3,t4
   12302:	9e2d                	addw	a2,a2,a1
   12304:	4685                	li	a3,1
   12306:	bd8d                	j	12178 <fmt_fp+0x59a>
   12308:	0006a303          	lw	t1,0(a3)
   1230c:	00b35cbb          	srlw	s9,t1,a1
   12310:	00ac853b          	addw	a0,s9,a0
   12314:	00737333          	and	t1,t1,t2
   12318:	c288                	sw	a0,0(a3)
   1231a:	0383053b          	mulw	a0,t1,s8
   1231e:	0691                	addi	a3,a3,4
   12320:	bf5d                	j	122d6 <fmt_fp+0x6f8>
   12322:	02e6073b          	mulw	a4,a2,a4
   12326:	2305                	addiw	t1,t1,1
   12328:	b549                	j	121aa <fmt_fp+0x5cc>
   1232a:	02d586bb          	mulw	a3,a1,a3
   1232e:	2705                	addiw	a4,a4,1
   12330:	bdd9                	j	12206 <fmt_fp+0x628>
   12332:	00004597          	auipc	a1,0x4
   12336:	cde58593          	addi	a1,a1,-802 # 16010 <small_cnt_tab+0x1e8>
   1233a:	bf01                	j	1224a <fmt_fp+0x66c>
   1233c:	00004697          	auipc	a3,0x4
   12340:	ce468693          	addi	a3,a3,-796 # 16020 <small_cnt_tab+0x1f8>
   12344:	6290                	ld	a2,0(a3)
   12346:	6694                	ld	a3,8(a3)
   12348:	000a0d63          	beqz	s4,12362 <fmt_fp+0x784>
   1234c:	000ace83          	lbu	t4,0(s5)
   12350:	02d00593          	li	a1,45
   12354:	00be9763          	bne	t4,a1,12362 <fmt_fp+0x784>
   12358:	55fd                	li	a1,-1
   1235a:	15fe                	slli	a1,a1,0x3f
   1235c:	00bcccb3          	xor	s9,s9,a1
   12360:	8ead                	xor	a3,a3,a1
   12362:	40ad8dbb          	subw	s11,s11,a0
   12366:	85e6                	mv	a1,s9
   12368:	853a                	mv	a0,a4
   1236a:	f446                	sd	a7,40(sp)
   1236c:	ec72                	sd	t3,24(sp)
   1236e:	f01a                	sd	t1,32(sp)
   12370:	e83a                	sd	a4,16(sp)
   12372:	329010ef          	jal	ra,13e9a <__addtf3>
   12376:	6742                	ld	a4,16(sp)
   12378:	86e6                	mv	a3,s9
   1237a:	863a                	mv	a2,a4
   1237c:	53a020ef          	jal	ra,148b6 <__eqtf2>
   12380:	6e62                	ld	t3,24(sp)
   12382:	78a2                	ld	a7,40(sp)
   12384:	1a051163          	bnez	a0,12526 <fmt_fp+0x948>
   12388:	7302                	ld	t1,32(sp)
   1238a:	01bc2023          	sw	s11,0(s8)
   1238e:	0c11                	addi	s8,s8,4
   12390:	01ac7363          	bgeu	s8,s10,12396 <fmt_fp+0x7b8>
   12394:	8d62                	mv	s10,s8
   12396:	01abf663          	bgeu	s7,s10,123a2 <fmt_fp+0x7c4>
   1239a:	ffcd2703          	lw	a4,-4(s10)
   1239e:	1c070e63          	beqz	a4,1257a <fmt_fp+0x99c>
   123a2:	6782                	ld	a5,0(sp)
   123a4:	06700713          	li	a4,103
   123a8:	04e79d63          	bne	a5,a4,12402 <fmt_fp+0x824>
   123ac:	e011                	bnez	s0,123b0 <fmt_fp+0x7d2>
   123ae:	4405                	li	s0,1
   123b0:	1c835763          	bge	t1,s0,1257e <fmt_fp+0x9a0>
   123b4:	5771                	li	a4,-4
   123b6:	1ce34463          	blt	t1,a4,1257e <fmt_fp+0x9a0>
   123ba:	0013071b          	addiw	a4,t1,1
   123be:	3b7d                	addiw	s6,s6,-1
   123c0:	9c19                	subw	s0,s0,a4
   123c2:	0089f713          	andi	a4,s3,8
   123c6:	ef15                	bnez	a4,12402 <fmt_fp+0x824>
   123c8:	46a5                	li	a3,9
   123ca:	01abf663          	bgeu	s7,s10,123d6 <fmt_fp+0x7f8>
   123ce:	ffcd2603          	lw	a2,-4(s10)
   123d2:	1c061063          	bnez	a2,12592 <fmt_fp+0x9b4>
   123d6:	411d0733          	sub	a4,s10,a7
   123da:	8709                	srai	a4,a4,0x2
   123dc:	4625                	li	a2,9
   123de:	177d                	addi	a4,a4,-1
   123e0:	02c70733          	mul	a4,a4,a2
   123e4:	06600593          	li	a1,102
   123e8:	020b6613          	ori	a2,s6,32
   123ec:	1ab61763          	bne	a2,a1,1259a <fmt_fp+0x9bc>
   123f0:	8f15                	sub	a4,a4,a3
   123f2:	00075363          	bgez	a4,123f8 <fmt_fp+0x81a>
   123f6:	4701                	li	a4,0
   123f8:	00e45363          	bge	s0,a4,123fe <fmt_fp+0x820>
   123fc:	8722                	mv	a4,s0
   123fe:	0007041b          	sext.w	s0,a4
   12402:	80000737          	lui	a4,0x80000
   12406:	ffd74713          	xori	a4,a4,-3
   1240a:	b48741e3          	blt	a4,s0,11f4c <fmt_fp+0x36e>
   1240e:	0089fc93          	andi	s9,s3,8
   12412:	01946c33          	or	s8,s0,s9
   12416:	0009879b          	sext.w	a5,s3
   1241a:	018036b3          	snez	a3,s8
   1241e:	0014071b          	addiw	a4,s0,1
   12422:	80000637          	lui	a2,0x80000
   12426:	9f35                	addw	a4,a4,a3
   12428:	fff64613          	not	a2,a2
   1242c:	e03e                	sd	a5,0(sp)
   1242e:	020b6d93          	ori	s11,s6,32
   12432:	06600593          	li	a1,102
   12436:	9e19                	subw	a2,a2,a4
   12438:	16bd9363          	bne	s11,a1,1259e <fmt_fp+0x9c0>
   1243c:	b06648e3          	blt	a2,t1,11f4c <fmt_fp+0x36e>
   12440:	00605463          	blez	t1,12448 <fmt_fp+0x86a>
   12444:	0067073b          	addw	a4,a4,t1
   12448:	800006b7          	lui	a3,0x80000
   1244c:	1c0a1b63          	bnez	s4,12622 <fmt_fp+0xa44>
   12450:	fff6c693          	not	a3,a3
   12454:	ec46                	sd	a7,24(sp)
   12456:	2681                	sext.w	a3,a3
   12458:	aee6cae3          	blt	a3,a4,11f4c <fmt_fp+0x36e>
   1245c:	01470b3b          	addw	s6,a4,s4
   12460:	86da                	mv	a3,s6
   12462:	874e                	mv	a4,s3
   12464:	864a                	mv	a2,s2
   12466:	02000593          	li	a1,32
   1246a:	8526                	mv	a0,s1
   1246c:	c85a                	sw	s6,16(sp)
   1246e:	ef6ff0ef          	jal	ra,11b64 <pad>
   12472:	8652                	mv	a2,s4
   12474:	85d6                	mv	a1,s5
   12476:	8526                	mv	a0,s1
   12478:	ed6ff0ef          	jal	ra,11b4e <out>
   1247c:	6782                	ld	a5,0(sp)
   1247e:	6741                	lui	a4,0x10
   12480:	86da                	mv	a3,s6
   12482:	8f3d                	xor	a4,a4,a5
   12484:	864a                	mv	a2,s2
   12486:	03000593          	li	a1,48
   1248a:	8526                	mv	a0,s1
   1248c:	ed8ff0ef          	jal	ra,11b64 <pad>
   12490:	06600713          	li	a4,102
   12494:	68e2                	ld	a7,24(sp)
   12496:	24ed9b63          	bne	s11,a4,126ec <fmt_fp+0xb0e>
   1249a:	89c6                	mv	s3,a7
   1249c:	011bf363          	bgeu	s7,a7,124a2 <fmt_fp+0x8c4>
   124a0:	89de                	mv	s3,s7
   124a2:	7a79                	lui	s4,0xffffe
   124a4:	6709                	lui	a4,0x2
   124a6:	310a0b93          	addi	s7,s4,784 # ffffffffffffe310 <__BSS_END__+0xfffffffffffe5748>
   124aa:	d1070793          	addi	a5,a4,-752 # 1d10 <exit-0xe410>
   124ae:	97de                	add	a5,a5,s7
   124b0:	0094                	addi	a3,sp,64
   124b2:	00d78bb3          	add	s7,a5,a3
   124b6:	d1070793          	addi	a5,a4,-752
   124ba:	97d2                	add	a5,a5,s4
   124bc:	8cce                	mv	s9,s3
   124be:	009b8d93          	addi	s11,s7,9
   124c2:	03000a93          	li	s5,48
   124c6:	00d78a33          	add	s4,a5,a3
   124ca:	1598ff63          	bgeu	a7,s9,12628 <fmt_fp+0xa4a>
   124ce:	00188693          	addi	a3,a7,1
   124d2:	ffd98713          	addi	a4,s3,-3
   124d6:	4601                	li	a2,0
   124d8:	00e6e763          	bltu	a3,a4,124e6 <fmt_fp+0x908>
   124dc:	0891                	addi	a7,a7,4
   124de:	413888b3          	sub	a7,a7,s3
   124e2:	ffc8f613          	andi	a2,a7,-4
   124e6:	99b2                	add	s3,s3,a2
   124e8:	200c0063          	beqz	s8,126e8 <fmt_fp+0xb0a>
   124ec:	4605                	li	a2,1
   124ee:	00004597          	auipc	a1,0x4
   124f2:	9da58593          	addi	a1,a1,-1574 # 15ec8 <small_cnt_tab+0xa0>
   124f6:	8526                	mv	a0,s1
   124f8:	e56ff0ef          	jal	ra,11b4e <out>
   124fc:	7a79                	lui	s4,0xffffe
   124fe:	6789                	lui	a5,0x2
   12500:	310a0a13          	addi	s4,s4,784 # ffffffffffffe310 <__BSS_END__+0xfffffffffffe5748>
   12504:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   12508:	97d2                	add	a5,a5,s4
   1250a:	0098                	addi	a4,sp,64
   1250c:	00e78a33          	add	s4,a5,a4
   12510:	009a0a93          	addi	s5,s4,9
   12514:	03000b93          	li	s7,48
   12518:	4ca5                	li	s9,9
   1251a:	a269                	j	126a4 <fmt_fp+0xac6>
   1251c:	00004697          	auipc	a3,0x4
   12520:	b1468693          	addi	a3,a3,-1260 # 16030 <small_cnt_tab+0x208>
   12524:	b505                	j	12344 <fmt_fp+0x766>
   12526:	01be0e3b          	addw	t3,t3,s11
   1252a:	3b9ad737          	lui	a4,0x3b9ad
   1252e:	01cc2023          	sw	t3,0(s8)
   12532:	9ff70713          	addi	a4,a4,-1537 # 3b9ac9ff <__BSS_END__+0x3b993e37>
   12536:	000c2683          	lw	a3,0(s8)
   1253a:	02d76263          	bltu	a4,a3,1255e <fmt_fp+0x980>
   1253e:	41788733          	sub	a4,a7,s7
   12542:	000ba683          	lw	a3,0(s7)
   12546:	8709                	srai	a4,a4,0x2
   12548:	4325                	li	t1,9
   1254a:	02e3033b          	mulw	t1,t1,a4
   1254e:	4629                	li	a2,10
   12550:	4729                	li	a4,10
   12552:	e2e6eee3          	bltu	a3,a4,1238e <fmt_fp+0x7b0>
   12556:	2305                	addiw	t1,t1,1
   12558:	02e6073b          	mulw	a4,a2,a4
   1255c:	bfdd                	j	12552 <fmt_fp+0x974>
   1255e:	1c71                	addi	s8,s8,-4
   12560:	000c2223          	sw	zero,4(s8)
   12564:	017c7563          	bgeu	s8,s7,1256e <fmt_fp+0x990>
   12568:	fe0bae23          	sw	zero,-4(s7)
   1256c:	1bf1                	addi	s7,s7,-4
   1256e:	000c2683          	lw	a3,0(s8)
   12572:	2685                	addiw	a3,a3,1
   12574:	00dc2023          	sw	a3,0(s8)
   12578:	bf7d                	j	12536 <fmt_fp+0x958>
   1257a:	1d71                	addi	s10,s10,-4
   1257c:	bd29                	j	12396 <fmt_fp+0x7b8>
   1257e:	3b79                	addiw	s6,s6,-2
   12580:	347d                	addiw	s0,s0,-1
   12582:	b581                	j	123c2 <fmt_fp+0x7e4>
   12584:	02e5073b          	mulw	a4,a0,a4
   12588:	2685                	addiw	a3,a3,1
   1258a:	02e675bb          	remuw	a1,a2,a4
   1258e:	d9fd                	beqz	a1,12584 <fmt_fp+0x9a6>
   12590:	b599                	j	123d6 <fmt_fp+0x7f8>
   12592:	4681                	li	a3,0
   12594:	4729                	li	a4,10
   12596:	4529                	li	a0,10
   12598:	bfcd                	j	1258a <fmt_fp+0x9ac>
   1259a:	971a                	add	a4,a4,t1
   1259c:	bd91                	j	123f0 <fmt_fp+0x812>
   1259e:	d43a                	sw	a4,40(sp)
   125a0:	6709                	lui	a4,0x2
   125a2:	77f9                	lui	a5,0xffffe
   125a4:	d1070713          	addi	a4,a4,-752 # 1d10 <exit-0xe410>
   125a8:	973e                	add	a4,a4,a5
   125aa:	009c                	addi	a5,sp,64
   125ac:	97ba                	add	a5,a5,a4
   125ae:	41f3571b          	sraiw	a4,t1,0x1f
   125b2:	30c78793          	addi	a5,a5,780 # ffffffffffffe30c <__BSS_END__+0xfffffffffffe5744>
   125b6:	00e34533          	xor	a0,t1,a4
   125ba:	85be                	mv	a1,a5
   125bc:	9d19                	subw	a0,a0,a4
   125be:	f032                	sd	a2,32(sp)
   125c0:	ec46                	sd	a7,24(sp)
   125c2:	e81a                	sd	t1,16(sp)
   125c4:	e43e                	sd	a5,8(sp)
   125c6:	d20ff0ef          	jal	ra,11ae6 <fmt_u>
   125ca:	67a2                	ld	a5,8(sp)
   125cc:	6342                	ld	t1,16(sp)
   125ce:	68e2                	ld	a7,24(sp)
   125d0:	7602                	ld	a2,32(sp)
   125d2:	56a2                	lw	a3,40(sp)
   125d4:	4705                	li	a4,1
   125d6:	03000e13          	li	t3,48
   125da:	40a785b3          	sub	a1,a5,a0
   125de:	02b75e63          	bge	a4,a1,1261a <fmt_fp+0xa3c>
   125e2:	02d00713          	li	a4,45
   125e6:	00034463          	bltz	t1,125ee <fmt_fp+0xa10>
   125ea:	02b00713          	li	a4,43
   125ee:	ffe50793          	addi	a5,a0,-2
   125f2:	e43e                	sd	a5,8(sp)
   125f4:	6789                	lui	a5,0x2
   125f6:	fee50fa3          	sb	a4,-1(a0)
   125fa:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   125fe:	7779                	lui	a4,0xffffe
   12600:	97ba                	add	a5,a5,a4
   12602:	0098                	addi	a4,sp,64
   12604:	973e                	add	a4,a4,a5
   12606:	67a2                	ld	a5,8(sp)
   12608:	30c70713          	addi	a4,a4,780 # ffffffffffffe30c <__BSS_END__+0xfffffffffffe5744>
   1260c:	ff650f23          	sb	s6,-2(a0)
   12610:	8f1d                	sub	a4,a4,a5
   12612:	92e64de3          	blt	a2,a4,11f4c <fmt_fp+0x36e>
   12616:	9f35                	addw	a4,a4,a3
   12618:	bd05                	j	12448 <fmt_fp+0x86a>
   1261a:	157d                	addi	a0,a0,-1
   1261c:	01c50023          	sb	t3,0(a0)
   12620:	bf6d                	j	125da <fmt_fp+0x9fc>
   12622:	ffe6c693          	xori	a3,a3,-2
   12626:	b53d                	j	12454 <fmt_fp+0x876>
   12628:	000ce503          	lwu	a0,0(s9)
   1262c:	85ee                	mv	a1,s11
   1262e:	e446                	sd	a7,8(sp)
   12630:	cb6ff0ef          	jal	ra,11ae6 <fmt_u>
   12634:	68a2                	ld	a7,8(sp)
   12636:	85aa                	mv	a1,a0
   12638:	872a                	mv	a4,a0
   1263a:	013c9c63          	bne	s9,s3,12652 <fmt_fp+0xa74>
   1263e:	03b51263          	bne	a0,s11,12662 <fmt_fp+0xa84>
   12642:	315a0c23          	sb	s5,792(s4)
   12646:	008b8593          	addi	a1,s7,8
   1264a:	a821                	j	12662 <fmt_fp+0xa84>
   1264c:	177d                	addi	a4,a4,-1
   1264e:	01570023          	sb	s5,0(a4)
   12652:	feebede3          	bltu	s7,a4,1264c <fmt_fp+0xa6e>
   12656:	4701                	li	a4,0
   12658:	0175e463          	bltu	a1,s7,12660 <fmt_fp+0xa82>
   1265c:	40bb8733          	sub	a4,s7,a1
   12660:	95ba                	add	a1,a1,a4
   12662:	40bd8633          	sub	a2,s11,a1
   12666:	8526                	mv	a0,s1
   12668:	e446                	sd	a7,8(sp)
   1266a:	ce4ff0ef          	jal	ra,11b4e <out>
   1266e:	68a2                	ld	a7,8(sp)
   12670:	0c91                	addi	s9,s9,4
   12672:	bda1                	j	124ca <fmt_fp+0x8ec>
   12674:	0009e503          	lwu	a0,0(s3)
   12678:	85d6                	mv	a1,s5
   1267a:	c6cff0ef          	jal	ra,11ae6 <fmt_u>
   1267e:	872a                	mv	a4,a0
   12680:	06ea6063          	bltu	s4,a4,126e0 <fmt_fp+0xb02>
   12684:	4581                	li	a1,0
   12686:	01456463          	bltu	a0,s4,1268e <fmt_fp+0xab0>
   1268a:	40aa05b3          	sub	a1,s4,a0
   1268e:	0004061b          	sext.w	a2,s0
   12692:	008cd363          	bge	s9,s0,12698 <fmt_fp+0xaba>
   12696:	4625                	li	a2,9
   12698:	95aa                	add	a1,a1,a0
   1269a:	8526                	mv	a0,s1
   1269c:	cb2ff0ef          	jal	ra,11b4e <out>
   126a0:	0991                	addi	s3,s3,4
   126a2:	345d                	addiw	s0,s0,-9
   126a4:	01a9f463          	bgeu	s3,s10,126ac <fmt_fp+0xace>
   126a8:	fc8046e3          	bgtz	s0,12674 <fmt_fp+0xa96>
   126ac:	4701                	li	a4,0
   126ae:	46a5                	li	a3,9
   126b0:	0094061b          	addiw	a2,s0,9
   126b4:	03000593          	li	a1,48
   126b8:	8526                	mv	a0,s1
   126ba:	caaff0ef          	jal	ra,11b64 <pad>
   126be:	6782                	ld	a5,0(sp)
   126c0:	6709                	lui	a4,0x2
   126c2:	8526                	mv	a0,s1
   126c4:	8f3d                	xor	a4,a4,a5
   126c6:	86da                	mv	a3,s6
   126c8:	864a                	mv	a2,s2
   126ca:	02000593          	li	a1,32
   126ce:	c96ff0ef          	jal	ra,11b64 <pad>
   126d2:	4542                	lw	a0,16(sp)
   126d4:	012b5363          	bge	s6,s2,126da <fmt_fp+0xafc>
   126d8:	854a                	mv	a0,s2
   126da:	2501                	sext.w	a0,a0
   126dc:	df8ff06f          	j	11cd4 <fmt_fp+0xf6>
   126e0:	177d                	addi	a4,a4,-1
   126e2:	01770023          	sb	s7,0(a4) # 2000 <exit-0xe120>
   126e6:	bf69                	j	12680 <fmt_fp+0xaa2>
   126e8:	4401                	li	s0,0
   126ea:	bd09                	j	124fc <fmt_fp+0x91e>
   126ec:	01abe463          	bltu	s7,s10,126f4 <fmt_fp+0xb16>
   126f0:	004b8d13          	addi	s10,s7,4
   126f4:	7779                	lui	a4,0xffffe
   126f6:	6689                	lui	a3,0x2
   126f8:	31070993          	addi	s3,a4,784 # ffffffffffffe310 <__BSS_END__+0xfffffffffffe5748>
   126fc:	d1068793          	addi	a5,a3,-752 # 1d10 <exit-0xe410>
   12700:	97ce                	add	a5,a5,s3
   12702:	0090                	addi	a2,sp,64
   12704:	00c789b3          	add	s3,a5,a2
   12708:	d1068793          	addi	a5,a3,-752
   1270c:	97ba                	add	a5,a5,a4
   1270e:	97b2                	add	a5,a5,a2
   12710:	ec3e                	sd	a5,24(sp)
   12712:	00898793          	addi	a5,s3,8
   12716:	8a5e                	mv	s4,s7
   12718:	00998a93          	addi	s5,s3,9
   1271c:	f03e                	sd	a5,32(sp)
   1271e:	01aa7463          	bgeu	s4,s10,12726 <fmt_fp+0xb48>
   12722:	02045c63          	bgez	s0,1275a <fmt_fp+0xb7c>
   12726:	0124061b          	addiw	a2,s0,18
   1272a:	8526                	mv	a0,s1
   1272c:	4701                	li	a4,0
   1272e:	46c9                	li	a3,18
   12730:	03000593          	li	a1,48
   12734:	c30ff0ef          	jal	ra,11b64 <pad>
   12738:	6789                	lui	a5,0x2
   1273a:	7679                	lui	a2,0xffffe
   1273c:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   12740:	97b2                	add	a5,a5,a2
   12742:	0098                	addi	a4,sp,64
   12744:	00e78633          	add	a2,a5,a4
   12748:	67a2                	ld	a5,8(sp)
   1274a:	30c60613          	addi	a2,a2,780 # ffffffffffffe30c <__BSS_END__+0xfffffffffffe5744>
   1274e:	8526                	mv	a0,s1
   12750:	8e1d                	sub	a2,a2,a5
   12752:	85be                	mv	a1,a5
   12754:	bfaff0ef          	jal	ra,11b4e <out>
   12758:	b79d                	j	126be <fmt_fp+0xae0>
   1275a:	000a6503          	lwu	a0,0(s4)
   1275e:	85d6                	mv	a1,s5
   12760:	b86ff0ef          	jal	ra,11ae6 <fmt_u>
   12764:	85aa                	mv	a1,a0
   12766:	01551863          	bne	a0,s5,12776 <fmt_fp+0xb98>
   1276a:	67e2                	ld	a5,24(sp)
   1276c:	7582                	ld	a1,32(sp)
   1276e:	03000713          	li	a4,48
   12772:	30e78c23          	sb	a4,792(a5)
   12776:	00040d9b          	sext.w	s11,s0
   1277a:	872e                	mv	a4,a1
   1277c:	037a1963          	bne	s4,s7,127ae <fmt_fp+0xbd0>
   12780:	4605                	li	a2,1
   12782:	8526                	mv	a0,s1
   12784:	00158c13          	addi	s8,a1,1
   12788:	bc6ff0ef          	jal	ra,11b4e <out>
   1278c:	01bce6b3          	or	a3,s9,s11
   12790:	ca85                	beqz	a3,127c0 <fmt_fp+0xbe2>
   12792:	4605                	li	a2,1
   12794:	00003597          	auipc	a1,0x3
   12798:	73458593          	addi	a1,a1,1844 # 15ec8 <small_cnt_tab+0xa0>
   1279c:	8526                	mv	a0,s1
   1279e:	bb0ff0ef          	jal	ra,11b4e <out>
   127a2:	a839                	j	127c0 <fmt_fp+0xbe2>
   127a4:	177d                	addi	a4,a4,-1
   127a6:	03000793          	li	a5,48
   127aa:	00f70023          	sb	a5,0(a4)
   127ae:	fee9ebe3          	bltu	s3,a4,127a4 <fmt_fp+0xbc6>
   127b2:	4701                	li	a4,0
   127b4:	0135e463          	bltu	a1,s3,127bc <fmt_fp+0xbde>
   127b8:	40b98733          	sub	a4,s3,a1
   127bc:	00e58c33          	add	s8,a1,a4
   127c0:	418a86b3          	sub	a3,s5,s8
   127c4:	8622                	mv	a2,s0
   127c6:	0086d363          	bge	a3,s0,127cc <fmt_fp+0xbee>
   127ca:	8636                	mv	a2,a3
   127cc:	85e2                	mv	a1,s8
   127ce:	8526                	mv	a0,s1
   127d0:	f436                	sd	a3,40(sp)
   127d2:	b7cff0ef          	jal	ra,11b4e <out>
   127d6:	76a2                	ld	a3,40(sp)
   127d8:	0a11                	addi	s4,s4,4
   127da:	40dd843b          	subw	s0,s11,a3
   127de:	b781                	j	1271e <fmt_fp+0xb40>

00000000000127e0 <printf_core>:
   127e0:	800007b7          	lui	a5,0x80000
   127e4:	716d                	addi	sp,sp,-272
   127e6:	fff7c793          	not	a5,a5
   127ea:	cc3e                	sw	a5,24(sp)
   127ec:	67cd                	lui	a5,0x13
   127ee:	8897879b          	addiw	a5,a5,-1911
   127f2:	e222                	sd	s0,256(sp)
   127f4:	f9ca                	sd	s2,240(sp)
   127f6:	f5ce                	sd	s3,232(sp)
   127f8:	f1d2                	sd	s4,224(sp)
   127fa:	edd6                	sd	s5,216(sp)
   127fc:	e5de                	sd	s7,200(sp)
   127fe:	f56e                	sd	s11,168(sp)
   12800:	e606                	sd	ra,264(sp)
   12802:	fda6                	sd	s1,248(sp)
   12804:	e9da                	sd	s6,208(sp)
   12806:	e1e2                	sd	s8,192(sp)
   12808:	fd66                	sd	s9,184(sp)
   1280a:	f96a                	sd	s10,176(sp)
   1280c:	842a                	mv	s0,a0
   1280e:	8a32                	mv	s4,a2
   12810:	e036                	sd	a3,0(sp)
   12812:	8aba                	mv	s5,a4
   12814:	e0ae                	sd	a1,64(sp)
   12816:	4d81                	li	s11,0
   12818:	4901                	li	s2,0
   1281a:	4b81                	li	s7,0
   1281c:	ce3e                	sw	a5,28(sp)
   1281e:	00003997          	auipc	s3,0x3
   12822:	6b298993          	addi	s3,s3,1714 # 15ed0 <small_cnt_tab+0xa8>
   12826:	6d06                	ld	s10,64(sp)
   12828:	012d893b          	addw	s2,s11,s2
   1282c:	8c4a                	mv	s8,s2
   1282e:	000d4783          	lbu	a5,0(s10)
   12832:	5e078863          	beqz	a5,12e22 <printf_core+0x642>
   12836:	02500713          	li	a4,37
   1283a:	6d86                	ld	s11,64(sp)
   1283c:	000dc783          	lbu	a5,0(s11)
   12840:	c399                	beqz	a5,12846 <printf_core+0x66>
   12842:	00e79563          	bne	a5,a4,1284c <printf_core+0x6c>
   12846:	02500713          	li	a4,37
   1284a:	a039                	j	12858 <printf_core+0x78>
   1284c:	0d85                	addi	s11,s11,1
   1284e:	e0ee                	sd	s11,64(sp)
   12850:	b7ed                	j	1283a <printf_core+0x5a>
   12852:	0789                	addi	a5,a5,2
   12854:	0d85                	addi	s11,s11,1
   12856:	e0be                	sd	a5,64(sp)
   12858:	6786                	ld	a5,64(sp)
   1285a:	0007c683          	lbu	a3,0(a5) # 13000 <memcpy+0x90>
   1285e:	00e69663          	bne	a3,a4,1286a <printf_core+0x8a>
   12862:	0017c683          	lbu	a3,1(a5)
   12866:	fee686e3          	beq	a3,a4,12852 <printf_core+0x72>
   1286a:	47e2                	lw	a5,24(sp)
   1286c:	41ad8db3          	sub	s11,s11,s10
   12870:	418787bb          	subw	a5,a5,s8
   12874:	e43e                	sd	a5,8(sp)
   12876:	55b7c963          	blt	a5,s11,12dc8 <printf_core+0x5e8>
   1287a:	2d81                	sext.w	s11,s11
   1287c:	c411                	beqz	s0,12888 <printf_core+0xa8>
   1287e:	866e                	mv	a2,s11
   12880:	85ea                	mv	a1,s10
   12882:	8522                	mv	a0,s0
   12884:	acaff0ef          	jal	ra,11b4e <out>
   12888:	520d9d63          	bnez	s11,12dc2 <printf_core+0x5e2>
   1288c:	6706                	ld	a4,64(sp)
   1288e:	47a5                	li	a5,9
   12890:	00174683          	lbu	a3,1(a4)
   12894:	fd06869b          	addiw	a3,a3,-48
   12898:	12d7ed63          	bltu	a5,a3,129d2 <printf_core+0x1f2>
   1289c:	00274603          	lbu	a2,2(a4)
   128a0:	02400793          	li	a5,36
   128a4:	12f61763          	bne	a2,a5,129d2 <printf_core+0x1f2>
   128a8:	070d                	addi	a4,a4,3
   128aa:	4b85                	li	s7,1
   128ac:	4b01                	li	s6,0
   128ae:	487d                	li	a6,31
   128b0:	4305                	li	t1,1
   128b2:	e0ba                	sd	a4,64(sp)
   128b4:	00074503          	lbu	a0,0(a4)
   128b8:	fe05061b          	addiw	a2,a0,-32
   128bc:	00c86863          	bltu	a6,a2,128cc <printf_core+0xec>
   128c0:	47f2                	lw	a5,28(sp)
   128c2:	00c7d5bb          	srlw	a1,a5,a2
   128c6:	8985                	andi	a1,a1,1
   128c8:	10059863          	bnez	a1,129d8 <printf_core+0x1f8>
   128cc:	02a00613          	li	a2,42
   128d0:	12c51f63          	bne	a0,a2,12a0e <printf_core+0x22e>
   128d4:	00174603          	lbu	a2,1(a4)
   128d8:	45a5                	li	a1,9
   128da:	fd06051b          	addiw	a0,a2,-48
   128de:	10a5e563          	bltu	a1,a0,129e8 <printf_core+0x208>
   128e2:	00274503          	lbu	a0,2(a4)
   128e6:	02400593          	li	a1,36
   128ea:	0eb51f63          	bne	a0,a1,129e8 <printf_core+0x208>
   128ee:	060a                	slli	a2,a2,0x2
   128f0:	9656                	add	a2,a2,s5
   128f2:	45a9                	li	a1,10
   128f4:	f4b62023          	sw	a1,-192(a2)
   128f8:	00174603          	lbu	a2,1(a4)
   128fc:	6782                	ld	a5,0(sp)
   128fe:	070d                	addi	a4,a4,3
   12900:	0612                	slli	a2,a2,0x4
   12902:	963e                	add	a2,a2,a5
   12904:	d0062483          	lw	s1,-768(a2)
   12908:	4b85                	li	s7,1
   1290a:	e0ba                	sd	a4,64(sp)
   1290c:	0004d763          	bgez	s1,1291a <printf_core+0x13a>
   12910:	6709                	lui	a4,0x2
   12912:	00eb6b33          	or	s6,s6,a4
   12916:	409004bb          	negw	s1,s1
   1291a:	6706                	ld	a4,64(sp)
   1291c:	02e00613          	li	a2,46
   12920:	00074583          	lbu	a1,0(a4) # 2000 <exit-0xe120>
   12924:	12c59663          	bne	a1,a2,12a50 <printf_core+0x270>
   12928:	00174583          	lbu	a1,1(a4)
   1292c:	02a00613          	li	a2,42
   12930:	10c59663          	bne	a1,a2,12a3c <printf_core+0x25c>
   12934:	00274603          	lbu	a2,2(a4)
   12938:	45a5                	li	a1,9
   1293a:	fd06051b          	addiw	a0,a2,-48
   1293e:	0ea5e163          	bltu	a1,a0,12a20 <printf_core+0x240>
   12942:	00374503          	lbu	a0,3(a4)
   12946:	02400593          	li	a1,36
   1294a:	0cb51b63          	bne	a0,a1,12a20 <printf_core+0x240>
   1294e:	060a                	slli	a2,a2,0x2
   12950:	9656                	add	a2,a2,s5
   12952:	45a9                	li	a1,10
   12954:	f4b62023          	sw	a1,-192(a2)
   12958:	00274603          	lbu	a2,2(a4)
   1295c:	6782                	ld	a5,0(sp)
   1295e:	0711                	addi	a4,a4,4
   12960:	0612                	slli	a2,a2,0x4
   12962:	963e                	add	a2,a2,a5
   12964:	d0062c83          	lw	s9,-768(a2)
   12968:	fffcce13          	not	t3,s9
   1296c:	e0ba                	sd	a4,64(sp)
   1296e:	01fe5e1b          	srliw	t3,t3,0x1f
   12972:	4701                	li	a4,0
   12974:	03900e93          	li	t4,57
   12978:	03a00313          	li	t1,58
   1297c:	451d                	li	a0,7
   1297e:	6806                	ld	a6,64(sp)
   12980:	00084603          	lbu	a2,0(a6) # 1000 <exit-0xf120>
   12984:	fbf6061b          	addiw	a2,a2,-65
   12988:	06cee263          	bltu	t4,a2,129ec <printf_core+0x20c>
   1298c:	00180613          	addi	a2,a6,1
   12990:	e0b2                	sd	a2,64(sp)
   12992:	02071613          	slli	a2,a4,0x20
   12996:	9201                	srli	a2,a2,0x20
   12998:	02660633          	mul	a2,a2,t1
   1299c:	00084583          	lbu	a1,0(a6)
   129a0:	00003797          	auipc	a5,0x3
   129a4:	6d078793          	addi	a5,a5,1744 # 16070 <states>
   129a8:	fbf5859b          	addiw	a1,a1,-65
   129ac:	963e                	add	a2,a2,a5
   129ae:	962e                	add	a2,a2,a1
   129b0:	00064f03          	lbu	t5,0(a2)
   129b4:	ffff061b          	addiw	a2,t5,-1
   129b8:	000f059b          	sext.w	a1,t5
   129bc:	08c57d63          	bgeu	a0,a2,12a56 <printf_core+0x276>
   129c0:	c595                	beqz	a1,129ec <printf_core+0x20c>
   129c2:	466d                	li	a2,27
   129c4:	08c59b63          	bne	a1,a2,12a5a <printf_core+0x27a>
   129c8:	567d                	li	a2,-1
   129ca:	02c69163          	bne	a3,a2,129ec <printf_core+0x20c>
   129ce:	e075                	bnez	s0,12ab2 <printf_core+0x2d2>
   129d0:	bd99                	j	12826 <printf_core+0x46>
   129d2:	0705                	addi	a4,a4,1
   129d4:	56fd                	li	a3,-1
   129d6:	bdd9                	j	128ac <printf_core+0xcc>
   129d8:	00c3163b          	sllw	a2,t1,a2
   129dc:	00cb6633          	or	a2,s6,a2
   129e0:	00060b1b          	sext.w	s6,a2
   129e4:	0705                	addi	a4,a4,1
   129e6:	b5f1                	j	128b2 <printf_core+0xd2>
   129e8:	000b8863          	beqz	s7,129f8 <printf_core+0x218>
   129ec:	601000ef          	jal	ra,137ec <__errno_location>
   129f0:	47d9                	li	a5,22
   129f2:	c11c                	sw	a5,0(a0)
   129f4:	597d                	li	s2,-1
   129f6:	a061                	j	12a7e <printf_core+0x29e>
   129f8:	4481                	li	s1,0
   129fa:	c801                	beqz	s0,12a0a <printf_core+0x22a>
   129fc:	000a3603          	ld	a2,0(s4)
   12a00:	4204                	lw	s1,0(a2)
   12a02:	00860593          	addi	a1,a2,8
   12a06:	00ba3023          	sd	a1,0(s4)
   12a0a:	0705                	addi	a4,a4,1
   12a0c:	bdfd                	j	1290a <printf_core+0x12a>
   12a0e:	0088                	addi	a0,sp,64
   12a10:	e836                	sd	a3,16(sp)
   12a12:	8f2ff0ef          	jal	ra,11b04 <getint>
   12a16:	66c2                	ld	a3,16(sp)
   12a18:	84aa                	mv	s1,a0
   12a1a:	f00550e3          	bgez	a0,1291a <printf_core+0x13a>
   12a1e:	a66d                	j	12dc8 <printf_core+0x5e8>
   12a20:	fc0b96e3          	bnez	s7,129ec <printf_core+0x20c>
   12a24:	4c81                	li	s9,0
   12a26:	c809                	beqz	s0,12a38 <printf_core+0x258>
   12a28:	000a3603          	ld	a2,0(s4)
   12a2c:	00062c83          	lw	s9,0(a2)
   12a30:	00860593          	addi	a1,a2,8
   12a34:	00ba3023          	sd	a1,0(s4)
   12a38:	0709                	addi	a4,a4,2
   12a3a:	b73d                	j	12968 <printf_core+0x188>
   12a3c:	0705                	addi	a4,a4,1
   12a3e:	0088                	addi	a0,sp,64
   12a40:	e836                	sd	a3,16(sp)
   12a42:	e0ba                	sd	a4,64(sp)
   12a44:	8c0ff0ef          	jal	ra,11b04 <getint>
   12a48:	66c2                	ld	a3,16(sp)
   12a4a:	8caa                	mv	s9,a0
   12a4c:	4e05                	li	t3,1
   12a4e:	b715                	j	12972 <printf_core+0x192>
   12a50:	4e01                	li	t3,0
   12a52:	5cfd                	li	s9,-1
   12a54:	bf39                	j	12972 <printf_core+0x192>
   12a56:	872e                	mv	a4,a1
   12a58:	b71d                	j	1297e <printf_core+0x19e>
   12a5a:	567d                	li	a2,-1
   12a5c:	00c68f63          	beq	a3,a2,12a7a <printf_core+0x29a>
   12a60:	6782                	ld	a5,0(sp)
   12a62:	00269613          	slli	a2,a3,0x2
   12a66:	0692                	slli	a3,a3,0x4
   12a68:	9656                	add	a2,a2,s5
   12a6a:	96be                	add	a3,a3,a5
   12a6c:	01e62023          	sw	t5,0(a2)
   12a70:	6290                	ld	a2,0(a3)
   12a72:	6694                	ld	a3,8(a3)
   12a74:	e8b2                	sd	a2,80(sp)
   12a76:	ecb6                	sd	a3,88(sp)
   12a78:	bf99                	j	129ce <printf_core+0x1ee>
   12a7a:	e015                	bnez	s0,12a9e <printf_core+0x2be>
   12a7c:	4901                	li	s2,0
   12a7e:	60b2                	ld	ra,264(sp)
   12a80:	6412                	ld	s0,256(sp)
   12a82:	74ee                	ld	s1,248(sp)
   12a84:	79ae                	ld	s3,232(sp)
   12a86:	7a0e                	ld	s4,224(sp)
   12a88:	6aee                	ld	s5,216(sp)
   12a8a:	6b4e                	ld	s6,208(sp)
   12a8c:	6bae                	ld	s7,200(sp)
   12a8e:	6c0e                	ld	s8,192(sp)
   12a90:	7cea                	ld	s9,184(sp)
   12a92:	7d4a                	ld	s10,176(sp)
   12a94:	7daa                	ld	s11,168(sp)
   12a96:	854a                	mv	a0,s2
   12a98:	794e                	ld	s2,240(sp)
   12a9a:	6151                	addi	sp,sp,272
   12a9c:	8082                	ret
   12a9e:	8652                	mv	a2,s4
   12aa0:	0888                	addi	a0,sp,80
   12aa2:	f43a                	sd	a4,40(sp)
   12aa4:	f072                	sd	t3,32(sp)
   12aa6:	e842                	sd	a6,16(sp)
   12aa8:	f91fe0ef          	jal	ra,11a38 <pop_arg>
   12aac:	6842                	ld	a6,16(sp)
   12aae:	7e02                	ld	t3,32(sp)
   12ab0:	7722                	ld	a4,40(sp)
   12ab2:	00084683          	lbu	a3,0(a6)
   12ab6:	0006881b          	sext.w	a6,a3
   12aba:	c719                	beqz	a4,12ac8 <printf_core+0x2e8>
   12abc:	8abd                	andi	a3,a3,15
   12abe:	460d                	li	a2,3
   12ac0:	00c69463          	bne	a3,a2,12ac8 <printf_core+0x2e8>
   12ac4:	0df87813          	andi	a6,a6,223
   12ac8:	00db5693          	srli	a3,s6,0xd
   12acc:	8a85                	andi	a3,a3,1
   12ace:	c689                	beqz	a3,12ad8 <printf_core+0x2f8>
   12ad0:	76c1                	lui	a3,0xffff0
   12ad2:	16fd                	addi	a3,a3,-1
   12ad4:	00db7b33          	and	s6,s6,a3
   12ad8:	fbf8069b          	addiw	a3,a6,-65
   12adc:	0006859b          	sext.w	a1,a3
   12ae0:	03700613          	li	a2,55
   12ae4:	32b66963          	bltu	a2,a1,12e16 <printf_core+0x636>
   12ae8:	02069613          	slli	a2,a3,0x20
   12aec:	01e65693          	srli	a3,a2,0x1e
   12af0:	00003617          	auipc	a2,0x3
   12af4:	3f860613          	addi	a2,a2,1016 # 15ee8 <small_cnt_tab+0xc0>
   12af8:	96b2                	add	a3,a3,a2
   12afa:	4294                	lw	a3,0(a3)
   12afc:	96b2                	add	a3,a3,a2
   12afe:	8682                	jr	a3
   12b00:	479d                	li	a5,7
   12b02:	2ce7e063          	bltu	a5,a4,12dc2 <printf_core+0x5e2>
   12b06:	00003697          	auipc	a3,0x3
   12b0a:	4c268693          	addi	a3,a3,1218 # 15fc8 <small_cnt_tab+0x1a0>
   12b0e:	070a                	slli	a4,a4,0x2
   12b10:	9736                	add	a4,a4,a3
   12b12:	431c                	lw	a5,0(a4)
   12b14:	97b6                	add	a5,a5,a3
   12b16:	8782                	jr	a5
   12b18:	67c6                	ld	a5,80(sp)
   12b1a:	0187a023          	sw	s8,0(a5)
   12b1e:	b321                	j	12826 <printf_core+0x46>
   12b20:	67c6                	ld	a5,80(sp)
   12b22:	01279023          	sh	s2,0(a5)
   12b26:	b301                	j	12826 <printf_core+0x46>
   12b28:	67c6                	ld	a5,80(sp)
   12b2a:	01278023          	sb	s2,0(a5)
   12b2e:	b9e5                	j	12826 <printf_core+0x46>
   12b30:	67c6                	ld	a5,80(sp)
   12b32:	0127b023          	sd	s2,0(a5)
   12b36:	b9c5                	j	12826 <printf_core+0x46>
   12b38:	8766                	mv	a4,s9
   12b3a:	46c1                	li	a3,16
   12b3c:	2c81                	sext.w	s9,s9
   12b3e:	00dcf363          	bgeu	s9,a3,12b44 <printf_core+0x364>
   12b42:	4741                	li	a4,16
   12b44:	00070c9b          	sext.w	s9,a4
   12b48:	008b6b13          	ori	s6,s6,8
   12b4c:	07800813          	li	a6,120
   12b50:	6646                	ld	a2,80(sp)
   12b52:	02087593          	andi	a1,a6,32
   12b56:	09f10d13          	addi	s10,sp,159
   12b5a:	8732                	mv	a4,a2
   12b5c:	00003517          	auipc	a0,0x3
   12b60:	6e450513          	addi	a0,a0,1764 # 16240 <xdigits>
   12b64:	ef79                	bnez	a4,12c42 <printf_core+0x462>
   12b66:	834e                	mv	t1,s3
   12b68:	ca09                	beqz	a2,12b7a <printf_core+0x39a>
   12b6a:	008b7713          	andi	a4,s6,8
   12b6e:	c711                	beqz	a4,12b7a <printf_core+0x39a>
   12b70:	00485813          	srli	a6,a6,0x4
   12b74:	01098333          	add	t1,s3,a6
   12b78:	4d89                	li	s11,2
   12b7a:	000e0863          	beqz	t3,12b8a <printf_core+0x3aa>
   12b7e:	240cc563          	bltz	s9,12dc8 <printf_core+0x5e8>
   12b82:	7741                	lui	a4,0xffff0
   12b84:	177d                	addi	a4,a4,-1
   12b86:	00eb7b33          	and	s6,s6,a4
   12b8a:	66c6                	ld	a3,80(sp)
   12b8c:	09f10613          	addi	a2,sp,159
   12b90:	e299                	bnez	a3,12b96 <printf_core+0x3b6>
   12b92:	280c8663          	beqz	s9,12e1e <printf_core+0x63e>
   12b96:	41a60733          	sub	a4,a2,s10
   12b9a:	0016b693          	seqz	a3,a3
   12b9e:	9736                	add	a4,a4,a3
   12ba0:	01975363          	bge	a4,s9,12ba6 <printf_core+0x3c6>
   12ba4:	8766                	mv	a4,s9
   12ba6:	00070c9b          	sext.w	s9,a4
   12baa:	41a60c33          	sub	s8,a2,s10
   12bae:	018cd463          	bge	s9,s8,12bb6 <printf_core+0x3d6>
   12bb2:	000c0c9b          	sext.w	s9,s8
   12bb6:	47e2                	lw	a5,24(sp)
   12bb8:	41b7873b          	subw	a4,a5,s11
   12bbc:	21974663          	blt	a4,s9,12dc8 <printf_core+0x5e8>
   12bc0:	01bc87bb          	addw	a5,s9,s11
   12bc4:	873e                	mv	a4,a5
   12bc6:	0097d363          	bge	a5,s1,12bcc <printf_core+0x3ec>
   12bca:	8726                	mv	a4,s1
   12bcc:	0007049b          	sext.w	s1,a4
   12bd0:	6722                	ld	a4,8(sp)
   12bd2:	e81a                	sd	t1,16(sp)
   12bd4:	1e974a63          	blt	a4,s1,12dc8 <printf_core+0x5e8>
   12bd8:	86be                	mv	a3,a5
   12bda:	875a                	mv	a4,s6
   12bdc:	8626                	mv	a2,s1
   12bde:	02000593          	li	a1,32
   12be2:	8522                	mv	a0,s0
   12be4:	e43e                	sd	a5,8(sp)
   12be6:	f7ffe0ef          	jal	ra,11b64 <pad>
   12bea:	6342                	ld	t1,16(sp)
   12bec:	866e                	mv	a2,s11
   12bee:	8522                	mv	a0,s0
   12bf0:	859a                	mv	a1,t1
   12bf2:	f5dfe0ef          	jal	ra,11b4e <out>
   12bf6:	67a2                	ld	a5,8(sp)
   12bf8:	6741                	lui	a4,0x10
   12bfa:	00eb4733          	xor	a4,s6,a4
   12bfe:	86be                	mv	a3,a5
   12c00:	8626                	mv	a2,s1
   12c02:	03000593          	li	a1,48
   12c06:	8522                	mv	a0,s0
   12c08:	f5dfe0ef          	jal	ra,11b64 <pad>
   12c0c:	4701                	li	a4,0
   12c0e:	000c069b          	sext.w	a3,s8
   12c12:	8666                	mv	a2,s9
   12c14:	03000593          	li	a1,48
   12c18:	8522                	mv	a0,s0
   12c1a:	f4bfe0ef          	jal	ra,11b64 <pad>
   12c1e:	8662                	mv	a2,s8
   12c20:	85ea                	mv	a1,s10
   12c22:	8522                	mv	a0,s0
   12c24:	f2bfe0ef          	jal	ra,11b4e <out>
   12c28:	67a2                	ld	a5,8(sp)
   12c2a:	6709                	lui	a4,0x2
   12c2c:	00eb4733          	xor	a4,s6,a4
   12c30:	86be                	mv	a3,a5
   12c32:	8626                	mv	a2,s1
   12c34:	02000593          	li	a1,32
   12c38:	8522                	mv	a0,s0
   12c3a:	f2bfe0ef          	jal	ra,11b64 <pad>
   12c3e:	8da6                	mv	s11,s1
   12c40:	b6dd                	j	12826 <printf_core+0x46>
   12c42:	00f77693          	andi	a3,a4,15
   12c46:	96aa                	add	a3,a3,a0
   12c48:	0006c683          	lbu	a3,0(a3)
   12c4c:	1d7d                	addi	s10,s10,-1
   12c4e:	8311                	srli	a4,a4,0x4
   12c50:	8ecd                	or	a3,a3,a1
   12c52:	00dd0023          	sb	a3,0(s10)
   12c56:	b739                	j	12b64 <printf_core+0x384>
   12c58:	66c6                	ld	a3,80(sp)
   12c5a:	09f10d13          	addi	s10,sp,159
   12c5e:	876a                	mv	a4,s10
   12c60:	ee89                	bnez	a3,12c7a <printf_core+0x49a>
   12c62:	008b7693          	andi	a3,s6,8
   12c66:	834e                	mv	t1,s3
   12c68:	f00689e3          	beqz	a3,12b7a <printf_core+0x39a>
   12c6c:	41a70733          	sub	a4,a4,s10
   12c70:	f19745e3          	blt	a4,s9,12b7a <printf_core+0x39a>
   12c74:	00170c9b          	addiw	s9,a4,1
   12c78:	b709                	j	12b7a <printf_core+0x39a>
   12c7a:	0076f613          	andi	a2,a3,7
   12c7e:	1d7d                	addi	s10,s10,-1
   12c80:	0306061b          	addiw	a2,a2,48
   12c84:	00cd0023          	sb	a2,0(s10)
   12c88:	828d                	srli	a3,a3,0x3
   12c8a:	bfd9                	j	12c60 <printf_core+0x480>
   12c8c:	6746                	ld	a4,80(sp)
   12c8e:	02075263          	bgez	a4,12cb2 <printf_core+0x4d2>
   12c92:	40e00733          	neg	a4,a4
   12c96:	e8ba                	sd	a4,80(sp)
   12c98:	4d85                	li	s11,1
   12c9a:	834e                	mv	t1,s3
   12c9c:	6546                	ld	a0,80(sp)
   12c9e:	09f10593          	addi	a1,sp,159
   12ca2:	f01a                	sd	t1,32(sp)
   12ca4:	e872                	sd	t3,16(sp)
   12ca6:	e41fe0ef          	jal	ra,11ae6 <fmt_u>
   12caa:	7302                	ld	t1,32(sp)
   12cac:	6e42                	ld	t3,16(sp)
   12cae:	8d2a                	mv	s10,a0
   12cb0:	b5e9                	j	12b7a <printf_core+0x39a>
   12cb2:	00bb5713          	srli	a4,s6,0xb
   12cb6:	8b05                	andi	a4,a4,1
   12cb8:	eb11                	bnez	a4,12ccc <printf_core+0x4ec>
   12cba:	001b7713          	andi	a4,s6,1
   12cbe:	df71                	beqz	a4,12c9a <printf_core+0x4ba>
   12cc0:	4d85                	li	s11,1
   12cc2:	00003317          	auipc	t1,0x3
   12cc6:	21030313          	addi	t1,t1,528 # 15ed2 <small_cnt_tab+0xaa>
   12cca:	bfc9                	j	12c9c <printf_core+0x4bc>
   12ccc:	4d85                	li	s11,1
   12cce:	00003317          	auipc	t1,0x3
   12cd2:	20330313          	addi	t1,t1,515 # 15ed1 <small_cnt_tab+0xa9>
   12cd6:	b7d9                	j	12c9c <printf_core+0x4bc>
   12cd8:	6746                	ld	a4,80(sp)
   12cda:	834e                	mv	t1,s3
   12cdc:	4c85                	li	s9,1
   12cde:	08e10f23          	sb	a4,158(sp)
   12ce2:	7741                	lui	a4,0xffff0
   12ce4:	177d                	addi	a4,a4,-1
   12ce6:	00eb7b33          	and	s6,s6,a4
   12cea:	09f10613          	addi	a2,sp,159
   12cee:	09e10d13          	addi	s10,sp,158
   12cf2:	bd65                	j	12baa <printf_core+0x3ca>
   12cf4:	2f9000ef          	jal	ra,137ec <__errno_location>
   12cf8:	4108                	lw	a0,0(a0)
   12cfa:	323000ef          	jal	ra,1381c <strerror>
   12cfe:	8d2a                	mv	s10,a0
   12d00:	85e6                	mv	a1,s9
   12d02:	000cd663          	bgez	s9,12d0e <printf_core+0x52e>
   12d06:	800005b7          	lui	a1,0x80000
   12d0a:	fff5c593          	not	a1,a1
   12d0e:	856a                	mv	a0,s10
   12d10:	780000ef          	jal	ra,13490 <strnlen>
   12d14:	00ad0633          	add	a2,s10,a0
   12d18:	000cd563          	bgez	s9,12d22 <printf_core+0x542>
   12d1c:	00064703          	lbu	a4,0(a2)
   12d20:	e745                	bnez	a4,12dc8 <printf_core+0x5e8>
   12d22:	7741                	lui	a4,0xffff0
   12d24:	177d                	addi	a4,a4,-1
   12d26:	00050c9b          	sext.w	s9,a0
   12d2a:	00eb7b33          	and	s6,s6,a4
   12d2e:	834e                	mv	t1,s3
   12d30:	bdad                	j	12baa <printf_core+0x3ca>
   12d32:	6d46                	ld	s10,80(sp)
   12d34:	fc0d16e3          	bnez	s10,12d00 <printf_core+0x520>
   12d38:	00003d17          	auipc	s10,0x3
   12d3c:	1a8d0d13          	addi	s10,s10,424 # 15ee0 <small_cnt_tab+0xb8>
   12d40:	b7c1                	j	12d00 <printf_core+0x520>
   12d42:	6746                	ld	a4,80(sp)
   12d44:	c682                	sw	zero,76(sp)
   12d46:	5cfd                	li	s9,-1
   12d48:	c4ba                	sw	a4,72(sp)
   12d4a:	00b8                	addi	a4,sp,72
   12d4c:	e8ba                	sd	a4,80(sp)
   12d4e:	6c46                	ld	s8,80(sp)
   12d50:	4d01                	li	s10,0
   12d52:	1834                	addi	a3,sp,56
   12d54:	8de2                	mv	s11,s8
   12d56:	039d7163          	bgeu	s10,s9,12d78 <printf_core+0x598>
   12d5a:	000da583          	lw	a1,0(s11)
   12d5e:	cd89                	beqz	a1,12d78 <printf_core+0x598>
   12d60:	8536                	mv	a0,a3
   12d62:	0d91                	addi	s11,s11,4
   12d64:	e836                	sd	a3,16(sp)
   12d66:	3c1000ef          	jal	ra,13926 <wctomb>
   12d6a:	c80545e3          	bltz	a0,129f4 <printf_core+0x214>
   12d6e:	41ac8733          	sub	a4,s9,s10
   12d72:	66c2                	ld	a3,16(sp)
   12d74:	04a77f63          	bgeu	a4,a0,12dd2 <printf_core+0x5f2>
   12d78:	80000737          	lui	a4,0x80000
   12d7c:	fff74713          	not	a4,a4
   12d80:	05a76463          	bltu	a4,s10,12dc8 <printf_core+0x5e8>
   12d84:	000d0c9b          	sext.w	s9,s10
   12d88:	875a                	mv	a4,s6
   12d8a:	86e6                	mv	a3,s9
   12d8c:	8626                	mv	a2,s1
   12d8e:	02000593          	li	a1,32
   12d92:	8522                	mv	a0,s0
   12d94:	dd1fe0ef          	jal	ra,11b64 <pad>
   12d98:	183c                	addi	a5,sp,56
   12d9a:	4d81                	li	s11,0
   12d9c:	e83e                	sd	a5,16(sp)
   12d9e:	03adec63          	bltu	s11,s10,12dd6 <printf_core+0x5f6>
   12da2:	6709                	lui	a4,0x2
   12da4:	00eb4733          	xor	a4,s6,a4
   12da8:	86e6                	mv	a3,s9
   12daa:	8626                	mv	a2,s1
   12dac:	02000593          	li	a1,32
   12db0:	8522                	mv	a0,s0
   12db2:	db3fe0ef          	jal	ra,11b64 <pad>
   12db6:	00048d9b          	sext.w	s11,s1
   12dba:	0194d463          	bge	s1,s9,12dc2 <printf_core+0x5e2>
   12dbe:	000c8d9b          	sext.w	s11,s9
   12dc2:	67a2                	ld	a5,8(sp)
   12dc4:	a7b7d1e3          	bge	a5,s11,12826 <printf_core+0x46>
   12dc8:	225000ef          	jal	ra,137ec <__errno_location>
   12dcc:	04b00793          	li	a5,75
   12dd0:	b10d                	j	129f2 <printf_core+0x212>
   12dd2:	9d2a                	add	s10,s10,a0
   12dd4:	b749                	j	12d56 <printf_core+0x576>
   12dd6:	000c2583          	lw	a1,0(s8)
   12dda:	d5e1                	beqz	a1,12da2 <printf_core+0x5c2>
   12ddc:	6542                	ld	a0,16(sp)
   12dde:	0c11                	addi	s8,s8,4
   12de0:	347000ef          	jal	ra,13926 <wctomb>
   12de4:	9daa                	add	s11,s11,a0
   12de6:	862a                	mv	a2,a0
   12de8:	fbbd6de3          	bltu	s10,s11,12da2 <printf_core+0x5c2>
   12dec:	65c2                	ld	a1,16(sp)
   12dee:	8522                	mv	a0,s0
   12df0:	d5ffe0ef          	jal	ra,11b4e <out>
   12df4:	b76d                	j	12d9e <printf_core+0x5be>
   12df6:	000e0463          	beqz	t3,12dfe <printf_core+0x61e>
   12dfa:	fc0cc7e3          	bltz	s9,12dc8 <printf_core+0x5e8>
   12dfe:	65c6                	ld	a1,80(sp)
   12e00:	6666                	ld	a2,88(sp)
   12e02:	87da                	mv	a5,s6
   12e04:	8766                	mv	a4,s9
   12e06:	86a6                	mv	a3,s1
   12e08:	8522                	mv	a0,s0
   12e0a:	dd5fe0ef          	jal	ra,11bde <fmt_fp>
   12e0e:	8daa                	mv	s11,a0
   12e10:	fa0559e3          	bgez	a0,12dc2 <printf_core+0x5e2>
   12e14:	bf55                	j	12dc8 <printf_core+0x5e8>
   12e16:	834e                	mv	t1,s3
   12e18:	09f10613          	addi	a2,sp,159
   12e1c:	b379                	j	12baa <printf_core+0x3ca>
   12e1e:	8d32                	mv	s10,a2
   12e20:	b369                	j	12baa <printf_core+0x3ca>
   12e22:	c4041ee3          	bnez	s0,12a7e <printf_core+0x29e>
   12e26:	c40b8be3          	beqz	s7,12a7c <printf_core+0x29c>
   12e2a:	4405                	li	s0,1
   12e2c:	44a9                	li	s1,10
   12e2e:	00241793          	slli	a5,s0,0x2
   12e32:	97d6                	add	a5,a5,s5
   12e34:	438c                	lw	a1,0(a5)
   12e36:	ed81                	bnez	a1,12e4e <printf_core+0x66e>
   12e38:	4729                	li	a4,10
   12e3a:	00241793          	slli	a5,s0,0x2
   12e3e:	97d6                	add	a5,a5,s5
   12e40:	439c                	lw	a5,0(a5)
   12e42:	ba0795e3          	bnez	a5,129ec <printf_core+0x20c>
   12e46:	0405                	addi	s0,s0,1
   12e48:	fee419e3          	bne	s0,a4,12e3a <printf_core+0x65a>
   12e4c:	a819                	j	12e62 <printf_core+0x682>
   12e4e:	6782                	ld	a5,0(sp)
   12e50:	00441513          	slli	a0,s0,0x4
   12e54:	8652                	mv	a2,s4
   12e56:	953e                	add	a0,a0,a5
   12e58:	0405                	addi	s0,s0,1
   12e5a:	bdffe0ef          	jal	ra,11a38 <pop_arg>
   12e5e:	fc9418e3          	bne	s0,s1,12e2e <printf_core+0x64e>
   12e62:	4905                	li	s2,1
   12e64:	b929                	j	12a7e <printf_core+0x29e>

0000000000012e66 <vfprintf>:
   12e66:	7149                	addi	sp,sp,-368
   12e68:	fa5a                	sd	s6,304(sp)
   12e6a:	f65e                	sd	s7,296(sp)
   12e6c:	f262                	sd	s8,288(sp)
   12e6e:	08010b93          	addi	s7,sp,128
   12e72:	00810c13          	addi	s8,sp,8
   12e76:	8b0a                	mv	s6,sp
   12e78:	f2a2                	sd	s0,352(sp)
   12e7a:	e032                	sd	a2,0(sp)
   12e7c:	842a                	mv	s0,a0
   12e7e:	8762                	mv	a4,s8
   12e80:	86de                	mv	a3,s7
   12e82:	865a                	mv	a2,s6
   12e84:	4501                	li	a0,0
   12e86:	eea6                	sd	s1,344(sp)
   12e88:	fe56                	sd	s5,312(sp)
   12e8a:	f686                	sd	ra,360(sp)
   12e8c:	eaca                	sd	s2,336(sp)
   12e8e:	e6ce                	sd	s3,328(sp)
   12e90:	e2d2                	sd	s4,320(sp)
   12e92:	8aae                	mv	s5,a1
   12e94:	e402                	sd	zero,8(sp)
   12e96:	e802                	sd	zero,16(sp)
   12e98:	ec02                	sd	zero,24(sp)
   12e9a:	f002                	sd	zero,32(sp)
   12e9c:	f402                	sd	zero,40(sp)
   12e9e:	943ff0ef          	jal	ra,127e0 <printf_core>
   12ea2:	54fd                	li	s1,-1
   12ea4:	0a054363          	bltz	a0,12f4a <vfprintf+0xe4>
   12ea8:	08c42783          	lw	a5,140(s0)
   12eac:	4981                	li	s3,0
   12eae:	0007c663          	bltz	a5,12eba <vfprintf+0x54>
   12eb2:	8522                	mv	a0,s0
   12eb4:	28b000ef          	jal	ra,1393e <__lockfile>
   12eb8:	89aa                	mv	s3,a0
   12eba:	401c                	lw	a5,0(s0)
   12ebc:	08842703          	lw	a4,136(s0)
   12ec0:	0207fa13          	andi	s4,a5,32
   12ec4:	00e04563          	bgtz	a4,12ece <vfprintf+0x68>
   12ec8:	fdf7f793          	andi	a5,a5,-33
   12ecc:	c01c                	sw	a5,0(s0)
   12ece:	703c                	ld	a5,96(s0)
   12ed0:	ebd1                	bnez	a5,12f64 <vfprintf+0xfe>
   12ed2:	181c                	addi	a5,sp,48
   12ed4:	05843903          	ld	s2,88(s0)
   12ed8:	ec3c                	sd	a5,88(s0)
   12eda:	05000793          	li	a5,80
   12ede:	f03c                	sd	a5,96(s0)
   12ee0:	02043023          	sd	zero,32(s0)
   12ee4:	02043c23          	sd	zero,56(s0)
   12ee8:	02043423          	sd	zero,40(s0)
   12eec:	8522                	mv	a0,s0
   12eee:	39d000ef          	jal	ra,13a8a <__towrite>
   12ef2:	54fd                	li	s1,-1
   12ef4:	e909                	bnez	a0,12f06 <vfprintf+0xa0>
   12ef6:	8762                	mv	a4,s8
   12ef8:	86de                	mv	a3,s7
   12efa:	865a                	mv	a2,s6
   12efc:	85d6                	mv	a1,s5
   12efe:	8522                	mv	a0,s0
   12f00:	8e1ff0ef          	jal	ra,127e0 <printf_core>
   12f04:	84aa                	mv	s1,a0
   12f06:	02090463          	beqz	s2,12f2e <vfprintf+0xc8>
   12f0a:	643c                	ld	a5,72(s0)
   12f0c:	4601                	li	a2,0
   12f0e:	4581                	li	a1,0
   12f10:	8522                	mv	a0,s0
   12f12:	9782                	jalr	a5
   12f14:	741c                	ld	a5,40(s0)
   12f16:	e391                	bnez	a5,12f1a <vfprintf+0xb4>
   12f18:	54fd                	li	s1,-1
   12f1a:	05243c23          	sd	s2,88(s0)
   12f1e:	06043023          	sd	zero,96(s0)
   12f22:	02043023          	sd	zero,32(s0)
   12f26:	02043c23          	sd	zero,56(s0)
   12f2a:	02043423          	sd	zero,40(s0)
   12f2e:	401c                	lw	a5,0(s0)
   12f30:	0207f713          	andi	a4,a5,32
   12f34:	c311                	beqz	a4,12f38 <vfprintf+0xd2>
   12f36:	54fd                	li	s1,-1
   12f38:	00fa6a33          	or	s4,s4,a5
   12f3c:	01442023          	sw	s4,0(s0)
   12f40:	00098563          	beqz	s3,12f4a <vfprintf+0xe4>
   12f44:	8522                	mv	a0,s0
   12f46:	295000ef          	jal	ra,139da <__unlockfile>
   12f4a:	70b6                	ld	ra,360(sp)
   12f4c:	7416                	ld	s0,352(sp)
   12f4e:	6956                	ld	s2,336(sp)
   12f50:	69b6                	ld	s3,328(sp)
   12f52:	6a16                	ld	s4,320(sp)
   12f54:	7af2                	ld	s5,312(sp)
   12f56:	7b52                	ld	s6,304(sp)
   12f58:	7bb2                	ld	s7,296(sp)
   12f5a:	7c12                	ld	s8,288(sp)
   12f5c:	8526                	mv	a0,s1
   12f5e:	64f6                	ld	s1,344(sp)
   12f60:	6175                	addi	sp,sp,368
   12f62:	8082                	ret
   12f64:	02043903          	ld	s2,32(s0)
   12f68:	f80902e3          	beqz	s2,12eec <vfprintf+0x86>
   12f6c:	4901                	li	s2,0
   12f6e:	b761                	j	12ef6 <vfprintf+0x90>

0000000000012f70 <memcpy>:
   12f70:	0035f793          	andi	a5,a1,3
   12f74:	40078363          	beqz	a5,1337a <memcpy+0x40a>
   12f78:	22060b63          	beqz	a2,131ae <memcpy+0x23e>
   12f7c:	8e2a                	mv	t3,a0
   12f7e:	a019                	j	12f84 <memcpy+0x14>
   12f80:	22060663          	beqz	a2,131ac <memcpy+0x23c>
   12f84:	0005c703          	lbu	a4,0(a1) # ffffffff80000000 <__BSS_END__+0xffffffff7ffe7438>
   12f88:	0585                	addi	a1,a1,1
   12f8a:	0035f793          	andi	a5,a1,3
   12f8e:	00ee0023          	sb	a4,0(t3) # 3b9ad000 <__BSS_END__+0x3b994438>
   12f92:	167d                	addi	a2,a2,-1
   12f94:	0e05                	addi	t3,t3,1
   12f96:	f7ed                	bnez	a5,12f80 <memcpy+0x10>
   12f98:	003e7693          	andi	a3,t3,3
   12f9c:	87f2                	mv	a5,t3
   12f9e:	20068963          	beqz	a3,131b0 <memcpy+0x240>
   12fa2:	7139                	addi	sp,sp,-64
   12fa4:	fc22                	sd	s0,56(sp)
   12fa6:	f826                	sd	s1,48(sp)
   12fa8:	f44a                	sd	s2,40(sp)
   12faa:	f04e                	sd	s3,32(sp)
   12fac:	ec52                	sd	s4,24(sp)
   12fae:	e856                	sd	s5,16(sp)
   12fb0:	e45a                	sd	s6,8(sp)
   12fb2:	e05e                	sd	s7,0(sp)
   12fb4:	47fd                	li	a5,31
   12fb6:	0ac7f763          	bgeu	a5,a2,13064 <memcpy+0xf4>
   12fba:	4709                	li	a4,2
   12fbc:	0005c803          	lbu	a6,0(a1)
   12fc0:	419c                	lw	a5,0(a1)
   12fc2:	30e68f63          	beq	a3,a4,132e0 <memcpy+0x370>
   12fc6:	470d                	li	a4,3
   12fc8:	28e68863          	beq	a3,a4,13258 <memcpy+0x2e8>
   12fcc:	0015c883          	lbu	a7,1(a1)
   12fd0:	0025c683          	lbu	a3,2(a1)
   12fd4:	fec60713          	addi	a4,a2,-20
   12fd8:	ff077393          	andi	t2,a4,-16
   12fdc:	058d                	addi	a1,a1,3
   12fde:	003e0413          	addi	s0,t3,3
   12fe2:	01338913          	addi	s2,t2,19
   12fe6:	00475493          	srli	s1,a4,0x4
   12fea:	010e0023          	sb	a6,0(t3)
   12fee:	011e00a3          	sb	a7,1(t3)
   12ff2:	00de0123          	sb	a3,2(t3)
   12ff6:	9972                	add	s2,s2,t3
   12ff8:	832e                	mv	t1,a1
   12ffa:	8722                	mv	a4,s0
   12ffc:	00132883          	lw	a7,1(t1)
   13000:	00532803          	lw	a6,5(t1)
   13004:	00932683          	lw	a3,9(t1)
   13008:	0187de1b          	srliw	t3,a5,0x18
   1300c:	00d32783          	lw	a5,13(t1)
   13010:	0088929b          	slliw	t0,a7,0x8
   13014:	00881f9b          	slliw	t6,a6,0x8
   13018:	00869f1b          	slliw	t5,a3,0x8
   1301c:	0188d89b          	srliw	a7,a7,0x18
   13020:	0188581b          	srliw	a6,a6,0x18
   13024:	0186d69b          	srliw	a3,a3,0x18
   13028:	00879e9b          	slliw	t4,a5,0x8
   1302c:	005e6e33          	or	t3,t3,t0
   13030:	01f8e8b3          	or	a7,a7,t6
   13034:	01e86833          	or	a6,a6,t5
   13038:	01d6e6b3          	or	a3,a3,t4
   1303c:	01c72023          	sw	t3,0(a4) # 2000 <exit-0xe120>
   13040:	01172223          	sw	a7,4(a4)
   13044:	01072423          	sw	a6,8(a4)
   13048:	c754                	sw	a3,12(a4)
   1304a:	0741                	addi	a4,a4,16
   1304c:	0341                	addi	t1,t1,16
   1304e:	fb2717e3          	bne	a4,s2,12ffc <memcpy+0x8c>
   13052:	00148793          	addi	a5,s1,1
   13056:	0792                	slli	a5,a5,0x4
   13058:	1635                	addi	a2,a2,-19
   1305a:	40760633          	sub	a2,a2,t2
   1305e:	00f40e33          	add	t3,s0,a5
   13062:	95be                	add	a1,a1,a5
   13064:	01067793          	andi	a5,a2,16
   13068:	00867713          	andi	a4,a2,8
   1306c:	00467813          	andi	a6,a2,4
   13070:	00267693          	andi	a3,a2,2
   13074:	8a05                	andi	a2,a2,1
   13076:	34078163          	beqz	a5,133b8 <memcpy+0x448>
   1307a:	00e5c783          	lbu	a5,14(a1)
   1307e:	0005cb83          	lbu	s7,0(a1)
   13082:	0015cb03          	lbu	s6,1(a1)
   13086:	0025ca83          	lbu	s5,2(a1)
   1308a:	0035ca03          	lbu	s4,3(a1)
   1308e:	0045c983          	lbu	s3,4(a1)
   13092:	0055c903          	lbu	s2,5(a1)
   13096:	0065c483          	lbu	s1,6(a1)
   1309a:	0075c403          	lbu	s0,7(a1)
   1309e:	0085c383          	lbu	t2,8(a1)
   130a2:	0095c283          	lbu	t0,9(a1)
   130a6:	00a5cf83          	lbu	t6,10(a1)
   130aa:	00b5cf03          	lbu	t5,11(a1)
   130ae:	00c5ce83          	lbu	t4,12(a1)
   130b2:	00d5c303          	lbu	t1,13(a1)
   130b6:	00f5c883          	lbu	a7,15(a1)
   130ba:	00fe0723          	sb	a5,14(t3)
   130be:	017e0023          	sb	s7,0(t3)
   130c2:	016e00a3          	sb	s6,1(t3)
   130c6:	015e0123          	sb	s5,2(t3)
   130ca:	014e01a3          	sb	s4,3(t3)
   130ce:	013e0223          	sb	s3,4(t3)
   130d2:	012e02a3          	sb	s2,5(t3)
   130d6:	009e0323          	sb	s1,6(t3)
   130da:	008e03a3          	sb	s0,7(t3)
   130de:	007e0423          	sb	t2,8(t3)
   130e2:	005e04a3          	sb	t0,9(t3)
   130e6:	01fe0523          	sb	t6,10(t3)
   130ea:	01ee05a3          	sb	t5,11(t3)
   130ee:	01de0623          	sb	t4,12(t3)
   130f2:	006e06a3          	sb	t1,13(t3)
   130f6:	05c1                	addi	a1,a1,16
   130f8:	010e0793          	addi	a5,t3,16
   130fc:	011e07a3          	sb	a7,15(t3)
   13100:	26070b63          	beqz	a4,13376 <memcpy+0x406>
   13104:	0065c703          	lbu	a4,6(a1)
   13108:	0005c283          	lbu	t0,0(a1)
   1310c:	0015cf83          	lbu	t6,1(a1)
   13110:	0025cf03          	lbu	t5,2(a1)
   13114:	0035ce83          	lbu	t4,3(a1)
   13118:	0045ce03          	lbu	t3,4(a1)
   1311c:	0055c303          	lbu	t1,5(a1)
   13120:	0075c883          	lbu	a7,7(a1)
   13124:	00e78323          	sb	a4,6(a5)
   13128:	00578023          	sb	t0,0(a5)
   1312c:	01f780a3          	sb	t6,1(a5)
   13130:	01e78123          	sb	t5,2(a5)
   13134:	01d781a3          	sb	t4,3(a5)
   13138:	01c78223          	sb	t3,4(a5)
   1313c:	006782a3          	sb	t1,5(a5)
   13140:	05a1                	addi	a1,a1,8
   13142:	00878713          	addi	a4,a5,8
   13146:	011783a3          	sb	a7,7(a5)
   1314a:	26080563          	beqz	a6,133b4 <memcpy+0x444>
   1314e:	0025c783          	lbu	a5,2(a1)
   13152:	0005c303          	lbu	t1,0(a1)
   13156:	0015c883          	lbu	a7,1(a1)
   1315a:	0035c803          	lbu	a6,3(a1)
   1315e:	00f70123          	sb	a5,2(a4)
   13162:	00670023          	sb	t1,0(a4)
   13166:	011700a3          	sb	a7,1(a4)
   1316a:	0591                	addi	a1,a1,4
   1316c:	00470793          	addi	a5,a4,4
   13170:	010701a3          	sb	a6,3(a4)
   13174:	1e068f63          	beqz	a3,13372 <memcpy+0x402>
   13178:	0005c703          	lbu	a4,0(a1)
   1317c:	0015c683          	lbu	a3,1(a1)
   13180:	0589                	addi	a1,a1,2
   13182:	00e78023          	sb	a4,0(a5)
   13186:	00d780a3          	sb	a3,1(a5)
   1318a:	00278713          	addi	a4,a5,2
   1318e:	c609                	beqz	a2,13198 <memcpy+0x228>
   13190:	0005c783          	lbu	a5,0(a1)
   13194:	00f70023          	sb	a5,0(a4)
   13198:	7462                	ld	s0,56(sp)
   1319a:	74c2                	ld	s1,48(sp)
   1319c:	7922                	ld	s2,40(sp)
   1319e:	7982                	ld	s3,32(sp)
   131a0:	6a62                	ld	s4,24(sp)
   131a2:	6ac2                	ld	s5,16(sp)
   131a4:	6b22                	ld	s6,8(sp)
   131a6:	6b82                	ld	s7,0(sp)
   131a8:	6121                	addi	sp,sp,64
   131aa:	8082                	ret
   131ac:	8082                	ret
   131ae:	8082                	ret
   131b0:	473d                	li	a4,15
   131b2:	04c77963          	bgeu	a4,a2,13204 <memcpy+0x294>
   131b6:	01c5e733          	or	a4,a1,t3
   131ba:	8b1d                	andi	a4,a4,7
   131bc:	ff060e93          	addi	t4,a2,-16
   131c0:	1a071f63          	bnez	a4,1337e <memcpy+0x40e>
   131c4:	010eb713          	sltiu	a4,t4,16
   131c8:	00174713          	xori	a4,a4,1
   131cc:	0ff77713          	zext.b	a4,a4
   131d0:	1a070763          	beqz	a4,1337e <memcpy+0x40e>
   131d4:	004ede93          	srli	t4,t4,0x4
   131d8:	001e8313          	addi	t1,t4,1
   131dc:	872e                	mv	a4,a1
   131de:	00873883          	ld	a7,8(a4)
   131e2:	00073803          	ld	a6,0(a4)
   131e6:	0685                	addi	a3,a3,1
   131e8:	0117b423          	sd	a7,8(a5)
   131ec:	0107b023          	sd	a6,0(a5)
   131f0:	0741                	addi	a4,a4,16
   131f2:	07c1                	addi	a5,a5,16
   131f4:	fe66e5e3          	bltu	a3,t1,131de <memcpy+0x26e>
   131f8:	001e8793          	addi	a5,t4,1
   131fc:	0792                	slli	a5,a5,0x4
   131fe:	8a3d                	andi	a2,a2,15
   13200:	9e3e                	add	t3,t3,a5
   13202:	95be                	add	a1,a1,a5
   13204:	00867693          	andi	a3,a2,8
   13208:	00467713          	andi	a4,a2,4
   1320c:	00267793          	andi	a5,a2,2
   13210:	8a05                	andi	a2,a2,1
   13212:	ca91                	beqz	a3,13226 <memcpy+0x2b6>
   13214:	0005a803          	lw	a6,0(a1)
   13218:	41d4                	lw	a3,4(a1)
   1321a:	0e21                	addi	t3,t3,8
   1321c:	05a1                	addi	a1,a1,8
   1321e:	ff0e2c23          	sw	a6,-8(t3)
   13222:	fede2e23          	sw	a3,-4(t3)
   13226:	c711                	beqz	a4,13232 <memcpy+0x2c2>
   13228:	4198                	lw	a4,0(a1)
   1322a:	0e11                	addi	t3,t3,4
   1322c:	0591                	addi	a1,a1,4
   1322e:	feee2e23          	sw	a4,-4(t3)
   13232:	18078563          	beqz	a5,133bc <memcpy+0x44c>
   13236:	0005c783          	lbu	a5,0(a1)
   1323a:	0015c703          	lbu	a4,1(a1)
   1323e:	0589                	addi	a1,a1,2
   13240:	00fe0023          	sb	a5,0(t3)
   13244:	00ee00a3          	sb	a4,1(t3)
   13248:	002e0793          	addi	a5,t3,2
   1324c:	d22d                	beqz	a2,131ae <memcpy+0x23e>
   1324e:	0005c703          	lbu	a4,0(a1)
   13252:	00e78023          	sb	a4,0(a5)
   13256:	8082                	ret
   13258:	fec60713          	addi	a4,a2,-20
   1325c:	ff077413          	andi	s0,a4,-16
   13260:	0585                	addi	a1,a1,1
   13262:	001e0493          	addi	s1,t3,1
   13266:	01140393          	addi	t2,s0,17
   1326a:	00475913          	srli	s2,a4,0x4
   1326e:	010e0023          	sb	a6,0(t3)
   13272:	93f2                	add	t2,t2,t3
   13274:	832e                	mv	t1,a1
   13276:	8726                	mv	a4,s1
   13278:	00332883          	lw	a7,3(t1)
   1327c:	00732803          	lw	a6,7(t1)
   13280:	00b32683          	lw	a3,11(t1)
   13284:	0087de1b          	srliw	t3,a5,0x8
   13288:	00f32783          	lw	a5,15(t1)
   1328c:	0188929b          	slliw	t0,a7,0x18
   13290:	01881f9b          	slliw	t6,a6,0x18
   13294:	01869f1b          	slliw	t5,a3,0x18
   13298:	0088d89b          	srliw	a7,a7,0x8
   1329c:	0088581b          	srliw	a6,a6,0x8
   132a0:	0086d69b          	srliw	a3,a3,0x8
   132a4:	01879e9b          	slliw	t4,a5,0x18
   132a8:	005e6e33          	or	t3,t3,t0
   132ac:	01f8e8b3          	or	a7,a7,t6
   132b0:	01e86833          	or	a6,a6,t5
   132b4:	01d6e6b3          	or	a3,a3,t4
   132b8:	01c72023          	sw	t3,0(a4)
   132bc:	01172223          	sw	a7,4(a4)
   132c0:	01072423          	sw	a6,8(a4)
   132c4:	c754                	sw	a3,12(a4)
   132c6:	0741                	addi	a4,a4,16
   132c8:	0341                	addi	t1,t1,16
   132ca:	fa7717e3          	bne	a4,t2,13278 <memcpy+0x308>
   132ce:	00190793          	addi	a5,s2,1
   132d2:	0792                	slli	a5,a5,0x4
   132d4:	163d                	addi	a2,a2,-17
   132d6:	8e01                	sub	a2,a2,s0
   132d8:	00f48e33          	add	t3,s1,a5
   132dc:	95be                	add	a1,a1,a5
   132de:	b359                	j	13064 <memcpy+0xf4>
   132e0:	0015c683          	lbu	a3,1(a1)
   132e4:	fec60713          	addi	a4,a2,-20
   132e8:	ff077393          	andi	t2,a4,-16
   132ec:	0589                	addi	a1,a1,2
   132ee:	002e0413          	addi	s0,t3,2
   132f2:	01238913          	addi	s2,t2,18
   132f6:	00475493          	srli	s1,a4,0x4
   132fa:	010e0023          	sb	a6,0(t3)
   132fe:	00de00a3          	sb	a3,1(t3)
   13302:	9972                	add	s2,s2,t3
   13304:	832e                	mv	t1,a1
   13306:	8722                	mv	a4,s0
   13308:	00232883          	lw	a7,2(t1)
   1330c:	00632803          	lw	a6,6(t1)
   13310:	00a32683          	lw	a3,10(t1)
   13314:	0107de1b          	srliw	t3,a5,0x10
   13318:	00e32783          	lw	a5,14(t1)
   1331c:	0108929b          	slliw	t0,a7,0x10
   13320:	01081f9b          	slliw	t6,a6,0x10
   13324:	01069f1b          	slliw	t5,a3,0x10
   13328:	0108d89b          	srliw	a7,a7,0x10
   1332c:	0108581b          	srliw	a6,a6,0x10
   13330:	0106d69b          	srliw	a3,a3,0x10
   13334:	01079e9b          	slliw	t4,a5,0x10
   13338:	005e6e33          	or	t3,t3,t0
   1333c:	01f8e8b3          	or	a7,a7,t6
   13340:	01e86833          	or	a6,a6,t5
   13344:	01d6e6b3          	or	a3,a3,t4
   13348:	01c72023          	sw	t3,0(a4)
   1334c:	01172223          	sw	a7,4(a4)
   13350:	01072423          	sw	a6,8(a4)
   13354:	c754                	sw	a3,12(a4)
   13356:	0741                	addi	a4,a4,16
   13358:	0341                	addi	t1,t1,16
   1335a:	fb2717e3          	bne	a4,s2,13308 <memcpy+0x398>
   1335e:	00148793          	addi	a5,s1,1
   13362:	0792                	slli	a5,a5,0x4
   13364:	1639                	addi	a2,a2,-18
   13366:	40760633          	sub	a2,a2,t2
   1336a:	00f40e33          	add	t3,s0,a5
   1336e:	95be                	add	a1,a1,a5
   13370:	b9d5                	j	13064 <memcpy+0xf4>
   13372:	873e                	mv	a4,a5
   13374:	bd29                	j	1318e <memcpy+0x21e>
   13376:	873e                	mv	a4,a5
   13378:	bbc9                	j	1314a <memcpy+0x1da>
   1337a:	8e2a                	mv	t3,a0
   1337c:	b931                	j	12f98 <memcpy+0x28>
   1337e:	004ede93          	srli	t4,t4,0x4
   13382:	001e8f13          	addi	t5,t4,1
   13386:	0f12                	slli	t5,t5,0x4
   13388:	9f2e                	add	t5,t5,a1
   1338a:	87ae                	mv	a5,a1
   1338c:	8772                	mv	a4,t3
   1338e:	0007a303          	lw	t1,0(a5)
   13392:	0047a883          	lw	a7,4(a5)
   13396:	0087a803          	lw	a6,8(a5)
   1339a:	47d4                	lw	a3,12(a5)
   1339c:	00672023          	sw	t1,0(a4)
   133a0:	01172223          	sw	a7,4(a4)
   133a4:	01072423          	sw	a6,8(a4)
   133a8:	c754                	sw	a3,12(a4)
   133aa:	07c1                	addi	a5,a5,16
   133ac:	0741                	addi	a4,a4,16
   133ae:	feff10e3          	bne	t5,a5,1338e <memcpy+0x41e>
   133b2:	b599                	j	131f8 <memcpy+0x288>
   133b4:	87ba                	mv	a5,a4
   133b6:	bb7d                	j	13174 <memcpy+0x204>
   133b8:	87f2                	mv	a5,t3
   133ba:	b399                	j	13100 <memcpy+0x190>
   133bc:	87f2                	mv	a5,t3
   133be:	b579                	j	1324c <memcpy+0x2dc>

00000000000133c0 <memset>:
   133c0:	c679                	beqz	a2,1348e <memset+0xce>
   133c2:	0ff5f793          	zext.b	a5,a1
   133c6:	00f50023          	sb	a5,0(a0)
   133ca:	00c50733          	add	a4,a0,a2
   133ce:	fef70fa3          	sb	a5,-1(a4)
   133d2:	4689                	li	a3,2
   133d4:	0ac6fd63          	bgeu	a3,a2,1348e <memset+0xce>
   133d8:	00f500a3          	sb	a5,1(a0)
   133dc:	00f50123          	sb	a5,2(a0)
   133e0:	fef70f23          	sb	a5,-2(a4)
   133e4:	fef70ea3          	sb	a5,-3(a4)
   133e8:	4699                	li	a3,6
   133ea:	0ac6f263          	bgeu	a3,a2,1348e <memset+0xce>
   133ee:	00f501a3          	sb	a5,3(a0)
   133f2:	fef70e23          	sb	a5,-4(a4)
   133f6:	46a1                	li	a3,8
   133f8:	08c6fb63          	bgeu	a3,a2,1348e <memset+0xce>
   133fc:	0ff5f593          	zext.b	a1,a1
   13400:	0085979b          	slliw	a5,a1,0x8
   13404:	40a00733          	neg	a4,a0
   13408:	8b0d                	andi	a4,a4,3
   1340a:	9fad                	addw	a5,a5,a1
   1340c:	8e19                	sub	a2,a2,a4
   1340e:	0107959b          	slliw	a1,a5,0x10
   13412:	9fad                	addw	a5,a5,a1
   13414:	972a                	add	a4,a4,a0
   13416:	9a71                	andi	a2,a2,-4
   13418:	c31c                	sw	a5,0(a4)
   1341a:	00c705b3          	add	a1,a4,a2
   1341e:	fef5ae23          	sw	a5,-4(a1)
   13422:	06c6f663          	bgeu	a3,a2,1348e <memset+0xce>
   13426:	c35c                	sw	a5,4(a4)
   13428:	c71c                	sw	a5,8(a4)
   1342a:	fef5aa23          	sw	a5,-12(a1)
   1342e:	fef5ac23          	sw	a5,-8(a1)
   13432:	46e1                	li	a3,24
   13434:	04c6fd63          	bgeu	a3,a2,1348e <memset+0xce>
   13438:	00477813          	andi	a6,a4,4
   1343c:	c75c                	sw	a5,12(a4)
   1343e:	cb1c                	sw	a5,16(a4)
   13440:	cb5c                	sw	a5,20(a4)
   13442:	cf1c                	sw	a5,24(a4)
   13444:	0861                	addi	a6,a6,24
   13446:	02079893          	slli	a7,a5,0x20
   1344a:	02079693          	slli	a3,a5,0x20
   1344e:	0208d893          	srli	a7,a7,0x20
   13452:	fef5a223          	sw	a5,-28(a1)
   13456:	fef5a423          	sw	a5,-24(a1)
   1345a:	fef5a623          	sw	a5,-20(a1)
   1345e:	fef5a823          	sw	a5,-16(a1)
   13462:	41060633          	sub	a2,a2,a6
   13466:	47fd                	li	a5,31
   13468:	9742                	add	a4,a4,a6
   1346a:	0116e6b3          	or	a3,a3,a7
   1346e:	02c7f063          	bgeu	a5,a2,1348e <memset+0xce>
   13472:	1601                	addi	a2,a2,-32
   13474:	fe067793          	andi	a5,a2,-32
   13478:	02078793          	addi	a5,a5,32
   1347c:	97ba                	add	a5,a5,a4
   1347e:	e314                	sd	a3,0(a4)
   13480:	e714                	sd	a3,8(a4)
   13482:	eb14                	sd	a3,16(a4)
   13484:	ef14                	sd	a3,24(a4)
   13486:	02070713          	addi	a4,a4,32
   1348a:	fef71ae3          	bne	a4,a5,1347e <memset+0xbe>
   1348e:	8082                	ret

0000000000013490 <strnlen>:
   13490:	1101                	addi	sp,sp,-32
   13492:	e822                	sd	s0,16(sp)
   13494:	862e                	mv	a2,a1
   13496:	842e                	mv	s0,a1
   13498:	4581                	li	a1,0
   1349a:	e426                	sd	s1,8(sp)
   1349c:	ec06                	sd	ra,24(sp)
   1349e:	84aa                	mv	s1,a0
   134a0:	724000ef          	jal	ra,13bc4 <memchr>
   134a4:	c519                	beqz	a0,134b2 <strnlen+0x22>
   134a6:	60e2                	ld	ra,24(sp)
   134a8:	6442                	ld	s0,16(sp)
   134aa:	8d05                	sub	a0,a0,s1
   134ac:	64a2                	ld	s1,8(sp)
   134ae:	6105                	addi	sp,sp,32
   134b0:	8082                	ret
   134b2:	60e2                	ld	ra,24(sp)
   134b4:	8522                	mv	a0,s0
   134b6:	6442                	ld	s0,16(sp)
   134b8:	64a2                	ld	s1,8(sp)
   134ba:	6105                	addi	sp,sp,32
   134bc:	8082                	ret

00000000000134be <__lock>:
   134be:	9db18603          	lb	a2,-1573(gp) # 181db <__libc+0x3>
   134c2:	872a                	mv	a4,a0
   134c4:	c269                	beqz	a2,13586 <__lock+0xc8>
   134c6:	800006b7          	lui	a3,0x80000
   134ca:	4581                	li	a1,0
   134cc:	0685                	addi	a3,a3,1
   134ce:	160727af          	lr.w.aqrl	a5,(a4)
   134d2:	00b79563          	bne	a5,a1,134dc <__lock+0x1e>
   134d6:	1ed7252f          	sc.w.aqrl	a0,a3,(a4)
   134da:	f975                	bnez	a0,134ce <__lock+0x10>
   134dc:	2781                	sext.w	a5,a5
   134de:	00065463          	bgez	a2,134e6 <__lock+0x28>
   134e2:	9c018da3          	sb	zero,-1573(gp) # 181db <__libc+0x3>
   134e6:	c3c5                	beqz	a5,13586 <__lock+0xc8>
   134e8:	800006b7          	lui	a3,0x80000
   134ec:	45a9                	li	a1,10
   134ee:	fff6c813          	not	a6,a3
   134f2:	0016861b          	addiw	a2,a3,1
   134f6:	86be                	mv	a3,a5
   134f8:	0007d463          	bgez	a5,13500 <__lock+0x42>
   134fc:	00f806bb          	addw	a3,a6,a5
   13500:	00d6053b          	addw	a0,a2,a3
   13504:	160727af          	lr.w.aqrl	a5,(a4)
   13508:	00d79663          	bne	a5,a3,13514 <__lock+0x56>
   1350c:	1ea728af          	sc.w.aqrl	a7,a0,(a4)
   13510:	fe089ae3          	bnez	a7,13504 <__lock+0x46>
   13514:	2781                	sext.w	a5,a5
   13516:	06f68863          	beq	a3,a5,13586 <__lock+0xc8>
   1351a:	35fd                	addiw	a1,a1,-1
   1351c:	fde9                	bnez	a1,134f6 <__lock+0x38>
   1351e:	431c                	lw	a5,0(a4)
   13520:	0007861b          	sext.w	a2,a5
   13524:	2785                	addiw	a5,a5,1
   13526:	160726af          	lr.w.aqrl	a3,(a4)
   1352a:	00c69563          	bne	a3,a2,13534 <__lock+0x76>
   1352e:	1ef725af          	sc.w.aqrl	a1,a5,(a4)
   13532:	f9f5                	bnez	a1,13526 <__lock+0x68>
   13534:	2681                	sext.w	a3,a3
   13536:	fed614e3          	bne	a2,a3,1351e <__lock+0x60>
   1353a:	80000837          	lui	a6,0x80000
   1353e:	fda00313          	li	t1,-38
   13542:	fff84e13          	not	t3,a6
   13546:	86be                	mv	a3,a5
   13548:	0207d363          	bgez	a5,1356e <__lock+0xb0>
   1354c:	06200893          	li	a7,98
   13550:	853a                	mv	a0,a4
   13552:	08000593          	li	a1,128
   13556:	863e                	mv	a2,a5
   13558:	4681                	li	a3,0
   1355a:	00000073          	ecall
   1355e:	00651663          	bne	a0,t1,1356a <__lock+0xac>
   13562:	853a                	mv	a0,a4
   13564:	4581                	li	a1,0
   13566:	00000073          	ecall
   1356a:	00fe06bb          	addw	a3,t3,a5
   1356e:	00d8063b          	addw	a2,a6,a3
   13572:	160727af          	lr.w.aqrl	a5,(a4)
   13576:	00d79563          	bne	a5,a3,13580 <__lock+0xc2>
   1357a:	1ec725af          	sc.w.aqrl	a1,a2,(a4)
   1357e:	f9f5                	bnez	a1,13572 <__lock+0xb4>
   13580:	2781                	sext.w	a5,a5
   13582:	fcf692e3          	bne	a3,a5,13546 <__lock+0x88>
   13586:	8082                	ret

0000000000013588 <__unlock>:
   13588:	4118                	lw	a4,0(a0)
   1358a:	87aa                	mv	a5,a0
   1358c:	04075a63          	bgez	a4,135e0 <__unlock+0x58>
   13590:	800005b7          	lui	a1,0x80000
   13594:	fff5c593          	not	a1,a1
   13598:	4398                	lw	a4,0(a5)
   1359a:	0007069b          	sext.w	a3,a4
   1359e:	9f2d                	addw	a4,a4,a1
   135a0:	1607a62f          	lr.w.aqrl	a2,(a5)
   135a4:	00d61563          	bne	a2,a3,135ae <__unlock+0x26>
   135a8:	1ee7a52f          	sc.w.aqrl	a0,a4,(a5)
   135ac:	f975                	bnez	a0,135a0 <__unlock+0x18>
   135ae:	0006071b          	sext.w	a4,a2
   135b2:	fee693e3          	bne	a3,a4,13598 <__unlock+0x10>
   135b6:	80000737          	lui	a4,0x80000
   135ba:	0705                	addi	a4,a4,1
   135bc:	02e68263          	beq	a3,a4,135e0 <__unlock+0x58>
   135c0:	06200893          	li	a7,98
   135c4:	853e                	mv	a0,a5
   135c6:	08100593          	li	a1,129
   135ca:	4605                	li	a2,1
   135cc:	00000073          	ecall
   135d0:	fda00713          	li	a4,-38
   135d4:	00e51663          	bne	a0,a4,135e0 <__unlock+0x58>
   135d8:	853e                	mv	a0,a5
   135da:	4585                	li	a1,1
   135dc:	00000073          	ecall
   135e0:	8082                	ret

00000000000135e2 <__init_tp>:
   135e2:	1141                	addi	sp,sp,-16
   135e4:	e022                	sd	s0,0(sp)
   135e6:	e406                	sd	ra,8(sp)
   135e8:	842a                	mv	s0,a0
   135ea:	e108                	sd	a0,0(a0)
   135ec:	0c850513          	addi	a0,a0,200
   135f0:	662000ef          	jal	ra,13c52 <__set_thread_area>
   135f4:	02054f63          	bltz	a0,13632 <__init_tp+0x50>
   135f8:	e501                	bnez	a0,13600 <__init_tp+0x1e>
   135fa:	4785                	li	a5,1
   135fc:	9cf18c23          	sb	a5,-1576(gp) # 181d8 <__libc>
   13600:	4789                	li	a5,2
   13602:	d41c                	sw	a5,40(s0)
   13604:	06000893          	li	a7,96
   13608:	22818513          	addi	a0,gp,552 # 18a28 <__thread_list_lock>
   1360c:	00000073          	ecall
   13610:	a1018793          	addi	a5,gp,-1520 # 18210 <__libc+0x38>
   13614:	ec5c                	sd	a5,152(s0)
   13616:	07840793          	addi	a5,s0,120
   1361a:	fc3c                	sd	a5,120(s0)
   1361c:	9c81b783          	ld	a5,-1592(gp) # 181c8 <__sysinfo>
   13620:	d008                	sw	a0,32(s0)
   13622:	ec1c                	sd	a5,24(s0)
   13624:	e400                	sd	s0,8(s0)
   13626:	e800                	sd	s0,16(s0)
   13628:	4501                	li	a0,0
   1362a:	60a2                	ld	ra,8(sp)
   1362c:	6402                	ld	s0,0(sp)
   1362e:	0141                	addi	sp,sp,16
   13630:	8082                	ret
   13632:	557d                	li	a0,-1
   13634:	bfdd                	j	1362a <__init_tp+0x48>

0000000000013636 <__copy_tls>:
   13636:	7139                	addi	sp,sp,-64
   13638:	ec4e                	sd	s3,24(sp)
   1363a:	9d818993          	addi	s3,gp,-1576 # 181d8 <__libc>
   1363e:	0289b783          	ld	a5,40(s3)
   13642:	f426                	sd	s1,40(sp)
   13644:	0189b483          	ld	s1,24(s3)
   13648:	078e                	slli	a5,a5,0x3
   1364a:	f3800713          	li	a4,-200
   1364e:	14e1                	addi	s1,s1,-8
   13650:	8c9d                	sub	s1,s1,a5
   13652:	0209b783          	ld	a5,32(s3)
   13656:	8f09                	sub	a4,a4,a0
   13658:	f04a                	sd	s2,32(sp)
   1365a:	17fd                	addi	a5,a5,-1
   1365c:	8ff9                	and	a5,a5,a4
   1365e:	0109b903          	ld	s2,16(s3)
   13662:	f822                	sd	s0,48(sp)
   13664:	e456                	sd	s5,8(sp)
   13666:	94aa                	add	s1,s1,a0
   13668:	00f50433          	add	s0,a0,a5
   1366c:	6a85                	lui	s5,0x1
   1366e:	e852                	sd	s4,16(sp)
   13670:	e05a                	sd	s6,0(sp)
   13672:	fc06                	sd	ra,56(sp)
   13674:	0c840b13          	addi	s6,s0,200
   13678:	00848a13          	addi	s4,s1,8
   1367c:	800a8a93          	addi	s5,s5,-2048 # 800 <exit-0xf920>
   13680:	02091163          	bnez	s2,136a2 <__copy_tls+0x6c>
   13684:	0289b783          	ld	a5,40(s3)
   13688:	70e2                	ld	ra,56(sp)
   1368a:	8522                	mv	a0,s0
   1368c:	e09c                	sd	a5,0(s1)
   1368e:	e064                	sd	s1,192(s0)
   13690:	7442                	ld	s0,48(sp)
   13692:	74a2                	ld	s1,40(sp)
   13694:	7902                	ld	s2,32(sp)
   13696:	69e2                	ld	s3,24(sp)
   13698:	6a42                	ld	s4,16(sp)
   1369a:	6aa2                	ld	s5,8(sp)
   1369c:	6b02                	ld	s6,0(sp)
   1369e:	6121                	addi	sp,sp,64
   136a0:	8082                	ret
   136a2:	02893783          	ld	a5,40(s2)
   136a6:	00893583          	ld	a1,8(s2)
   136aa:	0a21                	addi	s4,s4,8
   136ac:	97da                	add	a5,a5,s6
   136ae:	97d6                	add	a5,a5,s5
   136b0:	fefa3c23          	sd	a5,-8(s4)
   136b4:	02893503          	ld	a0,40(s2)
   136b8:	01093603          	ld	a2,16(s2)
   136bc:	955a                	add	a0,a0,s6
   136be:	8b3ff0ef          	jal	ra,12f70 <memcpy>
   136c2:	00093903          	ld	s2,0(s2)
   136c6:	bf6d                	j	13680 <__copy_tls+0x4a>

00000000000136c8 <__init_tls>:
   136c8:	01853e83          	ld	t4,24(a0)
   136cc:	8f418313          	addi	t1,gp,-1804 # 180f4 <__default_stacksize>
   136d0:	02853803          	ld	a6,40(a0)
   136d4:	00032583          	lw	a1,0(t1)
   136d8:	1141                	addi	sp,sp,-16
   136da:	6474e8b7          	lui	a7,0x6474e
   136de:	e406                	sd	ra,8(sp)
   136e0:	e022                	sd	s0,0(sp)
   136e2:	87f6                	mv	a5,t4
   136e4:	4e01                	li	t3,0
   136e6:	4701                	li	a4,0
   136e8:	4681                	li	a3,0
   136ea:	4f99                	li	t6,6
   136ec:	4289                	li	t0,2
   136ee:	00005f17          	auipc	t5,0x5
   136f2:	a22f3f03          	ld	t5,-1502(t5) # 18110 <_GLOBAL_OFFSET_TABLE_+0x8>
   136f6:	439d                	li	t2,7
   136f8:	55188893          	addi	a7,a7,1361 # 6474e551 <__BSS_END__+0x64735989>
   136fc:	008000b7          	lui	ra,0x800
   13700:	08081c63          	bnez	a6,13798 <__init_tls+0xd0>
   13704:	000e0463          	beqz	t3,1370c <__init_tls+0x44>
   13708:	00b32023          	sw	a1,0(t1)
   1370c:	38018793          	addi	a5,gp,896 # 18b80 <main_tls>
   13710:	9d818613          	addi	a2,gp,-1576 # 181d8 <__libc>
   13714:	ce89                	beqz	a3,1372e <__init_tls+0x66>
   13716:	6a8c                	ld	a1,16(a3)
   13718:	ea1c                	sd	a5,16(a2)
   1371a:	972e                	add	a4,a4,a1
   1371c:	e798                	sd	a4,8(a5)
   1371e:	7298                	ld	a4,32(a3)
   13720:	eb98                	sd	a4,16(a5)
   13722:	7698                	ld	a4,40(a3)
   13724:	ef98                	sd	a4,24(a5)
   13726:	7a98                	ld	a4,48(a3)
   13728:	f398                	sd	a4,32(a5)
   1372a:	4705                	li	a4,1
   1372c:	f618                	sd	a4,40(a2)
   1372e:	0187b803          	ld	a6,24(a5)
   13732:	6794                	ld	a3,8(a5)
   13734:	738c                	ld	a1,32(a5)
   13736:	00d80733          	add	a4,a6,a3
   1373a:	fff58513          	addi	a0,a1,-1 # ffffffff7fffffff <__BSS_END__+0xffffffff7ffe7437>
   1373e:	40e00733          	neg	a4,a4
   13742:	8f69                	and	a4,a4,a0
   13744:	8ee9                	and	a3,a3,a0
   13746:	9742                	add	a4,a4,a6
   13748:	ef98                	sd	a4,24(a5)
   1374a:	f794                	sd	a3,40(a5)
   1374c:	451d                	li	a0,7
   1374e:	00b56463          	bltu	a0,a1,13756 <__init_tls+0x8e>
   13752:	45a1                	li	a1,8
   13754:	f38c                	sd	a1,32(a5)
   13756:	739c                	ld	a5,32(a5)
   13758:	23018513          	addi	a0,gp,560 # 18a30 <builtin_tls>
   1375c:	0df78593          	addi	a1,a5,223
   13760:	95b6                	add	a1,a1,a3
   13762:	95ba                	add	a1,a1,a4
   13764:	99e1                	andi	a1,a1,-8
   13766:	f21c                	sd	a5,32(a2)
   13768:	ee0c                	sd	a1,24(a2)
   1376a:	15000793          	li	a5,336
   1376e:	00b7fc63          	bgeu	a5,a1,13786 <__init_tls+0xbe>
   13772:	0de00893          	li	a7,222
   13776:	4501                	li	a0,0
   13778:	460d                	li	a2,3
   1377a:	02200693          	li	a3,34
   1377e:	577d                	li	a4,-1
   13780:	4781                	li	a5,0
   13782:	00000073          	ecall
   13786:	eb1ff0ef          	jal	ra,13636 <__copy_tls>
   1378a:	e59ff0ef          	jal	ra,135e2 <__init_tp>
   1378e:	04055b63          	bgez	a0,137e4 <__init_tls+0x11c>
   13792:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   13796:	9002                	ebreak
   13798:	4390                	lw	a2,0(a5)
   1379a:	01f61963          	bne	a2,t6,137ac <__init_tls+0xe4>
   1379e:	6b98                	ld	a4,16(a5)
   137a0:	40ee8733          	sub	a4,t4,a4
   137a4:	7110                	ld	a2,32(a0)
   137a6:	187d                	addi	a6,a6,-1
   137a8:	97b2                	add	a5,a5,a2
   137aa:	bf99                	j	13700 <__init_tls+0x38>
   137ac:	02560463          	beq	a2,t0,137d4 <__init_tls+0x10c>
   137b0:	02760863          	beq	a2,t2,137e0 <__init_tls+0x118>
   137b4:	ff1618e3          	bne	a2,a7,137a4 <__init_tls+0xdc>
   137b8:	7790                	ld	a2,40(a5)
   137ba:	02059413          	slli	s0,a1,0x20
   137be:	9001                	srli	s0,s0,0x20
   137c0:	fec472e3          	bgeu	s0,a2,137a4 <__init_tls+0xdc>
   137c4:	00c0f463          	bgeu	ra,a2,137cc <__init_tls+0x104>
   137c8:	00800637          	lui	a2,0x800
   137cc:	0006059b          	sext.w	a1,a2
   137d0:	4e05                	li	t3,1
   137d2:	bfc9                	j	137a4 <__init_tls+0xdc>
   137d4:	fc0f08e3          	beqz	t5,137a4 <__init_tls+0xdc>
   137d8:	6b98                	ld	a4,16(a5)
   137da:	40ef0733          	sub	a4,t5,a4
   137de:	b7d9                	j	137a4 <__init_tls+0xdc>
   137e0:	86be                	mv	a3,a5
   137e2:	b7c9                	j	137a4 <__init_tls+0xdc>
   137e4:	60a2                	ld	ra,8(sp)
   137e6:	6402                	ld	s0,0(sp)
   137e8:	0141                	addi	sp,sp,16
   137ea:	8082                	ret

00000000000137ec <__errno_location>:
   137ec:	8512                	mv	a0,tp
   137ee:	f5c50513          	addi	a0,a0,-164
   137f2:	8082                	ret

00000000000137f4 <__strerror_l>:
   137f4:	08300793          	li	a5,131
   137f8:	00a7f363          	bgeu	a5,a0,137fe <__strerror_l+0xa>
   137fc:	4501                	li	a0,0
   137fe:	0506                	slli	a0,a0,0x1
   13800:	00003797          	auipc	a5,0x3
   13804:	a5078793          	addi	a5,a5,-1456 # 16250 <errmsgidx>
   13808:	97aa                	add	a5,a5,a0
   1380a:	0007d783          	lhu	a5,0(a5)
   1380e:	758c                	ld	a1,40(a1)
   13810:	00003517          	auipc	a0,0x3
   13814:	b4850513          	addi	a0,a0,-1208 # 16358 <errmsgstr>
   13818:	953e                	add	a0,a0,a5
   1381a:	a089                	j	1385c <__lctrans>

000000000001381c <strerror>:
   1381c:	8792                	mv	a5,tp
   1381e:	fd07b583          	ld	a1,-48(a5)
   13822:	bfc9                	j	137f4 <__strerror_l>

0000000000013824 <_Exit>:
   13824:	87aa                	mv	a5,a0
   13826:	05e00893          	li	a7,94
   1382a:	00000073          	ecall
   1382e:	05d00893          	li	a7,93
   13832:	853e                	mv	a0,a5
   13834:	bfdd                	j	1382a <_Exit+0x6>

0000000000013836 <__syscall_ret>:
   13836:	1141                	addi	sp,sp,-16
   13838:	e022                	sd	s0,0(sp)
   1383a:	e406                	sd	ra,8(sp)
   1383c:	77fd                	lui	a5,0xfffff
   1383e:	842a                	mv	s0,a0
   13840:	00a7e663          	bltu	a5,a0,1384c <__syscall_ret+0x16>
   13844:	60a2                	ld	ra,8(sp)
   13846:	6402                	ld	s0,0(sp)
   13848:	0141                	addi	sp,sp,16
   1384a:	8082                	ret
   1384c:	fa1ff0ef          	jal	ra,137ec <__errno_location>
   13850:	4080043b          	negw	s0,s0
   13854:	c100                	sw	s0,0(a0)
   13856:	557d                	li	a0,-1
   13858:	b7f5                	j	13844 <__syscall_ret+0xe>

000000000001385a <__lctrans_impl>:
   1385a:	8082                	ret

000000000001385c <__lctrans>:
   1385c:	bffd                	j	1385a <__lctrans_impl>

000000000001385e <__lctrans_cur>:
   1385e:	8792                	mv	a5,tp
   13860:	fd07b783          	ld	a5,-48(a5) # ffffffffffffefd0 <__BSS_END__+0xfffffffffffe6408>
   13864:	778c                	ld	a1,40(a5)
   13866:	bfd5                	j	1385a <__lctrans_impl>

0000000000013868 <__fpclassifyl>:
   13868:	6721                	lui	a4,0x8
   1386a:	0305d693          	srli	a3,a1,0x30
   1386e:	177d                	addi	a4,a4,-1
   13870:	05c2                	slli	a1,a1,0x10
   13872:	8ef9                	and	a3,a3,a4
   13874:	87aa                	mv	a5,a0
   13876:	81c1                	srli	a1,a1,0x10
   13878:	e691                	bnez	a3,13884 <__fpclassifyl+0x1c>
   1387a:	8dc9                	or	a1,a1,a0
   1387c:	00b03533          	snez	a0,a1
   13880:	0509                	addi	a0,a0,2
   13882:	8082                	ret
   13884:	4511                	li	a0,4
   13886:	00e69563          	bne	a3,a4,13890 <__fpclassifyl+0x28>
   1388a:	8ddd                	or	a1,a1,a5
   1388c:	0015b513          	seqz	a0,a1
   13890:	8082                	ret

0000000000013892 <__signbitl>:
   13892:	03f5d513          	srli	a0,a1,0x3f
   13896:	8082                	ret

0000000000013898 <frexpl>:
   13898:	6721                	lui	a4,0x8
   1389a:	1101                	addi	sp,sp,-32
   1389c:	0305d793          	srli	a5,a1,0x30
   138a0:	177d                	addi	a4,a4,-1
   138a2:	e822                	sd	s0,16(sp)
   138a4:	e426                	sd	s1,8(sp)
   138a6:	e04a                	sd	s2,0(sp)
   138a8:	ec06                	sd	ra,24(sp)
   138aa:	8932                	mv	s2,a2
   138ac:	00e7f633          	and	a2,a5,a4
   138b0:	84aa                	mv	s1,a0
   138b2:	842e                	mv	s0,a1
   138b4:	e629                	bnez	a2,138fe <frexpl+0x66>
   138b6:	4681                	li	a3,0
   138b8:	7ff000ef          	jal	ra,148b6 <__eqtf2>
   138bc:	cd15                	beqz	a0,138f8 <frexpl+0x60>
   138be:	00003797          	auipc	a5,0x3
   138c2:	1c278793          	addi	a5,a5,450 # 16a80 <errmsgstr+0x728>
   138c6:	6390                	ld	a2,0(a5)
   138c8:	6794                	ld	a3,8(a5)
   138ca:	8526                	mv	a0,s1
   138cc:	85a2                	mv	a1,s0
   138ce:	076010ef          	jal	ra,14944 <__multf3>
   138d2:	864a                	mv	a2,s2
   138d4:	fc5ff0ef          	jal	ra,13898 <frexpl>
   138d8:	00092783          	lw	a5,0(s2)
   138dc:	84aa                	mv	s1,a0
   138de:	842e                	mv	s0,a1
   138e0:	f887879b          	addiw	a5,a5,-120
   138e4:	00f92023          	sw	a5,0(s2)
   138e8:	60e2                	ld	ra,24(sp)
   138ea:	85a2                	mv	a1,s0
   138ec:	6442                	ld	s0,16(sp)
   138ee:	6902                	ld	s2,0(sp)
   138f0:	8526                	mv	a0,s1
   138f2:	64a2                	ld	s1,8(sp)
   138f4:	6105                	addi	sp,sp,32
   138f6:	8082                	ret
   138f8:	00092023          	sw	zero,0(s2)
   138fc:	b7f5                	j	138e8 <frexpl+0x50>
   138fe:	0006069b          	sext.w	a3,a2
   13902:	fee603e3          	beq	a2,a4,138e8 <frexpl+0x50>
   13906:	7771                	lui	a4,0xffffc
   13908:	2709                	addiw	a4,a4,2
   1390a:	9f35                	addw	a4,a4,a3
   1390c:	00e92023          	sw	a4,0(s2)
   13910:	7761                	lui	a4,0xffff8
   13912:	8ff9                	and	a5,a5,a4
   13914:	6711                	lui	a4,0x4
   13916:	1779                	addi	a4,a4,-2
   13918:	8fd9                	or	a5,a5,a4
   1391a:	01059413          	slli	s0,a1,0x10
   1391e:	17c2                	slli	a5,a5,0x30
   13920:	8041                	srli	s0,s0,0x10
   13922:	8c5d                	or	s0,s0,a5
   13924:	b7d1                	j	138e8 <frexpl+0x50>

0000000000013926 <wctomb>:
   13926:	c911                	beqz	a0,1393a <wctomb+0x14>
   13928:	1141                	addi	sp,sp,-16
   1392a:	4601                	li	a2,0
   1392c:	e406                	sd	ra,8(sp)
   1392e:	334000ef          	jal	ra,13c62 <wcrtomb>
   13932:	60a2                	ld	ra,8(sp)
   13934:	2501                	sext.w	a0,a0
   13936:	0141                	addi	sp,sp,16
   13938:	8082                	ret
   1393a:	4501                	li	a0,0
   1393c:	8082                	ret

000000000001393e <__lockfile>:
   1393e:	08c52783          	lw	a5,140(a0)
   13942:	2781                	sext.w	a5,a5
   13944:	8712                	mv	a4,tp
   13946:	c00006b7          	lui	a3,0xc0000
   1394a:	f5872703          	lw	a4,-168(a4) # 3f58 <exit-0xc1c8>
   1394e:	16fd                	addi	a3,a3,-1
   13950:	8ff5                	and	a5,a5,a3
   13952:	08e78263          	beq	a5,a4,139d6 <__lockfile+0x98>
   13956:	08c50793          	addi	a5,a0,140
   1395a:	4601                	li	a2,0
   1395c:	1607a6af          	lr.w.aqrl	a3,(a5)
   13960:	00c69563          	bne	a3,a2,1396a <__lockfile+0x2c>
   13964:	1ee7a5af          	sc.w.aqrl	a1,a4,(a5)
   13968:	f9f5                	bnez	a1,1395c <__lockfile+0x1e>
   1396a:	2681                	sext.w	a3,a3
   1396c:	c295                	beqz	a3,13990 <__lockfile+0x52>
   1396e:	40000837          	lui	a6,0x40000
   13972:	01076733          	or	a4,a4,a6
   13976:	4301                	li	t1,0
   13978:	2701                	sext.w	a4,a4
   1397a:	fda00e13          	li	t3,-38
   1397e:	1607a6af          	lr.w.aqrl	a3,(a5)
   13982:	00669563          	bne	a3,t1,1398c <__lockfile+0x4e>
   13986:	1ee7a62f          	sc.w.aqrl	a2,a4,(a5)
   1398a:	fa75                	bnez	a2,1397e <__lockfile+0x40>
   1398c:	2681                	sext.w	a3,a3
   1398e:	e299                	bnez	a3,13994 <__lockfile+0x56>
   13990:	4505                	li	a0,1
   13992:	8082                	ret
   13994:	0106f5b3          	and	a1,a3,a6
   13998:	0106e633          	or	a2,a3,a6
   1399c:	2581                	sext.w	a1,a1
   1399e:	2601                	sext.w	a2,a2
   139a0:	c185                	beqz	a1,139c0 <__lockfile+0x82>
   139a2:	06200893          	li	a7,98
   139a6:	853e                	mv	a0,a5
   139a8:	08000593          	li	a1,128
   139ac:	4681                	li	a3,0
   139ae:	00000073          	ecall
   139b2:	fdc516e3          	bne	a0,t3,1397e <__lockfile+0x40>
   139b6:	853e                	mv	a0,a5
   139b8:	4581                	li	a1,0
   139ba:	00000073          	ecall
   139be:	b7c1                	j	1397e <__lockfile+0x40>
   139c0:	1607a5af          	lr.w.aqrl	a1,(a5)
   139c4:	00d59563          	bne	a1,a3,139ce <__lockfile+0x90>
   139c8:	1ec7a52f          	sc.w.aqrl	a0,a2,(a5)
   139cc:	f975                	bnez	a0,139c0 <__lockfile+0x82>
   139ce:	2581                	sext.w	a1,a1
   139d0:	fad597e3          	bne	a1,a3,1397e <__lockfile+0x40>
   139d4:	b7f9                	j	139a2 <__lockfile+0x64>
   139d6:	4501                	li	a0,0
   139d8:	8082                	ret

00000000000139da <__unlockfile>:
   139da:	08c50713          	addi	a4,a0,140
   139de:	4601                	li	a2,0
   139e0:	08c52783          	lw	a5,140(a0)
   139e4:	2781                	sext.w	a5,a5
   139e6:	160726af          	lr.w.aqrl	a3,(a4)
   139ea:	00f69563          	bne	a3,a5,139f4 <__unlockfile+0x1a>
   139ee:	1ec725af          	sc.w.aqrl	a1,a2,(a4)
   139f2:	f9f5                	bnez	a1,139e6 <__unlockfile+0xc>
   139f4:	2681                	sext.w	a3,a3
   139f6:	fed795e3          	bne	a5,a3,139e0 <__unlockfile+0x6>
   139fa:	83f9                	srli	a5,a5,0x1e
   139fc:	8b85                	andi	a5,a5,1
   139fe:	c38d                	beqz	a5,13a20 <__unlockfile+0x46>
   13a00:	06200893          	li	a7,98
   13a04:	853a                	mv	a0,a4
   13a06:	08100593          	li	a1,129
   13a0a:	4605                	li	a2,1
   13a0c:	00000073          	ecall
   13a10:	fda00793          	li	a5,-38
   13a14:	00f51663          	bne	a0,a5,13a20 <__unlockfile+0x46>
   13a18:	853a                	mv	a0,a4
   13a1a:	4585                	li	a1,1
   13a1c:	00000073          	ecall
   13a20:	8082                	ret

0000000000013a22 <__aio_close>:
   13a22:	8082                	ret

0000000000013a24 <__stdio_close>:
   13a24:	5d28                	lw	a0,120(a0)
   13a26:	1141                	addi	sp,sp,-16
   13a28:	e406                	sd	ra,8(sp)
   13a2a:	ff9ff0ef          	jal	ra,13a22 <__aio_close>
   13a2e:	03900893          	li	a7,57
   13a32:	00000073          	ecall
   13a36:	e01ff0ef          	jal	ra,13836 <__syscall_ret>
   13a3a:	60a2                	ld	ra,8(sp)
   13a3c:	2501                	sext.w	a0,a0
   13a3e:	0141                	addi	sp,sp,16
   13a40:	8082                	ret

0000000000013a42 <__stdio_seek>:
   13a42:	5d28                	lw	a0,120(a0)
   13a44:	ac11                	j	13c58 <__lseek>

0000000000013a46 <__stdout_write>:
   13a46:	1101                	addi	sp,sp,-32
   13a48:	ec06                	sd	ra,24(sp)
   13a4a:	86b2                	mv	a3,a2
   13a4c:	00000617          	auipc	a2,0x0
   13a50:	38a60613          	addi	a2,a2,906 # 13dd6 <__stdio_write>
   13a54:	e530                	sd	a2,72(a0)
   13a56:	4110                	lw	a2,0(a0)
   13a58:	87aa                	mv	a5,a0
   13a5a:	872e                	mv	a4,a1
   13a5c:	04067613          	andi	a2,a2,64
   13a60:	ee09                	bnez	a2,13a7a <__stdout_write+0x34>
   13a62:	6595                	lui	a1,0x5
   13a64:	5d28                	lw	a0,120(a0)
   13a66:	48f5                	li	a7,29
   13a68:	41358593          	addi	a1,a1,1043 # 5413 <exit-0xad0d>
   13a6c:	0030                	addi	a2,sp,8
   13a6e:	00000073          	ecall
   13a72:	c501                	beqz	a0,13a7a <__stdout_write+0x34>
   13a74:	567d                	li	a2,-1
   13a76:	08c7a823          	sw	a2,144(a5)
   13a7a:	8636                	mv	a2,a3
   13a7c:	85ba                	mv	a1,a4
   13a7e:	853e                	mv	a0,a5
   13a80:	356000ef          	jal	ra,13dd6 <__stdio_write>
   13a84:	60e2                	ld	ra,24(sp)
   13a86:	6105                	addi	sp,sp,32
   13a88:	8082                	ret

0000000000013a8a <__towrite>:
   13a8a:	08852783          	lw	a5,136(a0)
   13a8e:	fff7871b          	addiw	a4,a5,-1
   13a92:	8fd9                	or	a5,a5,a4
   13a94:	08f52423          	sw	a5,136(a0)
   13a98:	411c                	lw	a5,0(a0)
   13a9a:	0087f713          	andi	a4,a5,8
   13a9e:	c711                	beqz	a4,13aaa <__towrite+0x20>
   13aa0:	0207e793          	ori	a5,a5,32
   13aa4:	c11c                	sw	a5,0(a0)
   13aa6:	557d                	li	a0,-1
   13aa8:	8082                	ret
   13aaa:	6d3c                	ld	a5,88(a0)
   13aac:	7138                	ld	a4,96(a0)
   13aae:	00053823          	sd	zero,16(a0)
   13ab2:	fd1c                	sd	a5,56(a0)
   13ab4:	f51c                	sd	a5,40(a0)
   13ab6:	97ba                	add	a5,a5,a4
   13ab8:	00053423          	sd	zero,8(a0)
   13abc:	f11c                	sd	a5,32(a0)
   13abe:	4501                	li	a0,0
   13ac0:	8082                	ret

0000000000013ac2 <__towrite_needs_stdio_exit>:
   13ac2:	a4c5                	j	13da2 <__stdio_exit_needed>

0000000000013ac4 <__fwritex>:
   13ac4:	721c                	ld	a5,32(a2)
   13ac6:	7179                	addi	sp,sp,-48
   13ac8:	f022                	sd	s0,32(sp)
   13aca:	e84a                	sd	s2,16(sp)
   13acc:	e44e                	sd	s3,8(sp)
   13ace:	f406                	sd	ra,40(sp)
   13ad0:	ec26                	sd	s1,24(sp)
   13ad2:	89aa                	mv	s3,a0
   13ad4:	892e                	mv	s2,a1
   13ad6:	8432                	mv	s0,a2
   13ad8:	c38d                	beqz	a5,13afa <__fwritex+0x36>
   13ada:	701c                	ld	a5,32(s0)
   13adc:	7418                	ld	a4,40(s0)
   13ade:	8f99                	sub	a5,a5,a4
   13ae0:	0327f363          	bgeu	a5,s2,13b06 <__fwritex+0x42>
   13ae4:	643c                	ld	a5,72(s0)
   13ae6:	8522                	mv	a0,s0
   13ae8:	7402                	ld	s0,32(sp)
   13aea:	70a2                	ld	ra,40(sp)
   13aec:	64e2                	ld	s1,24(sp)
   13aee:	864a                	mv	a2,s2
   13af0:	85ce                	mv	a1,s3
   13af2:	6942                	ld	s2,16(sp)
   13af4:	69a2                	ld	s3,8(sp)
   13af6:	6145                	addi	sp,sp,48
   13af8:	8782                	jr	a5
   13afa:	8532                	mv	a0,a2
   13afc:	f8fff0ef          	jal	ra,13a8a <__towrite>
   13b00:	dd69                	beqz	a0,13ada <__fwritex+0x16>
   13b02:	4501                	li	a0,0
   13b04:	a005                	j	13b24 <__fwritex+0x60>
   13b06:	09042783          	lw	a5,144(s0)
   13b0a:	84ca                	mv	s1,s2
   13b0c:	4729                	li	a4,10
   13b0e:	0207d363          	bgez	a5,13b34 <__fwritex+0x70>
   13b12:	7408                	ld	a0,40(s0)
   13b14:	8626                	mv	a2,s1
   13b16:	85ce                	mv	a1,s3
   13b18:	c58ff0ef          	jal	ra,12f70 <memcpy>
   13b1c:	741c                	ld	a5,40(s0)
   13b1e:	854a                	mv	a0,s2
   13b20:	97a6                	add	a5,a5,s1
   13b22:	f41c                	sd	a5,40(s0)
   13b24:	70a2                	ld	ra,40(sp)
   13b26:	7402                	ld	s0,32(sp)
   13b28:	64e2                	ld	s1,24(sp)
   13b2a:	6942                	ld	s2,16(sp)
   13b2c:	69a2                	ld	s3,8(sp)
   13b2e:	6145                	addi	sp,sp,48
   13b30:	8082                	ret
   13b32:	84be                	mv	s1,a5
   13b34:	c485                	beqz	s1,13b5c <__fwritex+0x98>
   13b36:	fff48793          	addi	a5,s1,-1
   13b3a:	00f986b3          	add	a3,s3,a5
   13b3e:	0006c683          	lbu	a3,0(a3) # ffffffffc0000000 <__BSS_END__+0xffffffffbffe7438>
   13b42:	fee698e3          	bne	a3,a4,13b32 <__fwritex+0x6e>
   13b46:	643c                	ld	a5,72(s0)
   13b48:	8626                	mv	a2,s1
   13b4a:	85ce                	mv	a1,s3
   13b4c:	8522                	mv	a0,s0
   13b4e:	9782                	jalr	a5
   13b50:	fc956ae3          	bltu	a0,s1,13b24 <__fwritex+0x60>
   13b54:	99a6                	add	s3,s3,s1
   13b56:	409904b3          	sub	s1,s2,s1
   13b5a:	bf65                	j	13b12 <__fwritex+0x4e>
   13b5c:	84ca                	mv	s1,s2
   13b5e:	bf55                	j	13b12 <__fwritex+0x4e>

0000000000013b60 <fwrite>:
   13b60:	7139                	addi	sp,sp,-64
   13b62:	f822                	sd	s0,48(sp)
   13b64:	f426                	sd	s1,40(sp)
   13b66:	f04a                	sd	s2,32(sp)
   13b68:	ec4e                	sd	s3,24(sp)
   13b6a:	e456                	sd	s5,8(sp)
   13b6c:	fc06                	sd	ra,56(sp)
   13b6e:	e852                	sd	s4,16(sp)
   13b70:	02c58ab3          	mul	s5,a1,a2
   13b74:	89aa                	mv	s3,a0
   13b76:	892e                	mv	s2,a1
   13b78:	84b6                	mv	s1,a3
   13b7a:	4401                	li	s0,0
   13b7c:	c191                	beqz	a1,13b80 <fwrite+0x20>
   13b7e:	8432                	mv	s0,a2
   13b80:	08c4a783          	lw	a5,140(s1)
   13b84:	4a01                	li	s4,0
   13b86:	0007c663          	bltz	a5,13b92 <fwrite+0x32>
   13b8a:	8526                	mv	a0,s1
   13b8c:	db3ff0ef          	jal	ra,1393e <__lockfile>
   13b90:	8a2a                	mv	s4,a0
   13b92:	854e                	mv	a0,s3
   13b94:	8626                	mv	a2,s1
   13b96:	85d6                	mv	a1,s5
   13b98:	f2dff0ef          	jal	ra,13ac4 <__fwritex>
   13b9c:	89aa                	mv	s3,a0
   13b9e:	000a0563          	beqz	s4,13ba8 <fwrite+0x48>
   13ba2:	8526                	mv	a0,s1
   13ba4:	e37ff0ef          	jal	ra,139da <__unlockfile>
   13ba8:	013a8463          	beq	s5,s3,13bb0 <fwrite+0x50>
   13bac:	0329d433          	divu	s0,s3,s2
   13bb0:	70e2                	ld	ra,56(sp)
   13bb2:	8522                	mv	a0,s0
   13bb4:	7442                	ld	s0,48(sp)
   13bb6:	74a2                	ld	s1,40(sp)
   13bb8:	7902                	ld	s2,32(sp)
   13bba:	69e2                	ld	s3,24(sp)
   13bbc:	6a42                	ld	s4,16(sp)
   13bbe:	6aa2                	ld	s5,8(sp)
   13bc0:	6121                	addi	sp,sp,64
   13bc2:	8082                	ret

0000000000013bc4 <memchr>:
   13bc4:	00757713          	andi	a4,a0,7
   13bc8:	87aa                	mv	a5,a0
   13bca:	0ff5f593          	zext.b	a1,a1
   13bce:	cb19                	beqz	a4,13be4 <memchr+0x20>
   13bd0:	ce25                	beqz	a2,13c48 <memchr+0x84>
   13bd2:	0007c703          	lbu	a4,0(a5)
   13bd6:	04b70e63          	beq	a4,a1,13c32 <memchr+0x6e>
   13bda:	0785                	addi	a5,a5,1
   13bdc:	0077f713          	andi	a4,a5,7
   13be0:	167d                	addi	a2,a2,-1
   13be2:	f77d                	bnez	a4,13bd0 <memchr+0xc>
   13be4:	4501                	li	a0,0
   13be6:	c235                	beqz	a2,13c4a <memchr+0x86>
   13be8:	0007c703          	lbu	a4,0(a5)
   13bec:	04b70363          	beq	a4,a1,13c32 <memchr+0x6e>
   13bf0:	00003517          	auipc	a0,0x3
   13bf4:	ea053503          	ld	a0,-352(a0) # 16a90 <errmsgstr+0x738>
   13bf8:	471d                	li	a4,7
   13bfa:	02a58533          	mul	a0,a1,a0
   13bfe:	02c77a63          	bgeu	a4,a2,13c32 <memchr+0x6e>
   13c02:	00003897          	auipc	a7,0x3
   13c06:	e968b883          	ld	a7,-362(a7) # 16a98 <errmsgstr+0x740>
   13c0a:	00003817          	auipc	a6,0x3
   13c0e:	e9683803          	ld	a6,-362(a6) # 16aa0 <errmsgstr+0x748>
   13c12:	431d                	li	t1,7
   13c14:	a029                	j	13c1e <memchr+0x5a>
   13c16:	1661                	addi	a2,a2,-8
   13c18:	07a1                	addi	a5,a5,8
   13c1a:	02c37963          	bgeu	t1,a2,13c4c <memchr+0x88>
   13c1e:	6398                	ld	a4,0(a5)
   13c20:	8f29                	xor	a4,a4,a0
   13c22:	011706b3          	add	a3,a4,a7
   13c26:	fff74713          	not	a4,a4
   13c2a:	8f75                	and	a4,a4,a3
   13c2c:	01077733          	and	a4,a4,a6
   13c30:	d37d                	beqz	a4,13c16 <memchr+0x52>
   13c32:	853e                	mv	a0,a5
   13c34:	97b2                	add	a5,a5,a2
   13c36:	a021                	j	13c3e <memchr+0x7a>
   13c38:	0505                	addi	a0,a0,1
   13c3a:	00f50763          	beq	a0,a5,13c48 <memchr+0x84>
   13c3e:	00054703          	lbu	a4,0(a0)
   13c42:	feb71be3          	bne	a4,a1,13c38 <memchr+0x74>
   13c46:	8082                	ret
   13c48:	4501                	li	a0,0
   13c4a:	8082                	ret
   13c4c:	4501                	li	a0,0
   13c4e:	f275                	bnez	a2,13c32 <memchr+0x6e>
   13c50:	8082                	ret

0000000000013c52 <__set_thread_area>:
   13c52:	822a                	mv	tp,a0
   13c54:	4501                	li	a0,0
   13c56:	8082                	ret

0000000000013c58 <__lseek>:
   13c58:	03e00893          	li	a7,62
   13c5c:	00000073          	ecall
   13c60:	bed9                	j	13836 <__syscall_ret>

0000000000013c62 <wcrtomb>:
   13c62:	c909                	beqz	a0,13c74 <wcrtomb+0x12>
   13c64:	07f00693          	li	a3,127
   13c68:	0005879b          	sext.w	a5,a1
   13c6c:	00b6ec63          	bltu	a3,a1,13c84 <wcrtomb+0x22>
   13c70:	00b50023          	sb	a1,0(a0)
   13c74:	4505                	li	a0,1
   13c76:	8082                	ret
   13c78:	00b50023          	sb	a1,0(a0)
   13c7c:	4505                	li	a0,1
   13c7e:	60a2                	ld	ra,8(sp)
   13c80:	0141                	addi	sp,sp,16
   13c82:	8082                	ret
   13c84:	1141                	addi	sp,sp,-16
   13c86:	e406                	sd	ra,8(sp)
   13c88:	8712                	mv	a4,tp
   13c8a:	fd073703          	ld	a4,-48(a4)
   13c8e:	6318                	ld	a4,0(a4)
   13c90:	ef11                	bnez	a4,13cac <wcrtomb+0x4a>
   13c92:	7749                	lui	a4,0xffff2
   13c94:	0807071b          	addiw	a4,a4,128
   13c98:	9fb9                	addw	a5,a5,a4
   13c9a:	fcf6ffe3          	bgeu	a3,a5,13c78 <wcrtomb+0x16>
   13c9e:	b4fff0ef          	jal	ra,137ec <__errno_location>
   13ca2:	05400793          	li	a5,84
   13ca6:	c11c                	sw	a5,0(a0)
   13ca8:	557d                	li	a0,-1
   13caa:	bfd1                	j	13c7e <wcrtomb+0x1c>
   13cac:	7ff00713          	li	a4,2047
   13cb0:	02f76063          	bltu	a4,a5,13cd0 <wcrtomb+0x6e>
   13cb4:	4065d79b          	sraiw	a5,a1,0x6
   13cb8:	03f5f593          	andi	a1,a1,63
   13cbc:	fc07e793          	ori	a5,a5,-64
   13cc0:	f805e593          	ori	a1,a1,-128
   13cc4:	00f50023          	sb	a5,0(a0)
   13cc8:	00b500a3          	sb	a1,1(a0)
   13ccc:	4509                	li	a0,2
   13cce:	bf45                	j	13c7e <wcrtomb+0x1c>
   13cd0:	6735                	lui	a4,0xd
   13cd2:	7ff70713          	addi	a4,a4,2047 # d7ff <exit-0x2921>
   13cd6:	00f77763          	bgeu	a4,a5,13ce4 <wcrtomb+0x82>
   13cda:	7749                	lui	a4,0xffff2
   13cdc:	9f3d                	addw	a4,a4,a5
   13cde:	6689                	lui	a3,0x2
   13ce0:	02d77863          	bgeu	a4,a3,13d10 <wcrtomb+0xae>
   13ce4:	40c5d79b          	sraiw	a5,a1,0xc
   13ce8:	fe07e793          	ori	a5,a5,-32
   13cec:	00f50023          	sb	a5,0(a0)
   13cf0:	4065d79b          	sraiw	a5,a1,0x6
   13cf4:	03f7f793          	andi	a5,a5,63
   13cf8:	03f5f593          	andi	a1,a1,63
   13cfc:	f807e793          	ori	a5,a5,-128
   13d00:	f805e593          	ori	a1,a1,-128
   13d04:	00f500a3          	sb	a5,1(a0)
   13d08:	00b50123          	sb	a1,2(a0)
   13d0c:	450d                	li	a0,3
   13d0e:	bf85                	j	13c7e <wcrtomb+0x1c>
   13d10:	7741                	lui	a4,0xffff0
   13d12:	9fb9                	addw	a5,a5,a4
   13d14:	00100737          	lui	a4,0x100
   13d18:	f8e7f3e3          	bgeu	a5,a4,13c9e <wcrtomb+0x3c>
   13d1c:	4125d79b          	sraiw	a5,a1,0x12
   13d20:	ff07e793          	ori	a5,a5,-16
   13d24:	00f50023          	sb	a5,0(a0)
   13d28:	40c5d79b          	sraiw	a5,a1,0xc
   13d2c:	03f7f793          	andi	a5,a5,63
   13d30:	f807e793          	ori	a5,a5,-128
   13d34:	00f500a3          	sb	a5,1(a0)
   13d38:	4065d79b          	sraiw	a5,a1,0x6
   13d3c:	03f7f793          	andi	a5,a5,63
   13d40:	03f5f593          	andi	a1,a1,63
   13d44:	f807e793          	ori	a5,a5,-128
   13d48:	f805e593          	ori	a1,a1,-128
   13d4c:	00f50123          	sb	a5,2(a0)
   13d50:	00b501a3          	sb	a1,3(a0)
   13d54:	4511                	li	a0,4
   13d56:	b725                	j	13c7e <wcrtomb+0x1c>

0000000000013d58 <close_file>:
   13d58:	c521                	beqz	a0,13da0 <close_file+0x48>
   13d5a:	08c52783          	lw	a5,140(a0)
   13d5e:	1141                	addi	sp,sp,-16
   13d60:	e022                	sd	s0,0(sp)
   13d62:	e406                	sd	ra,8(sp)
   13d64:	842a                	mv	s0,a0
   13d66:	0007c463          	bltz	a5,13d6e <close_file+0x16>
   13d6a:	bd5ff0ef          	jal	ra,1393e <__lockfile>
   13d6e:	7418                	ld	a4,40(s0)
   13d70:	7c1c                	ld	a5,56(s0)
   13d72:	00f70763          	beq	a4,a5,13d80 <close_file+0x28>
   13d76:	643c                	ld	a5,72(s0)
   13d78:	4601                	li	a2,0
   13d7a:	4581                	li	a1,0
   13d7c:	8522                	mv	a0,s0
   13d7e:	9782                	jalr	a5
   13d80:	640c                	ld	a1,8(s0)
   13d82:	681c                	ld	a5,16(s0)
   13d84:	00f58a63          	beq	a1,a5,13d98 <close_file+0x40>
   13d88:	6838                	ld	a4,80(s0)
   13d8a:	8522                	mv	a0,s0
   13d8c:	6402                	ld	s0,0(sp)
   13d8e:	60a2                	ld	ra,8(sp)
   13d90:	4605                	li	a2,1
   13d92:	8d9d                	sub	a1,a1,a5
   13d94:	0141                	addi	sp,sp,16
   13d96:	8702                	jr	a4
   13d98:	60a2                	ld	ra,8(sp)
   13d9a:	6402                	ld	s0,0(sp)
   13d9c:	0141                	addi	sp,sp,16
   13d9e:	8082                	ret
   13da0:	8082                	ret

0000000000013da2 <__stdio_exit_needed>:
   13da2:	1141                	addi	sp,sp,-16
   13da4:	e022                	sd	s0,0(sp)
   13da6:	e406                	sd	ra,8(sp)
   13da8:	0d4000ef          	jal	ra,13e7c <__ofl_lock>
   13dac:	6100                	ld	s0,0(a0)
   13dae:	ec19                	bnez	s0,13dcc <__stdio_exit_needed+0x2a>
   13db0:	3b01b503          	ld	a0,944(gp) # 18bb0 <__stderr_used>
   13db4:	fa5ff0ef          	jal	ra,13d58 <close_file>
   13db8:	8e81b503          	ld	a0,-1816(gp) # 180e8 <__stdout_used>
   13dbc:	f9dff0ef          	jal	ra,13d58 <close_file>
   13dc0:	6402                	ld	s0,0(sp)
   13dc2:	60a2                	ld	ra,8(sp)
   13dc4:	3b01b503          	ld	a0,944(gp) # 18bb0 <__stderr_used>
   13dc8:	0141                	addi	sp,sp,16
   13dca:	b779                	j	13d58 <close_file>
   13dcc:	8522                	mv	a0,s0
   13dce:	f8bff0ef          	jal	ra,13d58 <close_file>
   13dd2:	7820                	ld	s0,112(s0)
   13dd4:	bfe9                	j	13dae <__stdio_exit_needed+0xc>

0000000000013dd6 <__stdio_write>:
   13dd6:	715d                	addi	sp,sp,-80
   13dd8:	7d1c                	ld	a5,56(a0)
   13dda:	f44e                	sd	s3,40(sp)
   13ddc:	02853983          	ld	s3,40(a0)
   13de0:	e0a2                	sd	s0,64(sp)
   13de2:	fc26                	sd	s1,56(sp)
   13de4:	40f989b3          	sub	s3,s3,a5
   13de8:	f84a                	sd	s2,48(sp)
   13dea:	f052                	sd	s4,32(sp)
   13dec:	e44e                	sd	s3,8(sp)
   13dee:	e486                	sd	ra,72(sp)
   13df0:	842a                	mv	s0,a0
   13df2:	8932                	mv	s2,a2
   13df4:	e03e                	sd	a5,0(sp)
   13df6:	e82e                	sd	a1,16(sp)
   13df8:	ec32                	sd	a2,24(sp)
   13dfa:	99b2                	add	s3,s3,a2
   13dfc:	4a09                	li	s4,2
   13dfe:	848a                	mv	s1,sp
   13e00:	5c28                	lw	a0,120(s0)
   13e02:	04200893          	li	a7,66
   13e06:	85a6                	mv	a1,s1
   13e08:	8652                	mv	a2,s4
   13e0a:	00000073          	ecall
   13e0e:	a29ff0ef          	jal	ra,13836 <__syscall_ret>
   13e12:	02a99163          	bne	s3,a0,13e34 <__stdio_write+0x5e>
   13e16:	6c3c                	ld	a5,88(s0)
   13e18:	7038                	ld	a4,96(s0)
   13e1a:	fc1c                	sd	a5,56(s0)
   13e1c:	973e                	add	a4,a4,a5
   13e1e:	f018                	sd	a4,32(s0)
   13e20:	f41c                	sd	a5,40(s0)
   13e22:	60a6                	ld	ra,72(sp)
   13e24:	6406                	ld	s0,64(sp)
   13e26:	74e2                	ld	s1,56(sp)
   13e28:	79a2                	ld	s3,40(sp)
   13e2a:	7a02                	ld	s4,32(sp)
   13e2c:	854a                	mv	a0,s2
   13e2e:	7942                	ld	s2,48(sp)
   13e30:	6161                	addi	sp,sp,80
   13e32:	8082                	ret
   13e34:	02055363          	bgez	a0,13e5a <__stdio_write+0x84>
   13e38:	401c                	lw	a5,0(s0)
   13e3a:	02043023          	sd	zero,32(s0)
   13e3e:	02043c23          	sd	zero,56(s0)
   13e42:	0207e793          	ori	a5,a5,32
   13e46:	c01c                	sw	a5,0(s0)
   13e48:	02043423          	sd	zero,40(s0)
   13e4c:	4789                	li	a5,2
   13e4e:	02fa0563          	beq	s4,a5,13e78 <__stdio_write+0xa2>
   13e52:	649c                	ld	a5,8(s1)
   13e54:	40f90933          	sub	s2,s2,a5
   13e58:	b7e9                	j	13e22 <__stdio_write+0x4c>
   13e5a:	649c                	ld	a5,8(s1)
   13e5c:	40a989b3          	sub	s3,s3,a0
   13e60:	00a7f563          	bgeu	a5,a0,13e6a <__stdio_write+0x94>
   13e64:	8d1d                	sub	a0,a0,a5
   13e66:	04c1                	addi	s1,s1,16
   13e68:	3a7d                	addiw	s4,s4,-1
   13e6a:	609c                	ld	a5,0(s1)
   13e6c:	97aa                	add	a5,a5,a0
   13e6e:	e09c                	sd	a5,0(s1)
   13e70:	649c                	ld	a5,8(s1)
   13e72:	8f89                	sub	a5,a5,a0
   13e74:	e49c                	sd	a5,8(s1)
   13e76:	b769                	j	13e00 <__stdio_write+0x2a>
   13e78:	4901                	li	s2,0
   13e7a:	b765                	j	13e22 <__stdio_write+0x4c>

0000000000013e7c <__ofl_lock>:
   13e7c:	1141                	addi	sp,sp,-16
   13e7e:	3c018513          	addi	a0,gp,960 # 18bc0 <ofl_lock>
   13e82:	e406                	sd	ra,8(sp)
   13e84:	e3aff0ef          	jal	ra,134be <__lock>
   13e88:	60a2                	ld	ra,8(sp)
   13e8a:	3b818513          	addi	a0,gp,952 # 18bb8 <ofl_head>
   13e8e:	0141                	addi	sp,sp,16
   13e90:	8082                	ret

0000000000013e92 <__ofl_unlock>:
   13e92:	3c018513          	addi	a0,gp,960 # 18bc0 <ofl_lock>
   13e96:	ef2ff06f          	j	13588 <__unlock>

0000000000013e9a <__addtf3>:
   13e9a:	7179                	addi	sp,sp,-48
   13e9c:	f406                	sd	ra,40(sp)
   13e9e:	f022                	sd	s0,32(sp)
   13ea0:	ec26                	sd	s1,24(sp)
   13ea2:	e84a                	sd	s2,16(sp)
   13ea4:	e44e                	sd	s3,8(sp)
   13ea6:	e052                	sd	s4,0(sp)
   13ea8:	002029f3          	frrm	s3
   13eac:	58fd                	li	a7,-1
   13eae:	0108d793          	srli	a5,a7,0x10
   13eb2:	00f5f833          	and	a6,a1,a5
   13eb6:	62a1                	lui	t0,0x8
   13eb8:	8ff5                	and	a5,a5,a3
   13eba:	fff28f13          	addi	t5,t0,-1 # 7fff <exit-0x8121>
   13ebe:	0305d713          	srli	a4,a1,0x30
   13ec2:	0306d313          	srli	t1,a3,0x30
   13ec6:	03d65e13          	srli	t3,a2,0x3d
   13eca:	080e                	slli	a6,a6,0x3
   13ecc:	03d55e93          	srli	t4,a0,0x3d
   13ed0:	078e                	slli	a5,a5,0x3
   13ed2:	03f5d413          	srli	s0,a1,0x3f
   13ed6:	92fd                	srli	a3,a3,0x3f
   13ed8:	01e774b3          	and	s1,a4,t5
   13edc:	2981                	sext.w	s3,s3
   13ede:	00fe6733          	or	a4,t3,a5
   13ee2:	010ee833          	or	a6,t4,a6
   13ee6:	00351f93          	slli	t6,a0,0x3
   13eea:	01e37333          	and	t1,t1,t5
   13eee:	00361e13          	slli	t3,a2,0x3
   13ef2:	1cd40e63          	beq	s0,a3,140ce <__addtf3+0x234>
   13ef6:	40648ebb          	subw	t4,s1,t1
   13efa:	000e879b          	sext.w	a5,t4
   13efe:	16f05d63          	blez	a5,14078 <__addtf3+0x1de>
   13f02:	22030063          	beqz	t1,14122 <__addtf3+0x288>
   13f06:	23e48863          	beq	s1,t5,14136 <__addtf3+0x29c>
   13f0a:	4685                	li	a3,1
   13f0c:	16ce                	slli	a3,a3,0x33
   13f0e:	8f55                	or	a4,a4,a3
   13f10:	07400693          	li	a3,116
   13f14:	3ef6c763          	blt	a3,a5,14302 <__addtf3+0x468>
   13f18:	03f00693          	li	a3,63
   13f1c:	56f6ca63          	blt	a3,a5,14490 <__addtf3+0x5f6>
   13f20:	04000693          	li	a3,64
   13f24:	9e9d                	subw	a3,a3,a5
   13f26:	00d71933          	sll	s2,a4,a3
   13f2a:	00fe5633          	srl	a2,t3,a5
   13f2e:	00de16b3          	sll	a3,t3,a3
   13f32:	00c96933          	or	s2,s2,a2
   13f36:	00d036b3          	snez	a3,a3
   13f3a:	00f75733          	srl	a4,a4,a5
   13f3e:	00d96933          	or	s2,s2,a3
   13f42:	40e80833          	sub	a6,a6,a4
   13f46:	412f8933          	sub	s2,t6,s2
   13f4a:	012fbfb3          	sltu	t6,t6,s2
   13f4e:	41f80833          	sub	a6,a6,t6
   13f52:	03385793          	srli	a5,a6,0x33
   13f56:	8b85                	andi	a5,a5,1
   13f58:	2c078563          	beqz	a5,14222 <__addtf3+0x388>
   13f5c:	00d81a13          	slli	s4,a6,0xd
   13f60:	00da5a13          	srli	s4,s4,0xd
   13f64:	2e0a0f63          	beqz	s4,14262 <__addtf3+0x3c8>
   13f68:	8552                	mv	a0,s4
   13f6a:	5bb010ef          	jal	ra,15d24 <__clzdi2>
   13f6e:	3551                	addiw	a0,a0,-12
   13f70:	04000813          	li	a6,64
   13f74:	40a8083b          	subw	a6,a6,a0
   13f78:	00aa1a33          	sll	s4,s4,a0
   13f7c:	01095833          	srl	a6,s2,a6
   13f80:	01486833          	or	a6,a6,s4
   13f84:	00a91a33          	sll	s4,s2,a0
   13f88:	28954663          	blt	a0,s1,14214 <__addtf3+0x37a>
   13f8c:	9d05                	subw	a0,a0,s1
   13f8e:	0015071b          	addiw	a4,a0,1
   13f92:	03f00793          	li	a5,63
   13f96:	4ce7c763          	blt	a5,a4,14464 <__addtf3+0x5ca>
   13f9a:	04000793          	li	a5,64
   13f9e:	9f99                	subw	a5,a5,a4
   13fa0:	00f81933          	sll	s2,a6,a5
   13fa4:	00ea56b3          	srl	a3,s4,a4
   13fa8:	00fa17b3          	sll	a5,s4,a5
   13fac:	00d96933          	or	s2,s2,a3
   13fb0:	00f037b3          	snez	a5,a5
   13fb4:	00f96933          	or	s2,s2,a5
   13fb8:	00e85833          	srl	a6,a6,a4
   13fbc:	010965b3          	or	a1,s2,a6
   13fc0:	1e058063          	beqz	a1,141a0 <__addtf3+0x306>
   13fc4:	00797593          	andi	a1,s2,7
   13fc8:	00191693          	slli	a3,s2,0x1
   13fcc:	03f95793          	srli	a5,s2,0x3f
   13fd0:	00181713          	slli	a4,a6,0x1
   13fd4:	0076f613          	andi	a2,a3,7
   13fd8:	973e                	add	a4,a4,a5
   13fda:	4781                	li	a5,0
   13fdc:	ca11                	beqz	a2,13ff0 <__addtf3+0x156>
   13fde:	4789                	li	a5,2
   13fe0:	6af98063          	beq	s3,a5,14680 <__addtf3+0x7e6>
   13fe4:	478d                	li	a5,3
   13fe6:	68f98263          	beq	s3,a5,1466a <__addtf3+0x7d0>
   13fea:	4785                	li	a5,1
   13fec:	66098263          	beqz	s3,14650 <__addtf3+0x7b6>
   13ff0:	4685                	li	a3,1
   13ff2:	03469613          	slli	a2,a3,0x34
   13ff6:	8f71                	and	a4,a4,a2
   13ff8:	00173613          	seqz	a2,a4
   13ffc:	4481                	li	s1,0
   13ffe:	6a058563          	beqz	a1,146a8 <__addtf3+0x80e>
   14002:	4789                	li	a5,2
   14004:	2cf98963          	beq	s3,a5,142d6 <__addtf3+0x43c>
   14008:	478d                	li	a5,3
   1400a:	2ef98263          	beq	s3,a5,142ee <__addtf3+0x454>
   1400e:	4785                	li	a5,1
   14010:	1e098463          	beqz	s3,141f8 <__addtf3+0x35e>
   14014:	c219                	beqz	a2,1401a <__addtf3+0x180>
   14016:	0027e793          	ori	a5,a5,2
   1401a:	4685                	li	a3,1
   1401c:	16ce                	slli	a3,a3,0x33
   1401e:	00d876b3          	and	a3,a6,a3
   14022:	1a068f63          	beqz	a3,141e0 <__addtf3+0x346>
   14026:	66a1                	lui	a3,0x8
   14028:	00148713          	addi	a4,s1,1
   1402c:	fff68613          	addi	a2,a3,-1 # 7fff <exit-0x8121>
   14030:	20c70863          	beq	a4,a2,14240 <__addtf3+0x3a6>
   14034:	56fd                	li	a3,-1
   14036:	03369593          	slli	a1,a3,0x33
   1403a:	15fd                	addi	a1,a1,-1
   1403c:	00b875b3          	and	a1,a6,a1
   14040:	8f71                	and	a4,a4,a2
   14042:	03d59513          	slli	a0,a1,0x3d
   14046:	00395913          	srli	s2,s2,0x3
   1404a:	818d                	srli	a1,a1,0x3
   1404c:	82c1                	srli	a3,a3,0x10
   1404e:	1742                	slli	a4,a4,0x30
   14050:	01256533          	or	a0,a0,s2
   14054:	8df5                	and	a1,a1,a3
   14056:	9341                	srli	a4,a4,0x30
   14058:	043e                	slli	s0,s0,0xf
   1405a:	05c2                	slli	a1,a1,0x10
   1405c:	8c59                	or	s0,s0,a4
   1405e:	1442                	slli	s0,s0,0x30
   14060:	81c1                	srli	a1,a1,0x10
   14062:	8dc1                	or	a1,a1,s0
   14064:	2c079163          	bnez	a5,14326 <__addtf3+0x48c>
   14068:	70a2                	ld	ra,40(sp)
   1406a:	7402                	ld	s0,32(sp)
   1406c:	64e2                	ld	s1,24(sp)
   1406e:	6942                	ld	s2,16(sp)
   14070:	69a2                	ld	s3,8(sp)
   14072:	6a02                	ld	s4,0(sp)
   14074:	6145                	addi	sp,sp,48
   14076:	8082                	ret
   14078:	cbe9                	beqz	a5,1414a <__addtf3+0x2b0>
   1407a:	32049f63          	bnez	s1,143b8 <__addtf3+0x51e>
   1407e:	01f867b3          	or	a5,a6,t6
   14082:	50078563          	beqz	a5,1458c <__addtf3+0x6f2>
   14086:	fffece93          	not	t4,t4
   1408a:	2e81                	sext.w	t4,t4
   1408c:	6a0e8763          	beqz	t4,1473a <__addtf3+0x8a0>
   14090:	33e31c63          	bne	t1,t5,143c8 <__addtf3+0x52e>
   14094:	01c76e33          	or	t3,a4,t3
   14098:	6a0e0d63          	beqz	t3,14752 <__addtf3+0x8b8>
   1409c:	03275793          	srli	a5,a4,0x32
   140a0:	0038d513          	srli	a0,a7,0x3
   140a4:	0017c793          	xori	a5,a5,1
   140a8:	03d71593          	slli	a1,a4,0x3d
   140ac:	8b85                	andi	a5,a5,1
   140ae:	8e69                	and	a2,a2,a0
   140b0:	00b66533          	or	a0,a2,a1
   140b4:	0792                	slli	a5,a5,0x4
   140b6:	00375593          	srli	a1,a4,0x3
   140ba:	8436                	mv	s0,a3
   140bc:	8d4d                	or	a0,a0,a1
   140be:	c149                	beqz	a0,14140 <__addtf3+0x2a6>
   140c0:	6721                	lui	a4,0x8
   140c2:	4585                	li	a1,1
   140c4:	4401                	li	s0,0
   140c6:	177d                	addi	a4,a4,-1
   140c8:	15be                	slli	a1,a1,0x2f
   140ca:	4501                	li	a0,0
   140cc:	b771                	j	14058 <__addtf3+0x1be>
   140ce:	406486bb          	subw	a3,s1,t1
   140d2:	0006879b          	sext.w	a5,a3
   140d6:	1af05463          	blez	a5,1427e <__addtf3+0x3e4>
   140da:	0c030c63          	beqz	t1,141b2 <__addtf3+0x318>
   140de:	5de48f63          	beq	s1,t5,146bc <__addtf3+0x822>
   140e2:	4685                	li	a3,1
   140e4:	16ce                	slli	a3,a3,0x33
   140e6:	8f55                	or	a4,a4,a3
   140e8:	07400693          	li	a3,116
   140ec:	32f6c663          	blt	a3,a5,14418 <__addtf3+0x57e>
   140f0:	03f00693          	li	a3,63
   140f4:	44f6d763          	bge	a3,a5,14542 <__addtf3+0x6a8>
   140f8:	fc07869b          	addiw	a3,a5,-64
   140fc:	04000613          	li	a2,64
   14100:	00d756b3          	srl	a3,a4,a3
   14104:	00c78a63          	beq	a5,a2,14118 <__addtf3+0x27e>
   14108:	08000613          	li	a2,128
   1410c:	40f607bb          	subw	a5,a2,a5
   14110:	00f717b3          	sll	a5,a4,a5
   14114:	00fe6e33          	or	t3,t3,a5
   14118:	01c03933          	snez	s2,t3
   1411c:	00d96933          	or	s2,s2,a3
   14120:	a601                	j	14420 <__addtf3+0x586>
   14122:	01c767b3          	or	a5,a4,t3
   14126:	2c078e63          	beqz	a5,14402 <__addtf3+0x568>
   1412a:	fffe879b          	addiw	a5,t4,-1
   1412e:	4e078363          	beqz	a5,14614 <__addtf3+0x77a>
   14132:	dde49fe3          	bne	s1,t5,13f10 <__addtf3+0x76>
   14136:	01f86fb3          	or	t6,a6,t6
   1413a:	3c0f9b63          	bnez	t6,14510 <__addtf3+0x676>
   1413e:	4781                	li	a5,0
   14140:	6721                	lui	a4,0x8
   14142:	177d                	addi	a4,a4,-1
   14144:	4581                	li	a1,0
   14146:	4501                	li	a0,0
   14148:	bf01                	j	14058 <__addtf3+0x1be>
   1414a:	00148893          	addi	a7,s1,1
   1414e:	ffe28593          	addi	a1,t0,-2
   14152:	00b8f5b3          	and	a1,a7,a1
   14156:	22059a63          	bnez	a1,1438a <__addtf3+0x4f0>
   1415a:	01f868b3          	or	a7,a6,t6
   1415e:	01c765b3          	or	a1,a4,t3
   14162:	1a049563          	bnez	s1,1430c <__addtf3+0x472>
   14166:	4c088063          	beqz	a7,14626 <__addtf3+0x78c>
   1416a:	4c058463          	beqz	a1,14632 <__addtf3+0x798>
   1416e:	41cf8533          	sub	a0,t6,t3
   14172:	00afb5b3          	sltu	a1,t6,a0
   14176:	40e80633          	sub	a2,a6,a4
   1417a:	8e0d                	sub	a2,a2,a1
   1417c:	03365593          	srli	a1,a2,0x33
   14180:	8985                	andi	a1,a1,1
   14182:	68058f63          	beqz	a1,14820 <__addtf3+0x986>
   14186:	41fe0933          	sub	s2,t3,t6
   1418a:	41070733          	sub	a4,a4,a6
   1418e:	012e3e33          	sltu	t3,t3,s2
   14192:	41c70833          	sub	a6,a4,t3
   14196:	010965b3          	or	a1,s2,a6
   1419a:	8436                	mv	s0,a3
   1419c:	e20594e3          	bnez	a1,13fc4 <__addtf3+0x12a>
   141a0:	4501                	li	a0,0
   141a2:	4481                	li	s1,0
   141a4:	4781                	li	a5,0
   141a6:	05c2                	slli	a1,a1,0x10
   141a8:	03149713          	slli	a4,s1,0x31
   141ac:	81c1                	srli	a1,a1,0x10
   141ae:	9345                	srli	a4,a4,0x31
   141b0:	b565                	j	14058 <__addtf3+0x1be>
   141b2:	01c767b3          	or	a5,a4,t3
   141b6:	48078063          	beqz	a5,14636 <__addtf3+0x79c>
   141ba:	fff6879b          	addiw	a5,a3,-1
   141be:	3e078863          	beqz	a5,145ae <__addtf3+0x714>
   141c2:	f3e493e3          	bne	s1,t5,140e8 <__addtf3+0x24e>
   141c6:	01f867b3          	or	a5,a6,t6
   141ca:	dbb5                	beqz	a5,1413e <__addtf3+0x2a4>
   141cc:	03285793          	srli	a5,a6,0x32
   141d0:	0017c793          	xori	a5,a5,1
   141d4:	8b85                	andi	a5,a5,1
   141d6:	0792                	slli	a5,a5,0x4
   141d8:	6721                	lui	a4,0x8
   141da:	897e                	mv	s2,t6
   141dc:	fff70493          	addi	s1,a4,-1 # 7fff <exit-0x8121>
   141e0:	6721                	lui	a4,0x8
   141e2:	00395513          	srli	a0,s2,0x3
   141e6:	03d81693          	slli	a3,a6,0x3d
   141ea:	177d                	addi	a4,a4,-1
   141ec:	8d55                	or	a0,a0,a3
   141ee:	00385593          	srli	a1,a6,0x3
   141f2:	ece485e3          	beq	s1,a4,140bc <__addtf3+0x222>
   141f6:	bf45                	j	141a6 <__addtf3+0x30c>
   141f8:	00f97713          	andi	a4,s2,15
   141fc:	4691                	li	a3,4
   141fe:	e0d70be3          	beq	a4,a3,14014 <__addtf3+0x17a>
   14202:	00490713          	addi	a4,s2,4
   14206:	01273933          	sltu	s2,a4,s2
   1420a:	984a                	add	a6,a6,s2
   1420c:	893a                	mv	s2,a4
   1420e:	e00614e3          	bnez	a2,14016 <__addtf3+0x17c>
   14212:	b521                	j	1401a <__addtf3+0x180>
   14214:	57fd                	li	a5,-1
   14216:	17ce                	slli	a5,a5,0x33
   14218:	17fd                	addi	a5,a5,-1
   1421a:	8c89                	sub	s1,s1,a0
   1421c:	00f87833          	and	a6,a6,a5
   14220:	8952                	mv	s2,s4
   14222:	010965b3          	or	a1,s2,a6
   14226:	00797793          	andi	a5,s2,7
   1422a:	d8048be3          	beqz	s1,13fc0 <__addtf3+0x126>
   1422e:	4601                	li	a2,0
   14230:	dc0799e3          	bnez	a5,14002 <__addtf3+0x168>
   14234:	4685                	li	a3,1
   14236:	16ce                	slli	a3,a3,0x33
   14238:	00d876b3          	and	a3,a6,a3
   1423c:	4781                	li	a5,0
   1423e:	b3d5                	j	14022 <__addtf3+0x188>
   14240:	0a098e63          	beqz	s3,142fc <__addtf3+0x462>
   14244:	470d                	li	a4,3
   14246:	2ee98463          	beq	s3,a4,1452e <__addtf3+0x694>
   1424a:	4709                	li	a4,2
   1424c:	0ae98663          	beq	s3,a4,142f8 <__addtf3+0x45e>
   14250:	557d                	li	a0,-1
   14252:	6721                	lui	a4,0x8
   14254:	0057e793          	ori	a5,a5,5
   14258:	00355593          	srli	a1,a0,0x3
   1425c:	ffe70493          	addi	s1,a4,-2 # 7ffe <exit-0x8122>
   14260:	b799                	j	141a6 <__addtf3+0x30c>
   14262:	854a                	mv	a0,s2
   14264:	2c1010ef          	jal	ra,15d24 <__clzdi2>
   14268:	ff45081b          	addiw	a6,a0,-12
   1426c:	03f00793          	li	a5,63
   14270:	0345051b          	addiw	a0,a0,52
   14274:	01091833          	sll	a6,s2,a6
   14278:	d0a7c8e3          	blt	a5,a0,13f88 <__addtf3+0xee>
   1427c:	b9d5                	j	13f70 <__addtf3+0xd6>
   1427e:	cfd5                	beqz	a5,1433a <__addtf3+0x4a0>
   14280:	24048a63          	beqz	s1,144d4 <__addtf3+0x63a>
   14284:	5be30863          	beq	t1,t5,14834 <__addtf3+0x99a>
   14288:	4785                	li	a5,1
   1428a:	17ce                	slli	a5,a5,0x33
   1428c:	40d006bb          	negw	a3,a3
   14290:	00f86833          	or	a6,a6,a5
   14294:	07400793          	li	a5,116
   14298:	44d7c663          	blt	a5,a3,146e4 <__addtf3+0x84a>
   1429c:	03f00793          	li	a5,63
   142a0:	4cd7c963          	blt	a5,a3,14772 <__addtf3+0x8d8>
   142a4:	04000793          	li	a5,64
   142a8:	9f95                	subw	a5,a5,a3
   142aa:	00f81933          	sll	s2,a6,a5
   142ae:	00dfd633          	srl	a2,t6,a3
   142b2:	00ff97b3          	sll	a5,t6,a5
   142b6:	00c96933          	or	s2,s2,a2
   142ba:	00f037b3          	snez	a5,a5
   142be:	00d856b3          	srl	a3,a6,a3
   142c2:	00f96933          	or	s2,s2,a5
   142c6:	9736                	add	a4,a4,a3
   142c8:	9972                	add	s2,s2,t3
   142ca:	01c93e33          	sltu	t3,s2,t3
   142ce:	00ee0833          	add	a6,t3,a4
   142d2:	849a                	mv	s1,t1
   142d4:	aa91                	j	14428 <__addtf3+0x58e>
   142d6:	4785                	li	a5,1
   142d8:	d2040ee3          	beqz	s0,14014 <__addtf3+0x17a>
   142dc:	00890713          	addi	a4,s2,8
   142e0:	01273933          	sltu	s2,a4,s2
   142e4:	984a                	add	a6,a6,s2
   142e6:	893a                	mv	s2,a4
   142e8:	d20617e3          	bnez	a2,14016 <__addtf3+0x17c>
   142ec:	b33d                	j	1401a <__addtf3+0x180>
   142ee:	4785                	li	a5,1
   142f0:	d475                	beqz	s0,142dc <__addtf3+0x442>
   142f2:	d20612e3          	bnez	a2,14016 <__addtf3+0x17c>
   142f6:	b315                	j	1401a <__addtf3+0x180>
   142f8:	22040d63          	beqz	s0,14532 <__addtf3+0x698>
   142fc:	0057e793          	ori	a5,a5,5
   14300:	b581                	j	14140 <__addtf3+0x2a6>
   14302:	01c76933          	or	s2,a4,t3
   14306:	01203933          	snez	s2,s2
   1430a:	b935                	j	13f46 <__addtf3+0xac>
   1430c:	2be48963          	beq	s1,t5,145be <__addtf3+0x724>
   14310:	2de30f63          	beq	t1,t5,145ee <__addtf3+0x754>
   14314:	2a089f63          	bnez	a7,145d2 <__addtf3+0x738>
   14318:	2e059463          	bnez	a1,14600 <__addtf3+0x766>
   1431c:	0ffff5b7          	lui	a1,0xffff
   14320:	4501                	li	a0,0
   14322:	158e                	slli	a1,a1,0x23
   14324:	47c1                	li	a5,16
   14326:	0017a073          	csrs	fflags,a5
   1432a:	70a2                	ld	ra,40(sp)
   1432c:	7402                	ld	s0,32(sp)
   1432e:	64e2                	ld	s1,24(sp)
   14330:	6942                	ld	s2,16(sp)
   14332:	69a2                	ld	s3,8(sp)
   14334:	6a02                	ld	s4,0(sp)
   14336:	6145                	addi	sp,sp,48
   14338:	8082                	ret
   1433a:	00148693          	addi	a3,s1,1
   1433e:	ffe28593          	addi	a1,t0,-2
   14342:	00b6feb3          	and	t4,a3,a1
   14346:	220e9163          	bnez	t4,14568 <__addtf3+0x6ce>
   1434a:	01f866b3          	or	a3,a6,t6
   1434e:	3c049563          	bnez	s1,14718 <__addtf3+0x87e>
   14352:	01c765b3          	or	a1,a4,t3
   14356:	40068b63          	beqz	a3,1476c <__addtf3+0x8d2>
   1435a:	2c058c63          	beqz	a1,14632 <__addtf3+0x798>
   1435e:	01cf8933          	add	s2,t6,t3
   14362:	9742                	add	a4,a4,a6
   14364:	01f93fb3          	sltu	t6,s2,t6
   14368:	01f70833          	add	a6,a4,t6
   1436c:	03385793          	srli	a5,a6,0x33
   14370:	8b85                	andi	a5,a5,1
   14372:	c40785e3          	beqz	a5,13fbc <__addtf3+0x122>
   14376:	03389513          	slli	a0,a7,0x33
   1437a:	fff50793          	addi	a5,a0,-1
   1437e:	00f87833          	and	a6,a6,a5
   14382:	4485                	li	s1,1
   14384:	00797793          	andi	a5,s2,7
   14388:	b55d                	j	1422e <__addtf3+0x394>
   1438a:	41cf8933          	sub	s2,t6,t3
   1438e:	012fb633          	sltu	a2,t6,s2
   14392:	40e80a33          	sub	s4,a6,a4
   14396:	40ca0a33          	sub	s4,s4,a2
   1439a:	033a5613          	srli	a2,s4,0x33
   1439e:	8a05                	andi	a2,a2,1
   143a0:	1e061d63          	bnez	a2,1459a <__addtf3+0x700>
   143a4:	014965b3          	or	a1,s2,s4
   143a8:	ba059ee3          	bnez	a1,13f64 <__addtf3+0xca>
   143ac:	19f9                	addi	s3,s3,-2
   143ae:	0019b413          	seqz	s0,s3
   143b2:	4501                	li	a0,0
   143b4:	4481                	li	s1,0
   143b6:	bbc5                	j	141a6 <__addtf3+0x30c>
   143b8:	cde30ee3          	beq	t1,t5,14094 <__addtf3+0x1fa>
   143bc:	4785                	li	a5,1
   143be:	17ce                	slli	a5,a5,0x33
   143c0:	41d00ebb          	negw	t4,t4
   143c4:	00f86833          	or	a6,a6,a5
   143c8:	07400793          	li	a5,116
   143cc:	0fd7c763          	blt	a5,t4,144ba <__addtf3+0x620>
   143d0:	03f00793          	li	a5,63
   143d4:	31d7cd63          	blt	a5,t4,146ee <__addtf3+0x854>
   143d8:	04000793          	li	a5,64
   143dc:	41d787bb          	subw	a5,a5,t4
   143e0:	00f81933          	sll	s2,a6,a5
   143e4:	01dfd633          	srl	a2,t6,t4
   143e8:	00ff97b3          	sll	a5,t6,a5
   143ec:	00c96933          	or	s2,s2,a2
   143f0:	00f037b3          	snez	a5,a5
   143f4:	01d85eb3          	srl	t4,a6,t4
   143f8:	00f96933          	or	s2,s2,a5
   143fc:	41d70733          	sub	a4,a4,t4
   14400:	a0c9                	j	144c2 <__addtf3+0x628>
   14402:	897e                	mv	s2,t6
   14404:	e1e49fe3          	bne	s1,t5,14222 <__addtf3+0x388>
   14408:	01f867b3          	or	a5,a6,t6
   1440c:	dc0790e3          	bnez	a5,141cc <__addtf3+0x332>
   14410:	4501                	li	a0,0
   14412:	4581                	li	a1,0
   14414:	4781                	li	a5,0
   14416:	b15d                	j	140bc <__addtf3+0x222>
   14418:	01c76933          	or	s2,a4,t3
   1441c:	01203933          	snez	s2,s2
   14420:	997e                	add	s2,s2,t6
   14422:	01f93fb3          	sltu	t6,s2,t6
   14426:	987e                	add	a6,a6,t6
   14428:	03385793          	srli	a5,a6,0x33
   1442c:	8b85                	andi	a5,a5,1
   1442e:	de078ae3          	beqz	a5,14222 <__addtf3+0x388>
   14432:	6721                	lui	a4,0x8
   14434:	0485                	addi	s1,s1,1
   14436:	fff70793          	addi	a5,a4,-1 # 7fff <exit-0x8121>
   1443a:	24f48763          	beq	s1,a5,14688 <__addtf3+0x7ee>
   1443e:	577d                	li	a4,-1
   14440:	174e                	slli	a4,a4,0x33
   14442:	177d                	addi	a4,a4,-1
   14444:	00e87733          	and	a4,a6,a4
   14448:	00195793          	srli	a5,s2,0x1
   1444c:	00197913          	andi	s2,s2,1
   14450:	0127e7b3          	or	a5,a5,s2
   14454:	03f71913          	slli	s2,a4,0x3f
   14458:	00f96933          	or	s2,s2,a5
   1445c:	00175813          	srli	a6,a4,0x1
   14460:	8b9d                	andi	a5,a5,7
   14462:	b3f1                	j	1422e <__addtf3+0x394>
   14464:	fc15051b          	addiw	a0,a0,-63
   14468:	04000793          	li	a5,64
   1446c:	00a855b3          	srl	a1,a6,a0
   14470:	00f70963          	beq	a4,a5,14482 <__addtf3+0x5e8>
   14474:	08000793          	li	a5,128
   14478:	9f99                	subw	a5,a5,a4
   1447a:	00f81833          	sll	a6,a6,a5
   1447e:	010a6a33          	or	s4,s4,a6
   14482:	01403a33          	snez	s4,s4
   14486:	00ba65b3          	or	a1,s4,a1
   1448a:	892e                	mv	s2,a1
   1448c:	4801                	li	a6,0
   1448e:	be0d                	j	13fc0 <__addtf3+0x126>
   14490:	fc07869b          	addiw	a3,a5,-64
   14494:	04000613          	li	a2,64
   14498:	00d756b3          	srl	a3,a4,a3
   1449c:	00c78a63          	beq	a5,a2,144b0 <__addtf3+0x616>
   144a0:	08000613          	li	a2,128
   144a4:	40f607bb          	subw	a5,a2,a5
   144a8:	00f717b3          	sll	a5,a4,a5
   144ac:	00fe6e33          	or	t3,t3,a5
   144b0:	01c03933          	snez	s2,t3
   144b4:	00d96933          	or	s2,s2,a3
   144b8:	b479                	j	13f46 <__addtf3+0xac>
   144ba:	01f86933          	or	s2,a6,t6
   144be:	01203933          	snez	s2,s2
   144c2:	412e0933          	sub	s2,t3,s2
   144c6:	012e3e33          	sltu	t3,t3,s2
   144ca:	41c70833          	sub	a6,a4,t3
   144ce:	849a                	mv	s1,t1
   144d0:	8436                	mv	s0,a3
   144d2:	b441                	j	13f52 <__addtf3+0xb8>
   144d4:	01f867b3          	or	a5,a6,t6
   144d8:	26078f63          	beqz	a5,14756 <__addtf3+0x8bc>
   144dc:	fff6c693          	not	a3,a3
   144e0:	2681                	sext.w	a3,a3
   144e2:	2e068963          	beqz	a3,147d4 <__addtf3+0x93a>
   144e6:	dbe317e3          	bne	t1,t5,14294 <__addtf3+0x3fa>
   144ea:	01c76e33          	or	t3,a4,t3
   144ee:	c40e08e3          	beqz	t3,1413e <__addtf3+0x2a4>
   144f2:	03275793          	srli	a5,a4,0x32
   144f6:	0017c793          	xori	a5,a5,1
   144fa:	0038d693          	srli	a3,a7,0x3
   144fe:	8b85                	andi	a5,a5,1
   14500:	03d71513          	slli	a0,a4,0x3d
   14504:	8ef1                	and	a3,a3,a2
   14506:	0792                	slli	a5,a5,0x4
   14508:	8d55                	or	a0,a0,a3
   1450a:	00375593          	srli	a1,a4,0x3
   1450e:	b67d                	j	140bc <__addtf3+0x222>
   14510:	03285793          	srli	a5,a6,0x32
   14514:	0038d713          	srli	a4,a7,0x3
   14518:	0017c793          	xori	a5,a5,1
   1451c:	8d79                	and	a0,a0,a4
   1451e:	8b85                	andi	a5,a5,1
   14520:	03d81713          	slli	a4,a6,0x3d
   14524:	0792                	slli	a5,a5,0x4
   14526:	8d59                	or	a0,a0,a4
   14528:	00385593          	srli	a1,a6,0x3
   1452c:	be41                	j	140bc <__addtf3+0x222>
   1452e:	dc0407e3          	beqz	s0,142fc <__addtf3+0x462>
   14532:	557d                	li	a0,-1
   14534:	0057e793          	ori	a5,a5,5
   14538:	00355593          	srli	a1,a0,0x3
   1453c:	ffe68493          	addi	s1,a3,-2
   14540:	b19d                	j	141a6 <__addtf3+0x30c>
   14542:	04000693          	li	a3,64
   14546:	9e9d                	subw	a3,a3,a5
   14548:	00d71933          	sll	s2,a4,a3
   1454c:	00fe5633          	srl	a2,t3,a5
   14550:	00de16b3          	sll	a3,t3,a3
   14554:	00c96933          	or	s2,s2,a2
   14558:	00d036b3          	snez	a3,a3
   1455c:	00f75733          	srl	a4,a4,a5
   14560:	00d96933          	or	s2,s2,a3
   14564:	983a                	add	a6,a6,a4
   14566:	bd6d                	j	14420 <__addtf3+0x586>
   14568:	23e68a63          	beq	a3,t5,1479c <__addtf3+0x902>
   1456c:	01cf87b3          	add	a5,t6,t3
   14570:	9742                	add	a4,a4,a6
   14572:	01f7bfb3          	sltu	t6,a5,t6
   14576:	977e                	add	a4,a4,t6
   14578:	8385                	srli	a5,a5,0x1
   1457a:	03f71913          	slli	s2,a4,0x3f
   1457e:	00f96933          	or	s2,s2,a5
   14582:	00175813          	srli	a6,a4,0x1
   14586:	8b9d                	andi	a5,a5,7
   14588:	84b6                	mv	s1,a3
   1458a:	b155                	j	1422e <__addtf3+0x394>
   1458c:	23e30763          	beq	t1,t5,147ba <__addtf3+0x920>
   14590:	883a                	mv	a6,a4
   14592:	8972                	mv	s2,t3
   14594:	849a                	mv	s1,t1
   14596:	8436                	mv	s0,a3
   14598:	b169                	j	14222 <__addtf3+0x388>
   1459a:	41fe0933          	sub	s2,t3,t6
   1459e:	41070a33          	sub	s4,a4,a6
   145a2:	012e3e33          	sltu	t3,t3,s2
   145a6:	41ca0a33          	sub	s4,s4,t3
   145aa:	8436                	mv	s0,a3
   145ac:	ba65                	j	13f64 <__addtf3+0xca>
   145ae:	01cf8933          	add	s2,t6,t3
   145b2:	9742                	add	a4,a4,a6
   145b4:	01f93fb3          	sltu	t6,s2,t6
   145b8:	01f70833          	add	a6,a4,t6
   145bc:	b5b5                	j	14428 <__addtf3+0x58e>
   145be:	02088663          	beqz	a7,145ea <__addtf3+0x750>
   145c2:	03285793          	srli	a5,a6,0x32
   145c6:	0017c793          	xori	a5,a5,1
   145ca:	8b85                	andi	a5,a5,1
   145cc:	0792                	slli	a5,a5,0x4
   145ce:	02930063          	beq	t1,s1,145ee <__addtf3+0x754>
   145d2:	ae0597e3          	bnez	a1,140c0 <__addtf3+0x226>
   145d6:	00351693          	slli	a3,a0,0x3
   145da:	03d81713          	slli	a4,a6,0x3d
   145de:	828d                	srli	a3,a3,0x3
   145e0:	00d76533          	or	a0,a4,a3
   145e4:	00385593          	srli	a1,a6,0x3
   145e8:	bcd1                	j	140bc <__addtf3+0x222>
   145ea:	d29317e3          	bne	t1,s1,14318 <__addtf3+0x47e>
   145ee:	d20583e3          	beqz	a1,14314 <__addtf3+0x47a>
   145f2:	03275593          	srli	a1,a4,0x32
   145f6:	8985                	andi	a1,a1,1
   145f8:	e191                	bnez	a1,145fc <__addtf3+0x762>
   145fa:	47c1                	li	a5,16
   145fc:	ac0892e3          	bnez	a7,140c0 <__addtf3+0x226>
   14600:	060e                	slli	a2,a2,0x3
   14602:	03d71593          	slli	a1,a4,0x3d
   14606:	820d                	srli	a2,a2,0x3
   14608:	00b66533          	or	a0,a2,a1
   1460c:	8436                	mv	s0,a3
   1460e:	00375593          	srli	a1,a4,0x3
   14612:	b46d                	j	140bc <__addtf3+0x222>
   14614:	41cf8933          	sub	s2,t6,t3
   14618:	40e80733          	sub	a4,a6,a4
   1461c:	012fbfb3          	sltu	t6,t6,s2
   14620:	41f70833          	sub	a6,a4,t6
   14624:	b23d                	j	13f52 <__addtf3+0xb8>
   14626:	12058e63          	beqz	a1,14762 <__addtf3+0x8c8>
   1462a:	4581                	li	a1,0
   1462c:	883a                	mv	a6,a4
   1462e:	8ff2                	mv	t6,t3
   14630:	8436                	mv	s0,a3
   14632:	897e                	mv	s2,t6
   14634:	ba51                	j	13fc8 <__addtf3+0x12e>
   14636:	897e                	mv	s2,t6
   14638:	bfe495e3          	bne	s1,t5,14222 <__addtf3+0x388>
   1463c:	01f867b3          	or	a5,a6,t6
   14640:	dc0788e3          	beqz	a5,14410 <__addtf3+0x576>
   14644:	03285793          	srli	a5,a6,0x32
   14648:	0017c793          	xori	a5,a5,1
   1464c:	0792                	slli	a5,a5,0x4
   1464e:	b669                	j	141d8 <__addtf3+0x33e>
   14650:	00f6f613          	andi	a2,a3,15
   14654:	4511                	li	a0,4
   14656:	98a60de3          	beq	a2,a0,13ff0 <__addtf3+0x156>
   1465a:	ffc6b693          	sltiu	a3,a3,-4
   1465e:	0016c693          	xori	a3,a3,1
   14662:	1682                	slli	a3,a3,0x20
   14664:	9281                	srli	a3,a3,0x20
   14666:	9736                	add	a4,a4,a3
   14668:	b261                	j	13ff0 <__addtf3+0x156>
   1466a:	4785                	li	a5,1
   1466c:	980412e3          	bnez	s0,13ff0 <__addtf3+0x156>
   14670:	ff86b693          	sltiu	a3,a3,-8
   14674:	0016c693          	xori	a3,a3,1
   14678:	1682                	slli	a3,a3,0x20
   1467a:	9281                	srli	a3,a3,0x20
   1467c:	9736                	add	a4,a4,a3
   1467e:	ba8d                	j	13ff0 <__addtf3+0x156>
   14680:	4785                	li	a5,1
   14682:	960407e3          	beqz	s0,13ff0 <__addtf3+0x156>
   14686:	b7ed                	j	14670 <__addtf3+0x7d6>
   14688:	02098863          	beqz	s3,146b8 <__addtf3+0x81e>
   1468c:	478d                	li	a5,3
   1468e:	1cf98763          	beq	s3,a5,1485c <__addtf3+0x9c2>
   14692:	4689                	li	a3,2
   14694:	4795                	li	a5,5
   14696:	bad99de3          	bne	s3,a3,14250 <__addtf3+0x3b6>
   1469a:	aa0413e3          	bnez	s0,14140 <__addtf3+0x2a6>
   1469e:	587d                	li	a6,-1
   146a0:	597d                	li	s2,-1
   146a2:	ffe70493          	addi	s1,a4,-2
   146a6:	ba95                	j	1401a <__addtf3+0x180>
   146a8:	16ce                	slli	a3,a3,0x33
   146aa:	00d876b3          	and	a3,a6,a3
   146ae:	96071ae3          	bnez	a4,14022 <__addtf3+0x188>
   146b2:	960788e3          	beqz	a5,14022 <__addtf3+0x188>
   146b6:	b285                	j	14016 <__addtf3+0x17c>
   146b8:	4795                	li	a5,5
   146ba:	b459                	j	14140 <__addtf3+0x2a6>
   146bc:	01f86fb3          	or	t6,a6,t6
   146c0:	a60f8fe3          	beqz	t6,1413e <__addtf3+0x2a4>
   146c4:	03285793          	srli	a5,a6,0x32
   146c8:	0017c793          	xori	a5,a5,1
   146cc:	0038d693          	srli	a3,a7,0x3
   146d0:	8b85                	andi	a5,a5,1
   146d2:	03d81713          	slli	a4,a6,0x3d
   146d6:	8ee9                	and	a3,a3,a0
   146d8:	0792                	slli	a5,a5,0x4
   146da:	00d76533          	or	a0,a4,a3
   146de:	00385593          	srli	a1,a6,0x3
   146e2:	bae9                	j	140bc <__addtf3+0x222>
   146e4:	01f86933          	or	s2,a6,t6
   146e8:	01203933          	snez	s2,s2
   146ec:	bef1                	j	142c8 <__addtf3+0x42e>
   146ee:	fc0e879b          	addiw	a5,t4,-64
   146f2:	04000613          	li	a2,64
   146f6:	00f857b3          	srl	a5,a6,a5
   146fa:	00ce8a63          	beq	t4,a2,1470e <__addtf3+0x874>
   146fe:	08000613          	li	a2,128
   14702:	41d6063b          	subw	a2,a2,t4
   14706:	00c81633          	sll	a2,a6,a2
   1470a:	00cfefb3          	or	t6,t6,a2
   1470e:	01f03933          	snez	s2,t6
   14712:	00f96933          	or	s2,s2,a5
   14716:	b375                	j	144c2 <__addtf3+0x628>
   14718:	0de48763          	beq	s1,t5,147e6 <__addtf3+0x94c>
   1471c:	17e30863          	beq	t1,t5,1488c <__addtf3+0x9f2>
   14720:	c6fd                	beqz	a3,1480e <__addtf3+0x974>
   14722:	01c76e33          	or	t3,a4,t3
   14726:	980e1de3          	bnez	t3,140c0 <__addtf3+0x226>
   1472a:	050e                	slli	a0,a0,0x3
   1472c:	810d                	srli	a0,a0,0x3
   1472e:	03d81713          	slli	a4,a6,0x3d
   14732:	8d59                	or	a0,a0,a4
   14734:	00385593          	srli	a1,a6,0x3
   14738:	b251                	j	140bc <__addtf3+0x222>
   1473a:	41fe0933          	sub	s2,t3,t6
   1473e:	41070733          	sub	a4,a4,a6
   14742:	012e3e33          	sltu	t3,t3,s2
   14746:	41c70833          	sub	a6,a4,t3
   1474a:	849a                	mv	s1,t1
   1474c:	8436                	mv	s0,a3
   1474e:	805ff06f          	j	13f52 <__addtf3+0xb8>
   14752:	8436                	mv	s0,a3
   14754:	b2ed                	j	1413e <__addtf3+0x2a4>
   14756:	11e30c63          	beq	t1,t5,1486e <__addtf3+0x9d4>
   1475a:	883a                	mv	a6,a4
   1475c:	8972                	mv	s2,t3
   1475e:	849a                	mv	s1,t1
   14760:	b4c9                	j	14222 <__addtf3+0x388>
   14762:	19f9                	addi	s3,s3,-2
   14764:	0019b413          	seqz	s0,s3
   14768:	4501                	li	a0,0
   1476a:	bc35                	j	141a6 <__addtf3+0x30c>
   1476c:	883a                	mv	a6,a4
   1476e:	8972                	mv	s2,t3
   14770:	b881                	j	13fc0 <__addtf3+0x126>
   14772:	fc06879b          	addiw	a5,a3,-64
   14776:	04000613          	li	a2,64
   1477a:	00f857b3          	srl	a5,a6,a5
   1477e:	00c68a63          	beq	a3,a2,14792 <__addtf3+0x8f8>
   14782:	08000613          	li	a2,128
   14786:	40d606bb          	subw	a3,a2,a3
   1478a:	00d816b3          	sll	a3,a6,a3
   1478e:	00dfefb3          	or	t6,t6,a3
   14792:	01f03933          	snez	s2,t6
   14796:	00f96933          	or	s2,s2,a5
   1479a:	b63d                	j	142c8 <__addtf3+0x42e>
   1479c:	f0098ee3          	beqz	s3,146b8 <__addtf3+0x81e>
   147a0:	478d                	li	a5,3
   147a2:	10f98263          	beq	s3,a5,148a6 <__addtf3+0xa0c>
   147a6:	4709                	li	a4,2
   147a8:	4795                	li	a5,5
   147aa:	aae993e3          	bne	s3,a4,14250 <__addtf3+0x3b6>
   147ae:	980419e3          	bnez	s0,14140 <__addtf3+0x2a6>
   147b2:	587d                	li	a6,-1
   147b4:	597d                	li	s2,-1
   147b6:	84ae                	mv	s1,a1
   147b8:	b08d                	j	1401a <__addtf3+0x180>
   147ba:	01c767b3          	or	a5,a4,t3
   147be:	c7e9                	beqz	a5,14888 <__addtf3+0x9ee>
   147c0:	03275793          	srli	a5,a4,0x32
   147c4:	0017c793          	xori	a5,a5,1
   147c8:	8b85                	andi	a5,a5,1
   147ca:	0792                	slli	a5,a5,0x4
   147cc:	883a                	mv	a6,a4
   147ce:	8ff2                	mv	t6,t3
   147d0:	8436                	mv	s0,a3
   147d2:	b419                	j	141d8 <__addtf3+0x33e>
   147d4:	01cf8933          	add	s2,t6,t3
   147d8:	9742                	add	a4,a4,a6
   147da:	01c93e33          	sltu	t3,s2,t3
   147de:	01c70833          	add	a6,a4,t3
   147e2:	849a                	mv	s1,t1
   147e4:	b191                	j	14428 <__addtf3+0x58e>
   147e6:	cacd                	beqz	a3,14898 <__addtf3+0x9fe>
   147e8:	03285793          	srli	a5,a6,0x32
   147ec:	0017c793          	xori	a5,a5,1
   147f0:	8b85                	andi	a5,a5,1
   147f2:	0792                	slli	a5,a5,0x4
   147f4:	f29317e3          	bne	t1,s1,14722 <__addtf3+0x888>
   147f8:	01c76e33          	or	t3,a4,t3
   147fc:	f20e07e3          	beqz	t3,1472a <__addtf3+0x890>
   14800:	03275593          	srli	a1,a4,0x32
   14804:	8985                	andi	a1,a1,1
   14806:	e191                	bnez	a1,1480a <__addtf3+0x970>
   14808:	47c1                	li	a5,16
   1480a:	8a069be3          	bnez	a3,140c0 <__addtf3+0x226>
   1480e:	060e                	slli	a2,a2,0x3
   14810:	820d                	srli	a2,a2,0x3
   14812:	03d71693          	slli	a3,a4,0x3d
   14816:	00d66533          	or	a0,a2,a3
   1481a:	00375593          	srli	a1,a4,0x3
   1481e:	b879                	j	140bc <__addtf3+0x222>
   14820:	00c565b3          	or	a1,a0,a2
   14824:	dd9d                	beqz	a1,14762 <__addtf3+0x8c8>
   14826:	8faa                	mv	t6,a0
   14828:	00757593          	andi	a1,a0,7
   1482c:	8832                	mv	a6,a2
   1482e:	897e                	mv	s2,t6
   14830:	f98ff06f          	j	13fc8 <__addtf3+0x12e>
   14834:	01c76e33          	or	t3,a4,t3
   14838:	900e03e3          	beqz	t3,1413e <__addtf3+0x2a4>
   1483c:	03275793          	srli	a5,a4,0x32
   14840:	0038d513          	srli	a0,a7,0x3
   14844:	0017c793          	xori	a5,a5,1
   14848:	8b85                	andi	a5,a5,1
   1484a:	8e69                	and	a2,a2,a0
   1484c:	03d71693          	slli	a3,a4,0x3d
   14850:	0792                	slli	a5,a5,0x4
   14852:	00d66533          	or	a0,a2,a3
   14856:	00375593          	srli	a1,a4,0x3
   1485a:	b08d                	j	140bc <__addtf3+0x222>
   1485c:	e4040ee3          	beqz	s0,146b8 <__addtf3+0x81e>
   14860:	ffe70493          	addi	s1,a4,-2
   14864:	4795                	li	a5,5
   14866:	587d                	li	a6,-1
   14868:	597d                	li	s2,-1
   1486a:	fb0ff06f          	j	1401a <__addtf3+0x180>
   1486e:	01c767b3          	or	a5,a4,t3
   14872:	b8078fe3          	beqz	a5,14410 <__addtf3+0x576>
   14876:	03275793          	srli	a5,a4,0x32
   1487a:	0017c793          	xori	a5,a5,1
   1487e:	8b85                	andi	a5,a5,1
   14880:	0792                	slli	a5,a5,0x4
   14882:	883a                	mv	a6,a4
   14884:	8ff2                	mv	t6,t3
   14886:	ba89                	j	141d8 <__addtf3+0x33e>
   14888:	8436                	mv	s0,a3
   1488a:	b659                	j	14410 <__addtf3+0x576>
   1488c:	01c76e33          	or	t3,a4,t3
   14890:	f60e18e3          	bnez	t3,14800 <__addtf3+0x966>
   14894:	dead                	beqz	a3,1480e <__addtf3+0x974>
   14896:	bd51                	j	1472a <__addtf3+0x890>
   14898:	f6931be3          	bne	t1,s1,1480e <__addtf3+0x974>
   1489c:	01c76e33          	or	t3,a4,t3
   148a0:	f60e10e3          	bnez	t3,14800 <__addtf3+0x966>
   148a4:	b7ad                	j	1480e <__addtf3+0x974>
   148a6:	e00409e3          	beqz	s0,146b8 <__addtf3+0x81e>
   148aa:	84ae                	mv	s1,a1
   148ac:	4795                	li	a5,5
   148ae:	587d                	li	a6,-1
   148b0:	597d                	li	s2,-1
   148b2:	f68ff06f          	j	1401a <__addtf3+0x180>

00000000000148b6 <__eqtf2>:
   148b6:	832a                	mv	t1,a0
   148b8:	002027f3          	frrm	a5
   148bc:	6721                	lui	a4,0x8
   148be:	177d                	addi	a4,a4,-1
   148c0:	0305d813          	srli	a6,a1,0x30
   148c4:	57fd                	li	a5,-1
   148c6:	83c1                	srli	a5,a5,0x10
   148c8:	0306d893          	srli	a7,a3,0x30
   148cc:	00e87833          	and	a6,a6,a4
   148d0:	00f5fe33          	and	t3,a1,a5
   148d4:	00e8f8b3          	and	a7,a7,a4
   148d8:	8ff5                	and	a5,a5,a3
   148da:	91fd                	srli	a1,a1,0x3f
   148dc:	92fd                	srli	a3,a3,0x3f
   148de:	02e80063          	beq	a6,a4,148fe <__eqtf2+0x48>
   148e2:	00e88663          	beq	a7,a4,148ee <__eqtf2+0x38>
   148e6:	4505                	li	a0,1
   148e8:	03180463          	beq	a6,a7,14910 <__eqtf2+0x5a>
   148ec:	8082                	ret
   148ee:	8e5d                	or	a2,a2,a5
   148f0:	c609                	beqz	a2,148fa <__eqtf2+0x44>
   148f2:	93bd                	srli	a5,a5,0x2f
   148f4:	e399                	bnez	a5,148fa <__eqtf2+0x44>
   148f6:	00186073          	csrsi	fflags,16
   148fa:	4505                	li	a0,1
   148fc:	8082                	ret
   148fe:	00ae6733          	or	a4,t3,a0
   14902:	e71d                	bnez	a4,14930 <__eqtf2+0x7a>
   14904:	4505                	li	a0,1
   14906:	ff0893e3          	bne	a7,a6,148ec <__eqtf2+0x36>
   1490a:	00c7e733          	or	a4,a5,a2
   1490e:	f375                	bnez	a4,148f2 <__eqtf2+0x3c>
   14910:	4505                	li	a0,1
   14912:	fcfe1de3          	bne	t3,a5,148ec <__eqtf2+0x36>
   14916:	fcc31be3          	bne	t1,a2,148ec <__eqtf2+0x36>
   1491a:	4501                	li	a0,0
   1491c:	fcd588e3          	beq	a1,a3,148ec <__eqtf2+0x36>
   14920:	4505                	li	a0,1
   14922:	fc0815e3          	bnez	a6,148ec <__eqtf2+0x36>
   14926:	006e6e33          	or	t3,t3,t1
   1492a:	01c03533          	snez	a0,t3
   1492e:	8082                	ret
   14930:	02fe5e13          	srli	t3,t3,0x2f
   14934:	fc0e01e3          	beqz	t3,148f6 <__eqtf2+0x40>
   14938:	4505                	li	a0,1
   1493a:	fb0899e3          	bne	a7,a6,148ec <__eqtf2+0x36>
   1493e:	8e5d                	or	a2,a2,a5
   14940:	fa4d                	bnez	a2,148f2 <__eqtf2+0x3c>
   14942:	8082                	ret

0000000000014944 <__multf3>:
   14944:	7159                	addi	sp,sp,-112
   14946:	f0a2                	sd	s0,96(sp)
   14948:	e8ca                	sd	s2,80(sp)
   1494a:	ec66                	sd	s9,24(sp)
   1494c:	f486                	sd	ra,104(sp)
   1494e:	eca6                	sd	s1,88(sp)
   14950:	e4ce                	sd	s3,72(sp)
   14952:	e0d2                	sd	s4,64(sp)
   14954:	fc56                	sd	s5,56(sp)
   14956:	f85a                	sd	s6,48(sp)
   14958:	f45e                	sd	s7,40(sp)
   1495a:	f062                	sd	s8,32(sp)
   1495c:	e86a                	sd	s10,16(sp)
   1495e:	e46e                	sd	s11,8(sp)
   14960:	842a                	mv	s0,a0
   14962:	8cb2                	mv	s9,a2
   14964:	8936                	mv	s2,a3
   14966:	00202a73          	frrm	s4
   1496a:	6721                	lui	a4,0x8
   1496c:	0305d793          	srli	a5,a1,0x30
   14970:	177d                	addi	a4,a4,-1
   14972:	01059a93          	slli	s5,a1,0x10
   14976:	8ff9                	and	a5,a5,a4
   14978:	2a01                	sext.w	s4,s4
   1497a:	010ada93          	srli	s5,s5,0x10
   1497e:	03f5dc13          	srli	s8,a1,0x3f
   14982:	38078063          	beqz	a5,14d02 <__multf3+0x3be>
   14986:	0007881b          	sext.w	a6,a5
   1498a:	30e78a63          	beq	a5,a4,14c9e <__multf3+0x35a>
   1498e:	0a8e                	slli	s5,s5,0x3
   14990:	03d55713          	srli	a4,a0,0x3d
   14994:	01576733          	or	a4,a4,s5
   14998:	7871                	lui	a6,0xffffc
   1499a:	4a85                	li	s5,1
   1499c:	1ace                	slli	s5,s5,0x33
   1499e:	0805                	addi	a6,a6,1
   149a0:	01576ab3          	or	s5,a4,s5
   149a4:	00351b93          	slli	s7,a0,0x3
   149a8:	01078db3          	add	s11,a5,a6
   149ac:	4481                	li	s1,0
   149ae:	4d01                	li	s10,0
   149b0:	4981                	li	s3,0
   149b2:	6721                	lui	a4,0x8
   149b4:	03095693          	srli	a3,s2,0x30
   149b8:	fff70793          	addi	a5,a4,-1 # 7fff <exit-0x8121>
   149bc:	01091413          	slli	s0,s2,0x10
   149c0:	8efd                	and	a3,a3,a5
   149c2:	8b66                	mv	s6,s9
   149c4:	8041                	srli	s0,s0,0x10
   149c6:	03f95913          	srli	s2,s2,0x3f
   149ca:	2e068463          	beqz	a3,14cb2 <__multf3+0x36e>
   149ce:	0006851b          	sext.w	a0,a3
   149d2:	04f68163          	beq	a3,a5,14a14 <__multf3+0xd0>
   149d6:	040e                	slli	s0,s0,0x3
   149d8:	03dcd793          	srli	a5,s9,0x3d
   149dc:	7571                	lui	a0,0xffffc
   149de:	8fc1                	or	a5,a5,s0
   149e0:	0505                	addi	a0,a0,1
   149e2:	4405                	li	s0,1
   149e4:	9536                	add	a0,a0,a3
   149e6:	144e                	slli	s0,s0,0x33
   149e8:	8c5d                	or	s0,s0,a5
   149ea:	956e                	add	a0,a0,s11
   149ec:	012c47b3          	xor	a5,s8,s2
   149f0:	4729                	li	a4,10
   149f2:	003c9b13          	slli	s6,s9,0x3
   149f6:	4581                	li	a1,0
   149f8:	863e                	mv	a2,a5
   149fa:	00150813          	addi	a6,a0,1 # ffffffffffffc001 <__BSS_END__+0xfffffffffffe3439>
   149fe:	02975c63          	bge	a4,s1,14a36 <__multf3+0xf2>
   14a02:	47ad                	li	a5,11
   14a04:	8662                	mv	a2,s8
   14a06:	0af49763          	bne	s1,a5,14ab4 <__multf3+0x170>
   14a0a:	864a                	mv	a2,s2
   14a0c:	8aa2                	mv	s5,s0
   14a0e:	8bda                	mv	s7,s6
   14a10:	8d2e                	mv	s10,a1
   14a12:	a04d                	j	14ab4 <__multf3+0x170>
   14a14:	008ce7b3          	or	a5,s9,s0
   14a18:	956e                	add	a0,a0,s11
   14a1a:	e7b5                	bnez	a5,14a86 <__multf3+0x142>
   14a1c:	012c47b3          	xor	a5,s8,s2
   14a20:	0024e493          	ori	s1,s1,2
   14a24:	45a9                	li	a1,10
   14a26:	863e                	mv	a2,a5
   14a28:	00ed8833          	add	a6,s11,a4
   14a2c:	4401                	li	s0,0
   14a2e:	4b01                	li	s6,0
   14a30:	3a95cd63          	blt	a1,s1,14dea <__multf3+0x4a6>
   14a34:	4589                	li	a1,2
   14a36:	4709                	li	a4,2
   14a38:	06974863          	blt	a4,s1,14aa8 <__multf3+0x164>
   14a3c:	14fd                	addi	s1,s1,-1
   14a3e:	4685                	li	a3,1
   14a40:	0896ee63          	bltu	a3,s1,14adc <__multf3+0x198>
   14a44:	24e58763          	beq	a1,a4,14c92 <__multf3+0x34e>
   14a48:	4785                	li	a5,1
   14a4a:	2ef59f63          	bne	a1,a5,14d48 <__multf3+0x404>
   14a4e:	87b2                	mv	a5,a2
   14a50:	4681                	li	a3,0
   14a52:	4401                	li	s0,0
   14a54:	4501                	li	a0,0
   14a56:	07be                	slli	a5,a5,0xf
   14a58:	01041593          	slli	a1,s0,0x10
   14a5c:	8fd5                	or	a5,a5,a3
   14a5e:	17c2                	slli	a5,a5,0x30
   14a60:	81c1                	srli	a1,a1,0x10
   14a62:	8ddd                	or	a1,a1,a5
   14a64:	44099963          	bnez	s3,14eb6 <__multf3+0x572>
   14a68:	70a6                	ld	ra,104(sp)
   14a6a:	7406                	ld	s0,96(sp)
   14a6c:	64e6                	ld	s1,88(sp)
   14a6e:	6946                	ld	s2,80(sp)
   14a70:	69a6                	ld	s3,72(sp)
   14a72:	6a06                	ld	s4,64(sp)
   14a74:	7ae2                	ld	s5,56(sp)
   14a76:	7b42                	ld	s6,48(sp)
   14a78:	7ba2                	ld	s7,40(sp)
   14a7a:	7c02                	ld	s8,32(sp)
   14a7c:	6ce2                	ld	s9,24(sp)
   14a7e:	6d42                	ld	s10,16(sp)
   14a80:	6da2                	ld	s11,8(sp)
   14a82:	6165                	addi	sp,sp,112
   14a84:	8082                	ret
   14a86:	02f45793          	srli	a5,s0,0x2f
   14a8a:	8b85                	andi	a5,a5,1
   14a8c:	0034e493          	ori	s1,s1,3
   14a90:	e391                	bnez	a5,14a94 <__multf3+0x150>
   14a92:	49c1                	li	s3,16
   14a94:	65a1                	lui	a1,0x8
   14a96:	012c47b3          	xor	a5,s8,s2
   14a9a:	4729                	li	a4,10
   14a9c:	00bd8833          	add	a6,s11,a1
   14aa0:	863e                	mv	a2,a5
   14aa2:	458d                	li	a1,3
   14aa4:	34974463          	blt	a4,s1,14dec <__multf3+0x4a8>
   14aa8:	4705                	li	a4,1
   14aaa:	00971733          	sll	a4,a4,s1
   14aae:	53077693          	andi	a3,a4,1328
   14ab2:	ce91                	beqz	a3,14ace <__multf3+0x18a>
   14ab4:	4789                	li	a5,2
   14ab6:	1cfd0e63          	beq	s10,a5,14c92 <__multf3+0x34e>
   14aba:	478d                	li	a5,3
   14abc:	4efd0f63          	beq	s10,a5,14fba <__multf3+0x676>
   14ac0:	85ea                	mv	a1,s10
   14ac2:	4785                	li	a5,1
   14ac4:	8456                	mv	s0,s5
   14ac6:	8b5e                	mv	s6,s7
   14ac8:	f8f583e3          	beq	a1,a5,14a4e <__multf3+0x10a>
   14acc:	acb5                	j	14d48 <__multf3+0x404>
   14ace:	24077693          	andi	a3,a4,576
   14ad2:	48069b63          	bnez	a3,14f68 <__multf3+0x624>
   14ad6:	08877713          	andi	a4,a4,136
   14ada:	fb05                	bnez	a4,14a0a <__multf3+0xc6>
   14adc:	577d                	li	a4,-1
   14ade:	9301                	srli	a4,a4,0x20
   14ae0:	00ebf6b3          	and	a3,s7,a4
   14ae4:	020bd493          	srli	s1,s7,0x20
   14ae8:	020b5313          	srli	t1,s6,0x20
   14aec:	00eb7733          	and	a4,s6,a4
   14af0:	02d703b3          	mul	t2,a4,a3
   14af4:	017a8eb3          	add	t4,s5,s7
   14af8:	016408b3          	add	a7,s0,s6
   14afc:	017ebf33          	sltu	t5,t4,s7
   14b00:	0168bfb3          	sltu	t6,a7,s6
   14b04:	8bfa                	mv	s7,t5
   14b06:	8b7e                	mv	s6,t6
   14b08:	02e48733          	mul	a4,s1,a4
   14b0c:	0203d593          	srli	a1,t2,0x20
   14b10:	02d306b3          	mul	a3,t1,a3
   14b14:	96ba                	add	a3,a3,a4
   14b16:	95b6                	add	a1,a1,a3
   14b18:	026484b3          	mul	s1,s1,t1
   14b1c:	00e5f563          	bgeu	a1,a4,14b26 <__multf3+0x1e2>
   14b20:	4705                	li	a4,1
   14b22:	1702                	slli	a4,a4,0x20
   14b24:	94ba                	add	s1,s1,a4
   14b26:	577d                	li	a4,-1
   14b28:	9301                	srli	a4,a4,0x20
   14b2a:	00eef6b3          	and	a3,t4,a4
   14b2e:	00e8f333          	and	t1,a7,a4
   14b32:	020ed913          	srli	s2,t4,0x20
   14b36:	0208d293          	srli	t0,a7,0x20
   14b3a:	02d30c33          	mul	s8,t1,a3
   14b3e:	00e5fe33          	and	t3,a1,a4
   14b42:	1e02                	slli	t3,t3,0x20
   14b44:	00e3f733          	and	a4,t2,a4
   14b48:	9e3a                	add	t3,t3,a4
   14b4a:	9181                	srli	a1,a1,0x20
   14b4c:	95a6                	add	a1,a1,s1
   14b4e:	02690333          	mul	t1,s2,t1
   14b52:	020c5713          	srli	a4,s8,0x20
   14b56:	02d286b3          	mul	a3,t0,a3
   14b5a:	969a                	add	a3,a3,t1
   14b5c:	9736                	add	a4,a4,a3
   14b5e:	02590933          	mul	s2,s2,t0
   14b62:	00677563          	bgeu	a4,t1,14b6c <__multf3+0x228>
   14b66:	4685                	li	a3,1
   14b68:	1682                	slli	a3,a3,0x20
   14b6a:	9936                	add	s2,s2,a3
   14b6c:	56fd                	li	a3,-1
   14b6e:	9281                	srli	a3,a3,0x20
   14b70:	020ad493          	srli	s1,s5,0x20
   14b74:	02045c93          	srli	s9,s0,0x20
   14b78:	00dafab3          	and	s5,s5,a3
   14b7c:	8c75                	and	s0,s0,a3
   14b7e:	028a83b3          	mul	t2,s5,s0
   14b82:	00d772b3          	and	t0,a4,a3
   14b86:	1282                	slli	t0,t0,0x20
   14b88:	00dc7c33          	and	s8,s8,a3
   14b8c:	9301                	srli	a4,a4,0x20
   14b8e:	92e2                	add	t0,t0,s8
   14b90:	02848433          	mul	s0,s1,s0
   14b94:	0203d313          	srli	t1,t2,0x20
   14b98:	035c8ab3          	mul	s5,s9,s5
   14b9c:	9aa2                	add	s5,s5,s0
   14b9e:	9356                	add	t1,t1,s5
   14ba0:	039484b3          	mul	s1,s1,s9
   14ba4:	00837563          	bgeu	t1,s0,14bae <__multf3+0x26a>
   14ba8:	4685                	li	a3,1
   14baa:	1682                	slli	a3,a3,0x20
   14bac:	94b6                	add	s1,s1,a3
   14bae:	92ae                	add	t0,t0,a1
   14bb0:	00b2b6b3          	sltu	a3,t0,a1
   14bb4:	9736                	add	a4,a4,a3
   14bb6:	41600b33          	neg	s6,s6
   14bba:	01270433          	add	s0,a4,s2
   14bbe:	01db7b33          	and	s6,s6,t4
   14bc2:	41700bb3          	neg	s7,s7
   14bc6:	5efd                	li	t4,-1
   14bc8:	9b22                	add	s6,s6,s0
   14bca:	020ede93          	srli	t4,t4,0x20
   14bce:	01ff7f33          	and	t5,t5,t6
   14bd2:	011bfbb3          	and	s7,s7,a7
   14bd6:	00d436b3          	sltu	a3,s0,a3
   14bda:	9bda                	add	s7,s7,s6
   14bdc:	01d37733          	and	a4,t1,t4
   14be0:	96fa                	add	a3,a3,t5
   14be2:	41c28fb3          	sub	t6,t0,t3
   14be6:	008b3f33          	sltu	t5,s6,s0
   14bea:	01d3f3b3          	and	t2,t2,t4
   14bee:	40bb88b3          	sub	a7,s7,a1
   14bf2:	96fa                	add	a3,a3,t5
   14bf4:	02035313          	srli	t1,t1,0x20
   14bf8:	1702                	slli	a4,a4,0x20
   14bfa:	016bbeb3          	sltu	t4,s7,s6
   14bfe:	01f2bf33          	sltu	t5,t0,t6
   14c02:	971e                	add	a4,a4,t2
   14c04:	9326                	add	t1,t1,s1
   14c06:	011bb3b3          	sltu	t2,s7,a7
   14c0a:	96f6                	add	a3,a3,t4
   14c0c:	41e888b3          	sub	a7,a7,t5
   14c10:	01f2f463          	bgeu	t0,t6,14c18 <__multf3+0x2d4>
   14c14:	3b758163          	beq	a1,s7,14fb6 <__multf3+0x672>
   14c18:	40ef8f33          	sub	t5,t6,a4
   14c1c:	406885b3          	sub	a1,a7,t1
   14c20:	01efbeb3          	sltu	t4,t6,t5
   14c24:	969a                	add	a3,a3,t1
   14c26:	00b8b8b3          	sltu	a7,a7,a1
   14c2a:	41d70333          	sub	t1,a4,t4
   14c2e:	01eff663          	bgeu	t6,t5,14c3a <__multf3+0x2f6>
   14c32:	0015be93          	seqz	t4,a1
   14c36:	011ee8b3          	or	a7,t4,a7
   14c3a:	959a                	add	a1,a1,t1
   14c3c:	00e5b433          	sltu	s0,a1,a4
   14c40:	9436                	add	s0,s0,a3
   14c42:	40740433          	sub	s0,s0,t2
   14c46:	41140433          	sub	s0,s0,a7
   14c4a:	00df1b13          	slli	s6,t5,0xd
   14c4e:	0436                	slli	s0,s0,0xd
   14c50:	01cb6b33          	or	s6,s6,t3
   14c54:	033f5713          	srli	a4,t5,0x33
   14c58:	03445693          	srli	a3,s0,0x34
   14c5c:	01603b33          	snez	s6,s6
   14c60:	0335d893          	srli	a7,a1,0x33
   14c64:	00eb6b33          	or	s6,s6,a4
   14c68:	05b6                	slli	a1,a1,0xd
   14c6a:	0016f713          	andi	a4,a3,1
   14c6e:	01146433          	or	s0,s0,a7
   14c72:	00bb6b33          	or	s6,s6,a1
   14c76:	cb79                	beqz	a4,14d4c <__multf3+0x408>
   14c78:	001b5713          	srli	a4,s6,0x1
   14c7c:	001b7b13          	andi	s6,s6,1
   14c80:	03f41693          	slli	a3,s0,0x3f
   14c84:	01676733          	or	a4,a4,s6
   14c88:	00d76b33          	or	s6,a4,a3
   14c8c:	8005                	srli	s0,s0,0x1
   14c8e:	8542                	mv	a0,a6
   14c90:	a875                	j	14d4c <__multf3+0x408>
   14c92:	66a1                	lui	a3,0x8
   14c94:	87b2                	mv	a5,a2
   14c96:	16fd                	addi	a3,a3,-1
   14c98:	4401                	li	s0,0
   14c9a:	4501                	li	a0,0
   14c9c:	bb6d                	j	14a56 <__multf3+0x112>
   14c9e:	00aaebb3          	or	s7,s5,a0
   14ca2:	100b9363          	bnez	s7,14da8 <__multf3+0x464>
   14ca6:	4a81                	li	s5,0
   14ca8:	44a1                	li	s1,8
   14caa:	8dc2                	mv	s11,a6
   14cac:	4d09                	li	s10,2
   14cae:	4981                	li	s3,0
   14cb0:	b309                	j	149b2 <__multf3+0x6e>
   14cb2:	008ce7b3          	or	a5,s9,s0
   14cb6:	10078b63          	beqz	a5,14dcc <__multf3+0x488>
   14cba:	22040363          	beqz	s0,14ee0 <__multf3+0x59c>
   14cbe:	8522                	mv	a0,s0
   14cc0:	064010ef          	jal	ra,15d24 <__clzdi2>
   14cc4:	0005071b          	sext.w	a4,a0
   14cc8:	ff15079b          	addiw	a5,a0,-15
   14ccc:	03d00693          	li	a3,61
   14cd0:	00378b1b          	addiw	s6,a5,3
   14cd4:	40f687bb          	subw	a5,a3,a5
   14cd8:	01641433          	sll	s0,s0,s6
   14cdc:	00fcd7b3          	srl	a5,s9,a5
   14ce0:	8c5d                	or	s0,s0,a5
   14ce2:	016c9b33          	sll	s6,s9,s6
   14ce6:	7571                	lui	a0,0xffffc
   14ce8:	0545                	addi	a0,a0,17
   14cea:	8d19                	sub	a0,a0,a4
   14cec:	956e                	add	a0,a0,s11
   14cee:	012c47b3          	xor	a5,s8,s2
   14cf2:	4729                	li	a4,10
   14cf4:	4581                	li	a1,0
   14cf6:	863e                	mv	a2,a5
   14cf8:	00150813          	addi	a6,a0,1 # ffffffffffffc001 <__BSS_END__+0xfffffffffffe3439>
   14cfc:	d09743e3          	blt	a4,s1,14a02 <__multf3+0xbe>
   14d00:	bb1d                	j	14a36 <__multf3+0xf2>
   14d02:	00aaebb3          	or	s7,s5,a0
   14d06:	0a0b8d63          	beqz	s7,14dc0 <__multf3+0x47c>
   14d0a:	1a0a8963          	beqz	s5,14ebc <__multf3+0x578>
   14d0e:	8556                	mv	a0,s5
   14d10:	014010ef          	jal	ra,15d24 <__clzdi2>
   14d14:	0005071b          	sext.w	a4,a0
   14d18:	ff15079b          	addiw	a5,a0,-15
   14d1c:	03d00693          	li	a3,61
   14d20:	00378b9b          	addiw	s7,a5,3
   14d24:	40f687bb          	subw	a5,a3,a5
   14d28:	017a9ab3          	sll	s5,s5,s7
   14d2c:	00f457b3          	srl	a5,s0,a5
   14d30:	0157eab3          	or	s5,a5,s5
   14d34:	01741bb3          	sll	s7,s0,s7
   14d38:	7871                	lui	a6,0xffffc
   14d3a:	0845                	addi	a6,a6,17
   14d3c:	40e80db3          	sub	s11,a6,a4
   14d40:	4481                	li	s1,0
   14d42:	4d01                	li	s10,0
   14d44:	4981                	li	s3,0
   14d46:	b1b5                	j	149b2 <__multf3+0x6e>
   14d48:	87b2                	mv	a5,a2
   14d4a:	8542                	mv	a0,a6
   14d4c:	6711                	lui	a4,0x4
   14d4e:	177d                	addi	a4,a4,-1
   14d50:	972a                	add	a4,a4,a0
   14d52:	0ae05563          	blez	a4,14dfc <__multf3+0x4b8>
   14d56:	007b7693          	andi	a3,s6,7
   14d5a:	ca99                	beqz	a3,14d70 <__multf3+0x42c>
   14d5c:	4689                	li	a3,2
   14d5e:	0019e993          	ori	s3,s3,1
   14d62:	2ada0263          	beq	s4,a3,15006 <__multf3+0x6c2>
   14d66:	468d                	li	a3,3
   14d68:	22da0e63          	beq	s4,a3,14fa4 <__multf3+0x660>
   14d6c:	220a0063          	beqz	s4,14f8c <__multf3+0x648>
   14d70:	03445693          	srli	a3,s0,0x34
   14d74:	8a85                	andi	a3,a3,1
   14d76:	c699                	beqz	a3,14d84 <__multf3+0x440>
   14d78:	577d                	li	a4,-1
   14d7a:	1752                	slli	a4,a4,0x34
   14d7c:	177d                	addi	a4,a4,-1
   14d7e:	8c79                	and	s0,s0,a4
   14d80:	6711                	lui	a4,0x4
   14d82:	972a                	add	a4,a4,a0
   14d84:	66a1                	lui	a3,0x8
   14d86:	ffe68593          	addi	a1,a3,-2 # 7ffe <exit-0x8122>
   14d8a:	1ce5c063          	blt	a1,a4,14f4a <__multf3+0x606>
   14d8e:	16fd                	addi	a3,a3,-1
   14d90:	8ef9                	and	a3,a3,a4
   14d92:	03d41513          	slli	a0,s0,0x3d
   14d96:	003b5b13          	srli	s6,s6,0x3
   14d9a:	0436                	slli	s0,s0,0xd
   14d9c:	16c2                	slli	a3,a3,0x30
   14d9e:	01656533          	or	a0,a0,s6
   14da2:	8041                	srli	s0,s0,0x10
   14da4:	92c1                	srli	a3,a3,0x30
   14da6:	b945                	j	14a56 <__multf3+0x112>
   14da8:	02fad993          	srli	s3,s5,0x2f
   14dac:	0019c993          	xori	s3,s3,1
   14db0:	0019f993          	andi	s3,s3,1
   14db4:	0992                	slli	s3,s3,0x4
   14db6:	8baa                	mv	s7,a0
   14db8:	44b1                	li	s1,12
   14dba:	8dc2                	mv	s11,a6
   14dbc:	4d0d                	li	s10,3
   14dbe:	bed5                	j	149b2 <__multf3+0x6e>
   14dc0:	4a81                	li	s5,0
   14dc2:	4491                	li	s1,4
   14dc4:	4d81                	li	s11,0
   14dc6:	4d05                	li	s10,1
   14dc8:	4981                	li	s3,0
   14dca:	b6e5                	j	149b2 <__multf3+0x6e>
   14dcc:	856e                	mv	a0,s11
   14dce:	012c47b3          	xor	a5,s8,s2
   14dd2:	0014e493          	ori	s1,s1,1
   14dd6:	4729                	li	a4,10
   14dd8:	4401                	li	s0,0
   14dda:	4b01                	li	s6,0
   14ddc:	4585                	li	a1,1
   14dde:	863e                	mv	a2,a5
   14de0:	00150813          	addi	a6,a0,1
   14de4:	c0974fe3          	blt	a4,s1,14a02 <__multf3+0xbe>
   14de8:	b1b9                	j	14a36 <__multf3+0xf2>
   14dea:	4589                	li	a1,2
   14dec:	47bd                	li	a5,15
   14dee:	c0f49ae3          	bne	s1,a5,14a02 <__multf3+0xbe>
   14df2:	4405                	li	s0,1
   14df4:	4781                	li	a5,0
   14df6:	143e                	slli	s0,s0,0x2f
   14df8:	4501                	li	a0,0
   14dfa:	b9b1                	j	14a56 <__multf3+0x112>
   14dfc:	4685                	li	a3,1
   14dfe:	40e685b3          	sub	a1,a3,a4
   14e02:	10071363          	bnez	a4,14f08 <__multf3+0x5c4>
   14e06:	007b7693          	andi	a3,s6,7
   14e0a:	8722                	mv	a4,s0
   14e0c:	c69d                	beqz	a3,14e3a <__multf3+0x4f6>
   14e0e:	4689                	li	a3,2
   14e10:	0019e993          	ori	s3,s3,1
   14e14:	24da0063          	beq	s4,a3,15054 <__multf3+0x710>
   14e18:	468d                	li	a3,3
   14e1a:	22da0363          	beq	s4,a3,15040 <__multf3+0x6fc>
   14e1e:	000a1e63          	bnez	s4,14e3a <__multf3+0x4f6>
   14e22:	00fb7693          	andi	a3,s6,15
   14e26:	4511                	li	a0,4
   14e28:	00a68963          	beq	a3,a0,14e3a <__multf3+0x4f6>
   14e2c:	ffcb3713          	sltiu	a4,s6,-4
   14e30:	00174713          	xori	a4,a4,1
   14e34:	1702                	slli	a4,a4,0x20
   14e36:	9301                	srli	a4,a4,0x20
   14e38:	9722                	add	a4,a4,s0
   14e3a:	9351                	srli	a4,a4,0x34
   14e3c:	00174713          	xori	a4,a4,1
   14e40:	8b05                	andi	a4,a4,1
   14e42:	0005869b          	sext.w	a3,a1
   14e46:	04000593          	li	a1,64
   14e4a:	9d95                	subw	a1,a1,a3
   14e4c:	00b41533          	sll	a0,s0,a1
   14e50:	00db5833          	srl	a6,s6,a3
   14e54:	00bb15b3          	sll	a1,s6,a1
   14e58:	00b035b3          	snez	a1,a1
   14e5c:	01056533          	or	a0,a0,a6
   14e60:	8d4d                	or	a0,a0,a1
   14e62:	00757593          	andi	a1,a0,7
   14e66:	00d456b3          	srl	a3,s0,a3
   14e6a:	c595                	beqz	a1,14e96 <__multf3+0x552>
   14e6c:	4589                	li	a1,2
   14e6e:	0019e993          	ori	s3,s3,1
   14e72:	1eba0d63          	beq	s4,a1,1506c <__multf3+0x728>
   14e76:	458d                	li	a1,3
   14e78:	1eba0163          	beq	s4,a1,1505a <__multf3+0x716>
   14e7c:	000a1d63          	bnez	s4,14e96 <__multf3+0x552>
   14e80:	00f57613          	andi	a2,a0,15
   14e84:	4591                	li	a1,4
   14e86:	00b60863          	beq	a2,a1,14e96 <__multf3+0x552>
   14e8a:	00450613          	addi	a2,a0,4
   14e8e:	00a63533          	sltu	a0,a2,a0
   14e92:	96aa                	add	a3,a3,a0
   14e94:	8532                	mv	a0,a2
   14e96:	4805                	li	a6,1
   14e98:	03381613          	slli	a2,a6,0x33
   14e9c:	8e75                	and	a2,a2,a3
   14e9e:	18060863          	beqz	a2,1502e <__multf3+0x6ea>
   14ea2:	0019e993          	ori	s3,s3,1
   14ea6:	16071e63          	bnez	a4,15022 <__multf3+0x6de>
   14eaa:	03f79593          	slli	a1,a5,0x3f
   14eae:	1842                	slli	a6,a6,0x30
   14eb0:	4501                	li	a0,0
   14eb2:	0105e5b3          	or	a1,a1,a6
   14eb6:	0019a073          	csrs	fflags,s3
   14eba:	b67d                	j	14a68 <__multf3+0x124>
   14ebc:	669000ef          	jal	ra,15d24 <__clzdi2>
   14ec0:	0405071b          	addiw	a4,a0,64
   14ec4:	ff170693          	addi	a3,a4,-15 # 3ff1 <exit-0xc12f>
   14ec8:	03c00613          	li	a2,60
   14ecc:	0006879b          	sext.w	a5,a3
   14ed0:	e4d656e3          	bge	a2,a3,14d1c <__multf3+0x3d8>
   14ed4:	fc37879b          	addiw	a5,a5,-61
   14ed8:	4b81                	li	s7,0
   14eda:	00f41ab3          	sll	s5,s0,a5
   14ede:	bda9                	j	14d38 <__multf3+0x3f4>
   14ee0:	8566                	mv	a0,s9
   14ee2:	643000ef          	jal	ra,15d24 <__clzdi2>
   14ee6:	0405071b          	addiw	a4,a0,64
   14eea:	ff170693          	addi	a3,a4,-15
   14eee:	03c00613          	li	a2,60
   14ef2:	0006879b          	sext.w	a5,a3
   14ef6:	dcd65be3          	bge	a2,a3,14ccc <__multf3+0x388>
   14efa:	fc37879b          	addiw	a5,a5,-61
   14efe:	00fc97b3          	sll	a5,s9,a5
   14f02:	843e                	mv	s0,a5
   14f04:	4b01                	li	s6,0
   14f06:	b3c5                	j	14ce6 <__multf3+0x3a2>
   14f08:	07400713          	li	a4,116
   14f0c:	0ab75e63          	bge	a4,a1,14fc8 <__multf3+0x684>
   14f10:	008b6533          	or	a0,s6,s0
   14f14:	cd09                	beqz	a0,14f2e <__multf3+0x5ea>
   14f16:	4709                	li	a4,2
   14f18:	0019e993          	ori	s3,s3,1
   14f1c:	8532                	mv	a0,a2
   14f1e:	00ea0863          	beq	s4,a4,14f2e <__multf3+0x5ea>
   14f22:	470d                	li	a4,3
   14f24:	4501                	li	a0,0
   14f26:	00ea1463          	bne	s4,a4,14f2e <__multf3+0x5ea>
   14f2a:	40c68533          	sub	a0,a3,a2
   14f2e:	0029e993          	ori	s3,s3,2
   14f32:	4701                	li	a4,0
   14f34:	4401                	li	s0,0
   14f36:	01041593          	slli	a1,s0,0x10
   14f3a:	1742                	slli	a4,a4,0x30
   14f3c:	81c1                	srli	a1,a1,0x10
   14f3e:	17fe                	slli	a5,a5,0x3f
   14f40:	8dd9                	or	a1,a1,a4
   14f42:	8ddd                	or	a1,a1,a5
   14f44:	0019a073          	csrs	fflags,s3
   14f48:	b605                	j	14a68 <__multf3+0x124>
   14f4a:	4709                	li	a4,2
   14f4c:	02ea0663          	beq	s4,a4,14f78 <__multf3+0x634>
   14f50:	470d                	li	a4,3
   14f52:	02ea0b63          	beq	s4,a4,14f88 <__multf3+0x644>
   14f56:	020a0263          	beqz	s4,14f7a <__multf3+0x636>
   14f5a:	547d                	li	s0,-1
   14f5c:	872e                	mv	a4,a1
   14f5e:	8041                	srli	s0,s0,0x10
   14f60:	557d                	li	a0,-1
   14f62:	0059e993          	ori	s3,s3,5
   14f66:	bfc1                	j	14f36 <__multf3+0x5f2>
   14f68:	0ffff5b7          	lui	a1,0xffff
   14f6c:	4501                	li	a0,0
   14f6e:	158e                	slli	a1,a1,0x23
   14f70:	49c1                	li	s3,16
   14f72:	0019a073          	csrs	fflags,s3
   14f76:	bccd                	j	14a68 <__multf3+0x124>
   14f78:	d26d                	beqz	a2,14f5a <__multf3+0x616>
   14f7a:	fff68713          	addi	a4,a3,-1
   14f7e:	4401                	li	s0,0
   14f80:	4501                	li	a0,0
   14f82:	0059e993          	ori	s3,s3,5
   14f86:	bf45                	j	14f36 <__multf3+0x5f2>
   14f88:	fa69                	bnez	a2,14f5a <__multf3+0x616>
   14f8a:	bfc5                	j	14f7a <__multf3+0x636>
   14f8c:	00fb7693          	andi	a3,s6,15
   14f90:	4591                	li	a1,4
   14f92:	dcb68fe3          	beq	a3,a1,14d70 <__multf3+0x42c>
   14f96:	004b0693          	addi	a3,s6,4
   14f9a:	0166bb33          	sltu	s6,a3,s6
   14f9e:	945a                	add	s0,s0,s6
   14fa0:	8b36                	mv	s6,a3
   14fa2:	b3f9                	j	14d70 <__multf3+0x42c>
   14fa4:	dc0616e3          	bnez	a2,14d70 <__multf3+0x42c>
   14fa8:	008b0693          	addi	a3,s6,8
   14fac:	0166bb33          	sltu	s6,a3,s6
   14fb0:	945a                	add	s0,s0,s6
   14fb2:	8b36                	mv	s6,a3
   14fb4:	bb75                	j	14d70 <__multf3+0x42c>
   14fb6:	4385                	li	t2,1
   14fb8:	b185                	j	14c18 <__multf3+0x2d4>
   14fba:	66a1                	lui	a3,0x8
   14fbc:	4405                	li	s0,1
   14fbe:	4781                	li	a5,0
   14fc0:	16fd                	addi	a3,a3,-1
   14fc2:	143e                	slli	s0,s0,0x2f
   14fc4:	4501                	li	a0,0
   14fc6:	bc41                	j	14a56 <__multf3+0x112>
   14fc8:	03f00713          	li	a4,63
   14fcc:	0005869b          	sext.w	a3,a1
   14fd0:	0ab75163          	bge	a4,a1,15072 <__multf3+0x72e>
   14fd4:	fc06871b          	addiw	a4,a3,-64
   14fd8:	04000513          	li	a0,64
   14fdc:	00e45733          	srl	a4,s0,a4
   14fe0:	00a58a63          	beq	a1,a0,14ff4 <__multf3+0x6b0>
   14fe4:	08000593          	li	a1,128
   14fe8:	40d586bb          	subw	a3,a1,a3
   14fec:	00d416b3          	sll	a3,s0,a3
   14ff0:	00db6b33          	or	s6,s6,a3
   14ff4:	01603533          	snez	a0,s6
   14ff8:	8d59                	or	a0,a0,a4
   14ffa:	00757713          	andi	a4,a0,7
   14ffe:	c719                	beqz	a4,1500c <__multf3+0x6c8>
   15000:	4705                	li	a4,1
   15002:	4681                	li	a3,0
   15004:	b5a5                	j	14e6c <__multf3+0x528>
   15006:	d60605e3          	beqz	a2,14d70 <__multf3+0x42c>
   1500a:	bf79                	j	14fa8 <__multf3+0x664>
   1500c:	810d                	srli	a0,a0,0x3
   1500e:	4401                	li	s0,0
   15010:	0019f713          	andi	a4,s3,1
   15014:	4681                	li	a3,0
   15016:	a40700e3          	beqz	a4,14a56 <__multf3+0x112>
   1501a:	4701                	li	a4,0
   1501c:	0029e993          	ori	s3,s3,2
   15020:	bf19                	j	14f36 <__multf3+0x5f2>
   15022:	4705                	li	a4,1
   15024:	4401                	li	s0,0
   15026:	4501                	li	a0,0
   15028:	0029e993          	ori	s3,s3,2
   1502c:	b729                	j	14f36 <__multf3+0x5f2>
   1502e:	00d69413          	slli	s0,a3,0xd
   15032:	810d                	srli	a0,a0,0x3
   15034:	16f6                	slli	a3,a3,0x3d
   15036:	8041                	srli	s0,s0,0x10
   15038:	8d55                	or	a0,a0,a3
   1503a:	fb79                	bnez	a4,15010 <__multf3+0x6cc>
   1503c:	4681                	li	a3,0
   1503e:	bc21                	j	14a56 <__multf3+0x112>
   15040:	de061de3          	bnez	a2,14e3a <__multf3+0x4f6>
   15044:	ff8b3713          	sltiu	a4,s6,-8
   15048:	00174713          	xori	a4,a4,1
   1504c:	1702                	slli	a4,a4,0x20
   1504e:	9301                	srli	a4,a4,0x20
   15050:	9722                	add	a4,a4,s0
   15052:	b3e5                	j	14e3a <__multf3+0x4f6>
   15054:	de0603e3          	beqz	a2,14e3a <__multf3+0x4f6>
   15058:	b7f5                	j	15044 <__multf3+0x700>
   1505a:	e2061ee3          	bnez	a2,14e96 <__multf3+0x552>
   1505e:	00850613          	addi	a2,a0,8
   15062:	00a63533          	sltu	a0,a2,a0
   15066:	96aa                	add	a3,a3,a0
   15068:	8532                	mv	a0,a2
   1506a:	b535                	j	14e96 <__multf3+0x552>
   1506c:	e20605e3          	beqz	a2,14e96 <__multf3+0x552>
   15070:	b7fd                	j	1505e <__multf3+0x71a>
   15072:	4705                	li	a4,1
   15074:	bbc9                	j	14e46 <__multf3+0x502>

0000000000015076 <__subtf3>:
   15076:	7179                	addi	sp,sp,-48
   15078:	f406                	sd	ra,40(sp)
   1507a:	f022                	sd	s0,32(sp)
   1507c:	ec26                	sd	s1,24(sp)
   1507e:	e84a                	sd	s2,16(sp)
   15080:	e44e                	sd	s3,8(sp)
   15082:	e052                	sd	s4,0(sp)
   15084:	002029f3          	frrm	s3
   15088:	5efd                	li	t4,-1
   1508a:	010ed813          	srli	a6,t4,0x10
   1508e:	68a1                	lui	a7,0x8
   15090:	0105f7b3          	and	a5,a1,a6
   15094:	18fd                	addi	a7,a7,-1
   15096:	0306d713          	srli	a4,a3,0x30
   1509a:	0106f833          	and	a6,a3,a6
   1509e:	0305d413          	srli	s0,a1,0x30
   150a2:	03d55e13          	srli	t3,a0,0x3d
   150a6:	03d65313          	srli	t1,a2,0x3d
   150aa:	078e                	slli	a5,a5,0x3
   150ac:	080e                	slli	a6,a6,0x3
   150ae:	01177733          	and	a4,a4,a7
   150b2:	03f5d913          	srli	s2,a1,0x3f
   150b6:	2981                	sext.w	s3,s3
   150b8:	00fe65b3          	or	a1,t3,a5
   150bc:	01147433          	and	s0,s0,a7
   150c0:	01036e33          	or	t3,t1,a6
   150c4:	00351f13          	slli	t5,a0,0x3
   150c8:	92fd                	srli	a3,a3,0x3f
   150ca:	00361313          	slli	t1,a2,0x3
   150ce:	1d170b63          	beq	a4,a7,152a4 <__subtf3+0x22e>
   150d2:	0016c693          	xori	a3,a3,1
   150d6:	16d90f63          	beq	s2,a3,15254 <__subtf3+0x1de>
   150da:	40e4083b          	subw	a6,s0,a4
   150de:	1d005c63          	blez	a6,152b6 <__subtf3+0x240>
   150e2:	22070763          	beqz	a4,15310 <__subtf3+0x29a>
   150e6:	67a1                	lui	a5,0x8
   150e8:	17fd                	addi	a5,a5,-1
   150ea:	22f40e63          	beq	s0,a5,15326 <__subtf3+0x2b0>
   150ee:	4785                	li	a5,1
   150f0:	17ce                	slli	a5,a5,0x33
   150f2:	00fe6e33          	or	t3,t3,a5
   150f6:	07400793          	li	a5,116
   150fa:	4107c663          	blt	a5,a6,15506 <__subtf3+0x490>
   150fe:	03f00793          	li	a5,63
   15102:	5907c763          	blt	a5,a6,15690 <__subtf3+0x61a>
   15106:	04000793          	li	a5,64
   1510a:	410787bb          	subw	a5,a5,a6
   1510e:	00fe14b3          	sll	s1,t3,a5
   15112:	01035733          	srl	a4,t1,a6
   15116:	00f317b3          	sll	a5,t1,a5
   1511a:	8cd9                	or	s1,s1,a4
   1511c:	00f037b3          	snez	a5,a5
   15120:	010e5333          	srl	t1,t3,a6
   15124:	8cdd                	or	s1,s1,a5
   15126:	406585b3          	sub	a1,a1,t1
   1512a:	409f04b3          	sub	s1,t5,s1
   1512e:	009f3f33          	sltu	t5,t5,s1
   15132:	41e585b3          	sub	a1,a1,t5
   15136:	0335d793          	srli	a5,a1,0x33
   1513a:	8b85                	andi	a5,a5,1
   1513c:	32078363          	beqz	a5,15462 <__subtf3+0x3ec>
   15140:	00d59a13          	slli	s4,a1,0xd
   15144:	00da5a13          	srli	s4,s4,0xd
   15148:	340a0b63          	beqz	s4,1549e <__subtf3+0x428>
   1514c:	8552                	mv	a0,s4
   1514e:	3d7000ef          	jal	ra,15d24 <__clzdi2>
   15152:	3551                	addiw	a0,a0,-12
   15154:	04000593          	li	a1,64
   15158:	9d89                	subw	a1,a1,a0
   1515a:	00aa1a33          	sll	s4,s4,a0
   1515e:	00b4d5b3          	srl	a1,s1,a1
   15162:	0145e5b3          	or	a1,a1,s4
   15166:	00a49a33          	sll	s4,s1,a0
   1516a:	2e854663          	blt	a0,s0,15456 <__subtf3+0x3e0>
   1516e:	9d01                	subw	a0,a0,s0
   15170:	0015071b          	addiw	a4,a0,1
   15174:	03f00793          	li	a5,63
   15178:	86ba                	mv	a3,a4
   1517a:	4ee7c563          	blt	a5,a4,15664 <__subtf3+0x5ee>
   1517e:	04000793          	li	a5,64
   15182:	9f99                	subw	a5,a5,a4
   15184:	00f594b3          	sll	s1,a1,a5
   15188:	00ea56b3          	srl	a3,s4,a4
   1518c:	00fa17b3          	sll	a5,s4,a5
   15190:	8cd5                	or	s1,s1,a3
   15192:	00f037b3          	snez	a5,a5
   15196:	8cdd                	or	s1,s1,a5
   15198:	00e5d5b3          	srl	a1,a1,a4
   1519c:	00b4e7b3          	or	a5,s1,a1
   151a0:	26078063          	beqz	a5,15400 <__subtf3+0x38a>
   151a4:	0074f793          	andi	a5,s1,7
   151a8:	00149613          	slli	a2,s1,0x1
   151ac:	00159693          	slli	a3,a1,0x1
   151b0:	03f4d713          	srli	a4,s1,0x3f
   151b4:	00767513          	andi	a0,a2,7
   151b8:	96ba                	add	a3,a3,a4
   151ba:	4801                	li	a6,0
   151bc:	c911                	beqz	a0,151d0 <__subtf3+0x15a>
   151be:	4709                	li	a4,2
   151c0:	66e98d63          	beq	s3,a4,1583a <__subtf3+0x7c4>
   151c4:	470d                	li	a4,3
   151c6:	4805                	li	a6,1
   151c8:	6ae98163          	beq	s3,a4,1586a <__subtf3+0x7f4>
   151cc:	68098263          	beqz	s3,15850 <__subtf3+0x7da>
   151d0:	4705                	li	a4,1
   151d2:	03471613          	slli	a2,a4,0x34
   151d6:	8ef1                	and	a3,a3,a2
   151d8:	0016b613          	seqz	a2,a3
   151dc:	4401                	li	s0,0
   151de:	6a078963          	beqz	a5,15890 <__subtf3+0x81a>
   151e2:	4789                	li	a5,2
   151e4:	2ef98d63          	beq	s3,a5,154de <__subtf3+0x468>
   151e8:	478d                	li	a5,3
   151ea:	2ef98f63          	beq	s3,a5,154e8 <__subtf3+0x472>
   151ee:	2c098663          	beqz	s3,154ba <__subtf3+0x444>
   151f2:	4785                	li	a5,1
   151f4:	17ce                	slli	a5,a5,0x33
   151f6:	8fed                	and	a5,a5,a1
   151f8:	4805                	li	a6,1
   151fa:	c219                	beqz	a2,15200 <__subtf3+0x18a>
   151fc:	00286813          	ori	a6,a6,2
   15200:	24078063          	beqz	a5,15440 <__subtf3+0x3ca>
   15204:	6721                	lui	a4,0x8
   15206:	0405                	addi	s0,s0,1
   15208:	177d                	addi	a4,a4,-1
   1520a:	26e40a63          	beq	s0,a4,1547e <__subtf3+0x408>
   1520e:	56fd                	li	a3,-1
   15210:	03369793          	slli	a5,a3,0x33
   15214:	17fd                	addi	a5,a5,-1
   15216:	8fed                	and	a5,a5,a1
   15218:	8c79                	and	s0,s0,a4
   1521a:	03d79513          	slli	a0,a5,0x3d
   1521e:	808d                	srli	s1,s1,0x3
   15220:	838d                	srli	a5,a5,0x3
   15222:	82c1                	srli	a3,a3,0x10
   15224:	1442                	slli	s0,s0,0x30
   15226:	8d45                	or	a0,a0,s1
   15228:	8ff5                	and	a5,a5,a3
   1522a:	9041                	srli	s0,s0,0x30
   1522c:	00197713          	andi	a4,s2,1
   15230:	073e                	slli	a4,a4,0xf
   15232:	01079593          	slli	a1,a5,0x10
   15236:	008767b3          	or	a5,a4,s0
   1523a:	17c2                	slli	a5,a5,0x30
   1523c:	81c1                	srli	a1,a1,0x10
   1523e:	8ddd                	or	a1,a1,a5
   15240:	2e081663          	bnez	a6,1552c <__subtf3+0x4b6>
   15244:	70a2                	ld	ra,40(sp)
   15246:	7402                	ld	s0,32(sp)
   15248:	64e2                	ld	s1,24(sp)
   1524a:	6942                	ld	s2,16(sp)
   1524c:	69a2                	ld	s3,8(sp)
   1524e:	6a02                	ld	s4,0(sp)
   15250:	6145                	addi	sp,sp,48
   15252:	8082                	ret
   15254:	40e4083b          	subw	a6,s0,a4
   15258:	0f005b63          	blez	a6,1534e <__subtf3+0x2d8>
   1525c:	1a070c63          	beqz	a4,15414 <__subtf3+0x39e>
   15260:	65140263          	beq	s0,a7,158a4 <__subtf3+0x82e>
   15264:	4785                	li	a5,1
   15266:	17ce                	slli	a5,a5,0x33
   15268:	00fe6e33          	or	t3,t3,a5
   1526c:	07400793          	li	a5,116
   15270:	3b07c863          	blt	a5,a6,15620 <__subtf3+0x5aa>
   15274:	03f00793          	li	a5,63
   15278:	4b07dc63          	bge	a5,a6,15730 <__subtf3+0x6ba>
   1527c:	fc08079b          	addiw	a5,a6,-64
   15280:	04000713          	li	a4,64
   15284:	00fe57b3          	srl	a5,t3,a5
   15288:	00e80a63          	beq	a6,a4,1529c <__subtf3+0x226>
   1528c:	08000713          	li	a4,128
   15290:	4107073b          	subw	a4,a4,a6
   15294:	00ee1733          	sll	a4,t3,a4
   15298:	00e36333          	or	t1,t1,a4
   1529c:	006034b3          	snez	s1,t1
   152a0:	8cdd                	or	s1,s1,a5
   152a2:	a659                	j	15628 <__subtf3+0x5b2>
   152a4:	006e67b3          	or	a5,t3,t1
   152a8:	cbd9                	beqz	a5,1533e <__subtf3+0x2c8>
   152aa:	08d90e63          	beq	s2,a3,15346 <__subtf3+0x2d0>
   152ae:	7861                	lui	a6,0xffff8
   152b0:	2805                	addiw	a6,a6,1
   152b2:	0088083b          	addw	a6,a6,s0
   152b6:	0e080963          	beqz	a6,153a8 <__subtf3+0x332>
   152ba:	30041263          	bnez	s0,155be <__subtf3+0x548>
   152be:	01e5e7b3          	or	a5,a1,t5
   152c2:	4c078663          	beqz	a5,1578e <__subtf3+0x718>
   152c6:	fff84813          	not	a6,a6
   152ca:	64080763          	beqz	a6,15918 <__subtf3+0x8a2>
   152ce:	67a1                	lui	a5,0x8
   152d0:	17fd                	addi	a5,a5,-1
   152d2:	2ef71f63          	bne	a4,a5,155d0 <__subtf3+0x55a>
   152d6:	006e6333          	or	t1,t3,t1
   152da:	64030a63          	beqz	t1,1592e <__subtf3+0x8b8>
   152de:	032e5813          	srli	a6,t3,0x32
   152e2:	00184813          	xori	a6,a6,1
   152e6:	00361793          	slli	a5,a2,0x3
   152ea:	838d                	srli	a5,a5,0x3
   152ec:	00187813          	andi	a6,a6,1
   152f0:	03de1513          	slli	a0,t3,0x3d
   152f4:	8d5d                	or	a0,a0,a5
   152f6:	0812                	slli	a6,a6,0x4
   152f8:	003e5793          	srli	a5,t3,0x3
   152fc:	8936                	mv	s2,a3
   152fe:	8d5d                	or	a0,a0,a5
   15300:	c905                	beqz	a0,15330 <__subtf3+0x2ba>
   15302:	6421                	lui	s0,0x8
   15304:	4785                	li	a5,1
   15306:	4701                	li	a4,0
   15308:	147d                	addi	s0,s0,-1
   1530a:	17be                	slli	a5,a5,0x2f
   1530c:	4501                	li	a0,0
   1530e:	b70d                	j	15230 <__subtf3+0x1ba>
   15310:	006e6733          	or	a4,t3,t1
   15314:	2e070963          	beqz	a4,15606 <__subtf3+0x590>
   15318:	387d                	addiw	a6,a6,-1
   1531a:	4e080b63          	beqz	a6,15810 <__subtf3+0x79a>
   1531e:	67a1                	lui	a5,0x8
   15320:	17fd                	addi	a5,a5,-1
   15322:	dcf41ae3          	bne	s0,a5,150f6 <__subtf3+0x80>
   15326:	01e5ef33          	or	t5,a1,t5
   1532a:	3e0f1463          	bnez	t5,15712 <__subtf3+0x69c>
   1532e:	4801                	li	a6,0
   15330:	6421                	lui	s0,0x8
   15332:	00197713          	andi	a4,s2,1
   15336:	147d                	addi	s0,s0,-1
   15338:	4781                	li	a5,0
   1533a:	4501                	li	a0,0
   1533c:	bdd5                	j	15230 <__subtf3+0x1ba>
   1533e:	0016c693          	xori	a3,a3,1
   15342:	d8d91ce3          	bne	s2,a3,150da <__subtf3+0x64>
   15346:	7861                	lui	a6,0xffff8
   15348:	2805                	addiw	a6,a6,1
   1534a:	0088083b          	addw	a6,a6,s0
   1534e:	1e080963          	beqz	a6,15540 <__subtf3+0x4ca>
   15352:	38040063          	beqz	s0,156d2 <__subtf3+0x65c>
   15356:	67a1                	lui	a5,0x8
   15358:	17fd                	addi	a5,a5,-1
   1535a:	38f70863          	beq	a4,a5,156ea <__subtf3+0x674>
   1535e:	4785                	li	a5,1
   15360:	17ce                	slli	a5,a5,0x33
   15362:	4100083b          	negw	a6,a6
   15366:	8ddd                	or	a1,a1,a5
   15368:	07400793          	li	a5,116
   1536c:	5707c263          	blt	a5,a6,158d0 <__subtf3+0x85a>
   15370:	03f00793          	li	a5,63
   15374:	5d07cf63          	blt	a5,a6,15952 <__subtf3+0x8dc>
   15378:	04000793          	li	a5,64
   1537c:	410787bb          	subw	a5,a5,a6
   15380:	00f594b3          	sll	s1,a1,a5
   15384:	010f56b3          	srl	a3,t5,a6
   15388:	00ff17b3          	sll	a5,t5,a5
   1538c:	8cd5                	or	s1,s1,a3
   1538e:	00f037b3          	snez	a5,a5
   15392:	0105d833          	srl	a6,a1,a6
   15396:	8cdd                	or	s1,s1,a5
   15398:	9e42                	add	t3,t3,a6
   1539a:	949a                	add	s1,s1,t1
   1539c:	0064b333          	sltu	t1,s1,t1
   153a0:	01c305b3          	add	a1,t1,t3
   153a4:	843a                	mv	s0,a4
   153a6:	a469                	j	15630 <__subtf3+0x5ba>
   153a8:	68a1                	lui	a7,0x8
   153aa:	00140793          	addi	a5,s0,1 # 8001 <exit-0x811f>
   153ae:	ffe88e93          	addi	t4,a7,-2 # 7ffe <exit-0x8122>
   153b2:	01d7f7b3          	and	a5,a5,t4
   153b6:	1c079d63          	bnez	a5,15590 <__subtf3+0x51a>
   153ba:	006e67b3          	or	a5,t3,t1
   153be:	01e5eeb3          	or	t4,a1,t5
   153c2:	14041763          	bnez	s0,15510 <__subtf3+0x49a>
   153c6:	440e8e63          	beqz	t4,15822 <__subtf3+0x7ac>
   153ca:	46078263          	beqz	a5,1582e <__subtf3+0x7b8>
   153ce:	406f0633          	sub	a2,t5,t1
   153d2:	00cf37b3          	sltu	a5,t5,a2
   153d6:	41c58733          	sub	a4,a1,t3
   153da:	8f1d                	sub	a4,a4,a5
   153dc:	03375793          	srli	a5,a4,0x33
   153e0:	8b85                	andi	a5,a5,1
   153e2:	62078063          	beqz	a5,15a02 <__subtf3+0x98c>
   153e6:	41e304b3          	sub	s1,t1,t5
   153ea:	009337b3          	sltu	a5,t1,s1
   153ee:	40be0e33          	sub	t3,t3,a1
   153f2:	40fe05b3          	sub	a1,t3,a5
   153f6:	00b4e7b3          	or	a5,s1,a1
   153fa:	8936                	mv	s2,a3
   153fc:	da0794e3          	bnez	a5,151a4 <__subtf3+0x12e>
   15400:	4501                	li	a0,0
   15402:	4401                	li	s0,0
   15404:	4801                	li	a6,0
   15406:	07c2                	slli	a5,a5,0x10
   15408:	1446                	slli	s0,s0,0x31
   1540a:	83c1                	srli	a5,a5,0x10
   1540c:	9045                	srli	s0,s0,0x31
   1540e:	00197713          	andi	a4,s2,1
   15412:	bd39                	j	15230 <__subtf3+0x1ba>
   15414:	006e6733          	or	a4,t3,t1
   15418:	40070d63          	beqz	a4,15832 <__subtf3+0x7bc>
   1541c:	387d                	addiw	a6,a6,-1
   1541e:	38080163          	beqz	a6,157a0 <__subtf3+0x72a>
   15422:	e51415e3          	bne	s0,a7,1526c <__subtf3+0x1f6>
   15426:	01e5e7b3          	or	a5,a1,t5
   1542a:	d391                	beqz	a5,1532e <__subtf3+0x2b8>
   1542c:	0325d813          	srli	a6,a1,0x32
   15430:	00184813          	xori	a6,a6,1
   15434:	00187813          	andi	a6,a6,1
   15438:	0812                	slli	a6,a6,0x4
   1543a:	6421                	lui	s0,0x8
   1543c:	84fa                	mv	s1,t5
   1543e:	147d                	addi	s0,s0,-1
   15440:	6721                	lui	a4,0x8
   15442:	03d59513          	slli	a0,a1,0x3d
   15446:	808d                	srli	s1,s1,0x3
   15448:	177d                	addi	a4,a4,-1
   1544a:	8d45                	or	a0,a0,s1
   1544c:	0035d793          	srli	a5,a1,0x3
   15450:	eae407e3          	beq	s0,a4,152fe <__subtf3+0x288>
   15454:	bf4d                	j	15406 <__subtf3+0x390>
   15456:	57fd                	li	a5,-1
   15458:	17ce                	slli	a5,a5,0x33
   1545a:	17fd                	addi	a5,a5,-1
   1545c:	8c09                	sub	s0,s0,a0
   1545e:	8dfd                	and	a1,a1,a5
   15460:	84d2                	mv	s1,s4
   15462:	00b4e7b3          	or	a5,s1,a1
   15466:	d2040de3          	beqz	s0,151a0 <__subtf3+0x12a>
   1546a:	0074f793          	andi	a5,s1,7
   1546e:	4601                	li	a2,0
   15470:	d60799e3          	bnez	a5,151e2 <__subtf3+0x16c>
   15474:	4785                	li	a5,1
   15476:	17ce                	slli	a5,a5,0x33
   15478:	8fed                	and	a5,a5,a1
   1547a:	4801                	li	a6,0
   1547c:	b351                	j	15200 <__subtf3+0x18a>
   1547e:	08098163          	beqz	s3,15500 <__subtf3+0x48a>
   15482:	478d                	li	a5,3
   15484:	06f98c63          	beq	s3,a5,154fc <__subtf3+0x486>
   15488:	4789                	li	a5,2
   1548a:	32f98463          	beq	s3,a5,157b2 <__subtf3+0x73c>
   1548e:	557d                	li	a0,-1
   15490:	6421                	lui	s0,0x8
   15492:	00586813          	ori	a6,a6,5
   15496:	00355793          	srli	a5,a0,0x3
   1549a:	1479                	addi	s0,s0,-2
   1549c:	b7ad                	j	15406 <__subtf3+0x390>
   1549e:	8526                	mv	a0,s1
   154a0:	085000ef          	jal	ra,15d24 <__clzdi2>
   154a4:	ff45059b          	addiw	a1,a0,-12
   154a8:	03f00793          	li	a5,63
   154ac:	0345051b          	addiw	a0,a0,52
   154b0:	00b495b3          	sll	a1,s1,a1
   154b4:	caa7cbe3          	blt	a5,a0,1516a <__subtf3+0xf4>
   154b8:	b971                	j	15154 <__subtf3+0xde>
   154ba:	00f4f793          	andi	a5,s1,15
   154be:	4711                	li	a4,4
   154c0:	d2e789e3          	beq	a5,a4,151f2 <__subtf3+0x17c>
   154c4:	00448713          	addi	a4,s1,4
   154c8:	009734b3          	sltu	s1,a4,s1
   154cc:	4785                	li	a5,1
   154ce:	95a6                	add	a1,a1,s1
   154d0:	17ce                	slli	a5,a5,0x33
   154d2:	8fed                	and	a5,a5,a1
   154d4:	84ba                	mv	s1,a4
   154d6:	4805                	li	a6,1
   154d8:	d20612e3          	bnez	a2,151fc <__subtf3+0x186>
   154dc:	b315                	j	15200 <__subtf3+0x18a>
   154de:	d0090ae3          	beqz	s2,151f2 <__subtf3+0x17c>
   154e2:	00848713          	addi	a4,s1,8
   154e6:	b7cd                	j	154c8 <__subtf3+0x452>
   154e8:	fe090de3          	beqz	s2,154e2 <__subtf3+0x46c>
   154ec:	4805                	li	a6,1
   154ee:	4785                	li	a5,1
   154f0:	17ce                	slli	a5,a5,0x33
   154f2:	8fed                	and	a5,a5,a1
   154f4:	4905                	li	s2,1
   154f6:	d00613e3          	bnez	a2,151fc <__subtf3+0x186>
   154fa:	b319                	j	15200 <__subtf3+0x18a>
   154fc:	f80919e3          	bnez	s2,1548e <__subtf3+0x418>
   15500:	00586813          	ori	a6,a6,5
   15504:	b535                	j	15330 <__subtf3+0x2ba>
   15506:	006e64b3          	or	s1,t3,t1
   1550a:	009034b3          	snez	s1,s1
   1550e:	b931                	j	1512a <__subtf3+0xb4>
   15510:	18fd                	addi	a7,a7,-1
   15512:	2b140363          	beq	s0,a7,157b8 <__subtf3+0x742>
   15516:	2d170a63          	beq	a4,a7,157ea <__subtf3+0x774>
   1551a:	2a0e9a63          	bnez	t4,157ce <__subtf3+0x758>
   1551e:	2c079f63          	bnez	a5,157fc <__subtf3+0x786>
   15522:	0ffff5b7          	lui	a1,0xffff
   15526:	4501                	li	a0,0
   15528:	158e                	slli	a1,a1,0x23
   1552a:	4841                	li	a6,16
   1552c:	00182073          	csrs	fflags,a6
   15530:	70a2                	ld	ra,40(sp)
   15532:	7402                	ld	s0,32(sp)
   15534:	64e2                	ld	s1,24(sp)
   15536:	6942                	ld	s2,16(sp)
   15538:	69a2                	ld	s3,8(sp)
   1553a:	6a02                	ld	s4,0(sp)
   1553c:	6145                	addi	sp,sp,48
   1553e:	8082                	ret
   15540:	67a1                	lui	a5,0x8
   15542:	00140693          	addi	a3,s0,1 # 8001 <exit-0x811f>
   15546:	ffe78893          	addi	a7,a5,-2 # 7ffe <exit-0x8122>
   1554a:	0116feb3          	and	t4,a3,a7
   1554e:	200e9363          	bnez	t4,15754 <__subtf3+0x6de>
   15552:	01e5e6b3          	or	a3,a1,t5
   15556:	3a041663          	bnez	s0,15902 <__subtf3+0x88c>
   1555a:	006e67b3          	or	a5,t3,t1
   1555e:	3e068763          	beqz	a3,1594c <__subtf3+0x8d6>
   15562:	2c078663          	beqz	a5,1582e <__subtf3+0x7b8>
   15566:	006f04b3          	add	s1,t5,t1
   1556a:	01e4bf33          	sltu	t5,s1,t5
   1556e:	01c58333          	add	t1,a1,t3
   15572:	01e305b3          	add	a1,t1,t5
   15576:	0335d793          	srli	a5,a1,0x33
   1557a:	8b85                	andi	a5,a5,1
   1557c:	c20780e3          	beqz	a5,1519c <__subtf3+0x126>
   15580:	57fd                	li	a5,-1
   15582:	17ce                	slli	a5,a5,0x33
   15584:	17fd                	addi	a5,a5,-1
   15586:	8dfd                	and	a1,a1,a5
   15588:	4405                	li	s0,1
   1558a:	0074f793          	andi	a5,s1,7
   1558e:	b5c5                	j	1546e <__subtf3+0x3f8>
   15590:	406f04b3          	sub	s1,t5,t1
   15594:	009f37b3          	sltu	a5,t5,s1
   15598:	41c58a33          	sub	s4,a1,t3
   1559c:	40fa0a33          	sub	s4,s4,a5
   155a0:	033a5793          	srli	a5,s4,0x33
   155a4:	8b85                	andi	a5,a5,1
   155a6:	1c079a63          	bnez	a5,1577a <__subtf3+0x704>
   155aa:	0144e7b3          	or	a5,s1,s4
   155ae:	b8079de3          	bnez	a5,15148 <__subtf3+0xd2>
   155b2:	19f9                	addi	s3,s3,-2
   155b4:	0019b913          	seqz	s2,s3
   155b8:	4501                	li	a0,0
   155ba:	4401                	li	s0,0
   155bc:	b5a9                	j	15406 <__subtf3+0x390>
   155be:	67a1                	lui	a5,0x8
   155c0:	17fd                	addi	a5,a5,-1
   155c2:	d0f70ae3          	beq	a4,a5,152d6 <__subtf3+0x260>
   155c6:	4785                	li	a5,1
   155c8:	17ce                	slli	a5,a5,0x33
   155ca:	4100083b          	negw	a6,a6
   155ce:	8ddd                	or	a1,a1,a5
   155d0:	07400793          	li	a5,116
   155d4:	0f07c263          	blt	a5,a6,156b8 <__subtf3+0x642>
   155d8:	03f00793          	li	a5,63
   155dc:	2f07cf63          	blt	a5,a6,158da <__subtf3+0x864>
   155e0:	04000793          	li	a5,64
   155e4:	410787bb          	subw	a5,a5,a6
   155e8:	00f594b3          	sll	s1,a1,a5
   155ec:	010f5633          	srl	a2,t5,a6
   155f0:	00ff17b3          	sll	a5,t5,a5
   155f4:	8cd1                	or	s1,s1,a2
   155f6:	00f037b3          	snez	a5,a5
   155fa:	0105d833          	srl	a6,a1,a6
   155fe:	8cdd                	or	s1,s1,a5
   15600:	410e0e33          	sub	t3,t3,a6
   15604:	a875                	j	156c0 <__subtf3+0x64a>
   15606:	67a1                	lui	a5,0x8
   15608:	17fd                	addi	a5,a5,-1
   1560a:	84fa                	mv	s1,t5
   1560c:	e4f41be3          	bne	s0,a5,15462 <__subtf3+0x3ec>
   15610:	01e5e7b3          	or	a5,a1,t5
   15614:	e0079ce3          	bnez	a5,1542c <__subtf3+0x3b6>
   15618:	4501                	li	a0,0
   1561a:	4781                	li	a5,0
   1561c:	4801                	li	a6,0
   1561e:	b1c5                	j	152fe <__subtf3+0x288>
   15620:	006e64b3          	or	s1,t3,t1
   15624:	009034b3          	snez	s1,s1
   15628:	94fa                	add	s1,s1,t5
   1562a:	01e4bf33          	sltu	t5,s1,t5
   1562e:	95fa                	add	a1,a1,t5
   15630:	0335d793          	srli	a5,a1,0x33
   15634:	8b85                	andi	a5,a5,1
   15636:	e20786e3          	beqz	a5,15462 <__subtf3+0x3ec>
   1563a:	67a1                	lui	a5,0x8
   1563c:	0405                	addi	s0,s0,1
   1563e:	fff78713          	addi	a4,a5,-1 # 7fff <exit-0x8121>
   15642:	22e40763          	beq	s0,a4,15870 <__subtf3+0x7fa>
   15646:	577d                	li	a4,-1
   15648:	174e                	slli	a4,a4,0x33
   1564a:	177d                	addi	a4,a4,-1
   1564c:	8f6d                	and	a4,a4,a1
   1564e:	0014d793          	srli	a5,s1,0x1
   15652:	8885                	andi	s1,s1,1
   15654:	8fc5                	or	a5,a5,s1
   15656:	03f71493          	slli	s1,a4,0x3f
   1565a:	8cdd                	or	s1,s1,a5
   1565c:	00175593          	srli	a1,a4,0x1
   15660:	8b9d                	andi	a5,a5,7
   15662:	b531                	j	1546e <__subtf3+0x3f8>
   15664:	fc15051b          	addiw	a0,a0,-63
   15668:	04000613          	li	a2,64
   1566c:	00a5d7b3          	srl	a5,a1,a0
   15670:	00c70963          	beq	a4,a2,15682 <__subtf3+0x60c>
   15674:	08000713          	li	a4,128
   15678:	9f15                	subw	a4,a4,a3
   1567a:	00e595b3          	sll	a1,a1,a4
   1567e:	00ba6a33          	or	s4,s4,a1
   15682:	01403a33          	snez	s4,s4
   15686:	00fa67b3          	or	a5,s4,a5
   1568a:	84be                	mv	s1,a5
   1568c:	4581                	li	a1,0
   1568e:	be09                	j	151a0 <__subtf3+0x12a>
   15690:	fc08079b          	addiw	a5,a6,-64
   15694:	04000713          	li	a4,64
   15698:	00fe57b3          	srl	a5,t3,a5
   1569c:	00e80a63          	beq	a6,a4,156b0 <__subtf3+0x63a>
   156a0:	08000713          	li	a4,128
   156a4:	4107073b          	subw	a4,a4,a6
   156a8:	00ee1733          	sll	a4,t3,a4
   156ac:	00e36333          	or	t1,t1,a4
   156b0:	006034b3          	snez	s1,t1
   156b4:	8cdd                	or	s1,s1,a5
   156b6:	bc95                	j	1512a <__subtf3+0xb4>
   156b8:	01e5e4b3          	or	s1,a1,t5
   156bc:	009034b3          	snez	s1,s1
   156c0:	409304b3          	sub	s1,t1,s1
   156c4:	00933333          	sltu	t1,t1,s1
   156c8:	406e05b3          	sub	a1,t3,t1
   156cc:	843a                	mv	s0,a4
   156ce:	8936                	mv	s2,a3
   156d0:	b49d                	j	15136 <__subtf3+0xc0>
   156d2:	01e5e7b3          	or	a5,a1,t5
   156d6:	24078e63          	beqz	a5,15932 <__subtf3+0x8bc>
   156da:	fff84813          	not	a6,a6
   156de:	30080963          	beqz	a6,159f0 <__subtf3+0x97a>
   156e2:	67a1                	lui	a5,0x8
   156e4:	17fd                	addi	a5,a5,-1
   156e6:	c8f711e3          	bne	a4,a5,15368 <__subtf3+0x2f2>
   156ea:	006e6333          	or	t1,t3,t1
   156ee:	c40300e3          	beqz	t1,1532e <__subtf3+0x2b8>
   156f2:	032e5813          	srli	a6,t3,0x32
   156f6:	00184813          	xori	a6,a6,1
   156fa:	060e                	slli	a2,a2,0x3
   156fc:	03de1793          	slli	a5,t3,0x3d
   15700:	00187813          	andi	a6,a6,1
   15704:	820d                	srli	a2,a2,0x3
   15706:	00f66533          	or	a0,a2,a5
   1570a:	0812                	slli	a6,a6,0x4
   1570c:	003e5793          	srli	a5,t3,0x3
   15710:	b6fd                	j	152fe <__subtf3+0x288>
   15712:	0325d813          	srli	a6,a1,0x32
   15716:	00184813          	xori	a6,a6,1
   1571a:	050e                	slli	a0,a0,0x3
   1571c:	03d59793          	slli	a5,a1,0x3d
   15720:	00187813          	andi	a6,a6,1
   15724:	810d                	srli	a0,a0,0x3
   15726:	8d5d                	or	a0,a0,a5
   15728:	0812                	slli	a6,a6,0x4
   1572a:	0035d793          	srli	a5,a1,0x3
   1572e:	bec1                	j	152fe <__subtf3+0x288>
   15730:	04000793          	li	a5,64
   15734:	410787bb          	subw	a5,a5,a6
   15738:	00fe14b3          	sll	s1,t3,a5
   1573c:	01035733          	srl	a4,t1,a6
   15740:	00f317b3          	sll	a5,t1,a5
   15744:	8cd9                	or	s1,s1,a4
   15746:	00f037b3          	snez	a5,a5
   1574a:	010e5333          	srl	t1,t3,a6
   1574e:	8cdd                	or	s1,s1,a5
   15750:	959a                	add	a1,a1,t1
   15752:	bdd9                	j	15628 <__subtf3+0x5b2>
   15754:	17fd                	addi	a5,a5,-1
   15756:	22f68263          	beq	a3,a5,1597a <__subtf3+0x904>
   1575a:	006f07b3          	add	a5,t5,t1
   1575e:	01c58733          	add	a4,a1,t3
   15762:	01e7bf33          	sltu	t5,a5,t5
   15766:	977a                	add	a4,a4,t5
   15768:	8385                	srli	a5,a5,0x1
   1576a:	03f71493          	slli	s1,a4,0x3f
   1576e:	8cdd                	or	s1,s1,a5
   15770:	00175593          	srli	a1,a4,0x1
   15774:	8b9d                	andi	a5,a5,7
   15776:	8436                	mv	s0,a3
   15778:	b9dd                	j	1546e <__subtf3+0x3f8>
   1577a:	41e304b3          	sub	s1,t1,t5
   1577e:	40be0a33          	sub	s4,t3,a1
   15782:	00933333          	sltu	t1,t1,s1
   15786:	406a0a33          	sub	s4,s4,t1
   1578a:	8936                	mv	s2,a3
   1578c:	ba75                	j	15148 <__subtf3+0xd2>
   1578e:	67a1                	lui	a5,0x8
   15790:	17fd                	addi	a5,a5,-1
   15792:	20f70363          	beq	a4,a5,15998 <__subtf3+0x922>
   15796:	85f2                	mv	a1,t3
   15798:	849a                	mv	s1,t1
   1579a:	843a                	mv	s0,a4
   1579c:	8936                	mv	s2,a3
   1579e:	b1d1                	j	15462 <__subtf3+0x3ec>
   157a0:	006f04b3          	add	s1,t5,t1
   157a4:	01e4bf33          	sltu	t5,s1,t5
   157a8:	01c58333          	add	t1,a1,t3
   157ac:	01e305b3          	add	a1,t1,t5
   157b0:	b541                	j	15630 <__subtf3+0x5ba>
   157b2:	cc090ee3          	beqz	s2,1548e <__subtf3+0x418>
   157b6:	b3a9                	j	15500 <__subtf3+0x48a>
   157b8:	020e8763          	beqz	t4,157e6 <__subtf3+0x770>
   157bc:	0325d813          	srli	a6,a1,0x32
   157c0:	00184813          	xori	a6,a6,1
   157c4:	00187813          	andi	a6,a6,1
   157c8:	0812                	slli	a6,a6,0x4
   157ca:	02870063          	beq	a4,s0,157ea <__subtf3+0x774>
   157ce:	b2079ae3          	bnez	a5,15302 <__subtf3+0x28c>
   157d2:	00351713          	slli	a4,a0,0x3
   157d6:	03d59793          	slli	a5,a1,0x3d
   157da:	830d                	srli	a4,a4,0x3
   157dc:	00e7e533          	or	a0,a5,a4
   157e0:	0035d793          	srli	a5,a1,0x3
   157e4:	be29                	j	152fe <__subtf3+0x288>
   157e6:	d2871ce3          	bne	a4,s0,1551e <__subtf3+0x4a8>
   157ea:	d20788e3          	beqz	a5,1551a <__subtf3+0x4a4>
   157ee:	032e5793          	srli	a5,t3,0x32
   157f2:	8b85                	andi	a5,a5,1
   157f4:	e391                	bnez	a5,157f8 <__subtf3+0x782>
   157f6:	4841                	li	a6,16
   157f8:	b00e95e3          	bnez	t4,15302 <__subtf3+0x28c>
   157fc:	00361793          	slli	a5,a2,0x3
   15800:	838d                	srli	a5,a5,0x3
   15802:	03de1513          	slli	a0,t3,0x3d
   15806:	8d5d                	or	a0,a0,a5
   15808:	8936                	mv	s2,a3
   1580a:	003e5793          	srli	a5,t3,0x3
   1580e:	bcc5                	j	152fe <__subtf3+0x288>
   15810:	406f04b3          	sub	s1,t5,t1
   15814:	009f3f33          	sltu	t5,t5,s1
   15818:	41c58333          	sub	t1,a1,t3
   1581c:	41e305b3          	sub	a1,t1,t5
   15820:	ba19                	j	15136 <__subtf3+0xc0>
   15822:	12078063          	beqz	a5,15942 <__subtf3+0x8cc>
   15826:	4781                	li	a5,0
   15828:	85f2                	mv	a1,t3
   1582a:	8f1a                	mv	t5,t1
   1582c:	8936                	mv	s2,a3
   1582e:	84fa                	mv	s1,t5
   15830:	baa5                	j	151a8 <__subtf3+0x132>
   15832:	84fa                	mv	s1,t5
   15834:	c31417e3          	bne	s0,a7,15462 <__subtf3+0x3ec>
   15838:	bbe1                	j	15610 <__subtf3+0x59a>
   1583a:	4805                	li	a6,1
   1583c:	98090ae3          	beqz	s2,151d0 <__subtf3+0x15a>
   15840:	ff863713          	sltiu	a4,a2,-8
   15844:	00174713          	xori	a4,a4,1
   15848:	1702                	slli	a4,a4,0x20
   1584a:	9301                	srli	a4,a4,0x20
   1584c:	96ba                	add	a3,a3,a4
   1584e:	b249                	j	151d0 <__subtf3+0x15a>
   15850:	00f67713          	andi	a4,a2,15
   15854:	4511                	li	a0,4
   15856:	96a70de3          	beq	a4,a0,151d0 <__subtf3+0x15a>
   1585a:	ffc63713          	sltiu	a4,a2,-4
   1585e:	00174713          	xori	a4,a4,1
   15862:	1702                	slli	a4,a4,0x20
   15864:	9301                	srli	a4,a4,0x20
   15866:	96ba                	add	a3,a3,a4
   15868:	b2a5                	j	151d0 <__subtf3+0x15a>
   1586a:	960913e3          	bnez	s2,151d0 <__subtf3+0x15a>
   1586e:	bfc9                	j	15840 <__subtf3+0x7ca>
   15870:	04098e63          	beqz	s3,158cc <__subtf3+0x856>
   15874:	470d                	li	a4,3
   15876:	1ae98063          	beq	s3,a4,15a16 <__subtf3+0x9a0>
   1587a:	4709                	li	a4,2
   1587c:	4815                	li	a6,5
   1587e:	c0e992e3          	bne	s3,a4,15482 <__subtf3+0x40c>
   15882:	aa0917e3          	bnez	s2,15330 <__subtf3+0x2ba>
   15886:	ffe78413          	addi	s0,a5,-2 # 7ffe <exit-0x8122>
   1588a:	55fd                	li	a1,-1
   1588c:	54fd                	li	s1,-1
   1588e:	ba9d                	j	15204 <__subtf3+0x18e>
   15890:	03371793          	slli	a5,a4,0x33
   15894:	8fed                	and	a5,a5,a1
   15896:	960695e3          	bnez	a3,15200 <__subtf3+0x18a>
   1589a:	960803e3          	beqz	a6,15200 <__subtf3+0x18a>
   1589e:	00286813          	ori	a6,a6,2
   158a2:	bab9                	j	15200 <__subtf3+0x18a>
   158a4:	01e5ef33          	or	t5,a1,t5
   158a8:	a80f03e3          	beqz	t5,1532e <__subtf3+0x2b8>
   158ac:	0325d813          	srli	a6,a1,0x32
   158b0:	00184813          	xori	a6,a6,1
   158b4:	003ed713          	srli	a4,t4,0x3
   158b8:	03d59793          	slli	a5,a1,0x3d
   158bc:	00187813          	andi	a6,a6,1
   158c0:	8d79                	and	a0,a0,a4
   158c2:	8d5d                	or	a0,a0,a5
   158c4:	0812                	slli	a6,a6,0x4
   158c6:	0035d793          	srli	a5,a1,0x3
   158ca:	bc15                	j	152fe <__subtf3+0x288>
   158cc:	4815                	li	a6,5
   158ce:	b48d                	j	15330 <__subtf3+0x2ba>
   158d0:	01e5e4b3          	or	s1,a1,t5
   158d4:	009034b3          	snez	s1,s1
   158d8:	b4c9                	j	1539a <__subtf3+0x324>
   158da:	fc08079b          	addiw	a5,a6,-64
   158de:	04000613          	li	a2,64
   158e2:	00f5d7b3          	srl	a5,a1,a5
   158e6:	00c80a63          	beq	a6,a2,158fa <__subtf3+0x884>
   158ea:	08000613          	li	a2,128
   158ee:	4106063b          	subw	a2,a2,a6
   158f2:	00c59633          	sll	a2,a1,a2
   158f6:	00cf6f33          	or	t5,t5,a2
   158fa:	01e034b3          	snez	s1,t5
   158fe:	8cdd                	or	s1,s1,a5
   15900:	b3c1                	j	156c0 <__subtf3+0x64a>
   15902:	17fd                	addi	a5,a5,-1
   15904:	0af40863          	beq	s0,a5,159b4 <__subtf3+0x93e>
   15908:	14f70063          	beq	a4,a5,15a48 <__subtf3+0x9d2>
   1590c:	cae9                	beqz	a3,159de <__subtf3+0x968>
   1590e:	006e6333          	or	t1,t3,t1
   15912:	9e0318e3          	bnez	t1,15302 <__subtf3+0x28c>
   15916:	bd75                	j	157d2 <__subtf3+0x75c>
   15918:	41e304b3          	sub	s1,t1,t5
   1591c:	40be0e33          	sub	t3,t3,a1
   15920:	009337b3          	sltu	a5,t1,s1
   15924:	40fe05b3          	sub	a1,t3,a5
   15928:	843a                	mv	s0,a4
   1592a:	8936                	mv	s2,a3
   1592c:	b029                	j	15136 <__subtf3+0xc0>
   1592e:	8936                	mv	s2,a3
   15930:	bafd                	j	1532e <__subtf3+0x2b8>
   15932:	67a1                	lui	a5,0x8
   15934:	17fd                	addi	a5,a5,-1
   15936:	0ef70963          	beq	a4,a5,15a28 <__subtf3+0x9b2>
   1593a:	85f2                	mv	a1,t3
   1593c:	849a                	mv	s1,t1
   1593e:	843a                	mv	s0,a4
   15940:	b60d                	j	15462 <__subtf3+0x3ec>
   15942:	19f9                	addi	s3,s3,-2
   15944:	0019b913          	seqz	s2,s3
   15948:	4501                	li	a0,0
   1594a:	bc75                	j	15406 <__subtf3+0x390>
   1594c:	85f2                	mv	a1,t3
   1594e:	849a                	mv	s1,t1
   15950:	b881                	j	151a0 <__subtf3+0x12a>
   15952:	fc08079b          	addiw	a5,a6,-64
   15956:	04000693          	li	a3,64
   1595a:	00f5d7b3          	srl	a5,a1,a5
   1595e:	00d80a63          	beq	a6,a3,15972 <__subtf3+0x8fc>
   15962:	08000693          	li	a3,128
   15966:	410686bb          	subw	a3,a3,a6
   1596a:	00d596b3          	sll	a3,a1,a3
   1596e:	00df6f33          	or	t5,t5,a3
   15972:	01e034b3          	snez	s1,t5
   15976:	8cdd                	or	s1,s1,a5
   15978:	b40d                	j	1539a <__subtf3+0x324>
   1597a:	f40989e3          	beqz	s3,158cc <__subtf3+0x856>
   1597e:	478d                	li	a5,3
   15980:	0ef98263          	beq	s3,a5,15a64 <__subtf3+0x9ee>
   15984:	4789                	li	a5,2
   15986:	4815                	li	a6,5
   15988:	b0f993e3          	bne	s3,a5,1548e <__subtf3+0x418>
   1598c:	9a0912e3          	bnez	s2,15330 <__subtf3+0x2ba>
   15990:	8446                	mv	s0,a7
   15992:	55fd                	li	a1,-1
   15994:	54fd                	li	s1,-1
   15996:	b0bd                	j	15204 <__subtf3+0x18e>
   15998:	006e67b3          	or	a5,t3,t1
   1599c:	c7c5                	beqz	a5,15a44 <__subtf3+0x9ce>
   1599e:	032e5813          	srli	a6,t3,0x32
   159a2:	00184813          	xori	a6,a6,1
   159a6:	00187813          	andi	a6,a6,1
   159aa:	0812                	slli	a6,a6,0x4
   159ac:	85f2                	mv	a1,t3
   159ae:	8f1a                	mv	t5,t1
   159b0:	8936                	mv	s2,a3
   159b2:	b461                	j	1543a <__subtf3+0x3c4>
   159b4:	c2cd                	beqz	a3,15a56 <__subtf3+0x9e0>
   159b6:	0325d813          	srli	a6,a1,0x32
   159ba:	00184813          	xori	a6,a6,1
   159be:	00187813          	andi	a6,a6,1
   159c2:	0812                	slli	a6,a6,0x4
   159c4:	f48715e3          	bne	a4,s0,1590e <__subtf3+0x898>
   159c8:	006e6333          	or	t1,t3,t1
   159cc:	e00303e3          	beqz	t1,157d2 <__subtf3+0x75c>
   159d0:	032e5793          	srli	a5,t3,0x32
   159d4:	8b85                	andi	a5,a5,1
   159d6:	e391                	bnez	a5,159da <__subtf3+0x964>
   159d8:	4841                	li	a6,16
   159da:	920694e3          	bnez	a3,15302 <__subtf3+0x28c>
   159de:	00361793          	slli	a5,a2,0x3
   159e2:	838d                	srli	a5,a5,0x3
   159e4:	03de1513          	slli	a0,t3,0x3d
   159e8:	8d5d                	or	a0,a0,a5
   159ea:	003e5793          	srli	a5,t3,0x3
   159ee:	ba01                	j	152fe <__subtf3+0x288>
   159f0:	006f04b3          	add	s1,t5,t1
   159f4:	9e2e                	add	t3,t3,a1
   159f6:	0064b7b3          	sltu	a5,s1,t1
   159fa:	00fe05b3          	add	a1,t3,a5
   159fe:	843a                	mv	s0,a4
   15a00:	b905                	j	15630 <__subtf3+0x5ba>
   15a02:	00e667b3          	or	a5,a2,a4
   15a06:	df95                	beqz	a5,15942 <__subtf3+0x8cc>
   15a08:	8f32                	mv	t5,a2
   15a0a:	00767793          	andi	a5,a2,7
   15a0e:	85ba                	mv	a1,a4
   15a10:	84fa                	mv	s1,t5
   15a12:	f96ff06f          	j	151a8 <__subtf3+0x132>
   15a16:	4815                	li	a6,5
   15a18:	90090ce3          	beqz	s2,15330 <__subtf3+0x2ba>
   15a1c:	54fd                	li	s1,-1
   15a1e:	55fd                	li	a1,-1
   15a20:	ffe78413          	addi	s0,a5,-2 # 7ffe <exit-0x8122>
   15a24:	4601                	li	a2,0
   15a26:	b4e1                	j	154ee <__subtf3+0x478>
   15a28:	006e67b3          	or	a5,t3,t1
   15a2c:	be0786e3          	beqz	a5,15618 <__subtf3+0x5a2>
   15a30:	032e5813          	srli	a6,t3,0x32
   15a34:	00184813          	xori	a6,a6,1
   15a38:	00187813          	andi	a6,a6,1
   15a3c:	0812                	slli	a6,a6,0x4
   15a3e:	85f2                	mv	a1,t3
   15a40:	8f1a                	mv	t5,t1
   15a42:	bae5                	j	1543a <__subtf3+0x3c4>
   15a44:	8936                	mv	s2,a3
   15a46:	bec9                	j	15618 <__subtf3+0x5a2>
   15a48:	006e6333          	or	t1,t3,t1
   15a4c:	f80312e3          	bnez	t1,159d0 <__subtf3+0x95a>
   15a50:	d80691e3          	bnez	a3,157d2 <__subtf3+0x75c>
   15a54:	b769                	j	159de <__subtf3+0x968>
   15a56:	f88714e3          	bne	a4,s0,159de <__subtf3+0x968>
   15a5a:	006e6333          	or	t1,t3,t1
   15a5e:	f60319e3          	bnez	t1,159d0 <__subtf3+0x95a>
   15a62:	bfb5                	j	159de <__subtf3+0x968>
   15a64:	e60904e3          	beqz	s2,158cc <__subtf3+0x856>
   15a68:	4601                	li	a2,0
   15a6a:	4815                	li	a6,5
   15a6c:	54fd                	li	s1,-1
   15a6e:	55fd                	li	a1,-1
   15a70:	8446                	mv	s0,a7
   15a72:	bcb5                	j	154ee <__subtf3+0x478>

0000000000015a74 <__fixtfsi>:
   15a74:	882a                	mv	a6,a0
   15a76:	002027f3          	frrm	a5
   15a7a:	6611                	lui	a2,0x4
   15a7c:	00159793          	slli	a5,a1,0x1
   15a80:	01059713          	slli	a4,a1,0x10
   15a84:	93c5                	srli	a5,a5,0x31
   15a86:	ffe60693          	addi	a3,a2,-2 # 3ffe <exit-0xc122>
   15a8a:	8341                	srli	a4,a4,0x10
   15a8c:	91fd                	srli	a1,a1,0x3f
   15a8e:	00f6c863          	blt	a3,a5,15a9e <__fixtfsi+0x2a>
   15a92:	cbad                	beqz	a5,15b04 <__fixtfsi+0x90>
   15a94:	4501                	li	a0,0
   15a96:	4685                	li	a3,1
   15a98:	0016a073          	csrs	fflags,a3
   15a9c:	8082                	ret
   15a9e:	01d60693          	addi	a3,a2,29
   15aa2:	02f6d563          	bge	a3,a5,15acc <__fixtfsi+0x58>
   15aa6:	800006b7          	lui	a3,0x80000
   15aaa:	fff6c693          	not	a3,a3
   15aae:	00b6853b          	addw	a0,a3,a1
   15ab2:	cdb1                	beqz	a1,15b0e <__fixtfsi+0x9a>
   15ab4:	0679                	addi	a2,a2,30
   15ab6:	46c1                	li	a3,16
   15ab8:	fec790e3          	bne	a5,a2,15a98 <__fixtfsi+0x24>
   15abc:	01175793          	srli	a5,a4,0x11
   15ac0:	ffe1                	bnez	a5,15a98 <__fixtfsi+0x24>
   15ac2:	173e                	slli	a4,a4,0x2f
   15ac4:	01076733          	or	a4,a4,a6
   15ac8:	eb15                	bnez	a4,15afc <__fixtfsi+0x88>
   15aca:	8082                	ret
   15acc:	4685                	li	a3,1
   15ace:	16c2                	slli	a3,a3,0x30
   15ad0:	8f55                	or	a4,a4,a3
   15ad2:	6611                	lui	a2,0x4
   15ad4:	76f1                	lui	a3,0xffffc
   15ad6:	26c5                	addiw	a3,a3,17
   15ad8:	02f6061b          	addiw	a2,a2,47
   15adc:	9ebd                	addw	a3,a3,a5
   15ade:	40f607bb          	subw	a5,a2,a5
   15ae2:	00d716b3          	sll	a3,a4,a3
   15ae6:	00f75733          	srl	a4,a4,a5
   15aea:	8ec9                	or	a3,a3,a0
   15aec:	0007079b          	sext.w	a5,a4
   15af0:	c199                	beqz	a1,15af6 <__fixtfsi+0x82>
   15af2:	40f007bb          	negw	a5,a5
   15af6:	0007851b          	sext.w	a0,a5
   15afa:	ca89                	beqz	a3,15b0c <__fixtfsi+0x98>
   15afc:	4685                	li	a3,1
   15afe:	0016a073          	csrs	fflags,a3
   15b02:	8082                	ret
   15b04:	8f49                	or	a4,a4,a0
   15b06:	4501                	li	a0,0
   15b08:	fb75                	bnez	a4,15afc <__fixtfsi+0x88>
   15b0a:	8082                	ret
   15b0c:	8082                	ret
   15b0e:	46c1                	li	a3,16
   15b10:	b761                	j	15a98 <__fixtfsi+0x24>

0000000000015b12 <__fixunstfsi>:
   15b12:	002027f3          	frrm	a5
   15b16:	6611                	lui	a2,0x4
   15b18:	00159793          	slli	a5,a1,0x1
   15b1c:	01059713          	slli	a4,a1,0x10
   15b20:	93c5                	srli	a5,a5,0x31
   15b22:	ffe60693          	addi	a3,a2,-2 # 3ffe <exit-0xc122>
   15b26:	8341                	srli	a4,a4,0x10
   15b28:	91fd                	srli	a1,a1,0x3f
   15b2a:	00f6c863          	blt	a3,a5,15b3a <__fixunstfsi+0x28>
   15b2e:	c395                	beqz	a5,15b52 <__fixunstfsi+0x40>
   15b30:	4501                	li	a0,0
   15b32:	4785                	li	a5,1
   15b34:	0017a073          	csrs	fflags,a5
   15b38:	8082                	ret
   15b3a:	0015b693          	seqz	a3,a1
   15b3e:	96b2                	add	a3,a3,a2
   15b40:	06f9                	addi	a3,a3,30
   15b42:	00d7cb63          	blt	a5,a3,15b58 <__fixunstfsi+0x46>
   15b46:	fff5851b          	addiw	a0,a1,-1
   15b4a:	47c1                	li	a5,16
   15b4c:	0017a073          	csrs	fflags,a5
   15b50:	8082                	ret
   15b52:	8d59                	or	a0,a0,a4
   15b54:	fd71                	bnez	a0,15b30 <__fixunstfsi+0x1e>
   15b56:	8082                	ret
   15b58:	e585                	bnez	a1,15b80 <__fixunstfsi+0x6e>
   15b5a:	4685                	li	a3,1
   15b5c:	16c2                	slli	a3,a3,0x30
   15b5e:	8f55                	or	a4,a4,a3
   15b60:	76f1                	lui	a3,0xffffc
   15b62:	26c5                	addiw	a3,a3,17
   15b64:	6611                	lui	a2,0x4
   15b66:	9ebd                	addw	a3,a3,a5
   15b68:	02f6061b          	addiw	a2,a2,47
   15b6c:	9e1d                	subw	a2,a2,a5
   15b6e:	00d717b3          	sll	a5,a4,a3
   15b72:	8fc9                	or	a5,a5,a0
   15b74:	00c75733          	srl	a4,a4,a2
   15b78:	0007051b          	sext.w	a0,a4
   15b7c:	e789                	bnez	a5,15b86 <__fixunstfsi+0x74>
   15b7e:	8082                	ret
   15b80:	4501                	li	a0,0
   15b82:	47c1                	li	a5,16
   15b84:	bf45                	j	15b34 <__fixunstfsi+0x22>
   15b86:	4785                	li	a5,1
   15b88:	b775                	j	15b34 <__fixunstfsi+0x22>

0000000000015b8a <__floatsitf>:
   15b8a:	1101                	addi	sp,sp,-32
   15b8c:	ec06                	sd	ra,24(sp)
   15b8e:	e822                	sd	s0,16(sp)
   15b90:	e426                	sd	s1,8(sp)
   15b92:	c531                	beqz	a0,15bde <__floatsitf+0x54>
   15b94:	0005079b          	sext.w	a5,a0
   15b98:	01f5549b          	srliw	s1,a0,0x1f
   15b9c:	04054563          	bltz	a0,15be6 <__floatsitf+0x5c>
   15ba0:	02079413          	slli	s0,a5,0x20
   15ba4:	9001                	srli	s0,s0,0x20
   15ba6:	8522                	mv	a0,s0
   15ba8:	17c000ef          	jal	ra,15d24 <__clzdi2>
   15bac:	6711                	lui	a4,0x4
   15bae:	ff15079b          	addiw	a5,a0,-15
   15bb2:	03e7071b          	addiw	a4,a4,62
   15bb6:	00f417b3          	sll	a5,s0,a5
   15bba:	9f09                	subw	a4,a4,a0
   15bbc:	07c2                	slli	a5,a5,0x10
   15bbe:	1746                	slli	a4,a4,0x31
   15bc0:	83c1                	srli	a5,a5,0x10
   15bc2:	9345                	srli	a4,a4,0x31
   15bc4:	60e2                	ld	ra,24(sp)
   15bc6:	6442                	ld	s0,16(sp)
   15bc8:	00f49593          	slli	a1,s1,0xf
   15bcc:	07c2                	slli	a5,a5,0x10
   15bce:	8dd9                	or	a1,a1,a4
   15bd0:	15c2                	slli	a1,a1,0x30
   15bd2:	83c1                	srli	a5,a5,0x10
   15bd4:	64a2                	ld	s1,8(sp)
   15bd6:	4501                	li	a0,0
   15bd8:	8ddd                	or	a1,a1,a5
   15bda:	6105                	addi	sp,sp,32
   15bdc:	8082                	ret
   15bde:	4481                	li	s1,0
   15be0:	4701                	li	a4,0
   15be2:	4781                	li	a5,0
   15be4:	b7c5                	j	15bc4 <__floatsitf+0x3a>
   15be6:	40f007bb          	negw	a5,a5
   15bea:	bf5d                	j	15ba0 <__floatsitf+0x16>

0000000000015bec <__floatunsitf>:
   15bec:	cd1d                	beqz	a0,15c2a <__floatunsitf+0x3e>
   15bee:	1141                	addi	sp,sp,-16
   15bf0:	e022                	sd	s0,0(sp)
   15bf2:	02051413          	slli	s0,a0,0x20
   15bf6:	9001                	srli	s0,s0,0x20
   15bf8:	8522                	mv	a0,s0
   15bfa:	e406                	sd	ra,8(sp)
   15bfc:	128000ef          	jal	ra,15d24 <__clzdi2>
   15c00:	ff15079b          	addiw	a5,a0,-15
   15c04:	6591                	lui	a1,0x4
   15c06:	00f417b3          	sll	a5,s0,a5
   15c0a:	03e5859b          	addiw	a1,a1,62
   15c0e:	9d89                	subw	a1,a1,a0
   15c10:	07c2                	slli	a5,a5,0x10
   15c12:	60a2                	ld	ra,8(sp)
   15c14:	6402                	ld	s0,0(sp)
   15c16:	15c6                	slli	a1,a1,0x31
   15c18:	83c1                	srli	a5,a5,0x10
   15c1a:	91c5                	srli	a1,a1,0x31
   15c1c:	07c2                	slli	a5,a5,0x10
   15c1e:	15c2                	slli	a1,a1,0x30
   15c20:	83c1                	srli	a5,a5,0x10
   15c22:	4501                	li	a0,0
   15c24:	8ddd                	or	a1,a1,a5
   15c26:	0141                	addi	sp,sp,16
   15c28:	8082                	ret
   15c2a:	4781                	li	a5,0
   15c2c:	4581                	li	a1,0
   15c2e:	07c2                	slli	a5,a5,0x10
   15c30:	83c1                	srli	a5,a5,0x10
   15c32:	15c2                	slli	a1,a1,0x30
   15c34:	4501                	li	a0,0
   15c36:	8ddd                	or	a1,a1,a5
   15c38:	8082                	ret

0000000000015c3a <__extenddftf2>:
   15c3a:	1101                	addi	sp,sp,-32
   15c3c:	e2050753          	fmv.x.d	a4,fa0
   15c40:	ec06                	sd	ra,24(sp)
   15c42:	e822                	sd	s0,16(sp)
   15c44:	e426                	sd	s1,8(sp)
   15c46:	002027f3          	frrm	a5
   15c4a:	03475793          	srli	a5,a4,0x34
   15c4e:	7ff7f793          	andi	a5,a5,2047
   15c52:	567d                	li	a2,-1
   15c54:	00178693          	addi	a3,a5,1
   15c58:	00c65513          	srli	a0,a2,0xc
   15c5c:	7fe6f693          	andi	a3,a3,2046
   15c60:	00e57433          	and	s0,a0,a4
   15c64:	03f75493          	srli	s1,a4,0x3f
   15c68:	c695                	beqz	a3,15c94 <__extenddftf2+0x5a>
   15c6a:	6711                	lui	a4,0x4
   15c6c:	c0070713          	addi	a4,a4,-1024 # 3c00 <exit-0xc520>
   15c70:	97ba                	add	a5,a5,a4
   15c72:	17c6                	slli	a5,a5,0x31
   15c74:	00445593          	srli	a1,s0,0x4
   15c78:	93c5                	srli	a5,a5,0x31
   15c7a:	1472                	slli	s0,s0,0x3c
   15c7c:	17c6                	slli	a5,a5,0x31
   15c7e:	8385                	srli	a5,a5,0x1
   15c80:	03f49713          	slli	a4,s1,0x3f
   15c84:	8ddd                	or	a1,a1,a5
   15c86:	8522                	mv	a0,s0
   15c88:	8dd9                	or	a1,a1,a4
   15c8a:	60e2                	ld	ra,24(sp)
   15c8c:	6442                	ld	s0,16(sp)
   15c8e:	64a2                	ld	s1,8(sp)
   15c90:	6105                	addi	sp,sp,32
   15c92:	8082                	ret
   15c94:	eb9d                	bnez	a5,15cca <__extenddftf2+0x90>
   15c96:	c835                	beqz	s0,15d0a <__extenddftf2+0xd0>
   15c98:	8522                	mv	a0,s0
   15c9a:	08a000ef          	jal	ra,15d24 <__clzdi2>
   15c9e:	0005071b          	sext.w	a4,a0
   15ca2:	47b9                	li	a5,14
   15ca4:	06e7ca63          	blt	a5,a4,15d18 <__extenddftf2+0xde>
   15ca8:	45bd                	li	a1,15
   15caa:	9d89                	subw	a1,a1,a0
   15cac:	0315079b          	addiw	a5,a0,49
   15cb0:	00b455b3          	srl	a1,s0,a1
   15cb4:	00f41433          	sll	s0,s0,a5
   15cb8:	6791                	lui	a5,0x4
   15cba:	c0c7879b          	addiw	a5,a5,-1012
   15cbe:	9f89                	subw	a5,a5,a0
   15cc0:	05c2                	slli	a1,a1,0x10
   15cc2:	17c6                	slli	a5,a5,0x31
   15cc4:	81c1                	srli	a1,a1,0x10
   15cc6:	93c5                	srli	a5,a5,0x31
   15cc8:	bf55                	j	15c7c <__extenddftf2+0x42>
   15cca:	c039                	beqz	s0,15d10 <__extenddftf2+0xd6>
   15ccc:	4705                	li	a4,1
   15cce:	173e                	slli	a4,a4,0x2f
   15cd0:	00445593          	srli	a1,s0,0x4
   15cd4:	8dd9                	or	a1,a1,a4
   15cd6:	03345793          	srli	a5,s0,0x33
   15cda:	8241                	srli	a2,a2,0x10
   15cdc:	07fff6b7          	lui	a3,0x7fff
   15ce0:	1692                	slli	a3,a3,0x24
   15ce2:	0017c793          	xori	a5,a5,1
   15ce6:	8df1                	and	a1,a1,a2
   15ce8:	8dd5                	or	a1,a1,a3
   15cea:	8b85                	andi	a5,a5,1
   15cec:	03f49713          	slli	a4,s1,0x3f
   15cf0:	0047969b          	slliw	a3,a5,0x4
   15cf4:	03c41513          	slli	a0,s0,0x3c
   15cf8:	8dd9                	or	a1,a1,a4
   15cfa:	dbc1                	beqz	a5,15c8a <__extenddftf2+0x50>
   15cfc:	0016a073          	csrs	fflags,a3
   15d00:	60e2                	ld	ra,24(sp)
   15d02:	6442                	ld	s0,16(sp)
   15d04:	64a2                	ld	s1,8(sp)
   15d06:	6105                	addi	sp,sp,32
   15d08:	8082                	ret
   15d0a:	4781                	li	a5,0
   15d0c:	4581                	li	a1,0
   15d0e:	b7bd                	j	15c7c <__extenddftf2+0x42>
   15d10:	67a1                	lui	a5,0x8
   15d12:	17fd                	addi	a5,a5,-1
   15d14:	4581                	li	a1,0
   15d16:	b79d                	j	15c7c <__extenddftf2+0x42>
   15d18:	ff15059b          	addiw	a1,a0,-15
   15d1c:	00b415b3          	sll	a1,s0,a1
   15d20:	4401                	li	s0,0
   15d22:	bf59                	j	15cb8 <__extenddftf2+0x7e>

0000000000015d24 <__clzdi2>:
   15d24:	03800793          	li	a5,56
   15d28:	00f55733          	srl	a4,a0,a5
   15d2c:	0ff77693          	zext.b	a3,a4
   15d30:	ee99                	bnez	a3,15d4e <__clzdi2+0x2a>
   15d32:	17e1                	addi	a5,a5,-8
   15d34:	fbf5                	bnez	a5,15d28 <__clzdi2+0x4>
   15d36:	00002797          	auipc	a5,0x2
   15d3a:	42a7b783          	ld	a5,1066(a5) # 18160 <_GLOBAL_OFFSET_TABLE_+0x58>
   15d3e:	97aa                	add	a5,a5,a0
   15d40:	0007c503          	lbu	a0,0(a5)
   15d44:	04000693          	li	a3,64
   15d48:	40a6853b          	subw	a0,a3,a0
   15d4c:	8082                	ret
   15d4e:	04000693          	li	a3,64
   15d52:	8e9d                	sub	a3,a3,a5
   15d54:	853a                	mv	a0,a4
   15d56:	00002797          	auipc	a5,0x2
   15d5a:	40a7b783          	ld	a5,1034(a5) # 18160 <_GLOBAL_OFFSET_TABLE_+0x58>
   15d5e:	97aa                	add	a5,a5,a0
   15d60:	0007c503          	lbu	a0,0(a5)
   15d64:	40a6853b          	subw	a0,a3,a0
   15d68:	8082                	ret
