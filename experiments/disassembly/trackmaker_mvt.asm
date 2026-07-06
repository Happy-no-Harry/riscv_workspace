
riscv_workspace/experiments/programs/trackmaker_mvt:     file format elf64-littleriscv


Disassembly of section .text:

0000000000010120 <exit>:
   10120:	1101                	addi	sp,sp,-32
   10122:	e42a                	sd	a0,8(sp)
   10124:	ec06                	sd	ra,24(sp)
   10126:	758000ef          	jal	ra,1087e <__funcs_on_exit>
   1012a:	756000ef          	jal	ra,10880 <__libc_exit_fini>
   1012e:	00009317          	auipc	t1,0x9
   10132:	10a33303          	ld	t1,266(t1) # 19238 <_GLOBAL_OFFSET_TABLE_+0x40>
   10136:	9302                	jalr	t1
   10138:	6522                	ld	a0,8(sp)
   1013a:	4f1030ef          	jal	ra,13e2a <_Exit>
	...

0000000000010140 <main>:

}


int main(int argc, char** argv)
{
   10140:	f9010113          	addi	sp,sp,-112
   10144:	03713423          	sd	s7,40(sp)
   10148:	00050b93          	mv	s7,a0
  /* Retrieve problem size. */
  int n = N;

  /* Variable declaration/allocation. */
  POLYBENCH_2D_ARRAY_DECL(A, DATA_TYPE, N, N, n, n);
   1014c:	00f42537          	lui	a0,0xf42
{
   10150:	06813023          	sd	s0,96(sp)
  POLYBENCH_2D_ARRAY_DECL(A, DATA_TYPE, N, N, n, n);
   10154:	40050513          	addi	a0,a0,1024 # f42400 <__BSS_END__+0xf286e8>
{
   10158:	00058413          	mv	s0,a1
  POLYBENCH_2D_ARRAY_DECL(A, DATA_TYPE, N, N, n, n);
   1015c:	00800593          	li	a1,8
{
   10160:	06113423          	sd	ra,104(sp)
   10164:	04913c23          	sd	s1,88(sp)
   10168:	05213823          	sd	s2,80(sp)
   1016c:	05313423          	sd	s3,72(sp)
   10170:	05413023          	sd	s4,64(sp)
   10174:	03513c23          	sd	s5,56(sp)
   10178:	03613823          	sd	s6,48(sp)
   1017c:	03813023          	sd	s8,32(sp)
  POLYBENCH_1D_ARRAY_DECL(x1, DATA_TYPE, N, n);
   10180:	00001b37          	lui	s6,0x1
{
   10184:	01913c23          	sd	s9,24(sp)
   10188:	01a13823          	sd	s10,16(sp)
   1018c:	01b13423          	sd	s11,8(sp)
  POLYBENCH_2D_ARRAY_DECL(A, DATA_TYPE, N, N, n, n);
   10190:	4a0000ef          	jal	ra,10630 <polybench_alloc_data>
   10194:	00050a93          	mv	s5,a0
  POLYBENCH_1D_ARRAY_DECL(x1, DATA_TYPE, N, n);
   10198:	00800593          	li	a1,8
   1019c:	fa0b0513          	addi	a0,s6,-96 # fa0 <exit-0xf180>
   101a0:	490000ef          	jal	ra,10630 <polybench_alloc_data>
  POLYBENCH_1D_ARRAY_DECL(x2, DATA_TYPE, N, n);
   101a4:	00800593          	li	a1,8
  POLYBENCH_1D_ARRAY_DECL(x1, DATA_TYPE, N, n);
   101a8:	00050993          	mv	s3,a0
  POLYBENCH_1D_ARRAY_DECL(x2, DATA_TYPE, N, n);
   101ac:	fa0b0513          	addi	a0,s6,-96
   101b0:	480000ef          	jal	ra,10630 <polybench_alloc_data>
  POLYBENCH_1D_ARRAY_DECL(y_1, DATA_TYPE, N, n);
   101b4:	00800593          	li	a1,8
  POLYBENCH_1D_ARRAY_DECL(x2, DATA_TYPE, N, n);
   101b8:	00050a13          	mv	s4,a0
  POLYBENCH_1D_ARRAY_DECL(y_1, DATA_TYPE, N, n);
   101bc:	fa0b0513          	addi	a0,s6,-96
   101c0:	470000ef          	jal	ra,10630 <polybench_alloc_data>
  POLYBENCH_1D_ARRAY_DECL(y_2, DATA_TYPE, N, n);
   101c4:	00800593          	li	a1,8
  POLYBENCH_1D_ARRAY_DECL(y_1, DATA_TYPE, N, n);
   101c8:	00050493          	mv	s1,a0
  POLYBENCH_1D_ARRAY_DECL(y_2, DATA_TYPE, N, n);
   101cc:	fa0b0513          	addi	a0,s6,-96
   101d0:	460000ef          	jal	ra,10630 <polybench_alloc_data>
      x1[i] = ((DATA_TYPE) i) / n;
   101d4:	a701b687          	fld	fa3,-1424(gp) # 19270 <__SDATA_BEGIN__+0x8>
      x2[i] = ((DATA_TYPE) i + 1) / n;
   101d8:	a781b107          	fld	ft2,-1416(gp) # 19278 <__SDATA_BEGIN__+0x10>
      y_1[i] = ((DATA_TYPE) i + 3) / n;
   101dc:	a801b087          	fld	ft1,-1408(gp) # 19280 <__SDATA_BEGIN__+0x18>
      y_2[i] = ((DATA_TYPE) i + 4) / n;
   101e0:	a881b007          	fld	ft0,-1400(gp) # 19288 <__SDATA_BEGIN__+0x20>
  for (i = 0; i < n; i++)
   101e4:	000086b7          	lui	a3,0x8
  POLYBENCH_1D_ARRAY_DECL(y_2, DATA_TYPE, N, n);
   101e8:	00050913          	mv	s2,a0
   101ec:	000a8e13          	mv	t3,s5
   101f0:	00000593          	li	a1,0
  for (i = 0; i < n; i++)
   101f4:	00000513          	li	a0,0
      for (j = 0; j < n; j++)
   101f8:	fa0b0613          	addi	a2,s6,-96
  for (i = 0; i < n; i++)
   101fc:	d0068693          	addi	a3,a3,-768 # 7d00 <exit-0x8420>
      x1[i] = ((DATA_TYPE) i) / n;
   10200:	d2050753          	fcvt.d.w	fa4,a0
   10204:	00b98eb3          	add	t4,s3,a1
      x2[i] = ((DATA_TYPE) i + 1) / n;
   10208:	00ba0333          	add	t1,s4,a1
   1020c:	022775d3          	fadd.d	fa1,fa4,ft2
      y_1[i] = ((DATA_TYPE) i + 3) / n;
   10210:	02177653          	fadd.d	fa2,fa4,ft1
      y_2[i] = ((DATA_TYPE) i + 4) / n;
   10214:	020777d3          	fadd.d	fa5,fa4,ft0
      x1[i] = ((DATA_TYPE) i) / n;
   10218:	1ad77553          	fdiv.d	fa0,fa4,fa3
      y_1[i] = ((DATA_TYPE) i + 3) / n;
   1021c:	00b488b3          	add	a7,s1,a1
      y_2[i] = ((DATA_TYPE) i + 4) / n;
   10220:	00b90833          	add	a6,s2,a1
   10224:	000e0713          	mv	a4,t3
      for (j = 0; j < n; j++)
   10228:	00000793          	li	a5,0
      x2[i] = ((DATA_TYPE) i + 1) / n;
   1022c:	1ad5f5d3          	fdiv.d	fa1,fa1,fa3
      x1[i] = ((DATA_TYPE) i) / n;
   10230:	00aeb027          	fsd	fa0,0(t4)
      y_1[i] = ((DATA_TYPE) i + 3) / n;
   10234:	1ad67653          	fdiv.d	fa2,fa2,fa3
      x2[i] = ((DATA_TYPE) i + 1) / n;
   10238:	00b33027          	fsd	fa1,0(t1)
      y_2[i] = ((DATA_TYPE) i + 4) / n;
   1023c:	1ad7f7d3          	fdiv.d	fa5,fa5,fa3
      y_1[i] = ((DATA_TYPE) i + 3) / n;
   10240:	00c8b027          	fsd	fa2,0(a7)
      y_2[i] = ((DATA_TYPE) i + 4) / n;
   10244:	00f83027          	fsd	fa5,0(a6)
	A[i][j] = ((DATA_TYPE) i*j) / N;
   10248:	d20787d3          	fcvt.d.w	fa5,a5
      for (j = 0; j < n; j++)
   1024c:	00870713          	addi	a4,a4,8
   10250:	0017879b          	addiw	a5,a5,1
	A[i][j] = ((DATA_TYPE) i*j) / N;
   10254:	12e7f7d3          	fmul.d	fa5,fa5,fa4
   10258:	1ad7f7d3          	fdiv.d	fa5,fa5,fa3
   1025c:	fef73c27          	fsd	fa5,-8(a4)
      for (j = 0; j < n; j++)
   10260:	fec794e3          	bne	a5,a2,10248 <main+0x108>
  for (i = 0; i < n; i++)
   10264:	0015051b          	addiw	a0,a0,1
   10268:	00de0e33          	add	t3,t3,a3
   1026c:	00858593          	addi	a1,a1,8
   10270:	f8f518e3          	bne	a0,a5,10200 <main+0xc0>
   10274:	07a1a537          	lui	a0,0x7a1a
   10278:	d0050513          	addi	a0,a0,-768 # 7a19d00 <__BSS_END__+0x79fffe8>
   1027c:	ffff8837          	lui	a6,0xffff8
  for (i = 0; i < _PB_N; i++)
   10280:	000085b7          	lui	a1,0x8
   10284:	00098c13          	mv	s8,s3
   10288:	00da86b3          	add	a3,s5,a3
   1028c:	00aa8533          	add	a0,s5,a0
  for (i = 0; i < n; i++)
   10290:	00098613          	mv	a2,s3
   10294:	30080813          	addi	a6,a6,768 # ffffffffffff8300 <__BSS_END__+0xfffffffffffde5e8>
  for (i = 0; i < _PB_N; i++)
   10298:	d0058593          	addi	a1,a1,-768 # 7d00 <exit-0x8420>
      x1[i] = x1[i] + A[i][j] * y_1[j];
   1029c:	00063787          	fld	fa5,0(a2)
   102a0:	010687b3          	add	a5,a3,a6
   102a4:	00048713          	mv	a4,s1
   102a8:	0007b687          	fld	fa3,0(a5)
   102ac:	00073707          	fld	fa4,0(a4)
    for (j = 0; j < _PB_N; j++)
   102b0:	00878793          	addi	a5,a5,8
   102b4:	00870713          	addi	a4,a4,8
      x1[i] = x1[i] + A[i][j] * y_1[j];
   102b8:	7ae6f7c3          	fmadd.d	fa5,fa3,fa4,fa5
   102bc:	00f63027          	fsd	fa5,0(a2)
    for (j = 0; j < _PB_N; j++)
   102c0:	fef694e3          	bne	a3,a5,102a8 <main+0x168>
  for (i = 0; i < _PB_N; i++)
   102c4:	00b686b3          	add	a3,a3,a1
   102c8:	00860613          	addi	a2,a2,8
   102cc:	fca698e3          	bne	a3,a0,1029c <main+0x15c>
   102d0:	07a126b7          	lui	a3,0x7a12
    for (j = 0; j < _PB_N; j++)
   102d4:	000085b7          	lui	a1,0x8
   102d8:	000a0b13          	mv	s6,s4
   102dc:	00da86b3          	add	a3,s5,a3
  for (i = 0; i < _PB_N; i++)
   102e0:	000a0613          	mv	a2,s4
   102e4:	f85ee837          	lui	a6,0xf85ee
    for (j = 0; j < _PB_N; j++)
   102e8:	d0058593          	addi	a1,a1,-768 # 7d00 <exit-0x8420>
      x2[i] = x2[i] + A[j][i] * y_2[j];
   102ec:	00063787          	fld	fa5,0(a2)
   102f0:	010687b3          	add	a5,a3,a6
   102f4:	00090713          	mv	a4,s2
   102f8:	0007b687          	fld	fa3,0(a5)
   102fc:	00073707          	fld	fa4,0(a4)
    for (j = 0; j < _PB_N; j++)
   10300:	00b787b3          	add	a5,a5,a1
   10304:	00870713          	addi	a4,a4,8
      x2[i] = x2[i] + A[j][i] * y_2[j];
   10308:	7ae6f7c3          	fmadd.d	fa5,fa3,fa4,fa5
   1030c:	00f63027          	fsd	fa5,0(a2)
    for (j = 0; j < _PB_N; j++)
   10310:	fef694e3          	bne	a3,a5,102f8 <main+0x1b8>
  for (i = 0; i < _PB_N; i++)
   10314:	00868693          	addi	a3,a3,8 # 7a12008 <__BSS_END__+0x79f82f0>
   10318:	00860613          	addi	a2,a2,8
   1031c:	fca698e3          	bne	a3,a0,102ec <main+0x1ac>
  polybench_stop_instruments;
  polybench_print_instruments;

  /* Prevent dead-code elimination. All live-out data must be printed
     by the function call in argument. */
  polybench_prevent_dce(print_array(n, POLYBENCH_ARRAY(x1), POLYBENCH_ARRAY(x2)));
   10320:	02a00793          	li	a5,42
   10324:	0177d863          	bge	a5,s7,10334 <main+0x1f4>
   10328:	00043783          	ld	a5,0(s0)
   1032c:	0007c783          	lbu	a5,0(a5)
   10330:	06078663          	beqz	a5,1039c <main+0x25c>

  /* Be clean. */
  POLYBENCH_FREE_ARRAY(A);
   10334:	000a8513          	mv	a0,s5
   10338:	632000ef          	jal	ra,1096a <free>
  POLYBENCH_FREE_ARRAY(x1);
   1033c:	00098513          	mv	a0,s3
   10340:	62a000ef          	jal	ra,1096a <free>
  POLYBENCH_FREE_ARRAY(x2);
   10344:	000a0513          	mv	a0,s4
   10348:	622000ef          	jal	ra,1096a <free>
  POLYBENCH_FREE_ARRAY(y_1);
   1034c:	00048513          	mv	a0,s1
   10350:	61a000ef          	jal	ra,1096a <free>
  POLYBENCH_FREE_ARRAY(y_2);
   10354:	00090513          	mv	a0,s2
   10358:	612000ef          	jal	ra,1096a <free>

  return 0;
}
   1035c:	06813083          	ld	ra,104(sp)
   10360:	06013403          	ld	s0,96(sp)
   10364:	05813483          	ld	s1,88(sp)
   10368:	05013903          	ld	s2,80(sp)
   1036c:	04813983          	ld	s3,72(sp)
   10370:	04013a03          	ld	s4,64(sp)
   10374:	03813a83          	ld	s5,56(sp)
   10378:	03013b03          	ld	s6,48(sp)
   1037c:	02813b83          	ld	s7,40(sp)
   10380:	02013c03          	ld	s8,32(sp)
   10384:	01813c83          	ld	s9,24(sp)
   10388:	01013d03          	ld	s10,16(sp)
   1038c:	00813d83          	ld	s11,8(sp)
   10390:	00000513          	li	a0,0
   10394:	07010113          	addi	sp,sp,112
   10398:	00008067          	ret
    fprintf (stderr, DATA_PRINTF_MODIFIER, x1[i]);
   1039c:	000197b7          	lui	a5,0x19
   103a0:	fe87bb83          	ld	s7,-24(a5) # 18fe8 <stderr>
  for (i = 0; i < n; i++) {
   103a4:	00001d37          	lui	s10,0x1
   103a8:	00000413          	li	s0,0
   103ac:	00016cb7          	lui	s9,0x16
    fprintf (stderr, DATA_PRINTF_MODIFIER, x2[i]);
   103b0:	01400d93          	li	s11,20
  for (i = 0; i < n; i++) {
   103b4:	fa0d0d13          	addi	s10,s10,-96 # fa0 <exit-0xf180>
    fprintf (stderr, DATA_PRINTF_MODIFIER, x1[i]);
   103b8:	000c3603          	ld	a2,0(s8)
   103bc:	680c8593          	addi	a1,s9,1664 # 16680 <__func__.0+0x18>
   103c0:	000b8513          	mv	a0,s7
   103c4:	239010ef          	jal	ra,11dfc <fprintf>
    fprintf (stderr, DATA_PRINTF_MODIFIER, x2[i]);
   103c8:	000b3603          	ld	a2,0(s6)
   103cc:	680c8593          	addi	a1,s9,1664
   103d0:	000b8513          	mv	a0,s7
   103d4:	229010ef          	jal	ra,11dfc <fprintf>
    if (i % 20 == 0) fprintf (stderr, "\n");
   103d8:	03b467bb          	remw	a5,s0,s11
  for (i = 0; i < n; i++) {
   103dc:	008c0c13          	addi	s8,s8,8
   103e0:	0014041b          	addiw	s0,s0,1
   103e4:	008b0b13          	addi	s6,s6,8
    if (i % 20 == 0) fprintf (stderr, "\n");
   103e8:	00078663          	beqz	a5,103f4 <main+0x2b4>
  for (i = 0; i < n; i++) {
   103ec:	fda416e3          	bne	s0,s10,103b8 <main+0x278>
   103f0:	f45ff06f          	j	10334 <main+0x1f4>
    if (i % 20 == 0) fprintf (stderr, "\n");
   103f4:	000b8593          	mv	a1,s7
   103f8:	00a00513          	li	a0,10
   103fc:	2cd010ef          	jal	ra,11ec8 <fputc>
  for (i = 0; i < n; i++) {
   10400:	fba41ce3          	bne	s0,s10,103b8 <main+0x278>
   10404:	f31ff06f          	j	10334 <main+0x1f4>

0000000000010408 <_start>:
   10408:	00009197          	auipc	gp,0x9
   1040c:	3f818193          	addi	gp,gp,1016 # 19800 <__global_pointer$>
   10410:	850a                	mv	a0,sp
   10412:	00000593          	li	a1,0
   10416:	ff017113          	andi	sp,sp,-16
   1041a:	a009                	j	1041c <_start_c>

000000000001041c <_start_c>:
   1041c:	410c                	lw	a1,0(a0)
   1041e:	00850613          	addi	a2,a0,8
   10422:	4781                	li	a5,0
   10424:	00009717          	auipc	a4,0x9
   10428:	e2473703          	ld	a4,-476(a4) # 19248 <_GLOBAL_OFFSET_TABLE_+0x50>
   1042c:	00009697          	auipc	a3,0x9
   10430:	dec6b683          	ld	a3,-532(a3) # 19218 <_GLOBAL_OFFSET_TABLE_+0x20>
   10434:	00009517          	auipc	a0,0x9
   10438:	dfc53503          	ld	a0,-516(a0) # 19230 <_GLOBAL_OFFSET_TABLE_+0x38>
   1043c:	a6ed                	j	10826 <__libc_start_main>

000000000001043e <deregister_tm_clones>:
   1043e:	9e818793          	addi	a5,gp,-1560 # 191e8 <__TMC_END__>
   10442:	9e818713          	addi	a4,gp,-1560 # 191e8 <__TMC_END__>
   10446:	00f70863          	beq	a4,a5,10456 <deregister_tm_clones+0x18>
   1044a:	00000793          	li	a5,0
   1044e:	c781                	beqz	a5,10456 <deregister_tm_clones+0x18>
   10450:	9e818513          	addi	a0,gp,-1560 # 191e8 <__TMC_END__>
   10454:	8782                	jr	a5
   10456:	8082                	ret

0000000000010458 <register_tm_clones>:
   10458:	9e818793          	addi	a5,gp,-1560 # 191e8 <__TMC_END__>
   1045c:	9e818593          	addi	a1,gp,-1560 # 191e8 <__TMC_END__>
   10460:	8d9d                	sub	a1,a1,a5
   10462:	4035d793          	srai	a5,a1,0x3
   10466:	91fd                	srli	a1,a1,0x3f
   10468:	95be                	add	a1,a1,a5
   1046a:	8585                	srai	a1,a1,0x1
   1046c:	c599                	beqz	a1,1047a <register_tm_clones+0x22>
   1046e:	00000793          	li	a5,0
   10472:	c781                	beqz	a5,1047a <register_tm_clones+0x22>
   10474:	9e818513          	addi	a0,gp,-1560 # 191e8 <__TMC_END__>
   10478:	8782                	jr	a5
   1047a:	8082                	ret

000000000001047c <__do_global_dtors_aux>:
   1047c:	1141                	addi	sp,sp,-16
   1047e:	e022                	sd	s0,0(sp)
   10480:	ac81c783          	lbu	a5,-1336(gp) # 192c8 <completed.1>
   10484:	e406                	sd	ra,8(sp)
   10486:	e385                	bnez	a5,104a6 <__do_global_dtors_aux+0x2a>
   10488:	fb7ff0ef          	jal	ra,1043e <deregister_tm_clones>
   1048c:	00000793          	li	a5,0
   10490:	cb81                	beqz	a5,104a0 <__do_global_dtors_aux+0x24>
   10492:	655d                	lui	a0,0x17
   10494:	4d850513          	addi	a0,a0,1240 # 174d8 <__FRAME_END__>
   10498:	00000097          	auipc	ra,0x0
   1049c:	000000e7          	jalr	zero # 0 <exit-0x10120>
   104a0:	4785                	li	a5,1
   104a2:	acf18423          	sb	a5,-1336(gp) # 192c8 <completed.1>
   104a6:	60a2                	ld	ra,8(sp)
   104a8:	6402                	ld	s0,0(sp)
   104aa:	0141                	addi	sp,sp,16
   104ac:	8082                	ret

00000000000104ae <frame_dummy>:
   104ae:	00000793          	li	a5,0
   104b2:	cf99                	beqz	a5,104d0 <frame_dummy+0x22>
   104b4:	655d                	lui	a0,0x17
   104b6:	1141                	addi	sp,sp,-16
   104b8:	ad018593          	addi	a1,gp,-1328 # 192d0 <object.0>
   104bc:	4d850513          	addi	a0,a0,1240 # 174d8 <__FRAME_END__>
   104c0:	e406                	sd	ra,8(sp)
   104c2:	00000097          	auipc	ra,0x0
   104c6:	000000e7          	jalr	zero # 0 <exit-0x10120>
   104ca:	60a2                	ld	ra,8(sp)
   104cc:	0141                	addi	sp,sp,16
   104ce:	b769                	j	10458 <register_tm_clones>
   104d0:	b761                	j	10458 <register_tm_clones>
	...

00000000000104d4 <polybench_flush_cache.part.0>:
#ifdef _OPENMP
#pragma omp parallel for
#endif
  for (i = 0; i < cs; i++)
    tmp += flush[i];
  assert (tmp <= 10.0);
   104d4:	000166b7          	lui	a3,0x16
   104d8:	000165b7          	lui	a1,0x16
   104dc:	00016537          	lui	a0,0x16
void polybench_flush_cache()
   104e0:	ff010113          	addi	sp,sp,-16
  assert (tmp <= 10.0);
   104e4:	66868693          	addi	a3,a3,1640 # 16668 <__func__.0>
   104e8:	06000613          	li	a2,96
   104ec:	5b058593          	addi	a1,a1,1456 # 165b0 <__clzdi2+0x4a>
   104f0:	61850513          	addi	a0,a0,1560 # 16618 <__clzdi2+0xb2>
void polybench_flush_cache()
   104f4:	00113423          	sd	ra,8(sp)
  assert (tmp <= 10.0);
   104f8:	362000ef          	jal	ra,1085a <__assert_fail>

00000000000104fc <polybench_flush_cache>:
  double* flush = (double*) calloc (cs, sizeof(double));
   104fc:	00400537          	lui	a0,0x400
{
   10500:	ff010113          	addi	sp,sp,-16
  double* flush = (double*) calloc (cs, sizeof(double));
   10504:	00800593          	li	a1,8
   10508:	10050513          	addi	a0,a0,256 # 400100 <__BSS_END__+0x3e63e8>
{
   1050c:	00113423          	sd	ra,8(sp)
  double* flush = (double*) calloc (cs, sizeof(double));
   10510:	3ac000ef          	jal	ra,108bc <calloc>
   10514:	02001737          	lui	a4,0x2001
  double tmp = 0.0;
   10518:	f20007d3          	fmv.d.x	fa5,zero
  for (i = 0; i < cs; i++)
   1051c:	80070713          	addi	a4,a4,-2048 # 2000800 <__BSS_END__+0x1fe6ae8>
   10520:	00050793          	mv	a5,a0
   10524:	00e50733          	add	a4,a0,a4
    tmp += flush[i];
   10528:	0007b707          	fld	fa4,0(a5)
  for (i = 0; i < cs; i++)
   1052c:	00878793          	addi	a5,a5,8
    tmp += flush[i];
   10530:	02e7f7d3          	fadd.d	fa5,fa5,fa4
  for (i = 0; i < cs; i++)
   10534:	fef71ae3          	bne	a4,a5,10528 <polybench_flush_cache+0x2c>
  assert (tmp <= 10.0);
   10538:	a681b707          	fld	fa4,-1432(gp) # 19268 <__SDATA_BEGIN__>
   1053c:	a2e787d3          	fle.d	a5,fa5,fa4
   10540:	00078863          	beqz	a5,10550 <polybench_flush_cache+0x54>
  free (flush);
}
   10544:	00813083          	ld	ra,8(sp)
   10548:	01010113          	addi	sp,sp,16
  free (flush);
   1054c:	41e0006f          	j	1096a <free>
   10550:	f85ff0ef          	jal	ra,104d4 <polybench_flush_cache.part.0>

0000000000010554 <polybench_prepare_instruments>:
  double* flush = (double*) calloc (cs, sizeof(double));
   10554:	00400537          	lui	a0,0x400

#endif
/* ! POLYBENCH_PAPI */

void polybench_prepare_instruments()
{
   10558:	ff010113          	addi	sp,sp,-16
  double* flush = (double*) calloc (cs, sizeof(double));
   1055c:	00800593          	li	a1,8
   10560:	10050513          	addi	a0,a0,256 # 400100 <__BSS_END__+0x3e63e8>
{
   10564:	00113423          	sd	ra,8(sp)
  double* flush = (double*) calloc (cs, sizeof(double));
   10568:	354000ef          	jal	ra,108bc <calloc>
   1056c:	02001737          	lui	a4,0x2001
  double tmp = 0.0;
   10570:	f20007d3          	fmv.d.x	fa5,zero
  for (i = 0; i < cs; i++)
   10574:	80070713          	addi	a4,a4,-2048 # 2000800 <__BSS_END__+0x1fe6ae8>
   10578:	00050793          	mv	a5,a0
   1057c:	00e50733          	add	a4,a0,a4
    tmp += flush[i];
   10580:	0007b707          	fld	fa4,0(a5)
  for (i = 0; i < cs; i++)
   10584:	00878793          	addi	a5,a5,8
    tmp += flush[i];
   10588:	02e7f7d3          	fadd.d	fa5,fa5,fa4
  for (i = 0; i < cs; i++)
   1058c:	fef71ae3          	bne	a4,a5,10580 <polybench_prepare_instruments+0x2c>
  assert (tmp <= 10.0);
   10590:	a681b707          	fld	fa4,-1432(gp) # 19268 <__SDATA_BEGIN__>
   10594:	a2e787d3          	fle.d	a5,fa5,fa4
   10598:	00078863          	beqz	a5,105a8 <polybench_prepare_instruments+0x54>
  polybench_flush_cache ();
#endif
#ifdef POLYBENCH_LINUX_FIFO_SCHEDULER
  polybench_linux_fifo_scheduler ();
#endif
}
   1059c:	00813083          	ld	ra,8(sp)
   105a0:	01010113          	addi	sp,sp,16
  free (flush);
   105a4:	3c60006f          	j	1096a <free>
   105a8:	f2dff0ef          	jal	ra,104d4 <polybench_flush_cache.part.0>

00000000000105ac <polybench_timer_start>:
  double* flush = (double*) calloc (cs, sizeof(double));
   105ac:	00400537          	lui	a0,0x400


void polybench_timer_start()
{
   105b0:	ff010113          	addi	sp,sp,-16
  double* flush = (double*) calloc (cs, sizeof(double));
   105b4:	00800593          	li	a1,8
   105b8:	10050513          	addi	a0,a0,256 # 400100 <__BSS_END__+0x3e63e8>
{
   105bc:	00113423          	sd	ra,8(sp)
  double* flush = (double*) calloc (cs, sizeof(double));
   105c0:	2fc000ef          	jal	ra,108bc <calloc>
   105c4:	02001737          	lui	a4,0x2001
  double tmp = 0.0;
   105c8:	f20007d3          	fmv.d.x	fa5,zero
  for (i = 0; i < cs; i++)
   105cc:	80070713          	addi	a4,a4,-2048 # 2000800 <__BSS_END__+0x1fe6ae8>
   105d0:	00050793          	mv	a5,a0
   105d4:	00e50733          	add	a4,a0,a4
    tmp += flush[i];
   105d8:	0007b707          	fld	fa4,0(a5)
  for (i = 0; i < cs; i++)
   105dc:	00878793          	addi	a5,a5,8
    tmp += flush[i];
   105e0:	02e7f7d3          	fadd.d	fa5,fa5,fa4
  for (i = 0; i < cs; i++)
   105e4:	fef71ae3          	bne	a4,a5,105d8 <polybench_timer_start+0x2c>
  assert (tmp <= 10.0);
   105e8:	a681b707          	fld	fa4,-1432(gp) # 19268 <__SDATA_BEGIN__>
   105ec:	a2e787d3          	fle.d	a5,fa5,fa4
   105f0:	00078c63          	beqz	a5,10608 <polybench_timer_start+0x5c>
  free (flush);
   105f4:	376000ef          	jal	ra,1096a <free>
#ifndef POLYBENCH_CYCLE_ACCURATE_TIMER
  polybench_t_start = rtclock ();
#else
  polybench_c_start = rdtsc ();
#endif
}
   105f8:	00813083          	ld	ra,8(sp)
  polybench_t_start = rtclock ();
   105fc:	aa01b823          	sd	zero,-1360(gp) # 192b0 <polybench_t_start>
}
   10600:	01010113          	addi	sp,sp,16
   10604:	00008067          	ret
   10608:	ecdff0ef          	jal	ra,104d4 <polybench_flush_cache.part.0>

000000000001060c <polybench_timer_stop>:


void polybench_timer_stop()
{
#ifndef POLYBENCH_CYCLE_ACCURATE_TIMER
  polybench_t_end = rtclock ();
   1060c:	aa01b423          	sd	zero,-1368(gp) # 192a8 <polybench_t_end>
  polybench_c_end = rdtsc ();
#endif
#ifdef POLYBENCH_LINUX_FIFO_SCHEDULER
  polybench_linux_standard_scheduler ();
#endif
}
   10610:	00008067          	ret

0000000000010614 <polybench_timer_print>:
	printf ("%0.2lf\n",
		(__polybench_program_total_flops /
		 (double)(polybench_t_end - polybench_t_start)) / 1000000000);
#else
# ifndef POLYBENCH_CYCLE_ACCURATE_TIMER
      printf ("%0.6f\n", polybench_t_end - polybench_t_start);
   10614:	aa81b707          	fld	fa4,-1368(gp) # 192a8 <polybench_t_end>
   10618:	ab01b787          	fld	fa5,-1360(gp) # 192b0 <polybench_t_start>
   1061c:	00016537          	lui	a0,0x16
   10620:	62850513          	addi	a0,a0,1576 # 16628 <__clzdi2+0xc2>
   10624:	0af777d3          	fsub.d	fa5,fa4,fa5
   10628:	e20785d3          	fmv.x.d	a1,fa5
   1062c:	1eb0106f          	j	12016 <printf>

0000000000010630 <polybench_alloc_data>:
static
void *
xmalloc (size_t num)
{
  void* new = NULL;
  int ret = posix_memalign (&new, 32, num);
   10630:	02a58633          	mul	a2,a1,a0
  return new;
}


void* polybench_alloc_data(unsigned long long int n, int elt_size)
{
   10634:	fe010113          	addi	sp,sp,-32
  int ret = posix_memalign (&new, 32, num);
   10638:	02000593          	li	a1,32
   1063c:	00810513          	addi	a0,sp,8
{
   10640:	00113c23          	sd	ra,24(sp)
  int ret = posix_memalign (&new, 32, num);
   10644:	692010ef          	jal	ra,11cd6 <posix_memalign>
   10648:	00051c63          	bnez	a0,10660 <polybench_alloc_data+0x30>
   1064c:	00813503          	ld	a0,8(sp)
  if (! new || ret)
   10650:	00050863          	beqz	a0,10660 <polybench_alloc_data+0x30>
  size_t val = n;
  val *= elt_size;
  void* ret = xmalloc (val);

  return ret;
}
   10654:	01813083          	ld	ra,24(sp)
   10658:	02010113          	addi	sp,sp,32
   1065c:	00008067          	ret
      fprintf (stderr, "[PolyBench] posix_memalign: cannot allocate memory");
   10660:	000197b7          	lui	a5,0x19
   10664:	fe87b683          	ld	a3,-24(a5) # 18fe8 <stderr>
   10668:	00016537          	lui	a0,0x16
   1066c:	03200613          	li	a2,50
   10670:	00100593          	li	a1,1
   10674:	63050513          	addi	a0,a0,1584 # 16630 <__clzdi2+0xca>
   10678:	13b010ef          	jal	ra,11fb2 <fwrite>
      exit (1);
   1067c:	00100513          	li	a0,1
   10680:	aa1ff0ef          	jal	ra,10120 <exit>

0000000000010684 <_init>:
   10684:	8082                	ret

0000000000010686 <__init_ssp>:
   10686:	8082                	ret

0000000000010688 <__init_libc>:
   10688:	7109                	addi	sp,sp,-384
   1068a:	f2ca                	sd	s2,352(sp)
   1068c:	03010913          	addi	s2,sp,48
   10690:	faa2                	sd	s0,368(sp)
   10692:	f6a6                	sd	s1,360(sp)
   10694:	842e                	mv	s0,a1
   10696:	84aa                	mv	s1,a0
   10698:	13000613          	li	a2,304
   1069c:	4581                	li	a1,0
   1069e:	854a                	mv	a0,s2
   106a0:	fe86                	sd	ra,376(sp)
   106a2:	324030ef          	jal	ra,139c6 <memset>
   106a6:	00009797          	auipc	a5,0x9
   106aa:	b6a7b783          	ld	a5,-1174(a5) # 19210 <_GLOBAL_OFFSET_TABLE_+0x18>
   106ae:	e384                	sd	s1,0(a5)
   106b0:	4701                	li	a4,0
   106b2:	00371793          	slli	a5,a4,0x3
   106b6:	00f486b3          	add	a3,s1,a5
   106ba:	6294                	ld	a3,0(a3)
   106bc:	0705                	addi	a4,a4,1
   106be:	faf5                	bnez	a3,106b2 <__init_libc+0x2a>
   106c0:	07a1                	addi	a5,a5,8
   106c2:	00f48533          	add	a0,s1,a5
   106c6:	b1018493          	addi	s1,gp,-1264 # 19310 <__libc>
   106ca:	e488                	sd	a0,8(s1)
   106cc:	02500713          	li	a4,37
   106d0:	611c                	ld	a5,0(a0)
   106d2:	efd5                	bnez	a5,1078e <__init_libc+0x106>
   106d4:	77ca                	ld	a5,176(sp)
   106d6:	b0f1b423          	sd	a5,-1272(gp) # 19308 <__hwcap>
   106da:	77d2                	ld	a5,304(sp)
   106dc:	c399                	beqz	a5,106e2 <__init_libc+0x5a>
   106de:	b0f1b023          	sd	a5,-1280(gp) # 19300 <__sysinfo>
   106e2:	7786                	ld	a5,96(sp)
   106e4:	f89c                	sd	a5,48(s1)
   106e6:	e801                	bnez	s0,106f6 <__init_libc+0x6e>
   106e8:	77b2                	ld	a5,296(sp)
   106ea:	00006417          	auipc	s0,0x6
   106ee:	f9e40413          	addi	s0,s0,-98 # 16688 <__func__.0+0x20>
   106f2:	c391                	beqz	a5,106f6 <__init_libc+0x6e>
   106f4:	843e                	mv	s0,a5
   106f6:	00009797          	auipc	a5,0x9
   106fa:	b6a7b783          	ld	a5,-1174(a5) # 19260 <_GLOBAL_OFFSET_TABLE_+0x68>
   106fe:	00009717          	auipc	a4,0x9
   10702:	b2273703          	ld	a4,-1246(a4) # 19220 <_GLOBAL_OFFSET_TABLE_+0x28>
   10706:	e380                	sd	s0,0(a5)
   10708:	e300                	sd	s0,0(a4)
   1070a:	02f00693          	li	a3,47
   1070e:	0405                	addi	s0,s0,1
   10710:	fff44783          	lbu	a5,-1(s0)
   10714:	ebc1                	bnez	a5,107a4 <__init_libc+0x11c>
   10716:	854a                	mv	a0,s2
   10718:	5b6030ef          	jal	ra,13cce <__init_tls>
   1071c:	756e                	ld	a0,248(sp)
   1071e:	f69ff0ef          	jal	ra,10686 <__init_ssp>
   10722:	672a                	ld	a4,136(sp)
   10724:	67ca                	ld	a5,144(sp)
   10726:	00f71863          	bne	a4,a5,10736 <__init_libc+0xae>
   1072a:	676a                	ld	a4,152(sp)
   1072c:	778a                	ld	a5,160(sp)
   1072e:	00f71463          	bne	a4,a5,10736 <__init_libc+0xae>
   10732:	77ae                	ld	a5,232(sp)
   10734:	c3d9                	beqz	a5,107ba <__init_libc+0x132>
   10736:	f002                	sd	zero,32(sp)
   10738:	4785                	li	a5,1
   1073a:	f402                	sd	zero,40(sp)
   1073c:	d03e                	sw	a5,32(sp)
   1073e:	4789                	li	a5,2
   10740:	d43e                	sw	a5,40(sp)
   10742:	083c                	addi	a5,sp,24
   10744:	ec02                	sd	zero,24(sp)
   10746:	e402                	sd	zero,8(sp)
   10748:	e802                	sd	zero,16(sp)
   1074a:	04900893          	li	a7,73
   1074e:	853e                	mv	a0,a5
   10750:	458d                	li	a1,3
   10752:	0030                	addi	a2,sp,8
   10754:	4681                	li	a3,0
   10756:	4721                	li	a4,8
   10758:	00000073          	ecall
   1075c:	2501                	sext.w	a0,a0
   1075e:	02054563          	bltz	a0,10788 <__init_libc+0x100>
   10762:	6621                	lui	a2,0x8
   10764:	00006597          	auipc	a1,0x6
   10768:	f2c58593          	addi	a1,a1,-212 # 16690 <__func__.0+0x28>
   1076c:	0609                	addi	a2,a2,2
   1076e:	0067d703          	lhu	a4,6(a5)
   10772:	02077713          	andi	a4,a4,32
   10776:	cf05                	beqz	a4,107ae <__init_libc+0x126>
   10778:	03800893          	li	a7,56
   1077c:	f9c00513          	li	a0,-100
   10780:	00000073          	ecall
   10784:	02055563          	bgez	a0,107ae <__init_libc+0x126>
   10788:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   1078c:	9002                	ebreak
   1078e:	00f76963          	bltu	a4,a5,107a0 <__init_libc+0x118>
   10792:	6514                	ld	a3,8(a0)
   10794:	078e                	slli	a5,a5,0x3
   10796:	16078793          	addi	a5,a5,352
   1079a:	978a                	add	a5,a5,sp
   1079c:	ecd7b823          	sd	a3,-304(a5)
   107a0:	0541                	addi	a0,a0,16
   107a2:	b73d                	j	106d0 <__init_libc+0x48>
   107a4:	00d79363          	bne	a5,a3,107aa <__init_libc+0x122>
   107a8:	e300                	sd	s0,0(a4)
   107aa:	0405                	addi	s0,s0,1
   107ac:	b795                	j	10710 <__init_libc+0x88>
   107ae:	07a1                	addi	a5,a5,8
   107b0:	faf91fe3          	bne	s2,a5,1076e <__init_libc+0xe6>
   107b4:	4785                	li	a5,1
   107b6:	00f48123          	sb	a5,2(s1)
   107ba:	70f6                	ld	ra,376(sp)
   107bc:	7456                	ld	s0,368(sp)
   107be:	74b6                	ld	s1,360(sp)
   107c0:	7916                	ld	s2,352(sp)
   107c2:	6119                	addi	sp,sp,384
   107c4:	8082                	ret

00000000000107c6 <__libc_start_init>:
   107c6:	1101                	addi	sp,sp,-32
   107c8:	00009317          	auipc	t1,0x9
   107cc:	a5033303          	ld	t1,-1456(t1) # 19218 <_GLOBAL_OFFSET_TABLE_+0x20>
   107d0:	e822                	sd	s0,16(sp)
   107d2:	e426                	sd	s1,8(sp)
   107d4:	ec06                	sd	ra,24(sp)
   107d6:	00009417          	auipc	s0,0x9
   107da:	a8243403          	ld	s0,-1406(s0) # 19258 <_GLOBAL_OFFSET_TABLE_+0x60>
   107de:	9302                	jalr	t1
   107e0:	00009497          	auipc	s1,0x9
   107e4:	a604b483          	ld	s1,-1440(s1) # 19240 <_GLOBAL_OFFSET_TABLE_+0x48>
   107e8:	00946763          	bltu	s0,s1,107f6 <__libc_start_init+0x30>
   107ec:	60e2                	ld	ra,24(sp)
   107ee:	6442                	ld	s0,16(sp)
   107f0:	64a2                	ld	s1,8(sp)
   107f2:	6105                	addi	sp,sp,32
   107f4:	8082                	ret
   107f6:	601c                	ld	a5,0(s0)
   107f8:	0421                	addi	s0,s0,8
   107fa:	9782                	jalr	a5
   107fc:	b7f5                	j	107e8 <__libc_start_init+0x22>

00000000000107fe <libc_start_main_stage2>:
   107fe:	7179                	addi	sp,sp,-48
   10800:	f022                	sd	s0,32(sp)
   10802:	00158413          	addi	s0,a1,1
   10806:	040e                	slli	s0,s0,0x3
   10808:	f406                	sd	ra,40(sp)
   1080a:	ec26                	sd	s1,24(sp)
   1080c:	e84a                	sd	s2,16(sp)
   1080e:	84ae                	mv	s1,a1
   10810:	892a                	mv	s2,a0
   10812:	9432                	add	s0,s0,a2
   10814:	e432                	sd	a2,8(sp)
   10816:	fb1ff0ef          	jal	ra,107c6 <__libc_start_init>
   1081a:	65a2                	ld	a1,8(sp)
   1081c:	8622                	mv	a2,s0
   1081e:	8526                	mv	a0,s1
   10820:	9902                	jalr	s2
   10822:	8ffff0ef          	jal	ra,10120 <exit>

0000000000010826 <__libc_start_main>:
   10826:	7179                	addi	sp,sp,-48
   10828:	f022                	sd	s0,32(sp)
   1082a:	ec26                	sd	s1,24(sp)
   1082c:	842e                	mv	s0,a1
   1082e:	84aa                	mv	s1,a0
   10830:	00158513          	addi	a0,a1,1
   10834:	620c                	ld	a1,0(a2)
   10836:	050e                	slli	a0,a0,0x3
   10838:	9532                	add	a0,a0,a2
   1083a:	f406                	sd	ra,40(sp)
   1083c:	e432                	sd	a2,8(sp)
   1083e:	e4bff0ef          	jal	ra,10688 <__init_libc>
   10842:	00000797          	auipc	a5,0x0
   10846:	fbc78793          	addi	a5,a5,-68 # 107fe <libc_start_main_stage2>
   1084a:	85a2                	mv	a1,s0
   1084c:	7402                	ld	s0,32(sp)
   1084e:	6622                	ld	a2,8(sp)
   10850:	70a2                	ld	ra,40(sp)
   10852:	8526                	mv	a0,s1
   10854:	64e2                	ld	s1,24(sp)
   10856:	6145                	addi	sp,sp,48
   10858:	8782                	jr	a5

000000000001085a <__assert_fail>:
   1085a:	1141                	addi	sp,sp,-16
   1085c:	87b2                	mv	a5,a2
   1085e:	8736                	mv	a4,a3
   10860:	862a                	mv	a2,a0
   10862:	86ae                	mv	a3,a1
   10864:	00008517          	auipc	a0,0x8
   10868:	79c50513          	addi	a0,a0,1948 # 19000 <__stderr_FILE>
   1086c:	00006597          	auipc	a1,0x6
   10870:	e3458593          	addi	a1,a1,-460 # 166a0 <__func__.0+0x38>
   10874:	e406                	sd	ra,8(sp)
   10876:	586010ef          	jal	ra,11dfc <fprintf>
   1087a:	5c2030ef          	jal	ra,13e3c <abort>

000000000001087e <__funcs_on_exit>:
   1087e:	8082                	ret

0000000000010880 <__libc_exit_fini>:
   10880:	1101                	addi	sp,sp,-32
   10882:	e822                	sd	s0,16(sp)
   10884:	e426                	sd	s1,8(sp)
   10886:	ec06                	sd	ra,24(sp)
   10888:	00009417          	auipc	s0,0x9
   1088c:	98043403          	ld	s0,-1664(s0) # 19208 <_GLOBAL_OFFSET_TABLE_+0x10>
   10890:	00009497          	auipc	s1,0x9
   10894:	9984b483          	ld	s1,-1640(s1) # 19228 <_GLOBAL_OFFSET_TABLE_+0x30>
   10898:	0084eb63          	bltu	s1,s0,108ae <__libc_exit_fini+0x2e>
   1089c:	6442                	ld	s0,16(sp)
   1089e:	60e2                	ld	ra,24(sp)
   108a0:	64a2                	ld	s1,8(sp)
   108a2:	00009317          	auipc	t1,0x9
   108a6:	9a633303          	ld	t1,-1626(t1) # 19248 <_GLOBAL_OFFSET_TABLE_+0x50>
   108aa:	6105                	addi	sp,sp,32
   108ac:	8302                	jr	t1
   108ae:	ff843783          	ld	a5,-8(s0)
   108b2:	1461                	addi	s0,s0,-8
   108b4:	9782                	jalr	a5
   108b6:	b7cd                	j	10898 <__libc_exit_fini+0x18>

00000000000108b8 <allzerop>:
   108b8:	4501                	li	a0,0
   108ba:	8082                	ret

00000000000108bc <calloc>:
   108bc:	1101                	addi	sp,sp,-32
   108be:	ec06                	sd	ra,24(sp)
   108c0:	e822                	sd	s0,16(sp)
   108c2:	e426                	sd	s1,8(sp)
   108c4:	e04a                	sd	s2,0(sp)
   108c6:	c581                	beqz	a1,108ce <calloc+0x12>
   108c8:	02b537b3          	mulhu	a5,a0,a1
   108cc:	e3d9                	bnez	a5,10952 <calloc+0x96>
   108ce:	02a58433          	mul	s0,a1,a0
   108d2:	8522                	mv	a0,s0
   108d4:	2e0000ef          	jal	ra,10bb4 <malloc>
   108d8:	892a                	mv	s2,a0
   108da:	c149                	beqz	a0,1095c <calloc+0xa0>
   108dc:	f501a783          	lw	a5,-176(gp) # 19750 <__malloc_replaced>
   108e0:	e781                	bnez	a5,108e8 <calloc+0x2c>
   108e2:	2c2010ef          	jal	ra,11ba4 <__malloc_allzerop>
   108e6:	e93d                	bnez	a0,1095c <calloc+0xa0>
   108e8:	6705                	lui	a4,0x1
   108ea:	04e46a63          	bltu	s0,a4,1093e <calloc+0x82>
   108ee:	944a                	add	s0,s0,s2
   108f0:	177d                	addi	a4,a4,-1
   108f2:	00e47633          	and	a2,s0,a4
   108f6:	6485                	lui	s1,0x1
   108f8:	40c40533          	sub	a0,s0,a2
   108fc:	4581                	li	a1,0
   108fe:	0c8030ef          	jal	ra,139c6 <memset>
   10902:	41250433          	sub	s0,a0,s2
   10906:	02946c63          	bltu	s0,s1,1093e <calloc+0x82>
   1090a:	842a                	mv	s0,a0
   1090c:	409505b3          	sub	a1,a0,s1
   10910:	40a48833          	sub	a6,s1,a0
   10914:	ff843703          	ld	a4,-8(s0)
   10918:	ff043683          	ld	a3,-16(s0)
   1091c:	01040633          	add	a2,s0,a6
   10920:	8f55                	or	a4,a4,a3
   10922:	fb79                	bnez	a4,108f8 <calloc+0x3c>
   10924:	1441                	addi	s0,s0,-16
   10926:	fe8597e3          	bne	a1,s0,10914 <calloc+0x58>
   1092a:	4601                	li	a2,0
   1092c:	40c40533          	sub	a0,s0,a2
   10930:	4581                	li	a1,0
   10932:	094030ef          	jal	ra,139c6 <memset>
   10936:	41250433          	sub	s0,a0,s2
   1093a:	fc9478e3          	bgeu	s0,s1,1090a <calloc+0x4e>
   1093e:	8622                	mv	a2,s0
   10940:	6442                	ld	s0,16(sp)
   10942:	60e2                	ld	ra,24(sp)
   10944:	64a2                	ld	s1,8(sp)
   10946:	854a                	mv	a0,s2
   10948:	6902                	ld	s2,0(sp)
   1094a:	4581                	li	a1,0
   1094c:	6105                	addi	sp,sp,32
   1094e:	0780306f          	j	139c6 <memset>
   10952:	4a0030ef          	jal	ra,13df2 <__errno_location>
   10956:	47b1                	li	a5,12
   10958:	c11c                	sw	a5,0(a0)
   1095a:	4901                	li	s2,0
   1095c:	60e2                	ld	ra,24(sp)
   1095e:	6442                	ld	s0,16(sp)
   10960:	64a2                	ld	s1,8(sp)
   10962:	854a                	mv	a0,s2
   10964:	6902                	ld	s2,0(sp)
   10966:	6105                	addi	sp,sp,32
   10968:	8082                	ret

000000000001096a <free>:
   1096a:	a501                	j	10f6a <__libc_free>

000000000001096c <__simple_malloc>:
   1096c:	715d                	addi	sp,sp,-80
   1096e:	e486                	sd	ra,72(sp)
   10970:	e0a2                	sd	s0,64(sp)
   10972:	fc26                	sd	s1,56(sp)
   10974:	f84a                	sd	s2,48(sp)
   10976:	f44e                	sd	s3,40(sp)
   10978:	1e054063          	bltz	a0,10b58 <__simple_malloc+0x1ec>
   1097c:	842a                	mv	s0,a0
   1097e:	c961                	beqz	a0,10a4e <__simple_malloc+0xe2>
   10980:	4785                	li	a5,1
   10982:	20a7f763          	bgeu	a5,a0,10b90 <__simple_malloc+0x224>
   10986:	4789                	li	a5,2
   10988:	20a7f663          	bgeu	a5,a0,10b94 <__simple_malloc+0x228>
   1098c:	4791                	li	a5,4
   1098e:	20a7f663          	bgeu	a5,a0,10b9a <__simple_malloc+0x22e>
   10992:	47a1                	li	a5,8
   10994:	20a7f663          	bgeu	a5,a0,10ba0 <__simple_malloc+0x234>
   10998:	47c1                	li	a5,16
   1099a:	44bd                	li	s1,15
   1099c:	20a7f563          	bgeu	a5,a0,10ba6 <__simple_malloc+0x23a>
   109a0:	ba018513          	addi	a0,gp,-1120 # 193a0 <lock>
   109a4:	120030ef          	jal	ra,13ac4 <__lock>
   109a8:	b9018913          	addi	s2,gp,-1136 # 19390 <cur.0>
   109ac:	00093703          	ld	a4,0(s2)
   109b0:	b9818993          	addi	s3,gp,-1128 # 19398 <end.1>
   109b4:	0009b803          	ld	a6,0(s3)
   109b8:	40e007b3          	neg	a5,a4
   109bc:	8fe5                	and	a5,a5,s1
   109be:	97ba                	add	a5,a5,a4
   109c0:	00f93023          	sd	a5,0(s2)
   109c4:	40f80733          	sub	a4,a6,a5
   109c8:	12877b63          	bgeu	a4,s0,10afe <__simple_malloc+0x192>
   109cc:	b1018313          	addi	t1,gp,-1264 # 19310 <__libc>
   109d0:	03033683          	ld	a3,48(t1)
   109d4:	fff68593          	addi	a1,a3,-1
   109d8:	40d00e33          	neg	t3,a3
   109dc:	cbbd                	beqz	a5,10a52 <__simple_malloc+0xe6>
   109de:	b8818e93          	addi	t4,gp,-1144 # 19388 <brk.2>
   109e2:	000eb603          	ld	a2,0(t4)
   109e6:	1cc80363          	beq	a6,a2,10bac <__simple_malloc+0x240>
   109ea:	95a2                	add	a1,a1,s0
   109ec:	01c5f5b3          	and	a1,a1,t3
   109f0:	40858733          	sub	a4,a1,s0
   109f4:	0035d793          	srli	a5,a1,0x3
   109f8:	02e7f363          	bgeu	a5,a4,10a1e <__simple_malloc+0xb2>
   109fc:	ba418613          	addi	a2,gp,-1116 # 193a4 <mmap_step.3>
   10a00:	4218                	lw	a4,0(a2)
   10a02:	0009b783          	ld	a5,0(s3)
   10a06:	00093803          	ld	a6,0(s2)
   10a0a:	0017551b          	srliw	a0,a4,0x1
   10a0e:	00a696b3          	sll	a3,a3,a0
   10a12:	40868533          	sub	a0,a3,s0
   10a16:	410787b3          	sub	a5,a5,a6
   10a1a:	10a7e263          	bltu	a5,a0,10b1e <__simple_malloc+0x1b2>
   10a1e:	4781                	li	a5,0
   10a20:	577d                	li	a4,-1
   10a22:	02200693          	li	a3,34
   10a26:	460d                	li	a2,3
   10a28:	4501                	li	a0,0
   10a2a:	2fe010ef          	jal	ra,11d28 <__mmap>
   10a2e:	57fd                	li	a5,-1
   10a30:	84aa                	mv	s1,a0
   10a32:	14f50063          	beq	a0,a5,10b72 <__simple_malloc+0x206>
   10a36:	ba018513          	addi	a0,gp,-1120 # 193a0 <lock>
   10a3a:	154030ef          	jal	ra,13b8e <__unlock>
   10a3e:	60a6                	ld	ra,72(sp)
   10a40:	6406                	ld	s0,64(sp)
   10a42:	7942                	ld	s2,48(sp)
   10a44:	79a2                	ld	s3,40(sp)
   10a46:	8526                	mv	a0,s1
   10a48:	74e2                	ld	s1,56(sp)
   10a4a:	6161                	addi	sp,sp,80
   10a4c:	8082                	ret
   10a4e:	4405                	li	s0,1
   10a50:	bf05                	j	10980 <__simple_malloc+0x14>
   10a52:	0d600893          	li	a7,214
   10a56:	4501                	li	a0,0
   10a58:	00000073          	ecall
   10a5c:	03033683          	ld	a3,48(t1)
   10a60:	40a00633          	neg	a2,a0
   10a64:	b8818e93          	addi	t4,gp,-1144 # 19388 <brk.2>
   10a68:	fff68893          	addi	a7,a3,-1
   10a6c:	01167633          	and	a2,a2,a7
   10a70:	962a                	add	a2,a2,a0
   10a72:	00ceb023          	sd	a2,0(t4)
   10a76:	00c9b023          	sd	a2,0(s3)
   10a7a:	00c93023          	sd	a2,0(s2)
   10a7e:	41058733          	sub	a4,a1,a6
   10a82:	9722                	add	a4,a4,s0
   10a84:	973e                	add	a4,a4,a5
   10a86:	01c77733          	and	a4,a4,t3
   10a8a:	fff64793          	not	a5,a2
   10a8e:	0cf77163          	bgeu	a4,a5,10b50 <__simple_malloc+0x1e4>
   10a92:	00833683          	ld	a3,8(t1)
   10a96:	008005b7          	lui	a1,0x800
   10a9a:	00c70533          	add	a0,a4,a2
   10a9e:	87b6                	mv	a5,a3
   10aa0:	0cb6ef63          	bltu	a3,a1,10b7e <__simple_malloc+0x212>
   10aa4:	ff8005b7          	lui	a1,0xff800
   10aa8:	97ae                	add	a5,a5,a1
   10aaa:	00a7f463          	bgeu	a5,a0,10ab2 <__simple_malloc+0x146>
   10aae:	02d66863          	bltu	a2,a3,10ade <__simple_malloc+0x172>
   10ab2:	0834                	addi	a3,sp,24
   10ab4:	008005b7          	lui	a1,0x800
   10ab8:	87b6                	mv	a5,a3
   10aba:	0cb6e563          	bltu	a3,a1,10b84 <__simple_malloc+0x218>
   10abe:	ff8005b7          	lui	a1,0xff800
   10ac2:	97ae                	add	a5,a5,a1
   10ac4:	00a7f463          	bgeu	a5,a0,10acc <__simple_malloc+0x160>
   10ac8:	00d66b63          	bltu	a2,a3,10ade <__simple_malloc+0x172>
   10acc:	0d600893          	li	a7,214
   10ad0:	00000073          	ecall
   10ad4:	000eb783          	ld	a5,0(t4)
   10ad8:	97ba                	add	a5,a5,a4
   10ada:	00f50963          	beq	a0,a5,10aec <__simple_malloc+0x180>
   10ade:	03033683          	ld	a3,48(t1)
   10ae2:	fff68593          	addi	a1,a3,-1
   10ae6:	40d00e33          	neg	t3,a3
   10aea:	b701                	j	109ea <__simple_malloc+0x7e>
   10aec:	0009b683          	ld	a3,0(s3)
   10af0:	00093783          	ld	a5,0(s2)
   10af4:	9736                	add	a4,a4,a3
   10af6:	00e9b023          	sd	a4,0(s3)
   10afa:	00eeb023          	sd	a4,0(t4)
   10afe:	84be                	mv	s1,a5
   10b00:	97a2                	add	a5,a5,s0
   10b02:	ba018513          	addi	a0,gp,-1120 # 193a0 <lock>
   10b06:	00f93023          	sd	a5,0(s2)
   10b0a:	084030ef          	jal	ra,13b8e <__unlock>
   10b0e:	60a6                	ld	ra,72(sp)
   10b10:	6406                	ld	s0,64(sp)
   10b12:	7942                	ld	s2,48(sp)
   10b14:	79a2                	ld	s3,40(sp)
   10b16:	8526                	mv	a0,s1
   10b18:	74e2                	ld	s1,56(sp)
   10b1a:	6161                	addi	sp,sp,80
   10b1c:	8082                	ret
   10b1e:	00d5f663          	bgeu	a1,a3,10b2a <__simple_malloc+0x1be>
   10b22:	47ad                	li	a5,11
   10b24:	85b6                	mv	a1,a3
   10b26:	06e7f263          	bgeu	a5,a4,10b8a <__simple_malloc+0x21e>
   10b2a:	4781                	li	a5,0
   10b2c:	577d                	li	a4,-1
   10b2e:	02200693          	li	a3,34
   10b32:	460d                	li	a2,3
   10b34:	4501                	li	a0,0
   10b36:	e42e                	sd	a1,8(sp)
   10b38:	1f0010ef          	jal	ra,11d28 <__mmap>
   10b3c:	57fd                	li	a5,-1
   10b3e:	65a2                	ld	a1,8(sp)
   10b40:	84aa                	mv	s1,a0
   10b42:	02f50863          	beq	a0,a5,10b72 <__simple_malloc+0x206>
   10b46:	95a6                	add	a1,a1,s1
   10b48:	87a6                	mv	a5,s1
   10b4a:	00b9b023          	sd	a1,0(s3)
   10b4e:	bf4d                	j	10b00 <__simple_malloc+0x194>
   10b50:	40d00e33          	neg	t3,a3
   10b54:	85c6                	mv	a1,a7
   10b56:	bd51                	j	109ea <__simple_malloc+0x7e>
   10b58:	29a030ef          	jal	ra,13df2 <__errno_location>
   10b5c:	60a6                	ld	ra,72(sp)
   10b5e:	6406                	ld	s0,64(sp)
   10b60:	47b1                	li	a5,12
   10b62:	c11c                	sw	a5,0(a0)
   10b64:	4481                	li	s1,0
   10b66:	7942                	ld	s2,48(sp)
   10b68:	79a2                	ld	s3,40(sp)
   10b6a:	8526                	mv	a0,s1
   10b6c:	74e2                	ld	s1,56(sp)
   10b6e:	6161                	addi	sp,sp,80
   10b70:	8082                	ret
   10b72:	ba018513          	addi	a0,gp,-1120 # 193a0 <lock>
   10b76:	018030ef          	jal	ra,13b8e <__unlock>
   10b7a:	4481                	li	s1,0
   10b7c:	b5c9                	j	10a3e <__simple_malloc+0xd2>
   10b7e:	008007b7          	lui	a5,0x800
   10b82:	b70d                	j	10aa4 <__simple_malloc+0x138>
   10b84:	008007b7          	lui	a5,0x800
   10b88:	bf1d                	j	10abe <__simple_malloc+0x152>
   10b8a:	2705                	addiw	a4,a4,1
   10b8c:	c218                	sw	a4,0(a2)
   10b8e:	bf71                	j	10b2a <__simple_malloc+0x1be>
   10b90:	4481                	li	s1,0
   10b92:	b539                	j	109a0 <__simple_malloc+0x34>
   10b94:	4489                	li	s1,2
   10b96:	14fd                	addi	s1,s1,-1
   10b98:	b521                	j	109a0 <__simple_malloc+0x34>
   10b9a:	4491                	li	s1,4
   10b9c:	14fd                	addi	s1,s1,-1
   10b9e:	b509                	j	109a0 <__simple_malloc+0x34>
   10ba0:	44a1                	li	s1,8
   10ba2:	14fd                	addi	s1,s1,-1
   10ba4:	bbf5                	j	109a0 <__simple_malloc+0x34>
   10ba6:	44c1                	li	s1,16
   10ba8:	14fd                	addi	s1,s1,-1
   10baa:	bbdd                	j	109a0 <__simple_malloc+0x34>
   10bac:	88ae                	mv	a7,a1
   10bae:	bdc1                	j	10a7e <__simple_malloc+0x112>

0000000000010bb0 <__libc_malloc>:
   10bb0:	6530006f          	j	11a02 <__libc_malloc_impl>

0000000000010bb4 <malloc>:
   10bb4:	64f0006f          	j	11a02 <__libc_malloc_impl>

0000000000010bb8 <queue>:
   10bb8:	659c                	ld	a5,8(a1)
   10bba:	c781                	beqz	a5,10bc2 <queue+0xa>
   10bbc:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10bc0:	9002                	ebreak
   10bc2:	619c                	ld	a5,0(a1)
   10bc4:	ffe5                	bnez	a5,10bbc <queue+0x4>
   10bc6:	611c                	ld	a5,0(a0)
   10bc8:	cb81                	beqz	a5,10bd8 <queue+0x20>
   10bca:	e59c                	sd	a5,8(a1)
   10bcc:	639c                	ld	a5,0(a5)
   10bce:	e19c                	sd	a5,0(a1)
   10bd0:	e78c                	sd	a1,8(a5)
   10bd2:	659c                	ld	a5,8(a1)
   10bd4:	e38c                	sd	a1,0(a5)
   10bd6:	8082                	ret
   10bd8:	e58c                	sd	a1,8(a1)
   10bda:	e18c                	sd	a1,0(a1)
   10bdc:	e10c                	sd	a1,0(a0)
   10bde:	8082                	ret

0000000000010be0 <get_meta>:
   10be0:	00f57793          	andi	a5,a0,15
   10be4:	c781                	beqz	a5,10bec <get_meta+0xc>
   10be6:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10bea:	9002                	ebreak
   10bec:	ffd54683          	lbu	a3,-3(a0)
   10bf0:	ffc54783          	lbu	a5,-4(a0)
   10bf4:	ffe55703          	lhu	a4,-2(a0)
   10bf8:	01f6f593          	andi	a1,a3,31
   10bfc:	8afd                	andi	a3,a3,31
   10bfe:	c799                	beqz	a5,10c0c <get_meta+0x2c>
   10c00:	f37d                	bnez	a4,10be6 <get_meta+0x6>
   10c02:	ff852703          	lw	a4,-8(a0)
   10c06:	67c1                	lui	a5,0x10
   10c08:	fcf74fe3          	blt	a4,a5,10be6 <get_meta+0x6>
   10c0c:	0047179b          	slliw	a5,a4,0x4
   10c10:	8d1d                	sub	a0,a0,a5
   10c12:	ff050793          	addi	a5,a0,-16
   10c16:	6388                	ld	a0,0(a5)
   10c18:	6910                	ld	a2,16(a0)
   10c1a:	fcf616e3          	bne	a2,a5,10be6 <get_meta+0x6>
   10c1e:	711c                	ld	a5,32(a0)
   10c20:	01f7f613          	andi	a2,a5,31
   10c24:	fcd641e3          	blt	a2,a3,10be6 <get_meta+0x6>
   10c28:	4d10                	lw	a2,24(a0)
   10c2a:	00d6563b          	srlw	a2,a2,a3
   10c2e:	8a05                	andi	a2,a2,1
   10c30:	fa5d                	bnez	a2,10be6 <get_meta+0x6>
   10c32:	4d50                	lw	a2,28(a0)
   10c34:	00d656bb          	srlw	a3,a2,a3
   10c38:	8a85                	andi	a3,a3,1
   10c3a:	f6d5                	bnez	a3,10be6 <get_meta+0x6>
   10c3c:	76fd                	lui	a3,0xfffff
   10c3e:	8ee9                	and	a3,a3,a0
   10c40:	6290                	ld	a2,0(a3)
   10c42:	00008697          	auipc	a3,0x8
   10c46:	7666b683          	ld	a3,1894(a3) # 193a8 <__malloc_context>
   10c4a:	f8d61ee3          	bne	a2,a3,10be6 <get_meta+0x6>
   10c4e:	0067d693          	srli	a3,a5,0x6
   10c52:	03f6f693          	andi	a3,a3,63
   10c56:	02f00613          	li	a2,47
   10c5a:	02d66a63          	bltu	a2,a3,10c8e <get_meta+0xae>
   10c5e:	0686                	slli	a3,a3,0x1
   10c60:	00006617          	auipc	a2,0x6
   10c64:	a6860613          	addi	a2,a2,-1432 # 166c8 <__malloc_size_classes>
   10c68:	96b2                	add	a3,a3,a2
   10c6a:	0006d683          	lhu	a3,0(a3)
   10c6e:	02b685bb          	mulw	a1,a3,a1
   10c72:	f6b74ae3          	blt	a4,a1,10be6 <get_meta+0x6>
   10c76:	9ead                	addw	a3,a3,a1
   10c78:	f6d757e3          	bge	a4,a3,10be6 <get_meta+0x6>
   10c7c:	76fd                	lui	a3,0xfffff
   10c7e:	8efd                	and	a3,a3,a5
   10c80:	c691                	beqz	a3,10c8c <get_meta+0xac>
   10c82:	83b1                	srli	a5,a5,0xc
   10c84:	07a2                	slli	a5,a5,0x8
   10c86:	17fd                	addi	a5,a5,-1
   10c88:	f4e7efe3          	bltu	a5,a4,10be6 <get_meta+0x6>
   10c8c:	8082                	ret
   10c8e:	6685                	lui	a3,0x1
   10c90:	fc068693          	addi	a3,a3,-64 # fc0 <exit-0xf160>
   10c94:	00d7f633          	and	a2,a5,a3
   10c98:	f4d617e3          	bne	a2,a3,10be6 <get_meta+0x6>
   10c9c:	b7c5                	j	10c7c <get_meta+0x9c>

0000000000010c9e <get_stride>:
   10c9e:	7108                	ld	a0,32(a0)
   10ca0:	01f57793          	andi	a5,a0,31
   10ca4:	eb81                	bnez	a5,10cb4 <get_stride+0x16>
   10ca6:	77fd                	lui	a5,0xfffff
   10ca8:	8fe9                	and	a5,a5,a0
   10caa:	c789                	beqz	a5,10cb4 <get_stride+0x16>
   10cac:	8131                	srli	a0,a0,0xc
   10cae:	0532                	slli	a0,a0,0xc
   10cb0:	1541                	addi	a0,a0,-16
   10cb2:	8082                	ret
   10cb4:	8115                	srli	a0,a0,0x5
   10cb6:	07e57513          	andi	a0,a0,126
   10cba:	00006797          	auipc	a5,0x6
   10cbe:	a0e78793          	addi	a5,a5,-1522 # 166c8 <__malloc_size_classes>
   10cc2:	97aa                	add	a5,a5,a0
   10cc4:	0007d503          	lhu	a0,0(a5)
   10cc8:	0045151b          	slliw	a0,a0,0x4
   10ccc:	8082                	ret

0000000000010cce <nontrivial_free>:
   10cce:	7159                	addi	sp,sp,-112
   10cd0:	fc56                	sd	s5,56(sp)
   10cd2:	01c52a83          	lw	s5,28(a0)
   10cd6:	4d1c                	lw	a5,24(a0)
   10cd8:	e8ca                	sd	s2,80(sp)
   10cda:	02053903          	ld	s2,32(a0)
   10cde:	00faeab3          	or	s5,s5,a5
   10ce2:	e4ce                	sd	s3,72(sp)
   10ce4:	4789                	li	a5,2
   10ce6:	4985                	li	s3,1
   10ce8:	eca6                	sd	s1,88(sp)
   10cea:	00b999bb          	sllw	s3,s3,a1
   10cee:	00695493          	srli	s1,s2,0x6
   10cf2:	012797bb          	sllw	a5,a5,s2
   10cf6:	f0a2                	sd	s0,96(sp)
   10cf8:	f45e                	sd	s7,40(sp)
   10cfa:	f486                	sd	ra,104(sp)
   10cfc:	03f4fb93          	andi	s7,s1,63
   10d00:	e0d2                	sd	s4,64(sp)
   10d02:	f85a                	sd	s6,48(sp)
   10d04:	0159873b          	addw	a4,s3,s5
   10d08:	37fd                	addiw	a5,a5,-1
   10d0a:	842a                	mv	s0,a0
   10d0c:	84de                	mv	s1,s7
   10d0e:	1ef71f63          	bne	a4,a5,10f0c <nontrivial_free+0x23e>
   10d12:	02097793          	andi	a5,s2,32
   10d16:	1e078b63          	beqz	a5,10f0c <nontrivial_free+0x23e>
   10d1a:	02f00793          	li	a5,47
   10d1e:	00853a03          	ld	s4,8(a0)
   10d22:	1b77c863          	blt	a5,s7,10ed2 <nontrivial_free+0x204>
   10d26:	f79ff0ef          	jal	ra,10c9e <get_stride>
   10d2a:	001b9713          	slli	a4,s7,0x1
   10d2e:	00006797          	auipc	a5,0x6
   10d32:	99a78793          	addi	a5,a5,-1638 # 166c8 <__malloc_size_classes>
   10d36:	97ba                	add	a5,a5,a4
   10d38:	0007d783          	lhu	a5,0(a5)
   10d3c:	0047979b          	slliw	a5,a5,0x4
   10d40:	18f56963          	bltu	a0,a5,10ed2 <nontrivial_free+0x204>
   10d44:	77fd                	lui	a5,0xfffff
   10d46:	01f97b13          	andi	s6,s2,31
   10d4a:	00f97933          	and	s2,s2,a5
   10d4e:	18090263          	beqz	s2,10ed2 <nontrivial_free+0x204>
   10d52:	19441063          	bne	s0,s4,10ed2 <nontrivial_free+0x204>
   10d56:	3be5                	addiw	s7,s7,-7
   10d58:	47fd                	li	a5,31
   10d5a:	0377ee63          	bltu	a5,s7,10d96 <nontrivial_free+0xc8>
   10d5e:	00008717          	auipc	a4,0x8
   10d62:	64a70713          	addi	a4,a4,1610 # 193a8 <__malloc_context>
   10d66:	ff94879b          	addiw	a5,s1,-7
   10d6a:	97ba                	add	a5,a5,a4
   10d6c:	3707c683          	lbu	a3,880(a5) # fffffffffffff370 <__BSS_END__+0xfffffffffffe5658>
   10d70:	06300793          	li	a5,99
   10d74:	02d7f163          	bgeu	a5,a3,10d96 <nontrivial_free+0xc8>
   10d78:	03a48693          	addi	a3,s1,58 # 103a <exit-0xf0e6>
   10d7c:	068e                	slli	a3,a3,0x3
   10d7e:	9736                	add	a4,a4,a3
   10d80:	001b079b          	addiw	a5,s6,1
   10d84:	46a5                	li	a3,9
   10d86:	02d786b3          	mul	a3,a5,a3
   10d8a:	6318                	ld	a4,0(a4)
   10d8c:	1cd76c63          	bltu	a4,a3,10f64 <nontrivial_free+0x296>
   10d90:	474d                	li	a4,19
   10d92:	1cf74963          	blt	a4,a5,10f64 <nontrivial_free+0x296>
   10d96:	04a9                	addi	s1,s1,10
   10d98:	00008717          	auipc	a4,0x8
   10d9c:	61070713          	addi	a4,a4,1552 # 193a8 <__malloc_context>
   10da0:	00349793          	slli	a5,s1,0x3
   10da4:	97ba                	add	a5,a5,a4
   10da6:	6390                	ld	a2,0(a5)
   10da8:	13440e63          	beq	s0,s4,10ee4 <nontrivial_free+0x216>
   10dac:	6014                	ld	a3,0(s0)
   10dae:	0146b423          	sd	s4,8(a3)
   10db2:	00da3023          	sd	a3,0(s4)
   10db6:	6394                	ld	a3,0(a5)
   10db8:	00d41463          	bne	s0,a3,10dc0 <nontrivial_free+0xf2>
   10dbc:	0147b023          	sd	s4,0(a5)
   10dc0:	00043423          	sd	zero,8(s0)
   10dc4:	00043023          	sd	zero,0(s0)
   10dc8:	04861a63          	bne	a2,s0,10e1c <nontrivial_free+0x14e>
   10dcc:	048e                	slli	s1,s1,0x3
   10dce:	9726                	add	a4,a4,s1
   10dd0:	6318                	ld	a4,0(a4)
   10dd2:	c729                	beqz	a4,10e1c <nontrivial_free+0x14e>
   10dd4:	4f1c                	lw	a5,24(a4)
   10dd6:	10079463          	bnez	a5,10ede <nontrivial_free+0x210>
   10dda:	6b1c                	ld	a5,16(a4)
   10ddc:	01c70813          	addi	a6,a4,28
   10de0:	6794                	ld	a3,8(a5)
   10de2:	4789                	li	a5,2
   10de4:	00d797bb          	sllw	a5,a5,a3
   10de8:	fff7861b          	addiw	a2,a5,-1
   10dec:	40f006bb          	negw	a3,a5
   10df0:	4f5c                	lw	a5,28(a4)
   10df2:	0007851b          	sext.w	a0,a5
   10df6:	88be                	mv	a7,a5
   10df8:	8ff5                	and	a5,a5,a3
   10dfa:	2781                	sext.w	a5,a5
   10dfc:	160825af          	lr.w.aqrl	a1,(a6)
   10e00:	00a59663          	bne	a1,a0,10e0c <nontrivial_free+0x13e>
   10e04:	1ef8232f          	sc.w.aqrl	t1,a5,(a6)
   10e08:	fe031ae3          	bnez	t1,10dfc <nontrivial_free+0x12e>
   10e0c:	0005879b          	sext.w	a5,a1
   10e10:	fef510e3          	bne	a0,a5,10df0 <nontrivial_free+0x122>
   10e14:	011677b3          	and	a5,a2,a7
   10e18:	2781                	sext.w	a5,a5
   10e1a:	cf1c                	sw	a5,24(a4)
   10e1c:	7014                	ld	a3,32(s0)
   10e1e:	02f00793          	li	a5,47
   10e22:	0066d713          	srli	a4,a3,0x6
   10e26:	03f77613          	andi	a2,a4,63
   10e2a:	8732                	mv	a4,a2
   10e2c:	02c7c063          	blt	a5,a2,10e4c <nontrivial_free+0x17e>
   10e30:	03a60593          	addi	a1,a2,58
   10e34:	058e                	slli	a1,a1,0x3
   10e36:	00008797          	auipc	a5,0x8
   10e3a:	57278793          	addi	a5,a5,1394 # 193a8 <__malloc_context>
   10e3e:	97ae                	add	a5,a5,a1
   10e40:	638c                	ld	a1,0(a5)
   10e42:	01f6f513          	andi	a0,a3,31
   10e46:	2505                	addiw	a0,a0,1
   10e48:	8d89                	sub	a1,a1,a0
   10e4a:	e38c                	sd	a1,0(a5)
   10e4c:	77fd                	lui	a5,0xfffff
   10e4e:	8ff5                	and	a5,a5,a3
   10e50:	01043903          	ld	s2,16(s0)
   10e54:	cfd9                	beqz	a5,10ef2 <nontrivial_free+0x224>
   10e56:	00008697          	auipc	a3,0x8
   10e5a:	55268693          	addi	a3,a3,1362 # 193a8 <__malloc_context>
   10e5e:	3906c783          	lbu	a5,912(a3)
   10e62:	0ff00593          	li	a1,255
   10e66:	08b79263          	bne	a5,a1,10eea <nontrivial_free+0x21c>
   10e6a:	87b6                	mv	a5,a3
   10e6c:	bc818593          	addi	a1,gp,-1080 # 193c8 <__malloc_context+0x20>
   10e70:	34078823          	sb	zero,848(a5) # fffffffffffff350 <__BSS_END__+0xfffffffffffe5638>
   10e74:	0785                	addi	a5,a5,1
   10e76:	feb79de3          	bne	a5,a1,10e70 <nontrivial_free+0x1a2>
   10e7a:	4785                	li	a5,1
   10e7c:	38f68823          	sb	a5,912(a3)
   10e80:	3665                	addiw	a2,a2,-7
   10e82:	45fd                	li	a1,31
   10e84:	00c5e663          	bltu	a1,a2,10e90 <nontrivial_free+0x1c2>
   10e88:	3765                	addiw	a4,a4,-7
   10e8a:	96ba                	add	a3,a3,a4
   10e8c:	34f68823          	sb	a5,848(a3)
   10e90:	7004                	ld	s1,32(s0)
   10e92:	80b1                	srli	s1,s1,0xc
   10e94:	04b2                	slli	s1,s1,0xc
   10e96:	00043023          	sd	zero,0(s0)
   10e9a:	00043423          	sd	zero,8(s0)
   10e9e:	00043823          	sd	zero,16(s0)
   10ea2:	00043c23          	sd	zero,24(s0)
   10ea6:	02043023          	sd	zero,32(s0)
   10eaa:	85a2                	mv	a1,s0
   10eac:	bb818513          	addi	a0,gp,-1096 # 193b8 <__malloc_context+0x10>
   10eb0:	d09ff0ef          	jal	ra,10bb8 <queue>
   10eb4:	e04a                	sd	s2,0(sp)
   10eb6:	e426                	sd	s1,8(sp)
   10eb8:	70a6                	ld	ra,104(sp)
   10eba:	7406                	ld	s0,96(sp)
   10ebc:	6502                	ld	a0,0(sp)
   10ebe:	65a2                	ld	a1,8(sp)
   10ec0:	64e6                	ld	s1,88(sp)
   10ec2:	6946                	ld	s2,80(sp)
   10ec4:	69a6                	ld	s3,72(sp)
   10ec6:	6a06                	ld	s4,64(sp)
   10ec8:	7ae2                	ld	s5,56(sp)
   10eca:	7b42                	ld	s6,48(sp)
   10ecc:	7ba2                	ld	s7,40(sp)
   10ece:	6165                	addi	sp,sp,112
   10ed0:	8082                	ret
   10ed2:	f40a05e3          	beqz	s4,10e1c <nontrivial_free+0x14e>
   10ed6:	02f00793          	li	a5,47
   10eda:	ea97dee3          	bge	a5,s1,10d96 <nontrivial_free+0xc8>
   10ede:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10ee2:	9002                	ebreak
   10ee4:	0007b023          	sd	zero,0(a5)
   10ee8:	bde1                	j	10dc0 <nontrivial_free+0xf2>
   10eea:	2785                	addiw	a5,a5,1
   10eec:	0ff7f793          	zext.b	a5,a5
   10ef0:	b771                	j	10e7c <nontrivial_free+0x1ae>
   10ef2:	854a                	mv	a0,s2
   10ef4:	cedff0ef          	jal	ra,10be0 <get_meta>
   10ef8:	ffd94583          	lbu	a1,-3(s2)
   10efc:	00093023          	sd	zero,0(s2)
   10f00:	89fd                	andi	a1,a1,31
   10f02:	dcdff0ef          	jal	ra,10cce <nontrivial_free>
   10f06:	892a                	mv	s2,a0
   10f08:	84ae                	mv	s1,a1
   10f0a:	b771                	j	10e96 <nontrivial_free+0x1c8>
   10f0c:	020a9763          	bnez	s5,10f3a <nontrivial_free+0x26c>
   10f10:	02f00793          	li	a5,47
   10f14:	fc97c5e3          	blt	a5,s1,10ede <nontrivial_free+0x210>
   10f18:	00a48793          	addi	a5,s1,10
   10f1c:	00008517          	auipc	a0,0x8
   10f20:	48c50513          	addi	a0,a0,1164 # 193a8 <__malloc_context>
   10f24:	078e                	slli	a5,a5,0x3
   10f26:	97aa                	add	a5,a5,a0
   10f28:	639c                	ld	a5,0(a5)
   10f2a:	00878863          	beq	a5,s0,10f3a <nontrivial_free+0x26c>
   10f2e:	04a9                	addi	s1,s1,10
   10f30:	048e                	slli	s1,s1,0x3
   10f32:	85a2                	mv	a1,s0
   10f34:	9526                	add	a0,a0,s1
   10f36:	c83ff0ef          	jal	ra,10bb8 <queue>
   10f3a:	01c40613          	addi	a2,s0,28
   10f3e:	4c5c                	lw	a5,28(s0)
   10f40:	0007869b          	sext.w	a3,a5
   10f44:	00f9e7b3          	or	a5,s3,a5
   10f48:	1606272f          	lr.w.aqrl	a4,(a2)
   10f4c:	00d71563          	bne	a4,a3,10f56 <nontrivial_free+0x288>
   10f50:	1ef625af          	sc.w.aqrl	a1,a5,(a2)
   10f54:	f9f5                	bnez	a1,10f48 <nontrivial_free+0x27a>
   10f56:	0007079b          	sext.w	a5,a4
   10f5a:	fef692e3          	bne	a3,a5,10f3e <nontrivial_free+0x270>
   10f5e:	e002                	sd	zero,0(sp)
   10f60:	e402                	sd	zero,8(sp)
   10f62:	bf99                	j	10eb8 <nontrivial_free+0x1ea>
   10f64:	fa0a8ae3          	beqz	s5,10f18 <nontrivial_free+0x24a>
   10f68:	bfc9                	j	10f3a <nontrivial_free+0x26c>

0000000000010f6a <__libc_free>:
   10f6a:	1a050263          	beqz	a0,1110e <__libc_free+0x1a4>
   10f6e:	7159                	addi	sp,sp,-112
   10f70:	eca6                	sd	s1,88(sp)
   10f72:	84aa                	mv	s1,a0
   10f74:	f486                	sd	ra,104(sp)
   10f76:	f0a2                	sd	s0,96(sp)
   10f78:	e8ca                	sd	s2,80(sp)
   10f7a:	e4ce                	sd	s3,72(sp)
   10f7c:	e0d2                	sd	s4,64(sp)
   10f7e:	fc56                	sd	s5,56(sp)
   10f80:	f85a                	sd	s6,48(sp)
   10f82:	f45e                	sd	s7,40(sp)
   10f84:	f062                	sd	s8,32(sp)
   10f86:	c5bff0ef          	jal	ra,10be0 <get_meta>
   10f8a:	ffd4c903          	lbu	s2,-3(s1)
   10f8e:	842a                	mv	s0,a0
   10f90:	d0fff0ef          	jal	ra,10c9e <get_stride>
   10f94:	01f97a93          	andi	s5,s2,31
   10f98:	89d6                	mv	s3,s5
   10f9a:	02aa8ab3          	mul	s5,s5,a0
   10f9e:	01043a03          	ld	s4,16(s0)
   10fa2:	ffc50593          	addi	a1,a0,-4
   10fa6:	00595913          	srli	s2,s2,0x5
   10faa:	0a41                	addi	s4,s4,16
   10fac:	4691                	li	a3,4
   10fae:	874a                	mv	a4,s2
   10fb0:	9a56                	add	s4,s4,s5
   10fb2:	00ba07b3          	add	a5,s4,a1
   10fb6:	0326f563          	bgeu	a3,s2,10fe0 <__libc_free+0x76>
   10fba:	4715                	li	a4,5
   10fbc:	00e90563          	beq	s2,a4,10fc6 <__libc_free+0x5c>
   10fc0:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10fc4:	9002                	ebreak
   10fc6:	ffc7e703          	lwu	a4,-4(a5)
   10fca:	00e6e563          	bltu	a3,a4,10fd4 <__libc_free+0x6a>
   10fce:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10fd2:	9002                	ebreak
   10fd4:	ffb7c683          	lbu	a3,-5(a5)
   10fd8:	c681                	beqz	a3,10fe0 <__libc_free+0x76>
   10fda:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10fde:	9002                	ebreak
   10fe0:	409786b3          	sub	a3,a5,s1
   10fe4:	00e6f563          	bgeu	a3,a4,10fee <__libc_free+0x84>
   10fe8:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10fec:	9002                	ebreak
   10fee:	40e78733          	sub	a4,a5,a4
   10ff2:	00074703          	lbu	a4,0(a4)
   10ff6:	c701                	beqz	a4,10ffe <__libc_free+0x94>
   10ff8:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   10ffc:	9002                	ebreak
   10ffe:	0007c703          	lbu	a4,0(a5)
   11002:	c701                	beqz	a4,1100a <__libc_free+0xa0>
   11004:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11008:	9002                	ebreak
   1100a:	7018                	ld	a4,32(s0)
   1100c:	4b09                	li	s6,2
   1100e:	b1018b93          	addi	s7,gp,-1264 # 19310 <__libc>
   11012:	00eb1b3b          	sllw	s6,s6,a4
   11016:	577d                	li	a4,-1
   11018:	fee48ea3          	sb	a4,-3(s1)
   1101c:	030bb703          	ld	a4,48(s7)
   11020:	fffa0693          	addi	a3,s4,-1
   11024:	4a85                	li	s5,1
   11026:	8fb5                	xor	a5,a5,a3
   11028:	fe049f23          	sh	zero,-2(s1)
   1102c:	00171693          	slli	a3,a4,0x1
   11030:	013a9abb          	sllw	s5,s5,s3
   11034:	3b7d                	addiw	s6,s6,-1
   11036:	02d7ed63          	bltu	a5,a3,11070 <__libc_free+0x106>
   1103a:	701c                	ld	a5,32(s0)
   1103c:	8bfd                	andi	a5,a5,31
   1103e:	cb8d                	beqz	a5,11070 <__libc_free+0x106>
   11040:	fff70793          	addi	a5,a4,-1
   11044:	414004b3          	neg	s1,s4
   11048:	8cfd                	and	s1,s1,a5
   1104a:	8d85                	sub	a1,a1,s1
   1104c:	40e00733          	neg	a4,a4
   11050:	8df9                	and	a1,a1,a4
   11052:	cd99                	beqz	a1,11070 <__libc_free+0x106>
   11054:	e42e                	sd	a1,8(sp)
   11056:	59d020ef          	jal	ra,13df2 <__errno_location>
   1105a:	00052c03          	lw	s8,0(a0)
   1105e:	65a2                	ld	a1,8(sp)
   11060:	892a                	mv	s2,a0
   11062:	4621                	li	a2,8
   11064:	009a0533          	add	a0,s4,s1
   11068:	4a7000ef          	jal	ra,11d0e <__madvise>
   1106c:	01892023          	sw	s8,0(s2)
   11070:	01c40613          	addi	a2,s0,28
   11074:	4c5c                	lw	a5,28(s0)
   11076:	4c18                	lw	a4,24(s0)
   11078:	0007869b          	sext.w	a3,a5
   1107c:	8f5d                	or	a4,a4,a5
   1107e:	00eaf5b3          	and	a1,s5,a4
   11082:	c581                	beqz	a1,1108a <__libc_free+0x120>
   11084:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11088:	9002                	ebreak
   1108a:	c3b9                	beqz	a5,110d0 <__libc_free+0x166>
   1108c:	00ea873b          	addw	a4,s5,a4
   11090:	05670063          	beq	a4,s6,110d0 <__libc_free+0x166>
   11094:	003bc703          	lbu	a4,3(s7)
   11098:	00fa87bb          	addw	a5,s5,a5
   1109c:	ef11                	bnez	a4,110b8 <__libc_free+0x14e>
   1109e:	cc5c                	sw	a5,28(s0)
   110a0:	70a6                	ld	ra,104(sp)
   110a2:	7406                	ld	s0,96(sp)
   110a4:	64e6                	ld	s1,88(sp)
   110a6:	6946                	ld	s2,80(sp)
   110a8:	69a6                	ld	s3,72(sp)
   110aa:	6a06                	ld	s4,64(sp)
   110ac:	7ae2                	ld	s5,56(sp)
   110ae:	7b42                	ld	s6,48(sp)
   110b0:	7ba2                	ld	s7,40(sp)
   110b2:	7c02                	ld	s8,32(sp)
   110b4:	6165                	addi	sp,sp,112
   110b6:	8082                	ret
   110b8:	1606272f          	lr.w.aqrl	a4,(a2)
   110bc:	00d71563          	bne	a4,a3,110c6 <__libc_free+0x15c>
   110c0:	1ef625af          	sc.w.aqrl	a1,a5,(a2)
   110c4:	f9f5                	bnez	a1,110b8 <__libc_free+0x14e>
   110c6:	0007079b          	sext.w	a5,a4
   110ca:	fcf68be3          	beq	a3,a5,110a0 <__libc_free+0x136>
   110ce:	b75d                	j	11074 <__libc_free+0x10a>
   110d0:	003bc783          	lbu	a5,3(s7)
   110d4:	c789                	beqz	a5,110de <__libc_free+0x174>
   110d6:	f4818513          	addi	a0,gp,-184 # 19748 <__malloc_lock>
   110da:	1eb020ef          	jal	ra,13ac4 <__lock>
   110de:	8522                	mv	a0,s0
   110e0:	85ce                	mv	a1,s3
   110e2:	bedff0ef          	jal	ra,10cce <nontrivial_free>
   110e6:	842e                	mv	s0,a1
   110e8:	e82a                	sd	a0,16(sp)
   110ea:	f4818513          	addi	a0,gp,-184 # 19748 <__malloc_lock>
   110ee:	ec2e                	sd	a1,24(sp)
   110f0:	29f020ef          	jal	ra,13b8e <__unlock>
   110f4:	d455                	beqz	s0,110a0 <__libc_free+0x136>
   110f6:	4fd020ef          	jal	ra,13df2 <__errno_location>
   110fa:	00052903          	lw	s2,0(a0)
   110fe:	84aa                	mv	s1,a0
   11100:	6542                	ld	a0,16(sp)
   11102:	85a2                	mv	a1,s0
   11104:	4d5000ef          	jal	ra,11dd8 <__munmap>
   11108:	0124a023          	sw	s2,0(s1)
   1110c:	bf51                	j	110a0 <__libc_free+0x136>
   1110e:	8082                	ret

0000000000011110 <queue>:
   11110:	659c                	ld	a5,8(a1)
   11112:	c781                	beqz	a5,1111a <queue+0xa>
   11114:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11118:	9002                	ebreak
   1111a:	619c                	ld	a5,0(a1)
   1111c:	ffe5                	bnez	a5,11114 <queue+0x4>
   1111e:	611c                	ld	a5,0(a0)
   11120:	cb81                	beqz	a5,11130 <queue+0x20>
   11122:	e59c                	sd	a5,8(a1)
   11124:	639c                	ld	a5,0(a5)
   11126:	e19c                	sd	a5,0(a1)
   11128:	e78c                	sd	a1,8(a5)
   1112a:	659c                	ld	a5,8(a1)
   1112c:	e38c                	sd	a1,0(a5)
   1112e:	8082                	ret
   11130:	e58c                	sd	a1,8(a1)
   11132:	e18c                	sd	a1,0(a1)
   11134:	e10c                	sd	a1,0(a0)
   11136:	8082                	ret

0000000000011138 <get_stride>:
   11138:	7108                	ld	a0,32(a0)
   1113a:	01f57793          	andi	a5,a0,31
   1113e:	eb81                	bnez	a5,1114e <get_stride+0x16>
   11140:	77fd                	lui	a5,0xfffff
   11142:	8fe9                	and	a5,a5,a0
   11144:	c789                	beqz	a5,1114e <get_stride+0x16>
   11146:	8131                	srli	a0,a0,0xc
   11148:	0532                	slli	a0,a0,0xc
   1114a:	1541                	addi	a0,a0,-16
   1114c:	8082                	ret
   1114e:	8115                	srli	a0,a0,0x5
   11150:	07e57513          	andi	a0,a0,126
   11154:	00005797          	auipc	a5,0x5
   11158:	57478793          	addi	a5,a5,1396 # 166c8 <__malloc_size_classes>
   1115c:	97aa                	add	a5,a5,a0
   1115e:	0007d503          	lhu	a0,0(a5)
   11162:	0045151b          	slliw	a0,a0,0x4
   11166:	8082                	ret

0000000000011168 <enframe>:
   11168:	7179                	addi	sp,sp,-48
   1116a:	f022                	sd	s0,32(sp)
   1116c:	ec26                	sd	s1,24(sp)
   1116e:	8436                	mv	s0,a3
   11170:	84b2                	mv	s1,a2
   11172:	e84a                	sd	s2,16(sp)
   11174:	e44e                	sd	s3,8(sp)
   11176:	892e                	mv	s2,a1
   11178:	89aa                	mv	s3,a0
   1117a:	f406                	sd	ra,40(sp)
   1117c:	fbdff0ef          	jal	ra,11138 <get_stride>
   11180:	87aa                	mv	a5,a0
   11182:	02f906b3          	mul	a3,s2,a5
   11186:	40950733          	sub	a4,a0,s1
   1118a:	0109b503          	ld	a0,16(s3)
   1118e:	1771                	addi	a4,a4,-4
   11190:	17f1                	addi	a5,a5,-4
   11192:	0541                	addi	a0,a0,16
   11194:	00475613          	srli	a2,a4,0x4
   11198:	9536                	add	a0,a0,a3
   1119a:	ffd54583          	lbu	a1,-3(a0)
   1119e:	97aa                	add	a5,a5,a0
   111a0:	0ff47693          	zext.b	a3,s0
   111a4:	c591                	beqz	a1,111b0 <enframe+0x48>
   111a6:	ffe55683          	lhu	a3,-2(a0)
   111aa:	2685                	addiw	a3,a3,1
   111ac:	0ff6f693          	zext.b	a3,a3
   111b0:	ffc54583          	lbu	a1,-4(a0)
   111b4:	c581                	beqz	a1,111bc <enframe+0x54>
   111b6:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   111ba:	9002                	ebreak
   111bc:	02d67263          	bgeu	a2,a3,111e0 <enframe+0x78>
   111c0:	8315                	srli	a4,a4,0x5
   111c2:	8f51                	or	a4,a4,a2
   111c4:	00275593          	srli	a1,a4,0x2
   111c8:	8f4d                	or	a4,a4,a1
   111ca:	00475593          	srli	a1,a4,0x4
   111ce:	8f4d                	or	a4,a4,a1
   111d0:	8ef9                	and	a3,a3,a4
   111d2:	2681                	sext.w	a3,a3
   111d4:	00d67663          	bgeu	a2,a3,111e0 <enframe+0x78>
   111d8:	9e91                	subw	a3,a3,a2
   111da:	36fd                	addiw	a3,a3,-1
   111dc:	fcd66de3          	bltu	a2,a3,111b6 <enframe+0x4e>
   111e0:	ca99                	beqz	a3,111f6 <enframe+0x8e>
   111e2:	fed51f23          	sh	a3,-2(a0)
   111e6:	5701                	li	a4,-32
   111e8:	0046969b          	slliw	a3,a3,0x4
   111ec:	fee50ea3          	sb	a4,-3(a0)
   111f0:	9536                	add	a0,a0,a3
   111f2:	fe050e23          	sb	zero,-4(a0)
   111f6:	0109b703          	ld	a4,16(s3)
   111fa:	ff250ea3          	sb	s2,-3(a0)
   111fe:	0741                	addi	a4,a4,16
   11200:	40e50733          	sub	a4,a0,a4
   11204:	8311                	srli	a4,a4,0x4
   11206:	fee51f23          	sh	a4,-2(a0)
   1120a:	40a78733          	sub	a4,a5,a0
   1120e:	9f05                	subw	a4,a4,s1
   11210:	cf11                	beqz	a4,1122c <enframe+0xc4>
   11212:	40e006bb          	negw	a3,a4
   11216:	96be                	add	a3,a3,a5
   11218:	00068023          	sb	zero,0(a3)
   1121c:	4691                	li	a3,4
   1121e:	00e6d763          	bge	a3,a4,1122c <enframe+0xc4>
   11222:	fee7ae23          	sw	a4,-4(a5)
   11226:	fe078da3          	sb	zero,-5(a5)
   1122a:	4715                	li	a4,5
   1122c:	ffd54783          	lbu	a5,-3(a0)
   11230:	0057171b          	slliw	a4,a4,0x5
   11234:	8bfd                	andi	a5,a5,31
   11236:	9f3d                	addw	a4,a4,a5
   11238:	fee50ea3          	sb	a4,-3(a0)
   1123c:	70a2                	ld	ra,40(sp)
   1123e:	7402                	ld	s0,32(sp)
   11240:	64e2                	ld	s1,24(sp)
   11242:	6942                	ld	s2,16(sp)
   11244:	69a2                	ld	s3,8(sp)
   11246:	6145                	addi	sp,sp,48
   11248:	8082                	ret

000000000001124a <size_to_class>:
   1124a:	050d                	addi	a0,a0,3
   1124c:	8111                	srli	a0,a0,0x4
   1124e:	47a5                	li	a5,9
   11250:	00a7e463          	bltu	a5,a0,11258 <size_to_class+0xe>
   11254:	2501                	sext.w	a0,a0
   11256:	8082                	ret
   11258:	00150693          	addi	a3,a0,1
   1125c:	0016d79b          	srliw	a5,a3,0x1
   11260:	0026d71b          	srliw	a4,a3,0x2
   11264:	8f5d                	or	a4,a4,a5
   11266:	0007079b          	sext.w	a5,a4
   1126a:	0027571b          	srliw	a4,a4,0x2
   1126e:	8fd9                	or	a5,a5,a4
   11270:	0007871b          	sext.w	a4,a5
   11274:	0047d79b          	srliw	a5,a5,0x4
   11278:	8f5d                	or	a4,a4,a5
   1127a:	0007079b          	sext.w	a5,a4
   1127e:	0087571b          	srliw	a4,a4,0x8
   11282:	8fd9                	or	a5,a5,a4
   11284:	0007871b          	sext.w	a4,a5
   11288:	0107d79b          	srliw	a5,a5,0x10
   1128c:	8f5d                	or	a4,a4,a5
   1128e:	0007079b          	sext.w	a5,a4
   11292:	fff7c793          	not	a5,a5
   11296:	2705                	addiw	a4,a4,1
   11298:	8ff9                	and	a5,a5,a4
   1129a:	076be737          	lui	a4,0x76be
   1129e:	6297071b          	addiw	a4,a4,1577
   112a2:	02e787bb          	mulw	a5,a5,a4
   112a6:	00005717          	auipc	a4,0x5
   112aa:	48270713          	addi	a4,a4,1154 # 16728 <debruijn32.0>
   112ae:	00005617          	auipc	a2,0x5
   112b2:	41a60613          	addi	a2,a2,1050 # 166c8 <__malloc_size_classes>
   112b6:	01b7d79b          	srliw	a5,a5,0x1b
   112ba:	97ba                	add	a5,a5,a4
   112bc:	0007c783          	lbu	a5,0(a5)
   112c0:	37fd                	addiw	a5,a5,-1
   112c2:	0027951b          	slliw	a0,a5,0x2
   112c6:	0015071b          	addiw	a4,a0,1
   112ca:	0706                	slli	a4,a4,0x1
   112cc:	9732                	add	a4,a4,a2
   112ce:	00075703          	lhu	a4,0(a4)
   112d2:	00d77363          	bgeu	a4,a3,112d8 <size_to_class+0x8e>
   112d6:	2509                	addiw	a0,a0,2
   112d8:	00151793          	slli	a5,a0,0x1
   112dc:	963e                	add	a2,a2,a5
   112de:	00065783          	lhu	a5,0(a2)
   112e2:	00d7f363          	bgeu	a5,a3,112e8 <size_to_class+0x9e>
   112e6:	2505                	addiw	a0,a0,1
   112e8:	8082                	ret

00000000000112ea <rdlock>:
   112ea:	b1318783          	lb	a5,-1261(gp) # 19313 <__libc+0x3>
   112ee:	c789                	beqz	a5,112f8 <rdlock+0xe>
   112f0:	f4818513          	addi	a0,gp,-184 # 19748 <__malloc_lock>
   112f4:	7d00206f          	j	13ac4 <__lock>
   112f8:	8082                	ret

00000000000112fa <step_seq>:
   112fa:	ba818713          	addi	a4,gp,-1112 # 193a8 <__malloc_context>
   112fe:	39074783          	lbu	a5,912(a4)
   11302:	0ff00693          	li	a3,255
   11306:	00d79e63          	bne	a5,a3,11322 <step_seq+0x28>
   1130a:	87ba                	mv	a5,a4
   1130c:	bc818693          	addi	a3,gp,-1080 # 193c8 <__malloc_context+0x20>
   11310:	34078823          	sb	zero,848(a5)
   11314:	0785                	addi	a5,a5,1
   11316:	fed79de3          	bne	a5,a3,11310 <step_seq+0x16>
   1131a:	4785                	li	a5,1
   1131c:	38f70823          	sb	a5,912(a4)
   11320:	8082                	ret
   11322:	2785                	addiw	a5,a5,1
   11324:	0ff7f793          	zext.b	a5,a5
   11328:	bfd5                	j	1131c <step_seq+0x22>

000000000001132a <__malloc_atfork>:
   1132a:	00055363          	bgez	a0,11330 <__malloc_atfork+0x6>
   1132e:	bf75                	j	112ea <rdlock>
   11330:	c501                	beqz	a0,11338 <__malloc_atfork+0xe>
   11332:	f401a423          	sw	zero,-184(gp) # 19748 <__malloc_lock>
   11336:	8082                	ret
   11338:	f4818513          	addi	a0,gp,-184 # 19748 <__malloc_lock>
   1133c:	0530206f          	j	13b8e <__unlock>

0000000000011340 <__malloc_alloc_meta>:
   11340:	7139                	addi	sp,sp,-64
   11342:	f822                	sd	s0,48(sp)
   11344:	ba818413          	addi	s0,gp,-1112 # 193a8 <__malloc_context>
   11348:	441c                	lw	a5,8(s0)
   1134a:	f04a                	sd	s2,32(sp)
   1134c:	fc06                	sd	ra,56(sp)
   1134e:	f426                	sd	s1,40(sp)
   11350:	ec4e                	sd	s3,24(sp)
   11352:	e852                	sd	s4,16(sp)
   11354:	b1018913          	addi	s2,gp,-1264 # 19310 <__libc>
   11358:	e78d                	bnez	a5,11382 <__malloc_alloc_meta+0x42>
   1135a:	41c657b7          	lui	a5,0x41c65
   1135e:	00810993          	addi	s3,sp,8
   11362:	e6d78793          	addi	a5,a5,-403 # 41c64e6d <__BSS_END__+0x41c4b155>
   11366:	02f987b3          	mul	a5,s3,a5
   1136a:	4481                	li	s1,0
   1136c:	4a65                	li	s4,25
   1136e:	e43e                	sd	a5,8(sp)
   11370:	00893783          	ld	a5,8(s2)
   11374:	97a6                	add	a5,a5,s1
   11376:	6398                	ld	a4,0(a5)
   11378:	ef05                	bnez	a4,113b0 <__malloc_alloc_meta+0x70>
   1137a:	67a2                	ld	a5,8(sp)
   1137c:	e01c                	sd	a5,0(s0)
   1137e:	4785                	li	a5,1
   11380:	c41c                	sw	a5,8(s0)
   11382:	01043983          	ld	s3,16(s0)
   11386:	03093483          	ld	s1,48(s2)
   1138a:	0e098863          	beqz	s3,1147a <__malloc_alloc_meta+0x13a>
   1138e:	0089b783          	ld	a5,8(s3)
   11392:	02f98963          	beq	s3,a5,113c4 <__malloc_alloc_meta+0x84>
   11396:	0009b703          	ld	a4,0(s3)
   1139a:	e71c                	sd	a5,8(a4)
   1139c:	e398                	sd	a4,0(a5)
   1139e:	6818                	ld	a4,16(s0)
   113a0:	00e99363          	bne	s3,a4,113a6 <__malloc_alloc_meta+0x66>
   113a4:	e81c                	sd	a5,16(s0)
   113a6:	0009b423          	sd	zero,8(s3)
   113aa:	0009b023          	sd	zero,0(s3)
   113ae:	a069                	j	11438 <__malloc_alloc_meta+0xf8>
   113b0:	01471863          	bne	a4,s4,113c0 <__malloc_alloc_meta+0x80>
   113b4:	678c                	ld	a1,8(a5)
   113b6:	4621                	li	a2,8
   113b8:	854e                	mv	a0,s3
   113ba:	05a1                	addi	a1,a1,8
   113bc:	1ba020ef          	jal	ra,13576 <memcpy>
   113c0:	04c1                	addi	s1,s1,16
   113c2:	b77d                	j	11370 <__malloc_alloc_meta+0x30>
   113c4:	ba01bc23          	sd	zero,-1096(gp) # 193b8 <__malloc_context+0x10>
   113c8:	bff9                	j	113a6 <__malloc_alloc_meta+0x66>
   113ca:	0d600893          	li	a7,214
   113ce:	4501                	li	a0,0
   113d0:	00000073          	ecall
   113d4:	40a007b3          	neg	a5,a0
   113d8:	fff48713          	addi	a4,s1,-1
   113dc:	8ff9                	and	a5,a5,a4
   113de:	953e                	add	a0,a0,a5
   113e0:	00149913          	slli	s2,s1,0x1
   113e4:	38a43c23          	sd	a0,920(s0)
   113e8:	992a                	add	s2,s2,a0
   113ea:	4785                	li	a5,1
   113ec:	a84d                	j	1149e <__malloc_alloc_meta+0x15e>
   113ee:	cb99                	beqz	a5,11404 <__malloc_alloc_meta+0xc4>
   113f0:	39843503          	ld	a0,920(s0)
   113f4:	4781                	li	a5,0
   113f6:	577d                	li	a4,-1
   113f8:	03200693          	li	a3,50
   113fc:	4601                	li	a2,0
   113fe:	85a6                	mv	a1,s1
   11400:	129000ef          	jal	ra,11d28 <__mmap>
   11404:	39243c23          	sd	s2,920(s0)
   11408:	00c4d793          	srli	a5,s1,0xc
   1140c:	40990933          	sub	s2,s2,s1
   11410:	05243423          	sd	s2,72(s0)
   11414:	f41c                	sd	a5,40(s0)
   11416:	4a01                	li	s4,0
   11418:	a871                	j	114b4 <__malloc_alloc_meta+0x174>
   1141a:	0e0a0363          	beqz	s4,11500 <__malloc_alloc_meta+0x1c0>
   1141e:	460d                	li	a2,3
   11420:	85a6                	mv	a1,s1
   11422:	854a                	mv	a0,s2
   11424:	183000ef          	jal	ra,11da6 <__mprotect>
   11428:	cd61                	beqz	a0,11500 <__malloc_alloc_meta+0x1c0>
   1142a:	1c9020ef          	jal	ra,13df2 <__errno_location>
   1142e:	4118                	lw	a4,0(a0)
   11430:	02600793          	li	a5,38
   11434:	0cf70663          	beq	a4,a5,11500 <__malloc_alloc_meta+0x1c0>
   11438:	70e2                	ld	ra,56(sp)
   1143a:	7442                	ld	s0,48(sp)
   1143c:	74a2                	ld	s1,40(sp)
   1143e:	7902                	ld	s2,32(sp)
   11440:	6a42                	ld	s4,16(sp)
   11442:	854e                	mv	a0,s3
   11444:	69e2                	ld	s3,24(sp)
   11446:	6121                	addi	sp,sp,64
   11448:	8082                	ret
   1144a:	0127b423          	sd	s2,8(a5)
   1144e:	601c                	ld	a5,0(s0)
   11450:	05243023          	sd	s2,64(s0)
   11454:	0961                	addi	s2,s2,24
   11456:	fef93423          	sd	a5,-24(s2)
   1145a:	06500793          	li	a5,101
   1145e:	fef92c23          	sw	a5,-8(s2)
   11462:	f01c                	sd	a5,32(s0)
   11464:	01243c23          	sd	s2,24(s0)
   11468:	701c                	ld	a5,32(s0)
   1146a:	01843983          	ld	s3,24(s0)
   1146e:	17fd                	addi	a5,a5,-1
   11470:	f01c                	sd	a5,32(s0)
   11472:	02898793          	addi	a5,s3,40
   11476:	ec1c                	sd	a5,24(s0)
   11478:	b73d                	j	113a6 <__malloc_alloc_meta+0x66>
   1147a:	701c                	ld	a5,32(s0)
   1147c:	f7f5                	bnez	a5,11468 <__malloc_alloc_meta+0x128>
   1147e:	6785                	lui	a5,0x1
   11480:	00f4f363          	bgeu	s1,a5,11486 <__malloc_alloc_meta+0x146>
   11484:	6485                	lui	s1,0x1
   11486:	741c                	ld	a5,40(s0)
   11488:	4a05                	li	s4,1
   1148a:	e78d                	bnez	a5,114b4 <__malloc_alloc_meta+0x174>
   1148c:	39843903          	ld	s2,920(s0)
   11490:	57fd                	li	a5,-1
   11492:	02f90163          	beq	s2,a5,114b4 <__malloc_alloc_meta+0x174>
   11496:	f2090ae3          	beqz	s2,113ca <__malloc_alloc_meta+0x8a>
   1149a:	9926                	add	s2,s2,s1
   1149c:	4781                	li	a5,0
   1149e:	0d600893          	li	a7,214
   114a2:	854a                	mv	a0,s2
   114a4:	00000073          	ecall
   114a8:	f4a903e3          	beq	s2,a0,113ee <__malloc_alloc_meta+0xae>
   114ac:	57fd                	li	a5,-1
   114ae:	38f43c23          	sd	a5,920(s0)
   114b2:	4a05                	li	s4,1
   114b4:	741c                	ld	a5,40(s0)
   114b6:	ef95                	bnez	a5,114f2 <__malloc_alloc_meta+0x1b2>
   114b8:	781c                	ld	a5,48(s0)
   114ba:	4909                	li	s2,2
   114bc:	577d                	li	a4,-1
   114be:	00f91933          	sll	s2,s2,a5
   114c2:	032485b3          	mul	a1,s1,s2
   114c6:	4781                	li	a5,0
   114c8:	02200693          	li	a3,34
   114cc:	4601                	li	a2,0
   114ce:	4501                	li	a0,0
   114d0:	059000ef          	jal	ra,11d28 <__mmap>
   114d4:	57fd                	li	a5,-1
   114d6:	f6f501e3          	beq	a0,a5,11438 <__malloc_alloc_meta+0xf8>
   114da:	00c4d793          	srli	a5,s1,0xc
   114de:	197d                	addi	s2,s2,-1
   114e0:	02f90933          	mul	s2,s2,a5
   114e4:	781c                	ld	a5,48(s0)
   114e6:	9526                	add	a0,a0,s1
   114e8:	e428                	sd	a0,72(s0)
   114ea:	0785                	addi	a5,a5,1
   114ec:	f81c                	sd	a5,48(s0)
   114ee:	03243423          	sd	s2,40(s0)
   114f2:	04843903          	ld	s2,72(s0)
   114f6:	fff48793          	addi	a5,s1,-1 # fff <exit-0xf121>
   114fa:	00f977b3          	and	a5,s2,a5
   114fe:	df91                	beqz	a5,1141a <__malloc_alloc_meta+0xda>
   11500:	741c                	ld	a5,40(s0)
   11502:	17fd                	addi	a5,a5,-1
   11504:	f41c                	sd	a5,40(s0)
   11506:	6785                	lui	a5,0x1
   11508:	97ca                	add	a5,a5,s2
   1150a:	e43c                	sd	a5,72(s0)
   1150c:	603c                	ld	a5,64(s0)
   1150e:	ff95                	bnez	a5,1144a <__malloc_alloc_meta+0x10a>
   11510:	03243c23          	sd	s2,56(s0)
   11514:	bf2d                	j	1144e <__malloc_alloc_meta+0x10e>

0000000000011516 <alloc_slot>:
   11516:	7119                	addi	sp,sp,-128
   11518:	ecce                	sd	s3,88(sp)
   1151a:	00a50993          	addi	s3,a0,10
   1151e:	e8d2                	sd	s4,80(sp)
   11520:	00399713          	slli	a4,s3,0x3
   11524:	ba818a13          	addi	s4,gp,-1112 # 193a8 <__malloc_context>
   11528:	9752                	add	a4,a4,s4
   1152a:	631c                	ld	a5,0(a4)
   1152c:	f0ca                	sd	s2,96(sp)
   1152e:	e0da                	sd	s6,64(sp)
   11530:	fc86                	sd	ra,120(sp)
   11532:	f8a2                	sd	s0,112(sp)
   11534:	f4a6                	sd	s1,104(sp)
   11536:	e4d6                	sd	s5,72(sp)
   11538:	fc5e                	sd	s7,56(sp)
   1153a:	f862                	sd	s8,48(sp)
   1153c:	f466                	sd	s9,40(sp)
   1153e:	f06a                	sd	s10,32(sp)
   11540:	ec6e                	sd	s11,24(sp)
   11542:	892a                	mv	s2,a0
   11544:	8b2e                	mv	s6,a1
   11546:	cb9d                	beqz	a5,1157c <alloc_slot+0x66>
   11548:	4f94                	lw	a3,24(a5)
   1154a:	2e069363          	bnez	a3,11830 <alloc_slot+0x31a>
   1154e:	4fd0                	lw	a2,28(a5)
   11550:	6794                	ld	a3,8(a5)
   11552:	1c061263          	bnez	a2,11716 <alloc_slot+0x200>
   11556:	1ad78d63          	beq	a5,a3,11710 <alloc_slot+0x1fa>
   1155a:	6390                	ld	a2,0(a5)
   1155c:	e614                	sd	a3,8(a2)
   1155e:	e290                	sd	a2,0(a3)
   11560:	6310                	ld	a2,0(a4)
   11562:	00c79363          	bne	a5,a2,11568 <alloc_slot+0x52>
   11566:	e314                	sd	a3,0(a4)
   11568:	0007b023          	sd	zero,0(a5) # 1000 <exit-0xf120>
   1156c:	0007b423          	sd	zero,8(a5)
   11570:	00399793          	slli	a5,s3,0x3
   11574:	97d2                	add	a5,a5,s4
   11576:	639c                	ld	a5,0(a5)
   11578:	1a079163          	bnez	a5,1171a <alloc_slot+0x204>
   1157c:	00005c97          	auipc	s9,0x5
   11580:	14cc8c93          	addi	s9,s9,332 # 166c8 <__malloc_size_classes>
   11584:	00191793          	slli	a5,s2,0x1
   11588:	97e6                	add	a5,a5,s9
   1158a:	0007dc03          	lhu	s8,0(a5)
   1158e:	db3ff0ef          	jal	ra,11340 <__malloc_alloc_meta>
   11592:	84aa                	mv	s1,a0
   11594:	004c1c1b          	slliw	s8,s8,0x4
   11598:	557d                	li	a0,-1
   1159a:	2c048663          	beqz	s1,11866 <alloc_slot+0x350>
   1159e:	03a90b93          	addi	s7,s2,58
   115a2:	003b9793          	slli	a5,s7,0x3
   115a6:	97d2                	add	a5,a5,s4
   115a8:	0007bd83          	ld	s11,0(a5)
   115ac:	47a1                	li	a5,8
   115ae:	b401bd03          	ld	s10,-1216(gp) # 19340 <__libc+0x30>
   115b2:	2d27c963          	blt	a5,s2,11884 <alloc_slot+0x36e>
   115b6:	468d                	li	a3,3
   115b8:	02d906b3          	mul	a3,s2,a3
   115bc:	00005717          	auipc	a4,0x5
   115c0:	19470713          	addi	a4,a4,404 # 16750 <small_cnt_tab>
   115c4:	4781                	li	a5,0
   115c6:	96ba                	add	a3,a3,a4
   115c8:	0006c603          	lbu	a2,0(a3)
   115cc:	0026161b          	slliw	a2,a2,0x2
   115d0:	00cdf963          	bgeu	s11,a2,115e2 <alloc_slot+0xcc>
   115d4:	0016c783          	lbu	a5,1(a3)
   115d8:	0027979b          	slliw	a5,a5,0x2
   115dc:	00fdb7b3          	sltu	a5,s11,a5
   115e0:	0785                	addi	a5,a5,1
   115e2:	468d                	li	a3,3
   115e4:	02d906b3          	mul	a3,s2,a3
   115e8:	9736                	add	a4,a4,a3
   115ea:	973e                	add	a4,a4,a5
   115ec:	00074403          	lbu	s0,0(a4)
   115f0:	4705                	li	a4,1
   115f2:	001d5793          	srli	a5,s10,0x1
   115f6:	00e41763          	bne	s0,a4,11604 <alloc_slot+0xee>
   115fa:	010c0713          	addi	a4,s8,16
   115fe:	00e7e363          	bltu	a5,a4,11604 <alloc_slot+0xee>
   11602:	4409                	li	s0,2
   11604:	03840ab3          	mul	s5,s0,s8
   11608:	010a8713          	addi	a4,s5,16
   1160c:	38e7f663          	bgeu	a5,a4,11998 <alloc_slot+0x482>
   11610:	ff99079b          	addiw	a5,s2,-7
   11614:	477d                	li	a4,31
   11616:	4c81                	li	s9,0
   11618:	02f76a63          	bltu	a4,a5,1164c <alloc_slot+0x136>
   1161c:	97d2                	add	a5,a5,s4
   1161e:	3707c703          	lbu	a4,880(a5)
   11622:	3507c683          	lbu	a3,848(a5)
   11626:	06300c93          	li	s9,99
   1162a:	00ecbcb3          	sltu	s9,s9,a4
   1162e:	8636                	mv	a2,a3
   11630:	ce91                	beqz	a3,1164c <alloc_slot+0x136>
   11632:	390a4683          	lbu	a3,912(s4)
   11636:	9e91                	subw	a3,a3,a2
   11638:	4625                	li	a2,9
   1163a:	00d64963          	blt	a2,a3,1164c <alloc_slot+0x136>
   1163e:	06200693          	li	a3,98
   11642:	26e6ec63          	bltu	a3,a4,118ba <alloc_slot+0x3a4>
   11646:	2705                	addiw	a4,a4,1
   11648:	36e78823          	sb	a4,880(a5)
   1164c:	cafff0ef          	jal	ra,112fa <step_seq>
   11650:	00197793          	andi	a5,s2,1
   11654:	ef81                	bnez	a5,1166c <alloc_slot+0x156>
   11656:	47fd                	li	a5,31
   11658:	0127ca63          	blt	a5,s2,1166c <alloc_slot+0x156>
   1165c:	0019079b          	addiw	a5,s2,1
   11660:	03a78793          	addi	a5,a5,58
   11664:	078e                	slli	a5,a5,0x3
   11666:	97d2                	add	a5,a5,s4
   11668:	639c                	ld	a5,0(a5)
   1166a:	9dbe                	add	s11,s11,a5
   1166c:	0024179b          	slliw	a5,s0,0x2
   11670:	00fdfd63          	bgeu	s11,a5,1168a <alloc_slot+0x174>
   11674:	000c9b63          	bnez	s9,1168a <alloc_slot+0x174>
   11678:	00397793          	andi	a5,s2,3
   1167c:	4705                	li	a4,1
   1167e:	24e79163          	bne	a5,a4,118c0 <alloc_slot+0x3aa>
   11682:	003d1793          	slli	a5,s10,0x3
   11686:	2757e263          	bltu	a5,s5,118ea <alloc_slot+0x3d4>
   1168a:	038407b3          	mul	a5,s0,s8
   1168e:	5ac1                	li	s5,-16
   11690:	fffd0713          	addi	a4,s10,-1
   11694:	40fa8ab3          	sub	s5,s5,a5
   11698:	01078693          	addi	a3,a5,16
   1169c:	00eafab3          	and	s5,s5,a4
   116a0:	9ab6                	add	s5,s5,a3
   116a2:	020c9a63          	bnez	s9,116d6 <alloc_slot+0x1c0>
   116a6:	479d                	li	a5,7
   116a8:	0287c763          	blt	a5,s0,116d6 <alloc_slot+0x1c0>
   116ac:	57b1                	li	a5,-20
   116ae:	416787b3          	sub	a5,a5,s6
   116b2:	8ff9                	and	a5,a5,a4
   116b4:	014b0693          	addi	a3,s6,20
   116b8:	97b6                	add	a5,a5,a3
   116ba:	010c0713          	addi	a4,s8,16
   116be:	00e7ea63          	bltu	a5,a4,116d2 <alloc_slot+0x1bc>
   116c2:	002d1713          	slli	a4,s10,0x2
   116c6:	00e7e863          	bltu	a5,a4,116d6 <alloc_slot+0x1c0>
   116ca:	00141713          	slli	a4,s0,0x1
   116ce:	00edf463          	bgeu	s11,a4,116d6 <alloc_slot+0x1c0>
   116d2:	8abe                	mv	s5,a5
   116d4:	4405                	li	s0,1
   116d6:	4781                	li	a5,0
   116d8:	577d                	li	a4,-1
   116da:	02200693          	li	a3,34
   116de:	460d                	li	a2,3
   116e0:	85d6                	mv	a1,s5
   116e2:	4501                	li	a0,0
   116e4:	644000ef          	jal	ra,11d28 <__mmap>
   116e8:	57fd                	li	a5,-1
   116ea:	20f51263          	bne	a0,a5,118ee <alloc_slot+0x3d8>
   116ee:	bb818513          	addi	a0,gp,-1096 # 193b8 <__malloc_context+0x10>
   116f2:	0004b023          	sd	zero,0(s1)
   116f6:	0004b423          	sd	zero,8(s1)
   116fa:	0004b823          	sd	zero,16(s1)
   116fe:	0004bc23          	sd	zero,24(s1)
   11702:	0204b023          	sd	zero,32(s1)
   11706:	85a6                	mv	a1,s1
   11708:	a09ff0ef          	jal	ra,11110 <queue>
   1170c:	557d                	li	a0,-1
   1170e:	aaa1                	j	11866 <alloc_slot+0x350>
   11710:	00073023          	sd	zero,0(a4)
   11714:	bd91                	j	11568 <alloc_slot+0x52>
   11716:	e314                	sd	a3,0(a4)
   11718:	87b6                	mv	a5,a3
   1171a:	7390                	ld	a2,32(a5)
   1171c:	4709                	li	a4,2
   1171e:	4fd4                	lw	a3,28(a5)
   11720:	00c7173b          	sllw	a4,a4,a2
   11724:	377d                	addiw	a4,a4,-1
   11726:	00d71b63          	bne	a4,a3,1173c <alloc_slot+0x226>
   1172a:	02067613          	andi	a2,a2,32
   1172e:	c619                	beqz	a2,1173c <alloc_slot+0x226>
   11730:	679c                	ld	a5,8(a5)
   11732:	00399713          	slli	a4,s3,0x3
   11736:	9752                	add	a4,a4,s4
   11738:	4fd4                	lw	a3,28(a5)
   1173a:	e31c                	sd	a5,0(a4)
   1173c:	6b8c                	ld	a1,16(a5)
   1173e:	4609                	li	a2,2
   11740:	6588                	ld	a0,8(a1)
   11742:	00a6163b          	sllw	a2,a2,a0
   11746:	367d                	addiw	a2,a2,-1
   11748:	8ef1                	and	a3,a3,a2
   1174a:	2681                	sext.w	a3,a3
   1174c:	01f57713          	andi	a4,a0,31
   11750:	ea89                	bnez	a3,11762 <alloc_slot+0x24c>
   11752:	6794                	ld	a3,8(a5)
   11754:	00d78c63          	beq	a5,a3,1176c <alloc_slot+0x256>
   11758:	00399793          	slli	a5,s3,0x3
   1175c:	97d2                	add	a5,a5,s4
   1175e:	e394                	sd	a3,0(a5)
   11760:	87b6                	mv	a5,a3
   11762:	4f98                	lw	a4,24(a5)
   11764:	c725                	beqz	a4,117cc <alloc_slot+0x2b6>
   11766:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   1176a:	9002                	ebreak
   1176c:	0027061b          	addiw	a2,a4,2
   11770:	7298                	ld	a4,32(a3)
   11772:	00005517          	auipc	a0,0x5
   11776:	f5650513          	addi	a0,a0,-170 # 166c8 <__malloc_size_classes>
   1177a:	00575813          	srli	a6,a4,0x5
   1177e:	07e87813          	andi	a6,a6,126
   11782:	9542                	add	a0,a0,a6
   11784:	00055503          	lhu	a0,0(a0)
   11788:	6805                	lui	a6,0x1
   1178a:	0045131b          	slliw	t1,a0,0x4
   1178e:	026607bb          	mulw	a5,a2,t1
   11792:	27c1                	addiw	a5,a5,16
   11794:	00f308bb          	addw	a7,t1,a5
   11798:	fff8851b          	addiw	a0,a7,-1
   1179c:	8fa9                	xor	a5,a5,a0
   1179e:	2781                	sext.w	a5,a5
   117a0:	0307c363          	blt	a5,a6,117c6 <alloc_slot+0x2b0>
   117a4:	01f77793          	andi	a5,a4,31
   117a8:	0017871b          	addiw	a4,a5,1
   117ac:	87ba                	mv	a5,a4
   117ae:	00e65363          	bge	a2,a4,117b4 <alloc_slot+0x29e>
   117b2:	87b2                	mv	a5,a2
   117b4:	0085c703          	lbu	a4,8(a1) # ffffffffff800008 <__BSS_END__+0xffffffffff7e62f0>
   117b8:	37fd                	addiw	a5,a5,-1
   117ba:	8bfd                	andi	a5,a5,31
   117bc:	9b01                	andi	a4,a4,-32
   117be:	8fd9                	or	a5,a5,a4
   117c0:	00f58423          	sb	a5,8(a1)
   117c4:	bf71                	j	11760 <alloc_slot+0x24a>
   117c6:	2605                	addiw	a2,a2,1
   117c8:	87c6                	mv	a5,a7
   117ca:	b7e9                	j	11794 <alloc_slot+0x27e>
   117cc:	6b98                	ld	a4,16(a5)
   117ce:	01c78813          	addi	a6,a5,28
   117d2:	6714                	ld	a3,8(a4)
   117d4:	4709                	li	a4,2
   117d6:	00d7173b          	sllw	a4,a4,a3
   117da:	fff7069b          	addiw	a3,a4,-1
   117de:	40e0063b          	negw	a2,a4
   117e2:	4fd8                	lw	a4,28(a5)
   117e4:	0007051b          	sext.w	a0,a4
   117e8:	88ba                	mv	a7,a4
   117ea:	8f71                	and	a4,a4,a2
   117ec:	2701                	sext.w	a4,a4
   117ee:	160825af          	lr.w.aqrl	a1,(a6)
   117f2:	00a59663          	bne	a1,a0,117fe <alloc_slot+0x2e8>
   117f6:	1ee8232f          	sc.w.aqrl	t1,a4,(a6)
   117fa:	fe031ae3          	bnez	t1,117ee <alloc_slot+0x2d8>
   117fe:	0005871b          	sext.w	a4,a1
   11802:	fee510e3          	bne	a0,a4,117e2 <alloc_slot+0x2cc>
   11806:	0116f733          	and	a4,a3,a7
   1180a:	0007069b          	sext.w	a3,a4
   1180e:	cf94                	sw	a3,24(a5)
   11810:	dab9                	beqz	a3,11766 <alloc_slot+0x250>
   11812:	7398                	ld	a4,32(a5)
   11814:	467d                	li	a2,31
   11816:	8319                	srli	a4,a4,0x6
   11818:	03f77713          	andi	a4,a4,63
   1181c:	3765                	addiw	a4,a4,-7
   1181e:	00e66963          	bltu	a2,a4,11830 <alloc_slot+0x31a>
   11822:	9752                	add	a4,a4,s4
   11824:	37074603          	lbu	a2,880(a4)
   11828:	c601                	beqz	a2,11830 <alloc_slot+0x31a>
   1182a:	367d                	addiw	a2,a2,-1
   1182c:	36c70823          	sb	a2,880(a4)
   11830:	40d0063b          	negw	a2,a3
   11834:	8e75                	and	a2,a2,a3
   11836:	9e91                	subw	a3,a3,a2
   11838:	0006071b          	sext.w	a4,a2
   1183c:	cf94                	sw	a3,24(a5)
   1183e:	d2070fe3          	beqz	a4,1157c <alloc_slot+0x66>
   11842:	40e007bb          	negw	a5,a4
   11846:	8f7d                	and	a4,a4,a5
   11848:	076be7b7          	lui	a5,0x76be
   1184c:	6297879b          	addiw	a5,a5,1577
   11850:	02f7073b          	mulw	a4,a4,a5
   11854:	00005797          	auipc	a5,0x5
   11858:	ed478793          	addi	a5,a5,-300 # 16728 <debruijn32.0>
   1185c:	01b7571b          	srliw	a4,a4,0x1b
   11860:	97ba                	add	a5,a5,a4
   11862:	0007c503          	lbu	a0,0(a5)
   11866:	70e6                	ld	ra,120(sp)
   11868:	7446                	ld	s0,112(sp)
   1186a:	74a6                	ld	s1,104(sp)
   1186c:	7906                	ld	s2,96(sp)
   1186e:	69e6                	ld	s3,88(sp)
   11870:	6a46                	ld	s4,80(sp)
   11872:	6aa6                	ld	s5,72(sp)
   11874:	6b06                	ld	s6,64(sp)
   11876:	7be2                	ld	s7,56(sp)
   11878:	7c42                	ld	s8,48(sp)
   1187a:	7ca2                	ld	s9,40(sp)
   1187c:	7d02                	ld	s10,32(sp)
   1187e:	6de2                	ld	s11,24(sp)
   11880:	6109                	addi	sp,sp,128
   11882:	8082                	ret
   11884:	00397713          	andi	a4,s2,3
   11888:	00005797          	auipc	a5,0x5
   1188c:	ec078793          	addi	a5,a5,-320 # 16748 <med_cnt_tab>
   11890:	97ba                	add	a5,a5,a4
   11892:	0007c403          	lbu	s0,0(a5)
   11896:	00147793          	andi	a5,s0,1
   1189a:	e789                	bnez	a5,118a4 <alloc_slot+0x38e>
   1189c:	0024179b          	slliw	a5,s0,0x2
   118a0:	00fde563          	bltu	s11,a5,118aa <alloc_slot+0x394>
   118a4:	001007b7          	lui	a5,0x100
   118a8:	a021                	j	118b0 <alloc_slot+0x39a>
   118aa:	8405                	srai	s0,s0,0x1
   118ac:	b7ed                	j	11896 <alloc_slot+0x380>
   118ae:	8405                	srai	s0,s0,0x1
   118b0:	03840733          	mul	a4,s0,s8
   118b4:	fef77de3          	bgeu	a4,a5,118ae <alloc_slot+0x398>
   118b8:	bb25                	j	115f0 <alloc_slot+0xda>
   118ba:	f9600713          	li	a4,-106
   118be:	b369                	j	11648 <alloc_slot+0x132>
   118c0:	4709                	li	a4,2
   118c2:	00e79863          	bne	a5,a4,118d2 <alloc_slot+0x3bc>
   118c6:	002d1793          	slli	a5,s10,0x2
   118ca:	dd57f0e3          	bgeu	a5,s5,1168a <alloc_slot+0x174>
   118ce:	440d                	li	s0,3
   118d0:	bb6d                	j	1168a <alloc_slot+0x174>
   118d2:	da079ce3          	bnez	a5,1168a <alloc_slot+0x174>
   118d6:	003d1793          	slli	a5,s10,0x3
   118da:	ff57eae3          	bltu	a5,s5,118ce <alloc_slot+0x3b8>
   118de:	001d1793          	slli	a5,s10,0x1
   118e2:	db57f4e3          	bgeu	a5,s5,1168a <alloc_slot+0x174>
   118e6:	4415                	li	s0,5
   118e8:	b34d                	j	1168a <alloc_slot+0x174>
   118ea:	4409                	li	s0,2
   118ec:	bb79                	j	1168a <alloc_slot+0x174>
   118ee:	6785                	lui	a5,0x1
   118f0:	fff78693          	addi	a3,a5,-1 # fff <exit-0xf121>
   118f4:	17c1                	addi	a5,a5,-16
   118f6:	0387d7b3          	divu	a5,a5,s8
   118fa:	7098                	ld	a4,32(s1)
   118fc:	00cada93          	srli	s5,s5,0xc
   11900:	0ab2                	slli	s5,s5,0xc
   11902:	8f75                	and	a4,a4,a3
   11904:	01576733          	or	a4,a4,s5
   11908:	f098                	sd	a4,32(s1)
   1190a:	00ca2703          	lw	a4,12(s4)
   1190e:	2705                	addiw	a4,a4,1
   11910:	00ea2623          	sw	a4,12(s4)
   11914:	37fd                	addiw	a5,a5,-1
   11916:	0087c463          	blt	a5,s0,1191e <alloc_slot+0x408>
   1191a:	fff4079b          	addiw	a5,s0,-1
   1191e:	873e                	mv	a4,a5
   11920:	0007d363          	bgez	a5,11926 <alloc_slot+0x410>
   11924:	4701                	li	a4,0
   11926:	0007079b          	sext.w	a5,a4
   1192a:	0b8e                	slli	s7,s7,0x3
   1192c:	9bd2                	add	s7,s7,s4
   1192e:	000bb703          	ld	a4,0(s7)
   11932:	03f97913          	andi	s2,s2,63
   11936:	091a                	slli	s2,s2,0x6
   11938:	9722                	add	a4,a4,s0
   1193a:	00ebb023          	sd	a4,0(s7)
   1193e:	4709                	li	a4,2
   11940:	00f716bb          	sllw	a3,a4,a5
   11944:	36fd                	addiw	a3,a3,-1
   11946:	cc94                	sw	a3,24(s1)
   11948:	4c94                	lw	a3,24(s1)
   1194a:	347d                	addiw	s0,s0,-1
   1194c:	0087173b          	sllw	a4,a4,s0
   11950:	9f15                	subw	a4,a4,a3
   11952:	377d                	addiw	a4,a4,-1
   11954:	ccd8                	sw	a4,28(s1)
   11956:	00854703          	lbu	a4,8(a0)
   1195a:	8bfd                	andi	a5,a5,31
   1195c:	e888                	sd	a0,16(s1)
   1195e:	9b01                	andi	a4,a4,-32
   11960:	8fd9                	or	a5,a5,a4
   11962:	00f50423          	sb	a5,8(a0)
   11966:	0204d783          	lhu	a5,32(s1)
   1196a:	887d                	andi	s0,s0,31
   1196c:	777d                	lui	a4,0xfffff
   1196e:	02046413          	ori	s0,s0,32
   11972:	8ff9                	and	a5,a5,a4
   11974:	00896933          	or	s2,s2,s0
   11978:	00f96933          	or	s2,s2,a5
   1197c:	4c9c                	lw	a5,24(s1)
   1197e:	e104                	sd	s1,0(a0)
   11980:	00399513          	slli	a0,s3,0x3
   11984:	37fd                	addiw	a5,a5,-1
   11986:	9552                	add	a0,a0,s4
   11988:	03249023          	sh	s2,32(s1)
   1198c:	cc9c                	sw	a5,24(s1)
   1198e:	85a6                	mv	a1,s1
   11990:	f80ff0ef          	jal	ra,11110 <queue>
   11994:	4501                	li	a0,0
   11996:	bdc1                	j	11866 <alloc_slot+0x350>
   11998:	00ca8593          	addi	a1,s5,12
   1199c:	852e                	mv	a0,a1
   1199e:	e42e                	sd	a1,8(sp)
   119a0:	8abff0ef          	jal	ra,1124a <size_to_class>
   119a4:	65a2                	ld	a1,8(sp)
   119a6:	8aaa                	mv	s5,a0
   119a8:	b6fff0ef          	jal	ra,11516 <alloc_slot>
   119ac:	85aa                	mv	a1,a0
   119ae:	d40540e3          	bltz	a0,116ee <alloc_slot+0x1d8>
   119b2:	001a9793          	slli	a5,s5,0x1
   119b6:	9cbe                	add	s9,s9,a5
   119b8:	0aa9                	addi	s5,s5,10
   119ba:	000cd603          	lhu	a2,0(s9)
   119be:	0a8e                	slli	s5,s5,0x3
   119c0:	9ad2                	add	s5,s5,s4
   119c2:	00ca2683          	lw	a3,12(s4)
   119c6:	000ab503          	ld	a0,0(s5)
   119ca:	0046161b          	slliw	a2,a2,0x4
   119ce:	3671                	addiw	a2,a2,-4
   119d0:	f98ff0ef          	jal	ra,11168 <enframe>
   119d4:	709c                	ld	a5,32(s1)
   119d6:	00c50713          	addi	a4,a0,12
   119da:	17d2                	slli	a5,a5,0x34
   119dc:	93d1                	srli	a5,a5,0x34
   119de:	f09c                	sd	a5,32(s1)
   119e0:	ffd54783          	lbu	a5,-3(a0)
   119e4:	8bfd                	andi	a5,a5,31
   119e6:	fc07e793          	ori	a5,a5,-64
   119ea:	fef50ea3          	sb	a5,-3(a0)
   119ee:	4781                	li	a5,0
   119f0:	00070023          	sb	zero,0(a4) # fffffffffffff000 <__BSS_END__+0xfffffffffffe52e8>
   119f4:	2785                	addiw	a5,a5,1
   119f6:	9762                	add	a4,a4,s8
   119f8:	fef45ce3          	bge	s0,a5,119f0 <alloc_slot+0x4da>
   119fc:	fff4079b          	addiw	a5,s0,-1
   11a00:	b72d                	j	1192a <alloc_slot+0x414>

0000000000011a02 <__libc_malloc_impl>:
   11a02:	77f9                	lui	a5,0xffffe
   11a04:	7139                	addi	sp,sp,-64
   11a06:	17f5                	addi	a5,a5,-3
   11a08:	fc06                	sd	ra,56(sp)
   11a0a:	f822                	sd	s0,48(sp)
   11a0c:	f426                	sd	s1,40(sp)
   11a0e:	f04a                	sd	s2,32(sp)
   11a10:	ec4e                	sd	s3,24(sp)
   11a12:	8385                	srli	a5,a5,0x1
   11a14:	0ca7e163          	bltu	a5,a0,11ad6 <__libc_malloc_impl+0xd4>
   11a18:	000207b7          	lui	a5,0x20
   11a1c:	17ad                	addi	a5,a5,-21
   11a1e:	892a                	mv	s2,a0
   11a20:	0ca7e763          	bltu	a5,a0,11aee <__libc_malloc_impl+0xec>
   11a24:	827ff0ef          	jal	ra,1124a <size_to_class>
   11a28:	84aa                	mv	s1,a0
   11a2a:	8c1ff0ef          	jal	ra,112ea <rdlock>
   11a2e:	00a48793          	addi	a5,s1,10
   11a32:	ba818993          	addi	s3,gp,-1112 # 193a8 <__malloc_context>
   11a36:	078e                	slli	a5,a5,0x3
   11a38:	97ce                	add	a5,a5,s3
   11a3a:	6380                	ld	s0,0(a5)
   11a3c:	e02d                	bnez	s0,11a9e <__libc_malloc_impl+0x9c>
   11a3e:	ffc4879b          	addiw	a5,s1,-4
   11a42:	46ed                	li	a3,27
   11a44:	4701                	li	a4,0
   11a46:	04f6ed63          	bltu	a3,a5,11aa0 <__libc_malloc_impl+0x9e>
   11a4a:	4799                	li	a5,6
   11a4c:	04f48a63          	beq	s1,a5,11aa0 <__libc_malloc_impl+0x9e>
   11a50:	0014f793          	andi	a5,s1,1
   11a54:	e7b1                	bnez	a5,11aa0 <__libc_malloc_impl+0x9e>
   11a56:	03a48793          	addi	a5,s1,58
   11a5a:	078e                	slli	a5,a5,0x3
   11a5c:	97ce                	add	a5,a5,s3
   11a5e:	639c                	ld	a5,0(a5)
   11a60:	e3a1                	bnez	a5,11aa0 <__libc_malloc_impl+0x9e>
   11a62:	0014e793          	ori	a5,s1,1
   11a66:	2781                	sext.w	a5,a5
   11a68:	03a78713          	addi	a4,a5,58 # 2003a <__BSS_END__+0x6322>
   11a6c:	070e                	slli	a4,a4,0x3
   11a6e:	974e                	add	a4,a4,s3
   11a70:	6314                	ld	a3,0(a4)
   11a72:	00a78713          	addi	a4,a5,10
   11a76:	070e                	slli	a4,a4,0x3
   11a78:	974e                	add	a4,a4,s3
   11a7a:	6318                	ld	a4,0(a4)
   11a7c:	c709                	beqz	a4,11a86 <__libc_malloc_impl+0x84>
   11a7e:	4f10                	lw	a2,24(a4)
   11a80:	e601                	bnez	a2,11a88 <__libc_malloc_impl+0x86>
   11a82:	4f58                	lw	a4,28(a4)
   11a84:	e311                	bnez	a4,11a88 <__libc_malloc_impl+0x86>
   11a86:	068d                	addi	a3,a3,3
   11a88:	4731                	li	a4,12
   11a8a:	00d76363          	bltu	a4,a3,11a90 <__libc_malloc_impl+0x8e>
   11a8e:	84be                	mv	s1,a5
   11a90:	00a48793          	addi	a5,s1,10
   11a94:	078e                	slli	a5,a5,0x3
   11a96:	97ce                	add	a5,a5,s3
   11a98:	6380                	ld	s0,0(a5)
   11a9a:	4701                	li	a4,0
   11a9c:	c011                	beqz	s0,11aa0 <__libc_malloc_impl+0x9e>
   11a9e:	4c18                	lw	a4,24(s0)
   11aa0:	40e007bb          	negw	a5,a4
   11aa4:	8ff9                	and	a5,a5,a4
   11aa6:	2781                	sext.w	a5,a5
   11aa8:	0c078c63          	beqz	a5,11b80 <__libc_malloc_impl+0x17e>
   11aac:	9f1d                	subw	a4,a4,a5
   11aae:	cc18                	sw	a4,24(s0)
   11ab0:	40f0073b          	negw	a4,a5
   11ab4:	8ff9                	and	a5,a5,a4
   11ab6:	076be737          	lui	a4,0x76be
   11aba:	6297071b          	addiw	a4,a4,1577
   11abe:	02e787bb          	mulw	a5,a5,a4
   11ac2:	00005717          	auipc	a4,0x5
   11ac6:	c6670713          	addi	a4,a4,-922 # 16728 <debruijn32.0>
   11aca:	01b7d79b          	srliw	a5,a5,0x1b
   11ace:	97ba                	add	a5,a5,a4
   11ad0:	0007c583          	lbu	a1,0(a5)
   11ad4:	a051                	j	11b58 <__libc_malloc_impl+0x156>
   11ad6:	31c020ef          	jal	ra,13df2 <__errno_location>
   11ada:	47b1                	li	a5,12
   11adc:	c11c                	sw	a5,0(a0)
   11ade:	70e2                	ld	ra,56(sp)
   11ae0:	7442                	ld	s0,48(sp)
   11ae2:	74a2                	ld	s1,40(sp)
   11ae4:	7902                	ld	s2,32(sp)
   11ae6:	69e2                	ld	s3,24(sp)
   11ae8:	4501                	li	a0,0
   11aea:	6121                	addi	sp,sp,64
   11aec:	8082                	ret
   11aee:	01450993          	addi	s3,a0,20
   11af2:	4781                	li	a5,0
   11af4:	577d                	li	a4,-1
   11af6:	02200693          	li	a3,34
   11afa:	460d                	li	a2,3
   11afc:	85ce                	mv	a1,s3
   11afe:	4501                	li	a0,0
   11b00:	228000ef          	jal	ra,11d28 <__mmap>
   11b04:	57fd                	li	a5,-1
   11b06:	84aa                	mv	s1,a0
   11b08:	fcf50be3          	beq	a0,a5,11ade <__libc_malloc_impl+0xdc>
   11b0c:	fdeff0ef          	jal	ra,112ea <rdlock>
   11b10:	feaff0ef          	jal	ra,112fa <step_seq>
   11b14:	82dff0ef          	jal	ra,11340 <__malloc_alloc_meta>
   11b18:	842a                	mv	s0,a0
   11b1a:	e911                	bnez	a0,11b2e <__libc_malloc_impl+0x12c>
   11b1c:	f4818513          	addi	a0,gp,-184 # 19748 <__malloc_lock>
   11b20:	06e020ef          	jal	ra,13b8e <__unlock>
   11b24:	85ce                	mv	a1,s3
   11b26:	8526                	mv	a0,s1
   11b28:	2b0000ef          	jal	ra,11dd8 <__munmap>
   11b2c:	bf4d                	j	11ade <__libc_malloc_impl+0xdc>
   11b2e:	6705                	lui	a4,0x1
   11b30:	01370793          	addi	a5,a4,19 # 1013 <exit-0xf10d>
   11b34:	97ca                	add	a5,a5,s2
   11b36:	83b1                	srli	a5,a5,0xc
   11b38:	1701                	addi	a4,a4,-32
   11b3a:	e904                	sd	s1,16(a0)
   11b3c:	07b2                	slli	a5,a5,0xc
   11b3e:	e088                	sd	a0,0(s1)
   11b40:	8fd9                	or	a5,a5,a4
   11b42:	ba818713          	addi	a4,gp,-1112 # 193a8 <__malloc_context>
   11b46:	f11c                	sd	a5,32(a0)
   11b48:	475c                	lw	a5,12(a4)
   11b4a:	00052e23          	sw	zero,28(a0)
   11b4e:	00052c23          	sw	zero,24(a0)
   11b52:	2785                	addiw	a5,a5,1
   11b54:	c75c                	sw	a5,12(a4)
   11b56:	4581                	li	a1,0
   11b58:	bb41a683          	lw	a3,-1100(gp) # 193b4 <__malloc_context+0xc>
   11b5c:	f4818513          	addi	a0,gp,-184 # 19748 <__malloc_lock>
   11b60:	e42e                	sd	a1,8(sp)
   11b62:	e036                	sd	a3,0(sp)
   11b64:	02a020ef          	jal	ra,13b8e <__unlock>
   11b68:	8522                	mv	a0,s0
   11b6a:	7442                	ld	s0,48(sp)
   11b6c:	6682                	ld	a3,0(sp)
   11b6e:	65a2                	ld	a1,8(sp)
   11b70:	70e2                	ld	ra,56(sp)
   11b72:	74a2                	ld	s1,40(sp)
   11b74:	69e2                	ld	s3,24(sp)
   11b76:	864a                	mv	a2,s2
   11b78:	7902                	ld	s2,32(sp)
   11b7a:	6121                	addi	sp,sp,64
   11b7c:	decff06f          	j	11168 <enframe>
   11b80:	85ca                	mv	a1,s2
   11b82:	8526                	mv	a0,s1
   11b84:	993ff0ef          	jal	ra,11516 <alloc_slot>
   11b88:	85aa                	mv	a1,a0
   11b8a:	00055763          	bgez	a0,11b98 <__libc_malloc_impl+0x196>
   11b8e:	f4818513          	addi	a0,gp,-184 # 19748 <__malloc_lock>
   11b92:	7fd010ef          	jal	ra,13b8e <__unlock>
   11b96:	b7a1                	j	11ade <__libc_malloc_impl+0xdc>
   11b98:	04a9                	addi	s1,s1,10
   11b9a:	048e                	slli	s1,s1,0x3
   11b9c:	99a6                	add	s3,s3,s1
   11b9e:	0009b403          	ld	s0,0(s3)
   11ba2:	bf5d                	j	11b58 <__libc_malloc_impl+0x156>

0000000000011ba4 <__malloc_allzerop>:
   11ba4:	00f57793          	andi	a5,a0,15
   11ba8:	c781                	beqz	a5,11bb0 <__malloc_allzerop+0xc>
   11baa:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11bae:	9002                	ebreak
   11bb0:	ffd54603          	lbu	a2,-3(a0)
   11bb4:	ffc54783          	lbu	a5,-4(a0)
   11bb8:	ffe55703          	lhu	a4,-2(a0)
   11bbc:	01f67813          	andi	a6,a2,31
   11bc0:	8a7d                	andi	a2,a2,31
   11bc2:	cf89                	beqz	a5,11bdc <__malloc_allzerop+0x38>
   11bc4:	c701                	beqz	a4,11bcc <__malloc_allzerop+0x28>
   11bc6:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11bca:	9002                	ebreak
   11bcc:	ff852703          	lw	a4,-8(a0)
   11bd0:	67c1                	lui	a5,0x10
   11bd2:	00f75563          	bge	a4,a5,11bdc <__malloc_allzerop+0x38>
   11bd6:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11bda:	9002                	ebreak
   11bdc:	0047179b          	slliw	a5,a4,0x4
   11be0:	8d1d                	sub	a0,a0,a5
   11be2:	ff053683          	ld	a3,-16(a0)
   11be6:	ff050793          	addi	a5,a0,-16
   11bea:	6a8c                	ld	a1,16(a3)
   11bec:	00b78563          	beq	a5,a1,11bf6 <__malloc_allzerop+0x52>
   11bf0:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11bf4:	9002                	ebreak
   11bf6:	729c                	ld	a5,32(a3)
   11bf8:	01f7f593          	andi	a1,a5,31
   11bfc:	00c5d563          	bge	a1,a2,11c06 <__malloc_allzerop+0x62>
   11c00:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11c04:	9002                	ebreak
   11c06:	4e8c                	lw	a1,24(a3)
   11c08:	00c5d5bb          	srlw	a1,a1,a2
   11c0c:	8985                	andi	a1,a1,1
   11c0e:	c581                	beqz	a1,11c16 <__malloc_allzerop+0x72>
   11c10:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11c14:	9002                	ebreak
   11c16:	4ecc                	lw	a1,28(a3)
   11c18:	00c5d63b          	srlw	a2,a1,a2
   11c1c:	8a05                	andi	a2,a2,1
   11c1e:	c601                	beqz	a2,11c26 <__malloc_allzerop+0x82>
   11c20:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11c24:	9002                	ebreak
   11c26:	767d                	lui	a2,0xfffff
   11c28:	8e75                	and	a2,a2,a3
   11c2a:	620c                	ld	a1,0(a2)
   11c2c:	ba81b603          	ld	a2,-1112(gp) # 193a8 <__malloc_context>
   11c30:	00c58563          	beq	a1,a2,11c3a <__malloc_allzerop+0x96>
   11c34:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11c38:	9002                	ebreak
   11c3a:	1141                	addi	sp,sp,-16
   11c3c:	e022                	sd	s0,0(sp)
   11c3e:	0067d413          	srli	s0,a5,0x6
   11c42:	e406                	sd	ra,8(sp)
   11c44:	03f47413          	andi	s0,s0,63
   11c48:	02f00613          	li	a2,47
   11c4c:	02866863          	bltu	a2,s0,11c7c <__malloc_allzerop+0xd8>
   11c50:	00141593          	slli	a1,s0,0x1
   11c54:	00005617          	auipc	a2,0x5
   11c58:	a7460613          	addi	a2,a2,-1420 # 166c8 <__malloc_size_classes>
   11c5c:	962e                	add	a2,a2,a1
   11c5e:	00065603          	lhu	a2,0(a2)
   11c62:	02c8053b          	mulw	a0,a6,a2
   11c66:	00a75563          	bge	a4,a0,11c70 <__malloc_allzerop+0xcc>
   11c6a:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11c6e:	9002                	ebreak
   11c70:	9e29                	addw	a2,a2,a0
   11c72:	00c74f63          	blt	a4,a2,11c90 <__malloc_allzerop+0xec>
   11c76:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11c7a:	9002                	ebreak
   11c7c:	6605                	lui	a2,0x1
   11c7e:	fc060613          	addi	a2,a2,-64 # fc0 <exit-0xf160>
   11c82:	00c7f5b3          	and	a1,a5,a2
   11c86:	00c58563          	beq	a1,a2,11c90 <__malloc_allzerop+0xec>
   11c8a:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11c8e:	9002                	ebreak
   11c90:	767d                	lui	a2,0xfffff
   11c92:	8e7d                	and	a2,a2,a5
   11c94:	ca09                	beqz	a2,11ca6 <__malloc_allzerop+0x102>
   11c96:	83b1                	srli	a5,a5,0xc
   11c98:	07a2                	slli	a5,a5,0x8
   11c9a:	17fd                	addi	a5,a5,-1
   11c9c:	00e7f563          	bgeu	a5,a4,11ca6 <__malloc_allzerop+0x102>
   11ca0:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   11ca4:	9002                	ebreak
   11ca6:	02f00793          	li	a5,47
   11caa:	4505                	li	a0,1
   11cac:	0287e163          	bltu	a5,s0,11cce <__malloc_allzerop+0x12a>
   11cb0:	8536                	mv	a0,a3
   11cb2:	c86ff0ef          	jal	ra,11138 <get_stride>
   11cb6:	0406                	slli	s0,s0,0x1
   11cb8:	00005797          	auipc	a5,0x5
   11cbc:	a1078793          	addi	a5,a5,-1520 # 166c8 <__malloc_size_classes>
   11cc0:	97a2                	add	a5,a5,s0
   11cc2:	0007d783          	lhu	a5,0(a5)
   11cc6:	0047979b          	slliw	a5,a5,0x4
   11cca:	00f53533          	sltu	a0,a0,a5
   11cce:	60a2                	ld	ra,8(sp)
   11cd0:	6402                	ld	s0,0(sp)
   11cd2:	0141                	addi	sp,sp,16
   11cd4:	8082                	ret

0000000000011cd6 <posix_memalign>:
   11cd6:	471d                	li	a4,7
   11cd8:	87ae                	mv	a5,a1
   11cda:	02b77163          	bgeu	a4,a1,11cfc <posix_memalign+0x26>
   11cde:	1141                	addi	sp,sp,-16
   11ce0:	e022                	sd	s0,0(sp)
   11ce2:	85b2                	mv	a1,a2
   11ce4:	842a                	mv	s0,a0
   11ce6:	853e                	mv	a0,a5
   11ce8:	e406                	sd	ra,8(sp)
   11cea:	210020ef          	jal	ra,13efa <aligned_alloc>
   11cee:	c909                	beqz	a0,11d00 <posix_memalign+0x2a>
   11cf0:	e008                	sd	a0,0(s0)
   11cf2:	60a2                	ld	ra,8(sp)
   11cf4:	6402                	ld	s0,0(sp)
   11cf6:	4501                	li	a0,0
   11cf8:	0141                	addi	sp,sp,16
   11cfa:	8082                	ret
   11cfc:	4559                	li	a0,22
   11cfe:	8082                	ret
   11d00:	0f2020ef          	jal	ra,13df2 <__errno_location>
   11d04:	60a2                	ld	ra,8(sp)
   11d06:	6402                	ld	s0,0(sp)
   11d08:	4108                	lw	a0,0(a0)
   11d0a:	0141                	addi	sp,sp,16
   11d0c:	8082                	ret

0000000000011d0e <__madvise>:
   11d0e:	1141                	addi	sp,sp,-16
   11d10:	e406                	sd	ra,8(sp)
   11d12:	0e900893          	li	a7,233
   11d16:	00000073          	ecall
   11d1a:	17a020ef          	jal	ra,13e94 <__syscall_ret>
   11d1e:	60a2                	ld	ra,8(sp)
   11d20:	2501                	sext.w	a0,a0
   11d22:	0141                	addi	sp,sp,16
   11d24:	8082                	ret

0000000000011d26 <__vm_wait>:
   11d26:	8082                	ret

0000000000011d28 <__mmap>:
   11d28:	7139                	addi	sp,sp,-64
   11d2a:	f822                	sd	s0,48(sp)
   11d2c:	fc06                	sd	ra,56(sp)
   11d2e:	8436                	mv	s0,a3
   11d30:	f426                	sd	s1,40(sp)
   11d32:	03479693          	slli	a3,a5,0x34
   11d36:	ca99                	beqz	a3,11d4c <__mmap+0x24>
   11d38:	0ba020ef          	jal	ra,13df2 <__errno_location>
   11d3c:	47d9                	li	a5,22
   11d3e:	70e2                	ld	ra,56(sp)
   11d40:	7442                	ld	s0,48(sp)
   11d42:	c11c                	sw	a5,0(a0)
   11d44:	74a2                	ld	s1,40(sp)
   11d46:	557d                	li	a0,-1
   11d48:	6121                	addi	sp,sp,64
   11d4a:	8082                	ret
   11d4c:	56f5                	li	a3,-3
   11d4e:	8285                	srli	a3,a3,0x1
   11d50:	00b6f663          	bgeu	a3,a1,11d5c <__mmap+0x34>
   11d54:	09e020ef          	jal	ra,13df2 <__errno_location>
   11d58:	47b1                	li	a5,12
   11d5a:	b7d5                	j	11d3e <__mmap+0x16>
   11d5c:	01047693          	andi	a3,s0,16
   11d60:	84aa                	mv	s1,a0
   11d62:	ca99                	beqz	a3,11d78 <__mmap+0x50>
   11d64:	ec3e                	sd	a5,24(sp)
   11d66:	e83a                	sd	a4,16(sp)
   11d68:	e432                	sd	a2,8(sp)
   11d6a:	e02e                	sd	a1,0(sp)
   11d6c:	fbbff0ef          	jal	ra,11d26 <__vm_wait>
   11d70:	67e2                	ld	a5,24(sp)
   11d72:	6742                	ld	a4,16(sp)
   11d74:	6622                	ld	a2,8(sp)
   11d76:	6582                	ld	a1,0(sp)
   11d78:	0de00893          	li	a7,222
   11d7c:	8526                	mv	a0,s1
   11d7e:	86a2                	mv	a3,s0
   11d80:	00000073          	ecall
   11d84:	57fd                	li	a5,-1
   11d86:	00f51a63          	bne	a0,a5,11d9a <__mmap+0x72>
   11d8a:	e881                	bnez	s1,11d9a <__mmap+0x72>
   11d8c:	03047413          	andi	s0,s0,48
   11d90:	02000793          	li	a5,32
   11d94:	00f41363          	bne	s0,a5,11d9a <__mmap+0x72>
   11d98:	5551                	li	a0,-12
   11d9a:	7442                	ld	s0,48(sp)
   11d9c:	70e2                	ld	ra,56(sp)
   11d9e:	74a2                	ld	s1,40(sp)
   11da0:	6121                	addi	sp,sp,64
   11da2:	0f20206f          	j	13e94 <__syscall_ret>

0000000000011da6 <__mprotect>:
   11da6:	b401b703          	ld	a4,-1216(gp) # 19340 <__libc+0x30>
   11daa:	40e006b3          	neg	a3,a4
   11dae:	177d                	addi	a4,a4,-1
   11db0:	87aa                	mv	a5,a0
   11db2:	972e                	add	a4,a4,a1
   11db4:	00e785b3          	add	a1,a5,a4
   11db8:	1141                	addi	sp,sp,-16
   11dba:	8d75                	and	a0,a0,a3
   11dbc:	8df5                	and	a1,a1,a3
   11dbe:	e406                	sd	ra,8(sp)
   11dc0:	0e200893          	li	a7,226
   11dc4:	8d89                	sub	a1,a1,a0
   11dc6:	00000073          	ecall
   11dca:	0ca020ef          	jal	ra,13e94 <__syscall_ret>
   11dce:	60a2                	ld	ra,8(sp)
   11dd0:	2501                	sext.w	a0,a0
   11dd2:	0141                	addi	sp,sp,16
   11dd4:	8082                	ret

0000000000011dd6 <dummy>:
   11dd6:	8082                	ret

0000000000011dd8 <__munmap>:
   11dd8:	1101                	addi	sp,sp,-32
   11dda:	ec06                	sd	ra,24(sp)
   11ddc:	e42a                	sd	a0,8(sp)
   11dde:	e02e                	sd	a1,0(sp)
   11de0:	f47ff0ef          	jal	ra,11d26 <__vm_wait>
   11de4:	6522                	ld	a0,8(sp)
   11de6:	6582                	ld	a1,0(sp)
   11de8:	0d700893          	li	a7,215
   11dec:	00000073          	ecall
   11df0:	0a4020ef          	jal	ra,13e94 <__syscall_ret>
   11df4:	60e2                	ld	ra,24(sp)
   11df6:	2501                	sext.w	a0,a0
   11df8:	6105                	addi	sp,sp,32
   11dfa:	8082                	ret

0000000000011dfc <fprintf>:
   11dfc:	715d                	addi	sp,sp,-80
   11dfe:	f032                	sd	a2,32(sp)
   11e00:	1010                	addi	a2,sp,32
   11e02:	ec06                	sd	ra,24(sp)
   11e04:	f436                	sd	a3,40(sp)
   11e06:	f83a                	sd	a4,48(sp)
   11e08:	fc3e                	sd	a5,56(sp)
   11e0a:	e0c2                	sd	a6,64(sp)
   11e0c:	e4c6                	sd	a7,72(sp)
   11e0e:	e432                	sd	a2,8(sp)
   11e10:	65c010ef          	jal	ra,1346c <vfprintf>
   11e14:	60e2                	ld	ra,24(sp)
   11e16:	6161                	addi	sp,sp,80
   11e18:	8082                	ret

0000000000011e1a <locking_putc>:
   11e1a:	1101                	addi	sp,sp,-32
   11e1c:	400007b7          	lui	a5,0x40000
   11e20:	e822                	sd	s0,16(sp)
   11e22:	e426                	sd	s1,8(sp)
   11e24:	e04a                	sd	s2,0(sp)
   11e26:	ec06                	sd	ra,24(sp)
   11e28:	892a                	mv	s2,a0
   11e2a:	842e                	mv	s0,a1
   11e2c:	08c58493          	addi	s1,a1,140
   11e30:	4681                	li	a3,0
   11e32:	17fd                	addi	a5,a5,-1
   11e34:	1604a72f          	lr.w.aqrl	a4,(s1)
   11e38:	00d71563          	bne	a4,a3,11e42 <locking_putc+0x28>
   11e3c:	1ef4a62f          	sc.w.aqrl	a2,a5,(s1)
   11e40:	fa75                	bnez	a2,11e34 <locking_putc+0x1a>
   11e42:	0007079b          	sext.w	a5,a4
   11e46:	c781                	beqz	a5,11e4e <locking_putc+0x34>
   11e48:	852e                	mv	a0,a1
   11e4a:	3d8020ef          	jal	ra,14222 <__lockfile>
   11e4e:	09042783          	lw	a5,144(s0)
   11e52:	0ff97713          	zext.b	a4,s2
   11e56:	06e78363          	beq	a5,a4,11ebc <locking_putc+0xa2>
   11e5a:	741c                	ld	a5,40(s0)
   11e5c:	7014                	ld	a3,32(s0)
   11e5e:	04d78f63          	beq	a5,a3,11ebc <locking_putc+0xa2>
   11e62:	00178693          	addi	a3,a5,1 # 40000001 <__BSS_END__+0x3ffe62e9>
   11e66:	f414                	sd	a3,40(s0)
   11e68:	01278023          	sb	s2,0(a5)
   11e6c:	4601                	li	a2,0
   11e6e:	08c42783          	lw	a5,140(s0)
   11e72:	2781                	sext.w	a5,a5
   11e74:	1604a6af          	lr.w.aqrl	a3,(s1)
   11e78:	00f69563          	bne	a3,a5,11e82 <locking_putc+0x68>
   11e7c:	1ec4a5af          	sc.w.aqrl	a1,a2,(s1)
   11e80:	f9f5                	bnez	a1,11e74 <locking_putc+0x5a>
   11e82:	2681                	sext.w	a3,a3
   11e84:	fed795e3          	bne	a5,a3,11e6e <locking_putc+0x54>
   11e88:	83f9                	srli	a5,a5,0x1e
   11e8a:	8b85                	andi	a5,a5,1
   11e8c:	c38d                	beqz	a5,11eae <locking_putc+0x94>
   11e8e:	06200893          	li	a7,98
   11e92:	8526                	mv	a0,s1
   11e94:	08100593          	li	a1,129
   11e98:	4605                	li	a2,1
   11e9a:	00000073          	ecall
   11e9e:	fda00793          	li	a5,-38
   11ea2:	00f51663          	bne	a0,a5,11eae <locking_putc+0x94>
   11ea6:	8526                	mv	a0,s1
   11ea8:	4585                	li	a1,1
   11eaa:	00000073          	ecall
   11eae:	60e2                	ld	ra,24(sp)
   11eb0:	6442                	ld	s0,16(sp)
   11eb2:	64a2                	ld	s1,8(sp)
   11eb4:	6902                	ld	s2,0(sp)
   11eb6:	853a                	mv	a0,a4
   11eb8:	6105                	addi	sp,sp,32
   11eba:	8082                	ret
   11ebc:	85ba                	mv	a1,a4
   11ebe:	8522                	mv	a0,s0
   11ec0:	446020ef          	jal	ra,14306 <__overflow>
   11ec4:	872a                	mv	a4,a0
   11ec6:	b75d                	j	11e6c <locking_putc+0x52>

0000000000011ec8 <fputc>:
   11ec8:	08c5a683          	lw	a3,140(a1)
   11ecc:	87ae                	mv	a5,a1
   11ece:	0006871b          	sext.w	a4,a3
   11ed2:	0006cc63          	bltz	a3,11eea <fputc+0x22>
   11ed6:	c71d                	beqz	a4,11f04 <fputc+0x3c>
   11ed8:	8692                	mv	a3,tp
   11eda:	f586a603          	lw	a2,-168(a3)
   11ede:	c00006b7          	lui	a3,0xc0000
   11ee2:	16fd                	addi	a3,a3,-1
   11ee4:	8f75                	and	a4,a4,a3
   11ee6:	00e61f63          	bne	a2,a4,11f04 <fputc+0x3c>
   11eea:	0907a703          	lw	a4,144(a5)
   11eee:	0ff57593          	zext.b	a1,a0
   11ef2:	00b70663          	beq	a4,a1,11efe <fputc+0x36>
   11ef6:	7798                	ld	a4,40(a5)
   11ef8:	7394                	ld	a3,32(a5)
   11efa:	00d71763          	bne	a4,a3,11f08 <fputc+0x40>
   11efe:	853e                	mv	a0,a5
   11f00:	4060206f          	j	14306 <__overflow>
   11f04:	85be                	mv	a1,a5
   11f06:	bf11                	j	11e1a <locking_putc>
   11f08:	00170693          	addi	a3,a4,1
   11f0c:	f794                	sd	a3,40(a5)
   11f0e:	00a70023          	sb	a0,0(a4)
   11f12:	852e                	mv	a0,a1
   11f14:	8082                	ret

0000000000011f16 <__fwritex>:
   11f16:	721c                	ld	a5,32(a2)
   11f18:	7179                	addi	sp,sp,-48
   11f1a:	f022                	sd	s0,32(sp)
   11f1c:	e84a                	sd	s2,16(sp)
   11f1e:	e44e                	sd	s3,8(sp)
   11f20:	f406                	sd	ra,40(sp)
   11f22:	ec26                	sd	s1,24(sp)
   11f24:	89aa                	mv	s3,a0
   11f26:	892e                	mv	s2,a1
   11f28:	8432                	mv	s0,a2
   11f2a:	c38d                	beqz	a5,11f4c <__fwritex+0x36>
   11f2c:	701c                	ld	a5,32(s0)
   11f2e:	7418                	ld	a4,40(s0)
   11f30:	8f99                	sub	a5,a5,a4
   11f32:	0327f363          	bgeu	a5,s2,11f58 <__fwritex+0x42>
   11f36:	643c                	ld	a5,72(s0)
   11f38:	8522                	mv	a0,s0
   11f3a:	7402                	ld	s0,32(sp)
   11f3c:	70a2                	ld	ra,40(sp)
   11f3e:	64e2                	ld	s1,24(sp)
   11f40:	864a                	mv	a2,s2
   11f42:	85ce                	mv	a1,s3
   11f44:	6942                	ld	s2,16(sp)
   11f46:	69a2                	ld	s3,8(sp)
   11f48:	6145                	addi	sp,sp,48
   11f4a:	8782                	jr	a5
   11f4c:	8532                	mv	a0,a2
   11f4e:	522020ef          	jal	ra,14470 <__towrite>
   11f52:	dd69                	beqz	a0,11f2c <__fwritex+0x16>
   11f54:	4501                	li	a0,0
   11f56:	a005                	j	11f76 <__fwritex+0x60>
   11f58:	09042783          	lw	a5,144(s0)
   11f5c:	84ca                	mv	s1,s2
   11f5e:	4729                	li	a4,10
   11f60:	0207d363          	bgez	a5,11f86 <__fwritex+0x70>
   11f64:	7408                	ld	a0,40(s0)
   11f66:	8626                	mv	a2,s1
   11f68:	85ce                	mv	a1,s3
   11f6a:	60c010ef          	jal	ra,13576 <memcpy>
   11f6e:	741c                	ld	a5,40(s0)
   11f70:	854a                	mv	a0,s2
   11f72:	97a6                	add	a5,a5,s1
   11f74:	f41c                	sd	a5,40(s0)
   11f76:	70a2                	ld	ra,40(sp)
   11f78:	7402                	ld	s0,32(sp)
   11f7a:	64e2                	ld	s1,24(sp)
   11f7c:	6942                	ld	s2,16(sp)
   11f7e:	69a2                	ld	s3,8(sp)
   11f80:	6145                	addi	sp,sp,48
   11f82:	8082                	ret
   11f84:	84be                	mv	s1,a5
   11f86:	c485                	beqz	s1,11fae <__fwritex+0x98>
   11f88:	fff48793          	addi	a5,s1,-1
   11f8c:	00f986b3          	add	a3,s3,a5
   11f90:	0006c683          	lbu	a3,0(a3) # ffffffffc0000000 <__BSS_END__+0xffffffffbffe62e8>
   11f94:	fee698e3          	bne	a3,a4,11f84 <__fwritex+0x6e>
   11f98:	643c                	ld	a5,72(s0)
   11f9a:	8626                	mv	a2,s1
   11f9c:	85ce                	mv	a1,s3
   11f9e:	8522                	mv	a0,s0
   11fa0:	9782                	jalr	a5
   11fa2:	fc956ae3          	bltu	a0,s1,11f76 <__fwritex+0x60>
   11fa6:	99a6                	add	s3,s3,s1
   11fa8:	409904b3          	sub	s1,s2,s1
   11fac:	bf65                	j	11f64 <__fwritex+0x4e>
   11fae:	84ca                	mv	s1,s2
   11fb0:	bf55                	j	11f64 <__fwritex+0x4e>

0000000000011fb2 <fwrite>:
   11fb2:	7139                	addi	sp,sp,-64
   11fb4:	f822                	sd	s0,48(sp)
   11fb6:	f426                	sd	s1,40(sp)
   11fb8:	f04a                	sd	s2,32(sp)
   11fba:	ec4e                	sd	s3,24(sp)
   11fbc:	e456                	sd	s5,8(sp)
   11fbe:	fc06                	sd	ra,56(sp)
   11fc0:	e852                	sd	s4,16(sp)
   11fc2:	02c58ab3          	mul	s5,a1,a2
   11fc6:	89aa                	mv	s3,a0
   11fc8:	892e                	mv	s2,a1
   11fca:	84b6                	mv	s1,a3
   11fcc:	4401                	li	s0,0
   11fce:	c191                	beqz	a1,11fd2 <fwrite+0x20>
   11fd0:	8432                	mv	s0,a2
   11fd2:	08c4a783          	lw	a5,140(s1)
   11fd6:	4a01                	li	s4,0
   11fd8:	0007c663          	bltz	a5,11fe4 <fwrite+0x32>
   11fdc:	8526                	mv	a0,s1
   11fde:	244020ef          	jal	ra,14222 <__lockfile>
   11fe2:	8a2a                	mv	s4,a0
   11fe4:	854e                	mv	a0,s3
   11fe6:	8626                	mv	a2,s1
   11fe8:	85d6                	mv	a1,s5
   11fea:	f2dff0ef          	jal	ra,11f16 <__fwritex>
   11fee:	89aa                	mv	s3,a0
   11ff0:	000a0563          	beqz	s4,11ffa <fwrite+0x48>
   11ff4:	8526                	mv	a0,s1
   11ff6:	2c8020ef          	jal	ra,142be <__unlockfile>
   11ffa:	013a8463          	beq	s5,s3,12002 <fwrite+0x50>
   11ffe:	0329d433          	divu	s0,s3,s2
   12002:	70e2                	ld	ra,56(sp)
   12004:	8522                	mv	a0,s0
   12006:	7442                	ld	s0,48(sp)
   12008:	74a2                	ld	s1,40(sp)
   1200a:	7902                	ld	s2,32(sp)
   1200c:	69e2                	ld	s3,24(sp)
   1200e:	6a42                	ld	s4,16(sp)
   12010:	6aa2                	ld	s5,8(sp)
   12012:	6121                	addi	sp,sp,64
   12014:	8082                	ret

0000000000012016 <printf>:
   12016:	711d                	addi	sp,sp,-96
   12018:	f42e                	sd	a1,40(sp)
   1201a:	f832                	sd	a2,48(sp)
   1201c:	85aa                	mv	a1,a0
   1201e:	1030                	addi	a2,sp,40
   12020:	00007517          	auipc	a0,0x7
   12024:	0d050513          	addi	a0,a0,208 # 190f0 <__stdout_FILE>
   12028:	ec06                	sd	ra,24(sp)
   1202a:	fc36                	sd	a3,56(sp)
   1202c:	e0ba                	sd	a4,64(sp)
   1202e:	e4be                	sd	a5,72(sp)
   12030:	e8c2                	sd	a6,80(sp)
   12032:	ecc6                	sd	a7,88(sp)
   12034:	e432                	sd	a2,8(sp)
   12036:	436010ef          	jal	ra,1346c <vfprintf>
   1203a:	60e2                	ld	ra,24(sp)
   1203c:	6125                	addi	sp,sp,96
   1203e:	8082                	ret

0000000000012040 <pop_arg>:
   12040:	35dd                	addiw	a1,a1,-9
   12042:	0005871b          	sext.w	a4,a1
   12046:	47c5                	li	a5,17
   12048:	0ae7e263          	bltu	a5,a4,120ec <pop_arg+0xac>
   1204c:	02059793          	slli	a5,a1,0x20
   12050:	01e7d593          	srli	a1,a5,0x1e
   12054:	00004797          	auipc	a5,0x4
   12058:	71878793          	addi	a5,a5,1816 # 1676c <small_cnt_tab+0x1c>
   1205c:	95be                	add	a1,a1,a5
   1205e:	4198                	lw	a4,0(a1)
   12060:	1141                	addi	sp,sp,-16
   12062:	e022                	sd	s0,0(sp)
   12064:	973e                	add	a4,a4,a5
   12066:	e406                	sd	ra,8(sp)
   12068:	621c                	ld	a5,0(a2)
   1206a:	842a                	mv	s0,a0
   1206c:	8702                	jr	a4
   1206e:	00878713          	addi	a4,a5,8
   12072:	439c                	lw	a5,0(a5)
   12074:	e218                	sd	a4,0(a2)
   12076:	e01c                	sd	a5,0(s0)
   12078:	60a2                	ld	ra,8(sp)
   1207a:	6402                	ld	s0,0(sp)
   1207c:	0141                	addi	sp,sp,16
   1207e:	8082                	ret
   12080:	00878713          	addi	a4,a5,8
   12084:	e218                	sd	a4,0(a2)
   12086:	0007e783          	lwu	a5,0(a5)
   1208a:	b7f5                	j	12076 <pop_arg+0x36>
   1208c:	00878713          	addi	a4,a5,8
   12090:	e218                	sd	a4,0(a2)
   12092:	00079783          	lh	a5,0(a5)
   12096:	b7c5                	j	12076 <pop_arg+0x36>
   12098:	00878713          	addi	a4,a5,8
   1209c:	e218                	sd	a4,0(a2)
   1209e:	0007d783          	lhu	a5,0(a5)
   120a2:	bfd1                	j	12076 <pop_arg+0x36>
   120a4:	00878713          	addi	a4,a5,8
   120a8:	e218                	sd	a4,0(a2)
   120aa:	00078783          	lb	a5,0(a5)
   120ae:	b7e1                	j	12076 <pop_arg+0x36>
   120b0:	00878713          	addi	a4,a5,8
   120b4:	e218                	sd	a4,0(a2)
   120b6:	0007c783          	lbu	a5,0(a5)
   120ba:	bf75                	j	12076 <pop_arg+0x36>
   120bc:	00878713          	addi	a4,a5,8
   120c0:	e218                	sd	a4,0(a2)
   120c2:	639c                	ld	a5,0(a5)
   120c4:	bf4d                	j	12076 <pop_arg+0x36>
   120c6:	2388                	fld	fa0,0(a5)
   120c8:	00878713          	addi	a4,a5,8
   120cc:	e218                	sd	a4,0(a2)
   120ce:	3ae040ef          	jal	ra,1647c <__extenddftf2>
   120d2:	e008                	sd	a0,0(s0)
   120d4:	e40c                	sd	a1,8(s0)
   120d6:	b74d                	j	12078 <pop_arg+0x38>
   120d8:	07bd                	addi	a5,a5,15
   120da:	9bc1                	andi	a5,a5,-16
   120dc:	01078713          	addi	a4,a5,16
   120e0:	e218                	sd	a4,0(a2)
   120e2:	6398                	ld	a4,0(a5)
   120e4:	679c                	ld	a5,8(a5)
   120e6:	e118                	sd	a4,0(a0)
   120e8:	e51c                	sd	a5,8(a0)
   120ea:	b779                	j	12078 <pop_arg+0x38>
   120ec:	8082                	ret

00000000000120ee <fmt_u>:
   120ee:	87aa                	mv	a5,a0
   120f0:	46a9                	li	a3,10
   120f2:	852e                	mv	a0,a1
   120f4:	e391                	bnez	a5,120f8 <fmt_u+0xa>
   120f6:	8082                	ret
   120f8:	02d7f733          	remu	a4,a5,a3
   120fc:	157d                	addi	a0,a0,-1
   120fe:	0307071b          	addiw	a4,a4,48
   12102:	02d7d7b3          	divu	a5,a5,a3
   12106:	00e50023          	sb	a4,0(a0)
   1210a:	b7ed                	j	120f4 <fmt_u+0x6>

000000000001210c <getint>:
   1210c:	0cccd637          	lui	a2,0xcccd
   12110:	800005b7          	lui	a1,0x80000
   12114:	86aa                	mv	a3,a0
   12116:	4325                	li	t1,9
   12118:	4501                	li	a0,0
   1211a:	ccc60613          	addi	a2,a2,-820 # ccccccc <__BSS_END__+0xccb2fb4>
   1211e:	5e59                	li	t3,-10
   12120:	fff5c593          	not	a1,a1
   12124:	6298                	ld	a4,0(a3)
   12126:	00074783          	lbu	a5,0(a4)
   1212a:	fd07881b          	addiw	a6,a5,-48
   1212e:	87c2                	mv	a5,a6
   12130:	01037363          	bgeu	t1,a6,12136 <getint+0x2a>
   12134:	8082                	ret
   12136:	00a66e63          	bltu	a2,a0,12152 <getint+0x46>
   1213a:	02ae08bb          	mulw	a7,t3,a0
   1213e:	557d                	li	a0,-1
   12140:	00b88ebb          	addw	t4,a7,a1
   12144:	010ec463          	blt	t4,a6,1214c <getint+0x40>
   12148:	4117853b          	subw	a0,a5,a7
   1214c:	0705                	addi	a4,a4,1
   1214e:	e298                	sd	a4,0(a3)
   12150:	bfd1                	j	12124 <getint+0x18>
   12152:	557d                	li	a0,-1
   12154:	bfe5                	j	1214c <getint+0x40>

0000000000012156 <out>:
   12156:	87aa                	mv	a5,a0
   12158:	4398                	lw	a4,0(a5)
   1215a:	852e                	mv	a0,a1
   1215c:	85b2                	mv	a1,a2
   1215e:	02077713          	andi	a4,a4,32
   12162:	e319                	bnez	a4,12168 <out+0x12>
   12164:	863e                	mv	a2,a5
   12166:	bb45                	j	11f16 <__fwritex>
   12168:	8082                	ret

000000000001216a <pad>:
   1216a:	67c9                	lui	a5,0x12
   1216c:	8f7d                	and	a4,a4,a5
   1216e:	eb35                	bnez	a4,121e2 <pad+0x78>
   12170:	06c6d963          	bge	a3,a2,121e2 <pad+0x78>
   12174:	7169                	addi	sp,sp,-304
   12176:	f222                	sd	s0,288(sp)
   12178:	ee26                	sd	s1,280(sp)
   1217a:	ea4a                	sd	s2,272(sp)
   1217c:	40d604bb          	subw	s1,a2,a3
   12180:	f606                	sd	ra,296(sp)
   12182:	e64e                	sd	s3,264(sp)
   12184:	e252                	sd	s4,256(sp)
   12186:	10000793          	li	a5,256
   1218a:	892a                	mv	s2,a0
   1218c:	8426                	mv	s0,s1
   1218e:	0004861b          	sext.w	a2,s1
   12192:	0097d463          	bge	a5,s1,1219a <pad+0x30>
   12196:	10000613          	li	a2,256
   1219a:	898a                	mv	s3,sp
   1219c:	854e                	mv	a0,s3
   1219e:	029010ef          	jal	ra,139c6 <memset>
   121a2:	0ff00a13          	li	s4,255
   121a6:	029a4563          	blt	s4,s1,121d0 <pad+0x66>
   121aa:	0084561b          	srliw	a2,s0,0x8
   121ae:	f0000793          	li	a5,-256
   121b2:	02f6063b          	mulw	a2,a2,a5
   121b6:	85ce                	mv	a1,s3
   121b8:	854a                	mv	a0,s2
   121ba:	9e21                	addw	a2,a2,s0
   121bc:	f9bff0ef          	jal	ra,12156 <out>
   121c0:	70b2                	ld	ra,296(sp)
   121c2:	7412                	ld	s0,288(sp)
   121c4:	64f2                	ld	s1,280(sp)
   121c6:	6952                	ld	s2,272(sp)
   121c8:	69b2                	ld	s3,264(sp)
   121ca:	6a12                	ld	s4,256(sp)
   121cc:	6155                	addi	sp,sp,304
   121ce:	8082                	ret
   121d0:	10000613          	li	a2,256
   121d4:	85ce                	mv	a1,s3
   121d6:	854a                	mv	a0,s2
   121d8:	f7fff0ef          	jal	ra,12156 <out>
   121dc:	f004849b          	addiw	s1,s1,-256
   121e0:	b7d9                	j	121a6 <pad+0x3c>
   121e2:	8082                	ret

00000000000121e4 <fmt_fp>:
   121e4:	7119                	addi	sp,sp,-128
   121e6:	72f9                	lui	t0,0xffffe
   121e8:	f8a2                	sd	s0,112(sp)
   121ea:	2c028293          	addi	t0,t0,704 # ffffffffffffe2c0 <__BSS_END__+0xfffffffffffe45a8>
   121ee:	843a                	mv	s0,a4
   121f0:	6709                	lui	a4,0x2
   121f2:	f4a6                	sd	s1,104(sp)
   121f4:	f0ca                	sd	s2,96(sp)
   121f6:	ecce                	sd	s3,88(sp)
   121f8:	e0da                	sd	s6,64(sp)
   121fa:	f862                	sd	s8,48(sp)
   121fc:	f466                	sd	s9,40(sp)
   121fe:	fc86                	sd	ra,120(sp)
   12200:	e8d2                	sd	s4,80(sp)
   12202:	e4d6                	sd	s5,72(sp)
   12204:	fc5e                	sd	s7,56(sp)
   12206:	f06a                	sd	s10,32(sp)
   12208:	ec6e                	sd	s11,24(sp)
   1220a:	89be                	mv	s3,a5
   1220c:	9116                	add	sp,sp,t0
   1220e:	77f9                	lui	a5,0xffffe
   12210:	d1070713          	addi	a4,a4,-752 # 1d10 <exit-0xe410>
   12214:	973e                	add	a4,a4,a5
   12216:	009c                	addi	a5,sp,64
   12218:	84aa                	mv	s1,a0
   1221a:	8cae                	mv	s9,a1
   1221c:	97ba                	add	a5,a5,a4
   1221e:	852e                	mv	a0,a1
   12220:	85b2                	mv	a1,a2
   12222:	8c32                	mv	s8,a2
   12224:	8936                	mv	s2,a3
   12226:	8b42                	mv	s6,a6
   12228:	2e07ae23          	sw	zero,764(a5) # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe45e4>
   1222c:	6cd010ef          	jal	ra,140f8 <__signbitl>
   12230:	c961                	beqz	a0,12300 <fmt_fp+0x11c>
   12232:	57fd                	li	a5,-1
   12234:	17fe                	slli	a5,a5,0x3f
   12236:	00fc4c33          	xor	s8,s8,a5
   1223a:	4a05                	li	s4,1
   1223c:	00004a97          	auipc	s5,0x4
   12240:	57ca8a93          	addi	s5,s5,1404 # 167b8 <small_cnt_tab+0x68>
   12244:	8566                	mv	a0,s9
   12246:	85e2                	mv	a1,s8
   12248:	687010ef          	jal	ra,140ce <__fpclassifyl>
   1224c:	4785                	li	a5,1
   1224e:	0ea7c363          	blt	a5,a0,12334 <fmt_fp+0x150>
   12252:	020b7b13          	andi	s6,s6,32
   12256:	00004b97          	auipc	s7,0x4
   1225a:	57ab8b93          	addi	s7,s7,1402 # 167d0 <small_cnt_tab+0x80>
   1225e:	000b1663          	bnez	s6,1226a <fmt_fp+0x86>
   12262:	00004b97          	auipc	s7,0x4
   12266:	576b8b93          	addi	s7,s7,1398 # 167d8 <small_cnt_tab+0x88>
   1226a:	8666                	mv	a2,s9
   1226c:	86e2                	mv	a3,s8
   1226e:	8566                	mv	a0,s9
   12270:	85e2                	mv	a1,s8
   12272:	687020ef          	jal	ra,150f8 <__eqtf2>
   12276:	c919                	beqz	a0,1228c <fmt_fp+0xa8>
   12278:	00004b97          	auipc	s7,0x4
   1227c:	570b8b93          	addi	s7,s7,1392 # 167e8 <small_cnt_tab+0x98>
   12280:	000b1663          	bnez	s6,1228c <fmt_fp+0xa8>
   12284:	00004b97          	auipc	s7,0x4
   12288:	55cb8b93          	addi	s7,s7,1372 # 167e0 <small_cnt_tab+0x90>
   1228c:	7741                	lui	a4,0xffff0
   1228e:	003a0b1b          	addiw	s6,s4,3
   12292:	177d                	addi	a4,a4,-1
   12294:	00e9f733          	and	a4,s3,a4
   12298:	86da                	mv	a3,s6
   1229a:	864a                	mv	a2,s2
   1229c:	02000593          	li	a1,32
   122a0:	8526                	mv	a0,s1
   122a2:	ec9ff0ef          	jal	ra,1216a <pad>
   122a6:	8652                	mv	a2,s4
   122a8:	85d6                	mv	a1,s5
   122aa:	8526                	mv	a0,s1
   122ac:	eabff0ef          	jal	ra,12156 <out>
   122b0:	460d                	li	a2,3
   122b2:	85de                	mv	a1,s7
   122b4:	8526                	mv	a0,s1
   122b6:	ea1ff0ef          	jal	ra,12156 <out>
   122ba:	6709                	lui	a4,0x2
   122bc:	00e9c733          	xor	a4,s3,a4
   122c0:	86da                	mv	a3,s6
   122c2:	864a                	mv	a2,s2
   122c4:	02000593          	li	a1,32
   122c8:	8526                	mv	a0,s1
   122ca:	845a                	mv	s0,s6
   122cc:	e9fff0ef          	jal	ra,1216a <pad>
   122d0:	012b5363          	bge	s6,s2,122d6 <fmt_fp+0xf2>
   122d4:	844a                	mv	s0,s2
   122d6:	0004051b          	sext.w	a0,s0
   122da:	6289                	lui	t0,0x2
   122dc:	d4028293          	addi	t0,t0,-704 # 1d40 <exit-0xe3e0>
   122e0:	9116                	add	sp,sp,t0
   122e2:	70e6                	ld	ra,120(sp)
   122e4:	7446                	ld	s0,112(sp)
   122e6:	74a6                	ld	s1,104(sp)
   122e8:	7906                	ld	s2,96(sp)
   122ea:	69e6                	ld	s3,88(sp)
   122ec:	6a46                	ld	s4,80(sp)
   122ee:	6aa6                	ld	s5,72(sp)
   122f0:	6b06                	ld	s6,64(sp)
   122f2:	7be2                	ld	s7,56(sp)
   122f4:	7c42                	ld	s8,48(sp)
   122f6:	7ca2                	ld	s9,40(sp)
   122f8:	7d02                	ld	s10,32(sp)
   122fa:	6de2                	ld	s11,24(sp)
   122fc:	6109                	addi	sp,sp,128
   122fe:	8082                	ret
   12300:	00b9d713          	srli	a4,s3,0xb
   12304:	8b05                	andi	a4,a4,1
   12306:	0009879b          	sext.w	a5,s3
   1230a:	eb09                	bnez	a4,1231c <fmt_fp+0x138>
   1230c:	8b85                	andi	a5,a5,1
   1230e:	ef89                	bnez	a5,12328 <fmt_fp+0x144>
   12310:	8a2a                	mv	s4,a0
   12312:	00004a97          	auipc	s5,0x4
   12316:	4a7a8a93          	addi	s5,s5,1191 # 167b9 <small_cnt_tab+0x69>
   1231a:	b72d                	j	12244 <fmt_fp+0x60>
   1231c:	4a05                	li	s4,1
   1231e:	00004a97          	auipc	s5,0x4
   12322:	49da8a93          	addi	s5,s5,1181 # 167bb <small_cnt_tab+0x6b>
   12326:	bf39                	j	12244 <fmt_fp+0x60>
   12328:	4a05                	li	s4,1
   1232a:	00004a97          	auipc	s5,0x4
   1232e:	494a8a93          	addi	s5,s5,1172 # 167be <small_cnt_tab+0x6e>
   12332:	bf09                	j	12244 <fmt_fp+0x60>
   12334:	7d79                	lui	s10,0xffffe
   12336:	6b89                	lui	s7,0x2
   12338:	2fcd0613          	addi	a2,s10,764 # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe45e4>
   1233c:	d10b8793          	addi	a5,s7,-752 # 1d10 <exit-0xe410>
   12340:	97b2                	add	a5,a5,a2
   12342:	0098                	addi	a4,sp,64
   12344:	00e78633          	add	a2,a5,a4
   12348:	8566                	mv	a0,s9
   1234a:	85e2                	mv	a1,s8
   1234c:	5b3010ef          	jal	ra,140fe <frexpl>
   12350:	862a                	mv	a2,a0
   12352:	86ae                	mv	a3,a1
   12354:	388020ef          	jal	ra,146dc <__addtf3>
   12358:	4601                	li	a2,0
   1235a:	4681                	li	a3,0
   1235c:	8caa                	mv	s9,a0
   1235e:	8c2e                	mv	s8,a1
   12360:	e82a                	sd	a0,16(sp)
   12362:	e02e                	sd	a1,0(sp)
   12364:	595020ef          	jal	ra,150f8 <__eqtf2>
   12368:	87e2                	mv	a5,s8
   1236a:	8766                	mv	a4,s9
   1236c:	cd01                	beqz	a0,12384 <fmt_fp+0x1a0>
   1236e:	d10b8693          	addi	a3,s7,-752
   12372:	96ea                	add	a3,a3,s10
   12374:	0090                	addi	a2,sp,64
   12376:	00c68d33          	add	s10,a3,a2
   1237a:	2fcd2683          	lw	a3,764(s10)
   1237e:	36fd                	addiw	a3,a3,-1
   12380:	2edd2e23          	sw	a3,764(s10)
   12384:	020b6693          	ori	a3,s6,32
   12388:	e036                	sd	a3,0(sp)
   1238a:	020b6613          	ori	a2,s6,32
   1238e:	06100693          	li	a3,97
   12392:	2cd61263          	bne	a2,a3,12656 <fmt_fp+0x472>
   12396:	020b7693          	andi	a3,s6,32
   1239a:	e836                	sd	a3,16(sp)
   1239c:	c291                	beqz	a3,123a0 <fmt_fp+0x1bc>
   1239e:	0aa5                	addi	s5,s5,9
   123a0:	0004069b          	sext.w	a3,s0
   123a4:	002a0d1b          	addiw	s10,s4,2
   123a8:	e436                	sd	a3,8(sp)
   123aa:	46e9                	li	a3,26
   123ac:	8a6a                	mv	s4,s10
   123ae:	00004d97          	auipc	s11,0x4
   123b2:	562d8d93          	addi	s11,s11,1378 # 16910 <small_cnt_tab+0x1c0>
   123b6:	0486e463          	bltu	a3,s0,123fe <fmt_fp+0x21a>
   123ba:	000dbc83          	ld	s9,0(s11)
   123be:	008dbc03          	ld	s8,8(s11)
   123c2:	4bed                	li	s7,27
   123c4:	408b8bbb          	subw	s7,s7,s0
   123c8:	587d                	li	a6,-1
   123ca:	3bfd                	addiw	s7,s7,-1
   123cc:	190b9563          	bne	s7,a6,12556 <fmt_fp+0x372>
   123d0:	000ac603          	lbu	a2,0(s5)
   123d4:	02d00693          	li	a3,45
   123d8:	18d61e63          	bne	a2,a3,12574 <fmt_fp+0x390>
   123dc:	1bfe                	slli	s7,s7,0x3f
   123de:	8666                	mv	a2,s9
   123e0:	86e2                	mv	a3,s8
   123e2:	853a                	mv	a0,a4
   123e4:	0177c5b3          	xor	a1,a5,s7
   123e8:	4d0030ef          	jal	ra,158b8 <__subtf3>
   123ec:	862a                	mv	a2,a0
   123ee:	86ae                	mv	a3,a1
   123f0:	8566                	mv	a0,s9
   123f2:	85e2                	mv	a1,s8
   123f4:	2e8020ef          	jal	ra,146dc <__addtf3>
   123f8:	8caa                	mv	s9,a0
   123fa:	0175cc33          	xor	s8,a1,s7
   123fe:	7bf9                	lui	s7,0xffffe
   12400:	6689                	lui	a3,0x2
   12402:	300b8793          	addi	a5,s7,768 # ffffffffffffe300 <__BSS_END__+0xfffffffffffe45e8>
   12406:	d1068713          	addi	a4,a3,-752 # 1d10 <exit-0xe410>
   1240a:	973e                	add	a4,a4,a5
   1240c:	009c                	addi	a5,sp,64
   1240e:	97ba                	add	a5,a5,a4
   12410:	00c78593          	addi	a1,a5,12
   12414:	ec3e                	sd	a5,24(sp)
   12416:	d1068793          	addi	a5,a3,-752
   1241a:	97de                	add	a5,a5,s7
   1241c:	0098                	addi	a4,sp,64
   1241e:	00e78bb3          	add	s7,a5,a4
   12422:	2fcba703          	lw	a4,764(s7)
   12426:	e02e                	sd	a1,0(sp)
   12428:	41f7551b          	sraiw	a0,a4,0x1f
   1242c:	8f29                	xor	a4,a4,a0
   1242e:	40a7053b          	subw	a0,a4,a0
   12432:	cbdff0ef          	jal	ra,120ee <fmt_u>
   12436:	6582                	ld	a1,0(sp)
   12438:	67e2                	ld	a5,24(sp)
   1243a:	00b51863          	bne	a0,a1,1244a <fmt_fp+0x266>
   1243e:	03000713          	li	a4,48
   12442:	30eb85a3          	sb	a4,779(s7)
   12446:	00b78513          	addi	a0,a5,11
   1244a:	6709                	lui	a4,0x2
   1244c:	77f9                	lui	a5,0xffffe
   1244e:	d1070713          	addi	a4,a4,-752 # 1d10 <exit-0xe410>
   12452:	973e                	add	a4,a4,a5
   12454:	009c                	addi	a5,sp,64
   12456:	97ba                	add	a5,a5,a4
   12458:	2fc7a703          	lw	a4,764(a5) # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe45e4>
   1245c:	02d00793          	li	a5,45
   12460:	00074463          	bltz	a4,12468 <fmt_fp+0x284>
   12464:	02b00793          	li	a5,43
   12468:	fef50fa3          	sb	a5,-1(a0)
   1246c:	ffe50793          	addi	a5,a0,-2
   12470:	e03e                	sd	a5,0(sp)
   12472:	6709                	lui	a4,0x2
   12474:	77f9                	lui	a5,0xffffe
   12476:	31078793          	addi	a5,a5,784 # ffffffffffffe310 <__BSS_END__+0xfffffffffffe45f8>
   1247a:	d1070713          	addi	a4,a4,-752 # 1d10 <exit-0xe410>
   1247e:	973e                	add	a4,a4,a5
   12480:	009c                	addi	a5,sp,64
   12482:	00f70bb3          	add	s7,a4,a5
   12486:	000db783          	ld	a5,0(s11)
   1248a:	2b3d                	addiw	s6,s6,15
   1248c:	ff650f23          	sb	s6,-2(a0)
   12490:	f03e                	sd	a5,32(sp)
   12492:	008db783          	ld	a5,8(s11)
   12496:	ec5e                	sd	s7,24(sp)
   12498:	0089fd93          	andi	s11,s3,8
   1249c:	f43e                	sd	a5,40(sp)
   1249e:	85e2                	mv	a1,s8
   124a0:	8566                	mv	a0,s9
   124a2:	615030ef          	jal	ra,162b6 <__fixtfsi>
   124a6:	2501                	sext.w	a0,a0
   124a8:	00004797          	auipc	a5,0x4
   124ac:	6b878793          	addi	a5,a5,1720 # 16b60 <xdigits>
   124b0:	00a78733          	add	a4,a5,a0
   124b4:	00074703          	lbu	a4,0(a4)
   124b8:	67c2                	ld	a5,16(sp)
   124ba:	001b8b13          	addi	s6,s7,1
   124be:	8f5d                	or	a4,a4,a5
   124c0:	00eb8023          	sb	a4,0(s7)
   124c4:	709030ef          	jal	ra,163cc <__floatsitf>
   124c8:	862a                	mv	a2,a0
   124ca:	86ae                	mv	a3,a1
   124cc:	8566                	mv	a0,s9
   124ce:	85e2                	mv	a1,s8
   124d0:	3e8030ef          	jal	ra,158b8 <__subtf3>
   124d4:	76a2                	ld	a3,40(sp)
   124d6:	7602                	ld	a2,32(sp)
   124d8:	4af020ef          	jal	ra,15186 <__multf3>
   124dc:	67e2                	ld	a5,24(sp)
   124de:	882a                	mv	a6,a0
   124e0:	872e                	mv	a4,a1
   124e2:	40fb06b3          	sub	a3,s6,a5
   124e6:	4785                	li	a5,1
   124e8:	8caa                	mv	s9,a0
   124ea:	8c2e                	mv	s8,a1
   124ec:	02f69563          	bne	a3,a5,12516 <fmt_fp+0x332>
   124f0:	4601                	li	a2,0
   124f2:	4681                	li	a3,0
   124f4:	fc2e                	sd	a1,56(sp)
   124f6:	f82a                	sd	a0,48(sp)
   124f8:	401020ef          	jal	ra,150f8 <__eqtf2>
   124fc:	8866                	mv	a6,s9
   124fe:	8762                	mv	a4,s8
   12500:	e509                	bnez	a0,1250a <fmt_fp+0x326>
   12502:	00804463          	bgtz	s0,1250a <fmt_fp+0x326>
   12506:	000d8f63          	beqz	s11,12524 <fmt_fp+0x340>
   1250a:	02e00793          	li	a5,46
   1250e:	002b8b13          	addi	s6,s7,2
   12512:	00fb80a3          	sb	a5,1(s7)
   12516:	4601                	li	a2,0
   12518:	4681                	li	a3,0
   1251a:	8542                	mv	a0,a6
   1251c:	85ba                	mv	a1,a4
   1251e:	3db020ef          	jal	ra,150f8 <__eqtf2>
   12522:	e535                	bnez	a0,1258e <fmt_fp+0x3aa>
   12524:	6789                	lui	a5,0x2
   12526:	7779                	lui	a4,0xffffe
   12528:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   1252c:	97ba                	add	a5,a5,a4
   1252e:	0094                	addi	a3,sp,64
   12530:	00d78c33          	add	s8,a5,a3
   12534:	6782                	ld	a5,0(sp)
   12536:	30cc0c13          	addi	s8,s8,780
   1253a:	40fc0c33          	sub	s8,s8,a5
   1253e:	800007b7          	lui	a5,0x80000
   12542:	ffd7c793          	xori	a5,a5,-3
   12546:	418787b3          	sub	a5,a5,s8
   1254a:	41a787b3          	sub	a5,a5,s10
   1254e:	0487d263          	bge	a5,s0,12592 <fmt_fp+0x3ae>
   12552:	557d                	li	a0,-1
   12554:	b359                	j	122da <fmt_fp+0xf6>
   12556:	000db603          	ld	a2,0(s11)
   1255a:	008db683          	ld	a3,8(s11)
   1255e:	8566                	mv	a0,s9
   12560:	85e2                	mv	a1,s8
   12562:	ec3e                	sd	a5,24(sp)
   12564:	e03a                	sd	a4,0(sp)
   12566:	421020ef          	jal	ra,15186 <__multf3>
   1256a:	67e2                	ld	a5,24(sp)
   1256c:	6702                	ld	a4,0(sp)
   1256e:	8caa                	mv	s9,a0
   12570:	8c2e                	mv	s8,a1
   12572:	bd99                	j	123c8 <fmt_fp+0x1e4>
   12574:	863a                	mv	a2,a4
   12576:	86be                	mv	a3,a5
   12578:	8566                	mv	a0,s9
   1257a:	85e2                	mv	a1,s8
   1257c:	160020ef          	jal	ra,146dc <__addtf3>
   12580:	8666                	mv	a2,s9
   12582:	86e2                	mv	a3,s8
   12584:	334030ef          	jal	ra,158b8 <__subtf3>
   12588:	8caa                	mv	s9,a0
   1258a:	8c2e                	mv	s8,a1
   1258c:	bd8d                	j	123fe <fmt_fp+0x21a>
   1258e:	8bda                	mv	s7,s6
   12590:	b739                	j	1249e <fmt_fp+0x2ba>
   12592:	6789                	lui	a5,0x2
   12594:	31070713          	addi	a4,a4,784 # ffffffffffffe310 <__BSS_END__+0xfffffffffffe45f8>
   12598:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   1259c:	97ba                	add	a5,a5,a4
   1259e:	0098                	addi	a4,sp,64
   125a0:	973e                	add	a4,a4,a5
   125a2:	40eb0b33          	sub	s6,s6,a4
   125a6:	000c079b          	sext.w	a5,s8
   125aa:	016c0dbb          	addw	s11,s8,s6
   125ae:	c04d                	beqz	s0,12650 <fmt_fp+0x46c>
   125b0:	fffb0713          	addi	a4,s6,-1
   125b4:	08e44e63          	blt	s0,a4,12650 <fmt_fp+0x46c>
   125b8:	6722                	ld	a4,8(sp)
   125ba:	0027041b          	addiw	s0,a4,2
   125be:	9c3d                	addw	s0,s0,a5
   125c0:	01440cbb          	addw	s9,s0,s4
   125c4:	874e                	mv	a4,s3
   125c6:	86e6                	mv	a3,s9
   125c8:	864a                	mv	a2,s2
   125ca:	02000593          	li	a1,32
   125ce:	8526                	mv	a0,s1
   125d0:	b9bff0ef          	jal	ra,1216a <pad>
   125d4:	85d6                	mv	a1,s5
   125d6:	866a                	mv	a2,s10
   125d8:	8526                	mv	a0,s1
   125da:	b7dff0ef          	jal	ra,12156 <out>
   125de:	6741                	lui	a4,0x10
   125e0:	86e6                	mv	a3,s9
   125e2:	00e9c733          	xor	a4,s3,a4
   125e6:	864a                	mv	a2,s2
   125e8:	03000593          	li	a1,48
   125ec:	8526                	mv	a0,s1
   125ee:	b7dff0ef          	jal	ra,1216a <pad>
   125f2:	75f9                	lui	a1,0xffffe
   125f4:	6789                	lui	a5,0x2
   125f6:	31058593          	addi	a1,a1,784 # ffffffffffffe310 <__BSS_END__+0xfffffffffffe45f8>
   125fa:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   125fe:	97ae                	add	a5,a5,a1
   12600:	0098                	addi	a4,sp,64
   12602:	00e785b3          	add	a1,a5,a4
   12606:	865a                	mv	a2,s6
   12608:	8526                	mv	a0,s1
   1260a:	b4dff0ef          	jal	ra,12156 <out>
   1260e:	4701                	li	a4,0
   12610:	4681                	li	a3,0
   12612:	41b4063b          	subw	a2,s0,s11
   12616:	03000593          	li	a1,48
   1261a:	8526                	mv	a0,s1
   1261c:	b4fff0ef          	jal	ra,1216a <pad>
   12620:	6582                	ld	a1,0(sp)
   12622:	8662                	mv	a2,s8
   12624:	8526                	mv	a0,s1
   12626:	b31ff0ef          	jal	ra,12156 <out>
   1262a:	00098a9b          	sext.w	s5,s3
   1262e:	6709                	lui	a4,0x2
   12630:	00eac733          	xor	a4,s5,a4
   12634:	86e6                	mv	a3,s9
   12636:	864a                	mv	a2,s2
   12638:	02000593          	li	a1,32
   1263c:	8526                	mv	a0,s1
   1263e:	8a66                	mv	s4,s9
   12640:	b2bff0ef          	jal	ra,1216a <pad>
   12644:	012cd363          	bge	s9,s2,1264a <fmt_fp+0x466>
   12648:	8a4a                	mv	s4,s2
   1264a:	000a051b          	sext.w	a0,s4
   1264e:	b171                	j	122da <fmt_fp+0xf6>
   12650:	000d841b          	sext.w	s0,s11
   12654:	b7b5                	j	125c0 <fmt_fp+0x3dc>
   12656:	00045363          	bgez	s0,1265c <fmt_fp+0x478>
   1265a:	4419                	li	s0,6
   1265c:	4601                	li	a2,0
   1265e:	4681                	li	a3,0
   12660:	853a                	mv	a0,a4
   12662:	85be                	mv	a1,a5
   12664:	ec3a                	sd	a4,24(sp)
   12666:	e83e                	sd	a5,16(sp)
   12668:	291020ef          	jal	ra,150f8 <__eqtf2>
   1266c:	c91d                	beqz	a0,126a2 <fmt_fp+0x4be>
   1266e:	6762                	ld	a4,24(sp)
   12670:	67c2                	ld	a5,16(sp)
   12672:	00004697          	auipc	a3,0x4
   12676:	2fe68693          	addi	a3,a3,766 # 16970 <small_cnt_tab+0x220>
   1267a:	6290                	ld	a2,0(a3)
   1267c:	6694                	ld	a3,8(a3)
   1267e:	853a                	mv	a0,a4
   12680:	85be                	mv	a1,a5
   12682:	305020ef          	jal	ra,15186 <__multf3>
   12686:	6709                	lui	a4,0x2
   12688:	77f9                	lui	a5,0xffffe
   1268a:	d1070713          	addi	a4,a4,-752 # 1d10 <exit-0xe410>
   1268e:	973e                	add	a4,a4,a5
   12690:	009c                	addi	a5,sp,64
   12692:	97ba                	add	a5,a5,a4
   12694:	2fc7a703          	lw	a4,764(a5) # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe45e4>
   12698:	8caa                	mv	s9,a0
   1269a:	8c2e                	mv	s8,a1
   1269c:	3711                	addiw	a4,a4,-28
   1269e:	2ee7ae23          	sw	a4,764(a5)
   126a2:	6689                	lui	a3,0x2
   126a4:	d1068713          	addi	a4,a3,-752 # 1d10 <exit-0xe410>
   126a8:	77f9                	lui	a5,0xffffe
   126aa:	973e                	add	a4,a4,a5
   126ac:	0090                	addi	a2,sp,64
   126ae:	9732                	add	a4,a4,a2
   126b0:	2fc72303          	lw	t1,764(a4)
   126b4:	8736                	mv	a4,a3
   126b6:	b8868693          	addi	a3,a3,-1144
   126ba:	002688b3          	add	a7,a3,sp
   126be:	00035963          	bgez	t1,126d0 <fmt_fp+0x4ec>
   126c2:	33878793          	addi	a5,a5,824 # ffffffffffffe338 <__BSS_END__+0xfffffffffffe4620>
   126c6:	d1070713          	addi	a4,a4,-752
   126ca:	973e                	add	a4,a4,a5
   126cc:	00c708b3          	add	a7,a4,a2
   126d0:	00004717          	auipc	a4,0x4
   126d4:	2b070713          	addi	a4,a4,688 # 16980 <small_cnt_tab+0x230>
   126d8:	00073d83          	ld	s11,0(a4)
   126dc:	00873b83          	ld	s7,8(a4)
   126e0:	8d46                	mv	s10,a7
   126e2:	85e2                	mv	a1,s8
   126e4:	8566                	mv	a0,s9
   126e6:	ec46                	sd	a7,24(sp)
   126e8:	e81a                	sd	t1,16(sp)
   126ea:	46b030ef          	jal	ra,16354 <__fixunstfsi>
   126ee:	00ad2023          	sw	a0,0(s10)
   126f2:	2501                	sext.w	a0,a0
   126f4:	53b030ef          	jal	ra,1642e <__floatunsitf>
   126f8:	862a                	mv	a2,a0
   126fa:	86ae                	mv	a3,a1
   126fc:	8566                	mv	a0,s9
   126fe:	85e2                	mv	a1,s8
   12700:	1b8030ef          	jal	ra,158b8 <__subtf3>
   12704:	866e                	mv	a2,s11
   12706:	86de                	mv	a3,s7
   12708:	27f020ef          	jal	ra,15186 <__multf3>
   1270c:	4601                	li	a2,0
   1270e:	4681                	li	a3,0
   12710:	8caa                	mv	s9,a0
   12712:	8c2e                	mv	s8,a1
   12714:	1e5020ef          	jal	ra,150f8 <__eqtf2>
   12718:	6342                	ld	t1,16(sp)
   1271a:	68e2                	ld	a7,24(sp)
   1271c:	0d11                	addi	s10,s10,4
   1271e:	f171                	bnez	a0,126e2 <fmt_fp+0x4fe>
   12720:	3b9ad537          	lui	a0,0x3b9ad
   12724:	8bc6                	mv	s7,a7
   12726:	4701                	li	a4,0
   12728:	4e75                	li	t3,29
   1272a:	a0050513          	addi	a0,a0,-1536 # 3b9aca00 <__BSS_END__+0x3b992ce8>
   1272e:	14604263          	bgtz	t1,12872 <fmt_fp+0x68e>
   12732:	cb11                	beqz	a4,12746 <fmt_fp+0x562>
   12734:	6789                	lui	a5,0x2
   12736:	7779                	lui	a4,0xffffe
   12738:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   1273c:	97ba                	add	a5,a5,a4
   1273e:	0098                	addi	a4,sp,64
   12740:	973e                	add	a4,a4,a5
   12742:	2e672e23          	sw	t1,764(a4) # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe45e4>
   12746:	46a5                	li	a3,9
   12748:	02d4071b          	addiw	a4,s0,45
   1274c:	02d7573b          	divuw	a4,a4,a3
   12750:	6789                	lui	a5,0x2
   12752:	76f9                	lui	a3,0xffffe
   12754:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   12758:	97b6                	add	a5,a5,a3
   1275a:	0094                	addi	a3,sp,64
   1275c:	96be                	add	a3,a3,a5
   1275e:	3b9ade37          	lui	t3,0x3b9ad
   12762:	2fc6a603          	lw	a2,764(a3) # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe45e4>
   12766:	5f5d                	li	t5,-9
   12768:	4681                	li	a3,0
   1276a:	4f85                	li	t6,1
   1276c:	a00e0e1b          	addiw	t3,t3,-1536
   12770:	06600293          	li	t0,102
   12774:	2705                	addiw	a4,a4,1
   12776:	1702                	slli	a4,a4,0x20
   12778:	9301                	srli	a4,a4,0x20
   1277a:	00271e93          	slli	t4,a4,0x2
   1277e:	14064363          	bltz	a2,128c4 <fmt_fp+0x6e0>
   12782:	ca91                	beqz	a3,12796 <fmt_fp+0x5b2>
   12784:	6789                	lui	a5,0x2
   12786:	7779                	lui	a4,0xffffe
   12788:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   1278c:	97ba                	add	a5,a5,a4
   1278e:	0098                	addi	a4,sp,64
   12790:	973e                	add	a4,a4,a5
   12792:	2ec72e23          	sw	a2,764(a4) # ffffffffffffe2fc <__BSS_END__+0xfffffffffffe45e4>
   12796:	4301                	li	t1,0
   12798:	01abfe63          	bgeu	s7,s10,127b4 <fmt_fp+0x5d0>
   1279c:	41788733          	sub	a4,a7,s7
   127a0:	000ba683          	lw	a3,0(s7)
   127a4:	8709                	srai	a4,a4,0x2
   127a6:	4325                	li	t1,9
   127a8:	02e3033b          	mulw	t1,t1,a4
   127ac:	4629                	li	a2,10
   127ae:	4729                	li	a4,10
   127b0:	16e6fc63          	bgeu	a3,a4,12928 <fmt_fp+0x744>
   127b4:	6782                	ld	a5,0(sp)
   127b6:	06700613          	li	a2,103
   127ba:	4701                	li	a4,0
   127bc:	f9a78693          	addi	a3,a5,-102
   127c0:	00d036b3          	snez	a3,a3
   127c4:	026686bb          	mulw	a3,a3,t1
   127c8:	40d406bb          	subw	a3,s0,a3
   127cc:	00c79463          	bne	a5,a2,127d4 <fmt_fp+0x5f0>
   127d0:	00803733          	snez	a4,s0
   127d4:	40e6863b          	subw	a2,a3,a4
   127d8:	411d0733          	sub	a4,s10,a7
   127dc:	8709                	srai	a4,a4,0x2
   127de:	177d                	addi	a4,a4,-1
   127e0:	45a5                	li	a1,9
   127e2:	02b70733          	mul	a4,a4,a1
   127e6:	1ae65b63          	bge	a2,a4,1299c <fmt_fp+0x7b8>
   127ea:	00024737          	lui	a4,0x24
   127ee:	9f31                	addw	a4,a4,a2
   127f0:	4625                	li	a2,9
   127f2:	02c74c3b          	divw	s8,a4,a2
   127f6:	76c1                	lui	a3,0xffff0
   127f8:	0691                	addi	a3,a3,4
   127fa:	45a9                	li	a1,10
   127fc:	02c7673b          	remw	a4,a4,a2
   12800:	0c0a                	slli	s8,s8,0x2
   12802:	9c36                	add	s8,s8,a3
   12804:	9c46                	add	s8,s8,a7
   12806:	46a9                	li	a3,10
   12808:	4625                	li	a2,9
   1280a:	2705                	addiw	a4,a4,1
   1280c:	12c71263          	bne	a4,a2,12930 <fmt_fp+0x74c>
   12810:	000c2d83          	lw	s11,0(s8)
   12814:	00068e1b          	sext.w	t3,a3
   12818:	02ddf63b          	remuw	a2,s11,a3
   1281c:	8532                	mv	a0,a2
   1281e:	e609                	bnez	a2,12828 <fmt_fp+0x644>
   12820:	004c0713          	addi	a4,s8,4
   12824:	16ed0863          	beq	s10,a4,12994 <fmt_fp+0x7b0>
   12828:	03cdd73b          	divuw	a4,s11,t3
   1282c:	8b05                	andi	a4,a4,1
   1282e:	ef09                	bnez	a4,12848 <fmt_fp+0x664>
   12830:	3b9ad737          	lui	a4,0x3b9ad
   12834:	a0070713          	addi	a4,a4,-1536 # 3b9aca00 <__BSS_END__+0x3b992ce8>
   12838:	10e69063          	bne	a3,a4,12938 <fmt_fp+0x754>
   1283c:	0f8bfe63          	bgeu	s7,s8,12938 <fmt_fp+0x754>
   12840:	ffcc2703          	lw	a4,-4(s8)
   12844:	8b05                	andi	a4,a4,1
   12846:	cb6d                	beqz	a4,12938 <fmt_fp+0x754>
   12848:	00004597          	auipc	a1,0x4
   1284c:	0d858593          	addi	a1,a1,216 # 16920 <small_cnt_tab+0x1d0>
   12850:	8685                	srai	a3,a3,0x1
   12852:	6198                	ld	a4,0(a1)
   12854:	0085bc83          	ld	s9,8(a1)
   12858:	0ed66563          	bltu	a2,a3,12942 <fmt_fp+0x75e>
   1285c:	00c69663          	bne	a3,a2,12868 <fmt_fp+0x684>
   12860:	004c0693          	addi	a3,s8,4
   12864:	2add0f63          	beq	s10,a3,12b22 <fmt_fp+0x93e>
   12868:	00004697          	auipc	a3,0x4
   1286c:	0f868693          	addi	a3,a3,248 # 16960 <small_cnt_tab+0x210>
   12870:	a8e9                	j	1294a <fmt_fp+0x766>
   12872:	0003061b          	sext.w	a2,t1
   12876:	006e5363          	bge	t3,t1,1287c <fmt_fp+0x698>
   1287a:	4675                	li	a2,29
   1287c:	ffcd0593          	addi	a1,s10,-4
   12880:	4681                	li	a3,0
   12882:	0175ff63          	bgeu	a1,s7,128a0 <fmt_fp+0x6bc>
   12886:	c681                	beqz	a3,1288e <fmt_fp+0x6aa>
   12888:	fedbae23          	sw	a3,-4(s7)
   1288c:	1bf1                	addi	s7,s7,-4
   1288e:	01abf563          	bgeu	s7,s10,12898 <fmt_fp+0x6b4>
   12892:	ffcd2703          	lw	a4,-4(s10)
   12896:	c70d                	beqz	a4,128c0 <fmt_fp+0x6dc>
   12898:	40c3033b          	subw	t1,t1,a2
   1289c:	4705                	li	a4,1
   1289e:	bd41                	j	1272e <fmt_fp+0x54a>
   128a0:	0005e703          	lwu	a4,0(a1)
   128a4:	1682                	slli	a3,a3,0x20
   128a6:	9281                	srli	a3,a3,0x20
   128a8:	00c71733          	sll	a4,a4,a2
   128ac:	9736                	add	a4,a4,a3
   128ae:	02a776b3          	remu	a3,a4,a0
   128b2:	15f1                	addi	a1,a1,-4
   128b4:	02a75733          	divu	a4,a4,a0
   128b8:	c1d4                	sw	a3,4(a1)
   128ba:	0007069b          	sext.w	a3,a4
   128be:	b7d1                	j	12882 <fmt_fp+0x69e>
   128c0:	1d71                	addi	s10,s10,-4
   128c2:	b7f1                	j	1288e <fmt_fp+0x6aa>
   128c4:	45a5                	li	a1,9
   128c6:	01e64463          	blt	a2,t5,128ce <fmt_fp+0x6ea>
   128ca:	40c005bb          	negw	a1,a2
   128ce:	00bf93bb          	sllw	t2,t6,a1
   128d2:	33fd                	addiw	t2,t2,-1
   128d4:	40be5c3b          	sraw	s8,t3,a1
   128d8:	86de                	mv	a3,s7
   128da:	4501                	li	a0,0
   128dc:	03a6e963          	bltu	a3,s10,1290e <fmt_fp+0x72a>
   128e0:	000ba683          	lw	a3,0(s7)
   128e4:	e291                	bnez	a3,128e8 <fmt_fp+0x704>
   128e6:	0b91                	addi	s7,s7,4
   128e8:	c501                	beqz	a0,128f0 <fmt_fp+0x70c>
   128ea:	00ad2023          	sw	a0,0(s10)
   128ee:	0d11                	addi	s10,s10,4
   128f0:	6782                	ld	a5,0(sp)
   128f2:	86c6                	mv	a3,a7
   128f4:	00578363          	beq	a5,t0,128fa <fmt_fp+0x716>
   128f8:	86de                	mv	a3,s7
   128fa:	40dd0533          	sub	a0,s10,a3
   128fe:	8509                	srai	a0,a0,0x2
   12900:	00a75463          	bge	a4,a0,12908 <fmt_fp+0x724>
   12904:	01d68d33          	add	s10,a3,t4
   12908:	9e2d                	addw	a2,a2,a1
   1290a:	4685                	li	a3,1
   1290c:	bd8d                	j	1277e <fmt_fp+0x59a>
   1290e:	0006a303          	lw	t1,0(a3)
   12912:	00b35cbb          	srlw	s9,t1,a1
   12916:	00ac853b          	addw	a0,s9,a0
   1291a:	00737333          	and	t1,t1,t2
   1291e:	c288                	sw	a0,0(a3)
   12920:	0383053b          	mulw	a0,t1,s8
   12924:	0691                	addi	a3,a3,4
   12926:	bf5d                	j	128dc <fmt_fp+0x6f8>
   12928:	02e6073b          	mulw	a4,a2,a4
   1292c:	2305                	addiw	t1,t1,1
   1292e:	b549                	j	127b0 <fmt_fp+0x5cc>
   12930:	02d586bb          	mulw	a3,a1,a3
   12934:	2705                	addiw	a4,a4,1
   12936:	bdd9                	j	1280c <fmt_fp+0x628>
   12938:	00004597          	auipc	a1,0x4
   1293c:	ff858593          	addi	a1,a1,-8 # 16930 <small_cnt_tab+0x1e0>
   12940:	bf01                	j	12850 <fmt_fp+0x66c>
   12942:	00004697          	auipc	a3,0x4
   12946:	ffe68693          	addi	a3,a3,-2 # 16940 <small_cnt_tab+0x1f0>
   1294a:	6290                	ld	a2,0(a3)
   1294c:	6694                	ld	a3,8(a3)
   1294e:	000a0d63          	beqz	s4,12968 <fmt_fp+0x784>
   12952:	000ace83          	lbu	t4,0(s5)
   12956:	02d00593          	li	a1,45
   1295a:	00be9763          	bne	t4,a1,12968 <fmt_fp+0x784>
   1295e:	55fd                	li	a1,-1
   12960:	15fe                	slli	a1,a1,0x3f
   12962:	00bcccb3          	xor	s9,s9,a1
   12966:	8ead                	xor	a3,a3,a1
   12968:	40ad8dbb          	subw	s11,s11,a0
   1296c:	85e6                	mv	a1,s9
   1296e:	853a                	mv	a0,a4
   12970:	f446                	sd	a7,40(sp)
   12972:	ec72                	sd	t3,24(sp)
   12974:	f01a                	sd	t1,32(sp)
   12976:	e83a                	sd	a4,16(sp)
   12978:	565010ef          	jal	ra,146dc <__addtf3>
   1297c:	6742                	ld	a4,16(sp)
   1297e:	86e6                	mv	a3,s9
   12980:	863a                	mv	a2,a4
   12982:	776020ef          	jal	ra,150f8 <__eqtf2>
   12986:	6e62                	ld	t3,24(sp)
   12988:	78a2                	ld	a7,40(sp)
   1298a:	1a051163          	bnez	a0,12b2c <fmt_fp+0x948>
   1298e:	7302                	ld	t1,32(sp)
   12990:	01bc2023          	sw	s11,0(s8)
   12994:	0c11                	addi	s8,s8,4
   12996:	01ac7363          	bgeu	s8,s10,1299c <fmt_fp+0x7b8>
   1299a:	8d62                	mv	s10,s8
   1299c:	01abf663          	bgeu	s7,s10,129a8 <fmt_fp+0x7c4>
   129a0:	ffcd2703          	lw	a4,-4(s10)
   129a4:	1c070e63          	beqz	a4,12b80 <fmt_fp+0x99c>
   129a8:	6782                	ld	a5,0(sp)
   129aa:	06700713          	li	a4,103
   129ae:	04e79d63          	bne	a5,a4,12a08 <fmt_fp+0x824>
   129b2:	e011                	bnez	s0,129b6 <fmt_fp+0x7d2>
   129b4:	4405                	li	s0,1
   129b6:	1c835763          	bge	t1,s0,12b84 <fmt_fp+0x9a0>
   129ba:	5771                	li	a4,-4
   129bc:	1ce34463          	blt	t1,a4,12b84 <fmt_fp+0x9a0>
   129c0:	0013071b          	addiw	a4,t1,1
   129c4:	3b7d                	addiw	s6,s6,-1
   129c6:	9c19                	subw	s0,s0,a4
   129c8:	0089f713          	andi	a4,s3,8
   129cc:	ef15                	bnez	a4,12a08 <fmt_fp+0x824>
   129ce:	46a5                	li	a3,9
   129d0:	01abf663          	bgeu	s7,s10,129dc <fmt_fp+0x7f8>
   129d4:	ffcd2603          	lw	a2,-4(s10)
   129d8:	1c061063          	bnez	a2,12b98 <fmt_fp+0x9b4>
   129dc:	411d0733          	sub	a4,s10,a7
   129e0:	8709                	srai	a4,a4,0x2
   129e2:	4625                	li	a2,9
   129e4:	177d                	addi	a4,a4,-1
   129e6:	02c70733          	mul	a4,a4,a2
   129ea:	06600593          	li	a1,102
   129ee:	020b6613          	ori	a2,s6,32
   129f2:	1ab61763          	bne	a2,a1,12ba0 <fmt_fp+0x9bc>
   129f6:	8f15                	sub	a4,a4,a3
   129f8:	00075363          	bgez	a4,129fe <fmt_fp+0x81a>
   129fc:	4701                	li	a4,0
   129fe:	00e45363          	bge	s0,a4,12a04 <fmt_fp+0x820>
   12a02:	8722                	mv	a4,s0
   12a04:	0007041b          	sext.w	s0,a4
   12a08:	80000737          	lui	a4,0x80000
   12a0c:	ffd74713          	xori	a4,a4,-3
   12a10:	b48741e3          	blt	a4,s0,12552 <fmt_fp+0x36e>
   12a14:	0089fc93          	andi	s9,s3,8
   12a18:	01946c33          	or	s8,s0,s9
   12a1c:	0009879b          	sext.w	a5,s3
   12a20:	018036b3          	snez	a3,s8
   12a24:	0014071b          	addiw	a4,s0,1
   12a28:	80000637          	lui	a2,0x80000
   12a2c:	9f35                	addw	a4,a4,a3
   12a2e:	fff64613          	not	a2,a2
   12a32:	e03e                	sd	a5,0(sp)
   12a34:	020b6d93          	ori	s11,s6,32
   12a38:	06600593          	li	a1,102
   12a3c:	9e19                	subw	a2,a2,a4
   12a3e:	16bd9363          	bne	s11,a1,12ba4 <fmt_fp+0x9c0>
   12a42:	b06648e3          	blt	a2,t1,12552 <fmt_fp+0x36e>
   12a46:	00605463          	blez	t1,12a4e <fmt_fp+0x86a>
   12a4a:	0067073b          	addw	a4,a4,t1
   12a4e:	800006b7          	lui	a3,0x80000
   12a52:	1c0a1b63          	bnez	s4,12c28 <fmt_fp+0xa44>
   12a56:	fff6c693          	not	a3,a3
   12a5a:	ec46                	sd	a7,24(sp)
   12a5c:	2681                	sext.w	a3,a3
   12a5e:	aee6cae3          	blt	a3,a4,12552 <fmt_fp+0x36e>
   12a62:	01470b3b          	addw	s6,a4,s4
   12a66:	86da                	mv	a3,s6
   12a68:	874e                	mv	a4,s3
   12a6a:	864a                	mv	a2,s2
   12a6c:	02000593          	li	a1,32
   12a70:	8526                	mv	a0,s1
   12a72:	c85a                	sw	s6,16(sp)
   12a74:	ef6ff0ef          	jal	ra,1216a <pad>
   12a78:	8652                	mv	a2,s4
   12a7a:	85d6                	mv	a1,s5
   12a7c:	8526                	mv	a0,s1
   12a7e:	ed8ff0ef          	jal	ra,12156 <out>
   12a82:	6782                	ld	a5,0(sp)
   12a84:	6741                	lui	a4,0x10
   12a86:	86da                	mv	a3,s6
   12a88:	8f3d                	xor	a4,a4,a5
   12a8a:	864a                	mv	a2,s2
   12a8c:	03000593          	li	a1,48
   12a90:	8526                	mv	a0,s1
   12a92:	ed8ff0ef          	jal	ra,1216a <pad>
   12a96:	06600713          	li	a4,102
   12a9a:	68e2                	ld	a7,24(sp)
   12a9c:	24ed9b63          	bne	s11,a4,12cf2 <fmt_fp+0xb0e>
   12aa0:	89c6                	mv	s3,a7
   12aa2:	011bf363          	bgeu	s7,a7,12aa8 <fmt_fp+0x8c4>
   12aa6:	89de                	mv	s3,s7
   12aa8:	7a79                	lui	s4,0xffffe
   12aaa:	6709                	lui	a4,0x2
   12aac:	310a0b93          	addi	s7,s4,784 # ffffffffffffe310 <__BSS_END__+0xfffffffffffe45f8>
   12ab0:	d1070793          	addi	a5,a4,-752 # 1d10 <exit-0xe410>
   12ab4:	97de                	add	a5,a5,s7
   12ab6:	0094                	addi	a3,sp,64
   12ab8:	00d78bb3          	add	s7,a5,a3
   12abc:	d1070793          	addi	a5,a4,-752
   12ac0:	97d2                	add	a5,a5,s4
   12ac2:	8cce                	mv	s9,s3
   12ac4:	009b8d93          	addi	s11,s7,9
   12ac8:	03000a93          	li	s5,48
   12acc:	00d78a33          	add	s4,a5,a3
   12ad0:	1598ff63          	bgeu	a7,s9,12c2e <fmt_fp+0xa4a>
   12ad4:	00188693          	addi	a3,a7,1
   12ad8:	ffd98713          	addi	a4,s3,-3
   12adc:	4601                	li	a2,0
   12ade:	00e6e763          	bltu	a3,a4,12aec <fmt_fp+0x908>
   12ae2:	0891                	addi	a7,a7,4
   12ae4:	413888b3          	sub	a7,a7,s3
   12ae8:	ffc8f613          	andi	a2,a7,-4
   12aec:	99b2                	add	s3,s3,a2
   12aee:	200c0063          	beqz	s8,12cee <fmt_fp+0xb0a>
   12af2:	4605                	li	a2,1
   12af4:	00004597          	auipc	a1,0x4
   12af8:	cfc58593          	addi	a1,a1,-772 # 167f0 <small_cnt_tab+0xa0>
   12afc:	8526                	mv	a0,s1
   12afe:	e58ff0ef          	jal	ra,12156 <out>
   12b02:	7a79                	lui	s4,0xffffe
   12b04:	6789                	lui	a5,0x2
   12b06:	310a0a13          	addi	s4,s4,784 # ffffffffffffe310 <__BSS_END__+0xfffffffffffe45f8>
   12b0a:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   12b0e:	97d2                	add	a5,a5,s4
   12b10:	0098                	addi	a4,sp,64
   12b12:	00e78a33          	add	s4,a5,a4
   12b16:	009a0a93          	addi	s5,s4,9
   12b1a:	03000b93          	li	s7,48
   12b1e:	4ca5                	li	s9,9
   12b20:	a269                	j	12caa <fmt_fp+0xac6>
   12b22:	00004697          	auipc	a3,0x4
   12b26:	e2e68693          	addi	a3,a3,-466 # 16950 <small_cnt_tab+0x200>
   12b2a:	b505                	j	1294a <fmt_fp+0x766>
   12b2c:	01be0e3b          	addw	t3,t3,s11
   12b30:	3b9ad737          	lui	a4,0x3b9ad
   12b34:	01cc2023          	sw	t3,0(s8)
   12b38:	9ff70713          	addi	a4,a4,-1537 # 3b9ac9ff <__BSS_END__+0x3b992ce7>
   12b3c:	000c2683          	lw	a3,0(s8)
   12b40:	02d76263          	bltu	a4,a3,12b64 <fmt_fp+0x980>
   12b44:	41788733          	sub	a4,a7,s7
   12b48:	000ba683          	lw	a3,0(s7)
   12b4c:	8709                	srai	a4,a4,0x2
   12b4e:	4325                	li	t1,9
   12b50:	02e3033b          	mulw	t1,t1,a4
   12b54:	4629                	li	a2,10
   12b56:	4729                	li	a4,10
   12b58:	e2e6eee3          	bltu	a3,a4,12994 <fmt_fp+0x7b0>
   12b5c:	2305                	addiw	t1,t1,1
   12b5e:	02e6073b          	mulw	a4,a2,a4
   12b62:	bfdd                	j	12b58 <fmt_fp+0x974>
   12b64:	1c71                	addi	s8,s8,-4
   12b66:	000c2223          	sw	zero,4(s8)
   12b6a:	017c7563          	bgeu	s8,s7,12b74 <fmt_fp+0x990>
   12b6e:	fe0bae23          	sw	zero,-4(s7)
   12b72:	1bf1                	addi	s7,s7,-4
   12b74:	000c2683          	lw	a3,0(s8)
   12b78:	2685                	addiw	a3,a3,1
   12b7a:	00dc2023          	sw	a3,0(s8)
   12b7e:	bf7d                	j	12b3c <fmt_fp+0x958>
   12b80:	1d71                	addi	s10,s10,-4
   12b82:	bd29                	j	1299c <fmt_fp+0x7b8>
   12b84:	3b79                	addiw	s6,s6,-2
   12b86:	347d                	addiw	s0,s0,-1
   12b88:	b581                	j	129c8 <fmt_fp+0x7e4>
   12b8a:	02e5073b          	mulw	a4,a0,a4
   12b8e:	2685                	addiw	a3,a3,1
   12b90:	02e675bb          	remuw	a1,a2,a4
   12b94:	d9fd                	beqz	a1,12b8a <fmt_fp+0x9a6>
   12b96:	b599                	j	129dc <fmt_fp+0x7f8>
   12b98:	4681                	li	a3,0
   12b9a:	4729                	li	a4,10
   12b9c:	4529                	li	a0,10
   12b9e:	bfcd                	j	12b90 <fmt_fp+0x9ac>
   12ba0:	971a                	add	a4,a4,t1
   12ba2:	bd91                	j	129f6 <fmt_fp+0x812>
   12ba4:	d43a                	sw	a4,40(sp)
   12ba6:	6709                	lui	a4,0x2
   12ba8:	77f9                	lui	a5,0xffffe
   12baa:	d1070713          	addi	a4,a4,-752 # 1d10 <exit-0xe410>
   12bae:	973e                	add	a4,a4,a5
   12bb0:	009c                	addi	a5,sp,64
   12bb2:	97ba                	add	a5,a5,a4
   12bb4:	41f3571b          	sraiw	a4,t1,0x1f
   12bb8:	30c78793          	addi	a5,a5,780 # ffffffffffffe30c <__BSS_END__+0xfffffffffffe45f4>
   12bbc:	00e34533          	xor	a0,t1,a4
   12bc0:	85be                	mv	a1,a5
   12bc2:	9d19                	subw	a0,a0,a4
   12bc4:	f032                	sd	a2,32(sp)
   12bc6:	ec46                	sd	a7,24(sp)
   12bc8:	e81a                	sd	t1,16(sp)
   12bca:	e43e                	sd	a5,8(sp)
   12bcc:	d22ff0ef          	jal	ra,120ee <fmt_u>
   12bd0:	67a2                	ld	a5,8(sp)
   12bd2:	6342                	ld	t1,16(sp)
   12bd4:	68e2                	ld	a7,24(sp)
   12bd6:	7602                	ld	a2,32(sp)
   12bd8:	56a2                	lw	a3,40(sp)
   12bda:	4705                	li	a4,1
   12bdc:	03000e13          	li	t3,48
   12be0:	40a785b3          	sub	a1,a5,a0
   12be4:	02b75e63          	bge	a4,a1,12c20 <fmt_fp+0xa3c>
   12be8:	02d00713          	li	a4,45
   12bec:	00034463          	bltz	t1,12bf4 <fmt_fp+0xa10>
   12bf0:	02b00713          	li	a4,43
   12bf4:	ffe50793          	addi	a5,a0,-2
   12bf8:	e43e                	sd	a5,8(sp)
   12bfa:	6789                	lui	a5,0x2
   12bfc:	fee50fa3          	sb	a4,-1(a0)
   12c00:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   12c04:	7779                	lui	a4,0xffffe
   12c06:	97ba                	add	a5,a5,a4
   12c08:	0098                	addi	a4,sp,64
   12c0a:	973e                	add	a4,a4,a5
   12c0c:	67a2                	ld	a5,8(sp)
   12c0e:	30c70713          	addi	a4,a4,780 # ffffffffffffe30c <__BSS_END__+0xfffffffffffe45f4>
   12c12:	ff650f23          	sb	s6,-2(a0)
   12c16:	8f1d                	sub	a4,a4,a5
   12c18:	92e64de3          	blt	a2,a4,12552 <fmt_fp+0x36e>
   12c1c:	9f35                	addw	a4,a4,a3
   12c1e:	bd05                	j	12a4e <fmt_fp+0x86a>
   12c20:	157d                	addi	a0,a0,-1
   12c22:	01c50023          	sb	t3,0(a0)
   12c26:	bf6d                	j	12be0 <fmt_fp+0x9fc>
   12c28:	ffe6c693          	xori	a3,a3,-2
   12c2c:	b53d                	j	12a5a <fmt_fp+0x876>
   12c2e:	000ce503          	lwu	a0,0(s9)
   12c32:	85ee                	mv	a1,s11
   12c34:	e446                	sd	a7,8(sp)
   12c36:	cb8ff0ef          	jal	ra,120ee <fmt_u>
   12c3a:	68a2                	ld	a7,8(sp)
   12c3c:	85aa                	mv	a1,a0
   12c3e:	872a                	mv	a4,a0
   12c40:	013c9c63          	bne	s9,s3,12c58 <fmt_fp+0xa74>
   12c44:	03b51263          	bne	a0,s11,12c68 <fmt_fp+0xa84>
   12c48:	315a0c23          	sb	s5,792(s4)
   12c4c:	008b8593          	addi	a1,s7,8
   12c50:	a821                	j	12c68 <fmt_fp+0xa84>
   12c52:	177d                	addi	a4,a4,-1
   12c54:	01570023          	sb	s5,0(a4)
   12c58:	feebede3          	bltu	s7,a4,12c52 <fmt_fp+0xa6e>
   12c5c:	4701                	li	a4,0
   12c5e:	0175e463          	bltu	a1,s7,12c66 <fmt_fp+0xa82>
   12c62:	40bb8733          	sub	a4,s7,a1
   12c66:	95ba                	add	a1,a1,a4
   12c68:	40bd8633          	sub	a2,s11,a1
   12c6c:	8526                	mv	a0,s1
   12c6e:	e446                	sd	a7,8(sp)
   12c70:	ce6ff0ef          	jal	ra,12156 <out>
   12c74:	68a2                	ld	a7,8(sp)
   12c76:	0c91                	addi	s9,s9,4
   12c78:	bda1                	j	12ad0 <fmt_fp+0x8ec>
   12c7a:	0009e503          	lwu	a0,0(s3)
   12c7e:	85d6                	mv	a1,s5
   12c80:	c6eff0ef          	jal	ra,120ee <fmt_u>
   12c84:	872a                	mv	a4,a0
   12c86:	06ea6063          	bltu	s4,a4,12ce6 <fmt_fp+0xb02>
   12c8a:	4581                	li	a1,0
   12c8c:	01456463          	bltu	a0,s4,12c94 <fmt_fp+0xab0>
   12c90:	40aa05b3          	sub	a1,s4,a0
   12c94:	0004061b          	sext.w	a2,s0
   12c98:	008cd363          	bge	s9,s0,12c9e <fmt_fp+0xaba>
   12c9c:	4625                	li	a2,9
   12c9e:	95aa                	add	a1,a1,a0
   12ca0:	8526                	mv	a0,s1
   12ca2:	cb4ff0ef          	jal	ra,12156 <out>
   12ca6:	0991                	addi	s3,s3,4
   12ca8:	345d                	addiw	s0,s0,-9
   12caa:	01a9f463          	bgeu	s3,s10,12cb2 <fmt_fp+0xace>
   12cae:	fc8046e3          	bgtz	s0,12c7a <fmt_fp+0xa96>
   12cb2:	4701                	li	a4,0
   12cb4:	46a5                	li	a3,9
   12cb6:	0094061b          	addiw	a2,s0,9
   12cba:	03000593          	li	a1,48
   12cbe:	8526                	mv	a0,s1
   12cc0:	caaff0ef          	jal	ra,1216a <pad>
   12cc4:	6782                	ld	a5,0(sp)
   12cc6:	6709                	lui	a4,0x2
   12cc8:	8526                	mv	a0,s1
   12cca:	8f3d                	xor	a4,a4,a5
   12ccc:	86da                	mv	a3,s6
   12cce:	864a                	mv	a2,s2
   12cd0:	02000593          	li	a1,32
   12cd4:	c96ff0ef          	jal	ra,1216a <pad>
   12cd8:	4542                	lw	a0,16(sp)
   12cda:	012b5363          	bge	s6,s2,12ce0 <fmt_fp+0xafc>
   12cde:	854a                	mv	a0,s2
   12ce0:	2501                	sext.w	a0,a0
   12ce2:	df8ff06f          	j	122da <fmt_fp+0xf6>
   12ce6:	177d                	addi	a4,a4,-1
   12ce8:	01770023          	sb	s7,0(a4) # 2000 <exit-0xe120>
   12cec:	bf69                	j	12c86 <fmt_fp+0xaa2>
   12cee:	4401                	li	s0,0
   12cf0:	bd09                	j	12b02 <fmt_fp+0x91e>
   12cf2:	01abe463          	bltu	s7,s10,12cfa <fmt_fp+0xb16>
   12cf6:	004b8d13          	addi	s10,s7,4
   12cfa:	7779                	lui	a4,0xffffe
   12cfc:	6689                	lui	a3,0x2
   12cfe:	31070993          	addi	s3,a4,784 # ffffffffffffe310 <__BSS_END__+0xfffffffffffe45f8>
   12d02:	d1068793          	addi	a5,a3,-752 # 1d10 <exit-0xe410>
   12d06:	97ce                	add	a5,a5,s3
   12d08:	0090                	addi	a2,sp,64
   12d0a:	00c789b3          	add	s3,a5,a2
   12d0e:	d1068793          	addi	a5,a3,-752
   12d12:	97ba                	add	a5,a5,a4
   12d14:	97b2                	add	a5,a5,a2
   12d16:	ec3e                	sd	a5,24(sp)
   12d18:	00898793          	addi	a5,s3,8
   12d1c:	8a5e                	mv	s4,s7
   12d1e:	00998a93          	addi	s5,s3,9
   12d22:	f03e                	sd	a5,32(sp)
   12d24:	01aa7463          	bgeu	s4,s10,12d2c <fmt_fp+0xb48>
   12d28:	02045c63          	bgez	s0,12d60 <fmt_fp+0xb7c>
   12d2c:	0124061b          	addiw	a2,s0,18
   12d30:	8526                	mv	a0,s1
   12d32:	4701                	li	a4,0
   12d34:	46c9                	li	a3,18
   12d36:	03000593          	li	a1,48
   12d3a:	c30ff0ef          	jal	ra,1216a <pad>
   12d3e:	6789                	lui	a5,0x2
   12d40:	7679                	lui	a2,0xffffe
   12d42:	d1078793          	addi	a5,a5,-752 # 1d10 <exit-0xe410>
   12d46:	97b2                	add	a5,a5,a2
   12d48:	0098                	addi	a4,sp,64
   12d4a:	00e78633          	add	a2,a5,a4
   12d4e:	67a2                	ld	a5,8(sp)
   12d50:	30c60613          	addi	a2,a2,780 # ffffffffffffe30c <__BSS_END__+0xfffffffffffe45f4>
   12d54:	8526                	mv	a0,s1
   12d56:	8e1d                	sub	a2,a2,a5
   12d58:	85be                	mv	a1,a5
   12d5a:	bfcff0ef          	jal	ra,12156 <out>
   12d5e:	b79d                	j	12cc4 <fmt_fp+0xae0>
   12d60:	000a6503          	lwu	a0,0(s4)
   12d64:	85d6                	mv	a1,s5
   12d66:	b88ff0ef          	jal	ra,120ee <fmt_u>
   12d6a:	85aa                	mv	a1,a0
   12d6c:	01551863          	bne	a0,s5,12d7c <fmt_fp+0xb98>
   12d70:	67e2                	ld	a5,24(sp)
   12d72:	7582                	ld	a1,32(sp)
   12d74:	03000713          	li	a4,48
   12d78:	30e78c23          	sb	a4,792(a5)
   12d7c:	00040d9b          	sext.w	s11,s0
   12d80:	872e                	mv	a4,a1
   12d82:	037a1963          	bne	s4,s7,12db4 <fmt_fp+0xbd0>
   12d86:	4605                	li	a2,1
   12d88:	8526                	mv	a0,s1
   12d8a:	00158c13          	addi	s8,a1,1
   12d8e:	bc8ff0ef          	jal	ra,12156 <out>
   12d92:	01bce6b3          	or	a3,s9,s11
   12d96:	ca85                	beqz	a3,12dc6 <fmt_fp+0xbe2>
   12d98:	4605                	li	a2,1
   12d9a:	00004597          	auipc	a1,0x4
   12d9e:	a5658593          	addi	a1,a1,-1450 # 167f0 <small_cnt_tab+0xa0>
   12da2:	8526                	mv	a0,s1
   12da4:	bb2ff0ef          	jal	ra,12156 <out>
   12da8:	a839                	j	12dc6 <fmt_fp+0xbe2>
   12daa:	177d                	addi	a4,a4,-1
   12dac:	03000793          	li	a5,48
   12db0:	00f70023          	sb	a5,0(a4)
   12db4:	fee9ebe3          	bltu	s3,a4,12daa <fmt_fp+0xbc6>
   12db8:	4701                	li	a4,0
   12dba:	0135e463          	bltu	a1,s3,12dc2 <fmt_fp+0xbde>
   12dbe:	40b98733          	sub	a4,s3,a1
   12dc2:	00e58c33          	add	s8,a1,a4
   12dc6:	418a86b3          	sub	a3,s5,s8
   12dca:	8622                	mv	a2,s0
   12dcc:	0086d363          	bge	a3,s0,12dd2 <fmt_fp+0xbee>
   12dd0:	8636                	mv	a2,a3
   12dd2:	85e2                	mv	a1,s8
   12dd4:	8526                	mv	a0,s1
   12dd6:	f436                	sd	a3,40(sp)
   12dd8:	b7eff0ef          	jal	ra,12156 <out>
   12ddc:	76a2                	ld	a3,40(sp)
   12dde:	0a11                	addi	s4,s4,4
   12de0:	40dd843b          	subw	s0,s11,a3
   12de4:	b781                	j	12d24 <fmt_fp+0xb40>

0000000000012de6 <printf_core>:
   12de6:	800007b7          	lui	a5,0x80000
   12dea:	716d                	addi	sp,sp,-272
   12dec:	fff7c793          	not	a5,a5
   12df0:	cc3e                	sw	a5,24(sp)
   12df2:	67cd                	lui	a5,0x13
   12df4:	8897879b          	addiw	a5,a5,-1911
   12df8:	e222                	sd	s0,256(sp)
   12dfa:	f9ca                	sd	s2,240(sp)
   12dfc:	f5ce                	sd	s3,232(sp)
   12dfe:	f1d2                	sd	s4,224(sp)
   12e00:	edd6                	sd	s5,216(sp)
   12e02:	e5de                	sd	s7,200(sp)
   12e04:	f56e                	sd	s11,168(sp)
   12e06:	e606                	sd	ra,264(sp)
   12e08:	fda6                	sd	s1,248(sp)
   12e0a:	e9da                	sd	s6,208(sp)
   12e0c:	e1e2                	sd	s8,192(sp)
   12e0e:	fd66                	sd	s9,184(sp)
   12e10:	f96a                	sd	s10,176(sp)
   12e12:	842a                	mv	s0,a0
   12e14:	8a32                	mv	s4,a2
   12e16:	e036                	sd	a3,0(sp)
   12e18:	8aba                	mv	s5,a4
   12e1a:	e0ae                	sd	a1,64(sp)
   12e1c:	4d81                	li	s11,0
   12e1e:	4901                	li	s2,0
   12e20:	4b81                	li	s7,0
   12e22:	ce3e                	sw	a5,28(sp)
   12e24:	00004997          	auipc	s3,0x4
   12e28:	9d498993          	addi	s3,s3,-1580 # 167f8 <small_cnt_tab+0xa8>
   12e2c:	6d06                	ld	s10,64(sp)
   12e2e:	012d893b          	addw	s2,s11,s2
   12e32:	8c4a                	mv	s8,s2
   12e34:	000d4783          	lbu	a5,0(s10)
   12e38:	5e078863          	beqz	a5,13428 <printf_core+0x642>
   12e3c:	02500713          	li	a4,37
   12e40:	6d86                	ld	s11,64(sp)
   12e42:	000dc783          	lbu	a5,0(s11)
   12e46:	c399                	beqz	a5,12e4c <printf_core+0x66>
   12e48:	00e79563          	bne	a5,a4,12e52 <printf_core+0x6c>
   12e4c:	02500713          	li	a4,37
   12e50:	a039                	j	12e5e <printf_core+0x78>
   12e52:	0d85                	addi	s11,s11,1
   12e54:	e0ee                	sd	s11,64(sp)
   12e56:	b7ed                	j	12e40 <printf_core+0x5a>
   12e58:	0789                	addi	a5,a5,2
   12e5a:	0d85                	addi	s11,s11,1
   12e5c:	e0be                	sd	a5,64(sp)
   12e5e:	6786                	ld	a5,64(sp)
   12e60:	0007c683          	lbu	a3,0(a5) # 13000 <printf_core+0x21a>
   12e64:	00e69663          	bne	a3,a4,12e70 <printf_core+0x8a>
   12e68:	0017c683          	lbu	a3,1(a5)
   12e6c:	fee686e3          	beq	a3,a4,12e58 <printf_core+0x72>
   12e70:	47e2                	lw	a5,24(sp)
   12e72:	41ad8db3          	sub	s11,s11,s10
   12e76:	418787bb          	subw	a5,a5,s8
   12e7a:	e43e                	sd	a5,8(sp)
   12e7c:	55b7c963          	blt	a5,s11,133ce <printf_core+0x5e8>
   12e80:	2d81                	sext.w	s11,s11
   12e82:	c411                	beqz	s0,12e8e <printf_core+0xa8>
   12e84:	866e                	mv	a2,s11
   12e86:	85ea                	mv	a1,s10
   12e88:	8522                	mv	a0,s0
   12e8a:	accff0ef          	jal	ra,12156 <out>
   12e8e:	520d9d63          	bnez	s11,133c8 <printf_core+0x5e2>
   12e92:	6706                	ld	a4,64(sp)
   12e94:	47a5                	li	a5,9
   12e96:	00174683          	lbu	a3,1(a4)
   12e9a:	fd06869b          	addiw	a3,a3,-48
   12e9e:	12d7ed63          	bltu	a5,a3,12fd8 <printf_core+0x1f2>
   12ea2:	00274603          	lbu	a2,2(a4)
   12ea6:	02400793          	li	a5,36
   12eaa:	12f61763          	bne	a2,a5,12fd8 <printf_core+0x1f2>
   12eae:	070d                	addi	a4,a4,3
   12eb0:	4b85                	li	s7,1
   12eb2:	4b01                	li	s6,0
   12eb4:	487d                	li	a6,31
   12eb6:	4305                	li	t1,1
   12eb8:	e0ba                	sd	a4,64(sp)
   12eba:	00074503          	lbu	a0,0(a4)
   12ebe:	fe05061b          	addiw	a2,a0,-32
   12ec2:	00c86863          	bltu	a6,a2,12ed2 <printf_core+0xec>
   12ec6:	47f2                	lw	a5,28(sp)
   12ec8:	00c7d5bb          	srlw	a1,a5,a2
   12ecc:	8985                	andi	a1,a1,1
   12ece:	10059863          	bnez	a1,12fde <printf_core+0x1f8>
   12ed2:	02a00613          	li	a2,42
   12ed6:	12c51f63          	bne	a0,a2,13014 <printf_core+0x22e>
   12eda:	00174603          	lbu	a2,1(a4)
   12ede:	45a5                	li	a1,9
   12ee0:	fd06051b          	addiw	a0,a2,-48
   12ee4:	10a5e563          	bltu	a1,a0,12fee <printf_core+0x208>
   12ee8:	00274503          	lbu	a0,2(a4)
   12eec:	02400593          	li	a1,36
   12ef0:	0eb51f63          	bne	a0,a1,12fee <printf_core+0x208>
   12ef4:	060a                	slli	a2,a2,0x2
   12ef6:	9656                	add	a2,a2,s5
   12ef8:	45a9                	li	a1,10
   12efa:	f4b62023          	sw	a1,-192(a2)
   12efe:	00174603          	lbu	a2,1(a4)
   12f02:	6782                	ld	a5,0(sp)
   12f04:	070d                	addi	a4,a4,3
   12f06:	0612                	slli	a2,a2,0x4
   12f08:	963e                	add	a2,a2,a5
   12f0a:	d0062483          	lw	s1,-768(a2)
   12f0e:	4b85                	li	s7,1
   12f10:	e0ba                	sd	a4,64(sp)
   12f12:	0004d763          	bgez	s1,12f20 <printf_core+0x13a>
   12f16:	6709                	lui	a4,0x2
   12f18:	00eb6b33          	or	s6,s6,a4
   12f1c:	409004bb          	negw	s1,s1
   12f20:	6706                	ld	a4,64(sp)
   12f22:	02e00613          	li	a2,46
   12f26:	00074583          	lbu	a1,0(a4) # 2000 <exit-0xe120>
   12f2a:	12c59663          	bne	a1,a2,13056 <printf_core+0x270>
   12f2e:	00174583          	lbu	a1,1(a4)
   12f32:	02a00613          	li	a2,42
   12f36:	10c59663          	bne	a1,a2,13042 <printf_core+0x25c>
   12f3a:	00274603          	lbu	a2,2(a4)
   12f3e:	45a5                	li	a1,9
   12f40:	fd06051b          	addiw	a0,a2,-48
   12f44:	0ea5e163          	bltu	a1,a0,13026 <printf_core+0x240>
   12f48:	00374503          	lbu	a0,3(a4)
   12f4c:	02400593          	li	a1,36
   12f50:	0cb51b63          	bne	a0,a1,13026 <printf_core+0x240>
   12f54:	060a                	slli	a2,a2,0x2
   12f56:	9656                	add	a2,a2,s5
   12f58:	45a9                	li	a1,10
   12f5a:	f4b62023          	sw	a1,-192(a2)
   12f5e:	00274603          	lbu	a2,2(a4)
   12f62:	6782                	ld	a5,0(sp)
   12f64:	0711                	addi	a4,a4,4
   12f66:	0612                	slli	a2,a2,0x4
   12f68:	963e                	add	a2,a2,a5
   12f6a:	d0062c83          	lw	s9,-768(a2)
   12f6e:	fffcce13          	not	t3,s9
   12f72:	e0ba                	sd	a4,64(sp)
   12f74:	01fe5e1b          	srliw	t3,t3,0x1f
   12f78:	4701                	li	a4,0
   12f7a:	03900e93          	li	t4,57
   12f7e:	03a00313          	li	t1,58
   12f82:	451d                	li	a0,7
   12f84:	6806                	ld	a6,64(sp)
   12f86:	00084603          	lbu	a2,0(a6) # 1000 <exit-0xf120>
   12f8a:	fbf6061b          	addiw	a2,a2,-65
   12f8e:	06cee263          	bltu	t4,a2,12ff2 <printf_core+0x20c>
   12f92:	00180613          	addi	a2,a6,1
   12f96:	e0b2                	sd	a2,64(sp)
   12f98:	02071613          	slli	a2,a4,0x20
   12f9c:	9201                	srli	a2,a2,0x20
   12f9e:	02660633          	mul	a2,a2,t1
   12fa2:	00084583          	lbu	a1,0(a6)
   12fa6:	00004797          	auipc	a5,0x4
   12faa:	9ea78793          	addi	a5,a5,-1558 # 16990 <states>
   12fae:	fbf5859b          	addiw	a1,a1,-65
   12fb2:	963e                	add	a2,a2,a5
   12fb4:	962e                	add	a2,a2,a1
   12fb6:	00064f03          	lbu	t5,0(a2)
   12fba:	ffff061b          	addiw	a2,t5,-1
   12fbe:	000f059b          	sext.w	a1,t5
   12fc2:	08c57d63          	bgeu	a0,a2,1305c <printf_core+0x276>
   12fc6:	c595                	beqz	a1,12ff2 <printf_core+0x20c>
   12fc8:	466d                	li	a2,27
   12fca:	08c59b63          	bne	a1,a2,13060 <printf_core+0x27a>
   12fce:	567d                	li	a2,-1
   12fd0:	02c69163          	bne	a3,a2,12ff2 <printf_core+0x20c>
   12fd4:	e075                	bnez	s0,130b8 <printf_core+0x2d2>
   12fd6:	bd99                	j	12e2c <printf_core+0x46>
   12fd8:	0705                	addi	a4,a4,1
   12fda:	56fd                	li	a3,-1
   12fdc:	bdd9                	j	12eb2 <printf_core+0xcc>
   12fde:	00c3163b          	sllw	a2,t1,a2
   12fe2:	00cb6633          	or	a2,s6,a2
   12fe6:	00060b1b          	sext.w	s6,a2
   12fea:	0705                	addi	a4,a4,1
   12fec:	b5f1                	j	12eb8 <printf_core+0xd2>
   12fee:	000b8863          	beqz	s7,12ffe <printf_core+0x218>
   12ff2:	601000ef          	jal	ra,13df2 <__errno_location>
   12ff6:	47d9                	li	a5,22
   12ff8:	c11c                	sw	a5,0(a0)
   12ffa:	597d                	li	s2,-1
   12ffc:	a061                	j	13084 <printf_core+0x29e>
   12ffe:	4481                	li	s1,0
   13000:	c801                	beqz	s0,13010 <printf_core+0x22a>
   13002:	000a3603          	ld	a2,0(s4)
   13006:	4204                	lw	s1,0(a2)
   13008:	00860593          	addi	a1,a2,8
   1300c:	00ba3023          	sd	a1,0(s4)
   13010:	0705                	addi	a4,a4,1
   13012:	bdfd                	j	12f10 <printf_core+0x12a>
   13014:	0088                	addi	a0,sp,64
   13016:	e836                	sd	a3,16(sp)
   13018:	8f4ff0ef          	jal	ra,1210c <getint>
   1301c:	66c2                	ld	a3,16(sp)
   1301e:	84aa                	mv	s1,a0
   13020:	f00550e3          	bgez	a0,12f20 <printf_core+0x13a>
   13024:	a66d                	j	133ce <printf_core+0x5e8>
   13026:	fc0b96e3          	bnez	s7,12ff2 <printf_core+0x20c>
   1302a:	4c81                	li	s9,0
   1302c:	c809                	beqz	s0,1303e <printf_core+0x258>
   1302e:	000a3603          	ld	a2,0(s4)
   13032:	00062c83          	lw	s9,0(a2)
   13036:	00860593          	addi	a1,a2,8
   1303a:	00ba3023          	sd	a1,0(s4)
   1303e:	0709                	addi	a4,a4,2
   13040:	b73d                	j	12f6e <printf_core+0x188>
   13042:	0705                	addi	a4,a4,1
   13044:	0088                	addi	a0,sp,64
   13046:	e836                	sd	a3,16(sp)
   13048:	e0ba                	sd	a4,64(sp)
   1304a:	8c2ff0ef          	jal	ra,1210c <getint>
   1304e:	66c2                	ld	a3,16(sp)
   13050:	8caa                	mv	s9,a0
   13052:	4e05                	li	t3,1
   13054:	b715                	j	12f78 <printf_core+0x192>
   13056:	4e01                	li	t3,0
   13058:	5cfd                	li	s9,-1
   1305a:	bf39                	j	12f78 <printf_core+0x192>
   1305c:	872e                	mv	a4,a1
   1305e:	b71d                	j	12f84 <printf_core+0x19e>
   13060:	567d                	li	a2,-1
   13062:	00c68f63          	beq	a3,a2,13080 <printf_core+0x29a>
   13066:	6782                	ld	a5,0(sp)
   13068:	00269613          	slli	a2,a3,0x2
   1306c:	0692                	slli	a3,a3,0x4
   1306e:	9656                	add	a2,a2,s5
   13070:	96be                	add	a3,a3,a5
   13072:	01e62023          	sw	t5,0(a2)
   13076:	6290                	ld	a2,0(a3)
   13078:	6694                	ld	a3,8(a3)
   1307a:	e8b2                	sd	a2,80(sp)
   1307c:	ecb6                	sd	a3,88(sp)
   1307e:	bf99                	j	12fd4 <printf_core+0x1ee>
   13080:	e015                	bnez	s0,130a4 <printf_core+0x2be>
   13082:	4901                	li	s2,0
   13084:	60b2                	ld	ra,264(sp)
   13086:	6412                	ld	s0,256(sp)
   13088:	74ee                	ld	s1,248(sp)
   1308a:	79ae                	ld	s3,232(sp)
   1308c:	7a0e                	ld	s4,224(sp)
   1308e:	6aee                	ld	s5,216(sp)
   13090:	6b4e                	ld	s6,208(sp)
   13092:	6bae                	ld	s7,200(sp)
   13094:	6c0e                	ld	s8,192(sp)
   13096:	7cea                	ld	s9,184(sp)
   13098:	7d4a                	ld	s10,176(sp)
   1309a:	7daa                	ld	s11,168(sp)
   1309c:	854a                	mv	a0,s2
   1309e:	794e                	ld	s2,240(sp)
   130a0:	6151                	addi	sp,sp,272
   130a2:	8082                	ret
   130a4:	8652                	mv	a2,s4
   130a6:	0888                	addi	a0,sp,80
   130a8:	f43a                	sd	a4,40(sp)
   130aa:	f072                	sd	t3,32(sp)
   130ac:	e842                	sd	a6,16(sp)
   130ae:	f93fe0ef          	jal	ra,12040 <pop_arg>
   130b2:	6842                	ld	a6,16(sp)
   130b4:	7e02                	ld	t3,32(sp)
   130b6:	7722                	ld	a4,40(sp)
   130b8:	00084683          	lbu	a3,0(a6)
   130bc:	0006881b          	sext.w	a6,a3
   130c0:	c719                	beqz	a4,130ce <printf_core+0x2e8>
   130c2:	8abd                	andi	a3,a3,15
   130c4:	460d                	li	a2,3
   130c6:	00c69463          	bne	a3,a2,130ce <printf_core+0x2e8>
   130ca:	0df87813          	andi	a6,a6,223
   130ce:	00db5693          	srli	a3,s6,0xd
   130d2:	8a85                	andi	a3,a3,1
   130d4:	c689                	beqz	a3,130de <printf_core+0x2f8>
   130d6:	76c1                	lui	a3,0xffff0
   130d8:	16fd                	addi	a3,a3,-1
   130da:	00db7b33          	and	s6,s6,a3
   130de:	fbf8069b          	addiw	a3,a6,-65
   130e2:	0006859b          	sext.w	a1,a3
   130e6:	03700613          	li	a2,55
   130ea:	32b66963          	bltu	a2,a1,1341c <printf_core+0x636>
   130ee:	02069613          	slli	a2,a3,0x20
   130f2:	01e65693          	srli	a3,a2,0x1e
   130f6:	00003617          	auipc	a2,0x3
   130fa:	71a60613          	addi	a2,a2,1818 # 16810 <small_cnt_tab+0xc0>
   130fe:	96b2                	add	a3,a3,a2
   13100:	4294                	lw	a3,0(a3)
   13102:	96b2                	add	a3,a3,a2
   13104:	8682                	jr	a3
   13106:	479d                	li	a5,7
   13108:	2ce7e063          	bltu	a5,a4,133c8 <printf_core+0x5e2>
   1310c:	00003697          	auipc	a3,0x3
   13110:	7e468693          	addi	a3,a3,2020 # 168f0 <small_cnt_tab+0x1a0>
   13114:	070a                	slli	a4,a4,0x2
   13116:	9736                	add	a4,a4,a3
   13118:	431c                	lw	a5,0(a4)
   1311a:	97b6                	add	a5,a5,a3
   1311c:	8782                	jr	a5
   1311e:	67c6                	ld	a5,80(sp)
   13120:	0187a023          	sw	s8,0(a5)
   13124:	b321                	j	12e2c <printf_core+0x46>
   13126:	67c6                	ld	a5,80(sp)
   13128:	01279023          	sh	s2,0(a5)
   1312c:	b301                	j	12e2c <printf_core+0x46>
   1312e:	67c6                	ld	a5,80(sp)
   13130:	01278023          	sb	s2,0(a5)
   13134:	b9e5                	j	12e2c <printf_core+0x46>
   13136:	67c6                	ld	a5,80(sp)
   13138:	0127b023          	sd	s2,0(a5)
   1313c:	b9c5                	j	12e2c <printf_core+0x46>
   1313e:	8766                	mv	a4,s9
   13140:	46c1                	li	a3,16
   13142:	2c81                	sext.w	s9,s9
   13144:	00dcf363          	bgeu	s9,a3,1314a <printf_core+0x364>
   13148:	4741                	li	a4,16
   1314a:	00070c9b          	sext.w	s9,a4
   1314e:	008b6b13          	ori	s6,s6,8
   13152:	07800813          	li	a6,120
   13156:	6646                	ld	a2,80(sp)
   13158:	02087593          	andi	a1,a6,32
   1315c:	09f10d13          	addi	s10,sp,159
   13160:	8732                	mv	a4,a2
   13162:	00004517          	auipc	a0,0x4
   13166:	9fe50513          	addi	a0,a0,-1538 # 16b60 <xdigits>
   1316a:	ef79                	bnez	a4,13248 <printf_core+0x462>
   1316c:	834e                	mv	t1,s3
   1316e:	ca09                	beqz	a2,13180 <printf_core+0x39a>
   13170:	008b7713          	andi	a4,s6,8
   13174:	c711                	beqz	a4,13180 <printf_core+0x39a>
   13176:	00485813          	srli	a6,a6,0x4
   1317a:	01098333          	add	t1,s3,a6
   1317e:	4d89                	li	s11,2
   13180:	000e0863          	beqz	t3,13190 <printf_core+0x3aa>
   13184:	240cc563          	bltz	s9,133ce <printf_core+0x5e8>
   13188:	7741                	lui	a4,0xffff0
   1318a:	177d                	addi	a4,a4,-1
   1318c:	00eb7b33          	and	s6,s6,a4
   13190:	66c6                	ld	a3,80(sp)
   13192:	09f10613          	addi	a2,sp,159
   13196:	e299                	bnez	a3,1319c <printf_core+0x3b6>
   13198:	280c8663          	beqz	s9,13424 <printf_core+0x63e>
   1319c:	41a60733          	sub	a4,a2,s10
   131a0:	0016b693          	seqz	a3,a3
   131a4:	9736                	add	a4,a4,a3
   131a6:	01975363          	bge	a4,s9,131ac <printf_core+0x3c6>
   131aa:	8766                	mv	a4,s9
   131ac:	00070c9b          	sext.w	s9,a4
   131b0:	41a60c33          	sub	s8,a2,s10
   131b4:	018cd463          	bge	s9,s8,131bc <printf_core+0x3d6>
   131b8:	000c0c9b          	sext.w	s9,s8
   131bc:	47e2                	lw	a5,24(sp)
   131be:	41b7873b          	subw	a4,a5,s11
   131c2:	21974663          	blt	a4,s9,133ce <printf_core+0x5e8>
   131c6:	01bc87bb          	addw	a5,s9,s11
   131ca:	873e                	mv	a4,a5
   131cc:	0097d363          	bge	a5,s1,131d2 <printf_core+0x3ec>
   131d0:	8726                	mv	a4,s1
   131d2:	0007049b          	sext.w	s1,a4
   131d6:	6722                	ld	a4,8(sp)
   131d8:	e81a                	sd	t1,16(sp)
   131da:	1e974a63          	blt	a4,s1,133ce <printf_core+0x5e8>
   131de:	86be                	mv	a3,a5
   131e0:	875a                	mv	a4,s6
   131e2:	8626                	mv	a2,s1
   131e4:	02000593          	li	a1,32
   131e8:	8522                	mv	a0,s0
   131ea:	e43e                	sd	a5,8(sp)
   131ec:	f7ffe0ef          	jal	ra,1216a <pad>
   131f0:	6342                	ld	t1,16(sp)
   131f2:	866e                	mv	a2,s11
   131f4:	8522                	mv	a0,s0
   131f6:	859a                	mv	a1,t1
   131f8:	f5ffe0ef          	jal	ra,12156 <out>
   131fc:	67a2                	ld	a5,8(sp)
   131fe:	6741                	lui	a4,0x10
   13200:	00eb4733          	xor	a4,s6,a4
   13204:	86be                	mv	a3,a5
   13206:	8626                	mv	a2,s1
   13208:	03000593          	li	a1,48
   1320c:	8522                	mv	a0,s0
   1320e:	f5dfe0ef          	jal	ra,1216a <pad>
   13212:	4701                	li	a4,0
   13214:	000c069b          	sext.w	a3,s8
   13218:	8666                	mv	a2,s9
   1321a:	03000593          	li	a1,48
   1321e:	8522                	mv	a0,s0
   13220:	f4bfe0ef          	jal	ra,1216a <pad>
   13224:	8662                	mv	a2,s8
   13226:	85ea                	mv	a1,s10
   13228:	8522                	mv	a0,s0
   1322a:	f2dfe0ef          	jal	ra,12156 <out>
   1322e:	67a2                	ld	a5,8(sp)
   13230:	6709                	lui	a4,0x2
   13232:	00eb4733          	xor	a4,s6,a4
   13236:	86be                	mv	a3,a5
   13238:	8626                	mv	a2,s1
   1323a:	02000593          	li	a1,32
   1323e:	8522                	mv	a0,s0
   13240:	f2bfe0ef          	jal	ra,1216a <pad>
   13244:	8da6                	mv	s11,s1
   13246:	b6dd                	j	12e2c <printf_core+0x46>
   13248:	00f77693          	andi	a3,a4,15
   1324c:	96aa                	add	a3,a3,a0
   1324e:	0006c683          	lbu	a3,0(a3)
   13252:	1d7d                	addi	s10,s10,-1
   13254:	8311                	srli	a4,a4,0x4
   13256:	8ecd                	or	a3,a3,a1
   13258:	00dd0023          	sb	a3,0(s10)
   1325c:	b739                	j	1316a <printf_core+0x384>
   1325e:	66c6                	ld	a3,80(sp)
   13260:	09f10d13          	addi	s10,sp,159
   13264:	876a                	mv	a4,s10
   13266:	ee89                	bnez	a3,13280 <printf_core+0x49a>
   13268:	008b7693          	andi	a3,s6,8
   1326c:	834e                	mv	t1,s3
   1326e:	f00689e3          	beqz	a3,13180 <printf_core+0x39a>
   13272:	41a70733          	sub	a4,a4,s10
   13276:	f19745e3          	blt	a4,s9,13180 <printf_core+0x39a>
   1327a:	00170c9b          	addiw	s9,a4,1
   1327e:	b709                	j	13180 <printf_core+0x39a>
   13280:	0076f613          	andi	a2,a3,7
   13284:	1d7d                	addi	s10,s10,-1
   13286:	0306061b          	addiw	a2,a2,48
   1328a:	00cd0023          	sb	a2,0(s10)
   1328e:	828d                	srli	a3,a3,0x3
   13290:	bfd9                	j	13266 <printf_core+0x480>
   13292:	6746                	ld	a4,80(sp)
   13294:	02075263          	bgez	a4,132b8 <printf_core+0x4d2>
   13298:	40e00733          	neg	a4,a4
   1329c:	e8ba                	sd	a4,80(sp)
   1329e:	4d85                	li	s11,1
   132a0:	834e                	mv	t1,s3
   132a2:	6546                	ld	a0,80(sp)
   132a4:	09f10593          	addi	a1,sp,159
   132a8:	f01a                	sd	t1,32(sp)
   132aa:	e872                	sd	t3,16(sp)
   132ac:	e43fe0ef          	jal	ra,120ee <fmt_u>
   132b0:	7302                	ld	t1,32(sp)
   132b2:	6e42                	ld	t3,16(sp)
   132b4:	8d2a                	mv	s10,a0
   132b6:	b5e9                	j	13180 <printf_core+0x39a>
   132b8:	00bb5713          	srli	a4,s6,0xb
   132bc:	8b05                	andi	a4,a4,1
   132be:	eb11                	bnez	a4,132d2 <printf_core+0x4ec>
   132c0:	001b7713          	andi	a4,s6,1
   132c4:	df71                	beqz	a4,132a0 <printf_core+0x4ba>
   132c6:	4d85                	li	s11,1
   132c8:	00003317          	auipc	t1,0x3
   132cc:	53230313          	addi	t1,t1,1330 # 167fa <small_cnt_tab+0xaa>
   132d0:	bfc9                	j	132a2 <printf_core+0x4bc>
   132d2:	4d85                	li	s11,1
   132d4:	00003317          	auipc	t1,0x3
   132d8:	52530313          	addi	t1,t1,1317 # 167f9 <small_cnt_tab+0xa9>
   132dc:	b7d9                	j	132a2 <printf_core+0x4bc>
   132de:	6746                	ld	a4,80(sp)
   132e0:	834e                	mv	t1,s3
   132e2:	4c85                	li	s9,1
   132e4:	08e10f23          	sb	a4,158(sp)
   132e8:	7741                	lui	a4,0xffff0
   132ea:	177d                	addi	a4,a4,-1
   132ec:	00eb7b33          	and	s6,s6,a4
   132f0:	09f10613          	addi	a2,sp,159
   132f4:	09e10d13          	addi	s10,sp,158
   132f8:	bd65                	j	131b0 <printf_core+0x3ca>
   132fa:	2f9000ef          	jal	ra,13df2 <__errno_location>
   132fe:	4108                	lw	a0,0(a0)
   13300:	323000ef          	jal	ra,13e22 <strerror>
   13304:	8d2a                	mv	s10,a0
   13306:	85e6                	mv	a1,s9
   13308:	000cd663          	bgez	s9,13314 <printf_core+0x52e>
   1330c:	800005b7          	lui	a1,0x80000
   13310:	fff5c593          	not	a1,a1
   13314:	856a                	mv	a0,s10
   13316:	780000ef          	jal	ra,13a96 <strnlen>
   1331a:	00ad0633          	add	a2,s10,a0
   1331e:	000cd563          	bgez	s9,13328 <printf_core+0x542>
   13322:	00064703          	lbu	a4,0(a2)
   13326:	e745                	bnez	a4,133ce <printf_core+0x5e8>
   13328:	7741                	lui	a4,0xffff0
   1332a:	177d                	addi	a4,a4,-1
   1332c:	00050c9b          	sext.w	s9,a0
   13330:	00eb7b33          	and	s6,s6,a4
   13334:	834e                	mv	t1,s3
   13336:	bdad                	j	131b0 <printf_core+0x3ca>
   13338:	6d46                	ld	s10,80(sp)
   1333a:	fc0d16e3          	bnez	s10,13306 <printf_core+0x520>
   1333e:	00003d17          	auipc	s10,0x3
   13342:	4cad0d13          	addi	s10,s10,1226 # 16808 <small_cnt_tab+0xb8>
   13346:	b7c1                	j	13306 <printf_core+0x520>
   13348:	6746                	ld	a4,80(sp)
   1334a:	c682                	sw	zero,76(sp)
   1334c:	5cfd                	li	s9,-1
   1334e:	c4ba                	sw	a4,72(sp)
   13350:	00b8                	addi	a4,sp,72
   13352:	e8ba                	sd	a4,80(sp)
   13354:	6c46                	ld	s8,80(sp)
   13356:	4d01                	li	s10,0
   13358:	1834                	addi	a3,sp,56
   1335a:	8de2                	mv	s11,s8
   1335c:	039d7163          	bgeu	s10,s9,1337e <printf_core+0x598>
   13360:	000da583          	lw	a1,0(s11)
   13364:	cd89                	beqz	a1,1337e <printf_core+0x598>
   13366:	8536                	mv	a0,a3
   13368:	0d91                	addi	s11,s11,4
   1336a:	e836                	sd	a3,16(sp)
   1336c:	621000ef          	jal	ra,1418c <wctomb>
   13370:	c80545e3          	bltz	a0,12ffa <printf_core+0x214>
   13374:	41ac8733          	sub	a4,s9,s10
   13378:	66c2                	ld	a3,16(sp)
   1337a:	04a77f63          	bgeu	a4,a0,133d8 <printf_core+0x5f2>
   1337e:	80000737          	lui	a4,0x80000
   13382:	fff74713          	not	a4,a4
   13386:	05a76463          	bltu	a4,s10,133ce <printf_core+0x5e8>
   1338a:	000d0c9b          	sext.w	s9,s10
   1338e:	875a                	mv	a4,s6
   13390:	86e6                	mv	a3,s9
   13392:	8626                	mv	a2,s1
   13394:	02000593          	li	a1,32
   13398:	8522                	mv	a0,s0
   1339a:	dd1fe0ef          	jal	ra,1216a <pad>
   1339e:	183c                	addi	a5,sp,56
   133a0:	4d81                	li	s11,0
   133a2:	e83e                	sd	a5,16(sp)
   133a4:	03adec63          	bltu	s11,s10,133dc <printf_core+0x5f6>
   133a8:	6709                	lui	a4,0x2
   133aa:	00eb4733          	xor	a4,s6,a4
   133ae:	86e6                	mv	a3,s9
   133b0:	8626                	mv	a2,s1
   133b2:	02000593          	li	a1,32
   133b6:	8522                	mv	a0,s0
   133b8:	db3fe0ef          	jal	ra,1216a <pad>
   133bc:	00048d9b          	sext.w	s11,s1
   133c0:	0194d463          	bge	s1,s9,133c8 <printf_core+0x5e2>
   133c4:	000c8d9b          	sext.w	s11,s9
   133c8:	67a2                	ld	a5,8(sp)
   133ca:	a7b7d1e3          	bge	a5,s11,12e2c <printf_core+0x46>
   133ce:	225000ef          	jal	ra,13df2 <__errno_location>
   133d2:	04b00793          	li	a5,75
   133d6:	b10d                	j	12ff8 <printf_core+0x212>
   133d8:	9d2a                	add	s10,s10,a0
   133da:	b749                	j	1335c <printf_core+0x576>
   133dc:	000c2583          	lw	a1,0(s8)
   133e0:	d5e1                	beqz	a1,133a8 <printf_core+0x5c2>
   133e2:	6542                	ld	a0,16(sp)
   133e4:	0c11                	addi	s8,s8,4
   133e6:	5a7000ef          	jal	ra,1418c <wctomb>
   133ea:	9daa                	add	s11,s11,a0
   133ec:	862a                	mv	a2,a0
   133ee:	fbbd6de3          	bltu	s10,s11,133a8 <printf_core+0x5c2>
   133f2:	65c2                	ld	a1,16(sp)
   133f4:	8522                	mv	a0,s0
   133f6:	d61fe0ef          	jal	ra,12156 <out>
   133fa:	b76d                	j	133a4 <printf_core+0x5be>
   133fc:	000e0463          	beqz	t3,13404 <printf_core+0x61e>
   13400:	fc0cc7e3          	bltz	s9,133ce <printf_core+0x5e8>
   13404:	65c6                	ld	a1,80(sp)
   13406:	6666                	ld	a2,88(sp)
   13408:	87da                	mv	a5,s6
   1340a:	8766                	mv	a4,s9
   1340c:	86a6                	mv	a3,s1
   1340e:	8522                	mv	a0,s0
   13410:	dd5fe0ef          	jal	ra,121e4 <fmt_fp>
   13414:	8daa                	mv	s11,a0
   13416:	fa0559e3          	bgez	a0,133c8 <printf_core+0x5e2>
   1341a:	bf55                	j	133ce <printf_core+0x5e8>
   1341c:	834e                	mv	t1,s3
   1341e:	09f10613          	addi	a2,sp,159
   13422:	b379                	j	131b0 <printf_core+0x3ca>
   13424:	8d32                	mv	s10,a2
   13426:	b369                	j	131b0 <printf_core+0x3ca>
   13428:	c4041ee3          	bnez	s0,13084 <printf_core+0x29e>
   1342c:	c40b8be3          	beqz	s7,13082 <printf_core+0x29c>
   13430:	4405                	li	s0,1
   13432:	44a9                	li	s1,10
   13434:	00241793          	slli	a5,s0,0x2
   13438:	97d6                	add	a5,a5,s5
   1343a:	438c                	lw	a1,0(a5)
   1343c:	ed81                	bnez	a1,13454 <printf_core+0x66e>
   1343e:	4729                	li	a4,10
   13440:	00241793          	slli	a5,s0,0x2
   13444:	97d6                	add	a5,a5,s5
   13446:	439c                	lw	a5,0(a5)
   13448:	ba0795e3          	bnez	a5,12ff2 <printf_core+0x20c>
   1344c:	0405                	addi	s0,s0,1
   1344e:	fee419e3          	bne	s0,a4,13440 <printf_core+0x65a>
   13452:	a819                	j	13468 <printf_core+0x682>
   13454:	6782                	ld	a5,0(sp)
   13456:	00441513          	slli	a0,s0,0x4
   1345a:	8652                	mv	a2,s4
   1345c:	953e                	add	a0,a0,a5
   1345e:	0405                	addi	s0,s0,1
   13460:	be1fe0ef          	jal	ra,12040 <pop_arg>
   13464:	fc9418e3          	bne	s0,s1,13434 <printf_core+0x64e>
   13468:	4905                	li	s2,1
   1346a:	b929                	j	13084 <printf_core+0x29e>

000000000001346c <vfprintf>:
   1346c:	7149                	addi	sp,sp,-368
   1346e:	fa5a                	sd	s6,304(sp)
   13470:	f65e                	sd	s7,296(sp)
   13472:	f262                	sd	s8,288(sp)
   13474:	08010b93          	addi	s7,sp,128
   13478:	00810c13          	addi	s8,sp,8
   1347c:	8b0a                	mv	s6,sp
   1347e:	f2a2                	sd	s0,352(sp)
   13480:	e032                	sd	a2,0(sp)
   13482:	842a                	mv	s0,a0
   13484:	8762                	mv	a4,s8
   13486:	86de                	mv	a3,s7
   13488:	865a                	mv	a2,s6
   1348a:	4501                	li	a0,0
   1348c:	eea6                	sd	s1,344(sp)
   1348e:	fe56                	sd	s5,312(sp)
   13490:	f686                	sd	ra,360(sp)
   13492:	eaca                	sd	s2,336(sp)
   13494:	e6ce                	sd	s3,328(sp)
   13496:	e2d2                	sd	s4,320(sp)
   13498:	8aae                	mv	s5,a1
   1349a:	e402                	sd	zero,8(sp)
   1349c:	e802                	sd	zero,16(sp)
   1349e:	ec02                	sd	zero,24(sp)
   134a0:	f002                	sd	zero,32(sp)
   134a2:	f402                	sd	zero,40(sp)
   134a4:	943ff0ef          	jal	ra,12de6 <printf_core>
   134a8:	54fd                	li	s1,-1
   134aa:	0a054363          	bltz	a0,13550 <vfprintf+0xe4>
   134ae:	08c42783          	lw	a5,140(s0)
   134b2:	4981                	li	s3,0
   134b4:	0007c663          	bltz	a5,134c0 <vfprintf+0x54>
   134b8:	8522                	mv	a0,s0
   134ba:	569000ef          	jal	ra,14222 <__lockfile>
   134be:	89aa                	mv	s3,a0
   134c0:	401c                	lw	a5,0(s0)
   134c2:	08842703          	lw	a4,136(s0)
   134c6:	0207fa13          	andi	s4,a5,32
   134ca:	00e04563          	bgtz	a4,134d4 <vfprintf+0x68>
   134ce:	fdf7f793          	andi	a5,a5,-33
   134d2:	c01c                	sw	a5,0(s0)
   134d4:	703c                	ld	a5,96(s0)
   134d6:	ebd1                	bnez	a5,1356a <vfprintf+0xfe>
   134d8:	181c                	addi	a5,sp,48
   134da:	05843903          	ld	s2,88(s0)
   134de:	ec3c                	sd	a5,88(s0)
   134e0:	05000793          	li	a5,80
   134e4:	f03c                	sd	a5,96(s0)
   134e6:	02043023          	sd	zero,32(s0)
   134ea:	02043c23          	sd	zero,56(s0)
   134ee:	02043423          	sd	zero,40(s0)
   134f2:	8522                	mv	a0,s0
   134f4:	77d000ef          	jal	ra,14470 <__towrite>
   134f8:	54fd                	li	s1,-1
   134fa:	e909                	bnez	a0,1350c <vfprintf+0xa0>
   134fc:	8762                	mv	a4,s8
   134fe:	86de                	mv	a3,s7
   13500:	865a                	mv	a2,s6
   13502:	85d6                	mv	a1,s5
   13504:	8522                	mv	a0,s0
   13506:	8e1ff0ef          	jal	ra,12de6 <printf_core>
   1350a:	84aa                	mv	s1,a0
   1350c:	02090463          	beqz	s2,13534 <vfprintf+0xc8>
   13510:	643c                	ld	a5,72(s0)
   13512:	4601                	li	a2,0
   13514:	4581                	li	a1,0
   13516:	8522                	mv	a0,s0
   13518:	9782                	jalr	a5
   1351a:	741c                	ld	a5,40(s0)
   1351c:	e391                	bnez	a5,13520 <vfprintf+0xb4>
   1351e:	54fd                	li	s1,-1
   13520:	05243c23          	sd	s2,88(s0)
   13524:	06043023          	sd	zero,96(s0)
   13528:	02043023          	sd	zero,32(s0)
   1352c:	02043c23          	sd	zero,56(s0)
   13530:	02043423          	sd	zero,40(s0)
   13534:	401c                	lw	a5,0(s0)
   13536:	0207f713          	andi	a4,a5,32
   1353a:	c311                	beqz	a4,1353e <vfprintf+0xd2>
   1353c:	54fd                	li	s1,-1
   1353e:	00fa6a33          	or	s4,s4,a5
   13542:	01442023          	sw	s4,0(s0)
   13546:	00098563          	beqz	s3,13550 <vfprintf+0xe4>
   1354a:	8522                	mv	a0,s0
   1354c:	573000ef          	jal	ra,142be <__unlockfile>
   13550:	70b6                	ld	ra,360(sp)
   13552:	7416                	ld	s0,352(sp)
   13554:	6956                	ld	s2,336(sp)
   13556:	69b6                	ld	s3,328(sp)
   13558:	6a16                	ld	s4,320(sp)
   1355a:	7af2                	ld	s5,312(sp)
   1355c:	7b52                	ld	s6,304(sp)
   1355e:	7bb2                	ld	s7,296(sp)
   13560:	7c12                	ld	s8,288(sp)
   13562:	8526                	mv	a0,s1
   13564:	64f6                	ld	s1,344(sp)
   13566:	6175                	addi	sp,sp,368
   13568:	8082                	ret
   1356a:	02043903          	ld	s2,32(s0)
   1356e:	f80902e3          	beqz	s2,134f2 <vfprintf+0x86>
   13572:	4901                	li	s2,0
   13574:	b761                	j	134fc <vfprintf+0x90>

0000000000013576 <memcpy>:
   13576:	0035f793          	andi	a5,a1,3
   1357a:	40078363          	beqz	a5,13980 <memcpy+0x40a>
   1357e:	22060b63          	beqz	a2,137b4 <memcpy+0x23e>
   13582:	8e2a                	mv	t3,a0
   13584:	a019                	j	1358a <memcpy+0x14>
   13586:	22060663          	beqz	a2,137b2 <memcpy+0x23c>
   1358a:	0005c703          	lbu	a4,0(a1) # ffffffff80000000 <__BSS_END__+0xffffffff7ffe62e8>
   1358e:	0585                	addi	a1,a1,1
   13590:	0035f793          	andi	a5,a1,3
   13594:	00ee0023          	sb	a4,0(t3) # 3b9ad000 <__BSS_END__+0x3b9932e8>
   13598:	167d                	addi	a2,a2,-1
   1359a:	0e05                	addi	t3,t3,1
   1359c:	f7ed                	bnez	a5,13586 <memcpy+0x10>
   1359e:	003e7693          	andi	a3,t3,3
   135a2:	87f2                	mv	a5,t3
   135a4:	20068963          	beqz	a3,137b6 <memcpy+0x240>
   135a8:	7139                	addi	sp,sp,-64
   135aa:	fc22                	sd	s0,56(sp)
   135ac:	f826                	sd	s1,48(sp)
   135ae:	f44a                	sd	s2,40(sp)
   135b0:	f04e                	sd	s3,32(sp)
   135b2:	ec52                	sd	s4,24(sp)
   135b4:	e856                	sd	s5,16(sp)
   135b6:	e45a                	sd	s6,8(sp)
   135b8:	e05e                	sd	s7,0(sp)
   135ba:	47fd                	li	a5,31
   135bc:	0ac7f763          	bgeu	a5,a2,1366a <memcpy+0xf4>
   135c0:	4709                	li	a4,2
   135c2:	0005c803          	lbu	a6,0(a1)
   135c6:	419c                	lw	a5,0(a1)
   135c8:	30e68f63          	beq	a3,a4,138e6 <memcpy+0x370>
   135cc:	470d                	li	a4,3
   135ce:	28e68863          	beq	a3,a4,1385e <memcpy+0x2e8>
   135d2:	0015c883          	lbu	a7,1(a1)
   135d6:	0025c683          	lbu	a3,2(a1)
   135da:	fec60713          	addi	a4,a2,-20
   135de:	ff077393          	andi	t2,a4,-16
   135e2:	058d                	addi	a1,a1,3
   135e4:	003e0413          	addi	s0,t3,3
   135e8:	01338913          	addi	s2,t2,19
   135ec:	00475493          	srli	s1,a4,0x4
   135f0:	010e0023          	sb	a6,0(t3)
   135f4:	011e00a3          	sb	a7,1(t3)
   135f8:	00de0123          	sb	a3,2(t3)
   135fc:	9972                	add	s2,s2,t3
   135fe:	832e                	mv	t1,a1
   13600:	8722                	mv	a4,s0
   13602:	00132883          	lw	a7,1(t1)
   13606:	00532803          	lw	a6,5(t1)
   1360a:	00932683          	lw	a3,9(t1)
   1360e:	0187de1b          	srliw	t3,a5,0x18
   13612:	00d32783          	lw	a5,13(t1)
   13616:	0088929b          	slliw	t0,a7,0x8
   1361a:	00881f9b          	slliw	t6,a6,0x8
   1361e:	00869f1b          	slliw	t5,a3,0x8
   13622:	0188d89b          	srliw	a7,a7,0x18
   13626:	0188581b          	srliw	a6,a6,0x18
   1362a:	0186d69b          	srliw	a3,a3,0x18
   1362e:	00879e9b          	slliw	t4,a5,0x8
   13632:	005e6e33          	or	t3,t3,t0
   13636:	01f8e8b3          	or	a7,a7,t6
   1363a:	01e86833          	or	a6,a6,t5
   1363e:	01d6e6b3          	or	a3,a3,t4
   13642:	01c72023          	sw	t3,0(a4) # 2000 <exit-0xe120>
   13646:	01172223          	sw	a7,4(a4)
   1364a:	01072423          	sw	a6,8(a4)
   1364e:	c754                	sw	a3,12(a4)
   13650:	0741                	addi	a4,a4,16
   13652:	0341                	addi	t1,t1,16
   13654:	fb2717e3          	bne	a4,s2,13602 <memcpy+0x8c>
   13658:	00148793          	addi	a5,s1,1
   1365c:	0792                	slli	a5,a5,0x4
   1365e:	1635                	addi	a2,a2,-19
   13660:	40760633          	sub	a2,a2,t2
   13664:	00f40e33          	add	t3,s0,a5
   13668:	95be                	add	a1,a1,a5
   1366a:	01067793          	andi	a5,a2,16
   1366e:	00867713          	andi	a4,a2,8
   13672:	00467813          	andi	a6,a2,4
   13676:	00267693          	andi	a3,a2,2
   1367a:	8a05                	andi	a2,a2,1
   1367c:	34078163          	beqz	a5,139be <memcpy+0x448>
   13680:	00e5c783          	lbu	a5,14(a1)
   13684:	0005cb83          	lbu	s7,0(a1)
   13688:	0015cb03          	lbu	s6,1(a1)
   1368c:	0025ca83          	lbu	s5,2(a1)
   13690:	0035ca03          	lbu	s4,3(a1)
   13694:	0045c983          	lbu	s3,4(a1)
   13698:	0055c903          	lbu	s2,5(a1)
   1369c:	0065c483          	lbu	s1,6(a1)
   136a0:	0075c403          	lbu	s0,7(a1)
   136a4:	0085c383          	lbu	t2,8(a1)
   136a8:	0095c283          	lbu	t0,9(a1)
   136ac:	00a5cf83          	lbu	t6,10(a1)
   136b0:	00b5cf03          	lbu	t5,11(a1)
   136b4:	00c5ce83          	lbu	t4,12(a1)
   136b8:	00d5c303          	lbu	t1,13(a1)
   136bc:	00f5c883          	lbu	a7,15(a1)
   136c0:	00fe0723          	sb	a5,14(t3)
   136c4:	017e0023          	sb	s7,0(t3)
   136c8:	016e00a3          	sb	s6,1(t3)
   136cc:	015e0123          	sb	s5,2(t3)
   136d0:	014e01a3          	sb	s4,3(t3)
   136d4:	013e0223          	sb	s3,4(t3)
   136d8:	012e02a3          	sb	s2,5(t3)
   136dc:	009e0323          	sb	s1,6(t3)
   136e0:	008e03a3          	sb	s0,7(t3)
   136e4:	007e0423          	sb	t2,8(t3)
   136e8:	005e04a3          	sb	t0,9(t3)
   136ec:	01fe0523          	sb	t6,10(t3)
   136f0:	01ee05a3          	sb	t5,11(t3)
   136f4:	01de0623          	sb	t4,12(t3)
   136f8:	006e06a3          	sb	t1,13(t3)
   136fc:	05c1                	addi	a1,a1,16
   136fe:	010e0793          	addi	a5,t3,16
   13702:	011e07a3          	sb	a7,15(t3)
   13706:	26070b63          	beqz	a4,1397c <memcpy+0x406>
   1370a:	0065c703          	lbu	a4,6(a1)
   1370e:	0005c283          	lbu	t0,0(a1)
   13712:	0015cf83          	lbu	t6,1(a1)
   13716:	0025cf03          	lbu	t5,2(a1)
   1371a:	0035ce83          	lbu	t4,3(a1)
   1371e:	0045ce03          	lbu	t3,4(a1)
   13722:	0055c303          	lbu	t1,5(a1)
   13726:	0075c883          	lbu	a7,7(a1)
   1372a:	00e78323          	sb	a4,6(a5)
   1372e:	00578023          	sb	t0,0(a5)
   13732:	01f780a3          	sb	t6,1(a5)
   13736:	01e78123          	sb	t5,2(a5)
   1373a:	01d781a3          	sb	t4,3(a5)
   1373e:	01c78223          	sb	t3,4(a5)
   13742:	006782a3          	sb	t1,5(a5)
   13746:	05a1                	addi	a1,a1,8
   13748:	00878713          	addi	a4,a5,8
   1374c:	011783a3          	sb	a7,7(a5)
   13750:	26080563          	beqz	a6,139ba <memcpy+0x444>
   13754:	0025c783          	lbu	a5,2(a1)
   13758:	0005c303          	lbu	t1,0(a1)
   1375c:	0015c883          	lbu	a7,1(a1)
   13760:	0035c803          	lbu	a6,3(a1)
   13764:	00f70123          	sb	a5,2(a4)
   13768:	00670023          	sb	t1,0(a4)
   1376c:	011700a3          	sb	a7,1(a4)
   13770:	0591                	addi	a1,a1,4
   13772:	00470793          	addi	a5,a4,4
   13776:	010701a3          	sb	a6,3(a4)
   1377a:	1e068f63          	beqz	a3,13978 <memcpy+0x402>
   1377e:	0005c703          	lbu	a4,0(a1)
   13782:	0015c683          	lbu	a3,1(a1)
   13786:	0589                	addi	a1,a1,2
   13788:	00e78023          	sb	a4,0(a5)
   1378c:	00d780a3          	sb	a3,1(a5)
   13790:	00278713          	addi	a4,a5,2
   13794:	c609                	beqz	a2,1379e <memcpy+0x228>
   13796:	0005c783          	lbu	a5,0(a1)
   1379a:	00f70023          	sb	a5,0(a4)
   1379e:	7462                	ld	s0,56(sp)
   137a0:	74c2                	ld	s1,48(sp)
   137a2:	7922                	ld	s2,40(sp)
   137a4:	7982                	ld	s3,32(sp)
   137a6:	6a62                	ld	s4,24(sp)
   137a8:	6ac2                	ld	s5,16(sp)
   137aa:	6b22                	ld	s6,8(sp)
   137ac:	6b82                	ld	s7,0(sp)
   137ae:	6121                	addi	sp,sp,64
   137b0:	8082                	ret
   137b2:	8082                	ret
   137b4:	8082                	ret
   137b6:	473d                	li	a4,15
   137b8:	04c77963          	bgeu	a4,a2,1380a <memcpy+0x294>
   137bc:	01c5e733          	or	a4,a1,t3
   137c0:	8b1d                	andi	a4,a4,7
   137c2:	ff060e93          	addi	t4,a2,-16
   137c6:	1a071f63          	bnez	a4,13984 <memcpy+0x40e>
   137ca:	010eb713          	sltiu	a4,t4,16
   137ce:	00174713          	xori	a4,a4,1
   137d2:	0ff77713          	zext.b	a4,a4
   137d6:	1a070763          	beqz	a4,13984 <memcpy+0x40e>
   137da:	004ede93          	srli	t4,t4,0x4
   137de:	001e8313          	addi	t1,t4,1
   137e2:	872e                	mv	a4,a1
   137e4:	00873883          	ld	a7,8(a4)
   137e8:	00073803          	ld	a6,0(a4)
   137ec:	0685                	addi	a3,a3,1
   137ee:	0117b423          	sd	a7,8(a5)
   137f2:	0107b023          	sd	a6,0(a5)
   137f6:	0741                	addi	a4,a4,16
   137f8:	07c1                	addi	a5,a5,16
   137fa:	fe66e5e3          	bltu	a3,t1,137e4 <memcpy+0x26e>
   137fe:	001e8793          	addi	a5,t4,1
   13802:	0792                	slli	a5,a5,0x4
   13804:	8a3d                	andi	a2,a2,15
   13806:	9e3e                	add	t3,t3,a5
   13808:	95be                	add	a1,a1,a5
   1380a:	00867693          	andi	a3,a2,8
   1380e:	00467713          	andi	a4,a2,4
   13812:	00267793          	andi	a5,a2,2
   13816:	8a05                	andi	a2,a2,1
   13818:	ca91                	beqz	a3,1382c <memcpy+0x2b6>
   1381a:	0005a803          	lw	a6,0(a1)
   1381e:	41d4                	lw	a3,4(a1)
   13820:	0e21                	addi	t3,t3,8
   13822:	05a1                	addi	a1,a1,8
   13824:	ff0e2c23          	sw	a6,-8(t3)
   13828:	fede2e23          	sw	a3,-4(t3)
   1382c:	c711                	beqz	a4,13838 <memcpy+0x2c2>
   1382e:	4198                	lw	a4,0(a1)
   13830:	0e11                	addi	t3,t3,4
   13832:	0591                	addi	a1,a1,4
   13834:	feee2e23          	sw	a4,-4(t3)
   13838:	18078563          	beqz	a5,139c2 <memcpy+0x44c>
   1383c:	0005c783          	lbu	a5,0(a1)
   13840:	0015c703          	lbu	a4,1(a1)
   13844:	0589                	addi	a1,a1,2
   13846:	00fe0023          	sb	a5,0(t3)
   1384a:	00ee00a3          	sb	a4,1(t3)
   1384e:	002e0793          	addi	a5,t3,2
   13852:	d22d                	beqz	a2,137b4 <memcpy+0x23e>
   13854:	0005c703          	lbu	a4,0(a1)
   13858:	00e78023          	sb	a4,0(a5)
   1385c:	8082                	ret
   1385e:	fec60713          	addi	a4,a2,-20
   13862:	ff077413          	andi	s0,a4,-16
   13866:	0585                	addi	a1,a1,1
   13868:	001e0493          	addi	s1,t3,1
   1386c:	01140393          	addi	t2,s0,17
   13870:	00475913          	srli	s2,a4,0x4
   13874:	010e0023          	sb	a6,0(t3)
   13878:	93f2                	add	t2,t2,t3
   1387a:	832e                	mv	t1,a1
   1387c:	8726                	mv	a4,s1
   1387e:	00332883          	lw	a7,3(t1)
   13882:	00732803          	lw	a6,7(t1)
   13886:	00b32683          	lw	a3,11(t1)
   1388a:	0087de1b          	srliw	t3,a5,0x8
   1388e:	00f32783          	lw	a5,15(t1)
   13892:	0188929b          	slliw	t0,a7,0x18
   13896:	01881f9b          	slliw	t6,a6,0x18
   1389a:	01869f1b          	slliw	t5,a3,0x18
   1389e:	0088d89b          	srliw	a7,a7,0x8
   138a2:	0088581b          	srliw	a6,a6,0x8
   138a6:	0086d69b          	srliw	a3,a3,0x8
   138aa:	01879e9b          	slliw	t4,a5,0x18
   138ae:	005e6e33          	or	t3,t3,t0
   138b2:	01f8e8b3          	or	a7,a7,t6
   138b6:	01e86833          	or	a6,a6,t5
   138ba:	01d6e6b3          	or	a3,a3,t4
   138be:	01c72023          	sw	t3,0(a4)
   138c2:	01172223          	sw	a7,4(a4)
   138c6:	01072423          	sw	a6,8(a4)
   138ca:	c754                	sw	a3,12(a4)
   138cc:	0741                	addi	a4,a4,16
   138ce:	0341                	addi	t1,t1,16
   138d0:	fa7717e3          	bne	a4,t2,1387e <memcpy+0x308>
   138d4:	00190793          	addi	a5,s2,1
   138d8:	0792                	slli	a5,a5,0x4
   138da:	163d                	addi	a2,a2,-17
   138dc:	8e01                	sub	a2,a2,s0
   138de:	00f48e33          	add	t3,s1,a5
   138e2:	95be                	add	a1,a1,a5
   138e4:	b359                	j	1366a <memcpy+0xf4>
   138e6:	0015c683          	lbu	a3,1(a1)
   138ea:	fec60713          	addi	a4,a2,-20
   138ee:	ff077393          	andi	t2,a4,-16
   138f2:	0589                	addi	a1,a1,2
   138f4:	002e0413          	addi	s0,t3,2
   138f8:	01238913          	addi	s2,t2,18
   138fc:	00475493          	srli	s1,a4,0x4
   13900:	010e0023          	sb	a6,0(t3)
   13904:	00de00a3          	sb	a3,1(t3)
   13908:	9972                	add	s2,s2,t3
   1390a:	832e                	mv	t1,a1
   1390c:	8722                	mv	a4,s0
   1390e:	00232883          	lw	a7,2(t1)
   13912:	00632803          	lw	a6,6(t1)
   13916:	00a32683          	lw	a3,10(t1)
   1391a:	0107de1b          	srliw	t3,a5,0x10
   1391e:	00e32783          	lw	a5,14(t1)
   13922:	0108929b          	slliw	t0,a7,0x10
   13926:	01081f9b          	slliw	t6,a6,0x10
   1392a:	01069f1b          	slliw	t5,a3,0x10
   1392e:	0108d89b          	srliw	a7,a7,0x10
   13932:	0108581b          	srliw	a6,a6,0x10
   13936:	0106d69b          	srliw	a3,a3,0x10
   1393a:	01079e9b          	slliw	t4,a5,0x10
   1393e:	005e6e33          	or	t3,t3,t0
   13942:	01f8e8b3          	or	a7,a7,t6
   13946:	01e86833          	or	a6,a6,t5
   1394a:	01d6e6b3          	or	a3,a3,t4
   1394e:	01c72023          	sw	t3,0(a4)
   13952:	01172223          	sw	a7,4(a4)
   13956:	01072423          	sw	a6,8(a4)
   1395a:	c754                	sw	a3,12(a4)
   1395c:	0741                	addi	a4,a4,16
   1395e:	0341                	addi	t1,t1,16
   13960:	fb2717e3          	bne	a4,s2,1390e <memcpy+0x398>
   13964:	00148793          	addi	a5,s1,1
   13968:	0792                	slli	a5,a5,0x4
   1396a:	1639                	addi	a2,a2,-18
   1396c:	40760633          	sub	a2,a2,t2
   13970:	00f40e33          	add	t3,s0,a5
   13974:	95be                	add	a1,a1,a5
   13976:	b9d5                	j	1366a <memcpy+0xf4>
   13978:	873e                	mv	a4,a5
   1397a:	bd29                	j	13794 <memcpy+0x21e>
   1397c:	873e                	mv	a4,a5
   1397e:	bbc9                	j	13750 <memcpy+0x1da>
   13980:	8e2a                	mv	t3,a0
   13982:	b931                	j	1359e <memcpy+0x28>
   13984:	004ede93          	srli	t4,t4,0x4
   13988:	001e8f13          	addi	t5,t4,1
   1398c:	0f12                	slli	t5,t5,0x4
   1398e:	9f2e                	add	t5,t5,a1
   13990:	87ae                	mv	a5,a1
   13992:	8772                	mv	a4,t3
   13994:	0007a303          	lw	t1,0(a5)
   13998:	0047a883          	lw	a7,4(a5)
   1399c:	0087a803          	lw	a6,8(a5)
   139a0:	47d4                	lw	a3,12(a5)
   139a2:	00672023          	sw	t1,0(a4)
   139a6:	01172223          	sw	a7,4(a4)
   139aa:	01072423          	sw	a6,8(a4)
   139ae:	c754                	sw	a3,12(a4)
   139b0:	07c1                	addi	a5,a5,16
   139b2:	0741                	addi	a4,a4,16
   139b4:	feff10e3          	bne	t5,a5,13994 <memcpy+0x41e>
   139b8:	b599                	j	137fe <memcpy+0x288>
   139ba:	87ba                	mv	a5,a4
   139bc:	bb7d                	j	1377a <memcpy+0x204>
   139be:	87f2                	mv	a5,t3
   139c0:	b399                	j	13706 <memcpy+0x190>
   139c2:	87f2                	mv	a5,t3
   139c4:	b579                	j	13852 <memcpy+0x2dc>

00000000000139c6 <memset>:
   139c6:	c679                	beqz	a2,13a94 <memset+0xce>
   139c8:	0ff5f793          	zext.b	a5,a1
   139cc:	00f50023          	sb	a5,0(a0)
   139d0:	00c50733          	add	a4,a0,a2
   139d4:	fef70fa3          	sb	a5,-1(a4)
   139d8:	4689                	li	a3,2
   139da:	0ac6fd63          	bgeu	a3,a2,13a94 <memset+0xce>
   139de:	00f500a3          	sb	a5,1(a0)
   139e2:	00f50123          	sb	a5,2(a0)
   139e6:	fef70f23          	sb	a5,-2(a4)
   139ea:	fef70ea3          	sb	a5,-3(a4)
   139ee:	4699                	li	a3,6
   139f0:	0ac6f263          	bgeu	a3,a2,13a94 <memset+0xce>
   139f4:	00f501a3          	sb	a5,3(a0)
   139f8:	fef70e23          	sb	a5,-4(a4)
   139fc:	46a1                	li	a3,8
   139fe:	08c6fb63          	bgeu	a3,a2,13a94 <memset+0xce>
   13a02:	0ff5f593          	zext.b	a1,a1
   13a06:	0085979b          	slliw	a5,a1,0x8
   13a0a:	40a00733          	neg	a4,a0
   13a0e:	8b0d                	andi	a4,a4,3
   13a10:	9fad                	addw	a5,a5,a1
   13a12:	8e19                	sub	a2,a2,a4
   13a14:	0107959b          	slliw	a1,a5,0x10
   13a18:	9fad                	addw	a5,a5,a1
   13a1a:	972a                	add	a4,a4,a0
   13a1c:	9a71                	andi	a2,a2,-4
   13a1e:	c31c                	sw	a5,0(a4)
   13a20:	00c705b3          	add	a1,a4,a2
   13a24:	fef5ae23          	sw	a5,-4(a1)
   13a28:	06c6f663          	bgeu	a3,a2,13a94 <memset+0xce>
   13a2c:	c35c                	sw	a5,4(a4)
   13a2e:	c71c                	sw	a5,8(a4)
   13a30:	fef5aa23          	sw	a5,-12(a1)
   13a34:	fef5ac23          	sw	a5,-8(a1)
   13a38:	46e1                	li	a3,24
   13a3a:	04c6fd63          	bgeu	a3,a2,13a94 <memset+0xce>
   13a3e:	00477813          	andi	a6,a4,4
   13a42:	c75c                	sw	a5,12(a4)
   13a44:	cb1c                	sw	a5,16(a4)
   13a46:	cb5c                	sw	a5,20(a4)
   13a48:	cf1c                	sw	a5,24(a4)
   13a4a:	0861                	addi	a6,a6,24
   13a4c:	02079893          	slli	a7,a5,0x20
   13a50:	02079693          	slli	a3,a5,0x20
   13a54:	0208d893          	srli	a7,a7,0x20
   13a58:	fef5a223          	sw	a5,-28(a1)
   13a5c:	fef5a423          	sw	a5,-24(a1)
   13a60:	fef5a623          	sw	a5,-20(a1)
   13a64:	fef5a823          	sw	a5,-16(a1)
   13a68:	41060633          	sub	a2,a2,a6
   13a6c:	47fd                	li	a5,31
   13a6e:	9742                	add	a4,a4,a6
   13a70:	0116e6b3          	or	a3,a3,a7
   13a74:	02c7f063          	bgeu	a5,a2,13a94 <memset+0xce>
   13a78:	1601                	addi	a2,a2,-32
   13a7a:	fe067793          	andi	a5,a2,-32
   13a7e:	02078793          	addi	a5,a5,32
   13a82:	97ba                	add	a5,a5,a4
   13a84:	e314                	sd	a3,0(a4)
   13a86:	e714                	sd	a3,8(a4)
   13a88:	eb14                	sd	a3,16(a4)
   13a8a:	ef14                	sd	a3,24(a4)
   13a8c:	02070713          	addi	a4,a4,32
   13a90:	fef71ae3          	bne	a4,a5,13a84 <memset+0xbe>
   13a94:	8082                	ret

0000000000013a96 <strnlen>:
   13a96:	1101                	addi	sp,sp,-32
   13a98:	e822                	sd	s0,16(sp)
   13a9a:	862e                	mv	a2,a1
   13a9c:	842e                	mv	s0,a1
   13a9e:	4581                	li	a1,0
   13aa0:	e426                	sd	s1,8(sp)
   13aa2:	ec06                	sd	ra,24(sp)
   13aa4:	84aa                	mv	s1,a0
   13aa6:	205000ef          	jal	ra,144aa <memchr>
   13aaa:	c519                	beqz	a0,13ab8 <strnlen+0x22>
   13aac:	60e2                	ld	ra,24(sp)
   13aae:	6442                	ld	s0,16(sp)
   13ab0:	8d05                	sub	a0,a0,s1
   13ab2:	64a2                	ld	s1,8(sp)
   13ab4:	6105                	addi	sp,sp,32
   13ab6:	8082                	ret
   13ab8:	60e2                	ld	ra,24(sp)
   13aba:	8522                	mv	a0,s0
   13abc:	6442                	ld	s0,16(sp)
   13abe:	64a2                	ld	s1,8(sp)
   13ac0:	6105                	addi	sp,sp,32
   13ac2:	8082                	ret

0000000000013ac4 <__lock>:
   13ac4:	b1318603          	lb	a2,-1261(gp) # 19313 <__libc+0x3>
   13ac8:	872a                	mv	a4,a0
   13aca:	c269                	beqz	a2,13b8c <__lock+0xc8>
   13acc:	800006b7          	lui	a3,0x80000
   13ad0:	4581                	li	a1,0
   13ad2:	0685                	addi	a3,a3,1
   13ad4:	160727af          	lr.w.aqrl	a5,(a4)
   13ad8:	00b79563          	bne	a5,a1,13ae2 <__lock+0x1e>
   13adc:	1ed7252f          	sc.w.aqrl	a0,a3,(a4)
   13ae0:	f975                	bnez	a0,13ad4 <__lock+0x10>
   13ae2:	2781                	sext.w	a5,a5
   13ae4:	00065463          	bgez	a2,13aec <__lock+0x28>
   13ae8:	b00189a3          	sb	zero,-1261(gp) # 19313 <__libc+0x3>
   13aec:	c3c5                	beqz	a5,13b8c <__lock+0xc8>
   13aee:	800006b7          	lui	a3,0x80000
   13af2:	45a9                	li	a1,10
   13af4:	fff6c813          	not	a6,a3
   13af8:	0016861b          	addiw	a2,a3,1
   13afc:	86be                	mv	a3,a5
   13afe:	0007d463          	bgez	a5,13b06 <__lock+0x42>
   13b02:	00f806bb          	addw	a3,a6,a5
   13b06:	00d6053b          	addw	a0,a2,a3
   13b0a:	160727af          	lr.w.aqrl	a5,(a4)
   13b0e:	00d79663          	bne	a5,a3,13b1a <__lock+0x56>
   13b12:	1ea728af          	sc.w.aqrl	a7,a0,(a4)
   13b16:	fe089ae3          	bnez	a7,13b0a <__lock+0x46>
   13b1a:	2781                	sext.w	a5,a5
   13b1c:	06f68863          	beq	a3,a5,13b8c <__lock+0xc8>
   13b20:	35fd                	addiw	a1,a1,-1
   13b22:	fde9                	bnez	a1,13afc <__lock+0x38>
   13b24:	431c                	lw	a5,0(a4)
   13b26:	0007861b          	sext.w	a2,a5
   13b2a:	2785                	addiw	a5,a5,1
   13b2c:	160726af          	lr.w.aqrl	a3,(a4)
   13b30:	00c69563          	bne	a3,a2,13b3a <__lock+0x76>
   13b34:	1ef725af          	sc.w.aqrl	a1,a5,(a4)
   13b38:	f9f5                	bnez	a1,13b2c <__lock+0x68>
   13b3a:	2681                	sext.w	a3,a3
   13b3c:	fed614e3          	bne	a2,a3,13b24 <__lock+0x60>
   13b40:	80000837          	lui	a6,0x80000
   13b44:	fda00313          	li	t1,-38
   13b48:	fff84e13          	not	t3,a6
   13b4c:	86be                	mv	a3,a5
   13b4e:	0207d363          	bgez	a5,13b74 <__lock+0xb0>
   13b52:	06200893          	li	a7,98
   13b56:	853a                	mv	a0,a4
   13b58:	08000593          	li	a1,128
   13b5c:	863e                	mv	a2,a5
   13b5e:	4681                	li	a3,0
   13b60:	00000073          	ecall
   13b64:	00651663          	bne	a0,t1,13b70 <__lock+0xac>
   13b68:	853a                	mv	a0,a4
   13b6a:	4581                	li	a1,0
   13b6c:	00000073          	ecall
   13b70:	00fe06bb          	addw	a3,t3,a5
   13b74:	00d8063b          	addw	a2,a6,a3
   13b78:	160727af          	lr.w.aqrl	a5,(a4)
   13b7c:	00d79563          	bne	a5,a3,13b86 <__lock+0xc2>
   13b80:	1ec725af          	sc.w.aqrl	a1,a2,(a4)
   13b84:	f9f5                	bnez	a1,13b78 <__lock+0xb4>
   13b86:	2781                	sext.w	a5,a5
   13b88:	fcf692e3          	bne	a3,a5,13b4c <__lock+0x88>
   13b8c:	8082                	ret

0000000000013b8e <__unlock>:
   13b8e:	4118                	lw	a4,0(a0)
   13b90:	87aa                	mv	a5,a0
   13b92:	04075a63          	bgez	a4,13be6 <__unlock+0x58>
   13b96:	800005b7          	lui	a1,0x80000
   13b9a:	fff5c593          	not	a1,a1
   13b9e:	4398                	lw	a4,0(a5)
   13ba0:	0007069b          	sext.w	a3,a4
   13ba4:	9f2d                	addw	a4,a4,a1
   13ba6:	1607a62f          	lr.w.aqrl	a2,(a5)
   13baa:	00d61563          	bne	a2,a3,13bb4 <__unlock+0x26>
   13bae:	1ee7a52f          	sc.w.aqrl	a0,a4,(a5)
   13bb2:	f975                	bnez	a0,13ba6 <__unlock+0x18>
   13bb4:	0006071b          	sext.w	a4,a2
   13bb8:	fee693e3          	bne	a3,a4,13b9e <__unlock+0x10>
   13bbc:	80000737          	lui	a4,0x80000
   13bc0:	0705                	addi	a4,a4,1
   13bc2:	02e68263          	beq	a3,a4,13be6 <__unlock+0x58>
   13bc6:	06200893          	li	a7,98
   13bca:	853e                	mv	a0,a5
   13bcc:	08100593          	li	a1,129
   13bd0:	4605                	li	a2,1
   13bd2:	00000073          	ecall
   13bd6:	fda00713          	li	a4,-38
   13bda:	00e51663          	bne	a0,a4,13be6 <__unlock+0x58>
   13bde:	853e                	mv	a0,a5
   13be0:	4585                	li	a1,1
   13be2:	00000073          	ecall
   13be6:	8082                	ret

0000000000013be8 <__init_tp>:
   13be8:	1141                	addi	sp,sp,-16
   13bea:	e022                	sd	s0,0(sp)
   13bec:	e406                	sd	ra,8(sp)
   13bee:	842a                	mv	s0,a0
   13bf0:	e108                	sd	a0,0(a0)
   13bf2:	0c850513          	addi	a0,a0,200
   13bf6:	143000ef          	jal	ra,14538 <__set_thread_area>
   13bfa:	02054f63          	bltz	a0,13c38 <__init_tp+0x50>
   13bfe:	e501                	bnez	a0,13c06 <__init_tp+0x1e>
   13c00:	4785                	li	a5,1
   13c02:	b0f18823          	sb	a5,-1264(gp) # 19310 <__libc>
   13c06:	4789                	li	a5,2
   13c08:	d41c                	sw	a5,40(s0)
   13c0a:	06000893          	li	a7,96
   13c0e:	37018513          	addi	a0,gp,880 # 19b70 <__thread_list_lock>
   13c12:	00000073          	ecall
   13c16:	b4818793          	addi	a5,gp,-1208 # 19348 <__libc+0x38>
   13c1a:	ec5c                	sd	a5,152(s0)
   13c1c:	07840793          	addi	a5,s0,120
   13c20:	fc3c                	sd	a5,120(s0)
   13c22:	b001b783          	ld	a5,-1280(gp) # 19300 <__sysinfo>
   13c26:	d008                	sw	a0,32(s0)
   13c28:	ec1c                	sd	a5,24(s0)
   13c2a:	e400                	sd	s0,8(s0)
   13c2c:	e800                	sd	s0,16(s0)
   13c2e:	4501                	li	a0,0
   13c30:	60a2                	ld	ra,8(sp)
   13c32:	6402                	ld	s0,0(sp)
   13c34:	0141                	addi	sp,sp,16
   13c36:	8082                	ret
   13c38:	557d                	li	a0,-1
   13c3a:	bfdd                	j	13c30 <__init_tp+0x48>

0000000000013c3c <__copy_tls>:
   13c3c:	7139                	addi	sp,sp,-64
   13c3e:	ec4e                	sd	s3,24(sp)
   13c40:	b1018993          	addi	s3,gp,-1264 # 19310 <__libc>
   13c44:	0289b783          	ld	a5,40(s3)
   13c48:	f426                	sd	s1,40(sp)
   13c4a:	0189b483          	ld	s1,24(s3)
   13c4e:	078e                	slli	a5,a5,0x3
   13c50:	f3800713          	li	a4,-200
   13c54:	14e1                	addi	s1,s1,-8
   13c56:	8c9d                	sub	s1,s1,a5
   13c58:	0209b783          	ld	a5,32(s3)
   13c5c:	8f09                	sub	a4,a4,a0
   13c5e:	f04a                	sd	s2,32(sp)
   13c60:	17fd                	addi	a5,a5,-1
   13c62:	8ff9                	and	a5,a5,a4
   13c64:	0109b903          	ld	s2,16(s3)
   13c68:	f822                	sd	s0,48(sp)
   13c6a:	e456                	sd	s5,8(sp)
   13c6c:	94aa                	add	s1,s1,a0
   13c6e:	00f50433          	add	s0,a0,a5
   13c72:	6a85                	lui	s5,0x1
   13c74:	e852                	sd	s4,16(sp)
   13c76:	e05a                	sd	s6,0(sp)
   13c78:	fc06                	sd	ra,56(sp)
   13c7a:	0c840b13          	addi	s6,s0,200
   13c7e:	00848a13          	addi	s4,s1,8
   13c82:	800a8a93          	addi	s5,s5,-2048 # 800 <exit-0xf920>
   13c86:	02091163          	bnez	s2,13ca8 <__copy_tls+0x6c>
   13c8a:	0289b783          	ld	a5,40(s3)
   13c8e:	70e2                	ld	ra,56(sp)
   13c90:	8522                	mv	a0,s0
   13c92:	e09c                	sd	a5,0(s1)
   13c94:	e064                	sd	s1,192(s0)
   13c96:	7442                	ld	s0,48(sp)
   13c98:	74a2                	ld	s1,40(sp)
   13c9a:	7902                	ld	s2,32(sp)
   13c9c:	69e2                	ld	s3,24(sp)
   13c9e:	6a42                	ld	s4,16(sp)
   13ca0:	6aa2                	ld	s5,8(sp)
   13ca2:	6b02                	ld	s6,0(sp)
   13ca4:	6121                	addi	sp,sp,64
   13ca6:	8082                	ret
   13ca8:	02893783          	ld	a5,40(s2)
   13cac:	00893583          	ld	a1,8(s2)
   13cb0:	0a21                	addi	s4,s4,8
   13cb2:	97da                	add	a5,a5,s6
   13cb4:	97d6                	add	a5,a5,s5
   13cb6:	fefa3c23          	sd	a5,-8(s4)
   13cba:	02893503          	ld	a0,40(s2)
   13cbe:	01093603          	ld	a2,16(s2)
   13cc2:	955a                	add	a0,a0,s6
   13cc4:	8b3ff0ef          	jal	ra,13576 <memcpy>
   13cc8:	00093903          	ld	s2,0(s2)
   13ccc:	bf6d                	j	13c86 <__copy_tls+0x4a>

0000000000013cce <__init_tls>:
   13cce:	01853e83          	ld	t4,24(a0)
   13cd2:	9e418313          	addi	t1,gp,-1564 # 191e4 <__default_stacksize>
   13cd6:	02853803          	ld	a6,40(a0)
   13cda:	00032583          	lw	a1,0(t1)
   13cde:	1141                	addi	sp,sp,-16
   13ce0:	6474e8b7          	lui	a7,0x6474e
   13ce4:	e406                	sd	ra,8(sp)
   13ce6:	e022                	sd	s0,0(sp)
   13ce8:	87f6                	mv	a5,t4
   13cea:	4e01                	li	t3,0
   13cec:	4701                	li	a4,0
   13cee:	4681                	li	a3,0
   13cf0:	4f99                	li	t6,6
   13cf2:	4289                	li	t0,2
   13cf4:	00005f17          	auipc	t5,0x5
   13cf8:	50cf3f03          	ld	t5,1292(t5) # 19200 <_GLOBAL_OFFSET_TABLE_+0x8>
   13cfc:	439d                	li	t2,7
   13cfe:	55188893          	addi	a7,a7,1361 # 6474e551 <__BSS_END__+0x64734839>
   13d02:	008000b7          	lui	ra,0x800
   13d06:	08081c63          	bnez	a6,13d9e <__init_tls+0xd0>
   13d0a:	000e0463          	beqz	t3,13d12 <__init_tls+0x44>
   13d0e:	00b32023          	sw	a1,0(t1)
   13d12:	4c818793          	addi	a5,gp,1224 # 19cc8 <main_tls>
   13d16:	b1018613          	addi	a2,gp,-1264 # 19310 <__libc>
   13d1a:	ce89                	beqz	a3,13d34 <__init_tls+0x66>
   13d1c:	6a8c                	ld	a1,16(a3)
   13d1e:	ea1c                	sd	a5,16(a2)
   13d20:	972e                	add	a4,a4,a1
   13d22:	e798                	sd	a4,8(a5)
   13d24:	7298                	ld	a4,32(a3)
   13d26:	eb98                	sd	a4,16(a5)
   13d28:	7698                	ld	a4,40(a3)
   13d2a:	ef98                	sd	a4,24(a5)
   13d2c:	7a98                	ld	a4,48(a3)
   13d2e:	f398                	sd	a4,32(a5)
   13d30:	4705                	li	a4,1
   13d32:	f618                	sd	a4,40(a2)
   13d34:	0187b803          	ld	a6,24(a5)
   13d38:	6794                	ld	a3,8(a5)
   13d3a:	738c                	ld	a1,32(a5)
   13d3c:	00d80733          	add	a4,a6,a3
   13d40:	fff58513          	addi	a0,a1,-1 # ffffffff7fffffff <__BSS_END__+0xffffffff7ffe62e7>
   13d44:	40e00733          	neg	a4,a4
   13d48:	8f69                	and	a4,a4,a0
   13d4a:	8ee9                	and	a3,a3,a0
   13d4c:	9742                	add	a4,a4,a6
   13d4e:	ef98                	sd	a4,24(a5)
   13d50:	f794                	sd	a3,40(a5)
   13d52:	451d                	li	a0,7
   13d54:	00b56463          	bltu	a0,a1,13d5c <__init_tls+0x8e>
   13d58:	45a1                	li	a1,8
   13d5a:	f38c                	sd	a1,32(a5)
   13d5c:	739c                	ld	a5,32(a5)
   13d5e:	37818513          	addi	a0,gp,888 # 19b78 <builtin_tls>
   13d62:	0df78593          	addi	a1,a5,223
   13d66:	95b6                	add	a1,a1,a3
   13d68:	95ba                	add	a1,a1,a4
   13d6a:	99e1                	andi	a1,a1,-8
   13d6c:	f21c                	sd	a5,32(a2)
   13d6e:	ee0c                	sd	a1,24(a2)
   13d70:	15000793          	li	a5,336
   13d74:	00b7fc63          	bgeu	a5,a1,13d8c <__init_tls+0xbe>
   13d78:	0de00893          	li	a7,222
   13d7c:	4501                	li	a0,0
   13d7e:	460d                	li	a2,3
   13d80:	02200693          	li	a3,34
   13d84:	577d                	li	a4,-1
   13d86:	4781                	li	a5,0
   13d88:	00000073          	ecall
   13d8c:	eb1ff0ef          	jal	ra,13c3c <__copy_tls>
   13d90:	e59ff0ef          	jal	ra,13be8 <__init_tp>
   13d94:	04055b63          	bgez	a0,13dea <__init_tls+0x11c>
   13d98:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   13d9c:	9002                	ebreak
   13d9e:	4390                	lw	a2,0(a5)
   13da0:	01f61963          	bne	a2,t6,13db2 <__init_tls+0xe4>
   13da4:	6b98                	ld	a4,16(a5)
   13da6:	40ee8733          	sub	a4,t4,a4
   13daa:	7110                	ld	a2,32(a0)
   13dac:	187d                	addi	a6,a6,-1
   13dae:	97b2                	add	a5,a5,a2
   13db0:	bf99                	j	13d06 <__init_tls+0x38>
   13db2:	02560463          	beq	a2,t0,13dda <__init_tls+0x10c>
   13db6:	02760863          	beq	a2,t2,13de6 <__init_tls+0x118>
   13dba:	ff1618e3          	bne	a2,a7,13daa <__init_tls+0xdc>
   13dbe:	7790                	ld	a2,40(a5)
   13dc0:	02059413          	slli	s0,a1,0x20
   13dc4:	9001                	srli	s0,s0,0x20
   13dc6:	fec472e3          	bgeu	s0,a2,13daa <__init_tls+0xdc>
   13dca:	00c0f463          	bgeu	ra,a2,13dd2 <__init_tls+0x104>
   13dce:	00800637          	lui	a2,0x800
   13dd2:	0006059b          	sext.w	a1,a2
   13dd6:	4e05                	li	t3,1
   13dd8:	bfc9                	j	13daa <__init_tls+0xdc>
   13dda:	fc0f08e3          	beqz	t5,13daa <__init_tls+0xdc>
   13dde:	6b98                	ld	a4,16(a5)
   13de0:	40ef0733          	sub	a4,t5,a4
   13de4:	b7d9                	j	13daa <__init_tls+0xdc>
   13de6:	86be                	mv	a3,a5
   13de8:	b7c9                	j	13daa <__init_tls+0xdc>
   13dea:	60a2                	ld	ra,8(sp)
   13dec:	6402                	ld	s0,0(sp)
   13dee:	0141                	addi	sp,sp,16
   13df0:	8082                	ret

0000000000013df2 <__errno_location>:
   13df2:	8512                	mv	a0,tp
   13df4:	f5c50513          	addi	a0,a0,-164
   13df8:	8082                	ret

0000000000013dfa <__strerror_l>:
   13dfa:	08300793          	li	a5,131
   13dfe:	00a7f363          	bgeu	a5,a0,13e04 <__strerror_l+0xa>
   13e02:	4501                	li	a0,0
   13e04:	0506                	slli	a0,a0,0x1
   13e06:	00003797          	auipc	a5,0x3
   13e0a:	d6a78793          	addi	a5,a5,-662 # 16b70 <errmsgidx>
   13e0e:	97aa                	add	a5,a5,a0
   13e10:	0007d783          	lhu	a5,0(a5)
   13e14:	758c                	ld	a1,40(a1)
   13e16:	00003517          	auipc	a0,0x3
   13e1a:	e6250513          	addi	a0,a0,-414 # 16c78 <errmsgstr>
   13e1e:	953e                	add	a0,a0,a5
   13e20:	a869                	j	13eba <__lctrans>

0000000000013e22 <strerror>:
   13e22:	8792                	mv	a5,tp
   13e24:	fd07b583          	ld	a1,-48(a5)
   13e28:	bfc9                	j	13dfa <__strerror_l>

0000000000013e2a <_Exit>:
   13e2a:	87aa                	mv	a5,a0
   13e2c:	05e00893          	li	a7,94
   13e30:	00000073          	ecall
   13e34:	05d00893          	li	a7,93
   13e38:	853e                	mv	a0,a5
   13e3a:	bfdd                	j	13e30 <_Exit+0x6>

0000000000013e3c <abort>:
   13e3c:	7139                	addi	sp,sp,-64
   13e3e:	4519                	li	a0,6
   13e40:	fc06                	sd	ra,56(sp)
   13e42:	3a4000ef          	jal	ra,141e6 <raise>
   13e46:	4501                	li	a0,0
   13e48:	35c000ef          	jal	ra,141a4 <__block_all_sigs>
   13e4c:	4f818513          	addi	a0,gp,1272 # 19cf8 <__abort_lock>
   13e50:	c75ff0ef          	jal	ra,13ac4 <__lock>
   13e54:	08600893          	li	a7,134
   13e58:	e802                	sd	zero,16(sp)
   13e5a:	ec02                	sd	zero,24(sp)
   13e5c:	f002                	sd	zero,32(sp)
   13e5e:	f402                	sd	zero,40(sp)
   13e60:	4519                	li	a0,6
   13e62:	080c                	addi	a1,sp,16
   13e64:	4601                	li	a2,0
   13e66:	46a1                	li	a3,8
   13e68:	00000073          	ecall
   13e6c:	8792                	mv	a5,tp
   13e6e:	08200893          	li	a7,130
   13e72:	f587a503          	lw	a0,-168(a5)
   13e76:	4599                	li	a1,6
   13e78:	00000073          	ecall
   13e7c:	02000793          	li	a5,32
   13e80:	e43e                	sd	a5,8(sp)
   13e82:	08700893          	li	a7,135
   13e86:	4505                	li	a0,1
   13e88:	002c                	addi	a1,sp,8
   13e8a:	00000073          	ecall
   13e8e:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   13e92:	9002                	ebreak

0000000000013e94 <__syscall_ret>:
   13e94:	1141                	addi	sp,sp,-16
   13e96:	e022                	sd	s0,0(sp)
   13e98:	e406                	sd	ra,8(sp)
   13e9a:	77fd                	lui	a5,0xfffff
   13e9c:	842a                	mv	s0,a0
   13e9e:	00a7e663          	bltu	a5,a0,13eaa <__syscall_ret+0x16>
   13ea2:	60a2                	ld	ra,8(sp)
   13ea4:	6402                	ld	s0,0(sp)
   13ea6:	0141                	addi	sp,sp,16
   13ea8:	8082                	ret
   13eaa:	f49ff0ef          	jal	ra,13df2 <__errno_location>
   13eae:	4080043b          	negw	s0,s0
   13eb2:	c100                	sw	s0,0(a0)
   13eb4:	557d                	li	a0,-1
   13eb6:	b7f5                	j	13ea2 <__syscall_ret+0xe>

0000000000013eb8 <__lctrans_impl>:
   13eb8:	8082                	ret

0000000000013eba <__lctrans>:
   13eba:	bffd                	j	13eb8 <__lctrans_impl>

0000000000013ebc <__lctrans_cur>:
   13ebc:	8792                	mv	a5,tp
   13ebe:	fd07b783          	ld	a5,-48(a5) # ffffffffffffefd0 <__BSS_END__+0xfffffffffffe52b8>
   13ec2:	778c                	ld	a1,40(a5)
   13ec4:	bfd5                	j	13eb8 <__lctrans_impl>

0000000000013ec6 <set_size>:
   13ec6:	40a587b3          	sub	a5,a1,a0
   13eca:	9f91                	subw	a5,a5,a2
   13ecc:	cf91                	beqz	a5,13ee8 <set_size+0x22>
   13ece:	40f0073b          	negw	a4,a5
   13ed2:	972e                	add	a4,a4,a1
   13ed4:	00070023          	sb	zero,0(a4) # ffffffff80000000 <__BSS_END__+0xffffffff7ffe62e8>
   13ed8:	4711                	li	a4,4
   13eda:	00f75763          	bge	a4,a5,13ee8 <set_size+0x22>
   13ede:	fef5ae23          	sw	a5,-4(a1)
   13ee2:	fe058da3          	sb	zero,-5(a1)
   13ee6:	4795                	li	a5,5
   13ee8:	ffd54703          	lbu	a4,-3(a0)
   13eec:	0057979b          	slliw	a5,a5,0x5
   13ef0:	8b7d                	andi	a4,a4,31
   13ef2:	9fb9                	addw	a5,a5,a4
   13ef4:	fef50ea3          	sb	a5,-3(a0)
   13ef8:	8082                	ret

0000000000013efa <aligned_alloc>:
   13efa:	7179                	addi	sp,sp,-48
   13efc:	40a007b3          	neg	a5,a0
   13f00:	f406                	sd	ra,40(sp)
   13f02:	f022                	sd	s0,32(sp)
   13f04:	ec26                	sd	s1,24(sp)
   13f06:	8fe9                	and	a5,a5,a0
   13f08:	00a78c63          	beq	a5,a0,13f20 <aligned_alloc+0x26>
   13f0c:	ee7ff0ef          	jal	ra,13df2 <__errno_location>
   13f10:	47d9                	li	a5,22
   13f12:	c11c                	sw	a5,0(a0)
   13f14:	4501                	li	a0,0
   13f16:	70a2                	ld	ra,40(sp)
   13f18:	7402                	ld	s0,32(sp)
   13f1a:	64e2                	ld	s1,24(sp)
   13f1c:	6145                	addi	sp,sp,48
   13f1e:	8082                	ret
   13f20:	fff7c713          	not	a4,a5
   13f24:	862e                	mv	a2,a1
   13f26:	00b76663          	bltu	a4,a1,13f32 <aligned_alloc+0x38>
   13f2a:	577d                	li	a4,-1
   13f2c:	8375                	srli	a4,a4,0x1d
   13f2e:	00f77663          	bgeu	a4,a5,13f3a <aligned_alloc+0x40>
   13f32:	ec1ff0ef          	jal	ra,13df2 <__errno_location>
   13f36:	47b1                	li	a5,12
   13f38:	bfe9                	j	13f12 <aligned_alloc+0x18>
   13f3a:	f501a783          	lw	a5,-176(gp) # 19750 <__malloc_replaced>
   13f3e:	842a                	mv	s0,a0
   13f40:	c781                	beqz	a5,13f48 <aligned_alloc+0x4e>
   13f42:	f4c1a783          	lw	a5,-180(gp) # 1974c <__aligned_alloc_replaced>
   13f46:	d7f5                	beqz	a5,13f32 <aligned_alloc+0x38>
   13f48:	47c1                	li	a5,16
   13f4a:	00f47363          	bgeu	s0,a5,13f50 <aligned_alloc+0x56>
   13f4e:	4441                	li	s0,16
   13f50:	ff060513          	addi	a0,a2,-16 # 7ffff0 <__BSS_END__+0x7e62d8>
   13f54:	9522                	add	a0,a0,s0
   13f56:	e432                	sd	a2,8(sp)
   13f58:	aabfd0ef          	jal	ra,11a02 <__libc_malloc_impl>
   13f5c:	dd4d                	beqz	a0,13f16 <aligned_alloc+0x1c>
   13f5e:	00f57793          	andi	a5,a0,15
   13f62:	6622                	ld	a2,8(sp)
   13f64:	c781                	beqz	a5,13f6c <aligned_alloc+0x72>
   13f66:	00000023          	sb	zero,0(zero) # 0 <exit-0x10120>
   13f6a:	9002                	ebreak
   13f6c:	ffd54683          	lbu	a3,-3(a0)
   13f70:	ffc54783          	lbu	a5,-4(a0)
   13f74:	ffe55883          	lhu	a7,-2(a0)
   13f78:	01f6f313          	andi	t1,a3,31
   13f7c:	869a                	mv	a3,t1
   13f7e:	cb81                	beqz	a5,13f8e <aligned_alloc+0x94>
   13f80:	fe0893e3          	bnez	a7,13f66 <aligned_alloc+0x6c>
   13f84:	ff852883          	lw	a7,-8(a0)
   13f88:	67c1                	lui	a5,0x10
   13f8a:	fcf8cee3          	blt	a7,a5,13f66 <aligned_alloc+0x6c>
   13f8e:	0048979b          	slliw	a5,a7,0x4
   13f92:	40f507b3          	sub	a5,a0,a5
   13f96:	ff07b583          	ld	a1,-16(a5) # fff0 <exit-0x130>
   13f9a:	17c1                	addi	a5,a5,-16
   13f9c:	6998                	ld	a4,16(a1)
   13f9e:	fce794e3          	bne	a5,a4,13f66 <aligned_alloc+0x6c>
   13fa2:	719c                	ld	a5,32(a1)
   13fa4:	01f7f813          	andi	a6,a5,31
   13fa8:	fad84fe3          	blt	a6,a3,13f66 <aligned_alloc+0x6c>
   13fac:	0185a803          	lw	a6,24(a1)
   13fb0:	00d8583b          	srlw	a6,a6,a3
   13fb4:	00187813          	andi	a6,a6,1
   13fb8:	fa0817e3          	bnez	a6,13f66 <aligned_alloc+0x6c>
   13fbc:	01c5a803          	lw	a6,28(a1)
   13fc0:	00d8583b          	srlw	a6,a6,a3
   13fc4:	00187813          	andi	a6,a6,1
   13fc8:	f8081fe3          	bnez	a6,13f66 <aligned_alloc+0x6c>
   13fcc:	787d                	lui	a6,0xfffff
   13fce:	0105f5b3          	and	a1,a1,a6
   13fd2:	0005b803          	ld	a6,0(a1)
   13fd6:	00005597          	auipc	a1,0x5
   13fda:	3d25b583          	ld	a1,978(a1) # 193a8 <__malloc_context>
   13fde:	f8b814e3          	bne	a6,a1,13f66 <aligned_alloc+0x6c>
   13fe2:	0067d813          	srli	a6,a5,0x6
   13fe6:	03f87813          	andi	a6,a6,63
   13fea:	02f00593          	li	a1,47
   13fee:	0705ea63          	bltu	a1,a6,14062 <aligned_alloc+0x168>
   13ff2:	00181e13          	slli	t3,a6,0x1
   13ff6:	00002597          	auipc	a1,0x2
   13ffa:	6d258593          	addi	a1,a1,1746 # 166c8 <__malloc_size_classes>
   13ffe:	95f2                	add	a1,a1,t3
   14000:	0005d583          	lhu	a1,0(a1)
   14004:	02b68e3b          	mulw	t3,a3,a1
   14008:	f5c8cfe3          	blt	a7,t3,13f66 <aligned_alloc+0x6c>
   1400c:	01c585bb          	addw	a1,a1,t3
   14010:	f4b8dbe3          	bge	a7,a1,13f66 <aligned_alloc+0x6c>
   14014:	75fd                	lui	a1,0xfffff
   14016:	8dfd                	and	a1,a1,a5
   14018:	c599                	beqz	a1,14026 <aligned_alloc+0x12c>
   1401a:	00c7d693          	srli	a3,a5,0xc
   1401e:	06a2                	slli	a3,a3,0x8
   14020:	16fd                	addi	a3,a3,-1
   14022:	f516e2e3          	bltu	a3,a7,13f66 <aligned_alloc+0x6c>
   14026:	01f7f693          	andi	a3,a5,31
   1402a:	e6a1                	bnez	a3,14072 <aligned_alloc+0x178>
   1402c:	c1b9                	beqz	a1,14072 <aligned_alloc+0x178>
   1402e:	83b1                	srli	a5,a5,0xc
   14030:	07b2                	slli	a5,a5,0xc
   14032:	17c1                	addi	a5,a5,-16
   14034:	00130693          	addi	a3,t1,1
   14038:	02f304b3          	mul	s1,t1,a5
   1403c:	0741                	addi	a4,a4,16
   1403e:	02f687b3          	mul	a5,a3,a5
   14042:	fff40693          	addi	a3,s0,-1
   14046:	94ba                	add	s1,s1,a4
   14048:	17f1                	addi	a5,a5,-4
   1404a:	00f705b3          	add	a1,a4,a5
   1404e:	40a007b3          	neg	a5,a0
   14052:	00d7f433          	and	s0,a5,a3
   14056:	e80d                	bnez	s0,14088 <aligned_alloc+0x18e>
   14058:	e42a                	sd	a0,8(sp)
   1405a:	e6dff0ef          	jal	ra,13ec6 <set_size>
   1405e:	6522                	ld	a0,8(sp)
   14060:	bd5d                	j	13f16 <aligned_alloc+0x1c>
   14062:	6685                	lui	a3,0x1
   14064:	fc068693          	addi	a3,a3,-64 # fc0 <exit-0xf160>
   14068:	00d7f5b3          	and	a1,a5,a3
   1406c:	eed59de3          	bne	a1,a3,13f66 <aligned_alloc+0x6c>
   14070:	b755                	j	14014 <aligned_alloc+0x11a>
   14072:	0806                	slli	a6,a6,0x1
   14074:	00002797          	auipc	a5,0x2
   14078:	65478793          	addi	a5,a5,1620 # 166c8 <__malloc_size_classes>
   1407c:	97c2                	add	a5,a5,a6
   1407e:	0007d783          	lhu	a5,0(a5)
   14082:	0047979b          	slliw	a5,a5,0x4
   14086:	b77d                	j	14034 <aligned_alloc+0x13a>
   14088:	9522                	add	a0,a0,s0
   1408a:	40e50733          	sub	a4,a0,a4
   1408e:	8311                	srli	a4,a4,0x4
   14090:	0007079b          	sext.w	a5,a4
   14094:	66c1                	lui	a3,0x10
   14096:	02d7f663          	bgeu	a5,a3,140c2 <aligned_alloc+0x1c8>
   1409a:	fee51f23          	sh	a4,-2(a0)
   1409e:	4781                	li	a5,0
   140a0:	fef50e23          	sb	a5,-4(a0)
   140a4:	fe650ea3          	sb	t1,-3(a0)
   140a8:	e42a                	sd	a0,8(sp)
   140aa:	e1dff0ef          	jal	ra,13ec6 <set_size>
   140ae:	6522                	ld	a0,8(sp)
   140b0:	409507b3          	sub	a5,a0,s1
   140b4:	8391                	srli	a5,a5,0x4
   140b6:	fef49f23          	sh	a5,-2(s1)
   140ba:	5781                	li	a5,-32
   140bc:	fef48ea3          	sb	a5,-3(s1)
   140c0:	bd99                	j	13f16 <aligned_alloc+0x1c>
   140c2:	fef52c23          	sw	a5,-8(a0)
   140c6:	fe051f23          	sh	zero,-2(a0)
   140ca:	4785                	li	a5,1
   140cc:	bfd1                	j	140a0 <aligned_alloc+0x1a6>

00000000000140ce <__fpclassifyl>:
   140ce:	6721                	lui	a4,0x8
   140d0:	0305d693          	srli	a3,a1,0x30
   140d4:	177d                	addi	a4,a4,-1
   140d6:	05c2                	slli	a1,a1,0x10
   140d8:	8ef9                	and	a3,a3,a4
   140da:	87aa                	mv	a5,a0
   140dc:	81c1                	srli	a1,a1,0x10
   140de:	e691                	bnez	a3,140ea <__fpclassifyl+0x1c>
   140e0:	8dc9                	or	a1,a1,a0
   140e2:	00b03533          	snez	a0,a1
   140e6:	0509                	addi	a0,a0,2
   140e8:	8082                	ret
   140ea:	4511                	li	a0,4
   140ec:	00e69563          	bne	a3,a4,140f6 <__fpclassifyl+0x28>
   140f0:	8ddd                	or	a1,a1,a5
   140f2:	0015b513          	seqz	a0,a1
   140f6:	8082                	ret

00000000000140f8 <__signbitl>:
   140f8:	03f5d513          	srli	a0,a1,0x3f
   140fc:	8082                	ret

00000000000140fe <frexpl>:
   140fe:	6721                	lui	a4,0x8
   14100:	1101                	addi	sp,sp,-32
   14102:	0305d793          	srli	a5,a1,0x30
   14106:	177d                	addi	a4,a4,-1
   14108:	e822                	sd	s0,16(sp)
   1410a:	e426                	sd	s1,8(sp)
   1410c:	e04a                	sd	s2,0(sp)
   1410e:	ec06                	sd	ra,24(sp)
   14110:	8932                	mv	s2,a2
   14112:	00e7f633          	and	a2,a5,a4
   14116:	84aa                	mv	s1,a0
   14118:	842e                	mv	s0,a1
   1411a:	e629                	bnez	a2,14164 <frexpl+0x66>
   1411c:	4681                	li	a3,0
   1411e:	7db000ef          	jal	ra,150f8 <__eqtf2>
   14122:	cd15                	beqz	a0,1415e <frexpl+0x60>
   14124:	00003797          	auipc	a5,0x3
   14128:	27c78793          	addi	a5,a5,636 # 173a0 <errmsgstr+0x728>
   1412c:	6390                	ld	a2,0(a5)
   1412e:	6794                	ld	a3,8(a5)
   14130:	8526                	mv	a0,s1
   14132:	85a2                	mv	a1,s0
   14134:	052010ef          	jal	ra,15186 <__multf3>
   14138:	864a                	mv	a2,s2
   1413a:	fc5ff0ef          	jal	ra,140fe <frexpl>
   1413e:	00092783          	lw	a5,0(s2)
   14142:	84aa                	mv	s1,a0
   14144:	842e                	mv	s0,a1
   14146:	f887879b          	addiw	a5,a5,-120
   1414a:	00f92023          	sw	a5,0(s2)
   1414e:	60e2                	ld	ra,24(sp)
   14150:	85a2                	mv	a1,s0
   14152:	6442                	ld	s0,16(sp)
   14154:	6902                	ld	s2,0(sp)
   14156:	8526                	mv	a0,s1
   14158:	64a2                	ld	s1,8(sp)
   1415a:	6105                	addi	sp,sp,32
   1415c:	8082                	ret
   1415e:	00092023          	sw	zero,0(s2)
   14162:	b7f5                	j	1414e <frexpl+0x50>
   14164:	0006069b          	sext.w	a3,a2
   14168:	fee603e3          	beq	a2,a4,1414e <frexpl+0x50>
   1416c:	7771                	lui	a4,0xffffc
   1416e:	2709                	addiw	a4,a4,2
   14170:	9f35                	addw	a4,a4,a3
   14172:	00e92023          	sw	a4,0(s2)
   14176:	7761                	lui	a4,0xffff8
   14178:	8ff9                	and	a5,a5,a4
   1417a:	6711                	lui	a4,0x4
   1417c:	1779                	addi	a4,a4,-2
   1417e:	8fd9                	or	a5,a5,a4
   14180:	01059413          	slli	s0,a1,0x10
   14184:	17c2                	slli	a5,a5,0x30
   14186:	8041                	srli	s0,s0,0x10
   14188:	8c5d                	or	s0,s0,a5
   1418a:	b7d1                	j	1414e <frexpl+0x50>

000000000001418c <wctomb>:
   1418c:	c911                	beqz	a0,141a0 <wctomb+0x14>
   1418e:	1141                	addi	sp,sp,-16
   14190:	4601                	li	a2,0
   14192:	e406                	sd	ra,8(sp)
   14194:	3b6000ef          	jal	ra,1454a <wcrtomb>
   14198:	60a2                	ld	ra,8(sp)
   1419a:	2501                	sext.w	a0,a0
   1419c:	0141                	addi	sp,sp,16
   1419e:	8082                	ret
   141a0:	4501                	li	a0,0
   141a2:	8082                	ret

00000000000141a4 <__block_all_sigs>:
   141a4:	862a                	mv	a2,a0
   141a6:	08700893          	li	a7,135
   141aa:	4501                	li	a0,0
   141ac:	00003597          	auipc	a1,0x3
   141b0:	20458593          	addi	a1,a1,516 # 173b0 <all_mask>
   141b4:	46a1                	li	a3,8
   141b6:	00000073          	ecall
   141ba:	8082                	ret

00000000000141bc <__block_app_sigs>:
   141bc:	862a                	mv	a2,a0
   141be:	08700893          	li	a7,135
   141c2:	4501                	li	a0,0
   141c4:	00003597          	auipc	a1,0x3
   141c8:	1f458593          	addi	a1,a1,500 # 173b8 <app_mask>
   141cc:	46a1                	li	a3,8
   141ce:	00000073          	ecall
   141d2:	8082                	ret

00000000000141d4 <__restore_sigs>:
   141d4:	85aa                	mv	a1,a0
   141d6:	08700893          	li	a7,135
   141da:	4509                	li	a0,2
   141dc:	4601                	li	a2,0
   141de:	46a1                	li	a3,8
   141e0:	00000073          	ecall
   141e4:	8082                	ret

00000000000141e6 <raise>:
   141e6:	7171                	addi	sp,sp,-176
   141e8:	ed26                	sd	s1,152(sp)
   141ea:	0804                	addi	s1,sp,16
   141ec:	e42a                	sd	a0,8(sp)
   141ee:	8526                	mv	a0,s1
   141f0:	f506                	sd	ra,168(sp)
   141f2:	f122                	sd	s0,160(sp)
   141f4:	fc9ff0ef          	jal	ra,141bc <__block_app_sigs>
   141f8:	8792                	mv	a5,tp
   141fa:	08200893          	li	a7,130
   141fe:	f587a503          	lw	a0,-168(a5)
   14202:	65a2                	ld	a1,8(sp)
   14204:	00000073          	ecall
   14208:	c8dff0ef          	jal	ra,13e94 <__syscall_ret>
   1420c:	842a                	mv	s0,a0
   1420e:	8526                	mv	a0,s1
   14210:	fc5ff0ef          	jal	ra,141d4 <__restore_sigs>
   14214:	70aa                	ld	ra,168(sp)
   14216:	0004051b          	sext.w	a0,s0
   1421a:	740a                	ld	s0,160(sp)
   1421c:	64ea                	ld	s1,152(sp)
   1421e:	614d                	addi	sp,sp,176
   14220:	8082                	ret

0000000000014222 <__lockfile>:
   14222:	08c52783          	lw	a5,140(a0)
   14226:	2781                	sext.w	a5,a5
   14228:	8712                	mv	a4,tp
   1422a:	c00006b7          	lui	a3,0xc0000
   1422e:	f5872703          	lw	a4,-168(a4) # 3f58 <exit-0xc1c8>
   14232:	16fd                	addi	a3,a3,-1
   14234:	8ff5                	and	a5,a5,a3
   14236:	08e78263          	beq	a5,a4,142ba <__lockfile+0x98>
   1423a:	08c50793          	addi	a5,a0,140
   1423e:	4601                	li	a2,0
   14240:	1607a6af          	lr.w.aqrl	a3,(a5)
   14244:	00c69563          	bne	a3,a2,1424e <__lockfile+0x2c>
   14248:	1ee7a5af          	sc.w.aqrl	a1,a4,(a5)
   1424c:	f9f5                	bnez	a1,14240 <__lockfile+0x1e>
   1424e:	2681                	sext.w	a3,a3
   14250:	c295                	beqz	a3,14274 <__lockfile+0x52>
   14252:	40000837          	lui	a6,0x40000
   14256:	01076733          	or	a4,a4,a6
   1425a:	4301                	li	t1,0
   1425c:	2701                	sext.w	a4,a4
   1425e:	fda00e13          	li	t3,-38
   14262:	1607a6af          	lr.w.aqrl	a3,(a5)
   14266:	00669563          	bne	a3,t1,14270 <__lockfile+0x4e>
   1426a:	1ee7a62f          	sc.w.aqrl	a2,a4,(a5)
   1426e:	fa75                	bnez	a2,14262 <__lockfile+0x40>
   14270:	2681                	sext.w	a3,a3
   14272:	e299                	bnez	a3,14278 <__lockfile+0x56>
   14274:	4505                	li	a0,1
   14276:	8082                	ret
   14278:	0106f5b3          	and	a1,a3,a6
   1427c:	0106e633          	or	a2,a3,a6
   14280:	2581                	sext.w	a1,a1
   14282:	2601                	sext.w	a2,a2
   14284:	c185                	beqz	a1,142a4 <__lockfile+0x82>
   14286:	06200893          	li	a7,98
   1428a:	853e                	mv	a0,a5
   1428c:	08000593          	li	a1,128
   14290:	4681                	li	a3,0
   14292:	00000073          	ecall
   14296:	fdc516e3          	bne	a0,t3,14262 <__lockfile+0x40>
   1429a:	853e                	mv	a0,a5
   1429c:	4581                	li	a1,0
   1429e:	00000073          	ecall
   142a2:	b7c1                	j	14262 <__lockfile+0x40>
   142a4:	1607a5af          	lr.w.aqrl	a1,(a5)
   142a8:	00d59563          	bne	a1,a3,142b2 <__lockfile+0x90>
   142ac:	1ec7a52f          	sc.w.aqrl	a0,a2,(a5)
   142b0:	f975                	bnez	a0,142a4 <__lockfile+0x82>
   142b2:	2581                	sext.w	a1,a1
   142b4:	fad597e3          	bne	a1,a3,14262 <__lockfile+0x40>
   142b8:	b7f9                	j	14286 <__lockfile+0x64>
   142ba:	4501                	li	a0,0
   142bc:	8082                	ret

00000000000142be <__unlockfile>:
   142be:	08c50713          	addi	a4,a0,140
   142c2:	4601                	li	a2,0
   142c4:	08c52783          	lw	a5,140(a0)
   142c8:	2781                	sext.w	a5,a5
   142ca:	160726af          	lr.w.aqrl	a3,(a4)
   142ce:	00f69563          	bne	a3,a5,142d8 <__unlockfile+0x1a>
   142d2:	1ec725af          	sc.w.aqrl	a1,a2,(a4)
   142d6:	f9f5                	bnez	a1,142ca <__unlockfile+0xc>
   142d8:	2681                	sext.w	a3,a3
   142da:	fed795e3          	bne	a5,a3,142c4 <__unlockfile+0x6>
   142de:	83f9                	srli	a5,a5,0x1e
   142e0:	8b85                	andi	a5,a5,1
   142e2:	c38d                	beqz	a5,14304 <__unlockfile+0x46>
   142e4:	06200893          	li	a7,98
   142e8:	853a                	mv	a0,a4
   142ea:	08100593          	li	a1,129
   142ee:	4605                	li	a2,1
   142f0:	00000073          	ecall
   142f4:	fda00793          	li	a5,-38
   142f8:	00f51663          	bne	a0,a5,14304 <__unlockfile+0x46>
   142fc:	853a                	mv	a0,a4
   142fe:	4585                	li	a1,1
   14300:	00000073          	ecall
   14304:	8082                	ret

0000000000014306 <__overflow>:
   14306:	711c                	ld	a5,32(a0)
   14308:	1101                	addi	sp,sp,-32
   1430a:	e822                	sd	s0,16(sp)
   1430c:	ec06                	sd	ra,24(sp)
   1430e:	00b107a3          	sb	a1,15(sp)
   14312:	842a                	mv	s0,a0
   14314:	c38d                	beqz	a5,14336 <__overflow+0x30>
   14316:	741c                	ld	a5,40(s0)
   14318:	7018                	ld	a4,32(s0)
   1431a:	02e79663          	bne	a5,a4,14346 <__overflow+0x40>
   1431e:	643c                	ld	a5,72(s0)
   14320:	4605                	li	a2,1
   14322:	00f10593          	addi	a1,sp,15
   14326:	8522                	mv	a0,s0
   14328:	9782                	jalr	a5
   1432a:	4785                	li	a5,1
   1432c:	00f51863          	bne	a0,a5,1433c <__overflow+0x36>
   14330:	00f14503          	lbu	a0,15(sp)
   14334:	a029                	j	1433e <__overflow+0x38>
   14336:	13a000ef          	jal	ra,14470 <__towrite>
   1433a:	dd71                	beqz	a0,14316 <__overflow+0x10>
   1433c:	557d                	li	a0,-1
   1433e:	60e2                	ld	ra,24(sp)
   14340:	6442                	ld	s0,16(sp)
   14342:	6105                	addi	sp,sp,32
   14344:	8082                	ret
   14346:	00f14703          	lbu	a4,15(sp)
   1434a:	09042683          	lw	a3,144(s0)
   1434e:	0007051b          	sext.w	a0,a4
   14352:	fce686e3          	beq	a3,a4,1431e <__overflow+0x18>
   14356:	00178693          	addi	a3,a5,1
   1435a:	f414                	sd	a3,40(s0)
   1435c:	00e78023          	sb	a4,0(a5)
   14360:	bff9                	j	1433e <__overflow+0x38>

0000000000014362 <__aio_close>:
   14362:	8082                	ret

0000000000014364 <__stdio_close>:
   14364:	5d28                	lw	a0,120(a0)
   14366:	1141                	addi	sp,sp,-16
   14368:	e406                	sd	ra,8(sp)
   1436a:	ff9ff0ef          	jal	ra,14362 <__aio_close>
   1436e:	03900893          	li	a7,57
   14372:	00000073          	ecall
   14376:	b1fff0ef          	jal	ra,13e94 <__syscall_ret>
   1437a:	60a2                	ld	ra,8(sp)
   1437c:	2501                	sext.w	a0,a0
   1437e:	0141                	addi	sp,sp,16
   14380:	8082                	ret

0000000000014382 <__stdio_seek>:
   14382:	5d28                	lw	a0,120(a0)
   14384:	aa6d                	j	1453e <__lseek>

0000000000014386 <__stdio_write>:
   14386:	715d                	addi	sp,sp,-80
   14388:	7d1c                	ld	a5,56(a0)
   1438a:	f44e                	sd	s3,40(sp)
   1438c:	02853983          	ld	s3,40(a0)
   14390:	e0a2                	sd	s0,64(sp)
   14392:	fc26                	sd	s1,56(sp)
   14394:	40f989b3          	sub	s3,s3,a5
   14398:	f84a                	sd	s2,48(sp)
   1439a:	f052                	sd	s4,32(sp)
   1439c:	e44e                	sd	s3,8(sp)
   1439e:	e486                	sd	ra,72(sp)
   143a0:	842a                	mv	s0,a0
   143a2:	8932                	mv	s2,a2
   143a4:	e03e                	sd	a5,0(sp)
   143a6:	e82e                	sd	a1,16(sp)
   143a8:	ec32                	sd	a2,24(sp)
   143aa:	99b2                	add	s3,s3,a2
   143ac:	4a09                	li	s4,2
   143ae:	848a                	mv	s1,sp
   143b0:	5c28                	lw	a0,120(s0)
   143b2:	04200893          	li	a7,66
   143b6:	85a6                	mv	a1,s1
   143b8:	8652                	mv	a2,s4
   143ba:	00000073          	ecall
   143be:	ad7ff0ef          	jal	ra,13e94 <__syscall_ret>
   143c2:	02a99163          	bne	s3,a0,143e4 <__stdio_write+0x5e>
   143c6:	6c3c                	ld	a5,88(s0)
   143c8:	7038                	ld	a4,96(s0)
   143ca:	fc1c                	sd	a5,56(s0)
   143cc:	973e                	add	a4,a4,a5
   143ce:	f018                	sd	a4,32(s0)
   143d0:	f41c                	sd	a5,40(s0)
   143d2:	60a6                	ld	ra,72(sp)
   143d4:	6406                	ld	s0,64(sp)
   143d6:	74e2                	ld	s1,56(sp)
   143d8:	79a2                	ld	s3,40(sp)
   143da:	7a02                	ld	s4,32(sp)
   143dc:	854a                	mv	a0,s2
   143de:	7942                	ld	s2,48(sp)
   143e0:	6161                	addi	sp,sp,80
   143e2:	8082                	ret
   143e4:	02055363          	bgez	a0,1440a <__stdio_write+0x84>
   143e8:	401c                	lw	a5,0(s0)
   143ea:	02043023          	sd	zero,32(s0)
   143ee:	02043c23          	sd	zero,56(s0)
   143f2:	0207e793          	ori	a5,a5,32
   143f6:	c01c                	sw	a5,0(s0)
   143f8:	02043423          	sd	zero,40(s0)
   143fc:	4789                	li	a5,2
   143fe:	02fa0563          	beq	s4,a5,14428 <__stdio_write+0xa2>
   14402:	649c                	ld	a5,8(s1)
   14404:	40f90933          	sub	s2,s2,a5
   14408:	b7e9                	j	143d2 <__stdio_write+0x4c>
   1440a:	649c                	ld	a5,8(s1)
   1440c:	40a989b3          	sub	s3,s3,a0
   14410:	00a7f563          	bgeu	a5,a0,1441a <__stdio_write+0x94>
   14414:	8d1d                	sub	a0,a0,a5
   14416:	04c1                	addi	s1,s1,16
   14418:	3a7d                	addiw	s4,s4,-1
   1441a:	609c                	ld	a5,0(s1)
   1441c:	97aa                	add	a5,a5,a0
   1441e:	e09c                	sd	a5,0(s1)
   14420:	649c                	ld	a5,8(s1)
   14422:	8f89                	sub	a5,a5,a0
   14424:	e49c                	sd	a5,8(s1)
   14426:	b769                	j	143b0 <__stdio_write+0x2a>
   14428:	4901                	li	s2,0
   1442a:	b765                	j	143d2 <__stdio_write+0x4c>

000000000001442c <__stdout_write>:
   1442c:	1101                	addi	sp,sp,-32
   1442e:	ec06                	sd	ra,24(sp)
   14430:	86b2                	mv	a3,a2
   14432:	00000617          	auipc	a2,0x0
   14436:	f5460613          	addi	a2,a2,-172 # 14386 <__stdio_write>
   1443a:	e530                	sd	a2,72(a0)
   1443c:	4110                	lw	a2,0(a0)
   1443e:	87aa                	mv	a5,a0
   14440:	872e                	mv	a4,a1
   14442:	04067613          	andi	a2,a2,64
   14446:	ee09                	bnez	a2,14460 <__stdout_write+0x34>
   14448:	6595                	lui	a1,0x5
   1444a:	5d28                	lw	a0,120(a0)
   1444c:	48f5                	li	a7,29
   1444e:	41358593          	addi	a1,a1,1043 # 5413 <exit-0xad0d>
   14452:	0030                	addi	a2,sp,8
   14454:	00000073          	ecall
   14458:	c501                	beqz	a0,14460 <__stdout_write+0x34>
   1445a:	567d                	li	a2,-1
   1445c:	08c7a823          	sw	a2,144(a5)
   14460:	8636                	mv	a2,a3
   14462:	85ba                	mv	a1,a4
   14464:	853e                	mv	a0,a5
   14466:	f21ff0ef          	jal	ra,14386 <__stdio_write>
   1446a:	60e2                	ld	ra,24(sp)
   1446c:	6105                	addi	sp,sp,32
   1446e:	8082                	ret

0000000000014470 <__towrite>:
   14470:	08852783          	lw	a5,136(a0)
   14474:	fff7871b          	addiw	a4,a5,-1
   14478:	8fd9                	or	a5,a5,a4
   1447a:	08f52423          	sw	a5,136(a0)
   1447e:	411c                	lw	a5,0(a0)
   14480:	0087f713          	andi	a4,a5,8
   14484:	c711                	beqz	a4,14490 <__towrite+0x20>
   14486:	0207e793          	ori	a5,a5,32
   1448a:	c11c                	sw	a5,0(a0)
   1448c:	557d                	li	a0,-1
   1448e:	8082                	ret
   14490:	6d3c                	ld	a5,88(a0)
   14492:	7138                	ld	a4,96(a0)
   14494:	00053823          	sd	zero,16(a0)
   14498:	fd1c                	sd	a5,56(a0)
   1449a:	f51c                	sd	a5,40(a0)
   1449c:	97ba                	add	a5,a5,a4
   1449e:	00053423          	sd	zero,8(a0)
   144a2:	f11c                	sd	a5,32(a0)
   144a4:	4501                	li	a0,0
   144a6:	8082                	ret

00000000000144a8 <__towrite_needs_stdio_exit>:
   144a8:	a2cd                	j	1468a <__stdio_exit_needed>

00000000000144aa <memchr>:
   144aa:	00757713          	andi	a4,a0,7
   144ae:	87aa                	mv	a5,a0
   144b0:	0ff5f593          	zext.b	a1,a1
   144b4:	cb19                	beqz	a4,144ca <memchr+0x20>
   144b6:	ce25                	beqz	a2,1452e <memchr+0x84>
   144b8:	0007c703          	lbu	a4,0(a5)
   144bc:	04b70e63          	beq	a4,a1,14518 <memchr+0x6e>
   144c0:	0785                	addi	a5,a5,1
   144c2:	0077f713          	andi	a4,a5,7
   144c6:	167d                	addi	a2,a2,-1
   144c8:	f77d                	bnez	a4,144b6 <memchr+0xc>
   144ca:	4501                	li	a0,0
   144cc:	c235                	beqz	a2,14530 <memchr+0x86>
   144ce:	0007c703          	lbu	a4,0(a5)
   144d2:	04b70363          	beq	a4,a1,14518 <memchr+0x6e>
   144d6:	00003517          	auipc	a0,0x3
   144da:	eea53503          	ld	a0,-278(a0) # 173c0 <app_mask+0x8>
   144de:	471d                	li	a4,7
   144e0:	02a58533          	mul	a0,a1,a0
   144e4:	02c77a63          	bgeu	a4,a2,14518 <memchr+0x6e>
   144e8:	00003897          	auipc	a7,0x3
   144ec:	ee08b883          	ld	a7,-288(a7) # 173c8 <app_mask+0x10>
   144f0:	00003817          	auipc	a6,0x3
   144f4:	ee083803          	ld	a6,-288(a6) # 173d0 <app_mask+0x18>
   144f8:	431d                	li	t1,7
   144fa:	a029                	j	14504 <memchr+0x5a>
   144fc:	1661                	addi	a2,a2,-8
   144fe:	07a1                	addi	a5,a5,8
   14500:	02c37963          	bgeu	t1,a2,14532 <memchr+0x88>
   14504:	6398                	ld	a4,0(a5)
   14506:	8f29                	xor	a4,a4,a0
   14508:	011706b3          	add	a3,a4,a7
   1450c:	fff74713          	not	a4,a4
   14510:	8f75                	and	a4,a4,a3
   14512:	01077733          	and	a4,a4,a6
   14516:	d37d                	beqz	a4,144fc <memchr+0x52>
   14518:	853e                	mv	a0,a5
   1451a:	97b2                	add	a5,a5,a2
   1451c:	a021                	j	14524 <memchr+0x7a>
   1451e:	0505                	addi	a0,a0,1
   14520:	00f50763          	beq	a0,a5,1452e <memchr+0x84>
   14524:	00054703          	lbu	a4,0(a0)
   14528:	feb71be3          	bne	a4,a1,1451e <memchr+0x74>
   1452c:	8082                	ret
   1452e:	4501                	li	a0,0
   14530:	8082                	ret
   14532:	4501                	li	a0,0
   14534:	f275                	bnez	a2,14518 <memchr+0x6e>
   14536:	8082                	ret

0000000000014538 <__set_thread_area>:
   14538:	822a                	mv	tp,a0
   1453a:	4501                	li	a0,0
   1453c:	8082                	ret

000000000001453e <__lseek>:
   1453e:	03e00893          	li	a7,62
   14542:	00000073          	ecall
   14546:	94fff06f          	j	13e94 <__syscall_ret>

000000000001454a <wcrtomb>:
   1454a:	c909                	beqz	a0,1455c <wcrtomb+0x12>
   1454c:	07f00693          	li	a3,127
   14550:	0005879b          	sext.w	a5,a1
   14554:	00b6ec63          	bltu	a3,a1,1456c <wcrtomb+0x22>
   14558:	00b50023          	sb	a1,0(a0)
   1455c:	4505                	li	a0,1
   1455e:	8082                	ret
   14560:	00b50023          	sb	a1,0(a0)
   14564:	4505                	li	a0,1
   14566:	60a2                	ld	ra,8(sp)
   14568:	0141                	addi	sp,sp,16
   1456a:	8082                	ret
   1456c:	1141                	addi	sp,sp,-16
   1456e:	e406                	sd	ra,8(sp)
   14570:	8712                	mv	a4,tp
   14572:	fd073703          	ld	a4,-48(a4)
   14576:	6318                	ld	a4,0(a4)
   14578:	ef11                	bnez	a4,14594 <wcrtomb+0x4a>
   1457a:	7749                	lui	a4,0xffff2
   1457c:	0807071b          	addiw	a4,a4,128
   14580:	9fb9                	addw	a5,a5,a4
   14582:	fcf6ffe3          	bgeu	a3,a5,14560 <wcrtomb+0x16>
   14586:	86dff0ef          	jal	ra,13df2 <__errno_location>
   1458a:	05400793          	li	a5,84
   1458e:	c11c                	sw	a5,0(a0)
   14590:	557d                	li	a0,-1
   14592:	bfd1                	j	14566 <wcrtomb+0x1c>
   14594:	7ff00713          	li	a4,2047
   14598:	02f76063          	bltu	a4,a5,145b8 <wcrtomb+0x6e>
   1459c:	4065d79b          	sraiw	a5,a1,0x6
   145a0:	03f5f593          	andi	a1,a1,63
   145a4:	fc07e793          	ori	a5,a5,-64
   145a8:	f805e593          	ori	a1,a1,-128
   145ac:	00f50023          	sb	a5,0(a0)
   145b0:	00b500a3          	sb	a1,1(a0)
   145b4:	4509                	li	a0,2
   145b6:	bf45                	j	14566 <wcrtomb+0x1c>
   145b8:	6735                	lui	a4,0xd
   145ba:	7ff70713          	addi	a4,a4,2047 # d7ff <exit-0x2921>
   145be:	00f77763          	bgeu	a4,a5,145cc <wcrtomb+0x82>
   145c2:	7749                	lui	a4,0xffff2
   145c4:	9f3d                	addw	a4,a4,a5
   145c6:	6689                	lui	a3,0x2
   145c8:	02d77863          	bgeu	a4,a3,145f8 <wcrtomb+0xae>
   145cc:	40c5d79b          	sraiw	a5,a1,0xc
   145d0:	fe07e793          	ori	a5,a5,-32
   145d4:	00f50023          	sb	a5,0(a0)
   145d8:	4065d79b          	sraiw	a5,a1,0x6
   145dc:	03f7f793          	andi	a5,a5,63
   145e0:	03f5f593          	andi	a1,a1,63
   145e4:	f807e793          	ori	a5,a5,-128
   145e8:	f805e593          	ori	a1,a1,-128
   145ec:	00f500a3          	sb	a5,1(a0)
   145f0:	00b50123          	sb	a1,2(a0)
   145f4:	450d                	li	a0,3
   145f6:	bf85                	j	14566 <wcrtomb+0x1c>
   145f8:	7741                	lui	a4,0xffff0
   145fa:	9fb9                	addw	a5,a5,a4
   145fc:	00100737          	lui	a4,0x100
   14600:	f8e7f3e3          	bgeu	a5,a4,14586 <wcrtomb+0x3c>
   14604:	4125d79b          	sraiw	a5,a1,0x12
   14608:	ff07e793          	ori	a5,a5,-16
   1460c:	00f50023          	sb	a5,0(a0)
   14610:	40c5d79b          	sraiw	a5,a1,0xc
   14614:	03f7f793          	andi	a5,a5,63
   14618:	f807e793          	ori	a5,a5,-128
   1461c:	00f500a3          	sb	a5,1(a0)
   14620:	4065d79b          	sraiw	a5,a1,0x6
   14624:	03f7f793          	andi	a5,a5,63
   14628:	03f5f593          	andi	a1,a1,63
   1462c:	f807e793          	ori	a5,a5,-128
   14630:	f805e593          	ori	a1,a1,-128
   14634:	00f50123          	sb	a5,2(a0)
   14638:	00b501a3          	sb	a1,3(a0)
   1463c:	4511                	li	a0,4
   1463e:	b725                	j	14566 <wcrtomb+0x1c>

0000000000014640 <close_file>:
   14640:	c521                	beqz	a0,14688 <close_file+0x48>
   14642:	08c52783          	lw	a5,140(a0)
   14646:	1141                	addi	sp,sp,-16
   14648:	e022                	sd	s0,0(sp)
   1464a:	e406                	sd	ra,8(sp)
   1464c:	842a                	mv	s0,a0
   1464e:	0007c463          	bltz	a5,14656 <close_file+0x16>
   14652:	bd1ff0ef          	jal	ra,14222 <__lockfile>
   14656:	7418                	ld	a4,40(s0)
   14658:	7c1c                	ld	a5,56(s0)
   1465a:	00f70763          	beq	a4,a5,14668 <close_file+0x28>
   1465e:	643c                	ld	a5,72(s0)
   14660:	4601                	li	a2,0
   14662:	4581                	li	a1,0
   14664:	8522                	mv	a0,s0
   14666:	9782                	jalr	a5
   14668:	640c                	ld	a1,8(s0)
   1466a:	681c                	ld	a5,16(s0)
   1466c:	00f58a63          	beq	a1,a5,14680 <close_file+0x40>
   14670:	6838                	ld	a4,80(s0)
   14672:	8522                	mv	a0,s0
   14674:	6402                	ld	s0,0(sp)
   14676:	60a2                	ld	ra,8(sp)
   14678:	4605                	li	a2,1
   1467a:	8d9d                	sub	a1,a1,a5
   1467c:	0141                	addi	sp,sp,16
   1467e:	8702                	jr	a4
   14680:	60a2                	ld	ra,8(sp)
   14682:	6402                	ld	s0,0(sp)
   14684:	0141                	addi	sp,sp,16
   14686:	8082                	ret
   14688:	8082                	ret

000000000001468a <__stdio_exit_needed>:
   1468a:	1141                	addi	sp,sp,-16
   1468c:	e022                	sd	s0,0(sp)
   1468e:	e406                	sd	ra,8(sp)
   14690:	02e000ef          	jal	ra,146be <__ofl_lock>
   14694:	6100                	ld	s0,0(a0)
   14696:	ec19                	bnez	s0,146b4 <__stdio_exit_needed+0x2a>
   14698:	5001b503          	ld	a0,1280(gp) # 19d00 <__stdin_used>
   1469c:	fa5ff0ef          	jal	ra,14640 <close_file>
   146a0:	9d81b503          	ld	a0,-1576(gp) # 191d8 <__stdout_used>
   146a4:	f9dff0ef          	jal	ra,14640 <close_file>
   146a8:	6402                	ld	s0,0(sp)
   146aa:	60a2                	ld	ra,8(sp)
   146ac:	8e81b503          	ld	a0,-1816(gp) # 190e8 <__stderr_used>
   146b0:	0141                	addi	sp,sp,16
   146b2:	b779                	j	14640 <close_file>
   146b4:	8522                	mv	a0,s0
   146b6:	f8bff0ef          	jal	ra,14640 <close_file>
   146ba:	7820                	ld	s0,112(s0)
   146bc:	bfe9                	j	14696 <__stdio_exit_needed+0xc>

00000000000146be <__ofl_lock>:
   146be:	1141                	addi	sp,sp,-16
   146c0:	51018513          	addi	a0,gp,1296 # 19d10 <ofl_lock>
   146c4:	e406                	sd	ra,8(sp)
   146c6:	bfeff0ef          	jal	ra,13ac4 <__lock>
   146ca:	60a2                	ld	ra,8(sp)
   146cc:	50818513          	addi	a0,gp,1288 # 19d08 <ofl_head>
   146d0:	0141                	addi	sp,sp,16
   146d2:	8082                	ret

00000000000146d4 <__ofl_unlock>:
   146d4:	51018513          	addi	a0,gp,1296 # 19d10 <ofl_lock>
   146d8:	cb6ff06f          	j	13b8e <__unlock>

00000000000146dc <__addtf3>:
   146dc:	7179                	addi	sp,sp,-48
   146de:	f406                	sd	ra,40(sp)
   146e0:	f022                	sd	s0,32(sp)
   146e2:	ec26                	sd	s1,24(sp)
   146e4:	e84a                	sd	s2,16(sp)
   146e6:	e44e                	sd	s3,8(sp)
   146e8:	e052                	sd	s4,0(sp)
   146ea:	002029f3          	frrm	s3
   146ee:	58fd                	li	a7,-1
   146f0:	0108d793          	srli	a5,a7,0x10
   146f4:	00f5f833          	and	a6,a1,a5
   146f8:	62a1                	lui	t0,0x8
   146fa:	8ff5                	and	a5,a5,a3
   146fc:	fff28f13          	addi	t5,t0,-1 # 7fff <exit-0x8121>
   14700:	0305d713          	srli	a4,a1,0x30
   14704:	0306d313          	srli	t1,a3,0x30
   14708:	03d65e13          	srli	t3,a2,0x3d
   1470c:	080e                	slli	a6,a6,0x3
   1470e:	03d55e93          	srli	t4,a0,0x3d
   14712:	078e                	slli	a5,a5,0x3
   14714:	03f5d413          	srli	s0,a1,0x3f
   14718:	92fd                	srli	a3,a3,0x3f
   1471a:	01e774b3          	and	s1,a4,t5
   1471e:	2981                	sext.w	s3,s3
   14720:	00fe6733          	or	a4,t3,a5
   14724:	010ee833          	or	a6,t4,a6
   14728:	00351f93          	slli	t6,a0,0x3
   1472c:	01e37333          	and	t1,t1,t5
   14730:	00361e13          	slli	t3,a2,0x3
   14734:	1cd40e63          	beq	s0,a3,14910 <__addtf3+0x234>
   14738:	40648ebb          	subw	t4,s1,t1
   1473c:	000e879b          	sext.w	a5,t4
   14740:	16f05d63          	blez	a5,148ba <__addtf3+0x1de>
   14744:	22030063          	beqz	t1,14964 <__addtf3+0x288>
   14748:	23e48863          	beq	s1,t5,14978 <__addtf3+0x29c>
   1474c:	4685                	li	a3,1
   1474e:	16ce                	slli	a3,a3,0x33
   14750:	8f55                	or	a4,a4,a3
   14752:	07400693          	li	a3,116
   14756:	3ef6c763          	blt	a3,a5,14b44 <__addtf3+0x468>
   1475a:	03f00693          	li	a3,63
   1475e:	56f6ca63          	blt	a3,a5,14cd2 <__addtf3+0x5f6>
   14762:	04000693          	li	a3,64
   14766:	9e9d                	subw	a3,a3,a5
   14768:	00d71933          	sll	s2,a4,a3
   1476c:	00fe5633          	srl	a2,t3,a5
   14770:	00de16b3          	sll	a3,t3,a3
   14774:	00c96933          	or	s2,s2,a2
   14778:	00d036b3          	snez	a3,a3
   1477c:	00f75733          	srl	a4,a4,a5
   14780:	00d96933          	or	s2,s2,a3
   14784:	40e80833          	sub	a6,a6,a4
   14788:	412f8933          	sub	s2,t6,s2
   1478c:	012fbfb3          	sltu	t6,t6,s2
   14790:	41f80833          	sub	a6,a6,t6
   14794:	03385793          	srli	a5,a6,0x33
   14798:	8b85                	andi	a5,a5,1
   1479a:	2c078563          	beqz	a5,14a64 <__addtf3+0x388>
   1479e:	00d81a13          	slli	s4,a6,0xd
   147a2:	00da5a13          	srli	s4,s4,0xd
   147a6:	2e0a0f63          	beqz	s4,14aa4 <__addtf3+0x3c8>
   147aa:	8552                	mv	a0,s4
   147ac:	5bb010ef          	jal	ra,16566 <__clzdi2>
   147b0:	3551                	addiw	a0,a0,-12
   147b2:	04000813          	li	a6,64
   147b6:	40a8083b          	subw	a6,a6,a0
   147ba:	00aa1a33          	sll	s4,s4,a0
   147be:	01095833          	srl	a6,s2,a6
   147c2:	01486833          	or	a6,a6,s4
   147c6:	00a91a33          	sll	s4,s2,a0
   147ca:	28954663          	blt	a0,s1,14a56 <__addtf3+0x37a>
   147ce:	9d05                	subw	a0,a0,s1
   147d0:	0015071b          	addiw	a4,a0,1
   147d4:	03f00793          	li	a5,63
   147d8:	4ce7c763          	blt	a5,a4,14ca6 <__addtf3+0x5ca>
   147dc:	04000793          	li	a5,64
   147e0:	9f99                	subw	a5,a5,a4
   147e2:	00f81933          	sll	s2,a6,a5
   147e6:	00ea56b3          	srl	a3,s4,a4
   147ea:	00fa17b3          	sll	a5,s4,a5
   147ee:	00d96933          	or	s2,s2,a3
   147f2:	00f037b3          	snez	a5,a5
   147f6:	00f96933          	or	s2,s2,a5
   147fa:	00e85833          	srl	a6,a6,a4
   147fe:	010965b3          	or	a1,s2,a6
   14802:	1e058063          	beqz	a1,149e2 <__addtf3+0x306>
   14806:	00797593          	andi	a1,s2,7
   1480a:	00191693          	slli	a3,s2,0x1
   1480e:	03f95793          	srli	a5,s2,0x3f
   14812:	00181713          	slli	a4,a6,0x1
   14816:	0076f613          	andi	a2,a3,7
   1481a:	973e                	add	a4,a4,a5
   1481c:	4781                	li	a5,0
   1481e:	ca11                	beqz	a2,14832 <__addtf3+0x156>
   14820:	4789                	li	a5,2
   14822:	6af98063          	beq	s3,a5,14ec2 <__addtf3+0x7e6>
   14826:	478d                	li	a5,3
   14828:	68f98263          	beq	s3,a5,14eac <__addtf3+0x7d0>
   1482c:	4785                	li	a5,1
   1482e:	66098263          	beqz	s3,14e92 <__addtf3+0x7b6>
   14832:	4685                	li	a3,1
   14834:	03469613          	slli	a2,a3,0x34
   14838:	8f71                	and	a4,a4,a2
   1483a:	00173613          	seqz	a2,a4
   1483e:	4481                	li	s1,0
   14840:	6a058563          	beqz	a1,14eea <__addtf3+0x80e>
   14844:	4789                	li	a5,2
   14846:	2cf98963          	beq	s3,a5,14b18 <__addtf3+0x43c>
   1484a:	478d                	li	a5,3
   1484c:	2ef98263          	beq	s3,a5,14b30 <__addtf3+0x454>
   14850:	4785                	li	a5,1
   14852:	1e098463          	beqz	s3,14a3a <__addtf3+0x35e>
   14856:	c219                	beqz	a2,1485c <__addtf3+0x180>
   14858:	0027e793          	ori	a5,a5,2
   1485c:	4685                	li	a3,1
   1485e:	16ce                	slli	a3,a3,0x33
   14860:	00d876b3          	and	a3,a6,a3
   14864:	1a068f63          	beqz	a3,14a22 <__addtf3+0x346>
   14868:	66a1                	lui	a3,0x8
   1486a:	00148713          	addi	a4,s1,1
   1486e:	fff68613          	addi	a2,a3,-1 # 7fff <exit-0x8121>
   14872:	20c70863          	beq	a4,a2,14a82 <__addtf3+0x3a6>
   14876:	56fd                	li	a3,-1
   14878:	03369593          	slli	a1,a3,0x33
   1487c:	15fd                	addi	a1,a1,-1
   1487e:	00b875b3          	and	a1,a6,a1
   14882:	8f71                	and	a4,a4,a2
   14884:	03d59513          	slli	a0,a1,0x3d
   14888:	00395913          	srli	s2,s2,0x3
   1488c:	818d                	srli	a1,a1,0x3
   1488e:	82c1                	srli	a3,a3,0x10
   14890:	1742                	slli	a4,a4,0x30
   14892:	01256533          	or	a0,a0,s2
   14896:	8df5                	and	a1,a1,a3
   14898:	9341                	srli	a4,a4,0x30
   1489a:	043e                	slli	s0,s0,0xf
   1489c:	05c2                	slli	a1,a1,0x10
   1489e:	8c59                	or	s0,s0,a4
   148a0:	1442                	slli	s0,s0,0x30
   148a2:	81c1                	srli	a1,a1,0x10
   148a4:	8dc1                	or	a1,a1,s0
   148a6:	2c079163          	bnez	a5,14b68 <__addtf3+0x48c>
   148aa:	70a2                	ld	ra,40(sp)
   148ac:	7402                	ld	s0,32(sp)
   148ae:	64e2                	ld	s1,24(sp)
   148b0:	6942                	ld	s2,16(sp)
   148b2:	69a2                	ld	s3,8(sp)
   148b4:	6a02                	ld	s4,0(sp)
   148b6:	6145                	addi	sp,sp,48
   148b8:	8082                	ret
   148ba:	cbe9                	beqz	a5,1498c <__addtf3+0x2b0>
   148bc:	32049f63          	bnez	s1,14bfa <__addtf3+0x51e>
   148c0:	01f867b3          	or	a5,a6,t6
   148c4:	50078563          	beqz	a5,14dce <__addtf3+0x6f2>
   148c8:	fffece93          	not	t4,t4
   148cc:	2e81                	sext.w	t4,t4
   148ce:	6a0e8763          	beqz	t4,14f7c <__addtf3+0x8a0>
   148d2:	33e31c63          	bne	t1,t5,14c0a <__addtf3+0x52e>
   148d6:	01c76e33          	or	t3,a4,t3
   148da:	6a0e0d63          	beqz	t3,14f94 <__addtf3+0x8b8>
   148de:	03275793          	srli	a5,a4,0x32
   148e2:	0038d513          	srli	a0,a7,0x3
   148e6:	0017c793          	xori	a5,a5,1
   148ea:	03d71593          	slli	a1,a4,0x3d
   148ee:	8b85                	andi	a5,a5,1
   148f0:	8e69                	and	a2,a2,a0
   148f2:	00b66533          	or	a0,a2,a1
   148f6:	0792                	slli	a5,a5,0x4
   148f8:	00375593          	srli	a1,a4,0x3
   148fc:	8436                	mv	s0,a3
   148fe:	8d4d                	or	a0,a0,a1
   14900:	c149                	beqz	a0,14982 <__addtf3+0x2a6>
   14902:	6721                	lui	a4,0x8
   14904:	4585                	li	a1,1
   14906:	4401                	li	s0,0
   14908:	177d                	addi	a4,a4,-1
   1490a:	15be                	slli	a1,a1,0x2f
   1490c:	4501                	li	a0,0
   1490e:	b771                	j	1489a <__addtf3+0x1be>
   14910:	406486bb          	subw	a3,s1,t1
   14914:	0006879b          	sext.w	a5,a3
   14918:	1af05463          	blez	a5,14ac0 <__addtf3+0x3e4>
   1491c:	0c030c63          	beqz	t1,149f4 <__addtf3+0x318>
   14920:	5de48f63          	beq	s1,t5,14efe <__addtf3+0x822>
   14924:	4685                	li	a3,1
   14926:	16ce                	slli	a3,a3,0x33
   14928:	8f55                	or	a4,a4,a3
   1492a:	07400693          	li	a3,116
   1492e:	32f6c663          	blt	a3,a5,14c5a <__addtf3+0x57e>
   14932:	03f00693          	li	a3,63
   14936:	44f6d763          	bge	a3,a5,14d84 <__addtf3+0x6a8>
   1493a:	fc07869b          	addiw	a3,a5,-64
   1493e:	04000613          	li	a2,64
   14942:	00d756b3          	srl	a3,a4,a3
   14946:	00c78a63          	beq	a5,a2,1495a <__addtf3+0x27e>
   1494a:	08000613          	li	a2,128
   1494e:	40f607bb          	subw	a5,a2,a5
   14952:	00f717b3          	sll	a5,a4,a5
   14956:	00fe6e33          	or	t3,t3,a5
   1495a:	01c03933          	snez	s2,t3
   1495e:	00d96933          	or	s2,s2,a3
   14962:	a601                	j	14c62 <__addtf3+0x586>
   14964:	01c767b3          	or	a5,a4,t3
   14968:	2c078e63          	beqz	a5,14c44 <__addtf3+0x568>
   1496c:	fffe879b          	addiw	a5,t4,-1
   14970:	4e078363          	beqz	a5,14e56 <__addtf3+0x77a>
   14974:	dde49fe3          	bne	s1,t5,14752 <__addtf3+0x76>
   14978:	01f86fb3          	or	t6,a6,t6
   1497c:	3c0f9b63          	bnez	t6,14d52 <__addtf3+0x676>
   14980:	4781                	li	a5,0
   14982:	6721                	lui	a4,0x8
   14984:	177d                	addi	a4,a4,-1
   14986:	4581                	li	a1,0
   14988:	4501                	li	a0,0
   1498a:	bf01                	j	1489a <__addtf3+0x1be>
   1498c:	00148893          	addi	a7,s1,1
   14990:	ffe28593          	addi	a1,t0,-2
   14994:	00b8f5b3          	and	a1,a7,a1
   14998:	22059a63          	bnez	a1,14bcc <__addtf3+0x4f0>
   1499c:	01f868b3          	or	a7,a6,t6
   149a0:	01c765b3          	or	a1,a4,t3
   149a4:	1a049563          	bnez	s1,14b4e <__addtf3+0x472>
   149a8:	4c088063          	beqz	a7,14e68 <__addtf3+0x78c>
   149ac:	4c058463          	beqz	a1,14e74 <__addtf3+0x798>
   149b0:	41cf8533          	sub	a0,t6,t3
   149b4:	00afb5b3          	sltu	a1,t6,a0
   149b8:	40e80633          	sub	a2,a6,a4
   149bc:	8e0d                	sub	a2,a2,a1
   149be:	03365593          	srli	a1,a2,0x33
   149c2:	8985                	andi	a1,a1,1
   149c4:	68058f63          	beqz	a1,15062 <__addtf3+0x986>
   149c8:	41fe0933          	sub	s2,t3,t6
   149cc:	41070733          	sub	a4,a4,a6
   149d0:	012e3e33          	sltu	t3,t3,s2
   149d4:	41c70833          	sub	a6,a4,t3
   149d8:	010965b3          	or	a1,s2,a6
   149dc:	8436                	mv	s0,a3
   149de:	e20594e3          	bnez	a1,14806 <__addtf3+0x12a>
   149e2:	4501                	li	a0,0
   149e4:	4481                	li	s1,0
   149e6:	4781                	li	a5,0
   149e8:	05c2                	slli	a1,a1,0x10
   149ea:	03149713          	slli	a4,s1,0x31
   149ee:	81c1                	srli	a1,a1,0x10
   149f0:	9345                	srli	a4,a4,0x31
   149f2:	b565                	j	1489a <__addtf3+0x1be>
   149f4:	01c767b3          	or	a5,a4,t3
   149f8:	48078063          	beqz	a5,14e78 <__addtf3+0x79c>
   149fc:	fff6879b          	addiw	a5,a3,-1
   14a00:	3e078863          	beqz	a5,14df0 <__addtf3+0x714>
   14a04:	f3e493e3          	bne	s1,t5,1492a <__addtf3+0x24e>
   14a08:	01f867b3          	or	a5,a6,t6
   14a0c:	dbb5                	beqz	a5,14980 <__addtf3+0x2a4>
   14a0e:	03285793          	srli	a5,a6,0x32
   14a12:	0017c793          	xori	a5,a5,1
   14a16:	8b85                	andi	a5,a5,1
   14a18:	0792                	slli	a5,a5,0x4
   14a1a:	6721                	lui	a4,0x8
   14a1c:	897e                	mv	s2,t6
   14a1e:	fff70493          	addi	s1,a4,-1 # 7fff <exit-0x8121>
   14a22:	6721                	lui	a4,0x8
   14a24:	00395513          	srli	a0,s2,0x3
   14a28:	03d81693          	slli	a3,a6,0x3d
   14a2c:	177d                	addi	a4,a4,-1
   14a2e:	8d55                	or	a0,a0,a3
   14a30:	00385593          	srli	a1,a6,0x3
   14a34:	ece485e3          	beq	s1,a4,148fe <__addtf3+0x222>
   14a38:	bf45                	j	149e8 <__addtf3+0x30c>
   14a3a:	00f97713          	andi	a4,s2,15
   14a3e:	4691                	li	a3,4
   14a40:	e0d70be3          	beq	a4,a3,14856 <__addtf3+0x17a>
   14a44:	00490713          	addi	a4,s2,4
   14a48:	01273933          	sltu	s2,a4,s2
   14a4c:	984a                	add	a6,a6,s2
   14a4e:	893a                	mv	s2,a4
   14a50:	e00614e3          	bnez	a2,14858 <__addtf3+0x17c>
   14a54:	b521                	j	1485c <__addtf3+0x180>
   14a56:	57fd                	li	a5,-1
   14a58:	17ce                	slli	a5,a5,0x33
   14a5a:	17fd                	addi	a5,a5,-1
   14a5c:	8c89                	sub	s1,s1,a0
   14a5e:	00f87833          	and	a6,a6,a5
   14a62:	8952                	mv	s2,s4
   14a64:	010965b3          	or	a1,s2,a6
   14a68:	00797793          	andi	a5,s2,7
   14a6c:	d8048be3          	beqz	s1,14802 <__addtf3+0x126>
   14a70:	4601                	li	a2,0
   14a72:	dc0799e3          	bnez	a5,14844 <__addtf3+0x168>
   14a76:	4685                	li	a3,1
   14a78:	16ce                	slli	a3,a3,0x33
   14a7a:	00d876b3          	and	a3,a6,a3
   14a7e:	4781                	li	a5,0
   14a80:	b3d5                	j	14864 <__addtf3+0x188>
   14a82:	0a098e63          	beqz	s3,14b3e <__addtf3+0x462>
   14a86:	470d                	li	a4,3
   14a88:	2ee98463          	beq	s3,a4,14d70 <__addtf3+0x694>
   14a8c:	4709                	li	a4,2
   14a8e:	0ae98663          	beq	s3,a4,14b3a <__addtf3+0x45e>
   14a92:	557d                	li	a0,-1
   14a94:	6721                	lui	a4,0x8
   14a96:	0057e793          	ori	a5,a5,5
   14a9a:	00355593          	srli	a1,a0,0x3
   14a9e:	ffe70493          	addi	s1,a4,-2 # 7ffe <exit-0x8122>
   14aa2:	b799                	j	149e8 <__addtf3+0x30c>
   14aa4:	854a                	mv	a0,s2
   14aa6:	2c1010ef          	jal	ra,16566 <__clzdi2>
   14aaa:	ff45081b          	addiw	a6,a0,-12
   14aae:	03f00793          	li	a5,63
   14ab2:	0345051b          	addiw	a0,a0,52
   14ab6:	01091833          	sll	a6,s2,a6
   14aba:	d0a7c8e3          	blt	a5,a0,147ca <__addtf3+0xee>
   14abe:	b9d5                	j	147b2 <__addtf3+0xd6>
   14ac0:	cfd5                	beqz	a5,14b7c <__addtf3+0x4a0>
   14ac2:	24048a63          	beqz	s1,14d16 <__addtf3+0x63a>
   14ac6:	5be30863          	beq	t1,t5,15076 <__addtf3+0x99a>
   14aca:	4785                	li	a5,1
   14acc:	17ce                	slli	a5,a5,0x33
   14ace:	40d006bb          	negw	a3,a3
   14ad2:	00f86833          	or	a6,a6,a5
   14ad6:	07400793          	li	a5,116
   14ada:	44d7c663          	blt	a5,a3,14f26 <__addtf3+0x84a>
   14ade:	03f00793          	li	a5,63
   14ae2:	4cd7c963          	blt	a5,a3,14fb4 <__addtf3+0x8d8>
   14ae6:	04000793          	li	a5,64
   14aea:	9f95                	subw	a5,a5,a3
   14aec:	00f81933          	sll	s2,a6,a5
   14af0:	00dfd633          	srl	a2,t6,a3
   14af4:	00ff97b3          	sll	a5,t6,a5
   14af8:	00c96933          	or	s2,s2,a2
   14afc:	00f037b3          	snez	a5,a5
   14b00:	00d856b3          	srl	a3,a6,a3
   14b04:	00f96933          	or	s2,s2,a5
   14b08:	9736                	add	a4,a4,a3
   14b0a:	9972                	add	s2,s2,t3
   14b0c:	01c93e33          	sltu	t3,s2,t3
   14b10:	00ee0833          	add	a6,t3,a4
   14b14:	849a                	mv	s1,t1
   14b16:	aa91                	j	14c6a <__addtf3+0x58e>
   14b18:	4785                	li	a5,1
   14b1a:	d2040ee3          	beqz	s0,14856 <__addtf3+0x17a>
   14b1e:	00890713          	addi	a4,s2,8
   14b22:	01273933          	sltu	s2,a4,s2
   14b26:	984a                	add	a6,a6,s2
   14b28:	893a                	mv	s2,a4
   14b2a:	d20617e3          	bnez	a2,14858 <__addtf3+0x17c>
   14b2e:	b33d                	j	1485c <__addtf3+0x180>
   14b30:	4785                	li	a5,1
   14b32:	d475                	beqz	s0,14b1e <__addtf3+0x442>
   14b34:	d20612e3          	bnez	a2,14858 <__addtf3+0x17c>
   14b38:	b315                	j	1485c <__addtf3+0x180>
   14b3a:	22040d63          	beqz	s0,14d74 <__addtf3+0x698>
   14b3e:	0057e793          	ori	a5,a5,5
   14b42:	b581                	j	14982 <__addtf3+0x2a6>
   14b44:	01c76933          	or	s2,a4,t3
   14b48:	01203933          	snez	s2,s2
   14b4c:	b935                	j	14788 <__addtf3+0xac>
   14b4e:	2be48963          	beq	s1,t5,14e00 <__addtf3+0x724>
   14b52:	2de30f63          	beq	t1,t5,14e30 <__addtf3+0x754>
   14b56:	2a089f63          	bnez	a7,14e14 <__addtf3+0x738>
   14b5a:	2e059463          	bnez	a1,14e42 <__addtf3+0x766>
   14b5e:	0ffff5b7          	lui	a1,0xffff
   14b62:	4501                	li	a0,0
   14b64:	158e                	slli	a1,a1,0x23
   14b66:	47c1                	li	a5,16
   14b68:	0017a073          	csrs	fflags,a5
   14b6c:	70a2                	ld	ra,40(sp)
   14b6e:	7402                	ld	s0,32(sp)
   14b70:	64e2                	ld	s1,24(sp)
   14b72:	6942                	ld	s2,16(sp)
   14b74:	69a2                	ld	s3,8(sp)
   14b76:	6a02                	ld	s4,0(sp)
   14b78:	6145                	addi	sp,sp,48
   14b7a:	8082                	ret
   14b7c:	00148693          	addi	a3,s1,1
   14b80:	ffe28593          	addi	a1,t0,-2
   14b84:	00b6feb3          	and	t4,a3,a1
   14b88:	220e9163          	bnez	t4,14daa <__addtf3+0x6ce>
   14b8c:	01f866b3          	or	a3,a6,t6
   14b90:	3c049563          	bnez	s1,14f5a <__addtf3+0x87e>
   14b94:	01c765b3          	or	a1,a4,t3
   14b98:	40068b63          	beqz	a3,14fae <__addtf3+0x8d2>
   14b9c:	2c058c63          	beqz	a1,14e74 <__addtf3+0x798>
   14ba0:	01cf8933          	add	s2,t6,t3
   14ba4:	9742                	add	a4,a4,a6
   14ba6:	01f93fb3          	sltu	t6,s2,t6
   14baa:	01f70833          	add	a6,a4,t6
   14bae:	03385793          	srli	a5,a6,0x33
   14bb2:	8b85                	andi	a5,a5,1
   14bb4:	c40785e3          	beqz	a5,147fe <__addtf3+0x122>
   14bb8:	03389513          	slli	a0,a7,0x33
   14bbc:	fff50793          	addi	a5,a0,-1
   14bc0:	00f87833          	and	a6,a6,a5
   14bc4:	4485                	li	s1,1
   14bc6:	00797793          	andi	a5,s2,7
   14bca:	b55d                	j	14a70 <__addtf3+0x394>
   14bcc:	41cf8933          	sub	s2,t6,t3
   14bd0:	012fb633          	sltu	a2,t6,s2
   14bd4:	40e80a33          	sub	s4,a6,a4
   14bd8:	40ca0a33          	sub	s4,s4,a2
   14bdc:	033a5613          	srli	a2,s4,0x33
   14be0:	8a05                	andi	a2,a2,1
   14be2:	1e061d63          	bnez	a2,14ddc <__addtf3+0x700>
   14be6:	014965b3          	or	a1,s2,s4
   14bea:	ba059ee3          	bnez	a1,147a6 <__addtf3+0xca>
   14bee:	19f9                	addi	s3,s3,-2
   14bf0:	0019b413          	seqz	s0,s3
   14bf4:	4501                	li	a0,0
   14bf6:	4481                	li	s1,0
   14bf8:	bbc5                	j	149e8 <__addtf3+0x30c>
   14bfa:	cde30ee3          	beq	t1,t5,148d6 <__addtf3+0x1fa>
   14bfe:	4785                	li	a5,1
   14c00:	17ce                	slli	a5,a5,0x33
   14c02:	41d00ebb          	negw	t4,t4
   14c06:	00f86833          	or	a6,a6,a5
   14c0a:	07400793          	li	a5,116
   14c0e:	0fd7c763          	blt	a5,t4,14cfc <__addtf3+0x620>
   14c12:	03f00793          	li	a5,63
   14c16:	31d7cd63          	blt	a5,t4,14f30 <__addtf3+0x854>
   14c1a:	04000793          	li	a5,64
   14c1e:	41d787bb          	subw	a5,a5,t4
   14c22:	00f81933          	sll	s2,a6,a5
   14c26:	01dfd633          	srl	a2,t6,t4
   14c2a:	00ff97b3          	sll	a5,t6,a5
   14c2e:	00c96933          	or	s2,s2,a2
   14c32:	00f037b3          	snez	a5,a5
   14c36:	01d85eb3          	srl	t4,a6,t4
   14c3a:	00f96933          	or	s2,s2,a5
   14c3e:	41d70733          	sub	a4,a4,t4
   14c42:	a0c9                	j	14d04 <__addtf3+0x628>
   14c44:	897e                	mv	s2,t6
   14c46:	e1e49fe3          	bne	s1,t5,14a64 <__addtf3+0x388>
   14c4a:	01f867b3          	or	a5,a6,t6
   14c4e:	dc0790e3          	bnez	a5,14a0e <__addtf3+0x332>
   14c52:	4501                	li	a0,0
   14c54:	4581                	li	a1,0
   14c56:	4781                	li	a5,0
   14c58:	b15d                	j	148fe <__addtf3+0x222>
   14c5a:	01c76933          	or	s2,a4,t3
   14c5e:	01203933          	snez	s2,s2
   14c62:	997e                	add	s2,s2,t6
   14c64:	01f93fb3          	sltu	t6,s2,t6
   14c68:	987e                	add	a6,a6,t6
   14c6a:	03385793          	srli	a5,a6,0x33
   14c6e:	8b85                	andi	a5,a5,1
   14c70:	de078ae3          	beqz	a5,14a64 <__addtf3+0x388>
   14c74:	6721                	lui	a4,0x8
   14c76:	0485                	addi	s1,s1,1
   14c78:	fff70793          	addi	a5,a4,-1 # 7fff <exit-0x8121>
   14c7c:	24f48763          	beq	s1,a5,14eca <__addtf3+0x7ee>
   14c80:	577d                	li	a4,-1
   14c82:	174e                	slli	a4,a4,0x33
   14c84:	177d                	addi	a4,a4,-1
   14c86:	00e87733          	and	a4,a6,a4
   14c8a:	00195793          	srli	a5,s2,0x1
   14c8e:	00197913          	andi	s2,s2,1
   14c92:	0127e7b3          	or	a5,a5,s2
   14c96:	03f71913          	slli	s2,a4,0x3f
   14c9a:	00f96933          	or	s2,s2,a5
   14c9e:	00175813          	srli	a6,a4,0x1
   14ca2:	8b9d                	andi	a5,a5,7
   14ca4:	b3f1                	j	14a70 <__addtf3+0x394>
   14ca6:	fc15051b          	addiw	a0,a0,-63
   14caa:	04000793          	li	a5,64
   14cae:	00a855b3          	srl	a1,a6,a0
   14cb2:	00f70963          	beq	a4,a5,14cc4 <__addtf3+0x5e8>
   14cb6:	08000793          	li	a5,128
   14cba:	9f99                	subw	a5,a5,a4
   14cbc:	00f81833          	sll	a6,a6,a5
   14cc0:	010a6a33          	or	s4,s4,a6
   14cc4:	01403a33          	snez	s4,s4
   14cc8:	00ba65b3          	or	a1,s4,a1
   14ccc:	892e                	mv	s2,a1
   14cce:	4801                	li	a6,0
   14cd0:	be0d                	j	14802 <__addtf3+0x126>
   14cd2:	fc07869b          	addiw	a3,a5,-64
   14cd6:	04000613          	li	a2,64
   14cda:	00d756b3          	srl	a3,a4,a3
   14cde:	00c78a63          	beq	a5,a2,14cf2 <__addtf3+0x616>
   14ce2:	08000613          	li	a2,128
   14ce6:	40f607bb          	subw	a5,a2,a5
   14cea:	00f717b3          	sll	a5,a4,a5
   14cee:	00fe6e33          	or	t3,t3,a5
   14cf2:	01c03933          	snez	s2,t3
   14cf6:	00d96933          	or	s2,s2,a3
   14cfa:	b479                	j	14788 <__addtf3+0xac>
   14cfc:	01f86933          	or	s2,a6,t6
   14d00:	01203933          	snez	s2,s2
   14d04:	412e0933          	sub	s2,t3,s2
   14d08:	012e3e33          	sltu	t3,t3,s2
   14d0c:	41c70833          	sub	a6,a4,t3
   14d10:	849a                	mv	s1,t1
   14d12:	8436                	mv	s0,a3
   14d14:	b441                	j	14794 <__addtf3+0xb8>
   14d16:	01f867b3          	or	a5,a6,t6
   14d1a:	26078f63          	beqz	a5,14f98 <__addtf3+0x8bc>
   14d1e:	fff6c693          	not	a3,a3
   14d22:	2681                	sext.w	a3,a3
   14d24:	2e068963          	beqz	a3,15016 <__addtf3+0x93a>
   14d28:	dbe317e3          	bne	t1,t5,14ad6 <__addtf3+0x3fa>
   14d2c:	01c76e33          	or	t3,a4,t3
   14d30:	c40e08e3          	beqz	t3,14980 <__addtf3+0x2a4>
   14d34:	03275793          	srli	a5,a4,0x32
   14d38:	0017c793          	xori	a5,a5,1
   14d3c:	0038d693          	srli	a3,a7,0x3
   14d40:	8b85                	andi	a5,a5,1
   14d42:	03d71513          	slli	a0,a4,0x3d
   14d46:	8ef1                	and	a3,a3,a2
   14d48:	0792                	slli	a5,a5,0x4
   14d4a:	8d55                	or	a0,a0,a3
   14d4c:	00375593          	srli	a1,a4,0x3
   14d50:	b67d                	j	148fe <__addtf3+0x222>
   14d52:	03285793          	srli	a5,a6,0x32
   14d56:	0038d713          	srli	a4,a7,0x3
   14d5a:	0017c793          	xori	a5,a5,1
   14d5e:	8d79                	and	a0,a0,a4
   14d60:	8b85                	andi	a5,a5,1
   14d62:	03d81713          	slli	a4,a6,0x3d
   14d66:	0792                	slli	a5,a5,0x4
   14d68:	8d59                	or	a0,a0,a4
   14d6a:	00385593          	srli	a1,a6,0x3
   14d6e:	be41                	j	148fe <__addtf3+0x222>
   14d70:	dc0407e3          	beqz	s0,14b3e <__addtf3+0x462>
   14d74:	557d                	li	a0,-1
   14d76:	0057e793          	ori	a5,a5,5
   14d7a:	00355593          	srli	a1,a0,0x3
   14d7e:	ffe68493          	addi	s1,a3,-2
   14d82:	b19d                	j	149e8 <__addtf3+0x30c>
   14d84:	04000693          	li	a3,64
   14d88:	9e9d                	subw	a3,a3,a5
   14d8a:	00d71933          	sll	s2,a4,a3
   14d8e:	00fe5633          	srl	a2,t3,a5
   14d92:	00de16b3          	sll	a3,t3,a3
   14d96:	00c96933          	or	s2,s2,a2
   14d9a:	00d036b3          	snez	a3,a3
   14d9e:	00f75733          	srl	a4,a4,a5
   14da2:	00d96933          	or	s2,s2,a3
   14da6:	983a                	add	a6,a6,a4
   14da8:	bd6d                	j	14c62 <__addtf3+0x586>
   14daa:	23e68a63          	beq	a3,t5,14fde <__addtf3+0x902>
   14dae:	01cf87b3          	add	a5,t6,t3
   14db2:	9742                	add	a4,a4,a6
   14db4:	01f7bfb3          	sltu	t6,a5,t6
   14db8:	977e                	add	a4,a4,t6
   14dba:	8385                	srli	a5,a5,0x1
   14dbc:	03f71913          	slli	s2,a4,0x3f
   14dc0:	00f96933          	or	s2,s2,a5
   14dc4:	00175813          	srli	a6,a4,0x1
   14dc8:	8b9d                	andi	a5,a5,7
   14dca:	84b6                	mv	s1,a3
   14dcc:	b155                	j	14a70 <__addtf3+0x394>
   14dce:	23e30763          	beq	t1,t5,14ffc <__addtf3+0x920>
   14dd2:	883a                	mv	a6,a4
   14dd4:	8972                	mv	s2,t3
   14dd6:	849a                	mv	s1,t1
   14dd8:	8436                	mv	s0,a3
   14dda:	b169                	j	14a64 <__addtf3+0x388>
   14ddc:	41fe0933          	sub	s2,t3,t6
   14de0:	41070a33          	sub	s4,a4,a6
   14de4:	012e3e33          	sltu	t3,t3,s2
   14de8:	41ca0a33          	sub	s4,s4,t3
   14dec:	8436                	mv	s0,a3
   14dee:	ba65                	j	147a6 <__addtf3+0xca>
   14df0:	01cf8933          	add	s2,t6,t3
   14df4:	9742                	add	a4,a4,a6
   14df6:	01f93fb3          	sltu	t6,s2,t6
   14dfa:	01f70833          	add	a6,a4,t6
   14dfe:	b5b5                	j	14c6a <__addtf3+0x58e>
   14e00:	02088663          	beqz	a7,14e2c <__addtf3+0x750>
   14e04:	03285793          	srli	a5,a6,0x32
   14e08:	0017c793          	xori	a5,a5,1
   14e0c:	8b85                	andi	a5,a5,1
   14e0e:	0792                	slli	a5,a5,0x4
   14e10:	02930063          	beq	t1,s1,14e30 <__addtf3+0x754>
   14e14:	ae0597e3          	bnez	a1,14902 <__addtf3+0x226>
   14e18:	00351693          	slli	a3,a0,0x3
   14e1c:	03d81713          	slli	a4,a6,0x3d
   14e20:	828d                	srli	a3,a3,0x3
   14e22:	00d76533          	or	a0,a4,a3
   14e26:	00385593          	srli	a1,a6,0x3
   14e2a:	bcd1                	j	148fe <__addtf3+0x222>
   14e2c:	d29317e3          	bne	t1,s1,14b5a <__addtf3+0x47e>
   14e30:	d20583e3          	beqz	a1,14b56 <__addtf3+0x47a>
   14e34:	03275593          	srli	a1,a4,0x32
   14e38:	8985                	andi	a1,a1,1
   14e3a:	e191                	bnez	a1,14e3e <__addtf3+0x762>
   14e3c:	47c1                	li	a5,16
   14e3e:	ac0892e3          	bnez	a7,14902 <__addtf3+0x226>
   14e42:	060e                	slli	a2,a2,0x3
   14e44:	03d71593          	slli	a1,a4,0x3d
   14e48:	820d                	srli	a2,a2,0x3
   14e4a:	00b66533          	or	a0,a2,a1
   14e4e:	8436                	mv	s0,a3
   14e50:	00375593          	srli	a1,a4,0x3
   14e54:	b46d                	j	148fe <__addtf3+0x222>
   14e56:	41cf8933          	sub	s2,t6,t3
   14e5a:	40e80733          	sub	a4,a6,a4
   14e5e:	012fbfb3          	sltu	t6,t6,s2
   14e62:	41f70833          	sub	a6,a4,t6
   14e66:	b23d                	j	14794 <__addtf3+0xb8>
   14e68:	12058e63          	beqz	a1,14fa4 <__addtf3+0x8c8>
   14e6c:	4581                	li	a1,0
   14e6e:	883a                	mv	a6,a4
   14e70:	8ff2                	mv	t6,t3
   14e72:	8436                	mv	s0,a3
   14e74:	897e                	mv	s2,t6
   14e76:	ba51                	j	1480a <__addtf3+0x12e>
   14e78:	897e                	mv	s2,t6
   14e7a:	bfe495e3          	bne	s1,t5,14a64 <__addtf3+0x388>
   14e7e:	01f867b3          	or	a5,a6,t6
   14e82:	dc0788e3          	beqz	a5,14c52 <__addtf3+0x576>
   14e86:	03285793          	srli	a5,a6,0x32
   14e8a:	0017c793          	xori	a5,a5,1
   14e8e:	0792                	slli	a5,a5,0x4
   14e90:	b669                	j	14a1a <__addtf3+0x33e>
   14e92:	00f6f613          	andi	a2,a3,15
   14e96:	4511                	li	a0,4
   14e98:	98a60de3          	beq	a2,a0,14832 <__addtf3+0x156>
   14e9c:	ffc6b693          	sltiu	a3,a3,-4
   14ea0:	0016c693          	xori	a3,a3,1
   14ea4:	1682                	slli	a3,a3,0x20
   14ea6:	9281                	srli	a3,a3,0x20
   14ea8:	9736                	add	a4,a4,a3
   14eaa:	b261                	j	14832 <__addtf3+0x156>
   14eac:	4785                	li	a5,1
   14eae:	980412e3          	bnez	s0,14832 <__addtf3+0x156>
   14eb2:	ff86b693          	sltiu	a3,a3,-8
   14eb6:	0016c693          	xori	a3,a3,1
   14eba:	1682                	slli	a3,a3,0x20
   14ebc:	9281                	srli	a3,a3,0x20
   14ebe:	9736                	add	a4,a4,a3
   14ec0:	ba8d                	j	14832 <__addtf3+0x156>
   14ec2:	4785                	li	a5,1
   14ec4:	960407e3          	beqz	s0,14832 <__addtf3+0x156>
   14ec8:	b7ed                	j	14eb2 <__addtf3+0x7d6>
   14eca:	02098863          	beqz	s3,14efa <__addtf3+0x81e>
   14ece:	478d                	li	a5,3
   14ed0:	1cf98763          	beq	s3,a5,1509e <__addtf3+0x9c2>
   14ed4:	4689                	li	a3,2
   14ed6:	4795                	li	a5,5
   14ed8:	bad99de3          	bne	s3,a3,14a92 <__addtf3+0x3b6>
   14edc:	aa0413e3          	bnez	s0,14982 <__addtf3+0x2a6>
   14ee0:	587d                	li	a6,-1
   14ee2:	597d                	li	s2,-1
   14ee4:	ffe70493          	addi	s1,a4,-2
   14ee8:	ba95                	j	1485c <__addtf3+0x180>
   14eea:	16ce                	slli	a3,a3,0x33
   14eec:	00d876b3          	and	a3,a6,a3
   14ef0:	96071ae3          	bnez	a4,14864 <__addtf3+0x188>
   14ef4:	960788e3          	beqz	a5,14864 <__addtf3+0x188>
   14ef8:	b285                	j	14858 <__addtf3+0x17c>
   14efa:	4795                	li	a5,5
   14efc:	b459                	j	14982 <__addtf3+0x2a6>
   14efe:	01f86fb3          	or	t6,a6,t6
   14f02:	a60f8fe3          	beqz	t6,14980 <__addtf3+0x2a4>
   14f06:	03285793          	srli	a5,a6,0x32
   14f0a:	0017c793          	xori	a5,a5,1
   14f0e:	0038d693          	srli	a3,a7,0x3
   14f12:	8b85                	andi	a5,a5,1
   14f14:	03d81713          	slli	a4,a6,0x3d
   14f18:	8ee9                	and	a3,a3,a0
   14f1a:	0792                	slli	a5,a5,0x4
   14f1c:	00d76533          	or	a0,a4,a3
   14f20:	00385593          	srli	a1,a6,0x3
   14f24:	bae9                	j	148fe <__addtf3+0x222>
   14f26:	01f86933          	or	s2,a6,t6
   14f2a:	01203933          	snez	s2,s2
   14f2e:	bef1                	j	14b0a <__addtf3+0x42e>
   14f30:	fc0e879b          	addiw	a5,t4,-64
   14f34:	04000613          	li	a2,64
   14f38:	00f857b3          	srl	a5,a6,a5
   14f3c:	00ce8a63          	beq	t4,a2,14f50 <__addtf3+0x874>
   14f40:	08000613          	li	a2,128
   14f44:	41d6063b          	subw	a2,a2,t4
   14f48:	00c81633          	sll	a2,a6,a2
   14f4c:	00cfefb3          	or	t6,t6,a2
   14f50:	01f03933          	snez	s2,t6
   14f54:	00f96933          	or	s2,s2,a5
   14f58:	b375                	j	14d04 <__addtf3+0x628>
   14f5a:	0de48763          	beq	s1,t5,15028 <__addtf3+0x94c>
   14f5e:	17e30863          	beq	t1,t5,150ce <__addtf3+0x9f2>
   14f62:	c6fd                	beqz	a3,15050 <__addtf3+0x974>
   14f64:	01c76e33          	or	t3,a4,t3
   14f68:	980e1de3          	bnez	t3,14902 <__addtf3+0x226>
   14f6c:	050e                	slli	a0,a0,0x3
   14f6e:	810d                	srli	a0,a0,0x3
   14f70:	03d81713          	slli	a4,a6,0x3d
   14f74:	8d59                	or	a0,a0,a4
   14f76:	00385593          	srli	a1,a6,0x3
   14f7a:	b251                	j	148fe <__addtf3+0x222>
   14f7c:	41fe0933          	sub	s2,t3,t6
   14f80:	41070733          	sub	a4,a4,a6
   14f84:	012e3e33          	sltu	t3,t3,s2
   14f88:	41c70833          	sub	a6,a4,t3
   14f8c:	849a                	mv	s1,t1
   14f8e:	8436                	mv	s0,a3
   14f90:	805ff06f          	j	14794 <__addtf3+0xb8>
   14f94:	8436                	mv	s0,a3
   14f96:	b2ed                	j	14980 <__addtf3+0x2a4>
   14f98:	11e30c63          	beq	t1,t5,150b0 <__addtf3+0x9d4>
   14f9c:	883a                	mv	a6,a4
   14f9e:	8972                	mv	s2,t3
   14fa0:	849a                	mv	s1,t1
   14fa2:	b4c9                	j	14a64 <__addtf3+0x388>
   14fa4:	19f9                	addi	s3,s3,-2
   14fa6:	0019b413          	seqz	s0,s3
   14faa:	4501                	li	a0,0
   14fac:	bc35                	j	149e8 <__addtf3+0x30c>
   14fae:	883a                	mv	a6,a4
   14fb0:	8972                	mv	s2,t3
   14fb2:	b881                	j	14802 <__addtf3+0x126>
   14fb4:	fc06879b          	addiw	a5,a3,-64
   14fb8:	04000613          	li	a2,64
   14fbc:	00f857b3          	srl	a5,a6,a5
   14fc0:	00c68a63          	beq	a3,a2,14fd4 <__addtf3+0x8f8>
   14fc4:	08000613          	li	a2,128
   14fc8:	40d606bb          	subw	a3,a2,a3
   14fcc:	00d816b3          	sll	a3,a6,a3
   14fd0:	00dfefb3          	or	t6,t6,a3
   14fd4:	01f03933          	snez	s2,t6
   14fd8:	00f96933          	or	s2,s2,a5
   14fdc:	b63d                	j	14b0a <__addtf3+0x42e>
   14fde:	f0098ee3          	beqz	s3,14efa <__addtf3+0x81e>
   14fe2:	478d                	li	a5,3
   14fe4:	10f98263          	beq	s3,a5,150e8 <__addtf3+0xa0c>
   14fe8:	4709                	li	a4,2
   14fea:	4795                	li	a5,5
   14fec:	aae993e3          	bne	s3,a4,14a92 <__addtf3+0x3b6>
   14ff0:	980419e3          	bnez	s0,14982 <__addtf3+0x2a6>
   14ff4:	587d                	li	a6,-1
   14ff6:	597d                	li	s2,-1
   14ff8:	84ae                	mv	s1,a1
   14ffa:	b08d                	j	1485c <__addtf3+0x180>
   14ffc:	01c767b3          	or	a5,a4,t3
   15000:	c7e9                	beqz	a5,150ca <__addtf3+0x9ee>
   15002:	03275793          	srli	a5,a4,0x32
   15006:	0017c793          	xori	a5,a5,1
   1500a:	8b85                	andi	a5,a5,1
   1500c:	0792                	slli	a5,a5,0x4
   1500e:	883a                	mv	a6,a4
   15010:	8ff2                	mv	t6,t3
   15012:	8436                	mv	s0,a3
   15014:	b419                	j	14a1a <__addtf3+0x33e>
   15016:	01cf8933          	add	s2,t6,t3
   1501a:	9742                	add	a4,a4,a6
   1501c:	01c93e33          	sltu	t3,s2,t3
   15020:	01c70833          	add	a6,a4,t3
   15024:	849a                	mv	s1,t1
   15026:	b191                	j	14c6a <__addtf3+0x58e>
   15028:	cacd                	beqz	a3,150da <__addtf3+0x9fe>
   1502a:	03285793          	srli	a5,a6,0x32
   1502e:	0017c793          	xori	a5,a5,1
   15032:	8b85                	andi	a5,a5,1
   15034:	0792                	slli	a5,a5,0x4
   15036:	f29317e3          	bne	t1,s1,14f64 <__addtf3+0x888>
   1503a:	01c76e33          	or	t3,a4,t3
   1503e:	f20e07e3          	beqz	t3,14f6c <__addtf3+0x890>
   15042:	03275593          	srli	a1,a4,0x32
   15046:	8985                	andi	a1,a1,1
   15048:	e191                	bnez	a1,1504c <__addtf3+0x970>
   1504a:	47c1                	li	a5,16
   1504c:	8a069be3          	bnez	a3,14902 <__addtf3+0x226>
   15050:	060e                	slli	a2,a2,0x3
   15052:	820d                	srli	a2,a2,0x3
   15054:	03d71693          	slli	a3,a4,0x3d
   15058:	00d66533          	or	a0,a2,a3
   1505c:	00375593          	srli	a1,a4,0x3
   15060:	b879                	j	148fe <__addtf3+0x222>
   15062:	00c565b3          	or	a1,a0,a2
   15066:	dd9d                	beqz	a1,14fa4 <__addtf3+0x8c8>
   15068:	8faa                	mv	t6,a0
   1506a:	00757593          	andi	a1,a0,7
   1506e:	8832                	mv	a6,a2
   15070:	897e                	mv	s2,t6
   15072:	f98ff06f          	j	1480a <__addtf3+0x12e>
   15076:	01c76e33          	or	t3,a4,t3
   1507a:	900e03e3          	beqz	t3,14980 <__addtf3+0x2a4>
   1507e:	03275793          	srli	a5,a4,0x32
   15082:	0038d513          	srli	a0,a7,0x3
   15086:	0017c793          	xori	a5,a5,1
   1508a:	8b85                	andi	a5,a5,1
   1508c:	8e69                	and	a2,a2,a0
   1508e:	03d71693          	slli	a3,a4,0x3d
   15092:	0792                	slli	a5,a5,0x4
   15094:	00d66533          	or	a0,a2,a3
   15098:	00375593          	srli	a1,a4,0x3
   1509c:	b08d                	j	148fe <__addtf3+0x222>
   1509e:	e4040ee3          	beqz	s0,14efa <__addtf3+0x81e>
   150a2:	ffe70493          	addi	s1,a4,-2
   150a6:	4795                	li	a5,5
   150a8:	587d                	li	a6,-1
   150aa:	597d                	li	s2,-1
   150ac:	fb0ff06f          	j	1485c <__addtf3+0x180>
   150b0:	01c767b3          	or	a5,a4,t3
   150b4:	b8078fe3          	beqz	a5,14c52 <__addtf3+0x576>
   150b8:	03275793          	srli	a5,a4,0x32
   150bc:	0017c793          	xori	a5,a5,1
   150c0:	8b85                	andi	a5,a5,1
   150c2:	0792                	slli	a5,a5,0x4
   150c4:	883a                	mv	a6,a4
   150c6:	8ff2                	mv	t6,t3
   150c8:	ba89                	j	14a1a <__addtf3+0x33e>
   150ca:	8436                	mv	s0,a3
   150cc:	b659                	j	14c52 <__addtf3+0x576>
   150ce:	01c76e33          	or	t3,a4,t3
   150d2:	f60e18e3          	bnez	t3,15042 <__addtf3+0x966>
   150d6:	dead                	beqz	a3,15050 <__addtf3+0x974>
   150d8:	bd51                	j	14f6c <__addtf3+0x890>
   150da:	f6931be3          	bne	t1,s1,15050 <__addtf3+0x974>
   150de:	01c76e33          	or	t3,a4,t3
   150e2:	f60e10e3          	bnez	t3,15042 <__addtf3+0x966>
   150e6:	b7ad                	j	15050 <__addtf3+0x974>
   150e8:	e00409e3          	beqz	s0,14efa <__addtf3+0x81e>
   150ec:	84ae                	mv	s1,a1
   150ee:	4795                	li	a5,5
   150f0:	587d                	li	a6,-1
   150f2:	597d                	li	s2,-1
   150f4:	f68ff06f          	j	1485c <__addtf3+0x180>

00000000000150f8 <__eqtf2>:
   150f8:	832a                	mv	t1,a0
   150fa:	002027f3          	frrm	a5
   150fe:	6721                	lui	a4,0x8
   15100:	177d                	addi	a4,a4,-1
   15102:	0305d813          	srli	a6,a1,0x30
   15106:	57fd                	li	a5,-1
   15108:	83c1                	srli	a5,a5,0x10
   1510a:	0306d893          	srli	a7,a3,0x30
   1510e:	00e87833          	and	a6,a6,a4
   15112:	00f5fe33          	and	t3,a1,a5
   15116:	00e8f8b3          	and	a7,a7,a4
   1511a:	8ff5                	and	a5,a5,a3
   1511c:	91fd                	srli	a1,a1,0x3f
   1511e:	92fd                	srli	a3,a3,0x3f
   15120:	02e80063          	beq	a6,a4,15140 <__eqtf2+0x48>
   15124:	00e88663          	beq	a7,a4,15130 <__eqtf2+0x38>
   15128:	4505                	li	a0,1
   1512a:	03180463          	beq	a6,a7,15152 <__eqtf2+0x5a>
   1512e:	8082                	ret
   15130:	8e5d                	or	a2,a2,a5
   15132:	c609                	beqz	a2,1513c <__eqtf2+0x44>
   15134:	93bd                	srli	a5,a5,0x2f
   15136:	e399                	bnez	a5,1513c <__eqtf2+0x44>
   15138:	00186073          	csrsi	fflags,16
   1513c:	4505                	li	a0,1
   1513e:	8082                	ret
   15140:	00ae6733          	or	a4,t3,a0
   15144:	e71d                	bnez	a4,15172 <__eqtf2+0x7a>
   15146:	4505                	li	a0,1
   15148:	ff0893e3          	bne	a7,a6,1512e <__eqtf2+0x36>
   1514c:	00c7e733          	or	a4,a5,a2
   15150:	f375                	bnez	a4,15134 <__eqtf2+0x3c>
   15152:	4505                	li	a0,1
   15154:	fcfe1de3          	bne	t3,a5,1512e <__eqtf2+0x36>
   15158:	fcc31be3          	bne	t1,a2,1512e <__eqtf2+0x36>
   1515c:	4501                	li	a0,0
   1515e:	fcd588e3          	beq	a1,a3,1512e <__eqtf2+0x36>
   15162:	4505                	li	a0,1
   15164:	fc0815e3          	bnez	a6,1512e <__eqtf2+0x36>
   15168:	006e6e33          	or	t3,t3,t1
   1516c:	01c03533          	snez	a0,t3
   15170:	8082                	ret
   15172:	02fe5e13          	srli	t3,t3,0x2f
   15176:	fc0e01e3          	beqz	t3,15138 <__eqtf2+0x40>
   1517a:	4505                	li	a0,1
   1517c:	fb0899e3          	bne	a7,a6,1512e <__eqtf2+0x36>
   15180:	8e5d                	or	a2,a2,a5
   15182:	fa4d                	bnez	a2,15134 <__eqtf2+0x3c>
   15184:	8082                	ret

0000000000015186 <__multf3>:
   15186:	7159                	addi	sp,sp,-112
   15188:	f0a2                	sd	s0,96(sp)
   1518a:	e8ca                	sd	s2,80(sp)
   1518c:	ec66                	sd	s9,24(sp)
   1518e:	f486                	sd	ra,104(sp)
   15190:	eca6                	sd	s1,88(sp)
   15192:	e4ce                	sd	s3,72(sp)
   15194:	e0d2                	sd	s4,64(sp)
   15196:	fc56                	sd	s5,56(sp)
   15198:	f85a                	sd	s6,48(sp)
   1519a:	f45e                	sd	s7,40(sp)
   1519c:	f062                	sd	s8,32(sp)
   1519e:	e86a                	sd	s10,16(sp)
   151a0:	e46e                	sd	s11,8(sp)
   151a2:	842a                	mv	s0,a0
   151a4:	8cb2                	mv	s9,a2
   151a6:	8936                	mv	s2,a3
   151a8:	00202a73          	frrm	s4
   151ac:	6721                	lui	a4,0x8
   151ae:	0305d793          	srli	a5,a1,0x30
   151b2:	177d                	addi	a4,a4,-1
   151b4:	01059a93          	slli	s5,a1,0x10
   151b8:	8ff9                	and	a5,a5,a4
   151ba:	2a01                	sext.w	s4,s4
   151bc:	010ada93          	srli	s5,s5,0x10
   151c0:	03f5dc13          	srli	s8,a1,0x3f
   151c4:	38078063          	beqz	a5,15544 <__multf3+0x3be>
   151c8:	0007881b          	sext.w	a6,a5
   151cc:	30e78a63          	beq	a5,a4,154e0 <__multf3+0x35a>
   151d0:	0a8e                	slli	s5,s5,0x3
   151d2:	03d55713          	srli	a4,a0,0x3d
   151d6:	01576733          	or	a4,a4,s5
   151da:	7871                	lui	a6,0xffffc
   151dc:	4a85                	li	s5,1
   151de:	1ace                	slli	s5,s5,0x33
   151e0:	0805                	addi	a6,a6,1
   151e2:	01576ab3          	or	s5,a4,s5
   151e6:	00351b93          	slli	s7,a0,0x3
   151ea:	01078db3          	add	s11,a5,a6
   151ee:	4481                	li	s1,0
   151f0:	4d01                	li	s10,0
   151f2:	4981                	li	s3,0
   151f4:	6721                	lui	a4,0x8
   151f6:	03095693          	srli	a3,s2,0x30
   151fa:	fff70793          	addi	a5,a4,-1 # 7fff <exit-0x8121>
   151fe:	01091413          	slli	s0,s2,0x10
   15202:	8efd                	and	a3,a3,a5
   15204:	8b66                	mv	s6,s9
   15206:	8041                	srli	s0,s0,0x10
   15208:	03f95913          	srli	s2,s2,0x3f
   1520c:	2e068463          	beqz	a3,154f4 <__multf3+0x36e>
   15210:	0006851b          	sext.w	a0,a3
   15214:	04f68163          	beq	a3,a5,15256 <__multf3+0xd0>
   15218:	040e                	slli	s0,s0,0x3
   1521a:	03dcd793          	srli	a5,s9,0x3d
   1521e:	7571                	lui	a0,0xffffc
   15220:	8fc1                	or	a5,a5,s0
   15222:	0505                	addi	a0,a0,1
   15224:	4405                	li	s0,1
   15226:	9536                	add	a0,a0,a3
   15228:	144e                	slli	s0,s0,0x33
   1522a:	8c5d                	or	s0,s0,a5
   1522c:	956e                	add	a0,a0,s11
   1522e:	012c47b3          	xor	a5,s8,s2
   15232:	4729                	li	a4,10
   15234:	003c9b13          	slli	s6,s9,0x3
   15238:	4581                	li	a1,0
   1523a:	863e                	mv	a2,a5
   1523c:	00150813          	addi	a6,a0,1 # ffffffffffffc001 <__BSS_END__+0xfffffffffffe22e9>
   15240:	02975c63          	bge	a4,s1,15278 <__multf3+0xf2>
   15244:	47ad                	li	a5,11
   15246:	8662                	mv	a2,s8
   15248:	0af49763          	bne	s1,a5,152f6 <__multf3+0x170>
   1524c:	864a                	mv	a2,s2
   1524e:	8aa2                	mv	s5,s0
   15250:	8bda                	mv	s7,s6
   15252:	8d2e                	mv	s10,a1
   15254:	a04d                	j	152f6 <__multf3+0x170>
   15256:	008ce7b3          	or	a5,s9,s0
   1525a:	956e                	add	a0,a0,s11
   1525c:	e7b5                	bnez	a5,152c8 <__multf3+0x142>
   1525e:	012c47b3          	xor	a5,s8,s2
   15262:	0024e493          	ori	s1,s1,2
   15266:	45a9                	li	a1,10
   15268:	863e                	mv	a2,a5
   1526a:	00ed8833          	add	a6,s11,a4
   1526e:	4401                	li	s0,0
   15270:	4b01                	li	s6,0
   15272:	3a95cd63          	blt	a1,s1,1562c <__multf3+0x4a6>
   15276:	4589                	li	a1,2
   15278:	4709                	li	a4,2
   1527a:	06974863          	blt	a4,s1,152ea <__multf3+0x164>
   1527e:	14fd                	addi	s1,s1,-1
   15280:	4685                	li	a3,1
   15282:	0896ee63          	bltu	a3,s1,1531e <__multf3+0x198>
   15286:	24e58763          	beq	a1,a4,154d4 <__multf3+0x34e>
   1528a:	4785                	li	a5,1
   1528c:	2ef59f63          	bne	a1,a5,1558a <__multf3+0x404>
   15290:	87b2                	mv	a5,a2
   15292:	4681                	li	a3,0
   15294:	4401                	li	s0,0
   15296:	4501                	li	a0,0
   15298:	07be                	slli	a5,a5,0xf
   1529a:	01041593          	slli	a1,s0,0x10
   1529e:	8fd5                	or	a5,a5,a3
   152a0:	17c2                	slli	a5,a5,0x30
   152a2:	81c1                	srli	a1,a1,0x10
   152a4:	8ddd                	or	a1,a1,a5
   152a6:	44099963          	bnez	s3,156f8 <__multf3+0x572>
   152aa:	70a6                	ld	ra,104(sp)
   152ac:	7406                	ld	s0,96(sp)
   152ae:	64e6                	ld	s1,88(sp)
   152b0:	6946                	ld	s2,80(sp)
   152b2:	69a6                	ld	s3,72(sp)
   152b4:	6a06                	ld	s4,64(sp)
   152b6:	7ae2                	ld	s5,56(sp)
   152b8:	7b42                	ld	s6,48(sp)
   152ba:	7ba2                	ld	s7,40(sp)
   152bc:	7c02                	ld	s8,32(sp)
   152be:	6ce2                	ld	s9,24(sp)
   152c0:	6d42                	ld	s10,16(sp)
   152c2:	6da2                	ld	s11,8(sp)
   152c4:	6165                	addi	sp,sp,112
   152c6:	8082                	ret
   152c8:	02f45793          	srli	a5,s0,0x2f
   152cc:	8b85                	andi	a5,a5,1
   152ce:	0034e493          	ori	s1,s1,3
   152d2:	e391                	bnez	a5,152d6 <__multf3+0x150>
   152d4:	49c1                	li	s3,16
   152d6:	65a1                	lui	a1,0x8
   152d8:	012c47b3          	xor	a5,s8,s2
   152dc:	4729                	li	a4,10
   152de:	00bd8833          	add	a6,s11,a1
   152e2:	863e                	mv	a2,a5
   152e4:	458d                	li	a1,3
   152e6:	34974463          	blt	a4,s1,1562e <__multf3+0x4a8>
   152ea:	4705                	li	a4,1
   152ec:	00971733          	sll	a4,a4,s1
   152f0:	53077693          	andi	a3,a4,1328
   152f4:	ce91                	beqz	a3,15310 <__multf3+0x18a>
   152f6:	4789                	li	a5,2
   152f8:	1cfd0e63          	beq	s10,a5,154d4 <__multf3+0x34e>
   152fc:	478d                	li	a5,3
   152fe:	4efd0f63          	beq	s10,a5,157fc <__multf3+0x676>
   15302:	85ea                	mv	a1,s10
   15304:	4785                	li	a5,1
   15306:	8456                	mv	s0,s5
   15308:	8b5e                	mv	s6,s7
   1530a:	f8f583e3          	beq	a1,a5,15290 <__multf3+0x10a>
   1530e:	acb5                	j	1558a <__multf3+0x404>
   15310:	24077693          	andi	a3,a4,576
   15314:	48069b63          	bnez	a3,157aa <__multf3+0x624>
   15318:	08877713          	andi	a4,a4,136
   1531c:	fb05                	bnez	a4,1524c <__multf3+0xc6>
   1531e:	577d                	li	a4,-1
   15320:	9301                	srli	a4,a4,0x20
   15322:	00ebf6b3          	and	a3,s7,a4
   15326:	020bd493          	srli	s1,s7,0x20
   1532a:	020b5313          	srli	t1,s6,0x20
   1532e:	00eb7733          	and	a4,s6,a4
   15332:	02d703b3          	mul	t2,a4,a3
   15336:	017a8eb3          	add	t4,s5,s7
   1533a:	016408b3          	add	a7,s0,s6
   1533e:	017ebf33          	sltu	t5,t4,s7
   15342:	0168bfb3          	sltu	t6,a7,s6
   15346:	8bfa                	mv	s7,t5
   15348:	8b7e                	mv	s6,t6
   1534a:	02e48733          	mul	a4,s1,a4
   1534e:	0203d593          	srli	a1,t2,0x20
   15352:	02d306b3          	mul	a3,t1,a3
   15356:	96ba                	add	a3,a3,a4
   15358:	95b6                	add	a1,a1,a3
   1535a:	026484b3          	mul	s1,s1,t1
   1535e:	00e5f563          	bgeu	a1,a4,15368 <__multf3+0x1e2>
   15362:	4705                	li	a4,1
   15364:	1702                	slli	a4,a4,0x20
   15366:	94ba                	add	s1,s1,a4
   15368:	577d                	li	a4,-1
   1536a:	9301                	srli	a4,a4,0x20
   1536c:	00eef6b3          	and	a3,t4,a4
   15370:	00e8f333          	and	t1,a7,a4
   15374:	020ed913          	srli	s2,t4,0x20
   15378:	0208d293          	srli	t0,a7,0x20
   1537c:	02d30c33          	mul	s8,t1,a3
   15380:	00e5fe33          	and	t3,a1,a4
   15384:	1e02                	slli	t3,t3,0x20
   15386:	00e3f733          	and	a4,t2,a4
   1538a:	9e3a                	add	t3,t3,a4
   1538c:	9181                	srli	a1,a1,0x20
   1538e:	95a6                	add	a1,a1,s1
   15390:	02690333          	mul	t1,s2,t1
   15394:	020c5713          	srli	a4,s8,0x20
   15398:	02d286b3          	mul	a3,t0,a3
   1539c:	969a                	add	a3,a3,t1
   1539e:	9736                	add	a4,a4,a3
   153a0:	02590933          	mul	s2,s2,t0
   153a4:	00677563          	bgeu	a4,t1,153ae <__multf3+0x228>
   153a8:	4685                	li	a3,1
   153aa:	1682                	slli	a3,a3,0x20
   153ac:	9936                	add	s2,s2,a3
   153ae:	56fd                	li	a3,-1
   153b0:	9281                	srli	a3,a3,0x20
   153b2:	020ad493          	srli	s1,s5,0x20
   153b6:	02045c93          	srli	s9,s0,0x20
   153ba:	00dafab3          	and	s5,s5,a3
   153be:	8c75                	and	s0,s0,a3
   153c0:	028a83b3          	mul	t2,s5,s0
   153c4:	00d772b3          	and	t0,a4,a3
   153c8:	1282                	slli	t0,t0,0x20
   153ca:	00dc7c33          	and	s8,s8,a3
   153ce:	9301                	srli	a4,a4,0x20
   153d0:	92e2                	add	t0,t0,s8
   153d2:	02848433          	mul	s0,s1,s0
   153d6:	0203d313          	srli	t1,t2,0x20
   153da:	035c8ab3          	mul	s5,s9,s5
   153de:	9aa2                	add	s5,s5,s0
   153e0:	9356                	add	t1,t1,s5
   153e2:	039484b3          	mul	s1,s1,s9
   153e6:	00837563          	bgeu	t1,s0,153f0 <__multf3+0x26a>
   153ea:	4685                	li	a3,1
   153ec:	1682                	slli	a3,a3,0x20
   153ee:	94b6                	add	s1,s1,a3
   153f0:	92ae                	add	t0,t0,a1
   153f2:	00b2b6b3          	sltu	a3,t0,a1
   153f6:	9736                	add	a4,a4,a3
   153f8:	41600b33          	neg	s6,s6
   153fc:	01270433          	add	s0,a4,s2
   15400:	01db7b33          	and	s6,s6,t4
   15404:	41700bb3          	neg	s7,s7
   15408:	5efd                	li	t4,-1
   1540a:	9b22                	add	s6,s6,s0
   1540c:	020ede93          	srli	t4,t4,0x20
   15410:	01ff7f33          	and	t5,t5,t6
   15414:	011bfbb3          	and	s7,s7,a7
   15418:	00d436b3          	sltu	a3,s0,a3
   1541c:	9bda                	add	s7,s7,s6
   1541e:	01d37733          	and	a4,t1,t4
   15422:	96fa                	add	a3,a3,t5
   15424:	41c28fb3          	sub	t6,t0,t3
   15428:	008b3f33          	sltu	t5,s6,s0
   1542c:	01d3f3b3          	and	t2,t2,t4
   15430:	40bb88b3          	sub	a7,s7,a1
   15434:	96fa                	add	a3,a3,t5
   15436:	02035313          	srli	t1,t1,0x20
   1543a:	1702                	slli	a4,a4,0x20
   1543c:	016bbeb3          	sltu	t4,s7,s6
   15440:	01f2bf33          	sltu	t5,t0,t6
   15444:	971e                	add	a4,a4,t2
   15446:	9326                	add	t1,t1,s1
   15448:	011bb3b3          	sltu	t2,s7,a7
   1544c:	96f6                	add	a3,a3,t4
   1544e:	41e888b3          	sub	a7,a7,t5
   15452:	01f2f463          	bgeu	t0,t6,1545a <__multf3+0x2d4>
   15456:	3b758163          	beq	a1,s7,157f8 <__multf3+0x672>
   1545a:	40ef8f33          	sub	t5,t6,a4
   1545e:	406885b3          	sub	a1,a7,t1
   15462:	01efbeb3          	sltu	t4,t6,t5
   15466:	969a                	add	a3,a3,t1
   15468:	00b8b8b3          	sltu	a7,a7,a1
   1546c:	41d70333          	sub	t1,a4,t4
   15470:	01eff663          	bgeu	t6,t5,1547c <__multf3+0x2f6>
   15474:	0015be93          	seqz	t4,a1
   15478:	011ee8b3          	or	a7,t4,a7
   1547c:	959a                	add	a1,a1,t1
   1547e:	00e5b433          	sltu	s0,a1,a4
   15482:	9436                	add	s0,s0,a3
   15484:	40740433          	sub	s0,s0,t2
   15488:	41140433          	sub	s0,s0,a7
   1548c:	00df1b13          	slli	s6,t5,0xd
   15490:	0436                	slli	s0,s0,0xd
   15492:	01cb6b33          	or	s6,s6,t3
   15496:	033f5713          	srli	a4,t5,0x33
   1549a:	03445693          	srli	a3,s0,0x34
   1549e:	01603b33          	snez	s6,s6
   154a2:	0335d893          	srli	a7,a1,0x33
   154a6:	00eb6b33          	or	s6,s6,a4
   154aa:	05b6                	slli	a1,a1,0xd
   154ac:	0016f713          	andi	a4,a3,1
   154b0:	01146433          	or	s0,s0,a7
   154b4:	00bb6b33          	or	s6,s6,a1
   154b8:	cb79                	beqz	a4,1558e <__multf3+0x408>
   154ba:	001b5713          	srli	a4,s6,0x1
   154be:	001b7b13          	andi	s6,s6,1
   154c2:	03f41693          	slli	a3,s0,0x3f
   154c6:	01676733          	or	a4,a4,s6
   154ca:	00d76b33          	or	s6,a4,a3
   154ce:	8005                	srli	s0,s0,0x1
   154d0:	8542                	mv	a0,a6
   154d2:	a875                	j	1558e <__multf3+0x408>
   154d4:	66a1                	lui	a3,0x8
   154d6:	87b2                	mv	a5,a2
   154d8:	16fd                	addi	a3,a3,-1
   154da:	4401                	li	s0,0
   154dc:	4501                	li	a0,0
   154de:	bb6d                	j	15298 <__multf3+0x112>
   154e0:	00aaebb3          	or	s7,s5,a0
   154e4:	100b9363          	bnez	s7,155ea <__multf3+0x464>
   154e8:	4a81                	li	s5,0
   154ea:	44a1                	li	s1,8
   154ec:	8dc2                	mv	s11,a6
   154ee:	4d09                	li	s10,2
   154f0:	4981                	li	s3,0
   154f2:	b309                	j	151f4 <__multf3+0x6e>
   154f4:	008ce7b3          	or	a5,s9,s0
   154f8:	10078b63          	beqz	a5,1560e <__multf3+0x488>
   154fc:	22040363          	beqz	s0,15722 <__multf3+0x59c>
   15500:	8522                	mv	a0,s0
   15502:	064010ef          	jal	ra,16566 <__clzdi2>
   15506:	0005071b          	sext.w	a4,a0
   1550a:	ff15079b          	addiw	a5,a0,-15
   1550e:	03d00693          	li	a3,61
   15512:	00378b1b          	addiw	s6,a5,3
   15516:	40f687bb          	subw	a5,a3,a5
   1551a:	01641433          	sll	s0,s0,s6
   1551e:	00fcd7b3          	srl	a5,s9,a5
   15522:	8c5d                	or	s0,s0,a5
   15524:	016c9b33          	sll	s6,s9,s6
   15528:	7571                	lui	a0,0xffffc
   1552a:	0545                	addi	a0,a0,17
   1552c:	8d19                	sub	a0,a0,a4
   1552e:	956e                	add	a0,a0,s11
   15530:	012c47b3          	xor	a5,s8,s2
   15534:	4729                	li	a4,10
   15536:	4581                	li	a1,0
   15538:	863e                	mv	a2,a5
   1553a:	00150813          	addi	a6,a0,1 # ffffffffffffc001 <__BSS_END__+0xfffffffffffe22e9>
   1553e:	d09743e3          	blt	a4,s1,15244 <__multf3+0xbe>
   15542:	bb1d                	j	15278 <__multf3+0xf2>
   15544:	00aaebb3          	or	s7,s5,a0
   15548:	0a0b8d63          	beqz	s7,15602 <__multf3+0x47c>
   1554c:	1a0a8963          	beqz	s5,156fe <__multf3+0x578>
   15550:	8556                	mv	a0,s5
   15552:	014010ef          	jal	ra,16566 <__clzdi2>
   15556:	0005071b          	sext.w	a4,a0
   1555a:	ff15079b          	addiw	a5,a0,-15
   1555e:	03d00693          	li	a3,61
   15562:	00378b9b          	addiw	s7,a5,3
   15566:	40f687bb          	subw	a5,a3,a5
   1556a:	017a9ab3          	sll	s5,s5,s7
   1556e:	00f457b3          	srl	a5,s0,a5
   15572:	0157eab3          	or	s5,a5,s5
   15576:	01741bb3          	sll	s7,s0,s7
   1557a:	7871                	lui	a6,0xffffc
   1557c:	0845                	addi	a6,a6,17
   1557e:	40e80db3          	sub	s11,a6,a4
   15582:	4481                	li	s1,0
   15584:	4d01                	li	s10,0
   15586:	4981                	li	s3,0
   15588:	b1b5                	j	151f4 <__multf3+0x6e>
   1558a:	87b2                	mv	a5,a2
   1558c:	8542                	mv	a0,a6
   1558e:	6711                	lui	a4,0x4
   15590:	177d                	addi	a4,a4,-1
   15592:	972a                	add	a4,a4,a0
   15594:	0ae05563          	blez	a4,1563e <__multf3+0x4b8>
   15598:	007b7693          	andi	a3,s6,7
   1559c:	ca99                	beqz	a3,155b2 <__multf3+0x42c>
   1559e:	4689                	li	a3,2
   155a0:	0019e993          	ori	s3,s3,1
   155a4:	2ada0263          	beq	s4,a3,15848 <__multf3+0x6c2>
   155a8:	468d                	li	a3,3
   155aa:	22da0e63          	beq	s4,a3,157e6 <__multf3+0x660>
   155ae:	220a0063          	beqz	s4,157ce <__multf3+0x648>
   155b2:	03445693          	srli	a3,s0,0x34
   155b6:	8a85                	andi	a3,a3,1
   155b8:	c699                	beqz	a3,155c6 <__multf3+0x440>
   155ba:	577d                	li	a4,-1
   155bc:	1752                	slli	a4,a4,0x34
   155be:	177d                	addi	a4,a4,-1
   155c0:	8c79                	and	s0,s0,a4
   155c2:	6711                	lui	a4,0x4
   155c4:	972a                	add	a4,a4,a0
   155c6:	66a1                	lui	a3,0x8
   155c8:	ffe68593          	addi	a1,a3,-2 # 7ffe <exit-0x8122>
   155cc:	1ce5c063          	blt	a1,a4,1578c <__multf3+0x606>
   155d0:	16fd                	addi	a3,a3,-1
   155d2:	8ef9                	and	a3,a3,a4
   155d4:	03d41513          	slli	a0,s0,0x3d
   155d8:	003b5b13          	srli	s6,s6,0x3
   155dc:	0436                	slli	s0,s0,0xd
   155de:	16c2                	slli	a3,a3,0x30
   155e0:	01656533          	or	a0,a0,s6
   155e4:	8041                	srli	s0,s0,0x10
   155e6:	92c1                	srli	a3,a3,0x30
   155e8:	b945                	j	15298 <__multf3+0x112>
   155ea:	02fad993          	srli	s3,s5,0x2f
   155ee:	0019c993          	xori	s3,s3,1
   155f2:	0019f993          	andi	s3,s3,1
   155f6:	0992                	slli	s3,s3,0x4
   155f8:	8baa                	mv	s7,a0
   155fa:	44b1                	li	s1,12
   155fc:	8dc2                	mv	s11,a6
   155fe:	4d0d                	li	s10,3
   15600:	bed5                	j	151f4 <__multf3+0x6e>
   15602:	4a81                	li	s5,0
   15604:	4491                	li	s1,4
   15606:	4d81                	li	s11,0
   15608:	4d05                	li	s10,1
   1560a:	4981                	li	s3,0
   1560c:	b6e5                	j	151f4 <__multf3+0x6e>
   1560e:	856e                	mv	a0,s11
   15610:	012c47b3          	xor	a5,s8,s2
   15614:	0014e493          	ori	s1,s1,1
   15618:	4729                	li	a4,10
   1561a:	4401                	li	s0,0
   1561c:	4b01                	li	s6,0
   1561e:	4585                	li	a1,1
   15620:	863e                	mv	a2,a5
   15622:	00150813          	addi	a6,a0,1
   15626:	c0974fe3          	blt	a4,s1,15244 <__multf3+0xbe>
   1562a:	b1b9                	j	15278 <__multf3+0xf2>
   1562c:	4589                	li	a1,2
   1562e:	47bd                	li	a5,15
   15630:	c0f49ae3          	bne	s1,a5,15244 <__multf3+0xbe>
   15634:	4405                	li	s0,1
   15636:	4781                	li	a5,0
   15638:	143e                	slli	s0,s0,0x2f
   1563a:	4501                	li	a0,0
   1563c:	b9b1                	j	15298 <__multf3+0x112>
   1563e:	4685                	li	a3,1
   15640:	40e685b3          	sub	a1,a3,a4
   15644:	10071363          	bnez	a4,1574a <__multf3+0x5c4>
   15648:	007b7693          	andi	a3,s6,7
   1564c:	8722                	mv	a4,s0
   1564e:	c69d                	beqz	a3,1567c <__multf3+0x4f6>
   15650:	4689                	li	a3,2
   15652:	0019e993          	ori	s3,s3,1
   15656:	24da0063          	beq	s4,a3,15896 <__multf3+0x710>
   1565a:	468d                	li	a3,3
   1565c:	22da0363          	beq	s4,a3,15882 <__multf3+0x6fc>
   15660:	000a1e63          	bnez	s4,1567c <__multf3+0x4f6>
   15664:	00fb7693          	andi	a3,s6,15
   15668:	4511                	li	a0,4
   1566a:	00a68963          	beq	a3,a0,1567c <__multf3+0x4f6>
   1566e:	ffcb3713          	sltiu	a4,s6,-4
   15672:	00174713          	xori	a4,a4,1
   15676:	1702                	slli	a4,a4,0x20
   15678:	9301                	srli	a4,a4,0x20
   1567a:	9722                	add	a4,a4,s0
   1567c:	9351                	srli	a4,a4,0x34
   1567e:	00174713          	xori	a4,a4,1
   15682:	8b05                	andi	a4,a4,1
   15684:	0005869b          	sext.w	a3,a1
   15688:	04000593          	li	a1,64
   1568c:	9d95                	subw	a1,a1,a3
   1568e:	00b41533          	sll	a0,s0,a1
   15692:	00db5833          	srl	a6,s6,a3
   15696:	00bb15b3          	sll	a1,s6,a1
   1569a:	00b035b3          	snez	a1,a1
   1569e:	01056533          	or	a0,a0,a6
   156a2:	8d4d                	or	a0,a0,a1
   156a4:	00757593          	andi	a1,a0,7
   156a8:	00d456b3          	srl	a3,s0,a3
   156ac:	c595                	beqz	a1,156d8 <__multf3+0x552>
   156ae:	4589                	li	a1,2
   156b0:	0019e993          	ori	s3,s3,1
   156b4:	1eba0d63          	beq	s4,a1,158ae <__multf3+0x728>
   156b8:	458d                	li	a1,3
   156ba:	1eba0163          	beq	s4,a1,1589c <__multf3+0x716>
   156be:	000a1d63          	bnez	s4,156d8 <__multf3+0x552>
   156c2:	00f57613          	andi	a2,a0,15
   156c6:	4591                	li	a1,4
   156c8:	00b60863          	beq	a2,a1,156d8 <__multf3+0x552>
   156cc:	00450613          	addi	a2,a0,4
   156d0:	00a63533          	sltu	a0,a2,a0
   156d4:	96aa                	add	a3,a3,a0
   156d6:	8532                	mv	a0,a2
   156d8:	4805                	li	a6,1
   156da:	03381613          	slli	a2,a6,0x33
   156de:	8e75                	and	a2,a2,a3
   156e0:	18060863          	beqz	a2,15870 <__multf3+0x6ea>
   156e4:	0019e993          	ori	s3,s3,1
   156e8:	16071e63          	bnez	a4,15864 <__multf3+0x6de>
   156ec:	03f79593          	slli	a1,a5,0x3f
   156f0:	1842                	slli	a6,a6,0x30
   156f2:	4501                	li	a0,0
   156f4:	0105e5b3          	or	a1,a1,a6
   156f8:	0019a073          	csrs	fflags,s3
   156fc:	b67d                	j	152aa <__multf3+0x124>
   156fe:	669000ef          	jal	ra,16566 <__clzdi2>
   15702:	0405071b          	addiw	a4,a0,64
   15706:	ff170693          	addi	a3,a4,-15 # 3ff1 <exit-0xc12f>
   1570a:	03c00613          	li	a2,60
   1570e:	0006879b          	sext.w	a5,a3
   15712:	e4d656e3          	bge	a2,a3,1555e <__multf3+0x3d8>
   15716:	fc37879b          	addiw	a5,a5,-61
   1571a:	4b81                	li	s7,0
   1571c:	00f41ab3          	sll	s5,s0,a5
   15720:	bda9                	j	1557a <__multf3+0x3f4>
   15722:	8566                	mv	a0,s9
   15724:	643000ef          	jal	ra,16566 <__clzdi2>
   15728:	0405071b          	addiw	a4,a0,64
   1572c:	ff170693          	addi	a3,a4,-15
   15730:	03c00613          	li	a2,60
   15734:	0006879b          	sext.w	a5,a3
   15738:	dcd65be3          	bge	a2,a3,1550e <__multf3+0x388>
   1573c:	fc37879b          	addiw	a5,a5,-61
   15740:	00fc97b3          	sll	a5,s9,a5
   15744:	843e                	mv	s0,a5
   15746:	4b01                	li	s6,0
   15748:	b3c5                	j	15528 <__multf3+0x3a2>
   1574a:	07400713          	li	a4,116
   1574e:	0ab75e63          	bge	a4,a1,1580a <__multf3+0x684>
   15752:	008b6533          	or	a0,s6,s0
   15756:	cd09                	beqz	a0,15770 <__multf3+0x5ea>
   15758:	4709                	li	a4,2
   1575a:	0019e993          	ori	s3,s3,1
   1575e:	8532                	mv	a0,a2
   15760:	00ea0863          	beq	s4,a4,15770 <__multf3+0x5ea>
   15764:	470d                	li	a4,3
   15766:	4501                	li	a0,0
   15768:	00ea1463          	bne	s4,a4,15770 <__multf3+0x5ea>
   1576c:	40c68533          	sub	a0,a3,a2
   15770:	0029e993          	ori	s3,s3,2
   15774:	4701                	li	a4,0
   15776:	4401                	li	s0,0
   15778:	01041593          	slli	a1,s0,0x10
   1577c:	1742                	slli	a4,a4,0x30
   1577e:	81c1                	srli	a1,a1,0x10
   15780:	17fe                	slli	a5,a5,0x3f
   15782:	8dd9                	or	a1,a1,a4
   15784:	8ddd                	or	a1,a1,a5
   15786:	0019a073          	csrs	fflags,s3
   1578a:	b605                	j	152aa <__multf3+0x124>
   1578c:	4709                	li	a4,2
   1578e:	02ea0663          	beq	s4,a4,157ba <__multf3+0x634>
   15792:	470d                	li	a4,3
   15794:	02ea0b63          	beq	s4,a4,157ca <__multf3+0x644>
   15798:	020a0263          	beqz	s4,157bc <__multf3+0x636>
   1579c:	547d                	li	s0,-1
   1579e:	872e                	mv	a4,a1
   157a0:	8041                	srli	s0,s0,0x10
   157a2:	557d                	li	a0,-1
   157a4:	0059e993          	ori	s3,s3,5
   157a8:	bfc1                	j	15778 <__multf3+0x5f2>
   157aa:	0ffff5b7          	lui	a1,0xffff
   157ae:	4501                	li	a0,0
   157b0:	158e                	slli	a1,a1,0x23
   157b2:	49c1                	li	s3,16
   157b4:	0019a073          	csrs	fflags,s3
   157b8:	bccd                	j	152aa <__multf3+0x124>
   157ba:	d26d                	beqz	a2,1579c <__multf3+0x616>
   157bc:	fff68713          	addi	a4,a3,-1
   157c0:	4401                	li	s0,0
   157c2:	4501                	li	a0,0
   157c4:	0059e993          	ori	s3,s3,5
   157c8:	bf45                	j	15778 <__multf3+0x5f2>
   157ca:	fa69                	bnez	a2,1579c <__multf3+0x616>
   157cc:	bfc5                	j	157bc <__multf3+0x636>
   157ce:	00fb7693          	andi	a3,s6,15
   157d2:	4591                	li	a1,4
   157d4:	dcb68fe3          	beq	a3,a1,155b2 <__multf3+0x42c>
   157d8:	004b0693          	addi	a3,s6,4
   157dc:	0166bb33          	sltu	s6,a3,s6
   157e0:	945a                	add	s0,s0,s6
   157e2:	8b36                	mv	s6,a3
   157e4:	b3f9                	j	155b2 <__multf3+0x42c>
   157e6:	dc0616e3          	bnez	a2,155b2 <__multf3+0x42c>
   157ea:	008b0693          	addi	a3,s6,8
   157ee:	0166bb33          	sltu	s6,a3,s6
   157f2:	945a                	add	s0,s0,s6
   157f4:	8b36                	mv	s6,a3
   157f6:	bb75                	j	155b2 <__multf3+0x42c>
   157f8:	4385                	li	t2,1
   157fa:	b185                	j	1545a <__multf3+0x2d4>
   157fc:	66a1                	lui	a3,0x8
   157fe:	4405                	li	s0,1
   15800:	4781                	li	a5,0
   15802:	16fd                	addi	a3,a3,-1
   15804:	143e                	slli	s0,s0,0x2f
   15806:	4501                	li	a0,0
   15808:	bc41                	j	15298 <__multf3+0x112>
   1580a:	03f00713          	li	a4,63
   1580e:	0005869b          	sext.w	a3,a1
   15812:	0ab75163          	bge	a4,a1,158b4 <__multf3+0x72e>
   15816:	fc06871b          	addiw	a4,a3,-64
   1581a:	04000513          	li	a0,64
   1581e:	00e45733          	srl	a4,s0,a4
   15822:	00a58a63          	beq	a1,a0,15836 <__multf3+0x6b0>
   15826:	08000593          	li	a1,128
   1582a:	40d586bb          	subw	a3,a1,a3
   1582e:	00d416b3          	sll	a3,s0,a3
   15832:	00db6b33          	or	s6,s6,a3
   15836:	01603533          	snez	a0,s6
   1583a:	8d59                	or	a0,a0,a4
   1583c:	00757713          	andi	a4,a0,7
   15840:	c719                	beqz	a4,1584e <__multf3+0x6c8>
   15842:	4705                	li	a4,1
   15844:	4681                	li	a3,0
   15846:	b5a5                	j	156ae <__multf3+0x528>
   15848:	d60605e3          	beqz	a2,155b2 <__multf3+0x42c>
   1584c:	bf79                	j	157ea <__multf3+0x664>
   1584e:	810d                	srli	a0,a0,0x3
   15850:	4401                	li	s0,0
   15852:	0019f713          	andi	a4,s3,1
   15856:	4681                	li	a3,0
   15858:	a40700e3          	beqz	a4,15298 <__multf3+0x112>
   1585c:	4701                	li	a4,0
   1585e:	0029e993          	ori	s3,s3,2
   15862:	bf19                	j	15778 <__multf3+0x5f2>
   15864:	4705                	li	a4,1
   15866:	4401                	li	s0,0
   15868:	4501                	li	a0,0
   1586a:	0029e993          	ori	s3,s3,2
   1586e:	b729                	j	15778 <__multf3+0x5f2>
   15870:	00d69413          	slli	s0,a3,0xd
   15874:	810d                	srli	a0,a0,0x3
   15876:	16f6                	slli	a3,a3,0x3d
   15878:	8041                	srli	s0,s0,0x10
   1587a:	8d55                	or	a0,a0,a3
   1587c:	fb79                	bnez	a4,15852 <__multf3+0x6cc>
   1587e:	4681                	li	a3,0
   15880:	bc21                	j	15298 <__multf3+0x112>
   15882:	de061de3          	bnez	a2,1567c <__multf3+0x4f6>
   15886:	ff8b3713          	sltiu	a4,s6,-8
   1588a:	00174713          	xori	a4,a4,1
   1588e:	1702                	slli	a4,a4,0x20
   15890:	9301                	srli	a4,a4,0x20
   15892:	9722                	add	a4,a4,s0
   15894:	b3e5                	j	1567c <__multf3+0x4f6>
   15896:	de0603e3          	beqz	a2,1567c <__multf3+0x4f6>
   1589a:	b7f5                	j	15886 <__multf3+0x700>
   1589c:	e2061ee3          	bnez	a2,156d8 <__multf3+0x552>
   158a0:	00850613          	addi	a2,a0,8
   158a4:	00a63533          	sltu	a0,a2,a0
   158a8:	96aa                	add	a3,a3,a0
   158aa:	8532                	mv	a0,a2
   158ac:	b535                	j	156d8 <__multf3+0x552>
   158ae:	e20605e3          	beqz	a2,156d8 <__multf3+0x552>
   158b2:	b7fd                	j	158a0 <__multf3+0x71a>
   158b4:	4705                	li	a4,1
   158b6:	bbc9                	j	15688 <__multf3+0x502>

00000000000158b8 <__subtf3>:
   158b8:	7179                	addi	sp,sp,-48
   158ba:	f406                	sd	ra,40(sp)
   158bc:	f022                	sd	s0,32(sp)
   158be:	ec26                	sd	s1,24(sp)
   158c0:	e84a                	sd	s2,16(sp)
   158c2:	e44e                	sd	s3,8(sp)
   158c4:	e052                	sd	s4,0(sp)
   158c6:	002029f3          	frrm	s3
   158ca:	5efd                	li	t4,-1
   158cc:	010ed813          	srli	a6,t4,0x10
   158d0:	68a1                	lui	a7,0x8
   158d2:	0105f7b3          	and	a5,a1,a6
   158d6:	18fd                	addi	a7,a7,-1
   158d8:	0306d713          	srli	a4,a3,0x30
   158dc:	0106f833          	and	a6,a3,a6
   158e0:	0305d413          	srli	s0,a1,0x30
   158e4:	03d55e13          	srli	t3,a0,0x3d
   158e8:	03d65313          	srli	t1,a2,0x3d
   158ec:	078e                	slli	a5,a5,0x3
   158ee:	080e                	slli	a6,a6,0x3
   158f0:	01177733          	and	a4,a4,a7
   158f4:	03f5d913          	srli	s2,a1,0x3f
   158f8:	2981                	sext.w	s3,s3
   158fa:	00fe65b3          	or	a1,t3,a5
   158fe:	01147433          	and	s0,s0,a7
   15902:	01036e33          	or	t3,t1,a6
   15906:	00351f13          	slli	t5,a0,0x3
   1590a:	92fd                	srli	a3,a3,0x3f
   1590c:	00361313          	slli	t1,a2,0x3
   15910:	1d170b63          	beq	a4,a7,15ae6 <__subtf3+0x22e>
   15914:	0016c693          	xori	a3,a3,1
   15918:	16d90f63          	beq	s2,a3,15a96 <__subtf3+0x1de>
   1591c:	40e4083b          	subw	a6,s0,a4
   15920:	1d005c63          	blez	a6,15af8 <__subtf3+0x240>
   15924:	22070763          	beqz	a4,15b52 <__subtf3+0x29a>
   15928:	67a1                	lui	a5,0x8
   1592a:	17fd                	addi	a5,a5,-1
   1592c:	22f40e63          	beq	s0,a5,15b68 <__subtf3+0x2b0>
   15930:	4785                	li	a5,1
   15932:	17ce                	slli	a5,a5,0x33
   15934:	00fe6e33          	or	t3,t3,a5
   15938:	07400793          	li	a5,116
   1593c:	4107c663          	blt	a5,a6,15d48 <__subtf3+0x490>
   15940:	03f00793          	li	a5,63
   15944:	5907c763          	blt	a5,a6,15ed2 <__subtf3+0x61a>
   15948:	04000793          	li	a5,64
   1594c:	410787bb          	subw	a5,a5,a6
   15950:	00fe14b3          	sll	s1,t3,a5
   15954:	01035733          	srl	a4,t1,a6
   15958:	00f317b3          	sll	a5,t1,a5
   1595c:	8cd9                	or	s1,s1,a4
   1595e:	00f037b3          	snez	a5,a5
   15962:	010e5333          	srl	t1,t3,a6
   15966:	8cdd                	or	s1,s1,a5
   15968:	406585b3          	sub	a1,a1,t1
   1596c:	409f04b3          	sub	s1,t5,s1
   15970:	009f3f33          	sltu	t5,t5,s1
   15974:	41e585b3          	sub	a1,a1,t5
   15978:	0335d793          	srli	a5,a1,0x33
   1597c:	8b85                	andi	a5,a5,1
   1597e:	32078363          	beqz	a5,15ca4 <__subtf3+0x3ec>
   15982:	00d59a13          	slli	s4,a1,0xd
   15986:	00da5a13          	srli	s4,s4,0xd
   1598a:	340a0b63          	beqz	s4,15ce0 <__subtf3+0x428>
   1598e:	8552                	mv	a0,s4
   15990:	3d7000ef          	jal	ra,16566 <__clzdi2>
   15994:	3551                	addiw	a0,a0,-12
   15996:	04000593          	li	a1,64
   1599a:	9d89                	subw	a1,a1,a0
   1599c:	00aa1a33          	sll	s4,s4,a0
   159a0:	00b4d5b3          	srl	a1,s1,a1
   159a4:	0145e5b3          	or	a1,a1,s4
   159a8:	00a49a33          	sll	s4,s1,a0
   159ac:	2e854663          	blt	a0,s0,15c98 <__subtf3+0x3e0>
   159b0:	9d01                	subw	a0,a0,s0
   159b2:	0015071b          	addiw	a4,a0,1
   159b6:	03f00793          	li	a5,63
   159ba:	86ba                	mv	a3,a4
   159bc:	4ee7c563          	blt	a5,a4,15ea6 <__subtf3+0x5ee>
   159c0:	04000793          	li	a5,64
   159c4:	9f99                	subw	a5,a5,a4
   159c6:	00f594b3          	sll	s1,a1,a5
   159ca:	00ea56b3          	srl	a3,s4,a4
   159ce:	00fa17b3          	sll	a5,s4,a5
   159d2:	8cd5                	or	s1,s1,a3
   159d4:	00f037b3          	snez	a5,a5
   159d8:	8cdd                	or	s1,s1,a5
   159da:	00e5d5b3          	srl	a1,a1,a4
   159de:	00b4e7b3          	or	a5,s1,a1
   159e2:	26078063          	beqz	a5,15c42 <__subtf3+0x38a>
   159e6:	0074f793          	andi	a5,s1,7
   159ea:	00149613          	slli	a2,s1,0x1
   159ee:	00159693          	slli	a3,a1,0x1
   159f2:	03f4d713          	srli	a4,s1,0x3f
   159f6:	00767513          	andi	a0,a2,7
   159fa:	96ba                	add	a3,a3,a4
   159fc:	4801                	li	a6,0
   159fe:	c911                	beqz	a0,15a12 <__subtf3+0x15a>
   15a00:	4709                	li	a4,2
   15a02:	66e98d63          	beq	s3,a4,1607c <__subtf3+0x7c4>
   15a06:	470d                	li	a4,3
   15a08:	4805                	li	a6,1
   15a0a:	6ae98163          	beq	s3,a4,160ac <__subtf3+0x7f4>
   15a0e:	68098263          	beqz	s3,16092 <__subtf3+0x7da>
   15a12:	4705                	li	a4,1
   15a14:	03471613          	slli	a2,a4,0x34
   15a18:	8ef1                	and	a3,a3,a2
   15a1a:	0016b613          	seqz	a2,a3
   15a1e:	4401                	li	s0,0
   15a20:	6a078963          	beqz	a5,160d2 <__subtf3+0x81a>
   15a24:	4789                	li	a5,2
   15a26:	2ef98d63          	beq	s3,a5,15d20 <__subtf3+0x468>
   15a2a:	478d                	li	a5,3
   15a2c:	2ef98f63          	beq	s3,a5,15d2a <__subtf3+0x472>
   15a30:	2c098663          	beqz	s3,15cfc <__subtf3+0x444>
   15a34:	4785                	li	a5,1
   15a36:	17ce                	slli	a5,a5,0x33
   15a38:	8fed                	and	a5,a5,a1
   15a3a:	4805                	li	a6,1
   15a3c:	c219                	beqz	a2,15a42 <__subtf3+0x18a>
   15a3e:	00286813          	ori	a6,a6,2
   15a42:	24078063          	beqz	a5,15c82 <__subtf3+0x3ca>
   15a46:	6721                	lui	a4,0x8
   15a48:	0405                	addi	s0,s0,1
   15a4a:	177d                	addi	a4,a4,-1
   15a4c:	26e40a63          	beq	s0,a4,15cc0 <__subtf3+0x408>
   15a50:	56fd                	li	a3,-1
   15a52:	03369793          	slli	a5,a3,0x33
   15a56:	17fd                	addi	a5,a5,-1
   15a58:	8fed                	and	a5,a5,a1
   15a5a:	8c79                	and	s0,s0,a4
   15a5c:	03d79513          	slli	a0,a5,0x3d
   15a60:	808d                	srli	s1,s1,0x3
   15a62:	838d                	srli	a5,a5,0x3
   15a64:	82c1                	srli	a3,a3,0x10
   15a66:	1442                	slli	s0,s0,0x30
   15a68:	8d45                	or	a0,a0,s1
   15a6a:	8ff5                	and	a5,a5,a3
   15a6c:	9041                	srli	s0,s0,0x30
   15a6e:	00197713          	andi	a4,s2,1
   15a72:	073e                	slli	a4,a4,0xf
   15a74:	01079593          	slli	a1,a5,0x10
   15a78:	008767b3          	or	a5,a4,s0
   15a7c:	17c2                	slli	a5,a5,0x30
   15a7e:	81c1                	srli	a1,a1,0x10
   15a80:	8ddd                	or	a1,a1,a5
   15a82:	2e081663          	bnez	a6,15d6e <__subtf3+0x4b6>
   15a86:	70a2                	ld	ra,40(sp)
   15a88:	7402                	ld	s0,32(sp)
   15a8a:	64e2                	ld	s1,24(sp)
   15a8c:	6942                	ld	s2,16(sp)
   15a8e:	69a2                	ld	s3,8(sp)
   15a90:	6a02                	ld	s4,0(sp)
   15a92:	6145                	addi	sp,sp,48
   15a94:	8082                	ret
   15a96:	40e4083b          	subw	a6,s0,a4
   15a9a:	0f005b63          	blez	a6,15b90 <__subtf3+0x2d8>
   15a9e:	1a070c63          	beqz	a4,15c56 <__subtf3+0x39e>
   15aa2:	65140263          	beq	s0,a7,160e6 <__subtf3+0x82e>
   15aa6:	4785                	li	a5,1
   15aa8:	17ce                	slli	a5,a5,0x33
   15aaa:	00fe6e33          	or	t3,t3,a5
   15aae:	07400793          	li	a5,116
   15ab2:	3b07c863          	blt	a5,a6,15e62 <__subtf3+0x5aa>
   15ab6:	03f00793          	li	a5,63
   15aba:	4b07dc63          	bge	a5,a6,15f72 <__subtf3+0x6ba>
   15abe:	fc08079b          	addiw	a5,a6,-64
   15ac2:	04000713          	li	a4,64
   15ac6:	00fe57b3          	srl	a5,t3,a5
   15aca:	00e80a63          	beq	a6,a4,15ade <__subtf3+0x226>
   15ace:	08000713          	li	a4,128
   15ad2:	4107073b          	subw	a4,a4,a6
   15ad6:	00ee1733          	sll	a4,t3,a4
   15ada:	00e36333          	or	t1,t1,a4
   15ade:	006034b3          	snez	s1,t1
   15ae2:	8cdd                	or	s1,s1,a5
   15ae4:	a659                	j	15e6a <__subtf3+0x5b2>
   15ae6:	006e67b3          	or	a5,t3,t1
   15aea:	cbd9                	beqz	a5,15b80 <__subtf3+0x2c8>
   15aec:	08d90e63          	beq	s2,a3,15b88 <__subtf3+0x2d0>
   15af0:	7861                	lui	a6,0xffff8
   15af2:	2805                	addiw	a6,a6,1
   15af4:	0088083b          	addw	a6,a6,s0
   15af8:	0e080963          	beqz	a6,15bea <__subtf3+0x332>
   15afc:	30041263          	bnez	s0,15e00 <__subtf3+0x548>
   15b00:	01e5e7b3          	or	a5,a1,t5
   15b04:	4c078663          	beqz	a5,15fd0 <__subtf3+0x718>
   15b08:	fff84813          	not	a6,a6
   15b0c:	64080763          	beqz	a6,1615a <__subtf3+0x8a2>
   15b10:	67a1                	lui	a5,0x8
   15b12:	17fd                	addi	a5,a5,-1
   15b14:	2ef71f63          	bne	a4,a5,15e12 <__subtf3+0x55a>
   15b18:	006e6333          	or	t1,t3,t1
   15b1c:	64030a63          	beqz	t1,16170 <__subtf3+0x8b8>
   15b20:	032e5813          	srli	a6,t3,0x32
   15b24:	00184813          	xori	a6,a6,1
   15b28:	00361793          	slli	a5,a2,0x3
   15b2c:	838d                	srli	a5,a5,0x3
   15b2e:	00187813          	andi	a6,a6,1
   15b32:	03de1513          	slli	a0,t3,0x3d
   15b36:	8d5d                	or	a0,a0,a5
   15b38:	0812                	slli	a6,a6,0x4
   15b3a:	003e5793          	srli	a5,t3,0x3
   15b3e:	8936                	mv	s2,a3
   15b40:	8d5d                	or	a0,a0,a5
   15b42:	c905                	beqz	a0,15b72 <__subtf3+0x2ba>
   15b44:	6421                	lui	s0,0x8
   15b46:	4785                	li	a5,1
   15b48:	4701                	li	a4,0
   15b4a:	147d                	addi	s0,s0,-1
   15b4c:	17be                	slli	a5,a5,0x2f
   15b4e:	4501                	li	a0,0
   15b50:	b70d                	j	15a72 <__subtf3+0x1ba>
   15b52:	006e6733          	or	a4,t3,t1
   15b56:	2e070963          	beqz	a4,15e48 <__subtf3+0x590>
   15b5a:	387d                	addiw	a6,a6,-1
   15b5c:	4e080b63          	beqz	a6,16052 <__subtf3+0x79a>
   15b60:	67a1                	lui	a5,0x8
   15b62:	17fd                	addi	a5,a5,-1
   15b64:	dcf41ae3          	bne	s0,a5,15938 <__subtf3+0x80>
   15b68:	01e5ef33          	or	t5,a1,t5
   15b6c:	3e0f1463          	bnez	t5,15f54 <__subtf3+0x69c>
   15b70:	4801                	li	a6,0
   15b72:	6421                	lui	s0,0x8
   15b74:	00197713          	andi	a4,s2,1
   15b78:	147d                	addi	s0,s0,-1
   15b7a:	4781                	li	a5,0
   15b7c:	4501                	li	a0,0
   15b7e:	bdd5                	j	15a72 <__subtf3+0x1ba>
   15b80:	0016c693          	xori	a3,a3,1
   15b84:	d8d91ce3          	bne	s2,a3,1591c <__subtf3+0x64>
   15b88:	7861                	lui	a6,0xffff8
   15b8a:	2805                	addiw	a6,a6,1
   15b8c:	0088083b          	addw	a6,a6,s0
   15b90:	1e080963          	beqz	a6,15d82 <__subtf3+0x4ca>
   15b94:	38040063          	beqz	s0,15f14 <__subtf3+0x65c>
   15b98:	67a1                	lui	a5,0x8
   15b9a:	17fd                	addi	a5,a5,-1
   15b9c:	38f70863          	beq	a4,a5,15f2c <__subtf3+0x674>
   15ba0:	4785                	li	a5,1
   15ba2:	17ce                	slli	a5,a5,0x33
   15ba4:	4100083b          	negw	a6,a6
   15ba8:	8ddd                	or	a1,a1,a5
   15baa:	07400793          	li	a5,116
   15bae:	5707c263          	blt	a5,a6,16112 <__subtf3+0x85a>
   15bb2:	03f00793          	li	a5,63
   15bb6:	5d07cf63          	blt	a5,a6,16194 <__subtf3+0x8dc>
   15bba:	04000793          	li	a5,64
   15bbe:	410787bb          	subw	a5,a5,a6
   15bc2:	00f594b3          	sll	s1,a1,a5
   15bc6:	010f56b3          	srl	a3,t5,a6
   15bca:	00ff17b3          	sll	a5,t5,a5
   15bce:	8cd5                	or	s1,s1,a3
   15bd0:	00f037b3          	snez	a5,a5
   15bd4:	0105d833          	srl	a6,a1,a6
   15bd8:	8cdd                	or	s1,s1,a5
   15bda:	9e42                	add	t3,t3,a6
   15bdc:	949a                	add	s1,s1,t1
   15bde:	0064b333          	sltu	t1,s1,t1
   15be2:	01c305b3          	add	a1,t1,t3
   15be6:	843a                	mv	s0,a4
   15be8:	a469                	j	15e72 <__subtf3+0x5ba>
   15bea:	68a1                	lui	a7,0x8
   15bec:	00140793          	addi	a5,s0,1 # 8001 <exit-0x811f>
   15bf0:	ffe88e93          	addi	t4,a7,-2 # 7ffe <exit-0x8122>
   15bf4:	01d7f7b3          	and	a5,a5,t4
   15bf8:	1c079d63          	bnez	a5,15dd2 <__subtf3+0x51a>
   15bfc:	006e67b3          	or	a5,t3,t1
   15c00:	01e5eeb3          	or	t4,a1,t5
   15c04:	14041763          	bnez	s0,15d52 <__subtf3+0x49a>
   15c08:	440e8e63          	beqz	t4,16064 <__subtf3+0x7ac>
   15c0c:	46078263          	beqz	a5,16070 <__subtf3+0x7b8>
   15c10:	406f0633          	sub	a2,t5,t1
   15c14:	00cf37b3          	sltu	a5,t5,a2
   15c18:	41c58733          	sub	a4,a1,t3
   15c1c:	8f1d                	sub	a4,a4,a5
   15c1e:	03375793          	srli	a5,a4,0x33
   15c22:	8b85                	andi	a5,a5,1
   15c24:	62078063          	beqz	a5,16244 <__subtf3+0x98c>
   15c28:	41e304b3          	sub	s1,t1,t5
   15c2c:	009337b3          	sltu	a5,t1,s1
   15c30:	40be0e33          	sub	t3,t3,a1
   15c34:	40fe05b3          	sub	a1,t3,a5
   15c38:	00b4e7b3          	or	a5,s1,a1
   15c3c:	8936                	mv	s2,a3
   15c3e:	da0794e3          	bnez	a5,159e6 <__subtf3+0x12e>
   15c42:	4501                	li	a0,0
   15c44:	4401                	li	s0,0
   15c46:	4801                	li	a6,0
   15c48:	07c2                	slli	a5,a5,0x10
   15c4a:	1446                	slli	s0,s0,0x31
   15c4c:	83c1                	srli	a5,a5,0x10
   15c4e:	9045                	srli	s0,s0,0x31
   15c50:	00197713          	andi	a4,s2,1
   15c54:	bd39                	j	15a72 <__subtf3+0x1ba>
   15c56:	006e6733          	or	a4,t3,t1
   15c5a:	40070d63          	beqz	a4,16074 <__subtf3+0x7bc>
   15c5e:	387d                	addiw	a6,a6,-1
   15c60:	38080163          	beqz	a6,15fe2 <__subtf3+0x72a>
   15c64:	e51415e3          	bne	s0,a7,15aae <__subtf3+0x1f6>
   15c68:	01e5e7b3          	or	a5,a1,t5
   15c6c:	d391                	beqz	a5,15b70 <__subtf3+0x2b8>
   15c6e:	0325d813          	srli	a6,a1,0x32
   15c72:	00184813          	xori	a6,a6,1
   15c76:	00187813          	andi	a6,a6,1
   15c7a:	0812                	slli	a6,a6,0x4
   15c7c:	6421                	lui	s0,0x8
   15c7e:	84fa                	mv	s1,t5
   15c80:	147d                	addi	s0,s0,-1
   15c82:	6721                	lui	a4,0x8
   15c84:	03d59513          	slli	a0,a1,0x3d
   15c88:	808d                	srli	s1,s1,0x3
   15c8a:	177d                	addi	a4,a4,-1
   15c8c:	8d45                	or	a0,a0,s1
   15c8e:	0035d793          	srli	a5,a1,0x3
   15c92:	eae407e3          	beq	s0,a4,15b40 <__subtf3+0x288>
   15c96:	bf4d                	j	15c48 <__subtf3+0x390>
   15c98:	57fd                	li	a5,-1
   15c9a:	17ce                	slli	a5,a5,0x33
   15c9c:	17fd                	addi	a5,a5,-1
   15c9e:	8c09                	sub	s0,s0,a0
   15ca0:	8dfd                	and	a1,a1,a5
   15ca2:	84d2                	mv	s1,s4
   15ca4:	00b4e7b3          	or	a5,s1,a1
   15ca8:	d2040de3          	beqz	s0,159e2 <__subtf3+0x12a>
   15cac:	0074f793          	andi	a5,s1,7
   15cb0:	4601                	li	a2,0
   15cb2:	d60799e3          	bnez	a5,15a24 <__subtf3+0x16c>
   15cb6:	4785                	li	a5,1
   15cb8:	17ce                	slli	a5,a5,0x33
   15cba:	8fed                	and	a5,a5,a1
   15cbc:	4801                	li	a6,0
   15cbe:	b351                	j	15a42 <__subtf3+0x18a>
   15cc0:	08098163          	beqz	s3,15d42 <__subtf3+0x48a>
   15cc4:	478d                	li	a5,3
   15cc6:	06f98c63          	beq	s3,a5,15d3e <__subtf3+0x486>
   15cca:	4789                	li	a5,2
   15ccc:	32f98463          	beq	s3,a5,15ff4 <__subtf3+0x73c>
   15cd0:	557d                	li	a0,-1
   15cd2:	6421                	lui	s0,0x8
   15cd4:	00586813          	ori	a6,a6,5
   15cd8:	00355793          	srli	a5,a0,0x3
   15cdc:	1479                	addi	s0,s0,-2
   15cde:	b7ad                	j	15c48 <__subtf3+0x390>
   15ce0:	8526                	mv	a0,s1
   15ce2:	085000ef          	jal	ra,16566 <__clzdi2>
   15ce6:	ff45059b          	addiw	a1,a0,-12
   15cea:	03f00793          	li	a5,63
   15cee:	0345051b          	addiw	a0,a0,52
   15cf2:	00b495b3          	sll	a1,s1,a1
   15cf6:	caa7cbe3          	blt	a5,a0,159ac <__subtf3+0xf4>
   15cfa:	b971                	j	15996 <__subtf3+0xde>
   15cfc:	00f4f793          	andi	a5,s1,15
   15d00:	4711                	li	a4,4
   15d02:	d2e789e3          	beq	a5,a4,15a34 <__subtf3+0x17c>
   15d06:	00448713          	addi	a4,s1,4
   15d0a:	009734b3          	sltu	s1,a4,s1
   15d0e:	4785                	li	a5,1
   15d10:	95a6                	add	a1,a1,s1
   15d12:	17ce                	slli	a5,a5,0x33
   15d14:	8fed                	and	a5,a5,a1
   15d16:	84ba                	mv	s1,a4
   15d18:	4805                	li	a6,1
   15d1a:	d20612e3          	bnez	a2,15a3e <__subtf3+0x186>
   15d1e:	b315                	j	15a42 <__subtf3+0x18a>
   15d20:	d0090ae3          	beqz	s2,15a34 <__subtf3+0x17c>
   15d24:	00848713          	addi	a4,s1,8
   15d28:	b7cd                	j	15d0a <__subtf3+0x452>
   15d2a:	fe090de3          	beqz	s2,15d24 <__subtf3+0x46c>
   15d2e:	4805                	li	a6,1
   15d30:	4785                	li	a5,1
   15d32:	17ce                	slli	a5,a5,0x33
   15d34:	8fed                	and	a5,a5,a1
   15d36:	4905                	li	s2,1
   15d38:	d00613e3          	bnez	a2,15a3e <__subtf3+0x186>
   15d3c:	b319                	j	15a42 <__subtf3+0x18a>
   15d3e:	f80919e3          	bnez	s2,15cd0 <__subtf3+0x418>
   15d42:	00586813          	ori	a6,a6,5
   15d46:	b535                	j	15b72 <__subtf3+0x2ba>
   15d48:	006e64b3          	or	s1,t3,t1
   15d4c:	009034b3          	snez	s1,s1
   15d50:	b931                	j	1596c <__subtf3+0xb4>
   15d52:	18fd                	addi	a7,a7,-1
   15d54:	2b140363          	beq	s0,a7,15ffa <__subtf3+0x742>
   15d58:	2d170a63          	beq	a4,a7,1602c <__subtf3+0x774>
   15d5c:	2a0e9a63          	bnez	t4,16010 <__subtf3+0x758>
   15d60:	2c079f63          	bnez	a5,1603e <__subtf3+0x786>
   15d64:	0ffff5b7          	lui	a1,0xffff
   15d68:	4501                	li	a0,0
   15d6a:	158e                	slli	a1,a1,0x23
   15d6c:	4841                	li	a6,16
   15d6e:	00182073          	csrs	fflags,a6
   15d72:	70a2                	ld	ra,40(sp)
   15d74:	7402                	ld	s0,32(sp)
   15d76:	64e2                	ld	s1,24(sp)
   15d78:	6942                	ld	s2,16(sp)
   15d7a:	69a2                	ld	s3,8(sp)
   15d7c:	6a02                	ld	s4,0(sp)
   15d7e:	6145                	addi	sp,sp,48
   15d80:	8082                	ret
   15d82:	67a1                	lui	a5,0x8
   15d84:	00140693          	addi	a3,s0,1 # 8001 <exit-0x811f>
   15d88:	ffe78893          	addi	a7,a5,-2 # 7ffe <exit-0x8122>
   15d8c:	0116feb3          	and	t4,a3,a7
   15d90:	200e9363          	bnez	t4,15f96 <__subtf3+0x6de>
   15d94:	01e5e6b3          	or	a3,a1,t5
   15d98:	3a041663          	bnez	s0,16144 <__subtf3+0x88c>
   15d9c:	006e67b3          	or	a5,t3,t1
   15da0:	3e068763          	beqz	a3,1618e <__subtf3+0x8d6>
   15da4:	2c078663          	beqz	a5,16070 <__subtf3+0x7b8>
   15da8:	006f04b3          	add	s1,t5,t1
   15dac:	01e4bf33          	sltu	t5,s1,t5
   15db0:	01c58333          	add	t1,a1,t3
   15db4:	01e305b3          	add	a1,t1,t5
   15db8:	0335d793          	srli	a5,a1,0x33
   15dbc:	8b85                	andi	a5,a5,1
   15dbe:	c20780e3          	beqz	a5,159de <__subtf3+0x126>
   15dc2:	57fd                	li	a5,-1
   15dc4:	17ce                	slli	a5,a5,0x33
   15dc6:	17fd                	addi	a5,a5,-1
   15dc8:	8dfd                	and	a1,a1,a5
   15dca:	4405                	li	s0,1
   15dcc:	0074f793          	andi	a5,s1,7
   15dd0:	b5c5                	j	15cb0 <__subtf3+0x3f8>
   15dd2:	406f04b3          	sub	s1,t5,t1
   15dd6:	009f37b3          	sltu	a5,t5,s1
   15dda:	41c58a33          	sub	s4,a1,t3
   15dde:	40fa0a33          	sub	s4,s4,a5
   15de2:	033a5793          	srli	a5,s4,0x33
   15de6:	8b85                	andi	a5,a5,1
   15de8:	1c079a63          	bnez	a5,15fbc <__subtf3+0x704>
   15dec:	0144e7b3          	or	a5,s1,s4
   15df0:	b8079de3          	bnez	a5,1598a <__subtf3+0xd2>
   15df4:	19f9                	addi	s3,s3,-2
   15df6:	0019b913          	seqz	s2,s3
   15dfa:	4501                	li	a0,0
   15dfc:	4401                	li	s0,0
   15dfe:	b5a9                	j	15c48 <__subtf3+0x390>
   15e00:	67a1                	lui	a5,0x8
   15e02:	17fd                	addi	a5,a5,-1
   15e04:	d0f70ae3          	beq	a4,a5,15b18 <__subtf3+0x260>
   15e08:	4785                	li	a5,1
   15e0a:	17ce                	slli	a5,a5,0x33
   15e0c:	4100083b          	negw	a6,a6
   15e10:	8ddd                	or	a1,a1,a5
   15e12:	07400793          	li	a5,116
   15e16:	0f07c263          	blt	a5,a6,15efa <__subtf3+0x642>
   15e1a:	03f00793          	li	a5,63
   15e1e:	2f07cf63          	blt	a5,a6,1611c <__subtf3+0x864>
   15e22:	04000793          	li	a5,64
   15e26:	410787bb          	subw	a5,a5,a6
   15e2a:	00f594b3          	sll	s1,a1,a5
   15e2e:	010f5633          	srl	a2,t5,a6
   15e32:	00ff17b3          	sll	a5,t5,a5
   15e36:	8cd1                	or	s1,s1,a2
   15e38:	00f037b3          	snez	a5,a5
   15e3c:	0105d833          	srl	a6,a1,a6
   15e40:	8cdd                	or	s1,s1,a5
   15e42:	410e0e33          	sub	t3,t3,a6
   15e46:	a875                	j	15f02 <__subtf3+0x64a>
   15e48:	67a1                	lui	a5,0x8
   15e4a:	17fd                	addi	a5,a5,-1
   15e4c:	84fa                	mv	s1,t5
   15e4e:	e4f41be3          	bne	s0,a5,15ca4 <__subtf3+0x3ec>
   15e52:	01e5e7b3          	or	a5,a1,t5
   15e56:	e0079ce3          	bnez	a5,15c6e <__subtf3+0x3b6>
   15e5a:	4501                	li	a0,0
   15e5c:	4781                	li	a5,0
   15e5e:	4801                	li	a6,0
   15e60:	b1c5                	j	15b40 <__subtf3+0x288>
   15e62:	006e64b3          	or	s1,t3,t1
   15e66:	009034b3          	snez	s1,s1
   15e6a:	94fa                	add	s1,s1,t5
   15e6c:	01e4bf33          	sltu	t5,s1,t5
   15e70:	95fa                	add	a1,a1,t5
   15e72:	0335d793          	srli	a5,a1,0x33
   15e76:	8b85                	andi	a5,a5,1
   15e78:	e20786e3          	beqz	a5,15ca4 <__subtf3+0x3ec>
   15e7c:	67a1                	lui	a5,0x8
   15e7e:	0405                	addi	s0,s0,1
   15e80:	fff78713          	addi	a4,a5,-1 # 7fff <exit-0x8121>
   15e84:	22e40763          	beq	s0,a4,160b2 <__subtf3+0x7fa>
   15e88:	577d                	li	a4,-1
   15e8a:	174e                	slli	a4,a4,0x33
   15e8c:	177d                	addi	a4,a4,-1
   15e8e:	8f6d                	and	a4,a4,a1
   15e90:	0014d793          	srli	a5,s1,0x1
   15e94:	8885                	andi	s1,s1,1
   15e96:	8fc5                	or	a5,a5,s1
   15e98:	03f71493          	slli	s1,a4,0x3f
   15e9c:	8cdd                	or	s1,s1,a5
   15e9e:	00175593          	srli	a1,a4,0x1
   15ea2:	8b9d                	andi	a5,a5,7
   15ea4:	b531                	j	15cb0 <__subtf3+0x3f8>
   15ea6:	fc15051b          	addiw	a0,a0,-63
   15eaa:	04000613          	li	a2,64
   15eae:	00a5d7b3          	srl	a5,a1,a0
   15eb2:	00c70963          	beq	a4,a2,15ec4 <__subtf3+0x60c>
   15eb6:	08000713          	li	a4,128
   15eba:	9f15                	subw	a4,a4,a3
   15ebc:	00e595b3          	sll	a1,a1,a4
   15ec0:	00ba6a33          	or	s4,s4,a1
   15ec4:	01403a33          	snez	s4,s4
   15ec8:	00fa67b3          	or	a5,s4,a5
   15ecc:	84be                	mv	s1,a5
   15ece:	4581                	li	a1,0
   15ed0:	be09                	j	159e2 <__subtf3+0x12a>
   15ed2:	fc08079b          	addiw	a5,a6,-64
   15ed6:	04000713          	li	a4,64
   15eda:	00fe57b3          	srl	a5,t3,a5
   15ede:	00e80a63          	beq	a6,a4,15ef2 <__subtf3+0x63a>
   15ee2:	08000713          	li	a4,128
   15ee6:	4107073b          	subw	a4,a4,a6
   15eea:	00ee1733          	sll	a4,t3,a4
   15eee:	00e36333          	or	t1,t1,a4
   15ef2:	006034b3          	snez	s1,t1
   15ef6:	8cdd                	or	s1,s1,a5
   15ef8:	bc95                	j	1596c <__subtf3+0xb4>
   15efa:	01e5e4b3          	or	s1,a1,t5
   15efe:	009034b3          	snez	s1,s1
   15f02:	409304b3          	sub	s1,t1,s1
   15f06:	00933333          	sltu	t1,t1,s1
   15f0a:	406e05b3          	sub	a1,t3,t1
   15f0e:	843a                	mv	s0,a4
   15f10:	8936                	mv	s2,a3
   15f12:	b49d                	j	15978 <__subtf3+0xc0>
   15f14:	01e5e7b3          	or	a5,a1,t5
   15f18:	24078e63          	beqz	a5,16174 <__subtf3+0x8bc>
   15f1c:	fff84813          	not	a6,a6
   15f20:	30080963          	beqz	a6,16232 <__subtf3+0x97a>
   15f24:	67a1                	lui	a5,0x8
   15f26:	17fd                	addi	a5,a5,-1
   15f28:	c8f711e3          	bne	a4,a5,15baa <__subtf3+0x2f2>
   15f2c:	006e6333          	or	t1,t3,t1
   15f30:	c40300e3          	beqz	t1,15b70 <__subtf3+0x2b8>
   15f34:	032e5813          	srli	a6,t3,0x32
   15f38:	00184813          	xori	a6,a6,1
   15f3c:	060e                	slli	a2,a2,0x3
   15f3e:	03de1793          	slli	a5,t3,0x3d
   15f42:	00187813          	andi	a6,a6,1
   15f46:	820d                	srli	a2,a2,0x3
   15f48:	00f66533          	or	a0,a2,a5
   15f4c:	0812                	slli	a6,a6,0x4
   15f4e:	003e5793          	srli	a5,t3,0x3
   15f52:	b6fd                	j	15b40 <__subtf3+0x288>
   15f54:	0325d813          	srli	a6,a1,0x32
   15f58:	00184813          	xori	a6,a6,1
   15f5c:	050e                	slli	a0,a0,0x3
   15f5e:	03d59793          	slli	a5,a1,0x3d
   15f62:	00187813          	andi	a6,a6,1
   15f66:	810d                	srli	a0,a0,0x3
   15f68:	8d5d                	or	a0,a0,a5
   15f6a:	0812                	slli	a6,a6,0x4
   15f6c:	0035d793          	srli	a5,a1,0x3
   15f70:	bec1                	j	15b40 <__subtf3+0x288>
   15f72:	04000793          	li	a5,64
   15f76:	410787bb          	subw	a5,a5,a6
   15f7a:	00fe14b3          	sll	s1,t3,a5
   15f7e:	01035733          	srl	a4,t1,a6
   15f82:	00f317b3          	sll	a5,t1,a5
   15f86:	8cd9                	or	s1,s1,a4
   15f88:	00f037b3          	snez	a5,a5
   15f8c:	010e5333          	srl	t1,t3,a6
   15f90:	8cdd                	or	s1,s1,a5
   15f92:	959a                	add	a1,a1,t1
   15f94:	bdd9                	j	15e6a <__subtf3+0x5b2>
   15f96:	17fd                	addi	a5,a5,-1
   15f98:	22f68263          	beq	a3,a5,161bc <__subtf3+0x904>
   15f9c:	006f07b3          	add	a5,t5,t1
   15fa0:	01c58733          	add	a4,a1,t3
   15fa4:	01e7bf33          	sltu	t5,a5,t5
   15fa8:	977a                	add	a4,a4,t5
   15faa:	8385                	srli	a5,a5,0x1
   15fac:	03f71493          	slli	s1,a4,0x3f
   15fb0:	8cdd                	or	s1,s1,a5
   15fb2:	00175593          	srli	a1,a4,0x1
   15fb6:	8b9d                	andi	a5,a5,7
   15fb8:	8436                	mv	s0,a3
   15fba:	b9dd                	j	15cb0 <__subtf3+0x3f8>
   15fbc:	41e304b3          	sub	s1,t1,t5
   15fc0:	40be0a33          	sub	s4,t3,a1
   15fc4:	00933333          	sltu	t1,t1,s1
   15fc8:	406a0a33          	sub	s4,s4,t1
   15fcc:	8936                	mv	s2,a3
   15fce:	ba75                	j	1598a <__subtf3+0xd2>
   15fd0:	67a1                	lui	a5,0x8
   15fd2:	17fd                	addi	a5,a5,-1
   15fd4:	20f70363          	beq	a4,a5,161da <__subtf3+0x922>
   15fd8:	85f2                	mv	a1,t3
   15fda:	849a                	mv	s1,t1
   15fdc:	843a                	mv	s0,a4
   15fde:	8936                	mv	s2,a3
   15fe0:	b1d1                	j	15ca4 <__subtf3+0x3ec>
   15fe2:	006f04b3          	add	s1,t5,t1
   15fe6:	01e4bf33          	sltu	t5,s1,t5
   15fea:	01c58333          	add	t1,a1,t3
   15fee:	01e305b3          	add	a1,t1,t5
   15ff2:	b541                	j	15e72 <__subtf3+0x5ba>
   15ff4:	cc090ee3          	beqz	s2,15cd0 <__subtf3+0x418>
   15ff8:	b3a9                	j	15d42 <__subtf3+0x48a>
   15ffa:	020e8763          	beqz	t4,16028 <__subtf3+0x770>
   15ffe:	0325d813          	srli	a6,a1,0x32
   16002:	00184813          	xori	a6,a6,1
   16006:	00187813          	andi	a6,a6,1
   1600a:	0812                	slli	a6,a6,0x4
   1600c:	02870063          	beq	a4,s0,1602c <__subtf3+0x774>
   16010:	b2079ae3          	bnez	a5,15b44 <__subtf3+0x28c>
   16014:	00351713          	slli	a4,a0,0x3
   16018:	03d59793          	slli	a5,a1,0x3d
   1601c:	830d                	srli	a4,a4,0x3
   1601e:	00e7e533          	or	a0,a5,a4
   16022:	0035d793          	srli	a5,a1,0x3
   16026:	be29                	j	15b40 <__subtf3+0x288>
   16028:	d2871ce3          	bne	a4,s0,15d60 <__subtf3+0x4a8>
   1602c:	d20788e3          	beqz	a5,15d5c <__subtf3+0x4a4>
   16030:	032e5793          	srli	a5,t3,0x32
   16034:	8b85                	andi	a5,a5,1
   16036:	e391                	bnez	a5,1603a <__subtf3+0x782>
   16038:	4841                	li	a6,16
   1603a:	b00e95e3          	bnez	t4,15b44 <__subtf3+0x28c>
   1603e:	00361793          	slli	a5,a2,0x3
   16042:	838d                	srli	a5,a5,0x3
   16044:	03de1513          	slli	a0,t3,0x3d
   16048:	8d5d                	or	a0,a0,a5
   1604a:	8936                	mv	s2,a3
   1604c:	003e5793          	srli	a5,t3,0x3
   16050:	bcc5                	j	15b40 <__subtf3+0x288>
   16052:	406f04b3          	sub	s1,t5,t1
   16056:	009f3f33          	sltu	t5,t5,s1
   1605a:	41c58333          	sub	t1,a1,t3
   1605e:	41e305b3          	sub	a1,t1,t5
   16062:	ba19                	j	15978 <__subtf3+0xc0>
   16064:	12078063          	beqz	a5,16184 <__subtf3+0x8cc>
   16068:	4781                	li	a5,0
   1606a:	85f2                	mv	a1,t3
   1606c:	8f1a                	mv	t5,t1
   1606e:	8936                	mv	s2,a3
   16070:	84fa                	mv	s1,t5
   16072:	baa5                	j	159ea <__subtf3+0x132>
   16074:	84fa                	mv	s1,t5
   16076:	c31417e3          	bne	s0,a7,15ca4 <__subtf3+0x3ec>
   1607a:	bbe1                	j	15e52 <__subtf3+0x59a>
   1607c:	4805                	li	a6,1
   1607e:	98090ae3          	beqz	s2,15a12 <__subtf3+0x15a>
   16082:	ff863713          	sltiu	a4,a2,-8
   16086:	00174713          	xori	a4,a4,1
   1608a:	1702                	slli	a4,a4,0x20
   1608c:	9301                	srli	a4,a4,0x20
   1608e:	96ba                	add	a3,a3,a4
   16090:	b249                	j	15a12 <__subtf3+0x15a>
   16092:	00f67713          	andi	a4,a2,15
   16096:	4511                	li	a0,4
   16098:	96a70de3          	beq	a4,a0,15a12 <__subtf3+0x15a>
   1609c:	ffc63713          	sltiu	a4,a2,-4
   160a0:	00174713          	xori	a4,a4,1
   160a4:	1702                	slli	a4,a4,0x20
   160a6:	9301                	srli	a4,a4,0x20
   160a8:	96ba                	add	a3,a3,a4
   160aa:	b2a5                	j	15a12 <__subtf3+0x15a>
   160ac:	960913e3          	bnez	s2,15a12 <__subtf3+0x15a>
   160b0:	bfc9                	j	16082 <__subtf3+0x7ca>
   160b2:	04098e63          	beqz	s3,1610e <__subtf3+0x856>
   160b6:	470d                	li	a4,3
   160b8:	1ae98063          	beq	s3,a4,16258 <__subtf3+0x9a0>
   160bc:	4709                	li	a4,2
   160be:	4815                	li	a6,5
   160c0:	c0e992e3          	bne	s3,a4,15cc4 <__subtf3+0x40c>
   160c4:	aa0917e3          	bnez	s2,15b72 <__subtf3+0x2ba>
   160c8:	ffe78413          	addi	s0,a5,-2 # 7ffe <exit-0x8122>
   160cc:	55fd                	li	a1,-1
   160ce:	54fd                	li	s1,-1
   160d0:	ba9d                	j	15a46 <__subtf3+0x18e>
   160d2:	03371793          	slli	a5,a4,0x33
   160d6:	8fed                	and	a5,a5,a1
   160d8:	960695e3          	bnez	a3,15a42 <__subtf3+0x18a>
   160dc:	960803e3          	beqz	a6,15a42 <__subtf3+0x18a>
   160e0:	00286813          	ori	a6,a6,2
   160e4:	bab9                	j	15a42 <__subtf3+0x18a>
   160e6:	01e5ef33          	or	t5,a1,t5
   160ea:	a80f03e3          	beqz	t5,15b70 <__subtf3+0x2b8>
   160ee:	0325d813          	srli	a6,a1,0x32
   160f2:	00184813          	xori	a6,a6,1
   160f6:	003ed713          	srli	a4,t4,0x3
   160fa:	03d59793          	slli	a5,a1,0x3d
   160fe:	00187813          	andi	a6,a6,1
   16102:	8d79                	and	a0,a0,a4
   16104:	8d5d                	or	a0,a0,a5
   16106:	0812                	slli	a6,a6,0x4
   16108:	0035d793          	srli	a5,a1,0x3
   1610c:	bc15                	j	15b40 <__subtf3+0x288>
   1610e:	4815                	li	a6,5
   16110:	b48d                	j	15b72 <__subtf3+0x2ba>
   16112:	01e5e4b3          	or	s1,a1,t5
   16116:	009034b3          	snez	s1,s1
   1611a:	b4c9                	j	15bdc <__subtf3+0x324>
   1611c:	fc08079b          	addiw	a5,a6,-64
   16120:	04000613          	li	a2,64
   16124:	00f5d7b3          	srl	a5,a1,a5
   16128:	00c80a63          	beq	a6,a2,1613c <__subtf3+0x884>
   1612c:	08000613          	li	a2,128
   16130:	4106063b          	subw	a2,a2,a6
   16134:	00c59633          	sll	a2,a1,a2
   16138:	00cf6f33          	or	t5,t5,a2
   1613c:	01e034b3          	snez	s1,t5
   16140:	8cdd                	or	s1,s1,a5
   16142:	b3c1                	j	15f02 <__subtf3+0x64a>
   16144:	17fd                	addi	a5,a5,-1
   16146:	0af40863          	beq	s0,a5,161f6 <__subtf3+0x93e>
   1614a:	14f70063          	beq	a4,a5,1628a <__subtf3+0x9d2>
   1614e:	cae9                	beqz	a3,16220 <__subtf3+0x968>
   16150:	006e6333          	or	t1,t3,t1
   16154:	9e0318e3          	bnez	t1,15b44 <__subtf3+0x28c>
   16158:	bd75                	j	16014 <__subtf3+0x75c>
   1615a:	41e304b3          	sub	s1,t1,t5
   1615e:	40be0e33          	sub	t3,t3,a1
   16162:	009337b3          	sltu	a5,t1,s1
   16166:	40fe05b3          	sub	a1,t3,a5
   1616a:	843a                	mv	s0,a4
   1616c:	8936                	mv	s2,a3
   1616e:	b029                	j	15978 <__subtf3+0xc0>
   16170:	8936                	mv	s2,a3
   16172:	bafd                	j	15b70 <__subtf3+0x2b8>
   16174:	67a1                	lui	a5,0x8
   16176:	17fd                	addi	a5,a5,-1
   16178:	0ef70963          	beq	a4,a5,1626a <__subtf3+0x9b2>
   1617c:	85f2                	mv	a1,t3
   1617e:	849a                	mv	s1,t1
   16180:	843a                	mv	s0,a4
   16182:	b60d                	j	15ca4 <__subtf3+0x3ec>
   16184:	19f9                	addi	s3,s3,-2
   16186:	0019b913          	seqz	s2,s3
   1618a:	4501                	li	a0,0
   1618c:	bc75                	j	15c48 <__subtf3+0x390>
   1618e:	85f2                	mv	a1,t3
   16190:	849a                	mv	s1,t1
   16192:	b881                	j	159e2 <__subtf3+0x12a>
   16194:	fc08079b          	addiw	a5,a6,-64
   16198:	04000693          	li	a3,64
   1619c:	00f5d7b3          	srl	a5,a1,a5
   161a0:	00d80a63          	beq	a6,a3,161b4 <__subtf3+0x8fc>
   161a4:	08000693          	li	a3,128
   161a8:	410686bb          	subw	a3,a3,a6
   161ac:	00d596b3          	sll	a3,a1,a3
   161b0:	00df6f33          	or	t5,t5,a3
   161b4:	01e034b3          	snez	s1,t5
   161b8:	8cdd                	or	s1,s1,a5
   161ba:	b40d                	j	15bdc <__subtf3+0x324>
   161bc:	f40989e3          	beqz	s3,1610e <__subtf3+0x856>
   161c0:	478d                	li	a5,3
   161c2:	0ef98263          	beq	s3,a5,162a6 <__subtf3+0x9ee>
   161c6:	4789                	li	a5,2
   161c8:	4815                	li	a6,5
   161ca:	b0f993e3          	bne	s3,a5,15cd0 <__subtf3+0x418>
   161ce:	9a0912e3          	bnez	s2,15b72 <__subtf3+0x2ba>
   161d2:	8446                	mv	s0,a7
   161d4:	55fd                	li	a1,-1
   161d6:	54fd                	li	s1,-1
   161d8:	b0bd                	j	15a46 <__subtf3+0x18e>
   161da:	006e67b3          	or	a5,t3,t1
   161de:	c7c5                	beqz	a5,16286 <__subtf3+0x9ce>
   161e0:	032e5813          	srli	a6,t3,0x32
   161e4:	00184813          	xori	a6,a6,1
   161e8:	00187813          	andi	a6,a6,1
   161ec:	0812                	slli	a6,a6,0x4
   161ee:	85f2                	mv	a1,t3
   161f0:	8f1a                	mv	t5,t1
   161f2:	8936                	mv	s2,a3
   161f4:	b461                	j	15c7c <__subtf3+0x3c4>
   161f6:	c2cd                	beqz	a3,16298 <__subtf3+0x9e0>
   161f8:	0325d813          	srli	a6,a1,0x32
   161fc:	00184813          	xori	a6,a6,1
   16200:	00187813          	andi	a6,a6,1
   16204:	0812                	slli	a6,a6,0x4
   16206:	f48715e3          	bne	a4,s0,16150 <__subtf3+0x898>
   1620a:	006e6333          	or	t1,t3,t1
   1620e:	e00303e3          	beqz	t1,16014 <__subtf3+0x75c>
   16212:	032e5793          	srli	a5,t3,0x32
   16216:	8b85                	andi	a5,a5,1
   16218:	e391                	bnez	a5,1621c <__subtf3+0x964>
   1621a:	4841                	li	a6,16
   1621c:	920694e3          	bnez	a3,15b44 <__subtf3+0x28c>
   16220:	00361793          	slli	a5,a2,0x3
   16224:	838d                	srli	a5,a5,0x3
   16226:	03de1513          	slli	a0,t3,0x3d
   1622a:	8d5d                	or	a0,a0,a5
   1622c:	003e5793          	srli	a5,t3,0x3
   16230:	ba01                	j	15b40 <__subtf3+0x288>
   16232:	006f04b3          	add	s1,t5,t1
   16236:	9e2e                	add	t3,t3,a1
   16238:	0064b7b3          	sltu	a5,s1,t1
   1623c:	00fe05b3          	add	a1,t3,a5
   16240:	843a                	mv	s0,a4
   16242:	b905                	j	15e72 <__subtf3+0x5ba>
   16244:	00e667b3          	or	a5,a2,a4
   16248:	df95                	beqz	a5,16184 <__subtf3+0x8cc>
   1624a:	8f32                	mv	t5,a2
   1624c:	00767793          	andi	a5,a2,7
   16250:	85ba                	mv	a1,a4
   16252:	84fa                	mv	s1,t5
   16254:	f96ff06f          	j	159ea <__subtf3+0x132>
   16258:	4815                	li	a6,5
   1625a:	90090ce3          	beqz	s2,15b72 <__subtf3+0x2ba>
   1625e:	54fd                	li	s1,-1
   16260:	55fd                	li	a1,-1
   16262:	ffe78413          	addi	s0,a5,-2 # 7ffe <exit-0x8122>
   16266:	4601                	li	a2,0
   16268:	b4e1                	j	15d30 <__subtf3+0x478>
   1626a:	006e67b3          	or	a5,t3,t1
   1626e:	be0786e3          	beqz	a5,15e5a <__subtf3+0x5a2>
   16272:	032e5813          	srli	a6,t3,0x32
   16276:	00184813          	xori	a6,a6,1
   1627a:	00187813          	andi	a6,a6,1
   1627e:	0812                	slli	a6,a6,0x4
   16280:	85f2                	mv	a1,t3
   16282:	8f1a                	mv	t5,t1
   16284:	bae5                	j	15c7c <__subtf3+0x3c4>
   16286:	8936                	mv	s2,a3
   16288:	bec9                	j	15e5a <__subtf3+0x5a2>
   1628a:	006e6333          	or	t1,t3,t1
   1628e:	f80312e3          	bnez	t1,16212 <__subtf3+0x95a>
   16292:	d80691e3          	bnez	a3,16014 <__subtf3+0x75c>
   16296:	b769                	j	16220 <__subtf3+0x968>
   16298:	f88714e3          	bne	a4,s0,16220 <__subtf3+0x968>
   1629c:	006e6333          	or	t1,t3,t1
   162a0:	f60319e3          	bnez	t1,16212 <__subtf3+0x95a>
   162a4:	bfb5                	j	16220 <__subtf3+0x968>
   162a6:	e60904e3          	beqz	s2,1610e <__subtf3+0x856>
   162aa:	4601                	li	a2,0
   162ac:	4815                	li	a6,5
   162ae:	54fd                	li	s1,-1
   162b0:	55fd                	li	a1,-1
   162b2:	8446                	mv	s0,a7
   162b4:	bcb5                	j	15d30 <__subtf3+0x478>

00000000000162b6 <__fixtfsi>:
   162b6:	882a                	mv	a6,a0
   162b8:	002027f3          	frrm	a5
   162bc:	6611                	lui	a2,0x4
   162be:	00159793          	slli	a5,a1,0x1
   162c2:	01059713          	slli	a4,a1,0x10
   162c6:	93c5                	srli	a5,a5,0x31
   162c8:	ffe60693          	addi	a3,a2,-2 # 3ffe <exit-0xc122>
   162cc:	8341                	srli	a4,a4,0x10
   162ce:	91fd                	srli	a1,a1,0x3f
   162d0:	00f6c863          	blt	a3,a5,162e0 <__fixtfsi+0x2a>
   162d4:	cbad                	beqz	a5,16346 <__fixtfsi+0x90>
   162d6:	4501                	li	a0,0
   162d8:	4685                	li	a3,1
   162da:	0016a073          	csrs	fflags,a3
   162de:	8082                	ret
   162e0:	01d60693          	addi	a3,a2,29
   162e4:	02f6d563          	bge	a3,a5,1630e <__fixtfsi+0x58>
   162e8:	800006b7          	lui	a3,0x80000
   162ec:	fff6c693          	not	a3,a3
   162f0:	00b6853b          	addw	a0,a3,a1
   162f4:	cdb1                	beqz	a1,16350 <__fixtfsi+0x9a>
   162f6:	0679                	addi	a2,a2,30
   162f8:	46c1                	li	a3,16
   162fa:	fec790e3          	bne	a5,a2,162da <__fixtfsi+0x24>
   162fe:	01175793          	srli	a5,a4,0x11
   16302:	ffe1                	bnez	a5,162da <__fixtfsi+0x24>
   16304:	173e                	slli	a4,a4,0x2f
   16306:	01076733          	or	a4,a4,a6
   1630a:	eb15                	bnez	a4,1633e <__fixtfsi+0x88>
   1630c:	8082                	ret
   1630e:	4685                	li	a3,1
   16310:	16c2                	slli	a3,a3,0x30
   16312:	8f55                	or	a4,a4,a3
   16314:	6611                	lui	a2,0x4
   16316:	76f1                	lui	a3,0xffffc
   16318:	26c5                	addiw	a3,a3,17
   1631a:	02f6061b          	addiw	a2,a2,47
   1631e:	9ebd                	addw	a3,a3,a5
   16320:	40f607bb          	subw	a5,a2,a5
   16324:	00d716b3          	sll	a3,a4,a3
   16328:	00f75733          	srl	a4,a4,a5
   1632c:	8ec9                	or	a3,a3,a0
   1632e:	0007079b          	sext.w	a5,a4
   16332:	c199                	beqz	a1,16338 <__fixtfsi+0x82>
   16334:	40f007bb          	negw	a5,a5
   16338:	0007851b          	sext.w	a0,a5
   1633c:	ca89                	beqz	a3,1634e <__fixtfsi+0x98>
   1633e:	4685                	li	a3,1
   16340:	0016a073          	csrs	fflags,a3
   16344:	8082                	ret
   16346:	8f49                	or	a4,a4,a0
   16348:	4501                	li	a0,0
   1634a:	fb75                	bnez	a4,1633e <__fixtfsi+0x88>
   1634c:	8082                	ret
   1634e:	8082                	ret
   16350:	46c1                	li	a3,16
   16352:	b761                	j	162da <__fixtfsi+0x24>

0000000000016354 <__fixunstfsi>:
   16354:	002027f3          	frrm	a5
   16358:	6611                	lui	a2,0x4
   1635a:	00159793          	slli	a5,a1,0x1
   1635e:	01059713          	slli	a4,a1,0x10
   16362:	93c5                	srli	a5,a5,0x31
   16364:	ffe60693          	addi	a3,a2,-2 # 3ffe <exit-0xc122>
   16368:	8341                	srli	a4,a4,0x10
   1636a:	91fd                	srli	a1,a1,0x3f
   1636c:	00f6c863          	blt	a3,a5,1637c <__fixunstfsi+0x28>
   16370:	c395                	beqz	a5,16394 <__fixunstfsi+0x40>
   16372:	4501                	li	a0,0
   16374:	4785                	li	a5,1
   16376:	0017a073          	csrs	fflags,a5
   1637a:	8082                	ret
   1637c:	0015b693          	seqz	a3,a1
   16380:	96b2                	add	a3,a3,a2
   16382:	06f9                	addi	a3,a3,30
   16384:	00d7cb63          	blt	a5,a3,1639a <__fixunstfsi+0x46>
   16388:	fff5851b          	addiw	a0,a1,-1
   1638c:	47c1                	li	a5,16
   1638e:	0017a073          	csrs	fflags,a5
   16392:	8082                	ret
   16394:	8d59                	or	a0,a0,a4
   16396:	fd71                	bnez	a0,16372 <__fixunstfsi+0x1e>
   16398:	8082                	ret
   1639a:	e585                	bnez	a1,163c2 <__fixunstfsi+0x6e>
   1639c:	4685                	li	a3,1
   1639e:	16c2                	slli	a3,a3,0x30
   163a0:	8f55                	or	a4,a4,a3
   163a2:	76f1                	lui	a3,0xffffc
   163a4:	26c5                	addiw	a3,a3,17
   163a6:	6611                	lui	a2,0x4
   163a8:	9ebd                	addw	a3,a3,a5
   163aa:	02f6061b          	addiw	a2,a2,47
   163ae:	9e1d                	subw	a2,a2,a5
   163b0:	00d717b3          	sll	a5,a4,a3
   163b4:	8fc9                	or	a5,a5,a0
   163b6:	00c75733          	srl	a4,a4,a2
   163ba:	0007051b          	sext.w	a0,a4
   163be:	e789                	bnez	a5,163c8 <__fixunstfsi+0x74>
   163c0:	8082                	ret
   163c2:	4501                	li	a0,0
   163c4:	47c1                	li	a5,16
   163c6:	bf45                	j	16376 <__fixunstfsi+0x22>
   163c8:	4785                	li	a5,1
   163ca:	b775                	j	16376 <__fixunstfsi+0x22>

00000000000163cc <__floatsitf>:
   163cc:	1101                	addi	sp,sp,-32
   163ce:	ec06                	sd	ra,24(sp)
   163d0:	e822                	sd	s0,16(sp)
   163d2:	e426                	sd	s1,8(sp)
   163d4:	c531                	beqz	a0,16420 <__floatsitf+0x54>
   163d6:	0005079b          	sext.w	a5,a0
   163da:	01f5549b          	srliw	s1,a0,0x1f
   163de:	04054563          	bltz	a0,16428 <__floatsitf+0x5c>
   163e2:	02079413          	slli	s0,a5,0x20
   163e6:	9001                	srli	s0,s0,0x20
   163e8:	8522                	mv	a0,s0
   163ea:	17c000ef          	jal	ra,16566 <__clzdi2>
   163ee:	6711                	lui	a4,0x4
   163f0:	ff15079b          	addiw	a5,a0,-15
   163f4:	03e7071b          	addiw	a4,a4,62
   163f8:	00f417b3          	sll	a5,s0,a5
   163fc:	9f09                	subw	a4,a4,a0
   163fe:	07c2                	slli	a5,a5,0x10
   16400:	1746                	slli	a4,a4,0x31
   16402:	83c1                	srli	a5,a5,0x10
   16404:	9345                	srli	a4,a4,0x31
   16406:	60e2                	ld	ra,24(sp)
   16408:	6442                	ld	s0,16(sp)
   1640a:	00f49593          	slli	a1,s1,0xf
   1640e:	07c2                	slli	a5,a5,0x10
   16410:	8dd9                	or	a1,a1,a4
   16412:	15c2                	slli	a1,a1,0x30
   16414:	83c1                	srli	a5,a5,0x10
   16416:	64a2                	ld	s1,8(sp)
   16418:	4501                	li	a0,0
   1641a:	8ddd                	or	a1,a1,a5
   1641c:	6105                	addi	sp,sp,32
   1641e:	8082                	ret
   16420:	4481                	li	s1,0
   16422:	4701                	li	a4,0
   16424:	4781                	li	a5,0
   16426:	b7c5                	j	16406 <__floatsitf+0x3a>
   16428:	40f007bb          	negw	a5,a5
   1642c:	bf5d                	j	163e2 <__floatsitf+0x16>

000000000001642e <__floatunsitf>:
   1642e:	cd1d                	beqz	a0,1646c <__floatunsitf+0x3e>
   16430:	1141                	addi	sp,sp,-16
   16432:	e022                	sd	s0,0(sp)
   16434:	02051413          	slli	s0,a0,0x20
   16438:	9001                	srli	s0,s0,0x20
   1643a:	8522                	mv	a0,s0
   1643c:	e406                	sd	ra,8(sp)
   1643e:	128000ef          	jal	ra,16566 <__clzdi2>
   16442:	ff15079b          	addiw	a5,a0,-15
   16446:	6591                	lui	a1,0x4
   16448:	00f417b3          	sll	a5,s0,a5
   1644c:	03e5859b          	addiw	a1,a1,62
   16450:	9d89                	subw	a1,a1,a0
   16452:	07c2                	slli	a5,a5,0x10
   16454:	60a2                	ld	ra,8(sp)
   16456:	6402                	ld	s0,0(sp)
   16458:	15c6                	slli	a1,a1,0x31
   1645a:	83c1                	srli	a5,a5,0x10
   1645c:	91c5                	srli	a1,a1,0x31
   1645e:	07c2                	slli	a5,a5,0x10
   16460:	15c2                	slli	a1,a1,0x30
   16462:	83c1                	srli	a5,a5,0x10
   16464:	4501                	li	a0,0
   16466:	8ddd                	or	a1,a1,a5
   16468:	0141                	addi	sp,sp,16
   1646a:	8082                	ret
   1646c:	4781                	li	a5,0
   1646e:	4581                	li	a1,0
   16470:	07c2                	slli	a5,a5,0x10
   16472:	83c1                	srli	a5,a5,0x10
   16474:	15c2                	slli	a1,a1,0x30
   16476:	4501                	li	a0,0
   16478:	8ddd                	or	a1,a1,a5
   1647a:	8082                	ret

000000000001647c <__extenddftf2>:
   1647c:	1101                	addi	sp,sp,-32
   1647e:	e2050753          	fmv.x.d	a4,fa0
   16482:	ec06                	sd	ra,24(sp)
   16484:	e822                	sd	s0,16(sp)
   16486:	e426                	sd	s1,8(sp)
   16488:	002027f3          	frrm	a5
   1648c:	03475793          	srli	a5,a4,0x34
   16490:	7ff7f793          	andi	a5,a5,2047
   16494:	567d                	li	a2,-1
   16496:	00178693          	addi	a3,a5,1
   1649a:	00c65513          	srli	a0,a2,0xc
   1649e:	7fe6f693          	andi	a3,a3,2046
   164a2:	00e57433          	and	s0,a0,a4
   164a6:	03f75493          	srli	s1,a4,0x3f
   164aa:	c695                	beqz	a3,164d6 <__extenddftf2+0x5a>
   164ac:	6711                	lui	a4,0x4
   164ae:	c0070713          	addi	a4,a4,-1024 # 3c00 <exit-0xc520>
   164b2:	97ba                	add	a5,a5,a4
   164b4:	17c6                	slli	a5,a5,0x31
   164b6:	00445593          	srli	a1,s0,0x4
   164ba:	93c5                	srli	a5,a5,0x31
   164bc:	1472                	slli	s0,s0,0x3c
   164be:	17c6                	slli	a5,a5,0x31
   164c0:	8385                	srli	a5,a5,0x1
   164c2:	03f49713          	slli	a4,s1,0x3f
   164c6:	8ddd                	or	a1,a1,a5
   164c8:	8522                	mv	a0,s0
   164ca:	8dd9                	or	a1,a1,a4
   164cc:	60e2                	ld	ra,24(sp)
   164ce:	6442                	ld	s0,16(sp)
   164d0:	64a2                	ld	s1,8(sp)
   164d2:	6105                	addi	sp,sp,32
   164d4:	8082                	ret
   164d6:	eb9d                	bnez	a5,1650c <__extenddftf2+0x90>
   164d8:	c835                	beqz	s0,1654c <__extenddftf2+0xd0>
   164da:	8522                	mv	a0,s0
   164dc:	08a000ef          	jal	ra,16566 <__clzdi2>
   164e0:	0005071b          	sext.w	a4,a0
   164e4:	47b9                	li	a5,14
   164e6:	06e7ca63          	blt	a5,a4,1655a <__extenddftf2+0xde>
   164ea:	45bd                	li	a1,15
   164ec:	9d89                	subw	a1,a1,a0
   164ee:	0315079b          	addiw	a5,a0,49
   164f2:	00b455b3          	srl	a1,s0,a1
   164f6:	00f41433          	sll	s0,s0,a5
   164fa:	6791                	lui	a5,0x4
   164fc:	c0c7879b          	addiw	a5,a5,-1012
   16500:	9f89                	subw	a5,a5,a0
   16502:	05c2                	slli	a1,a1,0x10
   16504:	17c6                	slli	a5,a5,0x31
   16506:	81c1                	srli	a1,a1,0x10
   16508:	93c5                	srli	a5,a5,0x31
   1650a:	bf55                	j	164be <__extenddftf2+0x42>
   1650c:	c039                	beqz	s0,16552 <__extenddftf2+0xd6>
   1650e:	4705                	li	a4,1
   16510:	173e                	slli	a4,a4,0x2f
   16512:	00445593          	srli	a1,s0,0x4
   16516:	8dd9                	or	a1,a1,a4
   16518:	03345793          	srli	a5,s0,0x33
   1651c:	8241                	srli	a2,a2,0x10
   1651e:	07fff6b7          	lui	a3,0x7fff
   16522:	1692                	slli	a3,a3,0x24
   16524:	0017c793          	xori	a5,a5,1
   16528:	8df1                	and	a1,a1,a2
   1652a:	8dd5                	or	a1,a1,a3
   1652c:	8b85                	andi	a5,a5,1
   1652e:	03f49713          	slli	a4,s1,0x3f
   16532:	0047969b          	slliw	a3,a5,0x4
   16536:	03c41513          	slli	a0,s0,0x3c
   1653a:	8dd9                	or	a1,a1,a4
   1653c:	dbc1                	beqz	a5,164cc <__extenddftf2+0x50>
   1653e:	0016a073          	csrs	fflags,a3
   16542:	60e2                	ld	ra,24(sp)
   16544:	6442                	ld	s0,16(sp)
   16546:	64a2                	ld	s1,8(sp)
   16548:	6105                	addi	sp,sp,32
   1654a:	8082                	ret
   1654c:	4781                	li	a5,0
   1654e:	4581                	li	a1,0
   16550:	b7bd                	j	164be <__extenddftf2+0x42>
   16552:	67a1                	lui	a5,0x8
   16554:	17fd                	addi	a5,a5,-1
   16556:	4581                	li	a1,0
   16558:	b79d                	j	164be <__extenddftf2+0x42>
   1655a:	ff15059b          	addiw	a1,a0,-15
   1655e:	00b415b3          	sll	a1,s0,a1
   16562:	4401                	li	s0,0
   16564:	bf59                	j	164fa <__extenddftf2+0x7e>

0000000000016566 <__clzdi2>:
   16566:	03800793          	li	a5,56
   1656a:	00f55733          	srl	a4,a0,a5
   1656e:	0ff77693          	zext.b	a3,a4
   16572:	ee99                	bnez	a3,16590 <__clzdi2+0x2a>
   16574:	17e1                	addi	a5,a5,-8
   16576:	fbf5                	bnez	a5,1656a <__clzdi2+0x4>
   16578:	00003797          	auipc	a5,0x3
   1657c:	cd87b783          	ld	a5,-808(a5) # 19250 <_GLOBAL_OFFSET_TABLE_+0x58>
   16580:	97aa                	add	a5,a5,a0
   16582:	0007c503          	lbu	a0,0(a5)
   16586:	04000693          	li	a3,64
   1658a:	40a6853b          	subw	a0,a3,a0
   1658e:	8082                	ret
   16590:	04000693          	li	a3,64
   16594:	8e9d                	sub	a3,a3,a5
   16596:	853a                	mv	a0,a4
   16598:	00003797          	auipc	a5,0x3
   1659c:	cb87b783          	ld	a5,-840(a5) # 19250 <_GLOBAL_OFFSET_TABLE_+0x58>
   165a0:	97aa                	add	a5,a5,a0
   165a2:	0007c503          	lbu	a0,0(a5)
   165a6:	40a6853b          	subw	a0,a3,a0
   165aa:	8082                	ret
